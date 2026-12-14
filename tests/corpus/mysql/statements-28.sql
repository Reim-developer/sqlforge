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
-- source: suite/clone/t/ddl_truncate_same.test:61
SET DEBUG_SYNC = 'now SIGNAL resume_clone_3';
--#
-- source: suite/clone/t/ddl_truncate_same.test:64
SET DEBUG_SYNC = 'now WAIT_FOR start_ddl_4';
--#
-- source: suite/clone/t/ddl_truncate_same.test:69
SET DEBUG_SYNC = 'now SIGNAL resume_clone_4';
--#
-- source: suite/clone/t/ddl_truncate_same.test:72
SET DEBUG_SYNC = 'now WAIT_FOR start_ddl_5';
--#
-- source: suite/clone/t/ddl_truncate_same.test:77
SET DEBUG_SYNC = 'now SIGNAL resume_clone_5';
--#
-- source: suite/clone/t/ddl_truncate_same.test:80
SET DEBUG_SYNC = 'now WAIT_FOR start_ddl_6';
--#
-- source: suite/clone/t/ddl_truncate_same.test:85
SET DEBUG_SYNC = 'now SIGNAL resume_clone_6';
--#
-- source: suite/clone/t/ddl_truncate_same.test:106
select STATE, ERROR_NO, length(BINLOG_FILE) > 0, length(GTID_EXECUTED) > 0,
(BINLOG_POSITION > 0) from performance_schema.clone_status;
--#
-- source: suite/clone/t/ddl_truncate_same.test:110
CALL execute_dml(3, 0, 1, 1, 1, 0);
--#
-- source: suite/clone/t/ddl_truncate_same.test:115
SELECT count(*) from t1;
--#
-- source: suite/clone/t/ddl_truncate_same.test:116
SELECT col1, col2, col3 FROM t1 ORDER BY col1 LIMIT 10;
--#
-- source: suite/clone/t/ddl_truncate_same.test:117
SELECT col1, col2, col3 FROM t1 ORDER BY col1 DESC LIMIT 10;
--#
-- source: suite/clone/t/ddl_truncate_same.test:120
SELECT count(*) from t2;
--#
-- source: suite/clone/t/ddl_truncate_same.test:121
SELECT col1, col2, col3 FROM t2 ORDER BY col1 LIMIT 10;
--#
-- source: suite/clone/t/ddl_truncate_same.test:122
SELECT col1, col2, col3 FROM t2 ORDER BY col1 DESC LIMIT 10;
--#
-- source: suite/clone/t/ddl_undo.test:10
SHOW VARIABLES LIKE 'innodb_undo_log_encrypt';
--#
-- source: suite/clone/t/error_archival.test:11
set sort_buffer_size=1048576;
--#
-- source: suite/clone/t/error_archival.test:13
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* The redo log archiver is aborted as it was lagging behind at LSN = .*");
--#
-- source: suite/clone/t/error_archival.test:31
call execute_dml(0, 0, 100, 100, 10, 0);
--#
-- source: suite/clone/t/error_archival.test:37
SELECT col1, col2, col3, SUBSTRING(col4, 1000, 32) FROM t1 ORDER BY col1 LIMIT 10;
--#
-- source: suite/clone/t/error_archival.test:38
SELECT col1, col2, col3, SUBSTRING(col4, 1000, 32) FROM t1 ORDER BY col1 DESC LIMIT 10;
--#
-- source: suite/clone/t/error_archival.test:42
SELECT col1, col2, col3, SUBSTRING(col4, 1000, 32) FROM t2 ORDER BY col1 LIMIT 10;
--#
-- source: suite/clone/t/error_archival.test:43
SELECT col1, col2, col3, SUBSTRING(col4, 1000, 32) FROM t2 ORDER BY col1 DESC LIMIT 10;
--#
-- source: suite/clone/t/error_archival.test:48
SET DEBUG_SYNC = 'clone_file_copy SIGNAL start_dml1 WAIT_FOR resume_clone1';
--#
-- source: suite/clone/t/error_archival.test:49
SET DEBUG_SYNC = 'clone_page_copy SIGNAL start_dml2 WAIT_FOR resume_clone2';
--#
-- source: suite/clone/t/error_archival.test:54
SET DEBUG_SYNC = 'now WAIT_FOR start_dml1';
--#
-- source: suite/clone/t/error_archival.test:56
CALL execute_dml(1, 0, 100, 500, 50, 1);
--#
-- source: suite/clone/t/error_archival.test:60
SET DEBUG_SYNC = 'now SIGNAL resume_clone1';
--#
-- source: suite/clone/t/error_archival.test:62
SET DEBUG_SYNC = 'now WAIT_FOR start_dml2';
--#
-- source: suite/clone/t/error_archival.test:64
CALL execute_dml(1, 0, 100, 300, 50, 1);
--#
-- source: suite/clone/t/error_archival.test:66
SET DEBUG_SYNC = 'now SIGNAL resume_clone2';
--#
-- source: suite/clone/t/error_archival.test:87
call execute_dml(3, 0, 1, 1, 1, 0);
--#
-- source: suite/clone/t/error_archival.test:95
call execute_dml(0, 0, 200, 200, 10, 0);
--#
-- source: suite/clone/t/error_archival.test:143
SELECT col1, col3, SUBSTRING(col4, 1000, 32) FROM t1 ORDER BY col1 LIMIT 10;
--#
-- source: suite/clone/t/error_archival.test:144
SELECT col1, col3, SUBSTRING(col4, 1000, 32) FROM t1 ORDER BY col1 DESC LIMIT 10;
--#
-- source: suite/clone/t/error_archival.test:148
SELECT col1, col3, SUBSTRING(col4, 1000, 32) FROM t2 ORDER BY col1 LIMIT 10;
--#
-- source: suite/clone/t/error_archival.test:149
SELECT col1, col3, SUBSTRING(col4, 1000, 32) FROM t2 ORDER BY col1 DESC LIMIT 10;
--#
-- source: suite/clone/t/error_archival.test:170
set sort_buffer_size=DEFAULT;
--#
-- source: suite/clone/t/error_ddl.test:6
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* InnoDB redo logging is disabled. All data could be lost in case of a server crash");
--#
-- source: suite/clone/t/error_ddl.test:7
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* InnoDB redo logging is enabled. Data is now safe and can be recovered in case of a server crash.");
--#
-- source: suite/clone/t/error_ddl.test:20
SET DEBUG_SYNC = 'fil_ibd_created_space SIGNAL start_clone WAIT_FOR resume_ddl_1';
--#
-- source: suite/clone/t/error_ddl.test:27
SET DEBUG_SYNC = 'now WAIT_FOR start_clone';
--#
-- source: suite/clone/t/error_ddl.test:28
SET DEBUG_SYNC = 'clone_begin_wait_ddl SIGNAL start_ddl_1 WAIT_FOR resume_clone_1';
--#
-- source: suite/clone/t/error_ddl.test:29
SET DEBUG_SYNC = 'clone_file_copy SIGNAL start_ddl_2 WAIT_FOR resume_clone_2';
--#
-- source: suite/clone/t/error_ddl.test:35
SET DEBUG_SYNC = 'clone_notify_ddl_before_state_block SIGNAL resume_ddl_1';
--#
-- source: suite/clone/t/error_ddl.test:42
SET DEBUG_SYNC= 'now SIGNAL resume_clone_1';
--#
-- source: suite/clone/t/error_ddl.test:67
INSERT INTO t1 values(10), (20), (30);
--#
-- source: suite/clone/t/error_ddl.test:68
SELECT * FROM t1 ORDER BY col1;
--#
-- source: suite/clone/t/error_ddl.test:81
SET DEBUG_SYNC= 'now SIGNAL resume_clone_2';
--#
-- source: suite/clone/t/error_ddl.test:95
SET DEBUG_SYNC = 'clone_file_copy SIGNAL start_ddl WAIT_FOR resume_clone';
--#
-- source: suite/clone/t/error_ddl.test:100
SET DEBUG_SYNC = 'now WAIT_FOR start_ddl';
--#
-- source: suite/clone/t/error_ddl.test:101
SET DEBUG_SYNC = 'clone_notify_ddl_before_state_block SIGNAL resume_clone';
--#
-- source: suite/clone/t/error_ddl.test:103
CREATE TABLE t2(col1 int);
--#
-- source: suite/clone/t/error_ddl.test:104
INSERT INTO t2 VALUES(10), (20), (30);
--#
-- source: suite/clone/t/error_ddl.test:105
SELECT * FROM t2 ORDER BY col1;
--#
-- source: suite/clone/t/error_ddl_lock.test:19
SHOW VARIABLES LIKE 'clone_ddl_timeout';
--#
-- source: suite/clone/t/error_ddl_lock.test:20
SHOW VARIABLES LIKE 'clone_block_ddl';
--#
-- source: suite/clone/t/error_ddl_lock.test:28
SHOW VARIABLES LIKE "lock_wait_timeout";
--#
-- source: suite/clone/t/error_ddl_lock.test:45
SHOW STATUS LIKE 'innodb_redo_log_enabled';
--#
-- source: suite/clone/t/error_ddl_lock.test:60
UPDATE t1 SET col2 = col1 + 1000;
--#
-- source: suite/clone/t/error_ddl_lock.test:72
UPDATE t1 SET col3 = col2 + 1000;
--#
-- source: suite/clone/t/error_ddl_notification.test:14
CREATE TABLE t1(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB);
--#
-- source: suite/clone/t/error_ddl_notification.test:16
CREATE TABLE t2(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
ENCRYPTION = 'Y';
--#
-- source: suite/clone/t/error_ddl_notification.test:26
SET DEBUG_SYNC = 'clone_state_transit_file_copy SIGNAL start_ddl WAIT_FOR resume_clone_file';
--#
-- source: suite/clone/t/error_ddl_notification.test:27
SET DEBUG_SYNC = 'clone_page_copy SIGNAL start_ddl_inplace WAIT_FOR resume_clone_page';
--#
-- source: suite/clone/t/error_ddl_notification.test:80
SET DEBUG_SYNC = 'now SIGNAL resume_clone_file';
--#
-- source: suite/clone/t/error_ddl_notification.test:83
SET DEBUG_SYNC = 'now WAIT_FOR start_ddl_inplace';
--#
-- source: suite/clone/t/error_ddl_notification.test:90
SET DEBUG_SYNC = 'now SIGNAL resume_clone_page';
--#
-- source: suite/clone/t/error_features.test:32
CREATE TABLE t1(col1 INT PRIMARY KEY, col2 char(64));
--#
-- source: suite/clone/t/error_features.test:34
INSERT INTO t1 VALUES(10, 'clone row 1');
--#
-- source: suite/clone/t/error_features.test:35
INSERT INTO t1 VALUES(20, 'clone row 2');
--#
-- source: suite/clone/t/error_features.test:36
INSERT INTO t1 VALUES(30, 'clone row 3');
--#
-- source: suite/clone/t/error_features.test:40
CREATE SCHEMA testdb_clone;
--#
-- source: suite/clone/t/error_features.test:41
CREATE USER 'user_clone'@'localhost' IDENTIFIED BY '123';
--#
-- source: suite/clone/t/error_features.test:42
GRANT ALL ON testdb_clone.* TO 'user_clone'@'localhost';
--#
-- source: suite/clone/t/error_features.test:43
GRANT SELECT ON performance_schema.* to 'user_clone'@'localhost';
--#
-- source: suite/clone/t/error_features.test:44
SELECT USER, HOST, PRIV FROM mysql.global_grants
WHERE USER = 'user_clone' ORDER BY PRIV;
--#
-- source: suite/clone/t/error_features.test:49
SELECT user();
--#
-- source: suite/clone/t/error_features.test:57
GRANT SYSTEM_VARIABLES_ADMIN ON *.* TO 'user_clone'@'localhost';
--#
-- source: suite/clone/t/error_features.test:63
USE testdb_clone;
--#
-- source: suite/clone/t/error_features.test:71
SELECT * from t1 ORDER BY col1;
--#
-- source: suite/clone/t/error_features.test:82
GRANT BACKUP_ADMIN on *.* to 'user_clone'@'localhost';
--#
-- source: suite/clone/t/error_features.test:97
select @@clone_valid_donor_list;
--#
-- source: suite/clone/t/error_features.test:98
set @blah = '127.0.0.1:8976';
--#
-- source: suite/clone/t/error_features.test:134
DROP SCHEMA testdb_clone;
--#
-- source: suite/clone/t/error_features.test:135
DROP USER 'user_clone'@'localhost';
--#
-- source: suite/clone/t/error_features.test:143
CREATE TABLE t2(col1 INT PRIMARY KEY) TABLESPACE = tbs1;
--#
-- source: suite/clone/t/error_features.test:178
CREATE TABLE t1 (col1 INT PRIMARY KEY)  ENCRYPTION="Y";
--#
-- source: suite/clone/t/error_features.test:191
SELECT @@global.innodb_redo_log_encrypt ;
--#
-- source: suite/clone/t/error_features.test:192
SELECT @@global.innodb_undo_log_encrypt ;
--#
-- source: suite/clone/t/error_features.test:218
SELECT @@sql_require_primary_key into @saved_sql_require_primary_key;
--#
-- source: suite/clone/t/error_features.test:219
SET sql_require_primary_key = OFF;
--#
-- source: suite/clone/t/error_features.test:226
SET sql_require_primary_key = ON;
--#
-- source: suite/clone/t/local_basic.test:11
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Non innodb table: .* is not cloned and is empty.");
--#
-- source: suite/clone/t/local_basic.test:12
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Clone removing all user data for provisioning: .*");
--#
-- source: suite/clone/t/local_basic.test:15
CREATE TABLE t1(col1 INT PRIMARY KEY, col2 char(64), FULLTEXT KEY fts_index(col2));
--#
-- source: suite/clone/t/local_basic.test:23
SELECT count(*) FROM mysql.general_log;
--#
-- source: suite/clone/t/local_basic.test:24
SELECT count(*) FROM mysql.slow_log;
--#
-- source: suite/clone/t/local_basic.test:27
CREATE TABLE t_myisam(col1 INT PRIMARY KEY, col2 char(64)) ENGINE=MyISAM;
--#
-- source: suite/clone/t/local_basic.test:28
INSERT INTO t_myisam VALUES(10, 'myisam not cloned row 1');
--#
-- source: suite/clone/t/local_basic.test:29
SELECT * from t_myisam ORDER BY col1;
--#
-- source: suite/clone/t/local_basic.test:31
CREATE TABLE t_csv(col1 INT NOT NULL, col2 char(64) NOT NULL) ENGINE=CSV;
--#
-- source: suite/clone/t/local_basic.test:32
INSERT INTO t_csv VALUES(10, 'csv not cloned row 1');
--#
-- source: suite/clone/t/local_basic.test:33
SELECT * from t_csv ORDER BY col1;
--#
-- source: suite/clone/t/local_basic.test:36
CREATE SCHEMA non_innodb;
--#
-- source: suite/clone/t/local_basic.test:37
CREATE TABLE non_innodb.t_myisam(col1 INT PRIMARY KEY, col2 char(64)) ENGINE=MyISAM;
--#
-- source: suite/clone/t/local_basic.test:38
INSERT INTO non_innodb.t_myisam VALUES(10, 'myisam not cloned row 1');
--#
-- source: suite/clone/t/local_basic.test:39
INSERT INTO non_innodb.t_myisam VALUES(20, 'myisam not cloned row 2');
--#
-- source: suite/clone/t/local_basic.test:40
INSERT INTO non_innodb.t_myisam VALUES(30, 'myisam not cloned row 3');
--#
-- source: suite/clone/t/local_basic.test:41
SELECT * from non_innodb.t_myisam ORDER BY col1;
--#
-- source: suite/clone/t/local_basic.test:43
CREATE TABLE non_innodb.t_csv(col1 INT NOT NULL, col2 char(64) NOT NULL) ENGINE=CSV;
--#
-- source: suite/clone/t/local_basic.test:44
INSERT INTO non_innodb.t_csv VALUES(10, 'csv not cloned row 1');
--#
-- source: suite/clone/t/local_basic.test:45
INSERT INTO non_innodb.t_csv VALUES(20, 'csv not cloned row 2');
--#
-- source: suite/clone/t/local_basic.test:46
INSERT INTO non_innodb.t_csv VALUES(30, 'csv not cloned row 3');
--#
-- source: suite/clone/t/local_basic.test:47
SELECT * from non_innodb.t_csv ORDER BY col1;
--#
-- source: suite/clone/t/local_basic.test:50
CREATE SCHEMA schema_read_only;
--#
-- source: suite/clone/t/local_basic.test:51
CREATE TABLE schema_read_only.t_myisam(col1 INT PRIMARY KEY, col2 char(64))
  ENGINE=MyISAM;
--#
-- source: suite/clone/t/local_basic.test:53
INSERT INTO schema_read_only.t_myisam VALUES(10, 'myisam not cloned row 1');
--#
-- source: suite/clone/t/local_basic.test:54
INSERT INTO schema_read_only.t_myisam VALUES(20, 'myisam not cloned row 2');
--#
-- source: suite/clone/t/local_basic.test:55
INSERT INTO schema_read_only.t_myisam VALUES(30, 'myisam not cloned row 3');
--#
-- source: suite/clone/t/local_basic.test:56
SELECT * from schema_read_only.t_myisam ORDER BY col1;
--#
-- source: suite/clone/t/local_basic.test:58
CREATE TABLE schema_read_only.t_csv(col1 INT NOT NULL, col2 char(64) NOT NULL)
  ENGINE=CSV;
--#
-- source: suite/clone/t/local_basic.test:60
INSERT INTO schema_read_only.t_csv VALUES(10, 'csv not cloned row 1');
--#
-- source: suite/clone/t/local_basic.test:61
INSERT INTO schema_read_only.t_csv VALUES(20, 'csv not cloned row 2');
--#
-- source: suite/clone/t/local_basic.test:62
INSERT INTO schema_read_only.t_csv VALUES(30, 'csv not cloned row 3');
--#
-- source: suite/clone/t/local_basic.test:63
SELECT * from schema_read_only.t_csv ORDER BY col1;
--#
-- source: suite/clone/t/local_basic.test:65
CREATE TABLE schema_read_only.t_innodb(col1 INT PRIMARY KEY, col2 char(64))
  ENGINE=InnoDB;
--#
-- source: suite/clone/t/local_basic.test:67
INSERT INTO schema_read_only.t_innodb VALUES(10, 'innodb cloned row 1');
--#
-- source: suite/clone/t/local_basic.test:68
INSERT INTO schema_read_only.t_innodb VALUES(20, 'innodb cloned row 2');
--#
-- source: suite/clone/t/local_basic.test:69
INSERT INTO schema_read_only.t_innodb VALUES(30, 'innodb cloned row 3');
--#
-- source: suite/clone/t/local_basic.test:70
SELECT * from schema_read_only.t_innodb ORDER BY col1;
--#
-- source: suite/clone/t/local_basic.test:72
ALTER SCHEMA schema_read_only READ ONLY=1;
--#
-- source: suite/clone/t/local_basic.test:77
SET LOCAL explicit_defaults_for_timestamp = OFF;
--#
-- source: suite/clone/t/local_basic.test:78
SHOW VARIABLES LIKE 'explicit_defaults_for_timestamp';
--#
-- source: suite/clone/t/local_basic.test:84
SET LOCAL explicit_defaults_for_timestamp = default;
--#
-- source: suite/clone/t/local_basic.test:95
SELECT PLUGIN_NAME, PLUGIN_STATUS FROM INFORMATION_SCHEMA.PLUGINS
WHERE PLUGIN_NAME LIKE '%clone%';
--#
-- source: suite/clone/t/local_basic.test:121
INSERT INTO t1 VALUES(40, 'clone row 4');
--#
-- source: suite/clone/t/local_basic.test:125
INSERT INTO t_myisam VALUES(40, 'myisam not cloned row 4');
--#
-- source: suite/clone/t/local_basic.test:128
INSERT INTO t_csv VALUES(40, 'csv not cloned row 4');
--#
-- source: suite/clone/t/local_basic.test:131
INSERT INTO non_innodb.t_myisam VALUES(40, 'myisam not cloned row 4');
--#
-- source: suite/clone/t/local_basic.test:134
INSERT INTO non_innodb.t_csv VALUES(40, 'csv not cloned row 4');
--#
-- source: suite/clone/t/local_basic.test:139
INSERT INTO schema_read_only.t_myisam VALUES(40, 'myisam not cloned row 4');
--#
-- source: suite/clone/t/local_basic.test:143
INSERT INTO schema_read_only.t_csv VALUES(40, 'csv not cloned row 4');
--#
-- source: suite/clone/t/local_basic.test:147
INSERT INTO schema_read_only.t_innodb VALUES(40, 'innodb cloned row 4');
--#
-- source: suite/clone/t/local_basic.test:150
SHOW CREATE SCHEMA schema_read_only;
--#
-- source: suite/clone/t/local_basic.test:170
DROP TABLE t_myisam;
--#
-- source: suite/clone/t/local_basic.test:171
DROP TABLE t_csv;
--#
-- source: suite/clone/t/local_basic.test:173
DROP TABLE non_innodb.t_myisam;
--#
-- source: suite/clone/t/local_basic.test:174
DROP TABLE non_innodb.t_csv;
--#
-- source: suite/clone/t/local_basic.test:176
DROP SCHEMA non_innodb;
--#
-- source: suite/clone/t/local_basic.test:178
ALTER SCHEMA schema_read_only READ ONLY=0;
--#
-- source: suite/clone/t/local_basic.test:179
DROP SCHEMA schema_read_only;
--#
-- source: suite/clone/t/local_basic.test:211
SET @gtid_next_saved = @@SESSION.GTID_NEXT;
--#
-- source: suite/clone/t/local_boundary.test:17
call execute_dml(0, 0, 150, 150, 10, 0);
--#
-- source: suite/clone/t/local_boundary.test:44
CALL execute_dml(1, 0, 150, 200, 100, 1);
--#
-- source: suite/clone/t/local_boundary.test:81
call execute_dml(0, 0, 150, 150, 100, 0);
--#
-- source: suite/clone/t/local_boundary.test:106
CALL execute_dml(1, 0, 10, 10, 10, 1);
--#
-- source: suite/clone/t/local_boundary.test:216
call execute_dml(0, 0, 50, 50, 10, 0);
--#
-- source: suite/clone/t/local_boundary.test:235
SET DEBUG_SYNC = 'clone_redo_copy SIGNAL start_dml3 WAIT_FOR resume_clone3';
--#
-- source: suite/clone/t/local_boundary.test:259
SET DEBUG_SYNC = 'now WAIT_FOR start_dml3';
--#
-- source: suite/clone/t/local_dml.test:25
SELECT TABLESPACE_NAME, FILE_NAME, FILE_TYPE, ENGINE
       FROM INFORMATION_SCHEMA.FILES
       WHERE FILE_NAME LIKE '%undo_00%'
       ORDER BY TABLESPACE_NAME;
--#
-- source: suite/clone/t/local_dml.test:35
SHOW VARIABLES LIKE "clone_buffer_size";
--#
-- source: suite/clone/t/local_dml.test:49
CREATE TABLE t1(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
ROW_FORMAT = COMPRESSED;
--#
-- source: suite/clone/t/local_dml.test:51
CREATE TABLE t2(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
ROW_FORMAT = COMPRESSED;
--#
-- source: suite/clone/t/local_dml.test:123
show variables like 'clone_autotune_concurrency';
--#
-- source: suite/clone/t/local_dml.test:187
SELECT NAME, SPACE_TYPE, STATE
       FROM INFORMATION_SCHEMA.INNODB_TABLESPACES
       WHERE SPACE_TYPE = 'Undo';
--#
-- source: suite/clone/t/local_dml.test:190
SELECT TABLESPACE_NAME, FILE_NAME, FILE_TYPE, ENGINE
       FROM INFORMATION_SCHEMA.FILES
       WHERE FILE_NAME LIKE '%undo_00%';
--#
-- source: suite/clone/t/local_encrypt.test:23
SET DEBUG_SYNC = 'clone_file_copy SIGNAL set_encryption WAIT_FOR resume_clone';
--#
-- source: suite/clone/t/local_encrypt.test:28
SET DEBUG_SYNC = 'now WAIT_FOR set_encryption';
--#
-- source: suite/clone/t/local_encrypt.test:30
SHOW VARIABLES LIKE 'innodb_redo_log_encrypt';
--#
-- source: suite/clone/t/local_encrypt.test:38
SET DEBUG_SYNC = 'now SIGNAL resume_clone';
--#
-- source: suite/clone/t/local_encrypt.test:55
CREATE TABLE t1(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
ROW_FORMAT = COMPRESSED ENCRYPTION = "Y";
--#
-- source: suite/clone/t/local_encrypt.test:60
CREATE TABLE t2(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
ENCRYPTION="Y" TABLESPACE = tbs1;
--#
-- source: suite/clone/t/local_encrypt.test:74
CREATE TABLE t1(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
COMPRESSION = "LZ4"  ENCRYPTION = "Y";
--#
-- source: suite/clone/t/local_encrypt.test:84
CREATE TABLE t2(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
COMPRESSION = "ZLIB";
--#
-- source: suite/clone/t/local_encrypt.test:92
call execute_dml(0, 0, 200, 200, 100, 0);
--#
-- source: suite/clone/t/local_encrypt.test:153
CALL execute_dml(1, 0, 200, 500, 100, 1);
--#
-- source: suite/clone/t/local_features.test:28
CREATE TABLE t2(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
TABLESPACE = tbs1;
--#
-- source: suite/clone/t/local_file_extend.test:35
call execute_dml(0, 0, 20, 20, 10, 0);
--#
-- source: suite/clone/t/local_file_extend.test:52
SET DEBUG_SYNC = 'clone_file_copy SIGNAL start_insert1 WAIT_FOR resume_clone1';
--#
-- source: suite/clone/t/local_file_extend.test:57
SET DEBUG_SYNC = 'now WAIT_FOR start_insert1';
--#
-- source: suite/clone/t/local_file_extend.test:59
call execute_dml(0, 50, 20, 20, 500, 0);
--#
-- source: suite/clone/t/local_file_extend.test:95
call execute_dml(0, 0, 10, 10, 2, 0);
--#
-- source: suite/clone/t/local_file_extend.test:112
SET DEBUG_SYNC = 'clone_file_copy SIGNAL start_dml WAIT_FOR resume_clone2';
--#
-- source: suite/clone/t/local_file_extend.test:113
SET DEBUG_SYNC = 'clone_page_copy SIGNAL start_insert2 WAIT_FOR resume_clone3';
--#
-- source: suite/clone/t/local_file_extend.test:118
SET DEBUG_SYNC = 'now WAIT_FOR start_dml';
--#
-- source: suite/clone/t/local_file_extend.test:120
call execute_dml(1, 0, 20, 20, 10, 1);
--#
-- source: suite/clone/t/local_file_extend.test:128
SET DEBUG_SYNC = 'now WAIT_FOR start_insert2';
--#
-- source: suite/clone/t/local_file_extend.test:134
SET DEBUG_SYNC = 'now SIGNAL resume_clone3';
--#
-- source: suite/clone/t/local_xa.test:6
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* \\[Server\\] Found 1 prepared XA transactions");
--#
-- source: suite/clone/t/local_xa.test:17
call execute_dml(0, 0, 10, 10, 1, 0);
--#
-- source: suite/clone/t/local_xa.test:25
XA start 'xa_trx_1';
--#
-- source: suite/clone/t/local_xa.test:26
update t1 set col2 = 100;
--#
-- source: suite/clone/t/local_xa.test:27
XA end 'xa_trx_1';
--#
-- source: suite/clone/t/local_xa.test:29
SET DEBUG_SYNC = 'xa_block_clone SIGNAL start_clone WAIT_FOR resume_xa_1';
--#
-- source: suite/clone/t/local_xa.test:35
SET DEBUG_SYNC = 'clone_wait_xa SIGNAL resume_xa_1';
--#
-- source: suite/clone/t/local_xa.test:36
SET DEBUG_SYNC = 'clone_block_xa SIGNAL resume_xa_2 WAIT_FOR resume_clone';
--#
-- source: suite/clone/t/local_xa.test:42
SET DEBUG_SYNC = 'now WAIT_FOR resume_xa_2';
--#
-- source: suite/clone/t/local_xa.test:43
SET DEBUG_SYNC = 'xa_wait_clone SIGNAL resume_clone';
--#
-- source: suite/clone/t/local_xa.test:59
SELECT col1, col2, col3, SUBSTRING(col4, 1000, 32) FROM t1 ORDER BY col1;
--#
-- source: suite/clone/t/local_xa.test:71
XA recover;
--#
-- source: suite/clone/t/local_xa.test:72
XA commit 'xa_trx_1';
--#
-- source: suite/clone/t/monitor_progress.test:9
CALL sys.ps_setup_disable_thread(CONNECTION_ID());
--#
-- source: suite/clone/t/monitor_progress.test:25
CALL sys.ps_setup_enable_instrument('%stage/innodb/clone%');
--#
-- source: suite/clone/t/monitor_progress.test:27
CALL sys.ps_setup_enable_instrument('statement/clone/%');
--#
-- source: suite/clone/t/monitor_progress.test:30
CALL sys.ps_setup_enable_consumer('events_statements%');
--#
-- source: suite/clone/t/monitor_progress.test:32
CALL sys.ps_setup_enable_consumer('events_stages%');
--#
-- source: suite/clone/t/monitor_progress.test:34
SELECT *
FROM performance_schema.setup_instruments
WHERE name LIKE "%stage/innodb/clone%"
OR name LIKE "statement/clone/%"
OR name LIKE "wait/io/file/innodb/innodb_clone_file"
ORDER BY NAME;
--#
-- source: suite/clone/t/monitor_progress.test:41
SELECT *
FROM performance_schema.setup_consumers
WHERE name LIKE "events_statements_%" OR name LIKE "events_stages_%"
ORDER BY NAME;
--#
-- source: suite/clone/t/monitor_progress.test:46
TRUNCATE TABLE performance_schema.events_stages_history;
--#
-- source: suite/clone/t/monitor_progress.test:47
TRUNCATE TABLE performance_schema.events_stages_history_long;
--#
-- source: suite/clone/t/monitor_progress.test:48
TRUNCATE TABLE performance_schema.events_statements_history;
--#
-- source: suite/clone/t/monitor_progress.test:49
TRUNCATE TABLE performance_schema.events_statements_history_long;
--#
-- source: suite/clone/t/monitor_progress.test:53
CALL sys.ps_setup_enable_thread(CONNECTION_ID());
--#
-- source: suite/clone/t/monitor_progress.test:57
SELECT EVENT_NAME, TIMER_START > 0, TIMER_END > 0, TIMER_WAIT > 0,
SQL_TEXT, CURRENT_SCHEMA
FROM performance_schema.events_statements_history_long
WHERE event_name LIKE "statement/clone/%"
ORDER BY EVENT_NAME;
--#
-- source: suite/clone/t/monitor_progress.test:63
SELECT EVENT_NAME, TIMER_START > 0,
TIMER_END > 0, WORK_COMPLETED = WORK_ESTIMATED
FROM performance_schema.events_stages_history_long
WHERE event_name LIKE "%stage/innodb/clone%"
ORDER BY EVENT_NAME;
--#
-- source: suite/clone/t/remote_basic_replace_across_lts_8_0_backport.test:16
SET DEBUG="+d,clone_across_lts_8_0_across_backport_patch_mismatch";
--#
-- source: suite/clone/t/remote_basic_replace_across_lts_8_0_backport.test:20
SET DEBUG="-d,clone_across_lts_8_0_across_backport_patch_mismatch";
--#
-- source: suite/clone/t/remote_basic_replace_across_lts_8_0_backport.test:21
SET DEBUG="+d,clone_across_lts_8_0_after_backport_patch_mismatch";
--#
-- source: suite/clone/t/remote_basic_replace_across_lts_8_0_backport.test:25
SET DEBUG="-d,clone_across_lts_8_0_after_backport_patch_mismatch";
--#
-- source: suite/clone/t/remote_basic_replace_across_lts_8_0_patch_mismatch.test:16
SET DEBUG="+d,clone_across_lts_8_0_before_backport_patch_mis_single";
--#
-- source: suite/clone/t/remote_basic_replace_across_lts_8_0_patch_mismatch.test:20
SET DEBUG="-d,clone_across_lts_8_0_before_backport_patch_mis_single";
--#
-- source: suite/clone/t/remote_basic_replace_across_lts_8_0_patch_mismatch.test:21
SET DEBUG="+d,clone_across_lts_8_0_patch_match";
--#
-- source: suite/clone/t/remote_basic_replace_across_lts_8_0_patch_mismatch.test:25
SET DEBUG="-d,clone_across_lts_8_0_patch_match";
--#
-- source: suite/clone/t/remote_basic_replace_across_lts_major_minor_mismatch.test:16
SET DEBUG="+d,clone_across_lts_major_mismatch";
--#
-- source: suite/clone/t/remote_basic_replace_across_lts_major_minor_mismatch.test:20
SET DEBUG="-d,clone_across_lts_major_mismatch";
--#
-- source: suite/clone/t/remote_basic_replace_across_lts_major_minor_mismatch.test:21
SET DEBUG="+d,clone_across_lts_minor_mismatch";
--#
-- source: suite/clone/t/remote_basic_replace_across_lts_major_minor_mismatch.test:25
SET DEBUG="-d,clone_across_lts_minor_mismatch";
--#
-- source: suite/clone/t/remote_basic_replace_across_lts_major_minor_mismatch.test:26
SET DEBUG="+d,clone_across_lts_version_match";
--#
-- source: suite/clone/t/remote_basic_replace_across_lts_major_minor_mismatch.test:30
SET DEBUG="-d,clone_across_lts_version_match";
--#
-- source: suite/clone/t/remote_basic_replace_across_lts_patch_mismatch.test:16
SET DEBUG="+d,clone_across_lts_8_0_before_backport_patch_mismatch";
--#
-- source: suite/clone/t/remote_basic_replace_across_lts_patch_mismatch.test:20
SET DEBUG="-d,clone_across_lts_8_0_before_backport_patch_mismatch";
--#
-- source: suite/clone/t/remote_basic_replace_across_lts_patch_mismatch.test:21
SET DEBUG="+d,clone_across_lts_non_8_0_patch_mismatch";
--#
-- source: suite/clone/t/remote_basic_replace_across_lts_patch_mismatch.test:25
SET DEBUG="-d,clone_across_lts_non_8_0_patch_mismatch";
--#
-- source: suite/clone/t/remote_basic_replace_one_lts_to_next.test:17
SET DEBUG="+d,clone_set_to_protocol_version_3";
--#
-- source: suite/clone/t/remote_basic_replace_one_lts_to_next.test:18
SET DEBUG="+d,clone_one_lts_to_next_lts";
--#
-- source: suite/clone/t/remote_basic_replace_one_lts_to_next.test:22
SET DEBUG="-d,clone_one_lts_to_next_lts";
--#
-- source: suite/clone/t/remote_basic_replace_one_lts_to_next.test:24
SET DEBUG="-d,clone_set_to_protocol_version_3";
--#
-- source: suite/clone/t/remote_dml_no_binlog.test:4
call mtr.add_suppression("You need to use --log-bin to make --binlog-format work");
--#
-- source: suite/clone/t/remote_dml_recovery.test:18
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.*clone_check_recovery_crashpoint.*");
--#
-- source: suite/clone/t/remote_dml_recovery.test:82
SHOW SCHEMAS;
--#
-- source: suite/clone/t/remote_error_invalid_data_file_index.test:25
SELECT STATE, ERROR_NO > 0 AS error_set,
       LOCATE('Invalid Data File Index', ERROR_MESSAGE) > 0
       AS has_invalid_index
FROM performance_schema.clone_status;
--#
-- source: suite/clone/t/remote_restart.test:27
SHOW VARIABLES LIKE '%CLONE_MAX_CONCURRENCY%';
--#
-- source: suite/clone/t/remote_restart.test:32
SHOW VARIABLES LIKE 'CLONE_DONOR_TIMEOUT_AFTER_NETWORK_FAILURE';
--#
-- source: suite/clone/t/telemetry_traces_server.test:22
call execute_dml(0, 0, 1, 2, 1, 0);
--#
-- source: suite/collations/t/binary.test:8
CREATE TABLE t(id INT PRIMARY KEY AUTO_INCREMENT,
               col_aici VARCHAR(10) COLLATE utf8mb4_0900_ai_ci,
               col_bin VARCHAR(10) COLLATE utf8mb4_bin,
               col_0900_bin VARCHAR(10) COLLATE utf8mb4_0900_bin);
--#
-- source: suite/collations/t/binary.test:12
INSERT INTO t(col_aici)
VALUES ('abc'), ('ABC'), ('Abc'), ('abc '), ('ABC  '), ('Abc   ');
--#
-- source: suite/collations/t/binary.test:14
UPDATE t SET col_bin = col_aici, col_0900_bin = col_aici;
--#
-- source: suite/collations/t/binary.test:18
SELECT CONCAT('''', t1.col_aici, ''' = ''', t2.col_aici, '''')
  FROM t t1, t t2
  WHERE t1.col_aici = t2.col_bin
  ORDER BY t1.id, t2.id;
--#
-- source: suite/collations/t/binary.test:25
SELECT CONCAT('''', t1.col_aici, ''' = ''', t2.col_aici, '''')
  FROM t t1, t t2
  WHERE t1.col_aici = t2.col_0900_bin
  ORDER BY t1.id, t2.id;
--#
-- source: suite/collations/t/binary.test:32
SELECT CONCAT('''', t1.col_aici, ''' = ''', t2.col_aici, '''')
  FROM t t1, t t2
  WHERE t1.col_bin = t2.col_0900_bin
  ORDER BY t1.id, t2.id;
--#
-- source: suite/collations/t/binary.test:37
SELECT CONCAT('''', t1.col_aici, ''' = ''', t2.col_aici, '''')
  FROM t t1, t t2
  WHERE t1.col_0900_bin = t2.col_bin
  ORDER BY t1.id, t2.id;
--#
-- source: suite/collations/t/binary.test:45
SELECT col_aici FROM t UNION SELECT col_bin FROM t;
--#
-- source: suite/collations/t/binary.test:50
SELECT col_aici FROM t UNION SELECT col_0900_bin FROM t;
--#
-- source: suite/collations/t/binary.test:54
SELECT col_bin FROM t UNION SELECT col_0900_bin FROM t;
--#
-- source: suite/collations/t/binary.test:56
SELECT col_0900_bin FROM t UNION SELECT col_bin FROM t;
--#
-- source: suite/collations/t/binary.test:58
SELECT col_bin FROM t UNION SELECT col_0900_bin FROM t
  UNION SELECT col_aici FROM t;
--#
-- source: suite/collations/t/binary.test:64
SELECT col_aici COLLATE utf8mb4_0900_ai_ci FROM t
UNION
SELECT col_bin FROM t
UNION
SELECT col_0900_bin FROM t;
--#
-- source: suite/collations/t/binary.test:70
SELECT col_aici COLLATE utf8mb4_bin FROM t
UNION
SELECT col_bin FROM t
UNION
SELECT col_0900_bin FROM t;
--#
-- source: suite/collations/t/binary.test:76
SELECT col_aici COLLATE utf8mb4_0900_bin FROM t
UNION
SELECT col_bin FROM t
UNION
SELECT col_0900_bin FROM t;
--#
-- source: suite/collations/t/binary.test:86
SELECT col_aici FROM t
UNION
SELECT col_bin FROM t
UNION
SELECT col_0900_bin COLLATE utf8mb4_0900_ai_ci FROM t;
--#
-- source: suite/collations/t/binary.test:92
SELECT col_aici FROM t
UNION
SELECT col_bin FROM t
UNION
SELECT col_0900_bin COLLATE utf8mb4_bin FROM t;
--#
-- source: suite/collations/t/binary.test:98
SELECT col_aici FROM t
UNION
SELECT col_bin FROM t
UNION
SELECT col_0900_bin COLLATE utf8mb4_0900_bin FROM t;
--#
-- source: suite/collations/t/binary.test:108
CREATE TABLE t(x VARCHAR(10) BINARY);
--#
-- source: suite/collations/t/binary.test:109
SELECT COLLATION(MAX(x)) FROM t;
--#
-- source: suite/collations/t/bosnian.test:5
insert into unicode values (0x100004,'LJ','Bosnian LJ','Lu');
--#
-- source: suite/collations/t/bosnian.test:6
insert into unicode values (0x100005,'Lj','Bosnian Lj','Lt');
--#
-- source: suite/collations/t/bosnian.test:7
insert into unicode values (0x100006,'lj','Bosnian lj','Ll');
--#
-- source: suite/collations/t/bosnian.test:8
insert into unicode values (0x100007,'NJ','Bosnian NJ','Lu');
--#
-- source: suite/collations/t/bosnian.test:9
insert into unicode values (0x100008,'Nj','Bosnian Nj','Lt');
--#
-- source: suite/collations/t/bosnian.test:10
insert into unicode values (0x100009,'nj','Bosnian nj','Ll');
--#
-- source: suite/collations/t/bosnian.test:13
drop table if exists unicode;
--#
-- source: suite/collations/t/croatian.test:5
insert into unicode values (0x100004,'LJ','Croatian LJ','Lu');
--#
-- source: suite/collations/t/croatian.test:6
insert into unicode values (0x100005,'Lj','Croatian Lj','Lt');
--#
-- source: suite/collations/t/croatian.test:7
insert into unicode values (0x100006,'lj','Croatian lj','Ll');
--#
-- source: suite/collations/t/croatian.test:8
insert into unicode values (0x100007,'NJ','Croatian NJ','Lu');
--#
-- source: suite/collations/t/croatian.test:9
insert into unicode values (0x100008,'Nj','Croatian Nj','Lt');
--#
-- source: suite/collations/t/croatian.test:10
insert into unicode values (0x100009,'nj','Croatian nj','Ll');
--#
-- source: suite/collations/t/czech.test:2
insert into unicode values (0x100001,'CH','Czech CH','Lu');
--#
-- source: suite/collations/t/czech.test:3
insert into unicode values (0x100002,'Ch','Czech Ch','Lt');
--#
-- source: suite/collations/t/czech.test:4
insert into unicode values (0x100003,'ch','Czech ch','Ll');
--#
-- source: suite/collations/t/danish.test:2
insert into unicode values (0x100001,'AA','Danish AA','Lu');
--#
-- source: suite/collations/t/danish.test:3
insert into unicode values (0x100002,'Aa','Danish Aa','Lt');
--#
-- source: suite/collations/t/danish.test:4
insert into unicode values (0x100003,'aa','Danish aa','Ll');
--#
-- source: suite/collations/t/galician.test:2
insert into unicode values (0x100001,'CH','Galician CH','Lu');
--#
-- source: suite/collations/t/galician.test:3
insert into unicode values (0x100002,'Ch','Galician Ch','Lt');
--#
-- source: suite/collations/t/galician.test:4
insert into unicode values (0x100003,'ch','Galician ch','Ll');
--#
-- source: suite/collations/t/galician.test:5
insert into unicode values (0x100004,'LL','Galician LL','Lu');
--#
-- source: suite/collations/t/galician.test:6
insert into unicode values (0x100005,'Ll','Galician Ll','Lt');
--#
-- source: suite/collations/t/galician.test:7
insert into unicode values (0x100006,'ll','Galician ll','Ll');
--#
-- source: suite/collations/t/german.test:2
insert into unicode values (0x100001,'ae','German ae','Ll');
--#
-- source: suite/collations/t/german.test:3
insert into unicode values (0x100002,'Ae','German Ae','Lt');
--#
-- source: suite/collations/t/german.test:4
insert into unicode values (0x100003,'AE','German AE','Lu');
--#
-- source: suite/collations/t/german.test:5
insert into unicode values (0x100004,'OE','German OE','Lu');
--#
-- source: suite/collations/t/german.test:6
insert into unicode values (0x100005,'Oe','German Oe','Lt');
--#
-- source: suite/collations/t/german.test:7
insert into unicode values (0x100006,'oe','German oe','Ll');
--#
-- source: suite/collations/t/german.test:8
insert into unicode values (0x100007,'UE','German UE','Lu');
--#
-- source: suite/collations/t/german.test:9
insert into unicode values (0x100008,'Ue','German Ue','Lt');
--#
-- source: suite/collations/t/german.test:10
insert into unicode values (0x100009,'ue','German ue','Ll');
--#
-- source: suite/collations/t/hungarian.test:2
insert into unicode values (0x100001,'cs','Hungarian cs','Ll');
--#
-- source: suite/collations/t/hungarian.test:3
insert into unicode values (0x100002,'Cs','Hungarian Cs','Lt');
--#
-- source: suite/collations/t/hungarian.test:4
insert into unicode values (0x100003,'CS','Hungarian CS','Lu');
--#
-- source: suite/collations/t/hungarian.test:5
insert into unicode values (0x100004,'DZ','Hungarian DZ','Lu');
--#
-- source: suite/collations/t/hungarian.test:6
insert into unicode values (0x100005,'Dz','Hungarian Dz','Lt');
--#
-- source: suite/collations/t/hungarian.test:7
insert into unicode values (0x100006,'dz','Hungarian dz','Ll');
--#
-- source: suite/collations/t/hungarian.test:8
insert into unicode values (0x100007,'DZS','Hungarian DZS','Lu');
--#
-- source: suite/collations/t/hungarian.test:9
insert into unicode values (0x100008,'Dzs','Hungarian Dzs','Lt');
--#
-- source: suite/collations/t/hungarian.test:10
insert into unicode values (0x100009,'dzs','Hungarian dzs','Ll');
--#
-- source: suite/collations/t/hungarian.test:11
insert into unicode values (0x10000A,'GY','Hungarian GY','Lu');
--#
-- source: suite/collations/t/hungarian.test:12
insert into unicode values (0x10000B,'Gy','Hungarian Gy','Lt');
--#
-- source: suite/collations/t/hungarian.test:13
insert into unicode values (0x10000C,'gy','Hungarian gy','Ll');
--#
-- source: suite/collations/t/hungarian.test:14
insert into unicode values (0x10000D,'NY','Hungarian NY','Lu');
--#
-- source: suite/collations/t/hungarian.test:15
insert into unicode values (0x10000E,'Ny','Hungarian Ny','Lt');
--#
-- source: suite/collations/t/hungarian.test:16
insert into unicode values (0x10000F,'ny','Hungarian ny','Ll');
--#
-- source: suite/collations/t/hungarian.test:17
insert into unicode values (0x100010,'LY','Hungarian LY','Lu');
--#
-- source: suite/collations/t/hungarian.test:18
insert into unicode values (0x100011,'Ly','Hungarian Ly','Lt');
--#
-- source: suite/collations/t/hungarian.test:19
insert into unicode values (0x100012,'ly','Hungarian ly','Ll');
--#
-- source: suite/collations/t/hungarian.test:20
insert into unicode values (0x100013,'SZ','Hungarian SZ','Lu');
--#
-- source: suite/collations/t/hungarian.test:21
insert into unicode values (0x100014,'Sz','Hungarian Sz','Lt');
--#
-- source: suite/collations/t/hungarian.test:22
insert into unicode values (0x100015,'sz','Hungarian sz','Ll');
--#
-- source: suite/collations/t/hungarian.test:23
insert into unicode values (0x100016,'TY','Hungarian TY','Lu');
--#
-- source: suite/collations/t/hungarian.test:24
insert into unicode values (0x100017,'Ty','Hungarian Ty','Lt');
--#
-- source: suite/collations/t/hungarian.test:25
insert into unicode values (0x100018,'ty','Hungarian ty','Ll');
--#
-- source: suite/collations/t/hungarian.test:26
insert into unicode values (0x100019,'ZS','Hungarian ZS','Lu');
--#
-- source: suite/collations/t/hungarian.test:27
insert into unicode values (0x10001A,'Zs','Hungarian Zs','Lt');
--#
-- source: suite/collations/t/hungarian.test:28
insert into unicode values (0x10001B,'zs','Hungarian zs','Ll');
--#
-- source: suite/collations/t/hungarian.test:29
insert into unicode values (0x10001C,'CCS','Hungarian CCS','Lu');
--#
-- source: suite/collations/t/hungarian.test:30
insert into unicode values (0x10001D,'Ccs','Hungarian Ccs','Lt');
--#
-- source: suite/collations/t/hungarian.test:31
insert into unicode values (0x10001E,'ccs','Hungarian ccs','Ll');
--#
-- source: suite/collations/t/hungarian.test:32
insert into unicode values (0x10001F,'DDZ','Hungarian DDZ','Lu');
--#
-- source: suite/collations/t/hungarian.test:33
insert into unicode values (0x100020,'Ddz','Hungarian Ddz','Lt');
--#
-- source: suite/collations/t/hungarian.test:34
insert into unicode values (0x100021,'ddz','Hungarian ddz','Ll');
--#
-- source: suite/collations/t/hungarian.test:35
insert into unicode values (0x100022,'DDZS','Hungarian DDZS','Lu');
--#
-- source: suite/collations/t/hungarian.test:36
insert into unicode values (0x100023,'Ddzs','Hungarian Ddzs','Lt');
--#
-- source: suite/collations/t/hungarian.test:37
insert into unicode values (0x100024,'ddzs','Hungarian ddzs','Ll');
--#
-- source: suite/collations/t/hungarian.test:38
insert into unicode values (0x100025,'DDZS','Hungarian DDZS','Lu');
--#
-- source: suite/collations/t/hungarian.test:39
insert into unicode values (0x100026,'Ddzs','Hungarian Ddzs','Lt');
--#
-- source: suite/collations/t/hungarian.test:40
insert into unicode values (0x100027,'ddzs','Hungarian ddzs','Ll');
--#
-- source: suite/collations/t/hungarian.test:41
insert into unicode values (0x100028,'GGY','Hungarian GGY','Lu');
--#
-- source: suite/collations/t/hungarian.test:42
insert into unicode values (0x100029,'Ggy','Hungarian Ggy','Lt');
--#
-- source: suite/collations/t/hungarian.test:43
insert into unicode values (0x10002A,'ggy','Hungarian ggy','Ll');
--#
-- source: suite/collations/t/hungarian.test:44
insert into unicode values (0x10002B,'LLY','Hungarian LLY','Lu');
--#
-- source: suite/collations/t/hungarian.test:45
insert into unicode values (0x10002C,'Lly','Hungarian Lly','Lt');
--#
-- source: suite/collations/t/hungarian.test:46
insert into unicode values (0x10002D,'lly','Hungarian lly','Ll');
--#
-- source: suite/collations/t/hungarian.test:47
insert into unicode values (0x10002E,'NNY','Hungarian NNY','Lu');
--#
-- source: suite/collations/t/hungarian.test:48
insert into unicode values (0x10002F,'Nny','Hungarian Nny','Lt');
--#
-- source: suite/collations/t/hungarian.test:49
insert into unicode values (0x100030,'nny','Hungarian nny','Ll');
--#
-- source: suite/collations/t/hungarian.test:50
insert into unicode values (0x100031,'SSZ','Hungarian SSZ','Lu');
--#
-- source: suite/collations/t/hungarian.test:51
insert into unicode values (0x100032,'Ssz','Hungarian Ssz','Lt');
--#
-- source: suite/collations/t/hungarian.test:52
insert into unicode values (0x100033,'ssz','Hungarian ssz','Ll');
--#
-- source: suite/collations/t/hungarian.test:53
insert into unicode values (0x100034,'TTY','Hungarian TTY','Lu');
--#
-- source: suite/collations/t/hungarian.test:54
insert into unicode values (0x100035,'Tty','Hungarian Tty','Lt');
--#
-- source: suite/collations/t/hungarian.test:55
insert into unicode values (0x100036,'tty','Hungarian tty','Ll');
--#
-- source: suite/collations/t/hungarian.test:56
insert into unicode values (0x100037,'ZZS','Hungarian ZZS','Lu');
--#
-- source: suite/collations/t/hungarian.test:57
insert into unicode values (0x100038,'Zzs','Hungarian Zzs','Lt');
--#
-- source: suite/collations/t/hungarian.test:58
insert into unicode values (0x100039,'zzs','Hungarian zzs','Ll');
--#
-- source: suite/collations/t/norwegian_bokmal.test:2
insert into unicode values (0x100001,'AA','Norwegian AA','Lu');
--#
-- source: suite/collations/t/norwegian_bokmal.test:3
insert into unicode values (0x100002,'Aa','Norwegian Aa','Lt');
--#
-- source: suite/collations/t/norwegian_bokmal.test:4
insert into unicode values (0x100003,'aa','Norwegian aa','Ll');
--#
-- source: suite/collations/t/serbian_latn.test:5
insert into unicode values (0x100004,'LJ','Serbian with Latin LJ','Lu');
--#
-- source: suite/collations/t/serbian_latn.test:6
insert into unicode values (0x100005,'Lj','Serbian with Latin Lj','Lt');
--#
-- source: suite/collations/t/serbian_latn.test:7
insert into unicode values (0x100006,'lj','Serbian with Latin lj','Ll');
--#
-- source: suite/collations/t/serbian_latn.test:8
insert into unicode values (0x100007,'NJ','Serbian with Latin NJ','Lu');
--#
-- source: suite/collations/t/serbian_latn.test:9
insert into unicode values (0x100008,'Nj','Serbian with Latin Nj','Lt');
--#
-- source: suite/collations/t/serbian_latn.test:10
insert into unicode values (0x100009,'nj','Serbian with Latin nj','Ll');
--#
-- source: suite/collations/t/slovak.test:2
insert into unicode values (0x100001,'CH','Slovakian CH','Lu');
--#
-- source: suite/collations/t/slovak.test:3
insert into unicode values (0x100002,'Ch','Slovakian Ch','Lt');
--#
-- source: suite/collations/t/slovak.test:4
insert into unicode values (0x100003,'ch','Slovakian ch','Ll');
--#
-- source: suite/collations/t/spanish.test:2
insert into unicode values (0x100001,'CH','Spanish CH','Lu');
--#
-- source: suite/collations/t/spanish.test:3
insert into unicode values (0x100002,'Ch','Spanish Ch','Lt');
--#
-- source: suite/collations/t/spanish.test:4
insert into unicode values (0x100003,'ch','Spanish ch','Ll');
--#
-- source: suite/collations/t/spanish.test:5
insert into unicode values (0x100004,'LL','Spanish LL','Lu');
--#
-- source: suite/collations/t/spanish.test:6
insert into unicode values (0x100005,'Ll','Spanish Ll','Lt');
--#
-- source: suite/collations/t/spanish.test:7
insert into unicode values (0x100006,'ll','Spanish ll','Ll');
--#
-- source: suite/collations/t/vietnamese.test:2
insert into unicode values (0x100001,'GH','Vietnamese GH','Lu');
--#
-- source: suite/collations/t/vietnamese.test:3
insert into unicode values (0x100002,'Gh','Vietnamese Gh','Lt');
--#
-- source: suite/collations/t/vietnamese.test:4
insert into unicode values (0x100003,'gh','Vietnamese gh','Ll');
--#
-- source: suite/collations/t/vietnamese.test:5
insert into unicode values (0x100004,'GI','Vietnamese GI','Lu');
--#
-- source: suite/collations/t/vietnamese.test:6
insert into unicode values (0x100005,'Gi','Vietnamese Gi','Lt');
--#
-- source: suite/collations/t/vietnamese.test:7
insert into unicode values (0x100006,'gi','Vietnamese gi','Ll');
--#
-- source: suite/collations/t/vietnamese.test:8
insert into unicode values (0x100007,'KH','Vietnamese KH','Lu');
--#
-- source: suite/collations/t/vietnamese.test:9
insert into unicode values (0x100008,'Kh','Vietnamese Kh','Lt');
--#
-- source: suite/collations/t/vietnamese.test:10
insert into unicode values (0x100009,'kh','Vietnamese kh','Ll');
--#
-- source: suite/collations/t/vietnamese.test:11
insert into unicode values (0x10000A,'NH','Vietnamese NH','Lu');
--#
-- source: suite/collations/t/vietnamese.test:12
insert into unicode values (0x10000B,'Nh','Vietnamese Nh','Lt');
--#
-- source: suite/collations/t/vietnamese.test:13
insert into unicode values (0x10000C,'nh','Vietnamese nh','Ll');
--#
-- source: suite/collations/t/vietnamese.test:14
insert into unicode values (0x10000D,'NG','Vietnamese NG','Lu');
--#
-- source: suite/collations/t/vietnamese.test:15
insert into unicode values (0x10000E,'Ng','Vietnamese Ng','Lt');
--#
-- source: suite/collations/t/vietnamese.test:16
insert into unicode values (0x10000F,'ng','Vietnamese ng','Ll');
--#
-- source: suite/collations/t/vietnamese.test:17
insert into unicode values (0x100010,'NGH','Vietnamese NGH','Lu');
--#
-- source: suite/collations/t/vietnamese.test:18
insert into unicode values (0x100011,'Ngh','Vietnamese Ngh','Lt');
--#
-- source: suite/collations/t/vietnamese.test:19
insert into unicode values (0x100012,'ngh','Vietnamese ngh','Ll');
--#
-- source: suite/collations/t/vietnamese.test:20
insert into unicode values (0x100013,'PH','Vietnamese PH','Lu');
--#
-- source: suite/collations/t/vietnamese.test:21
insert into unicode values (0x100014,'Ph','Vietnamese Ph','Lt');
--#
-- source: suite/collations/t/vietnamese.test:22
insert into unicode values (0x100015,'ph','Vietnamese ph','Ll');
--#
-- source: suite/collations/t/vietnamese.test:23
insert into unicode values (0x100016,'QU','Vietnamese QU','Lu');
--#
-- source: suite/collations/t/vietnamese.test:24
insert into unicode values (0x100017,'Qu','Vietnamese Qu','Lt');
--#
-- source: suite/collations/t/vietnamese.test:25
insert into unicode values (0x100018,'qu','Vietnamese qu','Ll');
--#
-- source: suite/collations/t/vietnamese.test:26
insert into unicode values (0x100019,'TH','Vietnamese TH','Lu');
--#
-- source: suite/collations/t/vietnamese.test:27
insert into unicode values (0x10001A,'Th','Vietnamese Th','Lt');
--#
-- source: suite/collations/t/vietnamese.test:28
insert into unicode values (0x10001B,'th','Vietnamese th','Ll');
--#
-- source: suite/collations/t/vietnamese.test:29
insert into unicode values (0x10001C,'TR','Vietnamese TR','Lu');
--#
-- source: suite/collations/t/vietnamese.test:30
insert into unicode values (0x10001D,'Tr','Vietnamese Tr','Lt');
--#
-- source: suite/collations/t/vietnamese.test:31
insert into unicode values (0x10001E,'tr','Vietnamese tr','Ll');
--#
-- source: suite/component_connection_control/t/connection_control_long_hostname.test:18
CREATE USER u1@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890 IDENTIFIED BY 'abcd';
--#
-- source: suite/component_connection_control/t/connection_control_long_hostname.test:19
CREATE USER u2@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890 IDENTIFIED BY 'abcd';
--#
-- source: suite/component_connection_control/t/connection_control_long_hostname.test:20
CREATE USER u3@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890 IDENTIFIED BY 'abcd';
--#
-- source: suite/component_connection_control/t/connection_control_long_hostname.test:39
SELECT * FROM performance_schema.connection_control_failed_login_attempts
  WHERE USERHOST LIKE '\'u1\'@\'host_%';
--#
-- source: suite/component_connection_control/t/connection_control_long_hostname.test:44
DROP USER u2@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: suite/component_connection_control/t/connection_control_long_hostname.test:45
DROP USER u3@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: suite/component_connection_control/t/connection_delay_anonymous_user.test:22
SET @saved_connections_threshold = @@global.component_connection_control.failed_connections_threshold;
--#
-- source: suite/component_connection_control/t/connection_delay_anonymous_user.test:23
SET @saved_max_delay = @@global.component_connection_control.max_connection_delay;
--#
-- source: suite/component_connection_control/t/connection_delay_invalid_users.test:112
SELECT * FROM performance_schema.connection_control_failed_login_attempts;
--#
-- source: suite/component_connection_control/t/connection_delay_min_max.test:18
CREATE USER u1 IDENTIFIED BY 'abcd';
--#
-- source: suite/component_connection_control/t/connection_delay_min_max.test:23
SET @saved_min_delay = @@global.component_connection_control.min_connection_delay;
--#
-- source: suite/component_connection_control/t/connection_delay_perf_schema_view.test:21
SELECT * FROM performance_schema.setup_instruments
  WHERE NAME LIKE "%/conn_delay/%" OR NAME LIKE "%/connection_control/%"
  ORDER BY NAME;
--#
-- source: suite/component_connection_control/t/connection_delay_perf_schema_view.test:28
CREATE USER u3@localhost IDENTIFIED BY 'abcd';
--#
-- source: suite/component_connection_control/t/connection_delay_perf_schema_view.test:114
SELECT * FROM performance_schema.connection_control_failed_login_attempts
  WHERE USERHOST = '\'u1\'@\'localhost\'';
--#
-- source: suite/component_connection_control/t/connection_delay_perf_schema_view.test:118
SELECT * FROM performance_schema.connection_control_failed_login_attempts
  WHERE USERHOST LIKE '%u2%';
--#
-- source: suite/component_connection_control/t/connection_delay_perf_schema_view.test:122
SELECT * FROM performance_schema.connection_control_failed_login_attempts
  WHERE FAILED_ATTEMPTS > 4;
--#
-- source: suite/component_connection_control/t/connection_delay_perf_schema_view.test:126
SELECT * FROM performance_schema.connection_control_failed_login_attempts
  WHERE FAILED_ATTEMPTS > 5;
--#
-- source: suite/component_connection_control/t/connection_delay_perf_schema_view.test:130
SELECT * FROM performance_schema.connection_control_failed_login_attempts
  WHERE FAILED_ATTEMPTS < 5;
--#
-- source: suite/component_connection_control/t/connection_delay_perf_schema_view.test:139
CREATE USER viewer@localhost IDENTIFIED BY 'abcd';
--#
-- source: suite/component_connection_control/t/connection_delay_perf_schema_view.test:140
GRANT SELECT ON performance_schema.connection_control_failed_login_attempts TO viewer@localhost;
--#
-- source: suite/component_connection_control/t/connection_delay_perf_schema_view.test:148
DROP USER viewer@localhost;
--#
-- source: suite/component_connection_control/t/connection_delay_perf_schema_view.test:200
DROP USER u3@localhost;
--#
-- source: suite/component_connection_control/t/connection_delay_proxy_users.test:22
CALL mtr.add_suppression("Plugin test_plugin_server reported: 'Wrong password supplied for proxied'");
--#
-- source: suite/component_connection_control/t/connection_delay_proxy_users.test:27
SET @saved_min_delay= @@global.component_connection_control.min_connection_delay;
--#
-- source: suite/component_connection_control/t/connection_delay_valid_users.test:19
CREATE USER u2 IDENTIFIED BY 'abcd';
--#
-- source: suite/component_connection_control/t/connection_delay_valid_users.test:20
CREATE USER u3 IDENTIFIED BY 'abcd';
--#
-- source: suite/component_connection_control/t/connection_exempt_invalid_users.test:25
SET @saved_exempt= @@global.component_connection_control.exempt_unknown_users;
--#
-- source: suite/component_connection_control/t/connection_exempt_users.test:30
SHOW STATUS LIKE 'Component_connection_control_exempted_unknown_users';
--#
-- source: suite/component_connection_control/t/connection_exempt_users.test:46
SHOW STATUS LIKE 'Component_connection_control_delay_generated';
--#
-- source: suite/component_connection_control/t/status_variables.test:24
SET @saved_max_delay= @@global.component_connection_control.max_connection_delay;
--#
-- source: suite/component_connection_control/t/system_variables.test:11
CREATE USER no_privs@localhost IDENTIFIED BY 'abcd';
--#
-- source: suite/component_connection_control/t/system_variables.test:19
SET @saved_value = @@global.component_connection_control.failed_connections_threshold;
--#
-- source: suite/component_connection_control/t/system_variables.test:20
SELECT @saved_value;
--#
-- source: suite/component_connection_control/t/system_variables.test:27
SELECT @@global.component_connection_control.failed_connections_threshold;
--#
-- source: suite/component_connection_control/t/system_variables.test:94
SET @saved_value= @@global.component_connection_control.min_connection_delay;
--#
-- source: suite/component_connection_control/t/system_variables.test:101
SELECT @@global.component_connection_control.min_connection_delay;
--#
-- source: suite/component_connection_control/t/system_variables.test:136
SET@@global.component_connection_control.min_connection_delay = 20;
--#
-- source: suite/component_connection_control/t/system_variables.test:184
SET @saved_value= @@global.component_connection_control.max_connection_delay;
--#
-- source: suite/component_connection_control/t/system_variables.test:191
SELECT @@global.component_connection_control.max_connection_delay;
--#
-- source: suite/component_connection_control/t/system_variables.test:273
SELECT @@global.component_connection_control.exempt_unknown_users;
--#
-- source: suite/component_connection_control/t/system_variables.test:381
DROP USER no_privs@localhost;
--#
-- source: suite/component_keyring_file/t/config-errors.test:12
CALL mtr.add_suppression("has not valid format");
--#
-- source: suite/component_keyring_file/t/config-errors.test:25
CALL mtr.add_suppression("cannot read config file");
--#
-- source: suite/component_telemetry/t/client_plugin.test:15
call mtr.add_suppression("\\[OTEL\\]");
--#
-- source: suite/component_telemetry/t/dummy_all_provider.test:7
call mtr.add_suppression("telemetry: Failed to acquire service <telemetry_resource_provider.component_test_telemetry_resource_provider>, will wait");
--#
-- source: suite/component_telemetry/t/dummy_all_provider.test:8
call mtr.add_suppression("telemetry: Failed to acquire service <telemetry_secret_provider.component_test_telemetry_secret_provider>, will wait");
--#
-- source: suite/component_telemetry/t/dummy_all_provider.test:26
SHOW STATUS LIKE "telemetry.run_level";
--#
-- source: suite/component_telemetry/t/dummy_all_provider.test:28
SELECT "Resource / secret provider loaded" as message;
--#
-- source: suite/component_telemetry/t/dummy_all_provider.test:44
SELECT "Resource provider missing" as message;
--#
-- source: suite/component_telemetry/t/dummy_all_provider.test:51
SELECT "Resource provider loading" as message;
--#
-- source: suite/component_telemetry/t/dummy_all_provider.test:61
SELECT "Resource provider loaded" as message;
--#
-- source: suite/component_telemetry/t/dummy_all_provider.test:63
SELECT "Secret provider missing" as message;
--#
-- source: suite/component_telemetry/t/dummy_all_provider.test:70
SELECT "Secret provider loading" as message;
--#
-- source: suite/component_telemetry/t/dummy_all_provider.test:80
SELECT "Secret provider loaded" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:7
call mtr.add_suppression("telemetry: Failed to start.");
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:8
call mtr.add_suppression("telemetry: Failed to decode secrets.");
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:9
call mtr.add_suppression("telemetry: Can not open secret <secret-unknown>");
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:10
call mtr.add_suppression("telemetry: Found invalid key/value pair in http headers");
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:12
call mtr.add_suppression("telemetry: Failed to configure");
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:35
SELECT "Secret provider loaded for traces" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:46
SELECT "Secret provider loaded for metrics" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:57
SELECT "Secret provider loaded for logs" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:70
SELECT "Secret provider loaded for all" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:79
SELECT "Secret provider loading for broken secret" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:89
SELECT "Secret provider loaded for broken secret" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:113
SELECT "Secret provider loading for traces" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:177
SELECT "Secret provider loading for metrics" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:209
SELECT "Secret provider loading for logs" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:243
SELECT "Secret provider loading for all" as message;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:19
SELECT NAME, ENABLED FROM performance_schema.setup_meters
  ORDER BY NAME;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:25
SELECT "Discovery found meters" as status;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:30
UPDATE performance_schema.setup_meters
  SET ENABLED = 'NO';
--#
-- source: suite/component_telemetry/t/dynamic_config.test:36
SELECT "Discovery found disabled meters" as status;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:41
UPDATE performance_schema.setup_meters
  SET ENABLED = 'YES';
--#
-- source: suite/component_telemetry/t/dynamic_config.test:47
SELECT "Discovery found enabled meters" as status;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:56
SELECT "No discovery" as status;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:72
SELECT "Detected meters are disabled" as status;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:77
SELECT "Detected meters are enabled" as status;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:79
UPDATE performance_schema.setup_meters
  SET FREQUENCY = FREQUENCY + 1000;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:82
SELECT "Detected meters frequency changed" as status;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:84
UPDATE performance_schema.setup_meters
  SET FREQUENCY = FREQUENCY - 1000;
--#
-- source: suite/component_telemetry/t/live_sessions.test:7
call mtr.add_suppression("telemetry: Stop failed");
--#
-- source: suite/component_telemetry/t/restart.test:21
SELECT VARIABLE_NAME, VARIABLE_VALUE
  FROM performance_schema.global_variables
  WHERE VARIABLE_NAME LIKE 'telemetry%'
  ORDER BY VARIABLE_NAME;
--#
-- source: suite/component_telemetry/t/restart.test:30
SELECT "In connection con1";
--#
-- source: suite/component_telemetry/t/restart.test:36
SELECT "In connection con2";
--#
-- source: suite/component_telemetry/t/restart.test:39
SELECT NAME, TYPE, PROCESSLIST_USER
  FROM performance_schema.threads where TELEMETRY_ACTIVE='YES'
  ORDER BY NAME, TYPE, PROCESSLIST_USER;
--#
-- source: suite/component_telemetry/t/restart.test:50
SELECT component_urn FROM mysql.component
  WHERE component_urn = "file://component_telemetry";
--#
-- source: suite/component_telemetry/t/status_variables.test:18
SELECT VARIABLE_NAME, VARIABLE_VALUE
  FROM performance_schema.global_status
  WHERE VARIABLE_NAME LIKE 'telemetry%'
  ORDER BY VARIABLE_NAME;
--#
-- source: suite/component_telemetry/t/sysvar_log_enabled.test:15
SELECT @@global.telemetry.log_enabled;
--#
-- source: suite/component_telemetry/t/sysvar_log_enabled.test:18
SELECT @@session.telemetry.log_enabled;
--#
-- source: suite/component_telemetry/t/sysvar_log_enabled.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.log_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_log_enabled.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.log_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_log_enabled.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.log_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_log_enabled.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.log_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_log_enabled.test:37
SET SESSION telemetry.log_enabled=OFF;
--#
-- source: suite/component_telemetry/t/sysvar_metrics_enabled.test:15
SELECT @@global.telemetry.metrics_enabled;
--#
-- source: suite/component_telemetry/t/sysvar_metrics_enabled.test:18
SELECT @@session.telemetry.metrics_enabled;
--#
-- source: suite/component_telemetry/t/sysvar_metrics_enabled.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.metrics_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_enabled.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.metrics_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_enabled.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.metrics_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_enabled.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.metrics_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_enabled.test:38
SET SESSION telemetry.metrics_enabled=OFF;
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_1.test:15
SELECT @@global.telemetry.metrics_reader_frequency_1;
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_1.test:18
SELECT @@session.telemetry.metrics_reader_frequency_1;
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_1.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.metrics_reader_frequency_1';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_1.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.metrics_reader_frequency_1';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_1.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.metrics_reader_frequency_1';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_1.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.metrics_reader_frequency_1';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_1.test:39
SET SESSION telemetry.metrics_reader_frequency_1
  ='123';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_2.test:15
SELECT @@global.telemetry.metrics_reader_frequency_2;
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_2.test:18
SELECT @@session.telemetry.metrics_reader_frequency_2;
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_2.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.metrics_reader_frequency_2';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_2.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.metrics_reader_frequency_2';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_2.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.metrics_reader_frequency_2';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_2.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.metrics_reader_frequency_2';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_2.test:39
SET SESSION telemetry.metrics_reader_frequency_2
  ='123';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_3.test:15
SELECT @@global.telemetry.metrics_reader_frequency_3;
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_3.test:18
SELECT @@session.telemetry.metrics_reader_frequency_3;
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_3.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.metrics_reader_frequency_3';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_3.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.metrics_reader_frequency_3';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_3.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.metrics_reader_frequency_3';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_3.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.metrics_reader_frequency_3';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_3.test:39
SET SESSION telemetry.metrics_reader_frequency_3
  ='123';
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_export_batch_size.test:15
SELECT @@global.telemetry.otel_blrp_max_export_batch_size;
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_export_batch_size.test:18
SELECT @@session.telemetry.otel_blrp_max_export_batch_size;
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_export_batch_size.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_blrp_max_export_batch_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_export_batch_size.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_blrp_max_export_batch_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_export_batch_size.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_blrp_max_export_batch_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_export_batch_size.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_blrp_max_export_batch_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_export_batch_size.test:38
SET SESSION telemetry.otel_blrp_max_export_batch_size=1024;
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_queue_size.test:15
SELECT @@global.telemetry.otel_blrp_max_queue_size;
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_queue_size.test:18
SELECT @@session.telemetry.otel_blrp_max_queue_size;
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_queue_size.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_blrp_max_queue_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_queue_size.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_blrp_max_queue_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_queue_size.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_blrp_max_queue_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_queue_size.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_blrp_max_queue_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_queue_size.test:38
SET SESSION telemetry.otel_blrp_max_queue_size=1024;
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_schedule_delay.test:15
SELECT @@global.telemetry.otel_blrp_schedule_delay;
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_schedule_delay.test:18
SELECT @@session.telemetry.otel_blrp_schedule_delay;
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_schedule_delay.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_blrp_schedule_delay';
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_schedule_delay.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_blrp_schedule_delay';
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_schedule_delay.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_blrp_schedule_delay';
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_schedule_delay.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_blrp_schedule_delay';
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_schedule_delay.test:38
SET SESSION telemetry.otel_blrp_schedule_delay=4000;
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_export_batch_size.test:15
SELECT @@global.telemetry.otel_bsp_max_export_batch_size;
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_export_batch_size.test:18
SELECT @@session.telemetry.otel_bsp_max_export_batch_size;
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_export_batch_size.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_bsp_max_export_batch_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_export_batch_size.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_bsp_max_export_batch_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_export_batch_size.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_bsp_max_export_batch_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_export_batch_size.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_bsp_max_export_batch_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_export_batch_size.test:38
SET SESSION telemetry.otel_bsp_max_export_batch_size=1024;
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_queue_size.test:15
SELECT @@global.telemetry.otel_bsp_max_queue_size;
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_queue_size.test:18
SELECT @@session.telemetry.otel_bsp_max_queue_size;
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_queue_size.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_bsp_max_queue_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_queue_size.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_bsp_max_queue_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_queue_size.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_bsp_max_queue_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_queue_size.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_bsp_max_queue_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_queue_size.test:38
SET SESSION telemetry.otel_bsp_max_queue_size=1024;
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_schedule_delay.test:15
SELECT @@global.telemetry.otel_bsp_schedule_delay;
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_schedule_delay.test:18
SELECT @@session.telemetry.otel_bsp_schedule_delay;
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_schedule_delay.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_bsp_schedule_delay';
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_schedule_delay.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_bsp_schedule_delay';
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_schedule_delay.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_bsp_schedule_delay';
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_schedule_delay.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_bsp_schedule_delay';
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_schedule_delay.test:38
SET SESSION telemetry.otel_bsp_schedule_delay=4000;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_certificates.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_certificates.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_certificates.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_certificates.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_certificates.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_certificates.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_certificates.test:39
SET SESSION telemetry.otel_exporter_otlp_logs_certificates
  ='/path/to/ca.pem';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher.test:7
call mtr.add_suppression("Failed to start.");
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher.test:8
call mtr.add_suppression("Illegal TLS 1.2 cipher found");
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher.test:9
call mtr.add_suppression("Failed to check system variable");
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher.test:18
SELECT @@global.telemetry.otel_exporter_otlp_logs_cipher;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher.test:21
SELECT @@session.telemetry.otel_exporter_otlp_logs_cipher;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher.test:23
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_cipher';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher.test:25
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_cipher';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher.test:27
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_cipher';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher.test:30
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_cipher';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher.test:42
SET SESSION telemetry.otel_exporter_otlp_logs_cipher
  ='SOME-CIPHER';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher_suite.test:8
call mtr.add_suppression("Illegal TLS 1.3 cipher found");
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher_suite.test:18
SELECT @@global.telemetry.otel_exporter_otlp_logs_cipher_suite;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher_suite.test:21
SELECT @@session.telemetry.otel_exporter_otlp_logs_cipher_suite;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher_suite.test:23
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_cipher_suite';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher_suite.test:25
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_cipher_suite';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher_suite.test:27
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_cipher_suite';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher_suite.test:30
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_cipher_suite';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher_suite.test:42
SET SESSION telemetry.otel_exporter_otlp_logs_cipher_suite
  ='SOME-CIPHER-SUITE';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_certificates.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_client_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_certificates.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_client_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_certificates.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_client_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_certificates.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_client_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_certificates.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_client_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_certificates.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_client_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_certificates.test:38
SET SESSION telemetry.otel_exporter_otlp_logs_client_certificates='/path/to/client_cert.pem';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_key.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_client_key;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_key.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_client_key;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_key.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_client_key';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_key.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_client_key';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_key.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_client_key';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_key.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_client_key';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_key.test:39
SET SESSION telemetry.otel_exporter_otlp_logs_client_key
  ='/path/to/client_key.pem';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_compression.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_compression;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_compression.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_compression;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_compression.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_compression';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_compression.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_compression';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_compression.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_compression';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_compression.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_compression';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_compression.test:38
SET SESSION telemetry.otel_exporter_otlp_logs_compression='gzip';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_endpoint.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_endpoint;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_endpoint.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_endpoint;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_endpoint.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_endpoint';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_endpoint.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_endpoint';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_endpoint.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_endpoint';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_endpoint.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_endpoint';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_endpoint.test:39
SET SESSION telemetry.otel_exporter_otlp_logs_endpoint
  ='https://somewhere.example.com:4318/v1/traces';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_headers.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_headers.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_headers.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_headers.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_headers.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_headers.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_headers.test:39
SET SESSION telemetry.otel_exporter_otlp_logs_headers
  ='TENANT_ID=1000, AUTH_TOKEN=2000';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_headers.test:72
call mtr.add_suppression("Found invalid key/value pair in http headers");
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_max_tls.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_max_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_max_tls.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_max_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_max_tls.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_max_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_max_tls.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_max_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_max_tls.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_max_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_max_tls.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_max_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_max_tls.test:39
SET SESSION telemetry.otel_exporter_otlp_logs_max_tls
  ='1.1';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_min_tls.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_min_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_min_tls.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_min_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_min_tls.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_min_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_min_tls.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_min_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_min_tls.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_min_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_min_tls.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_min_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_min_tls.test:39
SET SESSION telemetry.otel_exporter_otlp_logs_min_tls
  ='1.1';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_network_namespace.test:16
SELECT @@global.telemetry.otel_exporter_otlp_logs_network_namespace;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_network_namespace.test:19
SELECT @@session.telemetry.otel_exporter_otlp_logs_network_namespace;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_network_namespace.test:21
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_network_namespace';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_network_namespace.test:23
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_network_namespace';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_network_namespace.test:25
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_network_namespace';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_network_namespace.test:28
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_network_namespace';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_network_namespace.test:40
SET SESSION telemetry.otel_exporter_otlp_logs_network_namespace
  ='red';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_protocol.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_protocol;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_protocol.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_protocol;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_protocol.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_protocol';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_protocol.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_protocol';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_protocol.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_protocol';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_protocol.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_protocol';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_protocol.test:39
SET SESSION telemetry.otel_exporter_otlp_logs_protocol
  ='http/json';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_secret_headers.test:7
call mtr.add_suppression("telemetry: Ignoring secrets, no secret_provider defined.");
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_secret_headers.test:16
SELECT @@global.telemetry.otel_exporter_otlp_logs_secret_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_secret_headers.test:19
SELECT @@session.telemetry.otel_exporter_otlp_logs_secret_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_secret_headers.test:21
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_secret_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_secret_headers.test:23
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_secret_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_secret_headers.test:25
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_secret_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_secret_headers.test:28
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_secret_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_secret_headers.test:40
SET SESSION telemetry.otel_exporter_otlp_logs_secret_headers
  = 'SECRET_NAME_5678';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_timeout.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_timeout;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_timeout.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_timeout;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_timeout.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_timeout';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_timeout.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_logs_timeout';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_timeout.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_timeout';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_timeout.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_timeout';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_timeout.test:38
SET SESSION telemetry.otel_exporter_otlp_logs_timeout=15000;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_certificates.test:15
SELECT @@global.telemetry.otel_exporter_otlp_metrics_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_certificates.test:18
SELECT @@session.telemetry.otel_exporter_otlp_metrics_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_certificates.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_certificates.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_certificates.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_certificates.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_certificates.test:39
SET SESSION telemetry.otel_exporter_otlp_metrics_certificates
  ='/path/to/ca.pem';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher.test:18
SELECT @@global.telemetry.otel_exporter_otlp_metrics_cipher;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher.test:21
SELECT @@session.telemetry.otel_exporter_otlp_metrics_cipher;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher.test:23
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_cipher';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher.test:25
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_cipher';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher.test:27
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_cipher';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher.test:30
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_cipher';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher.test:42
SET SESSION telemetry.otel_exporter_otlp_metrics_cipher
  ='SOME-CIPHER';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher_suite.test:18
SELECT @@global.telemetry.otel_exporter_otlp_metrics_cipher_suite;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher_suite.test:21
SELECT @@session.telemetry.otel_exporter_otlp_metrics_cipher_suite;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher_suite.test:23
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_cipher_suite';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher_suite.test:25
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_cipher_suite';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher_suite.test:27
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_cipher_suite';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher_suite.test:30
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_cipher_suite';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher_suite.test:42
SET SESSION telemetry.otel_exporter_otlp_metrics_cipher_suite
  ='SOME-CIPHER-SUITE';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_certificates.test:15
SELECT @@global.telemetry.otel_exporter_otlp_metrics_client_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_certificates.test:18
SELECT @@session.telemetry.otel_exporter_otlp_metrics_client_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_certificates.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_client_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_certificates.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_client_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_certificates.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_client_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_certificates.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_client_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_certificates.test:38
SET SESSION telemetry.otel_exporter_otlp_metrics_client_certificates='/path/to/client_cert.pem';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_key.test:15
SELECT @@global.telemetry.otel_exporter_otlp_metrics_client_key;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_key.test:18
SELECT @@session.telemetry.otel_exporter_otlp_metrics_client_key;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_key.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_client_key';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_key.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_client_key';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_key.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_client_key';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_key.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_client_key';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_key.test:39
SET SESSION telemetry.otel_exporter_otlp_metrics_client_key
  ='/path/to/client_key.pem';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_compression.test:15
SELECT @@global.telemetry.otel_exporter_otlp_metrics_compression;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_compression.test:18
SELECT @@session.telemetry.otel_exporter_otlp_metrics_compression;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_compression.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_compression';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_compression.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_compression';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_compression.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_compression';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_compression.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_compression';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_compression.test:38
SET SESSION telemetry.otel_exporter_otlp_metrics_compression='gzip';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_endpoint.test:15
SELECT @@global.telemetry.otel_exporter_otlp_metrics_endpoint;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_endpoint.test:18
SELECT @@session.telemetry.otel_exporter_otlp_metrics_endpoint;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_endpoint.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_endpoint';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_endpoint.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_endpoint';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_endpoint.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_endpoint';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_endpoint.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_endpoint';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_endpoint.test:39
SET SESSION telemetry.otel_exporter_otlp_metrics_endpoint
  ='https://somewhere.example.com:4318/v1/metrics';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_headers.test:15
SELECT @@global.telemetry.otel_exporter_otlp_metrics_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_headers.test:18
SELECT @@session.telemetry.otel_exporter_otlp_metrics_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_headers.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_headers.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_headers.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_headers.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_headers.test:39
SET SESSION telemetry.otel_exporter_otlp_metrics_headers
  ='TENANT_ID=1000, AUTH_TOKEN=2000';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_max_tls.test:15
SELECT @@global.telemetry.otel_exporter_otlp_metrics_max_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_max_tls.test:18
SELECT @@session.telemetry.otel_exporter_otlp_metrics_max_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_max_tls.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_max_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_max_tls.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_max_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_max_tls.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_max_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_max_tls.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_max_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_max_tls.test:39
SET SESSION telemetry.otel_exporter_otlp_metrics_max_tls
  ='1.1';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_min_tls.test:15
SELECT @@global.telemetry.otel_exporter_otlp_metrics_min_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_min_tls.test:18
SELECT @@session.telemetry.otel_exporter_otlp_metrics_min_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_min_tls.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_min_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_min_tls.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_min_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_min_tls.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_min_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_min_tls.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_min_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_min_tls.test:39
SET SESSION telemetry.otel_exporter_otlp_metrics_min_tls
  ='1.1';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_network_namespace.test:16
SELECT @@global.telemetry.otel_exporter_otlp_metrics_network_namespace;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_network_namespace.test:19
SELECT @@session.telemetry.otel_exporter_otlp_metrics_network_namespace;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_network_namespace.test:21
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_network_namespace';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_network_namespace.test:23
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_network_namespace';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_network_namespace.test:25
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_network_namespace';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_network_namespace.test:28
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_network_namespace';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_network_namespace.test:40
SET SESSION telemetry.otel_exporter_otlp_metrics_network_namespace
  ='red';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_protocol.test:15
SELECT @@global.telemetry.otel_exporter_otlp_metrics_protocol;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_protocol.test:18
SELECT @@session.telemetry.otel_exporter_otlp_metrics_protocol;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_protocol.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_protocol';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_protocol.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_protocol';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_protocol.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_protocol';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_protocol.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_protocol';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_protocol.test:39
SET SESSION telemetry.otel_exporter_otlp_metrics_protocol
  ='http/json';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_secret_headers.test:16
SELECT @@global.telemetry.otel_exporter_otlp_metrics_secret_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_secret_headers.test:19
SELECT @@session.telemetry.otel_exporter_otlp_metrics_secret_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_secret_headers.test:21
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_secret_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_secret_headers.test:23
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_metrics_secret_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_secret_headers.test:25
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_secret_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_secret_headers.test:28
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_secret_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_secret_headers.test:40
SET SESSION telemetry.otel_exporter_otlp_metrics_secret_headers
  = 'SECRET_NAME_5678';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_timeout.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_timeout;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_timeout.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_timeout;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_timeout.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_timeout';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_timeout.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_timeout';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_timeout.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_timeout';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_timeout.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_timeout';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_timeout.test:38
SET SESSION telemetry.otel_exporter_otlp_traces_timeout=15000;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_certificates.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_certificates.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_certificates.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_certificates.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_certificates.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_certificates.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_certificates.test:39
SET SESSION telemetry.otel_exporter_otlp_traces_certificates
  ='/path/to/ca.pem';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher.test:18
SELECT @@global.telemetry.otel_exporter_otlp_traces_cipher;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher.test:21
SELECT @@session.telemetry.otel_exporter_otlp_traces_cipher;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher.test:23
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_cipher';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher.test:25
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_cipher';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher.test:27
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_cipher';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher.test:30
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_cipher';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher.test:42
SET SESSION telemetry.otel_exporter_otlp_traces_cipher
  ='SOME-CIPHER';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher_suite.test:18
SELECT @@global.telemetry.otel_exporter_otlp_traces_cipher_suite;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher_suite.test:21
SELECT @@session.telemetry.otel_exporter_otlp_traces_cipher_suite;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher_suite.test:23
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_cipher_suite';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher_suite.test:25
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_cipher_suite';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher_suite.test:27
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_cipher_suite';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher_suite.test:30
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_cipher_suite';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher_suite.test:42
SET SESSION telemetry.otel_exporter_otlp_traces_cipher_suite
  ='SOME-CIPHER-SUITE';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_certificates.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_client_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_certificates.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_client_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_certificates.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_client_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_certificates.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_client_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_certificates.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_client_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_certificates.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_client_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_certificates.test:38
SET SESSION telemetry.otel_exporter_otlp_traces_client_certificates='/path/to/client_cert.pem';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_key.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_client_key;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_key.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_client_key;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_key.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_client_key';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_key.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_client_key';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_key.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_client_key';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_key.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_client_key';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_key.test:39
SET SESSION telemetry.otel_exporter_otlp_traces_client_key
  ='/path/to/client_key.pem';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_compression.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_compression;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_compression.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_compression;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_compression.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_compression';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_compression.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_compression';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_compression.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_compression';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_compression.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_compression';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_compression.test:38
SET SESSION telemetry.otel_exporter_otlp_traces_compression='gzip';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_endpoint.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_endpoint;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_endpoint.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_endpoint;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_endpoint.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_endpoint';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_endpoint.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_endpoint';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_endpoint.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_endpoint';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_endpoint.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_endpoint';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_endpoint.test:39
SET SESSION telemetry.otel_exporter_otlp_traces_endpoint
  ='https://somewhere.example.com:4318/v1/traces';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_headers.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_headers.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_headers.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_headers.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_headers.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_headers.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_headers.test:39
SET SESSION telemetry.otel_exporter_otlp_traces_headers
  ='TENANT_ID=1000, AUTH_TOKEN=2000';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_max_tls.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_max_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_max_tls.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_max_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_max_tls.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_max_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_max_tls.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_max_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_max_tls.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_max_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_max_tls.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_max_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_max_tls.test:39
SET SESSION telemetry.otel_exporter_otlp_traces_max_tls
  ='1.1';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_min_tls.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_min_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_min_tls.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_min_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_min_tls.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_min_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_min_tls.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_min_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_min_tls.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_min_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_min_tls.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_min_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_min_tls.test:39
SET SESSION telemetry.otel_exporter_otlp_traces_min_tls
  ='1.1';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_network_namespace.test:16
SELECT @@global.telemetry.otel_exporter_otlp_traces_network_namespace;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_network_namespace.test:19
SELECT @@session.telemetry.otel_exporter_otlp_traces_network_namespace;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_network_namespace.test:21
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_network_namespace';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_network_namespace.test:23
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_network_namespace';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_network_namespace.test:25
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_network_namespace';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_network_namespace.test:28
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_network_namespace';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_network_namespace.test:40
SET SESSION telemetry.otel_exporter_otlp_traces_network_namespace
  ='red';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_protocol.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_protocol;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_protocol.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_protocol;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_protocol.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_protocol';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_protocol.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_protocol';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_protocol.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_protocol';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_protocol.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_protocol';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_protocol.test:39
SET SESSION telemetry.otel_exporter_otlp_traces_protocol
  ='http/json';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_secret_headers.test:16
SELECT @@global.telemetry.otel_exporter_otlp_traces_secret_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_secret_headers.test:19
SELECT @@session.telemetry.otel_exporter_otlp_traces_secret_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_secret_headers.test:21
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_secret_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_secret_headers.test:23
SHOW SESSION VARIABLES LIKE 'telemetry.otel_exporter_otlp_traces_secret_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_secret_headers.test:25
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_secret_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_secret_headers.test:28
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_secret_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_secret_headers.test:40
SET SESSION telemetry.otel_exporter_otlp_traces_secret_headers
  = 'SECRET_NAME_5678';
--#
-- source: suite/component_telemetry/t/sysvar_otel_log_level.test:15
SELECT @@global.telemetry.otel_log_level;
--#
-- source: suite/component_telemetry/t/sysvar_otel_log_level.test:18
SELECT @@session.telemetry.otel_log_level;
--#
-- source: suite/component_telemetry/t/sysvar_otel_log_level.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_log_level';
--#
-- source: suite/component_telemetry/t/sysvar_otel_log_level.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_log_level';
--#
-- source: suite/component_telemetry/t/sysvar_otel_log_level.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_log_level';
--#
-- source: suite/component_telemetry/t/sysvar_otel_log_level.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_log_level';
--#
-- source: suite/component_telemetry/t/sysvar_otel_log_level.test:37
SET SESSION telemetry.otel_log_level='error';
--#
-- source: suite/component_telemetry/t/sysvar_otel_resource_attributes.test:15
SELECT @@global.telemetry.otel_resource_attributes;
--#
-- source: suite/component_telemetry/t/sysvar_otel_resource_attributes.test:18
SELECT @@session.telemetry.otel_resource_attributes;
--#
-- source: suite/component_telemetry/t/sysvar_otel_resource_attributes.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.otel_resource_attributes';
--#
-- source: suite/component_telemetry/t/sysvar_otel_resource_attributes.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.otel_resource_attributes';
--#
-- source: suite/component_telemetry/t/sysvar_otel_resource_attributes.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_resource_attributes';
--#
-- source: suite/component_telemetry/t/sysvar_otel_resource_attributes.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_resource_attributes';
--#
-- source: suite/component_telemetry/t/sysvar_otel_resource_attributes.test:39
SET SESSION telemetry.otel_resource_attributes
  ='SHARD_ID=12, CLUSTER_ID=23, REGION=moon';
--#
-- source: suite/component_telemetry/t/sysvar_otel_resource_attributes.test:72
call mtr.add_suppression("Found invalid key/value pair in resource attributes");
--#
-- source: suite/component_telemetry/t/sysvar_query_text_enabled.test:15
SELECT @@global.telemetry.query_text_enabled;
--#
-- source: suite/component_telemetry/t/sysvar_query_text_enabled.test:18
SELECT @@session.telemetry.query_text_enabled;
--#
-- source: suite/component_telemetry/t/sysvar_query_text_enabled.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.query_text_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_query_text_enabled.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.query_text_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_query_text_enabled.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.query_text_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_query_text_enabled.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.query_text_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_query_text_enabled.test:37
SET SESSION telemetry.query_text_enabled=OFF;
--#
-- source: suite/component_telemetry/t/sysvar_resource_provider.test:7
call mtr.add_suppression("telemetry: Failed to acquire service <telemetry_resource_provider.provider_y>, will wait.");
--#
-- source: suite/component_telemetry/t/sysvar_resource_provider.test:8
call mtr.add_suppression("telemetry: Failed to acquire service <telemetry_resource_provider.provider_z>, will wait.");
--#
-- source: suite/component_telemetry/t/sysvar_resource_provider.test:17
SELECT @@global.telemetry.resource_provider;
--#
-- source: suite/component_telemetry/t/sysvar_resource_provider.test:20
SELECT @@session.telemetry.resource_provider;
--#
-- source: suite/component_telemetry/t/sysvar_resource_provider.test:22
SHOW GLOBAL VARIABLES LIKE 'telemetry.resource_provider';
--#
-- source: suite/component_telemetry/t/sysvar_resource_provider.test:24
SHOW SESSION VARIABLES LIKE 'telemetry.resource_provider';
--#
-- source: suite/component_telemetry/t/sysvar_resource_provider.test:26
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.resource_provider';
--#
-- source: suite/component_telemetry/t/sysvar_resource_provider.test:29
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.resource_provider';
--#
-- source: suite/component_telemetry/t/sysvar_resource_provider.test:40
SET SESSION telemetry.resource_provider='provider_x';
--#
-- source: suite/component_telemetry/t/sysvar_secret_provider.test:7
call mtr.add_suppression("telemetry: Failed to acquire service <telemetry_secret_provider.my_provider>, will wait.");
--#
-- source: suite/component_telemetry/t/sysvar_secret_provider.test:16
SELECT @@global.telemetry.secret_provider;
--#
-- source: suite/component_telemetry/t/sysvar_secret_provider.test:19
SELECT @@session.telemetry.secret_provider;
--#
-- source: suite/component_telemetry/t/sysvar_secret_provider.test:21
SHOW GLOBAL VARIABLES LIKE 'telemetry.secret_provider';
--#
-- source: suite/component_telemetry/t/sysvar_secret_provider.test:23
SHOW SESSION VARIABLES LIKE 'telemetry.secret_provider';
--#
-- source: suite/component_telemetry/t/sysvar_secret_provider.test:25
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.secret_provider';
--#
-- source: suite/component_telemetry/t/sysvar_secret_provider.test:28
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.secret_provider';
--#
-- source: suite/component_telemetry/t/sysvar_secret_provider.test:39
SET SESSION telemetry.secret_provider='provider_x';
--#
-- source: suite/component_telemetry/t/sysvar_trace_enabled.test:15
SELECT @@global.telemetry.trace_enabled;
--#
-- source: suite/component_telemetry/t/sysvar_trace_enabled.test:18
SELECT @@session.telemetry.trace_enabled;
--#
-- source: suite/component_telemetry/t/sysvar_trace_enabled.test:20
SHOW GLOBAL VARIABLES LIKE 'telemetry.trace_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_trace_enabled.test:22
SHOW SESSION VARIABLES LIKE 'telemetry.trace_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_trace_enabled.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.trace_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_trace_enabled.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.trace_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_trace_enabled.test:37
SET SESSION telemetry.trace_enabled=OFF;
--#
-- source: suite/connection_control/t/connection_control_long_hostname.test:39
SELECT * FROM INFORMATION_SCHEMA.connection_control_failed_login_attempts
  WHERE USERHOST LIKE '\'u1\'@\'host_%';
--#
-- source: suite/connection_control/t/connection_delay_anonymous_user.test:22
SET @saved_connections_threshold = @@global.connection_control_failed_connections_threshold;
--#
-- source: suite/connection_control/t/connection_delay_anonymous_user.test:23
SET @saved_max_delay = @@global.connection_control_max_connection_delay;
--#
-- source: suite/connection_control/t/connection_delay_info_schema_view.test:21
SELECT * FROM performance_schema.setup_instruments
  WHERE NAME LIKE "%/conn_delay/%"
  ORDER BY NAME;
--#
-- source: suite/connection_control/t/connection_delay_info_schema_view.test:57
SELECT * FROM INFORMATION_SCHEMA.connection_control_failed_login_attempts;
--#
-- source: suite/connection_control/t/connection_delay_info_schema_view.test:114
SELECT * FROM INFORMATION_SCHEMA.connection_control_failed_login_attempts
  WHERE USERHOST = '\'u1\'@\'localhost\'';
--#
-- source: suite/connection_control/t/connection_delay_info_schema_view.test:118
SELECT * FROM INFORMATION_SCHEMA.connection_control_failed_login_attempts
  WHERE USERHOST LIKE '%u2%';
--#
-- source: suite/connection_control/t/connection_delay_info_schema_view.test:122
SELECT * FROM INFORMATION_SCHEMA.connection_control_failed_login_attempts
  WHERE FAILED_ATTEMPTS > 4;
--#
-- source: suite/connection_control/t/connection_delay_info_schema_view.test:126
SELECT * FROM INFORMATION_SCHEMA.connection_control_failed_login_attempts
  WHERE FAILED_ATTEMPTS > 5;
--#
-- source: suite/connection_control/t/connection_delay_info_schema_view.test:130
SELECT * FROM INFORMATION_SCHEMA.connection_control_failed_login_attempts
  WHERE FAILED_ATTEMPTS < 5;
--#
-- source: suite/connection_control/t/connection_delay_info_schema_view.test:140
GRANT CONNECTION_ADMIN ON *.* TO viewer@localhost;
--#
-- source: suite/connection_control/t/connection_delay_min_max.test:23
SET @saved_min_delay = @@global.connection_control_min_connection_delay;
--#
-- source: suite/connection_control/t/connection_delay_proxy_users.test:27
SET @saved_min_delay= @@global.connection_control_min_connection_delay;
--#
-- source: suite/connection_control/t/connection_exempt_invalid_users.test:25
SET @saved_exempt= @@global.connection_control_exempt_unknown_users;
--#
-- source: suite/connection_control/t/connection_exempt_users.test:30
SHOW STATUS LIKE 'Connection_control_exempted_unknown_users';
--#
-- source: suite/connection_control/t/connection_exempt_users.test:46
SHOW STATUS LIKE 'Connection_control_delay_generated';
--#
-- source: suite/connection_control/t/performance_schema.test:36
SELECT FLOOR((TIMER_WAIT/100000000000 - @@connection_control_min_connection_delay/100)) from performance_schema.events_stages_history_long WHERE EVENT_NAME LIKE 'stage/conn_delay/Waiting in connection_control plugin';
--#
-- source: suite/connection_control/t/performance_schema_processlist.test:27
select * from performance_schema.processlist where user='unauthenticated_user';
--#
-- source: suite/connection_control/t/status_variables.test:24
SET @saved_max_delay= @@global.connection_control_max_connection_delay;
--#
-- source: suite/connection_control/t/system_variables.test:19
SET @saved_value = @@global.connection_control_failed_connections_threshold;
--#
-- source: suite/connection_control/t/system_variables.test:27
SELECT @@global.connection_control_failed_connections_threshold;
--#
-- source: suite/connection_control/t/system_variables.test:94
SET @saved_value= @@global.connection_control_min_connection_delay;
--#
-- source: suite/connection_control/t/system_variables.test:101
SELECT @@global.connection_control_min_connection_delay;
--#
-- source: suite/connection_control/t/system_variables.test:136
SET@@global.connection_control_min_connection_delay = 20;
--#
-- source: suite/connection_control/t/system_variables.test:184
SET @saved_value= @@global.connection_control_max_connection_delay;
--#
-- source: suite/connection_control/t/system_variables.test:191
SELECT @@global.connection_control_max_connection_delay;
--#
-- source: suite/connection_control/t/system_variables.test:272
SELECT @@global.connection_control_exempt_unknown_users;
--#
-- source: suite/encryption/t/alter_rename_table.test:11
GRANT ALL ON db2.* TO u1@localhost;
--#
-- source: suite/encryption/t/alter_rename_table.test:12
GRANT ALL ON sch1.* TO u1@localhost;
--#
-- source: suite/encryption/t/alter_rename_table.test:13
GRANT ALL ON sch2.* TO u1@localhost;
--#
-- source: suite/encryption/t/alter_rename_table.test:14
GRANT CREATE TABLESPACE, PROCESS, SYSTEM_VARIABLES_ADMIN ON *.* TO u1@localhost;
--#
-- source: suite/encryption/t/database.test:138
SHOW CREATE DATABASE db1;
--#
-- source: suite/encryption/t/engine.test:15
CREATE TABLE t1 (f1 INT NOT NULL) ENGINE=HEAP ENCRYPTION='y';
--#
-- source: suite/encryption/t/engine.test:17
CREATE TABLE t1 (f1 INT NOT NULL) ENGINE=MyISAM ENCRYPTION='y';
--#
-- source: suite/encryption/t/engine.test:19
CREATE TABLE t1 (f1 INT NOT NULL) ENGINE=MyISAM ENCRYPTION='w';
--#
-- source: suite/encryption/t/engine.test:26
CREATE TABLE t1 (f1 INT NOT NULL) ENGINE=HEAP ENCRYPTION='N';
--#
-- source: suite/encryption/t/engine.test:32
CREATE TABLE t1 (f1 INT NOT NULL) ENGINE=HEAP ENCRYPTION='n';
--#
-- source: suite/encryption/t/engine.test:38
CREATE TABLE t1 (f1 INT NOT NULL) ENGINE=MyISAM ENCRYPTION='';
--#
-- source: suite/encryption/t/engine.test:48
CREATE TABLE t1 (f1 INT NOT NULL) ENGINE=InnoDB ENCRYPTION='y';
--#
-- source: suite/encryption/t/engine.test:61
ALTER TABLE t1 ENGINE=MyISAM ENCRYPTION='n';
--#
-- source: suite/encryption/t/engine.test:65
ALTER TABLE t1 ENGINE=Heap ENCRYPTION='N';
--#
-- source: suite/encryption/t/engine.test:69
ALTER TABLE t1 ENGINE=CSV ENCRYPTION='';
--#
-- source: suite/encryption/t/engine.test:77
ALTER TABLE t1 ENGINE=InnoDB ENCRYPTION='y';
--#
-- source: suite/encryption/t/engine.test:86
CREATE TABLE t1 (f1 INT NOT NULL) TABLESPACE=ts1 ENCRYPTION='y';
--#
-- source: suite/encryption/t/engine.test:106
ALTER TABLE t1 ENGINE=InnoDB TABLESPACE=innodb_file_per_table ENCRYPTION='n';
--#
-- source: suite/encryption/t/engine.test:110
ALTER TABLE t1 ENCRYPTION='y';
--#
-- source: suite/encryption/t/mysqldump.test:42
SHOW CREATE TABLE db1.i1;
--#
-- source: suite/encryption/t/mysqldump.test:43
SHOW CREATE TABLE db1.i2;
--#
-- source: suite/encryption/t/mysqldump.test:44
SHOW CREATE TABLE db1.i3;
--#
-- source: suite/encryption/t/mysqldump.test:45
SHOW CREATE TABLE db1.i4;
--#
-- source: suite/encryption/t/mysqldump.test:46
SHOW CREATE TABLE db1.i_ts1;
--#
-- source: suite/encryption/t/mysqldump.test:47
SHOW CREATE TABLE db1.i_ts2;
--#
-- source: suite/encryption/t/mysqldump.test:48
SHOW CREATE TABLE db1.i_ts3;
--#
-- source: suite/encryption/t/mysqldump.test:49
SHOW CREATE TABLE db1.i_part1;
--#
-- source: suite/encryption/t/mysqldump.test:50
SHOW CREATE TABLE db1.i_part2;
--#
-- source: suite/encryption/t/mysqldump.test:51
SHOW CREATE TABLE db1.i_part3;
--#
-- source: suite/encryption/t/mysqldump.test:52
SHOW CREATE TABLE db1.c1;
--#
-- source: suite/encryption/t/mysqldump.test:53
SHOW CREATE TABLE db1.c2;
--#
-- source: suite/encryption/t/mysqldump.test:54
SHOW CREATE TABLE db1.c3;
--#
-- source: suite/encryption/t/mysqldump.test:55
SHOW CREATE TABLE db1.h1;
--#
-- source: suite/encryption/t/mysqldump.test:56
SHOW CREATE TABLE db1.h2;
--#
-- source: suite/encryption/t/mysqldump.test:57
SHOW CREATE TABLE db1.h3;
--#
-- source: suite/encryption/t/mysqldump.test:105
SHOW CREATE TABLE db1.i_ts4;
--#
-- source: suite/encryption/t/upgrade.test:11
CALL mtr.add_suppression("Cannot unload component from specified URN");
--#
-- source: suite/encryption/t/upgrade.test:12
CALL mtr.add_suppression("Received an error while unloading components");
--#
-- source: suite/encryption/t/upgrade.test:64
SELECT schema_id, t.name, t.options, t.tablespace_id
  FROM mysql.tables t JOIN mysql.schemata sch
       ON t.schema_id = sch.id WHERE sch.name LIKE 'db1' ORDER BY t.name;
--#
-- source: suite/encryption/t/upgrade.test:67
SELECT id, name, options FROM mysql.tablespaces
  WHERE name LIKE 'ts%' OR name LIKE '%db1%';
--#
-- source: suite/encryption/t/upgrade.test:69
SET DEBUG='-d,skip_dd_table_access_check';
--#
-- source: suite/federated/t/federated.test:12
SET @OLD_MASTER_CONCURRENT_INSERT= @@GLOBAL.CONCURRENT_INSERT;
--#
-- source: suite/federated/t/federated.test:16
SET @OLD_SLAVE_CONCURRENT_INSERT= @@GLOBAL.CONCURRENT_INSERT;
--#
-- source: suite/federated/t/federated.test:18
DROP TABLE IF EXISTS federated.t1;
--#
-- source: suite/federated/t/federated.test:19
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL,
    `group` int NOT NULL default 0,
    `a\\b` int NOT NULL default 0,
    `a\\` int NOT NULL default 0,
    `name` varchar(32) NOT NULL default ''
    )
  DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:32
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL,
    `group` int NOT NULL default 0,
    `a\\b` inT NOT NULL default 0,
    `a\\` int NOT NULL default 0,
    `name` varchar(32) NOT NULL default ''
    )
  ENGINE="FEDERATED" DEFAULT CHARSET=latin1
  CONNECTION='mysql://root@127.0.0.1:@/too/many/items/federated/t1';
--#
-- source: suite/federated/t/federated.test:44
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL,
    `group` int NOT NULL default 0,
    `a\\b` iNt NOT NULL default 0,
    `a\\` int NOT NULL default 0,
    `name` varchar(32) NOT NULL default ''
    )
  ENGINE="FEDERATED" DEFAULT CHARSET=latin1
  CONNECTION='mysql://root@127.0.0.1';
--#
-- source: suite/federated/t/federated.test:66
SELECT * FROM federated.t1;
--#
-- source: suite/federated/t/federated.test:67
DROP TABLE federated.t1;
--#
-- source: suite/federated/t/federated.test:96
INSERT INTO federated.t1 (id, name) VALUES (1, 'foo');
--#
-- source: suite/federated/t/federated.test:97
INSERT INTO federated.t1 (id, name) VALUES (2, 'fee');
--#
-- source: suite/federated/t/federated.test:98
INSERT INTO federated.t1 (id, `group`) VALUES (3, 42);
--#
-- source: suite/federated/t/federated.test:99
INSERT INTO federated.t1 (id, `a\\b`) VALUES (4, 23);
--#
-- source: suite/federated/t/federated.test:100
INSERT INTO federated.t1 (id, `a\\`) VALUES (5, 1);
--#
-- source: suite/federated/t/federated.test:104
DELETE FROM federated.t1;
--#
-- source: suite/federated/t/federated.test:108
DROP TABLE IF EXISTS federated.t2;
--#
-- source: suite/federated/t/federated.test:120
INSERT INTO federated.t2 (id, name) VALUES (1, 'foo');
--#
-- source: suite/federated/t/federated.test:121
INSERT INTO federated.t2 (id, name) VALUES (2, 'fee');
--#
-- source: suite/federated/t/federated.test:123
SELECT * FROM federated.t2 ORDER BY id, name;
--#
-- source: suite/federated/t/federated.test:124
DROP TABLE federated.t2;
--#
-- source: suite/federated/t/federated.test:129
DROP TABLE IF EXISTS federated.`t1%`;
--#
-- source: suite/federated/t/federated.test:130
CREATE TABLE federated.`t1%` (
    `id` int(20) NOT NULL,
    `name` varchar(32) NOT NULL default ''
    )
  DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:150
SELECT * FROM federated.t1 ORDER BY id,name;
--#
-- source: suite/federated/t/federated.test:162
INSERT INTO federated.`t1%` (id, name) VALUES (1, 'foo');
--#
-- source: suite/federated/t/federated.test:163
INSERT INTO federated.`t1%` (id, name) VALUES (2, 'fee');
--#
-- source: suite/federated/t/federated.test:165
SELECT * FROM federated.`t1%` ORDER BY id, name;
--#
-- source: suite/federated/t/federated.test:166
DELETE FROM federated.`t1%`;
--#
-- source: suite/federated/t/federated.test:174
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL auto_increment,
    `name` varchar(32) NOT NULL default '',
    `other` int(20) NOT NULL default '0',
    `created` datetime default '2004-04-04 04:04:04',
    PRIMARY KEY  (`id`))
  DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:193
INSERT INTO federated.t1 (name, other) VALUES ('First Name', 11111);
--#
-- source: suite/federated/t/federated.test:194
INSERT INTO federated.t1 (name, other) VALUES ('Second Name', 22222);
--#
-- source: suite/federated/t/federated.test:195
INSERT INTO federated.t1 (name, other) VALUES ('Third Name', 33333);
--#
-- source: suite/federated/t/federated.test:196
INSERT INTO federated.t1 (name, other) VALUES ('Fourth Name', 44444);
--#
-- source: suite/federated/t/federated.test:197
INSERT INTO federated.t1 (name, other) VALUES ('Fifth Name', 55555);
--#
-- source: suite/federated/t/federated.test:198
INSERT INTO federated.t1 (name, other) VALUES ('Sixth Name', 66666);
--#
-- source: suite/federated/t/federated.test:199
INSERT INTO federated.t1 (name, other) VALUES ('Seventh Name', 77777);
--#
-- source: suite/federated/t/federated.test:200
INSERT INTO federated.t1 (name, other) VALUES ('Eigth Name', 88888);
--#
-- source: suite/federated/t/federated.test:201
INSERT INTO federated.t1 (name, other) VALUES ('Ninth Name', 99999);
--#
-- source: suite/federated/t/federated.test:202
INSERT INTO federated.t1 (name, other) VALUES ('Tenth Name', 101010);
--#
-- source: suite/federated/t/federated.test:208
SELECT * FROM federated.t1 WHERE id = 5;
--#
-- source: suite/federated/t/federated.test:209
SELECT * FROM federated.t1 WHERE name = 'Sixth Name';
--#
-- source: suite/federated/t/federated.test:210
SELECT * FROM federated.t1 WHERE id = 6 and name = 'Sixth Name';
--#
-- source: suite/federated/t/federated.test:211
SELECT * FROM federated.t1 WHERE name = 'Sixth Name' AND other = 44444;
--#
-- source: suite/federated/t/federated.test:213
SELECT * FROM federated.t1 WHERE name like '%th%';
--#
-- source: suite/federated/t/federated.test:214
UPDATE federated.t1 SET name = '3rd name' WHERE id = 3;
--#
-- source: suite/federated/t/federated.test:215
SELECT * FROM federated.t1 WHERE name = '3rd name';
--#
-- source: suite/federated/t/federated.test:216
UPDATE federated.t1 SET name = 'Third name' WHERE name = '3rd name';
--#
-- source: suite/federated/t/federated.test:217
SELECT * FROM federated.t1 WHERE name = 'Third name';
--#
-- source: suite/federated/t/federated.test:219
SELECT * FROM federated.t1 ORDER BY id DESC;
--#
-- source: suite/federated/t/federated.test:220
SELECT * FROM federated.t1 ORDER BY name;
--#
-- source: suite/federated/t/federated.test:221
SELECT * FROM federated.t1 ORDER BY name DESC;
--#
-- source: suite/federated/t/federated.test:222
SELECT * FROM federated.t1 ORDER BY name ASC;
--#
-- source: suite/federated/t/federated.test:224
SELECT * FROM federated.t1 GROUP BY other;
--#
-- source: suite/federated/t/federated.test:228
DELETE FROM federated.t1 WHERE id = 5;
--#
-- source: suite/federated/t/federated.test:238
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL auto_increment,
    `name` varchar(32) NOT NULL default '',
    `other` int(20) NOT NULL default '0',
    `created` datetime NOT NULL,
    PRIMARY KEY  (`id`),
    key name(`name`),
    key other(`other`),
    key created(`created`))
  DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:264
INSERT INTO federated.t1 (name, other, created)
  VALUES ('First Name', 11111, '2004-01-01 01:01:01');
--#
-- source: suite/federated/t/federated.test:266
INSERT INTO federated.t1 (name, other, created)
  VALUES ('Second Name', 22222, '2004-01-23 02:43:00');
--#
-- source: suite/federated/t/federated.test:268
INSERT INTO federated.t1 (name, other, created)
  VALUES ('Third Name', 33333, '2004-02-14 02:14:00');
--#
-- source: suite/federated/t/federated.test:270
INSERT INTO federated.t1 (name, other, created)
  VALUES ('Fourth Name', 44444, '2003-04-05 00:00:00');
--#
-- source: suite/federated/t/federated.test:272
INSERT INTO federated.t1 (name, other, created) 
  VALUES ('Fifth Name', 55555, '2001-02-02 02:02:02');
--#
-- source: suite/federated/t/federated.test:274
INSERT INTO federated.t1 (name, other, created) 
  VALUES ('Sixth Name', 66666, '2005-06-06 15:30:00');
--#
-- source: suite/federated/t/federated.test:276
INSERT INTO federated.t1 (name, other, created) 
  VALUES ('Seventh Name', 77777, '2003-12-12 18:32:00');
--#
-- source: suite/federated/t/federated.test:278
INSERT INTO federated.t1 (name, other, created) 
  VALUES ('Eigth Name', 88888, '2005-03-12 11:00:00');
--#
-- source: suite/federated/t/federated.test:280
INSERT INTO federated.t1 (name, other, created) 
  VALUES ('Ninth Name', 99999, '2005-03-12 11:00:01');
--#
-- source: suite/federated/t/federated.test:282
INSERT INTO federated.t1 (name, other, created) 
  VALUES ('Tenth Name', 101010, '2005-03-12 12:00:01');
--#
-- source: suite/federated/t/federated.test:294
SELECT * FROM federated.t1 WHERE other = 44444;
--#
-- source: suite/federated/t/federated.test:321
CREATE TABLE federated.t1 ( 
    `id` int(20) NOT NULL auto_increment,
    `name` varchar(32),
    `other` varchar(20),
    PRIMARY KEY  (`id`) );
--#
-- source: suite/federated/t/federated.test:340
INSERT INTO federated.t1 (name, other) VALUES ('Second Name', NULL);
--#
-- source: suite/federated/t/federated.test:342
INSERT INTO federated.t1 (name, other) VALUES (NULL, NULL);
--#
-- source: suite/federated/t/federated.test:345
INSERT INTO federated.t1 (name) VALUES ('Seventh Name');
--#
-- source: suite/federated/t/federated.test:348
INSERT INTO federated.t1 (other) VALUES ('fee fie foe fum');
--#
-- source: suite/federated/t/federated.test:351
SELECT * FROM federated.t1 WHERE other IS NULL;
--#
-- source: suite/federated/t/federated.test:353
SELECT * FROM federated.t1 WHERE name IS NULL;
--#
-- source: suite/federated/t/federated.test:354
SELECT * FROM federated.t1 WHERE name IS NULL and other IS NULL;
--#
-- source: suite/federated/t/federated.test:356
SELECT * FROM federated.t1 WHERE name IS NULL or other IS NULL;
--#
-- source: suite/federated/t/federated.test:358
UPDATE federated.t1
SET name = 'Fourth Name', other = 'four four four'
WHERE name IS NULL AND other IS NULL;
--#
-- source: suite/federated/t/federated.test:362
UPDATE federated.t1 SET other = 'two two two two' WHERE name = 'Second Name';
--#
-- source: suite/federated/t/federated.test:363
UPDATE federated.t1 SET other = 'seven seven' WHERE name like 'Sev%';
--#
-- source: suite/federated/t/federated.test:364
UPDATE federated.t1 SET name = 'Tenth Name' WHERE other like 'fee fie%';
--#
-- source: suite/federated/t/federated.test:365
SELECT * FROM federated.t1 WHERE name IS NULL OR other IS NULL ;
--#
-- source: suite/federated/t/federated.test:372
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL auto_increment,
    `name` varchar(32) NOT NULL DEFAULT '',
    `other` varchar(20) NOT NULL DEFAULT '',
    PRIMARY KEY  (`id`),
    KEY nameoth (name, other) );
--#
-- source: suite/federated/t/federated.test:392
INSERT INTO federated.t1 (name, other) VALUES ('First Name', '1111');
--#
-- source: suite/federated/t/federated.test:393
INSERT INTO federated.t1 (name, other) VALUES ('Second Name', '2222');
--#
-- source: suite/federated/t/federated.test:394
INSERT INTO federated.t1 (name, other) VALUES ('Third Name', '3333');
--#
-- source: suite/federated/t/federated.test:395
SELECT * FROM federated.t1 WHERE name = 'Second Name';
--#
-- source: suite/federated/t/federated.test:396
SELECT * FROM federated.t1 WHERE other = '2222';
--#
-- source: suite/federated/t/federated.test:397
SELECT * FROM federated.t1 WHERE name = 'Third Name';
--#
-- source: suite/federated/t/federated.test:398
SELECT * FROM federated.t1 WHERE name = 'Third Name' AND other = '3333';
--#
-- source: suite/federated/t/federated.test:402
CREATE TABLE federated.t1 (
    `id` int NOT NULL auto_increment,
    `name` char(32) NOT NULL DEFAULT '',
    `bincol` binary(1) NOT NULL,
    `floatval` decimal(5,2) NOT NULL DEFAULT 0.0,
    `other` int NOT NULL DEFAULT 0,
    PRIMARY KEY (id),
    KEY nameoth(name, other),
    KEY bincol(bincol),
    KEY floatval(floatval));
--#
-- source: suite/federated/t/federated.test:431
INSERT INTO federated.t1 (name, bincol, floatval, other) 
  VALUES ('first', 0x65, 11.11, 1111);
--#
-- source: suite/federated/t/federated.test:433
INSERT INTO federated.t1 (name, bincol, floatval, other)
  VALUES ('second', 0x66, 22.22, 2222);
--#
-- source: suite/federated/t/federated.test:435
INSERT INTO federated.t1 (name, bincol, floatval, other)
  VALUES ('third', 'g', 22.22, 2222);
--#
-- source: suite/federated/t/federated.test:439
SELECT * FROM federated.t1 WHERE name = 'second';
--#
-- source: suite/federated/t/federated.test:440
SELECT * FROM federated.t1 WHERE bincol= 'f';
--#
-- source: suite/federated/t/federated.test:441
SELECT * FROM federated.t1 WHERE bincol= 0x66;
--#
-- source: suite/federated/t/federated.test:442
SELECT * FROM federated.t1 WHERE bincol= 0x67;
--#
-- source: suite/federated/t/federated.test:443
SELECT * FROM federated.t1 WHERE bincol= 'g';
--#
-- source: suite/federated/t/federated.test:444
SELECT * FROM federated.t1 WHERE floatval=11.11;
--#
-- source: suite/federated/t/federated.test:445
SELECT * FROM federated.t1 WHERE name='third';
--#
-- source: suite/federated/t/federated.test:447
SELECT * FROM federated.t1 WHERE other=2222;
--#
-- source: suite/federated/t/federated.test:448
SELECT * FROM federated.t1 WHERE name='third' and other=2222;
--#
-- source: suite/federated/t/federated.test:453
CREATE TABLE federated.t1 (
  `id` int NOT NULL auto_increment,
  `col1` int(10) NOT NULL DEFAULT 0,
  `col2` varchar(64) NOT NULL DEFAULT '',
  `col3` int(20) NOT NULL,
  `col4` int(40) NOT NULL,
  primary key (`id`, `col1`, `col2`, `col3`, `col4`),
  key col1(col1),
  key col2(col2),
  key col3(col3),
  key col4(col4));
--#
-- source: suite/federated/t/federated.test:482
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (1, 'one One', 11, 1111);
--#
-- source: suite/federated/t/federated.test:484
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (2, 'Two two', 22, 2222);
--#
-- source: suite/federated/t/federated.test:486
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (3, 'three Three', 33, 33333);
--#
-- source: suite/federated/t/federated.test:488
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (4, 'fourfourfour', 444, 4444444);
--#
-- source: suite/federated/t/federated.test:490
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (5, 'five 5 five five 5', 5, 55555);
--#
-- source: suite/federated/t/federated.test:492
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (6, 'six six Sixsix', 6666, 6);
--#
-- source: suite/federated/t/federated.test:494
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (7, 'seven Sevenseven', 77777, 7777);
--#
-- source: suite/federated/t/federated.test:496
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (8, 'eight eight eight', 88888, 88);
--#
-- source: suite/federated/t/federated.test:498
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (9, 'nine Nine', 999999, 999999);
--#
-- source: suite/federated/t/federated.test:500
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (10, 'Tenth ten TEN', 1010101, 1010);
--#
-- source: suite/federated/t/federated.test:503
SELECT * FROM federated.t1 WHERE col2 = 'two two';
--#
-- source: suite/federated/t/federated.test:504
SELECT * FROM federated.t1 WHERE col2 = 'two Two';
--#
-- source: suite/federated/t/federated.test:505
SELECT * FROM federated.t1 WHERE id = 3;
--#
-- source: suite/federated/t/federated.test:506
SELECT * FROM federated.t1 WHERE id = 3 AND col1 = 3;
--#
-- source: suite/federated/t/federated.test:507
SELECT * FROM federated.t1 WHERE id = 4 AND col1 = 4 AND col2 = 'Two two';
--#
-- source: suite/federated/t/federated.test:508
SELECT * FROM federated.t1 WHERE id = 4 AND col1 = 4 AND col2 = 'fourfourfour';
--#
-- source: suite/federated/t/federated.test:510
SELECT * FROM federated.t1 WHERE id = 5 AND col2 = 'five 5 five five 5' 
  AND col3 = 5;
--#
-- source: suite/federated/t/federated.test:513
SELECT * FROM federated.t1 WHERE id = 5 AND col2 = 'five 5 five five 5' 
  AND col3 = 5
  AND col4 = 55555;
--#
-- source: suite/federated/t/federated.test:516
SELECT * FROM federated.t1 WHERE id = 5 
  AND col2 = 'Two two' AND col3 = 22
  AND col4 = 33;
--#
-- source: suite/federated/t/federated.test:524
SELECT * FROM federated.t1 WHERE (id = 5 AND col2 = 'five 5 five five 5')
  OR (col2 = 'three Three' AND col3 = 33);
--#
-- source: suite/federated/t/federated.test:529
SELECT * FROM federated.t1 WHERE (id = 5 AND col2 = 'Two two')
  OR (col2 = 444 AND col3 = 4444444);
--#
-- source: suite/federated/t/federated.test:533
SELECT * FROM federated.t1 WHERE id = 1 
  OR col1 = 10
  OR col2 = 'Two two' 
  OR col3 = 33
  OR col4 = 4444444;
--#
-- source: suite/federated/t/federated.test:539
SELECT * FROM federated.t1 WHERE id > 5;
--#
-- source: suite/federated/t/federated.test:541
SELECT * FROM federated.t1 WHERE id >= 5;
--#
-- source: suite/federated/t/federated.test:543
SELECT * FROM federated.t1 WHERE id < 5;
--#
-- source: suite/federated/t/federated.test:545
SELECT * FROM federated.t1 WHERE id <= 5;
--#
-- source: suite/federated/t/federated.test:547
SELECT * FROM federated.t1 WHERE id != 5;
--#
-- source: suite/federated/t/federated.test:549
SELECT * FROM federated.t1 WHERE id > 3 AND id < 7;
--#
-- source: suite/federated/t/federated.test:551
SELECT * FROM federated.t1 WHERE id > 3 AND id <= 7;
--#
-- source: suite/federated/t/federated.test:553
SELECT * FROM federated.t1 WHERE id >= 3 AND id <= 7;
--#
-- source: suite/federated/t/federated.test:554
SELECT * FROM federated.t1 WHERE id < 3 AND id <= 7;
--#
-- source: suite/federated/t/federated.test:555
SELECT * FROM federated.t1 WHERE id < 3 AND id > 7;
--#
-- source: suite/federated/t/federated.test:557
SELECT * FROM federated.t1 WHERE id < 3 OR id > 7;
--#
-- source: suite/federated/t/federated.test:558
SELECT * FROM federated.t1 WHERE col2 = 'three Three';
--#
-- source: suite/federated/t/federated.test:560
SELECT * FROM federated.t1 WHERE col2 > 'one';
--#
-- source: suite/federated/t/federated.test:562
SELECT * FROM federated.t1 WHERE col2 LIKE 's%';
--#
-- source: suite/federated/t/federated.test:563
SELECT * FROM federated.t1 WHERE col2 LIKE 'si%';
--#
-- source: suite/federated/t/federated.test:564
SELECT * FROM federated.t1 WHERE col2 LIKE 'se%';
--#
-- source: suite/federated/t/federated.test:566
SELECT * FROM federated.t1 WHERE col2 NOT LIKE 'e%';
--#
-- source: suite/federated/t/federated.test:568
SELECT * FROM federated.t1 WHERE col2 <> 'one One';
--#
-- source: suite/federated/t/federated.test:573
CREATE TABLE federated.t1 (
  `col1` varchar(8) NOT NULL DEFAULT '',
  `col2` varchar(128) NOT NULL DEFAULT '',
  `col3` varchar(20) NOT NULL DEFAULT '',
  `col4` varchar(40) NOT NULL DEFAULT '',
  primary key (`col1`, `col2`, `col3`, `col4`),
  key 3key(`col2`,`col3`,`col4`),
  key 2key (`col3`,`col4`),
  key col4(col4));
--#
-- source: suite/federated/t/federated.test:598
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES ('aaaa', 'aaaaaaaaaaaaaaaaaaa', 'ababababab', 'acacacacacacacac');
--#
-- source: suite/federated/t/federated.test:600
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES ('bbbb', 'bbbbbbbbbbbbbbbbbbb', 'bababababa', 'bcbcbcbcbcbcbcbc');
--#
-- source: suite/federated/t/federated.test:602
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES ('cccc', 'ccccccccccccccccccc', 'cacacacaca', 'cbcbcbcbcbcbcbcb');
--#
-- source: suite/federated/t/federated.test:604
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES ('dddd', 'ddddddddddddddddddd', 'dadadadada', 'dcdcdcdcdcdcdcdc');
--#
-- source: suite/federated/t/federated.test:606
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES ('eeee', 'eeeeeeeeeeeeeeeeeee', 'eaeaeaeaea', 'ecececececececec');
--#
-- source: suite/federated/t/federated.test:608
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES ('ffff', 'fffffffffffffffffff', 'fafafafafa', 'fcfcfcfcfcfcfcfc');
--#
-- source: suite/federated/t/federated.test:610
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES ('gggg', 'ggggggggggggggggggg', 'gagagagaga', 'gcgcgcgcgcgcgcgc');
--#
-- source: suite/federated/t/federated.test:612
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES ('hhhh', 'hhhhhhhhhhhhhhhhhhh', 'hahahahaha', 'hchchchchchchchc');
--#
-- source: suite/federated/t/federated.test:615
SELECT * FROM federated.t1 WHERE col1 = 'cccc';
--#
-- source: suite/federated/t/federated.test:616
SELECT * FROM federated.t1 WHERE col2 = 'eeeeeeeeeeeeeeeeeee';
--#
-- source: suite/federated/t/federated.test:617
SELECT * FROM federated.t1 WHERE col3 = 'bababababa';
--#
-- source: suite/federated/t/federated.test:618
SELECT * FROM federated.t1 WHERE col1 =  'gggg' AND col2 = 'ggggggggggggggggggg';
--#
-- source: suite/federated/t/federated.test:619
SELECT * FROM federated.t1 WHERE col1 =  'gggg' AND col3 = 'gagagagaga';
--#
-- source: suite/federated/t/federated.test:620
SELECT * FROM federated.t1 WHERE col1 =  'ffff' AND col4 = 'fcfcfcfcfcfcfcfc';
--#
-- source: suite/federated/t/federated.test:622
SELECT * FROM federated.t1 WHERE col1 >  'bbbb';
--#
-- source: suite/federated/t/federated.test:624
SELECT * FROM federated.t1 WHERE col1 >=  'bbbb';
--#
-- source: suite/federated/t/federated.test:625
SELECT * FROM federated.t1 WHERE col1 <  'bbbb';
--#
-- source: suite/federated/t/federated.test:627
SELECT * FROM federated.t1 WHERE col1 <=  'bbbb';
--#
-- source: suite/federated/t/federated.test:629
SELECT * FROM federated.t1 WHERE col1 <>  'bbbb';
--#
-- source: suite/federated/t/federated.test:630
SELECT * FROM federated.t1 WHERE col1 LIKE  'b%';
--#
-- source: suite/federated/t/federated.test:632
SELECT * FROM federated.t1 WHERE col4 LIKE  '%b%';
--#
-- source: suite/federated/t/federated.test:634
SELECT * FROM federated.t1 WHERE col1 NOT LIKE  'c%';
--#
-- source: suite/federated/t/federated.test:635
SELECT * FROM federated.t1 WHERE col4 NOT LIKE  '%c%';
--#
-- source: suite/federated/t/federated.test:638
CREATE TABLE federated.t1 (
  `col1` varchar(8) NOT NULL DEFAULT '',
  `col2` int(8) NOT NULL DEFAULT 0,
  `col3` varchar(8) NOT NULL DEFAULT '',
  primary key (`col1`, `col2`, `col3`));
--#
-- source: suite/federated/t/federated.test:656
INSERT INTO federated.t1 VALUES ('a00', '110', 'cc0');
--#
-- source: suite/federated/t/federated.test:657
INSERT INTO federated.t1 VALUES ('aaa', '111', 'ccc');
--#
-- source: suite/federated/t/federated.test:658
INSERT INTO federated.t1 VALUES ('bbb', '222', 'yyy');
--#
-- source: suite/federated/t/federated.test:659
INSERT INTO federated.t1 VALUES ('ccc', '111', 'zzz');
--#
-- source: suite/federated/t/federated.test:660
INSERT INTO federated.t1 VALUES ('ccd', '112', 'zzzz');
--#
-- source: suite/federated/t/federated.test:665
SELECT col3 FROM federated.t1 WHERE  (
(col1 = 'aaa' AND col2 >= '111') OR col1 > 'aaa') AND 
(col1 < 'ccc' OR ( col1 = 'ccc' AND col2 <= '111'));
--#
-- source: suite/federated/t/federated.test:678
CREATE TABLE federated.t1 (
    `id` int,
    `name` varchar(32),
    `floatval` float,
    `other` int)
DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:698
INSERT INTO federated.t1 values (NULL, NULL, NULL, NULL);
--#
-- source: suite/federated/t/federated.test:700
INSERT INTO federated.t1 (id) VALUES (1);
--#
-- source: suite/federated/t/federated.test:701
INSERT INTO federated.t1 (name, floatval, other)
  VALUES ('foo', 33.33333332, NULL);
--#
-- source: suite/federated/t/federated.test:703
INSERT INTO federated.t1 (name, floatval, other)
  VALUES (0, 00.3333, NULL);
--#
-- source: suite/federated/t/federated.test:707
SELECT count(*) FROM federated.t1 
WHERE id IS NULL 
AND name IS NULL 
AND floatval IS NULL
AND other IS NULL;
--#
-- source: suite/federated/t/federated.test:716
CREATE TABLE federated.t1 (
    `blurb_id` int NOT NULL DEFAULT 0,
    `blurb` text default '',
    PRIMARY KEY (blurb_id))
  DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:734
INSERT INTO federated.t1 VALUES (1, " MySQL supports a number of column types in several categories: numeric types, date and time types, and string (character) types.  This chapter first gives an overview of these column types, and then provides a more detailed description of the properties of the types in each category, and a summary of the column type storage requirements.  The overview is intentionally brief.  The more detailed descriptions should be consulted for additional information about particular column types, such as the allowable formats in which you can specify values.");
--#
-- source: suite/federated/t/federated.test:735
INSERT INTO federated.t1 VALUES (2, "All arithmetic is done using signed BIGINT or DOUBLE values, so you should not use unsigned big integers larger than 9223372036854775807 (63 bits) except with bit functions! If you do that, some of the last digits in the result may be wrong because of rounding errors when converting a BIGINT value to a DOUBLE.");
--#
-- source: suite/federated/t/federated.test:736
INSERT INTO federated.t1 VALUES (3, " A floating-point number.  p represents the precision. It can be from 0 to 24 for a single-precision floating-point number and from 25 to 53 for a double-precision floating-point number. These types are like the FLOAT and DOUBLE types described immediately following.  FLOAT(p) has the same range as the corresponding FLOAT and DOUBLE types, but the display size and number of decimals are undefined.  ");
--#
-- source: suite/federated/t/federated.test:743
CREATE TABLE federated.t1 (
    `a` int NOT NULL,
    `b` int NOT NULL,
    `c` int NOT NULL,
    PRIMARY KEY (a),key(b));
--#
-- source: suite/federated/t/federated.test:762
INSERT INTO federated.t1 VALUES (3,3,3),(1,1,1),(2,2,2),(4,4,4);
--#
-- source: suite/federated/t/federated.test:767
CREATE TABLE federated.t1 (i1 int, i2 int, i3 int, i4 int, i5 int, i6 int, i7 int, i8
int, i9 int, i10 int, i11 int, i12 int, i13 int, i14 int, i15 int, i16 int, i17
int, i18 int, i19 int, i20 int, i21 int, i22 int, i23 int, i24 int, i25 int,
i26 int, i27 int, i28 int, i29 int, i30 int, i31 int, i32 int, i33 int, i34
int, i35 int, i36 int, i37 int, i38 int, i39 int, i40 int, i41 int, i42 int,
i43 int, i44 int, i45 int, i46 int, i47 int, i48 int, i49 int, i50 int, i51
int, i52 int, i53 int, i54 int, i55 int, i56 int, i57 int, i58 int, i59 int,
i60 int, i61 int, i62 int, i63 int, i64 int, i65 int, i66 int, i67 int, i68
int, i69 int, i70 int, i71 int, i72 int, i73 int, i74 int, i75 int, i76 int,
i77 int, i78 int, i79 int, i80 int, i81 int, i82 int, i83 int, i84 int, i85
int, i86 int, i87 int, i88 int, i89 int, i90 int, i91 int, i92 int, i93 int,
i94 int, i95 int, i96 int, i97 int, i98 int, i99 int, i100 int, i101 int, i102
int, i103 int, i104 int, i105 int, i106 int, i107 int, i108 int, i109 int, i110
int, i111 int, i112 int, i113 int, i114 int, i115 int, i116 int, i117 int, i118
int, i119 int, i120 int, i121 int, i122 int, i123 int, i124 int, i125 int, i126
int, i127 int, i128 int, i129 int, i130 int, i131 int, i132 int, i133 int, i134
int, i135 int, i136 int, i137 int, i138 int, i139 int, i140 int, i141 int, i142
int, i143 int, i144 int, i145 int, i146 int, i147 int, i148 int, i149 int, i150
int, i151 int, i152 int, i153 int, i154 int, i155 int, i156 int, i157 int, i158
int, i159 int, i160 int, i161 int, i162 int, i163 int, i164 int, i165 int, i166
int, i167 int, i168 int, i169 int, i170 int, i171 int, i172 int, i173 int, i174
int, i175 int, i176 int, i177 int, i178 int, i179 int, i180 int, i181 int, i182
int, i183 int, i184 int, i185 int, i186 int, i187 int, i188 int, i189 int, i190
int, i191 int, i192 int, i193 int, i194 int, i195 int, i196 int, i197 int, i198
int, i199 int, i200 int, i201 int, i202 int, i203 int, i204 int, i205 int, i206
int, i207 int, i208 int, i209 int, i210 int, i211 int, i212 int, i213 int, i214
int, i215 int, i216 int, i217 int, i218 int, i219 int, i220 int, i221 int, i222
int, i223 int, i224 int, i225 int, i226 int, i227 int, i228 int, i229 int, i230
int, i231 int, i232 int, i233 int, i234 int, i235 int, i236 int, i237 int, i238
int, i239 int, i240 int, i241 int, i242 int, i243 int, i244 int, i245 int, i246
int, i247 int, i248 int, i249 int, i250 int, i251 int, i252 int, i253 int, i254
int, i255 int, i256 int, i257 int, i258 int, i259 int, i260 int, i261 int, i262
int, i263 int, i264 int, i265 int, i266 int, i267 int, i268 int, i269 int, i270
int, i271 int, i272 int, i273 int, i274 int, i275 int, i276 int, i277 int, i278
int, i279 int, i280 int, i281 int, i282 int, i283 int, i284 int, i285 int, i286
int, i287 int, i288 int, i289 int, i290 int, i291 int, i292 int, i293 int, i294
int, i295 int, i296 int, i297 int, i298 int, i299 int, i300 int, i301 int, i302
int, i303 int, i304 int, i305 int, i306 int, i307 int, i308 int, i309 int, i310
int, i311 int, i312 int, i313 int, i314 int, i315 int, i316 int, i317 int, i318
int, i319 int, i320 int, i321 int, i322 int, i323 int, i324 int, i325 int, i326
int, i327 int, i328 int, i329 int, i330 int, i331 int, i332 int, i333 int, i334
int, i335 int, i336 int, i337 int, i338 int, i339 int, i340 int, i341 int, i342
int, i343 int, i344 int, i345 int, i346 int, i347 int, i348 int, i349 int, i350
int, i351 int, i352 int, i353 int, i354 int, i355 int, i356 int, i357 int, i358
int, i359 int, i360 int, i361 int, i362 int, i363 int, i364 int, i365 int, i366
int, i367 int, i368 int, i369 int, i370 int, i371 int, i372 int, i373 int, i374
int, i375 int, i376 int, i377 int, i378 int, i379 int, i380 int, i381 int, i382
int, i383 int, i384 int, i385 int, i386 int, i387 int, i388 int, i389 int, i390
int, i391 int, i392 int, i393 int, i394 int, i395 int, i396 int, i397 int, i398
int, i399 int, i400 int, i401 int, i402 int, i403 int, i404 int, i405 int, i406
int, i407 int, i408 int, i409 int, i410 int, i411 int, i412 int, i413 int, i414
int, i415 int, i416 int, i417 int, i418 int, i419 int, i420 int, i421 int, i422
int, i423 int, i424 int, i425 int, i426 int, i427 int, i428 int, i429 int, i430
int, i431 int, i432 int, i433 int, i434 int, i435 int, i436 int, i437 int, i438
int, i439 int, i440 int, i441 int, i442 int, i443 int, i444 int, i445 int, i446
int, i447 int, i448 int, i449 int, i450 int, i451 int, i452 int, i453 int, i454
int, i455 int, i456 int, i457 int, i458 int, i459 int, i460 int, i461 int, i462
int, i463 int, i464 int, i465 int, i466 int, i467 int, i468 int, i469 int, i470
int, i471 int, i472 int, i473 int, i474 int, i475 int, i476 int, i477 int, i478
int, i479 int, i480 int, i481 int, i482 int, i483 int, i484 int, i485 int, i486
int, i487 int, i488 int, i489 int, i490 int, i491 int, i492 int, i493 int, i494
int, i495 int, i496 int, i497 int, i498 int, i499 int, i500 int, i501 int, i502
int, i503 int, i504 int, i505 int, i506 int, i507 int, i508 int, i509 int, i510
int, i511 int, i512 int, i513 int, i514 int, i515 int, i516 int, i517 int, i518
int, i519 int, i520 int, i521 int, i522 int, i523 int, i524 int, i525 int, i526
int, i527 int, i528 int, i529 int, i530 int, i531 int, i532 int, i533 int, i534
int, i535 int, i536 int, i537 int, i538 int, i539 int, i540 int, i541 int, i542
int, i543 int, i544 int, i545 int, i546 int, i547 int, i548 int, i549 int, i550
int, i551 int, i552 int, i553 int, i554 int, i555 int, i556 int, i557 int, i558
int, i559 int, i560 int, i561 int, i562 int, i563 int, i564 int, i565 int, i566
int, i567 int, i568 int, i569 int, i570 int, i571 int, i572 int, i573 int, i574
int, i575 int, i576 int, i577 int, i578 int, i579 int, i580 int, i581 int, i582
int, i583 int, i584 int, i585 int, i586 int, i587 int, i588 int, i589 int, i590
int, i591 int, i592 int, i593 int, i594 int, i595 int, i596 int, i597 int, i598
int, i599 int, i600 int, i601 int, i602 int, i603 int, i604 int, i605 int, i606
int, i607 int, i608 int, i609 int, i610 int, i611 int, i612 int, i613 int, i614
int, i615 int, i616 int, i617 int, i618 int, i619 int, i620 int, i621 int, i622
int, i623 int, i624 int, i625 int, i626 int, i627 int, i628 int, i629 int, i630
int, i631 int, i632 int, i633 int, i634 int, i635 int, i636 int, i637 int, i638
int, i639 int, i640 int, i641 int, i642 int, i643 int, i644 int, i645 int, i646
int, i647 int, i648 int, i649 int, i650 int, i651 int, i652 int, i653 int, i654
int, i655 int, i656 int, i657 int, i658 int, i659 int, i660 int, i661 int, i662
int, i663 int, i664 int, i665 int, i666 int, i667 int, i668 int, i669 int, i670
int, i671 int, i672 int, i673 int, i674 int, i675 int, i676 int, i677 int, i678
int, i679 int, i680 int, i681 int, i682 int, i683 int, i684 int, i685 int, i686
int, i687 int, i688 int, i689 int, i690 int, i691 int, i692 int, i693 int, i694
int, i695 int, i696 int, i697 int, i698 int, i699 int, i700 int, i701 int, i702
int, i703 int, i704 int, i705 int, i706 int, i707 int, i708 int, i709 int, i710
int, i711 int, i712 int, i713 int, i714 int, i715 int, i716 int, i717 int, i718
int, i719 int, i720 int, i721 int, i722 int, i723 int, i724 int, i725 int, i726
int, i727 int, i728 int, i729 int, i730 int, i731 int, i732 int, i733 int, i734
int, i735 int, i736 int, i737 int, i738 int, i739 int, i740 int, i741 int, i742
int, i743 int, i744 int, i745 int, i746 int, i747 int, i748 int, i749 int, i750
int, i751 int, i752 int, i753 int, i754 int, i755 int, i756 int, i757 int, i758
int, i759 int, i760 int, i761 int, i762 int, i763 int, i764 int, i765 int, i766
int, i767 int, i768 int, i769 int, i770 int, i771 int, i772 int, i773 int, i774
int, i775 int, i776 int, i777 int, i778 int, i779 int, i780 int, i781 int, i782
int, i783 int, i784 int, i785 int, i786 int, i787 int, i788 int, i789 int, i790
int, i791 int, i792 int, i793 int, i794 int, i795 int, i796 int, i797 int, i798
int, i799 int, i800 int, i801 int, i802 int, i803 int, i804 int, i805 int, i806
int, i807 int, i808 int, i809 int, i810 int, i811 int, i812 int, i813 int, i814
int, i815 int, i816 int, i817 int, i818 int, i819 int, i820 int, i821 int, i822
int, i823 int, i824 int, i825 int, i826 int, i827 int, i828 int, i829 int, i830
int, i831 int, i832 int, i833 int, i834 int, i835 int, i836 int, i837 int, i838
int, i839 int, i840 int, i841 int, i842 int, i843 int, i844 int, i845 int, i846
int, i847 int, i848 int, i849 int, i850 int, i851 int, i852 int, i853 int, i854
int, i855 int, i856 int, i857 int, i858 int, i859 int, i860 int, i861 int, i862
int, i863 int, i864 int, i865 int, i866 int, i867 int, i868 int, i869 int, i870
int, i871 int, i872 int, i873 int, i874 int, i875 int, i876 int, i877 int, i878
int, i879 int, i880 int, i881 int, i882 int, i883 int, i884 int, i885 int, i886
int, i887 int, i888 int, i889 int, i890 int, i891 int, i892 int, i893 int, i894
int, i895 int, i896 int, i897 int, i898 int, i899 int, i900 int, i901 int, i902
int, i903 int, i904 int, i905 int, i906 int, i907 int, i908 int, i909 int, i910
int, i911 int, i912 int, i913 int, i914 int, i915 int, i916 int, i917 int, i918
int, i919 int, i920 int, i921 int, i922 int, i923 int, i924 int, i925 int, i926
int, i927 int, i928 int, i929 int, i930 int, i931 int, i932 int, i933 int, i934
int, i935 int, i936 int, i937 int, i938 int, i939 int, i940 int, i941 int, i942
int, i943 int, i944 int, i945 int, i946 int, i947 int, i948 int, i949 int, i950
int, i951 int, i952 int, i953 int, i954 int, i955 int, i956 int, i957 int, i958
int, i959 int, i960 int, i961 int, i962 int, i963 int, i964 int, i965 int, i966
int, i967 int, i968 int, i969 int, i970 int, i971 int, i972 int, i973 int, i974
int, i975 int, i976 int, i977 int, i978 int, i979 int, i980 int, i981 int, i982
int, i983 int, i984 int, i985 int, i986 int, i987 int, i988 int, i989 int, i990
int, i991 int, i992 int, i993 int, i994 int, i995 int, i996 int, i997 int, i998
int, i999 int, i1000 int, b varchar(256)) 
row_format=dynamic;
--#
-- source: suite/federated/t/federated.test:899
(i1 int, i2 int, i3 int, i4 int, i5 int, i6 int, i7 int, i8
int, i9 int, i10 int, i11 int, i12 int, i13 int, i14 int, i15 int, i16 int, 
i17 int, i18 int, i19 int, i20 int, i21 int, i22 int, i23 int, i24 int, i25 int,
i26 int, i27 int, i28 int, i29 int, i30 int, i31 int, i32 int, i33 int, i34
int, i35 int, i36 int, i37 int, i38 int, i39 int, i40 int, i41 int, i42 int,
i43 int, i44 int, i45 int, i46 int, i47 int, i48 int, i49 int, i50 int, i51
int, i52 int, i53 int, i54 int, i55 int, i56 int, i57 int, i58 int, i59 int,
i60 int, i61 int, i62 int, i63 int, i64 int, i65 int, i66 int, i67 int, i68
int, i69 int, i70 int, i71 int, i72 int, i73 int, i74 int, i75 int, i76 int,
i77 int, i78 int, i79 int, i80 int, i81 int, i82 int, i83 int, i84 int, i85
int, i86 int, i87 int, i88 int, i89 int, i90 int, i91 int, i92 int, i93 int,
i94 int, i95 int, i96 int, i97 int, i98 int, i99 int, i100 int, i101 int, i102
int, i103 int, i104 int, i105 int, i106 int, i107 int, i108 int, i109 int, i110
int, i111 int, i112 int, i113 int, i114 int, i115 int, i116 int, i117 int, i118
int, i119 int, i120 int, i121 int, i122 int, i123 int, i124 int, i125 int, i126
int, i127 int, i128 int, i129 int, i130 int, i131 int, i132 int, i133 int, i134
int, i135 int, i136 int, i137 int, i138 int, i139 int, i140 int, i141 int, i142
int, i143 int, i144 int, i145 int, i146 int, i147 int, i148 int, i149 int, i150
int, i151 int, i152 int, i153 int, i154 int, i155 int, i156 int, i157 int, i158
int, i159 int, i160 int, i161 int, i162 int, i163 int, i164 int, i165 int, i166
int, i167 int, i168 int, i169 int, i170 int, i171 int, i172 int, i173 int, i174
int, i175 int, i176 int, i177 int, i178 int, i179 int, i180 int, i181 int, i182
int, i183 int, i184 int, i185 int, i186 int, i187 int, i188 int, i189 int, i190
int, i191 int, i192 int, i193 int, i194 int, i195 int, i196 int, i197 int, i198
int, i199 int, i200 int, i201 int, i202 int, i203 int, i204 int, i205 int, i206
int, i207 int, i208 int, i209 int, i210 int, i211 int, i212 int, i213 int, i214
int, i215 int, i216 int, i217 int, i218 int, i219 int, i220 int, i221 int, i222
int, i223 int, i224 int, i225 int, i226 int, i227 int, i228 int, i229 int, i230
int, i231 int, i232 int, i233 int, i234 int, i235 int, i236 int, i237 int, i238
int, i239 int, i240 int, i241 int, i242 int, i243 int, i244 int, i245 int, i246
int, i247 int, i248 int, i249 int, i250 int, i251 int, i252 int, i253 int, i254
int, i255 int, i256 int, i257 int, i258 int, i259 int, i260 int, i261 int, i262
int, i263 int, i264 int, i265 int, i266 int, i267 int, i268 int, i269 int, i270
int, i271 int, i272 int, i273 int, i274 int, i275 int, i276 int, i277 int, i278
int, i279 int, i280 int, i281 int, i282 int, i283 int, i284 int, i285 int, i286
int, i287 int, i288 int, i289 int, i290 int, i291 int, i292 int, i293 int, i294
int, i295 int, i296 int, i297 int, i298 int, i299 int, i300 int, i301 int, i302
int, i303 int, i304 int, i305 int, i306 int, i307 int, i308 int, i309 int, i310
int, i311 int, i312 int, i313 int, i314 int, i315 int, i316 int, i317 int, i318
int, i319 int, i320 int, i321 int, i322 int, i323 int, i324 int, i325 int, i326
int, i327 int, i328 int, i329 int, i330 int, i331 int, i332 int, i333 int, i334
int, i335 int, i336 int, i337 int, i338 int, i339 int, i340 int, i341 int, i342
int, i343 int, i344 int, i345 int, i346 int, i347 int, i348 int, i349 int, i350
int, i351 int, i352 int, i353 int, i354 int, i355 int, i356 int, i357 int, i358
int, i359 int, i360 int, i361 int, i362 int, i363 int, i364 int, i365 int, i366
int, i367 int, i368 int, i369 int, i370 int, i371 int, i372 int, i373 int, i374
int, i375 int, i376 int, i377 int, i378 int, i379 int, i380 int, i381 int, i382
int, i383 int, i384 int, i385 int, i386 int, i387 int, i388 int, i389 int, i390
int, i391 int, i392 int, i393 int, i394 int, i395 int, i396 int, i397 int, i398
int, i399 int, i400 int, i401 int, i402 int, i403 int, i404 int, i405 int, i406
int, i407 int, i408 int, i409 int, i410 int, i411 int, i412 int, i413 int, i414
int, i415 int, i416 int, i417 int, i418 int, i419 int, i420 int, i421 int, i422
int, i423 int, i424 int, i425 int, i426 int, i427 int, i428 int, i429 int, i430
int, i431 int, i432 int, i433 int, i434 int, i435 int, i436 int, i437 int, i438
int, i439 int, i440 int, i441 int, i442 int, i443 int, i444 int, i445 int, i446
int, i447 int, i448 int, i449 int, i450 int, i451 int, i452 int, i453 int, i454
int, i455 int, i456 int, i457 int, i458 int, i459 int, i460 int, i461 int, i462
int, i463 int, i464 int, i465 int, i466 int, i467 int, i468 int, i469 int, i470
int, i471 int, i472 int, i473 int, i474 int, i475 int, i476 int, i477 int, i478
int, i479 int, i480 int, i481 int, i482 int, i483 int, i484 int, i485 int, i486
int, i487 int, i488 int, i489 int, i490 int, i491 int, i492 int, i493 int, i494
int, i495 int, i496 int, i497 int, i498 int, i499 int, i500 int, i501 int, i502
int, i503 int, i504 int, i505 int, i506 int, i507 int, i508 int, i509 int, i510
int, i511 int, i512 int, i513 int, i514 int, i515 int, i516 int, i517 int, i518
int, i519 int, i520 int, i521 int, i522 int, i523 int, i524 int, i525 int, i526
int, i527 int, i528 int, i529 int, i530 int, i531 int, i532 int, i533 int, i534
int, i535 int, i536 int, i537 int, i538 int, i539 int, i540 int, i541 int, i542
int, i543 int, i544 int, i545 int, i546 int, i547 int, i548 int, i549 int, i550
int, i551 int, i552 int, i553 int, i554 int, i555 int, i556 int, i557 int, i558
int, i559 int, i560 int, i561 int, i562 int, i563 int, i564 int, i565 int, i566
int, i567 int, i568 int, i569 int, i570 int, i571 int, i572 int, i573 int, i574
int, i575 int, i576 int, i577 int, i578 int, i579 int, i580 int, i581 int, i582
int, i583 int, i584 int, i585 int, i586 int, i587 int, i588 int, i589 int, i590
int, i591 int, i592 int, i593 int, i594 int, i595 int, i596 int, i597 int, i598
int, i599 int, i600 int, i601 int, i602 int, i603 int, i604 int, i605 int, i606
int, i607 int, i608 int, i609 int, i610 int, i611 int, i612 int, i613 int, i614
int, i615 int, i616 int, i617 int, i618 int, i619 int, i620 int, i621 int, i622
int, i623 int, i624 int, i625 int, i626 int, i627 int, i628 int, i629 int, i630
int, i631 int, i632 int, i633 int, i634 int, i635 int, i636 int, i637 int, i638
int, i639 int, i640 int, i641 int, i642 int, i643 int, i644 int, i645 int, i646
int, i647 int, i648 int, i649 int, i650 int, i651 int, i652 int, i653 int, i654
int, i655 int, i656 int, i657 int, i658 int, i659 int, i660 int, i661 int, i662
int, i663 int, i664 int, i665 int, i666 int, i667 int, i668 int, i669 int, i670
int, i671 int, i672 int, i673 int, i674 int, i675 int, i676 int, i677 int, i678
int, i679 int, i680 int, i681 int, i682 int, i683 int, i684 int, i685 int, i686
int, i687 int, i688 int, i689 int, i690 int, i691 int, i692 int, i693 int, i694
int, i695 int, i696 int, i697 int, i698 int, i699 int, i700 int, i701 int, i702
int, i703 int, i704 int, i705 int, i706 int, i707 int, i708 int, i709 int, i710
int, i711 int, i712 int, i713 int, i714 int, i715 int, i716 int, i717 int, i718
int, i719 int, i720 int, i721 int, i722 int, i723 int, i724 int, i725 int, i726
int, i727 int, i728 int, i729 int, i730 int, i731 int, i732 int, i733 int, i734
int, i735 int, i736 int, i737 int, i738 int, i739 int, i740 int, i741 int, i742
int, i743 int, i744 int, i745 int, i746 int, i747 int, i748 int, i749 int, i750
int, i751 int, i752 int, i753 int, i754 int, i755 int, i756 int, i757 int, i758
int, i759 int, i760 int, i761 int, i762 int, i763 int, i764 int, i765 int, i766
int, i767 int, i768 int, i769 int, i770 int, i771 int, i772 int, i773 int, i774
int, i775 int, i776 int, i777 int, i778 int, i779 int, i780 int, i781 int, i782
int, i783 int, i784 int, i785 int, i786 int, i787 int, i788 int, i789 int, i790
int, i791 int, i792 int, i793 int, i794 int, i795 int, i796 int, i797 int, i798
int, i799 int, i800 int, i801 int, i802 int, i803 int, i804 int, i805 int, i806
int, i807 int, i808 int, i809 int, i810 int, i811 int, i812 int, i813 int, i814
int, i815 int, i816 int, i817 int, i818 int, i819 int, i820 int, i821 int, i822
int, i823 int, i824 int, i825 int, i826 int, i827 int, i828 int, i829 int, i830
int, i831 int, i832 int, i833 int, i834 int, i835 int, i836 int, i837 int, i838
int, i839 int, i840 int, i841 int, i842 int, i843 int, i844 int, i845 int, i846
int, i847 int, i848 int, i849 int, i850 int, i851 int, i852 int, i853 int, i854
int, i855 int, i856 int, i857 int, i858 int, i859 int, i860 int, i861 int, i862
int, i863 int, i864 int, i865 int, i866 int, i867 int, i868 int, i869 int, i870
int, i871 int, i872 int, i873 int, i874 int, i875 int, i876 int, i877 int, i878
int, i879 int, i880 int, i881 int, i882 int, i883 int, i884 int, i885 int, i886
int, i887 int, i888 int, i889 int, i890 int, i891 int, i892 int, i893 int, i894
int, i895 int, i896 int, i897 int, i898 int, i899 int, i900 int, i901 int, i902
int, i903 int, i904 int, i905 int, i906 int, i907 int, i908 int, i909 int, i910
int, i911 int, i912 int, i913 int, i914 int, i915 int, i916 int, i917 int, i918
int, i919 int, i920 int, i921 int, i922 int, i923 int, i924 int, i925 int, i926
int, i927 int, i928 int, i929 int, i930 int, i931 int, i932 int, i933 int, i934
int, i935 int, i936 int, i937 int, i938 int, i939 int, i940 int, i941 int, i942
int, i943 int, i944 int, i945 int, i946 int, i947 int, i948 int, i949 int, i950
int, i951 int, i952 int, i953 int, i954 int, i955 int, i956 int, i957 int, i958
int, i959 int, i960 int, i961 int, i962 int, i963 int, i964 int, i965 int, i966
int, i967 int, i968 int, i969 int, i970 int, i971 int, i972 int, i973 int, i974
int, i975 int, i976 int, i977 int, i978 int, i979 int, i980 int, i981 int, i982
int, i983 int, i984 int, i985 int, i986 int, i987 int, i988 int, i989 int, i990
int, i991 int, i992 int, i993 int, i994 int, i995 int, i996 int, i997 int, i998
int, i999 int, i1000 int, b varchar(256))
row_format=dynamic
ENGINE="FEDERATED"
DEFAULT CHARSET=latin1
CONNECTION='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/t1';
--#
-- source: suite/federated/t/federated.test:1029
INSERT INTO federated.t1
values (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, "PatrickG");
--#
-- source: suite/federated/t/federated.test:1069
UPDATE federated.t1 SET b=repeat('a',256);
--#
-- source: suite/federated/t/federated.test:1070
UPDATE federated.t1 SET i1=0, i2=0, i3=0, i4=0, i5=0, i6=0, i7=0, i8=0, i9=0, i10=0;
--#
-- source: suite/federated/t/federated.test:1071
SELECT * FROM federated.t1 WHERE i9=0 and i10=0;
--#
-- source: suite/federated/t/federated.test:1072
UPDATE federated.t1 SET i50=20;
--#
-- source: suite/federated/t/federated.test:1074
DELETE FROM federated.t1 WHERE i51=20;
--#
-- source: suite/federated/t/federated.test:1076
DELETE FROM federated.t1 WHERE i50=20;
--#
-- source: suite/federated/t/federated.test:1081
CREATE TABLE federated.t1 (id int NOT NULL auto_increment, code char(20) NOT NULL, fileguts blob NOT NULL, creation_date datetime, entered_time datetime default '2004-04-04 04:04:04', PRIMARY KEY(id), index(code), index(fileguts(10))) DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:1087
id int NOT NULL auto_increment,
    code char(20) NOT NULL,
    fileguts blob NOT NULL,
    creation_date datetime,
    entered_time datetime default '2004-04-04 04:04:04',
    PRIMARY KEY(id),
    index(code),
    index(fileguts(10)))
  ENGINE="FEDERATED" DEFAULT CHARSET=latin1
  CONNECTION='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/t1';
--#
-- source: suite/federated/t/federated.test:1097
INSERT INTO federated.t1 (code, fileguts, creation_date) VALUES ('ASDFWERQWETWETAWETA', '*()w*09*$()*#)(*09*^90*d)(*s()d8g)(s*ned)(*)(s*d)(*hn(d*)(*sbn)D((#$*(#*%%&#&^$#&#&#&#&^&#*&*#$*&^*(&#(&Q*&&(*!&!(*&*(#&*(%&#<S-F8>*<S-F8><S-F8><S-F8>#<S-F8>#<S-F8>#<S-F8>[[', '2003-03-03 03:03:03');
--#
-- source: suite/federated/t/federated.test:1098
INSERT INTO federated.t1 (code, fileguts, creation_date) VALUES ('DEUEUEUEUEUEUEUEUEU', '*()w*09*$()*#)(*09*^90*d)(*s()d8g)(s*ned)(*)(s*d)(*hn(d*)(*sbn)D((#$*(#*%%&#&^$#&#&#&#&^&#*&*#$*&^*(&#(&Q*&&(*!&!(*&*(#&*(%&#<S-F8>*<S-F8><S-F8><S-F8>#<S-F8>#<S-F8>#<S-F8>[[', '2004-04-04 04:04:04');
--#
-- source: suite/federated/t/federated.test:1099
INSERT INTO federated.t1 (code, fileguts, creation_date) VALUES ('DEUEUEUEUEUEUEUEUEU', 'jimbob', '2004-04-04 04:04:04');
--#
-- source: suite/federated/t/federated.test:1103
SELECT * FROM federated.t1 WHERE fileguts = 'jimbob';
--#
-- source: suite/federated/t/federated.test:1108
CREATE TABLE federated.t1 (`a` BLOB);
--#
-- source: suite/federated/t/federated.test:1118
INSERT INTO federated.t1 VALUES (0x00);
--#
-- source: suite/federated/t/federated.test:1119
INSERT INTO federated.t1 VALUES (0x0001);
--#
-- source: suite/federated/t/federated.test:1120
INSERT INTO federated.t1 VALUES (0x0100);
--#
-- source: suite/federated/t/federated.test:1122
SELECT HEX(a) FROM federated.t1;
--#
-- source: suite/federated/t/federated.test:1161
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL auto_increment,
    `country_id` int(20) NOT NULL DEFAULT 0,
    `name` varchar(32),
    `other` varchar(20),
    PRIMARY KEY  (`id`),
    key (country_id));
--#
-- source: suite/federated/t/federated.test:1170
DROP TABLE IF EXISTS federated.countries;
--#
-- source: suite/federated/t/federated.test:1171
CREATE TABLE federated.countries (
    `id` int(20) NOT NULL auto_increment,
    `country` varchar(32),
    PRIMARY KEY (id));
--#
-- source: suite/federated/t/federated.test:1175
INSERT INTO federated.countries (country) VALUES ('India');
--#
-- source: suite/federated/t/federated.test:1176
INSERT INTO federated.countries (country) VALUES ('Germany');
--#
-- source: suite/federated/t/federated.test:1177
INSERT INTO federated.countries (country) VALUES ('Italy');
--#
-- source: suite/federated/t/federated.test:1178
INSERT INTO federated.countries (country) VALUES ('Finland');
--#
-- source: suite/federated/t/federated.test:1179
INSERT INTO federated.countries (country) VALUES ('Ukraine');
--#
-- source: suite/federated/t/federated.test:1193
INSERT INTO federated.t1 (name, country_id, other) VALUES ('Kumar', 1, 11111);
--#
-- source: suite/federated/t/federated.test:1194
INSERT INTO federated.t1 (name, country_id, other) VALUES ('Lenz', 2, 22222);
--#
-- source: suite/federated/t/federated.test:1195
INSERT INTO federated.t1 (name, country_id, other) VALUES ('Marizio', 3, 33333);
--#
-- source: suite/federated/t/federated.test:1196
INSERT INTO federated.t1 (name, country_id, other) VALUES ('Monty', 4, 33333);
--#
-- source: suite/federated/t/federated.test:1197
INSERT INTO federated.t1 (name, country_id, other) VALUES ('Sanja', 5, 33333);
--#
-- source: suite/federated/t/federated.test:1201
SELECT federated.t1.name AS name, federated.t1.country_id AS country_id,
federated.t1.other AS other, federated.countries.country AS country 
FROM federated.t1, federated.countries WHERE
federated.t1.country_id = federated.countries.id;
--#
-- source: suite/federated/t/federated.test:1206
SELECT federated.t1.name AS name, federated.t1.country_id AS country_id,
federated.t1.other AS other, federated.countries.country AS country
FROM federated.t1 INNER JOIN federated.countries ON
federated.t1.country_id = federated.countries.id;
--#
-- source: suite/federated/t/federated.test:1211
SELECT federated.t1.name AS name, federated.t1.country_id AS country_id,
federated.t1.other AS other, federated.countries.country AS country
FROM federated.t1 INNER JOIN federated.countries ON
federated.t1.country_id = federated.countries.id
WHERE federated.t1.name = 'Monty';
--#
-- source: suite/federated/t/federated.test:1234
DROP TABLE federated.countries;
--#
-- source: suite/federated/t/federated.test:1237
OPTIMIZE TABLE federated.t1;
--#
-- source: suite/federated/t/federated.test:1238
REPAIR TABLE federated.t1;
--#
-- source: suite/federated/t/federated.test:1239
REPAIR TABLE federated.t1 QUICK;
--#
-- source: suite/federated/t/federated.test:1240
REPAIR TABLE federated.t1 EXTENDED;
--#
-- source: suite/federated/t/federated.test:1241
REPAIR TABLE federated.t1 USE_FRM;
--#
-- source: suite/federated/t/federated.test:1248
DROP TABLE IF EXISTS federated.normal_table;
--#
-- source: suite/federated/t/federated.test:1251
CREATE TABLE federated.normal_table (
  `id` int(4) NOT NULL,
  `name` varchar(10) default NULL
  ) DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:1258
DROP TABLE IF EXISTS federated.alter_me;
--#
-- source: suite/federated/t/federated.test:1269
INSERT INTO federated.alter_me (id, name) VALUES (1, 'Monty');
--#
-- source: suite/federated/t/federated.test:1270
INSERT INTO federated.alter_me (id, name) VALUES (2, 'David');
--#
-- source: suite/federated/t/federated.test:1272
SELECT * FROM federated.alter_me;
--#
-- source: suite/federated/t/federated.test:1275
ALTER TABLE federated.alter_me MODIFY COLUMN id int(16) NOT NULL;
--#
-- source: suite/federated/t/federated.test:1279
DROP TABLE federated.alter_me;
--#
-- source: suite/federated/t/federated.test:1281
DROP TABLE federated.normal_table;
--#
-- source: suite/federated/t/federated.test:1291
CREATE TABLE federated.t1 (
  `bitty` bit(3)
) DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:1307
INSERT INTO federated.t1 VALUES (b'001');
--#
-- source: suite/federated/t/federated.test:1308
INSERT INTO federated.t1 VALUES (b'010');
--#
-- source: suite/federated/t/federated.test:1309
INSERT INTO federated.t1 VALUES (b'011');
--#
-- source: suite/federated/t/federated.test:1310
INSERT INTO federated.t1 VALUES (b'100');
--#
-- source: suite/federated/t/federated.test:1311
INSERT INTO federated.t1 VALUES (b'101');
--#
-- source: suite/federated/t/federated.test:1312
INSERT INTO federated.t1 VALUES (b'110');
--#
-- source: suite/federated/t/federated.test:1313
INSERT INTO federated.t1 VALUES (b'111');
--#
-- source: suite/federated/t/federated.test:1314
select * FROM federated.t1;
--#
-- source: suite/federated/t/federated.test:1315
drop table federated.t1;
--#
-- source: suite/federated/t/federated.test:1325
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL auto_increment,
    PRIMARY KEY  (`id`));
--#
-- source: suite/federated/t/federated.test:1363
DROP TABLE IF EXISTS federated.bug_17377_table;
--#
-- source: suite/federated/t/federated.test:1366
CREATE TABLE federated.bug_17377_table (
`fld_cid` bigint(20) NOT NULL auto_increment,
`fld_name` varchar(255) NOT NULL default '',
`fld_parentid` bigint(20) NOT NULL default '0',
`fld_delt` int(1) NOT NULL default '0',
PRIMARY KEY (`fld_cid`),
KEY `fld_parentid` (`fld_parentid`),
KEY `fld_delt` (`fld_delt`),
KEY `fld_cid` (`fld_cid`)
) ENGINE=MyISAM;
--#
-- source: suite/federated/t/federated.test:1378
insert into federated.bug_17377_table( fld_name )
values
("Mats"), ("Sivert"), ("Sigvard"), ("Torgny"), ("Torkel");
--#
-- source: suite/federated/t/federated.test:1401
select * from federated.t1 where fld_parentid=0 and fld_delt=0
order by fld_name;
--#
-- source: suite/federated/t/federated.test:1405
select * from federated.t1 where fld_parentid=0 and fld_delt=0;
--#
-- source: suite/federated/t/federated.test:1409
DROP TABLE federated.bug_17377_table;
--#
-- source: suite/federated/t/federated.test:1418
create table federated.t1 (i1 int, i2 int, i3 int);
--#
-- source: suite/federated/t/federated.test:1419
create table federated.t2 (id int, c1 varchar(20), c2 varchar(20));
--#
-- source: suite/federated/t/federated.test:1423
insert into federated.t1 values (1,5,10),(3,7,12),(4,5,2),(9,10,15),(2,2,2);
--#
-- source: suite/federated/t/federated.test:1424
insert into federated.t2 values (9,"abc","def"),(5,"opq","lmn"),(2,"test t","t test");
--#
-- source: suite/federated/t/federated.test:1425
select * from federated.t1 order by i1;
--#
-- source: suite/federated/t/federated.test:1426
select * from federated.t2;
--#
-- source: suite/federated/t/federated.test:1427
update federated.t1,federated.t2 set t1.i2=15, t2.c2="ppc" where t1.i1=t2.id;
--#
-- source: suite/federated/t/federated.test:1429
select * from federated.t2 order by id;
--#
-- source: suite/federated/t/federated.test:1433
drop table federated.t1, federated.t2;
--#
-- source: suite/federated/t/federated.test:1441
create table federated.t1 (i1 int, i2 int, i3 int, primary key (i1));
--#
-- source: suite/federated/t/federated.test:1442
create table federated.t2 (id int, c1 varchar(20), c2 varchar(20), primary key (id));
--#
-- source: suite/federated/t/federated.test:1467
DROP TABLE IF EXISTS federated.test;
--#
-- source: suite/federated/t/federated.test:1469
CREATE TABLE federated.test (
    `id` int(11) NOT NULL,
    `val1` varchar(255) NOT NULL,
    `val2` varchar(255) NOT NULL,
    PRIMARY KEY  (`id`)
    ) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:1478
DROP TABLE IF EXISTS federated.test_local;
--#
-- source: suite/federated/t/federated.test:1479
DROP TABLE IF EXISTS federated.test_remote;
--#
-- source: suite/federated/t/federated.test:1481
CREATE TABLE federated.test_local (
  `id` int(11) NOT NULL,
  `val1` varchar(255) NOT NULL,
  `val2` varchar(255) NOT NULL,
  PRIMARY KEY  (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:1488
INSERT INTO federated.test_local VALUES (1, 'foo', 'bar'),
(2, 'bar', 'foo');
--#
-- source: suite/federated/t/federated.test:1500
insert into federated.test_remote select * from federated.test_local;
--#
-- source: suite/federated/t/federated.test:1502
select * from federated.test_remote;
--#
-- source: suite/federated/t/federated.test:1504
delete from federated.test_remote where id in (1,2);
--#
-- source: suite/federated/t/federated.test:1510
DROP TABLE federated.test_local;
--#
-- source: suite/federated/t/federated.test:1511
DROP TABLE federated.test_remote;
--#
-- source: suite/federated/t/federated.test:1515
DROP TABLE federated.test;
--#
-- source: suite/federated/t/federated.test:1531
drop table if exists federated.t1;
--#
-- source: suite/federated/t/federated.test:1533
create table federated.t1 (a int, b int, c int);
--#
-- source: suite/federated/t/federated.test:1537
drop table if exists federated.t2;
--#
-- source: suite/federated/t/federated.test:1541
create trigger federated.t1_bi before insert on federated.t1 for each row set new.c= new.a * new.b;
--#
-- source: suite/federated/t/federated.test:1542
create table federated.t2 (a int, b int);
--#
-- source: suite/federated/t/federated.test:1543
insert into federated.t2 values (13, 17), (19, 23);
--#
-- source: suite/federated/t/federated.test:1546
insert into federated.t1 (a, b) values (1, 2), (3, 5), (7, 11);
--#
-- source: suite/federated/t/federated.test:1547
select * from federated.t1 order by a;
--#
-- source: suite/federated/t/federated.test:1548
delete from federated.t1;
--#
-- source: suite/federated/t/federated.test:1550
insert into federated.t1 (a, b) select * from federated.t2;
--#
-- source: suite/federated/t/federated.test:1616
create table t1 (id int not null auto_increment primary key, val int);
--#
-- source: suite/federated/t/federated.test:1620
(id int not null auto_increment primary key, val int) engine=federated
  connection='mysql://root@127.0.0.1:$SLAVE_MYPORT/test/t1';
--#
-- source: suite/federated/t/federated.test:1622
insert into t1 values (1,0),(2,0);
--#
-- source: suite/federated/t/federated.test:1623
update t1 set val = NULL where id = 1;
--#
-- source: suite/federated/t/federated.test:1635
create table t1 (a longblob not null);
--#
-- source: suite/federated/t/federated.test:1639
(a longblob not null) engine=federated
  connection='mysql://root@127.0.0.1:$SLAVE_MYPORT/test/t1';
--#
-- source: suite/federated/t/federated.test:1641
insert into t1 values (repeat('a',5000));
--#
-- source: suite/federated/t/federated.test:1656
CREATE TABLE federated.test (
  `i` int(11) NOT NULL,
  `j` int(11) NOT NULL,
  `c` varchar(30) default NULL,
  PRIMARY KEY  (`i`,`j`),
  UNIQUE KEY `i` (`i`,`c`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:1667
DROP TABLE IF EXISTS federated.test1;
--#
-- source: suite/federated/t/federated.test:1668
DROP TABLE IF EXISTS federated.test2;
--#
-- source: suite/federated/t/federated.test:1673
i int not null,
        j int not null,
        c varchar(30),
        primary key (i,j),
        unique key (i, c))
engine = federated
connection='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/test';
--#
-- source: suite/federated/t/federated.test:1683
i int default null,
        j int not null,
        c varchar(30),
        key (i))
engine = federated
connection='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/test';
--#
-- source: suite/federated/t/federated.test:1689
drop table federated.test1, federated.test2;
--#
-- source: suite/federated/t/federated.test:1692
drop table federated.test;
--#
-- source: suite/federated/t/federated.test:1699
create table federated.t1 (a varchar(64)) DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/federated/t/federated.test:1701
insert into federated.t1 values (0x6DC3A56E6164);
--#
-- source: suite/federated/t/federated.test:1702
select hex(a) from federated.t1;
--#
-- source: suite/federated/t/federated.test:1707
ENGINE=FEDERATED 
connection='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/t1'
DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/federated/t/federated.test:1712
insert into federated.t1 values (0xC3A4C3B6C3BCC39F);
--#
-- source: suite/federated/t/federated.test:1713
insert into federated.t1 values (0xD18DD184D184D0B5D0BAD182D0B8D0B2D0BDD183D18E);
--#
-- source: suite/federated/t/federated.test:1730
CREATE TABLE federated.t1 (
    categoryId int(11) NOT NULL AUTO_INCREMENT,
    domainId varchar(745) NOT NULL DEFAULT '',
    categoryName varchar(255) NOT NULL DEFAULT '',
    PRIMARY KEY (categoryId),
    UNIQUE KEY idx_unique_category_categoryName (domainId, categoryName),
    KEY idx_category_domainId (domainId)
  ) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:1742
categoryId int(11) NOT NULL AUTO_INCREMENT,
    domainId varchar(745) NOT NULL DEFAULT '',
    categoryName varchar(255) NOT NULL DEFAULT '',
    PRIMARY KEY (categoryId),
    UNIQUE KEY idx_unique_category_categoryName (domainId, categoryName),
    KEY idx_category_domainId (domainId)
  ) ENGINE=FEDERATED DEFAULT CHARSET=latin1
  CONNECTION='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/t1';
--#
-- source: suite/federated/t/federated.test:1752
insert into federated.t1 (domainId, categoryName) values ( '1231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231  300', '1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345  250');
--#
-- source: suite/federated/t/federated.test:1753
insert into federated.t1 (domainId, categoryName) values ( '12312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312  301', '12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456  250');
--#
-- source: suite/federated/t/federated.test:1754
insert into federated.t1 (domainId, categoryName) values ('a', 'b');
--#
-- source: suite/federated/t/federated.test:1756
select categoryId from federated.t1 order by domainId, categoryName;
--#
-- source: suite/federated/t/federated.test:1757
select categoryId from federated.t1 where domainId='a' and categoryName='b' order by categoryId;
--#
-- source: suite/federated/t/federated.test:1759
select categoryId from federated.t1 where domainId<>'a' and categoryName<>'b' order by categoryId;
--#
-- source: suite/federated/t/federated.test:1770
create table federated.t1 (a int primary key, b varchar(64))
  DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/federated/t/federated.test:1779
insert ignore into federated.t1 values (1,"Larry"), (2,"Curly"), (1,"Moe");
--#
-- source: suite/federated/t/federated.test:1780
select * from federated.t1;
--#
-- source: suite/federated/t/federated.test:1782
truncate federated.t1;
--#
-- source: suite/federated/t/federated.test:1783
replace into federated.t1 values (1,"Larry"), (2,"Curly"), (1,"Moe");
--#
-- source: suite/federated/t/federated.test:1786
update ignore federated.t1 set a=a+1;
--#
-- source: suite/federated/t/federated.test:1810
insert into federated.t1 values (1,"Larry"), (2,"Curly"), (1,"Moe")
on duplicate key update a=a+100;
--#
-- source: suite/federated/t/federated.test:1824
create table federated.t1 (a int primary key);
--#
-- source: suite/federated/t/federated.test:1827
ENGINE=FEDERATED
  connection='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/t1';
--#
-- source: suite/federated/t/federated.test:1829
insert into federated.t1 (a) values (1);
--#
-- source: suite/federated/t/federated.test:1837
CREATE TABLE federated.t1 (a INT PRIMARY KEY) DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/federated/t/federated.test:1841
ENGINE=FEDERATED
  CONNECTION='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/t1'
  DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/federated/t/federated.test:1845
SELECT transactions FROM information_schema.engines WHERE engine="FEDERATED";
--#
-- source: suite/federated/t/federated.test:1846
INSERT INTO federated.t1 VALUES (1);
--#
-- source: suite/federated/t/federated.test:1848
INSERT INTO federated.t1 VALUES (2);
--#
-- source: suite/federated/t/federated.test:1861
create table t1 (a varchar(256));
--#
-- source: suite/federated/t/federated.test:1870
insert into t1 values (repeat('a',200));
--#
-- source: suite/federated/t/federated.test:1878
(a varchar(256)) engine=federated
  connection='mysql://root@127.0.0.1:$SLAVE_MYPORT/test/v1';
--#
-- source: suite/federated/t/federated.test:1881
select 1 from t1 order by a;
--#
-- source: suite/federated/t/federated.test:1892
CREATE TABLE t1 (a INT, b INT, KEY(a,b));
--#
-- source: suite/federated/t/federated.test:1893
INSERT INTO t1 VALUES(NULL,1),(1,NULL),(NULL,NULL),(1,1),(2,2);
--#
-- source: suite/federated/t/federated.test:1903
SELECT * FROM t1 WHERE a IS NOT NULL;
--#
-- source: suite/federated/t/federated.test:1905
SELECT * FROM t1 WHERE a=1 AND b=1;
--#
-- source: suite/federated/t/federated.test:1908
SELECT * FROM t1 WHERE a IS NULL AND b=1;
--#
-- source: suite/federated/t/federated.test:1910
SELECT * FROM t1 WHERE a IS NOT NULL AND b=1;
--#
-- source: suite/federated/t/federated.test:1925
CREATE TABLE t1 (a INT) ENGINE=federated CONNECTION='mysql://@:://';
--#
-- source: suite/federated/t/federated.test:1934
CREATE TABLE t1 (a LONGBLOB, b LONGBLOB);
--#
-- source: suite/federated/t/federated.test:1935
INSERT INTO t1 VALUES ('aaaaaaaaaaaaaaaaaaaaaaaaaaaa', NULL);
--#
-- source: suite/federated/t/federated.test:1939
(a LONGBLOB, b LONGBLOB) ENGINE=FEDERATED
  CONNECTION='mysql://root@127.0.0.1:$SLAVE_MYPORT/test/t1';
--#
-- source: suite/federated/t/federated.test:1953
CREATE TABLE t1 (a TEXT, b TEXT, KEY(b(1)));
--#
-- source: suite/federated/t/federated.test:1954
INSERT INTO t1 VALUES (NULL, NULL), (NULL, NULL), (NULL, NULL), (NULL, NULL);
--#
-- source: suite/federated/t/federated.test:1958
(a TEXT, b TEXT, KEY(b(1))) ENGINE=FEDERATED
  CONNECTION='mysql://root@127.0.0.1:$SLAVE_MYPORT/test/t1';
--#
-- source: suite/federated/t/federated.test:1960
SELECT t1.a FROM t1, t1 as t2 WHERE t2.b NOT LIKE t1.b;
--#
-- source: suite/federated/t/federated.test:1971
CREATE TABLE t1(id VARCHAR(20) NOT NULL, PRIMARY KEY(id));
--#
-- source: suite/federated/t/federated.test:1972
INSERT INTO  t1 VALUES ('text1'),('text2'),('text3'),('text4');
--#
-- source: suite/federated/t/federated.test:2001
CREATE TABLE federated.t1(a TEXT);
--#
-- source: suite/federated/t/federated.test:2002
INSERT INTO federated.t1 VALUES('abc'), ('gh'), ('f'), ('ijk'), ('de');
--#
-- source: suite/federated/t/federated.test:2008
SELECT * FROM federated.t1 ORDER BY A;
--#
-- source: suite/federated/t/federated.test:2009
SELECT * FROM federated.t1 ORDER BY A DESC;
--#
-- source: suite/federated/t/federated.test:2025
CREATE TABLE federated.t1 (a INT PRIMARY KEY, b varchar(64)) ENGINE=InnoDB;
--#
-- source: suite/federated/t/federated.test:2029
ENGINE=FEDERATED
  connection='mysql://root@127.0.0.1:$MASTER_MYPORT/federated/t1'
  DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/federated/t/federated.test:2033
INSERT INTO federated.t1 VALUES (1,"Larry"), (2,"Curly"), (3,"Moe");
--#
-- source: suite/federated/t/federated.test:2034
CREATE TABLE federated.t1_child(a int);
--#
-- source: suite/federated/t/federated.test:2035
ALTER TABLE federated.t1_child ADD CONSTRAINT dc FOREIGN KEY (a) REFERENCES federated.t1(a);
--#
-- source: suite/federated/t/federated.test:2036
INSERT INTO federated.t1_child VALUES (1), (3);
--#
-- source: suite/federated/t/federated.test:2038
SELECT * FROM federated.t2;
--#
-- source: suite/federated/t/federated.test:2041
DELETE FROM federated.t2;
--#
-- source: suite/federated/t/federated.test:2043
TRUNCATE TABLE federated.t2;
--#
-- source: suite/federated/t/federated.test:2045
DELETE IGNORE FROM federated.t2;
--#
-- source: suite/federated/t/federated.test:2047
DELETE IGNORE FROM federated.t2 where a>1;
--#
-- source: suite/federated/t/federated.test:2049
INSERT INTO federated.t2 VALUES (2,"Curly"),(6,"James");
--#
-- source: suite/federated/t/federated.test:2055
DROP TABLE federated.t1_child;
--#
-- source: suite/federated/t/federated.test:2066
CREATE TABLE federated.parent(a INT, PRIMARY KEY(a)) ENGINE=InnoDB;
--#
-- source: suite/federated/t/federated.test:2067
CREATE TABLE federated.child(a INT, b INT, PRIMARY KEY(b),FOREIGN KEY(a) REFERENCES federated.parent(a))ENGINE=InnoDB;
--#
-- source: suite/federated/t/federated.test:2068
INSERT federated.parent VALUES (1);
--#
-- source: suite/federated/t/federated.test:2069
INSERT federated.child VALUES (1,1);
--#
-- source: suite/federated/t/federated.test:2075
FOREIGN KEY(a) REFERENCES federated.parent(a))
     ENGINE=FEDERATED
     CONNECTION='mysql://root@127.0.0.1:$MASTER_MYPORT/federated/child';
--#
-- source: suite/federated/t/federated.test:2079
SELECT * FROM federated.child;
--#
-- source: suite/federated/t/federated.test:2081
DROP PROCEDURE IF EXISTS add_child;
--#
-- source: suite/federated/t/federated_archive.test:7
DROP TABLE IF EXISTS federated.archive_table;
--#
-- source: suite/federated/t/federated_archive.test:10
CREATE TABLE federated.archive_table (
  `id` int(4) NOT NULL,
  `name` varchar(54) default NULL
  ) ENGINE=ARCHIVE DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated_archive.test:31
INSERT INTO federated.t1 (id, name) VALUES (2, 'bar');
--#
-- source: suite/federated/t/federated_archive.test:36
DELETE FROM federated.t1 WHERE id = 1;
--#
-- source: suite/federated/t/federated_archive.test:42
UPDATE federated.t1 SET name='baz' WHERE id = 1;
--#
-- source: suite/federated/t/federated_archive.test:54
DROP TABLE federated.archive_table;
--#
-- source: suite/federated/t/federated_bug_13118.test:5
DROP TABLE IF EXISTS federated.bug_13118_table;
--#
-- source: suite/federated/t/federated_bug_13118.test:8
CREATE TABLE federated.bug_13118_table (
  `foo` integer,
  `bar` integer
  );
--#
-- source: suite/federated/t/federated_bug_13118.test:26
SELECT * from federated.t1;
--#
-- source: suite/federated/t/federated_bug_13118.test:28
INSERT INTO federated.t1 VALUES (1,1);
--#
-- source: suite/federated/t/federated_bug_13118.test:37
DROP TABLE federated.bug_13118_table;
--#
-- source: suite/federated/t/federated_bug_25714.test:23
CREATE TABLE federated.t1 (
    `id` int auto_increment primary key, 
	`value` int
    ) ENGINE=MyISAM;
--#
-- source: suite/federated/t/federated_bug_25714.test:27
INSERT INTO federated.t1 SET value=1;
--#
-- source: suite/federated/t/federated_bug_25714.test:28
INSERT INTO federated.t1 SET value=2;
--#
-- source: suite/federated/t/federated_bug_25714.test:45
INSERT INTO federated.t1 SET value=4;
--#
-- source: suite/federated/t/federated_bug_33500956.test:17
CREATE TABLE federated.t1 (
  a int
  );
--#
-- source: suite/federated/t/federated_bug_33500956.test:30
a int
    ) ENGINE="FEDERATED"
    CONNECTION='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/t1';
--#
-- source: suite/federated/t/federated_bug_33500956.test:35
SET @debug_master_save= @@GLOBAL.DEBUG;
--#
-- source: suite/federated/t/federated_bug_33962357.test:19
INSERT INTO federated.t1 (a) VALUES (42);
--#
-- source: suite/federated/t/federated_bug_33962357.test:46
a int
    ) ENGINE="FEDERATED"
    CONNECTION='fedlink/t1';
--#
-- source: suite/federated/t/federated_bug_35333.test:15
CREATE DATABASE IF NOT EXISTS realdb;
--#
-- source: suite/federated/t/federated_bug_35333.test:17
DROP TABLE IF EXISTS realdb.t0;
--#
-- source: suite/federated/t/federated_bug_35333.test:18
DROP TABLE IF EXISTS federated.t0;
--#
-- source: suite/federated/t/federated_bug_35333.test:24
CREATE TABLE realdb.t0 (a text, b text) ENGINE=MYISAM;
--#
-- source: suite/federated/t/federated_bug_35333.test:29
CREATE TABLE federated.t0 (a text, b text) ENGINE=FEDERATED
    CONNECTION='mysql://root@127.0.0.1:63333/realdb/t0';
--#
-- source: suite/federated/t/federated_bug_35333.test:40
SELECT TABLE_SCHEMA, TABLE_NAME, TABLE_TYPE, ENGINE, ROW_FORMAT, TABLE_ROWS, DATA_LENGTH, TABLE_COMMENT
  FROM INFORMATION_SCHEMA.TABLES
  WHERE TABLE_SCHEMA = 'realdb' OR TABLE_SCHEMA = 'federated'
  ORDER BY TABLE_SCHEMA, TABLE_NAME;
--#
-- source: suite/federated/t/federated_bug_35333.test:52
USE realdb;
--#
-- source: suite/federated/t/federated_bug_35333.test:64
SELECT TABLE_SCHEMA, TABLE_NAME, TABLE_TYPE, ENGINE, ROW_FORMAT, TABLE_ROWS, DATA_LENGTH, TABLE_COMMENT
       FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 't1';
--#
-- source: suite/federated/t/federated_bug_35333.test:74
DROP DATABASE realdb;
--#
-- source: suite/federated/t/federated_connection_attrs.test:9
CREATE TABLE federated.t1 (a int, b int) DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated_connection_attrs.test:10
INSERT INTO federated.t1 VALUES (1,1),(2,2);
--#
-- source: suite/federated/t/federated_connection_attrs.test:15
ENGINE="FEDERATED" DEFAULT CHARSET=latin1
  CONNECTION='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/t1';
--#
-- source: suite/federated/t/federated_connection_attrs.test:18
SELECT * FROM federated.t1 ORDER BY a;
--#
-- source: suite/federated/t/federated_connection_attrs.test:22
SELECT COUNT(*) FROM performance_schema.session_account_connect_attrs
   WHERE ATTR_NAME='program_name' AND ATTR_VALUE='mysqld';
--#
-- source: suite/federated/t/federated_get_table_share.test:29
CREATE DATABASE new_federated;
--#
-- source: suite/federated/t/federated_get_table_share.test:30
CREATE TABLE federated.ta (pk integer primary key);
--#
-- source: suite/federated/t/federated_get_table_share.test:31
CREATE TABLE federated.tb (pk integer primary key);
--#
-- source: suite/federated/t/federated_get_table_share.test:32
CREATE TABLE new_federated.ta (pk integer primary key);
--#
-- source: suite/federated/t/federated_get_table_share.test:33
CREATE TABLE new_federated.tb (pk integer primary key);
--#
-- source: suite/federated/t/federated_get_table_share.test:41
CREATE TABLE federated.ta (pk integer primary key)
  ENGINE= FEDERATED CONNECTION= 's';
--#
-- source: suite/federated/t/federated_get_table_share.test:43
CREATE TABLE federated.tb (pk integer primary key)
  ENGINE= FEDERATED CONNECTION= 's';
--#
-- source: suite/federated/t/federated_get_table_share.test:50
SELECT * from mysql.servers;
--#
-- source: suite/federated/t/federated_get_table_share.test:51
INSERT INTO federated.ta VALUES(0);
--#
-- source: suite/federated/t/federated_get_table_share.test:52
SELECT * from federated.ta;
--#
-- source: suite/federated/t/federated_get_table_share.test:53
SHOW OPEN TABLES IN federated;
--#
-- source: suite/federated/t/federated_get_table_share.test:58
SET DEBUG_SYNC= 'get_share_before_open SIGNAL open_master WAIT_FOR cont_master';
--#
-- source: suite/federated/t/federated_get_table_share.test:68
SET DEBUG_SYNC= 'now WAIT_FOR open_master';
--#
-- source: suite/federated/t/federated_get_table_share.test:76
SET DEBUG_SYNC= 'now SIGNAL cont_master';
--#
-- source: suite/federated/t/federated_get_table_share.test:89
SELECT * from federated.tb;
--#
-- source: suite/federated/t/federated_get_table_share.test:143
DROP TABLE federated.ta, federated.tb;
--#
-- source: suite/federated/t/federated_get_table_share.test:144
DROP TABLE new_federated.ta, new_federated.tb;
--#
-- source: suite/federated/t/federated_get_table_share.test:145
DROP DATABASE new_federated;
--#
-- source: suite/federated/t/federated_innodb.test:10
create table federated.t1 (a int primary key, b varchar(64))
  engine=myisam;
--#
-- source: suite/federated/t/federated_innodb.test:15
engine=federated
  connection='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/t1';
--#
-- source: suite/federated/t/federated_innodb.test:19
insert into federated.t1 values (1,"Larry"), (2,"Curly"), (1,"Moe");
--#
-- source: suite/federated/t/federated_innodb.test:24
alter table federated.t1 engine=innodb;
--#
-- source: suite/federated/t/federated_plugin.test:13
CREATE TABLE t1(a int) ENGINE=FEDERATED
  CONNECTION='mysql://root@localhost:$MASTER_MYPORT/test/t2';
--#
-- source: suite/federated/t/federated_server.test:8
create database first_db;
--#
-- source: suite/federated/t/federated_server.test:9
create database second_db;
--#
-- source: suite/federated/t/federated_server.test:11
use first_db;
--#
-- source: suite/federated/t/federated_server.test:13
DROP TABLE IF EXISTS first_db.t1;
--#
-- source: suite/federated/t/federated_server.test:14
CREATE TABLE first_db.t1 (
    `id` int(20) NOT NULL,
    `name` varchar(64) NOT NULL default ''
    )
  DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated_server.test:20
DROP TABLE IF EXISTS first_db.t2;
--#
-- source: suite/federated/t/federated_server.test:21
CREATE TABLE first_db.t2 (
    `id` int(20) NOT NULL,
    `name` varchar(64) NOT NULL default ''
    )
  DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated_server.test:27
use second_db;
--#
-- source: suite/federated/t/federated_server.test:28
DROP TABLE IF EXISTS second_db.t1;
--#
-- source: suite/federated/t/federated_server.test:29
CREATE TABLE second_db.t1 (
    `id` int(20) NOT NULL,
    `name` varchar(64) NOT NULL default ''
    )
  DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated_server.test:35
DROP TABLE IF EXISTS second_db.t2;
--#
-- source: suite/federated/t/federated_server.test:36
CREATE TABLE second_db.t2 (
    `id` int(20) NOT NULL,
    `name` varchar(64) NOT NULL default ''
    )
  DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated_server.test:69
DROP TABLE IF EXISTS federated.old;
--#
-- source: suite/federated/t/federated_server.test:78
INSERT INTO federated.old (id, name) values (1, 'federated.old-> first_db.t1, url format');
--#
-- source: suite/federated/t/federated_server.test:80
SELECT * FROM federated.old;
--#
-- source: suite/federated/t/federated_server.test:82
DROP TABLE IF EXISTS federated.old2;
--#
-- source: suite/federated/t/federated_server.test:91
INSERT INTO federated.old2 (id, name) values (1, 'federated.old2-> first_db.t2, url format');
--#
-- source: suite/federated/t/federated_server.test:92
SELECT * FROM federated.old2;
--#
-- source: suite/federated/t/federated_server.test:94
DROP TABLE IF EXISTS federated.urldb2t1;
--#
-- source: suite/federated/t/federated_server.test:102
INSERT INTO federated.urldb2t1 (id, name) values (1, 'federated.urldb2t1 -> second_db.t1, url format');
--#
-- source: suite/federated/t/federated_server.test:103
SELECT * FROM federated.urldb2t1;
--#
-- source: suite/federated/t/federated_server.test:105
DROP TABLE IF EXISTS federated.urldb2t2;
--#
-- source: suite/federated/t/federated_server.test:113
INSERT INTO federated.urldb2t2 (id, name) values (1, 'federated.urldb2t2 -> second_db.t2, url format');
--#
-- source: suite/federated/t/federated_server.test:114
SELECT * FROM federated.urldb2t2;
--#
-- source: suite/federated/t/federated_server.test:117
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL,
    `name` varchar(64) NOT NULL default ''
    )
  ENGINE="FEDERATED" DEFAULT CHARSET=latin1
  CONNECTION='server_one';
--#
-- source: suite/federated/t/federated_server.test:124
INSERT INTO federated.t1 (id, name) values (1, 'server_one, new scheme, first_db.t1');
--#
-- source: suite/federated/t/federated_server.test:128
DROP TABLE IF EXISTS federated.whatever;
--#
-- source: suite/federated/t/federated_server.test:129
CREATE TABLE federated.whatever (
    `id` int(20) NOT NULL,
    `name` varchar(64) NOT NULL default ''
    )
  ENGINE="FEDERATED" DEFAULT CHARSET=latin1
  CONNECTION='server_one/t1';
--#
-- source: suite/federated/t/federated_server.test:135
INSERT INTO federated.whatever (id, name) values (1, 'server_one, new scheme, whatever, first_db.t1');
--#
-- source: suite/federated/t/federated_server.test:136
SELECT * FROM federated.whatever;
--#
-- source: suite/federated/t/federated_server.test:142
INSERT INTO federated.t1 (id, name) values (1, 'server_two, new scheme, second_db.t1');
--#
-- source: suite/federated/t/federated_server.test:145
INSERT INTO federated.whatever (id, name) values (1, 'server_two, new scheme, whatever, second_db.t1');
--#
-- source: suite/federated/t/federated_server.test:152
select * from mysql.servers order by Server_name;
--#
-- source: suite/federated/t/federated_server.test:155
drop table first_db.t1;
--#
-- source: suite/federated/t/federated_server.test:156
drop table second_db.t1;
--#
-- source: suite/federated/t/federated_server.test:157
drop database first_db;
--#
-- source: suite/federated/t/federated_server.test:158
drop database second_db;
--#
-- source: suite/federated/t/federated_server.test:166
create database db_legitimate;
--#
-- source: suite/federated/t/federated_server.test:167
create database db_bogus;
--#
-- source: suite/federated/t/federated_server.test:169
use db_legitimate;
--#
-- source: suite/federated/t/federated_server.test:170
CREATE TABLE db_legitimate.t1 (
    `id` int(20) NOT NULL,
    `name` varchar(64) NOT NULL default ''
    );
--#
-- source: suite/federated/t/federated_server.test:174
INSERT INTO db_legitimate.t1 VALUES ('1','this is legitimate');
--#
-- source: suite/federated/t/federated_server.test:176
use db_bogus;
--#
-- source: suite/federated/t/federated_server.test:177
CREATE TABLE db_bogus.t1 (
    `id` int(20) NOT NULL,
    `name` varchar(64) NOT NULL default ''
    )
  ;
--#
-- source: suite/federated/t/federated_server.test:182
INSERT INTO db_bogus.t1 VALUES ('2','this is bogus');
--#
-- source: suite/federated/t/federated_server.test:195
create user guest_select@localhost;
--#
-- source: suite/federated/t/federated_server.test:196
grant select on federated.* to guest_select@localhost;
--#
-- source: suite/federated/t/federated_server.test:198
create user guest_super@localhost;
--#
-- source: suite/federated/t/federated_server.test:199
grant select,SUPER,RELOAD on *.* to guest_super@localhost;
--#
-- source: suite/federated/t/federated_server.test:201
create user guest_usage@localhost;
--#
-- source: suite/federated/t/federated_server.test:202
grant usage on *.* to guest_usage@localhost;
--#
-- source: suite/federated/t/federated_server.test:204
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL,
    `name` varchar(64) NOT NULL default ''
    ) ENGINE = FEDERATED CONNECTION = 's1';
--#
-- source: suite/federated/t/federated_server.test:270
drop database db_legitimate;
--#
-- source: suite/federated/t/federated_server.test:271
drop database db_bogus;
--#
-- source: suite/federated/t/federated_server.test:278
drop user guest_super@localhost;
--#
-- source: suite/federated/t/federated_server.test:279
drop user guest_usage@localhost;
--#
-- source: suite/federated/t/federated_server.test:280
drop user guest_select@localhost;
--#
-- source: suite/federated/t/percona_bug1739734.test:10
CREATE DATABASE lp1739734;
--#
-- source: suite/federated/t/percona_bug1739734.test:11
use lp1739734;
--#
-- source: suite/federated/t/percona_bug1739734.test:24
CREATE TABLE remote_table (
  a INT,
  b INT,
  KEY ab (a,b),
  KEY ba (b,a)
);
--#
-- source: suite/federated/t/percona_bug1739734.test:32
CREATE TABLE local_table (
  a INT,
  b INT,
  KEY ab (a,b),
  KEY ba (b,a)
) ENGINE=federated CONNECTION='local_server/remote_table';
--#
-- source: suite/federated/t/percona_bug1739734.test:39
SELECT * FROM local_table;
--#
-- source: suite/federated/t/percona_bug1739734.test:41
SELECT * FROM local_table USE INDEX (ab)
WHERE a<1 AND b=0;
--#
-- source: suite/federated/t/percona_bug1739734.test:44
SELECT * FROM local_table USE INDEX (ba)
WHERE a<1 AND b=0;
--#
-- source: suite/federated/t/percona_bug1739734.test:47
DROP DATABASE lp1739734;
--#
-- source: suite/federated/t/telemetry_traces_server.test:38
SELECT variable_value FROM performance_schema.global_status WHERE variable_name="test_server_telemetry_traces.live_sessions";
--#
-- source: suite/funcs_1/t/charset_collation.test:19
DROP USER dbdict_test@localhost;
--#
-- source: suite/funcs_1/t/charset_collation.test:20
CREATE USER dbdict_test@localhost;
--#
-- source: suite/funcs_1/t/charset_collation.test:79
(collation_name LIKE CONCAT(character_set_name,'_general_ci')
    OR
    collation_name LIKE CONCAT(character_set_name,'_bin'));
--#
-- source: suite/funcs_1/t/innodb_views.test:15
DROP DATABASE IF EXISTS test1;
--#
-- source: suite/funcs_1/t/innodb_views.test:24
DROP TABLE test.tb2;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:22
SHOW DATABASES LIKE 'information_schema';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:37
USE information_schema;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:68
CREATE DATABASE information_schema;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:87
GRANT ALL ON *.* TO testuser1@localhost;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:115
DROP DATABASE IF EXISTS db_datadict;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:117
CREATE DATABASE db_datadict;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:130
SELECT * FROM information_schema.tables;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:135
SELECT table_name FROM information_schema.tables
WHERE table_schema = 'db_datadict';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:139
SELECT LENGTH(table_name) FROM information_schema.tables
WHERE table_schema = 'db_datadict' ORDER BY table_name;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:143
SELECT count(table_name) FROM information_schema.tables
WHERE table_schema LIKE 'db_datadic%';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:148
SELECT CAST((LENGTH(table_schema) + LENGTH(table_name)) AS DECIMAL(15,1))
FROM information_schema.tables
WHERE table_schema = 'db_datadict';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:153
SELECT table_name FROM information_schema.tables
WHERE table_name IN ('t1_first','t1_second') ORDER BY table_name LIMIT 1;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:155
SELECT table_name FROM information_schema.tables
WHERE table_name IN ('t1_first','t1_second') ORDER BY table_name LIMIT 1,1;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:159
SELECT table_name,table_schema AS my_col FROM information_schema.tables
WHERE table_name = 't1_first' AND table_schema = 'db_datadict';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:164
SELECT HIGH_PRIORITY table_name AS my_col FROM information_schema.tables
WHERE table_name = 't1_first' OR table_name = 't1_second';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:168
SELECT 1 AS my_col FROM information_schema.tables
WHERE table_name = 't1_third';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:172
SELECT table_name,table_schema INTO @table_name,@table_schema
FROM information_schema.tables
WHERE table_schema = 'db_datadict' ORDER BY table_name LIMIT 1;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:175
SELECT @table_name,@table_schema;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:193
SELECT table_name FROM information_schema.tables
WHERE table_name = 't1_first'
UNION ALL
SELECT table_name FROM information_schema.tables
WHERE table_name = 't1_second';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:201
SELECT DISTINCT table_schema FROM information_schema.tables
WHERE table_name IN (SELECT table_name FROM information_schema.tables
                     WHERE table_schema = 'db_datadict')
ORDER BY table_name;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:208
SELECT table_name FROM information_schema.tables t1
LEFT JOIN information_schema.tables t2 USING(table_name,table_schema)
WHERE t2.table_schema = 'db_datadict'
ORDER BY table_name;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:217
SELECT * FROM tables;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:241
SELECT * FROM db_datadict.t1;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:247
DROP   USER 'testuser2'@'localhost';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:248
CREATE USER 'testuser2'@'localhost';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:249
GRANT CREATE VIEW,SELECT ON db_datadict.* TO testuser1@localhost
WITH GRANT OPTION;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:251
GRANT USAGE ON db_datadict.* TO testuser2@localhost;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:257
GRANT SELECT on information_schema.* TO testuser1@localhost;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:259
GRANT CREATE VIEW ON information_schema.* TO 'u_6_401018'@'localhost';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:266
SELECT table_schema,table_name FROM information_schema.tables
WHERE table_schema = 'information_schema' AND table_name = 'TABLES';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:270
SELECT * FROM information_schema.table_privileges
WHERE table_schema = 'information_schema';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:272
SELECT * FROM information_schema.schema_privileges
WHERE table_schema = 'information_schema';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:282
CREATE VIEW db_datadict.v2 AS
SELECT TABLE_SCHEMA,TABLE_NAME,TABLE_TYPE
FROM information_schema.tables WHERE table_schema = 'db_datadict';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:285
SELECT TABLE_SCHEMA,TABLE_NAME,TABLE_TYPE
FROM db_datadict.v2;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:287
SELECT TABLE_SCHEMA,TABLE_NAME,TABLE_TYPE
FROM information_schema.tables WHERE table_schema = 'db_datadict';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:289
GRANT SELECT ON db_datadict.v2 to testuser2@localhost;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:306
DROP DATABASE db_datadict;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:335
GRANT ALTER ON information_schema.*
TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:340
GRANT ALTER ROUTINE ON information_schema.*
TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:345
GRANT CREATE ON information_schema.*
TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:350
GRANT CREATE ROUTINE ON information_schema.*
TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:355
GRANT CREATE TEMPORARY TABLES ON information_schema.*
TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:360
GRANT DELETE ON information_schema.*
TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:365
GRANT DROP ON information_schema.*
TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:370
GRANT EXECUTE ON information_schema.*
TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:375
GRANT INDEX ON information_schema.*
TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:380
GRANT INSERT ON information_schema.*
TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:385
GRANT LOCK TABLES ON information_schema.*
TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:390
GRANT UPDATE ON information_schema.*
TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:423
CREATE UNIQUE INDEX UIDX ON db_datadict.t1(f3);
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:424
CREATE PROCEDURE db_datadict.sproc1()      SELECT 'db_datadict';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:426
CREATE TRIGGER db_datadict.trig1 BEFORE INSERT ON db_datadict.t1
FOR EACH ROW SET @aux = 1;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:428
CREATE VIEW db_datadict.v1 AS SELECT * FROM db_datadict.t1;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:429
CREATE VIEW db_datadict.v2 AS SELECT * FROM information_schema.tables;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:436
GRANT ALL ON test.* TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:459
DROP PROCEDURE IF EXISTS test.p1;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:462
CREATE PROCEDURE test.p1()
INSERT INTO information_schema.tables
SELECT * FROM information_schema.tables LIMIT 1;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:466
CREATE PROCEDURE test.p1()
UPDATE information_schema.columns SET table_schema = 'garbage';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:469
CALL test.p1();
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:473
CREATE PROCEDURE test.p1()
DELETE FROM information_schema.schemata;
--#
-- source: suite/funcs_1/t/is_character_sets.test:78
INSERT INTO information_schema.character_sets
SELECT * FROM information_schema.character_sets;
--#
-- source: suite/funcs_1/t/is_character_sets.test:82
UPDATE information_schema.character_sets SET description = 'just updated';
--#
-- source: suite/funcs_1/t/is_character_sets.test:85
DELETE FROM information_schema.character_sets WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_character_sets.test:87
TRUNCATE information_schema.character_sets;
--#
-- source: suite/funcs_1/t/is_character_sets.test:90
CREATE INDEX my_idx ON information_schema.character_sets(character_set_name);
--#
-- source: suite/funcs_1/t/is_character_sets.test:93
ALTER TABLE information_schema.character_sets DROP PRIMARY KEY;
--#
-- source: suite/funcs_1/t/is_character_sets.test:95
ALTER TABLE information_schema.character_sets ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_character_sets.test:98
DROP TABLE information_schema.character_sets;
--#
-- source: suite/funcs_1/t/is_character_sets.test:101
ALTER TABLE information_schema.character_sets RENAME db_datadict.character_sets;
--#
-- source: suite/funcs_1/t/is_character_sets.test:103
ALTER TABLE information_schema.character_sets
RENAME information_schema.xcharacter_sets;
--#
-- source: suite/funcs_1/t/is_cml_innodb.test:13
SET @@session.sql_mode = 'NO_ENGINE_SUBSTITUTION';
--#
-- source: suite/funcs_1/t/is_coll_char_set_appl.test:75
INSERT INTO information_schema.collation_character_set_applicability
SELECT * FROM information_schema.collation_character_set_applicability;
--#
-- source: suite/funcs_1/t/is_coll_char_set_appl.test:79
UPDATE information_schema.collation_character_set_applicability
SET collation_name = 'big6_chinese_ci' WHERE character_set_name = 'big6';
--#
-- source: suite/funcs_1/t/is_coll_char_set_appl.test:82
UPDATE information_schema.collation_character_set_applicability
SET character_set_name = 't_4711';
--#
-- source: suite/funcs_1/t/is_coll_char_set_appl.test:86
DELETE FROM information_schema.collation_character_set_applicability;
--#
-- source: suite/funcs_1/t/is_coll_char_set_appl.test:88
TRUNCATE information_schema.collation_character_set_applicability;
--#
-- source: suite/funcs_1/t/is_coll_char_set_appl.test:91
CREATE INDEX my_idx
ON information_schema.collation_character_set_applicability(collation_name);
--#
-- source: suite/funcs_1/t/is_coll_char_set_appl.test:95
ALTER TABLE information_schema.collation_character_set_applicability ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_coll_char_set_appl.test:98
DROP TABLE information_schema.collation_character_set_applicability;
--#
-- source: suite/funcs_1/t/is_coll_char_set_appl.test:101
ALTER TABLE information_schema.collation_character_set_applicability
RENAME db_datadict.collation_character_set_applicability;
--#
-- source: suite/funcs_1/t/is_coll_char_set_appl.test:104
ALTER TABLE information_schema.collation_character_set_applicability
RENAME information_schema.xcollation_character_set_applicability;
--#
-- source: suite/funcs_1/t/is_collations.test:79
INSERT INTO information_schema.collations
SELECT * FROM information_schema.collations;
--#
-- source: suite/funcs_1/t/is_collations.test:82
INSERT INTO information_schema.collations
       (collation_name,character_set_name,id,is_default,is_compiled,sortlen)
VALUES (  'cp1251_bin',          'cp1251',50,        '',         '',0);
--#
-- source: suite/funcs_1/t/is_collations.test:87
UPDATE information_schema.collations SET description = 'just updated';
--#
-- source: suite/funcs_1/t/is_collations.test:90
DELETE FROM information_schema.collations WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_collations.test:92
TRUNCATE information_schema.collations;
--#
-- source: suite/funcs_1/t/is_collations.test:95
CREATE INDEX my_idx ON information_schema.collations(character_set_name);
--#
-- source: suite/funcs_1/t/is_collations.test:98
ALTER TABLE information_schema.collations DROP PRIMARY KEY;
--#
-- source: suite/funcs_1/t/is_collations.test:100
ALTER TABLE information_schema.collations ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_collations.test:105
DROP TABLE information_schema.collations;
--#
-- source: suite/funcs_1/t/is_collations.test:108
ALTER TABLE information_schema.collations RENAME db_datadict.collations;
--#
-- source: suite/funcs_1/t/is_collations.test:110
ALTER TABLE information_schema.collations
RENAME information_schema.xcollations;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:66
SELECT table_catalog, table_schema, table_name, column_name, privilege_type
FROM information_schema.column_privileges WHERE table_catalog IS NOT NULL;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:97
USE db_datadict;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:105
DROP   USER 'testuser3'@'localhost';
--#
-- source: suite/funcs_1/t/is_column_privileges.test:106
CREATE USER 'testuser3'@'localhost';
--#
-- source: suite/funcs_1/t/is_column_privileges.test:108
GRANT SELECT(f1, f3) ON db_datadict.t1 TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_column_privileges.test:109
GRANT INSERT(f1)     ON db_datadict.t1 TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_column_privileges.test:110
GRANT UPDATE(f2)     ON db_datadict.t1 TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_column_privileges.test:111
GRANT SELECT(f2)     ON db_datadict.t1 TO 'testuser2'@'localhost';
--#
-- source: suite/funcs_1/t/is_column_privileges.test:112
GRANT INSERT, SELECT ON db_datadict.t1 TO 'testuser3'@'localhost';
--#
-- source: suite/funcs_1/t/is_column_privileges.test:113
GRANT SELECT(f3)     ON db_datadict.t1 TO 'testuser3'@'localhost';
--#
-- source: suite/funcs_1/t/is_column_privileges.test:115
GRANT INSERT, SELECT ON db_datadict.t1 TO 'testuser3'@'localhost'
WITH GRANT OPTION;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:117
GRANT ALL            ON db_datadict.*  TO 'testuser3'@'localhost';
--#
-- source: suite/funcs_1/t/is_column_privileges.test:126
GRANT UPDATE(f3)     ON db_datadict.t1 TO 'testuser1'@'localhost'
WITH GRANT OPTION;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:146
SELECT * FROM information_schema.table_privileges
WHERE grantee LIKE '''testuser%'''
ORDER BY grantee,table_schema,table_name,privilege_type;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:149
SELECT * FROM information_schema.schema_privileges
WHERE grantee LIKE '''testuser%'''
ORDER BY grantee,table_schema,privilege_type;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:153
GRANT SELECT(f1, f3) ON db_datadict.t1 TO 'testuser2'@'localhost';
--#
-- source: suite/funcs_1/t/is_column_privileges.test:222
GRANT SELECT (f1,f3) ON db_datadict.my_table TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_column_privileges.test:233
ALTER TABLE db_datadict.my_table DROP COLUMN f3;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:234
GRANT UPDATE (f1) ON db_datadict.my_table TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_column_privileges.test:243
SELECT f1, f3 FROM db_datadict.my_table;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:247
ALTER TABLE db_datadict.my_table CHANGE COLUMN f1 my_col BIGINT;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:258
DROP TABLE db_datadict.my_table;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:269
REVOKE ALL ON db_datadict.my_table FROM 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_column_privileges.test:316
GRANT SELECT (f1) ON db_datadict.t1 TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_column_privileges.test:319
INSERT INTO information_schema.column_privileges
SELECT * FROM information_schema.column_privileges;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:323
UPDATE information_schema.column_privileges SET table_schema = 'test'
WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_column_privileges.test:327
DELETE FROM information_schema.column_privileges WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_column_privileges.test:329
TRUNCATE information_schema.column_privileges;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:332
CREATE INDEX my_idx_on_tables
ON information_schema.column_privileges(table_schema);
--#
-- source: suite/funcs_1/t/is_column_privileges.test:335
ALTER TABLE information_schema.column_privileges ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:338
DROP TABLE information_schema.column_privileges;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:341
ALTER TABLE information_schema.column_privileges
RENAME db_datadict.column_privileges;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:344
ALTER TABLE information_schema.column_privileges
RENAME information_schema.xcolumn_privileges;
--#
-- source: suite/funcs_1/t/is_column_privileges_is_mysql_test.test:32
GRANT SELECT ON db_datadict.* TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:92
SELECT table_catalog, table_schema, table_name, column_name
FROM information_schema.columns WHERE table_catalog IS NULL OR table_catalog <> 'def';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:128
ANALYZE TABLE db_datadict.t1;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:129
CREATE VIEW db_datadict.v1 AS SELECT 1 AS f1, 1 AS f2;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:130
GRANT SELECT(f1, f2) ON db_datadict.t1 TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:131
GRANT SELECT(f2)     ON db_datadict.v1 TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:138
ANALYZE TABLE db_datadict.t2;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:139
GRANT INSERT(f1, f2) ON db_datadict.t2 TO 'testuser2'@'localhost';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:201
DROP TABLE IF EXISTS test.t1_my_table;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:206
SELECT table_name FROM information_schema.columns
WHERE table_name LIKE 't1_my_table%';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:215
SELECT * FROM information_schema.columns
WHERE table_name = 't1_my_table';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:222
RENAME TABLE test.t1_my_table TO test.t1_my_tablex;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:227
SELECT table_schema,table_name FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:229
RENAME TABLE test.t1_my_tablex TO db_datadict.t1_my_tablex;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:234
SELECT table_name, column_name FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:236
ALTER TABLE db_datadict.t1_my_tablex CHANGE COLUMN f1 first_col CHAR(12);
--#
-- source: suite/funcs_1/t/is_columns_cs.test:241
SELECT table_name, column_name, character_maximum_length,
       character_octet_length, column_type
FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:245
ALTER TABLE db_datadict.t1_my_tablex
MODIFY COLUMN first_col CHAR(20);
--#
-- source: suite/funcs_1/t/is_columns_cs.test:257
ALTER TABLE db_datadict.t1_my_tablex
MODIFY COLUMN first_col VARCHAR(20);
--#
-- source: suite/funcs_1/t/is_columns_cs.test:265
SELECT table_name, column_name, column_default
FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:268
ALTER TABLE db_datadict.t1_my_tablex
MODIFY COLUMN first_col CHAR(10) DEFAULT 'hello';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:275
SELECT table_name, column_name, is_nullable
FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:278
ALTER TABLE db_datadict.t1_my_tablex
MODIFY COLUMN first_col CHAR(10) NOT NULL;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:285
SELECT table_name, column_name, collation_name
FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:295
SELECT table_name, column_name, character_maximum_length,
       character_octet_length, character_set_name
FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:299
ALTER TABLE db_datadict.t1_my_tablex
MODIFY COLUMN first_col CHAR(10) CHARACTER SET utf8mb3;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:307
SELECT table_name, column_name, column_comment
FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:310
ALTER TABLE db_datadict.t1_my_tablex
MODIFY COLUMN first_col CHAR(10) COMMENT 'Hello';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:320
ALTER TABLE db_datadict.t1_my_tablex
ADD COLUMN second_col CHAR(10);
--#
-- source: suite/funcs_1/t/is_columns_cs.test:322
SELECT table_name, column_name
FROM information_schema.columns
WHERE table_name = 't1_my_tablex'
ORDER BY table_name, column_name;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:328
SELECT table_name, column_name, ordinal_position
FROM information_schema.columns
WHERE table_name = 't1_my_tablex'
ORDER BY table_name, column_name;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:332
ALTER TABLE db_datadict.t1_my_tablex
MODIFY COLUMN second_col CHAR(10) FIRST;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:344
ALTER TABLE db_datadict.t1_my_tablex
DROP COLUMN first_col;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:351
SELECT table_name, column_name, column_key
FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:354
ALTER TABLE db_datadict.t1_my_tablex
ADD UNIQUE INDEX IDX(second_col);
--#
-- source: suite/funcs_1/t/is_columns_cs.test:364
DROP TABLE db_datadict.t1_my_tablex;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:372
CREATE VIEW test.t1_my_tablex
AS SELECT 1 AS "col1", 'A' collate latin1_german1_ci AS "col2";
--#
-- source: suite/funcs_1/t/is_columns_cs.test:375
SELECT * FROM information_schema.columns
WHERE table_name = 't1_my_tablex'
ORDER BY table_name, column_name;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:379
DROP VIEW test.t1_my_tablex;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:380
SELECT table_name FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:423
CREATE TABLE test.t1 (f1 BIGINT);
--#
-- source: suite/funcs_1/t/is_columns_cs.test:426
INSERT INTO information_schema.columns (table_schema,table_name,column_name)
VALUES('test','t1', 'f2');
--#
-- source: suite/funcs_1/t/is_columns_cs.test:429
INSERT INTO information_schema.columns (table_schema,table_name,column_name)
VALUES('test','t2', 'f1');
--#
-- source: suite/funcs_1/t/is_columns_cs.test:433
UPDATE information_schema.columns SET table_name = 't4' WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:436
DELETE FROM information_schema.columns WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:438
TRUNCATE information_schema.columns;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:441
CREATE INDEX i3 ON information_schema.columns(table_name);
--#
-- source: suite/funcs_1/t/is_columns_cs.test:444
ALTER TABLE information_schema.columns ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:447
DROP TABLE information_schema.columns;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:450
ALTER TABLE information_schema.columns RENAME db_datadict.columns;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:452
ALTER TABLE information_schema.columns RENAME information_schema.xcolumns;
--#
-- source: suite/funcs_1/t/is_engines.test:96
INSERT INTO information_schema.engines
SELECT * FROM information_schema.engines;
--#
-- source: suite/funcs_1/t/is_engines.test:100
UPDATE information_schema.engines SET engine = '1234567';
--#
-- source: suite/funcs_1/t/is_engines.test:103
DELETE FROM information_schema.engines WHERE support IN ('DEFAULT','YES');
--#
-- source: suite/funcs_1/t/is_engines.test:105
TRUNCATE information_schema.engines;
--#
-- source: suite/funcs_1/t/is_engines.test:108
CREATE INDEX my_idx_on_engines ON information_schema.engines(engine);
--#
-- source: suite/funcs_1/t/is_engines.test:111
ALTER TABLE information_schema.engines DROP PRIMARY KEY;
--#
-- source: suite/funcs_1/t/is_engines.test:113
ALTER TABLE information_schema.engines ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_engines.test:116
DROP TABLE information_schema.engines;
--#
-- source: suite/funcs_1/t/is_engines.test:119
ALTER TABLE information_schema.engines RENAME db_datadict.engines;
--#
-- source: suite/funcs_1/t/is_engines.test:121
ALTER TABLE information_schema.engines RENAME information_schema.xengines;
--#
-- source: suite/funcs_1/t/is_events.test:101
SELECT event_catalog, event_name, event_body, event_type, event_type,
       status, on_completion
FROM information_schema.events
WHERE event_catalog IS NOT NULL or
      event_body NOT IN ('SQL') or
      event_type NOT IN ('ONE TIME','RECURRING') or
      status NOT IN ('ENABLED','DISABLED','REPLICA_SIDE_DISABLED') or
      on_completion NOT IN ('PRESERVE','NOT PRESERVE');
--#
-- source: suite/funcs_1/t/is_events.test:144
INSERT INTO information_schema.events
SELECT * FROM information_schema.events;
--#
-- source: suite/funcs_1/t/is_events.test:148
UPDATE information_schema.events SET event_name = '1234567'
WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_events.test:152
DELETE FROM information_schema.events WHERE event_catalog IS NULL;
--#
-- source: suite/funcs_1/t/is_events.test:154
TRUNCATE information_schema.events;
--#
-- source: suite/funcs_1/t/is_events.test:157
CREATE INDEX my_idx_on_events ON information_schema.events(event_name);
--#
-- source: suite/funcs_1/t/is_events.test:160
ALTER TABLE information_schema.events DROP PRIMARY KEY;
--#
-- source: suite/funcs_1/t/is_events.test:162
ALTER TABLE information_schema.events ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_events.test:165
DROP TABLE information_schema.events;
--#
-- source: suite/funcs_1/t/is_events.test:168
ALTER TABLE information_schema.events RENAME db_datadict.events;
--#
-- source: suite/funcs_1/t/is_events.test:170
ALTER TABLE information_schema.events RENAME information_schema.xevents;
--#
-- source: suite/funcs_1/t/is_extensions.test:5
CREATE SCHEMA db_datadict;
--#
-- source: suite/funcs_1/t/is_extensions.test:9
CREATE TABLE db_datadict.t1
   (f1 CHAR(10), f2 TEXT, f3 DATE, f4 INT AUTO_INCREMENT,
    UNIQUE INDEX MUL_IDX(f1,f3), PRIMARY KEY (f4));
--#
-- source: suite/funcs_1/t/is_extensions.test:15
CREATE TABLE db_datadict.t2
(f1 CHAR(10), f2 TEXT, f3 DATE, f4 INT, PRIMARY KEY (f1,f4));
--#
-- source: suite/funcs_1/t/is_extensions.test:90
DROP TABLE db_datadict.t2;
--#
-- source: suite/funcs_1/t/is_extensions.test:91
DROP TABLE db_datadict.t1;
--#
-- source: suite/funcs_1/t/is_extensions.test:95
DROP SCHEMA db_datadict;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:78
SELECT constraint_catalog, constraint_schema, constraint_name, table_catalog,
       table_schema, table_name, column_name
FROM information_schema.key_column_usage
WHERE (constraint_catalog IS NOT NULL OR table_catalog IS NOT NULL) AND
      table_name != 'ndb_binlog_index'
ORDER BY constraint_schema, constraint_name, table_schema, table_name, column_name;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:114
GRANT SELECT ON t1_1 to 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:122
GRANT SELECT ON t1_2 to 'testuser2'@'localhost';
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:151
DROP TABLE t1_2;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:174
SELECT table_name FROM information_schema.key_column_usage
WHERE table_name LIKE 't1_my_table%';
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:186
SELECT * FROM information_schema.key_column_usage
WHERE table_name = 't1_my_table' ORDER BY column_name;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:191
SELECT DISTINCT table_name FROM information_schema.key_column_usage
WHERE table_name LIKE 't1_my_table%';
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:198
SELECT DISTINCT table_schema,table_name FROM information_schema.key_column_usage
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:205
SELECT DISTINCT table_name, column_name FROM information_schema.key_column_usage
WHERE table_name = 't1_my_tablex'
ORDER BY table_name, column_name;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:217
table_name, column_name, ordinal_position
FROM information_schema.key_column_usage
WHERE table_name = 't1_my_tablex'
ORDER BY constraint_schema, constraint_name, table_schema,
         table_name, ordinal_position;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:225
CREATE INDEX f2 ON db_datadict.t1_my_tablex(f2);
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:227
DROP INDEX f2 ON db_datadict.t1_my_tablex;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:231
ALTER TABLE db_datadict.t1_my_tablex ADD UNIQUE (f2);
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:237
ALTER TABLE db_datadict.t1_my_tablex ADD UNIQUE my_idx (f2);
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:239
DROP INDEX my_idx ON db_datadict.t1_my_tablex;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:241
ALTER TABLE db_datadict.t1_my_tablex ADD UNIQUE my_idx (f4,first_col);
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:251
SELECT table_name, column_name
FROM information_schema.key_column_usage
WHERE table_name = 't1_my_tablex'
ORDER BY table_name, column_name;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:256
SELECT table_name, column_name
FROM information_schema.key_column_usage
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:261
SELECT table_name FROM information_schema.key_column_usage
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:271
ALTER TABLE db_datadict.t1_my_tablex ADD PRIMARY KEY(f1);
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:306
DROP TABLE IF EXISTS db_datadict.t1;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:326
INSERT INTO information_schema.key_column_usage
       (constraint_schema, constraint_name, table_name)
VALUES (          'mysql',       'primary',       'db');
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:335
INSERT INTO information_schema.key_column_usage
SELECT * FROM information_schema.key_column_usage;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:349
UPDATE information_schema.key_column_usage
SET  table_name = 'db1' WHERE constraint_name = 'primary';
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:359
DELETE FROM information_schema.key_column_usage WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:361
TRUNCATE information_schema.key_column_usage;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:364
CREATE INDEX i3 ON information_schema.key_column_usage(table_name);
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:367
ALTER TABLE information_schema.key_column_usage ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:370
DROP TABLE information_schema.key_column_usage;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:373
ALTER TABLE information_schema.key_column_usage
RENAME db_datadict.key_column_usage;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:376
ALTER TABLE information_schema.key_column_usage
RENAME information_schema.xkey_column_usage;
--#
-- source: suite/funcs_1/t/is_routines.test:85
DROP PROCEDURE IF EXISTS sp_for_routines;
--#
-- source: suite/funcs_1/t/is_routines.test:86
DROP FUNCTION  IF EXISTS function_for_routines;
--#
-- source: suite/funcs_1/t/is_routines.test:88
CREATE PROCEDURE sp_for_routines()      SELECT 'db_datadict';
--#
-- source: suite/funcs_1/t/is_routines.test:89
CREATE FUNCTION function_for_routines() RETURNS INT RETURN 0;
--#
-- source: suite/funcs_1/t/is_routines.test:97
SELECT specific_name,routine_catalog,routine_schema,routine_name,routine_type,
       routine_body,external_name,external_language,parameter_style,sql_path
FROM information_schema.routines
WHERE routine_schema = 'test' AND
   (routine_catalog   IS NOT NULL OR external_name   IS NOT NULL
   OR external_language IS NOT NULL OR sql_path        IS NOT NULL
   OR routine_body      <> 'SQL'    OR parameter_style <> 'SQL'
   OR specific_name     <> routine_name);
--#
-- source: suite/funcs_1/t/is_routines.test:106
DROP PROCEDURE sp_for_routines;
--#
-- source: suite/funcs_1/t/is_routines.test:107
DROP FUNCTION  function_for_routines;
--#
-- source: suite/funcs_1/t/is_routines.test:121
DROP DATABASE IF EXISTS db_datadict_2;
--#
-- source: suite/funcs_1/t/is_routines.test:124
CREATE DATABASE db_datadict charset latin1;
--#
-- source: suite/funcs_1/t/is_routines.test:130
INSERT INTO res_6_408002_1(f1, f2, f3, f4)
VALUES('abc', 'xyz', '1989-11-09', 0815);
--#
-- source: suite/funcs_1/t/is_routines.test:133
DROP PROCEDURE IF EXISTS sp_6_408002_1;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:61
SELECT GRANTEE, TABLE_CATALOG, TABLE_SCHEMA, PRIVILEGE_TYPE
FROM information_schema.schema_privileges WHERE table_catalog IS NOT NULL;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:85
DROP DATABASE IF EXISTS db_datadict_1;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:87
DROP DATABASE IF EXISTS db_datadict_3;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:89
CREATE DATABASE db_datadict_1;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:90
CREATE DATABASE db_datadict_2;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:91
CREATE DATABASE db_datadict_3;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:104
GRANT INSERT ON db_datadict_1.*  TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:105
GRANT INSERT ON db_datadict_2.t1 TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:106
GRANT SELECT ON db_datadict_4.*  TO 'testuser1'@'localhost' WITH GRANT OPTION;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:107
GRANT SELECT ON db_datadict_3.*  TO 'testuser2'@'localhost';
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:108
GRANT SELECT ON db_datadict_1.*  TO 'testuser2'@'localhost';
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:119
GRANT SELECT ON db_datadict_4.*  TO 'testuser2'@'localhost';
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:157
DROP DATABASE db_datadict_1;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:158
DROP DATABASE db_datadict_2;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:159
DROP DATABASE db_datadict_3;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:186
DROP   USER 'the_user'@'localhost';
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:190
GRANT SELECT ON test.* TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:204
GRANT UPDATE ON db_datadict.* TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:229
GRANT SELECT ON db_datadict.* TO 'testuser1'@'localhost' WITH GRANT OPTION;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:244
REVOKE UPDATE ON db_datadict.* FROM 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:251
RENAME USER 'testuser1'@'localhost' TO 'the_user'@'localhost';
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:304
INSERT INTO information_schema.schema_privileges
SELECT * FROM information_schema.schema_privileges;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:308
UPDATE information_schema.schema_privileges SET table_schema = 'test'
WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:312
DELETE FROM information_schema.schema_privileges
WHERE table_schema = 'db_datadict';
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:315
TRUNCATE information_schema.schema_privileges;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:318
CREATE INDEX my_idx_on_tables
ON information_schema.schema_privileges(table_schema);
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:321
ALTER TABLE information_schema.schema_privileges ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:324
DROP TABLE information_schema.schema_privileges;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:327
ALTER TABLE information_schema.schema_privileges
RENAME db_datadict.schema_privileges;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:330
ALTER TABLE information_schema.schema_privileges
RENAME information_schema.xschema_privileges;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:84
SELECT table_catalog, table_schema, table_name, index_schema, index_name
FROM information_schema.statistics WHERE table_catalog IS NOT NULL AND
     table_name != 'ndb_binlog_index'
ORDER BY table_schema, table_name, index_schema, index_name;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:172
GRANT SELECT ON db_datadict.t1 TO 'testuser1'@'localhost' WITH GRANT OPTION;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:173
GRANT SELECT(f1,f5) ON db_datadict_2.t3 TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:198
REVOKE SELECT,GRANT OPTION ON db_datadict.t1 FROM 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:252
SELECT table_name FROM information_schema.statistics
WHERE table_name LIKE 't1_%';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:255
ALTER TABLE test.t1_1 ADD PRIMARY KEY (f1,f3);
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:256
SELECT * FROM information_schema.statistics
WHERE table_name LIKE 't1_%'
ORDER BY table_schema,table_name,index_name,seq_in_index,column_name;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:260
ALTER TABLE test.t1_1 DROP PRIMARY KEY;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:264
ALTER TABLE test.t1_1 ADD PRIMARY KEY (f1);
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:265
SELECT * FROM information_schema.statistics
WHERE table_name LIKE 't1_%';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:269
ALTER TABLE test.t1_1 ADD INDEX (f4);
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:271
CREATE        INDEX f3_f1     ON test.t1_1 (f3,f1);
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:273
CREATE UNIQUE INDEX f4x_uni   ON test.t1_1 (f4x);
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:275
CREATE        INDEX f2_hash USING HASH ON test.t1_2 (f2);
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:280
CREATE        INDEX not_null  ON test.t1_1 (f3x);
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:282
CREATE        INDEX f2_prefix ON test.t1_1 (f2(20));
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:284
SELECT * FROM information_schema.statistics
WHERE table_name LIKE 't1_%' AND index_name <> 'PRIMARY'
ORDER BY table_schema,table_name,index_name,seq_in_index,column_name;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:288
DROP TABLE test.t1_2;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:291
SELECT DISTINCT table_name FROM information_schema.statistics
WHERE table_name = 't1_1';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:293
RENAME TABLE test.t1_1 TO test.t1_1x;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:294
SELECT DISTINCT table_name FROM information_schema.statistics
WHERE table_name = 't1_1x';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:298
SELECT DISTINCT table_schema,table_name FROM information_schema.statistics
WHERE table_name LIKE 't1_1%';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:300
RENAME TABLE test.t1_1x TO db_datadict.t1_1x;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:307
DROP TABLE db_datadict.t1_1x;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:318
SELECT * FROM information_schema.statistics
WHERE table_name = 't1_1x';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:329
SELECT table_name FROM information_schema.statistics
WHERE table_name = 't1_1x';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:366
INSERT INTO information_schema.statistics
SELECT * FROM information_schema.statistics;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:370
UPDATE information_schema.statistics SET table_schema = 'test'
WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:374
DELETE FROM information_schema.statistics WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:376
TRUNCATE information_schema.statistics;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:379
CREATE INDEX my_idx_on_statistics
ON information_schema.statistics(table_schema);
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:383
ALTER TABLE information_schema.statistics DROP PRIMARY KEY;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:385
ALTER TABLE information_schema.statistics ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:388
DROP TABLE information_schema.statistics;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:391
ALTER TABLE information_schema.statistics RENAME db_datadict.statistics;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:393
ALTER TABLE information_schema.statistics RENAME information_schema.xstatistics;
--#
-- source: suite/funcs_1/t/is_table_constraints.test:70
SELECT constraint_catalog, constraint_schema, constraint_name,
       table_schema, table_name
FROM information_schema.table_constraints
WHERE constraint_catalog IS NOT NULL AND
      table_name != 'ndb_binlog_index'
ORDER BY table_schema,table_name, constraint_name;
--#
-- source: suite/funcs_1/t/is_table_constraints.test:101
CREATE UNIQUE INDEX my_idx1 ON db_datadict.t1(f6,f1);
--#
-- source: suite/funcs_1/t/is_table_constraints.test:102
CREATE UNIQUE INDEX my_idx2 ON db_datadict.t1(f3);
--#
-- source: suite/funcs_1/t/is_table_constraints.test:112
GRANT SELECT(f5) ON db_datadict.t1 TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_table_constraints.test:113
SHOW GRANTS FOR 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_table_constraints.test:176
SELECT table_name FROM information_schema.table_constraints
WHERE table_name LIKE 't1_my_table%';
--#
-- source: suite/funcs_1/t/is_table_constraints.test:186
SELECT constraint_name, table_schema, table_name, constraint_type
FROM information_schema.table_constraints
WHERE table_name = 't1_my_table';
--#
-- source: suite/funcs_1/t/is_table_constraints.test:198
SELECT table_schema,table_name FROM information_schema.table_constraints
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_table_constraints.test:205
table_name, constraint_type
FROM information_schema.table_constraints
WHERE table_name = 't1_my_tablex'
ORDER BY table_schema,table_name, constraint_name;
--#
-- source: suite/funcs_1/t/is_table_constraints.test:224
ALTER TABLE db_datadict.t1_my_tablex ADD UNIQUE my_idx (f4,f1);
--#
-- source: suite/funcs_1/t/is_table_constraints.test:233
ALTER TABLE db_datadict.t1_my_tablex
DROP COLUMN f2;
--#
-- source: suite/funcs_1/t/is_table_constraints.test:238
SELECT table_name
FROM information_schema.table_constraints
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_table_constraints.test:303
INSERT INTO information_schema.table_constraints
       (constraint_schema, constraint_name, table_name)
VALUES (          'mysql',       'primary',       'db');
--#
-- source: suite/funcs_1/t/is_table_constraints.test:307
INSERT INTO information_schema.table_constraints
SELECT * FROM information_schema.table_constraints;
--#
-- source: suite/funcs_1/t/is_table_constraints.test:311
UPDATE information_schema.table_constraints
SET  table_name = 'db1' WHERE constraint_name = 'primary';
--#
-- source: suite/funcs_1/t/is_table_constraints.test:315
DELETE FROM information_schema.table_constraints WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_table_constraints.test:317
TRUNCATE information_schema.table_constraints;
--#
-- source: suite/funcs_1/t/is_table_constraints.test:320
CREATE INDEX i3 ON information_schema.table_constraints(table_name);
--#
-- source: suite/funcs_1/t/is_table_constraints.test:323
ALTER TABLE information_schema.table_constraints ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_table_constraints.test:326
DROP TABLE information_schema.table_constraints;
--#
-- source: suite/funcs_1/t/is_table_constraints.test:329
ALTER TABLE information_schema.table_constraints
RENAME db_datadict.table_constraints;
--#
-- source: suite/funcs_1/t/is_table_constraints.test:332
ALTER TABLE information_schema.table_constraints
RENAME information_schema.xtable_constraints;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:66
SELECT table_catalog, table_schema, table_name, privilege_type
FROM information_schema.table_privileges WHERE table_catalog IS NOT NULL;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:101
GRANT CREATE, SELECT ON db_datadict.*
TO 'testuser1'@'localhost' WITH GRANT OPTION;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:103
GRANT SELECT ON db_datadict.tb1 TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_table_privileges.test:107
GRANT ALL    ON db_datadict.tb1 TO 'testuser2'@'localhost' WITH GRANT OPTION;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:123
GRANT SELECT ON db_datadict.tb3 TO 'testuser3'@'localhost';
--#
-- source: suite/funcs_1/t/is_table_privileges.test:132
SHOW GRANTS FOR 'testuser2'@'localhost';
--#
-- source: suite/funcs_1/t/is_table_privileges.test:139
SHOW GRANTS FOR 'testuser3'@'localhost';
--#
-- source: suite/funcs_1/t/is_table_privileges.test:180
DROP TABLE IF EXISTS test.t1_table;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:181
DROP VIEW  IF EXISTS test.t1_view;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:190
CREATE VIEW test.t1_view AS SELECT 1;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:199
SELECT table_name FROM information_schema.table_privileges
WHERE table_name LIKE 't1_%';
--#
-- source: suite/funcs_1/t/is_table_privileges.test:201
GRANT ALL ON test.t1_table TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_table_privileges.test:202
GRANT ALL ON test.t1_view  TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_table_privileges.test:203
SELECT * FROM information_schema.table_privileges
WHERE table_name LIKE 't1_%'
ORDER BY grantee, table_schema, table_name, privilege_type;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:208
SELECT DISTINCT grantee, table_name FROM information_schema.table_privileges
WHERE table_name LIKE 't1_%'
ORDER BY grantee, table_name;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:222
SHOW GRANTS FOR 'the_user'@'localhost';
--#
-- source: suite/funcs_1/t/is_table_privileges.test:225
SELECT DISTINCT table_schema,table_name FROM information_schema.table_privileges
WHERE table_name LIKE 't1_%'
ORDER BY table_schema,table_name;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:228
RENAME TABLE test.t1_table TO db_datadict.t1_table;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:230
RENAME TABLE test.t1_view  TO db_datadict.t1_view;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:236
REVOKE ALL PRIVILEGES ON test.t1_table FROM 'the_user'@'localhost';
--#
-- source: suite/funcs_1/t/is_table_privileges.test:237
REVOKE ALL PRIVILEGES ON test.t1_view  FROM 'the_user'@'localhost';
--#
-- source: suite/funcs_1/t/is_table_privileges.test:238
DROP VIEW test.t1_view;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:239
CREATE VIEW db_datadict.t1_view AS SELECT 1;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:240
GRANT ALL ON db_datadict.t1_table TO 'the_user'@'localhost';
--#
-- source: suite/funcs_1/t/is_table_privileges.test:241
GRANT ALL ON db_datadict.t1_view  TO 'the_user'@'localhost';
--#
-- source: suite/funcs_1/t/is_table_privileges.test:244
SELECT DISTINCT table_name FROM information_schema.table_privileges
WHERE table_name LIKE 't1_%'
ORDER BY table_name;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:247
RENAME TABLE db_datadict.t1_table TO db_datadict.t1_tablex;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:248
RENAME TABLE db_datadict.t1_view  TO db_datadict.t1_viewx;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:252
RENAME TABLE db_datadict.t1_tablex TO db_datadict.t1_table;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:253
RENAME TABLE db_datadict.t1_viewx  TO db_datadict.t1_view;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:259
DROP TABLE db_datadict.t1_table;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:260
DROP VIEW  db_datadict.t1_view;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:320
INSERT INTO information_schema.table_privileges
SELECT * FROM information_schema.table_privileges;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:324
UPDATE information_schema.table_privileges SET table_schema = 'test'
WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_table_privileges.test:328
DELETE FROM information_schema.table_privileges WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_table_privileges.test:330
TRUNCATE information_schema.table_privileges;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:333
CREATE INDEX my_idx_on_tables
ON information_schema.table_privileges(table_schema);
--#
-- source: suite/funcs_1/t/is_table_privileges.test:336
ALTER TABLE information_schema.table_privileges ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:339
DROP TABLE information_schema.table_privileges;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:342
ALTER TABLE information_schema.table_privileges
RENAME db_datadict.table_privileges;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:345
ALTER TABLE information_schema.table_privileges
RENAME information_schema.xtable_privileges;
--#
-- source: suite/funcs_1/t/is_user_privileges.test:59
SELECT grantee, table_catalog, privilege_type
FROM information_schema.user_privileges
WHERE table_catalog IS NULL OR table_catalog <> 'def';
--#
-- source: suite/funcs_1/t/is_user_privileges.test:93
GRANT SELECT ON mysql.user TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_user_privileges.test:95
GRANT INSERT ON *.* TO 'testuser2'@'localhost';
--#
-- source: suite/funcs_1/t/is_user_privileges.test:96
GRANT UPDATE ON *.* TO 'testuser2'@'localhost';
--#
-- source: suite/funcs_1/t/is_user_privileges.test:113
GRANT UPDATE ON db_datadict.* TO 'testuser1'@'localhost' WITH GRANT OPTION;
--#
-- source: suite/funcs_1/t/is_user_privileges.test:137
GRANT SELECT ON *.* TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_user_privileges.test:147
GRANT SELECT ON *.* TO 'testuser1'@'localhost' WITH GRANT OPTION;
--#
-- source: suite/funcs_1/t/is_user_privileges.test:196
REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_user_privileges.test:218
CREATE TABLE db_datadict.tb_55 ( c1 TEXT );
--#
-- source: suite/funcs_1/t/is_user_privileges.test:229
CREATE TABLE db_datadict.tb_66 ( c1 TEXT );
--#
-- source: suite/funcs_1/t/is_user_privileges.test:235
GRANT ALL ON db_datadict.* TO 'testuser1'@'localhost' WITH GRANT OPTION;
--#
-- source: suite/funcs_1/t/is_user_privileges.test:256
CREATE TABLE db_datadict.tb_56 ( c1 TEXT );
--#
-- source: suite/funcs_1/t/is_user_privileges.test:351
GRANT SELECT, FILE ON *.* TO 'testuser1'@'localhost';
--#
-- source: suite/funcs_1/t/is_user_privileges.test:391
INSERT INTO information_schema.user_privileges
SELECT * FROM information_schema.user_privileges;
--#
-- source: suite/funcs_1/t/is_user_privileges.test:395
UPDATE information_schema.user_privileges
SET PRIVILEGE_TYPE = 'gaming';
--#
-- source: suite/funcs_1/t/is_user_privileges.test:399
DELETE FROM information_schema.user_privileges
WHERE grantee = '''testuser1''@''localhost''';
--#
-- source: suite/funcs_1/t/is_user_privileges.test:402
TRUNCATE information_schema.user_privileges;
--#
-- source: suite/funcs_1/t/is_user_privileges.test:405
CREATE INDEX i1 ON information_schema.user_privileges(grantee);
--#
-- source: suite/funcs_1/t/is_user_privileges.test:408
ALTER TABLE information_schema.user_privileges ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_user_privileges.test:411
DROP TABLE information_schema.user_privileges;
--#
-- source: suite/funcs_1/t/is_user_privileges.test:414
ALTER TABLE information_schema.user_privileges
RENAME db_datadict.user_privileges;
--#
-- source: suite/funcs_1/t/is_user_privileges.test:417
ALTER TABLE information_schema.user_privileges
RENAME information_schema.xuser_privileges;
--#
-- source: suite/funcs_1/t/myisam_views-big.test:32
(Complicated nested VIEWs) has to be limited to 20 because of
              MyISAM(only) performance issues Bug
--source include/show_msg80.inc
SET @limit1 = 20;
--#
-- source: suite/funcs_1/t/row_count_func.test:36
SELECT a FROM t1 LIMIT 1 INTO @a;
--#
-- source: suite/funcs_1/t/row_count_func.test:79
ALTER TABLE t1 ADD COLUMN b VARCHAR(255);
--#
-- source: suite/funcs_1/t/row_count_func.test:99
INSERT INTO t2 VALUES (ROW_COUNT());
--#
-- source: suite/funcs_1/t/storedproc.test:28
Section 3.1.1 - Syntax checks for the CREATE PROCEDURE, CREATE
FUNCTION, ALTER PROCEDURE, ALTER FUNCTION, DROP PROCEDURE, DROP FUNCTION, SHOW
CREATE PROCEDURE, SHOW CREATE FUNCTION, SHOW CREATE PROCEDURE STATUS, SHOW
CREATE FUNCTION STATUS, and CALL statements:;
--#
-- source: suite/funcs_1/t/storedproc.test:38
Testcase 4.1.1:
-------------
Ensure that all clauses that should be supported are supported
CREATE PROCEDURE;
--#
-- source: suite/funcs_1/t/storedproc.test:44
USE db_storedproc;
--#
-- source: suite/funcs_1/t/storedproc.test:48
DROP PROCEDURE IF EXISTS sp1_thisisaveryverylongname234872934_thisisaveryverylongname234872934;
--#
-- source: suite/funcs_1/t/storedproc.test:51
CREATE PROCEDURE sp1_thisisaveryverylongname234872934_thisisaveryverylongname234872934 (f1 char(20) )
            SELECT * from t1 where f2 = f1;
--#
-- source: suite/funcs_1/t/storedproc.test:54
CALL sp1_thisisaveryverylongname234872934_thisisaveryverylongname234872934('aaaa');
--#
-- source: suite/funcs_1/t/storedproc.test:58
DROP PROCEDURE IF EXISTS sp1_thisisaveryverylongname234872934_thisisaveryverylongnameabcde;
--#
-- source: suite/funcs_1/t/storedproc.test:80
CREATE PROCEDURE sp1( f1 BINARY )
   LANGUAGE SQL DETERMINISTIC SQL SECURITY INVOKER COMMENT 'this is simple'
BEGIN
   SET @v1 = f1;
   SELECT @v1;
END//
delimiter ;//

CALL sp1( 34 );

--replace_column 6 <modified> 7 <created>
SHOW PROCEDURE STATUS WHERE db = 'db_storedproc';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:97
CREATE PROCEDURE sp1( f1 BLOB )
   LANGUAGE SQL NOT DETERMINISTIC SQL SECURITY INVOKER COMMENT 'this is simple'
BEGIN
   set @v1 = f1;
   SELECT @v1;
END//
delimiter ;//

CALL sp1( 34 );

--replace_column 6 <modified> 7 <created>
SHOW PROCEDURE STATUS WHERE db = 'db_storedproc';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:114
CREATE PROCEDURE sp1( f1 INT )
   LANGUAGE SQL NOT DETERMINISTIC SQL SECURITY INVOKER COMMENT 'this is simple'
BEGIN
   SET @v1 = f1;
   SELECT @v1;
END//
delimiter ;//

CALL sp1( 34 );

--replace_column 6 <modified> 7 <created>
SHOW PROCEDURE STATUS WHERE db = 'db_storedproc';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:355
CREATE FUNCTION fn1( f1 MEDIUMTEXT ) RETURNS MEDIUMTEXT
   LANGUAGE SQL DETERMINISTIC SQL SECURITY DEFINER COMMENT 'this is simple'
BEGIN
   SET @v1 = 'hello';
   SET f1 = CONCAT( @v1, f1 );
   RETURN f1;
END//
delimiter ;//

SELECT fn1( ' world');

--replace_column 6 <modified> 7 <created>
SHOW FUNCTION STATUS LIKE 'fn1';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP FUNCTION IF EXISTS fn1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:373
CREATE FUNCTION fn1( f1 SMALLINT ) RETURNS SMALLINT
   LANGUAGE SQL NOT DETERMINISTIC SQL SECURITY INVOKER COMMENT 'this is simple'
BEGIN
   SET f1 = 1 + f1;
   RETURN f1;
END//
delimiter ;//

SELECT fn1( 126 );

--replace_column 6 <modified> 7 <created>
SHOW FUNCTION STATUS LIKE 'fn1';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP FUNCTION IF EXISTS fn1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:404
CREATE FUNCTION fn1( f1 DECIMAL(63, 30) ) RETURNS DECIMAL(63, 30)
   LANGUAGE SQL NOT DETERMINISTIC SQL SECURITY INVOKER COMMENT 'this is simple'
BEGIN
   SET f1 = 1000000 + f1;
   RETURN f1;
END//
delimiter ;//

SELECT fn1( 1.3326e+8 );

--replace_column 6 <modified> 7 <created>
SHOW FUNCTION STATUS LIKE 'fn1';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP FUNCTION IF EXISTS fn1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:465
CREATE FUNCTION fn1( f1 SMALLINT ) RETURNS SMALLINT LANGUAGE SQL
BEGIN
   SET f1 = 1 + f1;
   RETURN f1;
END//
delimiter ;//

SELECT fn1( 126 );

--replace_column 6 <modified> 7 <created>
SHOW FUNCTION STATUS LIKE 'fn1';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP FUNCTION IF EXISTS fn1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:481
CREATE FUNCTION fn1( f1 SMALLINT ) RETURNS SMALLINT DETERMINISTIC
BEGIN
   SET f1 = 1 + f1;
   RETURN f1;
END//
delimiter ;//

SELECT fn1( 126 );

--replace_column 6 <modified> 7 <created>
SHOW FUNCTION STATUS LIKE 'fn1';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP FUNCTION IF EXISTS fn1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:497
CREATE FUNCTION fn1( f1 SMALLINT ) RETURNS SMALLINT NOT DETERMINISTIC
BEGIN
   SET f1 = 1 + f1;
   RETURN f1;
END//
delimiter ;//

SELECT fn1( 126 );

--replace_column 6 <modified> 7 <created>
SHOW FUNCTION STATUS LIKE 'fn1';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP FUNCTION IF EXISTS fn1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:513
CREATE FUNCTION fn1( f1 SMALLINT ) RETURNS SMALLINT SQL SECURITY DEFINER
BEGIN
   SET f1 = 1 + f1;
   RETURN f1;
END//
delimiter ;//

SELECT fn1( 126 );

--replace_column 6 <modified> 7 <created>
SHOW FUNCTION STATUS LIKE 'fn1';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP FUNCTION IF EXISTS fn1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:529
CREATE FUNCTION fn1( f1 SMALLINT ) RETURNS SMALLINT SQL SECURITY INVOKER
BEGIN
  SET f1 = 1 + f1;
  RETURN f1;
END//
delimiter ;//

SELECT fn1( 126 );

--replace_column 6 <modified> 7 <created>
SHOW FUNCTION STATUS LIKE 'fn1';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP FUNCTION IF EXISTS fn1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:2562
CREATE PROCEDURE sp1()
BEGIN
    SET @x = 1;
    SELECT @x;
END//
delimiter ;//


CREATE FUNCTION db_storedproc_3122.sp1() RETURNS DOUBLE RETURN 2.2;
CALL sp1();
  SELECT db_storedproc_3122.sp1();
  USE db_storedproc_3122;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:2783
CREATE FUNCTION !_fn1( f1 char(20) ) returns int
BEGIN
   SELECT * from t1 where f2 = f1;
   return 1;
END//
delimiter ;//

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:2869
CREATE PROCEDURE sp1( cnt int(20) )
BEGIN
    SELECT count(*) into cnt from t2;
    set @count = cnt;
    SELECT @count;
END//
delimiter ;//

CALL sp1( 10 );

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;














delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:2897
CREATE PROCEDURE sp1( cnt int(20) )
    SELECT count(*) into cnt from t2;
    set @count = cnt;
    SELECT @count;
END//
delimiter ;//

CALL sp1( 10 );

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE sp1;


delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:2912
CREATE PROCEDURE sp1( cnt int(20) )
END
    SELECT count(*) into cnt from t2;
    set @count = cnt;
    SELECT @count;
BEGIN//
delimiter ;//

--error ER_SP_DOES_NOT_EXIST
CALL sp1( 10 );

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;


delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:2971
CREATE PROCEDURE sp1()
  accessible:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:2982
CREATE PROCEDURE sp1()
  add:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:2993
CREATE PROCEDURE sp1()
  all:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3015
CREATE PROCEDURE sp1()
  analyze:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3026
CREATE PROCEDURE sp1()
  and:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3037
CREATE PROCEDURE sp1()
  as:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3048
CREATE PROCEDURE sp1()
  asc:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3059
CREATE PROCEDURE sp1()
  asensitive:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3070
CREATE PROCEDURE sp1()
  before:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3081
CREATE PROCEDURE sp1()
  between:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3092
CREATE PROCEDURE sp1()
  bigint:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3103
CREATE PROCEDURE sp1()
  binary:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3114
CREATE PROCEDURE sp1()
  blob:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3125
CREATE PROCEDURE sp1()
  both:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3136
CREATE PROCEDURE sp1()
  by:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3147
CREATE PROCEDURE sp1()
  call:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3158
CREATE PROCEDURE sp1()
  cascade:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3169
CREATE PROCEDURE sp1()
  case:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3180
CREATE PROCEDURE sp1()
  change:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3191
CREATE PROCEDURE sp1()
  char:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3202
CREATE PROCEDURE sp1()
  character:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3213
CREATE PROCEDURE sp1()
  check:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3224
CREATE PROCEDURE sp1()
  collate:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3235
CREATE PROCEDURE sp1()
  column:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3246
CREATE PROCEDURE sp1()
  condition:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3257
CREATE PROCEDURE sp1()
  constraint:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3268
CREATE PROCEDURE sp1()
  continue:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3279
CREATE PROCEDURE sp1()
  convert:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3290
CREATE PROCEDURE sp1()
  create:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3301
CREATE PROCEDURE sp1()
  cross:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3312
CREATE PROCEDURE sp1()
  current_date:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3323
CREATE PROCEDURE sp1()
  current_time:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3334
CREATE PROCEDURE sp1()
  current_timestamp:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3345
CREATE PROCEDURE sp1()
  current_user:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3356
CREATE PROCEDURE sp1()
  cursor:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3367
CREATE PROCEDURE sp1()
  database:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3378
CREATE PROCEDURE sp1()
  databases:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3389
CREATE PROCEDURE sp1()
  day_hour:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3400
CREATE PROCEDURE sp1()
  day_microsecond:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3411
CREATE PROCEDURE sp1()
  day_minute:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3422
CREATE PROCEDURE sp1()
  day_second:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3433
CREATE PROCEDURE sp1()
  dec:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3444
CREATE PROCEDURE sp1()
  decimal:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3455
CREATE PROCEDURE sp1()
  declare:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3466
CREATE PROCEDURE sp1()
  default:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3477
CREATE PROCEDURE sp1()
  delayed:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3488
CREATE PROCEDURE sp1()
  delete:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3499
CREATE PROCEDURE sp1()
  desc:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3510
CREATE PROCEDURE sp1()
  describe:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3521
CREATE PROCEDURE sp1()
  deterministic:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3532
CREATE PROCEDURE sp1()
  distinct:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3543
CREATE PROCEDURE sp1()
  distinctrow:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3554
CREATE PROCEDURE sp1()
  div:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3565
CREATE PROCEDURE sp1()
  double:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3576
CREATE PROCEDURE sp1()
drop:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3587
CREATE PROCEDURE sp1()
  dual:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3598
CREATE PROCEDURE sp1()
  each:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3609
CREATE PROCEDURE sp1()
  else:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3620
CREATE PROCEDURE sp1()
  elseif:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3631
CREATE PROCEDURE sp1()
  enclosed:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3642
CREATE PROCEDURE sp1()
  escaped:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3653
CREATE PROCEDURE sp1()
  exists:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3664
CREATE PROCEDURE sp1()
  exit:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3675
CREATE PROCEDURE sp1()
  explain:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3686
CREATE PROCEDURE sp1()
  false:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3697
CREATE PROCEDURE sp1()
  fetch:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3708
CREATE PROCEDURE sp1()
  float:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3719
CREATE PROCEDURE sp1()
  float4:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3730
CREATE PROCEDURE sp1()
  float8:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3741
CREATE PROCEDURE sp1()
  for:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3752
CREATE PROCEDURE sp1()
  force:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3763
CREATE PROCEDURE sp1()
  foreign:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3774
CREATE PROCEDURE sp1()
  from:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3785
CREATE PROCEDURE sp1()
  fulltext:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3796
CREATE PROCEDURE sp1()
  grant:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3807
CREATE PROCEDURE sp1()
  group:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3818
CREATE PROCEDURE sp1()
  having:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3829
CREATE PROCEDURE sp1()
  high_priority:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3840
CREATE PROCEDURE sp1()
  hour_microsecond:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3851
CREATE PROCEDURE sp1()
  hour_minute:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3862
CREATE PROCEDURE sp1()
  hour_second:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3873
CREATE PROCEDURE sp1()
  if:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3884
CREATE PROCEDURE sp1()
  ignore:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3895
CREATE PROCEDURE sp1()
  in:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3906
CREATE PROCEDURE sp1()
  index:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3917
CREATE PROCEDURE sp1()
  infile:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3928
CREATE PROCEDURE sp1()
  inner:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3939
CREATE PROCEDURE sp1()
  inout:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3950
CREATE PROCEDURE sp1()
  insensitive:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3961
CREATE PROCEDURE sp1()
  insert:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3972
CREATE PROCEDURE sp1()
  int:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3983
CREATE PROCEDURE sp1()
  int1:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3994
CREATE PROCEDURE sp1()
  int2:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4005
CREATE PROCEDURE sp1()
  int3:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4016
CREATE PROCEDURE sp1()
  int4:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4027
CREATE PROCEDURE sp1()
  int8:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4038
CREATE PROCEDURE sp1()
  integer:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4049
CREATE PROCEDURE sp1()
  interval:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4060
CREATE PROCEDURE sp1()
  into:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4071
CREATE PROCEDURE sp1()
  is:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4082
CREATE PROCEDURE sp1()
  iterate:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4093
CREATE PROCEDURE sp1()
  join:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
