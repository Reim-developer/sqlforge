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
-- source: t/date_formats.test:46
select date,format,concat('',str_to_date(date, format)) as con from t1;
--#
-- source: t/date_formats.test:48
select date,format,cast(str_to_date(date, format) as datetime) as datetime from t1;
--#
-- source: t/date_formats.test:49
select date,format,DATE(str_to_date(date, format)) as date2 from t1;
--#
-- source: t/date_formats.test:50
select date,format,TIME(str_to_date(date, format)) as time from t1;
--#
-- source: t/date_formats.test:51
select date,format,concat(TIME(str_to_date(date, format))) as time2 from t1;
--#
-- source: t/date_formats.test:53
select concat('',str_to_date('8:11:2.123456 03-01-02','%H:%i:%S.%f %y-%m-%d'));
--#
-- source: t/date_formats.test:58
insert into t1 values
('2003-01-02 10:11:12 PM', '%Y-%m-%d %H:%i:%S %p'),
('2003-01-02 10:11:12.123456', '%Y-%m-%d %h:%i:%S %p'),
('2003-01-02 10:11:12AM', '%Y-%m-%d %h:%i:%S.%f %p'),
('2003-01-02 10:11:12AN', '%Y-%m-%d %h:%i:%S%p'),
('2003-01-02 10:11:12 PM', '%y-%m-%d %H:%i:%S %p'),
('10:20:10AM', '%H:%i:%s%p'),
('15 Septembei 2001', '%d %M %Y'),
('15 Ju 2001', '%d %M %Y'),
('Sund 15 MA', '%W %d %b %Y'),
('Thursdai 12 1998', '%W %u %Y'),
('Sunday 01 2001', '%W %v %X'),
('Tuesday 52 2001', '%W %V %x'),
('Tuesday 52 2001', '%W %V %Y'),
('Tuesday 52 2001', '%W %u %x'),
('7 53 1998', '%w %u %Y'),
(NULL, get_format(DATE,'USA'));
--#
-- source: t/date_formats.test:76
select date,format,concat(str_to_date(date, format),'') as con from t1;
--#
-- source: t/date_formats.test:81
insert into t1 values
('10:20:10AM', '%h:%i:%s'),
('2003-01-02 10:11:12', '%Y-%m-%d %h:%i:%S'),
('03-01-02 10:11:12 PM', '%Y-%m-%d %h:%i:%S %p');
--#
-- source: t/date_formats.test:95
select get_format(DATE, 'USA') as a;
--#
-- source: t/date_formats.test:96
select get_format(TIME, 'internal') as a;
--#
-- source: t/date_formats.test:97
select get_format(DATETIME, 'eur') as a;
--#
-- source: t/date_formats.test:98
select get_format(TIMESTAMP, 'eur') as a;
--#
-- source: t/date_formats.test:99
select get_format(DATE, 'TEST') as a;
--#
-- source: t/date_formats.test:100
select str_to_date('15-01-2001 12:59:59', GET_FORMAT(DATE,'USA'));
--#
-- source: t/date_formats.test:102
explain select makedate(1997,1), addtime("31.12.97 11.59.59.999999 PM", "1 1.1.1.000002"),subtime("31.12.97 11.59.59.999999 PM", "1 1.1.1.000002"),timediff("01.01.97 11:59:59.000001 PM","31.12.95 11:59:59.000002 PM"),cast(str_to_date("15-01-2001 12:59:59", "%d-%m-%Y %H:%i:%S") as TIME), maketime(23,11,12),microsecond("1997-12-31 23:59:59.000001");
--#
-- source: t/date_formats.test:108
create table t1 (d date);
--#
-- source: t/date_formats.test:109
insert into t1 values ('2004-07-14'),('2005-07-14');
--#
-- source: t/date_formats.test:110
select date_format(d,"%d") from t1 order by 1;
--#
-- source: t/date_formats.test:113
select str_to_date("2003-....01ABCD-02 10:11:12.0012", "%Y-%.%m%@-%d %H:%i:%S.%f") as a;
--#
-- source: t/date_formats.test:116
create table t1 select str_to_date("2003-01-02 10:11:12.0012", "%Y-%m-%d %H:%i:%S.%f") as f1,
			str_to_date("10:11:12.0012", "%H:%i:%S.%f") as f2,
			str_to_date("2003-01-02", "%Y-%m-%d") as f3,
			str_to_date("02", "%d") as f4, str_to_date("02 10", "%d %H") as f5;
--#
-- source: t/date_formats.test:124
create table t1 select "02 10" as a, "%d %H" as b;
--#
-- source: t/date_formats.test:125
select str_to_date(a,b) from t1;
--#
-- source: t/date_formats.test:126
create table t2 select str_to_date(a,b) from t1;
--#
-- source: t/date_formats.test:128
select str_to_date("2003-01-02 10:11:12.0012", "%Y-%m-%d %H:%i:%S.%f") as f1,
       str_to_date("2003-01-02 10:11:12.0012", "%Y-%m-%d %H:%i:%S") as f2,
       str_to_date("2003-01-02", "%Y-%m-%d") as f3,
       str_to_date("02 10:11:12", "%d %H:%i:%S.%f") as f4,
       str_to_date("02 10:11:12", "%d %H:%i:%S") as f5,
       str_to_date("02 10", "%d %f") as f6;
--#
-- source: t/date_formats.test:135
select str_to_date("2003-01-02 10:11:12.0012ABCD", "%Y-%m-%d %H:%i:%S.%f") as f1,
       addtime("-01:01:01.01 GGG", "-23:59:59.1") as f2,
       microsecond("1997-12-31 23:59:59.01XXXX") as f3;
--#
-- source: t/date_formats.test:139
select str_to_date("2003-04-05  g", "%Y-%m-%d") as f1,
       str_to_date("2003-04-05 10:11:12.101010234567", "%Y-%m-%d %H:%i:%S.%f") as f2;
--#
-- source: t/date_formats.test:147
select date_format('2004-01-01','%W (%a), %e %M (%b) %Y');
--#
-- source: t/date_formats.test:148
set lc_time_names=ru_RU;
--#
-- source: t/date_formats.test:151
set lc_time_names=de_DE;
--#
-- source: t/date_formats.test:155
set lc_time_names=en_US;
--#
-- source: t/date_formats.test:160
create table t1 (f1 datetime);
--#
-- source: t/date_formats.test:161
insert into t1 (f1) values ("2005-01-01");
--#
-- source: t/date_formats.test:162
insert into t1 (f1) values ("2005-02-01");
--#
-- source: t/date_formats.test:163
select date_format(f1, "%m") as d1, date_format(f1, "%M") as d2 from t1 order by date_format(f1, "%M");
--#
-- source: t/date_formats.test:169
select str_to_date( 1, NULL );
--#
-- source: t/date_formats.test:170
select str_to_date( NULL, 1 );
--#
-- source: t/date_formats.test:171
select str_to_date( 1, IF(1=1,NULL,NULL) );
--#
-- source: t/date_formats.test:181
SELECT TIME_FORMAT("24:00:00", '%r');
--#
-- source: t/date_formats.test:182
SELECT TIME_FORMAT("00:00:00", '%r');
--#
-- source: t/date_formats.test:183
SELECT TIME_FORMAT("12:00:00", '%r');
--#
-- source: t/date_formats.test:184
SELECT TIME_FORMAT("15:00:00", '%r');
--#
-- source: t/date_formats.test:185
SELECT TIME_FORMAT("01:00:00", '%r');
--#
-- source: t/date_formats.test:186
SELECT TIME_FORMAT("25:00:00", '%r');
--#
-- source: t/date_formats.test:196
SELECT TIME_FORMAT("00:00:00", '%l %p');
--#
-- source: t/date_formats.test:197
SELECT TIME_FORMAT("01:00:00", '%l %p');
--#
-- source: t/date_formats.test:198
SELECT TIME_FORMAT("12:00:00", '%l %p');
--#
-- source: t/date_formats.test:199
SELECT TIME_FORMAT("23:00:00", '%l %p');
--#
-- source: t/date_formats.test:200
SELECT TIME_FORMAT("24:00:00", '%l %p');
--#
-- source: t/date_formats.test:201
SELECT TIME_FORMAT("25:00:00", '%l %p');
--#
-- source: t/date_formats.test:206
SELECT DATE_FORMAT('%Y-%m-%d %H:%i:%s', 1151414896);
--#
-- source: t/date_formats.test:212
select str_to_date('04 /30/2004', '%m /%d/%Y');
--#
-- source: t/date_formats.test:213
select str_to_date('04/30 /2004', '%m /%d /%Y');
--#
-- source: t/date_formats.test:214
select str_to_date('04/30/2004 ', '%m/%d/%Y ');
--#
-- source: t/date_formats.test:223
SELECT DATE_FORMAT("0000-01-01",'%W %d %M %Y') as valid_date;
--#
-- source: t/date_formats.test:224
SELECT DATE_FORMAT("0000-02-28",'%W %d %M %Y') as valid_date;
--#
-- source: t/date_formats.test:226
SELECT DATE_FORMAT("2009-01-01",'%W %d %M %Y') as valid_date;
--#
-- source: t/date_formats.test:239
SELECT LEAST('%', GET_FORMAT(datetime, 'eur'), CAST(GET_FORMAT(datetime, 'eur') AS CHAR(65535)));
--#
-- source: t/date_formats.test:255
SELECT CAST(TIME_FORMAT(NULL, '%s') AS CHAR);
--#
-- source: t/date_formats.test:256
SELECT CAST(TIME_FORMAT(NULL, '%s') AS SIGNED);
--#
-- source: t/date_formats.test:257
SELECT CAST(TIME_FORMAT(NULL, '%s') AS DECIMAL(23,6));
--#
-- source: t/date_formats.test:258
SELECT CAST(TIME_FORMAT(NULL, '%s') AS TIME);
--#
-- source: t/date_formats.test:259
SELECT CAST(TIME_FORMAT(NULL, '%s') AS DATE);
--#
-- source: t/date_formats.test:260
SELECT CAST(TIME_FORMAT(NULL, '%s') AS DATETIME);
--#
-- source: t/date_formats.test:261
SELECT TIME_FORMAT(NULL, '%s')+0e0;
--#
-- source: t/date_formats.test:273
do str_to_date(1, "%#");
--#
-- source: t/date_formats.test:280
do timestamp(date_format('2011-11-11', right("12345" + 1, 3)));
--#
-- source: t/date_formats.test:286
CREATE TABLE t1 (a varchar(10), PRIMARY KEY (a));
--#
-- source: t/date_formats.test:287
CREATE TABLE t2 (a varchar(10), b date, PRIMARY KEY(a,b));
--#
-- source: t/date_formats.test:288
CREATE TABLE t3 (a varchar(10), b TIME, PRIMARY KEY(a,b));
--#
-- source: t/date_formats.test:289
INSERT INTO t1 VALUES ('test1');
--#
-- source: t/date_formats.test:290
INSERT INTO t2 VALUES
('test1','2016-12-13'),('test1','2016-12-14'),('test1','2016-12-15');
--#
-- source: t/date_formats.test:292
INSERT INTO t3 VALUES
('test1','11:13:14'), ('test1','12:13:14'), ('test1','10:13:14');
--#
-- source: t/date_formats.test:295
ANALYZE TABLE t1, t2, t3;
--#
-- source: t/date_formats.test:298
SELECT *
FROM t1 LEFT JOIN t2
  ON t2.a = 'test1' AND t2.b = '20161213'
WHERE t1.a = 'test1';
--#
-- source: t/date_formats.test:304
SELECT *
FROM t1 LEFT JOIN t2 IGNORE INDEX(PRIMARY)
  ON t2.a = 'test1' AND t2.b = '20161213'
WHERE t1.a = 'test1';
--#
-- source: t/date_formats.test:314
SELECT b, b = '20161213',
       CASE b WHEN '20161213' then 'found' ELSE 'not found' END FROM t2;
--#
-- source: t/date_formats.test:316
SELECT b, b IN ('20161213'), b in ('20161213', 0) FROM t2;
--#
-- source: t/date_formats.test:319
SELECT b, b = '121314',
       CASE b WHEN '121314' then 'found' ELSE 'not found' END FROM t3;
--#
-- source: t/date_formats.test:321
SELECT b, b in ('121314'), b in ('121314', 0) FROM t3;
--#
-- source: t/date_formats.test:327
PREPARE ps FROM "SELECT GET_FORMAT(DATE, ?) AS val";
--#
-- source: t/date_formats.test:329
SET @null = NULL;
--#
-- source: t/date_formats.test:331
EXECUTE ps USING @null;
--#
-- source: t/date_formats.test:333
SET @iso = 'ISO';
--#
-- source: t/date_formats.test:335
EXECUTE ps USING @iso;
--#
-- source: t/date_formats.test:337
DEALLOCATE PREPARE ps;
--#
-- source: t/date_formats.test:346
SELECT STR_TO_DATE('31/11/22', '%d/%m/%Y');
--#
-- source: t/date_formats.test:347
SELECT STR_TO_DATE('2023-02-31','%Y-%m-%d');
--#
-- source: t/date_formats.test:348
SELECT STR_TO_DATE('2004.09.12 10:61:59','%Y.%m.%d %T');
--#
-- source: t/date_formats.test:349
SELECT STR_TO_DATE('0000-00-00','%Y-%m-%d');
--#
-- source: t/date_formats.test:356
SELECT STR_TO_DATE(IFNULL(PERIOD_ADD('*(+(', 0xa0),
                          BIT_OR(OCT(18446744073709551616))), '%i%m%T%V%U');
--#
-- source: t/date_formats.test:360
SELECT (ST_SIMPLIFY(PERIOD_DIFF(15898334837425003442, -9223372036854775807),
                    10) <> CURRENT_TIMESTAMP);
--#
-- source: t/dd_bootstrap_debug.test:152
SELECT t.comment FROM mysql.tables AS t, mysql.schemata AS s WHERE
  t.name = 'schemata' AND
  t.schema_id = s.id AND
  s.name = 'mysql';
--#
-- source: t/dd_column_and_index_name_collation.test:25
SELECT table_name, column_name FROM INFORMATION_SCHEMA.COLUMNS WHERE table_name= 't1' ORDER BY column_name;
--#
-- source: t/dd_column_and_index_name_collation.test:26
SELECT table_name, column_name FROM INFORMATION_SCHEMA.COLUMNS WHERE table_name= 't2' ORDER BY column_name;
--#
-- source: t/dd_column_and_index_name_collation.test:28
SELECT table_name, index_name, column_name FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_NAME= 't1' ORDER BY index_name;
--#
-- source: t/dd_column_and_index_name_collation.test:29
SELECT table_name, index_name, column_name FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_NAME= 't2' ORDER BY index_name;
--#
-- source: t/dd_debug.test:25
CREATE TABLE t1 (pk INT, col1 INT) ENGINE=InnoDB PARTITION BY KEY(pk) PARTITIONS 2;
--#
-- source: t/dd_debug.test:51
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Operating system error number .* in a file operation");
--#
-- source: t/dd_debug.test:52
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* The error means the system cannot find the path specified");
--#
-- source: t/dd_debug.test:53
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Cannot open datafile for read-only");
--#
-- source: t/dd_debug.test:54
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Cannot delete tablespace .* because it is not found in the tablespace memory cache");
--#
-- source: t/dd_debug.test:59
SET DEBUG= '+d, fail_while_storing_dd_object';
--#
-- source: t/dd_debug.test:61
CREATE SCHEMA s1;
--#
-- source: t/dd_debug.test:62
SET DEBUG= '-d, fail_while_storing_dd_object';
--#
-- source: t/dd_debug.test:68
SET DEBUG= '+d, fail_while_acquiring_dd_object';
--#
-- source: t/dd_debug.test:71
SET DEBUG= '-d, fail_while_acquiring_dd_object';
--#
-- source: t/dd_debug.test:83
SET DEBUG_SYNC= 'before_acquire_in_drop_schema SIGNAL before_acquire WAIT_FOR cont';
--#
-- source: t/dd_debug.test:87
SET DEBUG_SYNC= 'now WAIT_FOR before_acquire';
--#
-- source: t/dd_debug.test:104
SET DEBUG= '+d, pretend_no_schema_in_drop_schema';
--#
-- source: t/dd_debug.test:108
SET DEBUG= '-d, pretend_no_schema_in_drop_schema';
--#
-- source: t/dd_debug.test:112
SET DEBUG= '+d, fail_while_dropping_dd_object';
--#
-- source: t/dd_debug.test:115
SET DEBUG= '-d, fail_while_dropping_dd_object';
--#
-- source: t/dd_debug.test:119
SELECT COUNT(*) FROM mysql.schemata WHERE name LIKE 's1';
--#
-- source: t/dd_debug.test:129
CREATE TABLE t1 (pk INT PRIMARY KEY);
--#
-- source: t/dd_debug.test:135
CREATE TABLE t1 (pk INT PRIMARY KEY) TABLESPACE no_such_tablespace;
--#
-- source: t/dd_debug.test:140
SET DEBUG_SYNC= 'before_acquire_in_read_tablespace_encryption SIGNAL before_acquire WAIT_FOR cont';
--#
-- source: t/dd_debug.test:166
ALTER TABLE t1 ADD COLUMN c1 INT;
--#
-- source: t/dd_debug.test:183
CREATE TABLE v1_base_table (pk INT PRIMARY KEY);
--#
-- source: t/dd_debug.test:186
CREATE VIEW v1 AS SELECT * from v1_base_table;
--#
-- source: t/dd_debug.test:189
CREATE VIEW v1 AS SELECT pk from v1_base_table;
--#
-- source: t/dd_debug.test:195
ALTER VIEW v1 AS SELECT pk FROM t1;
--#
-- source: t/dd_debug.test:206
DROP TABLE v1_base_table;
--#
-- source: t/dd_debug.test:222
SELECT COUNT(*) FROM mysql.tablespaces WHERE name LIKE 'ts1';
--#
-- source: t/dd_debug.test:274
CREATE VIEW v1 AS SELECT * FROM t1;
--#
-- source: t/dd_debug.test:275
ALTER TABLE t1 RENAME TO t2, MODIFY COLUMN pk INTEGER;
--#
-- source: t/dd_debug.test:281
CREATE TABLE t2 (i INT);
--#
-- source: t/dd_debug.test:282
CREATE VIEW v1 AS SELECT * FROM t1, t2;
--#
-- source: t/dd_debug.test:289
CREATE TABLE t1(a INT PRIMARY KEY);
--#
-- source: t/dd_debug.test:291
ALTER TABLE t1 RENAME TO t2, ALGORITHM= COPY;
--#
-- source: t/dd_debug.test:301
CREATE TABLE t2 (fk INT, FOREIGN KEY (FK) REFERENCES t1 (PK));
--#
-- source: t/dd_debug.test:306
SELECT foreign_key_column_usage.referenced_column_name
FROM mysql.foreign_key_column_usage, mysql.foreign_keys, mysql.tables
WHERE tables.name= 't2'
AND tables.id = foreign_keys.table_id
AND foreign_keys.id = foreign_key_column_usage.foreign_key_id;
--#
-- source: t/dd_debug.test:318
CREATE TABLE t1(a INT) Engine=InnoDB;
--#
-- source: t/dd_debug.test:323
SET DEBUG_SYNC= "open_and_process_table SIGNAL kill_truncate WAIT_FOR killed";
--#
-- source: t/dd_debug.test:333
SET DEBUG_SYNC= "now WAIT_FOR kill_truncate";
--#
-- source: t/dd_debug.test:336
SET DEBUG_SYNC= "now SIGNAL killed";
--#
-- source: t/dd_debug.test:341
SET DEBUG_SYNC= "RESET";
--#
-- source: t/dd_debug.test:346
CREATE TABLE t1(pk INT PRIMARY KEY, s VARCHAR(10), FULLTEXT idx(s));
--#
-- source: t/dd_debug.test:347
SET debug = '+d,skip_dd_table_access_check';
--#
-- source: t/dd_debug.test:351
SET debug = DEFAULT;
--#
-- source: t/dd_debug_lowercase1.test:13
CREATE TABLE t1 (c1 INT PRIMARY KEY);
--#
-- source: t/dd_debug_lowercase1.test:14
CREATE TABLE t2 (c1 INT, FOREIGN KEY (c1) REFERENCES TEST.T1 (c1));
--#
-- source: t/dd_debug_lowercase1.test:17
SELECT unique_constraint_schema, referenced_table_name
  FROM information_schema.referential_constraints WHERE table_name = 't2';
--#
-- source: t/dd_debug_lowercase1.test:20
SELECT referenced_table_schema, referenced_table_name
   FROM mysql.foreign_keys, mysql.tables
  WHERE tables.name= 't2' AND foreign_keys.table_id = tables.id;
--#
-- source: t/dd_is_compatibility_cs.test:8
Failed to compress the gtid_executed table
Failed to save the set of Global Transaction Identifiers
;
--#
-- source: t/dd_is_compatibility_cs.test:34
SET information_schema_stats_expiry=default;
--#
-- source: t/dd_is_compatibility_cs.test:36
CREATE TABLE t1 (i INTEGER, KEY cached_key(i)) ENGINE=INNODB STATS_PERSISTENT=0;
--#
-- source: t/dd_is_compatibility_cs.test:37
INSERT INTO t1 VALUES (1), (2), (3), (4), (5), (6), (7), (8), (9), (10),
(11), (12), (13), (14), (15), (16), (17), (18), (19);
--#
-- source: t/dd_is_compatibility_cs.test:40
SHOW KEYS FROM t1 WHERE key_name LIKE 'cached%';
--#
-- source: t/dd_is_compatibility_cs.test:46
SET information_schema_stats_expiry=0;
--#
-- source: t/dd_is_compatibility_cs.test:49
CREATE TABLE t1 (i INTEGER, KEY latest_key(i));
--#
-- source: t/dd_is_compatibility_cs.test:50
INSERT INTO t1 VALUES (1), (2), (3), (4), (5), (6), (7), (8), (9), (10);
--#
-- source: t/dd_is_compatibility_cs.test:62
SHOW KEYS FROM t1 WHERE key_name LIKE 'latest%';
--#
-- source: t/dd_is_compatibility_cs.test:72
SHOW TABLES in mysql LIKE 'tables';
--#
-- source: t/dd_is_compatibility_cs.test:74
SHOW TABLES in mysql LIKE '%tables%';
--#
-- source: t/dd_is_compatibility_cs.test:77
SELECT table_name FROM information_schema.tables
  WHERE TABLE_NAME LIKE 'tables' AND TABLE_SCHEMA LIKE 'mysql'
  ORDER BY table_name COLLATE utf8mb3_general_ci;
--#
-- source: t/dd_is_compatibility_cs.test:81
SELECT table_name FROM information_schema.tables
  WHERE TABLE_NAME LIKE '%tables%' AND TABLE_SCHEMA LIKE 'mysql'
  ORDER BY table_name COLLATE utf8mb3_general_ci;
--#
-- source: t/dd_is_compatibility_cs.test:87
SHOW CREATE TABLE information_schema.tables;
--#
-- source: t/dd_is_compatibility_cs.test:95
SELECT table_name FROM information_schema.tables
  WHERE table_schema = 'no such schema';
--#
-- source: t/dd_is_compatibility_cs.test:99
SELECT table_name as 'table_name' FROM information_schema.tables
  WHERE table_schema = 'no such schema';
--#
-- source: t/dd_is_compatibility_cs.test:116
CREATE TABLE t1 (f1 int);
--#
-- source: t/dd_is_compatibility_cs.test:117
INSERT INTO t1 VALUES (20);
--#
-- source: t/dd_is_compatibility_cs.test:120
SELECT TABLE_NAME,
       IF(CREATE_TIME IS NULL, 'no create time', 'have create time')
  FROM INFORMATION_SCHEMA.TABLES
  WHERE TABLE_NAME='t1';
--#
-- source: t/dd_is_compatibility_cs.test:136
HANDLER information_schema.COLUMNS OPEN;
--#
-- source: t/dd_is_compatibility_cs.test:142
CREATE TABLE t1 LIKE information_schema.CHARACTER_SETS;
--#
-- source: t/dd_is_compatibility_cs.test:145
CREATE TABLE t1 AS SELECT * FROM information_schema.CHARACTER_SETS;
--#
-- source: t/dd_is_compatibility_cs.test:150
CREATE TABLE t1 LIKE information_schema.processlist;
--#
-- source: t/dd_is_compatibility_cs.test:161
SELECT table_name FROM information_schema.tables
  WHERE table_name LIKE 'no_such_table';
--#
-- source: t/dd_is_compatibility_cs.test:163
SELECT table_name AS 'table_name'
  FROM information_schema.tables
  WHERE table_name LIKE 'no_such_table';
--#
-- source: t/dd_is_compatibility_cs.test:169
CREATE VIEW v1 AS SELECT table_name
  FROM information_schema.tables
  WHERE table_schema LIKE 'information_schema'
        AND table_name NOT LIKE 'INNODB%'
        AND table_name NOT LIKE 'ndb%'
  ORDER BY table_name COLLATE utf8mb3_GENERAL_CI;
--#
-- source: t/dd_is_compatibility_cs.test:183
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES
  WHERE TABLE_NAME LIKE 'no_such_table';
--#
-- source: t/dd_is_compatibility_cs.test:189
SELECT count(*) = IF(@@lower_case_table_names = 0, 6, 11)
  FROM information_schema.tables
  WHERE table_name LIKE 'TAB%';
--#
-- source: t/dd_is_compatibility_cs.test:192
SELECT count(*) = IF(@@lower_case_table_names = 0, 5, 11)
  FROM information_schema.tables
  WHERE table_name LIKE 'tab%';
--#
-- source: t/dd_is_compatibility_cs.test:209
SELECT COUNT(*)+IF(@@lower_case_table_names=0, 1, 0) FROM
INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA='INFORMATION_SCHEMA' AND
TABLE_NAME='TABLES';
--#
-- source: t/dd_is_compatibility_cs.test:225
SET @old_join_size= @@session.max_join_size;
--#
-- source: t/dd_is_compatibility_cs.test:226
SET @@session.max_join_size= 1;
--#
-- source: t/dd_is_compatibility_cs.test:227
PREPARE ps1 FROM 'SHOW TABLES FROM no_such_schema';
--#
-- source: t/dd_is_compatibility_cs.test:228
PREPARE ps2 FROM 'SHOW TABLES FROM mysql LIKE \'%tables%\'';
--#
-- source: t/dd_is_compatibility_cs.test:230
EXECUTE ps1;
--#
-- source: t/dd_is_compatibility_cs.test:232
EXECUTE ps2;
--#
-- source: t/dd_is_compatibility_cs.test:233
DEALLOCATE PREPARE ps1;
--#
-- source: t/dd_is_compatibility_cs.test:234
DEALLOCATE PREPARE ps2;
--#
-- source: t/dd_is_compatibility_cs.test:235
SET @@session.max_join_size= @old_join_size;
--#
-- source: t/dd_is_compatibility_cs.test:247
CREATE TABLE t1(a INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: t/dd_is_compatibility_cs.test:249
call mtr.add_suppression('Skipped updating resource group metadata in InnoDB read only mode.');
--#
-- source: t/dd_is_compatibility_cs.test:310
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "CREATE TABLE t2 AS SELECT * FROM t1";
--#
-- source: t/dd_is_compatibility_cs.test:320
SELECT table_name, table_type, auto_increment, table_comment
       FROM information_schema.tables
       WHERE table_schema='test' and table_name='t2';
--#
-- source: t/dd_is_compatibility_cs.test:341
CREATE TABLE t1 (c1 INT(11) DEFAULT NULL, c2 INT(11) DEFAULT NULL);
--#
-- source: t/dd_is_compatibility_cs.test:342
INSERT INTO t1 VALUES(5, 5);
--#
-- source: t/dd_is_compatibility_cs.test:344
CREATE VIEW v1 AS SELECT A.c1 AS c1 FROM t1 A
                  WHERE EXISTS(SELECT B.c2 FROM t1 B WHERE (B.c2 = A.c1));
--#
-- source: t/dd_is_compatibility_cs.test:350
SELECT table_name, is_updatable FROM INFORMATION_SCHEMA.VIEWS
                                WHERE table_name = 'v1';
--#
-- source: t/dd_is_compatibility_cs.test:353
INSERT INTO v1 VALUES (10);
--#
-- source: t/dd_is_compatibility_cs.test:355
UPDATE v1 SET c1=25;
--#
-- source: t/dd_is_compatibility_cs.test:357
DELETE FROM v1;
--#
-- source: t/dd_is_compatibility_cs.test:376
CREATE TABLE t1(f1 int);
--#
-- source: t/dd_is_compatibility_cs.test:377
CREATE VIEW v1 AS SELECT f1+1 AS a FROM t1;
--#
-- source: t/dd_is_compatibility_cs.test:380
SELECT table_name, is_updatable FROM INFORMATION_SCHEMA.VIEWS
    WHERE table_schema != 'sys' ORDER BY table_name;
--#
-- source: t/dd_is_compatibility_cs_myisam.test:35
CREATE TABLE t1 ( a INT, KEY (a) INVISIBLE );
--#
-- source: t/dd_is_compatibility_cs_myisam.test:36
CREATE TABLE t2 ( a INT, KEY (a) INVISIBLE ) ENGINE=MyISAM;
--#
-- source: t/dd_is_compatibility_cs_myisam.test:38
SHOW KEYS FROM t2;
--#
-- source: t/dd_is_compatibility_cs_myisam.test:39
CREATE TABLE t3 ( a INT, KEY (a));
--#
-- source: t/dd_is_compatibility_cs_myisam.test:40
SHOW KEYS FROM t3;
--#
-- source: t/dd_is_compatibility_cs_myisam.test:41
ALTER TABLE t3 ALTER INDEX a INVISIBLE;
--#
-- source: t/dd_is_compatibility_cs_myisam.test:43
CREATE TABLE t4 ( a INT, KEY (a)) ENGINE=MyISAM;
--#
-- source: t/dd_is_compatibility_cs_myisam.test:44
SHOW KEYS FROM t4;
--#
-- source: t/dd_is_compatibility_cs_myisam.test:45
ALTER TABLE t4 ALTER INDEX a INVISIBLE;
--#
-- source: t/dd_is_concurrency.test:15
CREATE TABLE t1 (f1 int) COMMENT='abc';
--#
-- source: t/dd_is_concurrency.test:18
CREATE VIEW not_system_view AS
  SELECT name as table_name, comment FROM mysql.tables;
--#
-- source: t/dd_is_concurrency.test:21
SHOW CREATE VIEW not_system_view;
--#
-- source: t/dd_is_concurrency.test:34
UPDATE mysql.tables SET comment='mno' where name='t1';
--#
-- source: t/dd_is_concurrency.test:40
SELECT table_name, table_comment
  FROM INFORMATION_SCHEMA.TABLES
  WHERE table_name='t1';
--#
-- source: t/dd_is_concurrency.test:52
performance_schema.data_locks
  WHERE OBJECT_SCHEMA='mysql' AND
        OBJECT_NAME='tables' and LOCK_STATUS='WAITING';
--#
-- source: t/dd_is_concurrency.test:58
rollback;
--#
-- source: t/dd_is_concurrency.test:64
commit;
--#
-- source: t/dd_is_concurrency.test:73
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;
--#
-- source: t/dd_is_concurrency.test:88
SELECT table_name, comment
  FROM not_system_view
  WHERE table_name='t1';
--#
-- source: t/dd_is_concurrency.test:175
SELECT table_name, table_comment
  FROM INFORMATION_SCHEMA.TABLES
  WHERE table_name='t1'
  LOCK IN SHARE MODE;
--#
-- source: t/dd_is_concurrency.test:182
SELECT table_name, table_comment
  FROM INFORMATION_SCHEMA.TABLES
  WHERE table_name='t1'
  FOR UPDATE;
--#
-- source: t/dd_is_concurrency.test:212
SELECT table_name, comment
  FROM not_system_view
  WHERE table_name='t1'
  LOCK IN SHARE MODE;
--#
-- source: t/dd_is_concurrency.test:218
SELECT table_name, comment
  FROM not_system_view
  WHERE table_name='t1'
  FOR UPDATE;
--#
-- source: t/dd_is_concurrency.test:232
DROP VIEW not_system_view;
--#
-- source: t/dd_is_debug.test:7
CALL mtr.add_suppression("Could not parse key-value pairs in property string.*");
--#
-- source: t/dd_is_debug.test:14
SET SESSION debug= "+d,information_schema_fetch_table_stats";
--#
-- source: t/dd_is_debug.test:15
CREATE TABLE t1 (a VARCHAR(200), b TEXT, FULLTEXT (a,b));
--#
-- source: t/dd_is_debug.test:16
INSERT INTO t1 VALUES ('a','b');
--#
-- source: t/dd_is_debug.test:18
SELECT table_name, cardinality  FROM INFORMATION_SCHEMA.STATISTICS
  WHERE cardinality > 0 and table_schema='test';
--#
-- source: t/dd_is_debug.test:22
SET SESSION debug= "-d,information_schema_fetch_table_stats";
--#
-- source: t/dd_is_debug.test:37
SET SESSION debug="+d,sim_acq_fail_in_store_ci";
--#
-- source: t/dd_is_debug.test:41
SET SESSION debug="";
--#
-- source: t/dd_is_debug.test:47
CREATE TABLE t1(f1 INT, s VARCHAR(10));
--#
-- source: t/dd_is_debug.test:48
SELECT TABLE_NAME, CREATE_OPTIONS FROM INFORMATION_SCHEMA.TABLES
  WHERE TABLE_NAME='t1';
--#
-- source: t/dd_is_debug.test:51
update mysql.tables set options=concat(options,"abc") where name='t1';
--#
-- source: t/dd_is_debug.test:52
SET debug = '+d,continue_on_property_string_parse_failure';
--#
-- source: t/dd_is_debug.test:64
CREATE TABLE t1 (f1 INT );
--#
-- source: t/dd_is_debug.test:70
PREPARE stmt FROM 'show events';
--#
-- source: t/dd_is_debug.test:74
SET DEBUG_SYNC="after_statement_reprepare SIGNAL flush_tables WAIT_FOR continue";
--#
-- source: t/dd_is_debug.test:78
SET DEBUG_SYNC="now WAIT_FOR flush_tables";
--#
-- source: t/dd_is_debug.test:79
SET DEBUG="+d,skip_dd_table_access_check";
--#
-- source: t/dd_is_debug.test:80
FLUSH TABLES mysql.events;
--#
-- source: t/dd_is_debug.test:81
SET DEBUG="-d,skip_dd_table_access_check";
--#
-- source: t/dd_is_debug.test:98
SELECT * FROM INFORMATION_SCHEMA.EVENTS, t2;
--#
-- source: t/dd_is_debug.test:112
DROP PREPARE stmt;
--#
-- source: t/dd_is_debug.test:113
SET DEBUG_SYNC=RESET;
--#
-- source: t/dd_is_debug.test:121
CREATE SCHEMA s;
--#
-- source: t/dd_is_debug.test:122
SELECT SCHEMA_NAME, OPTIONS FROM INFORMATION_SCHEMA.SCHEMATA_EXTENSIONS
  WHERE SCHEMA_NAME = 's';
--#
-- source: t/dd_is_debug.test:126
UPDATE mysql.schemata SET options = 'abc' WHERE name = 's';
--#
-- source: t/dd_is_debug.test:127
SELECT options FROM mysql.schemata WHERE name = 's';
--#
-- source: t/dd_is_debug.test:134
DROP SCHEMA s;
--#
-- source: t/dd_is_debug_myisam.test:16
CREATE TABLE time_zone(f1 INT PRIMARY KEY) ENGINE=MyISAM;
--#
-- source: t/dd_is_debug_myisam.test:17
INSERT INTO time_zone VALUES (10);
--#
-- source: t/dd_is_debug_myisam.test:19
SET SESSION DEBUG="+d,simulate_kill_query_on_open_table";
--#
-- source: t/dd_is_debug_myisam.test:23
SELECT * FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_SCHEMA='test' AND
                                                  TABLE_NAME = 'time_zone';
--#
-- source: t/dd_is_debug_myisam.test:25
SET SESSION DEBUG="-d,simulate_kill_query_on_open_table";
--#
-- source: t/dd_is_debug_myisam.test:27
DROP TABLE time_zone;
--#
-- source: t/dd_is_gcov.test:10
SET timestamp=1;
--#
-- source: t/dd_is_gcov.test:12
use test1;
--#
-- source: t/dd_is_gcov.test:13
CREATE TABLE t1 (a1 INTEGER,
                 a2 INTEGER GENERATED ALWAYS AS (a1 * 2) STORED,
                 a3 INTEGER GENERATED ALWAYS AS (a1 * 3) VIRTUAL,
                 KEY (a1) );
--#
-- source: t/dd_is_gcov_myisam.test:25
SELECT CREATE_OPTIONS FROM INFORMATION_SCHEMA.TABLES
  WHERE TABLE_NAME='t1' OR TABLE_NAME='t2';
--#
-- source: t/dd_is_gcov_myisam.test:35
CREATE TEMPORARY TABLE t1 (
  a INTEGER NOT NULL DEFAULT 1,
  b INTEGER NOT NULL AUTO_INCREMENT PRIMARY KEY,
  c INTEGER,
  d INTEGER GENERATED ALWAYS AS (a * 2) STORED,
  e POINT NOT NULL SRID 0,
  f CHAR(30),
  g INT,
  h TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY(g), SPATIAL KEY(e), FULLTEXT(f)) engine=myisam;
--#
-- source: t/dd_is_gcov_myisam.test:46
CREATE INDEX b_index USING btree ON t1( b );
--#
-- source: t/dd_is_gcov_myisam.test:47
CREATE INDEX h_index USING hash ON t1( c );
--#
-- source: t/dd_is_gcov_myisam.test:48
CREATE INDEX g_index ON t1( f(4) ) COMMENT 'ABC';
--#
-- source: t/dd_is_gcov_myisam.test:49
CREATE INDEX r_index USING rtree ON t1( a ) USING btree;
--#
-- source: t/dd_is_gcov_myisam.test:54
SHOW FULL COLUMNS FROM t1 WHERE FIELD = 'a' OR FIELD = 'b';
--#
-- source: t/dd_is_gcov_myisam.test:55
SHOW KEYS FROM t1 WHERE KEY_NAME = 'r_index' OR KEY_NAME = 'h_index';
--#
-- source: t/dd_is_view_usage.test:8
USE db1;
--#
-- source: t/dd_is_view_usage.test:10
CREATE TABLE t1 (c1 INT);
--#
-- source: t/dd_is_view_usage.test:12
CREATE FUNCTION f2() RETURNS INT RETURN 2;
--#
-- source: t/dd_is_view_usage.test:13
CREATE VIEW v1 AS SELECT f1() AS f1;
--#
-- source: t/dd_is_view_usage.test:14
CREATE VIEW v2 AS SELECT f1, f2() AS f2  FROM v1;
--#
-- source: t/dd_is_view_usage.test:15
CREATE VIEW v3 AS SELECT c1, f2 FROM t1, v2;
--#
-- source: t/dd_is_view_usage.test:19
SELECT * FROM INFORMATION_SCHEMA.VIEW_TABLE_USAGE
  WHERE VIEW_SCHEMA='db1' ORDER BY VIEW_NAME, TABLE_NAME;
--#
-- source: t/dd_is_view_usage.test:24
SELECT * FROM INFORMATION_SCHEMA.VIEW_ROUTINE_USAGE
  WHERE TABLE_SCHEMA='db1';
--#
-- source: t/dd_is_view_usage.test:30
ALTER TABLE t1 RENAME COLUMN c1 TO c2;
--#
-- source: t/dd_is_view_usage.test:31
SELECT * FROM INFORMATION_SCHEMA.VIEW_TABLE_USAGE
  WHERE VIEW_SCHEMA='db1' AND VIEW_NAME='v3';
--#
-- source: t/dd_is_view_usage.test:33
ALTER TABLE t1 RENAME COLUMN c2 TO c1;
--#
-- source: t/dd_is_view_usage.test:41
SELECT * FROM INFORMATION_SCHEMA.VIEW_ROUTINE_USAGE
  WHERE TABLE_SCHEMA='db1' AND TABLE_NAME='v1';
--#
-- source: t/dd_is_view_usage.test:43
CREATE FUNCTION f1() RETURNS INT return 1;
--#
-- source: t/dd_is_view_usage.test:50
CREATE USER 'testuser'@'localhost';
--#
-- source: t/dd_is_view_usage.test:54
GRANT ALL ON db1.v2 TO 'testuser'@'localhost';
--#
-- source: t/dd_is_view_usage.test:61
GRANT ALL ON db1.v1 TO 'testuser'@'localhost';
--#
-- source: t/dd_is_view_usage.test:72
GRANT EXECUTE ON FUNCTION db1.f1 TO 'testuser'@'localhost';
--#
-- source: t/dd_is_view_usage.test:79
GRANT ALL ON db1.v3 TO 'testuser'@'localhost';
--#
-- source: t/dd_is_view_usage.test:86
GRANT SELECT on db1.t1 TO 'testuser'@'localhost';
--#
-- source: t/dd_is_view_usage.test:93
DROP USER 'testuser'@'localhost';
--#
-- source: t/dd_is_view_usage.test:98
DROP VIEW v1, v2, v3;
--#
-- source: t/dd_is_view_usage.test:106
CREATE VIEW v1 AS SELECT c1 FROM t1;
--#
-- source: t/dd_is_view_usage.test:109
RENAME TABLE t1 to t2;
--#
-- source: t/dd_is_view_usage.test:112
RENAME TABLE t2 to t1;
--#
-- source: t/dd_is_view_usage.test:125
CREATE USER testuser1@localhost;
--#
-- source: t/dd_is_view_usage.test:126
GRANT CREATE ON db1.* TO testuser1@localhost;
--#
-- source: t/dd_is_view_usage.test:127
GRANT SELECT ON db1.* TO testuser1@localhost;
--#
-- source: t/dd_is_view_usage.test:128
GRANT CREATE VIEW ON db1.* TO testuser1@localhost;
--#
-- source: t/dd_is_view_usage.test:129
GRANT CREATE ROUTINE ON db1.* TO testuser1@localhost;
--#
-- source: t/dd_is_view_usage.test:130
GRANT DROP ON db1.* TO testuser1@localhost;
--#
-- source: t/dd_is_view_usage.test:132
CREATE USER testuser2@localhost;
--#
-- source: t/dd_is_view_usage.test:133
GRANT CREATE ON db1.* TO testuser2@localhost;
--#
-- source: t/dd_is_view_usage.test:134
GRANT SELECT ON db1.* TO testuser2@localhost;
--#
-- source: t/dd_is_view_usage.test:135
GRANT CREATE VIEW ON db1.* TO testuser2@localhost;
--#
-- source: t/dd_is_view_usage.test:136
GRANT CREATE ROUTINE ON db1.* TO testuser2@localhost;
--#
-- source: t/dd_is_view_usage.test:137
GRANT DROP ON db1.* TO testuser2@localhost;
--#
-- source: t/dd_is_view_usage.test:143
CREATE VIEW v2 AS SELECT f1();
--#
-- source: t/dd_is_view_usage.test:146
CREATE TABLE t2(c1 INT);
--#
-- source: t/dd_is_view_usage.test:147
CREATE VIEW v3 AS SELECT c1 FROM t2;
--#
-- source: t/dd_is_view_usage.test:148
CREATE FUNCTION f2() RETURNS INT RETURN 1;
--#
-- source: t/dd_is_view_usage.test:149
CREATE VIEW v4 AS SELECT f2();
--#
-- source: t/dd_is_view_usage.test:164
DROP VIEW v1,v2;
--#
-- source: t/dd_is_view_usage.test:170
DROP VIEW v3,v4;
--#
-- source: t/dd_is_view_usage.test:176
DROP USER testuser1@localhost;
--#
-- source: t/dd_is_view_usage.test:177
DROP USER testuser2@localhost;
--#
-- source: t/dd_is_view_usage.test:184
GRANT ALL ON db1.v1 TO testuser1@localhost;
--#
-- source: t/dd_is_view_usage.test:185
GRANT ALL ON db1.t1 TO testuser1@localhost;
--#
-- source: t/dd_is_view_usage.test:192
REVOKE ALL ON db1.v1 FROM testuser1@localhost;
--#
-- source: t/dd_is_view_usage.test:200
REVOKE ALL ON db1.t1 FROM testuser1@localhost;
--#
-- source: t/dd_pfs.test:19
create schema s;
--#
-- source: t/dd_pfs.test:20
create table s.t1(i int);
--#
-- source: t/dd_pfs.test:21
create table s.t2(i int) tablespace innodb_system;
--#
-- source: t/dd_pfs.test:22
drop schema s;
--#
-- source: t/dd_pfs.test:199
SET foreign_key_checks= 0;
--#
-- source: t/dd_pfs.test:200
CREATE TABLE test.tables (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `schema_id` bigint unsigned NOT NULL,
  `name` varchar(64) COLLATE utf8mb3_bin NOT NULL,
  `type` enum('BASE TABLE','VIEW','SYSTEM VIEW') COLLATE utf8mb3_bin NOT NULL,
  `engine` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `mysql_version_id` int unsigned NOT NULL,
  `row_format` enum('Fixed','Dynamic','Compressed','Redundant','Compact','Paged') COLLATE utf8mb3_bin DEFAULT NULL,
  `collation_id` bigint unsigned DEFAULT NULL,
  `comment` varchar(2048) COLLATE utf8mb3_bin NOT NULL,
  `hidden` enum('Visible','System','SE','DDL') COLLATE utf8mb3_bin NOT NULL,
  `options` mediumtext COLLATE utf8mb3_bin,
  `se_private_data` mediumtext COLLATE utf8mb3_bin,
  `se_private_id` bigint unsigned DEFAULT NULL,
  `tablespace_id` bigint unsigned DEFAULT NULL,
  `partition_type` enum('HASH','KEY_51','KEY_55','LINEAR_HASH','LINEAR_KEY_51','LINEAR_KEY_55','RANGE','LIST','RANGE_COLUMNS','LIST_COLUMNS','AUTO','AUTO_LINEAR') COLLATE utf8mb3_bin DEFAULT NULL,
  `partition_expression` varchar(2048) COLLATE utf8mb3_bin DEFAULT NULL,
  `partition_expression_utf8` varchar(2048) COLLATE utf8mb3_bin DEFAULT NULL,
  `default_partitioning` enum('NO','YES','NUMBER') COLLATE utf8mb3_bin DEFAULT NULL,
  `subpartition_type` enum('HASH','KEY_51','KEY_55','LINEAR_HASH','LINEAR_KEY_51','LINEAR_KEY_55') COLLATE utf8mb3_bin DEFAULT NULL,
  `subpartition_expression` varchar(2048) COLLATE utf8mb3_bin DEFAULT NULL,
  `subpartition_expression_utf8` varchar(2048) COLLATE utf8mb3_bin DEFAULT NULL,
  `default_subpartitioning` enum('NO','YES','NUMBER') COLLATE utf8mb3_bin DEFAULT NULL,
  `created` timestamp NOT NULL,
  `last_altered` timestamp NOT NULL,
  `view_definition` longblob,
  `view_definition_utf8` longtext COLLATE utf8mb3_bin,
  `view_check_option` enum('NONE','LOCAL','CASCADED') COLLATE utf8mb3_bin DEFAULT NULL,
  `view_is_updatable` enum('NO','YES') COLLATE utf8mb3_bin DEFAULT NULL,
  `view_algorithm` enum('UNDEFINED','TEMPTABLE','MERGE') COLLATE utf8mb3_bin DEFAULT NULL,
  `view_security_type` enum('DEFAULT','INVOKER','DEFINER') COLLATE utf8mb3_bin DEFAULT NULL,
  `view_definer` varchar(192) COLLATE utf8mb3_bin DEFAULT NULL,
  `view_client_collation_id` bigint unsigned DEFAULT NULL,
  `view_connection_collation_id` bigint unsigned DEFAULT NULL,
  `view_column_names` longtext COLLATE utf8mb3_bin,
  `last_checked_for_upgrade_version_id` int unsigned NOT NULL,
  `engine_attribute` json DEFAULT NULL,
  `secondary_engine_attribute` json DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `schema_id` (`schema_id`,`name`),
  UNIQUE KEY `engine` (`engine`,`se_private_id`),
  KEY `engine_2` (`engine`),
  KEY `collation_id` (`collation_id`),
  KEY `tablespace_id` (`tablespace_id`),
  KEY `type` (`type`),
  KEY `view_client_collation_id` (`view_client_collation_id`),
  KEY `view_connection_collation_id` (`view_connection_collation_id`),
  KEY `type_2` (`type`,`view_definer`),
  CONSTRAINT `tables_ibfk_1` FOREIGN KEY (`schema_id`) REFERENCES test.dummy (`id`),
  CONSTRAINT `tables_ibfk_2` FOREIGN KEY (`collation_id`) REFERENCES test.dummy (`id`),
  CONSTRAINT `tables_ibfk_3` FOREIGN KEY (`tablespace_id`) REFERENCES test.dummy (`id`),
  CONSTRAINT `tables_ibfk_4` FOREIGN KEY (`view_client_collation_id`) REFERENCES test.dummy (`id`),
  CONSTRAINT `tables_ibfk_5` FOREIGN KEY (`view_connection_collation_id`) REFERENCES test.dummy (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin STATS_PERSISTENT=0 ROW_FORMAT=DYNAMIC;
--#
-- source: t/dd_pfs.test:254
SET foreign_key_checks= DEFAULT;
--#
-- source: t/dd_pfs.test:269
DROP TABLE test.tables;
--#
-- source: t/dd_pfs.test:404
CREATE TABLE s1.t_myisam(i INT) ENGINE=MYISAM;
--#
-- source: t/dd_pfs.test:405
CREATE VIEW s1.v1 AS SELECT * FROM s1.t_myisam;
--#
-- source: t/dd_pfs.test:406
SELECT * FROM s1.v1;
--#
-- source: t/dd_pfs.test:441
CREATE SCHEMA s2;
--#
-- source: t/dd_pfs.test:442
CREATE TABLE s2.t_innodb(i INT) TABLESPACE=innodb_system;
--#
-- source: t/dd_pfs.test:443
CREATE VIEW v2 AS SELECT * FROM s2.t_innodb;
--#
-- source: t/dd_pfs.test:444
SELECT * FROM v2;
--#
-- source: t/dd_pfs.test:479
CREATE SCHEMA s3;
--#
-- source: t/dd_pfs.test:480
CREATE TABLE s3.t_innodb(i INT) TABLESPACE=innodb_system;
--#
-- source: t/dd_pfs.test:481
CREATE VIEW s3.v3 AS SELECT * FROM s3.t_innodb;
--#
-- source: t/dd_pfs.test:482
SELECT * FROM s3.v3;
--#
-- source: t/dd_pfs.test:517
CREATE SCHEMA s4;
--#
-- source: t/dd_pfs.test:518
CREATE VIEW s4.v4 AS SELECT 1 AS i;
--#
-- source: t/dd_pfs.test:519
CREATE VIEW s4.v5 AS SELECT * FROM s4.v4;
--#
-- source: t/dd_pfs.test:520
SELECT * FROM s4.v5;
--#
-- source: t/dd_schema_definition_debug.test:132
CREATE TABLE dd_check_table (id INT(11) NOT NULL AUTO_INCREMENT PRIMARY KEY,
   t TEXT NOT NULL,
   row_hash VARCHAR(64) DEFAULT NULL);
--#
-- source: t/dd_schema_definition_debug.test:144
INSERT INTO dd_check_table(t)
  SELECT CONCAT(id, '-', catalog_id, '-',
    name, '-', default_collation_id, '-',
    IFNULL(options, 'NULL'))
  FROM mysql.schemata
  WHERE name = 'mysql';
--#
-- source: t/dd_schema_definition_debug.test:152
INSERT INTO dd_check_table(t)
  SELECT CONCAT(id, '-', name, '-',
    IFNULL(options, 'NULL'), '-',
    IFNULL(INSERT(se_private_data,
             INSTR(se_private_data, 'server_version'),
             20, 'server_version=x'),
      'NULL'),
    '-', comment, '-', engine)
  FROM mysql.tablespaces
  WHERE name = 'mysql';
--#
-- source: t/dd_schema_definition_debug.test:271
UPDATE dd_check_table SET row_hash = SHA2(t, 256);
--#
-- source: t/dd_schema_definition_debug.test:275
SET @old_group_concat_max_len = @@group_concat_max_len;
--#
-- source: t/dd_schema_definition_debug.test:276
SET group_concat_max_len = 100000;
--#
-- source: t/dd_schema_definition_debug.test:278
CREATE TABLE whole_schema(row_checksums LONGTEXT, checksum VARCHAR(64));
--#
-- source: t/dd_schema_definition_debug.test:279
INSERT INTO whole_schema (row_checksums)
  SELECT GROUP_CONCAT(row_hash ORDER BY id)
    FROM dd_check_table;
--#
-- source: t/dd_schema_definition_debug.test:282
UPDATE whole_schema SET checksum = SHA2(row_checksums, 256);
--#
-- source: t/dd_schema_definition_debug.test:285
< @@group_concat_max_len;
--#
-- source: t/dd_schema_definition_debug.test:296
CREATE TABLE dd_published_schema(
  version VARCHAR(20),
  lctn BOOL,
  checksum VARCHAR(64),
  PRIMARY KEY (version, lctn));
--#
-- source: t/dd_schema_definition_debug.test:303
INSERT INTO dd_published_schema
  VALUES ('80004', 0,
    '7de8b2fe214be4dbb15c3d8e4c08ab74f190bca269dd08861a4cf66ea5de1804');
--#
-- source: t/dd_schema_definition_debug.test:306
INSERT INTO dd_published_schema
  VALUES ('80004', 1,
    'f607ab08b2d2b2d93d8867ad75116655d9c942647245d7846be440ec916c440f');
--#
-- source: t/dd_schema_definition_debug.test:309
INSERT INTO dd_published_schema
  VALUES ('80011', 0,
    'e849364aeb724ff89f9d4d01bea6e933b9f0ef5087b4098a83acbe584a2f0702');
--#
-- source: t/dd_schema_definition_debug.test:312
INSERT INTO dd_published_schema
  VALUES ('80011', 1,
    'ac9e620d1fcd8389cce7660c7f7bbc0acbe3a31fd52799ef8816981bf6de73fd');
--#
-- source: t/dd_schema_definition_debug.test:315
INSERT INTO dd_published_schema
  VALUES ('80012', 0,
    '99a69f08be21df8b57153fa84f393dee3deb01ad43551d7268718db479c4d102');
--#
-- source: t/dd_schema_definition_debug.test:318
INSERT INTO dd_published_schema
  VALUES ('80012', 1,
    '3ae447b4c0b3d3575978bad87c6d8b47de6066a28d408d2ba563fb7b84f6fdfa');
--#
-- source: t/dd_schema_definition_debug.test:321
INSERT INTO dd_published_schema
  VALUES ('80013', 0,
    '2839a06b849f7f622b51ddc9ad8c8b73d8d8437a930ddbdc7224e76ab0ea65c5');
--#
-- source: t/dd_schema_definition_debug.test:324
INSERT INTO dd_published_schema
  VALUES ('80013', 1,
    'cabd11189d82dd3f93c9affa5a998d684f8ed617848d9787a38ba098472bae02');
--#
-- source: t/dd_schema_definition_debug.test:327
INSERT INTO dd_published_schema
  VALUES ('80014', 0,
    'a1602dbb8a2af87654c3880adb8dfb977d2f0fab6e3a54d8b44f5ceff7782959');
--#
-- source: t/dd_schema_definition_debug.test:330
INSERT INTO dd_published_schema
  VALUES ('80014', 1,
    'cc5651651505fe0a4ebccb74d82e6fcd9555a4bd29478e21637c95da98f4537c');
--#
-- source: t/dd_schema_definition_debug.test:334
INSERT INTO dd_published_schema
  VALUES('80016', 0,
    '53c96d1a123e9b4370aef8e9f0d0396860f78f7dd0b8e6ce89faa9c3fddd1da6');
--#
-- source: t/dd_schema_definition_debug.test:337
INSERT INTO dd_published_schema
  VALUES('80016', 1,
    '4dfe903c56e29601504a494bcc881055115b2f5d32cee32462708c233f5e1434');
--#
-- source: t/dd_schema_definition_debug.test:340
INSERT INTO dd_published_schema
  VALUES('80017', 0,
    '096c3d8c87873eb917cb03cd0a701f74e49587904836061ef9ca33c253eeb3ca');
--#
-- source: t/dd_schema_definition_debug.test:343
INSERT INTO dd_published_schema
  VALUES('80017', 1,
    '76c4ef5922cfd8e2a736e538ada4b03b6b122fbd0df2ac5abfbd999e3316b17b');
--#
-- source: t/dd_schema_definition_debug.test:346
INSERT INTO dd_published_schema
  VALUES('80021', 0,
    '80557e59b7af79e8a43e4b5efb7d5bab6a2db966935f0fe411b05b81cfdd1252');
--#
-- source: t/dd_schema_definition_debug.test:349
INSERT INTO dd_published_schema
  VALUES('80021', 1,
    '1e886824945b448e2636e16360fc2078c33cf7980d07d13d62913d8a1d33e7f5');
--#
-- source: t/dd_schema_definition_debug.test:352
INSERT INTO dd_published_schema
  VALUES('80022', 0,
    '5329f0032a5ea7cae6adcbfa5519c2aca93f8eacc99db4d9ff463320196e87e5');
--#
-- source: t/dd_schema_definition_debug.test:355
INSERT INTO dd_published_schema
  VALUES('80022', 1,
    '90493021c4a9565f9bd050481f046dbf7e0741f647397a1d8b46aaadd8581484');
--#
-- source: t/dd_schema_definition_debug.test:358
INSERT INTO dd_published_schema
  VALUES('80023', 0,
    'ba451f47c6774de7dddec4417b8a923e9ada805ec9ca68e9ef56b3ba6bd414f3');
--#
-- source: t/dd_schema_definition_debug.test:361
INSERT INTO dd_published_schema
  VALUES('80023', 1,
    '6e3311099b985c198bb3acbc88495825847dac79588dea4f0be2e4219ad7c52b');
--#
-- source: t/dd_schema_definition_debug.test:364
INSERT INTO dd_published_schema
  VALUES('80200', 0,
    'a3e8513fa7db0783beba8ced3371196cc20ecb05291a6d0cdef545f1a4e8be25');
--#
-- source: t/dd_schema_definition_debug.test:367
INSERT INTO dd_published_schema
  VALUES('80200', 1,
    '8ee19626f672bcb6e487fe3555cc9580e9de021144aa047a09446244002aaa05');
--#
-- source: t/dd_schema_definition_debug.test:370
INSERT INTO dd_published_schema
  VALUES('90000', 0,
    '86dd5133e2341df99d857ecc95b14015eb959d923a14daf05b750c608173bb28');
--#
-- source: t/dd_schema_definition_debug.test:373
INSERT INTO dd_published_schema
  VALUES('90000', 1,
    'ef7f041211ae273122471bec470459f852c72d53d00832b8ab4c51697acf9872');
--#
-- source: t/dd_schema_definition_debug.test:376
INSERT INTO dd_published_schema
  VALUES('90200', 0,
    '5415a58136cdced035b195994cb452b90fa502bf3a37d90d454d84243eafb6c1');
--#
-- source: t/dd_schema_definition_debug.test:379
INSERT INTO dd_published_schema
  VALUES('90200', 1,
    'bab8c1820f40ff7c8a8ff6776962b9e90605918637bd5345789ed703fa911fc3');
--#
-- source: t/dd_schema_definition_debug.test:382
INSERT INTO dd_published_schema
  VALUES('90500', 0,
    '1d90fc6269b2b4241a357c6af818e5639021249f7ce213ec8d6445bc6a2000e5');
--#
-- source: t/dd_schema_definition_debug.test:385
INSERT INTO dd_published_schema
  VALUES('90500', 1,
    '74da9e2f339801697f9daef2635d24c6d3bf982365d4b06dd67bd8b578e1ac1c');
--#
-- source: t/dd_schema_definition_debug.test:389
SELECT IFNULL(CONCAT('The schema checksum corresponds to DD version ',
                     version, '.'),
              CONCAT('No DD version found with schema checksum ',
                     whole_schema.checksum, '.')) AS CHECK_STATUS
  FROM dd_published_schema
    RIGHT OUTER JOIN whole_schema
    ON dd_published_schema.checksum= whole_schema.checksum;
--#
-- source: t/dd_stages.test:17
update performance_schema.threads set instrumented = 'NO' where processlist_id = connection_id();
--#
-- source: t/dd_stages.test:29
truncate table performance_schema.events_stages_history_long;
--#
-- source: t/dd_stages.test:38
insert into t1 values (1), (2), (3), (4), (5);
--#
-- source: t/dd_stages.test:44
select event_name from performance_schema.events_stages_history_long
  where thread_id = @con1_thread_id and
        event_name like '%Opening %tables' or
        event_name like '%Locking system tables' or
        event_name like '%System lock';
--#
-- source: t/dd_stages.test:56
update performance_schema.threads set instrumented = 'YES' where processlist_id = connection_id();
--#
-- source: t/dd_string.test:8
CREATE TABLE t1(i int);
--#
-- source: t/dd_string.test:13
TRUNCATE TABLE performance_schema.memory_summary_global_by_event_name;
--#
-- source: t/dd_string.test:17
CREATE TABLE baseline AS
  SELECT * FROM performance_schema.memory_summary_global_by_event_name
    WHERE EVENT_NAME = 'memory/sql/dd::String_type';
--#
-- source: t/dd_string.test:30
CREATE TABLE after_create AS
  SELECT * FROM performance_schema.memory_summary_global_by_event_name
    WHERE EVENT_NAME = 'memory/sql/dd::String_type';
--#
-- source: t/dd_string.test:63
CREATE TABLE percents (EVENT_NAME VARCHAR(512), ALLOC_PCT DECIMAL(10,3),
                       FREE_PCT DECIMAL(10,3), BYTES_ALLOC_PCT DECIMAL(10,3),
                       BYTES_FREE_PCT DECIMAL(10,3));
--#
-- source: t/dd_string.test:67
INSERT INTO percents
  SELECT
    baseline.EVENT_NAME,
    100 * ROUND(diffs.COUNT_ALLOC_DIFF / baseline.COUNT_ALLOC, 5),
    100 * ROUND(diffs.COUNT_FREE_DIFF / baseline.COUNT_FREE, 5),
    100 * ROUND(diffs.SUM_NUMBER_OF_BYTES_ALLOC_DIFF / baseline.SUM_NUMBER_OF_BYTES_ALLOC, 5),
    100 * ROUND(diffs.SUM_NUMBER_OF_BYTES_FREE_DIFF / baseline.SUM_NUMBER_OF_BYTES_FREE, 5)
  FROM diffs, baseline
  WHERE diffs.EVENT_NAME = baseline.EVENT_NAME;
--#
-- source: t/dd_string.test:83
SELECT
  baseline.EVENT_NAME AS 'PSI MEMORY EVENT NAME',
  baseline.COUNT_ALLOC AS 'BASE ALLOC',
  after_create.COUNT_ALLOC AS 'POST ALLOC',
  diffs.COUNT_ALLOC_DIFF AS DELTA,
  percents.ALLOC_PCT AS PCT_CHANGE,
  'Exceeds threshold of +19%' AS REASON
FROM baseline JOIN (after_create, diffs, percents) ON
  (baseline.EVENT_NAME = after_create.EVENT_NAME AND
   baseline.EVENT_NAME = diffs.EVENT_NAME AND
   baseline.EVENT_NAME = percents.EVENT_NAME)
WHERE percents.ALLOC_PCT > 19;
--#
-- source: t/dd_string.test:99
SELECT
  baseline.EVENT_NAME AS 'PSI MEMORY EVENT NAME',
  baseline.SUM_NUMBER_OF_BYTES_ALLOC AS 'BASE ALLOC BYTES',
  after_create.SUM_NUMBER_OF_BYTES_ALLOC AS 'POST ALLOC BYTES',
  diffs.SUM_NUMBER_OF_BYTES_ALLOC_DIFF AS DELTA,
  percents.BYTES_ALLOC_PCT AS PCT_CHANGE,
  'Exceeds threshold of +29%' AS REASON
FROM baseline JOIN (after_create, diffs, percents) ON
  (baseline.EVENT_NAME = after_create.EVENT_NAME AND
   baseline.EVENT_NAME = diffs.EVENT_NAME AND
   baseline.EVENT_NAME = percents.EVENT_NAME)
WHERE percents.BYTES_ALLOC_PCT > 29;
--#
-- source: t/dd_string.test:114
DROP TABLE percents;
--#
-- source: t/dd_string.test:115
DROP TABLE diffs;
--#
-- source: t/dd_string.test:116
DROP TABLE after_create;
--#
-- source: t/dd_string.test:118
DROP TABLE baseline;
--#
-- source: t/dd_table_access.test:15
DROP SCHEMA mysql;
--#
-- source: t/dd_table_access.test:17
CREATE SCHEMA mysql;
--#
-- source: t/dd_table_access.test:19
ALTER SCHEMA mysql DEFAULT COLLATE utf8mb3_general_ci;
--#
-- source: t/dd_table_access.test:31
CREATE TABLE table_not_white_listed (pk INTEGER PRIMARY KEY) TABLESPACE mysql;
--#
-- source: t/dd_table_access.test:33
USE mysql;
--#
-- source: t/dd_table_access.test:34
CREATE TABLE t (pk BIGINT UNSIGNED PRIMARY KEY);
--#
-- source: t/dd_table_access.test:52
SELECT @old_description:= stat_description FROM  mysql.innodb_index_stats
    WHERE database_name= 'mysql' AND table_name= 't' AND
          index_name= 'PRIMARY' AND stat_name= 'size';
--#
-- source: t/dd_table_access.test:55
UPDATE mysql.innodb_index_stats SET stat_description= 'Updated'
    WHERE database_name= 'mysql' AND table_name= 't' AND
          index_name= 'PRIMARY' AND stat_name= 'size';
--#
-- source: t/dd_table_access.test:58
SELECT stat_description FROM mysql.innodb_index_stats
    WHERE database_name= 'mysql' AND table_name= 't' AND
          index_name= 'PRIMARY' AND stat_name= 'size';
--#
-- source: t/dd_table_access.test:61
UPDATE mysql.innodb_index_stats SET stat_description= @old_description
    WHERE database_name= 'mysql' AND table_name= 't' AND
          index_name= 'PRIMARY' AND stat_name= 'size';
--#
-- source: t/dd_table_access.test:67
DROP TABLE mysql.innodb_index_stats;
--#
-- source: t/dd_table_access.test:69
CREATE TABLE mysql.innodb_index_stats(i INTEGER);
--#
-- source: t/dd_table_access.test:72
CREATE TABLE t1 SELECT * FROM mysql.innodb_index_stats;
--#
-- source: t/dd_table_access.test:78
CREATE TABLE t1 LIKE mysql.innodb_index_stats;
--#
-- source: t/dd_table_access.test:82
CREATE PROCEDURE ddse_access() CREATE TABLE mysql.innodb_index_stats(i INTEGER);
--#
-- source: t/dd_table_access.test:93
ALTER TABLE mysql.innodb_index_stats COMMENT 'Altered';
--#
-- source: t/dd_table_access.test:94
SELECT TABLE_NAME, TABLE_COMMENT FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME='innodb_index_stats';
--#
-- source: t/dd_table_access.test:97
CHECK TABLE mysql.innodb_index_stats;
--#
-- source: t/dd_table_access.test:100
ALTER TABLE mysql.innodb_index_stats COMMENT '';
--#
-- source: t/dd_upgrade_36890891.test:83
SELECT "errlog>>" AS indent, prio, data
  FROM performance_schema.error_log
 WHERE error_code IN("MY-014078", "MY-014079", "MY-015652")
 ORDER BY logged ASC;
--#
-- source: t/dd_upgrade_ci.test:58
ALTER TABLE test.t ENGINE = InnoDB;
--#
-- source: t/dd_upgrade_cs.test:53
SHOW CREATE EVENT eve;
--#
-- source: t/dd_upgrade_cs.test:54
SHOW CREATE PROCEDURE p;
--#
-- source: t/dd_upgrade_cs.test:56
SHOW CREATE TRIGGER trg;
--#
-- source: t/dd_upgrade_cs.test:104
INSERT INTO t1 VALUES (100);
--#
-- source: t/dd_upgrade_cs.test:146
SELECT TABLE_NAME, TABLE_COMMENT FROM INFORMATION_SCHEMA.TABLES
         WHERE TABLE_NAME = 'schema_auto_increment_columns' OR
               TABLE_NAME = 'schema_object_overview' OR
               TABLE_NAME = 'schema_redundant_indexes' OR
               TABLE_NAME = 'schema_unused_indexes' OR
               TABLE_NAME = 'x$schema_flattened_keys'
         ORDER BY TABLE_NAME;
--#
-- source: t/dd_upgrade_cs.test:160
SELECT COUNT(*) FROM mysql.global_grants
  WHERE user = 'mysql.session'
        AND host = 'localhost'
        AND priv = 'TABLE_ENCRYPTION_ADMIN';
--#
-- source: t/dd_upgrade_cs.test:171
GRANT TABLE_ENCRYPTION_ADMIN ON  *.* to 'mysql.session'@localhost;
--#
-- source: t/dd_upgrade_cs.test:299
SHOW CREATE TABLE test.t;
--#
-- source: t/dd_upgrade_cs.test:392
ALTER TABLE t1 ADD COLUMN col2 VARCHAR(15);
--#
-- source: t/dd_upgrade_cs.test:490
CALL max_exec_time_10pov10();
--#
-- source: t/dd_upgrade_cs.test:491
CALL invalid_hint();
--#
-- source: t/dd_upgrade_error_debug.test:48
SET DEBUG='+d,skip_dd_table_access_check';
--#
-- source: t/dd_upgrade_error_debug.test:52
SELECT mysql.schemata.name, mysql.tables.name, mysql.indexes.name,
       mysql.indexes.options
FROM mysql.tables, mysql.indexes, mysql.schemata
WHERE mysql.tables.name = 'users' AND
      mysql.schemata.name = 'test' AND
      mysql.indexes.table_id = mysql.tables.id AND
      mysql.schemata.id = mysql.tables.schema_id;
--#
-- source: t/dd_upgrade_error_debug.test:62
ALTER TABLE users ADD COLUMN active integer DEFAULT 1 NOT NULL, ALGORITHM =INSTANT;
--#
-- source: t/dd_upgrade_error_debug.test:75
ALTER TABLE users ENGINE = INNODB;
--#
-- source: t/dd_upgrade_error_debug.test:119
CREATE TABLE t2 (a VARCHAR(200), b TEXT, FULLTEXT (a,b)) charset utf8mb4;
--#
-- source: t/dd_upgrade_error_debug.test:124
SET debug='+d,skip_dd_table_access_check';
--#
-- source: t/dd_view_columns.test:12
CREATE FUNCTION sf1() RETURNS INT return 0;
--#
-- source: t/dd_view_columns.test:14
CREATE TABLE t2 (f2 INT);
--#
-- source: t/dd_view_columns.test:15
CREATE TABLE t3 (f3 INT);
--#
-- source: t/dd_view_columns.test:17
PREPARE check_view_columns FROM
  'SELECT table_name, column_name, column_type FROM information_schema.columns
   WHERE table_name= ? ORDER BY table_name, column_name';
--#
-- source: t/dd_view_columns.test:20
PREPARE check_view_status FROM
  'SELECT table_name, table_comment FROM information_schema.tables WHERE
   table_name= ?';
--#
-- source: t/dd_view_columns.test:27
EXECUTE check_view_columns USING @view;
--#
-- source: t/dd_view_columns.test:30
CREATE VIEW v2 AS SELECT * FROM t2;
--#
-- source: t/dd_view_columns.test:31
SET @view='v2';
--#
-- source: t/dd_view_columns.test:36
CREATE VIEW v3 AS SELECT * FROM v2, t3;
--#
-- source: t/dd_view_columns.test:37
SET @view='v3';
--#
-- source: t/dd_view_columns.test:42
CREATE VIEW v4 AS SELECT sf1() AS sf;
--#
-- source: t/dd_view_columns.test:43
SET @view='v4';
--#
-- source: t/dd_view_columns.test:48
create view v5 as select * from v4;
--#
-- source: t/dd_view_columns.test:49
SET @view='v5';
--#
-- source: t/dd_view_columns.test:58
ALTER TABLE t1 ADD f2 INT;
--#
-- source: t/dd_view_columns.test:59
SET @view='v1';
--#
-- source: t/dd_view_columns.test:68
ALTER TABLE t1 CHANGE f1 f1 CHAR(100);
--#
-- source: t/dd_view_columns.test:79
ALTER TABLE t2 CHANGE f2 f2 CHAR(100);
--#
-- source: t/dd_view_columns.test:94
EXECUTE check_view_status USING @view;
--#
-- source: t/dd_view_columns.test:95
ALTER TABLE t1 DROP f1;
--#
-- source: t/dd_view_columns.test:106
ALTER TABLE t2 ADD f1 DATETIME;
--#
-- source: t/dd_view_columns.test:108
ALTER TABLE t2 DROP f1;
--#
-- source: t/dd_view_columns.test:120
ALTER TABLE t1 ADD f1 int;
--#
-- source: t/dd_view_columns.test:131
ALTER TABLE t2 CHANGE f2 f5 int;
--#
-- source: t/dd_view_columns.test:148
ALTER TABLE t2 CHANGE f5 f2 int;
--#
-- source: t/dd_view_columns.test:175
CREATE TABLE t2(f4 int);
--#
-- source: t/dd_view_columns.test:190
CREATE TABLE t2(f2 int);
--#
-- source: t/dd_view_columns.test:203
RENAME TABLE t2 TO t5;
--#
-- source: t/dd_view_columns.test:209
CREATE VIEW vw AS SELECT * FROM t5;
--#
-- source: t/dd_view_columns.test:210
SET @view='vw';
--#
-- source: t/dd_view_columns.test:221
RENAME TABLE t5 to t2;
--#
-- source: t/dd_view_columns.test:230
DROP VIEW vw;
--#
-- source: t/dd_view_columns.test:239
ALTER TABLE t2 RENAME t5;
--#
-- source: t/dd_view_columns.test:257
ALTER TABLE t5 RENAME t2;
--#
-- source: t/dd_view_columns.test:318
SELECT table_schema, table_name, is_updatable FROM information_schema.views
  WHERE table_name='v2';
--#
-- source: t/dd_view_columns.test:321
ALTER VIEW v2 AS SELECT * FROM t2 GROUP BY(f2);
--#
-- source: t/dd_view_columns.test:322
CREATE VIEW vw AS SELECT * FROM v2;
--#
-- source: t/dd_view_columns.test:325
SELECT table_schema, table_name, is_updatable FROM information_schema.views
  WHERE table_name='v2' OR table_name='vw';
--#
-- source: t/dd_view_columns.test:332
ALTER VIEW v2 AS SELECT * FROM t2;
--#
-- source: t/dd_view_columns.test:346
ALTER TABLE t1 ADD f3 INT;
--#
-- source: t/dd_view_columns.test:360
EXECUTE check_view_columns using @view;
--#
-- source: t/dd_view_columns.test:362
ALTER TABLE t1 CHANGE f1 f1 INT;
--#
-- source: t/dd_view_columns.test:379
ALTER TABLE t2 CHANGE f2 f2 INT;
--#
-- source: t/dd_view_columns.test:469
DROP VIEW v1,v2,v3,v4,v5;
--#
-- source: t/dd_view_columns.test:472
DEALLOCATE PREPARE check_view_columns;
--#
-- source: t/dd_view_columns.test:473
DEALLOCATE PREPARE check_view_status;
--#
-- source: t/dd_view_columns.test:486
CREATE TABLE t1 (f1 DATETIME default '2016-11-01');
--#
-- source: t/dd_view_columns.test:489
CREATE FUNCTION f2() RETURNS INT return 2;
--#
-- source: t/dd_view_columns.test:491
CREATE VIEW v2 AS SELECT f2() AS f2;
--#
-- source: t/dd_view_columns.test:492
CREATE VIEW v1 AS SELECT v2.f2 AS f2,
                         a3.x as f3 from v2,
                  (SELECT a.x FROM (SELECT f1() AS x)
                          as a HAVING a.x=1) as a3;
--#
-- source: t/dd_view_columns.test:496
CREATE VIEW z1 AS SELECT t1.f1 AS f1, v2.f2 AS f2 FROM t1, v2;
--#
-- source: t/dd_view_columns.test:519
DROP VIEW v1, v2, z1;
--#
-- source: t/dd_view_columns.test:533
CREATE TABLE t1 ENGINE=InnoDB SELECT 1 AS i;
--#
-- source: t/dd_view_columns.test:541
CREATE TABLE t1(f1 LONGTEXT);
--#
-- source: t/dd_view_columns.test:543
CREATE FUNCTION func(param LONGTEXT) RETURNS LONGTEXT RETURN param;
--#
-- source: t/dd_view_columns.test:544
CREATE VIEW v1 AS SELECT f2 FROM t2;
--#
-- source: t/dd_view_columns.test:545
CREATE VIEW v2 AS SELECT func(f1), f2
                         FROM t1 AS stmt
                         JOIN v1 AS tab1;
--#
-- source: t/dd_view_columns.test:549
SELECT table_name, view_definition FROM information_schema.views
                                   WHERE table_name='v2';
--#
-- source: t/dd_view_columns.test:555
ALTER TABLE t2 MODIFY f2 LONGTEXT;
--#
-- source: t/dd_view_columns.test:566
DROP VIEW v1, v2;
--#
-- source: t/dd_view_columns_debug.test:24
SET DEBUG_SYNC="after_preparing_view_tables_list SIGNAL alter_view WAIT_FOR go";
--#
-- source: t/dd_view_columns_debug.test:28
SET DEBUG_SYNC='now WAIT_FOR alter_view';
--#
-- source: t/dd_view_columns_debug.test:31
ALTER VIEW v1 AS select 13;
--#
-- source: t/dd_view_columns_debug.test:32
SET DEBUG_SYNC='now SIGNAL go';
--#
-- source: t/dd_view_columns_debug.test:44
SHOW FIELDS FROM v1;
--#
-- source: t/debug_sync.test:35
SHOW VARIABLES LIKE 'DEBUG_SYNC';
--#
-- source: t/debug_sync.test:40
SET DEBUG_SYNC='p0 SIGNAL s1 WAIT_FOR s2 TIMEOUT 6 EXECUTE 2 HIT_LIMIT 3';
--#
-- source: t/debug_sync.test:41
SET DEBUG_SYNC='p0 SIGNAL s1 WAIT_FOR s2 TIMEOUT 6 EXECUTE 2';
--#
-- source: t/debug_sync.test:42
SET DEBUG_SYNC='p0 SIGNAL s1 WAIT_FOR s2 TIMEOUT 6           HIT_LIMIT 3';
--#
-- source: t/debug_sync.test:43
SET DEBUG_SYNC='p0 SIGNAL s1 WAIT_FOR s2 TIMEOUT 6';
--#
-- source: t/debug_sync.test:44
SET DEBUG_SYNC='p0 SIGNAL s1 WAIT_FOR s2           EXECUTE 2 HIT_LIMIT 3';
--#
-- source: t/debug_sync.test:45
SET DEBUG_SYNC='p0 SIGNAL s1 WAIT_FOR s2           EXECUTE 2';
--#
-- source: t/debug_sync.test:46
SET DEBUG_SYNC='p0 SIGNAL s1 WAIT_FOR s2                     HIT_LIMIT 3';
--#
-- source: t/debug_sync.test:47
SET DEBUG_SYNC='p0 SIGNAL s1 WAIT_FOR s2';
--#
-- source: t/debug_sync.test:48
SET DEBUG_SYNC='p0 SIGNAL s1                       EXECUTE 2 HIT_LIMIT 3';
--#
-- source: t/debug_sync.test:49
SET DEBUG_SYNC='p0 SIGNAL s1                       EXECUTE 2';
--#
-- source: t/debug_sync.test:50
SET DEBUG_SYNC='p0 SIGNAL s1                                 HIT_LIMIT 3';
--#
-- source: t/debug_sync.test:51
SET DEBUG_SYNC='p0 SIGNAL s1';
--#
-- source: t/debug_sync.test:52
SET DEBUG_SYNC='p0           WAIT_FOR s2 TIMEOUT 6 EXECUTE 2 HIT_LIMIT 3';
--#
-- source: t/debug_sync.test:53
SET DEBUG_SYNC='p0           WAIT_FOR s2 TIMEOUT 6 EXECUTE 2';
--#
-- source: t/debug_sync.test:54
SET DEBUG_SYNC='p0           WAIT_FOR s2 TIMEOUT 6           HIT_LIMIT 3';
--#
-- source: t/debug_sync.test:55
SET DEBUG_SYNC='p0           WAIT_FOR s2 TIMEOUT 6';
--#
-- source: t/debug_sync.test:56
SET DEBUG_SYNC='p0           WAIT_FOR s2           EXECUTE 2 HIT_LIMIT 3';
--#
-- source: t/debug_sync.test:57
SET DEBUG_SYNC='p0           WAIT_FOR s2           EXECUTE 2';
--#
-- source: t/debug_sync.test:58
SET DEBUG_SYNC='p0           WAIT_FOR s2                     HIT_LIMIT 3';
--#
-- source: t/debug_sync.test:59
SET DEBUG_SYNC='p0           WAIT_FOR s2';
--#
-- source: t/debug_sync.test:60
SET DEBUG_SYNC='p0                                           HIT_LIMIT 3';
--#
-- source: t/debug_sync.test:61
SET DEBUG_SYNC='p0 CLEAR';
--#
-- source: t/debug_sync.test:62
SET DEBUG_SYNC='p0 TEST';
--#
-- source: t/debug_sync.test:68
set debug_sync='p0 signal s1 wait_for s2 timeout 6 execute 2 hit_limit 3';
--#
-- source: t/debug_sync.test:69
set debug_sync='p0 signal s1 wait_for s2 timeout 6 execute 2';
--#
-- source: t/debug_sync.test:70
set debug_sync='p0 signal s1 wait_for s2 timeout 6           hit_limit 3';
--#
-- source: t/debug_sync.test:71
set debug_sync='p0 signal s1 wait_for s2 timeout 6';
--#
-- source: t/debug_sync.test:72
set debug_sync='p0 signal s1 wait_for s2           execute 2 hit_limit 3';
--#
-- source: t/debug_sync.test:73
set debug_sync='p0 signal s1 wait_for s2           execute 2';
--#
-- source: t/debug_sync.test:74
set debug_sync='p0 signal s1 wait_for s2                     hit_limit 3';
--#
-- source: t/debug_sync.test:75
set debug_sync='p0 signal s1 wait_for s2';
--#
-- source: t/debug_sync.test:76
set debug_sync='p0 signal s1                       execute 2 hit_limit 3';
--#
-- source: t/debug_sync.test:77
set debug_sync='p0 signal s1                       execute 2';
--#
-- source: t/debug_sync.test:78
set debug_sync='p0 signal s1                                 hit_limit 3';
--#
-- source: t/debug_sync.test:79
set debug_sync='p0 signal s1';
--#
-- source: t/debug_sync.test:80
set debug_sync='p0           wait_for s2 timeout 6 execute 2 hit_limit 3';
--#
-- source: t/debug_sync.test:81
set debug_sync='p0           wait_for s2 timeout 6 execute 2';
--#
-- source: t/debug_sync.test:82
set debug_sync='p0           wait_for s2 timeout 6           hit_limit 3';
--#
-- source: t/debug_sync.test:83
set debug_sync='p0           wait_for s2 timeout 6';
--#
-- source: t/debug_sync.test:84
set debug_sync='p0           wait_for s2           execute 2 hit_limit 3';
--#
-- source: t/debug_sync.test:85
set debug_sync='p0           wait_for s2           execute 2';
--#
-- source: t/debug_sync.test:86
set debug_sync='p0           wait_for s2                     hit_limit 3';
--#
-- source: t/debug_sync.test:87
set debug_sync='p0           wait_for s2';
--#
-- source: t/debug_sync.test:88
set debug_sync='p0                                           hit_limit 3';
--#
-- source: t/debug_sync.test:89
set debug_sync='p0 clear';
--#
-- source: t/debug_sync.test:90
set debug_sync='p0 test';
--#
-- source: t/debug_sync.test:91
set debug_sync='reset';
--#
-- source: t/debug_sync.test:98
SET DEBUG_SYNC='   p0 SIGNAL s1 WAIT_FOR s2';
--#
-- source: t/debug_sync.test:100
SET DEBUG_SYNC='p0 SIGNAL s1 WAIT_FOR s2   ';
--#
-- source: t/debug_sync.test:101
SET DEBUG_SYNC='   p0 SIGNAL s1 WAIT_FOR s2   ';
--#
-- source: t/debug_sync.test:108
SET DEBUG_SYNC='';
--#
-- source: t/debug_sync.test:110
SET DEBUG_SYNC=' ';
--#
-- source: t/debug_sync.test:112
SET DEBUG_SYNC='p0';
--#
-- source: t/debug_sync.test:114
SET DEBUG_SYNC='p0                                          EXECUTE 2';
--#
-- source: t/debug_sync.test:116
SET DEBUG_SYNC='p0                                TIMEOUT 6 EXECUTE 2';
--#
-- source: t/debug_sync.test:118
SET DEBUG_SYNC='p0                                TIMEOUT 6';
--#
-- source: t/debug_sync.test:120
SET DEBUG_SYNC='p0 WAIT_FOR s2 SIGNAL s1';
--#
-- source: t/debug_sync.test:122
SET DEBUG_SYNC='p0 WAIT_FOR s2 SIGNAL s1           EXECUTE 2';
--#
-- source: t/debug_sync.test:124
SET DEBUG_SYNC='p0 WAIT_FOR s2 SIGNAL s1 TIMEOUT 6 EXECUTE 2';
--#
-- source: t/debug_sync.test:126
SET DEBUG_SYNC='p0 WAIT_FOR s2 SIGNAL s1 TIMEOUT 6';
--#
-- source: t/debug_sync.test:128
SET DEBUG_SYNC='p0 WAIT_FOR s2 TIMEOUT 6 SIGNAL s1 EXECUTE 2';
--#
-- source: t/debug_sync.test:130
SET DEBUG_SYNC='p0 WAIT_FOR s2 TIMEOUT 6 SIGNAL s1';
--#
-- source: t/debug_sync.test:132
SET DEBUG_SYNC='p0 TIMEOUT 6 WAIT_FOR s2 EXECUTE 2';
--#
-- source: t/debug_sync.test:134
SET DEBUG_SYNC='p0 TIMEOUT 6 WAIT_FOR s2';
--#
-- source: t/debug_sync.test:136
SET DEBUG_SYNC='p0                  SIGNAL s1 TIMEOUT 6 EXECUTE 2';
--#
-- source: t/debug_sync.test:138
SET DEBUG_SYNC='p0                  SIGNAL s1 TIMEOUT 6';
--#
-- source: t/debug_sync.test:140
SET DEBUG_SYNC='p0 EXECUTE 2 SIGNAL s1 TIMEOUT 6';
--#
-- source: t/debug_sync.test:142
SET DEBUG_SYNC='p0 TIMEOUT 6 SIGNAL s1';
--#
-- source: t/debug_sync.test:144
SET DEBUG_SYNC='p0 EXECUTE 2 TIMEOUT 6 SIGNAL s1';
--#
-- source: t/debug_sync.test:146
SET DEBUG_SYNC='p0 CLEAR HIT_LIMIT 3';
--#
-- source: t/debug_sync.test:148
SET DEBUG_SYNC='CLEAR';
--#
-- source: t/debug_sync.test:150
SET DEBUG_SYNC='p0 CLEAR p0';
--#
-- source: t/debug_sync.test:152
SET DEBUG_SYNC='TEST';
--#
-- source: t/debug_sync.test:154
SET DEBUG_SYNC='p0 TEST p0';
--#
-- source: t/debug_sync.test:156
SET DEBUG_SYNC='p0 RESET';
--#
-- source: t/debug_sync.test:158
SET DEBUG_SYNC='RESET p0';
--#
-- source: t/debug_sync.test:160
SET DEBUG_SYNC='p0 RESET p0';
--#
-- source: t/debug_sync.test:162
SET DEBUG_SYNC='p0 SIGNAL ';
--#
-- source: t/debug_sync.test:164
SET DEBUG_SYNC='p0 WAIT_FOR ';
--#
-- source: t/debug_sync.test:166
SET DEBUG_SYNC='p0 SIGNAL s1 EXECUTE ';
--#
-- source: t/debug_sync.test:172
SET DEBUG_SYNCx='p0 SIGNAL s1 WAIT_FOR s2 TIMEOUT 6 EXECUTE 2 HIT_LIMIT 3';
--#
-- source: t/debug_sync.test:174
SET DEBUG_SYNC='p0 SIGNAx s1 WAIT_FOR s2 TIMEOUT 6 EXECUTE 2 HIT_LIMIT 3';
--#
-- source: t/debug_sync.test:176
SET DEBUG_SYNC='p0 SIGNAL s1 WAIT_FOx s2 TIMEOUT 6 EXECUTE 2 HIT_LIMIT 3';
--#
-- source: t/debug_sync.test:178
SET DEBUG_SYNC='p0 SIGNAL s1 WAIT_FOR s2 TIMEOUx 0 EXECUTE 2 HIT_LIMIT 3';
--#
-- source: t/debug_sync.test:180
SET DEBUG_SYNC='p0 SIGNAL s1 WAIT_FOR s2 TIMEOUT 6 EXECUTx 2 HIT_LIMIT 3';
--#
-- source: t/debug_sync.test:182
SET DEBUG_SYNC='p0 SIGNAL s1 WAIT_FOR s2 TIMEOUT 6 EXECUTE 2 HIT_LIMIx 3';
--#
-- source: t/debug_sync.test:184
SET DEBUG_SYNC='p0 CLEARx';
--#
-- source: t/debug_sync.test:186
SET DEBUG_SYNC='p0 TESTx';
--#
-- source: t/debug_sync.test:188
SET DEBUG_SYNC='RESETx';
--#
-- source: t/debug_sync.test:194
SET DEBUG_SYNC='p0 WAIT_FOR s2 TIMEOUT 0x6 EXECUTE 2 HIT_LIMIT 3';
--#
-- source: t/debug_sync.test:196
SET DEBUG_SYNC='p0 WAIT_FOR s2 TIMEOUT 6 EXECUTE 0x2 HIT_LIMIT 3';
--#
-- source: t/debug_sync.test:198
SET DEBUG_SYNC='p0 WAIT_FOR s2 TIMEOUT 7 EXECUTE 2 HIT_LIMIT 0x3';
--#
-- source: t/debug_sync.test:204
SET DEBUG_SYNC= 7;
--#
-- source: t/debug_sync.test:215
SET @myvar= 'now SIGNAL from_myvar';
--#
-- source: t/debug_sync.test:216
SET DEBUG_SYNC= @myvar;
--#
-- source: t/debug_sync.test:219
SET DEBUG_SYNC= LEFT('now SIGNAL from_function_cut_here', 24);
--#
-- source: t/debug_sync.test:243
SET DEBUG_SYNC= 'now SIGNAL something';
--#
-- source: t/debug_sync.test:247
SET DEBUG_SYNC= 'now WAIT_FOR nothing TIMEOUT 0';
--#
-- source: t/debug_sync.test:251
SET DEBUG_SYNC= 'now SIGNAL nothing';
--#
-- source: t/debug_sync.test:258
SET DEBUG_SYNC= 'now SIGNAL something EXECUTE 0';
--#
-- source: t/debug_sync.test:260
SET DEBUG_SYNC= 'now WAIT_FOR anotherthing TIMEOUT 0 EXECUTE 0';
--#
-- source: t/debug_sync.test:266
SET DEBUG_SYNC= 'now HIT_LIMIT 1';
--#
-- source: t/debug_sync.test:274
SET DEBUG_SYNC= 'p1abcd   SIGNAL s1 EXECUTE 2';
--#
-- source: t/debug_sync.test:275
SET DEBUG_SYNC= 'p2abc    SIGNAL s2 EXECUTE 2';
--#
-- source: t/debug_sync.test:276
SET DEBUG_SYNC= 'p9abcdef SIGNAL s9 EXECUTE 2';
--#
-- source: t/debug_sync.test:277
SET DEBUG_SYNC= 'p4a      SIGNAL s4 EXECUTE 2';
--#
-- source: t/debug_sync.test:278
SET DEBUG_SYNC= 'p5abcde  SIGNAL s5 EXECUTE 2';
--#
-- source: t/debug_sync.test:279
SET DEBUG_SYNC= 'p6ab     SIGNAL s6 EXECUTE 2';
--#
-- source: t/debug_sync.test:280
SET DEBUG_SYNC= 'p7       SIGNAL s7 EXECUTE 2';
--#
-- source: t/debug_sync.test:281
SET DEBUG_SYNC= 'p8abcdef SIGNAL s8 EXECUTE 2';
--#
-- source: t/debug_sync.test:282
SET DEBUG_SYNC= 'p3abcdef SIGNAL s3 EXECUTE 2';
--#
-- source: t/debug_sync.test:286
SET DEBUG_SYNC= 'p4a      TEST';
--#
-- source: t/debug_sync.test:288
SET DEBUG_SYNC= 'p1abcd   TEST';
--#
-- source: t/debug_sync.test:290
SET DEBUG_SYNC= 'p7       TEST';
--#
-- source: t/debug_sync.test:292
SET DEBUG_SYNC= 'p9abcdef TEST';
--#
-- source: t/debug_sync.test:294
SET DEBUG_SYNC= 'p3abcdef TEST';
--#
-- source: t/debug_sync.test:299
SET DEBUG_SYNC= 'p1abcd   CLEAR';
--#
-- source: t/debug_sync.test:300
SET DEBUG_SYNC= 'p2abc    CLEAR';
--#
-- source: t/debug_sync.test:301
SET DEBUG_SYNC= 'p5abcde  CLEAR';
--#
-- source: t/debug_sync.test:302
SET DEBUG_SYNC= 'p6ab     CLEAR';
--#
-- source: t/debug_sync.test:303
SET DEBUG_SYNC= 'p8abcdef CLEAR';
--#
-- source: t/debug_sync.test:304
SET DEBUG_SYNC= 'p9abcdef CLEAR';
--#
-- source: t/debug_sync.test:305
SET DEBUG_SYNC= 'p3abcdef CLEAR';
--#
-- source: t/debug_sync.test:306
SET DEBUG_SYNC= 'p4a      CLEAR';
--#
-- source: t/debug_sync.test:307
SET DEBUG_SYNC= 'p7       CLEAR';
--#
-- source: t/debug_sync.test:326
CREATE USER mysqltest_1@localhost;
--#
-- source: t/debug_sync.test:327
GRANT SUPER ON *.* TO mysqltest_1@localhost;
--#
-- source: t/debug_sync.test:334
DROP USER mysqltest_1@localhost;
--#
-- source: t/debug_sync.test:336
CREATE USER mysqltest_2@localhost;
--#
-- source: t/debug_sync.test:337
GRANT ALL ON *.* TO mysqltest_2@localhost;
--#
-- source: t/debug_sync.test:338
REVOKE SUPER,SYSTEM_VARIABLES_ADMIN,SESSION_VARIABLES_ADMIN ON *.* FROM mysqltest_2@localhost;
--#
-- source: t/debug_sync.test:346
DROP USER mysqltest_2@localhost;
--#
-- source: t/debug_sync.test:361
SET DEBUG_SYNC= 'before_lock_tables_takes_lock
      SIGNAL opened WAIT_FOR flushed';
--#
-- source: t/debug_sync.test:366
SET DEBUG_SYNC= 'now WAIT_FOR opened';
--#
-- source: t/debug_sync.test:367
SET DEBUG_SYNC= 'after_flush_unlock SIGNAL flushed';
--#
-- source: t/debug_sync2.test:7
SET SESSION DEBUG_SYNC= 'RESET';
--#
-- source: t/debug_sync2.test:9
CREATE TABLE t1 (pk INT, PRIMARY KEY(pk));
--#
-- source: t/debug_sync2.test:13
SET SESSION sql_mode=TRADITIONAL;
--#
-- source: t/debug_sync2.test:14
SET SESSION autocommit=1;
--#
-- source: t/debug_sync2.test:19
SET SESSION debug_sync='write_row_replace SIGNAL go_ahead1 WAIT_FOR comes_never ';
--#
-- source: t/debug_sync2.test:21
REPLACE INTO t1 ( pk ) VALUES ( 1 );
--#
-- source: t/debug_sync2.test:33
INSERT INTO t1 VALUES (0);
--#
-- source: t/debug_sync2.test:34
INSERT INTO t2 VALUES (0);
--#
-- source: t/debug_sync2.test:41
SET DEBUG_SYNC=
  'lock_wait_suspend_thread_enter SIGNAL blocked WAIT_FOR delete';
--#
-- source: t/debug_sync2.test:48
SET DEBUG_SYNC= 'lock_wait_suspend_thread_enter SIGNAL delete';
--#
-- source: t/debug_sync_myisam.test:27
CREATE TABLE t1 (c1 INT) ENGINE=myisam;
--#
-- source: t/debug_sync_myisam.test:45
SET DEBUG_SYNC= 'wait_for_lock SIGNAL locked EXECUTE 2';
--#
-- source: t/debug_sync_myisam.test:51
SET DEBUG_SYNC= 'now WAIT_FOR locked';
--#
-- source: t/debug_sync_myisam.test:53
SELECT RELEASE_LOCK('mysqltest_lock');
--#
-- source: t/default.test:9
drop table if exists t1,t2,t3,t4,t5,t6;
--#
-- source: t/default.test:16
CREATE TABLE t1 (a varchar(30) binary NOT NULL DEFAULT ' ',
                 b varchar(1) binary NOT NULL DEFAULT ' ',
		 c varchar(4) binary NOT NULL DEFAULT '0000',
		 d tinyblob NULL,
		 e tinyblob NULL,
		 f tinyblob NULL,
		 g tinyblob NULL,
		 h tinyblob NULL,
		 i tinyblob NULL,
		 j tinyblob NULL,
		 k tinyblob NULL,
		 l tinyblob NULL,
		 m tinyblob NULL,
		 n tinyblob NULL,
		 o tinyblob NULL,
		 p tinyblob NULL,
                 q varchar(30) binary NOT NULL DEFAULT ' ',
                 r varchar(30) binary NOT NULL DEFAULT ' ',
		 s tinyblob NULL,
                 t varchar(4) binary NOT NULL DEFAULT ' ',
                 u varchar(1) binary NOT NULL DEFAULT ' ',
                 v varchar(30) binary NOT NULL DEFAULT ' ',
                 w varchar(30) binary NOT NULL DEFAULT ' ',
		 x tinyblob NULL,
                 y varchar(5) binary NOT NULL DEFAULT ' ',
                 z varchar(20) binary NOT NULL DEFAULT ' ',
                 a1 varchar(30) binary NOT NULL DEFAULT ' ',
		 b1 tinyblob NULL)
ENGINE=InnoDB DEFAULT CHARACTER SET = latin1 COLLATE latin1_bin;
--#
-- source: t/default.test:47
INSERT into t1 (b) values ('1');
--#
-- source: t/default.test:51
CREATE TABLE t2 (a varchar(30) binary NOT NULL DEFAULT ' ',
                 b varchar(1) binary NOT NULL DEFAULT ' ',
		 c varchar(4) binary NOT NULL DEFAULT '0000',
		 d tinyblob NULL,
		 e tinyblob NULL,
		 f tinyblob NULL,
		 g tinyblob NULL,
		 h tinyblob NULL,
		 i tinyblob NULL,
		 j tinyblob NULL,
		 k tinyblob NULL,
		 l tinyblob NULL,
		 m tinyblob NULL,
		 n tinyblob NULL,
		 o tinyblob NULL,
		 p tinyblob NULL,
                 q varchar(30) binary NOT NULL DEFAULT ' ',
                 r varchar(30) binary NOT NULL DEFAULT ' ',
		 s tinyblob NULL,
                 t varchar(4) binary NOT NULL DEFAULT ' ',
                 u varchar(1) binary NOT NULL DEFAULT ' ',
                 v varchar(30) binary NOT NULL DEFAULT ' ',
                 w varchar(30) binary NOT NULL DEFAULT ' ',
		 x tinyblob NULL,
                 y varchar(5) binary NOT NULL DEFAULT ' ',
                 z varchar(20) binary NOT NULL DEFAULT ' ',
                 a1 varchar(30) binary NOT NULL DEFAULT ' ',
		 b1 tinyblob NULL)
DEFAULT CHARACTER SET = latin1 COLLATE latin1_bin;
--#
-- source: t/default.test:82
INSERT into t2 (b) values ('1');
--#
-- source: t/default.test:110
create table bug20691 (i int, d datetime NOT NULL, dn datetime not null default '0000-00-00 00:00:00');
--#
-- source: t/default.test:112
insert into bug20691 (i) values (2);
--#
-- source: t/default.test:113
desc bug20691;
--#
-- source: t/default.test:115
insert into bug20691 (i) values (4);
--#
-- source: t/default.test:117
SET sql_mode = 'ALLOW_INVALID_DATES';
--#
-- source: t/default.test:122
select * from bug20691 order by i asc;
--#
-- source: t/default.test:123
drop table bug20691;
--#
-- source: t/default.test:126
create table bug20691 (
  a set('one', 'two', 'three') not null,
  b enum('small', 'medium', 'large', 'enormous', 'ellisonego') not null,
  c time not null,
  d date not null,
  e int not null,
  f long not null,
  g blob not null,
  h datetime not null,
  i decimal not null,
  x int);
--#
-- source: t/default.test:137
insert into bug20691 values (2, 3, 5, '0007-01-01', 11, 13, 17, '0019-01-01 00:00:00', 23, 1);
--#
-- source: t/default.test:138
insert into bug20691 (x) values (2);
--#
-- source: t/default.test:139
insert into bug20691 values (2, 3, 5, '0007-01-01', 11, 13, 17, '0019-01-01 00:00:00', 23, 3);
--#
-- source: t/default.test:141
select * from bug20691 order by x asc;
--#
-- source: t/default.test:144
create table t1 (id int not null);
--#
-- source: t/default.test:147
create view v1 (c) as select id from t1;
--#
-- source: t/default.test:157
create table t1 (a int unique);
--#
-- source: t/default.test:158
create table t2 (b int default 10);
--#
-- source: t/default.test:160
insert into t2 (b) values (1);
--#
-- source: t/default.test:162
insert into t1 (a) select b from t2 on duplicate key update a=default;
--#
-- source: t/default.test:199
CREATE TABLE t1 (f1 BINARY(6)  NOT NULL DEFAULT 0x414243FAFA00,
                 f2 VARCHAR(6) CHARACTER SET ujis DEFAULT 0xA4A2,
                 f3 BIT(4) DEFAULT b'1101');
--#
-- source: t/default.test:214
SELECT data_type,character_set_name,
       column_default
  FROM information_schema.columns
 WHERE table_name='t1'
   AND column_name='f1';
--#
-- source: t/default.test:242
SELECT data_type,
       character_set_name,
       column_default
  FROM information_schema.columns
 WHERE table_name='t1'
   AND column_name='f3';
--#
-- source: t/default.test:255
SELECT "--base--";
--#
-- source: t/default.test:256
SELECT HEX(f1),HEX(f2),HEX(f3) FROM t1;
--#
-- source: t/default.test:275
SELECT "--base,dump--";
--#
-- source: t/default_as_expr.test:4
CREATE TABLE t1 (i int, b JSON DEFAULT (JSON_OBJECT("key", i)));
--#
-- source: t/default_as_expr.test:5
INSERT INTO t1(i) VALUES (1);
--#
-- source: t/default_as_expr.test:6
INSERT INTO t1 SET i = 10;
--#
-- source: t/default_as_expr.test:8
INSERT INTO t1 SET i = 20, b = DEFAULT;
--#
-- source: t/default_as_expr.test:9
INSERT INTO t1(i, b) VALUES (3, JSON_OBJECT("key", 3));
--#
-- source: t/default_as_expr.test:10
INSERT INTO t1 SET i = 30, b = JSON_OBJECT("key", 30);
--#
-- source: t/default_as_expr.test:18
CREATE TABLE t1 (i int, b char(255) DEFAULT (sha2(i, 0)), INDEX (b(10)));
--#
-- source: t/default_as_expr.test:21
INSERT INTO t1(i, b) VALUES (3, "some string");
--#
-- source: t/default_as_expr.test:28
CREATE TABLE t1 (i int);
--#
-- source: t/default_as_expr.test:29
INSERT INTO t1(i) VALUES (1),(2);
--#
-- source: t/default_as_expr.test:30
ALTER TABLE t1 ADD COLUMN b JSON DEFAULT (JSON_OBJECT("key",i));
--#
-- source: t/default_as_expr.test:31
INSERT INTO t1(i) VALUES (3);
--#
-- source: t/default_as_expr.test:33
INSERT INTO t1(i, b) VALUES (5, JSON_OBJECT("key", 5));
--#
-- source: t/default_as_expr.test:42
ALTER TABLE t1 ADD COLUMN b JSON;
--#
-- source: t/default_as_expr.test:43
ALTER TABLE t1 ALTER COLUMN b SET DEFAULT (JSON_OBJECT("key",i));
--#
-- source: t/default_as_expr.test:56
ALTER TABLE t1 ADD COLUMN b JSON DEFAULT (JSON_ARRAY());
--#
-- source: t/default_as_expr.test:57
INSERT INTO t1(i) VALUES (4);
--#
-- source: t/default_as_expr.test:58
ALTER TABLE t1 CHANGE COLUMN b new_b JSON DEFAULT (JSON_OBJECT("key",i));
--#
-- source: t/default_as_expr.test:59
INSERT INTO t1(i) VALUES (5);
--#
-- source: t/default_as_expr.test:61
INSERT INTO t1(i, new_b) VALUES (7, JSON_OBJECT("key", 7));
--#
-- source: t/default_as_expr.test:65
CREATE TABLE t1 (i int, b int DEFAULT (123 * 1));
--#
-- source: t/default_as_expr.test:67
ALTER TABLE t1 CHANGE COLUMN i new_i JSON DEFAULT (JSON_ARRAY(b));
--#
-- source: t/default_as_expr.test:77
ALTER TABLE t1 MODIFY COLUMN b JSON DEFAULT (JSON_OBJECT("key",i)) FIRST;
--#
-- source: t/default_as_expr.test:80
INSERT INTO t1(i, b) VALUES (7, JSON_OBJECT("key", 7));
--#
-- source: t/default_as_expr.test:86
ALTER TABLE t1 MODIFY COLUMN i JSON DEFAULT (JSON_ARRAY(b)) FIRST;
--#
-- source: t/default_as_expr.test:92
CREATE TABLE t1 (i JSON DEFAULT (JSON_ARRAY(b)), b int DEFAULT 123);
--#
-- source: t/default_as_expr.test:94
CREATE TABLE t1 (b int DEFAULT 123, i JSON DEFAULT (JSON_ARRAY(b)));
--#
-- source: t/default_as_expr.test:97
CREATE TABLE t1 (i JSON DEFAULT (JSON_ARRAY(b)), b int DEFAULT (123 * 1));
--#
-- source: t/default_as_expr.test:98
CREATE TABLE t1 (b int DEFAULT (123 * 1), i JSON DEFAULT (JSON_ARRAY(b)));
--#
-- source: t/default_as_expr.test:105
CREATE TABLE t1 (i int, b JSON);
--#
-- source: t/default_as_expr.test:111
ALTER TABLE t1 ALTER COLUMN b DROP DEFAULT;
--#
-- source: t/default_as_expr.test:112
INSERT INTO t1(i, b) VALUES (6, NULL);
--#
-- source: t/default_as_expr.test:120
CREATE TABLE t1 (id int(11) PRIMARY KEY auto_increment,
                 f1 JSON DEFAULT (JSON_OBJECT("key", id)));
--#
-- source: t/default_as_expr.test:127
CREATE TABLE t1 (a varchar(64), b varchar(1024) DEFAULT (load_file(a)));
--#
-- source: t/default_as_expr.test:132
CREATE TABLE t1 (f1 JSON DEFAULT (JSON_OBJECT("key", id)), id int(11));
--#
-- source: t/default_as_expr.test:133
INSERT INTO t1(id) VALUES(1), (2), (3);
--#
-- source: t/default_as_expr.test:140
CREATE TABLE t1 (id char(2) DEFAULT (uuid()));
--#
-- source: t/default_as_expr.test:159
CREATE TABLE t1 (id char(36) DEFAULT (uuid()));
--#
-- source: t/default_as_expr.test:161
CREATE TABLE t2 as SELECT * from t1;
--#
-- source: t/default_as_expr.test:163
CREATE TABLE t3 LIKE t1;
--#
-- source: t/default_as_expr.test:166
SELECT LENGTH(id) FROM t1;
--#
-- source: t/default_as_expr.test:187
CREATE TABLE t3 (a INT PRIMARY KEY,
d INT DEFAULT (-a + 1),
c INT DEFAULT (-d)
);
--#
-- source: t/default_as_expr.test:197
ALTER TABLE t3 DROP COLUMN d;
--#
-- source: t/default_as_expr.test:204
SELECT COLUMN_NAME, COLUMN_DEFAULT, DATA_TYPE, EXTRA, GENERATION_EXPRESSION
FROM information_schema.columns WHERE table_name= "t1";
--#
-- source: t/default_as_expr.test:215
CREATE TABLE test (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  data VARCHAR(64) DEFAULT NULL,
  something VARCHAR(64) NOT NULL DEFAULT (CONCAT ('[', data, ']')),
  PRIMARY KEY (id)
);
--#
-- source: t/default_as_expr.test:223
SELECT * FROM test;
--#
-- source: t/default_as_expr.test:226
DROP TABLE test;
--#
-- source: t/default_as_expr.test:232
CREATE TABLE t(i INT, b TINYBLOB  DEFAULT (repeat('b', i)));
--#
-- source: t/default_as_expr.test:238
SELECT i, length(b) FROM t;
--#
-- source: t/default_as_expr.test:241
CREATE TABLE t(i INT);
--#
-- source: t/default_as_expr.test:242
INSERT INTO t values(254), (255), (256);
--#
-- source: t/default_as_expr.test:244
ALTER TABLE t ADD COLUMN b TINYBLOB DEFAULT (repeat('b', i));
--#
-- source: t/default_as_expr.test:246
DELETE FROM t where i = 256;
--#
-- source: t/default_as_expr.test:247
ALTER TABLE t ADD COLUMN b TINYBLOB;
--#
-- source: t/default_as_expr.test:249
ALTER TABLE t ALTER COLUMN b SET DEFAULT (repeat('b', i));
--#
-- source: t/default_as_expr.test:255
ALTER TABLE t ALTER COLUMN b DROP DEFAULT;
--#
-- source: t/default_as_expr.test:257
INSERT INTO t(i) values(128);
--#
-- source: t/default_as_expr.test:267
CREATE TABLE t(i BIGINT, b MEDIUMBLOB  DEFAULT (repeat('b', i)));
--#
-- source: t/default_as_expr.test:276
CREATE TABLE t(i BIGINT);
--#
-- source: t/default_as_expr.test:277
INSERT INTO t values(16777214), (16777215), (16777216);
--#
-- source: t/default_as_expr.test:279
ALTER TABLE t ADD COLUMN b MEDIUMBLOB DEFAULT (repeat('b', i));
--#
-- source: t/default_as_expr.test:281
DELETE FROM t where i = 16777216;
--#
-- source: t/default_as_expr.test:282
ALTER TABLE t ADD COLUMN b MEDIUMBLOB;
--#
-- source: t/default_as_expr.test:302
CREATE TABLE t(i INT, b BLOB DEFAULT (repeat('b', i)));
--#
-- source: t/default_as_expr.test:312
INSERT INTO t values(65534), (65535), (65536);
--#
-- source: t/default_as_expr.test:314
ALTER TABLE t ADD COLUMN b BLOB DEFAULT (repeat('b', i));
--#
-- source: t/default_as_expr.test:316
DELETE FROM t where i = 65536;
--#
-- source: t/default_as_expr.test:317
ALTER TABLE t ADD COLUMN b BLOB;
--#
-- source: t/default_as_expr.test:336
CREATE TABLE t(i BIGINT, b LONGBLOB  DEFAULT (repeat('b', i)));
--#
-- source: t/default_as_expr.test:374
CREATE TABLE t(i INT, b VARCHAR(20) DEFAULT (repeat('b', i)));
--#
-- source: t/default_as_expr.test:380
CREATE TABLE t1(a INT PRIMARY KEY, b GEOMETRY NOT NULL DEFAULT
                (ST_GEOMFROMTEXT('LINESTRING(0 0,9.299720368548e18 0,0 0,0 0)')));
--#
-- source: t/default_as_expr.test:384
INSERT INTO t1 VALUES(3, (ST_GEOMFROMTEXT('LINESTRING(0 0,9.2234818 0,0 0,0 0)')));
--#
-- source: t/default_as_expr.test:385
SELECT a, ST_AsText(b) FROM t1;
--#
-- source: t/default_as_expr.test:392
CREATE TABLE t1 (a INT, b TIMESTAMP DEFAULT (TIMESTAMPADD(MINUTE, 1,'2003-01-02'))
                 ON UPDATE NOW());
--#
-- source: t/default_as_expr.test:395
INSERT INTO t1(a) VALUES (5);
--#
-- source: t/default_as_expr.test:397
SET timestamp= 1038401397;
--#
-- source: t/default_as_expr.test:398
UPDATE t1 SET a = 10 WHERE a = 5;
--#
-- source: t/default_as_expr.test:403
CREATE TABLE t1 (a INT, b TIMESTAMP NOT NULL DEFAULT (TIMESTAMPADD(MINUTE, 1,'2003-01-02')));
--#
-- source: t/default_as_expr.test:405
insert into t1(a) values (1);
--#
-- source: t/default_as_expr.test:408
CREATE TABLE t1 (a INT, c TIMESTAMP DEFAULT (TIMESTAMPADD(MINUTE, 5,'2003-01-02')));
--#
-- source: t/default_as_expr.test:410
INSERT INTO t1(a) VALUES (5),(6);
--#
-- source: t/default_as_expr.test:411
ALTER TABLE t1 ADD COLUMN d TIMESTAMP DEFAULT (TIMESTAMPADD(MINUTE, 10,'2003-01-03')) ON UPDATE CURRENT_TIMESTAMP;
--#
-- source: t/default_as_expr.test:416
ALTER TABLE t1 DROP COLUMN d;
--#
-- source: t/default_as_expr.test:417
ALTER TABLE t1 ADD COLUMN d TIMESTAMP DEFAULT (TIMESTAMPADD(MINUTE, 15,'2003-01-04'));
--#
-- source: t/default_as_expr.test:424
CREATE TABLE t1 (i INT, b char(255) DEFAULT (sha2(i, 0)));
--#
-- source: t/default_as_expr.test:433
CREATE TABLE t1 (i INT, b char(255) DEFAULT (sha2(i, 0)), j INT GENERATED ALWAYS AS (i*2));
--#
-- source: t/default_as_expr.test:446
CREATE TABLE t(a int);
--#
-- source: t/default_as_expr.test:447
ALTER TABLE t ADD COLUMN b int DEFAULT(
date_sub(a, INTERVAL A MONTH));
--#
-- source: t/default_as_expr.test:450
ALTER TABLE t ADD COLUMN c int DEFAULT (SUM(a));
--#
-- source: t/default_as_expr.test:456
CREATE TABLE t1 (b double DEFAULT (rand()));
--#
-- source: t/default_as_expr.test:463
CREATE TABLE t1 (a varchar(30), b VARCHAR(100) DEFAULT (statement_digest(a)));
--#
-- source: t/default_as_expr.test:464
INSERT INTO t1 (a) VALUES ("SELECT 1;");
--#
-- source: t/default_as_expr.test:470
CREATE TABLE t1 (a varchar(30), b varchar(100) DEFAULT (statement_digest_text(a)));
--#
-- source: t/default_as_expr.test:471
INSERT INTO t1 (a) VALUES ("SELECT 2;");
--#
-- source: t/default_as_expr.test:477
CREATE TABLE t1 (a datetime DEFAULT (curdate()));
--#
-- source: t/default_as_expr.test:491
CREATE TABLE t1 (a datetime DEFAULT (current_date));
--#
-- source: t/default_as_expr.test:505
CREATE TABLE t1 (a datetime DEFAULT (current_time));
--#
-- source: t/default_as_expr.test:519
CREATE TABLE t1 (a datetime DEFAULT (current_timestamp));
--#
-- source: t/default_as_expr.test:526
CREATE TABLE t1 (a datetime DEFAULT (localtime()));
--#
-- source: t/default_as_expr.test:540
CREATE TABLE t1 (a datetime DEFAULT (curtime()));
--#
-- source: t/default_as_expr.test:547
CREATE TABLE t1 (a datetime, b varchar(20) DEFAULT (localtimestamp()));
--#
-- source: t/default_as_expr.test:548
INSERT INTO t1(a) VALUES (now());
--#
-- source: t/default_as_expr.test:561
CREATE TABLE t1 (a datetime, b varchar(20) DEFAULT (now()));
--#
-- source: t/default_as_expr.test:568
CREATE TABLE t1 (b varchar(100) DEFAULT (sysdate()));
--#
-- source: t/default_as_expr.test:575
CREATE TABLE t1 (a datetime, b INT DEFAULT (unix_timestamp()));
--#
-- source: t/default_as_expr.test:582
CREATE TABLE t1 (a datetime, b datetime DEFAULT (utc_date()));
--#
-- source: t/default_as_expr.test:589
CREATE TABLE t1 (a datetime, b datetime DEFAULT (utc_time()));
--#
-- source: t/default_as_expr.test:596
CREATE TABLE t1 (a datetime, b datetime DEFAULT (utc_timestamp()));
--#
-- source: t/default_as_expr.test:603
CREATE TABLE t1 (a int DEFAULT (connection_id()));
--#
-- source: t/default_as_expr.test:610
CREATE TABLE t1 (a varchar(1024), b varchar(1024) DEFAULT (database()));
--#
-- source: t/default_as_expr.test:617
CREATE TABLE t1 (a varchar(288) DEFAULT (CURRENT_USER()));
--#
-- source: t/default_as_expr.test:624
CREATE TABLE t1 (a varchar(288) DEFAULT (SESSION_USER()));
--#
-- source: t/default_as_expr.test:631
CREATE TABLE t1 (a varchar(288) DEFAULT (USER()));
--#
-- source: t/default_as_expr.test:642
CREATE TABLE t1 (a varchar(1024), b varchar(1024) DEFAULT (found_rows()));
--#
-- source: t/default_as_expr.test:646
CREATE TABLE t1 (a varchar(1024), b varchar(1024) DEFAULT (is_free_lock(a)));
--#
-- source: t/default_as_expr.test:648
CREATE TABLE t1 (a varchar(1024), b varchar(1024) DEFAULT (is_used_lock(a)));
--#
-- source: t/default_as_expr.test:650
CREATE TABLE t1 (a int DEFAULT (last_insert_id()));
--#
-- source: t/default_as_expr.test:652
CREATE TABLE t1 (a int DEFAULT (row_count()));
--#
-- source: t/default_as_expr.test:656
CREATE TABLE t1 (a varchar(1024), b varchar(1024) DEFAULT (version()));
--#
-- source: t/default_as_expr.test:659
CREATE TABLE t1 (id char(40) DEFAULT (uuid()) DEFAULT 4);
--#
-- source: t/default_as_expr.test:661
CREATE TABLE t1 (id char(40) DEFAULT 4 DEFAULT (uuid()));
--#
-- source: t/default_as_expr.test:663
CREATE TABLE t1 (id char(40) DEFAULT 4 DEFAULT (uuid()) DEFAULT 10);
--#
-- source: t/default_as_expr.test:664
CREATE TABLE t1 (id char(40) DEFAULT 4 DEFAULT 5);
--#
-- source: t/default_as_expr_debug.test:12
CREATE TABLE t1 (i int,a TIMESTAMP DEFAULT CURRENT_TIMESTAMP, b JSON DEFAULT (JSON_OBJECT("key", i)));
--#
-- source: t/default_as_expr_debug.test:13
SELECT CONCAT(t.name, ".", c.name) as col_name,
              c.default_option, c.default_value_utf8
FROM mysql.tables AS t JOIN mysql.columns as c ON t.id = c.table_id
WHERE t.name = 't1' ORDER BY c.id;
--#
-- source: t/default_as_expr_debug.test:85
CREATE TABLE t1 (f1 INT NOT NULL DEFAULT (32));
--#
-- source: t/delete.test:6
drop table if exists t1,t2,t3,t11,t12;
--#
-- source: t/delete.test:8
CREATE TABLE t1 (a tinyint(3), b tinyint(5));
--#
-- source: t/delete.test:10
INSERT LOW_PRIORITY INTO t1 VALUES (1,2);
--#
-- source: t/delete.test:11
INSERT INTO t1 VALUES (1,3);
--#
-- source: t/delete.test:12
DELETE from t1 where a=1 limit 1;
--#
-- source: t/delete.test:13
DELETE LOW_PRIORITY from t1 where a=1;
--#
-- source: t/delete.test:16
DELETE from t1;
--#
-- source: t/delete.test:18
INSERT INTO t1 VALUES (1,2);
--#
-- source: t/delete.test:22
SET AUTOCOMMIT=0;
--#
-- source: t/delete.test:24
SET AUTOCOMMIT=1;
--#
-- source: t/delete.test:32
create table t1 (
	a bigint not null,
	b bigint not null default 0,
	c bigint not null default 0,
	d bigint not null default 0,
	e bigint not null default 0,
	f bigint not null default 0,
	g bigint not null default 0,
	h bigint not null default 0,
	i bigint not null default 0,
	j bigint not null default 0,
	primary key (a,b,c,d,e,f,g,h,i,j));
--#
-- source: t/delete.test:44
insert into t1 (a) values (2),(4),(6),(8),(10),(12),(14),(16),(18),(20),(22),(24),(26),(23);
--#
-- source: t/delete.test:45
delete from t1 where a=26;
--#
-- source: t/delete.test:59
insert into t1 (a) values (2),(4),(6),(8),(10),(12),(14),(16),(18),(20),(22),(24),(26),(23),(27);
--#
-- source: t/delete.test:60
delete from t1 where a=27;
--#
-- source: t/delete.test:63
CREATE TABLE `t1` (
  `i` int(10) NOT NULL default '0',
  `i2` int(10) NOT NULL default '0',
  PRIMARY KEY  (`i`)
);
--#
-- source: t/delete.test:69
DELETE FROM t1 USING t1 WHERE post='1';
--#
-- source: t/delete.test:76
CREATE TABLE t1 (
  bool     char(0) default NULL,
  not_null varchar(20) binary NOT NULL default '',
  misc     integer not null,
  PRIMARY KEY  (not_null)
) ;
--#
-- source: t/delete.test:83
INSERT INTO t1 VALUES (NULL,'a',4), (NULL,'b',5), (NULL,'c',6), (NULL,'d',7);
--#
-- source: t/delete.test:85
select * from t1 where misc > 5 and bool is null;
--#
-- source: t/delete.test:86
delete   from t1 where misc > 5 and bool is null;
--#
-- source: t/delete.test:90
delete from t1 where 1 > 2;
--#
-- source: t/delete.test:92
delete from t1 where 3 > 2;
--#
-- source: t/delete.test:100
create table t1 (a int not null auto_increment primary key, b char(32));
--#
-- source: t/delete.test:101
insert into t1 (b) values ('apple'), ('apple');
--#
-- source: t/delete.test:103
delete t1 from t1, t1 as t2 where t1.b = t2.b and t1.a > t2.a;
--#
-- source: t/delete.test:110
create table t11 (a int NOT NULL, b int, primary key (a));
--#
-- source: t/delete.test:111
create table t12 (a int NOT NULL, b int, primary key (a));
--#
-- source: t/delete.test:112
create table t2 (a int NOT NULL, b int, primary key (a));
--#
-- source: t/delete.test:113
insert into t11 values (0, 10),(1, 11),(2, 12);
--#
-- source: t/delete.test:114
insert into t12 values (33, 10),(0, 11),(2, 12);
--#
-- source: t/delete.test:115
insert into t2 values (1, 21),(2, 12),(3, 23);
--#
-- source: t/delete.test:116
analyze table t11,t12,t2;
--#
-- source: t/delete.test:117
select * from t11;
--#
-- source: t/delete.test:118
select * from t12;
--#
-- source: t/delete.test:126
DELETE FROM t11 WHERE a = 2;
--#
-- source: t/delete.test:130
insert into t11 values (2, 12);
--#
-- source: t/delete.test:133
delete from t11 where t11.b <> (select b from t2 where t11.a < t2.a);
--#
-- source: t/delete.test:136
delete ignore from t11 where t11.b <> (select b from t2 where t11.a < t2.a);
--#
-- source: t/delete.test:139
drop table t11, t12, t2;
--#
-- source: t/delete.test:143
CREATE TABLE t (a INTEGER);
--#
-- source: t/delete.test:144
INSERT INTO t VALUES (1), (2), (3), (4), (5), (6), (7);
--#
-- source: t/delete.test:146
SET sql_safe_updates = ON;
--#
-- source: t/delete.test:148
DELETE FROM t;
--#
-- source: t/delete.test:150
DELETE FROM t ORDER BY a;
--#
-- source: t/delete.test:152
DELETE FROM t WHERE a = 6;
--#
-- source: t/delete.test:154
DELETE FROM t ORDER BY a LIMIT 1;
--#
-- source: t/delete.test:156
ALTER TABLE t ADD KEY k (a);
--#
-- source: t/delete.test:169
SELECT * FROM t ORDER BY a;
--#
-- source: t/delete.test:171
SET sql_safe_updates = DEFAULT;
--#
-- source: t/delete.test:176
CREATE TABLE t1(a INTEGER PRIMARY KEY);
--#
-- source: t/delete.test:177
INSERT INTO t1 VALUES(10),(20);
--#
-- source: t/delete.test:179
CREATE TABLE t2(b INTEGER);
--#
-- source: t/delete.test:180
INSERT INTO t2 VALUES(10),(20);
--#
-- source: t/delete.test:182
SET SESSION sql_safe_updates=1;
--#
-- source: t/delete.test:184
EXPLAIN DELETE t2 FROM t1 JOIN t2 WHERE t1.a = 10;
--#
-- source: t/delete.test:186
DELETE t2 FROM t1 JOIN t2 WHERE t1.a = 10;
--#
-- source: t/delete.test:188
SET SESSION sql_safe_updates=default;
--#
-- source: t/delete.test:196
create table t1 (a int, b int, unique key (a), key (b));
--#
-- source: t/delete.test:197
insert into t1 values (3, 3), (7, 7);
--#
-- source: t/delete.test:198
delete t1 from t1 where a = 3;
--#
-- source: t/delete.test:207
CREATE TABLE t1 ( a int PRIMARY KEY );
--#
-- source: t/delete.test:208
DELETE FROM t1 WHERE t1.a > 0 ORDER BY t1.a;
--#
-- source: t/delete.test:209
INSERT INTO t1 VALUES (0),(1),(2);
--#
-- source: t/delete.test:210
DELETE FROM t1 WHERE t1.a > 0 ORDER BY t1.a LIMIT 1;
--#
-- source: t/delete.test:220
delete `4.t1` from t1 as `4.t1` where `4.t1`.a = 5;
--#
-- source: t/delete.test:221
delete FROM `4.t1` USING t1 as `4.t1` where `4.t1`.a = 5;
--#
-- source: t/delete.test:228
create table t1(f1 int primary key);
--#
-- source: t/delete.test:229
insert into t1 values (4),(3),(1),(2);
--#
-- source: t/delete.test:230
delete from t1 where (@a:= f1) order by f1 limit 1;
--#
-- source: t/delete.test:235
CREATE TABLE t1 (
  `date` date ,
  `time` time ,
  `seq` int(10) unsigned NOT NULL auto_increment,
  PRIMARY KEY  (`seq`),
  KEY `seq` (`seq`),
  KEY `time` (`time`),
  KEY `date` (`date`)
);
--#
-- source: t/delete.test:244
DELETE FROM t1 ORDER BY date ASC, time ASC LIMIT 1;
--#
-- source: t/delete.test:253
CREATE TABLE t1 (a int not null,b int not null);
--#
-- source: t/delete.test:254
CREATE TABLE t2 (a int not null, b int not null, primary key (a,b));
--#
-- source: t/delete.test:255
CREATE TABLE t3 (a int not null, b int not null, primary key (a,b));
--#
-- source: t/delete.test:256
insert into t1 values (1,1),(2,1),(1,3);
--#
-- source: t/delete.test:257
insert into t2 values (1,1),(2,2),(3,3);
--#
-- source: t/delete.test:258
insert into t3 values (1,1),(2,1),(1,3);
--#
-- source: t/delete.test:259
select * from t1,t2,t3 where t1.a=t2.a AND t2.b=t3.a and t1.b=t3.b order by t1.a,t1.b;
--#
-- source: t/delete.test:262
analyze table t3;
--#
-- source: t/delete.test:263
explain select * from t1,t2,t3 where t1.a=t2.a AND t2.b=t3.a and t1.b=t3.b;
--#
-- source: t/delete.test:273
create table t1(a date not null);
--#
-- source: t/delete.test:274
insert ignore into t1 values (0);
--#
-- source: t/delete.test:275
select * from t1 where a is null;
--#
-- source: t/delete.test:276
delete from t1 where a is null;
--#
-- source: t/delete.test:286
DELETE FROM t1 ORDER BY x;
--#
-- source: t/delete.test:290
DELETE FROM t1 ORDER BY t2.x;
--#
-- source: t/delete.test:294
DELETE FROM t1 ORDER BY (SELECT x);
--#
-- source: t/delete.test:305
CREATE TABLE t2 (
  a INT
);
--#
-- source: t/delete.test:310
CREATE TABLE db1.t1 (
  a INT
);
--#
-- source: t/delete.test:313
INSERT INTO db1.t1 (a) SELECT * FROM t1;
--#
-- source: t/delete.test:315
CREATE DATABASE db2;
--#
-- source: t/delete.test:316
CREATE TABLE db2.t1 (
  a INT
);
--#
-- source: t/delete.test:319
INSERT INTO db2.t1 (a) SELECT * FROM t2;
--#
-- source: t/delete.test:323
DELETE FROM alias USING t1, t2 alias WHERE t1.a = alias.a;
--#
-- source: t/delete.test:324
DELETE FROM t1, alias USING t1, t2 alias WHERE t1.a = alias.a;
--#
-- source: t/delete.test:326
DELETE FROM t1, t2 USING t1, t2 alias WHERE t1.a = alias.a;
--#
-- source: t/delete.test:329
DELETE FROM alias USING db1.t1, db2.t1 alias WHERE db1.t1.a = alias.a;
--#
-- source: t/delete.test:331
DELETE FROM db2.alias USING db1.t1, db2.t1 alias WHERE db1.t1.a = alias.a;
--#
-- source: t/delete.test:332
DELETE FROM t1 USING t1 WHERE a = 1;
--#
-- source: t/delete.test:340
DROP DATABASE db2;
--#
-- source: t/delete.test:351
DELETE FROM t1 ORDER BY (f1(10)) LIMIT 1;
--#
-- source: t/delete.test:363
SET SESSION SQL_BUFFER_RESULT=1;
--#
-- source: t/delete.test:366
SET SESSION SQL_BUFFER_RESULT=DEFAULT;
--#
-- source: t/delete.test:380
DROP DATABASE IF EXISTS db1;
--#
-- source: t/delete.test:381
DROP DATABASE IF EXISTS db2;
--#
-- source: t/delete.test:382
DROP DATABASE IF EXISTS db3;
--#
-- source: t/delete.test:383
DROP DATABASE IF EXISTS db4;
--#
-- source: t/delete.test:385
DROP PROCEDURE IF EXISTS count;
--#
-- source: t/delete.test:391
CREATE TABLE db1.t1 (a INT, b INT);
--#
-- source: t/delete.test:392
INSERT INTO db1.t1 VALUES (1,1),(2,2),(3,3);
--#
-- source: t/delete.test:393
CREATE TABLE db1.t2 AS SELECT * FROM db1.t1;
--#
-- source: t/delete.test:394
CREATE TABLE db2.t1 AS SELECT * FROM db1.t2;
--#
-- source: t/delete.test:395
CREATE TABLE db2.t2 AS SELECT * FROM db2.t1;
--#
-- source: t/delete.test:396
CREATE TABLE t1 AS SELECT * FROM db2.t2;
--#
-- source: t/delete_all_rows.test:18
CALL mtr.add_suppression('You need to use --log-bin to make --binlog-format work.');
--#
-- source: t/delete_all_rows.test:21
SET binlog_format= 'ROW';
--#
-- source: t/delete_all_rows.test:28
SET binlog_format= 'MIXED';
--#
-- source: t/delete_all_rows.test:35
SET binlog_format= 'STATEMENT';
--#
-- source: t/delete_myisam.test:9
CREATE TABLE t1 (a INT,    b INT,    c INT,
                 INDEX(a), INDEX(b), INDEX(c)) engine=myisam;
--#
-- source: t/delete_myisam.test:11
INSERT INTO t1 VALUES (1,2,3), (4,5,6), (7,8,9);
--#
-- source: t/delete_myisam.test:13
DELETE FROM t1 WHERE a = 10 OR b = 20 ORDER BY c LIMIT 1;
--#
-- source: t/delete_myisam.test:23
CREATE TABLE t1 (a INT) ENGINE=MyISAM;
--#
-- source: t/delete_myisam.test:26
CREATE TABLE t2 (b INT) ENGINE=MyISAM;
--#
-- source: t/delete_myisam.test:27
INSERT INTO t2 VALUES (8);
--#
-- source: t/delete_myisam.test:28
INSERT INTO t2 VALUES (24);
--#
-- source: t/delete_myisam.test:30
CREATE TABLE t3 (c INT) ENGINE=MyISAM;
--#
-- source: t/delete_myisam.test:31
INSERT INTO t3 VALUES (43);
--#
-- source: t/delete_myisam.test:32
INSERT INTO t3 VALUES (1);
--#
-- source: t/delete_myisam.test:39
DROP TABLE t1,t2,t3;
--#
-- source: t/deprecate_eof.test:16
CREATE DATABASE wl7766;
--#
-- source: t/deprecate_eof.test:17
USE wl7766;
--#
-- source: t/deprecate_eof.test:21
INSERT INTO t2 VALUES (1), (2);
--#
-- source: t/deprecate_eof.test:24
SET @@session.session_track_schema=ON;
--#
-- source: t/deprecate_eof.test:25
SET @@session.session_track_system_variables='*';
--#
-- source: t/deprecate_eof.test:26
SET @@session.session_track_state_change=ON;
--#
-- source: t/deprecate_eof.test:35
CREATE PROCEDURE t1_sel()
BEGIN
SET @var1=20;
SELECT * FROM t1 ORDER BY 1;
END |
DELIMITER ;|

CALL t1_sel();

DELIMITER;
--#
-- source: t/deprecate_eof.test:45
CREATE PROCEDURE t1_inssel()
BEGIN
SET @a=1;
INSERT INTO t1 VALUES (3),(4);
SELECT * FROM t1 ORDER BY 1;
SELECT "session state sent as part of above SELECT" AS col_heading;
END |
DELIMITER ;|

CALL t1_inssel();

DELIMITER;
--#
-- source: t/deprecate_eof.test:57
CREATE PROCEDURE t1_selins()
BEGIN
SELECT * FROM t1 ORDER BY 1;
INSERT INTO t1 VALUES (5),(6);
SELECT "no session state exists" AS col_heading;
END |
DELIMITER ;|

CALL t1_selins();

DELIMITER;
--#
-- source: t/deprecate_eof.test:68
CREATE PROCEDURE t2t1_sel()
BEGIN
SET @a=20;
SELECT MIN(a) FROM t2;
SET @@session.sql_mode='traditional';
SELECT MAX(2) FROM t1;
END |
DELIMITER ;|

--echo session state sent for both SELECT statement
CALL t2t1_sel();

DELIMITER;
--#
-- source: t/deprecate_eof.test:81
CREATE PROCEDURE t1_call()
BEGIN
SET @a=20;
CALL t1_sel();
SELECT "session state sent for SELECT inside t1_sel()" AS col_heading;
END |
DELIMITER ;|

CALL t1_call();

DELIMITER;
--#
-- source: t/deprecate_eof.test:92
CREATE PROCEDURE t1_inout(
  IN v0 INT,
  OUT v_str_1 CHAR(32),
  OUT v_dbl_1 DOUBLE(4, 2),
  OUT v_dec_1 DECIMAL(6, 3),
  OUT v_int_1 INT,
  IN v1 INT,
  INOUT v_str_2 CHAR(64),
  INOUT v_dbl_2 DOUBLE(5, 3),
  INOUT v_dec_2 DECIMAL(7, 4),
  INOUT v_int_2 INT)
 BEGIN
  SET v0 = -1;
  SET v1 = -1;
  SET v_str_1 = 'test_1';
  SET v_dbl_1 = 12.34;
  SET v_dec_1 = 567.891;
  SET v_int_1 = 2345;
  SET v_str_2 = 'test_2';
  SET v_dbl_2 = 67.891;
  SET v_dec_2 = 234.6789;
  SET v_int_2 = 6789;
  SET @@session.time_zone='Europe/Moscow';
  SELECT * FROM t1;
  SET @@session.TIMESTAMP=200;
  SELECT * FROM t2;
 END |
DELIMITER ;|

CALL t1_inout(@a,@b,@c,@d,@e,@f,@g,@h,@i,@j);
SELECT @a,@b,@c,@d,@e,@f,@g,@h,@i,@j;

--echo
--echo 
--echo

DELIMITER;
--#
-- source: t/deprecate_eof.test:129
CREATE FUNCTION f1 () RETURNS int
BEGIN
SET NAMES 'big5';
RETURN (SELECT COUNT(*) FROM t1);
END |
DELIMITER ;|

SELECT f1();
CREATE VIEW v1 AS SELECT f1();
SELECT * FROM v1;

DELIMITER;
--#
-- source: t/deprecate_eof.test:141
CREATE PROCEDURE sp1(OUT x INT)
BEGIN
SELECT MIN(a) INTO x FROM t1;
END |
CREATE FUNCTION f2() RETURNS int
BEGIN
DECLARE a int;
SET @a=20;
CALL sp1(a);
RETURN a;
END |
DELIMITER ;|

SELECT f2();

DELIMITER;
--#
-- source: t/deprecate_eof.test:157
CREATE FUNCTION f3() RETURNS int
 BEGIN
   DECLARE a, b int;
   DROP TEMPORARY TABLE IF EXISTS t3;
   CREATE TEMPORARY TABLE t3 (id INT);
   INSERT INTO t3 VALUES (1), (2), (3);
   SET a:= (SELECT COUNT(*) FROM t3);
   SET b:= (SELECT COUNT(*) FROM t3 t3_alias);
   RETURN a + b;
 END |
DELIMITER ;|

SELECT f3();

DELIMITER;
--#
-- source: t/deprecate_eof.test:172
CREATE FUNCTION f4() RETURNS int
 BEGIN
   DECLARE x int;
   DECLARE c CURSOR FOR SELECT * FROM t1 limit 1;
   SET NAMES 'utf8mb3';
   SET @var1=20;
   OPEN c;
   FETCH c INTO x;
   CLOSE c;
   RETURN x;
 END |
DELIMITER ;|

SELECT f4();

--echo
--echo 
--echo

DELIMITER;
--#
-- source: t/deprecate_eof.test:192
CREATE PROCEDURE cursor1()
BEGIN
  DECLARE v1 int;
  DECLARE done INT DEFAULT FALSE;
  DECLARE cur1 CURSOR FOR SELECT * FROM t1;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
  SET @@session.transaction_isolation='READ-COMMITTED';
  OPEN cur1;
  read_loop: LOOP
    FETCH cur1 INTO v1;
    IF done THEN
      LEAVE read_loop;
    END IF;
  END LOOP;
  SELECT v1;
  CLOSE cur1;
END |
DELIMITER ;|

CALL cursor1();

DELIMITER;
--#
-- source: t/deprecate_eof.test:214
CREATE PROCEDURE cursor2()
BEGIN
  DECLARE x int;
  DECLARE y int;
  DECLARE c1 CURSOR FOR SELECT * FROM t1 limit 1;
  DECLARE c2 CURSOR FOR SELECT * FROM t2 limit 1;
  SET @@session.transaction_isolation='READ-COMMITTED';
  OPEN c1;
  OPEN c2;

  FETCH c1 INTO x;
  FETCH c2 INTO y;
  SELECT (x+y);
  SELECT "session state sent as part of above SELECT" AS col_heading;
  CLOSE c1;
  CLOSE c2;
END |
DELIMITER ;|

CALL cursor2();

DROP DATABASE wl7766;

--echo 
--echo 
--echo 
--echo 

SET @@session.session_track_state_change=ON;

CREATE DATABASE bug19550875;
USE bug19550875;

CREATE TABLE t1 (a int);
INSERT INTO t1 VALUES (1), (2);

DELIMITER;
--#
-- source: t/deprecate_eof.test:251
CREATE PROCEDURE t_cache()
BEGIN
  SET @A= 20;
  SELECT * FROM t1;
  SELECT * FROM t1;
  PREPARE x FROM 'SELECT 1';
  SELECT * FROM t1;
  SELECT * FROM t1;
END |
DELIMITER ;|

CALL t_cache();

DELIMITER;
--#
-- source: t/deprecate_eof.test:265
CREATE PROCEDURE sel_with_session()
BEGIN
SET @var1=20;
SELECT * FROM t1 ORDER BY 1;
END |

CREATE PROCEDURE sel_with_no_session()
BEGIN
SELECT * FROM t1 ORDER BY 1;
END |
DELIMITER ;|

--echo 
DROP DATABASE bug19550875;

--echo
--echo End of tests
--#
-- source: t/deprecate_user_defined_collations.test:7
create table t (t text collate utf8mb4_test_ci);
--#
-- source: t/deprecated_features.test:4
set table_type='MyISAM';
--#
-- source: t/deprecated_features.test:6
select @@table_type='MyISAM';
--#
-- source: t/deprecated_features.test:8
backup table t1 to 'data.txt';
--#
-- source: t/deprecated_features.test:10
restore table t1 from 'data.txt';
--#
-- source: t/deprecated_features.test:12
show plugin;
--#
-- source: t/deprecated_features.test:14
load table t1 from master;
--#
-- source: t/deprecated_features.test:18
SHOW INNODB STATUS;
--#
-- source: t/deprecated_features.test:20
create table t1 (t6 timestamp) type=myisam;
--#
-- source: t/deprecated_features.test:22
show table types;
--#
-- source: t/deprecated_features.test:24
show mutex status;
--#
-- source: t/deprecated_features.test:29
set sql_mode=pipes_as_concat;
--#
-- source: t/deprecated_features.test:30
select 2 || 3;
--#
-- source: t/deprecated_features.test:31
select 2 or 3;
--#
-- source: t/deprecated_features.test:32
select concat(2,3);
--#
-- source: t/deprecated_features.test:43
create table t1 (v varchar(10) binary);
--#
-- source: t/deprecated_features.test:51
create table t1 (v varchar(10) binary character set latin1);
--#
-- source: t/deprecated_features.test:70
create table t1 (v varchar(10));
--#
-- source: t/deprecated_features.test:72
alter table t1 modify v varchar(10) binary character set latin1;
--#
-- source: t/deprecated_features.test:80
select collation(cast('a' as char(2))), collation(cast('a' as char(2) binary));
--#
-- source: t/deprecated_features.test:81
select collation(convert('a', char(2))), collation(convert('a', char(2) binary));
--#
-- source: t/deprecated_features.test:89
create table t1 (v binary(10));
--#
-- source: t/deprecated_features.test:95
create table t1 (v varchar(10)) character set binary;
--#
-- source: t/deprecated_features.test:101
alter table t1 character set binary;
--#
-- source: t/deprecated_features.test:107
create database mysqltest2 default character set = binary;
--#
-- source: t/deprecated_features.test:108
show create database mysqltest2 ;
--#
-- source: t/deprecated_features.test:110
create database mysqltest2 default character set = latin1;
--#
-- source: t/deprecated_features.test:112
alter database mysqltest2 default character set = binary;
--#
-- source: t/deprecated_features.test:118
select @@character_set_client;
--#
-- source: t/deprecated_features.test:119
set character set binary;
--#
-- source: t/deprecated_features.test:121
set character set default;
--#
-- source: t/deprecated_features.test:149
insert into t1 values("xyz");
--#
-- source: t/deprecation_56.test:11
CALL mtr.add_suppression("Dictionary file not specified");
--#
-- source: t/deprecation_56.test:19
select @@global.profiling;
--#
-- source: t/deprecation_56.test:20
select @@local.profiling;
--#
-- source: t/deprecation_56.test:21
select @@global.profiling_history_size;
--#
-- source: t/deprecation_56.test:22
select @@local.profiling_history_size;
--#
-- source: t/deprecation_56.test:23
select @@global.have_profiling;
--#
-- source: t/deprecation_56.test:24
set @@local.profiling= @@global.profiling;
--#
-- source: t/deprecation_56.test:25
set @@local.profiling_history_size= @@global.profiling_history_size;
--#
-- source: t/deprecation_56.test:26
set @wl6443_have_profiling= @@global.have_profiling;
--#
-- source: t/deprecation_56.test:30
SHOW PROFILE;
--#
-- source: t/deprecation_56.test:31
SHOW PROFILE ALL;
--#
-- source: t/deprecation_56.test:32
SHOW PROFILE IPC;
--#
-- source: t/deprecation_56.test:33
SHOW PROFILES;
--#
-- source: t/deprecation_56.test:79
select count(*) from information_schema.tables where table_name like 'host' and table_schema like 'mysql' and table_type like 'BASE TABLE';
--#
-- source: t/deprecation_56.test:81
create table mysql.host(c1 int) engine MyISAM;
--#
-- source: t/deprecation_56.test:82
insert into mysql.host values(1);
--#
-- source: t/deprecation_56.test:88
drop table mysql.host;
--#
-- source: t/deprecation_56.test:89
create view mysql.host as select HOST from mysql.db;
--#
-- source: t/deprecation_56.test:90
create user 'wl6443_u1'@'10.10.10.1' identified by 'sql';
--#
-- source: t/deprecation_56.test:91
select count(*) from mysql.host;
--#
-- source: t/deprecation_56.test:98
drop view mysql.host;
--#
-- source: t/deprecation_56.test:99
drop user 'wl6443_u1'@'10.10.10.1';
--#
-- source: t/deprecation_56.test:112
SELECT * FROM INFORMATION_SCHEMA.profiling;
--#
-- source: t/derived.test:13
select * from (select 2 from DUAL) AS b;
--#
-- source: t/derived.test:15
SELECT 1 as a FROM (SELECT 1 UNION SELECT a) AS b;
--#
-- source: t/derived.test:17
SELECT 1 as a FROM (SELECT a UNION SELECT 1) AS b;
--#
-- source: t/derived.test:19
select dt.a from (select 1 as a) as dt;
--#
-- source: t/derived.test:21
select test.dt.a from (select 1 as a) as dt;
--#
-- source: t/derived.test:23
CREATE TABLE t1 (a int not null, b char (10) not null);
--#
-- source: t/derived.test:24
insert into t1 values(1,'a'),(2,'b'),(3,'c'),(3,'c');
--#
-- source: t/derived.test:25
CREATE TABLE t2 (a int not null, b char (10) not null);
--#
-- source: t/derived.test:26
insert into t2 values (3,'c'),(4,'d'),(5,'f'),(6,'e');
--#
-- source: t/derived.test:27
select t1.a,t3.y from t1,(select a as y from t2  where b='c') as t3  where t1.a = t3.y;
--#
-- source: t/derived.test:28
select t1.a,t3.a from t1,(select * from t2  where b='c') as t3  where t1.a = t3.a;
--#
-- source: t/derived.test:29
CREATE TABLE t3 (a int not null, b char (10) not null);
--#
-- source: t/derived.test:30
insert into t3 values (3,'f'),(4,'y'),(5,'z'),(6,'c');
--#
-- source: t/derived.test:31
select t1.a,t4.y from t1,(select t2.a as y from t2,(select t3.b from t3 where t3.a>3) as t5  where t2.b=t5.b) as t4  where t1.a = t4.y;
--#
-- source: t/derived.test:33
SELECT a FROM (SELECT 1 FROM (SELECT 1) a HAVING a=1) b;
--#
-- source: t/derived.test:35
SELECT a,b as a FROM (SELECT '1' as a,'2' as b) b  HAVING a=1;
--#
-- source: t/derived.test:36
SELECT a,2 as a FROM (SELECT '1' as a) b HAVING a=2;
--#
-- source: t/derived.test:37
SELECT a,2 as a FROM (SELECT '1' as a) b HAVING a=1;
--#
-- source: t/derived.test:39
SELECT 1 FROM (SELECT 1) a WHERE a=2;
--#
-- source: t/derived.test:41
SELECT (SELECT 1) as a FROM (SELECT 1 FROM t1  HAVING a=1) as a;
--#
-- source: t/derived.test:43
select * from t1 as x1, (select * from t1) as x2;
--#
-- source: t/derived.test:44
explain select * from t1 as x1, (select * from t1) as x2;
--#
-- source: t/derived.test:45
drop table if exists  t2,t3;
--#
-- source: t/derived.test:46
select * from (select 1) as a;
--#
-- source: t/derived.test:47
select a from (select 1 as a) as b;
--#
-- source: t/derived.test:48
select 1 from (select 1) as a;
--#
-- source: t/derived.test:49
select * from (select * from t1 union select * from t1) a;
--#
-- source: t/derived.test:50
select * from (select * from t1 union all select * from t1) a;
--#
-- source: t/derived.test:51
select * from (select * from t1 union all select * from t1 limit 2) a;
--#
-- source: t/derived.test:52
select * from (select * from t1 intersect all select * from t1 order by a,b limit 2) a;
--#
-- source: t/derived.test:53
select * from (select * from t1 except all select * from t1 limit 2) a;
--#
-- source: t/derived.test:54
explain select * from (select * from t1 union select * from t1) a;
--#
-- source: t/derived.test:55
explain select * from (select * from t1 union all select * from t1) a;
--#
-- source: t/derived.test:56
CREATE TABLE t2 (a int not null);
--#
-- source: t/derived.test:57
insert into t2 values(1);
--#
-- source: t/derived.test:58
select * from (select * from t1 where t1.a=(select a from t2 where t2.a=t1.a)) a;
--#
-- source: t/derived.test:59
select * from (select * from t1 where t1.a=(select t2.a from t2 where t2.a=t1.a) union select t1.a, t1.b from t1) a;
--#
-- source: t/derived.test:60
explain select * from (select t1.*, t2.a as t2a from t1,t2 where t1.a=t2.a) t1;
--#
-- source: t/derived.test:62
create table t1(a int not null, t char(8), index(a));
--#
-- source: t/derived.test:71
SELECT * FROM (SELECT * FROM t1) as b ORDER BY a  ASC LIMIT 0,20;
--#
-- source: t/derived.test:72
explain select count(*) from t1 as tt1, (select * from t1) as tt2;
--#
-- source: t/derived.test:74
SELECT * FROM (SELECT (SELECT * FROM (SELECT 1 as a) as a )) as b;
--#
-- source: t/derived.test:75
select * from (select 1 as a) b  left join (select 2 as a) c using(a);
--#
-- source: t/derived.test:77
SELECT * FROM (SELECT 1 UNION SELECT a) b;
--#
-- source: t/derived.test:79
SELECT 1 as a FROM (SELECT a UNION SELECT 1) b;
--#
-- source: t/derived.test:81
SELECT 1 as a FROM (SELECT 1 UNION SELECT a) b;
--#
-- source: t/derived.test:83
select 1 from  (select 2) a order by 0;
--#
-- source: t/derived.test:89
create table t1 (id int);
--#
-- source: t/derived.test:90
insert into t1 values (1),(2),(3);
--#
-- source: t/derived.test:97
create table t1 (mat_id MEDIUMINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, matintnum CHAR(6) NOT NULL, test MEDIUMINT UNSIGNED NULL) charset utf8mb4;
--#
-- source: t/derived.test:98
create table t2 (mat_id MEDIUMINT UNSIGNED NOT NULL, pla_id MEDIUMINT UNSIGNED NOT NULL);
--#
-- source: t/derived.test:99
insert into t1 values (NULL, 'a', 1), (NULL, 'b', 2), (NULL, 'c', 3), (NULL, 'd', 4), (NULL, 'e', 5), (NULL, 'f', 6), (NULL, 'g', 7), (NULL, 'h', 8), (NULL, 'i', 9);
--#
-- source: t/derived.test:100
insert into t2 values (1, 100), (1, 101), (1, 102), (2, 100), (2, 103), (2, 104), (3, 101), (3, 102), (3, 105);
--#
-- source: t/derived.test:102
analyze table t1, t2;
--#
-- source: t/derived.test:105
SELECT STRAIGHT_JOIN d.pla_id, m2.mat_id FROM t1 m2 INNER JOIN (SELECT mp.pla_id, MIN(m1.matintnum) AS matintnum FROM t2 mp INNER JOIN t1 m1 ON mp.mat_id=m1.mat_id GROUP BY mp.pla_id) d ON d.matintnum=m2.matintnum;
--#
-- source: t/derived.test:107
SELECT STRAIGHT_JOIN d.pla_id, m2.test FROM t1 m2  INNER JOIN (SELECT mp.pla_id, MIN(m1.matintnum) AS matintnum FROM t2 mp INNER JOIN t1 m1 ON mp.mat_id=m1.mat_id GROUP BY mp.pla_id) d ON d.matintnum=m2.matintnum;
--#
-- source: t/derived.test:109
explain SELECT STRAIGHT_JOIN d.pla_id, m2.mat_id FROM t1 m2 INNER JOIN (SELECT mp.pla_id, MIN(m1.matintnum) AS matintnum FROM t2 mp INNER JOIN t1 m1 ON mp.mat_id=m1.mat_id GROUP BY mp.pla_id) d ON d.matintnum=m2.matintnum;
--#
-- source: t/derived.test:110
explain SELECT STRAIGHT_JOIN d.pla_id, m2.test FROM t1 m2  INNER JOIN (SELECT mp.pla_id, MIN(m1.matintnum) AS matintnum FROM t2 mp INNER JOIN t1 m1 ON mp.mat_id=m1.mat_id GROUP BY mp.pla_id) d ON d.matintnum=m2.matintnum;
--#
-- source: t/derived.test:116
SELECT a.x FROM (SELECT 1 AS x) AS a HAVING a.x = 1;
--#
-- source: t/derived.test:123
create table t1 select 1 as a;
--#
-- source: t/derived.test:127
select 2 as a from (select * from t1) b;
--#
-- source: t/derived.test:132
select mail_id,  if(folder.f_description!='', folder.f_description, folder.f_name) as folder_name,  date, address_id, phrase, address,  subject from folder, (select  mail.mail_id as mail_id,  date_format(mail.h_date, '%b %e, %Y %h:%i') as date,  mail.folder_id,  sender.address_id as address_id,  sender.phrase as phrase, sender.address as address,    mail.h_subject as subject from    mail left join mxa as mxa_sender on mail.mail_id=mxa_sender.mail_id and mxa_sender.type='from' left join address as sender on mxa_sender.address_id=sender.address_id  mxa as mxa_recipient,   address as recipient, where 1     and mail.mail_id=mxa_recipient.mail_id   and mxa_recipient.address_id=recipient.address_id   and mxa_recipient.type='to'  and  match(sender.phrase, sender.address, sender.comment) against ('jeremy' in boolean mode)   and  match(recipient.phrase, recipient.address, recipient.comment) against ('monty' in boolean mode) order by mail.h_date desc limit 0, 25 ) as query where query.folder_id=folder.folder_id;
--#
-- source: t/derived.test:144
delete from (select * from t1);
--#
-- source: t/derived.test:146
delete from (select * from t1) as t1, t1 as t2;
--#
-- source: t/derived.test:149
insert into  (select * from t1) values (5);
--#
-- source: t/derived.test:155
create table t1 (E1 INTEGER UNSIGNED NOT NULL, E2 INTEGER UNSIGNED NOT NULL, E3 INTEGER UNSIGNED NOT NULL, PRIMARY KEY(E1)
);
--#
-- source: t/derived.test:157
insert into t1 VALUES(1,1,1), (2,2,1);
--#
-- source: t/derived.test:158
select count(*) from t1 INNER JOIN (SELECT A.E1, A.E2, A.E3 FROM t1 AS A WHERE A.E3 = (SELECT MAX(B.E3) FROM t1 AS B WHERE A.E2 = B.E2)) AS themax ON t1.E1 = themax.E2 AND t1.E1 = t1.E2;
--#
-- source: t/derived.test:159
explain select count(*) from t1 INNER JOIN (SELECT a.E1, a.E2, a.E3 FROM t1 AS a WHERE a.E3 = (SELECT max(b.E3) FROM t1 AS b WHERE a.E2 = b.E2)) AS themax ON t1.E1 = themax.E2 AND t1.E1 = t1.E2;
--#
-- source: t/derived.test:163
insert into t1 values (1),(2);
--#
-- source: t/derived.test:165
select * from ( select * from t1 union select * from t1) a,(select * from t1 union select * from t1) b;
--#
-- source: t/derived.test:166
explain select * from ( select * from t1 union select * from t1) a,(select * from t1 union select * from t1) b;
--#
-- source: t/derived.test:172
CREATE TABLE `t1` (
  `N` int(11) unsigned NOT NULL default '0',
  `M` tinyint(1) default '0'
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/derived.test:176
INSERT INTO `t1` (N, M) VALUES (1, 0),(1, 0),(1, 0),(2, 0),(2, 0),(3, 0);
--#
-- source: t/derived.test:177
UPDATE `t1` AS P1 INNER JOIN (SELECT N FROM `t1` GROUP BY N HAVING Count(M) > 1) AS P2 ON P1.N = P2.N SET P1.M = 2;
--#
-- source: t/derived.test:180
UPDATE `t1` AS P1 INNER JOIN (SELECT N FROM `t1` GROUP BY N HAVING Count(M) > 1) AS P2 ON P1.N = P2.N SET P1.M = 2, P2.N = 2;
--#
-- source: t/derived.test:182
UPDATE `t1` AS P1 INNER JOIN (SELECT aaaa FROM `t1` GROUP BY N HAVING Count(M) > 1) AS P2 ON P1.N = P2.N SET P1.M = 2;
--#
-- source: t/derived.test:195
CREATE TABLE t1 (
  OBJECTID int(11) NOT NULL default '0',
  SORTORDER int(11) NOT NULL auto_increment,
  KEY t1_SortIndex (SORTORDER),
  KEY t1_IdIndex (OBJECTID)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/derived.test:201
CREATE TABLE t2 (
  ID int(11) default NULL,
  PARID int(11) default NULL,
  UNIQUE KEY t2_ID_IDX (ID),
  KEY t2_PARID_IDX (PARID)
) engine=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/derived.test:207
INSERT INTO t2 VALUES (1000,0),(1001,0),(1002,0),(1003,0),(1008,1),(1009,1),(1010,1),(1011,1),(1016,2);
--#
-- source: t/derived.test:208
CREATE TABLE t3 (
  ID int(11) default NULL,
  DATA decimal(10,2) default NULL,
  UNIQUE KEY t3_ID_IDX (ID)
) engine=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/derived.test:213
INSERT INTO t3 VALUES (1000,0.00),(1001,0.25),(1002,0.50),(1003,0.75),(1008,1.00),(1009,1.25),(1010,1.50),(1011,1.75);
--#
-- source: t/derived.test:214
select 497, TMP.ID, NULL from (select 497 as ID, MAX(t3.DATA) as DATA      from t1 join t2 on (t1.ObjectID = t2.ID) join t3 on (t1.ObjectID = t3.ID) group by t2.ParID order by DATA DESC) as TMP;
--#
-- source: t/derived.test:220
CREATE TABLE t1 (name char(1) default NULL, val int(5) default NULL);
--#
-- source: t/derived.test:221
INSERT INTO t1 VALUES ('a',1),  ('a',2),  ('a',2),  ('a',2),  ('a',3),  ('a',6), ('a',7), ('a',11), ('a',11), ('a',12), ('a',13), ('a',13), ('a',20), ('b',2), ('b',3), ('b',4), ('b',5);
--#
-- source: t/derived.test:222
SELECT s.name, AVG(s.val) AS median FROM (SELECT x.name, x.val FROM t1 x, t1 y WHERE x.name=y.name GROUP BY x.name, x.val HAVING SUM(y.val <= x.val) >= COUNT(*)/2 AND SUM(y.val >= x.val) >= COUNT(*)/2) AS s GROUP BY s.name;
--#
-- source: t/derived.test:223
explain SELECT s.name, AVG(s.val) AS median FROM (SELECT x.name, x.val FROM t1 x, t1 y WHERE x.name=y.name GROUP BY x.name, x.val HAVING SUM(y.val <= x.val) >= COUNT(*)/2 AND SUM(y.val >= x.val) >= COUNT(*)/2) AS s GROUP BY s.name;
--#
-- source: t/derived.test:229
create table t2 (a int, b int, primary key (a));
--#
-- source: t/derived.test:230
insert into t2 values (1,7),(2,7);
--#
-- source: t/derived.test:231
explain select a from t2 where a>1;
--#
-- source: t/derived.test:232
explain select a from (select a from t2 where a>1) tt;
--#
-- source: t/derived.test:239
CREATE TABLE `t1` ( `itemid` int(11) NOT NULL default '0', `grpid` varchar(15) NOT NULL default '', `vendor` int(11) NOT NULL default '0', `date_` date NOT NULL default '0000-00-00', `price` decimal(12,2) NOT NULL default '0.00', PRIMARY KEY  (`itemid`,`grpid`,`vendor`,`date_`), KEY `itemid` (`itemid`,`vendor`), KEY `itemid_2` (`itemid`,`date_`));
--#
-- source: t/derived.test:240
insert into t1 values (128, 'rozn', 2, curdate(), 10),
  (128, 'rozn', 1, curdate(), 10);
--#
-- source: t/derived.test:242
SELECT MIN(price) min, MAX(price) max, AVG(price) avg FROM (SELECT SUBSTRING( MAX(concat(date_,";",price)), 12) price FROM t1 WHERE itemid=128 AND  grpid='rozn' GROUP BY itemid, grpid, vendor) lastprices;
--#
-- source: t/derived.test:248
create table t1 (a integer, b integer);
--#
-- source: t/derived.test:249
insert into t1 values (1,4), (2,2),(2,2), (4,1),(4,1),(4,1),(4,1);
--#
-- source: t/derived.test:250
select distinct sum(b) from t1 group by a;
--#
-- source: t/derived.test:251
select distinct sum(b) from (select a,b from t1) y group by a;
--#
-- source: t/derived.test:262
CREATE TABLE t1 (a char(10), b char(10));
--#
-- source: t/derived.test:263
INSERT INTO t1 VALUES ('root','localhost'), ('root','%');
--#
-- source: t/derived.test:265
SELECT * FROM (SELECT (SELECT a.a FROM t1 AS a WHERE a.a = b.a) FROM t1 AS b) AS c;
--#
-- source: t/derived.test:271
create table t2(a int);
--#
-- source: t/derived.test:272
create table t3(a int);
--#
-- source: t/derived.test:273
insert into t1 values(1),(1);
--#
-- source: t/derived.test:274
insert into t2 values(2),(2);
--#
-- source: t/derived.test:275
insert into t3 values(3),(3);
--#
-- source: t/derived.test:276
select * from t1 union distinct select * from t2 union all select * from t3;
--#
-- source: t/derived.test:277
select * from (select * from t1 union distinct select * from t2 union all select * from t3) X;
--#
-- source: t/derived.test:286
select * from (select * from t1,t2) foo;
--#
-- source: t/derived.test:292
create table t1 (ID int unsigned not null auto_increment,
                 DATA varchar(5) not null, primary key (ID));
--#
-- source: t/derived.test:294
create table t2 (ID int unsigned not null auto_increment,
                 DATA varchar(5) not null, FID int unsigned not null,
                 primary key (ID));
--#
-- source: t/derived.test:297
select A.* from (t1 inner join (select * from t2) as A on t1.ID = A.FID);
--#
-- source: t/derived.test:298
select t2.* from ((select * from t1) as A inner join t2 on A.ID = t2.FID);
--#
-- source: t/derived.test:299
select t2.* from (select * from t1) as A inner join t2 on A.ID = t2.FID;
--#
-- source: t/derived.test:315
SELECT 0 FROM
(SELECT 0) t01, (SELECT 0) t02, (SELECT 0) t03, (SELECT 0) t04, (SELECT 0) t05,
(SELECT 0) t06, (SELECT 0) t07, (SELECT 0) t08, (SELECT 0) t09, (SELECT 0) t10,
(SELECT 0) t11, (SELECT 0) t12, (SELECT 0) t13, (SELECT 0) t14, (SELECT 0) t15,
(SELECT 0) t16, (SELECT 0) t17, (SELECT 0) t18, (SELECT 0) t19, (SELECT 0) t20,
(SELECT 0) t21, (SELECT 0) t22, (SELECT 0) t23, (SELECT 0) t24, (SELECT 0) t25,
(SELECT 0) t26, (SELECT 0) t27, (SELECT 0) t28, (SELECT 0) t29, (SELECT 0) t30,
(SELECT 0) t31, (SELECT 0) t32, (SELECT 0) t33, (SELECT 0) t34, (SELECT 0) t35,
(SELECT 0) t36, (SELECT 0) t37, (SELECT 0) t38, (SELECT 0) t39, (SELECT 0) t40,
(SELECT 0) t41, (SELECT 0) t42, (SELECT 0) t43, (SELECT 0) t44, (SELECT 0) t45,
(SELECT 0) t46, (SELECT 0) t47, (SELECT 0) t48, (SELECT 0) t49, (SELECT 0) t50,
(SELECT 0) t51, (SELECT 0) t52, (SELECT 0) t53, (SELECT 0) t54, (SELECT 0) t55,
(SELECT 0) t56, (SELECT 0) t57, (SELECT 0) t58, (SELECT 0) t59, (SELECT 0) t60,
(SELECT 0) t61;
--#
-- source: t/derived.test:335
CREATE TABLE t1 (i INT, j BIGINT);
--#
-- source: t/derived.test:336
INSERT INTO t1 VALUES (1, 2), (2, 2), (3, 2);
--#
-- source: t/derived.test:337
SELECT * FROM (SELECT MIN(i) FROM t1
WHERE j = SUBSTRING('12', (SELECT * FROM (SELECT MIN(j) FROM t1) t2))) t3;
--#
-- source: t/derived.test:346
CREATE TABLE C (
  `col_int_key` int(11) DEFAULT NULL,
  `col_varchar_key` varchar(1) DEFAULT NULL,
  `col_varchar_nokey` varchar(1) DEFAULT NULL,
  KEY `col_varchar_key` (`col_varchar_key`,`col_int_key`)
);
--#
-- source: t/derived.test:353
INSERT INTO C VALUES (2,'w','w');
--#
-- source: t/derived.test:354
INSERT INTO C VALUES (2,'d','d');
--#
-- source: t/derived.test:356
SELECT SUM(DISTINCT table2.col_int_key) field1,
       table1.col_varchar_key field2
FROM
  (SELECT * FROM C  ) table1
  JOIN (SELECT * FROM C  ) table2
  ON table2 .`col_varchar_key` = table1 .`col_varchar_nokey`
GROUP  BY field2
ORDER  BY field1;
--#
-- source: t/derived.test:365
DROP TABLE C;
--#
-- source: t/derived.test:371
CREATE TABLE C (
  col_int int DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL
);
--#
-- source: t/derived.test:376
INSERT INTO `C` VALUES (0,NULL);
--#
-- source: t/derived.test:377
INSERT INTO `C` VALUES (5,'y');
--#
-- source: t/derived.test:379
SELECT table1.col_varchar
FROM
 ( SELECT * FROM C  ) table1
 JOIN ( SELECT * FROM C  ) table2  ON table2.col_varchar = table1.col_varchar
WHERE
  table2.col_varchar < table2.col_varchar
  AND table1.col_varchar != 'k'
LIMIT  1;
--#
-- source: t/derived.test:393
CREATE TABLE C (
  col_varchar_10_key varchar(10) DEFAULT NULL,
  col_int_key int DEFAULT NULL,
  pk int NOT NULL AUTO_INCREMENT,
  col_date_key date DEFAULT NULL,
  PRIMARY KEY (`pk`),
  KEY `col_varchar_10_key` (`col_varchar_10_key`),
  KEY `col_int_key` (`col_int_key`),
  KEY `col_date_key` (`col_date_key`)
);
--#
-- source: t/derived.test:404
INSERT INTO C VALUES ('ok',3,1,'2003-04-02');
--#
-- source: t/derived.test:406
CREATE ALGORITHM=TEMPTABLE VIEW viewC AS SELECT * FROM C;
--#
-- source: t/derived.test:420
DROP VIEW viewC;
--#
-- source: t/derived.test:427
CREATE TABLE `cc` (
  `i1` varchar(1) DEFAULT NULL,
  `i2` varchar(1) DEFAULT NULL
) charset utf8mb4;
--#
-- source: t/derived.test:432
INSERT INTO `cc` VALUES ('m','m');
--#
-- source: t/derived.test:433
INSERT INTO `cc` VALUES ('c','c');
--#
-- source: t/derived.test:435
CREATE TABLE `C` (
  `o1` varchar(1) DEFAULT NULL
) charset utf8mb4;
--#
-- source: t/derived.test:439
INSERT INTO `C` VALUES ('m');
--#
-- source: t/derived.test:441
SELECT table1 . o1
FROM C table1
  JOIN ( C table2
    JOIN ( SELECT * FROM cc ) table3
    ON table3 .`i1`  = table2 .o1
  ) ON table3 .`i2`  = table2 .o1
;
--#
-- source: t/derived.test:453
EXPLAIN SELECT table1 . o1
FROM C table1
  JOIN ( C table2
    JOIN ( SELECT * FROM cc ) table3
    ON table3 .`i1`  = table2 .o1
  ) ON table3 .`i2`  = table2 .o1
;
--#
-- source: t/derived.test:464
EXPLAIN FORMAT=tree SELECT table1 . o1
FROM C table1
  JOIN ( C table2
    JOIN ( SELECT * FROM cc ) table3
    ON table3 .`i1`  = table2 .o1
  ) ON table3 .`i2`  = table2 .o1
;
--#
-- source: t/derived.test:474
DROP TABLE cc;
--#
-- source: t/derived.test:482
CREATE TABLE `t1` (
  `pk` int(11) NOT NULL,
  `col_int_key` int(11) DEFAULT NULL,
  `col_datetime_key` datetime DEFAULT NULL
) ENGINE=MyISAM;
--#
-- source: t/derived.test:487
INSERT INTO t1 VALUES (2, 9, NULL), (3, 3, '1900-01-01 00:00:00'),
(8, 8, '1900-01-01 00:00:00'), (15, 0, '2007-12-15 12:39:34');
--#
-- source: t/derived.test:491
SELECT * FROM (
  SELECT DISTINCT tableb.col_datetime_key
  FROM t1 tablea LEFT JOIN t1 tableb ON tablea.pk < tableb.col_int_key
) AS from_subquery;
--#
-- source: t/derived.test:496
EXPLAIN SELECT * FROM (
  SELECT DISTINCT tableb.col_datetime_key
  FROM t1 tablea LEFT JOIN t1 tableb ON tablea.pk < tableb.col_int_key
) AS from_subquery;
--#
-- source: t/derived.test:501
EXPLAIN SELECT * FROM (
  SELECT DISTINCT tablea.col_datetime_key
  FROM t1 tablea LEFT JOIN t1 tableb ON tablea.pk < tableb.col_int_key
) AS from_subquery;
--#
-- source: t/derived.test:514
CREATE TABLE t2 (b INT, KEY (b));
--#
-- source: t/derived.test:515
INSERT INTO t1 VALUES (1),(1);
--#
-- source: t/derived.test:516
INSERT INTO t2 VALUES (1),(1);
--#
-- source: t/derived.test:518
CREATE algorithm=temptable VIEW v1 AS
  SELECT 1 FROM t1 LEFT JOIN t1 t3 ON 1 > (SELECT 1 FROM t1);
--#
-- source: t/derived.test:520
CREATE algorithm=temptable VIEW v2 AS SELECT 1 FROM t2;
--#
-- source: t/derived.test:524
EXPLAIN SELECT 1 FROM t1 JOIN v1 ON 1 > (SELECT 1 FROM v2);
--#
-- source: t/derived.test:534
CREATE TABLE t1(f1 int, f11 int);
--#
-- source: t/derived.test:535
CREATE TABLE t2(f2 int, f22 int);
--#
-- source: t/derived.test:536
INSERT INTO t1 VALUES(1,1),(2,2),(3,3),(5,5),(9,9),(7,7);
--#
-- source: t/derived.test:537
INSERT INTO t2 VALUES(1,1),(3,3),(2,2),(4,4),(8,8),(6,6);
--#
-- source: t/derived.test:541
EXPLAIN SELECT * FROM (SELECT * FROM t1) tt;
--#
-- source: t/derived.test:542
SELECT * FROM (SELECT * FROM t1) tt;
--#
-- source: t/derived.test:544
EXPLAIN SELECT * FROM (SELECT * FROM t1 JOIN t2 ON f1=f2) tt;
--#
-- source: t/derived.test:546
SELECT * FROM (SELECT * FROM t1 JOIN t2 ON f1=f2) tt;
--#
-- source: t/derived.test:549
EXPLAIN
  SELECT * FROM (SELECT * FROM t1 WHERE f1 IN (2,3)) tt WHERE f11=2;
--#
-- source: t/derived.test:552
SHOW STATUS LIKE 'Handler_read%';
--#
-- source: t/derived.test:554
SELECT * FROM (SELECT * FROM t1 WHERE f1 IN (2,3)) tt WHERE f11=2;
--#
-- source: t/derived.test:559
EXPLAIN
  SELECT * FROM (SELECT * FROM t1 WHERE f1 IN (2,3)) tt JOIN
  (SELECT * FROM t1 WHERE f1 IN (1,2)) aa ON tt.f1=aa.f1;
--#
-- source: t/derived.test:562
SELECT * FROM (SELECT * FROM t1 WHERE f1 IN (2,3)) tt JOIN
  (SELECT * FROM t1 WHERE f1 IN (1,2)) aa ON tt.f1=aa.f1;
--#
-- source: t/derived.test:567
CREATE VIEW v2 AS SELECT * FROM t1 JOIN t2 ON f1=f2;
--#
-- source: t/derived.test:568
CREATE VIEW v3 AS SELECT * FROM t1 WHERE f1 IN (2,3);
--#
-- source: t/derived.test:569
CREATE VIEW v4 AS SELECT * FROM t2 WHERE f2 IN (2,3);
--#
-- source: t/derived.test:571
EXPLAIN SELECT * FROM v1;
--#
-- source: t/derived.test:575
EXPLAIN SELECT * FROM v2;
--#
-- source: t/derived.test:579
EXPLAIN SELECT * FROM v3 WHERE f11 IN (1,3);
--#
-- source: t/derived.test:580
SELECT * FROM v3 WHERE f11 IN (1,3);
--#
-- source: t/derived.test:582
EXPLAIN
  SELECT * FROM v3 JOIN v4 ON f1=f2;
--#
-- source: t/derived.test:585
SELECT * FROM v3 JOIN v4 ON f1=f2;
--#
-- source: t/derived.test:588
EXPLAIN SELECT * FROM v4 WHERE f2 IN (1,3);
--#
-- source: t/derived.test:592
SELECT * FROM v4 WHERE f2 IN (1,3);
--#
-- source: t/derived.test:601
EXPLAIN SELECT * FROM (SELECT * FROM t1 GROUP BY f1) tt;
--#
-- source: t/derived.test:602
SELECT * FROM (SELECT * FROM t1 HAVING f1=f1) tt;
--#
-- source: t/derived.test:605
EXPLAIN
  SELECT * FROM t1 JOIN (SELECT * FROM t2 GROUP BY f2) tt ON f1=f2;
--#
-- source: t/derived.test:611
SELECT * FROM t1 JOIN (SELECT * FROM t2 GROUP BY f2) tt ON f1=f2;
--#
-- source: t/derived.test:616
DROP VIEW v1,v2,v3;
--#
-- source: t/derived.test:617
CREATE VIEW v1 AS SELECT * FROM t1 GROUP BY f1;
--#
-- source: t/derived.test:618
CREATE VIEW v2 AS SELECT * FROM t2 GROUP BY f2;
--#
-- source: t/derived.test:619
CREATE VIEW v3 AS SELECT t1.f1,t1.f11 FROM t1 JOIN t1 AS t11 HAVING t1.f1<100;
--#
-- source: t/derived.test:624
SHOW CREATE VIEW v2;
--#
-- source: t/derived.test:625
SHOW CREATE VIEW v3;
--#
-- source: t/derived.test:634
EXPLAIN SELECT * FROM t1 JOIN v2 ON f1=f2;
--#
-- source: t/derived.test:639
SELECT * FROM t1 JOIN v2 ON f1=f2;
--#
-- source: t/derived.test:643
EXPLAIN
  SELECT * FROM t1,v3 AS v31,v3 WHERE t1.f1=v31.f1 and t1.f1=v3.f1;
--#
-- source: t/derived.test:647
SELECT * FROM t1,v3 AS v31,v3 WHERE t1.f1=v31.f1 and t1.f1=v3.f1;
--#
-- source: t/derived.test:651
EXPLAIN SELECT * FROM v1 JOIN v4 ON f1=f2;
--#
-- source: t/derived.test:653
SELECT * FROM v1 JOIN v4 ON f1=f2;
--#
-- source: t/derived.test:656
EXPLAIN SELECT * FROM (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7) tt WHERE f1 > 2) zz;
--#
-- source: t/derived.test:659
SELECT * FROM (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7) tt WHERE f1 > 2) zz;
--#
-- source: t/derived.test:663
EXPLAIN  SELECT * FROM (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2) zz;
--#
-- source: t/derived.test:666
SELECT * FROM (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2) zz;
--#
-- source: t/derived.test:670
EXPLAIN SELECT * FROM (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7) tt WHERE f1 > 2 GROUP BY f1) zz;
--#
-- source: t/derived.test:673
SELECT * FROM (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7) tt WHERE f1 > 2 GROUP BY f1) zz;
--#
-- source: t/derived.test:677
EXPLAIN  SELECT * FROM (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2 GROUP BY f1) zz;
--#
-- source: t/derived.test:680
SELECT * FROM (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2 GROUP BY f1) zz;
--#
-- source: t/derived.test:684
EXPLAIN  SELECT * FROM
 (SELECT * FROM (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2) x
JOIN
 (SELECT * FROM (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2) z
 ON x.f1 = z.f1;
--#
-- source: t/derived.test:691
SELECT * FROM
 (SELECT * FROM (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2) x
JOIN
 (SELECT * FROM (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2) z
 ON x.f1 = z.f1;
--#
-- source: t/derived.test:701
EXPLAIN  SELECT * FROM
 (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 ) tt WHERE f1 > 2 ) x
JOIN
 (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 ) tt WHERE f1 > 2 ) z
 ON x.f1 = z.f1;
--#
-- source: t/derived.test:709
SELECT * FROM
 (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 ) tt WHERE f1 > 2 ) x
JOIN
 (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 ) tt WHERE f1 > 2 ) z
 ON x.f1 = z.f1;
--#
-- source: t/derived.test:719
EXPLAIN  SELECT * FROM
 (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2 GROUP BY f1) x
JOIN
 (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2 GROUP BY f1) z
 ON x.f1 = z.f1;
--#
-- source: t/derived.test:727
SELECT * FROM
 (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2 GROUP BY f1) x
JOIN
 (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2 GROUP BY f1) z
 ON x.f1 = z.f1;
--#
-- source: t/derived.test:736
EXPLAIN
SELECT * FROM (SELECT * FROM v4 GROUP BY 1) tt;
--#
-- source: t/derived.test:739
SELECT * FROM (SELECT * FROM v4 GROUP BY 1) tt;
--#
-- source: t/derived.test:746
EXPLAIN
SELECT * FROM ( SELECT * FROM v1 WHERE f1 < 7) tt;
--#
-- source: t/derived.test:748
SELECT * FROM ( SELECT * FROM v1 WHERE f1 < 7) tt;
--#
-- source: t/derived.test:751
CREATE VIEW v6 AS SELECT * FROM v4 WHERE f2 < 7;
--#
-- source: t/derived.test:752
EXPLAIN SELECT * FROM (SELECT * FROM v6) tt;
--#
-- source: t/derived.test:753
SELECT * FROM (SELECT * FROM v6) tt;
--#
-- source: t/derived.test:756
CREATE VIEW v7 AS SELECT * FROM v1;
--#
-- source: t/derived.test:757
EXPLAIN SELECT * FROM (SELECT * FROM v7 GROUP BY 1) tt;
--#
-- source: t/derived.test:759
SELECT * FROM (SELECT * FROM v7 GROUP BY 1) tt;
--#
-- source: t/derived.test:762
EXPLAIN SELECT * FROM v6 JOIN v7 ON f2=f1;
--#
-- source: t/derived.test:764
SELECT * FROM v6 JOIN v7 ON f2=f1;
--#
-- source: t/derived.test:767
CREATE TABLE t3(f3 INT, f33 INT);
--#
-- source: t/derived.test:768
INSERT INTO t1 VALUES(6,6),(8,8);
--#
-- source: t/derived.test:769
INSERT INTO t3 VALUES(1,1),(2,2),(3,3),(5,5);
--#
-- source: t/derived.test:778
DROP VIEW v1,v2,v3,v4,v6,v7;
--#
-- source: t/derived.test:787
CREATE TABLE t1 (
  col_int_key INT,
  col_time_key time,
  col_varchar_key VARCHAR(1),
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key,col_int_key)
) ENGINE=INNODB;
--#
-- source: t/derived.test:794
SELECT alias1.col_time_key AS field1
FROM ( ( SELECT SQ1_alias1.* FROM t1 AS SQ1_alias1 ) AS alias1
  INNER JOIN t1 AS alias2
  ON (alias2.col_int_key = alias1.col_int_key)
  )
WHERE alias1.col_int_key = 207
ORDER BY alias1.col_varchar_key, field1;
--#
-- source: t/derived.test:806
CREATE TABLE t1 (
  f1 int(11) DEFAULT NULL
);
--#
-- source: t/derived.test:810
SELECT 1
FROM (
  SELECT 1, 2 FROM DUAL
  WHERE EXISTS  (
    SELECT f1
    FROM  t1
    )) AS tt
;
--#
-- source: t/derived.test:825
CREATE TABLE t1 (
  pk INT NOT NULL AUTO_INCREMENT,
  col_int_key INT,
  col_time_key time,
  col_varchar_key VARCHAR(1),
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key,col_int_key)
) ENGINE=InnoDB;
--#
-- source: t/derived.test:834
SELECT tt.col_time_key
FROM ( ( SELECT * FROM t1 ) AS tt
  INNER JOIN t1
  ON (t1.col_int_key = tt.col_int_key)
  )
WHERE tt.col_int_key = 207
ORDER BY tt.col_varchar_key, tt.pk ASC, 1;
--#
-- source: t/derived.test:847
CREATE TABLE t1 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int_key int(11) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key,col_int_key)
);
--#
-- source: t/derived.test:855
INSERT INTO t1 VALUES (10,8,'v'), (29,4,'c');
--#
-- source: t/derived.test:857
CREATE TABLE t2 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int_nokey int(11) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/derived.test:864
INSERT INTO t2 VALUES (16,1,'c'), (20,4,'d');
--#
-- source: t/derived.test:866
CREATE TABLE t3 (
  `field1` varchar(1) DEFAULT NULL,
  `field2` int(11) DEFAULT NULL
);
--#
-- source: t/derived.test:871
INSERT INTO t3 VALUES ('m',6),('c',4);
--#
-- source: t/derived.test:873
SELECT *
FROM t3
WHERE (field1, field2) IN (
  SELECT t1.col_varchar_key AS field1,
         t1.col_int_key AS field2
  FROM ( t1 INNER JOIN (
      SELECT t2.*
      FROM t2
      WHERE t2.col_int_nokey < t2.pk ) AS alias2
    ON (alias2.col_varchar_key = t1.col_varchar_key ) )
  GROUP BY field1, field2
  ORDER BY t1.col_int_key, t1 .pk DESC )
;
--#
-- source: t/derived.test:894
CREATE TABLE t1 (a INTEGER);
--#
-- source: t/derived.test:895
INSERT INTO t1 VALUES (NULL),(NULL);
--#
-- source: t/derived.test:897
SELECT * FROM t1
WHERE (a, a) NOT IN
  (SELECT * FROM (SELECT 8, 4 UNION SELECT 2, 3) tt) ;
--#
-- source: t/derived.test:906
CREATE TABLE t1 (pk int);
--#
-- source: t/derived.test:909
CREATE TABLE t2 (col_varchar_nokey varchar(1));
--#
-- source: t/derived.test:910
INSERT INTO t2 VALUES ('m'), ('f');
--#
-- source: t/derived.test:912
EXPLAIN SELECT pk
FROM t1
WHERE (2) IN
  ( SELECT *
     FROM (SELECT COUNT(col_varchar_nokey) FROM t2) d
  )
;
--#
-- source: t/derived.test:925
CREATE TABLE t1 (f1 VARCHAR(1), key(f1));
--#
-- source: t/derived.test:927
CREATE VIEW v1 AS SELECT f1 FROM t1 ORDER BY 1 LIMIT 0;
--#
-- source: t/derived.test:937
CREATE TABLE t1 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int_nokey int(11) NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=MyISAM;
--#
-- source: t/derived.test:945
INSERT INTO t1 VALUES (10,1,'v'), (24,18,'h');
--#
-- source: t/derived.test:947
CREATE TABLE t2 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_date_key date NOT NULL,
  col_date_nokey date NOT NULL,
  col_time_nokey time NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  col_varchar_nokey varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_date_key (col_date_key),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=MyISAM;
--#
-- source: t/derived.test:959
INSERT INTO t2 VALUES (1,'1900-01-01','1900-01-01','00:00:00','k','k');
--#
-- source: t/derived.test:961
SELECT OUTR.col_date_key
FROM t2 AS OUTR2
  LEFT JOIN t2 AS OUTR ON OUTR2.pk < OUTR.pk
WHERE ( OUTR.col_varchar_nokey , OUTR.col_varchar_key )
  IN (
    SELECT DISTINCT col_varchar_key , col_varchar_key
    FROM t1
    WHERE col_int_nokey XOR OUTR.col_time_nokey
  )
  XOR OUTR.col_date_nokey IS NULL
;
--#
-- source: t/derived.test:980
insert into t1 values('1'),('2'),('3'),('4'),('5'),('6'),('7'),('8'),('9'),('0');
--#
-- source: t/derived.test:982
set @save_internal_tmp_mem_storage_engine= @@internal_tmp_mem_storage_engine;
--#
-- source: t/derived.test:983
set session internal_tmp_mem_storage_engine='memory';
--#
-- source: t/derived.test:984
set @save_heap_size= @@max_heap_table_size;
--#
-- source: t/derived.test:985
set @@max_heap_table_size= 1;
--#
-- source: t/derived.test:991
select count(*) from t1 join (
  select t1.f1 from t1 join t1 as t2 join t1 as t3) tt on t1.f1 = tt.f1;
--#
-- source: t/derived.test:999
show status like 'Handler_write';
--#
-- source: t/derived.test:1000
set @@max_heap_table_size= @save_heap_size;
--#
-- source: t/derived.test:1001
set session internal_tmp_mem_storage_engine= @save_internal_tmp_mem_storage_engine;
--#
-- source: t/derived.test:1002
SET @@optimizer_switch= @optimizer_switch_saved;
--#
-- source: t/derived.test:1013
CREATE FUNCTION func1 (param1 INTEGER) RETURNS INT NOT DETERMINISTIC
return param1;
--#
-- source: t/derived.test:1015
CREATE FUNCTION func2 (param1 INTEGER) RETURNS INT
return param1;
--#
-- source: t/derived.test:1019
SELECT * FROM (SELECT * FROM t1) tt WHERE f1 = func1(f1);
--#
-- source: t/derived.test:1020
EXPLAIN SELECT * FROM (SELECT * FROM t1) tt WHERE f1 = func1(f1);
--#
-- source: t/derived.test:1021
SELECT * FROM (SELECT * FROM t1) tt WHERE f1 = func2(f1);
--#
-- source: t/derived.test:1022
EXPLAIN SELECT * FROM (SELECT * FROM t1) tt WHERE f1 = func2(f1);
--#
-- source: t/derived.test:1024
DROP FUNCTION func1;
--#
-- source: t/derived.test:1025
DROP FUNCTION func2;
--#
-- source: t/derived.test:1032
CREATE TABLE t1 ( fk INT) ENGINE=INNODB;
--#
-- source: t/derived.test:1033
CREATE TABLE t2 (
f1 INT,  f2 INT,  f3 INT,  f4 INT,  f5 INT,  f6 INT,
f7 INT,  f8 INT,  f9 INT,  f10 INT, f11 INT, f12 INT,
f13 INT, f14 INT, f15 INT, f16 INT, f17 INT, f18 INT,
f19 INT, f20 INT, f21 INT, f22 INT, f23 INT, f24 INT,
f25 INT, f26 INT, f27 INT, f28 INT, f29 INT, f30 INT,
f31 INT, f32 TEXT, fk INT) ENGINE=INNODB;
--#
-- source: t/derived.test:1042
SELECT alias2.fk AS field1 FROM t1 AS alias1 JOIN
  (SELECT * FROM t2 ) AS alias2 ON alias1.fk = alias2.fk;
--#
-- source: t/derived.test:1044
EXPLAIN
SELECT alias2.fk AS field1 FROM t1 AS alias1 JOIN
  (SELECT * FROM t2 ) AS alias2 ON alias1.fk = alias2.fk;
--#
-- source: t/derived.test:1054
CREATE TABLE t1 (f1 int) ENGINE=myisam;
--#
-- source: t/derived.test:1055
CREATE TABLE t2 (f1 text) ENGINE=innodb;
--#
-- source: t/derived.test:1056
SELECT 1 FROM (
  ( SELECT * FROM ( SELECT * FROM t2 ) AS alias1 ) AS alias1,
  ( SELECT * FROM t1 ) AS alias2 );
--#
-- source: t/derived.test:1065
SET @save_switch= @@SESSION.optimizer_switch;
--#
-- source: t/derived.test:1066
SET @@SESSION.optimizer_switch="batched_key_access=on,derived_merge=off";
--#
-- source: t/derived.test:1068
CREATE TABLE t1 ( pk integer auto_increment,
col_blob_key blob, primary key (pk)) ENGINE=innodb;
--#
-- source: t/derived.test:1071
CREATE TABLE t2 (col_tinytext tinytext null,
pk integer auto_increment, col_text text,
col_blob blob, primary key (pk)) ENGINE=innodb;
--#
-- source: t/derived.test:1075
SELECT alias1.col_text AS field1 ,
       alias1.col_tinytext AS field2
FROM t2 AS alias1
  LEFT OUTER JOIN ( SELECT * FROM t1 ) AS alias2 ON alias1.pk = alias2.pk
WHERE alias2.pk >=1  AND alias2.pk < 3
ORDER BY field1,field2 ASC;
--#
-- source: t/derived.test:1082
SET @@SESSION.optimizer_switch= @save_switch;
--#
-- source: t/derived.test:1089
SET @save_switch= @@optimizer_switch;
--#
-- source: t/derived.test:1090
SET @@optimizer_switch="materialization=off,derived_merge=off";
--#
-- source: t/derived.test:1092
CREATE TABLE t1 (pk INTEGER PRIMARY KEY, vc VARCHAR(20)) charset utf8mb4;
--#
-- source: t/derived.test:1094
INSERT INTO t1 VALUES(7, 'seven'), (13, 'thirteen');
--#
-- source: t/derived.test:1096
CREATE TABLE t2 (pk INTEGER PRIMARY KEY, vc1 VARCHAR(20), vc2 VARCHAR(20)) charset utf8mb4;
--#
-- source: t/derived.test:1098
INSERT INTO t2 VALUES(7, 'seven', 's'), (14, 'fourteen', 'f');
--#
-- source: t/derived.test:1100
CREATE TABLE t3 (pk INTEGER PRIMARY KEY, vc VARCHAR(20)) charset utf8mb4;
--#
-- source: t/derived.test:1102
INSERT INTO t3 VALUES(5, 'f'), (6, 's'), (7, 's');
--#
-- source: t/derived.test:1105
SELECT derived.vc
FROM (SELECT * FROM t1) AS derived
WHERE derived.vc IN (
  SELECT t2.vc1
  FROM t2 JOIN t3 ON t2.vc2=t3.vc);
--#
-- source: t/derived.test:1113
SET @@optimizer_switch= @save_switch;
--#
-- source: t/derived.test:1126
CREATE TABLE t1 (
  `col_int_key` int(11) NOT NULL,
  `col_varchar_nokey` varchar(1) NOT NULL
) ENGINE=MyISAM;
--#
-- source: t/derived.test:1131
INSERT INTO t1 VALUES (8,'m'), (4,'b'), (4,'x'), (7,'g'), (4,'p');
--#
-- source: t/derived.test:1135
SELECT col_int_key
FROM t1
WHERE ( NOT EXISTS (
  SELECT col_varchar_nokey
  FROM t1
  WHERE ( 7 ) IN (
      SELECT v1.col_int_key
      FROM ( v1 JOIN ( SELECT * FROM t1 ) AS d1
        ON ( d1.col_varchar_nokey = v1.col_varchar_nokey ) )
    )
) )
;
--#
-- source: t/derived.test:1156
CREATE TABLE t1 (pk int(11)) ENGINE=InnoDB;
--#
-- source: t/derived.test:1159
CREATE TABLE t2 (pk int(11)) ENGINE=InnoDB;
--#
-- source: t/derived.test:1162
CREATE VIEW v1 AS SELECT DISTINCT pk FROM t1;
--#
-- source: t/derived.test:1164
SELECT pk
FROM t2
WHERE pk IN ( SELECT * FROM v1 ) ;
--#
-- source: t/derived.test:1176
CREATE TABLE t1 (
  col_varchar varchar(1024) CHARACTER SET utf8mb3 DEFAULT NULL,
  stub1 varchar(1024) CHARACTER SET utf8mb3 DEFAULT NULL,
  stub2 varchar(1024) CHARACTER SET utf8mb3 DEFAULT NULL,
  stub3 varchar(1024) CHARACTER SET utf8mb3 DEFAULT NULL
);
--#
-- source: t/derived.test:1183
INSERT INTO t1 VALUES
  ('d','d','l','ther'),
  (NULL,'s','NJBIQ','trzetuchv'),
  (-715390976,'coul','MYWFB','cfhtrzetu'),
  (1696792576,'f','i\'s','c'),
  (1,'i','ltpemcfhtr','gsltpemcf'),
  (-663027712,'mgsltpemcf','sa','amgsltpem'),
  (-1686700032,'JPRVK','i','vamgsltpe'),
  (NULL,'STUNB','UNVJV','u'),
  (5,'oka','qyihvamgsl','AXSMD'),
  (NULL,'tqwmqyihva','h','yntqwmqyi'),
  (3,'EGMJN','e','e');
--#
-- source: t/derived.test:1196
CREATE TABLE t2 (
  col_varchar varchar(10) DEFAULT NULL,
  col_int INT DEFAULT NULL
) charset utf8mb4;
--#
-- source: t/derived.test:1201
INSERT INTO t2 VALUES ('d',9);
--#
-- source: t/derived.test:1203
SET @save_heap_size= @@max_heap_table_size;
--#
-- source: t/derived.test:1204
SET @@max_heap_table_size= 16384;
--#
-- source: t/derived.test:1208
SELECT t2.col_int
FROM t2
    RIGHT JOIN ( SELECT * FROM t1 ) AS dt
  ON t2.col_varchar = dt.col_varchar
WHERE t2.col_int IS NOT NULL ;
--#
-- source: t/derived.test:1215
EXPLAIN
SELECT t2.col_int
FROM t2
    RIGHT JOIN ( SELECT * FROM t1 ) AS dt
  ON t2.col_varchar = dt.col_varchar
WHERE t2.col_int IS NOT NULL ;
--#
-- source: t/derived.test:1222
SET @@max_heap_table_size= @save_heap_size;
--#
-- source: t/derived.test:1232
CREATE TABLE t1 (
  col_int_key INT DEFAULT NULL,
  col_time_nokey TIME DEFAULT NULL,
  col_varchar_key VARCHAR(1) DEFAULT NULL,
  col_varchar_nokey VARCHAR(1) DEFAULT NULL,
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key,col_int_key)
) charset latin1;
--#
-- source: t/derived.test:1241
INSERT INTO t1 VALUES
 (8,'22:55:23','x','x'),
 (7,'10:19:31','d','d'),
 (1,'14:40:36','r','r'),
 (7,'04:37:47','f','f'),
 (9,'19:34:06','y','y'),
 (NULL,'20:35:33','u','u'),
 (1,NULL,'m','m'),
 (9,'14:43:37',NULL,NULL),
 (2,'02:23:09','o','o'),
 (9,'01:22:45','w','w'),
 (2,'00:00:00','m','m'),
 (4,'00:13:25','q','q'),
 (0,'03:47:16',NULL,NULL),
 (4,'01:41:48','d','d'),
 (8,'00:00:00','g','g'),
 (NULL,'22:32:04','x','x'),
 (NULL,'16:44:14','f','f'),
 (0,'17:38:37','p','p'),
 (NULL,'08:46:48','j','j'),
 (8,'14:11:27','c','c');
--#
-- source: t/derived.test:1263
CREATE TABLE t2 (
  col_int_key INT DEFAULT NULL,
  col_time_nokey TIME DEFAULT NULL,
  col_varchar_key VARCHAR(1) DEFAULT NULL,
  col_varchar_nokey VARCHAR(1) DEFAULT NULL,
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key,col_int_key)
) charset latin1;
--#
-- source: t/derived.test:1272
INSERT INTO t2 VALUES
 (4,'22:34:09','v','v'),
 (62,'14:26:02','v','v'),
 (7,'14:03:03','c','c'),
 (1,'01:46:09',NULL,NULL),
 (0,'16:21:18','x','x'),
 (7,'18:56:33','i','i'),
 (7,NULL,'e','e'),
 (1,'09:29:08','p','p'),
 (7,'19:11:10','s','s'),
 (1,'11:57:26','j','j'),
 (5,'00:39:46','z','z'),
 (2,'03:28:15','c','c'),
 (0,'06:44:18','a','a'),
 (1,'14:36:39','q','q'),
 (8,'18:42:45','y','y'),
 (1,'02:57:29',NULL,NULL),
 (1,'16:46:13','r','r'),
 (9,'19:39:02','v','v'),
 (1,NULL,NULL,NULL),
 (5,'20:58:33','r','r');
--#
-- source: t/derived.test:1294
CREATE TABLE t3 (
  col_int_key INT DEFAULT NULL,
  col_time_nokey TIME DEFAULT NULL,
  col_varchar_key VARCHAR(1) DEFAULT NULL,
  col_varchar_nokey VARCHAR(1) DEFAULT NULL,
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key,col_int_key)
) charset latin1;
--#
-- source: t/derived.test:1303
INSERT INTO t3 VALUES (8,'04:07:22','g','g');
--#
-- source: t/derived.test:1309
SELECT col_time_nokey AS x
FROM (SELECT * FROM t2) AS outr
WHERE col_varchar_nokey IN (
  SELECT innr.col_varchar_key
  FROM (SELECT * FROM t3) AS innr2
    LEFT JOIN (SELECT * FROM t1) AS innr
    ON innr2.col_varchar_key >= innr.col_varchar_key
  WHERE outr.col_varchar_nokey = 'e'
  )
  AND outr.col_varchar_key <> 'r'
;
--#
-- source: t/derived.test:1330
create table t1 (
field00 int, field01 int, field02 int, field03 int,
field04 int, field05 int, field06 int, field07 int,
field10 int, field11 int, field12 int, field13 int,
field14 int, field15 int, field16 int, field17 int,
field20 int, field21 int, field22 int, field23 int,
field24 int, field25 int, field26 int, field27 int,
field30 int, field31 int, field32 int, field33 int,
field34 int, field35 int, field36 int, field37 int,
field40 int, field41 int, field42 int, field43 int,
field44 int, field45 int, field46 int, field47 int,
field50 int, field51 int, field52 int, field53 int,
field54 int, field55 int, field56 int, field57 int,
field60 int, field61 int, field62 int, field63 int,
field64 int, field65 int, field66 int, field67 int,
field70 int, field71 int, field72 int, field73 int,
field74 int, field75 int, field76 int, field77 int,
field100 int
);
--#
-- source: t/derived.test:1350
insert into t1(field100) values (1),(2),(3),(4),(5),(6),(7),(8),(9),(0);
--#
-- source: t/derived.test:1351
insert into t1 select * from t1;
--#
-- source: t/derived.test:1358
select tt.field100 from t1 join (select * from t1) tt where t1.field100=tt.field100
limit 1;
--#
-- source: t/derived.test:1361
explain
select tt.field100 from t1 join (select * from t1) tt where t1.field100=tt.field100
limit 1;
--#
-- source: t/derived.test:1373
CREATE TABLE t1 (
  col_varchar_key varchar(1),
  col_varchar_nokey varchar(1),
  KEY col_varchar_key (col_varchar_key)
) charset utf8mb4 ENGINE=MyISAM;
--#
-- source: t/derived.test:1379
INSERT INTO t1 VALUES ('r','r');
--#
-- source: t/derived.test:1381
CREATE TABLE t2 (
  col_varchar_key varchar(1),
  col_varchar_nokey varchar(1),
  KEY col_varchar_key (col_varchar_key)
) charset utf8mb4;
--#
-- source: t/derived.test:1387
INSERT INTO t2 VALUES
 (NULL,NULL),
 ('r','r');
--#
-- source: t/derived.test:1391
CREATE TABLE t3 (
  col_int_key int,
  col_varchar_key varchar(1),
  col_varchar_nokey varchar(1),
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key, col_int_key)
) charset utf8mb4;
--#
-- source: t/derived.test:1399
INSERT INTO t3 VALUES
 (9,'f','f'),
 (4,'y','y'),
 (3,'u','u'),
 (2,'m','m'),
 (NULL,NULL,NULL),
 (2,'o','o'),
 (NULL,'r','r'),
 (6,'m','m'),
 (7,'q','q'),
 (6,'c','c');
--#
-- source: t/derived.test:1415
SELECT grandparent.col_varchar_nokey AS g1
FROM (SELECT * FROM t3) AS grandparent
WHERE grandparent.col_varchar_nokey IN
 (SELECT parent.col_varchar_key AS p1
  FROM (SELECT * FROM t2) AS parent
  WHERE grandparent.col_varchar_key IN (
    SELECT child1.col_varchar_key AS c1
    FROM (SELECT * FROM t1) AS child1
      LEFT JOIN (SELECT * FROM t2) AS child2
      ON child1.col_varchar_nokey <> child2.col_varchar_key
    )
    AND grandparent.col_int_key IS UNKNOWN
  )
ORDER BY grandparent.col_varchar_nokey;
--#
-- source: t/derived.test:1441
CREATE TABLE t1 ( pk INT, col_blob BLOB ) ENGINE = MyISAM;
--#
-- source: t/derived.test:1442
CREATE TABLE t2 ( pk INT, col_blob BLOB ) ENGINE = InnoDB;
--#
-- source: t/derived.test:1446
SELECT pk FROM ( SELECT col_blob, pk FROM t2 ) AS A NATURAL JOIN t1;
--#
-- source: t/derived.test:1449
SHOW STATUS LIKE 'Created_tmp_tables';
--#
-- source: t/derived.test:1450
EXPLAIN SELECT pk FROM ( SELECT col_blob, pk FROM t2 ) AS a NATURAL JOIN t1;
--#
-- source: t/derived.test:1458
CREATE TABLE t1 (a INT, b BLOB) ENGINE=InnoDB;
--#
-- source: t/derived.test:1459
CREATE TABLE t2 (c INT);
--#
-- source: t/derived.test:1460
CREATE TABLE t3 (d INT);
--#
-- source: t/derived.test:1476
CREATE TABLE t1 (
 a INTEGER NOT NULL,
 b VARCHAR(1000) NOT NULL,
 c TEXT NOT NULL
)ENGINE=InnoDB;
--#
-- source: t/derived.test:1482
INSERT INTO t1 VALUES (1, 'xxx', 'abc');
--#
-- source: t/derived.test:1483
INSERT INTO t1 VALUES (2, 'yyy', 'abc');
--#
-- source: t/derived.test:1484
INSERT INTO t1 SELECT a, b, c FROM t1 WHERE b='yyy';
--#
-- source: t/derived.test:1488
CREATE TABLE t2 (
 a INTEGER NOT NULL
)ENGINE=InnoDB;
--#
-- source: t/derived.test:1497
SET @@SESSION.optimizer_switch="index_condition_pushdown=on";
--#
-- source: t/derived.test:1499
EXPLAIN SELECT a1.a, a1.b, a1.c FROM (SELECT a, b, c FROM t1 ) a1
JOIN t2 ON a1.a=t2.a WHERE a1.b='xxx';
--#
-- source: t/derived.test:1502
SELECT a1.a, a1.b, a1.c FROM (SELECT a, b, c FROM t1 ) a1
JOIN t2 ON a1.a=t2.a WHERE a1.b='xxx';
--#
-- source: t/derived.test:1505
SET @@SESSION.optimizer_switch= @save_optimizer_switch;
--#
-- source: t/derived.test:1515
CREATE TABLE t1(a INTEGER, b INTEGER);
--#
-- source: t/derived.test:1516
CREATE TABLE t2(a INTEGER, b INTEGER);
--#
-- source: t/derived.test:1518
INSERT INTO t1 VALUES(1, 10), (2, 20);
--#
-- source: t/derived.test:1519
INSERT INTO t2 VALUES(1, 100), (2, 200);
--#
-- source: t/derived.test:1526
SELECT *
FROM t1 JOIN (SELECT * FROM t2) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1532
SELECT *
FROM t1, (SELECT * FROM t2) AS dt WHERE t1.a=dt.a;
--#
-- source: t/derived.test:1538
SELECT *
FROM (t1 JOIN t2 ON t1.a=t2.a) JOIN (SELECT * FROM t2) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1544
SELECT *
FROM t1 JOIN (SELECT t2.a, t2.b FROM t1 JOIN t2 USING (a)) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1550
SELECT *
FROM (t1 JOIN t2 USING (a))
     JOIN
     (SELECT t2.a, t2.b FROM t1 JOIN t2 USING (a)) AS dt
     ON t1.a=dt.a;
--#
-- source: t/derived.test:1559
SELECT *
FROM (t1 JOIN t2 USING (a))
     JOIN
     (SELECT t1.a, t2.b FROM t1 JOIN t2 USING (a)) AS dt1
     ON t1.a=dt1.a AND t2.b=dt1.b
     JOIN
     (SELECT t2.a, t2.b FROM t1 JOIN t2 USING (a)) AS dt2
     ON dt1.a=dt2.a;
--#
-- source: t/derived.test:1571
SELECT *
FROM t1 JOIN (SELECT t2.a, t2.b FROM t1 JOIN t2 USING (a)
              WHERE t1.b > 15) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1580
SELECT *
FROM t1 JOIN (SELECT * FROM t2
              WHERE a IN (SELECT a FROM t1)) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1589
SELECT *
FROM t1 JOIN (SELECT * FROM t2 UNION SELECT * FROM t2) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1595
SELECT *
FROM t1 JOIN (SELECT * FROM t2 UNION ALL SELECT * FROM t2) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1602
SELECT *
FROM t1 JOIN (SELECT DISTINCT a, b FROM t2) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1608
SELECT *
FROM t1 JOIN (SELECT SUM(a) AS a, SUM(b) AS b FROM t2) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1614
SELECT *
FROM t1 JOIN (SELECT a, SUM(b) AS b FROM t2 GROUP BY a) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1620
SELECT *
FROM t1 JOIN (SELECT 1 AS a FROM t2 HAVING COUNT(*) > 1) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1626
SELECT *
FROM t1 JOIN (SELECT * FROM t2 LIMIT 1) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1632
SELECT *
FROM t1 JOIN (SELECT * FROM t2 LIMIT 2 OFFSET 1) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1638
SELECT *
FROM t1 JOIN (SELECT 1 AS a) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1644
SELECT *
FROM t1 JOIN (SELECT a, b, @c:= a+b FROM t2) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1654
SELECT *
FROM (SELECT * FROM t2 ORDER BY t2.a) AS dt;
--#
-- source: t/derived.test:1660
SELECT *
FROM (SELECT * FROM t2 ORDER BY t2.a DESC) AS dt;
--#
-- source: t/derived.test:1666
SELECT *
FROM (SELECT * FROM t2 ORDER BY t2.a) AS dt
WHERE dt.a > 0;
--#
-- source: t/derived.test:1673
SELECT *
FROM (SELECT * FROM t2 ORDER BY t2.a DESC) AS dt
WHERE dt.a > 0;
--#
-- source: t/derived.test:1682
SELECT *
FROM t1 JOIN (SELECT * FROM t2 ORDER BY t2.a) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1688
SELECT *
FROM t1 JOIN (SELECT * FROM t2 ORDER BY t2.a DESC) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1696
SELECT dt.a, COUNT(*)
FROM (SELECT * FROM t2 ORDER BY t2.a) AS dt
GROUP BY dt.a;
--#
-- source: t/derived.test:1703
SELECT dt.a, COUNT(*)
FROM (SELECT * FROM t2 ORDER BY t2.a DESC) AS dt
GROUP BY dt.a;
--#
-- source: t/derived.test:1710
SELECT COUNT(*)
FROM (SELECT * FROM t2 ORDER BY t2.a) AS dt;
--#
-- source: t/derived.test:1716
SELECT COUNT(*)
FROM (SELECT * FROM t2 ORDER BY t2.a DESC) AS dt;
--#
-- source: t/derived.test:1722
SELECT DISTINCT *
FROM (SELECT * FROM t2 ORDER BY t2.a) AS dt;
--#
-- source: t/derived.test:1728
SELECT DISTINCT *
FROM (SELECT * FROM t2 ORDER BY t2.a DESC) AS dt;
--#
-- source: t/derived.test:1736
SELECT *
FROM t1 JOIN (SELECT * FROM t2 ORDER BY t2.a) AS dt ON t1.a=dt.a
ORDER BY t1.b;
--#
-- source: t/derived.test:1743
SELECT *
FROM t1 JOIN (SELECT * FROM t2 ORDER BY t2.a DESC) AS dt ON t1.a=dt.a
ORDER BY t1.b;
--#
-- source: t/derived.test:1752
SELECT *
FROM t1 JOIN (SELECT a, (SELECT COUNT(*) FROM t1) AS b FROM t2) AS dt
     ON t1.a=dt.a;
--#
-- source: t/derived.test:1761
SELECT *
FROM t1 JOIN (SELECT a, (SELECT b) AS b FROM t2) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1779
SET @@optimizer_switch="derived_merge=on";
--#
-- source: t/derived.test:1789
INSERT INTO (SELECT * FROM t1) AS dt VALUES(9, 99);
--#
-- source: t/derived.test:1792
INSERT INTO (SELECT * FROM t1) AS dt SELECT 9, 99;
--#
-- source: t/derived.test:1798
UPDATE t1 JOIN (SELECT * FROM t2) AS dt ON t1.a=dt.a SET dt.b=dt.b+1;
--#
-- source: t/derived.test:1801
DELETE FROM (SELECT * FROM t1) AS dt WHERE a=1;
--#
-- source: t/derived.test:1804
DELETE dt FROM t1 JOIN (SELECT * FROM t2) AS dt ON t1.a=dt.a WHERE t1.a=1;
--#
-- source: t/derived.test:1808
UPDATE t1 JOIN (SELECT * FROM t2) AS dt ON t1.a=dt.a SET t1.b=t1.b+1;
--#
-- source: t/derived.test:1810
DELETE t1 FROM t1 JOIN (SELECT * FROM t2) AS dt ON t1.a=dt.a WHERE t1.a=1;
--#
-- source: t/derived.test:1820
CREATE TABLE t1 (
  pk int NOT NULL,
  col_int_key int NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key, col_int_key)
) charset utf8mb4;
--#
-- source: t/derived.test:1828
INSERT INTO t1 VALUES
(1,4,'j'), (2,6,'v'), (3,3,'c'), (4,5,'m'), (5,3,'d'), (6,246,'d'), (7,2,'y'), (8,9,'t'),
(9,3,'d'), (10,8,'s'), (11,1,'r'), (12,8,'m'), (13,8,'b'), (14,5,'x'), (15,7,'g'), (16,5,'p'),
(17,1,'q'), (18,6,'w'), (19,2,'d'), (20,9,'e');
--#
-- source: t/derived.test:1833
CREATE TABLE t2 (
  pk int NOT NULL,
  col_int_nokey int NOT NULL,
  col_int_key int NOT NULL,
  col_date_key date NOT NULL,
  col_varchar_nokey varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_date_key (col_date_key)
) charset utf8mb4;
--#
-- source: t/derived.test:1844
INSERT INTO t2 VALUES (1,1,7,'1900-01-01','k');
--#
-- source: t/derived.test:1846
CREATE TABLE t3 (
  pk int NOT NULL ,
  col_date_nokey date NOT NULL,
  col_varchar_nokey varchar(1) NOT NULL,
  PRIMARY KEY (pk)
) charset utf8mb4;
--#
-- source: t/derived.test:1853
INSERT INTO t3 VALUES (10,'1900-01-01','b');
--#
-- source: t/derived.test:1856
SELECT outr.col_date_key AS x
FROM (SELECT * FROM t1) AS outr2 LEFT JOIN (SELECT * FROM t2) AS outr
     ON outr2.col_varchar_key = outr.col_varchar_nokey
WHERE (outr.col_int_key, outr.col_int_key) IN
       (SELECT innr.pk AS x, innr.pk AS y
        FROM (SELECT * FROM t3) AS innr
        WHERE innr.col_date_nokey IS NOT NULL XOR
              innr.col_varchar_nokey > 'p'
        ORDER BY innr.col_date_nokey) XOR
      (outr.col_int_nokey < 2 OR
       NOT outr.col_int_key IS NULL)
ORDER BY outr.col_int_key,
         outr.pk;
--#
-- source: t/derived.test:1877
CREATE TABLE t1 (
  pk int NOT NULL,
  col_int_nokey int NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_key(col_varchar_key)
) charset utf8mb4 ENGINE=InnoDB;
--#
-- source: t/derived.test:1885
INSERT INTO t1 VALUES
 (10,1,'v'), (11,7,'s'), (12,4,'l'), (13,7,'y'), (14,0,'c'), (15,2,'i');
--#
-- source: t/derived.test:1888
CREATE TABLE t2 (
  pk int NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  col_varchar_nokey varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key)
) charset utf8mb4 ENGINE=InnoDB;
--#
-- source: t/derived.test:1896
INSERT INTO t2 VALUES (1,'k','k');
--#
-- source: t/derived.test:1898
CREATE TABLE t3 (
  pk int NOT NULL,
  col_varchar_nokey varchar(1) NOT NULL,
  PRIMARY KEY (pk)
) charset utf8mb4 ENGINE=InnoDB;
--#
-- source: t/derived.test:1904
INSERT INTO t3 VALUES
 (1,'j'), (2,'v'), (3,'c'), (4,'m'), (5,'d');
--#
-- source: t/derived.test:1934
CREATE TABLE t1 (
  col_time_nokey time NOT NULL
);
--#
-- source: t/derived.test:1938
INSERT INTO t1 VALUES ('00:00:00');
--#
-- source: t/derived.test:1940
CREATE TABLE t2 (
  pk int NOT NULL,
  col_int_nokey int NOT NULL,
  col_int_key int NOT NULL,
  col_date_nokey date NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  col_varchar_nokey varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key(col_int_key),
  KEY col_varchar_key(col_varchar_key, col_int_key)
) charset utf8mb4;
--#
-- source: t/derived.test:1952
INSERT INTO t2 VALUES
(1,4,0,'0001-01-01','j','j'), (2,6,8,'2004-09-18','v','v'),
(3,3,1,'2009-12-01','c','c'), (4,5,8,'2004-12-17','m','m'),
(5,3,9,'2000-03-14','d','d'), (6,246,24,'2000-10-08','d','d'),
(7,2,6,'2006-05-25','y','y'), (8,9,1,'2008-01-23','t','t'),
(9,3,6,'2007-06-18','d','d'), (10,8,2,'2002-10-13','s','s'),
(11,1,4,'1900-01-01','r','r'), (12,8,8,'0001-01-01','m','m'),
(13,8,4,'2006-03-09','b','b'), (14,5,4,'2001-06-05','x','x'),
(15,7,7,'2006-05-28','g','g'), (16,5,4,'2001-04-19','p','p'),
(17,1,1,'1900-01-01','q','q'), (18,6,9,'2004-08-20','w','w'),
(19,2,4,'2004-10-10','d','d'), (20,9,8,'2000-04-02','e','e');
--#
-- source: t/derived.test:1964
CREATE TABLE t3 (
  pk int NOT NULL,
  col_int_key int NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key, col_int_key)
) charset utf8mb4;
--#
-- source: t/derived.test:1972
INSERT INTO t3 VALUES
(10,1,'v'), (11,7,'s'), (12,4,'l'), (13,7,'y'), (14,0,'c'),
(15,2,'i'), (16,9,'h'), (17,4,'q'), (18,0,'a'), (19,9,'v'),
(20,1,'u'), (21,3,'s'), (22,8,'y'), (23,8,'z'), (24,18,'h'),
(25,84,'p'), (26,6,'e'), (27,3,'i'), (28,6,'y'), (29,6,'w');
--#
-- source: t/derived.test:1978
CREATE TABLE t4 (
  pk int NOT NULL,
  col_int_nokey int NOT NULL,
  col_int_key int NOT NULL,
  col_varchar_nokey varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
) charset utf8mb4;
--#
-- source: t/derived.test:1987
INSERT INTO t4 VALUES (10,8,7,'b');
--#
-- source: t/derived.test:1990
SELECT outr.pk AS x
FROM (SELECT * FROM t1) AS outr2
     LEFT JOIN (SELECT * FROM t2) AS outr
     ON outr2.col_time_nokey >= outr.col_date_nokey
WHERE (outr.col_int_nokey, outr.col_int_key) IN
       (SELECT innr.col_int_key AS x,
               innr.col_int_nokey AS y
        FROM (SELECT * FROM t3) AS innr2
             LEFT JOIN (SELECT * FROM t4) AS innr
             ON innr2.col_varchar_key <> innr.col_varchar_nokey
        WHERE innr.col_int_key <> innr.pk OR innr.pk = 9
       ) AND
       outr.pk < 7 XOR outr.col_varchar_nokey <> 'i'
ORDER BY outr.col_varchar_key, outr.pk;
--#
-- source: t/derived.test:2012
CREATE TABLE t1 (
  pk int NOT NULL
);
--#
-- source: t/derived.test:2016
CREATE TABLE t2 (
  pk int NOT NULL,
  col_int_key int DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key, col_int_key)
);
--#
-- source: t/derived.test:2025
CREATE TABLE t3 (
  pk int NOT NULL AUTO_INCREMENT,
  col_int_nokey int DEFAULT NULL,
  col_varchar_nokey varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/derived.test:2063
CREATE TABLE t1 (
  pk INTEGER PRIMARY KEY
);
--#
-- source: t/derived.test:2069
CREATE TABLE t2 (
  pk INTEGER PRIMARY KEY
);
--#
-- source: t/derived.test:2073
INSERT INTO t2 VALUES (0),(1),(2);
--#
-- source: t/derived.test:2076
SELECT SHA2(pk,256) IN (SELECT * FROM (SELECT '' FROM t2) a) FROM t1;
--#
-- source: t/derived.test:2087
CREATE TABLE t1 (
  pk int NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  PRIMARY KEY (pk)
) engine=innodb;
--#
-- source: t/derived.test:2093
CREATE TABLE t2 (
  pk int NOT NULL,
  col_int_key int NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
) engine=innodb;
--#
-- source: t/derived.test:2100
CREATE TABLE t3 (
  pk int NOT NULL,
  PRIMARY KEY (pk)
) engine=innodb;
--#
-- source: t/derived.test:2105
CREATE TABLE t4 (
  pk int NOT NULL ,
  col_varchar_key varchar(1) NOT NULL,
  PRIMARY KEY (pk)
) engine=innodb;
--#
-- source: t/derived.test:2139
CREATE TABLE t1 (
  pk int NOT NULL ,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_varchar_nokey varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/derived.test:2146
CREATE TABLE t2 (
  pk int NOT NULL,
  col_int_nokey int DEFAULT NULL,
  col_int_key int DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_varchar_nokey varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/derived.test:2181
CREATE TABLE t1 (
  pk int NOT NULL,
  col_int_nokey int DEFAULT NULL,
  col_int_key int DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_date_key (col_date_key),
  KEY col_varchar_key (col_varchar_key, col_int_key)
) charset utf8mb4;
--#
-- source: t/derived.test:2193
CREATE TABLE t2 (
  pk int NOT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk)
) charset utf8mb4;
--#
-- source: t/derived.test:2199
CREATE TABLE t3 (
  pk int NOT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_varchar_nokey varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk)
) charset utf8mb4;
--#
-- source: t/derived.test:2207
SELECT STRAIGHT_JOIN alias1.col_date_key AS field1
FROM t1 AS alias1
     INNER JOIN
     ((SELECT  sq1_alias1.col_varchar_key
       FROM t1 AS sq1_alias1 RIGHT OUTER JOIN t2 AS sq1_alias2
            ON sq1_alias2.pk = sq1_alias1.col_int_key
       WHERE ('n', 'l') IN
          (SELECT
                  c_sq1_alias1.col_varchar_nokey AS c_sq1_field1,
                  c_sq1_alias1.col_varchar_key AS c_sq1_field2
           FROM t3 AS c_sq1_alias1
                INNER JOIN
                 (t1 AS c_sq1_alias2
                  INNER JOIN t1 AS c_sq1_alias3
                  ON c_sq1_alias3.col_varchar_key = c_sq1_alias2.col_varchar_key
                 )
                 ON c_sq1_alias3.pk = c_sq1_alias2.pk
           WHERE c_sq1_alias3.col_int_nokey <> c_sq1_alias2.col_int_nokey
          ) AND
             sq1_alias2.col_varchar_key = 't'
       ) AS alias2
        INNER JOIN t3 AS alias3
        ON alias3.col_varchar_nokey = alias2.col_varchar_key
      )
      ON alias3.col_varchar_key = alias2.col_varchar_key;
--#
-- source: t/derived.test:2240
CREATE TABLE t(a INTEGER);
--#
-- source: t/derived.test:2241
CREATE VIEW v AS SELECT * FROM t;
--#
-- source: t/derived.test:2243
SET optimizer_switch='derived_merge=off';
--#
-- source: t/derived.test:2244
PREPARE s1 FROM 'SELECT * FROM v';
--#
-- source: t/derived.test:2245
PREPARE s2 FROM 'SELECT * FROM (SELECT * FROM t) AS dt';
--#
-- source: t/derived.test:2246
SET optimizer_switch='derived_merge=on';
--#
-- source: t/derived.test:2247
EXECUTE s1;
--#
-- source: t/derived.test:2248
EXECUTE s2;
--#
-- source: t/derived.test:2250
DEALLOCATE PREPARE s1;
--#
-- source: t/derived.test:2251
DEALLOCATE PREPARE s2;
--#
-- source: t/derived.test:2257
CREATE TABLE t1
 (pk INTEGER PRIMARY KEY,
  col_int_nokey INTEGER,
  col_varchar_nokey VARCHAR(1),
  col_varchar_key VARCHAR(1),
  KEY col_varchar_key(col_varchar_key)
) charset utf8mb4 engine=innodb;
--#
-- source: t/derived.test:2265
INSERT INTO t1 (pk) VALUES
 (1), (2), (3), (4), (5), (6), (7), (8), (9), (10),
 (11), (12), (13), (14), (15), (16), (17), (18), (19), (20);
--#
-- source: t/derived.test:2269
CREATE TABLE t2
 (pk INTEGER PRIMARY KEY,
  col_varchar_key VARCHAR(1),
  KEY col_varchar_key(col_varchar_key)
) charset utf8mb4 engine=innodb;
--#
-- source: t/derived.test:2275
INSERT INTO t2 (pk) VALUES
 (1), (2), (3), (4), (5), (6), (7), (8), (9), (10),
 (11), (12), (13), (14), (15), (16), (17), (18), (19), (20);
--#
-- source: t/derived.test:2279
CREATE TABLE t3
 (pk INTEGER PRIMARY KEY,
  col_varchar_key VARCHAR(1),
  KEY col_varchar_key(col_varchar_key)
) charset utf8mb4 engine=innodb;
--#
-- source: t/derived.test:2285
INSERT INTO t3 (pk) VALUES
 (1), (2);
--#
-- source: t/derived.test:2291
SELECT MIN(alias1.col_varchar_nokey) AS field1
FROM (SELECT sq1_alias1.*
      FROM t1 AS sq1_alias1, t1 AS sq1_alias2
      WHERE sq1_alias1.col_varchar_nokey IN
                (SELECT c_sq1_alias2.col_varchar_key AS c_sq1_field1
                 FROM t1 AS c_sq1_alias1 INNER JOIN
                      t1 AS c_sq1_alias2
                      ON c_sq1_alias2.col_varchar_nokey = c_sq1_alias1.col_varchar_key
                 WHERE c_sq1_alias1.col_int_nokey <> c_sq1_alias1.col_int_nokey
                ) AND
            sq1_alias2.pk = sq1_alias1.pk
     ) AS alias1,
     (SELECT sq2_alias1.*
      FROM t2 AS sq2_alias1 RIGHT JOIN
           t3 AS sq2_alias2
           ON sq2_alias2.col_varchar_key = sq2_alias1.col_varchar_key
     ) AS alias2;
--#
-- source: t/derived.test:2319
CREATE TABLE t(id INT PRIMARY KEY,
               c1 INT, c2 INT, key(c2)) engine=InnoDB;
--#
-- source: t/derived.test:2321
INSERT INTO t(id, c1, c2) VALUES(1, 2, 3), (2, 3, 4), (3, 3, 4), (4, 3, 4);
--#
-- source: t/derived.test:2325
EXPLAIN SELECT * FROM
             (SELECT t1.c1
              FROM t t1 INNER JOIN t t2 ON t1.c1= 3
              GROUP BY t1.c1) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2331
EXPLAIN SELECT * FROM
             (SELECT t1.id
              FROM t t1 INNER JOIN t t2 ON t1.id=1 AND t1.c1=t2.id
              GROUP BY t1.id, t2.c2) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2337
EXPLAIN SELECT * FROM
             (SELECT t1.c1
              FROM t t1 INNER JOIN t t2 ON t1.c1= 3 AND t2.c2= 3
              GROUP BY t1.c1) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2343
EXPLAIN SELECT * FROM
             (SELECT t1.c1
              FROM t t1 INNER JOIN t t2 ON t1.c1= 3 AND t2.c2= 3
              GROUP BY t1.c1, t2.c2) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2349
EXPLAIN SELECT * FROM
             (SELECT t1.c1
              FROM t t1 INNER JOIN t t2 ON t1.c1= 3 AND t2.c2= 3
              GROUP BY t1.c1, t1.id) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2355
EXPLAIN SELECT * FROM
             (SELECT t1.id
              FROM t t1 INNER JOIN t t2 ON t1.id=1 AND t1.c1=t2.c1
              GROUP BY t2.c1, t1.id) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2361
EXPLAIN SELECT * FROM
             (SELECT t1.id
              FROM t t1 INNER JOIN t t2 ON t1.id=1 AND t1.c1=t2.id
              GROUP BY t2.c1, t1.id) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2367
EXPLAIN SELECT * FROM
             (SELECT t1.id
              FROM t t1 INNER JOIN t t2 ON t1.id=1 AND t1.c1=t2.id
              GROUP BY t2.c2, t1.id) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2379
EXPLAIN SELECT * FROM
             (SELECT t1.id
              FROM t t1 INNER JOIN t t2 INNER JOIN t t3 ON t1.id=1 AND t1.c1=t2.id AND t2.c1=t3.id
              GROUP BY t1.id, t2.c2, t3.c2) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2386
EXPLAIN SELECT * FROM
             (SELECT DISTINCT t1.id
              FROM t t1
              WHERE t1.id= 1) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2393
EXPLAIN SELECT * FROM
             (SELECT t1.id + 1
              FROM t t1 INNER JOIN t t2 ON t1.id= 1
              GROUP BY t1.id + 1) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2399
EXPLAIN SELECT * FROM
             (SELECT t1.c1
              FROM t t1 INNER JOIN t t2 ON t1.c1= 3
              GROUP BY 1.5) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2405
EXPLAIN SELECT * FROM
             (SELECT t1.id
              FROM t t1 INNER JOIN t t2 ON mod(t1.id,1000)= 1
              GROUP BY t1.id) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2411
EXPLAIN SELECT * FROM
             (SELECT t1.id + 1
              FROM t t1 INNER JOIN t t2 ON t1.id + 1= 2
              GROUP BY t1.id + 1) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2418
CREATE VIEW v1 AS SELECT c1 a FROM t WHERE c1 = 3;
--#
-- source: t/derived.test:2419
CREATE VIEW v2 AS SELECT c2 b FROM t WHERE c2 > 3;
--#
-- source: t/derived.test:2420
EXPLAIN SELECT * FROM (SELECT v1.a
               FROM v1 LEFT OUTER JOIN v2 ON v1.a = v2.b
               GROUP BY v1.a) p, t q
               WHERE q.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2426
CREATE VIEW v1 AS SELECT c1 a FROM t;
--#
-- source: t/derived.test:2428
EXPLAIN SELECT * FROM (SELECT v1.a
               FROM v1 LEFT OUTER JOIN v2 ON v1.a = v2.b AND v1.a = 10
               GROUP BY v1.a) p, t q
               WHERE q.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2433
EXPLAIN SELECT * FROM (SELECT v1.a
               FROM v1 LEFT OUTER JOIN v2 ON v1.a = v2.b
               WHERE v1.a = 3
               GROUP BY v1.a) p, t q
               WHERE q.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2444
CREATE TABLE t1(
  pk INTEGER PRIMARY KEY,
  k INTEGER,
  KEY k(k),
  nk INTEGER);
--#
-- source: t/derived.test:2450
INSERT INTO t1 VALUES(1, 10, 100), (2, 20, 200);
--#
-- source: t/derived.test:2452
set @optimizer_switch_saved=@@optimizer_switch;
--#
-- source: t/derived.test:2453
set @@optimizer_switch='firstmatch=off';
--#
-- source: t/derived.test:2456
SELECT t1.k
FROM t1 RIGHT JOIN
     (SELECT t2.*
      FROM t1 AS t2 JOIN t1 AS t3
           ON TRUE
      WHERE t3.k IN (SELECT k FROM t1 AS t4 WHERE k>1)
     ) AS dt
     ON t1.pk = dt.pk;
--#
-- source: t/derived.test:2476
CREATE TABLE t1(a INTEGER, b VARCHAR(10));
--#
-- source: t/derived.test:2478
INSERT INTO t1 VALUES (1,'a');
--#
-- source: t/derived.test:2480
CREATE TABLE t2(c INTEGER);
--#
-- source: t/derived.test:2482
INSERT INTO t2 VALUES(0);
--#
-- source: t/derived.test:2484
SELECT 1
FROM (SELECT b FROM t1 WHERE a) AS dt1
     RIGHT JOIN t2
     ON c NOT BETWEEN 1 AND 2
     NATURAL JOIN t1 AS t3;
--#
-- source: t/derived.test:2494
CREATE TABLE t1 (
 pk INTEGER,
 col_varchar JSON NOT NULL,
 PRIMARY KEY (pk)
);
--#
-- source: t/derived.test:2500
CREATE TABLE t2 (
 pk INTEGER,
 col_date_key DATE NOT NULL,
 PRIMARY KEY (pk)
);
--#
-- source: t/derived.test:2507
SELECT *
FROM (SELECT alias2.pk AS field1
      FROM t1 AS alias1
           LEFT OUTER JOIN t2 AS alias2
           ON JSON_UNQUOTE(JSON_EXTRACT(alias1.col_varchar,'$.varc'))
              COLLATE utf8mb4_general_ci = alias2.col_date_key
      GROUP BY JSON_QUOTE(JSON_EXTRACT(field1,'$.intc'))
     ) AS dt;
--#
-- source: t/derived.test:2521
CREATE TABLE t1 (
  c1n varchar(1) NOT NULL,
  c1k varchar(2) DEFAULT NULL,
  KEY c1k (c1k)
);
--#
-- source: t/derived.test:2527
INSERT INTO t1 VALUES ('j','jj'),('r','rr');
--#
-- source: t/derived.test:2529
CREATE TABLE t2 (
  c2k varchar(1) NOT NULL,
  c2n varchar(2) DEFAULT NULL,
  KEY c2k (c2k)
);
--#
-- source: t/derived.test:2535
INSERT INTO t2 VALUES
('f','ff'),('t','tt'),('c','cc'),('c','cc'),('r','rr'),('k','kk');
--#
-- source: t/derived.test:2538
CREATE TABLE `empty` (dummy INTEGER);
--#
-- source: t/derived.test:2540
CREATE VIEW vr AS
SELECT t2.c2n AS v_field
FROM t1 RIGHT JOIN t2
     ON t2.c2k = t1.c1k;
--#
-- source: t/derived.test:2545
CREATE VIEW vl AS
SELECT t2.c2n AS v_field
FROM t2 LEFT JOIN t1
     ON t2.c2k = t1.c1k;
--#
-- source: t/derived.test:2554
SELECT alias1.dt_field AS field1
FROM (SELECT t2.c2n AS dt_field
      FROM t1 RIGHT JOIN t2
           ON t2.c2k = t1.c1k
     ) AS alias1
     RIGHT JOIN t2 AS alias2
     ON alias2.c2n = alias1.dt_field;
--#
-- source: t/derived.test:2565
execute s;
--#
-- source: t/derived.test:2566
deallocate prepare s;
--#
-- source: t/derived.test:2569
SELECT alias1.dt_field AS field1
FROM (SELECT t2.c2n AS dt_field
      FROM t2 LEFT JOIN t1
           ON t2.c2k = t1.c1k
     ) AS alias1
     RIGHT JOIN t2 AS alias2
     ON alias2.c2n = alias1.dt_field;
--#
-- source: t/derived.test:2585
SELECT alias1.v_field AS field1
FROM vl AS alias1
     RIGHT JOIN t2 AS alias2
     ON alias2.c2n = alias1.v_field;
--#
-- source: t/derived.test:2590
SELECT alias1.v_field AS field1
FROM vr AS alias1
     RIGHT JOIN t2 AS alias2
     ON alias2.c2n = alias1.v_field;
--#
-- source: t/derived.test:2597
SELECT alias1.dt_field AS field1
FROM (SELECT t2.c2n AS dt_field
      FROM t1 RIGHT JOIN
             (`empty` RIGHT JOIN t2
              ON TRUE)
           ON t2.c2k = t1.c1k
     ) AS alias1
     RIGHT JOIN t2 AS alias2
     ON alias2.c2n = alias1.dt_field;
--#
-- source: t/derived.test:2607
SELECT alias1.dt_field AS field1
FROM (SELECT t2.c2n AS dt_field
      FROM t1 RIGHT JOIN
             (t2 LEFT JOIN `empty`
              ON TRUE)
           ON t2.c2k = t1.c1k
     ) AS alias1
     RIGHT JOIN t2 AS alias2
     ON alias2.c2n = alias1.dt_field;
--#
-- source: t/derived.test:2617
DROP VIEW vl, vr;
--#
-- source: t/derived.test:2618
DROP TABLE t1, t2, `empty`;
--#
-- source: t/derived.test:2622
CREATE TABLE t1 (id INTEGER PRIMARY KEY, d INTEGER);
--#
-- source: t/derived.test:2627
DELETE FROM t1
WHERE id IN (SELECT * FROM (SELECT id FROM t1) AS dt);
--#
-- source: t/derived.test:2636
UPDATE t1 SET d= NULL
WHERE id IN (SELECT * FROM (SELECT id FROM t1) AS dt);
--#
-- source: t/derived.test:2643
INSERT INTO t1 SELECT id+10, d FROM t1;
--#
-- source: t/derived.test:2649
INSERT INTO t1 SELECT id+20, d FROM (SELECT * FROM t1) AS dt;
--#
-- source: t/derived.test:2658
CREATE TABLE t1 (
  t1_rowid bigint unsigned NOT NULL,
  t1_co varchar(1) NOT NULL,
  t1_inv_date char(3) NOT NULL,
  UNIQUE KEY rowid (t1_rowid),
  KEY invdate (t1_co, t1_inv_date)
) charset latin1;
--#
-- source: t/derived.test:2666
INSERT INTO t1 VALUES (505975,'D','s:1'),(505981,'D','s:1'),(505869,'D','s:3');
--#
-- source: t/derived.test:2668
CREATE TABLE t2 (
  t2_rowid bigint unsigned NOT NULL,
  t2_end_date char(3) NOT NULL,
  UNIQUE KEY rowid (t2_rowid),
  KEY end_date (t2_end_date)
) charset latin1;
--#
-- source: t/derived.test:2675
INSERT INTO t2 VALUES (9,'_:L'), (10,'_<2'), (11,'_<N');
--#
-- source: t/derived.test:2678
t1_inv_date
FROM t1 LEFT JOIN
     (SELECT curr.t2_end_date As end_date,
             (SELECT prev.t2_end_date
              FROM t2 AS prev
              WHERE prev.t2_end_date < curr.t2_end_date
              ORDER BY prev.t2_end_date DESC LIMIT 1) AS prev_end_date
      FROM t2 AS curr
      WHERE curr.t2_end_date >= 's:1'
     ) AS periods
     ON periods.prev_end_date < t1_inv_date AND
        periods.end_date >= t1_inv_date;
--#
-- source: t/derived.test:2702
CREATE TABLE t1 (a INT, KEY(a));
--#
-- source: t/derived.test:2703
INSERT INTO t1 VALUES  (1), (NULL);
--#
-- source: t/derived.test:2705
CREATE TABLE t2 (b INT, KEY(b));
--#
-- source: t/derived.test:2706
INSERT INTO t2 VALUES (7), (NULL), (1), (5), (8), (6), (4), (0), (3), (NULL);
--#
-- source: t/derived.test:2708
CREATE TABLE t3 (c INT);
--#
-- source: t/derived.test:2709
INSERT INTO t3 VALUES (NULL), (1), (5);
--#
-- source: t/derived.test:2712
SELECT * FROM t1 LEFT JOIN (
  SELECT t3.* FROM t2 INNER JOIN t3 ON b = c
) AS sq ON a <= sq.c;
--#
-- source: t/derived.test:2725
CREATE TABLE users (
 id int unsigned AUTO_INCREMENT,
 name varchar(255),
 position int DEFAULT NULL,
 PRIMARY KEY (id));
--#
-- source: t/derived.test:2731
INSERT INTO users (name, position) VALUES
 ('user1','1'), ('user2','2'), ('user3','3'), ('user4','4'), ('user5','5');
--#
-- source: t/derived.test:2735
UPDATE users
SET position = (SELECT COUNT(pos) + 1
                FROM (SELECT DISTINCT position AS pos FROM users) AS t2
                WHERE t2.pos < users.position)
WHERE id = 3;
--#
-- source: t/derived.test:2743
UPDATE users
SET position = (SELECT COUNT(pos) + 1
                FROM (SELECT position AS pos FROM users) AS t2
                WHERE t2.pos < users.position)
WHERE id = 3;
--#
-- source: t/derived.test:2750
UPDATE users, (SELECT 1) AS dummy
SET position = (SELECT COUNT(pos) + 1
                FROM (SELECT DISTINCT position AS pos FROM users) AS t2
                WHERE t2.pos < users.position)
WHERE id = 3;
--#
-- source: t/derived.test:2757
UPDATE users, (SELECT 1) AS dummy
SET position = (SELECT COUNT(pos) + 1
                FROM (SELECT position AS pos FROM users) AS t2
                WHERE t2.pos < users.position)
WHERE id = 3;
--#
-- source: t/derived.test:2764
UPDATE users
SET position = (SELECT COUNT(t2.position) + 1
                FROM users AS t2
                WHERE t2.position < users.position)
WHERE id = 3;
--#
-- source: t/derived.test:2771
UPDATE users, (SELECT 1) AS dummy
SET position = (SELECT COUNT(t2.position) + 1
                FROM users AS t2
                WHERE t2.position < users.position)
WHERE id = 3;
--#
-- source: t/derived.test:2777
DROP TABLE users;
--#
-- source: t/derived.test:2782
CREATE TABLE t(a INTEGER) engine=innodb;
--#
-- source: t/derived.test:2783
INSERT INTO t VALUES(1);
--#
-- source: t/derived.test:2786
SELECT (SELECT 1 FROM (SELECT 1 FROM t WHERE SUM(1)) AS t);
--#
-- source: t/derived.test:2787
SELECT (SELECT 1 FROM (SELECT 1 FROM t WHERE SUM(0)) AS t);
--#
-- source: t/derived.test:2793
CREATE TABLE t1 (id INTEGER, d1 INTEGER);
--#
-- source: t/derived.test:2794
CREATE TABLE t2 (id INTEGER, d2 INTEGER);
--#
-- source: t/derived.test:2795
DELETE t1, t2
FROM t1 LEFT JOIN t2 ON t1.id = t2.id
WHERE t1.id IN (SELECT * FROM (SELECT id FROM t1) AS t1sub);
--#
-- source: t/derived.test:2802
CREATE TABLE t1
(integer1 INTEGER NULL,
 integer2 INTEGER NULL,
 varchar1 VARCHAR(255) NULL);
--#
-- source: t/derived.test:2807
CREATE TABLE t2
(integer1 INTEGER NULL,
 integer2 INTEGER NULL,
 varchar1 VARCHAR(255) NULL,
 varchar2 VARCHAR(255) NULL);
--#
-- source: t/derived.test:2813
INSERT INTO t1 VALUES
 (11,12,'test1'), (21,22,'test2'), (31,32,'test3');
--#
-- source: t/derived.test:2815
INSERT INTO t2 VALUES
 (11,12,'test1','test12'), (21,22,'test2','test22'), (31,32,'test3','test32');
--#
-- source: t/derived.test:2818
SELECT g_t3.g_f1, g_t3.g_f2, g_t3.g_f3
FROM (SELECT g_t0.integer1 AS g_f1,
             g_t0.integer2 AS g_f2,
             g_t0.varchar1 AS g_f3
      FROM t1 g_t0
     ) g_t3
GROUP BY g_t3.g_f1, g_t3.g_f2, g_t3.g_f3
HAVING g_t3.g_f3 = (select varchar1
                    from t2
                    where integer1 = g_t3.g_f1
                    );
--#
-- source: t/derived.test:2835
CREATE TABLE K (col_int int(11), col_varchar varchar(255)) charset latin1;
--#
-- source: t/derived.test:2836
INSERT INTO K VALUES (NULL,'m'), (NULL,'z');
--#
-- source: t/derived.test:2838
CREATE TABLE H (col_varchar varchar(255)) charset latin1;
--#
-- source: t/derived.test:2839
INSERT INTO H VALUES ('m'), ('z');
--#
-- source: t/derived.test:2846
SELECT t1.col_int
FROM (SELECT * FROM K) t1 JOIN (SELECT * FROM H) t2 USING(col_varchar)
WHERE t1.col_int IS NULL
ORDER BY t1.col_int;
--#
-- source: t/derived.test:2851
SHOW STATUS LIKE 'Created_tmp%';
--#
-- source: t/derived.test:2855
DROP TABLE K, H;
--#
-- source: t/derived.test:2862
CREATE TABLE t1 (c11 int);
--#
-- source: t/derived.test:2867
SELECT *
FROM (SELECT (1) alias1,
             (SELECT alias1) alias2
      FROM t1) X ;
--#
-- source: t/derived.test:2875
EXECUTE xx;
--#
-- source: t/derived.test:2881
SELECT alias2
FROM (SELECT (1) alias1,
             (SELECT alias1) alias2
      FROM t1) X ;
--#
-- source: t/derived.test:2889
EXECUTE yy;
--#
-- source: t/derived.test:2901
CREATE TABLE t1 (
  col_varchar_key varchar(1) ,
  pk int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=MyISAM;
--#
-- source: t/derived.test:2908
CREATE TABLE t2 (
  col_int int(11) ,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_varchar varchar(1) ,
  col_varchar_key varchar(1) ,
  PRIMARY KEY (pk)
) ENGINE=MyISAM;
--#
-- source: t/derived.test:2915
INSERT INTO t2 VALUES (4,1,'s','r'), (9,19,'p','a');
--#
-- source: t/derived.test:2917
CREATE TABLE t3 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) ,
  col_varchar_key varchar(1) ,
  col_varchar varchar(1) ,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=MyISAM;
--#
-- source: t/derived.test:2925
INSERT INTO t3 VALUES (100,2,'g',NULL);
--#
-- source: t/derived.test:2928
SELECT table1.col_int
FROM t3 AS table1
  LEFT JOIN (
      SELECT subquery1_t1.*
      FROM t1 AS subquery1_t1
        RIGHT JOIN t2 AS subquery1_t2
        ON (subquery1_t2.col_varchar_key = subquery1_t1.col_varchar_key)
    ) AS table3
    ON (table3.col_varchar_key = table1.col_varchar_key)
WHERE table3.col_varchar_key  IN (
  SELECT subquery2_t3.col_varchar
  FROM t3 AS subquery2_t3
  WHERE subquery2_t3.pk < table3.pk
);
--#
-- source: t/derived.test:2954
CREATE TABLE t1 (
  col_int int(11) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
) ENGINE=MyISAM;
--#
-- source: t/derived.test:2964
INSERT INTO t1 VALUES (0,1,'i','n',125);
--#
-- source: t/derived.test:2965
INSERT INTO t1 VALUES (3,20,'b','o',0);
--#
-- source: t/derived.test:2967
CREATE TABLE t2 (
  col_int_key int(11) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=MyISAM;
--#
-- source: t/derived.test:2977
INSERT INTO t2 VALUES (3,'y','p',4,1);
--#
-- source: t/derived.test:2979
CREATE TABLE t3 (
  col_int int(11) DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
) ENGINE=MyISAM;
--#
-- source: t/derived.test:2989
CREATE TABLE t4 (  col_int int(11) DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=MyISAM
;
--#
-- source: t/derived.test:2998
INSERT INTO t4 VALUES (7,'k',9,'z',20);
--#
-- source: t/derived.test:3001
SELECT
  table2.col_int_key AS field3
FROM
  (
    SELECT subquery2_t2.*
    FROM t1 AS subquery2_t1
      INNER JOIN t2 AS subquery2_t2
      ON (subquery2_t2.pk = subquery2_t1.col_int)
  ) AS table1
    RIGHT OUTER JOIN (
      SELECT subquery3_t1.*
      FROM t2 AS subquery3_t1
    ) AS table2
    ON (table1.col_varchar_key = table2.col_varchar_key)
WHERE table1.col_varchar_key IN (
  SELECT subquery4_t1.col_varchar AS subquery4_field1
  FROM t3 AS subquery4_t1);
--#
-- source: t/derived.test:3019
SET optimizer_switch = 'firstmatch=off';
--#
-- source: t/derived.test:3022
SET optimizer_switch = default;
--#
-- source: t/derived.test:3028
CREATE TABLE t1(a INTEGER);
--#
-- source: t/derived.test:3029
CREATE TABLE t2(a INTEGER);
--#
-- source: t/derived.test:3030
UPDATE t1
SET a=5
WHERE a IN (SELECT a FROM t2
            ORDER BY (SELECT a FROM (SELECT SUM(a) FROM t1) AS dt));
--#
-- source: t/derived.test:3041
CREATE TABLE t1 (t1_id INT PRIMARY KEY);
--#
-- source: t/derived.test:3043
CREATE TABLE t2 (t2_id INT, t1_id INT);
--#
-- source: t/derived.test:3045
INSERT INTO t1 VALUES (-1), (1);
--#
-- source: t/derived.test:3046
INSERT INTO t2 SELECT t1_id, t1_id FROM t1;
--#
-- source: t/derived.test:3057
SELECT * FROM t2 AS ot
WHERE
( SELECT t1_id AS it1
  FROM ( SELECT * FROM t1 AS it2
         WHERE t1_id = ( SELECT t1_id
                         FROM ( SELECT * FROM t2 AS it3
                                WHERE t2_id=ot.t2_id
                              ) AS dt1
                       )
       ) AS dt2
) IS NOT NULL;
--#
-- source: t/derived.test:3095
CREATE TABLE tbl1 (
  id BIGINT NOT NULL,
  rec_id INTEGER NOT NULL,
  id_value2 BIGINT DEFAULT NULL,
  PRIMARY KEY (id, rec_id)
) ENGINE=INNODB;
--#
-- source: t/derived.test:3102
CREATE TABLE tbl2 (
  t_id BIGINT NOT NULL,
  s_date DATETIME DEFAULT NULL,
  PRIMARY KEY (t_id)
) ENGINE=INNODB;
--#
-- source: t/derived.test:3109
SELECT t1.rec_id
FROM tbl1 AS t1 INNER JOIN
       (SELECT a.id, a.rec_id,s_date
        FROM tbl2 AS b, tbl1 AS a
        WHERE a.id_value2 = b.t_id AND a.id = 6889877970355107670
        ORDER BY s_date DESC) t2
     ON t1.id = t2.id AND t1.rec_id = t2.rec_id;
--#
-- source: t/derived.test:3118
UPDATE tbl1 AS t1 INNER JOIN
       (SELECT a.id, a.rec_id, b.s_date
        FROM tbl2 AS b, tbl1 AS a
        WHERE a.id_value2 = b.t_id AND a.id = 6889877970355107670
        ORDER BY s_date DESC) t2
       ON t1.id = t2.id AND t1.rec_id = t2.rec_id
SET t1.rec_id = @ROWNUM:= @ROWNUM+1;
--#
-- source: t/derived.test:3126
SET @ROWNUM = 0;
--#
-- source: t/derived.test:3132
DROP TABLE tbl1, tbl2;
--#
-- source: t/derived.test:3136
CREATE TABLE t1 (
  c1 varchar(10) DEFAULT NULL,
  c2 datetime DEFAULT NULL,
  c3 varchar(255) DEFAULT NULL,
  c4 varchar(255) DEFAULT NULL,
  pk int NOT NULL,
  c5 varchar(255) DEFAULT NULL,
  c6 date DEFAULT NULL,
  c7 int DEFAULT NULL,
  c8 date DEFAULT NULL,
  c9 varchar(255) DEFAULT NULL,
  c10 int DEFAULT NULL,
  c11 varchar(10) DEFAULT NULL,
  c12 varchar(10) DEFAULT NULL,
  c13 datetime DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY k5 (c5)
) engine=innodb;
--#
-- source: t/derived.test:3155
INSERT INTO t1 VALUES
('gjnhugwevl','1000-01-01 00:00:00','m','UJVFB',2,'j','1000-01-01',208797696,'1000-01-01','LRNWI',NULL,'look','ISVAL','2001-03-02 00:00:00'),
('nhugwevltb','1000-01-01 00:00:00','m','h',3,'can\'t','2004-06-07',2052784128,'2000-12-19','r',NULL,'ugwevltbgy','something','1000-01-01 00:00:00');
--#
-- source: t/derived.test:3159
CREATE TABLE t2 (
  c1 varchar(255) DEFAULT NULL,
  c2 varchar(10) DEFAULT NULL,
  c3 int DEFAULT NULL,
  c4 datetime DEFAULT NULL,
  c5 varchar(10) DEFAULT NULL,
  c6 varchar(255) DEFAULT NULL,
  c7 varchar(255) DEFAULT NULL,
  c8 varchar(255) DEFAULT NULL,
  c9 varchar(10) DEFAULT NULL,
  c10 datetime DEFAULT NULL,
  pk int NOT NULL,
  c11 date DEFAULT NULL,
  c12 int DEFAULT NULL,
  PRIMARY KEY (pk)
) engine=innodb;
--#
-- source: t/derived.test:3176
INSERT INTO t2 VALUES
('be','njhqcbglns',NULL,'2002-07-20 19:40:02','YHBGN','go','NSPET','j','MKFNT','2007-08-25 14:41:26',1,'2002-04-21',6),
('b','glnspcqnog',2,'1000-01-01 00:00:00','YEJTV','on','z','PPPCH','YRXFT','1000-01-01 00:00:00',4,'2003-07-25',0),
('c','qnogpabsxs',6,'1000-01-01 00:00:00','nogpabsxsr','b','we','og','e','2000-11-01 15:48:07',7,'1000-01-01',3),
('OFZJT','was',6,'2007-01-14 21:01:33','as','was','r','a','but','2009-01-20 17:58:56',9,'2005-02-14',7),
('d','bsxsrumtna',9,'1000-01-01 00:00:00','would','he','o','VESLR','sxsrumtnab','2007-09-25 12:13:37',10,'2005-02-11',772472832);
--#
-- source: t/derived.test:3185
SELECT field1
FROM (SELECT alias1.c5 AS field1,
             alias1.c13 AS field2,
             alias1.c1 AS field4
      FROM t1 AS alias1 RIGHT JOIN t2 AS alias2
           ON alias1.pk = alias2.c12
      ORDER BY field2
     ) as dt;
--#
-- source: t/derived.test:3194
SELECT field1
FROM (SELECT *
      FROM (SELECT alias1.c5 AS field1,
                   alias1.c13 AS field2,
                   alias1.c1 AS field4
            FROM t1 AS alias1 RIGHT JOIN t2 AS alias2
                 ON alias1.pk = alias2.c12
            ORDER BY field2
           ) AS dt_inner
     ) AS dt_outer;
--#
-- source: t/derived.test:3210
CREATE TABLE t1 (
  pk INTEGER NOT NULL,
  c1 INTEGER DEFAULT NULL,
  c2 INTEGER DEFAULT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/derived.test:3217
CREATE TABLE t2 (
  c1 integer DEFAULT NULL
);
--#
-- source: t/derived.test:3221
prepare s from "
SELECT field1
FROM (SELECT alias1.c1 AS field1,
             alias1.c2 AS field2
      FROM t1 AS alias1 RIGHT JOIN t2 AS alias2
           ON alias1.pk = alias2.c1
      ORDER BY field2) as dt";
--#
-- source: t/derived.test:3239
SELECT t1.i
FROM t1
WHERE FALSE AND
      t1.i > (SELECT MAX(a)
              FROM (SELECT 8 AS a UNION SELECT 3) AS tt);
--#
-- source: t/derived.test:3249
CREATE TABLE t(
  w INTEGER NOT NULL,
  h INTEGER NOT NULL,
  u SMALLINT NOT NULL,
  PRIMARY KEY (u)
);
--#
-- source: t/derived.test:3255
INSERT INTO t VALUES(1,2,3),(3,4,5),(6,6,7);
--#
-- source: t/derived.test:3256
PREPARE s FROM "
SELECT dtaa.c AS c
FROM (SELECT 1 AS c
      FROM (SELECT 1 AS c
            FROM t AS ta RIGHT JOIN t AS tb ON ta.u  <= ?
            WHERE 1 OR ?
            GROUP BY ta.u
           ) AS dta
           INNER JOIN t AS tbb
           ON dta.c = tbb.h
     ) AS dtaa
     RIGHT JOIN t AS tbbb
     ON dtaa.c or w";
--#
-- source: t/derived.test:3269
SET @a:='77777';
--#
-- source: t/derived.test:3270
EXECUTE s USING @a,@a;
--#
-- source: t/derived.test:3271
SET @a:='-77777';
--#
-- source: t/derived.test:3273
DEALLOCATE PREPARE s;
--#
-- source: t/derived.test:3280
CREATE TABLE t1 ( a INTEGER ) Engine=InnoDB;
--#
-- source: t/derived.test:3281
INSERT INTO t1 VALUES (123);
--#
-- source: t/derived.test:3282
SELECT * FROM t1 LEFT JOIN ( SELECT 1 FROM t1 ) d1 ON TRUE ORDER BY a;
--#
-- source: t/derived.test:3291
SET sql_mode="";
--#
-- source: t/derived.test:3292
SELECT (
  SELECT 1 FROM (
    SELECT avg(1) FROM t1
    WHERE dayofyear(1) AND max(1)
  ) d1
  GROUP BY a
) FROM t1;
--#
-- source: t/derived.test:3306
CREATE TABLE t1 (a LONGTEXT);
--#
-- source: t/derived.test:3308
CREATE TABLE t2 (b INTEGER);
--#
-- source: t/derived.test:3316
SELECT 1 FROM t2, (
  SELECT a, rand() FROM t1 GROUP BY a
) d1
GROUP BY b;
--#
-- source: t/derived.test:3325
CREATE TABLE t1
 (a INTEGER,
  b INTEGER,
  c INTEGER
 );
--#
-- source: t/derived.test:3331
INSERT INTO t1 VALUES
 (1, 1, 10), (1, 2, 20), (1, 3, 30), (2, 1, 40), (2, 2, 50), (2, 3, 60);
--#
-- source: t/derived.test:3334
CREATE TABLE t2
 (a INTEGER,
  d INTEGER,
  e INTEGER
 );
--#
-- source: t/derived.test:3340
INSERT INTO t2 VALUES
 (1, 6, 60), (2, 6, 60), (3, 6, 60);
--#
-- source: t/derived.test:3343
WITH
cte AS
 (SELECT SUM(c) AS c, SUM(b) AS b, a
  FROM t1
  GROUP BY a)
SELECT t2.a, (SELECT MIN(c) FROM cte AS cte2 WHERE t2.d = cte2.b)
FROM t2 LEFT JOIN cte AS cte1 ON t2.a = cte1.a
        LEFT JOIN t2 AS tx ON tx.e = cte1.c;
--#
-- source: t/derived.test:3359
SELECT *
FROM t1 AS ot1
     LEFT JOIN
     t1 AS ot2 ON ot1.a IN
        (SELECT * FROM (SELECT ot3.a) AS d
        )
     LEFT JOIN t1 AS ot3 ON TRUE;
--#
-- source: t/derived.test:3368
SELECT *
FROM t1 AS ot1
     LEFT JOIN
     t1 AS ot2 ON ot1.a IN
        (SELECT ot3.a
        )
     LEFT JOIN t1 AS ot3 ON TRUE;
--#
-- source: t/derived.test:3380
CREATE TABLE t1 (a INTEGER, b INTEGER);
--#
-- source: t/derived.test:3382
INSERT INTO t1 (a, b) VALUES (777, a);
--#
-- source: t/derived.test:3383
INSERT INTO t1 (a, b) VALUES (888, (SELECT a));
--#
-- source: t/derived.test:3384
INSERT INTO t1 (a, b) VALUES (999, (SELECT a UNION SELECT a));
--#
-- source: t/derived.test:3385
SELECT a, b FROM t1;
--#
-- source: t/derived.test:3393
WITH x(y) AS (SELECT 1 UNION SELECT 1)
SELECT (SELECT y FROM x WHERE y = 1) FROM x;
--#
-- source: t/derived.test:3400
CREATE TABLE t1 (f1 LONGTEXT, f2 INTEGER);
--#
-- source: t/derived.test:3401
INSERT INTO t1 VALUES (NULL, NULL), (1,2);
--#
-- source: t/derived.test:3402
SELECT f1
FROM (SELECT *
      FROM (SELECT t1.*
            FROM t1 LEFT JOIN t1 AS t2
                 ON (t1.f1 = t2.f1)) AS dt1 ORDER BY f1 asc) AS dt2;
--#
-- source: t/derived.test:3410
CREATE TABLE t1
 (a LONGTEXT,
  b BIGINT DEFAULT NULL,
  c DOUBLE DEFAULT NULL,
  d DATETIME DEFAULT NULL)
 ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
--#
-- source: t/derived.test:3417
INSERT INTO t1 VALUES
(NULL,NULL,NULL,NULL),('Cat1',0,0.5,'2013-06-10 11:10:10'),
('Cat2',1,1.5,'2013-06-11 12:11:11'),('Cat1',2,2.5,'2013-06-12 13:12:12'),
('Cat2',3,3.5,'2013-06-13 14:13:13'),('Cat1',4,4.5,'2013-06-14 15:14:14'),
('Cat2',5,5.5,'2013-06-15 16:15:15'),('Cat1',6,6.5,'2013-06-16 17:16:16'),
('Cat2',7,7.5,'2013-06-17 18:17:17'),('Cat1',8,8.5,'2013-06-18 19:18:18');
--#
-- source: t/derived.test:3424
SELECT a, b
FROM (SELECT a, b, count1, count2
      FROM (SELECT dt3.a, dt3.b, dt3.count1, count2
            FROM (SELECT dt1.a, dt1.b, count1
                  FROM (SELECT a, b
                        FROM (SELECT a, b FROM t1) AS dt GROUP BY a, b) AS dt1
                       LEFT JOIN
                       (SELECT a, COUNT(*) AS count1 FROM t1 GROUP BY a) AS dt2
                       ON (dt2.a = dt1.a)) AS dt3
                 LEFT JOIN
                 (SELECT a, COUNT(*) AS count2
                  FROM (SELECT a FROM t1) AS dt5 GROUP BY a) AS dt4
                 ON (dt3.a = dt4.a)) AS dt5
      ORDER BY count1 desc, a, count2 desc, b) AS dt6;
--#
-- source: t/derived.test:3443
CREATE TABLE t (
  a INTEGER GENERATED ALWAYS AS (1) VIRTUAL,
  KEY (a)
) ENGINE = InnoDB;
--#
-- source: t/derived.test:3449
WITH cte1 AS (
  SELECT (SELECT a) AS a
  FROM t AS r
  WHERE a > 0
  GROUP BY r.a, r.a
)
SELECT a, a FROM cte1 WHERE cte1.a <= r.a;
--#
-- source: t/derived.test:3464
CREATE TABLE t
(a VARCHAR(10) CHARACTER SET ascii,
 b VARCHAR(10) CHARACTER SET latin1,
 c VARCHAR(10) CHARACTER SET latin2,
 d VARCHAR(10) CHARACTER SET utf16
);
--#
-- source: t/derived.test:3471
SELECT _utf8mb4 'a' AS a UNION SELECT a FROM t;
--#
-- source: t/derived.test:3472
SELECT * FROM (SELECT _utf8mb4 'a' AS a) AS dt UNION SELECT a FROM t;
--#
-- source: t/derived.test:3479
SELECT _utf8mb4 'a' AS a UNION SELECT b FROM t;
--#
-- source: t/derived.test:3480
SELECT * FROM (SELECT _utf8mb4 'a' AS a) AS dt UNION SELECT b FROM t;
--#
-- source: t/derived.test:3485
SELECT _utf8mb4 'a' AS a UNION SELECT c FROM t;
--#
-- source: t/derived.test:3486
SELECT * FROM (SELECT _utf8mb4 'a' AS a) AS dt UNION SELECT c FROM t;
--#
-- source: t/derived.test:3493
SELECT _utf8mb4 'a' AS a UNION SELECT d FROM t;
--#
-- source: t/derived.test:3494
SELECT * FROM (SELECT _utf8mb4 'a' AS a) AS dt UNION SELECT d FROM t;
--#
-- source: t/derived.test:3496
SELECT _latin1 'a' AS a UNION SELECT a FROM t;
--#
-- source: t/derived.test:3497
SELECT * FROM (SELECT _latin1 'a' AS a) AS dt UNION SELECT a FROM t;
--#
-- source: t/derived.test:3504
SELECT _latin1 'a' AS a UNION SELECT c FROM t;
--#
-- source: t/derived.test:3505
SELECT * FROM (SELECT _latin1 'a' AS a) AS dt UNION SELECT c FROM t;
--#
-- source: t/derived.test:3519
CREATE TABLE t(id INT PRIMARY KEY, d DATE, t TIME, dt DATETIME);
--#
-- source: t/derived.test:3520
INSERT INTO t(id, d, t, dt) VALUES
 (1, '2025-01-01', '00:00:00', '2025-01-01 00:00:00'),
 (2, '2025-01-02', '01:02:03', '2025-01-02 01:02:03');
--#
-- source: t/derived.test:3564
SET optimizer_switch="derived_merge=off";
--#
-- source: t/derived.test:3570
SET optimizer_switch=default;
--#
-- source: t/derived.test:3587
SET max_heap_table_size = 16384;
--#
-- source: t/derived.test:3588
SET tmp_table_size = 1024;
--#
-- source: t/derived.test:3589
SET internal_tmp_mem_storage_engine = MEMORY;
--#
-- source: t/derived.test:3591
CREATE TABLE t1 (a INTEGER, b INTEGER, c INTEGER, f json);
--#
-- source: t/derived.test:3592
CREATE TABLE t2 (a INTEGER, d INTEGER, e INTEGER);
--#
-- source: t/derived.test:3594
INSERT INTO t1 VALUES
 (1, 1, 10, '{"name":"John Smith","sku":"20223","price":23.95,"shipTo":{"name":"Jane Smith","address":"123 Maple Street","city":"Pretendville","state":"NY","zip":"12345"},"billTo":{"name":"John Smith","address":"123 Maple Street","city":"Pretendville","state":"NY","zip":"12345"}}'),
 (1, 2, 20, '{"name":"John Smith","sku":"20223","price":23.95,"shipTo":{"name":"Jane Smith","address":"123 Maple Street","city":"Pretendville","state":"NY","zip":"12345"},"billTo":{"name":"John Smith","address":"123 Maple Street","city":"Pretendville","state":"NY","zip":"12345"}}'),
 (1, 3, 30, '{"name":"John Smith","sku":"20223","price":23.95,"shipTo":{"name":"Jane Smith","address":"123 Maple Street","city":"Pretendville","state":"NY","zip":"12345"},"billTo":{"name":"John Smith","address":"123 Maple Street","city":"Pretendville","state":"NY","zip":"12345"}}'),
 (2, 1, 40, '{"name":"Alice Brown","sku":"54321","price":199.95,"shipTo":{"name":"Bob Brown","address":"456 Oak Lane","city":"Pretendville","state":"HI","zip":"98999"},"billTo":{"name":"Alice Brown","address":"456 Oak Lane","city":"Pretendville","state":"HI","zip":"98999"}}'),
 (2, 2, 50, '{"name":"Alice Brown","sku":"54321","price":199.95,"shipTo":{"name":"Bob Brown","address":"456 Oak Lane","city":"Pretendville","state":"HI","zip":"98999"},"billTo":{"name":"Alice Brown","address":"456 Oak Lane","city":"Pretendville","state":"HI","zip":"98999"}}'),
 (2, 3, 60, '{"name":"Alice Brown","sku":"54321","price":199.95,"shipTo":{"name":"Bob Brown","address":"456 Oak Lane","city":"Pretendville","state":"HI","zip":"98999"},"billTo":{"name":"Alice Brown","address":"456 Oak Lane","city":"Pretendville","state":"HI","zip":"98999"}}');
--#
-- source: t/derived.test:3610
WITH cte AS
 (SELECT SUM(c) AS c, SUM(b) AS b, a, f
  FROM t1
  GROUP BY a, f)
SELECT t2.a, (SELECT MIN(c) FROM cte AS cte2 WHERE t2.d = cte2.b)
FROM t2 LEFT JOIN cte AS cte1 ON t2.a = cte1.a
        LEFT JOIN t2 AS tx ON tx.e = cte1.c;
--#
-- source: t/derived.test:3621
SET max_heap_table_size = DEFAULT;
--#
-- source: t/derived.test:3622
SET tmp_table_size = DEFAULT;
--#
-- source: t/derived.test:3623
SET internal_tmp_mem_storage_engine = DEFAULT;
--#
-- source: t/derived_ci.test:7
select QN.a from (select 1 as a) as qn;
--#
-- source: t/derived_ci.test:8
select QN.a from (select 1 as a) as QN;
--#
-- source: t/derived_ci.test:9
select qn.a from (select 1 as a) as QN;
--#
-- source: t/derived_ci.test:11
select 3 from (select 1) as qn, (select 2) as QN;
--#
-- source: t/derived_ci.test:13
with qn as (select 1) select * from QN;
--#
-- source: t/derived_ci.test:14
with QN as (select 1) select * from QN;
--#
-- source: t/derived_ci.test:15
with QN as (select 1) select * from qn;
--#
-- source: t/derived_ci.test:16
with qn as (select 1 as a) select QN.a from qn;
--#
-- source: t/derived_ci.test:18
with qn as (select 1), QN as (select 2) select 3;
--#
-- source: t/derived_ci.test:20
with qn as (select 1 as a), QN as (select 2 as a) select QN.a from QN;
--#
-- source: t/derived_condition_pushdown_hypergraph.test:2
SET explain_format = TREE;
--#
-- source: t/derived_condition_pushdown_hypergraph.test:4
SET explain_format = DEFAULT;
--#
-- source: t/derived_correlated.test:3
set optimizer_trace_max_mem_size=10000000,@@session.optimizer_trace="enabled=on";
--#
-- source: t/derived_correlated.test:5
select json_extract(trace,"$.steps[*].join_optimization.steps[*].refine_plan") from information_schema.optimizer_trace;
--#
-- source: t/derived_correlated.test:9
create table t1(a int, b int);
--#
-- source: t/derived_correlated.test:10
insert into t1 (a) values(1),(2);
--#
-- source: t/derived_correlated.test:12
analyze table t1,t2;
--#
-- source: t/derived_correlated.test:14
set optimizer_switch='derived_merge=on';
--#
-- source: t/derived_correlated.test:24
select * from t1 where
 (select count(*) from (select * from (select * from t1 t2
    where 2=(select 2 from (select t1.a) dt1))dt3)dt4);
--#
-- source: t/derived_correlated.test:34
select * from t1 where
 (select count(*) from (select * from (select * from t1 t2
    where 2=(select 2 from (select 42) dt1))dt3)dt4);
--#
-- source: t/derived_correlated.test:46
select
(select dt.a from
  (select t1.a as a, t2.a as b from t2) dt where dt.b=t1.a)
as subq
from t1;
--#
-- source: t/derived_correlated.test:59
select
(select dt.b from
  (select t2.a as b from t2 where t1.a=t2.a) dt)
as subq
from t1;
--#
-- source: t/derived_correlated.test:77
select
(select dt.b from
  (select sum(t2.a) as b from t2 group by t1.a) dt)
as subq
from t1;
--#
-- source: t/derived_correlated.test:95
select
(select dt.b from
  (select sum(t2.a) as b from t2 having t1.a=sum(t2.a)-1) dt)
as subq
from t1;
--#
-- source: t/derived_correlated.test:106
select
(select dt.b from
  (select sum(t2.a) as b from t2 having t1.a=sum(t2.a)-2) dt)
as subq
from t1;
--#
-- source: t/derived_correlated.test:119
select
(select dt.b from
  (select t2.a as b from t2 order by if(t1.a=1,t2.a,-t2.a) limit 1) dt)
as subq
from t1;
--#
-- source: t/derived_correlated.test:132
select
(select dt.b from
  (select t2.a, sum(t1.a*10+t2.a) over (order by if(t1.a=1,t2.a,-t2.a)) as b
   from t2) dt where dt.a=1)
as subq
from t1;
--#
-- source: t/derived_correlated.test:146
select
(with dt as (select t1.a as a, t2.a as b from t2)
 select dt2.a from dt dt1, dt dt2 where dt1.b=t1.a and dt2.b=dt1.b)
as subq
from t1;
--#
-- source: t/derived_correlated.test:167
select
  (with recursive dt as
    (select t1.a as a union select a+1 from dt where a<10)
   select dt1.a from dt dt1 where dt1.a=t1.a
  ) as subq
from t1;
--#
-- source: t/derived_correlated.test:174
select
  (with recursive dt as
    (select t1.a as a union select a+1 from dt where a<10)
   select concat(count(*), ' - ', avg(dt.a)) from dt
  ) as subq
from t1;
--#
-- source: t/derived_correlated.test:182
select
  (with recursive dt as
    (select t1.a as a union all select a+1 from dt where a<10)
   select concat(count(*), ' - ', avg(dt.a)) from dt
  ) as subq
from t1;
--#
-- source: t/derived_correlated.test:213
select (with dt as (select t1.a as a from t2 limit 1) select * from dt dt1 where dt1.a=(select * from dt as dt2)) as subq from t1;
--#
-- source: t/derived_correlated.test:224
select (with dt as (select t2.a as a from t2 having t1.a=t2.a limit 1) select * from dt dt1 where dt1.a=(select * from dt as dt2)) as subq from t1;
--#
-- source: t/derived_correlated.test:231
select (select * from (select t1.a) cte) from t1;
--#
-- source: t/derived_correlated.test:236
select (with cte as (select t1.a) select * from cte) from t1;
--#
-- source: t/derived_correlated.test:242
with cte as (select t1.a) select (select * from cte) from t1;
--#
-- source: t/derived_correlated.test:247
select * from t1
where a not in (select dt.f+1 from (select t2.a as f from t2) dt);
--#
-- source: t/derived_correlated.test:259
select * from t1
where a not in (select dt.f+1 from (select 0*t1.a+t2.a as f from t2) dt);
--#
-- source: t/derived_correlated.test:269
create table t11 (a int);
--#
-- source: t/derived_correlated.test:270
insert into t11
 with recursive cte as (select 1 as a union all select a+1 from cte where a<124)
 select * from cte;
--#
-- source: t/derived_correlated.test:273
alter table t11 add index(a);
--#
-- source: t/derived_correlated.test:274
create table t12 like t11;
--#
-- source: t/derived_correlated.test:275
analyze table t11,t12;
--#
-- source: t/derived_correlated.test:277
explain select
  
 * from t11 where a in (select   *
                       from (select t12.a from t12) dt);
--#
-- source: t/derived_correlated.test:282
explain select
  
 * from t11 where a in (select   *
                       from (select t12.a+0*t11.a from t12) dt);
--#
-- source: t/derived_correlated.test:286
DROP TABLE t11,t12;
--#
-- source: t/derived_correlated.test:333
show create view v1;
--#
-- source: t/derived_correlated.test:347
create view v1 as select a, b from t1;
--#
-- source: t/derived_correlated.test:371
select (select dt.a from   (select 1 as a, t2.a as b from t2 having
t1.a) dt where dt.b=t1.a) as subq from t1;
--#
-- source: t/derived_correlated.test:374
select (select dt.a from   (select 1 as a, 3 as b from t2 having t1.a)
dt where dt.b=t1.a) as subq from t1;
--#
-- source: t/derived_correlated.test:384
select (select f from (select max(t1.a) as f) as dt) as g from t1;
--#
-- source: t/derived_correlated.test:407
select (select * from (select * from (select t1.a from t2) as dt limit 1) dt2) from t1;
--#
-- source: t/derived_correlated.test:426
select a from t1 where a in (select a from (select t1.a) dt);
--#
-- source: t/derived_correlated.test:433
create table t3 as with recursive cte as (select 1 as a union select a+1 from cte where a<20) select * from cte;
--#
-- source: t/derived_correlated.test:444
select min(a),max(a) from t3 where a in (select   a from (select t3.a from t1) dt);
--#
-- source: t/derived_correlated.test:522
select a from t1 where a in (with cte as (select t1.a)
                             select   a from cte);
--#
-- source: t/derived_correlated.test:539
show status like "handler_write";
--#
-- source: t/derived_correlated.test:629
select trace from information_schema.optimizer_trace;
--#
-- source: t/derived_correlated.test:633
create table t3(a int) engine=innodb;
--#
-- source: t/derived_correlated.test:634
insert into t3 values(3);
--#
-- source: t/derived_correlated.test:659
SET explain_json_format_version = 1;
--#
-- source: t/derived_correlated.test:682
SET explain_json_format_version = DEFAULT;
--#
-- source: t/derived_correlated.test:686
set @old_opt_switch=@@optimizer_switch;
--#
-- source: t/derived_correlated.test:687
set @@optimizer_switch="batched_key_access=on,mrr_cost_based=off";
--#
-- source: t/derived_correlated.test:688
CREATE TABLE t11 (t11a int, t11b int);
--#
-- source: t/derived_correlated.test:689
INSERT INTO t11 VALUES (99, NULL),(99, 3),(99,0);
--#
-- source: t/derived_correlated.test:690
CREATE TABLE t12 (t12a int, t12b int, KEY idx (t12b));
--#
-- source: t/derived_correlated.test:691
INSERT INTO t12 VALUES (100,0),(150,200),(999, 0),(999, NULL);
--#
-- source: t/derived_correlated.test:692
ANALYZE TABLE t11,t12;
--#
-- source: t/derived_correlated.test:704
set @@optimizer_switch=@old_opt_switch;
--#
-- source: t/derived_correlated.test:711
create table t3 (a int, b int);
--#
-- source: t/derived_correlated.test:712
insert into t3 values(1, 10), (1, 11), (2, 10), (2, 11);
--#
-- source: t/derived_correlated.test:724
set optimizer_switch='derived_merge=off';
--#
-- source: t/derived_correlated.test:730
create table lateral(a int);
--#
-- source: t/derived_correlated.test:741
SELECT 1 FROM
  (SELECT 1 FROM (SELECT (SELECT y FROM t) FROM t) AS a) AS b;
--#
-- source: t/derived_correlated.test:749
CREATE TABLE bb (
pk INTEGER AUTO_INCREMENT,
col_int INTEGER ,
col_int_key INTEGER ,
col_time_key TIME ,
col_time TIME ,
col_datetime_key DATETIME ,
col_datetime DATETIME ,
col_varchar_key VARCHAR(20) ,
col_varchar VARCHAR(20) ,
PRIMARY KEY (pk DESC),
KEY (col_time_key),
KEY (col_time_key DESC)
);
--#
-- source: t/derived_correlated.test:766
SELECT
grandparent1.col_varchar_key AS g1 FROM bb AS grandparent1
LEFT JOIN bb AS grandparent2 USING ( col_time )
WHERE grandparent1.col_int_key IN
(
  WITH qn AS (
               SELECT  parent1.col_int AS p1
               FROM bb AS parent1 LEFT JOIN bb AS parent2 USING ( col_varchar )
               WHERE parent1.col_varchar_key IN
               (
                 WITH qn1 AS (
                               SELECT DISTINCT child1.col_varchar_key AS C1
                               FROM bb AS child1 LEFT JOIN bb AS child2
                               ON child1.col_varchar_key <= child2.col_varchar
                               WHERE child1.col_time > grandparent1.col_datetime
                             )
                 SELECT  * FROM qn1
               )
               AND parent1.col_time_key BETWEEN '2008-03-18' AND
               '2004-11-14'
             )
  SELECT   * FROM qn
)
GROUP BY grandparent1.col_int;
--#
-- source: t/derived_correlated.test:798
DROP TABLE bb;
--#
-- source: t/derived_correlated.test:805
CREATE TABLE t1 (
  f1 integer
);
--#
-- source: t/derived_correlated.test:809
INSERT INTO t1 VALUES (0),(1);
--#
-- source: t/derived_correlated.test:811
CREATE TABLE t2 (
  f2 integer
);
--#
-- source: t/derived_correlated.test:823
CREATE TABLE t1 ( f1 INTEGER );
--#
-- source: t/derived_correlated.test:824
CREATE TABLE t2 ( f2 LONGBLOB );
--#
-- source: t/derived_correlated.test:827
INSERT INTO t2 VALUES ('abc'),('def');
--#
-- source: t/derived_correlated.test:839
CREATE TABLE t1 (
 pk INTEGER,
 col_int INT not null,
 col_int_key INT not null,
 col_time_gckey TIME,
 col_varchar VARCHAR(20) not null,
 col_varchar_key VARCHAR(15)  not null
);
--#
-- source: t/derived_correlated.test:848
CREATE TABLE t2 (
 pk INTEGER,
 col_int INT not null,
 col_varchar VARCHAR(20) not null,
 col_varchar_key VARCHAR(15) not null
);
--#
-- source: t/derived_correlated.test:855
SET OPTIMIZER_SWITCH='derived_merge=off';
--#
-- source: t/derived_correlated.test:888
SET OPTIMIZER_SWITCH=DEFAULT;
--#
-- source: t/derived_correlated.test:895
CREATE TABLE t1 (
pk INTEGER, col_int_key INTEGER NOT NULL,
col_date_key DATE NOT NULL, col_datetime DATETIME NOT NULL
);
--#
-- source: t/derived_correlated.test:900
INSERT INTO t1 VALUES (0, 0, '2006-07-18', '2001-09-06 02:13:59.021506');
--#
-- source: t/derived_correlated.test:904
SELECT    outr.pk AS x
FROM ( SELECT * FROM  t1  ) AS  outr
WHERE outr.col_int_key  IN
( SELECT   2
  FROM (SELECT 1 AS x FROM t1 AS  innr WHERE outr.col_date_key ) AS
  qn )
ORDER BY outr.col_datetime;
--#
-- source: t/derived_correlated.test:932
CREATE TABLE t1(pk INT PRIMARY KEY, a INT);
--#
-- source: t/derived_correlated.test:934
EXPLAIN SELECT pk FROM t1 GROUP BY a;
--#
-- source: t/derived_correlated.test:936
EXPLAIN SELECT (SELECT pk FROM (SELECT t1.pk) dt) FROM t1 GROUP BY a;
--#
-- source: t/derived_correlated.test:944
CREATE TABLE t0007 (
  c0008 date NOT NULL,
  c0009 char(234) NOT NULL
);
--#
-- source: t/derived_correlated.test:949
CREATE TABLE t0008 (
  c0005 tinytext NOT NULL
);
--#
-- source: t/derived_correlated.test:953
CREATE TABLE t0009 (
  c0000 time NOT NULL
);
--#
-- source: t/derived_correlated.test:957
SET SQL_MODE=0;
--#
-- source: t/derived_correlated.test:959
SELECT (SELECT t0007.c0009         FROM (SELECT t0007.c0008 AS c0003
     FROM t0009                   ) AS t0005                 ) FROM t0007
GROUP BY -23;
--#
-- source: t/derived_correlated.test:963
SELECT (SELECT c0009
        FROM (SELECT 1 AS c0003
              FROM t0009 INNER JOIN t0008
                   ON t0008.c0005
              WHERE t0007.c0008
             ) AS t0005
        GROUP BY c0008
       ),
       COUNT(c0009)
FROM t0007
GROUP BY 1, 1;
--#
-- source: t/derived_correlated.test:975
DROP TABLE t0007, t0008, t0009;
--#
-- source: t/derived_correlated.test:988
CREATE TABLE t1 (id INTEGER);
--#
-- source: t/derived_correlated.test:989
CREATE TABLE t2 (id INTEGER);
--#
-- source: t/derived_correlated.test:990
INSERT INTO t1 VALUES (10), (20), (30);
--#
-- source: t/derived_correlated.test:991
INSERT INTO t2 VALUES (20), (20);
--#
-- source: t/derived_correlated.test:1002
CREATE TABLE t1 ( f1 INTEGER NOT NULL, f2 INTEGER NOT NULL );
--#
-- source: t/derived_correlated.test:1003
CREATE TABLE t2 ( f1 INTEGER NOT NULL, f2 INTEGER NOT NULL );
--#
-- source: t/derived_correlated.test:1004
CREATE ALGORITHM=TEMPTABLE VIEW v1 AS SELECT * FROM t1;
--#
-- source: t/derived_correlated.test:1005
CREATE ALGORITHM=TEMPTABLE VIEW v2 AS SELECT ( SELECT f2 FROM v1 WHERE v1.f1 = t2.f1 ) AS f3 FROM t2;
--#
-- source: t/derived_correlated.test:1016
EXPLAIN FORMAT=TREE SELECT * FROM v2 WHERE f3 = 3;
--#
-- source: t/derived_correlated.test:1025
CREATE TABLE t1(
a INT,
b INT NOT NULL,
c INT NOT NULL,
d INT,
UNIQUE KEY (c,b)
);
--#
-- source: t/derived_correlated.test:1032
INSERT INTO t1 VALUES (1,1,1,50), (1,2,3,40), (2,1,3,4);
--#
-- source: t/derived_correlated.test:1033
CREATE TABLE t2(
a INT,
b INT,
UNIQUE KEY(a,b)
);
--#
-- source: t/derived_correlated.test:1038
INSERT INTO t2 VALUES (NULL, NULL), (NULL, NULL), (NULL, 1), (1, NULL), (1, 1), (1,2);
--#
-- source: t/derived_correlated.test:1053
CREATE TABLE t1 (c1 VARCHAR(1));
--#
-- source: t/derived_correlated.test:1072
CREATE TABLE t1 ( id INTEGER );
--#
-- source: t/derived_correlated.test:1075
CREATE TABLE t2 ( table_id integer );
--#
-- source: t/derived_correlated.test:1076
INSERT INTO t2 VALUES (363);
--#
-- source: t/derived_correlated.test:1078
CREATE TABLE t3 ( id integer );
--#
-- source: t/derived_correlated.test:1079
INSERT INTO t3 VALUES (362);
--#
-- source: t/derived_correlated.test:1080
INSERT INTO t3 VALUES (363);
--#
-- source: t/derived_correlated.test:1100
set optimizer_switch=DEFAULT;
--#
-- source: t/derived_correlated.test:1108
CREATE TABLE t1 ( a INTEGER );
--#
-- source: t/derived_correlated.test:1128
CREATE TABLE t1(id int NOT NULL);
--#
-- source: t/derived_correlated.test:1129
INSERT into t1 VALUES (364), (365);
--#
-- source: t/derived_correlated.test:1131
CREATE TABLE t2 (id int NOT NULL);
--#
-- source: t/derived_correlated.test:1132
INSERT into t2 VALUES (365);
--#
-- source: t/derived_correlated.test:1152
CREATE TABLE t(x INT, b BLOB);
--#
-- source: t/derived_correlated.test:1153
INSERT INTO t VALUES (0, 'zero'), (1, 'one'), (2, 'two');
--#
-- source: t/derived_correlated.test:1184
SELECT (SELECT ti1.a
        FROM t1 AS ti1,
             (SELECT to1.a AS c00,
                     to1.a AS c11
              FROM t1) AS subq_0
        ORDER BY ti1.a DESC
        LIMIT 1) AS c1
FROM t1 AS to1
GROUP BY c1;
--#
-- source: t/derived_correlated.test:1194
SELECT (SELECT to1.a
        FROM t1 AS ti1,
             (SELECT to1.a AS c00,
                     to1.a AS c11
              FROM t1) AS subq_0
        ORDER BY to1.a
        LIMIT 1) AS c1
FROM t1 AS to1
GROUP BY c1;
--#
-- source: t/derived_correlated.test:1204
SELECT to1.a AS c2,
       to1.a AS c3,
       (to1.a, to1.a) IN (
           SELECT to1.a AS c1,
                  to1.a AS c2
           FROM t1 AS ti1,
                (SELECT to1.a AS c00,
                        to1.a AS c11
                 FROM t1) AS subq_0) AS c1
FROM t1 AS to1;
--#
-- source: t/derived_correlated.test:1222
CREATE TABLE t2
(integer1 INTEGER NULL,
 integer2 INTEGER NULL,
 varchar1 VARCHAR(255) NULL);
--#
-- source: t/derived_correlated.test:1232
SELECT g_t3.g_f1, g_t3.g_f2, g_t3.g_f3
FROM (SELECT g_t0.integer1 AS g_f1,
             g_t0.integer2 AS g_f2,
             g_t0.varchar1 AS g_f3
      FROM t1 g_t0
     ) g_t3
GROUP BY g_t3.g_f1, g_t3.g_f2, g_t3.g_f3
HAVING (g_t3.g_f3, 3) = (SELECT g_t3.g_f1 AS c1,
                                g_t3.g_f1 AS c2
                          FROM t2
                          ORDER BY c2 LIMIT 1
                          );
--#
-- source: t/derived_correlated.test:1253
INSERT INTO t(x) VALUES (1), (2), (3);
--#
-- source: t/derived_correlated_hypergraph.test:9
CREATE TABLE t1(x INT);
--#
-- source: t/derived_correlated_hypergraph.test:10
CREATE TABLE t2(pk INT PRIMARY KEY);
--#
-- source: t/derived_correlated_hypergraph.test:12
INSERT INTO t2 VALUES (1), (2), (3), (4), (5), (6), (7), (8), (9), (10);
--#
-- source: t/derived_limit.test:13
INSERT INTO t1 VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10);
--#
-- source: t/derived_limit.test:19
WITH cte AS (SELECT * FROM t1 LIMIT 5) SELECT * FROM cte;
--#
-- source: t/derived_limit.test:28
WITH cte AS (SELECT a+20 FROM t1 UNION SELECT a+40 FROM t1 LIMIT 5)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:37
WITH cte AS (SELECT a+20 FROM t1 UNION ALL SELECT a+40 FROM t1 LIMIT 5)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:46
WITH cte AS (SELECT a+20 FROM t1 UNION SELECT a+40 FROM t1 LIMIT 15)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:56
WITH cte AS (SELECT a+20 FROM t1 UNION DISTINCT SELECT a+40 FROM t1 LIMIT 15)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:64
WITH cte AS (SELECT a+20 FROM t1 UNION ALL SELECT a+40 FROM t1 LIMIT 15)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:74
WITH cte AS (SELECT a FROM t1 UNION ALL SELECT a+2 FROM t1 LIMIT 15)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:82
WITH cte AS (SELECT a FROM t1 UNION SELECT a+2 FROM t1 LIMIT 15)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:92
WITH cte AS (SELECT * FROM t1 LIMIT 5 OFFSET 1) SELECT * FROM cte;
--#
-- source: t/derived_limit.test:99
WITH cte AS (SELECT a FROM t1 UNION ALL SELECT a+2 FROM t1 LIMIT 15 OFFSET 1)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:107
WITH cte AS (SELECT a FROM t1 UNION SELECT a+2 FROM t1 LIMIT 15 OFFSET 1)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:117
WITH cte AS (SELECT a FROM t1 UNION ALL SELECT a+2 FROM t1 LIMIT 15 OFFSET 1)
SELECT * FROM cte LIMIT 4 OFFSET 7;
--#
-- source: t/derived_limit.test:125
WITH cte AS (SELECT a FROM t1 UNION SELECT a+2 FROM t1 LIMIT 15 OFFSET 1)
SELECT * FROM cte LIMIT 2 OFFSET 7;
--#
-- source: t/derived_limit.test:135
WITH cte AS (SELECT a FROM t1 UNION ALL SELECT a+2 FROM t1 LIMIT 15)
SELECT * FROM cte LIMIT 4;
--#
-- source: t/derived_limit.test:143
WITH cte AS (SELECT a FROM t1 UNION SELECT a+2 FROM t1 LIMIT 15)
SELECT * FROM cte LIMIT 2;
--#
-- source: t/derived_limit.test:153
WITH cte AS (SELECT a FROM t1 UNION SELECT a+2 FROM t1 LIMIT 10 OFFSET 8)
 SELECT   * FROM cte cte1, cte cte2;
--#
-- source: t/derived_limit.test:165
WITH cte AS (SELECT a FROM t1 UNION SELECT a+2 FROM t1 LIMIT 10 OFFSET 8)
SELECT   *
FROM cte cte1,
     (SELECT 100 UNION SELECT 101) dt;
--#
-- source: t/derived_limit.test:178
WITH RECURSIVE cte AS (SELECT 1 AS a UNION ALL SELECT a+1 FROM cte LIMIT 5)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:187
WITH RECURSIVE cte AS (SELECT 1 AS a UNION SELECT a+1 FROM cte LIMIT 5)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:198
WITH RECURSIVE cte AS (SELECT 1 AS a UNION DISTINCT SELECT a+1 FROM cte LIMIT 5)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:209
WITH RECURSIVE cte AS (SELECT 1 AS a UNION ALL SELECT a FROM cte)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:215
WITH RECURSIVE cte AS (SELECT 1 AS a UNION SELECT a+1 FROM cte)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:223
WITH RECURSIVE cte AS (SELECT 1 AS a UNION ALL SELECT a FROM cte LIMIT 199999)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:231
WITH RECURSIVE cte AS (SELECT 1 AS a UNION ALL
                       SELECT a+1 FROM cte LIMIT 5 OFFSET 1)
  SELECT * FROM cte;
--#
-- source: t/derived_limit.test:241
WITH RECURSIVE cte AS (SELECT 1 AS a UNION
                       SELECT a+1 FROM cte LIMIT 5 OFFSET 1)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:253
WITH RECURSIVE cte AS (SELECT 1 AS a UNION ALL
                       SELECT a+1 FROM cte LIMIT 5 OFFSET 1)
  SELECT * FROM cte LIMIT 1 OFFSET 2;
--#
-- source: t/derived_limit.test:263
WITH RECURSIVE cte AS (SELECT 1 AS a UNION
                       SELECT a+1 FROM cte LIMIT 5 OFFSET 1)
SELECT * FROM cte LIMIT 1 OFFSET 2;
--#
-- source: t/derived_limit.test:275
WITH RECURSIVE cte AS (SELECT 1 AS a UNION ALL
                       SELECT a+1 FROM cte LIMIT 5)
  SELECT * FROM cte LIMIT 3;
--#
-- source: t/derived_limit.test:287
WITH RECURSIVE cte AS (SELECT 1 AS a UNION ALL SELECT a+1 FROM cte LIMIT 1.3)
SELECT * FROM cte;
--#
-- source: t/dictionary_timestamp.test:5
SET timestamp=1000;
--#
-- source: t/dictionary_timestamp.test:6
SET time_zone='+00:00';
--#
-- source: t/dictionary_timestamp.test:7
CREATE EVENT event1 ON SCHEDULE EVERY 15 MINUTE STARTS NOW() DO BEGIN END;
--#
-- source: t/dictionary_timestamp.test:8
DROP EVENT event1;
--#
-- source: t/dictionary_timestamp.test:17
SET time_zone='+05:30';
--#
-- source: t/dictionary_timestamp.test:20
CREATE EVENT event1 ON SCHEDULE EVERY 15 MINUTE DO BEGIN END;
--#
-- source: t/dictionary_timestamp.test:22
SELECT * FROM INFORMATION_SCHEMA.EVENTS WHERE EVENT_NAME='event1';
--#
-- source: t/dictionary_timestamp.test:24
SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME='v1';
--#
-- source: t/dictionary_timestamp.test:25
CREATE TABLE t1(a int);
--#
-- source: t/dictionary_timestamp.test:26
SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME='t1';
--#
-- source: t/dictionary_timestamp.test:27
CREATE FUNCTION hello (s CHAR(20)) RETURNS CHAR(50) DETERMINISTIC RETURN CONCAT('Hello, ',s,'!');
--#
-- source: t/dictionary_timestamp.test:28
SELECT * FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME='hello';
--#
-- source: t/dictionary_timestamp.test:33
ALTER EVENT event1 RENAME TO event2;
--#
-- source: t/dictionary_timestamp.test:35
SELECT * FROM INFORMATION_SCHEMA.EVENTS WHERE EVENT_NAME='event2';
--#
-- source: t/dictionary_timestamp.test:36
DROP event event2;
--#
-- source: t/dictionary_timestamp.test:37
ALTER VIEW v1 AS SELECT 2;
--#
-- source: t/dictionary_timestamp.test:41
SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME='t2';
--#
-- source: t/dictionary_timestamp.test:43
ALTER FUNCTION hello comment 'abcd';
--#
-- source: t/dictionary_timestamp.test:45
DROP FUNCTION hello;
--#
-- source: t/dictionary_timestamp.test:64
SET TIME_ZONE='-6:00';
--#
-- source: t/dictionary_timestamp.test:65
SET TIMESTAMP=1235;
--#
-- source: t/dictionary_timestamp.test:72
SET TIME_ZONE=default;
--#
-- source: t/dictionary_timestamp.test:77
CREATE VIEW v1 AS SELECT 5;
--#
-- source: t/dictionary_timestamp.test:84
ALTER VIEW v1 AS SELECT 6;
--#
-- source: t/dictionary_timestamp.test:92
SET TIME_ZONE='-12:00';
--#
-- source: t/dictionary_timestamp.test:93
SET TIMESTAMP=1;
--#
-- source: t/dictionary_timestamp.test:97
ALTER FUNCTION hello COMMENT 'This is a test';
--#
-- source: t/dictionary_timestamp.test:98
SET TIME_ZONE= default;
--#
-- source: t/dictionary_timestamp.test:99
SET TIMESTAMP= default;
--#
-- source: t/dirty_close.test:9
dirty_close con1;
--#
-- source: t/dirty_close.test:16
CREATE TABLE t1 (n INT);
--#
-- source: t/dirty_close.test:52
SELECT RELEASE_LOCK('dangling');
--#
-- source: t/disable_drop_rename_user.test:11
CREATE DATABASE wl14073;
--#
-- source: t/disable_drop_rename_user.test:12
USE wl14073;
--#
-- source: t/disable_drop_rename_user.test:13
CREATE table t1(i int);
--#
-- source: t/disable_drop_rename_user.test:15
CREATE USER normal_user;
--#
-- source: t/disable_drop_rename_user.test:16
GRANT ALL ON *.* TO normal_user;
--#
-- source: t/disable_drop_rename_user.test:17
REVOKE ALLOW_NONEXISTENT_DEFINER,SET_ANY_DEFINER
  ON *.* FROM normal_user;
--#
-- source: t/disable_drop_rename_user.test:20
CREATE USER power_user;
--#
-- source: t/disable_drop_rename_user.test:21
GRANT ALL ON *.* TO power_user;
--#
-- source: t/disable_drop_rename_user.test:25
CREATE USER u1;
--#
-- source: t/disable_drop_rename_user.test:27
CREATE DEFINER = u1 VIEW v1 as SELECT * FROM t1;
--#
-- source: t/disable_drop_rename_user.test:30
DROP USER u1;
--#
-- source: t/disable_drop_rename_user.test:32
RENAME USER u1 to new_u1;
--#
-- source: t/disable_drop_rename_user.test:36
DROP USER new_u1;
--#
-- source: t/disable_drop_rename_user.test:52
CREATE DEFINER = u1 EVENT ev1 ON SCHEDULE EVERY 5 HOUR DO SELECT 1;
--#
-- source: t/disable_drop_rename_user.test:58
DROP EVENT ev1;
--#
-- source: t/disable_drop_rename_user.test:77
CREATE DEFINER = u1 PROCEDURE p1() DELETE FROM t1;
--#
-- source: t/disable_drop_rename_user.test:103
CREATE DEFINER = u1 FUNCTION f1() RETURNS INT RETURN 1;
--#
-- source: t/disable_drop_rename_user.test:128
CREATE DEFINER = u1 TRIGGER trig1 BEFORE INSERT ON t1 FOR EACH ROW DELETE FROM t1;
--#
-- source: t/disable_drop_rename_user.test:134
DROP TRIGGER trig1;
--#
-- source: t/disable_drop_rename_user.test:151
CREATE USER dummy;
--#
-- source: t/disable_drop_rename_user.test:161
RENAME USER dummy to u1;
--#
-- source: t/disable_drop_rename_user.test:203
CALL p1();
--#
-- source: t/disable_drop_rename_user.test:229
SELECT f1();
--#
-- source: t/disable_drop_rename_user.test:278
DROP USER normal_user, power_user;
--#
-- source: t/disable_drop_rename_user.test:281
CREATE USER ABC;
--#
-- source: t/disable_drop_rename_user.test:282
CREATE USER ABc;
--#
-- source: t/disable_drop_rename_user.test:284
CREATE DEFINER = ABC VIEW v2 as SELECT * FROM t1;
--#
-- source: t/disable_drop_rename_user.test:286
DROP USER ABc;
--#
-- source: t/disable_drop_rename_user.test:288
DROP USER ABC;
--#
-- source: t/disable_drop_rename_user.test:292
CREATE USER 'u1'@'%.com';
--#
-- source: t/disable_drop_rename_user.test:293
CREATE USER 'u1'@'abc.com';
--#
-- source: t/disable_drop_rename_user.test:296
CREATE DEFINER = 'u1'@'%.com' VIEW v4 as SELECT * FROM t1;
--#
-- source: t/disable_drop_rename_user.test:298
CREATE DEFINER = 'u1'@'AbC.com' VIEW v5 as SELECT * FROM t1;
--#
-- source: t/disable_drop_rename_user.test:301
DROP USER 'u1'@'192.129.12.%';
--#
-- source: t/disable_drop_rename_user.test:303
DROP USER 'u1'@'%';
--#
-- source: t/disable_drop_rename_user.test:307
DROP USER 'u1'@'%.com';
--#
-- source: t/disable_drop_rename_user.test:309
DROP USER 'u1'@'ABC.COM';
--#
-- source: t/disable_drop_rename_user.test:313
CREATE USER u2;
--#
-- source: t/disable_drop_rename_user.test:317
CREATE DEFINER = u1 VIEW v6 as SELECT * FROM t1;
--#
-- source: t/disable_drop_rename_user.test:320
CREATE DEFINER = u2 VIEW v7 as SELECT * FROM t1;
--#
-- source: t/disable_drop_rename_user.test:321
CREATE DEFINER = u2 EVENT ev2 ON SCHEDULE EVERY 5 HOUR DO SELECT 1;
--#
-- source: t/disable_drop_rename_user.test:324
DROP USER u1, u2;
--#
-- source: t/disable_drop_rename_user.test:327
DROP DATABASE wl14073;
--#
-- source: t/disabled_replication.test:6
call mtr.add_suppression("A partial dump from a server that has GTIDs");
--#
-- source: t/disabled_replication.test:7
call mtr.add_suppression("A dump from a server that has GTIDs enabled");
--#
-- source: t/disabled_replication.test:17
SHOW REPLICA STATUS;
--#
-- source: t/disabled_replication.test:21
SHOW RELAYLOG EVENTS;
--#
-- source: t/disabled_replication.test:23
STOP REPLICA;
--#
-- source: t/disabled_replication.test:25
START REPLICA;
--#
-- source: t/disabled_replication.test:26
SELECT SOURCE_POS_WAIT('non-existent', 0);
--#
-- source: t/disabled_replication.test:28
CHANGE REPLICATION SOURCE TO SOURCE_CONNECT_RETRY = 1, SOURCE_HEARTBEAT_PERIOD = 1.01;
--#
-- source: t/disabled_replication.test:31
FLUSH LOGS;
--#
-- source: t/disabled_replication.test:32
FLUSH RELAY LOGS;
--#
-- source: t/disabled_replication.test:36
CHANGE REPLICATION FILTER REPLICATE_DO_DB=(db1);
--#
-- source: t/disabled_replication.test:38
CHANGE REPLICATION FILTER REPLICATE_IGNORE_DB=(db1);
--#
-- source: t/disabled_replication.test:63
SET @@SESSION.sql_log_bin= 0;
--#
-- source: t/disabled_replication.test:70
SHOW BINARY LOGS;
--#
-- source: t/disabled_replication.test:71
SHOW BINARY LOG STATUS;
--#
-- source: t/disabled_replication.test:72
SHOW REPLICAS;
--#
-- source: t/disabled_replication.test:74
SHOW BINLOG EVENTS;
--#
-- source: t/disabled_replication.test:78
FLUSH BINARY LOGS;
--#
-- source: t/disabled_storage_engines.test:17
CALL mtr.add_suppression("default_storage_engine is set to a disabled storage engine .*");
--#
-- source: t/disabled_storage_engines.test:18
CALL mtr.add_suppression("default_tmp_storage_engine is set to a disabled storage engine .*");
--#
-- source: t/disabled_storage_engines.test:19
CALL mtr.add_suppression("Plugin mysqlx reported: 'All I/O interfaces are disabled");
--#
-- source: t/disabled_storage_engines.test:23
CREATE TABLE t1(c1 int) ENGINE=HEAP;
--#
-- source: t/disabled_storage_engines.test:26
CREATE TEMPORARY TABLE t1(c1 INT) ENGINE=HEAP;
--#
-- source: t/disabled_storage_engines.test:28
CREATE TABLE t1 (c1 int) ENGINE=MYISAM;
--#
-- source: t/disabled_storage_engines.test:32
CREATE TABLE tp1 (c1 int) PARTITION BY KEY (c1) PARTITIONS 1;
--#
-- source: t/disabled_storage_engines.test:47
SHOW VARIABLES LIKE 'disabled_storage_engines';
--#
-- source: t/disabled_storage_engines.test:49
ALTER TABLE t1 ENGINE=MyISAM, ADD COLUMN c2 INT;
--#
-- source: t/disabled_storage_engines.test:50
ALTER TABLE t1 ADD COLUMN c3 INT;
--#
-- source: t/disabled_storage_engines.test:56
CREATE TEMPORARY TABLE t2 LIKE t1;
--#
-- source: t/disabled_storage_engines.test:62
CREATE TEMPORARY TABLE t2 AS SELECT * FROM t1;
--#
-- source: t/disabled_storage_engines.test:65
ALTER TABLE t1 ENGINE=InnoDB;
--#
-- source: t/disabled_storage_engines.test:68
ALTER TABLE t1 ENGINE=HEAP;
--#
-- source: t/disabled_storage_engines.test:102
CREATE TEMPORARY TABLE t1 (c1 int) ENGINE=INNODB;
--#
-- source: t/disabled_storage_engines.test:105
CREATE TEMPORARY TABLE t1 (c1 int) ENGINE=HEAP;
--#
-- source: t/disconnect_on_expired_password_default.test:4
SHOW VARIABLES LIKE 'disconnect_on_expired_password';
--#
-- source: t/disconnect_on_expired_password_default.test:8
CREATE USER 'bernt';
--#
-- source: t/disconnect_on_expired_password_default.test:9
ALTER USER 'bernt' IDENTIFIED BY 'secret';
--#
-- source: t/disconnect_on_expired_password_default.test:10
ALTER USER 'bernt' PASSWORD EXPIRE;
--#
-- source: t/disconnect_on_expired_password_default.test:16
DROP USER 'bernt';
--#
-- source: t/disconnect_on_expired_password_default.test:42
GRANT ALL ON *.* TO 'bernt' WITH GRANT OPTION;
--#
-- source: t/distinct.test:8
CREATE TABLE t1 (id int,facility char(20));
--#
-- source: t/distinct.test:9
CREATE TABLE t2 (facility char(20));
--#
-- source: t/distinct.test:10
INSERT INTO t1 VALUES (NULL,NULL);
--#
-- source: t/distinct.test:11
INSERT INTO t1 VALUES (-1,'');
--#
-- source: t/distinct.test:12
INSERT INTO t1 VALUES (0,'');
--#
-- source: t/distinct.test:13
INSERT INTO t1 VALUES (1,'/L');
--#
-- source: t/distinct.test:14
INSERT INTO t1 VALUES (2,'A01');
--#
-- source: t/distinct.test:15
INSERT INTO t1 VALUES (3,'ANC');
--#
-- source: t/distinct.test:16
INSERT INTO t1 VALUES (4,'F01');
--#
-- source: t/distinct.test:17
INSERT INTO t1 VALUES (5,'FBX');
--#
-- source: t/distinct.test:18
INSERT INTO t1 VALUES (6,'MT');
--#
-- source: t/distinct.test:19
INSERT INTO t1 VALUES (7,'P');
--#
-- source: t/distinct.test:20
INSERT INTO t1 VALUES (8,'RV');
--#
-- source: t/distinct.test:21
INSERT INTO t1 VALUES (9,'SRV');
--#
-- source: t/distinct.test:22
INSERT INTO t1 VALUES (10,'VMT');
--#
-- source: t/distinct.test:23
INSERT INTO t2 SELECT DISTINCT FACILITY FROM t1;
--#
-- source: t/distinct.test:25
select id from t1 group by id;
--#
-- source: t/distinct.test:27
select id-5,facility from t1 order by "id-5";
--#
-- source: t/distinct.test:29
select id,concat(facility) from t1 group by id ;
--#
-- source: t/distinct.test:30
select id+0 as a,max(id),concat(facility) as b from t1 group by a order by b desc,a;
--#
-- source: t/distinct.test:32
select id >= 0 and id <= 5 as grp,count(*) from t1 group by grp;
--#
-- source: t/distinct.test:34
SELECT DISTINCT FACILITY FROM t1;
--#
-- source: t/distinct.test:35
SELECT FACILITY FROM t2;
--#
-- source: t/distinct.test:36
SELECT count(*) from t1,t2 where t1.facility=t2.facility;
--#
-- source: t/distinct.test:37
select count(facility) from t1;
--#
-- source: t/distinct.test:39
select count(*) from t1 where facility IS NULL;
--#
-- source: t/distinct.test:40
select count(*) from t1 where facility = NULL;
--#
-- source: t/distinct.test:41
select count(*) from t1 where facility IS NOT NULL;
--#
-- source: t/distinct.test:42
select count(*) from t1 where id IS NULL;
--#
-- source: t/distinct.test:43
select count(*) from t1 where id IS NOT NULL;
--#
-- source: t/distinct.test:50
CREATE TABLE t1 (UserId int(11) DEFAULT '0' NOT NULL);
--#
-- source: t/distinct.test:52
INSERT INTO t1 VALUES (27);
--#
-- source: t/distinct.test:54
SELECT UserId FROM t1 WHERE Userid=22;
--#
-- source: t/distinct.test:55
SELECT UserId FROM t1 WHERE UserId=22 group by Userid;
--#
-- source: t/distinct.test:56
SELECT DISTINCT UserId FROM t1 WHERE UserId=22 group by Userid;
--#
-- source: t/distinct.test:57
SELECT DISTINCT UserId FROM t1 WHERE UserId=22;
--#
-- source: t/distinct.test:64
CREATE TABLE t1 (a int(10) unsigned not null primary key,b int(10) unsigned);
--#
-- source: t/distinct.test:65
INSERT INTO t1 VALUES (1,1),(2,1),(3,1),(4,1);
--#
-- source: t/distinct.test:66
CREATE TABLE t2 (a int(10) unsigned not null, key (A));
--#
-- source: t/distinct.test:68
CREATE TABLE t3 (a int(10) unsigned, key(A), b text);
--#
-- source: t/distinct.test:69
INSERT INTO t3 VALUES (1,'1'),(2,'2');
--#
-- source: t/distinct.test:70
SELECT DISTINCT t3.b FROM t3,t2,t1 WHERE t3.a=t1.b AND t1.a=t2.a;
--#
-- source: t/distinct.test:71
INSERT INTO t2 values (1),(2),(3);
--#
-- source: t/distinct.test:72
INSERT INTO t3 VALUES (1,'1'),(2,'2'),(1,'1'),(2,'2');
--#
-- source: t/distinct.test:74
explain SELECT distinct t3.a FROM t3,t2,t1 WHERE t3.a=t1.b AND t1.a=t2.a;
--#
-- source: t/distinct.test:75
SELECT distinct t3.a FROM t3,t2,t1 WHERE t3.a=t1.b AND t1.a=t2.a;
--#
-- source: t/distinct.test:78
create temporary table t4 select * from t3;
--#
-- source: t/distinct.test:79
insert into t3 select * from t4;
--#
-- source: t/distinct.test:80
insert into t4 select * from t3;
--#
-- source: t/distinct.test:87
ANALYZE TABLE t1,t2,t3;
--#
-- source: t/distinct.test:89
explain select distinct t1.a from t1,t3 where t1.a=t3.a;
--#
-- source: t/distinct.test:102
select distinct t1.a from t1,t3 where t1.a=t3.a;
--#
-- source: t/distinct.test:104
show status like 'Handler_read%';
--#
-- source: t/distinct.test:106
select distinct 1 from t1,t3 where t1.a=t3.a;
--#
-- source: t/distinct.test:128
drop table t1,t2,t3,t4;
--#
-- source: t/distinct.test:130
CREATE TABLE t1 (name varchar(255));
--#
-- source: t/distinct.test:131
INSERT INTO t1 VALUES ('aa'),('ab'),('ac'),('ad'),('ae');
--#
-- source: t/distinct.test:132
SELECT DISTINCT * FROM t1 LIMIT 2;
--#
-- source: t/distinct.test:133
SELECT DISTINCT name FROM t1 LIMIT 2;
--#
-- source: t/distinct.test:134
SELECT DISTINCT 1 FROM t1 LIMIT 2;
--#
-- source: t/distinct.test:137
CREATE TABLE t1 (
  ID int(11) NOT NULL auto_increment,
  NAME varchar(75) DEFAULT '' NOT NULL,
  LINK_ID int(11) DEFAULT '0' NOT NULL,
  PRIMARY KEY (ID),
  KEY NAME (NAME),
  KEY LINK_ID (LINK_ID)
);
