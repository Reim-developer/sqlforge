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
-- source: suite/sys_vars/t/binlog_error_action_basic.test:19
SELECT @@GLOBAL.binlog_error_action;
--#
-- source: suite/sys_vars/t/binlog_error_action_basic.test:23
SELECT @@SESSION.binlog_error_action;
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
-- source: suite/sys_vars/t/binlog_expire_logs_seconds_basic.test:33
SELECT @start_value_sec;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_seconds_basic.test:40
SELECT @@global.binlog_expire_logs_seconds;
--#
-- source: suite/sys_vars/t/binlog_expire_logs_seconds_basic.test:47
SELECT @@global.binlog_expire_logs_seconds = 2592000;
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
-- source: suite/sys_vars/t/binlog_format_basic.test:37
SELECT COUNT(@@GLOBAL.binlog_format);
--#
-- source: suite/sys_vars/t/binlog_format_basic.test:40
SELECT COUNT(@@SESSION.binlog_format);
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
-- source: suite/sys_vars/t/binlog_group_commit_sync_no_delay_count_basic.test:13
SELECT @@GLOBAL.binlog_group_commit_sync_no_delay_count;
--#
-- source: suite/sys_vars/t/binlog_group_commit_sync_no_delay_count_basic.test:15
SELECT @@SESSION.binlog_group_commit_sync_no_delay_count;
--#
-- source: suite/sys_vars/t/binlog_gtid_simple_recovery_basic.test:4
SELECT @@GLOBAL.binlog_gtid_simple_recovery;
--#
-- source: suite/sys_vars/t/binlog_gtid_simple_recovery_basic.test:6
SELECT @@SESSION.binlog_gtid_simple_recovery;
--#
-- source: suite/sys_vars/t/binlog_gtid_simple_recovery_basic.test:11
SELECT * FROM performance_schema.global_variables WHERE VARIABLE_NAME='binlog_gtid_simple_recovery';
--#
-- source: suite/sys_vars/t/binlog_gtid_simple_recovery_basic.test:12
SELECT * FROM performance_schema.session_variables WHERE VARIABLE_NAME='binlog_gtid_simple_recovery';
--#
-- source: suite/sys_vars/t/binlog_max_flush_queue_time_basic.test:8
SELECT @@GLOBAL.binlog_max_flush_queue_time;
--#
-- source: suite/sys_vars/t/binlog_max_flush_queue_time_basic.test:10
SELECT @@SESSION.binlog_max_flush_queue_time;
--#
-- source: suite/sys_vars/t/binlog_order_commits_basic.test:47
SELECT @@global.binlog_order_commits = FALSE;
--#
-- source: suite/sys_vars/t/binlog_order_commits_basic.test:56
SELECT @@global.binlog_order_commits;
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
-- source: suite/sys_vars/t/binlog_row_image_basic.test:24
SELECT @@GLOBAL.binlog_row_image;
--#
-- source: suite/sys_vars/t/binlog_row_image_basic.test:25
SELECT @@SESSION.binlog_row_image;
--#
-- source: suite/sys_vars/t/binlog_row_image_basic.test:34
SELECT COUNT(@@GLOBAL.binlog_row_image);
--#
-- source: suite/sys_vars/t/binlog_row_image_basic.test:37
SELECT COUNT(@@SESSION.binlog_row_image);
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
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:11
SELECT @start_binlog_row_value_options;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:24
SELECT @@global.binlog_row_value_options;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:26
SELECT @@binlog_row_value_options;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:28
SELECT @@session.binlog_row_value_options;
--#
-- source: suite/sys_vars/t/binlog_row_value_options_basic.test:38
SET @@session.binlog_row_value_options = PARTIAL_JSON,PARTIAL_JSON;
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
-- source: suite/sys_vars/t/binlog_rows_query_log_events_basic.test:19
SELECT @@GLOBAL.binlog_rows_query_log_events;
--#
-- source: suite/sys_vars/t/binlog_rows_query_log_events_basic.test:27
SELECT COUNT(@@GLOBAL.binlog_rows_query_log_events);
--#
-- source: suite/sys_vars/t/binlog_rows_query_log_events_basic.test:30
SELECT COUNT(@@SESSION.binlog_rows_query_log_events);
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
-- source: suite/sys_vars/t/binlog_stmt_cache_size_basic.test:57
SELECT @@global.binlog_stmt_cache_size = 32768;
--#
-- source: suite/sys_vars/t/binlog_stmt_cache_size_basic.test:153
SELECT @@global.binlog_stmt_cache_size = VARIABLE_VALUE FROM performance_schema.global_variables WHERE VARIABLE_NAME='binlog_stmt_cache_size';
--#
-- source: suite/sys_vars/t/binlog_stmt_cache_size_basic.test:173
SELECT @@binlog_stmt_cache_size = @@global.binlog_stmt_cache_size;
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
-- source: suite/sys_vars/t/binlog_transaction_compression_level_zstd_basic.test:106
SELECT @@session.binlog_transaction_compression_level_zstd;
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
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:50
SELECT @@global.block_encryption_mode = 'aes-128-ecb';
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:52
SELECT @@session.block_encryption_mode = 'aes-128-ecb';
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
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:194
SELECT @@block_encryption_mode = @@local.block_encryption_mode;
--#
-- source: suite/sys_vars/t/block_encryption_mode_basic.test:195
SELECT @@local.block_encryption_mode = @@session.block_encryption_mode;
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
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:52
SELECT @@global.bulk_insert_buffer_size;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:56
SELECT @@session.bulk_insert_buffer_size;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:65
SELECT @@global.bulk_insert_buffer_size = 8388608;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:68
SELECT @@session.bulk_insert_buffer_size = 8388608;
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
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:232
SELECT @@bulk_insert_buffer_size = @@local.bulk_insert_buffer_size;
--#
-- source: suite/sys_vars/t/bulk_insert_buffer_size_basic.test:233
SELECT @@local.bulk_insert_buffer_size = @@session.bulk_insert_buffer_size;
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
-- source: suite/sys_vars/t/caching_sha2_password_digest_rounds_basic.test:11
SELECT SUBSTRING(authentication_string, 4,3) AS length FROM mysql.user WHERE user='wl_14281_default';
--#
-- source: suite/sys_vars/t/caching_sha2_password_digest_rounds_basic.test:23
SELECT SUBSTRING(authentication_string, 4,3) AS length FROM mysql.user WHERE user='wl_14281_5000';
--#
-- source: suite/sys_vars/t/caching_sha2_password_digest_rounds_basic.test:64
SELECT SUBSTRING(authentication_string, 4,3) AS length FROM mysql.user WHERE user='wl_14281_xl';
--#
-- source: suite/sys_vars/t/caching_sha2_password_enforce_storage_format_basic.test:12
SELECT @@global.caching_sha2_password_enforce_storage_format;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_basic.test:45
SELECT @@global.caching_sha2_password_proxy_users;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_basic.test:52
SELECT @@global.caching_sha2_password_proxy_users = 0;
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
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:112
SELECT CURRENT_USER(), USER(), @@session.proxy_user;
--#
-- source: suite/sys_vars/t/caching_sha2_password_proxy_users_func.test:213
SELECT @@session.proxy_user IS NOT NULL;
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
-- source: suite/sys_vars/t/caching_sha2_password_storage_format_basic.test:10
SELECT SUBSTRING(authentication_string, 1, 3) AS length FROM mysql.user WHERE user='foo';
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:37
SELECT @session_start_value;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:51
SELECT character_set_client;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:54
SELECT @@session.character_set_client;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:57
SET global.character_set_client=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:62
SELECT session character_set_client;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:66
SELECT global character_set_client;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:74
SELECT @@character_set_client AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:78
SELECT @@global.character_set_client;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:88
SELECT @@session.character_set_client AS res_is_utf8;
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
-- source: suite/sys_vars/t/character_set_client_basic.test:117
SELECT @@character_set_client;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:252
SELECT @total_charset;
--#
-- source: suite/sys_vars/t/character_set_client_basic.test:273
SELECT @@character_set_client AS res_with_true;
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
-- source: suite/sys_vars/t/character_set_client_func.test:55
CREATE TABLE t1(a CHAR(3) character set utf8mb3);
--#
-- source: suite/sys_vars/t/character_set_client_func.test:63
SELECT hex(a),CHAR_LENGTH(a) FROM t1;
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
-- source: suite/sys_vars/t/character_set_connection_basic.test:63
SELECT session character_set_connection;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:67
SELECT global character_set_connection;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:75
SELECT @@character_set_connection AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:79
SELECT @@global.character_set_connection;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:89
SELECT @@session.character_set_connection AS res_is_utf8;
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
-- source: suite/sys_vars/t/character_set_connection_basic.test:138
SELECT @@character_set_connection;
--#
-- source: suite/sys_vars/t/character_set_connection_basic.test:200
SELECT @@character_set_connection AS res_with_true;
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
-- source: suite/sys_vars/t/character_set_connection_func.test:54
CREATE TABLE t1(b CHAR(40) CHARACTER SET utf8mb3);
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:51
SELECT character_set_database;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:54
SELECT @@session.character_set_database;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:57
SET global.character_set_database=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:62
SELECT session character_set_database;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:66
SELECT global character_set_database;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:74
SELECT @@character_set_database AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:78
SELECT @@global.character_set_database;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:88
SELECT @@session.character_set_database AS res_is_utf8;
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
-- source: suite/sys_vars/t/character_set_database_basic.test:136
SELECT @@character_set_database;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:187
SET @@character_set_database = utf 8;
--#
-- source: suite/sys_vars/t/character_set_database_basic.test:199
SELECT @@character_set_database AS res_with_true;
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
-- source: suite/sys_vars/t/character_set_database_func.test:65
CREATE TABLE t1(a INT, b VARCHAR(40));
--#
-- source: suite/sys_vars/t/character_set_database_func_myisam.test:61
CREATE TABLE t1 (a CHAR(4) CHARACTER SET utf8mb3) ENGINE=MyISAM CHARACTER SET utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_database_func_myisam.test:67
SELECT count(*) FROM t1 WHERE CHAR_LENGTH(a)>1;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:52
SELECT character_set_filesystem;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:55
SELECT @@session.character_set_filesystem;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:58
SET global.character_set_filesystem=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:63
SELECT session character_set_filesystem;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:67
SELECT global character_set_filesystem;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:75
SELECT @@character_set_filesystem AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:79
SELECT @@global.character_set_filesystem AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:88
SELECT @@global.character_set_filesystem;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:89
SELECT @@session.character_set_filesystem AS res_is_utf8;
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
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:136
SELECT @@character_set_filesystem;
--#
-- source: suite/sys_vars/t/character_set_filesystem_basic.test:182
SELECT @@character_set_filesystem AS res_with_true;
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
-- source: suite/sys_vars/t/character_set_results_basic.test:51
SELECT character_set_results;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:54
SELECT @@session.character_set_results;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:57
SET global.character_set_results=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:62
SELECT session character_set_results;
--#
-- source: suite/sys_vars/t/character_set_results_basic.test:66
SELECT global character_set_results;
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
-- source: suite/sys_vars/t/character_set_results_basic.test:199
SELECT @@character_set_results AS res_with_true;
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
-- source: suite/sys_vars/t/character_set_results_func.test:56
CREATE TABLE t1(b CHAR(40) character set utf8mb3);
--#
-- source: suite/sys_vars/t/character_set_results_func.test:86
SELECT b, CHAR_LENGTH(b) FROM t1;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:52
SELECT character_set_server;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:55
SELECT @@session.character_set_server;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:58
SET global.character_set_server=utf8mb3;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:63
SELECT session character_set_server;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:67
SELECT global character_set_server;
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
-- source: suite/sys_vars/t/character_set_server_basic.test:141
SELECT @@character_set_server;
--#
-- source: suite/sys_vars/t/character_set_server_basic.test:197
SELECT @@character_set_server AS res_with_true;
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
-- source: suite/sys_vars/t/character_set_server_func.test:59
select @@character_set_database;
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
-- source: suite/sys_vars/t/character_sets_dir_basic.test:23
select * from performance_schema.global_variables where variable_name='character_sets_dir';
--#
-- source: suite/sys_vars/t/character_sets_dir_basic.test:25
select * from performance_schema.session_variables where variable_name='character_sets_dir';
--#
-- source: suite/sys_vars/t/check_proxy_users_basic.test:52
SELECT @@global.check_proxy_users = 0;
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
-- source: suite/sys_vars/t/collation_connection_basic.test:52
SELECT collation_connection;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:55
SELECT @@session.collation_connection;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:58
SET global.collation_connection=utf8mb3_unicode_ci;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:63
SELECT session collation_connection;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:67
SELECT global collation_connection;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:75
SELECT @@collation_connection AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:79
SELECT @@global.collation_connection;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:89
SELECT @@session.collation_connection AS res_is_utf8mb3_polish_ci;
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
-- source: suite/sys_vars/t/collation_connection_basic.test:172
SELECT @total_collations > 120;
--#
-- source: suite/sys_vars/t/collation_connection_basic.test:193
SELECT @@collation_connection AS res_with_true;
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
-- source: suite/sys_vars/t/collation_connection_func.test:58
SELECT @@collation_connection, @@character_set_database;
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
-- source: suite/sys_vars/t/collation_connection_func.test:70
SELECT _latin2'mysql'COLLATE latin2_general_ci='MySql';
--#
-- source: suite/sys_vars/t/collation_connection_func.test:72
SELECT _utf8mb3'mysql'COLLATE utf8mb3_danish_ci=_utf8mb3'MySql'COLLATE utf8mb3_unicode_ci;
--#
-- source: suite/sys_vars/t/collation_connection_func.test:78
CREATE TABLE t1(a CHAR(20)CHARACTER SET latin1 COLLATE latin1_german2_ci);
--#
-- source: suite/sys_vars/t/collation_database_basic.test:53
SELECT collation_database;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:56
SELECT @@session.collation_database;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:59
SET global.collation_database=utf8mb3_unicode_ci;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:64
SELECT session collation_database;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:68
SELECT global collation_database;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:76
SELECT DEFAULT_COLLATION_NAME FROM INFORMATION_SCHEMA.SCHEMATA WHERE SCHEMA_NAME=DATABASE();
--#
-- source: suite/sys_vars/t/collation_database_basic.test:77
SELECT @@collation_database AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:91
SELECT @@session.collation_database AS res_is_utf8mb3_polish_ci;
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
-- source: suite/sys_vars/t/collation_database_basic.test:138
SELECT @@collation_database;
--#
-- source: suite/sys_vars/t/collation_database_basic.test:194
SELECT @@collation_database AS res_with_true;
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
-- source: suite/sys_vars/t/collation_database_func.test:53
SELECT @@character_set_server,@@collation_server;
--#
-- source: suite/sys_vars/t/collation_database_func.test:59
SELECT @@collation_database, @@character_set_database;
--#
-- source: suite/sys_vars/t/collation_database_func.test:70
CREATE TABLE t1(a CHAR(20));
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
-- source: suite/sys_vars/t/collation_database_func.test:112
SELECT * FROM t1 ORDER BY a COLLATE latin1_swedish_ci;
--#
-- source: suite/sys_vars/t/collation_database_func.test:113
SELECT * FROM t1 ORDER BY a COLLATE latin1_german1_ci;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:52
SELECT collation_server;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:55
SELECT @@session.collation_server;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:58
SET global.collation_server=utf8mb3_unicode_ci;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:63
SELECT session collation_server;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:67
SELECT global collation_server;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:75
SELECT @@collation_server AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:79
SELECT @@global.collation_server;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:89
SELECT @@session.collation_server AS res_is_utf8mb3_polish_ci;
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
-- source: suite/sys_vars/t/collation_server_basic.test:137
SELECT @@collation_server;
--#
-- source: suite/sys_vars/t/collation_server_basic.test:195
SELECT @@collation_server AS res_with_true;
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
-- source: suite/sys_vars/t/collation_server_func.test:56
SELECT @@collation_server, @@character_set_server;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:49
SELECT @@global.completion_type;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:53
SELECT @@session.completion_type;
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
-- source: suite/sys_vars/t/completion_type_basic.test:151
SELECT @@completion_type = @@local.completion_type;
--#
-- source: suite/sys_vars/t/completion_type_basic.test:152
SELECT @@local.completion_type = @@session.completion_type;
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
-- source: suite/sys_vars/t/concurrent_insert_basic.test:55
SELECT @@global.concurrent_insert = 1;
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
--#
-- source: suite/sys_vars/t/concurrent_insert_func.test:97
INSERT INTO t1(name) VALUES('Record_7');
--#
-- source: suite/sys_vars/t/concurrent_insert_func.test:108
SELECT state,info FROM INFORMATION_SCHEMA.PROCESSLIST
WHERE state= "Waiting for table level lock" AND info LIKE "INSERT INTO t1%";
--#
-- source: suite/sys_vars/t/concurrent_insert_func.test:115
INSERT INTO t1(name) VALUES('Record_6');
--#
-- source: suite/sys_vars/t/concurrent_insert_func.test:143
INSERT INTO t1(name) VALUES('Record_5');
--#
-- source: suite/sys_vars/t/concurrent_insert_func.test:161
DELETE FROM t1 WHERE name ='Record_3';
--#
-- source: suite/sys_vars/t/connect_timeout_basic.test:46
SELECT @@global.connect_timeout;
--#
-- source: suite/sys_vars/t/connect_timeout_basic.test:55
SELECT @@global.connect_timeout = 5;
--#
-- source: suite/sys_vars/t/connect_timeout_basic.test:100
SELECT @@session.connect_timeout;
--#
-- source: suite/sys_vars/t/connect_timeout_basic.test:109
SELECT @@global.connect_timeout = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='connect_timeout';
--#
-- source: suite/sys_vars/t/connect_timeout_basic.test:131
SELECT @@connect_timeout = @@global.connect_timeout;
--#
-- source: suite/sys_vars/t/connect_timeout_basic.test:141
SET global.connect_timeout = 1;
--#
-- source: suite/sys_vars/t/connect_timeout_basic.test:143
SELECT global.connect_timeout;
--#
-- source: suite/sys_vars/t/connect_timeout_basic.test:145
SELECT connect_timeout;
--#
-- source: suite/sys_vars/t/connection_memory_chunk_size_basic.test:3
SELECT @@global.connection_memory_chunk_size;
--#
-- source: suite/sys_vars/t/connection_memory_chunk_size_basic.test:4
SELECT @@session.connection_memory_chunk_size;
--#
-- source: suite/sys_vars/t/connection_memory_limit_basic.test:4
SELECT @@global.connection_memory_limit;
--#
-- source: suite/sys_vars/t/connection_memory_limit_basic.test:5
SELECT @@session.connection_memory_limit;
--#
-- source: suite/sys_vars/t/connection_memory_status_limit_basic.test:4
SELECT @@global.connection_memory_status_limit;
--#
-- source: suite/sys_vars/t/connection_memory_status_limit_basic.test:7
SELECT @@session.connection_memory_status_limit;
--#
-- source: suite/sys_vars/t/container_aware_basic.test:6
select @@container_aware;
--#
-- source: suite/sys_vars/t/container_aware_basic.test:11
select @@global.container_aware;
--#
-- source: suite/sys_vars/t/container_aware_basic.test:13
select @@session.container_aware;
--#
-- source: suite/sys_vars/t/container_aware_basic.test:18
select * from performance_schema.global_variables where variable_name='container_aware';
--#
-- source: suite/sys_vars/t/container_aware_basic.test:19
select * from performance_schema.session_variables where variable_name='container_aware';
--#
-- source: suite/sys_vars/t/core_file_basic.test:2
SELECT * FROM performance_schema.global_variables
WHERE VARIABLE_NAME = 'core_file';
--#
-- source: suite/sys_vars/t/create_admin_listener_thread_basic.test:9
select @@global.create_admin_listener_thread;
--#
-- source: suite/sys_vars/t/create_admin_listener_thread_basic.test:11
select @@session.create_admin_listener_thread;
--#
-- source: suite/sys_vars/t/create_admin_listener_thread_basic.test:15
select * from performance_schema.global_variables where variable_name='create_admin_listener_thread';
--#
-- source: suite/sys_vars/t/create_admin_listener_thread_basic.test:16
select * from performance_schema.session_variables where variable_name='create_admin_listener_thread';
--#
-- source: suite/sys_vars/t/create_admin_listener_thread_basic.test:17
select * from performance_schema.variables_info where variable_name='create_admin_listener_thread';
--#
-- source: suite/sys_vars/t/cte_max_recursion_depth_func.test:5
SELECT @@cte_max_recursion_depth;
--#
-- source: suite/sys_vars/t/cte_max_recursion_depth_func.test:114
WITH RECURSIVE qn AS (
SELECT 1 AS a UNION ALL
SELECT 1+a FROM qn WHERE a<0)
SELECT COUNT(*) FROM qn;
--#
-- source: suite/sys_vars/t/datadir_basic.test:29
SELECT COUNT(@@GLOBAL.datadir);
--#
-- source: suite/sys_vars/t/datadir_basic.test:54
SELECT @@GLOBAL.datadir = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='datadir';
--#
-- source: suite/sys_vars/t/datadir_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='datadir';
--#
-- source: suite/sys_vars/t/datadir_basic.test:76
SELECT @@datadir = @@GLOBAL.datadir;
--#
-- source: suite/sys_vars/t/datadir_basic.test:86
SELECT COUNT(@@datadir);
--#
-- source: suite/sys_vars/t/datadir_basic.test:90
SELECT COUNT(@@local.datadir);
--#
-- source: suite/sys_vars/t/datadir_basic.test:94
SELECT COUNT(@@SESSION.datadir);
--#
-- source: suite/sys_vars/t/datadir_basic.test:101
SELECT datadir;
--#
-- source: suite/sys_vars/t/debug_a_global_flagset_basic.test:7
SELECT @@global.debug_a_global_flagset;
--#
-- source: suite/sys_vars/t/debug_a_global_flagset_basic.test:11
SELECT @@session.debug_a_global_flagset;
--#
-- source: suite/sys_vars/t/debug_a_global_flagset_basic.test:13
SELECT @@global.debug_a_global_flagset INTO @save;
--#
-- source: suite/sys_vars/t/debug_a_global_flagset_basic.test:18
SELECT * FROM performance_schema.global_variables WHERE variable_name="debug_a_global_flagset";
--#
-- source: suite/sys_vars/t/debug_a_global_flagset_basic.test:39
SELECT VARIABLE_VALUE FROM performance_schema.persisted_variables
  WHERE VARIABLE_NAME='debug_a_global_flagset';
--#
-- source: suite/sys_vars/t/debug_basic.test:7
select @@global.debug="1";
--#
-- source: suite/sys_vars/t/debug_basic.test:8
select @@session.debug;
--#
-- source: suite/sys_vars/t/debug_basic.test:14
select * from performance_schema.global_variables where variable_name="debug";
--#
-- source: suite/sys_vars/t/debug_basic.test:15
select * from performance_schema.session_variables where variable_name="debug";
--#
-- source: suite/sys_vars/t/debug_sensitive_session_string_basic.test:7
select @@global.debug_sensitive_session_string;
--#
-- source: suite/sys_vars/t/debug_sensitive_session_string_basic.test:9
select @@global.debug_sensitive_session_string into @save;
--#
-- source: suite/sys_vars/t/debug_sensitive_session_string_basic.test:16
select * from performance_schema.global_variables where variable_name="debug_sensitive_session_string";
--#
-- source: suite/sys_vars/t/debug_set_operations_secondary_overflow_at_basic.test:7
select @@global.debug_set_operations_secondary_overflow_at;
--#
-- source: suite/sys_vars/t/debug_set_operations_secondary_overflow_at_basic.test:9
select @@global.debug_set_operations_secondary_overflow_at into @save;
--#
-- source: suite/sys_vars/t/debug_set_operations_secondary_overflow_at_basic.test:16
select * from performance_schema.global_variables where variable_name="debug_set_operations_secondary_overflow_at";
--#
-- source: suite/sys_vars/t/debug_sync_basic.test:6
select @@global.debug_sync;
--#
-- source: suite/sys_vars/t/debug_sync_basic.test:7
select @@session.debug_sync;
--#
-- source: suite/sys_vars/t/debug_sync_basic.test:13
select * from performance_schema.global_variables where variable_name="debug_sync";
--#
-- source: suite/sys_vars/t/debug_sync_basic.test:14
select * from performance_schema.session_variables where variable_name="debug_sync";
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:1
SELECT @@GLOBAL.default_collation_for_utf8mb4;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:2
SELECT @@SESSION.default_collation_for_utf8mb4;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:7
SELECT @@default_collation_for_utf8mb4;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:37
SELECT COLLATION(_utf8mb4 'a');
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:38
SELECT COLLATION(_utf8mb4 'b' COLLATE utf8mb4_0900_ai_ci);
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:124
DROP TABLE db4_latin1.t1;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:217
SELECT f2('1', '2', '3', '4'), COLLATION(f2('1', '2', '3', '4'));
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:243
SELECT f3('1', '2', '3', '4'), COLLATION(f3('1', '2', '3', '4'));
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:269
SELECT f4('1', '2', '3', '4'), COLLATION(f4('1', '2', '3', '4'));
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:293
CREATE TABLE st1 (c1 INT ,c3 varchar(10) UNIQUE KEY);
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:295
ALTER TABLE st1 DROP COLUMN c1;
--#
-- source: suite/sys_vars/t/default_password_lifetime_basic.test:8
SELECT @@GLOBAL.default_password_lifetime;
--#
-- source: suite/sys_vars/t/default_password_lifetime_basic.test:10
SELECT @@SESSION.default_password_lifetime;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:41
SELECT @@global.default_storage_engine;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:45
SELECT @@session.default_storage_engine;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:110
SELECT @@global.default_storage_engine =
 VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='default_storage_engine';
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:121
SELECT @@session.default_storage_engine =
 VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='default_storage_engine';
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:146
SELECT @@default_storage_engine = @@local.default_storage_engine;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:147
SELECT @@local.default_storage_engine = @@session.default_storage_engine;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:158
SELECT local.default_storage_engine;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:160
SELECT session.default_storage_engine;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:162
SELECT default_storage_engine = @@session.default_storage_engine;
--#
-- source: suite/sys_vars/t/default_table_encryption_basic.test:113
SELECT @@session.default_table_encryption = true;
--#
-- source: suite/sys_vars/t/default_table_encryption_basic.test:116
SELECT @@session.default_table_encryption = false;
--#
-- source: suite/sys_vars/t/default_table_encryption_basic.test:122
SELECT @@global.default_table_encryption = false;
--#
-- source: suite/sys_vars/t/default_table_encryption_basic.test:125
SELECT @@global.default_table_encryption = true;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:94
SELECT @@global.default_tmp_storage_engine =
 VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='default_tmp_storage_engine';
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:105
SELECT @@session.default_tmp_storage_engine =
 VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='default_tmp_storage_engine';
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:128
SELECT @@default_tmp_storage_engine;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:130
SELECT local.default_tmp_storage_engine;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:132
SELECT session.default_tmp_storage_engine;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:134
SELECT default_tmp_storage_engine = @@session.default_tmp_storage_engine;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:141
CREATE TEMPORARY TABLE t2 (b INT);
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic_myisam.test:59
SELECT @@default_tmp_storage_engine = @@local.default_tmp_storage_engine;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic_myisam.test:60
SELECT @@local.default_tmp_storage_engine = @@session.default_tmp_storage_engine;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:49
SELECT @@global.default_week_format;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:53
SELECT @@session.default_week_format;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:61
SELECT @@global.default_week_format = 0;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:64
SELECT @@session.default_week_format = 0;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:128
SELECT @@global.default_week_format = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='default_week_format';
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:132
SELECT @@session.default_week_format = VARIABLE_VALUE 
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='default_week_format';
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:155
SELECT @@default_week_format = @@global.default_week_format;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:164
SELECT @@default_week_format = @@local.default_week_format;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:165
SELECT @@local.default_week_format = @@session.default_week_format;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:174
SELECT @@default_week_format;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:176
SET local.default_week_format = 1;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:178
SELECT local.default_week_format;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:180
SET session.default_week_format = 1;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:182
SELECT session.default_week_format;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:184
SELECT default_week_format = @@session.default_week_format;
--#
-- source: suite/sys_vars/t/default_week_format_func.test:30
SELECT WEEK('2008-01-20');
--#
-- source: suite/sys_vars/t/delay_key_write_basic.test:48
SELECT @@global.delay_key_write;
--#
-- source: suite/sys_vars/t/delay_key_write_basic.test:109
SELECT @@session.delay_key_write;
--#
-- source: suite/sys_vars/t/delay_key_write_basic.test:118
SELECT @@delay_key_write = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='delay_key_write';
--#
-- source: suite/sys_vars/t/delay_key_write_func.test:40
SELECT @@global.delay_key_write AS res_is_ON;
--#
-- source: suite/sys_vars/t/delay_key_write_func.test:48
SELECT @@global.delay_key_write AS res_is_ALL;
--#
-- source: suite/sys_vars/t/delay_key_write_func.test:58
CREATE PROCEDURE sp_addRecords (IN var1 INT,IN var2 INT)
BEGIN
   WHILE (var1 < var2) DO
      INSERT INTO t1 VALUES(var1,REPEAT('MYSQL',10),100000.0/var1);
      SET var1=var1+1;
   END WHILE;
END//
DELIMITER ;//
--enable_query_log


--echo '---check when delay_key_write is OFF---'



SET @@global.delay_key_write = OFF;


--disable_query_log
--disable_warnings
DROP TABLE IF EXISTS t1;
--enable_warnings

CREATE TABLE t1(
a INT PRIMARY KEY,
b VARCHAR(512),
c DOUBLE
) DELAY_KEY_WRITE = 1;
--enable_query_log


FLUSH STATUS;

CALL sp_addRecords(1,10);

SHOW STATUS LIKE 'Key_reads';
SHOW STATUS LIKE 'Key_writes';
SHOW STATUS LIKE 'Key_write_requests';
SELECT COUNT(*) FROM t1;


--echo '----check when delay_key_write is ON---'


SET @@global.delay_key_write = ON;

--disable_query_log
--disable_warnings
DROP TABLE IF EXISTS t1;
--enable_warnings

CREATE TABLE t1(
a INT PRIMARY KEY,
b VARCHAR(512),
c DOUBLE
) DELAY_KEY_WRITE = 1;
--enable_query_log

FLUSH STATUS;
CALL sp_addRecords(1,10);

SHOW STATUS LIKE 'Key_reads';
SHOW STATUS LIKE 'Key_writes';
SHOW STATUS LIKE 'Key_write_requests';
SELECT COUNT(*) FROM t1;


--echo '----check when delay_key_write is ALL---'

SET @@global.delay_key_write = ALL;

--disable_query_log
--disable_warnings
DROP TABLE IF EXISTS t1;
--enable_warnings

CREATE TABLE t1(
a INT PRIMARY KEY,
b VARCHAR(512),
c DOUBLE
) DELAY_KEY_WRITE = 0;
--enable_query_log

FLUSH STATUS;
CALL sp_addRecords(1,10);

SHOW STATUS LIKE 'Key_reads';
SHOW STATUS LIKE 'Key_writes';
SHOW STATUS LIKE 'Key_write_requests';
SELECT COUNT(*) FROM t1;

DROP PROCEDURE sp_addRecords;
DROP TABLE t1;
disconnect user1;

connection default;
SET @@global.delay_key_write= @start_value;
--#
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:50
SELECT @@global.delayed_insert_limit;
--#
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:59
SELECT @@global.delayed_insert_limit = 100;
--#
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:134
SELECT @@Session.delayed_insert_limit;
--#
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:143
SELECT VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='delayed_insert_limit'
  into @tmp;
--#
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:148
SELECT @@global.delayed_insert_limit = @tmp;
--#
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:151
SELECT VARIABLE_VALUE FROM performance_schema.session_variables
  WHERE VARIABLE_NAME='delayed_insert_limit'
  into @tmp;
--#
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:156
SELECT @@delayed_insert_limit = @tmp;
--#
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:175
SELECT @@delayed_insert_limit = @@global.delayed_insert_limit;
--#
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:185
SELECT @@delayed_insert_limit;
--#
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:187
SET local.delayed_insert_limit = 1;
--#
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:189
SELECT local.delayed_insert_limit;
--#
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:191
SET global.delayed_insert_limit = 1;
--#
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:193
SELECT global.delayed_insert_limit;
--#
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:195
SELECT delayed_insert_limit;
--#
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:197
SELECT @@session.delayed_insert_limit;
--#
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:46
SELECT @@global.delayed_insert_timeout;
--#
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:55
SELECT @@global.delayed_insert_timeout = 300;
--#
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:107
SELECT @@session.dalayed_insert_timeout;
--#
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:115
SELECT VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='delayed_insert_timeout'
into @tmp;
--#
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:121
SELECT @@global.delayed_insert_timeout = @tmp;
--#
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:124
SELECT VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='delayed_insert_timeout'
into @tmp;
--#
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:130
SELECT @@delayed_insert_timeout = @tmp;
--#
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:149
SELECT @@delayed_insert_timeout = @@global.delayed_insert_timeout;
--#
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:159
SELECT @@delayed_insert_timeout;
--#
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:161
SET local.delayed_insert_timeout = 1;
--#
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:163
SELECT local.delayed_insert_timeout;
--#
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:165
SET global.delayed_insert_timeout = 1;
--#
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:167
SELECT global.delayed_insert_timeout;
--#
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:169
SELECT delayed_insert_timeout;
--#
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:171
SELECT @@session.delayed_insert_timeout;
--#
-- source: suite/sys_vars/t/delayed_queue_size_basic.test:50
SELECT @@global.delayed_queue_size;
--#
-- source: suite/sys_vars/t/delayed_queue_size_basic.test:58
SELECT @@global.delayed_queue_size = 1000;
--#
-- source: suite/sys_vars/t/delayed_queue_size_basic.test:106
SELECT @@delayed_queue_size;
--#
-- source: suite/sys_vars/t/delayed_queue_size_basic.test:132
SELECT @@session.delayed_queue_size;
--#
-- source: suite/sys_vars/t/delayed_queue_size_basic.test:140
SELECT VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='delayed_queue_size'
into @tmp;
--#
-- source: suite/sys_vars/t/delayed_queue_size_basic.test:146
SELECT @@global.delayed_queue_size = @tmp;
--#
-- source: suite/sys_vars/t/delayed_queue_size_basic.test:149
SELECT VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='delayed_queue_size'
into @tmp;
--#
-- source: suite/sys_vars/t/delayed_queue_size_basic.test:155
SELECT @@delayed_queue_size = @tmp;
--#
-- source: suite/sys_vars/t/delayed_queue_size_basic.test:174
SELECT @@delayed_queue_size = @@global.delayed_queue_size;
--#
-- source: suite/sys_vars/t/delayed_queue_size_basic.test:186
SET local.delayed_queue_size = 1;
--#
-- source: suite/sys_vars/t/delayed_queue_size_basic.test:188
SELECT local.delayed_queue_size;
--#
-- source: suite/sys_vars/t/delayed_queue_size_basic.test:190
SET global.delayed_queue_size = 1;
--#
-- source: suite/sys_vars/t/delayed_queue_size_basic.test:192
SELECT global.delayed_queue_size;
--#
-- source: suite/sys_vars/t/delayed_queue_size_basic.test:194
SELECT delayed_queue_size;
--#
-- source: suite/sys_vars/t/disconnect_on_expired_password_basic.test:1
SELECT @@GLOBAL.disconnect_on_expired_password;
--#
-- source: suite/sys_vars/t/disconnect_on_expired_password_basic.test:8
SELECT @@disconnect_on_expired_password = @@GLOBAL.disconnect_on_expired_password;
--#
-- source: suite/sys_vars/t/disconnect_on_expired_password_basic.test:11
SELECT COUNT(@@local.disconnect_on_expired_password);
--#
-- source: suite/sys_vars/t/disconnect_on_expired_password_basic.test:14
SELECT COUNT(@@SESSION.disconnect_on_expired_password);
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:49
SELECT @@global.div_precision_increment;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:53
SELECT @@session.div_precision_increment;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:61
SELECT @@global.div_precision_increment = 4;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:64
SELECT @@session.div_precision_increment = 4;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:146
SELECT @@global.div_precision_increment = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='div_precision_increment';
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:157
SELECT @@session.div_precision_increment = VARIABLE_VALUE FROM performance_schema.session_variables WHERE VARIABLE_NAME='div_precision_increment';
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:174
SELECT @@div_precision_increment = @@global.div_precision_increment;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:183
SELECT @@div_precision_increment = @@local.div_precision_increment;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:184
SELECT @@local.div_precision_increment = @@session.div_precision_increment;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:193
SELECT @@div_precision_increment;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:195
SET local.div_precision_increment = 1;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:197
SELECT local.div_precision_increment;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:199
SET session.div_precision_increment = 1;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:201
SELECT session.div_precision_increment;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:203
SELECT div_precision_increment = @@session.div_precision_increment;
--#
-- source: suite/sys_vars/t/div_precision_increment_func.test:35
CREATE TABLE t1
(
id INT NOT NULL auto_increment,
PRIMARY KEY (id),
name VARCHAR(30),
salary INT
);
--#
-- source: suite/sys_vars/t/div_precision_increment_func.test:53
INSERT into t1(name, salary) values('Record_1', 100011);
--#
-- source: suite/sys_vars/t/div_precision_increment_func.test:54
INSERT into t1(name, salary) values('Record_2', 501);
--#
-- source: suite/sys_vars/t/div_precision_increment_func.test:55
INSERT into t1(name, salary) values('Record_3', 210);
--#
-- source: suite/sys_vars/t/div_precision_increment_func.test:57
SELECT name, salary, ((salary * 2.5)/1000) AS INCOME from t1;
--#
-- source: suite/sys_vars/t/div_precision_increment_func.test:60
SELECT 1/7;
--#
-- source: suite/sys_vars/t/div_precision_increment_func.test:77
CREATE TABLE t1
(
id INT NOT NULL auto_increment,
PRIMARY KEY (id),
name VARCHAR(30),
salary INT,
income_tax FLOAT
);
--#
-- source: suite/sys_vars/t/div_precision_increment_func.test:97
INSERT into t1(name, salary, income_tax) values('Record_1', 100011, 100011*2.5/1000);
--#
-- source: suite/sys_vars/t/div_precision_increment_func.test:98
INSERT into t1(name, salary, income_tax) values('Record_2', 501, 501*2.5/1000);
--#
-- source: suite/sys_vars/t/div_precision_increment_func.test:99
INSERT into t1(name, salary, income_tax) values('Record_3', 210, 210*2.5/1000);
--#
-- source: suite/sys_vars/t/div_precision_increment_func.test:107
SELECT @@global.div_precision_increment = 2;
--#
-- source: suite/sys_vars/t/div_precision_increment_func.test:108
SELECT @@session.div_precision_increment = 2;
--#
-- source: suite/sys_vars/t/div_precision_increment_func.test:111
INSERT into t1(name, salary, income_tax) values('Record_4', 100011, 100011*2.5/1000);
--#
-- source: suite/sys_vars/t/div_precision_increment_func.test:112
INSERT into t1(name, salary, income_tax) values('Record_5', 501, 501*2.5/1000);
--#
-- source: suite/sys_vars/t/div_precision_increment_func.test:113
INSERT into t1(name, salary, income_tax) values('Record_6', 210, 210*2.5/1000);
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:10
SELECT @global_enable_secondary_engine_statistics;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:15
SELECT @@enable_secondary_engine_statistics;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:42
SELECT @@global.enable_secondary_engine_statistics,
       @@session.enable_secondary_engine_statistics;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:48
SELECT @@session.enable_secondary_engine_statistics, VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='enable_secondary_engine_statistics';
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:52
SELECT @@global.enable_secondary_engine_statistics, VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='enable_secondary_engine_statistics';
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:57
SELECT @@enable_secondary_engine_statistics =
       @@session.enable_secondary_engine_statistics;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:61
SET local.enable_secondary_engine_statistics = OFF;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:63
SELECT local.enable_secondary_engine_statistics;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:65
SET session.enable_secondary_engine_statistics = OFF;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:67
SELECT session.enable_secondary_engine_statistics;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:69
SELECT enable_secondary_engine_statistics;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:77
SELECT @orig;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:81
SELECT @@global.enable_secondary_engine_statistics;
--#
-- source: suite/sys_vars/t/end_markers_in_json_basic.test:7
select @@global.end_markers_in_json;
--#
-- source: suite/sys_vars/t/end_markers_in_json_basic.test:8
select @@session.end_markers_in_json;
--#
-- source: suite/sys_vars/t/end_markers_in_json_basic.test:12
select * from performance_schema.global_variables where variable_name='end_markers_in_json';
--#
-- source: suite/sys_vars/t/end_markers_in_json_basic.test:13
select * from performance_schema.session_variables where variable_name='end_markers_in_json';
--#
-- source: suite/sys_vars/t/end_markers_in_json_basic.test:45
SELECT @@global.end_markers_in_json;
--#
-- source: suite/sys_vars/t/enforce_gtid_consistency_basic.test:16
select @@global.enforce_gtid_consistency;
--#
-- source: suite/sys_vars/t/enforce_gtid_consistency_basic.test:18
select @@session.enforce_gtid_consistency;
--#
-- source: suite/sys_vars/t/enforce_gtid_consistency_basic.test:22
select * from performance_schema.global_variables where variable_name='enforce_gtid_consistency';
--#
-- source: suite/sys_vars/t/enforce_gtid_consistency_basic.test:23
select * from performance_schema.session_variables where variable_name='enforce_gtid_consistency';
--#
-- source: suite/sys_vars/t/enforce_gtid_consistency_basic.test:36
select variable_value from performance_schema.global_variables
  where variable_name= 'enforce_gtid_consistency';
--#
-- source: suite/sys_vars/t/eq_range_index_dive_limit_basic.test:7
select @@global.eq_range_index_dive_limit;
--#
-- source: suite/sys_vars/t/eq_range_index_dive_limit_basic.test:8
select @@session.eq_range_index_dive_limit;
--#
-- source: suite/sys_vars/t/eq_range_index_dive_limit_basic.test:13
select * 
from performance_schema.global_variables 
where variable_name='eq_range_index_dive_limit';
--#
-- source: suite/sys_vars/t/eq_range_index_dive_limit_basic.test:17
select * 
from performance_schema.session_variables 
where variable_name='eq_range_index_dive_limit';
--#
-- source: suite/sys_vars/t/eq_range_index_dive_limit_basic.test:73
SELECT @@global.eq_range_index_dive_limit;
--#
-- source: suite/sys_vars/t/error_count_basic.test:33
SELECT COUNT(@@SESSION.error_count);
--#
-- source: suite/sys_vars/t/error_count_basic.test:58
SELECT @@SESSION.error_count = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='error_count';
--#
-- source: suite/sys_vars/t/error_count_basic.test:68
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='error_count';
--#
-- source: suite/sys_vars/t/error_count_basic.test:79
SELECT @@error_count = @@SESSION.error_count;
--#
-- source: suite/sys_vars/t/error_count_basic.test:89
SELECT COUNT(@@error_count);
--#
-- source: suite/sys_vars/t/error_count_basic.test:91
SELECT COUNT(@@local.error_count);
--#
-- source: suite/sys_vars/t/error_count_basic.test:97
SELECT COUNT(@@GLOBAL.error_count);
--#
-- source: suite/sys_vars/t/error_count_basic.test:101
SELECT COUNT(error_count);
--#
-- source: suite/sys_vars/t/event_scheduler_basic.test:101
SELECT @@session.event_scheduler;
--#
-- source: suite/sys_vars/t/event_scheduler_basic.test:110
SELECT @@global.event_scheduler = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='event_scheduler';
--#
-- source: suite/sys_vars/t/event_scheduler_basic.test:143
SELECT @@event_scheduler = @@global.event_scheduler;
--#
-- source: suite/sys_vars/t/event_scheduler_basic.test:152
SET local.event_scheduler = OFF;
--#
-- source: suite/sys_vars/t/event_scheduler_basic.test:154
SELECT local.event_scheduler;
--#
-- source: suite/sys_vars/t/event_scheduler_basic.test:156
SET global.event_scheduler = ON;
--#
-- source: suite/sys_vars/t/event_scheduler_basic.test:158
SELECT global.event_scheduler;
--#
-- source: suite/sys_vars/t/event_scheduler_basic.test:160
SELECT event_scheduler;
--#
-- source: suite/sys_vars/t/explicit_defaults_for_timestamp_basic.test:5
select @@global.explicit_defaults_for_timestamp into @save_global_explicit_defaults_for_timestamp;
--#
-- source: suite/sys_vars/t/explicit_defaults_for_timestamp_basic.test:6
select @@session.explicit_defaults_for_timestamp into @save_session_explicit_defaults_for_timestamp;
--#
-- source: suite/sys_vars/t/explicit_defaults_for_timestamp_basic.test:10
select * from performance_schema.global_variables where variable_name='explicit_defaults_for_timestamp';
--#
-- source: suite/sys_vars/t/explicit_defaults_for_timestamp_basic.test:11
select * from performance_schema.session_variables where variable_name='explicit_defaults_for_timestamp';
--#
-- source: suite/sys_vars/t/external_user_basic.test:1
SELECT @@SESSION.EXTERNAL_USER FROM DUAL;
--#
-- source: suite/sys_vars/t/flush_basic.test:47
SELECT @@global.flush;
--#
-- source: suite/sys_vars/t/flush_basic.test:113
SELECT @@session.flush;
--#
-- source: suite/sys_vars/t/flush_basic.test:122
SELECT IF(@@global.flush, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='flush';
--#
-- source: suite/sys_vars/t/flush_basic.test:145
SELECT @@flush = @@global.flush;
--#
-- source: suite/sys_vars/t/flush_basic.test:155
SET global.flush = 1;
--#
-- source: suite/sys_vars/t/flush_basic.test:157
SELECT global.flush;
--#
-- source: suite/sys_vars/t/flush_basic.test:159
SELECT flush;
--#
-- source: suite/sys_vars/t/flush_time_basic.test:6
select @@global.flush_time;
--#
-- source: suite/sys_vars/t/flush_time_basic.test:8
select @@session.flush_time;
--#
-- source: suite/sys_vars/t/flush_time_basic.test:12
select * from performance_schema.global_variables where variable_name='flush_time';
--#
-- source: suite/sys_vars/t/flush_time_basic.test:13
select * from performance_schema.session_variables where variable_name='flush_time';
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:47
SELECT @@session.foreign_key_checks;
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:59
SELECT session.foreign_key_checks;
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:62
SELECT local.foreign_key_checks;
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:97
SET @@session.foreign_key_checks = OF;
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:121
SELECT count(VARIABLE_VALUE) FROM performance_schema.global_variables WHERE VARIABLE_NAME='foreign_key_checks';
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:130
SELECT IF(@@session.foreign_key_checks, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='foreign_key_checks';
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:136
SELECT VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='foreign_key_checks';
--#
-- source: suite/sys_vars/t/foreign_key_checks_func.test:55
CREATE TABLE t1(a INT PRIMARY KEY)ENGINE = INNODB;
--#
-- source: suite/sys_vars/t/foreign_key_checks_func.test:56
CREATE TABLE t2(a INT PRIMARY KEY,b INT)ENGINE = INNODB;
--#
-- source: suite/sys_vars/t/foreign_key_checks_func.test:70
INSERT INTO t2 values (10,1);
--#
-- source: suite/sys_vars/t/foreign_key_checks_func.test:72
INSERT INTO t2 values (20,22);
--#
-- source: suite/sys_vars/t/foreign_key_checks_func.test:89
INSERT INTO t2 values (20,4);
--#
-- source: suite/sys_vars/t/foreign_key_checks_func.test:94
UPDATE t2 SET b=4 where a=20;
--#
-- source: suite/sys_vars/t/foreign_key_checks_func.test:105
INSERT INTO t2 values (10,1),(20,4);
--#
-- source: suite/sys_vars/t/foreign_key_checks_func.test:118
DELETE FROM t2 WHERE b not in (SELECT a from t1);
--#
-- source: suite/sys_vars/t/foreign_key_checks_func.test:123
INSERT INTO t2 values (20,2);
--#
-- source: suite/sys_vars/t/ft_boolean_syntax_basic.test:45
SELECT ft_boolean_syntax;
--#
-- source: suite/sys_vars/t/ft_boolean_syntax_basic.test:47
SELECT @@ft_boolean_syntax;
--#
-- source: suite/sys_vars/t/ft_boolean_syntax_basic.test:55
SELECT global ft_boolean_syntax;
--#
-- source: suite/sys_vars/t/ft_boolean_syntax_basic.test:74
SELECT @@session.ft_boolean_syntax;
--#
-- source: suite/sys_vars/t/ft_boolean_syntax_basic.test:76
SELECT @@local.ft_boolean_syntax;
--#
-- source: suite/sys_vars/t/ft_boolean_syntax_basic.test:138
SELECT @@global.ft_boolean_syntax = (SELECT VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='ft_boolean_syntax') AS res;
--#
-- source: suite/sys_vars/t/ft_boolean_syntax_func.test:59
CREATE TABLE articles (
   id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
   title VARCHAR(200),
   body TEXT,
   FULLTEXT (title,body)
);
--#
-- source: suite/sys_vars/t/ft_boolean_syntax_func.test:66
INSERT INTO articles (title,body) VALUES
('MySQL Tutorial','DBMS stands for DataBase ...'),
('How To',''),
('How To Use MySQL Well','After you went through a ...'),
('Optimizing MySQL','In this tutorial we will show .... Run command line ...'),
('1001 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
('100 Tips for Myisam','1. Myisam is faster than innodb 2. Tricks and Tips for Myisam...'),
('MySQL vs. YourSQL','In the following database comparison ...'),
('MySQL Security','When configured properly, MySQL ...'),
('Database Security','Configuring MySQL for ...');
--#
-- source: suite/sys_vars/t/ft_max_word_len_basic.test:4
select @@global.ft_max_word_len;
--#
-- source: suite/sys_vars/t/ft_max_word_len_basic.test:6
select @@session.ft_max_word_len;
--#
-- source: suite/sys_vars/t/ft_max_word_len_basic.test:10
select * from performance_schema.global_variables where variable_name='ft_max_word_len';
--#
-- source: suite/sys_vars/t/ft_max_word_len_basic.test:11
select * from performance_schema.session_variables where variable_name='ft_max_word_len';
--#
-- source: suite/sys_vars/t/ft_min_word_len_basic.test:4
select @@global.ft_min_word_len;
--#
-- source: suite/sys_vars/t/ft_min_word_len_basic.test:6
select @@session.ft_min_word_len;
--#
-- source: suite/sys_vars/t/ft_min_word_len_basic.test:10
select * from performance_schema.global_variables where variable_name='ft_min_word_len';
--#
-- source: suite/sys_vars/t/ft_min_word_len_basic.test:11
select * from performance_schema.session_variables where variable_name='ft_min_word_len';
--#
-- source: suite/sys_vars/t/ft_query_expansion_limit_basic.test:4
select @@global.ft_query_expansion_limit;
--#
-- source: suite/sys_vars/t/ft_query_expansion_limit_basic.test:6
select @@session.ft_query_expansion_limit;
--#
-- source: suite/sys_vars/t/ft_query_expansion_limit_basic.test:10
select * from performance_schema.global_variables where variable_name='ft_query_expansion_limit';
--#
-- source: suite/sys_vars/t/ft_query_expansion_limit_basic.test:11
select * from performance_schema.session_variables where variable_name='ft_query_expansion_limit';
--#
-- source: suite/sys_vars/t/ft_stopword_file_basic.test:4
select @@global.ft_stopword_file;
--#
-- source: suite/sys_vars/t/ft_stopword_file_basic.test:6
select @@session.ft_stopword_file;
--#
-- source: suite/sys_vars/t/ft_stopword_file_basic.test:10
select * from performance_schema.global_variables where variable_name='ft_stopword_file';
--#
-- source: suite/sys_vars/t/ft_stopword_file_basic.test:11
select * from performance_schema.session_variables where variable_name='ft_stopword_file';
--#
-- source: suite/sys_vars/t/general_log_basic.test:46
SELECT @@global.general_log = 0;
--#
-- source: suite/sys_vars/t/general_log_basic.test:98
SELECT @@session.general_log;
--#
-- source: suite/sys_vars/t/general_log_basic.test:107
SELECT IF(@@global.general_log, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='general_log';
--#
-- source: suite/sys_vars/t/general_log_basic.test:140
SELECT @@general_log = @@global.general_log;
--#
-- source: suite/sys_vars/t/general_log_basic.test:149
SET local.general_log = OFF;
--#
-- source: suite/sys_vars/t/general_log_basic.test:151
SELECT local.general_log;
--#
-- source: suite/sys_vars/t/general_log_basic.test:153
SET global.general_log = ON;
--#
-- source: suite/sys_vars/t/general_log_basic.test:155
SELECT global.general_log;
--#
-- source: suite/sys_vars/t/general_log_basic.test:157
SELECT general_log;
--#
-- source: suite/sys_vars/t/general_log_file_basic.test:49
SELECT RIGHT(@@global.general_log_file, length(@a)) = @a;
--#
-- source: suite/sys_vars/t/general_log_file_basic.test:69
SELECT @@global.general_log_file = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='general_log_file';
--#
-- source: suite/sys_vars/t/general_log_file_func.test:32
CREATE TABLE t1
(
id INT NOT NULL AUTO_INCREMENT,
PRIMARY KEY (id),
name VARCHAR(30)
);
--#
-- source: suite/sys_vars/t/general_log_func.test:96
SELECT @orig_file > @copy_file, left(@orig_file, length(@copy_file)) = @copy_file;
--#
-- source: suite/sys_vars/t/global_connection_memory_limit_basic.test:4
SELECT @@global.global_connection_memory_limit;
--#
-- source: suite/sys_vars/t/global_connection_memory_limit_basic.test:7
SELECT @@session.global_connection_memory_limit;
--#
-- source: suite/sys_vars/t/global_connection_memory_status_limit_basic.test:4
SELECT @@global.global_connection_memory_status_limit;
--#
-- source: suite/sys_vars/t/global_connection_memory_status_limit_basic.test:7
SELECT @@session.global_connection_memory_status_limit;
--#
-- source: suite/sys_vars/t/global_connection_memory_tracking_basic.test:3
SELECT @@global.global_connection_memory_tracking;
--#
-- source: suite/sys_vars/t/global_connection_memory_tracking_basic.test:4
SELECT @@session.global_connection_memory_tracking;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:50
SELECT @@global.group_concat_max_len;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:54
SELECT @@session.group_concat_max_len;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:63
SELECT @@global.group_concat_max_len = 1;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:66
SELECT @@session.group_concat_max_len = 1;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:134
SELECT @@global.group_concat_max_len = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='group_concat_max_len';
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:145
SELECT @@session.group_concat_max_len = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='group_concat_max_len';
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:168
SELECT @@group_concat_max_len = @@global.group_concat_max_len;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:177
SELECT @@group_concat_max_len = @@local.group_concat_max_len;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:178
SELECT @@local.group_concat_max_len = @@session.group_concat_max_len;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:187
SELECT @@group_concat_max_len;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:189
SELECT local.group_concat_max_len;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:191
SELECT session.group_concat_max_len;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:193
SELECT group_concat_max_len = @@session.group_concat_max_len;
--#
-- source: suite/sys_vars/t/group_concat_max_len_func.test:38
CREATE TABLE t1
(
id INT NOT NULL AUTO_INCREMENT,
PRIMARY KEY (id),
rollno INT NOT NULL,
name VARCHAR(30)
);
--#
-- source: suite/sys_vars/t/group_concat_max_len_func.test:56
INSERT INTO t1(rollno, name) VALUES(1, 'Record_1');
--#
-- source: suite/sys_vars/t/group_concat_max_len_func.test:57
INSERT INTO t1(rollno, name) VALUES(2, 'Record_2');
--#
-- source: suite/sys_vars/t/group_concat_max_len_func.test:58
INSERT INTO t1(rollno, name) VALUES(1, 'Record_3');
--#
-- source: suite/sys_vars/t/group_concat_max_len_func.test:59
INSERT INTO t1(rollno, name) VALUES(3, 'Record_4');
--#
-- source: suite/sys_vars/t/group_concat_max_len_func.test:60
INSERT INTO t1(rollno, name) VALUES(1, 'Record_5');
--#
-- source: suite/sys_vars/t/group_concat_max_len_func.test:61
INSERT INTO t1(rollno, name) VALUES(3, 'Record_6');
--#
-- source: suite/sys_vars/t/group_concat_max_len_func.test:62
INSERT INTO t1(rollno, name) VALUES(4, 'Record_7');
--#
-- source: suite/sys_vars/t/group_concat_max_len_func.test:63
INSERT INTO t1(rollno, name) VALUES(4, 'Record_8');
--#
-- source: suite/sys_vars/t/group_concat_max_len_func.test:85
SELECT id, rollno, GROUP_CONCAT(name) FROM t1 GROUP BY rollno;
--#
-- source: suite/sys_vars/t/group_concat_max_len_func.test:104
SELECT @@session.group_concat_max_len = 4;
--#
-- source: suite/sys_vars/t/gtid_executed_basic.test:9
select @@global.gtid_executed;
--#
-- source: suite/sys_vars/t/gtid_executed_basic.test:11
select @@session.gtid_executed;
--#
-- source: suite/sys_vars/t/gtid_executed_basic.test:15
select * from performance_schema.global_variables where variable_name='gtid_executed';
--#
-- source: suite/sys_vars/t/gtid_executed_basic.test:16
select * from performance_schema.session_variables where variable_name='gtid_executed';
--#
-- source: suite/sys_vars/t/gtid_executed_compression_period_basic.test:16
SELECT @@GLOBAL.gtid_executed_compression_period;
--#
-- source: suite/sys_vars/t/gtid_executed_compression_period_basic.test:21
SELECT * FROM performance_schema.global_variables WHERE
  VARIABLE_NAME = 'gtid_executed_compression_period';
--#
-- source: suite/sys_vars/t/gtid_executed_compression_period_basic.test:29
SELECT @@SESSION.gtid_executed_compression_period;
--#
-- source: suite/sys_vars/t/gtid_executed_compression_period_basic.test:38
SELECT * FROM performance_schema.session_variables WHERE
  VARIABLE_NAME ='gtid_executed_compression_period';
--#
-- source: suite/sys_vars/t/gtid_executed_compression_period_basic.test:77
SELECT @@global.gtid_executed_compression_period;
--#
-- source: suite/sys_vars/t/gtid_mode_basic.test:16
select @@global.gtid_mode;
--#
-- source: suite/sys_vars/t/gtid_mode_basic.test:18
select @@session.gtid_mode;
--#
-- source: suite/sys_vars/t/gtid_mode_basic.test:26
select * from performance_schema.global_variables where variable_name='gtid_mode';
--#
-- source: suite/sys_vars/t/gtid_mode_basic.test:27
select * from performance_schema.session_variables where variable_name='gtid_mode';
--#
-- source: suite/sys_vars/t/gtid_mode_basic.test:140
SELECT @@global.gtid_purged;
--#
-- source: suite/sys_vars/t/gtid_next_basic.test:12
select @@global.gtid_next;
--#
-- source: suite/sys_vars/t/gtid_next_basic.test:13
select @@session.gtid_next;
--#
-- source: suite/sys_vars/t/gtid_next_basic.test:17
select * from performance_schema.global_variables where variable_name='gtid_next';
--#
-- source: suite/sys_vars/t/gtid_next_basic.test:18
select * from performance_schema.session_variables where variable_name='gtid_next';
--#
-- source: suite/sys_vars/t/gtid_owned_basic.test:16
select @@global.gtid_owned;
--#
-- source: suite/sys_vars/t/gtid_owned_basic.test:17
select @@session.gtid_owned;
--#
-- source: suite/sys_vars/t/gtid_owned_basic.test:21
select * from performance_schema.global_variables where variable_name='gtid_owned';
--#
-- source: suite/sys_vars/t/gtid_owned_basic.test:22
select * from performance_schema.session_variables where variable_name='gtid_owned';
--#
-- source: suite/sys_vars/t/gtid_purged_basic.test:12
select @@global.gtid_purged;
--#
-- source: suite/sys_vars/t/gtid_purged_basic.test:14
select @@session.gtid_purged;
--#
-- source: suite/sys_vars/t/gtid_purged_basic.test:18
select * from performance_schema.global_variables where variable_name='gtid_purged';
--#
-- source: suite/sys_vars/t/gtid_purged_basic.test:19
select * from performance_schema.session_variables where variable_name='gtid_purged';
--#
-- source: suite/sys_vars/t/have_compress_basic.test:29
SELECT COUNT(@@GLOBAL.have_compress);
--#
-- source: suite/sys_vars/t/have_compress_basic.test:54
SELECT @@GLOBAL.have_compress = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='have_compress';
--#
-- source: suite/sys_vars/t/have_compress_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='have_compress';
--#
-- source: suite/sys_vars/t/have_compress_basic.test:76
SELECT @@have_compress = @@GLOBAL.have_compress;
--#
-- source: suite/sys_vars/t/have_compress_basic.test:86
SELECT COUNT(@@have_compress);
--#
-- source: suite/sys_vars/t/have_compress_basic.test:90
SELECT COUNT(@@local.have_compress);
--#
-- source: suite/sys_vars/t/have_compress_basic.test:94
SELECT COUNT(@@SESSION.have_compress);
--#
-- source: suite/sys_vars/t/have_compress_basic.test:101
SELECT have_compress;
--#
-- source: suite/sys_vars/t/have_dynamic_loading_basic.test:29
SELECT COUNT(@@GLOBAL.have_dynamic_loading);
--#
-- source: suite/sys_vars/t/have_dynamic_loading_basic.test:54
SELECT @@GLOBAL.have_dynamic_loading = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='have_dynamic_loading';
--#
-- source: suite/sys_vars/t/have_dynamic_loading_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='have_dynamic_loading';
--#
-- source: suite/sys_vars/t/have_dynamic_loading_basic.test:76
SELECT @@have_dynamic_loading = @@GLOBAL.have_dynamic_loading;
--#
-- source: suite/sys_vars/t/have_dynamic_loading_basic.test:86
SELECT COUNT(@@have_dynamic_loading);
--#
-- source: suite/sys_vars/t/have_dynamic_loading_basic.test:90
SELECT COUNT(@@local.have_dynamic_loading);
--#
-- source: suite/sys_vars/t/have_dynamic_loading_basic.test:94
SELECT COUNT(@@SESSION.have_dynamic_loading);
--#
-- source: suite/sys_vars/t/have_dynamic_loading_basic.test:101
SELECT have_dynamic_loading;
--#
-- source: suite/sys_vars/t/have_geometry_basic.test:29
SELECT COUNT(@@GLOBAL.have_geometry);
--#
-- source: suite/sys_vars/t/have_geometry_basic.test:54
SELECT @@GLOBAL.have_geometry = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='have_geometry';
--#
-- source: suite/sys_vars/t/have_geometry_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='have_geometry';
--#
-- source: suite/sys_vars/t/have_geometry_basic.test:76
SELECT @@have_geometry = @@GLOBAL.have_geometry;
--#
-- source: suite/sys_vars/t/have_geometry_basic.test:86
SELECT COUNT(@@have_geometry);
--#
-- source: suite/sys_vars/t/have_geometry_basic.test:90
SELECT COUNT(@@local.have_geometry);
--#
-- source: suite/sys_vars/t/have_geometry_basic.test:94
SELECT COUNT(@@SESSION.have_geometry);
--#
-- source: suite/sys_vars/t/have_geometry_basic.test:101
SELECT have_geometry;
--#
-- source: suite/sys_vars/t/have_profiling_basic.test:4
select @@global.have_profiling="1";
--#
-- source: suite/sys_vars/t/have_profiling_basic.test:6
select @@session.have_profiling;
--#
-- source: suite/sys_vars/t/have_profiling_basic.test:13
select * from performance_schema.global_variables where variable_name='have_profiling';
--#
-- source: suite/sys_vars/t/have_profiling_basic.test:15
select * from performance_schema.session_variables where variable_name='have_profiling';
--#
-- source: suite/sys_vars/t/have_query_cache_basic.test:29
SELECT COUNT(@@GLOBAL.have_query_cache);
--#
-- source: suite/sys_vars/t/have_query_cache_basic.test:54
SELECT @@GLOBAL.have_query_cache = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='have_query_cache';
--#
-- source: suite/sys_vars/t/have_query_cache_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='have_query_cache';
--#
-- source: suite/sys_vars/t/have_query_cache_basic.test:76
SELECT @@have_query_cache = @@GLOBAL.have_query_cache;
--#
-- source: suite/sys_vars/t/have_query_cache_basic.test:86
SELECT COUNT(@@have_query_cache);
--#
-- source: suite/sys_vars/t/have_query_cache_basic.test:90
SELECT COUNT(@@local.have_query_cache);
--#
-- source: suite/sys_vars/t/have_query_cache_basic.test:94
SELECT COUNT(@@SESSION.have_query_cache);
--#
-- source: suite/sys_vars/t/have_query_cache_basic.test:101
SELECT have_query_cache;
--#
-- source: suite/sys_vars/t/have_rtree_keys_basic.test:29
SELECT COUNT(@@GLOBAL.have_rtree_keys);
--#
-- source: suite/sys_vars/t/have_rtree_keys_basic.test:54
SELECT @@GLOBAL.have_rtree_keys = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='have_rtree_keys';
--#
-- source: suite/sys_vars/t/have_rtree_keys_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='have_rtree_keys';
--#
-- source: suite/sys_vars/t/have_rtree_keys_basic.test:76
SELECT @@have_rtree_keys = @@GLOBAL.have_rtree_keys;
--#
-- source: suite/sys_vars/t/have_rtree_keys_basic.test:86
SELECT COUNT(@@have_rtree_keys);
--#
-- source: suite/sys_vars/t/have_rtree_keys_basic.test:90
SELECT COUNT(@@local.have_rtree_keys);
--#
-- source: suite/sys_vars/t/have_rtree_keys_basic.test:94
SELECT COUNT(@@SESSION.have_rtree_keys);
--#
-- source: suite/sys_vars/t/have_rtree_keys_basic.test:101
SELECT have_rtree_keys;
--#
-- source: suite/sys_vars/t/have_statement_timeout_basic.test:5
SELECT COUNT(@@GLOBAL.have_statement_timeout);
--#
-- source: suite/sys_vars/t/have_statement_timeout_basic.test:20
SELECT @@GLOBAL.have_statement_timeout = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='have_statement_timeout';
--#
-- source: suite/sys_vars/t/have_statement_timeout_basic.test:30
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='have_statement_timeout';
--#
-- source: suite/sys_vars/t/have_statement_timeout_basic.test:38
SELECT @@have_statement_timeout = @@GLOBAL.have_statement_timeout;
--#
-- source: suite/sys_vars/t/have_statement_timeout_basic.test:43
SELECT COUNT(@@have_statement_timeout);
--#
-- source: suite/sys_vars/t/have_statement_timeout_basic.test:47
SELECT COUNT(@@local.have_statement_timeout);
--#
-- source: suite/sys_vars/t/have_statement_timeout_basic.test:51
SELECT COUNT(@@SESSION.have_statement_timeout);
--#
-- source: suite/sys_vars/t/have_statement_timeout_basic.test:58
SELECT have_statement_timeout;
--#
-- source: suite/sys_vars/t/have_symlink_basic.test:29
SELECT COUNT(@@GLOBAL.have_symlink);
--#
-- source: suite/sys_vars/t/have_symlink_basic.test:54
SELECT @@GLOBAL.have_symlink = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='have_symlink';
--#
-- source: suite/sys_vars/t/have_symlink_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='have_symlink';
--#
-- source: suite/sys_vars/t/have_symlink_basic.test:76
SELECT @@have_symlink = @@GLOBAL.have_symlink;
--#
-- source: suite/sys_vars/t/have_symlink_basic.test:86
SELECT COUNT(@@have_symlink);
--#
-- source: suite/sys_vars/t/have_symlink_basic.test:90
SELECT COUNT(@@local.have_symlink);
--#
-- source: suite/sys_vars/t/have_symlink_basic.test:94
SELECT COUNT(@@SESSION.have_symlink);
--#
-- source: suite/sys_vars/t/have_symlink_basic.test:101
SELECT have_symlink;
--#
-- source: suite/sys_vars/t/histogram_generation_max_mem_size_basic.test:10
SELECT @@session.histogram_generation_max_mem_size;
--#
-- source: suite/sys_vars/t/histogram_generation_max_mem_size_basic.test:39
SELECT * FROM performance_schema.session_variables
WHERE VARIABLE_NAME='histogram_generation_max_mem_size';
--#
-- source: suite/sys_vars/t/host_cache_size_basic.test:6
select @@global.host_cache_size;
--#
-- source: suite/sys_vars/t/host_cache_size_basic.test:9
select @@session.host_cache_size;
--#
-- source: suite/sys_vars/t/host_cache_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='host_cache_size';
--#
-- source: suite/sys_vars/t/host_cache_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='host_cache_size';
--#
-- source: suite/sys_vars/t/hostname_basic.test:29
SELECT COUNT(@@GLOBAL.hostname);
--#
-- source: suite/sys_vars/t/hostname_basic.test:54
SELECT @@GLOBAL.hostname = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='hostname';
--#
-- source: suite/sys_vars/t/hostname_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='hostname';
--#
-- source: suite/sys_vars/t/hostname_basic.test:76
SELECT @@hostname = @@GLOBAL.hostname;
--#
-- source: suite/sys_vars/t/hostname_basic.test:86
SELECT COUNT(@@hostname);
--#
-- source: suite/sys_vars/t/hostname_basic.test:90
SELECT COUNT(@@local.hostname);
--#
-- source: suite/sys_vars/t/hostname_basic.test:94
SELECT COUNT(@@SESSION.hostname);
--#
-- source: suite/sys_vars/t/hostname_basic.test:101
SELECT hostname;
--#
-- source: suite/sys_vars/t/identity_basic.test:49
SELECT @@session.identity;
--#
-- source: suite/sys_vars/t/identity_basic.test:58
SELECT @@session.identity = 0;
--#
-- source: suite/sys_vars/t/identity_basic.test:115
SELECT @@global.identity;
--#
-- source: suite/sys_vars/t/identity_basic.test:124
SELECT @@global.identity = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='identity';
--#
-- source: suite/sys_vars/t/identity_basic.test:129
SELECT @@session.identity = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='identity';
--#
-- source: suite/sys_vars/t/identity_basic.test:162
SELECT @@identity = @@session.identity;
--#
-- source: suite/sys_vars/t/identity_basic.test:163
SELECT @@session.identity = @@local.identity;
--#
-- source: suite/sys_vars/t/identity_basic.test:173
SELECT @@identity;
--#
-- source: suite/sys_vars/t/identity_basic.test:175
SET local.identity = 1;
--#
-- source: suite/sys_vars/t/identity_basic.test:177
SELECT local.identity;
--#
-- source: suite/sys_vars/t/identity_basic.test:179
SET session.identity = 1;
--#
-- source: suite/sys_vars/t/identity_basic.test:181
SELECT session.identity;
--#
-- source: suite/sys_vars/t/identity_basic.test:183
SELECT identity = @@session.identity;
--#
-- source: suite/sys_vars/t/identity_func.test:33
CREATE TABLE t1
(
id INT NOT NULL auto_increment,
PRIMARY KEY (id),
name VARCHAR(30)
) ENGINE = INNODB;
--#
-- source: suite/sys_vars/t/identity_func.test:41
CREATE TABLE t2
(
id INT NOT NULL auto_increment,
PRIMARY KEY (id),
name VARCHAR(30)
) ENGINE = INNODB;
--#
-- source: suite/sys_vars/t/identity_func.test:54
SELECT @@identity = 0;
--#
-- source: suite/sys_vars/t/identity_func.test:67
SELECT @@identity from t1;
--#
-- source: suite/sys_vars/t/identity_func.test:71
INSERT into t2(name) values('Record_1');
--#
-- source: suite/sys_vars/t/identity_func.test:74
SELECT @@identity from t2;
--#
-- source: suite/sys_vars/t/identity_func.test:94
INSERT into t1(name) values('Record_1_1');
--#
-- source: suite/sys_vars/t/identity_func.test:95
INSERT into t1(name) values('Record_1_2');
--#
-- source: suite/sys_vars/t/identity_func.test:101
INSERT into t2(name) values('Record_1_3');
--#
-- source: suite/sys_vars/t/immediate_server_version_basic.test:16
SELECT @@GLOBAL.immediate_server_version;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:4
SELECT @@global.information_schema_stats_expiry;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:7
SELECT @@session.information_schema_stats_expiry;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:87
SELECT @@information_schema_stats_expiry = @@global.information_schema_stats_expiry;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:93
SELECT @@information_schema_stats_expiry = @@local.information_schema_stats_expiry;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:94
SELECT @@local.information_schema_stats_expiry = @@session.information_schema_stats_expiry;
--#
-- source: suite/sys_vars/t/init_connect_basic.test:36
SELECT @global_start_value AS INIT_VALUE;
--#
-- source: suite/sys_vars/t/init_connect_basic.test:44
SELECT init_connect;
--#
-- source: suite/sys_vars/t/init_connect_basic.test:46
SELECT @@init_connect;
--#
-- source: suite/sys_vars/t/init_connect_basic.test:49
SELECT @@global.init_connect;
--#
-- source: suite/sys_vars/t/init_connect_basic.test:54
SELECT global init_connect;
--#
-- source: suite/sys_vars/t/init_connect_basic.test:76
SELECT @@session.init_connect;
--#
-- source: suite/sys_vars/t/init_connect_basic.test:78
SELECT @@local.init_connect;
--#
-- source: suite/sys_vars/t/init_connect_basic.test:99
SELECT hex(@@global.init_connect);
--#
-- source: suite/sys_vars/t/init_connect_basic.test:145
SELECT @@global.init_connect = (SELECT VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='init_connect') AS res;
--#
-- source: suite/sys_vars/t/init_file_basic.test:4
select @@global.init_file;
--#
-- source: suite/sys_vars/t/init_file_basic.test:6
select @@session.init_file;
--#
-- source: suite/sys_vars/t/init_file_basic.test:10
select * from performance_schema.global_variables where variable_name='init_file';
--#
-- source: suite/sys_vars/t/init_file_basic.test:11
select * from performance_schema.session_variables where variable_name='init_file';
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_basic.test:14
select @@global.innodb_adaptive_flushing in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_basic.test:15
select @@global.innodb_adaptive_flushing;
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_basic.test:17
select @@session.innodb_adaptive_flushing;
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_adaptive_flushing';
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_adaptive_flushing';
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_basic.test:81
SELECT @@global.innodb_adaptive_flushing;
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_lwm_basic.test:47
SELECT @@global.innodb_adaptive_flushing_lwm;
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_lwm_basic.test:56
SELECT @@innodb_adaptive_flushing_lwm;
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_lwm_basic.test:59
SELECT local.innodb_adaptive_flushing_lwm;
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_lwm_basic.test:113
SELECT @@global.innodb_adaptive_flushing_lwm =
 VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_adaptive_flushing_lwm';
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_lwm_basic.test:119
SELECT VARIABLE_VALUE FROM performance_schema.global_variables
 WHERE VARIABLE_NAME='innodb_adaptive_flushing_lwm';
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_basic.test:14
select @@global.innodb_adaptive_hash_index in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_basic.test:17
select @@session.innodb_adaptive_hash_index;
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_adaptive_hash_index';
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_adaptive_hash_index';
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_basic.test:81
SELECT @@global.innodb_adaptive_hash_index;
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_parts_basic.test:5
SELECT COUNT(@@GLOBAL.innodb_adaptive_hash_index_parts);
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_parts_basic.test:28
SELECT @@GLOBAL.innodb_adaptive_hash_index_parts = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_adaptive_hash_index_parts';
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_parts_basic.test:36
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_adaptive_hash_index_parts';
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_parts_basic.test:47
SELECT @@innodb_adaptive_hash_index_parts = @@GLOBAL.innodb_adaptive_hash_index_parts;
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_parts_basic.test:56
SELECT COUNT(@@innodb_adaptive_hash_index_parts);
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_parts_basic.test:60
SELECT COUNT(@@local.innodb_adaptive_hash_index_parts);
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_parts_basic.test:64
SELECT COUNT(@@SESSION.innodb_adaptive_hash_index_parts);
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_parts_basic.test:71
SELECT innodb_adaptive_hash_index_parts;
--#
-- source: suite/sys_vars/t/innodb_api_bk_commit_interval_basic.test:13
SELECT @@global.innodb_api_bk_commit_interval > 0;
--#
-- source: suite/sys_vars/t/innodb_api_bk_commit_interval_basic.test:14
SELECT @@global.innodb_api_bk_commit_interval <= 1024*1024*1024;
--#
-- source: suite/sys_vars/t/innodb_api_bk_commit_interval_basic.test:15
SELECT @@global.innodb_api_bk_commit_interval;
--#
-- source: suite/sys_vars/t/innodb_api_bk_commit_interval_basic.test:18
SELECT @@session.innodb_api_bk_commit_interval;
--#
-- source: suite/sys_vars/t/innodb_api_bk_commit_interval_basic.test:22
SELECT * FROM performance_schema.global_variables 
WHERE variable_name='innodb_api_bk_commit_interval';
--#
-- source: suite/sys_vars/t/innodb_api_bk_commit_interval_basic.test:24
SELECT * FROM performance_schema.session_variables 
WHERE variable_name='innodb_api_bk_commit_interval';
--#
-- source: suite/sys_vars/t/innodb_api_disable_rowlock_basic.test:30
SELECT COUNT(@@GLOBAL.innodb_api_disable_rowlock);
--#
-- source: suite/sys_vars/t/innodb_api_disable_rowlock_basic.test:55
SELECT IF(@@GLOBAL.innodb_api_disable_rowlock, 'ON', 'OFF') = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_api_disable_rowlock';
--#
-- source: suite/sys_vars/t/innodb_api_disable_rowlock_basic.test:65
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_api_disable_rowlock';
--#
-- source: suite/sys_vars/t/innodb_api_disable_rowlock_basic.test:77
SELECT @@innodb_api_disable_rowlock = @@GLOBAL.innodb_api_enable_binlog;
--#
-- source: suite/sys_vars/t/innodb_api_disable_rowlock_basic.test:87
SELECT COUNT(@@innodb_api_disable_rowlock);
--#
-- source: suite/sys_vars/t/innodb_api_disable_rowlock_basic.test:91
SELECT COUNT(@@local.innodb_api_disable_rowlock);
--#
-- source: suite/sys_vars/t/innodb_api_disable_rowlock_basic.test:95
SELECT COUNT(@@SESSION.innodb_api_disable_rowlock);
--#
-- source: suite/sys_vars/t/innodb_api_disable_rowlock_basic.test:102
SELECT innodb_api_disable_rowlock;
--#
-- source: suite/sys_vars/t/innodb_api_enable_binlog_basic.test:30
SELECT COUNT(@@GLOBAL.innodb_api_enable_binlog);
--#
-- source: suite/sys_vars/t/innodb_api_enable_binlog_basic.test:55
SELECT IF(@@GLOBAL.innodb_api_enable_binlog, 'ON', 'OFF') = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_api_enable_binlog';
--#
-- source: suite/sys_vars/t/innodb_api_enable_binlog_basic.test:65
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_api_enable_binlog';
--#
-- source: suite/sys_vars/t/innodb_api_enable_binlog_basic.test:77
SELECT @@innodb_api_enable_binlog = @@GLOBAL.innodb_api_enable_binlog;
--#
-- source: suite/sys_vars/t/innodb_api_enable_binlog_basic.test:87
SELECT COUNT(@@innodb_api_enable_binlog);
--#
-- source: suite/sys_vars/t/innodb_api_enable_binlog_basic.test:91
SELECT COUNT(@@local.innodb_api_enable_binlog);
--#
-- source: suite/sys_vars/t/innodb_api_enable_binlog_basic.test:95
SELECT COUNT(@@SESSION.innodb_api_enable_binlog);
--#
-- source: suite/sys_vars/t/innodb_api_enable_binlog_basic.test:102
SELECT innodb_api_enable_binlog;
--#
-- source: suite/sys_vars/t/innodb_api_enable_mdl_basic.test:30
SELECT COUNT(@@GLOBAL.innodb_api_enable_mdl);
--#
-- source: suite/sys_vars/t/innodb_api_enable_mdl_basic.test:55
SELECT IF(@@GLOBAL.innodb_api_enable_mdl, 'ON', 'OFF') = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_api_enable_mdl';
--#
-- source: suite/sys_vars/t/innodb_api_enable_mdl_basic.test:65
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_api_enable_mdl';
--#
-- source: suite/sys_vars/t/innodb_api_enable_mdl_basic.test:77
SELECT @@innodb_api_enable_mdl = @@GLOBAL.innodb_api_enable_mdl;
--#
-- source: suite/sys_vars/t/innodb_api_enable_mdl_basic.test:87
SELECT COUNT(@@innodb_api_enable_mdl);
--#
-- source: suite/sys_vars/t/innodb_api_enable_mdl_basic.test:91
SELECT COUNT(@@local.innodb_api_enable_mdl);
--#
-- source: suite/sys_vars/t/innodb_api_enable_mdl_basic.test:95
SELECT COUNT(@@SESSION.innodb_api_enable_mdl);
--#
-- source: suite/sys_vars/t/innodb_api_enable_mdl_basic.test:102
SELECT innodb_api_enable_mdl;
--#
-- source: suite/sys_vars/t/innodb_api_trx_level_basic.test:13
SELECT @@global.innodb_api_trx_level >=0;
--#
-- source: suite/sys_vars/t/innodb_api_trx_level_basic.test:14
SELECT @@global.innodb_api_trx_level <=3;
--#
-- source: suite/sys_vars/t/innodb_api_trx_level_basic.test:15
SELECT @@global.innodb_api_trx_level;
--#
-- source: suite/sys_vars/t/innodb_api_trx_level_basic.test:18
SELECT @@session.innodb_api_trx_level;
--#
-- source: suite/sys_vars/t/innodb_api_trx_level_basic.test:22
SELECT * FROM performance_schema.global_variables 
WHERE variable_name='innodb_api_trx_level';
--#
-- source: suite/sys_vars/t/innodb_api_trx_level_basic.test:24
SELECT * FROM performance_schema.session_variables 
WHERE variable_name='innodb_api_trx_level';
--#
-- source: suite/sys_vars/t/innodb_autoextend_increment_basic.test:47
SELECT @@global.innodb_autoextend_increment ;
--#
-- source: suite/sys_vars/t/innodb_autoextend_increment_basic.test:56
SELECT @@innodb_autoextend_increment ;
--#
-- source: suite/sys_vars/t/innodb_autoextend_increment_basic.test:59
SELECT local.innodb_autoextend_increment ;
--#
-- source: suite/sys_vars/t/innodb_autoextend_increment_basic.test:82
SELECT @@global.innodb_autoextend_increment;
--#
-- source: suite/sys_vars/t/innodb_autoextend_increment_basic.test:105
SELECT @@global.innodb_autoextend_increment  = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_autoextend_increment';
--#
-- source: suite/sys_vars/t/innodb_autoextend_increment_basic.test:111
SELECT VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_autoextend_increment';
--#
-- source: suite/sys_vars/t/innodb_autoinc_lock_mode_basic.test:60
SELECT @@innodb_autoinc_lock_mode;
--#
-- source: suite/sys_vars/t/innodb_autoinc_lock_mode_basic.test:64
SELECT local.innodb_autoinc_lock_mode;
--#
-- source: suite/sys_vars/t/innodb_autoinc_lock_mode_basic.test:78
SELECT @@global.innodb_autoinc_lock_mode = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_autoinc_lock_mode';
--#
-- source: suite/sys_vars/t/innodb_autoinc_lock_mode_basic.test:84
SELECT VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_autoinc_lock_mode';
--#
-- source: suite/sys_vars/t/innodb_autoinc_lock_mode_func.test:43
CREATE TABLE t1(
a INT AUTO_INCREMENT PRIMARY KEY,
b CHAR
) ENGINE=INNODB, AUTO_INCREMENT=100;
--#
-- source: suite/sys_vars/t/innodb_autoinc_lock_mode_func.test:48
INSERT INTO t1 (a,b) VALUES (5,'a'), (NULL,'b'), (1,'c'), (NULL,'d');
--#
-- source: suite/sys_vars/t/innodb_autoinc_lock_mode_func.test:49
INSERT INTO t1 (a,b) VALUES (NULL,'e');
--#
-- source: suite/sys_vars/t/innodb_background_drop_list_empty_basic.test:16
SELECT @@global.innodb_background_drop_list_empty;
--#
-- source: suite/sys_vars/t/innodb_buf_flush_list_now_basic.test:9
SELECT @@global.innodb_buf_flush_list_now;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_chunk_size_basic.test:5
SELECT COUNT(@@GLOBAL.innodb_buffer_pool_chunk_size);
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_chunk_size_basic.test:28
SELECT @@GLOBAL.innodb_buffer_pool_chunk_size = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_buffer_pool_chunk_size';
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_chunk_size_basic.test:36
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_buffer_pool_chunk_size';
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_chunk_size_basic.test:47
SELECT @@innodb_buffer_pool_chunk_size = @@GLOBAL.innodb_buffer_pool_chunk_size;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_chunk_size_basic.test:56
SELECT COUNT(@@innodb_buffer_pool_chunk_size);
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_chunk_size_basic.test:60
SELECT COUNT(@@local.innodb_buffer_pool_chunk_size);
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_chunk_size_basic.test:64
SELECT COUNT(@@SESSION.innodb_buffer_pool_chunk_size);
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_chunk_size_basic.test:71
SELECT innodb_buffer_pool_chunk_size;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_debug_basic.test:9
SELECT @@global.innodb_buffer_pool_debug;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_dump_at_shutdown_basic.test:14
SELECT @@global.innodb_buffer_pool_dump_at_shutdown;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_dump_now_basic.test:13
SELECT @@global.innodb_buffer_pool_dump_now;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_evict_basic.test:4
SELECT @@global.innodb_buffer_pool_evict;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_in_core_file_basic.test:6
SELECT @@session.innodb_buffer_pool_in_core_file;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_in_core_file_basic.test:11
SELECT * FROM performance_schema.global_variables
WHERE variable_name='innodb_buffer_pool_in_core_file';
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_in_core_file_basic.test:13
SELECT * FROM performance_schema.session_variables
WHERE variable_name='innodb_buffer_pool_in_core_file';
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_instances_basic.test:31
SELECT COUNT(@@GLOBAL.innodb_buffer_pool_instances);
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_instances_basic.test:56
SELECT @@GLOBAL.innodb_buffer_pool_instances = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_buffer_pool_instances';
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_instances_basic.test:66
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_buffer_pool_instances';
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_instances_basic.test:78
SELECT @@innodb_buffer_pool_instances = @@GLOBAL.innodb_buffer_pool_instances;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_instances_basic.test:88
SELECT COUNT(@@innodb_buffer_pool_instances);
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_instances_basic.test:92
SELECT COUNT(@@local.innodb_buffer_pool_instances);
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_instances_basic.test:96
SELECT COUNT(@@SESSION.innodb_buffer_pool_instances);
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_instances_basic.test:103
SELECT innodb_buffer_pool_instances;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_load_abort_basic.test:14
SELECT @@global.innodb_buffer_pool_load_abort;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_size_basic.test:37
SELECT COUNT(@@GLOBAL.innodb_buffer_pool_size);
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_size_basic.test:62
SELECT @@GLOBAL.innodb_buffer_pool_size = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_buffer_pool_size';
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_size_basic.test:72
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_buffer_pool_size';
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_size_basic.test:84
SELECT @@innodb_buffer_pool_size = @@GLOBAL.innodb_buffer_pool_size;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_size_basic.test:94
SELECT COUNT(@@innodb_buffer_pool_size);
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_size_basic.test:98
SELECT COUNT(@@local.innodb_buffer_pool_size);
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_size_basic.test:102
SELECT COUNT(@@SESSION.innodb_buffer_pool_size);
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_size_basic.test:109
SELECT innodb_buffer_pool_size;
--#
-- source: suite/sys_vars/t/innodb_change_buffer_max_size_basic.test:14
select @@global.innodb_change_buffer_max_size between 0 and 50;
--#
-- source: suite/sys_vars/t/innodb_change_buffer_max_size_basic.test:15
select @@global.innodb_change_buffer_max_size;
--#
-- source: suite/sys_vars/t/innodb_change_buffer_max_size_basic.test:17
select @@session.innodb_change_buffer_max_size;
--#
-- source: suite/sys_vars/t/innodb_change_buffer_max_size_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_change_buffer_max_size';
--#
-- source: suite/sys_vars/t/innodb_change_buffer_max_size_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_change_buffer_max_size';
--#
-- source: suite/sys_vars/t/innodb_change_buffer_max_size_basic.test:70
SELECT @@global.innodb_change_buffer_max_size;
--#
-- source: suite/sys_vars/t/innodb_change_buffering_basic.test:14
select @@global.innodb_change_buffering in ('all', 'deletes', 'changes', 'inserts', 'none', 'purges');
--#
-- source: suite/sys_vars/t/innodb_change_buffering_basic.test:17
select @@session.innodb_change_buffering;
--#
-- source: suite/sys_vars/t/innodb_change_buffering_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_change_buffering';
--#
-- source: suite/sys_vars/t/innodb_change_buffering_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_change_buffering';
--#
-- source: suite/sys_vars/t/innodb_change_buffering_debug_basic.test:9
select @@global.innodb_change_buffering_debug in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_change_buffering_debug_basic.test:10
select @@global.innodb_change_buffering_debug;
--#
-- source: suite/sys_vars/t/innodb_change_buffering_debug_basic.test:12
select @@session.innodb_change_buffering_debug;
--#
-- source: suite/sys_vars/t/innodb_change_buffering_debug_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_change_buffering_debug';
--#
-- source: suite/sys_vars/t/innodb_change_buffering_debug_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_change_buffering_debug';
--#
-- source: suite/sys_vars/t/innodb_change_buffering_debug_basic.test:59
SELECT @@global.innodb_change_buffering_debug;
--#
-- source: suite/sys_vars/t/innodb_cmp_per_index_enabled_basic.test:4
SELECT @@global.innodb_cmp_per_index_enabled;
--#
-- source: suite/sys_vars/t/innodb_cmp_per_index_enabled_basic.test:33
CREATE TABLE t (a INT) ENGINE=INNODB KEY_BLOCK_SIZE=8;
--#
-- source: suite/sys_vars/t/innodb_commit_concurrency_basic.test:47
SELECT @@global.innodb_commit_concurrency;
--#
-- source: suite/sys_vars/t/innodb_commit_concurrency_basic.test:56
SELECT @@innodb_commit_concurrency;
--#
-- source: suite/sys_vars/t/innodb_commit_concurrency_basic.test:60
SELECT local.innodb_commit_concurrency;
--#
-- source: suite/sys_vars/t/innodb_commit_concurrency_basic.test:112
SELECT @@global.innodb_commit_concurrency =
 VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_commit_concurrency';
--#
-- source: suite/sys_vars/t/innodb_commit_concurrency_basic.test:116
SELECT VARIABLE_VALUE FROM performance_schema.global_variables
 WHERE VARIABLE_NAME='innodb_commit_concurrency';
--#
-- source: suite/sys_vars/t/innodb_compress_debug_basic.test:18
select @@global.innodb_compress_debug <= 2;
--#
-- source: suite/sys_vars/t/innodb_compress_debug_basic.test:19
select @@global.innodb_compress_debug;
--#
-- source: suite/sys_vars/t/innodb_compress_debug_basic.test:21
select @@session.innodb_compress_debug;
--#
-- source: suite/sys_vars/t/innodb_compress_debug_basic.test:24
select * from performance_schema.global_variables where variable_name='innodb_compress_debug';
--#
-- source: suite/sys_vars/t/innodb_compress_debug_basic.test:25
select * from performance_schema.session_variables where variable_name='innodb_compress_debug';
--#
-- source: suite/sys_vars/t/innodb_compress_debug_basic.test:71
SELECT @@global.innodb_compress_debug;
--#
-- source: suite/sys_vars/t/innodb_compression_failure_threshold_pct_basic.test:48
SELECT @@global.innodb_compression_failure_threshold_pct;
--#
-- source: suite/sys_vars/t/innodb_compression_failure_threshold_pct_basic.test:60
SELECT local.innodb_compression_failure_threshold_pct;
--#
-- source: suite/sys_vars/t/innodb_compression_failure_threshold_pct_basic.test:112
SELECT @@global.innodb_compression_failure_threshold_pct =
 VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_compression_failure_threshold_pct';
--#
-- source: suite/sys_vars/t/innodb_compression_failure_threshold_pct_basic.test:118
SELECT VARIABLE_VALUE FROM performance_schema.global_variables
 WHERE VARIABLE_NAME='innodb_compression_failure_threshold_pct';
--#
-- source: suite/sys_vars/t/innodb_compression_level_basic.test:14
select @@global.innodb_compression_level <= 9;
--#
-- source: suite/sys_vars/t/innodb_compression_level_basic.test:15
select @@global.innodb_compression_level;
--#
-- source: suite/sys_vars/t/innodb_compression_level_basic.test:17
select @@session.innodb_compression_level;
--#
-- source: suite/sys_vars/t/innodb_compression_level_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_compression_level';
--#
-- source: suite/sys_vars/t/innodb_compression_level_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_compression_level';
--#
-- source: suite/sys_vars/t/innodb_compression_level_basic.test:71
SELECT @@global.innodb_compression_level;
--#
-- source: suite/sys_vars/t/innodb_compression_pad_pct_max_basic.test:47
SELECT @@global.innodb_compression_pad_pct_max;
--#
-- source: suite/sys_vars/t/innodb_compression_pad_pct_max_basic.test:56
SELECT @@innodb_compression_pad_pct_max;
--#
-- source: suite/sys_vars/t/innodb_compression_pad_pct_max_basic.test:59
SELECT local.innodb_compression_pad_pct_max;
--#
-- source: suite/sys_vars/t/innodb_compression_pad_pct_max_basic.test:105
SELECT @@global.innodb_compression_pad_pct_max =
 VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_compression_pad_pct_max';
--#
-- source: suite/sys_vars/t/innodb_compression_pad_pct_max_basic.test:111
SELECT VARIABLE_VALUE FROM performance_schema.global_variables
 WHERE VARIABLE_NAME='innodb_compression_pad_pct_max';
--#
-- source: suite/sys_vars/t/innodb_concurrency_tickets_basic.test:47
SELECT @@global.innodb_concurrency_tickets;
--#
-- source: suite/sys_vars/t/innodb_concurrency_tickets_basic.test:56
SELECT @@innodb_concurrency_tickets;
--#
-- source: suite/sys_vars/t/innodb_concurrency_tickets_basic.test:59
SELECT local.innodb_concurrency_tickets;
--#
-- source: suite/sys_vars/t/innodb_concurrency_tickets_basic.test:88
SELECT @@global.innodb_concurrency_tickets IN (4294967296,4294967295);
--#
-- source: suite/sys_vars/t/innodb_concurrency_tickets_basic.test:93
SELECT @@global.innodb_concurrency_tickets IN (12345678901,4294967295);
--#
-- source: suite/sys_vars/t/innodb_concurrency_tickets_basic.test:98
SELECT @@global.innodb_concurrency_tickets IN (18446744073709551615,4294967295);
--#
-- source: suite/sys_vars/t/innodb_concurrency_tickets_basic.test:137
SELECT @@global.innodb_concurrency_tickets =
 VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_concurrency_tickets';
--#
-- source: suite/sys_vars/t/innodb_concurrency_tickets_basic.test:143
SELECT VARIABLE_VALUE FROM performance_schema.global_variables
 WHERE VARIABLE_NAME='innodb_concurrency_tickets';
--#
-- source: suite/sys_vars/t/innodb_data_file_path_basic.test:30
SELECT COUNT(@@GLOBAL.innodb_data_file_path);
--#
-- source: suite/sys_vars/t/innodb_data_file_path_basic.test:55
SELECT @@GLOBAL.innodb_data_file_path = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_data_file_path';
--#
-- source: suite/sys_vars/t/innodb_data_file_path_basic.test:65
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_data_file_path';
--#
-- source: suite/sys_vars/t/innodb_data_file_path_basic.test:77
SELECT @@innodb_data_file_path = @@GLOBAL.innodb_data_file_path;
--#
-- source: suite/sys_vars/t/innodb_data_file_path_basic.test:87
SELECT COUNT(@@innodb_data_file_path);
--#
-- source: suite/sys_vars/t/innodb_data_file_path_basic.test:91
SELECT COUNT(@@local.innodb_data_file_path);
--#
-- source: suite/sys_vars/t/innodb_data_file_path_basic.test:95
SELECT COUNT(@@SESSION.innodb_data_file_path);
--#
-- source: suite/sys_vars/t/innodb_data_file_path_basic.test:102
SELECT innodb_data_file_path;
--#
-- source: suite/sys_vars/t/innodb_data_home_dir_basic.test:30
SELECT COUNT(@@GLOBAL.innodb_data_home_dir);
--#
-- source: suite/sys_vars/t/innodb_data_home_dir_basic.test:55
SELECT @@GLOBAL.innodb_data_home_dir = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_data_home_dir';
--#
-- source: suite/sys_vars/t/innodb_data_home_dir_basic.test:65
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_data_home_dir';
--#
-- source: suite/sys_vars/t/innodb_data_home_dir_basic.test:77
SELECT @@innodb_data_home_dir = @@GLOBAL.innodb_data_home_dir;
--#
-- source: suite/sys_vars/t/innodb_data_home_dir_basic.test:87
SELECT COUNT(@@innodb_data_home_dir);
--#
-- source: suite/sys_vars/t/innodb_data_home_dir_basic.test:91
SELECT COUNT(@@local.innodb_data_home_dir);
--#
-- source: suite/sys_vars/t/innodb_data_home_dir_basic.test:95
SELECT COUNT(@@SESSION.innodb_data_home_dir);
--#
-- source: suite/sys_vars/t/innodb_data_home_dir_basic.test:102
SELECT innodb_data_home_dir;
--#
-- source: suite/sys_vars/t/innodb_ddl_buffer_size_basic.test:4
SELECT @@global.innodb_ddl_buffer_size;
--#
-- source: suite/sys_vars/t/innodb_ddl_buffer_size_basic.test:5
SELECT @@session.innodb_ddl_buffer_size;
--#
-- source: suite/sys_vars/t/innodb_ddl_buffer_size_basic.test:10
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='innodb_ddl_buffer_size';
--#
-- source: suite/sys_vars/t/innodb_ddl_buffer_size_basic.test:13
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='innodb_ddl_buffer_size';
--#
-- source: suite/sys_vars/t/innodb_ddl_threads_basic.test:4
SELECT @@global.innodb_ddl_threads;
--#
-- source: suite/sys_vars/t/innodb_ddl_threads_basic.test:5
SELECT @@session.innodb_ddl_threads;
--#
-- source: suite/sys_vars/t/innodb_ddl_threads_basic.test:10
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='innodb_ddl_threads';
--#
-- source: suite/sys_vars/t/innodb_ddl_threads_basic.test:13
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='innodb_ddl_threads';
--#
-- source: suite/sys_vars/t/innodb_deadlock_detect_basic.test:9
select @@global.innodb_deadlock_detect in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_deadlock_detect_basic.test:10
select @@global.innodb_deadlock_detect;
--#
-- source: suite/sys_vars/t/innodb_deadlock_detect_basic.test:12
select @@session.innodb_deadlock_detect in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_deadlock_detect_basic.test:14
select @@session.innodb_deadlock_detect;
--#
-- source: suite/sys_vars/t/innodb_deadlock_detect_basic.test:52
SELECT @@global.innodb_deadlock_detect;
--#
-- source: suite/sys_vars/t/innodb_directories_basic.test:5
select @@global.innodb_directories;
--#
-- source: suite/sys_vars/t/innodb_directories_basic.test:7
select @@session.innodb_directories;
--#
-- source: suite/sys_vars/t/innodb_directories_basic.test:11
select * from performance_schema.global_variables where variable_name='innodb_directories';
--#
-- source: suite/sys_vars/t/innodb_directories_basic.test:12
select * from performance_schema.session_variables where variable_name='innodb_directories';
--#
-- source: suite/sys_vars/t/innodb_disable_sort_file_cache_basic.test:14
select @@global.innodb_disable_sort_file_cache in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_disable_sort_file_cache_basic.test:15
select @@global.innodb_disable_sort_file_cache;
--#
-- source: suite/sys_vars/t/innodb_disable_sort_file_cache_basic.test:17
select @@session.innodb_disable_sort_file_cache;
--#
-- source: suite/sys_vars/t/innodb_disable_sort_file_cache_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_disable_sort_file_cache';
--#
-- source: suite/sys_vars/t/innodb_disable_sort_file_cache_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_disable_sort_file_cache';
--#
-- source: suite/sys_vars/t/innodb_disable_sort_file_cache_basic.test:81
SELECT @@global.innodb_disable_sort_file_cache;
--#
-- source: suite/sys_vars/t/innodb_doublewrite_basic.test:1
SELECT COUNT(@@GLOBAL.innodb_doublewrite);
--#
-- source: suite/sys_vars/t/innodb_doublewrite_basic.test:12
SELECT @@GLOBAL.innodb_doublewrite = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_doublewrite';
--#
-- source: suite/sys_vars/t/innodb_doublewrite_basic.test:22
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_doublewrite';
--#
-- source: suite/sys_vars/t/innodb_doublewrite_basic.test:28
SELECT @@innodb_doublewrite = @@GLOBAL.innodb_doublewrite;
--#
-- source: suite/sys_vars/t/innodb_doublewrite_basic.test:32
SELECT COUNT(@@innodb_doublewrite);
--#
-- source: suite/sys_vars/t/innodb_doublewrite_basic.test:36
SELECT COUNT(@@local.innodb_doublewrite);
--#
-- source: suite/sys_vars/t/innodb_doublewrite_basic.test:40
SELECT COUNT(@@SESSION.innodb_doublewrite);
--#
-- source: suite/sys_vars/t/innodb_doublewrite_basic.test:49
SELECT @@global.innodb_doublewrite;
--#
-- source: suite/sys_vars/t/innodb_doublewrite_batch_size_basic.test:1
SELECT COUNT(@@GLOBAL.innodb_doublewrite_batch_size);
--#
-- source: suite/sys_vars/t/innodb_doublewrite_batch_size_basic.test:14
SELECT @@GLOBAL.innodb_doublewrite_batch_size = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_doublewrite_batch_size';
--#
-- source: suite/sys_vars/t/innodb_doublewrite_batch_size_basic.test:24
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_doublewrite_batch_size';
--#
-- source: suite/sys_vars/t/innodb_doublewrite_batch_size_basic.test:30
SELECT @@innodb_doublewrite_batch_size = @@GLOBAL.innodb_doublewrite_pages;
--#
-- source: suite/sys_vars/t/innodb_doublewrite_batch_size_basic.test:34
SELECT COUNT(@@innodb_doublewrite_batch_size);
--#
-- source: suite/sys_vars/t/innodb_doublewrite_batch_size_basic.test:38
SELECT COUNT(@@local.innodb_doublewrite_batch_size);
--#
-- source: suite/sys_vars/t/innodb_doublewrite_batch_size_basic.test:42
SELECT COUNT(@@SESSION.innodb_doublewrite_batch_size);
--#
-- source: suite/sys_vars/t/innodb_doublewrite_batch_size_basic.test:49
SELECT innodb_doublewrite_batch_size;
--#
-- source: suite/sys_vars/t/innodb_doublewrite_dir_basic.test:6
select @@global.innodb_doublewrite_dir;
--#
-- source: suite/sys_vars/t/innodb_doublewrite_dir_basic.test:8
select @@session.innodb_doublewrite_dir;
--#
-- source: suite/sys_vars/t/innodb_doublewrite_dir_basic.test:12
select * from performance_schema.global_variables where variable_name='innodb_doublewrite_dir';
--#
-- source: suite/sys_vars/t/innodb_doublewrite_dir_basic.test:13
select * from performance_schema.session_variables where variable_name='innodb_doublewrite_dir';
--#
-- source: suite/sys_vars/t/innodb_doublewrite_files_basic.test:4
select @@global.innodb_doublewrite_files in (2, 64);
--#
-- source: suite/sys_vars/t/innodb_doublewrite_files_basic.test:5
select @@global.innodb_doublewrite_files;
--#
-- source: suite/sys_vars/t/innodb_doublewrite_files_basic.test:8
select * from performance_schema.global_variables where variable_name='innodb_doublewrite_files';
--#
-- source: suite/sys_vars/t/innodb_doublewrite_pages_basic.test:1
SELECT COUNT(@@GLOBAL.innodb_doublewrite_pages);
--#
-- source: suite/sys_vars/t/innodb_doublewrite_pages_basic.test:14
SELECT @@GLOBAL.innodb_doublewrite_pages = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_doublewrite_pages';
--#
-- source: suite/sys_vars/t/innodb_doublewrite_pages_basic.test:24
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_doublewrite_pages';
--#
-- source: suite/sys_vars/t/innodb_doublewrite_pages_basic.test:30
SELECT @@innodb_doublewrite_pages = @@GLOBAL.innodb_doublewrite_pages;
--#
-- source: suite/sys_vars/t/innodb_doublewrite_pages_basic.test:34
SELECT COUNT(@@innodb_doublewrite_pages);
--#
-- source: suite/sys_vars/t/innodb_doublewrite_pages_basic.test:38
SELECT COUNT(@@local.innodb_doublewrite_pages);
--#
-- source: suite/sys_vars/t/innodb_doublewrite_pages_basic.test:42
SELECT COUNT(@@SESSION.innodb_doublewrite_pages);
--#
-- source: suite/sys_vars/t/innodb_doublewrite_pages_basic.test:49
SELECT innodb_doublewrite_pages;
--#
-- source: suite/sys_vars/t/innodb_extend_and_initialize_basic.test:49
SELECT @@global.innodb_extend_and_initialize;
--#
-- source: suite/sys_vars/t/innodb_fast_shutdown_basic.test:59
SELECT @@innodb_fast_shutdown;
--#
-- source: suite/sys_vars/t/innodb_fast_shutdown_basic.test:62
SELECT global.innodb_fast_shutdown;
--#
-- source: suite/sys_vars/t/innodb_fast_shutdown_basic.test:148
SELECT count(VARIABLE_VALUE) AS res_is_0
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='innodb_fast_shutdown';
--#
-- source: suite/sys_vars/t/innodb_fast_shutdown_basic.test:160
SELECT @@global.innodb_fast_shutdown =
VARIABLE_VALUE FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_fast_shutdown';
--#
-- source: suite/sys_vars/t/innodb_fil_make_page_dirty_debug_basic.test:9
SELECT @@global.innodb_fil_make_page_dirty_debug;
--#
-- source: suite/sys_vars/t/innodb_fil_make_page_dirty_debug_basic.test:24
create table t1 (f1 int primary key) engine = innodb;
--#
-- source: suite/sys_vars/t/innodb_fil_make_page_dirty_debug_basic.test:25
select space from information_schema.innodb_tables
where name = 'test/t1' into @space_id;
--#
-- source: suite/sys_vars/t/innodb_file_io_threads_basic.test:30
SELECT COUNT(@@GLOBAL.innodb_read_io_threads);
--#
-- source: suite/sys_vars/t/innodb_file_io_threads_basic.test:32
SELECT COUNT(@@GLOBAL.innodb_write_io_threads);
--#
-- source: suite/sys_vars/t/innodb_file_io_threads_basic.test:64
SELECT @@GLOBAL.innodb_read_io_threads = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_read_io_threads';
--#
-- source: suite/sys_vars/t/innodb_file_io_threads_basic.test:74
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_read_io_threads';
--#
-- source: suite/sys_vars/t/innodb_file_io_threads_basic.test:81
SELECT @@GLOBAL.innodb_write_io_threads = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_write_io_threads';
--#
-- source: suite/sys_vars/t/innodb_file_io_threads_basic.test:91
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_write_io_threads';
--#
-- source: suite/sys_vars/t/innodb_file_io_threads_basic.test:102
SELECT @@innodb_read_io_threads = @@GLOBAL.innodb_read_io_threads;
--#
-- source: suite/sys_vars/t/innodb_file_io_threads_basic.test:105
SELECT @@innodb_write_io_threads = @@GLOBAL.innodb_write_io_threads;
--#
-- source: suite/sys_vars/t/innodb_file_io_threads_basic.test:115
SELECT COUNT(@@innodb_read_io_threads);
--#
-- source: suite/sys_vars/t/innodb_file_io_threads_basic.test:119
SELECT COUNT(@@local.innodb_read_io_threads);
--#
-- source: suite/sys_vars/t/innodb_file_io_threads_basic.test:123
SELECT COUNT(@@SESSION.innodb_read_io_threads);
--#
-- source: suite/sys_vars/t/innodb_file_io_threads_basic.test:130
SELECT innodb_read_io_threads;
--#
-- source: suite/sys_vars/t/innodb_file_io_threads_basic.test:133
SELECT COUNT(@@innodb_write_io_threads);
--#
-- source: suite/sys_vars/t/innodb_file_io_threads_basic.test:137
SELECT COUNT(@@local.innodb_write_io_threads);
--#
-- source: suite/sys_vars/t/innodb_file_io_threads_basic.test:141
SELECT COUNT(@@SESSION.innodb_write_io_threads);
--#
-- source: suite/sys_vars/t/innodb_file_io_threads_basic.test:148
SELECT innodb_write_io_threads;
--#
-- source: suite/sys_vars/t/innodb_file_per_table_basic.test:34
SELECT COUNT(@@GLOBAL.innodb_file_per_table);
--#
-- source: suite/sys_vars/t/innodb_file_per_table_basic.test:61
SELECT IF(@@GLOBAL.innodb_file_per_table,'ON','OFF') = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_file_per_table';
--#
-- source: suite/sys_vars/t/innodb_file_per_table_basic.test:71
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_file_per_table';
--#
-- source: suite/sys_vars/t/innodb_file_per_table_basic.test:83
SELECT @@innodb_file_per_table = @@GLOBAL.innodb_file_per_table;
--#
-- source: suite/sys_vars/t/innodb_file_per_table_basic.test:93
SELECT COUNT(@@innodb_file_per_table);
--#
-- source: suite/sys_vars/t/innodb_file_per_table_basic.test:97
SELECT COUNT(@@local.innodb_file_per_table);
--#
-- source: suite/sys_vars/t/innodb_file_per_table_basic.test:101
SELECT COUNT(@@SESSION.innodb_file_per_table);
--#
-- source: suite/sys_vars/t/innodb_file_per_table_basic.test:108
SELECT innodb_file_per_table;
--#
-- source: suite/sys_vars/t/innodb_fill_factor_basic.test:10
select @@global.innodb_fill_factor;
--#
-- source: suite/sys_vars/t/innodb_fill_factor_basic.test:12
select @@session.innodb_fill_factor;
--#
-- source: suite/sys_vars/t/innodb_fill_factor_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_fill_factor';
--#
-- source: suite/sys_vars/t/innodb_fill_factor_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_fill_factor';
--#
-- source: suite/sys_vars/t/innodb_fill_factor_basic.test:26
select @@innodb_fill_factor;
--#
-- source: suite/sys_vars/t/innodb_flush_log_at_timeout_basic.test:51
SELECT @@global.innodb_flush_log_at_timeout;
--#
-- source: suite/sys_vars/t/innodb_flush_log_at_timeout_basic.test:60
SELECT @@innodb_flush_log_at_timeout;
--#
-- source: suite/sys_vars/t/innodb_flush_log_at_timeout_basic.test:64
SELECT local.innodb_flush_log_at_timeout;
--#
-- source: suite/sys_vars/t/innodb_flush_log_at_timeout_basic.test:119
SELECT @@global.innodb_flush_log_at_timeout =
 VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_flush_log_at_timeout';
--#
-- source: suite/sys_vars/t/innodb_flush_log_at_timeout_basic.test:125
SELECT VARIABLE_VALUE FROM performance_schema.global_variables
 WHERE VARIABLE_NAME='innodb_flush_log_at_timeout';
--#
-- source: suite/sys_vars/t/innodb_flush_log_at_trx_commit_basic.test:60
SELECT @@innodb_flush_log_at_trx_commit;
--#
-- source: suite/sys_vars/t/innodb_flush_log_at_trx_commit_basic.test:64
SELECT local.innodb_flush_log_at_trx_commit;
--#
-- source: suite/sys_vars/t/innodb_flush_log_at_trx_commit_basic.test:123
SELECT @@global.innodb_flush_log_at_trx_commit =
 VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_flush_log_at_trx_commit';
--#
-- source: suite/sys_vars/t/innodb_flush_log_at_trx_commit_basic.test:129
SELECT VARIABLE_VALUE FROM performance_schema.global_variables
 WHERE VARIABLE_NAME='innodb_flush_log_at_trx_commit';
--#
-- source: suite/sys_vars/t/innodb_flush_method_basic.test:30
SELECT @@GLOBAL.innodb_flush_method IN ('fsync', 'O_DIRECT', 'unbuffered');
--#
-- source: suite/sys_vars/t/innodb_flush_method_basic.test:55
SELECT @@GLOBAL.innodb_flush_method = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_flush_method';
--#
-- source: suite/sys_vars/t/innodb_flush_method_basic.test:65
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_flush_method';
--#
-- source: suite/sys_vars/t/innodb_flush_method_basic.test:77
SELECT @@innodb_flush_method = @@GLOBAL.innodb_flush_method;
--#
-- source: suite/sys_vars/t/innodb_flush_method_basic.test:87
SELECT COUNT(@@innodb_flush_method);
--#
-- source: suite/sys_vars/t/innodb_flush_method_basic.test:91
SELECT COUNT(@@local.innodb_flush_method);
--#
-- source: suite/sys_vars/t/innodb_flush_method_basic.test:95
SELECT COUNT(@@SESSION.innodb_flush_method);
--#
-- source: suite/sys_vars/t/innodb_flush_method_basic.test:98
SELECT COUNT(@@GLOBAL.innodb_flush_method);
--#
-- source: suite/sys_vars/t/innodb_flush_method_basic.test:102
SELECT innodb_flush_method;
--#
-- source: suite/sys_vars/t/innodb_flush_method_unix.test:3
select @@innodb_flush_method;
--#
-- source: suite/sys_vars/t/innodb_flush_method_unix.test:14
create table t(a serial) engine=innodb;
--#
-- source: suite/sys_vars/t/innodb_flush_method_windows.test:4
select @@innodb_use_native_aio;
--#
-- source: suite/sys_vars/t/innodb_flush_method_windows.test:17
insert into t values(0);
--#
-- source: suite/sys_vars/t/innodb_flush_neighbors_basic.test:13
select @@global.innodb_flush_neighbors;
--#
-- source: suite/sys_vars/t/innodb_flush_neighbors_basic.test:15
select @@session.innodb_flush_neighbors;
--#
-- source: suite/sys_vars/t/innodb_flush_neighbors_basic.test:19
select * from performance_schema.global_variables where variable_name='innodb_flush_neighbors';
--#
-- source: suite/sys_vars/t/innodb_flush_neighbors_basic.test:20
select * from performance_schema.session_variables where variable_name='innodb_flush_neighbors';
--#
-- source: suite/sys_vars/t/innodb_flush_neighbors_basic.test:84
SELECT @@global.innodb_flush_neighbors;
--#
-- source: suite/sys_vars/t/innodb_flush_sync_basic.test:9
select @@global.innodb_flush_sync in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_flush_sync_basic.test:10
select @@global.innodb_flush_sync;
--#
-- source: suite/sys_vars/t/innodb_flush_sync_basic.test:12
select @@session.innodb_flush_sync;
--#
-- source: suite/sys_vars/t/innodb_flush_sync_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_flush_sync';
--#
-- source: suite/sys_vars/t/innodb_flush_sync_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_flush_sync';
--#
-- source: suite/sys_vars/t/innodb_flushing_avg_loops_basic.test:47
SELECT @@global.innodb_flushing_avg_loops;
--#
-- source: suite/sys_vars/t/innodb_flushing_avg_loops_basic.test:56
SELECT @@innodb_flushing_avg_loops;
--#
-- source: suite/sys_vars/t/innodb_flushing_avg_loops_basic.test:59
SELECT local.innodb_flushing_avg_loops;
--#
-- source: suite/sys_vars/t/innodb_flushing_avg_loops_basic.test:109
SELECT @@global.innodb_flushing_avg_loops =
 VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_flushing_avg_loops';
--#
-- source: suite/sys_vars/t/innodb_flushing_avg_loops_basic.test:115
SELECT VARIABLE_VALUE FROM performance_schema.global_variables
 WHERE VARIABLE_NAME='innodb_flushing_avg_loops';
--#
-- source: suite/sys_vars/t/innodb_force_load_corrupted_basic.test:30
SELECT COUNT(@@GLOBAL.innodb_force_load_corrupted);
--#
-- source: suite/sys_vars/t/innodb_force_load_corrupted_basic.test:55
SELECT IF(@@GLOBAL.innodb_force_load_corrupted, "ON", "OFF") = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_force_load_corrupted';
--#
-- source: suite/sys_vars/t/innodb_force_load_corrupted_basic.test:65
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_force_load_corrupted';
--#
-- source: suite/sys_vars/t/innodb_force_load_corrupted_basic.test:77
SELECT @@innodb_force_load_corrupted = @@GLOBAL.innodb_force_load_corrupted;
--#
-- source: suite/sys_vars/t/innodb_force_load_corrupted_basic.test:87
SELECT COUNT(@@innodb_force_load_corrupted);
--#
-- source: suite/sys_vars/t/innodb_force_load_corrupted_basic.test:91
SELECT COUNT(@@local.innodb_force_load_corrupted);
--#
-- source: suite/sys_vars/t/innodb_force_load_corrupted_basic.test:95
SELECT COUNT(@@SESSION.innodb_force_load_corrupted);
--#
-- source: suite/sys_vars/t/innodb_force_load_corrupted_basic.test:102
SELECT innodb_force_load_corrupted;
--#
-- source: suite/sys_vars/t/innodb_force_recovery_basic.test:30
SELECT COUNT(@@GLOBAL.innodb_force_recovery);
--#
-- source: suite/sys_vars/t/innodb_force_recovery_basic.test:55
SELECT @@GLOBAL.innodb_force_recovery = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_force_recovery';
--#
-- source: suite/sys_vars/t/innodb_force_recovery_basic.test:65
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_force_recovery';
--#
-- source: suite/sys_vars/t/innodb_force_recovery_basic.test:77
SELECT @@innodb_force_recovery = @@GLOBAL.innodb_force_recovery;
--#
-- source: suite/sys_vars/t/innodb_force_recovery_basic.test:87
SELECT COUNT(@@innodb_force_recovery);
--#
-- source: suite/sys_vars/t/innodb_force_recovery_basic.test:91
SELECT COUNT(@@local.innodb_force_recovery);
--#
-- source: suite/sys_vars/t/innodb_force_recovery_basic.test:95
SELECT COUNT(@@SESSION.innodb_force_recovery);
--#
-- source: suite/sys_vars/t/innodb_force_recovery_basic.test:102
SELECT innodb_force_recovery;
--#
-- source: suite/sys_vars/t/innodb_force_recovery_crash_basic.test:6
select @@global.innodb_force_recovery_crash in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_force_recovery_crash_basic.test:7
select @@global.innodb_force_recovery_crash;
--#
-- source: suite/sys_vars/t/innodb_force_recovery_crash_basic.test:9
select @@session.innodb_force_recovery_crash;
--#
-- source: suite/sys_vars/t/innodb_force_recovery_crash_basic.test:13
select * from performance_schema.global_variables where variable_name='innodb_force_recovery_crash';
--#
-- source: suite/sys_vars/t/innodb_force_recovery_crash_basic.test:14
select * from performance_schema.session_variables where variable_name='innodb_force_recovery_crash';
--#
-- source: suite/sys_vars/t/innodb_fsync_freq_basic.test:7
SELECT @orig_fsync_threshold;
--#
-- source: suite/sys_vars/t/innodb_fsync_freq_basic.test:10
SELECT @@global.innodb_fsync_threshold;
--#
-- source: suite/sys_vars/t/innodb_ft_aux_table_basic.test:14
select @@session.innodb_ft_aux_table;
--#
-- source: suite/sys_vars/t/innodb_ft_aux_table_basic.test:18
select * from performance_schema.global_variables where variable_name='innodb_ft_aux_table';
--#
-- source: suite/sys_vars/t/innodb_ft_aux_table_basic.test:19
select * from performance_schema.session_variables where variable_name='innodb_ft_aux_table';
--#
-- source: suite/sys_vars/t/innodb_ft_aux_table_basic.test:42
SELECT @@global.innodb_ft_aux_table;
--#
-- source: suite/sys_vars/t/innodb_ft_cache_size_basic.test:10
select @@global.innodb_ft_cache_size;
--#
-- source: suite/sys_vars/t/innodb_ft_cache_size_basic.test:12
select @@session.innodb_ft_cache_size;
--#
-- source: suite/sys_vars/t/innodb_ft_cache_size_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_ft_cache_size';
--#
-- source: suite/sys_vars/t/innodb_ft_cache_size_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_ft_cache_size';
--#
-- source: suite/sys_vars/t/innodb_ft_enable_diag_print_basic.test:14
select @@global.innodb_ft_enable_diag_print in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_ft_enable_diag_print_basic.test:15
select @@global.innodb_ft_enable_diag_print;
--#
-- source: suite/sys_vars/t/innodb_ft_enable_diag_print_basic.test:17
select @@session.innodb_ft_enable_diag_print;
--#
-- source: suite/sys_vars/t/innodb_ft_enable_diag_print_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_ft_enable_diag_print';
--#
-- source: suite/sys_vars/t/innodb_ft_enable_diag_print_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_ft_enable_diag_print';
--#
-- source: suite/sys_vars/t/innodb_ft_enable_diag_print_basic.test:81
SELECT @@global.innodb_ft_enable_diag_print;
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:14
select @@global.innodb_ft_enable_stopword in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:15
select @@global.innodb_ft_enable_stopword;
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:16
select @@session.innodb_ft_enable_stopword in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:17
select @@session.innodb_ft_enable_stopword;
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_ft_enable_stopword';
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_ft_enable_stopword';
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:96
SELECT @@global.innodb_ft_enable_stopword;
--#
-- source: suite/sys_vars/t/innodb_ft_max_token_size_basic.test:10
select @@global.innodb_ft_max_token_size;
--#
-- source: suite/sys_vars/t/innodb_ft_max_token_size_basic.test:12
select @@session.innodb_ft_max_token_size;
--#
-- source: suite/sys_vars/t/innodb_ft_max_token_size_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_ft_max_token_size';
--#
-- source: suite/sys_vars/t/innodb_ft_max_token_size_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_ft_max_token_size';
--#
-- source: suite/sys_vars/t/innodb_ft_min_token_size_basic.test:10
select @@global.innodb_ft_min_token_size;
--#
-- source: suite/sys_vars/t/innodb_ft_min_token_size_basic.test:12
select @@session.innodb_ft_min_token_size;
--#
-- source: suite/sys_vars/t/innodb_ft_min_token_size_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_ft_min_token_size';
--#
-- source: suite/sys_vars/t/innodb_ft_min_token_size_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_ft_min_token_size';
--#
-- source: suite/sys_vars/t/innodb_ft_num_word_optimize_basic.test:14
select @@global.innodb_ft_num_word_optimize >=1000;
--#
-- source: suite/sys_vars/t/innodb_ft_num_word_optimize_basic.test:15
select @@global.innodb_ft_num_word_optimize;
--#
-- source: suite/sys_vars/t/innodb_ft_num_word_optimize_basic.test:17
select @@session.innodb_ft_num_word_optimize;
--#
-- source: suite/sys_vars/t/innodb_ft_num_word_optimize_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_ft_num_word_optimize';
--#
-- source: suite/sys_vars/t/innodb_ft_num_word_optimize_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_ft_num_word_optimize';
--#
-- source: suite/sys_vars/t/innodb_ft_num_word_optimize_basic.test:57
SELECT @@global.innodb_ft_num_word_optimize;
--#
-- source: suite/sys_vars/t/innodb_ft_result_cache_limit_basic.test:10
select @@global.innodb_ft_result_cache_limit;
--#
-- source: suite/sys_vars/t/innodb_ft_result_cache_limit_basic.test:12
select @@session.innodb_ft_result_cache_limit;
--#
-- source: suite/sys_vars/t/innodb_ft_result_cache_limit_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_ft_result_cache_limit';
--#
-- source: suite/sys_vars/t/innodb_ft_result_cache_limit_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_ft_result_cache_limit';
--#
-- source: suite/sys_vars/t/innodb_ft_result_cache_limit_basic.test:26
select @@innodb_ft_result_cache_limit;
--#
-- source: suite/sys_vars/t/innodb_ft_server_stopword_table_basic.test:14
select @@session.innodb_ft_server_stopword_table;
--#
-- source: suite/sys_vars/t/innodb_ft_server_stopword_table_basic.test:18
select * from performance_schema.global_variables where variable_name='innodb_ft_server_stopword_table';
--#
-- source: suite/sys_vars/t/innodb_ft_server_stopword_table_basic.test:19
select * from performance_schema.session_variables where variable_name='innodb_ft_server_stopword_table';
--#
-- source: suite/sys_vars/t/innodb_ft_server_stopword_table_basic.test:44
SELECT @@global.innodb_ft_server_stopword_table;
--#
-- source: suite/sys_vars/t/innodb_ft_sort_pll_degree_basic.test:10
select @@global.innodb_ft_sort_pll_degree;
--#
-- source: suite/sys_vars/t/innodb_ft_sort_pll_degree_basic.test:12
select @@session.innodb_ft_sort_pll_degree;
--#
-- source: suite/sys_vars/t/innodb_ft_sort_pll_degree_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_ft_sort_pll_degree';
--#
-- source: suite/sys_vars/t/innodb_ft_sort_pll_degree_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_ft_sort_pll_degree';
--#
-- source: suite/sys_vars/t/innodb_ft_total_cache_size_basic.test:10
select @@global.innodb_ft_total_cache_size;
--#
-- source: suite/sys_vars/t/innodb_ft_total_cache_size_basic.test:12
select @@session.innodb_ft_total_cache_size;
--#
-- source: suite/sys_vars/t/innodb_ft_total_cache_size_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_ft_total_cache_size';
--#
-- source: suite/sys_vars/t/innodb_ft_total_cache_size_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_ft_total_cache_size';
--#
-- source: suite/sys_vars/t/innodb_ft_user_stopword_table_basic.test:13
select @@session.innodb_ft_user_stopword_table;
--#
-- source: suite/sys_vars/t/innodb_ft_user_stopword_table_basic.test:19
select * from performance_schema.global_variables where variable_name='innodb_ft_user_stopword_table';
--#
-- source: suite/sys_vars/t/innodb_ft_user_stopword_table_basic.test:20
select * from performance_schema.session_variables where variable_name='innodb_ft_user_stopword_table';
--#
-- source: suite/sys_vars/t/innodb_idle_flush_pct_basic.test:12
select @@global.innodb_idle_flush_pct between 0 and 100;
--#
-- source: suite/sys_vars/t/innodb_idle_flush_pct_basic.test:13
select @@global.innodb_idle_flush_pct;
--#
-- source: suite/sys_vars/t/innodb_idle_flush_pct_basic.test:15
select @@session.innodb_idle_flush_pct;
--#
-- source: suite/sys_vars/t/innodb_idle_flush_pct_basic.test:18
select * from performance_schema.global_variables where variable_name='innodb_idle_flush_pct';
--#
-- source: suite/sys_vars/t/innodb_idle_flush_pct_basic.test:19
select * from performance_schema.session_variables where variable_name='innodb_idle_flush_pct';
--#
-- source: suite/sys_vars/t/innodb_idle_flush_pct_basic.test:64
SELECT @@global.innodb_idle_flush_pct;
--#
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:9
select @@global.innodb_interpreter;
--#
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:15
select * from performance_schema.global_variables where variable_name='innodb_interpreter';
--#
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:16
select * from performance_schema.session_variables where variable_name='innodb_interpreter';
--#
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:23
INSERT INTO t1(f1) VALUES (1), (2), (3), (4), (5);
--#
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:36
SELECT @@session.innodb_interpreter_output INTO @fil_page_lsn;
--#
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:80
SELECT @@session.innodb_interpreter_output INTO @lsn;
--#
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:86
SELECT @@global.innodb_interpreter;
--#
-- source: suite/sys_vars/t/innodb_interpreter_output_basic.test:4
SELECT @@global.innodb_interpreter_output;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_basic.test:8
SELECT @start_io_capacity;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_basic.test:11
SELECT @start_max_io_capacity;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_basic.test:17
select @@global.innodb_io_capacity > 99;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_basic.test:18
select @@global.innodb_io_capacity;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_basic.test:20
select @@session.innodb_io_capacity;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_basic.test:24
select * from performance_schema.global_variables where variable_name='innodb_io_capacity';
--#
-- source: suite/sys_vars/t/innodb_io_capacity_basic.test:25
select * from performance_schema.session_variables where variable_name='innodb_io_capacity';
--#
-- source: suite/sys_vars/t/innodb_io_capacity_basic.test:84
SELECT @@global.innodb_io_capacity;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_basic.test:87
SELECT @@global.innodb_io_capacity_max;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_max_basic.test:8
SELECT @start_innodb_max_capacity;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_max_basic.test:11
SELECT @start_innodb_capacity;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_max_basic.test:17
select @@global.innodb_io_capacity_max > 99;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_max_basic.test:18
select @@global.innodb_io_capacity_max;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_max_basic.test:20
select @@session.innodb_io_capacity_max;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_max_basic.test:24
select * from performance_schema.global_variables where variable_name='innodb_io_capacity_max';
--#
-- source: suite/sys_vars/t/innodb_io_capacity_max_basic.test:25
select * from performance_schema.session_variables where variable_name='innodb_io_capacity_max';
--#
-- source: suite/sys_vars/t/innodb_limit_optimistic_insert_debug_basic.test:9
select @@global.innodb_limit_optimistic_insert_debug;
--#
-- source: suite/sys_vars/t/innodb_limit_optimistic_insert_debug_basic.test:11
select @@session.innodb_limit_optimistic_insert_debug;
--#
-- source: suite/sys_vars/t/innodb_limit_optimistic_insert_debug_basic.test:15
select * from performance_schema.global_variables where variable_name='innodb_limit_optimistic_insert_debug';
--#
-- source: suite/sys_vars/t/innodb_limit_optimistic_insert_debug_basic.test:16
select * from performance_schema.session_variables where variable_name='innodb_limit_optimistic_insert_debug';
--#
-- source: suite/sys_vars/t/innodb_limit_optimistic_insert_debug_basic.test:55
SELECT @@global.innodb_limit_optimistic_insert_debug;
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:33
SELECT COUNT(@@GLOBAL.innodb_lock_wait_timeout);
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:45
SELECT @@session.innodb_lock_wait_timeout;
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:53
SELECT @@GLOBAL.innodb_lock_wait_timeout = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_lock_wait_timeout';
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:63
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_lock_wait_timeout';
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:75
SELECT @@innodb_lock_wait_timeout = @@GLOBAL.innodb_lock_wait_timeout;
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:85
SELECT COUNT(@@innodb_lock_wait_timeout);
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:88
SELECT COUNT(@@local.innodb_lock_wait_timeout);
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:90
SELECT COUNT(@@SESSION.innodb_lock_wait_timeout);
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:96
SELECT innodb_lock_wait_timeout = @@SESSION.innodb_lock_wait_timeout;
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:103
select @@global.innodb_lock_wait_timeout;
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:106
select @@session.innodb_lock_wait_timeout;
--#
-- source: suite/sys_vars/t/innodb_log_buffer_size_basic.test:30
SELECT COUNT(@@GLOBAL.innodb_log_buffer_size);
--#
-- source: suite/sys_vars/t/innodb_log_buffer_size_basic.test:43
SELECT @@innodb_log_buffer_size;
--#
-- source: suite/sys_vars/t/innodb_log_buffer_size_basic.test:63
SELECT @@GLOBAL.innodb_log_buffer_size = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_log_buffer_size';
--#
-- source: suite/sys_vars/t/innodb_log_buffer_size_basic.test:73
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_log_buffer_size';
--#
-- source: suite/sys_vars/t/innodb_log_buffer_size_basic.test:85
SELECT @@innodb_log_buffer_size = @@GLOBAL.innodb_log_buffer_size;
--#
-- source: suite/sys_vars/t/innodb_log_buffer_size_basic.test:95
SELECT COUNT(@@innodb_log_buffer_size);
--#
-- source: suite/sys_vars/t/innodb_log_buffer_size_basic.test:99
SELECT COUNT(@@local.innodb_log_buffer_size);
--#
-- source: suite/sys_vars/t/innodb_log_buffer_size_basic.test:103
SELECT COUNT(@@SESSION.innodb_log_buffer_size);
--#
-- source: suite/sys_vars/t/innodb_log_buffer_size_basic.test:110
SELECT innodb_log_buffer_size;
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_fuzzy_now_basic.test:9
select @@global.innodb_log_checkpoint_fuzzy_now in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_fuzzy_now_basic.test:10
select @@global.innodb_log_checkpoint_fuzzy_now;
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_fuzzy_now_basic.test:12
select @@session.innodb_log_checkpoint_fuzzy_now;
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_fuzzy_now_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_log_checkpoint_fuzzy_now';
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_fuzzy_now_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_log_checkpoint_fuzzy_now';
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_fuzzy_now_basic.test:78
SELECT @@global.innodb_log_checkpoint_fuzzy_now;
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_now_basic.test:9
select @@global.innodb_log_checkpoint_now in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_now_basic.test:10
select @@global.innodb_log_checkpoint_now;
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_now_basic.test:12
select @@session.innodb_log_checkpoint_now;
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_now_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_log_checkpoint_now';
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_now_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_log_checkpoint_now';
--#
-- source: suite/sys_vars/t/innodb_log_checksums_basic.test:8
SELECT @@global.innodb_log_checksums;
--#
-- source: suite/sys_vars/t/innodb_log_compressed_pages_basic.test:10
SELECT COUNT(@@GLOBAL.innodb_log_compressed_pages);
--#
-- source: suite/sys_vars/t/innodb_log_compressed_pages_basic.test:20
SELECT @@global.innodb_log_compressed_pages;
--#
-- source: suite/sys_vars/t/innodb_log_compressed_pages_basic.test:37
SELECT IF(@@GLOBAL.innodb_log_compressed_pages,'ON','OFF') = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_log_compressed_pages';
--#
-- source: suite/sys_vars/t/innodb_log_compressed_pages_basic.test:47
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_log_compressed_pages';
--#
-- source: suite/sys_vars/t/innodb_log_compressed_pages_basic.test:59
SELECT @@innodb_log_compressed_pages = @@GLOBAL.innodb_log_compressed_pages;
--#
-- source: suite/sys_vars/t/innodb_log_compressed_pages_basic.test:69
SELECT COUNT(@@innodb_log_compressed_pages);
--#
-- source: suite/sys_vars/t/innodb_log_compressed_pages_basic.test:73
SELECT COUNT(@@local.innodb_log_compressed_pages);
--#
-- source: suite/sys_vars/t/innodb_log_compressed_pages_basic.test:77
SELECT COUNT(@@SESSION.innodb_log_compressed_pages);
--#
-- source: suite/sys_vars/t/innodb_log_compressed_pages_basic.test:84
SELECT innodb_log_compressed_pages;
--#
-- source: suite/sys_vars/t/innodb_log_flush_now_basic.test:9
select @@global.innodb_log_flush_now in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_log_flush_now_basic.test:10
select @@global.innodb_log_flush_now;
--#
-- source: suite/sys_vars/t/innodb_log_flush_now_basic.test:12
select @@session.innodb_log_flush_now;
--#
-- source: suite/sys_vars/t/innodb_log_flush_now_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_log_flush_now';
--#
-- source: suite/sys_vars/t/innodb_log_flush_now_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_log_flush_now';
--#
-- source: suite/sys_vars/t/innodb_log_flush_now_basic.test:78
SELECT @@global.innodb_log_flush_now;
--#
-- source: suite/sys_vars/t/innodb_log_group_home_dir_basic.test:30
SELECT COUNT(@@GLOBAL.innodb_log_group_home_dir);
--#
-- source: suite/sys_vars/t/innodb_log_group_home_dir_basic.test:55
SELECT @@GLOBAL.innodb_log_group_home_dir = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_log_group_home_dir';
--#
-- source: suite/sys_vars/t/innodb_log_group_home_dir_basic.test:65
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_log_group_home_dir';
--#
-- source: suite/sys_vars/t/innodb_log_group_home_dir_basic.test:77
SELECT @@innodb_log_group_home_dir = @@GLOBAL.innodb_log_group_home_dir;
--#
-- source: suite/sys_vars/t/innodb_log_group_home_dir_basic.test:87
SELECT COUNT(@@innodb_log_group_home_dir);
--#
-- source: suite/sys_vars/t/innodb_log_group_home_dir_basic.test:91
SELECT COUNT(@@local.innodb_log_group_home_dir);
--#
-- source: suite/sys_vars/t/innodb_log_group_home_dir_basic.test:95
SELECT COUNT(@@SESSION.innodb_log_group_home_dir);
--#
-- source: suite/sys_vars/t/innodb_log_group_home_dir_basic.test:102
SELECT innodb_log_group_home_dir;
--#
-- source: suite/sys_vars/t/innodb_log_spin_cpu_abs_lwm.test:4
SELECT COUNT(@@GLOBAL.innodb_log_spin_cpu_abs_lwm);
--#
-- source: suite/sys_vars/t/innodb_log_spin_cpu_abs_lwm.test:15
SELECT @@innodb_log_spin_cpu_abs_lwm;
--#
-- source: suite/sys_vars/t/innodb_log_spin_cpu_abs_lwm.test:35
SELECT @@GLOBAL.innodb_log_spin_cpu_abs_lwm = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_log_spin_cpu_abs_lwm';
--#
-- source: suite/sys_vars/t/innodb_log_spin_cpu_abs_lwm.test:45
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_log_spin_cpu_abs_lwm';
--#
-- source: suite/sys_vars/t/innodb_log_spin_cpu_abs_lwm.test:54
SELECT @@innodb_log_spin_cpu_abs_lwm = @@GLOBAL.innodb_log_spin_cpu_abs_lwm;
--#
-- source: suite/sys_vars/t/innodb_log_spin_cpu_abs_lwm.test:61
SELECT COUNT(@@innodb_log_spin_cpu_abs_lwm);
--#
-- source: suite/sys_vars/t/innodb_log_spin_cpu_abs_lwm.test:65
SELECT COUNT(@@local.innodb_log_spin_cpu_abs_lwm);
--#
-- source: suite/sys_vars/t/innodb_log_spin_cpu_abs_lwm.test:69
SELECT COUNT(@@SESSION.innodb_log_spin_cpu_abs_lwm);
--#
-- source: suite/sys_vars/t/innodb_log_spin_cpu_abs_lwm.test:76
SELECT innodb_log_spin_cpu_abs_lwm;
--#
-- source: suite/sys_vars/t/innodb_log_spin_cpu_pct_hwm.test:4
SELECT COUNT(@@GLOBAL.innodb_log_spin_cpu_pct_hwm);
--#
-- source: suite/sys_vars/t/innodb_log_spin_cpu_pct_hwm.test:14
SELECT @@innodb_log_spin_cpu_pct_hwm;
--#
-- source: suite/sys_vars/t/innodb_log_spin_cpu_pct_hwm.test:34
SELECT @@GLOBAL.innodb_log_spin_cpu_pct_hwm = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_log_spin_cpu_pct_hwm';
--#
-- source: suite/sys_vars/t/innodb_log_spin_cpu_pct_hwm.test:44
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_log_spin_cpu_pct_hwm';
--#
-- source: suite/sys_vars/t/innodb_log_spin_cpu_pct_hwm.test:53
SELECT @@innodb_log_spin_cpu_pct_hwm = @@GLOBAL.innodb_log_spin_cpu_pct_hwm;
--#
-- source: suite/sys_vars/t/innodb_log_spin_cpu_pct_hwm.test:60
SELECT COUNT(@@innodb_log_spin_cpu_pct_hwm);
--#
-- source: suite/sys_vars/t/innodb_log_spin_cpu_pct_hwm.test:64
SELECT COUNT(@@local.innodb_log_spin_cpu_pct_hwm);
--#
-- source: suite/sys_vars/t/innodb_log_spin_cpu_pct_hwm.test:68
SELECT COUNT(@@SESSION.innodb_log_spin_cpu_pct_hwm);
--#
-- source: suite/sys_vars/t/innodb_log_spin_cpu_pct_hwm.test:75
SELECT innodb_log_spin_cpu_pct_hwm;
--#
-- source: suite/sys_vars/t/innodb_log_wait_for_flush_spin_hwm.test:4
SELECT COUNT(@@GLOBAL.innodb_log_wait_for_flush_spin_hwm);
--#
-- source: suite/sys_vars/t/innodb_log_wait_for_flush_spin_hwm.test:15
SELECT @@innodb_log_wait_for_flush_spin_hwm;
--#
-- source: suite/sys_vars/t/innodb_log_wait_for_flush_spin_hwm.test:32
SELECT @@GLOBAL.innodb_log_wait_for_flush_spin_hwm = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_log_wait_for_flush_spin_hwm';
--#
-- source: suite/sys_vars/t/innodb_log_wait_for_flush_spin_hwm.test:42
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_log_wait_for_flush_spin_hwm';
--#
-- source: suite/sys_vars/t/innodb_log_wait_for_flush_spin_hwm.test:51
SELECT @@innodb_log_wait_for_flush_spin_hwm = @@GLOBAL.innodb_log_wait_for_flush_spin_hwm;
--#
-- source: suite/sys_vars/t/innodb_log_wait_for_flush_spin_hwm.test:58
SELECT COUNT(@@innodb_log_wait_for_flush_spin_hwm);
--#
-- source: suite/sys_vars/t/innodb_log_wait_for_flush_spin_hwm.test:62
SELECT COUNT(@@local.innodb_log_wait_for_flush_spin_hwm);
--#
-- source: suite/sys_vars/t/innodb_log_wait_for_flush_spin_hwm.test:66
SELECT COUNT(@@SESSION.innodb_log_wait_for_flush_spin_hwm);
--#
-- source: suite/sys_vars/t/innodb_log_wait_for_flush_spin_hwm.test:73
SELECT innodb_log_wait_for_flush_spin_hwm;
--#
-- source: suite/sys_vars/t/innodb_log_write_ahead_size_basic.test:14
SELECT @@global.innodb_log_write_ahead_size >= 512;
--#
-- source: suite/sys_vars/t/innodb_log_write_ahead_size_basic.test:15
SELECT @@global.innodb_log_write_ahead_size <= 16*1024;
--#
-- source: suite/sys_vars/t/innodb_log_write_ahead_size_basic.test:18
SELECT @@session.innodb_log_write_ahead_size;
--#
-- source: suite/sys_vars/t/innodb_log_write_ahead_size_basic.test:22
SELECT * FROM performance_schema.global_variables
WHERE variable_name='innodb_log_write_ahead_size';
--#
-- source: suite/sys_vars/t/innodb_log_write_ahead_size_basic.test:24
SELECT * FROM performance_schema.session_variables
WHERE variable_name='innodb_log_write_ahead_size';
--#
-- source: suite/sys_vars/t/innodb_log_write_ahead_size_basic.test:32
SELECT @@global.innodb_log_write_ahead_size;
--#
-- source: suite/sys_vars/t/innodb_log_writer_threads_basic.test:5
SELECT @@global.innodb_log_writer_threads;
--#
-- source: suite/sys_vars/t/innodb_lru_scan_depth_basic.test:14
select @@global.innodb_lru_scan_depth >= 100;
--#
-- source: suite/sys_vars/t/innodb_lru_scan_depth_basic.test:15
select @@global.innodb_lru_scan_depth;
--#
-- source: suite/sys_vars/t/innodb_lru_scan_depth_basic.test:17
select @@session.innodb_lru_scan_depth;
--#
-- source: suite/sys_vars/t/innodb_lru_scan_depth_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_lru_scan_depth';
--#
-- source: suite/sys_vars/t/innodb_lru_scan_depth_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_lru_scan_depth';
--#
-- source: suite/sys_vars/t/innodb_lru_scan_depth_basic.test:65
SELECT @@global.innodb_lru_scan_depth;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_basic.test:43
SELECT @global_start_max_dirty_lwm_value;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_basic.test:47
SELECT @@global.innodb_max_dirty_pages_pct_lwm;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_basic.test:65
SELECT @@innodb_max_dirty_pages_pct;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_basic.test:68
SELECT local.innodb_max_dirty_pages_pct;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_basic.test:143
SELECT @@global.innodb_max_dirty_pages_pct =
 VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_max_dirty_pages_pct';
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_basic.test:149
SELECT VARIABLE_VALUE FROM performance_schema.global_variables
 WHERE VARIABLE_NAME='innodb_max_dirty_pages_pct';
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_lwm_basic.test:38
SELECT @pct_lwm_start_value;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_lwm_basic.test:41
SELECT @pct_start_value;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_lwm_basic.test:59
SELECT @@innodb_max_dirty_pages_pct_lwm;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_lwm_basic.test:62
SELECT local.innodb_max_dirty_pages_pct_lwm;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_lwm_basic.test:123
SELECT @@global.innodb_max_dirty_pages_pct_lwm =
 VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_max_dirty_pages_pct_lwm';
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_lwm_basic.test:129
SELECT VARIABLE_VALUE FROM performance_schema.global_variables
 WHERE VARIABLE_NAME='innodb_max_dirty_pages_pct_lwm';
--#
-- source: suite/sys_vars/t/innodb_max_purge_lag_basic.test:46
SELECT @@global.innodb_max_purge_lag;
--#
-- source: suite/sys_vars/t/innodb_max_purge_lag_basic.test:55
SELECT @@innodb_max_purge_lag;
--#
-- source: suite/sys_vars/t/innodb_max_purge_lag_basic.test:58
SELECT local.innodb_max_purge_lag;
--#
-- source: suite/sys_vars/t/innodb_max_purge_lag_basic.test:86
SELECT @@global.innodb_max_purge_lag IN (4294967296,4294967295);
--#
-- source: suite/sys_vars/t/innodb_max_purge_lag_basic.test:91
SELECT @@global.innodb_max_purge_lag IN (12345678901,4294967295);
--#
-- source: suite/sys_vars/t/innodb_max_purge_lag_basic.test:96
SELECT @@global.innodb_max_purge_lag IN (18446744073709551615,4294967295);
--#
-- source: suite/sys_vars/t/innodb_max_purge_lag_basic.test:135
SELECT @@global.innodb_max_purge_lag =
 VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_max_purge_lag';
--#
-- source: suite/sys_vars/t/innodb_max_purge_lag_basic.test:141
SELECT VARIABLE_VALUE FROM performance_schema.global_variables
 WHERE VARIABLE_NAME='innodb_max_purge_lag';
--#
-- source: suite/sys_vars/t/innodb_max_purge_lag_delay_basic.test:7
SELECT @@GLOBAL.innodb_max_purge_lag_delay;
--#
-- source: suite/sys_vars/t/innodb_max_purge_lag_delay_basic.test:12
SELECT COUNT(@@GLOBAL.innodb_max_purge_lag_delay);
--#
-- source: suite/sys_vars/t/innodb_max_purge_lag_delay_basic.test:16
SELECT VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_max_purge_lag_delay';
--#
-- source: suite/sys_vars/t/innodb_max_purge_lag_delay_basic.test:22
SELECT @@innodb_max_purge_lag_delay = @@GLOBAL.innodb_max_purge_lag_delay;
--#
-- source: suite/sys_vars/t/innodb_max_purge_lag_delay_basic.test:25
SELECT COUNT(@@innodb_max_purge_lag_delay);
--#
-- source: suite/sys_vars/t/innodb_max_purge_lag_delay_basic.test:29
SELECT COUNT(@@local.innodb_max_purge_lag_delay);
--#
-- source: suite/sys_vars/t/innodb_max_purge_lag_delay_basic.test:33
SELECT COUNT(@@SESSION.innodb_max_purge_lag_delay);
--#
-- source: suite/sys_vars/t/innodb_max_purge_lag_delay_basic.test:37
SELECT innodb_max_purge_lag_delay;
--#
-- source: suite/sys_vars/t/innodb_max_undo_log_size_basic.test:30
SELECT COUNT(@@GLOBAL.innodb_max_undo_log_size);
--#
-- source: suite/sys_vars/t/innodb_max_undo_log_size_basic.test:45
SELECT @@GLOBAL.innodb_max_undo_log_size;
--#
-- source: suite/sys_vars/t/innodb_max_undo_log_size_basic.test:56
SELECT @@GLOBAL.innodb_max_undo_log_size = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_max_undo_log_size';
--#
-- source: suite/sys_vars/t/innodb_max_undo_log_size_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_max_undo_log_size';
--#
-- source: suite/sys_vars/t/innodb_max_undo_log_size_basic.test:75
SELECT @@innodb_max_undo_log_size = @@GLOBAL.innodb_max_undo_log_size;
--#
-- source: suite/sys_vars/t/innodb_max_undo_log_size_basic.test:85
SELECT COUNT(@@innodb_max_undo_log_size);
--#
-- source: suite/sys_vars/t/innodb_max_undo_log_size_basic.test:89
SELECT COUNT(@@local.innodb_max_undo_log_size);
--#
-- source: suite/sys_vars/t/innodb_max_undo_log_size_basic.test:93
SELECT COUNT(@@SESSION.innodb_max_undo_log_size);
--#
-- source: suite/sys_vars/t/innodb_merge_threshold_set_all_debug_basic.test:9
SELECT @@global.innodb_merge_threshold_set_all_debug;
--#
-- source: suite/sys_vars/t/innodb_monitor_disable_basic.test:273
update monitor_test set col = 10 where col = 9;
--#
-- source: suite/sys_vars/t/innodb_numa_interleave_basic.test:4
SELECT @@GLOBAL.innodb_numa_interleave;
--#
-- source: suite/sys_vars/t/innodb_numa_interleave_basic.test:12
SELECT @@SESSION.innodb_numa_interleave;
--#
-- source: suite/sys_vars/t/innodb_old_blocks_pct_basic.test:14
select @@global.innodb_old_blocks_pct between 5 and 95;
--#
-- source: suite/sys_vars/t/innodb_old_blocks_pct_basic.test:15
select @@global.innodb_old_blocks_pct;
--#
-- source: suite/sys_vars/t/innodb_old_blocks_pct_basic.test:17
select @@session.innodb_old_blocks_pct;
--#
-- source: suite/sys_vars/t/innodb_old_blocks_pct_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_old_blocks_pct';
--#
-- source: suite/sys_vars/t/innodb_old_blocks_pct_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_old_blocks_pct';
--#
-- source: suite/sys_vars/t/innodb_old_blocks_pct_basic.test:82
SELECT @@global.innodb_old_blocks_pct;
--#
-- source: suite/sys_vars/t/innodb_old_blocks_time_basic.test:14
select @@global.innodb_old_blocks_time >=0;
--#
-- source: suite/sys_vars/t/innodb_old_blocks_time_basic.test:15
select @@global.innodb_old_blocks_time;
--#
-- source: suite/sys_vars/t/innodb_old_blocks_time_basic.test:17
select @@session.innodb_old_blocks_time;
--#
-- source: suite/sys_vars/t/innodb_old_blocks_time_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_old_blocks_time';
--#
-- source: suite/sys_vars/t/innodb_old_blocks_time_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_old_blocks_time';
--#
-- source: suite/sys_vars/t/innodb_old_blocks_time_basic.test:57
SELECT @@global.innodb_old_blocks_time;
--#
-- source: suite/sys_vars/t/innodb_online_alter_log_max_size_basic.test:8
select @@global.innodb_online_alter_log_max_size >= 524288;
--#
-- source: suite/sys_vars/t/innodb_online_alter_log_max_size_basic.test:9
select @@global.innodb_online_alter_log_max_size;
--#
-- source: suite/sys_vars/t/innodb_online_alter_log_max_size_basic.test:11
select @@session.innodb_online_alter_log_max_size;
--#
-- source: suite/sys_vars/t/innodb_online_alter_log_max_size_basic.test:15
select * from performance_schema.global_variables where variable_name='innodb_online_alter_log_max_size';
--#
-- source: suite/sys_vars/t/innodb_online_alter_log_max_size_basic.test:16
select * from performance_schema.session_variables where variable_name='innodb_online_alter_log_max_size';
--#
-- source: suite/sys_vars/t/innodb_online_alter_log_max_size_basic.test:56
SELECT @@global.innodb_online_alter_log_max_size;
--#
-- source: suite/sys_vars/t/innodb_open_files_basic.test:30
SELECT COUNT(@@GLOBAL.innodb_open_files);
--#
-- source: suite/sys_vars/t/innodb_open_files_basic.test:55
SELECT @@GLOBAL.innodb_open_files = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_open_files';
--#
-- source: suite/sys_vars/t/innodb_open_files_basic.test:65
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_open_files';
--#
-- source: suite/sys_vars/t/innodb_open_files_basic.test:77
SELECT @@innodb_open_files = @@GLOBAL.innodb_open_files;
--#
-- source: suite/sys_vars/t/innodb_open_files_basic.test:87
SELECT COUNT(@@innodb_open_files);
--#
-- source: suite/sys_vars/t/innodb_open_files_basic.test:91
SELECT COUNT(@@local.innodb_open_files);
--#
-- source: suite/sys_vars/t/innodb_open_files_basic.test:95
SELECT COUNT(@@SESSION.innodb_open_files);
--#
-- source: suite/sys_vars/t/innodb_open_files_basic.test:102
SELECT innodb_open_files;
--#
-- source: suite/sys_vars/t/innodb_optimize_fulltext_only_basic.test:14
select @@global.innodb_optimize_fulltext_only in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_optimize_fulltext_only_basic.test:15
select @@global.innodb_optimize_fulltext_only;
--#
-- source: suite/sys_vars/t/innodb_optimize_fulltext_only_basic.test:17
select @@session.innodb_optimize_fulltext_only;
--#
-- source: suite/sys_vars/t/innodb_optimize_fulltext_only_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_optimize_fulltext_only';
--#
-- source: suite/sys_vars/t/innodb_optimize_fulltext_only_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_optimize_fulltext_only';
--#
-- source: suite/sys_vars/t/innodb_optimize_fulltext_only_basic.test:81
SELECT @@global.innodb_optimize_fulltext_only;
--#
-- source: suite/sys_vars/t/innodb_page_cleaners_basic.test:7
SELECT COUNT(@@GLOBAL.innodb_page_cleaners);
--#
-- source: suite/sys_vars/t/innodb_page_cleaners_basic.test:10
SELECT COUNT(@@innodb_page_cleaners);
--#
-- source: suite/sys_vars/t/innodb_page_cleaners_basic.test:18
SELECT innodb_page_cleaners;
--#
-- source: suite/sys_vars/t/innodb_page_cleaners_basic.test:22
SELECT @@SESSION.innodb_page_cleaners;
--#
-- source: suite/sys_vars/t/innodb_page_cleaners_basic.test:25
SELECT @@GLOBAL.innodb_page_cleaners = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_page_cleaners';
--#
-- source: suite/sys_vars/t/innodb_page_cleaners_basic.test:32
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_page_cleaners';
--#
-- source: suite/sys_vars/t/innodb_page_cleaners_basic.test:38
SELECT @@innodb_page_cleaners = @@GLOBAL.innodb_page_cleaners;
--#
-- source: suite/sys_vars/t/innodb_page_cleaners_basic.test:42
SELECT COUNT(@@local.innodb_page_cleaners);
--#
-- source: suite/sys_vars/t/innodb_page_cleaners_basic.test:46
SELECT COUNT(@@SESSION.innodb_page_cleaners);
--#
-- source: suite/sys_vars/t/innodb_page_cleaners_basic.test:51
SELECT VARIABLE_NAME, VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME = 'innodb_page_cleaners';
--#
-- source: suite/sys_vars/t/innodb_page_hash_locks_basic.test:6
select @@global.innodb_page_hash_locks between 1 and 1024;
--#
-- source: suite/sys_vars/t/innodb_page_hash_locks_basic.test:7
select @@global.innodb_page_hash_locks;
--#
-- source: suite/sys_vars/t/innodb_page_hash_locks_basic.test:9
select @@session.innodb_page_hash_locks;
--#
-- source: suite/sys_vars/t/innodb_page_hash_locks_basic.test:13
select * from performance_schema.global_variables where variable_name='innodb_page_hash_locks';
--#
-- source: suite/sys_vars/t/innodb_page_hash_locks_basic.test:14
select * from performance_schema.session_variables where variable_name='innodb_page_hash_locks';
--#
-- source: suite/sys_vars/t/innodb_parallel_read_threads_basic.test:8
select @@global.innodb_parallel_read_threads in (2, 64);
--#
-- source: suite/sys_vars/t/innodb_parallel_read_threads_basic.test:9
select @@global.innodb_parallel_read_threads;
--#
-- source: suite/sys_vars/t/innodb_parallel_read_threads_basic.test:10
select @@session.innodb_parallel_read_threads;
--#
-- source: suite/sys_vars/t/innodb_parallel_read_threads_basic.test:14
select * from performance_schema.global_variables where variable_name='innodb_parallel_read_threads';
--#
-- source: suite/sys_vars/t/innodb_parallel_read_threads_basic.test:15
select * from performance_schema.session_variables where variable_name='innodb_parallel_read_threads';
--#
-- source: suite/sys_vars/t/innodb_parallel_read_threads_basic.test:70
SELECT @@global.innodb_parallel_read_threads;
--#
-- source: suite/sys_vars/t/innodb_print_all_deadlocks_basic.test:13
SELECT @@global.innodb_print_all_deadlocks in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_print_all_deadlocks_basic.test:14
SELECT @@global.innodb_print_all_deadlocks;
--#
-- source: suite/sys_vars/t/innodb_print_all_deadlocks_basic.test:16
SELECT @@session.innodb_print_all_deadlocks;
--#
-- source: suite/sys_vars/t/innodb_print_all_deadlocks_basic.test:20
SELECT * FROM performance_schema.global_variables 
WHERE variable_name='innodb_print_all_deadlocks';
--#
-- source: suite/sys_vars/t/innodb_print_all_deadlocks_basic.test:22
SELECT * FROM performance_schema.session_variables 
WHERE variable_name='innodb_print_all_deadlocks';
--#
-- source: suite/sys_vars/t/innodb_purge_batch_size_basic.test:47
SELECT @@global.innodb_purge_batch_size;
--#
-- source: suite/sys_vars/t/innodb_purge_batch_size_basic.test:56
SELECT @@innodb_purge_batch_size;
--#
-- source: suite/sys_vars/t/innodb_purge_batch_size_basic.test:59
SELECT local.innodb_purge_batch_size;
--#
-- source: suite/sys_vars/t/innodb_purge_batch_size_basic.test:111
SELECT @@global.innodb_purge_batch_size =
 VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_purge_batch_size';
--#
-- source: suite/sys_vars/t/innodb_purge_batch_size_basic.test:117
SELECT VARIABLE_VALUE FROM performance_schema.global_variables
 WHERE VARIABLE_NAME='innodb_purge_batch_size';
--#
-- source: suite/sys_vars/t/innodb_purge_rseg_truncate_frequency_basic.test:48
SELECT @@global.innodb_purge_rseg_truncate_frequency;
--#
-- source: suite/sys_vars/t/innodb_purge_rseg_truncate_frequency_basic.test:58
SELECT @@innodb_purge_rseg_truncate_frequency;
--#
-- source: suite/sys_vars/t/innodb_purge_rseg_truncate_frequency_basic.test:61
SELECT local.innodb_purge_rseg_truncate_frequency;
--#
-- source: suite/sys_vars/t/innodb_purge_rseg_truncate_frequency_basic.test:119
SELECT @@global.innodb_purge_rseg_truncate_frequency =
 VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_purge_rseg_truncate_frequency';
--#
-- source: suite/sys_vars/t/innodb_purge_rseg_truncate_frequency_basic.test:123
SELECT VARIABLE_VALUE FROM performance_schema.global_variables
 WHERE VARIABLE_NAME='innodb_purge_rseg_truncate_frequency';
--#
-- source: suite/sys_vars/t/innodb_purge_run_now_basic.test:17
SELECT name, count
  FROM information_schema.innodb_metrics
  WHERE name = 'purge_stop_count' OR name = 'purge_resume_count';
--#
-- source: suite/sys_vars/t/innodb_purge_run_now_basic.test:36
SELECT @@global.innodb_purge_run_now;
--#
-- source: suite/sys_vars/t/innodb_purge_threads_basic.test:7
SELECT COUNT(@@GLOBAL.innodb_purge_threads);
--#
-- source: suite/sys_vars/t/innodb_purge_threads_basic.test:10
SELECT COUNT(@@innodb_purge_threads);
--#
-- source: suite/sys_vars/t/innodb_purge_threads_basic.test:18
SELECT innodb_purge_threads;
--#
-- source: suite/sys_vars/t/innodb_purge_threads_basic.test:22
SELECT @@SESSION.innodb_purge_threads;
--#
-- source: suite/sys_vars/t/innodb_purge_threads_basic.test:25
SELECT @@GLOBAL.innodb_purge_threads = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_purge_threads';
--#
-- source: suite/sys_vars/t/innodb_purge_threads_basic.test:32
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_purge_threads';
--#
-- source: suite/sys_vars/t/innodb_purge_threads_basic.test:38
SELECT @@innodb_purge_threads = @@GLOBAL.innodb_purge_threads;
--#
-- source: suite/sys_vars/t/innodb_purge_threads_basic.test:42
SELECT COUNT(@@local.innodb_purge_threads);
--#
-- source: suite/sys_vars/t/innodb_purge_threads_basic.test:46
SELECT COUNT(@@SESSION.innodb_purge_threads);
--#
-- source: suite/sys_vars/t/innodb_purge_threads_basic.test:51
SELECT VARIABLE_NAME, VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME = 'innodb_purge_threads';
--#
-- source: suite/sys_vars/t/innodb_random_read_ahead_basic.test:14
select @@global.innodb_random_read_ahead in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_random_read_ahead_basic.test:15
select @@global.innodb_random_read_ahead;
--#
-- source: suite/sys_vars/t/innodb_random_read_ahead_basic.test:17
select @@session.innodb_random_read_ahead;
--#
-- source: suite/sys_vars/t/innodb_random_read_ahead_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_random_read_ahead';
--#
-- source: suite/sys_vars/t/innodb_random_read_ahead_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_random_read_ahead';
--#
-- source: suite/sys_vars/t/innodb_random_read_ahead_basic.test:81
SELECT @@global.innodb_random_read_ahead;
--#
-- source: suite/sys_vars/t/innodb_read_ahead_threshold_basic.test:14
select @@global.innodb_read_ahead_threshold between 0 and 64;
--#
-- source: suite/sys_vars/t/innodb_read_ahead_threshold_basic.test:15
select @@global.innodb_read_ahead_threshold;
--#
-- source: suite/sys_vars/t/innodb_read_ahead_threshold_basic.test:17
select @@session.innodb_read_ahead_threshold;
--#
-- source: suite/sys_vars/t/innodb_read_ahead_threshold_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_read_ahead_threshold';
--#
-- source: suite/sys_vars/t/innodb_read_ahead_threshold_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_read_ahead_threshold';
--#
-- source: suite/sys_vars/t/innodb_read_ahead_threshold_basic.test:78
SELECT @@global.innodb_read_ahead_threshold;
--#
-- source: suite/sys_vars/t/innodb_read_io_threads_basic.test:10
select @@global.innodb_read_io_threads;
--#
-- source: suite/sys_vars/t/innodb_read_io_threads_basic.test:12
select @@session.innodb_read_io_threads;
--#
-- source: suite/sys_vars/t/innodb_read_io_threads_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_read_io_threads';
--#
-- source: suite/sys_vars/t/innodb_read_io_threads_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_read_io_threads';
--#
-- source: suite/sys_vars/t/innodb_read_only_basic.test:6
select @@global.innodb_read_only;
--#
-- source: suite/sys_vars/t/innodb_read_only_basic.test:8
select @@session.innodb_read_only;
--#
-- source: suite/sys_vars/t/innodb_read_only_basic.test:12
select * from performance_schema.global_variables where variable_name='innodb_read_only';
--#
-- source: suite/sys_vars/t/innodb_read_only_basic.test:13
select * from performance_schema.session_variables where variable_name='innodb_read_only';
--#
-- source: suite/sys_vars/t/innodb_redo_log_archive_dirs_basic.test:107
CREATE PROCEDURE test.innodb_redo_log_archive_dirs (IN start BIGINT, IN nam CHAR(20))
BEGIN
  DECLARE CONTINUE HANDLER FOR 13178 SET @x2 = 1;
  SET @idx=start;
  SET @n=nam;
  WHILE (@idx > 0) DO
    SET @s=CONCAT("SET @@global.innodb_redo_log_archive_dirs='1:../www/",@n,@idx,"'");
    Prepare stmt from @s;
    Execute stmt;
    SET @@global.innodb_redo_log_archive_dirs="";
    SET @idx = @idx - 1;
  END WHILE;
END|
DELIMITER ;|
CALL test.innodb_redo_log_archive_dirs(100,'s');
DROP PROCEDURE test.innodb_redo_log_archive_dirs;


SET @@global.innodb_redo_log_archive_dirs= @innodb_redo_log_archive_dirs_sav;
--#
-- source: suite/sys_vars/t/innodb_redo_log_capacity_basic.test:37
SELECT COUNT(@@GLOBAL.innodb_redo_log_capacity);
--#
-- source: suite/sys_vars/t/innodb_redo_log_capacity_basic.test:62
SELECT @@GLOBAL.innodb_redo_log_capacity = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_redo_log_capacity';
--#
-- source: suite/sys_vars/t/innodb_redo_log_capacity_basic.test:72
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_redo_log_capacity';
--#
-- source: suite/sys_vars/t/innodb_redo_log_capacity_basic.test:84
SELECT @@innodb_redo_log_capacity = @@GLOBAL.innodb_redo_log_capacity;
--#
-- source: suite/sys_vars/t/innodb_redo_log_capacity_basic.test:94
SELECT COUNT(@@innodb_redo_log_capacity);
--#
-- source: suite/sys_vars/t/innodb_redo_log_capacity_basic.test:98
SELECT COUNT(@@local.innodb_redo_log_capacity);
--#
-- source: suite/sys_vars/t/innodb_redo_log_capacity_basic.test:102
SELECT COUNT(@@SESSION.innodb_redo_log_capacity);
--#
-- source: suite/sys_vars/t/innodb_redo_log_capacity_basic.test:109
SELECT innodb_redo_log_capacity;
--#
-- source: suite/sys_vars/t/innodb_redo_log_encrypt_basic.test:12
select @@global.innodb_redo_log_encrypt in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_redo_log_encrypt_basic.test:13
select @@global.innodb_redo_log_encrypt;
--#
-- source: suite/sys_vars/t/innodb_redo_log_encrypt_basic.test:15
select @@session.innodb_redo_log_encrypt;
--#
-- source: suite/sys_vars/t/innodb_redo_log_encrypt_basic.test:19
select * from performance_schema.global_variables where variable_name='innodb_redo_log_encrypt';
--#
-- source: suite/sys_vars/t/innodb_redo_log_encrypt_basic.test:20
select * from performance_schema.session_variables where variable_name='innodb_redo_log_encrypt';
--#
-- source: suite/sys_vars/t/innodb_replication_delay_basic.test:14
select @@global.innodb_replication_delay >=0;
--#
-- source: suite/sys_vars/t/innodb_replication_delay_basic.test:15
select @@global.innodb_replication_delay;
--#
-- source: suite/sys_vars/t/innodb_replication_delay_basic.test:17
select @@session.innodb_replication_delay;
--#
-- source: suite/sys_vars/t/innodb_replication_delay_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_replication_delay';
--#
-- source: suite/sys_vars/t/innodb_replication_delay_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_replication_delay';
--#
-- source: suite/sys_vars/t/innodb_replication_delay_basic.test:85
SELECT @@global.innodb_replication_delay IN (4294967296,4294967295);
--#
-- source: suite/sys_vars/t/innodb_replication_delay_basic.test:90
SELECT @@global.innodb_replication_delay IN (12345678901,4294967295);
--#
-- source: suite/sys_vars/t/innodb_replication_delay_basic.test:95
SELECT @@global.innodb_replication_delay IN (18446744073709551615,4294967295);
--#
-- source: suite/sys_vars/t/innodb_replication_delay_basic.test:101
SELECT @@global.innodb_replication_delay;
--#
-- source: suite/sys_vars/t/innodb_rollback_on_timeout_basic.test:30
SELECT COUNT(@@GLOBAL.innodb_rollback_on_timeout);
--#
-- source: suite/sys_vars/t/innodb_rollback_on_timeout_basic.test:55
SELECT IF(@@GLOBAL.innodb_rollback_on_timeout, "ON", "OFF") = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='innodb_rollback_on_timeout';
--#
-- source: suite/sys_vars/t/innodb_rollback_on_timeout_basic.test:65
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='innodb_rollback_on_timeout';
--#
-- source: suite/sys_vars/t/innodb_rollback_on_timeout_basic.test:77
SELECT @@innodb_rollback_on_timeout = @@GLOBAL.innodb_rollback_on_timeout;
--#
-- source: suite/sys_vars/t/innodb_rollback_on_timeout_basic.test:87
SELECT COUNT(@@innodb_rollback_on_timeout);
--#
-- source: suite/sys_vars/t/innodb_rollback_on_timeout_basic.test:91
SELECT COUNT(@@local.innodb_rollback_on_timeout);
--#
-- source: suite/sys_vars/t/innodb_rollback_on_timeout_basic.test:95
SELECT COUNT(@@SESSION.innodb_rollback_on_timeout);
--#
-- source: suite/sys_vars/t/innodb_rollback_on_timeout_basic.test:102
SELECT innodb_rollback_on_timeout;
--#
-- source: suite/sys_vars/t/innodb_rollback_segments_basic.test:27
SELECT @@GLOBAL.innodb_rollback_segments;
--#
-- source: suite/sys_vars/t/innodb_rollback_segments_basic.test:28
SELECT @@GLOBAL.innodb_rollback_segments >=0;
--#
-- source: suite/sys_vars/t/innodb_rollback_segments_basic.test:29
SELECT @@GLOBAL.innodb_rollback_segments <=128;
--#
-- source: suite/sys_vars/t/innodb_rollback_segments_basic.test:30
SELECT COUNT(@@GLOBAL.innodb_rollback_segments);
--#
-- source: suite/sys_vars/t/innodb_rollback_segments_basic.test:31
SELECT COUNT(@@innodb_rollback_segments);
--#
-- source: suite/sys_vars/t/innodb_rollback_segments_basic.test:37
SELECT @@SESSION.innodb_rollback_segments;
--#
-- source: suite/sys_vars/t/innodb_rollback_segments_basic.test:39
SELECT COUNT(@@SESSION.innodb_rollback_segments);
--#
-- source: suite/sys_vars/t/innodb_rollback_segments_basic.test:41
SELECT innodb_rollback_segments;
--#
-- source: suite/sys_vars/t/innodb_rollback_segments_basic.test:44
SELECT @@LOCAL.innodb_rollback_segments;
--#
-- source: suite/sys_vars/t/innodb_rollback_segments_basic.test:46
SELECT COUNT(@@LOCAL.innodb_rollback_segments);
--#
-- source: suite/sys_vars/t/innodb_rollback_segments_basic.test:53
SELECT @@innodb_rollback_segments = @@GLOBAL.innodb_rollback_segments;
--#
-- source: suite/sys_vars/t/innodb_rollback_segments_basic.test:59
SELECT * FROM performance_schema.global_variables 
         WHERE variable_name='innodb_rollback_segments';
--#
-- source: suite/sys_vars/t/innodb_rollback_segments_basic.test:61
SELECT * FROM performance_schema.session_variables 
         WHERE variable_name='innodb_rollback_segments';
--#
-- source: suite/sys_vars/t/innodb_rollback_segments_basic.test:69
SELECT @@global.innodb_rollback_segments;
--#
-- source: suite/sys_vars/t/innodb_saved_page_number_debug_basic.test:9
SELECT @@global.innodb_saved_page_number_debug;
--#
-- source: suite/sys_vars/t/innodb_segment_reserve_factor_basic.test:7
SELECT @@innodb_segment_reserve_factor;
--#
-- source: suite/sys_vars/t/innodb_semaphore_wait_timeout_debug_basic.test:8
SELECT @@global.innodb_semaphore_wait_timeout_debug;
--#
-- source: suite/sys_vars/t/innodb_sort_buffer_size_basic.test:10
select @@global.innodb_sort_buffer_size;
--#
-- source: suite/sys_vars/t/innodb_sort_buffer_size_basic.test:12
select @@session.innodb_sort_buffer_size;
--#
-- source: suite/sys_vars/t/innodb_sort_buffer_size_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_sort_buffer_size';
--#
-- source: suite/sys_vars/t/innodb_sort_buffer_size_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_sort_buffer_size';
--#
-- source: suite/sys_vars/t/innodb_spin_wait_delay_basic.test:14
select @@global.innodb_spin_wait_delay >=0;
--#
-- source: suite/sys_vars/t/innodb_spin_wait_delay_basic.test:15
select @@global.innodb_spin_wait_delay;
--#
-- source: suite/sys_vars/t/innodb_spin_wait_delay_basic.test:17
select @@session.innodb_spin_wait_delay;
--#
-- source: suite/sys_vars/t/innodb_spin_wait_delay_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_spin_wait_delay';
--#
-- source: suite/sys_vars/t/innodb_spin_wait_delay_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_spin_wait_delay';
--#
-- source: suite/sys_vars/t/innodb_spin_wait_delay_basic.test:84
SELECT @@global.innodb_spin_wait_delay IN (4294967296,4294967295);
--#
-- source: suite/sys_vars/t/innodb_spin_wait_delay_basic.test:89
SELECT @@global.innodb_spin_wait_delay IN (12345678901,4294967295);
--#
-- source: suite/sys_vars/t/innodb_spin_wait_delay_basic.test:94
SELECT @@global.innodb_spin_wait_delay IN (18446744073709551615,4294967295);
--#
-- source: suite/sys_vars/t/innodb_spin_wait_delay_basic.test:100
SELECT @@global.innodb_spin_wait_delay;
--#
-- source: suite/sys_vars/t/innodb_spin_wait_pause_multiplier_basic.test:8
select @@global.innodb_spin_wait_pause_multiplier >=0;
--#
-- source: suite/sys_vars/t/innodb_spin_wait_pause_multiplier_basic.test:9
select @@global.innodb_spin_wait_pause_multiplier;
--#
-- source: suite/sys_vars/t/innodb_spin_wait_pause_multiplier_basic.test:11
select @@session.innodb_spin_wait_pause_multiplier;
--#
-- source: suite/sys_vars/t/innodb_spin_wait_pause_multiplier_basic.test:15
select * from performance_schema.global_variables where variable_name='innodb_spin_wait_pause_multiplier';
--#
-- source: suite/sys_vars/t/innodb_spin_wait_pause_multiplier_basic.test:16
select * from performance_schema.session_variables where variable_name='innodb_spin_wait_pause_multiplier';
--#
-- source: suite/sys_vars/t/innodb_spin_wait_pause_multiplier_basic.test:87
SELECT @@global.innodb_spin_wait_pause_multiplier IN (4294967296,4294967295);
--#
-- source: suite/sys_vars/t/innodb_spin_wait_pause_multiplier_basic.test:92
SELECT @@global.innodb_spin_wait_pause_multiplier IN (12345678901,4294967295);
--#
-- source: suite/sys_vars/t/innodb_spin_wait_pause_multiplier_basic.test:97
SELECT @@global.innodb_spin_wait_pause_multiplier IN (18446744073709551615,4294967295);
--#
-- source: suite/sys_vars/t/innodb_spin_wait_pause_multiplier_basic.test:103
SELECT @@global.innodb_spin_wait_pause_multiplier;
--#
-- source: suite/sys_vars/t/innodb_stats_auto_recalc_basic.test:7
SELECT @@innodb_stats_auto_recalc;
--#
-- source: suite/sys_vars/t/innodb_stats_include_delete_marked_basic.test:23
SELECT @@innodb_stats_include_delete_marked;
--#
-- source: suite/sys_vars/t/innodb_stats_method_basic.test:13
SELECT @@global.innodb_stats_method in ('nulls_equal', 'nulls_unequal', 
'nulls_ignored');
--#
-- source: suite/sys_vars/t/innodb_stats_method_basic.test:15
SELECT @@global.innodb_stats_method;
--#
-- source: suite/sys_vars/t/innodb_stats_method_basic.test:17
SELECT @@session.innodb_stats_method;
--#
-- source: suite/sys_vars/t/innodb_stats_method_basic.test:21
SELECT * FROM performance_schema.global_variables 
WHERE variable_name='innodb_stats_method';
--#
-- source: suite/sys_vars/t/innodb_stats_method_basic.test:23
SELECT * FROM performance_schema.session_variables 
WHERE variable_name='innodb_stats_method';
--#
-- source: suite/sys_vars/t/innodb_stats_on_metadata_basic.test:14
select @@global.innodb_stats_on_metadata in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_stats_on_metadata_basic.test:15
select @@global.innodb_stats_on_metadata;
--#
-- source: suite/sys_vars/t/innodb_stats_on_metadata_basic.test:17
select @@session.innodb_stats_on_metadata;
--#
-- source: suite/sys_vars/t/innodb_stats_on_metadata_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_stats_on_metadata';
--#
-- source: suite/sys_vars/t/innodb_stats_on_metadata_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_stats_on_metadata';
--#
-- source: suite/sys_vars/t/innodb_stats_on_metadata_basic.test:81
SELECT @@global.innodb_stats_on_metadata;
--#
-- source: suite/sys_vars/t/innodb_stats_persistent_basic.test:7
SELECT @@innodb_stats_persistent;
--#
-- source: suite/sys_vars/t/innodb_stats_persistent_sample_pages_basic.test:14
SELECT @@global.innodb_stats_persistent_sample_pages >=0;
--#
-- source: suite/sys_vars/t/innodb_stats_persistent_sample_pages_basic.test:15
SELECT @@global.innodb_stats_persistent_sample_pages;
--#
-- source: suite/sys_vars/t/innodb_stats_persistent_sample_pages_basic.test:17
SELECT @@session.innodb_stats_persistent_sample_pages;
--#
-- source: suite/sys_vars/t/innodb_stats_persistent_sample_pages_basic.test:21
SELECT * FROM performance_schema.global_variables 
WHERE variable_name='innodb_stats_persistent_sample_pages';
--#
-- source: suite/sys_vars/t/innodb_stats_persistent_sample_pages_basic.test:23
SELECT * FROM performance_schema.session_variables 
WHERE variable_name='innodb_stats_persistent_sample_pages';
--#
-- source: suite/sys_vars/t/innodb_stats_persistent_sample_pages_basic.test:45
select @@global.innodb_stats_persistent_sample_pages;
--#
-- source: suite/sys_vars/t/innodb_stats_transient_sample_pages_basic.test:14
SELECT @@global.innodb_stats_transient_sample_pages >=0;
--#
-- source: suite/sys_vars/t/innodb_stats_transient_sample_pages_basic.test:15
SELECT @@global.innodb_stats_transient_sample_pages;
--#
-- source: suite/sys_vars/t/innodb_stats_transient_sample_pages_basic.test:17
SELECT @@session.innodb_stats_transient_sample_pages;
--#
-- source: suite/sys_vars/t/innodb_stats_transient_sample_pages_basic.test:21
SELECT * FROM performance_schema.global_variables 
WHERE variable_name='innodb_stats_transient_sample_pages';
--#
-- source: suite/sys_vars/t/innodb_stats_transient_sample_pages_basic.test:23
SELECT * FROM performance_schema.session_variables 
WHERE variable_name='innodb_stats_transient_sample_pages';
--#
-- source: suite/sys_vars/t/innodb_stats_transient_sample_pages_basic.test:31
select @@global.innodb_stats_transient_sample_pages;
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
-- source: suite/sys_vars/t/innodb_status_output_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_status_output';
--#
-- source: suite/sys_vars/t/innodb_status_output_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_status_output';
--#
-- source: suite/sys_vars/t/innodb_status_output_basic.test:82
SELECT @@global.innodb_status_output;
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
-- source: suite/sys_vars/t/innodb_status_output_locks_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_status_output_locks';
--#
-- source: suite/sys_vars/t/innodb_status_output_locks_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_status_output_locks';
--#
-- source: suite/sys_vars/t/innodb_status_output_locks_basic.test:82
SELECT @@global.innodb_status_output_locks;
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
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_strict_mode';
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_strict_mode';
--#
-- source: suite/sys_vars/t/innodb_strict_mode_basic.test:98
SELECT @@session.innodb_strict_mode;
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
-- source: suite/sys_vars/t/innodb_sync_array_size_basic.test:15
SELECT * FROM performance_schema.global_variables 
WHERE variable_name='innodb_sync_array_size';
--#
-- source: suite/sys_vars/t/innodb_sync_array_size_basic.test:17
SELECT * FROM performance_schema.session_variables 
WHERE variable_name='innodb_sync_array_size';
--#
-- source: suite/sys_vars/t/innodb_sync_debug_basic.test:9
SELECT @@global.innodb_sync_debug;
--#
-- source: suite/sys_vars/t/innodb_sync_spin_loops_basic.test:47
SELECT @@global.innodb_sync_spin_loops;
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
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:54
SELECT @@session.innodb_table_locks;
--#
-- source: suite/sys_vars/t/innodb_table_locks_basic.test:58
SELECT @@global.innodb_table_locks;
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
-- source: suite/sys_vars/t/innodb_thread_concurrency_basic.test:53
SELECT @@global.innodb_thread_concurrency;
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
-- source: suite/sys_vars/t/innodb_thread_sleep_delay_basic.test:14
select @@global.innodb_thread_sleep_delay >=0;
--#
-- source: suite/sys_vars/t/innodb_thread_sleep_delay_basic.test:15
select @@global.innodb_thread_sleep_delay;
--#
-- source: suite/sys_vars/t/innodb_thread_sleep_delay_basic.test:17
select @@session.innodb_thread_sleep_delay;
--#
-- source: suite/sys_vars/t/innodb_thread_sleep_delay_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_thread_sleep_delay';
--#
-- source: suite/sys_vars/t/innodb_thread_sleep_delay_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_thread_sleep_delay';
--#
-- source: suite/sys_vars/t/innodb_thread_sleep_delay_basic.test:81
SELECT @@global.innodb_thread_sleep_delay;
--#
-- source: suite/sys_vars/t/innodb_tmpdir_basic.test:9
select @@session.innodb_tmpdir;
--#
-- source: suite/sys_vars/t/innodb_tmpdir_basic.test:15
select * from performance_schema.global_variables where variable_name='innodb_tmpdir';
--#
-- source: suite/sys_vars/t/innodb_tmpdir_basic.test:16
select * from performance_schema.session_variables where variable_name='innodb_tmpdir';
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
-- source: suite/sys_vars/t/innodb_trx_purge_view_update_only_debug_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_trx_purge_view_update_only_debug';
--#
-- source: suite/sys_vars/t/innodb_trx_purge_view_update_only_debug_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_trx_purge_view_update_only_debug';
--#
-- source: suite/sys_vars/t/innodb_trx_purge_view_update_only_debug_basic.test:59
SELECT @@global.innodb_trx_purge_view_update_only_debug;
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
-- source: suite/sys_vars/t/innodb_trx_rseg_n_slots_debug_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_trx_rseg_n_slots_debug';
--#
-- source: suite/sys_vars/t/innodb_trx_rseg_n_slots_debug_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_trx_rseg_n_slots_debug';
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
-- source: suite/sys_vars/t/innodb_undo_log_encrypt_basic.test:12
select @@global.innodb_undo_log_encrypt in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_undo_log_encrypt_basic.test:13
select @@global.innodb_undo_log_encrypt;
--#
-- source: suite/sys_vars/t/innodb_undo_log_encrypt_basic.test:15
select @@session.innodb_undo_log_encrypt;
--#
-- source: suite/sys_vars/t/innodb_undo_log_encrypt_basic.test:19
select * from performance_schema.global_variables where variable_name='innodb_undo_log_encrypt';
--#
-- source: suite/sys_vars/t/innodb_undo_log_encrypt_basic.test:20
select * from performance_schema.session_variables where variable_name='innodb_undo_log_encrypt';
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
-- source: suite/sys_vars/t/innodb_write_io_threads_basic.test:10
select @@global.innodb_write_io_threads;
--#
-- source: suite/sys_vars/t/innodb_write_io_threads_basic.test:12
select @@session.innodb_write_io_threads;
--#
-- source: suite/sys_vars/t/innodb_write_io_threads_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_write_io_threads';
--#
-- source: suite/sys_vars/t/innodb_write_io_threads_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_write_io_threads';
--#
-- source: suite/sys_vars/t/insert_id_basic.test:50
SELECT @@session.insert_id;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:59
SELECT @@session.insert_id = 0;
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
-- source: suite/sys_vars/t/insert_id_basic.test:157
SELECT @@insert_id = @@session.insert_id;
--#
-- source: suite/sys_vars/t/insert_id_basic.test:158
SELECT @@session.insert_id = @@local.insert_id;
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
-- source: suite/sys_vars/t/insert_id_func.test:53
SELECT * from t1 order by name;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:51
SELECT @@global.interactive_timeout;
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
-- source: suite/sys_vars/t/interactive_timeout_basic.test:185
SELECT @@interactive_timeout = @@local.interactive_timeout;
--#
-- source: suite/sys_vars/t/interactive_timeout_basic.test:186
SELECT @@local.interactive_timeout = @@session.interactive_timeout;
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
-- source: suite/sys_vars/t/internal_tmp_mem_storage_engine_basic.test:3
SELECT @@global.internal_tmp_mem_storage_engine;
--#
-- source: suite/sys_vars/t/internal_tmp_mem_storage_engine_basic.test:4
SELECT @@session.internal_tmp_mem_storage_engine;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:55
SELECT @@session.join_buffer_size;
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
-- source: suite/sys_vars/t/join_buffer_size_basic.test:243
SELECT @@join_buffer_size = @@local.join_buffer_size;
--#
-- source: suite/sys_vars/t/join_buffer_size_basic.test:244
SELECT @@local.join_buffer_size = @@session.join_buffer_size;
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
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:50
SELECT @@global.keep_files_on_create;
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
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:135
SET @@session.keep_files_on_create = OF;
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
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:181
SELECT @@keep_files_on_create = @@global.keep_files_on_create;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:191
SELECT @@keep_files_on_create = @@local.keep_files_on_create;
--#
-- source: suite/sys_vars/t/keep_files_on_create_basic.test:192
SELECT @@local.keep_files_on_create = @@session.keep_files_on_create;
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
-- source: suite/sys_vars/t/key_buffer_size_basic.test:55
SELECT @@global.key_buffer_size = @start_value;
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
-- source: suite/sys_vars/t/key_buffer_size_func.test:77
INSERT INTO t1(rollno, name) VALUES(4, 'Record_9');
--#
-- source: suite/sys_vars/t/key_buffer_size_func.test:78
INSERT INTO t1(rollno, name) VALUES(4, 'Record_10');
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
-- source: suite/sys_vars/t/key_cache_age_threshold_basic.test:51
SELECT @@global.key_cache_age_threshold;
--#
-- source: suite/sys_vars/t/key_cache_age_threshold_basic.test:60
SELECT @@global.key_cache_age_threshold = 300;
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
-- source: suite/sys_vars/t/key_cache_block_size_basic.test:47
SELECT @@global.key_cache_block_size;
--#
-- source: suite/sys_vars/t/key_cache_block_size_basic.test:56
SELECT @@global.key_cache_block_size = 1024;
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
-- source: suite/sys_vars/t/key_cache_division_limit_basic.test:47
SELECT @@global.key_cache_division_limit;
--#
-- source: suite/sys_vars/t/key_cache_division_limit_basic.test:56
SELECT @@global.key_cache_division_limit = 100;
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
-- source: suite/sys_vars/t/large_files_support_basic.test:10
select * from performance_schema.global_variables where variable_name='large_files_support';
--#
-- source: suite/sys_vars/t/large_files_support_basic.test:11
select * from performance_schema.session_variables where variable_name='large_files_support';
--#
-- source: suite/sys_vars/t/large_page_size_basic.test:4
select @@global.large_page_size = 1;
--#
-- source: suite/sys_vars/t/large_page_size_basic.test:6
select @@session.large_page_size;
--#
-- source: suite/sys_vars/t/large_page_size_basic.test:13
select * from performance_schema.global_variables where variable_name='large_page_size';
--#
-- source: suite/sys_vars/t/large_page_size_basic.test:15
select * from performance_schema.session_variables where variable_name='large_page_size';
--#
-- source: suite/sys_vars/t/large_pages_basic.test:4
select @@global.large_pages;
--#
-- source: suite/sys_vars/t/large_pages_basic.test:6
select @@session.large_pages;
--#
-- source: suite/sys_vars/t/large_pages_basic.test:10
select * from performance_schema.global_variables where variable_name='large_pages';
--#
-- source: suite/sys_vars/t/large_pages_basic.test:11
select * from performance_schema.session_variables where variable_name='large_pages';
--#
-- source: suite/sys_vars/t/last_insert_id_basic.test:8
select @@global.last_insert_id;
--#
-- source: suite/sys_vars/t/last_insert_id_basic.test:13
select * from performance_schema.global_variables where variable_name='last_insert_id';
--#
-- source: suite/sys_vars/t/last_insert_id_basic.test:14
select * from performance_schema.session_variables where variable_name='last_insert_id';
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
-- source: suite/sys_vars/t/lc_messages_basic.test:12
select @@global.lc_messages;
--#
-- source: suite/sys_vars/t/lc_messages_basic.test:13
select @@session.lc_messages;
--#
-- source: suite/sys_vars/t/lc_messages_basic.test:17
select * from performance_schema.global_variables where variable_name='lc_messages';
--#
-- source: suite/sys_vars/t/lc_messages_basic.test:18
select * from performance_schema.session_variables where variable_name='lc_messages';
--#
-- source: suite/sys_vars/t/lc_messages_basic.test:46
SELECT @@global.lc_messages;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:55
SELECT lc_time_names;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:58
SELECT @@session.lc_time_names;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:61
SET global.lc_time_names=ar_AE;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:66
SELECT session lc_time_names;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:70
SELECT global lc_time_names;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:80
SELECT @@lc_time_names AS DEFAULT_VALUE;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:84
SELECT @@global.lc_time_names;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:95
SELECT @@session.lc_time_names AS res_is_en_IN;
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
-- source: suite/sys_vars/t/lc_time_names_basic.test:649
SELECT @@lc_time_names AS res_with_true;
--#
-- source: suite/sys_vars/t/lc_time_names_basic.test:651
SELECT @@lc_time_names AS res_with_false;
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
-- source: suite/sys_vars/t/lc_time_names_func.test:56
SELECT DATE_FORMAT('2010-01-01','%W %a %M %b'), DAYNAME('2010-05-05'),MONTHNAME('2010-12-12');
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
-- source: suite/sys_vars/t/lo_debug_loop_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_debug_loop';
--#
-- source: suite/sys_vars/t/lo_debug_loop_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_debug_loop';
--#
-- source: suite/sys_vars/t/lo_debug_missing_arc_basic.test:8
select @@global.lock_order_debug_missing_arc;
--#
-- source: suite/sys_vars/t/lo_debug_missing_arc_basic.test:11
select @@session.lock_order_debug_missing_arc;
--#
-- source: suite/sys_vars/t/lo_debug_missing_arc_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_debug_missing_arc';
--#
-- source: suite/sys_vars/t/lo_debug_missing_arc_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_debug_missing_arc';
--#
-- source: suite/sys_vars/t/lo_debug_missing_key_basic.test:8
select @@global.lock_order_debug_missing_key;
--#
-- source: suite/sys_vars/t/lo_debug_missing_key_basic.test:11
select @@session.lock_order_debug_missing_key;
--#
-- source: suite/sys_vars/t/lo_debug_missing_key_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_debug_missing_key';
--#
-- source: suite/sys_vars/t/lo_debug_missing_key_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_debug_missing_key';
--#
-- source: suite/sys_vars/t/lo_debug_missing_unlock_basic.test:8
select @@global.lock_order_debug_missing_unlock;
--#
-- source: suite/sys_vars/t/lo_debug_missing_unlock_basic.test:11
select @@session.lock_order_debug_missing_unlock;
--#
-- source: suite/sys_vars/t/lo_debug_missing_unlock_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_debug_missing_unlock';
--#
-- source: suite/sys_vars/t/lo_debug_missing_unlock_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_debug_missing_unlock';
--#
-- source: suite/sys_vars/t/lo_dependencies_basic.test:8
select @@global.lock_order_dependencies;
--#
-- source: suite/sys_vars/t/lo_dependencies_basic.test:11
select @@session.lock_order_dependencies;
--#
-- source: suite/sys_vars/t/lo_dependencies_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_dependencies';
--#
-- source: suite/sys_vars/t/lo_dependencies_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_dependencies';
--#
-- source: suite/sys_vars/t/lo_extra_dependencies_basic.test:8
select @@global.lock_order_extra_dependencies;
--#
-- source: suite/sys_vars/t/lo_extra_dependencies_basic.test:11
select @@session.lock_order_extra_dependencies;
--#
-- source: suite/sys_vars/t/lo_extra_dependencies_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_extra_dependencies';
--#
-- source: suite/sys_vars/t/lo_extra_dependencies_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_extra_dependencies';
--#
-- source: suite/sys_vars/t/lo_output_directory_basic.test:8
select @@global.lock_order_output_directory;
--#
-- source: suite/sys_vars/t/lo_output_directory_basic.test:11
select @@session.lock_order_output_directory;
--#
-- source: suite/sys_vars/t/lo_output_directory_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_output_directory';
--#
-- source: suite/sys_vars/t/lo_output_directory_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_output_directory';
--#
-- source: suite/sys_vars/t/lo_print_txt_basic.test:8
select @@global.lock_order_print_txt;
--#
-- source: suite/sys_vars/t/lo_print_txt_basic.test:11
select @@session.lock_order_print_txt;
--#
-- source: suite/sys_vars/t/lo_print_txt_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_print_txt';
--#
-- source: suite/sys_vars/t/lo_print_txt_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_print_txt';
--#
-- source: suite/sys_vars/t/lo_trace_loop_basic.test:8
select @@global.lock_order_trace_loop;
--#
-- source: suite/sys_vars/t/lo_trace_loop_basic.test:11
select @@session.lock_order_trace_loop;
--#
-- source: suite/sys_vars/t/lo_trace_loop_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_trace_loop';
--#
-- source: suite/sys_vars/t/lo_trace_loop_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_trace_loop';
--#
-- source: suite/sys_vars/t/lo_trace_missing_arc_basic.test:8
select @@global.lock_order_trace_missing_arc;
--#
-- source: suite/sys_vars/t/lo_trace_missing_arc_basic.test:11
select @@session.lock_order_trace_missing_arc;
--#
-- source: suite/sys_vars/t/lo_trace_missing_arc_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_trace_missing_arc';
--#
-- source: suite/sys_vars/t/lo_trace_missing_arc_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_trace_missing_arc';
--#
-- source: suite/sys_vars/t/lo_trace_missing_key_basic.test:8
select @@global.lock_order_trace_missing_key;
--#
-- source: suite/sys_vars/t/lo_trace_missing_key_basic.test:11
select @@session.lock_order_trace_missing_key;
--#
-- source: suite/sys_vars/t/lo_trace_missing_key_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_trace_missing_key';
--#
-- source: suite/sys_vars/t/lo_trace_missing_key_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_trace_missing_key';
--#
-- source: suite/sys_vars/t/lo_trace_missing_unlock_basic.test:8
select @@global.lock_order_trace_missing_unlock;
--#
-- source: suite/sys_vars/t/lo_trace_missing_unlock_basic.test:11
select @@session.lock_order_trace_missing_unlock;
--#
-- source: suite/sys_vars/t/lo_trace_missing_unlock_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order_trace_missing_unlock';
