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
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:356
create table bah (tst int primary key, cvy int, sqs int, unique(sqs)) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:358
insert into bah values (1,1,1);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:362
create table dummy (a int primary key) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:369
update bah set cvy= 2 where tst=1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:371
select * from bah order by tst;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:379
drop table bah;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:402
CREATE TABLE `t1` (
   `charId` varchar(60) NOT NULL,
   `enumId` enum('A','B','C') NOT NULL,
   `val` bigint(20) NOT NULL,
   `version` int(11) NOT NULL,
   PRIMARY KEY (`charId`,`enumId`)
  ) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:410
INSERT INTO t1 VALUES ('', 'A', 0, 1);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:423
UPDATE t1 SET val = val + 1 WHERE charId = '';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:437
DELETE FROM t1 WHERE charId = '';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:474
create table t1 (pk int not null primary key, name varchar(256)) engine = ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:488
insert into t1 values (0, "zero"),(1,"one"),(2,"two"),(3,"three"),(4,"four"),(5,"five"),(6,"six"),(7,"seven"),(8,"eight"),(9,"nine");
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:491
update t1 set name = "even" where pk in (0,2,4,6,8);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:492
update t1 set name = "odd" where pk in (1,3,5,7,9);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:494
delete from t1 where name = "odd";
--#
-- source: suite/ndb_binlog/t/ndb_log_bin_variable.test:10
select @@global.ndb_log_bin;
--#
-- source: suite/ndb_binlog/t/ndb_log_bin_variable.test:12
select @@session.ndb_log_bin;
--#
-- source: suite/ndb_binlog/t/ndb_log_bin_variable.test:13
show global variables like 'ndb_log_bin';
--#
-- source: suite/ndb_binlog/t/ndb_log_bin_variable.test:14
show session variables like 'ndb_log_bin';
--#
-- source: suite/ndb_binlog/t/ndb_log_bin_variable.test:15
select * from performance_schema.global_variables where variable_name='ndb_log_bin';
--#
-- source: suite/ndb_binlog/t/ndb_log_bin_variable.test:16
select * from performance_schema.session_variables where variable_name='ndb_log_bin';
--#
-- source: suite/ndb_binlog/t/ndb_log_bin_variable.test:24
set session ndb_log_bin=0;
--#
-- source: suite/ndb_binlog/t/purger.test:47
SET sql_mode=(SELECT CONCAT(@@sql_mode,',NO_BACKSLASH_ESCAPES'));
--#
-- source: suite/ndb_binlog/t/purger.test:83
SELECT COLUMN_NAME, COLUMN_TYPE FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA = 'mysql' AND
        TABLE_NAME = 'ndb_binlog_index' AND
        COLUMN_KEY = 'PRI'
  ORDER BY ORDINAL_POSITION;
--#
-- source: suite/ndb_binlog/t/purger.test:91
SELECT COLUMN_NAME, COLUMN_TYPE FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA = 'mysql' AND
        TABLE_NAME = 'ndb_binlog_index'
  ORDER BY ORDINAL_POSITION;
--#
-- source: suite/ndb_binlog/t/purger.test:129
CREATE TEMPORARY TABLE temp (
  `Position` bigint unsigned NOT NULL,
  `File` varchar(255) NOT NULL,
  `epoch` bigint unsigned NOT NULL,
  `inserts` int unsigned NOT NULL,
  `updates` int unsigned NOT NULL,
  `deletes` int unsigned NOT NULL,
  `schemaops` int unsigned NOT NULL,
  `orig_server_id` int unsigned NOT NULL,
  `orig_epoch` bigint unsigned NOT NULL,
  `gci` int unsigned NOT NULL,
  `next_position` bigint unsigned NOT NULL,
  `next_file` varchar(255) NOT NULL,
  PRIMARY KEY (`epoch`,`orig_server_id`,`orig_epoch`)
) engine = InnoDB;
--#
-- source: suite/ndb_binlog/t/purger.test:188
SELECT COUNT(*) FROM mysql.ndb_binlog_index;
--#
-- source: suite/ndb_binlog/t/purger.test:190
SELECT COUNT(*), File FROM mysql.ndb_binlog_index GROUP BY File ORDER BY File;
--#
-- source: suite/ndb_binlog/t/purger.test:253
SELECT * FROM mysql.ndb_binlog_index LIMIT 10;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:61
call mtr.add_suppression("Transaction is tagged with inconsistent logical timestamps");
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:62
call mtr.add_suppression("Cannot execute the current event group in the parallel mode.");
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:66
SET @save_replica_parallel_workers = @@GLOBAL.replica_parallel_workers;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:67
SET @save_replica_transaction_retries = @@GLOBAL.replica_transaction_retries;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:74
SET @save_binlog_transaction_dependency_history_size = @@GLOBAL.binlog_transaction_dependency_history_size;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:76
CREATE TABLE tests (`id` INT NOT NULL, `description` VARCHAR(50), `results` VARCHAR(100), PRIMARY KEY(`id`));
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:77
INSERT INTO `tests` (`id`, `description`, `results`) VALUES
(1,  'Writeset',                  '0 1;1 2;1 3;1 4;3 5;3 6;4 7;7 8;6 9;9 10'),
(2,  'Writeset+DDL',              '0 1;1 2;1 3;1 4;4 5;5 6;6 7;7 8;7 9;7 10;10 11;9 12;12 13'),
(3,  'Writeset+rotation',         '0 1;1 2;1 3;3 4;2 5;5 6'),
(4,  'Writeset+history',          '0 1;1 2;1 3;1 4;4 5;4 6;4 7;7 8;7 9;9 10'),
(5,  'Commit_order',              '0 1;1 2;2 3;3 4;4 5;5 6;6 7;7 8;8 9;9 10'),
(6,  'Commit_order+DDL',          '0 1;1 2;2 3;3 4;4 5;5 6;6 7;7 8;8 9;9 10;10 11;11 12;12 13'),
(7,  'Commit_order+rotation',     '0 1;1 2;2 3;3 4;4 5;5 6'),
(8,  'Commit_order+history',      '0 1;1 2;2 3;3 4;4 5;5 6;6 7;7 8;8 9;9 10');
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:131
SELECT @@binlog_transaction_dependency_history_size;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:133
CREATE TABLE `t1` (`id` int NOT NULL, `val` int NOT NULL,
      PRIMARY KEY (`id`)) ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:139
INSERT INTO t1(id, val) VALUES (1, 0),(2, 0),(3, 0);
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:144
INSERT INTO t1(id, val) VALUES (4, 0),(5, 0);
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:156
INSERT INTO t1(id, val) VALUES (6, 0),(7, 0);
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:163
INSERT INTO t1(id, val) VALUES (8, 1);
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:164
UPDATE t1 SET val=val+1 WHERE id=1;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:165
UPDATE t1 SET val=val+1 WHERE id=4;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:171
CREATE TABLE `t2` (`id` int NOT NULL, `val` int NOT NULL) ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:172
ALTER TABLE t2 ADD COLUMN b INT;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:173
DROP TABLE `t2`;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:187
UPDATE t1 SET val=val+1 WHERE id=3;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:188
INSERT INTO t1(id, val) VALUES (9, 1);
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:200
DELETE FROM t1 WHERE id=6;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:212
UPDATE t1 SET val=val+1 WHERE id=5;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:213
INSERT INTO t1(id, val) VALUES (6, 0);
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:249
DROP TABLE `tests`;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:260
CREATE TABLE t1 (c1 int NOT NULL, c2 varchar(20) NOT NULL, PRIMARY KEY (c1),
                 UNIQUE KEY (c1, c2)) ENGINE=NDB DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:264
DELETE FROM t1 WHERE c1=1 AND c2='a';
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:280
CREATE TABLE t1 (c1 VARCHAR(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL PRIMARY KEY) ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:283
INSERT INTO t1 VALUES ('A');
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:285
INSERT INTO t1 VALUES ('b');
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:287
INSERT INTO t1 VALUES ('B');
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:301
CREATE TABLE t1 (c1 VARCHAR(20) NOT NULL PRIMARY KEY) ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:307
CREATE TABLE t2 (c1 BINARY(3) NOT NULL PRIMARY KEY) ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:313
INSERT INTO t2 VALUES ('\0a');
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:315
INSERT INTO t2 VALUES ('\0');
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:317
INSERT INTO t2 VALUES ('a ');
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency.test:331
CREATE TABLE t1 (c1 varchar(20) NOT NULL PRIMARY KEY)
ENGINE=NDB CHARACTER SET utf8mb3 COLLATE utf8mb3_bin;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_fk.test:96
CREATE TABLE parent1 (a INT NOT NULL PRIMARY KEY, b VARCHAR(50), c INT, UNIQUE(c)) engine = NDB;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_fk.test:97
CREATE TABLE parent2 (a INT NOT NULL PRIMARY KEY, b VARCHAR(50)) engine = NDB;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_fk.test:98
CREATE TABLE t1 (a INT PRIMARY KEY) engine = NDB;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_fk.test:109
INSERT INTO parent1 VALUES (1, 1, 1), (2, 2, 2);
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_fk.test:110
INSERT INTO parent2 VALUES (1, 1), (2, 2);
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_fk.test:116
INSERT INTO child1 VALUES (1, 1);
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_fk.test:121
INSERT INTO child2 VALUES (1, 1);
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_fk.test:126
UPDATE child1 SET a = 2;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_fk.test:131
UPDATE child2 SET a = 2;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_fk.test:136
DELETE FROM child1;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_fk.test:141
DELETE FROM child2;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_fk.test:152
INSERT INTO parent1 VALUES (3, 3, 3);
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_fk.test:169
INSERT INTO parent1 VALUEs (4, 4, 4);
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_fk.test:194
UPDATE parent1 SET c=5 WHERE a=1;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_fk.test:200
DELETE FROM parent2 WHERE a=1;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_fk.test:205
DROP TABLE child2, parent2, child1, parent1, t1;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_indexes.test:106
SET @save_replica_parallel_workers= @@GLOBAL.replica_parallel_workers;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_indexes.test:209
CREATE TABLE t2 (a INT PRIMARY KEY) engine = NDB;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_indexes.test:224
INSERT INTO t1 VALUES (2, 2, 2);
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_indexes.test:256
UPDATE t1 SET b = 2, c = 2 WHERE a = 1;
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_indexes.test:274
INSERT INTO t1 VALUES (3, NULL, 2);
--#
-- source: suite/ndb_rpl/t/log_transaction_dependency_with_indexes.test:289
INSERT INTO t1 VALUES (4, NULL, 2);
--#
-- source: suite/ndb_rpl/t/mta_basic.test:18
select @@replica_parallel_workers;
--#
-- source: suite/ndb_rpl/t/mta_basic.test:65
SELECT
    WORKER_ID,
    LAST_APPLIED_TRANSACTION  ,
    LAST_APPLIED_TRANSACTION_START_APPLY_TIMESTAMP,
    LAST_APPLIED_TRANSACTION_END_APPLY_TIMESTAMP,
    APPLYING_TRANSACTION  
  FROM performance_schema.replication_applier_status_by_worker
  ORDER BY WORKER_ID;
--#
-- source: suite/ndb_rpl/t/mta_basic.test:76
SELECT
    CHANNEL_NAME,
    LAST_PROCESSED_TRANSACTION  ,
    PROCESSING_TRANSACTION  
  FROM performance_schema.replication_applier_status_by_coordinator;
--#
-- source: suite/ndb_rpl/t/mta_basic_w_compression.test:4
select @@binlog_transaction_compression;
--#
-- source: suite/ndb_rpl/t/mta_basic_w_compression.test:7
select @@ndb_log_transaction_compression;
--#
-- source: suite/ndb_rpl/t/mta_commit_sync2.test:10
show variables like 'ndb_log_transaction_dependency';
--#
-- source: suite/ndb_rpl/t/mta_commit_sync2.test:12
create table t1 (
  a int primary key,
  b varchar(100),
  c int) engine=ndb;
--#
-- source: suite/ndb_rpl/t/mta_commit_sync2.test:18
insert into t1 values
  (1, "A", 0),
  (2, "A", 0),
  (3, "A", 0);
--#
-- source: suite/ndb_rpl/t/mta_commit_sync2.test:28
show variables like 'replica_parallel_workers';
--#
-- source: suite/ndb_rpl/t/mta_commit_sync2.test:30
show variables like 'log_replica_updates';
--#
-- source: suite/ndb_rpl/t/mta_commit_sync2.test:31
show variables like 'replica_preserve_commit_order';
--#
-- source: suite/ndb_rpl/t/mta_commit_sync2.test:34
call mtr.add_suppression(".*Could not execute Write_rows event.*");
--#
-- source: suite/ndb_rpl/t/mta_commit_sync2.test:35
call mtr.add_suppression(".*worker thread retried transaction 1 time.*");
--#
-- source: suite/ndb_rpl/t/mta_commit_sync2.test:36
call mtr.add_suppression(".*possibly leaving data in inconsistent state.*");
--#
-- source: suite/ndb_rpl/t/mta_commit_sync2.test:37
call mtr.add_suppression(".*worker has stopped after at least one previous worker encountered an error when replica-preserve-commit-order was enabled.*");
--#
-- source: suite/ndb_rpl/t/mta_commit_sync2.test:53
update t1 set b="B", c=1 where a=1;
--#
-- source: suite/ndb_rpl/t/mta_commit_sync2.test:61
update t1 set b="C", c=2 where a=2;
--#
-- source: suite/ndb_rpl/t/mta_commit_sync2.test:70
update t1 set b="D", c=3 where a=3;
--#
-- source: suite/ndb_rpl/t/mta_commit_sync2.test:131
SELECT LAST_ERROR_NUMBER
    FROM performance_schema.replication_applier_status_by_worker
    WHERE LAST_ERROR_NUMBER != 0;
--#
-- source: suite/ndb_rpl/t/mta_commit_sync2.test:137
SELECT LAST_ERROR_NUMBER, LAST_ERROR_MESSAGE
    FROM performance_schema.replication_applier_status_by_coordinator;
--#
-- source: suite/ndb_rpl/t/mta_prepare_error_retry.test:31
CREATE TABLE test_multi_server_id (
  id INT PRIMARY KEY,
  what VARCHAR(128),
  epoch INT UNSIGNED
) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/mta_prepare_error_retry.test:36
INSERT INTO test_multi_server_id
  VALUES (31, "not updated", 0), (32, "not updated", 0);
--#
-- source: suite/ndb_rpl/t/mta_prepare_error_retry.test:46
show variables like 'replica_transaction_retries';
--#
-- source: suite/ndb_rpl/t/mta_prepare_error_retry.test:50
SELECT * FROM test_multi_server_id ORDER BY id;
--#
-- source: suite/ndb_rpl/t/mta_prepare_error_retry.test:53
call mtr.add_suppression(".*worker thread retried transaction [0-9] time.*");
--#
-- source: suite/ndb_rpl/t/mta_prepare_error_retry.test:54
call mtr.add_suppression(".*Worker [0-9] failed executing transaction.*");
--#
-- source: suite/ndb_rpl/t/mta_prepare_error_retry.test:55
call mtr.add_suppression(".*replica coordinator and worker threads are stopped.*");
--#
-- source: suite/ndb_rpl/t/mta_prepare_error_retry.test:72
SELECT id, what FROM test_multi_server_id ORDER BY id;
--#
-- source: suite/ndb_rpl/t/mta_prepare_error_retry.test:131
SELECT LAST_ERROR_NUMBER, LAST_ERROR_MESSAGE,
         APPLYING_TRANSACTION_RETRIES_COUNT
    FROM performance_schema.replication_applier_status_by_worker
      WHERE LAST_ERROR_NUMBER != 0;
--#
-- source: suite/ndb_rpl/t/mta_prepare_error_retry.test:188
DROP TABLE test_multi_server_id;
--#
-- source: suite/ndb_rpl/t/mta_skip_error.test:5
create table t1 (
  a int not null,
  b int,
  c int,
  unique(c)
) engine=NDB;
--#
-- source: suite/ndb_rpl/t/mta_skip_error.test:12
insert into t1 values(1000, 1000, 1000);
--#
-- source: suite/ndb_rpl/t/mta_skip_error.test:13
insert into t1 values(999, 999, 999);
--#
-- source: suite/ndb_rpl/t/mta_skip_error.test:14
insert into t1 values(998, 998, 998);
--#
-- source: suite/ndb_rpl/t/mta_skip_error.test:15
insert into t1 values(997, 997, 997);
--#
-- source: suite/ndb_rpl/t/mta_skip_error.test:22
call mtr.add_suppression("Replica: SQL thread attempting to apply new epoch.*while lower received epoch.*has not been committed.*");
--#
-- source: suite/ndb_rpl/t/mta_skip_error.test:25
insert into t1 values (2001,2001,1001);
--#
-- source: suite/ndb_rpl/t/mta_skip_error.test:26
insert into t1 values (2002,2002,1002);
--#
-- source: suite/ndb_rpl/t/mta_skip_error.test:27
insert into t1 values (2003,2003,1003);
--#
-- source: suite/ndb_rpl/t/mta_skip_error.test:30
SELECT @@GLOBAL.replica_skip_errors;
--#
-- source: suite/ndb_rpl/t/mta_skip_error.test:37
insert into t1 values (1002,1002,1002);
--#
-- source: suite/ndb_rpl/t/mta_skip_error.test:49
select * from t1 where a=1002;
--#
-- source: suite/ndb_rpl/t/mta_skip_error.test:53
insert into t1 values (3001,3001,3001);
--#
-- source: suite/ndb_rpl/t/mta_skip_error.test:56
select * from t1 where a=3001;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_2innodb.test:16
set ndb_table_temporary=0;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_2innodb.test:34
set default_storage_engine=ndbcluster;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_2innodb.test:40
drop table mysql.ndb_apply_status;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_2ndb.test:13
SET default_storage_engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_2other.test:21
set @old_replica_exec_mode= @@global.replica_exec_mode;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_2other.test:37
SET @old_slave_storage_engine=@@global.default_storage_engine;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_2other.test:66
alter table mysql.ndb_apply_status engine=innodb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_3site_no_log_updates.test:38
CREATE TABLE t1 (a INT PRIMARY KEY, b BLOB) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_3site_no_log_updates.test:39
INSERT INTO t1 VALUES (1, repeat(0x41, 8)),
                      (2, repeat(0x41, 8)),
                      (3, repeat(0x41, 8)),
                      (4, repeat(0x41, 8)),
                      (5, repeat(0x41, 8));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_add_column.test:8
CREATE TABLE t1 (c1 INT KEY) ROW_FORMAT=DYNAMIC ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_add_column.test:12
ALTER TABLE t1 ADD c2 INT;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_add_column.test:20
INSERT INTO t1 VALUES (6,6),(7,7),(8,8);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_add_column.test:32
INSERT INTO t1 values (11,1,"a");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_add_column.test:33
ALTER TABLE t1 algorithm=inplace, ADD d FLOAT;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_add_column.test:34
INSERT INTO t1 VALUES(12, 2,'b', -3.402823466E+38);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_add_column.test:38
ALTER TABLE t1 algorithm=inplace, ADD f DECIMAL(5,2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_add_column.test:39
INSERT INTO t1 VALUES(14, 4,'d', -3.402823466E+38, 456.78);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_add_column.test:40
ALTER TABLE t1 algorithm=inplace, ADD g DATETIME;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_add_column.test:41
INSERT INTO t1 VALUES(15, 5,'e', -3.402823466E+38, 456.78, '2007-10-26 12:00:00');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_add_column.test:42
ALTER TABLE t1 algorithm=inplace, ADD h BINARY(4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_add_column.test:43
INSERT INTO t1 VALUES(16, 6,'f', -3.402823466E+38, 456.78, '2007-10-26 12:00:00',"abcd");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_add_column.test:59
UPDATE t1 SET c = "abcdef", d = 3.402823466E+38, f = 987.65, g = '2007-10-22 22:22:22', h = "aaaa";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_add_column.test:81
ALTER TABLE t1 algorithm=inplace, ADD c CHAR(19), ADD d VARCHAR(255), ADD e char(255);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_add_column.test:82
INSERT INTO t1 VALUES (3,0,'3','3','3'),(4,0,'4','4','4'),(5,0,null,null,null);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_add_column.test:83
UPDATE t1 SET c = 'aaa', d = 'bbb', e = 'ccc' WHERE a = 4;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_alter_column.test:8
CREATE TABLE t1 (a INT KEY, b INT) ROW_FORMAT=DYNAMIC ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_alter_column.test:12
ALTER TABLE t1 ALGORITHM=INPLACE, CHANGE b c INT;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_alter_wide_table.test:8
CREATE TABLE t ( pk INT, PRIMARY KEY (pk) ) ENGINE=ndbcluster;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_alter_wide_table.test:9
CREATE TABLE t1 ( pk INT, PRIMARY KEY (pk) ) ENGINE=ndbcluster;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_alter_wide_table.test:10
CREATE TABLE t2 ( pk INT, PRIMARY KEY (pk) ) ENGINE=ndbcluster;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_alter_wide_table.test:11
CREATE TABLE t3 ( pk INT, PRIMARY KEY (pk) ) ENGINE=ndbcluster;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_alter_wide_table.test:13
INSERT INTO t (pk) VALUES (1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_alter_wide_table.test:16
INSERT INTO t3 (pk) VALUES (1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_alter_wide_table.test:25
INSERT INTO t (pk) VALUES (12);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_applier_conflict_role_var.test:6
show global variables like 'ndb_applier_conflict_role';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_applier_conflict_role_var.test:12
STOP REPLICA sql_thread;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_applier_conflict_role_var.test:63
START REPLICA sql_thread;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_applier_conflict_role_var.test:176
call mtr.add_suppression("mysqld startup An incident event has been written to the binary log which will stop the replicas");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_applier_conflict_role_var.test:191
show global variables like 'ndb_slave_conflict_role';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_apply_status.test:12
select count(*) from mysql.ndb_apply_status;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_apply_status.test:19
select * from mysql.ndb_apply_status where server_id <> 0;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_apply_status.test:29
select epoch from mysql.ndb_apply_status into @epoch_before_alter;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_apply_status.test:32
alter table t1 add key k(b);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_apply_status.test:35
select epoch=@epoch_before_alter from mysql.ndb_apply_status;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_apply_status.test:47
stop replica;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_apply_status.test:56
start replica;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_apply_status.test:60
select server_id, epoch, log_name from mysql.ndb_apply_status;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_apply_status.test:83
insert into mysql.ndb_apply_status values (999, 9677, 'CaramelLog', 1977, 2015);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_apply_status.test:85
select count(1) from mysql.ndb_apply_status;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_apply_status.test:99
insert into test.t1 values (2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_apply_status.test:129
insert into test.t1 values (3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_apply_status.test:156
insert into test.t1 values (4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_auto_inc.test:15
CREATE TABLE t1 (a INT NOT NULL auto_increment,b INT, PRIMARY KEY (a)) ENGINE=NDB auto_increment=3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_auto_inc.test:16
insert into t1 values (NULL,1),(NULL,2),(NULL,3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_auto_inc.test:19
select * from t1 ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_auto_inc.test:29
create table t1 (a int not null auto_increment,b int, primary key (a)) engine=NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_auto_inc.test:30
insert into t1 values (1,1),(NULL,2),(3,3),(NULL,4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_auto_inc.test:45
create table t1 (a int not null auto_increment, primary key (a)) engine=NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_auto_inc.test:47
insert into t1 values (NULL),(5),(NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_auto_inc.test:48
insert into t1 values (250),(NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_auto_inc.test:52
insert into t1 values (1000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_auto_inc.test:53
set @@insert_id=400;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_auto_inc.test:54
insert into t1 values(NULL),(NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_auto_inc.test:68
insert into t1 values (NULL),(5),(NULL),(NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_auto_inc.test:69
insert into t1 values (500),(NULL),(502),(NULL),(600);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_auto_inc.test:73
set @@insert_id=600;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_auto_inc.test:76
insert into t1 values(600),(NULL),(NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_auto_inc.test:97
insert into t1 values(2),(12),(22),(32),(42);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_auto_inc.test:100
insert into t1 values (NULL),(NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_auto_inc.test:101
insert into t1 values (3),(NULL),(NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_auto_inc.test:122
CREATE TABLE t1 (id INT NOT NULL AUTO_INCREMENT KEY) ENGINE=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_backup_epoch.test:53
create table ticker (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:7
call mtr.add_suppression("Got error 146 - 'Lock timed out; Retry transaction' during COMMIT");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:15
CREATE TABLE `t1` (
  `nid` int NOT NULL default 0,
  `nom` char(4) default NULL,
  `prenom` char(4) default NULL,
 PRIMARY KEY  (`nid`)) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:21
INSERT INTO t1 VALUES(1,"XYZ1","ABC1");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:22
select * from t1 order by nid;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:28
call mtr.add_suppression(".*coordinator and worker threads are stopped.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:33
INSERT INTO t1 VALUES(1,"XYZ2","ABC2");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:45
insert into t1 values(1,"AA", "AA");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:46
insert into t1 values(2,"BB", "BB");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:47
insert into t1 values(3,"CC", "CC");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:48
insert into t1 values(4,"DD", "DD");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:52
delete from t1 where nid = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:53
insert into t1 values (1,"A2", "A2");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:56
update t1 set nom="B2" where nid = 2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:57
delete from t1 where nid = 2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:60
update t1 set nom = "D2" where nid = 4;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:61
delete from t1 where nid = 4;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:62
insert into t1 values (4, "D3", "D3");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:63
update t1 set nom = "D4" where nid = 4;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:66
insert into t1 values (5, "EE", "EE");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:67
delete from t1 where nid = 5;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:81
CREATE TABLE `t1` (
  `nid` int NOT NULL default '0',
  `nom` char(4) default NULL,
  `prenom` char(4) default NULL
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:87
INSERT INTO t1 VALUES(1,"XYZ1","ABC1"),(2,"AAA","BBB"),(3,"CCC","DDD");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:97
INSERT INTO t1 VALUES(4,"EEE","FFF");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:107
UPDATE t1 set nid=nid+1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:108
UPDATE t1 set nom="CCP" where nid = 4;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:125
CREATE TABLE `t1` (
  `prid` int unsigned NOT NULL,
  `id_type` enum('IMSI','SIP') NOT NULL,
  `fkimssub` varchar(50) NOT NULL,
  `user_id` varchar(20) DEFAULT NULL,
  `password` varchar(20) DEFAULT NULL,
  `ptg_nbr` varchar(20) DEFAULT NULL,
  `old_tmsi` int unsigned DEFAULT NULL,
  `new_tmsi` int unsigned DEFAULT NULL,
  `dev_capability` int unsigned DEFAULT NULL,
  `dev_oid` bigint unsigned DEFAULT NULL,
  `lac_cell_id` bigint unsigned DEFAULT NULL,
  `ms_classmark1` int unsigned DEFAULT NULL,
  `cipher_key` int unsigned DEFAULT NULL,
  `priid_master` int unsigned DEFAULT NULL,
  PRIMARY KEY (`prid`),
  UNIQUE KEY `fkimssub` (`fkimssub`,`ptg_nbr`) USING HASH
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:144
INSERT INTO `t1` VALUES (183342,'IMSI','config3_sub_2Privates_3Publics_imssub_36668','user_id_73336','user_id_73336','73336',NULL,NULL,NULL,123456789,NULL,NULL,NULL,NULL),(47617,'IMSI','config3_sub_2Privates_3Publics_imssub_9523','user_id_19046','user_id_19046','19046',NULL,NULL,NULL,123456789,NULL,NULL,NULL,NULL),(200332,'IMSI','config3_sub_2Privates_3Publics_imssub_40066','user_id_80132','user_id_80132','80132',NULL,NULL,NULL,123456789,NULL,NULL,NULL,NULL),(478882,'IMSI','config3_sub_2Privates_3Publics_imssub_95776','user_id_191552','user_id_191552','191552',NULL,NULL,NULL,123456789,NULL,NULL,NULL,NULL),(490146,'IMSI','config3_sub_2Privates_3Publics_imssub_98029','user_id_196057','user_id_196057','196057',NULL,NULL,NULL,1010,NULL,NULL,NULL,NULL),(499301,'IMSI','config3_sub_2Privates_3Publics_imssub_99860','user_id_199719','user_id_199719','199719',NULL,NULL,NULL,123456789,NULL,NULL,NULL,NULL),(506101,'IMSI','config3_sub_2Privates_3Publics_imssub_101220','user_id_202439','user_id_202439','202439',NULL,NULL,NULL,1010,NULL,NULL,NULL,NULL),(510142,'IMSI','config3_sub_2Privates_3Publics_imssub_102028','user_id_204056','user_id_204056','204056',NULL,NULL,NULL,1010,NULL,NULL,NULL,NULL),(515871,'IMSI','config3_sub_2Privates_3Publics_imssub_103174','user_id_206347','user_id_206347','206347',NULL,NULL,NULL,1010,NULL,NULL,NULL,NULL),(209842,'IMSI','config3_sub_2Privates_3Publics_imssub_41968','user_id_83936','user_id_83936','83936',NULL,NULL,NULL,123456789,NULL,NULL,NULL,NULL),(365902,'IMSI','config3_sub_2Privates_3Publics_imssub_73180','user_id_146360','user_id_146360','146360',NULL,NULL,NULL,1010,NULL,NULL,NULL,NULL),(11892,'IMSI','config3_sub_2Privates_3Publics_imssub_2378','user_id_4756','user_id_4756','4756',NULL,NULL,NULL,123456789,NULL,NULL,NULL,NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:153
update t1 set dev_oid=dev_oid+1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:184
UPDATE t1 SET `nom`="LOCK" WHERE `nid`=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:193
UPDATE t1 SET `nom`="DEAD" WHERE `nid`=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:242
CREATE TABLE t1 (c1 INT KEY) ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:254
INSERT INTO t1 VALUES (11,11),(12,12),(13,13),(14,14);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:261
ALTER TABLE t1 CHANGE c2 c2 TEXT CHARACTER SET utf8mb4;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:262
ALTER TABLE t1 CHANGE c2 c2 BLOB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:267
SELECT * FROM t1 ORDER BY c1 LIMIT 5;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:272
INSERT INTO t1 VALUES (101,NULL),(102,NULL),(103,NULL),(104,NULL),(105,NULL),(106,NULL),(107,NULL),(108,NULL),(109,NULL),(1010,NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:276
SELECT c1 FROM t1 ORDER BY c1 LIMIT 5;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:284
create table t1 (a int primary key,
b00 int,b01 int,b02 int,b03 int,b04 int,b05 int,b06 int,b07 int,
b08 int,b09 int,b10 int,b11 int,b12 int,b13 int,b14 int,b15 int,
b16 int,b17 int,b18 int,b19 int,b20 int,b21 int,b22 int,b23 int,
b24 int,b25 int,b26 int,b27 int,b28 int,b29 int,b30 int,b31 int,
b32 int,b33 int,b34 int,b35 int,b36 int,b37 int,b38 int,b39 int,
b40 int,b41 int,b42 int,b43 int,b44 int,b45 int,b46 int,b47 int,
b48 int,b49 int,b50 int,b51 int,b52 int,b53 int,b54 int,b55 int,
b56 int,b57 int,b58 int,b59 int,b60 int,b61 int,b62 int,b63 int,
b64 int,b65 int,b66 int,b67 int,b68 int,b69 int,b70 int) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:295
insert into t1 (a,b00) values (1,1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:298
update t1 set b00 = 2 where a = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:300
update t1 set b66 = 1 where a = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:304
select b00 from t1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:333
set @v29000 = concat(@v10000,@v10000,@v1000,@v1000,@v1000,@v1000,@v1000,@v1000,@v1000,@v1000,@v1000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:335
insert into t1 (c1,c500) values (1,@v10000), (2,@v10000), (3,@v10000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:339
alter table t1 algorithm=inplace, add column c502 varchar(18001);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:343
select length(c500) from t1 order by 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:350
create table t1 (a int primary key, b varchar(29000)) engine = ndb charset=latin1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_basic.test:351
insert into t1 values (1,@v29000), (2,@v29000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch.test:24
create table t1 (pk int primary key, a varchar(8000))
  engine=ndb character set latin1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch.test:26
create table t2 (pk int primary key, a varchar(8000))
  engine=ndb character set latin1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch.test:34
insert into t1 values (1, repeat("I", 80)), (2, repeat("R", 80));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch.test:41
show variables like 'replica_allow_batching';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch.test:54
insert into t1 values (3, repeat("I", 80)), (4, repeat("F", 80));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch.test:55
insert into t2 values (5, repeat("B", 90)), (6, repeat("E", 90));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch.test:65
SELECT @start_exec_count:=@init_wait_exec_complete_count_slave;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch.test:66
SELECT @start_pk_op_count:=@init_pk_op_count_slave;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch.test:74
SELECT @batching_off_execs:=@init_wait_exec_complete_count_slave - @start_exec_count AS 'Exec_count';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch.test:75
SELECT @batching_off_pk_ops:=@init_pk_op_count_slave - @start_pk_op_count AS 'Pk_op_count';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch.test:122
SELECT @batching_on_execs:=@init_wait_exec_complete_count_slave - @start_exec_count AS 'Exec_count';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch.test:123
SELECT @batching_on_pk_ops:=@init_pk_op_count_slave - @start_pk_op_count AS 'Pk_op_count';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch.test:129
SELECT @batching_on_pk_ops = @batching_off_pk_ops AS 'Fair contest';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch.test:130
SELECT @batching_off_pk_ops >=4 as 'Batching can improve matters';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch.test:131
SELECT @batching_on_execs * 2 < @batching_off_execs AS 'replica_allow_batching works';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_handling.test:15
insert into mysql.ndb_replication values ("test", "t1", 0, 7, NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_handling.test:22
insert into test.t1 values (3,3), (4,4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_handling.test:46
update test.t1 set b=30 where a=3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_handling.test:47
update test.t1 set b=40 where a=4;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_handling.test:53
update test.t1 set b=4 where a=4;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_handling.test:82
insert into test.t1 values (6,6),(7,7),(8,8),(9,9),(10,10);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_handling.test:83
insert into test.t1 values (11,11);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_handling.test:84
insert into test.t1 values (12,12);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:13
show variables like 'ndb_replica_batch_size';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:21
set @@SESSION.ndb_replica_batch_size = 32768;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:40
create table t1 (a int primary key, b varchar(7000))
  engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:42
create table t2 (a int primary key, b varchar(7000))
  engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:44
create table t3 (a int primary key, b varchar(7000))
  engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:46
create table t4 (a int primary key, b varchar(7000))
  engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:62
insert into t1 values (1, repeat("B", 7000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:63
insert into t2 values (2, repeat("A", 7000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:64
insert into t2 values (3, repeat("T", 7000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:65
insert into t3 values (4, repeat("C", 7000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:66
insert into t4 values (5, repeat("H", 7000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:67
insert into t1 values (6, repeat("B", 7000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:68
insert into t2 values (7, repeat("A", 7000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:69
insert into t2 values (8, repeat("T", 7000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:70
insert into t3 values (9, repeat("C", 7000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:71
insert into t4 values (0, repeat("H", 7000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:72
update t1 set b = repeat('S', 7000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:73
update t2 set b = repeat('I', 7000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:74
update t3 set b = repeat('Z', 7000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:75
update t4 set b = repeat('E', 7000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:77
delete from t4 where a in (5,0);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:89
SET @start_exec_count = @init_wait_exec_complete_count_slave;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:90
SET @start_pk_op_count = @init_pk_op_count_slave;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:96
SET @low_batch_exec_count = @init_wait_exec_complete_count_slave - @start_exec_count;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:97
SET @low_batch_pk_op_count = @init_pk_op_count_slave - @start_pk_op_count;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:142
SET @large_batch_start_exec_count = @init_wait_exec_complete_count_slave;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:143
SET @large_batch_start_pk_op_count = @init_pk_op_count_slave;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:149
SET @large_batch_exec_count = @init_wait_exec_complete_count_slave - @large_batch_start_exec_count;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:150
SET @large_batch_pk_op_count = @init_pk_op_count_slave - @large_batch_start_pk_op_count;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:156
SELECT @large_batch_exec_count < @low_batch_exec_count AS 'Large batch size execute calls are less';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:157
SELECT @large_batch_pk_op_count < @low_batch_pk_op_count AS 'Large batch size PK ops are less';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:158
SELECT @low_batch_exec_count / @large_batch_exec_count >= 4 AS 'Factor of >=4 for large batch execute calls';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_batch_size.test:159
SELECT @low_batch_pk_op_count / @large_batch_pk_op_count > 1 AS 'Factor of > 1 for large batch PK op';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_api_counters.test:15
CREATE TABLE t1 (a INT PRIMARY KEY, b BLOB, lb LONGBLOB, lt LONGTEXT) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_api_counters.test:17
SELECT variable_value FROM performance_schema.global_status WHERE variable_name = 'Ndb_api_event_bytes_count_injector' INTO @start_event_bytes;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_api_counters.test:19
INSERT INTO t1 VALUES (1, repeat('!', 4096), repeat('@', 65536), repeat('lorem', 65536)),
                      (2, repeat('#', 4096), repeat('$', 65536), repeat('ipsum', 65536));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_api_counters.test:24
SELECT variable_value FROM performance_schema.global_status WHERE variable_name = 'Ndb_api_event_bytes_count_injector' INTO @end_event_bytes;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_api_counters.test:68
SELECT @@log_replica_updates;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_api_counters.test:79
CREATE TABLE t1 (a INT PRIMARY KEY, b BLOB, mb MEDIUMBLOB) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_api_counters.test:81
INSERT INTO t1 VALUES (1, repeat(0x41, 8192), repeat(0x42, 65536)),
                      (2, repeat(0x43, 8192), repeat(0x44, 65536)),
                      (3, repeat(0x45, 8192), repeat(0x46, 65536)),
                      (4, repeat(0x47, 8192), repeat(0x48, 65536));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_api_counters.test:90
SELECT LENGTH(b), LENGTH(mb) FROM t1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_api_counters.test:156
INSERT INTO mysql.ndb_replication VALUES ("test", "t1", 1, 3, NULL, 2, 0);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_api_counters.test:157
INSERT INTO mysql.ndb_replication VALUES ("test", "t1", 2, 3, NULL, 2, 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_api_counters.test:159
SELECT * FROM mysql.ndb_replication ORDER BY server_id;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_api_counters.test:161
CREATE TABLE t1 (a INT PRIMARY KEY, data VARBINARY(2048)) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_api_counters.test:182
SELECT COUNT(a) FROM t1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_api_counters.test:197
SET @per_row_bytes=32+2048;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_api_counters.test:198
SELECT COUNT(a) FROM t1 INTO @row_count;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_api_counters.test:200
SELECT @per_row_bytes*@row_count*0.65 INTO @high_mark;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_format_errors.test:49
CALL mtr.add_suppression("Cannot execute statement: impossible to write to binary log");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_format_errors.test:58
CREATE TABLE t (a VARCHAR(100)) ENGINE = MYISAM;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_format_errors.test:59
CREATE TABLE t_self_logging (a VARCHAR(100)) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_format_errors.test:74
INSERT INTO t_self_logging VALUES (1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_format_errors.test:75
DROP trigger trig_1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_format_errors.test:76
SELECT * FROM t_self_logging  ;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_format_errors.test:77
SELECT * FROM t  ;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_binlog_format_errors.test:80
DROP TABLE t, t_self_logging;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bitfield.test:10
create table t1 ( pk int not null auto_increment primary key, b0 bit(64) not null, b1 bit(64) not null, b2 bit(64) not null, b3
bit(64) not null, b4 bit(64) not null, b5 bit(64) not null, b6 bit(64) not null, b7 bit(64) not null, b8 bit(64) not null, b9 bit(64) not null, b10
bit(64) not null, b11 bit(64) not null, b12 bit(64) not null, b13 bit(64) not null, b14 bit(64) not null, b15 bit(64) not null, b16 bit(64),
b17 bit(64) not null, b18 bit(64) not null, b19 bit(64) not null, b20 bit(64) not null, b21 bit(64) not null, b22 bit(64) not null, b23
bit(64) not null, b24 bit(64) not null, b25 bit(64) not null, b26 bit(64) not null, b27 bit(64) not null, b28 bit(64) not null, b29 bit(64),
b30 bit(64) not null, b31 bit(64) not null, b32 bit(64) not null, b33 bit(64) not null, b34 bit(64) not null, b35 bit(64) not null, b36
bit(64) not null, b37 bit(64) not null, b38 bit(64) not null, b39 bit(64) not null, b40 bit(64) not null, b41 bit(64) not null, b42 bit(64),
b43 bit(64) not null, b44 bit(64) not null, b45 bit(64) not null, b46 bit(64) not null, b47 bit(64) not null, b48 bit(64) not null, b49
bit(64) not null, b50 bit(64) not null, b51 bit(64) not null, b52 bit(64) not null, b53 bit(64) not null, b54 bit(64) not null, b55 bit(64),
b56 bit(64) not null, b57 bit(64) not null, b58 bit(64) not null, b59 bit(64) not null) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bitfield.test:21
insert into t1
(b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,
b10,b11,b12,b13,b14,b15,b16,b17,b18,b19,
b20,b21,b22,b23,b24,b25,b26,b27,b28,b29,
b30,b31,b32,b33,b34,b35,b36,b37,b38,b39,
b40,b41,b42,b43,b44,b45,b46,b47,b48,b49,
b50,b51,b52,b53,b54,b55,b56,b57,b58,b59
) values 
(
X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',
X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',
X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',
X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',
X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',
X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000',X'0000000000000000'
),
(
X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',
X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',
X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',
X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',
X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',
X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF',X'FFFFFFFFFFFFFFFF'
),
(
X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',
X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',
X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',
X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',
X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',
X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000',X'FFFFFFFF00000000'
),
(
X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',
X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',
X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',
X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',
X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',
X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF',X'00000000FFFFFFFF'
)
;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bitfield.test:64
select pk,
hex(b0),hex(b1),hex(b2),hex(b3),hex(b4),hex(b5),hex(b6),hex(b7),hex(b8),hex(b9),
hex(b10),hex(b11),hex(b12),hex(b13),hex(b14),hex(b15),hex(b16),hex(b17),hex(b18),hex(b19),
hex(b20),hex(b21),hex(b22),hex(b23),hex(b24),hex(b25),hex(b26),hex(b27),hex(b28),hex(b29),
hex(b30),hex(b31),hex(b32),hex(b33),hex(b34),hex(b35),hex(b36),hex(b37),hex(b38),hex(b39),
hex(b40),hex(b41),hex(b42),hex(b43),hex(b44),hex(b45),hex(b46),hex(b47),hex(b48),hex(b49),
hex(b50),hex(b51),hex(b52),hex(b53),hex(b54),hex(b55),hex(b56),hex(b57),hex(b58),hex(b59)
 from t1 order by pk;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bitfield.test:74
update t1 set b5 = X'0F0F0F0F0F0F0F0F', b15 = X'F0F0F0F0F0F0F0F0', b25 = X'0F0F0F0F0F0F0F0F', b35 = X'F0F0F0F0F0F0F0F0', b45 = X'0F0F0F0F0F0F0F0F', b55 = X'F0F0F0F0F0F0F0F0';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:11
create table t1 (
  a int not null primary key,
  b text not null
) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:16
insert into t1 values(1, repeat('abc',10));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:17
insert into t1 values(2, repeat('def',200));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:18
insert into t1 values(3, repeat('ghi',3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:20
select 'M', a, sha2(b,256) from t1
order by a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:26
select 'S', a, sha2(b,256) from t1
order by a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:30
update t1 set b = repeat('xyz',3000) where a = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:32
update t1 set b = concat(b,'xyz') where a = 3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:50
create table t1 (
  a int not null primary key,
  b text not null,
  c int,
  d longblob,
  e tinyblob
) engine=ndbcluster;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:65
insert into t1 values (
  0, repeat(@s2,454), 100, repeat(@s2,345), NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:67
insert into t1 values (
  1, repeat(@s0,504), NULL, repeat(@s1,732), repeat(@s1,1));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:69
insert into t1 values (
  2, '', 102, '', repeat(@s2,1));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:71
insert into t1 values (
  3, repeat(@s0,545), 103, repeat(@s2,788), repeat(@s0,1));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:73
insert into t1 values (
  4, repeat(@s1,38), 104, repeat(@s0,260), repeat(@s0,1));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:75
insert into t1 values (
  5, repeat(@s2,12), 105, repeat(@s2,40), repeat(@s1,1));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:77
insert into t1 values (
  6, repeat(@s1,242), 106, NULL, repeat(@s1,1));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:79
insert into t1 values (
  7, repeat(@s1,30), 107, repeat(@s0,161), '');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:81
insert into t1 values (
  8, repeat(@s1,719), 108, repeat(@s2,104), NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:83
insert into t1 values (
  9, repeat(@s2,427), NULL, NULL, NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:86
select 'M', a, sha2(b,256), c, sha2(d,256), sha2(e,256)
from t1 order by a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:92
select 'S', a, sha2(b,256), c, sha2(d,256), sha2(e,256)
from t1 order by a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:116
insert into t1 values ('test','t1',
  'abc',repeat(@s0,10),  11,12,13,14,15);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:118
insert into t1 values ('test','t2',
  'def',repeat(@s1,100), 21,22,23,24,25);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:120
insert into t1 values ('test','t3',
  'ghi',repeat(@s2,1000),31,32,33,34,35);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:122
insert into t1 values ('testtttttttttt','t1',
  'abc',repeat(@s0,10),  11,12,13,14,15);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:124
insert into t1 values ('testttttttttttt','t1',
  'def',repeat(@s1,100), 21,22,23,24,25);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:126
insert into t1 values ('testtttttttttttt','t1',
  'ghi',repeat(@s2,1000),31,32,33,34,35);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:128
insert into t1 values ('t','t11111111111',
  'abc',repeat(@s0,10),  11,12,13,14,15);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:130
insert into t1 values ('t','t111111111111',
  'def',repeat(@s1,100), 21,22,23,24,25);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:132
insert into t1 values ('t','t1111111111111',
  'ghi',repeat(@s2,1000),31,32,33,34,35);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:135
select 'M', db, name, sha2(query,256), node_id, epoch, id, version, type
from t1 order by db, name;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob.test:141
select 'S', db, name, sha2(query,256), node_id, epoch, id, version, type
from t1 order by db, name;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batch_size.test:11
show variables like 'ndb_replica_blob_write_batch_bytes';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batch_size.test:19
set @@SESSION.ndb_replica_blob_write_batch_bytes = 32768;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batch_size.test:35
set ndb_blob_write_batch_bytes = DEFAULT;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batch_size.test:36
set ndb_blob_read_batch_bytes = DEFAULT;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batch_size.test:38
show global variables like 'ndb_replica_blob_write_batch_bytes';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batch_size.test:43
create table t1 (a int primary key, b blob) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batch_size.test:44
create table t2 (a int primary key, b blob) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batch_size.test:58
insert into t1 values
  (1, repeat(x'62', 65024)),
  (2, repeat(x'62', 65024)),
  (3, repeat(x'62', 65024)),
  (4, repeat(x'62', 65024)),
  (5, repeat(x'62', 65024)),
  (6, repeat(x'62', 65024)),
  (7, repeat(x'62', 65024)),
  (8, repeat(x'62', 65024));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batch_size.test:67
insert into t2 values
  (1, repeat(x'63', 65024)),
  (2, repeat(x'63', 65024)),
  (3, repeat(x'63', 65024)),
  (4, repeat(x'63', 65024)),
  (5, repeat(x'63', 65024)),
  (6, repeat(x'63', 65024)),
  (7, repeat(x'63', 65024)),
  (8, repeat(x'63', 65024));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batch_size.test:76
update t1 set b=repeat(x'63', 65024) where a in (1,2,3,4,5,6,7,8);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batch_size.test:77
update t2 set b=repeat(x'62', 65024) where a in (1,2,3,4,5,6,7,8);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batch_size.test:140
SET @high_batch_exec_count = @init_wait_exec_complete_count_slave - @start_exec_count;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batch_size.test:141
SET @high_batch_pk_op_count = @init_pk_op_count_slave - @start_pk_op_count;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batch_size.test:146
SELECT @high_batch_exec_count < @low_batch_exec_count AS 'Large batch size execute calls are less';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batch_size.test:147
SELECT @high_batch_pk_op_count = @low_batch_pk_op_count AS 'Same PK ops';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batch_size.test:148
SELECT @low_batch_exec_count / @high_batch_exec_count >= 8 AS 'Factor of at least >= 8 for large batch';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:10
set @s_batch_size:=@@ndb_batch_size;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:11
set @s_blob_write_batch:=@@ndb_blob_write_batch_bytes;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:12
set @s_blob_read_batch:=@@ndb_blob_read_batch_bytes;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:16
set ndb_batch_size = @batch_sz;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:18
set ndb_blob_write_batch_bytes = @batch_sz;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:20
set ndb_blob_read_batch_bytes = @batch_sz;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:24
set @s_replica_workers:=@@replica_parallel_workers;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:30
show variables like 'ndb_log_update_as_write';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:36
create table tsync (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:38
create table tv (a int primary key, b varbinary(10000)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:39
create table tb1 (a int primary key, b blob) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:40
create table tb2 (a int primary key, b blob, c blob) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:42
insert into tsync values (1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:57
insert into tv values 
  (1, repeat('B', 3000)),
  (2, repeat('B', 3000)),
  (3, repeat('B', 3000)),
  (4, repeat('B', 3000)),
  (5, repeat('B', 3000)),
  (6, repeat('B', 3000)),
  (7, repeat('B', 3000)),
  (8, repeat('B', 3000)),
  (9, repeat('B', 3000)),
  (10, repeat('B', 3000)),
  (11, repeat('B', 3000)),
  (12, repeat('B', 3000)),
  (13, repeat('B', 3000)),
  (14, repeat('B', 3000)),
  (15, repeat('B', 3000)),
  (16, repeat('B', 3000)),
  (17, repeat('B', 3000)),
  (18, repeat('B', 3000)),
  (19, repeat('B', 3000)),
  (20, repeat('B', 3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:91
insert into tb1 values 
  (1, repeat('B', 3000)),
  (2, repeat('B', 3000)),
  (3, repeat('B', 3000)),
  (4, repeat('B', 3000)),
  (5, repeat('B', 3000)),
  (6, repeat('B', 3000)),
  (7, repeat('B', 3000)),
  (8, repeat('B', 3000)),
  (9, repeat('B', 3000)),
  (10, repeat('B', 3000)),
  (11, repeat('B', 3000)),
  (12, repeat('B', 3000)),
  (13, repeat('B', 3000)),
  (14, repeat('B', 3000)),
  (15, repeat('B', 3000)),
  (16, repeat('B', 3000)),
  (17, repeat('B', 3000)),
  (18, repeat('B', 3000)),
  (19, repeat('B', 3000)),
  (20, repeat('B', 3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:125
insert into tb2 values 
  (1, repeat('B', 3000), repeat('J', 3000)),
  (2, repeat('B', 3000), repeat('J', 3000)),
  (3, repeat('B', 3000), repeat('J', 3000)),
  (4, repeat('B', 3000), repeat('J', 3000)),
  (5, repeat('B', 3000), repeat('J', 3000)),
  (6, repeat('B', 3000), repeat('J', 3000)),
  (7, repeat('B', 3000), repeat('J', 3000)),
  (8, repeat('B', 3000), repeat('J', 3000)),
  (9, repeat('B', 3000), repeat('J', 3000)),
  (10, repeat('B', 3000), repeat('J', 3000)),
  (11, repeat('B', 3000), repeat('J', 3000)),
  (12, repeat('B', 3000), repeat('J', 3000)),
  (13, repeat('B', 3000), repeat('J', 3000)),
  (14, repeat('B', 3000), repeat('J', 3000)),
  (15, repeat('B', 3000), repeat('J', 3000)),
  (16, repeat('B', 3000), repeat('J', 3000)),
  (17, repeat('B', 3000), repeat('J', 3000)),
  (18, repeat('B', 3000), repeat('J', 3000)),
  (19, repeat('B', 3000), repeat('J', 3000)),
  (20, repeat('B', 3000), repeat('J', 3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:162
update tv set b=repeat('J', 3000) where a in
 (1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:175
update tb1 set b=repeat('J', 3000) where a in
 (1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:188
update tb2 set b=repeat('J', 3000), c=repeat('C', 3000) where a in
 (1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:206
update tv set b=repeat('C', 3000) where a in (15,16,17,18,19,20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:207
delete from tv where a in (1,2,3,4,5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:208
insert into tv values (21, repeat('B', 3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:209
insert into tv values (22, repeat('B', 3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:210
insert into tv values (23, repeat('B', 3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:211
insert into tv values (24, repeat('B', 3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:212
insert into tv values (25, repeat('B', 3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:225
update tb1 set b=repeat('C', 3000) where a in (15,16,17,18,19,20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:226
delete from tb1 where a in (1,2,3,4,5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:227
insert into tb1 values (21, repeat('B', 3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:228
insert into tb1 values (22, repeat('B', 3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:229
insert into tb1 values (23, repeat('B', 3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:230
insert into tb1 values (24, repeat('B', 3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:231
insert into tb1 values (25, repeat('B', 3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:244
update tb2 set b=repeat('C', 3000), c=repeat('T', 4000) where a in (15,16,17,18,19,20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:245
delete from tb2 where a in (1,2,3,4,5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:246
insert into tb2 values (21, repeat('B', 3000), repeat('S', 4000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:247
insert into tb2 values (22, repeat('B', 3000), repeat('G', 3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:248
insert into tb2 values (23, repeat('B', 3000), repeat('S', 4000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:249
insert into tb2 values (24, repeat('B', 3000), repeat('G', 3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:250
insert into tb2 values (25, repeat('B', 3000), repeat('!', 4000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:269
update tv set b=repeat('B', 3000) where a in (15,16,17,18,19,20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:270
delete from tv where a in (21,22,23,24,25);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:271
insert into tv values (1, repeat('D', 4000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:272
insert into tv values (2, repeat('N', 4000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:273
insert into tv values (3, repeat('B', 3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:274
insert into tv values (4, repeat('D', 5000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:275
insert into tv values (5, repeat('N', 2999));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:277
update tb1 set b=repeat('B', 3000) where a in (15,16,17,18,19,20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:278
delete from tb1 where a in (21,22,23,24,25);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:279
insert into tb1 values (1, repeat('D', 4000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:280
insert into tb1 values (2, repeat('N', 4000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:281
insert into tb1 values (3, repeat('B', 3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:282
insert into tb1 values (4, repeat('D', 5000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:283
insert into tb1 values (5, repeat('N', 2999));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:285
update tb2 set b=repeat('I', 3000), c=repeat('L', 4000) where a in (15,16,17,18,19,20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:286
delete from tb2 where a in (21,22,23,24,25);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:287
insert into tb2 values (1, repeat('F', 4000), repeat('Y', 3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:288
insert into tb2 values (2, repeat('W', 4000), repeat('S', 3500));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:289
insert into tb2 values (3, repeat('P', 3000), repeat('A', 2999));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:290
insert into tb2 values (4, repeat('M', 4500), repeat('L', 4000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:291
insert into tb2 values (5, repeat('C', 2999), repeat('!', 3200));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:308
delete from tv where a in
 (1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:322
delete from tb1 where a in
 (1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:336
delete from tb2 where a in
 (1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:372
create table tv (a varchar(20) character set utf8mb3 primary key,
                 b varbinary(5000)) engine=innodb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:374
create table tb1(a varchar(20) character set utf8mb3 primary key,
                 b varbinary(5000)) engine=innodb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:376
create table tb2(a varchar(20) character set utf8mb3 primary key,
                 b varbinary(5000),
                 c varbinary(5000)) engine=innodb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:389
create table tv (a varchar(20) character set utf8mb3 primary key,
                 b varbinary(5000)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:391
create table tb1(a varchar(20) character set utf8mb3 primary key,
                 b blob) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:393
create table tb2(a varchar(20) character set utf8mb3 primary key,
                 b blob,
                 c blob) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:404
insert into tsync values (2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:405
insert into tv values ("Sync", "Sync");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:406
insert into tb1 values ("Sync", "Sync");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:407
insert into tb2 values ("Sync", "Sync", "Sync");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:408
delete from tv;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:409
delete from tb1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:410
delete from tb2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:419
insert into tv values ("A", repeat('B', 5000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:420
delete from tv where a="a  ";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:421
insert into tv values ("a", repeat('A', 5000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:422
delete from tv where a="A ";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:423
insert into tv values ("A", repeat('H', 5000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:437
insert into tb1 values ("a", repeat('B', 5000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:438
delete from tb1 where a="A";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:439
insert into tb1 values ("a  ", repeat('A', 5000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:440
delete from tb1 where a="A ";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:441
insert into tb1 values ("a", repeat('H', 5000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:456
insert into tb2 values ("a  ", repeat('B', 5000), repeat('C', 5000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:457
delete from tb2 where a="a";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:458
insert into tb2 values ("A ", repeat('A', 5000), repeat('M', 5000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:459
delete from tb2 where a="A";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:460
insert into tb2 values ("a", repeat('H', 5000), repeat('F', 5000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:473
set ndb_batch_size=@s_batch_size;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:475
set ndb_blob_write_batch_bytes=@s_blob_write_batch;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:477
set ndb_blob_read_batch_bytes=@s_blob_read_batch;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_batching.test:487
drop table tsync;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_size.test:13
CREATE TABLE test.t1 (a int primary key,
                      b blob comment "NDB_COLUMN=BLOB_INLINE_SIZE=64",
                      bm mediumblob comment "NDB_COLUMN=BLOB_INLINE_SIZE=700",
                      bl longblob,
                      t text comment "NDB_COLUMN=BLOB_INLINE_SIZE=100",
                      tm mediumtext comment "NDB_COLUMN=BLOB_INLINE_SIZE=512",
                      tl longtext comment "NDB_COLUMN=BLOB_INLINE_SIZE=128")
engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_size.test:23
SELECT inline_size, part_size FROM ndbinfo.blobs WHERE table_name = 't1';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_size.test:29
CREATE TABLE test.t1 (a int primary key,
                      b blob comment "NDB_COLUMN=BLOB_INLINE_SIZE=96",
                      bm mediumblob comment "NDB_COLUMN=BLOB_INLINE_SIZE=456",
                      bl longblob comment "NDB_COLUMN=BLOB_INLINE_SIZE=766",
                      t text,
                      tm mediumtext comment "NDB_COLUMN=BLOB_INLINE_SIZE=255",
                      tl longtext comment "NDB_COLUMN=BLOB_INLINE_SIZE=255") 
engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_size.test:76
SELECT a, sha2(b,256), sha2(bm,256), sha2(bl,256), sha2(t,256), sha2(tm,256), sha2(tl,256) FROM test.t1 ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_size.test:89
UPDATE test.t1 SET
  b=left(b,59000),
  bm=left(bm, 59000),
  bl=left(bl, 59000),
  t=left(t,14000),
  tm=left(tm, 59000),
  tl=left(tl, 59000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_blob_size.test:97
SELECT a, sha2(b,256), sha2(bm,256), sha2(bl,256), sha2(t,256), sha2(tm,256), sha2(tl,256) FROM test.t1 order by a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_break_3_chain.test:37
create table t1(a int primary key, b varchar(50)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_break_3_chain.test:39
insert into t1 values (1,'Summertime');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_break_3_chain.test:45
select * from mysql.ndb_apply_status order by server_id;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_break_3_chain.test:73
insert into test.t1 values (2, "The cotton is high");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_break_3_chain.test:74
insert into test.t1 values (3, "Daddys rich");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:10
create table t1 (a int primary key,
                 b varchar(100) default 'b',
                 c varchar(100)) engine=ndbcluster;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:13
insert into t1 values (1, 'b1', 'c1');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:15
insert into t1 (a, b) values (3, 'b3');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:16
replace into t1 values (5, 'b5', 'c5');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:17
replace into t1 (a) values (6);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:18
replace into t1 (a, c) values (7, 'c7');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:25
replace into t1 (a) values (1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:26
replace into t1 (a, b) values (2, 'b2x');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:27
replace into t1 (a, c) values (3, 'c3x');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:28
replace into t1 (a, b, c) values (5, 'b5x', 'c5x');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:30
replace into t1 (a) values (7);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:38
create table t1 (a int primary key,
                 b varchar(100) default 'b',
                 c varchar(100),
                 d text,
                 e text) engine=ndbcluster;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:43
insert into t1 values (1, 'b1', 'c1', 'd1', 'e1');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:45
insert into t1 (a, b, d) values (3, 'b3', 'd3');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:46
replace into t1 values (5, 'b5', 'c5', 'd5', 'e5');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:48
replace into t1 (a, c, e) values (7, 'c7', 'e7');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:56
replace into t1 (a, b, d) values (2, 'b2x', 'd2x');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:57
replace into t1 (a, c, e) values (3, 'c3x', 'e3x');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:58
replace into t1 (a, b, c, d, e) values (5, 'b5x', 'c5x', 'd5x', 'e5x');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_bug22045.test:60
replace into t1 (a, e) values (7, 'e7x');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:9
call mtr.add_suppression('Replica can not handle replication events with the checksum that source is configured to log');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:10
call mtr.add_suppression('Replication event checksum verification failed');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:12
call mtr.add_suppression('Relay log write failure: could not queue event from source');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:13
call mtr.add_suppression('Event crc check failed! Most likely there is event corruption');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:14
call mtr.add_suppression('Replica SQL for channel \'\': Error initializing relay log position: I/O error reading event at position .*, Error_code: MY-013117');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:15
call mtr.add_suppression('Source is configured to log replication events with checksum, but will not send such events to replicas that cannot process');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:22
set @master_save_binlog_checksum= @@global.binlog_checksum;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:25
select @@global.binlog_checksum as 'must be CRC32 because of the command line option';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:27
select @@session.binlog_checksum as 'no session var';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:29
select @@global.source_verify_checksum  as 'must be zero because of default';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:31
select @@session.source_verify_checksum  as 'no session var';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:35
set @slave_save_binlog_checksum= @@global.binlog_checksum;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:36
set @save_replica_sql_verify_checksum = @@global.replica_sql_verify_checksum;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:38
select @@global.replica_sql_verify_checksum  as 'must be one because of default';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:40
select @@session.replica_sql_verify_checksum  as 'no session var';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:92
select count(*) as zero from t1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:98
insert into t1 values (1)  ;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:131
set @@session.debug='d,simulate_checksum_test_failure';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:134
set @@session.debug='';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:152
START REPLICA io_thread;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:182
select count(*) as 'must be zero' from t2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:201
create table t3 (a int, b char(5)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:210
select count(*) as 'must be zero' from t3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_checksum.test:229
select count(*) as 'must be one' from t3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular.test:18
CREATE TABLE t1 (a int key, b int) ENGINE=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular.test:29
INSERT INTO t1 VALUES (2,3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch.test:15
SHOW VARIABLES LIKE "server_id";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch.test:17
SET auto_increment_increment = 2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch.test:24
SET auto_increment_offset = 2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch.test:35
CREATE TABLE t1 (a INT NOT NULL AUTO_INCREMENT, b VARCHAR(100), c INT NOT NULL, PRIMARY KEY(a)) ENGINE=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch.test:58
INSERT INTO t1(b,c) VALUES('master',1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch.test:60
INSERT INTO t1(b,c) VALUES('master1',1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch.test:62
INSERT INTO t1(b,c) VALUES('slave',1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch.test:64
INSERT INTO t1(b,c) VALUES('slave1',1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch.test:94
INSERT INTO t1(b,c) VALUES('master',2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch.test:96
INSERT INTO t1(b,c) VALUES('master1',2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch.test:98
INSERT INTO t1(b,c) VALUES('slave',2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch.test:100
INSERT INTO t1(b,c) VALUES('slave1',2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch.test:131
INSERT INTO t1(b,c) VALUES('master',3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch.test:133
INSERT INTO t1(b,c) VALUES('master1',3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch.test:135
INSERT INTO t1(b,c) VALUES('slave',3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch.test:137
INSERT INTO t1(b,c) VALUES('slave1',3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch_rep_status.test:18
select variable_name, variable_value from performance_schema.global_status
  where variable_name='Ndb_slave_max_replicated_epoch';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch_rep_status.test:29
create table t1 (a int primary key, b varchar(100)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch_rep_status.test:30
insert into t1 values (1, "Venice");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch_rep_status.test:39
insert into t1 values (2, "Death");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch_rep_status.test:47
select server_id from mysql.ndb_apply_status order by server_id;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch_rep_status.test:59
select
    count(1)
  from
    performance_schema.global_status,
    mysql.ndb_apply_status
  where
    server_id = 1
    and
    variable_name='Ndb_slave_max_replicated_epoch'
    and
    variable_value = epoch;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch_rep_status.test:186
insert into test.t1 values (3, "From the Sea");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch_rep_status.test:195
select
    count(1)
  from
    performance_schema.global_status,
    mysql.ndb_apply_status
  where
    server_id = 1
    and
    variable_name='Ndb_slave_max_replicated_epoch'
    and
    variable_value = epoch into @result;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch_rep_status.test:206
select @result;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch_rep_status.test:220
show status like 'Ndb_slave_max_replicated_epoch';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch_rep_status.test:222
select * from mysql.ndb_binlog_index;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch_rep_status.test:225
SHOW BINLOG EVENTS IN 'master-bin.000001';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch_rep_status.test:238
SHOW BINLOG EVENTS IN 'master-bin.000002';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch_rep_status.test:280
insert into test.t1 values (4, "Brooke");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch_rep_status.test:288
insert into test.t1 values (5, "Rupert");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_2ch_rep_status.test:298
select
    count(1)
  from
    performance_schema.global_status,
    mysql.ndb_apply_status
  where
    server_id = 3
    and
    variable_name='Ndb_slave_max_replicated_epoch'
    and
    variable_value = epoch;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_apply_status.test:25
SELECT @@ndb_log_orig;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_apply_status.test:26
SELECT @@ndb_log_apply_status;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_apply_status.test:63
CREATE TABLE t1 (a INT PRIMARY KEY, b INT) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_apply_status.test:72
select server_id, log_name from mysql.ndb_apply_status order by server_id;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_apply_status.test:78
select inserts, updates, deletes, schemaops, orig_server_id from mysql.ndb_binlog_index order by position,orig_epoch;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_circular_simplex.test:5
CREATE TABLE t1 (a int key, b int) ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_cmp_varchar_charset.test:17
create table t1
    (id varchar(50) NOT NULL,
     str varchar(50) NOT NULL,
     primary key (`id`,`str`))
engine = ndb default charset=latin1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_cmp_varchar_charset.test:24
insert into t1(id, str) values ("1","one                   ");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_cmp_varchar_charset.test:29
select "'one' IS EQUAL 'one  ...'" from dual where "one" = "one      ";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_cmp_varchar_charset.test:30
select concat("<<<",str,">>>") from t1 where str = "one" and id="1";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_cmp_varchar_charset.test:31
select concat("<<<",str,">>>") from t1 where str = "one";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_cmp_varchar_charset.test:52
update t1 set str="one" where id="1";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_cmp_varchar_charset.test:53
select concat("<<<",str,">>>") from t1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_cmp_varchar_charset.test:64
update t1 set str="one                   " where id="1";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:22
insert into mysql.ndb_replication values ("test", "t1_old", 0, 7, "NDB$OLD(X)");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:23
insert into mysql.ndb_replication values ("test", "t1_max", 0, 7, "NDB$MAX(X)");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:24
insert into mysql.ndb_replication values ("test", "t1_max_delete_win", 0, 7, "NDB$MAX_DELETE_WIN(X)");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:26
create table `t1_old$EX`
  (server_id int unsigned,
   master_server_id int unsigned,
   master_epoch bigint unsigned,
   count int unsigned,
   a int not null,
   primary key(server_id, master_server_id, master_epoch, count)) engine ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:34
create table `t1_max$EX`
  (server_id int unsigned,
   master_server_id int unsigned,
   master_epoch bigint unsigned,
   count int unsigned,
   a int not null,
   primary key(server_id, master_server_id, master_epoch, count)) engine ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:42
create table `t1_max_delete_win$EX`
  (server_id int unsigned,
   master_server_id int unsigned,
   master_epoch bigint unsigned,
   count int unsigned,
   a int not null,
   primary key(server_id, master_server_id, master_epoch, count)) engine ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:50
create table t1_old (a int primary key, b varchar(32), X int unsigned) engine = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:51
create table t1_max (a int primary key, b varchar(32), X int unsigned) engine = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:52
create table t1_max_delete_win (a int primary key, b varchar(32), X int unsigned) engine = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:59
insert into t1_old values (1, 'Initial X=1', 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:60
insert into t1_max values (1, 'Initial X=1', 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:61
insert into t1_max_delete_win values (1, 'Initial X=1', 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:65
update t1_old set X = 2, b='Slave X=2';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:66
update t1_max set X = 2, b='Slave X=2';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:67
update t1_max_delete_win set X = 2, b='Slave X=2';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:70
update t1_old set X = 3, b='Master X=3';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:71
update t1_max set X = 3, b='Master X=3';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:72
update t1_max_delete_win set X = 3, b='Master X=3';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:77
select * from t1_old;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:78
select * from t1_max;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:79
select * from t1_max_delete_win;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:88
update t1_old set X = 4, b='Slave X=4';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:89
update t1_max set X = 4, b='Slave X=4';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:90
update t1_max_delete_win set X = 4, b='Slave X=4';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:93
delete from t1_old;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:94
delete from t1_max;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:95
delete from t1_max_delete_win;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:111
drop table t1_old, t1_max, t1_max_delete_win;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:125
create table t1_old (a int primary key, b longtext, X int unsigned) engine = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:126
create table t1_max (a int primary key, b longtext, X int unsigned) engine = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:127
create table t1_max_delete_win (a int primary key, b longtext, X int unsigned) engine = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:135
insert into t1_old values (1, repeat('Initial X=1',1000), 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:136
insert into t1_max values (1, repeat('Initial X=1',1000), 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:137
insert into t1_max_delete_win values (1, repeat('Initial X=1',1000), 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:141
update t1_old set X = 2, b=repeat('Slave X=2',1001);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:142
update t1_max set X = 2, b=repeat('Slave X=2',1001);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:143
update t1_max_delete_win set X = 2, b=repeat('Slave X=2',1001);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:146
update t1_old set X = 3, b=repeat('Master X=3',1002);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:147
update t1_max set X = 3, b=repeat('Master X=3',1002);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:148
update t1_max_delete_win set X = 3, b=repeat('Master X=3',1002);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:153
select a, left(b, 20), length(b), X from t1_old;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:154
select a, left(b, 20), length(b), X from t1_max;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:155
select a, left(b, 20), length(b), X from t1_max_delete_win;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:167
update t1_old set X = 3, b=repeat('Master X=3', 1002);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:173
update t1_old set X = 4, b=repeat('Slave X=4',2000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:174
update t1_max set X = 4, b=repeat('Slave X=4',2000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:175
update t1_max_delete_win set X = 4, b=repeat('Slave X=4',2000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:212
drop table t1_max;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:213
create table t1_max (a int primary key, b int, c longtext, d longtext, X int unsigned) engine = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:215
insert into t1_max values (1, 1, repeat("B", 10000), repeat("E", 10001), 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:216
insert into t1_max values (2, 2, repeat("A", 10002), repeat("T", 10003), 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:222
update t1_max set X=20;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:225
select a,b,SHA2(c,256),length(c), SHA2(d,256), length(d), X from t1_max order by a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:229
update t1_max set c=repeat("Z", 10006), d=repeat("I", 10005), X=2 where a=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:238
delete from t1_max where a=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:247
insert into t1_max values (1, 1, repeat("R", 10004), repeat("A", 10007), 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:270
insert into mysql.ndb_replication values ("test", "t2_max", 0, 7, "NDB$MAX(X)");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:272
create table `t2_max$EX`
  (server_id int unsigned,
   master_server_id int unsigned,
   master_epoch bigint unsigned,
   count int unsigned,
   a int not null,
   primary key(server_id, master_server_id, master_epoch, count)) engine ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:280
create table t2_max (a int primary key, b int, X bigint unsigned) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:282
insert into t2_max values (1,1,10), (2,2,10), (3,3,10), (4,4,10), (5,5,10);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:292
update t2_max set b=b+1, X=1 where a=3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:293
update t1_max set c=repeat("R", 10008), d=repeat("A", 10009), X = 21 where a=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:301
select a,b,left(c,1), length(c), left(d,1), length(d), X from t1_max where a=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:302
select * from t2_max order by a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:310
drop table t1_old, `t1_old$EX`, t1_max, `t1_max$EX`, t1_max_delete_win, `t1_max_delete_win$EX`;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:311
delete from mysql.ndb_replication;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:316
insert into mysql.ndb_replication values ("test", "t1allsame", 0, 7, "NDB$MAX(X)");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:320
insert into mysql.ndb_replication values ("test", "t2diffex", 1, 7, "NDB$OLD(X)");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:321
insert into mysql.ndb_replication values ("test", "t2diffex", 3, 7, "NDB$MAX(X)");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:328
insert into mysql.ndb_replication values ("test", "t3oneex", 3, 7, "NDB$EPOCH()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:348
create table t1allsame(a int primary key, b varchar(200), X int unsigned) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:349
create table t2diffex(a int primary key, b varchar(200), X int unsigned) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:351
create table t3oneex(a int primary key, b varchar(200)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:364
call mtr.add_suppression("Replica: .* No extra row author bits in table.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:365
call mtr.add_suppression("Failed to setup binlogging for table 'test.t3oneex'");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:366
call mtr.add_suppression("Distribution of CREATE TABLE 'test.t3oneex' failed");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:390
insert into mysql.ndb_replication values ("test", "t1", 0, 7, "NDB$MAX(X)");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:404
create table test.t1 (a int, b int, c int, d int, e int, X int unsigned,
                      primary key(a,b,c)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:409
insert into test.t1 values (1,1,1,1,1,1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:412
update test.t1 set X=0 where a=1 and b=1 and c=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:517
create table test.t1 (server_id int unsigned,
                      master_server_id int unsigned,
                      master_epoch bigint unsigned,
                      count int unsigned,
                      d int, e int, X int unsigned,
                      primary key(server_id, master_server_id,
                                  master_epoch, count)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:527
insert into test.t1 values (1,1,1,1,1,1,1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:530
update test.t1 set X=0 where server_id=1 and master_server_id=1 and master_epoch=1 and count=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:544
call mtr.add_suppression("Replica: exceptions table .* has wrong definition .*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:585
insert into mysql.ndb_replication values ("test", "t2%", 1, 7, "NDB$EPOCH()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:596
create table test.t2 (
a int primary key,
b varchar(100)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:604
select count(*) from test.server_error_log where line like '%Replica%t2$EX is exceptions table: not using conflict function%';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:606
select count(*) from test.server_error_log where line like '%Replica%test.t2 using conflict_fn NDB$EPOCH%';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic.test:609
drop table test.server_error_log;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:21
insert into mysql.ndb_replication values ("test", "t1_max_ins", 0, 7, "NDB$MAX_INS(X)");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:22
insert into mysql.ndb_replication values ("test", "t1_max_del_win_ins", 0, 7, "NDB$MAX_DEL_WIN_INS(X)");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:52
create table t1_max_ins (a int primary key, b varchar(32), X int unsigned) engine = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:53
create table t1_max_del_win_ins (a int primary key, b varchar(32), X int unsigned) engine = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:62
insert into t1_max_ins values (1, 'Initial X=1', 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:63
insert into t1_max_del_win_ins values (1, 'Initial X=1', 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:68
select * from t1_max_ins order by a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:69
select * from t1_max_del_win_ins order by a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:75
insert into t1_max_ins values (2, 'Slave X=2', 2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:76
insert into t1_max_del_win_ins values (2, 'Slave X=2', 2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:81
insert into t1_max_ins values (2, 'Master X=20', 20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:82
insert into t1_max_del_win_ins values (2, 'Master X=20', 20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:100
insert into t1_max_ins values (3, 'Slave X=30', 30);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:101
insert into t1_max_del_win_ins values (3, 'Slave X=30', 30);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:106
insert into t1_max_ins values (3, 'Master X=3', 3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:107
insert into t1_max_del_win_ins values (3, 'Master X=3', 3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:125
drop table t1_max_ins, t1_max_del_win_ins;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:137
create table t1_max_ins (a int primary key, b longtext, X int unsigned) engine = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:138
create table t1_max_del_win_ins (a int primary key, b longtext, X int unsigned) engine = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:147
insert into t1_max_ins values (1, repeat('Initial X=1 ',1000), 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:148
insert into t1_max_del_win_ins values (1, repeat('Initial X=1 ',1000), 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:152
insert into t1_max_ins values (2, repeat('Slave X=2 ',2000), 2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:153
insert into t1_max_del_win_ins values (2, repeat('Slave X=2 ',2000), 2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:154
insert into t1_max_ins values (3, repeat('Slave X=30 ',3000), 30);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:155
insert into t1_max_del_win_ins values (3, repeat('Slave X=30', 3000), 30);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:159
insert into t1_max_ins values (2, repeat('Master X=20 ',2000), 20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:160
insert into t1_max_del_win_ins values (2, repeat('Master X=20 ',2000), 20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:162
insert into t1_max_ins values (3, repeat('Master X=3 ',3000), 3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:163
insert into t1_max_del_win_ins values (3, repeat('Master X=3 ',3000), 3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:168
select a, left(b, 25), length(b), X from t1_max_ins order by a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:169
select a, left(b, 25), length(b), X from t1_max_del_win_ins order by a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:195
insert into t1_max_ins values (1, repeat('Initial X=1',1000), 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:196
insert into t1_max_del_win_ins values (1, repeat('Initial X=1',1000), 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:200
update t1_max_ins set X = 20, b=repeat('Slave X=20',2000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:201
update t1_max_del_win_ins set X = 20, b=repeat('Slave X=20',2000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:204
update t1_max_ins set X = 2, b=repeat('Master X=2',2000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:205
update t1_max_del_win_ins set X = 2, b=repeat('Master X=2',2000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:210
select a, left(b, 20), length(b), X from t1_max_ins order by a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:211
select a, left(b, 20), length(b), X from t1_max_del_win_ins order by a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:218
update t1_max_ins set X = 30, b=repeat('Master X=30',3000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:219
update t1_max_del_win_ins set X = 30, b=repeat('Master X=30',3000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:238
update t1_max_ins set X = 4, b=repeat('Slave X=4',2000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:239
update t1_max_del_win_ins set X = 4, b=repeat('Slave X=4',2000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:242
delete from t1_max_ins;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:243
delete from t1_max_del_win_ins;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:270
drop table t1_max_ins;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:271
create table t1_max_ins (a int primary key, b int, c longtext, d longtext, X int unsigned) engine = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:273
insert into t1_max_ins values (1, 1, repeat("B", 10000), repeat("E", 10001), 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:274
insert into t1_max_ins values (2, 2, repeat("A", 10002), repeat("T", 10003), 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:280
update t1_max_ins set X=20;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:283
select a,b,SHA2(c,256),length(c), SHA2(d,256), length(d), X from t1_max_ins order by a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:287
update t1_max_ins set c=repeat("Z", 10006), d=repeat("I", 10005), X=2 where a=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:298
delete from t1_max_ins where a=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:307
insert into t1_max_ins values (1, 1, repeat("R", 10004), repeat("A", 10007), 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:345
insert into t1_max_ins values (3, 3, repeat("R", 3000), repeat("A", 3000), 3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:354
insert into t1_max_ins values (3, 3, repeat("MAX_INS", 3000), repeat("Success", 3000), 30);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:362
select a,b,left(c,7), length(c), left(d,7), length(d), X from t1_max_ins where a=3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_basic_insert.test:372
drop table t1_max_ins, `t1_max_ins$EX`, t1_max_del_win_ins, `t1_max_del_win_ins$EX`;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:19
select @primary_server_id:=(variable_value+0)
       from performance_schema.global_variables
       where variable_name like 'server_id';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:23
select @primary_server_port:=(variable_value+0)
       from performance_schema.global_variables
       where variable_name like 'port';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:29
call mtr.add_suppression("Source is configured to log replication events with checksum");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:30
call mtr.add_suppression("Request to stop replica SQL Thread received while applying a group that has non-transactional changes; waiting for completion of the group");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:34
select @secondary_server_id:=(variable_value+0)
       from performance_schema.global_variables
       where variable_name like 'server_id';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:38
select @secondary_server_port:=(variable_value+0)
       from performance_schema.global_variables
       where variable_name like 'port';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:89
drop table if exists mysql.ndb_replication;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:104
("test", "t1", 0, 7, "NDB\$EPOCH2()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:122
create table test.t1 (
  k int primary key,
  v int,
  c varchar(2000)) engine=ndb character set latin1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:142
insert into test.t1 values 
  (1,10, "Swimming"),
  (2,20, "Cycling"),
  (3,30, "Running"),
  (4,40, "Triathlon");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:155
select * from test.t1 order by k;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:174
delete from t1 where k=3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:183
insert into t1 values (3,31, "Judo");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:240
DELETE from test.t1 where k=4;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:253
INSERT into test.t1 values (4, 440, "Fell running");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:293
INSERT into test.t1 values (4, 4444, "Cyclo-cross");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:345
UPDATE test.t1 SET c="Bathing" where k=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:369
update test.t1 SET c="Paddling" where k=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:423
DELETE from test.t1 where k=2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:447
INSERT into test.t1 VALUES (2, 22, "Rock-climbing");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:500
insert into test.t1 values (5, 50, "Disco dancing");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:510
insert into test.t1 values (5, 500, "Line dancing");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:525
update test.t1 set v=v+5 where k=5;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:533
delete from test.t1 where k=5;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:678
update test.t1 set c="Capoiera" where c="Judo";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:690
update test.t1 set c="Wing chun" where c="Judo";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:725
insert into test.t1 values (6, 60, "Cigars");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:726
insert into test.t1 values (7, 70, "Whisky");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:739
delete from test.t1 where k=7;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:744
delete from test.t1 where k=6;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:765
insert into test.t1 values (6,66, "Snuff");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:778
update test.t1 set c="Tawny Port" where c="Whisky";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:802
delete from test.t1 where k in (3, 6);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:842
update test.t1 set c="Loafing" where k=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:848
update test.t1 set c="Idling" where k=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:867
SELECT @ndb_last_conflict_epoch:= VARIABLE_VALUE FROM performance_schema.global_status WHERE VARIABLE_NAME LIKE "NDB_CONFLICT_LAST_CONFLICT_EPOCH";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:868
SELECT @ndb_last_stable_epoch:=VARIABLE_VALUE FROM performance_schema.global_status WHERE VARIABLE_NAME LIKE "NDB_CONFLICT_LAST_STABLE_EPOCH";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:869
SELECT @ndb_max_replicated_epoch:=VARIABLE_VALUE FROM performance_schema.global_status WHERE VARIABLE_NAME LIKE "NDB_SLAVE_MAX_REPLICATED_EPOCH";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:875
SELECT (@ndb_last_conflict_epoch+0) <= (@ndb_max_replicated_epoch+0) AS SECONDARY_IS_CURRENTLY_CONFLICT_FREE;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:876
SELECT (@ndb_last_stable_epoch+0) < (@ndb_max_replicated_epoch+0) AS STABLE_EPOCH_LAGS_MAX_REPLICATED_EPOCH;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:877
SELECT (@ndb_last_stable_epoch+0) = (@ndb_max_replicated_epoch+0) AS STABLE_EPOCH_IS_MAX_REPLICATED_EPOCH;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch2_extra.test:920
delete from test.t1 where k >=10;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch_extended_exceptions_table.test:54
call mtr.add_suppression("Exceptions table *");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch_extended_exceptions_table.test:70
create table test.t1 (
  a int not null,
  b int not null,
  c varchar(2000),
  primary key (a,b)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch_extended_exceptions_table.test:126
create table test.t1 (
  a int not null,
  b int not null,
  c varchar(2000),
  primary key (a,b)) engine=ndb CHARACTER SET latin1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_epoch_extended_exceptions_table.test:181
create table test.t2 (
  x int default 21,
  a int not null,
  b int not null,
  c int,
  d varchar(2000),
  e int,
  primary key(a,b)) engine=ndb CHARACTER SET latin1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max.test:19
create table `test`.`t1$EX`
  (server_id int unsigned,
   master_server_id int unsigned,
   master_epoch bigint unsigned,
   count int unsigned,
   a int not null,
   d varchar(9) not null,
   primary key(server_id, master_server_id, master_epoch, count)) engine ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max.test:34
set @save_luaw = @@global.ndb_log_update_as_write;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max.test:35
set @save_luo = @@global.ndb_log_updated_only;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max.test:39
insert into mysql.ndb_replication values ("test", "t1", 0, NULL, "NDB$MAX(X)");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max.test:58
update mysql.ndb_replication set binlog_type=7;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max.test:68
update mysql.ndb_replication set binlog_type=3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max.test:77
update mysql.ndb_replication set binlog_type=6;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max.test:79
create table t1 (a int, b varchar(32), X bigint unsigned, d varchar(9), primary key (a, d)) engine ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max.test:81
insert into t1 values (1, "Master row 1 at X=1", 1, "1:1");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max.test:82
insert into t1 values (2, "Master row 2 at X=1", 1, "2:1");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max.test:83
insert into t1 values (3, "Master row 3 at X=1", 1, "3:1");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max.test:90
update t1 set b='Blah' where a=1 and d="1:1";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max.test:94
call mtr.add_suppression(".*missing info necessary for conflict detection.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max.test:95
call mtr.add_suppression(".Could not execute.*rows event on table.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max.test:96
call mtr.add_suppression(".*error 1610.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max.test:113
delete from t1 where a=3 and d="3:1";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max_del_win_ins_1.test:40
insert into mysql.ndb_replication values ("test", "t1", 0, 0, "NDB$MAX_DEL_WIN_INS(X)");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max_del_win_ins_1.test:73
set @save_lum = @@global.ndb_log_update_minimal;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max_del_win_ins_1.test:79
update mysql.ndb_replication set binlog_type=8;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max_del_win_ins_1.test:86
update mysql.ndb_replication set binlog_type=9;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max_delete_win.test:39
insert into mysql.ndb_replication values ("test", "t1", 0, NULL, "NDB$MAX_DELETE_WIN(X)");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_max_ins_1.test:40
insert into mysql.ndb_replication values ("test", "t1", 0, 0, "NDB$MAX_INS(X)");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_old.test:39
insert into mysql.ndb_replication values ("test", "t1", 0, NULL, "NDB$OLD(X)");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:79
create table test.t1 (
  a int primary key,
  b varchar(2000)) engine=ndb character set latin1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:83
create table test.t2 (
  a int primary key,
  b varchar(2000)) engine=ndb character set latin1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:91
insert into test.t1 values
 (1, "Initial data 1"),
 (2, "Initial data 2"),
 (3, "Initial data 3"),
 (4, "Initial data 4"),
 (5, "Initial data 5"),
 (6, "Initial data 6"),
 (7, "Initial data 7"),
 (8, "Initial data 8"),
 (9, "Initial data 9"),
 (10, "Initial data 10");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:103
insert into test.t2 values
 (1, "Initial data 1"),
 (2, "Initial data 2"),
 (3, "Initial data 3"),
 (4, "Initial data 4"),
 (5, "Initial data 5"),
 (6, "Initial data 6"),
 (7, "Initial data 7"),
 (8, "Initial data 8"),
 (9, "Initial data 9"),
 (10, "Initial data 10");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:131
update test.t1 set b="Primary first change 1" where a=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:132
update test.t1 set b="Primary first change 2" where a=2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:138
select * from test.t1 where a = 1 for update;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:139
update test.t2 set b="Secondary first change 3" where a=3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:194
update test.t1 set b="Initial data 1" where a=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:195
update test.t1 set b="Initial data 2" where a=2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:196
update test.t2 set b="Initial data 3" where a=3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:482
create table test.t3 (
  a int primary key,
  b varchar(2000),
  c int not null unique,
  d int,
  key(d)) engine=ndb character set latin1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:494
insert into test.t3 values
 (1, "Initial data 1", 1, 1),
 (2, "Initial data 2", 2, 2),
 (3, "Initial data 3", 3, 3),
 (4, "Initial data 4", 4, 4),
 (5, "Initial data 5", 5, 5),
 (6, "Initial data 6", 6, 6),
 (7, "Initial data 7", 7, 7),
 (8, "Initial data 8", 8, 8),
 (9, "Initial data 9", 9, 9),
 (10, "Initial data 10", 10, 10);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:519
update test.t3 set b="Primary first change 1" where a=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:520
update test.t3 set b="Primary first change 2" where a=2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:526
select * from test.t3 where c = 1 for update;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:581
update test.t3 set b="Initial data 1" where a=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:582
update test.t3 set b="Initial data 2" where a=2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:612
select * from test.t3 where d = 1 for update;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:698
select * from test.t3 where  b like "Initial data 1" for update;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conflict_read_tracking.test:765
drop table test.t1, test.t2, test.t3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conv_blob.test:9
CREATE TABLE t1 (
  id int(11) NOT NULL,
  value varbinary(4000),  
PRIMARY KEY (id)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conv_blob.test:29
CREATE TABLE t1 (
  id int(11) NOT NULL,
  value blob,          
PRIMARY KEY (id)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conv_blob.test:42
insert into t1(id,value) values(3,repeat(0x23,240));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conv_blob.test:43
update t1 set value=repeat(0x24,240) where id=3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conv_blob.test:44
update t1 set value=repeat(0x25,250) where id=3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conv_blob.test:45
update t1 set value=repeat(0x30,400) where id=3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conv_blob.test:46
update t1 set value=repeat(0x32,320) where id=3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conv_blob.test:47
update t1 set value=repeat(0x33,330) where id=3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conv_blob.test:54
select id, length(value), value from test.t1 where id=3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conv_blob.test:57
delete from test.t1 where id=3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conv_blob.test:68
insert into t1(id,value) values(3,repeat('D',2000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conv_blob.test:69
update t1 set value=repeat('P',256);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_conv_blob.test:77
update t1 set value=repeat('S', 2000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ctype_ucs2_def.test:22
CREATE TABLE `t1` ( `nid` int NOT NULL default '0',
                    `nom` char(4) default NULL,
                    `prenom` char(4) default NULL,
                    PRIMARY KEY  (`nid`))
    ENGINE=ndbcluster;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:75
SELECT DISTINCT FILE_NAME, FILE_TYPE, TABLESPACE_NAME, LOGFILE_GROUP_NAME   
       FROM INFORMATION_SCHEMA.FILES
       WHERE ENGINE="ndbcluster" ORDER BY FILE_NAME;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:89
CREATE INDEX t1_i ON t1(c2, c3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:91
CREATE UNIQUE INDEX t1_i2 ON t1(c2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:92
ALTER TABLE t1 ADD c4 TIMESTAMP;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:93
ALTER TABLE t1 ADD c5 DOUBLE;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:94
ALTER TABLE t1 ADD INDEX (c5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:120
ALTER TABLE t2 DROP INDEX c5;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:121
CREATE TABLE t1(c1 INT)ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:150
ALTER TABLE t1 CHANGE c1 c1 DOUBLE;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:151
ALTER TABLE t1 CHANGE c2 c2 DECIMAL(10,2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:152
ALTER TABLE t1 DROP COLUMN c3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:153
ALTER TABLE t1 CHANGE c4 c4 TEXT CHARACTER SET utf8mb4;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:154
ALTER TABLE t1 CHANGE c4 c4 BLOB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:155
ALTER TABLE t1 CHANGE c4 c3 BLOB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:158
UPDATE t1 SET c3=@b1 where c1 = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:159
UPDATE t1 SET c3=@b1 where c1 = 2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:176
SELECT * FROM t1 where c1 = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:218
USE tpcb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:221
CALL tpcb.load();
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:224
SELECT COUNT(*) FROM account;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:252
DROP PROCEDURE IF EXISTS tpcb.load;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:253
DROP PROCEDURE IF EXISTS tpcb.trans;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:254
DROP TABLE IF EXISTS tpcb.account;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:255
DROP TABLE IF EXISTS tpcb.teller;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:256
DROP TABLE IF EXISTS tpcb.branch;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:257
DROP TABLE IF EXISTS tpcb.history;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:258
DROP DATABASE tpcb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:281
SELECT COUNT(*) FROM history;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:298
CREATE DATABASE tpcb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:384
DROP TABLE tpcb.account;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:385
DROP TABLE tpcb.teller;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:386
DROP TABLE tpcb.branch;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_advance.test:387
DROP TABLE tpcb.history;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_basic.test:54
insert into t1 values (1,2,3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_partitions.test:85
ALTER TABLE t1 MODIFY vc VARCHAR(255);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_dd_partitions.test:251
ALTER TABLE t1 DROP PRIMARY KEY, ADD PRIMARY KEY(id, total);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_do_db.test:12
DROP DATABASE IF EXISTS replica;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_do_db.test:16
CREATE DATABASE replica;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_do_db.test:17
CREATE TABLE t1 (a INT NOT NULL KEY, b text NOT NULL)ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_do_db.test:18
CREATE TABLE t2 (a INT NOT NULL KEY, b text NOT NULL)ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_do_db.test:19
USE replica;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_do_db.test:20
CREATE TABLE replica.t1 (a INT NOT NULL KEY, b text NOT NULL)ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_do_db.test:21
CREATE TABLE replica.t2 (a INT NOT NULL KEY, b text NOT NULL)ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_do_db.test:25
INSERT INTO t1 VALUES(1, repeat('abc',10));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_do_db.test:26
INSERT INTO t2 VALUES(1, repeat('abc',10));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_do_db.test:33
INSERT INTO replica.t1 VALUES(2, repeat('def',200));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_do_db.test:34
INSERT INTO replica.t2 VALUES(2, repeat('def',200));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_do_table.test:19
INSERT INTO t1 VALUES(2, repeat('def',200));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_do_table.test:20
INSERT INTO t1 VALUES(3, repeat('ghi',3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_do_table.test:22
INSERT INTO t2 VALUES(2, repeat('def',200));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_do_table.test:23
INSERT INTO t2 VALUES(3, repeat('ghi',3000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_do_table.test:35
INSERT INTO t1 VALUES (3, repeat('bad',1));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_do_table.test:39
INSERT INTO t1 VALUES (3, repeat('bad too',1));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_empty_epoch.test:5
CREATE TABLE t1 (
 id INT UNSIGNED NOT NULL AUTO_INCREMENT,
 c1 VARCHAR(30),
 PRIMARY KEY (id)
 ) ENGINE=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_empty_epoch.test:12
INSERT INTO t1 (c1) VALUES ('aaa'),('bbb'),('ccc');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_empty_epoch.test:13
DELETE FROM t1 WHERE id IN (1,2,3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_empty_epoch.test:18
SELECT COUNT(epoch) > 0 FROM mysql.ndb_binlog_index;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_empty_epoch.test:20
CREATE TABLE t2 (
 id INT UNSIGNED NOT NULL AUTO_INCREMENT,
 c1 VARCHAR(30),
 PRIMARY KEY (id)
 ) ENGINE=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_empty_epoch.test:26
set @old_ndb_log_empty_epochs = @@global.ndb_log_empty_epochs;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_empty_epoch.test:30
INSERT INTO t2 (c1) VALUES ('aaa'),('bbb'),('ccc');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_empty_epoch.test:31
DELETE FROM t2 WHERE id IN (1,2,3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gap_event.test:6
create table t1(pk int not null primary key, i int) engine = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gap_event.test:29
call mtr.add_suppression("Replica.*: The incident LOST_EVENTS occurred on the source");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol.test:13
CREATE TABLE test_gcol_stored
   (id MEDIUMINT NOT NULL PRIMARY KEY,
    gcol_int int GENERATED ALWAYS AS (100 + id) STORED,
    misc int,
    gcol_str varchar(20) GENERATED ALWAYS AS (concat("User ", id)) STORED
   ) engine = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol.test:21
CREATE TABLE test_gcol_virtual
   (id MEDIUMINT NOT NULL PRIMARY KEY,
    gcol_int int GENERATED ALWAYS AS (100 + id),
    misc int,
    gcol_str varchar(20) GENERATED ALWAYS AS (concat("User ", id))
   ) engine = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol.test:41
SHOW CREATE TABLE test_gcol_stored;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol.test:46
insert into test_gcol_stored (id) values (1), (2), (3), (4), (5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol.test:47
insert into test_gcol_virtual (id) values (1), (2), (3), (4), (5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol.test:51
select * from test_gcol_stored order by id;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol.test:52
select * from test_gcol_virtual order by id;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol.test:57
update test_gcol_stored set misc = 44 where id = 4;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol.test:58
update test_gcol_virtual set misc = 44 where id = 4;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol.test:67
update test_gcol_stored set misc = 45 where gcol_int = 105;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol.test:68
update test_gcol_virtual set misc = 45 where gcol_int = 105;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol.test:77
delete from test_gcol_stored where id = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol.test:78
delete from test_gcol_virtual where id = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol.test:87
delete from test_gcol_stored where gcol_int = 102;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol.test:88
delete from test_gcol_virtual where gcol_int = 102;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol.test:97
delete from test_gcol_stored where misc is null;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol.test:98
delete from test_gcol_virtual where misc is null;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol.test:107
drop table test_gcol_stored;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol.test:108
drop table test_gcol_virtual;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol_record_layout.test:16
CREATE TABLE gcol_after_blob (
 i int primary key,
 b blob,
 k int as (i+2)
) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol_record_layout.test:55
CREATE TABLE stored_blob_gcol (
  i int primary key,
  j varchar(20),
  k text as (repeat(j,i)) stored
) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol_record_layout.test:84
CREATE TABLE virtual_blob_gcol (
  i int primary key,
  j varchar(20),
  k text as (repeat(j,i)) virtual,
  l text as (repeat(j, 2*i)) virtual
) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol_record_layout.test:98
select l from virtual_blob_gcol order by i;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol_record_layout.test:111
CREATE TABLE virtual_blob_gcol_hid_pk (
  i int,
  j varchar(20),
  k text as (repeat(j,i)) virtual
) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol_record_layout.test:132
CREATE TABLE gcol_char0 (
  i int primary key,
  c char(0),
  v int as (i % 2),
  z varchar(30)
) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_gcol_record_layout.test:163
CREATE TABLE gcol_first(
  v int as (i+j),
  i int primary key,
  j int
) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_hidden_pk.test:27
CREATE TABLE t1 (a INT, b INT) engine = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_hidden_pk.test:29
UPDATE t1 SET a=NULL where b=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_hidden_pk.test:42
CREATE TABLE t1 (a INT PRIMARY KEY, b INT) engine = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_hidden_pk.test:43
CREATE TABLE t2_hidden_pk (a INT, b INT) engine = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_hidden_pk.test:44
CREATE TABLE t3_hidden_pk_unique (a INT, b INT, unique(b)) engine = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_hidden_pk.test:45
CREATE TABLE t4_hidden_pk_index (a INT, b INT, index(b)) engine = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_hidden_pk.test:47
INSERT INTO t2_hidden_pk VALUES (1,1), (2,2), (3,3), (4,4), (5,5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_hidden_pk.test:48
INSERT INTO t3_hidden_pk_unique VALUES (1,1), (2,2), (3,3), (4,4), (5,5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_hidden_pk.test:49
INSERT INTO t4_hidden_pk_index VALUES (1,1), (2,2), (3,3), (4,4), (5,5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_hidden_pk.test:55
DELETE FROM t1 WHERE a = 5;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_hidden_pk.test:56
DELETE FROM t2_hidden_pk WHERE a = 5;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_hidden_pk.test:57
DELETE FROM t3_hidden_pk_unique WHERE a = 5;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_hidden_pk.test:58
DELETE FROM t4_hidden_pk_index WHERE a = 5;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_hidden_pk.test:67
UPDATE t1 SET b = 0 WHERE a = 5;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_hidden_pk.test:68
UPDATE t1 SET b = 10 WHERE a = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_hidden_pk.test:80
UPDATE t2_hidden_pk SET b = 10 WHERE a = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_hidden_pk.test:92
UPDATE t3_hidden_pk_unique SET a = 30 WHERE b < 3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_hidden_pk.test:106
UPDATE t4_hidden_pk_index SET a = 40 WHERE b < 4;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_hidden_pk.test:112
DROP TABLE t1, t2_hidden_pk, t3_hidden_pk_unique, t4_hidden_pk_index;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:11
CREATE TABLE t1 (c1 CHAR(15), c2 CHAR(15), c3 INT, PRIMARY KEY (c3)) ENGINE = NDB ;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:27
INSERT INTO t1 VALUES ("row1","will go away",1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:28
SELECT * FROM t1 ORDER BY c3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:32
SELECT MAX(epoch) FROM mysql.ndb_apply_status into @the_epoch;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:34
SELECT @the_epoch;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:52
INSERT INTO t1 VALUES ("row2","will go away",2),("row3","will change",3),("row4","D",4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:53
DELETE FROM t1 WHERE c3 = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:54
UPDATE t1 SET c2="should go away" WHERE c3 = 2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:55
UPDATE t1 SET c2="C" WHERE c3 = 3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:56
DELETE FROM t1 WHERE c3 = 2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:79
call mtr.add_suppression("Replica: At SQL thread start applying epoch .*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:114
CREATE TABLE t1 (c1 CHAR(15) NOT NULL, c2 CHAR(15) NOT NULL, c3 INT NOT NULL, PRIMARY KEY (c3)) ENGINE = NDB ;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:115
INSERT INTO t1 VALUES ("row1","remove on slave",1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:123
UPDATE t1 SET c2="does not exist" WHERE c3=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:124
INSERT INTO t1 VALUES ("row2","new on slave",2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:163
SELECT MAX(epoch) FROM mysql.ndb_apply_status into @first_epoch;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:165
SELECT @first_epoch;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:169
select * from t1 ORDER by a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:211
call mtr.add_suppression("Table \'t2\' already exists.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:212
call mtr.add_suppression("Worker 1 failed executing transaction.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent.test:221
SELECT COUNT(*) as FOUND_ERROR_MESSAGE
  FROM performance_schema.replication_applier_status_by_worker
    WHERE LAST_ERROR_NUMBER=1050 AND channel_name = ''  AND
      LAST_ERROR_MESSAGE LIKE "%Table 't2' already exists%";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent_hash_scan.test:17
CREATE TABLE t1 (C1 CHAR(1), C2 CHAR(1), KEY(C1, C2)) ENGINE = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent_hash_scan.test:20
CREATE TABLE t2 (C1 CHAR(1), C2 CHAR(1), KEY(C1, C2)) ENGINE = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent_hash_scan.test:23
CREATE TABLE t3 (C1 CHAR(1), C2 CHAR(1), KEY(C1, C2)) ENGINE = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent_hash_scan.test:28
INSERT INTO t1 VALUES ('K','K'), ('L','L'), ('M','M'), ('N','N');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent_hash_scan.test:29
INSERT INTO t2 VALUES ('K','K'), ('L','L'), ('M','M'), ('N','N');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent_hash_scan.test:30
INSERT INTO t3 VALUES ('K','K'), ('L','L'), ('M','M'), ('N','N');
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent_hash_scan.test:36
set @prior_replica_exec_mode=@@global.replica_exec_mode;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent_hash_scan.test:37
set @prior_replica_allow_batching=@@global.replica_allow_batching;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent_hash_scan.test:44
DELETE FROM t1 WHERE C1 = 'L';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent_hash_scan.test:45
DELETE FROM t2 WHERE C1 = 'L';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent_hash_scan.test:46
DELETE FROM t3 WHERE C1 = 'K';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent_hash_scan.test:56
SELECT COUNT(*) FROM t1 ORDER BY c1,c2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent_hash_scan.test:67
SELECT COUNT(*) FROM t2 ORDER BY c1,c2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent_hash_scan.test:68
SELECT COUNT(*) FROM t3 ORDER BY c1,c2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_idempotent_hash_scan.test:80
call mtr.add_suppression("Replica SQL.*Could not execute Delete_rows event on table test.t.* Error_code: 1032");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ignore_db.test:14
create table t1 (a int primary key, b int) engine=myisam;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ignore_db.test:25
insert into t3 values (1,1), (2,2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ignore_db.test:30
select count(1) from information_schema.tables where table_schema="mysql" and (table_name = "t1" or table_name="t2");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_init_rep_status.test:23
set @slave_server_id:= @@server_id;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_init_rep_status.test:24
select @slave_server_id;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_init_rep_status.test:38
insert into mysql.ndb_apply_status values (@slave_server_id, 111, 'Fictional log', 222, 333);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_init_rep_status.test:55
set @other_local_server_id=@slave_server_id+1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_init_rep_status.test:56
set @other_remote_server_id=@slave_server_id+2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_init_rep_status.test:58
insert into mysql.ndb_apply_status values (@other_local_server_id, 222, 'Fictional log', 222, 333);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_init_rep_status.test:59
insert into mysql.ndb_apply_status values (@other_remote_server_id, 444, 'Fictional log', 222, 333);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_innodb_trans.test:6
create table t1 (a int, b int, unique(b)) engine=ndbcluster;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_innodb_trans.test:7
create table t2 (a int, b int, unique(b)) engine=innodb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_innodb_trans.test:12
insert into t2 values(1,1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_innodb_trans.test:51
insert into t2 values(3,3),(4,4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_innodb_trans.test:52
insert into t1 values(3,3),(4,4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_last_conflict_epoch_var.test:46
create table test.t1 (
  a int primary key,
  b int,
  c varchar(2000)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_last_conflict_epoch_var.test:51
insert into test.t1 values (1,1,repeat("B", 1000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_last_conflict_epoch_var.test:64
update test.t1 set b=2 where a=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_last_conflict_epoch_var.test:69
update test.t1 set b=3 where a=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_last_conflict_epoch_var.test:70
insert into test.t1 values (2,2,repeat("A", 1000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_last_conflict_epoch_var.test:77
select @master_session_epoch:=Variable_value
from performance_schema.global_status
where Variable_name="Ndb_last_commit_epoch_session";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_last_conflict_epoch_var.test:84
show status like 'ndb_conflict_last_conflict_epoch';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_last_conflict_epoch_var.test:97
select @max_replicated_epoch:=Variable_value
from performance_schema.global_status
where Variable_name="Ndb_slave_max_replicated_epoch";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_last_conflict_epoch_var.test:104
select @max_replicated_epoch+0 < @master_session_epoch+0 as '@max_replicated_epoch < @master_session_epoch';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_last_conflict_epoch_var.test:107
select @conflict_detected_epoch:=Variable_value
from performance_schema.global_status
where Variable_name="ndb_conflict_last_conflict_epoch";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_last_conflict_epoch_var.test:114
select @conflict_detected_epoch+0 != 0 as '@conflict_detected_epoch != 0';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_last_conflict_epoch_var.test:116
select @conflict_detected_epoch+0 > @max_replicated_epoch+0 as '@conflict_detected_epoch > @max_replicated_epoch';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_last_conflict_epoch_var.test:145
select @max_replicated_epoch+0 = @conflict_detected_epoch+0 as '@max_replicated_epoch = @conflict_detected_epoch';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_log_updates.test:46
CREATE TABLE t1 (k INT PRIMARY KEY, c CHAR) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_log_updates.test:59
SET sql_log_bin= OFF;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_log_updates.test:61
SET sql_log_bin= ON;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:33
insert into mysql.ndb_replication values ("test", "t1", 0, 1, NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:34
create table t1 (a int key, b varchar(32), c varchar(32)) engine ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:35
create table t2 (a int key, b varchar(32), c varchar(32)) engine ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:36
insert into t1 values (1,"t1.b from master", "t1.c from master");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:37
insert into t2 values (1,"t2.b from master", "t2.c from master");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:55
insert into mysql.ndb_replication values ("test", "t1", 0, 2, NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:75
update t1 set c="t1.c from slave";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:76
update t2 set c="t2.c from slave";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:81
update t1 set b="updated t1.b from master";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:82
update t2 set b="updated t2.b from master";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_logging.test:101
insert into mysql.ndb_replication values ("test", "t1", 0, 3, NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:28
CREATE TABLE tmyisam (a int) ENGINE = MYISAM;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:29
CREATE TABLE tinnodb (a int) ENGINE = INNODB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:30
CREATE TABLE tndb (a int) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:32
SHOW CREATE TABLE tmyisam;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:33
SHOW CREATE TABLE tinnodb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:35
SHOW CREATE TABLE tndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:48
INSERT INTO tmyisam VALUES (0);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:49
INSERT INTO tinnodb VALUES (1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:50
INSERT INTO tndb VALUES (2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:55
INSERT INTO tmyisam VALUES (3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:56
INSERT INTO tmyisam VALUES (4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:60
INSERT INTO tinnodb VALUES (5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:61
INSERT INTO tinnodb VALUES (6);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:65
INSERT INTO tndb VALUES (7);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:66
INSERT INTO tndb VALUES (8);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:72
INSERT INTO tmyisam VALUES (9);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:73
INSERT INTO tmyisam VALUES (10);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:77
INSERT INTO tinnodb VALUES (11);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:78
INSERT INTO tinnodb VALUES (12);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:82
INSERT INTO tndb VALUES (13);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:83
INSERT INTO tndb VALUES (14);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:91
INSERT INTO tmyisam VALUES (15);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:92
INSERT INTO tmyisam VALUES (16);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:95
INSERT INTO tinnodb VALUES (17);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:96
INSERT INTO tinnodb VALUES (18);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:99
INSERT INTO tndb VALUES (19);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:100
INSERT INTO tndb VALUES (20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:105
INSERT INTO tmyisam VALUES (21);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:106
INSERT INTO tmyisam VALUES (22);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:109
INSERT INTO tinnodb VALUES (23);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:110
INSERT INTO tinnodb VALUES (24);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:113
INSERT INTO tndb VALUES (25);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:114
INSERT INTO tndb VALUES (26);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:125
INSERT INTO tmyisam VALUES (27);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:126
INSERT INTO tinnodb VALUES (28);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:130
INSERT INTO tinnodb VALUES (29);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:131
INSERT INTO tmyisam VALUES (30);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:137
INSERT INTO tmyisam VALUES (31);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:138
INSERT INTO tinnodb VALUES (32);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:142
INSERT INTO tinnodb VALUES (33);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:143
INSERT INTO tmyisam VALUES (34);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:150
INSERT INTO tmyisam VALUES (35);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:151
INSERT INTO tinnodb VALUES (36);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:154
INSERT INTO tinnodb VALUES (37);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:155
INSERT INTO tmyisam VALUES (38);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:160
INSERT INTO tmyisam VALUES (39);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:161
INSERT INTO tinnodb VALUES (40);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:164
INSERT INTO tinnodb VALUES (41);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:165
INSERT INTO tmyisam VALUES (42);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:176
INSERT INTO tmyisam VALUES (43);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:177
INSERT INTO tndb VALUES (44);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:181
INSERT INTO tndb VALUES (45);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:182
INSERT INTO tmyisam VALUES (46);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:188
INSERT INTO tmyisam VALUES (47);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:189
INSERT INTO tndb VALUES (48);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:193
INSERT INTO tndb VALUES (49);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:194
INSERT INTO tmyisam VALUES (50);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:201
INSERT INTO tmyisam VALUES (51);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:202
INSERT INTO tndb VALUES (52);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:205
INSERT INTO tndb VALUES (53);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:206
INSERT INTO tmyisam VALUES (54);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:211
INSERT INTO tmyisam VALUES (55);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:212
INSERT INTO tndb VALUES (56);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:215
INSERT INTO tndb VALUES (57);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:216
INSERT INTO tmyisam VALUES (58);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:227
INSERT INTO tinnodb VALUES (59);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:228
INSERT INTO tndb VALUES (60);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:232
INSERT INTO tndb VALUES (61);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:233
INSERT INTO tinnodb VALUES (62);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:239
INSERT INTO tinnodb VALUES (63);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:240
INSERT INTO tndb VALUES (64);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:244
INSERT INTO tndb VALUES (65);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:245
INSERT INTO tinnodb VALUES (66);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:252
INSERT INTO tinnodb VALUES (67);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:253
INSERT INTO tndb VALUES (68);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:256
INSERT INTO tndb VALUES (69);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:257
INSERT INTO tinnodb VALUES (70);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:262
INSERT INTO tinnodb VALUES (71);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:263
INSERT INTO tndb VALUES (72);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:266
INSERT INTO tndb VALUES (73);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:267
INSERT INTO tinnodb VALUES (74);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:278
INSERT INTO tmyisam VALUES (75);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:279
INSERT INTO tinnodb VALUES (76);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:280
INSERT INTO tndb VALUES (77);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:284
INSERT INTO tmyisam VALUES (78);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:285
INSERT INTO tndb VALUES (79);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:286
INSERT INTO tinnodb VALUES (80);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:290
INSERT INTO tinnodb VALUES (81);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:291
INSERT INTO tmyisam VALUES (82);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:292
INSERT INTO tndb VALUES (83);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:296
INSERT INTO tinnodb VALUES (84);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:297
INSERT INTO tndb VALUES (85);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:298
INSERT INTO tmyisam VALUES (86);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:302
INSERT INTO tndb VALUES (87);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:303
INSERT INTO tmyisam VALUES (88);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:304
INSERT INTO tinnodb VALUES (89);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:308
INSERT INTO tndb VALUES (90);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:309
INSERT INTO tinnodb VALUES (91);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:310
INSERT INTO tmyisam VALUES (92);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:316
INSERT INTO tmyisam VALUES (93);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:317
INSERT INTO tinnodb VALUES (94);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:318
INSERT INTO tndb VALUES (95);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:322
INSERT INTO tmyisam VALUES (96);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:323
INSERT INTO tndb VALUES (97);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:324
INSERT INTO tinnodb VALUES (98);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:328
INSERT INTO tinnodb VALUES (99);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:329
INSERT INTO tmyisam VALUES (100);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:330
INSERT INTO tndb VALUES (101);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:334
INSERT INTO tinnodb VALUES (102);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:335
INSERT INTO tndb VALUES (103);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:336
INSERT INTO tmyisam VALUES (104);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:340
INSERT INTO tndb VALUES (105);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:341
INSERT INTO tmyisam VALUES (106);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:342
INSERT INTO tinnodb VALUES (107);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:346
INSERT INTO tndb VALUES (108);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:347
INSERT INTO tinnodb VALUES (109);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:348
INSERT INTO tmyisam VALUES (110);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:355
INSERT INTO tmyisam VALUES (111);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:356
INSERT INTO tinnodb VALUES (112);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:357
INSERT INTO tndb VALUES (113);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:360
INSERT INTO tmyisam VALUES (114);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:361
INSERT INTO tndb VALUES (115);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:362
INSERT INTO tinnodb VALUES (116);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:365
INSERT INTO tinnodb VALUES (117);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:366
INSERT INTO tmyisam VALUES (118);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:367
INSERT INTO tndb VALUES (119);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:370
INSERT INTO tinnodb VALUES (120);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:371
INSERT INTO tndb VALUES (121);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:372
INSERT INTO tmyisam VALUES (122);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:375
INSERT INTO tndb VALUES (123);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:376
INSERT INTO tmyisam VALUES (124);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:377
INSERT INTO tinnodb VALUES (125);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:380
INSERT INTO tndb VALUES (126);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:381
INSERT INTO tinnodb VALUES (127);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:382
INSERT INTO tmyisam VALUES (128);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:387
INSERT INTO tmyisam VALUES (129);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:388
INSERT INTO tinnodb VALUES (130);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:389
INSERT INTO tndb VALUES (131);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:392
INSERT INTO tmyisam VALUES (132);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:393
INSERT INTO tndb VALUES (133);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:394
INSERT INTO tinnodb VALUES (134);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:397
INSERT INTO tinnodb VALUES (135);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:398
INSERT INTO tmyisam VALUES (136);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:399
INSERT INTO tndb VALUES (137);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:402
INSERT INTO tinnodb VALUES (138);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:403
INSERT INTO tndb VALUES (139);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:404
INSERT INTO tmyisam VALUES (140);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:407
INSERT INTO tndb VALUES (141);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:408
INSERT INTO tmyisam VALUES (142);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:409
INSERT INTO tinnodb VALUES (143);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:412
INSERT INTO tndb VALUES (144);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:413
INSERT INTO tinnodb VALUES (145);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:414
INSERT INTO tmyisam VALUES (146);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:422
INSERT INTO tndb VALUES (147);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:423
INSERT INTO tinnodb SELECT * FROM tndb ORDER BY a DESC LIMIT 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:426
INSERT INTO tndb VALUES (148);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:429
INSERT INTO tndb VALUES (149);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:433
INSERT INTO tndb VALUES (150);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:434
INSERT INTO tmyisam SELECT * FROM tndb ORDER BY a DESC LIMIT 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:437
INSERT INTO tndb VALUES (151);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:440
INSERT INTO tndb VALUES (152);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:445
SELECT * FROM tmyisam ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:446
SELECT * FROM tinnodb ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:447
SELECT * FROM tndb ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_eng_trans.test:466
DROP TABLE tmyisam, tinnodb, tndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mix_innodb.test:11
SET binlog_format = MIXED;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:50
CREATE TABLE myisam_innodb (a INT) ENGINE=MYISAM;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:51
CREATE TABLE innodb_myisam (a INT) ENGINE=INNODB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:52
CREATE TABLE myisam_ndb    (a INT) ENGINE=MYISAM;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:53
CREATE TABLE ndb_myisam    (a INT) ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:54
CREATE TABLE innodb_ndb    (a INT) ENGINE=INNODB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:55
CREATE TABLE ndb_innodb    (a INT) ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:57
SHOW CREATE TABLE myisam_innodb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:58
SHOW CREATE TABLE innodb_myisam;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:59
SHOW CREATE TABLE myisam_ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:61
SHOW CREATE TABLE ndb_myisam;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:63
SHOW CREATE TABLE innodb_ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:65
SHOW CREATE TABLE ndb_innodb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:72
DROP TABLE myisam_innodb, innodb_myisam;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:73
DROP TABLE myisam_ndb, ndb_myisam;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:74
DROP TABLE innodb_ndb, ndb_innodb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:76
CREATE TABLE myisam_innodb (a INT) ENGINE=INNODB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:77
CREATE TABLE innodb_myisam (a INT) ENGINE=MYISAM;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:78
CREATE TABLE myisam_ndb    (a INT) ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:79
CREATE TABLE ndb_myisam    (a INT) ENGINE=MYISAM;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:80
CREATE TABLE innodb_ndb    (a INT) ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:81
CREATE TABLE ndb_innodb    (a INT) ENGINE=INNODB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:104
INSERT INTO myisam_innodb VALUES (1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:105
INSERT INTO myisam_innodb VALUES (2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:110
INSERT INTO innodb_myisam VALUES (3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:111
INSERT INTO innodb_myisam VALUES (4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:117
INSERT INTO myisam_ndb VALUES (5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:118
INSERT INTO myisam_ndb VALUES (6);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:123
INSERT INTO ndb_myisam VALUES (7);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:124
INSERT INTO ndb_myisam VALUES (8);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:130
INSERT INTO ndb_innodb VALUES (9);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:131
INSERT INTO ndb_innodb VALUES (10);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:136
INSERT INTO innodb_ndb VALUES (11);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:137
INSERT INTO innodb_ndb VALUES (12);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:145
INSERT INTO myisam_innodb VALUES (13);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:146
INSERT INTO myisam_innodb VALUES (14);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:151
INSERT INTO innodb_myisam VALUES (15);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:152
INSERT INTO innodb_myisam VALUES (16);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:158
INSERT INTO myisam_ndb VALUES (17);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:159
INSERT INTO myisam_ndb VALUES (18);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:164
INSERT INTO ndb_myisam VALUES (19);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:165
INSERT INTO ndb_myisam VALUES (20);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:171
INSERT INTO ndb_innodb VALUES (21);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:172
INSERT INTO ndb_innodb VALUES (22);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:177
INSERT INTO innodb_ndb VALUES (23);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:178
INSERT INTO innodb_ndb VALUES (24);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:191
INSERT INTO myisam_innodb VALUES (25);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:192
INSERT INTO myisam_innodb VALUES (26);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:197
INSERT INTO innodb_myisam VALUES (27);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:198
INSERT INTO innodb_myisam VALUES (28);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:204
INSERT INTO myisam_ndb VALUES (29);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:205
INSERT INTO myisam_ndb VALUES (30);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:210
INSERT INTO ndb_myisam VALUES (31);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:211
INSERT INTO ndb_myisam VALUES (32);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:217
INSERT INTO ndb_innodb VALUES (33);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:218
INSERT INTO ndb_innodb VALUES (34);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:223
INSERT INTO innodb_ndb VALUES (35);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:224
INSERT INTO innodb_ndb VALUES (36);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:232
INSERT INTO myisam_innodb VALUES (37);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:233
INSERT INTO myisam_innodb VALUES (38);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:238
INSERT INTO innodb_myisam VALUES (39);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:239
INSERT INTO innodb_myisam VALUES (40);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:245
INSERT INTO myisam_ndb VALUES (41);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:246
INSERT INTO myisam_ndb VALUES (42);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:251
INSERT INTO ndb_myisam VALUES (43);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:252
INSERT INTO ndb_myisam VALUES (44);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:258
INSERT INTO ndb_innodb VALUES (45);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:259
INSERT INTO ndb_innodb VALUES (46);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:264
INSERT INTO innodb_ndb VALUES (47);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:265
INSERT INTO innodb_ndb VALUES (48);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:273
INSERT INTO myisam_innodb VALUES (49);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:274
INSERT INTO myisam_innodb VALUES (50);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:277
INSERT INTO innodb_myisam VALUES (51);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:278
INSERT INTO innodb_myisam VALUES (52);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:282
INSERT INTO myisam_ndb VALUES (53);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:283
INSERT INTO myisam_ndb VALUES (54);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:286
INSERT INTO ndb_myisam VALUES (55);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:287
INSERT INTO ndb_myisam VALUES (56);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:291
INSERT INTO ndb_innodb VALUES (57);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:292
INSERT INTO ndb_innodb VALUES (58);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:295
INSERT INTO innodb_ndb VALUES (59);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:296
INSERT INTO innodb_ndb VALUES (60);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:306
INSERT INTO myisam_innodb VALUES (61);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:307
INSERT INTO myisam_innodb VALUES (62);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:311
INSERT INTO myisam_ndb VALUES (63);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:312
INSERT INTO myisam_ndb VALUES (64);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:319
SELECT * FROM myisam_innodb ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:320
SELECT * FROM innodb_myisam ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:321
SELECT * FROM myisam_ndb    ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:322
SELECT * FROM ndb_myisam    ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:323
SELECT * FROM innodb_ndb    ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:324
SELECT * FROM ndb_innodb    ORDER BY a;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:347
drop table myisam_innodb, innodb_myisam;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:348
drop table myisam_ndb, ndb_myisam;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_mixed_tables.test:349
drop table innodb_ndb, ndb_innodb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_multi.test:20
CREATE TABLE t2 (a int key) ENGINE = NDB ;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_multi.test:80
INSERT INTO t1 VALUES ("row5","E",5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_myisam2ndb.test:13
SET default_storage_engine=myisam;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_readonly.test:14
CREATE DATABASE test_readonly;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_readonly.test:25
DROP DATABASE test_readonly;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:12
call mtr.add_suppression(".*Bad schema for mysql.ndb_replication table.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:13
call mtr.add_suppression("Replica: .* unknown conflict resolution function .*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:14
call mtr.add_suppression("Replica: .* missing function argument .*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:15
call mtr.add_suppression("Replica: .* missing \'\\)\' .*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:43
create table t1 (a int key, X int) engine ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:130
insert into mysql.ndb_replication values ("test", "t1", 0, 7);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:144
show variables like 'ndb_log_updated_only';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:145
insert into mysql.ndb_replication values ("test", "t1", 0, NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:175
insert into mysql.ndb_replication values ("test", "t1", 0, NULL, "NDB$X(X)");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:183
call mtr.add_suppression("Replica: .* has wrong datatype.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:196
insert into mysql.ndb_replication values ("test", "t1", 0, NULL, "NDB$MAX()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:205
insert into mysql.ndb_replication values ("test", "t1", 0, NULL, "NDB$MAX(X Y)");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:213
create database europenorth;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:214
create database europesouth;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:215
create database usnorth;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:216
create database ussouth;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:224
insert into mysql.ndb_replication values ("europenorth", "france", 1, NULL, "NDB$A()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:225
insert into mysql.ndb_replication values ("europenorth", "france", 0, NULL, "NDB$B()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:229
create table europenorth.france (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:232
delete from mysql.ndb_replication where server_id=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:242
insert into mysql.ndb_replication values ("europenorth", "fr_nce", 1, NULL, "NDB$A()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:243
insert into mysql.ndb_replication values ("europenorth", "%any", 1, NULL, "NDB$B()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:252
create table europenorth.germany (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:257
create table europenorth.romany (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:261
create table europenorth.uk (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:263
drop table europenorth.uk;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:268
insert into mysql.ndb_replication values ("%north", "countries", 1, NULL, "NDB$A()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:269
insert into mysql.ndb_replication values ("%south", "countries", 1, NULL, "NDB$B()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:273
create table europenorth.countries (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:278
create table usnorth.countries (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:283
create table europesouth.countries (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:288
create table ussouth.countries (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:315
insert into mysql.ndb_replication values ("europenorth", "netherlands", 1, NULL, "NDB$A()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:318
insert into mysql.ndb_replication values ("europenorth", "netherlands", 0, NULL, "NDB$B()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:321
insert into mysql.ndb_replication values ("europenorth", "%lands", 1, NULL, "NDB$C()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:322
insert into mysql.ndb_replication values ("europenorth", "nether%s", 1, NULL, "NDB$D()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:325
insert into mysql.ndb_replication values ("europenorth", "%lands", 0, NULL, "NDB$E()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:326
insert into mysql.ndb_replication values ("europenorth", "nether%s", 0, NULL, "NDB$F()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:329
insert into mysql.ndb_replication values ("Europe%", "netherlands", 1, NULL, "NDB$G()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:330
insert into mysql.ndb_replication values ("%North", "netherlands", 1, NULL, "NDB$H()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:334
insert into mysql.ndb_replication values ("Europe%", "netherlands", 0, NULL, "NDB$I()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:335
insert into mysql.ndb_replication values ("%North", "netherlands", 0, NULL, "NDB$J()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:339
insert into mysql.ndb_replication values ("Europe%", "%lands", 1, NULL, "NDB$K()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:340
insert into mysql.ndb_replication values ("%North", "nether%s", 1, NULL, "NDB$L()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:344
insert into mysql.ndb_replication values ("Europe%", "%lands", 0, NULL, "NDB$M()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:345
insert into mysql.ndb_replication values ("%North", "nether%s", 0, NULL, "NDB$N()");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:350
create table europenorth.netherlands (a int primary key) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:353
delete from mysql.ndb_replication where db="europenorth" and table_name="netherlands" and server_id=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:360
delete from mysql.ndb_replication where db="europenorth" and table_name="netherlands" and server_id=0;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:365
drop table europenorth.netherlands;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:367
delete from mysql.ndb_replication where db="europenorth" and table_name="%lands" and server_id=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:374
delete from mysql.ndb_replication where db="europenorth" and table_name="nether%s" and server_id=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:381
delete from mysql.ndb_replication where db="europenorth" and table_name="nether%s" and server_id=0;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:388
delete from mysql.ndb_replication where db="europenorth" and table_name="%lands" and server_id=0;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:395
delete from mysql.ndb_replication where db="Europe%" and table_name="netherlands" and server_id=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:402
delete from mysql.ndb_replication where db="%North" and table_name="netherlands" and server_id=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:409
delete from mysql.ndb_replication where db="Europe%" and table_name="netherlands" and server_id=0;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:416
delete from mysql.ndb_replication where db="%North" and table_name="netherlands" and server_id=0;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:423
delete from mysql.ndb_replication where db="Europe%" and table_name="%lands" and server_id=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:430
delete from mysql.ndb_replication where db="%North" and table_name="nether%s" and server_id=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:437
delete from mysql.ndb_replication where db="Europe%" and table_name="%lands" and server_id=0;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:446
drop database europenorth;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:447
drop database europesouth;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:448
drop database usnorth;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_rep_error.test:449
drop database ussouth;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:6
CREATE TABLE t1_innodb (b1 BIT, b2 BIT);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:8
CREATE TABLE t1_ndb (c1 BIT, c2 BIT) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:10
CREATE TABLE t2 (d1 BIT(2), d2 BIT, d3 BIT) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:12
CREATE TABLE t3 (a INT PRIMARY KEY, e1 BIT, e2 BIT) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:14
CREATE TABLE t4 (f1 BIT, f2 BIT NOT NULL, f3 BIT NOT NULL, f4 BIT NOT NULL, f5 BIT) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:16
CREATE TABLE t5 (a INT PRIMARY KEY, g1 BIT(6)) ENGINE = NDB;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:19
INSERT INTO t1_innodb VALUES (1, 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:20
INSERT INTO t1_ndb VALUES (1, 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:21
INSERT INTO t2 VALUES (3, 1, 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:22
INSERT INTO t3 VALUES (1, 1, 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:23
INSERT INTO t4 VALUES (1, 1, 1, 1, 1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:24
INSERT INTO t5 VALUES (1, 63);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:29
UPDATE t1_innodb SET b1 = NULL WHERE b2 = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:30
UPDATE t1_ndb SET c1 = NULL WHERE c2 = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:31
UPDATE t2 SET d1 = NULL WHERE d3 = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:32
UPDATE t3 SET e1 = NULL WHERE a = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:33
UPDATE t4 SET f1 = NULL, f5 = NULL WHERE f2 = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:34
UPDATE t5 SET g1 = NULL WHERE a = 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:38
SELECT * FROM t1_ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:39
SELECT * FROM t1_innodb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:46
DELETE FROM t1_innodb WHERE b2 = 1 LIMIT 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:51
DELETE FROM t1_ndb WHERE c2 = 1 LIMIT 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:56
DELETE FROM t2 WHERE d2 = 1 LIMIT 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:61
DELETE FROM t3 WHERE a = 1 LIMIT 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:66
DELETE FROM t4 WHERE f2 = 1 LIMIT 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:71
DELETE FROM t5 WHERE a = 1 LIMIT 1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:76
DROP TABLE t1_innodb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_set_null.test:77
DROP TABLE t1_ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:25
create table t1 (a int not null, b int, c int, unique(c)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:47
call mtr.add_suppression("Replica: SQL thread stopped as attempting to apply new epoch.*while lower received epoch.*has not been committed.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:48
call mtr.add_suppression(".*Could not execute Write_rows event on table.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:49
call mtr.add_suppression(".*Replica: Got error 173 'Unknown error code' from NDBCLUSTER.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:66
insert into t1 values (1001,1001,1001);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:73
select * from t1 where a=1001;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:77
insert into t1 values (3000,3000,3000);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:85
select * from t1 where a=3000;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:102
show variables like 'ndb_applier_allow_skip_epoch';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:145
update t1 set b=1234 where a < 500;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:147
update t1 set b=1234, c=1003 where a = 500;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:149
update t1 set b=1234 where a > 500 and a <= 1000;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:152
select count(1) from t1 where b=1234;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip.test:161
select * from t1 where a=500;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:9
create database extra;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:11
create table t1 (a int primary key, rb int) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:12
create table t3 (a int primary key, b int, c int) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:13
create table t4 (a int primary key, b int) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:14
create table t5 (a int primary key, b int, key yale (b)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:20
drop database extra;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:24
create database surplus;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:26
drop database surplus;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:32
create table t1 (a int primary key, sb int) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:36
create table t2 (a int primary key, sb int) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:44
alter table t3 add column c int;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:48
create table t4 (a int primary key, b int, c int) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:50
alter table t4 drop column c;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:54
create table t5 (a int primary key, b int, key chubb (b)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:56
alter table t5 add index yale(b);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_ddl.test:59
alter table t5 drop index chubb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_skip_gap_event.test:74
insert into t1 values (1001, 1001);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_binlog_index.test:17
CREATE TABLE `t1` (
  `a` int(11) NOT NULL,
  `b` varchar(1000) DEFAULT NULL,
  PRIMARY KEY (`a`)
) ENGINE=ndbcluster;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_multi_source_config.test:23
call mtr.add_suppression("Replica: Multi source replication is not supported.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_multi_source_config.test:24
call mtr.add_suppression(".*Run function 'applier_start' in plugin.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_multi_source_config.test:25
call mtr.add_suppression(".*Failed to run 'applier_start' hook.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_multi_source_config.test:26
call mtr.add_suppression(".*Failed to remove channel 'channel_1'.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_multi_source_config.test:27
call mtr.add_suppression(".*Run function 'applier_stop' in plugin.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_multi_source_config.test:31
START REPLICA FOR CHANNEL 'channel_1';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:12
create table test.t1 (a int primary key, content varchar(1000)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:25
CHANGE REPLICATION SOURCE TO SOURCE_LOG_POS=4;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:33
select @init_lower_warn_count:=count(1) from test.server_error_log where line like '%Replica%lower than previously applied%Check replica positioning%';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:34
select @init_lower_err_count:=count(1) from test.server_error_log where line like '%Replica%SQL thread stopped%lower than previously applied%';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:35
select @init_repeat_err_count:=count(1) from test.server_error_log where line like '%Replica%SQL thread stopped%reapply already committed epoch%';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:36
select @init_skipped_err_count:=count(1) from test.server_error_log where line like '%Replica%SQL thread stopped%has not been committed%';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:57
select count(1) > 1 from 
  (select distinct epoch from mysql.ndb_binlog_index) as logged_epochs;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:67
select count(1) - @init_lower_warn_count as lower_warn_count from test.server_error_log where line like '%Replica%lower than previously applied%Check replica positioning%';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:68
select count(1) - @init_lower_err_count as lower_err_count from test.server_error_log where line like '%Replica%SQL thread stopped%lower than previously applied%';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:69
select count(1) - @init_repeat_err_count as repeat_err_count from test.server_error_log where line like '%Replica%SQL thread stopped%reapply already committed epoch%';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:70
select count(1) - @init_skipped_err_count as skipped_err_count from test.server_error_log where line like '%Replica%SQL thread stopped%has not been committed%';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:74
CHANGE REPLICATION SOURCE to SOURCE_LOG_POS=4;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:139
call mtr.add_suppression("Binlog injector cycling gcis .*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:141
set @old_debug = @@global.debug;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:144
show variables like 'debug';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:161
call mtr.add_suppression("Replica: SQL thread stopped as applying epoch .*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:162
call mtr.add_suppression("Replica SQL for channel '': Could not execute .* HA_ERR_ROWS_EVENT_APPLY; .*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:163
call mtr.add_suppression("Replica: Got error 173 .*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:189
START REPLICA SQL_THREAD UNTIL SQL_AFTER_MTS_GAPS;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:196
insert into test.t1 values (13, repeat('A', 1000));
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:220
call mtr.add_suppression("Binlog injector repeating gcis .*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:242
call mtr.add_suppression("Replica: SQL thread stopped as attempted to reapply already committed epoch .*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:243
call mtr.add_suppression("Replica SQL for channel '': Worker 1 failed executing .* HA_ERR_ROWS_EVENT_APPLY; .*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:244
call mtr.add_suppression(".*The replica coordinator and worker threads are stopped.*MY-001756");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_slave_replay.test:323
call mtr.add_suppression("Replica: SQL thread stopped as attempting to apply new epoch .*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:77
CREATE USER 'ndb_u1'@'localhost' IDENTIFIED by 'pass1';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:78
GRANT SELECT ON t1 TO 'ndb_u1'@'localhost';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:102
SHOW VARIABLES LIKE 'log_replica_updates';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:130
CREATE USER 'ndb_u2'@'localhost' IDENTIFIED by 'pass2';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:131
GRANT NDB_STORED_USER ON *.* to 'ndb_u2'@'localhost';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:132
GRANT SELECT ON t1 TO 'ndb_u2'@'localhost';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:167
CREATE USER 'local_user_1'@'localhost' IDENTIFIED BY 'local1';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:178
SHOW CREATE USER local_user_1@localhost;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:188
CREATE USER local_user_2@b;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:198
SHOW CREATE USER local_user_2@b;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:210
CREATE USER 'ndb_u5'@'localhost' IDENTIFIED by 'pass5';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:211
GRANT NDB_STORED_USER ON *.* to 'ndb_u5'@'localhost';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:212
GRANT SELECT ON t1 TO 'ndb_u5'@'localhost';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:213
INSERT INTO t1 VALUES(3,3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:236
CREATE USER 'ndb_u6'@'localhost' IDENTIFIED by 'pass6';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:237
GRANT NDB_STORED_USER ON *.* to 'ndb_u6'@'localhost';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:238
GRANT SELECT ON t1 TO 'ndb_u6'@'localhost';
--#
-- source: suite/ndb_rpl/t/ndb_rpl_stored_grants.test:239
INSERT INTO t1 VALUES(4,4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_sync.test:14
CREATE DATABASE ndbsynctest;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_sync.test:15
USE ndbsynctest;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_sync.test:21
CREATE TABLE t1 (c1 BIT(1) NOT NULL, c2 BIT(1) NOT NULL, c3 CHAR(15), PRIMARY KEY(c3)) ENGINE = NDB ;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_sync.test:22
INSERT INTO t1 VALUES (1,1,"row1"),(0,1,"row2"),(1,0,"row3"),(0,0,"row4");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_sync.test:23
CREATE TABLE t2 (c1 CHAR(15), c2 BIT(1) NOT NULL, c3 BIT(1) NOT NULL, PRIMARY KEY(c1)) ENGINE = NDB ;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_sync.test:24
INSERT INTO t2 VALUES ("ABC",1,1),("BCDEF",0,1),("CD",1,0),("DEFGHIJKL",0,0);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_sync.test:25
SELECT hex(c1),hex(c2),c3 FROM t1 ORDER BY c3;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_sync.test:26
SELECT hex(c2),hex(c3),c1 FROM t2 ORDER BY c1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_sync.test:32
UPDATE t1 SET c2=0 WHERE c3="row2";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_sync.test:49
DROP DATABASE ndbsynctest;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_temp_error_retry.test:14
call mtr.add_suppression(".*Lock timed out; Retry transaction.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_temp_error_retry.test:25
INSERT INTO t1 VALUES (1,"XYZ1","ABC1");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_temp_error_retry.test:32
UPDATE t1 SET nom="LOCK" WHERE nid=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_temp_error_retry.test:40
UPDATE t1 SET nom="DEAD" WHERE nid=1;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_temp_error_retry.test:55
SELECT APPLYING_TRANSACTION_RETRIES_COUNT >= 2 FROM
    performance_schema.replication_applier_status_by_worker
      WHERE CHANNEL_NAME = "";
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:12
CREATE TABLE t1 (pk int primary key, uk int not null, unique(uk)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:28
select * from t1 where uk in (1,2,3,4,5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:31
update t1 set uk=uk-1 order by pk;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:34
select * from t1 where uk in (0,1,2,3,4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:53
CREATE TABLE t1 (a int not null,
                 b int auto_increment, 
                 uk int null, primary key(a,b), unique(uk)) 
engine=ndb partition by key(a);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:57
CREATE TABLE t2 (a int not null auto_increment primary key) engine = ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:60
insert into t1 values (1,null,1), (1,null, 2), (1,null, 3), (1,null, 4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:61
insert into t2 values (null), (null), (null), (null);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:62
insert into t2 select null from t2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:87
create table t1 (a int primary key, b int, c int, unique(c)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:89
insert into t1 values (1,1,1), (2,2,2), (3,3,3), (4,4,4), (5,5,5), (6,6,6);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:94
insert into t1 values (11,11,11), (12,12,12), (13,13,13), (14,14,14);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:96
call mtr.add_suppression(".*duplicate key in table.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:97
call mtr.add_suppression(".*Duplicate key on write or update.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:98
call mtr.add_suppression(".*duplicate value in unique index.*");
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:103
insert into t1 values (7,7,11);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:109
delete from t1 where c=11;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:117
update t1 set c=12 where a=2;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:123
delete from t1 where c=12;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:134
create table t2 (a int primary key, b text, c int, unique(c)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:135
insert into t2 values (1, repeat('VRA', 10000),1);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:136
insert into t2 values (2, repeat('VRA', 10000),2);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:137
insert into t2 values (3, repeat('VRA', 10000),3);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:138
insert into t2 values (4, repeat('VRA', 10000),4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:139
insert into t2 values (5, repeat('VRA', 10000),5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:140
insert into t2 values (6, repeat('VRA', 10000),6);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:141
insert into t2 values (7, repeat('VRA', 10000),7);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:142
insert into t2 values (8, repeat('VRA', 10000),8);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:143
insert into t2 values (9, repeat('VRA', 10000),9);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:148
insert into t2 values (11, repeat('VRA', 10000), 11);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:151
update t2 set b=repeat('GEO', 20000), c=c+10 order by c desc;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui.test:157
delete from t2 where c=11;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui3.test:12
CREATE TABLE t1 (pk int primary key, uk1 int not null, uk2 int not null,
       unique(uk1), unique(uk2)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui3.test:29
select * from t1 where uk1 in (1,2,3,4,5);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui3.test:32
update t1 set uk1=uk1-1 order by pk;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui3.test:33
update t1 set uk2=uk2+1 order by pk desc;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_ui3.test:36
select * from t1 where uk1 in (0,1,2,3,4);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_uktest.test:38
("test", "t1", 0, 7, NULL);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_uktest.test:40
create table test.t1 (
  a int primary key,
  b int,
  c int,
  unique(c)) engine=ndb;
--#
-- source: suite/ndb_rpl/t/ndb_rpl_uktest.test:57
insert into test.t1 values (6,6,6), (7,7,7), (8,8,8);
--#
-- source: suite/ndb_rpl/t/ndb_rpl_uktest.test:59
update test.t1 set b=10 where a < 6;
--#
-- source: suite/ndb_rpl/t/replica_pfs_status.test:8
SELECT COUNT(CHANNEL_NAME)
  FROM performance_schema.ndb_replication_applier_status
    WHERE CHANNEL_NAME = "";
--#
-- source: suite/ndb_rpl/t/replica_pfs_status.test:27
SELECT CHANNEL_NAME
  FROM performance_schema.ndb_replication_applier_status
    WHERE CHANNEL_NAME = "";
--#
-- source: suite/ndb_rpl/t/replica_pfs_status.test:34
SELECT API_BYTES_SENT_COUNT != 0, API_BYTES_RECEIVED_COUNT != 0
   FROM performance_schema.ndb_replication_applier_status;
--#
-- source: suite/ndb_rpl/t/replica_purge.test:73
CREATE TEMPORARY TABLE binlogs(
  num INT PRIMARY KEY AUTO_INCREMENT,
  name varchar(512) NOT NULL
);
--#
-- source: suite/ndb_rpl/t/replica_start_fail.test:32
call mtr.add_suppression("An incident event has been written");
--#
-- source: suite/ndb_rpl/t/replica_start_fail.test:33
call mtr.add_suppression("Replica: Connection to NDB not ready");
--#
-- source: suite/ndb_rpl/t/replica_start_fail.test:34
call mtr.add_suppression("Failed to open");
--#
-- source: suite/ndb_rpl/t/replica_start_fail.test:35
call mtr.add_suppression("Could not connect to storage engine");
--#
-- source: suite/ndb_rpl/t/replica_table_def_changed.test:26
call mtr.add_suppression("Table definition has changed, please retry transaction");
--#
-- source: suite/ndb_rpl/t/replica_table_def_changed.test:40
INSERT INTO t1 VALUES (1, "row 1"), (2, "row 2"),
                      (3, "row 3"), (4, "row 4"), (5, "row 5");
--#
-- source: suite/ndb_rpl/t/replica_table_def_changed.test:50
UPDATE t1 SET b = "row 2 updated" WHERE a = 2;
--#
-- source: suite/ndb_rpl/t/replica_table_def_changed.test:52
UPDATE t1 SET b = "row 4 updated" WHERE a = 4;
--#
-- source: suite/ndb_rpl/t/replica_table_def_changed.test:71
UPDATE t1 SET b = "row 3 updated in trans" WHERE a = 3;
--#
-- source: suite/ndb_rpl/t/replica_table_def_changed.test:72
INSERT INTO t1 VALUES (6, "row 6 inserted in trans");
--#
-- source: suite/ndb_rpl/t/rpl_truncate_7ndb.test:21
CREATE TABLE t1 (a INT PRIMARY KEY, b LONG) ENGINE=NDB;
--#
-- source: suite/ndb_rpl/t/rpl_truncate_7ndb.test:23
SELECT * FROM t1 ORDER BY a,b;
--#
-- source: suite/network_namespace/t/network_namespace_ipv6.test:31
CREATE USER root@'::1';
--#
-- source: suite/network_namespace/t/network_namespace_ipv6.test:32
CREATE USER root@'10.0.1.1';
--#
-- source: suite/network_namespace/t/network_namespace_ipv6.test:54
GRANT SERVICE_CONNECTION_ADMIN ON *.* TO root@'::1';
--#
-- source: suite/network_namespace/t/network_namespace_ipv6.test:55
GRANT SERVICE_CONNECTION_ADMIN ON *.* TO root@'10.0.1.1';
--#
-- source: suite/network_namespace/t/network_namespace_ipv6.test:73
REVOKE SERVICE_CONNECTION_ADMIN ON *.* FROM root@'::1';
--#
-- source: suite/network_namespace/t/network_namespace_ipv6.test:74
REVOKE SERVICE_CONNECTION_ADMIN ON *.* FROM root@'10.0.1.1';
--#
-- source: suite/network_namespace/t/network_namespace_ipv6.test:80
DROP USER root@'::1';
--#
-- source: suite/network_namespace/t/network_namespace_ipv6.test:81
DROP USER root@'10.0.1.1';
--#
-- source: suite/network_namespace/t/rpl_network_namespace.test:37
call mtr.add_suppression("Hostname .* does not resolve to");
--#
-- source: suite/network_namespace/t/rpl_network_namespace.test:38
call mtr.add_suppression("IP address .* could not be resolved");
--#
-- source: suite/network_namespace/t/rpl_network_namespace.test:57
CREATE TABLE t1(a int primary key, b varchar(10));
--#
-- source: suite/network_namespace/t/rpl_network_namespace.test:64
INSERT INTO t1 VALUES (1, 'abc');
--#
-- source: suite/network_namespace/t/rpl_network_namespace.test:78
SELECT network_namespace AS master_network_namespace FROM performance_schema.replication_connection_configuration;
--#
-- source: suite/network_namespace/t/rpl_network_namespace.test:79
SELECT Network_namespace FROM mysql.slave_master_info;
--#
-- source: suite/network_namespace/t/rpl_network_namespace.test:97
INSERT INTO t1 VALUES (3, 'ghi');
--#
-- source: suite/network_namespace/t/rpl_network_namespace.test:152
INSERT INTO t1 VALUES (5, 'mno');
--#
-- source: suite/network_namespace/t/rpl_network_namespace_debug.test:52
call mtr.add_suppression("Replica I/O for channel '': Source command COM_REGISTER_REPLICA failed: .*");
--#
-- source: suite/network_namespace/t/x_network_namespace.test:13
GRANT ALL ON *.*TO 'x_root' @'10.0.2.1' WITH GRANT OPTION;
--#
-- source: suite/network_namespace/t/x_network_namespace.test:32
REVOKE ALL ON *.* FROM 'x_root' @'10.0.2.1';
--#
-- source: suite/network_namespace/t/x_network_namespace.test:33
DROP USER 'x_root' @'10.0.2.1';
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:43
CREATE TABLE t1 (  
  pk INT(11),
  i1 INT(11),
  vc VARCHAR(10),  
  vc2 VARCHAR(10),
  PRIMARY KEY (pk), 
  KEY i1 (i1),
  KEY vc (vc)
) ENGINE=InnoDB, CHARSET utf8mb4;
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:53
INSERT INTO t1 VALUES (1, -1281753088,'p','r');
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:54
INSERT INTO t1 VALUES (4, NULL,'a','i');
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:55
INSERT INTO t1 VALUES (5, NULL,'lhtrovamzq','t');
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:56
INSERT INTO t1 VALUES (6, 3,'d','RZDUH');
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:57
INSERT INTO t1 VALUES (7, 951910400,'z','it\'s');
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:58
INSERT INTO t1 VALUES (8, 1067319296,'get','WZJHD');
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:59
INSERT INTO t1 VALUES (9, -1666187264,'zqrdcenchy','me');
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:60
INSERT INTO t1 VALUES (10, NULL,'what','there');
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:62
CREATE TABLE t2 (
  vc VARCHAR(10),
  pk INT(11),
  PRIMARY KEY (pk),
  KEY vc2 (vc)
);
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:69
INSERT INTO t2 VALUES ('ukkoeiwsgp',1);
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:74
EXPLAIN
SELECT *
FROM t1 LEFT JOIN t2
     ON t1.i1 < t2.vc
WHERE t1.vc IN ( 'AVZPQ' )
      OR t1.i1 IS NULL AND t1.pk >= 9;
--#
-- source: suite/opt_trace/t/bugs_no_prot_none.test:81
SELECT *
FROM t1 LEFT JOIN t2
     ON t1.i1 < t2.vc
WHERE t1.vc IN ( 'AVZPQ' )
      OR t1.i1 IS NULL AND t1.pk >= 9;
--#
-- source: suite/opt_trace/t/charset.test:11
set @@session.end_markers_in_json=on;
--#
-- source: suite/opt_trace/t/charset.test:12
set @@session.optimizer_trace="enabled=on";
--#
-- source: suite/opt_trace/t/charset.test:27
select (@query:=QUERY)+NULL, (@trace:=TRACE)+NULL from information_schema.OPTIMIZER_TRACE;
--#
-- source: suite/opt_trace/t/charset.test:29
select @query, @trace;
--#
-- source: suite/opt_trace/t/charset.test:53
create table t1(c char(4) primary key) charset latin1;
--#
-- source: suite/opt_trace/t/charset.test:64
create table `t
1	a`(`col
1	a` int, index `index
1	a` (`col
1	a`));
--#
-- source: suite/opt_trace/t/charset.test:69
insert into `t
1	a` values(2),(3);
--#
-- source: suite/opt_trace/t/charset.test:71
create view `v
1	a` as select * from `t
1	a`;
--#
-- source: suite/opt_trace/t/charset.test:74
select `col
1	a` from `v
1	a` where `col
1	a` < 6;
--#
-- source: suite/opt_trace/t/charset.test:78
select query, trace from information_schema.OPTIMIZER_TRACE;
--#
-- source: suite/opt_trace/t/charset.test:79
drop table `t
1	a`;
--#
-- source: suite/opt_trace/t/charset.test:81
drop view `v
1	a`;
--#
-- source: suite/opt_trace/t/charset.test:84
set optimizer_trace=default;
--#
-- source: suite/opt_trace/t/debug.test:14
set debug="d,no_new_opt_trace_stmt";
--#
-- source: suite/opt_trace/t/debug.test:19
select * from information_schema.OPTIMIZER_TRACE;
--#
-- source: suite/opt_trace/t/debug.test:21
set @a=25;
--#
-- source: suite/opt_trace/t/debug.test:24
set debug="default";
--#
-- source: suite/opt_trace/t/debug.test:25
set optimizer_trace="enabled=on";
--#
-- source: suite/opt_trace/t/debug.test:28
set optimizer_trace="enabled=off";
--#
-- source: suite/opt_trace/t/derived_condition_pushdown.test:10
SET @@session.optimizer_trace="enabled=on";
--#
-- source: suite/opt_trace/t/derived_condition_pushdown.test:13
set optimizer_switch="derived_condition_pushdown=on";
--#
-- source: suite/opt_trace/t/derived_condition_pushdown.test:14
set optimizer_switch="derived_merge=off";
--#
-- source: suite/opt_trace/t/derived_condition_pushdown.test:19
INSERT INTO t1 VALUES (1,26,1);
--#
-- source: suite/opt_trace/t/derived_condition_pushdown.test:20
INSERT INTO t1 VALUES (2,32,1);
--#
-- source: suite/opt_trace/t/derived_condition_pushdown.test:21
INSERT INTO t1 VALUES (3,90,1);
--#
-- source: suite/opt_trace/t/derived_condition_pushdown.test:24
SELECT * FROM (SELECT f1, f2, SUM(f3) OVER(PARTITION BY f1,f2)
FROM t1 GROUP BY f1) as dt WHERE f1 > 2 and f2 > 30 and (f1+f2) > 40;
--#
-- source: suite/opt_trace/t/derived_condition_pushdown.test:27
SELECT trace FROM information_schema.optimizer_trace;
--#
-- source: suite/opt_trace/t/derived_condition_pushdown.test:29
SELECT * FROM
(SELECT (i+j) AS g, f1 FROM
 (SELECT (f1+f2) AS i, (f1-f2) AS j FROM
  (SELECT f1+10 AS f1, f2+10 AS f2 FROM t1) AS dt0) AS dt1,
 (SELECT f1, f2 FROM t1) AS dt2) AS dt3
WHERE g > 26 and g+f1 > 31;
--#
-- source: suite/opt_trace/t/derived_condition_pushdown.test:37
SELECT * FROM
(SELECT f1, SUM(f1) OVER() AS f2 FROM t1 GROUP BY f1 UNION
 SELECT f1, CAST(f1 AS DECIMAL(10,2)) FROM t1
) as dt1 WHERE f1 > 26 and f2 > 31;
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:12
SET optimizer_trace_max_mem_size=1048576;
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:13
SET optimizer_trace="enabled=on,one_line=off";
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:14
SET end_markers_in_json="on";
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:19
CREATE TABLE t1 (
       a INT, 
       b INT, 
       KEY (a,b)
);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:26
INSERT INTO t1 VALUES (4,1), (4,2), (4,3);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:27
INSERT INTO t1 VALUES (5,1), (5,2), (5,3);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:41
EXPLAIN SELECT * FROM t1 WHERE a IN (1,2,3);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:43
SET eq_range_index_dive_limit=3;
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:50
SELECT * FROM t1 WHERE a IN (1,2,3);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:62
EXPLAIN SELECT * FROM t1 WHERE a=5 OR a>10 OR a IN (1);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:63
SELECT * FROM information_schema.OPTIMIZER_TRACE;
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:70
EXPLAIN SELECT * FROM t1 WHERE a=5 OR a>10 OR a IN (1,2);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:77
EXPLAIN SELECT * FROM t1 WHERE a=5 AND (b=2 OR b=3 OR b=4);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:83
EXPLAIN SELECT * FROM t1 WHERE a=5 AND (b=2 OR b=3 OR b>4);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:88
EXPLAIN SELECT * FROM t1 WHERE a=5 AND (b=2 OR b=3 OR b IS NULL);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:93
EXPLAIN SELECT * FROM t1 WHERE a>5 AND (b=2 OR b=3 OR b=4);
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:97
SET eq_range_index_dive_limit=0;
--#
-- source: suite/opt_trace/t/eq_range_statistics.test:101
EXPLAIN SELECT * FROM t1 WHERE a=5;
--#
-- source: suite/opt_trace/t/filesort_pack.test:9
SET end_markers_in_json=off;
--#
-- source: suite/opt_trace/t/filesort_pack.test:16
CREATE TABLE t1 (
  c1 VARCHAR(1022) NOT NULL DEFAULT '',
  c2 VARCHAR(1022) NOT NULL DEFAULT '',
  c3 VARCHAR(1022) NOT NULL DEFAULT '',
  c4 VARCHAR(1022) NOT NULL DEFAULT '',
  c5 VARCHAR(1022) NOT NULL DEFAULT '',
  c6 VARCHAR(1022) NOT NULL DEFAULT '',
  c7 VARCHAR(1022) NOT NULL DEFAULT '',
  c8 VARCHAR(1022) NOT NULL DEFAULT '',
  c9 VARCHAR(1022) NOT NULL DEFAULT '',
  c10 VARCHAR(1022) NOT NULL DEFAULT '',
  c11 VARCHAR(1022) NOT NULL DEFAULT '',
  c12 VARCHAR(1022) NOT NULL DEFAULT '',
  c13 VARCHAR(1022) NOT NULL DEFAULT '',
  c14 VARCHAR(1022) NOT NULL DEFAULT '',
  c15 VARCHAR(1022) NOT NULL DEFAULT '',
  c16 VARCHAR(1022) NOT NULL DEFAULT '',
  c17 VARCHAR(1022) NOT NULL DEFAULT '',
  c18 VARCHAR(1022) NOT NULL DEFAULT '',
  c19 VARCHAR(1022) NOT NULL DEFAULT '',
  c20 VARCHAR(1022) NOT NULL DEFAULT '',
  c21 VARCHAR(1022) NOT NULL DEFAULT '',
  c22 VARCHAR(1022) NOT NULL DEFAULT '',
  c23 VARCHAR(1022) NOT NULL DEFAULT '',
  c24 VARCHAR(1022) NOT NULL DEFAULT '',
  c25 VARCHAR(1022) NOT NULL DEFAULT '',
  c26 VARCHAR(1022) NOT NULL DEFAULT '',
  c27 VARCHAR(1022) NOT NULL DEFAULT '',
  c28 VARCHAR(1022) NOT NULL DEFAULT '',
  c29 VARCHAR(1022) NOT NULL DEFAULT '',
  c30 VARCHAR(1022) NOT NULL DEFAULT '',
  c31 VARCHAR(1022) NOT NULL DEFAULT '',
  c32 VARCHAR(1022) NOT NULL DEFAULT '',
  c33 VARCHAR(1022) NOT NULL DEFAULT '',
  c34 VARCHAR(1022) NOT NULL DEFAULT '',
  c35 VARCHAR(1022) NOT NULL DEFAULT '',
  c36 VARCHAR(1022) NOT NULL DEFAULT '',
  c37 VARCHAR(1022) NOT NULL DEFAULT '',
  c38 VARCHAR(1022) NOT NULL DEFAULT '',
  c39 VARCHAR(1022) NOT NULL DEFAULT '',
  c40 VARCHAR(1022) NOT NULL DEFAULT '',
  c41 VARCHAR(1022) NOT NULL DEFAULT '',
  c42 VARCHAR(1022) NOT NULL DEFAULT '',
  c43 VARCHAR(1022) NOT NULL DEFAULT '',
  c44 VARCHAR(1022) NOT NULL DEFAULT '',
  c45 VARCHAR(1022) NOT NULL DEFAULT '',
  c46 VARCHAR(1022) NOT NULL DEFAULT '',
  c47 VARCHAR(1022) NOT NULL DEFAULT '',
  c48 VARCHAR(1022) NOT NULL DEFAULT '',
  c49 VARCHAR(1022) NOT NULL DEFAULT '',
  c50 VARCHAR(1022) NOT NULL DEFAULT '',
  c51 VARCHAR(1022) NOT NULL DEFAULT '',
  c52 VARCHAR(1022) NOT NULL DEFAULT '',
  c53 VARCHAR(1022) NOT NULL DEFAULT '',
  c54 VARCHAR(1022) NOT NULL DEFAULT '',
  c55 VARCHAR(1022) NOT NULL DEFAULT '',
  c56 VARCHAR(1022) NOT NULL DEFAULT '',
  c57 VARCHAR(1022) NOT NULL DEFAULT '',
  c58 VARCHAR(1022) NOT NULL DEFAULT '',
  c59 VARCHAR(1022) NOT NULL DEFAULT '',
  c60 VARCHAR(1022) NOT NULL DEFAULT '',
  c61 VARCHAR(1022) NOT NULL DEFAULT '',
  c62 VARCHAR(1022) NOT NULL DEFAULT '',
  c63 VARCHAR(1022) NOT NULL DEFAULT '',
  c64 VARCHAR(1021) NOT NULL DEFAULT ''
) ENGINE = INNODB, charset latin1;
--#
-- source: suite/opt_trace/t/filesort_pack.test:83
SET @save_sort_buffer_size= @@sort_buffer_size;
--#
-- source: suite/opt_trace/t/filesort_pack.test:87
SET @@sort_buffer_size = 8 + 15 * (65535 + 1022 + 8);
--#
-- source: suite/opt_trace/t/filesort_pack.test:93
SET @@sort_buffer_size = 8 + 15 * (65535 + 1023 + 8);
--#
-- source: suite/opt_trace/t/filesort_pack.test:99
SET @@sort_buffer_size = 8 + 15 * (65535 + 1024 + 8);
--#
-- source: suite/opt_trace/t/filesort_pack.test:103
SET @@sort_buffer_size= @save_sort_buffer_size;
--#
-- source: suite/opt_trace/t/filesort_pack.test:108
CREATE TABLE t1 (
  c1 CHAR(255) NOT NULL DEFAULT '',
  c2 CHAR(255) NOT NULL DEFAULT '',
  c3 CHAR(255) NOT NULL DEFAULT '',
  c4 CHAR(255) NOT NULL DEFAULT '',
  c5 CHAR(255) NOT NULL DEFAULT '',
  c6 CHAR(255) NOT NULL DEFAULT '',
  c7 CHAR(255) NOT NULL DEFAULT '',
  c8 CHAR(255) NOT NULL DEFAULT '',
  c9 CHAR(255) NOT NULL DEFAULT '',
  c10 CHAR(255) NOT NULL DEFAULT '',
  c11 CHAR(255) NOT NULL DEFAULT '',
  c12 CHAR(255) NOT NULL DEFAULT '',
  c13 CHAR(255) NOT NULL DEFAULT '',
  c14 CHAR(255) NOT NULL DEFAULT '',
  c15 CHAR(255) NOT NULL DEFAULT '',
  c16 CHAR(255) NOT NULL DEFAULT '',
  c17 CHAR(255) NOT NULL DEFAULT '',
  c18 CHAR(255) NOT NULL DEFAULT '',
  c19 CHAR(255) NOT NULL DEFAULT '',
  c20 CHAR(255) NOT NULL DEFAULT '',
  c21 CHAR(255) NOT NULL DEFAULT '',
  c22 CHAR(255) NOT NULL DEFAULT '',
  c23 CHAR(255) NOT NULL DEFAULT '',
  c24 CHAR(255) NOT NULL DEFAULT '',
  c25 CHAR(255) NOT NULL DEFAULT '',
  c26 CHAR(255) NOT NULL DEFAULT '',
  c27 CHAR(255) NOT NULL DEFAULT '',
  c28 CHAR(255) NOT NULL DEFAULT '',
  c29 CHAR(255) NOT NULL DEFAULT '',
  c30 CHAR(255) NOT NULL DEFAULT '',
  c31 CHAR(255) NOT NULL DEFAULT '',
  c32 CHAR(255) NOT NULL DEFAULT '',
  c33 CHAR(255) NOT NULL DEFAULT '',
  c34 CHAR(255) NOT NULL DEFAULT '',
  c35 CHAR(255) NOT NULL DEFAULT '',
  c36 CHAR(255) NOT NULL DEFAULT '',
  c37 CHAR(255) NOT NULL DEFAULT '',
  c38 CHAR(255) NOT NULL DEFAULT '',
  c39 CHAR(255) NOT NULL DEFAULT '',
  c40 CHAR(255) NOT NULL DEFAULT '',
  c41 CHAR(255) NOT NULL DEFAULT '',
  c42 CHAR(255) NOT NULL DEFAULT '',
  c43 CHAR(255) NOT NULL DEFAULT '',
  c44 CHAR(255) NOT NULL DEFAULT '',
  c45 CHAR(255) NOT NULL DEFAULT '',
  c46 CHAR(255) NOT NULL DEFAULT '',
  c47 CHAR(255) NOT NULL DEFAULT '',
  c48 CHAR(255) NOT NULL DEFAULT '',
  c49 CHAR(255) NOT NULL DEFAULT '',
  c50 CHAR(255) NOT NULL DEFAULT '',
  c51 CHAR(255) NOT NULL DEFAULT '',
  c52 CHAR(255) NOT NULL DEFAULT '',
  c53 CHAR(255) NOT NULL DEFAULT '',
  c54 CHAR(255) NOT NULL DEFAULT '',
  c55 CHAR(255) NOT NULL DEFAULT '',
  c56 CHAR(255) NOT NULL DEFAULT '',
  c57 CHAR(255) NOT NULL DEFAULT '',
  c58 CHAR(255) NOT NULL DEFAULT '',
  c59 CHAR(255) NOT NULL DEFAULT '',
  c60 CHAR(255) NOT NULL DEFAULT '',
  c61 CHAR(255) NOT NULL DEFAULT '',
  c62 CHAR(255) NOT NULL DEFAULT '',
  c63 CHAR(255) NOT NULL DEFAULT '',
  c64 CHAR(255) NOT NULL DEFAULT '',
  c65 CHAR(255) NOT NULL DEFAULT '',
  c66 CHAR(255) NOT NULL DEFAULT '',
  c67 CHAR(255) NOT NULL DEFAULT '',
  c68 CHAR(255) NOT NULL DEFAULT '',
  c69 CHAR(255) NOT NULL DEFAULT '',
  c70 CHAR(255) NOT NULL DEFAULT '',
  c71 CHAR(255) NOT NULL DEFAULT '',
  c72 CHAR(255) NOT NULL DEFAULT '',
  c73 CHAR(255) NOT NULL DEFAULT '',
  c74 CHAR(255) NOT NULL DEFAULT '',
  c75 CHAR(255) NOT NULL DEFAULT '',
  c76 CHAR(255) NOT NULL DEFAULT '',
  c77 CHAR(255) NOT NULL DEFAULT '',
  c78 CHAR(255) NOT NULL DEFAULT '',
  c79 CHAR(255) NOT NULL DEFAULT '',
  c80 CHAR(255) NOT NULL DEFAULT '',
  c81 CHAR(255) NOT NULL DEFAULT '',
  c82 CHAR(255) NOT NULL DEFAULT '',
  c83 CHAR(255) NOT NULL DEFAULT '',
  c84 CHAR(255) NOT NULL DEFAULT '',
  c85 CHAR(255) NOT NULL DEFAULT '',
  c86 CHAR(255) NOT NULL DEFAULT '',
  c87 CHAR(255) NOT NULL DEFAULT '',
  c88 CHAR(255) NOT NULL DEFAULT '',
  c89 CHAR(255) NOT NULL DEFAULT '',
  c90 CHAR(255) NOT NULL DEFAULT '',
  c91 CHAR(255) NOT NULL DEFAULT '',
  c92 CHAR(255) NOT NULL DEFAULT '',
  c93 CHAR(255) NOT NULL DEFAULT '',
  c94 CHAR(255) NOT NULL DEFAULT '',
  c95 CHAR(255) NOT NULL DEFAULT '',
  c96 CHAR(255) NOT NULL DEFAULT '',
  c97 CHAR(255) NOT NULL DEFAULT '',
  c98 CHAR(255) NOT NULL DEFAULT '',
  c99 CHAR(255) NOT NULL DEFAULT '',
  c100 CHAR(255) NOT NULL DEFAULT '',
  c101 CHAR(255) NOT NULL DEFAULT '',
  c102 CHAR(255) NOT NULL DEFAULT '',
  c103 CHAR(255) NOT NULL DEFAULT '',
  c104 CHAR(255) NOT NULL DEFAULT '',
  c105 CHAR(255) NOT NULL DEFAULT '',
  c106 CHAR(255) NOT NULL DEFAULT '',
  c107 CHAR(255) NOT NULL DEFAULT '',
  c108 CHAR(255) NOT NULL DEFAULT '',
  c109 CHAR(255) NOT NULL DEFAULT '',
  c110 CHAR(255) NOT NULL DEFAULT '',
  c111 CHAR(255) NOT NULL DEFAULT '',
  c112 CHAR(255) NOT NULL DEFAULT '',
  c113 CHAR(255) NOT NULL DEFAULT '',
  c114 CHAR(255) NOT NULL DEFAULT '',
  c115 CHAR(255) NOT NULL DEFAULT '',
  c116 CHAR(255) NOT NULL DEFAULT '',
  c117 CHAR(255) NOT NULL DEFAULT '',
  c118 CHAR(255) NOT NULL DEFAULT '',
  c119 CHAR(255) NOT NULL DEFAULT '',
  c120 CHAR(255) NOT NULL DEFAULT '',
  c121 CHAR(255) NOT NULL DEFAULT '',
  c122 CHAR(255) NOT NULL DEFAULT '',
  c123 CHAR(255) NOT NULL DEFAULT '',
  c124 CHAR(255) NOT NULL DEFAULT '',
  c125 CHAR(255) NOT NULL DEFAULT '',
  c126 CHAR(255) NOT NULL DEFAULT '',
  c127 CHAR(255) NOT NULL DEFAULT '',
  c128 CHAR(255) NOT NULL DEFAULT '',
  c129 CHAR(255) NOT NULL DEFAULT '',
  c130 CHAR(255) NOT NULL DEFAULT '',
  c131 CHAR(255) NOT NULL DEFAULT '',
  c132 CHAR(255) NOT NULL DEFAULT '',
  c133 CHAR(255) NOT NULL DEFAULT '',
  c134 CHAR(255) NOT NULL DEFAULT '',
  c135 CHAR(255) NOT NULL DEFAULT '',
  c136 CHAR(255) NOT NULL DEFAULT '',
  c137 CHAR(255) NOT NULL DEFAULT '',
  c138 CHAR(255) NOT NULL DEFAULT '',
  c139 CHAR(255) NOT NULL DEFAULT '',
  c140 CHAR(255) NOT NULL DEFAULT '',
  c141 CHAR(255) NOT NULL DEFAULT '',
  c142 CHAR(255) NOT NULL DEFAULT '',
  c143 CHAR(255) NOT NULL DEFAULT '',
  c144 CHAR(255) NOT NULL DEFAULT '',
  c145 CHAR(255) NOT NULL DEFAULT '',
  c146 CHAR(255) NOT NULL DEFAULT '',
  c147 CHAR(255) NOT NULL DEFAULT '',
  c148 CHAR(255) NOT NULL DEFAULT '',
  c149 CHAR(255) NOT NULL DEFAULT '',
  c150 CHAR(255) NOT NULL DEFAULT '',
  c151 CHAR(255) NOT NULL DEFAULT '',
  c152 CHAR(255) NOT NULL DEFAULT '',
  c153 CHAR(255) NOT NULL DEFAULT '',
  c154 CHAR(255) NOT NULL DEFAULT '',
  c155 CHAR(255) NOT NULL DEFAULT '',
  c156 CHAR(255) NOT NULL DEFAULT '',
  c157 CHAR(255) NOT NULL DEFAULT '',
  c158 CHAR(255) NOT NULL DEFAULT '',
  c159 CHAR(255) NOT NULL DEFAULT '',
  c160 CHAR(255) NOT NULL DEFAULT '',
  c161 CHAR(255) NOT NULL DEFAULT '',
  c162 CHAR(255) NOT NULL DEFAULT '',
  c163 CHAR(255) NOT NULL DEFAULT '',
  c164 CHAR(255) NOT NULL DEFAULT '',
  c165 CHAR(255) NOT NULL DEFAULT '',
  c166 CHAR(255) NOT NULL DEFAULT '',
  c167 CHAR(255) NOT NULL DEFAULT '',
  c168 CHAR(255) NOT NULL DEFAULT '',
  c169 CHAR(255) NOT NULL DEFAULT '',
  c170 CHAR(255) NOT NULL DEFAULT '',
  c171 CHAR(255) NOT NULL DEFAULT '',
  c172 CHAR(255) NOT NULL DEFAULT '',
  c173 CHAR(255) NOT NULL DEFAULT '',
  c174 CHAR(255) NOT NULL DEFAULT '',
  c175 CHAR(255) NOT NULL DEFAULT '',
  c176 CHAR(255) NOT NULL DEFAULT '',
  c177 CHAR(255) NOT NULL DEFAULT '',
  c178 CHAR(255) NOT NULL DEFAULT '',
  c179 CHAR(255) NOT NULL DEFAULT '',
  c180 CHAR(255) NOT NULL DEFAULT '',
  c181 CHAR(255) NOT NULL DEFAULT '',
  c182 CHAR(255) NOT NULL DEFAULT '',
  c183 CHAR(255) NOT NULL DEFAULT '',
  c184 CHAR(255) NOT NULL DEFAULT '',
  c185 CHAR(255) NOT NULL DEFAULT '',
  c186 CHAR(255) NOT NULL DEFAULT '',
  c187 CHAR(255) NOT NULL DEFAULT '',
  c188 CHAR(255) NOT NULL DEFAULT '',
  c189 CHAR(255) NOT NULL DEFAULT '',
  c190 CHAR(255) NOT NULL DEFAULT '',
  c191 CHAR(255) NOT NULL DEFAULT '',
  c192 CHAR(255) NOT NULL DEFAULT '',
  c193 CHAR(255) NOT NULL DEFAULT '',
  c194 CHAR(255) NOT NULL DEFAULT '',
  c195 CHAR(255) NOT NULL DEFAULT '',
  c196 CHAR(255) NOT NULL DEFAULT '',
  c197 CHAR(255) NOT NULL DEFAULT '',
  c198 CHAR(255) NOT NULL DEFAULT '',
  c199 CHAR(255) NOT NULL DEFAULT '',
  c200 CHAR(255) NOT NULL DEFAULT '',
  c201 CHAR(255) NOT NULL DEFAULT '',
  c202 CHAR(255) NOT NULL DEFAULT '',
  c203 CHAR(255) NOT NULL DEFAULT '',
  c204 CHAR(255) NOT NULL DEFAULT '',
  c205 CHAR(255) NOT NULL DEFAULT '',
  c206 CHAR(255) NOT NULL DEFAULT '',
  c207 CHAR(255) NOT NULL DEFAULT '',
  c208 CHAR(255) NOT NULL DEFAULT '',
  c209 CHAR(255) NOT NULL DEFAULT '',
  c210 CHAR(255) NOT NULL DEFAULT '',
  c211 CHAR(255) NOT NULL DEFAULT '',
  c212 CHAR(255) NOT NULL DEFAULT '',
  c213 CHAR(255) NOT NULL DEFAULT '',
  c214 CHAR(255) NOT NULL DEFAULT '',
  c215 CHAR(255) NOT NULL DEFAULT '',
  c216 CHAR(255) NOT NULL DEFAULT '',
  c217 CHAR(255) NOT NULL DEFAULT '',
  c218 CHAR(255) NOT NULL DEFAULT '',
  c219 CHAR(255) NOT NULL DEFAULT '',
  c220 CHAR(255) NOT NULL DEFAULT '',
  c221 CHAR(255) NOT NULL DEFAULT '',
  c222 CHAR(255) NOT NULL DEFAULT '',
  c223 CHAR(255) NOT NULL DEFAULT '',
  c224 CHAR(255) NOT NULL DEFAULT '',
  c225 CHAR(255) NOT NULL DEFAULT '',
  c226 CHAR(255) NOT NULL DEFAULT '',
  c227 CHAR(255) NOT NULL DEFAULT '',
  c228 CHAR(255) NOT NULL DEFAULT '',
  c229 CHAR(255) NOT NULL DEFAULT '',
  c230 CHAR(255) NOT NULL DEFAULT '',
  c231 CHAR(255) NOT NULL DEFAULT '',
  c232 CHAR(255) NOT NULL DEFAULT '',
  c233 CHAR(255) NOT NULL DEFAULT '',
  c234 CHAR(255) NOT NULL DEFAULT '',
  c235 CHAR(255) NOT NULL DEFAULT '',
  c236 CHAR(255) NOT NULL DEFAULT '',
  c237 CHAR(255) NOT NULL DEFAULT '',
  c238 CHAR(255) NOT NULL DEFAULT '',
  c239 CHAR(255) NOT NULL DEFAULT '',
  c240 CHAR(255) NOT NULL DEFAULT '',
  c241 CHAR(255) NOT NULL DEFAULT '',
  c242 CHAR(255) NOT NULL DEFAULT '',
  c243 CHAR(255) NOT NULL DEFAULT '',
  c244 CHAR(255) NOT NULL DEFAULT '',
  c245 CHAR(255) NOT NULL DEFAULT '',
  c246 CHAR(255) NOT NULL DEFAULT '',
  c247 CHAR(255) NOT NULL DEFAULT '',
  c248 CHAR(255) NOT NULL DEFAULT '',
  c249 CHAR(255) NOT NULL DEFAULT '',
  c250 CHAR(255) NOT NULL DEFAULT '',
  c251 CHAR(255) NOT NULL DEFAULT '',
  c252 CHAR(255) NOT NULL DEFAULT '',
  c253 CHAR(255) NOT NULL DEFAULT '',
  c254 CHAR(255) NOT NULL DEFAULT '',
  c255 CHAR(255) NOT NULL DEFAULT '',
  c256 CHAR(255) NOT NULL DEFAULT '',
  c257 CHAR(254) NOT NULL DEFAULT ''
) ENGINE = INNODB ROW_FORMAT=COMPACT charset latin1;
--#
-- source: suite/opt_trace/t/fulltext.test:22
INSERT INTO t1 VALUES('Testing how', 'full-text search'),
                     ('is printed to the', 'optimizer trace.'),
                     ('We need test coverage','of that too');
--#
-- source: suite/opt_trace/t/histograms.test:5
SET optimizer_trace_max_mem_size = 1000000;
--#
-- source: suite/opt_trace/t/histograms.test:8
SET @path = "$**.filtering_effect";
--#
-- source: suite/opt_trace/t/histograms.test:10
SELECT JSON_EXTRACT(trace, @path) FROM information_schema.OPTIMIZER_TRACE;
--#
-- source: suite/opt_trace/t/histograms.test:14
INSERT INTO t1 VALUES (1, 10), (2, 20), (3, 30), (4, 40), (5, 50), (NULL, NULL);
--#
-- source: suite/opt_trace/t/histograms.test:15
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1, col2 WITH 2 BUCKETS;
--#
-- source: suite/opt_trace/t/histograms.test:16
UPDATE mysql.innodb_table_stats SET n_rows = 6
WHERE database_name = "test" AND table_name = "t1";
--#
-- source: suite/opt_trace/t/histograms.test:19
EXPLAIN SELECT * FROM t1 WHERE col1 < 4;
--#
-- source: suite/opt_trace/t/histograms.test:22
EXPLAIN SELECT * FROM t1 WHERE col1 > 4;
--#
-- source: suite/opt_trace/t/histograms.test:25
EXPLAIN SELECT * FROM t1 WHERE col1 >= 4;
--#
-- source: suite/opt_trace/t/histograms.test:28
EXPLAIN SELECT * FROM t1 WHERE col1 <= 4;
--#
-- source: suite/opt_trace/t/histograms.test:31
EXPLAIN SELECT * FROM t1 WHERE col1 = 4;
--#
-- source: suite/opt_trace/t/histograms.test:34
EXPLAIN SELECT * FROM t1 WHERE col1 != 4;
--#
-- source: suite/opt_trace/t/histograms.test:37
EXPLAIN SELECT * FROM t1 WHERE col1 <> 4;
--#
-- source: suite/opt_trace/t/histograms.test:40
EXPLAIN SELECT * FROM t1 WHERE col1 BETWEEN 4 AND 6;
--#
-- source: suite/opt_trace/t/histograms.test:43
EXPLAIN SELECT * FROM t1 WHERE col1 NOT BETWEEN 4 AND 6;
--#
-- source: suite/opt_trace/t/histograms.test:46
EXPLAIN SELECT * FROM t1 WHERE col1 IS NULL;
--#
-- source: suite/opt_trace/t/histograms.test:49
EXPLAIN SELECT * FROM t1 WHERE col1 IS NOT NULL;
--#
-- source: suite/opt_trace/t/histograms.test:61
INSERT INTO t1 VALUES (15, 84), (19, 51), (70, 52), (54, 82), (33, 93), (80, 0),
(51, 82), (50, 14), (22, 27), (96, 82), (96, 3), (86, 61), (4, 58), (95, 20),
(28, 56), (64, 99), (10, 85), (30, 81), (13, 85), (28, 94);
--#
-- source: suite/opt_trace/t/histograms.test:64
CREATE INDEX idx1 ON t1 (col1, col2);
--#
-- source: suite/opt_trace/t/histograms.test:68
EXPLAIN SELECT * FROM t1 WHERE col1 > 10 AND col2 < 88;
--#
-- source: suite/opt_trace/t/histograms.test:78
INSERT INTO t1 VALUES (1), (2), (3), (4), (5), (6), (7), (8);
--#
-- source: suite/opt_trace/t/histograms.test:82
EXPLAIN SELECT * FROM t1 WHERE col1 > 2 AND col1 <= 7;
--#
-- source: suite/opt_trace/t/histograms.test:87
SELECT JSON_EXTRACT(trace, "$**.final_filtering_effect")
  FROM information_schema.OPTIMIZER_TRACE;
--#
-- source: suite/opt_trace/t/join_order.test:14
create table json_tab(je json);
--#
-- source: suite/opt_trace/t/join_order.test:16
select json_extract(trace,"$.steps[*].join_optimization.steps[*].join_optimizer[*]") je
         from information_schema.optimizer_trace;
--#
-- source: suite/opt_trace/t/join_order.test:19
json_tab, json_table(json_tab.je, "$[*]" COLUMNS(t text path "$")) as jt
  where jt.t like '%current access paths%join_order%' order by t;
--#
-- source: suite/opt_trace/t/join_order.test:25
create table t1(id int primary key);
--#
-- source: suite/opt_trace/t/join_order.test:28
select * from t1, t1 t2, t1 t3 where t1.id = t2.id and t2.id = t3.id;
--#
-- source: suite/opt_trace/t/join_order.test:35
truncate table json_tab;
--#
-- source: suite/opt_trace/t/join_order.test:40
create table t1 (a int primary key, b int);
--#
-- source: suite/opt_trace/t/join_order.test:44
with x1 as (select max(a) as m1 from t1 group by b)
  select * from t1 y1 left join t1 y2 on y1.a=-y2.a
    where y1.b+y2.b = (select max(m1) from x1);
--#
-- source: suite/opt_trace/t/join_order.test:53
drop table json_tab;
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:4
CREATE TABLE t1 (f1 INT, f2 INT, f3 CHAR(1), f4 CHAR(1), f5 CHAR(1), f6 CHAR(1),
PRIMARY KEY (f5, f1), KEY (f2), KEY (f3), KEY (f4)) ENGINE=INNODB;
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:6
INSERT INTO t1 VALUES (1, 1, 'a', 'h', 'i', ''), (2, 3, 'a', 'h', 'i', ''), (3, 2, 'b', '', 'j', ''), (4, 2, 'b', '', 'j', '');
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:7
INSERT INTO t1 VALUES (5, 1, 'a', 'h', 'i', ''), (6, 3, 'a', 'h', 'i', ''), (7, 2, 'b', '', 'j', ''), (8, 2, 'b', '', 'j', '');
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:8
INSERT INTO t1 SELECT f1 + 8, f2, f3, f4, f5, f6 FROM t1;
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:9
INSERT INTO t1 SELECT f1 + 16, f2, f3, f4, f5, f6 FROM t1;
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:10
INSERT INTO t1 VALUES (33, 3, 'c', 'g', '', ''), (34, 4, 'c', 'g', '', ''), (35, 5, 'd', 'f', '', ''), (36, 6, 'd', 'f', '', '');
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:11
INSERT INTO t1 SELECT f1 + 36, f2, f3, f4, f5, f6 FROM t1;
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:12
INSERT INTO t1 SELECT f1 + 72, f2, f3, f4, f5, f6 FROM t1;
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:13
INSERT INTO t1 SELECT f1 + 144, f2, f3, f4, f5, f6 FROM t1;
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:17
SET end_markers_in_json=on;
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:20
SET optimizer_switch='index_merge_union=off,index_merge=off';
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:21
EXPLAIN SELECT   f1 FROM t1 WHERE f2 = 5 OR f3 = 'c' OR f4 = 'f';
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:24
SET optimizer_switch='index_merge=on,index_merge_intersection=on';
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:25
EXPLAIN SELECT   COUNT(*) FROM t1 WHERE f4 = 'h' AND f2 = 2 AND f3 = 'b';
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:30
EXPLAIN SELECT   * FROM t1 WHERE (f2 = 5 OR f3  = 'b') AND (f2 BETWEEN 300 AND 310 OR f4 = 'b');
--#
-- source: suite/opt_trace/t/opt_hints_index_merge.test:33
EXPLAIN SELECT   * FROM t1 WHERE (f2 = 5 OR f3  = 'b') AND (f2 BETWEEN 1 AND 10 OR f4 = 'b');
--#
-- source: suite/opt_trace/t/range_no_prot.test:20
CREATE TABLE t(i INT PRIMARY KEY, b BINARY(16), INDEX i_b(b));
--#
-- source: suite/opt_trace/t/range_no_prot.test:21
INSERT INTO t VALUES (1, x'D95B94336A9946A39CF5B58CFE772D8C');
--#
-- source: suite/opt_trace/t/range_no_prot.test:22
INSERT INTO t VALUES (2, NULL);
--#
-- source: suite/opt_trace/t/range_no_prot.test:24
EXPLAIN SELECT * FROM t WHERE b IN (0xD95B94336A9946A39CF5B58CFE772D8C);
--#
-- source: suite/opt_trace/t/range_no_prot.test:27
EXPLAIN SELECT * FROM t WHERE b IS NULL;
--#
-- source: suite/opt_trace/t/range_no_prot.test:39
CREATE TABLE t1(
 pk INT AUTO_INCREMENT PRIMARY KEY,
 col_geom GEOMETRY NOT NULL SRID 0
) ENGINE=MyISAM;
--#
-- source: suite/opt_trace/t/range_no_prot.test:44
INSERT INTO t1 VALUES (1, ST_GeomFromText('POINT(10 10)'));
--#
-- source: suite/opt_trace/t/range_no_prot.test:45
INSERT INTO t1 VALUES (2, ST_GeomFromText('POINT(11 11)'));
--#
-- source: suite/opt_trace/t/range_no_prot.test:47
CREATE SPATIAL INDEX idx3 on t1(col_geom);
--#
-- source: suite/opt_trace/t/range_no_prot.test:50
EXPLAIN
SELECT pk, ST_AsText(col_geom)
FROM t1 
WHERE MBREquals(t1.col_geom, ST_GeomFromText('POINT(12 13)'));
--#
-- source: suite/opt_trace/t/range_no_prot.test:55
SELECT show_json_object('"range_scan_alternatives": [', TRACE)
FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: suite/opt_trace/t/range_no_prot.test:59
DROP FUNCTION show_json_object;
--#
-- source: suite/opt_trace/t/skip_scan.test:8
SET optimizer_switch = 'skip_scan=on';
--#
-- source: suite/opt_trace/t/skip_scan.test:13
EXPLAIN SELECT a, b, c, d FROM t WHERE a = 2 AND d >= 98 AND e = 2;
--#
-- source: suite/opt_trace/t/skip_scan.test:14
SELECT count(*) FROM information_schema.optimizer_trace WHERE trace LIKE '%query_references_nonkey_column%';
--#
-- source: suite/opt_trace/t/skip_scan.test:16
EXPLAIN SELECT a, b, c, d FROM t WHERE a = 5 OR b = 2 AND d >= 98;
--#
-- source: suite/opt_trace/t/skip_scan.test:17
SELECT count(*) FROM information_schema.optimizer_trace WHERE trace LIKE '%disjuntive_predicate_present%';
--#
-- source: suite/opt_trace/t/skip_scan.test:19
EXPLAIN SELECT a, b, c, d FROM t WHERE a = 5 OR b = 2 OR d >= 98;
--#
-- source: suite/opt_trace/t/skip_scan.test:22
EXPLAIN SELECT a, b, c, d FROM t WHERE a = 5 OR d >= 98;
--#
-- source: suite/opt_trace/t/skip_scan.test:25
EXPLAIN SELECT a, b, c, d FROM t WHERE ((a = 5 AND b = 2) OR a = 2) and d >= 98;
--#
-- source: suite/opt_trace/t/skip_scan.test:26
SELECT count(*) FROM information_schema.optimizer_trace WHERE trace LIKE '%keypart_in_disjunctive_query%';
--#
-- source: suite/opt_trace/t/skip_scan.test:28
EXPLAIN SELECT a, b, c, d FROM t WHERE a > 2 AND d >= 98;
--#
-- source: suite/opt_trace/t/skip_scan.test:29
SELECT count(*) FROM information_schema.optimizer_trace WHERE trace LIKE '%prefix_not_const_equality%';
--#
-- source: suite/opt_trace/t/skip_scan.test:31
EXPLAIN SELECT a, b, c, d FROM t WHERE a = 2 AND (d >= 98 OR d < 2);
--#
-- source: suite/opt_trace/t/skip_scan.test:32
SELECT count(*) FROM information_schema.optimizer_trace WHERE trace LIKE '%range_predicate_too_complex%';
--#
-- source: suite/opt_trace/t/skip_scan.test:34
EXPLAIN SELECT a, b, c, d FROM t WHERE a = 2 AND b = 2;
--#
-- source: suite/opt_trace/t/skip_scan.test:35
SELECT count(*) FROM information_schema.optimizer_trace WHERE trace LIKE '%no_range_predicate%';
--#
-- source: suite/opt_trace/t/skip_scan.test:37
EXPLAIN SELECT a, b, c, d FROM t WHERE (a < 1 OR a = 4 OR a = 5) AND b IN (1, 2, 3) AND d >= 98;
--#
-- source: suite/opt_trace/t/skip_scan.test:41
EXPLAIN SELECT a, b, c, d FROM t WHERE a IN (1, 2, 3, 4, 5) AND b IN (1, 2, 3) AND d >= 98;
--#
-- source: suite/opt_trace/t/skip_scan.test:42
SELECT * FROM information_schema.optimizer_trace;
--#
-- source: suite/opt_trace/t/skip_scan.test:44
EXPLAIN SELECT b, c, d FROM t WHERE a = 5 AND c > 4 AND d < 3;
--#
-- source: suite/opt_trace/t/skip_scan.test:47
EXPLAIN SELECT b, c, d FROM t WHERE a = 5 AND d < 3;
--#
-- source: suite/opt_trace/t/skip_scan.test:50
ANALYZE TABLE t UPDATE HISTOGRAM ON d WITH 10 BUCKETS;
--#
-- source: suite/opt_trace/t/skip_scan.test:51
EXPLAIN SELECT b FROM t WHERE d < 2;
--#
-- source: suite/opt_trace/t/skip_scan.test:61
CREATE TABLE t1 (f1 VARCHAR(10), f2 CHAR(10), f3 INT, KEY(f1, f2, f3));
--#
-- source: suite/opt_trace/t/skip_scan.test:62
INSERT INTO t1 VALUES ('a', 'aaaa', 1);
--#
-- source: suite/opt_trace/t/skip_scan.test:64
EXPLAIN SELECT   count(*) FROM t1 WHERE f1 BETWEEN 'a' and 'a ' AND f3 > 0;
--#
-- source: suite/opt_trace/t/skip_scan.test:65
SELECT count(*) FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE WHERE trace LIKE '%prefix_not_const_equality%';
--#
-- source: suite/opt_trace/t/temp_table.test:12
CREATE TABLE tmp (
  pk INT PRIMARY KEY AUTO_INCREMENT,
  col1 CHAR (1)
);
--#
-- source: suite/opt_trace/t/temp_table.test:17
INSERT INTO tmp(col1) VALUES ('a'),('b'),('c'),('d'),('e'),('f'),('g'),('h');
--#
-- source: suite/opt_trace/t/temp_table.test:19
CREATE TABLE t1 (
  uniq VARCHAR(10),
  col1 VARCHAR(10),
  col2 VARCHAR(1024)
) CHARSET utf8mb4;
--#
-- source: suite/opt_trace/t/temp_table.test:25
INSERT INTO t1 SELECT pk, col1, col1 FROM tmp;
--#
-- source: suite/opt_trace/t/temp_table.test:30
SELECT uniq, col1 FROM t1 GROUP BY col2,uniq LIMIT 3;
--#
-- source: suite/opt_trace/t/temp_table.test:36
SELECT uniq, col1, col2 FROM t1 GROUP BY uniq ;
--#
-- source: suite/opt_trace/t/temp_table.test:40
select @@tmp_table_size;
--#
-- source: suite/opt_trace/t/temp_table.test:41
SET @old_size= @@tmp_table_size;
--#
-- source: suite/opt_trace/t/temp_table.test:42
SET SESSION tmp_table_size= 1024;
--#
-- source: suite/opt_trace/t/temp_table.test:43
SET SESSION internal_tmp_mem_storage_engine='memory';
--#
-- source: suite/opt_trace/t/temp_table.test:45
INSERT INTO t1 SELECT pk+8, col1, col1 FROM tmp;
--#
-- source: suite/opt_trace/t/temp_table.test:48
SELECT uniq, col1, col2 FROM t1 GROUP BY uniq;
--#
-- source: suite/opt_trace/t/temp_table.test:52
SET SESSION internal_tmp_mem_storage_engine=default;
--#
-- source: suite/opt_trace/t/temp_table.test:57
SELECT pool_id FROM information_schema.INNODB_BUFFER_PAGE LIMIT 1;
--#
-- source: suite/opt_trace/t/temp_table.test:62
DROP TABLE t1, tmp;
--#
-- source: suite/opt_trace/t/temp_table.test:68
CREATE TABLE t1 (
  c1 INT AUTO_INCREMENT PRIMARY KEY,
  c2 VARCHAR(250)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/opt_trace/t/temp_table.test:73
INSERT INTO t1(c2) VALUES ('b'),('b');
--#
-- source: suite/opt_trace/t/temp_table.test:74
INSERT INTO t1(c2) SELECT t1.c2 FROM t1, t1 t2, t1 t3, t1 t4, t1 t5, t1 t6;
--#
-- source: suite/opt_trace/t/temp_table.test:76
SET @@max_heap_table_size=1;
--#
-- source: suite/opt_trace/t/temp_table.test:77
SET @@group_concat_max_len= 500;
--#
-- source: suite/opt_trace/t/temp_table.test:88
SELECT c1,GROUP_CONCAT(c2) cc FROM
  (SELECT * FROM t1 UNION SELECT c1, 'a' FROM t1) tt
  GROUP BY c1
  ORDER BY cc;
--#
-- source: suite/opt_trace/t/temp_table.test:105
CREATE TABLE t1(name VARCHAR(64), type TEXT);
--#
-- source: suite/opt_trace/t/temp_table.test:106
INSERT INTO t1(name, type) VALUES
  ('t1', 'table'),
  ('t2', 'table'),
  ('t3', 'table'),
  ('t4', 'table'),
  ('t5', 'table'),
  ('t6', 'table'),
  ('t7', 'table'),
  ('t8', 'table'),
  ('t9', 'table'),
  ('t10', 'table'),
  ('t11', 'table');
--#
-- source: suite/opt_trace/t/temp_table.test:119
CREATE TABLE t2(name VARCHAR(64), data TEXT);
--#
-- source: suite/opt_trace/t/temp_table.test:120
INSERT INTO t2(name, data) VALUES
  ('t1', 'data'),
  ('t2', 'data'),
  ('t3', 'data'),
  ('t4', 'data'),
  ('t5', 'data'),
  ('t6', 'data'),
  ('t7', 'data'),
  ('t8', 'data');
--#
-- source: suite/opt_trace/t/temp_table.test:141
SET SESSION internal_tmp_mem_storage_engine=MEMORY;
--#
-- source: suite/opt_trace/t/temp_table.test:142
SET @@session.optimizer_trace='enabled=on';
--#
-- source: suite/opt_trace/t/temp_table.test:143
SET @@session.tmp_table_size = 1024;
--#
-- source: suite/opt_trace/t/temp_table.test:144
SET @@optimizer_switch='semijoin=off';
--#
-- source: suite/opt_trace/t/temp_table.test:146
SELECT name, data FROM t2 WHERE name IN
( SELECT name FROM t1 WHERE type='table');
--#
-- source: suite/opt_trace/t/temp_table.test:152
SET @@session.optimizer_trace='enabled=default';
--#
-- source: suite/opt_trace/t/temp_table.test:153
SET @@session.tmp_table_size = default;
--#
-- source: suite/opt_trace/t/temp_table.test:154
SET @@optimizer_switch='semijoin=default';
--#
-- source: suite/parts/t/part_ctype_utf32.test:20
CREATE TABLE t1 (
 a enum('a') CHARACTER SET utf32 COLLATE utf32_spanish2_ci
) PARTITION BY KEY(a) PARTITIONS 2;
--#
-- source: suite/parts/t/partition-dml-1-1-innodb-modes.test:5
set @save_sqlmode= @@global.sql_mode;
--#
-- source: suite/parts/t/partition_alter1_1_2_innodb.test:40
SET @max_row = 20;
--#
-- source: suite/parts/t/partition_analyze.test:12
INSERT INTO t1 VALUES(0,'abc'),(100,'abc'),(200,'abc'),(300,'abc'),(400,'abc');
--#
-- source: suite/parts/t/partition_analyze.test:15
ALTER TABLE t1 ANALYZE PARTITION p1,p2;
--#
-- source: suite/parts/t/partition_basic_symlink_innodb.test:58
PARTITION BY HASH (c1) (
  PARTITION p0
    DATA DIRECTORY = '$MYSQLTEST_VARDIR/mysql-test-data-dir'
    INDEX DIRECTORY = '$MYSQLTEST_VARDIR/mysql-test-idx-dir',
  PARTITION p1
    DATA DIRECTORY = '$MYSQLTEST_VARDIR/mysql-test-data-dir'
    INDEX DIRECTORY = '$MYSQLTEST_VARDIR/mysql-test-idx-dir'
);
--#
-- source: suite/parts/t/partition_basic_symlink_innodb.test:80
PARTITION BY HASH (c1)
(PARTITION p0
 DATA DIRECTORY = '$MYSQLTEST_VARDIR/mysql-test-data-dir'
 INDEX DIRECTORY = '$MYSQLTEST_VARDIR/mysql-test-idx-dir',
 PARTITION p1
 DATA DIRECTORY = '$MYSQLTEST_VARDIR/mysql-test-data-dir'
 INDEX DIRECTORY = '$MYSQLTEST_VARDIR/mysql-test-idx-dir'
);
--#
-- source: suite/parts/t/partition_basic_symlink_innodb.test:94
DATA DIRECTORY = '$MYSQLTEST_VARDIR/mysql-test-data-dir'
PARTITION BY HASH (c1)
(PARTITION p0,
 PARTITION p1
);
--#
-- source: suite/parts/t/partition_basic_symlink_innodb.test:144
ALTER TABLE t1 engine=InnoDB;
--#
-- source: suite/parts/t/partition_basic_symlink_innodb.test:148
ALTER TABLE t2 engine=InnoDB;
--#
-- source: suite/parts/t/partition_basic_symlink_innodb.test:199
ENGINE = InnoDB
   DATA DIRECTORY '$MYSQLTEST_VARDIR/tmp'
   PARTITION BY LIST (a) (
    PARTITION p0 VALUES IN (0),
    PARTITION p1 VALUES IN (1)
  );
--#
-- source: suite/parts/t/partition_basic_symlink_innodb.test:244
SELECT * FROM test2.t1;
--#
-- source: suite/parts/t/partition_basic_symlink_innodb.test:246
DROP TABLE test2.t1;
--#
-- source: suite/parts/t/partition_change_from_range_to_hash_key.test:6
INSERT INTO t1 VALUES(0,'abc'),(5,'abc'),(10,'abc'),(15,'abc'),(20,'abc'),(25,'abc'),(30,'abc'),(35,'abc');
--#
-- source: suite/parts/t/partition_change_from_range_to_hash_key.test:98
ALTER TABLE t1 PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_check.test:15
ALTER TABLE t1 CHECK PARTITION p1,p2;
--#
-- source: suite/parts/t/partition_debug_sync_innodb.test:14
INSERT INTO t1 VALUES (1), (11), (21), (33);
--#
-- source: suite/parts/t/partition_debug_sync_innodb.test:16
DELETE FROM t1 WHERE a = 11;
--#
-- source: suite/parts/t/partition_debug_sync_innodb.test:23
ALTER TABLE t1 TRUNCATE PARTITION pMax;
--#
-- source: suite/parts/t/partition_debug_sync_innodb.test:28
SELECT COUNT(*) = 1 FROM INFORMATION_SCHEMA.PROCESSLIST
    WHERE STATE = "Waiting for table metadata lock" AND
          INFO = "ALTER TABLE t1 TRUNCATE PARTITION pMax";
--#
-- source: suite/parts/t/partition_debug_sync_innodb.test:65
insert into t1 values (1), (11), (21), (33);
--#
-- source: suite/parts/t/partition_debug_sync_innodb.test:71
SET DEBUG_SYNC='before_open_in_IS_query SIGNAL parked WAIT_FOR open';
--#
-- source: suite/parts/t/partition_debug_sync_innodb.test:73
SELECT TABLE_SCHEMA, TABLE_NAME, PARTITION_NAME, PARTITION_ORDINAL_POSITION,
       PARTITION_DESCRIPTION, TABLE_ROWS
FROM INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_NAME = 't1' AND TABLE_SCHEMA = 'test';
--#
-- source: suite/parts/t/partition_debug_sync_innodb.test:79
SET DEBUG_SYNC = 'now WAIT_FOR parked';
--#
-- source: suite/parts/t/partition_debug_sync_innodb.test:80
SET DEBUG_SYNC = 'alter_table_inplace_before_commit SIGNAL open WAIT_FOR alter';
--#
-- source: suite/parts/t/partition_debug_sync_innodb.test:83
ALTER TABLE t1 REORGANIZE PARTITION p0 INTO
(PARTITION p1 VALUES LESS THAN (10),
 PARTITION p10 VALUES LESS THAN MAXVALUE);
--#
-- source: suite/parts/t/partition_debug_sync_innodb.test:89
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" and
        info LIKE "SELECT TABLE_SCHEMA, TABLE_NAME, PARTITION_NAME%";
--#
-- source: suite/parts/t/partition_debug_sync_innodb.test:93
SET DEBUG_SYNC = 'now SIGNAL alter';
--#
-- source: suite/parts/t/partition_exch_myisam_innodb.test:18
ALTER TABLE tp EXCHANGE PARTITION p0 WITH TABLE t_10;
--#
-- source: suite/parts/t/partition_exch_qa_10.test:19
CREATE PROCEDURE test_p1 ()
BEGIN
ALTER TABLE t_10 ADD UNIQUE INDEX USING BTREE (a);
ALTER TABLE tp   ADD UNIQUE INDEX USING BTREE (a);
ALTER TABLE tp EXCHANGE PARTITION p0 WITH TABLE t_10;
ALTER TABLE tp   DROP INDEX a;
ALTER TABLE t_10 DROP INDEX a;
END|
DELIMITER ;|
CALL test_p1;
--sorted_result
SELECT * FROM t_10;
--sorted_result
SELECT * FROM tp WHERE a BETWEEN 0 AND 9;
DROP PROCEDURE test_p1;

SET @save_autocommit= @@autocommit;
SET @@autocommit= OFF;
SHOW VARIABLES LIKE '%autocommit%';
DELIMITER;
--#
-- source: suite/parts/t/partition_exch_qa_11.test:18
SET @part= 'p0';
--#
-- source: suite/parts/t/partition_exch_qa_11.test:19
SET @part_tab= 'tp';
--#
-- source: suite/parts/t/partition_exch_qa_11.test:20
SET @table= 't_10';
--#
-- source: suite/parts/t/partition_exch_qa_11.test:22
PREPARE test_stmt1 FROM @s;
--#
-- source: suite/parts/t/partition_exch_qa_11.test:23
EXECUTE test_stmt1;
--#
-- source: suite/parts/t/partition_exch_qa_11.test:25
SELECT * FROM t_10;
--#
-- source: suite/parts/t/partition_exch_qa_11.test:28
DEALLOCATE PREPARE test_stmt1;
--#
-- source: suite/parts/t/partition_exch_qa_11.test:31
SET @s= CONCAT('ALTER TABLE ',@part_tab,' EXCHANGE PARTITION ? WITH TABLE ?');
--#
-- source: suite/parts/t/partition_exch_qa_12.test:14
DROP TABLE IF EXISTS t_10;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:15
DROP TABLE IF EXISTS t_100;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:16
DROP TABLE IF EXISTS t_1000;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:17
DROP TABLE IF EXISTS tp;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:18
DROP TABLE IF EXISTS tsp;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:19
DROP TABLE IF EXISTS t_empty;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:20
DROP TABLE IF EXISTS t_null;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:88
INSERT INTO t_10 VALUES (1, "One"), (3, "Three"), (5, "Five"), (9, "Nine");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:91
INSERT INTO t_100 VALUES (11, "Eleven"), (13, "Thirdteen"), (15, "Fifeteen"), (19, "Nineteen");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:92
INSERT INTO t_100 VALUES (91, "Ninety-one"), (93, "Ninety-three"), (95, "Ninety-five"), (99, "Ninety-nine");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:95
INSERT INTO t_1000 VALUES (111, "Hundred elven"), (113, "Hundred thirdteen"), (115, "Hundred fiveteen"), (119, "Hundred nineteen");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:96
INSERT INTO t_1000 VALUES (131, "Hundred thirty-one"), (133, "Hundred thirty-three"), (135, "Hundred thirty-five"), (139, "Hundred thirty-nine");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:97
INSERT INTO t_1000 VALUES (151, "Hundred fifty-one"), (153, "Hundred fifty-three"), (155, "Hundred fity-five"), (159, "Hundred fifty-nine");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:98
INSERT INTO t_1000 VALUES (191, "Hundred ninety-one"), (193, "Hundred ninety-three"), (195, "Hundred ninety-five"), (199, "Hundred ninety-nine");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:101
INSERT INTO t_null VALUES (1, "NULL");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:104
INSERT INTO tp VALUES (2, "Two"), (4, "Four"), (6, "Six"), (8, "Eight");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:105
INSERT INTO tp VALUES (12, "twelve"), (14, "Fourteen"), (16, "Sixteen"), (18, "Eightteen");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:106
INSERT INTO tp VALUES (112, "Hundred twelve"), (114, "Hundred fourteen"), (116, "Hundred sixteen"), (118, "Hundred eightteen");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:107
INSERT INTO tp VALUES (122, "Hundred twenty-two"), (124, "Hundred twenty-four"), (126, "Hundred twenty-six"), (128, "Hundred twenty-eight");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:108
INSERT INTO tp VALUES (162, "Hundred sixty-two"), (164, "Hundred sixty-four"), (166, "Hundred sixty-six"), (168, "Hundred sixty-eight");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:109
INSERT INTO tp VALUES (182, "Hundred eighty-two"), (184, "Hundred eighty-four"), (186, "Hundred eighty-six"), (188, "Hundred eighty-eight");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:112
INSERT INTO tsp VALUES (2, "Two"), (4, "Four"), (6, "Six"), (8, "Eight");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:113
INSERT INTO tsp VALUES (12, "twelve"), (14, "Fourteen"), (16, "Sixteen"), (18, "Eightteen");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:114
INSERT INTO tsp VALUES (112, "Hundred twelve"), (114, "Hundred fourteen"), (116, "Hundred sixteen"), (118, "Hundred eightteen");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:115
INSERT INTO tsp VALUES (122, "Hundred twenty-two"), (124, "Hundred twenty-four"), (126, "Hundred twenty-six"), (128, "Hundred twenty-eight");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:116
INSERT INTO tsp VALUES (162, "Hundred sixty-two"), (164, "Hundred sixty-four"), (166, "Hundred sixty-six"), (168, "Hundred sixty-eight");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:117
INSERT INTO tsp VALUES (182, "Hundred eight-two"), (184, "Hundred eighty-four"), (186, "Hundred eighty-six"), (188, "Hundred eighty-eight");
--#
-- source: suite/parts/t/partition_exch_qa_12.test:120
AS SELECT a, b FROM t_10 WHERE MOD(a,5)= 1;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:122
AS SELECT a, b FROM t_10 WHERE MOD(a,5)= 2;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:124
AS SELECT a, b FROM t_10 WHERE MOD(a,5)= 3;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:126
AS SELECT a, b FROM t_10 WHERE MOD(a,5)= 4;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:128
AS SELECT a, b FROM t_10 WHERE MOD(a,5)= 0;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:130
SHOW CREATE TABLE t_10;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:131
SHOW CREATE TABLE t_100;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:132
SHOW CREATE TABLE t_1000;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:142
SELECT * FROM t_100;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:144
SELECT * FROM t_1000;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:150
SELECT * FROM tsp_00;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:152
SELECT * FROM tsp_01;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:154
SELECT * FROM tsp_02;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:156
SELECT * FROM tsp_03;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:158
SELECT * FROM tsp_04;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:171
SELECT TABLE_NAME, ROW_FORMAT FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'test'
AND TABLE_NAME IN ('tp', 't_100');
--#
-- source: suite/parts/t/partition_exch_qa_12.test:175
ALTER TABLE tp EXCHANGE PARTITION p1 WITH TABLE t_100;
--#
-- source: suite/parts/t/partition_exch_qa_12.test:180
ALTER TABLE tp EXCHANGE PARTITION p1 WITH TABLE t_1000;
--#
-- source: suite/parts/t/partition_exch_qa_15.test:19
CREATE TABLE t_11 (a INT, b VARCHAR(55), 
             FOREIGN KEY (a) REFERENCES t_10 (a) ON DELETE CASCADE)
             ENGINE= InnoDB;
--#
-- source: suite/parts/t/partition_exch_qa_15.test:24
ALTER TABLE tp EXCHANGE PARTITION p0 WITH TABLE t_11;
--#
-- source: suite/parts/t/partition_exch_qa_15.test:26
DROP TABLE IF EXISTS t_11;
--#
-- source: suite/parts/t/partition_exch_qa_2.test:61
PARTITION BY KEY() AS SELECT * FROM t_10;
--#
-- source: suite/parts/t/partition_exch_qa_2.test:69
ALTER TABLE tp EXCHANGE PARTITION p0 WITH TABLE tsp;
--#
-- source: suite/parts/t/partition_exch_qa_2.test:72
ALTER TABLE tsp EXCHANGE PARTITION p0 WITH TABLE t_10;
--#
-- source: suite/parts/t/partition_exch_qa_2.test:75
ALTER TABLE tp EXCHANGE PARTITION p0 WITH TABLE t_100;
--#
-- source: suite/parts/t/partition_exch_qa_2.test:78
ALTER TABLE tp EXCHANGE PARTITION p2 WITH TABLE t_10;
--#
-- source: suite/parts/t/partition_exch_qa_3.test:44
ALTER TABLE tsp EXCHANGE PARTITION sp00 WITH TABLE tsp_00;
--#
-- source: suite/parts/t/partition_exch_qa_6.test:17
GRANT USAGE ON *.* TO test2@localhost;
--#
-- source: suite/parts/t/partition_exch_qa_6.test:18
GRANT CREATE, DROP, ALTER, UPDATE, INSERT, SELECT ON test.* TO test2@localhost;
--#
-- source: suite/parts/t/partition_exch_qa_6.test:30
SELECT * FROM tp WHERE a BETWEEN 0 AND 10;
--#
-- source: suite/parts/t/partition_exch_qa_6.test:41
SELECT * FROM tsp WHERE a BETWEEN 0 AND 10;
--#
-- source: suite/parts/t/partition_exch_qa_6.test:53
REVOKE INSERT ON test.* FROM test2@localhost;
--#
-- source: suite/parts/t/partition_exch_qa_6.test:67
GRANT INSERT ON test.* TO test2@localhost;
--#
-- source: suite/parts/t/partition_exch_qa_6.test:68
REVOKE CREATE ON test.* FROM test2@localhost;
--#
-- source: suite/parts/t/partition_exch_qa_6.test:81
GRANT CREATE ON test.* TO test2@localhost;
--#
-- source: suite/parts/t/partition_exch_qa_6.test:82
REVOKE DROP ON test.* FROM test2@localhost;
--#
-- source: suite/parts/t/partition_hash_date_function.test:4
CREATE TABLE t2 (c1 TINYINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:7
CREATE TABLE t2 (c1 SMALLINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:10
CREATE TABLE t2 (c1 MEDIUMINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:13
CREATE TABLE t2 (c1 INT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:16
CREATE TABLE t2 (c1 INTEGER NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:19
CREATE TABLE t2 (c1 BIGINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:22
CREATE TABLE t2 (c1 TINYINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:25
CREATE TABLE t2 (c1 SMALLINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:28
CREATE TABLE t2 (c1 MEDIUMINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:31
CREATE TABLE t2 (c1 INT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:34
CREATE TABLE t2 (c1 INTEGER NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:37
CREATE TABLE t2 (c1 BIGINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(YEAR(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:40
CREATE TABLE t2 (c1 TINYINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:43
CREATE TABLE t2 (c1 SMALLINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:46
CREATE TABLE t2 (c1 MEDIUMINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:49
CREATE TABLE t2 (c1 INT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:52
CREATE TABLE t2 (c1 INTEGER NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:55
CREATE TABLE t2 (c1 BIGINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:58
CREATE TABLE t2 (c1 TINYINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:61
CREATE TABLE t2 (c1 SMALLINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:64
CREATE TABLE t2 (c1 MEDIUMINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:67
CREATE TABLE t2 (c1 INT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:70
CREATE TABLE t2 (c1 INTEGER NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:73
CREATE TABLE t2 (c1 BIGINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(MONTH(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:76
CREATE TABLE t2 (c1 TINYINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:79
CREATE TABLE t2 (c1 SMALLINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:82
CREATE TABLE t2 (c1 MEDIUMINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:85
CREATE TABLE t2 (c1 INT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:88
CREATE TABLE t2 (c1 INTEGER NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:91
CREATE TABLE t2 (c1 BIGINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:94
CREATE TABLE t2 (c1 TINYINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:97
CREATE TABLE t2 (c1 SMALLINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:100
CREATE TABLE t2 (c1 MEDIUMINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:103
CREATE TABLE t2 (c1 INT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:106
CREATE TABLE t2 (c1 INTEGER NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:109
CREATE TABLE t2 (c1 BIGINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAY(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:112
CREATE TABLE t2 (c1 TINYINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:115
CREATE TABLE t2 (c1 SMALLINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:118
CREATE TABLE t2 (c1 MEDIUMINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:121
CREATE TABLE t2 (c1 INT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:124
CREATE TABLE t2 (c1 INTEGER NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:127
CREATE TABLE t2 (c1 BIGINT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:130
CREATE TABLE t2 (c1 TINYINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:133
CREATE TABLE t2 (c1 SMALLINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:136
CREATE TABLE t2 (c1 MEDIUMINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:139
CREATE TABLE t2 (c1 INT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:142
CREATE TABLE t2 (c1 INTEGER NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_hash_date_function.test:145
CREATE TABLE t2 (c1 BIGINT NOT NULL, c2 CHAR(5),c3 DATETIME) PARTITION BY HASH(DAYOFWEEK(c3));
--#
-- source: suite/parts/t/partition_icp.test:7
CREATE TABLE t1 (a int PRIMARY KEY, b BLOB, c varchar(16) DEFAULT 'Filler...', INDEX (b(4), a))
PARTITION BY HASH (a) PARTITIONS 3;
--#
-- source: suite/parts/t/partition_icp.test:12
INSERT INTO t1 (a, b) VALUES (1, 0xdeadbeef), (2, "text filler"),
(3, 'filler...'), (4, " more filler "), (5, "test text"), (6, "testing...");
--#
-- source: suite/parts/t/partition_icp.test:21
SELECT JSON_EXTRACT(@plan, '$**.pushed_index_condition') AS pushed_condition;
--#
-- source: suite/parts/t/partition_innodb_status_file.test:2
CREATE TABLE t1 (a INT) ENGINE = InnoDB PARTITION BY HASH(a);
--#
-- source: suite/parts/t/partition_innodb_status_file.test:3
INSERT INTO t1 VALUES (0), (1), (2);
--#
-- source: suite/parts/t/partition_innodb_status_file.test:5
UPDATE t1 SET a = 5 WHERE a = 1;
--#
-- source: suite/parts/t/partition_innodb_status_file.test:9
SET innodb_lock_wait_timeout = 20;
--#
-- source: suite/parts/t/partition_innodb_status_file.test:12
UPDATE t1 SET a = 3 WHERE a = 1;
--#
-- source: suite/parts/t/partition_key.test:7
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:10
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:13
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:16
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:19
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:22
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:25
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:28
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:31
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:34
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:37
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:40
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_key.test:43
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:46
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:49
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:52
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:55
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:58
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:61
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:64
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:67
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:70
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:73
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:76
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_key.test:79
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:82
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:85
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:88
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:91
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:94
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:97
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:100
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:103
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:106
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:109
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:112
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_key.test:115
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:118
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:121
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:124
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:127
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:130
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:133
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:136
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:139
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:142
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:145
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_key.test:148
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:8
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:11
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:14
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:17
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:20
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:23
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:26
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:29
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:32
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:35
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:38
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:41
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_linear_key.test:44
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:47
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:50
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:53
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:56
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:59
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:62
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:65
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:68
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:71
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:74
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:77
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 4;
--#
-- source: suite/parts/t/partition_linear_key.test:80
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:83
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:86
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:89
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:92
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:95
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:98
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:101
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:104
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:107
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:110
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:113
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 5;
--#
-- source: suite/parts/t/partition_linear_key.test:116
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:119
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:122
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:125
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:128
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:131
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:134
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:137
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:140
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:143
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:146
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_linear_key.test:149
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 99;
--#
-- source: suite/parts/t/partition_optimize.test:17
ALTER TABLE t1 OPTIMIZE PARTITION p1,p2;
--#
-- source: suite/parts/t/partition_rebuild.test:15
ALTER TABLE t1 REBUILD PARTITION p1,p2;
--#
-- source: suite/parts/t/partition_remove.test:5
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:16
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:27
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:38
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:49
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:60
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:71
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
