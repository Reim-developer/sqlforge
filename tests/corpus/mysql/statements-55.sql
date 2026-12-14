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
-- source: suite/rpl/t/rpl_func_uuid.test:160
SELECT col1, BIN_TO_UUID(gcol2) FROM uuid_gencol WHERE gcol2=x'12345679123456781234567812345678';
--#
-- source: suite/rpl/t/rpl_func_uuid.test:162
EXPLAIN SELECT * FROM uuid_gencol WHERE UUID_TO_BIN(col1)=x'12345679123456781234567812345678';
--#
-- source: suite/rpl/t/rpl_func_uuid.test:163
SELECT col1, HEX(UUID_TO_BIN(BIN_TO_UUID(gcol2))) FROM uuid_gencol WHERE UUID_TO_BIN(col1)=x'12345679123456781234567812345678';
--#
-- source: suite/rpl/t/rpl_func_uuid.test:173
DROP TABLE uuid_table;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:174
DROP TABLE invalid_uuid;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:175
DROP TABLE uuid_gencol;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:184
SELECT * FROM uuid_table;
--#
-- source: suite/rpl/t/rpl_function_defaults.test:10
SET TIME_ZONE="+10:30";
--#
-- source: suite/rpl/t/rpl_function_defaults.test:11
SET TIMESTAMP=123456.789123;
--#
-- source: suite/rpl/t/rpl_function_defaults.test:12
SELECT CURRENT_TIMESTAMP;
--#
-- source: suite/rpl/t/rpl_function_defaults.test:16
SET TIME_ZONE="+00:00";
--#
-- source: suite/rpl/t/rpl_function_defaults.test:17
SET TIMESTAMP=987654321.123456;
--#
-- source: suite/rpl/t/rpl_function_defaults.test:22
CREATE TABLE t1 (
  a TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  b TIMESTAMP(1) NOT NULL DEFAULT CURRENT_TIMESTAMP(1),
  c TIMESTAMP(2) NOT NULL DEFAULT CURRENT_TIMESTAMP(2),
  d TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  e TIMESTAMP(4) NOT NULL DEFAULT CURRENT_TIMESTAMP(4),
  f TIMESTAMP(5) NOT NULL DEFAULT CURRENT_TIMESTAMP(5),
  g TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  h DATETIME     DEFAULT CURRENT_TIMESTAMP,
  i DATETIME(1)  DEFAULT CURRENT_TIMESTAMP(1),
  j DATETIME(2)  DEFAULT CURRENT_TIMESTAMP(2),
  k DATETIME(3)  DEFAULT CURRENT_TIMESTAMP(3),
  l DATETIME(4)  DEFAULT CURRENT_TIMESTAMP(4),
  m DATETIME(5)  DEFAULT CURRENT_TIMESTAMP(5),
  n DATETIME(6)  DEFAULT CURRENT_TIMESTAMP(6),
  o INT
);
--#
-- source: suite/rpl/t/rpl_function_defaults.test:40
INSERT INTO t1 ( o ) VALUES ( 1 );
--#
-- source: suite/rpl/t/rpl_function_defaults.test:44
CREATE TABLE t2 (
  a TIMESTAMP    NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP,
  b TIMESTAMP(1) NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP(1),
  c TIMESTAMP(2) NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP(2),
  d TIMESTAMP(3) NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP(3),
  e TIMESTAMP(4) NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP(4),
  f TIMESTAMP(5) NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP(5),
  g TIMESTAMP(6) NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP(6),
  h DATETIME     ON UPDATE CURRENT_TIMESTAMP,
  i DATETIME(1)  ON UPDATE CURRENT_TIMESTAMP(1),
  j DATETIME(2)  ON UPDATE CURRENT_TIMESTAMP(2),
  k DATETIME(3)  ON UPDATE CURRENT_TIMESTAMP(3),
  l DATETIME(4)  ON UPDATE CURRENT_TIMESTAMP(4),
  m DATETIME(5)  ON UPDATE CURRENT_TIMESTAMP(5),
  n DATETIME(6)  ON UPDATE CURRENT_TIMESTAMP(6),
  o INT
);
--#
-- source: suite/rpl/t/rpl_function_defaults.test:62
INSERT INTO t2 ( o ) VALUES ( 1 );
--#
-- source: suite/rpl/t/rpl_function_defaults.test:78
SET TIMESTAMP=1234567890.123456;
--#
-- source: suite/rpl/t/rpl_function_defaults.test:81
UPDATE t1 SET o = 2;
--#
-- source: suite/rpl/t/rpl_function_defaults.test:82
UPDATE t2 SET o = 2;
--#
-- source: suite/rpl/t/rpl_functional_index.test:7
INSERT INTO t1 VALUES (-12);
--#
-- source: suite/rpl/t/rpl_functional_index.test:23
EXPLAIN SELECT col1 FROM t1 WHERE ABS(col1) = 12;
--#
-- source: suite/rpl/t/rpl_functional_index.test:32
SET @start_row_image_value= @@session.binlog_row_image;
--#
-- source: suite/rpl/t/rpl_functional_index.test:35
SET @@session.binlog_row_image= MINIMAL;
--#
-- source: suite/rpl/t/rpl_functional_index.test:52
SET @@session.binlog_row_image= noblob;
--#
-- source: suite/rpl/t/rpl_functional_index.test:68
SET @@session.binlog_row_image= @start_row_image_value;
--#
-- source: suite/rpl/t/rpl_functional_index.test:74
CREATE TABLE t1 (col1 INT, UNIQUE INDEX idx ((col1 + col1)));
--#
-- source: suite/rpl/t/rpl_functional_index.test:80
call mtr.add_suppression("Replica SQL for channel '': .*Could not execute Write_rows event on table test.t1");
--#
-- source: suite/rpl/t/rpl_functional_index.test:81
call mtr.add_suppression("Replica SQL for channel '': .*Error 'Duplicate entry '2'");
--#
-- source: suite/rpl/t/rpl_functional_index.test:83
INSERT INTO t1 (col1) VALUES (1), (2);
--#
-- source: suite/rpl/t/rpl_functional_index.test:93
INSERT INTO t1 (col1) VALUES (3), (4);
--#
-- source: suite/rpl/t/rpl_functional_index.test:94
SELECT col1 FROM t1;
--#
-- source: suite/rpl/t/rpl_functional_index.test:106
CREATE TABLE t(a INT, b INT, UNIQUE INDEX c ((a + b)));
--#
-- source: suite/rpl/t/rpl_functional_index.test:107
INSERT INTO t VALUES (1, 2);
--#
-- source: suite/rpl/t/rpl_functional_index.test:108
INSERT INTO t VALUES (2, 3);
--#
-- source: suite/rpl/t/rpl_functional_index.test:109
INSERT INTO t VALUES (3, 4);
--#
-- source: suite/rpl/t/rpl_functional_index.test:112
SELECT a, b FROM t;
--#
-- source: suite/rpl/t/rpl_functional_index.test:114
UPDATE t SET b = 5 WHERE b - a = 1;
--#
-- source: suite/rpl/t/rpl_functional_index.test:124
CREATE TABLE t (a INT, b INT, INDEX c ((a + b)));
--#
-- source: suite/rpl/t/rpl_functional_index.test:125
INSERT INTO t VALUES (3, 5);
--#
-- source: suite/rpl/t/rpl_functional_index.test:127
INSERT INTO t VALUES (2, 7);
--#
-- source: suite/rpl/t/rpl_functional_index.test:129
UPDATE t SET a = 4 WHERE a + b = 3;
--#
-- source: suite/rpl/t/rpl_functional_index.test:134
UPDATE t SET a = 9 WHERE a + b = 8;
--#
-- source: suite/rpl/t/rpl_functional_index.test:147
ALTER TABLE t ADD UNIQUE INDEX i ((a + b));
--#
-- source: suite/rpl/t/rpl_functional_index.test:168
CREATE TABLE t (a INT, INDEX ((a+1)));
--#
-- source: suite/rpl/t/rpl_functional_index.test:169
ALTER TABLE t ADD COLUMN b INT;
--#
-- source: suite/rpl/t/rpl_functional_index.test:173
CREATE TABLE t (a INT, b INT, INDEX ((a+1)));
--#
-- source: suite/rpl/t/rpl_functional_index.test:199
INSERT INTO t1 VALUES(1,'[1046, 2995]',1);
--#
-- source: suite/rpl/t/rpl_general_log.test:18
CREATE TABLE t1 (i int NOT NULL PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_generated_invisible_primary_key.test:97
SET @saved_session_show_gipk_in_create_table_and_information_schema =
       @@session.show_gipk_in_create_table_and_information_schema;
--#
-- source: suite/rpl/t/rpl_generated_invisible_primary_key.test:99
SET SESSION show_gipk_in_create_table_and_information_schema = OFF;
--#
-- source: suite/rpl/t/rpl_generated_invisible_primary_key.test:114
SET SESSION show_gipk_in_create_table_and_information_schema =
              @saved_session_show_gipk_in_create_table_and_information_schema;
--#
-- source: suite/rpl/t/rpl_generated_invisible_primary_key_on_replica.test:132
CREATE TABLE t3(a int);
--#
-- source: suite/rpl/t/rpl_generated_invisible_primary_key_on_replica.test:178
ALTER TABLE t4 RENAME COLUMN a TO my_row_id;
--#
-- source: suite/rpl/t/rpl_generated_invisible_primary_key_on_replica.test:191
CREATE TABLE t5(a int);
--#
-- source: suite/rpl/t/rpl_generated_invisible_primary_key_on_replica.test:211
CREATE TABLE t6 (my_row_id TEXT);
--#
-- source: suite/rpl/t/rpl_generated_invisible_primary_key_on_replica.test:249
Replica SQL for channel .*: Worker .* failed executing transaction .* at .*, end_log_pos .* Error 'Duplicate column name 'my_row_id''
Replica SQL for channel .*: Worker .* failed executing transaction .* at .*, end_log_pos .* Error 'Multiple primary key defined' on query.
Replica SQL for channel .*: Worker .* failed executing transaction .* at .*, end_log_pos .* Error 'Failed to generate invisible primary key. Column 'my_row_id' already exists.'
Replica SQL for channel .*: ... The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.
Replica SQL for channel '': Error 'Duplicate column name 'my_row_id'' on query.
Replica: Duplicate column name 'my_row_id' Error_code:
Replica SQL for channel '': Error 'Multiple primary key defined' on query.
Replica: Multiple primary key defined Error_code:
Replica SQL for channel '': Error 'Failed to generate invisible primary key. Column 'my_row_id' already exists.'
Replica: Failed to generate invisible primary key. Column 'my_row_id' already exists.
;
--#
-- source: suite/rpl/t/rpl_geometry.test:8
create table t1(a varchar(100),
       	        b multipoint not null,
		c varchar(256));
--#
-- source: suite/rpl/t/rpl_geometry.test:12
insert into t1 set
       a='hello',
       b=ST_GeomFromText('multipoint(1 1)'),
       c='geometry';
--#
-- source: suite/rpl/t/rpl_geometry.test:17
create table t2 (a int(11) not null auto_increment primary key,
       	     	 b geometrycollection default null,
		 c decimal(10,0));
--#
-- source: suite/rpl/t/rpl_geometry.test:21
insert into t2(c) values (null);
--#
-- source: suite/rpl/t/rpl_get_lock.test:11
dirty_close master;
--#
-- source: suite/rpl/t/rpl_get_lock.test:15
select release_lock("lock");
--#
-- source: suite/rpl/t/rpl_get_lock.test:22
do release_lock("lock");
--#
-- source: suite/rpl/t/rpl_get_lock.test:36
select is_free_lock("lock"), is_used_lock("lock") = connection_id();
--#
-- source: suite/rpl/t/rpl_get_lock.test:37
explain select is_free_lock("lock"), is_used_lock("lock");
--#
-- source: suite/rpl/t/rpl_get_lock.test:39
select is_free_lock("lock2");
--#
-- source: suite/rpl/t/rpl_get_master_version_and_clock.test:26
call mtr.add_suppression("Replica I/O: Source command COM_REGISTER_REPLICA failed: .*");
--#
-- source: suite/rpl/t/rpl_get_master_version_and_clock.test:27
call mtr.add_suppression("Replica I/O: .* failed with error: Lost connection to MySQL server at 'reading initial communication packet'");
--#
-- source: suite/rpl/t/rpl_get_master_version_and_clock.test:28
call mtr.add_suppression("Fatal error: The replica I/O thread stops because source and replica have equal MySQL server ids; .*");
--#
-- source: suite/rpl/t/rpl_get_master_version_and_clock.test:29
call mtr.add_suppression("Replica I/O thread .* register on source");
--#
-- source: suite/rpl/t/rpl_get_master_version_and_clock.test:30
call mtr.add_suppression("Unknown system variable 'SERVER_UUID' on source");
--#
-- source: suite/rpl/t/rpl_gipk_on_replica_only.test:81
INSERT INTO t1 VALUES (1, 10);
--#
-- source: suite/rpl/t/rpl_gipk_on_replica_only.test:82
INSERT INTO t1 VALUES (2, 20);
--#
-- source: suite/rpl/t/rpl_gipk_on_replica_only.test:97
INSERT INTO t1 (my_row_id,f1,f2) VALUES (3, 3, 30);
--#
-- source: suite/rpl/t/rpl_gipk_on_replica_only.test:101
INSERT INTO t1 VALUES (4, 40);
--#
-- source: suite/rpl/t/rpl_gipk_on_replica_only.test:122
UPDATE t1 SET t1.f2 = 60 WHERE t1.f1=2;
--#
-- source: suite/rpl/t/rpl_gipk_on_replica_only.test:124
DELETE FROM t1 WHERE t1.f1=1;
--#
-- source: suite/rpl/t/rpl_gipk_on_source_minimal_binlog_row_image.test:39
SET @@SESSION.binlog_row_image = 'MINIMAL';
--#
-- source: suite/rpl/t/rpl_gipk_on_source_minimal_binlog_row_image.test:79
UPDATE t1 SET t1.f1 = 3 WHERE t1.f1=1;
--#
-- source: suite/rpl/t/rpl_gipk_on_source_minimal_binlog_row_image.test:107
Replica SQL for channel .*: Worker .* failed executing transaction .* at source log master-bin.000001, end_log_pos .* Could not execute Update_rows event on table test
Replica SQL for channel .*: ... The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.
Replica SQL for channel .*: Could not execute Update_rows event on table test.t1
Replica: Can.* find record in 't1'
;
--#
-- source: suite/rpl/t/rpl_gipk_on_source_only.test:69
INSERT INTO t1 VALUES (5, 50);
--#
-- source: suite/rpl/t/rpl_gipk_on_source_only.test:87
UPDATE t1 SET t1.f2 = 100 WHERE t1.f1=5;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:69
CREATE TABLE t3(f1 INT, f2 INT);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:84
CREATE TABLE t2(f1 INT);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:85
CREATE TABLE t3(f1 INT, f2 INT, f3 INT);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:94
INSERT INTO t1 VALUES (11, 11);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:95
INSERT INTO t1 VALUES (12, 12);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:101
INSERT INTO t2 VALUES (21, 21);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:102
INSERT INTO t2 VALUES (21, 22);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:103
INSERT INTO t2 VALUES (21, 23);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:105
INSERT INTO t3 VALUES (31, 31);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:106
INSERT INTO t3 VALUES (32, 32);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:136
UPDATE t1 SET t1.f2 = 13 WHERE t1.f1=12;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:138
DELETE FROM t1 WHERE t1.f1=11;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:142
DELETE FROM t2 WHERE t2.f2=21;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:144
UPDATE t2 SET t2.f2 = 24 WHERE t2.f2=23;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:148
UPDATE t3 SET t3.f2 = 33 WHERE t3.f1=31;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:150
DELETE FROM t3 WHERE t3.f1=32;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:193
UPDATE t2 SET t2.f1 = 22 WHERE t2.f2=22;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:228
CREATE TABLE t4(f1 INT, f2 INT);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:230
CREATE TABLE t5(f1 INT, f2 INT);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:232
CREATE TABLE t6(f1 INT, f2 INT);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:236
ALTER TABLE t5 DROP COLUMN f2;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:238
ALTER TABLE t6 ADD COLUMN f3 INT AFTER f2;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:247
INSERT INTO t4 VALUES (41, 41);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:248
INSERT INTO t4 VALUES (42, 42);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:254
INSERT INTO t5 VALUES (51, 51);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:255
INSERT INTO t5 VALUES (51, 52);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:256
INSERT INTO t5 VALUES (51, 53);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:258
INSERT INTO t6 VALUES (61, 61);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:259
INSERT INTO t6 VALUES (62, 62);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:289
UPDATE t4 SET t4.f2 = 43 WHERE t4.f1=42;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:291
DELETE FROM t4 WHERE t4.f1=41;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:295
DELETE FROM t5 WHERE t5.f2=51;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:297
UPDATE t5 SET t5.f2 = 54 WHERE t5.f2=53;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:301
UPDATE t6 SET t6.f2 = 63 WHERE t6.f1=61;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:303
DELETE FROM t6 WHERE t6.f1=62;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:346
UPDATE t5 SET t5.f1 = 52 WHERE t5.f2=52;
--#
-- source: suite/rpl/t/rpl_gipk_with_extra_auto_inc_on_replica.test:41
CREATE TABLE t1(f1 INT, f2 INT, extra_column INT NOT NULL AUTO_INCREMENT, PRIMARY KEY (extra_column));
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:57
CREATE TABLE t1 (f1 BIGINT UNSIGNED, f2 TEXT, INDEX ((f1*1)));
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:59
CREATE TABLE t2 (f1 CHAR(25), f2 INT);
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:61
CREATE TABLE t3 (f1 INT, f2 CHAR(25), f3 BIGINT, INDEX ((f1+2)));
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:69
CREATE TABLE t1 (f1 BIGINT UNSIGNED, f2 TEXT);
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:70
CREATE TABLE t2 (f1 CHAR(25), f2 INT, INDEX ((f1+1)));
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:71
CREATE TABLE t3 (f1 INT, f2 CHAR(25), INDEX ((f1+2)));
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:81
INSERT INTO t1 VALUES (1, '1');
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:83
INSERT INTO t2 VALUES ('2', 2);
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:85
INSERT INTO t3 VALUES (3, '3');
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:123
CREATE TABLE t4 (f1 INT UNSIGNED, INDEX idx1 ((f1*1)));
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:125
CREATE TABLE t5 (f1 VARCHAR(20), f2 TINYINT);
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:127
CREATE TABLE t6 (f1 BIGINT UNSIGNED);
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:131
DROP INDEX `idx1` ON t4;
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:133
ALTER TABLE t5 ADD INDEX ((f2 * 40) DESC);
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:135
ALTER TABLE t6 ADD INDEX ((f1 + 30) DESC);
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:137
ALTER TABLE t6 ADD f3 INT;
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:146
INSERT INTO t4 VALUES (40);
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:148
INSERT INTO t5 VALUES ('text', 5);
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:150
INSERT INTO t6 VALUES (6);
--#
-- source: suite/rpl/t/rpl_gipk_with_type_conversions.test:63
CREATE TABLE t1 (f1 varchar(800), f2 enum('1','2','3', '4','5'));
--#
-- source: suite/rpl/t/rpl_gipk_with_type_conversions.test:64
CREATE TABLE t2 (f1 BIGINT UNSIGNED);
--#
-- source: suite/rpl/t/rpl_gipk_with_type_conversions.test:72
CREATE TABLE t1 (f1 varchar(100), f2 enum('1','2','3'));
--#
-- source: suite/rpl/t/rpl_gipk_with_type_conversions.test:73
CREATE TABLE t2 (f1 INT UNSIGNED);
--#
-- source: suite/rpl/t/rpl_gipk_with_type_conversions.test:83
INSERT INTO t1 VALUES ('abbbb xyz', '2');
--#
-- source: suite/rpl/t/rpl_gipk_with_type_conversions.test:117
CREATE TABLE t3 (f1  TINYINT UNSIGNED);
--#
-- source: suite/rpl/t/rpl_gipk_with_type_conversions.test:119
CREATE TABLE t4 (f1 VARCHAR(20), f2 TINYINT);
--#
-- source: suite/rpl/t/rpl_gipk_with_type_conversions.test:123
ALTER TABLE t3 MODIFY f1 INT UNSIGNED;
--#
-- source: suite/rpl/t/rpl_gipk_with_type_conversions.test:125
ALTER TABLE t4 MODIFY f1 CHAR(25);
--#
-- source: suite/rpl/t/rpl_gipk_with_type_conversions.test:127
ALTER TABLE t4 MODIFY f2 INT;
--#
-- source: suite/rpl/t/rpl_gipk_with_type_conversions.test:138
INSERT INTO t4 VALUES ('text', 4);
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:38
SELECT * FROM INFORMATION_SCHEMA.ST_GEOMETRY_COLUMNS ORDER BY column_name;
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:59
SELECT ST_SRID(no_srid) AS no_srid,
       ST_SRID(srid_0) AS srid_0,
       ST_SRID(srid_4326) AS srid_4326 FROM t1;
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:67
ALTER TABLE t1 CHANGE COLUMN srid_4326 no_srid_2 POINT DEFAULT NULL;
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:69
SELECT * FROM INFORMATION_SCHEMA.ST_GEOMETRY_COLUMNS ORDER BY COLUMN_NAME;
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:79
SELECT ST_SRID(no_srid) AS no_srid,
       ST_SRID(no_srid_2) AS no_srid_2,
       ST_SRID(srid_0) AS srid_0 FROM t1;
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:97
ALTER TABLE t1 CHANGE COLUMN srid_0 srid_4326 POINT SRID 4326 DEFAULT NULL;
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:101
INSERT INTO t1 (no_srid, no_srid_2, srid_4326)
  VALUES (ST_GeomFromText('POINT(0 0)', 2000),
          ST_GeomFromText('POINT(0 0)', 0),
          ST_GeomFromText('POINT(0 0)', 4326));
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:106
INSERT INTO t1 (no_srid, no_srid_2, srid_4326)
  VALUES (ST_GeomFromText('POINT(1 1)', 4326),
          ST_GeomFromText('POINT(1 1)', 2000),
          ST_GeomFromText('POINT(1 1)', 4326));
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:119
SELECT ST_SRID(no_srid) AS no_srid,
       ST_SRID(no_srid_2) AS no_srid_2,
       ST_SRID(srid_4326) AS srid_4326 FROM t1;
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:138
INSERT INTO t1 (col1) VALUES (ST_GeomFromText('POINT(0 0)', 4326));
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:151
SELECT ST_SRID(col1) AS srid_4326, ST_SRID(col2) AS srid_0 FROM t1;
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:158
ALTER TABLE t1 CHANGE COLUMN col1 col1 POINT SRID 2000;
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:159
ALTER TABLE t1 CHANGE COLUMN col2 col2 POINT AS (ST_SRID(col1, 4326)) SRID 4326;
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:161
INSERT INTO t1 (col1) VALUES (ST_GeomFromText('POINT(0 0)', 2000));
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:162
INSERT INTO t1 (col1) VALUES (ST_GeomFromText('POINT(1 1)', 2000));
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:174
SELECT ST_SRID(col1) AS srid_2000, ST_SRID(col2) AS srid_4326 FROM t1;
--#
-- source: suite/rpl/t/rpl_gis_ddl_myisam.test:34
CREATE TABLE t1 (col1 POINT, col2 POINT SRID 4326) ENGINE = MyISAM;
--#
-- source: suite/rpl/t/rpl_gis_ddl_myisam.test:36
CREATE TABLE t1 (col1 POINT, col2 POINT SRID 2000) ENGINE = MyISAM;
--#
-- source: suite/rpl/t/rpl_gis_ddl_myisam.test:38
INSERT INTO t1(col1, col2)
  VALUES (ST_GeomFromText('POINT(0 0)'),
          ST_GeomFromText('POINT(0 0)', 2000));
--#
-- source: suite/rpl/t/rpl_gis_ddl_myisam.test:42
INSERT INTO t1(col1, col2)
  VALUES (ST_GeomFromText('POINT(1 1)', 2000),
          ST_GeomFromText('POINT(1 1)', 2000));
--#
-- source: suite/rpl/t/rpl_gis_ddl_myisam.test:54
SELECT ST_SRID(col1) AS no_srid, ST_SRID(col2) AS srid_2000 FROM t1;
--#
-- source: suite/rpl/t/rpl_gis_ddl_myisam.test:62
ALTER TABLE t1 CHANGE COLUMN col2 col2 POINT SRID 0;
--#
-- source: suite/rpl/t/rpl_gis_ddl_myisam.test:64
INSERT INTO t1(col1, col2)
  VALUES (ST_GeomFromText('POINT(0 0)', 2000),
          ST_GeomFromText('POINT(0 0)', 0));
--#
-- source: suite/rpl/t/rpl_gis_ddl_myisam.test:68
INSERT INTO t1(col1, col2)
  VALUES (ST_GeomFromText('POINT(1 1)', 2000),
          ST_GeomFromText('POINT(1 1)', 0));
--#
-- source: suite/rpl/t/rpl_gis_ddl_myisam.test:82
SELECT ST_SRID(col1) AS srid_2000, ST_SRID(col2) AS srid_0 FROM t1;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:34
CREATE TABLE point_geom(id INT PRIMARY KEY, pt POINT NOT NULL SRID 0, SPATIAL INDEX(pt));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:35
CREATE TABLE linestring_geom(id INT PRIMARY KEY, lnstr LINESTRING NOT NULL SRID 0, SPATIAL INDEX(lnstr));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:36
CREATE TABLE polygon_geom(id INT PRIMARY KEY, poly POLYGON NOT NULL SRID 0, SPATIAL INDEX(poly));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:37
CREATE TABLE multipoint_geom(id INT PRIMARY KEY, mpt MULTIPOINT NOT NULL SRID 0, SPATIAL INDEX(mpt));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:38
CREATE TABLE multilinestring_geom(id INT PRIMARY KEY, mlnstr MULTILINESTRING NOT NULL SRID 0, SPATIAL INDEX(mlnstr));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:39
CREATE TABLE multipolygon_geom(id INT PRIMARY KEY, mpoly MULTIPOLYGON NOT NULL SRID 0, SPATIAL INDEX(mpoly));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:40
CREATE TABLE geometrycollection_geom(id INT PRIMARY KEY, geomcoll GEOMETRYCOLLECTION NOT NULL SRID 0, SPATIAL INDEX(geomcoll));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:41
CREATE TABLE geom_data(id INT PRIMARY KEY , geom GEOMETRY NOT NULL SRID 0, SPATIAL INDEX(geom));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:45
INSERT INTO point_geom VALUES
    (10,ST_GEOMFROMTEXT('POINT(0 0)')),
    (11,ST_GEOMFROMTEXT('POINT(6 4)')),
    (12,ST_GEOMFROMTEXT('POINT(3 4)')),
    (13,ST_GEOMFROMTEXT('POINT(5 5)')),
    (14,ST_GEOMFROMTEXT('POINT(2 1)'));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:52
INSERT INTO linestring_geom VALUES
    (20,ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,6 6)')),
    (21,ST_GEOMFROMTEXT('LINESTRING(2 3,4 5)')),
    (22,ST_GEOMFROMTEXT('LINESTRING(3 0,7 5,6 3,2 0)')),
    (23,ST_GEOMFROMTEXT('LINESTRING(5 0,9 5,2 6)')),
    (24,ST_GEOMFROMTEXT('LINESTRING(0 0,5 3,3 4,7 7,9 0)'));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:59
INSERT INTO polygon_geom VALUES
    (30,ST_GEOMFROMTEXT('POLYGON((0 0,6 7,8 8,3 9,0 0),(3 6,4 6,4 7,3 6))')),
    (31,ST_GEOMFROMTEXT('POLYGON((1 2,5 4,9 9,1 9,1 2))')),
    (32,ST_GEOMFROMTEXT('POLYGON((2 3,3 5,8 1,2 6,2 3))')),
    (33,ST_GEOMFROMTEXT('POLYGON((8 0,2 7,5 6,9 5,8 0))')),
    (34,ST_GEOMFROMTEXT('POLYGON((5 2,5 10,10 10,10 2,5 2),(7 5,9 5,8 8,6 9,7 5))'));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:66
INSERT INTO multipoint_geom VALUES
    (40,ST_GEOMFROMTEXT('MULTIPOINT(2 2,3 3,4 4)')),
    (41,ST_GEOMFROMTEXT('MULTIPOINT(1 2,3 0,7 4,6 6)')),
    (42,ST_GEOMFROMTEXT('MULTIPOINT(2 9,3 4,6 4,5 5,3 3)')),
    (43,ST_GEOMFROMTEXT('MULTIPOINT(8 7,2 1,5 4,3 4,2 8,4 5)')),
    (44,ST_GEOMFROMTEXT('MULTIPOINT(3 6,2 3,7 3)'));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:73
INSERT INTO multilinestring_geom VALUES
    (50,ST_GEOMFROMTEXT('MULTILINESTRING((0 0,2 3,4 5),(6 6,8 8,9 9,10 10))')),
    (51,ST_GEOMFROMTEXT('MULTILINESTRING((2 3,5 6,4 4,1 1),(2 6,5 8,7 9,9 10))')),
    (52,ST_GEOMFROMTEXT('MULTILINESTRING((0 1,6 3,7 5),(6 2,5 8,6 9))')),
    (53,ST_GEOMFROMTEXT('MULTILINESTRING((5 5,3 7,7 8),(2 2,6 9,10 9),(1 2,6 7,9 9))')),
    (54,ST_GEOMFROMTEXT('MULTILINESTRING((0 1,5 3,8 5),(7 6,9 8,10 9,10 11))'));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:80
INSERT INTO multipolygon_geom VALUES
    (60,ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((2 2,4 5,6 2,2 2)))')),
    (61,ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 6,6 6,6 0,0 0)),((2 1,2 3,5 3,5 1,2 1)))')),
    (62,ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 7,7 7,7 0,0 0)),((3 3,5 6,7 3,3 3)),((2 6,5 8,8 6,2 6)))')),
    (63,ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 8,8 8,8 0,0 0)),((0 0,0 2,2 2,2 0,0 0)))')),
    (64,ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 9,9 9,9 0,0 0)),((1 1,1 3,3 3,3 1,1 1)))'));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:87
INSERT INTO geometrycollection_geom VALUES
    (70,ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                            'POINT(0 0),'
                            'LINESTRING(0 0,10 10),'
                            'POLYGON((0 0,0 10,10 10,10 0, 0 0)),'
                            'MULTIPOINT(0 0,2 2,4 4,6 6,8 8,10 10),'
                            'MULTILINESTRING((0 0,10 10),(0 10,10 0)),'
                            'MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((5 5,5 10,10 10,10 5,5 5))))')),
    (71,ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                            'POINT(4 5),'
                            'LINESTRING(0 0,10 10,11 11),'
                            'POLYGON((0 0,0 8,8 8,8 0, 0 0)),'
                            'MULTIPOINT(0 0,4 4,6 4,8 6,9 9,12 12),'
                            'MULTILINESTRING((0 0,11 11),(0 8,1 0)),'
                            'MULTIPOLYGON(((0 0,0 9,9 9,9 0,0 0)),((1 1,4 4,4 1,1 1))))')),
    (72,ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                            'POINT(0 0),'
                            'LINESTRING(0 0,2 2,3 3,4 4),'
                            'POLYGON((0 0,0 5,5 5,5 0, 0 0)),'
                            'MULTIPOINT(0 5,1 6),'
                            'MULTILINESTRING((0 0,9 9,10 10),(0 1,1 0),(1 0,1 1,1 2,1 3,1 4)),'
                            'MULTIPOLYGON(((0 0,0 6,6 6,6 0,0 0)),((1 1,7 10,9 8,7 4,1 1))))'));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:110
INSERT INTO geom_data SELECT * FROM point_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:111
INSERT INTO geom_data SELECT * FROM linestring_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:112
INSERT INTO geom_data SELECT * FROM polygon_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:113
INSERT INTO geom_data SELECT * FROM multipoint_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:114
INSERT INTO geom_data SELECT * FROM multilinestring_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:115
INSERT INTO geom_data SELECT * FROM multipolygon_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:116
INSERT INTO geom_data SELECT * FROM geometrycollection_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:122
SELECT id, ST_ASTEXT(geom) FROM geom_data;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:123
SELECT COUNT(*) FROM geom_data;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:124
SELECT ST_AREA(geom) FROM geom_data WHERE ST_GEOMETRYTYPE(geom) = 'POLYGON';
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:137
CREATE VIEW linestring_view
AS SELECT ST_NUMPOINTS(geom) AS numpoints, ST_LENGTH(geom) AS length
FROM geom_data WHERE ST_GEOMETRYTYPE(geom) = 'LINESTRING';
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:142
CREATE VIEW geomcollection_view
AS SELECT ST_NUMGEOMETRIES(geom) as numgeometries, ST_GEOMETRYN(geom,3) as nthgeom
FROM geom_data WHERE ST_GEOMETRYTYPE(geom) = 'GEOMETRYCOLLECTION';
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:150
SELECT * FROM linestring_view;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:151
SELECT numgeometries, ST_ASTEXT(nthgeom) FROM geomcollection_view;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:164
DROP VIEW linestring_view;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:165
DROP VIEW geomcollection_view;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:175
SELECT * FROM geomcollection_view;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:185
UPDATE geom_data SET geom = ST_GEOMFROMTEXT('POINT(4 5)') WHERE id = 10;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:191
SELECT id, ST_ASTEXT(geom) FROM geom_data WHERE id = 10;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:204
DELETE FROM geom_data WHERE id = 13;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:210
SELECT COUNT(geom) FROM geom_data;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:223
ALTER TABLE geom_data DROP INDEX geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:229
SHOW CREATE TABLE geom_data;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:239
ALTER TABLE geom_data ADD SPATIAL INDEX(geom);
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:255
ALTER TABLE geom_data ADD COLUMN geom1 GEOMETRY;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:258
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('POINT(2 3)') WHERE id = 10;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:259
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('POINT(0 0)') WHERE id = 11;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:260
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('POINT(9 9)') WHERE id = 12;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:261
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('POINT(8 7)') WHERE id = 14;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:263
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 2,3 3)') WHERE id = 20;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:264
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('LINESTRING(5 5,6 7,2 3,9 9)') WHERE id = 21;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:265
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('LINESTRING(6 6,8 9,6 7,10 10)') WHERE id = 22;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:266
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('LINESTRING(7 7,5 5,7 8,4 5)') WHERE id = 23;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:267
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('LINESTRING(9 9,1 6,0 0,2 3)') WHERE id = 24;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:269
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('POLYGON((0 0,0 6,6 6,6 0,0 0))') WHERE id = 30;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:270
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('POLYGON((0 0,6 6,6 0,0 0))') WHERE id = 31;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:271
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('POLYGON((0 0,0 7,7 7,7 0,0 0))') WHERE id = 32;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:272
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('POLYGON((1 1,1 6,6 6,6 1,1 1))') WHERE id = 33;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:273
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('POLYGON((2 2,2 8,8 8,8 2,2 2))') WHERE id = 34;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:275
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOINT(3 4,5 6,10 10,4 4)') WHERE id = 40;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:276
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOINT(0 0,2 2,3 3)') WHERE id = 41;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:277
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOINT(5 5,5 6,5 7,5 8)') WHERE id = 42;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:278
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOINT(7 8,2 3,5 6)') WHERE id = 43;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:279
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOINT(6 7,3 4,2 5,7 8,9 9)') WHERE id = 44;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:281
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTILINESTRING((5 6,8 8,9 9),(0 0,3 3,6 7))') WHERE id = 50;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:282
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTILINESTRING((5 6,8 8,9 9),(0 0,3 3,6 7),(1 1,5 5))') WHERE id = 51;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:283
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTILINESTRING((6 7,9 9,10 10),(0 0,3 3,6 7))') WHERE id = 52;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:284
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTILINESTRING((7 6,7 8,7 9),(1 1,4 4,7 7))') WHERE id = 53;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:285
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTILINESTRING((4 6,9 8,7 9),(3 0,3 3,3 7))') WHERE id = 54;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:287
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 3,3 3,3 0,0 0)),((3 7,6 9,9 7,3 7)))') WHERE id = 60;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:288
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1,1 4,4 4,4 1,1 1)),((4 7,7 9,10 7,4 7)))') WHERE id = 61;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:289
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOLYGON(((2 2,2 5,5 5,5 2,2 2)),((5 6,7 10,9 7,5 6)),((0 0,5 5,5 0,0 0)))') WHERE id = 62;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:290
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOLYGON(((3 3,3 6,6 6,6 3,3 3)),((0 0,0 2,2 2,2 0,0 0)))') WHERE id = 63;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:291
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 7,7 7,7 4,4 4)),((5 7,6 9,9 7,5 7)))') WHERE id = 64;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:293
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                 'POINT(6 7),'
                                                 'LINESTRING(4 4,5 5,8 8,10 10),'
                                                 'POLYGON((3 3,3 6,6 6,6 3,3 3)),'
                                                 'MULTIPOINT(5 5,7 8,9 10,10 10),'
                                                 'MULTILINESTRING((2 2,3 4,5 5),(5 6,7 7,7 8,9 9)),'
                                                 'MULTIPOLYGON(((4 4,4 7,7 7,7 4,4 4)),((3 3,5 6,7 3,3 3))))')
                                              WHERE id = 70;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:301
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                 'POINT(7 8),'
                                                 'LINESTRING(5 5,6 6,9 9,10 10),'
                                                 'POLYGON((0 0,0 8,8 8,8 0,0 0)),'
                                                 'MULTIPOINT(7 5,7 8,7 10,7 11),'
                                                 'MULTILINESTRING((2 1,3 6,9 5),(9 6,8 7,7 6,5 9)),'
                                                 'MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((6 3,5 6,7 3,6 3))))')
                                              WHERE id = 71;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:309
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                 'POINT(9 6),'
                                                 'LINESTRING(7 8,7 9,7 10),'
                                                 'POLYGON((4 5,6 7,9 5,4 5)),'
                                                 'MULTIPOINT(5 0,6 0),'
                                                 'MULTILINESTRING((4 3,4 7,4 8),(4 4,5 6,7 6,8 8,10 10)),'
                                                 'MULTIPOLYGON(((7 7,7 10,10 10,10 7,7 7)),((3 4,5 7,7 4,3 4))))')
                                              WHERE id = 72;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:323
SELECT id, ST_ASTEXT(geom1), ST_GEOMETRYTYPE(geom1), ST_DIMENSION(geom1) FROM geom_data;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:337
ALTER TABLE geom_data DROP COLUMN geom1;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:354
DROP TABLE point_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:355
DROP TABLE linestring_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:356
DROP TABLE polygon_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:357
DROP TABLE multipoint_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:358
DROP TABLE multilinestring_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:359
DROP TABLE multipolygon_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:360
DROP TABLE geometrycollection_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:361
DROP TABLE geom_data;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:368
SELECT COUNT(id) FROM geom_data;
--#
-- source: suite/rpl/t/rpl_gis_srs.test:49
SELECT * FROM INFORMATION_SCHEMA.ST_SPATIAL_REFERENCE_SYSTEMS WHERE SRS_ID >= 1000000000 AND SRS_ID <= 1000000002;
--#
-- source: suite/rpl/t/rpl_gis_srs.test:56
SELECT ST_SRID(ST_GeomFromText('POINT(0 0)', 1000000000));
--#
-- source: suite/rpl/t/rpl_gis_srs.test:57
SELECT ST_SRID(ST_GeomFromText('POINT(0 0)', 1000000001));
--#
-- source: suite/rpl/t/rpl_gis_srs.test:58
SELECT ST_SRID(ST_GeomFromText('POINT(0 0)', 1000000002));
--#
-- source: suite/rpl/t/rpl_gis_srs.test:72
SELECT * FROM INFORMATION_SCHEMA.ST_SPATIAL_REFERENCE_SYSTEMS WHERE SRS_ID = 1000000002;
--#
-- source: suite/rpl/t/rpl_gis_srs.test:94
SELECT * FROM INFORMATION_SCHEMA.ST_GEOMETRY_COLUMNS WHERE SRS_ID = 1000000000;
--#
-- source: suite/rpl/t/rpl_global_filters.test:88
call mtr.add_suppression("There are per-channel replication filter.s. configured for channel 'channel_1' which does not exist. The filter.s. have been discarded.");
--#
-- source: suite/rpl/t/rpl_global_filters.test:185
CHANGE REPLICATION FILTER REPLICATE_DO_DB=(db1,db2,`db32`,`db,3`),
REPLICATE_DO_DB = (`:test`,my_db3,my_db4),
REPLICATE_IGNORE_DB = (my_initfiledb3);
--#
-- source: suite/rpl/t/rpl_global_filters.test:219
CREATE VIEW test.v1 AS SELECT FILTER_NAME, FILTER_RULE, CONFIGURED_BY FROM performance_schema.replication_applier_filters;
--#
-- source: suite/rpl/t/rpl_global_filters.test:220
CREATE VIEW test.v2 AS SELECT FILTER_NAME, FILTER_RULE, CONFIGURED_BY FROM performance_schema.replication_applier_global_filters;
--#
-- source: suite/rpl/t/rpl_global_filters.test:232
CHANGE REPLICATION SOURCE TO SOURCE_HOST="localhost", SOURCE_PORT=12 FOR CHANNEL "channel_2";
--#
-- source: suite/rpl/t/rpl_grant_plugin.test:45
DROP USER b59708_user1;
--#
-- source: suite/rpl/t/rpl_grant_plugin.test:46
DROP USER 'b59708_user\''@'localhost\'';
--#
-- source: suite/rpl/t/rpl_group_commit_deadlock.test:16
SET @max_binlog_size_save= @@GLOBAL.MAX_BINLOG_SIZE;
--#
-- source: suite/rpl/t/rpl_group_replication_commands.test:44
GRANT GROUP_REPLICATION_ADMIN ON *.* TO group_rpl_user;
--#
-- source: suite/rpl/t/rpl_gtid_events.test:47
CREATE TABLE t1 (a VARCHAR(10000));
--#
-- source: suite/rpl/t/rpl_gtid_events.test:74
INSERT INTO t1 VALUES ('2');
--#
-- source: suite/rpl/t/rpl_gtid_events.test:84
INSERT INTO t1 VALUES ('3');
--#
-- source: suite/rpl/t/rpl_gtid_events.test:144
INSERT INTO t1 VALUES ('6');
--#
-- source: suite/rpl/t/rpl_gtid_events.test:154
INSERT INTO t1 VALUES ('7');
--#
-- source: suite/rpl/t/rpl_gtid_events.test:175
INSERT INTO t1 VALUES ('9');
--#
-- source: suite/rpl/t/rpl_gtid_events.test:191
CREATE TEMPORARY TABLE binlogs
  (id INT PRIMARY KEY AUTO_INCREMENT, filename VARCHAR(512));
--#
-- source: suite/rpl/t/rpl_gtid_events.test:219
CREATE TEMPORARY TABLE relay_logs
  (id INT PRIMARY KEY AUTO_INCREMENT, filename VARCHAR(512));
--#
-- source: suite/rpl/t/rpl_half_atomic_ddl.test:51
call mtr.add_suppression("Table 't_2' already exists");
--#
-- source: suite/rpl/t/rpl_half_atomic_ddl.test:53
call mtr.add_suppression("Cannot open datafile for read-onl");
--#
-- source: suite/rpl/t/rpl_half_atomic_ddl.test:54
call mtr.add_suppression("The error means the system cannot");
--#
-- source: suite/rpl/t/rpl_half_atomic_ddl.test:56
call mtr.add_suppression("You need to use --log-bin to make.* work");
--#
-- source: suite/rpl/t/rpl_hash_scan_collision.test:44
CREATE TABLE t1 (
      a BIGINT UNSIGNED NOT NULL,
      b BIGINT UNSIGNED NOT NULL,
      c INT DEFAULT NULL,
      KEY idx (c)
    ) ENGINE= InnoDB ;
--#
-- source: suite/rpl/t/rpl_hash_scan_collision.test:52
CREATE TABLE t1 (
      a BIGINT UNSIGNED NOT NULL,
      b BIGINT UNSIGNED NOT NULL,
      c INT DEFAULT NULL
    ) ENGINE= InnoDB ;
--#
-- source: suite/rpl/t/rpl_hash_scan_collision.test:59
INSERT INTO t1 VALUES(0xa8e8ee744ced7ca8, 0x6850119e455ee4ed, null);
--#
-- source: suite/rpl/t/rpl_hash_scan_collision.test:60
INSERT INTO t1 VALUES(0x135cd25c170db910, 0x6916c5057592c796, null);
--#
-- source: suite/rpl/t/rpl_hash_scan_collision.test:68
UPDATE t1 SET b=1 WHERE a=0x135cd25c170db910;
--#
-- source: suite/rpl/t/rpl_heartbeat.test:20
set @restore_replica_net_timeout= @@global.replica_net_timeout;
--#
-- source: suite/rpl/t/rpl_heartbeat.test:205
CHANGE REPLICATION SOURCE TO SOURCE_RETRY_COUNT= 3;
--#
-- source: suite/rpl/t/rpl_heartbeat.test:280
CHANGE REPLICATION SOURCE TO SOURCE_HEARTBEAT_PERIOD = 10;
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:21
call mtr.add_suppression("Replica I/O: The replica I/O thread stops because a fatal error is encountered when it tried to SET @master_binlog_checksum");
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:45
SET @restore_event_scheduler=@@global.event_scheduler;
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:79
select heartbeat_interval from performance_schema.replication_connection_configuration;
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:128
SHOW VARIABLES LIKE 'replica_net_timeout';
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:205
select count_received_heartbeats from performance_schema.replication_connection_status;
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:302
SELECT unix_timestamp() into @time_0;
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:312
SELECT unix_timestamp() into @time_1;
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:384
CREATE TABLE t1 (a INT PRIMARY KEY, b VARCHAR(10), c LONGTEXT);
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:386
INSERT INTO t1 VALUES (1, 'on slave', NULL);
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:388
INSERT INTO t1 VALUES (1, 'on master', NULL);
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:390
call mtr.add_suppression("Replica SQL.*Duplicate entry .1. for key .t1.PRIMARY.. on query.* Error_code: MY-001062");
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:532
CHANGE REPLICATION SOURCE TO SOURCE_HEARTBEAT_PERIOD=1;
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:536
CREATE TABLE t1 (a INT PRIMARY KEY, b VARCHAR(10));
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:537
INSERT INTO t1 VALUES(1, 'on master');
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:542
CHANGE REPLICATION SOURCE TO SOURCE_HEARTBEAT_PERIOD=0.1;
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:545
INSERT INTO t1 VALUES(2, 'on slave');
--#
-- source: suite/rpl/t/rpl_heartbeat_version.test:43
CHANGE REPLICATION SOURCE TO SOURCE_HEARTBEAT_PERIOD = 2;
--#
-- source: suite/rpl/t/rpl_heartbeat_version.test:46
CREATE TABLE t(s int);
--#
-- source: suite/rpl/t/rpl_histograms.test:5
CREATE TABLE not_replicated (col1 INT);
--#
-- source: suite/rpl/t/rpl_histograms.test:6
CREATE TABLE replicated (col1 INT);
--#
-- source: suite/rpl/t/rpl_histograms.test:7
INSERT INTO not_replicated VALUES (1), (2);
--#
-- source: suite/rpl/t/rpl_histograms.test:8
INSERT INTO replicated VALUES (1), (2);
--#
-- source: suite/rpl/t/rpl_histograms.test:10
ANALYZE NO_WRITE_TO_BINLOG TABLE not_replicated
UPDATE HISTOGRAM ON col1 WITH 1024 BUCKETS;
--#
-- source: suite/rpl/t/rpl_histograms.test:14
ANALYZE TABLE replicated UPDATE HISTOGRAM ON col1 WITH 1024 BUCKETS;
--#
-- source: suite/rpl/t/rpl_histograms.test:30
DROP TABLE replicated, not_replicated;
--#
-- source: suite/rpl/t/rpl_histograms.test:38
ANALYZE TABLE foo UPDATE HISTOGRAM ON meh WITH 10 BUCKETS;
--#
-- source: suite/rpl/t/rpl_ib_redolog_arch.test:20
CREATE TABLE tab(c1 int , c2 text) ;
--#
-- source: suite/rpl/t/rpl_ib_redolog_arch.test:22
INSERT INTO tab VALUES(1, 'test the wl');
--#
-- source: suite/rpl/t/rpl_ib_redolog_arch.test:34
Do innodb_redo_log_archive_start("label2");
--#
-- source: suite/rpl/t/rpl_idempotency.test:8
call mtr.add_suppression("Replica SQL.*Can.t find record in .t[12].* Error_code: 1032");
--#
-- source: suite/rpl/t/rpl_idempotency.test:9
call mtr.add_suppression("Replica SQL.*Cannot delete or update a parent row: a foreign key constraint fails .* Error_code: 1451");
--#
-- source: suite/rpl/t/rpl_idempotency.test:10
call mtr.add_suppression("Replica SQL.*Cannot add or update a child row: a foreign key constraint fails .* Error_code: 1452");
--#
-- source: suite/rpl/t/rpl_idempotency.test:11
call mtr.add_suppression("Replica SQL.*Could not execute Write_rows event on table test.* Duplicate entry .1. for key .PRIMARY.* Error_code: 1062");
--#
-- source: suite/rpl/t/rpl_idempotency.test:16
INSERT INTO t1 VALUES (-1),(-2),(-3);
--#
-- source: suite/rpl/t/rpl_idempotency.test:17
INSERT INTO t2 VALUES (-1),(-2),(-3);
--#
-- source: suite/rpl/t/rpl_idempotency.test:20
SET @old_replica_exec_mode= @@global.replica_exec_mode;
--#
-- source: suite/rpl/t/rpl_idempotency.test:29
DELETE FROM t1 WHERE a = -2;
--#
-- source: suite/rpl/t/rpl_idempotency.test:30
DELETE FROM t2 WHERE a = -2;
--#
-- source: suite/rpl/t/rpl_idempotency.test:67
UPDATE t1 SET a = 1 WHERE a = -1;
--#
-- source: suite/rpl/t/rpl_idempotency.test:68
UPDATE t2 SET a = 1 WHERE a = -1;
--#
-- source: suite/rpl/t/rpl_ignore_db_per_channel_filter.test:64
CREATE TABLE db1.t1(a int primary key);
--#
-- source: suite/rpl/t/rpl_ignore_db_per_channel_filter.test:69
CREATE TABLE db2.t2(a int primary key);
--#
-- source: suite/rpl/t/rpl_ignore_db_per_channel_filter.test:106
CREATE TABLE db3.t1(a int primary key);
--#
-- source: suite/rpl/t/rpl_ignore_db_per_channel_filter.test:111
CREATE TABLE db4.t2(a int primary key);
--#
-- source: suite/rpl/t/rpl_ignore_grant.test:12
delete from mysql.user where user=_binary'rpl_ignore_grant';
--#
-- source: suite/rpl/t/rpl_ignore_grant.test:13
delete from mysql.db where user=_binary'rpl_ignore_grant';
--#
-- source: suite/rpl/t/rpl_ignore_grant.test:26
create user rpl_ignore_grant@localhost;
--#
-- source: suite/rpl/t/rpl_ignore_grant.test:27
grant select on *.* to rpl_ignore_grant@localhost;
--#
-- source: suite/rpl/t/rpl_ignore_grant.test:28
grant drop on test.* to rpl_ignore_grant@localhost;
--#
-- source: suite/rpl/t/rpl_ignore_grant.test:29
show grants for rpl_ignore_grant@localhost;
--#
-- source: suite/rpl/t/rpl_ignore_grant.test:37
select count(*) from mysql.user where user=_binary'rpl_ignore_grant';
--#
-- source: suite/rpl/t/rpl_ignore_grant.test:38
select count(*) from mysql.db where user=_binary'rpl_ignore_grant';
--#
-- source: suite/rpl/t/rpl_ignore_grant.test:51
select authentication_string<>_binary'' from mysql.user where user=_binary'rpl_ignore_grant';
--#
-- source: suite/rpl/t/rpl_ignore_revoke.test:15
create user 'user_foo'@'%' identified by 'user_foopass';
--#
-- source: suite/rpl/t/rpl_ignore_revoke.test:16
grant select on *.* to 'user_foo'@'%';
--#
-- source: suite/rpl/t/rpl_ignore_revoke.test:17
revoke select on *.* from 'user_foo'@'%';
--#
-- source: suite/rpl/t/rpl_ignore_revoke.test:18
select select_priv from mysql.user where user='user_foo'  ;
--#
-- source: suite/rpl/t/rpl_ignore_revoke.test:35
revoke select on *.* from 'user_foo';
--#
-- source: suite/rpl/t/rpl_ignore_revoke.test:46
revoke select on *.* FROM 'user_foo';
--#
-- source: suite/rpl/t/rpl_ignore_revoke.test:50
delete from mysql.user where user="user_foo";
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:13
drop table if exists mysqltest_foo;
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:14
drop table if exists mysqltest_bar;
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:17
create table mysqltest_foo (n int);
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:18
insert into mysqltest_foo values(4);
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:22
insert into mysqltest_foo values(5);
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:23
create table mysqltest_bar (m int);
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:24
insert into mysqltest_bar values(15);
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:25
create table t1 (k int);
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:26
insert into t1 values(55);
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:30
select mysqltest_foo.n,mysqltest_bar.m,t1.k from mysqltest_foo,mysqltest_bar,t1;
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:32
drop table mysqltest_foo,mysqltest_bar,t1;
--#
-- source: suite/rpl/t/rpl_inconsistent_error.test:35
call mtr.add_suppression("Query caused different errors on source and replica."
                         " Error on master:");
--#
-- source: suite/rpl/t/rpl_inconsistent_error.test:41
CREATE TABLE t1(s INT, UNIQUE(s)) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_inconsistent_error.test:50
INSERT INTO t1 VALUES (5),(10);
--#
-- source: suite/rpl/t/rpl_inconsistent_error.test:53
CREATE TABLE t2(s INT);
--#
-- source: suite/rpl/t/rpl_inconsistent_logical_timestamp_replica_parallel_workers.test:61
call mtr.add_suppression("tagged with inconsistent logical timestamps");
--#
-- source: suite/rpl/t/rpl_inconsistent_logical_timestamp_replica_parallel_workers.test:62
call mtr.add_suppression("inconsistent with that of a preceding one");
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:48
CREATE TABLE st1 (c1 INT, c2 INT, INDEX(c2));
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:51
CREATE TABLE st2 (c1 INT, c2 INT);
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:54
CREATE TABLE st3 (c1 INT, c2 INT, UNIQUE KEY(c2));
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:57
CREATE TABLE st4 (c1 INT, c2 INT NOT NULL, UNIQUE KEY(c2));
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:65
CREATE TABLE st1 (c1 INT, c2 INT, c3 INT NOT NULL AUTO_INCREMENT, INDEX(c2), PRIMARY KEY(c3));
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:67
CREATE TABLE st2 (c1 INT, c2 INT, c3 INT NOT NULL AUTO_INCREMENT, PRIMARY KEY(c3));
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:69
CREATE TABLE st3 (c1 INT, c2 INT, c3 INT NOT NULL AUTO_INCREMENT, UNIQUE KEY(c2), PRIMARY KEY(c3));
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:71
CREATE TABLE st4 (c1 INT, c2 INT NOT NULL, c3 INT NOT NULL AUTO_INCREMENT, UNIQUE KEY(c2), PRIMARY KEY(c3));
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:126
DROP TABLE st1;
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:127
DROP TABLE st2;
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:128
DROP TABLE st3;
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:129
DROP TABLE st4;
--#
-- source: suite/rpl/t/rpl_init_replica.test:15
show variables like 'init_replica';
--#
-- source: suite/rpl/t/rpl_init_replica.test:16
show variables like 'max_connections';
--#
-- source: suite/rpl/t/rpl_init_replica.test:23
set @my_global_init_connect= @@global.init_connect;
--#
-- source: suite/rpl/t/rpl_init_replica.test:25
show variables like 'init_connect';
--#
-- source: suite/rpl/t/rpl_init_replica_errors.test:63
call mtr.add_suppression("Failed during replica.* thread initialization");
--#
-- source: suite/rpl/t/rpl_innodb_auto_increment.test:30
CHANGE REPLICATION SOURCE TO SOURCE_CONNECT_RETRY = 30 ;
--#
-- source: suite/rpl/t/rpl_innodb_bug28430.test:52
CREATE PROCEDURE test.proc_norm()
BEGIN
   DECLARE ins_count INT DEFAULT 1000;
   DECLARE del_count INT;
   DECLARE cur_user VARCHAR(255);
   DECLARE local_uuid VARCHAR(255);
   DECLARE local_time TIMESTAMP;

   SET local_time= NOW();
   SET cur_user= CURRENT_USER();
   SET local_uuid= UUID();

   WHILE ins_count > 0 DO
     INSERT INTO test.regular_tbl VALUES (NULL, NOW(), USER() , UUID(),
                                   ins_count,'Going to test MBR for MySQL');
     SET ins_count = ins_count - 1;
   END WHILE;

   SELECT MAX(id) FROM test.regular_tbl INTO del_count;
   WHILE del_count > 0 DO
     DELETE FROM test.regular_tbl WHERE id = del_count;
     SET del_count = del_count - 2;
   END WHILE;
END|

CREATE PROCEDURE test.proc_bykey()
BEGIN
   DECLARE ins_count INT DEFAULT 1000;
   DECLARE del_count INT;
   DECLARE cur_user VARCHAR(255);
   DECLARE local_uuid VARCHAR(255);
   DECLARE local_time TIMESTAMP;

   SET local_time= NOW();
   SET cur_user= CURRENT_USER();
   SET local_uuid= UUID();

   WHILE ins_count > 0 DO
     INSERT INTO test.bykey_tbl VALUES (NULL, NOW(), USER() , UUID(),
                                   ins_count,'Going to test MBR for MySQL');
     SET ins_count = ins_count - 1;
   END WHILE;

   SELECT MAX(id) FROM test.bykey_tbl INTO del_count;
   WHILE del_count > 0 DO
     DELETE FROM test.bykey_tbl WHERE id = del_count;
     SET del_count = del_count - 2;
   END WHILE;
END|

CREATE PROCEDURE test.proc_byrange()
BEGIN
   DECLARE ins_count INT DEFAULT 1000;
   DECLARE del_count INT;
   DECLARE cur_user VARCHAR(255);
   DECLARE local_uuid VARCHAR(255);
   DECLARE local_time TIMESTAMP;

   SET local_time= NOW();
   SET cur_user = CURRENT_USER();
   SET local_uuid=UUID();

   WHILE ins_count > 0 DO
     INSERT INTO test.byrange_tbl VALUES (NULL, NOW(), USER(), UUID(),
                                    ins_count,'Going to test MBR for MySQL');
     SET ins_count = ins_count - 1;
   END WHILE;

   SELECT MAX(id) FROM test.byrange_tbl INTO del_count;
   WHILE del_count > 0 DO
     DELETE FROM test.byrange_tbl WHERE id = del_count;
   SET del_count = del_count - 2;
   END WHILE;
END|

delimiter ;|






CALL test.proc_norm();
SELECT count(*) as "Master regular" FROM test.regular_tbl;
CALL test.proc_bykey();
SELECT count(*) as "Master bykey" FROM test.bykey_tbl;
CALL test.proc_byrange();
SELECT count(*) as "Master byrange" FROM test.byrange_tbl;

--source include/rpl/sync_to_replica.inc
connection slave;
show create table test.byrange_tbl;
SELECT count(*) "Slave norm" FROM test.regular_tbl;
SELECT count(*) "Slave bykey" FROM test.bykey_tbl;
SELECT count(*) "Slave byrange" FROM test.byrange_tbl;



connection master;
DROP PROCEDURE test.proc_norm;
DROP PROCEDURE test.proc_bykey;
DROP PROCEDURE test.proc_byrange;
DROP TABLE test.regular_tbl;
DROP TABLE test.bykey_tbl;
DROP TABLE test.byrange_tbl;

--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_innodb_bug30888.test:23
CREATE PROCEDURE test.proc_norm()
BEGIN
   DECLARE ins_count INT DEFAULT 1000;
   DECLARE del_count INT;
   DECLARE cur_user VARCHAR(255);
   DECLARE local_uuid VARCHAR(255);
   DECLARE local_time TIMESTAMP;

   SET local_time= NOW();
   SET cur_user= CURRENT_USER();
   SET local_uuid= UUID();

   WHILE ins_count > 0 DO
     INSERT INTO test.regular_tbl VALUES (NULL, NOW(), USER() , UUID(),
                                   ins_count,'Going to test MBR for MySQL');
     SET ins_count = ins_count - 1;
   END WHILE;

   SELECT MAX(id) FROM test.regular_tbl INTO del_count;
   WHILE del_count > 0 DO
     DELETE FROM test.regular_tbl WHERE id = del_count;
     SET del_count = del_count - 2;
   END WHILE;
END|

delimiter ;|






CALL test.proc_norm();

--source include/rpl/sync_to_replica.inc



connection master;
DROP PROCEDURE test.proc_norm;
DROP TABLE test.regular_tbl;

--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_innodb_doublewrite_dir_01.test:68
CREATE TABLE tab(c1 int,c2 TEXT);
--#
-- source: suite/rpl/t/rpl_innodb_doublewrite_dir_01.test:70
INSERT INTO tab VALUES(1,'Testing of WL#5655');
--#
-- source: suite/rpl/t/rpl_innodb_info_tbl_slave_tmp_tbl_mismatch.test:17
CREATE TEMPORARY TABLE TEMP1 (a int);
--#
-- source: suite/rpl/t/rpl_innodb_redo_log.test:17
SELECT * FROM performance_schema.global_status WHERE variable_name = 'innodb_redo_log_enabled';
--#
-- source: suite/rpl/t/rpl_innodb_redo_log.test:21
CREATE TABLE tab1(c1 int,c2 text);
--#
-- source: suite/rpl/t/rpl_innodb_redo_log.test:22
INSERT INTO tab1 VALUES(1,'Test');
--#
-- source: suite/rpl/t/rpl_innodb_redo_log.test:58
CREATE TABLE tab2(c1 int,c2 text);
--#
-- source: suite/rpl/t/rpl_innodb_redo_log.test:59
INSERT INTO tab2 VALUES(1,'Test');
--#
-- source: suite/rpl/t/rpl_innodb_redo_log.test:87
DO innodb_redo_log_archive_start("label2");
--#
-- source: suite/rpl/t/rpl_insert_on_update.test:25
CALL mtr.add_suppression("Unsafe statement written to the binary log using statement format*");
--#
-- source: suite/rpl/t/rpl_insert_on_update.test:30
CREATE TABLE t(id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,k INT,UNIQUE KEY(k)) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_insert_on_update.test:32
INSERT INTO t(k) VALUES (1), (2), (3);
--#
-- source: suite/rpl/t/rpl_insert_on_update.test:33
INSERT INTO t(k) VALUES (2), (4), (5) ON DUPLICATE KEY UPDATE id=10;
--#
-- source: suite/rpl/t/rpl_instant_add_column.test:10
CREATE TABLE t1 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY, b INT);
--#
-- source: suite/rpl/t/rpl_instant_add_column.test:21
SELECT name, default_value FROM information_schema.innodb_columns WHERE name = 'c1' AND has_default = 1;
--#
-- source: suite/rpl/t/rpl_instant_add_column.test:23
INSERT INTO t1(a, c1) VALUES(6, 1);
--#
-- source: suite/rpl/t/rpl_instant_add_column.test:24
SELECT count(*) = max(a) FROM t1 WHERE c1 IS NULL;
--#
-- source: suite/rpl/t/rpl_instant_add_column.test:165
SET @start_session_value = @@session.explicit_defaults_for_timestamp;
--#
-- source: suite/rpl/t/rpl_instant_add_column.test:168
SET @@session.explicit_defaults_for_timestamp=OFF;
--#
-- source: suite/rpl/t/rpl_instant_add_column.test:169
SELECT @@session.explicit_defaults_for_timestamp;
--#
-- source: suite/rpl/t/rpl_instant_add_column.test:182
INSERT INTO t1 VALUES(2,NULL,NULL,NULL);
--#
-- source: suite/rpl/t/rpl_instant_add_column.test:212
SET @@session.explicit_defaults_for_timestamp=ON;
--#
-- source: suite/rpl/t/rpl_instant_add_column.test:226
INSERT INTO t1 VALUES(2,NULL,'2001-01-01 00:00:00',NULL);
--#
-- source: suite/rpl/t/rpl_instant_add_column.test:255
SET @@session.explicit_defaults_for_timestamp = @start_session_value;
--#
-- source: suite/rpl/t/rpl_invalid_mem_access_with_rows_query_log_event.test:31
SET @old_binlog_rows_query_log_events= @@session.binlog_rows_query_log_events;
--#
-- source: suite/rpl/t/rpl_invalid_mem_access_with_rows_query_log_event.test:32
SET @@session.binlog_rows_query_log_events=ON;
--#
-- source: suite/rpl/t/rpl_invalid_mem_access_with_rows_query_log_event.test:56
SET DEBUG_SYNC= "now WAIT_FOR deleted_rows_query_ev";
--#
-- source: suite/rpl/t/rpl_invalid_mem_access_with_rows_query_log_event.test:66
SET @@session.binlog_rows_query_log_events= @old_binlog_rows_query_log_events;
--#
-- source: suite/rpl/t/rpl_invisible_columns.test:9
CREATE TABLE t1 (f1 INT PRIMARY KEY AUTO_INCREMENT INVISIBLE,
                 f2 INT INVISIBLE DEFAULT 5, f3 INT);
--#
-- source: suite/rpl/t/rpl_invisible_indexes.test:19
CREATE TABLE t1 ( i INT , KEY (i));
--#
-- source: suite/rpl/t/rpl_invisible_indexes.test:20
INSERT INTO t1 VALUES (2),(3),(5),(7),(11),(13);
--#
-- source: suite/rpl/t/rpl_invisible_indexes.test:35
ALTER TABLE t1 ALTER INDEX i INVISIBLE;
--#
-- source: suite/rpl/t/rpl_invisible_indexes.test:44
EXPLAIN SELECT * FROM t1 WHERE i=3;
--#
-- source: suite/rpl/t/rpl_invisible_indexes.test:49
ALTER TABLE t1 ALTER INDEX i VISIBLE;
--#
-- source: suite/rpl/t/rpl_invisible_indexes.test:65
CREATE UNIQUE INDEX idx ON t1(i) INVISIBLE;
--#
-- source: suite/rpl/t/rpl_invisible_indexes.test:77
ALTER TABLE t1 DROP INDEX i, ALTER INDEX idx VISIBLE, ALTER INDEX idx INVISIBLE, ALTER INDEX idx VISIBLE;
--#
-- source: suite/rpl/t/rpl_invisible_indexes.test:89
ALTER TABLE t1 ALTER INDEX idx INVISIBLE, ALTER INDEX idx VISIBLE;
--#
-- source: suite/rpl/t/rpl_invisible_indexes_myisam.test:9
CREATE TABLE t1  (i INT, KEY(i) INVISIBLE) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_invisible_indexes_myisam.test:10
INSERT INTO t1 VALUES (2),(3),(5),(7),(11);
--#
-- source: suite/rpl/t/rpl_invisible_indexes_myisam.test:15
EXPLAIN SELECT i FROM t1;
--#
-- source: suite/rpl/t/rpl_invisible_indexes_myisam.test:19
ALTER TABLE t1 ALTER INDEX i INVISIBLE, ALTER INDEX i VISIBLE, ALTER INDEX i VISIBLE;
--#
-- source: suite/rpl/t/rpl_invisible_indexes_row.test:18
CREATE TABLE t1 ( a INT NOT NULL, b INT NOT NULL, C INT, PRIMARY KEY (a));
--#
-- source: suite/rpl/t/rpl_invisible_indexes_row.test:25
CREATE TABLE t1 (
  a INT NOT NULL,
  b INT NOT NULL,
  c INT,
  PRIMARY KEY (b),
  UNIQUE KEY(a) INVISIBLE
);
--#
-- source: suite/rpl/t/rpl_invisible_indexes_row.test:36
INSERT INTO t1 VALUES (1, 1, 1), (2, 2, 2), (3, 3, 3);
--#
-- source: suite/rpl/t/rpl_invisible_indexes_row.test:38
UPDATE t1 SET c = 100 WHERE a = 1;
--#
-- source: suite/rpl/t/rpl_invisible_indexes_row.test:47
SELECT 1 AS not_using_index FROM performance_schema.global_status
WHERE variable_name = 'Replica_rows_last_search_algorithm_used'
AND variable_value <> 'INDEX_SCAN';
--#
-- source: suite/rpl/t/rpl_io_thd_blocked_show_slave_status.test:31
CALL mtr.add_suppression('coordinator and worker threads are stopped');
--#
-- source: suite/rpl/t/rpl_io_thd_blocked_show_slave_status.test:38
INSERT INTO t1 (c1) VALUES (2);
--#
-- source: suite/rpl/t/rpl_io_thd_blocked_show_slave_status.test:42
SET DEBUG_SYNC="now WAIT_FOR receiver_reached_pause_on_queue_event";
--#
-- source: suite/rpl/t/rpl_io_thd_blocked_show_slave_status.test:59
SET DEBUG_SYNC="now SIGNAL receiver_continue_queuing_event";
--#
-- source: suite/rpl/t/rpl_io_thd_wait_for_disk_space.test:37
CALL mtr.add_suppression("Disk is full writing");
--#
-- source: suite/rpl/t/rpl_io_thd_wait_for_disk_space.test:38
CALL mtr.add_suppression("Retry in 60 secs");
--#
-- source: suite/rpl/t/rpl_io_thd_wait_for_disk_space.test:39
CALL mtr.add_suppression("Relay log write failure");
--#
-- source: suite/rpl/t/rpl_io_thd_wait_for_disk_space.test:40
CALL mtr.add_suppression("Recovery from source pos");
--#
-- source: suite/rpl/t/rpl_io_thd_wait_for_disk_space.test:41
CALL mtr.add_suppression("Relay log recovery on channel with GTID_ONLY=1*");
--#
-- source: suite/rpl/t/rpl_io_thd_wait_for_disk_space.test:42
CALL mtr.add_suppression("Waiting until I/O thread .* finish writing to disk before stopping");
--#
-- source: suite/rpl/t/rpl_io_thd_wait_for_disk_space.test:85
SET DEBUG_SYNC="now WAIT_FOR reached_stopping_io_thread";
--#
-- source: suite/rpl/t/rpl_io_thd_wait_for_disk_space_stress.test:31
CALL mtr.add_suppression("Could not parse relay log event entry.");
--#
-- source: suite/rpl/t/rpl_io_thd_wait_for_disk_space_stress.test:32
CALL mtr.add_suppression("Turning logging off for the whole duration of the MySQL server process");
--#
-- source: suite/rpl/t/rpl_io_thd_wait_for_disk_space_stress.test:34
CALL mtr.add_suppression("Error reading relay log event for channel");
--#
-- source: suite/rpl/t/rpl_io_thd_wait_for_disk_space_stress.test:35
CALL mtr.add_suppression("next log error");
--#
-- source: suite/rpl/t/rpl_io_thd_wait_for_disk_space_stress.test:37
CALL mtr.add_suppression("Error writing source configuration");
--#
-- source: suite/rpl/t/rpl_io_thd_wait_for_disk_space_stress.test:38
CALL mtr.add_suppression("Failed to flush connection metadata repository");
--#
-- source: suite/rpl/t/rpl_ip_mix.test:55
CHANGE REPLICATION SOURCE TO SOURCE_HOST='127.0.0.1', SOURCE_USER='root';
--#
-- source: suite/rpl/t/rpl_jdv_crud.test:97
UPDATE p_dv1 SET data = '{
    "f4": 400,
    "_id": 2,
    "ChildNode": {
        "f1": 2,
        "f2": 400
    },
    "_metadata": {
        "etag": "aa5116936fc25283af51df31f4cbe0f7"
    }
}';
--#
-- source: suite/rpl/t/rpl_jdv_crud.test:196
assert(!`SELECT COUNT(*) FROM INFORMATION_SCHEMA.JSON_DUALITY_VIEWS`);
--#
-- source: suite/rpl/t/rpl_jdv_crud.test:197
assert(!`SELECT COUNT(*) FROM INFORMATION_SCHEMA.JSON_DUALITY_VIEW_TABLES`);
--#
-- source: suite/rpl/t/rpl_jdv_crud.test:198
assert(!`SELECT COUNT(*) FROM INFORMATION_SCHEMA.JSON_DUALITY_VIEW_COLUMNS`);
--#
-- source: suite/rpl/t/rpl_jdv_crud.test:199
assert(!`SELECT COUNT(*) FROM INFORMATION_SCHEMA.JSON_DUALITY_VIEW_LINKS`);
--#
-- source: suite/rpl/t/rpl_json.test:13
call mtr.add_suppression('.*Unsafe statement written to the binary log using statement format since BINLOG_FORMAT = STATEMENT.*');
--#
-- source: suite/rpl/t/rpl_json.test:27
CREATE TABLE t1 (i INT PRIMARY KEY, j JSON);
--#
-- source: suite/rpl/t/rpl_json.test:29
INSERT INTO t1 VALUES (1, '{"a": 2}');
--#
-- source: suite/rpl/t/rpl_json.test:30
INSERT INTO t1 VALUES (2, '[1,2]');
--#
-- source: suite/rpl/t/rpl_json.test:31
INSERT INTO t1 VALUES (3, '{"a":"b", "c":"d","ab":"abc", "bc": ["x", "y"]}');
--#
-- source: suite/rpl/t/rpl_json.test:32
INSERT INTO t1 VALUES (4, '["here", ["I", "am"], "!!!"]');
--#
-- source: suite/rpl/t/rpl_json.test:33
INSERT INTO t1 VALUES (5, '"scalar string"');
--#
-- source: suite/rpl/t/rpl_json.test:34
INSERT INTO t1 VALUES (6, 'true');
--#
-- source: suite/rpl/t/rpl_json.test:35
INSERT INTO t1 VALUES (7, 'false');
--#
-- source: suite/rpl/t/rpl_json.test:36
INSERT INTO t1 VALUES (8, 'null');
--#
-- source: suite/rpl/t/rpl_json.test:37
INSERT INTO t1 VALUES (9, '-1');
--#
-- source: suite/rpl/t/rpl_json.test:38
INSERT INTO t1 VALUES (10, CAST(CAST(1 AS UNSIGNED) AS JSON));
--#
-- source: suite/rpl/t/rpl_json.test:39
INSERT INTO t1 VALUES (11, '32767');
--#
-- source: suite/rpl/t/rpl_json.test:40
INSERT INTO t1 VALUES (12, '32768');
--#
-- source: suite/rpl/t/rpl_json.test:41
INSERT INTO t1 VALUES (13, '-32768');
--#
-- source: suite/rpl/t/rpl_json.test:42
INSERT INTO t1 VALUES (14, '-32769');
--#
-- source: suite/rpl/t/rpl_json.test:43
INSERT INTO t1 VALUES (15, '2147483647');
--#
-- source: suite/rpl/t/rpl_json.test:44
INSERT INTO t1 VALUES (16, '2147483648');
--#
-- source: suite/rpl/t/rpl_json.test:45
INSERT INTO t1 VALUES (17, '-2147483648');
--#
-- source: suite/rpl/t/rpl_json.test:46
INSERT INTO t1 VALUES (18, '-2147483649');
--#
-- source: suite/rpl/t/rpl_json.test:47
INSERT INTO t1 VALUES (19, '18446744073709551615');
--#
-- source: suite/rpl/t/rpl_json.test:48
INSERT INTO t1 VALUES (20, '18446744073709551616');
--#
-- source: suite/rpl/t/rpl_json.test:49
INSERT INTO t1 VALUES (21, '3.14');
--#
-- source: suite/rpl/t/rpl_json.test:50
INSERT INTO t1 VALUES (22, '{}');
--#
-- source: suite/rpl/t/rpl_json.test:51
INSERT INTO t1 VALUES (23, '[]');
--#
-- source: suite/rpl/t/rpl_json.test:52
INSERT INTO t1 VALUES (24, CAST(CAST('2015-01-15 23:24:25' AS DATETIME) AS JSON));
--#
-- source: suite/rpl/t/rpl_json.test:53
INSERT INTO t1 VALUES (25, CAST(CAST('23:24:25' AS TIME) AS JSON));
--#
-- source: suite/rpl/t/rpl_json.test:54
INSERT INTO t1 VALUES (26, CAST(CAST('2015-01-15' AS DATE) AS JSON));
--#
-- source: suite/rpl/t/rpl_json.test:56
INSERT INTO t1 VALUES (28, CAST(ST_GeomFromText('POINT(1 1)') AS JSON));
--#
-- source: suite/rpl/t/rpl_json.test:58
INSERT INTO t1 VALUES (30, CAST(x'cafebabe' AS JSON));
--#
-- source: suite/rpl/t/rpl_json.test:62
CREATE TABLE t2 (i INT PRIMARY KEY, j JSON);
--#
-- source: suite/rpl/t/rpl_json.test:64
SELECT *, JSON_TYPE(j) FROM t2 ORDER BY i;
--#
-- source: suite/rpl/t/rpl_json.test:67
CREATE TABLE t3 (i INT PRIMARY KEY, txt TEXT);
--#
-- source: suite/rpl/t/rpl_json.test:69
SELECT *, JSON_TYPE(txt) FROM t3 ORDER BY i;
--#
-- source: suite/rpl/t/rpl_json.test:72
CREATE TABLE t4 (i INT PRIMARY KEY, j JSON);
--#
-- source: suite/rpl/t/rpl_json.test:74
SELECT *, JSON_TYPE(j) FROM t4 ORDER BY i;
--#
-- source: suite/rpl/t/rpl_json.test:80
CREATE TABLE t5 (id INT PRIMARY KEY AUTO_INCREMENT, j JSON, x INT);
--#
-- source: suite/rpl/t/rpl_json.test:81
INSERT INTO t5(j) VALUES (NULL), (CAST(0 AS JSON)), (CAST(1 AS JSON)),
(CAST(2 AS JSON)), (CAST(3 AS JSON)), (CAST(3.14 AS JSON)), ('3.14'),
('"0"'), ('"1"'), ('"2"'), ('"3"'), ('true'), ('false'), ('"true"'),
('"false"'), ('null'), ('"null"'), (JSON_ARRAY(1, 2, 3)), ('"[1, 2, 3]"'),
(JSON_ARRAY(1.0e0, 2.0e0, 3.0e0)), (JSON_ARRAY(1, 2, 3.1)),
(JSON_OBJECT()), (JSON_OBJECT('a', 'b')), (JSON_OBJECT('a', 'c'));
--#
-- source: suite/rpl/t/rpl_json.test:87
SELECT * FROM t5 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:90
UPDATE t5 SET x = 1 WHERE j = 0;
--#
-- source: suite/rpl/t/rpl_json.test:91
SELECT * FROM t5 WHERE x = 1 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:94
UPDATE t5 SET x = 2 WHERE j = "0";
--#
-- source: suite/rpl/t/rpl_json.test:95
SELECT * FROM t5 WHERE x = 2 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:98
UPDATE t5 SET x = 3 WHERE j = true;
--#
-- source: suite/rpl/t/rpl_json.test:99
SELECT * FROM t5 WHERE x = 3 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:102
UPDATE t5 SET x = 4 WHERE j = false;
--#
-- source: suite/rpl/t/rpl_json.test:103
SELECT * FROM t5 WHERE x = 4 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:106
UPDATE t5 SET x = 5 WHERE j = 'true';
--#
-- source: suite/rpl/t/rpl_json.test:107
SELECT * FROM t5 WHERE x = 5 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:110
UPDATE t5 SET x = 6 WHERE j = 'false';
--#
-- source: suite/rpl/t/rpl_json.test:111
SELECT * FROM t5 WHERE x = 6 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:114
UPDATE t5 SET x = 7 WHERE j = '[1, 2, 3]';
--#
-- source: suite/rpl/t/rpl_json.test:115
SELECT * FROM t5 WHERE x = 7 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:118
UPDATE t5 SET x = 8 WHERE j = JSON_ARRAY(1, 2, 3);
--#
-- source: suite/rpl/t/rpl_json.test:119
SELECT * FROM t5 WHERE x = 8 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:122
UPDATE t5 SET x = 9 WHERE j = 3.14;
--#
-- source: suite/rpl/t/rpl_json.test:123
SELECT * FROM t5 WHERE x = 9 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:126
UPDATE t5 SET x = 10 WHERE j = '3.14';
--#
-- source: suite/rpl/t/rpl_json.test:127
SELECT * FROM t5 WHERE x = 10 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:130
UPDATE t5 SET x = 11 WHERE j = CAST('{"a":"b"}' AS JSON);
--#
-- source: suite/rpl/t/rpl_json.test:131
SELECT * FROM t5 WHERE x = 11 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:134
UPDATE t5 SET x = 12 WHERE JSON_EXTRACT(j, '$[0]') = 1;
--#
-- source: suite/rpl/t/rpl_json.test:135
SELECT * FROM t5 WHERE x = 12 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:138
UPDATE t5 SET x = 13 WHERE JSON_EXTRACT(j, '$[0]') = '1';
--#
-- source: suite/rpl/t/rpl_json.test:139
SELECT * FROM t5 WHERE x = 13 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:146
INSERT INTO t2 SELECT i, j FROM t1 ORDER BY j, i;
--#
-- source: suite/rpl/t/rpl_json.test:147
INSERT INTO t2 SELECT i + 100, j FROM t1 ORDER BY j DESC, i;
--#
-- source: suite/rpl/t/rpl_json.test:148
INSERT INTO t2 SELECT id + 200, j FROM t5 ORDER BY j, id;
--#
-- source: suite/rpl/t/rpl_json.test:149
INSERT INTO t2 SELECT id + 300, j FROM t5 ORDER BY j DESC, id;
--#
-- source: suite/rpl/t/rpl_json.test:156
ALTER TABLE t1 ADD COLUMN j2 JSON;
--#
-- source: suite/rpl/t/rpl_json.test:158
UPDATE t1 SET j2 = JSON_ARRAY(JSON_TYPE(j));
--#
-- source: suite/rpl/t/rpl_json.test:161
UPDATE t1 SET j2 = CAST(JSON_VALID(j) AS JSON);
--#
-- source: suite/rpl/t/rpl_json.test:164
UPDATE t1 SET j2 = JSON_KEYS(j);
--#
-- source: suite/rpl/t/rpl_json.test:167
UPDATE t1 SET j2 = JSON_ARRAY(j,j,j);
--#
-- source: suite/rpl/t/rpl_json.test:170
UPDATE t1 SET j2 = JSON_EXTRACT(j2, '$[1]');
--#
-- source: suite/rpl/t/rpl_json.test:173
UPDATE t1 SET j2 = JSON_REMOVE(j, '$[1]');
--#
-- source: suite/rpl/t/rpl_json.test:176
UPDATE t1 SET j2 = JSON_ARRAY_APPEND(j, '$[1]', 'abc');
--#
-- source: suite/rpl/t/rpl_json.test:179
UPDATE t1 SET j2 = JSON_SET(j, '$[1]', 'abc');
--#
-- source: suite/rpl/t/rpl_json.test:182
UPDATE t1 SET j2 = JSON_INSERT(j, '$[1]', 'abc');
--#
-- source: suite/rpl/t/rpl_json.test:185
UPDATE t1 SET j2 = JSON_REPLACE(j, '$[1]', 'abc');
--#
-- source: suite/rpl/t/rpl_json.test:188
UPDATE t1 SET j2 = JSON_MERGE_PATCH(j, '{"a": "patched", "c": null}');
--#
-- source: suite/rpl/t/rpl_json.test:191
UPDATE t1 SET j2 = JSON_MERGE_PRESERVE(j, j);
--#
-- source: suite/rpl/t/rpl_json.test:194
UPDATE t1 SET j2 = JSON_SEARCH(j, 'one', 'abc');
--#
-- source: suite/rpl/t/rpl_json.test:197
UPDATE t1 SET j2 = CAST(JSON_CONTAINS(j, '[1]') AS JSON);
--#
-- source: suite/rpl/t/rpl_json.test:200
UPDATE t1 SET j2 = CAST(JSON_CONTAINS_PATH(j, 'one', '$.a') AS JSON);
--#
-- source: suite/rpl/t/rpl_json.test:203
UPDATE t1 SET j2 = CAST(JSON_LENGTH(j) AS JSON);
--#
-- source: suite/rpl/t/rpl_json.test:206
UPDATE t1 SET j2 = CAST(JSON_DEPTH(j) AS JSON);
--#
-- source: suite/rpl/t/rpl_json.test:209
UPDATE t1 SET j2 = JSON_OBJECT('a', j, 'b', j);
--#
-- source: suite/rpl/t/rpl_json.test:212
UPDATE t1 SET j2 = JSON_ARRAY(JSON_UNQUOTE(j));
--#
-- source: suite/rpl/t/rpl_json.test:215
UPDATE t1 SET j2 = CAST(JSON_QUOTE(CAST(j AS CHAR)) AS JSON);
--#
-- source: suite/rpl/t/rpl_json.test:218
ALTER TABLE t1 ADD COLUMN j3 JSON AS (JSON_EXTRACT(j2, '$.abc'));
--#
-- source: suite/rpl/t/rpl_json.test:220
UPDATE t1 SET j2 = JSON_OBJECT('abc', j);
--#
-- source: suite/rpl/t/rpl_json.test:246
CREATE TABLE data_table (pkey INT PRIMARY KEY AUTO_INCREMENT,
                         txt TEXT, vcol VARCHAR(20), num INT,
                         gcol INT AS (num * 2) VIRTUAL);
--#
-- source: suite/rpl/t/rpl_json.test:250
CREATE TABLE json_data (nkey INT PRIMARY KEY AUTO_INCREMENT, jcol JSON);
--#
-- source: suite/rpl/t/rpl_json.test:253
INSERT INTO data_table(txt, vcol, num) VALUES ('ailemac', 'namor', 15),
                                              ('nielk', 'uciov', 12),
                                              ('nuicarc', 'ierdna', 13),
                                              ('ihcseruj', 'elisav', 14),
                                              ('qweasdas', 'jugcvb', 16);
--#
-- source: suite/rpl/t/rpl_json.test:260
INSERT INTO json_data(jcol) SELECT JSON_OBJECTAGG(pkey, gcol) FROM data_table;
--#
-- source: suite/rpl/t/rpl_json.test:261
INSERT INTO json_data(jcol) SELECT JSON_ARRAYAGG(txt) FROM data_table;
--#
-- source: suite/rpl/t/rpl_json.test:262
INSERT INTO json_data(jcol) SELECT JSON_ARRAYAGG(gcol) FROM data_table;
--#
-- source: suite/rpl/t/rpl_json.test:263
INSERT INTO json_data(jcol) SELECT JSON_OBJECTAGG(num , vcol) FROM data_table;
--#
-- source: suite/rpl/t/rpl_json.test:264
INSERT INTO json_data(jcol) SELECT JSON_OBJECTAGG(pkey , txt) FROM data_table;
--#
-- source: suite/rpl/t/rpl_json.test:265
INSERT INTO json_data(jcol) SELECT JSON_ARRAYAGG(pkey) FROM data_table;
--#
-- source: suite/rpl/t/rpl_json.test:273
SELECT * FROM json_data;
--#
-- source: suite/rpl/t/rpl_json.test:274
SELECT JSON_OBJECTAGG(t1.pkey, t2.jcol) FROM data_table AS t1, json_data AS t2
WHERE t2.nkey = 6;
--#
-- source: suite/rpl/t/rpl_json.test:276
SELECT JSON_ARRAYAGG(jcol) FROM json_data;
--#
-- source: suite/rpl/t/rpl_json.test:286
UPDATE json_data SET jcol= (SELECT JSON_ARRAYAGG(vcol) FROM data_table) WHERE nkey = 1;
--#
-- source: suite/rpl/t/rpl_json.test:292
SELECT * FROM json_data WHERE nkey = 1;
--#
-- source: suite/rpl/t/rpl_json.test:302
DELETE FROM json_data WHERE jcol  = (SELECT JSON_ARRAYAGG(pkey) FROM data_table);
--#
-- source: suite/rpl/t/rpl_json.test:316
DROP TABLE data_table;
--#
-- source: suite/rpl/t/rpl_json.test:317
DROP TABLE json_data;
--#
-- source: suite/rpl/t/rpl_json.test:329
CREATE TABLE data (pkey INT PRIMARY KEY AUTO_INCREMENT,
                         txt TEXT, vcol VARCHAR(20), num INT,
                         gcol INT AS (num * 2) VIRTUAL,
                         gcol2 JSON AS (JSON_PRETTY(JSON_OBJECT(num,gcol))));
--#
-- source: suite/rpl/t/rpl_json.test:334
CREATE TABLE json_data(pk INT PRIMARY KEY AUTO_INCREMENT, jcol TEXT, jgcol TEXT AS (JSON_PRETTY(jcol)));
--#
-- source: suite/rpl/t/rpl_json.test:337
INSERT INTO data (txt, vcol, num) VALUES ('abc', 'namotgr', 150),
                                         ('fwjh4', 'ucierov', 142),
                                         ('8942rhkjh', 'roiu3r', 913),
                                         ('imfmf', 'r3jr2', 15),
                                         ('32rj2jr', 'r2ihrhr', 32);
--#
-- source: suite/rpl/t/rpl_json.test:344
INSERT INTO json_data(jcol) SELECT JSON_PRETTY(JSON_OBJECTAGG(pkey, gcol)) FROM data;
--#
-- source: suite/rpl/t/rpl_json.test:345
INSERT INTO json_data(jcol) SELECT JSON_PRETTY(JSON_ARRAYAGG(txt)) FROM data;
--#
-- source: suite/rpl/t/rpl_json.test:346
INSERT INTO json_data(jcol) SELECT JSON_PRETTY(JSON_PRETTY(gcol2)) FROM data;
--#
-- source: suite/rpl/t/rpl_json.test:347
INSERT INTO json_data(jcol) SELECT JSON_PRETTY(JSON_OBJECT(num , vcol)) FROM data;
--#
-- source: suite/rpl/t/rpl_json.test:348
INSERT INTO json_data(jcol) SELECT JSON_PRETTY(JSON_OBJECTAGG(pkey , txt)) FROM data;
--#
-- source: suite/rpl/t/rpl_json.test:349
INSERT INTO json_data(jcol) SELECT JSON_PRETTY(JSON_ARRAY(gcol)) FROM data;
--#
-- source: suite/rpl/t/rpl_json.test:358
SELECT gcol2  FROM data;
--#
-- source: suite/rpl/t/rpl_json.test:371
UPDATE json_data SET jcol= (SELECT JSON_PRETTY(JSON_ARRAYAGG(gcol2)) FROM data) WHERE pk= 2;
--#
-- source: suite/rpl/t/rpl_json.test:372
UPDATE json_data SET jcol= (SELECT JSON_PRETTY(JSON_OBJECTAGG(pk,gcol)) FROM data) WHERE pk = 1;
--#
-- source: suite/rpl/t/rpl_json.test:389
DELETE FROM json_data WHERE JSON_PRETTY(jgcol)  = (SELECT JSON_PRETTY(JSON_OBJECTAGG(pkey,txt)) FROM data);
--#
-- source: suite/rpl/t/rpl_json.test:403
DROP TABLE data;
--#
-- source: suite/rpl/t/rpl_json.test:418
CREATE TABLE json_data(pk INT PRIMARY KEY AUTO_INCREMENT,
                       id INT,
                       jd JSON,
                       td TEXT,
                       gcol INT AS (JSON_STORAGE_SIZE(jd)),
                       gcol2 INT AS (JSON_STORAGE_FREE(jd)) VIRTUAL,
                       gcol3 JSON AS (JSON_ARRAY(id,jd,td,gcol,gcol2)),
                       gcol4 JSON AS (JSON_OBJECT(id,jd,gcol,td)) VIRTUAL);
--#
-- source: suite/rpl/t/rpl_json.test:429
INSERT INTO json_data(id,jd,td) VALUES(10, '{"a":1}', 'characters'),
                                      (20, '[10,20,30]', 'alphabet'),
                                      (30, '[{"a":"abc"},{"b":"abcd"}]', 'words'),
                                      (40, '{"key":["array", "of", "strings"]}', 'letters'),
                                      (50, '{"key":[{"key":"value"},{"key":"value2"}]}', 'strings');
--#
-- source: suite/rpl/t/rpl_json.test:450
UPDATE json_data SET jd = JSON_REPLACE(jd, '$[0].a',"a");
--#
-- source: suite/rpl/t/rpl_json.test:458
SELECT JSON_STORAGE_SIZE(gcol3), JSON_STORAGE_SIZE(gcol4) FROM json_data;
--#
-- source: suite/rpl/t/rpl_json.test:459
SELECT JSON_STORAGE_FREE(gcol3), JSON_STORAGE_FREE(gcol4) FROM json_data;
--#
-- source: suite/rpl/t/rpl_json.test:469
UPDATE json_data SET jd = JSON_SET(jd, '$.key[0]', "ar");
--#
-- source: suite/rpl/t/rpl_json.test:488
UPDATE json_data SET jd = JSON_REPLACE(jd, '$.key', "hello");
--#
-- source: suite/rpl/t/rpl_json.test:507
UPDATE json_data SET jd= JSON_SET(jd, '$.key', '["h","e","l","l","o"]');
--#
-- source: suite/rpl/t/rpl_json.test:520
CREATE VIEW json_data_view AS SELECT * FROM json_data;
--#
-- source: suite/rpl/t/rpl_json.test:521
UPDATE json_data_view SET jd = JSON_SET(jd, '$.key', '[]'),
                          jd = JSON_REMOVE(jd, '$[0].a');
--#
-- source: suite/rpl/t/rpl_json.test:541
DROP VIEW json_data_view;
--#
-- source: suite/rpl/t/rpl_json.test:555
CREATE TABLE json_data(pk INT PRIMARY KEY AUTO_INCREMENT,
                       id INT,
                       jd JSON,
                       td TEXT,
                       gcol JSON AS (JSON_EXTRACT(jd, '$[last -2 to last]')) VIRTUAL,
                       gcol2 VARCHAR(100) AS (JSON_EXTRACT(td, '$[0 to 3]')) STORED,
                       gcol3 JSON AS (JSON_EXTRACT(JSON_ARRAY(id,jd,td,gcol,gcol2),
                                                   '$[2][last -3 to last -1]')) VIRTUAL,
                       gcol4 JSON AS (JSON_EXTRACT(JSON_OBJECT(id,jd,gcol,td),
                                                   '$.id[0 to last]')) STORED,
                       key(gcol2));
--#
-- source: suite/rpl/t/rpl_json.test:569
INSERT INTO json_data(id,jd,td) VALUES(10, '["abc", "def", "ghi", "jkl", "mno"]',
                                           '["pqr", "stu", "vwx", "xyz"]'),
                                      (20, '[10, 20, 30, 40, 50]',
                                           '["alpha", "beta", "gamma", "delta"]'),
                                      (30, '["z", "y", "x", "w", "v"]',
                                           '["Bengaluru", "Mysuru", "Davangere", "Belagaum"]'),
                                      (40, '["array", "of", "strings", "and", "more"]',
                                           '[2, 3, 5, 7]'),
                                      (50, '[{"key":[{"key":"value"},{"key":"value2"}]},
                                             {"key":[{"key":"value3"},{"key":"value4"}]}]',
                                           '["N", "U", "L", "L"]');
--#
-- source: suite/rpl/t/rpl_json.test:596
UPDATE json_data SET jd = JSON_SET(jd, '$[1]', "replaced") WHERE
JSON_CONTAINS(JSON_EXTRACT(jd, '$[0 to last]'), '[10, 20, 30, 40, 50]');
--#
-- source: suite/rpl/t/rpl_json.test:605
SELECT JSON_EXTRACT(td, '$[0 to last]') FROM json_data;
--#
-- source: suite/rpl/t/rpl_json.test:625
CREATE TABLE json_data(pk INT PRIMARY KEY AUTO_INCREMENT,
                       id INT,
                       jd JSON,
                       td TEXT,
                       gcol VARCHAR(30) AS (JSON_EXTRACT(JSON_MERGE_PATCH(jd,JSON_OBJECT(id,td)), '$.a')) VIRTUAL,
                       KEY(gcol));
--#
-- source: suite/rpl/t/rpl_json.test:634
INSERT INTO json_data(id,jd,td) VALUES(10,'["a","b","c","d","e"]', "pink"),
                                      (20,'{"a":[1,2,6,7,9]}', "floyd"),
                                      (30,'{"a":["ears","nose","eyes"]}', "megadeth"),
                                      (40,'[null,null,"null",0,1]', "def"),
                                      (50,'{"a":null}', "leppard");
--#
-- source: suite/rpl/t/rpl_json.test:655
CREATE TABLE json_data2(field1 JSON);
--#
-- source: suite/rpl/t/rpl_json.test:656
INSERT INTO json_data2
SELECT JSON_MERGE_PATCH(JSON_ARRAYAGG(jd), JSON_OBJECTAGG(pk, jd))
FROM json_data;
--#
-- source: suite/rpl/t/rpl_json.test:660
CREATE TABLE json_data3(field1 JSON);
--#
-- source: suite/rpl/t/rpl_json.test:661
INSERT INTO json_data3
SELECT JSON_MERGE_PATCH(JSON_OBJECTAGG(id, gcol), JSON_ARRAYAGG(td))
FROM json_data;
--#
-- source: suite/rpl/t/rpl_json.test:665
CREATE TABLE json_data4(field1 JSON);
--#
-- source: suite/rpl/t/rpl_json.test:666
INSERT INTO json_data4
SELECT JSON_MERGE_PATCH(JSON_OBJECT(id, jd), JSON_ARRAY(gcol))
FROM json_data;
--#
-- source: suite/rpl/t/rpl_json.test:675
SELECT * FROM json_data2;
--#
-- source: suite/rpl/t/rpl_json.test:676
SELECT * FROM json_data3;
--#
-- source: suite/rpl/t/rpl_json.test:677
SELECT * FROM json_data4;
--#
-- source: suite/rpl/t/rpl_json.test:679
SELECT JSON_MERGE_PATCH(t1.field1, t2.field1) FROM json_data2 as t1, json_data3 as t2;
--#
-- source: suite/rpl/t/rpl_json.test:682
SELECT JSON_MERGE_PRESERVE(t1.field1, t2.field1) FROM json_data3 as t1, json_data4 as t2;
--#
-- source: suite/rpl/t/rpl_json.test:689
UPDATE json_data SET jd = JSON_SET(jd, '$[1]', JSON_MERGE_PATCH(JSON_ARRAY(pk),JSON_ARRAY(td))) WHERE id IN (10,40);
--#
-- source: suite/rpl/t/rpl_json.test:706
DROP TABLE json_data, json_data2, json_data3, json_data4;
--#
-- source: suite/rpl/t/rpl_json.test:718
CREATE TABLE json_data(j json);
--#
-- source: suite/rpl/t/rpl_json.test:719
INSERT INTO json_data VALUES('{"a":1, "b":"trucks", "c":[1,2,3], "d":"taste", "e":"93-01-01", "f":"03:48:07"}');
--#
-- source: suite/rpl/t/rpl_json.test:720
INSERT INTO json_data VALUES('{"a":2, "b":"rickshaws", "c":{"key":"value"}, "d":"smell" , "e":"12-11-12", "f":"09:09:10"}');
--#
-- source: suite/rpl/t/rpl_json.test:721
INSERT INTO json_data VALUES('{"a":3, "b":"cars", "c":["a","b","c","d"], "d":"sight", "e":"01-01-01", "f":"05:18:12"}');
--#
-- source: suite/rpl/t/rpl_json.test:722
INSERT INTO json_data VALUES('{"a":4, "b":"bikes", "c":{"a":[1,2]}, "d":"hearing", "e":"98-05-06", "f":"00:00:00" }');
--#
-- source: suite/rpl/t/rpl_json.test:723
INSERT INTO json_data VALUES('{"a":5, "b":"mopeds", "c":["one", "two", "three"], "d":"touch", "e":"56-12-07", "f":"12:12:12"}');
--#
-- source: suite/rpl/t/rpl_json.test:725
CREATE TABLE data(i INT, v VARCHAR(10), j JSON, b BLOB, d DATE, t TIME, n JSON);
--#
-- source: suite/rpl/t/rpl_json.test:733
SELECT * FROM data;
--#
-- source: suite/rpl/t/rpl_json.test:752
SELECT j,v FROM data;
--#
-- source: suite/rpl/t/rpl_json.test:779
DROP TABLE data,json_data;
--#
-- source: suite/rpl/t/rpl_json.test:796
SET SQL_LOG_BIN = 0;
--#
-- source: suite/rpl/t/rpl_json.test:797
INSERT INTO t VALUES ('["abc", "abcdefghij"]');
--#
-- source: suite/rpl/t/rpl_json.test:798
UPDATE t SET j = JSON_SET(j, '$[0]', 'a');
--#
-- source: suite/rpl/t/rpl_json.test:799
SET SQL_LOG_BIN = 1;
--#
-- source: suite/rpl/t/rpl_json.test:800
SELECT j, JSON_STORAGE_SIZE(j), JSON_STORAGE_FREE(j) FROM t;
--#
-- source: suite/rpl/t/rpl_json.test:802
INSERT INTO t VALUES ('["a", "abcdefghij"]');
--#
-- source: suite/rpl/t/rpl_killed_ddl.test:46
DROP DATABASE IF EXISTS d1;
--#
-- source: suite/rpl/t/rpl_killed_ddl.test:47
DROP DATABASE IF EXISTS d2;
--#
-- source: suite/rpl/t/rpl_killed_ddl.test:48
DROP DATABASE IF EXISTS d3;
--#
-- source: suite/rpl/t/rpl_killed_ddl.test:49
DROP DATABASE IF EXISTS d4;
--#
-- source: suite/rpl/t/rpl_killed_ddl.test:51
DROP EVENT IF EXISTS e2;
--#
-- source: suite/rpl/t/rpl_killed_ddl.test:52
DROP EVENT IF EXISTS e3;
--#
-- source: suite/rpl/t/rpl_killed_ddl.test:53
DROP EVENT IF EXISTS e4;
--#
-- source: suite/rpl/t/rpl_killed_ddl.test:57
DROP FUNCTION IF EXISTS f4;
--#
-- source: suite/rpl/t/rpl_killed_ddl.test:69
DROP PROCEDURE IF EXISTS p4;
--#
-- source: suite/rpl/t/rpl_killed_ddl.test:72
DROP TRIGGER IF EXISTS tr3;
--#
-- source: suite/rpl/t/rpl_killed_ddl.test:73
DROP TRIGGER IF EXISTS tr4;
--#
-- source: suite/rpl/t/rpl_killed_ddl.test:78
CREATE EVENT e1
  ON SCHEDULE AT CURRENT_TIMESTAMP + INTERVAL 1 DAY
  DO INSERT INTO test.t1 VALUES (1);
--#
-- source: suite/rpl/t/rpl_killed_ddl.test:82
CREATE FUNCTION f1 () RETURNS INT DETERMINISTIC
    RETURN 1;
--#
-- source: suite/rpl/t/rpl_killed_ddl.test:86
CREATE PROCEDURE p1 (OUT rownum INT)
    BEGIN
        SELECT COUNT(*) INTO rownum FROM t1;
    END;
    //
DELIMITER ;//

CREATE SERVER s1
FOREIGN DATA WRAPPER mysql
OPTIONS (USER 'user1', HOST '192.168.1.106', DATABASE 'test');

CREATE TABLE t1 (a int);
CREATE TABLE t3 (a int);

DELIMITER;
--#
-- source: suite/rpl/t/rpl_late_abort.test:44
SELECT c1 FROM t1 WHERE c1=0 FOR UPDATE;
--#
-- source: suite/rpl/t/rpl_late_abort.test:45
SET DEBUG_SYNC='trx_commit_for_mysql_checks_for_aborted WAIT_FOR waiting1';
--#
-- source: suite/rpl/t/rpl_lcase_tblnames_rewrite_db.test:25
CREATE DATABASE B37656;
--#
-- source: suite/rpl/t/rpl_lcase_tblnames_rewrite_db.test:29
CREATE DATABASE BUG37656;
--#
-- source: suite/rpl/t/rpl_lcase_tblnames_rewrite_db.test:32
SHOW DATABASES LIKE '%37656';
--#
-- source: suite/rpl/t/rpl_lcase_tblnames_rewrite_db.test:35
USE B37656;
--#
-- source: suite/rpl/t/rpl_lcase_tblnames_rewrite_db.test:36
CREATE TABLE T1 (a int);
--#
-- source: suite/rpl/t/rpl_lcase_tblnames_rewrite_db.test:46
use bug37656;
--#
-- source: suite/rpl/t/rpl_lcase_tblnames_rewrite_db.test:57
DROP DATABASE B37656;
--#
-- source: suite/rpl/t/rpl_lcase_tblnames_rewrite_db.test:62
CALL mtr.add_suppression("The source\'s UUID has changed.*");
--#
-- source: suite/rpl/t/rpl_lcase_tblnames_rewrite_db.test:63
DROP DATABASE BUG37656;
--#
-- source: suite/rpl/t/rpl_loaddata_charset.test:12
create table t1 (a varchar(10) character set utf8mb3);
--#
-- source: suite/rpl/t/rpl_loaddata_charset.test:14
set @@character_set_database=koi8r;
--#
-- source: suite/rpl/t/rpl_loaddata_charset.test:16
set @@character_set_database=latin1;
--#
-- source: suite/rpl/t/rpl_loaddata_charset.test:22
set @@character_set_database=DEFAULT;
--#
-- source: suite/rpl/t/rpl_loaddata_m.test:20
CREATE TABLE t1(a INT, b INT, UNIQUE(b));
--#
-- source: suite/rpl/t/rpl_loaddata_m.test:29
SELECT COUNT(*) FROM mysqltest.t1;
--#
-- source: suite/rpl/t/rpl_loaddata_map.test:31
SET @@sql_log_bin= 0;
--#
-- source: suite/rpl/t/rpl_loaddata_map.test:34
create table t1 (id int not null primary key auto_increment);
--#
-- source: suite/rpl/t/rpl_loaddata_map.test:44
SET @@sql_log_bin= 1;
--#
-- source: suite/rpl/t/rpl_loaddata_map.test:49
create table t2 (id int not null primary key auto_increment);
--#
-- source: suite/rpl/t/rpl_loaddata_map.test:51
select @@session.read_buffer_size - @@session.max_allowed_packet > 0 ;
--#
-- source: suite/rpl/t/rpl_loaddata_simple.test:4
CREATE TABLE t1 (word CHAR(20) NOT NULL);
--#
-- source: suite/rpl/t/rpl_loaddata_special_character.test:18
INSERT INTO t1 VALUES(1, 1), (2, 2);
--#
-- source: suite/rpl/t/rpl_loaddata_special_character.test:24
FIELDS TERMINATED BY '\b' ENCLOSED BY '\0'
     LINES TERMINATED BY '\n\r';
--#
-- source: suite/rpl/t/rpl_loaddata_symlink.test:12
create table t1(a int not null auto_increment, b int, primary key(a) );
--#
-- source: suite/rpl/t/rpl_loadfile.test:75
CREATE TABLE t1 (t text);
--#
-- source: suite/rpl/t/rpl_locale.test:9
create table t1 (s1 char(10));
--#
-- source: suite/rpl/t/rpl_locale.test:10
set lc_time_names= 'de_DE';
--#
-- source: suite/rpl/t/rpl_locale.test:11
insert into t1 values (date_format('2001-01-01','%W'));
--#
-- source: suite/rpl/t/rpl_locale.test:12
set lc_time_names= 'en_US';
--#
-- source: suite/rpl/t/rpl_lock_backup_binary_and_relay_logs.test:30
CALL mtr.add_suppression("\\[Warning\\] .* was not purged because it was being "
"read by thread");
--#
-- source: suite/rpl/t/rpl_lock_backup_binary_and_relay_logs.test:40
SET @saved_binlog_expire_logs_seconds= @@GLOBAL.binlog_expire_logs_seconds;
--#
-- source: suite/rpl/t/rpl_lock_backup_binary_and_relay_logs.test:54
FLUSH LOCAL LOGS;
--#
-- source: suite/rpl/t/rpl_log_info_repository_persistence_require_row.test:60
CREATE USER 'replication_applier'@'localhost' IDENTIFIED BY 'password';
--#
-- source: suite/rpl/t/rpl_log_info_repository_persistence_require_row.test:61
GRANT REPLICATION_APPLIER ON * . * TO 'replication_applier'@'localhost';
--#
-- source: suite/rpl/t/rpl_long_invoker_hostname.test:23
CREATE TABLE t1(counter INT);
--#
-- source: suite/rpl/t/rpl_long_invoker_hostname.test:29
GRANT SELECT, INSERT ON test.t1 TO 'luis'@'localhost';
--#
-- source: suite/rpl/t/rpl_long_invoker_hostname.test:44
DROP USER 'luis'@'localhost';
--#
-- source: suite/rpl/t/rpl_lost_events_on_rotate.test:37
SET DEBUG_SYNC= 'now SIGNAL signal.rotate_finished';
--#
-- source: suite/rpl/t/rpl_many_optimize.test:6
create table t1 (a int not null auto_increment primary key, b int, key(b));
--#
-- source: suite/rpl/t/rpl_many_optimize.test:7
INSERT INTO t1 (a) VALUES (1),(2);
--#
-- source: suite/rpl/t/rpl_master_connection.test:32
SELECT user, plugin FROM mysql.user WHERE user NOT IN ('root', 'mysql.sys','mysql.session', 'mysql.infoschema');
--#
-- source: suite/rpl/t/rpl_master_connection.test:44
GRANT PROXY ON proxy_user_p to plug_user_p;
--#
-- source: suite/rpl/t/rpl_master_connection.test:45
GRANT PROXY ON proxy_user_wp to plug_user_wp;
--#
-- source: suite/rpl/t/rpl_master_connection.test:46
GRANT REPLICATION SLAVE ON *.* TO proxy_user_p;
--#
-- source: suite/rpl/t/rpl_master_connection.test:47
GRANT REPLICATION SLAVE ON *.* TO proxy_user_wp;
--#
-- source: suite/rpl/t/rpl_master_connection.test:48
GRANT REPLICATION SLAVE ON *.* TO regular_user_p;
--#
-- source: suite/rpl/t/rpl_master_connection.test:49
GRANT REPLICATION SLAVE ON *.* TO regular_user_wp;
--#
-- source: suite/rpl/t/rpl_master_connection.test:66
CHANGE REPLICATION SOURCE TO SOURCE_USER= 'DOES NOT EXIST', SOURCE_PASSWORD = 'DOES NOT EXIST', SOURCE_SSL = 1;
--#
-- source: suite/rpl/t/rpl_master_connection.test:121
CHANGE REPLICATION SOURCE TO SOURCE_USER= 'DOES NOT EXIST', SOURCE_PASSWORD = 'DOES NOT EXIST';
--#
-- source: suite/rpl/t/rpl_master_connection.test:272
CHANGE REPLICATION SOURCE TO SOURCE_USER= 'plug_user_p', SOURCE_PASSWORD= 'proxy_user_p', SOURCE_SSL = 1;
--#
-- source: suite/rpl/t/rpl_master_connection.test:281
CHANGE REPLICATION SOURCE TO SOURCE_USER= 'plug_user_wp', SOURCE_PASSWORD= 'proxy_user_wp';
--#
-- source: suite/rpl/t/rpl_master_connection.test:290
CREATE USER 'ssl_user' IDENTIFIED BY '' REQUIRE SSL;
--#
-- source: suite/rpl/t/rpl_master_connection.test:291
GRANT ALL ON *.* TO ssl_user;
--#
-- source: suite/rpl/t/rpl_master_connection.test:297
CHANGE REPLICATION SOURCE TO SOURCE_USER= 'root', SOURCE_PASSWORD = '' , SOURCE_SSL = 0;
--#
-- source: suite/rpl/t/rpl_master_connection.test:317
START REPLICA PASSWORD='secret';
--#
-- source: suite/rpl/t/rpl_master_connection.test:324
START REPLICA USER='root' PASSWORD='secret';
--#
-- source: suite/rpl/t/rpl_master_connection.test:394
CHANGE REPLICATION SOURCE TO SOURCE_SSL=1;
--#
-- source: suite/rpl/t/rpl_master_connection.test:404
DROP USER plug_user_p, plug_user_wp, regular_user_p, regular_user_wp, proxy_user_p, proxy_user_wp;
--#
-- source: suite/rpl/t/rpl_master_connection.test:408
DROP USER ssl_user;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:21
CREATE TABLE logtbl (sect INT, test INT, count INT);
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:24
INSERT INTO t1 SELECT 2*a+3 FROM t1;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:41
CREATE PROCEDURE just_log(sect INT, test INT) BEGIN
  INSERT INTO logtbl VALUES (sect,test,FOUND_ROWS());
END;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:49
SELECT SQL_CALC_FOUND_ROWS * FROM t1 WHERE a > 5 ORDER BY a LIMIT 1;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:50
CALL just_log(1,1);
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:55
CALL just_log(1,2);
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:60
SELECT SQL_CALC_FOUND_ROWS * FROM t1 WHERE a < 5 ORDER BY a LIMIT 1;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:61
CALL just_log(1,3);
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:67
CALL just_log(1,4);
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:71
SELECT * FROM logtbl WHERE sect = 1 ORDER BY sect,test;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:91
SELECT log_rows(2,1), log_rows(2,2);
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:98
CREATE TRIGGER t2_tr BEFORE INSERT ON t2 FOR EACH ROW
BEGIN
  INSERT INTO logtbl VALUES (NEW.a, NEW.b, FOUND_ROWS());
END;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:105
INSERT INTO t2 VALUES (2,3), (2,4);
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:109
DROP TRIGGER t2_tr;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:120
INSERT INTO t2 VALUES (2,5), (2,6);
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:135
CREATE PROCEDURE log_me(sect INT, test INT)
BEGIN
  CALL log_me_inner(sect,test);
END;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:142
CREATE TRIGGER t2_tr BEFORE INSERT ON t2 FOR EACH ROW
BEGIN
  CALL log_me(NEW.a, NEW.b);
END;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:151
SELECT * FROM logtbl WHERE sect = 2 ORDER BY sect,test;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:156
DROP TABLE t1, t2, logtbl;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:157
DROP PROCEDURE just_log;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:158
DROP PROCEDURE log_me;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:159
DROP PROCEDURE log_me_inner;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:160
DROP FUNCTION log_rows;
--#
-- source: suite/rpl/t/rpl_mix_missing_data_on_slave.test:45
CREATE TABLE `t1` (
  `id` bigint unsigned NOT NULL auto_increment,
  `val` varchar(255),
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/rpl/t/rpl_mix_missing_data_on_slave.test:51
INSERT INTO t1 (val) VALUES (REPEAT('a', 255));
--#
-- source: suite/rpl/t/rpl_mix_missing_data_on_slave.test:52
INSERT INTO t1 (val) SELECT val FROM t1;
--#
-- source: suite/rpl/t/rpl_mix_row_default_as_expr_alter.test:28
CREATE TABLE t1 (z VARCHAR(36));
--#
-- source: suite/rpl/t/rpl_mix_row_default_as_expr_alter.test:30
ALTER TABLE t1 ADD COLUMN a char(36) DEFAULT (PI());
--#
-- source: suite/rpl/t/rpl_mix_row_default_as_expr_alter.test:32
ALTER TABLE t1 ADD COLUMN b char(36) DEFAULT (RAND());
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:43
DROP TABLE IF EXISTS t1,t2,t3,t4,t5,t6,t7,t8;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:44
CREATE TABLE t1 (`bit_key` bit, `bit` bit, key (`bit_key` )) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:45
CREATE TABLE t2 (`bit_key` bit(4), `bit` bit, key (`bit_key` )) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:46
CREATE TABLE t3 (`bit_key` bit(7), `bit` bit, key (`bit_key` )) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:47
CREATE TABLE t4 (`bit_key` bit(8), `bit` bit, key (`bit_key` )) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:48
CREATE TABLE t5 (`bit_key` bit(9), `bit` bit, key (`bit_key` )) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:49
CREATE TABLE t6 (`bit_key` bit(14), `bit` bit, key (`bit_key` )) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:50
CREATE TABLE t7 (`bit_key` bit(15), `bit` bit, key (`bit_key` )) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:51
CREATE TABLE t8 (`bit_key` bit(16), `bit` bit, key (`bit_key` )) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:54
INSERT INTO `t1` ( `bit` ) VALUES ( 0 );
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:55
DELETE FROM `t1` WHERE `bit` < 2 LIMIT 4;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:57
INSERT INTO `t2` ( `bit` ) VALUES ( 0 );
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:58
DELETE FROM `t2` WHERE `bit` < 2 LIMIT 4;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:60
INSERT INTO `t3` ( `bit` ) VALUES ( 0 );
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:61
DELETE FROM `t3` WHERE `bit` < 2 LIMIT 4;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:63
INSERT INTO `t4` ( `bit` ) VALUES ( 0 );
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:64
DELETE FROM `t4` WHERE `bit` < 2 LIMIT 4;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:66
INSERT INTO `t5` ( `bit` ) VALUES ( 0 );
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:67
DELETE FROM `t5` WHERE `bit` < 2 LIMIT 4;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:69
INSERT INTO `t6` ( `bit` ) VALUES ( 0 );
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:70
DELETE FROM `t6` WHERE `bit` < 2 LIMIT 4;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:72
INSERT INTO `t7` ( `bit` ) VALUES ( 0 );
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:73
DELETE FROM `t7` WHERE `bit` < 2 LIMIT 4;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:75
INSERT INTO `t8` ( `bit` ) VALUES ( 0 );
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:76
DELETE FROM `t8` WHERE `bit` < 2 LIMIT 4;
--#
-- source: suite/rpl/t/rpl_msr_running_applier_prevents_switch_global_binlog_format.test:36
set @saved_binlog_format=@@global.binlog_format;
--#
-- source: suite/rpl/t/rpl_msr_running_applier_prevents_switch_global_binlog_format.test:44
SET @@persist.binlog_format=STATEMENT;
--#
-- source: suite/rpl/t/rpl_msr_temp_table_prevents_switch_global_binlog_format.test:82
CREATE TEMPORARY TABLE temp1(a INT);
--#
-- source: suite/rpl/t/rpl_mta_rows_query_event_double_free.test:40
SET SESSION binlog_rows_query_log_events = ON;
--#
-- source: suite/rpl/t/rpl_mta_rows_query_event_double_free.test:60
SET DEBUG_SYNC = "now WAIT_FOR end_retries_on_rows_query_event_apply";
--#
-- source: suite/rpl/t/rpl_mts_delete_file_event.test:27
CREATE TABLE t1 (c1 INT KEY) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:19
CALL mtr.add_suppression('The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.');
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:22
SET @save_innodb_lock_wait_timeout = @@GLOBAL.innodb_lock_wait_timeout;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:33
CREATE TABLE parent (a INT NOT NULL PRIMARY KEY, b VARCHAR(50));
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:34
CREATE TABLE child ( a INT NOT NULL PRIMARY KEY, b INT,
  FOREIGN KEY(a) REFERENCES parent (a) ON DELETE RESTRICT);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:37
INSERT INTO parent VALUES (1, 'a1');
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:38
INSERT INTO parent VALUES (2, 'a2');
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:39
INSERT INTO parent VALUES (3, 'a3');
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:40
INSERT INTO parent VALUES (4, 'a4');
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:42
INSERT INTO child VALUES (1,1);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:43
INSERT INTO child VALUES (2,1);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:44
INSERT INTO child VALUES (3,1);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:45
INSERT INTO child VALUES (4,1);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:55
DELETE FROM child WHERE a=3;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:59
DELETE FROM parent WHERE a=3;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_assertion_failure.test:60
SET @saved_innodb_lock_wait_timeout = @@GLOBAL.innodb_lock_wait_timeout;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_assertion_failure.test:89
SET debug = '+d,set_commit_parent_100';
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_assertion_failure.test:92
SET debug = '-d,set_commit_parent_100';
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_assertion_failure.test:99
SET debug = '+d,logical_clock_step_2';
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_assertion_failure.test:101
SET debug = '-d,logical_clock_step_2';
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_assertion_failure.test:135
SET debug_sync='now SIGNAL worker_continue';
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_assertion_failure.test:144
SET debug_sync='now SIGNAL coordinator_continue';
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_crash.test:13
CREATE TABLE t1(c1 INT PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_crash.test:14
CREATE TABLE t2(c1 INT PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_crash.test:19
SET @save_debug = @@GLOBAL.debug;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_crash.test:25
INSERT INTO t2 VALUES(99);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_crash.test:52
CALL mtr.add_suppression("Worker . Failed executing transaction.*");
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_crash.test:53
CALL mtr.add_suppression(".*coordinator and worker threads are stopped.*");
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:17
CREATE TABLE t1 (a int primary key) engine=innodb;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:18
CREATE TABLE t2 (a int primary key) engine=innodb;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:19
CREATE TABLE t3 (a int primary key) engine=innodb;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:20
CREATE TABLE t4 (a int primary key) engine=innodb;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:42
INSERT INTO t1 values (0);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:47
UPDATE t2 SET a= a+1 WHERE a=3;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:52
INSERT INTO t3 values (1),(2),(3);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:53
UPDATE t3 SET a= a+1 WHERE a=3;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:58
INSERT INTO t4 values (1),(2),(3);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:59
UPDATE t4 SET a= a+1 WHERE a=3;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:65
UPDATE t1 SET a= a+1 WHERE a=3;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:79
INSERT INTO t1 (a) VALUES (4);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:80
INSERT INTO t2 (a) VALUES (4);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:81
INSERT INTO t3 (a) VALUES (4);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:82
INSERT INTO t4 (a) VALUES (4);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:95
START REPLICA UNTIL SQL_AFTER_MTS_GAPS;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_timestamping.test:46
INSERT INTO t1 SET a=2;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_timestamping.test:50
INSERT INTO t1 SET a=3;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_timestamping.test:124
SET @@session.debug ='+d,feign_commit_parent';
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_timestamping.test:125
INSERT INTO t1 SET a=0;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_timestamping.test:126
SET @@session.debug ='-d,feign_commit_parent';
--#
-- source: suite/rpl/t/rpl_mts_pending_max.test:46
SET @save_replica_preserve_commit_order= @@GLOBAL.replica_preserve_commit_order;
--#
-- source: suite/rpl/t/rpl_mts_pending_max.test:65
CREATE TABLE db1.t (c1 INT PRIMARY KEY, a TEXT) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_mts_pending_max.test:66
CREATE TABLE db2.t (c1 INT PRIMARY KEY, a TEXT) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order.test:29
SET @gtid_set_before_insert = @@GLOBAL.gtid_executed;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order.test:93
CREATE TABLE t1 (a INT, id INT AUTO_INCREMENT KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order.test:117
SELECT * FROM t1 WHERE id <> a;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:32
INSERT INTO t1 VALUES(1, NULL),(2, 2), (3, NULL), (4, 4), (5, NULL), (6, 6);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:36
SET @saved_replica_parallel_workers = @@GLOBAL.replica_parallel_workers;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:37
SET @saved_replica_preserve_commit_order = @@GLOBAL.replica_preserve_commit_order;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:39
SET @saved_replica_transaction_retries = @@GLOBAL.replica_transaction_retries;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:60
INSERT INTO t1 VALUES(11, NULL);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:61
DELETE   FROM t1 WHERE c2 <= 3;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:66
INSERT INTO t1 VALUES(11, 11);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:96
INSERT INTO t1 VALUES(20, NULL);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:100
INSERT INTO t1 VALUES(21, NULL);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:103
INSERT INTO t1 VALUES(22, 22);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:105
INSERT INTO t1 VALUES(23, 23);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:106
INSERT INTO t1 VALUES(24, 24);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:107
INSERT INTO t1 VALUES(25, 25);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:113
INSERT INTO t1 VALUES(21, 21);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:150
INSERT INTO t1 VALUES(1, NULL),(2, 2), (3, NULL), (4, 4), (5, NULL), (32, 32);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:160
INSERT INTO t1 VALUES(30, NULL);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:165
INSERT INTO t1 VALUES(31, NULL);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:166
INSERT INTO t1 VALUES(33, NULL);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:173
INSERT INTO t1 VALUES(31, 31);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:179
INSERT INTO t1 VALUES(33, 33);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:212
CALL mtr.add_suppression(".*Unsafe statement written to the binary log using statement format since BINLOG_FORMAT = STATEMENT.*");
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:216
CREATE TABLE t2(database_name VARCHAR(200), table_name VARCHAR(200));
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:217
INSERT INTO t2 SELECT database_name, table_name FROM mysql.innodb_table_stats;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:220
CALL mtr.add_suppression(".* Cannot save table statistics for table.*");
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:256
INSERT INTO t1 VALUES(50, 50);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:261
INSERT INTO t1 VALUES(51, NULL);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:263
INSERT INTO t1 VALUES(52, 52);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:265
INSERT INTO t1 VALUES(53, 53);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:266
INSERT INTO t1 VALUES(54, 54);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:267
INSERT INTO t1 VALUES(55, 55);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:273
INSERT INTO t1 VALUES(51, 51);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock_error.test:69
call mtr.add_suppression("Worker .* failed executing transaction");
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock_error.test:83
INSERT INTO t1 VALUES(1, 1),(2, 2);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock_error.test:97
INSERT INTO t1 VALUES(3, 1);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock_error.test:103
DELETE   FROM t1 WHERE c2 <= 1;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock_error.test:104
INSERT INTO t2 values(1);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock_error.test:114
INSERT INTO t1 VALUES(3, 3);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock_error.test:152
SET debug_sync = "now WAIT_FOR reported_deadlock";
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:9
CALL mtr.add_suppression(".*replica coordinator and worker threads are stopped.*");
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:10
CALL mtr.add_suppression("Could not execute Write_rows event on table test.*");
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:11
CALL mtr.add_suppression("Worker .* failed executing transaction");
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:12
CALL mtr.add_suppression("Replica worker has stopped since one or more of the
  previous worker(s) have encountered an error and replica-preserve-commit-order
  is enabled.*");
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:19
CREATE TABLE t_w1 (c1 int PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:20
CREATE TABLE t_w2 (c1 int PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:21
CREATE TABLE t_w3 (c1 int PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:22
CREATE TABLE t_w4 (c1 int PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:26
INSERT INTO t_w2 VALUES(1);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:28
LOCK TABLES t_w1 WRITE, t_w2 WRITE, t_w3 WRITE, t_w4 WRITE;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:33
INSERT INTO t_w1 VALUES(1);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:34
INSERT INTO t_w1 VALUES(2);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:35
INSERT INTO t_w1 VALUES(3);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:36
INSERT INTO t_w1 VALUES(4);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:37
INSERT INTO t_w1 VALUES(5);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:42
INSERT INTO t_w2 VALUES(2);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:46
INSERT INTO t_w3 VALUES(1);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:47
INSERT INTO t_w3 VALUES(2);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:48
INSERT INTO t_w3 VALUES(3);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:49
INSERT INTO t_w3 VALUES(4);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:52
INSERT INTO t_w4 VALUES(1);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:83
DELETE FROM t_w2 WHERE c1 = 1;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:98
DROP TABLE t_w1, t_w2, t_w3, t_w4;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error_nobinlog.test:25
CALL mtr.add_suppression("You need to use --log-bin to make --binlog-format work");
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_optimize_table.test:12
OPTIMIZE TABLE t;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_xa_commit.test:92
SET TIMESTAMP = 100;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_xa_commit.test:92
XA COMMIT 'xa_test_xid1';
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_xa_commit.test:122
SET DEBUG_SYNC= 'now SIGNAL continue_commit_order_manager_after_wait_100';
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_xa_rollback.test:91
XA ROLLBACK 'xa_test_xid1';
--#
-- source: suite/rpl/t/rpl_mts_spco_deadlock_hang_on_non_temp_error.test:116
DELETE t1 FROM t1 FORCE INDEX (c2) WHERE c2 <= 1;
--#
-- source: suite/rpl/t/rpl_mts_spco_deadlock_hang_on_non_temp_error.test:123
INSERT INTO t1 values(10,10);
--#
-- source: suite/rpl/t/rpl_mts_spco_deadlock_slave_trans_retries_hang.test:149
CALL mtr.add_suppression("Worker .* failed executing transaction.*");
--#
-- source: suite/rpl/t/rpl_mts_spco_deadlock_slave_trans_retries_hang.test:190
INSERT INTO t1 VALUES(24, NULL);
--#
-- source: suite/rpl/t/rpl_mts_spco_deadlock_slave_trans_retries_hang.test:194
INSERT INTO t1 VALUES(26, 26);
--#
-- source: suite/rpl/t/rpl_mts_spco_deadlock_slave_trans_retries_hang.test:195
INSERT INTO t1 VALUES(27, 27);
--#
-- source: suite/rpl/t/rpl_mts_spco_deadlock_slave_trans_retries_hang.test:196
INSERT INTO t1 VALUES(28, 28);
--#
-- source: suite/rpl/t/rpl_mts_spco_deadlock_slave_trans_retries_hang.test:257
CALL mtr.add_suppression("The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.");
--#
-- source: suite/rpl/t/rpl_mts_spco_xa_prepare_error_nobinlog.test:52
CALL mtr.add_suppression("Error writing relay log configuration");
--#
-- source: suite/rpl/t/rpl_mts_stop_slave_report_pos.test:37
CREATE TABLE db1.t1 ( id INT(11) PRIMARY KEY ) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_mts_stop_slave_report_pos.test:38
CREATE TABLE db2.t1 ( id INT(11) PRIMARY KEY ) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_mts_stop_slave_report_pos.test:39
INSERT INTO db1.t1 VALUES (40);
--#
-- source: suite/rpl/t/rpl_mts_stop_slave_report_pos.test:40
INSERT INTO db2.t1 VALUES (40);
--#
-- source: suite/rpl/t/rpl_mts_stop_slave_report_pos.test:47
SET @save_replica_checkpoint_group= @@GLOBAL.replica_checkpoint_group;
--#
-- source: suite/rpl/t/rpl_mts_stop_slave_report_pos.test:48
SET @save_replica_checkpoint_period= @@GLOBAL.replica_checkpoint_period;
--#
-- source: suite/rpl/t/rpl_mts_stop_slave_report_pos.test:89
INSERT INTO db1.t1 VALUES (50);
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:10
create database mysqltest_from;
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:14
create database mysqltest_to;
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:18
use mysqltest_from;
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:20
drop table if exists a;
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:22
CREATE TABLE a (i INT);
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:23
INSERT INTO a VALUES(1);
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:24
DELETE alias FROM a alias WHERE alias.i=1;
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:25
SELECT * FROM a;
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:26
insert into a values(2),(3);
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:27
delete alias FROM a alias where alias.i=2;
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:28
select * from a;
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:31
use mysqltest_to;
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:59
drop database mysqltest_from;
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:62
drop database mysqltest_to;
--#
-- source: suite/rpl/t/rpl_multi_engine.test:18
CREATE TABLE t1 (id MEDIUMINT NOT NULL, b1 BIT(8), vc
VARCHAR(255), bc CHAR(255), d DECIMAL(10,4) DEFAULT 0, f FLOAT DEFAULT
0, total BIGINT UNSIGNED, y YEAR, t TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP 
ON UPDATE CURRENT_TIMESTAMP,PRIMARY KEY(id));
--#
-- source: suite/rpl/t/rpl_multi_row_update_and_extra_pk_on_replica.test:43
CREATE TABLE t1 (i INT NOT NULL, i2 INT NOT NULL AUTO_INCREMENT PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_multi_row_update_and_extra_pk_on_replica.test:53
CREATE FUNCTION f1 () RETURNS INT BEGIN
  UPDATE t1 SET i = 2 WHERE i = 1;
  UPDATE t1 SET i = 3 WHERE i = 2;
  RETURN 0;
END;
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:38
CREATE TABLE db1.t1 ( a int);
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:53
CREATE TABLE db3.t1 (a int);
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:105
CREATE DATABASE dbcommon;
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:131
CREATE TABLE dbcommon.t11(a int);
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:147
CREATE DATABASE IF NOT EXISTS dbcommon;
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:148
CREATE TABLE dbcommon.t33(a int);
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:188
USE dbcommon;
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:203
CREATE TABLE dbcommon.t101(a int, PRIMARY KEY (a));
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:235
CREATE TABLE IF NOT EXISTS dbcommon.t101(a int, PRIMARY KEY (a));
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:289
INSERT INTO dbcommon.t101 values(1729);
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:298
INSERT INTO dbcommon.t101 values (1729);
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:305
call mtr.add_suppression("Replica SQL.*:.* 'Duplicate entry '1729' for key 't101.PRIMARY'' on query.*");
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:306
call mtr.add_suppression("Replica SQL.*: Could not execute Write_rows event on table dbcommon.t101; Duplicate entry '1729' for key 't101.PRIMARY'*");
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:308
call mtr.add_suppression("Replica SQL.*:.* Duplicate entry '1729' for key 't101.PRIMARY', Error_code: 1062; handler error HA_ERR_FOUND_DUPP_KEY.*");
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:337
DELETE FROM dbcommon.t101 where a=1729;
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:374
DROP DATABASE dbcommon;
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:382
DROP DATABASE IF EXISTS dbcommon;
--#
-- source: suite/rpl/t/rpl_multi_source_channel_map_stress.test:24
CALL mtr.add_suppression('Replica failed to initialize connection metadata structure from the repository');
--#
-- source: suite/rpl/t/rpl_multi_source_channel_map_stress.test:25
CALL mtr.add_suppression('This operation cannot be performed with a running replica');
--#
-- source: suite/rpl/t/rpl_multi_source_channel_map_stress.test:26
CALL mtr.add_suppression('Could not find target log file mentioned in applier metadata in the index file');
--#
-- source: suite/rpl/t/rpl_multi_source_channel_map_stress.test:33
CALL mtr.add_suppression('Could not find relay log file');
--#
-- source: suite/rpl/t/rpl_multi_source_channel_map_stress.test:34
CALL mtr.add_suppression('A replica with the same server_uuid/server_id as this replica has connected to the source');
--#
-- source: suite/rpl/t/rpl_multi_source_channel_map_stress.test:39
SET @saved_relay_log_purge= @@GLOBAL.relay_log_purge;
--#
-- source: suite/rpl/t/rpl_multi_source_channel_map_stress.test:126
STOP REPLICA FOR CHANNEL '';
--#
-- source: suite/rpl/t/rpl_multi_source_channel_name_relay_log.test:21
CHANGE REPLICATION SOURCE TO SOURCE_HOST="localhost", SOURCE_PORT=10 FOR CHANNEL "channel1";
--#
-- source: suite/rpl/t/rpl_multi_source_channel_name_relay_log.test:29
FLUSH RELAY LOGS FOR CHANNEL "channel1";
--#
-- source: suite/rpl/t/rpl_multi_source_channel_name_relay_log.test:123
SOURCE_USER="root";
--#
-- source: suite/rpl/t/rpl_multi_source_cmd_errors.test:33
CHANGE REPLICATION SOURCE TO SOURCE_USER = "root";
--#
-- source: suite/rpl/t/rpl_multi_source_cmd_errors.test:39
SELECT SOURCE_POS_WAIT("dummy-bin.000001", 4);
--#
-- source: suite/rpl/t/rpl_multi_source_cmd_errors.test:42
START REPLICA UNTIL SOURCE_LOG_FILE = "dummy-bin.0000001", SOURCE_LOG_POS = 1729




--error ER_REPLICA_MULTIPLE_CHANNELS_CMD
START REPLICA UNTIL SOURCE_LOG_FILE = "dummy-bin.000001", SOURCE_LOG_POS = 4;
--#
-- source: suite/rpl/t/rpl_multi_source_cmd_errors.test:55
START REPLICA FOR CHANNEL "non_existent";
--#
-- source: suite/rpl/t/rpl_multi_source_cmd_errors.test:58
STOP REPLICA FOR CHANNEL "non_existent";
--#
-- source: suite/rpl/t/rpl_multi_source_cmd_errors.test:61
SHOW RELAYLOG EVENTS FOR CHANNEL "non_existent";
--#
-- source: suite/rpl/t/rpl_multi_source_cmd_errors.test:67
FLUSH RELAY LOGS FOR CHANNEL "non_existent";
--#
-- source: suite/rpl/t/rpl_multi_source_cmd_errors.test:70
SELECT SOURCE_POS_WAIT("dummy-bin.00001",4, 3, "non_existtent");
--#
-- source: suite/rpl/t/rpl_multi_source_cmd_errors.test:77
CHANGE REPLICATION SOURCE TO SOURCE_HOST = "127.0.0.1", SOURCE_USER = "root" FOR CHANNEL "A123456789A123456789A123456789A123456789A123456789A123456789A123456789";
--#
-- source: suite/rpl/t/rpl_multi_source_cmd_errors.test:80
CHANGE REPLICATION SOURCE TO SOURCE_HOST = "127.0.0.1", SOURCE_USER = "root" FOR CHANNEL "         ";
--#
-- source: suite/rpl/t/rpl_multi_source_cmd_errors.test:90
CHANGE REPLICATION SOURCE TO SOURCE_LOG_POS = 4 FOR CHANNEL "257th_channel";
--#
-- source: suite/rpl/t/rpl_multi_source_corrupt_repository.test:44
CALL mtr.add_suppression("Failed to open the relay log");
--#
-- source: suite/rpl/t/rpl_multi_source_corrupt_repository.test:45
CALL mtr.add_suppression("Could not find target log file mentioned in applier metadata in the index file");
--#
-- source: suite/rpl/t/rpl_multi_source_corrupt_repository.test:46
CALL mtr.add_suppression(".*Failed to initialize the connection metadata structure for channel.*");
--#
-- source: suite/rpl/t/rpl_multi_source_corrupt_repository.test:47
CALL mtr.add_suppression("Failed to create or recover replication info repositories.");
--#
-- source: suite/rpl/t/rpl_multi_source_corrupt_repository.test:48
CALL mtr.add_suppression("Replica failed to initialize applier metadata structure from the repository");
--#
-- source: suite/rpl/t/rpl_multi_source_corrupt_repository.test:49
CALL mtr.add_suppression("Failed to start replica threads for channel");
--#
-- source: suite/rpl/t/rpl_multi_source_corrupt_repository.test:50
CALL mtr.add_suppression("Could not start replica for channel");
--#
-- source: suite/rpl/t/rpl_multi_source_corrupt_repository.test:51
CALL mtr.add_suppression("file .* was not purged because it was being read by thread");
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:161
CHANGE REPLICATION FILTER REPLICATE_DO_DB=(dbx);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:163
CHANGE REPLICATION FILTER REPLICATE_DO_DB=(dbx) FOR CHANNEL 'channel_1';
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:176
CHANGE REPLICATION FILTER REPLICATE_DO_DB=(db1) FOR CHANNEL 'channel_1';
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:178
CHANGE REPLICATION FILTER REPLICATE_IGNORE_DB=(db33) FOR CHANNEL 'channel_3';
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:195
CREATE DATABASE db111;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:199
CREATE TABLE db1.t11 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:200
INSERT INTO db1.t11 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:203
INSERT INTO db1.t2 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:211
CREATE DATABASE db33;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:212
CREATE DATABASE db333;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:214
CREATE TABLE db3.t1 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:215
INSERT INTO db3.t1 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:216
CREATE TABLE db3.t11 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:217
CREATE TABLE db3.t2 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:218
INSERT INTO db3.t2 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:219
USE db333;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:220
CREATE TABLE db333.t1 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:221
INSERT INTO db333.t1 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:229
USE db4;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:230
CREATE TABLE db4.t4 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:237
CREATE DATABASE db5;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:238
CREATE DATABASE db55;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:239
USE db5;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:240
CREATE TABLE db5.t1 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:241
INSERT INTO db5.t1 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:242
CREATE TABLE db5.t2 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:243
INSERT INTO db5.t2 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:244
USE db55;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:245
CREATE TABLE db55.t1 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:246
INSERT INTO db55.t1 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:253
CREATE DATABASE db6;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:254
CREATE DATABASE db66;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:255
USE db6;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:256
CREATE TABLE db6.t1 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:257
INSERT INTO db6.t1 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:258
CREATE TABLE db6.t2 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:259
INSERT INTO db6.t2 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:260
USE db66;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:261
CREATE TABLE db66.t1 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:262
INSERT INTO db66.t1 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:324
SHOW TABLES FROM db1;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:338
SHOW TABLES FROM db3;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:339
SHOW TABLES FROM db333;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:349
SHOW TABLES FROM db4;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:351
SHOW TABLES FROM db44;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:359
SHOW TABLES FROM db5;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:360
SHOW TABLES FROM db55;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:372
SHOW TABLES FROM db6;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:373
SHOW TABLES FROM db66;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:391
SHOW REPLICA STATUS FOR CHANNEL 'channel_2';
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:457
CHANGE REPLICATION FILTER REPLICATE_DO_DB=(db2,`db32`,`db,3`), REPLICATE_DO_DB = (db1,my_db3,my_db4), Replicate_Ignore_DB = (my_initfiledb3) FOR CHANNEL 'channel_1';
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:501
CHANGE REPLICATION FILTER REPLICATE_DO_DB=(dbB), REPLICATE_IGNORE_DB=(dbC), REPLICATE_IGNORE_DB=(dbD);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:513
CHANGE REPLICATION FILTER REPLICATE_DO_DB=(dbA) FOR CHANNEL '';
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:529
DROP DATABASE db111;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:537
DROP DATABASE db33;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:538
DROP DATABASE db333;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:552
DROP DATABASE db5;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:553
DROP DATABASE db55;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:560
DROP DATABASE db6;
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:561
DROP DATABASE db66;
--#
-- source: suite/rpl/t/rpl_multi_source_flush_relay_logs.test:40
FLUSH RELAY LOGS FOR CHANNEL 'channel_2';
--#
-- source: suite/rpl/t/rpl_multi_source_flush_relay_logs.test:93
call mtr.add_suppression("Replica channel 'channel_1' does not exist.");
--#
-- source: suite/rpl/t/rpl_multi_source_flush_relay_logs.test:96
FLUSH RELAY LOGS FOR CHANNEL 'channel_1';
--#
-- source: suite/rpl/t/rpl_multi_source_init_failure.test:13
CALL mtr.add_suppression("A replica with the same server_uuid/server_id as this replica has connected to the source");
--#
-- source: suite/rpl/t/rpl_multi_source_init_failure.test:14
CALL mtr.add_suppression("Error during --relay-log-recovery.*");
--#
-- source: suite/rpl/t/rpl_multi_source_init_failure.test:15
CALL mtr.add_suppression("Server was not able to find a rotate event from source server.*");
--#
-- source: suite/rpl/t/rpl_multi_source_init_failure.test:16
CALL mtr.add_suppression("Recovery from source pos.* and file");
--#
-- source: suite/rpl/t/rpl_multi_source_init_failure.test:22
CHANGE REPLICATION SOURCE TO SOURCE_HOST='dummy_host', SOURCE_USER='root', SOURCE_PORT=13010 FOR CHANNEL 'ch_b';
--#
-- source: suite/rpl/t/rpl_multi_source_init_failure.test:25
STOP REPLICA FOR CHANNEL 'ch_a';
--#
-- source: suite/rpl/t/rpl_multi_source_mts_reset_worker_info.test:11
call mtr.add_suppression("Recovery from source pos .*");
--#
-- source: suite/rpl/t/rpl_multi_source_mts_reset_worker_info.test:12
call mtr.add_suppression("Corrupted table mysql.slave_worker_info");
--#
-- source: suite/rpl/t/rpl_multi_source_mts_reset_worker_info.test:13
call mtr.add_suppression("Could not delete from Replica Workers info repository");
--#
-- source: suite/rpl/t/rpl_multi_source_mts_reset_worker_info.test:29
STOP REPLICA FOR CHANNEL 'ch_b';
--#
-- source: suite/rpl/t/rpl_multi_source_mts_reset_worker_info.test:41
ALTER TABLE mysql.slave_worker_info DROP PRIMARY KEY;
--#
-- source: suite/rpl/t/rpl_multi_source_mts_reset_worker_info.test:45
ALTER TABLE mysql.slave_worker_info ADD PRIMARY KEY (`channel_name`,`id`);
--#
-- source: suite/rpl/t/rpl_multi_source_mts_reset_worker_info.test:47
DELETE FROM mysql.slave_worker_info WHERE channel_name like 'ch_a';
--#
-- source: suite/rpl/t/rpl_multi_source_mts_slave_retry.test:27
CREATE TABLE t1( a int unique);
--#
-- source: suite/rpl/t/rpl_multi_source_open_temp_tables_warning.test:117
CHANGE REPLICATION SOURCE TO SOURCE_PORT = 4711 FOR CHANNEL 'channel_3';
--#
-- source: suite/rpl/t/rpl_multi_source_parallel_channels_admin.test:74
STOP REPLICA SQL_THREAD FOR CHANNEL 'ch2';
--#
-- source: suite/rpl/t/rpl_multi_source_parallel_channels_admin.test:94
STOP REPLICA IO_THREAD FOR CHANNEL 'ch1';
--#
-- source: suite/rpl/t/rpl_multi_source_relay_log.test:61
CHANGE REPLICATION SOURCE TO SOURCE_HOST="localhost", SOURCE_PORT=10 FOR CHANNEL "ch1";
--#
-- source: suite/rpl/t/rpl_multi_source_relay_log.test:62
CHANGE REPLICATION SOURCE TO SOURCE_HOST="localhost", SOURCE_PORT=11 FOR CHANNEL "ch2";
--#
-- source: suite/rpl/t/rpl_multi_source_relay_log.test:67
FLUSH RELAY LOGS FOR CHANNEL "ch1";
--#
-- source: suite/rpl/t/rpl_multi_source_relay_log.test:68
FLUSH RELAY LOGS FOR CHANNEL "ch2";
--#
-- source: suite/rpl/t/rpl_multi_source_relay_log.test:154
SHOW REPLICA STATUS FOR CHANNEL 'ch1';
--#
-- source: suite/rpl/t/rpl_multi_source_relay_log.test:181
SOURCE_USER="root" FOR CHANNEL '';
--#
-- source: suite/rpl/t/rpl_multi_source_relay_log.test:216
SHOW REPLICA STATUS FOR CHANNEL 'ch2';
--#
-- source: suite/rpl/t/rpl_multi_source_relay_log_recovery.test:112
DROP DATABASE d1_1;
--#
-- source: suite/rpl/t/rpl_multi_source_relay_log_recovery.test:113
DROP DATABASE d2_1;
--#
-- source: suite/rpl/t/rpl_multi_source_relay_log_recovery.test:120
DROP DATABASE d1_3;
--#
-- source: suite/rpl/t/rpl_multi_source_relay_log_recovery.test:121
DROP DATABASE d2_3;
--#
-- source: suite/rpl/t/rpl_multi_source_repo_info_errors.test:16
CALL mtr.add_suppression("Got fatal error .* from source .* replica with the same server_uuid/server_id");
--#
-- source: suite/rpl/t/rpl_multi_source_repo_info_errors.test:101
call mtr.add_suppression("Replica: Failed to initialize the connection metadata structure for channel");
--#
-- source: suite/rpl/t/rpl_multi_source_repo_info_errors.test:103
call mtr.add_suppression("Recovery from source pos");
--#
-- source: suite/rpl/t/rpl_multi_source_row_stages.test:30
SET @@SESSION.BINLOG_ROWS_QUERY_LOG_EVENTS=1;
--#
-- source: suite/rpl/t/rpl_multi_source_row_stages.test:32
CREATE TABLE t1(a int, PRIMARY KEY (a));
--#
-- source: suite/rpl/t/rpl_multi_source_row_stages.test:45
CREATE TABLE if not exists t1 (a int);
--#
-- source: suite/rpl/t/rpl_multi_source_row_stages.test:72
Begin;
--#
-- source: suite/rpl/t/rpl_multi_source_row_stages.test:74
UPDATE t1 SET a= 2;
--#
-- source: suite/rpl/t/rpl_multi_source_row_stages.test:76
Commit;
--#
-- source: suite/rpl/t/rpl_multi_source_row_stages.test:129
SET debug_sync= 'now WAIT_FOR signal.rpl_row_apply_progress_updated';
--#
-- source: suite/rpl/t/rpl_multi_source_row_stages.test:140
SET debug_sync= 'now SIGNAL signal.rpl_row_apply_process_next_row';
--#
-- source: suite/rpl/t/rpl_multi_source_row_stages.test:157
Drop table t1;
--#
-- source: suite/rpl/t/rpl_multi_source_row_stages.test:166
Drop table if exists t1;
--#
-- source: suite/rpl/t/rpl_multi_valued_index_debug.test:8
CALL mtr.add_suppression(".*Column 2 .* of table .* cannot be converted from type.*");
--#
-- source: suite/rpl/t/rpl_multi_valued_index_debug.test:23
SHOW STATUS LIKE 'Replica_rows_last_search_algorithm_used';
--#
-- source: suite/rpl/t/rpl_multi_valued_index_debug.test:25
DELETE FROM t1 WHERE JSON_CONTAINS(CAST(j AS JSON),'2');
--#
-- source: suite/rpl/t/rpl_multi_valued_index_debug.test:36
INSERT INTO t1 VALUES (3, 3, NULL);
--#
-- source: suite/rpl/t/rpl_mysql_upgrade.test:22
DROP DATABASE IF EXISTS `#mysql50#mysqltest-1`;
--#
-- source: suite/rpl/t/rpl_mysql_upgrade.test:23
CREATE DATABASE `#mysql50#mysqltest-1`;
--#
-- source: suite/rpl/t/rpl_mysql_upgrade.test:73
DROP DATABASE `#mysql50#mysqltest-1`;
--#
-- source: suite/rpl/t/rpl_name_const.test:23
drop procedure if exists test_procedure;
--#
-- source: suite/rpl/t/rpl_name_const.test:26
create procedure test_procedure(_id int)
begin
insert into t1 (id)
select a.id
from 
( select _id as id ) a;
end;$$
delimiter ;$$

--echo ==== enable the binary log, then call the procedure ====
call test_procedure(1234);


--echo [on slave]
--source include/rpl/sync_to_replica.inc
select * from t1 order by id;

--echo ==== Clean up ====

--echo [on master]
connection master;
drop table t1;
drop procedure test_procedure;
--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_network_namespace_unknown.test:16
Unknown network namespace 'unknown'
Replica I/O for channel 'ch1': Fatal error: failed to set network namespace 'unknown', Error_code: MY-013117
Replica I/O for channel 'ch1': Fatal error: Network Namespaces is not supported on this platform, Error_code: MY-013117
Network Namespaces is not supported on this platform
;
--#
-- source: suite/rpl/t/rpl_nondeterministic_functions.test:20
CALL mtr.add_suppression('Unsafe statement written to the binary log using statement format since BINLOG_FORMAT = STATEMENT');
--#
-- source: suite/rpl/t/rpl_nondeterministic_functions.test:25
INSERT INTO t1 VALUES (CONNECTION_ID());
--#
-- source: suite/rpl/t/rpl_nondeterministic_functions.test:50
INSERT INTO t1 VALUES (LAST_INSERT_ID());
--#
-- source: suite/rpl/t/rpl_oom_creating_temp_table_for_conversion_error.test:28
CALL mtr.add_suppression("Replica SQL for channel .*Can.t create conversion table for table .test.t., Error_code: MY-001678");
--#
-- source: suite/rpl/t/rpl_oom_creating_temp_table_for_conversion_error.test:34
SET @saved_global_replica_type_conversions = @@global.REPLICA_TYPE_CONVERSIONS;
--#
-- source: suite/rpl/t/rpl_oom_creating_temp_table_for_conversion_error.test:40
CREATE TABLE t (a TINYINT);
--#
-- source: suite/rpl/t/rpl_opt_hints.test:7
CALL mtr.add_suppression(
     CONCAT('Unsafe statement written to the binary log using ',
            'statement format since BINLOG_FORMAT = STATEMENT'));
--#
-- source: suite/rpl/t/rpl_opt_hints.test:12
CREATE TABLE t1 (f1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY, f2 INT);
--#
-- source: suite/rpl/t/rpl_opt_hints.test:13
INSERT   
INTO t1 VALUES (NULL, @@tmp_table_size), (NULL, @@tmp_table_size);
--#
-- source: suite/rpl/t/rpl_optimize.test:28
INSERT INTO t1 (a) VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10);
--#
-- source: suite/rpl/t/rpl_optimize.test:30
INSERT INTO t1 (a) SELECT null FROM t1;
--#
-- source: suite/rpl/t/rpl_optimize.test:47
update t1 set b=(a/2*rand());
--#
-- source: suite/rpl/t/rpl_optimize.test:48
delete from t1 order by b limit 10000;
--#
-- source: suite/rpl/t/rpl_packet.test:19
call mtr.add_suppression("Replica I/O for channel '': Got a packet bigger than 'replica_max_allowed_packet' bytes, Error_code: MY-013125");
--#
-- source: suite/rpl/t/rpl_packet.test:20
call mtr.add_suppression("Log entry on source is longer than replica_max_allowed_packet");
--#
-- source: suite/rpl/t/rpl_packet.test:37
call mtr.add_suppression(".*The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.*");
--#
-- source: suite/rpl/t/rpl_packet.test:50
create table `t1` (`f1` LONGTEXT);
--#
-- source: suite/rpl/t/rpl_packet.test:52
INSERT INTO `t1`(`f1`) VALUES ('aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa2048');
--#
-- source: suite/rpl/t/rpl_packet.test:58
select ras.SERVICE_STATE as Replica_SQL_Running, rcs.SERVICE_STATE as Replica_IO_Running 
from performance_schema.replication_applier_status ras, 
performance_schema.replication_connection_status rcs;
--#
-- source: suite/rpl/t/rpl_packet.test:102
CREATE TABLE `t1` (`f1` LONGTEXT);
--#
-- source: suite/rpl/t/rpl_packet.test:109
INSERT INTO t1 VALUES (REPEAT('a', @@global.max_allowed_packet));
--#
-- source: suite/rpl/t/rpl_packet.test:139
CREATE TABLE t1 (f1 int PRIMARY KEY, f2 LONGTEXT, f3 LONGTEXT) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_packet.test:143
INSERT INTO t1(f1, f2, f3) VALUES(1, REPEAT('a', @@global.max_allowed_packet), REPEAT('b', @@global.max_allowed_packet));
--#
-- source: suite/rpl/t/rpl_packet.test:170
SET @max_allowed_packet_0= @@session.max_allowed_packet;
--#
-- source: suite/rpl/t/rpl_packet.test:172
SET @max_allowed_packet_1= @@session.max_allowed_packet;
--#
-- source: suite/rpl/t/rpl_packet.test:174
SET @max_allowed_packet_2= @@session.max_allowed_packet;
--#
-- source: suite/rpl/t/rpl_packet.test:180
SELECT @max_allowed_packet_0, @max_allowed_packet_1, @max_allowed_packet_2;
--#
-- source: suite/rpl/t/rpl_packet.test:201
select @@global.net_buffer_length;
--#
-- source: suite/rpl/t/rpl_packet.test:207
CREATE TABLE t1 (a TEXT) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_packet.test:256
open(FILE, "$file") or die("Unable to open $file: $!\n");
--#
-- source: suite/rpl/t/rpl_packet.test:260
break;
--#
-- source: suite/rpl/t/rpl_packet.test:267
seek(FILE, 0, 0);
--#
-- source: suite/rpl/t/rpl_packet.test:272
close(FILE);
--#
-- source: suite/rpl/t/rpl_parallel_alter_db_table.test:14
CREATE DATABASE d1 CHARACTER SET UTF8MB4;
--#
-- source: suite/rpl/t/rpl_parallel_alter_db_table.test:15
CREATE TABLE d1.t1 (a INT NOT NULL, b VARCHAR(10));
--#
-- source: suite/rpl/t/rpl_parallel_alter_db_table.test:31
INSERT INTO d1.t1 VALUES(1, "");
--#
-- source: suite/rpl/t/rpl_parallel_alter_db_table.test:66
DROP TABLE d1.t1;
--#
-- source: suite/rpl/t/rpl_parallel_conf_limits.test:24
create view coord_wait_list as
       SELECT id from Information_Schema.processlist
              where state like 'Waiting for Replica Worker%';
--#
-- source: suite/rpl/t/rpl_parallel_conf_limits.test:42
create view worker_wait_list as
       SELECT id from Information_Schema.processlist
              where state like 'Waiting for an event from Coordinator';
--#
-- source: suite/rpl/t/rpl_parallel_conf_limits.test:50
set @save_replica_pending_jobs_size_max = @@global.replica_pending_jobs_size_max;
--#
-- source: suite/rpl/t/rpl_parallel_conf_limits.test:67
create database d0;
--#
-- source: suite/rpl/t/rpl_parallel_conf_limits.test:68
create table d0.t0 (a int auto_increment primary key, b text null) engine=innodb;
--#
-- source: suite/rpl/t/rpl_parallel_conf_limits.test:74
insert into d0.t0 set a= 1;
--#
-- source: suite/rpl/t/rpl_parallel_conf_limits.test:126
drop database d0;
--#
-- source: suite/rpl/t/rpl_parallel_conf_limits.test:131
drop view coord_wait_list;
--#
-- source: suite/rpl/t/rpl_parallel_conf_limits.test:132
drop view worker_wait_list;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:43
CREATE TABLE db1.t1 (c1 INT PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:44
CREATE TABLE db2.t1 (c1 INT PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:45
CREATE TABLE db3.t1 (c1 INT PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:57
SELECT * FROM db1.t1 WHERE c1 = 1 FOR UPDATE;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:62
SELECT * FROM db3.t1 WHERE c1 = 1 FOR UPDATE;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:66
UPDATE db1.t1 SET c1 = 100 WHERE c1 = 1;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:72
UPDATE db2.t1 SET c1 = 100 WHERE c1 = 1;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:77
UPDATE db1.t1 SET c1 = 1000 WHERE c1 = 100;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:78
UPDATE db3.t1 SET c1 = 100 WHERE c1 = 1;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:159
CREATE TABLE `exists_only_on_replica` (c1 INT);
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:163
INSERT INTO exists_only_on_replica VALUES (1);
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:173
UPDATE t1 SET c1 = 100 WHERE c1 = 1;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:174
UPDATE t1 SET c1 = 200 WHERE c1 = 2;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:175
UPDATE t1 SET c1 = 300 WHERE c1 = 3;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:178
DROP TABLE IF EXISTS `exists_only_on_replica`;
--#
-- source: suite/rpl/t/rpl_parallel_seconds_behind_master.test:53
create table t1 (f1 int) engine=innodb;
--#
-- source: suite/rpl/t/rpl_parallel_seconds_behind_master.test:54
create table t2 (f1 int) engine=innodb;
--#
-- source: suite/rpl/t/rpl_parallel_show_binlog_events_purge_logs.test:19
SET DEBUG_SYNC= 'after_show_binlog_events SIGNAL on_show_binlog_events WAIT_FOR end';
--#
-- source: suite/rpl/t/rpl_parallel_show_binlog_events_purge_logs.test:24
SET DEBUG_SYNC= 'now WAIT_FOR on_show_binlog_events';
--#
-- source: suite/rpl/t/rpl_parallel_show_binlog_events_purge_logs.test:26
SET DEBUG_SYNC= 'now SIGNAL end';
--#
-- source: suite/rpl/t/rpl_partial_event_type.test:37
SET @@SESSION.BINLOG_ROW_IMAGE = 'MINIMAL';
--#
-- source: suite/rpl/t/rpl_partial_event_type.test:43
SET @binlog_row_value_options_save= @@GLOBAL.BINLOG_ROW_VALUE_OPTIONS;
--#
-- source: suite/rpl/t/rpl_partial_event_type.test:44
SET @binlog_row_image_save= @@GLOBAL.BINLOG_ROW_IMAGE;
--#
-- source: suite/rpl/t/rpl_partial_event_type.test:54
UPDATE t SET a= 2;
--#
-- source: suite/rpl/t/rpl_partial_event_type.test:57
SET @@SESSION.BINLOG_ROW_VALUE_OPTIONS= PARTIAL_JSON;
--#
-- source: suite/rpl/t/rpl_partial_event_type.test:58
UPDATE t SET a= 3;
--#
-- source: suite/rpl/t/rpl_partial_event_type.test:69
SET @@SESSION.BINLOG_ROW_VALUE_OPTIONS= '';
--#
-- source: suite/rpl/t/rpl_partial_revokes_add_remove.test:16
SET @saved_mandatory_roles = @@global.mandatory_roles;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:35
CREATE TABLE employees (id INT NOT NULL, store_id INT NOT NULL);
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:40
INSERT INTO employees VALUES (1, 3);
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:41
INSERT INTO employees VALUES (2, 7);
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:42
INSERT INTO employees VALUES (3, 12);
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:47
ALTER TABLE employees ADD PARTITION (PARTITION p3 VALUES LESS THAN (20));
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:48
INSERT INTO employees VALUES (4, 19);
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:56
ALTER TABLE employees DROP PARTITION p3;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:64
INSERT INTO employees VALUES (2, 4);
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:65
ALTER TABLE employees TRUNCATE PARTITION P0;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:73
ALTER TABLE employees REORGANIZE PARTITION p1,p2 INTO (PARTITION p3 VALUES LESS THAN (20));
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:81
CREATE TABLE employees1 LIKE employees;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:82
ALTER TABLE employees1 REMOVE PARTITIONING;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:84
ALTER TABLE employees EXCHANGE PARTITION p3 WITH TABLE employees1;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:91
DROP TABLE employees1;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:94
ALTER TABLE employees ANALYZE PARTITION p0;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:95
ALTER TABLE employees ANALYZE PARTITION ALL;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:99
ALTER TABLE employees CHECK PARTITION p0;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:100
ALTER TABLE employees CHECK PARTITION ALL;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:104
ALTER TABLE employees OPTIMIZE PARTITION p3;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:105
ALTER TABLE employees OPTIMIZE PARTITION ALL;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:109
ALTER TABLE employees REBUILD PARTITION p3;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:110
ALTER TABLE employees REBUILD PARTITION ALL;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:118
ALTER TABLE employees REPAIR PARTITION p4;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:119
ALTER TABLE employees REPAIR PARTITION ALL;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:127
ALTER TABLE employees REMOVE PARTITIONING;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:155
FLUSH TABLES employees FOR EXPORT;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:183
ALTER TABLE employees PARTITION BY HASH(store_id) PARTITIONS 6;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:188
ALTER TABLE employees COALESCE PARTITION 2;
--#
-- source: suite/rpl/t/rpl_partition_info.test:65
CREATE TABLE employees (store_id INT NOT NULL);
--#
-- source: suite/rpl/t/rpl_partition_info.test:72
INSERT INTO employees VALUES(22);
--#
-- source: suite/rpl/t/rpl_partition_info.test:78
ALTER TABLE employees ADD PARTITION (PARTITION p3 VALUES LESS THAN (40));
--#
-- source: suite/rpl/t/rpl_partition_info.test:80
INSERT INTO employees VALUES(38);
--#
-- source: suite/rpl/t/rpl_partition_info.test:88
UPDATE employees SET store_id = 39 WHERE store_id = 38;
--#
-- source: suite/rpl/t/rpl_partition_info.test:97
UPDATE employees SET store_id = 28 WHERE store_id = 39;
--#
-- source: suite/rpl/t/rpl_partition_info.test:111
INSERT INTO employees VALUES(4), (5);
--#
-- source: suite/rpl/t/rpl_partition_info.test:123
INSERT INTO employees VALUES(7), (15);
--#
-- source: suite/rpl/t/rpl_partition_info.test:136
UPDATE employees SET store_id = 9 WHERE store_id < 6;
--#
-- source: suite/rpl/t/rpl_partition_info.test:148
UPDATE employees SET store_id = 12 WHERE store_id < 25 AND store_id > 10;
--#
-- source: suite/rpl/t/rpl_partition_info.test:160
UPDATE employees SET store_id = store_id + 2 WHERE store_id < 10;
--#
-- source: suite/rpl/t/rpl_partition_info.test:173
DELETE FROM employees where store_id < 10;
--#
-- source: suite/rpl/t/rpl_partition_info.test:184
DELETE FROM employees where store_id < 40;
--#
-- source: suite/rpl/t/rpl_partition_info.test:269
INSERT INTO tp VALUES(126), (127), (128);
--#
-- source: suite/rpl/t/rpl_partition_info.test:281
INSERT INTO sp VALUES(101, 31);
--#
-- source: suite/rpl/t/rpl_partition_info.test:288
INSERT INTO sp VALUES (102, 32);
--#
-- source: suite/rpl/t/rpl_partition_info.test:302
INSERT INTO sp VALUES(103, 31), (105, 32);
--#
-- source: suite/rpl/t/rpl_partition_info.test:315
INSERT INTO sp VALUES(104, 32), (105, 32);
--#
-- source: suite/rpl/t/rpl_partition_info.test:330
UPDATE sp set age=31 where id = 102 or id=104;
--#
-- source: suite/rpl/t/rpl_partition_info.test:343
UPDATE sp set age=29 where id = 102 or id=103;
--#
-- source: suite/rpl/t/rpl_partition_info.test:358
DELETE FROM sp where id = 101 or id=105;
--#
-- source: suite/rpl/t/rpl_partition_info.test:371
DELETE FROM sp where id = 102 or id=103;
--#
-- source: suite/rpl/t/rpl_partition_info.test:384
CREATE TABLE t(s int, x int);
--#
-- source: suite/rpl/t/rpl_partition_info.test:385
INSERT INTO t VALUES (11, 2);
--#
-- source: suite/rpl/t/rpl_partition_info.test:386
INSERT INTO t VALUES (13, 4);
--#
-- source: suite/rpl/t/rpl_partition_info.test:392
INSERT INTO t VALUES (10, 1), (11, 20);
--#
-- source: suite/rpl/t/rpl_partition_info.test:399
UPDATE t SET s= 7 WHERE x > 3;
--#
-- source: suite/rpl/t/rpl_partition_info.test:407
DELETE from t where x < 4;
--#
-- source: suite/rpl/t/rpl_partition_info.test:429
DROP TABLE sp;
--#
-- source: suite/rpl/t/rpl_partition_info.test:446
INSERT INTO t1 VALUES (1), (11), (15);
--#
-- source: suite/rpl/t/rpl_partition_info.test:474
UPDATE t1 SET  store_id = 8 WHERE store_id = 11;
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:63
INSERT INTO employees VALUES(10);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:68
ALTER TABLE employees ADD PARTITION (PARTITION pSouth VALUES IN (7, 14, 28));
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:73
INSERT INTO employees VALUES(28);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:86
INSERT INTO employees VALUES(4), (8);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:98
INSERT INTO employees VALUES(4), (6);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:110
UPDATE employees SET store_id = 9 WHERE store_id = 4 OR store_id = 8 ;
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:121
UPDATE employees SET store_id = 8 WHERE store_id = 6 OR store_id = 10;
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:134
DELETE FROM employees where store_id = 8;
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:145
DELETE FROM employees where store_id = 9 OR store_id = 28;
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:165
INSERT INTO sp VALUES(101, 3);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:170
INSERT INTO sp VALUES (102, 3);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:171
INSERT INTO sp VALUES (107, 4);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:172
INSERT INTO sp VALUES (108, 10);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:181
INSERT INTO sp VALUES(103, 2), (105, 5);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:195
INSERT INTO sp VALUES(103, 2), (104, 7);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:210
UPDATE sp SET age=5 WHERE id = 102 OR id=104;
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:223
UPDATE sp SET age=11 WHERE id = 102 OR id=105;
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:238
DELETE FROM sp WHERE id = 101 OR id=105;
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:251
DELETE FROM sp WHERE id = 108 OR id=107;
--#
-- source: suite/rpl/t/rpl_perfschema_applier_status_by_coordinator.test:50
call mtr.add_suppression("Error 'Table 'test.t' doesn't exist' on query.");
--#
-- source: suite/rpl/t/rpl_perfschema_applier_status_by_coordinator.test:51
call mtr.add_suppression("The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.*");
--#
-- source: suite/rpl/t/rpl_perfschema_connect_config.test:41
call mtr.add_suppression("Source command COM_REGISTER_REPLICA failed.");
--#
-- source: suite/rpl/t/rpl_perfschema_connect_config.test:45
call mtr.add_suppression(" * does not exist in the InnoDB internal");
--#
-- source: suite/rpl/t/rpl_perfschema_connect_config.test:161
create user replssl@localhost require ssl;
--#
-- source: suite/rpl/t/rpl_perfschema_connect_config.test:162
grant replication slave on *.* to replssl@localhost;
--#
-- source: suite/rpl/t/rpl_perfschema_connect_config.test:170
SOURCE_USER= 'replssl',
  SOURCE_PASSWORD= '',
  SOURCE_RETRY_COUNT= 1,
  SOURCE_SSL= 1,
  SOURCE_SSL_CA= '$MYSQL_TEST_DIR/std_data/cacert.pem',
  SOURCE_SSL_CERT= '$MYSQL_TEST_DIR/std_data/client-cert.pem',
  SOURCE_SSL_KEY= '$MYSQL_TEST_DIR/std_data/client-key.pem';
--#
-- source: suite/rpl/t/rpl_perfschema_connect_config.test:227
CHANGE REPLICATION SOURCE to SOURCE_SSL=0;
--#
-- source: suite/rpl/t/rpl_perfschema_connect_config.test:275
CHANGE REPLICATION SOURCE to
 SOURCE_USER = 'root',
 SOURCE_AUTO_POSITION= 1;
--#
-- source: suite/rpl/t/rpl_perfschema_connect_config.test:296
SOURCE_AUTO_POSITION= 0,
  SOURCE_SSL_CRL= '',
  SOURCE_SSL_CRLPATH= '',
  SOURCE_SSL_CA= '',
  SOURCE_SSL_CERT= '',
  SOURCE_SSL_KEY='';
--#
-- source: suite/rpl/t/rpl_perfschema_connect_config.test:313
drop user replssl@localhost;
--#
-- source: suite/rpl/t/rpl_perfschema_connect_status.test:115
CHANGE REPLICATION SOURCE to SOURCE_HEARTBEAT_PERIOD= 0.5;
--#
-- source: suite/rpl/t/rpl_perfschema_connect_status.test:179
SOURCE_USER='replssl',
  SOURCE_PASSWORD='';
--#
-- source: suite/rpl/t/rpl_perfschema_connect_status.test:349
insert into t values(1);
--#
-- source: suite/rpl/t/rpl_perfschema_connect_status.test:389
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION = 0 FOR CHANNEL '';
--#
-- source: suite/rpl/t/rpl_perfschema_log_status.test:38
CREATE TABLE ils_copy (
  uuid VARCHAR(36) PRIMARY KEY,
  master JSON NOT NULL,
  channels JSON NOT NULL,
  storage_engines JSON NOT NULL);
--#
-- source: suite/rpl/t/rpl_perfschema_log_status.test:49
CHANGE REPLICATION SOURCE TO SOURCE_HOST = '127.0.0.1' FOR CHANNEL 'ch1';
--#
-- source: suite/rpl/t/rpl_perfschema_log_status.test:169
CREATE USER user1@'%';
--#
-- source: suite/rpl/t/rpl_perfschema_log_status.test:170
GRANT SELECT ON *.* TO user1@'%';
--#
-- source: suite/rpl/t/rpl_perfschema_log_status.test:178
SELECT COUNT(*) FROM performance_schema.global_variables;
--#
-- source: suite/rpl/t/rpl_perfschema_log_status.test:199
FLUSH TABLES test.t1 WITH READ LOCK;
--#
-- source: suite/rpl/t/rpl_perfschema_log_status.test:214
DROP TABLE ils_copy, t1;
--#
-- source: suite/rpl/t/rpl_perfschema_log_status_blockage.test:43
CREATE TABLE t1_innodb (c1 INT);
--#
-- source: suite/rpl/t/rpl_perfschema_log_status_blockage.test:45
CREATE TABLE t2_myisam (c1 INT) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_perfschema_log_status_blockage.test:57
CALL mtr.add_suppression('Unsafe statement written to the binary log');
--#
-- source: suite/rpl/t/rpl_perfschema_log_status_blockage.test:76
FLUSH TABLES test.t2_myisam, performance_schema.threads WITH READ LOCK;
--#
-- source: suite/rpl/t/rpl_perfschema_log_status_blockage.test:95
SET DEBUG_SYNC='now WAIT_FOR reached_collecting_instance_logs_info';
--#
-- source: suite/rpl/t/rpl_perfschema_log_status_blockage.test:129
SET @sql_log_bin = 0;
--#
-- source: suite/rpl/t/rpl_perfschema_log_status_blockage.test:142
INSERT INTO t1_innodb VALUES (1);
--#
-- source: suite/rpl/t/rpl_perfschema_log_status_blockage.test:143
INSERT INTO t2_myisam VALUES (1);
--#
-- source: suite/rpl/t/rpl_perfschema_log_status_blockage.test:145
INSERT INTO t1_innodb VALUES (2);
--#
-- source: suite/rpl/t/rpl_perfschema_log_status_blockage.test:146
INSERT INTO t2_myisam VALUES (2);
--#
-- source: suite/rpl/t/rpl_perfschema_log_status_blockage.test:161
SET DEBUG_SYNC='now SIGNAL continue_collecting_instance_logs_info';
--#
-- source: suite/rpl/t/rpl_perfschema_log_status_blockage.test:294
DROP TABLE ils_copy, t1_innodb, t2_myisam;
--#
-- source: suite/rpl/t/rpl_pfs_empty_filter.test:40
SELECT FILTER_NAME, FILTER_RULE FROM performance_schema.replication_applier_filters ORDER BY FILTER_RULE;
--#
-- source: suite/rpl/t/rpl_pitr_create_select_replay.test:29
CALL mtr.add_suppression("You need to use --log-bin to make --binlog-format work.");
--#
-- source: suite/rpl/t/rpl_pitr_create_select_replay.test:33
CREATE TABLE pitr_ctas_source (id INT);
--#
-- source: suite/rpl/t/rpl_pitr_create_select_replay.test:34
INSERT INTO pitr_ctas_source VALUES (1), (2), (3);
--#
-- source: suite/rpl/t/rpl_pitr_create_select_replay.test:35
CREATE TABLE pitr_ctas_target AS SELECT * FROM pitr_ctas_source;
--#
-- source: suite/rpl/t/rpl_pitr_create_select_replay.test:36
INSERT INTO pitr_ctas_target VALUES (4), (5), (6);
--#
-- source: suite/rpl/t/rpl_pitr_create_select_replay.test:49
DROP TABLE pitr_ctas_source, pitr_ctas_target;
--#
-- source: suite/rpl/t/rpl_plugin_load.test:18
SELECT * FROM INFORMATION_SCHEMA.ENGINES WHERE ENGINE='EXAMPLE';
--#
-- source: suite/rpl/t/rpl_priv_checks_sql_require_primary_key.test:52
CALL mtr.add_suppression(".*Access denied; you need .at least one of. the SUPER, SYSTEM_VARIABLES_ADMIN or SESSION_VARIABLES_ADMIN privilege.*");
--#
-- source: suite/rpl/t/rpl_priv_checks_sql_require_primary_key.test:53
CALL mtr.add_suppression(".*The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.*");
--#
-- source: suite/rpl/t/rpl_priv_checks_user_db_specific_access.test:81
GRANT CREATE, DROP ON db1.* TO 'u1'@'localhost';
--#
-- source: suite/rpl/t/rpl_priv_checks_user_db_specific_access.test:107
CREATE ROLE role1;
--#
-- source: suite/rpl/t/rpl_priv_checks_user_db_specific_access.test:108
GRANT role1 TO 'u1'@'localhost';
--#
-- source: suite/rpl/t/rpl_priv_checks_user_db_specific_access.test:109
SET DEFAULT ROLE role1 TO 'u1'@'localhost';
--#
-- source: suite/rpl/t/rpl_priv_checks_user_db_specific_access.test:110
GRANT CREATE, DROP ON db2.* TO role1;
--#
-- source: suite/rpl/t/rpl_priv_checks_user_db_specific_access.test:132
DROP ROLE role1;
--#
-- source: suite/rpl/t/rpl_priv_checks_user_not_set_inplace_upgrade.test:56
ALTER TABLE mysql.slave_relay_log_info DROP COLUMN Privilege_checks_username;
--#
-- source: suite/rpl/t/rpl_priv_checks_user_not_set_inplace_upgrade.test:57
ALTER TABLE mysql.slave_relay_log_info DROP COLUMN Privilege_checks_hostname;
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:93
CREATE TABLE t_system (c1 INT);
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:94
INSERT INTO t_system VALUES (1), (2);
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:97
CALL mtr.add_suppression(".*you need .at least one of. the SUPER.* SYSTEM_VARIABLES_ADMIN.*");
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:102
GRANT REPLICATION_APPLIER, CREATE, INSERT, DROP ON *.* TO 'u1'@'localhost';
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:103
SHOW GRANTS FOR 'u1'@'localhost';
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:114
GRANT SYSTEM_VARIABLES_ADMIN ON *.* TO 'u1'@'localhost';
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:127
REVOKE SYSTEM_VARIABLES_ADMIN ON *.* FROM 'u1'@'localhost';
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:137
CREATE TABLE t_super (c1 INT);
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:138
INSERT INTO t_super VALUES (1), (2);
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:169
REVOKE SUPER ON *.* FROM 'u1'@'localhost';
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:179
CREATE TABLE t_session (c1 INT);
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:180
INSERT INTO t_session VALUES (1), (2);
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:197
GRANT SESSION_VARIABLES_ADMIN ON *.* TO 'u1'@'localhost';
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:223
CREATE DATABASE new_db;
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:228
REVOKE SUPER, SYSTEM_VARIABLES_ADMIN, TABLE_ENCRYPTION_ADMIN ON *.* FROM 'u1'@'localhost';
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:238
GRANT SYSTEM_VARIABLES_ADMIN, TABLE_ENCRYPTION_ADMIN ON *.* TO 'u1'@'localhost';
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:255
DROP TABLE t_super;
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:256
DROP TABLE t_session;
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:257
DROP DATABASE new_db;
--#
-- source: suite/rpl/t/rpl_priv_checks_user_slave_extra_columns.test:70
ALTER TABLE test.t1 ADD COLUMN b INT;
--#
-- source: suite/rpl/t/rpl_priv_checks_user_slave_extra_columns.test:97
CREATE TABLE test.t2 (a INT, b INT, c VARCHAR(50));
--#
-- source: suite/rpl/t/rpl_priv_checks_user_slave_extra_columns.test:103
ALTER TABLE test.t2 DROP COLUMN c;
--#
-- source: suite/rpl/t/rpl_priv_checks_user_slave_extra_columns.test:111
INSERT INTO test.t2 VALUES (1,1,"a string of characters");
--#
-- source: suite/rpl/t/rpl_ps.test:19
create table t1(n char(30));
--#
-- source: suite/rpl/t/rpl_ps.test:21
prepare stmt1 from 'insert into t1 values (?)';
--#
-- source: suite/rpl/t/rpl_ps.test:22
set @var1= "from-master-1";
--#
-- source: suite/rpl/t/rpl_ps.test:23
execute stmt1 using @var1;
--#
-- source: suite/rpl/t/rpl_ps.test:24
set @var1= "from-master-2-'',";
--#
-- source: suite/rpl/t/rpl_ps.test:26
SELECT * FROM t1 ORDER BY n;
--#
-- source: suite/rpl/t/rpl_ps.test:28
set @var2= 'insert into t1 values (concat("from-var-", ?))';
--#
-- source: suite/rpl/t/rpl_ps.test:29
prepare stmt2 from @var2;
--#
-- source: suite/rpl/t/rpl_ps.test:30
set @var1='from-master-3';
--#
-- source: suite/rpl/t/rpl_ps.test:31
execute stmt2 using @var1;
--#
-- source: suite/rpl/t/rpl_ps.test:80
CREATE TABLE t1(db_name CHAR(32), db_col_name CHAR(32));
--#
-- source: suite/rpl/t/rpl_ps.test:82
PREPARE stmt_d_1 FROM 'INSERT INTO t1 VALUES(DATABASE(), @@collation_database)';
--#
-- source: suite/rpl/t/rpl_ps.test:84
EXECUTE stmt_d_1;
--#
-- source: suite/rpl/t/rpl_ps_status_by_worker_index.test:23
LOCK TABLES t1 READ, performance_schema.threads READ;
--#
-- source: suite/rpl/t/rpl_ps_status_by_worker_index.test:32
SELECT COUNT(*) = 1
  FROM performance_schema.threads
  WHERE THREAD_ID IN
    (SELECT THREAD_ID
      FROM performance_schema.replication_applier_status_by_worker)
  AND PROCESSLIST_STATE = "Waiting for table metadata lock";
--#
-- source: suite/rpl/t/rpl_public_key.test:30
GRANT REPLICATION SLAVE ON *.* TO u27122947;
--#
-- source: suite/rpl/t/rpl_public_key.test:53
CHANGE REPLICATION SOURCE TO SOURCE_USER='u27122947', SOURCE_PASSWORD='pwd', SOURCE_PUBLIC_KEY_PATH='';
--#
-- source: suite/rpl/t/rpl_public_key.test:93
CHANGE REPLICATION SOURCE TO SOURCE_USER = 'root', SOURCE_PASSWORD = '', SOURCE_SSL=1;
--#
-- source: suite/rpl/t/rpl_public_key.test:99
DROP USER u27122947;
--#
-- source: suite/rpl/t/rpl_rbr_to_sbr.test:10
CREATE TABLE t1 (a INT, b LONG);
--#
-- source: suite/rpl/t/rpl_rbr_to_sbr.test:12
INSERT INTO t1 VALUES (3,UUID()), (4,UUID());
--#
-- source: suite/rpl/t/rpl_read_size.test:20
CREATE TABLE t1(i INT, t LONGTEXT);
--#
-- source: suite/rpl/t/rpl_read_size.test:33
INSERT INTO t1 VALUES (1, 'start');
--#
-- source: suite/rpl/t/rpl_read_size.test:41
TRUNCATE TABLE performance_schema.file_summary_by_instance;
--#
-- source: suite/rpl/t/rpl_read_size.test:54
INSERT INTO t1 VALUES (1, lpad("foo", 7000, "bar"));
--#
-- source: suite/rpl/t/rpl_read_size.test:97
SELECT @@GLOBAL.rpl_read_size;
--#
-- source: suite/rpl/t/rpl_read_size.test:102
INSERT INTO t1 VALUES (0, "");
--#
-- source: suite/rpl/t/rpl_recovery_replicate_same_server_id.test:47
call mtr.add_suppression("Failed to initialize the connection metadata structure");
--#
-- source: suite/rpl/t/rpl_recovery_replicate_same_server_id.test:48
call mtr.add_suppression("Error during --relay-log-recovery *");
--#
-- source: suite/rpl/t/rpl_recovery_replicate_same_server_id.test:49
CREATE TABLE t1 ( n INT);
--#
-- source: suite/rpl/t/rpl_relay_log_locking.test:62
SET DEBUG_SYNC='now WAIT_FOR receiver_reached_pause_on_queue_event';
--#
-- source: suite/rpl/t/rpl_relay_log_locking.test:84
SET DEBUG_SYNC='now SIGNAL receiver_continue_queuing_event';
--#
-- source: suite/rpl/t/rpl_relay_log_rotation_on_worker_failure.test:77
SET DEBUG_SYNC = "now WAIT_FOR signal.rpl_before_applier_purge_logs";
--#
-- source: suite/rpl/t/rpl_relay_log_rotation_on_worker_failure.test:87
SET DEBUG_SYNC= 'now SIGNAL signal.rpl_unblock_purge';
--#
-- source: suite/rpl/t/rpl_relay_log_rotation_on_worker_failure.test:112
Worker 1 failed executing transaction
The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.
Replica worker thread has failed to apply an event.
Error writing relay log repository data while a thread is being killed
;
--#
-- source: suite/rpl/t/rpl_relay_log_space_limit.test:92
CREATE TABLE t (a LONGBLOB) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_relay_log_space_limit.test:93
INSERT INTO t VALUES (REPEAT('a', 1000));
--#
-- source: suite/rpl/t/rpl_relay_log_space_limit.test:107
INSERT INTO t VALUES (REPEAT('a', 10000));
--#
-- source: suite/rpl/t/rpl_relay_log_space_limit.test:131
INSERT INTO t VALUES (REPEAT('a', 15000));
--#
-- source: suite/rpl/t/rpl_relay_log_space_limit_with_backup_lock.test:50
call mtr.add_suppression("Could not purge binary logs since an.*");
--#
-- source: suite/rpl/t/rpl_relay_log_space_synchronization.test:35
FLUSH LOCAL RELAY LOGS;
--#
-- source: suite/rpl/t/rpl_relay_log_space_synchronization.test:37
SET DEBUG_SYNC="now WAIT_FOR in_purge_index_entry";
--#
-- source: suite/rpl/t/rpl_relay_log_space_synchronization.test:56
SET DEBUG_SYNC="now SIGNAL go_ahead_sql";
--#
-- source: suite/rpl/t/rpl_relayrotate.test:10
call mtr.add_suppression("Replica SQL for channel '': Request to stop replica SQL Thread received while applying a group that has non-transactional changes; waiting for completion of the group");
--#
-- source: suite/rpl/t/rpl_removed_status_vars.test:28
SHOW STATUS LIKE 'Slave_running';
--#
-- source: suite/rpl/t/rpl_removed_status_vars.test:29
SHOW STATUS LIKE 'Slave_retried_transactions';
--#
-- source: suite/rpl/t/rpl_removed_status_vars.test:30
SHOW STATUS LIKE 'Slave_heartbeat_period';
--#
-- source: suite/rpl/t/rpl_removed_status_vars.test:31
SHOW STATUS LIKE 'Slave_received_heartbeats';
--#
-- source: suite/rpl/t/rpl_removed_status_vars.test:32
SHOW STATUS LIKE 'Slave_last_heartbeat';
--#
-- source: suite/rpl/t/rpl_replica_load_tmpdir_not_exist.test:13
call mtr.add_suppression("Replica SQL.*Unable to use replica.s temporary directory.* Error_code: MY-000012");
--#
-- source: suite/rpl/t/rpl_replica_read_lock.test:51
CALL mtr.add_suppression("Replica SQL for channel.*Consider raising the value of the replica_transaction_retries variable.*");
--#
-- source: suite/rpl/t/rpl_replica_read_lock.test:52
CALL mtr.add_suppression("Replica SQL for channel.*The replica coordinator and worker threads are stopped.*");
--#
-- source: suite/rpl/t/rpl_replica_read_lock.test:66
CREATE TABLE t1 (a INT PRIMARY KEY, b INT) ENGINE=innodb;
--#
-- source: suite/rpl/t/rpl_replica_read_lock.test:69
CREATE TABLE t1 (a INT, b INT, key(a)) ENGINE=innodb;
--#
-- source: suite/rpl/t/rpl_replica_read_lock.test:72
CREATE TABLE t1 (a INT, b INT, KEY(a), KEY(b)) ENGINE=innodb;
--#
-- source: suite/rpl/t/rpl_replica_read_lock.test:73
INSERT INTO t1 VALUES (10, 10), (10, 20), (10, 30), (20, 10), (20, 20);
--#
-- source: suite/rpl/t/rpl_replica_read_lock.test:76
CREATE TABLE t1 (a INT, b INT) ENGINE=innodb;
--#
-- source: suite/rpl/t/rpl_replica_read_lock.test:79
INSERT INTO t1 VALUES (10, 10), (20, 20);
--#
-- source: suite/rpl/t/rpl_replica_read_lock.test:99
SELECT * FROM t1 WHERE b = 20 FOR UPDATE;
--#
-- source: suite/rpl/t/rpl_replica_read_lock.test:102
"select count_transactions_retries from
  performance_schema.replication_applier_status",count_transactions_retries, 1);
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_column_populated_with_json_function.test:92
CREATE TABLE `log_data` (
      `id` INT UNSIGNED NOT NULL,
      `data` MEDIUMTEXT NOT NULL,
      `gcol` JSON GENERATED ALWAYS AS (json_extract(`data`,'$.x')) STORED
    ) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_column_populated_with_json_function.test:102
SET @@SESSION.binlog_row_image = 'FULL';
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_column_populated_with_json_function.test:129
CREATE TABLE `log_data` (
      `id` INT UNSIGNED NOT NULL,
      `data` MEDIUMTEXT NOT NULL,
      PRIMARY KEY (`id`)
    ) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_column_populated_with_json_function.test:138
CREATE TABLE `log_data` (
      `id` INT UNSIGNED NOT NULL,
      `data` MEDIUMTEXT NOT NULL,
      `gcol` JSON GENERATED ALWAYS AS (json_extract(`data`,'$.x')) STORED,
      PRIMARY KEY (`id`)
    ) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_column_populated_with_json_function.test:180
SET @@SESSION.binlog_row_image='FULL';
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_column_populated_with_json_function.test:190
INSERT INTO log_data (id, data) VALUES(1, '{"x":"aaa"}');
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_column_populated_with_json_function.test:202
UPDATE log_data SET data = '{}';
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_column_populated_with_json_function.test:212
UPDATE log_data SET data='{"x":"a"}';
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_column_populated_with_json_function.test:225
DELETE FROM log_data WHERE data = '{"x":"a"}';
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_column_populated_with_json_function.test:236
DROP TABLE log_data;
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_columns.test:57
CREATE TABLE `log_data` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `series` INT UNSIGNED NOT NULL,
  `tm_ts` VARCHAR(14) DEFAULT NULL,
  `data` BLOB,
  `v1_gcol` INT GENERATED ALWAYS AS (`series` + 1) VIRTUAL NOT NULL,
  `s1_gcol` INT GENERATED ALWAYS AS (`series` + 1) STORED NOT NULL,
  `v2_gcol` INT GENERATED ALWAYS AS (`series` + 2) VIRTUAL NOT NULL,
  `s2_gcol` INT GENERATED ALWAYS AS (`series` + 2) STORED NOT NULL,
  PRIMARY KEY (`id`),
  KEY `v1_idx` (`v1_gcol`),
  KEY `s1_idx` (`s1_gcol`)
) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_columns.test:74
ALTER TABLE
  `log_data`
MODIFY
  `v1_gcol` INT GENERATED ALWAYS AS (`series` - 1) VIRTUAL NOT NULL,
MODIFY
  `s1_gcol` INT GENERATED ALWAYS AS (`series` - 1) STORED NOT NULL,
MODIFY
  `v2_gcol` INT GENERATED ALWAYS AS (`series` + 3) VIRTUAL NOT NULL,
MODIFY
  `s2_gcol` INT GENERATED ALWAYS AS (`series` + 3) STORED NOT NULL,
ADD
  COLUMN `s_len` INT GENERATED ALWAYS AS (
    LENGTH(`data`)
  ) STORED,
ADD
  COLUMN `s_date` DATE GENERATED ALWAYS AS (
    CAST(`tm_ts` AS DATE)
  ) STORED,
ADD
  COLUMN `v_date` DATE GENERATED ALWAYS AS (
    CAST(`tm_ts` AS DATE)
  ) VIRTUAL,
ADD
  COLUMN `s_hash` char(64) GENERATED ALWAYS AS (
    SHA2(
      HEX(`data`), 256
    )
  ) STORED,
ADD
  COLUMN `v_hash` char(64) GENERATED ALWAYS AS (
    SHA2(
      HEX(`data`), 256
    )
  ) VIRTUAL,
ADD
  KEY `k_s_len` (s_len),
ADD
  KEY `k_s_date` (s_date),
ADD
  KEY `k_v_date`(v_date),
ADD
  KEY `k_s_hash`(s_hash),
ADD
  KEY `k_v_hash`(v_hash);
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_columns.test:123
INSERT INTO `log_data` (`series`, `tm_ts`, `data`)
SELECT *
FROM
  (
    WITH RECURSIVE sequence AS (
      SELECT
        1 AS level
      UNION ALL
      SELECT
        level + 1
      FROM
        sequence
      WHERE
        level < 10
    )
    SELECT
      1,
      CURDATE()+ 0,
      REPEAT(
        rand(),
        3
      )
    FROM
      sequence
  ) AS F;
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_columns.test:169
UPDATE `log_data` SET `tm_ts` = "20210101", `series` = 2;
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_columns.test:191
DELETE FROM `log_data` WHERE `id` < 11;
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_columns.test:201
DROP TABLE `log_data`;
--#
-- source: suite/rpl/t/rpl_replicate_event_after_sync_stage.test:23
SET DEBUG_SYNC = 'before_sync_binlog_file WAIT_FOR continue';
--#
-- source: suite/rpl/t/rpl_replication_observers_example_before_dml.test:20
CREATE TABLE t2 (c1 char(50) NOT NULL PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_replication_observers_example_plugin.test:37
CREATE TABLE t1 (c1 INT PRIMARY KEY) Engine=InnoDB;
--#
-- source: suite/rpl/t/rpl_replication_observers_example_plugin.test:39
INSERT t1 VALUES(1);
--#
-- source: suite/rpl/t/rpl_replication_observers_example_plugin.test:42
INSERT t1 VALUES(2);
--#
-- source: suite/rpl/t/rpl_replication_observers_example_plugin_channels_initialization.test:12
CALL mtr.add_suppression('For the creation of replication channels the server *');
--#
-- source: suite/rpl/t/rpl_replication_observers_example_plugin_channels_initialization.test:16
SET @original_slave_server_id= @@GLOBAL.server_id;
--#
-- source: suite/rpl/t/rpl_replication_observers_example_plugin_ongoing_transaction.test:109
SET DEBUG_SYNC='now SIGNAL continue_commit';
--#
-- source: suite/rpl/t/rpl_report.test:9
select * from performance_schema.global_variables where variable_name like 'report_host';
--#
-- source: suite/rpl/t/rpl_report.test:10
select * from performance_schema.global_variables where variable_name like 'report_port';
--#
-- source: suite/rpl/t/rpl_report.test:11
select * from performance_schema.global_variables where variable_name like 'report_user';
--#
-- source: suite/rpl/t/rpl_report.test:12
select * from performance_schema.global_variables where variable_name like 'report_password';
--#
-- source: suite/rpl/t/rpl_require_table_primary_key_check_behavior.test:101
CHANGE REPLICATION SOURCE TO REQUIRE_TABLE_PRIMARY_KEY_CHECK = STREAM FOR CHANNEL 'channel_1';
--#
-- source: suite/rpl/t/rpl_require_table_primary_key_check_behavior.test:212
CHANGE REPLICATION SOURCE TO REQUIRE_TABLE_PRIMARY_KEY_CHECK = OFF FOR CHANNEL 'channel_1';
--#
-- source: suite/rpl/t/rpl_require_table_primary_key_check_behavior.test:220
CREATE TABLE t4 (a INT PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_require_table_primary_key_check_behavior.test:249
CHANGE REPLICATION SOURCE TO REQUIRE_TABLE_PRIMARY_KEY_CHECK = GENERATE FOR CHANNEL 'channel_1';
--#
-- source: suite/rpl/t/rpl_require_table_primary_key_check_behavior.test:279
CREATE TABLE t7 (a INT);
--#
-- source: suite/rpl/t/rpl_require_table_primary_key_check_behavior.test:313
CALL mtr.add_suppression(".*Unable to create or change a table without a primary key*");
--#
-- source: suite/rpl/t/rpl_reset_slave_all.test:17
CREATE TABLE t1 (c1 INT KEY) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_reset_slave_all.test:45
CALL mtr.add_suppression(".*worker thread retried transaction 1 time.*");
--#
-- source: suite/rpl/t/rpl_reset_slave_all.test:46
CALL mtr.add_suppression(".*The replica coordinator and worker threads are "
                         "stopped, possibly leaving data in inconsistent.*");
--#
-- source: suite/rpl/t/rpl_reset_slave_fail.test:36
call mtr.add_suppression("File '.*slave-relay-bin.");
--#
-- source: suite/rpl/t/rpl_reset_slave_fail.test:37
call mtr.add_suppression("Could not open log file");
--#
-- source: suite/rpl/t/rpl_reset_slave_fail.test:38
call mtr.add_suppression("Failed to open the relay log");
--#
-- source: suite/rpl/t/rpl_reset_slave_fail.test:39
call mtr.add_suppression("Replica failed to initialize applier metadata structure");
--#
-- source: suite/rpl/t/rpl_reset_slave_fail.test:40
call mtr.add_suppression("Could not find target log file mentioned in applier metadata in the index file");
--#
-- source: suite/rpl/t/rpl_reset_slave_fail.test:41
call mtr.add_suppression("Failed to initialize the applier metadata repository structure");
--#
-- source: suite/rpl/t/rpl_reset_slave_fail.test:43
call mtr.add_suppression("Failed to create or recover replication info repositories");
--#
-- source: suite/rpl/t/rpl_reset_slave_fail.test:44
call mtr.add_suppression("listed in the index, but failed to stat");
--#
-- source: suite/rpl/t/rpl_reset_slave_fail.test:45
call mtr.add_suppression("Error counting relay log space");
--#
-- source: suite/rpl/t/rpl_rewrite_db_filter.test:11
CREATE DATABASE rewrite;
--#
-- source: suite/rpl/t/rpl_rewrite_db_filter.test:17
DROP DATABASE rewrite;
--#
-- source: suite/rpl/t/rpl_rewrite_db_filter_counter.test:61
SELECT COUNTER=6
  FROM performance_schema.replication_applier_filters
  WHERE CHANNEL_NAME = '' AND FILTER_NAME = 'REPLICATE_REWRITE_DB';
--#
-- source: suite/rpl/t/rpl_rewrite_db_filter_counter.test:65
SELECT COUNT(*) FROM db2.t1;
--#
-- source: suite/rpl/t/rpl_rewrite_db_per_channel_filter.test:64
CREATE DATABASE rewrite_db1;
--#
-- source: suite/rpl/t/rpl_rewrite_db_per_channel_filter.test:71
CREATE TABLE db2.t1(a int primary key);
--#
-- source: suite/rpl/t/rpl_rewrite_db_per_channel_filter.test:107
CREATE DATABASE rewrite_db3;
--#
-- source: suite/rpl/t/rpl_rewrite_db_per_channel_filter.test:114
CREATE TABLE db4.t1(a int primary key);
--#
-- source: suite/rpl/t/rpl_rewrite_db_per_channel_filter.test:149
DROP DATABASE rewrite_db1;
--#
-- source: suite/rpl/t/rpl_rewrite_db_per_channel_filter.test:159
DROP DATABASE rewrite_db3;
--#
-- source: suite/rpl/t/rpl_roles.test:22
GRANT r3 TO u1@localhost;
--#
-- source: suite/rpl/t/rpl_roles.test:23
ALTER USER u1@localhost DEFAULT ROLE ALL;
--#
-- source: suite/rpl/t/rpl_roles.test:35
REVOKE r3 FROM u1@localhost;
--#
-- source: suite/rpl/t/rpl_roles.test:42
ALTER USER u1@localhost DEFAULT ROLE NONE;
--#
-- source: suite/rpl/t/rpl_roles.test:56
call mtr.add_suppression(".*Replica I/O for channel '': Source command COM_REGISTER_REPLICA failed.*");
--#
-- source: suite/rpl/t/rpl_roles.test:62
CREATE ROLE r4;
--#
-- source: suite/rpl/t/rpl_roles.test:63
GRANT REPLICATION SLAVE ON *.* TO r4;
--#
-- source: suite/rpl/t/rpl_roles.test:64
GRANT r4 to u1@localhost;
--#
-- source: suite/rpl/t/rpl_roles.test:69
CHANGE REPLICATION SOURCE TO SOURCE_USER='u1';
--#
-- source: suite/rpl/t/rpl_roles.test:95
CREATE USER u2@localhost DEFAULT ROLE r1, r2;
--#
-- source: suite/rpl/t/rpl_roles.test:96
CREATE USER u3@localhost DEFAULT ROLE r1;
--#
-- source: suite/rpl/t/rpl_roles.test:110
ALTER USER u2@localhost DEFAULT ROLE NONE;
--#
-- source: suite/rpl/t/rpl_roles.test:112
ALTER USER u2@localhost DEFAULT ROLE r1;
--#
-- source: suite/rpl/t/rpl_roles.test:113
GRANT r2 TO u3@localhost;
--#
-- source: suite/rpl/t/rpl_roles.test:114
ALTER USER u3@localhost DEFAULT ROLE ALL;
--#
-- source: suite/rpl/t/rpl_roles.test:116
ALTER USER u3@localhost DEFAULT ROLE r2;
--#
-- source: suite/rpl/t/rpl_roles.test:133
DROP ROLE r1, r2, r3,r4;
--#
-- source: suite/rpl/t/rpl_roles.test:142
CHANGE REPLICATION SOURCE TO SOURCE_USER='root';
--#
-- source: suite/rpl/t/rpl_rotate_purge_deadlock.test:29
create table t1 (f text) engine=innodb;
--#
-- source: suite/rpl/t/rpl_rotate_purge_deadlock.test:30
SET DEBUG_SYNC = 'at_purge_logs_before_date WAIT_FOR rotated';
--#
-- source: suite/rpl/t/rpl_rotate_purge_deadlock.test:36
SELECT COUNT(*) = 1 FROM INFORMATION_SCHEMA.PROCESSLIST
    WHERE STATE like "debug sync point: at_purge_logs_before_date%";
--#
-- source: suite/rpl/t/rpl_rotate_purge_deadlock.test:43
insert into t1 set f=repeat('b', 4096);
--#
-- source: suite/rpl/t/rpl_rotate_purge_deadlock.test:48
SET DEBUG_SYNC = 'now SIGNAL rotated';
--#
-- source: suite/rpl/t/rpl_rotate_purge_deadlock.test:88
SELECT COUNT(*) = 1 FROM INFORMATION_SCHEMA.PROCESSLIST
    WHERE command like 'Binlog Dump%' and STATE like "Source has sent all binlog to replica%";
--#
-- source: suite/rpl/t/rpl_row_NOW.test:18
create database if not exists mysqltest1;
--#
-- source: suite/rpl/t/rpl_row_NOW.test:19
DROP TABLE IF EXISTS mysqltest1.t1;
--#
-- source: suite/rpl/t/rpl_row_NOW.test:24
CREATE TABLE mysqltest1.t1 (n MEDIUMINT NOT NULL AUTO_INCREMENT,
                      a TIMESTAMP DEFAULT '2005-05-05 01:01:01',
                      b TIMESTAMP DEFAULT '2005-05-05 01:01:01',
                      PRIMARY KEY(n));
--#
-- source: suite/rpl/t/rpl_row_NOW.test:29
CREATE FUNCTION mysqltest1.f1() RETURNS TIMESTAMP
BEGIN
  DECLARE v1 INT DEFAULT 300;
  WHILE v1 > 0 DO
     SET v1 = v1 - 1;
  END WHILE;  
  RETURN NOW();
END|
delimiter ;|

INSERT INTO mysqltest1.t1 VALUES(NULL,NOW(),mysqltest1.f1());

delimiter;
--#
-- source: suite/rpl/t/rpl_row_USER.test:26
CREATE USER tester IDENTIFIED BY 'test', ''@'localhost%';
--#
-- source: suite/rpl/t/rpl_row_USER.test:27
GRANT ALL ON mysqltest1.* TO 'tester'@'%';
--#
-- source: suite/rpl/t/rpl_row_USER.test:28
GRANT ALL ON mysqltest1.* TO ''@'localhost%';
--#
-- source: suite/rpl/t/rpl_row_USER.test:33
CREATE TABLE mysqltest1.t1 (a INT, users VARCHAR(255), PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_USER.test:34
INSERT INTO mysqltest1.t1 VALUES(1,USER());
--#
-- source: suite/rpl/t/rpl_row_USER.test:35
INSERT INTO mysqltest1.t1 VALUES(2,CURRENT_USER());
--#
-- source: suite/rpl/t/rpl_row_USER.test:37
CREATE PROCEDURE mysqltest1.p1()
BEGIN
 INSERT INTO mysqltest1.t1 VALUES(3,USER());
 INSERT INTO mysqltest1.t1 VALUES(4,CURRENT_USER());
END|
DELIMITER ;|

CALL mysqltest1.p1();
connection master;
SELECT * FROM mysqltest1.t1 ORDER BY a;
--source include/rpl/sync_to_replica.inc
SELECT * FROM mysqltest1.t1 ORDER BY a;

connection master;



disconnect m_1;
DROP DATABASE mysqltest1;
REVOKE ALL ON mysqltest1.* FROM 'tester'@'%';
REVOKE ALL ON mysqltest1.* FROM ''@'localhost%';
DROP USER tester@'%';
DROP USER ''@'localhost%';

--source include/rpl/sync_to_replica.inc


connection master;
--disable_warnings
DROP DATABASE IF EXISTS mysqltest1;
CREATE DATABASE mysqltest1;
--enable_warnings


CREATE USER 'tester1'@'' IDENTIFIED BY 'test';
GRANT ALL ON mysqltest1.* TO 'tester1'@'';
FLUSH PRIVILEGES;
connect (m_2,localhost,tester1,test,mysqltest1);

connection m_2;
CREATE TABLE mysqltest1.t1 (a INT, users VARCHAR(255), PRIMARY KEY(a));
INSERT INTO mysqltest1.t1 VALUES(1,USER());
INSERT INTO mysqltest1.t1 VALUES(2,CURRENT_USER());
DELIMITER;
--#
-- source: suite/rpl/t/rpl_row_USER.test:81
CREATE PROCEDURE mysqltest1.p1()
BEGIN
 INSERT INTO mysqltest1.t1 VALUES(3,USER());
 INSERT INTO mysqltest1.t1 VALUES(4,CURRENT_USER());
END|
DELIMITER ;|

CALL mysqltest1.p1();
connection master;
SELECT * FROM mysqltest1.t1 ORDER BY a;
--source include/rpl/sync_to_replica.inc
SELECT * FROM mysqltest1.t1 ORDER BY a;

connection master;


disconnect m_2;
DROP DATABASE mysqltest1;
REVOKE ALL ON mysqltest1.* FROM 'tester1'@'';
DROP USER tester1@'';

--source include/rpl/sync_to_replica.inc


--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:18
CREATE DATABASE test_ignore;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:26
USE test_ignore;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:29
INSERT INTO t2 VALUES (3,3), (4,4);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:40
DROP DATABASE test_ignore;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:56
UPDATE t1 SET a=99 WHERE a = 0;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:68
call mtr.add_suppression("Replica SQL.*Could not execute Update_rows event on table test.t1.* Error_code: 1032");
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:88
INSERT INTO t1 VALUES (7),(8),(9);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:103
CREATE TABLE t1 (a BIT(1), b INT) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:108
SELECT HEX(a),b FROM t1;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:113
UPDATE t1 SET a=0 WHERE b=2;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:132
CREATE TABLE t1_myisam (k INT, a BIT(1), b BIT(9)) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:133
CREATE TABLE t1_innodb (k INT, a BIT(1), b BIT(9)) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:134
CREATE TABLE t2_myisam (k INT, a BIT(1) NOT NULL, b BIT(4) NOT NULL) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:135
CREATE TABLE t2_innodb (k INT, a BIT(1) NOT NULL, b BIT(4) NOT NULL) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:138
ALTER TABLE t1_myisam ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:139
ALTER TABLE t1_innodb ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:140
ALTER TABLE t2_myisam ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:141
ALTER TABLE t2_innodb ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:146
INSERT INTO t1_myisam VALUES(1, b'0', 257);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:147
INSERT INTO t1_myisam VALUES(2, b'1', 256);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:148
INSERT INTO t1_innodb VALUES(1, b'0', 257);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:149
INSERT INTO t1_innodb VALUES(2, b'1', 256);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:150
SELECT k, HEX(a),HEX(b) FROM t1_myisam;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:151
SELECT k, HEX(a),HEX(b) FROM t1_innodb;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:152
INSERT INTO t2_myisam VALUES(1, b'0', 9);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:153
INSERT INTO t2_myisam VALUES(2, b'1', 8);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:154
INSERT INTO t2_innodb VALUES(1, b'0', 9);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:155
INSERT INTO t2_innodb VALUES(2, b'1', 8);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:156
SELECT k, HEX(a),HEX(b) FROM t2_myisam;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:157
SELECT k, HEX(a),HEX(b) FROM t2_innodb;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:167
UPDATE t1_myisam SET a=0 WHERE k=2;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:169
UPDATE t1_innodb SET a=0 WHERE k=2;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:171
UPDATE t2_myisam SET a=0 WHERE k=2;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:173
UPDATE t2_innodb SET a=0 WHERE k=2;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:184
DROP TABLE IF EXISTS t1_myisam, t1_innodb, t2_myisam, t2_innodb;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:241
CREATE TABLE t1 (a INT PRIMARY KEY, b SET('master','slave'));
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:242
INSERT INTO t1 VALUES (1,'master,slave'), (2,'master,slave');
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:245
UPDATE t1 SET a = 5, b = 'slave' WHERE a = 1;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:253
UPDATE t1 SET a = 5, b = 'master' WHERE a = 1;
--#
-- source: suite/rpl/t/rpl_row_basic_8partition.test:57
ALTER TABLE t1 MODIFY vc TEXT;
--#
-- source: suite/rpl/t/rpl_row_basic_8partition.test:138
CREATE TABLE t1 (id MEDIUMINT NOT NULL, b1 BIT(8), vc VARCHAR(255), 
                 bc CHAR(255), d DECIMAL(10,4) DEFAULT 0, 
                 f FLOAT DEFAULT 0, total BIGINT UNSIGNED, 
                 y YEAR, t DATE)
                 PARTITION BY HASH( YEAR(t) ) 
                 PARTITIONS 4;
--#
-- source: suite/rpl/t/rpl_row_colSize.test:96
'01','02','03','04','05','06','07','08','09',
            '11','12','13','14','15','16','17','18','19',
            '21','22','23','24','25','26','27','28','29',
            '31','32','33','34','35','36','37','38','39',
            '41','42','43','44','45','46','47','48','49',
            '51','52','53','54','55','56','57','58','59',
            '61','62','63','64','65','66','67','68','69',
            '71','72','73','74','75','76','77','78','79',
            '81','82','83','84','85','86','87','88','89',
            '91','92','93','94','95','96','97','98','99',
            '101','102','103','104','105','106','107','108','109',
            '111','112','113','114','115','116','117','118','119',
            '121','122','123','124','125','126','127','128','129',
            '131','132','133','134','135','136','137','138','139',
            '141','142','143','144','145','146','147','148','149',
            '151','152','153','154','155','156','157','158','159',
            '161','162','163','164','165','166','167','168','169',
            '171','172','173','174','175','176','177','178','179',
            '181','182','183','184','185','186','187','188','189',
            '191','192','193','194','195','196','197','198','199',
            '201','202','203','204','205','206','207','208','209',
            '211','212','213','214','215','216','217','218','219',
            '221','222','223','224','225','226','227','228','229',
            '231','232','233','234','235','236','237','238','239',
            '241','242','243','244','245','246','247','248','249',
            '251','252','253','254','255','256','257','258','259',
            '261','262','263','264','265','266','267','268','269',
            '271','272','273','274','275','276','277','278','279',
            '281','282','283','284','285','286','287','288','289',
            '291','292','293','294','295','296','297','298','299'
            ));
--#
-- source: suite/rpl/t/rpl_row_colSize.test:160
call mtr.add_suppression("Replica SQL.*Table definition on source and replica does not match: Column 0 ...e mismatch.* Error_code: MY-001535");
--#
-- source: suite/rpl/t/rpl_row_colSize.test:161
call mtr.add_suppression("Replica SQL.*Column 1 .* of table .test.t1. cannot be converted from type.* Error_code: MY-013146");
--#
-- source: suite/rpl/t/rpl_row_col_conversion.test:33
CREATE TABLE t1 (col MEDIUMTEXT);
--#
-- source: suite/rpl/t/rpl_row_col_conversion.test:39
CREATE TABLE t1 (col LONGTEXT);
--#
-- source: suite/rpl/t/rpl_row_col_conversion.test:42
INSERT INTO t1(col) VALUES (REPEAT('a',65534)), (REPEAT('b',65535)), (REPEAT('c',65536)), (REPEAT('d',100000));
--#
-- source: suite/rpl/t/rpl_row_conflicts.test:11
call mtr.add_suppression("Replica: Can\'t find record in \'t1\' Error_code: .*");
--#
-- source: suite/rpl/t/rpl_row_corrupt.test:26
CREATE TABLE t1(a varchar(40000))ENGINE=INNODB CHARACTER SET latin1;
--#
-- source: suite/rpl/t/rpl_row_corrupt.test:27
INSERT INTO t1 VALUES (REPEAT('a',37000));
--#
-- source: suite/rpl/t/rpl_row_corrupt.test:28
INSERT INTO t1 VALUES (REPEAT('b',32543));
--#
-- source: suite/rpl/t/rpl_row_crash_safe.test:14
call mtr.add_suppression("Recovery from source pos .* and file master-bin.000001");
--#
-- source: suite/rpl/t/rpl_row_crash_safe.test:16
call mtr.add_suppression("allocated tablespace .*, old maximum was .*");
--#
-- source: suite/rpl/t/rpl_row_find_row.test:26
CREATE TABLE t (a int, b int, c int, key(b));
--#
-- source: suite/rpl/t/rpl_row_find_row.test:36
INSERT INTO t VALUES (4,3,4);
--#
-- source: suite/rpl/t/rpl_row_find_row.test:61
CREATE TABLE t1 (c1 INT NOT NULL, c2 INT NOT NULL, c3 INT, UNIQUE KEY(c1,c3), KEY(c2));
--#
-- source: suite/rpl/t/rpl_row_find_row.test:63
INSERT INTO t1(c1,c2) VALUES(1,2);
--#
-- source: suite/rpl/t/rpl_row_find_row.test:64
UPDATE t1 SET c1=1000 WHERE c2=2;
--#
-- source: suite/rpl/t/rpl_row_find_row.test:78
CREATE TABLE t1 ( id INT, KEY idx_id(id) );
--#
-- source: suite/rpl/t/rpl_row_find_row.test:84
ALTER TABLE t1 ALTER INDEX idx_id INVISIBLE;
--#
-- source: suite/rpl/t/rpl_row_find_row.test:91
SELECT table_name, index_name, is_visible
FROM information_schema.statistics
WHERE index_name = 'idx_id';
--#
-- source: suite/rpl/t/rpl_row_find_row.test:105
SELECT * FROM sys.schema_unused_indexes WHERE index_name = 'idx_id';
--#
-- source: suite/rpl/t/rpl_row_find_row.test:108
SELECT rows_selected
FROM sys.schema_index_statistics
WHERE index_name = 'idx_id';
--#
-- source: suite/rpl/t/rpl_row_find_row_myisam.test:26
CREATE TABLE t (a int, b int, c int, key(b)) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_row_find_row_myisam.test:51
CREATE TABLE t2 (col4 CHAR(25) DEFAULT NULL,
                 col1 BIGINT,
                 col2 TINYINT NOT NULL,
                 col5 VARCHAR(25) DEFAULT ''
                ) ENGINE = myisam;
--#
-- source: suite/rpl/t/rpl_row_find_row_myisam.test:57
ALTER TABLE t2 ADD INDEX idx1 ( col4 ) , ADD UNIQUE INDEX idx2 ( col5 );
--#
-- source: suite/rpl/t/rpl_row_find_row_myisam.test:58
INSERT INTO t2 ( col4 , col2 ) VALUES ( 'Hello', -77 ) ;
--#
-- source: suite/rpl/t/rpl_row_find_row_myisam.test:59
UPDATE t2 SET col1 = 13 WHERE col2 = -77;
--#
-- source: suite/rpl/t/rpl_row_func001.test:27
create table test.t1 (a int, PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_func001.test:30
create function test.f1(i int) returns int
begin
insert into test.t1 values(i);
return 0;
end//
delimiter ;//

select test.f1(1);
select test.f1(2);
select * from test.t1;

save_master_pos;
--source include/rpl/sync_to_replica.inc
connection slave;

select * from test.t1;

connection master;






DROP FUNCTION test.f1;
DROP TABLE test.t1;
--source include/rpl/sync_to_replica.inc


--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_row_func002.test:35
CREATE TABLE test.t1 (a INT NOT NULL AUTO_INCREMENT, t TIMESTAMP, t2 TIMESTAMP, PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_func002.test:36
CREATE TABLE test.t2 (a INT NOT NULL AUTO_INCREMENT, t TIMESTAMP, t2 TIMESTAMP, PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_generated_invisible_primary_key.test:27
SET show_gipk_in_create_table_and_information_schema = ON;
--#
-- source: suite/rpl/t/rpl_row_generated_invisible_primary_key.test:31
SET show_gipk_in_create_table_and_information_schema = OFF;
--#
-- source: suite/rpl/t/rpl_row_generated_invisible_primary_key.test:64
SET SESSION sql_generate_invisible_primary_key =
              @saved_session_sql_generate_invisible_primary_key;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:17
CREATE TABLE t2 (c1 INT PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:18
CREATE TABLE t3 (c1 INT UNIQUE KEY NOT NULL);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:19
CREATE TABLE t4 (c1 INT KEY);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:31
UPDATE t1 SET c1= 6;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:35
UPDATE t2 SET c1= 6;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:39
UPDATE t3 SET c1= 6;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:43
UPDATE t4 SET c1= 6;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:50
CREATE TABLE t5(c1 INT, c2 INT, KEY(c2));
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:51
INSERT INTO t5 VALUES (1,1),(2,2),(3,1),(4,NULL),(5,2),(6,3);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:52
DELETE FROM t5 ORDER BY c1;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:58
CREATE TABLE t5(c1 BIGINT, c2 BIGINT, KEY(c2));
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:66
CREATE TABLE t5(c1 INT, c2 VARCHAR(20), KEY(c2));
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:67
INSERT INTO t5 VALUES (1,"value1"),(2,"value2"),(3,"value1"),(4,NULL),(5,"value2"),(6,"value3");
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:75
CREATE TABLE t5(c1 INT, c2 INT, c3 VARCHAR(20), KEY(c2,c3));
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:76
INSERT INTO t5 VALUES (1,1,"ab"),(2,2,"cde"),(3,1,"12345"),(4,4,"random"),(5,NULL,NULL),(6,5,NULL),(7,NULL,"lmnopqr");
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:87
call mtr.add_suppression("Could not execute Delete_rows event on table test.t6");
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:88
call mtr.add_suppression("Could not execute Update_rows event on table test.t6");
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:89
call mtr.add_suppression("Can't find record in 't6'");
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:99
CREATE TABLE t6(num INT, year INT, KEY year (year))
    PARTITION BY HASH(num) PARTITIONS 5;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:101
INSERT INTO t6 VALUES(6, 1977);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:102
INSERT INTO t6 VALUES(1, 1983);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:103
INSERT INTO t6 VALUES(9, 1977);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:106
DELETE FROM t6 WHERE num= 9;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:110
UPDATE t6 SET num= 10 WHERE num= 9;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:128
INSERT INTO t6 VALUES(9, 1987);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:129
INSERT INTO t6 VALUES(9, 9);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:130
INSERT INTO t6 VALUES(9, 1555555500);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:150
CREATE TABLE t6(num INT, year INT, num_2 INT, KEY year (year))
    PARTITION BY HASH(num_2-num) PARTITIONS 5;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:152
INSERT INTO t6 VALUES(6, 1977, 1);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:153
INSERT INTO t6 VALUES(1, 1983, 2);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:154
INSERT INTO t6 VALUES(9, 1977, 1);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:155
INSERT INTO t6 VALUES(9, 1983, 1);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:156
INSERT INTO t6 VALUES(9, 1977, 3);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:159
DELETE FROM t6 WHERE num_2= 1;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:163
UPDATE t6 SET num= 10 WHERE num_2= 1;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:181
INSERT INTO t6 VALUES(10, 1977);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:185
DELETE FROM t6 WHERE num= 10;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:189
UPDATE t6 SET num= 9 WHERE num= 10;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:212
DROP TABLE IF EXISTS t1, t2, t3, t4;
--#
-- source: suite/rpl/t/rpl_row_idempotency.test:11
call mtr.add_suppression("Can.t find record in .t[12].* Error_code: MY-001032");
--#
-- source: suite/rpl/t/rpl_row_idempotency.test:12
call mtr.add_suppression("Cannot delete or update a parent row: a foreign key constraint fails .* Error_code: MY-001451");
--#
-- source: suite/rpl/t/rpl_row_idempotency.test:13
call mtr.add_suppression("Cannot add or update a child row: a foreign key constraint fails .* Error_code: MY-001452");
--#
-- source: suite/rpl/t/rpl_row_idempotency.test:14
call mtr.add_suppression("Duplicate entry '1' for key 'ti1.PRIMARY'.* Error_code: MY-001062.*");
--#
-- source: suite/rpl/t/rpl_row_image_check_for_insert_select.test:27
SET @old_binlog_row_image= @@binlog_row_image;
--#
-- source: suite/rpl/t/rpl_row_image_check_for_insert_select.test:36
SET @old_transaction_isolation= @@session.transaction_isolation;
--#
-- source: suite/rpl/t/rpl_row_image_check_for_insert_select.test:37
SET SESSION transaction_isolation='READ-COMMITTED';
--#
-- source: suite/rpl/t/rpl_row_image_check_for_insert_select.test:46
CREATE DATABASE a;
--#
-- source: suite/rpl/t/rpl_row_image_check_for_insert_select.test:47
CREATE DATABASE b;
--#
-- source: suite/rpl/t/rpl_row_image_check_for_insert_select.test:49
CREATE TABLE a.test (id INT PRIMARY KEY, name VARCHAR(50) DEFAULT NULL, age BIGINT)ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_row_image_check_for_insert_select.test:50
CREATE TABLE b.test (id INT PRIMARY KEY, name VARCHAR(50) DEFAULT NULL, age BIGINT)ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_row_image_check_for_insert_select.test:71
DROP DATABASE a;
--#
-- source: suite/rpl/t/rpl_row_image_check_for_insert_select.test:72
DROP DATABASE b;
--#
-- source: suite/rpl/t/rpl_row_image_check_for_insert_select.test:77
SET SESSION binlog_row_image= @old_binlog_row_image;
--#
-- source: suite/rpl/t/rpl_row_image_check_for_insert_select.test:78
SET SESSION transaction_isolation= @old_transaction_isolation;
--#
-- source: suite/rpl/t/rpl_row_img_idx_full.test:27
CALL mtr.add_suppression(".*Worker.*failed executing transaction.*at source log .*, end_log_pos.*Deadlock found when trying to get lock.*");
--#
-- source: suite/rpl/t/rpl_row_img_misc.test:11
CREATE TABLE t0 ( col1 INT NOT NULL, col2 INT ) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_row_img_misc.test:12
INSERT INTO t0 (col1,col2) VALUES (4,7),(4,8);
--#
-- source: suite/rpl/t/rpl_row_img_misc.test:17
CREATE TABLE t1 (col3 DECIMAL(35,0) DEFAULT NULL, 
                 col1 INT NOT NULL, 
                 col2 INT NOT NULL DEFAULT '0', 
                 PRIMARY KEY (col1)) 
  ENGINE=MyISAM DEFAULT CHARSET=latin1 ;
--#
-- source: suite/rpl/t/rpl_row_img_misc.test:23
SET SESSION BINLOG_ROW_IMAGE = minimal;
--#
-- source: suite/rpl/t/rpl_row_img_misc.test:26
REPLACE INTO t1 ( col1,col2) SELECT col1,col2 FROM t0;
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:28
call mtr.add_suppression("Replica: Can\'t find record in \'t\' Error_code: MY-001032");
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:29
call mtr.add_suppression("Replica SQL for channel '': .*Could not execute Update_rows event on table test.t; Can.t find record in .t.* Error_code: MY-001032");
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:53
CREATE TABLE t (c1 int, c2 int, c3 blob, primary key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:80
SET @img_types= 'MINIMAL NOBLOB FULL';
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:88
SET @index_types= 'UK-NOT-NULL PK UK K NONE';
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:105
CREATE TABLE t (c1 int, c2 int, c3 blob);
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:110
CREATE TABLE t (c1 int, c2 int, c3 blob, key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:115
CREATE TABLE t (c1 int, c2 int, c3 blob, unique key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:125
CREATE TABLE t (c1 int NOT NULL, c2 int, c3 blob, unique key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:270
CREATE TABLE t (a INT, b INT DEFAULT 1000);
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:319
CREATE TABLE t (c1 INT PRIMARY KEY, c2 INT DEFAULT 100, c3 INT);
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:324
CREATE TABLE t (c1 INT NOT NULL UNIQUE KEY, c2 INT DEFAULT 100, c3 INT, c4 INT, PRIMARY KEY(c2,c3));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:365
CREATE TABLE t (c1 INT NOT NULL, c2 INT NOT NULL, KEY (c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:366
INSERT INTO t VALUES (30,40);
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:410
CREATE TABLE t (c1 INT, c2 BLOB, c3 INT DEFAULT 1000, c4 BLOB NOT NULL, c5 INT, UNIQUE KEY(c4(512)), PRIMARY KEy(c1, c2(512)));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:415
CREATE TABLE t (c1 INT PRIMARY KEY, c2 BLOB, c3 INT DEFAULT 1000, c4 BLOB, c5 INT);
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:474
CREATE TABLE t (c1 int, c2 int, c3 blob, primary key(c1,c3(512)));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:512
CREATE TABLE t (c1 int, c2 int, c3 blob, primary key(c1,c2));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:551
CREATE TABLE t (c1 int NOT NULL AUTO_INCREMENT, c2 int, c3 blob, primary key(c1,c2));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:575
CREATE TABLE t (c1 int, c2 int, primary key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:602
CREATE TABLE t (c1 int, c2 int);
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:606
CREATE TABLE t (c1 int, c2 int, c3 int DEFAULT 2005);
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:639
CREATE TABLE t (c1 int NOT NULL, c2 int, c3 int, primary key(c1, c3), unique key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:643
CREATE TABLE t (c1 int NOT NULL, c2 int, unique key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:676
CREATE TABLE t (c1 int NOT NULL, c2 int, c3 int, primary key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:680
CREATE TABLE t (c1 int NOT NULL, c2 int, c3 int, c4 blob, unique key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:742
CREATE TABLE t (c1 int NOT NULL, c2 int, c3 int, primary key(c3));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:746
CREATE TABLE t (c1 int NOT NULL, c2 int, primary key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:751
UPDATE t SET c2=4 WHERE c2=2;
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:789
CREATE TABLE t1(id INT PRIMARY KEY, a INT) ENGINE = INNODB;
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:800
EXPLAIN UPDATE t1 SET a=a+1 WHERE id < 2;
--#
-- source: suite/rpl/t/rpl_row_inexist_tbl.test:33
call mtr.add_suppression("Replica SQL.*Error executing row event: .Table .test.t1. doesn.t exist., Error_code: MY-001146");
--#
-- source: suite/rpl/t/rpl_row_invisible_columns.test:25
UPDATE t1 SET f2 = 10 WHERE f1 = 1;
--#
-- source: suite/rpl/t/rpl_row_json_null_for_not_null.test:14
CREATE TABLE t (i INT, j JSON NOT NULL);
--#
-- source: suite/rpl/t/rpl_row_json_null_for_not_null.test:15
SET SESSION binlog_row_value_options = 'PARTIAL_JSON';
--#
-- source: suite/rpl/t/rpl_row_json_null_for_not_null.test:17
INSERT IGNORE INTO t VALUES (1, NULL);
--#
-- source: suite/rpl/t/rpl_row_jsondiff_binarydiff.test:22
SET @@SESSION.BINLOG_ROW_VALUE_OPTIONS = 'PARTIAL_JSON';
--#
-- source: suite/rpl/t/rpl_row_jsondiff_binarydiff.test:24
CREATE TABLE t1(i INT, j1 JSON, o INT, j2 JSON);
--#
-- source: suite/rpl/t/rpl_row_jsondiff_binarydiff.test:26
INSERT INTO t1 VALUES(1, '["Apple", "abcdefghijklmnopqghijklmnopqr"]', 2, '["Orange", "abcdefghijklmnopqghijklmnopqr"]');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_binarydiff.test:40
UPDATE t1 SET j1 = JSON_REPLACE(j1, '$[0]', 'Mango');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_binarydiff.test:46
SET debug_sync= 'now WAIT_FOR signal.rpl_row_jsondiff_binarydiff_created';
--#
-- source: suite/rpl/t/rpl_row_jsondiff_binarydiff.test:49
ALTER TABLE t1 ADD u JSON;
--#
-- source: suite/rpl/t/rpl_row_jsondiff_binarydiff.test:54
UPDATE t1 SET j1 = JSON_REPLACE(j1, '$[0]', 'Fish');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_binarydiff.test:60
SET debug_sync= 'now WAIT_FOR signal.rpl_row_jsondiff_binarydiff_marked_columns';
--#
-- source: suite/rpl/t/rpl_row_jsondiff_error.test:63
SET @old_binlog_row_image= @@SESSION.BINLOG_ROW_IMAGE;
--#
-- source: suite/rpl/t/rpl_row_jsondiff_error.test:64
SET @old_binlog_row_value_options= @@SESSION.BINLOG_ROW_VALUE_OPTIONS;
--#
-- source: suite/rpl/t/rpl_row_jsondiff_error.test:70
call mtr.add_suppression("Could not execute Update_rows_partial event on table test.t");
--#
-- source: suite/rpl/t/rpl_row_jsondiff_error.test:71
call mtr.add_suppression("Can't find record in 't'");
--#
-- source: suite/rpl/t/rpl_row_jsondiff_error.test:74
call mtr.add_suppression("Replica: Could not apply JSON diff");
--#
-- source: suite/rpl/t/rpl_row_jsondiff_error.test:75
call mtr.add_suppression("Replica: Corrupted JSON diff");
--#
-- source: suite/rpl/t/rpl_row_jsondiff_error.test:76
call mtr.add_suppression("Replica: Corrupted replication event was detected");
--#
-- source: suite/rpl/t/rpl_row_jsondiff_error.test:77
call mtr.add_suppression("Replica: Got error 1610 - ");
--#
-- source: suite/rpl/t/rpl_row_jsondiff_error.test:78
call mtr.add_suppression("Replica: Got error 3648 - ");
--#
-- source: suite/rpl/t/rpl_row_jsondiff_error.test:79
call mtr.add_suppression("Replica: Got error 3649 - ");
--#
-- source: suite/rpl/t/rpl_row_jsondiff_error.test:80
call mtr.add_suppression("Replica: Got error 5 - ");
--#
-- source: suite/rpl/t/rpl_row_jsondiff_error.test:132
SET @old_binlog_row_image= @@GLOBAL.BINLOG_ROW_IMAGE;
--#
-- source: suite/rpl/t/rpl_row_jsondiff_error.test:133
SET @old_binlog_row_value_options= @@GLOBAL.BINLOG_ROW_VALUE_OPTIONS;
--#
-- source: suite/rpl/t/rpl_row_jsondiff_error.test:253
SET @@SESSION.BINLOG_ROW_IMAGE= @old_binlog_row_image;
--#
-- source: suite/rpl/t/rpl_row_jsondiff_generated_col.test:21
SET @@SESSION.BINLOG_ROW_IMAGE= MINIMAL;
--#
-- source: suite/rpl/t/rpl_row_jsondiff_generated_col.test:36
CREATE TABLE t (i INT, j JSON,
                v VARCHAR(256) AS (JSON_PRETTY(j)) VIRTUAL,
                s VARCHAR(256) AS (JSON_PRETTY(j)) STORED);
--#
-- source: suite/rpl/t/rpl_row_jsondiff_generated_col.test:40
INSERT INTO t (j) VALUES ('[{"a":"abc"},{"b":"abcd"}]'),
                         ('{"key":[{"key":"value"},{"key":"value2"}]}');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_generated_col.test:50
UPDATE t SET j= JSON_REPLACE(j, '$[0].a',"a");
--#
-- source: suite/rpl/t/rpl_row_jsondiff_generated_col.test:57
UPDATE t SET j= JSON_SET(j, '$.key[0]', "a");
--#
-- source: suite/rpl/t/rpl_row_jsondiff_generated_col.test:64
UPDATE t SET j= JSON_REMOVE(j, '$.key[0].key');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_missing_col_slave.test:21
SET SESSION binlog_row_image= MINIMAL;
--#
-- source: suite/rpl/t/rpl_row_jsondiff_missing_col_slave.test:22
SET SESSION binlog_row_value_options= PARTIAL_JSON;
--#
-- source: suite/rpl/t/rpl_row_jsondiff_missing_col_slave.test:30
INSERT INTO t1 VALUES (1, '{"a":"b"}');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_missing_col_slave.test:34
UPDATE t1 SET j=JSON_SET(j, '$.c', "d"), i=2;
--#
-- source: suite/rpl/t/rpl_row_jsondiff_multitables.test:46
INSERT INTO t1 VALUES (1, '["a-1", "b-1"]');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_multitables.test:47
INSERT INTO t2 VALUES (1, '["c-1", "d-1"]');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_multitables.test:55
UPDATE t1, t2 SET t1.j= JSON_SET(t1.j, '$[0]', 'a-2'),
                  t2.j= JSON_SET(t2.j, '$[0]', 'c-2');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_multitables.test:66
UPDATE t1, t2 SET t1.j= JSON_SET(t1.j, '$[0]', 'a-3'),
                  t2.j= '["c-3", "d-1"]';
--#
-- source: suite/rpl/t/rpl_row_jsondiff_multitables.test:77
UPDATE t1, t2 SET t1.j= '["a-4", "b-1"]',
                  t2.j= JSON_SET(t2.j, '$[0]', 'c-4');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_multitables.test:88
UPDATE t1, t2 SET t1.j= '["a-5", "b-1"]',
                  t2.j= '["c-5", "d-1"]';
--#
-- source: suite/rpl/t/rpl_row_jsondiff_partial_to_full.test:19
INSERT INTO t VALUES (1, '{"name": "strawberry", "price": 1}');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_partial_to_full.test:22
UPDATE t SET j= JSON_REPLACE(j, '$.name', "apple");
--#
-- source: suite/rpl/t/rpl_row_jsondiff_stress.test:48
SET @old_replica_exec_mode= @@GLOBAL.REPLICA_EXEC_MODE;
--#
-- source: suite/rpl/t/rpl_row_loaddata_concurrent.test:8
CREATE TABLE t1 (c1 char(50));
--#
-- source: suite/rpl/t/rpl_row_loaddata_concurrent_innodb.test:18
CREATE TABLE t1 (word CHAR(20) NOT NULL PRIMARY KEY) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_row_merge_engine.test:23
CREATE TABLE t2 (a int) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_row_merge_engine.test:27
CREATE TEMPORARY TABLE IF NOT EXISTS tt1_merge LIKE t1;
--#
-- source: suite/rpl/t/rpl_row_merge_engine.test:29
CREATE TABLE t1_merge LIKE tt1_merge;
--#
-- source: suite/rpl/t/rpl_row_merge_engine.test:40
UPDATE t1_merge SET a=10 WHERE a=1;
--#
-- source: suite/rpl/t/rpl_row_merge_engine.test:41
DELETE FROM t1_merge WHERE a=10;
--#
-- source: suite/rpl/t/rpl_row_merge_engine.test:52
DROP TABLE t1_merge, t1, t2;
--#
-- source: suite/rpl/t/rpl_row_multi_update_of_same_row.test:28
CREATE TABLE t2 (j INT NOT NULL PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_row_multi_update_of_same_row.test:32
CREATE FUNCTION f1 () RETURNS INT BEGIN
  UPDATE t1 SET i = 2 WHERE i = 1;
  UPDATE t1 SET i = 3 WHERE i = 2;
  UPDATE t1 SET i = 4 WHERE i = 3;
  UPDATE t1 SET i = 5 WHERE i = 4;
  UPDATE t2 SET j = 2 WHERE j = 1;
  UPDATE t2 SET j = 3 WHERE j = 2;
  UPDATE t2 SET j = 4 WHERE j = 3;
  UPDATE t2 SET j = 5 WHERE j = 4;
  RETURN 0;
END;
--#
-- source: suite/rpl/t/rpl_row_rec_comp_myisam.test:22
INSERT INTO t1(c1,c2) VALUES (10, b'1');
--#
-- source: suite/rpl/t/rpl_row_rec_comp_myisam.test:23
INSERT INTO t1(c1,c2) VALUES (NULL, b'1');
--#
-- source: suite/rpl/t/rpl_row_rec_comp_myisam.test:24
UPDATE t1 SET c1= 0;
--#
-- source: suite/rpl/t/rpl_row_record_find_myisam.test:10
CREATE TABLE t1 ( i1 int, c1 char(1), key ( i1 ));
--#
-- source: suite/rpl/t/rpl_row_record_find_myisam.test:11
INSERT IGNORE INTO t1 VALUES (1, 'a');
--#
-- source: suite/rpl/t/rpl_row_record_find_myisam.test:12
UPDATE t1 SET c1 = 'b' WHERE i1 = 1;
--#
-- source: suite/rpl/t/rpl_row_record_find_myisam.test:20
CREATE TABLE table1_myisam ( `bit_key` bit, `int_key` int, key (`bit_key` ), key (`int_key` ));
--#
-- source: suite/rpl/t/rpl_row_record_find_myisam.test:22
INSERT IGNORE INTO table1_myisam VALUES ('1', '-2146992385');
--#
-- source: suite/rpl/t/rpl_row_record_find_myisam.test:24
UPDATE `table1_myisam` SET `bit_key` = 0 WHERE `bit_key` = 1;
--#
-- source: suite/rpl/t/rpl_row_record_find_myisam.test:25
DROP TABLE table1_myisam;
--#
-- source: suite/rpl/t/rpl_row_slave_skip_error_all.test:28
CREATE TABLE t (name VARCHAR(25) DEFAULT NULL) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_row_slave_skip_error_all.test:32
call mtr.add_suppression("Replica SQL.*Error executing row event: .Table .test.t. doesn.t exist., Error_code: MY-001146");
--#
-- source: suite/rpl/t/rpl_row_slave_skip_error_all.test:33
call mtr.add_suppression("Replica SQL.*Column 1 .* of table .test.t. cannot be converted from type.* Error_code: MY-013146");
--#
-- source: suite/rpl/t/rpl_row_slave_skip_error_all.test:35
call mtr.add_suppression("Got error 149 - .Lock deadlock; Retry transaction. during COMMIT");
--#
-- source: suite/rpl/t/rpl_row_slave_skip_error_all.test:36
ALTER TABLE t CHANGE name name VARCHAR(255);
--#
-- source: suite/rpl/t/rpl_row_slave_skip_error_all.test:49
UPDATE t SET name='New';
--#
-- source: suite/rpl/t/rpl_row_slave_skip_error_all.test:61
UPDATE t SET name='Old';
--#
-- source: suite/rpl/t/rpl_row_sp001.test:26
DROP PROCEDURE IF EXISTS test.p2;
--#
-- source: suite/rpl/t/rpl_row_sp001.test:37
create table test.t1 (n MEDIUMINT NOT NULL AUTO_INCREMENT, f FLOAT, d DATETIME, PRIMARY KEY(n));
--#
-- source: suite/rpl/t/rpl_row_sp005.test:30
CREATE TABLE IF NOT EXISTS test.t1(id INT, data CHAR(16),PRIMARY KEY(id));
--#
-- source: suite/rpl/t/rpl_row_sp005.test:31
CREATE TABLE IF NOT EXISTS test.t2(id2 INT,PRIMARY KEY(id2));
--#
-- source: suite/rpl/t/rpl_row_sp005.test:32
CREATE TABLE IF NOT EXISTS test.t3(id3 INT,PRIMARY KEY(id3), c CHAR(16));
--#
-- source: suite/rpl/t/rpl_row_sp008.test:26
CREATE TABLE test.t1 (a INT,PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_sp008.test:27
CREATE TABLE test.t2 (a INT,PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_sp008.test:28
INSERT INTO test.t1 VALUES(1),(2);
--#
-- source: suite/rpl/t/rpl_row_sp009.test:21
CREATE TABLE test.t1 (a INT, PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_sp009.test:22
INSERT INTO test.t1 VALUES (1),(2),(3),(4);
--#
-- source: suite/rpl/t/rpl_row_sp009.test:23
CREATE TABLE test.t2 (a INT, PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_sp009.test:26
CREATE PROCEDURE test.p1 (arg1 CHAR(1))
BEGIN
  DECLARE b, c INT;
  IF arg1 = 'a' THEN
    BEGIN
      DECLARE cur1 CURSOR FOR SELECT A FROM test.t1 WHERE a % 2;
      DECLARE continue handler for not found set b = 1;
      SET b = 0;
      OPEN cur1;
      c1_repeat: REPEAT
        FETCH cur1 INTO c;
        IF (b = 1) THEN
          LEAVE c1_repeat;
        END IF;

        INSERT INTO test.t2 VALUES (c);
        UNTIL b = 1
      END REPEAT;
      CLOSE cur1;
    END;
  END IF;
  IF arg1 = 'b' THEN
    BEGIN
      DECLARE cur2 CURSOR FOR SELECT a FROM test.t1 WHERE NOT a % 2;
      DECLARE continue handler for not found set b = 1;
      SET b = 0;
      OPEN cur2;
      c2_repeat: REPEAT
        FETCH cur2 INTO c;
        IF (b = 1) THEN
          LEAVE c2_repeat;
        END IF;

        INSERT INTO test.t2 VALUES (c);
        UNTIL b = 1
      END REPEAT;
      CLOSE cur2;
    END;
  END IF;
END|
delimiter ;|

CALL test.p1('a');
SELECT * FROM test.t2 ORDER BY a;
--source include/rpl/sync_to_replica.inc
SELECT * FROM test.t2 ORDER BY a;
connection master;
truncate test.t2;


call test.p1('b');
select * from test.t2 ORDER BY a;
--source include/rpl/sync_to_replica.inc
SELECT * FROM test.t2 ORDER BY a;

connection master;
truncate test.t2;
SELECT * FROM test.t2 ORDER BY a;
--source include/rpl/sync_to_replica.inc
SELECT * FROM test.t2 ORDER BY a;


connection master;

DROP PROCEDURE test.p1;
DROP TABLE test.t1;
DROP TABLE test.t2;
--source include/rpl/sync_to_replica.inc


--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_row_sp010.test:20
CREATE PROCEDURE test.p1()
BEGIN
  INSERT INTO test.t1 VALUES(2);
END|
CREATE PROCEDURE test.p2()
BEGIN
  DROP TEMPORARY TABLE IF EXISTS test.t1;
  CREATE TEMPORARY TABLE test.t1 (a int, PRIMARY KEY(a));
  INSERT INTO test.t1 VALUES(1);
  CALL test.p1();
END|
delimiter ;|
CALL test.p2();
SELECT * FROM test.t1 ORDER BY a;

--source include/rpl/sync_to_replica.inc
show tables;

connection master;
delimiter;
--#
-- source: suite/rpl/t/rpl_row_sp010.test:40
CREATE PROCEDURE test.p3()
BEGIN
  INSERT INTO test.t2 VALUES(7);
END|
CREATE PROCEDURE test.p4()
BEGIN
  DROP TABLE IF EXISTS test.t2;
  CREATE TABLE test.t2 (a int, PRIMARY KEY(a));
  INSERT INTO test.t2 VALUES(6);
  CALL test.p3();
END|
delimiter ;|
CALL test.p4();
SELECT * FROM test.t2 ORDER BY a;

--source include/rpl/sync_to_replica.inc
SELECT * FROM test.t2 ORDER BY a;


connection master;

DROP PROCEDURE IF EXISTS test.p1;
DROP PROCEDURE IF EXISTS test.p2;
DROP PROCEDURE IF EXISTS test.p3;
DROP PROCEDURE IF EXISTS test.p4;
DROP TABLE IF EXISTS test.t1;
DROP TABLE IF EXISTS test.t2;
--source include/rpl/sync_to_replica.inc


--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_row_sp011.test:25
CREATE TABLE test.t1 (a int, PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_sp012.test:23
DROP PROCEDURE IF EXISTS test.p3;
--#
-- source: suite/rpl/t/rpl_row_sp012.test:32
CREATE PROCEDURE test.p1 () SQL SECURITY INVOKER SELECT CURRENT_USER(), USER();
--#
-- source: suite/rpl/t/rpl_row_sp012.test:33
CREATE PROCEDURE test.p2 () SQL SECURITY DEFINER CALL test.p1();
--#
-- source: suite/rpl/t/rpl_row_sp012.test:34
CREATE PROCEDURE test.p3 () SQL SECURITY INVOKER CALL test.p1();
--#
-- source: suite/rpl/t/rpl_row_sp012.test:35
GRANT EXECUTE ON PROCEDURE p1 TO user1@localhost;
--#
-- source: suite/rpl/t/rpl_row_sp012.test:36
GRANT EXECUTE ON PROCEDURE p2 TO user1@localhost;
--#
-- source: suite/rpl/t/rpl_row_sp012.test:37
GRANT EXECUTE ON PROCEDURE p3 TO user1@localhost;
--#
-- source: suite/rpl/t/rpl_row_sp012.test:48
CALL test.p3();
--#
-- source: suite/rpl/t/rpl_row_sp012.test:49
CALL test.p2();
--#
-- source: suite/rpl/t/rpl_row_stages.test:40
UPDATE t1 SET c1= 2;
--#
-- source: suite/rpl/t/rpl_row_stages.test:41
DELETE FROM t1 WHERE c1=2;
--#
-- source: suite/rpl/t/rpl_row_stages.test:99
SET @@SESSION.BINLOG_ROWS_QUERY_LOG_EVENTS=0;
--#
-- source: suite/rpl/t/rpl_row_stages.test:195
BINLOG '
mSKWVg8BAAAAdwAAAHsAAAAAAAQANS44LjAtbTE3LWRlYnVnLWxvZwAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAACZIpZWEzgNAAgAEgAEBAQEEgAAXwAEGggAAAAICAgCAAAACgoKKioAEjQA
AYzz6oU=
'/*!*/;
--#
-- source: suite/rpl/t/rpl_row_stages.test:316
UPDATE t1 SET c1= 1000;
--#
-- source: suite/rpl/t/rpl_row_stages.test:317
DELETE FROM t1 WHERE c1=1000;
--#
-- source: suite/rpl/t/rpl_row_stages.test:378
UPDATE performance_schema.setup_instruments SET ENABLED = 'NO' WHERE NAME LIKE 'stage/sql/Applying batch of row changes%';
--#
-- source: suite/rpl/t/rpl_row_stages.test:435
UPDATE performance_schema.setup_instruments SET ENABLED = 'YES' WHERE NAME LIKE 'stage/sql/Applying batch of row changes%';
--#
-- source: suite/rpl/t/rpl_row_tbl_metadata.test:40
CREATE TABLE `t1` (
  `c1` int(11) NOT NULL AUTO_INCREMENT,
  `c2` varchar(30) NOT NULL,
  `c3` varchar(30) DEFAULT NULL,
  `c4` varchar(30) DEFAULT NULL,
  `c5` varchar(30) DEFAULT NULL,
  `c6` varchar(30) DEFAULT NULL,
  `c7` varchar(30) DEFAULT NULL,
  `c8` varchar(30) DEFAULT NULL,
  `c9` varchar(30) DEFAULT NULL,
  `c10` varchar(30) DEFAULT NULL,
  `c11` varchar(30) DEFAULT NULL,
  `c12` varchar(30) DEFAULT NULL,
  `c13` varchar(30) DEFAULT NULL,
  `c14` varchar(30) DEFAULT NULL,
  `c15` varchar(30) DEFAULT NULL,
  `c16` varchar(30) DEFAULT NULL,
  `c17` varchar(30) DEFAULT NULL,
  `c18` varchar(30) DEFAULT NULL,
  `c19` varchar(30) DEFAULT NULL,
  `c20` varchar(30) DEFAULT NULL,
  `c21` varchar(30) DEFAULT NULL,
  `c22` varchar(30) DEFAULT NULL,
  `c23` varchar(30) DEFAULT NULL,
  `c24` varchar(30) DEFAULT NULL,
  `c25` varchar(30) DEFAULT NULL,
  `c26` varchar(30) DEFAULT NULL,
  `c27` varchar(30) DEFAULT NULL,
  `c28` varchar(30) DEFAULT NULL,
  `c29` varchar(30) DEFAULT NULL,
  `c30` varchar(30) DEFAULT NULL,
  `c31` varchar(30) DEFAULT NULL,
  `c32` varchar(30) DEFAULT NULL,
  `c33` varchar(30) DEFAULT NULL,
  `c34` varchar(30) DEFAULT NULL,
  `c35` varchar(30) DEFAULT NULL,
  `c36` varchar(30) DEFAULT NULL,
  `c37` varchar(30) DEFAULT NULL,
  `c38` varchar(30) DEFAULT NULL,
  `c39` varchar(30) DEFAULT NULL,
  `c40` varchar(30) DEFAULT NULL,
  `c41` varchar(30) DEFAULT NULL,
  `c42` varchar(30) DEFAULT NULL,
  `c43` varchar(30) DEFAULT NULL,
  `c44` varchar(30) DEFAULT NULL,
  `c45` varchar(30) DEFAULT NULL,
  `c46` varchar(30) DEFAULT NULL,
  `c47` varchar(30) DEFAULT NULL,
  `c48` varchar(30) DEFAULT NULL,
  `c49` varchar(30) DEFAULT NULL,
  `c50` varchar(30) DEFAULT NULL,
  `c51` varchar(30) DEFAULT NULL,
  `c52` varchar(30) DEFAULT NULL,
  `c53` varchar(30) DEFAULT NULL,
  `c54` varchar(30) DEFAULT NULL,
  `c55` varchar(30) DEFAULT NULL,
  `c56` varchar(30) DEFAULT NULL,
  `c57` varchar(30) DEFAULT NULL,
  `c58` varchar(30) DEFAULT NULL,
  `c59` varchar(30) DEFAULT NULL,
  `c60` varchar(30) DEFAULT NULL,
  `c61` varchar(30) DEFAULT NULL,
  `c62` varchar(30) DEFAULT NULL,
  `c63` varchar(30) DEFAULT NULL,
  `c64` varchar(30) DEFAULT NULL,
  `c65` varchar(30) DEFAULT NULL,
  `c66` varchar(30) DEFAULT NULL,
  `c67` varchar(30) DEFAULT NULL,
  `c68` varchar(30) DEFAULT NULL,
  `c69` varchar(30) DEFAULT NULL,
  `c70` varchar(30) DEFAULT NULL,
  `c71` varchar(30) DEFAULT NULL,
  `c72` varchar(30) DEFAULT NULL,
  `c73` varchar(30) DEFAULT NULL,
  `c74` varchar(30) DEFAULT NULL,
  `c75` varchar(30) DEFAULT NULL,
  `c76` varchar(30) DEFAULT NULL,
  `c77` varchar(30) DEFAULT NULL,
  `c78` varchar(30) DEFAULT NULL,
  `c79` varchar(30) DEFAULT NULL,
  `c80` varchar(30) DEFAULT NULL,
  `c81` varchar(30) DEFAULT NULL,
  `c82` varchar(30) DEFAULT NULL,
  `c83` varchar(30) DEFAULT NULL,
  `c84` varchar(30) DEFAULT NULL,
  `c85` varchar(30) DEFAULT NULL,
  `c86` varchar(30) DEFAULT NULL,
  `c87` varchar(30) DEFAULT NULL,
  `c88` varchar(30) DEFAULT NULL,
  `c89` varchar(30) DEFAULT NULL,
  `c90` varchar(30) DEFAULT NULL,
  `c91` varchar(30) DEFAULT NULL,
  `c92` varchar(30) DEFAULT NULL,
  `c93` varchar(30) DEFAULT NULL,
  `c94` varchar(30) DEFAULT NULL,
  `c95` varchar(30) DEFAULT NULL,
  `c96` varchar(30) DEFAULT NULL,
  `c97` varchar(30) DEFAULT NULL,
  `c98` varchar(30) DEFAULT NULL,
  `c99` varchar(30) DEFAULT NULL,
  `c100` varchar(30) DEFAULT NULL,
  `c101` varchar(30) DEFAULT NULL,
  `c102` varchar(30) DEFAULT NULL,
  `c103` varchar(30) DEFAULT NULL,
  `c104` varchar(30) DEFAULT NULL,
  `c105` varchar(30) DEFAULT NULL,
  `c106` varchar(30) DEFAULT NULL,
  `c107` varchar(30) DEFAULT NULL,
  `c108` varchar(30) DEFAULT NULL,
  `c109` varchar(30) DEFAULT NULL,
  `c110` varchar(30) DEFAULT NULL,
  `c111` varchar(30) DEFAULT NULL,
  `c112` varchar(30) DEFAULT NULL,
  `c113` varchar(30) DEFAULT NULL,
  `c114` varchar(30) DEFAULT NULL,
  `c115` varchar(30) DEFAULT NULL,
  `c116` varchar(30) DEFAULT NULL,
  `c117` varchar(30) DEFAULT NULL,
  `c118` varchar(30) DEFAULT NULL,
  `c119` varchar(30) DEFAULT NULL,
  `c120` varchar(30) DEFAULT NULL,
  `c121` varchar(30) DEFAULT NULL,
  `c122` varchar(30) DEFAULT NULL,
  `c123` varchar(30) DEFAULT NULL,
  `c124` varchar(30) DEFAULT NULL,
  `c125` varchar(30) DEFAULT NULL,
  `c126` varchar(30) DEFAULT NULL,
  `c127` varchar(30) DEFAULT NULL,
  `c128` varchar(30) DEFAULT NULL,
  `c129` varchar(30) DEFAULT NULL,
  `c130` varchar(30) DEFAULT NULL,
  `c131` varchar(30) DEFAULT NULL,
  `c132` varchar(30) DEFAULT NULL,
  `c133` varchar(30) DEFAULT NULL,
  `c134` varchar(30) DEFAULT NULL,
  `c135` varchar(30) DEFAULT NULL,
  `c136` varchar(30) DEFAULT NULL,
  `c137` varchar(30) DEFAULT NULL,
  `c138` varchar(30) DEFAULT NULL,
  `c139` varchar(30) DEFAULT NULL,
  `c140` varchar(30) DEFAULT NULL,
  `c141` varchar(30) DEFAULT NULL,
  `c142` varchar(30) DEFAULT NULL,
  `c143` varchar(30) DEFAULT NULL,
  `c144` varchar(30) DEFAULT NULL,
  `c145` varchar(30) DEFAULT NULL,
  `c146` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`c1`)
) ENGINE=InnoDB CHARACTER SET latin1;
--#
-- source: suite/rpl/t/rpl_row_tbl_metadata.test:192
LOCK TABLES `t1` WRITE;
--#
-- source: suite/rpl/t/rpl_row_tbl_metadata.test:193
INSERT INTO `t1`(c2) VALUES ('1');
--#
-- source: suite/rpl/t/rpl_row_tbl_metadata.test:258
open(FILE, ">", "$file") or die "Unable to open bug 50018 generated SQL file: $!" ;
--#
-- source: suite/rpl/t/rpl_row_tbl_metadata.test:300
EOF
















--source include/rpl/sync_to_replica.inc


FLUSH LOGS;
--#
-- source: suite/rpl/t/rpl_row_trig001.test:23
DROP TRIGGER test.t2_ai;
--#
-- source: suite/rpl/t/rpl_row_trig001.test:25
DROP TRIGGER test.t3_bi_t2;
--#
-- source: suite/rpl/t/rpl_row_trig001.test:36
CREATE TABLE test.t1 (n MEDIUMINT NOT NULL, d DATETIME, PRIMARY KEY(n));
--#
-- source: suite/rpl/t/rpl_row_trig001.test:37
CREATE TABLE test.t2 (n MEDIUMINT NOT NULL AUTO_INCREMENT, f FLOAT, d DATETIME, PRIMARY KEY(n));
--#
-- source: suite/rpl/t/rpl_row_trig001.test:38
CREATE TABLE test.t3 (n MEDIUMINT NOT NULL AUTO_INCREMENT, d DATETIME, PRIMARY KEY(n));
--#
-- source: suite/rpl/t/rpl_row_trig001.test:40
INSERT INTO test.t1 VALUES (1,NOW());
--#
-- source: suite/rpl/t/rpl_row_trig002.test:29
CREATE TABLE test.t2 (value CHAR(30),domain_id INT, mailaccount_id INT, program CHAR(30),keey CHAR(30),PRIMARY KEY(domain_id));
--#
-- source: suite/rpl/t/rpl_row_trig002.test:31
CREATE TABLE test.t3 (value CHAR(30),domain_id INT, mailaccount_id INT, program CHAR(30),keey CHAR(30),PRIMARY KEY(domain_id));
--#
-- source: suite/rpl/t/rpl_row_trig002.test:33
CREATE TABLE test.t1 (id INT,domain CHAR(30),PRIMARY KEY(id));
--#
-- source: suite/rpl/t/rpl_row_trig002.test:36
CREATE TRIGGER test.t2_ai AFTER INSERT ON test.t2 FOR EACH ROW UPDATE test.t3 ms, test.t1 d  SET ms.value='No' WHERE ms.domain_id = (SELECT max(id) FROM test.t1 WHERE domain='example.com') AND ms.mailaccount_id IS NULL  AND ms.program='spamfilter' AND ms.keey='scan_incoming'|
delimiter ;|

INSERT INTO test.t1 VALUES (1, 'example.com'),(2, 'mysql.com'),(3, 'earthmotherwear.com'), (4, 'yahoo.com'),(5, 'example.com');

SELECT * FROM test.t1 ORDER BY id;

--source include/rpl/sync_to_replica.inc
SELECT * FROM test.t1 ORDER BY id;
connection master;

INSERT INTO test.t3 VALUES ('Yes', 5, NULL, 'spamfilter','scan_incoming');
INSERT INTO test.t3 VALUES ('Yes', 1, NULL, 'spamfilter','scan_incoming');
INSERT INTO test.t2 VALUES ('Yes', 1, NULL, 'spamfilter','scan_incoming');

select * from test.t2;
select * from test.t3 order by value;
--source include/rpl/sync_to_replica.inc
select * from test.t2;
select * from test.t3 order by value;
connection master;

DELETE FROM test.t1 WHERE id = 1;

SELECT * FROM test.t1 ORDER BY id;
connection master;
SELECT * FROM test.t1 ORDER BY id;
--source include/rpl/sync_to_replica.inc
SELECT * FROM test.t1 ORDER BY id;


connection master;

DROP TRIGGER test.t2_ai;
DROP TABLE test.t1;
DROP TABLE test.t2;
DROP TABLE test.t3;
--source include/rpl/sync_to_replica.inc


--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_row_trig003.test:23
DROP TRIGGER test.t1_bi;
--#
-- source: suite/rpl/t/rpl_row_trig003.test:27
DROP TRIGGER test.t1_bu;
--#
-- source: suite/rpl/t/rpl_row_trig003.test:29
DROP TRIGGER test.t2_au;
--#
-- source: suite/rpl/t/rpl_row_trig003.test:31
DROP TRIGGER test.t1_bd;
--#
-- source: suite/rpl/t/rpl_row_trig003.test:33
DROP TRIGGER test.t2_ad;
--#
-- source: suite/rpl/t/rpl_row_trig003.test:41
CREATE TABLE test.t1 (id MEDIUMINT NOT NULL AUTO_INCREMENT, b1 BIT(8), vc VARCHAR(255), bc CHAR(255), d DECIMAL(10,4) DEFAULT 0, f FLOAT DEFAULT 0, total BIGINT UNSIGNED, y YEAR, t TIMESTAMP,PRIMARY KEY(id));
--#
-- source: suite/rpl/t/rpl_row_trig003.test:42
CREATE TABLE test.t2 (id MEDIUMINT NOT NULL AUTO_INCREMENT, b1 BIT(8), vc VARCHAR(255), bc CHAR(255), d DECIMAL(10,4) DEFAULT 0, f FLOAT DEFAULT 0, total BIGINT UNSIGNED, y YEAR, t TIMESTAMP,PRIMARY KEY(id));
--#
-- source: suite/rpl/t/rpl_row_trig003.test:43
CREATE TABLE test.t3 (id MEDIUMINT NOT NULL AUTO_INCREMENT, b1 BIT(8), vc VARCHAR(255), bc CHAR(255), d DECIMAL(10,4) DEFAULT 0, f FLOAT DEFAULT 0, total BIGINT UNSIGNED, y YEAR, t TIMESTAMP,PRIMARY KEY(id));
--#
-- source: suite/rpl/t/rpl_row_trunc_temp.test:13
CREATE TEMPORARY TABLE t1(c1 INTEGER);
--#
-- source: suite/rpl/t/rpl_row_trunc_temp.test:14
CREATE TABLE t2(c1 INTEGER);
--#
-- source: suite/rpl/t/rpl_row_trunc_temp.test:17
CREATE TABLE t1(c1 INTEGER);
--#
-- source: suite/rpl/t/rpl_row_unsafe_funcs.test:16
INSERT INTO t1 VALUES (2),(3),(4),(5),(6);
--#
-- source: suite/rpl/t/rpl_row_unsafe_funcs.test:19
INSERT INTO t2 SELECT 1, ROW_COUNT();
--#
-- source: suite/rpl/t/rpl_row_unsafe_funcs.test:21
INSERT INTO t1 VALUES (2),(3),(4);
--#
-- source: suite/rpl/t/rpl_row_unsafe_funcs.test:22
INSERT INTO t2 SELECT 2, ROW_COUNT();
--#
-- source: suite/rpl/t/rpl_row_unsafe_funcs.test:25
SELECT b FROM t2 ORDER BY a;
--#
-- source: suite/rpl/t/rpl_row_utf16.test:9
CREATE TABLE t1(c1 CHAR(10) CHARACTER SET utf16 DEFAULT 'ola');
--#
-- source: suite/rpl/t/rpl_row_utf32.test:15
CREATE TABLE t1 (c1 char(255) DEFAULT NULL, KEY c1 (c1))
ROW_FORMAT=DYNAMIC DEFAULT CHARSET=utf32;
--#
-- source: suite/rpl/t/rpl_row_utf32.test:22
SET @saved_replica_type_conversions= @@global.replica_type_conversions;
--#
-- source: suite/rpl/t/rpl_row_utf32.test:36
CREATE TABLE t1 ( c1 varchar(255) DEFAULT NULL, KEY c1 (c1))
ROW_FORMAT=DYNAMIC DEFAULT CHARSET=utf32;
--#
-- source: suite/rpl/t/rpl_row_utf32.test:43
INSERT INTO t1(c1) VALUES ('insert into t1');
--#
-- source: suite/rpl/t/rpl_row_view01.test:20
CREATE TABLE mysqltest1.t1 (a INT, c CHAR(6),PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_view01.test:21
CREATE TABLE mysqltest1.t2 (a INT, c CHAR(6),PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_view01.test:22
CREATE TABLE mysqltest1.t3 (a INT, c CHAR(6), c2 CHAR(6), PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_view01.test:23
CREATE TABLE mysqltest1.t4 (a INT, qty INT, price INT,PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_view01.test:24
CREATE TABLE mysqltest1.t5 (qty INT, price INT, total INT, PRIMARY KEY(qty));
--#
-- source: suite/rpl/t/rpl_row_view01.test:25
INSERT INTO mysqltest1.t1 VALUES (1,'Thank'),(2,'it'),(3,'Friday');
--#
-- source: suite/rpl/t/rpl_row_view01.test:26
INSERT INTO mysqltest1.t2 VALUES (1,'GOD'),(2,'is'),(3,'TGIF');
--#
-- source: suite/rpl/t/rpl_row_view01.test:27
INSERT INTO mysqltest1.t4 VALUES(1, 3, 50),(2, 18, 3),(4, 4, 4);
--#
-- source: suite/rpl/t/rpl_row_view01.test:30
CREATE VIEW mysqltest1.v2 AS SELECT qty, price, qty*price AS value FROM mysqltest1.t4 ORDER BY qty;
--#
-- source: suite/rpl/t/rpl_row_view01.test:31
CREATE VIEW mysqltest1.v1 AS SELECT t1.a, t1.c, t2.c as c2 FROM mysqltest1.t1 as t1, mysqltest1.t2 AS t2 WHERE mysqltest1.t1.a = mysqltest1.t2.a ORDER BY a;
--#
-- source: suite/rpl/t/rpl_row_view01.test:32
CREATE VIEW mysqltest1.v3 AS SELECT * FROM mysqltest1.t1;
--#
-- source: suite/rpl/t/rpl_row_view01.test:33
CREATE VIEW mysqltest1.v4 AS SELECT * FROM mysqltest1.v3 WHERE a > 1 WITH LOCAL CHECK OPTION;
--#
-- source: suite/rpl/t/rpl_row_view01.test:36
SELECT * FROM mysqltest1.v2;
--#
-- source: suite/rpl/t/rpl_row_view01.test:37
SELECT * FROM mysqltest1.v1;
--#
-- source: suite/rpl/t/rpl_row_view01.test:45
CREATE TABLE mysqltest1.t10 (a INT, PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_view01.test:54
INSERT INTO mysqltest1.t5 SELECT * FROM mysqltest1.v2;
--#
-- source: suite/rpl/t/rpl_row_view01.test:55
INSERT INTO mysqltest1.t3 SELECT * FROM mysqltest1.v1;
--#
-- source: suite/rpl/t/rpl_row_view01.test:57
SELECT * FROM mysqltest1.t5 ORDER BY qty;
--#
-- source: suite/rpl/t/rpl_row_view01.test:58
SELECT * FROM mysqltest1.t3 ORDER BY a;
--#
-- source: suite/rpl/t/rpl_row_view01.test:64
INSERT INTO mysqltest1.v4 VALUES (4,'TEST');
--#
-- source: suite/rpl/t/rpl_row_view01.test:66
SELECT * FROM mysqltest1.t1 ORDER BY a;
--#
-- source: suite/rpl/t/rpl_row_view01.test:67
SELECT * FROM mysqltest1.v4 ORDER BY a;
--#
-- source: suite/rpl/t/rpl_row_view01.test:75
DROP VIEW IF EXISTS mysqltest1.v1;
--#
-- source: suite/rpl/t/rpl_row_view01.test:76
DROP VIEW IF EXISTS mysqltest1.v2;
--#
-- source: suite/rpl/t/rpl_row_view01.test:77
DROP VIEW IF EXISTS mysqltest1.v3;
--#
-- source: suite/rpl/t/rpl_row_view01.test:78
DROP VIEW IF EXISTS mysqltest1.v4;
--#
-- source: suite/rpl/t/rpl_row_view01.test:79
DROP TABLE IF EXISTS mysqltest1.t3;
--#
-- source: suite/rpl/t/rpl_row_view01.test:81
DROP TABLE IF EXISTS mysqltest1.t2;
--#
-- source: suite/rpl/t/rpl_row_view01.test:82
DROP TABLE IF EXISTS mysqltest1.t4;
--#
-- source: suite/rpl/t/rpl_row_view01.test:83
DROP TABLE IF EXISTS mysqltest1.t10;
--#
-- source: suite/rpl/t/rpl_row_wide_table.test:15
DROP TABLE IF EXISTS t300;
--#
-- source: suite/rpl/t/rpl_row_wide_table.test:20
create table t300 (
f1 int,
f2 int,
f3 int,
f4 int,
f5 int,
f6 int,
f7 int,
f8 int,
f9 int,
f10 int,
f11 int,
f12 int,
f13 int,
f14 int,
f15 int,
f16 int,
f17 int,
f18 int,
f19 int,
f20 int,
f21 int,
f22 int,
f23 int,
f24 int,
f25 int,
f26 int,
f27 int,
f28 int,
f29 int,
f30 int,
f31 int,
f32 int,
f33 int,
f34 int,
f35 int,
f36 int,
f37 int,
f38 int,
f39 int,
f40 int,
f41 int,
f42 int,
f43 int,
f44 int,
f45 int,
f46 int,
f47 int,
f48 int,
f49 int,
f50 int,
f51 int,
f52 int,
f53 int,
f54 int,
f55 int,
f56 int,
f57 int,
f58 int,
f59 int,
f60 int,
f61 int,
f62 int,
f63 int,
f64 int,
f65 int,
f66 int,
f67 int,
f68 int,
f69 int,
f70 int,
f71 int,
f72 int,
f73 int,
f74 int,
f75 int,
f76 int,
f77 int,
f78 int,
f79 int,
f80 int,
f81 int,
f82 int,
f83 int,
f84 int,
f85 int,
f86 int,
f87 int,
f88 int,
f89 int,
f90 int,
f91 int,
f92 int,
f93 int,
f94 int,
f95 int,
f96 int,
f97 int,
f98 int,
f99 int,
f100 int,
f101 int,
f102 int,
f103 int,
f104 int,
f105 int,
f106 int,
f107 int,
f108 int,
f109 int,
f110 int,
f111 int,
f112 int,
f113 int,
f114 int,
f115 int,
f116 int,
f117 int,
f118 int,
f119 int,
f120 int,
f121 int,
f122 int,
f123 int,
f124 int,
f125 int,
f126 int,
f127 int,
f128 int,
f129 int,
f130 int,
f131 int,
f132 int,
f133 int,
f134 int,
f135 int,
f136 int,
f137 int,
f138 int,
f139 int,
f140 int,
f141 int,
f142 int,
f143 int,
f144 int,
f145 int,
f146 int,
f147 int,
f148 int,
f149 int,
f150 int,
f151 int,
f152 int,
f153 int,
f154 int,
f155 int,
f156 int,
f157 int,
f158 int,
f159 int,
f160 int,
f161 int,
f162 int,
f163 int,
f164 int,
f165 int,
f166 int,
f167 int,
f168 int,
f169 int,
f170 int,
f171 int,
f172 int,
f173 int,
f174 int,
f175 int,
f176 int,
f177 int,
f178 int,
f179 int,
f180 int,
f181 int,
f182 int,
f183 int,
f184 int,
f185 int,
f186 int,
f187 int,
f188 int,
f189 int,
f190 int,
f191 int,
f192 int,
f193 int,
f194 int,
f195 int,
f196 int,
f197 int,
f198 int,
f199 int,
f200 int,
f201 int,
f202 int,
f203 int,
f204 int,
f205 int,
f206 int,
f207 int,
f208 int,
f209 int,
f210 int,
f211 int,
f212 int,
f213 int,
f214 int,
f215 int,
f216 int,
f217 int,
f218 int,
f219 int,
f220 int,
f221 int,
f222 int,
f223 int,
f224 int,
f225 int,
f226 int,
f227 int,
f228 int,
f229 int,
f230 int,
f231 int,
f232 int,
f233 int,
f234 int,
f235 int,
f236 int,
f237 int,
f238 int,
f239 int,
f240 int,
f241 int,
f242 int,
f243 int,
f244 int,
f245 int,
f246 int,
f247 int,
f248 int,
f249 int,
f250 int,
f251 int,
f252 int,
f253 int,
f254 int,
f255 int,
f256 int,
f257 int,
f258 int,
f259 int,
f260 int,
f261 int,
f262 int,
f263 int,
f264 int,
f265 int,
f266 int,
f267 int,
f268 int,
f269 int,
f270 int,
f271 int,
f272 int,
f273 int,
f274 int,
f275 int,
f276 int,
f277 int,
f278 int,
f279 int,
f280 int,
f281 int,
f282 int,
f283 int,
f284 int,
f285 int,
f286 int,
f287 int,
f288 int,
f289 int,
f290 int,
f291 int,
f292 int,
f293 int,
f294 int,
f295 int,
f296 int,
f297 int,
f298 int,
f299 int,
f300 int,
 primary key (f1));
--#
-- source: suite/rpl/t/rpl_row_wide_table.test:323
insert into t300 set f1= 1;
--#
-- source: suite/rpl/t/rpl_row_wide_table.test:331
select count(*) as one from t300;
--#
-- source: suite/rpl/t/rpl_row_wide_table.test:335
DROP TABLE t300;
--#
-- source: suite/rpl/t/rpl_savepoint.test:15
DROP TABLE IF EXISTS tt, nt;
--#
-- source: suite/rpl/t/rpl_savepoint.test:19
CREATE TABLE nt (i INT) ENGINE = MyISAM;
--#
-- source: suite/rpl/t/rpl_savepoint.test:22
INSERT INTO nt VALUES (1);
--#
-- source: suite/rpl/t/rpl_savepoint.test:23
SAVEPOINT insert_statement;
--#
-- source: suite/rpl/t/rpl_savepoint.test:24
INSERT INTO tt VALUES (1);
--#
-- source: suite/rpl/t/rpl_savepoint.test:34
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND info = "DROP TABLE tt";
--#
-- source: suite/rpl/t/rpl_savepoint.test:37
ROLLBACK TO SAVEPOINT insert_statement;
--#
-- source: suite/rpl/t/rpl_savepoint.test:48
DROP TABLE nt;
--#
-- source: suite/rpl/t/rpl_sbm_fake_rotate_event.test:24
SET @save_global_debug=@@GLOBAL.DEBUG;
--#
-- source: suite/rpl/t/rpl_sbm_fake_rotate_event.test:49
SET DEBUG_SYNC="now wait_for signal.reached";
--#
-- source: suite/rpl/t/rpl_sbm_fake_rotate_event.test:54
SET DEBUG_SYNC="now signal signal.done_sbm_calculation";
--#
-- source: suite/rpl/t/rpl_seconds_behind_master.test:9
call mtr.add_suppression('Unsafe statement binlogged in statement format since BINLOG_FORMAT = STATEMENT');
--#
-- source: suite/rpl/t/rpl_seconds_behind_master.test:219
INSERT INTO t1 VALUES (47);
--#
-- source: suite/rpl/t/rpl_seconds_behind_master.test:258
CHANGE REPLICATION SOURCE TO SOURCE_DELAY= 0;
--#
-- source: suite/rpl/t/rpl_seconds_behind_master_mts.test:27
SET @save_replica_transaction_retries= @@global.replica_transaction_retries;
--#
-- source: suite/rpl/t/rpl_seconds_behind_master_mts.test:28
SET @save_replica_preserve_commit_order= @@global.replica_preserve_commit_order;
--#
-- source: suite/rpl/t/rpl_semi_sync_add_remove_slaves.test:39
call mtr.add_suppression("Timeout waiting for reply of binlog");
--#
-- source: suite/rpl/t/rpl_semi_sync_compressed_protocol_connection_drop.test:47
CREATE TABLE t1(id int, number int);
--#
-- source: suite/rpl/t/rpl_semi_sync_compressed_protocol_connection_drop.test:52
INSERT INTO t1 values (1, 2);
--#
-- source: suite/rpl/t/rpl_semi_sync_compressed_protocol_connection_drop.test:53
INSERT INTO t2 values (2, 1);
--#
-- source: suite/rpl/t/rpl_semi_sync_compressed_protocol_connection_drop.test:66
CALL mtr.add_suppression("Got an error reading communication packets*");
--#
-- source: suite/rpl/t/rpl_semi_sync_event.test:12
call mtr.add_suppression("Semi-sync source .* waiting for replica reply");
--#
-- source: suite/rpl/t/rpl_semi_sync_event.test:13
call mtr.add_suppression("Read semi-sync reply");
--#
-- source: suite/rpl/t/rpl_semi_sync_event.test:15
call mtr.add_suppression(".*Got an error reading communication packets.*");
--#
-- source: suite/rpl/t/rpl_semi_sync_event.test:17
call mtr.add_suppression("Source server does not support semi-sync");
--#
-- source: suite/rpl/t/rpl_semi_sync_event.test:18
call mtr.add_suppression("Semi-sync replica .* reply");
--#
-- source: suite/rpl/t/rpl_semi_sync_event.test:55
INSERT INTO t1 (f) VALUES ('a'),('a'),('a'),('a'),('a');
--#
-- source: suite/rpl/t/rpl_semi_sync_event.test:57
INSERT INTO t1 SELECT i+5, f FROM t1;
--#
-- source: suite/rpl/t/rpl_semi_sync_event.test:58
INSERT INTO t1 SELECT i+10, f FROM t1;
--#
-- source: suite/rpl/t/rpl_semi_sync_event.test:112
DROP EVENT ev2;
--#
-- source: suite/rpl/t/rpl_semi_sync_turn_on_off_optimize_for_static_plugin_config.test:53
CREATE TABLE t (a int);
--#
-- source: suite/rpl/t/rpl_semi_sync_turn_on_off_optimize_for_static_plugin_config.test:68
SHOW VARIABLES LIKE 'rpl_semi_sync_source_enabled';
--#
-- source: suite/rpl/t/rpl_semi_sync_turn_on_off_optimize_for_static_plugin_config.test:70
CALL mtr.add_suppression(".* Timeout waiting for reply of binlog .*");
--#
-- source: suite/rpl/t/rpl_semi_sync_turn_on_off_optimize_for_static_plugin_config.test:75
SHOW VARIABLES LIKE 'rpl_semi_sync_replica_enabled';
--#
-- source: suite/rpl/t/rpl_session_var.test:12
create table t1(a varchar(100),b int);
--#
-- source: suite/rpl/t/rpl_session_var.test:13
set @@session.sql_mode=pipes_as_concat;
--#
-- source: suite/rpl/t/rpl_session_var.test:14
insert into t1 values('My'||'SQL', 1);
--#
-- source: suite/rpl/t/rpl_session_var.test:16
insert into t1 values('1'||'2', 2);
--#
-- source: suite/rpl/t/rpl_session_var.test:17
select * from t1 where b<3 order by a;
--#
-- source: suite/rpl/t/rpl_session_var.test:23
set @@session.sql_mode=ignore_space;
--#
-- source: suite/rpl/t/rpl_session_var.test:24
insert into t1 values(LTRIM          ('  MySQL'), 3);
--#
-- source: suite/rpl/t/rpl_session_var.test:25
set @@session.sql_mode=ansi_quotes;
--#
-- source: suite/rpl/t/rpl_session_var.test:26
create table "t2" ("a" int);
--#
-- source: suite/rpl/t/rpl_session_var.test:29
create table t1(a int auto_increment primary key);
--#
-- source: suite/rpl/t/rpl_session_var.test:30
create table t2(b int, a int);
--#
-- source: suite/rpl/t/rpl_session_var.test:49
insert into t2 select 1,a from t1 where a is null;
--#
-- source: suite/rpl/t/rpl_session_var.test:73
set @@session.sql_auto_is_null=0;
--#
-- source: suite/rpl/t/rpl_session_var.test:76
set @@session.last_insert_id=last_insert_id();
--#
-- source: suite/rpl/t/rpl_session_var_myisam.test:18
CREATE TABLE t1 (
  `id` int(11) NOT NULL auto_increment,
  `data` varchar(100),
  PRIMARY KEY  (`id`)
 ) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_session_var_myisam.test:24
INSERT INTO t1(data) VALUES(SESSION_USER());
--#
-- source: suite/rpl/t/rpl_session_var_myisam.test:27
SELECT length(data) < 100 FROM t1;
--#
-- source: suite/rpl/t/rpl_set_charset.test:8
create database mysqltest1 /*!40100 character set latin2 */;
--#
-- source: suite/rpl/t/rpl_set_charset.test:12
create table t1 (a varchar(255) character set latin2, b varchar(4));
--#
-- source: suite/rpl/t/rpl_set_charset.test:13
SET CHARACTER SET cp1250_latin2;
--#
-- source: suite/rpl/t/rpl_set_charset.test:25
select hex(a),b from t1 order by b;
--#
-- source: suite/rpl/t/rpl_show_errors.test:19
CREATE TABLE t1 (a INT, b blob, PRIMARY KEY(b(512)));
--#
-- source: suite/rpl/t/rpl_show_errors.test:32
call mtr.add_suppression("Replica SQL for channel '': .*Error .Unknown table .test.t1.. on query.* Error_code: MY-001051");
--#
-- source: suite/rpl/t/rpl_show_errors.test:33
call mtr.add_suppression("Unknown table .test.t1. Error_code: MY-001051");
--#
-- source: suite/rpl/t/rpl_show_processlist_info.test:45
DROP USER IF EXISTS 'user1'@'%';
--#
-- source: suite/rpl/t/rpl_show_slave_running.test:23
select rcs.SERVICE_STATE as Replica_IO_Running, ras.SERVICE_STATE as Replica_SQL_Running from performance_schema.replication_applier_status ras, performance_schema.replication_connection_status rcs;
--#
-- source: suite/rpl/t/rpl_show_slave_running.test:44
SET DEBUG_SYNC='now SIGNAL signal.io_thread_let_running';
--#
-- source: suite/rpl/t/rpl_show_slave_status_deadlock.test:26
CREATE TABLE t1 (f INT) ENGINE= INNODB;
--#
-- source: suite/rpl/t/rpl_show_slave_status_deadlock.test:42
SET DEBUG_SYNC='now WAIT_FOR Reached';
--#
-- source: suite/rpl/t/rpl_show_slave_status_deadlock.test:45
SET DEBUG_SYNC= 'now SIGNAL signal.commit_continue';
--#
-- source: suite/rpl/t/rpl_skip_ddl_errors_cli.test:7
SHOW VARIABLES LIKE 'replica_skip_errors';
--#
-- source: suite/rpl/t/rpl_skip_error.test:32
create table t1 (n int not null primary key);
--#
-- source: suite/rpl/t/rpl_skip_error.test:43
insert into t1 values (2),(3);
--#
-- source: suite/rpl/t/rpl_skip_error.test:47
select * from t1 order by n;
--#
-- source: suite/rpl/t/rpl_skip_error.test:50
insert into t1 values (7),(8);
--#
-- source: suite/rpl/t/rpl_skip_error.test:53
set sql_mode=strict_trans_tables;
--#
-- source: suite/rpl/t/rpl_skip_error.test:54
insert into t1 values (7), (8), (9);
--#
-- source: suite/rpl/t/rpl_skip_error.test:70
create table t1(a int primary key);
--#
-- source: suite/rpl/t/rpl_skip_error.test:99
CREATE TABLE t1(id INT NOT NULL PRIMARY KEY, data INT) Engine=InnoDB;
--#
-- source: suite/rpl/t/rpl_skip_error.test:105
call mtr.add_suppression("Replica SQL.*Could not execute .*te_rows event on table test.t.; Duplicate entry.* Error_code: 1062");
--#
-- source: suite/rpl/t/rpl_skip_error.test:113
INSERT INTO t1 VALUES(2, 1);
--#
-- source: suite/rpl/t/rpl_skip_error.test:115
INSERT INTO t1 VALUES(4, 1);
--#
-- source: suite/rpl/t/rpl_skip_error.test:118
DELETE FROM t1 WHERE id = 4;
--#
-- source: suite/rpl/t/rpl_skip_error.test:120
UPDATE t1 SET id= id + 3, data = 2;
--#
-- source: suite/rpl/t/rpl_skip_error_myisam.test:43
CREATE TABLE t2(id INT NOT NULL PRIMARY KEY, data INT) Engine=MyIsam;
--#
-- source: suite/rpl/t/rpl_skip_error_myisam.test:55
INSERT INTO t2 VALUES(2, 1);
--#
-- source: suite/rpl/t/rpl_skip_error_myisam.test:56
INSERT INTO t2 VALUES(3, 1);
--#
-- source: suite/rpl/t/rpl_skip_error_myisam.test:57
INSERT INTO t2 VALUES(5, 1);
--#
-- source: suite/rpl/t/rpl_skip_error_myisam.test:60
DELETE FROM t2 WHERE id = 5;
--#
-- source: suite/rpl/t/rpl_skip_error_myisam.test:62
UPDATE t2 SET id= id + 3, data = 2;
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave.test:22
CREATE TABLE t1_trans (n INT NOT NULL PRIMARY KEY) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave.test:28
CREATE TABLE t2_trans (a INT) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave.test:29
INSERT INTO t1_trans VALUES (1);
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave.test:30
INSERT INTO t1_trans VALUES (2);
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave.test:34
CREATE TABLE t2_trans (a INT);
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave.test:75
DROP TABLE t1_trans, t2_trans;
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave_myisam.test:25
CREATE TABLE t1_nontrans (n INT NOT NULL PRIMARY KEY) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave_myisam.test:30
CREATE TABLE t2_nontrans (a INT) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave_myisam.test:31
INSERT INTO t1_nontrans VALUES (1);
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave_myisam.test:32
INSERT INTO t1_nontrans VALUES (2);
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave_myisam.test:36
CREATE TABLE t2_nontrans (a INT);
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave_myisam.test:76
DROP TABLE t1_nontrans, t2_nontrans;
--#
-- source: suite/rpl/t/rpl_skip_incident_error.test:58
INSERT INTO t1 (c1, data) VALUES (2, 'b');
--#
-- source: suite/rpl/t/rpl_skip_slave_err_warnings.test:27
INSERT INTO test.t1 VALUES (100);
--#
-- source: suite/rpl/t/rpl_slave_grp_exec.test:32
CREATE TABLE t1 (a INT NOT NULL, b VARCHAR(10)) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_slave_load_in.test:44
create table t2(a int not null auto_increment, b int, primary key(a)) engine=innodb;
--#
-- source: suite/rpl/t/rpl_slave_load_in.test:48
insert into t2(b) values (1);
--#
-- source: suite/rpl/t/rpl_slave_load_in.test:49
insert into t2(b) values (2);
--#
-- source: suite/rpl/t/rpl_slave_load_in_myisam.test:46
create table t1(a int not null auto_increment, b int, primary key(a)) engine=myisam;
--#
-- source: suite/rpl/t/rpl_slave_load_remove_tmpfile.test:36
create table t1(a int not null auto_increment, b int, primary key(a)) engine=innodb;
--#
-- source: suite/rpl/t/rpl_slave_load_remove_tmpfile.test:39
insert into t1(b) values (1);
--#
-- source: suite/rpl/t/rpl_slave_load_remove_tmpfile.test:40
insert into t1(b) values (2);
--#
-- source: suite/rpl/t/rpl_slave_load_remove_tmpfile.test:58
call mtr.add_suppression("LOAD DATA INFILE in the replica SQL Thread can only read from --replica-load-tmpdir");
--#
-- source: suite/rpl/t/rpl_slave_load_remove_tmpfile.test:59
call mtr.add_suppression("The MySQL server is running with the --replica-load-tmpdir option so it cannot execute this statement.*Error_code: MY-001290");
--#
-- source: suite/rpl/t/rpl_slave_load_remove_tmpfile.test:76
call mtr.add_suppression("Replica: Can't get stat of .*");
--#
-- source: suite/rpl/t/rpl_slave_load_remove_tmpfile.test:77
call mtr.add_suppression("Replica SQL for channel '': .*Error .Can.t get stat of.* Error_code: MY-000013");
--#
-- source: suite/rpl/t/rpl_slave_load_remove_tmpfile.test:78
call mtr.add_suppression("Replica.*: File.* not found.*");
--#
-- source: suite/rpl/t/rpl_slave_load_remove_tmpfile.test:79
call mtr.add_suppression("Replica.*: .*Error .File.* not found.* Error_code: MY-000029");
--#
-- source: suite/rpl/t/rpl_slave_register_coverage.test:16
CREATE USER rpl_user;
--#
-- source: suite/rpl/t/rpl_slave_register_coverage.test:21
CHANGE REPLICATION SOURCE TO SOURCE_USER='rpl_user';
--#
-- source: suite/rpl/t/rpl_slave_register_coverage.test:27
CALL mtr.add_suppression(".*Replica I/O thread couldn't register on source.*");
--#
-- source: suite/rpl/t/rpl_slave_register_coverage.test:28
CALL mtr.add_suppression(".* Source command COM_REGISTER_REPLICA failed.*");
--#
-- source: suite/rpl/t/rpl_slave_register_coverage.test:45
DROP USER rpl_user;
--#
-- source: suite/rpl/t/rpl_slave_start.test:12
CALL mtr.add_suppression("Replica: Table 't1' already exists Error_code: MY-001050");
--#
-- source: suite/rpl/t/rpl_slave_start.test:13
CALL mtr.add_suppression("Replica SQL for channel '': .*Error .Table .t1. already exists. on query.* Error_code: MY-001050");
--#
-- source: suite/rpl/t/rpl_slave_start.test:32
SET DEBUG_SYNC='after_start_replica WAIT_FOR signal.continue';
--#
-- source: suite/rpl/t/rpl_slave_start.test:39
SET DEBUG_SYNC="now SIGNAL signal.continue";
--#
-- source: suite/rpl/t/rpl_slave_status.test:45
CHANGE REPLICATION SOURCE TO SOURCE_USER='rpluser_with_length_32_123456789',
SOURCE_PASSWORD='rpl', GET_SOURCE_PUBLIC_KEY = 1, SOURCE_SSL = 1;
--#
-- source: suite/rpl/t/rpl_slave_status.test:94
CHANGE REPLICATION SOURCE TO SOURCE_USER='rpluser_plain', SOURCE_PASSWORD='rpl', SOURCE_SSL = 0, GET_SOURCE_PUBLIC_KEY = 1;
--#
-- source: suite/rpl/t/rpl_slave_status.test:109
CHANGE REPLICATION SOURCE TO SOURCE_USER = 'root', SOURCE_PASSWORD = '', SOURCE_SSL = 0;
--#
-- source: suite/rpl/t/rpl_slave_status.test:128
CHANGE REPLICATION SOURCE TO SOURCE_USER='u1_caching_sha2_password', SOURCE_PASSWORD='pwd', SOURCE_SSL=0, GET_SOURCE_PUBLIC_KEY = 1;
--#
-- source: suite/rpl/t/rpl_slave_status.test:222
DROP USER u2, u3;
--#
-- source: suite/rpl/t/rpl_slow_query_log.test:72
SELECT * FROM mysql.slow_log;
--#
-- source: suite/rpl/t/rpl_slow_query_log.test:121
SET TIMESTAMP= 1;
--#
-- source: suite/rpl/t/rpl_slow_query_log.test:151
SET @old_slow_query_log= @@slow_query_log;
--#
-- source: suite/rpl/t/rpl_slow_query_log.test:206
SET SESSION long_query_time= 2;
--#
-- source: suite/rpl/t/rpl_slow_query_log.test:269
ALTER TABLE t1 ADD INDEX id1(a);
--#
-- source: suite/rpl/t/rpl_slow_query_log.test:307
SET @old_log_slow_replica_statements= @@global.log_slow_replica_statements;
--#
-- source: suite/rpl/t/rpl_source_retry_count_zero_reconnect_limit.test:41
call mtr.add_suppression(".*Failed on request_dump\\(\\) for channel.*");
--#
-- source: suite/rpl/t/rpl_source_retry_count_zero_reconnect_limit.test:42
call mtr.add_suppression(".*Source command COM_BINLOG_DUMP failed*");
--#
-- source: suite/rpl/t/rpl_source_retry_count_zero_reconnect_limit.test:45
CHANGE REPLICATION SOURCE TO SOURCE_CONNECT_RETRY= 1, SOURCE_RETRY_COUNT= 0;
--#
-- source: suite/rpl/t/rpl_source_retry_count_zero_reconnect_limit.test:53
CREATE TABLE t_retry_zero (id INT PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_source_retry_count_zero_reconnect_limit.test:54
INSERT INTO t_retry_zero VALUES (1);
--#
-- source: suite/rpl/t/rpl_source_retry_count_zero_reconnect_limit.test:61
DROP TABLE t_retry_zero;
--#
-- source: suite/rpl/t/rpl_sp_privileges.test:23
CREATE TABLE t1 (f INT NOT NULL PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_sp_privileges.test:32
GRANT CREATE ROUTINE ON test.* TO 'testuser'@'localhost';
--#
-- source: suite/rpl/t/rpl_sp_privileges.test:33
GRANT REPLICATION CLIENT ON *.* TO 'testuser'@'localhost';
--#
-- source: suite/rpl/t/rpl_spec_variables.test:28
SET @restore_slave_max_heap_table_size=@@global.max_heap_table_size;
--#
-- source: suite/rpl/t/rpl_spec_variables.test:60
CREATE TABLE t2 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY, b VARCHAR(10), c CHAR(254)) ENGINE=MEMORY;
--#
-- source: suite/rpl/t/rpl_spec_variables.test:65
INSERT INTO t2 (b,c) VALUES ('slave', REPEAT('A', 254));
--#
-- source: suite/rpl/t/rpl_spec_variables.test:88
SET @restore_master_storage_engine=@@global.default_storage_engine;
--#
-- source: suite/rpl/t/rpl_spec_variables.test:90
SET @@session.default_storage_engine=InnoDB;
--#
-- source: suite/rpl/t/rpl_spec_variables.test:93
SET @restore_slave_storage_engine=@@global.default_storage_engine;
--#
-- source: suite/rpl/t/rpl_spec_variables.test:95
SET @@session.default_storage_engine=Memory;
--#
-- source: suite/rpl/t/rpl_spec_variables.test:98
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY, b VARCHAR(10));
--#
-- source: suite/rpl/t/rpl_spec_variables.test:99
CREATE TABLE t2 (a INT NOT NULL PRIMARY KEY, b VARCHAR(10)) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_spec_variables.test:102
CREATE TABLE t3 (a INT NOT NULL PRIMARY KEY, b VARCHAR(10));
--#
-- source: suite/rpl/t/rpl_spec_variables.test:129
SET @@session.sql_mode=ANSI;
--#
-- source: suite/rpl/t/rpl_spec_variables.test:133
SET @@session.sql_mode=TRADITIONAL;
--#
-- source: suite/rpl/t/rpl_spec_variables.test:136
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY, b VARCHAR(10), c DATE);
--#
-- source: suite/rpl/t/rpl_spec_variables.test:137
INSERT INTO t1 VALUES (1, 'master', '0000-00-00');
--#
-- source: suite/rpl/t/rpl_spec_variables.test:142
INSERT INTO t1 VALUES (1, 'slave', '0000-00-00');
--#
-- source: suite/rpl/t/rpl_spec_variables.test:145
SET @@session.sql_mode=DEFAULT;
--#
-- source: suite/rpl/t/rpl_spec_variables.test:164
call mtr.add_suppression("The table 't[12]' is full");
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:27
SET @@session.auto_increment_offset=10;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:31
SET @@session.auto_increment_increment=3;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:33
SET @@session.auto_increment_offset=20;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:36
CREATE TABLE t1 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY, b VARCHAR(10)) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:37
INSERT INTO t1 (b) VALUES ('master');
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:42
CREATE TABLE t2 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY, b VARCHAR(10)) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:43
INSERT INTO t1 (b) VALUES ('slave');
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:45
INSERT INTO t2 (b) VALUES ('slave');
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:65
SET auto_increment_increment=1;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:66
SET auto_increment_offset=1;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:76
SET @restore_master_character_set_database=@@global.character_set_database;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:77
SET @restore_master_collation_server=@@global.collation_server;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:79
SET @@session.character_set_database=latin1;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:81
SET @@session.collation_server=latin1_german1_ci;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:85
SET @restore_slave_character_set_database=@@global.character_set_database;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:86
SET @restore_slave_collation_server=@@global.collation_server;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:88
SET @@session.character_set_database=utf8mb3;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:90
SET @@session.collation_server=utf8mb3_bin;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:95
SHOW CREATE SCHEMA s1;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:96
CREATE TABLE s1.t1 (a INT NOT NULL PRIMARY KEY, b VARCHAR(10)) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:103
SHOW CREATE SCHEMA s2;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:104
CREATE TABLE s1.t2 (a INT NOT NULL PRIMARY KEY, b VARCHAR(10)) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:105
CREATE TABLE s2.t1 (a INT NOT NULL PRIMARY KEY, b VARCHAR(10)) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:108
SHOW CREATE TABLE s2.t1;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:109
DROP TABLE s2.t1;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:113
SET @@session.collation_server=latin1_swedish_ci;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:121
DROP TABLE IF EXISTS s1.t1,s1.t2;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:133
SET @@session.default_week_format=0;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:137
SET @@session.default_week_format=1;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:140
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY, b VARCHAR(10), c INT) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:141
INSERT INTO t1 VALUES (1, 'master ', WEEK('2008-01-07'));
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:145
INSERT INTO t1 VALUES (2, 'slave ', WEEK('2008-01-07'));
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:162
SET @old_local_infile= @@global.local_infile;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:166
CREATE TABLE t1 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY, b VARCHAR(20), c CHAR(254)) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_special_charset.test:18
CREATE TABLE t1(i VARCHAR(20)) CHARACTER SET latin1;
--#
-- source: suite/rpl/t/rpl_special_charset.test:19
INSERT INTO t1 VALUES (0xFFFF);
--#
-- source: suite/rpl/t/rpl_sql_require_primary_key.test:19
CREATE TABLE t2 (c1 INT, c2 TEXT);
--#
-- source: suite/rpl/t/rpl_sql_thread_error.test:30
CALL mtr.add_suppression("Relay log read failure");
--#
-- source: suite/rpl/t/rpl_sql_thread_error.test:31
SET @save_debug=@@GLOBAL.debug;
--#
-- source: suite/rpl/t/rpl_ssl.test:23
create table t1 (t int auto_increment, KEY(t));
--#
-- source: suite/rpl/t/rpl_ssl.test:32
SOURCE_USER='replssl',
  SOURCE_PASSWORD='',
  SOURCE_SSL_CA ='$MYSQL_TEST_DIR/std_data/cacert.pem',
  SOURCE_SSL_CERT='$MYSQL_TEST_DIR/std_data/client-cert.pem',
  SOURCE_SSL_KEY='$MYSQL_TEST_DIR/std_data/client-key.pem';
--#
-- source: suite/rpl/t/rpl_ssl.test:102
select count(*) t1;
--#
-- source: suite/rpl/t/rpl_ssl.test:120
CHANGE REPLICATION SOURCE TO
 SOURCE_USER = 'root',
 SOURCE_SSL = 0,
 SOURCE_SSL_CA = '',
 SOURCE_SSL_CERT = '',
 SOURCE_SSL_KEY = '',
 SOURCE_SSL_CRL='',
 SOURCE_SSL_CRLPATH='';
--#
-- source: suite/rpl/t/rpl_ssl.test:136
CHANGE REPLICATION SOURCE TO
 SOURCE_USER = 'root',
 SOURCE_SSL_CA = '',
 SOURCE_SSL_CERT = '',
 SOURCE_SSL_KEY = '',
 SOURCE_SSL_CRL='',
 SOURCE_SSL_CRLPATH='';
--#
-- source: suite/rpl/t/rpl_ssl1.test:14
create table t1 (t int);
