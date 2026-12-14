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
-- source: suite/rpl/t/rpl_ssl1.test:22
CHANGE REPLICATION SOURCE to SOURCE_USER='replssl',SOURCE_PASSWORD='', SOURCE_SSL=0;
--#
-- source: suite/rpl/t/rpl_ssl1.test:54
CHANGE REPLICATION SOURCE to SOURCE_USER='root',SOURCE_PASSWORD='', SOURCE_SSL=0;
--#
-- source: suite/rpl/t/rpl_ssl1.test:75
SOURCE_HOST="localhost",
 SOURCE_SSL=1 ,
 SOURCE_SSL_CA ='$MYSQL_TEST_DIR/std_data/cacert.pem',
 SOURCE_SSL_CERT='$MYSQL_TEST_DIR/std_data/client-cert.pem',
 SOURCE_SSL_KEY='$MYSQL_TEST_DIR/std_data/client-key.pem',
 SOURCE_SSL_VERIFY_SERVER_CERT=1;
--#
-- source: suite/rpl/t/rpl_ssl1.test:157
CHANGE REPLICATION SOURCE TO
 SOURCE_HOST="127.0.0.1",
 SOURCE_SSL_CA ='',
 SOURCE_SSL_CERT='',
 SOURCE_SSL_KEY='',
 SOURCE_SSL_VERIFY_SERVER_CERT=0,
 SOURCE_SSL=1,
 SOURCE_TLS_VERSION='';
--#
-- source: suite/rpl/t/rpl_start_replica_until.test:39
create table t1(n int not null auto_increment primary key);
--#
-- source: suite/rpl/t/rpl_start_replica_until.test:44
create table t2(n int not null auto_increment primary key);
--#
-- source: suite/rpl/t/rpl_start_replica_until.test:154
create table t1 (a int primary key auto_increment);
--#
-- source: suite/rpl/t/rpl_start_replica_until.test:173
insert into t1 set a=null;
--#
-- source: suite/rpl/t/rpl_start_replica_until.test:176
select count(*) as two from t1;
--#
-- source: suite/rpl/t/rpl_start_replica_until.test:186
select count(*) as one from t1;
--#
-- source: suite/rpl/t/rpl_start_slave_after_restart_initialized_slave.test:41
CALL mtr.add_suppression("Error during --relay-log-recovery*");
--#
-- source: suite/rpl/t/rpl_start_slave_after_restart_initialized_slave.test:42
CALL mtr.add_suppression("Server was not able to find a rotate event*");
--#
-- source: suite/rpl/t/rpl_start_slave_after_restart_initialized_slave.test:43
CALL mtr.add_suppression("Recovery from source pos*");
--#
-- source: suite/rpl/t/rpl_statement_digest.test:15
CREATE TABLE test.t1 (a VARCHAR(1000));
--#
-- source: suite/rpl/t/rpl_statement_digest.test:16
INSERT INTO test.t1 SELECT statement_digest("SELECT * FROM foo");
--#
-- source: suite/rpl/t/rpl_statement_digest.test:19
CREATE TABLE test.t2 (a VARCHAR(1000));
--#
-- source: suite/rpl/t/rpl_statement_digest.test:21
INSERT INTO test.t2 SELECT statement_digest_text("SELECT * FROM foo");
--#
-- source: suite/rpl/t/rpl_stm_auto_increment_bug33029.test:31
CREATE TABLE t2 (id INT AUTO_INCREMENT PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:22
CREATE TABLE logtbl (sect INT, test INT, count INT) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:40
SELECT FOUND_ROWS() INTO @a;
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:41
INSERT INTO logtbl VALUES(1,1,@a);
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:48
INSERT INTO logtbl VALUES(1,2,@a);
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:76
CALL calc_and_log(2,1);
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:79
CREATE PROCEDURE just_log(sect INT, test INT, found_rows INT) BEGIN
  INSERT INTO logtbl VALUES (sect,test,found_rows);
END;
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:85
SELECT FOUND_ROWS() INTO @found_rows;
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:86
CALL just_log(2,3,@found_rows);
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:98
CREATE FUNCTION log_rows(sect INT, test INT, found_rows INT)
  RETURNS INT
BEGIN
  INSERT INTO logtbl VALUES(sect,test,found_rows);
  RETURN found_rows;
END;
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:108
SELECT log_rows(3,1,@found_rows), log_rows(3,2,@found_rows);
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:110
SELECT * FROM logtbl WHERE sect = 3 ORDER BY sect,test;
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:119
DROP TABLE t1, logtbl;
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:121
DROP PROCEDURE calc_and_log;
--#
-- source: suite/rpl/t/rpl_stm_ignore.test:32
USE db_b;
--#
-- source: suite/rpl/t/rpl_stm_ignore.test:33
CREATE VIEW view_b AS SELECT NULL;
--#
-- source: suite/rpl/t/rpl_stm_ignore.test:48
EXPLAIN view_b;
--#
-- source: suite/rpl/t/rpl_stm_ignore.test:73
CREATE TABLE t2 (f INT PRIMARY KEY) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_stm_ignore.test:82
UPDATE t2 SET f=f+2 WHERE f>=2;
--#
-- source: suite/rpl/t/rpl_stm_no_op.test:45
insert into t1 values(2,1);
--#
-- source: suite/rpl/t/rpl_stm_no_op.test:65
UPDATE t1, t2 SET t1.a = t2.a;
--#
-- source: suite/rpl/t/rpl_stm_relay_ign_space.test:25
CREATE TABLE t1 (c1 TEXT) engine=InnoDB;
--#
-- source: suite/rpl/t/rpl_stm_relay_ign_space.test:27
INSERT INTO t1 VALUES ('xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx');
--#
-- source: suite/rpl/t/rpl_stm_sql_mode.test:9
CREATE TABLE t1 (pk integer auto_increment , primary key (pk));
--#
-- source: suite/rpl/t/rpl_stm_sql_mode.test:11
SET SESSION SQL_MODE='traditional';
--#
-- source: suite/rpl/t/rpl_stm_sql_mode.test:17
INSERT INTO t1 (`pk`) VALUES (1), (1);
--#
-- source: suite/rpl/t/rpl_stm_user_variables.test:156
CREATE TABLE t1 ( c INT, PRIMARY KEY (c)) Engine=MyISAM;
--#
-- source: suite/rpl/t/rpl_stm_user_variables.test:160
CREATE TRIGGER tr1 AFTER INSERT ON t1 FOR EACH ROW SET @aux = -1 ;
--#
-- source: suite/rpl/t/rpl_stm_user_variables.test:162
SET @aux = 10294947273192243200;
--#
-- source: suite/rpl/t/rpl_stm_user_variables.test:163
SET @aux1= @aux;
--#
-- source: suite/rpl/t/rpl_stm_user_variables.test:165
INSERT INTO t1 VALUES (@aux) , (@aux1);
--#
-- source: suite/rpl/t/rpl_stm_user_variables_innodb.test:21
INSERT INTO t1 VALUES (@var1, 0), (@var1, 0);
--#
-- source: suite/rpl/t/rpl_stmt_default_as_expr_alter.test:28
CALL mtr.add_suppression('.statement is unsafe because it uses a system function that may return a different value on the replica.');
--#
-- source: suite/rpl/t/rpl_sync.test:31
call mtr.add_suppression("Recovery from source pos [0-9]+ and file [a-zA-Z-]*\.*[0-9]* for channel ''*");
--#
-- source: suite/rpl/t/rpl_sync.test:33
call mtr.add_suppression("Binlog has bad magic number;  It's not a binary log file that can be used by this version of MySQL");
--#
-- source: suite/rpl/t/rpl_sync.test:34
CREATE TABLE t1(a INT, PRIMARY KEY(a)) engine=innodb;
--#
-- source: suite/rpl/t/rpl_sync.test:36
insert into t1(a) values(1);
--#
-- source: suite/rpl/t/rpl_sync.test:37
insert into t1(a) values(2);
--#
-- source: suite/rpl/t/rpl_sync.test:38
insert into t1(a) values(3);
--#
-- source: suite/rpl/t/rpl_sync.test:51
insert into t1(a) values(4);
--#
-- source: suite/rpl/t/rpl_sync.test:52
insert into t1(a) values(5);
--#
-- source: suite/rpl/t/rpl_sync.test:53
insert into t1(a) values(6);
--#
-- source: suite/rpl/t/rpl_sync.test:71
SET SESSION debug="+d,crash_before_rotate_relaylog";
--#
-- source: suite/rpl/t/rpl_tablespace_without_datafile_option.test:12
CREATE TABLE t1 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY, b INT) ENGINE=InnoDB TABLESPACE=ts;
--#
-- source: suite/rpl/t/rpl_temp_table.test:12
create table t2 (n int, PRIMARY KEY(n));
--#
-- source: suite/rpl/t/rpl_temp_table.test:14
create temporary table t3 (n int not null);
--#
-- source: suite/rpl/t/rpl_temp_table.test:16
insert into t1 values(1),(2),(3),(100),(25),(26),(200),(300);
--#
-- source: suite/rpl/t/rpl_temp_table.test:20
alter table t3 add primary key(n);
--#
-- source: suite/rpl/t/rpl_temp_table.test:23
insert into t3 values (1010);
--#
-- source: suite/rpl/t/rpl_temp_table.test:25
insert into t2 select * from t3;
--#
-- source: suite/rpl/t/rpl_temp_table.test:29
insert into t2 values (1012);
--#
-- source: suite/rpl/t/rpl_temp_table.test:47
insert into t2 values(61);
--#
-- source: suite/rpl/t/rpl_temp_table.test:58
select sum(n) from t2;
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:4
SET @@time_zone='+00:00';
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:5
SET @@timestamp=25810.123456;
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:9
CREATE TABLE t1
(
 ts0 TIMESTAMP(0),
 ts1 TIMESTAMP(1),
 ts2 TIMESTAMP(2),
 ts3 TIMESTAMP(3),
 ts4 TIMESTAMP(4),
 ts5 TIMESTAMP(5),
 ts6 TIMESTAMP(6)
);
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:22
SET @ts='2001-01-01 10:10:10.123456';
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:23
INSERT INTO t1 VALUES (@ts, @ts, @ts, @ts, @ts, @ts, @ts);
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:24
INSERT INTO t1 VALUES (NOW(), NOW(), NOW(), NOW(), NOW(), NOW(), NOW());
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:25
INSERT INTO t1 VALUES (NOW(6), NOW(6), NOW(6), NOW(6), NOW(6), NOW(6), NOW(6));
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:36
CREATE TABLE t1
(
 dt0 DATETIME(0),
 dt1 DATETIME(1),
 dt2 DATETIME(2),
 dt3 DATETIME(3),
 dt4 DATETIME(4),
 dt5 DATETIME(5),
 dt6 DATETIME(6)
);
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:60
CREATE TABLE t1
(
 t0 TIME(0),
 t1 TIME(1),
 t2 TIME(2),
 t3 TIME(3),
 t4 TIME(4),
 t5 TIME(5),
 t6 TIME(6)
);
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:70
SET @t='10:10:10.123456';
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:71
INSERT INTO t1 VALUES (@t, @t, @t, @t, @t, @t, @t);
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:72
INSERT INTO t1 VALUES (CURTIME(), CURTIME(), CURTIME(), CURTIME(), CURTIME(), CURTIME(), CURTIME());
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:73
INSERT INTO t1 VALUES (CURTIME(6), CURTIME(6), CURTIME(6), CURTIME(6), CURTIME(6), CURTIME(6), CURTIME(6));
--#
-- source: suite/rpl/t/rpl_temporary_error_table_repository.test:23
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT) ENGINE= InnoDB;
--#
-- source: suite/rpl/t/rpl_temporary_error_table_repository.test:28
call mtr.add_suppression(".*worker thread retried transaction.*time.*in vain, giving up.*");
--#
-- source: suite/rpl/t/rpl_temporary_error_table_repository.test:36
INSERT INTO t1 VALUES (7,0);
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:6
call mtr.add_suppression("Deadlock found");
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:11
INSERT INTO t1 VALUES (1,1), (2,2), (3,3), (4,4);
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:14
SELECT count_transactions_retries FROM performance_schema.replication_applier_status;
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:18
UPDATE t1 SET a = 5, b = 47 WHERE a = 1;
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:22
UPDATE t1 SET a = 5, b = 5 WHERE a = 1;
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:33
call mtr.add_suppression("Replica SQL.*Could not execute Update_rows event on table test.t1");
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:34
call mtr.add_suppression("Replica SQL for channel '': worker thread retried transaction");
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:45
set @save_innodb_lock_wait_timeout=@@global.innodb_lock_wait_timeout;
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:46
set @save_replica_transaction_retries=@@global.replica_transaction_retries;
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:56
INSERT INTO t1 SET a = 6, b = 7;
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:59
INSERT INTO t1 SET a = 99, b = 99;
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:61
INSERT INTO t1 SET a = 6, b = 6;
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:75
SELECT count_transactions_retries FROM performance_schema.replication_applier_status INTO @last_retries;
--#
-- source: suite/rpl/t/rpl_terminology_use_previous.test:147
[
  "mutex",
  "rwlock",
  "cond",
  "memory",
  "thread",
  "stage",
  "command"
];
--#
-- source: suite/rpl/t/rpl_terminology_use_previous.test:325
"schema": "performance_schema",
  "column": "EVENT_NAME",
  "use_prefix": 1,
  "row_count": -1
};
--#
-- source: suite/rpl/t/rpl_terminology_use_previous.test:340
"mutex": [
     { "old": "Master_info::data_lock",
       "new": "Source_info::data_lock" },
     { "old": "Master_info::run_lock",
       "new": "Source_info::run_lock" },
     { "old": "Master_info::sleep_lock",
       "new": "Source_info::sleep_lock" },
     { "old": "Master_info::info_thd_lock",
       "new": "Source_info::info_thd_lock" },
     { "old": "Master_info::rotate_lock",
       "new": "Source_info::rotate_lock" },
     { "old": "Slave_reporting_capability::err_lock",
       "new": "Replica_reporting_capability::err_lock" },
     { "old": "key_mts_temp_table_LOCK",
       "new": "key_mta_temp_table_LOCK" },
     { "old": "key_mts_gaq_LOCK",
       "new": "key_mta_gaq_LOCK" },
     { "old": "LOCK_slave_list",
       "new": "LOCK_replica_list" },
     { "old": "LOCK_slave_net_timeout",
       "new": "LOCK_replica_net_timeout" },
     { "old": "LOCK_sql_slave_skip_counter",
       "new": "LOCK_sql_replica_skip_counter" }
  ],

  "rwlock": [
     { "old": "LOCK_sys_init_slave",
       "new": "LOCK_sys_init_replica" }
  ],

  "cond": [
     { "old": "Master_info::data_cond",
       "new": "Source_info::data_cond" },
     { "old": "Master_info::start_cond",
       "new": "Source_info::start_cond" },
     { "old": "Master_info::stop_cond",
       "new": "Source_info::stop_cond" },
     { "old": "Master_info::sleep_cond",
       "new": "Source_info::sleep_cond" },
     { "old": "Master_info::rotate_cond",
       "new": "Source_info::rotate_cond" },
     { "old": "Relay_log_info::mts_gaq_cond",
       "new": "Relay_log_info::mta_gaq_cond" }
  ],

  "memory": [
     { "old": "Slave_job_group::group_relay_log_name",
       "new": "Replica_job_group::group_relay_log_name" },
     { "old": "rpl_slave::check_temp_dir",
       "new": "rpl_replica::check_temp_dir" },
     { "old": "SLAVE_INFO",
       "new": "REPLICA_INFO" },
     { "old": "show_slave_status_io_gtid_set",
       "new": "show_replica_status_io_gtid_set" },
     { "old": "Relay_log_info::mts_coor",
       "new": "Relay_log_info::mta_coor" }
  ],

  "thread": [
     { "old": "slave_io",
       "new": "replica_io" },
     { "old": "slave_sql",
       "new": "replica_sql" },
     { "old": "slave_worker",
       "new": "replica_worker" }
  ],

  "stage": [
     { "old": "Changing master",
       "new": "Changing replication source" },
     { "old": "Checking master version",
       "new": "Checking source version" },
     { "old": "Connecting to master",
       "new": "Connecting to source" },
     { "old": "Flushing relay log and master info repository.",
       "new": "Flushing relay log and source info repository." },
     { "old": "Killing slave",
       "new": "Killing replica" },
     { "old": "Master has sent all binlog to slave; waiting for more updates",
       "new": "Source has sent all binlog to replica; waiting for more updates" },
     { "old": "Queueing master event to the relay log",
       "new": "Queueing source event to the relay log" },
     { "old": "Reconnecting after a failed master event read",
       "new": "Reconnecting after a failed source event read" },
     { "old": "Reconnecting after a failed registration on master",
       "new": "Reconnecting after a failed registration on source" },
     { "old": "Registering slave on master",
       "new": "Registering replica on source" },
     { "old": "Sending binlog event to slave",
       "new": "Sending binlog event to replica" },
     { "old": "Slave has read all relay log; waiting for more updates",
       "new": "Replica has read all relay log; waiting for more updates" },
     { "old": "Waiting for slave workers to process their queues",
       "new": "Waiting for replica workers to process their queues" },
     { "old": "Waiting for Slave Worker queue",
       "new": "Waiting for Replica Worker queue" },
     { "old": "Waiting for Slave Workers to free pending events",
       "new": "Waiting for Replica Workers to free pending events" },
     { "old": "Waiting for Slave Worker to release partition",
       "new": "Waiting for Replica Worker to release partition" },
     { "old": "Waiting until MASTER_DELAY seconds after master executed event",
       "new": "Waiting until SOURCE_DELAY seconds after source executed event" },
     { "old": "Waiting for master to send event",
       "new": "Waiting for source to send event" },
     { "old": "Waiting for master update",
       "new": "Waiting for source update" },
     { "old": "Waiting for the slave SQL thread to free enough relay log space",
       "new": "Waiting for the replica SQL thread to free relay log space" },
     { "old": "Waiting for slave mutex on exit",
       "new": "Waiting for replica mutex on exit" },
     { "old": "Waiting for slave thread to start",
       "new": "Waiting for replica thread to start" },
     { "old": "Waiting for the slave SQL thread to advance position",
       "new": "Waiting for the replica SQL thread to advance position" },
     { "old": "Waiting to reconnect after a failed registration on master",
       "new": "Waiting to reconnect after a failed registration on source" },
     { "old": "Waiting to reconnect after a failed master event read",
       "new": "Waiting to reconnect after a failed source event read" }
  ],

  "command": [
     { "old": "Register Slave",
       "new": "Register Replica",
       "con": 1 }
  ]
};
--#
-- source: suite/rpl/t/rpl_terminology_use_previous_logs.test:37
SET @save_log_output = @@global.log_output;
--#
-- source: suite/rpl/t/rpl_terminology_use_previous_logs.test:39
SET @save_long_query_time = @@global.long_query_time;
--#
-- source: suite/rpl/t/rpl_terminology_use_previous_logs.test:41
SET @save_terminology_use_previous = @@global.terminology_use_previous;
--#
-- source: suite/rpl/t/rpl_terminology_use_previous_logs.test:70
SET @@session.debug_sync = "now WAIT_FOR reached_begin_register_replica";
--#
-- source: suite/rpl/t/rpl_terminology_use_previous_logs.test:76
SET @@session.debug_sync = "now SIGNAL continue_begin_register_replica";
--#
-- source: suite/rpl/t/rpl_terminology_use_previous_replica_connect.test:49
Failed on request_dump.. for channel
;
--#
-- source: suite/rpl/t/rpl_terminology_use_previous_replica_connect.test:54
"failed_registration",
  "failed_binlog_dump",
  "failed_event_read"
];
--#
-- source: suite/rpl/t/rpl_terminology_use_previous_replica_connect.test:59
"replica_waiting_to_reconnect",
  "replica_reconnecting"
];
--#
-- source: suite/rpl/t/rpl_terminology_use_previous_replica_connect.test:94
SELECT STATE FROM INFORMATION_SCHEMA.PROCESSLIST WHERE STATE LIKE '%connect%after a failed%';
--#
-- source: suite/rpl/t/rpl_terminology_use_previous_replica_connect.test:96
SELECT STATE FROM performance_schema.processlist WHERE STATE LIKE '%connect%after a failed%';
--#
-- source: suite/rpl/t/rpl_terminology_use_previous_replica_connect.test:98
SELECT PROCESSLIST_STATE FROM performance_schema.threads WHERE PROCESSLIST_STATE LIKE '%connect%after a failed%';
--#
-- source: suite/rpl/t/rpl_terminology_use_previous_replica_connect.test:125
SET @@session.terminology_use_previous = NONE;
--#
-- source: suite/rpl/t/rpl_time_zone.test:26
set @my_time_zone= @@global.time_zone;
--#
-- source: suite/rpl/t/rpl_time_zone.test:30
set timestamp=100000000;
--#
-- source: suite/rpl/t/rpl_time_zone.test:31
create table t1 (t timestamp, n int not null auto_increment, PRIMARY KEY(n));
--#
-- source: suite/rpl/t/rpl_time_zone.test:32
create table t2 (t char(32), n int not null auto_increment, PRIMARY KEY(n));
--#
-- source: suite/rpl/t/rpl_time_zone.test:35
select @@time_zone;
--#
-- source: suite/rpl/t/rpl_time_zone.test:46
insert into t1 values ('20050101000000', NULL), ('20050611093902',NULL);
--#
-- source: suite/rpl/t/rpl_time_zone.test:47
insert into t1 values ('20040101000000',NULL), ('20040611093902',NULL);
--#
-- source: suite/rpl/t/rpl_time_zone.test:98
SELECT * FROM t2 ORDER BY n;
--#
-- source: suite/rpl/t/rpl_time_zone.test:105
set timestamp=1000072000;
--#
-- source: suite/rpl/t/rpl_time_zone.test:106
insert into t2 values (current_timestamp,NULL), (current_date,NULL), (current_time,NULL);
--#
-- source: suite/rpl/t/rpl_time_zone.test:115
insert into t2 values (from_unixtime(1000000000),NULL),
                      (unix_timestamp('2001-09-09 03:46:40'),NULL);
--#
-- source: suite/rpl/t/rpl_time_zone.test:134
insert into t2 values(convert_tz('2004-01-01 00:00:00','MET',@@time_zone),NULL);
--#
-- source: suite/rpl/t/rpl_time_zone.test:135
insert into t2 values(convert_tz('2005-01-01 00:00:00','MET','Japan'),NULL);
--#
-- source: suite/rpl/t/rpl_time_zone.test:157
CREATE TABLE t1 (a INT, b TIMESTAMP);
--#
-- source: suite/rpl/t/rpl_time_zone.test:158
INSERT INTO t1 VALUES (1, NOW());
--#
-- source: suite/rpl/t/rpl_time_zone.test:160
SET @@session.time_zone='Japan';
--#
-- source: suite/rpl/t/rpl_time_zone.test:162
UPDATE t1 SET b= '1970-01-01 08:59:59' WHERE a= 1;
--#
-- source: suite/rpl/t/rpl_time_zone.test:171
SET @@session.time_zone = default;
--#
-- source: suite/rpl/t/rpl_tlsv13.test:26
CREATE USER 'replssl'@'%' IDENTIFIED BY 'password' REQUIRE SSL;
--#
-- source: suite/rpl/t/rpl_tlsv13.test:27
GRANT REPLICATION SLAVE ON *.* TO 'replssl'@'%';
--#
-- source: suite/rpl/t/rpl_tlsv13.test:56
CHANGE REPLICATION SOURCE TO SOURCE_TLS_CIPHERSUITES='TLS_AES_128_GCM_SHA256' FOR CHANNEL 'my_channel';
--#
-- source: suite/rpl/t/rpl_tlsv13.test:78
CHANGE REPLICATION SOURCE TO SOURCE_TLS_CIPHERSUITES='TLS_AES_128_CCM_SHA256', SOURCE_RETRY_COUNT=1 FOR CHANNEL 'my_channel';
--#
-- source: suite/rpl/t/rpl_tlsv13.test:79
START REPLICA IO_THREAD FOR CHANNEL 'my_channel';
--#
-- source: suite/rpl/t/rpl_tlsv13.test:93
CHANGE REPLICATION SOURCE TO SOURCE_TLS_CIPHERSUITES='' FOR CHANNEL 'my_channel';
--#
-- source: suite/rpl/t/rpl_tlsv13.test:107
CHANGE REPLICATION SOURCE TO SOURCE_TLS_CIPHERSUITES=NULL FOR CHANNEL 'my_channel';
--#
-- source: suite/rpl/t/rpl_tlsv13.test:123
DROP USER 'replssl';
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:24
CREATE TABLE t1 (a CHAR(30));
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:25
CREATE TEMPORARY TABLE t2 (b CHAR(60));
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:29
CREATE FUNCTION f1 () RETURNS TINYINT RETURN 13;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:30
INSERT INTO t2 VALUES ("CREATE FUNCTION f1 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:33
CREATE FUNCTION f2 () RETURNS TINYINT RETURN 13;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:37
ALTER FUNCTION f2 SQL SECURITY INVOKER;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:38
INSERT INTO t2 VALUES ("ALTER FUNCTION f2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:43
INSERT INTO t2 VALUES ("DROP FUNCTION f2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:48
INSERT INTO t2 VALUES ("CREATE PROCEDURE p1 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:51
CREATE PROCEDURE p2() SELECT 1;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:55
ALTER PROCEDURE p2 SQL SECURITY INVOKER;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:56
INSERT INTO t2 VALUES ("ALTER PROCEDURE P2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:60
INSERT INTO t2 VALUES ("DROP PROCEDURE p2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:64
CREATE EVENT e1 ON SCHEDULE EVERY 10 HOUR DO SELECT 1;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:65
INSERT INTO t2 VALUES ("CREATE EVENT e1 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:68
CREATE EVENT e2 ON SCHEDULE EVERY 10 HOUR DO SELECT 1;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:72
ALTER EVENT e2 ON SCHEDULE EVERY 20 HOUR DO SELECT 1;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:73
INSERT INTO t2 VALUES ("ALTER EVENT e2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:77
INSERT INTO t2 VALUES ("DROP EVENT e2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:82
INSERT INTO t2 VALUES ("CREATE DATABASE mysqltest1 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:90
INSERT INTO t2 VALUES ("DROP DATABASE mysqltest2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:97
CREATE USER test_1@localhost;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:98
INSERT INTO t2 VALUES ("CREATE USER test_1@localhost with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:105
GRANT SELECT ON t1 TO test_2@localhost;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:106
INSERT INTO t2 VALUES ("GRANT select on table to user with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:109
GRANT ALL ON f2 TO test_2@localhost;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:110
INSERT INTO t2 VALUES ("GRANT ALL ON f2 TO test_2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:113
GRANT ALL ON p2 TO test_2@localhost;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:114
INSERT INTO t2 VALUES ("GRANT ALL ON p2 TO test_2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:117
GRANT USAGE ON *.* TO test_2@localhost;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:118
INSERT INTO t2 VALUES ("GRANT USAGE ON *.* TO test_2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:122
REVOKE ALL PRIVILEGES ON f2 FROM test_2@localhost;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:123
INSERT INTO t2 VALUES ("REVOKE ALL PRIVILEGES on function to user with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:126
REVOKE ALL PRIVILEGES ON p2 FROM test_2@localhost;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:127
INSERT INTO t2 VALUES ("REVOKE ALL PRIVILEGES on procedure to user with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:130
REVOKE ALL PRIVILEGES ON t1 FROM test_2@localhost;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:131
INSERT INTO t2 VALUES ("REVOKE ALL PRIVILEGES on table to user with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:134
REVOKE USAGE ON *.* FROM test_2@localhost;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:135
INSERT INTO t2 VALUES ("REVOKE USAGE ON *.* TO test_2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:139
RENAME USER test_2@localhost TO test_3@localhost;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:140
INSERT INTO t2 VALUES ("RENAME USER test_2 TO test_3 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:147
DROP USER test_3@localhost;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:148
INSERT INTO t2 VALUES ("DROP USER test_3@localhost with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:155
CREATE TABLE db.t1 LIKE t2;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:182
CREATE TABLE t1 LIKE temp_t1;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL_myisam.test:35
CREATE TABLE t2 LIKE temp_t2;
--#
-- source: suite/rpl/t/rpl_transaction_size.test:43
CREATE TABLE t1 (c1 INT AUTO_INCREMENT PRIMARY KEY, c2 LONGTEXT);
--#
-- source: suite/rpl/t/rpl_transaction_size.test:74
CREATE TABLE t2 (c1 INT AUTO_INCREMENT PRIMARY KEY, c2 TEXT);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:15
CREATE TABLE t1 (a BINARY(1) PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:31
CREATE TABLE t1 (a BINARY(1), b BINARY(1) PRIMARY KEY INVISIBLE);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:35
INSERT INTO t1 (a, b) VALUES(0, 1);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:38
UPDATE t1 SET b=3 WHERE b=1;
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:47
CREATE TABLE t1(a BINARY(1), b BINARY(1), PRIMARY KEY(a, b));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:63
CREATE TABLE t1 (c1 BINARY(1) PRIMARY KEY, c2 BINARY(1) NOT NULL UNIQUE, c3 BINARY(1) NOT NULL UNIQUE);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:69
UPDATE t1 SET c1=5 WHERE c1=1;
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:77
CREATE TABLE t1 (a BINARY(1), d BINARY(1), b BINARY(1) NOT NULL UNIQUE, c BINARY(1) NOT NULL UNIQUE, PRIMARY KEY(a, d));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:92
CREATE TABLE t1 (a BINARY(1), d BINARY(1), b BINARY(1) NOT NULL UNIQUE INVISIBLE, c BINARY(1) NOT NULL UNIQUE INVISIBLE, PRIMARY KEY(a, d));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:96
INSERT INTO t1 (a, d, b, c) VALUES (1, 2, 3, 4);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:110
CREATE TABLE t2 (b BINARY(1) PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:111
CREATE TABLE t3 (c1 BINARY(1), c2 BINARY(1) NOT NULL UNIQUE, PRIMARY KEY(c1, c2), FOREIGN KEY(c1) REFERENCES t1(a), FOREIGN KEY(c2) REFERENCES t2(b));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:122
UPDATE t3 SET c1=3 WHERE c1=1;
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:134
CREATE TABLE t1 (c1 BINARY(1) PRIMARY KEY, c2 BINARY(1), UNIQUE KEY(c2));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:135
CREATE TABLE t2 (x1 BINARY(1) PRIMARY KEY, x2 BINARY(1), FOREIGN KEY (x2) REFERENCES t1(c2));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:146
UPDATE t2 SET x2=2 WHERE x1=1;
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:157
CREATE TABLE t1 (c1 BINARY(1) PRIMARY KEY, c2 BINARY(1) INVISIBLE, UNIQUE KEY(c2));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:159
CREATE TABLE t2 (x1 BINARY(1) PRIMARY KEY, x2 BINARY(1) INVISIBLE, FOREIGN KEY (x2) REFERENCES t1(c2));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:162
INSERT INTO t1 (c1, c2) VALUES (1,1);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:165
INSERT INTO t1 (c1, c2) VALUES (2,2);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:168
INSERT INTO t2 (x1, x2) VALUES (1,1);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:182
CREATE TABLE t1 (c1 BINARY(1) PRIMARY KEY, c2 BINARY(1), KEY(c2));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:205
CREATE TABLE t1(a BINARY(1), b BINARY(1), c BINARY(1), PRIMARY KEY (a,b,c));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:206
CREATE TABLE t2(d BINARY(1), e BINARY(1), f BINARY(1), PRIMARY KEY (d,e,f), CONSTRAINT foreign_key_t2_t1 FOREIGN KEY (d,e,f) REFERENCES t1(a,b,c));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:209
INSERT INTO t1 VALUES (4,2,3);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:213
INSERT INTO t2 VALUES (1,2,3);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:217
UPDATE t2 SET d=4 WHERE d=1;
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:228
CREATE TABLE t1 (a BINARY(1) PRIMARY KEY, b BINARY(1) NOT NULL, c BINARY(1) NOT NULL, UNIQUE KEY key_b_c(b,c));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:229
CREATE TABLE t2 (d BINARY(1) PRIMARY KEY, e BINARY(1) NOT NULL, f BINARY(1) NOT NULL, UNIQUE KEY key_e_f(e,f), FOREIGN KEY(e,f) REFERENCES t1(b,c));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:235
INSERT INTO t1 VALUES (4,5,6);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:243
UPDATE t2 SET d=4,e=5,f=6 WHERE d=1;
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:254
CREATE TABLE t1(a VARCHAR(64), PRIMARY KEY(a(4)));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:255
INSERT INTO t1 VALUES ('aaaaxxxx');
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:259
INSERT INTO t1 VALUES ('ddddxxxx');
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:263
UPDATE t1 SET a = 'bbbbxxxx' WHERE a = 'ddddxxxx';
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:273
CREATE TABLE t1(a VARCHAR(64), b VARCHAR(64), PRIMARY KEY(a(4), b(4)));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:278
INSERT INTO t1 VALUES ('aaaaxxxx', 'ccccxxxx');
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:282
UPDATE t1 SET b = 'ddddxxxx' WHERE b = 'ccccxxxx';
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:292
CREATE TABLE t1(p BINARY, a VARCHAR(64), PRIMARY KEY(p), UNIQUE KEY(a(4)));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:293
INSERT INTO t1 VALUES (1, 'aaaaxxxx');
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:297
INSERT INTO t1 VALUES (2, 'bbbbxxxx');
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:301
UPDATE t1 SET a = 'ddddxxxx' WHERE a = 'bbbbxxxx';
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:311
CREATE TABLE t1(p BINARY, a VARCHAR(64), b VARCHAR(64), PRIMARY KEY(p), UNIQUE KEY(a(4), b(4)));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:312
INSERT INTO t1 VALUES (1, 'aaaaxxxx', 'bbbbxxxx');
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:316
INSERT INTO t1 VALUES (2, 'aaaaxxxx', 'ccccxxxx');
--#
-- source: suite/rpl/t/rpl_trigger_with_extra_key_on_replica.test:42
CREATE TABLE t1 (f1 INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_trigger_with_extra_key_on_replica.test:44
CREATE TABLE t2 (f1 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_trigger_with_extra_key_on_replica.test:46
CREATE TABLE t3 (f1 TEXT);
--#
-- source: suite/rpl/t/rpl_trigger_with_extra_key_on_replica.test:50
ALTER TABLE t2 ADD f2 INT NOT NULL AUTO_INCREMENT PRIMARY KEY AFTER f1;
--#
-- source: suite/rpl/t/rpl_trigger_with_extra_key_on_replica.test:64
CREATE TRIGGER insert_trigger BEFORE INSERT ON t1
FOR EACH ROW
BEGIN
INSERT INTO t2(f1) VALUES (1);
INSERT INTO t2(f1) VALUES (2);
END;
--#
-- source: suite/rpl/t/rpl_trigger_with_extra_key_on_replica.test:73
CREATE FUNCTION multi_event_function() RETURNS INT BEGIN
  INSERT INTO t3 VALUES (REPEAT('a', 300));
  INSERT INTO t3 VALUES ('a');
  RETURN 0;
END;
--#
-- source: suite/rpl/t/rpl_trigger_with_extra_key_on_replica.test:91
INSERT INTO t1 VALUES (99);
--#
-- source: suite/rpl/t/rpl_trigger_with_extra_key_on_replica.test:93
SELECT multi_event_function();
--#
-- source: suite/rpl/t/rpl_trigger_with_extra_key_on_replica.test:113
DROP FUNCTION multi_event_function;
--#
-- source: suite/rpl/t/rpl_trigger_with_extra_key_on_replica.test:114
DROP TRIGGER insert_trigger;
--#
-- source: suite/rpl/t/rpl_truncate_relaylog.test:81
CREATE TABLE t1 (c1 INT NOT NULL PRIMARY KEY AUTO_INCREMENT, c2 LONGTEXT) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_truncate_relaylog_load.test:66
CALL mtr.add_suppression("GTID_LOG_EVENT, GTID_TAGGED_LOG_EVENT or ANONYMOUS_GTID_LOG_EVENT is not expected in an event stream after a GTID_LOG_EVENT, GTID_TAGGED_LOG_EVENT or an ANONYMOUS_GTID_LOG_EVENT.");
--#
-- source: suite/rpl/t/rpl_truncate_relaylog_load.test:67
CALL mtr.add_suppression("An unexpected event sequence was detected by the IO thread while queuing the event received from source");
--#
-- source: suite/rpl/t/rpl_truncate_relaylog_load.test:88
CREATE TABLE src_wait_for_flush_to_finish (c INT) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_truncate_relaylog_load.test:146
DROP TABLE src_wait_for_flush_to_finish;
--#
-- source: suite/rpl/t/rpl_trx_boundary_parser_relay_log_recovery.test:16
CALL mtr.add_suppression('Recovery from source pos');
--#
-- source: suite/rpl/t/rpl_trx_boundary_parser_relay_log_recovery.test:24
FLUSH LOCAL BINARY LOGS;
--#
-- source: suite/rpl/t/rpl_trx_boundary_parser_warning.test:22
call mtr.add_suppression("Statement is unsafe because it is being used inside a XA transaction");
--#
-- source: suite/rpl/t/rpl_trx_boundary_parser_warning.test:31
call mtr.add_suppression("An unexpected event sequence was detected by the IO thread");
--#
-- source: suite/rpl/t/rpl_trx_boundary_parser_warning.test:32
call mtr.add_suppression("GTID_LOG_EVENT.* is not expected in an event stream");
--#
-- source: suite/rpl/t/rpl_trx_boundary_parser_warning.test:33
call mtr.add_suppression("QUERY.* is not expected in an event stream");
--#
-- source: suite/rpl/t/rpl_trx_boundary_parser_warning.test:34
CALL mtr.add_suppression("Unsafe statement written to the binary log using statement format since*");
--#
-- source: suite/rpl/t/rpl_trx_boundary_parser_warning.test:43
SET @var= 10;
--#
-- source: suite/rpl/t/rpl_trx_boundary_parser_warning.test:44
CREATE EVENT ev1 ON SCHEDULE EVERY @var HOUR DO INSERT INTO t1 VALUES (0);
--#
-- source: suite/rpl/t/rpl_trx_boundary_parser_warning.test:46
CREATE TABLE t1 (c1 INT) ENGINE= InnoDB;
--#
-- source: suite/rpl/t/rpl_trx_boundary_parser_warning.test:48
CREATE TABLE t2 (c1 INT) ENGINE= MyISAM;
--#
-- source: suite/rpl/t/rpl_trx_boundary_parser_warning.test:91
CREATE TABLE saved_positions (id INTEGER, pos INTEGER);
--#
-- source: suite/rpl/t/rpl_trx_boundary_parser_warning.test:97
SET DEBUG_SYNC='now WAIT_FOR reached_queuing_event';
--#
-- source: suite/rpl/t/rpl_trx_boundary_parser_warning.test:127
SET DEBUG_SYNC= 'now SIGNAL continue_queuing_event';
--#
-- source: suite/rpl/t/rpl_trx_boundary_parser_warning.test:330
DROP TABLE saved_positions;
--#
-- source: suite/rpl/t/rpl_type_conv_utf8_utf8mb4.test:111
CREATE TABLE t1 (c1 LONGBLOB);
--#
-- source: suite/rpl/t/rpl_type_conv_utf8_utf8mb4.test:115
CREATE TABLE t1 (c1 TINYBLOB);
--#
-- source: suite/rpl/t/rpl_typeconv_innodb.test:10
SET @saved_replica_type_conversions = @@GLOBAL.REPLICA_TYPE_CONVERSIONS;
--#
-- source: suite/rpl/t/rpl_typeconv_innodb.test:14
CREATE TABLE t1(b1 BIT(1), b2 BIT(2), b3 BIT(3)) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_typeconv_innodb.test:15
INSERT INTO t1 VALUES (b'0', b'01', b'101');
--#
-- source: suite/rpl/t/rpl_unsafe_skip_locked_nowait.test:3
call mtr.add_suppression("unsafe because it uses SKIP LOCKED");
--#
-- source: suite/rpl/t/rpl_unsafe_skip_locked_nowait.test:11
CREATE TABLE t1( a INT PRIMARY KEY, b INT );
--#
-- source: suite/rpl/t/rpl_unsafe_skip_locked_nowait.test:12
INSERT INTO t1 VALUES (1, 1), (2, 1), (3, 1);
--#
-- source: suite/rpl/t/rpl_unsafe_skip_locked_nowait.test:14
CREATE TABLE t2( a INT, b INT );
--#
-- source: suite/rpl/t/rpl_unsafe_skip_locked_nowait.test:15
CREATE TABLE t3( a INT, b INT );
--#
-- source: suite/rpl/t/rpl_unsafe_skip_locked_nowait.test:19
SELECT * FROM t1 WHERE a = 2 FOR UPDATE;
--#
-- source: suite/rpl/t/rpl_unsafe_skip_locked_nowait.test:24
INSERT INTO t2 SELECT * FROM t1 FOR UPDATE NOWAIT;
--#
-- source: suite/rpl/t/rpl_unsafe_skip_locked_nowait.test:25
INSERT INTO t2 SELECT * FROM t1 FOR UPDATE SKIP LOCKED;
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:34
CREATE TABLE t1(id INT AUTO_INCREMENT, i INT, PRIMARY KEY (id)) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:35
CREATE TABLE t2(id INT AUTO_INCREMENT, i INT, PRIMARY KEY (id)) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:38
CREATE TRIGGER trig1 AFTER INSERT ON t1
FOR EACH ROW
  INSERT INTO t2(i) VALUES(new.i);
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:46
INSERT INTO t2(i) VALUES (1);
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:51
INSERT INTO t1(i) VALUES(2);
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:56
INSERT INTO t1(i) VALUES(3);
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:81
CREATE TABLE t1(i INT) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:85
INSERT INTO t1 values (1), (2), (3);
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:96
INSERT INTO t2(i) SELECT i FROM t1;
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:100
LOCK TABLES t2 WRITE, t1 READ;
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:124
CREATE TABLE t1(i INT, j INT, UNIQUE KEY(i), UNIQUE KEY(j)) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:127
INSERT INTO t1 (i,j) VALUES (1,2) ON DUPLICATE KEY UPDATE j=j+1;
--#
-- source: suite/rpl/t/rpl_unsafe_statements_myisam.test:26
CREATE TABLE t1(i int, id INT AUTO_INCREMENT, PRIMARY KEY (i, id)) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_unsafe_statements_myisam.test:29
INSERT INTO t1 (i) values (1);
--#
-- source: suite/rpl/t/rpl_unsafe_statements_myisam.test:34
INSERT INTO t1 (i) values (2);
--#
-- source: suite/rpl/t/rpl_user.test:12
delete from mysql.user where Host='fakehost';
--#
-- source: suite/rpl/t/rpl_user.test:27
create user 'bar'@'fakehost';
--#
-- source: suite/rpl/t/rpl_user.test:56
drop user 'bar'@'fakehost';
--#
-- source: suite/rpl/t/rpl_user.test:112
CREATE USER 9591_user@localhost IDENTIFIED WITH caching_sha2_password BY 'abcd' REQUIRE NONE;
--#
-- source: suite/rpl/t/rpl_user.test:114
SELECT Host, User, Plugin FROM mysql.user WHERE user='9591_user';
--#
-- source: suite/rpl/t/rpl_user.test:129
DROP USER 9591_user@localhost;
--#
-- source: suite/rpl/t/rpl_user.test:141
CREATE USER 11544_u1@localhost REQUIRE NONE PASSWORD REQUIRE CURRENT;
--#
-- source: suite/rpl/t/rpl_user.test:142
CREATE USER 11544_u2@localhost REQUIRE NONE PASSWORD REQUIRE CURRENT OPTIONAL;
--#
-- source: suite/rpl/t/rpl_user.test:143
CREATE USER 11544_u3@localhost REQUIRE NONE PASSWORD REQUIRE CURRENT DEFAULT;
--#
-- source: suite/rpl/t/rpl_user.test:147
SELECT user, Password_require_current FROM mysql.user WHERE user like '11544_u%';
--#
-- source: suite/rpl/t/rpl_user.test:151
DROP USER 11544_u1@localhost;
--#
-- source: suite/rpl/t/rpl_user.test:152
DROP USER 11544_u2@localhost;
--#
-- source: suite/rpl/t/rpl_user.test:153
DROP USER 11544_u3@localhost;
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:6
CREATE USER password_lock_both@localhost FAILED_LOGIN_ATTEMPTS 2 PASSWORD_LOCK_TIME 3;
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:9
SELECT user_attributes FROM mysql.user WHERE user='password_lock_both';
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:15
SELECT user_attributes FROM mysql.user WHERE user='failed_login_attempts';
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:21
SELECT user_attributes FROM mysql.user WHERE user='password_lock_time';
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:24
CREATE USER password_lock_time_unbounded@localhost PASSWORD_LOCK_TIME UNBOUNDED;
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:27
SELECT user_attributes FROM mysql.user WHERE user='password_lock_time_unbounded';
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:30
CREATE USER password_lock_none@localhost;
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:33
SELECT user_attributes FROM mysql.user WHERE user='password_lock_none';
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:43
ALTER USER password_lock_both@localhost FAILED_LOGIN_ATTEMPTS 3 PASSWORD_LOCK_TIME 4;
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:48
ALTER USER password_lock_both@localhost FAILED_LOGIN_ATTEMPTS 0 PASSWORD_LOCK_TIME 0;
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:53
ALTER USER failed_login_attempts@localhost FAILED_LOGIN_ATTEMPTS 3;
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:59
ALTER USER password_lock_time@localhost PASSWORD_LOCK_TIME UNBOUNDED;
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:65
ALTER USER password_lock_time_unbounded@localhost PASSWORD_LOCK_TIME 1;
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:71
ALTER USER password_lock_none@localhost;
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:83
DROP USER password_lock_both@localhost, failed_login_attempts@localhost, password_lock_time@localhost, password_lock_time_unbounded@localhost, password_lock_none@localhost;
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:13
CALL mtr.add_suppression('Following users were specified in CREATE USER IF NOT EXISTS');
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:63
CREATE USER IF NOT EXISTS slave_user2@localhost;
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:77
DROP USER IF EXISTS slave_user2@localhost;
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:80
DROP USER IF EXISTS wl8540@nohost1, wl8540@nohost2,
                    slave_user1@localhost,slave_user2@localhost;
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:92
set @@session.sql_log_bin=0;
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:93
CREATE USER u3,u4;
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:94
set @@session.sql_log_bin=1;
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:96
ALTER USER IF EXISTS u1, u2, u3, u4 ACCOUNT LOCK;
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:97
CREATE USER IF NOT EXISTS u1, u2, u3, u4;
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:98
DROP USER IF EXISTS u1, u2, u3, u4;
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:145
DROP USER u3,u4;
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:226
CREATE USER IF NOT EXISTS u1 PASSWORD EXPIRE INTERVAL 66666 DAY;
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:228
ALTER USER IF EXISTS u1 PASSWORD EXPIRE INTERVAL 66666 DAY;
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:275
SET @old_password_history= @@GLOBAL.password_history;
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:284
ALTER USER IF EXISTS default_def@localhost IDENTIFIED BY 'haha',u1 IDENTIFIED BY 'xyz',u2 IDENTIFIED BY 'pqr';
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:300
ALTER USER IF EXISTS now_renamed@localhost IDENTIFIED BY 'haha',u1 IDENTIFIED BY 'mno',u2 IDENTIFIED BY 'pqr';
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:318
CREATE USER IF NOT EXISTS u1, no_pwd_history_err@localhost IDENTIFIED BY 'haha'
  PASSWORD HISTORY 0 PASSWORD REUSE INTERVAL 0 DAY;
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:323
ALTER USER IF EXISTS u1, no_pwd_history@localhost IDENTIFIED BY 'hihi';
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:327
DROP USER IF EXISTS u1,no_pwd_history@localhost;
--#
-- source: suite/rpl/t/rpl_user_lock.test:22
DROP TRIGGER IF EXISTS trig_t1_ins;
--#
-- source: suite/rpl/t/rpl_user_lock.test:39
INSERT INTO t1 SELECT IS_USED_LOCK('a'),   2;
--#
-- source: suite/rpl/t/rpl_user_lock.test:41
INSERT INTO t1 SELECT IS_FREE_LOCK('a'),   3;
--#
-- source: suite/rpl/t/rpl_user_lock.test:43
INSERT INTO t1 SELECT RELEASE_LOCK('a'),   4;
--#
-- source: suite/rpl/t/rpl_user_lock.test:45
INSERT INTO t1 SELECT RELEASE_ALL_LOCKS(), 5;
--#
-- source: suite/rpl/t/rpl_user_lock.test:62
INSERT INTO t1 VALUES (6,6), (7,7), (8,8);
--#
-- source: suite/rpl/t/rpl_user_variables.test:53
create table t1(n char(30)) CHARACTER SET latin1;
--#
-- source: suite/rpl/t/rpl_user_variables.test:54
set @i1:=12345678901234, @i2:=-12345678901234, @i3:=0, @i4:=-1;
--#
-- source: suite/rpl/t/rpl_user_variables.test:55
set @s1:='This is a test', @r1:=12.5, @r2:=-12.5;
--#
-- source: suite/rpl/t/rpl_user_variables.test:56
set @n1:=null;
--#
-- source: suite/rpl/t/rpl_user_variables.test:57
set @s2:='', @s3:='abc\'def', @s4:= 'abc\\def', @s5:= 'abc''def';
--#
-- source: suite/rpl/t/rpl_user_variables.test:58
insert into t1 values (@i1), (@i2), (@i3), (@i4);
--#
-- source: suite/rpl/t/rpl_user_variables.test:59
insert into t1 values (@r1), (@r2);
--#
-- source: suite/rpl/t/rpl_user_variables.test:60
insert into t1 values (@s1), (@s2), (@s3), (@s4), (@s5);
--#
-- source: suite/rpl/t/rpl_user_variables.test:61
insert into t1 values (@n1);
--#
-- source: suite/rpl/t/rpl_user_variables.test:62
insert into t1 values (@n2);
--#
-- source: suite/rpl/t/rpl_user_variables.test:63
insert into t1 values (@a:=0), (@a:=@a+1), (@a:=@a+1);
--#
-- source: suite/rpl/t/rpl_user_variables.test:64
insert into t1 values (@a+(@b:=@a+1));
--#
-- source: suite/rpl/t/rpl_user_variables.test:65
set @q:='abc';
--#
-- source: suite/rpl/t/rpl_user_variables.test:66
insert t1 values (@q), (@q:=concat(@q, 'n1')), (@q:=concat(@q, 'n2'));
--#
-- source: suite/rpl/t/rpl_user_variables.test:67
set @a:=5;
--#
-- source: suite/rpl/t/rpl_user_variables.test:68
insert into t1 values (@a),(@a);
--#
-- source: suite/rpl/t/rpl_user_variables.test:71
select * from t1 where n = '<nonexistant>';
--#
-- source: suite/rpl/t/rpl_user_variables.test:73
insert into t1 values (@a),(@a),(@a*5);
--#
-- source: suite/rpl/t/rpl_user_variables.test:78
insert into t1 select * FROM (select @var1 union  select @var2) AS t2;
--#
-- source: suite/rpl/t/rpl_user_variables.test:99
DROP TABLE IF EXISTS t20;
--#
-- source: suite/rpl/t/rpl_user_variables.test:100
DROP TABLE IF EXISTS t21;
--#
-- source: suite/rpl/t/rpl_user_variables.test:101
DROP PROCEDURE IF EXISTS test.insert;
--#
-- source: suite/rpl/t/rpl_user_variables.test:104
CREATE TABLE t20 (a VARCHAR(20));
--#
-- source: suite/rpl/t/rpl_user_variables.test:105
CREATE TABLE t21 (a VARCHAR(20));
--#
-- source: suite/rpl/t/rpl_user_variables.test:110
CREATE PROCEDURE test.insert()
BEGIN
  IF (@VAR)
  THEN
      INSERT INTO test.t20 VALUES ('SP_TRUE');
  ELSE
      INSERT INTO test.t20 VALUES ('SP_FALSE');
  END IF;
END|



CREATE TRIGGER test.insert_bi BEFORE INSERT
    ON test.t20 FOR EACH ROW
    BEGIN
      IF (@VAR)
      THEN
        INSERT INTO test.t21 VALUES ('TRIG_TRUE');
      ELSE
        INSERT INTO test.t21 VALUES ('TRIG_FALSE');
      END IF;
    END|
DELIMITER ;|

--source include/rpl/sync_to_replica.inc
connection master;



SET @VAR=0;
CALL test.insert();
SET @VAR=1;
CALL test.insert();

--echo On master: Check the tables for correct data

SELECT * FROM t20;
SELECT * FROM t21;

--source include/rpl/sync_to_replica.inc

--echo On slave: Check the tables for correct data and it matches master

SELECT * FROM t20;
SELECT * FROM t21;
connection master;



DROP TABLE t20;
DROP TABLE t21;
DROP PROCEDURE test.insert;




--disable_warnings
DROP TABLE IF EXISTS t1;
DROP FUNCTION IF EXISTS test.square;
--enable_warnings

CREATE TABLE t1 (i INT);



CREATE FUNCTION test.square() RETURNS INTEGER DETERMINISTIC RETURN 
(@var * @var);



SET @var = 1;
INSERT INTO t1 VALUES (square());
SET @var = 2;
INSERT INTO t1 VALUES (square());
SET @var = 3;
INSERT INTO t1 VALUES (square());
SET @var = 4;
INSERT INTO t1 VALUES (square());
SET @var = 5;
INSERT INTO t1 VALUES (square());

--echo On master: Retrieve the values from the table

SELECT * FROM t1;

--source include/rpl/sync_to_replica.inc

--echo On slave: Retrieve the values from the table and verify they are the same as on master

SELECT * FROM t1;

connection master;



DROP TABLE t1;
DROP FUNCTION test.square;





--disable_warnings
DROP TABLE IF EXISTS t1;
DROP FUNCTION IF EXISTS f1;
DROP FUNCTION IF EXISTS f2;
--enable_warnings

CREATE TABLE t1(a int);
DELIMITER;
--#
-- source: suite/rpl/t/rpl_user_variables.test:225
CREATE FUNCTION f1() returns int deterministic BEGIN
  return @a;
END |

CREATE FUNCTION f2() returns int deterministic BEGIN
  IF (@b > 0) then
    SET @c = (@a + @b);
  else
    SET @c = (@a - 1);
  END if;
  return @c;
END |
DELIMITER ;|

--source include/rpl/sync_to_replica.inc
connection master;




SET @a=500;
INSERT INTO t1 values(f1());
SET @b = 125;
SET @c = 1;
INSERT INTO t1 values(f2());

--echo On master: Retrieve the values from the table

--source include/rpl/sync_to_replica.inc
connection master;

SELECT * from t1;

connection slave;

--echo On slave: Check the tables for correct data and it matches master

SELECT * from t1;

connection master;



DROP TABLE t1;
DROP FUNCTION f1;
DROP FUNCTION f2;







--disable_warnings
DROP TABLE IF EXISTS t1;
DROP TABLE IF EXISTS t2;
--enable_warnings
CREATE TABLE t1 (i int);
CREATE TABLE t2 (k int);
DELIMITER;
--#
-- source: suite/rpl/t/rpl_user_variables.test:289
CREATE trigger t1_bi before INSERT on t1 for each row BEGIN
  INSERT INTO t2 values (@a);
  SET @a:=42;
  INSERT INTO t2 values (@a);
END |
DELIMITER ;|

--source include/rpl/sync_to_replica.inc
connection master;



SET @a:=100;
INSERT INTO t1 values (5);

--echo On master: Check to see that data was inserted correctly in both tables

SELECT * from t1;
SELECT * from t2;

--source include/rpl/sync_to_replica.inc

--echo On slave: Check the tables for correct data and it matches master

SELECT * from t1;
SELECT * from t2;

connection master;
drop table t1, t2;




connection master;
create table t1(a int, b int);
prepare s1 from 'insert into t1 values (@x:=@x+1, ?)';
set @x=1; execute s1 using @x;
select * from t1;
--source include/rpl/sync_to_replica.inc
connection slave;
select * from t1;
connection master;
drop table t1;





connection master;
create table t1(a int);
insert into t1 values (1),(2);
prepare s1 from 'insert into t1 select a from t1 limit ?';
--echo First, execute query using a signed integer
set @x=CAST(1 AS SIGNED);
--disable_warnings
execute s1 using @x;
--enable_warnings
--echo Next, execute query using an unsigned integer
set @x=CAST(1 AS UNSIGNED);
--disable_warnings
execute s1 using @x;
--enable_warnings
select * from t1;
--source include/rpl/sync_to_replica.inc
connection slave;
select * from t1;
connection master;
drop table t1;

--echo End of 5.0 tests.







--disable_warnings
DROP FUNCTION IF EXISTS f1;
DROP FUNCTION IF EXISTS f2;
--enable_warnings

CREATE TABLE t1 (i INT);




CREATE FUNCTION f1() RETURNS INT RETURN @a; DELIMITER;
--#
-- source: suite/rpl/t/rpl_user_variables.test:376
CREATE 
FUNCTION f2() RETURNS INT BEGIN
  INSERT INTO t1 VALUES (10 + @a);
  RETURN 0;
END|
DELIMITER ;|

--source include/rpl/sync_to_replica.inc
connection master;



SET @a:=123;
SELECT f1(), f2();

--echo On master: Check to see that data was inserted correctly

INSERT INTO t1 VALUES(f1());
SELECT * FROM t1;

--source include/rpl/sync_to_replica.inc

--echo On slave: Check the table for correct data and it matches master

SELECT * FROM t1;

connection master;



DROP FUNCTION f1;
DROP FUNCTION f2;
DROP TABLE t1;

--source include/rpl/sync_to_replica.inc

--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_variables.test:77
SET @m_default_week_format=  @@global.default_week_format;
--#
-- source: suite/rpl/t/rpl_variables.test:78
SET @m_init_replica=           @@global.init_replica;
--#
-- source: suite/rpl/t/rpl_variables.test:79
SET @m_lc_time_names=        @@global.lc_time_names;
--#
-- source: suite/rpl/t/rpl_variables.test:80
SET @m_low_priority_updates= @@global.low_priority_updates;
--#
-- source: suite/rpl/t/rpl_variables.test:81
SET @m_relay_log_purge=      @@global.relay_log_purge;
--#
-- source: suite/rpl/t/rpl_variables.test:82
SET @m_replica_exec_mode=      @@global.replica_exec_mode;
--#
-- source: suite/rpl/t/rpl_variables.test:83
SET @m_sql_mode=             @@global.sql_mode;
--#
-- source: suite/rpl/t/rpl_variables.test:84
SET @m_sync_binlog=          @@global.sync_binlog;
--#
-- source: suite/rpl/t/rpl_variables.test:88
SET @s_default_week_format=  @@global.default_week_format;
--#
-- source: suite/rpl/t/rpl_variables.test:89
SET @s_init_replica=           @@global.init_replica;
--#
-- source: suite/rpl/t/rpl_variables.test:90
SET @s_lc_time_names=        @@global.lc_time_names;
--#
-- source: suite/rpl/t/rpl_variables.test:91
SET @s_low_priority_updates= @@global.low_priority_updates;
--#
-- source: suite/rpl/t/rpl_variables.test:92
SET @s_relay_log_purge=      @@global.relay_log_purge;
--#
-- source: suite/rpl/t/rpl_variables.test:93
SET @s_replica_exec_mode=      @@global.replica_exec_mode;
--#
-- source: suite/rpl/t/rpl_variables.test:94
SET @s_sql_mode=             @@global.sql_mode;
--#
-- source: suite/rpl/t/rpl_variables.test:95
SET @s_sync_binlog=          @@global.sync_binlog;
--#
-- source: suite/rpl/t/rpl_variables.test:101
SET @@sql_big_selects = OFF;
--#
-- source: suite/rpl/t/rpl_variables.test:102
SET @@last_insert_id = 10;
--#
-- source: suite/rpl/t/rpl_variables.test:104
SET @@local.low_priority_updates = OFF;
--#
-- source: suite/rpl/t/rpl_variables.test:106
SET @@local.default_week_format = 2;
--#
-- source: suite/rpl/t/rpl_variables.test:108
SET @@local.lc_time_names = 'zh_TW';
--#
-- source: suite/rpl/t/rpl_variables.test:110
SET @@local.sql_mode = 'ANSI_QUOTES,HIGH_NOT_PRECEDENCE';
--#
-- source: suite/rpl/t/rpl_variables.test:111
SET @user_num = 10;
--#
-- source: suite/rpl/t/rpl_variables.test:112
SET @user_text = 'Alunda';
--#
-- source: suite/rpl/t/rpl_variables.test:152
CREATE TABLE tstmt (id INT AUTO_INCREMENT PRIMARY KEY,
                    truth BOOLEAN,
                    num INT,
                    text VARCHAR(100));
--#
-- source: suite/rpl/t/rpl_variables.test:156
CREATE TABLE tproc LIKE tstmt;
--#
-- source: suite/rpl/t/rpl_variables.test:157
CREATE TABLE tfunc LIKE tstmt;
--#
-- source: suite/rpl/t/rpl_variables.test:158
CREATE TABLE ttrig LIKE tstmt;
--#
-- source: suite/rpl/t/rpl_variables.test:159
CREATE TABLE tprep LIKE tstmt;
--#
-- source: suite/rpl/t/rpl_variables.test:162
CREATE TABLE trigger_table (text CHAR(4));
--#
-- source: suite/rpl/t/rpl_variables.test:171
INSERT INTO tstmt(truth) VALUES (@@global.relay_log_purge);
--#
-- source: suite/rpl/t/rpl_variables.test:177
INSERT INTO tstmt(num) VALUES (@@global.sync_binlog);
--#
-- source: suite/rpl/t/rpl_variables.test:183
INSERT INTO tstmt(text) VALUES (@@global.init_replica);
--#
-- source: suite/rpl/t/rpl_variables.test:189
INSERT INTO tstmt(text) VALUES (@@global.replica_exec_mode);
--#
-- source: suite/rpl/t/rpl_variables.test:197
SET @@sql_big_selects = ON;
--#
-- source: suite/rpl/t/rpl_variables.test:198
INSERT INTO tstmt(truth) VALUES (@@sql_big_selects);
--#
-- source: suite/rpl/t/rpl_variables.test:203
SET @@last_insert_id = 20;
--#
-- source: suite/rpl/t/rpl_variables.test:204
INSERT INTO tstmt(num) VALUES (@@last_insert_id);
--#
-- source: suite/rpl/t/rpl_variables.test:205
SET @@last_insert_id = 30;
--#
-- source: suite/rpl/t/rpl_variables.test:213
INSERT INTO tstmt(truth) VALUES (@@global.low_priority_updates);
--#
-- source: suite/rpl/t/rpl_variables.test:214
INSERT INTO tstmt(truth) VALUES (@@local.low_priority_updates);
--#
-- source: suite/rpl/t/rpl_variables.test:216
SET @@local.low_priority_updates = ON;
--#
-- source: suite/rpl/t/rpl_variables.test:222
SET @@local.default_week_format = 4;
--#
-- source: suite/rpl/t/rpl_variables.test:223
INSERT INTO tstmt(num) VALUES (@@global.default_week_format);
--#
-- source: suite/rpl/t/rpl_variables.test:224
INSERT INTO tstmt(num) VALUES (@@local.default_week_format);
--#
-- source: suite/rpl/t/rpl_variables.test:226
SET @@local.default_week_format = 6;
--#
-- source: suite/rpl/t/rpl_variables.test:232
SET @@local.lc_time_names = 'sv_FI';
--#
-- source: suite/rpl/t/rpl_variables.test:233
INSERT INTO tstmt(text) VALUES (@@global.lc_time_names);
--#
-- source: suite/rpl/t/rpl_variables.test:234
INSERT INTO tstmt(text) VALUES (@@local.lc_time_names);
--#
-- source: suite/rpl/t/rpl_variables.test:236
SET @@local.lc_time_names = 'ar_IQ';
--#
-- source: suite/rpl/t/rpl_variables.test:242
SET @@local.sql_mode = 'IGNORE_SPACE';
--#
-- source: suite/rpl/t/rpl_variables.test:243
INSERT INTO tstmt(text) VALUES (@@global.sql_mode);
--#
-- source: suite/rpl/t/rpl_variables.test:244
INSERT INTO tstmt(text) VALUES (@@local.sql_mode);
--#
-- source: suite/rpl/t/rpl_variables.test:246
SET @@local.sql_mode = '';
--#
-- source: suite/rpl/t/rpl_variables.test:253
SET @user_num = 20;
--#
-- source: suite/rpl/t/rpl_variables.test:254
INSERT INTO tstmt(num) VALUES (@user_num);
--#
-- source: suite/rpl/t/rpl_variables.test:255
SET @user_num = 30;
--#
-- source: suite/rpl/t/rpl_variables.test:259
SET @user_text = 'Bergsbrunna';
--#
-- source: suite/rpl/t/rpl_variables.test:260
INSERT INTO tstmt(text) VALUES (@user_text);
--#
-- source: suite/rpl/t/rpl_variables.test:261
SET @user_text = 'Centrum';
--#
-- source: suite/rpl/t/rpl_variables.test:268
CREATE PROCEDURE proc()
BEGIN

  

  
  SET @@global.relay_log_purge = ON;
  INSERT INTO tproc(truth) VALUES (@@global.relay_log_purge);
  SET @@global.relay_log_purge = OFF;
  INSERT INTO tproc(truth) VALUES (@@global.relay_log_purge);

  
  SET @@global.sync_binlog = 2000000;
  INSERT INTO tproc(num) VALUES (@@global.sync_binlog);
  SET @@global.sync_binlog = 3000000;
  INSERT INTO tproc(num) VALUES (@@global.sync_binlog);

  
  SET @@global.init_replica = 'SELECT 2';
  INSERT INTO tproc(text) VALUES (@@global.init_replica);
  SET @@global.init_replica = 'SELECT 3';
  INSERT INTO tproc(text) VALUES (@@global.init_replica);

  
  SET @@global.replica_exec_mode = 'IDEMPOTENT';
  INSERT INTO tproc(text) VALUES (@@global.replica_exec_mode);
  SET @@global.replica_exec_mode = 'STRICT';
  INSERT INTO tproc(text) VALUES (@@global.replica_exec_mode);

  

  
  SET @@sql_big_selects = ON;
  INSERT INTO tproc(truth) VALUES (@@sql_big_selects);
  SET @@sql_big_selects = OFF;
  INSERT INTO tproc(truth) VALUES (@@sql_big_selects);

  
  SET @@last_insert_id = 20;
  INSERT INTO tproc(num) VALUES (@@last_insert_id);
  SET @@last_insert_id = 30;
  INSERT INTO tproc(num) VALUES (@@last_insert_id);

  

  
  SET @@global.low_priority_updates = ON;
  SET @@local.low_priority_updates = OFF;
  INSERT INTO tproc(truth) VALUES (@@global.low_priority_updates);
  INSERT INTO tproc(truth) VALUES (@@local.low_priority_updates);
  SET @@global.low_priority_updates = OFF;
  SET @@local.low_priority_updates = ON;
  INSERT INTO tproc(truth) VALUES (@@global.low_priority_updates);
  INSERT INTO tproc(truth) VALUES (@@local.low_priority_updates);

  
  SET @@global.default_week_format = 3;
  SET @@local.default_week_format = 4;
  INSERT INTO tproc(num) VALUES (@@global.default_week_format);
  INSERT INTO tproc(num) VALUES (@@local.default_week_format);
  SET @@global.default_week_format = 5;
  SET @@local.default_week_format = 6;
  INSERT INTO tproc(num) VALUES (@@global.default_week_format);
  INSERT INTO tproc(num) VALUES (@@local.default_week_format);

  
  SET @@global.lc_time_names = 'sv_SE';
  SET @@local.lc_time_names = 'sv_FI';
  INSERT INTO tproc(text) VALUES (@@global.lc_time_names);
  INSERT INTO tproc(text) VALUES (@@local.lc_time_names);
  SET @@global.lc_time_names = 'ar_TN';
  SET @@local.lc_time_names = 'ar_IQ';
  INSERT INTO tproc(text) VALUES (@@global.lc_time_names);
  INSERT INTO tproc(text) VALUES (@@local.lc_time_names);

  
  SET @@global.sql_mode = '';
  SET @@local.sql_mode = 'IGNORE_SPACE';
  INSERT INTO tproc(text) VALUES (@@global.sql_mode);
  INSERT INTO tproc(text) VALUES (@@local.sql_mode);
  SET @@global.sql_mode = 'NO_AUTO_VALUE_ON_ZERO,NO_BACKSLASH_ESCAPES,NO_DIR_IN_CREATE,NO_ENGINE_SUBSTITUTION';
  SET @@local.sql_mode = '';
  INSERT INTO tproc(text) VALUES (@@global.sql_mode);
  INSERT INTO tproc(text) VALUES (@@local.sql_mode);

  

  
  SET @user_num = 20;
  INSERT INTO tproc(num) VALUES (@user_num);
  SET @user_num = 30;
  INSERT INTO tproc(num) VALUES (@user_num);

  
  SET @user_text = 'Bergsbrunna';
  INSERT INTO tproc(text) VALUES (@user_text);
  SET @user_text = 'Centrum';
  INSERT INTO tproc(text) VALUES (@user_text);

END|
DELIMITER ;|

CALL proc();


--echo ==== Insert variables from a stored function ====

DELIMITER;
--#
-- source: suite/rpl/t/rpl_variables.test:376
CREATE FUNCTION func()
RETURNS INT
BEGIN

  

  
  SET @@global.relay_log_purge = ON;
  INSERT INTO tfunc(truth) VALUES (@@global.relay_log_purge);
  SET @@global.relay_log_purge = OFF;
  INSERT INTO tfunc(truth) VALUES (@@global.relay_log_purge);

  
  SET @@global.sync_binlog = 2000000;
  INSERT INTO tfunc(num) VALUES (@@global.sync_binlog);
  SET @@global.sync_binlog = 3000000;
  INSERT INTO tfunc(num) VALUES (@@global.sync_binlog);

  
  SET @@global.init_replica = 'SELECT 2';
  INSERT INTO tfunc(text) VALUES (@@global.init_replica);
  SET @@global.init_replica = 'SELECT 3';
  INSERT INTO tfunc(text) VALUES (@@global.init_replica);

  
  SET @@global.replica_exec_mode = 'IDEMPOTENT';
  INSERT INTO tfunc(text) VALUES (@@global.replica_exec_mode);
  SET @@global.replica_exec_mode = 'STRICT';
  INSERT INTO tfunc(text) VALUES (@@global.replica_exec_mode);

  

  
  SET @@sql_big_selects = ON;
  INSERT INTO tfunc(truth) VALUES (@@sql_big_selects);
  SET @@sql_big_selects = OFF;
  INSERT INTO tfunc(truth) VALUES (@@sql_big_selects);

  
  SET @@last_insert_id = 20;
  INSERT INTO tfunc(num) VALUES (@@last_insert_id);
  SET @@last_insert_id = 30;
  INSERT INTO tfunc(num) VALUES (@@last_insert_id);

  

  
  SET @@global.low_priority_updates = ON;
  SET @@local.low_priority_updates = OFF;
  INSERT INTO tfunc(truth) VALUES (@@global.low_priority_updates);
  INSERT INTO tfunc(truth) VALUES (@@local.low_priority_updates);
  SET @@global.low_priority_updates = OFF;
  SET @@local.low_priority_updates = ON;
  INSERT INTO tfunc(truth) VALUES (@@global.low_priority_updates);
  INSERT INTO tfunc(truth) VALUES (@@local.low_priority_updates);

  
  SET @@global.default_week_format = 3;
  SET @@local.default_week_format = 4;
  INSERT INTO tfunc(num) VALUES (@@global.default_week_format);
  INSERT INTO tfunc(num) VALUES (@@local.default_week_format);
  SET @@global.default_week_format = 5;
  SET @@local.default_week_format = 6;
  INSERT INTO tfunc(num) VALUES (@@global.default_week_format);
  INSERT INTO tfunc(num) VALUES (@@local.default_week_format);

  
  SET @@global.lc_time_names = 'sv_SE';
  SET @@local.lc_time_names = 'sv_FI';
  INSERT INTO tfunc(text) VALUES (@@global.lc_time_names);
  INSERT INTO tfunc(text) VALUES (@@local.lc_time_names);
  SET @@global.lc_time_names = 'ar_TN';
  SET @@local.lc_time_names = 'ar_IQ';
  INSERT INTO tfunc(text) VALUES (@@global.lc_time_names);
  INSERT INTO tfunc(text) VALUES (@@local.lc_time_names);

  
  SET @@global.sql_mode = '';
  SET @@local.sql_mode = 'IGNORE_SPACE';
  INSERT INTO tfunc(text) VALUES (@@global.sql_mode);
  INSERT INTO tfunc(text) VALUES (@@local.sql_mode);
  SET @@global.sql_mode = 'NO_AUTO_VALUE_ON_ZERO,NO_BACKSLASH_ESCAPES,NO_DIR_IN_CREATE,NO_ENGINE_SUBSTITUTION';
  SET @@local.sql_mode = '';
  INSERT INTO tfunc(text) VALUES (@@global.sql_mode);
  INSERT INTO tfunc(text) VALUES (@@local.sql_mode);

  

  
  SET @user_num = 20;
  INSERT INTO tfunc(num) VALUES (@user_num);
  SET @user_num = 30;
  INSERT INTO tfunc(num) VALUES (@user_num);

  
  SET @user_text = 'Bergsbrunna';
  INSERT INTO tfunc(text) VALUES (@user_text);
  SET @user_text = 'Centrum';
  INSERT INTO tfunc(text) VALUES (@user_text);

  RETURN 0;
END|
DELIMITER ;|

SELECT func();


--echo ==== Insert variables from a trigger ====

DELIMITER;
--#
-- source: suite/rpl/t/rpl_view.test:7
drop table if exists t1,v1;
--#
-- source: suite/rpl/t/rpl_view.test:8
drop view if exists t1,v1;
--#
-- source: suite/rpl/t/rpl_view.test:20
insert into v1 values (2);
--#
-- source: suite/rpl/t/rpl_view.test:21
select * from v1 order by a;
--#
-- source: suite/rpl/t/rpl_view.test:26
update v1 set a=3 where a=1;
--#
-- source: suite/rpl/t/rpl_view.test:31
delete from v1 where a=2;
--#
-- source: suite/rpl/t/rpl_view.test:37
alter view v1 as select a as b from t1;
--#
-- source: suite/rpl/t/rpl_view.test:39
select * from v1 order by 1;
--#
-- source: suite/rpl/t/rpl_view.test:91
/*!50003 CREATE VIEW v1 AS SELECT * FROM t1 */;
--#
-- source: suite/rpl/t/rpl_view.test:136
insert into t1 values (1, 1), (1, 2), (1, 3);
--#
-- source: suite/rpl/t/rpl_view.test:137
create view  v1(a, b) as select a, sum(b) from t1 group by a;
--#
-- source: suite/rpl/t/rpl_view.test:140
explain v1;
--#
-- source: suite/rpl/t/rpl_view.test:168
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v1` AS select `t1`.`a` AS `a` from `t1` where (`t1`.`a` < 3) */
/*!50002 WITH CASCADED CHECK OPTION */;
--#
-- source: suite/rpl/t/rpl_view.test:186
CREATE VIEW v1 AS SELECT a FROM t1;
--#
-- source: suite/rpl/t/rpl_view_multi.test:52
select count(*) = 1 from information_schema.processlist
  where state = "User lock" and info like "insert into v1 %lock_bg25144%";
--#
-- source: suite/rpl/t/rpl_view_multi.test:60
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and info = "drop view v1";
--#
-- source: suite/rpl/t/rpl_view_multi.test:64
select release_lock("lock_bg25144");
--#
-- source: suite/rpl/t/rpl_view_multi.test:110
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
  info = "alter view v1 as select * from t2";
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:22
INSERT INTO gtable (doc) VALUES
  ('{"id": 1, "name": "abcd efgh"}'),
  ('{"id": 2, "name": "abcd ijk"}');
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:25
ALTER TABLE gtable ADD COLUMN gtext JSON
  GENERATED ALWAYS AS (JSON_EXTRACT(doc, '$.name')) VIRTUAL;
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:32
UPDATE gtable SET doc = JSON_SET(doc, '$.name', 'abcd lmnopqrstuvxz')
                          WHERE JSON_EXTRACT(doc, '$.id') = 2;
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:43
UPDATE gtable SET doc = '{ "id": 4, "name": "abc aba" }' where doc IS NULL;
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:47
UPDATE gtable SET doc = NULL WHERE JSON_EXTRACT(doc, '$.id') = 4;
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:59
CREATE TABLE gtable(id INT, doc JSON, gcol JSON AS (JSON_ARRAY(id, doc)));
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:60
INSERT INTO gtable(id, doc) VALUES(10, '{"a": 1}');
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:64
UPDATE gtable SET doc = JSON_REPLACE(gcol, '$[0].a',"a");
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:76
CREATE TABLE gtable (doc TEXT);
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:77
INSERT INTO gtable (doc) VALUES ('point(1 1)'), ('point(2 2)');
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:78
ALTER TABLE gtable ADD COLUMN gtext GEOMETRY
  GENERATED ALWAYS AS (ST_GEOMFROMTEXT(doc)) VIRTUAL;
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:81
UPDATE gtable SET doc = 'POINT(3 3)' WHERE ST_X(ST_GEOMFROMTEXT(doc)) = 2;
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:83
UPDATE gtable SET doc = 'POINT(4 4)' where doc IS NULL;
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:84
UPDATE gtable SET doc = NULL WHERE ST_X(ST_GEOMFROMTEXT(doc)) = 4;
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:96
CREATE TABLE gtable(a DOUBLE,
                    b DOUBLE AS (a * a));
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:98
INSERT INTO gtable (a) VALUES (1);
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:102
UPDATE gtable SET a= 2;
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:115
CREATE TABLE gtable(geo GEOMETRY, gcol GEOMETRY AS (GEOMETRYCOLLECTION(geo, geo)));
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:116
INSERT INTO gtable (geo) VALUES (POINT(1, 1));
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:120
UPDATE gtable SET geo = LINESTRING(POINT(1, 1), POINT(2, 2));
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:140
CALL mtr.add_suppression("This version of MySQL doesn't yet support 'sorting of non-scalar JSON values'");
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:143
CREATE TABLE gtable(id INT, jd JSON, td TEXT,
                    gcol JSON AS (JSON_OBJECT(id,jd,JSON_KEYS(jd),td)));
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:145
INSERT INTO gtable(id,jd,td) VALUES(100, '{"a":1}', 'characters');
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:156
UPDATE gtable SET jd = JSON_REPLACE(jd, '$[0].a',"a");
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:165
UPDATE gtable SET jd= JSON_SET(jd, '$.key', '["h","e","l","l","o"]');
--#
-- source: suite/rpl/t/rpl_wild_do_table_per_channel_filter.test:69
CREATE TABLE db1.t21(a int primary key);
--#
-- source: suite/rpl/t/rpl_wild_do_table_per_channel_filter.test:70
INSERT INTO t21 values(23);
--#
-- source: suite/rpl/t/rpl_wild_do_table_per_channel_filter.test:72
CREATE TABLE db1.m1(a int primary key);
--#
-- source: suite/rpl/t/rpl_wild_do_table_per_channel_filter.test:73
INSERT INTO m1 values(23);
--#
-- source: suite/rpl/t/rpl_wild_do_table_per_channel_filter.test:121
CREATE TABLE t21(a int primary key);
--#
-- source: suite/rpl/t/rpl_wild_do_table_per_channel_filter.test:124
CREATE TABLE m2(a int primary key);
--#
-- source: suite/rpl/t/rpl_wild_do_table_per_channel_filter.test:125
INSERT INTO m2 values(23);
--#
-- source: suite/rpl/t/rpl_wild_ignore_table_per_channel_filter.test:126
CREATE TABLE m1(a int primary key);
--#
-- source: suite/rpl/t/rpl_window_functions.test:10
CREATE TABLE t1 (pk INT PRIMARY KEY,a DECIMAL(5,2),
                 b DOUBLE, c CHAR(10), d VARCHAR(20),
                 e DATE, f DATETIME, g TEXT, h BLOB, i VARBINARY(32));
--#
-- source: suite/rpl/t/rpl_window_functions.test:14
INSERT INTO t1 VALUES
(1, 258, 6.8, 'Orange', 'Australia', '2002-02-20', '2011-07-29 02:43:24', 'Cookley', 'FgaBAi419MbgSXyFgaBAi4QYYtKp4EotEr6nHrFyw', x'24c38d4ac1e8def7c9beff99d2ef7bd0'),
(2, null, 2, 'Blue', 'Australia', '2004-07-17', '2010-06-04 21:51:57', 'Temp', '1cNnegQruhm9r6M7s96Lt8t2vDP5LLoz5', x'5fb4efd5f7e90783a792c6134ceb539f'),
(3, 72, 44.44, 'Blue', 'Madagascar', '1999-09-09', '2006-08-11 06:55:50', 'Bigtax', '199utjJtezqMHCewY', x'f9e4f8c6d7b5657b0854ceb1d628c9e7'),
(4, 9.2, 253, 'Green', 'Russia', '2004-09-16', '1996-10-22 11:59:17', 'Stim', '1JmpHmWbpyBNBJavMBt7NS48UEoWcJ7GSvJavMas', x'018f672ec2ab8c9bdf8160f79b7bf283'),
(5, 6, 44.44, 'Crimson', 'Netherlands', '2003-01-27', '2017-01-02 01:43:16', 'Bytecard', '1FZaNCRe6fzyFiBVyqwfg72eHvo3hZXQXFasasf', x'64ed41f90735e3ab48513ab920d1c6d7'),
(6, 70, 83932, 'Indigo', 'India', '2011-08-09', '2008-08-12 13:18:47', 'Alpha', '1Phng2CeXWwmbmdY9qwdqwdnTqBv6ecWgZBj3BKs', x'71048e95216358a9d95e1ed946a457ad'),
(7, 96, 6, 'Khaki', 'Luxembourg', '2009-10-22', '1997-11-30 15:00:16', 'Zontrax', '1Ph2ZUtAVskwebMnyKLRG5GasfasfG4RkdTQujTc', x'88b67753fb0c181d1f7f21e31c3c92c9'),
(8, 8.43, 2, 'Pink', 'China', '2005-06-15', '1998-11-02 17:47:53', 'Gembucket', '14BbxEvaUK7nyCzXc9YvkxQasfdewefwefTiZrnVHVFj1', x'e7f08241ac2573e39be9bdc4c8f42a44'),
(9, 221, -8.67, 'Magenta', 'Australia', '2010-09-20', '2007-08-27 14:06:53', 'Y-find', '138GWMWSZTqkkm8eQk3sdfsdfsdJDpv72i6cFuyemc', x'583b4cb865f1f2644bf1420595a08c53'),
(10, 430, 1.23456, 'Turquoise', 'Philippines', '2002-08-02', '2000-02-19 02:49:17', 'Tin', '1CPkZjahzzRgoqz4W1NfmHsdfsdfsdf5vueJ3irb7Ae', x'7273d3dc246ecfe4bdc7c8155d1ee6b7'),
(11, 80, 6.8, 'Orange', 'Australia', '2002-02-20', '2011-07-29 02:43:24', 'Cookley', '19MbgSXyFgaBAi4sdfsdfQYYtKp4EotEr6nHrFyw', x'a17d1e699322177dfa7c415bb35f22a2'),
(12, 95 , 2, 'Blue', 'Australia', '2004-07-17', '2010-06-04 21:51:57', 'Temp', '1cNnegQr1234234uhm9r6M7s96Lt8t2vDP5LLoz5', x'435f41a9060f01f0669942eeb4ed2e80'),
(13, 72, 69179, 'Blue', 'Madagascar', '1999-09-09', '2006-08-11 06:55:50', 'Bigtax', 'nmklaw9utjJtezqMHCewR9YpKtm3LaXmt5h4PY', x'92d3b9ee039b388673e575c7f269ce60'),
(14, 6, 2531, 'Turquoise', 'Russia', '2004-09-16', '1996-10-22 11:59:17', 'Stim', 'avMBt7NasdasdsadS48UEoWcJ7GSv', x'f0688d9f99b6c80ec459bf9e4a79f411'),
(15, 9.2, 44, 'Indigo', 'Netherlands', '2003-01-27', '2017-01-02 01:43:16', 'Bytecard', '1asdfRe6fzyFiBVyqwfg72eHvo3hZXQXF', x'3d643793f96df74f4f680557eebf5326'),
(16, 72, 832, 'Green', 'India', '2011-08-09', '2008-08-12 13:18:47', 'Alpha', 'XWwmbmdY9nTqBv6ecWgZBj3BKs', x'fd7d92a8fe576067319ddd0fe44ddb44'),
(17, 70, 1.23456, 'Khaki', 'Luxembourg', '2009-10-22', '1997-11-30 15:00:16', 'Zontrax', '1Ph2ZUtAVskwebMnyKwEFWEFLRG5GG4RkdTQujTc', x'4063e204f4ac3578c71c1f33a7968a53'),
(18, 96, 2, 'Pink', 'China', '2005-06-15', '1998-11-02 17:47:53', 'Gembucket', '14BbxEvaUK7nyCzXcewaf9YvkxQTiZrnVHVFj1', x'7c146d3cc41ad9a48be5864d3d05e6d0'),
(19, 21, -8.67, 'Magenta', 'Australia', '2010-09-20', '2007-08-27 14:06:53', 'Y-find', '138GWMWSZTqkkm8eQk3JaweffwDpv72i6cFuyemc', x'05534c032b05ad0527a6768d45d36568'),
(20, 8.43, 253, 'Crimson', 'Philippines', '2002-08-02', '2000-02-19 02:49:17', 'Tin', '1CPkZjahzzRgoqz4W1NfmH5vueJ3irb7Ae', x'e7f7807e521c9f9a2276b438cc0ca203');
--#
-- source: suite/rpl/t/rpl_window_functions.test:38
CREATE TABLE  t2  (
   c1 int unsigned NOT NULL DEFAULT '0',
   c2 int unsigned NOT NULL DEFAULT '0',
   c3 int unsigned NOT NULL DEFAULT '0',
   c4 int unsigned DEFAULT NULL,
   c5 double NOT NULL DEFAULT '0',
   c6 double NOT NULL DEFAULT '0'
);
--#
-- source: suite/rpl/t/rpl_window_functions.test:47
INSERT INTO t2 SELECT
   ROW_NUMBER() OVER w1 c1,
   RANK() OVER w1 c2,
   DENSE_RANK() OVER w1 c3,
   NTILE(3) OVER w1 c4,
   PERCENT_RANK() OVER w1 c5,
   CUME_DIST() OVER w1 c6
   FROM t1 WINDOW w1 AS (PARTITION BY c ORDER BY f);
--#
-- source: suite/rpl/t/rpl_window_functions.test:56
INSERT INTO t2 SELECT
   ROW_NUMBER() OVER (PARTITION BY b) c1,
   RANK() OVER (PARTITION BY a ORDER BY e) c2,
   DENSE_RANK() OVER (PARTITION BY a ORDER BY i) c3,
   NTILE(3) OVER (ORDER BY b) c4,
   PERCENT_RANK() OVER (ORDER BY a,b,c,d) c5,
   CUME_DIST() OVER (ORDER BY e,f,g,h,i) c6
   FROM t1;
--#
-- source: suite/rpl/t/rpl_window_functions.test:67
CREATE TABLE  t3a  (
   c1 decimal(27,2) DEFAULT NULL,
   c2 double DEFAULT NULL,
   c3 bigint(21) NOT NULL DEFAULT '0',
   c4 int DEFAULT NULL,
   c5 int DEFAULT NULL,
   c6 varbinary(32),
   c7 date DEFAULT NULL,
   c8 datetime DEFAULT NULL,
   c9 double DEFAULT NULL,
   c10 double DEFAULT NULL,
   c11 double DEFAULT NULL,
   c12 double DEFAULT NULL,
   c13 json,
   c14 json
);
--#
-- source: suite/rpl/t/rpl_window_functions.test:84
INSERT INTO t3a SELECT
   SUM(a) OVER (ROWS UNBOUNDED PRECEDING) c1,
   AVG(b) OVER (ORDER BY pk ROWS BETWEEN 2 PRECEDING AND 2 FOLLOWING) c2a,
   COUNT(*) OVER (PARTITION BY d ORDER BY pk ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) c3,
   BIT_AND(pk) OVER (PARTITION BY d ORDER BY pk ROWS BETWEEN 2 PRECEDING AND UNBOUNDED FOLLOWING) c4,
   BIT_OR(a) OVER (PARTITION BY d ORDER BY e ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) c5,
   BIT_XOR(i) OVER (PARTITION BY c) c6,
   MIN(e) OVER (ORDER BY e ROWS BETWEEN 2 PRECEDING AND UNBOUNDED FOLLOWING) c7,
   MAX(f) OVER (ORDER BY f ROWS BETWEEN CURRENT ROW AND 3 FOLLOWING) c8,
   STDDEV_SAMP(a) OVER (ORDER BY pk ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) c9,
   VAR_SAMP(a) OVER (ORDER BY pk ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) c10,
   STDDEV_POP(b) OVER () c11,
   VAR_POP(a) OVER () c12,
   JSON_ARRAYAGG(e) OVER (PARTITION BY d ORDER BY pk ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) c13,
   JSON_OBJECTAGG(pk, a) OVER (ORDER BY a ROWS BETWEEN CURRENT ROW AND 4 FOLLOWING) c14
   FROM t1;
--#
-- source: suite/rpl/t/rpl_window_functions.test:119
SET @master_save_windowing_use_high_precision= (SELECT @@windowing_use_high_precision);
--#
-- source: suite/rpl/t/rpl_window_functions.test:125
SET @slave_save_windowing_use_high_precision= (SELECT @@windowing_use_high_precision);
--#
-- source: suite/rpl/t/rpl_window_functions.test:131
CREATE TABLE  t3b  (
   c1  decimal(27,2) DEFAULT NULL,
   c2  double DEFAULT NULL,
   c3  bigint(21) NOT NULL DEFAULT '0',
   c4  int DEFAULT NULL,
   c5  int DEFAULT NULL,
   c6  varbinary(32),
   c7  date DEFAULT NULL,
   c8  datetime DEFAULT NULL,
   c9  double DEFAULT NULL,
   c10  double DEFAULT NULL,
   c11  double DEFAULT NULL,
   c12  double DEFAULT NULL,
   c13 json,
   c14 json
);
--#
-- source: suite/rpl/t/rpl_window_functions.test:148
INSERT INTO t3b SELECT
   SUM(a) OVER (ROWS UNBOUNDED PRECEDING) c1,
   AVG(b) OVER (ORDER BY pk ROWS BETWEEN 2 PRECEDING AND 2 FOLLOWING) c2a,
   COUNT(*) OVER (PARTITION BY d ORDER BY pk ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) c3,
   BIT_AND(pk) OVER (PARTITION BY d ORDER BY pk ROWS BETWEEN 2 PRECEDING AND UNBOUNDED FOLLOWING) c4,
   BIT_OR(a) OVER (PARTITION BY d ORDER BY e ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) c5,
   BIT_XOR(i) OVER (PARTITION BY c) c6,
   MIN(e) OVER (ORDER BY e ROWS BETWEEN 2 PRECEDING AND UNBOUNDED FOLLOWING) c7,
   MAX(f) OVER (ORDER BY f ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) c8,
   STDDEV_SAMP(a) OVER (ORDER BY pk ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) c9,
   VAR_SAMP(a) OVER (ORDER BY pk ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) c10,
   STDDEV_POP(b) OVER () c11,
   VAR_POP(a) OVER () c12,
   JSON_ARRAYAGG(b) OVER (ROWS UNBOUNDED PRECEDING) c13,
   JSON_OBJECTAGG(pk, f) OVER (PARTITION BY e ORDER BY pk RANGE BETWEEN CURRENT ROW AND 3 FOLLOWING) c14
   FROM t1;
--#
-- source: suite/rpl/t/rpl_window_functions.test:196
CREATE TABLE t4 (c1 decimal(5,2), c2 double, c3 char(10), c4 varchar(20), c5 date, c6 datetime, c7 text, c8 blob);
--#
-- source: suite/rpl/t/rpl_window_functions.test:198
INSERT INTO t4 SELECT
   FIRST_VALUE(a) OVER w1,
   FIRST_VALUE(b) OVER w1,
   FIRST_VALUE(c) OVER w1,
   FIRST_VALUE(d) OVER w1,
   FIRST_VALUE(e) OVER w1,
   FIRST_VALUE(f) OVER w1,
   FIRST_VALUE(g) OVER (PARTITION BY b ORDER BY pk ROWS 2 PRECEDING),
   FIRST_VALUE(h) OVER (PARTITION BY b ORDER BY pk RANGE UNBOUNDED PRECEDING)
   FROM t1
   WINDOW w1 AS (PARTITION BY b ORDER BY pk);
--#
-- source: suite/rpl/t/rpl_window_functions.test:210
INSERT INTO t4 SELECT
   LAST_VALUE(a) OVER w1,
   LAST_VALUE(b) OVER w1,
   LAST_VALUE(c) OVER w1,
   LAST_VALUE(d) OVER w2,
   LAST_VALUE(e) OVER w2,
   LAST_VALUE(f) OVER w1,
   LAST_VALUE(g) OVER w2,
   LAST_VALUE(h) OVER w1
   FROM t1
   WINDOW w1 AS (PARTITION BY c ORDER BY d ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING),
          w2 AS (ORDER BY c,d);
--#
-- source: suite/rpl/t/rpl_window_functions.test:223
INSERT INTO t4 SELECT
   NTH_VALUE(a,1) OVER w1,
   NTH_VALUE(b,2) OVER w1,
   NTH_VALUE(c,3) OVER w1,
   NTH_VALUE(d,1) OVER w1,
   NTH_VALUE(e,2) OVER w1,
   NTH_VALUE(f,3) OVER w1,
   NTH_VALUE(g,1) OVER (PARTITION BY b ORDER BY pk ROWS 2 PRECEDING),
   NTH_VALUE(h,2) OVER (PARTITION BY b ORDER BY pk RANGE BETWEEN UNBOUNDED PRECEDING AND 1 FOLLOWING)
   FROM t1
   WINDOW w1 AS (PARTITION BY b ORDER BY pk);
--#
-- source: suite/rpl/t/rpl_window_functions.test:235
INSERT INTO t4 SELECT
   LEAD(a,1,3) OVER w1,
   LEAD(b,2) OVER w1,
   LEAD(c) OVER w1,
   LEAD(d,1) OVER w1,
   LEAD(e,2) OVER w1,
   LEAD(f,1) OVER w1,
   LEAD(g,1) OVER w1,
   LEAD(h,2) OVER w1
   FROM t1
   WINDOW w1 AS (PARTITION BY b ORDER BY pk);
--#
-- source: suite/rpl/t/rpl_window_functions.test:247
INSERT INTO t4 SELECT
   LAG(a,1,2) OVER w2,
   LAG(b,2) OVER w1,
   LAG(c) OVER w1,
   LAG(d,1) OVER w2,
   LAG(e,2) OVER w1,
   LAG(f,1) OVER w2,
   LAG(g,1) OVER w1,
   LAG(h,2) OVER w3
   FROM t1
   WINDOW w1 AS (ORDER BY pk),
          w2 AS (PARTITION BY g ORDER BY h),
          w3 AS (PARTITION BY d ORDER BY NULL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:283
UPDATE t2 SET c1 = c1 + 1 WHERE c1 NOT IN (SELECT ROW_NUMBER() OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:284
UPDATE t2 SET c2 = c2 + 2 WHERE c2 IN (SELECT RANK() OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:285
UPDATE t2 SET c3 = c3 + 1 WHERE c3 IN (SELECT CUME_DIST() OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:286
UPDATE t4 SET c1=100 WHERE c1 IN (SELECT FIRST_VALUE(221) OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:290
UPDATE t4 SET c5='2017-01-01' WHERE c5 IN (SELECT LAG('2010-09-20',0) OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:291
UPDATE t4 SET c6='2017-01-01 12:30:45' WHERE c6 IN (SELECT CAST(FIRST_VALUE('2007-08-27 14:06:53') OVER () AS DATETIME) FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:292
UPDATE t4 SET c7='Updated' WHERE c7 IN (SELECT LAST_VALUE('Alpha') OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:293
UPDATE t4 SET c8='Updated' WHERE c8 IN (SELECT NTH_VALUE('199utjJtezqMHCewY',1) OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:307
DELETE FROM t2 WHERE c1 IN (SELECT 1 + DENSE_RANK() OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:313
DELETE FROM t4 WHERE c5 IN (SELECT LAG('2017-01-01',0) OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:314
DELETE FROM t4 WHERE c6 IN (SELECT CAST(FIRST_VALUE('2017-01-01 12:30:45') OVER () AS DATETIME) FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:315
DELETE FROM t4 WHERE c7 IN (SELECT LEAD('Updated') OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:316
DELETE FROM t4 WHERE c8 IN (SELECT NTH_VALUE('Updated',1) OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:323
SELECT * FROM t2 where c1 IN (SELECT ROW_NUMBER() OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:338
DROP TABLE t3a;
--#
-- source: suite/rpl/t/rpl_window_functions.test:339
DROP TABLE t3b;
--#
-- source: suite/rpl/t/rpl_worker_metrics.test:58
CREATE TABLE t2(c1 INT UNSIGNED PRIMARY KEY, c2 LONGTEXT);
--#
-- source: suite/rpl/t/rpl_worker_metrics.test:73
INSERT INTO t2 VALUES (1, REPEAT('a', 100));
--#
-- source: suite/rpl/t/rpl_worker_metrics.test:125
INSERT INTO t1 VALUES (2, REPEAT('a', 1));
--#
-- source: suite/rpl/t/rpl_worker_metrics.test:160
INSERT INTO t1 VALUES (4, REPEAT('a', 1000), 4);
--#
-- source: suite/rpl/t/rpl_worker_metrics.test:161
INSERT INTO t2 VALUES (4, REPEAT('a', 1000));
--#
-- source: suite/rpl/t/rpl_writeset_add_unique_key.test:39
SET @old_replica_transaction_retries = @@global.replica_transaction_retries;
--#
-- source: suite/rpl/t/rpl_writeset_add_unique_key.test:56
CREATE TABLE t( a tinyint unsigned primary key, b tinyint, c int, d bigint,
f char(10), g char(255), h text, i longtext, unique key(g,f),
unique key(f,c), key(c,d,b), key(i(10),f(10),b)) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_writeset_add_unique_key.test:62
create procedure p(p_i bigint)
begin
  declare v_i bigint default 0;
  repeat
    replace into t values(
    floor(rand()*5),floor(rand()*5),floor(rand()*5),floor(rand()*5),
    floor(rand()*5),floor(rand()*5),floor(rand()*5),floor(rand()*5)
    ),
    (
    floor(rand()*5),floor(rand()*5),floor(rand()*5),floor(rand()*5),
    floor(rand()*5),floor(rand()*5),floor(rand()*5),floor(rand()*5)
    );
    set v_i=v_i+1;
  until v_i > p_i end repeat;
end|
delimiter ;|

--echo 
--echo 
--echo 
--source include/rpl/connection_source.inc
call p(1000);

--source include/rpl/sync_to_replica.inc

--echo 
--echo 
--echo 
--source include/rpl/connection_source.inc
SET SESSION binlog_row_image= @old_binlog_row_image;


--source include/rpl/connection_replica.inc
CALL mtr.add_suppression("Worker .* failed executing transaction.*");


--source include/rpl/connection_source.inc
DROP TABLE t;
DROP PROCEDURE p;
--source include/rpl/sync_to_replica.inc
eval SET @@global.replica_transaction_retries = @old_replica_transaction_retries;

--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_xa_commit_failure_recovery.test:43
SET SESSION xa_detach_on_prepare = ON;
--#
-- source: suite/rpl/t/rpl_xa_commit_failure_recovery.test:149
DELETE FROM t1 WHERE col1 = 1;
--#
-- source: suite/rpl/t/rpl_xa_detach_on_prepare.test:48
SET @@session.xa_detach_on_prepare=1;
--#
-- source: suite/rpl/t/rpl_xa_detach_on_prepare.test:111
SET @@session.xa_detach_on_prepare=0;
--#
-- source: suite/rpl/t/rpl_xa_gap_lock.test:41
SET @saved_innodb_limit_optimistic_insert_debug = @@GLOBAL.innodb_limit_optimistic_insert_debug;
--#
-- source: suite/rpl/t/rpl_xa_gap_lock.test:51
CREATE TABLE t1 (
  c1 INT NOT NULL,
  KEY(c1)
) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_xa_gap_lock.test:56
CREATE TABLE t2 (
  c1 INT NOT NULL,
  FOREIGN KEY(c1) REFERENCES t1(c1)
) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_xa_gap_lock.test:62
INSERT INTO t1 VALUES (1), (3), (4);
--#
-- source: suite/rpl/t/rpl_xa_gap_lock.test:65
XA START 'XA1';
--#
-- source: suite/rpl/t/rpl_xa_gap_lock.test:67
XA END 'XA1';
--#
-- source: suite/rpl/t/rpl_xa_gap_lock.test:74
XA START 'XA2';
--#
-- source: suite/rpl/t/rpl_xa_gap_lock.test:75
INSERT INTO t2 values(3);
--#
-- source: suite/rpl/t/rpl_xa_gap_lock.test:76
XA END 'XA2';
--#
-- source: suite/rpl/t/rpl_xa_gap_lock.test:79
XA PREPARE 'XA2';
--#
-- source: suite/rpl/t/rpl_xa_gap_lock.test:84
XA PREPARE 'XA1';
--#
-- source: suite/rpl/t/rpl_xa_gap_lock.test:87
XA COMMIT 'XA1';
--#
-- source: suite/rpl/t/rpl_xa_gap_lock.test:89
XA COMMIT 'XA2';
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:54
XA START 'xstatement';
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:58
XA END 'xstatement';
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:59
XA PREPARE 'xstatement';
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:60
XA COMMIT 'xstatement';
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:73
CREATE TABLE st2 (
	c1 VARCHAR(10),
	c2 CHAR(2) GENERATED ALWAYS AS (SUBSTRING(c1,1,2)) STORED PRIMARY KEY
);
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:137
CREATE TABLE t1 (a INT, b INT GENERATED ALWAYS AS (a-10) STORED, PRIMARY KEY(b));
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:139
CREATE TABLE st4 (
	c1 INT PRIMARY KEY,
	c2 INT GENERATED ALWAYS AS (c1%10) STORED,
	FOREIGN KEY(c2) REFERENCES t1(b)
);
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:173
CREATE TABLE vt1 (c1 DATE PRIMARY KEY, c2 INT AS (year(c1)) VIRTUAL);
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:199
CREATE TABLE vt2 (
	c1 TEXT, PRIMARY KEY(c1(20)),
	c2 TEXT GENERATED ALWAYS AS (SUBSTRING(c1, 1, 2)) VIRTUAL,
	UNIQUE(c2(2))
);
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:230
CREATE TABLE t2(
	a INT PRIMARY KEY,
	b INT GENERATED ALWAYS AS (a+1) VIRTUAL,
	INDEX(b)
);
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:236
CREATE TABLE vt3(
	a INT PRIMARY KEY,
	b INT,
	FOREIGN KEY(b) REFERENCES t2(a) ON UPDATE SET NULL ON DELETE RESTRICT,
	c INT AS (a*b) VIRTUAL
);
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:276
CREATE TABLE gt1 (a INT, b INT AS (a+1) STORED PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:277
ALTER TABLE gt1 ADD COLUMN c INT GENERATED ALWAYS AS (b+1) VIRTUAL;
--#
-- source: suite/rpl/t/rpl_xa_one_phase_error.test:28
CREATE TABLE t1 ( id int(11) NOT NULL AUTO_INCREMENT, PRIMARY KEY (id)) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_xa_one_phase_error.test:29
XA START 'xatest';
--#
-- source: suite/rpl/t/rpl_xa_one_phase_error.test:32
XA END 'xatest';
--#
-- source: suite/rpl/t/rpl_xa_one_phase_error.test:33
XA COMMIT 'xatest' ONE PHASE;
--#
-- source: suite/rpl/t/rpl_xa_survive_crash_debug.test:31
XA START 'xid_partly_rolled_back';
--#
-- source: suite/rpl/t/rpl_xa_survive_crash_debug.test:33
XA END 'xid_partly_rolled_back';
--#
-- source: suite/rpl/t/rpl_xa_survive_crash_debug.test:34
XA PREPARE 'xid_partly_rolled_back';
--#
-- source: suite/rpl/t/rpl_xa_survive_crash_debug.test:43
SET @@session.debug="+d,crash_after_xa_rollback";
--#
-- source: suite/rpl/t/rpl_xa_survive_crash_debug.test:46
XA ROLLBACK 'xid_partly_rolled_back';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:23
call mtr.add_suppression("Found 2 prepared XA transactions");
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:25
CREATE VIEW v_processlist  as SELECT * FROM performance_schema.threads where type = 'FOREGROUND';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:28
CREATE DATABASE d2;
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:30
CREATE TABLE d1.t (a INT) ENGINE=innodb;
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:31
CREATE TABLE d2.t (a INT) ENGINE=innodb;
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:35
SET @@session.binlog_format= statement;
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:36
XA START '1-stmt';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:37
INSERT INTO d1.t VALUES (1);
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:38
XA END '1-stmt';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:39
XA PREPARE '1-stmt';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:49
SET @@session.binlog_format= 'row';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:50
XA START '1-row';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:51
INSERT INTO d2.t VALUES (1);
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:52
XA END '1-row';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:53
XA PREPARE '1-row';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:61
XA START '2';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:62
INSERT INTO d1.t VALUES (2);
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:63
XA END '2';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:64
XA PREPARE '2';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:65
XA COMMIT '2';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:67
XA COMMIT '1-row';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:68
XA COMMIT '1-stmt';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:83
XA START '3-stmt';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:84
INSERT INTO d1.t VALUES (3);
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:85
XA END '3-stmt';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:86
XA PREPARE '3-stmt';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:92
XA START '3-row';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:93
INSERT INTO d2.t VALUES (4);
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:94
XA END '3-row';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:95
XA PREPARE '3-row';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:105
XA START '4';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:106
SELECT * FROM d1.t;
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:107
XA END '4';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:108
XA PREPARE '4';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:170
XA COMMIT '3-stmt';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:171
XA ROLLBACK '3-row';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:184
XA START '';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:185
INSERT INTO d1.t VALUES (4);
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:186
XA END '';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:187
XA PREPARE '';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:202
INSERT INTO d1.t VALUES (64);
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:219
INSERT INTO d1.t VALUES (0);
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:255
XA COMMIT '';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:299
DELETE FROM d1.t;
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:300
DELETE FROM d2.t;
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:301
DROP TABLE d1.t, d2.t;
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:304
DROP VIEW v_processlist;
--#
-- source: suite/rpl/t/rpl_xa_unsafe_for_sbr.test:35
SET @one = (SELECT SUBSTRING('11', 1, 1));
--#
-- source: suite/rpl/t/rpl_xa_unsafe_for_sbr.test:40
INSERT INTO t1 VALUES (@one);
--#
-- source: suite/rpl/t/rpl_xa_unsafe_for_sbr.test:47
SET @two = (SELECT SUBSTRING('22', 1, 1));
--#
-- source: suite/rpl/t/rpl_xa_unsafe_for_sbr.test:52
INSERT INTO t1 VALUES (@two);
--#
-- source: suite/rpl/t/rpl_xa_unsafe_for_sbr.test:76
DELETE t1 FROM t1 FORCE INDEX (PRIMARY) WHERE c1 = 7;
--#
-- source: suite/rpl/t/rpl_xa_unsafe_for_sbr.test:86
XA COMMIT 'b';
--#
-- source: suite/rpl/t/rpl_xa_with_filters_binlogless_slave.test:38
CALL mtr.add_suppression(".*You need to use --log-bin to make --binlog-format work.*");
--#
-- source: suite/rpl/t/rpl_xa_with_filters_binlogless_slave.test:40
CALL mtr.add_suppression(".*The use of replication filters with XA transactions is not supported, and can lead to an undefined state in the replica.*");
--#
-- source: suite/rpl/t/telemetry_traces_server.test:14
CREATE TABLE mysqltest.t1 (n INT PRIMARY KEY);
--#
-- source: suite/rpl_gtid/t/gtid_next_tag_applier_privileges.test:52
CREATE USER custom_user;
--#
-- source: suite/rpl_gtid/t/gtid_next_tag_applier_privileges.test:53
GRANT CREATE USER on *.* to custom_user;
--#
-- source: suite/rpl_gtid/t/gtid_next_tag_applier_privileges.test:54
GRANT CREATE on *.* to custom_user;
--#
-- source: suite/rpl_gtid/t/gtid_next_tag_applier_privileges.test:55
GRANT DROP on *.* to custom_user;
--#
-- source: suite/rpl_gtid/t/gtid_next_tag_applier_privileges.test:56
GRANT REPLICATION_APPLIER on *.* to custom_user;
--#
-- source: suite/rpl_gtid/t/gtid_next_tag_applier_privileges.test:57
CHANGE REPLICATION SOURCE TO PRIVILEGE_CHECKS_USER='custom_user';
--#
-- source: suite/rpl_gtid/t/gtid_next_tag_applier_privileges.test:58
CALL mtr.add_suppression("Replica SQL for channel ''.*");
--#
-- source: suite/rpl_gtid/t/gtid_next_tag_applier_privileges.test:66
GRANT SYSTEM_VARIABLES_ADMIN on *.* to custom_user;
--#
-- source: suite/rpl_gtid/t/gtid_next_tag_applier_privileges.test:72
SET GTID_NEXT= "11111111-1111-1111-1111-111111111111:1";
--#
-- source: suite/rpl_gtid/t/gtid_next_tag_applier_privileges.test:80
SET GTID_NEXT= "AUTOMATIC:bb";
--#
-- source: suite/rpl_gtid/t/gtid_next_tag_applier_privileges.test:97
GRANT TRANSACTION_GTID_TAG on *.* to custom_user;
--#
-- source: suite/rpl_gtid/t/gtid_next_tag_applier_privileges.test:110
REVOKE SYSTEM_VARIABLES_ADMIN ON *.* FROM custom_user;
--#
-- source: suite/rpl_gtid/t/gtid_next_tag_applier_privileges.test:128
CHANGE REPLICATION SOURCE TO PRIVILEGE_CHECKS_USER=NULL;
--#
-- source: suite/rpl_gtid/t/gtid_next_tag_applier_privileges.test:133
DROP USER IF EXISTS custom_user;
--#
-- source: suite/rpl_gtid/t/mysqldump_bug33630199.test:62
CREATE TABLE t(num INT, num2 INT);
--#
-- source: suite/rpl_gtid/t/rpl_applier_metrics_with_restart_and_reset.test:103
INSERT INTO t2 (a) VALUES(22);
--#
-- source: suite/rpl_gtid/t/rpl_applier_metrics_with_restart_and_reset.test:104
INSERT INTO t1 (a) VALUES(11);
--#
-- source: suite/rpl_gtid/t/rpl_applier_metrics_with_restart_and_reset.test:105
INSERT INTO t2 (a) VALUES(222);
--#
-- source: suite/rpl_gtid/t/rpl_apply_binlog_with_anonymous_gtid_when_gtid_mode_on.test:57
call mtr.add_suppression("Replica.* @@SESSION.GTID_NEXT cannot be set to ANONYMOUS when @@GLOBAL.GTID_MODE = ON.");
--#
-- source: suite/rpl_gtid/t/rpl_apply_binlog_with_same_server_id.test:31
call mtr.add_suppression("using --replicate-same-server-id in conjunction with --log-replica-updates would lead to infinite loops in this server.");
--#
-- source: suite/rpl_gtid/t/rpl_apply_binlog_with_same_server_id.test:51
CHANGE REPLICATION SOURCE TO RELAY_LOG_FILE='replicate-relay-bin.000001', RELAY_LOG_POS=1, SOURCE_HOST='dummy';
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_auto_failover_highest_weight.test:42
call mtr.add_suppression(".*The Monitor IO thread encountered an error while executing the query to check connection to the source server. Error: Can't connect to MySQL server.*");
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_auto_failover_highest_weight.test:63
CHANGE REPLICATION SOURCE TO SOURCE_CONNECT_RETRY=1, SOURCE_RETRY_COUNT=1, SOURCE_CONNECTION_AUTO_FAILOVER=1;
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover.test:79
SET @old_debug= @@GLOBAL.DEBUG;
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover.test:106
CHANGE REPLICATION SOURCE TO SOURCE_CONNECT_RETRY=1, SOURCE_RETRY_COUNT=2, SOURCE_CONNECTION_AUTO_FAILOVER=1;
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover.test:280
SET DEBUG_SYNC= 'now WAIT_FOR wait_for_retry_count_exceed';
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover.test:283
SET DEBUG_SYNC= 'now SIGNAL continue_retry_count_exceed';
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover.test:323
CHANGE REPLICATION SOURCE TO SOURCE_CONNECTION_AUTO_FAILOVER=0;
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_checks.test:38
call mtr.add_suppression("Detected misconfiguration: replication channel '' was configured with SOURCE_CONNECTION_AUTO_FAILOVER = 1.*");
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_checks.test:44
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION=1;
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_checks.test:54
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION=0, SOURCE_CONNECTION_AUTO_FAILOVER=1;
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_checks.test:77
CHANGE REPLICATION SOURCE TO SOURCE_CONNECTION_AUTO_FAILOVER=1;
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_checks.test:111
CHANGE REPLICATION SOURCE TO SOURCE_CONNECTION_AUTO_FAILOVER = 0;
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_interim_add_sender.test:66
call mtr.add_suppression(".*The Monitor IO thread encountered an error while executing the query to check connection to the source server. Error: Unknown MySQL error.*");
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_interim_add_sender.test:140
SET DEBUG_SYNC= 'now WAIT_FOR wait_for_new_sender_selection';
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_interim_add_sender.test:161
SET DEBUG_SYNC= 'now SIGNAL continue_connect_new_sender';
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_interim_add_sender.test:209
SET DEBUG_SYNC= 'now WAIT_FOR wait_for_new_4sender_selection';
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_interim_add_sender.test:211
SET DEBUG_SYNC= 'now SIGNAL continue_connect_new_4sender';
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:52
SELECT asynchronous_connection_failover_add_managed('ch1', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:64
SELECT asynchronous_connection_failover_add_managed('ch1', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310, '', 80, 60, 11);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:80
SELECT asynchronous_connection_failover_add_managed(9, 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310, '', 80, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:96
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '', 3310, '', 80, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:112
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', '3310', '', 80, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:129
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310, '', 0, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:141
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310, '', 180, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:153
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310, '', '80', 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:170
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310, '', 80, 0);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:182
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310, '', 80, 160);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:194
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310, '', 80, '60');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:210
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310, '', 80, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:230
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaabb', '127.0.0.1', 3310, 100, 80, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:244
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaabb', '10.0.0.10', 1111, 'nets', 20, 10);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:258
SELECT asynchronous_connection_failover_add_managed('ch1', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaabb', '10.0.0.11', 2222, 'blue', 25, 15);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:271
SELECT asynchronous_connection_failover_delete_managed('', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaabb');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:272
SELECT asynchronous_connection_failover_delete_managed('ch1', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaabb');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:284
SELECT asynchronous_connection_failover_delete_managed('');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:296
SELECT asynchronous_connection_failover_delete_managed('', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 3);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:312
SELECT asynchronous_connection_failover_delete_managed(9, 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:328
SELECT asynchronous_connection_failover_delete_managed('', '');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:339
SELECT asynchronous_connection_failover_delete_managed('', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:357
CREATE USER 'async_user' IDENTIFIED BY 'pass';
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:363
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-bbbb-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3100, '', 80, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:366
SELECT asynchronous_connection_failover_delete_managed('', 'aaaaaaaa-bbbb-aaaa-aaaa-aaaaaaaaaaaa');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:369
SELECT * FROM mysql.replication_asynchronous_connection_failover;
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:372
SELECT * FROM mysql.replication_asynchronous_connection_failover_managed;
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:385
GRANT REPLICATION_SLAVE_ADMIN ON *.* TO 'async_user';
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:390
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-bbbb-bbbb-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3100, '', 80, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:396
SELECT asynchronous_connection_failover_add_managed('', 'AsyncReplication', 'aaaaaaaa-bbbb-bbbb-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3100, '', 80, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:399
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'UUID', '127.0.0.1', 3100, '', 80, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:401
SELECT asynchronous_connection_failover_delete_managed('', 'aaaaaaaa-bbbb-bbbb-aaaa-aaaaaaaaaaaa');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:407
SELECT asynchronous_connection_failover_delete_managed('', 'UUID');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:424
DROP USER 'async_user';
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:427
call mtr.add_suppression("The source .* for channel '.*' has joined the group .*, and so added its entry into replication_asynchronous_connection_failover table.");
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:26
SELECT asynchronous_connection_failover_add_source('ch1', '127.0.0.1', 3101, 'net1');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:27
SELECT asynchronous_connection_failover_add_source('ch1', '127.0.0.1', 3102, 'net2');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:28
SELECT asynchronous_connection_failover_add_source('ch1', '192.168.0.1', 3101, 'net2', 40);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:30
SELECT asynchronous_connection_failover_add_source('ch2', '127.0.0.1', 3102);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:31
SELECT asynchronous_connection_failover_add_source('ch2', '127.0.0.1', 3103);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:32
SELECT asynchronous_connection_failover_add_source('ch2', '192.168.0.1', 3101, 'net1', 40);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:140
SELECT asynchronous_connection_failover_delete_source('ch1', '127.0.0.1', 3101, 'net1');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:141
SELECT asynchronous_connection_failover_delete_source('ch1', '127.0.0.1', 3102, 'net2');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:142
SELECT asynchronous_connection_failover_delete_source('ch1', '192.168.0.1', 3101, 'net2');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:144
SELECT asynchronous_connection_failover_delete_source('ch2', '127.0.0.1', 3102);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:145
SELECT asynchronous_connection_failover_delete_source('ch2', '127.0.0.1', 3103);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:146
SELECT asynchronous_connection_failover_delete_source('ch2', '192.168.0.1', 3101, 'net1');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_replica_incompatible_version.test:64
call mtr.add_suppression("Replication from higher version source.*");
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_replica_incompatible_version.test:81
SET @saved_replica_allow_higher_version_source = @@GLOBAL.replica_allow_higher_version_source;
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_reset_udf.test:48
SELECT asynchronous_connection_failover_reset(1);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_reset_udf.test:52
SELECT asynchronous_connection_failover_reset("");
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_reset_udf.test:89
SELECT asynchronous_connection_failover_add_source('ch1', '127.0.0.1', 3100);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:53
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:61
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1', 3100, 'net', 30, 11);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:73
SELECT asynchronous_connection_failover_add_source(9, '127.0.0.1', 3100);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:85
SELECT asynchronous_connection_failover_add_source('', '', 3100);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:97
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1', '3100');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:109
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1', 3100, '', 0);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:117
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1', 3100, '', 200);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:125
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1', 3100, '', '100');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:136
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1', 3100);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:146
SELECT asynchronous_connection_failover_delete_source('', '127.0.0.1', 3100);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:159
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1', 3100, 100);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:172
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1', 3100, 'blue');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:205
SELECT asynchronous_connection_failover_delete_source('', '127.0.0.1');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:213
SELECT asynchronous_connection_failover_delete_source('', '127.0.0.1', 3100, 'net', 30);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:225
SELECT asynchronous_connection_failover_delete_source(9, '127.0.0.1', 3100);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:237
SELECT asynchronous_connection_failover_delete_source('', '', 3100);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:249
SELECT asynchronous_connection_failover_delete_source('', '127.0.0.1', '3100');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:261
SELECT asynchronous_connection_failover_delete_source('', '127.0.0.1', 3100, 100);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:273
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1', 3100, '');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:279
SELECT asynchronous_connection_failover_delete_source('', '127.0.0.1', 3100, '');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:286
SELECT asynchronous_connection_failover_delete_source('ch2', '127.0.0.1', 77100);
--#
-- source: suite/rpl_gtid/t/rpl_atomic_ddl_binlogless.test:30
CHANGE REPLICATION FILTER Replicate_Do_DB= (test1);
--#
-- source: suite/rpl_gtid/t/rpl_atomic_ddl_binlogless.test:51
DROP TRIGGER IF EXISTS test1.trig_t1;
--#
-- source: suite/rpl_gtid/t/rpl_atomic_ddl_rollback.test:23
CALL mtr.add_suppression("Unknown table");
--#
-- source: suite/rpl_gtid/t/rpl_atomic_ddl_rollback.test:24
CALL mtr.add_suppression("A commit for an atomic DDL statement was unsuccessful on the source and the replica");
--#
-- source: suite/rpl_gtid/t/rpl_atomic_ddl_rollback.test:25
CALL mtr.add_suppression("Query caused different errors on source and replica.");
--#
-- source: suite/rpl_gtid/t/rpl_atomic_ddl_rollback.test:27
CALL mtr.add_suppression("Replica worker thread has failed to apply an event. As a consequence, the coordinator thread is stopping execution.");
--#
-- source: suite/rpl_gtid/t/rpl_change_rep_source_to_gtid_only_syntax_pfs.test:55
CHANGE REPLICATION SOURCE TO REQUIRE_ROW_FORMAT=0, SOURCE_AUTO_POSITION=0, GTID_ONLY=0;
--#
-- source: suite/rpl_gtid/t/rpl_change_rep_source_to_gtid_only_syntax_pfs.test:67
CHANGE REPLICATION SOURCE TO GTID_ONLY = ON;
--#
-- source: suite/rpl_gtid/t/rpl_change_rep_source_to_gtid_only_syntax_pfs.test:78
CHANGE REPLICATION SOURCE TO GTID_ONLY = 1, REQUIRE_ROW_FORMAT=1;
--#
-- source: suite/rpl_gtid/t/rpl_change_rep_source_to_gtid_only_syntax_pfs.test:81
CHANGE REPLICATION SOURCE TO GTID_ONLY = 1, SOURCE_AUTO_POSITION=1;
--#
-- source: suite/rpl_gtid/t/rpl_change_rep_source_to_gtid_only_syntax_pfs.test:83
CHANGE REPLICATION SOURCE TO REQUIRE_ROW_FORMAT = 1, SOURCE_AUTO_POSITION=1;
--#
-- source: suite/rpl_gtid/t/rpl_change_rep_source_to_gtid_only_syntax_pfs.test:85
CHANGE REPLICATION SOURCE TO GTID_ONLY = 1;
--#
-- source: suite/rpl_gtid/t/rpl_change_rep_source_to_gtid_only_syntax_pfs.test:96
CHANGE REPLICATION SOURCE TO REQUIRE_ROW_FORMAT = 0;
--#
-- source: suite/rpl_gtid/t/rpl_change_rep_source_to_gtid_only_syntax_pfs.test:103
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION = 0;
--#
-- source: suite/rpl_gtid/t/rpl_change_rep_source_to_gtid_only_syntax_pfs.test:109
CHANGE REPLICATION SOURCE TO REQUIRE_ROW_FORMAT=0, GTID_ONLY=0;
--#
-- source: suite/rpl_gtid/t/rpl_change_rep_source_to_gtid_only_syntax_pfs.test:150
CHANGE REPLICATION SOURCE TO GTID_ONLY = 0;
--#
-- source: suite/rpl_gtid/t/rpl_change_rep_source_to_gtid_only_syntax_pfs.test:178
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION=0, GTID_ONLY=0;
--#
-- source: suite/rpl_gtid/t/rpl_change_rep_source_to_gtid_only_syntax_pfs.test:188
CHANGE REPLICATION SOURCE TO GTID_ONLY=1, SOURCE_AUTO_POSITION=1;
--#
-- source: suite/rpl_gtid/t/rpl_change_rep_source_to_gtid_only_syntax_pfs.test:198
CHANGE REPLICATION SOURCE TO GTID_ONLY=0, SOURCE_AUTO_POSITION=0;
--#
-- source: suite/rpl_gtid/t/rpl_change_rep_source_to_gtid_only_syntax_pfs.test:299
CHANGE REPLICATION SOURCE TO GTID_ONLY = 0, REQUIRE_ROW_FORMAT = 0;
--#
-- source: suite/rpl_gtid/t/rpl_change_rep_source_to_gtid_only_syntax_pfs.test:303
call mtr.add_suppression("Replication channel '' is configured with GTID_ONLY=1, which is invalid when GTID_MODE <> ON. *");
--#
-- source: suite/rpl_gtid/t/rpl_change_rep_source_to_gtid_only_syntax_pfs.test:304
call mtr.add_suppression("The replication positions relative to the source may be out-of-date on channel '', due to the use of GTID_ONLY=1.*");
--#
-- source: suite/rpl_gtid/t/rpl_check_gtid.test:86
call mtr.add_suppression("Failed to read information on Previous GTIDs.");
--#
-- source: suite/rpl_gtid/t/rpl_check_gtid.test:87
call mtr.add_suppression("Error reading GTIDs from binary log");
--#
-- source: suite/rpl_gtid/t/rpl_check_gtid.test:90
CREATE TABLE t1(id INTEGER) ENGINE= Innodb;
--#
-- source: suite/rpl_gtid/t/rpl_check_gtid.test:629
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION= 1, SOURCE_LOG_FILE= 'master-bin.000001', SOURCE_LOG_POS= 4;
--#
-- source: suite/rpl_gtid/t/rpl_check_gtid.test:991
call mtr.add_suppression("Can not create thread to compress gtid_executed table .*");
--#
-- source: suite/rpl_gtid/t/rpl_check_gtid.test:998
call mtr.add_suppression("Plugin 'InnoDB' will be forced to shutdown");
--#
-- source: suite/rpl_gtid/t/rpl_check_gtid.test:999
call mtr.add_suppression("Plugin 'InnoDB' has ref_count=.* after shutdown");
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:102
SET @@SESSION.binlog_format='statement';
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:111
INSERT INTO t1 VALUES ('abz');
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:112
UPDATE t1 SET word = 'luis';
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:144
SET @@SESSION.binlog_format='ROW';
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:206
SET @@SESSION.sql_require_primary_key = TRUE;
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:210
SET @@SESSION.sql_require_primary_key = FALSE;
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:215
SET @@SESSION.default_table_encryption = TRUE;
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:219
SET @@SESSION.default_table_encryption = FALSE;
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:256
INSERT INTO t1 VALUES ('blah');
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:258
INSERT INTO t1 VALUES ('foo');
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:259
ROLLBACK TO SAVEPOINT sp;
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:260
INSERT INTO t1 VALUES ('bar');
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:298
SET SESSION binlog_format=STATEMENT;
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:325
CREATE TABLE tload (c1 TEXT);
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:350
DROP TABLE tload;
--#
-- source: suite/rpl_gtid/t/rpl_com_binlog_dump_gtids_skip_tagged.test:49
SET GTID_NEXT='11111111-1111-1111-1111-111111111111:tag_1:1';
--#
-- source: suite/rpl_gtid/t/rpl_compressed_gtid_tagged_events.test:98
SET SESSION binlog_transaction_compression=OFF;
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:30
call mtr.add_suppression("Unsafe statement written to the binary log using statement format since BINLOG_FORMAT = STATEMENT.*");
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:39
CREATE TABLE t1(c1 char(100));
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:40
CREATE VIEW test.v_user AS SELECT * FROM mysql.user WHERE User LIKE 'bug48321%';
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:41
CREATE VIEW test.v_tables_priv AS SELECT * FROM mysql.tables_priv WHERE User LIKE 'bug48321%';
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:42
CREATE VIEW test.v_procs_priv AS SELECT * FROM mysql.procs_priv WHERE User LIKE 'bug48321%';
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:43
CREATE VIEW test.v_event AS SELECT definer FROM information_schema.events WHERE event_name = 'e1';
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:46
CREATE USER 'bug48321_1-01234'@'localhost';
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:47
GRANT ALL PRIVILEGES ON *.* TO 'bug48321_1-01234'@'localhost' WITH GRANT OPTION;
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:53
GRANT CREATE USER ON *.* TO '012345678901234567890123456789012'@'fakehost';
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:56
GRANT CREATE USER ON *.* TO 'fakename'@'host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890X';
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:64
REVOKE ALL PRIVILEGES, GRANT OPTION FROM CURRENT_USER();
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:71
GRANT CREATE, INSERT, SELECT ON TABLE test.t1 TO CURRENT_USER();
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:78
GRANT ALTER ROUTINE, EXECUTE ON PROCEDURE p1 TO CURRENT_USER();
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:85
GRANT ALL PRIVILEGES ON *.* TO CURRENT_USER() WITH GRANT OPTION;
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:92
REVOKE CREATE, INSERT, SELECT ON TABLE t1 FROM CURRENT_USER();
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:99
REVOKE ALTER ROUTINE, EXECUTE ON PROCEDURE p1 FROM CURRENT_USER();
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:106
REVOKE ALL PRIVILEGES ON *.* FROM CURRENT_USER();
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:113
CREATE PROCEDURE my_grant()
  GRANT CREATE, INSERT, SELECT ON TABLE test.t1 TO CURRENT_USER();
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:122
CREATE PROCEDURE my_revoke()
  REVOKE CREATE, INSERT, SELECT ON TABLE t1 FROM CURRENT_USER();
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:131
RENAME USER CURRENT_USER TO 'bug48321_2'@'localhost';
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:141
GRANT CREATE USER ON *.* TO 'bug48321_2'@'localhost';
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:144
DROP USER CURRENT_USER();
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:152
CREATE EVENT e1 ON SCHEDULE EVERY 1 DAY DO SELECT * FROM t1;
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:155
ALTER DEFINER=CURRENT_USER() EVENT e1 ENABLE;
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:163
ALTER EVENT e1 ENABLE;
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:173
INSERT INTO t1 VALUES(CURRENT_USER()), ('1234');
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:186
UPDATE t1 SET c1=CURRENT_USER() WHERE c1='1234';
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:199
DELETE FROM t1 WHERE c1=CURRENT_USER();
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:212
CREATE TABLE t2(c1 char(100));
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:46
call mtr.add_suppression("Unsafe statement written to the binary log using statement format");
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:57
CREATE TABLE t1 (a VARCHAR(100), b INT);
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:58
INSERT INTO t1 VALUES ("zero", 0);
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:80
INSERT INTO t1 VALUES ('normal setup', 1);
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:95
INSERT INTO t1 SELECT delay_on_slave(3), 2;
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:101
INSERT INTO t1 VALUES ('slave is already lagging: this statement should execute immediately', 3);
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:106
INSERT INTO t1 SELECT delay_on_slave(2), 4;
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:125
INSERT INTO t1 VALUES ('STOP REPLICA and START REPLICA: DML', 5);
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:159
CREATE TABLE t_check_dml_not_executed_prematurely (a INT);
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:202
CHANGE REPLICATION SOURCE TO SOURCE_DELAY = 0;
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:211
CHANGE REPLICATION SOURCE TO SOURCE_DELAY = 71;
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:236
CHANGE REPLICATION SOURCE TO SOURCE_DELAY = 2147483647;
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:239
CHANGE REPLICATION SOURCE TO SOURCE_DELAY = 2147483648;
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:256
DROP TABLE t1, t_check_dml_not_executed_prematurely;
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:257
DROP FUNCTION delay_on_slave;
--#
-- source: suite/rpl_gtid/t/rpl_drop_temp_gtid.test:18
CREATE TEMPORARY TABLE temp_t1 (c1 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_drop_temp_gtid.test:22
INSERT INTO temp_t1 VALUES (1);
--#
-- source: suite/rpl_gtid/t/rpl_drop_temp_gtid.test:26
INSERT INTO t1 VALUES ((SELECT COUNT(*) FROM temp_t1));
--#
-- source: suite/rpl_gtid/t/rpl_drop_temp_gtid.test:50
DROP TABLE t1, temp_t1;
--#
-- source: suite/rpl_gtid/t/rpl_empty_multi_update.test:16
CREATE TABLE t1(c1 int) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_empty_multi_update.test:17
CREATE TABLE t2(c1 int) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_empty_multi_update.test:34
UPDATE t1,t2 SET t1.c1 = 0;
--#
-- source: suite/rpl_gtid/t/rpl_explicit_modify_gtid_table.test:44
call mtr.add_suppression("You need to use --log-bin to make "
                         "--binlog-format work");
--#
-- source: suite/rpl_gtid/t/rpl_explicit_modify_gtid_table.test:46
call mtr.add_suppression("The transaction owned GTID is already in the "
                         "gtid_executed table, which is caused by an "
                         "explicit modifying from user client.");
--#
-- source: suite/rpl_gtid/t/rpl_group_commit_update_commit_group.test:52
TRUNCATE performance_schema.events_waits_summary_by_instance;
--#
-- source: suite/rpl_gtid/t/rpl_group_replication_channel_defaults_on_creation.test:72
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION = 0 FOR CHANNEL "group_replication_applier";
--#
-- source: suite/rpl_gtid/t/rpl_group_replication_channel_defaults_on_creation.test:74
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION = 1 FOR CHANNEL "group_replication_applier";
--#
-- source: suite/rpl_gtid/t/rpl_group_replication_channel_defaults_on_creation.test:77
CHANGE REPLICATION SOURCE TO REQUIRE_ROW_FORMAT = 0 FOR CHANNEL "group_replication_applier";
--#
-- source: suite/rpl_gtid/t/rpl_group_replication_channel_defaults_on_creation.test:79
CHANGE REPLICATION SOURCE TO REQUIRE_ROW_FORMAT = 1 FOR CHANNEL "group_replication_applier";
--#
-- source: suite/rpl_gtid/t/rpl_group_replication_channel_defaults_on_creation.test:82
CHANGE REPLICATION SOURCE TO GTID_ONLY = 0 FOR CHANNEL "group_replication_applier";
--#
-- source: suite/rpl_gtid/t/rpl_group_replication_channel_defaults_on_creation.test:84
CHANGE REPLICATION SOURCE TO GTID_ONLY = 1 FOR CHANNEL "group_replication_applier";
--#
-- source: suite/rpl_gtid/t/rpl_group_replication_channel_defaults_on_creation.test:127
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION = 0 FOR CHANNEL "group_replication_recovery";
--#
-- source: suite/rpl_gtid/t/rpl_group_replication_channel_defaults_on_creation.test:129
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION = 1 FOR CHANNEL "group_replication_recovery";
--#
-- source: suite/rpl_gtid/t/rpl_group_replication_channel_defaults_on_creation.test:132
CHANGE REPLICATION SOURCE TO REQUIRE_ROW_FORMAT = 0 FOR CHANNEL "group_replication_recovery";
--#
-- source: suite/rpl_gtid/t/rpl_group_replication_channel_defaults_on_creation.test:134
CHANGE REPLICATION SOURCE TO REQUIRE_ROW_FORMAT = 1 FOR CHANNEL "group_replication_recovery";
--#
-- source: suite/rpl_gtid/t/rpl_group_replication_channel_defaults_on_creation.test:137
CHANGE REPLICATION SOURCE TO GTID_ONLY = 0 FOR CHANNEL "group_replication_recovery";
--#
-- source: suite/rpl_gtid/t/rpl_group_replication_channel_defaults_on_creation.test:139
CHANGE REPLICATION SOURCE TO GTID_ONLY = 1 FOR CHANNEL "group_replication_recovery";
--#
-- source: suite/rpl_gtid/t/rpl_gtid_assign_gtid_to_anonymous_transactions_with_master_gtid_mode_on.test:37
CALL mtr.add_suppression("Using ASSIGN_GTIDS_TO_ANONYMOUS_TRANSACTIONS implies limitations on the replication topology");
--#
-- source: suite/rpl_gtid/t/rpl_gtid_assign_gtid_to_anonymous_transactions_with_master_gtid_mode_on.test:48
CHANGE REPLICATION SOURCE TO ASSIGN_GTIDS_TO_ANONYMOUS_TRANSACTIONS = LOCAL, SOURCE_AUTO_POSITION = 0;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_assign_gtid_to_anonymous_transactions_with_master_gtid_mode_on.test:79
CHANGE REPLICATION SOURCE TO ASSIGN_GTIDS_TO_ANONYMOUS_TRANSACTIONS = "aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa", SOURCE_AUTO_POSITION = 0;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_assign_gtid_to_anonymous_transactions_with_master_gtid_mode_on.test:104
CHANGE REPLICATION SOURCE TO ASSIGN_GTIDS_TO_ANONYMOUS_TRANSACTIONS = OFF;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_assign_gtid_to_anonymous_transactions_with_master_gtid_mode_on.test:111
INSERT INTO t VALUES(20);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_atomic_cross_repl.test:32
call mtr.add_suppression("Query caused different errors on source and replica");
--#
-- source: suite/rpl_gtid/t/rpl_gtid_bgc_ticket_manager.test:16
"GLOBAL.replica_preserve_commit_order",
  "GLOBAL.replica_parallel_workers"
];
--#
-- source: suite/rpl_gtid/t/rpl_gtid_bgc_ticket_manager.test:29
INSERT INTO t VALUES (0, 0);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_commit_order_manager_seq_nr_wrap_around.test:36
"GLOBAL.replica_preserve_commit_order"
];
--#
-- source: suite/rpl_gtid/t/rpl_gtid_commit_order_manager_seq_nr_wrap_around.test:55
"INSERT INTO t VALUES (1)",
  "INSERT INTO t VALUES (2)",
  "INSERT INTO t VALUES (3)",
  "INSERT INTO t VALUES (4)",
  "INSERT INTO t VALUES (5)"
];
--#
-- source: suite/rpl_gtid/t/rpl_gtid_compress_thd_ignore_super_read_only.test:40
call mtr.add_suppression("You need to use --log-bin*");
--#
-- source: suite/rpl_gtid/t/rpl_gtid_deleted_binlog_fail_to_connect.test:80
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION = 1;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_deleted_binlog_fail_to_connect.test:124
CALL mtr.add_suppression("Cannot replicate to server.*server has purged required binary logs.*");
--#
-- source: suite/rpl_gtid/t/rpl_gtid_deleted_binlog_fail_to_connect.test:125
CALL mtr.add_suppression("Failed to open log");
--#
-- source: suite/rpl_gtid/t/rpl_gtid_deleted_binlog_fail_to_connect.test:126
CALL mtr.add_suppression("Could not open log");
--#
-- source: suite/rpl_gtid/t/rpl_gtid_deleted_binlog_fail_to_connect.test:130
CALL mtr.add_suppression("Got fatal error 1236 from source.*Replicate the missing transactions from elsewhere");
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:63
CREATE TABLE mem_t1 (c1 INT) ENGINE= MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:64
CREATE TABLE mem_t2 (c1 INT) ENGINE= MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:65
CREATE TABLE mem_t3 (c1 INT) ENGINE= MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:66
CREATE TABLE mem_t4 (c1 INT) ENGINE= MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:67
CREATE TABLE mem_t5 (c1 INT) ENGINE= MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:68
CREATE TABLE mem_t6 (c1 INT) ENGINE= MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:69
CREATE TABLE mem_t7 (c1 INT) ENGINE= MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:70
CREATE TABLE mem_t8 (c1 INT) ENGINE= MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:71
INSERT INTO mem_t1 VALUES (1), (2), (3), (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:72
INSERT INTO mem_t2 VALUES (1), (2), (3), (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:73
INSERT INTO mem_t3 VALUES (1), (2), (3), (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:74
INSERT INTO mem_t4 VALUES (1), (2), (3), (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:75
INSERT INTO mem_t5 VALUES (1), (2), (3), (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:76
INSERT INTO mem_t6 VALUES (1), (2), (3), (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:77
INSERT INTO mem_t7 VALUES (1), (2), (3), (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:78
INSERT INTO mem_t8 VALUES (1), (2), (3), (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:108
CREATE TABLE mem_t9 LIKE mem_t3;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:129
UPDATE mem_t6, mem_t7 SET mem_t6.c1 = mem_t6.c1 + 1, mem_t7.c1 = mem_t7.c1 + 1;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:141
SET @@session.gtid_next = 'AUTOMATIC';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:149
DROP TABLE mem_t1, mem_t2, mem_t3, mem_t4, mem_t5, mem_t6, mem_t7, mem_t8, mem_t9;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_dump_error.test:25
SET debug_sync = "bgc_after_sync_stage_before_commit_stage SIGNAL synced WAIT_FOR continue";
--#
-- source: suite/rpl_gtid/t/rpl_gtid_dump_error.test:30
SET debug_sync = "now WAIT_FOR synced";
--#
-- source: suite/rpl_gtid/t/rpl_gtid_dump_error.test:39
SET debug_sync = "now SIGNAL continue";
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:66
CREATE TABLE t_ignore(id INT);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:67
INSERT INTO t_ignore VALUES (1);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:68
DROP TABLE t_ignore;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:70
CREATE TABLE t_ignore_wild(id INT);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:71
INSERT INTO t_ignore_wild VALUES (1);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:72
DROP TABLE t_ignore_wild;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:88
CREATE DATABASE db_ignore;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:89
USE db_ignore;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:108
DROP DATABASE db_ignore;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:116
CREATE DATABASE db_binlog_ignore;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:117
USE db_binlog_ignore;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:136
DROP DATABASE db_binlog_ignore;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:145
SET @@session.binlog_format = 'STATEMENT';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:192
CREATE TABLE t1(id INT) ENGINE = InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:211
UPDATE t1 SET id= 1 WHERE id = 0;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_execution.test:51
CREATE table t (a INT PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_execution.test:115
CREATE TABLE stmts (
  id INT PRIMARY KEY NOT NULL,
  connection INT NOT NULL,
  stmt_type TEXT(100) NOT NULL,
  gtid_executed TEXT(10000) NOT NULL,
  session_gtid_owned TEXT(10000) NOT NULL,
  global_gtid_owned TEXT(10000) NOT NULL,
  error INT NOT NULL)
  ENGINE = InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_execution.test:128
(1000, 1, '1:1',              '',           '1:1',   '1:1',   0)
 ,(1001, 1, 'AUTOCOMMIT=1',     '',           '',      '',      0)
 ,(1002, 1, 'INSERT',           '1:1',        '~1:1',  '~1:1',  0)
 ,(1003, 1, '1:3',              '',           '1:3',   '1:3',   0)
 ,(1004, 1, 'INSERT',           '1:3',        '~1:3',  '~1:3',  0)
  
 ,(1010, 1, '1:3',              '',           '',      '',      0)
 ,(1011, 1, 'INSERT',           '',           '',      '',      0)
 ,(1012, 1, '1:1',              '',           '',      '',      0)
 ,(1013, 1, 'INSERT',           '',           '',      '',      0)
  
 ,(1020, 1, '2:3',              '',           '2:3',   '2:3',   0)
 ,(1021, 1, 'CREATE',           '2:3',        '~2:3',  '~2:3',  0)
 ,(1022, 1, '2:4',              '',           '2:4',   '2:4',   0)
 ,(1023, 1, 'CREATE',           '2:4',        '~2:4',  '~2:4',  0)
  
 ,(1030, 1, '2:3',              '',           '',      '',      0)
 ,(1031, 1, 'CREATE-NODROP',    '',           '',      '',      0)
 ,(1032, 1, '2:4',              '',           '',      '',      0)
 ,(1033, 1, 'CREATE-NODROP',    '',           '',      '',      0)
  
 ,(1040, 1, '4:1',              '',           '4:1',   '4:1',   0)
 ,(1041, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1042, 1,   'INSERT',         '',           '',      '',      0)
 ,(1043, 1,   'INSERT',         '',           '',      '',      0)
 ,(1044, 1, 'COMMIT',           '4:1',        '~4:1',  '~4:1',  0)
  
 ,(1050, 1, '4:1',              '',           '',      '',      0)
 ,(1051, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1052, 1,   'INSERT',         '',           '',      '',      0)
 ,(1053, 1,   'INSERT',         '',           '',      '',      0)
 ,(1054, 1, 'COMMIT',           '',           '',      '',      0)
  
 ,(1060, 1, '6:1',              '',           '6:1',   '6:1',   0)
 ,(1061, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1062, 1,   'INSERT',         '',           '',      '',      0)
 ,(1063, 1,   'INSERT',         '',           '',      '',      0)
 ,(1064, 1, 'ROLLBACK',         '',           '~6:1',  '~6:1',  0)
  
 ,(1070, 1, '6:1',              '',           '6:1',   '6:1',   0)
 ,(1071, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1072, 1,   'SAVEPOINT 1',    '',           '',      '',      0)
 ,(1073, 1,     'SAVEPOINT 2',  '',           '',      '',      0)
 ,(1074, 1,       'INSERT',     '',           '',      '',      0)
 ,(1075, 1,       'INSERT',     '',           '',      '',      0)
 ,(1076, 1,     'ROLLBACK 2',   '',           '',      '',      0)
 ,(1077, 1,     'SAVEPOINT 3',  '',           '',      '',      0)
 ,(1078, 1,       'INSERT',     '',           '',      '',      0)
 ,(1079, 1,       'SAVEPOINT 4','',           '',      '',      0)
 ,(1080, 1,     'ROLLBACK 3',   '',           '',      '',      0)
 ,(1081, 1,     'INSERT',       '',           '',      '',      0)
 ,(1082, 1,     'SAVEPOINT 2',  '',           '',      '',      0)
 ,(1083, 1,     'ROLLBACK 2',   '',           '',      '',      0)
 ,(1084, 1,   'ROLLBACK 1',     '',           '',      '',      0)
 ,(1085, 1, 'ROLLBACK',         '',           '~6:1',  '~6:1',  0)
  
 ,(1090, 1, '9:1',              '',           '9:1',   '9:1',   0)
 ,(1091, 1, 'COMMIT',           '9:1',        '~9:1',  '~9:1',  0)
  
 ,(1100, 1, '9:1',              '',           '',      '',      0)
 ,(1101, 1, 'COMMIT',           '',           '',      '',      0)
  
 ,(1110, 1, '11:1',             '',           '11:1',  '11:1',  0)
 ,(1111, 1, 'ROLLBACK',         '',           '~11:1', '~11:1', 0)
  
 ,(1120, 1, '12:1',             '',           '12:1',  '12:1',  0)
 ,(1121, 2, 'send 12:1',        '',           '',      '',      0)
 ,(1122, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1123, 1, 'INSERT',           '',           '',      '',      0)
 ,(1124, 2, 'running',          '',           '',      '',      0)
 ,(1125, 1, 'COMMIT',           '12:1',       '~12:1', '~12:1', 0)
 ,(1126, 2, 'reap',             '12:1',       '',      '~12:1', 0)
  
 ,(1130, 1, '13:1',             '',           '13:1',  '13:1',  0)
 ,(1131, 2, 'send 13:1',        '',           '',      '',      0)
 ,(1132, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1133, 1, 'INSERT',           '',           '',      '',      0)
 ,(1134, 2, 'running',          '',           '',      '',      0)
 ,(1135, 1, 'ROLLBACK',         '',           '~13:1', '',      0)
 ,(1136, 2, 'reap',             '',           '13:1',  '',      0)
 ,(1137, 2, 'BEGIN',            '',           '',      '',      0)
 ,(1138, 2, 'INSERT',           '',           '',      '',      0)
 ,(1139, 2, 'COMMIT',           '13:1',       '~13:1', '~13:1', 0)
  
 ,(1140, 1, '14:1',             '',           '14:1',  '14:1',  0)
 ,(1141, 2, 'send 14:1',        '',           '',      '',      0)
 ,(1142, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1143, 1,   'INSERT',         '',           '',      '',      0)
 ,(1144, 2, 'running',          '',           '',      '',      0)
 ,(1145, 1, 'ROLLBACK',         '',           '~14:1', '',      0)
 ,(1146, 2, 'reap',             '',           '14:1',  '',      0)
 ,(1147, 2, 'BEGIN',            '',           '',      '',      0)
 ,(1148, 2,   'INSERT',         '',           '',      '',      0)
 ,(1149, 3, 'send 14:1',        '',           '',      '',      0)
 ,(1150, 3, 'running',          '',           '',      '',      0)
 ,(1151, 2, 'ROLLBACK',         '',           '~14:1', '',      0)
 ,(1152, 3, 'reap',             '',           '14:1',  '',      0)
 ,(1153, 1, 'send 14:1',        '',           '',      '',      0)
 ,(1154, 3, 'BEGIN',            '',           '',      '',      0)
 ,(1155, 3,   'INSERT',         '',           '',      '',      0)
 ,(1156, 1, 'running',          '',           '',      '',      0)
 ,(1157, 3, 'ROLLBACK',         '',           '~14:1', '',      0)
 ,(1158, 1, 'reap',             '',           '14:1',  '',      0)
 ,(1159, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1160, 1,   'INSERT',         '',           '',      '',      0)
 ,(1161, 1, 'COMMIT',           '14:1',       '~14:1', '~14:1', 0)
  
 ,(1170, 1, '17:1',             '',           '17:1',  '17:1',  0)
 ,(1171, 2, 'send 17:1',        '',           '',      '',      0)
 ,(1172, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1173, 1,   'SAVEPOINT 1',    '',           '',      '',      0)
 ,(1174, 1,     'INSERT',       '',           '',      '',      0)
 ,(1175, 1,   'ROLLBACK 1',     '',           '',      '',      0)
 ,(1176, 1,   'INSERT',         '',           '',      '',      0)
 ,(1177, 2, 'running',          '',           '',      '',      0)
 ,(1178, 1, 'ROLLBACK',         '',           '~17:1', '',      0)
 ,(1179, 2, 'reap',             '',           '17:1',  '',      0)
 ,(1180, 2, 'BEGIN',            '',           '',      '',      0)
 ,(1181, 2, 'INSERT',           '',           '',      '',      0)
 ,(1182, 2, 'COMMIT',           '17:1',       '~17:1', '~17:1', 0)
  
 ,(1190, 1, '19:1',             '',           '19:1',  '19:1',  0)
 ,(1191, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1192, 1,   'SAVEPOINT 1',    '',           '',      '',      0)
 ,(1193, 1,     'SAVEPOINT 2',  '',           '',      '',      0)
 ,(1194, 1,       'INSERT',     '',           '',      '',      0)
 ,(1195, 1,       'INSERT',     '',           '',      '',      0)
 ,(1196, 1,     'ROLLBACK 2',   '',           '',      '',      0)
 ,(1197, 1,     'SAVEPOINT 3',  '',           '',      '',      0)
 ,(1198, 1,       'INSERT',     '',           '',      '',      0)
 ,(1199, 1,       'SAVEPOINT 4','',           '',      '',      0)
 ,(1200, 1,     'ROLLBACK 3',   '',           '',      '',      0)
 ,(1201, 1,     'INSERT',       '',           '',      '',      0)
 ,(1202, 1,     'SAVEPOINT 2',  '',           '',      '',      0)
 ,(1203, 1,     'ROLLBACK 2',   '',           '',      '',      0)
 ,(1204, 1,   'ROLLBACK 1',     '',           '',      '',      0)
 ,(1205, 1, 'COMMIT',           '19:1',       '~19:1', '~19:1', 0)











;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_execution.test:392
SET @gtid_executed= @@GLOBAL.GTID_EXECUTED;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_execution.test:393
SET @session_gtid_owned= @@SESSION.GTID_OWNED;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_execution.test:394
SET @global_gtid_owned= SUBSTRING_INDEX(@@GLOBAL.GTID_OWNED, '#', 1);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_failover.test:16
create table t1 (a int not null auto_increment, b int not null, primary key(a)) engine=innodb;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_failover.test:49
insert into t1 values (NULL, 2);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_grant_as.test:43
SET @save_partial_revokes_master = @@global.partial_revokes;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_grant_as.test:47
SET @save_partial_revokes_slave = @@global.partial_revokes;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_grant_as.test:57
GRANT INSERT ON *.* TO r1 WITH GRANT OPTION;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_grant_as.test:58
REVOKE INSERT ON mysql.* FROM r1;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_grant_as.test:59
GRANT SELECT ON *.* TO r2 WITH GRANT OPTION;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_grant_as.test:60
REVOKE SELECT ON mysql.* FROM r2;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_grant_as.test:61
GRANT r1, r2 TO foo;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_grant_as.test:62
ALTER USER foo DEFAULT ROLE ALL;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_grant_as.test:63
CREATE USER u1, u2, u3, u4, u5, u6, u7;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_grant_as.test:67
GRANT INSERT, SELECT ON *.* TO u1 AS foo WITH ROLE r1, r2;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_grant_as.test:68
GRANT INSERT, SELECT ON *.* TO u2 AS foo WITH ROLE ALL;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_grant_as.test:69
GRANT INSERT, SELECT ON *.* TO u3 AS foo WITH ROLE ALL EXCEPT r1;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_grant_as.test:70
GRANT INSERT, SELECT ON *.* TO u4 AS foo WITH ROLE DEFAULT;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_grant_as.test:71
GRANT INSERT, SELECT ON *.* TO u5 AS foo WITH ROLE r1;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_grant_as.test:72
GRANT INSERT, SELECT ON *.* TO u6 AS foo WITH ROLE NONE;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_grant_as.test:76
GRANT INSERT, SELECT ON *.* TO u7;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_grant_as.test:99
DROP USER u1, u2, u3, u4, u5, u6, u7;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_heartbeat_bogus_data_error.test:36
CREATE TABLE t1 (c1 INT PRIMARY KEY AUTO_INCREMENT, c2 TEXT);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_heartbeat_bogus_data_error.test:37
SET GTID_NEXT='11111111-1111-1111-1111-111111111111:1';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_heartbeat_bogus_data_error.test:38
INSERT INTO t1 (c2) VALUES ('MySQL');
--#
-- source: suite/rpl_gtid/t/rpl_gtid_heartbeat_bogus_data_error.test:46
CALL mtr.add_suppression("Unexpected source's heartbeat data");
--#
-- source: suite/rpl_gtid/t/rpl_gtid_heartbeat_bogus_data_error.test:47
CALL mtr.add_suppression("could not queue event from source");
--#
-- source: suite/rpl_gtid/t/rpl_gtid_ignore_server_id_gtid_mode_on_start_server.test:48
Cannot start replication channel '' because IGNORE_SERVER_IDS are configured along with GTID MODE = ON.;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_ignore_server_id_gtid_mode_on_start_server.test:55
UPDATE mysql.slave_master_info SET IGNORED_SERVER_IDS= "1 10";
--#
-- source: suite/rpl_gtid/t/rpl_gtid_ignore_server_id_gtid_mode_on_start_server.test:110
CHANGE REPLICATION SOURCE TO GTID_ONLY = 0, SOURCE_LOG_FILE = '', SOURCE_LOG_POS = 0, SOURCE_AUTO_POSITION = 0;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_ignore_server_id_gtid_mode_on_start_server.test:112
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION = 1 FOR CHANNEL '';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mem_leak_with_skipped_rows_query_log_event.test:38
SET @master_binlog_rows_query_log_events= @@session.binlog_rows_query_log_events;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mem_leak_with_skipped_rows_query_log_event.test:41
SET @slave_binlog_rows_query_log_events= @@session.binlog_rows_query_log_events;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mem_leak_with_skipped_rows_query_log_event.test:77
SET @@session.binlog_rows_query_log_events= @slave_binlog_rows_query_log_events;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mem_leak_with_skipped_rows_query_log_event.test:79
SET @@session.binlog_rows_query_log_events= @master_binlog_rows_query_log_events;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mixed_rows_and_stmts_tx_isolation_error.test:31
CALL mtr.add_suppression('transaction isolation level was updated to READ_COMMITTED');
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mts_recovery_with_missing_relay_log.test:47
Recovery from source pos .* and file .* for channel ''*
Error looking for file after .*slave-relay-bin.000007.*
Replica: Failed to initialize the connection metadata structure for channel .* its record may still be present in*
Failed to create or recover replication info repositories.*
Replica SQL for channel .* Replica failed to initialize applier metadata structure from the repository, Error_code*
;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mts_relay_log_recovery_auto_pos_on_off.test:29
CALL mtr.add_suppression("Replica SQL.*Duplicate entry.* Error_code: MY-001062");
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mts_spco_deadlock_other_locks.test:233
INSERT INTO t1 VALUES(16, 16);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mts_spco_deadlock_other_locks.test:245
INSERT INTO t1 VALUES(20, 20);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mts_spco_deadlock_other_locks.test:295
INSERT INTO t1 VALUES(30, 30);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mts_spco_deadlock_other_locks.test:309
INSERT INTO t1 VALUES(34, 34);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mts_spco_deadlock_other_locks.test:327
INSERT INTO t1 VALUES(41, 41);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mts_spco_deadlock_other_locks_retries.test:217
INSERT INTO t1 VALUES(17, 17);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_only_no_applier_repo_persistency.test:220
CHANGE REPLICATION SOURCE TO SOURCE_CONNECT_RETRY = 10000;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_only_relay_log_recovery.test:96
CHANGE REPLICATION SOURCE TO GTID_ONLY = 0, REQUIRE_ROW_FORMAT=0;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_only_relay_log_recovery.test:103
Relay log recovery on channel with GTID_ONLY=1. The channel will switch to a new relay log and the GTID protocol will be used to replicate unapplied transactions.
;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_parallel.test:127
CREATE TABLE t_end (a INT);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_parallel.test:179
DROP TABLE t_end;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_parallel.test:186
DROP PROCEDURE show_slave_status;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_parallel.test:187
DROP PROCEDURE read_gtid_executed;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_parallel_pitr.test:56
INSERT INTO t VALUES (NULL), (NULL), (NULL);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_parallel_pitr.test:92
CHANGE REPLICATION SOURCE TO RELAY_LOG_FILE='binlog.000001', RELAY_LOG_POS=4, SOURCE_HOST='dummy', SOURCE_USER='root' FOR CHANNEL 'pitr';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_parallel_pitr.test:93
START REPLICA SQL_THREAD FOR CHANNEL 'pitr';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_perfschema_applier_xa_status.test:42
SET @save_replica_parallel_workers=@@global.replica_parallel_workers;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_purged_fail_to_connect.test:92
SET @saved_debug= @@GLOBAL.DEBUG;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_purged_settable.test:57
CREATE TABLE db.t (a INT);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_purged_settable.test:58
INSERT INTO db.t SET a=1;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_purged_settable.test:72
SET @@GTID_NEXT='11111111-1111-1111-1111-111111111111:1';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_purged_settable.test:75
SET @@GTID_NEXT=AUTOMATIC;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_replay_relaylog.test:24
CREATE TABLE t1(i INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_replica_skip_errors.test:107
CREATE TABLE t (a TEXT);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_replica_skip_errors.test:111
SET @@session.binlog_format = STATEMENT;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_replica_skip_errors.test:202
CREATE TRIGGER trig BEFORE UPDATE ON t FOR EACH ROW SET @tmp := 1;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_replica_skip_errors.test:345
INSERT INTO t VALUES (3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_replica_skip_errors.test:370
INSERT INTO t VALUES (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_server_sighup.test:46
CHANGE REPLICATION SOURCE TO SOURCE_CONNECT_RETRY=30, SOURCE_RETRY_COUNT=30;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_server_sighup.test:100
DELETE FROM pid_table;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_skip_with_parser_error.test:86
SET GTID_NEXT='11111111-1111-1111-1111-111111111111:2';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_skip_with_parser_error.test:90
SET GTID_NEXT='11111111-1111-1111-1111-111111111111:3';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_skip_with_parser_error.test:94
SET GTID_NEXT='11111111-1111-1111-1111-111111111111:4';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_skip_with_parser_error.test:98
SET GTID_NEXT='11111111-1111-1111-1111-111111111111:6';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_skips_no_sync_source_info.test:38
UPDATE performance_schema.setup_objects SET ENABLED='yes', TIMED='yes' WHERE OBJECT_SCHEMA='mysql';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_skips_no_sync_source_info.test:42
CREATE TABLE t1 (f INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_skips_no_sync_source_info.test:51
SET DEBUG_SYNC="now WAIT_FOR check_replica_source_info";
--#
-- source: suite/rpl_gtid/t/rpl_gtid_skips_no_sync_source_info.test:53
SET DEBUG_SYNC="now SIGNAL proceed_write_rotate";
--#
-- source: suite/rpl_gtid/t/rpl_gtid_skips_no_sync_source_info.test:70
UPDATE performance_schema.setup_objects SET ENABLED='no', TIMED='no' WHERE OBJECT_SCHEMA='mysql';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_sql_until_before_after.test:17
CREATE TABLE t1(c1 INTEGER) ENGINE= Innodb;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_table_flush_privileges_gap.test:48
CALL mtr.add_suppression("The transaction owned GTID is already");
--#
-- source: suite/rpl_gtid/t/rpl_gtid_table_flush_privileges_gap.test:50
CALL mtr.add_suppression("Recovery from master pos");
--#
-- source: suite/rpl_gtid/t/rpl_gtid_table_flush_privileges_gap.test:59
CREATE TABLE mysqlslap_t(id INT PRIMARY KEY, c INT NOT NULL);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_table_flush_privileges_gap.test:68
SET DEBUG_SYNC = 'now SIGNAL gtid_flush_arm';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_table_flush_privileges_gap.test:69
SET DEBUG_SYNC = 'now WAIT_FOR gtid_flush_hit TIMEOUT 300';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_table_flush_privileges_gap.test:71
SET DEBUG_SYNC = 'now SIGNAL gtid_flush_go';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_table_flush_privileges_gap.test:117
DROP TABLE mysqlslap_t;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_auto_positioning.test:45
SET GTID_NEXT='11111111-1111-1111-1111-111111111111:tag_1:2';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_auto_positioning.test:47
SET GTID_NEXT='11111111-1111-1111-1111-111111111111:tag_1:3';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_minimal.test:139
SET GTID_NEXT= "AUTOMATIC:Taggy_tag:3";
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_minimal.test:142
SET GTID_NEXT= "AUTOMATIC:Taggy_tag,";
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_minimal.test:145
SET GTID_NEXT= "AUTOMATIC:Taggy_tag:";
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_minimal.test:148
SET GTID_NEXT= "AUTOMATIC:Tag_tag_tag_tag_tag_tag_tag_tag_a";
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_minimal.test:157
SET GTID_NEXT= "AUTOMATIC:Tag_tag_tag_tag_tag_tag_tag_tag_";
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:88
CREATE TABLE t3 (c1 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:97
SET GTID_NEXT='AUTOMATIC:tag_2';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:99
INSERT INTO t3 VALUES (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:100
INSERT INTO t3 VALUES (5);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:110
SET GTID_NEXT='11111111-1111-1111-1111-111111111111:tag_3:1';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:111
CREATE TABLE t4 (c1 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:112
SET GTID_NEXT='11111111-1111-1111-1111-111111111111:tag_3:2';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:114
SET GTID_NEXT='11111111-1111-1111-1111-111111111111:tag_3:3';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:123
SET GTID_NEXT='11111111-1111-1111-1111-111111111112:tag_4:1';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:124
INSERT INTO t4 VALUES (3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:125
SET GTID_NEXT='11111111-1111-1111-1111-111111111112:tag_4:2';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:127
SET GTID_NEXT='11111111-1111-1111-1111-111111111112:tag_4:3';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:128
INSERT INTO t4 VALUES (5);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:138
SET GTID_NEXT='11111111-1111-1111-1111-111111111112:tag_3:1';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:139
CREATE TABLE t5 (c1 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:140
SET GTID_NEXT='11111111-1111-1111-1111-111111111112:tag_3:2';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:142
SET GTID_NEXT='11111111-1111-1111-1111-111111111112:tag_3:3';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:150
SET GTID_NEXT='11111111-1111-1111-1111-111111111111:tag_4:1';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:152
SET GTID_NEXT='11111111-1111-1111-1111-111111111111:tag_4:2';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:154
SET GTID_NEXT='11111111-1111-1111-1111-111111111111:tag_4:3';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tagged_event_from_future.test:85
Could not parse relay log event entry
Relay log write failure: could not queue event from source
;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_transaction_split_across_relay_logs.test:38
CREATE TABLE t1 (i VARCHAR(8192)) ENGINE=MyISAM;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_transaction_split_across_relay_logs.test:41
INSERT INTO t1 VALUES(repeat('a',8192)), (repeat('b', 8192));
--#
-- source: suite/rpl_gtid/t/rpl_gtid_transaction_split_across_relay_logs.test:47
SET @saved_debug=@@GLOBAL.debug;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:49
CALL mtr.add_suppression("Statement accesses nontransactional table as well as transactional or temporary table");
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:54
CREATE TABLE mem_t1(c1 INT PRIMARY KEY) ENGINE = MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:55
CREATE TABLE mem_t2(c1 INT PRIMARY KEY) ENGINE = MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:56
CREATE TABLE db1.mem_t1(c1 INT PRIMARY KEY) ENGINE = MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:57
CREATE TABLE db1.mem_t2(c1 INT PRIMARY KEY) ENGINE = MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:58
CREATE TABLE db2.mem_t1(c1 INT PRIMARY KEY) ENGINE = MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:59
CREATE TABLE db2.mem_t2(c1 INT PRIMARY KEY) ENGINE = MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:60
CREATE TABLE db2.mem_t3(c1 INT PRIMARY KEY) ENGINE = MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:61
CREATE TABLE db2.mem_t4(c1 INT PRIMARY KEY) ENGINE = MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:62
CREATE TABLE db2.mem_t5(c1 INT PRIMARY KEY) ENGINE = MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:65
CREATE TRIGGER tr1 AFTER INSERT ON t2 FOR EACH ROW
BEGIN
  INSERT INTO t1 SELECT * FROM db2.mem_t3;
END;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:71
INSERT INTO mem_t1 VALUES(1),(2),(3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:72
INSERT INTO mem_t2 VALUES(1),(2),(3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:73
INSERT INTO db1.mem_t1 VALUES(1),(2),(3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:74
INSERT INTO db1.mem_t2 VALUES(1),(2),(3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:75
INSERT INTO db2.mem_t1 VALUES(1),(2),(3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:76
INSERT INTO db2.mem_t2 VALUES(1),(2),(3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:77
INSERT INTO db2.mem_t3 VALUES(1),(2),(3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:78
INSERT INTO db2.mem_t4 VALUES(1),(2),(3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:79
INSERT INTO db2.mem_t5 VALUES(1),(2),(3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:143
SELECT * FROM mem_t1;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:144
SELECT * FROM mem_t2;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:153
CREATE TABLE t3 LIKE db2.mem_t1;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:164
SELECT * FROM db2.mem_t1;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:174
INSERT INTO t3 SELECT * FROM db2.mem_t2 UNION SELECT 10;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:186
SELECT * FROM db2.mem_t2;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:208
SELECT * FROM db2.mem_t3;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:217
ALTER TABLE db2.mem_t4 ADD COLUMN c2 INT;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:228
SELECT * FROM db2.mem_t4;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:235
DROP TABLE db2.mem_t5;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:242
DROP TABLE t1, t2, t3, mem_t1, mem_t2;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_channel_and_client.test:32
CREATE TABLE t1(c1 INTEGER PRIMARY KEY) ENGINE= Innodb;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_channel_and_client.test:53
CREATE TABLE t2(c1 INTEGER PRIMARY KEY) ENGINE= Innodb;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_channel_and_client.test:137
INSERT INTO t2 VALUES(9);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_channel_and_client.test:196
INSERT INTO t1 VALUES(11);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_failures.test:22
CREATE TABLE t1(c1 INTEGER PRIMARY KEY);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_failures.test:27
Worker .* failed executing transaction
The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.
Replica worker thread has failed to apply an event.
Error writing relay log repository data while a thread is being killed
Failed during replica worker thread creation for channel *
Replica: Coordinator experienced an error or was killed while scheduling an event at*
Error while waiting for the worker threads to apply the transactions. Please check the GTID_EXECUTED for any missing transaction.
Query execution was interrupted*
Replica: Coordinator experienced an error or was killed while scheduling an event at relay-log name*
Replica SQL for channel '': Relay log read failure: Could not parse relay log event entry*
Replica SQL for channel '': Error 'Duplicate entry '2' for key 't1.PRIMARY''*
Replica SQL for channel '': Could not execute Write_rows event on table test.t1*
;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_failures.test:96
DELETE FROM t1 WHERE C1 = 2;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_multi_channel.test:45
CREATE TABLE t3 (c1 int primary key);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_transaction_not_applied_gtid_state_reached.test:66
CREATE TABLE test.t1(c1 INTEGER PRIMARY KEY) ENGINE= Innodb;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_transaction_not_applied_gtid_state_reached.test:76
CREATE TABLE test.t2(c1 INTEGER PRIMARY KEY) ENGINE= Innodb;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_transaction_not_applied_gtid_state_reached.test:78
The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.
Received all the transactions mentioned in the option SQL_AFTER_GTIDS. Timeout waiting for worker threads to apply the transactions. Please check the GTID_EXECUTED for any missing transaction.
;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_transaction_not_applied_gtid_state_reached.test:114
INSERT INTO test.t2 VALUES(1);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_validate_slave_gtids.test:32
CALL mtr.add_suppression(".*Cannot replicate.*purged required binary logs.*");
--#
-- source: suite/rpl_gtid/t/rpl_gtid_validate_slave_gtids.test:113
DELETE FROM mysql.gtid_executed;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_validate_slave_gtids.test:130
call mtr.add_suppression(".*Replica has more GTIDs than the source has.*");
--#
-- source: suite/rpl_gtid/t/rpl_gtids_table.test:19
call mtr.add_suppression("test the suppression statement");
--#
-- source: suite/rpl_gtid/t/rpl_gtids_table.test:21
SHOW CREATE TABLE mysql.gtid_executed;
--#
-- source: suite/rpl_gtid/t/rpl_gtids_table.test:47
CREATE TABLE IF NOT EXISTS t1 (a INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_gtids_table.test:48
CREATE TABLE t2 (a INT) ENGINE=MyISAM;
--#
-- source: suite/rpl_gtid/t/rpl_gtids_table.test:57
SET DEBUG_SYNC='now WAIT_FOR complete_compression';
--#
-- source: suite/rpl_gtid/t/rpl_gtids_table.test:66
CREATE TEMPORARY TABLE tmp1 (c1 INT) Engine=MyISAM;
--#
-- source: suite/rpl_gtid/t/rpl_gtids_table.test:221
INSERT INTO t1 VALUES(12);
--#
-- source: suite/rpl_gtid/t/rpl_gtids_table_disable_binlog_on_slave.test:87
call mtr.add_suppression("Replica SQL for channel '': Error in Xid_log_event: Commit could not "
                         "be completed, 'Got error -1 - 'Unknown error.*' from storage engine', "
                         "Error_code: MY-001030");
--#
-- source: suite/rpl_gtid/t/rpl_gtids_table_disable_binlog_on_slave.test:90
call mtr.add_suppression("Replica.*Got error -1 .* from storage engine.*Error_code: MY-001030");
--#
-- source: suite/rpl_gtid/t/rpl_gtids_table_disable_binlog_on_slave.test:91
call mtr.add_suppression("Replica: An error occurred at storing the GTID value");
--#
-- source: suite/rpl_gtid/t/rpl_gtids_table_disable_log_replica_updates.test:69
SET @old_compression_period= @@GLOBAL.GTID_EXECUTED_COMPRESSION_PERIOD;
--#
-- source: suite/rpl_gtid/t/rpl_gtids_table_disable_log_replica_updates.test:98
SET @SIZE_DEFAULT=@@MAX_BINLOG_SIZE;
--#
-- source: suite/rpl_gtid/t/rpl_gtids_table_disable_log_replica_updates.test:103
SET @@session.binlog_transaction_compression=FALSE;
--#
-- source: suite/rpl_gtid/t/rpl_heartbeat_lock_leak.test:40
INSERT INTO t VALUES(12);
--#
-- source: suite/rpl_gtid/t/rpl_heartbeat_log_pos_4gb.test:54
CHANGE REPLICATION SOURCE TO SOURCE_HEARTBEAT_PERIOD=0;
--#
-- source: suite/rpl_gtid/t/rpl_heartbeat_log_pos_4gb.test:59
CREATE TABLE t (a LONGBLOB);
--#
-- source: suite/rpl_gtid/t/rpl_heartbeat_log_pos_4gb.test:89
INSERT INTO t VALUES ('Hi!');
--#
-- source: suite/rpl_gtid/t/rpl_ignore_server_id_with_gtid_mode_error.test:51
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION=0 FOR CHANNEL '';
--#
-- source: suite/rpl_gtid/t/rpl_ignore_server_id_with_gtid_mode_error.test:62
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION=1 FOR CHANNEL '';
--#
-- source: suite/rpl_gtid/t/rpl_invalid_position_with_gtid_only.test:44
CHANGE REPLICATION SOURCE TO REQUIRE_ROW_FORMAT = 1, GTID_ONLY = 1;
--#
-- source: suite/rpl_gtid/t/rpl_invalid_position_with_gtid_only.test:124
INSERT INTO t VALUES(2);
--#
-- source: suite/rpl_gtid/t/rpl_invalid_position_with_gtid_only.test:168
CHANGE REPLICATION SOURCE TO REQUIRE_ROW_FORMAT = 0, GTID_ONLY = 0;
--#
-- source: suite/rpl_gtid/t/rpl_line_topology_block_receiver.test:53
SET DEBUG_SYNC="now WAIT_FOR reached_updating_received_transaction_set";
--#
-- source: suite/rpl_gtid/t/rpl_line_topology_block_receiver.test:56
SET GTID_NEXT='aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:1';
--#
-- source: suite/rpl_gtid/t/rpl_line_topology_block_receiver.test:83
SET DEBUG_SYNC="now SIGNAL continue_updating_received_transaction_set";
--#
-- source: suite/rpl_gtid/t/rpl_load_file_empty_transaction.test:39
GRANT replication_applier ON *.* TO u1;
--#
-- source: suite/rpl_gtid/t/rpl_load_file_empty_transaction.test:40
GRANT session_variables_admin ON *.* TO u1;
--#
-- source: suite/rpl_gtid/t/rpl_load_file_empty_transaction.test:41
CHANGE REPLICATION SOURCE TO PRIVILEGE_CHECKS_USER='u1';
--#
-- source: suite/rpl_gtid/t/rpl_load_file_empty_transaction.test:48
SET @@SESSION.GTID_NEXT='AUTOMATIC';
--#
-- source: suite/rpl_gtid/t/rpl_load_file_empty_transaction.test:70
DROP USER 'u1';
--#
-- source: suite/rpl_gtid/t/rpl_log_info_repository_persistence_gtid_only.test:54
CALL mtr.add_suppression("Error writing source configuration.");
--#
-- source: suite/rpl_gtid/t/rpl_low_slave_net_time_out.test:22
CHANGE REPLICATION SOURCE TO SOURCE_HEARTBEAT_PERIOD=5;
--#
-- source: suite/rpl_gtid/t/rpl_low_slave_net_time_out.test:23
SET @save_old_replica_net_timeout=@@global.replica_net_timeout;
--#
-- source: suite/rpl_gtid/t/rpl_low_slave_net_time_out.test:41
CREATE TABLE t1(i INT) engine=innodb;
--#
-- source: suite/rpl_gtid/t/rpl_master_errors.test:9
call mtr.add_suppression(".* You need to use --log-bin to make .* work.");
--#
-- source: suite/rpl_gtid/t/rpl_master_errors.test:100
call mtr.add_suppression(".* Got fatal error 1236 from source when reading data from binary log");
--#
-- source: suite/rpl_gtid/t/rpl_mta_commit_order_gtid_update_nobinlog.test:73
CREATE TABLE source_writes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  pad VARCHAR(64)
) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_mta_commit_order_gtid_update_nobinlog.test:77
CREATE TABLE replica_writes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  pad VARCHAR(64)
) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_mta_commit_order_gtid_update_nobinlog.test:81
CREATE DATABASE checksum_test;
--#
-- source: suite/rpl_gtid/t/rpl_mta_commit_order_gtid_update_nobinlog.test:82
CREATE TABLE checksum_test.table_checksums (
  table_name VARCHAR(64) NOT NULL,
  chunk INT NOT NULL,
  row_count INT,
  row_crc VARCHAR(40),
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (table_name, chunk)
) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_mta_commit_order_gtid_update_nobinlog.test:152
DROP TABLE source_writes;
--#
-- source: suite/rpl_gtid/t/rpl_mta_commit_order_gtid_update_nobinlog.test:153
DROP TABLE replica_writes;
--#
-- source: suite/rpl_gtid/t/rpl_mta_commit_order_gtid_update_nobinlog.test:154
DROP DATABASE checksum_test;
--#
-- source: suite/rpl_gtid/t/rpl_mta_require_row_format_filters.test:84
CHANGE REPLICATION SOURCE TO REQUIRE_ROW_FORMAT = 1;
--#
-- source: suite/rpl_gtid/t/rpl_mta_require_row_format_filters.test:86
CALL mtr.add_suppression("The query does not comply with variable require_row_format restrictions");
--#
-- source: suite/rpl_gtid/t/rpl_mta_require_row_format_filters.test:95
CREATE TABLE test.t1 (c1 INT PRIMARY KEY);
--#
-- source: suite/rpl_gtid/t/rpl_mts_execute_partial_trx_with_auto_pos_off.test:26
CHANGE REPLICATION SOURCE to SOURCE_AUTO_POSITION=0;
--#
-- source: suite/rpl_gtid/t/rpl_mts_execute_partial_trx_with_auto_pos_on.test:30
CHANGE REPLICATION SOURCE to SOURCE_AUTO_POSITION=1;
--#
-- source: suite/rpl_gtid/t/rpl_mts_logical_clock_wrong_start_pos.test:23
call mtr.add_suppression("Either event.*is from an old source");
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_crash_nobinlog.test:69
SET @save_replica_parallel_workers= @@global.replica_parallel_workers;
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_crash_nobinlog.test:85
CREATE TABLE t1 (c1 INT PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_crash_nobinlog.test:86
CREATE TABLE t2 (c1 INT PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_crash_nobinlog.test:143
SET TIMESTAMP = 101;
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_crash_nobinlog.test:149
SET TIMESTAMP = 102;
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_crash_nobinlog.test:201
SET DEBUG_SYNC= "now WAIT_FOR reached_after_commit_order_thread_becomes_leader_100";
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_crash_nobinlog.test:223
SET DEBUG_SYNC= "now SIGNAL continue_after_commit_order_thread_becomes_leader_100";
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_crash_nobinlog.test:224
SET DEBUG_SYNC= "now WAIT_FOR reached_commit_order_leader_before_ha_flush_logs_100";
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_with_binlog.test:176
SET DEBUG_SYNC= "now WAIT_FOR reached_before_binlog_leader_wait_101";
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_with_binlog.test:205
SET DEBUG_SYNC= "now SIGNAL continue_before_binlog_leader_wait_101";
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_with_binlog.test:207
SET DEBUG_SYNC= "now WAIT_FOR reached_before_follower_wait_102";
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_with_binlog.test:210
SET DEBUG_SYNC= "now WAIT_FOR reached_before_commit_order_leader_waits_for_binlog_leader_100";
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_with_binlog.test:212
SET DEBUG_SYNC= "now WAIT_FOR reached_after_binlog_leader_wait_101";
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_with_binlog.test:222
SET DEBUG_SYNC= "now SIGNAL continue_after_binlog_leader_wait_101";
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_with_binlog.test:223
SET DEBUG_SYNC= "now SIGNAL continue_before_follower_wait_102";
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_with_binlog.test:224
SET DEBUG_SYNC= "now SIGNAL continue_before_commit_order_leader_waits_for_binlog_leader_100";
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_xa_rollback_error.test:124
XA START 'xa_test_xid2';
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_xa_rollback_error.test:126
XA END 'xa_test_xid2';
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_xa_rollback_error.test:127
XA PREPARE 'xa_test_xid2';
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_xa_rollback_error.test:128
XA COMMIT 'xa_test_xid2';
--#
-- source: suite/rpl_gtid/t/rpl_mts_until.test:17
CREATE TABLE db1.t1(c1 INT PRIMARY KEY, c2 CHAR(20));
--#
-- source: suite/rpl_gtid/t/rpl_mts_until.test:18
CREATE TABLE db2.t1(c1 INT PRIMARY KEY, c2 CHAR(20));
--#
-- source: suite/rpl_gtid/t/rpl_mts_until.test:19
CREATE TABLE db3.t1(c1 INT PRIMARY KEY, c2 CHAR(20));
--#
-- source: suite/rpl_gtid/t/rpl_mts_until.test:21
CREATE VIEW db1.v1 AS SELECT * FROM db1.t1 WHERE c1 <= 4;
--#
-- source: suite/rpl_gtid/t/rpl_mts_until.test:30
SET @saved_relay_log_purge = @@GLOBAL.relay_log_purge;
--#
-- source: suite/rpl_gtid/t/rpl_mts_xa_retry.test:48
INSERT INTO t1 SET a = 10, b = 11;
--#
-- source: suite/rpl_gtid/t/rpl_mts_xa_retry.test:52
INSERT INTO t1 SET a = 22, b = 22;
--#
-- source: suite/rpl_gtid/t/rpl_mts_xa_retry.test:54
INSERT INTO t1 SET a = 10, b = 1;
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_block_receiver.test:67
START REPLICA FOR CHANNEL 'channel_4';
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_mtr_includes.test:21
CALL mtr.add_suppression('Duplicate entry .* for key');
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_mtr_includes.test:23
CALL mtr.add_suppression('The replica coordinator and worker threads are stopped');
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_mtr_includes.test:115
START REPLICA SQL_THREAD FOR CHANNEL 'ch1';
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_mtr_includes.test:126
DELETE FROM t1 WHERE c1 = 4;
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_timestamps.test:39
CREATE TABLE db1.t1(a int);
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_timestamps.test:41
UPDATE db1.t1 SET a=2;
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_timestamps.test:42
DELETE FROM db1.t1 WHERE a=1;
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_timestamps.test:55
CREATE TABLE db2.t2(a int);
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_timestamps.test:56
INSERT INTO db2.t2 VALUES(1);
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_timestamps.test:57
UPDATE db2.t2 SET a=2;
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_timestamps.test:58
DELETE FROM db2.t2 WHERE a=1;
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_timestamps.test:59
DROP TABLE db2.t2;
--#
-- source: suite/rpl_gtid/t/rpl_mysqlbinlog_gtid_on.test:56
SET @@SESSION.AUTOCOMMIT= ON;
--#
-- source: suite/rpl_gtid/t/rpl_mysqlbinlog_gtid_on.test:83
INSERT INTO t1 VALUES (NULL)  ;
--#
-- source: suite/rpl_gtid/t/rpl_ps_worker_start_slave.test:30
call mtr.add_suppression(".*worker thread retried transaction 5 time.*");
--#
-- source: suite/rpl_gtid/t/rpl_ps_worker_start_slave.test:33
SET @saved_replica_parallel_workers= @@GLOBAL.replica_parallel_workers;
--#
-- source: suite/rpl_gtid/t/rpl_ps_worker_start_slave.test:40
CREATE TABLE t1 (a INT UNIQUE);
--#
-- source: suite/rpl_gtid/t/rpl_relay_log_space_limit_half_logged_transaction.test:38
CREATE TABLE t1 (c1 INT UNSIGNED PRIMARY KEY NOT NULL AUTO_INCREMENT, c2 LONGTEXT);
--#
-- source: suite/rpl_gtid/t/rpl_relay_log_space_limit_half_logged_transaction.test:52
INSERT INTO test.t1 (c2) VALUES (REPEAT('a', 1000000));
--#
-- source: suite/rpl_gtid/t/rpl_relay_log_space_limit_half_logged_transaction.test:53
INSERT INTO test.t1 (c2) VALUES (REPEAT('b', 1000000));
--#
-- source: suite/rpl_gtid/t/rpl_relay_log_space_limit_half_logged_transaction.test:82
INSERT INTO test.t1 (c2) VALUES (REPEAT('c', 1200000));
--#
-- source: suite/rpl_gtid/t/rpl_replica_invalid_time_zone.test:37
SET time_zone='UTC';
--#
-- source: suite/rpl_gtid/t/rpl_replica_invalid_time_zone.test:42
RENAME TABLE mysql.time_zone TO mysql.time_zone_bkup;
--#
-- source: suite/rpl_gtid/t/rpl_replica_invalid_time_zone.test:51
CREATE USER u1 IDENTIFIED BY 'Root@123';
--#
-- source: suite/rpl_gtid/t/rpl_replica_invalid_time_zone.test:56
call mtr.add_suppression("Replica SQL for channel '': ... The replica coordinator and worker threads are stopped.*");
--#
-- source: suite/rpl_gtid/t/rpl_replica_invalid_time_zone.test:57
call mtr.add_suppression("Replica SQL for channel '':.*failed executing transaction.*");
--#
-- source: suite/rpl_gtid/t/rpl_replica_invalid_time_zone.test:58
call mtr.add_suppression("Replica SQL for channel '': Error 'Table 'mysql.time_zone' doesn't exist' on query.*");
--#
-- source: suite/rpl_gtid/t/rpl_replica_invalid_time_zone.test:59
call mtr.add_suppression("Replica: Unknown or incorrect time zone: 'UTC'.*");
--#
-- source: suite/rpl_gtid/t/rpl_replica_invalid_time_zone.test:75
RENAME TABLE mysql.time_zone_bkup TO mysql.time_zone;
--#
-- source: suite/rpl_gtid/t/rpl_replica_start_errors.test:42
TRUNCATE mysql.slave_master_info;
--#
-- source: suite/rpl_gtid/t/rpl_replica_transaction_retry_with_non_standared_relay_log_name.test:42
CALL mtr.add_suppression('A replica with the same server_uuid/server_id as this replica has connected to the source.*');
--#
-- source: suite/rpl_gtid/t/rpl_replica_with_excessive_gtids.test:41
SET GTID_NEXT= '11111111-1111-1111-1111-111111111111:aa:1';
--#
-- source: suite/rpl_gtid/t/rpl_replica_with_excessive_gtids.test:43
SET GTID_NEXT= '11111111-1111-1111-1111-111111111111:bb:1';
--#
-- source: suite/rpl_gtid/t/rpl_replica_with_excessive_gtids.test:45
SET GTID_NEXT= 'AUTOMATIC:bb';
--#
-- source: suite/rpl_gtid/t/rpl_reset_master_kill.test:23
CALL mtr.add_suppression('The transaction owned GTID is already in the gtid_executed table, which is caused by an explicit modifying from user client.');
--#
-- source: suite/rpl_gtid/t/rpl_reset_master_kill.test:24
CREATE TABLE t1(c1 int);
--#
-- source: suite/rpl_gtid/t/rpl_reset_master_kill.test:36
SET DEBUG_SYNC='now SIGNAL kill_gtid_state_clear';
--#
-- source: suite/rpl_gtid/t/rpl_reset_slave_all_thread_safe.test:26
SET debug_sync = "begin_source_pos_wait SIGNAL wait_func_begin WAIT_FOR wait_func_continue";
--#
-- source: suite/rpl_gtid/t/rpl_rotate_gtid.test:70
START REPLICA SQL_THREAD UNTIL
  RELAY_LOG_FILE= 'slave-relay-bin.000003',
  RELAY_LOG_POS= 4;
--#
-- source: suite/rpl_gtid/t/rpl_sbm_previous_gtid_event.test:24
SET @saved_replica_transaction_retries=@@global.replica_transaction_retries;
--#
-- source: suite/rpl_gtid/t/rpl_semi_sync_observe_commit_only.test:44
CALL mtr.add_suppression("Read semi-sync reply magic number error.*");
--#
-- source: suite/rpl_gtid/t/rpl_semi_sync_observe_commit_only.test:45
CALL mtr.add_suppression("A message intended for a client cannot be sent there as no client-session is attached.*");
--#
-- source: suite/rpl_gtid/t/rpl_semi_sync_observe_commit_only.test:46
CALL mtr.add_suppression("Timeout waiting for reply of binlog.*");
--#
-- source: suite/rpl_gtid/t/rpl_semi_sync_observe_commit_only.test:52
CALL mtr.add_suppression("The replica coordinator and worker threads are stopped.*");
--#
-- source: suite/rpl_gtid/t/rpl_set_gtid_purge_on_sp.test:43
DROP PROCEDURE IF EXISTS set_gtid_purged_sp;
--#
-- source: suite/rpl_gtid/t/rpl_source_pos_wait_after_startup.test:34
Insert into t1 values(1);
--#
-- source: suite/rpl_gtid/t/rpl_source_pos_wait_with_gtid_only.test:114
CREATE TABLE query_result(res INT);
--#
-- source: suite/rpl_gtid/t/rpl_source_pos_wait_with_gtid_only.test:124
INSERT INTO t VALUES(3);
--#
-- source: suite/rpl_gtid/t/rpl_source_pos_wait_with_gtid_only.test:158
DROP TABLE query_result;
--#
-- source: suite/rpl_gtid/t/rpl_sql_delay_multi_source.test:98
UPDATE t2 SET a=2;
--#
-- source: suite/rpl_gtid/t/rpl_sql_delay_multi_source.test:124
CHANGE REPLICATION SOURCE TO SOURCE_DELAY= 0 For channel 'channel_1';
--#
-- source: suite/rpl_gtid/t/rpl_sql_delay_multi_source.test:125
CHANGE REPLICATION SOURCE TO SOURCE_DELAY= 0 For channel 'channel_3';
--#
-- source: suite/rpl_gtid/t/rpl_start_replica_until_pos_with_gtid_only.test:88
INSERT INTO t VALUES(4);
--#
-- source: suite/rpl_gtid/t/rpl_start_replica_until_pos_with_gtid_only.test:129
INSERT INTO t VALUES(6);
--#
-- source: suite/rpl_gtid/t/rpl_start_replica_until_pos_with_gtid_only.test:150
INSERT INTO t VALUES(7);
--#
-- source: suite/rpl_gtid/t/rpl_start_replica_until_pos_with_gtid_only.test:155
INSERT INTO t VALUES(8);
--#
-- source: suite/rpl_gtid/t/rpl_statement_create_drop_temporary_in_transaction.test:53
CREATE TEMPORARY TABLE temp1 (i INT);
--#
-- source: suite/rpl_gtid/t/rpl_statement_create_drop_temporary_in_transaction.test:125
CREATE PROCEDURE sp1 ()
BEGIN
  CREATE TEMPORARY TABLE temp1 (i INT);
END//
delimiter ;//

delimiter;
--#
-- source: suite/rpl_gtid/t/rpl_statement_create_drop_temporary_in_transaction.test:132
CREATE PROCEDURE sp2 ()
BEGIN
  DROP TEMPORARY TABLE temp1;
END//
delimiter ;//

delimiter;
--#
-- source: suite/rpl_gtid/t/rpl_statement_create_drop_temporary_in_transaction.test:139
CREATE PROCEDURE sp3 ()
BEGIN
  INSERT INTO t1 VALUES (9);
  CREATE TEMPORARY TABLE temp1 (i INT);
END//
delimiter ;//

delimiter;
--#
-- source: suite/rpl_gtid/t/rpl_stm_drop_temporary_table_in_function.test:30
CREATE FUNCTION create_temp_table() RETURNS INT DETERMINISTIC
BEGIN
CREATE TEMPORARY TABLE temp1 (i INT);
return 1;
END//
delimiter ;//

delimiter;
--#
-- source: suite/rpl_gtid/t/rpl_stop_on_rotate.test:61
SET DEBUG_SYNC= "now WAIT_FOR signal.reach_pos_4_rotate_event";
--#
-- source: suite/rpl_gtid/t/rpl_stop_on_rotate.test:72
SET DEBUG_SYNC= "now WAIT_FOR signal.stop_point_after_awake";
--#
-- source: suite/rpl_gtid/t/rpl_stop_on_rotate.test:75
SET DEBUG_SYNC= "now SIGNAL signal.rotate_event_continue";
--#
-- source: suite/rpl_gtid/t/rpl_sync_relay_log_info.test:73
CALL mtr.add_suppression('Duplicate entry');
--#
-- source: suite/rpl_gtid/t/rpl_sync_relay_log_info.test:79
SET @saved_sync_relay_log_info= @@GLOBAL.sync_relay_log_info;
--#
-- source: suite/rpl_gtid/t/rpl_tablespace.test:24
CREATE TABLE t1 (a INT PRIMARY KEY) ENGINE=INNODB;
--#
-- source: suite/rpl_gtid/t/rpl_tablespace.test:25
SET @saved_gtid_next= @@session.gtid_next;
--#
-- source: suite/rpl_gtid/t/rpl_tablespace.test:32
SET GTID_NEXT='aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:2';
--#
-- source: suite/rpl_gtid/t/rpl_tablespace.test:51
SET GTID_NEXT= @saved_gtid_next;
--#
-- source: suite/rpl_gtid/t/rpl_transaction_before_commit_failure.test:18
call mtr.add_suppression("Run function 'before_commit' in plugin");
--#
-- source: suite/rpl_gtid/t/rpl_transaction_before_commit_failure.test:24
SET gtid_next='aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:1';
--#
-- source: suite/rpl_gtid/t/rpl_transaction_before_commit_failure.test:32
SET gtid_next='automatic';
--#
-- source: suite/rpl_gtid/t/rpl_transaction_before_commit_failure.test:41
SET gtid_next='aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:2';
--#
-- source: suite/rpl_gtid/t/rpl_transaction_ctx_service.test:84
call mtr.add_suppression("Plugin replication_observers_example reported: 'Unable to update transaction context service on server, thread_id:.*");
--#
-- source: suite/rpl_gtid/t/rpl_transaction_ctx_service.test:192
INSERT t1 VALUES(3);
--#
-- source: suite/rpl_gtid/t/rpl_transaction_ctx_service.test:195
INSERT t1 VALUES(4);
--#
-- source: suite/rpl_gtid/t/rpl_verify_delay_time.test:28
CREATE TABLE t1 (a varchar(50));
--#
-- source: suite/rpl_gtid/t/rpl_wait_for_executed_gtid_set.test:137
CALL mtr.add_suppression('You need to use --log-bin to make --log-replica-updates work.');
--#
-- source: suite/rpl_gtid/t/rpl_wait_for_executed_gtid_set.test:140
CALL mtr.add_suppression('Unsafe statement written to the binary log using statement format since BINLOG_FORMAT = STATEMENT. Statement is unsafe because it uses a system function that may return a different value on the replica.');
--#
-- source: suite/rpl_gtid/t/rpl_wait_for_executed_gtid_set.test:150
CREATE TABLE dummy(a INT);
--#
-- source: suite/rpl_gtid/t/rpl_xa_commit_fail_preceding_trx.test:50
CALL mtr.add_suppression("Replica SQL for channel '': Worker 1 failed executing transaction .* handler error HA_ERR_FOUND_DUPP_KEY;.*");
--#
-- source: suite/rpl_gtid/t/rpl_xa_commit_fail_preceding_trx.test:51
CALL mtr.add_suppression("Replica SQL for channel '': ... The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.*");
--#
-- source: suite/rpl_gtid/t/rpl_xa_commit_fail_preceding_trx.test:52
CALL mtr.add_suppression("Replica SQL for channel '': Worker 2 failed executing transaction .* an error when replica-preserve-commit-order was enabled.*");
--#
-- source: suite/rpl_gtid/t/rpl_xa_commit_fail_preceding_trx.test:55
SET @@session.xa_detach_on_prepare = 1;
--#
-- source: suite/rpl_gtid/t/rpl_xa_commit_fail_preceding_trx.test:57
XA START 'T2';
--#
-- source: suite/rpl_gtid/t/rpl_xa_commit_fail_preceding_trx.test:59
XA END 'T2';
--#
-- source: suite/rpl_gtid/t/rpl_xa_commit_fail_preceding_trx.test:60
XA PREPARE 'T2';
--#
-- source: suite/rpl_gtid/t/rpl_xa_commit_fail_preceding_trx.test:147
SELECT count(*) = 2
    FROM performance_schema.threads
    WHERE PROCESSLIST_STATE="Waiting for preceding transaction to commit";
--#
-- source: suite/rpl_gtid/t/rpl_xa_commit_fail_preceding_trx.test:157
SET @@gtid_next = 'AUTOMATIC';
--#
-- source: suite/rpl_gtid/t/rpl_xa_prepare.test:51
CALL mtr.add_suppression("@@SESSION.GTID_NEXT cannot be set to ANONYMOUS when @@GLOBAL.GTID_MODE = ON");
--#
-- source: suite/rpl_gtid/t/rpl_xa_prepare.test:52
CALL mtr.add_suppression("When @@SESSION.GTID_NEXT is set to a GTID, you must explicitly set it to a different value after a COMMIT or ROLLBACK");
--#
-- source: suite/rpl_gtid/t/rpl_xa_prepare.test:53
CALL mtr.add_suppression("Cannot execute the current event group");
--#
-- source: suite/rpl_gtid/t/rpl_xa_prepare.test:117
CHANGE REPLICATION SOURCE TO RELAY_LOG_FILE='slave-relay-bin.000005', RELAY_LOG_POS=4;
--#
-- source: suite/rpl_gtid/t/rpl_xa_prepare.test:133
ALTER TABLE t1 engine=MyISAM;
--#
-- source: suite/rpl_gtid/t/rpl_xa_prepare.test:138
CHANGE REPLICATION SOURCE TO RELAY_LOG_FILE='slave-relay-bin.000004', RELAY_LOG_POS=4;
--#
-- source: suite/rpl_gtid/t/rpl_xa_prepare.test:146
ALTER TABLE t1 engine=Innodb;
--#
-- source: suite/rpl_gtid/t/utf8alias.test:14
CREATE TABLE t1(
  a CHAR(42) CHARACTER SET UTF8,
  b CHAR(42) CHARACTER SET UTF8
  GENERATED ALWAYS AS (regexp_like(a, _UTF8'^[a-z0-9-]+$')) VIRTUAL
  );
--#
-- source: suite/rpl_gtid/t/utf8alias.test:46
CREATE TABLE t2(
  a CHAR(42) CHARACTER SET UTF8,
  b CHAR(42) CHARACTER SET UTF8
  GENERATED ALWAYS AS (regexp_like(a, _UTF8'^[a-z0-9-]+$')) VIRTUAL
  );
--#
-- source: suite/rpl_ndb/t/rpl_ndb_compressed_binlog.test:24
CREATE TABLE t1 ( a int primary key, b varchar(32)) ENGINE = NDB;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_compressed_binlog.test:25
INSERT INTO t1 VALUES (1, "Row 1"), (2, "Row 2"), (3, "Row 3");
--#
-- source: suite/rpl_ndb/t/rpl_ndb_extra_col_master.test:19
set binlog_format='mixed';
--#
-- source: suite/rpl_ndb/t/rpl_ndb_extra_col_slave.test:10
CALL mtr.add_suppression("Replica: .*Duplicate column name");
--#
-- source: suite/rpl_ndb/t/rpl_ndb_extra_col_slave.test:22
call mtr.add_suppression("Replica: Can't find record in 't9' Error_code: 1032");
--#
-- source: suite/rpl_ndb/t/rpl_ndb_extra_col_slave.test:23
call mtr.add_suppression("Replica: Got error 120 during COMMIT Error_code: 1180");
--#
-- source: suite/rpl_ndb/t/rpl_ndb_gcol_write_row_event_consistency.test:75
INSERT INTO t (id, name) VALUES (1, "Scott Summers"), (2, "Ororo Munroe"), (3, "Remy LeBeau"), (4, "James Howlett"), (5, "Jean Grey");
--#
-- source: suite/rpl_ndb/t/rpl_ndb_gcol_write_row_event_consistency.test:76
SELECT CONCAT(welcome, ". Your ", description, ".") FROM t ORDER BY id;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_gcol_write_row_event_consistency.test:89
UPDATE t SET nick= "cycl0ps" WHERE id = 1;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_gcol_write_row_event_consistency.test:90
UPDATE t SET nick= "st0rm" WHERE id = 2;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_gcol_write_row_event_consistency.test:91
UPDATE t SET nick= "gamb1t" WHERE id = 3;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_gcol_write_row_event_consistency.test:92
UPDATE t SET nick= "l0gan" WHERE id = 4;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_gcol_write_row_event_consistency.test:93
UPDATE t SET nick= "f3nix" WHERE id = 5;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_gcol_write_row_event_consistency.test:108
INSERT INTO t (id, name, nick, state) VALUES (6, "Anna Marie", "r0gu3", 1), (7, "Alex Summers", "hav0k", 2), (8, "Warren Worthington", "ang3l", 1), (9, "Lorna Dane", "p0lar1s", 1);
--#
-- source: suite/rpl_ndb/t/rpl_ndb_multi_update2_innodb.test:18
UPDATE t1, (SELECT 3 as b) AS x SET t1.a = x.b;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_typeconv_all.test:13
set @saved_replica_type_conversions = @@global.replica_type_conversions;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_typeconv_all.test:14
CREATE TABLE type_conversions (
       TestNo INT AUTO_INCREMENT PRIMARY KEY,
       Source TEXT,
       Target TEXT,
       Flags TEXT,
       On_Master TEXT,
       On_Slave TEXT,
       Expected TEXT,
       Compare INT,
       Error TEXT);
--#
-- source: suite/rpl_ndb/t/rpl_ndb_typeconv_all.test:25
SELECT @@global.replica_type_conversions;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_typeconv_all.test:46
DROP TABLE type_conversions;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_typeconv_all.test:49
call mtr.add_suppression("Replica SQL.*Column 2 .* of table .test.t1. cannot be converted from type.* Error_code: MY-013146");
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:13
SHOW CREATE TABLE mysql.slave_relay_log_info;
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:14
ALTER TABLE mysql.slave_relay_log_info ENGINE= Innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:21
CREATE TABLE t_innodb (id INTEGER) engine= Innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:25
call mtr.add_suppression("Column count of mysql.slave_relay_log_info is wrong.");
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:26
call mtr.add_suppression("Error running query, replica SQL thread aborted.");
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:27
call mtr.add_suppression("Info table is not ready to be used.");
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:28
call mtr.add_suppression("Error writing source configuration.");
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:29
call mtr.add_suppression("Failed to flush connection metadata.");
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:30
call mtr.add_suppression(" Error while checking replication metadata.");
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:31
call mtr.add_suppression("Failed to create or recover replication info repository.");
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:32
call mtr.add_suppression("Error creating.*: Error checking repositories");
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:33
call mtr.add_suppression("Failed to create or recover replication info repositories.");
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:36
call mtr.add_suppression("Failed to initialize the connection metadata structure for channel ''");
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:37
call mtr.add_suppression("Replica SQL.*Relay log read failure: Could not parse relay log event entry.*");
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:38
call mtr.add_suppression("Replica SQL.*The replica coordinator and worker threads are stopped.*");
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:58
INSERT INTO t_innodb VALUES (1), (2), (3);
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:60
ALTER TABLE mysql.slave_relay_log_info DROP COLUMN Number_of_workers;
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:80
ALTER TABLE mysql.slave_relay_log_info ADD COLUMN Number_of_workers INTEGER UNSIGNED AFTER Sql_delay;
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:81
UPDATE mysql.slave_relay_log_info SET Number_of_workers= 0;
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:152
ALTER TABLE mysql.slave_master_info DROP COLUMN Enabled_auto_position;
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:174
ALTER TABLE mysql.slave_master_info ADD COLUMN Enabled_auto_position BOOLEAN NOT NULL COMMENT 'Indicates whether GTIDs will be used to retrieve events from the master.' AFTER Ssl_crlpath;
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:175
UPDATE mysql.slave_master_info SET Enabled_auto_position= 0;
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:234
ANALYZE TABLE mysql.slave_master_info, mysql.slave_relay_log_info;
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:235
CHECK TABLE mysql.slave_master_info, mysql.slave_relay_log_info EXTENDED;
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:240
OPTIMIZE TABLE mysql.slave_master_info, mysql.slave_relay_log_info;
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:241
REPAIR TABLE mysql.slave_master_info, mysql.slave_relay_log_info EXTENDED;
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:246
SHOW CREATE TABLE mysql.slave_master_info;
--#
-- source: suite/rpl_nogtid/t/rpl_applier_metrics_with_backlog.test:61
INSERT INTO t1 (a) VALUES(0);
--#
-- source: suite/rpl_nogtid/t/rpl_applier_metrics_with_backlog.test:62
INSERT INTO t2 (a) VALUES(0);
--#
-- source: suite/rpl_nogtid/t/rpl_apply_binlog_with_gtid_when_gtid_mode_off.test:51
call mtr.add_suppression("Replica.* @@SESSION.GTID_NEXT cannot be set to UUID:NUMBER when @@GLOBAL.GTID_MODE = OFF.");
--#
-- source: suite/rpl_nogtid/t/rpl_apply_binlog_with_gtid_when_gtid_mode_off.test:54
call mtr.add_suppression("Client requested source to start replication from position > file size");
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions.test:55
CALL mtr.add_suppression("Replica I/O for channel '': The replication receiver thread cannot start");
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions.test:56
CALL mtr.add_suppression("If you intend to use GTID_MODE = ON everywhere, change to ASSIGN_GTIDS_TO_ANONYMOUS_TRANSACTIONS = OFF");
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions.test:181
CHANGE REPLICATION SOURCE TO ASSIGN_GTIDS_TO_ANONYMOUS_TRANSACTIONS = LOCAL, SOURCE_AUTO_POSITION = 1;
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions.test:226
START REPLICA UNTIL SQL_BEFORE_GTIDS='332ceb83-f759-11ea-9e3a-5076afc0021b:1-5';
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions.test:257
CHANGE REPLICATION SOURCE TO ASSIGN_GTIDS_TO_ANONYMOUS_TRANSACTIONS = ON;
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions_clone.test:61
CHANGE REPLICATION SOURCE TO ASSIGN_GTIDS_TO_ANONYMOUS_TRANSACTIONS = LOCAL for channel 'channel_1';
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions_clone.test:190
CHANGE REPLICATION SOURCE TO ASSIGN_GTIDS_TO_ANONYMOUS_TRANSACTIONS = OFF for channel 'channel_1';
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions_clone.test:230
CALL mtr.add_suppression("Clone removing all user data for provisioning: Started");
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions_clone.test:231
CALL mtr.add_suppression("Clone removing all user data for provisioning: Finished");
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions_clone.test:232
CALL mtr.add_suppression("Recovery from source pos [0-9]+ and file [a-zA-Z-]+\.[0-9]+ for channel 'channel_1'*");
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions_clone.test:233
CALL mtr.add_suppression("Recovery from source pos [0-9]+ and file [a-zA-Z-]+\.[0-9]+ for channel 'channel_3'*");
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions_clone.test:234
CALL mtr.add_suppression("Applier metadata information for channel 'channel_1' was found after a clone operation. Relay log recovery*");
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions_clone.test:235
CALL mtr.add_suppression("Applier metadata information for channel 'channel_3' was found after a clone operation. Relay log recovery*");
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions_clone.test:238
CALL mtr.add_suppression("Error reading relay log configuration");
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions_concurrent_channels.test:58
CHANGE REPLICATION SOURCE TO ASSIGN_GTIDS_TO_ANONYMOUS_TRANSACTIONS = LOCAL FOR CHANNEL 'channel_1';
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions_concurrent_channels.test:59
CHANGE REPLICATION SOURCE TO ASSIGN_GTIDS_TO_ANONYMOUS_TRANSACTIONS = LOCAL FOR CHANNEL 'channel_2';
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions_concurrent_channels.test:112
CALL workload();
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions_concurrent_channels.test:128
SET @@session.sql_log_bin = 0;
  DROP PROCEDURE workload;
  DROP TABLE t;
  SET @@session.sql_log_bin = 1;
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions_concurrent_channels.test:142
CHANGE REPLICATION SOURCE TO ASSIGN_GTIDS_TO_ANONYMOUS_TRANSACTIONS = OFF FOR CHANNEL 'channel_1';
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions_concurrent_channels.test:143
CHANGE REPLICATION SOURCE TO ASSIGN_GTIDS_TO_ANONYMOUS_TRANSACTIONS = OFF FOR CHANNEL 'channel_2';
--#
-- source: suite/rpl_nogtid/t/rpl_async_conn_failover_gtid_auto_position_error.test:92
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION=1, SOURCE_CONNECTION_AUTO_FAILOVER=1;
--#
-- source: suite/rpl_nogtid/t/rpl_async_conn_failover_gtid_auto_position_error.test:122
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION=0, SOURCE_CONNECTION_AUTO_FAILOVER=0;
--#
-- source: suite/rpl_nogtid/t/rpl_auto_increment_bug33029.test:29
CALL mtr.add_suppression("Either event.*is from an old source");
--#
-- source: suite/rpl_nogtid/t/rpl_auto_increment_bug33029.test:34
SET @old_relay_log_purge= @@global.relay_log_purge;
--#
-- source: suite/rpl_nogtid/t/rpl_begin_commit_rollback.test:34
SET @@session.binlog_direct_non_transactional_updates= FALSE;
--#
-- source: suite/rpl_nogtid/t/rpl_begin_commit_rollback.test:36
CREATE DATABASE replicate_do_db;
--#
-- source: suite/rpl_nogtid/t/rpl_begin_commit_rollback.test:37
CREATE DATABASE binlog_ignore_db;
--#
-- source: suite/rpl_nogtid/t/rpl_begin_commit_rollback.test:39
USE replicate_do_db;
--#
-- source: suite/rpl_nogtid/t/rpl_begin_commit_rollback.test:41
CREATE TABLE replicate_do_db.t1 (a INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_nogtid/t/rpl_begin_commit_rollback.test:42
CREATE TABLE replicate_do_db.t2 (s CHAR(255)) ENGINE=MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_corruption.test:29
call mtr.add_suppression('Replica SQL.*Relay log read failure: Could not parse relay log event entry.* MY-013121');
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:214
CALL mtr.add_suppression("Unsafe statement written to the binary log using statement format since binlog_format = STATEMENT");
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:216
CALL mtr.add_suppression("Replica SQL for channel '': ... The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.*Error_code: MY-001756");
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:234
CREATE TABLE t_row (a VARCHAR(100)) ENGINE = INNODB;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:236
CREATE TABLE t_slave_stmt (a VARCHAR(100)) ENGINE = MYISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:237
CREATE TABLE t_autoinc (a INT KEY AUTO_INCREMENT) ENGINE = MYISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:238
CREATE TABLE t_double_autoinc (a INT KEY AUTO_INCREMENT) ENGINE = MYISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:243
CREATE DATABASE other;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:251
DROP TABLE t_slave_stmt;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:252
CREATE TABLE t_slave_stmt (a INT) ENGINE = EXAMPLE;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:260
BINLOG '
1gRVSg8BAAAAZgAAAGoAAAABAAQANS4xLjM2LWRlYnVnLWxvZwAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAADWBFVKEzgNAAgAEgAEBAQEEgAAUwAEGggAAAAICAgC
';
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:274
INSERT INTO t_stmt VALUES (1);
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:275
SELECT * FROM t_stmt  ;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:276
SELECT * FROM t_row  ;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:277
DROP TRIGGER trig_2;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:285
INSERT INTO t_slave_stmt VALUES (1);
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:293
SELECT * FROM t_slave_stmt  ;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:301
BINLOG '
1gRVShMBAAAALwAAAEABAAAAABcAAAAAAAAABHRlc3QABnRfc3RtdAABDwJkAAE=
1gRVShcBAAAAIAAAAGABAAAQABcAAAAAAAEAAf/+ATE=
';
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:318
SET @@session.binlog_format = MIXED;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:322
INSERT INTO t_stmt VALUES (UUID());
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:323
SELECT * FROM t_stmt;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:329
INSERT INTO t_double_autoinc SELECT CONCAT(UUID(), @@hostname, NULL) FROM mysql.general_log LIMIT 1;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:330
SELECT * FROM t_double_autoinc;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:347
INSERT INTO t_row VALUES (1);
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:351
USE other;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:352
INSERT INTO test.t_row VALUES (1);
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:356
DELETE FROM test.t_row;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:360
SET @@session.debug= '+d,no_innodb_binlog_errors';
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:369
SET @@session.debug= '';
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:376
BINLOG '
cNpVShMBAAAAKgAAADYBAAAAABcAAAAAAAAABHRlc3QAAXQAAQ8CZAAB
cNpVShcBAAAAIAAAAFYBAAAQABcAAAAAAAEAAf/+ATE=
';
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:398
INSERT INTO t VALUES (COALESCE(1, UUID()));
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:404
INSERT INTO test.t VALUES (COALESCE(1, UUID()));
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:431
DROP TRIGGER trig_autoinc;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:432
DROP TRIGGER trig_double_autoinc;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:433
DROP TABLE t, t_row, t_stmt, t_slave_stmt, t_autoinc, t_double_autoinc;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:434
DROP DATABASE other;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_gcommit_options.test:20
CREATE TABLE t (a INT NOT NULL, b VARCHAR(200), c TEXT, d DATETIME NOT NULL, e BIGINT NOT NULL, KEY(d,e)) ENGINE=InnoDB;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_gcommit_options.test:48
SELECT COUNT(a) FROM t;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_invalid_event.test:4
CREATE TABLE t1(c1 VARCHAR(10240)) ENGINE = INNODB;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_json.test:23
CREATE TABLE tab1 (json_col1 JSON);
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_json.test:24
INSERT INTO tab1 (json_col1) VALUES ('{"key": "value", "key2": [1, 2, 3]}');
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_json.test:25
SELECT json_col1 FROM tab1;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_json.test:29
UPDATE tab1 SET json_col1 = JSON_SET(json_col1, '$.key3', 'abc');
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_json.test:34
UPDATE tab1 SET json_col1 = NULL;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_json.test:39
UPDATE tab1 SET json_col1 = '[ 1, { "k" : "v" } ]' WHERE json_col1 IS NULL;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:57
SHOW CREATE EVENT db1.e_DB2;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:58
SHOW CREATE EVENT db1.e_MAXDB;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:59
SHOW CREATE EVENT db1.e_MSSQL;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:60
SHOW CREATE EVENT db1.e_MYSQL323;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:61
SHOW CREATE EVENT db1.e_MYSQL40;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:62
SHOW CREATE EVENT db1.e_NO_FIELD_OPTIONS;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:63
SHOW CREATE EVENT db1.e_NO_KEY_OPTIONS;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:64
SHOW CREATE EVENT db1.e_NO_TABLE_OPTIONS;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:65
SHOW CREATE EVENT db1.e_ORACLE;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:66
SHOW CREATE EVENT db1.e_POSTGRESQL;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:67
SHOW CREATE EVENT db1.e1;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:70
SHOW CREATE FUNCTION db1.f_DB2;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:71
SHOW CREATE FUNCTION db1.f_MAXDB;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:72
SHOW CREATE FUNCTION db1.f_MSSQL;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:73
SHOW CREATE FUNCTION db1.f_MYSQL323;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:74
SHOW CREATE FUNCTION db1.f_MYSQL40;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:75
SHOW CREATE FUNCTION db1.f_NO_FIELD_OPTIONS;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:76
SHOW CREATE FUNCTION db1.f_NO_KEY_OPTIONS;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:77
SHOW CREATE FUNCTION db1.f_NO_TABLE_OPTIONS;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:78
SHOW CREATE FUNCTION db1.f_ORACLE;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:79
SHOW CREATE FUNCTION db1.f_POSTGRESQL;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:80
SHOW CREATE FUNCTION db1.f1;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:82
SHOW CREATE PROCEDURE db1.p_DB2;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:83
SHOW CREATE PROCEDURE db1.p_MAXDB;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:84
SHOW CREATE PROCEDURE db1.p_MSSQL;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:85
SHOW CREATE PROCEDURE db1.p_MYSQL323;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:86
SHOW CREATE PROCEDURE db1.p_MYSQL40;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:87
SHOW CREATE PROCEDURE db1.p_NO_FIELD_OPTIONS;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:88
SHOW CREATE PROCEDURE db1.p_NO_KEY_OPTIONS;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:89
SHOW CREATE PROCEDURE db1.p_NO_TABLE_OPTIONS;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:90
SHOW CREATE PROCEDURE db1.p_ORACLE;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:91
SHOW CREATE PROCEDURE db1.p_POSTGRESQL;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:92
SHOW CREATE PROCEDURE db1.p1;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:94
SHOW CREATE TRIGGER db1.t_DB2;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:95
SHOW CREATE TRIGGER db1.t_MAXDB;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:96
SHOW CREATE TRIGGER db1.t_MSSQL;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:97
SHOW CREATE TRIGGER db1.t_MYSQL323;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:98
SHOW CREATE TRIGGER db1.t_MYSQL40;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:99
SHOW CREATE TRIGGER db1.t_NO_FIELD_OPTIONS;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:100
SHOW CREATE TRIGGER db1.t_NO_KEY_OPTIONS;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:101
SHOW CREATE TRIGGER db1.t_NO_TABLE_OPTIONS;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:102
SHOW CREATE TRIGGER db1.t_ORACLE;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:103
SHOW CREATE TRIGGER db1.t_POSTGRESQL;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_sql_mode.test:104
SHOW CREATE TRIGGER db1.t1;
--#
-- source: suite/rpl_nogtid/t/rpl_bug58546.test:21
CREATE TABLE t1 (c1 INT KEY, c2 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_nogtid/t/rpl_bug58546.test:39
UPDATE t1 SET c2 = 2 WHERE c1 = 1;
--#
-- source: suite/rpl_nogtid/t/rpl_bug58546.test:45
UPDATE t1 SET c2 = 3 WHERE c1 = 1;
--#
-- source: suite/rpl_nogtid/t/rpl_bug58546.test:64
SET DEBUG_SYNC= 'now SIGNAL signal.continue';
--#
-- source: suite/rpl_nogtid/t/rpl_change_master.test:113
CHANGE REPLICATION SOURCE TO SOURCE_USER = 'root', SOURCE_PASSWORD = '';
--#
-- source: suite/rpl_nogtid/t/rpl_change_master_relay_log_purge.test:59
CHANGE REPLICATION SOURCE TO SOURCE_DELAY= 20;
--#
-- source: suite/rpl_nogtid/t/rpl_checksum.test:131
set @@session.debug='+d,simulate_checksum_test_failure';
--#
-- source: suite/rpl_nogtid/t/rpl_checksum.test:134
set @@session.debug='-d,simulate_checksum_test_failure';
--#
-- source: suite/rpl_nogtid/t/rpl_checksum.test:201
create table t3 (a int, b char(5));
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:41
CREATE TABLE t2 (a INT NOT NULL AUTO_INCREMENT, b VARCHAR(100), c INT NOT NULL, PRIMARY KEY(a)) ENGINE=InnoDB;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:45
call mtr.add_suppression("Replica SQL: Coordinator thread of multi-threaded replica is exiting seeing a failed Worker to apply an event");
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:48
call mtr.add_suppression("Replica SQL.*Duplicate entry .6. for key t1.PRIMARY.* Error_code: MY-001062");
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:66
INSERT INTO t2(b,c) VALUES('A',1);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:68
INSERT INTO t2(b,c) VALUES('B',1);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:70
INSERT INTO t2(b,c) VALUES('C',1);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:72
INSERT INTO t2(b,c) VALUES('D',1);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:85
SELECT 'Master A',b,COUNT(*) FROM t2 WHERE c = 1 GROUP BY b ORDER BY b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:87
SELECT 'Master B',b,COUNT(*) FROM t2 WHERE c = 1 GROUP BY b ORDER BY b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:89
SELECT 'Master C',b,COUNT(*) FROM t2 WHERE c = 1 GROUP BY b ORDER BY b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:91
SELECT 'Master D',b,COUNT(*) FROM t2 WHERE c = 1 GROUP BY b ORDER BY b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:106
INSERT INTO t2(b,c) VALUES('A',2);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:108
INSERT INTO t2(b,c) VALUES('B',2);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:110
INSERT INTO t2(b,c) VALUES('C',2);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:112
INSERT INTO t2(b,c) VALUES('D',2);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:125
SELECT 'Master A',b,COUNT(*) FROM t2 WHERE c = 2 GROUP BY b ORDER BY b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:127
SELECT 'Master B',b,COUNT(*) FROM t2 WHERE c = 2 GROUP BY b ORDER BY b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:129
SELECT 'Master C',b,COUNT(*) FROM t2 WHERE c = 2 GROUP BY b ORDER BY b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:131
SELECT 'Master D',b,COUNT(*) FROM t2 WHERE c = 2 GROUP BY b ORDER BY b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:43
CREATE TABLE t1 (a INT NOT NULL AUTO_INCREMENT, b VARCHAR(100), c INT NOT NULL, PRIMARY KEY(a)) ENGINE=MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:51
call mtr.add_suppression("Replica SQL.*Duplicate entry .6. for key .t1.PRIMARY.* Error_code: MY-001062");
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:62
INSERT INTO t1(b,c) VALUES('A',1);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:64
INSERT INTO t1(b,c) VALUES('B',1);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:66
INSERT INTO t1(b,c) VALUES('C',1);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:68
INSERT INTO t1(b,c) VALUES('D',1);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:73
SELECT 'Master A',a,b FROM t1 WHERE c = 1 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:75
SELECT 'Master B',a,b FROM t1 WHERE c = 1 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:77
SELECT 'Master C',a,b FROM t1 WHERE c = 1 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:79
SELECT 'Master D',a,b FROM t1 WHERE c = 1 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:99
INSERT INTO t1 VALUES(6,'C',2);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:107
INSERT INTO t1(b,c) VALUES('B',2);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:119
INSERT INTO t1(b,c) VALUES('A',2);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:122
INSERT INTO t1(b,c) VALUES('D',2);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:135
SELECT 'Master A',a,b FROM t1 WHERE c = 2 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:137
SELECT 'Master B',a,b FROM t1 WHERE c = 2 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:139
SELECT 'Master C',a,b FROM t1 WHERE c = 2 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:141
SELECT 'Master D',a,b FROM t1 WHERE c = 2 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:180
INSERT INTO t1(b,c) VALUES('A',3);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:182
INSERT INTO t1(b,c) VALUES('B',3);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:184
INSERT INTO t1(b,c) VALUES('D',3);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:191
SELECT 'Master A',a,b FROM t1 WHERE c = 3 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:193
SELECT 'Master B',a,b FROM t1 WHERE c = 3 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:195
SELECT 'Master C',a,b FROM t1 WHERE c = 3 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:197
SELECT 'Master D',a,b FROM t1 WHERE c = 3 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:209
DELETE FROM t1 WHERE a = 6;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:232
SELECT 'Master A',a,b FROM t1 WHERE c IN (2,3) ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:234
SELECT 'Master B',a,b FROM t1 WHERE c IN (2,3) ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:236
SELECT 'Master C',a,b FROM t1 WHERE c IN (2,3) ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:238
SELECT 'Master D',a,b FROM t1 WHERE c IN (2,3) ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:244
INSERT INTO t1(b,c) VALUES('A',4);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:246
INSERT INTO t1(b,c) VALUES('B',4);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:248
INSERT INTO t1(b,c) VALUES('C',4);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:250
INSERT INTO t1(b,c) VALUES('D',4);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:256
SELECT 'Master A',a,b FROM t1 WHERE c = 4 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:258
SELECT 'Master B',a,b FROM t1 WHERE c = 4 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:260
SELECT 'Master C',a,b FROM t1 WHERE c = 4 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:262
SELECT 'Master D',a,b FROM t1 WHERE c = 4 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_concurrency_error.test:34
CREATE TABLE t (i INT, PRIMARY KEY(i), f CHAR(8)) engine = Innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_concurrency_error.test:35
CREATE TABLE n (d DATETIME, f CHAR(32)) engine = MyIsam;
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:37
CREATE DATABASE IF NOT EXISTS mysqltest;
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:39
CREATE TABLE IF NOT EXISTS t(c1 int);
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:40
CREATE TABLE IF NOT EXISTS t1 LIKE t;
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:41
CREATE TABLE IF NOT EXISTS t2 SELECT * FROM t;
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:42
CREATE EVENT IF NOT EXISTS e 
ON SCHEDULE AT CURRENT_TIMESTAMP + INTERVAL 1 HOUR 
DO SELECT now();
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:65
SHOW TABLES in mysqltest;
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:68
SHOW EVENTS in mysqltest;
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:93
CREATE TABLE t3(c1 INTEGER);
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:94
INSERT INTO t3 VALUES(33);
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:97
CREATE TEMPORARY TABLE t2(c1 INTEGER);
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:168
CREATE VIEW v1 AS SELECT 1 as a;
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:170
CREATE TABLE IF NOT EXISTS v1 SELECT 2 as a;
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:185
CREATE TEMPORARY TABLE t1 (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:186
CREATE TABLE IF NOT EXISTS t2 LIKE t1;
--#
-- source: suite/rpl_nogtid/t/rpl_create_tmp_table_if_not_exists.test:32
CREATE TEMPORARY TABLE IF NOT EXISTS tmp(c1 int);
--#
-- source: suite/rpl_nogtid/t/rpl_create_tmp_table_if_not_exists.test:34
CREATE TEMPORARY TABLE IF NOT EXISTS tmp1 LIKE tmp;
--#
-- source: suite/rpl_nogtid/t/rpl_create_tmp_table_if_not_exists.test:36
CREATE TEMPORARY TABLE IF NOT EXISTS tmp2 SELECT * FROM tmp;
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:12
call mtr.add_suppression("REVOKE/GRANT failed while storing routine level "
                         "grants in the privilege tables. An incident event "
                         "has been written to the binary log which will "
                         "stop the slaves.");
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:16
delete from mysql.user where user=_binary'rpl_do_grant';
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:17
delete from mysql.db where user=_binary'rpl_do_grant';
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:28
create user rpl_do_grant@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:29
grant select on *.* to rpl_do_grant@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:30
grant drop on test.* to rpl_do_grant@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:32
show grants for rpl_do_grant@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:38
select authentication_string<>_binary'' from mysql.user where user=_binary'rpl_do_grant';
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:44
update mysql.user set authentication_string='' where user='rpl_do_grant';
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:46
select authentication_string<>'' from mysql.user where user='rpl_do_grant';
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:47
set sql_mode='ANSI_QUOTES';
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:79
show grants for rpl_do_grant2@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:86
rename user rpl_do_grant@localhost to rpl_do_grant2@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:92
grant DELETE,INSERT on mysqltest1.* to rpl_do_grant2@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:98
revoke DELETE on mysqltest1.* from rpl_do_grant2@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:104
revoke all privileges, grant option from rpl_do_grant2@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:110
drop user rpl_do_grant2@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:124
call mtr.add_suppression("Replica: Operation DROP USER failed for 'create_rout_db'@'localhost' Error_code: 1396");
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:129
DROP DATABASE IF EXISTS bug42217_db;
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:131
CREATE DATABASE  bug42217_db;
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:133
CREATE USER 'create_rout_db'@'localhost' IDENTIFIED BY 'create_rout_db';
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:134
GRANT CREATE ROUTINE ON bug42217_db.* TO 'create_rout_db'@'localhost'
  WITH GRANT OPTION;
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:146
USE bug42217_db;
--#
-- source: suite/rpl_nogtid/t/rpl_fde_write.test:53
CALL mtr.add_suppression("Got fatal error 1236 from source when reading data from binary log:");
--#
-- source: suite/rpl_nogtid/t/rpl_filter_dbs_dynamic.test:11
CHANGE REPLICATION FILTER replicate_do_db=(db1);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_dbs_dynamic.test:13
CHANGE REPLICATION FILTER replicate_ignore_db=(db2);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_dbs_dynamic.test:55
SHOW DATABASES LIKE 'db%';
--#
-- source: suite/rpl_nogtid/t/rpl_filter_dbs_dynamic.test:56
SHOW TABLES IN db1 LIKE 't%';
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:67
CREATE TABLE t1 (id int, a int);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:68
CREATE TABLE t2 (id int, b int);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:69
CREATE TABLE t3 (id int, c int);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:72
CREATE TABLE t4 (id int, d int);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:73
CREATE TABLE t5 (id int, e int);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:74
CREATE TABLE t6 (id int, f int);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:77
CREATE TABLE t7 (id int, g int);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:78
CREATE TABLE t8 (id int, h int);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:79
CREATE TABLE t9 (id int, i int);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:82
INSERT INTO t2 VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:83
INSERT INTO t3 VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:85
INSERT INTO t4 VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:86
INSERT INTO t5 VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:87
INSERT INTO t6 VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:89
INSERT INTO t7 VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:90
INSERT INTO t8 VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:91
INSERT INTO t9 VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:105
UPDATE t7 LEFT JOIN t4 ON (t4.id=t7.id) SET d=0, g=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:106
UPDATE t7 LEFT JOIN (t4, t5, t6) ON (t7.id=t4.id and t7.id=t5.id and t7.id=t6.id) SET d=0, e=0, f=0, g=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:107
UPDATE t4 LEFT JOIN (t7, t8, t9) ON (t4.id=t7.id and t4.id=t8.id and t4.id=t9.id) SET d=0, g=0, h=0, i=0 where t4.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:108
UPDATE t7 LEFT JOIN (t8, t9) ON (t7.id=t8.id and t7.id=t9.id) SET g=0, h=0, i=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:114
UPDATE t1 LEFT JOIN t4 ON (t1.id=t4.id) SET d=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:115
UPDATE t1 LEFT JOIN t7 ON (t1.id=t7.id) SET g=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:116
UPDATE t1 LEFT JOIN (t4, t5, t6) ON (t1.id=t4.id and t1.id=t5.id and t1.id=t6.id) SET d=0, e=0, f=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:117
UPDATE t1 LEFT JOIN (t4, t5, t8) ON (t1.id=t4.id and t1.id=t5.id and t1.id=t8.id) SET d=0, e=0, h=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:118
UPDATE t1 LEFT JOIN (t7, t8, t5) ON (t1.id=t7.id and t1.id=t8.id and t1.id=t5.id) SET g=0, h=0, e=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:119
UPDATE t1 LEFT JOIN (t2, t3, t5) ON (t1.id=t2.id and t1.id=t3.id and t1.id=t5.id) SET e=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:125
UPDATE t4 LEFT JOIN t1 ON (t1.id=t4.id) SET a=0, d=0 where t4.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:126
UPDATE t4 LEFT JOIN (t1, t7) ON (t4.id=t1.id and t7.id=t4.id) SET a = 0, d=0, g=0 where t4.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:127
UPDATE t4 LEFT JOIN (t1, t2, t3) ON (t1.id=t4.id and t2.id=t4.id and t3.id=t4.id) SET a=0, b=0, c=0, d=0 where t4.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:128
UPDATE t4 LEFT JOIN (t1, t2, t5) ON (t1.id=t4.id and t2.id=t4.id and t5.id=t4.id) SET a=0, b=0, e=0, d=0 where t4.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:129
UPDATE t4 LEFT JOIN (t1, t6, t7) ON (t4.id=t1.id and t4.id=t6.id and t4.id=t7.id) SET a=0, d=0, f=0, g=0 where t4.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:130
UPDATE t7 LEFT JOIN (t4, t1, t2) ON (t7.id=t4.id and t7.id=t1.id and t7.id=t2.id) SET a=0, b=0, d=0, g=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:131
UPDATE t7 LEFT JOIN (t8, t4, t1) ON (t7.id=t8.id and t7.id=t4.id and t7.id=t1.id) SET a=0, d=0, g=0, h=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:138
call mtr.add_suppression("Replica SQL.*Error .Table .test.t[47]. doesn.t exist. on query.* Error_code: MY-001146");
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:149
UPDATE t1 LEFT JOIN t4 ON (t1.id=t4.id) SET a=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:152
UPDATE t1 LEFT JOIN (t4, t7) ON (t1.id=t4.id and t1.id=t7.id) SET a=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:155
UPDATE t1 LEFT JOIN (t2, t4, t7) ON (t1.id=t2.id and t1.id=t4.id and t1.id=t7.id) SET a=0, b=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:158
UPDATE t1 LEFT JOIN (t2, t3, t7) ON (t1.id=t2.id and t1.id=t3.id and t1.id=t7.id) SET a=0, b=0, c=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:165
UPDATE t1 LEFT JOIN t7 ON (t1.id=t7.id) SET a=0, g=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:168
UPDATE t7 LEFT JOIN t1 ON (t1.id=t7.id) SET a=0, g=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:171
UPDATE t1 LEFT JOIN (t4, t5, t7) ON (t1.id=t4.id and t1.id=t5.id and t1.id=t7.id) SET a=0, g=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:174
UPDATE t1 LEFT JOIN (t4, t7, t8) ON (t1.id=t4.id and t1.id=t7.id and t1.id=t8.id) SET a=0, g=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:177
UPDATE t1 LEFT JOIN (t7, t8, t9) ON (t1.id=t7.id and t1.id=t8.id and t1.id=t9.id) SET a=0, g=0, h=0, i=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:180
UPDATE t7 LEFT JOIN (t1, t2, t3) ON (t7.id=t1.id and t7.id=t2.id and t7.id=t3.id) SET g=0, a=0, b=0, c=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:183
UPDATE t7 LEFT JOIN (t4, t5, t3) ON (t7.id=t4.id and t7.id=t5.id and t7.id=t3.id) SET g=0, c=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:186
UPDATE t7 LEFT JOIN (t8, t9, t3) ON (t7.id=t8.id and t7.id=t9.id and t7.id=t3.id) SET g=0, h=0, i=0, c=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:192
UPDATE t1 LEFT JOIN t4 ON (t1.id=t4.id) SET a=0, d=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:195
UPDATE t1 LEFT JOIN (t4, t5, t6) ON (t1.id=t4.id and t1.id=t5.id and t1.id=t6.id) SET a=0, d=0, e=0, f=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:198
UPDATE t4 LEFT JOIN (t1, t5, t6) ON (t4.id=t1.id and t4.id=t5.id and t4.id=t6.id) SET a=0, e=0, f=0 where t4.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:201
UPDATE t7 LEFT JOIN (t1, t4, t2) ON (t7.id=t1.id and t7.id=t4.id and t7.id=t2.id) SET a=0, b=0, d=0, g=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:215
CREATE TABLE test.t5 (a INT AUTO_INCREMENT PRIMARY KEY, b DECIMAL(20,20), c INT);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:223
CREATE TABLE test.t_slave (a INT AUTO_INCREMENT PRIMARY KEY, b DECIMAL(20,20), c INT);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:224
CREATE TRIGGER t1_update AFTER UPDATE ON test.t1 FOR EACH ROW
                               INSERT INTO test.t_slave VALUES(NULL, RAND(), @c);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:228
SET INSERT_ID=2;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:229
SET @c=2;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:230
SET @@rand_seed1=10000000, @@rand_seed2=1000000;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:231
INSERT INTO t5 VALUES (NULL, RAND(), @c);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:232
SELECT b into @b FROM test.t5;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:234
UPDATE test.t1 SET a=2;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:239
SELECT a AS 'ONE' into @a FROM test.t_slave;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:240
SELECT c AS 'NULL' into @c FROM test.t_slave;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:248
SELECT * FROM test.t_slave;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:252
SELECT b into @b FROM test.t_slave;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:261
drop table test.t5;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:265
drop table test.t_slave;
--#
-- source: suite/rpl_nogtid/t/rpl_gipk_cross_version_schema_changes.test:49
CREATE TABLE t1 (c1 BIGINT, c2 TEXT);
--#
-- source: suite/rpl_nogtid/t/rpl_gipk_cross_version_schema_changes.test:161
Replica SQL for channel .*: Worker .* failed executing transaction .* at .* end_log_pos .* Failed to apply row event with 1 columns,
Replica SQL for channel .*: Worker .* failed executing transaction .* at .* end_log_pos .* Failed to apply row event with 4 columns
Replica SQL for channel .*: Worker .* failed executing transaction .* at .* end_log_pos .* Column 3 .* of table 'test.t1' cannot be converted from type
The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state
Replica SQL for channel .*: Failed to apply row event with 1 columns, originating from a server of version 8.0.28
Replica SQL for channel .*: Failed to apply row event with 4 columns, originating from a server of version unknown
Replica SQL for channel .*: Column 3 .* of table 'test.t1' cannot be converted from type
;
--#
-- source: suite/rpl_nogtid/t/rpl_grant.test:12
CREATE USER dummy1@localhost, dummy2@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_grant.test:14
SELECT user, host FROM mysql.user WHERE user like 'dummy%';
--#
-- source: suite/rpl_nogtid/t/rpl_grant.test:15
SELECT COUNT(*) FROM mysql.user WHERE user like 'dummy%';
--#
-- source: suite/rpl_nogtid/t/rpl_grant.test:18
SELECT user,host FROM mysql.user WHERE user like 'dummy%';
--#
-- source: suite/rpl_nogtid/t/rpl_grant.test:26
DROP USER nonexisting@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_grant.test:30
DROP USER nonexisting@localhost, dummy@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_grant.test:33
DROP USER dummy@localhost, dummy1@localhost, dummy2@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_grant.test:60
CREATE TABLE t1 ( c1 INT, c2 INT, c3 INT );
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:49
call mtr.add_suppression("Replica I/O for channel '': The replication receiver thread cannot start");
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:50
call mtr.add_suppression("Replica I/O for channel '': The replica IO thread stops");
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:51
call mtr.add_suppression("Replica I/O for channel '': Got fatal error 1236 from source when reading data from binary log: 'Cannot replicate GTID-transaction when @@GLOBAL.GTID_MODE = OFF");
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:52
call mtr.add_suppression("Replica I/O for channel '': Cannot replicate GTID-transaction when @@GLOBAL.GTID_MODE = OFF");
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:53
call mtr.add_suppression("GTID_LOG_EVENT, GTID_TAGGED_LOG_EVENT or ANONYMOUS_GTID_LOG_EVENT is not expected in an event stream after a GTID_LOG_EVENT, GTID_TAGGED_LOG_EVENT or an ANONYMOUS_GTID_LOG_EVENT.");
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:54
call mtr.add_suppression("An unexpected event sequence was detected by the IO thread while queuing the event received from source");
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:55
call mtr.add_suppression("Detected misconfiguration: replication channel '' was configured with AUTO_POSITION = 1, but the server was started with --gtid-mode=off.");
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:57
call mtr.add_suppression("Got fatal error 1236 from source when reading data from binary log: 'Cannot replicate anonymous transaction when @@GLOBAL.GTID_MODE = ON");
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:58
call mtr.add_suppression("Replica I/O for channel '': Cannot replicate anonymous transaction when @@GLOBAL.GTID_MODE = ON");
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:59
call mtr.add_suppression("Replica I/O for channel '': Cannot replicate anonymous transaction when AUTO_POSITION = 1");
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:60
call mtr.add_suppression("Got fatal error 1236 from source when reading data from binary log: 'Cannot replicate anonymous transaction when AUTO_POSITION = 1,");
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:61
call mtr.add_suppression("Replica I/O for channel '': The source uses an unknown GTID_MODE 'on_something'. Treating it as 'ON'.");
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:62
call mtr.add_suppression("Replica I/O for channel '': The source uses an unknown GTID_MODE 'off_something'. Treating it as 'OFF'.");
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:63
call mtr.add_suppression("Could not open .* for logging.*. Turning logging off for the whole duration of the MySQL server process.");
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:448
INSERT INTO t5 VALUES(2);
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:529
CREATE TABLE t6(a int);
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:538
INSERT INTO t6 VALUES(2);
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:600
call mtr.add_suppression("Could not open * for logging");
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:631
SET GTID_NEXT='ANONYMOUS';
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:632
CREATE TABLE t7(a int);
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:640
INSERT INTO t7 values (1);
--#
-- source: suite/rpl_nogtid/t/rpl_heartbeat_ssl.test:51
CHANGE REPLICATION SOURCE TO 
    SOURCE_SSL_CA='',
    SOURCE_SSL_CERT='',
    SOURCE_SSL_KEY='';
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:20
CREATE TABLE test.t4 (a int);
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:24
UPDATE test.t4 NATURAL JOIN test.t1 SET t1.a=5;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:48
create table test.t4(a int);
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:50
CREATE USER mysqltest1@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:52
GRANT SELECT ON test.t1 TO mysqltest1@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:55
CREATE USER mysqltest2@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:56
GRANT INSERT ON test.t4 TO mysqltest2@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:57
GRANT select, update, insert, references on t1
  to mysqltest2@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:61
CREATE USER mysqltest3@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:62
GRANT SELECT ON test.* TO mysqltest3@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:63
GRANT INSERT ON test.t4 TO mysqltest3@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:64
GRANT select(a), update(a), insert(a), references(a) on t4
  to mysqltest3@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:68
create database mysqltest2;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:69
create table mysqltest2.t2 (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:71
CREATE USER mysqltest4@localhost IDENTIFIED BY 'pass';
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:72
GRANT SELECT ON mysqltest2.t2 TO mysqltest4@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:75
insert ignore into mysql.user (user, host) values ("mysqltest5", "somehost");
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:78
CREATE USER mysqltest6@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:79
GRANT SELECT ON *.* TO mysqltest6@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:80
GRANT INSERT ON *.* TO mysqltest6@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:81
GRANT INSERT ON test.* TO mysqltest6@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:82
GRANT INSERT ON test.t1 TO mysqltest6@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:85
show grants for mysqltest1@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:87
show grants for mysqltest2@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:89
show grants for mysqltest3@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:91
show grants for mysqltest4@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:93
show grants for mysqltest6@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:96
show grants for mysqltest5@somehost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:115
REVOKE SELECT ON test.t1 FROM mysqltest1@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:116
REVOKE SELECT ON mysqltest2.t2 FROM mysqltest4@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:117
REVOKE select(a) on t4
 from mysqltest3@localhost;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:139
call mtr.add_suppression("Replica SQL.*Could not execute Delete_rows event on table mysql.* Error_code: 1032");
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:142
drop table t1, mysqltest2.t2;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:145
delete from mysql.user where user like "mysqltest%";
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:146
delete from mysql.db where user like "mysqltest%";
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:151
delete from mysql.columns_priv where user like "mysqltest%";
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:158
delete from mysql.tables_priv where user like "mysqltest%";
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:173
CREATE TABLE t5 (
 word varchar(50) COLLATE utf8mb3_unicode_ci NOT NULL default ''
) DEFAULT CHARSET=utf8mb3 COLLATE utf8mb3_unicode_ci;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:176
SET @@session.character_set_client=33,@@session.collation_connection=192;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:177
CREATE TEMPORARY TABLE tmptbl504451f4258$1 (id INT NOT NULL) ENGINE=MEMORY;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:179
SELECT HEX(word) FROM t5;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:185
SELECT * FROM tmptbl504451f4258$1;
--#
-- source: suite/rpl_nogtid/t/rpl_insert_priv_check_partial_revoke.test:43
SET @@session.sql_log_bin = OFF;
--#
-- source: suite/rpl_nogtid/t/rpl_insert_priv_check_partial_revoke.test:44
CREATE TABLE t(c INT);
--#
-- source: suite/rpl_nogtid/t/rpl_insert_priv_check_partial_revoke.test:45
SET @@session.sql_log_bin = ON;
--#
-- source: suite/rpl_nogtid/t/rpl_insert_priv_check_partial_revoke.test:55
CALL mtr.add_suppression(".*command denied to user.");
--#
-- source: suite/rpl_nogtid/t/rpl_insert_priv_check_partial_revoke.test:78
REVOKE INSERT ON *.* FROM 'u1'@'localhost';
--#
-- source: suite/rpl_nogtid/t/rpl_invoked_features.test:30
DROP VIEW IF EXISTS v11;
--#
-- source: suite/rpl_nogtid/t/rpl_invoked_features.test:31
DROP TABLE IF EXISTS t11,t12,t13;
--#
-- source: suite/rpl_nogtid/t/rpl_invoked_features.test:32
DROP PROCEDURE IF EXISTS p11;
--#
-- source: suite/rpl_nogtid/t/rpl_invoked_features.test:35
DROP EVENT IF EXISTS e11;
--#
-- source: suite/rpl_nogtid/t/rpl_invoked_features_myisam.test:48
INSERT INTO t1 VALUES (1,1,'1');
--#
-- source: suite/rpl_nogtid/t/rpl_invoked_features_myisam.test:50
INSERT INTO t1 VALUES (2,2,UUID());
--#
-- source: suite/rpl_nogtid/t/rpl_invoked_features_myisam.test:53
INSERT INTO t2 VALUES (1,1,'1');
--#
-- source: suite/rpl_nogtid/t/rpl_invoked_features_myisam.test:55
INSERT INTO t2 VALUES (2,2,UUID());
--#
-- source: suite/rpl_nogtid/t/rpl_load_query_priv_check.test:69
SET @@SESSION.sql_log_bin = OFF;
--#
-- source: suite/rpl_nogtid/t/rpl_load_query_priv_check.test:71
SET @@SESSION.sql_log_bin = ON;
--#
-- source: suite/rpl_nogtid/t/rpl_load_query_priv_check.test:79
CALL mtr.add_suppression("The PRIVILEGE_CHECKS_USER for channel '' would need FILE");
--#
-- source: suite/rpl_nogtid/t/rpl_load_query_priv_check.test:81
CREATE TABLE t1(word CHAR(20) NOT NULL);
--#
-- source: suite/rpl_nogtid/t/rpl_load_query_priv_check.test:104
SET DEBUG_SYNC= "now WAIT_FOR skipped_the_priv_check_in_begin_load";
--#
-- source: suite/rpl_nogtid/t/rpl_load_query_priv_check.test:130
CREATE TABLE t1 (c1 INT NOT NULL, PRIMARY KEY (c1)) ENGINE = MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_load_query_priv_check.test:172
SET DEBUG_SYNC = "now WAIT_FOR skipped_the_priv_check_in_begin_load";
--#
-- source: suite/rpl_nogtid/t/rpl_loaddata_fatal.test:19
call mtr.add_suppression("Replica SQL.*Fatal error: Not enough memory, Error_code: MY-013117");
--#
-- source: suite/rpl_nogtid/t/rpl_loaddatalocal.test:75
SET sql_mode='ignore_space';
--#
-- source: suite/rpl_nogtid/t/rpl_loaddatalocal.test:107
SELECT @@SESSION.sql_mode INTO @old_mode;
--#
-- source: suite/rpl_nogtid/t/rpl_loaddatalocal.test:148
SET sql_mode='PIPES_AS_CONCAT,ANSI_QUOTES,STRICT_TRANS_TABLES,STRICT_ALL_TABLES,TRADITIONAL';
--#
-- source: suite/rpl_nogtid/t/rpl_loaddatalocal.test:171
SELECT 'Master', COUNT(*) FROM t1;
--#
-- source: suite/rpl_nogtid/t/rpl_loaddatalocal.test:175
SELECT 'Slave', COUNT(*) FROM t1;
--#
-- source: suite/rpl_nogtid/t/rpl_loaddatalocal.test:185
SET SESSION sql_mode=@old_mode;
--#
-- source: suite/rpl_nogtid/t/rpl_loaddatalocal.test:202
CREATE TABLE t2(f1 INT, f2 TIMESTAMP);
--#
-- source: suite/rpl_nogtid/t/rpl_loaddatalocal.test:204
INSERT INTO t2 VALUES(1, '2011-03-22 21:01:28');
--#
-- source: suite/rpl_nogtid/t/rpl_loaddatalocal.test:205
INSERT INTO t2 VALUES(2, '2011-03-21 21:01:28');
--#
-- source: suite/rpl_nogtid/t/rpl_loaddatalocal.test:206
INSERT INTO t2 VALUES(3, '2011-03-20 21:01:28');
--#
-- source: suite/rpl_nogtid/t/rpl_loaddatalocal.test:210
CREATE VIEW v1 AS SELECT * FROM t2
  WHERE f1 IN (SELECT f1 FROM t3 WHERE (t3.f2 IS NULL));
--#
-- source: suite/rpl_nogtid/t/rpl_log_pos.test:15
call mtr.add_suppression ("Replica I/O for channel '': Got fatal error 1236 from source when reading data from binary");
--#
-- source: suite/rpl_nogtid/t/rpl_log_pos.test:21
CHANGE REPLICATION SOURCE to SOURCE_LOG_POS=75;
--#
-- source: suite/rpl_nogtid/t/rpl_log_pos.test:34
create table if not exists t1 (n int);
--#
-- source: suite/rpl_nogtid/t/rpl_log_pos.test:44
select * from t1 ORDER BY n;
--#
-- source: suite/rpl_nogtid/t/rpl_manual_change_index_file.test:61
call mtr.add_suppression('Got fatal error 1236 from source when reading data from binary log: .*could not find next log');
--#
-- source: suite/rpl_nogtid/t/rpl_manual_change_index_file.test:96
CREATE TABLE t3(c1 INT);
--#
-- source: suite/rpl_nogtid/t/rpl_manual_change_index_file.test:98
CREATE TABLE t4(c1 INT);
--#
-- source: suite/rpl_nogtid/t/rpl_manual_change_index_file.test:122
call mtr.add_suppression("Got fatal error 1236 from source when reading data from binary log:");
--#
-- source: suite/rpl_nogtid/t/rpl_manual_change_index_file.test:129
CREATE TABLE t2(c1 int);
--#
-- source: suite/rpl_nogtid/t/rpl_manual_change_index_file.test:143
CHANGE REPLICATION SOURCE TO SOURCE_HOST='127.0.0.1', SOURCE_LOG_FILE='master-bin.000001';
--#
-- source: suite/rpl_nogtid/t/rpl_manual_change_index_file.test:158
CHANGE REPLICATION SOURCE TO SOURCE_HOST='127.0.0.1', SOURCE_LOG_FILE='master-bin.000002';
--#
-- source: suite/rpl_nogtid/t/rpl_misc_functions.test:10
create table t1(id int, i int, r1 int, r2 int, p varchar(100));
--#
-- source: suite/rpl_nogtid/t/rpl_misc_functions.test:11
insert into t1 values(1, connection_id(), 0, 0, "");
--#
-- source: suite/rpl_nogtid/t/rpl_misc_functions.test:14
insert into t1 values(2, 0, rand()*1000, rand()*1000, "");
--#
-- source: suite/rpl_nogtid/t/rpl_misc_functions.test:18
insert into t1 values(6, 0, rand(), rand(), "");
--#
-- source: suite/rpl_nogtid/t/rpl_misc_functions.test:19
delete from t1 where id=6;
--#
-- source: suite/rpl_nogtid/t/rpl_misc_functions.test:24
create temporary table t2 like t1;
--#
-- source: suite/rpl_nogtid/t/rpl_misc_functions.test:29
select * from t1, t2 where (t1.id=t2.id) and not(t1.i=t2.i and t1.r1=t2.r1 and t1.r2=t2.r2 and t1.p=t2.p);
--#
-- source: suite/rpl_nogtid/t/rpl_misc_functions.test:45
CREATE TABLE t1 (id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  col_a DOUBLE DEFAULT NULL);
--#
-- source: suite/rpl_nogtid/t/rpl_mixed_ddl_dml.test:15
create table t1 (n int auto_increment primary key);
--#
-- source: suite/rpl_nogtid/t/rpl_mixed_ddl_dml.test:16
set insert_id = 2000;
--#
-- source: suite/rpl_nogtid/t/rpl_mixed_ddl_dml.test:32
create table t2(id int auto_increment primary key, created datetime);
--#
-- source: suite/rpl_nogtid/t/rpl_mixed_ddl_dml.test:33
set timestamp=12345;
--#
-- source: suite/rpl_nogtid/t/rpl_mixed_ddl_dml.test:34
insert into t2 set created=now();
--#
-- source: suite/rpl_nogtid/t/rpl_mixed_ddl_dml.test:40
create temporary table t4 like t2;
--#
-- source: suite/rpl_nogtid/t/rpl_mixed_ddl_dml.test:41
create table t5 select * from t4;
--#
-- source: suite/rpl_nogtid/t/rpl_mixed_ddl_dml.test:54
drop table t2,t3,t5;
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:18
CREATE DATABASE db_2;
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:20
CREATE TABLE db_1.test_1 (id INTEGER) engine=Innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:21
CREATE TABLE db_2.test_1 (id INTEGER) engine=Innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:32
ALTER TABLE mysql.slave_worker_info ENGINE= Innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:40
INSERT INTO db_1.test_1 VALUES(0);
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:46
INSERT INTO db_1.test_1 VALUES(1);
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:49
INSERT INTO db_2.test_1 VALUES(1);
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:56
DROP DATABASE db_2;
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:80
call mtr.add_suppression('Error reading replica worker configuration');
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:81
call mtr.add_suppression('Failed during replica workers initialization');
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:82
call mtr.add_suppression('Failed during replica worker thread creation for channel ''');
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:131
call mtr.add_suppression("option 'replica_checkpoint_group': unsigned value 524281 adjusted to 524280");
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:132
call mtr.add_suppression("Failed during replica worker thread create");
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:133
call mtr.add_suppression("Replica SQL for channel '': Failed during replica workers initialization, Error_code: MY-13117");
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:134
call mtr.add_suppression("Mismatch between the number of bytes configured to store checkpoint information and the previously stored information");
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:184
call mtr.add_suppression("Could not delete from Replica Workers info repository.");
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:219
call mtr.add_suppression("Error creating applier metadata: Failed to create the worker metadata repository structure");
--#
-- source: suite/rpl_nogtid/t/rpl_mts_relay_log_recovery_on_error.test:43
call mtr.add_suppression("Duplicate entry*");
--#
-- source: suite/rpl_nogtid/t/rpl_mts_relay_log_recovery_on_error.test:46
call mtr.add_suppression("Replica failed to initialize applier metadata*");
--#
-- source: suite/rpl_nogtid/t/rpl_mts_relay_log_recovery_on_error.test:47
call mtr.add_suppression("MTA recovery: automatic recovery failed.*");
--#
-- source: suite/rpl_nogtid/t/rpl_mts_relay_log_recovery_on_error.test:71
DELETE FROM d2.t WHERE a=2;
--#
-- source: suite/rpl_nogtid/t/rpl_mts_relay_log_recovery_on_error.test:72
DELETE FROM d2.t WHERE a=3;
--#
-- source: suite/rpl_nogtid/t/rpl_mts_relay_log_recovery_on_error.test:73
DELETE FROM d1.t WHERE a=3;
--#
-- source: suite/rpl_nogtid/t/rpl_multi_source_slave_skip_counter.test:46
call mtr.add_suppression("Replica: Could not start replica for channel");
--#
-- source: suite/rpl_nogtid/t/rpl_multi_update2.test:11
call mtr.add_suppression('Unsafe statement written to the binary log using statement format since BINLOG_FORMAT = STATEMENT');
--#
-- source: suite/rpl_nogtid/t/rpl_multi_update4.test:13
drop database if exists d2;
--#
-- source: suite/rpl_nogtid/t/rpl_multi_update4.test:23
create table d1.t0 (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_multi_update4.test:25
use d2;
--#
-- source: suite/rpl_nogtid/t/rpl_multi_update4.test:29
insert into t2 select id + 3 from t1;
--#
-- source: suite/rpl_nogtid/t/rpl_multi_update4.test:31
update t1 join t2 using (id) set t1.id = 0;
--#
-- source: suite/rpl_nogtid/t/rpl_multi_update4.test:32
insert into d1.t0 values (0);
--#
-- source: suite/rpl_nogtid/t/rpl_multi_update4.test:38
select * from t0 where id=0;
--#
-- source: suite/rpl_nogtid/t/rpl_multi_update4.test:43
drop database d2;
--#
-- source: suite/rpl_nogtid/t/rpl_no_gtid_truncate_memory_table_after_start_server.test:46
CREATE TABLE t2(c1 INT) ENGINE = MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_no_gtid_truncate_memory_table_after_start_server.test:65
CREATE TABLE t3 SELECT * FROM mem_t1 UNION SELECT 10;
--#
-- source: suite/rpl_nogtid/t/rpl_no_gtid_truncate_memory_table_after_start_server.test:82
INSERT INTO t2 SELECT * FROM mem_t2 UNION SELECT 10;
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:17
CREATE TABLE v1 (i VARCHAR(36) DEFAULT (RAND()), j VARCHAR(36) DEFAULT (PI()));
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:18
INSERT INTO v1(i, j) VALUES ("a","b");
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:19
INSERT INTO v1 VALUES ("a","b");
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:20
INSERT INTO v1(i) VALUES ("a");
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:22
INSERT INTO v1(j) VALUES ("b");
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:25
DROP TABLE v1;
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:27
CREATE TABLE t1(
id INTEGER NOT NULL AUTO_INCREMENT,
token VARCHAR(255) DEFAULT (UUID()),
PRIMARY KEY (id),
KEY token (token)
);
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:38
CREATE TABLE t2 (i VARCHAR(36) DEFAULT (UUID()));
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:40
INSERT INTO t2(i) VALUES('MySQL');
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:47
SET @start_enforce_gtid_consistency = @@GLOBAL.ENFORCE_GTID_CONSISTENCY;
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:49
ALTER TABLE t2 ADD COLUMN c char(36) DEFAULT (PI());
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:56
SHOW CREATE TABLE t2 ;
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_rollback_on_anonymous_gtid.test:43
CALL mtr.add_suppression('GTID_LOG_EVENT, GTID_TAGGED_LOG_EVENT or ANONYMOUS_GTID_LOG_EVENT is not expected');
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_rollback_on_anonymous_gtid.test:44
CALL mtr.add_suppression('An unexpected event sequence was detected by the IO thread');
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_stmt_default_as_expr.test:61
create table t1 ( i double DEFAULT ( RAND() ) ) ;
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_stmt_default_as_expr.test:62
insert into t1 values (1),(2) ;
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_stmt_default_as_expr.test:64
update t1 set i = DEFAULT where i = 2 ;
--#
-- source: suite/rpl_nogtid/t/rpl_non_direct_mixed_mixing_engines.test:11
SET SESSION binlog_direct_non_transactional_updates = OFF;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:44
CREATE TABLE t3 (c1 INT) ENGINE=MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:45
CREATE TABLE t4 (c1 INT) ENGINE=BLACKHOLE;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:46
CREATE TEMPORARY TABLE t5 (c1 INT);
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:48
CREATE TABLE t7 (c1 INT NOT NULL) ENGINE=CSV;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:56
INSERT INTO t7 VALUES (1);
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:74
UPDATE t7 SET t7.c1 = 2;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:75
UPDATE t2 SET t2.c1 = 2;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:76
UPDATE t1 SET t1.c1 =2;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:80
UPDATE t7,t2 SET t7.c1=3, t2.c1=3;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:102
UPDATE t7, t2 SET t7.c1 = 4, t2.c1 =4;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:151
UPDATE t1, t4 SET t1.c1=2, t4.c1=2;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:163
UPDATE t1, t5 SET t1.c1=3, t5.c1=3;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:176
UPDATE t3 SET t3.c1=2;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:177
DELETE FROM t6;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:191
UPDATE t1 SET t1.c1=9;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:192
UPDATE performance_schema.setup_actors
SET ENABLED = 'NO', HISTORY = 'NO' WHERE HOST = '%' AND USER = '%';
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:203
UPDATE performance_schema.setup_actors
SET ENABLED = 'YES', HISTORY = 'YES' WHERE HOST = '%' AND USER = '%';
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:212
UPDATE t1,t2 SET t1.c1=100, t2.c1=100;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:14
call mtr.add_suppression("Replica SQL for channel '': .*Could not execute Write_rows event on table d1.t1; Duplicate entry '13' for key .*");
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:15
call mtr.add_suppression("Replica SQL for channel '': ... The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.");
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:26
CREATE TABLE d1.t1 (a int unique) ENGINE=INNODB;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:27
CREATE TABLE d2.t1 (a int unique) ENGINE=INNODB;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:29
INSERT INTO d1.t1 VALUES (1);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:35
CHANGE REPLICATION SOURCE TO SOURCE_DELAY=5;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:39
INSERT INTO d1.t1 VALUES (3);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:41
INSERT INTO d1.t1 VALUES (5);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:64
INSERT INTO d1.t1 VALUES (13);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:68
INSERT INTO d1.t1 VALUES (6);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:69
INSERT INTO d2.t1 VALUES (7);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:75
INSERT INTO d2.t1 VALUES (8);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:80
INSERT INTO d2.t1 VALUES (9);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:115
SELECT @@global.relay_log_recovery as 'must be ON';
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:124
SELECT @@global.relay_log_recovery as 'must be OFF';
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:126
DELETE FROM d1.t1 WHERE a = 13;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_load_data.test:29
SET @save_replica_parallel_workers= @@replica_parallel_workers;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_load_data.test:40
CREATE TABLE db1.tb1 (f1 int) ENGINE=MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_load_data.test:41
CREATE TABLE db2.tb2 (f1 int) ENGINE=InnoDB;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_load_data.test:42
CREATE TRIGGER db1.tr AFTER INSERT ON tb1 FOR EACH ROW INSERT INTO db2.tb2
(f1) VALUES (new.f1);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_load_data.test:47
SELECT COUNT(*) FROM db2.tb2;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:22
call mtr.add_suppression("Replica SQL for channel '':.* Could not execute Write_rows event on table test.t1");
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:23
call mtr.add_suppression("Replica SQL for channel '':.* Could not execute Update_rows event on table d1.t1; Deadlock found when trying to get lock");
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:26
create view worker_proc_list as SELECT id  from Information_Schema.processlist
       where state like 'Waiting for an event from Coordinator';
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:28
create view coord_proc_list  as SELECT id from Information_Schema.processlist where state like 'Replica has read all relay log%';
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:44
select min(id) from worker_proc_list into @w_id;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:69
select id from coord_proc_list into @c_id;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:151
create table t2m (a int) engine=myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:152
insert into t2m values (1);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:159
update t1 set a=31 where a=3;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:160
insert into t1 values (5),(6),(7);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:161
update t1 set a=a+10;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:166
update t1 set a=20 where a=2;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:167
insert into t2m values (2);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:168
update t1 set a=30 where a=3;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:179
update t1 set a=21 where a=2;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:201
select max(a) + 1 from t1 into @a;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:202
insert into t1 set a=@a;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:269
drop table t2m;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:273
drop view worker_proc_list;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:274
drop view coord_proc_list;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:298
START REPLICA until sql_after_mts_gaps relay_log_file='dummy';
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:300
START REPLICA until sql_after_mts_gaps relay_log_pos=0;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:302
START REPLICA until sql_after_mts_gaps SOURCE_LOG_FILE='dummy';
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:304
START REPLICA until sql_after_mts_gaps SOURCE_LOG_POS=0;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:306
START REPLICA until sql_after_mts_gaps SQL_BEFORE_GTIDS='dummy';
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:308
call mtr.add_suppression('Replica SQL for channel '': Could not execute Update_rows event on table d1.t1; Deadlock found when trying to get lock');
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:318
create table d1.t1 (a int primary key) engine=innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:319
create table d2.t1 (a int primary key) engine=innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:320
create table d1.t2m (a int) engine=myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:321
insert into d1.t1 values (1),(2),(3);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:322
insert into d2.t1 values (1),(2),(3);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:323
insert into d1.t2m values (1);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:329
update d1.t1 set a=31 where a=3;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:330
insert into d1.t1 values (5),(6),(7);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:335
update d1.t1 set a=20 where a=2;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:336
insert into d1.t2m values (2);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:337
update d1.t1 set a=30 where a=3;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:338
insert into d1.t1 values (4);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:343
delete from d2.t1;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:355
delete from d1.t1;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:370
update d1.t1 set a=21 where a=2;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:384
START REPLICA until sql_after_mts_gaps;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_switch_sequential.test:10
SET @save_default_storage_engine=@@global.default_storage_engine;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_switch_sequential.test:19
call mtr.add_suppression("Request to stop replica SQL Thread received while applying a group that has non-transactional changes");
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_switch_sequential.test:27
SET @@session.default_storage_engine='innodb';
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_worker_error.test:17
call mtr.add_suppression("Replica SQL for channel '': Worker.*failed executing transaction");
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_worker_error.test:18
call mtr.add_suppression("Replica SQL for channel '':.*The replica coordinator and worker threads are stopped");
--#
-- source: suite/rpl_nogtid/t/rpl_partition_create_select.test:22
INSERT INTO store VALUES (5);
--#
-- source: suite/rpl_nogtid/t/rpl_partition_create_select.test:23
INSERT INTO store VALUES (12);
--#
-- source: suite/rpl_nogtid/t/rpl_partition_create_select.test:53
INSERT INTO emp values (3, 12);
--#
-- source: suite/rpl_nogtid/t/rpl_partition_create_select.test:59
INSERT INTO emp values (4, 6), (5, 13) ;
--#
-- source: suite/rpl_nogtid/t/rpl_partition_create_select.test:65
DROP TABLE store;
--#
-- source: suite/rpl_nogtid/t/rpl_perfschema_applier_status_by_worker.test:44
call mtr.add_suppression("The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.");
--#
-- source: suite/rpl_nogtid/t/rpl_perfschema_applier_status_by_worker.test:45
call mtr.add_suppression("Request to stop replica SQL Thread received while applying a group that has non-transactional changes;");
--#
-- source: suite/rpl_nogtid/t/rpl_perfschema_applier_status_by_worker.test:63
set @save_replica_transaction_retries= @@global.replica_transaction_retries;
--#
-- source: suite/rpl_nogtid/t/rpl_perfschema_applier_status_by_worker.test:120
create table t(a int primary key);
--#
-- source: suite/rpl_nogtid/t/rpl_perfschema_applier_status_by_worker.test:142
select Last_Error_Message from performance_schema.replication_applier_status_by_worker;
--#
-- source: suite/rpl_nogtid/t/rpl_perfschema_applier_status_by_worker.test:245
create table d1.t1(a int);
--#
-- source: suite/rpl_nogtid/t/rpl_perfschema_applier_status_by_worker.test:246
insert into d1.t1 values(1);
--#
-- source: suite/rpl_nogtid/t/rpl_perfschema_applier_status_by_worker.test:258
SELECT worker_id from performance_schema.replication_applier_status_by_worker;
--#
-- source: suite/rpl_nogtid/t/rpl_read_only.test:9
create user test;
--#
-- source: suite/rpl_nogtid/t/rpl_read_only.test:20
create table t1(a int) engine=InnoDB;
--#
-- source: suite/rpl_nogtid/t/rpl_read_only.test:21
insert into t1 values(1001);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only.test:27
select @@read_only;
--#
-- source: suite/rpl_nogtid/t/rpl_read_only.test:50
insert into t1 values(1002);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only.test:55
insert into t1 values(1003);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only.test:71
insert into t1 values(1004);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only.test:89
insert into t1 values(1005);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only.test:99
insert into t1 values(1006);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only.test:103
drop user test;
--#
-- source: suite/rpl_nogtid/t/rpl_read_only_myisam.test:22
create table t2(a int) engine=MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_read_only_myisam.test:23
insert into t2 values(2001);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only_myisam.test:53
insert into t2 values(2002);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only_myisam.test:59
insert into t2 values(2003);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only_myisam.test:75
insert into t2 values(2004);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only_myisam.test:93
insert into t2 values(2005);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only_myisam.test:103
insert into t2 values(2006);
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:14
insert into t2 values(4);
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:16
create table t2 (s char(20));
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:18
insert into t2 values('five');
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:19
create table t1 (m int);
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:20
insert into t1 values(15),(16),(17);
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:21
update t1 set m=20 where m=16;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:22
delete from t1 where m=17;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:25
select * from t1 ORDER BY m;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:30
drop table if exists t1,t2,t11;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:44
create trigger trg1 before insert on t1 for each row set new.b=2;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:46
create trigger trg2 before insert on t2 for each row set new.b=2;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:49
show triggers;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:58
drop trigger trg1;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:59
drop trigger trg2;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_ignore_db.test:8
drop database if exists mysqltest2;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_ignore_db.test:18
select * from mysqltest1.t1;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_ignore_db.test:25
select * from mysqltest2.t1;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_same_server_id.test:71
CREATE TABLE t1(n int);
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_same_server_id.test:74
CREATE TABLE t2(n int);
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:25
create temporary table temp_table (a char(80) not null);
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:26
insert into temp_table values ("testing temporary tables");
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:28
insert into t1 values('Could not break replica'),('Tried hard');
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:46
create table t2(m int not null auto_increment primary key);
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:47
insert into t2 values (34),(67),(123);
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:50
create table t3 select * from temp_table;
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:60
drop table temp_table, t3;
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:69
insert into t2 values(1234);
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:73
set insert_id=1234;
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:74
insert into t2 values(NULL);
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:77
call mtr.add_suppression("Replica SQL.*Error .Duplicate entry .1234. for key .t2.PRIMARY.. on query.* Error_code: MY-001062");
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:115
insert into t2 values (65);
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:146
insert into temp_table values ("testing temporary tables part 2");
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:152
create table t3 (n int);
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:166
create table t4 select * from temp_table;
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:205
show binlog events in 'non existing_binlog_file';
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:209
show binlog events in '';
--#
-- source: suite/rpl_nogtid/t/rpl_row_corruption.test:26
call mtr.add_suppression(".*Found table map event mapping table id 0 which was already mapped but with different settings.*");
--#
-- source: suite/rpl_nogtid/t/rpl_row_corruption.test:31
SET @save_debug= @@global.debug;
--#
-- source: suite/rpl_nogtid/t/rpl_row_corruption.test:84
BINLOG '
SOgWTg8BAAAAbgAAAHIAAAAAAAQANS42LjMtbTUtZGVidWctbG9nAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAABI6BZOEzgNAAgAEgAEBAQEEgAAVgAEGggAAAAICAgCAAAAAAVAYI8=
'/*!*/;
--#
-- source: suite/rpl_nogtid/t/rpl_row_corruption.test:98
BINLOG '
SOgWThMBAAAAKQAAAAYDAAAAAEIAAAAAAAEABHRlc3QAAnQxAAEDAAE=
SOgWThMBAAAAKQAAAC8DAAAAAEMAAAAAAAEABHRlc3QAAnQyAAEDAAE=
SOgWThgBAAAAKAAAAFcDAAAAAEIAAAAAAAAAAf///gEAAAD+AwAAAA==
SOgWThgBAAAAKAAAAH8DAAAAAEMAAAAAAAEAAf///gEAAAD+BAAAAA==
'/*!*/;
--#
-- source: suite/rpl_nogtid/t/rpl_row_create_select.test:14
CREATE TABLE t1 AS SELECT REPEAT('A', 1000) DIV 1 AS a;
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:36
call mtr.add_suppression("Replica SQL for channel '': .*Could not execute Update_rows event on table test.t1; Can't find record in 't1', Error_code: 1032; handler error HA_ERR_END_OF_FILE; the event's source log master-bin.[0-9]*, end_log_pos [0-9]*, Error_code: MY-001032");
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:37
call mtr.add_suppression("Replica: Can't find record in 't1' Error_code: MY-001032");
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:38
call mtr.add_suppression("Replica SQL for channel '': .*Could not execute Delete_rows event on table test.t1; Can't find record in 't1', Error_code: 1032; handler error HA_ERR_END_OF_FILE; the event's source log master-bin.[0-9]*, end_log_pos [0-9]*, Error_code: MY-001032");
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:39
call mtr.add_suppression("Replica SQL for channel '': ... The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state. A restart should restore consistency automatically, although using non-transactional storage for data or info tables or DDL queries could lead to problems. In such cases you have to examine your data (see documentation for details). Error_code: 1756");
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:40
call mtr.add_suppression("Replica SQL for channel '': .*Could not execute Delete_rows event on table test.t1; Can't find record in 't1', Error_code: 1032; handler error HA_ERR_END_OF_FILE; the event's source log FIRST, end_log_pos [0-9]*, Error_code: MY-001032");
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:54
INSERT INTO t1 VALUES (1), (1), (2), (3);
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:59
INSERT INTO t1 VALUES (2), (1), (3), (1);
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:62
UPDATE t1 SET a=1000 WHERE a=1;
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:69
DELETE FROM t1 WHERE a=1000;
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:70
DELETE FROM t1 WHERE a=2 OR a=3;
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:156
CREATE TABLE t1 (a INT, b TINYBLOB);
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:157
INSERT INTO t1 VALUES (1,'a'), (1, 'b'), (2,'aa'), (2, 'aa');
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:159
UPDATE t1 SET b='c' WHERE a=1;
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:166
UPDATE t1 SET a=10000 WHERE b='aa';
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:174
UPDATE t1 SET b='c' WHERE b='aa';
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:182
DELETE FROM t1 WHERE b='c';
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:204
CREATE TABLE t1 (a TINYBLOB, b TINYBLOB);
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:205
INSERT INTO t1 VALUES ('a','a'), ('b', 'b'), ('a','aa'), ('a', 'aa');
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:222
INSERT INTO t1 VALUES (NULL,NULL), (NULL, NULL);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:30
create table t1(a int, b int) engine= myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:31
insert into t1(a,b) values(1,1),(2,1);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:32
update t1 set a = a + 5 where b = 1 LIMIT 1;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:33
delete from t1 where a = 6;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:36
create table t2(a int, b int) engine=innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:38
insert into t2(a,b) values(2,1),(3,1);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:39
update t2 set a = a + 5 where b = 1;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:40
delete from t2 where a = 7;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:45
insert into t1(a,b) values(1,5);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:46
insert into t2(a,b) values(2,5);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:47
insert into t2(a,b) values(2,6);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:48
insert into t1(a,b) values(1,7);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:54
create table t3(a int, b int) engine= myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:55
create table t4(a int, b int) engine= myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:56
create table t5(a int, b int) engine= myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:57
insert into t3(a, b) values(1,1);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:60
insert into t4(a, b) values(2,1);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:63
update t3,t4 set t3.a=3, t4.a=4 where t3.b=t4.b;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:67
insert into t5(a, b) values(3,1);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:70
update t4,t5 set t4.a=4, t5.a=5 where t4.b=t5.b;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:75
create table t6(a VARCHAR(60)) engine= myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:78
drop table t3, t6;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:79
drop table t4, t5;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:107
set @@session.binlog_rows_query_log_events= off;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:111
create table t7(a bigint) engine= myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:112
insert into t7(a) values(1),(2);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:113
delete from t7 where a = 1;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:115
set session binlog_format=mixed;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:116
set @@session.binlog_rows_query_log_events= on;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:119
insert into t7(a) values(UUID_SHORT());
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:24
select "---Setup Section  --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:32
CREATE TABLE t1(word VARCHAR(20));
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:33
CREATE TABLE t2(id INT AUTO_INCREMENT NOT NULL PRIMARY KEY);
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:42
CREATE TABLE t3(c1 INT NOT NULL PRIMARY KEY, c2 LONGBLOB, c3 TIMESTAMP, c4 TEXT, c5 FLOAT);
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:55
INSERT INTO t1 VALUES ("abirvalg");
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:79
select "---Test1 check table load  --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:84
SELECT COUNT(*) from t3;
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:85
SELECT * FROM t1 ORDER BY word LIMIT 5;
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:86
SELECT * FROM t2 ORDER BY id LIMIT 5;
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:87
SELECT c1, c3, c4, c5  FROM t3 ORDER BY c1 LIMIT 5;
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:109
select "--- Test 1 Dump binlog to file --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:121
select "--- Test 1 delete tables, clean master and slave  --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:145
select "--- Test 1 Load from Dump binlog file --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:150
select "--- Test 1 Check Load Results --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:179
select "--- Test 2 position test --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:188
select "--- Test 3 First Remote test --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:195
select "--- Test 4 Second Remote test --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:262
select "--- Test 5 LOAD DATA --" as "";
