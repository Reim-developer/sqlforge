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
-- source: suite/perfschema/t/dml_status_by_account.test:24
delete from performance_schema.status_by_account
  where user <> 'USER';
--#
-- source: suite/perfschema/t/dml_status_by_account.test:28
delete from performance_schema.status_by_account;
--#
-- source: suite/perfschema/t/dml_status_by_account.test:31
LOCK TABLES performance_schema.status_by_account READ;
--#
-- source: suite/perfschema/t/dml_status_by_account.test:35
LOCK TABLES performance_schema.status_by_account WRITE;
--#
-- source: suite/perfschema/t/dml_status_by_host.test:4
select * from performance_schema.status_by_host
  where variable_name like 'bytes_%' limit 1;
--#
-- source: suite/perfschema/t/dml_status_by_host.test:7
select * from performance_schema.status_by_host
  where variable_name='FOO';
--#
-- source: suite/perfschema/t/dml_status_by_host.test:12
insert into performance_schema.status_by_host
  set host='HOST', variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_status_by_host.test:16
update performance_schema.status_by_host
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_status_by_host.test:20
update performance_schema.status_by_host
  set variable_name='FOO' where host <> 'HOST';
--#
-- source: suite/perfschema/t/dml_status_by_host.test:24
delete from performance_schema.status_by_host
  where host <> 'HOST';
--#
-- source: suite/perfschema/t/dml_status_by_host.test:28
delete from performance_schema.status_by_host;
--#
-- source: suite/perfschema/t/dml_status_by_host.test:31
LOCK TABLES performance_schema.status_by_host READ;
--#
-- source: suite/perfschema/t/dml_status_by_host.test:35
LOCK TABLES performance_schema.status_by_host WRITE;
--#
-- source: suite/perfschema/t/dml_status_by_thread.test:4
select * from performance_schema.status_by_thread
  where variable_name like 'bytes_%' limit 1;
--#
-- source: suite/perfschema/t/dml_status_by_thread.test:7
select * from performance_schema.status_by_thread
  where variable_name='FOO';
--#
-- source: suite/perfschema/t/dml_status_by_thread.test:12
insert into performance_schema.status_by_thread
  set thread_id=1, variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_status_by_thread.test:16
update performance_schema.status_by_thread
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_status_by_thread.test:20
update performance_schema.status_by_thread
  set variable_name='FOO' where thread_id=0;
--#
-- source: suite/perfschema/t/dml_status_by_thread.test:24
delete from performance_schema.status_by_thread
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_status_by_thread.test:28
delete from performance_schema.status_by_thread;
--#
-- source: suite/perfschema/t/dml_status_by_thread.test:31
LOCK TABLES performance_schema.status_by_thread READ;
--#
-- source: suite/perfschema/t/dml_status_by_thread.test:35
LOCK TABLES performance_schema.status_by_thread WRITE;
--#
-- source: suite/perfschema/t/dml_status_by_user.test:4
select * from performance_schema.status_by_user
  where variable_name like 'bytes_%' limit 1;
--#
-- source: suite/perfschema/t/dml_status_by_user.test:7
select * from performance_schema.status_by_user
  where variable_name='FOO';
--#
-- source: suite/perfschema/t/dml_status_by_user.test:12
insert into performance_schema.status_by_user
  set user='USER', variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_status_by_user.test:16
update performance_schema.status_by_user
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_status_by_user.test:20
update performance_schema.status_by_user
  set variable_name='FOO' where user <> 'USER';
--#
-- source: suite/perfschema/t/dml_status_by_user.test:24
delete from performance_schema.status_by_user
  where user <> 'USER';
--#
-- source: suite/perfschema/t/dml_status_by_user.test:28
delete from performance_schema.status_by_user;
--#
-- source: suite/perfschema/t/dml_status_by_user.test:31
LOCK TABLES performance_schema.status_by_user READ;
--#
-- source: suite/perfschema/t/dml_status_by_user.test:35
LOCK TABLES performance_schema.status_by_user WRITE;
--#
-- source: suite/perfschema/t/dml_table_handles.test:4
select * from performance_schema.table_handles;
--#
-- source: suite/perfschema/t/dml_table_handles.test:7
select * from performance_schema.table_handles
  where object_name='foo';
--#
-- source: suite/perfschema/t/dml_table_handles.test:11
insert into performance_schema.table_handles
  set object_name='FOO', owner_event_id=1;
--#
-- source: suite/perfschema/t/dml_table_handles.test:15
update performance_schema.table_handles
  set owner_event_id=12 where object_name='foo';
--#
-- source: suite/perfschema/t/dml_table_handles.test:19
delete from performance_schema.table_handles;
--#
-- source: suite/perfschema/t/dml_table_handles.test:22
delete from performance_schema.table_handles
  where timer_name='CYCLE';
--#
-- source: suite/perfschema/t/dml_table_handles.test:26
LOCK TABLES performance_schema.table_handles READ;
--#
-- source: suite/perfschema/t/dml_table_handles.test:30
LOCK TABLES performance_schema.table_handles WRITE;
--#
-- source: suite/perfschema/t/dml_temporary_account_locks.test:4
select * from performance_schema.temporary_account_locks
  where `USER` like '%' limit 1;
--#
-- source: suite/perfschema/t/dml_temporary_account_locks.test:7
select * from performance_schema.temporary_account_locks
  where `HOST`='localhost';
--#
-- source: suite/perfschema/t/dml_temporary_account_locks.test:12
insert into performance_schema.temporary_account_locks
  set `USER`='FOO', FAILED_LOGIN_ATTEMPTS=1, REMAINING_LOGIN_ATTEMPTS=2;
--#
-- source: suite/perfschema/t/dml_temporary_account_locks.test:16
update performance_schema.temporary_account_locks
  set REMAINING_LOGIN_ATTEMPTS=12;
--#
-- source: suite/perfschema/t/dml_temporary_account_locks.test:20
update performance_schema.temporary_account_locks
  set REMAINING_LOGIN_ATTEMPTS=12 where `HOST`='127.0.0.1';
--#
-- source: suite/perfschema/t/dml_temporary_account_locks.test:23
select `USER` from performance_schema.temporary_account_locks
  where `HOST`='::1';
--#
-- source: suite/perfschema/t/dml_temporary_account_locks.test:27
delete from performance_schema.temporary_account_locks
  where `HOST`='::1';
--#
-- source: suite/perfschema/t/dml_temporary_account_locks.test:31
delete from performance_schema.temporary_account_locks;
--#
-- source: suite/perfschema/t/dml_temporary_account_locks.test:34
LOCK TABLES performance_schema.temporary_account_locks READ;
--#
-- source: suite/perfschema/t/dml_temporary_account_locks.test:38
LOCK TABLES performance_schema.temporary_account_locks WRITE;
--#
-- source: suite/perfschema/t/dml_threads.test:4
select * from performance_schema.threads
  where name like 'Thread/%' limit 1;
--#
-- source: suite/perfschema/t/dml_threads.test:7
select * from performance_schema.threads
  where name='FOO';
--#
-- source: suite/perfschema/t/dml_threads.test:12
insert into performance_schema.threads
  set name='FOO', thread_id=1, processlist_id=2;
--#
-- source: suite/perfschema/t/dml_threads.test:16
update performance_schema.threads
  set thread_id=12;
--#
-- source: suite/perfschema/t/dml_threads.test:20
update performance_schema.threads
  set thread_id=12 where PROCESSLIST_ID=connection_id();
--#
-- source: suite/perfschema/t/dml_threads.test:23
update performance_schema.threads
  set instrumented= 'NO' where PROCESSLIST_ID=connection_id();
--#
-- source: suite/perfschema/t/dml_threads.test:26
select instrumented from performance_schema.threads
  where PROCESSLIST_ID=connection_id();
--#
-- source: suite/perfschema/t/dml_threads.test:29
update performance_schema.threads
  set instrumented= 'YES' where PROCESSLIST_ID=connection_id();
--#
-- source: suite/perfschema/t/dml_threads.test:36
update performance_schema.threads
  set resource_group = 'FOO' where PROCESSLIST_ID=connection_id();
--#
-- source: suite/perfschema/t/dml_threads.test:40
update performance_schema.threads
  set execution_engine='SECONDARY';
--#
-- source: suite/perfschema/t/dml_threads.test:44
delete from performance_schema.threads
  where id=1;
--#
-- source: suite/perfschema/t/dml_threads.test:48
delete from performance_schema.threads;
--#
-- source: suite/perfschema/t/dml_threads.test:50
LOCK TABLES performance_schema.threads READ;
--#
-- source: suite/perfschema/t/dml_threads.test:53
LOCK TABLES performance_schema.threads WRITE;
--#
-- source: suite/perfschema/t/dml_tiws_by_index_usage.test:4
select * from performance_schema.table_io_waits_summary_by_index_usage
  limit 1;
--#
-- source: suite/perfschema/t/dml_tiws_by_index_usage.test:7
select * from performance_schema.table_io_waits_summary_by_index_usage
  where object_name='FOO';
--#
-- source: suite/perfschema/t/dml_tiws_by_index_usage.test:12
insert into performance_schema.table_io_waits_summary_by_index_usage
  set object_type='TABLE', object_name='FOO', object_schema='BAR',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_tiws_by_index_usage.test:18
update performance_schema.table_io_waits_summary_by_index_usage
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_tiws_by_index_usage.test:22
update performance_schema.table_io_waits_summary_by_index_usage
  set count_star=12 where object_name like "FOO";
--#
-- source: suite/perfschema/t/dml_tiws_by_index_usage.test:26
delete from performance_schema.table_io_waits_summary_by_index_usage
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_tiws_by_index_usage.test:30
delete from performance_schema.table_io_waits_summary_by_index_usage;
--#
-- source: suite/perfschema/t/dml_tiws_by_index_usage.test:33
LOCK TABLES performance_schema.table_io_waits_summary_by_index_usage READ;
--#
-- source: suite/perfschema/t/dml_tiws_by_index_usage.test:37
LOCK TABLES performance_schema.table_io_waits_summary_by_index_usage WRITE;
--#
-- source: suite/perfschema/t/dml_tiws_by_index_usage.test:47
ALTER TABLE test.t1 OPTIMIZE PARTITION ALL;
--#
-- source: suite/perfschema/t/dml_tiws_by_index_usage.test:48
SELECT object_name FROM performance_schema.table_io_waits_summary_by_index_usage
WHERE object_schema= 'test';
--#
-- source: suite/perfschema/t/dml_tiws_by_table.test:4
select * from performance_schema.table_io_waits_summary_by_table
  limit 1;
--#
-- source: suite/perfschema/t/dml_tiws_by_table.test:7
select * from performance_schema.table_io_waits_summary_by_table
  where object_name='FOO';
--#
-- source: suite/perfschema/t/dml_tiws_by_table.test:12
insert into performance_schema.table_io_waits_summary_by_table
  set object_type='TABLE', object_name='FOO', object_schema='BAR',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_tiws_by_table.test:18
update performance_schema.table_io_waits_summary_by_table
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_tiws_by_table.test:22
update performance_schema.table_io_waits_summary_by_table
  set count_star=12 where object_name like "FOO";
--#
-- source: suite/perfschema/t/dml_tiws_by_table.test:26
delete from performance_schema.table_io_waits_summary_by_table
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_tiws_by_table.test:30
delete from performance_schema.table_io_waits_summary_by_table;
--#
-- source: suite/perfschema/t/dml_tiws_by_table.test:33
LOCK TABLES performance_schema.table_io_waits_summary_by_table READ;
--#
-- source: suite/perfschema/t/dml_tiws_by_table.test:37
LOCK TABLES performance_schema.table_io_waits_summary_by_table WRITE;
--#
-- source: suite/perfschema/t/dml_tls_channel_status.test:2
SELECT * FROM performance_schema.tls_channel_status
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_tls_channel_status.test:5
SELECT * FROM performance_schema.tls_channel_status
  where CHANNEL ='FOO' OR PROPERTY='BAR';
--#
-- source: suite/perfschema/t/dml_tls_channel_status.test:10
INSERT INTO performance_schema.tls_channel_status
  SET CHANNEL='FOO', PROPERTY='BAR', VALUE='BAZ';
--#
-- source: suite/perfschema/t/dml_tls_channel_status.test:14
UPDATE performance_schema.tls_channel_status
  SET CHANNEL='FOO';
--#
-- source: suite/perfschema/t/dml_tls_channel_status.test:18
UPDATE performance_schema.tls_channel_status
  SET CHANNEL='FOO' WHERE PROPERTY='BAR';
--#
-- source: suite/perfschema/t/dml_tls_channel_status.test:22
DELETE FROM performance_schema.tls_channel_status
  WHERE VALUE='BAR';
--#
-- source: suite/perfschema/t/dml_tls_channel_status.test:26
DELETE FROM performance_schema.tls_channel_status;
--#
-- source: suite/perfschema/t/dml_tls_channel_status.test:29
LOCK TABLES performance_schema.tls_channel_status READ;
--#
-- source: suite/perfschema/t/dml_tls_channel_status.test:33
LOCK TABLES performance_schema.tls_channel_status WRITE;
--#
-- source: suite/perfschema/t/dml_tlws_by_table.test:4
select * from performance_schema.table_lock_waits_summary_by_table
  limit 1;
--#
-- source: suite/perfschema/t/dml_tlws_by_table.test:7
select * from performance_schema.table_lock_waits_summary_by_table
  where object_name='FOO';
--#
-- source: suite/perfschema/t/dml_tlws_by_table.test:12
insert into performance_schema.table_lock_waits_summary_by_table
  set object_type='TABLE', object_name='FOO', object_schema='BAR',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_tlws_by_table.test:18
update performance_schema.table_lock_waits_summary_by_table
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_tlws_by_table.test:22
update performance_schema.table_lock_waits_summary_by_table
  set count_star=12 where object_name like "FOO";
--#
-- source: suite/perfschema/t/dml_tlws_by_table.test:26
delete from performance_schema.table_lock_waits_summary_by_table
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_tlws_by_table.test:30
delete from performance_schema.table_lock_waits_summary_by_table;
--#
-- source: suite/perfschema/t/dml_tlws_by_table.test:33
LOCK TABLES performance_schema.table_lock_waits_summary_by_table READ;
--#
-- source: suite/perfschema/t/dml_tlws_by_table.test:37
LOCK TABLES performance_schema.table_lock_waits_summary_by_table WRITE;
--#
-- source: suite/perfschema/t/dml_user_defined_functions.test:4
select * from performance_schema.user_defined_functions
  where UDF_NAME like '%' limit 1;
--#
-- source: suite/perfschema/t/dml_user_defined_functions.test:7
select * from performance_schema.user_defined_functions
  where UDF_NAME='niamatakava';
--#
-- source: suite/perfschema/t/dml_user_defined_functions.test:12
insert into performance_schema.user_defined_functions
  set UDF_NAME='FOO', UDF_RETURN_TYPE='int', UDF_TYPE='function',
      UDF_LIBRARY='bar', UDF_USAGE_COUNT=2;
--#
-- source: suite/perfschema/t/dml_user_defined_functions.test:17
update performance_schema.user_defined_functions
  set UDF_USAGE_COUNT=12;
--#
-- source: suite/perfschema/t/dml_user_defined_functions.test:21
update performance_schema.user_defined_functions
  set UDF_USAGE_COUNT=12 where UDF_NAME='FOO';
--#
-- source: suite/perfschema/t/dml_user_defined_functions.test:24
select UDF_USAGE_COUNT from performance_schema.user_defined_functions
  where UDF_NAME='::1';
--#
-- source: suite/perfschema/t/dml_user_defined_functions.test:28
delete from performance_schema.user_defined_functions
  where UDF_NAME='foo';
--#
-- source: suite/perfschema/t/dml_user_defined_functions.test:32
delete from performance_schema.user_defined_functions;
--#
-- source: suite/perfschema/t/dml_user_defined_functions.test:35
LOCK TABLES performance_schema.user_defined_functions READ;
--#
-- source: suite/perfschema/t/dml_user_defined_functions.test:39
LOCK TABLES performance_schema.user_defined_functions WRITE;
--#
-- source: suite/perfschema/t/dml_users.test:4
select * from performance_schema.users
  limit 1;
--#
-- source: suite/perfschema/t/dml_users.test:7
select * from performance_schema.users
  where user='FOO';
--#
-- source: suite/perfschema/t/dml_users.test:12
insert into performance_schema.users
  set user='FOO',
  current_connections=1, total_connections=2;
--#
-- source: suite/perfschema/t/dml_users.test:17
update performance_schema.users
  set current_connections=12;
--#
-- source: suite/perfschema/t/dml_users.test:21
update performance_schema.users
  set current_connections=12 where user like "FOO";
--#
-- source: suite/perfschema/t/dml_users.test:25
delete from performance_schema.users
  where total_connections=1;
--#
-- source: suite/perfschema/t/dml_users.test:29
delete from performance_schema.users;
--#
-- source: suite/perfschema/t/dml_users.test:32
LOCK TABLES performance_schema.users READ;
--#
-- source: suite/perfschema/t/dml_users.test:36
LOCK TABLES performance_schema.users WRITE;
--#
-- source: suite/perfschema/t/dml_uvar_by_thread.test:4
select * from performance_schema.user_variables_by_thread
  where variable_name like 'foo%' limit 1;
--#
-- source: suite/perfschema/t/dml_uvar_by_thread.test:7
select * from performance_schema.user_variables_by_thread
  where variable_name='FOO';
--#
-- source: suite/perfschema/t/dml_uvar_by_thread.test:12
insert into performance_schema.user_variables_by_thread
  set thread_id=12, variable_name='foo', variable_value='bar';
--#
-- source: suite/perfschema/t/dml_uvar_by_thread.test:16
update performance_schema.user_variables_by_thread
  set thread_id=12;
--#
-- source: suite/perfschema/t/dml_uvar_by_thread.test:20
update performance_schema.user_variables_by_thread
  set thread_id=12 where variable_name like "FOO";
--#
-- source: suite/perfschema/t/dml_uvar_by_thread.test:24
delete from performance_schema.user_variables_by_thread
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_uvar_by_thread.test:28
delete from performance_schema.user_variables_by_thread;
--#
-- source: suite/perfschema/t/dml_uvar_by_thread.test:31
LOCK TABLES performance_schema.user_variables_by_thread READ;
--#
-- source: suite/perfschema/t/dml_uvar_by_thread.test:35
LOCK TABLES performance_schema.user_variables_by_thread WRITE;
--#
-- source: suite/perfschema/t/dml_uvar_by_thread.test:40
CREATE TRIGGER test_uvar_trigger
    AFTER INSERT ON performance_schema.user_variables_by_thread
     FOR EACH ROW BEGIN
     set @a='OK';
END|
DELIMITER ;|
--#
-- source: suite/perfschema/t/dml_variables_by_thread.test:4
select * from performance_schema.variables_by_thread
  where variable_name like 'autocommit%' limit 1;
--#
-- source: suite/perfschema/t/dml_variables_by_thread.test:7
select * from performance_schema.variables_by_thread
  where variable_name='FOO';
--#
-- source: suite/perfschema/t/dml_variables_by_thread.test:12
insert into performance_schema.variables_by_thread
  set thread_id=1, variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_variables_by_thread.test:16
update performance_schema.variables_by_thread
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_variables_by_thread.test:20
update performance_schema.variables_by_thread
  set variable_name='FOO' where thread_id=0;
--#
-- source: suite/perfschema/t/dml_variables_by_thread.test:24
delete from performance_schema.variables_by_thread
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_variables_by_thread.test:28
delete from performance_schema.variables_by_thread;
--#
-- source: suite/perfschema/t/dml_variables_by_thread.test:31
LOCK TABLES performance_schema.variables_by_thread READ;
--#
-- source: suite/perfschema/t/dml_variables_by_thread.test:35
LOCK TABLES performance_schema.variables_by_thread WRITE;
--#
-- source: suite/perfschema/t/dml_variables_info.test:4
select * from performance_schema.variables_info
  where variable_name like 'autocommit%' limit 1;
--#
-- source: suite/perfschema/t/dml_variables_info.test:7
select * from performance_schema.variables_info
  where variable_name='FOO';
--#
-- source: suite/perfschema/t/dml_variables_info.test:12
insert into performance_schema.variables_info
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_variables_info.test:16
update performance_schema.variables_info
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_variables_info.test:20
delete from performance_schema.variables_info
  where variable_name <> 'FOO';
--#
-- source: suite/perfschema/t/dml_variables_info.test:24
delete from performance_schema.variables_info;
--#
-- source: suite/perfschema/t/dml_variables_info.test:27
LOCK TABLES performance_schema.variables_info READ;
--#
-- source: suite/perfschema/t/dml_variables_info.test:31
LOCK TABLES performance_schema.variables_info WRITE;
--#
-- source: suite/perfschema/t/dml_variables_metadata.test:4
select * from performance_schema.variables_metadata
  where variable_name like 'autocommit%' limit 1;
--#
-- source: suite/perfschema/t/dml_variables_metadata.test:7
select * from performance_schema.variables_metadata
  where variable_name='FOO';
--#
-- source: suite/perfschema/t/dml_variables_metadata.test:10
select * from performance_schema.variables_metadata;
--#
-- source: suite/perfschema/t/dml_variables_metadata.test:14
insert into performance_schema.variables_metadata
  set variable_name='FOO', variable_scope='GLOBAL';
--#
-- source: suite/perfschema/t/dml_variables_metadata.test:18
update performance_schema.variables_metadata
  set variable_name='FOO', data_type='Integer';
--#
-- source: suite/perfschema/t/dml_variables_metadata.test:22
delete from performance_schema.variables_metadata
  where variable_name <> 'FOO';
--#
-- source: suite/perfschema/t/dml_variables_metadata.test:26
delete from performance_schema.variables_metadata;
--#
-- source: suite/perfschema/t/dml_variables_metadata.test:29
LOCK TABLES performance_schema.variables_metadata READ;
--#
-- source: suite/perfschema/t/dml_variables_metadata.test:33
LOCK TABLES performance_schema.variables_metadata WRITE;
--#
-- source: suite/perfschema/t/error_log.test:16
DESC performance_schema.error_log;
--#
-- source: suite/perfschema/t/error_log.test:30
SELECT VARIABLE_NAME
  FROM performance_schema.global_status
 WHERE VARIABLE_NAME LIKE "Error_log_%";
--#
-- source: suite/perfschema/t/error_log.test:52
SELECT logged INTO @startup
  FROM performance_schema.error_log
 WHERE error_code="MY-015015" ORDER BY logged DESC LIMIT 1;
--#
-- source: suite/perfschema/t/error_log.test:60
SELECT COUNT(logged)
  FROM performance_schema.error_log
 WHERE error_code="MY-015015" ORDER BY logged;
--#
-- source: suite/perfschema/t/error_log.test:67
SELECT COUNT(*) INTO @count_select
  FROM performance_schema.error_log
 WHERE logged>=@startup
 ORDER BY logged;
--#
-- source: suite/perfschema/t/error_log.test:72
SELECT VARIABLE_VALUE INTO @count_status
  FROM performance_schema.global_status
 WHERE VARIABLE_NAME LIKE "Error_log_buffered_events";
--#
-- source: suite/perfschema/t/error_log.test:78
SELECT prio,error_code,subsystem,data
  FROM performance_schema.error_log
 WHERE data="InnoDB initialization has ended.";
--#
-- source: suite/perfschema/t/error_log.test:145
SELECT prio,error_code,subsystem
  FROM performance_schema.error_log
 WHERE logged>=@startup
   AND error_code NOT IN("MY-011243", "MY-011240", "MY-011245", "MY-010931",
                         "MY-010949", "MY-010747", "MY-013546", "MY-010051",
                         "MY-011946", "MY-012922", "MY-011810", "MY-012932",
                         "MY-011952", "MY-011323", "MY-010902", "MY-000000",
                         "MY-012937", "MY-012366", "MY-000067", "MY-010159",
                         "MY-013602", "MY-010069", "MY-013595", "MY-010108",
                         "MY-012363", "MY-011953", "MY-013623", "MY-013711",
                         "MY-013880", "MY-013881", "MY-013882", "MY-013883",
                         "MY-013884", "MY-013908", "MY-013930", "MY-014013",
                         "MY-000068", "MY-014066", "MY-014067", "MY-014068",
                         "MY-013932", "MY-010101", "MY-010099", "MY-011070",
                         "MY-011872", "MY-011874", "MY-015140", "MY-015150")
 ORDER BY logged, error_code;
--#
-- source: suite/perfschema/t/error_log.test:188
SELECT prio,error_code,subsystem,data
  FROM performance_schema.error_log
 WHERE logged>=@startup
   AND prio!="Note"
   AND error_code NOT IN("MY-011323", "MY-010075", "MY-010068", "MY-010069",
                         "MY-010931", "MY-010116", "MY-011810", "MY-000000",
                         "MY-000067", "MY-010159", "MY-013595", "MY-013602",
                         "MY-010108", "MY-012363", "MY-013711", "MY-013908",
                         "MY-013930", "MY-000068", "MY-015015", "MY-010101",
                         "MY-010099", "MY-011070", "MY-015603", "MY-015150")
 ORDER BY logged;
--#
-- source: suite/perfschema/t/error_log.test:203
SELECT COUNT(*)>0
  FROM performance_schema.error_log
 WHERE logged>=@startup
   AND prio NOT IN("System", "Warning", "Error");
--#
-- source: suite/perfschema/t/error_log.test:227
SELECT LEFT(logged,19), error_code, subsystem, data
  FROM performance_schema.error_log
 WHERE logged<@startup AND error_code="MY-999999";
--#
-- source: suite/perfschema/t/error_log.test:263
SELECT logged=@startup
  FROM performance_schema.error_log
 WHERE error_code="MY-015015" ORDER BY logged DESC LIMIT 1;
--#
-- source: suite/perfschema/t/error_log.test:269
SELECT prio,error_code,subsystem,JSON_EXTRACT(data,'$.err_symbol')
  FROM performance_schema.error_log
 WHERE logged>=@startup
   AND LEFT(data,1)='{'
   AND JSON_EXTRACT(data,'$.err_symbol')="ER_SRV_START"
 ORDER BY logged;
--#
-- source: suite/perfschema/t/error_log.test:284
SELECT logged, prio, error_code, subsystem, data
  FROM performance_schema.error_log
 WHERE logged<@startup
   AND JSON_EXTRACT(data,'$.Azundris')="was here"
 ORDER BY logged;
--#
-- source: suite/perfschema/t/error_log.test:292
SELECT logged>"2020-02-24 12:34:56.123456", prio, error_code, subsystem, data
  FROM performance_schema.error_log
 WHERE logged<@startup
   AND JSON_EXTRACT(data,'$.Azundris')="auto-generate timestamp"
 ORDER BY logged;
--#
-- source: suite/perfschema/t/error_log.test:301
DELETE FROM mysql.component
      WHERE component_urn="file://component_log_sink_json";
--#
-- source: suite/perfschema/t/error_log.test:329
SELECT COUNT(*)=0
  FROM performance_schema.error_log
 WHERE logged>=@startup AND prio NOT IN("Error","System");
--#
-- source: suite/perfschema/t/error_log.test:347
SELECT COUNT(*)=0
  FROM performance_schema.error_log
 WHERE logged>=@startup AND prio NOT IN("Warning", "Error", "System");
--#
-- source: suite/perfschema/t/error_log.test:374
SELECT COUNT(*)=0
  FROM performance_schema.error_log
 WHERE logged>=@startup AND prio NOT IN("Error", "System");
--#
-- source: suite/perfschema/t/error_log.test:394
SELECT COUNT(*)>0
  FROM performance_schema.error_log
 WHERE logged>=@startup AND prio NOT IN("Error", "System");
--#
-- source: suite/perfschema/t/error_log.test:412
SELECT COUNT(*)>0
  FROM performance_schema.error_log
 WHERE logged>=@startup AND prio NOT IN("Note");
--#
-- source: suite/perfschema/t/error_log.test:429
SELECT error_code
  FROM performance_schema.error_log
 WHERE error_code IN("MY-013595","MY-010069","MY-011810","MY-010116", "MY-015015")
   AND prio<>"System";
--#
-- source: suite/perfschema/t/error_log.test:453
SELECT COUNT(logged)
  FROM performance_schema.error_log
 WHERE error_code="MY-015015"
 ORDER BY logged DESC LIMIT 1;
--#
-- source: suite/perfschema/t/error_log.test:463
SELECT IF(COUNT(*)<>0, "failed: not filtered", "success: filtered")
  FROM performance_schema.error_log
 WHERE logged>=@startup AND ERROR_CODE = "MY-010931";
--#
-- source: suite/perfschema/t/error_log.test:466
SELECT *
  FROM performance_schema.error_log
 WHERE logged>=@startup AND ERROR_CODE = "MY-010931";
--#
-- source: suite/perfschema/t/error_log.test:495
SELECT COUNT(*)=0
  FROM performance_schema.error_log
 WHERE error_code IN("MY-013595","MY-010069","MY-011810","MY-015015")
   AND logged>=@startup AND prio<>"System";
--#
-- source: suite/perfschema/t/error_log.test:517
RENAME TABLE performance_schema.error_log to performance_schema.error_log_new;
--#
-- source: suite/perfschema/t/error_log.test:520
DROP TABLE IF EXISTS performance_schema.error_log;
--#
-- source: suite/perfschema/t/error_log_debug.test:18
SELECT "Hello World";
--#
-- source: suite/perfschema/t/error_log_debug.test:21
SELECT COUNT(*)=0
  FROM performance_schema.error_log
 WHERE logged>=@startup AND data='Parser saw: SELECT "Hello World"';
--#
-- source: suite/perfschema/t/error_log_debug.test:34
SELECT COUNT(*)=0
  FROM performance_schema.error_log;
--#
-- source: suite/perfschema/t/error_log_debug.test:41
DELETE FROM mysql.component
      WHERE component_urn='file://component_log_sink_test';
--#
-- source: suite/perfschema/t/error_log_debug.test:62
SELECT COUNT(*)=1
  FROM performance_schema.error_log
 WHERE  logged>=@startup AND data='Parser saw: SELECT "Hello World"';
--#
-- source: suite/perfschema/t/error_log_debug.test:76
SELECT error_code,data
  FROM performance_schema.error_log
 WHERE  logged>=@startup AND data='Parser saw: SELECT "Hello World"';
--#
-- source: suite/perfschema/t/error_log_debug.test:81
SELECT COUNT(*)>1 FROM performance_schema.error_log;
--#
-- source: suite/perfschema/t/file_misc.test:8
select * from information_schema.columns ORDER BY table_name;
--#
-- source: suite/perfschema/t/func_file_io.test:12
UPDATE performance_schema.setup_instruments SET enabled = 'YES'
WHERE name LIKE 'wait/io/file/%';
--#
-- source: suite/perfschema/t/func_file_io.test:15
update performance_schema.threads SET instrumented = 'YES'
  WHERE PROCESSLIST_ID=connection_id();
--#
-- source: suite/perfschema/t/func_file_io.test:30
CREATE TABLE t1 (id INT PRIMARY KEY, b CHAR(100) DEFAULT 'initial value')
ENGINE=MyISAM;
--#
-- source: suite/perfschema/t/func_file_io.test:33
INSERT INTO t1 (id) VALUES (1), (2), (3), (4), (5), (6), (7), (8);
--#
-- source: suite/perfschema/t/func_file_io.test:36
TRUNCATE TABLE performance_schema.events_waits_history;
--#
-- source: suite/perfschema/t/func_file_io.test:44
SELECT * FROM t1 WHERE id = 1;
--#
-- source: suite/perfschema/t/func_file_io.test:46
SET @before_count = (SELECT SUM(TIMER_WAIT)
                     FROM performance_schema.events_waits_history_long
                     WHERE (EVENT_NAME = 'wait/io/file/myisam/dfile')
                       AND (OBJECT_NAME LIKE '%t1.MYD'));
--#
-- source: suite/perfschema/t/func_file_io.test:51
SELECT (@before_count >= 0) as have_before_count;
--#
-- source: suite/perfschema/t/func_file_io.test:52
SELECT IF(@before_count > 0, 'Success', 'Failure') has_instrumentation;
--#
-- source: suite/perfschema/t/func_file_io.test:54
SELECT * FROM t1 WHERE id < 4;
--#
-- source: suite/perfschema/t/func_file_io.test:56
SET @after_count = (SELECT SUM(TIMER_WAIT)
                    FROM performance_schema.events_waits_history_long
                    WHERE (EVENT_NAME = 'wait/io/file/myisam/dfile')
                      AND (OBJECT_NAME LIKE '%t1.MYD') AND (1 = 1));
--#
-- source: suite/perfschema/t/func_file_io.test:61
SELECT (@after_count >= 0) as have_after_count;
--#
-- source: suite/perfschema/t/func_file_io.test:62
SELECT IF((@after_count - @before_count) > 0, 'Success', 'Failure') test_ff1_timed;
--#
-- source: suite/perfschema/t/func_file_io.test:64
UPDATE performance_schema.setup_instruments SET enabled='NO';
--#
-- source: suite/perfschema/t/func_file_io.test:66
SET @before_count = (SELECT SUM(TIMER_WAIT)
                     FROM performance_schema.events_waits_history_long
                     WHERE (EVENT_NAME = 'wait/io/file/myisam/dfile')
                       AND (OBJECT_NAME LIKE '%t1.MYD') AND (2 = 2));
--#
-- source: suite/perfschema/t/func_file_io.test:72
SELECT * FROM t1 WHERE id < 6;
--#
-- source: suite/perfschema/t/func_file_io.test:74
SET @after_count = (SELECT SUM(TIMER_WAIT)
                    FROM performance_schema.events_waits_history_long
                    WHERE (EVENT_NAME = 'wait/io/file/myisam/dfile')
                      AND (OBJECT_NAME LIKE '%t1.MYD') AND (3 = 3));
--#
-- source: suite/perfschema/t/func_file_io.test:80
SELECT IF((COALESCE(@after_count, 0) - COALESCE(@before_count, 0)) = 0, 'Success', 'Failure') test_ff2_timed;
--#
-- source: suite/perfschema/t/func_file_io.test:89
UPDATE performance_schema.setup_instruments SET timed = 'NO';
--#
-- source: suite/perfschema/t/func_file_io.test:95
SELECT * FROM t1 WHERE id > 4;
--#
-- source: suite/perfschema/t/func_file_io.test:97
SELECT * FROM performance_schema.events_waits_history_long
WHERE TIMER_WAIT != NULL
   OR TIMER_START != NULL
   OR TIMER_END != NULL;
--#
-- source: suite/perfschema/t/func_file_io.test:102
SELECT * FROM performance_schema.events_waits_history
WHERE TIMER_WAIT != NULL
   OR TIMER_START != NULL
   OR TIMER_END != NULL;
--#
-- source: suite/perfschema/t/func_file_io.test:107
SELECT * FROM performance_schema.events_waits_current
WHERE TIMER_WAIT != NULL
   OR TIMER_START != NULL
   OR TIMER_END != NULL;
--#
-- source: suite/perfschema/t/func_file_io.test:112
UPDATE performance_schema.setup_instruments SET timed = 'YES';
--#
-- source: suite/perfschema/t/func_file_io.test:123
SELECT SUM(COUNT_READ) AS sum_count_read,
       SUM(COUNT_WRITE) AS sum_count_write,
       SUM(SUM_NUMBER_OF_BYTES_READ) AS sum_num_bytes_read,
       SUM(SUM_NUMBER_OF_BYTES_WRITE) AS sum_num_bytes_write
FROM performance_schema.file_summary_by_instance
WHERE FILE_NAME LIKE CONCAT('%', @@tmpdir, '%') ORDER BY NULL;
--#
-- source: suite/perfschema/t/func_file_io.test:142
SELECT EVENT_NAME, COUNT_STAR, AVG_TIMER_WAIT, SUM_TIMER_WAIT
FROM performance_schema.events_waits_summary_global_by_event_name
WHERE COUNT_STAR > 0
ORDER BY SUM_TIMER_WAIT DESC
LIMIT 10;
--#
-- source: suite/perfschema/t/func_file_io.test:154
SELECT p.processlist_user, SUM(TIMER_WAIT) SUM_WAIT

FROM performance_schema.events_waits_history_long h
INNER JOIN performance_schema.threads p USING (THREAD_ID)
GROUP BY p.processlist_user
ORDER BY SUM_WAIT DESC
LIMIT 20;
--#
-- source: suite/perfschema/t/func_file_io.test:167
SELECT h.EVENT_NAME, SUM(h.TIMER_WAIT) TOTAL_WAIT
FROM performance_schema.events_waits_history_long h
INNER JOIN performance_schema.threads p USING (THREAD_ID)
WHERE p.PROCESSLIST_ID = 1
GROUP BY h.EVENT_NAME
HAVING TOTAL_WAIT > 0;
--#
-- source: suite/perfschema/t/func_file_io.test:180
SELECT p.processlist_user, h.operation, SUM(NUMBER_OF_BYTES) bytes
FROM performance_schema.events_waits_history_long h
INNER JOIN performance_schema.threads p USING (THREAD_ID)
GROUP BY p.processlist_user, h.operation
HAVING BYTES > 0
ORDER BY p.processlist_user, h.operation;
--#
-- source: suite/perfschema/t/func_file_io.test:192
show global status like "performance_schema_file_%_lost";
--#
-- source: suite/perfschema/t/func_mutex.test:14
UPDATE performance_schema.setup_instruments SET enabled = 'YES'
WHERE name LIKE 'wait/synch/mutex/%'
   OR name LIKE 'wait/synch/rwlock/%';
--#
-- source: suite/perfschema/t/func_mutex.test:23
select NAME from performance_schema.mutex_instances
  where NAME = 'wait/synch/mutex/sql/LOCK_open';
--#
-- source: suite/perfschema/t/func_mutex.test:50
CREATE TABLE t2 SELECT * FROM performance_schema.events_waits_history_long
                     WHERE (EVENT_NAME = 'wait/synch/mutex/sql/LOCK_table_cache');
--#
-- source: suite/perfschema/t/func_mutex.test:52
SET @before_count = (SELECT SUM(TIMER_WAIT) FROM t2);
--#
-- source: suite/perfschema/t/func_mutex.test:58
INSERT INTO t2 SELECT * FROM performance_schema.events_waits_history_long
                     WHERE (EVENT_NAME = 'wait/synch/mutex/sql/LOCK_table_cache');
--#
-- source: suite/perfschema/t/func_mutex.test:60
SET @after_count = (SELECT SUM(TIMER_WAIT) FROM t2);
--#
-- source: suite/perfschema/t/func_mutex.test:62
SELECT IF(@after_count < @before_count, 'Failue', 'Success') test_fm1_timed;
--#
-- source: suite/perfschema/t/func_mutex.test:66
UPDATE performance_schema.setup_instruments SET enabled = 'NO'
WHERE NAME = 'wait/synch/mutex/sql/LOCK_table_cache';
--#
-- source: suite/perfschema/t/func_mutex.test:75
SET @before_count = (SELECT SUM(TIMER_WAIT)
                     FROM performance_schema.events_waits_history_long
                     WHERE (EVENT_NAME = 'wait/synch/mutex/sql/LOCK_table_cache'));
--#
-- source: suite/perfschema/t/func_mutex.test:81
SET @after_count = (SELECT SUM(TIMER_WAIT)
                    FROM performance_schema.events_waits_history_long
                    WHERE (EVENT_NAME = 'wait/synch/mutex/sql/LOCK_table_cache'));
--#
-- source: suite/perfschema/t/func_mutex.test:85
SELECT IF((COALESCE(@after_count, 0) - COALESCE(@before_count, 0)) = 0, 'Success', 'Failure') test_fm2_timed;
--#
-- source: suite/perfschema/t/func_mutex.test:94
show global status like "performance_schema%_lost";
--#
-- source: suite/perfschema/t/gis_metadata_locks.test:3
drop table if exists gis;
--#
-- source: suite/perfschema/t/gis_metadata_locks.test:6
CREATE TABLE gis (
  g POLYGON SRID 4326 NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
--#
-- source: suite/perfschema/t/gis_metadata_locks.test:10
CREATE SPATIAL INDEX g_idx ON gis(g);
--#
-- source: suite/perfschema/t/gis_metadata_locks.test:14
INSERT INTO gis VALUES (
  ST_GeomFromText(
    'POLYGON((-165 -46,161 -70,-108 72,-165 -46))',
    4326,
    'axis-order=long-lat'
  )
);
--#
-- source: suite/perfschema/t/gis_metadata_locks.test:22
select OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, COLUMN_NAME,
  LOCK_TYPE, LOCK_DURATION, LOCK_STATUS
  from performance_schema.metadata_locks
  where OBJECT_TYPE = 'SRID';
--#
-- source: suite/perfschema/t/gis_metadata_locks.test:29
drop table gis;
--#
-- source: suite/perfschema/t/global_objects.test:10
select count(*) from performance_schema.setup_instruments
  where enabled='YES'
  and name like "wait/%";
--#
-- source: suite/perfschema/t/global_objects.test:15
select count(*) > 0 from performance_schema.mutex_instances;
--#
-- source: suite/perfschema/t/global_objects.test:16
select count(*) > 0 from performance_schema.rwlock_instances;
--#
-- source: suite/perfschema/t/global_objects.test:17
select count(*) > 0 from performance_schema.cond_instances;
--#
-- source: suite/perfschema/t/global_objects.test:18
select count(*) > 0 from performance_schema.socket_instances;
--#
-- source: suite/perfschema/t/global_objects.test:21
select NAME from performance_schema.mutex_instances
  where NAME = "wait/synch/mutex/sql/tz_LOCK";
--#
-- source: suite/perfschema/t/global_objects.test:23
select NAME from performance_schema.rwlock_instances
  where NAME = "wait/synch/rwlock/sql/LOCK_system_variables_hash";
--#
-- source: suite/perfschema/t/global_objects.test:25
select NAME from performance_schema.cond_instances
  where NAME = "wait/synch/cond/sql/COND_server_started";
--#
-- source: suite/perfschema/t/global_objects.test:27
select EVENT_NAME from performance_schema.socket_instances
  where EVENT_NAME = "wait/io/socket/sql/client_connection";
--#
-- source: suite/perfschema/t/global_read_lock.test:5
use performance_schema;
--#
-- source: suite/perfschema/t/global_read_lock.test:11
create user pfsuser@localhost;
--#
-- source: suite/perfschema/t/global_read_lock.test:12
grant SELECT, UPDATE, LOCK TABLES on performance_schema.* to pfsuser@localhost;
--#
-- source: suite/perfschema/t/global_read_lock.test:18
lock tables performance_schema.setup_instruments read;
--#
-- source: suite/perfschema/t/global_read_lock.test:24
lock tables performance_schema.setup_instruments write;
--#
-- source: suite/perfschema/t/global_read_lock.test:55
select event_name,
  left(source, locate(":", source)) as short_source,
  if(timer_end IS NULL, NULL, "SET") as timer_end,
  if(timer_wait IS NULL, NULL, "SET") as timer_wait,
  operation
  from performance_schema.events_waits_current
  where event_name like "wait/synch/cond/sql/MDL_context::COND_wait_status";
--#
-- source: suite/perfschema/t/global_read_lock.test:78
drop user pfsuser@localhost;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:17
select * from marker GROUP BY 1;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:21
select * from marker GROUP BY 2;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:24
select * from marker GROUP BY 1, 2, 3;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:27
select * from marker GROUP BY 3, 2, 1;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:31
select * from marker GROUP BY
  15, 16, 17,
  255, 256, 257,
  4095, 4096, 4097,
  65535, 65536, 65537,
  1048575, 1048576, 1048577,
  16777215, 16777216, 16777217,
  268435455, 268435456, 268435457,
  2147483647, 2147483648, 2147483649,
  4294967295;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:45
select * from marker GROUP BY ROLLUP(1);
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:48
select * from marker GROUP BY ROLLUP(1, 2, 3);
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:51
select * from marker GROUP BY CUBE(1);
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:54
select * from marker GROUP BY CUBE(1, 2, 3);
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:57
select * from marker ORDER BY 1;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:60
select * from marker ORDER BY 2;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:63
select * from marker ORDER BY 1, 2, 3;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:66
select * from marker ORDER BY 3, 2, 1;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:71
select * from marker GROUP BY 0;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:74
select * from marker GROUP BY +1;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:77
select * from marker GROUP BY -1;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:80
select * from marker GROUP BY 10000000000000000;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:83
select * from marker GROUP BY 1+0;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:86
select * from marker GROUP BY 1*1;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:89
select * from marker GROUP BY 1 << 1;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:92
select * from marker ORDER BY 0;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:95
select * from marker ORDER BY +1;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:98
select * from marker ORDER BY -1;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:101
select * from marker ORDER BY 10000000000000000;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:104
select * from marker ORDER BY 1+0;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:107
select * from marker ORDER BY 1*1;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:110
select * from marker ORDER BY 1 << 1;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:115
select * from marker GROUP BY 1, a, 3;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:118
select * from marker GROUP BY 1, (2+0), 3;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:121
select * from marker ORDER BY 1, a, 3;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:124
select * from marker ORDER BY 1, (2+0), 3;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:128
SELECT SQL_TEXT, DIGEST, DIGEST_TEXT
  FROM performance_schema.events_statements_history_long
  WHERE SQL_TEXT LIKE "%marker%"
  ORDER BY SQL_TEXT;
--#
-- source: suite/perfschema/t/group_by_order_by_digest.test:133
SELECT COUNT_STAR, DIGEST, DIGEST_TEXT
  FROM performance_schema.events_statements_summary_by_digest
  ORDER BY DIGEST_TEXT;
--#
-- source: suite/perfschema/t/histograms.test:13
update performance_schema.threads
  set INSTRUMENTED='NO'
  where PROCESSLIST_ID = connection_id();
--#
-- source: suite/perfschema/t/histograms.test:18
TRUNCATE TABLE performance_schema.events_statements_histogram_by_digest;
--#
-- source: suite/perfschema/t/histograms.test:19
TRUNCATE TABLE performance_schema.events_statements_histogram_global;
--#
-- source: suite/perfschema/t/histograms.test:26
select count(*) from performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/histograms.test:29
select count(*) from performance_schema.events_statements_histogram_global;
--#
-- source: suite/perfschema/t/histograms.test:31
select * from performance_schema.events_statements_histogram_global
  where COUNT_BUCKET > 0;
--#
-- source: suite/perfschema/t/histograms.test:34
select BUCKET_NUMBER, BUCKET_TIMER_LOW, BUCKET_TIMER_HIGH
  from performance_schema.events_statements_histogram_global
  where BUCKET_NUMBER <= 10
  order by BUCKET_NUMBER;
--#
-- source: suite/perfschema/t/histograms.test:39
select BUCKET_NUMBER, BUCKET_TIMER_LOW, BUCKET_TIMER_HIGH
  from performance_schema.events_statements_histogram_global
  where BUCKET_NUMBER >= 440
  order by BUCKET_NUMBER;
--#
-- source: suite/perfschema/t/histograms.test:44
select min(BUCKET_TIMER_HIGH/BUCKET_TIMER_LOW),
  max(BUCKET_TIMER_HIGH/BUCKET_TIMER_LOW)
  from performance_schema.events_statements_histogram_global
  where (BUCKET_NUMBER > 0) and (BUCKET_NUMBER < 449);
--#
-- source: suite/perfschema/t/histograms.test:51
select "A 1st statement" as marker_one;
--#
-- source: suite/perfschema/t/histograms.test:60
select count(*)
  from performance_schema.events_statements_histogram_by_digest
  where COUNT_BUCKET > 0;
--#
-- source: suite/perfschema/t/histograms.test:64
select DIGEST
  from performance_schema.events_statements_summary_by_digest
  where DIGEST_TEXT like "%marker_one%"
  into @digest_one;
--#
-- source: suite/perfschema/t/histograms.test:69
select count(*)
  from performance_schema.events_statements_histogram_by_digest
  where DIGEST = @digest_one;
--#
-- source: suite/perfschema/t/histograms.test:73
select BUCKET_NUMBER, BUCKET_TIMER_LOW, BUCKET_TIMER_HIGH
  from performance_schema.events_statements_histogram_by_digest
  where (BUCKET_NUMBER <= 10)
  and (DIGEST = @digest_one)
  order by BUCKET_NUMBER;
--#
-- source: suite/perfschema/t/histograms.test:79
select BUCKET_NUMBER, BUCKET_TIMER_LOW, BUCKET_TIMER_HIGH
  from performance_schema.events_statements_histogram_by_digest
  where (BUCKET_NUMBER >= 440)
  and (DIGEST = @digest_one)
  order by BUCKET_NUMBER;
--#
-- source: suite/perfschema/t/histograms.test:85
select min(BUCKET_TIMER_HIGH/BUCKET_TIMER_LOW),
  max(BUCKET_TIMER_HIGH/BUCKET_TIMER_LOW)
  from performance_schema.events_statements_histogram_by_digest
  where (BUCKET_NUMBER > 0) and (BUCKET_NUMBER < 449)
  and (DIGEST = @digest_one);
--#
-- source: suite/perfschema/t/histograms.test:92
select sum(COUNT_BUCKET)
  from performance_schema.events_statements_histogram_by_digest
  where DIGEST = @digest_one;
--#
-- source: suite/perfschema/t/histograms.test:96
select sum(COUNT_BUCKET)
  from performance_schema.events_statements_histogram_global;
--#
-- source: suite/perfschema/t/histograms.test:101
select "A 1st statement, again" as marker_one;
--#
-- source: suite/perfschema/t/histograms.test:115
select "A 1st statement, again and again" as marker_one;
--#
-- source: suite/perfschema/t/histograms.test:129
select "A 2nd statement" as marker_two;
--#
-- source: suite/perfschema/t/histograms.test:133
select DIGEST
  from performance_schema.events_statements_summary_by_digest
  where DIGEST_TEXT like "%marker_two%"
  into @digest_two;
--#
-- source: suite/perfschema/t/histograms.test:142
select sum(COUNT_BUCKET)
  from performance_schema.events_statements_histogram_by_digest
  where DIGEST = @digest_two;
--#
-- source: suite/perfschema/t/histograms.test:151
select "A 2nd statement, again" as marker_two;
--#
-- source: suite/perfschema/t/histograms.test:155
select sum(COUNT_BUCKET), max(COUNT_BUCKET_AND_LOWER)
  from performance_schema.events_statements_histogram_by_digest
  where DIGEST = @digest_one;
--#
-- source: suite/perfschema/t/histograms.test:159
select sum(COUNT_BUCKET), max(COUNT_BUCKET_AND_LOWER)
  from performance_schema.events_statements_histogram_by_digest
  where DIGEST = @digest_two;
--#
-- source: suite/perfschema/t/histograms.test:167
select sum(COUNT_BUCKET)
  from performance_schema.events_statements_histogram_by_digest
  where (DIGEST = @digest_one)
  into @sum_digest_one;
--#
-- source: suite/perfschema/t/histograms.test:172
select min(BUCKET_TIMER_LOW)
  from performance_schema.events_statements_histogram_by_digest
  where (DIGEST = @digest_one)
  and (COUNT_BUCKET > 0)
  into @min_digest_one;
--#
-- source: suite/perfschema/t/histograms.test:178
select BUCKET_TIMER_HIGH
  from performance_schema.events_statements_histogram_by_digest
  where (DIGEST = @digest_one)
  and (COUNT_BUCKET_AND_LOWER = @sum_digest_one)
  order by BUCKET_NUMBER
  limit 1
  into @max_digest_one;
--#
-- source: suite/perfschema/t/histograms.test:186
select DIGEST_TEXT,
  "Check quantile relative values" as check_title,
  (0 <= QUANTILE_95) as check_1,
  (QUANTILE_95 <= QUANTILE_99) as check_2,
  (QUANTILE_99 <= QUANTILE_999) as check_3
  from performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/histograms.test:193
select
  DIGEST_TEXT,
  "Check quantile values within bounds" as check_title,
  (0 <= @min_digest_one) as check_1,
  (@min_digest_one <= QUANTILE_95) as check_2,
  (QUANTILE_999 <= @max_digest_one) as check_3
  from performance_schema.events_statements_summary_by_digest
  where DIGEST = @digest_one;
--#
-- source: suite/perfschema/t/histograms.test:221
select count(*)
  from performance_schema.events_statements_histogram_by_digest
  where DIGEST = @digest_two;
--#
-- source: suite/perfschema/t/histograms.test:232
select DIGEST_TEXT, COUNT_STAR
  from performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/histograms.test:303
select "A 1st statement, another time" as marker_one;
--#
-- source: suite/perfschema/t/hostcache_ipv4_account_locked.test:15
CREATE USER 'user_locked'@'santa.claus.ipv4.example.com'
  IDENTIFIED BY 'user_locked_password';
--#
-- source: suite/perfschema/t/hostcache_ipv4_account_locked.test:22
select "Con1 is alive";
--#
-- source: suite/perfschema/t/hostcache_ipv4_account_locked.test:29
ALTER USER 'user_locked'@'santa.claus.ipv4.example.com' ACCOUNT LOCK;
--#
-- source: suite/perfschema/t/hostcache_ipv4_account_locked.test:47
ALTER USER 'user_locked'@'santa.claus.ipv4.example.com' ACCOUNT UNLOCK;
--#
-- source: suite/perfschema/t/hostcache_ipv4_account_locked.test:51
select "Con3 is alive";
--#
-- source: suite/perfschema/t/hostcache_ipv4_account_locked.test:59
DROP USER 'user_locked'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_addrinfo_again_allow.test:13
call mtr.add_suppression("santa.claus.ipv4.example.com");
--#
-- source: suite/perfschema/t/hostcache_ipv4_addrinfo_again_allow.test:19
create user 'root'@'192.0.2.4';
--#
-- source: suite/perfschema/t/hostcache_ipv4_addrinfo_again_allow.test:20
grant select on test.* to 'root'@'192.0.2.4';
--#
-- source: suite/perfschema/t/hostcache_ipv4_addrinfo_again_allow.test:31
select "Con2 is alive";
--#
-- source: suite/perfschema/t/hostcache_ipv4_addrinfo_again_allow.test:46
revoke select on test.* from 'root'@'192.0.2.4';
--#
-- source: suite/perfschema/t/hostcache_ipv4_addrinfo_again_allow.test:47
drop user 'root'@'192.0.2.4';
--#
-- source: suite/perfschema/t/hostcache_ipv4_addrinfo_good_allow.test:20
grant select on test.* to 'root'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_addrinfo_good_allow.test:46
revoke select on test.* from 'root'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_addrinfo_noname_allow.test:19
create user 'root'@'santa.claus.ipv4.example.com', 'root'@'192.0.2.4';
--#
-- source: suite/perfschema/t/hostcache_ipv4_auth_plugin.test:20
CREATE USER 'plug_dest'@'santa.claus.ipv4.example.com'
  IDENTIFIED BY 'plug_test_passwd';
--#
-- source: suite/perfschema/t/hostcache_ipv4_auth_plugin.test:22
GRANT SELECT ON test.* TO 'plug_dest'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_auth_plugin.test:68
GRANT PROXY ON 'plug_dest'@'santa.claus.ipv4.example.com'
  TO 'plug'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_auth_plugin.test:72
select "Con4 is alive";
--#
-- source: suite/perfschema/t/hostcache_ipv4_auth_plugin.test:73
select user();
--#
-- source: suite/perfschema/t/hostcache_ipv4_auth_plugin.test:80
REVOKE ALL PRIVILEGES ON *.* FROM 'plug_dest'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_auth_plugin.test:81
REVOKE PROXY ON 'plug_dest'@'santa.claus.ipv4.example.com'
  FROM 'plug'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_auth_plugin.test:83
DROP USER 'plug'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_auth_plugin.test:84
DROP USER 'plug_dest'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_blocked.test:17
select @@global.max_connect_errors into @saved_max_connect_errors;
--#
-- source: suite/perfschema/t/hostcache_ipv4_blocked.test:25
grant select on test.* to 'quota'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_blocked.test:99
select "Valid connection should reset SUM_CONNECT_ERROR counter" as message;
--#
-- source: suite/perfschema/t/hostcache_ipv4_blocked.test:152
revoke select on test.* from 'quota'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_blocked.test:153
drop user 'quota'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_max_con.test:19
create user 'quota'@'santa.claus.ipv4.example.com'
  with max_connections_per_hour 3;
--#
-- source: suite/perfschema/t/hostcache_ipv4_max_con.test:22
grant usage on *.* to 'quota'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_max_con.test:33
select "Con2a is alive";
--#
-- source: suite/perfschema/t/hostcache_ipv4_max_con.test:41
select "Con2b is alive";
--#
-- source: suite/perfschema/t/hostcache_ipv4_max_con.test:49
select "Con2c is alive";
--#
-- source: suite/perfschema/t/hostcache_ipv4_max_con.test:75
alter user 'quota'@'santa.claus.ipv4.example.com'
  with max_connections_per_hour 0;
--#
-- source: suite/perfschema/t/hostcache_ipv4_max_con.test:77
alter user 'quota'@'santa.claus.ipv4.example.com'
  with max_user_connections 3;
--#
-- source: suite/perfschema/t/hostcache_ipv4_max_con.test:82
select "Con7 is alive";
--#
-- source: suite/perfschema/t/hostcache_ipv4_max_con.test:89
select "Con3b is alive";
--#
-- source: suite/perfschema/t/hostcache_ipv4_max_con.test:96
select "Con3c is alive";
--#
-- source: suite/perfschema/t/hostcache_ipv4_max_con.test:125
alter user 'quota'@'santa.claus.ipv4.example.com'
  with max_user_connections 0;
--#
-- source: suite/perfschema/t/hostcache_ipv4_max_con.test:132
select "Con4a is alive";
--#
-- source: suite/perfschema/t/hostcache_ipv4_max_con.test:139
select "Con4b is alive";
--#
-- source: suite/perfschema/t/hostcache_ipv4_max_con.test:146
select "Con4c is alive";
--#
-- source: suite/perfschema/t/hostcache_ipv4_max_con.test:187
select "Con5b is alive";
--#
-- source: suite/perfschema/t/hostcache_ipv4_nameinfo_again_allow.test:19
create user 'root'@'192.0.2.4', 'root'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_nameinfo_again_allow.test:58
select "Con5 is alive";
--#
-- source: suite/perfschema/t/hostcache_ipv4_passwd.test:17
create user 'user_without'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_passwd.test:18
create user 'user_with'@'santa.claus.ipv4.example.com'
  identified by 'good_password';
--#
-- source: suite/perfschema/t/hostcache_ipv4_passwd.test:20
grant select on test.* to 'user_without'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_passwd.test:21
grant select on test.* to 'user_with'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_passwd.test:79
drop user 'user_with'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_passwd.test:80
drop user 'user_without'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_ssl.test:14
create user 'user_ssl'@'santa.claus.ipv4.example.com' REQUIRE SSL;
--#
-- source: suite/perfschema/t/hostcache_ipv4_ssl.test:15
create user 'user_ssl_x509'@'santa.claus.ipv4.example.com'
  identified by 'good_password'
  REQUIRE SUBJECT '/C=??/ST=??/L=??/
    O=No such thing/
    CN=Santa Claus/emailAddress=santa.claus@example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_ssl.test:20
grant select on test.* to 'user_ssl'@'santa.claus.ipv4.example.com',
  'user_ssl_x509'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_ssl.test:63
drop user 'user_ssl'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_ssl.test:64
drop user 'user_ssl_x509'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv4_temporary_account_locked.test:15
CREATE USER 'temporary_user_locked'@'santa.claus.ipv4.example.com'
  IDENTIFIED BY 'temporary_user_locked_password'
  FAILED_LOGIN_ATTEMPTS 3 PASSWORD_LOCK_TIME 4;
--#
-- source: suite/perfschema/t/hostcache_ipv4_temporary_account_locked.test:67
DROP USER 'temporary_user_locked'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_account_locked.test:16
CREATE USER 'user_locked'@'santa.claus.ipv6.example.com'
  IDENTIFIED BY 'user_locked_password';
--#
-- source: suite/perfschema/t/hostcache_ipv6_account_locked.test:30
ALTER USER 'user_locked'@'santa.claus.ipv6.example.com' ACCOUNT LOCK;
--#
-- source: suite/perfschema/t/hostcache_ipv6_account_locked.test:48
ALTER USER 'user_locked'@'santa.claus.ipv6.example.com' ACCOUNT UNLOCK;
--#
-- source: suite/perfschema/t/hostcache_ipv6_account_locked.test:60
DROP USER 'user_locked'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_addrinfo_again_allow.test:14
call mtr.add_suppression("santa.claus.ipv6.example.com");
--#
-- source: suite/perfschema/t/hostcache_ipv6_addrinfo_again_allow.test:20
create user 'root'@'2001:db8::6:6';
--#
-- source: suite/perfschema/t/hostcache_ipv6_addrinfo_again_allow.test:21
grant select on test.* to 'root'@'2001:db8::6:6';
--#
-- source: suite/perfschema/t/hostcache_ipv6_addrinfo_again_allow.test:47
revoke select on test.* from 'root'@'2001:db8::6:6';
--#
-- source: suite/perfschema/t/hostcache_ipv6_addrinfo_again_allow.test:48
drop user 'root'@'2001:db8::6:6';
--#
-- source: suite/perfschema/t/hostcache_ipv6_addrinfo_good_allow.test:20
create user 'root'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_addrinfo_good_allow.test:21
grant select on test.* to 'root'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_addrinfo_good_allow.test:47
revoke select on test.* from 'root'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_addrinfo_good_allow.test:48
drop user 'root'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_addrinfo_noname_allow.test:20
create user 'root'@'santa.claus.ipv6.example.com', 'root'@'2001:db8::6:6';
--#
-- source: suite/perfschema/t/hostcache_ipv6_auth_plugin.test:21
CREATE USER 'plug_dest'@'santa.claus.ipv6.example.com'
  IDENTIFIED BY 'plug_test_passwd';
--#
-- source: suite/perfschema/t/hostcache_ipv6_auth_plugin.test:23
GRANT SELECT ON test.* TO 'plug_dest'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_auth_plugin.test:69
GRANT PROXY ON 'plug_dest'@'santa.claus.ipv6.example.com'
  TO 'plug'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_auth_plugin.test:81
REVOKE ALL PRIVILEGES ON *.* FROM 'plug_dest'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_auth_plugin.test:82
REVOKE PROXY ON 'plug_dest'@'santa.claus.ipv6.example.com'
  FROM 'plug'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_auth_plugin.test:84
DROP USER 'plug'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_auth_plugin.test:85
DROP USER 'plug_dest'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_blocked.test:26
grant select on test.* to 'quota'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_blocked.test:153
revoke select on test.* from 'quota'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_blocked.test:154
drop user 'quota'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_max_con.test:20
create user 'quota'@'santa.claus.ipv6.example.com' with max_connections_per_hour 3;
--#
-- source: suite/perfschema/t/hostcache_ipv6_max_con.test:22
grant usage on *.* to 'quota'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_max_con.test:75
alter user 'quota'@'santa.claus.ipv6.example.com'
  with max_connections_per_hour 0;
--#
-- source: suite/perfschema/t/hostcache_ipv6_max_con.test:77
alter user 'quota'@'santa.claus.ipv6.example.com'
  with max_user_connections 3;
--#
-- source: suite/perfschema/t/hostcache_ipv6_max_con.test:125
alter user 'quota'@'santa.claus.ipv6.example.com'
  with max_user_connections 0;
--#
-- source: suite/perfschema/t/hostcache_ipv6_nameinfo_again_allow.test:20
create user 'root'@'2001:db8::6:6', 'root'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_passwd.test:15
create user 'user_without'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_passwd.test:16
create user 'user_with'@'santa.claus.ipv6.example.com'
  identified by 'good_password';
--#
-- source: suite/perfschema/t/hostcache_ipv6_passwd.test:18
grant select on test.* to 'user_without'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_passwd.test:19
grant select on test.* to 'user_with'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_passwd.test:77
drop user 'user_with'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_passwd.test:78
drop user 'user_without'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_ssl.test:15
create user 'user_ssl'@'santa.claus.ipv6.example.com' REQUIRE SSL;
--#
-- source: suite/perfschema/t/hostcache_ipv6_ssl.test:16
create user 'user_ssl_x509'@'santa.claus.ipv6.example.com'
  identified by 'good_password'
  REQUIRE SUBJECT '/C=??/ST=??/L=??/
    O=No such thing/
    CN=Santa Claus/emailAddress=santa.claus@example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_ssl.test:21
grant select on test.* to 'user_ssl'@'santa.claus.ipv6.example.com',
  'user_ssl_x509'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_ssl.test:64
drop user 'user_ssl'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_ssl.test:65
drop user 'user_ssl_x509'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_ipv6_temporary_account_locked.test:16
CREATE USER 'temporary_user_locked'@'santa.claus.ipv6.example.com'
  IDENTIFIED BY 'temporary_user_locked_password'
  FAILED_LOGIN_ATTEMPTS 3 PASSWORD_LOCK_TIME 4;
--#
-- source: suite/perfschema/t/hostcache_ipv6_temporary_account_locked.test:68
DROP USER 'temporary_user_locked'@'santa.claus.ipv6.example.com';
--#
-- source: suite/perfschema/t/hostcache_peer_addr.test:14
show global status like "connection_errors_%";
--#
-- source: suite/perfschema/t/idx_accounts.test:7
create user foo@localhost;
--#
-- source: suite/perfschema/t/idx_accounts.test:8
grant ALL on *.* to foo@localhost;
--#
-- source: suite/perfschema/t/idx_accounts.test:24
drop user foo@localhost;
--#
-- source: suite/perfschema/t/idx_compare_ees_by_account_by_error.test:18
SET @pfs_columns = "USER, HOST, ERROR_NUMBER";
--#
-- source: suite/perfschema/t/idx_compare_ees_by_host_by_error.test:18
SET @pfs_columns = "HOST, ERROR_NUMBER";
--#
-- source: suite/perfschema/t/idx_compare_ees_by_thread_by_error.test:25
SET @pfs_columns = "THREAD_ID, ERROR_NUMBER";
--#
-- source: suite/perfschema/t/idx_compare_ees_by_user_by_error.test:18
SET @pfs_columns = "USER, ERROR_NUMBER";
--#
-- source: suite/perfschema/t/idx_compare_ees_global_by_error.test:18
SET @pfs_columns = "ERROR_NUMBER";
--#
-- source: suite/perfschema/t/idx_compare_esms_by_digest.test:15
truncate performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/idx_compare_esms_by_digest.test:39
SET @pfs_columns = "SCHEMA_NAME, DIGEST, DIGEST_TEXT";
--#
-- source: suite/perfschema/t/idx_compare_events_waits_current.test:18
update performance_schema.setup_consumers
  set enabled = 'NO' where name = 'global_instumentation';
--#
-- source: suite/perfschema/t/idx_compare_events_waits_current.test:23
update performance_schema.setup_consumers
  set enabled = 'YES' where name = 'global_instumentation';
--#
-- source: suite/perfschema/t/idx_compare_file_instances.test:25
SET @target_name = @file_name;
--#
-- source: suite/perfschema/t/idx_compare_host_cache.test:21
CREATE USER 'user4'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/idx_compare_host_cache.test:22
GRANT SELECT ON test.* TO 'user4'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/idx_compare_host_cache.test:27
SELECT "Con4 is alive" AS "";
--#
-- source: suite/perfschema/t/idx_compare_host_cache.test:28
SELECT current_user() AS "";
--#
-- source: suite/perfschema/t/idx_compare_host_cache.test:40
SET @pfs_columns = "IP, HOST";
--#
-- source: suite/perfschema/t/idx_compare_host_cache.test:54
REVOKE SELECT ON test.* FROM 'user4'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/idx_compare_host_cache.test:55
DROP USER 'user4'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/idx_compare_metadata_locks.test:41
select count(*) = 1 from performance_schema.events_waits_current
  where event_name = 'wait/lock/metadata/sql/mdl'
  and object_name = 't1';
--#
-- source: suite/perfschema/t/idx_compare_mutex_instances.test:20
SELECT THREAD_ID INTO @innodb_stats_thread_id
FROM performance_schema.threads WHERE name = 'thread/innodb/dict_stats_thread';
--#
-- source: suite/perfschema/t/idx_compare_mutex_instances.test:37
select count(*) = 1 from performance_schema.events_waits_current
  where event_name = 'wait/lock/metadata/sql/mdl'
  and object_name = 't1'
  and thread_id != @innodb_stats_thread_id;
--#
-- source: suite/perfschema/t/idx_compare_mutex_instances.test:46
INTO @object_instance_begin, @target_id
  FROM performance_schema.mutex_instances
  WHERE name = 'wait/synch/mutex/sql/MDL_wait::LOCK_wait_status'
  AND locked_by_thread_id IS NOT NULL
  AND locked_by_thread_id != @innodb_stats_thread_id LIMIT 1;
--#
-- source: suite/perfschema/t/idx_compare_mutex_instances.test:52
UPDATE performance_schema.threads SET instrumented = 'NO';
--#
-- source: suite/perfschema/t/idx_compare_prepared_statements_instances.test:21
INTO @object_instance_begin, @target_statement_id, @target_thread_id, @target_event_id
  FROM performance_schema.prepared_statements_instances
  WHERE STATEMENT_NAME = 'st2' LIMIT 1;
--#
-- source: suite/perfschema/t/idx_compare_prepared_statements_instances.test:35
SET @target_id = @target_statement_id;
--#
-- source: suite/perfschema/t/idx_compare_replication_applier_configuration.test:11
select * from performance_schema.replication_applier_configuration;
--#
-- source: suite/perfschema/t/idx_compare_replication_applier_configuration.test:13
set @pfs_columns = "*";
--#
-- source: suite/perfschema/t/idx_compare_replication_applier_status.test:11
SET @old_replica_parallel_workers= @@global.replica_parallel_workers;
--#
-- source: suite/perfschema/t/idx_compare_replication_applier_status.test:17
SELECT COUNT_TRANSACTIONS_RETRIES INTO @old_count_transactions_retries FROM
performance_schema.replication_applier_status;
--#
-- source: suite/perfschema/t/idx_compare_replication_applier_status.test:22
select CHANNEL_NAME, SERVICE_STATE, REMAINING_DELAY,
COUNT_TRANSACTIONS_RETRIES -  @old_count_transactions_retries as should_be_zero FROM
performance_schema.replication_applier_status;
--#
-- source: suite/perfschema/t/idx_compare_replication_applier_status_by_coordinator.test:18
select count(*) from performance_schema.replication_applier_status_by_coordinator;
--#
-- source: suite/perfschema/t/idx_compare_replication_applier_status_by_coordinator.test:20
select THREAD_ID
  into @coordinator_thread_id
  from performance_schema.replication_applier_status_by_coordinator
  limit 1;
--#
-- source: suite/perfschema/t/idx_compare_replication_applier_status_by_coordinator.test:26
select NAME from performance_schema.threads
  where THREAD_ID = @coordinator_thread_id;
--#
-- source: suite/perfschema/t/idx_compare_replication_applier_status_by_coordinator.test:31
set @pfs_columns = "CHANNEL_NAME, THREAD_ID, SERVICE_STATE";
--#
-- source: suite/perfschema/t/idx_compare_replication_applier_status_by_coordinator.test:43
SET @target_id = @coordinator_thread_id;
--#
-- source: suite/perfschema/t/idx_compare_replication_applier_status_by_worker.test:18
select THREAD_ID
  into @worker_thread_id
  from performance_schema.replication_applier_status_by_worker
  where WORKER_ID = 1
  limit 1;
--#
-- source: suite/perfschema/t/idx_compare_replication_applier_status_by_worker.test:25
select NAME from performance_schema.threads
  where THREAD_ID = @worker_thread_id;
--#
-- source: suite/perfschema/t/idx_compare_replication_applier_status_by_worker.test:31
SET @pfs_columns = "CHANNEL_NAME, WORKER_ID, THREAD_ID";
--#
-- source: suite/perfschema/t/idx_compare_replication_applier_status_by_worker.test:43
SET @target_id = @worker_thread_id;
--#
-- source: suite/perfschema/t/idx_compare_replication_connection_configuration.test:20
SET @pfs_columns = "*";
--#
-- source: suite/perfschema/t/idx_compare_replication_connection_status.test:18
select THREAD_ID
  into @worker_thread_id
  from performance_schema.replication_connection_status
  limit 1;
--#
-- source: suite/perfschema/t/idx_compare_replication_connection_status.test:33
SET @pfs_columns = "CHANNEL_NAME, GROUP_NAME, SOURCE_UUID, THREAD_ID, SERVICE_STATE";
--#
-- source: suite/perfschema/t/idx_compare_rwlock_instances.test:18
INTO @object_instance_begin, @target_id
  FROM performance_schema.rwlock_instances
  WHERE name = '$target_name' LIMIT 1;
--#
-- source: suite/perfschema/t/idx_compare_setup_actors.test:14
insert into performance_schema.setup_actors values ("localhost","user1","%",'YES','YES');
--#
-- source: suite/perfschema/t/idx_compare_setup_actors.test:15
insert into performance_schema.setup_actors values ("localhost","user2","%",'YES','YES');
--#
-- source: suite/perfschema/t/idx_compare_setup_actors.test:16
insert into performance_schema.setup_actors values ("localhost","user3","%",'YES','YES');
--#
-- source: suite/perfschema/t/idx_compare_setup_actors.test:20
TRUNCATE performance_schema.setup_actors;
--#
-- source: suite/perfschema/t/idx_compare_setup_actors.test:21
INSERT INTO performance_schema.setup_actors VALUES ('%', '%', '%', 'YES', 'YES');
--#
-- source: suite/perfschema/t/idx_compare_socket_instances.test:16
INTO @object_instance_begin, @target_id, @target_ip, @target_port
  FROM performance_schema.socket_instances
  WHERE event_name = 'wait/io/socket/sql/server_tcpip_socket';
--#
-- source: suite/perfschema/t/idx_cond_instances.test:12
select OBJECT_INSTANCE_BEGIN, NAME from performance_schema.cond_instances
  limit 1
  into @oib, @name;
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:8
show create table performance_schema.data_lock_waits;
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:22
create database explain_test_db;
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:40
insert into explain_test_db.explain_test_table values (1, 100), (1995, 200);
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:43
select * from explain_test_db.explain_test_table where a <= 1990 for update;
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:52
insert into explain_test_db.explain_test_table values (2, 150), (1998, 250);
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:68
create table explain_test_db.noise_table(a int, b int, PRIMARY KEY (a, b)) engine=innodb;
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:69
insert into explain_test_db.noise_table
  values (1, 100), (2, 200), (3, 300), (5, 500);
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:72
select * from explain_test_db.noise_table where a >= 2 for update;
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:81
insert into explain_test_db.noise_table values (4, 400);
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:93
select * from performance_schema.threads;
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:105
select count(*) >= 2 from performance_schema.data_lock_waits;
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:108
select ENGINE, ENGINE_LOCK_ID, ENGINE_TRANSACTION_ID, THREAD_ID, EVENT_ID
  from performance_schema.data_locks
  where OBJECT_NAME='explain_test_table' and LOCK_STATUS='WAITING'
  into @engine, @requesting_lock_id, @requesting_trx_id,
  @requesting_thread_id, @requesting_event_id;
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:116
select
  BLOCKING_ENGINE_LOCK_ID,
  BLOCKING_ENGINE_TRANSACTION_ID,
  BLOCKING_THREAD_ID,
  BLOCKING_EVENT_ID
  from performance_schema.data_lock_waits
  where (upper(ENGINE) = upper(@engine))
    and (REQUESTING_ENGINE_LOCK_ID = @requesting_lock_id)
  into @blocking_lock_id, @blocking_trx_id, @blocking_thread_id, @blocking_event_id;
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:128
select @engine,
    @requesting_lock_id,
    @requesting_trx_id,
    @requesting_thread_id,
    @requesting_event_id,
    @blocking_lock_id,
    @blocking_trx_id,
    @blocking_thread_id,
    @blocking_event_id;
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:140
select @engine,
  @requesting_lock_id is null,
  @requesting_trx_id is null,
  @requesting_thread_id is null,
  @requesting_event_id is null,
  @blocking_lock_id is null,
  @blocking_trx_id is null,
  @blocking_thread_id is null,
  @blocking_event_id is null;
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:167
select BLOCKING_ENGINE_LOCK_ID = @blocking_lock_id,
       REQUESTING_ENGINE_LOCK_ID = @requesting_lock_id,
       ENGINE = @engine
  from performance_schema.data_lock_waits
  where (ENGINE = @engine)
  and (REQUESTING_ENGINE_LOCK_ID = @requesting_lock_id)
  and (BLOCKING_ENGINE_LOCK_ID = @blocking_lock_id);
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:190
select BLOCKING_ENGINE_LOCK_ID = @blocking_lock_id
  from performance_schema.data_lock_waits
  where (ENGINE = @engine)
  and (REQUESTING_ENGINE_LOCK_ID = @requesting_lock_id);
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:210
select REQUESTING_ENGINE_LOCK_ID = @requesting_lock_id
  from performance_schema.data_lock_waits
  where (ENGINE = @engine)
  and (BLOCKING_ENGINE_LOCK_ID = @blocking_lock_id);
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:230
select BLOCKING_ENGINE_LOCK_ID = @blocking_lock_id
  from performance_schema.data_lock_waits
  where (ENGINE = @engine)
  and (REQUESTING_ENGINE_TRANSACTION_ID = @requesting_trx_id);
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:250
select REQUESTING_ENGINE_LOCK_ID = @requesting_lock_id
  from performance_schema.data_lock_waits
  where (ENGINE = @engine)
  and (BLOCKING_ENGINE_TRANSACTION_ID = @blocking_trx_id);
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:270
select BLOCKING_ENGINE_LOCK_ID = @blocking_lock_id
  from performance_schema.data_lock_waits
  where (REQUESTING_THREAD_ID = @requesting_thread_id)
  and (REQUESTING_EVENT_ID = @requesting_event_id);
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:290
select REQUESTING_ENGINE_LOCK_ID = @requesting_lock_id
  from performance_schema.data_lock_waits
  where (BLOCKING_THREAD_ID = @blocking_thread_id)
  and (BLOCKING_EVENT_ID = @blocking_event_id);
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:318
drop table explain_test_db.explain_test_table;
--#
-- source: suite/perfschema/t/idx_data_lock_waits.test:319
drop database explain_test_db;
--#
-- source: suite/perfschema/t/idx_data_locks.test:38
update explain_test_db.explain_test_table set b=b+1;
--#
-- source: suite/perfschema/t/idx_data_locks.test:46
select ENGINE, ENGINE_LOCK_ID, ENGINE_TRANSACTION_ID, THREAD_ID, EVENT_ID,
  PARTITION_NAME, SUBPARTITION_NAME
  from performance_schema.data_locks
  where OBJECT_NAME = 'explain_test_table'
  and LOCK_TYPE = 'RECORD' and LOCK_DATA = '1, 100'
  into @engine, @lock_id, @trx_id, @thread_id, @event_id, @part, @subpart;
--#
-- source: suite/perfschema/t/idx_data_locks.test:57
select @engine is null,
       @lock_id is null,
       @trx_id is null,
       @thread_id is null,
       @event_id is null,
       @part, @subpart;
--#
-- source: suite/perfschema/t/idx_ees_by_thread_by_error.test:12
select connection_id() into @conid;
--#
-- source: suite/perfschema/t/idx_ees_by_thread_by_error.test:14
select thread_id from performance_schema.threads
  where PROCESSLIST_ID = @conid
  into @tid;
--#
-- source: suite/perfschema/t/idx_esmh_by_digest.test:11
use explain_test_db;
--#
-- source: suite/perfschema/t/idx_esmh_by_digest.test:18
select digest from performance_schema.events_statements_histogram_by_digest
  where SCHEMA_NAME = 'explain_test_db' limit 1
  into @digest;
--#
-- source: suite/perfschema/t/idx_esms_by_digest.test:17
select digest from performance_schema.events_statements_summary_by_digest
  where SCHEMA_NAME = 'explain_test_db' limit 1
  into @digest;
--#
-- source: suite/perfschema/t/idx_esms_by_program.test:10
create table explain_test_table(c int);
--#
-- source: suite/perfschema/t/idx_events_stages_history_long.test:5
show create table performance_schema.events_stages_history_long;
--#
-- source: suite/perfschema/t/idx_events_stages_history_long.test:7
select * from INFORMATION_SCHEMA.STATISTICS
  where TABLE_SCHEMA = "performance_schema"
  and TABLE_NAME = "events_stages_history_long";
--#
-- source: suite/perfschema/t/idx_events_statements_history_long.test:5
show create table performance_schema.events_statements_history_long;
--#
-- source: suite/perfschema/t/idx_events_statements_history_long.test:7
select * from INFORMATION_SCHEMA.STATISTICS
  where TABLE_SCHEMA = "performance_schema"
  and TABLE_NAME = "events_statements_history_long";
--#
-- source: suite/perfschema/t/idx_events_transactions_history_long.test:5
show create table performance_schema.events_transactions_history_long;
--#
-- source: suite/perfschema/t/idx_events_transactions_history_long.test:7
select * from INFORMATION_SCHEMA.STATISTICS
  where TABLE_SCHEMA = "performance_schema"
  and TABLE_NAME = "events_transactions_history_long";
--#
-- source: suite/perfschema/t/idx_events_waits_current.test:13
create table explain_test_db.t1 (c int);
--#
-- source: suite/perfschema/t/idx_events_waits_current.test:14
insert into explain_test_db.t1 values ('1');
--#
-- source: suite/perfschema/t/idx_events_waits_history_long.test:5
show create table performance_schema.events_waits_history_long;
--#
-- source: suite/perfschema/t/idx_events_waits_history_long.test:7
select * from INFORMATION_SCHEMA.STATISTICS
  where TABLE_SCHEMA = "performance_schema"
  and TABLE_NAME = "events_waits_history_long";
--#
-- source: suite/perfschema/t/idx_ews_by_instance.test:12
select OBJECT_INSTANCE_BEGIN from performance_schema.events_waits_summary_by_instance limit 1
  into @oib;
--#
-- source: suite/perfschema/t/idx_ews_by_instance.test:14
select EVENT_NAME from performance_schema.events_waits_summary_by_instance limit 1
  into @ename;
--#
-- source: suite/perfschema/t/idx_ews_by_thread_by_event_name.test:18
explain select THREAD_ID, EVENT_NAME
  from performance_schema.events_waits_summary_by_thread_by_event_name
  where THREAD_ID = 1;
--#
-- source: suite/perfschema/t/idx_ews_by_thread_by_event_name.test:24
explain select *
  from performance_schema.events_waits_summary_by_thread_by_event_name
  where THREAD_ID > 1;
--#
-- source: suite/perfschema/t/idx_ews_by_thread_by_event_name.test:30
explain select *
  from performance_schema.events_waits_summary_by_thread_by_event_name
  where THREAD_ID < 1;
--#
-- source: suite/perfschema/t/idx_ews_by_thread_by_event_name.test:36
explain select THREAD_ID, EVENT_NAME
  from performance_schema.events_waits_summary_by_thread_by_event_name
  where THREAD_ID = 1 and EVENT_NAME = "impossible";
--#
-- source: suite/perfschema/t/idx_ews_by_thread_by_event_name.test:42
explain select THREAD_ID, EVENT_NAME
  from performance_schema.events_waits_summary_by_thread_by_event_name
  where THREAD_ID = 99999 and EVENT_NAME = "wait/lock/table/sql/handler";
--#
-- source: suite/perfschema/t/idx_ews_by_thread_by_event_name.test:48
explain select THREAD_ID, EVENT_NAME
  from performance_schema.events_waits_summary_by_thread_by_event_name
  where THREAD_ID = 1 and EVENT_NAME = "wait/lock/table/sql/handler";
--#
-- source: suite/perfschema/t/idx_ews_by_thread_by_event_name.test:56
select EVENT_NAME, COUNT_STAR
  from performance_schema.events_waits_summary_by_thread_by_event_name
  where thread_id = @tid and EVENT_NAME = "wait/lock/table/sql/handler";
--#
-- source: suite/perfschema/t/idx_file_instances.test:12
select FILE_NAME, EVENT_NAME from performance_schema.file_instances
  limit 1
  into @fname, @ename;
--#
-- source: suite/perfschema/t/idx_fs_by_instance.test:12
select OBJECT_INSTANCE_BEGIN from performance_schema.file_summary_by_instance limit 1
  into @oib;
--#
-- source: suite/perfschema/t/idx_fs_by_instance.test:14
select FILE_NAME from performance_schema.file_summary_by_instance limit 1
  into @fname;
--#
-- source: suite/perfschema/t/idx_fs_by_instance.test:16
select EVENT_NAME from performance_schema.file_summary_by_instance limit 1
  into @ename;
--#
-- source: suite/perfschema/t/idx_global_variable_attributes.test:5
show create table performance_schema.global_variable_attributes;
--#
-- source: suite/perfschema/t/idx_global_variable_attributes.test:7
select * from INFORMATION_SCHEMA.STATISTICS
  where TABLE_SCHEMA = "performance_schema"
  and TABLE_NAME = "global_variable_attributes";
--#
-- source: suite/perfschema/t/idx_innodb_redo_log_files.test:5
show create table performance_schema.innodb_redo_log_files;
--#
-- source: suite/perfschema/t/idx_innodb_redo_log_files.test:7
select * from INFORMATION_SCHEMA.STATISTICS
  where TABLE_SCHEMA = "performance_schema"
  and TABLE_NAME = "innodb_redo_log_files";
--#
-- source: suite/perfschema/t/idx_joins.test:14
EXPLAIN SELECT * FROM (users AS t1 INNER JOIN hosts AS t2 ON (t2.host = t1.user));
--#
-- source: suite/perfschema/t/idx_joins.test:17
SELECT COUNT(*) FROM (users AS t1 INNER JOIN hosts AS t2 ON (t2.host = t1.user));
--#
-- source: suite/perfschema/t/idx_joins.test:24
EXPLAIN SELECT * FROM (file_instances AS t1 INNER JOIN session_variables AS t2 ON (t2.variable_value = t1.file_name));
--#
-- source: suite/perfschema/t/idx_joins.test:27
SELECT COUNT(*) FROM (file_instances AS t1 INNER JOIN session_variables AS t2 ON (t2.variable_value = t1.file_name));
--#
-- source: suite/perfschema/t/idx_keyring_component_status.test:5
show create table performance_schema.keyring_component_status;
--#
-- source: suite/perfschema/t/idx_keyring_component_status.test:7
select * from INFORMATION_SCHEMA.STATISTICS
  where TABLE_SCHEMA = "performance_schema"
  and TABLE_NAME = "keyring_component_status";
--#
-- source: suite/perfschema/t/idx_keyring_keys.test:5
show create table performance_schema.keyring_keys;
--#
-- source: suite/perfschema/t/idx_keyring_keys.test:7
select * from INFORMATION_SCHEMA.STATISTICS
  where TABLE_SCHEMA = "performance_schema"
  and TABLE_NAME = "keyring_keys";
--#
-- source: suite/perfschema/t/idx_metadata_locks.test:17
create table explain_test_db.explain_test_table(a int);
--#
-- source: suite/perfschema/t/idx_metadata_locks.test:23
select OBJECT_INSTANCE_BEGIN, OWNER_THREAD_ID, OWNER_EVENT_ID
   from performance_schema.metadata_locks
   where OBJECT_TYPE = 'TABLE'
   and OBJECT_SCHEMA = 'explain_test_db'
   and OBJECT_NAME = 'explain_test_table'
   and LOCK_STATUS = 'GRANTED'
   into @oib, @o_tid, @o_eid;
--#
-- source: suite/perfschema/t/idx_metadata_locks.test:32
select @oib is not null, @o_tid is not null, @o_eid is not null;
--#
-- source: suite/perfschema/t/idx_mutex_instances.test:13
create table explain_test_db.explain_test_table (c int);
--#
-- source: suite/perfschema/t/idx_mutex_instances.test:21
insert into explain_test_db.explain_test_table values ('1');
--#
-- source: suite/perfschema/t/idx_mutex_instances.test:26
select OBJECT_INSTANCE_BEGIN, NAME, LOCKED_BY_THREAD_ID
  from performance_schema.mutex_instances
  where LOCKED_BY_THREAD_ID is not NULL
  limit 1
  into @oib, @name, @lbtid;
--#
-- source: suite/perfschema/t/idx_performance_timers.test:5
show create table performance_schema.performance_timers;
--#
-- source: suite/perfschema/t/idx_performance_timers.test:7
select * from INFORMATION_SCHEMA.STATISTICS
  where TABLE_SCHEMA = "performance_schema"
  and TABLE_NAME = "performance_timers";
--#
-- source: suite/perfschema/t/idx_persisted_variables.test:5
show create table performance_schema.persisted_variables;
--#
-- source: suite/perfschema/t/idx_persisted_variables.test:7
select * from INFORMATION_SCHEMA.STATISTICS
  where TABLE_SCHEMA = "performance_schema"
  and TABLE_NAME = "persisted_variables";
--#
-- source: suite/perfschema/t/idx_replication_applier_status_by_coordinator.test:25
select CHANNEL_NAME, THREAD_ID
  from performance_schema.replication_applier_status_by_coordinator
  limit 1
  into @c_name, @t_id;
--#
-- source: suite/perfschema/t/idx_replication_applier_status_by_worker.test:26
select CHANNEL_NAME, WORKER_ID, THREAD_ID
  from performance_schema.replication_applier_status_by_worker
  where WORKER_ID = 1
  into @c_name, @w_id, @t_id;
--#
-- source: suite/perfschema/t/idx_replication_applier_status_by_worker.test:32
select @c_name, @w_id, @t_id is not null;
--#
-- source: suite/perfschema/t/idx_replication_connection_status.test:19
select THREAD_ID from performance_schema.replication_connection_status
  where CHANNEL_NAME = "channel_1"
  into @tid;
--#
-- source: suite/perfschema/t/idx_replication_group_member_stats.test:5
show create table performance_schema.replication_group_member_stats;
--#
-- source: suite/perfschema/t/idx_replication_group_member_stats.test:7
select * from INFORMATION_SCHEMA.STATISTICS
  where TABLE_SCHEMA = "performance_schema"
  and TABLE_NAME = "replication_group_member_stats";
--#
-- source: suite/perfschema/t/idx_replication_group_members.test:5
show create table performance_schema.replication_group_members;
--#
-- source: suite/perfschema/t/idx_replication_group_members.test:7
select * from INFORMATION_SCHEMA.STATISTICS
  where TABLE_SCHEMA = "performance_schema"
  and TABLE_NAME = "replication_group_members";
--#
-- source: suite/perfschema/t/idx_rwlock_instances.test:12
select OBJECT_INSTANCE_BEGIN, NAME from performance_schema.rwlock_instances
  limit 1
  into @oib, @name;
--#
-- source: suite/perfschema/t/idx_rwlock_instances.test:17
select WRITE_LOCKED_BY_THREAD_ID  from performance_schema.rwlock_instances
  where WRITE_LOCKED_BY_THREAD_ID  is not NULL
  limit 1
  into @wlbtid;
--#
-- source: suite/perfschema/t/idx_session_account_connect_attrs.test:12
select PROCESSLIST_ID from performance_schema.session_account_connect_attrs limit 1
  into @plid;
--#
-- source: suite/perfschema/t/idx_session_connect_attrs.test:12
select PROCESSLIST_ID from performance_schema.session_connect_attrs limit 1
  into @plid;
--#
-- source: suite/perfschema/t/idx_setup_actors.test:3
insert into performance_schema.setup_actors values ("host1","user1","%",'YES','YES');
--#
-- source: suite/perfschema/t/idx_setup_actors.test:4
insert into performance_schema.setup_actors values ("host2","user1","%",'YES','YES');
--#
-- source: suite/perfschema/t/idx_setup_actors.test:5
insert into performance_schema.setup_actors values ("host3","user1","%",'YES','YES');
--#
-- source: suite/perfschema/t/idx_setup_actors.test:11
explain select HOST, USER, `ROLE`
  from performance_schema.setup_actors
  where HOST = 'host1';
--#
-- source: suite/perfschema/t/idx_setup_actors.test:17
explain select *
  from performance_schema.setup_actors
  where HOST = 'host1' and USER = 'user1';
--#
-- source: suite/perfschema/t/idx_setup_actors.test:23
explain select *
  from performance_schema.setup_actors
  where HOST = 'host1' and USER = 'user1'
        and `ROLE` = 'norole';
--#
-- source: suite/perfschema/t/idx_setup_actors.test:30
explain select HOST, USER, `ROLE`
  from performance_schema.setup_actors
  where HOST = 'nohost' and USER = 'user1'
        and `ROLE` = '%';
--#
-- source: suite/perfschema/t/idx_setup_actors.test:37
explain select HOST, USER, `ROLE`
  from performance_schema.setup_actors
  where HOST = 'host1' and USER = 'nouser'
        and `ROLE` = '%';
--#
-- source: suite/perfschema/t/idx_setup_actors.test:44
explain select HOST, USER, `ROLE`
  from performance_schema.setup_actors
  where HOST = 'host1' and USER = 'user1'
        and `ROLE` = '%';
--#
-- source: suite/perfschema/t/idx_setup_actors.test:53
select ENABLED, HISTORY
  from performance_schema.setup_actors
  where HOST = 'TBALE' and USER = 'user1'
        and `ROLE` = '%';
--#
-- source: suite/perfschema/t/idx_setup_actors.test:58
show session status like "handler_read%";
--#
-- source: suite/perfschema/t/idx_setup_actors.test:60
select ENABLED, HISTORY
  from performance_schema.setup_actors
  where HOST = 'host1' and USER = 'user1'
        and `ROLE` = '%';
--#
-- source: suite/perfschema/t/idx_setup_actors.test:67
delete from performance_schema.setup_actors where user = 'user1';
--#
-- source: suite/perfschema/t/idx_setup_loggers.test:5
show create table performance_schema.setup_loggers;
--#
-- source: suite/perfschema/t/idx_setup_loggers.test:7
select * from INFORMATION_SCHEMA.STATISTICS
  where TABLE_SCHEMA = "performance_schema"
  and TABLE_NAME = "setup_loggers";
--#
-- source: suite/perfschema/t/idx_show_status.test:3
truncate performance_schema.status_by_account;
--#
-- source: suite/perfschema/t/idx_show_status.test:4
truncate performance_schema.status_by_host;
--#
-- source: suite/perfschema/t/idx_show_status.test:5
truncate performance_schema.status_by_user;
--#
-- source: suite/perfschema/t/idx_show_status.test:6
truncate performance_schema.status_by_thread;
--#
-- source: suite/perfschema/t/idx_show_status.test:9
SELECT thread_id INTO @my_thread_id
  FROM performance_schema.threads
  WHERE processlist_id = connection_id();
--#
-- source: suite/perfschema/t/idx_show_status.test:14
GRANT ALL ON *.* to 'user1'@localhost;
--#
-- source: suite/perfschema/t/idx_show_status.test:20
SELECT * FROM performance_schema.status_by_account WHERE user = 'user1' AND variable_name = 'Opened_tables';
--#
-- source: suite/perfschema/t/idx_show_status.test:23
SELECT * FROM performance_schema.status_by_host WHERE host = 'localhost' AND variable_name = 'Opened_tables';
--#
-- source: suite/perfschema/t/idx_show_status.test:26
SELECT * FROM performance_schema.status_by_user WHERE user = 'user1' AND variable_name = 'Opened_tables';
--#
-- source: suite/perfschema/t/idx_show_status.test:29
SELECT * FROM performance_schema.status_by_thread WHERE thread_id = @my_thread_id AND variable_name = 'Opened_tables';
--#
-- source: suite/perfschema/t/idx_socket_instances.test:12
select OBJECT_INSTANCE_BEGIN, THREAD_ID, SOCKET_ID, IP, PORT
  from performance_schema.socket_instances
  limit 1
  into @oib, @tid, @sid, @ip, @port;
--#
-- source: suite/perfschema/t/idx_socket_summary_by_instance.test:12
select OBJECT_INSTANCE_BEGIN, EVENT_NAME
  from performance_schema.socket_summary_by_instance
  limit 1
  into @oib, @e_name;
--#
-- source: suite/perfschema/t/idx_table_handles.test:21
insert into explain_test_db.explain_test_table values (1);
--#
-- source: suite/perfschema/t/idx_table_handles.test:28
select OBJECT_INSTANCE_BEGIN, OWNER_THREAD_ID, OWNER_EVENT_ID
  from performance_schema.table_handles
  where OBJECT_NAME = 'explain_test_table'
  into @oib, @o_tid, @o_eid;
--#
-- source: suite/perfschema/t/idx_threads.test:11
select thread_os_id from performance_schema.threads
  where PROCESSLIST_ID = @conid
  into @osid;
--#
-- source: suite/perfschema/t/idx_threads.test:21
explain select THREAD_ID, NAME from performance_schema.threads
  where thread_id = 1;
--#
-- source: suite/perfschema/t/idx_threads.test:25
explain select * from performance_schema.threads
  where thread_id > 1;
--#
-- source: suite/perfschema/t/idx_threads.test:29
explain select * from performance_schema.threads
  where thread_id < 1;
--#
-- source: suite/perfschema/t/idx_threads.test:34
select processlist_id = @conid, name, processlist_info
  from performance_schema.threads
  where thread_id = @tid;
--#
-- source: suite/perfschema/t/idx_threads.test:43
explain select THREAD_ID, NAME from performance_schema.threads
  where processlist_id = @conid;
--#
-- source: suite/perfschema/t/idx_threads.test:48
explain select * from performance_schema.threads
  where processlist_id > 99999;
--#
-- source: suite/perfschema/t/idx_threads.test:52
explain select * from performance_schema.threads
  where processlist_id < 99999;
--#
-- source: suite/perfschema/t/idx_threads.test:57
select thread_id = @tid, name, processlist_info
  from performance_schema.threads
  where processlist_id = @conid;
--#
-- source: suite/perfschema/t/idx_threads.test:66
explain select THREAD_ID, NAME from performance_schema.threads
  where thread_os_id = @osid;
--#
-- source: suite/perfschema/t/idx_threads.test:71
explain select * from performance_schema.threads
  where thread_os_id > 99999;
--#
-- source: suite/perfschema/t/idx_threads.test:75
explain select * from performance_schema.threads
  where thread_os_id < 99999;
--#
-- source: suite/perfschema/t/idx_threads.test:80
select thread_id - @tid, name, processlist_info
  from performance_schema.threads
  where thread_os_id = @osid;
--#
-- source: suite/perfschema/t/idx_threads.test:87
explain select THREAD_ID from performance_schema.threads
  where NAME = "impossible";
--#
-- source: suite/perfschema/t/idx_threads.test:91
explain select THREAD_ID from performance_schema.threads
  where NAME = "thread/sql/main";
--#
-- source: suite/perfschema/t/idx_threads.test:95
explain select * from performance_schema.threads
  where NAME > "foo";
--#
-- source: suite/perfschema/t/idx_threads.test:99
explain select * from performance_schema.threads
  where NAME < "bar";
--#
-- source: suite/perfschema/t/idx_threads.test:103
explain select * from performance_schema.threads
  where NAME like "thread/sql/%";
--#
-- source: suite/perfschema/t/idx_threads.test:108
select thread_id, name, processlist_state, processlist_info
  from performance_schema.threads
  where NAME = "thread/sql/main" order by thread_id;
--#
-- source: suite/perfschema/t/idx_threads.test:115
explain select THREAD_ID from performance_schema.threads
  where PROCESSLIST_USER = "impossible";
--#
-- source: suite/perfschema/t/idx_threads.test:119
explain select THREAD_ID from performance_schema.threads
  where PROCESSLIST_USER = "root";
--#
-- source: suite/perfschema/t/idx_threads.test:123
explain select * from performance_schema.threads
  where PROCESSLIST_USER > "foo";
--#
-- source: suite/perfschema/t/idx_threads.test:127
explain select * from performance_schema.threads
  where PROCESSLIST_USER < "bar";
--#
-- source: suite/perfschema/t/idx_threads.test:131
explain select * from performance_schema.threads
  where PROCESSLIST_USER like "ro%";
--#
-- source: suite/perfschema/t/idx_threads.test:136
select thread_id, thread_id = @tid, name, processlist_state, processlist_info
  from performance_schema.threads
  where PROCESSLIST_USER = "root" order by thread_id;
--#
-- source: suite/perfschema/t/idx_threads.test:141
explain select THREAD_ID from performance_schema.threads
  where PROCESSLIST_USER = "impossible" and PROCESSLIST_HOST = "impossible";
--#
-- source: suite/perfschema/t/idx_threads.test:145
explain select THREAD_ID from performance_schema.threads
  where PROCESSLIST_USER = "root" and PROCESSLIST_HOST = "localhost";
--#
-- source: suite/perfschema/t/idx_threads.test:149
explain select * from performance_schema.threads
  where PROCESSLIST_USER = "foo" and PROCESSLIST_HOST < "foo";
--#
-- source: suite/perfschema/t/idx_threads.test:153
explain select * from performance_schema.threads
  where PROCESSLIST_USER = "foo" and PROCESSLIST_HOST > "bar";
--#
-- source: suite/perfschema/t/idx_threads.test:157
explain select * from performance_schema.threads
  where PROCESSLIST_USER = "foo" and PROCESSLIST_HOST like "bar%";
--#
-- source: suite/perfschema/t/idx_threads.test:162
select thread_id, thread_id = @tid, name, processlist_state, processlist_info
  from performance_schema.threads
  where PROCESSLIST_USER = "root" and PROCESSLIST_HOST = "localhost" order by thread_id;
--#
-- source: suite/perfschema/t/idx_threads.test:169
explain select THREAD_ID from performance_schema.threads
  where PROCESSLIST_HOST = "impossible";
--#
-- source: suite/perfschema/t/idx_threads.test:173
explain select THREAD_ID from performance_schema.threads
  where PROCESSLIST_HOST = "localhost";
--#
-- source: suite/perfschema/t/idx_threads.test:177
explain select * from performance_schema.threads
  where PROCESSLIST_HOST > "foo";
--#
-- source: suite/perfschema/t/idx_threads.test:181
explain select * from performance_schema.threads
  where PROCESSLIST_HOST < "bar";
--#
-- source: suite/perfschema/t/idx_threads.test:185
explain select * from performance_schema.threads
  where PROCESSLIST_HOST like "local%";
--#
-- source: suite/perfschema/t/idx_threads.test:190
select thread_id, thread_id = @tid, name, processlist_state, processlist_info
  from performance_schema.threads
  where PROCESSLIST_HOST = "localhost" order by (thread_id = @tid), thread_id;
--#
-- source: suite/perfschema/t/idx_tiws_by_index_usage.test:8
create table explain_test_db.explain_test_table(a int, b int, PRIMARY KEY(a));
--#
-- source: suite/perfschema/t/idx_tiws_by_index_usage.test:11
insert into explain_test_db.explain_test_table values('1', '2');
--#
-- source: suite/perfschema/t/idx_tiws_by_index_usage.test:12
select * from explain_test_db.explain_test_table where a='1';
--#
-- source: suite/perfschema/t/idx_tiws_by_table.test:8
create table explain_test_db.explain_test_table(c int);
--#
-- source: suite/perfschema/t/idx_tiws_by_table.test:11
insert into explain_test_db.explain_test_table values('1');
--#
-- source: suite/perfschema/t/idx_tls_channel_status.test:5
show create table performance_schema.tls_channel_status;
--#
-- source: suite/perfschema/t/idx_tls_channel_status.test:7
select * from INFORMATION_SCHEMA.STATISTICS
  where TABLE_SCHEMA = "performance_schema"
  and TABLE_NAME = "tls_channel_status";
--#
-- source: suite/perfschema/t/idx_uvar_by_thread.test:18
set @b=2;
--#
-- source: suite/perfschema/t/idx_uvar_by_thread.test:19
set @c=3;
--#
-- source: suite/perfschema/t/idx_variables_info.test:7
select * from INFORMATION_SCHEMA.STATISTICS
  where TABLE_SCHEMA = "performance_schema"
  and TABLE_NAME = "variables_info";
--#
-- source: suite/perfschema/t/idx_variables_metadata.test:5
show create table performance_schema.variables_metadata;
--#
-- source: suite/perfschema/t/idx_variables_metadata.test:7
select * from INFORMATION_SCHEMA.STATISTICS
  where TABLE_SCHEMA = "performance_schema"
  and TABLE_NAME = "variables_metadata";
--#
-- source: suite/perfschema/t/index_schema.test:5
select TABLE_NAME, NON_UNIQUE, INDEX_SCHEMA, INDEX_NAME, INDEX_TYPE, INDEX_COMMENT
  from INFORMATION_SCHEMA.STATISTICS
  where TABLE_SCHEMA = "performance_schema" and SEQ_IN_INDEX = 1
  order by TABLE_NAME COLLATE utf8mb3_general_ci, INDEX_NAME;
--#
-- source: suite/perfschema/t/index_schema.test:11
select TABLE_NAME, NON_UNIQUE, INDEX_SCHEMA, INDEX_NAME, SEQ_IN_INDEX,
  COLUMN_NAME, CARDINALITY, NULLABLE
  from INFORMATION_SCHEMA.STATISTICS
  where TABLE_SCHEMA = "performance_schema"
  order by TABLE_NAME COLLATE utf8mb3_general_ci, INDEX_NAME, SEQ_IN_INDEX;
--#
-- source: suite/perfschema/t/indexed_table_io.test:11
drop table if exists test.no_index_tab;
--#
-- source: suite/perfschema/t/indexed_table_io.test:12
drop table if exists test.index_tab;
--#
-- source: suite/perfschema/t/indexed_table_io.test:30
show create table test.no_index_tab;
--#
-- source: suite/perfschema/t/indexed_table_io.test:31
show create table test.index_tab;
--#
-- source: suite/perfschema/t/indexed_table_io.test:45
update performance_schema.setup_consumers set enabled='NO';
--#
-- source: suite/perfschema/t/indexed_table_io.test:51
select count(*) from test.no_index_tab;
--#
-- source: suite/perfschema/t/indexed_table_io.test:52
select count(*) from test.index_tab;
--#
-- source: suite/perfschema/t/indexed_table_io.test:63
select avg(a) from test.no_index_tab;
--#
-- source: suite/perfschema/t/indexed_table_io.test:68
select avg(a) from test.index_tab;
--#
-- source: suite/perfschema/t/indexed_table_io.test:79
select 1 as my_column from test.no_index_tab where a = 50;
--#
-- source: suite/perfschema/t/indexed_table_io.test:84
select 1 as my_column from test.index_tab where a = 50;
--#
-- source: suite/perfschema/t/indexed_table_io.test:96
delete from test.no_index_tab where a = 51;
--#
-- source: suite/perfschema/t/indexed_table_io.test:105
delete from test.index_tab where a = 51;
--#
-- source: suite/perfschema/t/indexed_table_io.test:110
show global status like 'performance_schema_%_lost';
--#
-- source: suite/perfschema/t/indexed_table_io.test:113
drop table test.no_index_tab;
--#
-- source: suite/perfschema/t/indexed_table_io.test:114
drop table test.index_tab;
--#
-- source: suite/perfschema/t/information_schema.test:10
select TABLE_SCHEMA, lower(TABLE_NAME), TABLE_CATALOG
  from information_schema.tables
  where TABLE_SCHEMA='performance_schema';
--#
-- source: suite/perfschema/t/information_schema.test:15
select lower(TABLE_NAME), TABLE_TYPE, ENGINE
  from information_schema.tables
  where TABLE_SCHEMA='performance_schema';
--#
-- source: suite/perfschema/t/information_schema.test:20
select lower(TABLE_NAME), VERSION, ROW_FORMAT
  from information_schema.tables
  where TABLE_SCHEMA='performance_schema';
--#
-- source: suite/perfschema/t/information_schema.test:29
select lower(TABLE_NAME), AVG_ROW_LENGTH
  from information_schema.tables
  where TABLE_SCHEMA='performance_schema' and
  lower(TABLE_NAME) not regexp '^variables|variables$|^status|session_status|global_status';
--#
-- source: suite/perfschema/t/information_schema.test:36
select lower(TABLE_NAME), TABLE_ROWS, AVG_ROW_LENGTH
  from information_schema.tables
  where TABLE_SCHEMA='performance_schema' and
  lower(TABLE_NAME) regexp '^variables|variables$|^status|session_status|global_status';
--#
-- source: suite/perfschema/t/information_schema.test:42
select lower(TABLE_NAME), DATA_LENGTH, MAX_DATA_LENGTH
  from information_schema.tables
  where TABLE_SCHEMA='performance_schema';
--#
-- source: suite/perfschema/t/information_schema.test:47
select lower(TABLE_NAME), INDEX_LENGTH, DATA_FREE, AUTO_INCREMENT
  from information_schema.tables
  where TABLE_SCHEMA='performance_schema';
--#
-- source: suite/perfschema/t/information_schema.test:53
select lower(TABLE_NAME), CREATE_TIME, UPDATE_TIME, CHECK_TIME
  from information_schema.tables
  where TABLE_SCHEMA='performance_schema';
--#
-- source: suite/perfschema/t/information_schema.test:58
select lower(TABLE_NAME), TABLE_COLLATION, CHECKSUM
  from information_schema.tables
  where TABLE_SCHEMA='performance_schema';
--#
-- source: suite/perfschema/t/information_schema.test:64
select lower(TABLE_NAME), CREATE_OPTIONS
  from information_schema.tables
  where TABLE_SCHEMA='performance_schema';
--#
-- source: suite/perfschema/t/information_schema.test:69
select lower(TABLE_NAME), TABLE_COMMENT
  from information_schema.tables
  where TABLE_SCHEMA='performance_schema';
--#
-- source: suite/perfschema/t/init_pfs_from_dd.test:9
CALL mtr.add_suppression("Native table .* has the wrong structure");
--#
-- source: suite/perfschema/t/init_pfs_from_dd.test:20
SELECT COUNT(*) FROM performance_schema.cond_instances;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:1
drop table if exists t1_min;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:2
drop table if exists t1_max;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:3
drop table if exists t1_part;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:4
drop table if exists t1_subpart;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:6
create table t1_min(
  c01 TINYINT,
  c02 TINYINT UNSIGNED,
  c03 SMALLINT,
  c04 SMALLINT UNSIGNED,
  c05 MEDIUMINT,
  c06 MEDIUMINT UNSIGNED,
  c07 INT,
  c08 INT UNSIGNED,
  c09 BIGINT,
  c10 BIGINT UNSIGNED,
  PRIMARY KEY(c01, c02, c03, c04, c05, c06, c07, c08, c09, c10)
) ENGINE=INNODB;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:20
create table t1_max(
  c01 TINYINT,
  c02 TINYINT UNSIGNED,
  c03 SMALLINT,
  c04 SMALLINT UNSIGNED,
  c05 MEDIUMINT,
  c06 MEDIUMINT UNSIGNED,
  c07 INT,
  c08 INT UNSIGNED,
  c09 BIGINT,
  c10 BIGINT UNSIGNED,
  PRIMARY KEY(c01, c02, c03, c04, c05, c06, c07, c08, c09, c10)
) ENGINE=INNODB;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:34
create table t1_part(
  a int,
  b int,
  c int,
  PRIMARY KEY(a, b, c)
) ENGINE=INNODB PARTITION BY HASH(a) PARTITIONS 4;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:63
insert into t1_min values
(-128, 0,
 -32768, 0,
 -8388608, 0,
 -2147483648, 0,
 -9223372036854775808, 0);
--#
-- source: suite/perfschema/t/innodb_data_locks.test:70
insert into t1_max values
(127, 255,
 32767, 65535,
 8388607, 16777215,
 2147483647, 4294967295,
 9223372036854775807, 18446744073709551615);
--#
-- source: suite/perfschema/t/innodb_data_locks.test:77
insert into t1_part values (1, 1, 1), (2, 2, 2), (3, 3, 3), (4, 4, 4);
--#
-- source: suite/perfschema/t/innodb_data_locks.test:78
insert into t1_subpart values (1, 1, 1), (2, 2, 2), (3, 3, 3), (4, 4, 4);
--#
-- source: suite/perfschema/t/innodb_data_locks.test:91
select * from t1_min for update;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:92
select * from t1_max for update;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:93
select * from t1_part for update;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:94
select * from t1_subpart for update;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:116
insert into t1_min values (1, 2, 3, 4, 5, 6, 7, 8, 9, 10);
--#
-- source: suite/perfschema/t/innodb_data_locks.test:125
insert into t1_max values (1, 2, 3, 4, 5, 6, 7, 8, 9, 10);
--#
-- source: suite/perfschema/t/innodb_data_locks.test:156
select
  ENGINE,
  OBJECT_SCHEMA, OBJECT_NAME,
  PARTITION_NAME, SUBPARTITION_NAME, INDEX_NAME,
  LOCK_TYPE, LOCK_MODE, LOCK_STATUS, LOCK_DATA
  from performance_schema.data_locks
  order by OBJECT_SCHEMA, OBJECT_NAME,
  PARTITION_NAME, SUBPARTITION_NAME, INDEX_NAME,
  LOCK_TYPE, LOCK_MODE, LOCK_STATUS, LOCK_DATA;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:169
select ENGINE, ENGINE_LOCK_ID, ENGINE_TRANSACTION_ID
  from performance_schema.data_locks
  where (ENGINE = "INNODB")
    and (ENGINE_TRANSACTION_ID not in
      (select trx_id from information_schema.innodb_trx));
--#
-- source: suite/perfschema/t/innodb_data_locks.test:176
select
  dl.ENGINE,
  dl.OBJECT_SCHEMA,
  dl.OBJECT_NAME,
  dl.PARTITION_NAME,
  dl.SUBPARTITION_NAME,
  dl.INDEX_NAME,
  dl.LOCK_TYPE,
  dl.LOCK_MODE,
  dl.LOCK_STATUS,
  dl.LOCK_DATA,

  it.trx_state,
  it.trx_weight,
  it.trx_query,
  it.trx_operation_state,
  it.trx_tables_in_use,
  it.trx_tables_locked,
  it.trx_lock_structs,
  it.trx_rows_locked,
  it.trx_rows_modified,
  it.trx_concurrency_tickets,
  it.trx_isolation_level,
  it.trx_unique_checks,
  it.trx_foreign_key_checks,
  it.trx_last_foreign_key_error,
  it.trx_adaptive_hash_latched,
  it.trx_adaptive_hash_timeout,
  it.trx_is_read_only,
  it.trx_autocommit_non_locking

  from performance_schema.data_locks dl inner join information_schema.innodb_trx it
    on dl.ENGINE_TRANSACTION_ID = it.TRX_ID
  order by ENGINE,
           OBJECT_SCHEMA, OBJECT_NAME,
           PARTITION_NAME, SUBPARTITION_NAME, INDEX_NAME,
           trx_query, lock_status, LOCK_DATA;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:227
drop table t1_min;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:229
drop table t1_part;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:230
drop table t1_subpart;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:249
INSERT INTO t VALUES (1,2,3,4,5,6,7), (10,20,30,40,50,60,70);
--#
-- source: suite/perfschema/t/innodb_data_locks.test:252
SELECT * FROM t WHERE id=1 FOR UPDATE;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:254
SELECT * FROM t WHERE u=2 FOR UPDATE;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:256
SELECT * FROM t WHERE u1=3 FOR UPDATE;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:258
SELECT * FROM t WHERE s=3 FOR UPDATE;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:260
SELECT * FROM t WHERE u1=4 FOR UPDATE;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:262
SELECT * FROM t WHERE u1=40 AND u2=50 FOR UPDATE;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:264
SELECT * FROM t WHERE s1=6 FOR UPDATE;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:266
SELECT * FROM t WHERE s1=60 AND s2=70 FOR UPDATE;
--#
-- source: suite/perfschema/t/innodb_data_locks.test:269
SELECT lock_type,index_name,lock_mode,lock_data
FROM performance_schema.data_locks
WHERE object_schema="test" AND object_name="t"
ORDER BY 1,2,3,4;
--#
-- source: suite/perfschema/t/innodb_data_locks2.test:19
CREATE TABLE t1 (id INT PRIMARY KEY) Engine=InnoDB;
--#
-- source: suite/perfschema/t/innodb_data_locks2.test:20
INSERT INTO t1 VALUES (0),(10),(20),(30);
--#
-- source: suite/perfschema/t/innodb_data_locks2.test:21
CREATE TABLE t2 (id INT PRIMARY KEY AUTO_INCREMENT, val INT) Engine=InnoDB;
--#
-- source: suite/perfschema/t/innodb_data_locks2.test:32
SELECT * FROM t1 WHERE id=10 FOR SHARE;
--#
-- source: suite/perfschema/t/innodb_data_locks2.test:37
SELECT * FROM t1 WHERE id=25 FOR SHARE;
--#
-- source: suite/perfschema/t/innodb_data_locks2.test:39
SELECT * FROM t1 WHERE id=22 FOR UPDATE;
--#
-- source: suite/perfschema/t/innodb_data_locks2.test:41
SELECT * FROM t1 where id>=10 and id<=20 FOR SHARE;
--#
-- source: suite/perfschema/t/innodb_data_locks2.test:43
SELECT * FROM t1 WHERE id>20 FOR UPDATE;
--#
-- source: suite/perfschema/t/innodb_data_locks2.test:69
SELECT
    object_name,
    index_name,
    lock_type,
    lock_mode,
    lock_status,
    lock_data
  FROM performance_schema.data_locks
  ORDER BY 1,2,3,4,5,6;
--#
-- source: suite/perfschema/t/innodb_data_locks_resize.test:22
SET DEBUG_SYNC =
     'all_locks_iterator_found_record_lock SIGNAL found WAIT_FOR resized';
--#
-- source: suite/perfschema/t/innodb_data_locks_resize.test:30
SELECT COUNT(1) FROM performance_schema.data_locks
     WHERE object_name='t1'
     AND engine='INNODB'
     AND lock_mode='X'
     AND lock_data='1'
     AND lock_status='GRANTED';
--#
-- source: suite/perfschema/t/innodb_data_locks_resize.test:38
SET DEBUG_SYNC = 'now WAIT_FOR found';
--#
-- source: suite/perfschema/t/innodb_data_locks_resize.test:60
SET DEBUG_SYNC = 'now SIGNAL resized';
--#
-- source: suite/perfschema/t/innodb_is_data_locks.test:8
drop table if exists t1_is;
--#
-- source: suite/perfschema/t/innodb_is_data_locks.test:13
create table t1_is (id integer, x integer, PRIMARY KEY (id)) engine=INNODB;
--#
-- source: suite/perfschema/t/innodb_is_data_locks.test:14
insert into t1_is values (0,0),(1,1);
--#
-- source: suite/perfschema/t/innodb_is_data_locks.test:17
select * from t1_is where id=0 FOR SHARE;
--#
-- source: suite/perfschema/t/innodb_is_data_locks.test:21
select * from t1_is;
--#
-- source: suite/perfschema/t/innodb_is_data_locks.test:23
update t1_is set x = 2 where id = 0;
--#
-- source: suite/perfschema/t/innodb_is_data_locks.test:66
select object_schema, object_name, lock_type, lock_mode, lock_status, lock_data
  from performance_schema.data_locks
  where object_name="t1_is"
  order by lock_type, lock_mode, lock_status, lock_data;
--#
-- source: suite/perfschema/t/innodb_is_data_locks.test:77
select count(*) into @health_check
  from performance_schema.data_locks where object_name="t1_is";
--#
-- source: suite/perfschema/t/innodb_is_data_locks.test:91
select @health_check;
--#
-- source: suite/perfschema/t/innodb_is_data_locks.test:104
drop table t1_is;
--#
-- source: suite/perfschema/t/innodb_ix_data_locks.test:7
drop table if exists t1_ix;
--#
-- source: suite/perfschema/t/innodb_ix_data_locks.test:12
create table t1_ix (id integer, x integer, PRIMARY KEY (id)) engine=INNODB;
--#
-- source: suite/perfschema/t/innodb_ix_data_locks.test:13
insert into t1_ix values(0,0),(1,1);
--#
-- source: suite/perfschema/t/innodb_ix_data_locks.test:15
SELECT * FROM t1_ix where id=1 for update;
--#
-- source: suite/perfschema/t/innodb_ix_data_locks.test:18
select object_schema, object_name, lock_type, lock_mode, lock_status, lock_data
  from performance_schema.data_locks
  where object_name="t1_ix";
--#
-- source: suite/perfschema/t/innodb_ix_data_locks.test:24
drop table t1_ix;
--#
-- source: suite/perfschema/t/innodb_s_data_locks.test:17
select object_schema, object_name, lock_type, lock_mode, lock_status, lock_data from performance_schema.data_locks;
--#
-- source: suite/perfschema/t/innodb_s_gap_data_locks.test:8
drop table if exists t1_s_gap;
--#
-- source: suite/perfschema/t/innodb_s_gap_data_locks.test:9
drop table if exists t2_s_gap;
--#
-- source: suite/perfschema/t/innodb_s_gap_data_locks.test:14
create table t1_s_gap (col1 int primary key);
--#
-- source: suite/perfschema/t/innodb_s_gap_data_locks.test:15
create table t2_s_gap (col1 int primary key, col2 int not null, foreign key(col2) references t1_s_gap(col1));
--#
-- source: suite/perfschema/t/innodb_s_gap_data_locks.test:16
insert into t1_s_gap values (10),(20),(30),(40);
--#
-- source: suite/perfschema/t/innodb_s_gap_data_locks.test:21
insert into t2_s_gap values (1, 25);
--#
-- source: suite/perfschema/t/innodb_s_gap_data_locks.test:26
select object_schema, object_name, lock_type, lock_mode, lock_status, lock_data
  from data_locks
  where object_name in ('t1_s_gap', 't2_s_gap')
  and (lock_type = 'TABLE')
  order by object_name, lock_type, lock_mode, lock_status, lock_data;
--#
-- source: suite/perfschema/t/innodb_s_gap_data_locks.test:45
select object_schema, object_name, lock_type, lock_mode, lock_status,
  if(lock_data is null, '30-or-null',
     if (lock_data = '30', '30-or-null', lock_data))
  as lock_data
  from data_locks
  where object_name in ('t1_s_gap', 't2_s_gap')
  and (lock_type != 'TABLE')
  order by object_name, lock_type, lock_mode, lock_status, lock_data;
--#
-- source: suite/perfschema/t/innodb_s_gap_data_locks.test:57
insert into t1_s_gap values (25);
--#
-- source: suite/perfschema/t/innodb_s_gap_data_locks.test:88
drop table t2_s_gap;
--#
-- source: suite/perfschema/t/innodb_s_gap_data_locks.test:89
drop table t1_s_gap;
--#
-- source: suite/perfschema/t/innodb_x_data_locks.test:18
SELECT object_schema, object_name, lock_type, lock_mode, lock_status, lock_data FROM data_locks WHERE object_name != 'gtid_executed';
--#
-- source: suite/perfschema/t/innodb_x_gap_data_locks.test:9
drop table if exists t1_x_gap;
--#
-- source: suite/perfschema/t/innodb_x_gap_data_locks.test:14
create table t1_x_gap (id int(10) primary key, x int(10)) engine=INNODB;
--#
-- source: suite/perfschema/t/innodb_x_gap_data_locks.test:15
insert into t1_x_gap values (1,10),(2,20),(3,30),(4,40),(5,50);
--#
-- source: suite/perfschema/t/innodb_x_gap_data_locks.test:18
select * from t1_x_gap where id<5 for update;
--#
-- source: suite/perfschema/t/innodb_x_gap_data_locks.test:21
select object_schema, object_name, lock_type, lock_mode, lock_status, lock_data
  from performance_schema.data_locks
  where object_name="t1_x_gap"
  order by lock_type, lock_mode, lock_status, lock_data;
--#
-- source: suite/perfschema/t/innodb_x_gap_data_locks.test:29
insert into t1_x_gap values (0,0);
--#
-- source: suite/perfschema/t/innodb_x_gap_data_locks.test:39
select object_schema, object_name, lock_type, lock_mode, lock_status
  from performance_schema.data_locks
  where object_name="t1_x_gap"
  order by lock_type, lock_mode, lock_status;
--#
-- source: suite/perfschema/t/innodb_x_gap_data_locks.test:54
select object_schema, object_name, lock_type, lock_mode, lock_status
  from performance_schema.data_locks
  where object_name="t1_x_gap";
--#
-- source: suite/perfschema/t/innodb_x_gap_data_locks.test:63
drop table t1_x_gap;
--#
-- source: suite/perfschema/t/io_cache.test:24
SELECT NAME, ENABLED, TIMED, PROPERTIES, VOLATILITY, DOCUMENTATION
  FROM performance_schema.setup_instruments WHERE name LIKE "%file/sql/io_cache%";
--#
-- source: suite/perfschema/t/io_cache.test:32
CREATE TABLE t1 (s1 INT, s2 VARCHAR(4096));
--#
-- source: suite/perfschema/t/io_cache.test:39
INSERT INTO t1 VALUES (1,'
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
');
--#
-- source: suite/perfschema/t/io_cache.test:47
INSERT INTO t1 VALUES (2,'
bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb
bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb
bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb
bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb
bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb
');
--#
-- source: suite/perfschema/t/io_cache.test:55
INSERT INTO t1 VALUES (3,'
cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
');
--#
-- source: suite/perfschema/t/io_cache.test:63
INSERT INTO t1 VALUES (4,'
dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd
');
--#
-- source: suite/perfschema/t/io_cache.test:71
INSERT INTO t1 VALUES (5,'
eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee
eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee
eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee
eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee
eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee
');
--#
-- source: suite/perfschema/t/io_cache.test:79
INSERT INTO t1 VALUES (6,'
ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
');
--#
-- source: suite/perfschema/t/io_cache.test:87
INSERT INTO t1 VALUES (7,'
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggg
');
--#
-- source: suite/perfschema/t/io_cache.test:95
INSERT INTO t1 VALUES (8,'
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
');
--#
-- source: suite/perfschema/t/io_cache.test:116
SELECT COUNT(*) FROM performance_schema.file_summary_by_event_name WHERE event_name LIKE "%io_cache%";
--#
-- source: suite/perfschema/t/is_privilege.test:8
SELECT table_name FROM information_schema.TABLES WHERE TABLE_SCHEMA='performance_schema' ORDER BY table_name;
--#
-- source: suite/perfschema/t/is_privilege.test:14
GRANT SELECT ON performance_schema.cond_instances TO test@localhost;
--#
-- source: suite/perfschema/t/is_privilege.test:17
GRANT SELECT ON performance_schema.setup_consumers TO test@localhost;
--#
-- source: suite/perfschema/t/is_privilege.test:20
GRANT SELECT ON performance_schema.accounts TO test@localhost;
--#
-- source: suite/perfschema/t/is_privilege.test:23
GRANT SELECT ON performance_schema.setup_objects TO test@localhost;
--#
-- source: suite/perfschema/t/is_privilege.test:32
SELECT TABLE_SCHEMA, TABLE_NAME, COLUMN_NAME, ORDINAL_POSITION
  FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA='performance_schema'
  AND TABLE_NAME IN ('accounts', 'cond_instances', 'setup_consumers',
    'setup_objects', 'processlist', 'global_status')
  ORDER BY TABLE_SCHEMA, TABLE_NAME, ORDINAL_POSITION, COLUMN_NAME;
--#
-- source: suite/perfschema/t/is_privilege.test:43
REVOKE ALL PRIVILEGES, GRANT OPTION FROM test@localhost;
--#
-- source: suite/perfschema/t/keyring_keys.test:10
CREATE DATABASE WL_11543_PERF_SCHEMA_KEYRING;
--#
-- source: suite/perfschema/t/keyring_keys.test:11
USE WL_11543_PERF_SCHEMA_KEYRING;
--#
-- source: suite/perfschema/t/keyring_keys.test:14
SELECT * FROM performance_schema.keyring_keys;
--#
-- source: suite/perfschema/t/keyring_keys.test:16
CREATE TABLE t1(c1 INT, c2 char(20)) ENGINE = InnoDB ENCRYPTION="Y";
--#
-- source: suite/perfschema/t/keyring_keys.test:17
SELECT count(*) FROM performance_schema.keyring_keys;
--#
-- source: suite/perfschema/t/keyring_keys.test:27
DROP DATABASE WL_11543_PERF_SCHEMA_KEYRING;
--#
-- source: suite/perfschema/t/keyring_keys_privileges.test:9
CREATE USER happygilmore@localhost identified by 'happy';
--#
-- source: suite/perfschema/t/keyring_keys_privileges.test:10
GRANT SELECT ON *.* TO happygilmore@localhost;
--#
-- source: suite/perfschema/t/keyring_keys_privileges.test:18
REVOKE SELECT ON *.* FROM happygilmore@localhost;
--#
-- source: suite/perfschema/t/keyring_keys_privileges.test:39
DROP USER happygilmore@localhost;
--#
-- source: suite/perfschema/t/max_program_zero.test:15
show global variables like "performance_schema_max_program_instances";
--#
-- source: suite/perfschema/t/max_program_zero.test:16
show global variables like "performance_schema_max_statement_stack";
--#
-- source: suite/perfschema/t/max_program_zero.test:24
TRUNCATE performance_schema.events_statements_summary_by_program;
--#
-- source: suite/perfschema/t/max_program_zero.test:35
SELECT OBJECT_TYPE, OBJECT_NAME, OBJECT_SCHEMA
       FROM performance_schema.events_statements_summary_by_program;
--#
-- source: suite/perfschema/t/max_program_zero.test:38
SELECT COUNT(*) FROM performance_schema.events_statements_summary_by_program;
--#
-- source: suite/perfschema/t/mdl_func.test:11
UPDATE performance_schema.setup_instruments SET enabled = 'YES'
WHERE name in ('wait/io/table/sql/handler',
               'wait/lock/table/sql/handler',
               'wait/lock/metadata/sql/mdl');
--#
-- source: suite/perfschema/t/mdl_func.test:16
create user user1@localhost, user2@localhost;
--#
-- source: suite/perfschema/t/mdl_func.test:17
grant ALL on *.* to user1@localhost;
--#
-- source: suite/perfschema/t/mdl_func.test:18
grant ALL on *.* to user2@localhost;
--#
-- source: suite/perfschema/t/mdl_func.test:20
insert into performance_schema.setup_objects (object_type, object_schema, object_name, enabled, timed)
  values ('TABLE', 'mtr', '%', 'NO', 'NO');
--#
-- source: suite/perfschema/t/mdl_func.test:41
drop function if exists thread_id_name;
--#
-- source: suite/perfschema/t/mdl_func.test:46
create function thread_id_name(THREAD_ID int)
returns varchar(16)
begin
  if (THREAD_ID IS NULL)
  then
    return NULL;
  end if;
  if (THREAD_ID = @user1_tid)
  then
    return "USER1";
  end if;
  if (THREAD_ID = @user2_tid)
  then
    return "USER2";
  end if;
  return "OTHER";
end;;
--#
-- source: suite/perfschema/t/mdl_update_lock.test:10
create table t1 (id int key, c1 int);
--#
-- source: suite/perfschema/t/mdl_update_lock.test:11
insert into t1 values (1, 10);
--#
-- source: suite/perfschema/t/mdl_update_lock.test:17
SET DEBUG_SYNC= 'alter_opened_table WAIT_FOR continue1';
--#
-- source: suite/perfschema/t/mdl_update_lock.test:18
SET DEBUG_SYNC= 'alter_table_copy_after_lock_upgrade WAIT_FOR continue2';
--#
-- source: suite/perfschema/t/mdl_update_lock.test:19
SET DEBUG_SYNC= 'alter_table_before_main_binlog WAIT_FOR continue3';
--#
-- source: suite/perfschema/t/mdl_update_lock.test:30
SELECT COUNT(*) = 1 FROM performance_schema.metadata_locks
  WHERE OBJECT_TYPE = 'TABLE' and OBJECT_NAME = 't1'
  AND LOCK_TYPE = 'SHARED_UPGRADABLE';
--#
-- source: suite/perfschema/t/mdl_update_lock.test:36
SELECT OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, LOCK_TYPE, LOCK_DURATION, LOCK_STATUS
  FROM performance_schema.metadata_locks
  WHERE OBJECT_TYPE = 'TABLE' and OBJECT_NAME = 't1';
--#
-- source: suite/perfschema/t/mdl_update_lock.test:45
SELECT COUNT(*) = 1 FROM performance_schema.metadata_locks
  WHERE OBJECT_TYPE = 'TABLE' and OBJECT_NAME = 't1'
  AND LOCK_TYPE = 'SHARED_NO_WRITE';
--#
-- source: suite/perfschema/t/mdl_update_lock.test:60
SELECT COUNT(*) = 1 FROM performance_schema.metadata_locks
  WHERE OBJECT_TYPE = 'TABLE' and OBJECT_NAME = 't1'
  AND LOCK_TYPE = 'EXCLUSIVE';
--#
-- source: suite/perfschema/t/merge_table_io.test:12
drop table if exists test.no_index_tab_1;
--#
-- source: suite/perfschema/t/merge_table_io.test:13
drop table if exists test.no_index_tab_2;
--#
-- source: suite/perfschema/t/merge_table_io.test:22
create table test.no_index_tab_2 like test.no_index_tab_1;
--#
-- source: suite/perfschema/t/merge_table_io.test:25
( a varchar(255) not null, b int not null) engine = merge
  union = (test.no_index_tab_1,test.no_index_tab_2) insert_method = first;
--#
-- source: suite/perfschema/t/merge_table_io.test:29
show create table test.no_index_tab_1;
--#
-- source: suite/perfschema/t/merge_table_io.test:31
show create table test.no_index_tab_2;
--#
-- source: suite/perfschema/t/merge_table_io.test:35
drop table test.no_index_tab_1;
--#
-- source: suite/perfschema/t/merge_table_io.test:37
drop table test.no_index_tab_2;
--#
-- source: suite/perfschema/t/misc.test:13
SELECT object_type, object_schema, object_name FROM performance_schema.objects_summary_global_by_type
  WHERE object_schema='test';
--#
-- source: suite/perfschema/t/misc.test:16
CREATE TABLE test.t_before(a INT);
--#
-- source: suite/perfschema/t/misc.test:17
INSERT INTO test.t_before VALUES (1);
--#
-- source: suite/perfschema/t/misc.test:24
RENAME TABLE test.t_before TO test.t_after;
--#
-- source: suite/perfschema/t/misc.test:29
SELECT COUNT(*) FROM test.t_after;
--#
-- source: suite/perfschema/t/misc.test:34
DROP TABLE test.t_after;
--#
-- source: suite/perfschema/t/misc.test:50
CREATE EVENT test.e_before ON SCHEDULE EVERY 1 SECOND DO SELECT 1;
--#
-- source: suite/perfschema/t/misc.test:59
ALTER EVENT test.e_before RENAME TO test.e_after;
--#
-- source: suite/perfschema/t/misc.test:69
DROP EVENT test.e_after;
--#
-- source: suite/perfschema/t/misc.test:80
CREATE TABLE test.t1(a INT);
--#
-- source: suite/perfschema/t/misc.test:83
SELECT COUNT(*) FROM test.v1;
--#
-- source: suite/perfschema/t/misc.test:86
SELECT object_schema, object_name FROM performance_schema.objects_summary_global_by_type
  WHERE object_schema='test';
--#
-- source: suite/perfschema/t/misc.test:102
SELECT EVENT_ID FROM performance_schema.events_waits_current
WHERE THREAD_ID IN
  (SELECT THREAD_ID FROM performance_schema.threads)
AND EVENT_NAME IN
  (SELECT NAME FROM performance_schema.setup_instruments
   WHERE NAME LIKE "wait/synch/%")
LIMIT 1;
--#
-- source: suite/perfschema/t/misc.test:116
create table test.t1(a int) engine=performance_schema;
--#
-- source: suite/perfschema/t/misc.test:128
create table test.t1 like performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/misc.test:140
create table performance_schema.t1(a int);
--#
-- source: suite/perfschema/t/misc.test:152
drop table if exists test.ghost;
--#
-- source: suite/perfschema/t/misc.test:155
create table test.ghost (a int, b int);
--#
-- source: suite/perfschema/t/misc.test:156
alter table test.ghost add index index_a(a);
--#
-- source: suite/perfschema/t/misc.test:157
alter table test.ghost add index index_b(b);
--#
-- source: suite/perfschema/t/misc.test:158
insert into test.ghost values (1, 3);
--#
-- source: suite/perfschema/t/misc.test:159
insert into test.ghost values (2, 4);
--#
-- source: suite/perfschema/t/misc.test:160
select * from test.ghost;
--#
-- source: suite/perfschema/t/misc.test:162
drop table test.ghost;
--#
-- source: suite/perfschema/t/misc.test:165
select * from performance_schema.file_instances
  where file_name like "%ghost%";
--#
-- source: suite/perfschema/t/misc.test:173
select * from performance_schema.no_such_table;
--#
-- source: suite/perfschema/t/misc.test:180
select * from performance_schema.no_such_table for update;
--#
-- source: suite/perfschema/t/misc.test:183
insert into performance_schema.no_such_table values(1);
--#
-- source: suite/perfschema/t/misc.test:186
update performance_schema.no_such_table set no_such_col = 2;
--#
-- source: suite/perfschema/t/misc.test:189
delete from performance_schema.no_such_table where no_such_col = 3;
--#
-- source: suite/perfschema/t/misc.test:198
show create table performance_schema.no_such_table;
--#
-- source: suite/perfschema/t/misc.test:201
show create view performance_schema.no_such_view;
--#
-- source: suite/perfschema/t/misc.test:204
drop table if exists performance_schema.no_such_table;
--#
-- source: suite/perfschema/t/misc.test:211
DROP TABLE IF EXISTS t_60905;
--#
-- source: suite/perfschema/t/misc.test:213
CREATE TABLE t_60905 (i INT, j INT, KEY(i)) ENGINE = InnoDB;
--#
-- source: suite/perfschema/t/misc.test:214
INSERT INTO t_60905 VALUES
(1,2), (3,4), (5,6), (7,8), (9,10);
--#
-- source: suite/perfschema/t/misc.test:218
DELETE FROM t_60905 WHERE i = 1;
--#
-- source: suite/perfschema/t/misc.test:221
DELETE FROM t_60905 WHERE j = 8;
--#
-- source: suite/perfschema/t/misc.test:227
SELECT object_schema,
       object_name,
       index_name,
       count_fetch,
       count_insert,
       count_update,
       count_delete
  FROM performance_schema.table_io_waits_summary_by_index_usage
 WHERE object_schema = 'test'
   AND object_name = 't_60905';
--#
-- source: suite/perfschema/t/misc.test:238
DROP TABLE t_60905;
--#
-- source: suite/perfschema/t/misc.test:244
show global variables like "performance_schema_max_thread_instances";
--#
-- source: suite/perfschema/t/misc.test:245
explain select * from performance_schema.threads;
--#
-- source: suite/perfschema/t/misc.test:253
show events from performance_schema;
--#
-- source: suite/perfschema/t/misc.test:254
show events where Db= 'performance_schema';
--#
-- source: suite/perfschema/t/misc.test:264
truncate performance_schema.events_statements_history;
--#
-- source: suite/perfschema/t/misc.test:265
truncate performance_schema.events_statements_history_long;
--#
-- source: suite/perfschema/t/misc.test:271
select mysql_errno, returned_sqlstate, message_text, errors, warnings
  from performance_schema.events_statements_history where errors > 0;
--#
-- source: suite/perfschema/t/misc.test:275
select mysql_errno, returned_sqlstate, message_text, errors, warnings from 
  performance_schema.events_statements_history_long where errors > 0;
--#
-- source: suite/perfschema/t/misc.test:288
select 'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa' AS A;
--#
-- source: suite/perfschema/t/misc.test:294
select count(*) from events_statements_history where sql_text like "%...";
--#
-- source: suite/perfschema/t/misc.test:304
insert into performance_schema.setup_objects
  values ('TABLE', 'test', 't1', 'YES', 'YES');
--#
-- source: suite/perfschema/t/misc.test:307
create table test.t1 (a int, b int, primary key (a), key my_index(b));
--#
-- source: suite/perfschema/t/misc.test:309
insert into test.t1 values (1, 2), (3, 4), (5, 6);
--#
-- source: suite/perfschema/t/misc.test:313
select * from test.t1 where a = 3;
--#
-- source: suite/perfschema/t/misc.test:314
select * from test.t1 where b = 4;
--#
-- source: suite/perfschema/t/misc.test:316
select OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, COUNT_STAR
  from performance_schema.table_lock_waits_summary_by_table
  where OBJECT_NAME = 't1';
--#
-- source: suite/perfschema/t/misc.test:321
select OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, INDEX_NAME, COUNT_STAR
  from performance_schema.table_io_waits_summary_by_index_usage
  where OBJECT_NAME = 't1';
--#
-- source: suite/perfschema/t/misc.test:325
update performance_schema.setup_objects
  set timed = 'NO' where OBJECT_NAME = 't1';
--#
-- source: suite/perfschema/t/misc.test:339
update performance_schema.setup_objects
  set enabled = 'NO' where OBJECT_NAME = 't1';
--#
-- source: suite/perfschema/t/misc.test:353
update performance_schema.setup_objects
  set enabled = 'YES' where OBJECT_NAME = 't1';
--#
-- source: suite/perfschema/t/misc.test:369
delete from performance_schema.setup_objects
  where (OBJECT_TYPE = 'TABLE')
    and (OBJECT_SCHEMA = 'test')
    and (OBJECT_NAME = 't1');
--#
-- source: suite/perfschema/t/misc.test:385
change replication source to source_host = 'test1' for channel '12345678901234567890';
--#
-- source: suite/perfschema/t/misc.test:389
change replication source to source_host = 'test2' for channel '12345678901234567890123456789012345678901234567890';
--#
-- source: suite/perfschema/t/misc.test:393
change replication source to source_host = 'test3' for channel '123456789012345678901234567890123456789012345678901234567890123';
--#
-- source: suite/perfschema/t/misc.test:398
change replication source to source_host = 'test3' for channel '1234567890123456789012345678901234567890123456789012345678901234567890';
--#
-- source: suite/perfschema/t/misc.test:401
select channel_name from performance_schema.replication_connection_configuration;
--#
-- source: suite/perfschema/t/misc.test:403
select channel_name from performance_schema.replication_connection_status;
--#
-- source: suite/perfschema/t/misc.test:406
select rpad(rcc.channel_name, 64, ' ') 'CHANNEL_RCC', rpad(rcs.channel_name, 64, ' ') 'CHANNEL_RCS', rcc.channel_name = rcs.channel_name 'EXPECT 1'
  from performance_schema.replication_connection_configuration rcc
  join performance_schema.replication_connection_status rcs on rcc.channel_name = rcs.channel_name;
--#
-- source: suite/perfschema/t/misc.test:411
select rpad(rcc.channel_name, 64, ' ') 'CHANNEL_RCC', rpad(rcs.channel_name, 64, ' ') 'CHANNEL_RCS', rcc.channel_name = rcs.channel_name 'EXPECT 1'
  from performance_schema.replication_connection_configuration rcc
  left join replication_connection_status rcs on rcc.channel_name = rcs.channel_name;
--#
-- source: suite/perfschema/t/misc_global_status.test:4
CREATE USER user2@localhost;
--#
-- source: suite/perfschema/t/misc_global_status.test:5
CREATE USER user3@localhost;
--#
-- source: suite/perfschema/t/misc_global_status.test:9
grant ALL on *.* to user3@localhost;
--#
-- source: suite/perfschema/t/misc_global_status.test:15
CREATE TABLE test.t_range(a int, b int, PRIMARY KEY(a));
--#
-- source: suite/perfschema/t/misc_global_status.test:17
INSERT INTO test.t_range values (1, 1), (2,2), (3, 3), (4, 4), (5, 5);
--#
-- source: suite/perfschema/t/misc_global_status.test:18
INSERT INTO test.t_range values (6, 6), (7,7), (8, 8), (9, 9), (10, 10);
--#
-- source: suite/perfschema/t/misc_global_status.test:25
SELECT * from test.t_range where (a >= 3) AND (a <= 5);
--#
-- source: suite/perfschema/t/misc_global_status.test:27
SELECT * from performance_schema.session_status
  WHERE VARIABLE_NAME = 'Select_range';
--#
-- source: suite/perfschema/t/misc_global_status.test:48
SELECT * from test.t_range where (a >= 4) AND (a <= 6);
--#
-- source: suite/perfschema/t/misc_global_status.test:61
SELECT * from test.t_range where (a >= 5) AND (a <= 7);
--#
-- source: suite/perfschema/t/misc_global_status.test:76
SELECT `USER`, `HOST`, VARIABLE_NAME, VARIABLE_VALUE
  FROM performance_schema.status_by_account WHERE VARIABLE_NAME = 'Select_range'
  AND `USER` LIKE 'user%'
  ORDER BY `USER`;
--#
-- source: suite/perfschema/t/misc_global_status.test:115
DROP TABLE test.t_range;
--#
-- source: suite/perfschema/t/misc_global_status.test:117
REVOKE ALL PRIVILEGES, GRANT OPTION FROM user1@localhost;
--#
-- source: suite/perfschema/t/misc_global_status.test:118
REVOKE ALL PRIVILEGES, GRANT OPTION FROM user2@localhost;
--#
-- source: suite/perfschema/t/misc_global_status.test:119
REVOKE ALL PRIVILEGES, GRANT OPTION FROM user3@localhost;
--#
-- source: suite/perfschema/t/misc_global_status.test:121
DROP USER user2@localhost;
--#
-- source: suite/perfschema/t/misc_global_status.test:122
DROP USER user3@localhost;
--#
-- source: suite/perfschema/t/multi_table_io.test:10
drop schema if exists test1;
--#
-- source: suite/perfschema/t/multi_table_io.test:14
create schema test1;
--#
-- source: suite/perfschema/t/multi_table_io.test:17
insert into test.t1 values(1,'One');
--#
-- source: suite/perfschema/t/multi_table_io.test:18
create table test1.t2 like test.t1;
--#
-- source: suite/perfschema/t/multi_table_io.test:21
show create table test1.t2;
--#
-- source: suite/perfschema/t/multi_table_io.test:27
update performance_schema.setup_consumers set enabled = 'YES';
--#
-- source: suite/perfschema/t/multi_table_io.test:30
insert into test1.t2 select * from test.t1;
--#
-- source: suite/perfschema/t/multi_table_io.test:33
select * from test.t1 natural join test1.t2;
--#
-- source: suite/perfschema/t/multi_table_io.test:36
select * from test.t1 where col2 = (select col2 from test1.t2 where test.t1.col1 = test1.t2.col1);
--#
-- source: suite/perfschema/t/multi_table_io.test:39
update test.t1 AS a natural join test1.t2 AS b SET a.col2 = 'updated' , b.col2 = 'updated';
--#
-- source: suite/perfschema/t/multi_table_io.test:42
delete from test.t1, test1.t2 using test.t1 inner join test1.t2
where test.t1.col1 = test1.t2.col1;
--#
-- source: suite/perfschema/t/multi_table_io.test:50
drop schema test1;
--#
-- source: suite/perfschema/t/myisam_file_io.test:7
update performance_schema.setup_instruments set enabled='YES'
  where name like "wait/io/file/myisam/%";
--#
-- source: suite/perfschema/t/myisam_file_io.test:25
create table test.no_index_tab ( a varchar(255), b int ) engine=myisam;
--#
-- source: suite/perfschema/t/myisam_file_io.test:26
insert into no_index_tab set a = 'foo', b = 1;
--#
-- source: suite/perfschema/t/myisam_file_io.test:41
select event_name,
  left(source, locate(":", source)) as short_source,
  operation, number_of_bytes,
  substring(object_name, locate("no_index_tab", object_name)) as short_name
  from performance_schema.events_waits_history_long
  where operation not like "tell"
  and event_name like "wait/io/file/myisam/%"
  order by thread_id, event_id;
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:6
SELECT format_bytes(NULL);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:8
SELECT format_bytes(0);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:10
SELECT format_bytes(1);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:12
SELECT format_bytes(1023);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:14
SELECT format_bytes(1024);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:16
SELECT format_bytes(1025);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:18
SELECT format_bytes(1024 * 1024 - 200);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:20
SELECT format_bytes(1024 * 1024 - 1);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:22
SELECT format_bytes(1024 * 1024);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:24
SELECT format_bytes(1024 * 1024 + 1);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:26
SELECT format_bytes(1024 * 1024 + 200);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:28
SELECT format_bytes(1024 * 1024 * 1024 - 1);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:30
SELECT format_bytes(1024 * 1024 * 1024);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:32
SELECT format_bytes(1024 * 1024 * 1024 + 1);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:34
SELECT format_bytes(1024 * 1024 * 1024 * 1024 - 1);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:36
SELECT format_bytes(1024 * 1024 * 1024 * 1024);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:38
SELECT format_bytes(1024 * 1024 * 1024 * 1024 + 1);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:40
SELECT format_bytes(1024 * 1024 * 1024 * 1024 * 1024 - 1);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:42
SELECT format_bytes(1024 * 1024 * 1024 * 1024 * 1024);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:44
SELECT format_bytes(1024 * 1024 * 1024 * 1024 * 1024 + 1);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:46
SELECT format_bytes(power(2, 63));
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:50
SELECT format_bytes(1152921504606846976-1);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:52
SELECT format_bytes(x'1000000000000000'-1);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:55
SELECT format_bytes(1180591620717411434000);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:59
SELECT format_bytes(1024 * 1024 * -1);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:63
SELECT format_bytes(118059162071741143500099);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:65
SELECT format_bytes(-118059162071741143500099);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:67
SELECT format_bytes(pow(2,400));
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:71
SELECT format_bytes((pow(2, 63) - 1) * 2 + 1);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:75
SELECT format_bytes("foo");
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:77
SELECT format_bytes("");
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:79
SELECT format_bytes("118059162071741143500099");
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:81
SELECT format_bytes("-118059162071741143500099");
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:84
SELECT format_bytes("40000 * 2000");
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:86
SELECT format_bytes("40000 foo 2000");
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:91
CREATE TABLE memory_counts (id VARCHAR(10), bytes BIGINT UNSIGNED DEFAULT NULL) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:94
INSERT INTO memory_counts VALUES ('Bytes', 512);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:95
INSERT INTO memory_counts VALUES ('10 KiB', 10 * 1024);
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:96
INSERT INTO memory_counts VALUES ('20 MiB', 20 * pow(1024,2));
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:98
SELECT sum(bytes), format_bytes(sum(bytes)) FROM memory_counts;
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:101
INSERT INTO memory_counts VALUES ('30 GiB', 30 * pow(1024,3));
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:106
INSERT INTO memory_counts VALUES ('40 TiB', 40 * pow(1024,4));
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:111
INSERT INTO memory_counts VALUES ('50 PiB', 50 * pow(1024,5));
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:116
INSERT INTO memory_counts VALUES ('1 EiB', pow(1024,6));
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:118
SELECT id, format_bytes(bytes), bytes FROM memory_counts;
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:122
SELECT avg(bytes), format_bytes(avg(bytes)) FROM memory_counts;
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:124
SELECT max(bytes), format_bytes(max(bytes)) FROM memory_counts;
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:126
SELECT min(bytes), format_bytes(min(bytes)) FROM memory_counts;
--#
-- source: suite/perfschema/t/native_func_format_bytes.test:128
DROP TABLE memory_counts;
--#
-- source: suite/perfschema/t/native_func_format_time.test:6
SELECT format_pico_time(NULL);
--#
-- source: suite/perfschema/t/native_func_format_time.test:8
SELECT format_pico_time(0);
--#
-- source: suite/perfschema/t/native_func_format_time.test:10
SELECT format_pico_time(1);
--#
-- source: suite/perfschema/t/native_func_format_time.test:12
SELECT format_pico_time(999);
--#
-- source: suite/perfschema/t/native_func_format_time.test:14
SELECT format_pico_time(1000);
--#
-- source: suite/perfschema/t/native_func_format_time.test:16
SELECT format_pico_time(1001);
--#
-- source: suite/perfschema/t/native_func_format_time.test:18
SELECT format_pico_time(999999);
--#
-- source: suite/perfschema/t/native_func_format_time.test:20
SELECT format_pico_time(1000000);
--#
-- source: suite/perfschema/t/native_func_format_time.test:22
SELECT format_pico_time(1000001);
--#
-- source: suite/perfschema/t/native_func_format_time.test:24
SELECT format_pico_time(1010000);
--#
-- source: suite/perfschema/t/native_func_format_time.test:26
SELECT format_pico_time(987654321);
--#
-- source: suite/perfschema/t/native_func_format_time.test:28
SELECT format_pico_time(1000000000);
--#
-- source: suite/perfschema/t/native_func_format_time.test:30
SELECT format_pico_time(999876000000);
--#
-- source: suite/perfschema/t/native_func_format_time.test:32
SELECT format_pico_time(999999999999);
--#
-- source: suite/perfschema/t/native_func_format_time.test:34
SELECT format_pico_time(1000000000000);
--#
-- source: suite/perfschema/t/native_func_format_time.test:36
SELECT format_pico_time(59000000000000);
--#
-- source: suite/perfschema/t/native_func_format_time.test:38
SELECT format_pico_time(60000000000000);
--#
-- source: suite/perfschema/t/native_func_format_time.test:40
SELECT format_pico_time(3549000000000000);
--#
-- source: suite/perfschema/t/native_func_format_time.test:42
SELECT format_pico_time(3599000000000000);
--#
-- source: suite/perfschema/t/native_func_format_time.test:44
SELECT format_pico_time(3600000000000000);
--#
-- source: suite/perfschema/t/native_func_format_time.test:46
SELECT format_pico_time(power(2, 63));
--#
-- source: suite/perfschema/t/native_func_format_time.test:48
SELECT format_pico_time((power(2, 63) - 1) * 2 + 1);
--#
-- source: suite/perfschema/t/native_func_format_time.test:50
SELECT format_pico_time(36000000.495523);
--#
-- source: suite/perfschema/t/native_func_format_time.test:52
SELECT format_pico_time(1000 * pow(10,12) * 86400);
--#
-- source: suite/perfschema/t/native_func_format_time.test:54
SELECT format_pico_time(86400000000000000000);
--#
-- source: suite/perfschema/t/native_func_format_time.test:56
SELECT format_pico_time(86400000000000000000+5000);
--#
-- source: suite/perfschema/t/native_func_format_time.test:60
SELECT format_pico_time(1010000 * -1);
--#
-- source: suite/perfschema/t/native_func_format_time.test:64
SELECT format_pico_time(8650000000000000000099);
--#
-- source: suite/perfschema/t/native_func_format_time.test:66
SELECT format_pico_time(-8650000000000000000099);
--#
-- source: suite/perfschema/t/native_func_format_time.test:68
SELECT format_pico_time(8640000000000000000099 * 2);
--#
-- source: suite/perfschema/t/native_func_format_time.test:73
SELECT format_pico_time("foo");
--#
-- source: suite/perfschema/t/native_func_format_time.test:75
SELECT format_pico_time("");
--#
-- source: suite/perfschema/t/native_func_format_time.test:77
SELECT format_pico_time("118059162071741143500099");
--#
-- source: suite/perfschema/t/native_func_format_time.test:79
SELECT format_pico_time("-118059162071741143500099");
--#
-- source: suite/perfschema/t/native_func_format_time.test:82
SELECT format_pico_time("40000 * 2000");
--#
-- source: suite/perfschema/t/native_func_format_time.test:84
SELECT format_pico_time("40000 foo 2000");
--#
-- source: suite/perfschema/t/native_func_format_time.test:89
CREATE TABLE timer_waits (id VARCHAR(10), wait BIGINT UNSIGNED DEFAULT NULL) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;
--#
-- source: suite/perfschema/t/native_func_format_time.test:92
INSERT INTO timer_waits VALUES ('1 sec',          1000000000000);
--#
-- source: suite/perfschema/t/native_func_format_time.test:93
INSERT INTO timer_waits VALUES ('1 min',         60000000000000);
--#
-- source: suite/perfschema/t/native_func_format_time.test:94
INSERT INTO timer_waits VALUES ('1 hour',      3600000000000000);
--#
-- source: suite/perfschema/t/native_func_format_time.test:95
INSERT INTO timer_waits VALUES ('1 day',      86400000000000000);
--#
-- source: suite/perfschema/t/native_func_format_time.test:96
INSERT INTO timer_waits VALUES ('100 days', 8640000000000000000);
--#
-- source: suite/perfschema/t/native_func_format_time.test:98
SELECT id, format_pico_time(wait), wait FROM timer_waits;
--#
-- source: suite/perfschema/t/native_func_format_time.test:100
SELECT sum(wait), format_pico_time(sum(wait)) FROM timer_waits;
--#
-- source: suite/perfschema/t/native_func_format_time.test:102
SELECT avg(wait), format_pico_time(avg(wait)) FROM timer_waits;
--#
-- source: suite/perfschema/t/native_func_format_time.test:104
SELECT min(wait), format_pico_time(min(wait)) FROM timer_waits;
--#
-- source: suite/perfschema/t/native_func_format_time.test:106
SELECT max(wait), format_pico_time(max(wait)) FROM timer_waits;
--#
-- source: suite/perfschema/t/native_func_format_time.test:108
DROP TABLE timer_waits;
--#
-- source: suite/perfschema/t/native_func_thread_id.test:13
SELECT connection_id() INTO @cid;
--#
-- source: suite/perfschema/t/native_func_thread_id.test:17
SELECT thread_id FROM performance_schema.threads
  WHERE PROCESSLIST_ID = @cid INTO @tid;
--#
-- source: suite/perfschema/t/native_func_thread_id.test:34
SELECT thread_id FROM performance_schema.threads
  WHERE PROCESSLIST_ID = @cid_1 INTO @tid_1;
--#
-- source: suite/perfschema/t/native_func_thread_id.test:39
SELECT @cid <> @cid_1 AS "Expect 1";
--#
-- source: suite/perfschema/t/native_func_thread_id.test:40
SELECT @tid <> @tid_1 AS "Expect 1";
--#
-- source: suite/perfschema/t/native_func_thread_id.test:46
SELECT ps_current_thread_id() - @tid AS "Expect 0";
--#
-- source: suite/perfschema/t/native_func_thread_id.test:51
SELECT ps_current_thread_id(1);
--#
-- source: suite/perfschema/t/native_func_thread_id.test:57
SELECT ps_thread_id(NULL) AS "Expect NULL";
--#
-- source: suite/perfschema/t/native_func_thread_id.test:61
SELECT ps_thread_id(@cid) - @tid AS "Expect 0";
--#
-- source: suite/perfschema/t/native_func_thread_id.test:65
SELECT ps_thread_id(@cid_1) - @tid_1 AS "Expect 0";
--#
-- source: suite/perfschema/t/native_func_thread_id.test:69
SELECT ps_thread_id(@cid + 0) - @tid AS "Expect 0";
--#
-- source: suite/perfschema/t/native_func_thread_id.test:73
SELECT ps_thread_id(9999999) AS "Expect NULL";
--#
-- source: suite/perfschema/t/native_func_thread_id.test:77
SELECT ps_thread_id("foo") AS "Expect NULL";
--#
-- source: suite/perfschema/t/native_func_thread_id.test:81
SELECT ps_thread_id(-1) AS "Expect NULL";
--#
-- source: suite/perfschema/t/native_func_thread_id.test:86
SELECT ps_thread_id(1, 2);
--#
-- source: suite/perfschema/t/native_func_thread_id.test:91
SELECT ps_thread_id();
--#
-- source: suite/perfschema/t/native_func_thread_id.test:100
CREATE FUNCTION ps_current_thread_id() RETURNS varchar(100) return "This is function ps_current_thread_id()";
--#
-- source: suite/perfschema/t/native_func_thread_id.test:104
CREATE FUNCTION ps_thread_id() RETURNS varchar(100) return "This is a function ps_thread_id()";
--#
-- source: suite/perfschema/t/native_func_thread_id.test:120
DROP FUNCTION test.ps_current_thread_id;
--#
-- source: suite/perfschema/t/native_func_thread_id.test:121
DROP FUNCTION test.ps_thread_id;
--#
-- source: suite/perfschema/t/native_func_thread_id.test:127
SELECT PS_CURRENT_THREAD_ID() into @this_tid;
--#
-- source: suite/perfschema/t/native_func_thread_id.test:128
SELECT CONNECTION_ID() into @this_cid;
--#
-- source: suite/perfschema/t/native_func_thread_id_no_ps.test:7
SELECT @@global.performance_schema AS 'Expect 0';
--#
-- source: suite/perfschema/t/native_func_thread_id_no_ps.test:16
SELECT ps_current_thread_id();
--#
-- source: suite/perfschema/t/native_func_thread_id_no_ps.test:19
SELECT ps_thread_id(@cid);
--#
-- source: suite/perfschema/t/nesting.test:23
insert into performance_schema.setup_actors
  set host= 'localhost', user= 'user1', `role`= '%';
--#
-- source: suite/perfschema/t/nesting.test:26
update performance_schema.threads set instrumented='NO';
--#
-- source: suite/perfschema/t/nesting.test:29
update performance_schema.setup_instruments set enabled='NO', timed='NO';
--#
-- source: suite/perfschema/t/nesting.test:31
update performance_schema.setup_instruments set enabled='YES', timed='YES'
  where name in ('idle',
                 'wait/io/table/sql/handler',
                 'wait/lock/table/sql/handler',
                 'wait/synch/rwlock/sql/LOCK_grant',
                 'wait/synch/mutex/sql/THD::LOCK_thd_data',
                 'wait/synch/mutex/sql/THD::LOCK_thd_query',
                 'wait/io/file/sql/query_log');
--#
-- source: suite/perfschema/t/nesting.test:40
update performance_schema.setup_instruments set enabled='YES', timed='YES'
  where name like ('stage/sql/%');
--#
-- source: suite/perfschema/t/nesting.test:43
update performance_schema.setup_instruments set enabled='YES', timed='YES'
  where name in ('statement/sql/select',
                 'statement/abstract/new_packet',
                 'statement/abstract/Query',
                 'statement/com/error');
--#
-- source: suite/perfschema/t/nesting.test:54
truncate performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/nesting.test:55
truncate performance_schema.events_waits_history;
--#
-- source: suite/perfschema/t/nesting.test:56
truncate performance_schema.events_waits_history_long;
--#
-- source: suite/perfschema/t/nesting.test:57
truncate performance_schema.events_stages_current;
--#
-- source: suite/perfschema/t/nesting.test:58
truncate performance_schema.events_stages_history;
--#
-- source: suite/perfschema/t/nesting.test:59
truncate performance_schema.events_stages_history_long;
--#
-- source: suite/perfschema/t/nesting.test:60
truncate performance_schema.events_statements_current;
--#
-- source: suite/perfschema/t/nesting.test:70
select "MARKER_BEGIN" as marker;
--#
-- source: suite/perfschema/t/nesting.test:72
select "This is simple statement one" as payload;
--#
-- source: suite/perfschema/t/nesting.test:74
select "This is simple statement two" as payload;
--#
-- source: suite/perfschema/t/nesting.test:77
select "This is the first part of a multi query" as payload;
select "And this is the second part of a multi query" as payload;
select "With a third part to make things complete" as payload;
$$
delimiter ;$$

select "MARKER_END" as marker;

select "Con1 is done with payload" as status;

echo "================== con1 done ==================";

--connection default

set @con1_tid = (select thread_id from performance_schema.threads
  where processlist_user = 'user1');

select (@con1_tid is not null) as expected;

set @marker_begin = (select event_id from performance_schema.events_statements_history_long
  where sql_text like "%MARKER_BEGIN%" and thread_id = @con1_tid);

select (@marker_begin is not null) as expected;

set @marker_end = (select end_event_id from performance_schema.events_statements_history_long
  where sql_text like "%MARKER_END%" and thread_id = @con1_tid);

select (@marker_end is not null) as expected;


show global status like "performance_schema%_lost";

















select * from (
(
select (event_id - @marker_begin) as relative_event_id,
       (end_event_id - @marker_begin) as relative_end_event_id,
       event_name,
       sql_text as comment,
       nesting_event_type,
       (nesting_event_id - @marker_begin) as relative_nesting_event_id
   from performance_schema.events_statements_history_long
   where (thread_id = @con1_tid)
   and (@marker_begin <= event_id)
   and (end_event_id <= @marker_end)
)
union
(
select (event_id - @marker_begin) as relative_event_id,
       (end_event_id - @marker_begin) as relative_end_event_id,
       event_name,
       "(stage)" as comment,
       nesting_event_type,
       (nesting_event_id - @marker_begin) as relative_nesting_event_id
   from performance_schema.events_stages_history_long
   where (thread_id = @con1_tid)
   and (@marker_begin <= event_id)
   and (end_event_id <= @marker_end)
)
union
(
select (event_id - @marker_begin) as relative_event_id,
       (end_event_id - @marker_begin) as relative_end_event_id,
       event_name,
       operation as comment,
       nesting_event_type,
       (nesting_event_id - @marker_begin) as relative_nesting_event_id
   from performance_schema.events_waits_history_long
   where (thread_id = @con1_tid)
   and (@marker_begin <= event_id)
   and (end_event_id <= @marker_end)
)
) all_events
order by relative_event_id asc;



--disconnect con1

--disable_query_log
revoke all privileges, grant option from user1@localhost;
drop user user1@localhost;
flush privileges;

truncate table performance_schema.setup_actors;
insert into performance_schema.setup_actors
  select * from test.setup_actors;
drop table test.setup_actors;

update performance_schema.threads set instrumented='YES';
update performance_schema.setup_instruments set enabled='YES', timed='YES';

--enable_query_log
--#
-- source: suite/perfschema/t/no_threads.test:10
update performance_schema.setup_instruments set enabled='YES'
  where name like "wait/synch/mutex/mysys/THR_LOCK_myisam";
--#
-- source: suite/perfschema/t/no_threads.test:21
show global variables like "thread_handling";
--#
-- source: suite/perfschema/t/no_threads.test:24
show status like "Performance_schema_thread_instances_lost";
--#
-- source: suite/perfschema/t/no_threads.test:28
create table test.t1(a int);
--#
-- source: suite/perfschema/t/no_threads.test:30
show global variables like "performance_schema";
--#
-- source: suite/perfschema/t/no_threads.test:31
show global variables like "performance_schema_max_thread%";
--#
-- source: suite/perfschema/t/no_threads.test:35
select count(*) from performance_schema.threads
  where name like "thread/sql/main";
--#
-- source: suite/perfschema/t/no_threads.test:38
select count(*) from performance_schema.threads
  where name like "thread/sql/OneConnection";
--#
-- source: suite/perfschema/t/no_threads.test:41
select event_name, operation,
  left(source, locate(":", source)) as short_source
  from performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/no_threads.test:45
select event_name, operation,
  left(source, locate(":", source)) as short_source
  from performance_schema.events_waits_history;
--#
-- source: suite/perfschema/t/no_threads.test:49
select event_name, operation,
  left(source, locate(":", source)) as short_source
  from performance_schema.events_waits_history_long;
--#
-- source: suite/perfschema/t/one_thread_per_con.test:20
drop table if exists test.t2;
--#
-- source: suite/perfschema/t/one_thread_per_con.test:21
drop table if exists test.t3;
--#
-- source: suite/perfschema/t/one_thread_per_con.test:33
create table test.t1(a int) engine=MYISAM;
--#
-- source: suite/perfschema/t/one_thread_per_con.test:38
create table test.t2(a int) engine=MYISAM;
--#
-- source: suite/perfschema/t/one_thread_per_con.test:43
create table test.t3(a int) engine=MYISAM;
--#
-- source: suite/perfschema/t/one_thread_per_con.test:55
execute stmt_dump_events using @tid;
--#
-- source: suite/perfschema/t/one_thread_per_con.test:56
execute stmt_dump_thread using @tid;
--#
-- source: suite/perfschema/t/ortho_iter.test:8
drop procedure if exists check_instrument;
--#
-- source: suite/perfschema/t/ortho_iter.test:23
create procedure check_instrument(in instr_name varchar(128))
begin
  declare save_count_expected integer;
  declare count_expected integer;
  declare count_builtin_expected integer;
  declare count_global_expected integer;
  declare is_wait integer;
  declare is_wait_file integer;
  declare is_wait_socket integer;
  declare is_stage integer;
  declare is_statement integer;
  declare is_transaction integer;
  declare is_memory integer;
  declare is_wait_table integer;
  declare is_wait_file_table integer;
  declare is_wait_socket_table integer;
  declare is_stage_table integer;
  declare is_statement_table integer;
  declare is_transaction_table integer;
  declare is_memory_table integer;
  declare is_memory_global_table integer;
  declare pfs_table_name varchar(64);
  declare msg varchar(512);
  declare msg_detail varchar(512);
  declare cmd_1 varchar(512);
  declare cmd_2 varchar(512);
  declare done integer default 0;
  declare debug integer default 0;

  declare pfs_cursor CURSOR FOR
    select table_name from information_schema.tables
      where table_schema= 'performance_schema'
      and table_name like "%_by_event_name%"
      order by table_name;

  declare continue handler for sqlstate '02000'
    set done = 1;

  select (instr_name like "wait/%") or (instr_name like "idle") into is_wait;
  select (instr_name like "wait/io/file/%") into is_wait_file;
  select (instr_name like "wait/io/socket/%") into is_wait_socket;
  select (instr_name like "stage/%") into is_stage;
  select (instr_name like "statement/%") into is_statement;
  select (instr_name like "memory/%") into is_memory;
  select (instr_name like "transaction") into is_transaction;

  select instr_name, is_wait, is_wait_file, is_wait_socket, is_stage, is_statement, is_memory, is_transaction;

  select count(name)
    from performance_schema.setup_instruments
    where (name like (concat(instr_name, "%")))
    and (not name like "%/abstract/%")
    and (not name like "memory/performance_schema/%")
    into save_count_expected;

  select count(name)
    from performance_schema.setup_instruments
    where (name like (concat(instr_name, "%")))
    and (name like "memory/performance_schema/%")
    into count_builtin_expected;

  select count(name)
    from performance_schema.setup_instruments
    where (name like (concat(instr_name, "%")))
    and (name not like "memory/performance_schema/%")
    and (find_in_set(properties, 'global_statistics'))
  into count_global_expected;

  set cmd_1= "select count(*) from (select distinct event_name from performance_schema.";
  set cmd_2= concat(" where event_name like \"",
                    instr_name,
                    "%\") t into @count_actual");

  open pfs_cursor;
  repeat
    fetch pfs_cursor into pfs_table_name;
    if not done then
      select (pfs_table_name like "%waits%") into is_wait_table;
      select (pfs_table_name like "file_summary%") into is_wait_file_table;
      select (pfs_table_name like "socket_summary%") into is_wait_socket_table;
      select (pfs_table_name like "%stages%") into is_stage_table;
      select (pfs_table_name like "%statements%") into is_statement_table;
      select (pfs_table_name like "%memory%") into is_memory_table;
      select (pfs_table_name like "memory_summary_global_by_event_name") into is_memory_global_table;
      select (pfs_table_name like "%transaction%") into is_transaction_table;

      set count_expected = save_count_expected;

      if is_memory_global_table
      then
        set count_expected = save_count_expected + count_builtin_expected;
      end if;

      if is_memory_table = 1 and is_memory_global_table = 0
      then
        set count_expected = save_count_expected - count_global_expected;
      end if;

      select concat("Checking table ", pfs_table_name, " ...") as status;
      select concat(cmd_1, pfs_table_name, cmd_2) into @cmd;
      if debug = 1
      then
        select @cmd;
      end if;
      prepare stmt from @cmd;
      execute stmt;
      drop prepare stmt;
      set msg_detail= concat("table ", pfs_table_name,
                             ", instruments ", count_expected,
                             ", found ", @count_actual);

      if is_wait = 1
      then
        if is_wait_table = 1 and @count_actual <> count_expected
        then
          set msg= concat("Missing wait events: ", msg_detail);
          signal sqlstate '05000' set message_text= msg;
        end if;

        if is_wait_table = 0
           and is_wait_file_table = 0
           and is_wait_socket_table = 0
           and @count_actual <> 0
        then
          set msg= concat("Unexpected wait events: ", msg_detail);
          signal sqlstate '05000' set message_text= msg;
        end if;
      end if;

      if is_wait_file = 1
      then
        if is_wait_file_table = 1 and @count_actual <> count_expected
        then
          set msg= concat("Missing wait/io/file events: ", msg_detail);
          signal sqlstate '05000' set message_text= msg;
        end if;

        if is_wait_table = 0 and is_wait_file_table = 0 and @count_actual <> 0
        then
          set msg= concat("Unexpected wait/io/file events: ", msg_detail);
          signal sqlstate '05000' set message_text= msg;
        end if;
      end if;

      if is_wait_socket = 1
      then
        if is_wait_socket_table = 1 and @count_actual <> count_expected
        then
          set msg= concat("Missing wait/io/socket events: ", msg_detail);
          signal sqlstate '05000' set message_text= msg;
        end if;

        if is_wait_table = 0 and is_wait_socket_table = 0 and @count_actual <> 0
        then
          set msg= concat("Unexpected wait/io/socket events: ", msg_detail);
          signal sqlstate '05000' set message_text= msg;
        end if;
      end if;

      if is_stage = 1
      then
        if is_stage_table = 1 and @count_actual <> count_expected
        then
          set msg= concat("Missing stage events: ", msg_detail);
          signal sqlstate '05000' set message_text= msg;
        end if;

        if is_stage_table = 0 and @count_actual <> 0
        then
          set msg= concat("Unexpected stage events: ", msg_detail);
          signal sqlstate '05000' set message_text= msg;
        end if;
      end if;

      if is_statement = 1
      then
        if is_statement_table = 1 and @count_actual <> count_expected
        then
          set msg= concat("Missing statement events: ", msg_detail);
          signal sqlstate '05000' set message_text= msg;
        end if;

        if is_statement_table = 0 and @count_actual <> 0
        then
          set msg= concat("Unexpected statement events: ", msg_detail);
          signal sqlstate '05000' set message_text= msg;
        end if;
      end if;

      if is_memory = 1
      then
        if is_memory_table = 1 and @count_actual <> count_expected
        then
          set msg= concat("Missing memory events: ", msg_detail);
          signal sqlstate '05000' set message_text= msg;
        end if;

        if is_memory_table = 0 and @count_actual <> 0
        then
          set msg= concat("Unexpected memory events: ", msg_detail);
          signal sqlstate '05000' set message_text= msg;
        end if;
      end if;

      if is_transaction = 1
      then
        if is_transaction_table = 1 and @count_actual <> count_expected
        then
          set msg= concat("Missing transaction events: ", msg_detail);
          signal sqlstate '05000' set message_text= msg;
        end if;

        if is_transaction_table = 0 and @count_actual <> 0
        then
          set msg= concat("Unexpected transaction events: ", msg_detail);
          signal sqlstate '05000' set message_text= msg;
        end if;
      end if;

    end if;
  until done
  end repeat;
  close pfs_cursor;

  
  signal sqlstate '01000' set message_text='Done', mysql_errno=42000;
end
$
delimiter ;$

call check_instrument("wait/synch/mutex/");
call check_instrument("wait/synch/rwlock/");
call check_instrument("wait/synch/sxlock/");
call check_instrument("wait/synch/cond/");
call check_instrument("wait/synch/");
call check_instrument("wait/io/file/");
call check_instrument("wait/io/socket/");
call check_instrument("wait/io/table/");
call check_instrument("wait/io/");
call check_instrument("wait/lock/table/");
call check_instrument("wait/lock/");
call check_instrument("wait/");
call check_instrument("stage/");
call check_instrument("statement/com/");
call check_instrument("statement/sql/");
call check_instrument("statement/abstract/");
call check_instrument("statement/");
call check_instrument("idle");
call check_instrument("memory/");
call check_instrument("memory/performance_schema/");
call check_instrument("transaction");

drop procedure check_instrument;
--#
-- source: suite/perfschema/t/persisted_variables.test:21
SET @@persist.max_execution_time=DEFAULT, @@persist.max_user_connections=DEFAULT;
--#
-- source: suite/perfschema/t/pfs_example.test:2
select component_urn from mysql.component;
--#
-- source: suite/perfschema/t/pfs_example.test:9
select NAME, ENABLED, TIMED, PROPERTIES, VOLATILITY, DOCUMENTATION
  from performance_schema.setup_instruments
  where NAME like "%/pfs_example/%";
--#
-- source: suite/perfschema/t/pfs_example.test:14
select NAME, LOCKED_BY_THREAD_ID is not NULL
  from performance_schema.mutex_instances
  where NAME like "wait/synch/mutex/pfs_example/%";
--#
-- source: suite/perfschema/t/pfs_example.test:19
select NAME, WRITE_LOCKED_BY_THREAD_ID is not NULL, READ_LOCKED_BY_COUNT
  from performance_schema.rwlock_instances
  where NAME like "wait/synch/%/pfs_example/%";
--#
-- source: suite/perfschema/t/pfs_example.test:24
select NAME
  from performance_schema.cond_instances
  where NAME like "wait/synch/%/pfs_example/%";
--#
-- source: suite/perfschema/t/pfs_example.test:33
select NAME, ENABLED, TIMED, PROPERTIES, VOLATILITY, DOCUMENTATION
  from performance_schema.setup_instruments
  where NAME like "wait/synch/mutex/pfs_example/%";
--#
-- source: suite/perfschema/t/pfs_example.test:38
select *
  from performance_schema.mutex_instances
  where NAME like "%/pfs_example/%";
--#
-- source: suite/perfschema/t/pfs_example.test:43
select *
  from performance_schema.rwlock_instances
  where NAME like "%/pfs_example/%";
--#
-- source: suite/perfschema/t/pfs_example.test:48
select *
  from performance_schema.cond_instances
  where NAME like "%/pfs_example/%";
--#
-- source: suite/perfschema/t/pfs_example.test:53
select * from performance_schema.global_status
  where variable_name like "performance_schema%classes_lost";
--#
-- source: suite/perfschema/t/pfs_example_lifecycle.test:18
select NAME
  from performance_schema.mutex_instances
  where NAME like "%/pfs_example/%";
--#
-- source: suite/perfschema/t/pfs_fk.test:9
CREATE TABLE child (
    id INT,
    parent_id INT,
    INDEX par_ind (parent_id),
    FOREIGN KEY (parent_id)
        REFERENCES parent(id)
        ON DELETE CASCADE
) ENGINE=INNODB;
--#
-- source: suite/perfschema/t/pfs_fk.test:21
SET DEBUG_SYNC= 'alter_table_after_mdl_lock_fk SIGNAL mdl_fk_acquired WAIT_FOR resume';
--#
-- source: suite/perfschema/t/pfs_fk.test:25
SET DEBUG_SYNC= 'now WAIT_FOR mdl_fk_acquired';
--#
-- source: suite/perfschema/t/pfs_fk.test:27
SELECT OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, COLUMN_NAME,
  LOCK_TYPE, LOCK_DURATION, LOCK_STATUS
  FROM performance_schema.metadata_locks
  WHERE (OBJECT_TYPE = 'SCHEMA') AND (OBJECT_SCHEMA = 'test')
  ORDER BY OBJECT_SCHEMA, LOCK_TYPE, LOCK_DURATION, LOCK_STATUS;
--#
-- source: suite/perfschema/t/pfs_fk.test:33
SELECT OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, COLUMN_NAME,
  LOCK_TYPE, LOCK_DURATION, LOCK_STATUS
  FROM performance_schema.metadata_locks
  WHERE (OBJECT_TYPE = 'TABLE') AND (OBJECT_SCHEMA = 'test')
  ORDER BY OBJECT_SCHEMA, OBJECT_NAME, LOCK_TYPE, LOCK_DURATION, LOCK_STATUS;
--#
-- source: suite/perfschema/t/pfs_fk.test:39
SELECT OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, COLUMN_NAME,
  LOCK_TYPE, LOCK_DURATION, LOCK_STATUS
  FROM performance_schema.metadata_locks
  WHERE (OBJECT_TYPE = 'FOREIGN KEY') AND (OBJECT_SCHEMA = 'test')
  ORDER BY OBJECT_SCHEMA, OBJECT_NAME, LOCK_TYPE, LOCK_DURATION, LOCK_STATUS;
--#
-- source: suite/perfschema/t/pfs_fk.test:45
SET DEBUG_SYNC= 'now SIGNAL resume';
--#
-- source: suite/perfschema/t/prepared_statements.test:61
UPDATE performance_schema.setup_consumers SET ENABLED = 'NO';
--#
-- source: suite/perfschema/t/prepared_statements.test:88
UPDATE performance_schema.setup_consumers SET ENABLED = 'YES';
--#
-- source: suite/perfschema/t/prepared_statements.test:94
PREPARE st FROM 'SELECT SUM(1000 + ?) AS total';
--#
-- source: suite/perfschema/t/prepared_statements.test:100
SET @d=100;
--#
-- source: suite/perfschema/t/prepared_statements.test:101
EXECUTE st USING @d;
--#
-- source: suite/perfschema/t/prepared_statements.test:110
SET @d = @d + 100;
--#
-- source: suite/perfschema/t/prepared_statements.test:131
UPDATE performance_schema.setup_instruments SET ENABLED = 'NO' 
       WHERE NAME like "statement/sql/execute%";
--#
-- source: suite/perfschema/t/prepared_statements.test:134
SET @d=3274;
--#
-- source: suite/perfschema/t/prepared_statements.test:141
UPDATE performance_schema.setup_instruments SET ENABLED = 'NO'
       WHERE NAME like "statement/sql/prepare%";
--#
-- source: suite/perfschema/t/prepared_statements.test:152
UPDATE performance_schema.setup_instruments SET ENABLED = 'YES'
       WHERE NAME like "statement/sql/prepare%";
--#
-- source: suite/perfschema/t/prepared_statements.test:154
UPDATE performance_schema.setup_instruments SET ENABLED = 'YES' 
       WHERE NAME like "statement/sql/execute%";
--#
-- source: suite/perfschema/t/prepared_statements.test:160
CREATE TABLE tab(
   Id   INT,
   name CHAR(10),
   age  INT
);
--#
-- source: suite/perfschema/t/prepared_statements.test:166
INSERT INTO tab VALUES(1,"Nakshatr",25),(2,"chanda",24),(3,"tejas",78);
--#
-- source: suite/perfschema/t/prepared_statements.test:168
PREPARE st FROM 'SELECT * FROM tab';
--#
-- source: suite/perfschema/t/prepared_statements.test:180
ALTER TABLE tab DROP COLUMN age;
--#
-- source: suite/perfschema/t/prepared_statements.test:188
ALTER TABLE tab ADD COLUMN age INT NULL;
--#
-- source: suite/perfschema/t/prepared_stmts_by_stored_programs.test:9
TRUNCATE TABLE performance_schema.prepared_statements_instances;
--#
-- source: suite/perfschema/t/prepared_stmts_by_stored_programs.test:14
CREATE TABLE t
(
  a INT,
  b CHAR(10),
  name CHAR(10)
);
--#
-- source: suite/perfschema/t/prepared_stmts_by_stored_programs.test:21
INSERT INTO t VALUES (1,"kuchipudi","Vempati");
--#
-- source: suite/perfschema/t/prepared_stmts_by_stored_programs.test:22
INSERT INTO t VALUES (2,"odissi","Mohapatra");
--#
-- source: suite/perfschema/t/prepared_stmts_by_stored_programs.test:23
INSERT INTO t VALUES (3,"kathak","Maharaj");
--#
-- source: suite/perfschema/t/prepared_stmts_by_stored_programs.test:24
INSERT INTO t VALUES (4,"mohiyattam","Kalyanikutty");
--#
-- source: suite/perfschema/t/prepared_stmts_by_stored_programs.test:25
INSERT INTO t VALUES (5,"manipuri","Guru");
--#
-- source: suite/perfschema/t/prepared_stmts_by_stored_programs.test:26
INSERT INTO t VALUES (6,"kathakali","Manavedan");
--#
-- source: suite/perfschema/t/privilege.test:5
create user 'pfs_user_1'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:6
create user 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:7
create user 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:9
grant ALL on *.* to 'pfs_user_1'@localhost with GRANT OPTION;
--#
-- source: suite/perfschema/t/privilege.test:14
grant ALL on performance_schema.* to 'pfs_user_2'@localhost
  with GRANT OPTION;
--#
-- source: suite/perfschema/t/privilege.test:18
grant CREATE on performance_schema.* to 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:21
grant REFERENCES on performance_schema.* to 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:24
grant INDEX on performance_schema.* to 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:27
grant ALTER on performance_schema.* to 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:30
grant CREATE TEMPORARY TABLES on performance_schema.* to 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:33
grant EXECUTE on performance_schema.* to 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:36
grant CREATE VIEW on performance_schema.* to 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:39
grant SHOW VIEW on performance_schema.* to 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:42
grant CREATE ROUTINE on performance_schema.* to 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:45
grant ALTER ROUTINE on performance_schema.* to 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:48
grant EVENT on performance_schema.* to 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:51
grant TRIGGER on performance_schema.* to 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:55
grant SELECT on performance_schema.* to 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:56
grant INSERT on performance_schema.* to 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:57
grant UPDATE on performance_schema.* to 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:58
grant DELETE on performance_schema.* to 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:60
grant DROP on performance_schema.* to 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:62
grant LOCK TABLES on performance_schema.* to 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:70
grant ALL on performance_schema.setup_instruments to 'pfs_user_3'@localhost
  with GRANT OPTION;
--#
-- source: suite/perfschema/t/privilege.test:74
grant CREATE on performance_schema.setup_instruments to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:77
grant DROP on performance_schema.setup_instruments to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:80
grant REFERENCES on performance_schema.setup_instruments to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:83
grant INDEX on performance_schema.setup_instruments to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:86
grant ALTER on performance_schema.setup_instruments to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:89
grant CREATE VIEW on performance_schema.setup_instruments to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:92
grant SHOW VIEW on performance_schema.setup_instruments to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:95
grant TRIGGER on performance_schema.setup_instruments to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:98
grant INSERT on performance_schema.setup_instruments to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:101
grant DELETE on performance_schema.setup_instruments to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:103
grant SELECT on performance_schema.setup_instruments to 'pfs_user_3'@localhost
  with GRANT OPTION;
--#
-- source: suite/perfschema/t/privilege.test:106
grant UPDATE on performance_schema.setup_instruments to 'pfs_user_3'@localhost
  with GRANT OPTION;
--#
-- source: suite/perfschema/t/privilege.test:110
grant ALL on performance_schema.events_waits_current to 'pfs_user_3'@localhost
  with GRANT OPTION;
--#
-- source: suite/perfschema/t/privilege.test:114
grant CREATE on performance_schema.events_waits_current to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:117
grant DROP on performance_schema.events_waits_current to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:120
grant REFERENCES on performance_schema.events_waits_current to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:123
grant INDEX on performance_schema.events_waits_current to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:126
grant ALTER on performance_schema.events_waits_current to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:129
grant CREATE VIEW on performance_schema.events_waits_current to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:132
grant SHOW VIEW on performance_schema.events_waits_current to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:135
grant TRIGGER on performance_schema.events_waits_current to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:138
grant INSERT on performance_schema.events_waits_current to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:141
grant UPDATE on performance_schema.events_waits_current to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:144
grant DELETE on performance_schema.events_waits_current to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:146
grant SELECT on performance_schema.events_waits_current to 'pfs_user_3'@localhost
  with GRANT OPTION;
--#
-- source: suite/perfschema/t/privilege.test:150
grant ALL on performance_schema.file_instances to 'pfs_user_3'@localhost
  with GRANT OPTION;
--#
-- source: suite/perfschema/t/privilege.test:154
grant CREATE on performance_schema.file_instances to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:157
grant DROP on performance_schema.file_instances to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:160
grant REFERENCES on performance_schema.file_instances to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:163
grant INDEX on performance_schema.file_instances to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:166
grant ALTER on performance_schema.file_instances to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:169
grant CREATE VIEW on performance_schema.file_instances to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:172
grant SHOW VIEW on performance_schema.file_instances to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:175
grant TRIGGER on performance_schema.file_instances to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:178
grant INSERT on performance_schema.file_instances to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:181
grant UPDATE on performance_schema.file_instances to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:184
grant DELETE on performance_schema.file_instances to 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:186
grant SELECT on performance_schema.file_instances to 'pfs_user_3'@localhost
  with GRANT OPTION;
--#
-- source: suite/perfschema/t/privilege.test:190
grant LOCK TABLES on performance_schema.* to 'pfs_user_3'@localhost
  with GRANT OPTION;
--#
-- source: suite/perfschema/t/privilege.test:217
revoke all privileges, grant option from 'pfs_user_1'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:218
revoke all privileges, grant option from 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:219
revoke all privileges, grant option from 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:220
drop user 'pfs_user_1'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:221
drop user 'pfs_user_2'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:222
drop user 'pfs_user_3'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:226
DROP SCHEMA performance_schema;
--#
-- source: suite/perfschema/t/privilege.test:231
CREATE user pfs_user_4;
--#
-- source: suite/perfschema/t/privilege.test:243
SELECT event_id FROM performance_schema.events_waits_history;
--#
-- source: suite/perfschema/t/privilege.test:246
SELECT event_id FROM performance_schema.events_waits_history_long;
--#
-- source: suite/perfschema/t/privilege.test:249
SELECT event_id FROM performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/privilege.test:252
SELECT event_name FROM performance_schema.events_waits_summary_by_instance;
--#
-- source: suite/perfschema/t/privilege.test:255
SELECT event_name FROM performance_schema.file_summary_by_instance;
--#
-- source: suite/perfschema/t/privilege.test:275
UPDATE performance_schema.setup_consumers SET enabled = 'YES';
--#
-- source: suite/perfschema/t/privilege.test:294
GRANT UPDATE ON performance_schema.setup_consumers TO pfs_user_4;
--#
-- source: suite/perfschema/t/privilege.test:295
GRANT UPDATE, SELECT ON performance_schema.setup_instruments TO pfs_user_4;
--#
-- source: suite/perfschema/t/privilege.test:296
GRANT DROP ON performance_schema.events_waits_current TO pfs_user_4;
--#
-- source: suite/perfschema/t/privilege.test:297
GRANT DROP ON performance_schema.events_waits_history TO pfs_user_4;
--#
-- source: suite/perfschema/t/privilege.test:298
GRANT DROP ON performance_schema.events_waits_history_long TO pfs_user_4;
--#
-- source: suite/perfschema/t/privilege.test:319
REVOKE ALL PRIVILEGES, GRANT OPTION FROM pfs_user_4;
--#
-- source: suite/perfschema/t/privilege.test:320
DROP USER pfs_user_4;
--#
-- source: suite/perfschema/t/privilege.test:329
CREATE USER 'user_name_len_22_01234'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:332
GRANT ALL ON performance_schema.* TO 'user_name_len_22_01234'@localhost with GRANT OPTION;
--#
-- source: suite/perfschema/t/privilege.test:334
REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'user_name_len_22_01234'@localhost;
--#
-- source: suite/perfschema/t/privilege.test:335
DROP USER 'user_name_len_22_01234'@localhost;
--#
-- source: suite/perfschema/t/privilege_table_io.test:8
ALTER TABLE test.marker STATS_AUTO_RECALC=0;
--#
-- source: suite/perfschema/t/privilege_table_io.test:20
optimize table mysql.host;
--#
-- source: suite/perfschema/t/privilege_table_io.test:21
optimize table mysql.user;
--#
-- source: suite/perfschema/t/privilege_table_io.test:22
optimize table mysql.db;
--#
-- source: suite/perfschema/t/privilege_table_io.test:23
optimize table mysql.proxies_priv;
--#
-- source: suite/perfschema/t/privilege_table_io.test:24
optimize table mysql.tables_priv;
--#
-- source: suite/perfschema/t/privilege_table_io.test:25
optimize table mysql.procs_priv;
--#
-- source: suite/perfschema/t/privilege_table_io.test:26
optimize table mysql.servers;
--#
-- source: suite/perfschema/t/privilege_table_io.test:37
show create table test.marker;
--#
-- source: suite/perfschema/t/privilege_table_io.test:38
show global status;
--#
-- source: suite/perfschema/t/privilege_table_io.test:39
show global variables;
--#
-- source: suite/perfschema/t/privilege_table_io.test:45
update performance_schema.setup_objects set enabled='YES'
  where object_type='TABLE' and object_schema= 'mysql';
--#
-- source: suite/perfschema/t/privilege_table_io.test:52
insert into test.marker set a = 1;
--#
-- source: suite/perfschema/t/privilege_table_io.test:56
show global variables like "performance_schema%table%";
--#
-- source: suite/perfschema/t/privilege_table_io.test:57
show global status like "performance_schema%table%";
--#
-- source: suite/perfschema/t/privilege_table_io.test:65
update performance_schema.setup_objects set enabled='NO'
  where object_type='TABLE' and object_schema= 'mysql';
--#
-- source: suite/perfschema/t/processlist.test:22
create user user1@localhost, user2@localhost,
            user3@localhost, user4@localhost;
--#
-- source: suite/perfschema/t/processlist.test:28
grant ALL on *.* to user4@localhost;
--#
-- source: suite/perfschema/t/processlist.test:34
create table test.t1 (s1 int, s2 int, s3 int, s4 int);
--#
-- source: suite/perfschema/t/processlist.test:40
insert into test.t1 values(1, 1, 1, 1);
--#
-- source: suite/perfschema/t/processlist.test:41
insert into test.t1 values(2, 2, 2, 2);
--#
-- source: suite/perfschema/t/processlist.test:42
insert into test.t1 values(3, 3, 3, 3);
--#
-- source: suite/perfschema/t/processlist.test:43
insert into test.t1 values(4, 4, 4, 4);
--#
-- source: suite/perfschema/t/processlist.test:106
SET DEBUG_SYNC='pfs_show_processlist_performance_schema SIGNAL pfs_processlist_pfs WAIT_FOR continue';
--#
-- source: suite/perfschema/t/processlist.test:112
SET DEBUG_SYNC='now WAIT_FOR pfs_processlist_pfs';
--#
-- source: suite/perfschema/t/processlist.test:135
SET DEBUG_SYNC='pfs_show_processlist_legacy SIGNAL pfs_processlist_legacy WAIT_FOR continue';
--#
-- source: suite/perfschema/t/processlist.test:141
SET DEBUG_SYNC='now WAIT_FOR pfs_processlist_legacy';
--#
-- source: suite/perfschema/t/processlist.test:194
drop user user2@localhost;
--#
-- source: suite/perfschema/t/processlist.test:195
drop user user3@localhost;
--#
-- source: suite/perfschema/t/processlist.test:196
drop user user4@localhost;
--#
-- source: suite/perfschema/t/processlist_acl.test:23
create user user_00@localhost, user_01@localhost;
--#
-- source: suite/perfschema/t/processlist_acl.test:24
grant ALL   on *.* to user_00@localhost;
--#
-- source: suite/perfschema/t/processlist_acl.test:25
grant ALL   on *.* to user_01@localhost;
--#
-- source: suite/perfschema/t/processlist_acl.test:29
create user user_all@localhost, user_none@localhost;
--#
-- source: suite/perfschema/t/processlist_acl.test:30
grant ALL   on *.* to user_all@localhost;
--#
-- source: suite/perfschema/t/processlist_acl.test:31
grant USAGE on *.* to user_none@localhost;
--#
-- source: suite/perfschema/t/processlist_acl.test:39
show grants for user_none@localhost;
--#
-- source: suite/perfschema/t/processlist_acl.test:131
select count(*) as "Expect 0" from performance_schema.processlist
  where user not in ('user_none');
--#
-- source: suite/perfschema/t/processlist_acl.test:191
drop user user_00@localhost;
--#
-- source: suite/perfschema/t/processlist_acl.test:192
drop user user_01@localhost;
--#
-- source: suite/perfschema/t/processlist_acl.test:193
drop user user_all@localhost;
--#
-- source: suite/perfschema/t/processlist_acl.test:194
drop user user_none@localhost;
--#
-- source: suite/perfschema/t/processlist_anonymous.test:8
SELECT @@global.performance_schema_show_processlist INTO @save_processlist;
--#
-- source: suite/perfschema/t/processlist_anonymous.test:19
SELECT * FROM INFORMATION_SCHEMA.PROCESSLIST;
--#
-- source: suite/perfschema/t/processlist_anonymous.test:22
SELECT * FROM performance_schema.processlist;
--#
-- source: suite/perfschema/t/processlist_anonymous.test:47
GRANT PROCESS ON *.* TO ''@'localhost';
--#
-- source: suite/perfschema/t/processlist_anonymous.test:56
SELECT count(*) >= 2 FROM INFORMATION_SCHEMA.PROCESSLIST;
--#
-- source: suite/perfschema/t/processlist_anonymous.test:59
SELECT count(*) >= 2 FROM performance_schema.processlist;
--#
-- source: suite/perfschema/t/processlist_anonymous.test:66
SELECT "Previous statement is now completed." as status;
--#
-- source: suite/perfschema/t/processlist_anonymous.test:70
SELECT EVENT_NAME, SQL_TEXT, ROWS_SENT as BROKEN_ROWS_SENT
  FROM performance_schema.events_statements_history
  WHERE SQL_TEXT = "SHOW PROCESSLIST";
--#
-- source: suite/perfschema/t/processlist_anonymous.test:100
SELECT EVENT_NAME, SQL_TEXT, ROWS_SENT >= 2
  FROM performance_schema.events_statements_history
  WHERE SQL_TEXT = "SHOW PROCESSLIST";
--#
-- source: suite/perfschema/t/processlist_misc.test:42
CREATE USER 'test_processlist'@'localhost';
--#
-- source: suite/perfschema/t/processlist_misc.test:43
GRANT ALL ON *.* TO 'test_processlist'@'localhost';
--#
-- source: suite/perfschema/t/processlist_misc.test:86
DROP USER 'test_processlist'@'localhost';
--#
-- source: suite/perfschema/t/processlist_no_pfs.test:6
select * from information_schema.engines
  where engine = "PERFORMANCE_SCHEMA";
--#
-- source: suite/perfschema/t/processlist_no_pfs.test:14
select @@global.performance_schema_show_processlist;
--#
-- source: suite/perfschema/t/processlist_port.test:16
create user user0@localhost;
--#
-- source: suite/perfschema/t/processlist_port.test:17
grant ALL on *.* to user0@localhost;
--#
-- source: suite/perfschema/t/processlist_port.test:25
grant USAGE on *.* to user1@localhost;
--#
-- source: suite/perfschema/t/processlist_port.test:32
show grants for user1@localhost;
--#
-- source: suite/perfschema/t/processlist_port.test:38
select connection_id() into @con_user0_id;
--#
-- source: suite/perfschema/t/processlist_reg_user.test:12
CREATE USER 'regular'@'localhost';
--#
-- source: suite/perfschema/t/processlist_reg_user.test:19
SELECT USER, INFO FROM INFORMATION_SCHEMA.PROCESSLIST;
--#
-- source: suite/perfschema/t/processlist_reg_user.test:22
SELECT USER, INFO FROM performance_schema.processlist;
--#
-- source: suite/perfschema/t/processlist_reg_user.test:60
SELECT EVENT_NAME, SQL_TEXT, ROWS_SENT
  FROM performance_schema.events_statements_history
  WHERE SQL_TEXT = "SHOW PROCESSLIST";
--#
-- source: suite/perfschema/t/processlist_reg_user.test:68
GRANT PROCESS ON *.* TO 'regular'@'localhost';
--#
-- source: suite/perfschema/t/processlist_reg_user.test:128
DROP USER 'regular'@'localhost';
--#
-- source: suite/perfschema/t/read_only.test:12
set @start_super_read_only= @@global.super_read_only;
--#
-- source: suite/perfschema/t/read_only.test:15
grant SELECT, UPDATE on performance_schema.* to pfsuser@localhost;
--#
-- source: suite/perfschema/t/read_only.test:51
grant super on *.* to pfsuser@localhost;
--#
-- source: suite/perfschema/t/read_only.test:71
select @@global.super_read_only;
--#
-- source: suite/perfschema/t/read_only.test:92
grant DROP on performance_schema.* to pfsuser@localhost;
--#
-- source: suite/perfschema/t/read_only.test:93
grant EXECUTE on procedure sys.ps_truncate_all_tables to pfsuser@localhost;
--#
-- source: suite/perfschema/t/read_only.test:108
call sys.ps_truncate_all_tables(0);
--#
-- source: suite/perfschema/t/read_only.test:137
revoke SUPER on *.* from pfsuser@localhost;
--#
-- source: suite/perfschema/t/relaylog.test:34
select
  substring(file_name, locate("master-", file_name)) as FILE_NAME,
  EVENT_NAME,
  if (count_read > 0, "MANY", "NONE") as COUNT_READ,
  if (count_write > 0,"MANY", "NONE") as COUNT_WRITE,
  if (sum_number_of_bytes_read > 0, "MANY", "NONE") as SUM_NUMBER_OF_BYTES_READ,
  if (sum_number_of_bytes_write > 0, "MANY", "NONE") as SUM_NUMBER_OF_BYTES_WRITE
  from performance_schema.file_summary_by_instance
  where file_name like "%master-%" order by file_name;
--#
-- source: suite/perfschema/t/relaylog.test:44
select * from performance_schema.file_summary_by_instance
  where file_name like "%slave-%" order by file_name;
--#
-- source: suite/perfschema/t/relaylog.test:49
select
  substring(file_name, locate("master-", file_name)) as FILE_NAME,
  EVENT_NAME,
  if (count_read > 0, "MANY", "NONE") as COUNT_READ,
  if (count_write > 0,"MANY", "NONE") as COUNT_WRITE,
  if (sum_number_of_bytes_read > 0, "MANY", "NONE") as SUM_NUMBER_OF_BYTES_READ,
  if (sum_number_of_bytes_write > 0, "MANY", "NONE") as SUM_NUMBER_OF_BYTES_WRITE
  from performance_schema.file_summary_by_instance
  where event_name like "%binlog%" order by file_name;
--#
-- source: suite/perfschema/t/relaylog.test:59
select
  EVENT_NAME,
  if (count_read > 0, "MANY", "NONE") as COUNT_READ,
  if (count_write > 0,"MANY", "NONE") as COUNT_WRITE,
  if (sum_number_of_bytes_read > 0, "MANY", "NONE") as SUM_NUMBER_OF_BYTES_READ,
  if (sum_number_of_bytes_write > 0, "MANY", "NONE") as SUM_NUMBER_OF_BYTES_WRITE
  from performance_schema.file_summary_by_event_name
  where event_name like "%binlog%" order by event_name;
--#
-- source: suite/perfschema/t/relaylog.test:68
select
  EVENT_NAME,
  if (count_star > 0, "MANY", "NONE") as COUNT_STAR
  from performance_schema.events_waits_summary_global_by_event_name
  where event_name like "%MYSQL_BIN_LOG%"
  and event_name not like "%MYSQL_BIN_LOG::update_cond"
  order by event_name;
--#
-- source: suite/perfschema/t/relaylog.test:78
select * from performance_schema.file_summary_by_instance
  where event_name like "%relaylog%" order by file_name;
--#
-- source: suite/perfschema/t/relaylog.test:81
select * from performance_schema.file_summary_by_event_name
  where event_name like "%relaylog%" order by event_name;
--#
-- source: suite/perfschema/t/relaylog.test:84
select EVENT_NAME,
  if (count_star > 0, "MANY", "NONE") as COUNT_STAR,
  if (sum_timer_wait > 0, "MANY", "NONE") as SUM_TIMER_WAIT,
  if (min_timer_wait > 0, "MANY", "NONE") as MIN_TIMER_WAIT,
  if (avg_timer_wait > 0, "MANY", "NONE") as AVG_TIMER_WAIT,
  if (max_timer_wait > 0, "MANY", "NONE") as MAX_TIMER_WAIT
  from performance_schema.events_waits_summary_global_by_event_name
  where event_name like "%MYSQL_RELAY_LOG%"
  and event_name not like "%MYSQL_RELAY_LOG::update_cond"
  order by event_name;
--#
-- source: suite/perfschema/t/relaylog.test:98
select * from performance_schema.file_summary_by_instance
  where file_name like "%master-%" order by file_name;
--#
-- source: suite/perfschema/t/relaylog.test:101
select
  substring(file_name, locate("slave-", file_name)) as FILE_NAME,
  EVENT_NAME,
  if (count_read > 0, "MANY", "NONE") as COUNT_READ,
  if (count_write > 0,"MANY", "NONE") as COUNT_WRITE,
  if (sum_number_of_bytes_read > 0, "MANY", "NONE") as SUM_NUMBER_OF_BYTES_READ,
  if (sum_number_of_bytes_write > 0, "MANY", "NONE") as SUM_NUMBER_OF_BYTES_WRITE
  from performance_schema.file_summary_by_instance
  where file_name like "%slave-%"
  and (file_name not like "%slave-relay-bin.0%"
       or file_name like "%slave-relay-bin.000001"
       or file_name like "%slave-relay-bin.000002")
  order by file_name;
--#
-- source: suite/perfschema/t/relaylog.test:117
select
  substring(file_name, locate("slave-", file_name)) as FILE_NAME,
  EVENT_NAME,
  if (count_read > 0, "MANY", "NONE") as COUNT_READ,
  if (count_write > 0,"MANY", "NONE") as COUNT_WRITE,
  if (sum_number_of_bytes_read > 0, "MANY", "NONE") as SUM_NUMBER_OF_BYTES_READ,
  if (sum_number_of_bytes_write > 0, "MANY", "NONE") as SUM_NUMBER_OF_BYTES_WRITE
  from performance_schema.file_summary_by_instance
  where event_name like "%binlog%" order by file_name;
--#
-- source: suite/perfschema/t/relaylog.test:146
select
  substring(file_name, locate("slave-", file_name)) as FILE_NAME,
  EVENT_NAME,
  if (count_read > 0, "MANY", "NONE") as COUNT_READ,
  if (count_write > 0,"MANY", "NONE") as COUNT_WRITE,
  if (sum_number_of_bytes_read > 0, "MANY", "NONE") as SUM_NUMBER_OF_BYTES_READ,
  if (sum_number_of_bytes_write > 0, "MANY", "NONE") as SUM_NUMBER_OF_BYTES_WRITE
  from performance_schema.file_summary_by_instance
  where event_name like "%relaylog%"
  and (file_name not like "%slave-relay-bin.0%"
       or file_name like "%slave-relay-bin.000001"
       or file_name like "%slave-relay-bin.000002")
  order by file_name;
--#
-- source: suite/perfschema/t/relaylog.test:160
select
  EVENT_NAME,
  if (count_read > 0, "MANY", "NONE") as COUNT_READ,
  if (count_write > 0,"MANY", "NONE") as COUNT_WRITE,
  if (sum_number_of_bytes_read > 0, "MANY", "NONE") as SUM_NUMBER_OF_BYTES_READ,
  if (sum_number_of_bytes_write > 0, "MANY", "NONE") as SUM_NUMBER_OF_BYTES_WRITE
  from performance_schema.file_summary_by_event_name
  where event_name like "%relaylog%" order by event_name;
--#
-- source: suite/perfschema/t/relaylog.test:169
select
  EVENT_NAME,
  if (count_star > 0, "MANY", "NONE") as COUNT_STAR
  from performance_schema.events_waits_summary_global_by_event_name
  where event_name like "%MYSQL_RELAY_LOG%"
  and event_name not like "%MYSQL_RELAY_LOG::update_cond"
  order by event_name;
--#
-- source: suite/perfschema/t/rewritten_queries.test:15
CREATE TABLE test.t1(a int, b varchar(80));
--#
-- source: suite/perfschema/t/rewritten_queries.test:16
INSERT INTO test.t1 VALUES (1, "a"), (2, "b"), (3, "c");
--#
-- source: suite/perfschema/t/rewritten_queries.test:20
SELECT * FROM test.t1 FOR UPDATE;
--#
-- source: suite/perfschema/t/rewritten_queries.test:26
SELECT "This is not secret" as normal_query;
--#
-- source: suite/perfschema/t/rewritten_queries.test:77
CREATE USER alice IDENTIFIED BY 'thisisapassword';
--#
-- source: suite/perfschema/t/rewritten_queries.test:94
PREPARE stmt FROM "SELECT 'This is not a secret either' as prepared_query";
--#
-- source: suite/perfschema/t/rewritten_queries.test:148
PREPARE stmt FROM "INSERT INTO test.t1 VALUES (5, 'This is not secret either')";
--#
-- source: suite/perfschema/t/rewritten_queries.test:216
PREPARE stmt FROM "CREATE USER bob IDENTIFIED BY 'thisisapassword'";
--#
-- source: suite/perfschema/t/rewritten_queries.test:266
DROP USER alice;
--#
-- source: suite/perfschema/t/rewritten_queries.test:267
DROP USER bob;
--#
-- source: suite/perfschema/t/rollback_table_io.test:21
set autocommit = off;
--#
-- source: suite/perfschema/t/rollback_table_io.test:25
delete from test.t1 where col1 = 1;
--#
-- source: suite/perfschema/t/rollback_table_io.test:29
update test.t1 set col2 = 'Updated' where col1 = 1;
--#
-- source: suite/perfschema/t/rollback_table_io.test:33
insert into test.t1 values(2,'Two');
--#
-- source: suite/perfschema/t/rpl_gtid_func.test:10
drop table if exists test.marker;
--#
-- source: suite/perfschema/t/rpl_gtid_func.test:13
create table test.marker(a int) engine=innodb;
--#
-- source: suite/perfschema/t/rpl_gtid_func.test:14
insert into test.marker values (1);
--#
-- source: suite/perfschema/t/rpl_gtid_func.test:15
select * from test.marker;
--#
-- source: suite/perfschema/t/rpl_gtid_func.test:29
update performance_schema.setup_instruments
  set enabled='YES', timed='NO';
--#
-- source: suite/perfschema/t/rpl_gtid_func.test:35
select * from performance_schema.setup_instruments
  where timed='NO' and name not like "memory/%";
--#
-- source: suite/perfschema/t/rpl_gtid_func.test:38
select "This better be in the master" as in_master_digest;
--#
-- source: suite/perfschema/t/rpl_gtid_func.test:40
insert into performance_schema.setup_objects
  values ('TABLE', 'master', 'foo', 'YES', 'YES');
--#
-- source: suite/perfschema/t/rpl_gtid_func.test:46
select digest, digest_text, count_star
  from performance_schema.events_statements_summary_by_digest
  where digest_text like "%in_%_digest%";
--#
-- source: suite/perfschema/t/rpl_gtid_func.test:50
insert into test.marker values (2);
--#
-- source: suite/perfschema/t/rpl_gtid_func.test:57
select * from performance_schema.setup_instruments
  where timed='YES';
--#
-- source: suite/perfschema/t/rpl_gtid_func.test:60
select "This better be in the slave" as in_slave_digest;
--#
-- source: suite/perfschema/t/rpl_gtid_func.test:62
insert into performance_schema.setup_objects
  values ('TABLE', 'slave', 'foo', 'YES', 'YES');
--#
-- source: suite/perfschema/t/rpl_gtid_func.test:74
delete from performance_schema.setup_objects
  where object_schema='master';
--#
-- source: suite/perfschema/t/rpl_gtid_func.test:79
delete from performance_schema.setup_objects
  where object_schema='slave';
--#
-- source: suite/perfschema/t/rpl_gtid_func.test:86
drop table test.marker;
--#
-- source: suite/perfschema/t/rpl_statements.test:30
select thread_id into @my_thread_id
  from performance_schema.threads
  where processlist_id = connection_id();
--#
-- source: suite/perfschema/t/rpl_statements.test:35
update performance_schema.setup_instruments
  set enabled='no', timed='no'
  where name like '%statement/%';
--#
-- source: suite/perfschema/t/rpl_statements.test:40
update performance_schema.setup_instruments
  set enabled='yes', timed='yes'
  where name like '%statement/%';
--#
-- source: suite/perfschema/t/rpl_statements.test:45
thread_id, event_id, rpad(event_name, 28, ' ') event_name, rpad(current_schema, 10, ' ') current_schema, rpad(digest_text, 72, ' ') digest_text, sql_text;
--#
-- source: suite/perfschema/t/rpl_statements.test:65
show global variables like '%binlog_format%';
--#
-- source: suite/perfschema/t/rpl_statements.test:73
create table test.marker(s1 int) engine=innodb;
--#
-- source: suite/perfschema/t/rpl_statements.test:95
insert into test.marker values (0);
--#
-- source: suite/perfschema/t/rpl_statements.test:109
select thread_id into @slave_thread_id from performance_schema.events_statements_history
  where sql_text like '%marker%';
--#
-- source: suite/perfschema/t/rpl_statements.test:114
select count(*) = 1 as 'Expect 1' from test.marker;
--#
-- source: suite/perfschema/t/rpl_statements.test:138
create database marker1_db;
--#
-- source: suite/perfschema/t/rpl_statements.test:139
create database marker2_db;
--#
-- source: suite/perfschema/t/rpl_statements.test:140
create table marker1_db.table1 (s1 int) engine=innodb;
--#
-- source: suite/perfschema/t/rpl_statements.test:141
create table marker2_db.table1 (s1 int) engine=innodb;
--#
-- source: suite/perfschema/t/rpl_statements.test:142
create table marker2_db.table2 (s1 int) engine=innodb;
--#
-- source: suite/perfschema/t/rpl_statements.test:147
insert into marker1_db.table1 values (1), (2), (3);
--#
-- source: suite/perfschema/t/rpl_statements.test:148
insert into marker2_db.table1 values (1), (2), (3);
--#
-- source: suite/perfschema/t/rpl_statements.test:158
insert into marker1_db.table1 values (4, 'four'), (5, 'five'), (6, 'six');
--#
-- source: suite/perfschema/t/rpl_statements.test:159
update marker1_db.table1 set s1 = s1 + 1;
--#
-- source: suite/perfschema/t/rpl_statements.test:165
insert into marker1_db.table1 values (7, 'seven'), (8, 'eight'), (9, 'nine');
--#
-- source: suite/perfschema/t/rpl_statements.test:170
delete from marker1_db.table1 where s1 > 4;
--#
-- source: suite/perfschema/t/rpl_statements.test:171
drop table marker2_db.table1;
--#
-- source: suite/perfschema/t/rpl_statements.test:172
drop database marker2_db;
--#
-- source: suite/perfschema/t/rpl_statements.test:199
create table test.master_events_statements_history_long as
  (select thread_id, event_id, event_name, sql_text, digest, digest_text, current_schema, rows_affected
     from performance_schema.events_statements_history_long
     where (thread_id=@my_thread_id and digest_text like '%marker%'));
--#
-- source: suite/perfschema/t/rpl_statements.test:248
select thread_id, event_id, event_name, digest_text, sql_text from performance_schema.events_statements_history_long t1
  where t1.thread_id = @slave_thread_id and
    sql_text like '%marker%' and
    not exists (select * from master_events_statements_history_long t2 where t2.event_name = t1.event_name);
--#
-- source: suite/perfschema/t/rpl_statements.test:259
select thread_id, event_id, event_name, digest, digest_text, sql_text from performance_schema.events_statements_history_long t1
  where t1.thread_id = @slave_thread_id and
    sql_text like '%marker%' and
    not exists (select * from master_events_statements_history_long t2 where t2.digest = t1.digest);
--#
-- source: suite/perfschema/t/rpl_statements.test:271
update performance_schema.setup_instruments set enabled='no', timed='no'
  where name like '%statement/abstract/relay_log%';
--#
-- source: suite/perfschema/t/rpl_statements.test:274
select * from performance_schema.setup_instruments where name like '%statement/abstract/relay_log%';
--#
-- source: suite/perfschema/t/rpl_statements.test:293
insert into marker1_db.table1 values (999, '999'), (998, '998'), (997, '997');
--#
-- source: suite/perfschema/t/rpl_statements.test:309
select * from marker1_db.table1 where s1 > 900 order by s1;
--#
-- source: suite/perfschema/t/rpl_statements.test:315
select * from performance_schema.events_statements_history_long
  where thread_id = @slave_thread_id;
--#
-- source: suite/perfschema/t/rpl_statements.test:330
drop table test.master_events_statements_history_long;
--#
-- source: suite/perfschema/t/rpl_statements.test:331
drop database marker1_db;
--#
-- source: suite/perfschema/t/rpl_threads.test:30
select ID from INFORMATION_SCHEMA.PROCESSLIST
  where COMMAND = "Binlog Dump"
  into @master_dump_pid;
--#
-- source: suite/perfschema/t/rpl_threads.test:34
select COMMAND, STATE
  from INFORMATION_SCHEMA.PROCESSLIST
  where ID = @master_dump_pid;
--#
-- source: suite/perfschema/t/rpl_threads.test:39
select NAME, TYPE, PROCESSLIST_COMMAND, PROCESSLIST_STATE
  from performance_schema.threads
  where PROCESSLIST_ID = @master_dump_pid;
--#
-- source: suite/perfschema/t/rpl_threads.test:43
select THREAD_ID from performance_schema.threads
  where PROCESSLIST_ID = @master_dump_pid
  into @master_dump_tid;
--#
-- source: suite/perfschema/t/rpl_threads.test:48
select VARIABLE_NAME,
  IF (VARIABLE_VALUE = @master_dump_pid, "same", "different") as 'test'
  from performance_schema.variables_by_thread
  where VARIABLE_NAME = 'pseudo_thread_id' and THREAD_ID = @master_dump_tid;
--#
-- source: suite/perfschema/t/rpl_threads.test:54
select VARIABLE_NAME, VARIABLE_VALUE
  from performance_schema.status_by_thread
  where VARIABLE_NAME = 'Compression_level' and THREAD_ID = @master_dump_tid;
--#
-- source: suite/perfschema/t/rpl_threads.test:63
select ID from INFORMATION_SCHEMA.PROCESSLIST
  where STATE like "Waiting for source to send event%"
  into @slave_io_pid;
--#
-- source: suite/perfschema/t/rpl_threads.test:67
select COMMAND, STATE
  from INFORMATION_SCHEMA.PROCESSLIST
  where ID = @slave_io_pid;
--#
-- source: suite/perfschema/t/rpl_threads.test:72
select NAME, TYPE, PROCESSLIST_COMMAND, PROCESSLIST_STATE
  from performance_schema.threads
  where PROCESSLIST_ID = @slave_io_pid;
--#
-- source: suite/perfschema/t/rpl_threads.test:76
select THREAD_ID from performance_schema.threads
  where PROCESSLIST_ID = @slave_io_pid
  into @slave_io_tid;
--#
-- source: suite/perfschema/t/rpl_threads.test:81
select VARIABLE_NAME,
  IF (VARIABLE_VALUE = @slave_io_pid, "same", "different") as 'test'
  from performance_schema.variables_by_thread
  where VARIABLE_NAME = 'pseudo_thread_id' and THREAD_ID = @slave_io_tid;
--#
-- source: suite/perfschema/t/rpl_threads.test:87
select VARIABLE_NAME, VARIABLE_VALUE
  from performance_schema.status_by_thread
  where VARIABLE_NAME = 'Compression_level' and THREAD_ID = @slave_io_tid;
--#
-- source: suite/perfschema/t/rpl_threads.test:93
select ID from INFORMATION_SCHEMA.PROCESSLIST
  where STATE like "Replica has read all relay log%"
  into @slave_sql_pid;
--#
-- source: suite/perfschema/t/rpl_threads.test:97
select COMMAND, STATE
  from INFORMATION_SCHEMA.PROCESSLIST
  where ID = @slave_sql_pid;
--#
-- source: suite/perfschema/t/rpl_threads.test:102
select NAME, TYPE, PROCESSLIST_COMMAND, PROCESSLIST_STATE
  from performance_schema.threads
  where PROCESSLIST_ID = @slave_sql_pid;
--#
-- source: suite/perfschema/t/rpl_threads.test:106
select THREAD_ID from performance_schema.threads
  where PROCESSLIST_ID = @slave_sql_pid
  into @slave_sql_tid;
--#
-- source: suite/perfschema/t/rpl_threads.test:111
select VARIABLE_NAME,
  IF (VARIABLE_VALUE = @slave_sql_pid, "same", "different") as 'test'
  from performance_schema.variables_by_thread
  where VARIABLE_NAME = 'pseudo_thread_id' and THREAD_ID = @slave_sql_tid;
--#
-- source: suite/perfschema/t/rpl_threads.test:117
select VARIABLE_NAME, VARIABLE_VALUE
  from performance_schema.status_by_thread
  where VARIABLE_NAME = 'Compression_level' and THREAD_ID = @slave_sql_tid;
--#
-- source: suite/perfschema/t/selects.test:14
UPDATE performance_schema.setup_threads SET ENABLED='NO';
--#
-- source: suite/perfschema/t/selects.test:15
UPDATE performance_schema.threads SET INSTRUMENTED='NO';
--#
-- source: suite/perfschema/t/selects.test:17
UPDATE performance_schema.threads
  SET INSTRUMENTED='YES' WHERE PROCESSLIST_ID = connection_id();
--#
-- source: suite/perfschema/t/selects.test:23
UPDATE performance_schema.setup_instruments SET enabled = 'NO', timed = 'NO'
  where NAME='wait/io/table/sql/handler';
--#
-- source: suite/perfschema/t/selects.test:42
SELECT OPERATION, SUM(NUMBER_OF_BYTES) AS TOTAL
FROM performance_schema.events_waits_history_long
GROUP BY OPERATION
HAVING TOTAL IS NOT NULL
ORDER BY OPERATION
LIMIT 1;
--#
-- source: suite/perfschema/t/selects.test:63
SELECT DISTINCT EVENT_ID
FROM performance_schema.events_waits_current
JOIN performance_schema.events_waits_history USING (EVENT_ID)
JOIN performance_schema.events_waits_history_long USING (EVENT_ID)
ORDER BY EVENT_ID
LIMIT 1;
--#
-- source: suite/perfschema/t/selects.test:73
SELECT t1.THREAD_ID, t2.EVENT_ID, t3.EVENT_NAME, t4.TIMER_WAIT
FROM performance_schema.events_waits_history t1
JOIN performance_schema.events_waits_history t2 USING (EVENT_ID)
JOIN performance_schema.events_waits_history t3 ON (t2.THREAD_ID = t3.THREAD_ID)
JOIN performance_schema.events_waits_history t4 ON (t3.EVENT_NAME = t4.EVENT_NAME)
ORDER BY t1.EVENT_ID, t2.EVENT_ID
LIMIT 5;
--#
-- source: suite/perfschema/t/selects.test:83
SELECT THREAD_ID, EVENT_ID FROM (
SELECT THREAD_ID, EVENT_ID FROM performance_schema.events_waits_current
UNION
SELECT THREAD_ID, EVENT_ID FROM performance_schema.events_waits_history
UNION
SELECT THREAD_ID, EVENT_ID FROM performance_schema.events_waits_history_long
) t1 ORDER BY THREAD_ID, EVENT_ID
LIMIT 5;
--#
-- source: suite/perfschema/t/selects.test:98
DROP TABLE IF EXISTS t_event;
--#
-- source: suite/perfschema/t/selects.test:99
DROP EVENT IF EXISTS t_ps_event;
--#
-- source: suite/perfschema/t/selects.test:101
CREATE TABLE t_event AS
SELECT EVENT_ID FROM performance_schema.events_waits_current
WHERE 1 = 2;
--#
-- source: suite/perfschema/t/selects.test:104
CREATE EVENT t_ps_event
ON SCHEDULE AT CURRENT_TIMESTAMP + INTERVAL 1 SECOND
ON COMPLETION PRESERVE
DO INSERT INTO t_event
   SELECT DISTINCT EVENT_ID
   FROM performance_schema.events_waits_current
   ORDER BY EVENT_ID
   LIMIT 1;
--#
-- source: suite/perfschema/t/selects.test:118
DROP TRIGGER IF EXISTS t_ps_trigger;
--#
-- source: suite/perfschema/t/selects.test:122
CREATE TRIGGER t_ps_trigger BEFORE INSERT ON t1
  FOR EACH ROW BEGIN
     SET NEW.c = (SELECT MAX(EVENT_ID)
                  FROM performance_schema.events_waits_current);
  END;
|

delimiter ;|

INSERT INTO t1 (id) VALUES (11), (12), (13);

--replace_column 2 [EVENT_ID]
SELECT id, c FROM t1 WHERE id > 10 ORDER BY id, c;

DROP TRIGGER t_ps_trigger;



--disable_warnings
DROP PROCEDURE IF EXISTS t_ps_proc;
--enable_warnings
delimiter;
--#
-- source: suite/perfschema/t/selects.test:145
CREATE PROCEDURE t_ps_proc(IN conid INT, OUT pid INT)
BEGIN
   SELECT thread_id FROM performance_schema.threads
   WHERE PROCESSLIST_ID = conid INTO pid;
END;

|

delimiter ;|

CALL t_ps_proc(connection_id(), @p_id);



--disable_warnings
DROP FUNCTION IF EXISTS t_ps_proc;
--enable_warnings
delimiter;
--#
-- source: suite/perfschema/t/server_init.test:13
select count(name) from mutex_instances
 where name like "wait/synch/mutex/mysys/THR_LOCK_malloc";
--#
-- source: suite/perfschema/t/server_init.test:16
select count(name) from mutex_instances
 where name like "wait/synch/mutex/mysys/THR_LOCK_open";
--#
-- source: suite/perfschema/t/server_init.test:19
select count(name) from mutex_instances
 where name like "wait/synch/mutex/mysys/THR_LOCK_myisam";
--#
-- source: suite/perfschema/t/server_init.test:22
select count(name) from mutex_instances
 where name like "wait/synch/mutex/mysys/THR_LOCK_heap";
--#
-- source: suite/perfschema/t/server_init.test:25
select count(name) from mutex_instances
 where name like "wait/synch/mutex/mysys/THR_LOCK_net";
--#
-- source: suite/perfschema/t/server_init.test:35
select count(name) from mutex_instances
 where name like "wait/synch/mutex/sql/LOCK_open";
--#
-- source: suite/perfschema/t/server_init.test:38
select count(name) from mutex_instances
 where name like "wait/synch/mutex/sql/LOCK_thd_list";
--#
-- source: suite/perfschema/t/server_init.test:41
select count(name) from mutex_instances
 where name like "wait/synch/mutex/sql/LOCK_log_throttle_qni";
--#
-- source: suite/perfschema/t/server_init.test:44
select count(name) from mutex_instances
 where name like "wait/synch/mutex/sql/LOCK_status";
--#
-- source: suite/perfschema/t/server_init.test:47
select count(name) from mutex_instances
 where name like "wait/synch/mutex/sql/LOCK_uuid_generator";
--#
-- source: suite/perfschema/t/server_init.test:50
select count(name) from mutex_instances
 where name like "wait/synch/mutex/sql/LOCK_crypt";
--#
-- source: suite/perfschema/t/server_init.test:53
select count(name) from mutex_instances
 where name like "wait/synch/mutex/sql/LOCK_replica_list";
--#
-- source: suite/perfschema/t/server_init.test:56
select count(name) from mutex_instances
 where name like "wait/synch/mutex/sql/LOCK_manager";
--#
-- source: suite/perfschema/t/server_init.test:59
select count(name) from mutex_instances
 where name like "wait/synch/mutex/sql/LOCK_global_system_variables";
--#
-- source: suite/perfschema/t/server_init.test:62
select count(name) from mutex_instances
 where name like "wait/synch/mutex/sql/LOCK_user_conn";
--#
-- source: suite/perfschema/t/server_init.test:65
select count(name) from mutex_instances
 where name like "wait/synch/mutex/sql/LOCK_prepared_stmt_count";
--#
-- source: suite/perfschema/t/server_init.test:68
select count(name) from mutex_instances
 where name like "wait/synch/mutex/sql/LOCK_connection_count";
--#
-- source: suite/perfschema/t/server_init.test:71
select count(name) from mutex_instances
 where name like "wait/synch/mutex/sql/LOCK_server_started";
--#
-- source: suite/perfschema/t/server_init.test:82
select count(name) from mutex_instances
 where name like "wait/synch/mutex/sql/LOCK_event_queue";
--#
-- source: suite/perfschema/t/server_init.test:85
select count(name) from mutex_instances
 where name like "wait/synch/mutex/sql/LOCK_item_func_sleep";
--#
-- source: suite/perfschema/t/server_init.test:88
select count(name) from mutex_instances
 where name like "wait/synch/mutex/sql/LOCK_audit_mask";
--#
-- source: suite/perfschema/t/server_init.test:91
select count(name) from mutex_instances
 where name like "wait/synch/mutex/sql/LOCK_transaction_cache";
--#
-- source: suite/perfschema/t/server_init.test:94
select count(name) from mutex_instances
 where name like "wait/synch/mutex/sql/LOCK_plugin";
--#
-- source: suite/perfschema/t/server_init.test:97
select count(name) from mutex_instances
 where name like "wait/synch/mutex/sql/tz_LOCK";
--#
-- source: suite/perfschema/t/server_init.test:102
select count(name) from rwlock_instances
 where name like "wait/synch/rwlock/sql/LOCK_sys_init_connect";
--#
-- source: suite/perfschema/t/server_init.test:105
select count(name) from rwlock_instances
 where name like "wait/synch/rwlock/sql/LOCK_sys_init_replica";
--#
-- source: suite/perfschema/t/server_init.test:108
select count(name) from rwlock_instances
 where name like "wait/synch/rwlock/sql/LOCK_system_variables_hash";
--#
-- source: suite/perfschema/t/server_init.test:113
select count(name) from cond_instances
 where name like "wait/synch/cond/sql/COND_server_started";
--#
-- source: suite/perfschema/t/server_init.test:116
select count(name) from cond_instances
 where name like "wait/synch/cond/sql/COND_refresh";
--#
-- source: suite/perfschema/t/server_init.test:119
select count(name) from cond_instances
 where name like "wait/synch/cond/sql/COND_thread_count";
--#
-- source: suite/perfschema/t/server_init.test:122
select count(name) from cond_instances
 where name like "wait/synch/cond/sql/COND_manager";
--#
-- source: suite/perfschema/t/server_init.test:125
select count(name) from cond_instances
 where name like "wait/synch/cond/sql/COND_thread_cache";
--#
-- source: suite/perfschema/t/server_init.test:128
select count(name) from cond_instances
 where name like "wait/synch/cond/sql/COND_flush_thread_cache";
--#
-- source: suite/perfschema/t/server_init.test:135
select count(name) from cond_instances
 where name like "wait/synch/cond/sql/COND_queue_state";
--#
-- source: suite/perfschema/t/service_pfs_notification.test:14
SET DEBUG='+d, disable_rg_pfs_notifications';
--#
-- source: suite/perfschema/t/service_pfs_notification.test:22
CREATE USER PFS_MTR_MODE_ENABLE;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:23
CREATE USER PFS_MTR_MODE_DISABLE;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:24
CREATE USER PFS_MTR_REGISTER_INTERNAL;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:25
CREATE USER PFS_MTR_UNREGISTER_INTERNAL;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:26
CREATE USER PFS_MTR_NEGATIVE_TEST_CASES;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:27
CREATE USER PFS_USER1;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:28
CREATE USER PFS_USER2;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:29
CREATE USER PFS_USER3;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:30
GRANT ALL ON *.* TO PFS_MTR_MODE_ENABLE;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:31
GRANT ALL ON *.* TO PFS_MTR_MODE_DISABLE;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:32
GRANT ALL ON *.* TO PFS_MTR_REGISTER_INTERNAL;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:33
GRANT ALL ON *.* TO PFS_MTR_UNREGISTER_INTERNAL;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:34
GRANT ALL ON *.* TO PFS_MTR_NEGATIVE_TEST_CASES;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:35
GRANT ALL ON *.* TO PFS_USER1;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:36
GRANT ALL ON *.* TO PFS_USER2;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:37
GRANT ALL ON *.* TO PFS_USER3;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:104
SELECT name, type, processlist_user, processlist_host, processlist_db, resource_group
FROM performance_schema.threads
WHERE resource_group = 'RESOURCE_GROUP_3_2_1' AND processlist_user = 'PFS_USER1';
--#
-- source: suite/perfschema/t/service_pfs_notification.test:115
SELECT name, type, processlist_user, processlist_host, processlist_db, resource_group
FROM performance_schema.threads
WHERE resource_group = 'RESOURCE_GROUP_3_2_1' AND processlist_user = 'PFS_USER2';
--#
-- source: suite/perfschema/t/service_pfs_notification.test:148
SELECT name, type, processlist_user, processlist_host, processlist_db, resource_group
FROM performance_schema.threads WHERE processlist_user = 'PFS_MTR_MODE_DISABLE';
--#
-- source: suite/perfschema/t/service_pfs_notification.test:168
CREATE TABLE test.callback_events (callback TEXT, handle INT, ret_code INT,
    thread_id BIGINT UNSIGNED, plist_id BIGINT UNSIGNED, os_thread BIGINT UNSIGNED,
    resource_group TEXT, user TEXT, host TEXT, vcpu TEXT, priority TEXT);
--#
-- source: suite/perfschema/t/service_pfs_notification.test:191
rpad(callback,       35, ' ') as "callback                           ",
  rpad(handle,         10, ' ') as "handle    ",
  rpad(ret_code,       10, ' ') as "ret_code  ",
  rpad(thread_id,      10, ' ') as "thread_id ",
  rpad(plist_id,       10, ' ') as "plist_id  ",
  rpad(os_thread,      10, ' ') as "os_thread ",
  rpad(resource_group, 20, ' ') as "resource_group      ",
  rpad(user,           30, ' ') as "user                          ",
  rpad(host,           10, ' ') as "host      ";
--#
-- source: suite/perfschema/t/service_pfs_notification.test:280
DROP USER PFS_MTR_MODE_ENABLE;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:281
DROP USER PFS_MTR_MODE_DISABLE;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:282
DROP USER PFS_MTR_REGISTER_INTERNAL;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:283
DROP USER PFS_MTR_UNREGISTER_INTERNAL;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:284
DROP USER PFS_MTR_NEGATIVE_TEST_CASES;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:285
DROP USER PFS_USER1;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:286
DROP USER PFS_USER2;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:287
DROP USER PFS_USER3;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:288
DROP TABLE test.callback_events;
--#
-- source: suite/perfschema/t/service_pfs_notification.test:291
SET DEBUG='-d,disable_rg_pfs_notifications';
--#
-- source: suite/perfschema/t/service_pfs_resource_group.test:29
CREATE USER PFS_TEST_CURRENT_THREAD;
--#
-- source: suite/perfschema/t/service_pfs_resource_group.test:30
CREATE USER PFS_TEST_VALID_GROUP_NAME;
--#
-- source: suite/perfschema/t/service_pfs_resource_group.test:31
CREATE USER PFS_TEST_INVALID_THREAD_ID;
--#
-- source: suite/perfschema/t/service_pfs_resource_group.test:32
CREATE USER PFS_TEST_INVALID_GROUP_NAME;
--#
-- source: suite/perfschema/t/service_pfs_resource_group.test:34
GRANT ALL ON *.* TO PFS_TEST_CURRENT_THREAD;
--#
-- source: suite/perfschema/t/service_pfs_resource_group.test:35
GRANT ALL ON *.* TO PFS_TEST_VALID_GROUP_NAME;
--#
-- source: suite/perfschema/t/service_pfs_resource_group.test:36
GRANT ALL ON *.* TO PFS_TEST_INVALID_THREAD_ID;
--#
-- source: suite/perfschema/t/service_pfs_resource_group.test:37
GRANT ALL ON *.* TO PFS_TEST_INVALID_GROUP_NAME;
--#
-- source: suite/perfschema/t/service_pfs_resource_group.test:45
SELECT name, type, processlist_user, processlist_host, processlist_db, resource_group
FROM performance_schema.threads WHERE resource_group = 'PFS_CURRENT_THREAD';
--#
-- source: suite/perfschema/t/service_pfs_resource_group.test:109
DROP USER PFS_TEST_CURRENT_THREAD;
--#
-- source: suite/perfschema/t/service_pfs_resource_group.test:110
DROP USER PFS_TEST_VALID_GROUP_NAME;
--#
-- source: suite/perfschema/t/service_pfs_resource_group.test:111
DROP USER PFS_TEST_INVALID_THREAD_ID;
--#
-- source: suite/perfschema/t/service_pfs_resource_group.test:112
DROP USER PFS_TEST_INVALID_GROUP_NAME;
--#
-- source: suite/perfschema/t/setup_actors.test:19
insert into performance_schema.setup_actors
values ('hosta', 'user1', '%', 'YES', 'YES');
--#
-- source: suite/perfschema/t/setup_actors.test:22
insert into performance_schema.setup_actors
values ('%', 'user2', '%', 'YES', 'YES');
--#
-- source: suite/perfschema/t/setup_actors.test:25
insert into performance_schema.setup_actors
values ('localhost', 'user3', '%', 'YES', 'YES');
--#
-- source: suite/perfschema/t/setup_actors.test:28
insert into performance_schema.setup_actors
values ('hostb', '%', '%', 'YES', 'YES');
--#
-- source: suite/perfschema/t/setup_actors.test:31
select * from performance_schema.setup_actors
order by USER, HOST, `ROLE`;
--#
-- source: suite/perfschema/t/setup_actors.test:34
create user user1@localhost, user2@localhost,
            user3@localhost, user4@localhost,
            user5@localhost;
--#
-- source: suite/perfschema/t/setup_actors.test:41
grant select on test.* to user5@localhost;
--#
-- source: suite/perfschema/t/setup_actors.test:49
select NAME, TYPE, INSTRUMENTED, PROCESSLIST_USER, PROCESSLIST_HOST
from performance_schema.threads
where PROCESSLIST_ID = connection_id();
--#
-- source: suite/perfschema/t/setup_actors_enabled.test:17
insert into performance_schema.setup_actors
values ('localhost', 'user1', '%', 'YES', 'YES');
--#
-- source: suite/perfschema/t/setup_actors_enabled.test:20
insert into performance_schema.setup_actors
values ('localhost', 'user2', '%', 'NO', 'NO');
--#
-- source: suite/perfschema/t/setup_actors_history.test:18
insert into performance_schema.setup_actors
values ('localhost', 'user2', '%', 'YES', 'NO');
--#
-- source: suite/perfschema/t/setup_actors_history.test:21
insert into performance_schema.setup_actors
values ('localhost', 'user3', '%', 'NO', 'YES');
--#
-- source: suite/perfschema/t/setup_actors_history.test:24
insert into performance_schema.setup_actors
values ('localhost', 'user4', '%', 'NO', 'NO');
--#
-- source: suite/perfschema/t/setup_actors_history.test:28
create user user2@localhost;
--#
-- source: suite/perfschema/t/setup_actors_history.test:29
create user user3@localhost;
--#
-- source: suite/perfschema/t/setup_actors_history.test:30
create user user4@localhost;
--#
-- source: suite/perfschema/t/setup_actors_history.test:43
select NAME, TYPE, INSTRUMENTED, HISTORY, PROCESSLIST_USER, PROCESSLIST_HOST
from performance_schema.threads
where PROCESSLIST_ID = connection_id();
--#
-- source: suite/perfschema/t/setup_actors_history.test:73
update performance_schema.setup_actors
  set HISTORY='NO' where USER in ('user1', 'user3');
--#
-- source: suite/perfschema/t/setup_actors_history.test:75
update performance_schema.setup_actors
  set HISTORY='YES' where USER in ('user2', 'user4');
--#
-- source: suite/perfschema/t/setup_actors_history.test:158
revoke all privileges, grant option from user1@localhost;
--#
-- source: suite/perfschema/t/setup_actors_history.test:159
revoke all privileges, grant option from user2@localhost;
--#
-- source: suite/perfschema/t/setup_actors_history.test:160
revoke all privileges, grant option from user3@localhost;
--#
-- source: suite/perfschema/t/setup_actors_history.test:161
revoke all privileges, grant option from user4@localhost;
--#
-- source: suite/perfschema/t/setup_actors_history.test:170
insert into performance_schema.setup_actors
values ('%', '%', '%', 'YES', 'YES');
--#
-- source: suite/perfschema/t/setup_consumers_defaults.test:4
SELECT * FROM performance_schema.setup_consumers ORDER BY name;
--#
-- source: suite/perfschema/t/setup_consumers_defaults.test:10
SELECT @@performance_schema_consumer_events_stages_current;
--#
-- source: suite/perfschema/t/setup_consumers_defaults.test:13
SET @@performance_schema_consumer_events_stages_current=0;
--#
-- source: suite/perfschema/t/setup_consumers_defaults.test:15
SHOW GLOBAL VARIABLES LIKE "performance_schema_consumer%";
--#
-- source: suite/perfschema/t/setup_instruments_defaults.test:11
SELECT * FROM performance_schema.setup_instruments
WHERE name IN (
  'wait/synch/mutex/sql/LOCK_user_conn',
  'wait/synch/mutex/sql/LOCK_uuid_generator',
  'wait/synch/mutex/sql/LOCK_transaction_cache',
  'stage/sql/creating table')
AND enabled = 'yes' AND timed = 'no'
ORDER BY name;
--#
-- source: suite/perfschema/t/setup_instruments_defaults.test:20
SELECT * FROM performance_schema.setup_instruments
WHERE name = 'wait/synch/mutex/sql/LOCK_thd_list'
AND enabled = 'no' AND timed = 'no';
--#
-- source: suite/perfschema/t/setup_instruments_defaults.test:24
SELECT * FROM performance_schema.setup_instruments
WHERE name IN (
  'wait/synch/mutex/sql/Log_info::lock',
  'wait/synch/mutex/sql/THD::LOCK_thd_list')
AND enabled = 'yes' AND timed = 'yes'
ORDER BY name;
--#
-- source: suite/perfschema/t/setup_instruments_defaults.test:31
SELECT * FROM performance_schema.setup_instruments
WHERE name = 'wait/synch/mutex/sql/hash_filo::lock'
AND enabled = 'no' AND timed = 'no'
ORDER BY name;
--#
-- source: suite/perfschema/t/setup_instruments_defaults.test:39
SELECT * FROM performance_schema.setup_instruments
WHERE name like 'memory/%'
AND timed = 'YES';
--#
-- source: suite/perfschema/t/setup_instruments_defaults.test:46
SELECT * FROM performance_schema.setup_instruments
WHERE name like 'memory/performance_schema/%'
AND enabled = 'NO';
--#
-- source: suite/perfschema/t/setup_instruments_defaults.test:54
SHOW VARIABLES LIKE "%/wait/synch/mutex%";
--#
-- source: suite/perfschema/t/setup_instruments_defaults.test:64
SELECT * FROM performance_schema.setup_instruments
WHERE name like "%wait/io/table/sql/handler%";
--#
-- source: suite/perfschema/t/setup_instruments_defaults.test:74
SELECT NAME, DOCUMENTATION FROM performance_schema.setup_instruments
WHERE NAME like "statement/sp/%" ORDER BY NAME;
--#
-- source: suite/perfschema/t/setup_object_table_lock_io.test:11
update performance_schema.setup_instruments set enabled='YES', timed='YES'
  where name in ('wait/io/table/sql/handler', 'wait/lock/table/sql/handler');
--#
-- source: suite/perfschema/t/setup_object_table_lock_io.test:23
insert into performance_schema.setup_objects
  values ('TABLE', 'db1', 't1', 'YES', 'YES');
--#
-- source: suite/perfschema/t/setup_object_table_lock_io.test:26
insert into performance_schema.setup_objects
  values ('TABLE', 'db1', 't2', 'YES', 'YES');
--#
-- source: suite/perfschema/t/setup_object_table_lock_io.test:29
select * from performance_schema.setup_objects
  order by OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME;
--#
-- source: suite/perfschema/t/setup_object_table_lock_io.test:38
create table db1.t1 (a int, b char(10) default 'default', unique key uidx(a));
--#
-- source: suite/perfschema/t/setup_object_table_lock_io.test:39
create table db1.t2 (a int, b char(10) default 'default');
--#
-- source: suite/perfschema/t/setup_object_table_lock_io.test:42
insert into db1.t1 values('11', 'db1.t1');
--#
-- source: suite/perfschema/t/setup_object_table_lock_io.test:43
insert into db1.t1 values('12', 'db1.t1');
--#
-- source: suite/perfschema/t/setup_object_table_lock_io.test:44
insert into db1.t1 values('13', 'db1.t1');
--#
-- source: suite/perfschema/t/setup_object_table_lock_io.test:45
insert into db1.t2 values('21', 'db1.t2');
--#
-- source: suite/perfschema/t/setup_object_table_lock_io.test:46
insert into db1.t2 values('22', 'db1.t2');
--#
-- source: suite/perfschema/t/setup_object_table_lock_io.test:47
insert into db1.t2 values('23', 'db1.t2');
--#
-- source: suite/perfschema/t/setup_object_table_lock_io.test:50
select OBJECT_SCHEMA, OBJECT_NAME, COUNT_STAR, COUNT_READ, COUNT_WRITE
       from performance_schema.table_lock_waits_summary_by_table
       where OBJECT_SCHEMA='db1';
--#
-- source: suite/perfschema/t/setup_object_table_lock_io.test:53
select OBJECT_SCHEMA, OBJECT_NAME, COUNT_STAR, COUNT_READ, COUNT_WRITE
       from performance_schema.table_io_waits_summary_by_table
       where OBJECT_SCHEMA='db1';
--#
-- source: suite/perfschema/t/setup_object_table_lock_io.test:58
update performance_schema.setup_objects
  set ENABLED='NO' where OBJECT_SCHEMA = 'db1' and OBJECT_NAME='t1';
--#
-- source: suite/perfschema/t/setup_object_table_lock_io.test:70
update performance_schema.setup_objects
  set ENABLED='YES' where OBJECT_SCHEMA = 'db1' and OBJECT_NAME='t1';
--#
-- source: suite/perfschema/t/setup_objects.test:20
insert into performance_schema.setup_objects
  values ('TABLE', 'db1', 't2', 'YES', 'NO');
--#
-- source: suite/perfschema/t/setup_objects.test:23
insert into performance_schema.setup_objects
  values ('TABLE', 'db1', '%', 'YES', 'YES');
--#
-- source: suite/perfschema/t/setup_objects.test:26
insert into performance_schema.setup_objects
  values ('TABLE', 'db2', 't1', 'YES', 'YES');
--#
-- source: suite/perfschema/t/setup_objects.test:29
insert into performance_schema.setup_objects
  values ('TABLE', 'db2', 't2', 'YES', 'NO');
--#
-- source: suite/perfschema/t/setup_objects.test:32
insert into performance_schema.setup_objects
  values ('TABLE', 'db3', 't1', 'YES', 'YES');
--#
-- source: suite/perfschema/t/setup_objects.test:35
insert into performance_schema.setup_objects
  values ('TABLE', 'db3', 't2', 'NO', 'NO');
--#
-- source: suite/perfschema/t/setup_objects.test:38
insert into performance_schema.setup_objects
  values ('TABLE', 'db3', '%', 'NO', 'YES');
--#
-- source: suite/perfschema/t/setup_objects.test:41
insert into performance_schema.setup_objects
  values ('TABLE', 'db4', 't1', 'NO', 'YES');
--#
-- source: suite/perfschema/t/setup_objects.test:44
insert into performance_schema.setup_objects
  values ('TABLE', 'db4', '%', 'YES', 'NO');
--#
-- source: suite/perfschema/t/setup_objects.test:50
insert into performance_schema.setup_objects
  values ('SOMETHING', 'bad1', 'bad1', 'YES', 'NO');
--#
-- source: suite/perfschema/t/setup_objects.test:55
insert into performance_schema.setup_objects
  values ('TABLE', 'bad2', 'bad2', 'MAYBE', 'NO');
--#
-- source: suite/perfschema/t/setup_objects.test:60
insert into performance_schema.setup_objects
  values ('TABLE', 'bad3', 'bad3', 'YES', 'MAYBE NOT');
--#
-- source: suite/perfschema/t/setup_objects.test:75
update performance_schema.setup_objects
  set OBJECT_TYPE='SOMETHING' where OBJECT_SCHEMA='db1' and OBJECT_NAME='t1';
--#
-- source: suite/perfschema/t/setup_objects.test:79
update performance_schema.setup_objects
  set ENABLED='MAYBE' where OBJECT_SCHEMA='db1' and OBJECT_NAME='t1';
--#
-- source: suite/perfschema/t/setup_objects.test:83
update performance_schema.setup_objects
  set TIMED='MAYBE NOT' where OBJECT_SCHEMA='db1' and OBJECT_NAME='t1';
--#
-- source: suite/perfschema/t/setup_objects.test:92
drop database if exists db3;
--#
-- source: suite/perfschema/t/setup_objects.test:93
drop database if exists db4;
--#
-- source: suite/perfschema/t/setup_objects.test:94
drop database if exists db5;
--#
-- source: suite/perfschema/t/setup_objects.test:100
create database db4;
--#
-- source: suite/perfschema/t/setup_objects.test:101
create database db5;
--#
-- source: suite/perfschema/t/setup_objects.test:103
create table db1.t1(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:104
create table db1.t2(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:105
create table db1.t3(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:106
create table db1.t4(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:107
create table db1.t5(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:109
create table db2.t1(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:110
create table db2.t2(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:111
create table db2.t3(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:112
create table db2.t4(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:113
create table db2.t5(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:115
create table db3.t1(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:116
create table db3.t2(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:117
create table db3.t3(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:118
create table db3.t4(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:119
create table db3.t5(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:121
create table db4.t1(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:122
create table db4.t2(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:123
create table db4.t3(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:124
create table db4.t4(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:125
create table db4.t5(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:127
create table db5.t1(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:129
select * from db1.t1;
--#
-- source: suite/perfschema/t/setup_objects.test:130
select * from db1.t2;
--#
-- source: suite/perfschema/t/setup_objects.test:131
select * from db1.t3;
--#
-- source: suite/perfschema/t/setup_objects.test:132
select * from db1.t4;
--#
-- source: suite/perfschema/t/setup_objects.test:133
select * from db1.t5;
--#
-- source: suite/perfschema/t/setup_objects.test:135
select * from db2.t1;
--#
-- source: suite/perfschema/t/setup_objects.test:136
select * from db2.t2;
--#
-- source: suite/perfschema/t/setup_objects.test:137
select * from db2.t3;
--#
-- source: suite/perfschema/t/setup_objects.test:138
select * from db2.t4;
--#
-- source: suite/perfschema/t/setup_objects.test:139
select * from db2.t5;
--#
-- source: suite/perfschema/t/setup_objects.test:141
select * from db3.t1;
--#
-- source: suite/perfschema/t/setup_objects.test:142
select * from db3.t2;
--#
-- source: suite/perfschema/t/setup_objects.test:143
select * from db3.t3;
--#
-- source: suite/perfschema/t/setup_objects.test:144
select * from db3.t4;
--#
-- source: suite/perfschema/t/setup_objects.test:145
select * from db3.t5;
--#
-- source: suite/perfschema/t/setup_objects.test:147
select * from db4.t1;
--#
-- source: suite/perfschema/t/setup_objects.test:148
select * from db4.t2;
--#
-- source: suite/perfschema/t/setup_objects.test:149
select * from db4.t3;
--#
-- source: suite/perfschema/t/setup_objects.test:150
select * from db4.t4;
--#
-- source: suite/perfschema/t/setup_objects.test:151
select * from db4.t5;
--#
-- source: suite/perfschema/t/setup_objects.test:153
select * from db5.t1;
--#
-- source: suite/perfschema/t/setup_objects.test:155
create table db5.t2(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:159
select distinct OBJECT_TYPE, OBJECT_NAME, OBJECT_SCHEMA 
  from performance_schema.events_waits_history_long
  where OBJECT_SCHEMA like "db%"
  group by OBJECT_TYPE, OBJECT_NAME, OBJECT_SCHEMA
  order by OBJECT_TYPE, OBJECT_NAME, OBJECT_SCHEMA;
--#
-- source: suite/perfschema/t/setup_objects.test:166
select distinct OBJECT_TYPE, OBJECT_NAME, OBJECT_SCHEMA 
  from performance_schema.events_waits_history_long
  where OBJECT_SCHEMA like "db%" and TIMER_END is not NULL
  group by OBJECT_TYPE, OBJECT_NAME, OBJECT_SCHEMA
  order by OBJECT_TYPE, OBJECT_NAME, OBJECT_SCHEMA;
--#
-- source: suite/perfschema/t/setup_objects.test:172
update performance_schema.setup_objects
  set timed='YES' where OBJECT_SCHEMA = '%';
--#
-- source: suite/perfschema/t/setup_objects.test:175
create table db5.t3(a int);
--#
-- source: suite/perfschema/t/setup_objects.test:185
drop database db4;
--#
-- source: suite/perfschema/t/setup_objects.test:186
drop database db5;
--#
-- source: suite/perfschema/t/short_option_1.test:2
call mtr.add_suppression('--character-set-server:');
--#
-- source: suite/perfschema/t/short_option_1.test:8
select 'Ok, the server started' as result;
--#
-- source: suite/perfschema/t/short_option_1.test:12
select @@SQL_MODE;
--#
-- source: suite/perfschema/t/short_option_1.test:13
show global variables like 'sql_mode';
--#
-- source: suite/perfschema/t/short_option_1.test:15
select @@character_set_server;
--#
-- source: suite/perfschema/t/short_option_1.test:16
show global variables like 'character_set_system';
--#
-- source: suite/perfschema/t/short_option_1.test:18
show global variables like 'log';
--#
-- source: suite/perfschema/t/short_option_1.test:19
show global variables like 'general_log';
--#
-- source: suite/perfschema/t/show_aggregate.test:19
SET @@session.sql_log_bin=OFF;
--#
-- source: suite/perfschema/t/show_aggregate.test:32
CREATE TABLE test.status_results 
  (variable_name VARCHAR(64), start INT DEFAULT 0, stop INT DEFAULT 0, delta INT DEFAULT 0, 
   t1 INT DEFAULT 0, t2 INT DEFAULT 0, t3 INT DEFAULT 0, thread INT DEFAULT 0, 
   u1 INT DEFAULT 0, u2 INT DEFAULT 0, u3 INT DEFAULT 0, user INT DEFAULT 0, 
   h1 INT DEFAULT 0, h2 INT DEFAULT 0, h3 INT DEFAULT 0, host INT DEFAULT 0, 
   a1 INT DEFAULT 0, a2 INT DEFAULT 0, a3 INT DEFAULT 0, acct INT DEFAULT 0);
--#
-- source: suite/perfschema/t/show_aggregate.test:39
INSERT INTO test.status_results (variable_name, start) 
  SELECT sg.variable_name, sg.variable_value+0 FROM performance_schema.global_status sg
    WHERE variable_name IN ('handler_delete', 'handler_rollback');
--#
-- source: suite/perfschema/t/show_aggregate.test:45
CREATE TABLE t1 (s1 int) ENGINE=InnoDB;
--#
-- source: suite/perfschema/t/show_aggregate.test:46
INSERT INTO t1 VALUES (1), (2), (2), (3), (3), (3);
--#
-- source: suite/perfschema/t/show_aggregate.test:47
CREATE TABLE t2 (s1 int) ENGINE=InnoDB;
--#
-- source: suite/perfschema/t/show_aggregate.test:48
CREATE TABLE t3 (s1 int) ENGINE=InnoDB;
--#
-- source: suite/perfschema/t/show_aggregate.test:50
CREATE USER 'user1'@localhost, 'user2'@localhost, 'user3'@localhost;
--#
-- source: suite/perfschema/t/show_aggregate.test:52
GRANT ALL ON *.* to 'user2'@localhost;
--#
-- source: suite/perfschema/t/show_aggregate.test:53
GRANT ALL ON *.* to 'user3'@localhost;
--#
-- source: suite/perfschema/t/show_aggregate.test:61
DELETE FROM t1 WHERE s1 = 1;
--#
-- source: suite/perfschema/t/show_aggregate.test:72
DELETE FROM t1 WHERE s1 = 2;
--#
-- source: suite/perfschema/t/show_aggregate.test:88
DELETE FROM t1 WHERE s1 = 3;
--#
-- source: suite/perfschema/t/show_aggregate.test:109
SELECT thread_id INTO @con1_id FROM threads WHERE processlist_user IN ('user1');
--#
-- source: suite/perfschema/t/show_aggregate.test:110
SELECT thread_id INTO @con2_id FROM threads WHERE processlist_user IN ('user2');
--#
-- source: suite/perfschema/t/show_aggregate.test:111
SELECT thread_id INTO @con3_id FROM threads WHERE processlist_user IN ('user3');
--#
-- source: suite/perfschema/t/show_aggregate.test:128
SELECT * FROM status_by_thread WHERE thread_id IN (@con1_id, @con2_id, @con3_id) AND variable_name IN ('handler_delete', 'handler_rollback') ORDER BY thread_id;
--#
-- source: suite/perfschema/t/show_aggregate.test:134
SELECT *, IF (variable_value = 1,'OK','ERROR') AS Expected FROM status_by_thread WHERE thread_id = @con1_id AND variable_name IN ('handler_delete');
--#
-- source: suite/perfschema/t/show_aggregate.test:137
SELECT *, IF (variable_value = 2,'OK','ERROR') AS Expected FROM status_by_thread WHERE thread_id = @con2_id AND variable_name IN ('handler_delete');
--#
-- source: suite/perfschema/t/show_aggregate.test:140
SELECT *, IF (variable_value = 3,'OK','ERROR') AS Expected FROM status_by_thread WHERE thread_id = @con3_id AND variable_name IN ('handler_delete');
--#
-- source: suite/perfschema/t/show_aggregate.test:145
SELECT variable_name, t1, t2, t3, delta, thread, IF(thread=delta,'OK','ERROR') Expected
FROM test.status_results
ORDER BY variable_name;
--#
-- source: suite/perfschema/t/show_aggregate.test:153
SELECT *, IF (variable_value = 1,'OK','ERROR') AS Expected FROM status_by_user WHERE user IN ('user1') AND variable_name IN ('handler_delete');
--#
-- source: suite/perfschema/t/show_aggregate.test:155
SELECT *, IF (variable_value = 2,'OK','ERROR') AS Expected FROM status_by_user WHERE user IN ('user2') AND variable_name IN ('handler_delete');
--#
-- source: suite/perfschema/t/show_aggregate.test:157
SELECT *, IF (variable_value = 3,'OK','ERROR') AS Expected FROM status_by_user WHERE user IN ('user3') AND variable_name IN ('handler_delete');
--#
-- source: suite/perfschema/t/show_aggregate.test:162
SELECT variable_name, u1, u2, u3, delta, user, IF(user=delta,'OK','ERROR') Expected
FROM test.status_results
ORDER BY variable_name;
--#
-- source: suite/perfschema/t/show_aggregate.test:170
SELECT *, IF (variable_value = 1,'OK','ERROR') AS Expected FROM status_by_account WHERE user IN ('user1') AND variable_name IN ('handler_delete');
--#
-- source: suite/perfschema/t/show_aggregate.test:172
SELECT *, IF (variable_value = 2,'OK','ERROR') AS Expected FROM status_by_account WHERE user IN ('user2') AND variable_name IN ('handler_delete');
--#
-- source: suite/perfschema/t/show_aggregate.test:174
SELECT *, IF (variable_value = 3,'OK','ERROR') AS Expected FROM status_by_account WHERE user IN ('user3') AND variable_name IN ('handler_delete');
--#
-- source: suite/perfschema/t/show_aggregate.test:179
SELECT variable_name, a1, a2, a3, delta, acct, IF(acct=delta,'OK','ERROR') Expected
FROM test.status_results
ORDER BY variable_name;
--#
-- source: suite/perfschema/t/show_aggregate.test:186
SELECT *, IF (variable_value = 6,'OK','ERROR') AS Expected FROM status_by_host WHERE host IN ('localhost') AND variable_name IN ('handler_delete');
--#
-- source: suite/perfschema/t/show_aggregate.test:194
SELECT variable_name, h1, h2, h3, delta, host, IF(host=delta,'OK','ERROR') Expected
FROM test.status_results
ORDER BY variable_name;
--#
-- source: suite/perfschema/t/show_aggregate.test:210
UPDATE test.status_results
  SET stop=0, delta=0,
      t1=0, t2=0, t3=0, thread=0,
      u1=0, u2=0, u3=0, user=0,
      h1=0, h2=0, h3=0, host=0,
      a1=0, a2=0, a3=0, acct=0;
--#
-- source: suite/perfschema/t/show_aggregate.test:283
SELECT * FROM status_by_account WHERE user LIKE 'user%' AND variable_name IN ('handler_delete');
--#
-- source: suite/perfschema/t/show_aggregate.test:285
SELECT * FROM status_by_host WHERE host IN ('localhost') AND variable_name IN ('handler_delete');
--#
-- source: suite/perfschema/t/show_aggregate.test:287
SELECT * FROM status_by_user WHERE user LIKE 'user%' AND variable_name IN ('handler_delete');
--#
-- source: suite/perfschema/t/show_aggregate.test:296
DROP TABLE test.status_results;
--#
-- source: suite/perfschema/t/show_aggregate.test:298
DROP USER 'user2'@localhost;
--#
-- source: suite/perfschema/t/show_aggregate.test:299
DROP USER 'user3'@localhost;
--#
-- source: suite/perfschema/t/show_coverage.test:18
select * from global_variables order by variable_name;
--#
-- source: suite/perfschema/t/show_coverage.test:19
select * from variables_by_thread order by variable_name;
--#
-- source: suite/perfschema/t/show_coverage.test:20
select * from session_variables order by variable_name;
--#
-- source: suite/perfschema/t/show_coverage.test:21
select * from global_status order by variable_name;
--#
-- source: suite/perfschema/t/show_coverage.test:22
select * from session_status order by variable_name;
--#
-- source: suite/perfschema/t/show_coverage.test:23
select * from status_by_thread order by variable_name;
--#
-- source: suite/perfschema/t/show_coverage.test:24
select * from status_by_user order by variable_name;
--#
-- source: suite/perfschema/t/show_coverage.test:25
select * from status_by_host order by variable_name;
--#
-- source: suite/perfschema/t/show_coverage.test:26
select * from status_by_account order by variable_name;
--#
-- source: suite/perfschema/t/show_coverage.test:33
SHOW STATUS WHERE VARIABLE_NAME LIKE "foo";
--#
-- source: suite/perfschema/t/show_coverage.test:35
SHOW GLOBAL STATUS WHERE VARIABLE_NAME LIKE "foo";
--#
-- source: suite/perfschema/t/show_coverage.test:37
SHOW SESSION STATUS WHERE VARIABLE_NAME LIKE "foo";
--#
-- source: suite/perfschema/t/show_coverage.test:39
SHOW VARIABLES WHERE VARIABLE_NAME LIKE "foo";
--#
-- source: suite/perfschema/t/show_coverage.test:41
SHOW GLOBAL VARIABLES WHERE VARIABLE_NAME LIKE "foo";
--#
-- source: suite/perfschema/t/show_coverage.test:43
SHOW SESSION VARIABLES WHERE VARIABLE_NAME LIKE "foo";
--#
-- source: suite/perfschema/t/show_coverage.test:67
SELECT variable_value FROM status_by_thread
  WHERE variable_name = "bytes_received" and thread_id = @thread_id INTO @bytes_before;
--#
-- source: suite/perfschema/t/show_coverage.test:74
SELECT variable_value FROM status_by_thread
  WHERE variable_name = "bytes_received" and thread_id = @thread_id INTO @bytes_after;
--#
-- source: suite/perfschema/t/show_coverage.test:78
SELECT @bytes_before > @bytes_after AS 'Expect 1';
--#
-- source: suite/perfschema/t/show_coverage.test:81
SELECT @bytes_after AS 'Expect 0';
--#
-- source: suite/perfschema/t/show_coverage.test:112
SET long_query_time = 2;
--#
-- source: suite/perfschema/t/show_coverage.test:114
SET long_query_time = @@global.long_query_time;
--#
-- source: suite/perfschema/t/show_misc.test:5
SHOW STATUS LIKE 'Last_query_partial_plans';
--#
-- source: suite/perfschema/t/show_misc.test:19
CREATE TABLE test.t1 (s1 INT);
--#
-- source: suite/perfschema/t/show_plugin.test:36
SELECT COUNT(*) = 0 AS "Expect 1" FROM information_schema.plugins WHERE plugin_name = "EXAMPLE";
--#
-- source: suite/perfschema/t/show_plugin.test:75
SET SESSION example_double_thdvar = 102.9992;
--#
-- source: suite/perfschema/t/show_plugin.test:113
SET SESSION example_double_thdvar = 202.8882;
--#
-- source: suite/perfschema/t/show_plugin.test:153
SET SESSION example_double_thdvar = 300.0000;
--#
-- source: suite/perfschema/t/show_plugin.test:160
SET SESSION example_double_thdvar = 300.1111;
--#
-- source: suite/perfschema/t/show_plugin.test:163
SET SESSION example_double_thdvar = 300.2222;
--#
-- source: suite/perfschema/t/show_plugin.test:166
SET SESSION example_double_thdvar = 300.3333;
--#
-- source: suite/perfschema/t/show_plugin.test:177
SELECT variable_name, variable_value FROM performance_schema.variables_by_thread
WHERE variable_name LIKE "example_%" ORDER BY variable_name, variable_value;
--#
-- source: suite/perfschema/t/show_plugin.test:213
SET SESSION example_double_thdvar = 311.1111;
--#
-- source: suite/perfschema/t/show_plugin.test:216
SET SESSION example_double_thdvar = 322.2222;
--#
-- source: suite/perfschema/t/show_plugin.test:219
SET SESSION example_double_thdvar = 333.3333;
--#
-- source: suite/perfschema/t/show_plugin.test:288
select @@session.innodb_strict_mode;
--#
-- source: suite/perfschema/t/show_plugin.test:296
set @@session.innodb_strict_mode=off;
--#
-- source: suite/perfschema/t/socket_connect.test:28
SELECT @@hostname INTO @MY_HOSTNAME;
--#
-- source: suite/perfschema/t/socket_connect.test:29
SELECT @@port INTO @MY_SOURCE_PORT;
--#
-- source: suite/perfschema/t/socket_connect.test:33
SELECT @MY_HOSTNAME AS 'Hostname';
--#
-- source: suite/perfschema/t/socket_connect.test:34
SELECT @MY_SOURCE_PORT AS 'Source Port';
--#
-- source: suite/perfschema/t/socket_connect.test:40
SELECT COUNT(*) INTO @my_client_connections
  FROM performance_schema.socket_instances
  WHERE EVENT_NAME LIKE "%client_connection%";
--#
-- source: suite/perfschema/t/socket_connect.test:45
SELECT THREAD_ID INTO @my_thread_id
  FROM performance_schema.threads
  WHERE PROCESSLIST_ID = CONNECTION_ID();
--#
-- source: suite/perfschema/t/socket_connect.test:50
SELECT OBJECT_INSTANCE_BEGIN INTO @my_object_instance_begin
  FROM performance_schema.socket_instances
  WHERE THREAD_ID = @my_thread_id;
--#
-- source: suite/perfschema/t/socket_connect.test:55
SELECT PORT INTO @my_port
  FROM performance_schema.socket_instances
  WHERE THREAD_ID = @my_thread_id;
--#
-- source: suite/perfschema/t/socket_connect.test:60
(IP LIKE '%127.0.0.1' OR IP LIKE '%::1');
--#
-- source: suite/perfschema/t/socket_connect.test:74
SELECT * FROM performance_schema.socket_instances;
--#
-- source: suite/perfschema/t/socket_connect.test:91
SELECT @my_object_instance_begin INTO @default_object_instance_begin;
--#
-- source: suite/perfschema/t/socket_connect.test:124
SELECT @my_thread_id INTO @con1_thread_id;
--#
-- source: suite/perfschema/t/socket_connect.test:125
SELECT @my_port INTO @con1_port;
--#
-- source: suite/perfschema/t/socket_connect.test:126
SELECT @my_object_instance_begin INTO @con1_object_id;
--#
-- source: suite/perfschema/t/socket_connect.test:190
SELECT @my_thread_id INTO @con2_thread_id;
--#
-- source: suite/perfschema/t/socket_connect.test:191
SELECT @my_port INTO @con2_port;
--#
-- source: suite/perfschema/t/socket_connect.test:192
SELECT @my_object_instance_begin INTO @con2_object_id;
--#
-- source: suite/perfschema/t/socket_instances_func.test:46
CREATE TEMPORARY TABLE my_socket_instances AS
SELECT * FROM performance_schema.socket_instances;
--#
-- source: suite/perfschema/t/socket_instances_func.test:50
SELECT THREAD_ID INTO @thread_id
FROM performance_schema.threads
WHERE PROCESSLIST_ID = CONNECTION_ID();
--#
-- source: suite/perfschema/t/socket_instances_func.test:154
SELECT COUNT(*) = 0 AS "Expect 1"
FROM performance_schema.socket_instances
WHERE EVENT_NAME NOT LIKE 'wait/io/socket/%';
--#
-- source: suite/perfschema/t/socket_instances_func.test:164
SELECT COUNT(*) = COUNT(DISTINCT OBJECT_INSTANCE_BEGIN) AS "Expect 1"
FROM performance_schema.socket_instances;
--#
-- source: suite/perfschema/t/socket_instances_func.test:173
SELECT COUNT(*) = COUNT(DISTINCT SOCKET_ID) AS "Expect 1"
FROM performance_schema.socket_instances;
--#
-- source: suite/perfschema/t/socket_instances_func.test:222
SELECT COUNT(*) = 1 as 'Expect 1'
FROM performance_schema.socket_instances
WHERE EVENT_NAME = 'wait/io/socket/sql/client_connection'
AND PORT = 0 AND THREAD_ID = @thread_id;
--#
-- source: suite/perfschema/t/socket_instances_func.test:236
SELECT COUNT(*) = 1 AS 'Expect 1'
FROM performance_schema.socket_instances
WHERE EVENT_NAME = 'wait/io/socket/sql/server_tcpip_socket';
--#
-- source: suite/perfschema/t/socket_instances_func.test:243
SELECT THREAD_ID INTO @thread_id
FROM performance_schema.socket_instances
WHERE EVENT_NAME = 'wait/io/socket/sql/server_tcpip_socket';
--#
-- source: suite/perfschema/t/socket_instances_func.test:269
SELECT COUNT(*) = 1 AS 'Expect 1'
FROM performance_schema.socket_instances
WHERE EVENT_NAME = 'wait/io/socket/sql/server_unix_socket';
--#
-- source: suite/perfschema/t/socket_instances_func.test:276
SELECT THREAD_ID INTO @thread_id
FROM performance_schema.socket_instances
WHERE EVENT_NAME = 'wait/io/socket/sql/server_unix_socket';
--#
-- source: suite/perfschema/t/socket_instances_func.test:314
select @match_thread_id;
--#
-- source: suite/perfschema/t/socket_instances_func_win.test:198
SELECT EVENT_NAME = 'wait/io/socket/sql/client_connection'
       AND (IP LIKE '%127.0.0.1' OR IP = '::1') AS 'Expect 1'
FROM performance_schema.socket_instances
WHERE THREAD_ID = @thread_id;
--#
-- source: suite/perfschema/t/socket_summary_by_event_name_func.test:77
SELECT sum(SUM_NUMBER_OF_BYTES_WRITE) INTO @my_write_count
  FROM performance_schema.socket_summary_by_instance;
--#
-- source: suite/perfschema/t/socket_summary_by_event_name_func.test:83
INSERT INTO mysqltest.my_socket_summary SELECT EVENT_NAME,
    SUM(t1.COUNT_STAR),  SUM(t1.SUM_TIMER_WAIT),  SUM(t1.MIN_TIMER_WAIT),  SUM(t1.AVG_TIMER_WAIT),  SUM(t1.MAX_TIMER_WAIT),
    SUM(t1.COUNT_READ),  SUM(t1.SUM_TIMER_READ),  SUM(t1.MIN_TIMER_READ),  SUM(t1.AVG_TIMER_READ),  SUM(t1.MAX_TIMER_READ),  SUM(t1.SUM_NUMBER_OF_BYTES_READ),
    SUM(t1.COUNT_WRITE), SUM(t1.SUM_TIMER_WRITE), SUM(t1.MIN_TIMER_WRITE), SUM(t1.AVG_TIMER_WRITE), SUM(t1.MAX_TIMER_WRITE), SUM(t1.SUM_NUMBER_OF_BYTES_WRITE),
    SUM(t1.COUNT_MISC),  SUM(t1.SUM_TIMER_MISC),  SUM(t1.MIN_TIMER_MISC),  SUM(t1.AVG_TIMER_MISC),  SUM(t1.MAX_TIMER_MISC), NULL
  FROM performance_schema.socket_summary_by_instance AS t1
  WHERE EVENT_NAME LIKE '%client_connection%' GROUP BY EVENT_NAME;
--#
-- source: suite/perfschema/t/socket_summary_by_event_name_func.test:92
SELECT EVENT_NAME,
    (SUM(t_inst.COUNT_STAR)     = t_name.COUNT_STAR)     AS CNT_STAR,
    (SUM(t_inst.SUM_TIMER_WAIT) = t_name.SUM_TIMER_WAIT) AS SUM_WAIT,
    (MAX(t_inst.MAX_TIMER_WAIT) = t_name.MAX_TIMER_WAIT) AS MAX_WAIT,

    (SUM(t_inst.COUNT_READ)     = t_name.COUNT_READ)     AS CNT_READ,
    (SUM(t_inst.SUM_TIMER_READ) = t_name.SUM_TIMER_READ) AS SUM_READ,
    (MAX(t_inst.MAX_TIMER_READ) = t_name.MAX_TIMER_READ) AS MAX_READ,

    (SUM(t_inst.SUM_NUMBER_OF_BYTES_READ) = t_name.SUM_NUMBER_OF_BYTES_READ) AS BYTES_READ,
    (SUM(t_inst.COUNT_WRITE)     = t_name.COUNT_WRITE)     AS CNT_WRITE,
    (SUM(t_inst.SUM_TIMER_WRITE) = t_name.SUM_TIMER_WRITE) AS SUM_WRITE,
    (MAX(t_inst.MAX_TIMER_WRITE) = t_name.MAX_TIMER_WRITE) AS MAX_WRITE,

    (SUM(t_inst.SUM_NUMBER_OF_BYTES_WRITE) = t_name.SUM_NUMBER_OF_BYTES_WRITE) AS BYTES_WRITE,
    (SUM(t_inst.COUNT_MISC)     = t_name.COUNT_MISC)     AS CNT_MISC,
    (SUM(t_inst.SUM_TIMER_MISC) = t_name.SUM_TIMER_MISC) AS SUM_MISC
FROM performance_schema.socket_summary_by_instance t_inst
JOIN performance_schema.socket_summary_by_event_name t_name
USING (EVENT_NAME)
WHERE t_inst.event_name LIKE '%client%'
  AND t_inst.object_instance_begin <> @default_object_instance_begin;
--#
-- source: suite/perfschema/t/socket_summary_by_event_name_func.test:116
SELECT (
    (SUM(t_inst.COUNT_STAR)     = t_name.COUNT_STAR)       AND
    (SUM(t_inst.SUM_TIMER_WAIT) = t_name.SUM_TIMER_WAIT)   AND
    (MAX(t_inst.MAX_TIMER_WAIT) = t_name.MAX_TIMER_WAIT)   AND

    (SUM(t_inst.COUNT_READ)     = t_name.COUNT_READ)       AND
    (SUM(t_inst.SUM_TIMER_READ) = t_name.SUM_TIMER_READ)   AND
    (MAX(t_inst.MAX_TIMER_READ) = t_name.MAX_TIMER_READ)   AND

    (SUM(t_inst.SUM_NUMBER_OF_BYTES_READ) = t_name.SUM_NUMBER_OF_BYTES_READ) AND
    (SUM(t_inst.COUNT_WRITE)     = t_name.COUNT_WRITE)     AND
    (SUM(t_inst.SUM_TIMER_WRITE) = t_name.SUM_TIMER_WRITE) AND
    (MAX(t_inst.MAX_TIMER_WRITE) = t_name.MAX_TIMER_WRITE) AND

    (SUM(t_inst.SUM_NUMBER_OF_BYTES_WRITE) = t_name.SUM_NUMBER_OF_BYTES_WRITE) AND
    (SUM(t_inst.COUNT_MISC)     = t_name.COUNT_MISC)       AND
    (SUM(t_inst.SUM_TIMER_MISC) = t_name.SUM_TIMER_MISC) ) = 1 INTO @tables_match
FROM performance_schema.socket_summary_by_instance t_inst
JOIN performance_schema.socket_summary_by_event_name t_name
USING (EVENT_NAME)
WHERE t_inst.event_name LIKE '%client%'
  AND t_inst.object_instance_begin <> @default_object_instance_begin;
--#
-- source: suite/perfschema/t/socket_summary_by_event_name_func.test:146
UPDATE performance_schema.threads
  SET INSTRUMENTED='NO' WHERE PROCESSLIST_ID = CONNECTION_ID();
--#
-- source: suite/perfschema/t/socket_summary_by_event_name_func.test:174
CREATE SCHEMA mysqltest;
--#
-- source: suite/perfschema/t/socket_summary_by_event_name_func.test:180
CREATE TABLE mysqltest.my_socket_summary AS
  SELECT * FROM performance_schema.socket_summary_by_instance
  WHERE 1 = 0;
--#
-- source: suite/perfschema/t/socket_summary_by_event_name_func.test:187
ALTER TABLE mysqltest.my_socket_summary
  DROP COLUMN OBJECT_INSTANCE_BEGIN;
--#
-- source: suite/perfschema/t/socket_summary_by_event_name_func.test:199
CREATE TABLE mysqltest.t1 (n INT AUTO_INCREMENT, s1 VARCHAR(1024), PRIMARY KEY(n));
--#
-- source: suite/perfschema/t/socket_summary_by_event_name_func.test:200
CREATE TABLE mysqltest.t2 (n INT AUTO_INCREMENT, s1 VARCHAR(1024), PRIMARY KEY(n));
--#
-- source: suite/perfschema/t/socket_summary_by_event_name_func.test:225
TRUNCATE performance_schema.socket_summary_by_instance;
--#
-- source: suite/perfschema/t/socket_summary_by_event_name_func.test:226
TRUNCATE performance_schema.socket_summary_by_event_name;
--#
-- source: suite/perfschema/t/socket_summary_by_event_name_func.test:242
INSERT INTO t1 (s1) VALUES (REPEAT('a', 1024));
--#
-- source: suite/perfschema/t/socket_summary_by_event_name_func.test:243
INSERT INTO t1 (s1) SELECT s1 FROM t1;
--#
-- source: suite/perfschema/t/socket_summary_by_event_name_func.test:250
INSERT INTO t2 (s1) VALUES (REPEAT('a', 1024));
--#
-- source: suite/perfschema/t/socket_summary_by_event_name_func.test:251
INSERT INTO t2 (s1) SELECT s1 FROM t2;
--#
-- source: suite/perfschema/t/socket_summary_by_event_name_func.test:271
SELECT * FROM performance_schema.socket_summary_by_instance ORDER BY EVENT_NAME;
--#
-- source: suite/perfschema/t/socket_summary_by_event_name_func.test:303
SELECT * FROM performance_schema.socket_summary_by_event_name ORDER BY EVENT_NAME;
--#
-- source: suite/perfschema/t/sorting_data_locks.test:37
SELECT COUNT(DISTINCT engine_lock_id) FROM performance_schema.data_locks;
--#
-- source: suite/perfschema/t/sorting_data_locks.test:39
SELECT
    lock_type,
    lock_mode,
    lock_status,
    lock_data
FROM performance_schema.data_locks
ORDER BY 1,2,3,4;
--#
-- source: suite/perfschema/t/sorting_data_locks.test:55
SELECT
        r.object_name,r.lock_type,r.lock_mode,r.lock_status,r.lock_data ,
        b.object_name,b.lock_type,b.lock_mode,b.lock_status,b.lock_data
    FROM performance_schema.data_lock_waits
    JOIN performance_schema.data_locks r
    ON(r.engine_lock_id = requesting_engine_lock_id)
    JOIN performance_schema.data_locks b
    ON(b.engine_lock_id = blocking_engine_lock_id)
    ORDER BY b.lock_mode;
--#
-- source: suite/perfschema/t/sorting_data_locks.test:65
SELECT r.object_name,r.lock_type,r.lock_mode,r.lock_status,r.lock_data
    FROM information_schema.innodb_trx
    JOIN performance_schema.data_locks r
    ON(r.engine_lock_id = trx_requested_lock_id);
--#
-- source: suite/perfschema/t/ssl.test:9
update performance_schema.threads
  set INSTRUMENTED = "NO" where THREAD_ID = PS_CURRENT_THREAD_ID();
--#
-- source: suite/perfschema/t/ssl.test:12
update performance_schema.setup_instruments
  set enabled = "NO" where NAME like "wait/%";
--#
-- source: suite/perfschema/t/ssl.test:15
update performance_schema.setup_instruments
  set enabled = "YES" where NAME LIKE "wait/io/socket/%";
--#
-- source: suite/perfschema/t/ssl.test:38
select "SSL statement";
--#
-- source: suite/perfschema/t/ssl.test:58
select "CLEAR statement";
--#
-- source: suite/perfschema/t/ssl.test:73
select THREAD_ID, NAME, CONNECTION_TYPE
  from performance_schema.threads
  where THREAD_ID = @clear_con_tid;
--#
-- source: suite/perfschema/t/ssl.test:79
select EVENT_NAME,
  left(SOURCE, locate(":", SOURCE)) as PRINT_SOURCE,
  OBJECT_NAME, OPERATION,
  (NUMBER_OF_BYTES >= 1) as PRINT_NUMBER_OF_BYTES
  from performance_schema.events_waits_history_long
  where (THREAD_ID = @clear_con_tid)
    and not (OPERATION = 'recv' and NUMBER_OF_BYTES = 0)
  group by EVENT_NAME, PRINT_SOURCE, OBJECT_NAME, OPERATION, PRINT_NUMBER_OF_BYTES
  order by EVENT_NAME, PRINT_SOURCE, OBJECT_NAME, OPERATION, PRINT_NUMBER_OF_BYTES;
--#
-- source: suite/perfschema/t/ssl.test:92
select THREAD_ID, NAME, CONNECTION_TYPE
  from performance_schema.threads
  where THREAD_ID = @ssl_con_tid;
--#
-- source: suite/perfschema/t/ssl.test:99
select EVENT_NAME,
  left(SOURCE, locate(":", SOURCE)) as PRINT_SOURCE,
  OBJECT_NAME, OPERATION,
  (NUMBER_OF_BYTES >= 1) as PRINT_NUMBER_OF_BYTES
  from performance_schema.events_waits_history_long
  where (THREAD_ID = @ssl_con_tid)
    and not (OPERATION = 'recv' and NUMBER_OF_BYTES = 0)
  group by EVENT_NAME, PRINT_SOURCE, OBJECT_NAME, OPERATION, PRINT_NUMBER_OF_BYTES
  order by EVENT_NAME, PRINT_SOURCE, OBJECT_NAME, OPERATION, PRINT_NUMBER_OF_BYTES;
--#
-- source: suite/perfschema/t/ssl.test:114
update performance_schema.setup_instruments
  set ENABLED = "yes" where NAME like "wait/%";
--#
-- source: suite/perfschema/t/stage_mdl_function.test:10
select INSTRUMENTED, HISTORY
  from performance_schema.threads
  where PROCESSLIST_ID = connection_id();
--#
-- source: suite/perfschema/t/stage_mdl_function.test:15
drop function if exists test.f1;
--#
-- source: suite/perfschema/t/stage_mdl_function.test:33
drop function test.f1;
--#
-- source: suite/perfschema/t/stage_mdl_function.test:39
select count(*) = 1 from performance_schema.threads
  where `TYPE`='FOREGROUND' and PROCESSLIST_USER like 'user1'
  and PROCESSLIST_COMMAND = 'Sleep';
--#
-- source: suite/perfschema/t/stage_mdl_function.test:46
select count(*) = 1 from performance_schema.threads
  where `TYPE`='FOREGROUND' and PROCESSLIST_USER like 'user2'
  and PROCESSLIST_STATE = 'Waiting for stored function metadata lock';
--#
-- source: suite/perfschema/t/stage_mdl_function.test:51
call dump_one_thread('user1');
--#
-- source: suite/perfschema/t/stage_mdl_function.test:52
call dump_one_thread('user2');
--#
-- source: suite/perfschema/t/stage_mdl_function.test:55
select f1();
--#
-- source: suite/perfschema/t/stage_mdl_function.test:69
select count(*) = 0 from performance_schema.threads
  where `TYPE`='FOREGROUND' and PROCESSLIST_USER like 'user%';
--#
-- source: suite/perfschema/t/stage_mdl_global.test:24
insert into test.t1 values (1), (2), (3);
--#
-- source: suite/perfschema/t/stage_mdl_global.test:37
select count(*) = 1 from performance_schema.threads
  where `TYPE`='FOREGROUND' and PROCESSLIST_USER like 'user2'
  and PROCESSLIST_STATE = 'Waiting for global read lock';
--#
-- source: suite/perfschema/t/stage_mdl_procedure.test:13
drop procedure if exists test.p1;
--#
-- source: suite/perfschema/t/stage_mdl_table.test:45
select count(*) = 1 from performance_schema.threads
  where `TYPE`='FOREGROUND' and PROCESSLIST_USER like 'user2'
  and PROCESSLIST_STATE = 'Waiting for table metadata lock';
--#
-- source: suite/perfschema/t/start_server_1_digest.test:7
SELECT "Digest table has a size 1 and is full already." as use_case;
--#
-- source: suite/perfschema/t/start_server_1_digest.test:9
select SCHEMA_NAME, DIGEST, DIGEST_TEXT
  from performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/start_server_disable_errors.test:6
select * from performance_schema.setup_instruments
  where name in ('error') and enabled='YES';
--#
-- source: suite/perfschema/t/start_server_disable_errors.test:11
use non_existing_db;
--#
-- source: suite/perfschema/t/start_server_disable_errors.test:13
SELECT * from non_existing_table;
--#
-- source: suite/perfschema/t/start_server_disable_errors.test:17
select * from performance_schema.events_errors_summary_global_by_error
  where SUM_ERROR_RAISED > 0 OR SUM_ERROR_HANDLED > 0;
--#
-- source: suite/perfschema/t/start_server_disable_errors.test:20
select * from performance_schema.events_errors_summary_by_thread_by_error
  where SUM_ERROR_RAISED > 0 OR SUM_ERROR_HANDLED > 0;
--#
-- source: suite/perfschema/t/start_server_disable_errors.test:23
select * from performance_schema.events_errors_summary_by_user_by_error
  where SUM_ERROR_RAISED > 0 OR SUM_ERROR_HANDLED > 0;
--#
-- source: suite/perfschema/t/start_server_disable_errors.test:26
select * from performance_schema.events_errors_summary_by_host_by_error
  where SUM_ERROR_RAISED > 0 OR SUM_ERROR_HANDLED > 0;
--#
-- source: suite/perfschema/t/start_server_disable_errors.test:29
select * from performance_schema.events_errors_summary_by_account_by_error
  where SUM_ERROR_RAISED > 0 OR SUM_ERROR_HANDLED > 0;
--#
-- source: suite/perfschema/t/start_server_disable_idle.test:6
select * from performance_schema.setup_instruments
  where name like "idle" and enabled='YES';
--#
-- source: suite/perfschema/t/start_server_disable_idle.test:11
select * from performance_schema.events_waits_summary_global_by_event_name
  where event_name like "idle" and count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_idle.test:14
select * from performance_schema.events_waits_summary_by_thread_by_event_name
  where event_name like "idle" and count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_idle.test:17
select * from performance_schema.events_waits_summary_by_user_by_event_name
  where event_name like "idle" and count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_idle.test:20
select * from performance_schema.events_waits_summary_by_host_by_event_name
  where event_name like "idle" and count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_idle.test:23
select * from performance_schema.events_waits_summary_by_account_by_event_name
  where event_name like "idle" and count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_stages.test:6
select * from performance_schema.setup_instruments
  where name like "stage/%" and enabled='YES';
--#
-- source: suite/perfschema/t/start_server_disable_stages.test:11
select * from performance_schema.events_stages_summary_global_by_event_name
  where count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_stages.test:14
select * from performance_schema.events_stages_summary_by_thread_by_event_name
  where count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_stages.test:17
select * from performance_schema.events_stages_summary_by_user_by_event_name
  where count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_stages.test:20
select * from performance_schema.events_stages_summary_by_host_by_event_name
  where count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_stages.test:23
select * from performance_schema.events_stages_summary_by_account_by_event_name
  where count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_statements.test:6
select * from performance_schema.setup_instruments
  where name like "statement/%" and enabled='YES';
--#
-- source: suite/perfschema/t/start_server_disable_statements.test:11
select * from performance_schema.events_statements_summary_global_by_event_name
  where count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_statements.test:14
select * from performance_schema.events_statements_summary_by_thread_by_event_name
  where count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_statements.test:17
select * from performance_schema.events_statements_summary_by_user_by_event_name
  where count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_statements.test:20
select * from performance_schema.events_statements_summary_by_host_by_event_name
  where count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_statements.test:23
select * from performance_schema.events_statements_summary_by_account_by_event_name
  where count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_transactions.test:6
select * from performance_schema.setup_instruments
  where name in ('transaction') and enabled='YES';
--#
-- source: suite/perfschema/t/start_server_disable_transactions.test:11
select * from performance_schema.events_transactions_summary_global_by_event_name
  where count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_transactions.test:14
select * from performance_schema.events_transactions_summary_by_thread_by_event_name
  where count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_transactions.test:17
select * from performance_schema.events_transactions_summary_by_user_by_event_name
  where count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_transactions.test:20
select * from performance_schema.events_transactions_summary_by_host_by_event_name
  where count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_transactions.test:23
select * from performance_schema.events_transactions_summary_by_account_by_event_name
  where count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_waits.test:6
select * from performance_schema.setup_instruments
  where name like "wait/%" and enabled='YES';
--#
-- source: suite/perfschema/t/start_server_disable_waits.test:11
select * from performance_schema.events_waits_summary_global_by_event_name
  where event_name like "wait/%" and count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_waits.test:14
select * from performance_schema.events_waits_summary_by_thread_by_event_name
  where event_name like "wait/%" and count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_waits.test:17
select * from performance_schema.events_waits_summary_by_user_by_event_name
  where event_name like "wait/%" and count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_waits.test:20
select * from performance_schema.events_waits_summary_by_host_by_event_name
  where event_name like "wait/%" and count_star > 0;
--#
-- source: suite/perfschema/t/start_server_disable_waits.test:23
select * from performance_schema.events_waits_summary_by_account_by_event_name
  where event_name like "wait/%" and count_star > 0;
--#
-- source: suite/perfschema/t/start_server_low_digest.test:12
truncate table events_statements_history_long;
--#
-- source: suite/perfschema/t/start_server_low_digest.test:18
SELECT 1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1+1;
--#
-- source: suite/perfschema/t/start_server_low_digest.test:23
SELECT event_name, digest, digest_text, sql_text FROM events_statements_history_long;
--#
-- source: suite/perfschema/t/start_server_low_index.test:16
drop table if exists db1.t1;
--#
-- source: suite/perfschema/t/start_server_low_index.test:26
insert into db1.t1 values('1', 'abc');
--#
-- source: suite/perfschema/t/start_server_low_index.test:27
insert into db1.t1 values('2', 'abc');
--#
-- source: suite/perfschema/t/start_server_low_index.test:28
select * from db1.t1 where a='1';
--#
-- source: suite/perfschema/t/start_server_low_index.test:34
select COUNT_STAR, OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME
  from performance_schema.table_io_waits_summary_by_table
  where OBJECT_SCHEMA='db1'
  order by OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME;
--#
-- source: suite/perfschema/t/start_server_low_index.test:40
select COUNT_STAR, OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, INDEX_NAME
  from performance_schema.table_io_waits_summary_by_index_usage
  where OBJECT_SCHEMA='db1'
  order by OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, INDEX_NAME;
--#
-- source: suite/perfschema/t/start_server_low_index.test:62
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_INDEX_STAT_LOST';
--#
-- source: suite/perfschema/t/start_server_low_index.test:68
select variable_value from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_INDEX_STAT_LOST';
--#
-- source: suite/perfschema/t/start_server_low_index.test:73
create table db1.t2 (a int, b char(10) default 'default',
                         unique key uidx(a));
--#
-- source: suite/perfschema/t/start_server_low_index.test:79
insert into db1.t1 values('3', 'abc');
--#
-- source: suite/perfschema/t/start_server_low_index.test:80
insert into db1.t1 values('4', 'abc');
--#
-- source: suite/perfschema/t/start_server_low_index.test:83
insert into db1.t2 values('1', 'abc');
--#
-- source: suite/perfschema/t/start_server_low_index.test:84
insert into db1.t2 values('2', 'abc');
--#
-- source: suite/perfschema/t/start_server_low_index.test:85
select * from db1.t2 where a='1';
--#
-- source: suite/perfschema/t/start_server_low_index.test:126
update performance_schema.setup_objects set ENABLED='NO' where OBJECT_TYPE='TABLE';
--#
-- source: suite/perfschema/t/start_server_low_index.test:133
insert into db1.t1 values('5', 'abc');
--#
-- source: suite/perfschema/t/start_server_low_index.test:134
insert into db1.t1 values('6', 'abc');
--#
-- source: suite/perfschema/t/start_server_low_index.test:137
insert into db1.t2 values('3', 'abc');
--#
-- source: suite/perfschema/t/start_server_low_index.test:138
insert into db1.t2 values('4', 'abc');
--#
-- source: suite/perfschema/t/start_server_low_index.test:178
update performance_schema.setup_objects set ENABLED='YES'
  where OBJECT_TYPE='TABLE' and OBJECT_SCHEMA="%";
--#
-- source: suite/perfschema/t/start_server_low_table_lock.test:13
create table db1.t1 (a int, b char(10) default 'default');
--#
-- source: suite/perfschema/t/start_server_low_table_lock.test:26
select COUNT_STAR, OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME
  from performance_schema.table_lock_waits_summary_by_table
  where OBJECT_SCHEMA='db1'
  order by OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME;
--#
-- source: suite/perfschema/t/start_server_low_table_lock.test:40
select variable_value from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_TABLE_LOCK_STAT_LOST';
--#
-- source: suite/perfschema/t/start_server_low_table_lock.test:76
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_TABLE_LOCK_STAT_LOST';
--#
-- source: suite/perfschema/t/start_server_low_table_lock.test:87
update performance_schema.setup_objects set ENABLED='NO'
  where OBJECT_TYPE='TABLE' and OBJECT_SCHEMA="%";
--#
-- source: suite/perfschema/t/start_server_no_account.test:6
show global variables like "performance_schema_accounts_size";
--#
-- source: suite/perfschema/t/start_server_no_account.test:8
select count(*) from performance_schema.accounts;
--#
-- source: suite/perfschema/t/start_server_no_account.test:12
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_ACCOUNTS_LOST';
--#
-- source: suite/perfschema/t/start_server_no_cond_class.test:6
show global variables like "performance_schema_max_cond_classes";
--#
-- source: suite/perfschema/t/start_server_no_cond_class.test:8
select count(*) from performance_schema.setup_instruments
  where name like "wait/synch/cond/%";
--#
-- source: suite/perfschema/t/start_server_no_cond_class.test:13
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_COND_CLASSES_LOST';
--#
-- source: suite/perfschema/t/start_server_no_cond_class.test:18
select count(*) from performance_schema.cond_instances;
--#
-- source: suite/perfschema/t/start_server_no_cond_class.test:21
show global status like "performance_schema_cond_instances_lost";
--#
-- source: suite/perfschema/t/start_server_no_cond_inst.test:8
select count(*) > 0 from performance_schema.setup_instruments
  where name like "wait/synch/cond/%";
--#
-- source: suite/perfschema/t/start_server_no_cond_inst.test:12
show global status like "performance_schema_cond_classes_lost";
--#
-- source: suite/perfschema/t/start_server_no_cond_inst.test:15
show global variables like "performance_schema_max_cond_instances";
--#
-- source: suite/perfschema/t/start_server_no_cond_inst.test:21
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_COND_INSTANCES_LOST';
--#
-- source: suite/perfschema/t/start_server_no_errors.test:9
SHOW GLOBAL VARIABLES LIKE "performance_schema_error_size";
--#
-- source: suite/perfschema/t/start_server_no_errors.test:11
TRUNCATE TABLE performance_schema.events_errors_summary_global_by_error;
--#
-- source: suite/perfschema/t/start_server_no_errors.test:12
TRUNCATE TABLE performance_schema.events_errors_summary_by_thread_by_error;
--#
-- source: suite/perfschema/t/start_server_no_errors.test:13
TRUNCATE TABLE performance_schema.events_errors_summary_by_user_by_error;
--#
-- source: suite/perfschema/t/start_server_no_errors.test:14
TRUNCATE TABLE performance_schema.events_errors_summary_by_host_by_error;
--#
-- source: suite/perfschema/t/start_server_no_errors.test:15
TRUNCATE TABLE performance_schema.events_errors_summary_by_account_by_error;
--#
-- source: suite/perfschema/t/start_server_no_errors.test:19
USE no_db;
--#
-- source: suite/perfschema/t/start_server_no_errors.test:22
SELECT * FROM no_table;
--#
-- source: suite/perfschema/t/start_server_no_errors.test:27
SELECT * FROM performance_schema.events_errors_summary_global_by_error WHERE SUM_ERROR_HANDLED>0 OR SUM_ERROR_RAISED>0;
--#
-- source: suite/perfschema/t/start_server_no_errors.test:28
SELECT * FROM performance_schema.events_errors_summary_by_thread_by_error WHERE SUM_ERROR_HANDLED>0 OR SUM_ERROR_RAISED>0;
--#
-- source: suite/perfschema/t/start_server_no_errors.test:29
SELECT * FROM performance_schema.events_errors_summary_by_user_by_error WHERE SUM_ERROR_HANDLED>0 OR SUM_ERROR_RAISED>0;
--#
-- source: suite/perfschema/t/start_server_no_errors.test:30
SELECT * FROM performance_schema.events_errors_summary_by_host_by_error WHERE SUM_ERROR_HANDLED>0 OR SUM_ERROR_RAISED>0;
--#
-- source: suite/perfschema/t/start_server_no_errors.test:31
SELECT * FROM performance_schema.events_errors_summary_by_account_by_error WHERE SUM_ERROR_HANDLED>0 OR SUM_ERROR_RAISED>0;
--#
-- source: suite/perfschema/t/start_server_no_file_class.test:6
show global variables like "performance_schema_max_file_classes";
--#
-- source: suite/perfschema/t/start_server_no_file_class.test:8
select count(*) from performance_schema.setup_instruments
  where name like "wait/io/file/%";
--#
-- source: suite/perfschema/t/start_server_no_file_class.test:13
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_FILE_CLASSES_LOST';
--#
-- source: suite/perfschema/t/start_server_no_file_class.test:18
select count(*) from performance_schema.file_instances;
--#
-- source: suite/perfschema/t/start_server_no_file_class.test:21
show global status like "performance_schema_file_instances_lost";
--#
-- source: suite/perfschema/t/start_server_no_file_inst.test:8
select count(*) > 0 from performance_schema.setup_instruments
  where name like "wait/io/file/%";
--#
-- source: suite/perfschema/t/start_server_no_file_inst.test:12
show global status like "performance_schema_file_classes_lost";
--#
-- source: suite/perfschema/t/start_server_no_file_inst.test:15
show global variables like "performance_schema_max_file_instances";
--#
-- source: suite/perfschema/t/start_server_no_file_inst.test:21
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_FILE_INSTANCES_LOST';
--#
-- source: suite/perfschema/t/start_server_no_host.test:6
show global variables like "performance_schema_hosts_size";
--#
-- source: suite/perfschema/t/start_server_no_host.test:8
select count(*) from performance_schema.hosts;
--#
-- source: suite/perfschema/t/start_server_no_host.test:12
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_HOSTS_LOST';
--#
-- source: suite/perfschema/t/start_server_no_index.test:28
select COUNT_STAR from performance_schema.table_io_waits_summary_by_table
       where OBJECT_SCHEMA='db1' and OBJECT_NAME='t1';
--#
-- source: suite/perfschema/t/start_server_no_index.test:32
select COUNT_STAR from performance_schema.table_io_waits_summary_by_index_usage
       where INDEX_NAME!='NULL';
--#
-- source: suite/perfschema/t/start_server_no_mdl.test:5
select count(*) from performance_schema.metadata_locks;
--#
-- source: suite/perfschema/t/start_server_no_mdl.test:9
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_METADATA_LOCK_LOST';
--#
-- source: suite/perfschema/t/start_server_no_memory_class.test:6
show global variables like "performance_schema_max_memory_classes";
--#
-- source: suite/perfschema/t/start_server_no_memory_class.test:9
select name from performance_schema.setup_instruments
  where name like "memory/performance_schema/%"
  order by name;
--#
-- source: suite/perfschema/t/start_server_no_memory_class.test:14
select count(*) from performance_schema.setup_instruments
  where name like "memory/%"
    and name not like "memory/performance_schema/%";
--#
-- source: suite/perfschema/t/start_server_no_memory_class.test:20
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_MEMORY_CLASSES_LOST';
--#
-- source: suite/perfschema/t/start_server_no_meters.test:7
show global variables like "performance_schema_max_meter_classes";
--#
-- source: suite/perfschema/t/start_server_no_meters.test:9
select count(*) from performance_schema.setup_meters;
--#
-- source: suite/perfschema/t/start_server_no_meters.test:13
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'Performance_schema_meter_lost';
--#
-- source: suite/perfschema/t/start_server_no_metrics.test:7
show global variables like "performance_schema_max_metric_classes";
--#
-- source: suite/perfschema/t/start_server_no_metrics.test:9
select count(*) from performance_schema.setup_metrics;
--#
-- source: suite/perfschema/t/start_server_no_metrics.test:13
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'Performance_schema_metric_lost';
--#
-- source: suite/perfschema/t/start_server_no_mutex_class.test:6
show global variables like "performance_schema_max_mutex_classes";
--#
-- source: suite/perfschema/t/start_server_no_mutex_class.test:8
select count(*) from performance_schema.setup_instruments
  where name like "wait/synch/mutex/%";
--#
-- source: suite/perfschema/t/start_server_no_mutex_class.test:13
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_MUTEX_CLASSES_LOST';
--#
-- source: suite/perfschema/t/start_server_no_mutex_class.test:18
select count(*) from performance_schema.mutex_instances;
--#
-- source: suite/perfschema/t/start_server_no_mutex_class.test:21
show global status like "performance_schema_mutex_instances_lost";
--#
-- source: suite/perfschema/t/start_server_no_mutex_inst.test:8
select count(*) > 0 from performance_schema.setup_instruments
  where name like "wait/synch/mutex/%";
--#
-- source: suite/perfschema/t/start_server_no_mutex_inst.test:12
show global status like "performance_schema_mutex_classes_lost";
--#
-- source: suite/perfschema/t/start_server_no_mutex_inst.test:15
show global variables like "performance_schema_max_mutex_instances";
--#
-- source: suite/perfschema/t/start_server_no_mutex_inst.test:21
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_MUTEX_INSTANCES_LOST';
--#
-- source: suite/perfschema/t/start_server_no_prepared_stmts_instances.test:11
show global variables like "performance_schema_max_prepared_statements_instances";
--#
-- source: suite/perfschema/t/start_server_no_prepared_stmts_instances.test:12
select count(*) from performance_schema.prepared_statements_instances;
--#
-- source: suite/perfschema/t/start_server_no_prepared_stmts_instances.test:22
show global status like "%performance_schema_prepared_statements_lost%";
--#
-- source: suite/perfschema/t/start_server_no_rwlock_class.test:6
show global variables like "performance_schema_max_rwlock_classes";
--#
-- source: suite/perfschema/t/start_server_no_rwlock_class.test:8
select count(*) from performance_schema.setup_instruments
  where name like "wait/synch/rwlock/%";
--#
-- source: suite/perfschema/t/start_server_no_rwlock_class.test:13
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_RWLOCK_CLASSES_LOST';
--#
-- source: suite/perfschema/t/start_server_no_rwlock_class.test:18
select count(*) from performance_schema.rwlock_instances;
--#
-- source: suite/perfschema/t/start_server_no_rwlock_class.test:21
show global status like "performance_schema_rwlock_instances_lost";
--#
-- source: suite/perfschema/t/start_server_no_rwlock_inst.test:8
select count(*) > 0 from performance_schema.setup_instruments
  where name like "wait/synch/rwlock/%";
--#
-- source: suite/perfschema/t/start_server_no_rwlock_inst.test:12
show global status like "performance_schema_rwlock_classes_lost";
--#
-- source: suite/perfschema/t/start_server_no_rwlock_inst.test:15
show global variables like "performance_schema_max_rwlock_instances";
--#
-- source: suite/perfschema/t/start_server_no_rwlock_inst.test:21
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_RWLOCK_INSTANCES_LOST';
--#
-- source: suite/perfschema/t/start_server_no_setup_actors.test:6
show global variables like "performance_schema_setup_actors_size";
--#
-- source: suite/perfschema/t/start_server_no_setup_loggers.test:6
show global variables like "performance_schema_max_logger_classes";
--#
-- source: suite/perfschema/t/start_server_no_setup_loggers.test:9
select count(*) from performance_schema.setup_loggers;
--#
-- source: suite/perfschema/t/start_server_no_setup_objects.test:6
show global variables like "performance_schema_setup_objects_size";
--#
-- source: suite/perfschema/t/start_server_no_socket_class.test:6
show global variables like "performance_schema_max_socket_classes";
--#
-- source: suite/perfschema/t/start_server_no_socket_class.test:8
select count(*) from performance_schema.setup_instruments
  where name like "wait/io/socket/%";
--#
-- source: suite/perfschema/t/start_server_no_socket_class.test:13
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_SOCKET_CLASSES_LOST';
--#
-- source: suite/perfschema/t/start_server_no_socket_class.test:18
select count(*) from performance_schema.socket_instances;
--#
-- source: suite/perfschema/t/start_server_no_socket_class.test:21
show global status like "performance_schema_socket_instances_lost";
--#
-- source: suite/perfschema/t/start_server_no_socket_inst.test:8
select count(*) > 0 from performance_schema.setup_instruments
  where name like "wait/io/socket/%";
--#
-- source: suite/perfschema/t/start_server_no_socket_inst.test:12
show global status like "performance_schema_socket_classes_lost";
--#
-- source: suite/perfschema/t/start_server_no_socket_inst.test:15
show global variables like "performance_schema_max_socket_instances";
--#
-- source: suite/perfschema/t/start_server_no_socket_inst.test:21
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_SOCKET_INSTANCES_LOST';
--#
-- source: suite/perfschema/t/start_server_no_stage_class.test:6
show global variables like "performance_schema_max_stage_classes";
--#
-- source: suite/perfschema/t/start_server_no_stage_class.test:8
select count(*) from performance_schema.setup_instruments
  where name like "stage/%";
--#
-- source: suite/perfschema/t/start_server_no_stage_class.test:13
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_STAGE_CLASSES_LOST';
--#
-- source: suite/perfschema/t/start_server_no_stage_class.test:18
select count(*) from performance_schema.events_stages_current;
--#
-- source: suite/perfschema/t/start_server_no_stage_class.test:19
select count(*) from performance_schema.events_stages_history;
--#
-- source: suite/perfschema/t/start_server_no_stage_class.test:20
select count(*) from performance_schema.events_stages_history_long;
--#
-- source: suite/perfschema/t/start_server_no_stage_class.test:23
select count(*) from performance_schema.events_stages_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/start_server_no_stage_class.test:24
select count(*) from performance_schema.events_stages_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/start_server_no_stages_history.test:6
show global variables like "performance_schema_events_stages_history_size";
--#
-- source: suite/perfschema/t/start_server_no_stages_history_long.test:6
show global variables like "performance_schema_events_stages_history_long_size";
--#
-- source: suite/perfschema/t/start_server_no_statement_class.test:6
show global variables like "performance_schema_max_statement_classes";
--#
-- source: suite/perfschema/t/start_server_no_statement_class.test:8
select count(*) from performance_schema.setup_instruments
  where name like "statement/%";
--#
-- source: suite/perfschema/t/start_server_no_statement_class.test:13
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_STATEMENT_CLASSES_LOST';
--#
-- source: suite/perfschema/t/start_server_no_statement_class.test:18
select count(*) from performance_schema.events_statements_current;
--#
-- source: suite/perfschema/t/start_server_no_statement_class.test:19
select count(*) from performance_schema.events_statements_history;
--#
-- source: suite/perfschema/t/start_server_no_statement_class.test:20
select count(*) from performance_schema.events_statements_history_long;
--#
-- source: suite/perfschema/t/start_server_no_statement_class.test:23
select count(*) from performance_schema.events_statements_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/start_server_no_statement_class.test:24
select count(*) from performance_schema.events_statements_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/start_server_no_statements_history.test:6
show global variables like "performance_schema_events_statements_history_size";
--#
-- source: suite/perfschema/t/start_server_no_statements_history_long.test:6
show global variables like "performance_schema_events_statements_history_long_size";
--#
-- source: suite/perfschema/t/start_server_no_table_hdl.test:6
show global variables like "performance_schema_max_table_instances";
--#
-- source: suite/perfschema/t/start_server_no_table_hdl.test:9
show global variables like "performance_schema_max_table_handles";
--#
-- source: suite/perfschema/t/start_server_no_table_hdl.test:13
drop table if exists test.instrument_me;
--#
-- source: suite/perfschema/t/start_server_no_table_hdl.test:16
create table test.instrument_me(a int);
--#
-- source: suite/perfschema/t/start_server_no_table_hdl.test:17
insert into test.instrument_me values (1), (2), (3);
--#
-- source: suite/perfschema/t/start_server_no_table_hdl.test:18
select * from test.instrument_me;
--#
-- source: suite/perfschema/t/start_server_no_table_hdl.test:19
drop table test.instrument_me;
--#
-- source: suite/perfschema/t/start_server_no_table_hdl.test:26
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_TABLE_HANDLES_LOST';
--#
-- source: suite/perfschema/t/start_server_no_table_inst.test:23
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_TABLE_INSTANCES_LOST';
--#
-- source: suite/perfschema/t/start_server_no_table_inst.test:28
show global status like "performance_schema_table_handles_lost";
--#
-- source: suite/perfschema/t/start_server_no_table_lock.test:27
select COUNT_STAR from performance_schema.table_lock_waits_summary_by_table
       where OBJECT_SCHEMA='db1' and OBJECT_NAME='t1';
--#
-- source: suite/perfschema/t/start_server_no_thread_class.test:6
show global variables like "performance_schema_max_thread_classes";
--#
-- source: suite/perfschema/t/start_server_no_thread_class.test:8
select count(*) from performance_schema.setup_instruments
  where name like "thread/%";
--#
-- source: suite/perfschema/t/start_server_no_thread_class.test:13
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_THREAD_CLASSES_LOST';
--#
-- source: suite/perfschema/t/start_server_no_thread_class.test:18
select count(*) from performance_schema.threads;
--#
-- source: suite/perfschema/t/start_server_no_thread_class.test:21
show global status like "performance_schema_thread_instances_lost";
--#
-- source: suite/perfschema/t/start_server_no_thread_inst.test:13
show global status like "performance_schema_thread_classes_lost";
--#
-- source: suite/perfschema/t/start_server_no_thread_inst.test:22
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_THREAD_INSTANCES_LOST';
--#
-- source: suite/perfschema/t/start_server_no_transactions_history.test:6
show global variables like "performance_schema_events_transactions_history_size";
--#
-- source: suite/perfschema/t/start_server_no_transactions_history.test:7
select count(*) from performance_schema.events_transactions_history;
--#
-- source: suite/perfschema/t/start_server_no_transactions_history_long.test:6
show global variables like "performance_schema_events_transactions_history_long_size";
--#
-- source: suite/perfschema/t/start_server_no_transactions_history_long.test:7
select count(*) from performance_schema.events_transactions_history_long;
--#
-- source: suite/perfschema/t/start_server_no_user.test:6
show global variables like "performance_schema_users_size";
--#
-- source: suite/perfschema/t/start_server_no_user.test:8
select count(*) from performance_schema.users;
--#
-- source: suite/perfschema/t/start_server_no_user.test:12
select variable_value > 0 from performance_schema.global_status
  where variable_name like 'PERFORMANCE_SCHEMA_USERS_LOST';
--#
-- source: suite/perfschema/t/start_server_no_waits_history.test:6
show global variables like "performance_schema_events_waits_history_size";
--#
-- source: suite/perfschema/t/start_server_no_waits_history.test:7
select count(*) from performance_schema.events_waits_history;
--#
-- source: suite/perfschema/t/start_server_no_waits_history_long.test:6
show global variables like "performance_schema_events_waits_history_long_size";
--#
-- source: suite/perfschema/t/start_server_no_waits_history_long.test:7
select count(*) from performance_schema.events_waits_history_long;
--#
-- source: suite/perfschema/t/start_server_nothing.test:5
show global variables like "performance_schema%";
--#
-- source: suite/perfschema/t/start_server_nothing.test:8
select NAME, ENABLED, TIMED, PROPERTIES, VOLATILITY, DOCUMENTATION
  from performance_schema.setup_instruments
  order by name;
--#
-- source: suite/perfschema/t/start_server_nothing.test:11
select TIMER_NAME from performance_schema.performance_timers;
--#
-- source: suite/perfschema/t/start_server_nothing.test:15
select * from performance_schema.accounts;
--#
-- source: suite/perfschema/t/start_server_nothing.test:16
select * from performance_schema.cond_instances;
--#
-- source: suite/perfschema/t/start_server_nothing.test:17
select * from performance_schema.events_stages_current;
--#
-- source: suite/perfschema/t/start_server_nothing.test:18
select * from performance_schema.events_stages_history;
--#
-- source: suite/perfschema/t/start_server_nothing.test:19
select * from performance_schema.events_stages_history_long;
--#
-- source: suite/perfschema/t/start_server_nothing.test:20
select * from performance_schema.events_stages_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/start_server_nothing.test:21
select * from performance_schema.events_stages_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/start_server_nothing.test:22
select * from performance_schema.events_stages_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/start_server_nothing.test:23
select * from performance_schema.events_stages_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/start_server_nothing.test:24
select * from performance_schema.events_stages_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/start_server_nothing.test:25
select * from performance_schema.events_statements_current;
--#
-- source: suite/perfschema/t/start_server_nothing.test:26
select * from performance_schema.events_statements_history;
--#
-- source: suite/perfschema/t/start_server_nothing.test:27
select * from performance_schema.events_statements_history_long;
--#
-- source: suite/perfschema/t/start_server_nothing.test:28
select * from performance_schema.events_statements_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/start_server_nothing.test:29
select * from performance_schema.events_statements_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/start_server_nothing.test:30
select * from performance_schema.events_statements_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/start_server_nothing.test:31
select * from performance_schema.events_statements_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/start_server_nothing.test:32
select * from performance_schema.events_statements_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/start_server_nothing.test:33
select * from performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/start_server_nothing.test:34
select * from performance_schema.events_waits_history;
--#
-- source: suite/perfschema/t/start_server_nothing.test:35
select * from performance_schema.events_waits_history_long;
--#
-- source: suite/perfschema/t/start_server_nothing.test:36
select * from performance_schema.events_waits_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/start_server_nothing.test:37
select * from performance_schema.events_waits_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/start_server_nothing.test:38
select * from performance_schema.events_waits_summary_by_instance;
--#
-- source: suite/perfschema/t/start_server_nothing.test:39
select * from performance_schema.events_waits_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/start_server_nothing.test:40
select * from performance_schema.events_waits_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/start_server_nothing.test:41
select * from performance_schema.events_waits_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/start_server_nothing.test:42
select * from performance_schema.file_instances;
--#
-- source: suite/perfschema/t/start_server_nothing.test:43
select * from performance_schema.file_summary_by_event_name;
--#
-- source: suite/perfschema/t/start_server_nothing.test:44
select * from performance_schema.file_summary_by_instance;
--#
-- source: suite/perfschema/t/start_server_nothing.test:45
select * from performance_schema.hosts;
--#
-- source: suite/perfschema/t/start_server_nothing.test:47
select * from performance_schema.mutex_instances;
--#
-- source: suite/perfschema/t/start_server_nothing.test:48
select * from performance_schema.objects_summary_global_by_type;
--#
-- source: suite/perfschema/t/start_server_nothing.test:49
select * from performance_schema.rwlock_instances;
--#
-- source: suite/perfschema/t/start_server_nothing.test:50
select * from performance_schema.session_account_connect_attrs;
--#
-- source: suite/perfschema/t/start_server_nothing.test:51
select * from performance_schema.session_connect_attrs;
--#
-- source: suite/perfschema/t/start_server_nothing.test:54
select * from performance_schema.socket_instances;
--#
-- source: suite/perfschema/t/start_server_nothing.test:55
select * from performance_schema.socket_summary_by_event_name;
--#
-- source: suite/perfschema/t/start_server_nothing.test:56
select * from performance_schema.socket_summary_by_instance;
--#
-- source: suite/perfschema/t/start_server_nothing.test:59
select * from performance_schema.users;
--#
-- source: suite/perfschema/t/start_server_off.test:25
insert into performance_schema.setup_objects values ('TABLE', 'myschema', 'myobject', 'YES', 'YES');
--#
-- source: suite/perfschema/t/start_server_off.test:28
insert into performance_schema.setup_actors values ('myhost', 'mysuser', 'myrole', 'YES', 'YES');
--#
-- source: suite/perfschema/t/start_server_off.test:34
update performance_schema.setup_objects set OBJECT_NAME = 'myobject';
--#
-- source: suite/perfschema/t/start_server_off.test:38
update performance_schema.setup_actors set HOST = 'myhost';
