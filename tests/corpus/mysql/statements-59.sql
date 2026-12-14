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
-- source: suite/sys_vars/t/innodb_stats_transient_sample_pages_basic.test:45
SET session innodb_stats_transient_sample_pages=1;
--#
-- source: suite/sys_vars/t/innodb_status_output_basic.test:2
SET @start_global_value = @@global.innodb_status_output;
--#
-- source: suite/sys_vars/t/innodb_status_output_basic.test:9
select @@global.innodb_status_output in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_status_output_basic.test:10
select @@global.innodb_status_output;
--#
-- source: suite/sys_vars/t/innodb_status_output_basic.test:12
select @@session.innodb_status_output;
--#
-- source: suite/sys_vars/t/innodb_status_output_basic.test:13
show global variables like 'innodb_status_output';
--#
-- source: suite/sys_vars/t/innodb_status_output_basic.test:14
show session variables like 'innodb_status_output';
--#
-- source: suite/sys_vars/t/innodb_status_output_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_status_output';
--#
-- source: suite/sys_vars/t/innodb_status_output_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_status_output';
--#
-- source: suite/sys_vars/t/innodb_status_output_basic.test:48
set session innodb_status_output='OFF';
--#
-- source: suite/sys_vars/t/innodb_status_output_basic.test:50
set @@session.innodb_status_output='ON';
--#
-- source: suite/sys_vars/t/innodb_status_output_basic.test:82
SELECT @@global.innodb_status_output;
--#
-- source: suite/sys_vars/t/innodb_status_output_locks_basic.test:2
SET @start_global_value = @@global.innodb_status_output_locks;
--#
-- source: suite/sys_vars/t/innodb_status_output_locks_basic.test:9
select @@global.innodb_status_output_locks in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_status_output_locks_basic.test:10
select @@global.innodb_status_output_locks;
--#
-- source: suite/sys_vars/t/innodb_status_output_locks_basic.test:12
select @@session.innodb_status_output_locks;
--#
-- source: suite/sys_vars/t/innodb_status_output_locks_basic.test:13
show global variables like 'innodb_status_output_locks';
--#
-- source: suite/sys_vars/t/innodb_status_output_locks_basic.test:14
show session variables like 'innodb_status_output_locks';
--#
-- source: suite/sys_vars/t/innodb_status_output_locks_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_status_output_locks';
--#
-- source: suite/sys_vars/t/innodb_status_output_locks_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_status_output_locks';
--#
-- source: suite/sys_vars/t/innodb_status_output_locks_basic.test:48
set session innodb_status_output_locks='OFF';
--#
-- source: suite/sys_vars/t/innodb_status_output_locks_basic.test:50
set @@session.innodb_status_output_locks='ON';
--#
-- source: suite/sys_vars/t/innodb_status_output_locks_basic.test:82
SELECT @@global.innodb_status_output_locks;
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:7
SET @start_global_value = @@global.innodb_strict_mode;
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:14
select @@global.innodb_strict_mode in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:15
select @@global.innodb_strict_mode;
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:16
select @@session.innodb_strict_mode in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:18
show global variables like 'innodb_strict_mode';
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:19
show session variables like 'innodb_strict_mode';
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_strict_mode';
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_strict_mode';
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:29
set session innodb_strict_mode='OFF';
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:37
set @@session.innodb_strict_mode=1;
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:53
set @@session.innodb_strict_mode='ON';
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:67
set session innodb_strict_mode=1.1;
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:71
set session innodb_strict_mode=1e1;
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:75
set session innodb_strict_mode=2;
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:79
set session innodb_strict_mode='AUTO';
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:83
set session innodb_strict_mode=-7;
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:95
GRANT SESSION_VARIABLES_ADMIN ON *.*  TO bar;
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:98
SELECT @@session.innodb_strict_mode;
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:100
SET @@session.innodb_strict_mode = 'OFF';
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:107
SET @@session.innodb_strict_mode = 1;
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:108
SET @@session.innodb_strict_mode = FALSE;
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:113
SET @@session.innodb_table_locks = -1;
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:115
SET @@session.innodb_table_locks = 'STR';
--#
-- source: suite/sys_vars/t/innodb_sync_array_size_basic.test:7
SELECT @@global.innodb_sync_array_size between 0 and 1024;
--#
-- source: suite/sys_vars/t/innodb_sync_array_size_basic.test:8
SELECT @@global.innodb_sync_array_size;
--#
-- source: suite/sys_vars/t/innodb_sync_array_size_basic.test:10
SELECT @@session.innodb_sync_array_size;
--#
-- source: suite/sys_vars/t/innodb_sync_array_size_basic.test:12
SHOW GLOBAL variables LIKE 'innodb_sync_array_size';
--#
-- source: suite/sys_vars/t/innodb_sync_array_size_basic.test:13
SHOW SESSION variables LIKE 'innodb_sync_array_size';
--#
-- source: suite/sys_vars/t/innodb_sync_array_size_basic.test:15
SELECT * FROM performance_schema.global_variables 
WHERE variable_name='innodb_sync_array_size';
--#
-- source: suite/sys_vars/t/innodb_sync_array_size_basic.test:17
SELECT * FROM performance_schema.session_variables 
WHERE variable_name='innodb_sync_array_size';
--#
-- source: suite/sys_vars/t/innodb_sync_array_size_basic.test:27
SET SESSION innodb_sync_array_size=10;
--#
-- source: suite/sys_vars/t/innodb_sync_debug_basic.test:9
SELECT @@global.innodb_sync_debug;
--#
-- source: suite/sys_vars/t/innodb_sync_spin_loops_basic.test:37
SET @global_start_value = @@global.innodb_sync_spin_loops;
--#
-- source: suite/sys_vars/t/innodb_sync_spin_loops_basic.test:47
SELECT @@global.innodb_sync_spin_loops;
--#
-- source: suite/sys_vars/t/innodb_sync_spin_loops_basic.test:55
SET innodb_sync_spin_loops = 1;
--#
-- source: suite/sys_vars/t/innodb_sync_spin_loops_basic.test:56
SELECT @@innodb_sync_spin_loops;
--#
-- source: suite/sys_vars/t/innodb_sync_spin_loops_basic.test:59
SELECT local.innodb_sync_spin_loops;
--#
-- source: suite/sys_vars/t/innodb_sync_spin_loops_basic.test:87
SELECT @@global.innodb_sync_spin_loops IN (4294967296,4294967295);
--#
-- source: suite/sys_vars/t/innodb_sync_spin_loops_basic.test:92
SELECT @@global.innodb_sync_spin_loops IN (12345678901,4294967295);
--#
-- source: suite/sys_vars/t/innodb_sync_spin_loops_basic.test:97
SELECT @@global.innodb_sync_spin_loops IN (18446744073709551615,4294967295);
--#
-- source: suite/sys_vars/t/innodb_sync_spin_loops_basic.test:136
SELECT @@global.innodb_sync_spin_loops =
 VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_sync_spin_loops';
--#
-- source: suite/sys_vars/t/innodb_sync_spin_loops_basic.test:142
SELECT VARIABLE_VALUE FROM performance_schema.global_variables
 WHERE VARIABLE_NAME='innodb_sync_spin_loops';
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:38
SET @session_start_value = @@session.innodb_table_locks;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:42
SET @global_start_value = @@global.innodb_table_locks;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:52
SET @@session.innodb_table_locks = 0;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:53
SET @@session.innodb_table_locks = DEFAULT;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:54
SELECT @@session.innodb_table_locks;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:58
SELECT @@global.innodb_table_locks;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:65
SET innodb_table_locks = 1;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:66
SELECT @@innodb_table_locks;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:69
SELECT session.innodb_table_locks;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:72
SELECT local.innodb_table_locks;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:75
SELECT global.innodb_table_locks;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:77
SET session innodb_table_locks = 0;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:91
SET @@session.innodb_table_locks = 1;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:109
SET @@session.innodb_table_locks = -6;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:111
SET @@session.innodb_table_locks = 1.6;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:113
SET @@session.innodb_table_locks = "T";
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:115
SET @@session.innodb_table_locks = "Y";
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:122
SET @@session.innodb_table_locks = OF;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:158
SELECT @@global.innodb_table_locks AS res_is_0;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:161
SELECT @@session.innodb_table_locks AS res_is_1;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:169
SELECT IF(@@global.innodb_table_locks, "ON", "OFF") =
 VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_table_locks';
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:175
SELECT VARIABLE_VALUE FROM performance_schema.global_variables
 WHERE VARIABLE_NAME='innodb_table_locks';
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:185
SELECT IF(@@session.innodb_table_locks, "ON", "OFF") =
 VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='innodb_table_locks';
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:191
SELECT VARIABLE_VALUE FROM performance_schema.session_variables
 WHERE VARIABLE_NAME='innodb_table_locks';
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:201
SET @@session.innodb_table_locks = OFF;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:203
SET @@session.innodb_table_locks = ON;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:216
SET @@session.innodb_table_locks = TRUE;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:218
SET @@session.innodb_table_locks = FALSE;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:230
SET @@session.innodb_table_locks = @session_start_value;
--#
-- source: suite/sys_vars/t/innodb_table_locks_func.test:28
SET @start_value= @@global.innodb_table_locks;
--#
-- source: suite/sys_vars/t/innodb_table_locks_func.test:61
SET @@innodb_table_locks = ON;
--#
-- source: suite/sys_vars/t/innodb_temp_data_file_path_basic.test:29
SELECT COUNT(@@GLOBAL.innodb_temp_data_file_path);
--#
-- source: suite/sys_vars/t/innodb_temp_data_file_path_basic.test:54
SELECT @@GLOBAL.innodb_temp_data_file_path = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_temp_data_file_path';
--#
-- source: suite/sys_vars/t/innodb_temp_data_file_path_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_temp_data_file_path';
--#
-- source: suite/sys_vars/t/innodb_temp_data_file_path_basic.test:76
SELECT @@innodb_temp_data_file_path = @@GLOBAL.innodb_temp_data_file_path;
--#
-- source: suite/sys_vars/t/innodb_temp_data_file_path_basic.test:86
SELECT COUNT(@@innodb_temp_data_file_path);
--#
-- source: suite/sys_vars/t/innodb_temp_data_file_path_basic.test:90
SELECT COUNT(@@local.innodb_temp_data_file_path);
--#
-- source: suite/sys_vars/t/innodb_temp_data_file_path_basic.test:94
SELECT COUNT(@@SESSION.innodb_temp_data_file_path);
--#
-- source: suite/sys_vars/t/innodb_temp_data_file_path_basic.test:101
SELECT innodb_temp_data_file_path;
--#
-- source: suite/sys_vars/t/innodb_temp_tablespaces_dir_basic.test:23
SELECT COUNT(@@GLOBAL.innodb_temp_tablespaces_dir);
--#
-- source: suite/sys_vars/t/innodb_temp_tablespaces_dir_basic.test:44
SELECT @@GLOBAL.innodb_temp_tablespaces_dir = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_temp_tablespaces_dir';
--#
-- source: suite/sys_vars/t/innodb_temp_tablespaces_dir_basic.test:54
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_temp_tablespaces_dir';
--#
-- source: suite/sys_vars/t/innodb_temp_tablespaces_dir_basic.test:64
SELECT @@innodb_temp_tablespaces_dir = @@GLOBAL.innodb_temp_tablespaces_dir;
--#
-- source: suite/sys_vars/t/innodb_temp_tablespaces_dir_basic.test:72
SELECT @@innodb_temp_tablespaces_dir = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='innodb_temp_tablespaces_dir';
--#
-- source: suite/sys_vars/t/innodb_temp_tablespaces_dir_basic.test:89
SELECT COUNT(@@innodb_temp_tablespaces_dir);
--#
-- source: suite/sys_vars/t/innodb_temp_tablespaces_dir_basic.test:93
SELECT COUNT(@@local.innodb_temp_tablespaces_dir);
--#
-- source: suite/sys_vars/t/innodb_temp_tablespaces_dir_basic.test:97
SELECT COUNT(@@SESSION.innodb_temp_tablespaces_dir);
--#
-- source: suite/sys_vars/t/innodb_temp_tablespaces_dir_basic.test:104
SELECT innodb_temp_tablespaces_dir;
--#
-- source: suite/sys_vars/t/innodb_temp_tablespaces_dir_basic.test:108
SET innodb_temp_tablespaces_dir = "/tmp";
--#
-- source: suite/sys_vars/t/innodb_temp_tablespaces_dir_basic.test:112
SET local.innodb_temp_tablespaces_dir = 1;
--#
-- source: suite/sys_vars/t/innodb_temp_tablespaces_dir_basic.test:116
SELECT local.innodb_temp_tablespaces_dir;
--#
-- source: suite/sys_vars/t/innodb_temp_tablespaces_dir_basic.test:120
SET global.innodb_temp_tablespaces_dir = 1;
--#
-- source: suite/sys_vars/t/innodb_temp_tablespaces_dir_basic.test:124
SELECT global.innodb_temp_tablespaces_dir;
--#
-- source: suite/sys_vars/t/innodb_temp_tablespaces_dir_basic.test:131
SELECT @@session.innodb_temp_tablespaces_dir;
--#
-- source: suite/sys_vars/t/innodb_thread_concurrency_basic.test:38
SET @global_start_value = @@global.innodb_thread_concurrency;
--#
-- source: suite/sys_vars/t/innodb_thread_concurrency_basic.test:40
SET @default_innodb_thread_sleep_delay = @@global.innodb_thread_sleep_delay;
--#
-- source: suite/sys_vars/t/innodb_thread_concurrency_basic.test:53
SELECT @@global.innodb_thread_concurrency;
--#
-- source: suite/sys_vars/t/innodb_thread_concurrency_basic.test:61
SET innodb_thread_concurrency = 1;
--#
-- source: suite/sys_vars/t/innodb_thread_concurrency_basic.test:62
SELECT @@innodb_thread_concurrency;
--#
-- source: suite/sys_vars/t/innodb_thread_concurrency_basic.test:66
SELECT local.innodb_thread_concurrency;
--#
-- source: suite/sys_vars/t/innodb_thread_concurrency_basic.test:122
SELECT @@global.innodb_thread_concurrency =
 VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_thread_concurrency';
--#
-- source: suite/sys_vars/t/innodb_thread_concurrency_basic.test:128
SELECT VARIABLE_VALUE FROM performance_schema.global_variables
 WHERE VARIABLE_NAME='innodb_thread_concurrency';
--#
-- source: suite/sys_vars/t/innodb_thread_sleep_delay_basic.test:7
SET @start_global_value = @@global.innodb_thread_sleep_delay;
--#
-- source: suite/sys_vars/t/innodb_thread_sleep_delay_basic.test:14
select @@global.innodb_thread_sleep_delay >=0;
--#
-- source: suite/sys_vars/t/innodb_thread_sleep_delay_basic.test:15
select @@global.innodb_thread_sleep_delay;
--#
-- source: suite/sys_vars/t/innodb_thread_sleep_delay_basic.test:17
select @@session.innodb_thread_sleep_delay;
--#
-- source: suite/sys_vars/t/innodb_thread_sleep_delay_basic.test:18
show global variables like 'innodb_thread_sleep_delay';
--#
-- source: suite/sys_vars/t/innodb_thread_sleep_delay_basic.test:19
show session variables like 'innodb_thread_sleep_delay';
--#
-- source: suite/sys_vars/t/innodb_thread_sleep_delay_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_thread_sleep_delay';
--#
-- source: suite/sys_vars/t/innodb_thread_sleep_delay_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_thread_sleep_delay';
--#
-- source: suite/sys_vars/t/innodb_thread_sleep_delay_basic.test:35
set session innodb_thread_sleep_delay=1;
--#
-- source: suite/sys_vars/t/innodb_thread_sleep_delay_basic.test:81
SELECT @@global.innodb_thread_sleep_delay;
--#
-- source: suite/sys_vars/t/innodb_tmpdir_basic.test:3
SET @start_global_value = @@global.innodb_tmpdir;
--#
-- source: suite/sys_vars/t/innodb_tmpdir_basic.test:9
select @@session.innodb_tmpdir;
--#
-- source: suite/sys_vars/t/innodb_tmpdir_basic.test:11
show global variables like 'innodb_tmpdir';
--#
-- source: suite/sys_vars/t/innodb_tmpdir_basic.test:15
select * from performance_schema.global_variables where variable_name='innodb_tmpdir';
--#
-- source: suite/sys_vars/t/innodb_tmpdir_basic.test:16
select * from performance_schema.session_variables where variable_name='innodb_tmpdir';
--#
-- source: suite/sys_vars/t/innodb_tmpdir_basic.test:23
set session innodb_tmpdir=@@global.tmpdir;
--#
-- source: suite/sys_vars/t/innodb_trx_purge_view_update_only_debug_basic.test:3
SET @start_global_value = @@global.innodb_trx_purge_view_update_only_debug;
--#
-- source: suite/sys_vars/t/innodb_trx_purge_view_update_only_debug_basic.test:9
select @@global.innodb_trx_purge_view_update_only_debug in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_trx_purge_view_update_only_debug_basic.test:10
select @@global.innodb_trx_purge_view_update_only_debug;
--#
-- source: suite/sys_vars/t/innodb_trx_purge_view_update_only_debug_basic.test:12
select @@session.innodb_trx_purge_view_update_only_debug;
--#
-- source: suite/sys_vars/t/innodb_trx_purge_view_update_only_debug_basic.test:13
show global variables like 'innodb_trx_purge_view_update_only_debug';
--#
-- source: suite/sys_vars/t/innodb_trx_purge_view_update_only_debug_basic.test:14
show session variables like 'innodb_trx_purge_view_update_only_debug';
--#
-- source: suite/sys_vars/t/innodb_trx_purge_view_update_only_debug_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_trx_purge_view_update_only_debug';
--#
-- source: suite/sys_vars/t/innodb_trx_purge_view_update_only_debug_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_trx_purge_view_update_only_debug';
--#
-- source: suite/sys_vars/t/innodb_trx_purge_view_update_only_debug_basic.test:36
set session innodb_trx_purge_view_update_only_debug='some';
--#
-- source: suite/sys_vars/t/innodb_trx_purge_view_update_only_debug_basic.test:38
set @@session.innodb_trx_purge_view_update_only_debug='some';
--#
-- source: suite/sys_vars/t/innodb_trx_purge_view_update_only_debug_basic.test:59
SELECT @@global.innodb_trx_purge_view_update_only_debug;
--#
-- source: suite/sys_vars/t/innodb_trx_rseg_n_slots_debug_basic.test:3
SET @start_global_value = @@global.innodb_trx_rseg_n_slots_debug;
--#
-- source: suite/sys_vars/t/innodb_trx_rseg_n_slots_debug_basic.test:9
select @@global.innodb_trx_rseg_n_slots_debug between 0 and 1024;
--#
-- source: suite/sys_vars/t/innodb_trx_rseg_n_slots_debug_basic.test:10
select @@global.innodb_trx_rseg_n_slots_debug;
--#
-- source: suite/sys_vars/t/innodb_trx_rseg_n_slots_debug_basic.test:12
select @@session.innodb_trx_rseg_n_slots_debug;
--#
-- source: suite/sys_vars/t/innodb_trx_rseg_n_slots_debug_basic.test:13
show global variables like 'innodb_trx_rseg_n_slots_debug';
--#
-- source: suite/sys_vars/t/innodb_trx_rseg_n_slots_debug_basic.test:14
show session variables like 'innodb_trx_rseg_n_slots_debug';
--#
-- source: suite/sys_vars/t/innodb_trx_rseg_n_slots_debug_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_trx_rseg_n_slots_debug';
--#
-- source: suite/sys_vars/t/innodb_trx_rseg_n_slots_debug_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_trx_rseg_n_slots_debug';
--#
-- source: suite/sys_vars/t/innodb_trx_rseg_n_slots_debug_basic.test:36
set session innodb_trx_rseg_n_slots_debug='some';
--#
-- source: suite/sys_vars/t/innodb_trx_rseg_n_slots_debug_basic.test:38
set @@session.innodb_trx_rseg_n_slots_debug='some';
--#
-- source: suite/sys_vars/t/innodb_trx_rseg_n_slots_debug_basic.test:58
SELECT @@global.innodb_trx_rseg_n_slots_debug;
--#
-- source: suite/sys_vars/t/innodb_undo_directory_basic.test:23
SELECT COUNT(@@GLOBAL.innodb_undo_directory);
--#
-- source: suite/sys_vars/t/innodb_undo_directory_basic.test:44
SELECT @@GLOBAL.innodb_undo_directory = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_undo_directory';
--#
-- source: suite/sys_vars/t/innodb_undo_directory_basic.test:54
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_undo_directory';
--#
-- source: suite/sys_vars/t/innodb_undo_directory_basic.test:64
SELECT @@innodb_undo_directory = @@GLOBAL.innodb_undo_directory;
--#
-- source: suite/sys_vars/t/innodb_undo_directory_basic.test:72
SELECT COUNT(@@innodb_undo_directory);
--#
-- source: suite/sys_vars/t/innodb_undo_directory_basic.test:76
SELECT COUNT(@@local.innodb_undo_directory);
--#
-- source: suite/sys_vars/t/innodb_undo_directory_basic.test:80
SELECT COUNT(@@SESSION.innodb_undo_directory);
--#
-- source: suite/sys_vars/t/innodb_undo_directory_basic.test:87
SELECT innodb_undo_directory;
--#
-- source: suite/sys_vars/t/innodb_undo_log_encrypt_basic.test:3
call mtr.add_suppression("\\[ERROR\\] .* Can't set undo tablespace 'innodb_undo_001' to be encrypted");
--#
-- source: suite/sys_vars/t/innodb_undo_log_encrypt_basic.test:6
SET @start_global_value = @@global.innodb_undo_log_encrypt;
--#
-- source: suite/sys_vars/t/innodb_undo_log_encrypt_basic.test:12
select @@global.innodb_undo_log_encrypt in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_undo_log_encrypt_basic.test:13
select @@global.innodb_undo_log_encrypt;
--#
-- source: suite/sys_vars/t/innodb_undo_log_encrypt_basic.test:15
select @@session.innodb_undo_log_encrypt;
--#
-- source: suite/sys_vars/t/innodb_undo_log_encrypt_basic.test:16
show global variables like 'innodb_undo_log_encrypt';
--#
-- source: suite/sys_vars/t/innodb_undo_log_encrypt_basic.test:17
show session variables like 'innodb_undo_log_encrypt';
--#
-- source: suite/sys_vars/t/innodb_undo_log_encrypt_basic.test:19
select * from performance_schema.global_variables where variable_name='innodb_undo_log_encrypt';
--#
-- source: suite/sys_vars/t/innodb_undo_log_encrypt_basic.test:20
select * from performance_schema.session_variables where variable_name='innodb_undo_log_encrypt';
--#
-- source: suite/sys_vars/t/innodb_undo_log_encrypt_basic.test:40
set session innodb_undo_log_encrypt='some';
--#
-- source: suite/sys_vars/t/innodb_undo_log_encrypt_basic.test:42
set @@session.innodb_undo_log_encrypt='some';
--#
-- source: suite/sys_vars/t/innodb_undo_log_truncate_basic.test:26
SET @start_global_value = @@global.innodb_undo_log_truncate;
--#
-- source: suite/sys_vars/t/innodb_undo_log_truncate_basic.test:34
SELECT COUNT(@@GLOBAL.innodb_undo_log_truncate);
--#
-- source: suite/sys_vars/t/innodb_undo_log_truncate_basic.test:44
SELECT @@global.innodb_undo_log_truncate;
--#
-- source: suite/sys_vars/t/innodb_undo_log_truncate_basic.test:61
SELECT IF(@@GLOBAL.innodb_undo_log_truncate,'ON','OFF') = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_undo_log_truncate';
--#
-- source: suite/sys_vars/t/innodb_undo_log_truncate_basic.test:69
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_undo_log_truncate';
--#
-- source: suite/sys_vars/t/innodb_undo_log_truncate_basic.test:80
SELECT @@innodb_undo_log_truncate = @@GLOBAL.innodb_undo_log_truncate;
--#
-- source: suite/sys_vars/t/innodb_undo_log_truncate_basic.test:90
SELECT COUNT(@@innodb_undo_log_truncate);
--#
-- source: suite/sys_vars/t/innodb_undo_log_truncate_basic.test:94
SELECT COUNT(@@local.innodb_undo_log_truncate);
--#
-- source: suite/sys_vars/t/innodb_undo_log_truncate_basic.test:98
SELECT COUNT(@@SESSION.innodb_undo_log_truncate);
--#
-- source: suite/sys_vars/t/innodb_undo_log_truncate_basic.test:105
SELECT innodb_undo_log_truncate;
--#
-- source: suite/sys_vars/t/innodb_use_fdatasync_basic.test:5
SELECT @@global.innodb_use_fdatasync;
--#
-- source: suite/sys_vars/t/innodb_use_native_aio_basic.test:30
SELECT COUNT(@@GLOBAL.innodb_use_native_aio);
--#
-- source: suite/sys_vars/t/innodb_use_native_aio_basic.test:55
SELECT IF(@@GLOBAL.innodb_use_native_aio, 'ON', 'OFF') = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_use_native_aio';
--#
-- source: suite/sys_vars/t/innodb_use_native_aio_basic.test:65
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_use_native_aio';
--#
-- source: suite/sys_vars/t/innodb_use_native_aio_basic.test:77
SELECT @@innodb_use_native_aio = @@GLOBAL.innodb_use_native_aio;
--#
-- source: suite/sys_vars/t/innodb_use_native_aio_basic.test:87
SELECT COUNT(@@innodb_use_native_aio);
--#
-- source: suite/sys_vars/t/innodb_use_native_aio_basic.test:91
SELECT COUNT(@@local.innodb_use_native_aio);
--#
-- source: suite/sys_vars/t/innodb_use_native_aio_basic.test:95
SELECT COUNT(@@SESSION.innodb_use_native_aio);
--#
-- source: suite/sys_vars/t/innodb_use_native_aio_basic.test:102
SELECT innodb_use_native_aio;
--#
-- source: suite/sys_vars/t/innodb_validate_tablespace_paths_basic.test:5
SELECT @@global.innodb_validate_tablespace_paths;
--#
-- source: suite/sys_vars/t/innodb_version_basic.test:12
select @@global.innodb_version;
--#
-- source: suite/sys_vars/t/innodb_version_basic.test:14
select @@session.innodb_version;
--#
-- source: suite/sys_vars/t/innodb_version_basic.test:18
select VARIABLE_VALUE=@@global.innodb_version from performance_schema.global_variables where variable_name='innodb_version';
--#
-- source: suite/sys_vars/t/innodb_version_basic.test:19
select VARIABLE_VALUE=@@global.innodb_version from performance_schema.session_variables where variable_name='innodb_version';
--#
-- source: suite/sys_vars/t/innodb_version_basic.test:28
set session innodb_version=1;
--#
-- source: suite/sys_vars/t/innodb_write_io_threads_basic.test:10
select @@global.innodb_write_io_threads;
--#
-- source: suite/sys_vars/t/innodb_write_io_threads_basic.test:12
select @@session.innodb_write_io_threads;
--#
-- source: suite/sys_vars/t/innodb_write_io_threads_basic.test:13
show global variables like 'innodb_write_io_threads';
--#
-- source: suite/sys_vars/t/innodb_write_io_threads_basic.test:14
show session variables like 'innodb_write_io_threads';
--#
-- source: suite/sys_vars/t/innodb_write_io_threads_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_write_io_threads';
--#
-- source: suite/sys_vars/t/innodb_write_io_threads_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_write_io_threads';
--#
-- source: suite/sys_vars/t/innodb_write_io_threads_basic.test:26
set session innodb_write_io_threads=1;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:38
SET @start_value = @@session.insert_id;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:47
SET @@session.insert_id = 99;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:50
SELECT @@session.insert_id;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:58
SET @@session.insert_id = @start_value;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:59
SELECT @@session.insert_id = 0;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:67
SET @@session.insert_id = 0;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:69
SET @@session.insert_id = 1099;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:71
SET @@session.insert_id = 1800;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:73
SET @@session.insert_id = 65535;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:82
SET @@session.insert_id = -1;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:84
SET @@session.insert_id = 100000000000;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:87
SET @@session.insert_id = 10000.01;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:89
SET @@session.insert_id = -1024;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:91
SET @@session.insert_id = 42949672950;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:94
SET @@session.insert_id = ON;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:97
SET @@session.insert_id = 'test';
--#
-- source: suite/sys_vars/t/insert_id_basic.test:109
SELECT @@global.insert_id;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:118
SELECT @@global.insert_id = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='insert_id';
--#
-- source: suite/sys_vars/t/insert_id_basic.test:123
SELECT @@session.insert_id = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='insert_id';
--#
-- source: suite/sys_vars/t/insert_id_basic.test:145
SET @@session.insert_id = TRUE;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:147
SET @@session.insert_id = FALSE;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:156
SET @@session.insert_id = 1;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:157
SELECT @@insert_id = @@session.insert_id;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:158
SELECT @@session.insert_id = @@local.insert_id;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:167
SET insert_id = 1;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:168
SELECT @@insert_id;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:170
SET local.insert_id = 1;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:172
SELECT local.insert_id;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:174
SET session.insert_id = 1;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:176
SELECT session.insert_id;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:178
SELECT insert_id = @@session.insert_id;
--#
-- source: suite/sys_vars/t/insert_id_func.test:45
SET @@session.insert_id = 100;
--#
-- source: suite/sys_vars/t/insert_id_func.test:53
SELECT * from t1 order by name;
--#
-- source: suite/sys_vars/t/insert_id_func.test:70
SET @@session.insert_id = 50;
--#
-- source: suite/sys_vars/t/insert_id_func.test:93
SET @@session.insert_id = 25;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:38
SET @start_global_value = @@global.interactive_timeout;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:40
SET @start_session_value = @@session.interactive_timeout;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:51
SELECT @@global.interactive_timeout;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:53
SET @@session.interactive_timeout = 200;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:54
SET @@session.interactive_timeout = DEFAULT;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:55
SELECT @@session.interactive_timeout;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:64
SELECT @@global.interactive_timeout = 28800;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:67
SELECT @@session.interactive_timeout = 28800;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:89
SET @@session.interactive_timeout = 1;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:91
SET @@session.interactive_timeout = 50050;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:93
SET @@session.interactive_timeout = 65535;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:95
SET @@session.interactive_timeout = 31536000;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:118
SET @@session.interactive_timeout = 0;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:120
SET @@session.interactive_timeout = -2;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:123
SET @@session.interactive_timeout = 65530.34;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:125
SET @@session.interactive_timeout = 31536001;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:127
SET @@session.interactive_timeout = 100000000;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:131
SET @@session.interactive_timeout = test;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:142
SELECT @@global.interactive_timeout = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='interactive_timeout';
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:153
SELECT @@session.interactive_timeout = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='interactive_timeout';
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:176
SELECT @@interactive_timeout = @@global.interactive_timeout;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:184
SET @@interactive_timeout = 100;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:185
SELECT @@interactive_timeout = @@local.interactive_timeout;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:186
SELECT @@local.interactive_timeout = @@session.interactive_timeout;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:194
SET interactive_timeout = 1;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:195
SELECT @@interactive_timeout;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:197
SELECT local.interactive_timeout;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:199
SELECT session.interactive_timeout;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:201
SELECT interactive_timeout = @@session.interactive_timeout;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:210
SET @@session.interactive_timeout = @start_session_value;
--#
-- source: suite/sys_vars/t/internal_tmp_mem_storage_engine_basic.test:3
SELECT @@global.internal_tmp_mem_storage_engine;
--#
-- source: suite/sys_vars/t/internal_tmp_mem_storage_engine_basic.test:4
SELECT @@session.internal_tmp_mem_storage_engine;
--#
-- source: suite/sys_vars/t/internal_tmp_mem_storage_engine_basic.test:12
SET @@session.internal_tmp_mem_storage_engine = 'memory';
--#
-- source: suite/sys_vars/t/internal_tmp_mem_storage_engine_basic.test:15
SET @@session.internal_tmp_mem_storage_engine = 'temptable';
--#
-- source: suite/sys_vars/t/internal_tmp_mem_storage_engine_basic.test:31
SET @@session.internal_tmp_mem_storage_engine = default;
--#
-- source: suite/sys_vars/t/internal_tmp_mem_storage_engine_basic.test:42
CREATE USER foo@localhost, bar@localhost;
--#
-- source: suite/sys_vars/t/internal_tmp_mem_storage_engine_basic.test:43
GRANT SESSION_VARIABLES_ADMIN ON *.* TO foo@localhost;
--#
-- source: suite/sys_vars/t/internal_tmp_mem_storage_engine_basic.test:68
REVOKE SESSION_VARIABLES_ADMIN ON *.* FROM foo@localhost;
--#
-- source: suite/sys_vars/t/internal_tmp_mem_storage_engine_basic.test:69
DROP USER foo@localhost, bar@localhost;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:40
SET @start_global_value = @@global.join_buffer_size;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:42
SET @start_session_value = @@session.join_buffer_size;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:54
SET @@session.join_buffer_size = DEFAULT;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:55
SELECT @@session.join_buffer_size;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:94
SET @@session.join_buffer_size = 128;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:96
SET @@session.join_buffer_size = 8200;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:98
SET @@session.join_buffer_size = 65536;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:100
SET @@session.join_buffer_size = 4294967295;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:107
SET @@session.join_buffer_size = 18446744073709547520;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:158
SET @@session.join_buffer_size = 0;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:160
SET @@session.join_buffer_size = -1024;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:162
SET @@session.join_buffer_size = 127;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:166
SET @@session.join_buffer_size = 65530.34;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:170
SET @@session.join_buffer_size = test;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:175
SET @@session.join_buffer_size = 4294967296;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:178
SET @@session.join_buffer_size = 42949672950;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:184
SET @@session.join_buffer_size = 18446744073709547521;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:202
SELECT @@global.join_buffer_size = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='join_buffer_size';
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:215
SELECT @@session.join_buffer_size = VARIABLE_VALUE 
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='join_buffer_size';
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:235
SELECT @@join_buffer_size = @@global.join_buffer_size;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:242
SET @@join_buffer_size = 100;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:243
SELECT @@join_buffer_size = @@local.join_buffer_size;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:244
SELECT @@local.join_buffer_size = @@session.join_buffer_size;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:251
SET join_buffer_size = 1;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:252
SELECT @@join_buffer_size;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:254
SELECT local.join_buffer_size;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:256
SELECT session.join_buffer_size;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:258
SELECT join_buffer_size = @@session.join_buffer_size;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:266
SET @@session.join_buffer_size = @start_session_value;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:37
SET @start_global_value = @@global.keep_files_on_create;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:39
SET @start_session_value = @@session.keep_files_on_create;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:50
SELECT @@global.keep_files_on_create;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:52
SET @@session.keep_files_on_create = ON;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:53
SET @@session.keep_files_on_create = DEFAULT;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:54
SELECT @@session.keep_files_on_create;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:63
SELECT @@global.keep_files_on_create = 'OFF';
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:66
SELECT @@session.keep_files_on_create = 'OFF';
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:96
SET @@session.keep_files_on_create = OFF;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:98
SET @@session.keep_files_on_create = 0;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:100
SET @@session.keep_files_on_create = 1;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:102
SET @@session.keep_files_on_create = TRUE;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:104
SET @@session.keep_files_on_create = FALSE;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:131
SET @@session.keep_files_on_create = ONN;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:133
SET @@session.keep_files_on_create = ONF;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:135
SET @@session.keep_files_on_create = OF;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:137
SET @@session.keep_files_on_create = 'OFN';
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:139
SET @@session.keep_files_on_create = -2;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:141
SET @@session.keep_files_on_create = 65530.34;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:143
SET @@session.keep_files_on_create = 65550;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:146
SET @@session.keep_files_on_create = test;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:157
SELECT IF(@@global.keep_files_on_create, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='keep_files_on_create';
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:168
SELECT IF(@@session.keep_files_on_create, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='keep_files_on_create';
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:179
SET @@keep_files_on_create = OFF;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:181
SELECT @@keep_files_on_create = @@global.keep_files_on_create;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:190
SET @@keep_files_on_create = ON;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:191
SELECT @@keep_files_on_create = @@local.keep_files_on_create;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:192
SELECT @@local.keep_files_on_create = @@session.keep_files_on_create;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:200
SET keep_files_on_create = 1;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:201
SELECT @@keep_files_on_create;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:203
SELECT local.keep_files_on_create;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:205
SELECT session.keep_files_on_create;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:207
SELECT keep_files_on_create = @@session.keep_files_on_create;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:216
SET @@session.keep_files_on_create = @start_session_value;
--#
-- source: suite/sys_vars/t/key_buffer_size_basic.test:39
SET @start_value = @@global.key_buffer_size;
--#
-- source: suite/sys_vars/t/key_buffer_size_basic.test:55
SELECT @@global.key_buffer_size = @start_value;
--#
-- source: suite/sys_vars/t/key_buffer_size_basic.test:105
SET @@session.key_buffer_size = 0;
--#
-- source: suite/sys_vars/t/key_buffer_size_basic.test:113
SELECT @@global.key_buffer_size = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='key_buffer_size';
--#
-- source: suite/sys_vars/t/key_buffer_size_basic.test:117
SELECT @@key_buffer_size = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='key_buffer_size';
--#
-- source: suite/sys_vars/t/key_buffer_size_basic.test:138
SELECT @@key_buffer_size = @@global.key_buffer_size;
--#
-- source: suite/sys_vars/t/key_buffer_size_basic.test:146
SET key_buffer_size = 8 ;
--#
-- source: suite/sys_vars/t/key_buffer_size_basic.test:148
SET local.key_buffer_size = 10;
--#
-- source: suite/sys_vars/t/key_buffer_size_basic.test:150
SELECT local.key_buffer_size;
--#
-- source: suite/sys_vars/t/key_buffer_size_basic.test:152
SET global.key_buffer_size = 10;
--#
-- source: suite/sys_vars/t/key_buffer_size_basic.test:154
SELECT global.key_buffer_size;
--#
-- source: suite/sys_vars/t/key_buffer_size_basic.test:156
SELECT key_buffer_size;
--#
-- source: suite/sys_vars/t/key_buffer_size_basic.test:158
SELECT @@session.key_buffer_size;
--#
-- source: suite/sys_vars/t/key_buffer_size_func.test:39
SET @start_value= @@global.key_buffer_size;
--#
-- source: suite/sys_vars/t/key_buffer_size_func.test:77
INSERT INTO t1(rollno, name) VALUES(4, 'Record_9');
--#
-- source: suite/sys_vars/t/key_buffer_size_func.test:78
INSERT INTO t1(rollno, name) VALUES(4, 'Record_10');
--#
-- source: suite/sys_vars/t/key_buffer_size_func.test:81
show status like 'Key_reads';
--#
-- source: suite/sys_vars/t/key_buffer_size_func.test:93
INSERT INTO t1(rollno, name) VALUES(5, 'Record_11');
--#
-- source: suite/sys_vars/t/key_buffer_size_func.test:94
INSERT INTO t1(rollno, name) VALUES(6, 'Record_12');
--#
-- source: suite/sys_vars/t/key_buffer_size_func.test:95
INSERT INTO t1(rollno, name) VALUES(5, 'Record_13');
--#
-- source: suite/sys_vars/t/key_buffer_size_func.test:96
INSERT INTO t1(rollno, name) VALUES(7, 'Record_14');
--#
-- source: suite/sys_vars/t/key_buffer_size_func.test:97
INSERT INTO t1(rollno, name) VALUES(5, 'Record_15');
--#
-- source: suite/sys_vars/t/key_buffer_size_func.test:98
INSERT INTO t1(rollno, name) VALUES(7, 'Record_16');
--#
-- source: suite/sys_vars/t/key_buffer_size_func.test:99
INSERT INTO t1(rollno, name) VALUES(8, 'Record_17');
--#
-- source: suite/sys_vars/t/key_buffer_size_func.test:100
INSERT INTO t1(rollno, name) VALUES(8, 'Record_18');
--#
-- source: suite/sys_vars/t/key_buffer_size_func.test:101
INSERT INTO t1(rollno, name) VALUES(8, 'Record_19');
--#
-- source: suite/sys_vars/t/key_buffer_size_func.test:102
INSERT INTO t1(rollno, name) VALUES(8, 'Record_20');
--#
-- source: suite/sys_vars/t/key_cache_age_threshold_basic.test:41
SET @start_value = @@global.key_cache_age_threshold;
--#
-- source: suite/sys_vars/t/key_cache_age_threshold_basic.test:51
SELECT @@global.key_cache_age_threshold;
--#
-- source: suite/sys_vars/t/key_cache_age_threshold_basic.test:60
SELECT @@global.key_cache_age_threshold = 300;
--#
-- source: suite/sys_vars/t/key_cache_age_threshold_basic.test:136
SET @@session.key_cache_age_threshold = 0;
--#
-- source: suite/sys_vars/t/key_cache_age_threshold_basic.test:138
SELECT @@session.key_cache_age_threshold;
--#
-- source: suite/sys_vars/t/key_cache_age_threshold_basic.test:147
SELECT @@global.key_cache_age_threshold = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='key_cache_age_threshold';
--#
-- source: suite/sys_vars/t/key_cache_age_threshold_basic.test:151
SELECT @@key_cache_age_threshold = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='key_cache_age_threshold';
--#
-- source: suite/sys_vars/t/key_cache_age_threshold_basic.test:174
SELECT @@key_cache_age_threshold = @@global.key_cache_age_threshold;
--#
-- source: suite/sys_vars/t/key_cache_age_threshold_basic.test:183
SET key_cache_age_threshold = 8000;
--#
-- source: suite/sys_vars/t/key_cache_age_threshold_basic.test:184
SELECT @@key_cache_age_threshold;
--#
-- source: suite/sys_vars/t/key_cache_age_threshold_basic.test:186
SET local.key_cache_age_threshold = 10;
--#
-- source: suite/sys_vars/t/key_cache_age_threshold_basic.test:188
SELECT local.key_cache_age_threshold;
--#
-- source: suite/sys_vars/t/key_cache_age_threshold_basic.test:190
SET global.key_cache_age_threshold = 10;
--#
-- source: suite/sys_vars/t/key_cache_age_threshold_basic.test:192
SELECT global.key_cache_age_threshold;
--#
-- source: suite/sys_vars/t/key_cache_age_threshold_basic.test:194
SELECT key_cache_age_threshold;
--#
-- source: suite/sys_vars/t/key_cache_block_size_basic.test:37
SET @start_value = @@global.key_cache_block_size;
--#
-- source: suite/sys_vars/t/key_cache_block_size_basic.test:47
SELECT @@global.key_cache_block_size;
--#
-- source: suite/sys_vars/t/key_cache_block_size_basic.test:56
SELECT @@global.key_cache_block_size = 1024;
--#
-- source: suite/sys_vars/t/key_cache_block_size_basic.test:113
SET @@session.key_cache_block_size = 0;
--#
-- source: suite/sys_vars/t/key_cache_block_size_basic.test:115
SELECT @@session.key_cache_block_size;
--#
-- source: suite/sys_vars/t/key_cache_block_size_basic.test:124
SELECT @@global.key_cache_block_size = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='key_cache_block_size';
--#
-- source: suite/sys_vars/t/key_cache_block_size_basic.test:128
SELECT @@key_cache_block_size = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='key_cache_block_size';
--#
-- source: suite/sys_vars/t/key_cache_block_size_basic.test:151
SELECT @@key_cache_block_size = @@global.key_cache_block_size;
--#
-- source: suite/sys_vars/t/key_cache_block_size_basic.test:160
SET key_cache_block_size = 8000;
--#
-- source: suite/sys_vars/t/key_cache_block_size_basic.test:163
SET local.key_cache_block_size = 10;
--#
-- source: suite/sys_vars/t/key_cache_block_size_basic.test:165
SELECT local.key_cache_block_size;
--#
-- source: suite/sys_vars/t/key_cache_block_size_basic.test:167
SET global.key_cache_block_size = 10;
--#
-- source: suite/sys_vars/t/key_cache_block_size_basic.test:169
SELECT global.key_cache_block_size;
--#
-- source: suite/sys_vars/t/key_cache_block_size_basic.test:171
SELECT key_cache_block_size;
--#
-- source: suite/sys_vars/t/key_cache_division_limit_basic.test:37
SET @start_value = @@global.key_cache_division_limit;
--#
-- source: suite/sys_vars/t/key_cache_division_limit_basic.test:47
SELECT @@global.key_cache_division_limit;
--#
-- source: suite/sys_vars/t/key_cache_division_limit_basic.test:56
SELECT @@global.key_cache_division_limit = 100;
--#
-- source: suite/sys_vars/t/key_cache_division_limit_basic.test:112
SET @@session.key_cache_division_limit = 0;
--#
-- source: suite/sys_vars/t/key_cache_division_limit_basic.test:114
SELECT @@session.key_cache_division_limit;
--#
-- source: suite/sys_vars/t/key_cache_division_limit_basic.test:123
SELECT @@global.key_cache_division_limit = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='key_cache_division_limit';
--#
-- source: suite/sys_vars/t/key_cache_division_limit_basic.test:127
SELECT @@key_cache_division_limit = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='key_cache_division_limit';
--#
-- source: suite/sys_vars/t/key_cache_division_limit_basic.test:150
SELECT @@key_cache_division_limit = @@global.key_cache_division_limit;
--#
-- source: suite/sys_vars/t/key_cache_division_limit_basic.test:159
SET key_cache_division_limit = 80;
--#
-- source: suite/sys_vars/t/key_cache_division_limit_basic.test:160
SELECT @@key_cache_division_limit;
--#
-- source: suite/sys_vars/t/key_cache_division_limit_basic.test:162
SET local.key_cache_division_limit = 10;
--#
-- source: suite/sys_vars/t/key_cache_division_limit_basic.test:164
SELECT local.key_cache_division_limit;
--#
-- source: suite/sys_vars/t/key_cache_division_limit_basic.test:166
SET global.key_cache_division_limit = 10;
--#
-- source: suite/sys_vars/t/key_cache_division_limit_basic.test:168
SELECT global.key_cache_division_limit;
--#
-- source: suite/sys_vars/t/key_cache_division_limit_basic.test:170
SELECT key_cache_division_limit;
--#
-- source: suite/sys_vars/t/large_files_support_basic.test:4
select @@global.large_files_support;
--#
-- source: suite/sys_vars/t/large_files_support_basic.test:6
select @@session.large_files_support;
--#
-- source: suite/sys_vars/t/large_files_support_basic.test:7
show global variables like 'large_files_support';
--#
-- source: suite/sys_vars/t/large_files_support_basic.test:8
show session variables like 'large_files_support';
--#
-- source: suite/sys_vars/t/large_files_support_basic.test:10
select * from performance_schema.global_variables where variable_name='large_files_support';
--#
-- source: suite/sys_vars/t/large_files_support_basic.test:11
select * from performance_schema.session_variables where variable_name='large_files_support';
--#
-- source: suite/sys_vars/t/large_files_support_basic.test:20
set session large_files_support=1;
--#
-- source: suite/sys_vars/t/large_page_size_basic.test:4
select @@global.large_page_size = 1;
--#
-- source: suite/sys_vars/t/large_page_size_basic.test:6
select @@session.large_page_size;
--#
-- source: suite/sys_vars/t/large_page_size_basic.test:8
show global variables like 'large_page_size';
--#
-- source: suite/sys_vars/t/large_page_size_basic.test:10
show session variables like 'large_page_size';
--#
-- source: suite/sys_vars/t/large_page_size_basic.test:13
select * from performance_schema.global_variables where variable_name='large_page_size';
--#
-- source: suite/sys_vars/t/large_page_size_basic.test:15
select * from performance_schema.session_variables where variable_name='large_page_size';
--#
-- source: suite/sys_vars/t/large_page_size_basic.test:24
set session large_page_size=1;
--#
-- source: suite/sys_vars/t/large_pages_basic.test:4
select @@global.large_pages;
--#
-- source: suite/sys_vars/t/large_pages_basic.test:6
select @@session.large_pages;
--#
-- source: suite/sys_vars/t/large_pages_basic.test:7
show global variables like 'large_pages';
--#
-- source: suite/sys_vars/t/large_pages_basic.test:8
show session variables like 'large_pages';
--#
-- source: suite/sys_vars/t/large_pages_basic.test:10
select * from performance_schema.global_variables where variable_name='large_pages';
--#
-- source: suite/sys_vars/t/large_pages_basic.test:11
select * from performance_schema.session_variables where variable_name='large_pages';
--#
-- source: suite/sys_vars/t/large_pages_basic.test:20
set session large_pages=1;
--#
-- source: suite/sys_vars/t/last_insert_id_basic.test:8
select @@global.last_insert_id;
--#
-- source: suite/sys_vars/t/last_insert_id_basic.test:10
show global variables like 'last_insert_id';
--#
-- source: suite/sys_vars/t/last_insert_id_basic.test:11
show session variables like 'last_insert_id';
--#
-- source: suite/sys_vars/t/last_insert_id_basic.test:13
select * from performance_schema.global_variables where variable_name='last_insert_id';
--#
-- source: suite/sys_vars/t/last_insert_id_basic.test:14
select * from performance_schema.session_variables where variable_name='last_insert_id';
--#
-- source: suite/sys_vars/t/last_insert_id_basic.test:22
set session last_insert_id=42;
--#
-- source: suite/sys_vars/t/last_insert_id_basic.test:37
set session last_insert_id=1.1;
--#
-- source: suite/sys_vars/t/last_insert_id_basic.test:39
set session last_insert_id=1e1;
--#
-- source: suite/sys_vars/t/last_insert_id_basic.test:41
set session last_insert_id="foo";
--#
-- source: suite/sys_vars/t/last_insert_id_func.test:45
SELECT @@session.last_insert_id;
--#
-- source: suite/sys_vars/t/last_insert_id_func.test:53
SELECT @@session.last_insert_id = 2;
--#
-- source: suite/sys_vars/t/last_insert_id_func.test:95
SELECT @@last_insert_id;
--#
-- source: suite/sys_vars/t/last_insert_id_func.test:129
SET @@session.last_insert_id = 100;
--#
-- source: suite/sys_vars/t/lc_messages_basic.test:6
SET @start_global_value = @@global.lc_messages;
--#
-- source: suite/sys_vars/t/lc_messages_basic.test:12
select @@global.lc_messages;
--#
-- source: suite/sys_vars/t/lc_messages_basic.test:13
select @@session.lc_messages;
--#
-- source: suite/sys_vars/t/lc_messages_basic.test:14
show global variables like 'lc_messages';
--#
-- source: suite/sys_vars/t/lc_messages_basic.test:15
show session variables like 'lc_messages';
--#
-- source: suite/sys_vars/t/lc_messages_basic.test:17
select * from performance_schema.global_variables where variable_name='lc_messages';
--#
-- source: suite/sys_vars/t/lc_messages_basic.test:18
select * from performance_schema.session_variables where variable_name='lc_messages';
--#
-- source: suite/sys_vars/t/lc_messages_basic.test:26
set session lc_messages=2;
--#
-- source: suite/sys_vars/t/lc_messages_basic.test:29
set session lc_messages="en_GB";
--#
-- source: suite/sys_vars/t/lc_messages_basic.test:46
SELECT @@global.lc_messages;
--#
-- source: suite/sys_vars/t/lc_messages_dir_basic.test:7
set session lc_messages_dir=1;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:35
SET @global_start_value = @@global.lc_time_names;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:38
SET @session_start_value = @@lc_time_names;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:41
SET @session_start_value = @@local.lc_time_names;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:44
SET @session_start_value = @@session.lc_time_names;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:55
SELECT lc_time_names;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:57
SET lc_time_names=ar_AE;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:58
SELECT @@session.lc_time_names;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:61
SET global.lc_time_names=ar_AE;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:63
SET session lc_time_names=ar_AE;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:66
SELECT session lc_time_names;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:70
SELECT global lc_time_names;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:78
SET @@lc_time_names = en_ZA;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:79
SET @@lc_time_names = DEFAULT;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:80
SELECT @@lc_time_names AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:84
SELECT @@global.lc_time_names;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:91
SET @@session.lc_time_names = en_IN;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:95
SELECT @@session.lc_time_names AS res_is_en_IN;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:97
SET @@session.lc_time_names = en_AU;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:99
SELECT @@global.lc_time_names AS res_is_en_NZ;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:101
SELECT @@global.lc_time_names=@@session.lc_time_names AS res_is_false;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:110
SELECT @@lc_time_names = @@session.lc_time_names AS res;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:111
SELECT @@lc_time_names = @@local.lc_time_names AS res;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:118
SET @@lc_time_names = en_US | en_GB ;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:124
SET @@session.lc_time_names=ar_AE;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:126
SET @@session.lc_time_names=ar_BH;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:128
SET @@session.lc_time_names=ar_DZ;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:130
SET @@session.lc_time_names=ar_EG;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:132
SET @@session.lc_time_names=ar_IN;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:134
SET @@session.lc_time_names=ar_IQ;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:136
SET @@session.lc_time_names=ar_JO;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:138
SET @@session.lc_time_names=ar_KW;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:140
SET @@session.lc_time_names=ar_LB;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:142
SET @@session.lc_time_names=ar_LY;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:144
SET @@session.lc_time_names=ar_MA;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:146
SET @@session.lc_time_names=ar_OM;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:148
SET @@session.lc_time_names=ar_QA;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:150
SET @@session.lc_time_names=ar_SA;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:152
SET @@session.lc_time_names=ar_SD;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:154
SET @@session.lc_time_names=ar_SY;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:156
SET @@session.lc_time_names=ar_TN;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:158
SET @@session.lc_time_names=ar_YE;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:160
SET @@session.lc_time_names=be_BY;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:162
SET @@session.lc_time_names=bg_BG;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:164
SET @@session.lc_time_names=ca_ES;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:166
SET @@session.lc_time_names=cs_CZ;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:168
SET @@session.lc_time_names=da_DK;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:170
SET @@session.lc_time_names=de_AT;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:172
SET @@session.lc_time_names=de_BE;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:174
SET @@session.lc_time_names=de_CH;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:176
SET @@session.lc_time_names=de_DE;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:178
SET @@session.lc_time_names=de_LU;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:182
SET @@session.lc_time_names=EE;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:187
SET @@session.lc_time_names=en_AU;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:189
SET @@session.lc_time_names=en_CA;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:191
SET @@session.lc_time_names=en_GB;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:193
SET @@session.lc_time_names=en_IN;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:195
SET @@session.lc_time_names=en_NZ;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:197
SET @@session.lc_time_names=en_PH;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:199
SET @@session.lc_time_names=en_US;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:201
SET @@session.lc_time_names=en_ZA;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:203
SET @@session.lc_time_names=en_ZW;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:205
SET @@session.lc_time_names=es_AR;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:207
SET @@session.lc_time_names=es_BO;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:209
SET @@session.lc_time_names=es_CL;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:211
SET @@session.lc_time_names=es_CO;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:213
SET @@session.lc_time_names=es_CR;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:215
SET @@session.lc_time_names=es_DO;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:217
SET @@session.lc_time_names=es_EC;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:219
SET @@session.lc_time_names=es_ES;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:221
SET @@session.lc_time_names=es_GT;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:223
SET @@session.lc_time_names=es_HN;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:225
SET @@session.lc_time_names=es_MX;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:227
SET @@session.lc_time_names=es_NI;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:229
SET @@session.lc_time_names=es_PA;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:231
SET @@session.lc_time_names=es_PE;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:233
SET @@session.lc_time_names=es_PR;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:235
SET @@session.lc_time_names=es_PY;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:237
SET @@session.lc_time_names=es_SV;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:239
SET @@session.lc_time_names=es_US;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:241
SET @@session.lc_time_names=es_UY;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:243
SET @@session.lc_time_names=es_VE;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:245
SET @@session.lc_time_names=eu_ES;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:247
SET @@session.lc_time_names=fi_FI;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:249
SET @@session.lc_time_names=fo_FO;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:251
SET @@session.lc_time_names=fr_BE;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:253
SET @@session.lc_time_names=fr_CA;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:255
SET @@session.lc_time_names=fr_CH;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:257
SET @@session.lc_time_names=fr_FR;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:259
SET @@session.lc_time_names=fr_LU;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:261
SET @@session.lc_time_names=gl_ES;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:263
SET @@session.lc_time_names=gu_IN;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:265
SET @@session.lc_time_names=he_IL;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:267
SET @@session.lc_time_names=hi_IN;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:269
SET @@session.lc_time_names=hr_HR;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:271
SET @@session.lc_time_names=hu_HU;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:273
SET @@session.lc_time_names=id_ID;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:275
SET @@session.lc_time_names=is_IS;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:277
SET @@session.lc_time_names=it_CH;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:279
SET @@session.lc_time_names=it_IT;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:281
SET @@session.lc_time_names=ja_JP;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:283
SET @@session.lc_time_names=ko_KR;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:285
SET @@session.lc_time_names=lt_LT;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:287
SET @@session.lc_time_names=lv_LV;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:289
SET @@session.lc_time_names=mk_MK;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:291
SET @@session.lc_time_names=mn_MN;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:293
SET @@session.lc_time_names=ms_MY;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:295
SET @@session.lc_time_names=nb_NO;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:297
SET @@session.lc_time_names=nl_BE;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:299
SET @@session.lc_time_names=nl_NL;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:301
SET @@session.lc_time_names=no_NO;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:303
SET @@session.lc_time_names=pl_PL;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:305
SET @@session.lc_time_names=pt_BR;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:307
SET @@session.lc_time_names=pt_PT;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:309
SET @@session.lc_time_names=ro_RO;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:311
SET @@session.lc_time_names=ru_RU;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:313
SET @@session.lc_time_names=ru_UA;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:315
SET @@session.lc_time_names=sk_SK;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:317
SET @@session.lc_time_names=sl_SI;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:319
SET @@session.lc_time_names=sq_AL;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:321
SET @@session.lc_time_names=sr_YU;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:323
SET @@session.lc_time_names=sv_FI;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:325
SET @@session.lc_time_names=sr_RS;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:327
SET @@session.lc_time_names=sv_SE;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:329
SET @@session.lc_time_names=ta_IN;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:331
SET @@session.lc_time_names=te_IN;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:333
SET @@session.lc_time_names=th_TH;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:335
SET @@session.lc_time_names=tr_TR;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:337
SET @@session.lc_time_names=uk_UA;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:339
SET @@session.lc_time_names=ur_PK;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:341
SET @@session.lc_time_names=vi_VN;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:343
SET @@session.lc_time_names=zh_CN;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:345
SET @@session.lc_time_names=zh_HK;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:347
SET @@session.lc_time_names=zh_TW;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:590
SET @@lc_time_names = ur_pk;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:592
SET @@lc_time_names = UR_PK;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:594
SET @@lc_time_names = uR_pK;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:603
SET @@lc_time_names = 0;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:605
SET @@lc_time_names = 1;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:607
SET @@lc_time_names = 2;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:609
SET @@lc_time_names = 3;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:611
SET @@lc_time_names = 10;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:613
SET @@lc_time_names = 50;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:615
SET @@lc_time_names = 100;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:617
SET @@lc_time_names = 101;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:619
SET @@lc_time_names = 107;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:621
SET @@lc_time_names = 108;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:623
SET @@lc_time_names = 109;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:625
SET @@lc_time_names = 110;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:628
SET @@lc_time_names = 111;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:636
SET @@lc_time_names = en_EN;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:638
SET @@lc_time_names = US_en;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:640
SET @@lc_time_names = 1.1;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:642
SET @@lc_time_names = -1;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:644
SET @@lc_time_names = 'en US';
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:646
SET @@lc_time_names = 'enUS';
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:648
SET @@lc_time_names = true;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:649
SELECT @@lc_time_names AS res_with_true;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:650
SET @@lc_time_names = false;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:651
SELECT @@lc_time_names AS res_with_false;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:654
SET @@lc_time_names = ON;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:688
SELECT @@global.lc_time_names = (SELECT VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='lc_time_names') AS res;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:705
SELECT @@lc_time_names = (SELECT VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='lc_time_names') AS res;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:708
SELECT @@local.lc_time_names = (SELECT VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='lc_time_names') AS res;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:711
SELECT @@session.lc_time_names = (SELECT VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='lc_time_names') AS res;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:721
SET @@session.lc_time_names = @session_start_value;
--#
-- source: suite/sys_vars/t/lc_time_names_func.test:55
SET @@session.lc_time_names = 'en_US';
--#
-- source: suite/sys_vars/t/lc_time_names_func.test:56
SELECT DATE_FORMAT('2010-01-01','%W %a %M %b'), DAYNAME('2010-05-05'),MONTHNAME('2010-12-12');
--#
-- source: suite/sys_vars/t/lc_time_names_func.test:59
SET @@session.lc_time_names = 'ar_AE';
--#
-- source: suite/sys_vars/t/lc_time_names_func.test:62
SET @@session.lc_time_names = 'es_ES';
--#
-- source: suite/sys_vars/t/lc_time_names_func.test:65
SET @@session.lc_time_names = 'fi_FI';
--#
-- source: suite/sys_vars/t/lc_time_names_func.test:68
SET @@session.lc_time_names = 'gu_IN';
--#
-- source: suite/sys_vars/t/lc_time_names_func.test:71
SET @@session.lc_time_names = 'it_IT';
--#
-- source: suite/sys_vars/t/lc_time_names_func.test:74
SET @@session.lc_time_names = 'pt_BR';
--#
-- source: suite/sys_vars/t/lc_time_names_func.test:77
SET @@session.lc_time_names = 'ur_PK';
--#
-- source: suite/sys_vars/t/license_basic.test:29
SELECT COUNT(@@GLOBAL.license);
--#
-- source: suite/sys_vars/t/license_basic.test:54
SELECT @@GLOBAL.license = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='license';
--#
-- source: suite/sys_vars/t/license_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='license';
--#
-- source: suite/sys_vars/t/license_basic.test:76
SELECT @@license = @@GLOBAL.license;
--#
-- source: suite/sys_vars/t/license_basic.test:86
SELECT COUNT(@@license);
--#
-- source: suite/sys_vars/t/license_basic.test:90
SELECT COUNT(@@local.license);
--#
-- source: suite/sys_vars/t/license_basic.test:94
SELECT COUNT(@@SESSION.license);
--#
-- source: suite/sys_vars/t/license_basic.test:101
SELECT license;
--#
-- source: suite/sys_vars/t/lo_debug_loop_basic.test:8
select @@global.lock_order_debug_loop;
--#
-- source: suite/sys_vars/t/lo_debug_loop_basic.test:11
select @@session.lock_order_debug_loop;
--#
-- source: suite/sys_vars/t/lo_debug_loop_basic.test:13
show global variables like 'lock_order_debug_loop';
--#
-- source: suite/sys_vars/t/lo_debug_loop_basic.test:15
show session variables like 'lock_order_debug_loop';
--#
-- source: suite/sys_vars/t/lo_debug_loop_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_debug_loop';
--#
-- source: suite/sys_vars/t/lo_debug_loop_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_debug_loop';
--#
-- source: suite/sys_vars/t/lo_debug_loop_basic.test:31
set session lock_order_debug_loop=1;
--#
-- source: suite/sys_vars/t/lo_debug_missing_arc_basic.test:8
select @@global.lock_order_debug_missing_arc;
--#
-- source: suite/sys_vars/t/lo_debug_missing_arc_basic.test:11
select @@session.lock_order_debug_missing_arc;
--#
-- source: suite/sys_vars/t/lo_debug_missing_arc_basic.test:13
show global variables like 'lock_order_debug_missing_arc';
--#
-- source: suite/sys_vars/t/lo_debug_missing_arc_basic.test:15
show session variables like 'lock_order_debug_missing_arc';
--#
-- source: suite/sys_vars/t/lo_debug_missing_arc_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_debug_missing_arc';
--#
-- source: suite/sys_vars/t/lo_debug_missing_arc_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_debug_missing_arc';
--#
-- source: suite/sys_vars/t/lo_debug_missing_arc_basic.test:31
set session lock_order_debug_missing_arc=1;
--#
-- source: suite/sys_vars/t/lo_debug_missing_key_basic.test:8
select @@global.lock_order_debug_missing_key;
--#
-- source: suite/sys_vars/t/lo_debug_missing_key_basic.test:11
select @@session.lock_order_debug_missing_key;
--#
-- source: suite/sys_vars/t/lo_debug_missing_key_basic.test:13
show global variables like 'lock_order_debug_missing_key';
--#
-- source: suite/sys_vars/t/lo_debug_missing_key_basic.test:15
show session variables like 'lock_order_debug_missing_key';
--#
-- source: suite/sys_vars/t/lo_debug_missing_key_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_debug_missing_key';
--#
-- source: suite/sys_vars/t/lo_debug_missing_key_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_debug_missing_key';
--#
-- source: suite/sys_vars/t/lo_debug_missing_key_basic.test:31
set session lock_order_debug_missing_key=1;
--#
-- source: suite/sys_vars/t/lo_debug_missing_unlock_basic.test:8
select @@global.lock_order_debug_missing_unlock;
--#
-- source: suite/sys_vars/t/lo_debug_missing_unlock_basic.test:11
select @@session.lock_order_debug_missing_unlock;
--#
-- source: suite/sys_vars/t/lo_debug_missing_unlock_basic.test:13
show global variables like 'lock_order_debug_missing_unlock';
--#
-- source: suite/sys_vars/t/lo_debug_missing_unlock_basic.test:15
show session variables like 'lock_order_debug_missing_unlock';
--#
-- source: suite/sys_vars/t/lo_debug_missing_unlock_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_debug_missing_unlock';
--#
-- source: suite/sys_vars/t/lo_debug_missing_unlock_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_debug_missing_unlock';
--#
-- source: suite/sys_vars/t/lo_debug_missing_unlock_basic.test:31
set session lock_order_debug_missing_unlock=1;
--#
-- source: suite/sys_vars/t/lo_dependencies_basic.test:8
select @@global.lock_order_dependencies;
--#
-- source: suite/sys_vars/t/lo_dependencies_basic.test:11
select @@session.lock_order_dependencies;
--#
-- source: suite/sys_vars/t/lo_dependencies_basic.test:13
show global variables like 'lock_order_dependencies';
--#
-- source: suite/sys_vars/t/lo_dependencies_basic.test:15
show session variables like 'lock_order_dependencies';
--#
-- source: suite/sys_vars/t/lo_dependencies_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_dependencies';
--#
-- source: suite/sys_vars/t/lo_dependencies_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_dependencies';
--#
-- source: suite/sys_vars/t/lo_dependencies_basic.test:31
set session lock_order_dependencies="foo";
--#
-- source: suite/sys_vars/t/lo_extra_dependencies_basic.test:8
select @@global.lock_order_extra_dependencies;
--#
-- source: suite/sys_vars/t/lo_extra_dependencies_basic.test:11
select @@session.lock_order_extra_dependencies;
--#
-- source: suite/sys_vars/t/lo_extra_dependencies_basic.test:13
show global variables like 'lock_order_extra_dependencies';
--#
-- source: suite/sys_vars/t/lo_extra_dependencies_basic.test:15
show session variables like 'lock_order_extra_dependencies';
--#
-- source: suite/sys_vars/t/lo_extra_dependencies_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_extra_dependencies';
--#
-- source: suite/sys_vars/t/lo_extra_dependencies_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_extra_dependencies';
--#
-- source: suite/sys_vars/t/lo_extra_dependencies_basic.test:31
set session lock_order_extra_dependencies="foo";
--#
-- source: suite/sys_vars/t/lo_output_directory_basic.test:8
select @@global.lock_order_output_directory;
--#
-- source: suite/sys_vars/t/lo_output_directory_basic.test:11
select @@session.lock_order_output_directory;
--#
-- source: suite/sys_vars/t/lo_output_directory_basic.test:13
show global variables like 'lock_order_output_directory';
--#
-- source: suite/sys_vars/t/lo_output_directory_basic.test:15
show session variables like 'lock_order_output_directory';
--#
-- source: suite/sys_vars/t/lo_output_directory_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_output_directory';
--#
-- source: suite/sys_vars/t/lo_output_directory_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_output_directory';
--#
-- source: suite/sys_vars/t/lo_output_directory_basic.test:31
set session lock_order_output_directory="foo";
--#
-- source: suite/sys_vars/t/lo_print_txt_basic.test:8
select @@global.lock_order_print_txt;
--#
-- source: suite/sys_vars/t/lo_print_txt_basic.test:11
select @@session.lock_order_print_txt;
--#
-- source: suite/sys_vars/t/lo_print_txt_basic.test:13
show global variables like 'lock_order_print_txt';
--#
-- source: suite/sys_vars/t/lo_print_txt_basic.test:15
show session variables like 'lock_order_print_txt';
--#
-- source: suite/sys_vars/t/lo_print_txt_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_print_txt';
--#
-- source: suite/sys_vars/t/lo_print_txt_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_print_txt';
--#
-- source: suite/sys_vars/t/lo_print_txt_basic.test:31
set session lock_order_print_txt=1;
--#
-- source: suite/sys_vars/t/lo_trace_loop_basic.test:8
select @@global.lock_order_trace_loop;
--#
-- source: suite/sys_vars/t/lo_trace_loop_basic.test:11
select @@session.lock_order_trace_loop;
--#
-- source: suite/sys_vars/t/lo_trace_loop_basic.test:13
show global variables like 'lock_order_trace_loop';
--#
-- source: suite/sys_vars/t/lo_trace_loop_basic.test:15
show session variables like 'lock_order_trace_loop';
--#
-- source: suite/sys_vars/t/lo_trace_loop_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_trace_loop';
--#
-- source: suite/sys_vars/t/lo_trace_loop_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_trace_loop';
--#
-- source: suite/sys_vars/t/lo_trace_loop_basic.test:31
set session lock_order_trace_loop=1;
--#
-- source: suite/sys_vars/t/lo_trace_missing_arc_basic.test:8
select @@global.lock_order_trace_missing_arc;
--#
-- source: suite/sys_vars/t/lo_trace_missing_arc_basic.test:11
select @@session.lock_order_trace_missing_arc;
--#
-- source: suite/sys_vars/t/lo_trace_missing_arc_basic.test:13
show global variables like 'lock_order_trace_missing_arc';
--#
-- source: suite/sys_vars/t/lo_trace_missing_arc_basic.test:15
show session variables like 'lock_order_trace_missing_arc';
--#
-- source: suite/sys_vars/t/lo_trace_missing_arc_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_trace_missing_arc';
--#
-- source: suite/sys_vars/t/lo_trace_missing_arc_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_trace_missing_arc';
--#
-- source: suite/sys_vars/t/lo_trace_missing_arc_basic.test:31
set session lock_order_trace_missing_arc=1;
--#
-- source: suite/sys_vars/t/lo_trace_missing_key_basic.test:8
select @@global.lock_order_trace_missing_key;
--#
-- source: suite/sys_vars/t/lo_trace_missing_key_basic.test:11
select @@session.lock_order_trace_missing_key;
--#
-- source: suite/sys_vars/t/lo_trace_missing_key_basic.test:13
show global variables like 'lock_order_trace_missing_key';
--#
-- source: suite/sys_vars/t/lo_trace_missing_key_basic.test:15
show session variables like 'lock_order_trace_missing_key';
--#
-- source: suite/sys_vars/t/lo_trace_missing_key_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_trace_missing_key';
--#
-- source: suite/sys_vars/t/lo_trace_missing_key_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_trace_missing_key';
--#
-- source: suite/sys_vars/t/lo_trace_missing_key_basic.test:31
set session lock_order_trace_missing_key=1;
--#
-- source: suite/sys_vars/t/lo_trace_missing_unlock_basic.test:8
select @@global.lock_order_trace_missing_unlock;
--#
-- source: suite/sys_vars/t/lo_trace_missing_unlock_basic.test:11
select @@session.lock_order_trace_missing_unlock;
--#
-- source: suite/sys_vars/t/lo_trace_missing_unlock_basic.test:13
show global variables like 'lock_order_trace_missing_unlock';
--#
-- source: suite/sys_vars/t/lo_trace_missing_unlock_basic.test:15
show session variables like 'lock_order_trace_missing_unlock';
--#
-- source: suite/sys_vars/t/lo_trace_missing_unlock_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_trace_missing_unlock';
--#
-- source: suite/sys_vars/t/lo_trace_missing_unlock_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_trace_missing_unlock';
--#
-- source: suite/sys_vars/t/lo_trace_missing_unlock_basic.test:31
set session lock_order_trace_missing_unlock=1;
--#
-- source: suite/sys_vars/t/local_infile_basic.test:37
SET @start_value = @@global.local_infile;
--#
-- source: suite/sys_vars/t/local_infile_basic.test:47
SELECT @@global.local_infile;
--#
-- source: suite/sys_vars/t/local_infile_basic.test:55
SELECT @@global.local_infile = 1;
--#
-- source: suite/sys_vars/t/local_infile_basic.test:105
SET @@session.local_infile = 1;
--#
-- source: suite/sys_vars/t/local_infile_basic.test:107
SELECT @@session.local_infile = 1;
--#
-- source: suite/sys_vars/t/local_infile_basic.test:116
SELECT IF(@@global.local_infile, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='local_infile';
--#
-- source: suite/sys_vars/t/local_infile_basic.test:148
SELECT @@local_infile = @@global.local_infile;
--#
-- source: suite/sys_vars/t/local_infile_basic.test:157
SET local_infile = 1;
--#
-- source: suite/sys_vars/t/local_infile_basic.test:158
SELECT @@local_infile;
--#
-- source: suite/sys_vars/t/local_infile_basic.test:160
SET global.local_infile = 1;
--#
-- source: suite/sys_vars/t/local_infile_basic.test:162
SELECT global.local_infile;
--#
-- source: suite/sys_vars/t/local_infile_basic.test:164
SELECT local_infile;
--#
-- source: suite/sys_vars/t/local_infile_basic.test:166
SELECT @@session.local_infile;
--#
-- source: suite/sys_vars/t/local_infile_func.test:66
'$MYSQLTEST_VARDIR/std_data/numbers.txt' INTO TABLE test.t1;
--#
-- source: suite/sys_vars/t/lock_order_basic.test:8
select @@global.lock_order;
--#
-- source: suite/sys_vars/t/lock_order_basic.test:11
select @@session.lock_order;
--#
-- source: suite/sys_vars/t/lock_order_basic.test:13
show global variables like 'lock_order';
--#
-- source: suite/sys_vars/t/lock_order_basic.test:15
show session variables like 'lock_order';
--#
-- source: suite/sys_vars/t/lock_order_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order';
--#
-- source: suite/sys_vars/t/lock_order_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order';
--#
-- source: suite/sys_vars/t/lock_order_basic.test:31
set session lock_order=1;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:36
SET @start_global_value = @@global.lock_wait_timeout;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:38
SET @start_session_value = @@session.lock_wait_timeout;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:49
SELECT @@global.lock_wait_timeout;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:51
SET @@session.lock_wait_timeout = 200;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:52
SET @@session.lock_wait_timeout = DEFAULT;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:53
SELECT @@session.lock_wait_timeout;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:62
SELECT @@global.lock_wait_timeout = 31536000;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:63
SET @@session.lock_wait_timeout = @start_session_value;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:64
SELECT @@session.lock_wait_timeout = 31536000;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:86
SET @@session.lock_wait_timeout = 1;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:88
SET @@session.lock_wait_timeout = 50050;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:90
SET @@session.lock_wait_timeout = 65535;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:92
SET @@session.lock_wait_timeout = 31536000;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:130
SET @@session.lock_wait_timeout = 0;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:132
SET @@session.lock_wait_timeout = -2;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:134
SET @@session.lock_wait_timeout = 3176990909;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:136
SET @@session.lock_wait_timeout = 31536001;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:138
SET @@session.lock_wait_timeout = -1024;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:142
SET @@session.lock_wait_timeout = 65532.01;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:145
SET @@session.lock_wait_timeout = ON;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:148
SET @@session.lock_wait_timeout = OFF;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:151
SET @@session.lock_wait_timeout = test;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:154
SET @@session.lock_wait_timeout = ' ';
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:165
SELECT @@global.lock_wait_timeout = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='lock_wait_timeout';
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:177
SELECT @@session.lock_wait_timeout = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='lock_wait_timeout';
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:200
SET @@session.lock_wait_timeout = 11;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:201
SELECT @@lock_wait_timeout = @@global.lock_wait_timeout;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:210
SET @@lock_wait_timeout = 100;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:211
SELECT @@lock_wait_timeout = @@local.lock_wait_timeout;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:212
SELECT @@local.lock_wait_timeout = @@session.lock_wait_timeout;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:221
SELECT @@lock_wait_timeout;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:223
SELECT local.lock_wait_timeout;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:225
SELECT session.lock_wait_timeout;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:227
SELECT lock_wait_timeout = @@session.lock_wait_timeout;
--#
-- source: suite/sys_vars/t/locked_in_memory_basic.test:5
select @@global.locked_in_memory;
--#
-- source: suite/sys_vars/t/locked_in_memory_basic.test:7
select @@session.locked_in_memory;
--#
-- source: suite/sys_vars/t/locked_in_memory_basic.test:8
show global variables like 'locked_in_memory';
--#
-- source: suite/sys_vars/t/locked_in_memory_basic.test:9
show session variables like 'locked_in_memory';
--#
-- source: suite/sys_vars/t/locked_in_memory_basic.test:11
select * from performance_schema.global_variables where variable_name='locked_in_memory';
--#
-- source: suite/sys_vars/t/locked_in_memory_basic.test:12
select * from performance_schema.session_variables where variable_name='locked_in_memory';
--#
-- source: suite/sys_vars/t/locked_in_memory_basic.test:21
set session locked_in_memory=1;
--#
-- source: suite/sys_vars/t/log_bin_basic.test:5
select @@global.log_bin;
--#
-- source: suite/sys_vars/t/log_bin_basic.test:7
select @@session.log_bin;
--#
-- source: suite/sys_vars/t/log_bin_basic.test:8
show global variables like 'log_bin';
--#
-- source: suite/sys_vars/t/log_bin_basic.test:9
show session variables like 'log_bin';
--#
-- source: suite/sys_vars/t/log_bin_basic.test:11
select * from performance_schema.global_variables where variable_name='log_bin';
--#
-- source: suite/sys_vars/t/log_bin_basic.test:12
select * from performance_schema.session_variables where variable_name='log_bin';
--#
-- source: suite/sys_vars/t/log_bin_basic.test:21
set session log_bin=1;
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_basic.test:38
SET @start_global_value = @@global.log_bin_trust_function_creators;
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_basic.test:48
SELECT @@global.log_bin_trust_function_creators;
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_basic.test:56
SELECT @@global.log_bin_trust_function_creators = 'FALSE';
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_basic.test:84
SET @@session.log_bin_trust_function_creators = 0;
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_basic.test:86
SELECT @@session.log_bin_trust_function_creators;
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_basic.test:119
SELECT IF(@@global.log_bin_trust_function_creators, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='log_bin_trust_function_creators';
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_basic.test:125
SELECT IF(@@session.log_bin_trust_function_creators, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='log_bin_trust_function_creators';
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_basic.test:136
SELECT @@log_bin_trust_function_creators = @@global.log_bin_trust_function_creators;
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_basic.test:145
SELECT @@log_bin_trust_function_creators;
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_basic.test:147
SELECT local.log_bin_trust_function_creators;
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_basic.test:149
SELECT session.log_bin_trust_function_creators;
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_basic.test:151
SELECT log_bin_trust_function_creators;
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_func.test:35
SET @start_value= @@global.log_bin_trust_function_creators;
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_func.test:38
CREATE USER tt@localhost;
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_func.test:55
CREATE FUNCTION f1(a INT) RETURNS INT
BEGIN
   IF (a < 3) THEN
    INSERT INTO t2 VALUES (a);
  END IF;
  RETURN 1;
END|
delimiter ;|

--echo 
delimiter;
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_func.test:67
CREATE FUNCTION f1(a INT) RETURNS INT DETERMINISTIC
BEGIN
   IF (a < 3) THEN
    INSERT INTO t2 VALUES (a);
  END IF;
  RETURN 1;
END|
delimiter ;|

connection default;

--echo 
delimiter;
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_func.test:80
CREATE FUNCTION f1(a INT) RETURNS INT DETERMINISTIC
BEGIN
   IF (a < 3) THEN
    INSERT INTO t2 VALUES (a);
  END IF;
  RETURN 1;
END|
delimiter ;|

--echo 
CREATE TABLE t1 (a INT);

--echo 
INSERT INTO t1 VALUES (1),(2),(3);
SELECT f1(a) FROM t1;

--echo 
DROP FUNCTION f1;
DROP TABLE t1;

--echo '#--------------------FN_DYNVARS_063_02-------------------------#'





--echo 
connection default;

--echo 
SET @@global.log_bin_trust_function_creators = 1;

--echo 
connect (test_con2,localhost,tt,,);
connection test_con2;

--echo 
SELECT @@log_bin_trust_function_creators;
SELECT @@sql_log_bin;

--echo 
delimiter;
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_func.test:122
CREATE FUNCTION f1(a INT) RETURNS INT
BEGIN
   IF (a < 3) THEN
    INSERT INTO t2 VALUES (a);
  END IF;
  RETURN 1;
END|
delimiter ;|

--echo 
CREATE TABLE t1 (a INT);

--echo 
INSERT INTO t1 VALUES (1),(2),(3);
SELECT f1(a) FROM t1;

--echo 
DROP FUNCTION f1;

--echo 
DROP TABLE t1,t2;

--echo 
disconnect test_con2;

connection default;

DROP USER tt@localhost;
SET @@global.log_bin_trust_function_creators= @start_value;
--#
-- source: suite/sys_vars/t/log_diagnostic_basic.test:5
select @@global.log_diagnostic;
--#
-- source: suite/sys_vars/t/log_diagnostic_basic.test:7
select @@session.log_diagnostic;
--#
-- source: suite/sys_vars/t/log_diagnostic_basic.test:8
show global variables like 'log_diagnostic';
--#
-- source: suite/sys_vars/t/log_diagnostic_basic.test:9
show session variables like 'log_diagnostic';
--#
-- source: suite/sys_vars/t/log_diagnostic_basic.test:11
select * from performance_schema.global_variables where variable_name='log_diagnostic';
--#
-- source: suite/sys_vars/t/log_diagnostic_basic.test:12
select * from performance_schema.session_variables where variable_name='log_diagnostic';
--#
-- source: suite/sys_vars/t/log_diagnostic_basic.test:21
set session log_diagnostic=1;
--#
-- source: suite/sys_vars/t/log_diagnostic_enable_basic.test:5
select @@global.log_diagnostic_enable;
--#
-- source: suite/sys_vars/t/log_diagnostic_enable_basic.test:7
select @@session.log_diagnostic_enable;
--#
-- source: suite/sys_vars/t/log_diagnostic_enable_basic.test:8
show global variables like 'log_diagnostic_enable';
--#
-- source: suite/sys_vars/t/log_diagnostic_enable_basic.test:9
show session variables like 'log_diagnostic_enable';
--#
-- source: suite/sys_vars/t/log_diagnostic_enable_basic.test:11
select * from performance_schema.global_variables where variable_name='log_diagnostic_enable';
--#
-- source: suite/sys_vars/t/log_diagnostic_enable_basic.test:12
select * from performance_schema.session_variables where variable_name='log_diagnostic_enable';
--#
-- source: suite/sys_vars/t/log_diagnostic_enable_basic.test:21
set session log_diagnostic_enable=1;
--#
-- source: suite/sys_vars/t/log_error_basic.test:4
select @@global.log_error;
--#
-- source: suite/sys_vars/t/log_error_basic.test:6
select @@session.log_error;
--#
-- source: suite/sys_vars/t/log_error_basic.test:7
show global variables like 'log_error';
--#
-- source: suite/sys_vars/t/log_error_basic.test:8
show session variables like 'log_error';
--#
-- source: suite/sys_vars/t/log_error_basic.test:10
select * from performance_schema.global_variables where variable_name='log_error';
--#
-- source: suite/sys_vars/t/log_error_basic.test:11
select * from performance_schema.session_variables where variable_name='log_error';
--#
-- source: suite/sys_vars/t/log_error_basic.test:20
set session log_error=1;
--#
-- source: suite/sys_vars/t/log_error_func.test:8
select (@err_log:=variable_value)*0 from performance_schema.global_variables where variable_name="log_error";
--#
-- source: suite/sys_vars/t/log_error_func.test:10
select instr(@err_log, "some_random_name5435413.err")>0;
--#
-- source: suite/sys_vars/t/log_error_func2.test:10
select instr(@err_log, ".err")>0;
--#
-- source: suite/sys_vars/t/log_error_func3.test:6
select variable_value from performance_schema.global_variables where variable_name="log_error";
--#
-- source: suite/sys_vars/t/log_error_suppression_list_basic.test:18
SELECT @@global.log_error_suppression_list INTO @old_sl;
--#
-- source: suite/sys_vars/t/log_error_suppression_list_basic.test:98
SET @save_log_services=@@global.log_error_services;
--#
-- source: suite/sys_vars/t/log_error_suppression_list_basic.test:106
SET SESSION log_error_suppression_list='10000';
--#
-- source: suite/sys_vars/t/log_error_suppression_list_basic.test:107
SELECT @@log_error_suppression_list;
--#
-- source: suite/sys_vars/t/log_error_suppression_list_basic.test:110
SET @@log_error_suppression_list='10000';
--#
-- source: suite/sys_vars/t/log_error_suppression_list_basic.test:115
SHOW VARIABLES LIKE 'log%suppress%';
--#
-- source: suite/sys_vars/t/log_error_suppression_list_basic.test:116
SELECT * FROM performance_schema.global_variables
  WHERE VARIABLE_NAME = 'log_error_suppression_list';
--#
-- source: suite/sys_vars/t/log_error_suppression_list_basic.test:119
SELECT * FROM performance_schema.variables_info
  WHERE VARIABLE_NAME = 'log_error_suppression_list';
--#
-- source: suite/sys_vars/t/log_output_basic.test:37
SET @start_value = @@global.log_output;
--#
-- source: suite/sys_vars/t/log_output_basic.test:48
SELECT @@global.log_output;
--#
-- source: suite/sys_vars/t/log_output_basic.test:136
SET @@log_output = 0;
--#
-- source: suite/sys_vars/t/log_output_basic.test:138
SELECT @@session.log_output;
--#
-- source: suite/sys_vars/t/log_output_basic.test:147
SELECT @@log_output = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='log_output';
--#
-- source: suite/sys_vars/t/log_output_basic.test:205
SET log_output = ON;
--#
-- source: suite/sys_vars/t/log_output_func.test:27
SET @start_value= @@global.log_output;
--#
-- source: suite/sys_vars/t/log_output_func.test:28
SET @start_general_log= @@global.general_log;
--#
-- source: suite/sys_vars/t/log_output_func.test:29
SET @start_general_log_file= @@global.general_log_file;
--#
-- source: suite/sys_vars/t/log_output_func.test:84
SELECT count(*)>4 FROM mysql.general_log;
--#
-- source: suite/sys_vars/t/log_queries_not_using_indexes_basic.test:23
SET @start_value= @@global.log_queries_not_using_indexes;
--#
-- source: suite/sys_vars/t/log_queries_not_using_indexes_basic.test:29
SELECT @@global.log_queries_not_using_indexes;
--#
-- source: suite/sys_vars/t/log_queries_not_using_indexes_basic.test:43
SET @goodvar= TRUE;
--#
-- source: suite/sys_vars/t/log_queries_not_using_indexes_basic.test:84
SET @badvar= 'true';
--#
-- source: suite/sys_vars/t/log_queries_not_using_indexes_basic.test:92
SET log_queries_not_using_indexes= TRUE;
--#
-- source: suite/sys_vars/t/log_queries_not_using_indexes_basic.test:95
SET SESSION log_queries_not_using_indexes= TRUE;
--#
-- source: suite/sys_vars/t/log_queries_not_using_indexes_basic.test:98
SET @@session.log_queries_not_using_indexes= TRUE;
--#
-- source: suite/sys_vars/t/log_queries_not_using_indexes_basic.test:101
SET LOCAL log_queries_not_using_indexes= TRUE;
--#
-- source: suite/sys_vars/t/log_queries_not_using_indexes_basic.test:104
SET @@global log_queries_not_using_indexes= TRUE;
--#
-- source: suite/sys_vars/t/log_queries_not_using_indexes_basic.test:107
SET @@SESSION log_queries_not_using_indexes= TRUE;
--#
-- source: suite/sys_vars/t/log_raw_basic.test:4
SHOW VARIABLES LIKE 'log_raw';
--#
-- source: suite/sys_vars/t/log_slow_admin_statements_basic.test:23
SET @start_value= @@global.log_slow_admin_statements;
--#
-- source: suite/sys_vars/t/log_slow_admin_statements_basic.test:29
SELECT @@global.log_slow_admin_statements;
--#
-- source: suite/sys_vars/t/log_slow_admin_statements_basic.test:92
SET log_slow_admin_statements= TRUE;
--#
-- source: suite/sys_vars/t/log_slow_admin_statements_basic.test:95
SET SESSION log_slow_admin_statements= TRUE;
--#
-- source: suite/sys_vars/t/log_slow_admin_statements_basic.test:98
SET @@session.log_slow_admin_statements= TRUE;
--#
-- source: suite/sys_vars/t/log_slow_admin_statements_basic.test:101
SET LOCAL log_slow_admin_statements= TRUE;
--#
-- source: suite/sys_vars/t/log_slow_admin_statements_basic.test:104
SET @@global log_slow_admin_statements= TRUE;
--#
-- source: suite/sys_vars/t/log_slow_admin_statements_basic.test:107
SET @@SESSION log_slow_admin_statements= TRUE;
--#
-- source: suite/sys_vars/t/log_slow_admin_statements_func.test:6
SET @old_log_slow_admin_statements= @@global.log_slow_admin_statements;
--#
-- source: suite/sys_vars/t/log_slow_admin_statements_func.test:9
CREATE TABLE log_slow_admin_statements (
        i INT PRIMARY KEY AUTO_INCREMENT,
        j VARCHAR(255)
) ENGINE=InnoDB;
--#
-- source: suite/sys_vars/t/log_slow_admin_statements_func.test:21
ALTER TABLE log_slow_admin_statements ADD COLUMN k INT DEFAULT 17;
--#
-- source: suite/sys_vars/t/log_slow_admin_statements_func.test:26
CREATE PROCEDURE add_rows()
BEGIN
  DECLARE count INT;
  SET count = 1;
  INSERT INTO log_slow_admin_statements(j) values (REPEAT('A', 255));
  WHILE count <= 15 DO
    INSERT INTO log_slow_admin_statements(j) SELECT j FROM log_slow_admin_statements;
    SET count = count + 1;
  END WHILE;
END
$

DELIMITER ;$

CALL add_rows();

ANALYZE TABLE log_slow_admin_statements;
OPTIMIZE TABLE log_slow_admin_statements;
CHECK TABLE log_slow_admin_statements EXTENDED;

echo Administrative sql statements must not be logged;
SELECT count(sql_text)= 0 FROM mysql.slow_log
       WHERE sql_text LIKE '%TABLE log_slow_admin_statements%';


SET GLOBAL log_slow_admin_statements = on;

DROP TABLE log_slow_admin_statements;
CREATE TABLE log_slow_admin_statements (
        i INT PRIMARY KEY AUTO_INCREMENT,
        j VARCHAR(255)
) ENGINE=InnoDB;


CALL add_rows();

ANALYZE TABLE log_slow_admin_statements;
OPTIMIZE TABLE log_slow_admin_statements;
CHECK TABLE log_slow_admin_statements EXTENDED;

echo At least one administrativ sql statement must be logged in slow query log;
SELECT count(sql_text)> 0 FROM mysql.slow_log
       WHERE sql_text LIKE '%TABLE log_slow_admin_statements%';

SET @@global.log_output=                @old_log_output;
SET @@global.slow_query_log=            @old_slow_query_log;
SET @@session.long_query_time=          @old_long_query_time;
SET @@global.log_slow_admin_statements= @old_log_slow_admin_statements;

DROP PROCEDURE add_rows;
DROP TABLE log_slow_admin_statements;
TRUNCATE TABLE mysql.slow_log;
TRUNCATE TABLE mysql.general_log;
--#
-- source: suite/sys_vars/t/log_slow_extra_basic.test:6
SELECT @@global.log_slow_extra INTO @old_lse;
--#
-- source: suite/sys_vars/t/log_slow_extra_basic.test:7
SELECT @@global.log_output     INTO @old_lo;
--#
-- source: suite/sys_vars/t/log_slow_extra_basic.test:8
SELECT @@global.slow_query_log INTO @old_sql;
--#
-- source: suite/sys_vars/t/log_slow_extra_basic.test:28
SET SESSION log_slow_extra=0;
--#
-- source: suite/sys_vars/t/log_slow_extra_basic.test:36
SELECT @@global.log_slow_extra;
--#
-- source: suite/sys_vars/t/log_slow_extra_basic.test:54
SELECT @@global.log_slow_extra INTO @old;
--#
-- source: suite/sys_vars/t/log_slow_extra_basic.test:57
SELECT @@global.log_slow_extra!=@old;
--#
-- source: suite/sys_vars/t/log_statements_unsafe_for_binlog_basic.test:23
SET @start_value= @@global.log_statements_unsafe_for_binlog;
--#
-- source: suite/sys_vars/t/log_statements_unsafe_for_binlog_basic.test:29
SELECT @@global.log_statements_unsafe_for_binlog;
--#
-- source: suite/sys_vars/t/log_statements_unsafe_for_binlog_basic.test:92
SET log_statements_unsafe_for_binlog= TRUE;
--#
-- source: suite/sys_vars/t/log_statements_unsafe_for_binlog_basic.test:95
SET SESSION log_statements_unsafe_for_binlog= TRUE;
--#
-- source: suite/sys_vars/t/log_statements_unsafe_for_binlog_basic.test:98
SET @@session.log_statements_unsafe_for_binlog= TRUE;
--#
-- source: suite/sys_vars/t/log_statements_unsafe_for_binlog_basic.test:101
SET LOCAL log_statements_unsafe_for_binlog= TRUE;
--#
-- source: suite/sys_vars/t/log_statements_unsafe_for_binlog_basic.test:104
SET @@global log_statements_unsafe_for_binlog= TRUE;
--#
-- source: suite/sys_vars/t/log_statements_unsafe_for_binlog_basic.test:107
SET @@SESSION log_statements_unsafe_for_binlog= TRUE;
--#
-- source: suite/sys_vars/t/log_throttle_qni_basic.test:23
SET @start_value= @@global.log_throttle_queries_not_using_indexes;
--#
-- source: suite/sys_vars/t/log_throttle_qni_basic.test:26
SELECT @@global.log_throttle_queries_not_using_indexes;
--#
-- source: suite/sys_vars/t/log_throttle_qni_basic.test:50
SET SESSION log_throttle_queries_not_using_indexes= 0;
--#
-- source: suite/sys_vars/t/log_throttle_qni_basic.test:53
SET LOCAL log_throttle_queries_not_using_indexes= 0;
--#
-- source: suite/sys_vars/t/log_timestamps_basic.test:11
SET SESSION log_timestamps=UTC;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:37
SET @start_global_value = @@global.long_query_time;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:39
SET @start_session_value = @@session.long_query_time;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:52
SET @@session.long_query_time = 200;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:53
SET @@session.long_query_time = DEFAULT;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:54
SELECT @@session.long_query_time;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:63
SELECT @@global.long_query_time = 10;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:66
SELECT @@session.long_query_time = 10;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:91
SET @@session.long_query_time = 0;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:93
SET @@session.long_query_time = 1;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:95
SET @@session.long_query_time = 50050;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:97
SET @@session.long_query_time = 31536000;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:99
SET @@session.long_query_time = 65550;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:122
SET @@session.long_query_time = 100000000000;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:124
SET @@session.long_query_time = -2;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:127
SET @@session.long_query_time = 65530.34;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:131
SET @@session.long_query_time = test;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:134
SET @@session.long_query_time = ' ';
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:146
SELECT @@global.long_query_time = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='long_query_time';
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:157
SELECT @@session.long_query_time = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='long_query_time';
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:180
SELECT @@long_query_time = @@global.long_query_time;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:188
SET @@long_query_time = 100;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:189
SELECT @@long_query_time = @@local.long_query_time;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:190
SELECT @@local.long_query_time = @@session.long_query_time;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:198
SET long_query_time = 1;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:199
SELECT @@long_query_time;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:201
SELECT local.long_query_time;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:203
SELECT session.long_query_time;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:205
SELECT long_query_time = @@session.long_query_time;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:214
SET @@session.long_query_time = @start_session_value;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:37
SET @start_global_value = @@global.low_priority_updates;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:39
SET @start_session_value = @@session.low_priority_updates;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:50
SELECT @@global.low_priority_updates;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:52
SET @@session.low_priority_updates = ON;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:53
SET @@session.low_priority_updates = DEFAULT;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:54
SELECT @@session.low_priority_updates;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:63
SELECT @@global.low_priority_updates = 'FALSE';
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:66
SELECT @@session.low_priority_updates = 'FALSE';
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:96
SET @@session.low_priority_updates = OFF;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:98
SET @@session.low_priority_updates = 0;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:100
SET @@session.low_priority_updates = 1;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:102
SET @@session.low_priority_updates = TRUE;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:104
SET @@session.low_priority_updates = FALSE;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:131
SET @@session.low_priority_updates = ONN;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:133
SET @@session.low_priority_updates = ONF;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:135
SET @@session.low_priority_updates = OF;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:137
SET @@session.low_priority_updates = 'OFN';
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:139
SET @@session.low_priority_updates = -2;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:141
SET @@session.low_priority_updates = 65530.34;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:143
SET @@session.low_priority_updates = 65550;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:146
SET @@session.low_priority_updates = test;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:156
SELECT IF(@@global.low_priority_updates, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='low_priority_updates';
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:167
SELECT IF(@@session.low_priority_updates, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='low_priority_updates';
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:178
SET @@low_priority_updates = FALSE;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:180
SELECT @@low_priority_updates = @@global.low_priority_updates;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:189
SET @@low_priority_updates = ON;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:190
SELECT @@low_priority_updates = @@local.low_priority_updates;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:191
SELECT @@local.low_priority_updates = @@session.low_priority_updates;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:199
SET low_priority_updates = 1;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:200
SELECT @@low_priority_updates;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:202
SELECT local.low_priority_updates;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:204
SELECT session.low_priority_updates;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:206
SELECT low_priority_updates = @@session.low_priority_updates;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:215
SET @@session.low_priority_updates = @start_session_value;
--#
-- source: suite/sys_vars/t/lower_case_file_system_basic.test:7
select @@global.lower_case_file_system=2;
--#
-- source: suite/sys_vars/t/lower_case_file_system_basic.test:9
select @@session.lower_case_file_system;
--#
-- source: suite/sys_vars/t/lower_case_file_system_basic.test:12
SELECT @@global.lower_case_file_system in (0,1);
--#
-- source: suite/sys_vars/t/lower_case_file_system_basic.test:16
SELECT IF(@@global.lower_case_file_system, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='lower_case_file_system';
--#
-- source: suite/sys_vars/t/lower_case_file_system_basic.test:23
SELECT IF(@@global.lower_case_file_system, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='lower_case_file_system';
--#
-- source: suite/sys_vars/t/lower_case_file_system_basic.test:34
set session lower_case_file_system=1;
--#
-- source: suite/sys_vars/t/lower_case_table_names_basic.test:8
select @@global.lower_case_table_names=20;
--#
-- source: suite/sys_vars/t/lower_case_table_names_basic.test:10
select @@session.lower_case_table_names;
--#
-- source: suite/sys_vars/t/lower_case_table_names_basic.test:13
SELECT @@global.lower_case_table_names in (0,1,2);
--#
-- source: suite/sys_vars/t/lower_case_table_names_basic.test:17
SELECT @@global.lower_case_table_names = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='lower_case_table_names';
--#
-- source: suite/sys_vars/t/lower_case_table_names_basic.test:35
set session lower_case_table_names=1;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:37
SET @start_global_value = @@global.max_allowed_packet;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:58
SET @@session.max_allowed_packet = 20000;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:60
SET @@session.max_allowed_packet = DEFAULT;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:61
SELECT @@session.max_allowed_packet;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:70
SELECT @@global.max_allowed_packet = 67108864;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:93
SET @@session.max_allowed_packet = 1024;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:96
SET @@session.max_allowed_packet = 1025;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:99
SET @@session.max_allowed_packet = 65535;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:102
SET @@session.max_allowed_packet = 1073741824;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:105
SET @@session.max_allowed_packet = 1073741823;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:135
SET @@session.max_allowed_packet = 0;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:138
SET @@session.max_allowed_packet = 1023;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:141
SET @@session.max_allowed_packet = -2;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:144
SET @@session.max_allowed_packet = 65530.34;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:146
SET @@session.max_allowed_packet = 10737418241;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:150
SET @@session.max_allowed_packet = test;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:153
SET @@session.max_allowed_packet = ' ';
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:164
SELECT @@global.max_allowed_packet = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='max_allowed_packet';
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:175
SELECT @@session.max_allowed_packet = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='max_allowed_packet';
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:198
SELECT @@max_allowed_packet = @@global.max_allowed_packet;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:207
SET @@max_allowed_packet = 100000;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:208
SELECT @@max_allowed_packet = @@local.max_allowed_packet;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:209
SELECT @@local.max_allowed_packet = @@session.max_allowed_packet;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:218
SET max_allowed_packet = 1024;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:219
SELECT @@max_allowed_packet;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:221
SELECT local.max_allowed_packet;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:223
SELECT session.max_allowed_packet;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:225
SELECT max_allowed_packet = @@session.max_allowed_packet;
--#
-- source: suite/sys_vars/t/max_allowed_packet_func.test:25
SET @start_max_allowed_packet= @@global.max_allowed_packet;
--#
-- source: suite/sys_vars/t/max_allowed_packet_func.test:26
SET @start_value= @@global.net_buffer_length;
--#
-- source: suite/sys_vars/t/max_allowed_packet_func.test:37
CREATE TABLE t1
(
id INT NOT NULL auto_increment,
PRIMARY KEY (id),
name BLOB
);
--#
-- source: suite/sys_vars/t/max_allowed_packet_func.test:56
SET @@session.net_buffer_length = 1024;
--#
-- source: suite/sys_vars/t/max_allowed_packet_func.test:57
SELECT @@session.net_buffer_length;
--#
-- source: suite/sys_vars/t/max_allowed_packet_func.test:78
INSERT into t1(name) values("aaassssssssddddddddffffffgggggggg, askdlfjalsdkjfalksdjflaksdjfalkjdflaksjdflakjdflajsflajflajdfalsjfdlajfladjslfajdflajdsflajsflakjsdfla;kjflsdjkf;aljfa;lkdsfjla;sjlkajffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllakjsdffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa;;;;;;;;;;;;;;;;;;;;;;;;;;;dsklfjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjkljffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdkskkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk");
--#
-- source: suite/sys_vars/t/max_binlog_cache_size_basic.test:42
SET @start_max_binlog_cache_size = @@global.max_binlog_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_cache_size_basic.test:43
SELECT @start_max_binlog_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_cache_size_basic.test:44
SET @start_binlog_cache_size = @@global.binlog_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_cache_size_basic.test:45
SELECT @start_binlog_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_cache_size_basic.test:55
SELECT @@global.max_binlog_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_cache_size_basic.test:64
SELECT @@global.max_binlog_cache_size = 4294967295;
--#
-- source: suite/sys_vars/t/max_binlog_cache_size_basic.test:121
SET @@session.max_binlog_cache_size = 4096;
--#
-- source: suite/sys_vars/t/max_binlog_cache_size_basic.test:123
SELECT @@session.max_binlog_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_cache_size_basic.test:132
SELECT @@global.max_binlog_cache_size = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='max_binlog_cache_size';
--#
-- source: suite/sys_vars/t/max_binlog_cache_size_basic.test:136
SELECT @@max_binlog_cache_size = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='max_binlog_cache_size';
--#
-- source: suite/sys_vars/t/max_binlog_cache_size_basic.test:159
SELECT @@max_binlog_cache_size = @@global.max_binlog_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_cache_size_basic.test:168
SET max_binlog_cache_size = 6000;
--#
-- source: suite/sys_vars/t/max_binlog_cache_size_basic.test:171
SET local.max_binlog_cache_size = 7000;
--#
-- source: suite/sys_vars/t/max_binlog_cache_size_basic.test:173
SELECT local.max_binlog_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_cache_size_basic.test:175
SET global.max_binlog_cache_size = 8000;
--#
-- source: suite/sys_vars/t/max_binlog_cache_size_basic.test:177
SELECT global.max_binlog_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_cache_size_basic.test:179
SELECT max_binlog_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_size_basic.test:55
SELECT @@global.max_binlog_size = 1073741824;
--#
-- source: suite/sys_vars/t/max_binlog_size_basic.test:109
SET @@session.max_binlog_size = 4096;
--#
-- source: suite/sys_vars/t/max_binlog_size_basic.test:111
SELECT @@session.max_binlog_size;
--#
-- source: suite/sys_vars/t/max_binlog_size_basic.test:120
SELECT @@global.max_binlog_size = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='max_binlog_size';
--#
-- source: suite/sys_vars/t/max_binlog_size_basic.test:124
SELECT @@max_binlog_size = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='max_binlog_size';
--#
-- source: suite/sys_vars/t/max_binlog_size_basic.test:147
SELECT @@max_binlog_size = @@global.max_binlog_size;
--#
-- source: suite/sys_vars/t/max_binlog_size_basic.test:156
SET max_binlog_size = 6000;
--#
-- source: suite/sys_vars/t/max_binlog_size_basic.test:157
SELECT @@max_binlog_size;
--#
-- source: suite/sys_vars/t/max_binlog_size_basic.test:159
SET local.max_binlog_size = 7000;
--#
-- source: suite/sys_vars/t/max_binlog_size_basic.test:161
SELECT local.max_binlog_size;
--#
-- source: suite/sys_vars/t/max_binlog_size_basic.test:163
SET global.max_binlog_size = 8000;
--#
-- source: suite/sys_vars/t/max_binlog_size_basic.test:165
SELECT global.max_binlog_size;
--#
-- source: suite/sys_vars/t/max_binlog_size_basic.test:167
SELECT max_binlog_size;
--#
-- source: suite/sys_vars/t/max_binlog_stmt_cache_size_basic.test:42
SET @start_max_binlog_stmt_cache_size = @@global.max_binlog_stmt_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_stmt_cache_size_basic.test:43
SELECT @start_max_binlog_stmt_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_stmt_cache_size_basic.test:44
SET @start_binlog_stmt_cache_size = @@global.binlog_stmt_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_stmt_cache_size_basic.test:45
SELECT @start_binlog_stmt_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_stmt_cache_size_basic.test:55
SELECT @@global.max_binlog_stmt_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_stmt_cache_size_basic.test:64
SELECT @@global.max_binlog_stmt_cache_size = 4294967295;
--#
-- source: suite/sys_vars/t/max_binlog_stmt_cache_size_basic.test:119
SET @@session.max_binlog_stmt_cache_size = 4096;
--#
-- source: suite/sys_vars/t/max_binlog_stmt_cache_size_basic.test:121
SELECT @@session.max_binlog_stmt_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_stmt_cache_size_basic.test:130
SELECT @@global.max_binlog_stmt_cache_size = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='max_binlog_stmt_cache_size';
--#
-- source: suite/sys_vars/t/max_binlog_stmt_cache_size_basic.test:134
SELECT @@max_binlog_stmt_cache_size = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='max_binlog_stmt_cache_size';
--#
-- source: suite/sys_vars/t/max_binlog_stmt_cache_size_basic.test:157
SELECT @@max_binlog_stmt_cache_size = @@global.max_binlog_stmt_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_stmt_cache_size_basic.test:166
SET max_binlog_stmt_cache_size = 6000;
--#
-- source: suite/sys_vars/t/max_binlog_stmt_cache_size_basic.test:167
SELECT @@max_binlog_stmt_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_stmt_cache_size_basic.test:169
SET local.max_binlog_stmt_cache_size = 7000;
--#
-- source: suite/sys_vars/t/max_binlog_stmt_cache_size_basic.test:171
SELECT local.max_binlog_stmt_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_stmt_cache_size_basic.test:173
SET global.max_binlog_stmt_cache_size = 8000;
--#
-- source: suite/sys_vars/t/max_binlog_stmt_cache_size_basic.test:175
SELECT global.max_binlog_stmt_cache_size;
--#
-- source: suite/sys_vars/t/max_binlog_stmt_cache_size_basic.test:177
SELECT max_binlog_stmt_cache_size;
--#
-- source: suite/sys_vars/t/max_connect_errors_basic.test:41
SET @start_value = @@global.max_connect_errors;
--#
-- source: suite/sys_vars/t/max_connect_errors_basic.test:52
SELECT @@global.max_connect_errors;
--#
-- source: suite/sys_vars/t/max_connect_errors_basic.test:60
SELECT @@global.max_connect_errors = 100;
--#
-- source: suite/sys_vars/t/max_connect_errors_basic.test:139
SET @@session.max_connect_errors = 4096;
--#
-- source: suite/sys_vars/t/max_connect_errors_basic.test:141
SELECT @@session.max_connect_errors;
--#
-- source: suite/sys_vars/t/max_connect_errors_basic.test:150
SELECT @@global.max_connect_errors = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='max_connect_errors';
--#
-- source: suite/sys_vars/t/max_connect_errors_basic.test:154
SELECT @@max_connect_errors = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='max_connect_errors';
--#
-- source: suite/sys_vars/t/max_connect_errors_basic.test:177
SELECT @@max_connect_errors = @@global.max_connect_errors;
--#
-- source: suite/sys_vars/t/max_connect_errors_basic.test:186
SET max_connect_errors = 6000;
--#
-- source: suite/sys_vars/t/max_connect_errors_basic.test:187
SELECT @@max_connect_errors;
--#
-- source: suite/sys_vars/t/max_connect_errors_basic.test:189
SET local.max_connect_errors = 7000;
--#
-- source: suite/sys_vars/t/max_connect_errors_basic.test:191
SELECT local.max_connect_errors;
--#
-- source: suite/sys_vars/t/max_connect_errors_basic.test:193
SET global.max_connect_errors = 8000;
--#
-- source: suite/sys_vars/t/max_connect_errors_basic.test:195
SELECT global.max_connect_errors;
--#
-- source: suite/sys_vars/t/max_connect_errors_basic.test:197
SELECT max_connect_errors;
--#
-- source: suite/sys_vars/t/max_connections_basic.test:37
SET @start_value = @@global.max_connections;
--#
-- source: suite/sys_vars/t/max_connections_basic.test:56
SELECT @@global.max_connections = 151;
--#
-- source: suite/sys_vars/t/max_connections_basic.test:112
SET @@session.max_connections = 4096;
--#
-- source: suite/sys_vars/t/max_connections_basic.test:114
SELECT @@session.max_connections;
--#
-- source: suite/sys_vars/t/max_connections_basic.test:123
SELECT @@global.max_connections = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='max_connections';
--#
-- source: suite/sys_vars/t/max_connections_basic.test:127
SELECT @@max_connections = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='max_connections';
--#
-- source: suite/sys_vars/t/max_connections_basic.test:150
SELECT @@max_connections = @@global.max_connections;
--#
-- source: suite/sys_vars/t/max_connections_basic.test:159
SET max_connections = 6000;
--#
-- source: suite/sys_vars/t/max_connections_basic.test:160
SELECT @@max_connections;
--#
-- source: suite/sys_vars/t/max_connections_basic.test:162
SET local.max_connections = 7000;
--#
-- source: suite/sys_vars/t/max_connections_basic.test:164
SELECT local.max_connections;
--#
-- source: suite/sys_vars/t/max_connections_basic.test:166
SET global.max_connections = 8000;
--#
-- source: suite/sys_vars/t/max_connections_basic.test:168
SELECT global.max_connections;
--#
-- source: suite/sys_vars/t/max_connections_basic.test:170
SELECT max_connections;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:37
SET @start_global_value = @@global.max_delayed_threads;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:39
SET @start_session_value = @@session.max_delayed_threads;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:50
SELECT @@global.max_delayed_threads;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:53
SET @@session.max_delayed_threads = 1000;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:54
SET @@session.max_delayed_threads = DEFAULT;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:55
SELECT @@session.max_delayed_threads;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:64
SELECT @@global.max_delayed_threads = 20;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:67
SELECT @@session.max_delayed_threads = 20;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:93
SET @@session.max_delayed_threads = 1;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:96
SET @@session.max_delayed_threads = 1025;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:99
SET @@session.max_delayed_threads = 0;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:102
SET @@session.max_delayed_threads = 16384;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:105
SET @@session.max_delayed_threads = 16383;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:133
SET @@session.max_delayed_threads = 16385;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:135
SET @@session.max_delayed_threads = -1;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:137
SET @@session.max_delayed_threads = -2;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:139
SET @@session.max_delayed_threads = -1024;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:143
SET @@session.max_delayed_threads = 65530.34;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:145
SET @@session.max_delayed_threads = 10737418241;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:148
SET @@session.max_delayed_threads = test;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:151
SET @@session.max_delayed_threads = ' ';
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:161
SELECT VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='max_delayed_threads'
into @tmp;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:167
SELECT @@global.max_delayed_threads = @tmp;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:175
SELECT VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='max_delayed_threads'
into @tmp;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:181
SELECT @@session.max_delayed_threads = @tmp;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:200
SELECT @@max_delayed_threads = @@global.max_delayed_threads;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:209
SET @@max_delayed_threads = 100000;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:210
SELECT @@max_delayed_threads = @@local.max_delayed_threads;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:211
SELECT @@local.max_delayed_threads = @@session.max_delayed_threads;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:220
SET max_delayed_threads = 1024;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:221
SELECT @@max_delayed_threads;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:223
SELECT local.max_delayed_threads;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:225
SELECT session.max_delayed_threads;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:227
SELECT max_delayed_threads = @@session.max_delayed_threads;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:239
SET @@session.max_delayed_threads = 2048;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:257
SET @@session.max_delayed_threads = @start_session_value;
--#
-- source: suite/sys_vars/t/max_digest_length_basic.test:6
select @@global.max_digest_length;
--#
-- source: suite/sys_vars/t/max_digest_length_basic.test:9
select @@session.max_digest_length;
--#
-- source: suite/sys_vars/t/max_digest_length_basic.test:11
show global variables like 'max_digest_length';
--#
-- source: suite/sys_vars/t/max_digest_length_basic.test:13
show session variables like 'max_digest_length';
--#
-- source: suite/sys_vars/t/max_digest_length_basic.test:16
select * from performance_schema.global_variables
  where variable_name='max_digest_length';
--#
-- source: suite/sys_vars/t/max_digest_length_basic.test:19
select * from performance_schema.session_variables
  where variable_name='max_digest_length';
--#
-- source: suite/sys_vars/t/max_digest_length_basic.test:31
set session max_digest_length=1;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:50
SELECT @@global.max_error_count;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:52
SET @@session.max_error_count = 20000;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:54
SELECT @@session.max_error_count;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:63
SELECT @@global.max_error_count = 1024;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:66
SELECT @@session.max_error_count = 1024;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:91
SET @@session.max_error_count = 1;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:93
SET @@session.max_error_count = 65535;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:95
SET @@session.max_error_count = 65534;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:122
SET @@session.max_error_count = -1;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:124
SET @@session.max_error_count = 65536;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:126
SET @@session.max_error_count = -2;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:128
SET @@session.max_error_count = -1024;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:132
SET @@session.max_error_count = 65530.34;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:133
SET @@session.max_error_count = 10737418241;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:137
SET @@session.max_error_count = test;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:140
SET @@session.max_error_count = ' ';
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:151
SELECT @@global.max_error_count = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='max_error_count';
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:162
SELECT @@session.max_error_count = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='max_error_count';
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:185
SELECT @@max_error_count = @@global.max_error_count;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:193
SET @@max_error_count = 60000;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:194
SELECT @@max_error_count = @@local.max_error_count;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:195
SELECT @@local.max_error_count = @@session.max_error_count;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:203
SET max_error_count = 1024;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:204
SELECT @@max_error_count;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:206
SELECT local.max_error_count;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:208
SELECT session.max_error_count;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:210
SELECT max_error_count = @@session.max_error_count;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:222
SET @@session.max_error_count = 2048;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:241
SET @@session.max_error_count = @start_session_value;
--#
-- source: suite/sys_vars/t/max_execution_time_basic.test:5
SELECT @@global.max_execution_time, @@session.max_execution_time;
--#
-- source: suite/sys_vars/t/max_execution_time_basic.test:9
SET @start_global_value= @@global.max_execution_time;
--#
-- source: suite/sys_vars/t/max_execution_time_basic.test:12
SET @start_session_value = @@session.max_execution_time;
--#
-- source: suite/sys_vars/t/max_execution_time_basic.test:17
SET @@session.max_execution_time = 20000;
--#
-- source: suite/sys_vars/t/max_execution_time_basic.test:18
SET @@session.max_execution_time = DEFAULT;
--#
-- source: suite/sys_vars/t/max_execution_time_basic.test:19
SELECT @@session.max_execution_time;
--#
-- source: suite/sys_vars/t/max_execution_time_basic.test:28
SELECT @@global.max_execution_time = 28800;
--#
-- source: suite/sys_vars/t/max_execution_time_basic.test:31
SELECT @@session.max_execution_time = 28800;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:37
SET @start_global_value = @@global.max_heap_table_size;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:39
SET @start_session_value = @@session.max_heap_table_size;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:52
SET @@session.max_heap_table_size = 1677721610;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:53
SET @@session.max_heap_table_size = DEFAULT;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:63
SELECT @@global.max_heap_table_size = 16777216;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:66
SELECT @@session.max_heap_table_size = 16777216;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:90
SET @@session.max_heap_table_size = 16384;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:92
SET @@session.max_heap_table_size = 16385;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:94
SET @@session.max_heap_table_size = 65535;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:96
SET @@session.max_heap_table_size = 4294967294;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:98
SET @@session.max_heap_table_size = 4294967295;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:126
SET @@session.max_heap_table_size = -1;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:128
SET @@session.max_heap_table_size = 16383;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:130
SET @@session.max_heap_table_size = 4294967296;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:133
SET @@session.max_heap_table_size = 65530.34;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:134
SET @@session.max_heap_table_size = 10737418241;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:138
SET @@session.max_heap_table_size = test;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:141
SET @@session.max_heap_table_size = ' ';
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:152
SELECT @@global.max_heap_table_size = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='max_heap_table_size';
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:163
SELECT @@session.max_heap_table_size = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='max_heap_table_size';
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:186
SELECT @@max_heap_table_size = @@global.max_heap_table_size;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:194
SET @@max_heap_table_size = 16777216;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:195
SELECT @@max_heap_table_size = @@local.max_heap_table_size;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:196
SELECT @@local.max_heap_table_size = @@session.max_heap_table_size;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:204
SET max_heap_table_size = 316777216;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:207
SELECT local.max_heap_table_size;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:209
SELECT session.max_heap_table_size;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:211
SELECT max_heap_table_size = @@session.max_heap_table_size;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:220
SET @@session.max_heap_table_size = @start_session_value;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:37
SET @start_global_value = @@global.max_insert_delayed_threads;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:39
SET @start_session_value = @@session.max_insert_delayed_threads;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:50
SELECT @@global.max_insert_delayed_threads;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:53
SET @@session.max_insert_delayed_threads = 1000;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:54
SET @@session.max_insert_delayed_threads = DEFAULT;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:55
SELECT @@session.max_insert_delayed_threads;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:64
SELECT @@global.max_insert_delayed_threads = 20;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:67
SELECT @@session.max_insert_delayed_threads = 20;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:92
SET @@session.max_insert_delayed_threads = 1;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:95
SET @@session.max_insert_delayed_threads = 1025;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:98
SET @@session.max_insert_delayed_threads = 0;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:101
SET @@session.max_insert_delayed_threads = 16384;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:104
SET @@session.max_insert_delayed_threads = 16383;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:129
SET @@session.max_insert_delayed_threads = 16385;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:131
SET @@session.max_insert_delayed_threads = -1;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:133
SET @@session.max_insert_delayed_threads = -2;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:136
SET @@session.max_insert_delayed_threads = 65530.34;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:137
SET @@session.max_insert_delayed_threads = 10737418241;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:140
SET @@session.max_insert_delayed_threads = test;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:143
SET @@session.max_insert_delayed_threads = ' ';
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:153
SELECT VARIABLE_VALUE 
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='max_insert_delayed_threads'
into @tmp;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:159
SELECT @@global.max_insert_delayed_threads = @tmp;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:167
SELECT VARIABLE_VALUE 
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='max_insert_delayed_threads'
into @tmp;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:173
SELECT @@session.max_insert_delayed_threads = @tmp;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:192
SELECT @@max_insert_delayed_threads = @@global.max_insert_delayed_threads;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:201
SET @@max_insert_delayed_threads = 100000;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:202
SELECT @@max_insert_delayed_threads = @@local.max_insert_delayed_threads;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:203
SELECT @@local.max_insert_delayed_threads = @@session.max_insert_delayed_threads;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:212
SET max_insert_delayed_threads = 1024;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:213
SELECT @@max_insert_delayed_threads;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:215
SELECT local.max_insert_delayed_threads;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:217
SELECT session.max_insert_delayed_threads;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:219
SELECT max_insert_delayed_threads = @@session.max_insert_delayed_threads;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:228
SET @@session.max_insert_delayed_threads = @start_session_value;
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:8
SET @start_global_value = @@global.max_join_size;
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:14
select @@global.max_join_size;
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:15
select @@session.max_join_size;
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:17
show session variables like 'max_join_size';
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:19
select * from performance_schema.global_variables where variable_name='max_join_size';
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:20
select * from performance_schema.session_variables where variable_name='max_join_size';
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:27
set session max_join_size=20;
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:48
SET @@session.max_join_size = 1000;
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:49
SET @@session.max_join_size = DEFAULT;
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:50
SELECT @@session.max_join_size;
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:56
SELECT @@global.max_join_size = 4294967295;
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:59
SELECT @@session.max_join_size = 4294967295;
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:70
SET @@session.max_join_size = 1;
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:72
SET @@session.max_join_size = 4294967295;
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:89
SET @@session.max_join_size = 0;
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:91
SET @@session.max_join_size = -1024;
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:93
SET @@session.max_join_size = 114294967295;
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:96
SET @@session.max_join_size = ' ';
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:112
select @@sql_big_selects;
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:113
set max_join_size=cast(-1 as unsigned int);
--#
-- source: suite/sys_vars/t/max_join_size_func.test:44
CREATE TABLE t2
(
id INT NOT NULL auto_increment,
PRIMARY KEY (id),
name VARCHAR(30)
);
--#
-- source: suite/sys_vars/t/max_join_size_func.test:62
INSERT INTO t2(name) VALUES('Record_1_1');
--#
-- source: suite/sys_vars/t/max_join_size_func.test:63
INSERT INTO t2(name) VALUES('Record_2_1');
--#
-- source: suite/sys_vars/t/max_join_size_func.test:64
INSERT INTO t2(name) VALUES('Record_3_1');
--#
-- source: suite/sys_vars/t/max_join_size_func.test:65
INSERT INTO t2(name) VALUES('Record_4_1');
--#
-- source: suite/sys_vars/t/max_join_size_func.test:66
INSERT INTO t2(name) VALUES('Record_5_1');
--#
-- source: suite/sys_vars/t/max_join_size_func.test:76
SET @@session.max_join_size=10;
--#
-- source: suite/sys_vars/t/max_join_size_func.test:79
SELECT * FROM t1 INNER JOIN t2 ON t1.id = t2.id;
--#
-- source: suite/sys_vars/t/max_join_size_func.test:92
SET @@session.max_join_size=2;
--#
-- source: suite/sys_vars/t/max_join_size_func.test:119
Drop table t1, t2;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:38
SET @session_start_value = @@session.max_points_in_geometry;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:39
SET @global_start_value = @@global.max_points_in_geometry;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:47
SET @@max_points_in_geometry = DEFAULT;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:48
SELECT @@max_points_in_geometry = 65536;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:56
select @@global.max_points_in_geometry = @@session.max_points_in_geometry;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:58
SET @@session.max_points_in_geometry = 1000;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:66
SET @@max_points_in_geometry = 10;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:67
SELECT @@max_points_in_geometry, @@session.max_points_in_geometry,
       @@max_points_in_geometry=@@session.max_points_in_geometry;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:70
SELECT @@max_points_in_geometry, @@global.max_points_in_geometry,
       @@max_points_in_geometry=@@global.max_points_in_geometry;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:80
SET @@max_points_in_geometry = "1";
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:83
SET @@max_points_in_geometry = " ";
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:86
SET @@max_points_in_geometry = 'abc';
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:89
SET @@max_points_in_geometry = NULL;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:91
SET @@max_points_in_geometry = 1;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:92
SELECT @@max_points_in_geometry;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:94
SET @@max_points_in_geometry = 67108865;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:103
SELECT @@max_points_in_geometry = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='max_points_in_geometry';
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:113
SET @@max_points_in_geometry = OFF;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:116
SET @@max_points_in_geometry = ON;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:118
SET @@max_points_in_geometry = TRUE;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:121
SET @@max_points_in_geometry = FALSE;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:132
SET @@max_points_in_geometry = 123456;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:133
SELECT @@max_points_in_geometry = @@local.max_points_in_geometry and
       @@max_points_in_geometry = @@session.max_points_in_geometry;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:135
SET @@max_points_in_geometry = 654321;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:145
SET max_points_in_geometry = 100;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:146
SELECT @@max_points_in_geometry=100;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:148
SELECT local.max_points_in_geometry;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:150
SELECT session.max_points_in_geometry;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:152
SELECT max_points_in_geometry = @@session.max_points_in_geometry;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:158
SET @@max_points_in_geometry = @session_start_value;
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_basic.test:41
SET @start_value = @@global.max_prepared_stmt_count;
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_basic.test:52
SELECT @@global.max_prepared_stmt_count;
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_basic.test:61
SELECT @@global.max_prepared_stmt_count = 16382;
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_basic.test:121
SET @@session.max_prepared_stmt_count = 4096;
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_basic.test:123
SELECT @@session.max_prepared_stmt_count;
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_basic.test:132
SELECT @@global.max_prepared_stmt_count = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='max_prepared_stmt_count';
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_basic.test:136
SELECT @@max_prepared_stmt_count = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='max_prepared_stmt_count';
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_basic.test:159
SELECT @@max_prepared_stmt_count = @@global.max_prepared_stmt_count;
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_basic.test:168
SET max_prepared_stmt_count = 6000;
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_basic.test:169
SELECT @@max_prepared_stmt_count;
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_basic.test:171
SET local.max_prepared_stmt_count = 7000;
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_basic.test:173
SELECT local.max_prepared_stmt_count;
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_basic.test:175
SET global.max_prepared_stmt_count = 8000;
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_basic.test:177
SELECT global.max_prepared_stmt_count;
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_basic.test:179
SELECT max_prepared_stmt_count;
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_func.test:30
SET @global_max_prepared_stmt_count = @@global.max_prepared_stmt_count;
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_func.test:41
PREPARE stmt  from "SELECT * FROM information_schema.CHARACTER_SETS C";
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_func.test:42
PREPARE stmt1 from "SELECT * FROM information_schema.CHARACTER_SETS C";
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_func.test:44
PREPARE stmt2 from "SELECT * FROM information_schema.CHARACTER_SETS C";
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_func.test:47
SHOW STATUS like 'Prepared_stmt_count';
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_func.test:59
PREPARE stmt3  from "SELECT * FROM information_schema.CHARACTER_SETS C";
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_func.test:89
SHOW STATUS LIKE 'Prepared_stmt_count';
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_func.test:110
PREPARE stmt5 from "SELECT * FROM information_schema.CHARACTER_SETS C";
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_func.test:126
DROP PROCEDURE  IF EXISTS  sp_checkstmts;
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_func.test:130
CREATE PROCEDURE sp_checkstmts ()
BEGIN
PREPARE newstmt from "SELECT * FROM information_schema.CHARACTER_SETS C";
END //

DELIMITER ;//


CALL sp_checkstmts();
--echo Expected error "Max prepared statements count reached"





DROP PREPARE stmt;
DROP PREPARE stmt1;
DROP PREPARE stmt2;
DROP PREPARE stmt3;

DROP PROCEDURE sp_checkstmts;

SET @@global.max_prepared_stmt_count = @global_max_prepared_stmt_count;
--#
-- source: suite/sys_vars/t/max_relay_log_size_basic.test:38
SET @start_value = @@global.max_relay_log_size;
--#
-- source: suite/sys_vars/t/max_relay_log_size_basic.test:49
SELECT @@global.max_relay_log_size;
--#
-- source: suite/sys_vars/t/max_relay_log_size_basic.test:58
SELECT @@global.max_relay_log_size = 1024;
--#
-- source: suite/sys_vars/t/max_relay_log_size_basic.test:112
SET @@session.max_relay_log_size = 4096;
--#
-- source: suite/sys_vars/t/max_relay_log_size_basic.test:114
SELECT @@session.max_relay_log_size;
--#
-- source: suite/sys_vars/t/max_relay_log_size_basic.test:123
SELECT @@global.max_relay_log_size = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='max_relay_log_size';
--#
-- source: suite/sys_vars/t/max_relay_log_size_basic.test:127
SELECT @@max_relay_log_size = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='max_relay_log_size';
--#
-- source: suite/sys_vars/t/max_relay_log_size_basic.test:150
SELECT @@max_relay_log_size = @@global.max_relay_log_size;
--#
-- source: suite/sys_vars/t/max_relay_log_size_basic.test:159
SET max_relay_log_size = 6000;
--#
-- source: suite/sys_vars/t/max_relay_log_size_basic.test:160
SELECT @@max_relay_log_size;
--#
-- source: suite/sys_vars/t/max_relay_log_size_basic.test:162
SET local.max_relay_log_size = 7000;
--#
-- source: suite/sys_vars/t/max_relay_log_size_basic.test:164
SELECT local.max_relay_log_size;
--#
-- source: suite/sys_vars/t/max_relay_log_size_basic.test:166
SET global.max_relay_log_size = 8000;
--#
-- source: suite/sys_vars/t/max_relay_log_size_basic.test:168
SELECT global.max_relay_log_size;
--#
-- source: suite/sys_vars/t/max_relay_log_size_basic.test:170
SELECT max_relay_log_size;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:42
SET @start_global_value = @@global.max_seeks_for_key;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:56
SET @start_session_value = @@session.max_seeks_for_key;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:84
SELECT @@global.max_seeks_for_key;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:86
SET @@session.max_seeks_for_key = 200;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:87
SET @@session.max_seeks_for_key = DEFAULT;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:97
SELECT @@session.max_seeks_for_key;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:115
SELECT @@global.max_seeks_for_key = 4294967295;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:127
SELECT @@session.max_seeks_for_key = 4294967295;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:165
SET @@session.max_seeks_for_key = 1;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:167
SET @@session.max_seeks_for_key = 2;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:169
SET @@session.max_seeks_for_key = 4294967295;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:171
SET @@session.max_seeks_for_key = 4294967294;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:173
SET @@session.max_seeks_for_key = 65535;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:180
SET @@session.max_seeks_for_key = 18446744073709551615;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:223
SET @@session.max_seeks_for_key = 0;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:225
SET @@session.max_seeks_for_key = -2;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:228
SET @@session.max_seeks_for_key = 65530.34;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:231
SET @@session.max_seeks_for_key = test;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:236
SET @@session.max_seeks_for_key = 4294967296;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:239
SET @@session.max_seeks_for_key = 42949672950;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:246
SET @@session.max_seeks_for_key = 18446744073709551616;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:256
SELECT @@global.max_seeks_for_key = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='max_seeks_for_key';
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:267
SELECT @@session.max_seeks_for_key = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='max_seeks_for_key';
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:289
SELECT @@max_seeks_for_key = @@global.max_seeks_for_key;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:297
SET @@max_seeks_for_key = 100;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:298
SELECT @@max_seeks_for_key = @@local.max_seeks_for_key;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:299
SELECT @@local.max_seeks_for_key = @@session.max_seeks_for_key;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:307
SET max_seeks_for_key = 1;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:308
SELECT @@max_seeks_for_key;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:310
SELECT local.max_seeks_for_key;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:312
SELECT session.max_seeks_for_key;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:314
SELECT max_seeks_for_key = @@session.max_seeks_for_key;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:333
SET @@session.max_seeks_for_key = @start_session_value;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_func.test:12
CREATE TABLE t1
(a INT AUTO_INCREMENT PRIMARY KEY,
b CHAR(20)
);
--#
-- source: suite/sys_vars/t/max_seeks_for_key_func.test:17
SET @start_value= @@global.max_seeks_for_key;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_func.test:28
SELECT @@global.max_seeks_for_key = 10;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_func.test:29
SELECT @@session.max_seeks_for_key = 10;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_func.test:34
INSERT INTO t1(b) VALUES("AREc");
--#
-- source: suite/sys_vars/t/max_seeks_for_key_func.test:36
EXPLAIN SELECT STRAIGHT_JOIN * FROM t1,t1 AS t2 WHERE t1.b = t2.b;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_func.test:41
INSERT INTO t1(b) VALUES("BREc");
--#
-- source: suite/sys_vars/t/max_seeks_for_key_func.test:42
INSERT INTO t1(b) VALUES("CRec");
--#
-- source: suite/sys_vars/t/max_seeks_for_key_func.test:80
INSERT INTO t1 VALUES(null,"test");
--#
-- source: suite/sys_vars/t/max_seeks_for_key_func.test:81
INSERT INTO t1 VALUES (null,"a"),(null,"a"),(null,"a"),
                     (null,"a"),(null,"a"),(null,"a"),(null,"a"),
                     (null,"a"),(null,"a"),(null,"a");
--#
-- source: suite/sys_vars/t/max_seeks_for_key_func.test:92
SET MAX_SEEKS_FOR_KEY=1;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:38
SET @start_global_value = @@global.max_sort_length;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:40
SET @start_session_value = @@session.max_sort_length;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:51
SELECT @@global.max_sort_length;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:54
SET @@session.max_sort_length = 1000;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:55
SET @@session.max_sort_length = DEFAULT;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:56
SELECT @@session.max_sort_length;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:65
SELECT @@global.max_sort_length = 1024;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:68
SELECT @@session.max_sort_length = 1024;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:93
SET @@session.max_sort_length = 4;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:96
SET @@session.max_sort_length = 5;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:99
SET @@session.max_sort_length = 8388608;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:102
SET @@session.max_sort_length = 8388607;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:105
SET @@session.max_sort_length = 65536;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:135
SET @@session.max_sort_length = 8388610;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:137
SET @@session.max_sort_length = -1;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:139
SET @@session.max_sort_length = 3;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:141
SET @@session.max_sort_length = 0;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:143
SET @@session.max_sort_length = -1024;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:147
SET @@session.max_sort_length = 65530.34;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:148
SET @@session.max_sort_length = 10737418241;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:151
SET @@session.max_sort_length = test;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:154
SET @@session.max_sort_length = ' ';
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:165
SELECT @@global.max_sort_length = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='max_sort_length';
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:176
SELECT @@session.max_sort_length = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='max_sort_length';
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:199
SELECT @@max_sort_length = @@global.max_sort_length;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:207
SET @@max_sort_length = 100000;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:208
SELECT @@max_sort_length = @@local.max_sort_length;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:209
SELECT @@local.max_sort_length = @@session.max_sort_length;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:218
SET max_sort_length = 1024;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:219
SELECT @@max_sort_length;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:221
SELECT local.max_sort_length;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:223
SELECT session.max_sort_length;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:225
SELECT max_sort_length = @@session.max_sort_length;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:234
SET @@session.max_sort_length = @start_session_value;
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:27
SET @start_value= @@global.max_sort_length;
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:29
SET @session_max_sort_length = @@Session.max_sort_length;
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:42
CREATE TABLE t
(
id INT AUTO_INCREMENT PRIMARY KEY,
c TEXT(30)
) charset latin1;
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:48
CREATE TABLE t1
(
id INT AUTO_INCREMENT PRIMARY KEY,
c BLOB(30)
);
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:54
CREATE TABLE t2
(
id INT AUTO_INCREMENT PRIMARY KEY,
c TEXT(30)
) charset latin1;
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:74
SELECT @@global.max_sort_length = 10;
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:75
SELECT @@session.max_sort_length = 10;
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:81
INSERT INTO t set c = repeat('x',29);
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:82
INSERT INTO t set c = concat(repeat('x',28),'r','x');
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:83
INSERT INTO t set c = concat(repeat('x',28),'s','y');
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:84
INSERT INTO t set c = concat(repeat('x',28),'g','w');
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:85
SELECT c from t ORDER BY c, id;
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:89
SET @@session.max_sort_length = 29;
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:121
SET @@session.max_sort_length = 20;
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:140
SET max_sort_length=20;
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:160
SET max_sort_length=29;
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:169
SET max_sort_length=30;
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:179
SET max_sort_length=default;
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:194
INSERT INTO t1 set c = repeat('x',28);
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:195
INSERT INTO t1 set c = concat(repeat('x',27),'r','x');
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:196
INSERT INTO t1 set c = concat(repeat('x',27),'s','y');
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:197
INSERT INTO t1 set c = concat(repeat('x',27),'g','w');
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:198
SELECT c from t1 ORDER BY c, id;
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:204
INSERT INTO t1 set c = repeat('x',29);
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:205
INSERT INTO t1 set c = concat(repeat('x',28),'r','x');
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:206
INSERT INTO t1 set c = concat(repeat('x',28),'s','y');
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:207
INSERT INTO t1 set c = concat(repeat('x',28),'g','w');
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:219
INSERT INTO t2 set c = repeat('x',29);
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:220
INSERT INTO t2 set c = concat(repeat('x',28),'r','x');
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:221
INSERT INTO t2 set c = concat(repeat('x',28),'s','y');
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:222
INSERT INTO t2 set c = concat(repeat('x',28),'g','w');
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:223
SELECT c from t2 ORDER BY c, id;
--#
-- source: suite/sys_vars/t/max_sort_length_func.test:248
SET @@SESSION.max_sort_length = @session_max_sort_length;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:38
SET @start_global_value = @@global.max_sp_recursion_depth;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:40
SET @start_session_value = @@session.max_sp_recursion_depth;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:51
SELECT @@global.max_sp_recursion_depth;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:54
SET @@session.max_sp_recursion_depth = 1000;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:55
SET @@session.max_sp_recursion_depth = DEFAULT;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:56
SELECT @@session.max_sp_recursion_depth;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:65
SELECT @@global.max_sp_recursion_depth = 0;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:68
SELECT @@session.max_sp_recursion_depth = 0;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:93
SET @@session.max_sp_recursion_depth = 0;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:96
SET @@session.max_sp_recursion_depth = 1;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:99
SET @@session.max_sp_recursion_depth = 254;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:102
SET @@session.max_sp_recursion_depth = 255;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:105
SET @@session.max_sp_recursion_depth = 150;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:132
SET @@session.max_sp_recursion_depth = 256;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:134
SET @@session.max_sp_recursion_depth = -1;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:136
SET @@session.max_sp_recursion_depth = -1024;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:139
SET @@session.max_sp_recursion_depth = 500000;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:141
SET @@session.max_sp_recursion_depth = -001;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:144
SET @@session.max_sp_recursion_depth = 65530.34;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:145
SET @@session.max_sp_recursion_depth = 10737418241;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:148
SET @@session.max_sp_recursion_depth = test;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:151
SET @@session.max_sp_recursion_depth = ' ';
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:161
SELECT @@global.max_sp_recursion_depth = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='max_sp_recursion_depth';
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:172
SELECT @@session.max_sp_recursion_depth = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='max_sp_recursion_depth';
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:195
SELECT @@max_sp_recursion_depth = @@global.max_sp_recursion_depth;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:203
SET @@max_sp_recursion_depth = 255;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:204
SELECT @@max_sp_recursion_depth = @@local.max_sp_recursion_depth;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:205
SELECT @@local.max_sp_recursion_depth = @@session.max_sp_recursion_depth;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:214
SET max_sp_recursion_depth = 102;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:215
SELECT @@max_sp_recursion_depth;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:217
SELECT local.max_sp_recursion_depth;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:219
SELECT session.max_sp_recursion_depth;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:221
SELECT max_sp_recursion_depth = @@session.max_sp_recursion_depth;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:230
SET @@session.max_sp_recursion_depth = @start_session_value;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_func.test:28
SET @session_max_recursion_depth = @@SESSION.max_sp_recursion_depth;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_func.test:42
SET @@session.max_sp_recursion_depth = 10;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_func.test:47
DROP PROCEDURE IF EXISTS sp_addRecords;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_func.test:52
CREATE PROCEDURE sp_addRecords (IN var1 INT,IN var2 INT)
BEGIN
SELECT var1,var2;
IF var1 < var2 THEN
   CALL sp_addRecords(var1+1,var2);
   SELECT var1,var2;
END IF;
END //

DELIMITER ;//


CALL sp_addRecords(0,8);

--echo '#--------------------FN_DYNVARS_099_02-------------------------#'




--echo ** Connecting test_con2 using username 'root' **
CONNECT (test_con2,localhost,root,,);
--echo ** Connection test_con2 **
connection test_con2;



SET @@session.max_sp_recursion_depth = 4;
SELECT @@session.max_sp_recursion_depth;


--disable_warnings
DROP PROCEDURE IF EXISTS sp_addRecords1;
--enable_warnings

DELIMITER;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_func.test:88
CREATE PROCEDURE sp_addRecords1 (IN var1 INT,IN var2 INT)
BEGIN
SELECT var1,var2;
IF var1 < var2 THEN
   CALL sp_addRecords1(var1+1,var2);
   SELECT var1,var2;
END IF;
END //

DELIMITER ;//


CALL sp_addRecords1(0,4);




--echo '#---------------------FN_DYNVARS_99_03----------------------#'



SET @@max_sp_recursion_depth = 10;


--disable_warnings
DROP PROCEDURE IF EXISTS sp_addRecords2;
--enable_warnings

DELIMITER;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_func.test:118
CREATE PROCEDURE sp_addRecords2(IN var1 INT,IN var2 INT)
BEGIN
SELECT var1,var2;
IF var1 < var2 THEN
   CALL sp_addRecords2(var1+1,var2);
   SELECT var1,var2;
END IF;
END //

DELIMITER ;//


CALL sp_addRecords2(0,8);


--echo '#---------------------FN_DYNVARS_99_04----------------------#'





SET @@max_sp_recursion_depth = 4;



--disable_warnings
DROP PROCEDURE IF EXISTS sp_addRecords3;
--enable_warnings

DELIMITER;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_func.test:149
CREATE PROCEDURE sp_addRecords3 (IN var1 INT,IN var2 INT)
BEGIN
SELECT var1,var2;
IF var1 < var2 THEN
   CALL sp_addRecords3(var1+1,var2);
   SELECT var1,var2;
END IF;
END //

DELIMITER ;//

--echo Expected error 'SP Recursion limit'
--ERROR ER_SP_RECURSION_LIMIT
CALL sp_addRecords3(0,8);





--echo ** Connection default **
connection default;

--echo ** Disconnecting test_con1, test_con2 **
disconnect test_con1;
disconnect test_con2;

--disable_warnings
DROP PROCEDURE IF EXISTS sp_addRecords;
DROP PROCEDURE IF EXISTS sp_addRecords1;
DROP PROCEDURE IF EXISTS sp_addRecords2;
DROP PROCEDURE IF EXISTS sp_addRecords3;
--enable_warnings

SET @@SESSION.max_sp_recursion_depth = @session_max_recursion_depth;
--#
-- source: suite/sys_vars/t/max_user_connections_basic.test:37
SET @start_global_value = @@global.max_user_connections;
--#
-- source: suite/sys_vars/t/max_user_connections_basic.test:39
SET @start_session_value = @@session.max_user_connections;
--#
-- source: suite/sys_vars/t/max_user_connections_basic.test:53
SET @@session.max_user_connections = 1000;
--#
-- source: suite/sys_vars/t/max_user_connections_basic.test:62
SELECT @@global.max_user_connections = 0;
--#
-- source: suite/sys_vars/t/max_user_connections_basic.test:65
SET @@session.max_user_connections = DEFAULT;
--#
-- source: suite/sys_vars/t/max_user_connections_basic.test:66
SELECT @@session.max_user_connections;
--#
-- source: suite/sys_vars/t/max_user_connections_basic.test:119
SELECT @@global.max_user_connections = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='max_user_connections';
--#
-- source: suite/sys_vars/t/max_user_connections_basic.test:142
SELECT @@max_user_connections = @@global.max_user_connections;
--#
-- source: suite/sys_vars/t/max_user_connections_basic.test:152
SELECT @@max_user_connections;
--#
-- source: suite/sys_vars/t/max_user_connections_basic.test:154
SELECT local.max_user_connections;
--#
-- source: suite/sys_vars/t/max_user_connections_basic.test:156
SELECT session.max_user_connections;
--#
-- source: suite/sys_vars/t/max_user_connections_basic.test:158
SELECT max_user_connections = @@session.max_user_connections;
--#
-- source: suite/sys_vars/t/max_user_connections_func.test:33
SET @default_max_user_connections = @@global.max_user_connections;
--#
-- source: suite/sys_vars/t/max_write_lock_count_basic.test:42
SET @start_global_value = @@global.max_write_lock_count;
--#
-- source: suite/sys_vars/t/max_write_lock_count_basic.test:73
SELECT @@global.max_write_lock_count;
--#
-- source: suite/sys_vars/t/max_write_lock_count_basic.test:91
SELECT @@global.max_write_lock_count = 4294967295;
--#
-- source: suite/sys_vars/t/max_write_lock_count_basic.test:165
SELECT @@global.max_write_lock_count = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='max_write_lock_count';
--#
-- source: suite/sys_vars/t/max_write_lock_count_basic.test:187
SELECT @@max_write_lock_count = @@global.max_write_lock_count;
--#
-- source: suite/sys_vars/t/max_write_lock_count_basic.test:197
SELECT @@max_write_lock_count;
--#
-- source: suite/sys_vars/t/max_write_lock_count_basic.test:199
SELECT local.max_write_lock_count;
--#
-- source: suite/sys_vars/t/max_write_lock_count_basic.test:201
SELECT global.max_write_lock_count;
--#
-- source: suite/sys_vars/t/max_write_lock_count_basic.test:203
SELECT max_write_lock_count = @@global.max_write_lock_count;
--#
-- source: suite/sys_vars/t/maximum_basic.test:8
SET @@session.auto_increment_increment=40960;
--#
-- source: suite/sys_vars/t/maximum_basic.test:13
SET @@session.tmp_table_size=40960;
--#
-- source: suite/sys_vars/t/maximum_basic.test:14
SELECT @@session.tmp_table_size;
--#
-- source: suite/sys_vars/t/maximum_basic.test:18
SET @@session.max_join_size=40960;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:41
SET @start_global_value = @@global.min_examined_row_limit;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:43
SET @start_session_value = @@session.min_examined_row_limit;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:54
SELECT @@global.min_examined_row_limit;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:56
SET @@session.min_examined_row_limit = 200;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:57
SET @@session.min_examined_row_limit = DEFAULT;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:58
SELECT @@session.min_examined_row_limit;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:67
SELECT @@global.min_examined_row_limit = 0;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:70
SELECT @@session.min_examined_row_limit = 0;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:114
SET @@session.min_examined_row_limit = 0;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:116
SET @@session.min_examined_row_limit = 1;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:118
SET @@session.min_examined_row_limit = 50050;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:120
SET @@session.min_examined_row_limit = 65535;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:122
SET @@session.min_examined_row_limit = 4294967295;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:124
SET @@session.min_examined_row_limit = 4294967294;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:131
SET @@session.min_examined_row_limit = 18446744073709551615;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:172
SET @@session.min_examined_row_limit = -1;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:175
SET @@session.min_examined_row_limit = 65530.34;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:178
SET @@session.min_examined_row_limit = test;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:183
SET @@session.min_examined_row_limit = 4294967296;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:186
SET @@session.min_examined_row_limit = 42949672950;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:193
SET @@session.min_examined_row_limit = 18446744073709551616;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:203
SELECT @@global.min_examined_row_limit = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='min_examined_row_limit';
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:214
SELECT @@session.min_examined_row_limit = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='min_examined_row_limit';
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:236
SELECT @@min_examined_row_limit = @@global.min_examined_row_limit;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:244
SET @@min_examined_row_limit = 100;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:245
SELECT @@min_examined_row_limit = @@local.min_examined_row_limit;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:246
SELECT @@local.min_examined_row_limit = @@session.min_examined_row_limit;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:254
SET min_examined_row_limit = 1;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:255
SELECT @@min_examined_row_limit;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:257
SELECT local.min_examined_row_limit;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:259
SELECT session.min_examined_row_limit;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:261
SELECT min_examined_row_limit = @@session.min_examined_row_limit;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:291
SET @@session.min_examined_row_limit = @start_session_value;
--#
-- source: suite/sys_vars/t/myisam_data_pointer_size_basic.test:37
SET @start_global_value = @@global.myisam_data_pointer_size;
--#
-- source: suite/sys_vars/t/myisam_data_pointer_size_basic.test:47
SELECT @@global.myisam_data_pointer_size;
--#
-- source: suite/sys_vars/t/myisam_data_pointer_size_basic.test:55
SELECT @@global.myisam_data_pointer_size = 6;
--#
-- source: suite/sys_vars/t/myisam_data_pointer_size_basic.test:81
SET @@myisam_data_pointer_size = 2;
--#
-- source: suite/sys_vars/t/myisam_data_pointer_size_basic.test:84
SET @@session.myisam_data_pointer_size = 3;
--#
-- source: suite/sys_vars/t/myisam_data_pointer_size_basic.test:87
SET @@local.myisam_data_pointer_size = 4;
--#
-- source: suite/sys_vars/t/myisam_data_pointer_size_basic.test:123
SELECT @@global.myisam_data_pointer_size = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='myisam_data_pointer_size';
--#
-- source: suite/sys_vars/t/myisam_data_pointer_size_basic.test:135
SELECT count(VARIABLE_VALUE) 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='myisam_data_pointer_size';
--#
-- source: suite/sys_vars/t/myisam_data_pointer_size_basic.test:159
SELECT @@myisam_data_pointer_size = @@global.myisam_data_pointer_size;
--#
-- source: suite/sys_vars/t/myisam_data_pointer_size_basic.test:168
SET myisam_data_pointer_size = 7;
--#
-- source: suite/sys_vars/t/myisam_data_pointer_size_basic.test:170
SELECT myisam_data_pointer_size;
--#
-- source: suite/sys_vars/t/myisam_data_pointer_size_basic.test:172
SELECT @@myisam_data_pointer_size;
--#
-- source: suite/sys_vars/t/myisam_data_pointer_size_func.test:36
SET @start_value= @@global.myisam_data_pointer_size;
--#
-- source: suite/sys_vars/t/myisam_data_pointer_size_func.test:67
DROP PROCEDURE IF EXISTS sp_addRec;
--#
-- source: suite/sys_vars/t/myisam_data_pointer_size_func.test:72
CREATE PROCEDURE sp_addRec(IN count INT)
BEGIN
   WHILE (count>0) DO
      INSERT INTO t1 value(1);
      SET count = count -1;
   END WHILE;
END //
DELIMITER ;//


SET @@global.myisam_data_pointer_size = 2;

CREATE TABLE t1(a INT);

CALL sp_addRec(65535);

--Error ER_RECORD_FILE_FULL
CALL sp_addRec(1);

SELECT count(*) from t1;


--echo '--Checking myisam_data_pointer_size with MAX_ROWS table option--'



SET @@global.myisam_data_pointer_size = 2;

--disable_warnings
DROP TABLE IF EXISTS t1;
--enable_warnings

CREATE TABLE t1(a INT)MAX_ROWS=70000;

CALL sp_addRec(65536);

SELECT count(*) from t1;

DROP PROCEDURE  sp_addRec;
DROP TABLE t1;

connection default;
SET @@global.myisam_data_pointer_size= @start_value;
--#
-- source: suite/sys_vars/t/myisam_max_sort_file_size_basic.test:41
SET @start_global_value = @@global.myisam_max_sort_file_size;
--#
-- source: suite/sys_vars/t/myisam_max_sort_file_size_basic.test:71
SELECT @@global.myisam_max_sort_file_size;
--#
-- source: suite/sys_vars/t/myisam_max_sort_file_size_basic.test:79
SELECT @@global.myisam_max_sort_file_size = 2147483648;
--#
-- source: suite/sys_vars/t/myisam_max_sort_file_size_basic.test:107
SET @@myisam_max_sort_file_size = 2;
--#
-- source: suite/sys_vars/t/myisam_max_sort_file_size_basic.test:110
SET @@session.myisam_max_sort_file_size = 3;
--#
-- source: suite/sys_vars/t/myisam_max_sort_file_size_basic.test:113
SET @@local.myisam_max_sort_file_size = 4;
--#
-- source: suite/sys_vars/t/myisam_max_sort_file_size_basic.test:144
SELECT @@global.myisam_max_sort_file_size = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='myisam_max_sort_file_size';
--#
-- source: suite/sys_vars/t/myisam_max_sort_file_size_basic.test:156
SELECT count(VARIABLE_VALUE) 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='myisam_max_sort_file_size';
--#
-- source: suite/sys_vars/t/myisam_max_sort_file_size_basic.test:180
SELECT @@myisam_max_sort_file_size = @@global.myisam_max_sort_file_size;
--#
-- source: suite/sys_vars/t/myisam_max_sort_file_size_basic.test:189
SET myisam_max_sort_file_size = 2048;
--#
-- source: suite/sys_vars/t/myisam_max_sort_file_size_basic.test:191
SELECT myisam_max_sort_file_size;
--#
-- source: suite/sys_vars/t/myisam_max_sort_file_size_basic.test:193
SELECT @@myisam_max_sort_file_size;
--#
-- source: suite/sys_vars/t/myisam_mmap_size_basic.test:5
select @@global.myisam_mmap_size;
--#
-- source: suite/sys_vars/t/myisam_mmap_size_basic.test:7
select @@session.myisam_mmap_size;
--#
-- source: suite/sys_vars/t/myisam_mmap_size_basic.test:9
show global variables like 'myisam_mmap_size';
--#
-- source: suite/sys_vars/t/myisam_mmap_size_basic.test:11
show session variables like 'myisam_mmap_size';
--#
-- source: suite/sys_vars/t/myisam_mmap_size_basic.test:14
select * from performance_schema.global_variables where variable_name='myisam_mmap_size';
--#
-- source: suite/sys_vars/t/myisam_mmap_size_basic.test:16
select * from performance_schema.session_variables where variable_name='myisam_mmap_size';
--#
-- source: suite/sys_vars/t/myisam_mmap_size_basic.test:25
set session myisam_mmap_size=1;
--#
-- source: suite/sys_vars/t/myisam_recover_options_basic.test:4
select @@global.myisam_recover_options;
--#
-- source: suite/sys_vars/t/myisam_recover_options_basic.test:6
select @@session.myisam_recover_options;
--#
-- source: suite/sys_vars/t/myisam_recover_options_basic.test:7
show global variables like 'myisam_recover_options';
--#
-- source: suite/sys_vars/t/myisam_recover_options_basic.test:8
show session variables like 'myisam_recover_options';
--#
-- source: suite/sys_vars/t/myisam_recover_options_basic.test:10
select * from performance_schema.global_variables where variable_name='myisam_recover_options';
--#
-- source: suite/sys_vars/t/myisam_recover_options_basic.test:11
select * from performance_schema.session_variables where variable_name='myisam_recover_options';
--#
-- source: suite/sys_vars/t/myisam_recover_options_basic.test:20
set session myisam_recover_options=1;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:41
SET @start_global_value = @@global.myisam_sort_buffer_size ;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:43
SET @start_session_value = @@session.myisam_sort_buffer_size ;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:54
SELECT @@global.myisam_sort_buffer_size  ;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:56
SET @@session.myisam_sort_buffer_size   = 200;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:57
SET @@session.myisam_sort_buffer_size   = DEFAULT;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:58
SELECT @@session.myisam_sort_buffer_size  ;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:67
SELECT @@global.myisam_sort_buffer_size   = 8388608;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:70
SELECT @@session.myisam_sort_buffer_size   = 8388608;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:99
SET @@session.myisam_sort_buffer_size   = 4096;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:102
SET @@session.myisam_sort_buffer_size   = 4294967295;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:105
SET @@session.myisam_sort_buffer_size   = 655345;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:111
SET @@session.myisam_sort_buffer_size = 18446744073709551615;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:112
SELECT @@session.myisam_sort_buffer_size;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:150
SET @@session.myisam_sort_buffer_size   = 4095;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:153
SET @@session.myisam_sort_buffer_size   = 0;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:156
SET @@session.myisam_sort_buffer_size   = -2;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:160
SET @@session.myisam_sort_buffer_size   = 65530.34;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:165
SET @@session.myisam_sort_buffer_size   = test;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:169
SET @@session.myisam_sort_buffer_size   = "test";
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:194
SELECT @@global.myisam_sort_buffer_size   = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='myisam_sort_buffer_size';
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:205
SELECT @@session.myisam_sort_buffer_size   = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='myisam_sort_buffer_size';
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:228
SELECT @@myisam_sort_buffer_size   = @@global.myisam_sort_buffer_size  ;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:236
SET @@myisam_sort_buffer_size   = 100;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:237
SELECT @@myisam_sort_buffer_size   = @@local.myisam_sort_buffer_size  ;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:238
SELECT @@local.myisam_sort_buffer_size   = @@session.myisam_sort_buffer_size  ;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:246
SET myisam_sort_buffer_size   = 1;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:247
SELECT @@myisam_sort_buffer_size  ;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:250
SELECT local.myisam_sort_buffer_size  ;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:253
SELECT session.myisam_sort_buffer_size  ;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:256
SELECT myisam_sort_buffer_size   = @@session.myisam_sort_buffer_size  ;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:265
SET @@session.myisam_sort_buffer_size   = @start_session_value;
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:37
SET @global_start_value = @@global.myisam_stats_method;
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:40
SET @session_start_value = @@session.myisam_stats_method;
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:52
SET @@session.myisam_stats_method = nulls_equal;
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:53
SET @@session.myisam_stats_method = DEFAULT;
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:54
SELECT @@session.myisam_stats_method;
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:69
SET @@session.myisam_stats_method = NULL;
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:72
SET @@session.myisam_stats_method = '';
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:90
SET @@session.myisam_stats_method = 'nulls_equal';
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:93
SET @@session.myisam_stats_method = 'nulls_unequal';
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:96
SET @@session.myisam_stats_method = 'nulls_ignored';
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:127
SELECT @@session.myisam_stats_method = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='myisam_stats_method';
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:138
SELECT @@global.myisam_stats_method = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='myisam_stats_method';
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:183
SET myisam_stats_method = 'nulls_equal';
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:186
SET session.myisam_stats_method = 'nulls_equal';
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:188
SET global.myisam_stats_method = 'nulls_equal';
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:190
SET session myisam_stats_method = 'nulls_equal';
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:191
SELECT @@myisam_stats_method;
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:203
SET @@session.myisam_stats_method = @session_start_value;
--#
-- source: suite/sys_vars/t/myisam_stats_method_func.test:31
SET @start_value = @@global.myisam_stats_method;
--#
-- source: suite/sys_vars/t/myisam_stats_method_func.test:54
CREATE TABLE t1 (a INT, KEY (a));
--#
-- source: suite/sys_vars/t/myisam_stats_method_func.test:55
INSERT INTO t1 VALUES (0),(1),(2),(3),(4);
--#
-- source: suite/sys_vars/t/myisam_stats_method_func.test:61
SET myisam_stats_method = nulls_unequal;
--#
-- source: suite/sys_vars/t/myisam_stats_method_func.test:74
SET myisam_stats_method = nulls_equal;
--#
-- source: suite/sys_vars/t/myisam_stats_method_func.test:89
SET myisam_stats_method = nulls_ignored;
--#
-- source: suite/sys_vars/t/myisam_stats_method_func.test:90
SHOW VARIABLES LIKE 'myisam_stats_method';
--#
-- source: suite/sys_vars/t/myisam_stats_method_func.test:93
CREATE TABLE t1 (
  a CHAR(3), b CHAR(4), c CHAR(5), d CHAR(6),
  KEY(a,b,c,d)
);
--#
-- source: suite/sys_vars/t/myisam_stats_method_func.test:97
INSERT INTO t1 VALUES ('bcd','def1', NULL, 'zz');
--#
-- source: suite/sys_vars/t/myisam_stats_method_func.test:98
INSERT INTO t1 VALUES ('bcd','def2', NULL, 'zz');
--#
-- source: suite/sys_vars/t/myisam_stats_method_func.test:99
INSERT INTO t1 VALUES ('bce','def1', 'yuu', NULL);
--#
-- source: suite/sys_vars/t/myisam_stats_method_func.test:100
INSERT INTO t1 VALUES ('bce','def2', NULL, 'quux');
--#
-- source: suite/sys_vars/t/myisam_stats_method_func.test:107
SET myisam_stats_method = DEFAULT;
--#
-- source: suite/sys_vars/t/myisam_use_mmap_basic.test:29
SELECT COUNT(@@GLOBAL.myisam_use_mmap);
--#
-- source: suite/sys_vars/t/myisam_use_mmap_basic.test:58
SELECT IF(@@GLOBAL.myisam_use_mmap, "ON", "OFF") = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='myisam_use_mmap';
--#
-- source: suite/sys_vars/t/myisam_use_mmap_basic.test:68
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='myisam_use_mmap';
--#
-- source: suite/sys_vars/t/myisam_use_mmap_basic.test:80
SELECT @@myisam_use_mmap = @@GLOBAL.myisam_use_mmap;
--#
-- source: suite/sys_vars/t/myisam_use_mmap_basic.test:90
SELECT COUNT(@@myisam_use_mmap);
--#
-- source: suite/sys_vars/t/myisam_use_mmap_basic.test:94
SELECT COUNT(@@local.myisam_use_mmap);
--#
-- source: suite/sys_vars/t/myisam_use_mmap_basic.test:98
SELECT COUNT(@@SESSION.myisam_use_mmap);
--#
-- source: suite/sys_vars/t/myisam_use_mmap_basic.test:105
SELECT myisam_use_mmap;
--#
-- source: suite/sys_vars/t/mysqlx_bind_address_basic.test:11
SELECT COUNT(@@GLOBAL.mysqlx_bind_address);
--#
-- source: suite/sys_vars/t/mysqlx_bind_address_basic.test:21
SELECT VARIABLE_VALUE = ''
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='mysqlx_bind_address';
--#
-- source: suite/sys_vars/t/mysqlx_bind_address_basic.test:27
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='mysqlx_bind_address';
--#
-- source: suite/sys_vars/t/mysqlx_bind_address_basic.test:34
SELECT @@mysqlx_bind_address is NULL AND @@GLOBAL.mysqlx_bind_address is NULL;
--#
-- source: suite/sys_vars/t/mysqlx_bind_address_basic.test:37
SELECT @@mysqlx_bind_address is NOT NULL AND @@GLOBAL.mysqlx_bind_address is NOT NULL;
--#
-- source: suite/sys_vars/t/mysqlx_bind_address_basic.test:43
SELECT COUNT(@@mysqlx_bind_address);
--#
-- source: suite/sys_vars/t/mysqlx_bind_address_basic.test:47
SELECT COUNT(@@local.mysqlx_bind_address);
--#
-- source: suite/sys_vars/t/mysqlx_bind_address_basic.test:51
SELECT COUNT(@@SESSION.mysqlx_bind_address);
--#
-- source: suite/sys_vars/t/mysqlx_bind_address_basic.test:58
SELECT mysqlx_bind_address;
--#
-- source: suite/sys_vars/t/mysqlx_compression_algorithms_basic.test:6
SET @mysqlx_compression_algorithms_sav= @@global.mysqlx_compression_algorithms;
--#
-- source: suite/sys_vars/t/mysqlx_compression_algorithms_basic.test:10
show variables like 'mysqlx_compression_algorithms';
--#
-- source: suite/sys_vars/t/mysqlx_compression_algorithms_basic.test:20
SET mysqlx_compression_algorithms="LZ4_MESSAGE";
--#
-- source: suite/sys_vars/t/mysqlx_compression_algorithms_basic.test:22
SET @@local.mysqlx_compression_algorithms="LZ4_MESSAGE";
--#
-- source: suite/sys_vars/t/mysqlx_compression_algorithms_basic.test:24
SET @@mysqlx_compression_algorithms="LZ4_MESSAGE";
--#
-- source: suite/sys_vars/t/mysqlx_compression_algorithms_basic.test:26
SET @@session.mysqlx_compression_algorithms="LZ4_MESSAGE";
--#
-- source: suite/sys_vars/t/mysqlx_compression_algorithms_basic.test:28
SET SESSION mysqlx_compression_algorithms="LZ4_MESSAGE";
--#
-- source: suite/sys_vars/t/mysqlx_connect_timeout_basic.test:6
SET @mysqlx_connect_timeout_sav= @@global.mysqlx_connect_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_connect_timeout_basic.test:13
show variables like 'mysqlx_connect_timeout';
--#
-- source: suite/sys_vars/t/mysqlx_connect_timeout_basic.test:17
SET mysqlx_connect_timeout=20;
--#
-- source: suite/sys_vars/t/mysqlx_connect_timeout_basic.test:19
SET @@local.mysqlx_connect_timeout=20;
--#
-- source: suite/sys_vars/t/mysqlx_connect_timeout_basic.test:21
SET @@mysqlx_connect_timeout=20;
--#
-- source: suite/sys_vars/t/mysqlx_connect_timeout_basic.test:23
SET @@session.mysqlx_connect_timeout=20;
--#
-- source: suite/sys_vars/t/mysqlx_connect_timeout_basic.test:25
SET SESSION mysqlx_connect_timeout=20;
--#
-- source: suite/sys_vars/t/mysqlx_deflate_default_compression_level_basic.test:8
show variables like 'mysqlx_deflate_default_compression_level';
--#
-- source: suite/sys_vars/t/mysqlx_deflate_default_compression_level_basic.test:15
SET mysqlx_deflate_default_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_deflate_default_compression_level_basic.test:18
SET @@local.mysqlx_deflate_default_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_deflate_default_compression_level_basic.test:21
SET @@mysqlx_deflate_default_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_deflate_default_compression_level_basic.test:24
SET @@session.mysqlx_deflate_default_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_deflate_default_compression_level_basic.test:27
SET SESSION mysqlx_deflate_default_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_deflate_max_client_compression_level_basic.test:8
show variables like 'mysqlx_deflate_max_client_compression_level';
--#
-- source: suite/sys_vars/t/mysqlx_deflate_max_client_compression_level_basic.test:16
SET mysqlx_deflate_max_client_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_deflate_max_client_compression_level_basic.test:19
SET @@local.mysqlx_deflate_max_client_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_deflate_max_client_compression_level_basic.test:22
SET @@mysqlx_deflate_max_client_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_deflate_max_client_compression_level_basic.test:25
SET @@session.mysqlx_deflate_max_client_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_deflate_max_client_compression_level_basic.test:28
SET SESSION mysqlx_deflate_max_client_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_document_id_unique_prefix_basic.test:6
SET @mysqlx_document_id_unique_prefix_sav= @@global.mysqlx_document_id_unique_prefix;
--#
-- source: suite/sys_vars/t/mysqlx_document_id_unique_prefix_basic.test:10
show variables like 'mysqlx_document_id_unique_prefix';
--#
-- source: suite/sys_vars/t/mysqlx_document_id_unique_prefix_basic.test:17
SET mysqlx_document_id_unique_prefix=7;
--#
-- source: suite/sys_vars/t/mysqlx_document_id_unique_prefix_basic.test:19
SET @@local.mysqlx_document_id_unique_prefix=7;
--#
-- source: suite/sys_vars/t/mysqlx_document_id_unique_prefix_basic.test:21
SET @@mysqlx_document_id_unique_prefix=7;
--#
-- source: suite/sys_vars/t/mysqlx_document_id_unique_prefix_basic.test:23
SET @@session.mysqlx_document_id_unique_prefix=7;
--#
-- source: suite/sys_vars/t/mysqlx_document_id_unique_prefix_basic.test:25
SET SESSION mysqlx_document_id_unique_prefix=7;
--#
-- source: suite/sys_vars/t/mysqlx_enable_hello_notice_basic.test:6
SET @mysqlx_enable_hello_notice_sav= @@global.mysqlx_enable_hello_notice;
--#
-- source: suite/sys_vars/t/mysqlx_enable_hello_notice_basic.test:10
show variables like 'mysqlx_enable_hello_notice';
--#
-- source: suite/sys_vars/t/mysqlx_enable_hello_notice_basic.test:18
SET mysqlx_enable_hello_notice=true;
--#
-- source: suite/sys_vars/t/mysqlx_enable_hello_notice_basic.test:20
SET @@local.mysqlx_enable_hello_notice=true;
--#
-- source: suite/sys_vars/t/mysqlx_enable_hello_notice_basic.test:22
SET @@mysqlx_enable_hello_notice=true;
--#
-- source: suite/sys_vars/t/mysqlx_enable_hello_notice_basic.test:24
SET @@session.mysqlx_enable_hello_notice=true;
--#
-- source: suite/sys_vars/t/mysqlx_enable_hello_notice_basic.test:26
SET SESSION mysqlx_enable_hello_notice=true;
--#
-- source: suite/sys_vars/t/mysqlx_enable_hello_notice_basic.test:32
SELECT @@global.mysqlx_enable_hello_notice;
--#
-- source: suite/sys_vars/t/mysqlx_idle_worker_thread_timeout_basic.test:6
SET @mysqlx_idle_worker_thread_timeout_sav= @@global.mysqlx_idle_worker_thread_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_idle_worker_thread_timeout_basic.test:10
show variables like 'mysqlx_idle_worker_thread_timeout';
--#
-- source: suite/sys_vars/t/mysqlx_idle_worker_thread_timeout_basic.test:17
SET mysqlx_idle_worker_thread_timeout=7;
--#
-- source: suite/sys_vars/t/mysqlx_idle_worker_thread_timeout_basic.test:19
SET @@local.mysqlx_idle_worker_thread_timeout=7;
--#
-- source: suite/sys_vars/t/mysqlx_idle_worker_thread_timeout_basic.test:21
SET @@mysqlx_idle_worker_thread_timeout=7;
--#
-- source: suite/sys_vars/t/mysqlx_idle_worker_thread_timeout_basic.test:23
SET @@session.mysqlx_idle_worker_thread_timeout=7;
--#
-- source: suite/sys_vars/t/mysqlx_idle_worker_thread_timeout_basic.test:25
SET SESSION mysqlx_idle_worker_thread_timeout=7;
--#
-- source: suite/sys_vars/t/mysqlx_interactive_timeout_basic.test:7
SET @start_global_value = @@global.mysqlx_interactive_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_interactive_timeout_basic.test:12
SELECT @@global.mysqlx_interactive_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_interactive_timeout_basic.test:15
SET @@session.mysqlx_interactive_timeout = DEFAULT;
--#
-- source: suite/sys_vars/t/mysqlx_interactive_timeout_basic.test:18
SELECT @@global.mysqlx_interactive_timeout = 28800;
--#
-- source: suite/sys_vars/t/mysqlx_interactive_timeout_basic.test:45
SELECT @@global.mysqlx_interactive_timeout = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='mysqlx_interactive_timeout';
--#
-- source: suite/sys_vars/t/mysqlx_interactive_timeout_basic.test:56
SELECT @@mysqlx_interactive_timeout = @@global.mysqlx_interactive_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_interactive_timeout_basic.test:59
SET @@mysqlx_interactive_timeout = 100;
--#
-- source: suite/sys_vars/t/mysqlx_interactive_timeout_basic.test:62
SET mysqlx_interactive_timeout = 1;
--#
-- source: suite/sys_vars/t/mysqlx_lz4_default_compression_level_basic.test:8
show variables like 'mysqlx_lz4_default_compression_level';
--#
-- source: suite/sys_vars/t/mysqlx_lz4_default_compression_level_basic.test:19
SET mysqlx_lz4_default_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_lz4_default_compression_level_basic.test:22
SET @@local.mysqlx_lz4_default_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_lz4_default_compression_level_basic.test:25
SET @@mysqlx_lz4_default_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_lz4_default_compression_level_basic.test:28
SET @@session.mysqlx_lz4_default_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_lz4_default_compression_level_basic.test:31
SET SESSION mysqlx_lz4_default_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_lz4_max_client_compression_level_basic.test:8
show variables like 'mysqlx_lz4_max_client_compression_level';
--#
-- source: suite/sys_vars/t/mysqlx_lz4_max_client_compression_level_basic.test:19
SET mysqlx_lz4_max_client_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_lz4_max_client_compression_level_basic.test:22
SET @@local.mysqlx_lz4_max_client_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_lz4_max_client_compression_level_basic.test:25
SET @@mysqlx_lz4_max_client_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_lz4_max_client_compression_level_basic.test:28
SET @@session.mysqlx_lz4_max_client_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_lz4_max_client_compression_level_basic.test:31
SET SESSION mysqlx_lz4_max_client_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_max_allowed_packet_basic.test:6
SET @mysqlx_max_allowed_packet_sav= @@global.mysqlx_max_allowed_packet;
--#
-- source: suite/sys_vars/t/mysqlx_max_allowed_packet_basic.test:11
show variables like 'mysqlx_max_allowed_packet';
--#
-- source: suite/sys_vars/t/mysqlx_max_allowed_packet_basic.test:15
SET mysqlx_max_allowed_packet=5000000;
--#
-- source: suite/sys_vars/t/mysqlx_max_allowed_packet_basic.test:17
SET @@local.mysqlx_max_allowed_packet=5000000;
--#
-- source: suite/sys_vars/t/mysqlx_max_allowed_packet_basic.test:19
SET @@mysqlx_max_allowed_packet=5000000;
--#
-- source: suite/sys_vars/t/mysqlx_max_allowed_packet_basic.test:21
SET @@session.mysqlx_max_allowed_packet=5000000;
--#
-- source: suite/sys_vars/t/mysqlx_max_allowed_packet_basic.test:23
SET SESSION mysqlx_max_allowed_packet=5000000;
--#
-- source: suite/sys_vars/t/mysqlx_max_connections_basic.test:6
SET @mysqlx_max_connections_sav= @@global.mysqlx_max_connections;
--#
-- source: suite/sys_vars/t/mysqlx_max_connections_basic.test:10
show variables like 'mysqlx_max_connections';
--#
-- source: suite/sys_vars/t/mysqlx_max_connections_basic.test:17
SET mysqlx_max_connections=150;
--#
-- source: suite/sys_vars/t/mysqlx_max_connections_basic.test:19
SET @@local.mysqlx_max_connections=150;
--#
-- source: suite/sys_vars/t/mysqlx_max_connections_basic.test:21
SET @@mysqlx_max_connections=150;
--#
-- source: suite/sys_vars/t/mysqlx_max_connections_basic.test:23
SET @@session.mysqlx_max_connections=150;
--#
-- source: suite/sys_vars/t/mysqlx_max_connections_basic.test:25
SET SESSION mysqlx_max_connections=150;
--#
-- source: suite/sys_vars/t/mysqlx_min_worker_threads_basic.test:6
SET @mysqlx_min_worker_threads_sav= @@global.mysqlx_min_worker_threads;
--#
-- source: suite/sys_vars/t/mysqlx_min_worker_threads_basic.test:14
show variables like 'mysqlx_min_worker_threads';
--#
-- source: suite/sys_vars/t/mysqlx_min_worker_threads_basic.test:18
SET mysqlx_min_worker_threads=15;
--#
-- source: suite/sys_vars/t/mysqlx_min_worker_threads_basic.test:20
SET @@local.mysqlx_min_worker_threads=15;
--#
-- source: suite/sys_vars/t/mysqlx_min_worker_threads_basic.test:22
SET @@mysqlx_min_worker_threads=15;
--#
-- source: suite/sys_vars/t/mysqlx_min_worker_threads_basic.test:24
SET @@session.mysqlx_min_worker_threads=15;
--#
-- source: suite/sys_vars/t/mysqlx_min_worker_threads_basic.test:26
SET SESSION mysqlx_min_worker_threads=15;
--#
-- source: suite/sys_vars/t/mysqlx_port_open_timeout_basic.test:13
SELECT COUNT(@@local.Mysqlx_port_open_timeout);
--#
-- source: suite/sys_vars/t/mysqlx_port_open_timeout_basic.test:16
SELECT COUNT(@@SESSION.Mysqlx_port_open_timeout);
--#
-- source: suite/sys_vars/t/mysqlx_read_timeout_basic.test:7
SET @start_global_value = @@global.mysqlx_read_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_read_timeout_basic.test:12
SELECT @@global.mysqlx_read_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_read_timeout_basic.test:14
SET @@session.mysqlx_read_timeout = DEFAULT;
--#
-- source: suite/sys_vars/t/mysqlx_read_timeout_basic.test:17
SELECT @@global.mysqlx_read_timeout = 28800;
--#
-- source: suite/sys_vars/t/mysqlx_read_timeout_basic.test:44
SELECT @@global.mysqlx_read_timeout = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='mysqlx_read_timeout';
--#
-- source: suite/sys_vars/t/mysqlx_read_timeout_basic.test:55
SELECT @@mysqlx_read_timeout = @@global.mysqlx_read_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_read_timeout_basic.test:57
SET @@mysqlx_read_timeout = 100;
--#
-- source: suite/sys_vars/t/mysqlx_read_timeout_basic.test:59
SET mysqlx_read_timeout = 1;
--#
-- source: suite/sys_vars/t/mysqlx_socket_basic.test:6
select @@global.mysqlx_socket;
--#
-- source: suite/sys_vars/t/mysqlx_socket_basic.test:8
select @@session.mysqlx_socket;
--#
-- source: suite/sys_vars/t/mysqlx_socket_basic.test:10
show global variables like 'mysqlx_socket';
--#
-- source: suite/sys_vars/t/mysqlx_socket_basic.test:12
show session variables like 'mysqlx_socket';
--#
-- source: suite/sys_vars/t/mysqlx_socket_basic.test:15
select * from performance_schema.global_variables where variable_name='mysqlx_socket';
--#
-- source: suite/sys_vars/t/mysqlx_socket_basic.test:17
select * from performance_schema.session_variables where variable_name='mysqlx_socket';
--#
-- source: suite/sys_vars/t/mysqlx_ssl_ca_basic.test:11
SELECT COUNT(@@GLOBAL.mysqlx_ssl_ca);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_ca_basic.test:27
SELECT @@GLOBAL.mysqlx_ssl_ca = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='mysqlx_ssl_ca';
--#
-- source: suite/sys_vars/t/mysqlx_ssl_ca_basic.test:35
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='mysqlx_ssl_ca';
--#
-- source: suite/sys_vars/t/mysqlx_ssl_ca_basic.test:42
SELECT @@mysqlx_ssl_ca = @@GLOBAL.mysqlx_ssl_ca;
--#
-- source: suite/sys_vars/t/mysqlx_ssl_ca_basic.test:48
SELECT COUNT(@@mysqlx_ssl_ca);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_ca_basic.test:51
SELECT COUNT(@@local.mysqlx_ssl_ca);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_ca_basic.test:55
SELECT COUNT(@@SESSION.mysqlx_ssl_ca);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_ca_basic.test:61
SELECT mysqlx_ssl_ca;
--#
-- source: suite/sys_vars/t/mysqlx_ssl_capath_basic.test:6
SELECT COUNT(@@GLOBAL.mysqlx_ssl_capath);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_capath_basic.test:18
SELECT @@GLOBAL.mysqlx_ssl_capath = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='mysqlx_ssl_capath';
--#
-- source: suite/sys_vars/t/mysqlx_ssl_capath_basic.test:21
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='mysqlx_ssl_capath';
--#
-- source: suite/sys_vars/t/mysqlx_ssl_capath_basic.test:28
SELECT @@mysqlx_ssl_capath = @@GLOBAL.mysqlx_ssl_capath;
--#
-- source: suite/sys_vars/t/mysqlx_ssl_capath_basic.test:33
SELECT COUNT(@@mysqlx_ssl_capath);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_capath_basic.test:37
SELECT COUNT(@@local.mysqlx_ssl_capath);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_capath_basic.test:41
SELECT COUNT(@@SESSION.mysqlx_ssl_capath);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_capath_basic.test:48
SELECT mysqlx_ssl_capath;
--#
-- source: suite/sys_vars/t/mysqlx_ssl_cert_basic.test:9
SELECT COUNT(@@GLOBAL.mysqlx_ssl_cert);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_cert_basic.test:20
SELECT @@GLOBAL.mysqlx_ssl_cert = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='mysqlx_ssl_cert';
--#
-- source: suite/sys_vars/t/mysqlx_ssl_cert_basic.test:23
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='mysqlx_ssl_cert';
--#
-- source: suite/sys_vars/t/mysqlx_ssl_cert_basic.test:31
SELECT @@mysqlx_ssl_cert = @@GLOBAL.mysqlx_ssl_cert;
--#
-- source: suite/sys_vars/t/mysqlx_ssl_cert_basic.test:35
SELECT COUNT(@@mysqlx_ssl_cert);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_cert_basic.test:38
SELECT COUNT(@@local.mysqlx_ssl_cert);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_cert_basic.test:42
SELECT COUNT(@@SESSION.mysqlx_ssl_cert);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_cert_basic.test:48
SELECT mysqlx_ssl_cert;
--#
-- source: suite/sys_vars/t/mysqlx_ssl_cipher_basic.test:9
SELECT COUNT(@@GLOBAL.mysqlx_ssl_cipher);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_cipher_basic.test:20
SELECT @@GLOBAL.mysqlx_ssl_cipher = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='mysqlx_ssl_cipher';
--#
-- source: suite/sys_vars/t/mysqlx_ssl_cipher_basic.test:23
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='mysqlx_ssl_cipher';
--#
-- source: suite/sys_vars/t/mysqlx_ssl_cipher_basic.test:30
SELECT @@mysqlx_ssl_cipher = @@GLOBAL.mysqlx_ssl_cipher;
--#
-- source: suite/sys_vars/t/mysqlx_ssl_cipher_basic.test:34
SELECT COUNT(@@mysqlx_ssl_cipher);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_cipher_basic.test:36
SELECT COUNT(@@local.mysqlx_ssl_cipher);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_cipher_basic.test:39
SELECT COUNT(@@SESSION.mysqlx_ssl_cipher);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_cipher_basic.test:43
SELECT mysqlx_ssl_cipher;
--#
-- source: suite/sys_vars/t/mysqlx_ssl_crl_basic.test:3
select @@mysqlx_ssl_crl;
--#
-- source: suite/sys_vars/t/mysqlx_ssl_crlpath_basic.test:3
select @@mysqlx_ssl_crlpath;
--#
-- source: suite/sys_vars/t/mysqlx_ssl_key_basic.test:10
SELECT COUNT(@@GLOBAL.mysqlx_ssl_key);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_key_basic.test:22
SELECT @@GLOBAL.mysqlx_ssl_key = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='mysqlx_ssl_key';
--#
-- source: suite/sys_vars/t/mysqlx_ssl_key_basic.test:25
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='mysqlx_ssl_key';
--#
-- source: suite/sys_vars/t/mysqlx_ssl_key_basic.test:32
SELECT @@mysqlx_ssl_key = @@GLOBAL.mysqlx_ssl_key;
--#
-- source: suite/sys_vars/t/mysqlx_ssl_key_basic.test:36
SELECT COUNT(@@mysqlx_ssl_key);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_key_basic.test:39
SELECT COUNT(@@local.mysqlx_ssl_key);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_key_basic.test:43
SELECT COUNT(@@SESSION.mysqlx_ssl_key);
--#
-- source: suite/sys_vars/t/mysqlx_ssl_key_basic.test:49
SELECT mysqlx_ssl_key;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:8
SET @start_global_value = @@global.mysqlx_wait_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:9
SET @start_session_value = @@session.mysqlx_wait_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:13
SELECT @@global.mysqlx_wait_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:15
SET @@session.mysqlx_wait_timeout = 200;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:16
SET @@session.mysqlx_wait_timeout = DEFAULT;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:17
SELECT @@session.mysqlx_wait_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:20
SELECT @@global.mysqlx_wait_timeout = @default_mysqlx_wait_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:23
SELECT @@session.mysqlx_wait_timeout = @default_mysqlx_wait_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:32
SELECT @@global.mysqlx_wait_timeout = @max_mysqlx_wait_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:34
SET @@session.mysqlx_wait_timeout =6000;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:68
SET @@session.mysqlx_wait_timeout = ON;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:71
SET @@session.mysqlx_wait_timeout = OFF;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:73
SET @@session.mysqlx_wait_timeout = True;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:76
SET @@session.mysqlx_wait_timeout = False;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:80
SET @@session.mysqlx_wait_timeout = "Test";
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:82
SET @@session.mysqlx_wait_timeout = 65530.34;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:85
SET @@session.mysqlx_wait_timeout = 'test';
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:86
SET @@session.mysqlx_wait_timeout = 0;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:88
SELECT @@session.mysqlx_wait_timeout = @max_mysqlx_wait_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:91
SET @@session.mysqlx_wait_timeout = ' ';
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:95
SELECT @@global.mysqlx_wait_timeout = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='mysqlx_wait_timeout';
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:101
SELECT @@session.mysqlx_wait_timeout = VARIABLE_VALUE 
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='mysqlx_wait_timeout';
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:108
SELECT @@mysqlx_wait_timeout = @@global.mysqlx_wait_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:110
SET @@mysqlx_wait_timeout = 100;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:111
SELECT @@mysqlx_wait_timeout = @@local.mysqlx_wait_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:112
SELECT @@local.mysqlx_wait_timeout = @@session.mysqlx_wait_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:114
SET mysqlx_wait_timeout = 1027;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:115
SELECT @@mysqlx_wait_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:118
SELECT local.mysqlx_wait_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:121
SELECT session.mysqlx_wait_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:124
SELECT mysqlx_wait_timeout = @@session.mysqlx_wait_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:127
SET @@session.mysqlx_wait_timeout = @start_session_value;
--#
-- source: suite/sys_vars/t/mysqlx_write_timeout_basic.test:7
SET @start_global_value = @@global.mysqlx_write_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_write_timeout_basic.test:12
SELECT @@global.mysqlx_write_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_write_timeout_basic.test:14
SET @@session.mysqlx_write_timeout = DEFAULT;
--#
-- source: suite/sys_vars/t/mysqlx_write_timeout_basic.test:17
SELECT @@global.mysqlx_write_timeout = 28800;
--#
-- source: suite/sys_vars/t/mysqlx_write_timeout_basic.test:44
SELECT @@global.mysqlx_write_timeout = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='mysqlx_write_timeout';
--#
-- source: suite/sys_vars/t/mysqlx_write_timeout_basic.test:55
SELECT @@mysqlx_write_timeout = @@global.mysqlx_write_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_write_timeout_basic.test:57
SET @@mysqlx_write_timeout = 100;
--#
-- source: suite/sys_vars/t/mysqlx_write_timeout_basic.test:59
SET mysqlx_write_timeout = 1;
--#
-- source: suite/sys_vars/t/mysqlx_zstd_default_compression_level_basic.test:16
show variables like 'mysqlx_zstd_default_compression_level';
--#
-- source: suite/sys_vars/t/mysqlx_zstd_default_compression_level_basic.test:29
SET mysqlx_zstd_default_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_zstd_default_compression_level_basic.test:32
SET @@local.mysqlx_zstd_default_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_zstd_default_compression_level_basic.test:35
SET @@mysqlx_zstd_default_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_zstd_default_compression_level_basic.test:38
SET @@session.mysqlx_zstd_default_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_zstd_default_compression_level_basic.test:41
SET SESSION mysqlx_zstd_default_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_zstd_max_client_compression_level_basic.test:16
show variables like 'mysqlx_zstd_max_client_compression_level';
--#
-- source: suite/sys_vars/t/mysqlx_zstd_max_client_compression_level_basic.test:29
SET mysqlx_zstd_max_client_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_zstd_max_client_compression_level_basic.test:32
SET @@local.mysqlx_zstd_max_client_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_zstd_max_client_compression_level_basic.test:35
SET @@mysqlx_zstd_max_client_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_zstd_max_client_compression_level_basic.test:38
SET @@session.mysqlx_zstd_max_client_compression_level=4;
--#
-- source: suite/sys_vars/t/mysqlx_zstd_max_client_compression_level_basic.test:41
SET SESSION mysqlx_zstd_max_client_compression_level=4;
--#
-- source: suite/sys_vars/t/named_pipe_basic.test:5
select @@global.named_pipe;
--#
-- source: suite/sys_vars/t/named_pipe_basic.test:7
select @@session.named_pipe;
--#
-- source: suite/sys_vars/t/named_pipe_basic.test:8
show global variables like 'named_pipe';
--#
-- source: suite/sys_vars/t/named_pipe_basic.test:9
show session variables like 'named_pipe';
--#
-- source: suite/sys_vars/t/named_pipe_basic.test:11
select * from performance_schema.global_variables where variable_name='named_pipe';
--#
-- source: suite/sys_vars/t/named_pipe_basic.test:12
select * from performance_schema.session_variables where variable_name='named_pipe';
--#
-- source: suite/sys_vars/t/named_pipe_basic.test:21
set session named_pipe=1;
--#
-- source: suite/sys_vars/t/named_pipe_full_access_group_basic.test:5
select @@global.named_pipe_full_access_group;
--#
-- source: suite/sys_vars/t/named_pipe_full_access_group_basic.test:7
select @@session.named_pipe_full_access_group;
--#
-- source: suite/sys_vars/t/named_pipe_full_access_group_basic.test:8
show global variables like 'named_pipe_full_access_group';
--#
-- source: suite/sys_vars/t/named_pipe_full_access_group_basic.test:9
show session variables like 'named_pipe_full_access_group';
--#
-- source: suite/sys_vars/t/named_pipe_full_access_group_basic.test:14
select * from performance_schema.global_variables where variable_name='named_pipe_full_access_group';
--#
-- source: suite/sys_vars/t/named_pipe_full_access_group_basic.test:15
select * from performance_schema.session_variables where variable_name='named_pipe_full_access_group';
--#
-- source: suite/sys_vars/t/net_buffer_length_basic.test:38
SET @start_global_value = @@global.net_buffer_length;
--#
-- source: suite/sys_vars/t/net_buffer_length_basic.test:59
SET @@session.net_buffer_length = 20000;
--#
-- source: suite/sys_vars/t/net_buffer_length_basic.test:61
SET @@session.net_buffer_length = DEFAULT;
--#
-- source: suite/sys_vars/t/net_buffer_length_basic.test:71
SELECT @@global.net_buffer_length = 16384;
--#
-- source: suite/sys_vars/t/net_buffer_length_basic.test:125
SET @@session.net_buffer_length = test;
--#
-- source: suite/sys_vars/t/net_buffer_length_basic.test:135
SELECT @@global.net_buffer_length = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='net_buffer_length';
--#
-- source: suite/sys_vars/t/net_buffer_length_basic.test:146
SELECT @@session.net_buffer_length = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='net_buffer_length';
--#
-- source: suite/sys_vars/t/net_buffer_length_basic.test:168
SELECT @@net_buffer_length = @@global.net_buffer_length;
--#
-- source: suite/sys_vars/t/net_buffer_length_basic.test:185
SELECT @@net_buffer_length;
--#
-- source: suite/sys_vars/t/net_buffer_length_basic.test:187
SELECT local.net_buffer_length;
--#
-- source: suite/sys_vars/t/net_buffer_length_basic.test:189
SELECT session.net_buffer_length;
--#
-- source: suite/sys_vars/t/net_buffer_length_basic.test:191
SELECT net_buffer_length = @@session.net_buffer_length;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:38
SET @start_global_value = @@global.net_read_timeout;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:40
SET @start_session_value = @@session.net_read_timeout;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:51
SELECT @@global.net_read_timeout;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:53
SET @@session.net_read_timeout = 200;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:54
SET @@session.net_read_timeout = DEFAULT;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:55
SELECT @@session.net_read_timeout;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:64
SELECT @@global.net_read_timeout = 30;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:67
SELECT @@session.net_read_timeout = 30;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:88
SET @@session.net_read_timeout = 1;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:90
SET @@session.net_read_timeout = 50050;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:92
SET @@session.net_read_timeout = 65535;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:117
SET @@session.net_read_timeout = 0;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:119
SET @@session.net_read_timeout = -2;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:122
SET @@session.net_read_timeout = 65530.34;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:123
SET @@session.net_read_timeout = 6555015425;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:127
SET @@session.net_read_timeout = test;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:130
SET @@session.net_read_timeout = ' ';
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:140
SELECT @@global.net_read_timeout = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='net_read_timeout';
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:151
SELECT @@session.net_read_timeout = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='net_read_timeout';
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:173
SELECT @@net_read_timeout = @@global.net_read_timeout;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:181
SET @@net_read_timeout = 100;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:182
SELECT @@net_read_timeout = @@local.net_read_timeout;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:183
SELECT @@local.net_read_timeout = @@session.net_read_timeout;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:191
SET net_read_timeout = 1;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:192
SELECT @@net_read_timeout;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:194
SELECT local.net_read_timeout;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:196
SELECT session.net_read_timeout;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:198
SELECT net_read_timeout = @@session.net_read_timeout;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:207
SET @@session.net_read_timeout = @start_session_value;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:41
SET @start_global_value = @@global.net_retry_count;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:43
SET @start_session_value = @@session.net_retry_count;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:54
SELECT @@global.net_retry_count;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:56
SET @@session.net_retry_count = 200;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:57
SET @@session.net_retry_count = DEFAULT;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:58
SELECT @@session.net_retry_count;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:67
SELECT @@global.net_retry_count = 10;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:70
SELECT @@session.net_retry_count = 10;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:111
SET @@session.net_retry_count = 1;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:113
SET @@session.net_retry_count = 2;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:115
SET @@session.net_retry_count = 65535;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:117
SET @@session.net_retry_count = 4294967295;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:119
SET @@session.net_retry_count = 4294967294;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:126
SET @@session.net_retry_count = 18446744073709551615;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:169
SET @@session.net_retry_count = 0;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:171
SET @@session.net_retry_count = -2;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:174
SET @@session.net_retry_count = 65530.34;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:177
SET @@session.net_retry_count = test;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:182
SET @@session.net_retry_count = 4294967296;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:185
SET @@session.net_retry_count = 42949672950;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:192
SET @@session.net_retry_count = 18446744073709551616;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:202
SELECT @@global.net_retry_count = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='net_retry_count';
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:213
SELECT @@session.net_retry_count = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='net_retry_count';
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:235
SELECT @@net_retry_count = @@global.net_retry_count;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:243
SET @@net_retry_count = 100;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:244
SELECT @@net_retry_count = @@local.net_retry_count;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:245
SELECT @@local.net_retry_count = @@session.net_retry_count;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:253
SET net_retry_count = 1;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:254
SELECT @@net_retry_count;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:256
SELECT local.net_retry_count;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:258
SELECT session.net_retry_count;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:260
SELECT net_retry_count = @@session.net_retry_count;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:269
SET @@session.net_retry_count = @start_session_value;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:38
SET @start_global_value = @@global.net_write_timeout;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:40
SET @start_session_value = @@session.net_write_timeout;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:51
SELECT @@global.net_write_timeout;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:53
SET @@session.net_write_timeout = 200;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:54
SET @@session.net_write_timeout = DEFAULT;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:55
SELECT @@session.net_write_timeout;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:64
SELECT @@global.net_write_timeout = 60;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:67
SELECT @@session.net_write_timeout = 60;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:88
SET @@session.net_write_timeout = 1;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:90
SET @@session.net_write_timeout = 50050;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:92
SET @@session.net_write_timeout = 65535;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:117
SET @@session.net_write_timeout = 0;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:119
SET @@session.net_write_timeout = -2;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:122
SET @@session.net_write_timeout = 65530.34;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:123
SET @@session.net_write_timeout = 6555015425;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:127
SET @@session.net_write_timeout = test;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:130
SET @@session.net_write_timeout = ' ';
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:139
SELECT @@global.net_write_timeout = VARIABLE_VALUE FROM performance_schema.global_variables WHERE VARIABLE_NAME='net_write_timeout';
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:148
SELECT @@session.net_write_timeout = VARIABLE_VALUE FROM performance_schema.session_variables WHERE VARIABLE_NAME='net_write_timeout';
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:169
SELECT @@net_write_timeout = @@global.net_write_timeout;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:177
SET @@net_write_timeout = 100;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:178
SELECT @@net_write_timeout = @@local.net_write_timeout;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:179
SELECT @@local.net_write_timeout = @@session.net_write_timeout;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:187
SET net_write_timeout = 1;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:188
SELECT @@net_write_timeout;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:190
SELECT local.net_write_timeout;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:192
SELECT session.net_write_timeout;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:194
SELECT net_write_timeout = @@session.net_write_timeout;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:203
SET @@session.net_write_timeout = @start_session_value;
--#
-- source: suite/sys_vars/t/ngram_token_size_basic.test:11
call mtr.add_suppression("option 'ngram-token-size': signed value 0");
--#
-- source: suite/sys_vars/t/ngram_token_size_basic.test:12
call mtr.add_suppression("option 'ngram-token-size': signed value -1");
--#
-- source: suite/sys_vars/t/ngram_token_size_basic.test:13
call mtr.add_suppression("option 'ngram-token-size': signed value 11");
--#
-- source: suite/sys_vars/t/ngram_token_size_basic.test:15
select @@global.ngram_token_size;
--#
-- source: suite/sys_vars/t/ngram_token_size_basic.test:17
select @@session.ngram_token_size;
--#
-- source: suite/sys_vars/t/ngram_token_size_basic.test:18
show global variables like 'ngram_token_size';
--#
-- source: suite/sys_vars/t/ngram_token_size_basic.test:19
show session variables like 'ngram_token_size';
--#
-- source: suite/sys_vars/t/ngram_token_size_basic.test:21
select * from performance_schema.global_variables where variable_name='ngram_token_size';
--#
-- source: suite/sys_vars/t/ngram_token_size_basic.test:22
select * from performance_schema.session_variables where variable_name='ngram_token_size';
--#
-- source: suite/sys_vars/t/offline_mode_basic.test:16
SELECT @@session.offline_mode;
--#
-- source: suite/sys_vars/t/offline_mode_basic.test:33
SELECT * FROM performance_schema.global_variables WHERE VARIABLE_NAME LIKE 'offline_mode';
--#
-- source: suite/sys_vars/t/old_alter_table_basic.test:6
SET @start_global_value = @@global.old_alter_table;
--#
-- source: suite/sys_vars/t/old_alter_table_basic.test:12
select @@global.old_alter_table;
--#
-- source: suite/sys_vars/t/old_alter_table_basic.test:13
select @@session.old_alter_table;
--#
-- source: suite/sys_vars/t/old_alter_table_basic.test:14
show global variables like 'old_alter_table';
--#
-- source: suite/sys_vars/t/old_alter_table_basic.test:15
show session variables like 'old_alter_table';
--#
-- source: suite/sys_vars/t/old_alter_table_basic.test:17
select * from performance_schema.global_variables where variable_name='old_alter_table';
--#
-- source: suite/sys_vars/t/old_alter_table_basic.test:18
select * from performance_schema.session_variables where variable_name='old_alter_table';
