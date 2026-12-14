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
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:271
select "--- Test 6 reading stdin --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:277
select "--- Test 7 reading stdin w/position --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:286
select "--- Test 8 switch internal charset --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:305
create table t4 (f text character set utf8mb3);
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:306
create table t5 (f text character set cp932);
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:314
rename table t4 to t04, t5 to t05;
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:319
select HEX(f) from t05;
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:320
select HEX(f) from t5;
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:330
select "--- Test cleanup --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:342
CREATE TABLE t1 (a INT NOT NULL KEY, b INT);
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:361
DROP TABLE IF EXISTS t1, t2, t3, t04, t05, t4, t5;
--#
-- source: suite/rpl_nogtid/t/rpl_row_until.test:16
CREATE TABLE t1(n INT NOT NULL AUTO_INCREMENT PRIMARY KEY);
--#
-- source: suite/rpl_nogtid/t/rpl_row_until.test:27
CREATE TABLE t2(n INT NOT NULL AUTO_INCREMENT PRIMARY KEY);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:29
call mtr.add_suppression("Semi-sync source failed on net_flush.. before waiting for replica reply");
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:83
show variables like 'rpl_semi_sync_source_enabled';
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:90
show status like 'Rpl_semi_sync_source_clients';
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:91
show status like 'Rpl_semi_sync_source_status';
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:92
show status like 'Rpl_semi_sync_source_yes_tx';
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:149
show variables like 'rpl_semi_sync_replica_enabled';
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:166
show status like 'Rpl_semi_sync_source_no_tx';
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:223
show status like 'Rpl_semi_sync_replica_status';
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:236
CREATE TABLE t2(c1 INT) ENGINE=innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:245
CREATE TEMPORARY TABLE t3 SELECT c1 FROM t2 where 1=1;
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:250
INSERT INTO t2 VALUES(22);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:287
insert into t1 values (500);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:367
SHOW STATUS LIKE 'Rpl_semi_sync_source_no_tx';
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:368
SHOW STATUS LIKE 'Rpl_semi_sync_source_yes_tx';
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:371
FLUSH NO_WRITE_TO_BINLOG STATUS;
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:404
show status like 'Rpl_relay%';
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:490
CHANGE REPLICATION SOURCE to SOURCE_USER='rpl',SOURCE_PASSWORD='rpl', GET_SOURCE_PUBLIC_KEY=1;
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:503
Insert into t1 values (4);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:546
select subsystem, error_code
  from performance_schema.error_log
 where error_code="MY-011170" limit 1;
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:558
SHOW STATUS LIKE 'Rpl_semi_sync_replica_status';
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:660
CHANGE REPLICATION SOURCE to SOURCE_USER='root',SOURCE_PASSWORD='', GET_SOURCE_PUBLIC_KEY=0;
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_ack_thread.test:22
CALL mtr.add_suppression("Semi-sync source failed on net_flush().*");
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_ack_thread.test:40
CREATE TABLE t1(c1 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_ack_thread.test:127
SELECT name, type, processlist_state FROM performance_schema.threads
  WHERE name LIKE "%Ack_receiver";
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_ack_thread.test:182
CALL mtr.add_suppression("Failed to start semi-sync ACK receiver thread.*");
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_ack_thread.test:183
CALL mtr.add_suppression("Failed to register replica to semi-sync ACK receiver thread.*");
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_ack_thread.test:184
CALL mtr.add_suppression("Failed to stop ack receiver thread on my_thread_join.*");
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_ack_thread.test:185
CALL mtr.add_suppression("Run function 'transmit_start' .* failed");
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_ack_thread.test:232
CHANGE REPLICATION SOURCE TO SOURCE_RETRY_COUNT = 1, SOURCE_CONNECT_RETRY = 5;
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_ack_thread.test:242
SET debug_sync= 'now SIGNAL signal.get_source_uuid';
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_after_sync.test:41
CALL mtr.add_suppression("Failed to run 'after_sync' hook");
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_after_sync.test:56
CALL mtr.add_suppression("An error occurred during sync stage of the commit.");
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_binlog_suffix_exceed_six_digit.test:34
Timeout waiting for reply of binlog
Got an error reading communication packets
Semi-sync source failed on net_flush.. before waiting for replica reply
;
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_binlog_suffix_exceed_six_digit.test:81
CREATE TABLE t2 (s VARCHAR(4096));
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_binlog_suffix_exceed_six_digit.test:88
INSERT INTO t2 VALUES (REPEAT("a", 4096));
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_deadlock.test:46
SET DEBUG_SYNC= "before_process_commit_stage_queue WAIT_FOR signal.rotate_finished";
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_deadlock.test:76
SET DEBUG_SYNC= "before_rotate_binlog SIGNAL signal.rotate_finished";
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_future_logpos.test:20
call mtr.add_suppression("Timeout waiting for reply of binlog*");
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_future_logpos.test:21
call mtr.add_suppression("Read semi-sync reply network error");
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_future_logpos.test:23
CALL mtr.add_suppression("Could not find first log file name in binary log");
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_future_logpos.test:41
CHANGE REPLICATION SOURCE TO SOURCE_LOG_FILE='master-bin.000002', SOURCE_LOG_POS=4, SOURCE_AUTO_POSITION=0;
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_install_at_start_server.test:6
CALL mtr.add_suppression(".*Got an error reading communication packets.*");
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_shutdown_hang.test:31
call mtr.add_suppression("SEMISYNC: Forced shutdown. Some updates might not be replicated.");
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:86
INSERT INTO t1 VALUES(102);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:87
INSERT INTO t1 VALUES(103);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:100
INSERT INTO t1 VALUES(101);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:131
SET @original_debug = @@GLOBAL.debug;
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:262
INSERT INTO t1 VALUES(106);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:263
INSERT INTO t1 VALUES(107);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:272
INSERT INTO t1 VALUES(108);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:273
INSERT INTO t1 VALUES(109);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:290
INSERT INTO t1 VALUES(110);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:291
INSERT INTO t1 VALUES(111);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:302
INSERT INTO t1 VALUES(112);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:303
INSERT INTO t1 VALUES(113);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:409
CALL mtr.add_suppression(".* Failed to allocate memory for ack_array .*");
--#
-- source: suite/rpl_nogtid/t/rpl_server_uuid.test:24
CALL mtr.add_suppression(".*source and replica have equal MySQL server UUIDs.*");
--#
-- source: suite/rpl_nogtid/t/rpl_server_uuid.test:25
CALL mtr.add_suppression("Source's UUID has changed, although this should not happen unless you have changed it manually");
--#
-- source: suite/rpl_nogtid/t/rpl_server_uuid.test:26
CALL mtr.add_suppression("Replica I/O: SET @source_heartbeat_period to source failed with error: Lost connection to MySQL server during query");
--#
-- source: suite/rpl_nogtid/t/rpl_server_uuid.test:27
CALL mtr.add_suppression("Notifying source by SET @master_binlog_checksum= @@global.binlog_checksum failed with error");
--#
-- source: suite/rpl_nogtid/t/rpl_server_uuid.test:150
CHANGE REPLICATION SOURCE TO SOURCE_PORT= 1111;
--#
-- source: suite/rpl_nogtid/t/rpl_server_uuid.test:194
CHANGE REPLICATION SOURCE TO SOURCE_HOST= '127.0.0.1', SOURCE_PORT= 1111;
--#
-- source: suite/rpl_nogtid/t/rpl_set_gtid_mode_ongoing_wait_function.test:46
SET @@SESSION.DEBUG_SYNC = 'begin_wait_for_executed_gtid_set SIGNAL reached_wait_function';
--#
-- source: suite/rpl_nogtid/t/rpl_set_gtid_mode_ongoing_wait_function.test:55
SET @@SESSION.DEBUG_SYNC = 'now WAIT_FOR reached_wait_function';
--#
-- source: suite/rpl_nogtid/t/rpl_skip_locked.test:45
CREATE TABLE t3 SELECT * FROM t1 FOR UPDATE SKIP LOCKED;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_require_row_format_basics_sql.test:57
call mtr.add_suppression("The query does not comply with variable require_row_format restrictions.");
--#
-- source: suite/rpl_nogtid/t/rpl_slave_server_id_equal_to_zero.test:35
CALL mtr.add_suppression('Server id not set, will not start replica');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_server_id_equal_to_zero.test:36
CALL mtr.add_suppression('Replica is not configured or failed to initialize properly');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_server_id_equal_to_zero.test:71
START REPLICA FOR CHANNEL 'any_channel';
--#
-- source: suite/rpl_nogtid/t/rpl_slave_server_id_equal_to_zero.test:74
CHANGE REPLICATION SOURCE TO SOURCE_LOG_POS=4, SOURCE_HOST='127.0.0.1' FOR CHANNEL 'any_channel';
--#
-- source: suite/rpl_nogtid/t/rpl_slave_server_id_equal_to_zero.test:127
CHANGE REPLICATION SOURCE TO SOURCE_LOG_POS=4 FOR CHANNEL 'any_channel';
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:22
CREATE TABLE t1 (a INT, b INT) ENGINE=MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:23
CREATE TABLE t2 (c INT, d INT) ENGINE=MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:24
INSERT INTO t1 VALUES (1,1),(2,4),(3,9);
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:25
INSERT INTO t2 VALUES (1,1),(2,8),(3,27);
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:27
UPDATE t1,t2 SET b = d, d = b * 2 WHERE a = c;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:69
SET @foo = 12;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:71
INSERT INTO t1 VALUES(@foo, 2*@foo);
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:99
CREATE TABLE t4 (a INT, b VARCHAR(20)) ENGINE=innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:100
CREATE TABLE t5 (a INT, b VARCHAR(20)) ENGINE=innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:101
CREATE TABLE t6 (a INT, b VARCHAR(20)) ENGINE=innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:110
INSERT INTO t4 VALUES (2, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:111
INSERT INTO t5 VALUES (2, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:112
INSERT INTO t6 VALUES (2, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:116
INSERT INTO t4 VALUES (3, 'master/slave');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:117
INSERT INTO t5 VALUES (3, 'master/slave');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:118
INSERT INTO t6 VALUES (3, 'master/slave');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:121
SELECT * FROM t4 ORDER BY a;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:122
SELECT * FROM t5 ORDER BY a;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:146
INSERT INTO t4 VALUES (6, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:147
INSERT INTO t5 VALUES (6, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:148
INSERT INTO t6 VALUES (6, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:152
INSERT INTO t4 VALUES (7, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:153
INSERT INTO t5 VALUES (7, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:154
INSERT INTO t6 VALUES (7, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:182
INSERT INTO t4 VALUES (4, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:183
INSERT INTO t5 VALUES (4, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:184
INSERT INTO t6 VALUES (4, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:187
INSERT INTO t4 VALUES (5, 'master/slave');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:188
INSERT INTO t5 VALUES (5, 'master/slave');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:189
INSERT INTO t6 VALUES (5, 'master/slave');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:209
DROP TABLE t4, t5, t6;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip_myisam.test:105
CREATE TABLE t1 (a INT, b VARCHAR(20)) ENGINE=myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip_myisam.test:106
CREATE TABLE t2 (a INT, b VARCHAR(20)) ENGINE=myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip_myisam.test:107
CREATE TABLE t3 (a INT, b VARCHAR(20)) ENGINE=myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip_myisam.test:109
INSERT INTO t1 VALUES (1,'master/slave');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip_myisam.test:110
INSERT INTO t2 VALUES (1,'master/slave');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip_myisam.test:111
INSERT INTO t3 VALUES (1,'master/slave');
--#
-- source: suite/rpl_nogtid/t/rpl_sp_effects.test:19
create table t1 (a int) engine = innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_sp_effects.test:26
create procedure p1()
begin
  declare spv int default 0;
  while spv < 5 do
    insert into t1 values(spv+1);
    set spv=spv+1;
  end while;
end//
delimiter ;//

call p1();

--source include/rpl/sync_to_replica.inc
connection slave;
SELECT * FROM t1 ORDER BY a;
connection master;
SELECT * FROM t1 ORDER BY a;


delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_sp_effects.test:46
create procedure p2()
begin
  declare a int default 4;
  create table t2 engine = innodb as select a;
end//
delimiter ;//

call p2();
SELECT * FROM t2 ORDER BY a;
--source include/rpl/sync_to_replica.inc
connection slave;
SELECT * FROM t2 ORDER BY a;

connection master;
drop procedure p1;
drop procedure p2;
drop table t2;



delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_sp_effects.test:67
create function f1(x int) returns int
begin
  insert into t1 values(x);
  return x+1;
end//

create procedure p1(a int, b int)
begin
  declare v int default f1(5);
  if (f1(6)) then
    select 'yes';
  end if;
  set v = f1(7);
  while f1(8) < 1 do 
    select 'this cant be';
  end while;

end//
delimiter ;//

call p1(f1(1), f1(2));
SELECT * FROM t1 ORDER BY a;

create table t2(a int) engine = innodb;
insert into t2 values (10),(11);
SELECT a,f1(a) FROM t2 ORDER BY a;


insert into t2 select f1(3);
SELECT 'master:',a FROM t1 ORDER BY a;

--source include/rpl/sync_to_replica.inc
connection slave;
SELECT 'slave:',a FROM t1 ORDER BY a;

connection master;
drop procedure p1;
delete from t1;
delete from t2;


delete from t1;
insert into t2 values(1),(2);
create view v1 as select f1(a) as f from t2;
select * from v1 order by f;
--skip_if_hypergraph  
SELECT 'master:',a FROM t1 ORDER BY a;

--source include/rpl/sync_to_replica.inc
connection slave;
--skip_if_hypergraph  
SELECT 'slave:',a FROM t1 ORDER BY a;

connection master;
drop view v1;
delete from t1;


prepare s1 from 'select f1(?)';
set @xx=123;
execute s1 using @xx;
SELECT 'master:',a FROM t1 ORDER BY a;

--source include/rpl/sync_to_replica.inc
connection slave;
SELECT 'slave:',a FROM t1 ORDER BY a;

connection master;
delete from t1;



delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_sp_effects.test:140
create procedure p1(spv int)
begin
  declare c cursor for select f1(spv) from t2;
  while (spv > 2) do
    open c;
    fetch c into spv;
    close c;
    set spv= spv - 10;
  end while;
end//
delimiter ;//
call p1(15);
SELECT 'master:',a FROM t1 ORDER BY a;
--source include/rpl/sync_to_replica.inc
connection slave;
SELECT 'slave:',a FROM t1 ORDER BY a;

connection master;
drop procedure p1;
drop function f1;
drop table t1,t2;


create table t1 (a int);
delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_sp_effects.test:165
create procedure p1()
begin
  insert into t1 values(@x);
  set @x=@x+1;
  insert into t1 values(@x);
  if (f2()) then
    insert into t1 values(1243);
  end if;
end//

create function f2() returns int
begin
  insert into t1 values(@z);
  set @z=@z+1;
  insert into t1 values(@z);
  return 0;
end//

create function f1() returns int
begin
  insert into t1 values(@y);
  call p1();
  return 0;
end//

delimiter ;//

set @x=10;
set @y=20;
set @z=100;
select f1();

set @x=30;
call p1();

SELECT 'master', a FROM t1 ORDER BY a;
--source include/rpl/sync_to_replica.inc
connection slave;
SELECT 'slave', a FROM t1 ORDER BY a;





connection master;
drop table t1;
drop function f1;
drop function f2;
drop procedure p1;
--source include/rpl/sync_to_replica.inc





connection master;

create table t2 (b BIT(7));
delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_sp_effects.test:224
create procedure sp_bug26199(bitvalue BIT(7))
begin
  insert into t2 set b = bitvalue;
end //

create function sf_bug26199(b BIT(7)) returns int
begin
  insert ignore into t2 values(b);
  return 0;
end//

DELIMITER ;//



call   sp_bug26199(b'1110');
call   sp_bug26199('\0');
select sf_bug26199(b'1111111');
select sf_bug26199(b'101111111');
select sf_bug26199('\'');
select hex(b) from t2;

--source include/rpl/sync_to_replica.inc

select hex(b) from t2;




connection master;
drop table t2;
drop procedure sp_bug26199;
drop function sf_bug26199;

SET @@global.log_bin_trust_function_creators= @old_log_bin_trust_function_creators;
SET sql_mode = default;

--source include/rpl/sync_to_replica.inc

--echo end of the tests
--source include/rpl/deinit.inc
--#
-- source: suite/rpl_nogtid/t/rpl_sporadic_master.test:11
insert into t1 values (4),(NULL);
--#
-- source: suite/rpl_nogtid/t/rpl_sporadic_master.test:19
insert into t1 values (10),(NULL),(NULL),(NULL),(NULL),(NULL);
--#
-- source: suite/rpl_nogtid/t/rpl_sql_thread_killed_waiting_commit_lock.test:42
call mtr.add_suppression("Query execution was interrupted.");
--#
-- source: suite/rpl_nogtid/t/rpl_ssl_semisync.test:11
call mtr.add_suppression(".*Semi-sync source failed on net_flush.*before waiting for replica reply.*");
--#
-- source: suite/rpl_nogtid/t/rpl_ssl_semisync.test:12
call mtr.add_suppression(".*Timeout waiting for reply of binlog .* semi-sync up to file .*");
--#
-- source: suite/rpl_nogtid/t/rpl_ssl_semisync.test:26
CREATE TABLE table1 (a INT);
--#
-- source: suite/rpl_nogtid/t/rpl_ssl_semisync.test:35
INSERT INTO table1 VALUES(1);
--#
-- source: suite/rpl_nogtid/t/rpl_ssl_semisync.test:45
INSERT INTO table1 VALUES(2);
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:20
create table t1 (word char(20) not null);
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:24
select * from t1 limit 10;
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:44
create table t3(n int);
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:45
insert into t3 values(1),(2);
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:48
select sum(length(word)) from t1;
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:94
insert into t2 values(connection_id());
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:98
create temporary table t3(n int);
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:107
select count(*) > 0 from information_schema.processlist
  where state = "User lock" and info like "update t1%";
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:110
select (@id := id) - id from t2;
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:135
insert into t1 values(3456);
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:136
create user 'blafasel2'@'10.10.10.%' identified by 'blafasel2';
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:137
select select_priv,user from mysql.user where user = _binary'blafasel2';
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:138
update mysql.user set Select_priv = "Y" where User= _binary"blafasel2";
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:145
delete from mysql.user where user="blafasel2";
--#
-- source: suite/rpl_nogtid/t/rpl_stm_loaddata_concurrent.test:9
CREATE TABLE t1 (c1 char(50)) ENGINE=MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_stm_mixing_engines.test:22
CREATE TABLE `t1` ( 
  `c1` int(10) unsigned NOT NULL AUTO_INCREMENT, 
  `c2` tinyint(1) unsigned DEFAULT NULL, 
  `c3` varchar(300) DEFAULT NULL, 
  `c4` int(10) unsigned NOT NULL, 
  `c5` int(10) unsigned DEFAULT NULL, 
  PRIMARY KEY (`c1`)) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: suite/rpl_nogtid/t/rpl_stm_mixing_engines.test:31
ALTER TABLE `t1` Engine=InnoDB;
--#
-- source: suite/rpl_nogtid/t/rpl_stm_mixing_engines.test:36
INSERT INTO t1 (c1,c2,c3,c4,c5) VALUES (1, 1, 'X', 1, NULL);
--#
-- source: suite/rpl_nogtid/t/rpl_stm_non_trans_mix_engine_warning.test:36
CREATE TABLE t5 (c1 INT) ENGINE=MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_stm_non_trans_mix_engine_warning.test:48
UPDATE t1,t2 SET t1.c1=2, t2.c1=2;
--#
-- source: suite/rpl_nogtid/t/rpl_stm_non_trans_mix_engine_warning.test:75
CREATE TRIGGER before_trigger BEFORE UPDATE ON t1 FOR EACH ROW
    BEGIN
        UPDATE t2 SET t2.c1 = 3;
    END|

CREATE TRIGGER after_trigger AFTER UPDATE ON t4 FOR EACH ROW
    BEGIN
        UPDATE t5 SET t5.c1 = 3;
    END|

DELIMITER ;|

UPDATE t1 SET t1.c1 = 3;
UPDATE t4 SET t4.c1 = 3;

--echo 
--echo 
--echo 

DELIMITER;
--#
-- source: suite/rpl_nogtid/t/rpl_stm_non_trans_mix_engine_warning.test:96
CREATE PROCEDURE proc()
BEGIN
   UPDATE t1,t3 SET t1.c1 = 4, t3.c1 = 4;
END|

DELIMITER ;|

CALL proc();

--echo 
--echo 
--echo 

DROP TRIGGER IF EXISTS before_trigger;
DROP TRIGGER IF EXISTS after_trigger;
DROP PROCEDURE IF EXISTS proc;
DROP TABLE t1,t2,t3,t4,t5;
--source include/rpl/deinit.inc
--#
-- source: suite/rpl_nogtid/t/rpl_stm_start_stop_slave.test:10
CALL mtr.add_suppression("Client requested source to start replication from position");
--#
-- source: suite/rpl_nogtid/t/rpl_stm_start_stop_slave.test:14
SET @old_innodb_flush_log_at_trx_commit= @@global.innodb_flush_log_at_trx_commit;
--#
-- source: suite/rpl_nogtid/t/rpl_stm_start_stop_slave.test:28
call mtr.add_suppression("Unsafe statement.*. Statement is unsafe because it accesses a non-transactional table after accessing a transactional table within the same transaction.*");
--#
-- source: suite/rpl_nogtid/t/rpl_stm_start_stop_slave.test:29
call mtr.add_suppression("Unsafe statement.*. Statement is unsafe because it uses a system function that may return a different value on the replica.*");
--#
-- source: suite/rpl_nogtid/t/rpl_stop_slave.test:20
CREATE TABLE t2(c1 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_nogtid/t/rpl_stop_slave.test:43
SELECT c1 FROM t2;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:34
set @my_binlog_format= @@global.binlog_format;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:37
set session binlog_format='mixed';
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:38
show session variables like "binlog_format%";
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:39
set session binlog_format='statement';
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:41
set session binlog_format='row';
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:45
show global variables like "binlog_format%";
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:55
CREATE TABLE t1 (a varchar(100));
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:57
prepare stmt1 from 'insert into t1 select concat(UUID(),?)';
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:58
set @string="emergency_1_";
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:59
insert into t1 values("work_2_");
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:60
execute stmt1 using @string;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:63
prepare stmt1 from 'insert into t1 select ?';
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:64
insert into t1 values(concat(UUID(),"work_3_"));
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:68
insert into t1 values(concat("for_4_",UUID()));
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:69
insert into t1 select "yesterday_5_";
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:72
create temporary table tmp(a char(100));
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:73
insert into tmp values("see_6_");
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:76
insert into t1 select * from tmp;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:90
set @string="emergency_7_";
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:91
insert into t1 values("work_8_");
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:96
insert into t1 values("work_9_");
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:100
insert into t1 values("for_10_");
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:101
insert into t1 select "yesterday_11_";
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:110
set @string="emergency_12_";
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:111
insert into t1 values("work_13_");
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:116
insert into t1 values("work_14_");
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:120
insert into t1 values("for_15_");
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:121
insert into t1 select "yesterday_16_";
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:127
set binlog_format=default;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:131
set @string="emergency_17_";
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:132
insert into t1 values("work_18_");
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:137
insert into t1 values(concat(UUID(),"work_19_"));
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:141
insert into t1 values(concat("for_20_",UUID()));
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:142
insert into t1 select "yesterday_21_";
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:145
insert into t1 values(concat(UUID(),"work_22_"));
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:149
insert into t1 values(concat("for_23_",UUID()));
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:150
insert into t1 select "yesterday_24_";
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:154
create table t2 select rpad(UUID(),100,' ');
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:155
create table t3 select 1 union select UUID();
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:158
create table t5 select * from t1 where 3 in (select 1 union select 2 union select curdate() union select 3);
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:161
insert ignore into t5 select UUID() from t1 where 3 in (select 1 union select 2 union select 3);
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:167
create procedure foo()
begin
insert into t1 values("work_25_");
insert into t1 values(concat("for_26_",UUID()));
insert into t1 select "yesterday_27_";
end|
create procedure foo2()
begin
insert into t1 values(concat("emergency_28_",UUID()));
insert into t1 values("work_29_");
insert into t1 values(concat("for_30_",UUID()));
set session binlog_format='row'; 
insert into t1 values("more work_31_");
set session binlog_format=mixed;
end|
create function foo3() returns bigint unsigned
begin
  set session binlog_format='row'; 
  insert into t1 values("alarm");
  return 100;
end|
create procedure foo4(x varchar(100))
begin
insert into t1 values(concat("work_250_",x));
insert into t1 select "yesterday_270_";
end|
delimiter ;|
call foo();
call foo2();
call foo4("hello");
call foo4(UUID());
call foo4("world");


--error ER_STORED_FUNCTION_PREVENTS_SWITCH_BINLOG_FORMAT
select foo3();
select * from t1 where a="alarm";






drop function foo3;
delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:212
create function foo3() returns bigint unsigned
begin
  insert into t1 values("foo3_32_");
  call foo();
  return 100;
end|
delimiter ;|
insert into t2 select foo3();

prepare stmt1 from 'insert into t2 select foo3()';
execute stmt1;
execute stmt1;
deallocate prepare stmt1;




delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:230
create function foo4() returns bigint unsigned
begin
  insert into t2 select foo3();
  return 100;
end|
delimiter ;|
select foo4();

prepare stmt1 from 'select foo4()';
execute stmt1;
execute stmt1;
deallocate prepare stmt1;


delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:245
create function foo5() returns bigint unsigned
begin
  insert into t2 select UUID();
  return 100;
end|
delimiter ;|
select foo5();

prepare stmt1 from 'select foo5()';
execute stmt1;
execute stmt1;
deallocate prepare stmt1;


delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:260
create function foo6(x varchar(100)) returns bigint unsigned
begin
  insert into t2 select x;
  return 100;
end|
delimiter ;|
select foo6("foo6_1_");
select foo6(concat("foo6_2_",UUID()));

prepare stmt1 from 'select foo6(concat("foo6_3_",UUID()))';
execute stmt1;
execute stmt1;
deallocate prepare stmt1;




create view v1 as select uuid();
create table t11 (data varchar(255));
insert into t11 select * from v1;



insert into t11 select TABLE_NAME from INFORMATION_SCHEMA.TABLES where TABLE_SCHEMA='mysqltest1' and TABLE_NAME IN ('v1','t11');
prepare stmt1 from "insert into t11 select TABLE_NAME from INFORMATION_SCHEMA.TABLES where TABLE_SCHEMA='mysqltest1' and TABLE_NAME IN ('v1','t11')";
execute stmt1;
execute stmt1;
deallocate prepare stmt1;


delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:367
create function f (x varchar(100)) returns int deterministic
begin
 insert into t1 values(null,x);
 insert into t2 values(null,x);
 return 1;
end|
delimiter ;|
select f("try_41_");


--source include/rpl/sync_to_replica.inc
use mysqltest1;
insert into t2 values(2,null),(3,null),(4,null);
delete from t2 where a>=2;

connection master;

select f("try_42_");
--source include/rpl/sync_to_replica.inc




insert into t2 values(3,null),(4,null);
delete from t2 where a>=3;

connection master;
prepare stmt1 from 'select f(?)';
set @string="try_43_";
insert into t1 values(null,"try_44_"); 
execute stmt1 using @string; 
deallocate prepare stmt1;
--source include/rpl/sync_to_replica.inc




connection master;
create table t12 select * from t1; 
drop table t1;
create table t1 (a int, b varchar(100), key(a));
select f("try_45_");


create table t13 select * from t1;
drop table t1;
create table t1 (a int primary key auto_increment, b varchar(100));



drop function f;

create table t14 (unique (a)) select * from t2;
truncate table t2;
delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:422
create function f1 (x varchar(100)) returns int deterministic
begin
 insert into t1 values(null,x);
 return 1;
end|
create function f2 (x varchar(100)) returns int deterministic
begin
 insert into t2 values(null,x);
 return 1;
end|
delimiter ;|
select f1("try_46_"),f2("try_47_");

--source include/rpl/sync_to_replica.inc
insert into t2 values(2,null),(3,null),(4,null);
delete from t2 where a>=2;

connection master;

select f1("try_48_"),f2("try_49_");
insert into t3 values(concat("try_50_",f1("try_51_"),f2("try_52_")));
--source include/rpl/sync_to_replica.inc



connection master;
drop function f2;
delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:450
create function f2 (x varchar(100)) returns int deterministic
begin
 declare y int;
 insert into t1 values(null,x);
 set y = (select count(*) from t2);
 return y;
end|
delimiter ;|
select f1("try_53_"),f2("try_54_");
--source include/rpl/sync_to_replica.inc



connection master;
drop function f2;
delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:39
CREATE TABLE t2 ( i1 INT NOT NULL AUTO_INCREMENT, PRIMARY KEY (i1) );
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:40
CREATE TABLE t3 ( i1 INT NOT NULL AUTO_INCREMENT, PRIMARY KEY (i1) );
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:44
CREATE TEMPORARY TABLE t1_tmp (i1 int);
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:47
ALTER TABLE t1_tmp ADD COLUMN b INT;
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:53
CREATE TEMPORARY TABLE t2_tmp (a int);
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:56
ALTER TABLE t1_tmp ADD COLUMN c INT;
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:65
DROP TABLE t1_tmp, t2;
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:100
CREATE TEMPORARY TABLE t1(c1 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:111
CREATE TABLE t1 ENGINE=MyISAM SELECT rand();
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:133
INSERT INTO t1 VALUES(Rand());
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:22
call mtr.add_suppression("Replica: Can\'t find record in \'user\' Error_code: 1032");
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:52
CREATE TEMPORARY TABLE t1 (a char(1));
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:88
SET @save_select_limit=@@session.sql_select_limit;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:90
SET @@session.sql_select_limit=10, @@session.pseudo_thread_id=100;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:91
SELECT @@session.sql_select_limit = @save_select_limit;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:94
SET @@session.sql_select_limit=10, @@session.sql_log_bin=0;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:98
SET @save_conn_id= connection_id();
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:99
SET @@session.pseudo_thread_id=100;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:100
SET @@session.pseudo_thread_id=connection_id();
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:101
SET @@session.pseudo_thread_id=@save_conn_id;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:102
SET @@session.sql_log_bin=0;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:103
SET @@session.sql_log_bin=1;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:108
create table t1(f int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:109
create table t2(f int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:115
create temporary table t3(f int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:116
insert into t3 select * from t1 where f<6;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:124
insert into t2 select count(*) from t3;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:129
insert into t3 select * from t1 where f>=4;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:140
select * from t2 ORDER BY f;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:150
SET TIMESTAMP=1040323920;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:152
SET TIMESTAMP=1040323931;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:154
SET TIMESTAMP=1040323938;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:157
SET TIMESTAMP=1040323945;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:158
SET @@session.pseudo_thread_id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:160
SET TIMESTAMP=1040323952;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:163
SET TIMESTAMP=1040324145;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:164
SET @@session.pseudo_thread_id=2;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:166
SET TIMESTAMP=1040324186;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:169
SET TIMESTAMP=1040324200;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:172
SET TIMESTAMP=1040324211;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:175
SET TIMESTAMP=1040324219;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:178
SET TIMESTAMP=1040324224;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:188
create temporary table t3 (f int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:199
create temporary table t4 (f int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:200
create table t5 (f int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:231
set @@session.pseudo_thread_id=100;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:232
create temporary table t101 (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:233
create temporary table t102 (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:234
set @@session.pseudo_thread_id=200;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:235
create temporary table t201 (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:236
create temporary table `t``201` (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:238
create temporary table `#sql_not_user_table202` (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:239
set @@session.pseudo_thread_id=300;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:240
create temporary table t301 (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:241
create temporary table t302 (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:242
create temporary table `#sql_not_user_table303` (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:311
SELECT id INTO @id FROM information_schema.processlist WHERE user='system user' LIMIT 1;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary_myisam.test:52
CREATE TEMPORARY TABLE `t1`(`a` tinyint,`b` char(1))engine=myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary_myisam.test:53
INSERT IGNORE INTO `t1` set `a`=128,`b`='128';
--#
-- source: suite/rpl_nogtid/t/rpl_trigger.test:14
call mtr.add_suppression("No definer attribute for trigger*");
--#
-- source: suite/rpl_nogtid/t/rpl_trigger.test:38
create table t1 (a int auto_increment, primary key (a), b int, rand_value double not null);
--#
-- source: suite/rpl_nogtid/t/rpl_trigger.test:39
create table t2 (a int auto_increment, primary key (a), b int);
--#
-- source: suite/rpl_nogtid/t/rpl_trigger.test:40
create table t3 (a int auto_increment, primary key (a), name varchar(64) not null, old_a int, old_b int, rand_value double not null);
--#
-- source: suite/rpl_nogtid/t/rpl_trigger_myisam.test:43
create table t1 ( f int ) engine = innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_trigger_myisam.test:44
create table log ( r int ) engine = myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_trigger_myisam.test:45
create trigger tr
  after insert on t1
  for each row insert into log values ( new.f );
--#
-- source: suite/rpl_nogtid/t/rpl_trigger_myisam.test:51
insert into t1 values ( 1 );
--#
-- source: suite/rpl_nogtid/t/rpl_trigger_myisam.test:63
drop table t1, log;
--#
-- source: suite/rpl_nogtid/t/rpl_typeconv.test:75
SELECT RPAD(Source, 15, ' ') AS Source_Type,
       RPAD(Target, 15, ' ') AS Target_Type,
       RPAD(Flags, 25, ' ') AS All_Type_Conversion_Flags,
       IF(Compare IS NULL AND Error IS NOT NULL, '<Correct error>',
          IF(Compare, '<Correct value>',
             CONCAT("'", On_Slave, "' != '", Expected, "'")))
         AS Value_On_Slave
  FROM type_conversions;
--#
-- source: suite/rpl_nogtid/t/rpl_upgrade_slave_master_info.test:69
DROP TABLE `slave_master_info`;
--#
-- source: suite/rpl_nogtid/t/rpl_upgrade_slave_master_info.test:70
CREATE TABLE `slave_master_info` (
  `Number_of_lines` INT(10) UNSIGNED NOT NULL COMMENT 'Number of lines in the file.',
  `Master_log_name` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT 'The name of the master binary log currently being read from the master.',
  `Master_log_pos` bigint(20) UNSIGNED NOT NULL COMMENT 'The master log position of the last read event.',
  `Host` CHAR(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT 'The host name of the master.',
  `User_name` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The user name used to connect to the master.',
  `User_password` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The password used to connect to the master.',
  `Port` INT(10) UNSIGNED NOT NULL COMMENT 'The network port used to connect to the master.',
  `Connect_retry` INT(10) UNSIGNED NOT NULL COMMENT 'The period (in seconds) that the slave will wait before trying to reconnect to the master.',
  `Enabled_ssl` TINYINT(1) NOT NULL COMMENT 'Indicates whether the server supports SSL connections.',
  `Ssl_ca` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The file used for the Certificate Authority (CA) certificate.',
  `Ssl_capath` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The path to the Certificate Authority (CA) certificates.',
  `Ssl_cert` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The name of the SSL certificate file.',
  `Ssl_cipher` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The name of the cipher in use for the SSL connection.',
  `Ssl_key` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The name of the SSL key file.',
  `Ssl_verify_server_cert` TINYINT(1) NOT NULL COMMENT 'Whether to verify the server certificate.',
  `Heartbeat` FLOAT NOT NULL,
  `Bind` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'Displays which interface is employed when connecting to the MySQL server',
  `Ignored_server_ids` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The number of server IDs to be ignored, followed by the actual server IDs',
  `Uuid` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The master server uuid.',
  `Retry_count` BIGINT(20) UNSIGNED NOT NULL COMMENT 'Number of reconnect attempts, to the master, before giving up.',
  `Ssl_crl` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The file used for the Certificate Revocation List (CRL)',
  `Ssl_crlpath` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The path used for Certificate Revocation List (CRL) files',
  `Enabled_auto_position` TINYINT(1) NOT NULL COMMENT 'Indicates whether GTIDs will be used to retrieve events from the master.',
  PRIMARY KEY (`Host`,`Port`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 STATS_PERSISTENT=0 COMMENT='Master Information' TABLESPACE=mysql;
--#
-- source: suite/rpl_nogtid/t/rpl_upgrade_slave_master_info.test:153
ALTER TABLE slave_master_info
  MODIFY Host CHAR(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL COMMENT 'The host name of the master.',
  ALTER COLUMN Channel_name DROP DEFAULT;
--#
-- source: suite/rpl_nogtid/t/rpl_upgrade_slave_master_info.test:162
CALL mtr.add_suppression('Info table has a problem with its key field.*slave_master_info');
--#
-- source: suite/rpl_nogtid/t/rpl_upgrade_slave_master_info.test:163
CALL mtr.add_suppression('Error creating connection metadata');
--#
-- source: suite/rpl_nogtid/t/rpl_upgrade_slave_master_info.test:166
ALTER TABLE slave_master_info
  MODIFY Channel_name CHAR(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL
  COMMENT 'The channel on which the slave is connected to a source. Used in Multisource Replication'
  AFTER Tls_version;
--#
-- source: suite/rpl_nogtid/t/rpl_upgrade_slave_master_info.test:195
ALTER TABLE slave_master_info
  MODIFY Channel_name CHAR(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL
  COMMENT 'The channel on which the slave is connected to a source. Used in Multisource Replication'
  AFTER Enabled_auto_position;
--#
-- source: suite/rpl_nogtid/t/rpl_upgrade_slave_master_info.test:217
CALL mtr.add_suppression('Failed to create a channel from connection metadata repository');
--#
-- source: suite/rpl_nogtid/t/rpl_upgrade_slave_master_info.test:218
CALL mtr.add_suppression('Could not create channel list');
--#
-- source: suite/rpl_nogtid/t/rpl_upgrade_slave_master_info.test:219
CALL mtr.add_suppression('Failed to create or recover replication info repositories');
--#
-- source: suite/rpl_nogtid/t/rpl_upgrade_slave_master_info.test:281
UPDATE slave_master_info SET Tls_version="" WHERE Channel_name="";
--#
-- source: suite/rpl_nogtid/t/rpl_write_ignored_events_fail_writing_rotate.test:28
CALL mtr.add_suppression('Failed to create Rotate_event .out of memory');
--#
-- source: suite/rpl_nogtid/t/rpl_write_ignored_events_fail_writing_rotate.test:64
CALL mtr.add_suppression('failed to write a Rotate event to the relay log');
--#
-- source: suite/rpl_nogtid/t/rpl_write_ignored_events_fail_writing_rotate.test:99
CALL mtr.add_suppression('Failed to flush connection metadata repository');
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:28
CREATE TABLE t1 (a INT) ;
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:32
CREATE TABLE t1part (id INT, year_col INT);
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:38
CREATE TABLE t3part (id INT, year_col INT)
PARTITION BY HASH(year_col)
PARTITIONS 4;
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:46
CREATE TABLE t1prim (a INT, b INT PRIMARY KEY);
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:47
CREATE TABLE t1opt (id INT , content TEXT, author_id INT,
                    article_title VARCHAR(120), article_hash INT);
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:49
CREATE TABLE t1bin (c INT);
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:50
CREATE TABLE t2bin SELECT * FROM t1bin;
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:51
CREATE TABLE t1myisam (c INT) ENGINE = MYISAM;
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:52
CREATE TABLE t1innodb (c INT) ENGINE = INNODB;
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:53
CREATE TABLE t3967_1 (id INT(11) NOT NULL AUTO_INCREMENT,
                      b INT(11) DEFAULT NULL, PRIMARY KEY (id))
                      ENGINE = INNODB;
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:56
CREATE TABLE t3967_2 (id INT(11) NOT NULL AUTO_INCREMENT,
                      b INT(11) DEFAULT NULL, PRIMARY KEY (id))
                      ENGINE = INNODB;
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:59
CREATE TABLE `t1_30138` (id INT) ENGINE = INNODB;
--#
-- source: suite/secondary_engine/t/cost_threshold.test:10
SELECT @@secondary_engine_cost_threshold,
       @@global.secondary_engine_cost_threshold;
--#
-- source: suite/secondary_engine/t/cost_threshold.test:12
SET @saved_threshold = @@secondary_engine_cost_threshold;
--#
-- source: suite/secondary_engine/t/cost_threshold.test:15
SET @@secondary_engine_cost_threshold = -100;
--#
-- source: suite/secondary_engine/t/cost_threshold.test:16
SELECT @@secondary_engine_cost_threshold;
--#
-- source: suite/secondary_engine/t/cost_threshold.test:22
CREATE VIEW v1 AS
SELECT t1.x x1, t2.x x2, t3.x x3, t4.x x4, t5.x x5, t6.x x6, t7.x x7,
       t8.x x8, t9.x x9, t10.x x10, t11.x x11, t12.x x12, t13.x x13
FROM t1, t1 t2, t1 t3, t1 t4, t1 t5, t1 t6, t1 t7, t1 t8, t1 t9,
     t1 t10, t1 t11, t1 t12, t1 t13;
--#
-- source: suite/secondary_engine/t/cost_threshold.test:64
SET @@secondary_engine_cost_threshold = 0;
--#
-- source: suite/secondary_engine/t/cost_threshold.test:75
SHOW STATUS LIKE 'Secondary_engine_execution_count';
--#
-- source: suite/secondary_engine/t/cost_threshold.test:78
SET @@secondary_engine_cost_threshold = 10000;
--#
-- source: suite/secondary_engine/t/cost_threshold.test:95
SET @@secondary_engine_cost_threshold = 10000000;
--#
-- source: suite/secondary_engine/t/cost_threshold.test:156
SET @@secondary_engine_cost_threshold = @saved_threshold;
--#
-- source: suite/secondary_engine/t/define.test:75
ALTER TABLE t1 ENGINE MYISAM;
--#
-- source: suite/secondary_engine/t/define.test:83
CREATE TABLE t1 (a INT) SECONDARY_LOAD;
--#
-- source: suite/secondary_engine/t/define.test:85
CREATE TABLE t1 (a INT) SECONDARY_ENGINE NONEXISTENT, SECONDARY_LOAD;
--#
-- source: suite/secondary_engine/t/define.test:91
ALTER TABLE t1 COMMENT="Test1";
--#
-- source: suite/secondary_engine/t/define.test:92
ALTER TABLE t1 COMMENT="Test2", ALGORITHM=INPLACE;
--#
-- source: suite/secondary_engine/t/define.test:93
ALTER TABLE t1 COMMENT="Test3", ALGORITHM=COPY;
--#
-- source: suite/secondary_engine/t/define.test:114
ALTER TABLE t1 COMMENT="Test";
--#
-- source: suite/secondary_engine/t/define.test:154
ALTER TABLE t1 MODIFY a INT;
--#
-- source: suite/secondary_engine/t/define.test:175
ALTER TABLE t1 MODIFY b INT;
--#
-- source: suite/secondary_engine/t/histogram_deadlock.test:16
SET DEBUG_SYNC="histogram_update_mdl_acquired SIGNAL histogram_update_ongoing WAIT_FOR secondary_engine_share_open_in_progress";
--#
-- source: suite/secondary_engine/t/histogram_deadlock.test:20
SET DEBUG_SYNC="now WAIT_FOR histogram_update_ongoing";
--#
-- source: suite/secondary_engine/t/histogram_deadlock.test:21
SET DEBUG_SYNC="table_share_open_in_progress SIGNAL secondary_engine_share_open_in_progress";
--#
-- source: suite/secondary_engine/t/index_statistics.test:11
INSERT INTO t1 VALUES
       (1, 1, 1),
       (2, 1, 1),
       (3, 1, 1),
       (4, 1, 1),
       (5, 1, 1),
       (6, 1, 1),
       (7, 1, 1),
       (8, 2, 2),
       (9, 2, 2),
       (10, 3, 3);
--#
-- source: suite/secondary_engine/t/index_statistics.test:27
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE id = 1;
--#
-- source: suite/secondary_engine/t/index_statistics.test:31
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE x = 1;
--#
-- source: suite/secondary_engine/t/index_statistics.test:35
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE x = 2;
--#
-- source: suite/secondary_engine/t/index_statistics.test:39
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE x = 3;
--#
-- source: suite/secondary_engine/t/index_statistics.test:42
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE y = 1;
--#
-- source: suite/secondary_engine/t/index_statistics.test:46
EXPLAIN FORMAT=TREE SELECT * FROM t1 USE INDEX () WHERE id = 1;
--#
-- source: suite/secondary_engine/t/index_statistics.test:48
EXPLAIN FORMAT=TREE SELECT * FROM t1 USE INDEX () WHERE x = 1;
--#
-- source: suite/secondary_engine/t/index_statistics.test:50
EXPLAIN FORMAT=TREE SELECT * FROM t1 IGNORE INDEX (PRIMARY) WHERE id = 1;
--#
-- source: suite/secondary_engine/t/index_statistics.test:52
EXPLAIN FORMAT=TREE SELECT * FROM t1 IGNORE INDEX (x) WHERE x = 1;
--#
-- source: suite/secondary_engine/t/index_statistics.test:56
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE id = 100;
--#
-- source: suite/secondary_engine/t/index_statistics.test:58
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE x = 100;
--#
-- source: suite/secondary_engine/t/index_statistics.test:62
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE id = 3 OR id = 7;
--#
-- source: suite/secondary_engine/t/index_statistics.test:66
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE x = 2 OR x = 3;
--#
-- source: suite/secondary_engine/t/index_statistics.test:70
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE x = 1 OR x = 2 OR x = 3;
--#
-- source: suite/secondary_engine/t/index_statistics.test:74
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE id > 0;
--#
-- source: suite/secondary_engine/t/index_statistics.test:76
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE id > 1;
--#
-- source: suite/secondary_engine/t/index_statistics.test:78
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE id > 3;
--#
-- source: suite/secondary_engine/t/index_statistics.test:80
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE id > 9;
--#
-- source: suite/secondary_engine/t/index_statistics.test:82
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE id > 10;
--#
-- source: suite/secondary_engine/t/index_statistics.test:84
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE id < 1;
--#
-- source: suite/secondary_engine/t/index_statistics.test:86
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE id < 3;
--#
-- source: suite/secondary_engine/t/index_statistics.test:88
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE id < 10;
--#
-- source: suite/secondary_engine/t/index_statistics.test:90
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE id BETWEEN 3 AND 7;
--#
-- source: suite/secondary_engine/t/index_statistics.test:94
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE x < 1;
--#
-- source: suite/secondary_engine/t/index_statistics.test:96
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE x < 2;
--#
-- source: suite/secondary_engine/t/index_statistics.test:98
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE x < 3;
--#
-- source: suite/secondary_engine/t/index_statistics.test:100
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE x < 4;
--#
-- source: suite/secondary_engine/t/index_statistics.test:102
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE x BETWEEN 1 AND 2;
--#
-- source: suite/secondary_engine/t/index_statistics.test:109
EXPLAIN FORMAT=TREE SELECT * FROM t1 a, t1 b WHERE a.id < b.id;
--#
-- source: suite/secondary_engine/t/index_statistics.test:117
INSERT INTO geom VALUES (POINT(1, 1)), (POINT(2, 2)), (POINT(3, 3));
--#
-- source: suite/secondary_engine/t/index_statistics.test:118
ALTER TABLE geom SECONDARY_LOAD;
--#
-- source: suite/secondary_engine/t/index_statistics.test:119
ANALYZE TABLE geom;
--#
-- source: suite/secondary_engine/t/index_statistics.test:121
EXPLAIN FORMAT=TREE SELECT ST_AsText(g) FROM geom
  WHERE MBRContains(POLYGON(LINESTRING(POINT(0,0), POINT(3,0),
                                       POINT(3,3), POINT(0,0))),
                    g);
--#
-- source: suite/secondary_engine/t/index_statistics.test:125
DROP TABLE geom;
--#
-- source: suite/secondary_engine/t/install.test:5
SELECT PLUGIN_NAME, PLUGIN_STATUS, PLUGIN_TYPE
FROM INFORMATION_SCHEMA.PLUGINS
WHERE PLUGIN_NAME="MOCK";
--#
-- source: suite/secondary_engine/t/install.test:10
CREATE TABLE t1 (a INT) ENGINE MOCK;
--#
-- source: suite/secondary_engine/t/load.test:11
ALTER TABLE t1 SECONDARY_UNLOAD;
--#
-- source: suite/secondary_engine/t/load.test:124
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
--#
-- source: suite/secondary_engine/t/load.test:147
ALTER TABLE t2 SECONDARY_LOAD;
--#
-- source: suite/secondary_engine/t/load.test:156
SELECT LOCATE('SECONDARY_LOAD="1"', CREATE_OPTIONS) > 0 AS IS_LOADED FROM information_schema.tables WHERE TABLE_SCHEMA = 'test' AND TABLE_NAME = 't2';
--#
-- source: suite/secondary_engine/t/load.test:174
ALTER TABLE t1 SECONDARY_LOAD PARTITION();
--#
-- source: suite/secondary_engine/t/load.test:179
ALTER TABLE t1 SECONDARY_UNLOAD PARTITION();
--#
-- source: suite/secondary_engine/t/load.test:182
ALTER TABLE t1 SECONDARY_LOAD PARTITION(p1), MODIFY B VARCHAR(100) DEFAULT NULL;
--#
-- source: suite/secondary_engine/t/load.test:199
SELECT CREATE_OPTIONS FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'test' AND TABLE_NAME = 't1';
--#
-- source: suite/secondary_engine/t/load.test:200
SELECT PARTITION_NAME, SUBPARTITION_NAME, SECONDARY_LOAD FROM INFORMATION_SCHEMA.PARTITIONS WHERE TABLE_SCHEMA = 'test' AND TABLE_NAME = 't1' ORDER BY PARTITION_NAME, SUBPARTITION_NAME;
--#
-- source: suite/secondary_engine/t/load_debug.test:15
SET DEBUG_SYNC="after_open_table_mdl_shared SIGNAL holding_shared_mdl WAIT_FOR finish_select";
--#
-- source: suite/secondary_engine/t/load_debug.test:20
SET DEBUG_SYNC="now WAIT_FOR holding_shared_mdl";
--#
-- source: suite/secondary_engine/t/load_debug.test:23
SET DEBUG_SYNC="secload_upgrade_mdl_x SIGNAL finish_select";
--#
-- source: suite/secondary_engine/t/load_debug.test:34
SET DEBUG="+d,sim_secunload_fail";
--#
-- source: suite/secondary_engine/t/load_debug.test:37
SET DEBUG="-d,sim_secunload_fail";
--#
-- source: suite/secondary_engine/t/load_debug.test:41
SET DEBUG="+d,sim_secload_fail";
--#
-- source: suite/secondary_engine/t/load_debug.test:44
SET DEBUG="-d,sim_secload_fail";
--#
-- source: suite/secondary_engine/t/optimizer_trace.test:14
ALTER TABLE t SECONDARY_LOAD;
--#
-- source: suite/secondary_engine/t/optimizer_trace.test:16
SET optimizer_trace = 'enabled=on';
--#
-- source: suite/secondary_engine/t/optimizer_trace.test:17
SELECT  
  * FROM t ORDER BY x;
--#
-- source: suite/secondary_engine/t/optimizer_trace.test:19
SET optimizer_trace = 'enabled=off';
--#
-- source: suite/secondary_engine/t/optimizer_trace.test:20
SELECT JSON_PRETTY(JSON_REMOVE(TRACE->'$**.secondary_engine_not_used',
                               '$[0].cost')) AS trace
  FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: suite/secondary_engine/t/optimizer_trace.test:41
EXPLAIN FORMAT=TREE
SELECT   * FROM t
WHERE x = (SELECT SUM(x) FROM t);
--#
-- source: suite/secondary_engine/t/optimizer_trace.test:47
SELECT JSON_PRETTY(
         JSON_REPLACE(
           TRACE->'$**.current_query_cost',
           '$[0].query_cost', 'FILTERED COST',
           '$[0].query_blocks[0].query_block_cost', 'FILTERED COST',
           '$[0].query_blocks[1].query_block_cost', 'FILTERED COST'
         )
       ) AS trace
FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:15
INSERT INTO t1 VALUES (1, 2), (3, 4);
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:18
INSERT INTO t2 VALUES (1, 2), (3, 4);
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:20
INSERT INTO t3 VALUES (1, 2), (3, 4);
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:23
ALTER TABLE t3 SECONDARY_LOAD;
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:25
SET @@optimizer_trace='enabled=on';
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:26
EXPLAIN SELECT * FROM t1 JOIN t2 ON t1.x = t2.y LEFT JOIN t3 ON t2.x = t3.y;
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:27
SELECT TRACE->'$**.secondary_engine_cost' FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:28
SET @@optimizer_trace='enabled=off';
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:31
SET DEBUG = '+d,secondary_engine_mock_change_join_order';
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:35
EXPLAIN SELECT * FROM t1 AS X JOIN t2 ON X.x = t2.y LEFT JOIN t3 ON t2.x = t3.y;
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:36
EXPLAIN SELECT * FROM t1 JOIN t2 AS X ON t1.x = X.y LEFT JOIN t3 ON X.x = t3.y;
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:37
EXPLAIN SELECT * FROM t1 JOIN t2 ON t1.x = t2.y LEFT JOIN t3 AS X ON t2.x = X.y;
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:39
SET DEBUG = '-d,secondary_engine_mock_change_join_order';
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:40
SET DEBUG = '+d,secondary_engine_mock_compare_cost_error';
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:43
SET DEBUG = '-d,secondary_engine_mock_compare_cost_error';
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:46
SELECT * FROM t1 a, t2 b, t1 c, t2 d
    WHERE a.x = b.x AND b.x = c.y AND a.x >= d.y;
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:49
SELECT JSON_LENGTH(
           TRACE->'\$**.considered_execution_plans**.secondary_engine_cost')
    FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:53
SET use_secondary_engine = 'FORCED';
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:58
SET DEBUG = '+d,secondary_engine_mock_choose_first_plan';
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:61
SET DEBUG = '-d,secondary_engine_mock_choose_first_plan';
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:62
SET use_secondary_engine = DEFAULT;
--#
-- source: suite/secondary_engine/t/query_preparation.test:12
INSERT INTO t1 VALUES (1, 2, 3), (4, 5, 6), (7, 8, 9);
--#
-- source: suite/secondary_engine/t/query_preparation.test:13
CREATE INDEX t1_x ON t1(x);
--#
-- source: suite/secondary_engine/t/query_preparation.test:17
CREATE TABLE t2(id INT PRIMARY KEY, z INT);
--#
-- source: suite/secondary_engine/t/query_preparation.test:20
CREATE VIEW v1 AS SELECT t1.id, t1.x, t2.z FROM t1, t2 WHERE t1.id = t2.id;
--#
-- source: suite/secondary_engine/t/query_preparation.test:23
CREATE TABLE t_primary_only(id INT PRIMARY KEY, x INT);
--#
-- source: suite/secondary_engine/t/query_preparation.test:24
INSERT INTO t_primary_only VALUES (1, 1), (2, 2);
--#
-- source: suite/secondary_engine/t/query_preparation.test:32
PREPARE ps FROM 'SELECT * FROM t1';
--#
-- source: suite/secondary_engine/t/query_preparation.test:74
SELECT * FROM t1 JOIN t2 USING (id);
--#
-- source: suite/secondary_engine/t/query_preparation.test:75
SELECT * FROM t1 WHERE t1.x IN (SELECT t2.z FROM t2);
--#
-- source: suite/secondary_engine/t/query_preparation.test:76
SELECT SUM(x) FROM t1 GROUP BY y;
--#
-- source: suite/secondary_engine/t/query_preparation.test:77
SELECT (SELECT MAX(x) FROM t1), (SELECT MIN(z) FROM t2), s FROM
(SELECT SUM(z) AS s FROM t2) AS dt;
--#
-- source: suite/secondary_engine/t/query_preparation.test:80
SELECT * FROM v1, t2 WHERE v1.id = t2.id;
--#
-- source: suite/secondary_engine/t/query_preparation.test:81
SELECT SUM(x) FROM v1;
--#
-- source: suite/secondary_engine/t/query_preparation.test:86
SELECT x FROM t1 FORCE INDEX (t1_x);
--#
-- source: suite/secondary_engine/t/query_preparation.test:87
PREPARE ps FROM 'SELECT x FROM t1 FORCE INDEX (t1_x)';
--#
-- source: suite/secondary_engine/t/query_preparation.test:90
SET @my_use_secondary_engine = @@use_secondary_engine;
--#
-- source: suite/secondary_engine/t/query_preparation.test:91
SET @@use_secondary_engine = FORCED;
--#
-- source: suite/secondary_engine/t/query_preparation.test:94
SET @@use_secondary_engine = @my_use_secondary_engine;
--#
-- source: suite/secondary_engine/t/query_preparation.test:132
SET @@autocommit = 0;
--#
-- source: suite/secondary_engine/t/query_preparation.test:135
SET @@autocommit = 1;
--#
-- source: suite/secondary_engine/t/query_preparation.test:154
SELECT * FROM t1, t_primary_only tp WHERE t1.id = tp.id;
--#
-- source: suite/secondary_engine/t/query_preparation.test:155
PREPARE ps FROM 'SELECT * FROM t1, t_primary_only tp WHERE t1.id = tp.id';
--#
-- source: suite/secondary_engine/t/query_preparation.test:159
SELECT * FROM t1, t2, t_primary_only tp WHERE t1.id = t2.id AND t2.id = tp.id;
--#
-- source: suite/secondary_engine/t/query_preparation.test:164
SELECT * FROM t1, INFORMATION_SCHEMA.COLUMN_PRIVILEGES t2;
--#
-- source: suite/secondary_engine/t/query_preparation.test:172
INSERT INTO t_with_autoinc(x) VALUES (4), (5), (6);
--#
-- source: suite/secondary_engine/t/query_preparation.test:173
ALTER TABLE t_with_autoinc SECONDARY_LOAD;
--#
-- source: suite/secondary_engine/t/query_preparation.test:174
SELECT * FROM t_with_autoinc;
--#
-- source: suite/secondary_engine/t/query_preparation.test:175
DROP TABLE t_with_autoinc;
--#
-- source: suite/secondary_engine/t/query_preparation.test:182
INSERT INTO t_partitioned VALUES (1, 2), (2, 3), (3, 4), (4, 5);
--#
-- source: suite/secondary_engine/t/query_preparation.test:183
ALTER TABLE t_partitioned SECONDARY_LOAD;
--#
-- source: suite/secondary_engine/t/query_preparation.test:184
SELECT * FROM t_partitioned;
--#
-- source: suite/secondary_engine/t/query_preparation.test:185
DROP TABLE t_partitioned;
--#
-- source: suite/secondary_engine/t/query_preparation.test:189
FLUSH STATUS;
SELECT * FROM t1;
PREPARE ps FROM 'SELECT * FROM t1';
EXECUTE ps;
SELECT * FROM t1, t_primary_only tp WHERE t1.id = tp.id;
EXECUTE ps;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
ALTER TABLE t1 SECONDARY_UNLOAD;
SELECT * FROM t1;
EXECUTE ps;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
ALTER TABLE t1 SECONDARY_LOAD;
EXECUTE ps;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
DROP PREPARE ps|
DELIMITER ;|


FLUSH STATUS;
PREPARE ps FROM 'SELECT x FROM t1 WHERE id = ?';
SET @a=1;
EXECUTE ps USING @a;
EXECUTE ps USING @a;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
ALTER TABLE t1 SECONDARY_UNLOAD;
EXECUTE ps USING @a;
EXECUTE ps USING @a;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
ALTER TABLE t1 SECONDARY_LOAD;
EXECUTE ps USING @a;
EXECUTE ps USING @a;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
DROP PREPARE ps;


FLUSH STATUS;
--sorted_result
SELECT JSON_EXTRACT(j, '$') FROM
(SELECT '[]' AS j FROM DUAL UNION ALL SELECT '{}' FROM DUAL) AS dt
LEFT JOIN t1 ON (TRUE);
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';



FLUSH STATUS;
--error ER_INVALID_JSON_TEXT_IN_PARAM
SELECT JSON_EXTRACT(j, '$') FROM
(SELECT '[]' AS j FROM DUAL UNION ALL SELECT 'not-json' FROM DUAL) AS dt
LEFT JOIN t1 ON (TRUE);
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
FLUSH STATUS;
PREPARE ps FROM "SELECT JSON_EXTRACT(j, '$') FROM
(SELECT '[]' AS j FROM DUAL UNION ALL SELECT 'not-json' FROM DUAL) AS dt
LEFT JOIN t1 ON (TRUE)";
--error ER_INVALID_JSON_TEXT_IN_PARAM
EXECUTE ps;
--error ER_INVALID_JSON_TEXT_IN_PARAM
EXECUTE ps;
DROP PREPARE ps;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';

FLUSH STATUS;
CREATE PROCEDURE p1() SELECT COUNT(*) FROM t1;
CALL p1();
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
PREPARE ps1 FROM 'SELECT * FROM t1';
EXECUTE ps1;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
CREATE PROCEDURE p2() EXECUTE ps1;
CREATE PROCEDURE p3() PREPARE ps2 FROM 'SELECT * FROM t1';
FLUSH STATUS;
CALL p2();
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
CALL p3();
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
EXECUTE ps1;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
EXECUTE ps2;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
DROP PREPARE ps1;
DROP PREPARE ps2;
DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP PROCEDURE p3;


FLUSH STATUS;
CREATE TABLE t_with_trigger(x INT);
CREATE TRIGGER tr AFTER INSERT ON t_with_trigger
FOR EACH ROW SELECT COUNT(*) FROM t1 INTO @a;
INSERT INTO t_with_trigger VALUES (1);
SELECT @a;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
DROP TABLE t_with_trigger;


CREATE TABLE t_nonexistent(x INT) SECONDARY_ENGINE NONEXISTENT;
INSERT INTO t_nonexistent VALUES (1);
FLUSH STATUS;
SELECT * FROM t_nonexistent;
SELECT * FROM t1 a, t_nonexistent b WHERE a.id = b.x;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
DROP TABLE t_nonexistent;



CREATE TABLE t_case1(x INT) SECONDARY_ENGINE 'MOCK';
CREATE TABLE t_case2(y INT) SECONDARY_ENGINE 'mock ';
CREATE TABLE t_case3(z INT) SECONDARY_ENGINE 'MoCk  ';
INSERT INTO t_case1 VALUES (1);
INSERT INTO t_case2 VALUES (2);
INSERT INTO t_case3 VALUES (3);
ALTER TABLE t_case1 SECONDARY_LOAD;
ALTER TABLE t_case2 SECONDARY_LOAD;
ALTER TABLE t_case3 SECONDARY_LOAD;
FLUSH STATUS;
SELECT * FROM t_case1, t_case2, t_case3;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
DROP TABLE t_case1, t_case2, t_case3;


CREATE TABLE tf(x INT) SECONDARY_ENGINE MOCK;
INSERT INTO tf VALUES (123);
ALTER TABLE tf SECONDARY_LOAD;
DELIMITER;
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:20
PREPARE ps FROM 'SELECT * FROM t';
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:28
SET DEBUG = '+d,secondary_engine_mock_prepare_error';
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:30
SET DEBUG = '-d,secondary_engine_mock_prepare_error';
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:42
CREATE PROCEDURE p()
  SELECT * FROM t;
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:62
INSERT INTO t2 VALUES (3), (4), (5);
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:70
SET DEBUG = "+d,secondary_engine_mock_optimize_error";
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:77
SELECT (SELECT y FROM t2 WHERE y = 1) FROM t1;
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:79
SELECT * FROM t1 UNION ALL SELECT * FROM t2;
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:81
SELECT * FROM t1 UNION DISTINCT SELECT * FROM t2;
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:82
SET DEBUG = "-d,secondary_engine_mock_optimize_error";
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:100
SET DEBUG_SYNC = 'before_mock_optimize SIGNAL mock WAIT_FOR continue';
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:103
SET DEBUG_SYNC = 'now WAIT_FOR mock';
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:104
SELECT ID FROM INFORMATION_SCHEMA.PROCESSLIST
       WHERE INFO = 'SELECT * FROM t' INTO @thread_id;
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:130
SET DEBUG = '+d,secondary_engine_mock_optimize_error';
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:143
SELECT COUNT(*) FROM mysql.general_log WHERE argument = 'SELECT * FROM t';
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:150
SET DEBUG = '-d,secondary_engine_mock_optimize_error';
--#
-- source: suite/secondary_engine/t/system_variables.test:9
SET @@use_secondary_engine = INVALID;
--#
-- source: suite/secondary_engine/t/system_variables.test:10
SELECT @@use_secondary_engine;
--#
-- source: suite/secondary_engine/t/system_variables.test:12
SET @@use_secondary_engine = 0;
--#
-- source: suite/secondary_engine/t/system_variables.test:14
SET @@use_secondary_engine = 1;
--#
-- source: suite/secondary_engine/t/system_variables.test:16
SET @@use_secondary_engine = 2;
--#
-- source: suite/secondary_engine/t/system_variables.test:19
SET @@use_secondary_engine = 3;
--#
-- source: suite/secondary_engine/t/system_variables.test:21
SET @@use_secondary_engine = "FORCED";
--#
-- source: suite/secondary_engine/t/system_variables.test:25
SET @@use_secondary_engine = "ON";
--#
-- source: suite/secondary_engine/t/system_variables.test:27
SET @@use_secondary_engine = ON;
--#
-- source: suite/secondary_engine/t/system_variables.test:29
SET @@use_secondary_engine = "OFF";
--#
-- source: suite/secondary_engine/t/system_variables.test:31
SET @@use_secondary_engine = OFF;
--#
-- source: suite/secondary_engine/t/uninstall.test:10
SELECT PLUGIN_STATUS FROM INFORMATION_SCHEMA.PLUGINS WHERE PLUGIN_NAME='MOCK';
--#
-- source: suite/service_status_var_registration/t/status_var_service.test:5
call mtr.add_suppression("duplicate variable name");
--#
-- source: suite/service_status_var_registration/t/status_var_service.test:6
call mtr.add_suppression("variable name 'test_component.int_var' not found");
--#
-- source: suite/service_status_var_registration/t/status_var_service.test:11
SHOW SESSION STATUS WHERE VARIABLE_NAME LIKE 'test_component.int_var';
--#
-- source: suite/service_status_var_registration/t/status_var_service.test:12
SHOW SESSION STATUS WHERE VARIABLE_NAME LIKE 'test_component.bool_var';
--#
-- source: suite/service_status_var_registration/t/status_var_service.test:13
SHOW SESSION STATUS WHERE VARIABLE_NAME LIKE 'test_component.long_var';
--#
-- source: suite/service_status_var_registration/t/status_var_service.test:14
SHOW SESSION STATUS WHERE VARIABLE_NAME LIKE 'test_component.longlong_var';
--#
-- source: suite/service_status_var_registration/t/status_var_service.test:15
SHOW SESSION STATUS WHERE VARIABLE_NAME LIKE 'test_component.func_var';
--#
-- source: suite/service_status_var_registration/t/status_var_service.test:16
SHOW SESSION STATUS WHERE VARIABLE_NAME LIKE 'test_component.array';
--#
-- source: suite/service_status_var_registration/t/status_var_service.test:17
SHOW SESSION STATUS WHERE VARIABLE_NAME LIKE 'test_component.char_var';
--#
-- source: suite/service_status_var_registration/t/status_var_service.test:18
SHOW SESSION STATUS WHERE VARIABLE_NAME LIKE 'test_component.char_ptr_var';
--#
-- source: suite/service_status_var_registration/t/status_var_service.test:19
SHOW SESSION STATUS WHERE VARIABLE_NAME LIKE 'test_component.double';
--#
-- source: suite/service_status_var_registration/t/status_var_service.test:21
SELECT * FROM performance_schema.session_status WHERE VARIABLE_NAME LIKE 'test_component%';
--#
-- source: suite/service_status_var_registration/t/status_var_service.test:23
SELECT * FROM performance_schema.global_status WHERE VARIABLE_NAME LIKE 'test_component%';
--#
-- source: suite/service_status_var_registration/t/status_var_service_3_comp.test:8
SHOW STATUS WHERE VARIABLE_NAME LIKE 'int_var%';
--#
-- source: suite/service_status_var_registration/t/status_var_service_3_comp.test:9
SHOW STATUS WHERE VARIABLE_NAME LIKE 'test_int_component.int_variable';
--#
-- source: suite/service_status_var_registration/t/status_var_service_3_comp.test:10
SHOW STATUS WHERE VARIABLE_NAME LIKE 'test_int_component.int_variable_value';
--#
-- source: suite/service_status_var_registration/t/status_var_service_3_comp.test:13
SHOW SESSION STATUS WHERE VARIABLE_NAME LIKE 'test_component.int_variable_value';
--#
-- source: suite/service_status_var_registration/t/status_var_service_3_comp.test:14
SHOW STATUS WHERE VARIABLE_NAME LIKE 'test_str_component.str_variable';
--#
-- source: suite/service_status_var_registration/t/status_var_service_3_comp.test:17
SHOW STATUS WHERE VARIABLE_NAME LIKE 'test_component.int_variable';
--#
-- source: suite/service_status_var_registration/t/status_var_service_3_comp.test:19
SELECT * FROM performance_schema.global_status WHERE VARIABLE_NAME LIKE '%component%';
--#
-- source: suite/service_status_var_registration/t/status_var_service_con.test:8
SET @start_value= @@global.wait_timeout;
--#
-- source: suite/service_status_var_registration/t/status_var_service_con.test:11
CREATE USER 'testuser'@'localhost' IDENTIFIED BY 'pw';
--#
-- source: suite/service_status_var_registration/t/status_var_service_reconnect.test:7
SHOW STATUS WHERE VARIABLE_NAME LIKE '%component%';
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:11
SELECT VARIABLE_NAME, MIN_VALUE, MAX_VALUE FROM performance_schema.variables_info
       WHERE VARIABLE_NAME LIKE '%component%'
       ORDER BY VARIABLE_NAME;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:16
SELECT @@test_component.int_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:17
SELECT @@global.test_component.int_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:18
SELECT @@global.test_component.bool_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:19
SELECT @@test_component.int_sys_var, @@test_component.bool_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:21
SET test_component.bool_sys_var=1;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:38
SET SESSION test_component.int_sys_var=123;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:41
SELECT @@test_component.enum_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:46
SELECT @@test_component.str_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:53
SELECT @@test_component.uint_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:60
SELECT @@test_component.long_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:67
SELECT @@test_component.ulong_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:74
SELECT @@test_component.longlong_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:81
SELECT @@test_component.ulonglong_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg_diff.test:110
SELECT @@test_component_int.int_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg_diff.test:111
SELECT @@test_component_str.str_sys_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:6
call mtr.add_suppression("MY-000080");
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:7
call mtr.add_suppression("MY-000081");
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:13
SELECT @@test_component.int_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:15
SELECT @@global.test_component.int_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:16
SELECT @@global.test_component.bool_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:17
SELECT @@test_component.int_session_var, @@test_component.bool_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:18
SET test_component.bool_session_var=1;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:22
SET SESSION test_component.int_session_var=7;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:28
SET SESSION test_component.int_session_var=1234;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:32
SET SESSION test_component.int_session_var=-1;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:35
SET SESSION test_component.int_session_var=1.25;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:37
SET SESSION test_component.int_session_var="hello";
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:38
SET SESSION test_component.int_session_var=123, test_component.bool_session_var=0;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:40
SET SESSION test_component.int_session_var=123;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:43
SELECT @@test_component.enum_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:44
SET SESSION test_component.enum_session_var="LOW";
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:49
SELECT @@test_component.str_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:50
SET SESSION test_component.str_session_var="dictionary.txt";
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:53
SET SESSION test_component.str_session_var=default;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:64
SELECT @@test_component.uint_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:65
SET SESSION test_component.uint_session_var=12345678;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:68
SET SESSION test_component.uint_session_var=default;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:72
SELECT @@test_component.long_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:73
SET SESSION test_component.long_session_var=1234567890;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:75
SET SESSION test_component.long_session_var=default;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:79
SELECT @@test_component.ulong_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:80
SET SESSION test_component.ulong_session_var=1234567890;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:82
SET SESSION test_component.ulong_session_var=default;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:86
SELECT @@test_component.longlong_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:87
SET SESSION test_component.longlong_session_var=1234567890;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:89
SET SESSION test_component.longlong_session_var=default;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:93
SELECT @@test_component.ulonglong_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:94
SET SESSION test_component.ulonglong_session_var=1234567890;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:96
SET SESSION test_component.ulonglong_session_var=default;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:120
CREATE PROCEDURE p(x VARCHAR(32)) SET @@SESSION.test_component.str_session_var = x;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:123
CREATE PROCEDURE p() SELECT @@test_component.str_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:127
CREATE PROCEDURE p1(x VARCHAR(32)) SET @@SESSION.test_component.str_session_var = x;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:128
CREATE PROCEDURE p2() SELECT @@test_component.str_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:131
CALL p1('test');
--#
-- source: suite/service_sys_var_registration/t/sys_var_service.test:47
SELECT @@test_component.str_sys_var_default;
--#
-- source: suite/service_sys_var_registration/t/sys_var_service.test:109
CREATE PROCEDURE p(x VARCHAR(32)) SET @@GLOBAL.test_component.str_sys_var = x;
--#
-- source: suite/service_sys_var_registration/t/sys_var_service.test:112
CREATE PROCEDURE p() SELECT @@test_component.str_sys_var;
--#
-- source: suite/service_sys_var_registration/t/sys_var_service.test:116
CREATE PROCEDURE p1(x VARCHAR(32)) SET @@GLOBAL.test_component.str_sys_var = x;
--#
-- source: suite/service_sys_var_registration/t/sys_var_service.test:117
CREATE PROCEDURE p2() SELECT @@test_component.str_sys_var;
--#
-- source: suite/service_sys_var_registration/t/sys_var_service_3_comp.test:7
call mtr.add_suppression("variable name.*not found");
--#
-- source: suite/service_sys_var_registration/t/sys_var_service_3_comp.test:60
SELECT @@test_component_int.uint_sys_var;
--#
-- source: suite/service_sys_var_registration/t/sys_var_service_3_comp_trans.test:10
GRANT SELECT ON test.* TO test@localhost;
--#
-- source: suite/service_sys_var_registration/t/sys_var_service_3_comp_trans.test:12
GRANT SELECT ON test.* TO test2@localhost;
--#
-- source: suite/service_sys_var_registration/t/sys_var_service_3_comp_trans.test:25
SET test_component.enum_sys_var="LOW";
--#
-- source: suite/service_sys_var_registration/t/sys_var_service_cl.test:8
call mtr.add_suppression("INNODB:");
--#
-- source: suite/service_sys_var_registration/t/sys_var_service_cl.test:9
call mtr.add_suppression("Failed to set up SSL");
--#
-- source: suite/service_sys_var_registration/t/sys_var_service_hidden_variable.test:3
call mtr.add_suppression("Variable name 'test_component.hidden_int_sys_var' not found");
--#
-- source: suite/service_sys_var_registration/t/sys_var_service_hidden_variable.test:10
SELECT @@test_component.hidden_int_sys_var;
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:21
SELECT myfunc_double();
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:22
SELECT myfunc_double(1);
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:23
SELECT myfunc_double(78654);
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:24
SELECT myfunc_int();
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:25
SELECT myfunc_int(5);
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:26
SELECT myfunc_int('MySQL V8.0');
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:29
INSERT INTO t1 values (1,1),(2,2);
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:33
CREATE TABLE t1(sum int, price float(24));
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:34
INSERT INTO t1 VALUES(100, 50.00), (100, 100.00);
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:35
SELECT avgcost(sum, price) from t1;
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:37
INSERT INTO t1 VALUES(100, 54.33), (200, 199.99);
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:78
select command_type,argument from mysql.general_log WHERE argument LIKE '%myfunc%';
--#
-- source: suite/service_udf_registration/t/udf_mix_old_new.test:13
DROP FUNCTION myfunc_double;
--#
-- source: suite/service_udf_registration/t/udf_mix_old_new.test:21
select myfunc_int(5);
--#
-- source: suite/service_udf_registration/t/udf_mix_old_new.test:22
select myfunc_int('MySQL V8.0');
--#
-- source: suite/service_udf_registration/t/udf_mix_old_new.test:47
DROP FUNCTION avgcost;
--#
-- source: suite/service_udf_registration/t/udf_old.test:61
SELECT myfunc_int(1);
--#
-- source: suite/service_udf_registration/t/udf_reg_same_func.test:7
select myfunc_int(5,6,9);
--#
-- source: suite/service_udf_registration/t/udf_reg_same_func.test:10
SELECT * FROM performance_schema.user_defined_functions
  WHERE udf_name IN('myfunc_int')
  ORDER BY udf_name;
--#
-- source: suite/service_udf_registration/t/udf_reg_unreg_3_func.test:7
SELECT * FROM performance_schema.user_defined_functions
  WHERE (udf_name LIKE 'myfunc%') or (udf_name LIKE 'avgcost%')
  ORDER BY udf_name;
--#
-- source: suite/service_udf_registration/t/udf_reg_unreg_permissions.test:10
GRANT CREATE,INSERT,DELETE,DROP,SELECT ON test.* TO test@localhost;
--#
-- source: suite/service_udf_registration/t/udf_reg_unreg_permissions.test:11
GRANT CREATE,INSERT,DELETE,DROP,SELECT ON test.* TO test_2@localhost;
--#
-- source: suite/service_udf_registration/t/udf_reg_unreg_permissions.test:17
SELECT component_urn from mysql.component;
--#
-- source: suite/service_udf_registration/t/udf_reg_unreg_permissions.test:45
GRANT CREATE,INSERT,DELETE,DROP,SELECT ON mysql.component TO test@localhost;
--#
-- source: suite/service_udf_registration/t/udf_reg_unreg_permissions.test:67
SELECT udf_name,udf_return_type,udf_type,udf_library,udf_usage_count>0
       FROM performance_schema.user_defined_functions
       WHERE (udf_name LIKE 'myfunc%') or (udf_name LIKE 'avgcost%')
       ORDER BY udf_name;
--#
-- source: suite/service_udf_registration/t/udf_reg_unreg_single_func.test:26
SELECT udf_name,udf_usage_count FROM performance_schema.user_defined_functions
  WHERE udf_name= 'myfunc_int'
  ORDER BY udf_name;
--#
-- source: suite/service_udf_registration/t/udf_reg_unreg_single_func.test:39
select avgcost(price) from t1;
--#
-- source: suite/service_udf_registration/t/udf_reg_unreg_single_func.test:65
SELECT * FROM mysql.func;
--#
-- source: suite/service_udf_registration/t/udf_registration.test:10
SELECT * FROM performance_schema.user_defined_functions
  WHERE UDF_NAME IN('dynamic_udf', 'dynamic_agg')
  ORDER BY UDF_NAME;
--#
-- source: suite/service_udf_registration/t/udf_registration.test:15
SELECT dynamic_udf();
--#
-- source: suite/service_udf_registration/t/udf_registration.test:19
INSERT INTO t1 VALUES (1,1),(2,1),(3,2),(4,4);
--#
-- source: suite/service_udf_registration/t/udf_registration.test:22
SELECT dynamic_agg(a) FROM t1;
--#
-- source: suite/service_udf_registration/t/udf_registration.test:25
SELECT dynamic_agg(a) FROM t1 GROUP BY b;
--#
-- source: suite/service_udf_registration/t/udf_registration.test:31
DROP FUNCTION dynamic_udf;
--#
-- source: suite/service_udf_registration/t/udf_registration.test:37
SET DEBUG_SYNC='udf_handler_destroy_sync SIGNAL pre_cleanup WAIT_FOR continue TIMEOUT 20';
--#
-- source: suite/service_udf_registration/t/udf_registration.test:45
SET DEBUG_SYNC='now WAIT_FOR pre_cleanup';
--#
-- source: suite/service_udf_registration/t/udf_registration.test:48
SELECT UDF_NAME, UDF_USAGE_COUNT FROM performance_schema.user_defined_functions
  WHERE UDF_NAME IN('dynamic_udf', 'dynamic_agg')
  ORDER BY UDF_NAME;
--#
-- source: suite/service_udf_registration/t/udf_registration.test:72
SELECT dynamic_agg(a);
--#
-- source: suite/special/t/innodb_dedicated_server.test:78
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Resizing redo log");
--#
-- source: suite/special/t/innodb_dedicated_server.test:79
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Starting to delete and rewrite redo log files.");
--#
-- source: suite/special/t/innodb_dedicated_server.test:80
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* New redo log files created");
--#
-- source: suite/special/t/innodb_dedicated_server.test:81
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Option innodb_dedicated_server is ignored ");
--#
-- source: suite/special/t/innodb_dedicated_server.test:82
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* No argument was provided to --log-bin, and --log-bin-index was not used");
--#
-- source: suite/special/t/innodb_dedicated_server.test:95
SELECT VARIABLE_VALUE AS INNODB_DEDICATED_SERVER
  FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_dedicated_server';
--#
-- source: suite/special/t/innodb_dedicated_server.test:99
SELECT VARIABLE_VALUE/(1024*1024) AS BUFFER_POOL_SIZE_IN_MB
  FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_buffer_pool_size';
--#
-- source: suite/special/t/innodb_dedicated_server.test:103
SELECT VARIABLE_VALUE/(1024*1024) AS LOG_CAPACITY_IN_MB
  FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_redo_log_capacity';
--#
-- source: suite/special/t/innodb_dedicated_server.test:107
SELECT VARIABLE_VALUE AS INNODB_FLUSH_METHOD
  FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_flush_method';
--#
-- source: suite/special/t/innodb_dedicated_server.test:137
set @innodb_chunk_instance_product = ROUND(@@global.innodb_buffer_pool_chunk_size/1024,2) * @@global.innodb_buffer_pool_instances;
--#
-- source: suite/special/t/innodb_dedicated_server.test:167
select @final_pool_size_result;
--#
-- source: suite/special/t/innodb_dedicated_server.test:174
select @final_log_capacity_result;
--#
-- source: suite/special/t/innodb_dedicated_server.test:390
SET innodb_dedicated_server = 0;
--#
-- source: suite/special/t/innodb_dedicated_server.test:391
SELECT @@innodb_dedicated_server;
--#
-- source: suite/special/t/innodb_dedicated_server.test:394
SELECT local.innodb_dedicated_server;
--#
-- source: suite/special/t/innodb_dedicated_server.test:398
SELECT @@global.innodb_dedicated_server;
--#
-- source: suite/special/t/innodb_dedicated_server.test:401
set session innodb_dedicated_server=1;
--#
-- source: suite/special/t/innodb_dedicated_server.test:404
show global variables like 'innodb_dedicated_server';
--#
-- source: suite/special/t/innodb_dedicated_server.test:405
show session variables like 'innodb_dedicated_server';
--#
-- source: suite/special/t/innodb_dedicated_server.test:413
select * from performance_schema.global_variables where variable_name='innodb_dedicated_server';
--#
-- source: suite/special/t/innodb_dedicated_server.test:414
select * from performance_schema.session_variables where variable_name='innodb_dedicated_server';
--#
-- source: suite/special/t/innodb_dedicated_server_gcov.test:31
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* option 'innodb-buffer-pool-size': signed value");
--#
-- source: suite/special/t/innodb_dedicated_server_no_o_direct_no_fsync.test:87
call mtr.add_suppression("\\[Warning\\] .*MY-\\D+.*  No argument was provided to --log-bin, and --log-bin-index was not used");
--#
-- source: suite/special/t/innodb_dedicated_server_no_o_direct_no_fsync.test:135
set @innodb_chunk_instance_product = @@global.innodb_buffer_pool_chunk_size/1024 * @@global.innodb_buffer_pool_instances;
--#
-- source: suite/special/t/innodb_dedicated_server_no_o_direct_no_fsync.test:254
select VARIABLE_VALUE as INNODB_DEDICATED_SERVER from performance_schema.global_variables where VARIABLE_NAME='innodb_dedicated_server';
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_basic.test:5
SET @saved_activate_mandatory_roles = @@global.activate_mandatory_roles;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_basic.test:8
SELECT @@GLOBAL.activate_mandatory_roles;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_basic.test:16
SELECT @@activate_mandatory_roles = @@GLOBAL.activate_mandatory_roles;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_basic.test:20
SELECT @@local.activate_mandatory_roles;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_basic.test:24
SELECT @@SESSION.activate_mandatory_roles;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:7
SET @saved_activate_all_roles_on_login = @@global.activate_all_roles_on_login;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:14
CREATE ROLE wl16597_mandatory_role;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:15
CREATE ROLE wl16597_default_role;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:16
CREATE ROLE wl16597_ordinary_role;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:17
CREATE USER wl16597_user@localhost;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:18
CREATE DATABASE wl16597_db;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:19
CREATE TABLE wl16597_db.mandatory_role(a INT);
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:20
CREATE TABLE wl16597_db.default_role(a INT);
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:21
CREATE TABLE wl16597_db.ordinary_role(a INT);
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:23
GRANT ALL PRIVILEGES ON wl16597_db.mandatory_role TO wl16597_mandatory_role;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:24
GRANT ALL PRIVILEGES ON wl16597_db.default_role TO wl16597_default_role;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:25
GRANT ALL PRIVILEGES ON wl16597_db.ordinary_role TO wl16597_ordinary_role;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:27
GRANT wl16597_ordinary_role TO wl16597_user@localhost;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:28
GRANT wl16597_default_role TO wl16597_user@localhost;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:29
SET DEFAULT ROLE wl16597_default_role TO wl16597_user@localhost;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:38
SELECT * FROM wl16597_db.mandatory_role;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:58
SELECT * FROM wl16597_db.default_role;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:62
SELECT * FROM wl16597_db.ordinary_role;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:105
DROP USER wl16597_user@localhost;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:106
DROP ROLE wl16597_mandatory_role;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:107
DROP ROLE wl16597_default_role;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:108
DROP ROLE wl16597_ordinary_role;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:109
DROP DATABASE wl16597_db;
--#
-- source: suite/sys_vars/t/admin_address_basic.test:9
select @@global.admin_address;
--#
-- source: suite/sys_vars/t/admin_address_basic.test:11
select @@session.admin_address;
--#
-- source: suite/sys_vars/t/admin_address_basic.test:12
show global variables like 'admin_address';
--#
-- source: suite/sys_vars/t/admin_address_basic.test:13
show session variables like 'admin_address';
--#
-- source: suite/sys_vars/t/admin_address_basic.test:15
select * from performance_schema.global_variables where variable_name='admin_address';
--#
-- source: suite/sys_vars/t/admin_address_basic.test:16
select * from performance_schema.session_variables where variable_name='admin_address';
--#
-- source: suite/sys_vars/t/admin_address_basic.test:17
select * from performance_schema.variables_info where variable_name='admin_address';
--#
-- source: suite/sys_vars/t/admin_address_basic.test:26
set session admin_port='::1';
--#
-- source: suite/sys_vars/t/admin_port_basic.test:10
select @@global.admin_port;
--#
-- source: suite/sys_vars/t/admin_port_basic.test:12
select @@session.admin_port;
--#
-- source: suite/sys_vars/t/admin_port_basic.test:14
show global variables like 'admin_port';
--#
-- source: suite/sys_vars/t/admin_port_basic.test:16
show session variables like 'admin_port';
--#
-- source: suite/sys_vars/t/admin_port_basic.test:19
select * from performance_schema.global_variables where variable_name='admin_port';
--#
-- source: suite/sys_vars/t/admin_port_basic.test:21
select * from performance_schema.session_variables where variable_name='admin_port';
--#
-- source: suite/sys_vars/t/admin_port_basic.test:23
select variable_name, min_value, max_value from performance_schema.variables_info where variable_name='admin_port';
--#
-- source: suite/sys_vars/t/admin_port_basic.test:32
set session admin_port=1000;
--#
-- source: suite/sys_vars/t/admin_port_basic.test:53
call mtr.add_suppression("Warning.* option 'admin_port': unsigned value 66000 adjusted to 65535");
--#
-- source: suite/sys_vars/t/admin_port_basic.test:54
SELECT @@admin_port;
--#
-- source: suite/sys_vars/t/admin_port_basic.test:58
call mtr.add_suppression("Warning.* option 'admin_port': value -1 adjusted to 0");
--#
-- source: suite/sys_vars/t/admin_ssl_ca_basic.test:5
SELECT COUNT(@@GLOBAL.admin_ssl_ca);
--#
-- source: suite/sys_vars/t/admin_ssl_ca_basic.test:29
SELECT VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_ssl_ca';
--#
-- source: suite/sys_vars/t/admin_ssl_ca_basic.test:37
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='admin_ssl_ca';
--#
-- source: suite/sys_vars/t/admin_ssl_ca_basic.test:48
SELECT @@admin_ssl_ca = @@GLOBAL.admin_ssl_ca;
--#
-- source: suite/sys_vars/t/admin_ssl_ca_basic.test:58
SELECT COUNT(@@admin_ssl_ca);
--#
-- source: suite/sys_vars/t/admin_ssl_ca_basic.test:62
SELECT COUNT(@@local.admin_ssl_ca);
--#
-- source: suite/sys_vars/t/admin_ssl_ca_basic.test:66
SELECT COUNT(@@SESSION.admin_ssl_ca);
--#
-- source: suite/sys_vars/t/admin_ssl_ca_basic.test:73
SET admin_ssl_ca = @@GLOBAL.admin_ssl_ca;
--#
-- source: suite/sys_vars/t/admin_ssl_capath_basic.test:5
SELECT COUNT(@@GLOBAL.admin_ssl_capath);
--#
-- source: suite/sys_vars/t/admin_ssl_capath_basic.test:29
SELECT VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_ssl_capath';
--#
-- source: suite/sys_vars/t/admin_ssl_capath_basic.test:37
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='admin_ssl_capath';
--#
-- source: suite/sys_vars/t/admin_ssl_capath_basic.test:48
SELECT @@admin_ssl_capath = @@GLOBAL.admin_ssl_capath;
--#
-- source: suite/sys_vars/t/admin_ssl_capath_basic.test:58
SELECT COUNT(@@admin_ssl_capath);
--#
-- source: suite/sys_vars/t/admin_ssl_capath_basic.test:62
SELECT COUNT(@@local.admin_ssl_capath);
--#
-- source: suite/sys_vars/t/admin_ssl_capath_basic.test:66
SELECT COUNT(@@SESSION.admin_ssl_capath);
--#
-- source: suite/sys_vars/t/admin_ssl_capath_basic.test:73
SET admin_ssl_capath = @@GLOBAL.admin_ssl_capath;
--#
-- source: suite/sys_vars/t/admin_ssl_cert_basic.test:5
SELECT COUNT(@@GLOBAL.admin_ssl_cert);
--#
-- source: suite/sys_vars/t/admin_ssl_cert_basic.test:29
SELECT VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_ssl_cert';
--#
-- source: suite/sys_vars/t/admin_ssl_cert_basic.test:37
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='admin_ssl_cert';
--#
-- source: suite/sys_vars/t/admin_ssl_cert_basic.test:48
SELECT @@admin_ssl_cert = @@GLOBAL.admin_ssl_cert;
--#
-- source: suite/sys_vars/t/admin_ssl_cert_basic.test:58
SELECT COUNT(@@admin_ssl_cert);
--#
-- source: suite/sys_vars/t/admin_ssl_cert_basic.test:62
SELECT COUNT(@@local.admin_ssl_cert);
--#
-- source: suite/sys_vars/t/admin_ssl_cert_basic.test:66
SELECT COUNT(@@SESSION.admin_ssl_cert);
--#
-- source: suite/sys_vars/t/admin_ssl_cert_basic.test:73
SET admin_ssl_cert = @@GLOBAL.admin_ssl_cert;
--#
-- source: suite/sys_vars/t/admin_ssl_cipher_basic.test:5
SELECT COUNT(@@GLOBAL.admin_ssl_cipher);
--#
-- source: suite/sys_vars/t/admin_ssl_cipher_basic.test:30
SELECT @@GLOBAL.admin_ssl_cipher = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_ssl_cipher';
--#
-- source: suite/sys_vars/t/admin_ssl_cipher_basic.test:40
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_ssl_cipher';
--#
-- source: suite/sys_vars/t/admin_ssl_cipher_basic.test:52
SELECT @@admin_ssl_cipher = @@GLOBAL.admin_ssl_cipher;
--#
-- source: suite/sys_vars/t/admin_ssl_cipher_basic.test:62
SELECT COUNT(@@admin_ssl_cipher);
--#
-- source: suite/sys_vars/t/admin_ssl_cipher_basic.test:66
SELECT COUNT(@@local.admin_ssl_cipher);
--#
-- source: suite/sys_vars/t/admin_ssl_cipher_basic.test:70
SELECT COUNT(@@SESSION.admin_ssl_cipher);
--#
-- source: suite/sys_vars/t/admin_ssl_cipher_basic.test:77
SELECT admin_ssl_cipher;
--#
-- source: suite/sys_vars/t/admin_ssl_crl_basic.test:5
SELECT COUNT(@@GLOBAL.admin_ssl_crl);
--#
-- source: suite/sys_vars/t/admin_ssl_crl_basic.test:29
SELECT VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_ssl_crl';
--#
-- source: suite/sys_vars/t/admin_ssl_crl_basic.test:37
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='admin_ssl_crl';
--#
-- source: suite/sys_vars/t/admin_ssl_crl_basic.test:48
SELECT @@admin_ssl_crl = @@GLOBAL.admin_ssl_crl;
--#
-- source: suite/sys_vars/t/admin_ssl_crl_basic.test:58
SELECT COUNT(@@admin_ssl_crl);
--#
-- source: suite/sys_vars/t/admin_ssl_crl_basic.test:62
SELECT COUNT(@@local.admin_ssl_crl);
--#
-- source: suite/sys_vars/t/admin_ssl_crl_basic.test:66
SELECT COUNT(@@SESSION.admin_ssl_crl);
--#
-- source: suite/sys_vars/t/admin_ssl_crl_basic.test:73
SET admin_ssl_crl = @@GLOBAL.admin_ssl_crl;
--#
-- source: suite/sys_vars/t/admin_ssl_crlpath_basic.test:5
SELECT COUNT(@@GLOBAL.admin_ssl_crlpath);
--#
-- source: suite/sys_vars/t/admin_ssl_crlpath_basic.test:29
SELECT VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_ssl_crlpath';
--#
-- source: suite/sys_vars/t/admin_ssl_crlpath_basic.test:37
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='admin_ssl_crlpath';
--#
-- source: suite/sys_vars/t/admin_ssl_crlpath_basic.test:48
SELECT @@admin_ssl_crlpath = @@GLOBAL.admin_ssl_crlpath;
--#
-- source: suite/sys_vars/t/admin_ssl_crlpath_basic.test:58
SELECT COUNT(@@admin_ssl_crlpath);
--#
-- source: suite/sys_vars/t/admin_ssl_crlpath_basic.test:62
SELECT COUNT(@@local.admin_ssl_crlpath);
--#
-- source: suite/sys_vars/t/admin_ssl_crlpath_basic.test:66
SELECT COUNT(@@SESSION.admin_ssl_crlpath);
--#
-- source: suite/sys_vars/t/admin_ssl_crlpath_basic.test:73
SET admin_ssl_crlpath = @@GLOBAL.admin_ssl_crlpath;
--#
-- source: suite/sys_vars/t/admin_ssl_key_basic.test:5
SELECT COUNT(@@GLOBAL.admin_ssl_key);
--#
-- source: suite/sys_vars/t/admin_ssl_key_basic.test:29
SELECT VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_ssl_key';
--#
-- source: suite/sys_vars/t/admin_ssl_key_basic.test:37
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='admin_ssl_key';
--#
-- source: suite/sys_vars/t/admin_ssl_key_basic.test:48
SELECT @@admin_ssl_key = @@GLOBAL.admin_ssl_key;
--#
-- source: suite/sys_vars/t/admin_ssl_key_basic.test:58
SELECT COUNT(@@admin_ssl_key);
--#
-- source: suite/sys_vars/t/admin_ssl_key_basic.test:62
SELECT COUNT(@@local.admin_ssl_key);
--#
-- source: suite/sys_vars/t/admin_ssl_key_basic.test:66
SELECT COUNT(@@SESSION.admin_ssl_key);
--#
-- source: suite/sys_vars/t/admin_ssl_key_basic.test:73
SET admin_ssl_key = @@GLOBAL.admin_ssl_key;
--#
-- source: suite/sys_vars/t/admin_tls_ciphersuites_basic.test:5
SELECT COUNT(@@GLOBAL.admin_tls_ciphersuites);
--#
-- source: suite/sys_vars/t/admin_tls_ciphersuites_basic.test:29
SELECT VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_tls_ciphersuites';
--#
-- source: suite/sys_vars/t/admin_tls_ciphersuites_basic.test:37
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='admin_tls_ciphersuites';
--#
-- source: suite/sys_vars/t/admin_tls_ciphersuites_basic.test:48
SELECT @@admin_tls_ciphersuites = @@GLOBAL.admin_tls_ciphersuites;
--#
-- source: suite/sys_vars/t/admin_tls_ciphersuites_basic.test:58
SELECT COUNT(@@admin_tls_ciphersuites);
--#
-- source: suite/sys_vars/t/admin_tls_ciphersuites_basic.test:62
SELECT COUNT(@@local.admin_tls_ciphersuites);
--#
-- source: suite/sys_vars/t/admin_tls_ciphersuites_basic.test:66
SELECT COUNT(@@SESSION.admin_tls_ciphersuites);
--#
-- source: suite/sys_vars/t/admin_tls_ciphersuites_basic.test:73
SET admin_tls_ciphersuites = @@GLOBAL.admin_tls_ciphersuites;
--#
-- source: suite/sys_vars/t/admin_tls_version_basic.test:5
SELECT COUNT(@@GLOBAL.admin_tls_version);
--#
-- source: suite/sys_vars/t/admin_tls_version_basic.test:29
SELECT @@GLOBAL.admin_tls_version = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_tls_version';
--#
-- source: suite/sys_vars/t/admin_tls_version_basic.test:37
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='admin_tls_version';
--#
-- source: suite/sys_vars/t/admin_tls_version_basic.test:48
SELECT @@admin_tls_version = @@GLOBAL.admin_tls_version;
--#
-- source: suite/sys_vars/t/admin_tls_version_basic.test:58
SELECT COUNT(@@admin_tls_version);
--#
-- source: suite/sys_vars/t/admin_tls_version_basic.test:62
SELECT COUNT(@@local.admin_tls_version);
--#
-- source: suite/sys_vars/t/admin_tls_version_basic.test:66
SELECT COUNT(@@SESSION.admin_tls_version);
--#
-- source: suite/sys_vars/t/admin_tls_version_basic.test:73
SET admin_tls_version = @@GLOBAL.admin_tls_version;
--#
-- source: suite/sys_vars/t/all_vars.test:47
create table t2 (variable_name text);
--#
-- source: suite/sys_vars/t/all_vars.test:52
insert into t2 select variable_name from performance_schema.global_variables;
--#
-- source: suite/sys_vars/t/all_vars.test:53
insert into t2 select variable_name from performance_schema.session_variables;
--#
-- source: suite/sys_vars/t/all_vars.test:62
update t2 set variable_name= replace(variable_name, "performance_schema_", "pfs_");
--#
-- source: suite/sys_vars/t/all_vars.test:63
update t2 set variable_name= replace(variable_name, "_history_long_", "_hl_");
--#
-- source: suite/sys_vars/t/all_vars.test:64
update t2 set variable_name= replace(variable_name, "_history_", "_h_");
--#
-- source: suite/sys_vars/t/all_vars.test:65
update t2 set variable_name= replace(variable_name, "_throttle_queries_not_using_indexes", "_throttle_qni");
--#
-- source: suite/sys_vars/t/all_vars.test:66
update t2 set variable_name= replace(variable_name, "lock_order_", "lo_");
--#
-- source: suite/sys_vars/t/all_vars.test:69
select variable_name as `There should be *no* long test name listed below:` from t2
  where length(variable_name) > 50;
--#
-- source: suite/sys_vars/t/all_vars.test:73
select variable_name as `There should be *no* variables listed below:` from t2
  left join t1 on variable_name=test_name where test_name is null ORDER BY variable_name;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:37
SET @start_global_value = @@global.auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:39
SET @start_session_value = @@session.auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:52
SET @@session.auto_increment_increment = 200;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:53
SET @@session.auto_increment_increment = DEFAULT;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:54
SELECT @@session.auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:63
SELECT @@global.auto_increment_increment = 1;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:66
SELECT @@session.auto_increment_increment = 1;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:87
SET @@session.auto_increment_increment = 1;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:89
SET @@session.auto_increment_increment = 50050;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:91
SET @@session.auto_increment_increment = 65535;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:115
SET @@session.auto_increment_increment = 0;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:117
SET @@session.auto_increment_increment = -1024;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:120
SET @@session.auto_increment_increment = 65530.34;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:122
SET @@session.auto_increment_increment = 65536;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:124
SET @@session.auto_increment_increment = 4294967295;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:128
SET @@session.auto_increment_increment = test;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:138
SELECT @@global.auto_increment_increment = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='auto_increment_increment';
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:150
SELECT @@session.auto_increment_increment = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='auto_increment_increment';
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:173
SET @@session.auto_increment_increment = 11;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:174
SELECT @@auto_increment_increment = @@global.auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:183
SET @@auto_increment_increment = 100;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:184
SELECT @@auto_increment_increment = @@local.auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:185
SELECT @@local.auto_increment_increment = @@session.auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:194
SELECT @@auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:196
SELECT local.auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:198
SELECT session.auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:200
SELECT auto_increment_increment = @@session.auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:209
SET @@session.auto_increment_increment = @start_session_value;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:27
SET @global_auto_increment_increment = @@global.auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:28
SET @session_auto_increment_increment = @@session.auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:29
SET @global_auto_increment_offset = @@global.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:30
SET @session_auto_increment_offset = @@session.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:40
CREATE TABLE t1
(
id INT NOT NULL auto_increment,
PRIMARY KEY (id),
name VARCHAR(30)
);
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:53
SET @@auto_increment_increment = 5;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:63
INSERT into t1(name) values('Record_1');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:70
INSERT into t1(name) values('Record_2');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:77
INSERT into t1(name) values('Record_5');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:91
SELECT @@global.auto_increment_increment = 10;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:92
SELECT @@session.auto_increment_increment = 10;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:97
INSERT into t1(name) values('Record_6');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:101
SET @@session.auto_increment_increment = 2;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:103
INSERT into t1(name) values('Record_8');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:104
INSERT into t1(name) values('Record_9');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:119
SELECT @@global.auto_increment_increment = 20;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:120
SELECT @@session.auto_increment_increment = 20;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:123
SET @@session.auto_increment_increment = 5;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:124
INSERT into t1(name) values('Record_10');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:146
SELECT @@session.auto_increment_increment = 2;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:148
INSERT into t1(name) values('Record_11');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:149
INSERT into t1(name) values('Record_12');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:159
ALTER table t1 MODIFY id SMALLINT NOT NULL auto_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:160
INSERT into t1(name) values('Record_13');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:161
INSERT into t1(name) values('Record_14');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:165
ALTER table t1 MODIFY id BIGINT NOT NULL auto_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:166
INSERT into t1(name) values('Record_15');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:167
INSERT into t1(name) values('Record_16');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:176
SET @@auto_increment_increment = -10;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:177
INSERT into t1(name) values('Record_17');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:178
INSERT into t1(name) values('Record_18');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:189
DROP table if exists t1;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:199
SET @@session.auto_increment_increment = @session_auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:201
SET @@session.auto_increment_offset = @session_auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:36
SET @start_global_value = @@global.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:38
SET @start_session_value = @@session.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:49
SELECT @@global.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:51
SET @@session.auto_increment_offset = 200;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:52
SET @@session.auto_increment_offset = DEFAULT;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:53
SELECT @@session.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:62
SELECT @@global.auto_increment_offset = 1;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:63
SET @@session.auto_increment_offset = @start_session_value;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:64
SELECT @@session.auto_increment_offset = 1;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:85
SET @@session.auto_increment_offset = 1;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:87
SET @@session.auto_increment_offset = 50050;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:89
SET @@session.auto_increment_offset = 65535;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:119
SET @@session.auto_increment_offset = 0;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:121
SET @@session.auto_increment_offset = -1024;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:123
SET @@session.auto_increment_offset = 65536;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:125
SET @@session.auto_increment_offset = 4294967295;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:128
SET @@session.auto_increment_offset = 65535.4;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:131
SET @@session.auto_increment_offset = ON;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:134
SET @@session.auto_increment_offset = OFF;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:137
SET @@session.auto_increment_offset = test;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:148
SELECT @@global.auto_increment_offset = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='auto_increment_offset';
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:160
SELECT @@session.auto_increment_offset = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='auto_increment_offset';
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:183
SET @@session.auto_increment_offset = 11;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:184
SELECT @@auto_increment_offset = @@global.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:193
SET @@auto_increment_offset = 100;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:194
SELECT @@auto_increment_offset = @@local.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:195
SELECT @@local.auto_increment_offset = @@session.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:204
SELECT @@auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:206
SELECT local.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:208
SELECT session.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:210
SELECT auto_increment_offset = @@session.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:54
SET @@auto_increment_increment = 10;
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:55
SET @@auto_increment_offset = 5;
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:71
SET @@auto_increment_offset = 24;
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:73
INSERT into t1(name) values('Record_3');
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:75
INSERT into t1(name) values('Record_4');
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:94
SELECT @@global.auto_increment_offset = 36;
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:95
SELECT @@session.auto_increment_offset = 36;
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:103
SET @@session.auto_increment_offset = 54;
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:104
INSERT into t1(name) values('Record_7');
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:116
SET @@session.auto_increment_offset = 5;
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:132
SET @@auto_increment_offset = 140;
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:145
ALTER table t1 modify id SMALLINT NOT NULL auto_increment;
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:151
ALTER table t1 modify id BIGINT NOT NULL auto_increment;
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:162
SET @@auto_increment_offset = -10;
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:163
SELECT @@auto_increment_offset = -10;
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:169
SET @@auto_increment_offset = 65536;
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:173
INSERT into t1(name) values('Record_19');
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:174
INSERT into t1(name) values('Record_20');
--#
-- source: suite/sys_vars/t/autocommit_basic.test:36
SET @start_value = @@global.autocommit;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:37
SELECT @start_value;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:46
SET @@autocommit = DEFAULT;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:54
SET @@autocommit = @start_value;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:55
SELECT @@autocommit = 1;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:74
SET @@autocommit = 2;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:76
SET @@autocommit = -1;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:78
SET @@autocommit = TRUEF;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:80
SET @@autocommit = TRUE_F;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:82
SET @@autocommit = FALSE0;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:84
SET @@autocommit = OON;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:86
SET @@autocommit = ONN;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:88
SET @@autocommit = OOFF;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:90
SET @@autocommit = 0FF;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:92
SET @@autocommit = ' ';
--#
-- source: suite/sys_vars/t/autocommit_basic.test:94
SET @@autocommit = " ";
--#
-- source: suite/sys_vars/t/autocommit_basic.test:96
SET @@autocommit = '';
--#
-- source: suite/sys_vars/t/autocommit_basic.test:115
SELECT IF(@@session.autocommit, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='autocommit';
--#
-- source: suite/sys_vars/t/autocommit_basic.test:127
SELECT IF(@@autocommit, "ON", "OFF") = VARIABLE_VALUE
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='autocommit';
--#
-- source: suite/sys_vars/t/autocommit_basic.test:137
SET @@autocommit = OFF;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:139
SET @@autocommit = ON;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:147
SET @@autocommit = TRUE;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:149
SET @@autocommit = FALSE;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:160
SELECT @@autocommit = @@local.autocommit;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:161
SELECT @@local.autocommit = @@session.autocommit;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:164
SELECT @@session.autocommit = @@autocommit;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:175
SELECT local.autocommit;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:177
SELECT session.autocommit;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:179
SELECT autocommit = @@session.autocommit;
--#
-- source: suite/sys_vars/t/autocommit_func.test:31
CREATE TABLE t1
(
id INT NOT NULL auto_increment,
PRIMARY KEY (id),
name varchar(30)
) ENGINE = INNODB;
--#
-- source: suite/sys_vars/t/autocommit_func.test:107
UPDATE t1 set name = 'Record_12' where name = 'Record_1';
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:37
SET @start_value = @@global.automatic_sp_privileges;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:47
SELECT @@global.automatic_sp_privileges;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:56
SELECT @@global.automatic_sp_privileges = TRUE;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:106
SET @@session.automatic_sp_privileges = 1;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:108
SELECT @@session.automatic_sp_privileges;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:117
SELECT IF(@@global.automatic_sp_privileges, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='automatic_sp_privileges';
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:149
SELECT @@automatic_sp_privileges = @@global.automatic_sp_privileges;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:156
SET automatic_sp_privileges = 1;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:158
SET local.automatic_sp_privileges = 1;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:160
SELECT local.automatic_sp_privileges;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:162
SET global.automatic_sp_privileges = 1;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:164
SELECT global.automatic_sp_privileges;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:166
SELECT automatic_sp_privileges;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_func.test:28
SET @global_automatic_sp_privileges = @@GLOBAL.automatic_sp_privileges;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_func.test:30
CREATE TABLE t1 (a varchar(200));
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_func.test:32
INSERT INTO t1 VALUES('Procedure Executed.');
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_func.test:38
CREATE USER 'userTest'@'localhost';
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_func.test:39
CREATE USER 'userTest1'@'localhost';
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_func.test:55
CREATE PROCEDURE testProc ()
BEGIN
SELECT * FROM t1;
END;|

delimiter ;|

CALL testProc();
--echo Expecting SELECT executed




--echo ** Connection default**
connection default;
SET GLOBAL automatic_sp_privileges = FALSE;

--echo ** Connecting using userTest1 **
connect (conUser1,localhost,userTest1,,);
--echo ** Connection conUser1 **
connection conUser1;

delimiter;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_func.test:79
CREATE PROCEDURE testProc1 ()
BEGIN
SELECT * FROM t1;
END;|

delimiter ;|

--echo
--echo Expected error access denied
--error ER_PROCACCESS_DENIED_ERROR
CALL testProc1();

--echo
--echo Expected error access denied
--error ER_PROCACCESS_DENIED_ERROR
ALTER PROCEDURE testProc1 COMMENT 'My Comment';

--echo
--echo Expected error access denied
--error ER_PROCACCESS_DENIED_ERROR
DROP PROCEDURE testProc1;

--echo ** Connection default **
connection default;

GRANT EXECUTE, ALTER ROUTINE ON PROCEDURE testProc1 TO 'userTest1'@'localhost';

--echo ** Connection conUser1 **
connection conUser1;

CALL testProc1();
--echo Expecting seelect executed

ALTER PROCEDURE testProc1 COMMENT 'My Comment';

--echo



--echo ** Cleanup **
--echo ** Connection default **
connection default;

--echo disconnecting connections
disconnect conUser;
disconnect conUser1;

SET GLOBAL automatic_sp_privileges = @global_automatic_sp_privileges;





--error 0,ER_NONEXISTING_PROC_GRANT
REVOKE EXECUTE, ALTER ROUTINE ON PROCEDURE testProc FROM 'userTest'@'localhost';

--error 0,ER_NONEXISTING_PROC_GRANT
REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'userTest'@'localhost';

REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'userTest1'@'localhost';

--disable_warnings
DROP PROCEDURE testProc;
--enable_warnings
DROP PROCEDURE testProc1;

DROP USER 'userTest'@'localhost';
DROP USER 'userTest1'@'localhost';

DROP TABLE t1;
--#
-- source: suite/sys_vars/t/back_log_basic.test:4
select @@global.back_log;
--#
-- source: suite/sys_vars/t/back_log_basic.test:6
select @@session.back_log;
--#
-- source: suite/sys_vars/t/back_log_basic.test:7
show global variables like 'back_log';
--#
-- source: suite/sys_vars/t/back_log_basic.test:8
show session variables like 'back_log';
--#
-- source: suite/sys_vars/t/back_log_basic.test:10
select * from performance_schema.global_variables where variable_name='back_log';
--#
-- source: suite/sys_vars/t/back_log_basic.test:11
select * from performance_schema.session_variables where variable_name='back_log';
--#
-- source: suite/sys_vars/t/back_log_basic.test:20
set session back_log=1;
--#
-- source: suite/sys_vars/t/basedir_basic.test:28
SELECT COUNT(@@GLOBAL.basedir);
--#
-- source: suite/sys_vars/t/basedir_basic.test:53
SELECT @@GLOBAL.basedir = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='basedir';
--#
-- source: suite/sys_vars/t/basedir_basic.test:63
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='basedir';
--#
-- source: suite/sys_vars/t/basedir_basic.test:75
SELECT @@basedir = @@GLOBAL.basedir;
--#
-- source: suite/sys_vars/t/basedir_basic.test:85
SELECT COUNT(@@basedir);
--#
-- source: suite/sys_vars/t/basedir_basic.test:89
SELECT COUNT(@@local.basedir);
--#
-- source: suite/sys_vars/t/basedir_basic.test:93
SELECT COUNT(@@SESSION.basedir);
--#
-- source: suite/sys_vars/t/basedir_basic.test:100
SELECT basedir;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:37
SET @start_value = @@big_tables;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:45
SET @@big_tables = 1;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:46
SET @@big_tables = DEFAULT;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:47
SELECT @@big_tables;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:55
SET @@big_tables = 0;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:67
SET @@big_tables = 2;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:69
SET @@big_tables = -1;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:71
SET @@big_tables = TRUEF;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:73
SET @@big_tables = TRUE_F;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:75
SET @@big_tables = FALSE0;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:77
SET @@big_tables = OON;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:79
SET @@big_tables = ONN;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:81
SET @@big_tables = OOFF;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:83
SET @@big_tables = 0FF;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:85
SET @@big_tables = ' ';
--#
-- source: suite/sys_vars/t/big_tables_basic.test:87
SET @@big_tables = " ";
--#
-- source: suite/sys_vars/t/big_tables_basic.test:89
SET @@big_tables = '';
--#
-- source: suite/sys_vars/t/big_tables_basic.test:99
SELECT @@global.big_tables;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:108
SELECT IF(@@big_tables, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='big_tables';
--#
-- source: suite/sys_vars/t/big_tables_basic.test:119
SET @@big_tables = OFF;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:121
SET @@big_tables = ON;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:129
SET @@big_tables = TRUE;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:131
SET @@big_tables = FALSE;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:142
SELECT @@big_tables = @@session.big_tables;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:144
SELECT @@big_tables = @@local.big_tables and @@local.big_tables = @@session.big_tables;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:151
SET big_tables = 1;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:154
SET local.big_tables = 1;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:156
SELECT local.big_tables;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:158
SET session.big_tables = 1;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:160
SELECT session.big_tables;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:162
select big_tables;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:169
SET @@big_tables = @start_value;
--#
-- source: suite/sys_vars/t/bind_address_basic.test:15
SELECT COUNT(@@GLOBAL.bind_address);
--#
-- source: suite/sys_vars/t/bind_address_basic.test:40
SELECT VARIABLE_VALUE = ''
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='bind_address';
--#
-- source: suite/sys_vars/t/bind_address_basic.test:50
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='bind_address';
--#
-- source: suite/sys_vars/t/bind_address_basic.test:62
SELECT @@bind_address is NULL AND @@GLOBAL.bind_address is NULL;
--#
-- source: suite/sys_vars/t/bind_address_basic.test:65
SELECT @@bind_address is NOT NULL AND @@GLOBAL.bind_address is NOT NULL;
--#
-- source: suite/sys_vars/t/bind_address_basic.test:75
SELECT COUNT(@@bind_address);
--#
-- source: suite/sys_vars/t/bind_address_basic.test:79
SELECT COUNT(@@local.bind_address);
--#
-- source: suite/sys_vars/t/bind_address_basic.test:83
SELECT COUNT(@@SESSION.bind_address);
--#
-- source: suite/sys_vars/t/bind_address_basic.test:90
SELECT bind_address;
--#
-- source: suite/sys_vars/t/binlog_cache_size_basic.test:38
SET @start_value = @@global.binlog_cache_size;
--#
-- source: suite/sys_vars/t/binlog_cache_size_basic.test:57
SELECT @@global.binlog_cache_size = 32768;
--#
-- source: suite/sys_vars/t/binlog_cache_size_basic.test:142
SET @@session.binlog_cache_size = 0;
--#
-- source: suite/sys_vars/t/binlog_cache_size_basic.test:153
SELECT @@global.binlog_cache_size = VARIABLE_VALUE FROM performance_schema.global_variables WHERE VARIABLE_NAME='binlog_cache_size';
--#
-- source: suite/sys_vars/t/binlog_cache_size_basic.test:173
SELECT @@binlog_cache_size = @@global.binlog_cache_size;
--#
-- source: suite/sys_vars/t/binlog_cache_size_basic.test:181
SET binlog_cache_size = 1;
--#
-- source: suite/sys_vars/t/binlog_cache_size_basic.test:183
SET global.binlog_cache_size = 1;
--#
-- source: suite/sys_vars/t/binlog_cache_size_basic.test:185
SELECT global.binlog_cache_size;
--#
-- source: suite/sys_vars/t/binlog_cache_size_basic.test:187
SELECT binlog_cache_size;
--#
-- source: suite/sys_vars/t/binlog_cache_size_basic.test:189
SELECT @@session.binlog_cache_size;
--#
-- source: suite/sys_vars/t/binlog_checksum_basic.test:5
set @save_binlog_checksum= @@global.binlog_checksum;
--#
-- source: suite/sys_vars/t/binlog_checksum_basic.test:8
select @@global.binlog_checksum as 'must be CRC32 by default';
--#
-- source: suite/sys_vars/t/binlog_direct_non_transactional_updates_basic.test:19
SELECT @@GLOBAL.binlog_direct_non_transactional_updates;
--#
-- source: suite/sys_vars/t/binlog_direct_non_transactional_updates_basic.test:25
SET @start_value= @@global.binlog_direct_non_transactional_updates;
--#
-- source: suite/sys_vars/t/binlog_direct_non_transactional_updates_basic.test:27
SELECT COUNT(@@GLOBAL.binlog_direct_non_transactional_updates);
--#
-- source: suite/sys_vars/t/binlog_direct_non_transactional_updates_basic.test:30
SELECT COUNT(@@SESSION.binlog_direct_non_transactional_updates);
--#
-- source: suite/sys_vars/t/binlog_direct_non_transactional_updates_basic.test:40
SET @@SESSION.binlog_direct_non_transactional_updates=TRUE;
--#
-- source: suite/sys_vars/t/binlog_direct_non_transactional_updates_basic.test:41
SELECT @@SESSION.binlog_direct_non_transactional_updates;
--#
-- source: suite/sys_vars/t/binlog_direct_non_transactional_updates_basic.test:49
SELECT
IF(@@GLOBAL.binlog_direct_non_transactional_updates, "ON", "OFF") = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='binlog_direct_non_transactional_updates';
--#
-- source: suite/sys_vars/t/binlog_direct_non_transactional_updates_basic.test:60
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='binlog_direct_non_transactional_updates';
--#
-- source: suite/sys_vars/t/binlog_direct_non_transactional_updates_basic.test:73
SELECT
IF(@@SESSION.binlog_direct_non_transactional_updates, "ON", "OFF") = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='binlog_direct_non_transactional_updates';
--#
-- source: suite/sys_vars/t/binlog_direct_non_transactional_updates_basic.test:84
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='binlog_direct_non_transactional_updates';
--#
-- source: suite/sys_vars/t/binlog_direct_non_transactional_updates_basic.test:96
SELECT COUNT(@@binlog_direct_non_transactional_updates);
--#
-- source: suite/sys_vars/t/binlog_direct_non_transactional_updates_basic.test:98
SELECT COUNT(@@local.binlog_direct_non_transactional_updates);
--#
-- source: suite/sys_vars/t/binlog_encryption.test:25
SELECT COUNT(@@GLOBAL.binlog_encryption);
--#
-- source: suite/sys_vars/t/binlog_encryption.test:28
SELECT COUNT(@@SESSION.binlog_encryption);
--#
-- source: suite/sys_vars/t/binlog_encryption.test:31
SELECT VARIABLE_NAME FROM performance_schema.global_variables WHERE VARIABLE_NAME='binlog_encryption';
--#
-- source: suite/sys_vars/t/binlog_encryption.test:32
SELECT VARIABLE_NAME FROM performance_schema.session_variables WHERE VARIABLE_NAME='binlog_encryption';
--#
-- source: suite/sys_vars/t/binlog_encryption.test:93
SELECT @@global.binlog_encryption;
--#
-- source: suite/sys_vars/t/binlog_encryption.test:108
GRANT SYSTEM_VARIABLES_ADMIN ON *.* TO user1@'%';
--#
-- source: suite/sys_vars/t/binlog_encryption.test:117
GRANT BINLOG_ENCRYPTION_ADMIN ON *.* TO user1@'%';
--#
-- source: suite/sys_vars/t/binlog_encryption.test:123
REVOKE SYSTEM_VARIABLES_ADMIN ON *.* FROM user1@'%';
--#
-- source: suite/sys_vars/t/binlog_encryption.test:130
REVOKE BINLOG_ENCRYPTION_ADMIN ON *.* FROM user1@'%';
--#
-- source: suite/sys_vars/t/binlog_error_action_basic.test:19
SELECT @@GLOBAL.binlog_error_action;
--#
-- source: suite/sys_vars/t/binlog_error_action_basic.test:23
SELECT @@SESSION.binlog_error_action;
--#
-- source: suite/sys_vars/t/binlog_error_action_basic.test:25
SET @start_value= @@global.binlog_error_action;
--#
-- source: suite/sys_vars/t/binlog_error_action_basic.test:29
SHOW GLOBAL VARIABLES LIKE 'binlog_error_action';
--#
-- source: suite/sys_vars/t/binlog_error_action_basic.test:47
SELECT @@GLOBAL.binlog_error_action = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='binlog_error_action';
--#
-- source: suite/sys_vars/t/binlog_error_action_basic.test:52
SELECT COUNT(@@GLOBAL.binlog_error_action);
--#
-- source: suite/sys_vars/t/binlog_error_action_basic.test:55
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='binlog_error_action';
--#
-- source: suite/sys_vars/t/binlog_error_action_basic.test:65
SELECT COUNT(@@binlog_error_action);
--#
-- source: suite/sys_vars/t/binlog_expire_logs_auto_purge.test:87
SELECT @@global.binlog_expire_logs_auto_purge;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_auto_purge.test:103
SET @@session.binlog_expire_logs_auto_purge = 0;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_auto_purge.test:106
SELECT @@session.binlog_expire_logs_auto_purge;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_auto_purge.test:113
SELECT @@global.binlog_expire_logs_auto_purge = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='binlog_expire_logs_auto_purge';
--#
-- source: suite/sys_vars/t/binlog_expire_logs_auto_purge.test:117
SELECT @@binlog_expire_logs_auto_purge = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='binlog_expire_logs_auto_purge';
--#
-- source: suite/sys_vars/t/binlog_expire_logs_auto_purge.test:127
SELECT @@binlog_expire_logs_auto_purge = @@global.binlog_expire_logs_auto_purge;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_auto_purge.test:134
SET binlog_expire_logs_auto_purge = 1;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_auto_purge.test:135
SELECT @@binlog_expire_logs_auto_purge;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_auto_purge.test:137
SET local.binlog_expire_logs_auto_purge = 1;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_auto_purge.test:139
SELECT local.binlog_expire_logs_auto_purge;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_auto_purge.test:141
SET global.binlog_expire_logs_auto_purge = 1;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_auto_purge.test:143
SELECT global.binlog_expire_logs_auto_purge;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_auto_purge.test:145
SELECT binlog_expire_logs_auto_purge = @@global.binlog_expire_logs_auto_purge;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_seconds_basic.test:32
SET @start_value_sec = @@global.binlog_expire_logs_seconds;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_seconds_basic.test:33
SELECT @start_value_sec;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_seconds_basic.test:40
SELECT @@global.binlog_expire_logs_seconds;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_seconds_basic.test:47
SELECT @@global.binlog_expire_logs_seconds = 2592000;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_seconds_basic.test:88
SET @@session.binlog_expire_logs_seconds = 0;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_seconds_basic.test:89
SELECT @@binlog_expire_logs_seconds;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_seconds_basic.test:96
SELECT @@global.binlog_expire_logs_seconds = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='binlog_expire_logs_seconds';
--#
-- source: suite/sys_vars/t/binlog_expire_logs_seconds_basic.test:100
SELECT @@binlog_expire_logs_seconds = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='binlog_expire_logs_seconds';
--#
-- source: suite/sys_vars/t/binlog_expire_logs_seconds_basic.test:119
SELECT @@binlog_expire_logs_seconds = @@global.binlog_expire_logs_seconds;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_seconds_basic.test:126
SET binlog_expire_logs_seconds = 1;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_seconds_basic.test:129
SET local.binlog_expire_logs_seconds = 1;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_seconds_basic.test:131
SELECT local.binlog_expire_logs_seconds;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_seconds_basic.test:133
SET global.binlog_expire_logs_seconds = 1;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_seconds_basic.test:135
SELECT global.binlog_expire_logs_seconds;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_seconds_basic.test:137
SELECT binlog_expire_logs_seconds;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_seconds_basic.test:139
SELECT @@session.binlog_expire_logs_seconds;
--#
-- source: suite/sys_vars/t/binlog_format_basic.test:29
SELECT @@GLOBAL.binlog_format;
--#
-- source: suite/sys_vars/t/binlog_format_basic.test:35
SET @start_value= @@global.binlog_format;
--#
-- source: suite/sys_vars/t/binlog_format_basic.test:37
SELECT COUNT(@@GLOBAL.binlog_format);
--#
-- source: suite/sys_vars/t/binlog_format_basic.test:40
SELECT COUNT(@@SESSION.binlog_format);
--#
-- source: suite/sys_vars/t/binlog_format_basic.test:50
SET @@SESSION.binlog_format=1;
--#
-- source: suite/sys_vars/t/binlog_format_basic.test:51
SELECT @@SESSION.binlog_format;
--#
-- source: suite/sys_vars/t/binlog_format_basic.test:59
SELECT @@GLOBAL.binlog_format = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='binlog_format';
--#
-- source: suite/sys_vars/t/binlog_format_basic.test:69
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='binlog_format';
--#
-- source: suite/sys_vars/t/binlog_format_basic.test:82
SELECT @@SESSION.binlog_format = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='binlog_format';
--#
-- source: suite/sys_vars/t/binlog_format_basic.test:92
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='binlog_format';
--#
-- source: suite/sys_vars/t/binlog_format_basic.test:104
SELECT COUNT(@@binlog_format);
--#
-- source: suite/sys_vars/t/binlog_format_basic.test:106
SELECT COUNT(@@local.binlog_format);
--#
-- source: suite/sys_vars/t/binlog_group_commit_sync_delay_basic.test:13
SELECT @@GLOBAL.binlog_group_commit_sync_delay;
--#
-- source: suite/sys_vars/t/binlog_group_commit_sync_delay_basic.test:15
SELECT @@SESSION.binlog_group_commit_sync_delay;
--#
-- source: suite/sys_vars/t/binlog_group_commit_sync_delay_basic.test:18
SET @saved_value = @@global.binlog_group_commit_sync_delay;
--#
-- source: suite/sys_vars/t/binlog_group_commit_sync_no_delay_count_basic.test:13
SELECT @@GLOBAL.binlog_group_commit_sync_no_delay_count;
--#
-- source: suite/sys_vars/t/binlog_group_commit_sync_no_delay_count_basic.test:15
SELECT @@SESSION.binlog_group_commit_sync_no_delay_count;
--#
-- source: suite/sys_vars/t/binlog_group_commit_sync_no_delay_count_basic.test:18
SET @saved_value = @@global.binlog_group_commit_sync_no_delay_count;
--#
-- source: suite/sys_vars/t/binlog_gtid_simple_recovery_basic.test:4
SELECT @@GLOBAL.binlog_gtid_simple_recovery;
--#
-- source: suite/sys_vars/t/binlog_gtid_simple_recovery_basic.test:6
SELECT @@SESSION.binlog_gtid_simple_recovery;
--#
-- source: suite/sys_vars/t/binlog_gtid_simple_recovery_basic.test:7
SHOW GLOBAL VARIABLES LIKE 'binlog_gtid_simple_recovery';
--#
-- source: suite/sys_vars/t/binlog_gtid_simple_recovery_basic.test:8
SHOW SESSION VARIABLES LIKE 'binlog_gtid_simple_recovery';
--#
-- source: suite/sys_vars/t/binlog_gtid_simple_recovery_basic.test:11
SELECT * FROM performance_schema.global_variables WHERE VARIABLE_NAME='binlog_gtid_simple_recovery';
--#
-- source: suite/sys_vars/t/binlog_gtid_simple_recovery_basic.test:12
SELECT * FROM performance_schema.session_variables WHERE VARIABLE_NAME='binlog_gtid_simple_recovery';
--#
-- source: suite/sys_vars/t/binlog_gtid_simple_recovery_basic.test:21
SET SESSION binlog_gtid_simple_recovery=1;
--#
-- source: suite/sys_vars/t/binlog_max_flush_queue_time_basic.test:8
SELECT @@GLOBAL.binlog_max_flush_queue_time;
--#
-- source: suite/sys_vars/t/binlog_max_flush_queue_time_basic.test:10
SELECT @@SESSION.binlog_max_flush_queue_time;
--#
-- source: suite/sys_vars/t/binlog_max_flush_queue_time_basic.test:12
SET @saved_value = @@global.binlog_max_flush_queue_time;
--#
-- source: suite/sys_vars/t/binlog_order_commits_basic.test:37
SET @start_value = @@global.binlog_order_commits;
--#
-- source: suite/sys_vars/t/binlog_order_commits_basic.test:47
SELECT @@global.binlog_order_commits = FALSE;
--#
-- source: suite/sys_vars/t/binlog_order_commits_basic.test:56
SELECT @@global.binlog_order_commits;
--#
-- source: suite/sys_vars/t/binlog_order_commits_basic.test:97
SET @@session.binlog_order_commits = OFF;
--#
-- source: suite/sys_vars/t/binlog_order_commits_basic.test:99
SELECT @@session.binlog_order_commits;
--#
-- source: suite/sys_vars/t/binlog_order_commits_basic.test:108
SELECT IF(@@global.binlog_order_commits, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='binlog_order_commits';
--#
-- source: suite/sys_vars/t/binlog_order_commits_basic.test:141
SELECT @@binlog_order_commits = @@global.binlog_order_commits;
--#
-- source: suite/sys_vars/t/binlog_order_commits_basic.test:148
SET binlog_order_commits = ON;
--#
-- source: suite/sys_vars/t/binlog_order_commits_basic.test:150
SET local.binlog_order_commits = OFF;
--#
-- source: suite/sys_vars/t/binlog_order_commits_basic.test:152
SELECT local.binlog_order_commits;
--#
-- source: suite/sys_vars/t/binlog_order_commits_basic.test:154
SET global.binlog_order_commits = ON;
--#
-- source: suite/sys_vars/t/binlog_order_commits_basic.test:156
SELECT global.binlog_order_commits;
--#
-- source: suite/sys_vars/t/binlog_order_commits_basic.test:158
SELECT binlog_order_commits;
--#
-- source: suite/sys_vars/t/binlog_rotate_encryption_master_key_at_startup.test:18
SELECT COUNT(@@GLOBAL.binlog_rotate_encryption_master_key_at_startup);
--#
-- source: suite/sys_vars/t/binlog_rotate_encryption_master_key_at_startup.test:21
SELECT COUNT(@@SESSION.binlog_rotate_encryption_master_key_at_startup);
--#
-- source: suite/sys_vars/t/binlog_rotate_encryption_master_key_at_startup.test:24
SELECT VARIABLE_NAME FROM performance_schema.global_variables WHERE VARIABLE_NAME='binlog_rotate_encryption_master_key_at_startup';
--#
-- source: suite/sys_vars/t/binlog_rotate_encryption_master_key_at_startup.test:25
SELECT VARIABLE_NAME FROM performance_schema.session_variables WHERE VARIABLE_NAME='binlog_rotate_encryption_master_key_at_startup';
--#
-- source: suite/sys_vars/t/binlog_row_event_max_size_basic.test:29
SET @start_value = @@global.binlog_row_event_max_size;
--#
-- source: suite/sys_vars/t/binlog_row_event_max_size_basic.test:43
SET @@session.binlog_row_event_max_size = 256;
--#
-- source: suite/sys_vars/t/binlog_row_event_max_size_basic.test:49
SET @@persist_only.binlog_row_event_max_size = 256;
--#
-- source: suite/sys_vars/t/binlog_row_event_max_size_basic.test:68
SET @@persist.binlog_row_event_max_size = 256;
--#
-- source: suite/sys_vars/t/binlog_row_image_basic.test:24
SELECT @@GLOBAL.binlog_row_image;
--#
-- source: suite/sys_vars/t/binlog_row_image_basic.test:25
SELECT @@SESSION.binlog_row_image;
--#
-- source: suite/sys_vars/t/binlog_row_image_basic.test:32
SET @start_value= @@global.binlog_row_image;
--#
-- source: suite/sys_vars/t/binlog_row_image_basic.test:34
SELECT COUNT(@@GLOBAL.binlog_row_image);
--#
-- source: suite/sys_vars/t/binlog_row_image_basic.test:37
SELECT COUNT(@@SESSION.binlog_row_image);
--#
-- source: suite/sys_vars/t/binlog_row_image_basic.test:48
SET @@SESSION.binlog_row_image=0;
--#
-- source: suite/sys_vars/t/binlog_row_image_basic.test:56
SET @@SESSION.binlog_row_image=1;
--#
-- source: suite/sys_vars/t/binlog_row_image_basic.test:64
SET @@SESSION.binlog_row_image=2;
--#
-- source: suite/sys_vars/t/binlog_row_image_basic.test:74
SELECT @@GLOBAL.binlog_row_image = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='binlog_row_image';
--#
-- source: suite/sys_vars/t/binlog_row_image_basic.test:84
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='binlog_row_image';
--#
-- source: suite/sys_vars/t/binlog_row_image_basic.test:97
SELECT @@SESSION.binlog_row_image = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='binlog_row_image';
--#
-- source: suite/sys_vars/t/binlog_row_image_basic.test:107
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='binlog_row_image';
--#
-- source: suite/sys_vars/t/binlog_row_image_basic.test:119
SELECT COUNT(@@binlog_row_image);
--#
-- source: suite/sys_vars/t/binlog_row_image_basic.test:121
SELECT COUNT(@@local.binlog_row_image);
--#
-- source: suite/sys_vars/t/binlog_row_metadata_basic.test:22
SELECT @@GLOBAL.binlog_row_metadata;
--#
-- source: suite/sys_vars/t/binlog_row_metadata_basic.test:25
SELECT @@SESSION.binlog_row_metadata;
--#
-- source: suite/sys_vars/t/binlog_row_metadata_basic.test:31
SET @start_value= @@global.binlog_row_metadata;
--#
-- source: suite/sys_vars/t/binlog_row_metadata_basic.test:33
SELECT COUNT(@@GLOBAL.binlog_row_metadata);
--#
-- source: suite/sys_vars/t/binlog_row_metadata_basic.test:70
SELECT @@GLOBAL.binlog_row_metadata = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='binlog_row_metadata';
--#
-- source: suite/sys_vars/t/binlog_row_metadata_basic.test:80
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='binlog_row_metadata';
--#
-- source: suite/sys_vars/t/binlog_row_metadata_basic.test:92
SELECT @@GLOBAL.binlog_row_metadata = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME LIKE 'binlog_row_metadata';
--#
-- source: suite/sys_vars/t/binlog_row_metadata_basic.test:101
SELECT COUNT(@@binlog_row_metadata);
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:6
SET @start_binlog_row_value_options = @@global.binlog_row_value_options;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:7
SET @start_binlog_row_image = @@global.binlog_row_image;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:8
SET @start_binlog_format = @@global.binlog_format;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:11
SELECT @start_binlog_row_value_options;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:18
SET SESSION binlog_row_image = MINIMAL;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:24
SELECT @@global.binlog_row_value_options;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:26
SELECT @@binlog_row_value_options;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:27
SET @@binlog_row_value_options= PARTIAL_JSON;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:28
SELECT @@session.binlog_row_value_options;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:29
SET @@session.binlog_row_value_options = PARTIAL_JSON;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:38
SET @@session.binlog_row_value_options = PARTIAL_JSON,PARTIAL_JSON;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:42
SET @@session.binlog_row_value_options = 'PARTIAL_JSON,PARTIAL_JSON';
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:44
SET @@session.binlog_row_value_options = '';
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:46
SET @@session.binlog_row_value_options = 0;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:48
SET @@session.binlog_row_value_options = 1;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:50
SET @@session.binlog_row_value_options = DEFAULT;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:56
SET @@session.binlog_row_value_options = 2;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:60
SET @@session.binlog_row_value_options = 'invalid';
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:64
SET @@session.binlog_row_value_options = NULL;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:68
SET @@session.binlog_row_value_options = ON;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:72
SET @@session.binlog_row_value_options = OFF;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:88
SET @@binlog_row_value_options = '';
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:89
SET @@binlog_row_value_options = 'PARTIAL_JSON';
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:94
SET SESSION binlog_format = statement;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:102
SET SESSION binlog_format = mixed;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:107
SET SESSION binlog_format = 'row';
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:115
SET SESSION binlog_row_image = FULL;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:123
SET SESSION binlog_row_image = NOBLOB;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:176
SET @@persist.binlog_row_value_options = 'PARTIAL_JSON';
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:181
SET @@persist.binlog_row_value_options = '';
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:220
SET SESSION binlog_row_value_options = '';
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:229
create procedure sp1 () set @@global.binlog_row_value_options = 'PARTIAL_JSON';
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:230
create procedure sp2 () set @@session.binlog_row_value_options = 'PARTIAL_JSON';
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:231
create procedure sp3 () set @@persist.binlog_row_value_options = 'PARTIAL_JSON';
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:232
create procedure sp4 () set @@binlog_row_value_options = 'PARTIAL_JSON';
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:234
call sp1();
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:236
call sp2();
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:238
call sp3();
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:240
call sp4();
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:251
select sf1();
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:253
select sf2();
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:255
select sf3();
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:257
select sf4();
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:266
create table t4 (a int);
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:267
create trigger trig1 after insert on t1 for each row set @@global.binlog_row_value_options = 'PARTIAL_JSON';
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:268
create trigger trig2 before insert on t2 for each row set @@session.binlog_row_value_options = 'PARTIAL_JSON';
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:269
create trigger trig3 after insert on t3 for each row set @@persist.binlog_row_value_options = 'PARTIAL_JSON';
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:270
create trigger trig4 before insert on t4 for each row set @@binlog_row_value_options = 'PARTIAL_JSON';
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:284
CREATE USER user@localhost;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:301
DROP USER user@localhost;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:307
DROP FUNCTION sf2;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:308
DROP FUNCTION sf3;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:309
DROP FUNCTION sf4;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:311
DROP PROCEDURE sp2;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:312
DROP PROCEDURE sp3;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:313
DROP PROCEDURE sp4;
--#
-- source: suite/sys_vars/t/binlog_rows_query_log_events_basic.test:19
SELECT @@GLOBAL.binlog_rows_query_log_events;
--#
-- source: suite/sys_vars/t/binlog_rows_query_log_events_basic.test:25
SET @start_value= @@global.binlog_rows_query_log_events;
--#
-- source: suite/sys_vars/t/binlog_rows_query_log_events_basic.test:27
SELECT COUNT(@@GLOBAL.binlog_rows_query_log_events);
--#
-- source: suite/sys_vars/t/binlog_rows_query_log_events_basic.test:30
SELECT COUNT(@@SESSION.binlog_rows_query_log_events);
--#
-- source: suite/sys_vars/t/binlog_rows_query_log_events_basic.test:40
SET @@SESSION.binlog_rows_query_log_events=TRUE;
--#
-- source: suite/sys_vars/t/binlog_rows_query_log_events_basic.test:41
SELECT @@SESSION.binlog_rows_query_log_events;
--#
-- source: suite/sys_vars/t/binlog_rows_query_log_events_basic.test:49
SELECT
IF(@@GLOBAL.binlog_rows_query_log_events, "ON", "OFF") = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='binlog_rows_query_log_events';
--#
-- source: suite/sys_vars/t/binlog_rows_query_log_events_basic.test:60
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='binlog_rows_query_log_events';
--#
-- source: suite/sys_vars/t/binlog_rows_query_log_events_basic.test:73
SELECT
IF(@@SESSION.binlog_rows_query_log_events, "ON", "OFF") = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='binlog_rows_query_log_events';
--#
-- source: suite/sys_vars/t/binlog_rows_query_log_events_basic.test:84
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='binlog_rows_query_log_events';
--#
-- source: suite/sys_vars/t/binlog_rows_query_log_events_basic.test:96
SELECT COUNT(@@binlog_rows_query_log_events);
--#
-- source: suite/sys_vars/t/binlog_rows_query_log_events_basic.test:98
SELECT COUNT(@@local.binlog_rows_query_log_events);
--#
-- source: suite/sys_vars/t/binlog_stmt_cache_size_basic.test:38
SET @start_value = @@global.binlog_stmt_cache_size;
--#
-- source: suite/sys_vars/t/binlog_stmt_cache_size_basic.test:57
SELECT @@global.binlog_stmt_cache_size = 32768;
--#
-- source: suite/sys_vars/t/binlog_stmt_cache_size_basic.test:142
SET @@session.binlog_stmt_cache_size = 0;
--#
-- source: suite/sys_vars/t/binlog_stmt_cache_size_basic.test:153
SELECT @@global.binlog_stmt_cache_size = VARIABLE_VALUE FROM performance_schema.global_variables WHERE VARIABLE_NAME='binlog_stmt_cache_size';
--#
-- source: suite/sys_vars/t/binlog_stmt_cache_size_basic.test:173
SELECT @@binlog_stmt_cache_size = @@global.binlog_stmt_cache_size;
--#
-- source: suite/sys_vars/t/binlog_stmt_cache_size_basic.test:181
SET binlog_stmt_cache_size = 1;
--#
-- source: suite/sys_vars/t/binlog_stmt_cache_size_basic.test:183
SET global.binlog_stmt_cache_size = 1;
--#
-- source: suite/sys_vars/t/binlog_stmt_cache_size_basic.test:185
SELECT global.binlog_stmt_cache_size;
--#
-- source: suite/sys_vars/t/binlog_stmt_cache_size_basic.test:187
SELECT binlog_stmt_cache_size;
--#
-- source: suite/sys_vars/t/binlog_stmt_cache_size_basic.test:189
SELECT @@session.binlog_stmt_cache_size;
--#
-- source: suite/sys_vars/t/binlog_transaction_compression_level_zstd_basic.test:103
SELECT @@global.binlog_transaction_compression_level_zstd;
--#
-- source: suite/sys_vars/t/binlog_transaction_compression_level_zstd_basic.test:105
SET SESSION binlog_transaction_compression_level_zstd = 0;
--#
-- source: suite/sys_vars/t/binlog_transaction_compression_level_zstd_basic.test:106
SELECT @@session.binlog_transaction_compression_level_zstd;
--#
-- source: suite/sys_vars/t/binlog_transaction_compression_level_zstd_basic.test:112
SET SESSION binlog_transaction_compression_level_zstd = 23;
--#
-- source: suite/sys_vars/t/binlog_transaction_compression_level_zstd_basic.test:143
SET SESSION binlog_transaction_compression_level_zstd=11;
--#
-- source: suite/sys_vars/t/binlog_transaction_dependency_h_size_basic.test:22
SET @save_binlog_transaction_dependency_history_size= @@global.binlog_transaction_dependency_history_size;
--#
-- source: suite/sys_vars/t/binlog_transaction_dependency_h_size_basic.test:27
SELECT COUNT(@@GLOBAL.binlog_transaction_dependency_history_size);
--#
-- source: suite/sys_vars/t/binlog_transaction_dependency_h_size_basic.test:30
SELECT COUNT(@@SESSION.binlog_transaction_dependency_history_size);
--#
-- source: suite/sys_vars/t/binlog_transaction_dependency_h_size_basic.test:33
SELECT VARIABLE_NAME FROM performance_schema.global_variables WHERE VARIABLE_NAME='binlog_transaction_dependency_history_size';
--#
-- source: suite/sys_vars/t/binlog_transaction_dependency_h_size_basic.test:34
SELECT VARIABLE_NAME FROM performance_schema.session_variables WHERE variable_name='binlog_transaction_dependency_history_size';
--#
-- source: suite/sys_vars/t/binlog_transaction_dependency_h_size_basic.test:72
SELECT @@GLOBAL.binlog_transaction_dependency_history_size;
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:24
SET @start_global_value = @@global.block_encryption_mode;
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:26
SET @start_session_value = @@session.block_encryption_mode;
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:50
SELECT @@global.block_encryption_mode = 'aes-128-ecb';
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:51
SET @@session.block_encryption_mode = @start_session_value;
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:52
SELECT @@session.block_encryption_mode = 'aes-128-ecb';
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:113
SET @@session.block_encryption_mode = 0;
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:116
SET @@session.block_encryption_mode = -1024;
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:119
SET @@session.block_encryption_mode = 65536;
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:122
SET @@session.block_encryption_mode = 4294967295;
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:125
SET @@session.block_encryption_mode = 65535.4;
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:128
SET @@session.block_encryption_mode = ON;
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:131
SET @@session.block_encryption_mode = OFF;
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:134
SET @@session.block_encryption_mode = test;
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:137
SET @@session.block_encryption_mode = 'des-128-ecb';
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:148
SELECT @@global.block_encryption_mode = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='block_encryption_mode';
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:160
SELECT @@session.block_encryption_mode = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='block_encryption_mode';
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:184
SELECT @@block_encryption_mode = @@global.block_encryption_mode;
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:193
SET @@block_encryption_mode = 'aes-192-cbc';
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:194
SELECT @@block_encryption_mode = @@local.block_encryption_mode;
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:195
SELECT @@local.block_encryption_mode = @@session.block_encryption_mode;
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:203
SET block_encryption_mode = 'aes-128-cbc';
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:206
SELECT local.block_encryption_mode;
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:208
SELECT session.block_encryption_mode;
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:210
SELECT block_encryption_mode = @@session.block_encryption_mode;
--#
-- source: suite/sys_vars/t/build_id_basic.test:4
SELECT COUNT(@@GLOBAL.build_id);
--#
-- source: suite/sys_vars/t/build_id_basic.test:12
SELECT @@GLOBAL.build_id = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='build_id';
--#
-- source: suite/sys_vars/t/build_id_basic.test:20
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='build_id';
--#
-- source: suite/sys_vars/t/build_id_basic.test:25
SELECT @@build_id = @@GLOBAL.datadir;
--#
-- source: suite/sys_vars/t/build_id_basic.test:27
SELECT COUNT(@@build_id);
--#
-- source: suite/sys_vars/t/build_id_basic.test:30
SELECT COUNT(@@local.build_id);
--#
-- source: suite/sys_vars/t/build_id_basic.test:33
SELECT COUNT(@@SESSION.build_id);
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:40
SET @start_global_value = @@global.bulk_insert_buffer_size;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:42
SET @start_session_value = @@session.bulk_insert_buffer_size;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:52
SELECT @@global.bulk_insert_buffer_size;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:54
SET @@session.bulk_insert_buffer_size = 200;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:55
SET @@session.bulk_insert_buffer_size = DEFAULT;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:56
SELECT @@session.bulk_insert_buffer_size;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:65
SELECT @@global.bulk_insert_buffer_size = 8388608;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:67
SET @@session.bulk_insert_buffer_size = @start_session_value;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:68
SELECT @@session.bulk_insert_buffer_size = 8388608;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:107
SET @@session.bulk_insert_buffer_size = 0;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:109
SET @@session.bulk_insert_buffer_size = 1;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:111
SET @@session.bulk_insert_buffer_size = 4294967295;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:113
SET @@session.bulk_insert_buffer_size = 429496;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:120
SET @@session.bulk_insert_buffer_size = 18446744073709551615;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:162
SET @@session.bulk_insert_buffer_size = -2;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:166
SET @@session.bulk_insert_buffer_size = test;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:168
SET @@session.bulk_insert_buffer_size = 429496.10;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:172
SET @@session.bulk_insert_buffer_size = 4294967296;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:175
SET @@session.bulk_insert_buffer_size = 42949672950;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:182
SET @@session.bulk_insert_buffer_size = 18446744073709551616;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:192
SELECT @@global.bulk_insert_buffer_size = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='bulk_insert_buffer_size';
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:203
SELECT @@session.bulk_insert_buffer_size = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='bulk_insert_buffer_size';
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:219
SET @@session.bulk_insert_buffer_size = TRUE;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:221
SET @@session.bulk_insert_buffer_size = FALSE;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:231
SET @@bulk_insert_buffer_size = 100;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:232
SELECT @@bulk_insert_buffer_size = @@local.bulk_insert_buffer_size;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:233
SELECT @@local.bulk_insert_buffer_size = @@session.bulk_insert_buffer_size;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:241
SET bulk_insert_buffer_size = 1;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:242
SELECT @@bulk_insert_buffer_size;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:244
SET local.bulk_insert_buffer_size = 1;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:246
SELECT local.bulk_insert_buffer_size;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:248
SET session.bulk_insert_buffer_size = 1;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:250
SELECT session.bulk_insert_buffer_size;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:252
SELECT bulk_insert_buffer_size = @@session.bulk_insert_buffer_size;
--#
-- source: suite/sys_vars/t/caching_sha2_password_digest_rounds_basic.test:10
CREATE USER wl_14281_default@localhost IDENTIFIED WITH caching_sha2_password BY 'WL_14281_PASSWORD';
--#
-- source: suite/sys_vars/t/caching_sha2_password_digest_rounds_basic.test:11
SELECT SUBSTRING(authentication_string, 4,3) AS length FROM mysql.user WHERE user='wl_14281_default';
--#
-- source: suite/sys_vars/t/caching_sha2_password_digest_rounds_basic.test:22
CREATE USER wl_14281_5000@localhost IDENTIFIED WITH caching_sha2_password BY 'WL_14281_PASSWORD';
--#
-- source: suite/sys_vars/t/caching_sha2_password_digest_rounds_basic.test:23
SELECT SUBSTRING(authentication_string, 4,3) AS length FROM mysql.user WHERE user='wl_14281_5000';
--#
-- source: suite/sys_vars/t/caching_sha2_password_digest_rounds_basic.test:63
CREATE USER wl_14281_xl@localhost IDENTIFIED WITH caching_sha2_password BY 'WL_14281_PASSWORD';
--#
-- source: suite/sys_vars/t/caching_sha2_password_digest_rounds_basic.test:64
SELECT SUBSTRING(authentication_string, 4,3) AS length FROM mysql.user WHERE user='wl_14281_xl';
--#
-- source: suite/sys_vars/t/caching_sha2_password_digest_rounds_basic.test:108
DROP USER wl_14281_5000@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_digest_rounds_basic.test:110
DROP USER wl_14281_default@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_digest_rounds_basic.test:111
DROP USER wl_14281_xl@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_enforce_storage_format_basic.test:12
SELECT @@global.caching_sha2_password_enforce_storage_format;
--#
-- source: suite/sys_vars/t/caching_sha2_password_enforce_storage_format_basic.test:26
SET caching_sha2_password_enforce_storage_format = 1;
--#
-- source: suite/sys_vars/t/caching_sha2_password_enforce_storage_format_basic.test:28
SET caching_sha2_password_enforce_storage_format = 0;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_basic.test:34
SET @start_value = @@global.caching_sha2_password_proxy_users;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_basic.test:45
SELECT @@global.caching_sha2_password_proxy_users;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_basic.test:52
SELECT @@global.caching_sha2_password_proxy_users = 0;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_basic.test:110
SET @@session.caching_sha2_password_proxy_users = 0;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_basic.test:111
SELECT @@caching_sha2_password_proxy_users;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_basic.test:118
SELECT IF(@@global.caching_sha2_password_proxy_users, "ON", "OFF") = VARIABLE_VALUE
  FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='caching_sha2_password_proxy_users';
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_basic.test:122
SELECT IF(@@caching_sha2_password_proxy_users, "ON", "OFF") = VARIABLE_VALUE
  FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='caching_sha2_password_proxy_users';
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_basic.test:132
SELECT @@caching_sha2_password_proxy_users = @@global.caching_sha2_password_proxy_users;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_basic.test:141
SET caching_sha2_password_proxy_users = 1;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_basic.test:144
SET local.caching_sha2_password_proxy_users = 1;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_basic.test:146
SELECT local.caching_sha2_password_proxy_users;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_basic.test:148
SET global.caching_sha2_password_proxy_users = 1;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_basic.test:150
SELECT global.caching_sha2_password_proxy_users;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_basic.test:152
SELECT caching_sha2_password_proxy_users;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_basic.test:154
SELECT @@session.caching_sha2_password_proxy_users;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_cmdl.test:26
CALL mtr.add_suppression("option 'caching-sha2-password-proxy-users': boolean value '-1' was not recognized. Set to OFF.");
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_cmdl.test:31
CALL mtr.add_suppression("option 'caching-sha2-password-proxy-users': boolean value '43698' was not recognized. Set to OFF.");
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_cmdl.test:36
CALL mtr.add_suppression("option 'caching-sha2-password-proxy-users': boolean value 'TEST' was not recognized. Set to OFF.");
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_cmdl.test:42
CALL mtr.add_suppression("option 'caching-sha2-password-proxy-users': boolean value ''test'' was not recognized. Set to OFF.");
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_cmdl.test:48
CALL mtr.add_suppression("option 'caching-sha2-password-proxy-users': boolean value '' was not recognized. Set to OFF.");
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:25
SET @default_caching_sha2_password_proxy_users = @@global.caching_sha2_password_proxy_users;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:26
SET @default_check_proxy_users = @@global.check_proxy_users;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:41
CREATE USER sameea;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:68
CREATE USER ''@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:70
CREATE USER proxy_base@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:71
GRANT ALTER ON *.* TO proxy_base@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:73
CREATE USER proxy_caching_sha2@localhost IDENTIFIED WITH caching_sha2_password;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:74
GRANT CREATE ON *.* TO proxy_base@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:75
GRANT PROXY ON proxy_base@localhost TO proxy_caching_sha2@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:78
CREATE USER proxy_none@localhost IDENTIFIED WITH caching_sha2_password;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:79
GRANT PROXY ON proxy_blah@localhost TO proxy_none@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:82
CREATE USER proxy_base_multi@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:83
GRANT SELECT ON *.* TO proxy_base_multi@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:85
CREATE USER proxy_caching_sha2_1@localhost IDENTIFIED WITH caching_sha2_password;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:86
GRANT DELETE ON *.* TO proxy_caching_sha2_1@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:87
CREATE USER proxy_caching_sha2_2@localhost IDENTIFIED WITH caching_sha2_password;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:88
GRANT INSERT,DELETE ON *.* TO proxy_caching_sha2_2@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:89
CREATE USER proxy_caching_sha2_3@localhost IDENTIFIED WITH caching_sha2_password;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:90
GRANT SELECT,DELETE ON *.* TO proxy_caching_sha2_3@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:91
GRANT PROXY ON proxy_base_multi@localhost TO proxy_caching_sha2_1@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:92
GRANT PROXY ON proxy_base_multi@localhost TO proxy_caching_sha2_2@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:93
GRANT PROXY ON proxy_base_multi@localhost TO proxy_caching_sha2_3@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:96
CREATE USER proxy_caching_sha2_4@localhost IDENTIFIED WITH caching_sha2_password;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:97
CREATE USER proxy_caching_sha2_41@localhost IDENTIFIED WITH caching_sha2_password;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:98
GRANT PROXY ON proxy_base@localhost TO proxy_caching_sha2_4@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:99
GRANT PROXY ON proxy_base_multi@localhost TO proxy_caching_sha2_4@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:100
GRANT INSERT ON *.* TO proxy_caching_sha2_4@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:101
GRANT PROXY ON proxy_caching_sha2_4@localhost TO proxy_caching_sha2_41@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:102
GRANT UPDATE ON *.* TO proxy_caching_sha2_41@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:112
SELECT CURRENT_USER(), USER(), @@session.proxy_user;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:117
ALTER USER 'proxy_caching_sha2'@'localhost' IDENTIFIED BY 'testpw';
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:124
ALTER USER 'proxy_caching_sha2'@'localhost' IDENTIFIED BY '';
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:210
GRANT PROXY ON ''@localhost TO proxy_caching_sha2_1@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:213
SELECT @@session.proxy_user IS NOT NULL;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:218
REVOKE PROXY ON ''@localhost FROM proxy_caching_sha2_1@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:279
SELECT CURRENT_USER() IN ('proxy_base@localhost','proxy_base_multi@localhost');
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:280
SELECT USER(), @@session.proxy_user;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:286
SELECT CURRENT_USER() IN ('proxy_caching_sha2_4@localhost');
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:320
DROP USER proxy_base@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:321
DROP USER proxy_base_multi@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:322
DROP USER proxy_caching_sha2@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:323
DROP USER proxy_none@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:324
DROP USER proxy_caching_sha2_1@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:325
DROP USER proxy_caching_sha2_2@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:326
DROP USER proxy_caching_sha2_3@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:327
DROP USER proxy_caching_sha2_4@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:328
DROP USER proxy_caching_sha2_41@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:329
DROP USER sameea;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_log.test:52
GRANT CREATE ON *.* TO proxy_caching_sha2@localhost;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_log.test:99
SELECT count(argument) FROM test_log
       WHERE argument LIKE '%proxy_caching_sha2@localhost on test%';
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_log.test:101
SELECT count(argument) FROM test_log
        WHERE argument LIKE '%proxy_caching_sha2@localhost as proxy_base on test%';
--#
-- source: suite/sys_vars/t/caching_sha2_password_storage_format_basic.test:8
SELECT @@global.caching_sha2_password_storage_format;
--#
-- source: suite/sys_vars/t/caching_sha2_password_storage_format_basic.test:9
CREATE USER foo IDENTIFIED WITH caching_sha2_password BY 'abcd';
--#
-- source: suite/sys_vars/t/caching_sha2_password_storage_format_basic.test:10
SELECT SUBSTRING(authentication_string, 1, 3) AS length FROM mysql.user WHERE user='foo';
--#
-- source: suite/sys_vars/t/caching_sha2_password_storage_format_basic.test:50
SET caching_sha2_password_storage_format="PBKDF2_SHA512";
--#
-- source: suite/sys_vars/t/caching_sha2_password_storage_format_basic.test:52
SET caching_sha2_password_storage_format="CRYPT5";
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:33
SET @global_start_value = @@global.character_set_client;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:36
SET @session_start_value = @@character_set_client;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:37
SELECT @session_start_value;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:39
SET @session_start_value = @@local.character_set_client;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:42
SET @session_start_value = @@session.character_set_client;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:51
SELECT character_set_client;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:53
SET character_set_client=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:54
SELECT @@session.character_set_client;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:57
SET global.character_set_client=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:59
SET session character_set_client=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:62
SELECT session character_set_client;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:66
SELECT global character_set_client;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:72
SET @@character_set_client = latin5;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:73
SET @@character_set_client = DEFAULT;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:74
SELECT @@character_set_client AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:78
SELECT @@global.character_set_client;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:84
SET @@session.character_set_client = utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:88
SELECT @@session.character_set_client AS res_is_utf8;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:90
SET @@session.character_set_client = latin5;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:92
SELECT @@global.character_set_client AS res_is_latin2;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:94
SELECT @@global.character_set_client=@@session.character_set_client 
AS res_is_false;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:102
SELECT @@character_set_client = @@session.character_set_client AS res;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:103
SELECT @@character_set_client = @@local.character_set_client AS res;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:110
SET @@character_set_client = utf8mb3 + latin2;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:116
SET @@character_set_client = big5;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:117
SELECT @@character_set_client;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:118
SET @@character_set_client = dec8;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:120
SET @@character_set_client = cp850;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:122
SET @@character_set_client = hp8;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:124
SET @@character_set_client = koi8r;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:126
SET @@character_set_client = latin1;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:128
SET @@character_set_client = latin2;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:130
SET @@character_set_client = swe7;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:132
SET @@character_set_client = ascii;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:134
SET @@character_set_client = ujis;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:136
SET @@character_set_client = sjis;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:138
SET @@character_set_client = hebrew;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:140
SET @@character_set_client = tis620;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:142
SET @@character_set_client = euckr;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:144
SET @@character_set_client = koi8u;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:146
SET @@character_set_client = gb2312;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:148
SET @@character_set_client = greek;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:150
SET @@character_set_client = cp1250;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:152
SET @@character_set_client = gbk;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:156
SET @@character_set_client = armscii8;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:158
SET @@character_set_client = utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:160
SET @@character_set_client = utf8mb4;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:164
SET @@character_set_client = ucs2;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:166
SET @@character_set_client = utf16;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:168
SET @@character_set_client = utf32;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:170
SET @@character_set_client = cp866;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:172
SET @@character_set_client = keybcs2;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:174
SET @@character_set_client = macce;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:176
SET @@character_set_client = macroman;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:178
SET @@character_set_client = cp852;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:180
SET @@character_set_client = latin7;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:182
SET @@character_set_client = cp1251;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:184
SET @@character_set_client = cp1256;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:186
SET @@character_set_client = cp1257;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:190
SET @@character_set_client = geostd8;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:192
SET @@character_set_client = cp932;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:194
SET @@character_set_client = eucjpms;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:222
SET @@character_set_client = 1;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:224
SET @@character_set_client = 2;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:226
SET @@character_set_client = 3;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:228
SET @@character_set_client = 36;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:230
SET @@character_set_client = 99;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:234
SET @@character_set_client = 100;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:251
SET @total_charset = (SELECT count(*) FROM INFORMATION_SCHEMA.CHARACTER_SETS);
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:252
SELECT @total_charset;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:259
SET @@character_set_client = abc;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:261
SET @@character_set_client = 1utf8;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:263
SET @@character_set_client = 0;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:265
SET @@character_set_client = 1.1;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:267
SET @@character_set_client = -1;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:269
SET @@character_set_client = '';
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:271
SET @@character_set_client = 'utf';
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:272
SET @@character_set_client = true;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:273
SELECT @@character_set_client AS res_with_true;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:275
SET @@character_set_client = ON;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:277
SET @@character_set_client = repeat('e', 256);
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:279
SET @@character_set_client = repeat('e', 1024);
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:313
SELECT @@global.character_set_client =
 (SELECT VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='character_set_client') AS res;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:330
SELECT @@character_set_client =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='character_set_client') AS res;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:333
SELECT @@local.character_set_client =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='character_set_client') AS res;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:336
SELECT @@session.character_set_client =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='character_set_client') AS res;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:346
SET @@session.character_set_client = @session_start_value;
--#
-- source: suite/sys_vars/t/character_set_client_func.test:28
SET @global_character_set_client = @@global.character_set_client;
--#
-- source: suite/sys_vars/t/character_set_client_func.test:29
SET @session_character_set_client = @@session.character_set_client;
--#
-- source: suite/sys_vars/t/character_set_client_func.test:55
CREATE TABLE t1(a CHAR(3) character set utf8mb3);
--#
-- source: suite/sys_vars/t/character_set_client_func.test:61
SET @@session.character_set_client = latin1;
--#
-- source: suite/sys_vars/t/character_set_client_func.test:63
SELECT hex(a),CHAR_LENGTH(a) FROM t1;
--#
-- source: suite/sys_vars/t/character_set_client_func.test:78
SET @@session.character_set_client = @session_character_set_client;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:34
SET @global_start_value = @@global.character_set_connection;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:37
SET @session_start_value = @@character_set_connection;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:40
SET @session_start_value = @@local.character_set_connection;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:43
SET @session_start_value = @@session.character_set_connection;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:52
SELECT character_set_connection;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:55
SELECT @@session.character_set_connection;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:58
SET global.character_set_connection=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:60
SET session character_set_connection=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:63
SELECT session character_set_connection;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:67
SELECT global character_set_connection;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:73
SET @@character_set_connection = latin5;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:74
SET @@character_set_connection = DEFAULT;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:75
SELECT @@character_set_connection AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:79
SELECT @@global.character_set_connection;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:85
SET @@session.character_set_connection = utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:89
SELECT @@session.character_set_connection AS res_is_utf8;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:91
SET @@session.character_set_connection = latin5;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:93
SELECT @@global.character_set_connection AS res_is_latin2;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:95
SELECT @@global.character_set_connection=@@session.character_set_connection 
AS res_is_false;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:103
SELECT @@character_set_connection = @@session.character_set_connection AS res;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:104
SELECT @@character_set_connection = @@local.character_set_connection AS res;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:111
SET @@character_set_connection = utf8mb3 + latin2;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:137
SET @@character_set_connection = utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:138
SELECT @@character_set_connection;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:149
SET @@character_set_connection = 1;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:151
SET @@character_set_connection = 2;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:153
SET @@character_set_connection = 3;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:155
SET @@character_set_connection = 36;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:157
SET @@character_set_connection = 99;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:161
SET @@character_set_connection = 100;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:186
SET @@character_set_connection = abc;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:188
SET @@character_set_connection = 1utf8;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:190
SET @@character_set_connection = 0;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:192
SET @@character_set_connection = 1.1;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:194
SET @@character_set_connection = -1;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:196
SET @@character_set_connection = 'utf8mb3 ';
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:199
SET @@character_set_connection = true;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:200
SELECT @@character_set_connection AS res_with_true;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:202
SET @@character_set_connection = ON;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:204
SET @@character_set_connection = repeat('e', 256);
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:206
SET @@character_set_connection = repeat('e', 1024);
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:241
SELECT @@global.character_set_connection =
 (SELECT VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='character_set_connection') AS res;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:258
SELECT @@character_set_connection =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='character_set_connection') AS res;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:261
SELECT @@local.character_set_connection =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='character_set_connection') AS res;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:264
SELECT @@session.character_set_connection =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='character_set_connection') AS res;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:274
SET @@session.character_set_connection = @session_start_value;
--#
-- source: suite/sys_vars/t/character_set_connection_func.test:28
SET @global_character_set_connection = @@global.character_set_connection;
--#
-- source: suite/sys_vars/t/character_set_connection_func.test:29
SET @session_character_set_connection = @@session.character_set_connection;
--#
-- source: suite/sys_vars/t/character_set_connection_func.test:31
SET @session_character_set_results = @@session.character_set_results;
--#
-- source: suite/sys_vars/t/character_set_connection_func.test:54
CREATE TABLE t1(b CHAR(40) CHARACTER SET utf8mb3);
--#
-- source: suite/sys_vars/t/character_set_connection_func.test:60
SET @@session.character_set_results = utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_connection_func.test:62
SET @@session.character_set_connection = latin1;
--#
-- source: suite/sys_vars/t/character_set_connection_func.test:70
SET @@session.character_set_connection = ascii;
--#
-- source: suite/sys_vars/t/character_set_connection_func.test:80
SET @@session.character_set_results = latin1;
--#
-- source: suite/sys_vars/t/character_set_connection_func.test:96
SET @@session.character_set_connection = @session_character_set_connection;
--#
-- source: suite/sys_vars/t/character_set_connection_func.test:98
SET @@session.character_set_results = @session_character_set_results;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:33
SET @global_start_value = @@global.character_set_database;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:36
SET @session_start_value = @@character_set_database;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:39
SET @session_start_value = @@local.character_set_database;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:42
SET @session_start_value = @@session.character_set_database;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:51
SELECT character_set_database;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:53
SET character_set_database=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:54
SELECT @@session.character_set_database;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:57
SET global.character_set_database=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:59
SET session character_set_database=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:62
SELECT session character_set_database;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:66
SELECT global character_set_database;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:72
SET @@character_set_database = latin5;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:73
SET @@character_set_database = DEFAULT;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:74
SELECT @@character_set_database AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:78
SELECT @@global.character_set_database;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:84
SET @@session.character_set_database = utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:88
SELECT @@session.character_set_database AS res_is_utf8;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:90
SET @@session.character_set_database = latin5;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:92
SELECT @@global.character_set_database AS res_is_latin2;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:94
SELECT @@global.character_set_database=@@session.character_set_database
AS res_is_false;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:102
SELECT @@character_set_database = @@session.character_set_database AS res;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:103
SELECT @@character_set_database = @@local.character_set_database AS res;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:110
SET @@character_set_database = utf8mb3 + latin2;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:135
SET @@character_set_database = utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:136
SELECT @@character_set_database;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:147
SET @@character_set_database = 1;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:149
SET @@character_set_database = 2;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:151
SET @@character_set_database = 3;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:153
SET @@character_set_database = 36;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:155
SET @@character_set_database = 99;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:159
SET @@character_set_database = 100;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:185
SET @@character_set_database = "grek";
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:187
SET @@character_set_database = utf 8;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:189
SET @@character_set_database = 0;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:191
SET @@character_set_database = 1.1;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:193
SET @@character_set_database = -1;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:195
SET @@character_set_database = '';
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:197
SET @@character_set_database = 'latin 2';
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:198
SET @@character_set_database = true;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:199
SELECT @@character_set_database AS res_with_true;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:202
SET @@character_set_database = ON;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:204
SET @@character_set_database = repeat('e', 256);
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:206
SET @@character_set_database = repeat('e', 1024);
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:241
SELECT @@global.character_set_database =
 (SELECT VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='character_set_database') AS res;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:258
SELECT @@character_set_database =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='character_set_database') AS res;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:261
SELECT @@local.character_set_database =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='character_set_database') AS res;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:264
SELECT @@session.character_set_database =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='character_set_database') AS res;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:274
SET @@session.character_set_database = @session_start_value;
--#
-- source: suite/sys_vars/t/character_set_database_func.test:27
SET @global_character_set_database = @@global.character_set_database;
--#
-- source: suite/sys_vars/t/character_set_database_func.test:28
SET @session_character_set_database = @@session.character_set_database;
--#
-- source: suite/sys_vars/t/character_set_database_func.test:29
SET @session_character_set_server = @@session.character_set_server;
--#
-- source: suite/sys_vars/t/character_set_database_func.test:30
SET @global_character_set_server = @@global.character_set_server;
--#
-- source: suite/sys_vars/t/character_set_database_func.test:57
SET @@session.character_set_server = utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_database_func.test:65
CREATE TABLE t1(a INT, b VARCHAR(40));
--#
-- source: suite/sys_vars/t/character_set_database_func.test:73
CREATE DATABASE db1 CHARACTER SET ascii;
--#
-- source: suite/sys_vars/t/character_set_database_func.test:87
CREATE DATABASE csdb CHARACTER SET = utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_database_func.test:88
USE csdb;
--#
-- source: suite/sys_vars/t/character_set_database_func.test:89
DROP DATABASE csdb;
--#
-- source: suite/sys_vars/t/character_set_database_func.test:98
SET @@session.character_set_database = @session_character_set_database;
--#
-- source: suite/sys_vars/t/character_set_database_func.test:99
SET @@session.character_set_server = @session_character_set_server;
--#
-- source: suite/sys_vars/t/character_set_database_func_myisam.test:61
CREATE TABLE t1 (a CHAR(4) CHARACTER SET utf8mb3) ENGINE=MyISAM CHARACTER SET utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_database_func_myisam.test:64
SET @@session.character_set_database = latin1;
--#
-- source: suite/sys_vars/t/character_set_database_func_myisam.test:67
SELECT count(*) FROM t1 WHERE CHAR_LENGTH(a)>1;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:34
SET @global_start_value = @@global.character_set_filesystem;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:37
SET @session_start_value = @@character_set_filesystem;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:40
SET @session_start_value = @@local.character_set_filesystem;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:43
SET @session_start_value = @@session.character_set_filesystem;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:52
SELECT character_set_filesystem;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:54
SET character_set_filesystem=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:55
SELECT @@session.character_set_filesystem;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:58
SET global.character_set_filesystem=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:60
SET session character_set_filesystem=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:63
SELECT session character_set_filesystem;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:67
SELECT global character_set_filesystem;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:73
SET @@character_set_filesystem = latin5;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:74
SET @@character_set_filesystem = DEFAULT;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:75
SELECT @@character_set_filesystem AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:79
SELECT @@global.character_set_filesystem AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:85
SET @@session.character_set_filesystem = utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:88
SELECT @@global.character_set_filesystem;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:89
SELECT @@session.character_set_filesystem AS res_is_utf8;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:91
SET @@session.character_set_filesystem = latin5;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:93
SELECT @@global.character_set_filesystem AS res_is_latin2;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:95
SELECT @@global.character_set_filesystem=
 @@session.character_set_filesystem AS res_is_false;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:102
SELECT @@character_set_filesystem = @@session.character_set_filesystem AS res;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:103
SELECT @@character_set_filesystem = @@local.character_set_filesystem AS res;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:110
SET @@character_set_filesystem = utf8mb3 + latin2;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:135
SET @@character_set_filesystem = utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:136
SELECT @@character_set_filesystem;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:146
SET @@character_set_filesystem = 1;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:148
SET @@character_set_filesystem = 2;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:150
SET @@character_set_filesystem = 3;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:152
SET @@character_set_filesystem = 36;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:154
SET @@character_set_filesystem = 99;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:158
SET @@character_set_filesystem = 100;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:168
SET @@character_set_filesystem = abc;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:170
SET @@character_set_filesystem = 1utf8;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:172
SET @@character_set_filesystem = 0;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:174
SET @@character_set_filesystem = 1.1;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:176
SET @@character_set_filesystem = -1;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:178
SET @@character_set_filesystem = '';
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:180
SET @@character_set_filesystem = 'utf';
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:181
SET @@character_set_filesystem = true;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:182
SELECT @@character_set_filesystem AS res_with_true;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:185
SET @@character_set_filesystem = ON;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:215
SELECT @@global.character_set_filesystem =
 (SELECT VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='character_set_filesystem') AS res;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:232
SELECT @@character_set_filesystem =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='character_set_filesystem') AS res;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:235
SELECT @@local.character_set_filesystem =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='character_set_filesystem') AS res;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:238
SELECT @@session.character_set_filesystem =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='character_set_filesystem') AS res;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:248
SET @@session.character_set_filesystem = @session_start_value;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:33
SET @global_start_value = @@global.character_set_results;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:36
SET @session_start_value = @@character_set_results;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:39
SET @session_start_value = @@local.character_set_results;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:42
SET @session_start_value = @@session.character_set_results;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:51
SELECT character_set_results;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:53
SET character_set_results=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:54
SELECT @@session.character_set_results;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:57
SET global.character_set_results=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:59
SET session character_set_results=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:62
SELECT session character_set_results;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:66
SELECT global character_set_results;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:72
SET @@character_set_results = latin5;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:73
SET @@character_set_results = DEFAULT;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:74
SELECT @@character_set_results AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:78
SELECT @@global.character_set_results;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:88
SELECT @@session.character_set_results AS res_is_utf8;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:90
SET @@session.character_set_results = latin5;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:92
SELECT @@global.character_set_results AS res_is_latin2;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:94
SELECT @@global.character_set_results=@@session.character_set_results 
AS res_is_false;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:102
SELECT @@character_set_results = @@session.character_set_results AS res;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:103
SELECT @@character_set_results = @@local.character_set_results AS res;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:110
SET @@character_set_results = utf8mb3 + latin2;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:135
SET @@character_set_results = utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:147
SET @@character_set_results = 1;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:149
SET @@character_set_results = 2;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:151
SET @@character_set_results = 3;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:153
SET @@character_set_results = 36;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:155
SET @@character_set_results = 99;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:159
SET @@character_set_results = 100;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:185
SET @@character_set_results = abc;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:187
SET @@character_set_results = 1utf8;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:189
SET @@character_set_results = 0;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:191
SET @@character_set_results = .1;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:193
SET @@character_set_results = -1;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:195
SET @@character_set_results = "";
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:197
SET @@character_set_results = 'utf';
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:198
SET @@character_set_results = true;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:199
SELECT @@character_set_results AS res_with_true;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:202
SET @@character_set_results = ON;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:204
SET @@character_set_results = repeat('e', 256);
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:206
SET @@character_set_results = repeat('e', 1024);
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:241
SELECT @@global.character_set_results =
 (SELECT VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='character_set_results') AS res;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:258
SELECT @@character_set_results =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='character_set_results') AS res;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:261
SELECT @@local.character_set_results =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='character_set_results') AS res;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:264
SELECT @@session.character_set_results =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='character_set_results') AS res;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:274
SET @@session.character_set_results = @session_start_value;
--#
-- source: suite/sys_vars/t/character_set_results_func.test:28
SET @global_character_set_results = @@global.character_set_results;
--#
-- source: suite/sys_vars/t/character_set_results_func.test:56
CREATE TABLE t1(b CHAR(40) character set utf8mb3);
--#
-- source: suite/sys_vars/t/character_set_results_func.test:63
SET @@session.character_set_results = greek;
--#
-- source: suite/sys_vars/t/character_set_results_func.test:70
SET @@session.character_set_results = ascii;
--#
-- source: suite/sys_vars/t/character_set_results_func.test:76
SET @@session.character_set_results = NULL;
--#
-- source: suite/sys_vars/t/character_set_results_func.test:86
SELECT b, CHAR_LENGTH(b) FROM t1;
--#
-- source: suite/sys_vars/t/character_set_results_func.test:91
SET @@session.character_set_results = koi8r;
--#
-- source: suite/sys_vars/t/character_set_results_func.test:94
SET @@session.character_set_results = cp1250;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:34
SET @global_start_value = @@global.character_set_server;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:37
SET @session_start_value = @@character_set_server;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:40
SET @session_start_value = @@local.character_set_server;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:43
SET @session_start_value = @@session.character_set_server;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:52
SELECT character_set_server;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:54
SET character_set_server=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:55
SELECT @@session.character_set_server;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:58
SET global.character_set_server=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:60
SET session character_set_server=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:63
SELECT session character_set_server;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:67
SELECT global character_set_server;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:70
SET @@character_set_server = null;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:76
SET @@character_set_server = latin5;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:77
SET @@character_set_server = DEFAULT;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:78
SELECT @@character_set_server AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:82
SELECT @@global.character_set_server;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:92
SELECT @@session.character_set_server AS res_is_utf8;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:94
SET @@session.character_set_server = latin5;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:96
SELECT @@global.character_set_server AS res_is_latin2;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:98
SELECT @@global.character_set_server=@@session.character_set_server
AS res_is_false;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:106
SELECT @@character_set_server = @@session.character_set_server AS res;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:107
SELECT @@character_set_server = @@local.character_set_server AS res;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:114
SET @@character_set_server = utf8mb3 + latin2;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:140
SET @@character_set_server = utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:141
SELECT @@character_set_server;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:152
SET @@character_set_server = 1;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:154
SET @@character_set_server = 2;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:156
SET @@character_set_server = 3;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:158
SET @@character_set_server = 36;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:160
SET @@character_set_server = 99;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:164
SET @@character_set_server = 100;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:183
SET @@character_set_server = abc;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:185
SET @@character_set_server = 1utf8;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:187
SET @@character_set_server = 0;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:189
SET @@character_set_server = 1.1;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:191
SET @@character_set_server = -1;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:193
SET @@character_set_server = '';
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:195
SET @@character_set_server = 'utf';
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:196
SET @@character_set_server = true;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:197
SELECT @@character_set_server AS res_with_true;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:200
SET @@character_set_server = ON;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:202
SET @@character_set_server = repeat('e', 256);
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:204
SET @@character_set_server = repeat('e', 1024);
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:239
SELECT @@global.character_set_server =
 (SELECT VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='character_set_server') AS res;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:256
SELECT @@character_set_server =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='character_set_server') AS res;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:259
SELECT @@local.character_set_server =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='character_set_server') AS res;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:262
SELECT @@session.character_set_server =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='character_set_server') AS res;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:272
SET @@session.character_set_server = @session_start_value;
--#
-- source: suite/sys_vars/t/character_set_server_func.test:59
select @@character_set_database;
--#
-- source: suite/sys_vars/t/character_set_server_func.test:90
CREATE DATABASE db1 character set ascii;
--#
-- source: suite/sys_vars/t/character_set_system_basic.test:29
SELECT COUNT(@@GLOBAL.character_set_system);
--#
-- source: suite/sys_vars/t/character_set_system_basic.test:54
SELECT @@GLOBAL.character_set_system = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='character_set_system';
--#
-- source: suite/sys_vars/t/character_set_system_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='character_set_system';
--#
-- source: suite/sys_vars/t/character_set_system_basic.test:76
SELECT @@character_set_system = @@GLOBAL.character_set_system;
--#
-- source: suite/sys_vars/t/character_set_system_basic.test:86
SELECT COUNT(@@character_set_system);
--#
-- source: suite/sys_vars/t/character_set_system_basic.test:90
SELECT COUNT(@@local.character_set_system);
--#
-- source: suite/sys_vars/t/character_set_system_basic.test:94
SELECT COUNT(@@SESSION.character_set_system);
--#
-- source: suite/sys_vars/t/character_set_system_basic.test:101
SELECT character_set_system;
--#
-- source: suite/sys_vars/t/character_sets_dir_basic.test:13
select @@global.character_sets_dir;
--#
-- source: suite/sys_vars/t/character_sets_dir_basic.test:16
select @@session.character_sets_dir;
--#
-- source: suite/sys_vars/t/character_sets_dir_basic.test:18
show global variables like 'character_sets_dir';
--#
-- source: suite/sys_vars/t/character_sets_dir_basic.test:20
show session variables like 'character_sets_dir';
--#
-- source: suite/sys_vars/t/character_sets_dir_basic.test:23
select * from performance_schema.global_variables where variable_name='character_sets_dir';
--#
-- source: suite/sys_vars/t/character_sets_dir_basic.test:25
select * from performance_schema.session_variables where variable_name='character_sets_dir';
--#
-- source: suite/sys_vars/t/character_sets_dir_basic.test:34
set session character_sets_dir="foo";
--#
-- source: suite/sys_vars/t/check_proxy_users_basic.test:35
SET @start_value = @@global.check_proxy_users;
--#
-- source: suite/sys_vars/t/check_proxy_users_basic.test:52
SELECT @@global.check_proxy_users = 0;
--#
-- source: suite/sys_vars/t/check_proxy_users_basic.test:106
SET @@session.check_proxy_users = 0;
--#
-- source: suite/sys_vars/t/check_proxy_users_basic.test:107
SELECT @@check_proxy_users;
--#
-- source: suite/sys_vars/t/check_proxy_users_basic.test:114
SELECT IF(@@global.check_proxy_users, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='check_proxy_users';
--#
-- source: suite/sys_vars/t/check_proxy_users_basic.test:118
SELECT IF(@@check_proxy_users, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='check_proxy_users';
--#
-- source: suite/sys_vars/t/check_proxy_users_basic.test:128
SELECT @@check_proxy_users = @@global.check_proxy_users;
--#
-- source: suite/sys_vars/t/check_proxy_users_basic.test:136
SET check_proxy_users = 1;
--#
-- source: suite/sys_vars/t/check_proxy_users_basic.test:139
SET local.check_proxy_users = 1;
--#
-- source: suite/sys_vars/t/check_proxy_users_basic.test:141
SELECT local.check_proxy_users;
--#
-- source: suite/sys_vars/t/check_proxy_users_basic.test:143
SET global.check_proxy_users = 1;
--#
-- source: suite/sys_vars/t/check_proxy_users_basic.test:145
SELECT global.check_proxy_users;
--#
-- source: suite/sys_vars/t/check_proxy_users_basic.test:147
SELECT check_proxy_users;
--#
-- source: suite/sys_vars/t/check_proxy_users_basic.test:149
SELECT @@session.check_proxy_users;
--#
-- source: suite/sys_vars/t/check_proxy_users_cmdl.test:33
CALL mtr.add_suppression("option 'check_proxy_users': boolean value '-1' was not recognized. Set to OFF.");
--#
-- source: suite/sys_vars/t/check_proxy_users_cmdl.test:41
CALL mtr.add_suppression("option 'check_proxy_users': boolean value '43698' was not recognized. Set to OFF.");
--#
-- source: suite/sys_vars/t/check_proxy_users_cmdl.test:49
CALL mtr.add_suppression("option 'check_proxy_users': boolean value 'TEST' was not recognized. Set to OFF.");
--#
-- source: suite/sys_vars/t/check_proxy_users_cmdl.test:58
CALL mtr.add_suppression("option 'check_proxy_users': boolean value ''test'' was not recognized. Set to OFF.");
--#
-- source: suite/sys_vars/t/check_proxy_users_cmdl.test:67
CALL mtr.add_suppression("option 'check_proxy_users': boolean value '' was not recognized. Set to OFF.");
--#
-- source: suite/sys_vars/t/check_proxy_users_func.test:29
SET @default_check_proxy_users = @@check_proxy_users;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:34
SET @global_start_value = @@global.collation_connection;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:37
SET @session_start_value = @@collation_connection;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:40
SET @session_start_value = @@local.collation_connection;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:43
SET @session_start_value = @@session.collation_connection;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:52
SELECT collation_connection;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:54
SET collation_connection=utf8mb3_unicode_ci;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:55
SELECT @@session.collation_connection;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:58
SET global.collation_connection=utf8mb3_unicode_ci;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:60
SET session collation_connection=utf8mb3_unicode_ci;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:63
SELECT session collation_connection;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:67
SELECT global collation_connection;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:73
SET @@collation_connection = latin1_bin;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:74
SET @@collation_connection = DEFAULT;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:75
SELECT @@collation_connection AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:79
SELECT @@global.collation_connection;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:85
SET @@session.collation_connection = utf8mb3_polish_ci;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:89
SELECT @@session.collation_connection AS res_is_utf8mb3_polish_ci;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:91
SET @@session.collation_connection = latin7_bin;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:93
SELECT @@global.collation_connection AS res_is_latin7_general_ci;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:95
SELECT @@global.collation_connection=@@session.collation_connection 
AS res_is_false;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:103
SELECT @@collation_connection = @@session.collation_connection AS res;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:104
SELECT @@collation_connection = @@local.collation_connection AS res;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:111
SET @@collation_connection = latin7_general_ci + latin7_general_cs;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:136
SET @@collation_connection = LATIN7_GENERAL_CS;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:138
SET @@collation_connection = latin7_general_cs;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:149
SET @@collation_connection = 1;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:151
SET @@collation_connection = 2;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:153
SET @@collation_connection = 3;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:155
SET @@collation_connection = 99;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:158
SET @@collation_connection = 100;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:171
SET @total_collations = (SELECT count(*) FROM INFORMATION_SCHEMA.COLLATIONS);
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:172
SELECT @total_collations > 120;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:179
SET @@collation_connection = latin7_binary;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:181
SET @@collation_connection = 'eucjpms_japanese_cs';
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:183
SET @@collation_connection = 0;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:185
SET @@collation_connection = 1.01;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:187
SET @@collation_connection = -1;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:189
SET @@collation_connection = '';
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:191
SET @@collation_connection = ' eucjpms_bin';
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:192
SET @@collation_connection = true;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:193
SELECT @@collation_connection AS res_with_true;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:196
SET @@collation_connection = ON;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:198
SET @@collation_connection = repeat('e', 256);
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:200
SET @@collation_connection = repeat('e', 1024);
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:235
SELECT @@global.collation_connection =
 (SELECT VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='collation_connection') AS res;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:252
SELECT @@collation_connection =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='collation_connection') AS res;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:255
SELECT @@local.collation_connection =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='collation_connection') AS res;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:258
SELECT @@session.collation_connection =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='collation_connection') AS res;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:268
SET @@session.collation_connection = @session_start_value;
--#
-- source: suite/sys_vars/t/collation_connection_func.test:27
SET @global_collation_connection = @@global.collation_connection;
--#
-- source: suite/sys_vars/t/collation_connection_func.test:28
SET @session_collation_connection = @@session.collation_connection;
--#
-- source: suite/sys_vars/t/collation_connection_func.test:57
SET @@session.collation_connection = utf8mb3_spanish_ci;
--#
-- source: suite/sys_vars/t/collation_connection_func.test:58
SELECT @@collation_connection, @@character_set_database;
--#
-- source: suite/sys_vars/t/collation_connection_func.test:63
SET @@session.collation_connection = latin1_swedish_ci;
--#
-- source: suite/sys_vars/t/collation_connection_func.test:64
SELECT 'mysql'='MySql';
--#
-- source: suite/sys_vars/t/collation_connection_func.test:65
SELECT _latin2'mysql' COLLATE latin2_general_ci='MySql';
--#
-- source: suite/sys_vars/t/collation_connection_func.test:66
SELECT _utf8mb3'mysql'=_utf8mb3'MySql' COLLATE utf8mb3_unicode_ci;
--#
-- source: suite/sys_vars/t/collation_connection_func.test:68
SET @@session.collation_connection = latin1_general_cs;
--#
-- source: suite/sys_vars/t/collation_connection_func.test:70
SELECT _latin2'mysql'COLLATE latin2_general_ci='MySql';
--#
-- source: suite/sys_vars/t/collation_connection_func.test:72
SELECT _utf8mb3'mysql'COLLATE utf8mb3_danish_ci=_utf8mb3'MySql'COLLATE utf8mb3_unicode_ci;
--#
-- source: suite/sys_vars/t/collation_connection_func.test:78
CREATE TABLE t1(a CHAR(20)CHARACTER SET latin1 COLLATE latin1_german2_ci);
--#
-- source: suite/sys_vars/t/collation_connection_func.test:82
SET @@session.collation_connection = latin2_hungarian_ci;
--#
-- source: suite/sys_vars/t/collation_connection_func.test:97
SET @@session.collation_connection = @session_collation_connection;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:35
SET @global_start_value = @@global.collation_database;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:41
SET @session_start_value = @@local.collation_database;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:44
SET @session_start_value = @@session.collation_database;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:53
SELECT collation_database;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:55
SET collation_database=utf8mb3_unicode_ci;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:56
SELECT @@session.collation_database;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:59
SET global.collation_database=utf8mb3_unicode_ci;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:61
SET session collation_database=utf8mb3_unicode_ci;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:64
SELECT session collation_database;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:68
SELECT global collation_database;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:74
SET @@collation_database = latin1_bin;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:75
SET @@collation_database = DEFAULT;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:76
SELECT DEFAULT_COLLATION_NAME FROM INFORMATION_SCHEMA.SCHEMATA WHERE SCHEMA_NAME=DATABASE();
--#
-- source: suite/sys_vars/t/collation_database_basic.test:77
SELECT @@collation_database AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:87
SET @@session.collation_database = utf8mb3_polish_ci;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:91
SELECT @@session.collation_database AS res_is_utf8mb3_polish_ci;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:93
SET @@session.collation_database = latin7_bin;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:95
SELECT @@global.collation_database AS res_is_latin7_general_ci;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:97
SELECT @@global.collation_database=@@session.collation_database AS res_is_false;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:104
SELECT @@collation_database = @@session.collation_database AS res;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:105
SELECT @@collation_database = @@local.collation_database AS res;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:112
SET @@collation_database = latin7_general_ci + latin7_general_cs;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:137
SET @@collation_database = LATIN7_GENERAL_CS;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:138
SELECT @@collation_database;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:139
SET @@collation_database = latin7_general_cs;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:149
SET @@collation_database = 1;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:151
SET @@collation_database = 2;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:153
SET @@collation_database = 3;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:155
SET @@collation_database = 99;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:158
SET @@collation_database = 100;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:180
SET @@collation_database = latin7_binary;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:182
SET @@collation_database = 'eucjpms_japanese_cs';
--#
-- source: suite/sys_vars/t/collation_database_basic.test:184
SET @@collation_database = 0;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:186
SET @@collation_database = 1.01;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:188
SET @@collation_database = -1;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:190
SET @@collation_database = '';
--#
-- source: suite/sys_vars/t/collation_database_basic.test:192
SET @@collation_database = ' eucjpms_bin';
--#
-- source: suite/sys_vars/t/collation_database_basic.test:193
SET @@collation_database = true;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:194
SELECT @@collation_database AS res_with_true;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:197
SET @@collation_database = ON;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:199
SET @@collation_database = repeat('e', 256);
--#
-- source: suite/sys_vars/t/collation_database_basic.test:201
SET @@collation_database = repeat('e', 1024);
--#
-- source: suite/sys_vars/t/collation_database_basic.test:236
SELECT @@global.collation_database =
 (SELECT VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='collation_database') AS res;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:253
SELECT @@collation_database =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='collation_database') AS res;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:256
SELECT @@local.collation_database =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='collation_database') AS res;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:259
SELECT @@session.collation_database =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='collation_database') AS res;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:269
SET @@session.collation_database = @session_start_value;
--#
-- source: suite/sys_vars/t/collation_database_func.test:26
SET @global_collation_database = @@global.collation_database;
--#
-- source: suite/sys_vars/t/collation_database_func.test:27
SET @session_collation_database = @@session.collation_database;
--#
-- source: suite/sys_vars/t/collation_database_func.test:28
SET @session_collation_server = @@session.collation_server;
--#
-- source: suite/sys_vars/t/collation_database_func.test:53
SELECT @@character_set_server,@@collation_server;
--#
-- source: suite/sys_vars/t/collation_database_func.test:58
SET @@session.collation_database = utf8mb3_spanish_ci;
--#
-- source: suite/sys_vars/t/collation_database_func.test:59
SELECT @@collation_database, @@character_set_database;
--#
-- source: suite/sys_vars/t/collation_database_func.test:64
SET @@session.collation_server = utf8mb3_roman_ci;
--#
-- source: suite/sys_vars/t/collation_database_func.test:65
SET @@session.collation_database = latin2_croatian_ci;
--#
-- source: suite/sys_vars/t/collation_database_func.test:70
CREATE TABLE t1(a CHAR(20));
--#
-- source: suite/sys_vars/t/collation_database_func.test:76
SET @@session.collation_database = latin7_general_cs;
--#
-- source: suite/sys_vars/t/collation_database_func.test:77
CREATE TABLE t2(a CHAR(10));
--#
-- source: suite/sys_vars/t/collation_database_func.test:87
SELECT @@collation_database,@@collation_server,@@character_set_database,@@character_set_server;
--#
-- source: suite/sys_vars/t/collation_database_func.test:95
CREATE TABLE t1(a CHAR(20))CHARACTER SET=latin1;
--#
-- source: suite/sys_vars/t/collation_database_func.test:104
SET @@session.collation_database = latin1_swedish_ci;
--#
-- source: suite/sys_vars/t/collation_database_func.test:107
SET @@session.collation_database = latin1_german1_ci;
--#
-- source: suite/sys_vars/t/collation_database_func.test:112
SELECT * FROM t1 ORDER BY a COLLATE latin1_swedish_ci;
--#
-- source: suite/sys_vars/t/collation_database_func.test:113
SELECT * FROM t1 ORDER BY a COLLATE latin1_german1_ci;
--#
-- source: suite/sys_vars/t/collation_database_func.test:131
SET @@session.collation_database = @session_collation_database;
--#
-- source: suite/sys_vars/t/collation_database_func.test:132
SET @@session.collation_server = @session_collation_server;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:34
SET @global_start_value = @@global.collation_server;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:37
SET @session_start_value = @@collation_server;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:40
SET @session_start_value = @@local.collation_server;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:43
SET @session_start_value = @@session.collation_server;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:52
SELECT collation_server;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:54
SET collation_server=utf8mb3_unicode_ci;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:55
SELECT @@session.collation_server;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:58
SET global.collation_server=utf8mb3_unicode_ci;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:60
SET session collation_server=utf8mb3_unicode_ci;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:63
SELECT session collation_server;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:67
SELECT global collation_server;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:73
SET @@collation_server = latin1_bin;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:74
SET @@collation_server = DEFAULT;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:75
SELECT @@collation_server AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:79
SELECT @@global.collation_server;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:85
SET @@session.collation_server = utf8mb3_polish_ci;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:89
SELECT @@session.collation_server AS res_is_utf8mb3_polish_ci;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:91
SET @@session.collation_server = latin7_bin;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:93
SELECT @@global.collation_server AS res_is_latin7_general_ci;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:95
SELECT @@global.collation_server=@@session.collation_server AS res_is_false;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:102
SELECT @@collation_server = @@session.collation_server AS res;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:103
SELECT @@collation_server = @@local.collation_server AS res;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:110
SET @@collation_server = latin7_general_ci + latin7_general_cs;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:136
SET @@collation_server = LATIN7_GENERAL_CS;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:137
SELECT @@collation_server;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:138
SET @@collation_server = latin7_general_cs;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:149
SET @@collation_server = 1;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:151
SET @@collation_server = 2;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:153
SET @@collation_server = 3;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:155
SET @@collation_server = 99;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:158
SET @@collation_server = 100;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:181
SET @@collation_server = latin7_binary;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:183
SET @@collation_server = 'eucjpms_japanese_cs';
--#
-- source: suite/sys_vars/t/collation_server_basic.test:185
SET @@collation_server = 0;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:187
SET @@collation_server = 1.01;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:189
SET @@collation_server = -1;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:191
SET @@collation_server = '';
--#
-- source: suite/sys_vars/t/collation_server_basic.test:193
SET @@collation_server = ' eucjpms_bin';
--#
-- source: suite/sys_vars/t/collation_server_basic.test:194
SET @@collation_server = true;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:195
SELECT @@collation_server AS res_with_true;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:197
SET @@collation_server = ON;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:199
SET @@collation_server = repeat('e', 256);
--#
-- source: suite/sys_vars/t/collation_server_basic.test:201
SET @@collation_server = repeat('e', 1024);
--#
-- source: suite/sys_vars/t/collation_server_basic.test:236
SELECT @@global.collation_server =
 (SELECT VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='collation_server') AS res;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:253
SELECT @@collation_server =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='collation_server') AS res;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:256
SELECT @@local.collation_server =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='collation_server') AS res;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:259
SELECT @@session.collation_server =
 (SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='collation_server') AS res;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:269
SET @@session.collation_server = @session_start_value;
--#
-- source: suite/sys_vars/t/collation_server_func.test:27
SET @global_collation_server = @@global.collation_server;
--#
-- source: suite/sys_vars/t/collation_server_func.test:55
SET @@session.collation_server = utf8mb3_spanish_ci;
--#
-- source: suite/sys_vars/t/collation_server_func.test:56
SELECT @@collation_server, @@character_set_server;
--#
-- source: suite/sys_vars/t/collation_server_func.test:61
SET @@session.collation_server = latin1_german1_ci;
--#
-- source: suite/sys_vars/t/collation_server_func.test:70
SET @@session.collation_server = latin1_swedish_ci;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:37
SET @start_global_value = @@global.completion_type;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:39
SET @start_session_value = @@session.completion_type;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:49
SELECT @@global.completion_type;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:51
SET @@session.completion_type = 1;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:52
SET @@session.completion_type = DEFAULT;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:53
SELECT @@session.completion_type;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:80
SET @@session.completion_type = 0;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:84
SET @@session.completion_type = 2;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:87
SET @@session.completion_type = 'NO_CHAIN';
--#
-- source: suite/sys_vars/t/completion_type_basic.test:89
SET @@session.completion_type = 'CHAIN';
--#
-- source: suite/sys_vars/t/completion_type_basic.test:91
SET @@session.completion_type = 'RELEASE';
--#
-- source: suite/sys_vars/t/completion_type_basic.test:98
set sql_mode=TRADITIONAL;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:108
SET @@session.completion_type = 10;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:110
SET @@session.completion_type = -2;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:112
SET @@session.completion_type = 1.2;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:114
SET @@session.completion_type = ON;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:123
SELECT @@global.completion_type = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='completion_type';
--#
-- source: suite/sys_vars/t/completion_type_basic.test:127
SELECT @@session.completion_type = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='completion_type';
--#
-- source: suite/sys_vars/t/completion_type_basic.test:150
SET @@completion_type = 1;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:151
SELECT @@completion_type = @@local.completion_type;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:152
SELECT @@local.completion_type = @@session.completion_type;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:160
SET completion_type = 1;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:161
SELECT @@completion_type;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:163
SET local.completion_type = 1;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:165
SELECT local.completion_type;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:167
SET session.completion_type = 1;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:169
SELECT session.completion_type;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:171
SELECT completion_type = @@session.completion_type;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:180
SET @@session.completion_type = @start_session_value;
--#
-- source: suite/sys_vars/t/completion_type_func.test:32
CREATE TABLE t1
(
id INT NOT NULL,
PRIMARY KEY (id),
name VARCHAR(30)
) ENGINE = INNODB;
--#
-- source: suite/sys_vars/t/completion_type_func.test:49
INSERT INTO t1 VALUES(1,'Record_1');
--#
-- source: suite/sys_vars/t/completion_type_func.test:58
INSERT INTO t1 VALUES(2,'Record_2');
--#
-- source: suite/sys_vars/t/completion_type_func.test:59
INSERT INTO t1 VALUES(3,'Record_3');
--#
-- source: suite/sys_vars/t/completion_type_func.test:73
INSERT INTO t1 VALUES(4,'Record_4');
--#
-- source: suite/sys_vars/t/completion_type_func.test:74
INSERT INTO t1 VALUES(5,'Record_5');
--#
-- source: suite/sys_vars/t/completion_type_func.test:102
INSERT INTO t1 VALUES(6,'Record_6');
--#
-- source: suite/sys_vars/t/completion_type_func.test:103
INSERT INTO t1 VALUES(7,'Record_7');
--#
-- source: suite/sys_vars/t/completion_type_func.test:107
INSERT INTO t1 VALUES(8,'Record_8');
--#
-- source: suite/sys_vars/t/completion_type_func.test:120
INSERT INTO t1 VALUES(9, 'Record_9');
--#
-- source: suite/sys_vars/t/completion_type_func.test:121
INSERT INTO t1 VALUES(10, 'Record_10');
--#
-- source: suite/sys_vars/t/completion_type_func.test:152
INSERT INTO t1 VALUES(9,'Record_9');
--#
-- source: suite/sys_vars/t/completion_type_func.test:153
INSERT INTO t1 VALUES(10,'Record_10');
--#
-- source: suite/sys_vars/t/completion_type_func.test:168
INSERT INTO t1 VALUES(11,'Record_11');
--#
-- source: suite/sys_vars/t/completion_type_func.test:169
INSERT INTO t1 VALUES(12,'Record_12');
--#
-- source: suite/sys_vars/t/concurrent_insert_basic.test:37
SET @start_value = @@global.concurrent_insert;
--#
-- source: suite/sys_vars/t/concurrent_insert_basic.test:55
SELECT @@global.concurrent_insert = 1;
--#
-- source: suite/sys_vars/t/concurrent_insert_basic.test:114
SET @@session.concurrent_insert = 1;
--#
-- source: suite/sys_vars/t/concurrent_insert_basic.test:116
SELECT @@session.concurrent_insert = 1;
--#
-- source: suite/sys_vars/t/concurrent_insert_basic.test:125
SELECT @@global.concurrent_insert = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='concurrent_insert';
--#
-- source: suite/sys_vars/t/concurrent_insert_basic.test:158
SELECT @@concurrent_insert = @@global.concurrent_insert;
--#
-- source: suite/sys_vars/t/concurrent_insert_basic.test:167
SET concurrent_insert = 1;
--#
-- source: suite/sys_vars/t/concurrent_insert_basic.test:168
SELECT @@concurrent_insert;
--#
-- source: suite/sys_vars/t/concurrent_insert_basic.test:170
SET global.concurrent_insert = 1;
--#
-- source: suite/sys_vars/t/concurrent_insert_basic.test:172
SELECT global.concurrent_insert;
--#
-- source: suite/sys_vars/t/concurrent_insert_basic.test:174
SELECT concurrent_insert;
--#
-- source: suite/sys_vars/t/concurrent_insert_basic.test:176
SELECT @@session.concurrent_insert;
--#
-- source: suite/sys_vars/t/concurrent_insert_func.test:40
CREATE TABLE t1
(
name VARCHAR(30)
);
--#
-- source: suite/sys_vars/t/concurrent_insert_func.test:52
SET @start_value= @@global.concurrent_insert;
--#
-- source: suite/sys_vars/t/concurrent_insert_func.test:56
INSERT INTO t1(name) VALUES('Record_1');
--#
-- source: suite/sys_vars/t/concurrent_insert_func.test:57
INSERT INTO t1(name) VALUES('Record_2');
--#
-- source: suite/sys_vars/t/concurrent_insert_func.test:58
INSERT INTO t1(name) VALUES('Record_3');
--#
-- source: suite/sys_vars/t/concurrent_insert_func.test:69
INSERT INTO t1(name) VALUES('Record_4');
--#
-- source: suite/sys_vars/t/concurrent_insert_func.test:78
DELETE FROM t1 WHERE name ='Record_2';
