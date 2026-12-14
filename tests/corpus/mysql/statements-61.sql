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
-- source: suite/sys_vars/t/ssl_session_cache_timeout_basic.test:89
SELECT MAX_VALUE FROM performance_schema.variables_info
  WHERE VARIABLE_NAME = 'ssl_session_cache_timeout';
--#
-- source: suite/sys_vars/t/stored_program_cache_basic.test:11
SET @start_value = @@global.stored_program_cache;
--#
-- source: suite/sys_vars/t/stored_program_cache_basic.test:16
SELECT @@global.stored_program_cache;
--#
-- source: suite/sys_vars/t/stored_program_cache_basic.test:19
SELECT @@global.stored_program_cache  = 256;
--#
-- source: suite/sys_vars/t/stored_program_cache_basic.test:49
SET @@session.stored_program_cache = 0;
--#
-- source: suite/sys_vars/t/stored_program_cache_basic.test:54
SELECT @@stored_program_cache = @@global.stored_program_cache;
--#
-- source: suite/sys_vars/t/stored_program_definition_cache_basic.test:4
select @@global.stored_program_definition_cache;
--#
-- source: suite/sys_vars/t/stored_program_definition_cache_basic.test:6
select @@session.stored_program_definition_cache;
--#
-- source: suite/sys_vars/t/stored_program_definition_cache_basic.test:7
show global variables like 'stored_program_definition_cache';
--#
-- source: suite/sys_vars/t/stored_program_definition_cache_basic.test:8
show session variables like 'stored_program_definition_cache';
--#
-- source: suite/sys_vars/t/stored_program_definition_cache_basic.test:10
select * from performance_schema.global_variables where variable_name='stored_program_definition_cache';
--#
-- source: suite/sys_vars/t/stored_program_definition_cache_basic.test:11
select * from performance_schema.session_variables where variable_name='stored_program_definition_cache';
--#
-- source: suite/sys_vars/t/super_read_only_basic.test:39
SET @start_read_only = @@global.read_only;
--#
-- source: suite/sys_vars/t/super_read_only_basic.test:40
SET @start_super_read_only = @@global.super_read_only;
--#
-- source: suite/sys_vars/t/super_read_only_basic.test:41
SELECT @start_read_only, @start_super_read_only;
--#
-- source: suite/sys_vars/t/super_read_only_basic.test:60
SELECT @@global.super_read_only = 0;
--#
-- source: suite/sys_vars/t/super_read_only_basic.test:116
SET @@session.super_read_only = 0;
--#
-- source: suite/sys_vars/t/super_read_only_basic.test:117
SELECT @@super_read_only;
--#
-- source: suite/sys_vars/t/super_read_only_basic.test:126
SELECT IF(@@global.super_read_only, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='super_read_only';
--#
-- source: suite/sys_vars/t/super_read_only_basic.test:130
SELECT IF(@@read_only, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='super_read_only';
--#
-- source: suite/sys_vars/t/super_read_only_basic.test:142
SELECT @@super_read_only = @@global.super_read_only;
--#
-- source: suite/sys_vars/t/super_read_only_basic.test:151
SET super_read_only = 1;
--#
-- source: suite/sys_vars/t/super_read_only_basic.test:154
SET local.super_read_only = 1;
--#
-- source: suite/sys_vars/t/super_read_only_basic.test:156
SELECT local.super_read_only;
--#
-- source: suite/sys_vars/t/super_read_only_basic.test:158
SET global.super_read_only = 1;
--#
-- source: suite/sys_vars/t/super_read_only_basic.test:160
SELECT global.super_read_only;
--#
-- source: suite/sys_vars/t/super_read_only_basic.test:162
SELECT super_read_only;
--#
-- source: suite/sys_vars/t/super_read_only_basic.test:164
SELECT @@session.super_read_only;
--#
-- source: suite/sys_vars/t/super_read_only_func.test:30
SET @default_read_only = @@global.read_only;
--#
-- source: suite/sys_vars/t/super_read_only_func.test:31
SET @default_super_read_only = @@global.super_read_only;
--#
-- source: suite/sys_vars/t/super_read_only_func.test:43
INSERT INTO t1 VALUES (1, 'good');
--#
-- source: suite/sys_vars/t/super_read_only_func.test:53
SELECT IF(@@global.super_read_only, 'FAIL', 'OK') AS sro, IF(@@global.read_only, 'FAIL', 'OK') AS ro;
--#
-- source: suite/sys_vars/t/super_read_only_func.test:57
SELECT IF(@@global.super_read_only, 'OK', 'FAIL') AS sro, IF(@@global.read_only, 'OK', 'FAIL') AS ro;
--#
-- source: suite/sys_vars/t/super_read_only_func.test:61
SELECT IF(@@global.super_read_only, 'FAIL', 'OK') AS sro, IF(@@global.read_only, 'OK', 'FAIL') AS ro;
--#
-- source: suite/sys_vars/t/super_read_only_func.test:73
GRANT SUPER ON *.* TO sameea;
--#
-- source: suite/sys_vars/t/super_read_only_func.test:95
UPDATE t1 SET name="samia" where id=1;
--#
-- source: suite/sys_vars/t/sync_binlog_basic.test:37
SET @start_value = @@global.sync_binlog;
--#
-- source: suite/sys_vars/t/sync_binlog_basic.test:48
SELECT @@global.sync_binlog;
--#
-- source: suite/sys_vars/t/sync_binlog_basic.test:57
SELECT @@global.sync_binlog = 1;
--#
-- source: suite/sys_vars/t/sync_binlog_basic.test:110
SET @@session.sync_binlog = 0;
--#
-- source: suite/sys_vars/t/sync_binlog_basic.test:111
SELECT @@sync_binlog;
--#
-- source: suite/sys_vars/t/sync_binlog_basic.test:120
SELECT @@global.sync_binlog = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='sync_binlog';
--#
-- source: suite/sys_vars/t/sync_binlog_basic.test:131
SET sync_binlog = 1;
--#
-- source: suite/sys_vars/t/sync_binlog_basic.test:134
SET local.sync_binlog = 1;
--#
-- source: suite/sys_vars/t/sync_binlog_basic.test:136
SELECT local.sync_binlog;
--#
-- source: suite/sys_vars/t/sync_binlog_basic.test:138
SET global.sync_binlog = 1;
--#
-- source: suite/sys_vars/t/sync_binlog_basic.test:140
SELECT global.sync_binlog;
--#
-- source: suite/sys_vars/t/sync_binlog_basic.test:142
SELECT sync_binlog;
--#
-- source: suite/sys_vars/t/sync_binlog_basic.test:144
SELECT @@session.sync_binlog;
--#
-- source: suite/sys_vars/t/sync_relay_log_basic.test:2
SET @start_global_value = @@global.sync_relay_log;
--#
-- source: suite/sys_vars/t/sync_relay_log_basic.test:8
select @@global.sync_relay_log;
--#
-- source: suite/sys_vars/t/sync_relay_log_basic.test:10
select @@session.sync_relay_log;
--#
-- source: suite/sys_vars/t/sync_relay_log_basic.test:11
show global variables like 'sync_relay_log';
--#
-- source: suite/sys_vars/t/sync_relay_log_basic.test:12
show session variables like 'sync_relay_log';
--#
-- source: suite/sys_vars/t/sync_relay_log_basic.test:14
select * from performance_schema.global_variables where variable_name='sync_relay_log';
--#
-- source: suite/sys_vars/t/sync_relay_log_basic.test:15
select * from performance_schema.session_variables where variable_name='sync_relay_log';
--#
-- source: suite/sys_vars/t/sync_relay_log_basic.test:24
set session sync_relay_log=1;
--#
-- source: suite/sys_vars/t/sync_relay_log_basic.test:45
SELECT @@global.sync_relay_log;
--#
-- source: suite/sys_vars/t/sync_relay_log_info_basic.test:2
SET @start_global_value = @@global.sync_relay_log_info;
--#
-- source: suite/sys_vars/t/sync_relay_log_info_basic.test:8
select @@global.sync_relay_log_info;
--#
-- source: suite/sys_vars/t/sync_relay_log_info_basic.test:10
select @@session.sync_relay_log_info;
--#
-- source: suite/sys_vars/t/sync_relay_log_info_basic.test:11
show global variables like 'sync_relay_log_info';
--#
-- source: suite/sys_vars/t/sync_relay_log_info_basic.test:12
show session variables like 'sync_relay_log_info';
--#
-- source: suite/sys_vars/t/sync_relay_log_info_basic.test:14
select * from performance_schema.global_variables where variable_name='sync_relay_log_info';
--#
-- source: suite/sys_vars/t/sync_relay_log_info_basic.test:15
select * from performance_schema.session_variables where variable_name='sync_relay_log_info';
--#
-- source: suite/sys_vars/t/sync_relay_log_info_basic.test:24
set session sync_relay_log_info=1;
--#
-- source: suite/sys_vars/t/sync_relay_log_info_basic.test:45
SELECT @@global.sync_relay_log_info;
--#
-- source: suite/sys_vars/t/sync_source_info_basic.test:2
SET @start_global_value = @@global.sync_source_info;
--#
-- source: suite/sys_vars/t/sync_source_info_basic.test:8
select @@global.sync_source_info;
--#
-- source: suite/sys_vars/t/sync_source_info_basic.test:10
select @@session.sync_source_info;
--#
-- source: suite/sys_vars/t/sync_source_info_basic.test:11
show global variables like 'sync_source_info';
--#
-- source: suite/sys_vars/t/sync_source_info_basic.test:12
show session variables like 'sync_source_info';
--#
-- source: suite/sys_vars/t/sync_source_info_basic.test:14
select * from performance_schema.global_variables where variable_name='sync_source_info';
--#
-- source: suite/sys_vars/t/sync_source_info_basic.test:15
select * from performance_schema.session_variables where variable_name='sync_source_info';
--#
-- source: suite/sys_vars/t/sync_source_info_basic.test:24
set session sync_source_info=1;
--#
-- source: suite/sys_vars/t/sync_source_info_basic.test:45
SELECT @@global.sync_source_info;
--#
-- source: suite/sys_vars/t/system_time_zone_basic.test:29
SELECT COUNT(@@GLOBAL.system_time_zone);
--#
-- source: suite/sys_vars/t/system_time_zone_basic.test:54
SELECT @@GLOBAL.system_time_zone = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='system_time_zone';
--#
-- source: suite/sys_vars/t/system_time_zone_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='system_time_zone';
--#
-- source: suite/sys_vars/t/system_time_zone_basic.test:76
SELECT @@system_time_zone = @@GLOBAL.system_time_zone;
--#
-- source: suite/sys_vars/t/system_time_zone_basic.test:86
SELECT COUNT(@@system_time_zone);
--#
-- source: suite/sys_vars/t/system_time_zone_basic.test:90
SELECT COUNT(@@local.system_time_zone);
--#
-- source: suite/sys_vars/t/system_time_zone_basic.test:94
SELECT COUNT(@@SESSION.system_time_zone);
--#
-- source: suite/sys_vars/t/system_time_zone_basic.test:101
SELECT system_time_zone;
--#
-- source: suite/sys_vars/t/table_definition_cache_basic.test:36
SET @start_value = @@global.table_definition_cache;
--#
-- source: suite/sys_vars/t/table_definition_cache_basic.test:37
SELECT IF(@@open_files_limit < 5000, 2000, @start_value);
--#
-- source: suite/sys_vars/t/table_definition_cache_basic.test:46
SELECT IF(@@open_files_limit < 5000, 2000, @@global.table_definition_cache);
--#
-- source: suite/sys_vars/t/table_definition_cache_basic.test:55
SELECT IF(@@open_files_limit < 5000, 2000, @@global.table_definition_cache) = 2000;
--#
-- source: suite/sys_vars/t/table_definition_cache_basic.test:64
SELECT @@global.table_definition_cache;
--#
-- source: suite/sys_vars/t/table_definition_cache_basic.test:99
SET @@session.table_definition_cache = 0;
--#
-- source: suite/sys_vars/t/table_definition_cache_basic.test:101
SELECT @@session.table_definition_cache;
--#
-- source: suite/sys_vars/t/table_definition_cache_basic.test:110
SELECT @@global.table_definition_cache = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='table_definition_cache';
--#
-- source: suite/sys_vars/t/table_definition_cache_basic.test:132
SELECT @@table_definition_cache = @@global.table_definition_cache;
--#
-- source: suite/sys_vars/t/table_definition_cache_basic.test:140
SET table_definition_cache = 1;
--#
-- source: suite/sys_vars/t/table_definition_cache_basic.test:142
SET global.table_definition_cache = 1;
--#
-- source: suite/sys_vars/t/table_definition_cache_basic.test:144
SELECT global.table_definition_cache;
--#
-- source: suite/sys_vars/t/table_encryption_privilege_check_basic.test:21
SET SESSION table_encryption_privilege_check=true;
--#
-- source: suite/sys_vars/t/table_encryption_privilege_check_basic.test:125
SELECT @@global.table_encryption_privilege_check = false;
--#
-- source: suite/sys_vars/t/table_encryption_privilege_check_basic.test:148
SELECT @@global.table_encryption_privilege_check = true;
--#
-- source: suite/sys_vars/t/table_open_cache_basic.test:37
SET @start_value = @@global.table_open_cache ;
--#
-- source: suite/sys_vars/t/table_open_cache_basic.test:38
SELECT IF(@@open_files_limit < 5000, 4000, @start_value);
--#
-- source: suite/sys_vars/t/table_open_cache_basic.test:48
SELECT @@global.table_open_cache;
--#
-- source: suite/sys_vars/t/table_open_cache_basic.test:57
SELECT IF(@@open_files_limit < 5000, 4000, @@global.table_open_cache) = 4000;
--#
-- source: suite/sys_vars/t/table_open_cache_basic.test:66
SELECT @@global.table_open_cache ;
--#
-- source: suite/sys_vars/t/table_open_cache_basic.test:119
SET @@session.table_open_cache = 0;
--#
-- source: suite/sys_vars/t/table_open_cache_basic.test:128
SELECT @@global.table_open_cache = VARIABLE_VALUE FROM performance_schema.global_variables WHERE VARIABLE_NAME='table_open_cache';
--#
-- source: suite/sys_vars/t/table_open_cache_basic.test:150
SELECT @@table_open_cache = @@global.table_open_cache ;
--#
-- source: suite/sys_vars/t/table_open_cache_basic.test:159
SET table_open_cache = 8;
--#
-- source: suite/sys_vars/t/table_open_cache_basic.test:161
SET global.table_open_cache = 10;
--#
-- source: suite/sys_vars/t/table_open_cache_basic.test:163
SELECT global.table_open_cache ;
--#
-- source: suite/sys_vars/t/table_open_cache_basic.test:167
SELECT @@session.table_open_cache ;
--#
-- source: suite/sys_vars/t/table_open_cache_instances_basic.test:45
SELECT @@GLOBAL.table_open_cache_instances = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='table_open_cache_instances';
--#
-- source: suite/sys_vars/t/table_open_cache_instances_basic.test:53
SELECT VARIABLE_VALUE
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='table_open_cache_instances';
--#
-- source: suite/sys_vars/t/table_open_cache_instances_basic.test:63
SELECT @@table_open_cache_instances = @@GLOBAL.table_open_cache_instances;
--#
-- source: suite/sys_vars/t/table_open_cache_instances_basic.test:75
SELECT @@local.table_open_cache_instances;
--#
-- source: suite/sys_vars/t/table_open_cache_instances_basic.test:78
SELECT @@SESSION.table_open_cache_instances;
--#
-- source: suite/sys_vars/t/table_open_cache_triggers_basic.test:21
SET @original_value = @@global.table_open_cache_triggers;
--#
-- source: suite/sys_vars/t/table_open_cache_triggers_basic.test:27
SELECT @@global.table_open_cache_triggers;
--#
-- source: suite/sys_vars/t/table_open_cache_triggers_basic.test:71
SET @@session.table_open_cache_triggers = 1;
--#
-- source: suite/sys_vars/t/table_open_cache_triggers_basic.test:73
SELECT @@session.table_open_cache_triggers;
--#
-- source: suite/sys_vars/t/table_open_cache_triggers_basic.test:77
SELECT @@global.table_open_cache_triggers = VARIABLE_VALUE FROM performance_schema.global_variables WHERE VARIABLE_NAME='table_open_cache_triggers';
--#
-- source: suite/sys_vars/t/table_open_cache_triggers_basic.test:82
SELECT @@table_open_cache_triggers = @@global.table_open_cache_triggers;
--#
-- source: suite/sys_vars/t/table_open_cache_triggers_basic.test:86
SET @@table_open_cache_triggers = 1;
--#
-- source: suite/sys_vars/t/table_open_cache_triggers_basic.test:88
SET table_open_cache_triggers = 1;
--#
-- source: suite/sys_vars/t/table_open_cache_triggers_basic.test:90
SET global.table_open_cache_triggers = 1;
--#
-- source: suite/sys_vars/t/table_open_cache_triggers_basic.test:92
SELECT global.table_open_cache_triggers;
--#
-- source: suite/sys_vars/t/table_open_cache_triggers_basic.test:94
SELECT table_open_cache_triggers;
--#
-- source: suite/sys_vars/t/table_open_cache_triggers_basic.test:105
SELECT VARIABLE_VALUE FROM performance_schema.persisted_variables WHERE VARIABLE_NAME='table_open_cache_triggers';
--#
-- source: suite/sys_vars/t/tablespace_definition_cache_basic.test:4
select @@global.tablespace_definition_cache;
--#
-- source: suite/sys_vars/t/tablespace_definition_cache_basic.test:6
select @@session.tablespace_definition_cache;
--#
-- source: suite/sys_vars/t/tablespace_definition_cache_basic.test:7
show global variables like 'tablespace_definition_cache';
--#
-- source: suite/sys_vars/t/tablespace_definition_cache_basic.test:8
show session variables like 'tablespace_definition_cache';
--#
-- source: suite/sys_vars/t/tablespace_definition_cache_basic.test:10
select * from performance_schema.global_variables where variable_name='tablespace_definition_cache';
--#
-- source: suite/sys_vars/t/tablespace_definition_cache_basic.test:11
select * from performance_schema.session_variables where variable_name='tablespace_definition_cache';
--#
-- source: suite/sys_vars/t/temptable_max_ram_basic.test:3
SELECT @@global.temptable_max_ram;
--#
-- source: suite/sys_vars/t/temptable_max_ram_basic.test:6
SELECT @@session.temptable_max_ram;
--#
-- source: suite/sys_vars/t/thread_cache_size_basic.test:6
SET @start_global_value = @@global.thread_cache_size;
--#
-- source: suite/sys_vars/t/thread_cache_size_basic.test:12
select @@global.thread_cache_size;
--#
-- source: suite/sys_vars/t/thread_cache_size_basic.test:14
select @@session.thread_cache_size;
--#
-- source: suite/sys_vars/t/thread_cache_size_basic.test:15
show global variables like 'thread_cache_size';
--#
-- source: suite/sys_vars/t/thread_cache_size_basic.test:16
show session variables like 'thread_cache_size';
--#
-- source: suite/sys_vars/t/thread_cache_size_basic.test:18
select * from performance_schema.global_variables where variable_name='thread_cache_size';
--#
-- source: suite/sys_vars/t/thread_cache_size_basic.test:19
select * from performance_schema.session_variables where variable_name='thread_cache_size';
--#
-- source: suite/sys_vars/t/thread_cache_size_basic.test:32
set session thread_cache_size=1;
--#
-- source: suite/sys_vars/t/thread_cache_size_basic.test:37
SELECT @@global.thread_cache_size ;
--#
-- source: suite/sys_vars/t/thread_cache_size_basic.test:43
SELECT @@global.thread_cache_size;
--#
-- source: suite/sys_vars/t/thread_cache_size_func.test:32
SET @global_thread_cache_size = @@GLOBAL.thread_cache_size;
--#
-- source: suite/sys_vars/t/thread_handling_basic.test:30
SELECT COUNT(@@GLOBAL.thread_handling);
--#
-- source: suite/sys_vars/t/thread_handling_basic.test:60
SELECT @@GLOBAL.thread_handling = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='thread_handling';
--#
-- source: suite/sys_vars/t/thread_handling_basic.test:70
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='thread_handling';
--#
-- source: suite/sys_vars/t/thread_handling_basic.test:82
SELECT @@thread_handling = @@GLOBAL.thread_handling;
--#
-- source: suite/sys_vars/t/thread_handling_basic.test:92
SELECT COUNT(@@thread_handling);
--#
-- source: suite/sys_vars/t/thread_handling_basic.test:96
SELECT COUNT(@@local.thread_handling);
--#
-- source: suite/sys_vars/t/thread_handling_basic.test:101
SELECT COUNT(@@SESSION.thread_handling);
--#
-- source: suite/sys_vars/t/thread_handling_basic.test:109
SELECT thread_handling;
--#
-- source: suite/sys_vars/t/thread_stack_basic.test:4
select @@global.thread_stack;
--#
-- source: suite/sys_vars/t/thread_stack_basic.test:6
select @@session.thread_stack;
--#
-- source: suite/sys_vars/t/thread_stack_basic.test:7
show global variables like 'thread_stack';
--#
-- source: suite/sys_vars/t/thread_stack_basic.test:8
show session variables like 'thread_stack';
--#
-- source: suite/sys_vars/t/thread_stack_basic.test:10
select * from performance_schema.global_variables where variable_name='thread_stack';
--#
-- source: suite/sys_vars/t/thread_stack_basic.test:11
select * from performance_schema.session_variables where variable_name='thread_stack';
--#
-- source: suite/sys_vars/t/thread_stack_basic.test:20
set session thread_stack=1;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:37
SET @global_start_value = @@global.time_zone;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:40
SET @session_start_value = @@session.time_zone;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:49
SET @@time_zone = "+02:00";
--#
-- source: suite/sys_vars/t/time_zone_basic.test:50
SET @@time_zone = DEFAULT;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:51
SELECT @@time_zone;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:55
SELECT @@global.time_zone;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:63
SET @@session.time_zone = "+02:00";
--#
-- source: suite/sys_vars/t/time_zone_basic.test:67
SELECT @@session.time_zone AS res_is_02_00;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:69
SET @@session.time_zone = "-02:00";
--#
-- source: suite/sys_vars/t/time_zone_basic.test:71
SELECT @@global.time_zone AS res_is_05_00;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:73
SELECT @@global.time_zone=@@session.time_zone AS res_is_false;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:83
SET @@time_zone = "+14:00";
--#
-- source: suite/sys_vars/t/time_zone_basic.test:85
SET @@time_zone = "-12:00";
--#
-- source: suite/sys_vars/t/time_zone_basic.test:87
SET @@time_zone = "+12:59";
--#
-- source: suite/sys_vars/t/time_zone_basic.test:89
SET @@time_zone = "-11:30";
--#
-- source: suite/sys_vars/t/time_zone_basic.test:91
SET @@time_zone = "+00:00";
--#
-- source: suite/sys_vars/t/time_zone_basic.test:93
SET @@time_zone = "-12:59";
--#
-- source: suite/sys_vars/t/time_zone_basic.test:95
SET @@time_zone = "-00:00";
--#
-- source: suite/sys_vars/t/time_zone_basic.test:97
SET @@time_zone = "+10:00";
--#
-- source: suite/sys_vars/t/time_zone_basic.test:99
SET @@time_zone = "+0:0";
--#
-- source: suite/sys_vars/t/time_zone_basic.test:101
SET @@time_zone = "-10:00";
--#
-- source: suite/sys_vars/t/time_zone_basic.test:103
SET @@time_zone = "+2:00";
--#
-- source: suite/sys_vars/t/time_zone_basic.test:158
SET @@time_zone = "+24:00";
--#
-- source: suite/sys_vars/t/time_zone_basic.test:161
SET @@time_zone = "+23:59";
--#
-- source: suite/sys_vars/t/time_zone_basic.test:164
SET @@time_zone = "+14:01";
--#
-- source: suite/sys_vars/t/time_zone_basic.test:167
SET @@time_zone = "-14:01";
--#
-- source: suite/sys_vars/t/time_zone_basic.test:202
SET @@time_zone = 'SYSTEM';
--#
-- source: suite/sys_vars/t/time_zone_basic.test:211
SELECT @@time_zone = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='time_zone';
--#
-- source: suite/sys_vars/t/time_zone_basic.test:223
SELECT @@global.time_zone = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='time_zone';
--#
-- source: suite/sys_vars/t/time_zone_basic.test:235
SET @@time_zone = OFF;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:238
SET @@time_zone = ON;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:241
SET @@time_zone = TRUE;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:244
SET @@time_zone = FALSE;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:266
SET @@time_zone = 1;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:269
SET @@time_zone = +0200;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:272
SET @@time_zone = GMT+;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:275
SET @@time_zone = "";
--#
-- source: suite/sys_vars/t/time_zone_basic.test:297
SET @@time_zone = '+02:30';
--#
-- source: suite/sys_vars/t/time_zone_basic.test:298
SELECT @@time_zone = @@local.time_zone and @@time_zone = @@session.time_zone;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:299
SET @@time_zone = '-01:30';
--#
-- source: suite/sys_vars/t/time_zone_basic.test:311
SELECT local.time_zone;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:313
SELECT session.time_zone;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:315
SELECT time_zone = @@session.time_zone;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:321
SET @@time_zone = @session_start_value;
--#
-- source: suite/sys_vars/t/time_zone_func.test:28
SET @session_time_zone = @@SESSION.time_zone;
--#
-- source: suite/sys_vars/t/time_zone_func.test:29
SET @global_time_zone = @@GLOBAL.time_zone;
--#
-- source: suite/sys_vars/t/time_zone_func.test:31
CREATE TABLE t1 (a datetime);
--#
-- source: suite/sys_vars/t/time_zone_func.test:32
CREATE TABLE t2 (a timestamp);
--#
-- source: suite/sys_vars/t/time_zone_func.test:48
SET @@time_zone = '+05:00';
--#
-- source: suite/sys_vars/t/time_zone_func.test:53
SET @@time_zone = '-01:00';
--#
-- source: suite/sys_vars/t/time_zone_func.test:58
SET @@time_zone = '+00:00';
--#
-- source: suite/sys_vars/t/time_zone_func.test:63
SET @@time_zone = '-00:00';
--#
-- source: suite/sys_vars/t/time_zone_func.test:75
INSERT INTO t1 VALUES('2008-03-05 16:28:00');
--#
-- source: suite/sys_vars/t/time_zone_func.test:76
INSERT INTO t1 VALUES('1970-01-01 00:05:00'),('1970-01-01 01:05:00');
--#
-- source: suite/sys_vars/t/time_zone_func.test:77
INSERT INTO t2 VALUES(20080305162800);
--#
-- source: suite/sys_vars/t/time_zone_func.test:78
INSERT INTO t2 VALUES(19730101235900);
--#
-- source: suite/sys_vars/t/time_zone_func.test:79
INSERT INTO t2 VALUES('1970-01-01 00:05:00'),('1970-01-01 01:05:00');
--#
-- source: suite/sys_vars/t/time_zone_func.test:80
INSERT INTO t2 VALUES(19700101000500);
--#
-- source: suite/sys_vars/t/time_zone_func.test:82
SELECT a,UNIX_TIMESTAMP(a) FROM t1;
--#
-- source: suite/sys_vars/t/time_zone_func.test:83
SELECT a,UNIX_TIMESTAMP(a) FROM t2;
--#
-- source: suite/sys_vars/t/time_zone_func.test:85
SET @@time_zone = 'MET';
--#
-- source: suite/sys_vars/t/time_zone_func.test:95
SET @@time_zone = '+06:00';
--#
-- source: suite/sys_vars/t/time_zone_func.test:99
SET @@time_zone = '+01:00';
--#
-- source: suite/sys_vars/t/time_zone_func.test:104
SET @@time_zone = '+02:00';
--#
-- source: suite/sys_vars/t/time_zone_func.test:127
SET @@time_zone = '6';
--#
-- source: suite/sys_vars/t/time_zone_func.test:142
SELECT @@SESSION.time_zone;
--#
-- source: suite/sys_vars/t/time_zone_func.test:145
SET SESSION time_zone = '+05:00';
--#
-- source: suite/sys_vars/t/time_zone_func.test:155
SET SESSION time_zone = '-10:00';
--#
-- source: suite/sys_vars/t/time_zone_func.test:168
SELECT @@GLOBAL.time_zone;
--#
-- source: suite/sys_vars/t/time_zone_func.test:184
SET @@SESSION.time_zone = @session_time_zone;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:37
SET @session_start_value = @@session.timestamp;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:45
SET @@timestamp = DEFAULT;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:46
SELECT FLOOR(@@timestamp) = UNIX_TIMESTAMP();
--#
-- source: suite/sys_vars/t/timestamp_basic.test:61
SET @@timestamp = 0;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:66
SET @@timestamp = -1000000000;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:69
SET @temp_ts = @@timestamp - @@timestamp;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:70
SELECT @temp_ts;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:79
SET @@timestamp = "100";
--#
-- source: suite/sys_vars/t/timestamp_basic.test:82
SET @@timestamp = " ";
--#
-- source: suite/sys_vars/t/timestamp_basic.test:85
SET @@timestamp = 9999999999999999999999;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:104
SET @@timestamp = OFF;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:107
SET @@timestamp = ON;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:109
SET @@timestamp = TRUE;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:110
SELECT @@timestamp;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:112
SET @@timestamp = FALSE;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:123
SET @@timestamp = 123456;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:124
SELECT @@timestamp = @@local.timestamp and @@timestamp = @@session.timestamp;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:125
SET @@timestamp = 654321;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:134
SET timestamp = 1;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:137
SELECT local.timestamp;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:139
SELECT session.timestamp;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:141
SELECT timestamp = @@session.timestamp;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:147
SET @@timestamp = @session_start_value;
--#
-- source: suite/sys_vars/t/timestamp_func.test:29
SELECT date(now()) = date(sysdate());
--#
-- source: suite/sys_vars/t/timestamp_func.test:31
SELECT date(now()) != date(sysdate());
--#
-- source: suite/sys_vars/t/timestamp_func.test:36
SELECT @@session.timestamp != 1100000000;
--#
-- source: suite/sys_vars/t/timestamp_func.test:37
SET @@session.timestamp = 1000000000;
--#
-- source: suite/sys_vars/t/timestamp_func.test:42
SELECT @@session.timestamp != 1000000000;
--#
-- source: suite/sys_vars/t/timestamp_func.test:43
SELECT @@session.timestamp = 1100000000;
--#
-- source: suite/sys_vars/t/tls_version_basic.test:5
SELECT COUNT(@@GLOBAL.tls_version);
--#
-- source: suite/sys_vars/t/tls_version_basic.test:25
SELECT @@GLOBAL.tls_version = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='tls_version';
--#
-- source: suite/sys_vars/t/tls_version_basic.test:33
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='tls_version';
--#
-- source: suite/sys_vars/t/tls_version_basic.test:41
SELECT @@tls_version = @@GLOBAL.tls_version;
--#
-- source: suite/sys_vars/t/tls_version_basic.test:48
SELECT COUNT(@@tls_version);
--#
-- source: suite/sys_vars/t/tls_version_basic.test:52
SELECT COUNT(@@local.tls_version);
--#
-- source: suite/sys_vars/t/tls_version_basic.test:56
SELECT COUNT(@@SESSION.tls_version);
--#
-- source: suite/sys_vars/t/tls_version_basic.test:63
SET tls_version = @@GLOBAL.tls_version;
--#
-- source: suite/sys_vars/t/tls_version_basic.test:71
SELECT @@GLOBAL.tls_version;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:38
SET @start_global_value = @@global.tmp_table_size;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:39
SET @start_session_value = @@session.tmp_table_size;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:49
SET @@session.tmp_table_size = 200;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:50
SET @@session.tmp_table_size = DEFAULT;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:58
SELECT @@global.tmp_table_size >= 16777216;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:60
SELECT @@session.tmp_table_size >= 16777216;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:68
SELECT @@global.tmp_table_size;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:83
SET @@session.tmp_table_size = 4294967295;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:85
SET @@session.tmp_table_size = 65535;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:128
SET @@session.tmp_table_size = ON;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:131
SET @@session.tmp_table_size = OFF;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:133
SET @@session.tmp_table_size = True;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:137
SET @@session.tmp_table_size = 65530.34;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:139
SET @@session.tmp_table_size = False;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:143
SET @@session.tmp_table_size = "Test";
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:146
SET @@session.tmp_table_size = ' ';
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:149
SET @@session.tmp_table_size = 1000;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:151
SET @@session.tmp_table_size = 12345678901;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:154
SELECT @@session.tmp_table_size IN (12345678901,4294967295);
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:162
SELECT @@global.tmp_table_size = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='tmp_table_size';
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:173
SELECT @@session.tmp_table_size = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='tmp_table_size';
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:184
SET @@tmp_table_size = 4294967295;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:185
SELECT @@tmp_table_size = @@global.tmp_table_size;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:193
SET @@tmp_table_size = 100;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:194
SELECT @@tmp_table_size = @@local.tmp_table_size;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:195
SELECT @@local.tmp_table_size = @@session.tmp_table_size;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:203
SET tmp_table_size = 1027;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:207
SELECT local.tmp_table_size;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:210
SELECT global.tmp_table_size;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:213
SELECT tmp_table_size = @@session.tmp_table_size;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:220
SET @@session.tmp_table_size = @start_session_value;
--#
-- source: suite/sys_vars/t/tmpdir_basic.test:29
SELECT COUNT(@@GLOBAL.tmpdir);
--#
-- source: suite/sys_vars/t/tmpdir_basic.test:54
SELECT @@GLOBAL.tmpdir = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='tmpdir';
--#
-- source: suite/sys_vars/t/tmpdir_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='tmpdir';
--#
-- source: suite/sys_vars/t/tmpdir_basic.test:76
SELECT @@tmpdir = @@GLOBAL.tmpdir;
--#
-- source: suite/sys_vars/t/tmpdir_basic.test:86
SELECT COUNT(@@tmpdir);
--#
-- source: suite/sys_vars/t/tmpdir_basic.test:90
SELECT COUNT(@@local.tmpdir);
--#
-- source: suite/sys_vars/t/tmpdir_basic.test:94
SELECT COUNT(@@SESSION.tmpdir);
--#
-- source: suite/sys_vars/t/tmpdir_basic.test:101
SELECT tmpdir;
--#
-- source: suite/sys_vars/t/tmpdir_basic_debug.test:16
SET DEBUG='+d,enter';
--#
-- source: suite/sys_vars/t/tmpdir_basic_debug.test:18
SET SESSION cte_max_recursion_depth = 20000;
--#
-- source: suite/sys_vars/t/tmpdir_basic_debug.test:33
SET DEBUG='-d,enter';
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:38
SET @start_global_value = @@global.transaction_alloc_block_size;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:40
SET @start_session_value = @@session.transaction_alloc_block_size;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:51
SELECT @@global.transaction_alloc_block_size;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:54
SET @@session.transaction_alloc_block_size = 200;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:55
SET @@session.transaction_alloc_block_size = DEFAULT;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:56
SELECT @@session.transaction_alloc_block_size;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:66
SELECT @@global.transaction_alloc_block_size = 8192;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:69
SELECT @@session.transaction_alloc_block_size = 8192;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:88
SET @@session.transaction_alloc_block_size = 1024;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:91
SET @@session.transaction_alloc_block_size = 65535;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:133
SET @@session.transaction_alloc_block_size = 135217728;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:137
SET @@session.transaction_alloc_block_size = ON;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:140
SET @@session.transaction_alloc_block_size = OFF;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:142
SET @@session.transaction_alloc_block_size = True;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:145
SET @@session.transaction_alloc_block_size = False;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:150
SET @@session.transaction_alloc_block_size = "Test";
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:154
SET @@session.transaction_alloc_block_size = 'test';
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:162
SELECT @@global.transaction_alloc_block_size = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='transaction_alloc_block_size';
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:173
SELECT @@session.transaction_alloc_block_size = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='transaction_alloc_block_size';
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:183
SET @@transaction_alloc_block_size = 1024;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:185
SELECT @@transaction_alloc_block_size = @@global.transaction_alloc_block_size;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:194
SET @@transaction_alloc_block_size = 100;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:195
SELECT @@transaction_alloc_block_size = @@local.transaction_alloc_block_size;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:196
SELECT @@local.transaction_alloc_block_size = @@session.transaction_alloc_block_size;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:204
SET transaction_alloc_block_size = 1027;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:205
SELECT @@transaction_alloc_block_size;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:208
SELECT local.transaction_alloc_block_size;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:211
SELECT session.transaction_alloc_block_size;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:214
SELECT transaction_alloc_block_size = @@session.transaction_alloc_block_size;
--#
-- source: suite/sys_vars/t/transaction_allow_batching_basic.test:2
SET @start_global_value = @@session.transaction_allow_batching;
--#
-- source: suite/sys_vars/t/transaction_allow_batching_basic.test:3
SELECT @start_global_value as "Should be off by default";
--#
-- source: suite/sys_vars/t/transaction_allow_batching_basic.test:9
select @@global.transaction_allow_batching;
--#
-- source: suite/sys_vars/t/transaction_allow_batching_basic.test:10
select @@session.transaction_allow_batching;
--#
-- source: suite/sys_vars/t/transaction_allow_batching_basic.test:11
show global variables like 'transaction_allow_batching';
--#
-- source: suite/sys_vars/t/transaction_allow_batching_basic.test:12
show session variables like 'transaction_allow_batching';
--#
-- source: suite/sys_vars/t/transaction_allow_batching_basic.test:14
select * from performance_schema.global_variables where variable_name='transaction_allow_batching';
--#
-- source: suite/sys_vars/t/transaction_allow_batching_basic.test:15
select * from performance_schema.session_variables where variable_name='transaction_allow_batching';
--#
-- source: suite/sys_vars/t/transaction_allow_batching_basic.test:23
set session transaction_allow_batching = TRUE;
--#
-- source: suite/sys_vars/t/transaction_allow_batching_basic.test:30
set transaction_allow_batching=1.1;
--#
-- source: suite/sys_vars/t/transaction_allow_batching_basic.test:32
set transaction_allow_batching=1e1;
--#
-- source: suite/sys_vars/t/transaction_allow_batching_basic.test:34
set transaction_allow_batching="foobar";
--#
-- source: suite/sys_vars/t/transaction_allow_batching_basic.test:40
set session transaction_allow_batching = @start_global_value;
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:16
SET @global_start_value = @@global.transaction_isolation;
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:19
SET @session_start_value = @@session.transaction_isolation;
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:30
SET @@session.transaction_isolation = DEFAULT;
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:31
SELECT @@session.transaction_isolation;
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:44
SET @@session.transaction_isolation = NULL;
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:47
SET @@session.transaction_isolation = '';
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:65
SET @@session.transaction_isolation = 'READ-UNCOMMITTED';
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:68
SET @@session.transaction_isolation = 'READ-COMMITTED';
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:71
SET @@session.transaction_isolation = 'REPEATABLE-READ';
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:74
SET @@session.transaction_isolation = 'serializable';
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:99
SET @@transaction_isolation = -1;
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:101
SET @@transaction_isolation = READUNCOMMITTED;
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:103
SET @@transaction_isolation = 'REPEATABLE';
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:105
SET @@transaction_isolation = 'NONE';
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:107
SET @@transaction_isolation = 'ALL';
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:114
SELECT @@session.transaction_isolation = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='transaction_isolation';
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:124
SELECT @@global.transaction_isolation = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='transaction_isolation';
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:163
SET transaction_isolation = 'REPEATABLE-READ';
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:166
SET session.transaction_isolation = 'REPEATABLE-READ';
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:168
SET global.transaction_isolation = 'REPEATABLE-READ';
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:170
SET session transaction_isolation = 'REPEATABLE-READ';
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:183
SET @@session.transaction_isolation = @session_start_value;
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:6
SET @session_transaction_isolation = @@SESSION.transaction_isolation;
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:7
SET @global_transaction_isolation = @@GLOBAL.transaction_isolation;
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:26
CREATE TABLE t1 (a int PRIMARY KEY, b int) ENGINE=INNODB;
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:29
INSERT INTO t1 VALUES(4, 4);
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:31
INSERT INTO t1 VALUES(8, 8);
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:33
INSERT INTO t1 VALUES(18, 18);
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:52
SELECT * FROM t1 WHERE a IN (2,4,6,8) FOR UPDATE;
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:53
UPDATE t1 SET b = 10 WHERE a IN (2,4,6,8);
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:70
DELETE FROM t1 WHERE a = 1 OR a = 3;
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:80
SELECT * FROM t1 WHERE a % 2 = 0 FOR UPDATE;
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:81
UPDATE t1 SET b = 10 WHERE a % 2 = 0;
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:103
SET SESSION transaction_isolation = 'READ-COMMITTED';
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:114
UPDATE t1 SET b = 11 WHERE a % 2 = 0;
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:123
INSERT INTO t1 VALUES(7, 7);
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:135
SET SESSION transaction_isolation = 'REPEATABLE-READ';
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:146
UPDATE t1 SET b = 12 WHERE a % 2 = 0;
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:155
INSERT INTO t1 VALUES(9, 9);
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:174
SELECT * FROM t1 WHERE a IN (2,4,6,8,10,12,14,16,18,20,22,24,26) = 0 FOR UPDATE;
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:175
UPDATE t1 SET b = 13 WHERE a IN (2,4,6,8,10,12,14,16,18,20,22,24,26) = 0;
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:202
SELECT * FROM t1 WHERE a IN (2,4,6,8) = 0 FOR UPDATE;
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:203
UPDATE t1 SET b = 14 WHERE a IN (2,4,6,8) = 0;
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:227
SET SESSION transaction_isolation = 'SERIALIZABLE';
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:238
UPDATE t1 SET b = 15 WHERE a % 2 = 0;
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:248
INSERT INTO t1 VALUES(15, 15);
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:290
SELECT @@GLOBAL.transaction_isolation;
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:301
SET @@SESSION.transaction_isolation = @session_transaction_isolation;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:37
SET @start_global_value = @@global.transaction_prealloc_size;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:39
SET @start_session_value = @@session.transaction_prealloc_size;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:49
SELECT @@global.transaction_prealloc_size;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:52
SET @@session.transaction_prealloc_size = 200;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:53
SET @@session.transaction_prealloc_size = DEFAULT;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:54
SELECT @@session.transaction_prealloc_size;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:62
SELECT @@global.transaction_prealloc_size = 4096;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:65
SELECT @@session.transaction_prealloc_size = 4096;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:83
SET @@session.transaction_prealloc_size = 1024;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:86
SET @@session.transaction_prealloc_size = 65535;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:126
SET @@session.transaction_prealloc_size = ON;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:130
SET @@session.transaction_prealloc_size = OFF;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:132
SET @@session.transaction_prealloc_size = True;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:135
SET @@session.transaction_prealloc_size = False;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:139
SET @@session.transaction_prealloc_size = "Test";
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:141
SET @@session.transaction_prealloc_size = 135217728;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:152
SELECT @@global.transaction_prealloc_size = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='transaction_prealloc_size';
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:161
SELECT @@session.transaction_prealloc_size = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='transaction_prealloc_size';
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:176
SELECT @@transaction_prealloc_size = @@global.transaction_prealloc_size;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:185
SET @@transaction_prealloc_size = 100;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:186
SELECT @@transaction_prealloc_size = @@local.transaction_prealloc_size;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:187
SELECT @@local.transaction_prealloc_size = @@session.transaction_prealloc_size;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:195
SET transaction_prealloc_size = 1027;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:196
SELECT @@transaction_prealloc_size;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:199
SELECT local.transaction_prealloc_size;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:202
SELECT session.transaction_prealloc_size;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:205
SELECT transaction_prealloc_size = @@session.transaction_prealloc_size;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:213
SET @@session.transaction_prealloc_size = @start_session_value;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:12
SET @start_global_value = @@global.transaction_read_only;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:14
SET @start_session_value = @@session.transaction_read_only;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:24
SELECT @@global.transaction_read_only;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:26
SET @@session.transaction_read_only = ON;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:27
SET @@session.transaction_read_only = DEFAULT;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:28
SELECT @@session.transaction_read_only;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:56
SET @@session.transaction_read_only = OFF;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:58
SET @@session.transaction_read_only = 0;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:60
SET @@session.transaction_read_only = 1;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:62
SET @@session.transaction_read_only = TRUE;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:64
SET @@session.transaction_read_only = FALSE;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:90
SET @@session.transaction_read_only = ONN;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:92
SET @@session.transaction_read_only = ONF;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:94
SET @@session.transaction_read_only = OF;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:96
SET @@session.transaction_read_only = 'OFN';
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:98
SET @@session.transaction_read_only = -2;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:100
SET @@session.transaction_read_only = 65530.34;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:102
SET @@session.transaction_read_only = 65550;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:105
SET @@session.transaction_read_only = test;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:115
SELECT IF(@@global.transaction_read_only, "ON", "OFF") = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='transaction_read_only';
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:125
SELECT IF(@@session.transaction_read_only, "ON", "OFF") = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='transaction_read_only';
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:135
SET @@transaction_read_only = OFF;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:137
SELECT @@transaction_read_only = @@global.transaction_read_only;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:145
SET @@transaction_read_only = ON;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:146
SELECT @@transaction_read_only = @@local.transaction_read_only;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:147
SELECT @@local.transaction_read_only = @@session.transaction_read_only;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:155
SET @@session.transaction_read_only= 0;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:158
SET transaction_read_only = 1;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:163
SELECT session.transaction_read_only;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:171
SET @@session.transaction_read_only = @start_session_value;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:36
SET @start_session_value = @@session.unique_checks;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:45
SET @@session.unique_checks= 1;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:46
SET @@session.unique_checks= DEFAULT;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:47
SELECT @@session.unique_checks;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:54
SET @@session.unique_checks =1;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:57
SET @@session.unique_checks = 0;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:60
SET @@session.unique_checks = True;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:63
SET @@session.unique_checks = False;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:66
SET @@session.unique_checks = "ON";
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:69
SET @@session.unique_checks = "OFF";
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:80
SET @@session.unique_checks = 'No';
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:83
SET @@session.unique_checks = "yes";
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:86
SET @@session.unique_checks = yes;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:89
SET @@session.unique_checks = NO;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:93
SET @@session.unique_checks = "True";
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:96
SET @@session.unique_checks = "False";
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:99
SET @@session.unique_checks = "Test";
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:103
SET @@session.unique_checks = 'test';
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:106
SET @@session.unique_checks = 123456789031;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:115
SELECT IF(@@session.unique_checks, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='unique_checks';
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:126
SET @@unique_checks = 1;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:127
SELECT @@unique_checks = @@local.unique_checks;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:128
SELECT @@local.unique_checks = @@session.unique_checks;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:137
SET unique_checks = 1027;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:141
SELECT local.unique_checks;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:144
SELECT session.unique_checks;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:147
SELECT unique_checks = @@session.unique_checks;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:155
SET @@session.unique_checks = @start_session_value;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:37
SET @start_global_value = @@global.updatable_views_with_limit;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:39
SET @start_session_value = @@session.updatable_views_with_limit;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:51
SELECT @@global.updatable_views_with_limit;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:54
SET @@session.updatable_views_with_limit = 'NO';
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:55
SET @@session.updatable_views_with_limit = DEFAULT;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:56
SELECT @@session.updatable_views_with_limit;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:66
SELECT @@global.updatable_views_with_limit = 'Yes';
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:69
SELECT @@session.updatable_views_with_limit ='Yes';
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:114
SET @@session.updatable_views_with_limit = NO;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:120
SET @@session.updatable_views_with_limit = YES;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:123
SET @@session.updatable_views_with_limit = 'YES';
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:126
SET @@session.updatable_views_with_limit = "YES";
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:129
SET @@session.updatable_views_with_limit = "NO";
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:134
SET @@session.updatable_views_with_limit =1;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:137
SET @@session.updatable_views_with_limit = 0;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:140
SET @@session.updatable_views_with_limit = True;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:143
SET @@session.updatable_views_with_limit = False;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:177
SET @@session.updatable_views_with_limit = "ON";
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:180
SET @@session.updatable_views_with_limit = "OFF";
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:183
SET @@session.updatable_views_with_limit = "True";
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:186
SET @@session.updatable_views_with_limit = "False";
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:189
SET @@session.updatable_views_with_limit = "Test";
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:193
SET @@session.updatable_views_with_limit = 'test';
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:196
SET @@session.updatable_views_with_limit = 123456789031;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:205
SELECT @@global.updatable_views_with_limit = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='updatable_views_with_limit';
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:216
SELECT @@session.updatable_views_with_limit = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='updatable_views_with_limit';
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:228
SELECT @@updatable_views_with_limit = @@global.updatable_views_with_limit;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:237
SET @@updatable_views_with_limit = YES;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:238
SELECT @@updatable_views_with_limit = @@local.updatable_views_with_limit;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:239
SELECT @@local.updatable_views_with_limit = @@session.updatable_views_with_limit;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:248
SET updatable_views_with_limit = 1027;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:249
SELECT @@updatable_views_with_limit;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:253
SELECT local.updatable_views_with_limit;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:256
SELECT session.updatable_views_with_limit;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:259
SELECT updatable_views_with_limit = @@session.updatable_views_with_limit;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:268
SET @@session.updatable_views_with_limit = @start_session_value;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:27
SET @session_updatable_views_with_limit = @@Session.UPDATABLE_VIEWS_WITH_LIMIT;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:38
CREATE TABLE t1 (a INT, b INT, c INT, PRIMARY KEY(a,b));
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:45
INSERT INTO t1 VALUES (10,2,-1), (20,3,-2),
                      (30,4,-3), (40,5,-4);
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:52
CREATE VIEW v1 (x,y) AS SELECT a, c FROM t1;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:60
SET @@Session.UPDATABLE_VIEWS_WITH_LIMIT=YES;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:67
UPDATE v1 SET x=x+6 LIMIT 1;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:75
UPDATE v1 SET x=x+5;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:84
SET @@Session.UPDATABLE_VIEWS_WITH_LIMIT=NO;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:86
SELECT @@SESSION.UPDATABLE_VIEWS_WITH_LIMIT;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:89
UPDATE v1 SET x=x+10 LIMIT 1;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:100
SET UPDATABLE_VIEWS_WITH_LIMIT=NO;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:103
UPDATE v1 SET x=x+1 LIMIT 1;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:106
SET UPDATABLE_VIEWS_WITH_LIMIT=0;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:118
SET UPDATABLE_VIEWS_WITH_LIMIT=DEFAULT;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:123
SET UPDATABLE_VIEWS_WITH_LIMIT=YES;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:124
UPDATE v1 SET x=x+2 LIMIT 1;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:137
SET @@SESSION.updatable_views_with_limit = @session_updatable_views_with_limit;
--#
-- source: suite/sys_vars/t/version_basic.test:29
SELECT COUNT(@@GLOBAL.version);
--#
-- source: suite/sys_vars/t/version_basic.test:54
SELECT @@GLOBAL.version = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='version';
--#
-- source: suite/sys_vars/t/version_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='version';
--#
-- source: suite/sys_vars/t/version_basic.test:76
SELECT @@version = @@GLOBAL.version;
--#
-- source: suite/sys_vars/t/version_basic.test:86
SELECT COUNT(@@version);
--#
-- source: suite/sys_vars/t/version_basic.test:90
SELECT COUNT(@@local.version);
--#
-- source: suite/sys_vars/t/version_basic.test:94
SELECT COUNT(@@SESSION.version);
--#
-- source: suite/sys_vars/t/version_basic.test:101
SELECT version;
--#
-- source: suite/sys_vars/t/version_comment_basic.test:29
SELECT COUNT(@@GLOBAL.version_comment);
--#
-- source: suite/sys_vars/t/version_comment_basic.test:54
SELECT @@GLOBAL.version_comment = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='version_comment';
--#
-- source: suite/sys_vars/t/version_comment_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='version_comment';
--#
-- source: suite/sys_vars/t/version_comment_basic.test:76
SELECT @@version_comment = @@GLOBAL.version_comment;
--#
-- source: suite/sys_vars/t/version_comment_basic.test:86
SELECT COUNT(@@version_comment);
--#
-- source: suite/sys_vars/t/version_comment_basic.test:90
SELECT COUNT(@@local.version_comment);
--#
-- source: suite/sys_vars/t/version_comment_basic.test:94
SELECT COUNT(@@SESSION.version_comment);
--#
-- source: suite/sys_vars/t/version_comment_basic.test:101
SELECT version_comment;
--#
-- source: suite/sys_vars/t/version_compile_machine_basic.test:29
SELECT COUNT(@@GLOBAL.version_compile_machine);
--#
-- source: suite/sys_vars/t/version_compile_machine_basic.test:54
SELECT @@GLOBAL.version_compile_machine = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='version_compile_machine';
--#
-- source: suite/sys_vars/t/version_compile_machine_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='version_compile_machine';
--#
-- source: suite/sys_vars/t/version_compile_machine_basic.test:76
SELECT @@version_compile_machine = @@GLOBAL.version_compile_machine;
--#
-- source: suite/sys_vars/t/version_compile_machine_basic.test:86
SELECT COUNT(@@version_compile_machine);
--#
-- source: suite/sys_vars/t/version_compile_machine_basic.test:90
SELECT COUNT(@@local.version_compile_machine);
--#
-- source: suite/sys_vars/t/version_compile_machine_basic.test:94
SELECT COUNT(@@SESSION.version_compile_machine);
--#
-- source: suite/sys_vars/t/version_compile_machine_basic.test:101
SELECT version_compile_machine;
--#
-- source: suite/sys_vars/t/version_compile_os_basic.test:29
SELECT COUNT(@@GLOBAL.version_compile_os);
--#
-- source: suite/sys_vars/t/version_compile_os_basic.test:54
SELECT @@GLOBAL.version_compile_os = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='version_compile_os';
--#
-- source: suite/sys_vars/t/version_compile_os_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='version_compile_os';
--#
-- source: suite/sys_vars/t/version_compile_os_basic.test:76
SELECT @@version_compile_os = @@GLOBAL.version_compile_os;
--#
-- source: suite/sys_vars/t/version_compile_os_basic.test:86
SELECT COUNT(@@version_compile_os);
--#
-- source: suite/sys_vars/t/version_compile_os_basic.test:90
SELECT COUNT(@@local.version_compile_os);
--#
-- source: suite/sys_vars/t/version_compile_os_basic.test:94
SELECT COUNT(@@SESSION.version_compile_os);
--#
-- source: suite/sys_vars/t/version_compile_os_basic.test:101
SELECT version_compile_os;
--#
-- source: suite/sys_vars/t/version_compile_zlib_basic.test:4
SELECT COUNT(@@GLOBAL.version_compile_zlib);
--#
-- source: suite/sys_vars/t/version_compile_zlib_basic.test:17
SELECT @@GLOBAL.version_compile_zlib = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='version_compile_zlib';
--#
-- source: suite/sys_vars/t/version_compile_zlib_basic.test:23
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='version_compile_zlib';
--#
-- source: suite/sys_vars/t/version_compile_zlib_basic.test:31
SELECT @@version_compile_zlib = @@GLOBAL.version_compile_zlib;
--#
-- source: suite/sys_vars/t/version_compile_zlib_basic.test:37
SELECT COUNT(@@version_compile_zlib);
--#
-- source: suite/sys_vars/t/version_compile_zlib_basic.test:40
SELECT COUNT(@@local.version_compile_zlib);
--#
-- source: suite/sys_vars/t/version_compile_zlib_basic.test:43
SELECT COUNT(@@SESSION.version_compile_zlib);
--#
-- source: suite/sys_vars/t/version_compile_zlib_basic.test:48
SELECT version_compile_zlib;
--#
-- source: suite/sys_vars/t/version_with_update_basic.test:10
SELECT VERSION() REGEXP '^[0-9]+[.][0-9]+[.][0-9]+(-|$)';
--#
-- source: suite/sys_vars/t/version_with_update_basic.test:13
SELECT @@version = VERSION();
--#
-- source: suite/sys_vars/t/version_with_update_basic.test:16
SELECT COUNT(@@GLOBAL.version_with_update);
--#
-- source: suite/sys_vars/t/version_with_update_basic.test:20
SELECT @@GLOBAL.version_with_update = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='version_with_update';
--#
-- source: suite/sys_vars/t/version_with_update_basic.test:27
SELECT version_with_update;
--#
-- source: suite/sys_vars/t/version_with_update_basic.test:30
SELECT @@version_with_update = @@GLOBAL.version_with_update;
--#
-- source: suite/sys_vars/t/version_with_update_basic.test:33
SELECT COUNT(@@version_with_update);
--#
-- source: suite/sys_vars/t/version_with_update_basic.test:37
SELECT COUNT(@@local.version_with_update);
--#
-- source: suite/sys_vars/t/version_with_update_basic.test:41
SELECT COUNT(@@SESSION.version_with_update);
--#
-- source: suite/sys_vars/t/version_with_update_basic.test:49
SET version_with_update='x';
--#
-- source: suite/sys_vars/t/version_with_update_basic.test:67
SELECT VERSION_WITH_UPDATE() REGEXP '^[0-9]+[.][0-9]+[.][0-9]+[.][0-9]+(-|$)';
--#
-- source: suite/sys_vars/t/version_with_update_basic.test:70
SELECT @@version_with_update = VERSION_WITH_UPDATE();
--#
-- source: suite/sys_vars/t/version_with_update_basic.test:73
CREATE TABLE t1 (version CHAR(40));
--#
-- source: suite/sys_vars/t/version_with_update_basic.test:78
INSERT INTO t1 VALUES (VERSION_WITH_UPDATE());
--#
-- source: suite/sys_vars/t/version_with_update_basic.test:82
SET SESSION binlog_format = default;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:38
SET @start_global_value = @@global.wait_timeout;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:39
SET @start_session_value = @@session.wait_timeout;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:48
SELECT @@global.wait_timeout;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:50
SET @@session.wait_timeout = 200;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:51
SET @@session.wait_timeout = DEFAULT;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:52
SELECT @@session.wait_timeout;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:61
SELECT @@global.wait_timeout = @default_wait_timeout;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:64
SELECT @@session.wait_timeout = @default_wait_timeout;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:82
SELECT @@global.wait_timeout = @max_wait_timeout;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:92
SET @@session.wait_timeout =6000;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:136
SET @@session.wait_timeout = ON;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:140
SET @@session.wait_timeout = OFF;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:142
SET @@session.wait_timeout = True;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:145
SET @@session.wait_timeout = False;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:150
SET @@session.wait_timeout = "Test";
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:152
SET @@session.wait_timeout = 65530.34;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:155
SET @@session.wait_timeout = 'test';
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:156
SET @@session.wait_timeout = 0;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:161
SELECT @@session.wait_timeout = @max_wait_timeout;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:165
SET @@session.wait_timeout = ' ';
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:175
SELECT @@global.wait_timeout = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='wait_timeout';
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:186
SELECT @@session.wait_timeout = VARIABLE_VALUE 
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='wait_timeout';
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:198
SELECT @@wait_timeout = @@global.wait_timeout;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:206
SET @@wait_timeout = 100;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:207
SELECT @@wait_timeout = @@local.wait_timeout;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:208
SELECT @@local.wait_timeout = @@session.wait_timeout;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:215
SET wait_timeout = 1027;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:216
SELECT @@wait_timeout;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:220
SELECT local.wait_timeout;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:223
SELECT session.wait_timeout;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:226
SELECT wait_timeout = @@session.wait_timeout;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:234
SET @@session.wait_timeout = @start_session_value;
--#
-- source: suite/sys_vars/t/wait_timeout_func.test:34
SET @start_time= UNIX_TIMESTAMP();
--#
-- source: suite/sys_vars/t/wait_timeout_func.test:40
SELECT @@session.wait_timeout = @@global.wait_timeout AS 'Expect 1';
--#
-- source: suite/sys_vars/t/wait_timeout_func.test:61
SELECT info FROM information_schema.processlist ORDER BY info;
--#
-- source: suite/sys_vars/t/wait_timeout_func.test:75
SELECT @@session.wait_timeout = @start_value AS 'Expect 1';
--#
-- source: suite/sys_vars/t/warning_count_basic.test:33
SELECT COUNT(@@SESSION.warning_count);
--#
-- source: suite/sys_vars/t/warning_count_basic.test:43
SET @@SESSION.warning_count=1;
--#
-- source: suite/sys_vars/t/warning_count_basic.test:58
SELECT @@SESSION.warning_count = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='warning_count';
--#
-- source: suite/sys_vars/t/warning_count_basic.test:68
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='warning_count';
--#
-- source: suite/sys_vars/t/warning_count_basic.test:79
SELECT @@warning_count = @@SESSION.warning_count;
--#
-- source: suite/sys_vars/t/warning_count_basic.test:89
SELECT COUNT(@@warning_count);
--#
-- source: suite/sys_vars/t/warning_count_basic.test:91
SELECT COUNT(@@local.warning_count);
--#
-- source: suite/sys_vars/t/warning_count_basic.test:97
SELECT COUNT(@@GLOBAL.warning_count);
--#
-- source: suite/sys_vars/t/warning_count_basic.test:101
SELECT COUNT(warning_count);
--#
-- source: suite/sys_vars/t/windowing_use_high_precision_basic.test:2
SET @orig = @@global.windowing_use_high_precision;
--#
-- source: suite/sys_vars/t/windowing_use_high_precision_basic.test:7
SELECT @@global.windowing_use_high_precision;
--#
-- source: suite/sysschema/t/all_sys_objects_exist.test:2
USE sys;
--#
-- source: suite/sysschema/t/all_sys_objects_exist.test:5
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'sys' ORDER BY TABLE_NAME;
--#
-- source: suite/sysschema/t/all_sys_objects_exist.test:8
SELECT ROUTINE_NAME, ROUTINE_TYPE FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_SCHEMA = 'sys' ORDER BY ROUTINE_TYPE, ROUTINE_NAME;
--#
-- source: suite/sysschema/t/all_sys_objects_exist.test:11
SELECT TRIGGER_NAME FROM INFORMATION_SCHEMA.TRIGGERS WHERE TRIGGER_SCHEMA = 'sys' ORDER BY TRIGGER_NAME;
--#
-- source: suite/sysschema/t/all_sys_objects_exist.test:14
SELECT sys_version FROM sys.version;
--#
-- source: suite/sysschema/t/fn_format_path.test:40
SET @mypath := CONCAT(@@global.basedir, 'logs/binlog.000001');
--#
-- source: suite/sysschema/t/fn_format_path.test:45
SET @mypath := CONCAT(@@global.datadir, 'foo/bar.foo');
--#
-- source: suite/sysschema/t/fn_format_path.test:50
SET @mypath := CONCAT(@@global.tmpdir, '/foo/bar.foo');
--#
-- source: suite/sysschema/t/fn_format_path.test:55
SET @mypath := CONCAT(@@global.innodb_data_home_dir, '/foo/bar.ibd');
--#
-- source: suite/sysschema/t/fn_format_path.test:60
SET @mypath := CONCAT(@@global.innodb_log_group_home_dir, '/#innodb_redo/#ib_redo0');
--#
-- source: suite/sysschema/t/fn_format_path.test:65
SET @mypath := CONCAT(@@global.innodb_undo_directory, '/undo0');
--#
-- source: suite/sysschema/t/fn_list_add.test:22
SET @sqlmode := @@sql_mode;
--#
-- source: suite/sysschema/t/fn_list_add.test:31
SET SESSION sql_mode = @sqlmode;
--#
-- source: suite/sysschema/t/fn_list_add.test:32
SET @sqlmode := NULL;
--#
-- source: suite/sysschema/t/fn_list_add.test:35
SET @input := REPEAT('a', 4194304);
--#
-- source: suite/sysschema/t/fn_list_add.test:38
SET @input := NULL;
--#
-- source: suite/sysschema/t/fn_ps_is_account_enabled.test:8
DELETE FROM performance_schema.setup_actors;
--#
-- source: suite/sysschema/t/fn_ps_is_account_enabled.test:10
INSERT INTO performance_schema.setup_actors VALUES
  ('test', 'test', '%', 'YES', 'NO');
--#
-- source: suite/sysschema/t/fn_ps_is_consumer_enabled.test:5
UPDATE performance_schema.setup_consumers SET enabled = 'NO' WHERE name = 'events_stages_history';
--#
-- source: suite/sysschema/t/fn_ps_is_consumer_enabled.test:19
UPDATE performance_schema.setup_consumers SET enabled = 'NO' WHERE name = 'events_stages_current';
--#
-- source: suite/sysschema/t/fn_ps_is_consumer_enabled.test:20
UPDATE performance_schema.setup_consumers SET enabled = 'YES' WHERE name = 'events_stages_history';
--#
-- source: suite/sysschema/t/fn_ps_is_consumer_enabled.test:25
UPDATE performance_schema.setup_consumers SET enabled = 'YES' WHERE name = 'events_stages_current';
--#
-- source: suite/sysschema/t/fn_ps_is_consumer_enabled.test:31
UPDATE performance_schema.setup_consumers SET enabled = 'NO' WHERE name = 'global_instrumentation';
--#
-- source: suite/sysschema/t/fn_ps_thread_trx_info.test:19
CREATE DATABASE trx;
--#
-- source: suite/sysschema/t/fn_ps_thread_trx_info.test:20
CREATE TABLE trx.info (id INT PRIMARY KEY, info VARCHAR(20));
--#
-- source: suite/sysschema/t/fn_ps_thread_trx_info.test:25
SELECT * FROM trx.info;
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:11
CREATE TABLE t1 (t1_id int PRIMARY KEY, t1_val varchar(10));
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:12
CREATE TABLE t2 (t2_id int PRIMARY KEY, t1_id int, t2_val int, INDEX (t1_id));
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:13
CREATE TABLE `is` (t1_id int PRIMARY KEY, t1_val varchar(10));
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:14
CREATE TABLE `ab``c` (t1_id int PRIMARY KEY, t1_val varchar(10));
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:15
CREATE SQL SECURITY INVOKER VIEW myview AS SELECT * FROM t1 NATURAL JOIN t2;
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:18
CALL sys.create_synonym_db('test', 'test1');
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:20
SELECT TABLE_NAME, SECURITY_TYPE FROM information_schema.VIEWS WHERE TABLE_SCHEMA = 'test1' ORDER BY TABLE_NAME;
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:26
CREATE SCHEMA test2;
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:28
CALL sys.create_synonym_db('test', 'test2');
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:30
SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA = 'test2';
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:33
CALL sys.create_synonym_db('test', 'is');
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:35
SELECT TABLE_NAME, SECURITY_TYPE FROM information_schema.VIEWS WHERE TABLE_SCHEMA = 'is' ORDER BY TABLE_NAME;
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:38
CALL sys.create_synonym_db('is', 'i`s');
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:40
SELECT TABLE_NAME, SECURITY_TYPE FROM information_schema.VIEWS WHERE TABLE_SCHEMA = 'i`s' ORDER BY TABLE_NAME;
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:43
DROP SCHEMA test1;
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:44
DROP SCHEMA test2;
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:45
DROP SCHEMA `is`;
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:46
DROP SCHEMA `i``s`;
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:47
DROP VIEW test.myview;
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:50
DROP TABLE `is`;
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:51
DROP TABLE `ab``c`;
--#
-- source: suite/sysschema/t/pr_diagnostics.test:25
CALL sys.diagnostics(4, 2, 'full');
--#
-- source: suite/sysschema/t/pr_diagnostics.test:34
CALL sys.diagnostics(0, 0, 'full');
--#
-- source: suite/sysschema/t/pr_diagnostics.test:36
CALL sys.diagnostics(2, 0, 'full');
--#
-- source: suite/sysschema/t/pr_diagnostics.test:38
CALL sys.diagnostics(1, 2, 'full');
--#
-- source: suite/sysschema/t/pr_execute_prepared_stmt.test:2
SET @sql := "CREATE TABLE test.t1 (i INT)";
--#
-- source: suite/sysschema/t/pr_execute_prepared_stmt.test:7
SET @sql := CONCAT('INSERT INTO test.t1 VALUES (', 1, ')');
--#
-- source: suite/sysschema/t/pr_execute_prepared_stmt.test:12
SET @sql := "DROP TABLE test.t1";
--#
-- source: suite/sysschema/t/pr_execute_prepared_stmt.test:17
SET @sql = NULL;
--#
-- source: suite/sysschema/t/pr_execute_prepared_stmt.test:21
CALL sys.execute_prepared_stmt(NULL);
--#
-- source: suite/sysschema/t/pr_execute_prepared_stmt.test:23
CALL sys.execute_prepared_stmt('foo');
--#
-- source: suite/sysschema/t/pr_ps_setup_reset_to_default.test:11
CALL sys.ps_setup_reset_to_default(TRUE);
--#
-- source: suite/sysschema/t/pr_ps_setup_show_disabled.test:3
INSERT INTO performance_schema.setup_actors
VALUES ('localhost', 'foo', '%', 'YES', 'YES'),
       ('localhost', 'bar', '%', 'NO', 'NO');
--#
-- source: suite/sysschema/t/pr_ps_setup_show_disabled.test:8
UPDATE performance_schema.setup_instruments
   SET ENABLED = 'NO'
 WHERE NAME LIKE 'stage/innodb/%'
       OR NAME LIKE 'statement/com/%'
       OR NAME = 'idle';
--#
-- source: suite/sysschema/t/pr_ps_setup_show_disabled.test:15
UPDATE performance_schema.setup_consumers
   SET ENABLED = 'NO'
 WHERE NAME LIKE '%\_history\_long';
--#
-- source: suite/sysschema/t/pr_ps_setup_show_disabled.test:20
UPDATE performance_schema.threads SET INSTRUMENTED = 'NO' WHERE NAME LIKE 'thread/innodb/srv\_%';
--#
-- source: suite/sysschema/t/pr_ps_setup_show_disabled.test:23
CALL sys.ps_setup_show_disabled(FALSE, FALSE);
--#
-- source: suite/sysschema/t/pr_ps_setup_show_disabled.test:26
CALL sys.ps_setup_show_disabled(TRUE, FALSE);
--#
-- source: suite/sysschema/t/pr_ps_setup_show_disabled.test:29
CALL sys.ps_setup_show_disabled(FALSE, TRUE);
--#
-- source: suite/sysschema/t/pr_ps_setup_show_disabled.test:32
CALL sys.ps_setup_show_disabled(TRUE, TRUE);
--#
-- source: suite/sysschema/t/pr_ps_setup_show_disabled_consumers.test:7
CALL sys.ps_setup_show_disabled_consumers();
--#
-- source: suite/sysschema/t/pr_ps_setup_show_disabled_instruments.test:9
CALL sys.ps_setup_show_disabled_instruments();
--#
-- source: suite/sysschema/t/pr_ps_setup_show_enabled.test:10
UPDATE performance_schema.setup_instruments
   SET ENABLED = 'NO'
 WHERE NAME NOT LIKE 'memory/performance_schema/%'
       AND NAME NOT LIKE 'stage/innodb/%'
       AND NAME NOT LIKE 'statement/com/%'
       AND NAME <> 'idle';
--#
-- source: suite/sysschema/t/pr_ps_setup_show_enabled.test:23
UPDATE performance_schema.threads
   SET INSTRUMENTED = 'NO'
 WHERE NAME LIKE 'thread/innodb/srv\_%'
    OR NAME LIKE 'thread/innodb/trx\_%'
    OR NAME LIKE '%con\_%'
    OR NAME LIKE '%signal_handler%'
    OR NAME LIKE '%thread_timer_notifier';
--#
-- source: suite/sysschema/t/pr_ps_setup_show_enabled.test:32
CALL sys.ps_setup_show_enabled(FALSE, FALSE);
--#
-- source: suite/sysschema/t/pr_ps_setup_show_enabled.test:35
CALL sys.ps_setup_show_enabled(TRUE, FALSE);
--#
-- source: suite/sysschema/t/pr_ps_setup_show_enabled.test:38
CALL sys.ps_setup_show_enabled(FALSE, TRUE);
--#
-- source: suite/sysschema/t/pr_ps_setup_show_enabled.test:41
CALL sys.ps_setup_show_enabled(TRUE, TRUE);
--#
-- source: suite/sysschema/t/pr_ps_setup_show_enabled_consumers.test:7
CALL sys.ps_setup_show_enabled_consumers();
--#
-- source: suite/sysschema/t/pr_ps_setup_show_enabled_instruments.test:12
CALL sys.ps_setup_show_enabled_instruments();
--#
-- source: suite/sysschema/t/pr_ps_trace_statement_digest.test:20
SET @threadid = ps_current_thread_id();
--#
-- source: suite/sysschema/t/pr_ps_trace_statement_digest.test:23
CREATE TABLE t1 (id INT PRIMARY KEY, val int);
--#
-- source: suite/sysschema/t/pr_ps_trace_statement_digest.test:26
INSERT INTO test.t1 VALUES (1, 9);
--#
-- source: suite/sysschema/t/pr_ps_trace_statement_digest.test:39
CREATE SCHEMA test_sys;
--#
-- source: suite/sysschema/t/pr_ps_trace_statement_digest.test:40
use test_sys;
--#
-- source: suite/sysschema/t/pr_ps_trace_statement_digest.test:59
DROP SCHEMA test_sys;
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:5
SELECT user, host FROM mysql.user;
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:10
GRANT SELECT, INSERT, UPDATE ON *.* TO 'test_user'@'localhost';
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:11
GRANT INSERT, UPDATE, DELETE ON test_db.* TO 'test_user'@'localhost';
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:13
SET @old_partial_revokes = @@partial_revokes;
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:17
CALL sys.revoke_schema_privileges_from_all_accounts_except("non_existring_schema", JSON_ARRAY("SELECT", "insert", "Update", "deletE"), JSON_ARRAY("'root'@'localhost'", "'mysql.infoschema'@'LOCALHOST'", "'mysql.session'@'Localhost'", "'mysql.sys'@'locaLHost'"));
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:23
SHOW GRANTS FOR 'test_user'@'localhost';
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:25
SELECT * FROM INFORMATION_SCHEMA.SCHEMA_PRIVILEGES WHERE TABLE_SCHEMA = 'test_db' AND GRANTEE NOT IN ("'root'@'localhost'", "'mysql.infoschema'@'localhost'", "'mysql.session'@'localhost'", "'mysql.sys'@'localhost'") ORDER BY PRIVILEGE_TYPE;
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:27
SELECT grantee, privilege_type FROM INFORMATION_SCHEMA.USER_PRIVILEGES WHERE GRANTEE NOT IN ("'root'@'localhost'", "'mysql.infoschema'@'localhost'", "'mysql.session'@'localhost'", "'mysql.sys'@'localhost'") ORDER BY PRIVILEGE_TYPE;
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:29
SELECT User, Host, User_attributes FROM mysql.user WHERE User = 'test_user';
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:33
CALL sys.revoke_schema_privileges_from_all_accounts_except("test_db", JSON_ARRAY("insert", "Update"), JSON_ARRAY("'root'@'localhost'", "'mysql.infoschema'@'LOCALHOST'", "'mysql.session'@'Localhost'", "'mysql.sys'@'locaLHost'"));
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:46
CALL sys.revoke_schema_privileges_from_all_accounts_except("test_db", JSON_ARRAY("insert", "SELECT"), JSON_ARRAY("'root'@'localhost'", "'mysql.infoschema'@'LOCALHOST'", "'mysql.session'@'Localhost'", "'mysql.sys'@'locaLHost'"));
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:59
CALL sys.revoke_schema_privileges_from_all_accounts_except("test_db", JSON_ARRAY("Update", "deletE"), JSON_ARRAY("'root'@'localhost'", "'mysql.infoschema'@'LOCALHOST'", "'mysql.session'@'Localhost'", "'mysql.sys'@'locaLHost'"));
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:75
SET SESSION sql_mode = 'ANSI_QUOTES';
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:78
GRANT SELECT, INSERT, UPDATE, DELETE ON *.* TO 'test_user'@'localhost';
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:79
GRANT SELECT, INSERT, UPDATE, DELETE ON test_db.* TO 'test_user'@'localhost';
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:83
CALL sys.revoke_schema_privileges_from_all_accounts_except('test_db', JSON_ARRAY('SELECT', 'insert', 'Update', 'deletE'), JSON_ARRAY('''root''@''localhost''', '''mysql.infoschema''@''LOCALHOST''', '''mysql.session''@''Localhost''', '''mysql.sys''@''locaLHost'''));
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:88
SELECT * FROM INFORMATION_SCHEMA.SCHEMA_PRIVILEGES WHERE TABLE_SCHEMA = 'test_db' AND GRANTEE NOT IN ('''root''@''localhost''', '''mysql.infoschema''@''localhost''', '''mysql.session''@''localhost''', '''mysql.sys''@''localhost''') ORDER BY PRIVILEGE_TYPE;
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:90
SELECT grantee, privilege_type FROM INFORMATION_SCHEMA.USER_PRIVILEGES WHERE GRANTEE NOT IN ('''root''@''localhost''', '''mysql.infoschema''@''localhost''', '''mysql.session''@''localhost''', '''mysql.sys''@''localhost''') ORDER BY PRIVILEGE_TYPE;
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:94
SET SESSION sql_mode = @@GLOBAL.sql_mode;
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:26
DROP VIEW IF EXISTS view_digests;
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:45
CALL sys.ps_setup_enable_consumer('events_statements_history_long');
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:46
CALL sys.ps_truncate_all_tables(FALSE);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:54
INSERT INTO t1 VALUES (1, 0);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:61
UPDATE t1 SET val = 1 WHERE id = 1;
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:68
SELECT t1a.* FROM t1 AS t1a LEFT OUTER JOIN (SELECT * FROM t1 AS t1b1 INNER JOIN t1 AS t1b2 USING (id, val)) AS t1b ON t1b.id > t1a.id ORDER BY t1a.val, t1a.id;
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:84
CALL sys.statement_performance_analyzer('create_tmp', 'test.tmp_digests_ini', NULL);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:85
CALL sys.statement_performance_analyzer('snapshot', NULL, NULL);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:86
CALL sys.statement_performance_analyzer('save', 'test.tmp_digests_ini', NULL);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:93
INSERT INTO t1 VALUES (2, 0);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:94
UPDATE t1 SET val = 1 WHERE id = 2;
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:161
SELECT DIGEST, COUNT_STAR FROM performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:167
CALL sys.statement_performance_analyzer('overall', NULL, 'with_runtimes_in_95th_percentile');
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:168
CALL sys.statement_performance_analyzer('delta', 'test.tmp_digests_ini', 'with_runtimes_in_95th_percentile');
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:176
CALL sys.statement_performance_analyzer('overall', NULL, 'analysis');
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:181
CALL sys.statement_performance_analyzer('delta', 'test.tmp_digests_ini', 'analysis');
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:184
CALL sys.statement_performance_analyzer('overall', NULL, 'with_errors_or_warnings');
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:185
CALL sys.statement_performance_analyzer('delta', 'test.tmp_digests_ini', 'with_errors_or_warnings');
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:189
CALL sys.statement_performance_analyzer('overall', NULL, 'with_full_table_scans');
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:192
CALL sys.statement_performance_analyzer('delta', 'test.tmp_digests_ini', 'with_full_table_scans');
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:195
CALL sys.statement_performance_analyzer('overall', NULL, 'with_sorting');
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:197
CALL sys.statement_performance_analyzer('delta', 'test.tmp_digests_ini', 'with_sorting');
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:200
CALL sys.statement_performance_analyzer('overall', NULL, 'with_temp_tables');
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:202
CALL sys.statement_performance_analyzer('delta', 'test.tmp_digests_ini', 'with_temp_tables');
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:221
CALL sys.statement_performance_analyzer('overall', NULL, 'custom');
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:224
CALL sys.statement_performance_analyzer('delta', 'test.tmp_digests_ini', 'custom');
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:241
CALL sys.statement_performance_analyzer('do magic', NULL, NULL);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:246
SET SESSION sql_mode = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:253
CALL sys.statement_performance_analyzer('create_tmp', 'sys.tmp_digests', NULL);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:255
CALL sys.statement_performance_analyzer('create_tmp', 'sys.tmp_digests_delta', NULL);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:257
CALL sys.statement_performance_analyzer('create_tmp', 'tmp_digests', NULL);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:259
CALL sys.statement_performance_analyzer('create_tmp', 'test.tmp_digests', NULL);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:260
CREATE TABLE test.tmp_unsupported LIKE test.tmp_digests_ini;
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:266
CALL sys.statement_performance_analyzer('create_table', 'test.tmp_digests_ini', NULL);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:268
CALL sys.statement_performance_analyzer('create_table', 'test.tmp_unsupported', NULL);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:270
ALTER TABLE test.tmp_unsupported ADD COLUMN myvar int DEFAULT 0;
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:272
CALL sys.statement_performance_analyzer('save', 'test.tmp_unsupported', NULL);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:275
CALL sys.statement_performance_analyzer('snapshot', 'test.new_table', NULL);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:277
CALL sys.statement_performance_analyzer('overall', 'test.new_table', 'analysis');
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:280
CALL sys.statement_performance_analyzer('delta', 'test.new_table', 'analysis');
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:282
CALL sys.statement_performance_analyzer('save', 'test.new_table', NULL);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:285
DELETE FROM sys.sys_config WHERE variable = 'statement_performance_analyzer.view';
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:300
CALL sys.statement_performance_analyzer('cleanup', NULL, NULL);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:315
SET @identifier := REPEAT('a', 65);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:317
CALL sys.statement_performance_analyzer('snapshot', CONCAT(@identifier, '.', @identifier), NULL);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:322
DROP TABLE test.tmp_unsupported;
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:324
DROP VIEW view_digests;
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:325
SET @identifier := NULL;
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:327
SET SESSION sql_mode = @@global.sql_mode;
--#
-- source: suite/sysschema/t/pr_table_exists.test:4
DROP VIEW IF EXISTS v_t1;
--#
-- source: suite/sysschema/t/pr_table_exists.test:9
CREATE view v_t1 AS SELECT * FROM t1;
--#
-- source: suite/sysschema/t/pr_table_exists.test:19
CREATE TEMPORARY TABLE t1 (id INT PRIMARY KEY);
--#
-- source: suite/sysschema/t/pr_table_exists.test:39
DROP VIEW v_t1;
--#
-- source: suite/sysschema/t/sysschema_bug34189183.test:11
CREATE USER 'test'@'localhost' IDENTIFIED BY '';
--#
-- source: suite/sysschema/t/sysschema_bug34189183.test:12
GRANT ALL ON *.* TO 'test'@'localhost';
--#
-- source: suite/sysschema/t/sysschema_bug34189183.test:13
REVOKE SUPER ON *.* FROM 'test'@'localhost';
--#
-- source: suite/sysschema/t/sysschema_bug34189183.test:14
REVOKE SYSTEM_VARIABLES_ADMIN ON *.* FROM 'test'@'localhost';
--#
-- source: suite/sysschema/t/sysschema_bug34189183.test:15
REVOKE SESSION_VARIABLES_ADMIN ON *.* FROM 'test'@'localhost';
--#
-- source: suite/sysschema/t/sysschema_bug34189183.test:38
REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'test'@'localhost';
--#
-- source: suite/sysschema/t/t_sys_config.test:4
DESC sys.sys_config;
--#
-- source: suite/sysschema/t/t_sys_config.test:6
SELECT variable, value, set_by FROM sys.sys_config;
--#
-- source: suite/sysschema/t/t_sys_config.test:9
UPDATE sys.sys_config SET value = 128 WHERE variable = 'statement_truncate_len';
--#
-- source: suite/sysschema/t/t_sys_config.test:14
INSERT INTO sys.sys_config (variable, value) VALUES ('foo', 'bar');
--#
-- source: suite/sysschema/t/v_host_summary.test:6
DESC sys.host_summary;
--#
-- source: suite/sysschema/t/v_host_summary.test:10
SELECT * FROM sys.host_summary;
--#
-- source: suite/sysschema/t/v_host_summary_by_file_io.test:6
DESC sys.host_summary_by_file_io;
--#
-- source: suite/sysschema/t/v_host_summary_by_file_io.test:10
SELECT * FROM sys.host_summary_by_file_io;
--#
-- source: suite/sysschema/t/v_host_summary_by_file_io_type.test:6
DESC sys.host_summary_by_file_io_type;
--#
-- source: suite/sysschema/t/v_host_summary_by_file_io_type.test:10
SELECT * FROM sys.host_summary_by_file_io_type;
--#
-- source: suite/sysschema/t/v_host_summary_by_stages.test:6
DESC sys.host_summary_by_stages;
--#
-- source: suite/sysschema/t/v_host_summary_by_stages.test:10
SELECT * FROM sys.host_summary_by_stages;
--#
-- source: suite/sysschema/t/v_host_summary_by_statement_latency.test:6
DESC sys.host_summary_by_statement_latency;
--#
-- source: suite/sysschema/t/v_host_summary_by_statement_latency.test:10
SELECT * FROM sys.host_summary_by_statement_latency;
--#
-- source: suite/sysschema/t/v_host_summary_by_statement_type.test:6
DESC sys.host_summary_by_statement_type;
--#
-- source: suite/sysschema/t/v_host_summary_by_statement_type.test:10
SELECT * FROM sys.host_summary_by_statement_type;
--#
-- source: suite/sysschema/t/v_innodb_buffer_stats_by_schema.test:6
DESC sys.innodb_buffer_stats_by_schema;
--#
-- source: suite/sysschema/t/v_innodb_buffer_stats_by_schema.test:10
SELECT * FROM sys.innodb_buffer_stats_by_schema;
--#
-- source: suite/sysschema/t/v_innodb_buffer_stats_by_table.test:6
DESC sys.innodb_buffer_stats_by_table;
--#
-- source: suite/sysschema/t/v_innodb_buffer_stats_by_table.test:10
SELECT * FROM sys.innodb_buffer_stats_by_table;
--#
-- source: suite/sysschema/t/v_innodb_lock_waits.test:21
DESC sys.innodb_lock_waits;
--#
-- source: suite/sysschema/t/v_innodb_lock_waits.test:25
SELECT * FROM sys.innodb_lock_waits;
--#
-- source: suite/sysschema/t/v_innodb_lock_waits.test:39
EXPLAIN SELECT * FROM sys.innodb_lock_waits;
--#
-- source: suite/sysschema/t/v_io_by_thread_by_latency.test:6
DESC sys.io_by_thread_by_latency;
--#
-- source: suite/sysschema/t/v_io_by_thread_by_latency.test:10
SELECT * FROM sys.io_by_thread_by_latency;
--#
-- source: suite/sysschema/t/v_io_global_by_file_by_bytes.test:6
DESC sys.io_global_by_file_by_bytes;
--#
-- source: suite/sysschema/t/v_io_global_by_file_by_bytes.test:10
SELECT * FROM sys.io_global_by_file_by_bytes;
--#
-- source: suite/sysschema/t/v_io_global_by_file_by_latency.test:6
DESC sys.io_global_by_file_by_latency;
--#
-- source: suite/sysschema/t/v_io_global_by_file_by_latency.test:10
SELECT * FROM sys.io_global_by_file_by_latency;
--#
-- source: suite/sysschema/t/v_io_global_by_wait_by_bytes.test:6
DESC sys.io_global_by_wait_by_bytes;
--#
-- source: suite/sysschema/t/v_io_global_by_wait_by_bytes.test:10
SELECT * FROM sys.io_global_by_wait_by_bytes;
--#
-- source: suite/sysschema/t/v_io_global_by_wait_by_latency.test:6
DESC sys.io_global_by_wait_by_latency;
--#
-- source: suite/sysschema/t/v_io_global_by_wait_by_latency.test:10
SELECT * FROM sys.io_global_by_wait_by_latency;
--#
-- source: suite/sysschema/t/v_latest_file_io.test:6
DESC sys.latest_file_io;
--#
-- source: suite/sysschema/t/v_latest_file_io.test:10
SELECT * FROM sys.latest_file_io;
--#
-- source: suite/sysschema/t/v_memory_by_host_by_current_bytes.test:6
DESC sys.memory_by_host_by_current_bytes;
--#
-- source: suite/sysschema/t/v_memory_by_host_by_current_bytes.test:10
SELECT * FROM sys.memory_by_host_by_current_bytes;
--#
-- source: suite/sysschema/t/v_memory_by_thread_by_current_bytes.test:6
DESC sys.memory_by_thread_by_current_bytes;
--#
-- source: suite/sysschema/t/v_memory_by_thread_by_current_bytes.test:10
SELECT * FROM sys.memory_by_thread_by_current_bytes;
--#
-- source: suite/sysschema/t/v_memory_by_user_by_current_bytes.test:6
DESC sys.memory_by_user_by_current_bytes;
--#
-- source: suite/sysschema/t/v_memory_by_user_by_current_bytes.test:10
SELECT * FROM sys.memory_by_user_by_current_bytes;
--#
-- source: suite/sysschema/t/v_memory_global_by_current_bytes.test:6
DESC sys.memory_global_by_current_bytes;
--#
-- source: suite/sysschema/t/v_memory_global_by_current_bytes.test:10
SELECT * FROM sys.memory_global_by_current_bytes;
--#
-- source: suite/sysschema/t/v_memory_global_total.test:6
DESC sys.memory_global_total;
--#
-- source: suite/sysschema/t/v_memory_global_total.test:10
SELECT * FROM sys.memory_global_total;
--#
-- source: suite/sysschema/t/v_metrics.test:21
DESC sys.metrics;
--#
-- source: suite/sysschema/t/v_metrics.test:25
SELECT * FROM sys.metrics;
--#
-- source: suite/sysschema/t/v_processlist.test:6
DESC sys.processlist;
--#
-- source: suite/sysschema/t/v_processlist.test:10
SELECT * FROM sys.processlist;
--#
-- source: suite/sysschema/t/v_ps_check_lost_instrumentation.test:6
DESC sys.ps_check_lost_instrumentation;
--#
-- source: suite/sysschema/t/v_ps_check_lost_instrumentation.test:10
SELECT * FROM sys.ps_check_lost_instrumentation;
--#
-- source: suite/sysschema/t/v_schema_index_statistics.test:6
DESC sys.schema_index_statistics;
--#
-- source: suite/sysschema/t/v_schema_index_statistics.test:10
SELECT * FROM sys.schema_index_statistics;
--#
-- source: suite/sysschema/t/v_schema_object_overview.test:9
DESC sys.schema_object_overview;
--#
-- source: suite/sysschema/t/v_schema_object_overview.test:13
SELECT * FROM sys.schema_object_overview;
--#
-- source: suite/sysschema/t/v_schema_redundant_indexes.test:12
DESC sys.schema_redundant_indexes;
--#
-- source: suite/sysschema/t/v_schema_redundant_indexes.test:16
SELECT * FROM sys.schema_redundant_indexes;
--#
-- source: suite/sysschema/t/v_schema_redundant_indexes.test:30
CREATE DATABASE rkey;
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
-- source: suite/sysschema/t/v_schema_redundant_indexes.test:44
DROP DATABASE rkey;
--#
-- source: suite/sysschema/t/v_schema_table_lock_waits.test:6
DESC sys.schema_table_lock_waits;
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
-- source: suite/sysschema/t/v_schema_table_statistics.test:6
DESC sys.schema_table_statistics;
--#
-- source: suite/sysschema/t/v_schema_table_statistics.test:10
SELECT * FROM sys.schema_table_statistics;
--#
-- source: suite/sysschema/t/v_schema_table_statistics_with_buffer.test:6
DESC sys.schema_table_statistics_with_buffer;
--#
-- source: suite/sysschema/t/v_schema_table_statistics_with_buffer.test:10
SELECT * FROM sys.schema_table_statistics_with_buffer;
--#
-- source: suite/sysschema/t/v_schema_tables_with_full_table_scans.test:6
DESC sys.schema_tables_with_full_table_scans;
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
-- source: suite/sysschema/t/v_schema_tables_with_full_table_scans.test:46
CALL sys.ps_truncate_all_tables(false);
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
-- source: suite/sysschema/t/v_schema_unused_indexes.test:6
DESC sys.schema_unused_indexes;
--#
-- source: suite/sysschema/t/v_schema_unused_indexes.test:10
SELECT * FROM sys.schema_unused_indexes;
--#
-- source: suite/sysschema/t/v_session.test:6
DESC sys.session;
--#
-- source: suite/sysschema/t/v_session.test:10
SELECT * FROM sys.session;
--#
-- source: suite/sysschema/t/v_session_ssl_status.test:6
DESC sys.session_ssl_status;
--#
-- source: suite/sysschema/t/v_session_ssl_status.test:10
SELECT * FROM sys.session_ssl_status;
--#
-- source: suite/sysschema/t/v_statement_analysis.test:6
DESC sys.statement_analysis;
--#
-- source: suite/sysschema/t/v_statement_analysis.test:10
SELECT * FROM sys.statement_analysis;
--#
-- source: suite/sysschema/t/v_statements_with_errors_or_warnings.test:6
DESC sys.statements_with_errors_or_warnings;
--#
-- source: suite/sysschema/t/v_statements_with_errors_or_warnings.test:10
SELECT * FROM sys.statements_with_errors_or_warnings;
--#
-- source: suite/sysschema/t/v_statements_with_full_table_scans.test:12
DESC sys.statements_with_full_table_scans;
--#
-- source: suite/sysschema/t/v_statements_with_full_table_scans.test:16
SELECT * FROM sys.statements_with_full_table_scans;
--#
-- source: suite/sysschema/t/v_statements_with_full_table_scans.test:29
CREATE DATABASE v_statements_with_full_table_scans;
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
-- source: suite/sysschema/t/v_statements_with_full_table_scans.test:86
DROP DATABASE v_statements_with_full_table_scans;
--#
-- source: suite/sysschema/t/v_statements_with_runtimes_in_95th_percentile.test:6
DESC sys.statements_with_runtimes_in_95th_percentile;
--#
-- source: suite/sysschema/t/v_statements_with_runtimes_in_95th_percentile.test:10
SELECT * FROM sys.statements_with_runtimes_in_95th_percentile;
--#
-- source: suite/sysschema/t/v_statements_with_sorting.test:6
DESC sys.statements_with_sorting;
--#
-- source: suite/sysschema/t/v_statements_with_sorting.test:10
SELECT * FROM sys.statements_with_sorting;
--#
-- source: suite/sysschema/t/v_statements_with_temp_tables.test:6
DESC sys.statements_with_temp_tables;
--#
-- source: suite/sysschema/t/v_statements_with_temp_tables.test:10
SELECT * FROM sys.statements_with_temp_tables;
--#
-- source: suite/sysschema/t/v_user_summary.test:6
DESC sys.user_summary;
--#
-- source: suite/sysschema/t/v_user_summary.test:10
SELECT * FROM sys.user_summary;
--#
-- source: suite/sysschema/t/v_user_summary_by_file_io.test:6
DESC sys.user_summary_by_file_io;
--#
-- source: suite/sysschema/t/v_user_summary_by_file_io.test:10
SELECT * FROM sys.user_summary_by_file_io;
--#
-- source: suite/sysschema/t/v_user_summary_by_file_io_type.test:6
DESC sys.user_summary_by_file_io_type;
--#
-- source: suite/sysschema/t/v_user_summary_by_file_io_type.test:10
SELECT * FROM sys.user_summary_by_file_io_type;
--#
-- source: suite/sysschema/t/v_user_summary_by_stages.test:6
DESC sys.user_summary_by_stages;
--#
-- source: suite/sysschema/t/v_user_summary_by_stages.test:10
SELECT * FROM sys.user_summary_by_stages;
--#
-- source: suite/sysschema/t/v_user_summary_by_statement_latency.test:6
DESC sys.user_summary_by_statement_latency;
--#
-- source: suite/sysschema/t/v_user_summary_by_statement_latency.test:10
SELECT * FROM sys.user_summary_by_statement_latency;
--#
-- source: suite/sysschema/t/v_user_summary_by_statement_type.test:6
DESC sys.user_summary_by_statement_type;
--#
-- source: suite/sysschema/t/v_user_summary_by_statement_type.test:10
SELECT * FROM sys.user_summary_by_statement_type;
--#
-- source: suite/sysschema/t/v_wait_classes_global_by_avg_latency.test:6
DESC sys.wait_classes_global_by_avg_latency;
--#
-- source: suite/sysschema/t/v_wait_classes_global_by_avg_latency.test:10
SELECT * FROM sys.wait_classes_global_by_avg_latency;
--#
-- source: suite/sysschema/t/v_wait_classes_global_by_latency.test:6
DESC sys.wait_classes_global_by_latency;
--#
-- source: suite/sysschema/t/v_wait_classes_global_by_latency.test:10
SELECT * FROM sys.wait_classes_global_by_latency;
--#
-- source: suite/sysschema/t/v_waits_by_host_by_latency.test:6
DESC sys.waits_by_host_by_latency;
--#
-- source: suite/sysschema/t/v_waits_by_host_by_latency.test:10
SELECT * FROM sys.waits_by_host_by_latency;
--#
-- source: suite/sysschema/t/v_waits_by_user_by_latency.test:6
DESC sys.waits_by_user_by_latency;
--#
-- source: suite/sysschema/t/v_waits_by_user_by_latency.test:10
SELECT * FROM sys.waits_by_user_by_latency;
--#
-- source: suite/sysschema/t/v_waits_global_by_latency.test:6
DESC sys.waits_global_by_latency;
--#
-- source: suite/sysschema/t/v_waits_global_by_latency.test:10
SELECT * FROM sys.waits_global_by_latency;
--#
-- source: suite/sysschema/t/version_functions.test:26
SELECT @my_version = SUBSTRING(VERSION(), 1, CHAR_LENGTH(@my_version));
--#
-- source: suite/test_service_sql_api/t/test_100_sessions_in_thd.test:8
SHOW VARIABLES LIKE '%test_session%';
--#
-- source: suite/test_service_sql_api/t/test_session_attach.test:12
SONAME '$TEST_SESSION_ATTACH';
--#
-- source: suite/test_service_sql_api/t/test_session_attach.test:17
select execute_test();
--#
-- source: suite/test_service_sql_api/t/test_session_attach.test:22
DROP FUNCTION execute_test;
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
-- source: suite/test_service_sql_api/t/test_sql_cmds_1.test:3
call mtr.add_suppression("This is a warning from test plugin");
--#
-- source: suite/test_service_sql_api/t/test_sql_cmds_1.test:4
call mtr.add_suppression("This is an error from test plugin");
--#
-- source: suite/test_service_sql_api/t/test_sql_cmds_1.test:8
CREATE DATABASE mydb;
--#
-- source: suite/test_service_sql_api/t/test_sql_cmds_1.test:24
DROP DATABASE mydb;
--#
-- source: suite/test_service_sql_api/t/test_sql_commit.test:6
CREATE TABLE t1(c1 INT NOT NULL, c2 INT, PRIMARY KEY(c1));
--#
-- source: suite/test_service_sql_api/t/test_sql_commit.test:7
INSERT INTO t1 VALUES (1,1), (2,2), (3,1), (4,2), (5,1), (6,2), (7,3);
--#
-- source: suite/test_service_sql_api/t/test_sql_errors.test:2
call mtr.add_suppression(".*test_sql_errors.*");
--#
-- source: suite/test_service_sql_api/t/test_sql_errors.test:3
call mtr.add_suppression(".*Killing thread.*");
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
-- source: suite/test_service_sql_api/t/test_sql_lock.test:31
SHOW OPEN TABLES FROM test LIKE 't1';
--#
-- source: suite/test_service_sql_api/t/test_sql_lock.test:32
SHOW OPEN TABLES FROM test LIKE 't2';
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
-- source: suite/test_service_sql_api/t/test_sql_sqlmode.test:1
SET @sql_mode_global = @@global.sql_mode;
--#
-- source: suite/test_service_sql_api/t/test_sql_sqlmode.test:2
SET @sql_mode_session = @@session.sql_mode;
--#
-- source: suite/test_service_sql_api/t/test_sql_sqlmode.test:4
CREATE TABLE t1(a varchar(20) not null, b varchar(20));
--#
-- source: suite/test_service_sql_api/t/test_sql_sqlmode.test:5
CREATE TABLE t2(a varchar(20) null, b varchar(20));
--#
-- source: suite/test_service_sql_api/t/test_sql_sqlmode.test:43
SET @@session.sql_mode = @@global.sql_mode;
--#
-- source: suite/test_service_sql_api/t/test_sql_sqlmode.test:47
SELECT CAST(0 AS UNSIGNED) - 1;
--#
-- source: suite/test_service_sql_api/t/test_sql_sqlmode.test:58
SET @@session.sql_mode = @sql_mode_session;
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
-- source: suite/test_service_sql_api/t/test_sql_views_triggers.test:16
CREATE TRIGGER trig AFTER UPDATE ON t1 FOR EACH ROW INSERT INTO t2 VALUES (1, 'aaa');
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
-- source: suite/test_service_sql_api/t/test_x_sessions_deinit.test:2
call mtr.add_suppression("Closed forcefully .* session.* left opened by plugin test_x_sessions_deinit");
--#
-- source: suite/test_service_sql_api/t/test_x_sessions_init.test:13
SHOW VARIABLES LIKE '%test_x_session%';
--#
-- source: suite/test_services/t/test_event_tracking_bugs.test:5
CALL mtr.add_suppression('An event of type .* is missing extra data and cannot be processed by the server.s component plugin bridge');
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
-- source: suite/test_services/t/test_execute_prepared_statement.test:6
CREATE DATABASE mle_db;
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:7
USE mle_db;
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
-- source: suite/test_services/t/test_execute_prepared_statement.test:32
SET DEBUG='+d,skip_statement_execution_within_UDF_check';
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
-- source: suite/test_services/t/test_execute_prepared_statement.test:45
SET SESSION DEBUG = '+d,second_prepare';
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:46
SELECT test_execute_prepared_statement("SELECT * FROM mle_db.my_table WHERE col_d = ?", 12);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:47
SET SESSION DEBUG = '-d,second_prepare';
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:49
SET SESSION DEBUG = '+d,second_execute_direct';
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:51
SET SESSION DEBUG = '-d,second_execute_direct';
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:54
SELECT test_execute_prepared_statement("SELECT * FROM mle_db.my_table WHERE col_b = ?", 12);
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:55
SELECT test_execute_prepared_statement("SELECT * FROM mle_db.my_table WHERE col_c = ?", "12");
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:58
SET SESSION DEBUG = '+d,second_bind';
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:60
SET SESSION DEBUG = '-d,second_bind';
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
-- source: suite/test_services/t/test_execute_prepared_statement.test:73
SET SESSION DEBUG = '+d,parameter_set';
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:76
SET SESSION DEBUG = '-d,parameter_set';
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:78
SET SESSION DEBUG = '+d,parameter_get';
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:81
SET SESSION DEBUG = '-d,parameter_get';
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:84
SET SESSION DEBUG = '+d,attribute_set_after_prepare';
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:88
SET SESSION DEBUG = '-d,attribute_set_after_prepare';
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:90
SET SESSION DEBUG = '+d,attribute_get_after_prepare';
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:94
SET SESSION DEBUG = '-d,attribute_get_after_prepare';
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:96
SET SESSION DEBUG = '+d,attribute_set_after_execute';
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:100
SET SESSION DEBUG = '-d,attribute_set_after_execute';
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:102
SET SESSION DEBUG = '+d,attribute_get';
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:106
SET SESSION DEBUG = '-d,attribute_get';
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:108
SET SESSION DEBUG = '+d,code_coverage';
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:111
SET SESSION DEBUG = '-d,code_coverage';
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:113
DROP TABLE my_table;
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:114
DROP DATABASE mle_db;
--#
-- source: suite/test_services/t/test_execute_prepared_statement.test:116
SET DEBUG='-d,skip_statement_execution_within_UDF_check';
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
-- source: suite/test_services/t/test_mysql_system_variable_update.test:7
call mtr.add_suppression("Setting session values for system variables only makes sense in a user session");
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:27
SET @orig_connection_memory_limit = @@GLOBAL.connection_memory_limit;
--#
-- source: suite/test_services/t/test_mysql_system_variable_update.test:28
SET @orig_lc_messages = @@GLOBAL.lc_messages;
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
-- source: suite/test_services/t/test_mysql_system_variable_update.test:220
SET @@session.connection_memory_limit=55555555;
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
-- source: suite/test_services/t/test_mysql_system_variable_update.test:435
SET @@session.connection_memory_limit=9999999;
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
-- source: suite/test_services/t/test_services.test:12
SET @orig_log_error_verbosity= @@global.log_error_verbosity;
--#
-- source: suite/test_services/t/test_services.test:19
SHOW VARIABLES LIKE 'test_service%';
--#
-- source: suite/test_services/t/test_services.test:22
SHOW STATUS LIKE 'test_services_status';
--#
-- source: suite/test_services/t/test_services_plugin_registry.test:1
call mtr.add_suppression("unknown handle");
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
-- source: suite/test_services/t/test_table_access.test:13
CREATE SCHEMA shop;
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
-- source: suite/test_services/t/test_table_access.test:80
ALTER TABLE `shop`.`order` ADD INDEX index_date_created(DATE_CREATED);
--#
-- source: suite/test_services/t/test_table_access.test:82
SELECT TABLE_SCHEMA, TABLE_NAME, INDEX_NAME, SEQ_IN_INDEX, COLUMN_NAME, IS_VISIBLE
  FROM INFORMATION_SCHEMA.STATISTICS
  WHERE TABLE_SCHEMA = 'shop'
  ORDER BY TABLE_SCHEMA, TABLE_NAME, INDEX_NAME, SEQ_IN_INDEX;
--#
-- source: suite/test_services/t/test_table_access.test:87
SHOW CREATE TABLE `shop`.`order`;
--#
-- source: suite/test_services/t/test_table_access.test:91
ALTER TABLE `shop`.`order` ADD KEY(ORDER_ID);
--#
-- source: suite/test_services/t/test_table_access.test:100
ALTER TABLE `shop`.`order` DROP KEY ORDER_ID;
--#
-- source: suite/test_services/t/test_table_access.test:101
ALTER TABLE `shop`.`order` ADD PRIMARY KEY(ORDER_ID);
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
-- source: suite/test_services/t/test_table_access.test:119
ALTER TABLE `shop`.`order_line` ADD PRIMARY KEY(ORDER_ID, LINE_NUM);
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
-- source: suite/test_services/t/test_table_access.test:159
ALTER TABLE `shop`.`warehouse` ADD INDEX some_index(DESCRIPTION);
--#
-- source: suite/test_services/t/test_table_access.test:163
ALTER TABLE `shop`.`warehouse` ADD INDEX `SHELVES`(SHELVE_NUMBER);
--#
-- source: suite/test_services/t/test_table_access.test:167
ALTER TABLE `shop`.`warehouse` DROP INDEX `SHELVES`;
--#
-- source: suite/test_services/t/test_table_access.test:168
ALTER TABLE `shop`.`warehouse` ADD INDEX `SHELVES`(
  SHELVE_NUMBER, ALLEY_NUMBER, FLOOR_NUMBER, BUILDING_ID);
--#
-- source: suite/test_services/t/test_table_access.test:174
ALTER TABLE `shop`.`warehouse` ADD INDEX `SHELVES`(
  BUILDING_ID, ALLEY_NUMBER, FLOOR_NUMBER, SHELVE_NUMBER);
--#
-- source: suite/test_services/t/test_table_access.test:180
ALTER TABLE `shop`.`warehouse` ADD INDEX `SHELVES`(
  BUILDING_ID, FLOOR_NUMBER, ALLEY_NUMBER, SHELVE_NUMBER, DESCRIPTION);
--#
-- source: suite/test_services/t/test_table_access.test:186
ALTER TABLE `shop`.`warehouse` ADD INDEX `SHELVES`(
  BUILDING_ID, FLOOR_NUMBER, ALLEY_NUMBER, SHELVE_NUMBER);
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
-- source: suite/test_services/t/test_table_access.test:255
DROP SCHEMA shop;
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
-- source: suite/thread_pool/t/thread_pool_algorithm_basic.test:25
SET @default_val =   1;
--#
-- source: suite/thread_pool/t/thread_pool_algorithm_basic.test:27
SET @some_val    =   0;
--#
-- source: suite/thread_pool/t/thread_pool_algorithm_basic.test:28
SELECT @some_val <> @default_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_algorithm_basic.test:29
CREATE USER low_priv@localhost;
--#
-- source: suite/thread_pool/t/thread_pool_algorithm_basic.test:30
GRANT USAGE ON test.* TO low_priv@localhost;
--#
-- source: suite/thread_pool/t/thread_pool_algorithm_basic.test:41
SELECT @@GLOBAL.thread_pool_algorithm = @default_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_algorithm_basic.test:44
SELECT @@SESSION.thread_pool_algorithm = @default_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_algorithm_basic.test:50
DROP USER low_priv@localhost;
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
-- source: suite/thread_pool/t/thread_pool_algorithm_wrong_max.test:9
SET SESSION thread_pool_algorithm = 2;
--#
-- source: suite/thread_pool/t/thread_pool_algorithm_wrong_min.test:9
SET SESSION thread_pool_algorithm = -1;
--#
-- source: suite/thread_pool/t/thread_pool_auth_fail_max_connect_threads.test:29
CREATE USER tp_user1@localhost IDENTIFIED BY 'pass1';
--#
-- source: suite/thread_pool/t/thread_pool_auth_fail_max_connect_threads.test:30
GRANT SELECT ON *.* TO tp_user1@localhost;
--#
-- source: suite/thread_pool/t/thread_pool_auth_fail_max_connect_threads.test:92
DROP USER tp_user1@localhost;
--#
-- source: suite/thread_pool/t/thread_pool_basic.test:5
SELECT PLUGIN_NAME, PLUGIN_TYPE, PLUGIN_STATUS
FROM INFORMATION_SCHEMA.PLUGINS
WHERE PLUGIN_NAME = 'THREAD_POOL';
--#
-- source: suite/thread_pool/t/thread_pool_connection_abort_stats.test:30
SHOW GLOBAL STATUS LIKE "Aborted_clients";
--#
-- source: suite/thread_pool/t/thread_pool_connection_handler.test:12
SHOW GLOBAL STATUS LIKE 'Threads_connected';
--#
-- source: suite/thread_pool/t/thread_pool_connection_handler.test:67
SHOW VARIABLES like 'DEBUG';
--#
-- source: suite/thread_pool/t/thread_pool_connection_handler.test:68
call mtr.add_suppression("Failed to allocate thd");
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
-- source: suite/thread_pool/t/thread_pool_connection_report.test:52
GRANT SERVICE_CONNECTION_ADMIN ON *.* TO u1;
--#
-- source: suite/thread_pool/t/thread_pool_connection_report.test:56
GRANT TP_CONNECTION_ADMIN ON *.* TO root@localhost;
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
-- source: suite/thread_pool/t/thread_pool_connection_report.test:203
REVOKE TP_CONNECTION_ADMIN ON *.* FROM root@localhost;
--#
-- source: suite/thread_pool/t/thread_pool_dedicated_listeners_wrong_max.test:9
SET SESSION thread_pool_dedicated_listeners = 0;
--#
-- source: suite/thread_pool/t/thread_pool_dedicated_listeners_wrong_min.test:9
SET SESSION thread_pool_dedicated_listeners = -1;
--#
-- source: suite/thread_pool/t/thread_pool_disconnect_sigalrm.test:17
SELECT TP_GROUP_ID, CONNECT_THREAD_COUNT FROM
performance_schema.tp_thread_group_state WHERE TP_GROUP_ID = 0;
--#
-- source: suite/thread_pool/t/thread_pool_error_log_throttling.test:7
CALL mtr.add_suppression("Thread pool failed to allocate.*");
--#
-- source: suite/thread_pool/t/thread_pool_error_log_throttling.test:8
CALL mtr.add_suppression("socketpair\\(\\) failed with errno.*");
--#
-- source: suite/thread_pool/t/thread_pool_error_log_throttling.test:9
CALL mtr.add_suppression("tp_client_low_level_init\\(\\) failed");
--#
-- source: suite/thread_pool/t/thread_pool_error_log_throttling.test:10
CALL mtr.add_suppression("tp_client_low_level_arm\\(\\) failed.*");
--#
-- source: suite/thread_pool/t/thread_pool_error_log_throttling.test:11
CALL mtr.add_suppression("Can't create pool thread.*");
--#
-- source: suite/thread_pool/t/thread_pool_error_log_throttling.test:12
CALL mtr.add_suppression("tp_client_low_level_init\\(\\) for wait context failed to allocate memory");
--#
-- source: suite/thread_pool/t/thread_pool_error_log_throttling.test:13
CALL mtr.add_suppression("epoll_create\\(\\) failed with.*");
--#
-- source: suite/thread_pool/t/thread_pool_error_log_throttling.test:14
CALL mtr.add_suppression("Thread pool epoll_wait\\(\\) error.*");
--#
-- source: suite/thread_pool/t/thread_pool_error_log_throttling.test:15
CALL mtr.add_suppression("Thread pool poll_wait\\(\\) error.*");
--#
-- source: suite/thread_pool/t/thread_pool_error_log_throttling.test:16
CALL mtr.add_suppression("Out of memory; check if mysqld or some other process uses all available memory");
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
-- source: suite/thread_pool/t/thread_pool_func1.test:80
SET @group_id_old = @group_id;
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
-- source: suite/thread_pool/t/thread_pool_func3b.test:9
CALL mtr.add_suppression("thread_pool_query_threads_per_group.1. is not recommended when used with HIGH_CONCURRENCY_ALGORITHM");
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
-- source: suite/thread_pool/t/thread_pool_func4.test:135
SET @@SESSION.lock_wait_timeout = 10;
--#
-- source: suite/thread_pool/t/thread_pool_func4.test:138
LOCK TABLES mysqltest.to_lock WRITE;
--#
-- source: suite/thread_pool/t/thread_pool_func4.test:142
INSERT INTO mysqltest.to_lock VALUES(1);
--#
-- source: suite/thread_pool/t/thread_pool_func4.test:145
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info  = "INSERT INTO mysqltest.to_lock VALUES(1)";
--#
-- source: suite/thread_pool/t/thread_pool_func4.test:253
SET @first_high_priority_connection = 1, @second_high_priority_connection = 0;
--#
-- source: suite/thread_pool/t/thread_pool_func4.test:254
SET @first_size =               'small', @second_size =               'small';
--#
-- source: suite/thread_pool/t/thread_pool_func4.test:255
SET @first_transaction =              0, @second_transaction =              0;
--#
-- source: suite/thread_pool/t/thread_pool_func4.test:256
SET @first_prepared =                 0, @second_prepared =                 0;
--#
-- source: suite/thread_pool/t/thread_pool_func5.test:37
SELECT CONNECTIONS_STARTED INTO @connection_started_0
FROM performance_schema.tp_thread_group_stats WHERE TP_GROUP_ID = 0;
--#
-- source: suite/thread_pool/t/thread_pool_func6.test:19
GRANT USAGE ON test.* TO mysqltest_u1@localhost;
--#
-- source: suite/thread_pool/t/thread_pool_func6.test:25
SELECT CAST(@@global.max_connections AS SIGNED INTEGER) - COUNT(*)
FROM information_schema.processlist;
--#
-- source: suite/thread_pool/t/thread_pool_high_priority_connection_sys_var.test:8
SELECT @@GLOBAL.thread_pool_high_priority_connection;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:30
SET @default_val =                    0;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:32
SET @min_val     =                    0;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:33
SET @max_val     =                    1;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:34
SET @some_val    =                    1;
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
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:68
SET @initial_val = @@GLOBAL.thread_pool_high_priority_connection;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:74
SELECT @@GLOBAL.thread_pool_high_priority_connection  = @some_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:84
SET @@SESSION.thread_pool_high_priority_connection = @some_val;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:88
SELECT @@SESSION.thread_pool_high_priority_connection = @some_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:94
SET @@thread_pool_high_priority_connection = @default_val;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:114
SELECT @@GLOBAL.thread_pool_high_priority_connection = @@SESSION.thread_pool_high_priority_connection
AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:125
SET @@thread_pool_high_priority_connection = @min_val;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:126
SELECT @@thread_pool_high_priority_connection = @min_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:127
SET @@thread_pool_high_priority_connection = @max_val;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:128
SELECT @@thread_pool_high_priority_connection = @max_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:130
SET @@thread_pool_high_priority_connection = TRUE;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:131
SELECT @@thread_pool_high_priority_connection = 1 AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:132
SET @@thread_pool_high_priority_connection = FALSE;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:133
SELECT @@thread_pool_high_priority_connection = 0 AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:135
SET @@thread_pool_high_priority_connection = 0;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:143
SET @@thread_pool_high_priority_connection = @some_val;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:146
SET @@thread_pool_high_priority_connection = @max_val + 1;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:147
SELECT @@thread_pool_high_priority_connection = @some_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:149
SET @@thread_pool_high_priority_connection = @min_val - 1;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:152
SET @@thread_pool_high_priority_connection = -1;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:156
SET @@thread_pool_high_priority_connection = 0.1;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:159
SET @@thread_pool_high_priority_connection = 10E-1;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:163
SET @@SESSION.thread_pool_high_priority_connection = ON;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:166
SET @@SESSION.thread_pool_high_priority_connection = OFF;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:169
SET @@thread_pool_high_priority_connection = TRUEX;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:171
SET @@thread_pool_high_priority_connection = XTRUE;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:173
SET @@thread_pool_high_priority_connection = FALSEX;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:175
SET @@thread_pool_high_priority_connection = XFALSE;
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:177
SET @@thread_pool_high_priority_connection = ' ';
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:179
SET @@thread_pool_high_priority_connection = " ";
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:181
SET @@thread_pool_high_priority_connection = '1.1';
--#
-- source: suite/thread_pool/t/thread_pool_hpc_basic.test:184
SET @@thread_pool_high_priority_connection = NULL;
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
-- source: suite/thread_pool/t/thread_pool_i_s.test:26
SET @saved_deprecated_i_s_usage_count = (SELECT VARIABLE_VALUE
FROM performance_schema.global_status WHERE VARIABLE_NAME = 'Deprecated_thread_pool_i_s_usage_count');
--#
-- source: suite/thread_pool/t/thread_pool_i_s.test:29
SET @admin_thread_groups = 1;
--#
-- source: suite/thread_pool/t/thread_pool_i_s.test:34
SELECT PLUGIN_NAME, PLUGIN_STATUS, PLUGIN_TYPE, PLUGIN_LIBRARY,
       PLUGIN_AUTHOR, PLUGIN_LICENSE
FROM INFORMATION_SCHEMA.PLUGINS
WHERE PLUGIN_NAME IN
      ('thread_pool','TP_THREAD_STATE','TP_THREAD_GROUP_STATE','TP_THREAD_GROUP_STATS');
--#
-- source: suite/thread_pool/t/thread_pool_i_s.test:41
SHOW CREATE TABLE information_schema.TP_THREAD_GROUP_STATS;
--#
-- source: suite/thread_pool/t/thread_pool_i_s.test:42
SHOW CREATE TABLE information_schema.TP_THREAD_GROUP_STATE;
--#
-- source: suite/thread_pool/t/thread_pool_i_s.test:43
SHOW CREATE TABLE information_schema.TP_THREAD_STATE;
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
-- source: suite/thread_pool/t/thread_pool_i_s.test:106
CREATE USER low_privilege@localhost;
--#
-- source: suite/thread_pool/t/thread_pool_i_s.test:107
GRANT USAGE ON test.* TO low_privilege@localhost;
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
-- source: suite/thread_pool/t/thread_pool_i_s.test:151
DROP USER low_privilege@localhost;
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
-- source: suite/thread_pool/t/thread_pool_kill_case1.test:92
SET SESSION debug="+d,info,enter,exit,error,query,make_query_very_long";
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
-- source: suite/thread_pool/t/thread_pool_kill_case1.test:247
SET SESSION debug="+d,enter,info,query,exit,error";
--#
-- source: suite/thread_pool/t/thread_pool_kill_case1.test:268
SELECT * FROM information_schema.processlist WHERE id = @kill_target_id;
--#
-- source: suite/thread_pool/t/thread_pool_kill_case2.test:51
SET SESSION debug="+d,info,enter,error,exit,query,thd_pool_post_kill_notification_hang";
--#
-- source: suite/thread_pool/t/thread_pool_kill_case2.test:55
SET SESSION DEBUG="+d,info,enter,error,exit,query,wait_begin_waiter_thread";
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
-- source: suite/thread_pool/t/thread_pool_kill_case3.test:58
SET SESSION debug="+d,info,enter,exit,error,query,wait_begin_waiter_thread";
--#
-- source: suite/thread_pool/t/thread_pool_kill_case4.test:10
SET @initial_debug_sync = @@DEBUG_SYNC;
--#
-- source: suite/thread_pool/t/thread_pool_kill_case4.test:50
SET DEBUG_SYNC='before_handle_failed_connection SIGNAL kill_before_check EXECUTE 3';
--#
-- source: suite/thread_pool/t/thread_pool_kill_case4.test:53
SET DEBUG_SYNC='after_deactivate WAIT_FOR kill_before_check EXECUTE 3';
--#
-- source: suite/thread_pool/t/thread_pool_kill_case4.test:68
SELECT * FROM information_schema.processlist WHERE id = @kill_target_id_1;
--#
-- source: suite/thread_pool/t/thread_pool_kill_case4.test:103
SET DEBUG_SYNC='handled_failed_connection_before_close SIGNAL kill_after_check EXECUTE 3';
--#
-- source: suite/thread_pool/t/thread_pool_kill_case4.test:106
SET DEBUG_SYNC='after_deactivate WAIT_FOR kill_after_check EXECUTE 3';
--#
-- source: suite/thread_pool/t/thread_pool_kill_case4.test:122
SELECT * FROM information_schema.processlist WHERE id = @kill_target_id_2;
--#
-- source: suite/thread_pool/t/thread_pool_kill_case4.test:157
SELECT @@DEBUG_SYNC, @initial_debug_sync;
--#
-- source: suite/thread_pool/t/thread_pool_kill_case5.test:32
SET SESSION debug="+d,info,enter,sleep_after_connection_killed";
--#
-- source: suite/thread_pool/t/thread_pool_kill_case5.test:35
SET DEBUG_SYNC='sleep_after_cleanup_started WAIT_FOR kill_flag EXECUTE 3';
--#
-- source: suite/thread_pool/t/thread_pool_kill_case5.test:36
SET DEBUG_SYNC='handle_failed_connection_cleanup_started SIGNAL kill_flag EXECUTE 3';
--#
-- source: suite/thread_pool/t/thread_pool_kill_coverage.test:37
SET @save_lock_wait_timeout = @@global.lock_wait_timeout;
--#
-- source: suite/thread_pool/t/thread_pool_kill_coverage.test:39
SET @@SESSION.thread_pool_high_priority_connection = 1;
--#
-- source: suite/thread_pool/t/thread_pool_kill_coverage.test:50
CREATE TABLE t1 (col1 BIGINT) ENGINE = MEMORY;
--#
-- source: suite/thread_pool/t/thread_pool_kill_coverage.test:63
CREATE TEMPORARY TABLE my_tp_thread_group_stats LIKE performance_schema.tp_thread_group_stats;
--#
-- source: suite/thread_pool/t/thread_pool_kill_coverage.test:64
ALTER TABLE my_tp_thread_group_stats ENGINE = MEMORY;
--#
-- source: suite/thread_pool/t/thread_pool_kill_coverage.test:66
CREATE TEMPORARY TABLE my_tp_thread_group_state LIKE performance_schema.tp_thread_group_state;
--#
-- source: suite/thread_pool/t/thread_pool_kill_coverage.test:67
ALTER TABLE my_tp_thread_group_state ENGINE = MEMORY;
--#
-- source: suite/thread_pool/t/thread_pool_kill_coverage.test:69
CREATE TEMPORARY TABLE my_tp_thread_state        LIKE performance_schema.tp_thread_state;
--#
-- source: suite/thread_pool/t/thread_pool_kill_coverage.test:70
ALTER TABLE my_tp_thread_state       ENGINE = MEMORY;
--#
-- source: suite/thread_pool/t/thread_pool_kill_mtl.test:4
CALL mtr.add_suppression("The default or user configured value thread_pool_query_threads_per_group.2. exceeds transaction threads limit per group .1.");
--#
-- source: suite/thread_pool/t/thread_pool_kill_mtl.test:31
SELECT * FROM performance_schema.processlist WHERE ID = @victim_id;
--#
-- source: suite/thread_pool/t/thread_pool_longrun_trx_limit_wrong_max.test:9
SET SESSION thread_pool_longrun_trx_limit = 86400001;
--#
-- source: suite/thread_pool/t/thread_pool_longrun_trx_limit_wrong_min.test:9
SET SESSION thread_pool_longrun_trx_limit = 9;
--#
-- source: suite/thread_pool/t/thread_pool_max_active_query_threads.test:9
SET @old_active_query_threads = @@global.thread_pool_max_active_query_threads;
--#
-- source: suite/thread_pool/t/thread_pool_max_active_query_threads.test:11
SELECT @@global.thread_pool_max_active_query_threads;
--#
-- source: suite/thread_pool/t/thread_pool_max_active_query_threads_wrong_max.test:9
SET SESSION thread_pool_max_active_query_threads = 513;
--#
-- source: suite/thread_pool/t/thread_pool_max_active_query_threads_wrong_min.test:9
SET SESSION thread_pool_max_active_query_threads = -1;
--#
-- source: suite/thread_pool/t/thread_pool_max_trxn_limit.test:7
SELECT @@global.thread_pool_max_transactions_limit;
--#
-- source: suite/thread_pool/t/thread_pool_max_trxn_limit.test:12
SHOW STATUS LIKE 'Thread_pool_query_threads';
--#
-- source: suite/thread_pool/t/thread_pool_max_trxn_limit.test:40
GRANT CONNECTION_ADMIN ON *.* TO u1;
--#
-- source: suite/thread_pool/t/thread_pool_max_trxn_limit.test:57
SHOW VARIABLES LIKE 'thread_pool_max_transactions_limit';
--#
-- source: suite/thread_pool/t/thread_pool_max_trxn_limit.test:77
SELECT COUNT(*) AS EXPECT_0 FROM performance_schema.error_log WHERE ERROR_CODE = 'MY-013140';
--#
-- source: suite/thread_pool/t/thread_pool_max_trxn_limit_bypass.test:18
SET @prev_txn_limit = @@global.thread_pool_max_transactions_limit;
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
-- source: suite/thread_pool/t/thread_pool_max_trxn_limit_bypass.test:88
GRANT SELECT ON performance_schema.* TO u1;
--#
-- source: suite/thread_pool/t/thread_pool_max_trxn_limit_bypass.test:97
INSERT INTO t1 VALUES (100),(200),(300);
--#
-- source: suite/thread_pool/t/thread_pool_mtl_override.test:12
SHOW VARIABLES LIKE 'thread_pool_size';
--#
-- source: suite/thread_pool/t/thread_pool_mtl_override.test:13
SHOW VARIABLES LIKE 'thread_pool_algorithm';
--#
-- source: suite/thread_pool/t/thread_pool_mtl_override.test:14
SHOW VARIABLES LIKE 'thread_pool_dedicated_listeners';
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
-- source: suite/thread_pool/t/thread_pool_mtl_override.test:226
SHOW VARIABLES LIKE 'thread_pool_longrun_trx_limit';
--#
-- source: suite/thread_pool/t/thread_pool_mtl_override.test:227
SELECT @@GLOBAL.thread_pool_longrun_trx_limit;
--#
-- source: suite/thread_pool/t/thread_pool_mtl_wrong_max.test:9
SET SESSION thread_pool_max_transactions_limit = 1000001;
--#
-- source: suite/thread_pool/t/thread_pool_mtl_wrong_min.test:9
SET SESSION thread_pool_max_transactions_limit = -1;
--#
-- source: suite/thread_pool/t/thread_pool_mut_basic.test:25
SET @default_val =                   32;
--#
-- source: suite/thread_pool/t/thread_pool_mut_basic.test:28
SET @max_val     =                 4096;
--#
-- source: suite/thread_pool/t/thread_pool_mut_basic.test:29
SET @some_val    =                  100;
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
-- source: suite/thread_pool/t/thread_pool_mut_basic.test:70
SET @initial_val = @@GLOBAL.thread_pool_max_unused_threads;
--#
-- source: suite/thread_pool/t/thread_pool_mut_basic.test:76
SELECT @@GLOBAL.thread_pool_max_unused_threads = @some_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_mut_basic.test:83
SET @@thread_pool_max_unused_threads = @some_val;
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
-- source: suite/thread_pool/t/thread_pool_mut_wrong_max.test:9
SET SESSION thread_pool_max_unused_threads = 4097;
--#
-- source: suite/thread_pool/t/thread_pool_mut_wrong_min.test:9
SET SESSION thread_pool_max_unused_threads = -1;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:31
SHOW CREATE TABLE performance_schema.tp_thread_group_stats;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:32
SHOW CREATE TABLE performance_schema.tp_thread_group_state;
--#
-- source: suite/thread_pool/t/thread_pool_p_s.test:33
SHOW CREATE TABLE performance_schema.tp_thread_state;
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
-- source: suite/thread_pool/t/thread_pool_p_s.test:124
GRANT SELECT ON performance_schema.* TO low_privilege@localhost;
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
-- source: suite/thread_pool/t/thread_pool_p_s.test:194
SHOW CREATE TABLE performance_schema.tp_connections;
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
-- source: suite/thread_pool/t/thread_pool_p_s.test:265
SET @conn_id = CONNECTION_ID();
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
-- source: suite/thread_pool/t/thread_pool_p_s_restart.test:28
show create table performance_schema.tp_thread_state;
--#
-- source: suite/thread_pool/t/thread_pool_p_s_restart.test:29
show create table performance_schema.tp_thread_group_state;
--#
-- source: suite/thread_pool/t/thread_pool_p_s_restart.test:30
show create table performance_schema.tp_thread_group_stats;
--#
-- source: suite/thread_pool/t/thread_pool_p_s_restart.test:31
show create table performance_schema.tp_connections;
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
-- source: suite/thread_pool/t/thread_pool_par_add_index.test:10
ALTER TABLE t1 ADD UNIQUE INDEX (c), ADD INDEX (d);
--#
-- source: suite/thread_pool/t/thread_pool_perf_schema.test:8
CREATE USER tp_user1;
--#
-- source: suite/thread_pool/t/thread_pool_perf_schema.test:9
GRANT ALL ON *.* TO tp_user1;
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
-- source: suite/thread_pool/t/thread_pool_perf_schema.test:22
DROP USER tp_user1;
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
-- source: suite/thread_pool/t/thread_pool_pkt_basic.test:25
SET @default_val =                 1000;
--#
-- source: suite/thread_pool/t/thread_pool_pkt_basic.test:28
SET @max_val     =           4294967295;
--#
-- source: suite/thread_pool/t/thread_pool_pkt_basic.test:29
SET @some_val    =                  300;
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
-- source: suite/thread_pool/t/thread_pool_pkt_basic.test:70
SET @initial_val = @@GLOBAL.thread_pool_prio_kickup_timer;
--#
-- source: suite/thread_pool/t/thread_pool_pkt_basic.test:76
SELECT @@GLOBAL.thread_pool_prio_kickup_timer = @some_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_pkt_basic.test:83
SET @@thread_pool_prio_kickup_timer = @some_val;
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
-- source: suite/thread_pool/t/thread_pool_pkt_wrong_max.test:9
SET SESSION thread_pool_prio_kickup_timer = 4294967296;
--#
-- source: suite/thread_pool/t/thread_pool_pkt_wrong_min.test:9
SET SESSION thread_pool_prio_kickup_timer = -1;
--#
-- source: suite/thread_pool/t/thread_pool_query_threads_per_group.test:5
SET @org_thread_pool_max_transactions_limit = @@global.thread_pool_max_transactions_limit;
--#
-- source: suite/thread_pool/t/thread_pool_query_threads_per_group.test:6
SET @org_thread_pool_query_threads_per_group = @@global.thread_pool_query_threads_per_group;
--#
-- source: suite/thread_pool/t/thread_pool_query_threads_per_group.test:11
SHOW VARIABLES LIKE 'thread_pool_query_threads_per_group';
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
-- source: suite/thread_pool/t/thread_pool_query_threads_wrong_max.test:5
CALL mtr.add_suppression("thread_pool_query_threads_per_group.4096. exceeds transaction threads limit per group");
--#
-- source: suite/thread_pool/t/thread_pool_query_threads_wrong_max.test:11
SET SESSION thread_pool_query_threads_per_group = 4097;
--#
-- source: suite/thread_pool/t/thread_pool_query_threads_wrong_min.test:9
SET SESSION thread_pool_query_threads_per_group = 0;
--#
-- source: suite/thread_pool/t/thread_pool_size_basic.test:25
SET @default_val = 16;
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
-- source: suite/thread_pool/t/thread_pool_size_wrong_min.test:9
SET SESSION thread_pool_size = 0;
--#
-- source: suite/thread_pool/t/thread_pool_sl_basic.test:25
SET @default_val =                   6;
--#
-- source: suite/thread_pool/t/thread_pool_sl_basic.test:27
SET @min_val     =                   4;
--#
-- source: suite/thread_pool/t/thread_pool_sl_basic.test:28
SET @max_val     =                 600;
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
-- source: suite/thread_pool/t/thread_pool_sl_basic.test:70
SET @initial_val = @@GLOBAL.thread_pool_stall_limit;
--#
-- source: suite/thread_pool/t/thread_pool_sl_basic.test:76
SELECT @@GLOBAL.thread_pool_stall_limit = @some_val AS "Expect 1";
--#
-- source: suite/thread_pool/t/thread_pool_sl_basic.test:83
SET @@thread_pool_stall_limit = @some_val;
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
-- source: suite/thread_pool/t/thread_pool_sl_wrong_max.test:9
SET SESSION thread_pool_stall_limit = 601;
--#
-- source: suite/thread_pool/t/thread_pool_sl_wrong_min.test:9
SET SESSION thread_pool_stall_limit = 3;
--#
-- source: suite/thread_pool/t/thread_pool_transaction_delay.test:11
SHOW VARIABLES LIKE 'thread_pool_transaction_delay';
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
-- source: suite/thread_pool/t/thread_pool_transaction_delay_debug.test:15
CREATE USER ctrlu;
--#
-- source: suite/thread_pool/t/thread_pool_transaction_delay_debug.test:16
GRANT ALL on *.* TO ctrlu;
--#
-- source: suite/thread_pool/t/thread_pool_transaction_delay_debug.test:69
SET AUTOCOMMIT = OFF;
--#
-- source: suite/thread_pool/t/thread_pool_transaction_delay_debug.test:133
SET AUTOCOMMIT = ON;
--#
-- source: suite/thread_pool/t/thread_pool_transaction_delay_debug.test:210
DROP USER ctrlu;
--#
-- source: suite/thread_pool/t/thread_pool_trx_delay_wrong_max.test:9
SET SESSION thread_pool_transaction_delay = 300001;
--#
-- source: suite/thread_pool/t/thread_pool_trx_delay_wrong_min.test:9
SET SESSION thread_pool_transaction_delay = -1;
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
