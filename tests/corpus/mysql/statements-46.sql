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
-- source: suite/sysschema/t/t_sys_config.test:14
INSERT INTO sys.sys_config (variable, value) VALUES ('foo', 'bar');
--#
-- source: suite/sysschema/t/v_host_summary.test:10
SELECT * FROM sys.host_summary;
--#
-- source: suite/sysschema/t/v_host_summary_by_file_io.test:10
SELECT * FROM sys.host_summary_by_file_io;
--#
-- source: suite/sysschema/t/v_host_summary_by_file_io_type.test:10
SELECT * FROM sys.host_summary_by_file_io_type;
--#
-- source: suite/sysschema/t/v_host_summary_by_stages.test:10
SELECT * FROM sys.host_summary_by_stages;
--#
-- source: suite/sysschema/t/v_host_summary_by_statement_latency.test:10
SELECT * FROM sys.host_summary_by_statement_latency;
--#
-- source: suite/sysschema/t/v_host_summary_by_statement_type.test:10
SELECT * FROM sys.host_summary_by_statement_type;
--#
-- source: suite/sysschema/t/v_innodb_buffer_stats_by_schema.test:10
SELECT * FROM sys.innodb_buffer_stats_by_schema;
--#
-- source: suite/sysschema/t/v_innodb_buffer_stats_by_table.test:10
SELECT * FROM sys.innodb_buffer_stats_by_table;
--#
-- source: suite/sysschema/t/v_innodb_lock_waits.test:25
SELECT * FROM sys.innodb_lock_waits;
--#
-- source: suite/sysschema/t/v_innodb_lock_waits.test:39
EXPLAIN SELECT * FROM sys.innodb_lock_waits;
--#
-- source: suite/sysschema/t/v_io_by_thread_by_latency.test:10
SELECT * FROM sys.io_by_thread_by_latency;
--#
-- source: suite/sysschema/t/v_io_global_by_file_by_bytes.test:10
SELECT * FROM sys.io_global_by_file_by_bytes;
--#
-- source: suite/sysschema/t/v_io_global_by_file_by_latency.test:10
SELECT * FROM sys.io_global_by_file_by_latency;
--#
-- source: suite/sysschema/t/v_io_global_by_wait_by_bytes.test:10
SELECT * FROM sys.io_global_by_wait_by_bytes;
--#
-- source: suite/sysschema/t/v_io_global_by_wait_by_latency.test:10
SELECT * FROM sys.io_global_by_wait_by_latency;
--#
-- source: suite/sysschema/t/v_latest_file_io.test:10
SELECT * FROM sys.latest_file_io;
--#
-- source: suite/sysschema/t/v_memory_by_host_by_current_bytes.test:10
SELECT * FROM sys.memory_by_host_by_current_bytes;
--#
-- source: suite/sysschema/t/v_memory_by_thread_by_current_bytes.test:10
SELECT * FROM sys.memory_by_thread_by_current_bytes;
--#
-- source: suite/sysschema/t/v_memory_by_user_by_current_bytes.test:10
SELECT * FROM sys.memory_by_user_by_current_bytes;
--#
-- source: suite/sysschema/t/v_memory_global_by_current_bytes.test:10
SELECT * FROM sys.memory_global_by_current_bytes;
--#
-- source: suite/sysschema/t/v_memory_global_total.test:10
SELECT * FROM sys.memory_global_total;
--#
-- source: suite/sysschema/t/v_metrics.test:25
SELECT * FROM sys.metrics;
--#
-- source: suite/sysschema/t/v_processlist.test:10
SELECT * FROM sys.processlist;
--#
-- source: suite/sysschema/t/v_ps_check_lost_instrumentation.test:10
SELECT * FROM sys.ps_check_lost_instrumentation;
--#
-- source: suite/sysschema/t/v_schema_index_statistics.test:10
SELECT * FROM sys.schema_index_statistics;
--#
-- source: suite/sysschema/t/v_schema_object_overview.test:13
SELECT * FROM sys.schema_object_overview;
--#
-- source: suite/sysschema/t/v_schema_redundant_indexes.test:16
SELECT * FROM sys.schema_redundant_indexes;
--#
-- source: suite/sysschema/t/v_schema_redundant_indexes.test:32
CREATE TABLE rkey.rkey (
  i INT,
  j INT,
  k INT,
  PRIMARY KEY (i),
  KEY (j),
  KEY (j, k),
  KEY (i, j, k)
 );
--#
-- source: suite/sysschema/t/v_schema_redundant_indexes.test:42
SELECT * FROM sys.schema_redundant_indexes ORDER BY table_name, dominant_index_name;
--#
-- source: suite/sysschema/t/v_schema_table_lock_waits.test:10
SELECT * FROM sys.schema_table_lock_waits;
--#
-- source: suite/sysschema/t/v_schema_table_lock_waits.test:27
CREATE TABLE test.lock_waits (i INT PRIMARY KEY, j INT) ENGINE = InnoDB;
--#
-- source: suite/sysschema/t/v_schema_table_lock_waits.test:35
SELECT object_schema, object_name,
       waiting_account, waiting_lock_type, waiting_query,
       blocking_account, blocking_lock_type, blocking_lock_duration
  FROM sys.schema_table_lock_waits;
--#
-- source: suite/sysschema/t/v_schema_table_lock_waits.test:52
DROP TABLE test.lock_waits;
--#
-- source: suite/sysschema/t/v_schema_table_statistics.test:10
SELECT * FROM sys.schema_table_statistics;
--#
-- source: suite/sysschema/t/v_schema_table_statistics_with_buffer.test:10
SELECT * FROM sys.schema_table_statistics_with_buffer;
--#
-- source: suite/sysschema/t/v_schema_tables_with_full_table_scans.test:10
SELECT * FROM sys.schema_tables_with_full_table_scans;
--#
-- source: suite/sysschema/t/v_schema_tables_with_full_table_scans.test:23
CREATE TABLE test.t (i BIGINT AUTO_INCREMENT PRIMARY KEY, j BIGINT) ENGINE = innodb;
--#
-- source: suite/sysschema/t/v_schema_tables_with_full_table_scans.test:25
INSERT INTO test.t (j) VALUES (1), (2), (3);
--#
-- source: suite/sysschema/t/v_schema_tables_with_full_table_scans.test:27
INSERT INTO test.t (j) (SELECT j*2 FROM test.t);
--#
-- source: suite/sysschema/t/v_schema_tables_with_full_table_scans.test:51
SELECT   i, j, RAND() FROM test.t WHERE j = 12;
--#
-- source: suite/sysschema/t/v_schema_tables_with_full_table_scans.test:59
SELECT object_schema, object_name, rows_full_scanned FROM sys.schema_tables_with_full_table_scans;
--#
-- source: suite/sysschema/t/v_schema_tables_with_full_table_scans.test:78
SELECT * FROM test.t WHERE i = 10;
--#
-- source: suite/sysschema/t/v_schema_unused_indexes.test:10
SELECT * FROM sys.schema_unused_indexes;
--#
-- source: suite/sysschema/t/v_session.test:10
SELECT * FROM sys.session;
--#
-- source: suite/sysschema/t/v_session_ssl_status.test:10
SELECT * FROM sys.session_ssl_status;
--#
-- source: suite/sysschema/t/v_statement_analysis.test:10
SELECT * FROM sys.statement_analysis;
--#
-- source: suite/sysschema/t/v_statements_with_errors_or_warnings.test:10
SELECT * FROM sys.statements_with_errors_or_warnings;
--#
-- source: suite/sysschema/t/v_statements_with_full_table_scans.test:16
SELECT * FROM sys.statements_with_full_table_scans;
--#
-- source: suite/sysschema/t/v_statements_with_full_table_scans.test:31
CREATE TABLE v_statements_with_full_table_scans.t (i BIGINT AUTO_INCREMENT PRIMARY KEY, j BIGINT) ENGINE = innodb;
--#
-- source: suite/sysschema/t/v_statements_with_full_table_scans.test:33
INSERT INTO v_statements_with_full_table_scans.t (j) VALUES (1), (2), (3);
--#
-- source: suite/sysschema/t/v_statements_with_full_table_scans.test:35
INSERT INTO v_statements_with_full_table_scans.t (j) (SELECT j*2 FROM v_statements_with_full_table_scans.t);
--#
-- source: suite/sysschema/t/v_statements_with_full_table_scans.test:59
SELECT   i, j, RAND() FROM v_statements_with_full_table_scans.t WHERE j = 12;
--#
-- source: suite/sysschema/t/v_statements_with_full_table_scans.test:63
SELECT db, query, rows_examined FROM sys.statements_with_full_table_scans WHERE query LIKE '%v_statements_with_full_table_scans%' ORDER BY rows_examined DESC;
--#
-- source: suite/sysschema/t/v_statements_with_full_table_scans.test:78
SELECT * FROM v_statements_with_full_table_scans.t WHERE i = 10;
--#
-- source: suite/sysschema/t/v_statements_with_runtimes_in_95th_percentile.test:10
SELECT * FROM sys.statements_with_runtimes_in_95th_percentile;
--#
-- source: suite/sysschema/t/v_statements_with_sorting.test:10
SELECT * FROM sys.statements_with_sorting;
--#
-- source: suite/sysschema/t/v_statements_with_temp_tables.test:10
SELECT * FROM sys.statements_with_temp_tables;
--#
-- source: suite/sysschema/t/v_user_summary.test:10
SELECT * FROM sys.user_summary;
--#
-- source: suite/sysschema/t/v_user_summary_by_file_io.test:10
SELECT * FROM sys.user_summary_by_file_io;
--#
-- source: suite/sysschema/t/v_user_summary_by_file_io_type.test:10
SELECT * FROM sys.user_summary_by_file_io_type;
--#
-- source: suite/sysschema/t/v_user_summary_by_stages.test:10
SELECT * FROM sys.user_summary_by_stages;
--#
-- source: suite/sysschema/t/v_user_summary_by_statement_latency.test:10
SELECT * FROM sys.user_summary_by_statement_latency;
--#
-- source: suite/sysschema/t/v_user_summary_by_statement_type.test:10
SELECT * FROM sys.user_summary_by_statement_type;
--#
-- source: suite/sysschema/t/v_wait_classes_global_by_avg_latency.test:10
SELECT * FROM sys.wait_classes_global_by_avg_latency;
--#
-- source: suite/sysschema/t/v_wait_classes_global_by_latency.test:10
SELECT * FROM sys.wait_classes_global_by_latency;
--#
-- source: suite/sysschema/t/v_waits_by_host_by_latency.test:10
SELECT * FROM sys.waits_by_host_by_latency;
--#
-- source: suite/sysschema/t/v_waits_by_user_by_latency.test:10
SELECT * FROM sys.waits_by_user_by_latency;
--#
-- source: suite/sysschema/t/v_waits_global_by_latency.test:10
SELECT * FROM sys.waits_global_by_latency;
--#
-- source: suite/sysschema/t/version_functions.test:26
SELECT @my_version = SUBSTRING(VERSION(), 1, CHAR_LENGTH(@my_version));
--#
-- source: suite/test_service_sql_api/t/test_session_attach.test:12
SONAME '$TEST_SESSION_ATTACH';
--#
-- source: suite/test_service_sql_api/t/test_session_attach.test:17
select execute_test();
--#
-- source: suite/test_service_sql_api/t/test_session_detach.test:3
CREATE TABLE t_int (c1  TINYINT,
                    c2  SMALLINT,
                    c3  MEDIUMINT,
                    c4  INT,
                    c5  INTEGER,
                    c6  SMALLINT UNSIGNED,
                    c7  MEDIUMINT UNSIGNED,
                    c8  INT UNSIGNED,
                    c9  INTEGER);
--#
-- source: suite/test_service_sql_api/t/test_session_detach.test:13
INSERT INTO t_int VALUES (91,92,93,94,95,96,97,98,99);
--#
-- source: suite/test_service_sql_api/t/test_session_detach.test:14
INSERT INTO t_int VALUES (81,82,83,84,85,86,87,88,89);
--#
-- source: suite/test_service_sql_api/t/test_session_detach.test:15
INSERT INTO t_int VALUES (71,72,73,74,75,76,77,78,79);
--#
-- source: suite/test_service_sql_api/t/test_session_detach.test:17
SELECT * FROM t_int order by c1;
--#
-- source: suite/test_service_sql_api/t/test_session_detach.test:41
DROP TABLE IF EXISTS t_int;
--#
-- source: suite/test_service_sql_api/t/test_session_general_log.test:26
SELECT plugin_name FROM information_schema.plugins WHERE plugin_name LIKE 'test_session_in_thd';
--#
-- source: suite/test_service_sql_api/t/test_session_general_log.test:48
CREATE TABLE t1 (c1 TEXT, c2 TEXT);
--#
-- source: suite/test_service_sql_api/t/test_session_general_log.test:54
SELECT count(*) FROM t1 WHERE c2 LIKE '%Connect%';
--#
-- source: suite/test_service_sql_api/t/test_session_general_log.test:55
SELECT count(*) FROM t1 WHERE c2 LIKE '%Quit%';
--#
-- source: suite/test_service_sql_api/t/test_session_general_log.test:56
SELECT count(*) >= 36 FROM mysql.general_log WHERE command_type IN ('Connect','Quit') AND user_host NOT LIKE '%mysql.session%';
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:13
CREATE TABLE t_bigint (c1  BIGINT,
                       c2  BIGINT UNSIGNED);
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:16
CREATE TABLE t_real (c1 REAL UNSIGNED,
                     c2 DOUBLE UNSIGNED,
                     c3 FLOAT UNSIGNED,
                     c4 DECIMAL UNSIGNED,
                     c5 NUMERIC UNSIGNED,
                     c6 DOUBLE,
                     c7 FLOAT,
                     c8 DECIMAL,
                     c9 NUMERIC);
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:26
CREATE TABLE t_date (c1 DATE,
                     c2 TIME,
                     c3 TIMESTAMP,
                     c4 DATETIME,
                     c5 YEAR);
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:32
CREATE TABLE t_char (c1 CHAR(32),
                     c2 VARCHAR(128) BINARY,
                     c3 VARCHAR(128),
                     c4 BINARY(128),
                     c5 VARBINARY(2048));
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:38
CREATE TABLE t_lob (c1  TINYBLOB,
                    c2  BLOB,
                    c3  MEDIUMBLOB,
                    c4  LONGBLOB,
                    c5  TINYTEXT,
                    c6  TEXT,
                    c7  MEDIUMTEXT,
                    c8  LONGTEXT,
                    c9  TINYTEXT BINARY,
                    c10 TEXT BINARY,
                    c11 MEDIUMTEXT BINARY,
                    c12 LONGTEXT BINARY);
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:51
CREATE TABLE t_spec (c1 BIT(16),
                     c2 ENUM('v1','v2','v3'),
                     c3 SET('v1','v2','v3'));
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:56
INSERT INTO t_int VALUES (91,92,93,94,95,96,97,98,99),(81,82,83,84,85,86,87,88,89);
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:58
INSERT INTO t_bigint VALUES (91,92),(81,82);
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:60
INSERT INTO t_real VALUES (8.51,8.52,8.53,8.54,8.55,8.56,8.57,8.58,8.59);
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:62
INSERT INTO t_real VALUES (9.51,9.52,9.53,9.54,9.55,9.56,9.57,9.58,9.59);
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:64
INSERT INTO t_date VALUES ('2015-07-06','20:15','2015-12-31 14:59:48','2014-11-30 13:58:47','2015');
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:66
INSERT INTO t_date VALUES ('2015-07-07','20:17','2013-12-31 17:59:47','2012-10-31 15:57:47','2010');
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:68
INSERT INTO t_char VALUES ('char-text','varchar-binary-text\nnext line','varchar-text','binary-text\nnext line','varbinary-text\nline 1\nline 2');
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:70
INSERT INTO t_char VALUES ('2char-text','2varchar-binary-text\nnext line','2varchar-text','2binary-text\nnext line','2varbinary-text\nline 1\nline 2');
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:72
INSERT INTO t_lob  VALUES ('tinyblob-text readable','blob-text readable','mediumblob-text readable',
                           'longblob-text readable','tinytext','text','mediumtext','longtext',
                           'tinytext-binary\nnext line','text-binary\nnext line',
                           'mediumtext-binary\nnext line','longtext-binary \nnext line');
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:77
INSERT INTO t_lob  VALUES ('2tinyblob-text readable','2blob-text readable','2mediumblob-text readable',
                           '2longblob-text readable','2tinytext','2text','2mediumtext','2longtext',
                           '2tinytext-binary\nnext line','2text-binary\nnext line',
                           '2mediumtext-binary\nnext line','2longtext-binary \nnext line');
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:82
INSERT INTO t_spec VALUES ( b'111', 'v1', 'v1');
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:84
SELECT * FROM t_int ;
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:85
SELECT * FROM t_bigint ;
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:86
SELECT * FROM t_real;
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:87
SELECT * FROM t_date;
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:90
SELECT c3 FROM t_char;
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:93
SELECT c5,c6,c7,c8 FROM t_lob ;
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:95
SELECT * FROM t_spec;
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:121
DROP TABLE IF EXISTS t_bigint;
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:122
DROP TABLE IF EXISTS t_real;
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:123
DROP TABLE IF EXISTS t_date;
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:124
DROP TABLE IF EXISTS t_char;
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:125
DROP TABLE IF EXISTS t_lob;
--#
-- source: suite/test_service_sql_api/t/test_sql_2_sessions.test:126
DROP TABLE IF EXISTS t_spec;
--#
-- source: suite/test_service_sql_api/t/test_sql_all_col_types.test:15
CREATE TABLE t_real (c1 REAL UNSIGNED,
                     c2 DOUBLE UNSIGNED,
                     c3 FLOAT UNSIGNED,
                     c4 DOUBLE,
                     c5 FLOAT);
--#
-- source: suite/test_service_sql_api/t/test_sql_all_col_types.test:21
CREATE TABLE t_dec  (c1 DECIMAL(4,2) UNSIGNED,
                     c2 NUMERIC(4,2) UNSIGNED,
                     c3 DECIMAL(4,2),
                     c4 NUMERIC(4,2));
--#
-- source: suite/test_service_sql_api/t/test_sql_all_col_types.test:51
CREATE TABLE t_spec (c1 BIT(16),
                     c2 ENUM('v1','v2','v3'),
                     c3 SET('v1','v2','v3'),
                     c4 GEOMETRY);
--#
-- source: suite/test_service_sql_api/t/test_sql_all_col_types.test:57
INSERT INTO t_bigint VALUES (91,92);
--#
-- source: suite/test_service_sql_api/t/test_sql_all_col_types.test:58
INSERT INTO t_real VALUES (9.51,9.52,9.53,9.54,9.55);
--#
-- source: suite/test_service_sql_api/t/test_sql_all_col_types.test:59
INSERT INTO t_dec VALUES (9.51,9.52,9.53,9.54);
--#
-- source: suite/test_service_sql_api/t/test_sql_all_col_types.test:66
INSERT INTO t_spec VALUES ( b'111', 'v1', 'v1', ST_GEOMFROMTEXT('MULTIPOINT(0 0,2 2,4 4,6 6,8 8,10 10)'));
--#
-- source: suite/test_service_sql_api/t/test_sql_all_col_types.test:72
SELECT * FROM t_dec;
--#
-- source: suite/test_service_sql_api/t/test_sql_all_col_types.test:78
SELECT c2,c3 FROM t_spec;
--#
-- source: suite/test_service_sql_api/t/test_sql_all_col_types.test:104
DROP TABLE IF EXISTS t_dec;
--#
-- source: suite/test_service_sql_api/t/test_sql_all_col_types.test:107
DROP TABLE IF EXISTS t_lob ;
--#
-- source: suite/test_service_sql_api/t/test_sql_commit.test:6
CREATE TABLE t1(c1 INT NOT NULL, c2 INT, PRIMARY KEY(c1));
--#
-- source: suite/test_service_sql_api/t/test_sql_commit.test:7
INSERT INTO t1 VALUES (1,1), (2,2), (3,1), (4,2), (5,1), (6,2), (7,3);
--#
-- source: suite/test_service_sql_api/t/test_sql_errors.test:101
SELECT * FROM information_schema.processlist ORDER BY id;
--#
-- source: suite/test_service_sql_api/t/test_sql_general_log.test:83
CREATE TABLE t1 (c1 TEXT, c2 TEXT, c3 TEXT);
--#
-- source: suite/test_service_sql_api/t/test_sql_general_log.test:89
SELECT c3 FROM t1 WHERE c3 LIKE '%FROM test.t_int%';
--#
-- source: suite/test_service_sql_api/t/test_sql_general_log.test:90
SELECT c3 FROM t1 WHERE c3 LIKE '%FROM test.t_bigint%';
--#
-- source: suite/test_service_sql_api/t/test_sql_general_log.test:95
SELECT argument FROM mysql.general_log WHERE command_type = 'Query' AND 
                                      (argument LIKE '%FROM test.t_int%' OR
                                       argument LIKE '%FROM test.t_bigint%');
--#
-- source: suite/test_service_sql_api/t/test_sql_general_log.test:99
SELECT count(*) FROM mysql.general_log WHERE command_type = 'Connect';
--#
-- source: suite/test_service_sql_api/t/test_sql_general_log.test:100
SELECT count(*) FROM mysql.general_log WHERE command_type = 'Quit';
--#
-- source: suite/test_service_sql_api/t/test_sql_general_log.test:110
DROP TABLE t_real;
--#
-- source: suite/test_service_sql_api/t/test_sql_lock.test:3
CREATE TABLE t1(c1 INT NOT NULL, c2 INT);
--#
-- source: suite/test_service_sql_api/t/test_sql_lock.test:7
CREATE TABLE t2(c1 INT NOT NULL, c2 INT, PRIMARY KEY(c1));
--#
-- source: suite/test_service_sql_api/t/test_sql_lock.test:8
INSERT INTO t2 VALUES (1,1), (2,2), (3,1), (4,2), (5,1), (6,2), (7,3);
--#
-- source: suite/test_service_sql_api/t/test_sql_processlist.test:4
SELECT * FROM information_schema.processlist WHERE command LIKE 'query';
--#
-- source: suite/test_service_sql_api/t/test_sql_shutdown.test:13
SELECT count(*) FROM information_schema.processlist WHERE info LIKE 'PLUGIN%';
--#
-- source: suite/test_service_sql_api/t/test_sql_shutdown.test:56
SELECT plugin_name, plugin_status, plugin_type,
       plugin_description, load_option
FROM information_schema.plugins
WHERE plugin_name LIKE "test_sql_shutdown";
--#
-- source: suite/test_service_sql_api/t/test_sql_sqlmode.test:4
CREATE TABLE t1(a varchar(20) not null, b varchar(20));
--#
-- source: suite/test_service_sql_api/t/test_sql_sqlmode.test:5
CREATE TABLE t2(a varchar(20) null, b varchar(20));
--#
-- source: suite/test_service_sql_api/t/test_sql_sqlmode.test:47
SELECT CAST(0 AS UNSIGNED) - 1;
--#
-- source: suite/test_service_sql_api/t/test_sql_stored_procedures_functions.test:5
CREATE TABLE t (c1 INT,
                c2 DATE,
                c3 VARCHAR(128));
--#
-- source: suite/test_service_sql_api/t/test_sql_stored_procedures_functions.test:11
CREATE PROCEDURE proc()
BEGIN
  INSERT INTO t VALUES (1, '2015-07-06', 'abc');
  INSERT INTO t VALUES (2, '2015-07-07', 'def');
  INSERT INTO t VALUES (3, '2015-07-08', 'ijk');
  INSERT INTO t VALUES (4, '2015-07-09', 'lmn');
  INSERT INTO t VALUES (5, '2015-07-10', 'opq');
END |

CREATE PROCEDURE sp_no_results()
BEGIN
END|

CREATE PROCEDURE sp_one_result()
BEGIN
  select 1;
END|

CREATE PROCEDURE sp_two_results()
BEGIN
  select 1;
  select 2;
END|

CREATE PROCEDURE sp_no_results_out(OUT a int)
BEGIN
  set a=123;
END|

CREATE PROCEDURE sp_one_result_out(OUT a int)
BEGIN
  set a=234;
  select 1;
END|

CREATE PROCEDURE sp_two_results_out(OUT a int)
BEGIN
  set a=456;
  select 1;
  select 2;
END|

CREATE PROCEDURE sp_with_error()
BEGIN
  show tables from `invalid`;
END|

CREATE PROCEDURE sp_result_error()
BEGIN
  select 5;
  show tables from `invalid`;
END|

DELIMITER ;|

--echo 
DELIMITER;
--#
-- source: suite/test_service_sql_api/t/test_sql_views_triggers.test:6
CREATE TABLE t1(c1 INT, c2 VARCHAR(128));
--#
-- source: suite/test_service_sql_api/t/test_sql_views_triggers.test:7
INSERT INTO t1 VALUES (1, 'aaa'), (2, 'bbb'), (3, 'ccc');
--#
-- source: suite/test_service_sql_api/t/test_sql_views_triggers.test:13
CREATE TABLE t2(c1 INT, c2 VARCHAR(128));
--#
-- source: suite/test_service_sql_api/t/test_sql_views_triggers.test:37
SELECT VIEW_DEFINITION FROM INFORMATION_SCHEMA.VIEWS WHERE TABLE_SCHEMA = 'test' AND TABLE_NAME = 'v1';
--#
-- source: suite/test_service_sql_api/t/test_sql_views_triggers.test:43
SELECT TRIGGER_NAME FROM INFORMATION_SCHEMA.TRIGGERS WHERE TRIGGER_SCHEMA = 'test' AND TRIGGER_NAME = 'trig';
--#
-- source: suite/test_service_sql_api/t/test_sql_views_triggers.test:46
UPDATE t1 SET c2 = 'abcde' WHERE c1 = 1;
--#
-- source: suite/test_service_sql_api/t/test_sql_views_triggers.test:57
DROP TRIGGER trig;
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:22
SELECT VARIABLE_NAME, VARIABLE_VALUE FROM performance_schema.global_status
  WHERE VARIABLE_NAME like 'test_event_tracking_consumer%' AND
        VARIABLE_VALUE > 0;
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:34
SELECT configure_event_tracking_filter("event_tracking_parse", 0);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:41
SELECT configure_event_tracking_filter("event_tracking_parse", 2);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:48
SELECT configure_event_tracking_filter("event_tracking_parse", 1);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:53
SELECT configure_event_tracking_filter("event_tracking_parse", @event_tracking_parse_all);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:61
SELECT configure_event_tracking_filter("event_tracking_global_variable", 0);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:68
SELECT configure_event_tracking_filter("event_tracking_global_variable", 2);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:75
SELECT configure_event_tracking_filter("event_tracking_global_variable", 1);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:80
SELECT configure_event_tracking_filter("event_tracking_global_variable", @event_tracking_global_variable_all);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:88
SELECT configure_event_tracking_filter("event_tracking_stored_program", 0);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:92
SELECT configure_event_tracking_filter("event_tracking_stored_program", @event_tracking_stored_program_all);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:100
SELECT configure_event_tracking_filter("event_tracking_query", 0);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:107
SELECT configure_event_tracking_filter("event_tracking_query", 14);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:114
SELECT configure_event_tracking_filter("event_tracking_query", 13);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:121
SELECT configure_event_tracking_filter("event_tracking_query", 11);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:128
SELECT configure_event_tracking_filter("event_tracking_query", 7);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:133
SELECT configure_event_tracking_filter("event_tracking_query", @event_tracking_query_all);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:141
SELECT configure_event_tracking_filter("event_tracking_general", 0);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:148
SELECT configure_event_tracking_filter("event_tracking_general", 14);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:155
SELECT configure_event_tracking_filter("event_tracking_general", 13);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:162
SELECT configure_event_tracking_filter("event_tracking_general", 11);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:169
SELECT configure_event_tracking_filter("event_tracking_general", 7);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:174
SELECT configure_event_tracking_filter("event_tracking_general", @event_tracking_general_all);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:182
SELECT configure_event_tracking_filter("event_tracking_table_access", 0);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:189
SELECT configure_event_tracking_filter("event_tracking_table_access", 14);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:196
SELECT configure_event_tracking_filter("event_tracking_table_access", 13);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:203
SELECT configure_event_tracking_filter("event_tracking_table_access", 11);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:210
SELECT configure_event_tracking_filter("event_tracking_table_access", 7);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:215
SELECT configure_event_tracking_filter("event_tracking_table_access", @event_tracking_table_access_all);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:223
SELECT configure_event_tracking_filter("event_tracking_authentication", 0);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:230
SELECT configure_event_tracking_filter("event_tracking_authentication", 30);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:237
SELECT configure_event_tracking_filter("event_tracking_authentication", 29);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:244
SELECT configure_event_tracking_filter("event_tracking_authentication", 27);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:251
SELECT configure_event_tracking_filter("event_tracking_authentication", 23);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:258
SELECT configure_event_tracking_filter("event_tracking_authentication", 15);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:263
SELECT configure_event_tracking_filter("event_tracking_authentication", @event_tracking_authentication_all);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:271
SELECT configure_event_tracking_filter("event_tracking_connection", 0);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:277
SELECT configure_event_tracking_filter("event_tracking_connection", 14);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:283
SELECT configure_event_tracking_filter("event_tracking_connection", 13);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:289
SELECT configure_event_tracking_filter("event_tracking_connection", 11);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:295
SELECT configure_event_tracking_filter("event_tracking_connection", 7);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:299
SELECT configure_event_tracking_filter("event_tracking_connection", @event_tracking_connection_all);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:307
SELECT configure_event_tracking_filter("event_tracking_message", 0);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:314
SELECT configure_event_tracking_filter("event_tracking_message", 2);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:321
SELECT configure_event_tracking_filter("event_tracking_message", 1);
--#
-- source: suite/test_services/t/test_event_tracking_consumer.test:326
SELECT configure_event_tracking_filter("event_tracking_message", @event_tracking_message_all);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:9
CREATE TABLE my_table (id int NOT NULL AUTO_INCREMENT, col_a VARCHAR(10), col_b VARCHAR(10), col_c INT, col_d DOUBLE, PRIMARY KEY (id));
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:10
INSERT INTO my_table (col_a, col_b, col_c, col_d) VALUES ("row_a", "12", 11, 1.1);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:11
INSERT INTO my_table (col_a, col_b, col_c, col_d) VALUES ("row_b", "13", 12, 1.2);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:12
INSERT INTO my_table (col_a, col_b, col_c, col_d) VALUES ("row_c", "14", 13, 1.3);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:13
INSERT INTO my_table (col_a, col_b, col_c, col_d) VALUES ("row_d", "15", 14, 1.4);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:14
INSERT INTO my_table (col_a, col_b, col_c, col_d) VALUES ("row_a", "12", 12, 1.2);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:15
INSERT INTO my_table (col_a, col_b, col_c, col_d) VALUES ("row_b", "13", 13, 1.3);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:16
INSERT INTO my_table (col_a, col_b, col_c, col_d) VALUES ("row_c", "14", 14, 1.4);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:17
INSERT INTO my_table (col_a, col_b, col_c, col_d) VALUES ("row_a", "13", 13, 1.3);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:18
INSERT INTO my_table (col_a, col_b, col_c, col_d) VALUES ("row_b", "14", 14, 1.4);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:19
INSERT INTO my_table (col_a, col_b, col_c, col_d) VALUES ("row_c", "15", 15, 1.5);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:20
INSERT INTO my_table (col_a, col_b, col_c, col_d) VALUES ("row_a", "", NULL, 1.4);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:21
INSERT INTO my_table (col_a, col_b, col_c, col_d) VALUES ("row_a", "", NULL, 1.5);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:22
INSERT INTO my_table (col_a, col_b, col_c, col_d) VALUES ("row_a", "15", 15, NULL);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:23
SELECT * FROM my_table;
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:28
SELECT test_execute_prepared_statement("SHOW DATABASES");
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:35
SELECT test_execute_prepared_statement("SHOW DTBASE;");
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:40
SELECT test_execute_prepared_statement("SELECT * FROM mle_db.my_table WHERE col_c = ?", 12);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:41
SELECT test_execute_prepared_statement("SELECT * FROM mle_db.my_table WHERE col_c > ?", 12);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:42
SELECT test_execute_prepared_statement("SELECT * FROM mle_db.my_table WHERE col_a = ?", "row_a");
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:43
SELECT test_execute_prepared_statement("SELECT * FROM mle_db.my_table WHERE col_d = ?", 1.3E0);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:46
SELECT test_execute_prepared_statement("SELECT * FROM mle_db.my_table WHERE col_d = ?", 12);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:54
SELECT test_execute_prepared_statement("SELECT * FROM mle_db.my_table WHERE col_b = ?", 12);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:55
SELECT test_execute_prepared_statement("SELECT * FROM mle_db.my_table WHERE col_c = ?", "12");
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:64
SELECT test_execute_prepared_statement("SELECT * FROM mle_db.my_table WHERE col_b = ?");
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:66
SELECT test_execute_prepared_statement("SELECT * FROM mle_db.my_table WHERE col_c = ?");
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:69
SELECT test_execute_prepared_statement("SELECT * FROM mle_db.my_table WHERE col_a = ? AND col_c > ?", "row_a", 11);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:70
SELECT test_execute_prepared_statement("SELECT col_a, ?, col_c FROM mle_db.my_table WHERE col_a = ? AND col_c > ?", "col_b", "row_a", 11);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:113
DROP TABLE my_table;
--#
-- source: suite/test_services/t/test_execute_regular_statement.test:10
SELECT test_execute_regular_statement("SHOW DATABASES");
--#
-- source: suite/test_services/t/test_execute_regular_statement.test:19
CREATE TABLE my_table (col_a VARCHAR(10), col_b VARCHAR(10), col_c INT, col_d DOUBLE);
--#
-- source: suite/test_services/t/test_execute_regular_statement.test:20
insert into my_table (col_a, col_b, col_c, col_d) values ("row_1_a", "row_1_b", 11, 1.1);
--#
-- source: suite/test_services/t/test_execute_regular_statement.test:21
insert into my_table (col_a, col_b, col_c, col_d) values ("row_2_a", "row_2_b", 12, 1.2);
--#
-- source: suite/test_services/t/test_execute_regular_statement.test:22
SELECT * FROM mle_db.my_table;
--#
-- source: suite/test_services/t/test_execute_regular_statement.test:23
SELECT test_execute_regular_statement("SELECT * FROM mle_db.my_table");
--#
-- source: suite/test_services/t/test_execute_regular_statement.test:25
SELECT test_execute_regular_statement("INSERT INTO my_table (col_a, col_b, col_c, col_d) VALUES ('row_3_a', 'row_3_b', 13, 1.3)");
--#
-- source: suite/test_services/t/test_execute_regular_statement.test:31
SELECT test_execute_regular_statement("SELECT DATABASE()");
--#
-- source: suite/test_services/t/test_execute_regular_statement.test:33
SELECT test_execute_regular_statement("CREATE TABLE mle_db.my_table2 (id INT NOT NULL AUTO_INCREMENT, col_b VARCHAR(10), col_c INT, col_d DOUBLE, PRIMARY KEY(id));");
--#
-- source: suite/test_services/t/test_execute_regular_statement.test:34
SELECT test_execute_regular_statement("insert into my_table2 (col_b, col_c, col_d) values ('row_1_b', 11, 1.1);");
--#
-- source: suite/test_services/t/test_execute_regular_statement.test:35
SELECT test_execute_regular_statement("insert into my_table2 (col_b, col_c, col_d) values ('row_2_b', 12, 1.2);");
--#
-- source: suite/test_services/t/test_execute_regular_statement.test:36
SELECT test_execute_regular_statement("insert into my_table2 (col_b, col_c, col_d) values ('row_3_b', 13, 1.3);");
--#
-- source: suite/test_services/t/test_execute_regular_statement.test:38
SELECT * FROM mle_db.my_table2;
--#
-- source: suite/test_services/t/test_execute_regular_statement.test:41
CREATE PROCEDURE multiple_queries() 
BEGIN
SELECT test_execute_regular_statement("SELECT * FROM mle_db.my_table");
SELECT test_execute_regular_statement("SELECT * FROM mle_db.my_table2");
END$$
DELIMITER ;$$

CALL multiple_queries();

--echo 

SET SESSION DEBUG = '+d,attribute_set';

SELECT test_execute_regular_statement("SELECT * FROM mle_db.my_table WHERE col_c = 12");

SET SESSION DEBUG = '-d,attribute_set';

SET SESSION DEBUG = '+d,attribute_get';

SELECT test_execute_regular_statement("SELECT * FROM mle_db.my_table WHERE col_c = 12");

SET SESSION DEBUG = '-d,attribute_get';

SELECT test_execute_regular_statement("DROP PROCEDURE multiple_queries;");
SELECT test_execute_regular_statement("DROP TABLE my_table;");
SELECT test_execute_regular_statement("DROP TABLE my_table2;");
SELECT test_execute_regular_statement("DROP DATABASE mle_db;");

SET DEBUG='-d,skip_statement_execution_within_UDF_check';
UNINSTALL COMPONENT "file://component_test_execute_regular_statement";
--#
-- source: suite/test_services/t/test_host_application_signal_component.test:11
SELECT test_shutdown_signal(2);
--#
-- source: suite/test_services/t/test_host_application_signal_plugin.test:21
SELECT test_shutdown_signal_udf(2);
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:4
SELECT test_mysql_command_services_udf();
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:7
SELECT test_mysql_command_services_udf("select 1+1");
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:10
SELECT test_mysql_command_services_udf("select 1.3+1.2");
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:13
SELECT test_mysql_command_services_udf("SELECT TIMESTAMP('2003-12-31')");
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:16
SELECT test_mysql_command_services_udf("SELECT FROM_DAYS(730669)");
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:20
SELECT test_mysql_command_services_udf("SELECT CURTIME()");
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:23
CREATE TABLE test.t1 (c1 int, c2 char(13));
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:24
INSERT INTO test.t1 VALUES (1, "foo"), (2, "bar"), (3, "zap");
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:26
SELECT test_mysql_command_services_udf("SELECT * FROM test.t1");
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:28
CREATE TABLE test.t2 (c1 int, c2 float);
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:29
INSERT INTO test.t2 VALUES (1, 1.1), (2, 2.2), (3, 3.3);
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:31
SELECT test_mysql_command_services_udf("SELECT * FROM test.t2");
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:33
CREATE TABLE test.t3 (c1 int, c2 double);
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:34
INSERT INTO test.t3 VALUES (1, 1.11), (2, 2.22), (3, 3.33);
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:36
SELECT test_mysql_command_services_udf("SELECT * FROM test.t3");
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:38
CREATE TABLE test.t4 (c1 int, c2 decimal(5,3));
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:39
INSERT INTO test.t4 VALUES (1, 1.111), (2, 2.222), (3, 3.333);
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:41
SELECT test_mysql_command_services_udf("SELECT * FROM test.t4");
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:45
CREATE TABLE test.t5 (c1 int, c2 varchar(1000));
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:46
INSERT INTO test.t5 VALUES (1, repeat('a',1000));
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:47
SELECT * FROM test.t5;
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:48
SELECT test_mysql_command_services_udf("SELECT * FROM test.t5");
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:52
SELECT test_mysql_command_services_udf("SELECT * FROM mysql.plugin ORDER BY name");
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:56
SELECT test_mysql_command_services_udf("SELECT * FROM information_schema.innodb_tables");
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:59
SELECT test_mysql_command_services_udf("SELECT * FROM information_schema.COLLATION_CHARACTER_SET_APPLICABILITY");
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:63
CREATE TABLE test.t6(c1 int, c2 text);
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:64
INSERT INTO test.t6 VALUES(1, 'FOO');
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:65
SELECT test_mysql_command_services_udf("INSERT INTO test.t6(c2) VALUES('BAR')");
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:66
SELECT test_mysql_command_services_udf("SELECT c1,c2 FROM test.t6");
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:69
SELECT test_mysql_command_services_udf("SELECT 1");
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:70
SELECT test_mysql_command_services_udf("SELECT 1", 2);
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:72
SELECT test_mysql_command_services_apis_udf();
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:73
SELECT test_mysql_command_services_apis_udf("SELECT 1+1");
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:75
DROP TABLE test.my_demo_transaction;
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:89
SELECT test_mysql_command_services_error_code_udf("SELECT * FROM test.no_such_table");
--#
-- source: suite/test_services/t/test_mysql_command_services_component.test:93
SELECT test_mysql_command_services_explicit_connect_fail_cleanup_udf();
--#
-- source: suite/test_services/t/test_mysql_command_services_plugin.test:6
SELECT PLUGIN_STATUS FROM INFORMATION_SCHEMA.PLUGINS
  WHERE PLUGIN_NAME='test_services_command_services';
--#
-- source: suite/test_services/t/test_mysql_command_services_plugin.test:10
SELECT test_command_service_udf("select 1+1");
--#
-- source: suite/test_services/t/test_mysql_command_services_plugin.test:13
SELECT test_command_service_udf("select 1.3+1.2");
--#
-- source: suite/test_services/t/test_mysql_command_services_plugin.test:17
SELECT test_command_service_udf("SELECT * FROM mysql.plugin ORDER BY name");
--#
-- source: suite/test_services/t/test_mysql_command_services_plugin.test:19
SELECT test_command_service_udf();
--#
-- source: suite/test_services/t/test_mysql_current_thread_reader_component.test:11
SELECT test_thd_reader_current_user();
--#
-- source: suite/test_services/t/test_mysql_runtime_error_component.test:13
SELECT test_mysql_runtime_error(0);
--#
-- source: suite/test_services/t/test_mysql_runtime_error_component.test:18
SELECT test_mysql_runtime_error(1);
--#
-- source: suite/test_services/t/test_mysql_runtime_error_component.test:23
SELECT test_mysql_runtime_error(3);
--#
-- source: suite/test_services/t/test_mysql_runtime_error_component.test:28
SELECT test_mysql_runtime_error(4);
--#
-- source: suite/test_services/t/test_mysql_runtime_error_component.test:33
SELECT test_mysql_runtime_error(5);
--#
-- source: suite/test_services/t/test_mysql_runtime_error_component.test:38
SELECT test_mysql_runtime_error(6);
--#
-- source: suite/test_services/t/test_mysql_runtime_error_component.test:43
SELECT test_mysql_runtime_error(7);
--#
-- source: suite/test_services/t/test_mysql_runtime_error_component.test:48
SELECT test_mysql_runtime_error(8);
--#
-- source: suite/test_services/t/test_mysql_runtime_error_component.test:53
SELECT test_mysql_runtime_error(9);
--#
-- source: suite/test_services/t/test_mysql_runtime_error_component.test:58
SELECT test_mysql_runtime_error(10);
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:35
SELECT test_set_system_variable_string(0, NULL, "the_meaning_of_life", "42", "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:39
SELECT test_set_system_variable_string(1, NULL, "the_meaning_of_life", "42", "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:42
SELECT test_set_system_variable_string(0, NULL, "", "42", "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:46
SELECT test_set_system_variable_string(0, NULL, "super_read_only", "gizmo", "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:52
SELECT test_set_system_variable_string(0, NULL, "super_read_only", "on", "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:58
SELECT test_set_system_variable_string(1, NULL, "super_read_only", "off", "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:64
SELECT * FROM performance_schema.persisted_variables WHERE VARIABLE_NAME='super_read_only';
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:67
SELECT test_set_system_variable_string(0, NULL, "super_read_only", "off", "PERSIST");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:70
SELECT VARIABLE_VALUE,@@global.super_read_only
  FROM performance_schema.persisted_variables WHERE VARIABLE_NAME='super_read_only';
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:77
SELECT test_set_system_variable_string(0, NULL, "super_read_only", "on", "PERSIST_ONLY");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:90
SELECT test_set_system_variable_string(0, "test_component", "str_sys_var", "Sample text", "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:100
SELECT test_set_system_variable_string(0, NULL, "super_read_only", "on", NULL);
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:107
SELECT test_set_system_variable_string(1, NULL, "super_read_only", "off", "SESSION");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:114
SELECT test_set_system_variable_string(1, NULL, "super_read_only", "off", "PERSIST_ONLY");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:121
SELECT test_set_system_variable_string(1, NULL, "super_read_only", "off", "PERSIST");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:136
SELECT test_set_system_variable_signed_integer(0, NULL, "the_meaning_of_life", 42, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:140
SELECT test_set_system_variable_signed_integer(1, NULL, "the_meaning_of_life", 42, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:143
SELECT test_set_system_variable_signed_integer(0, NULL, "", 42, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:149
SELECT test_set_system_variable_signed_integer(0, NULL, "connection_memory_limit", 33333333, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:156
SELECT test_set_system_variable_signed_integer(0, NULL, "connection_memory_limit", @ui_max, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:161
SELECT test_set_system_variable_signed_integer(0, NULL, "admin_port", 10000, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:168
SELECT test_set_system_variable_signed_integer(0, NULL, "block_encryption_mode", 10000, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:175
SELECT test_set_system_variable_signed_integer(0, NULL, "init_connect", 42, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:179
SELECT test_set_system_variable_signed_integer(0, NULL, "super_read_only", 10000, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:185
SELECT test_set_system_variable_signed_integer(0, NULL, "super_read_only", 0, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:191
SELECT * FROM performance_schema.persisted_variables WHERE VARIABLE_NAME='connection_memory_limit';
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:194
SELECT test_set_system_variable_signed_integer(0, NULL, "connection_memory_limit", 44444444, "PERSIST");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:197
SELECT VARIABLE_VALUE,@@global.connection_memory_limit
  FROM performance_schema.persisted_variables WHERE VARIABLE_NAME='connection_memory_limit';
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:204
SELECT test_set_system_variable_signed_integer(0, NULL, "connection_memory_limit", 55555555, "PERSIST_ONLY");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:214
SELECT test_set_system_variable_signed_integer(0, NULL, "connection_memory_limit", 77777777, NULL);
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:223
SELECT test_set_system_variable_signed_integer(1, NULL, "connection_memory_limit", 88888888, "SESSION");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:229
SELECT test_set_system_variable_signed_integer(0, NULL, "connection_memory_limit", 99999999, "SESSION");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:238
SELECT test_set_system_variable_signed_integer(0, "test_component", "int_sys_var", 1024, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:245
SELECT test_set_system_variable_signed_integer(1, NULL, "connection_memory_limit", 5000000, "PERSIST_ONLY");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:256
SELECT test_set_system_variable_signed_integer(1, NULL, "connection_memory_limit", 5000000, "PERSIST");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:267
SELECT test_set_system_variable_unsigned_integer(0, NULL, "the_meaning_of_life", 42, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:271
SELECT test_set_system_variable_unsigned_integer(1, NULL, "the_meaning_of_life", 42, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:274
SELECT test_set_system_variable_unsigned_integer(0, NULL, "", 42, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:280
SELECT test_set_system_variable_unsigned_integer(0, NULL, "connection_memory_limit", @ui_max, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:283
SELECT @@global.connection_memory_limit = @ui_max;
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:286
SELECT test_set_system_variable_unsigned_integer(0, NULL, "connection_memory_limit", 33333333, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:293
SELECT test_set_system_variable_unsigned_integer(0, NULL, "connection_memory_limit", -100000, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:298
SELECT test_set_system_variable_unsigned_integer(0, NULL, "admin_port", 10000, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:305
SELECT test_set_system_variable_unsigned_integer(0, NULL, "block_encryption_mode", 10000, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:312
SELECT test_set_system_variable_unsigned_integer(0, NULL, "init_connect", 42, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:316
SELECT test_set_system_variable_unsigned_integer(0, NULL, "super_read_only", 10000, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:322
SELECT test_set_system_variable_unsigned_integer(0, NULL, "super_read_only", 1, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:331
SELECT test_set_system_variable_unsigned_integer(0, NULL, "connection_memory_limit", 44444444, "PERSIST");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:341
SELECT test_set_system_variable_unsigned_integer(0, NULL, "connection_memory_limit", 55555555, "PERSIST_ONLY");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:351
SELECT test_set_system_variable_unsigned_integer(0, NULL, "connection_memory_limit", 77777777, NULL);
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:360
SELECT test_set_system_variable_unsigned_integer(1, NULL, "connection_memory_limit", 88888888, "SESSION");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:366
SELECT test_set_system_variable_unsigned_integer(0, NULL, "connection_memory_limit", 99999999, "SESSION");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:375
SELECT test_set_system_variable_unsigned_integer(0, "test_component", "uint_sys_var", 100000, "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:382
SELECT test_set_system_variable_unsigned_integer(1, NULL, "connection_memory_limit", 6000000, "PERSIST_ONLY");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:389
SELECT test_set_system_variable_unsigned_integer(1, NULL, "connection_memory_limit", 6000000, "PERSIST");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:400
SELECT test_set_system_variable_default(0, NULL, "the_meaning_of_life", "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:404
SELECT test_set_system_variable_default(1, NULL, "the_meaning_of_life", "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:407
SELECT test_set_system_variable_default(0, NULL, "", "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:411
SELECT test_set_system_variable_default(0, NULL, "admin_port", "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:414
SELECT test_set_system_variable_default(0, NULL, "connection_memory_limit", "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:417
SELECT @@global.connection_memory_limit=@ui_max;
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:423
SELECT test_set_system_variable_default(0, NULL, "lc_messages", "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:429
SELECT test_set_system_variable_default(0, NULL, "super_read_only", "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:438
SELECT test_set_system_variable_default(1, NULL, "connection_memory_limit", "SESSION");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:444
SELECT test_set_system_variable_default(0, NULL, "connection_memory_limit", "SESSION");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:447
SELECT @@session.connection_memory_limit=@ui_max;
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:456
SELECT test_set_system_variable_default(0, NULL, "connection_memory_limit", "PERSIST");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:459
SELECT VARIABLE_VALUE=@ui_max,@@global.connection_memory_limit=@ui_max
  FROM performance_schema.persisted_variables WHERE VARIABLE_NAME='connection_memory_limit';
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:469
SELECT test_set_system_variable_default(0, NULL, "connection_memory_limit", "PERSIST_ONLY");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:472
SELECT VARIABLE_VALUE=@ui_max,@@global.connection_memory_limit
  FROM performance_schema.persisted_variables WHERE VARIABLE_NAME='connection_memory_limit';
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:482
SELECT test_set_system_variable_default(0, "test_component", "uint_sys_var", "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:492
SELECT test_set_system_variable_default(1, NULL, "connection_memory_limit", "PERSIST_ONLY");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:499
SELECT test_set_system_variable_default(1, NULL, "connection_memory_limit", "PERSIST");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:510
SELECT test_set_global_variable_attributes(NULL, "super_read_only", "reason", "testing");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:516
SELECT test_set_system_variable_string(0, NULL, "offline_mode", "on", "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:517
SELECT test_set_global_variable_attributes(NULL, "offline_mode", "when", "today", "reason", "API request");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:529
SELECT test_get_global_variable_attributes(NULL, "offline_mode", NULL);
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:532
SELECT test_set_global_variable_attributes(NULL, "offline_mode", NULL, NULL);
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:533
SELECT test_set_global_variable_attributes(NULL, "offline_mode", "when", "yesterday");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:551
SELECT test_get_global_variable_attributes(NULL, "super_read_only", NULL);
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:554
SELECT test_set_system_variable_string(0, NULL, "super_read_only", "off", "GLOBAL");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:563
SELECT test_set_global_variable_attributes(NULL, "warning_count", "reason", "should fail");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:569
SELECT test_set_global_variable_attributes(NULL, "offline_mode", "additional", "explanation");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:575
SELECT test_get_global_variable_attributes(NULL, "offline_mode", "when");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:578
SELECT test_get_global_variable_attributes(NULL, "offline_mode", "invalid");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:581
SELECT test_set_global_variable_attributes(NULL, "offline_mode", "attribute_name_was_toooooo_loooooooong", "value");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:587
SELECT test_set_global_variable_attributes(NULL, "offline_mode", "attribute", RPAD("Too long value", 1025,'e'));
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:593
SELECT test_set_global_variable_attributes(NULL, "offline_mode", "", "value");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:605
SELECT test_set_global_variable_attributes(NULL, "offline_mode", "reason", "something happened");
--#
-- source: suite/test_services/t/test_services_plugin_registry.test:14
SELECT PLUGIN_STATUS FROM INFORMATION_SCHEMA.PLUGINS
  WHERE PLUGIN_NAME='test_services_plugin_registry';
--#
-- source: suite/test_services/t/test_services_plugin_registry.test:20
CREATE TABLE t1 (c1 varchar(30), c2 TEXT, c3 TEXT, c4 TEXT);
--#
-- source: suite/test_services/t/test_services_plugin_registry.test:24
FIELDS TERMINATED BY ' [';
--#
-- source: suite/test_services/t/test_services_plugin_registry.test:26
SELECT replace(concat('[',c2,' [',c3,' [',c4),'\r','') AS msg FROM t1 WHERE c4 LIKE '%test_services_plugin_registry %';
--#
-- source: suite/test_services/t/test_services_threaded.test:41
SELECT replace(concat('[',c2,' [',c3,' [',c4),'\r','') AS msg FROM t1 WHERE c4 LIKE '%test_services_threaded%';
--#
-- source: suite/test_services/t/test_status_var_reader.test:12
SELECT VARIABLE_NAME, VARIABLE_VALUE, test_get_status_var(VARIABLE_NAME, 0)
  FROM performance_schema.global_status
  WHERE VARIABLE_VALUE = test_get_status_var(VARIABLE_NAME, 0) AND
     VARIABLE_NAME IN (
        'Bytes_received',
        'Bytes_sent');
--#
-- source: suite/test_services/t/test_status_var_reader.test:23
SELECT VARIABLE_NAME, VARIABLE_VALUE, test_get_status_var(VARIABLE_NAME, 0)
  FROM performance_schema.global_status
  WHERE VARIABLE_VALUE <> test_get_status_var(VARIABLE_NAME, 0) AND
     VARIABLE_NAME NOT IN (
        'Bytes_received',
        'Bytes_sent',
        'Handler_commit',
        'Handler_external_lock',
        'Handler_write',
        'Handler_read_key',
        'Handler_read_next',
        'Handler_read_rnd_next',
        'Created_tmp_disk_tables',
        'Created_tmp_tables',
        'Handler_read_first',
        'Com_stmt_reprepare');
--#
-- source: suite/test_services/t/test_status_var_reader.test:43
SELECT VARIABLE_NAME, VARIABLE_VALUE, test_get_status_var(VARIABLE_NAME, 1)
  FROM performance_schema.session_status
  WHERE VARIABLE_VALUE <> test_get_status_var(VARIABLE_NAME, 1) AND
     VARIABLE_NAME NOT IN (
        'Bytes_received',
        'Bytes_sent',
        'Handler_commit',
        'Handler_external_lock',
        'Handler_write',
        'Handler_read_key',
        'Handler_read_next',
        'Handler_read_rnd_next',
        'Created_tmp_disk_tables',
        'Created_tmp_tables',
        'Handler_read_first',
        'Com_stmt_reprepare');
--#
-- source: suite/test_services/t/test_table_access.test:7
SELECT test_table_access_driver("unknown test");
--#
-- source: suite/test_services/t/test_table_access.test:9
SELECT test_table_access_driver("INSERT-CUSTOMER-STRESS-1");
--#
-- source: suite/test_services/t/test_table_access.test:10
SELECT test_table_access_driver("INSERT-CUSTOMER-STRESS-2");
--#
-- source: suite/test_services/t/test_table_access.test:11
SELECT test_table_access_driver("INSERT-CUSTOMER");
--#
-- source: suite/test_services/t/test_table_access.test:17
CREATE TABLE shop.customer (x integer);
--#
-- source: suite/test_services/t/test_table_access.test:19
SELECT test_table_access_driver("INSERT-CUSTOMER-STRESS-3");
--#
-- source: suite/test_services/t/test_table_access.test:22
DROP TABLE shop.customer;
--#
-- source: suite/test_services/t/test_table_access.test:24
CREATE TABLE shop.customer(x integer, y integer, z integer);
--#
-- source: suite/test_services/t/test_table_access.test:30
CREATE TABLE shop.customer(
  `ID` integer not null,
  `NAME` varchar(50) not null,
  `ADDRESS` varchar(255));
--#
-- source: suite/test_services/t/test_table_access.test:35
SELECT test_table_access_driver("INSERT-CUSTOMER-NO-COMMIT");
--#
-- source: suite/test_services/t/test_table_access.test:37
SELECT * from shop.customer;
--#
-- source: suite/test_services/t/test_table_access.test:39
SELECT test_table_access_driver("INSERT-CUSTOMER-ROLLBACK");
--#
-- source: suite/test_services/t/test_table_access.test:49
SELECT test_table_access_driver("FETCH-ORDER");
--#
-- source: suite/test_services/t/test_table_access.test:51
CREATE TABLE `shop`.`order` (x integer);
--#
-- source: suite/test_services/t/test_table_access.test:55
DROP TABLE `shop`.`order`;
--#
-- source: suite/test_services/t/test_table_access.test:57
CREATE TABLE `shop`.`order` (
  CUSTOMER_ID INTEGER not null,
  ORDER_ID INTEGER not null,
  ORDER_COMMENT VARCHAR(50),
  DATE_CREATED DATE);
--#
-- source: suite/test_services/t/test_table_access.test:65
CREATE TABLE `shop`.`order_line` (y integer);
--#
-- source: suite/test_services/t/test_table_access.test:69
DROP TABLE `shop`.`order_line`;
--#
-- source: suite/test_services/t/test_table_access.test:71
CREATE TABLE `shop`.`order_line` (
  ORDER_ID INTEGER not null,
  LINE_NUM INTEGER not null,
  ITEM_ID INTEGER not null,
  UNIT_PRICE DECIMAL(5,2) not null,
  QTY INTEGER not null);
--#
-- source: suite/test_services/t/test_table_access.test:82
SELECT TABLE_SCHEMA, TABLE_NAME, INDEX_NAME, SEQ_IN_INDEX, COLUMN_NAME, IS_VISIBLE
  FROM INFORMATION_SCHEMA.STATISTICS
  WHERE TABLE_SCHEMA = 'shop'
  ORDER BY TABLE_SCHEMA, TABLE_NAME, INDEX_NAME, SEQ_IN_INDEX;
--#
-- source: suite/test_services/t/test_table_access.test:110
INSERT INTO `shop`.`order` VALUES(1, 1000, 'This is order 1000', '2023-04-01');
--#
-- source: suite/test_services/t/test_table_access.test:111
INSERT INTO `shop`.`order` VALUES(1, 1002, 'This is order 1002', '2048-04-01');
--#
-- source: suite/test_services/t/test_table_access.test:115
INSERT INTO `shop`.`order` VALUES(1, 1001, 'This is order 1001', '2020-12-31');
--#
-- source: suite/test_services/t/test_table_access.test:123
INSERT INTO `shop`.`order_line` VALUES(1000, 1, 888, 12.23, 10);
--#
-- source: suite/test_services/t/test_table_access.test:124
INSERT INTO `shop`.`order_line` VALUES(1000, 2, 777, 34.45, 20);
--#
-- source: suite/test_services/t/test_table_access.test:125
INSERT INTO `shop`.`order_line` VALUES(1000, 3, 666, 8.99, 5);
--#
-- source: suite/test_services/t/test_table_access.test:126
INSERT INTO `shop`.`order_line` VALUES(1002, 1, 555, 100, 1);
--#
-- source: suite/test_services/t/test_table_access.test:127
INSERT INTO `shop`.`order_line` VALUES(1002, 2, 444, 0.99, 1000);
--#
-- source: suite/test_services/t/test_table_access.test:131
INSERT INTO `shop`.`order_line` VALUES(1001, 1, 333, 12, 1);
--#
-- source: suite/test_services/t/test_table_access.test:135
INSERT INTO `shop`.`order_line` VALUES(1001, 2, 222, 24, 5);
--#
-- source: suite/test_services/t/test_table_access.test:141
SELECT test_table_access_driver("INDEX-SCAN");
--#
-- source: suite/test_services/t/test_table_access.test:143
CREATE TABLE `shop`.`warehouse` (BUILDING_ID integer);
--#
-- source: suite/test_services/t/test_table_access.test:147
DROP TABLE `shop`.`warehouse`;
--#
-- source: suite/test_services/t/test_table_access.test:149
CREATE TABLE `shop`.`warehouse` (
  BUILDING_ID integer not null,
  FLOOR_NUMBER integer not null,
  ALLEY_NUMBER integer not null,
  SHELVE_NUMBER integer not null,
  CAPACITY integer not null,
  DESCRIPTION VARCHAR(100));
--#
-- source: suite/test_services/t/test_table_access.test:190
SELECT test_table_access_driver("INDEX-FETCH-B");
--#
-- source: suite/test_services/t/test_table_access.test:191
SELECT test_table_access_driver("INDEX-FETCH-BF");
--#
-- source: suite/test_services/t/test_table_access.test:192
SELECT test_table_access_driver("INDEX-FETCH-BFA");
--#
-- source: suite/test_services/t/test_table_access.test:193
SELECT test_table_access_driver("INDEX-FETCH-BFAS");
--#
-- source: suite/test_services/t/test_table_access.test:195
INSERT INTO `shop`.`warehouse` VALUES(1007, 4, 3, 12, 50, "no comments");
--#
-- source: suite/test_services/t/test_table_access.test:203
INSERT INTO `shop`.`warehouse` VALUES(1007, 4, 3, 11, 150, "no comments");
--#
-- source: suite/test_services/t/test_table_access.test:211
INSERT INTO `shop`.`warehouse` VALUES(1003, 4, 3, 11, 250, "no comments");
--#
-- source: suite/test_services/t/test_table_access.test:212
INSERT INTO `shop`.`warehouse` VALUES(1005, 6, 3, 11, 6311, "no comments");
--#
-- source: suite/test_services/t/test_table_access.test:213
INSERT INTO `shop`.`warehouse` VALUES(1005, 4, 3, 11, 4311, "no comments");
--#
-- source: suite/test_services/t/test_table_access.test:222
INSERT INTO `shop`.`warehouse` VALUES(1005, 5, 7, 18, 5718, "no comments");
--#
-- source: suite/test_services/t/test_table_access.test:223
INSERT INTO `shop`.`warehouse` VALUES(1005, 5, 2, 19, 5219, "no comments");
--#
-- source: suite/test_services/t/test_table_access.test:231
INSERT INTO `shop`.`warehouse` VALUES(1002, 2, 2, 2, 20, "no comments");
--#
-- source: suite/test_services/t/test_table_access.test:232
INSERT INTO `shop`.`warehouse` VALUES(1005, 5, 5, 33, 5533, "no comments");
--#
-- source: suite/test_services/t/test_table_access.test:233
INSERT INTO `shop`.`warehouse` VALUES(1005, 5, 5, 22, 5522, "no comments");
--#
-- source: suite/test_services/t/test_table_access.test:234
INSERT INTO `shop`.`warehouse` VALUES(1005, 5, 5, 11, 11, "no comments");
--#
-- source: suite/test_services/t/test_table_access.test:242
INSERT INTO `shop`.`warehouse` VALUES(1001, 5, 5, 5, 12, "no comments");
--#
-- source: suite/test_services/t/test_table_access.test:243
INSERT INTO `shop`.`warehouse` VALUES(1005, 5, 5, 2, 552, "no comments");
--#
-- source: suite/test_services/t/test_table_access.test:244
INSERT INTO `shop`.`warehouse` VALUES(1005, 5, 5, 7, 557, "no comments");
--#
-- source: suite/test_services/t/test_table_access.test:245
INSERT INTO `shop`.`warehouse` VALUES(1005, 5, 5, 5, 5555, "no comments");
--#
-- source: suite/test_services/t/test_table_access.test:253
DROP TABLE shop.warehouse;
--#
-- source: suite/test_services/t/test_table_access_utf8.test:49
SELECT test_table_access_driver("MATH-INSERT-UTF8MB3");
--#
-- source: suite/test_services/t/test_table_access_utf8.test:56
SELECT test_table_access_driver("MATH-INSERT-UTF8MB4");
--#
-- source: suite/test_services/t/test_udf_aggregate.test:15
SELECT test_udf_aggregate_error(1), test_udf_aggregate_crash(2);
--#
-- source: suite/test_services/t/test_udf_extension_services_component.test:22
SELECT test_args_without_init_deinit_methods("Meow");
--#
-- source: suite/test_services/t/test_udf_registration.test:10
SELECT test_udf_registration_udf();
--#
-- source: suite/thread_pool/t/telemetry_traces_server.test:243
CREATE PROCEDURE SetMemLimit( amount INT )
BEGIN
  SET @@GLOBAL.connection_memory_limit=amount;
END|
DELIMITER ;|
CALL SetMemLimit(33333333);

--echo 
INSTALL COMPONENT "file://component_test_mysql_command_services";
SELECT test_mysql_command_services_udf("SELECT 1+1");
UNINSTALL COMPONENT "file://component_test_mysql_command_services";

--echo 
CREATE TABLE t2 (s1 INT) ENGINE=MEMORY;
--query_attributes activate on
INSERT INTO t2 VALUES (1),(2);
DROP TABLE t2;

--echo 
DELIMITER;
--#
-- source: suite/thread_pool/t/thread_pool_algorithm_basic.test:28
SELECT @some_val <> @default_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_algorithm_basic.test:41
SELECT @@GLOBAL.thread_pool_algorithm = @default_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_algorithm_basic.test:44
SELECT @@SESSION.thread_pool_algorithm = @default_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_algorithm_basic.test:67
SELECT @@GLOBAL.thread_pool_algorithm = VARIABLE_VALUE AS "Expect 1"
FROM performance_schema.global_variables
WHERE VARIABLE_NAME = 'thread_pool_algorithm';
--#
-- source: suite/thread_pool/t/thread_pool_algorithm_basic.test:70
SELECT @@GLOBAL.thread_pool_algorithm = VARIABLE_VALUE AS "Expect 1"
FROM performance_schema.session_variables
WHERE VARIABLE_NAME = 'thread_pool_algorithm';
--#
-- source: suite/thread_pool/t/thread_pool_algorithm_basic.test:80
SELECT @@thread_pool_algorithm = @@GLOBAL.thread_pool_algorithm AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_algorithm_basic.test:88
SELECT thread_pool_algorithm = @@GLOBAL.thread_pool_algorithm;
--#
-- source: suite/thread_pool/t/thread_pool_basic.test:5
SELECT PLUGIN_NAME, PLUGIN_TYPE, PLUGIN_STATUS
FROM INFORMATION_SCHEMA.PLUGINS
WHERE PLUGIN_NAME = 'THREAD_POOL';
--#
-- source: suite/thread_pool/t/thread_pool_connection_report.test:20
SELECT @@GLOBAL.thread_pool_connection_report_interval;
--#
-- source: suite/thread_pool/t/thread_pool_connection_report.test:25
SELECT NOW(6) INTO @now_var;
--#
-- source: suite/thread_pool/t/thread_pool_connection_report.test:45
SELECT SUBSTRING(DATA, 105) FROM performance_schema.error_log
WHERE error_code = 'MY-015509' AND logged > @now_var;
--#
-- source: suite/thread_pool/t/thread_pool_connection_report.test:98
INSERT INTO t2 VALUES (0), (1), (2);
--#
-- source: suite/thread_pool/t/thread_pool_connection_report.test:120
SELECT * FROM performance_schema.tp_connections WHERE ACTIVE_FLAG = 1 AND
(SELECT COUNT(*) > 1 FROM performance_schema.tp_connections WHERE ACTIVE_FLAG = 1);
--#
-- source: suite/thread_pool/t/thread_pool_connection_report.test:197
SELECT SUBSTRING(DATA, 105, 20) FROM performance_schema.error_log
WHERE error_code = 'MY-015509' AND logged > @now_var;
--#
-- source: suite/thread_pool/t/thread_pool_disconnect_sigalrm.test:17
SELECT TP_GROUP_ID, CONNECT_THREAD_COUNT FROM
performance_schema.tp_thread_group_state WHERE TP_GROUP_ID = 0;
--#
-- source: suite/thread_pool/t/thread_pool_func1.test:24
CREATE TEMPORARY TABLE tp_thread_group_stats_old AS
SELECT TP_GROUP_ID, CONNECTIONS_STARTED, CONNECTIONS_CLOSED
FROM performance_schema.tp_thread_group_stats;
--#
-- source: suite/thread_pool/t/thread_pool_func1.test:34
SELECT new.TP_GROUP_ID INTO @group_id_old
FROM performance_schema.tp_thread_group_stats new
JOIN tp_thread_group_stats_old old USING (TP_GROUP_ID)
WHERE new.CONNECTIONS_STARTED > old.CONNECTIONS_STARTED;
--#
-- source: suite/thread_pool/t/thread_pool_func1.test:52
DELETE FROM tp_thread_group_stats_old;
--#
-- source: suite/thread_pool/t/thread_pool_func1.test:53
INSERT INTO tp_thread_group_stats_old (TP_GROUP_ID, CONNECTIONS_STARTED, CONNECTIONS_CLOSED)
   SELECT TP_GROUP_ID, CONNECTIONS_STARTED, CONNECTIONS_CLOSED
   FROM performance_schema.tp_thread_group_stats;
--#
-- source: suite/thread_pool/t/thread_pool_func1.test:64
SELECT new.TP_GROUP_ID INTO @group_id
   FROM performance_schema.tp_thread_group_stats new
   JOIN tp_thread_group_stats_old old USING (TP_GROUP_ID)
   WHERE new.CONNECTIONS_STARTED > old.CONNECTIONS_STARTED;
--#
-- source: suite/thread_pool/t/thread_pool_func1.test:73
SELECT @group_id_old AS "Thread group id of previous connect",
             @group_id     AS "Thread group id of current connect",
             MOD(@group_id_old + 1, @@global.thread_pool_size)
               AS "Expected thread group id of current connect";
--#
-- source: suite/thread_pool/t/thread_pool_func1.test:99
SELECT new.TP_GROUP_ID INTO @group_id_old
   FROM performance_schema.tp_thread_group_stats new
   JOIN tp_thread_group_stats_old old USING (TP_GROUP_ID)
   WHERE new.CONNECTIONS_CLOSED > old.CONNECTIONS_CLOSED;
--#
-- source: suite/thread_pool/t/thread_pool_func1.test:108
SELECT @group_id     AS "Thread group id of just disconnected session",
             @group_id_old AS "Expected thread group id of just disconnected session";
--#
-- source: suite/thread_pool/t/thread_pool_func4.test:62
CREATE TABLE mysqltest.to_lock (col1 BIGINT) ENGINE = InnoDB;
--#
-- source: suite/thread_pool/t/thread_pool_func4.test:63
INSERT INTO mysqltest.to_lock
VALUES(0),(1),(2),(3),(4),(5),(6),(7),(8),(9),(11);
--#
-- source: suite/thread_pool/t/thread_pool_func4.test:69
CREATE TABLE mysqltest.book_keeping (
worker_id  INTEGER,
session_id INTEGER,
worker_type ENUM('first','second') DEFAULT NULL,
task_size ENUM('small','medium','big') DEFAULT 'small',
task_transaction BOOLEAN DEFAULT 0,
task_prepared BOOLEAN DEFAULT 0,
high_priority_connection BOOLEAN DEFAULT 0,
counter    BIGINT,
mysql_errno INTEGER,
PRIMARY KEY(worker_id))
ENGINE = MEMORY;
--#
-- source: suite/thread_pool/t/thread_pool_func4.test:84
CREATE TABLE mysqltest.start_statistics (
WHAT ENUM('before','after') NOT NULL,
QUERIES_EXECUTED BIGINT(20) UNSIGNED,
QUERIES_QUEUED BIGINT(20) UNSIGNED,
PRIO_KICKUPS BIGINT(20) UNSIGNED,
STALLED_QUERIES_EXECUTED BIGINT(20) UNSIGNED,
BECOME_CONSUMER_THREAD BIGINT(20) UNSIGNED,
BECOME_RESERVE_THREAD BIGINT(20) UNSIGNED,
BECOME_WAITING_THREAD BIGINT(20) UNSIGNED,
WAKE_THREAD_STALL_CHECKER BIGINT(20) UNSIGNED,
SLEEP_WAITS BIGINT(20) UNSIGNED,
DISK_IO_WAITS BIGINT(20) UNSIGNED,
ROW_LOCK_WAITS BIGINT(20) UNSIGNED,
GLOBAL_LOCK_WAITS BIGINT(20) UNSIGNED,
META_DATA_LOCK_WAITS BIGINT(20) UNSIGNED,
TABLE_LOCK_WAITS BIGINT(20) UNSIGNED,
USER_LOCK_WAITS BIGINT(20) UNSIGNED,
BINLOG_WAITS BIGINT(20) UNSIGNED,
GROUP_COMMIT_WAITS BIGINT(20) UNSIGNED,
FSYNC_WAITS BIGINT(20) UNSIGNED,
PRIMARY KEY(WHAT))
ENGINE = MEMORY;
--#
-- source: suite/thread_pool/t/thread_pool_func4.test:107
QUERIES_EXECUTED,QUERIES_QUEUED,PRIO_KICKUPS,STALLED_QUERIES_EXECUTED,
BECOME_CONSUMER_THREAD,BECOME_RESERVE_THREAD,BECOME_WAITING_THREAD,
WAKE_THREAD_STALL_CHECKER,SLEEP_WAITS,DISK_IO_WAITS,ROW_LOCK_WAITS,
GLOBAL_LOCK_WAITS,META_DATA_LOCK_WAITS,TABLE_LOCK_WAITS,USER_LOCK_WAITS,
BINLOG_WAITS,GROUP_COMMIT_WAITS,FSYNC_WAITS;
--#
-- source: suite/thread_pool/t/thread_pool_func4.test:114
CREATE TABLE mysqltest.statistics
LIKE mysqltest.start_statistics;
--#
-- source: suite/thread_pool/t/thread_pool_func4.test:116
ALTER TABLE mysqltest.statistics
DROP COLUMN WHAT,
ADD COLUMN prio_kickup_timer BIGINT,
ADD COLUMN first_counter BIGINT,
ADD COLUMN second_counter BIGINT;
--#
-- source: suite/thread_pool/t/thread_pool_func4.test:142
INSERT INTO mysqltest.to_lock VALUES(1);
--#
-- source: suite/thread_pool/t/thread_pool_func4.test:145
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info  = "INSERT INTO mysqltest.to_lock VALUES(1)";
--#
-- source: suite/thread_pool/t/thread_pool_func5.test:37
SELECT CONNECTIONS_STARTED INTO @connection_started_0
FROM performance_schema.tp_thread_group_stats WHERE TP_GROUP_ID = 0;
--#
-- source: suite/thread_pool/t/thread_pool_func6.test:25
SELECT CAST(@@global.max_connections AS SIGNED INTEGER) - COUNT(*)
FROM information_schema.processlist;
--#
-- source: suite/thread_pool/t/thread_pool_high_priority_connection_sys_var.test:8
SELECT @@GLOBAL.thread_pool_high_priority_connection;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:36
SELECT @min_val < @some_val AND @some_val < @max_val
   AND @some_val <> @default_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:53
SELECT @@GLOBAL.thread_pool_high_priority_connection  = @default_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:54
SELECT @@SESSION.thread_pool_high_priority_connection = @default_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:55
SELECT @@thread_pool_high_priority_connection         = @default_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:74
SELECT @@GLOBAL.thread_pool_high_priority_connection  = @some_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:88
SELECT @@SESSION.thread_pool_high_priority_connection = @some_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:114
SELECT @@GLOBAL.thread_pool_high_priority_connection = @@SESSION.thread_pool_high_priority_connection
AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:126
SELECT @@thread_pool_high_priority_connection = @min_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:128
SELECT @@thread_pool_high_priority_connection = @max_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:131
SELECT @@thread_pool_high_priority_connection = 1 AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:133
SELECT @@thread_pool_high_priority_connection = 0 AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:147
SELECT @@thread_pool_high_priority_connection = @some_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:191
SELECT @@GLOBAL.thread_pool_high_priority_connection = VARIABLE_VALUE AS "Expect 1"
FROM performance_schema.global_variables
WHERE VARIABLE_NAME = 'thread_pool_high_priority_connection';
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:195
SELECT @@SESSION.thread_pool_high_priority_connection = VARIABLE_VALUE AS "Expect 1"
FROM performance_schema.session_variables
WHERE VARIABLE_NAME = 'thread_pool_high_priority_connection';
--#
-- source: suite/thread_pool/t/thread_pool_i_s.test:34
SELECT PLUGIN_NAME, PLUGIN_STATUS, PLUGIN_TYPE, PLUGIN_LIBRARY,
       PLUGIN_AUTHOR, PLUGIN_LICENSE
FROM INFORMATION_SCHEMA.PLUGINS
WHERE PLUGIN_NAME IN
      ('thread_pool','TP_THREAD_STATE','TP_THREAD_GROUP_STATE','TP_THREAD_GROUP_STATS');
--#
-- source: suite/thread_pool/t/thread_pool_i_s.test:47
SELECT TABLE_NAME, COLUMN_NAME,COLUMN_DEFAULT,IS_NULLABLE,DATA_TYPE,
       CHARACTER_MAXIMUM_LENGTH,CHARACTER_OCTET_LENGTH,NUMERIC_PRECISION,
       NUMERIC_SCALE,CHARACTER_SET_NAME,COLLATION_NAME,COLUMN_TYPE,EXTRA,
       PRIVILEGES,COLUMN_COMMENT
FROM information_schema.columns
WHERE table_schema = 'information_schema'
  AND table_name IN
        ('TP_THREAD_GROUP_STATS','TP_THREAD_GROUP_STATE','TP_THREAD_STATE')
ORDER BY table_name,column_name;
--#
-- source: suite/thread_pool/t/thread_pool_i_s.test:60
SELECT COLUMN_DEFAULT,IS_NULLABLE,DATA_TYPE,NUMERIC_PRECISION,NUMERIC_SCALE,
       COLUMN_TYPE,EXTRA,PRIVILEGES
FROM information_schema.columns
WHERE table_schema = 'information_schema' AND column_name = 'TP_GROUP_ID';
--#
-- source: suite/thread_pool/t/thread_pool_i_s.test:112
SELECT * FROM information_schema.TP_THREAD_GROUP_STATS;
--#
-- source: suite/thread_pool/t/thread_pool_i_s.test:113
SELECT * FROM information_schema.TP_THREAD_GROUP_STATE;
--#
-- source: suite/thread_pool/t/thread_pool_i_s.test:114
SELECT * FROM information_schema.TP_THREAD_STATE;
--#
-- source: suite/thread_pool/t/thread_pool_i_s.test:117
SELECT COUNT(DISTINCT TP_GROUP_ID) = @@global.thread_pool_size + @admin_thread_groups AS "Expect 1",
       'TP_THREAD_GROUP_STATS' AS "Table"
FROM information_schema.TP_THREAD_GROUP_STATS
UNION ALL
SELECT COUNT(DISTINCT TP_GROUP_ID) = @@global.thread_pool_size + @admin_thread_groups AS "Expect 1",
       'TP_THREAD_GROUP_STATE'
FROM information_schema.TP_THREAD_GROUP_STATE
UNION ALL
SELECT COUNT(DISTINCT TP_GROUP_ID) = @@global.thread_pool_size + @admin_thread_groups AS "Expect 1",
       'TP_THREAD_STATE'
FROM information_schema.TP_THREAD_STATE;
--#
-- source: suite/thread_pool/t/thread_pool_i_s.test:157
SELECT TP_GROUP_ID, WAIT_TYPE, TP_THREAD_TYPE FROM information_schema.TP_THREAD_STATE WHERE TP_GROUP_ID = 0
         AND TP_THREAD_TYPE = 'CONNECTION_HANDLER_WORKER_THREAD';
--#
-- source: suite/thread_pool/t/thread_pool_i_s.test:159
SELECT TP_GROUP_ID, WAIT_TYPE, TP_THREAD_TYPE FROM information_schema.TP_THREAD_STATE WHERE TP_GROUP_ID = 0
         AND TP_THREAD_TYPE = 'QUERY_WORKER_THREAD' LIMIT 1;
--#
-- source: suite/thread_pool/t/thread_pool_i_s.test:167
SELECT VARIABLE_VALUE - @saved_deprecated_i_s_usage_count AS EXPECT_14
FROM performance_schema.global_status WHERE VARIABLE_NAME = 'Deprecated_thread_pool_i_s_usage_count';
--#
-- source: suite/thread_pool/t/thread_pool_i_s.test:176
SELECT PLUGIN_NAME, PLUGIN_STATUS, PLUGIN_TYPE, PLUGIN_LIBRARY, PLUGIN_LICENSE, PLUGIN_AUTHOR
       FROM INFORMATION_SCHEMA.PLUGINS
       WHERE PLUGIN_LIBRARY='thread_pool.so';
--#
-- source: suite/thread_pool/t/thread_pool_i_s.test:180
SELECT COUNT(*) AS EXPECT_0 FROM INFORMATION_SCHEMA.PLUGINS
WHERE PLUGIN_LIBRARY='thread_pool.so' AND  PLUGIN_LICENSE = 'PROPRIETARY';
--#
-- source: suite/thread_pool/t/thread_pool_i_s.test:183
SELECT COUNT(*) AS EXPECT_4 FROM INFORMATION_SCHEMA.PLUGINS
WHERE PLUGIN_LIBRARY='thread_pool.so' AND  PLUGIN_LICENSE = 'GPL';
--#
-- source: suite/thread_pool/t/thread_pool_kill_case1.test:118
SELECT COMMAND,TIME,STATE,INFO FROM information_schema.processlist
      WHERE id = @conn_A_1_id;
--#
-- source: suite/thread_pool/t/thread_pool_kill_case1.test:152
SELECT NOW();
--#
-- source: suite/thread_pool/t/thread_pool_kill_case1.test:203
SELECT COMMAND,TIME,STATE,INFO FROM information_schema.processlist
   WHERE id = @conn_A_3_id;
--#
-- source: suite/thread_pool/t/thread_pool_kill_case1.test:211
SET = @aux 1;
--#
-- source: suite/thread_pool/t/thread_pool_kill_case1.test:268
SELECT * FROM information_schema.processlist WHERE id = @kill_target_id;
--#
-- source: suite/thread_pool/t/thread_pool_kill_case2.test:69
SELECT COMMAND,TIME,STATE,INFO FROM information_schema.processlist
     WHERE id = @conn_A_1_hold_wait_thread;
--#
-- source: suite/thread_pool/t/thread_pool_kill_case2.test:136
SELECT CASE ID
            WHEN @conn_A_1_hold_wait_thread THEN '@conn_A_1_hold_wait_thread'
            WHEN @conn_A_3                  THEN '@conn_A_3'
            WHEN @conn_A_4                  THEN '@conn_A_4'
            ELSE 'garbage' END AS 'connection',
        COMMAND,TIME,STATE,INFO FROM information_schema.processlist
     WHERE ID IN (@conn_A_1_hold_wait_thread,@conn_A_3,@conn_A_4)
     ORDER BY ID;
--#
-- source: suite/thread_pool/t/thread_pool_kill_case4.test:68
SELECT * FROM information_schema.processlist WHERE id = @kill_target_id_1;
--#
-- source: suite/thread_pool/t/thread_pool_kill_case4.test:122
SELECT * FROM information_schema.processlist WHERE id = @kill_target_id_2;
--#
-- source: suite/thread_pool/t/thread_pool_kill_case4.test:157
SELECT @@DEBUG_SYNC, @initial_debug_sync;
--#
-- source: suite/thread_pool/t/thread_pool_kill_coverage.test:50
CREATE TABLE t1 (col1 BIGINT) ENGINE = MEMORY;
--#
-- source: suite/thread_pool/t/thread_pool_kill_coverage.test:63
CREATE TEMPORARY TABLE my_tp_thread_group_stats LIKE performance_schema.tp_thread_group_stats;
--#
-- source: suite/thread_pool/t/thread_pool_kill_coverage.test:66
CREATE TEMPORARY TABLE my_tp_thread_group_state LIKE performance_schema.tp_thread_group_state;
--#
-- source: suite/thread_pool/t/thread_pool_kill_coverage.test:69
CREATE TEMPORARY TABLE my_tp_thread_state        LIKE performance_schema.tp_thread_state;
--#
-- source: suite/thread_pool/t/thread_pool_kill_mtl.test:31
SELECT * FROM performance_schema.processlist WHERE ID = @victim_id;
--#
-- source: suite/thread_pool/t/thread_pool_max_active_query_threads.test:11
SELECT @@global.thread_pool_max_active_query_threads;
--#
-- source: suite/thread_pool/t/thread_pool_max_trxn_limit.test:7
SELECT @@global.thread_pool_max_transactions_limit;
--#
-- source: suite/thread_pool/t/thread_pool_max_trxn_limit.test:77
SELECT COUNT(*) AS EXPECT_0 FROM performance_schema.error_log WHERE ERROR_CODE = 'MY-013140';
--#
-- source: suite/thread_pool/t/thread_pool_max_trxn_limit_bypass.test:23
SELECT TP_GROUP_ID, CONNECTION_COUNT FROM performance_schema.tp_thread_group_state;
--#
-- source: suite/thread_pool/t/thread_pool_max_trxn_limit_bypass.test:45
INSERT INTO t1 VALUES (10),(20),(30);
--#
-- source: suite/thread_pool/t/thread_pool_max_trxn_limit_bypass.test:78
SELECT @@thread_pool_max_transactions_limit;
--#
-- source: suite/thread_pool/t/thread_pool_max_trxn_limit_bypass.test:97
INSERT INTO t1 VALUES (100),(200),(300);
--#
-- source: suite/thread_pool/t/thread_pool_mtl_override.test:18
SELECT CONNECTION_COUNT FROM performance_schema.tp_thread_group_state WHERE tp_group_id = 1;
--#
-- source: suite/thread_pool/t/thread_pool_mtl_override.test:31
SELECT CONNECTION_COUNT FROM performance_schema.tp_thread_group_state WHERE tp_group_id = 0;
--#
-- source: suite/thread_pool/t/thread_pool_mtl_override.test:47
SELECT TIME_OF_LAST_LONGRUNNING_TRXS_CHECK IS NOT NULL AS MTL_OVERRIDE
FROM performance_schema.tp_thread_group_state WHERE TP_GROUP_ID = 0;
--#
-- source: suite/thread_pool/t/thread_pool_mtl_override.test:227
SELECT @@GLOBAL.thread_pool_longrun_trx_limit;
--#
-- source: suite/thread_pool/t/thread_pool_mut_basic.test:48
SELECT @@GLOBAL.thread_pool_max_unused_threads = @default_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_mut_basic.test:51
SELECT @@thread_pool_max_unused_threads = @@GLOBAL.thread_pool_max_unused_threads AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_mut_basic.test:55
SELECT @@SESSION.thread_pool_max_unused_threads;
--#
-- source: suite/thread_pool/t/thread_pool_mut_basic.test:59
SELECT @@LOCAL.thread_pool_max_unused_threads;
--#
-- source: suite/thread_pool/t/thread_pool_mut_basic.test:76
SELECT @@GLOBAL.thread_pool_max_unused_threads = @some_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_mut_basic.test:101
SELECT @@GLOBAL.thread_pool_max_unused_threads = @min_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_mut_basic.test:105
SELECT @@GLOBAL.thread_pool_max_unused_threads = 0 AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_mut_basic.test:109
SELECT @@GLOBAL.thread_pool_max_unused_threads = @max_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_mut_basic.test:115
SELECT @@GLOBAL.thread_pool_max_unused_threads = 1 AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_mut_basic.test:191
SELECT @@GLOBAL.thread_pool_max_unused_threads = VARIABLE_VALUE AS "Expect 1"
FROM performance_schema.global_variables
WHERE VARIABLE_NAME = 'thread_pool_max_unused_threads';
--#
-- source: suite/thread_pool/t/thread_pool_mut_basic.test:195
SELECT @@GLOBAL.thread_pool_max_unused_threads = VARIABLE_VALUE AS "Expect 1"
FROM performance_schema.session_variables
WHERE VARIABLE_NAME = 'thread_pool_max_unused_threads';
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:37
explain select TP_GROUP_ID from performance_schema.tp_thread_group_stats
  where TP_GROUP_ID=1;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:39
select TP_GROUP_ID from performance_schema.tp_thread_group_stats
  where TP_GROUP_ID=1;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:42
explain select TP_GROUP_ID from performance_schema.tp_thread_group_state
  where TP_GROUP_ID=1;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:44
select TP_GROUP_ID from performance_schema.tp_thread_group_state
  where TP_GROUP_ID=1;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:47
explain select TP_GROUP_ID, TP_THREAD_NUMBER from performance_schema.tp_thread_state
  where TP_GROUP_ID=1;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:50
select TP_GROUP_ID, TP_THREAD_NUMBER from performance_schema.tp_thread_state
  where TP_GROUP_ID=1;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:54
explain select TP_GROUP_ID, TP_THREAD_NUMBER from performance_schema.tp_thread_state
  where TP_GROUP_ID=1 AND TP_THREAD_NUMBER=1;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:57
select TP_GROUP_ID, TP_THREAD_NUMBER from performance_schema.tp_thread_state
  where TP_GROUP_ID=1 AND TP_THREAD_NUMBER=1;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:63
SELECT TABLE_NAME, COLUMN_NAME,COLUMN_DEFAULT,IS_NULLABLE,DATA_TYPE,
       CHARACTER_MAXIMUM_LENGTH,CHARACTER_OCTET_LENGTH,NUMERIC_PRECISION,
       NUMERIC_SCALE,CHARACTER_SET_NAME,COLLATION_NAME,COLUMN_TYPE,EXTRA,
       PRIVILEGES,COLUMN_COMMENT
FROM information_schema.columns
WHERE table_schema = 'performance_schema'
  AND table_name IN
        ('tp_thread_group_stats','tp_thread_group_state','tp_thread_state')
ORDER BY table_name,column_name;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:76
SELECT COLUMN_DEFAULT,IS_NULLABLE,DATA_TYPE,NUMERIC_PRECISION,NUMERIC_SCALE,
       COLUMN_TYPE,EXTRA,PRIVILEGES
FROM information_schema.columns
WHERE table_schema = 'performance_schema' AND column_name = 'TP_GROUP_ID';
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:130
SELECT * FROM performance_schema.tp_thread_group_stats;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:131
SELECT * FROM performance_schema.tp_thread_group_state;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:132
SELECT * FROM performance_schema.tp_thread_state;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:136
SELECT COUNT(DISTINCT TP_GROUP_ID) = @@global.thread_pool_size + @admin_thread_groups AS "Expect 1",
       'tp_thread_group_stats' AS "Table"
FROM performance_schema.tp_thread_group_stats
UNION ALL
SELECT COUNT(DISTINCT TP_GROUP_ID) = @@global.thread_pool_size + @admin_thread_groups AS "Expect 1",
       'tp_thread_group_state'
FROM performance_schema.tp_thread_group_state
UNION ALL
SELECT COUNT(DISTINCT TP_GROUP_ID) = @@global.thread_pool_size + @admin_thread_groups AS "Expect 1",
       'tp_thread_state'
FROM performance_schema.tp_thread_state;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:176
SELECT COUNT(*) AS EXPECT_0 FROM performance_schema.error_log WHERE ERROR_CODE = 'MY-013129';
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:183
SELECT TP_GROUP_ID, WAIT_TYPE, TP_THREAD_TYPE FROM performance_schema.tp_thread_state WHERE TP_GROUP_ID = 0
         AND TP_THREAD_TYPE = 'CONNECTION_HANDLER_WORKER_THREAD';
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:186
SELECT TP_GROUP_ID, WAIT_TYPE, TP_THREAD_TYPE FROM performance_schema.tp_thread_state WHERE TP_GROUP_ID = 0
         AND TP_THREAD_TYPE = 'QUERY_WORKER_THREAD' LIMIT 1;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:197
SELECT ACTIVE_FLAG, KILLED_STATE, CLEANUP_STATE, CONNECT_HANDLER_INDEX, TYPE
FROM performance_schema.tp_connections ORDER BY CONNECTION_ID;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:207
SELECT
KILLED_STATE, CLEANUP_STATE, CONNECT_HANDLER_INDEX, TYPE
FROM performance_schema.tp_connections ORDER BY CONNECTION_ID;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:212
SELECT
c.KILLED_STATE, c.CLEANUP_STATE,
c.CONNECT_HANDLER_INDEX, c.TYPE, t.STATE
FROM performance_schema.tp_connections c, performance_schema.tp_thread_state t
WHERE c.TP_GROUP_ID = t.TP_GROUP_ID AND
      c.TP_PROCESSING_THREAD_NUMBER = t.TP_THREAD_NUMBER AND
      c.CONNECTION_ID = CONNECTION_ID();
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:223
SELECT
c.KILLED_STATE, c.CLEANUP_STATE,
c.CONNECT_HANDLER_INDEX, c.TYPE, t.NAME, t.TYPE, t.PROCESSLIST_USER, t.PROCESSLIST_DB
FROM performance_schema.tp_connections c, performance_schema.threads t
WHERE c.CONNECTION_ID = t.PROCESSLIST_ID ORDER BY c.STATE;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:230
SELECT
c.KILLED_STATE, c.CLEANUP_STATE,
c.CONNECT_HANDLER_INDEX, c.TYPE
FROM
performance_schema.tp_connections c,
performance_schema.tp_thread_state t
WHERE c.CONNECTION_ID = CONNECTION_ID() AND
c.TP_GROUP_ID = t.TP_GROUP_ID AND
c.TP_PROCESSING_THREAD_NUMBER = t.TP_THREAD_NUMBER;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:242
SELECT
c.KILLED_STATE, c.CLEANUP_STATE,
c.CONNECT_HANDLER_INDEX, c.TYPE, t.STATE,
pt.NAME, pt.TYPE
FROM
performance_schema.tp_connections c,
performance_schema.tp_thread_state t,
performance_schema.threads pt
WHERE
c.CONNECTION_ID = CONNECTION_ID() AND
c.TP_GROUP_ID = t.TP_GROUP_ID AND
c.TP_PROCESSING_THREAD_NUMBER = t.TP_THREAD_NUMBER AND
t.THREAD_ID = pt.THREAD_ID;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:301
SELECT si.EVENT_NAME, t.NAME, t.PROCESSLIST_INFO
FROM performance_schema.socket_instances si JOIN performance_schema.threads t
ON si.THREAD_ID = t.THREAD_ID
WHERE t.NAME = 'thread/thread_pool/tp_one_connection';
--#
-- source: suite/thread_pool/t/thread_pool_p_s_debug.test:16
SELECT * FROM performance_schema.tp_thread_group_state ORDER BY TP_GROUP_ID DESC;
--#
-- source: suite/thread_pool/t/thread_pool_p_s_debug.test:17
SELECT * FROM performance_schema.tp_thread_group_stats ORDER BY TP_GROUP_ID DESC;
--#
-- source: suite/thread_pool/t/thread_pool_p_s_debug.test:18
SELECT * FROM performance_schema.tp_thread_state ORDER BY TP_GROUP_ID DESC;
--#
-- source: suite/thread_pool/t/thread_pool_p_s_native_func.test:24
SELECT name AS "Expect 'thread/thread_pool/tp_one_connection'" FROM performance_schema.threads
  WHERE thread_id = @tid;
--#
-- source: suite/thread_pool/t/thread_pool_p_s_native_func.test:46
SELECT name AS "Expect 'thread/thread_pool/tp_one_connection'" FROM performance_schema.threads
  WHERE thread_id = @tid_1;
--#
-- source: suite/thread_pool/t/thread_pool_p_s_restart.test:24
SELECT TABLE_SCHEMA, TABLE_NAME
  FROM INFORMATION_SCHEMA.TABLES
  WHERE TABLE_NAME LIKE 'tp_%' or TABLE_NAME LIKE 'TP_%';
--#
-- source: suite/thread_pool/t/thread_pool_p_s_restart.test:33
select count(*) != 0 as with_data from performance_schema.tp_thread_state;
--#
-- source: suite/thread_pool/t/thread_pool_p_s_restart.test:34
select count(*) != 0 as with_data from performance_schema.tp_thread_group_state;
--#
-- source: suite/thread_pool/t/thread_pool_p_s_restart.test:35
select count(*) != 0 as with_data from performance_schema.tp_thread_group_stats;
--#
-- source: suite/thread_pool/t/thread_pool_p_s_restart.test:36
select count(*) != 0 as with_data from performance_schema.tp_connections;
--#
-- source: suite/thread_pool/t/thread_pool_par_add_index.test:4
CREATE TABLE t1(a INT NOT NULL PRIMARY KEY, b INT, c CHAR(10) NOT NULL, d VARCHAR(20));
--#
-- source: suite/thread_pool/t/thread_pool_par_add_index.test:5
INSERT INTO t1 VALUES (5,5,'oo','oo'),(4,4,'tr','tr'),(3,4,'ad','ad'),(2,3,'ak','ak');
--#
-- source: suite/thread_pool/t/thread_pool_perf_schema.test:14
SELECT thread_id INTO @con1_id FROM threads WHERE processlist_user IN ('tp_user1');
--#
-- source: suite/thread_pool/t/thread_pool_perf_schema.test:16
SELECT * FROM status_by_thread WHERE thread_id = @con1_id;
--#
-- source: suite/thread_pool/t/thread_pool_perf_schema.test:17
SELECT * FROM variables_by_thread WHERE thread_id = @con1_id;
--#
-- source: suite/thread_pool/t/thread_pool_persisted_system_variables.test:147
CREATE TABLE my_table (
  id INT AUTO_INCREMENT PRIMARY KEY,
  data JSON
);
--#
-- source: suite/thread_pool/t/thread_pool_pfs.test:10
select
  NAME,
  TYPE,
  PROCESSLIST_ID - connection_id() as PROCESSLIST_ID_delta,
  PROCESSLIST_USER,
  PROCESSLIST_HOST
  from performance_schema.threads
  where processlist_id = connection_id();
--#
-- source: suite/thread_pool/t/thread_pool_pfs.test:21
select NAME, TYPE, PROCESSLIST_USER, PROCESSLIST_HOST
  from performance_schema.threads
  where NAME = "thread/sql/main";
--#
-- source: suite/thread_pool/t/thread_pool_pfs.test:26
select NAME, TYPE, THREAD_OS_ID
  from performance_schema.threads
  where PROCESSLIST_ID = CONNECTION_ID();
--#
-- source: suite/thread_pool/t/thread_pool_pfs.test:34
CREATE TABLE tp_thd_pfs_mem_events(event_name VARCHAR(256));
--#
-- source: suite/thread_pool/t/thread_pool_pfs.test:35
INSERT INTO tp_thd_pfs_mem_events VALUES ("memory/sql/Prepared_statement::infrastructure"),
       ("memory/sql/user_var_entry"),("memory/sql/User_level_lock"),
       ("memory/sql/NET::buff"), ("memory/sql/THD::handler_tables_hash"),
       ("Session_tracker"), ("memory/sql/THD::Session_sysvar_resource_manager"),
       ("memory/vio/vio");
--#
-- source: suite/thread_pool/t/thread_pool_pfs.test:73
SELECT event_name FROM performance_schema.memory_summary_by_thread_by_event_name
       WHERE thread_id IN (SELECT thread_id FROM performance_schema.threads
                                  WHERE name LIKE '%thread_pool/tp_worker')
             AND event_name NOT LIKE '%tp_client_low_level'
             AND count_alloc > 0 group by(event_name);
--#
-- source: suite/thread_pool/t/thread_pool_pfs.test:87
SELECT event_name FROM performance_schema.events_waits_summary_by_thread_by_event_name
       WHERE thread_id IN (SELECT thread_id FROM performance_schema.threads
                                  WHERE name LIKE '%thread_pool/tp_worker')
             AND event_name LIKE '%mutex%' AND event_name NOT LIKE "%THR_LOCK_threads"
             AND count_star > 0 group by(event_name) order by (event_name);
--#
-- source: suite/thread_pool/t/thread_pool_pfs.test:95
SELECT event_name FROM performance_schema.memory_summary_by_thread_by_event_name
       WHERE thread_id IN (SELECT thread_id FROM performance_schema.threads
                                WHERE processlist_id = CONNECTION_ID())
             AND event_name LIKE '%thread_pool%' AND count_alloc > 0;
--#
-- source: suite/thread_pool/t/thread_pool_pfs.test:105
SELECT event_name FROM performance_schema.events_waits_summary_by_thread_by_event_name
       WHERE thread_id IN (SELECT thread_id FROM performance_schema.threads
                                  WHERE processlist_id = CONNECTION_ID())
             AND event_name LIKE '%mutex/thread_pool%' AND count_star > 0 group by(event_name);
--#
-- source: suite/thread_pool/t/thread_pool_pfs.test:110
DROP TABLE tp_thd_pfs_mem_events;
--#
-- source: suite/thread_pool/t/thread_pool_pkt_basic.test:48
SELECT @@GLOBAL.thread_pool_prio_kickup_timer = @default_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_pkt_basic.test:51
SELECT @@thread_pool_prio_kickup_timer = @@GLOBAL.thread_pool_prio_kickup_timer AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_pkt_basic.test:55
SELECT @@SESSION.thread_pool_prio_kickup_timer;
--#
-- source: suite/thread_pool/t/thread_pool_pkt_basic.test:59
SELECT @@LOCAL.thread_pool_prio_kickup_timer;
--#
-- source: suite/thread_pool/t/thread_pool_pkt_basic.test:76
SELECT @@GLOBAL.thread_pool_prio_kickup_timer = @some_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_pkt_basic.test:101
SELECT @@GLOBAL.thread_pool_prio_kickup_timer = @min_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_pkt_basic.test:105
SELECT @@GLOBAL.thread_pool_prio_kickup_timer = 0 AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_pkt_basic.test:109
SELECT @@GLOBAL.thread_pool_prio_kickup_timer = @max_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_pkt_basic.test:115
SELECT @@GLOBAL.thread_pool_prio_kickup_timer = 1 AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_pkt_basic.test:190
SELECT @@GLOBAL.thread_pool_prio_kickup_timer = VARIABLE_VALUE AS "Expect 1"
FROM performance_schema.global_variables
WHERE VARIABLE_NAME = 'thread_pool_prio_kickup_timer';
--#
-- source: suite/thread_pool/t/thread_pool_pkt_basic.test:194
SELECT @@GLOBAL.thread_pool_prio_kickup_timer = VARIABLE_VALUE AS "Expect 1"
FROM performance_schema.session_variables
WHERE VARIABLE_NAME = 'thread_pool_prio_kickup_timer';
--#
-- source: suite/thread_pool/t/thread_pool_query_threads_per_group.test:68
SELECT STALLED_THREAD_COUNT FROM performance_schema.tp_thread_group_state WHERE TP_GROUP_ID = 0;
--#
-- source: suite/thread_pool/t/thread_pool_query_threads_per_group.test:98
SELECT @@global.thread_pool_query_threads_per_group;
--#
-- source: suite/thread_pool/t/thread_pool_query_threads_per_group.test:136
SELECT count(*) = 3 FROM performance_schema.processlist
         WHERE info LIKE 'INSERT INTO t1%' AND state = 'Waiting for table metadata lock';
--#
-- source: suite/thread_pool/t/thread_pool_size_basic.test:40
SELECT @@GLOBAL.thread_pool_size = @default_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_size_basic.test:65
SELECT @@GLOBAL.thread_pool_size = VARIABLE_VALUE AS "Expect 1"
FROM performance_schema.global_variables
WHERE VARIABLE_NAME = 'thread_pool_size';
--#
-- source: suite/thread_pool/t/thread_pool_size_basic.test:68
SELECT @@GLOBAL.thread_pool_size = VARIABLE_VALUE AS "Expect 1"
FROM performance_schema.session_variables
WHERE VARIABLE_NAME = 'thread_pool_size';
--#
-- source: suite/thread_pool/t/thread_pool_size_basic.test:78
SELECT @@thread_pool_size = @@GLOBAL.thread_pool_size AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_size_basic.test:87
SELECT COUNT(@@SESSION.thread_pool_size);
--#
-- source: suite/thread_pool/t/thread_pool_size_basic.test:90
SELECT thread_pool_size = @@SESSION.thread_pool_size;
--#
-- source: suite/thread_pool/t/thread_pool_sl_basic.test:48
SELECT @@GLOBAL.thread_pool_stall_limit = @default_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_sl_basic.test:51
SELECT @@thread_pool_stall_limit = @@GLOBAL.thread_pool_stall_limit AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_sl_basic.test:55
SELECT @@SESSION.thread_pool_stall_limit;
--#
-- source: suite/thread_pool/t/thread_pool_sl_basic.test:59
SELECT @@LOCAL.thread_pool_stall_limit;
--#
-- source: suite/thread_pool/t/thread_pool_sl_basic.test:76
SELECT @@GLOBAL.thread_pool_stall_limit = @some_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_sl_basic.test:100
SELECT @@GLOBAL.thread_pool_stall_limit = @min_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_sl_basic.test:104
SELECT @@GLOBAL.thread_pool_stall_limit = @max_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_sl_basic.test:185
SELECT @@GLOBAL.thread_pool_stall_limit = VARIABLE_VALUE AS "Expect 1"
FROM performance_schema.global_variables
WHERE VARIABLE_NAME = 'thread_pool_stall_limit';
--#
-- source: suite/thread_pool/t/thread_pool_sl_basic.test:189
SELECT @@GLOBAL.thread_pool_stall_limit = VARIABLE_VALUE AS "Expect 1"
FROM performance_schema.session_variables
WHERE VARIABLE_NAME = 'thread_pool_stall_limit';
--#
-- source: suite/thread_pool/t/thread_pool_transaction_delay.test:18
SELECT @@GLOBAL.thread_pool_transaction_delay;
--#
-- source: suite/thread_pool/t/thread_pool_transaction_delay.test:28
SELECT * FROM t1 LIMIT 2;
--#
-- source: suite/thread_pool/t/thread_pool_transaction_delay.test:35
CREATE TABLE t1(ts TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP);
--#
-- source: suite/thread_pool/t/thread_pool_transaction_delay.test:40
SELECT (MAX(ts) - MIN(ts)) <= 5 FROM t1;
--#
-- source: suite/thread_pool/t/thread_pool_transaction_delay.test:48
SELECT (MAX(ts) - MIN(ts)) >= 5 FROM t1;
--#
-- source: suite/thread_pool/t/thread_pool_transaction_delay.test:60
SELECT (MAX(ts) - MIN(ts)) >= (6 * 5) FROM t1;
--#
-- source: suite/thread_pool/t/thread_pool_transaction_delay.test:74
SELECT MAX(ts) - MIN(ts) <= 5 FROM t1;
--#
-- source: suite/thread_pool/t/thread_pool_transaction_delay.test:83
SELECT max(ts) - MIN(ts) >= 5 FROM t1;
--#
-- source: suite/thread_pool/t/thread_pool_variables.test:22
SELECT variable_name FROM performance_schema.global_variables
WHERE variable_name LIKE '%thread_pool%'
AND variable_name <> 'thread_pool_max_transactions_limit'
AND variable_name <> 'thread_pool_dedicated_listeners'
AND variable_name <> 'thread_pool_connection_report_interval'
UNION
SELECT variable_name FROM performance_schema.session_variables
WHERE variable_name LIKE '%thread_pool%'
AND variable_name <> 'thread_pool_max_transactions_limit'
AND variable_name <> 'thread_pool_dedicated_listeners'
AND variable_name <> 'thread_pool_connection_report_interval'
ORDER BY variable_name;
--#
-- source: suite/thread_pool_noload/t/thread_pool_func3a.test:16
SELECT @@global.thread_pool_algorithm;
--#
-- source: suite/thread_pool_noload/t/thread_pool_i_s_restart.test:24
SELECT PLUGIN_NAME, PLUGIN_STATUS, PLUGIN_TYPE, PLUGIN_LIBRARY
  FROM INFORMATION_SCHEMA.PLUGINS
  WHERE PLUGIN_NAME LIKE 'TP_%';
--#
-- source: suite/thread_pool_noload/t/thread_pool_i_s_restart.test:27
SELECT TABLE_NAME
  FROM INFORMATION_SCHEMA.TABLES
  WHERE TABLE_NAME LIKE 'TP_%';
--#
-- source: suite/thread_pool_noload/t/thread_pool_i_s_restart.test:151
SELECT * FROM INFORMATION_SCHEMA.EVENTS;
--#
-- source: suite/thread_pool_noload/t/thread_pool_i_s_restart.test:159
CREATE VIEW v1 AS SELECT * FROM INFORMATION_SCHEMA.TP_THREAD_STATE;
--#
-- source: suite/thread_pool_noload/t/thread_pool_i_s_restart.test:160
SELECT TABLE_SCHEMA, TABLE_NAME, TABLE_COMMENT FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME='v1';
