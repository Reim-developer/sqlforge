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
-- source: suite/sys_vars/t/old_alter_table_basic.test:25
set session old_alter_table=ON;
--#
-- source: suite/sys_vars/t/old_alter_table_basic.test:40
SELECT @@global.old_alter_table;
--#
-- source: suite/sys_vars/t/old_alter_table_basic.test:42
SET @@session.old_alter_table=DEFAULT;
--#
-- source: suite/sys_vars/t/old_alter_table_basic.test:43
SELECT  @@session.old_alter_table;
--#
-- source: suite/sys_vars/t/open_files_limit_basic.test:5
select @@global.open_files_limit;
--#
-- source: suite/sys_vars/t/open_files_limit_basic.test:7
select @@session.open_files_limit;
--#
-- source: suite/sys_vars/t/open_files_limit_basic.test:9
show global variables like 'open_files_limit';
--#
-- source: suite/sys_vars/t/open_files_limit_basic.test:11
show session variables like 'open_files_limit';
--#
-- source: suite/sys_vars/t/open_files_limit_basic.test:14
select * from performance_schema.global_variables where variable_name='open_files_limit';
--#
-- source: suite/sys_vars/t/open_files_limit_basic.test:16
select * from performance_schema.session_variables where variable_name='open_files_limit';
--#
-- source: suite/sys_vars/t/open_files_limit_basic.test:25
set session open_files_limit=1;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:37
SET @start_global_value = @@global.optimizer_prune_level;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:39
SET @start_session_value = @@session.optimizer_prune_level;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:50
SELECT @@global.optimizer_prune_level;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:52
SET @@session.optimizer_prune_level = 0;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:53
SET @@session.optimizer_prune_level = DEFAULT;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:54
SELECT @@session.optimizer_prune_level;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:63
SELECT @@global.optimizer_prune_level = 1;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:66
SELECT @@session.optimizer_prune_level = 1;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:95
SET @@session.optimizer_prune_level = 1;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:97
SET @@session.optimizer_prune_level = TRUE;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:99
SET @@session.optimizer_prune_level = FALSE;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:133
SET @@session.optimizer_prune_level = ON;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:135
SET @@session.optimizer_prune_level = OFF;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:137
SET @@session.optimizer_prune_level = ONN;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:139
SET @@session.optimizer_prune_level = ONF;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:144
SET @@session.optimizer_prune_level = OF;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:147
SET @@session.optimizer_prune_level = 'OFN';
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:148
SET @@session.optimizer_prune_level = -2;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:151
SET @@session.optimizer_prune_level = 65530.34;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:153
SET @@session.optimizer_prune_level = 65550;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:157
SET @@session.optimizer_prune_level = test;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:165
SELECT @@global.optimizer_prune_level = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='optimizer_prune_level';
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:176
SELECT @@session.optimizer_prune_level = VARIABLE_VALUE
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='optimizer_prune_level';
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:187
SET @@optimizer_prune_level = 0;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:189
SELECT @@optimizer_prune_level = @@global.optimizer_prune_level;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:198
SET @@optimizer_prune_level = 1;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:199
SELECT @@optimizer_prune_level = @@local.optimizer_prune_level;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:200
SELECT @@local.optimizer_prune_level = @@session.optimizer_prune_level;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:208
SET optimizer_prune_level = 1;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:209
SELECT @@optimizer_prune_level;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:211
SELECT local.optimizer_prune_level;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:213
SELECT session.optimizer_prune_level;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:215
SELECT optimizer_prune_level = @@session.optimizer_prune_level;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:224
SET @@session.optimizer_prune_level = @start_session_value;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:37
SET @start_global_value = @@global.optimizer_search_depth;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:39
SET @start_session_value = @@session.optimizer_search_depth;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:50
SELECT @@global.optimizer_search_depth;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:52
SET @@session.optimizer_search_depth = 200;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:53
SET @@session.optimizer_search_depth = DEFAULT;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:54
SELECT @@session.optimizer_search_depth;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:63
SELECT @@global.optimizer_search_depth = 62;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:66
SELECT @@session.optimizer_search_depth = 62;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:87
SET @@session.optimizer_search_depth = 0;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:89
SET @@session.optimizer_search_depth = 1;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:91
SET @@session.optimizer_search_depth = 62;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:119
SET @@session.optimizer_search_depth = 64;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:121
SET @@session.optimizer_search_depth = -2;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:124
SET @@session.optimizer_search_depth = 65530.34;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:125
SET @@session.optimizer_search_depth = 65550;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:127
SET @@session.optimizer_search_depth = -1024;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:131
SET @@session.optimizer_search_depth = test;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:135
SET @@session.optimizer_search_depth = ' ';
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:145
SELECT @@global.optimizer_search_depth = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='optimizer_search_depth';
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:157
SELECT @@session.optimizer_search_depth = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='optimizer_search_depth';
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:180
SELECT @@optimizer_search_depth = @@global.optimizer_search_depth;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:188
SET @@optimizer_search_depth = 10;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:189
SELECT @@optimizer_search_depth = @@local.optimizer_search_depth;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:190
SELECT @@local.optimizer_search_depth = @@session.optimizer_search_depth;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:198
SET optimizer_search_depth = 1;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:199
SELECT @@optimizer_search_depth;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:201
SELECT local.optimizer_search_depth;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:203
SELECT session.optimizer_search_depth;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:205
SELECT optimizer_search_depth = @@session.optimizer_search_depth;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:214
SET @@session.optimizer_search_depth = @start_session_value;
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:6
SET @start_global_value = @@global.optimizer_switch;
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:14
select @@global.optimizer_switch;
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:16
select @@session.optimizer_switch;
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:18
show global variables like 'optimizer_switch';
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:20
show session variables like 'optimizer_switch';
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:23
select * from performance_schema.global_variables where variable_name='optimizer_switch';
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:25
select * from performance_schema.session_variables where variable_name='optimizer_switch';
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:32
set session optimizer_switch=5;
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:38
set session optimizer_switch="index_merge=off";
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:53
set session optimizer_switch="default";
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:65
set session optimizer_switch="index_merge";
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:67
set session optimizer_switch="foobar";
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:82
set optimizer_switch ='b';
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:85
set optimizer_switch = 0x6400ec62;
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:92
SET @saved_optimizer_switch = (SELECT @@optimizer_switch);
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:97
SELECT @@optimizer_switch = @saved_optimizer_switch;
--#
-- source: suite/sys_vars/t/optimizer_trace_basic.test:3
SET @start_global_value = @@global.optimizer_trace;
--#
-- source: suite/sys_vars/t/optimizer_trace_basic.test:9
select @@global.optimizer_trace;
--#
-- source: suite/sys_vars/t/optimizer_trace_basic.test:10
select @@session.optimizer_trace;
--#
-- source: suite/sys_vars/t/optimizer_trace_basic.test:11
show global variables like 'optimizer_trace';
--#
-- source: suite/sys_vars/t/optimizer_trace_basic.test:12
show session variables like 'optimizer_trace';
--#
-- source: suite/sys_vars/t/optimizer_trace_basic.test:14
select * from performance_schema.global_variables where variable_name='optimizer_trace';
--#
-- source: suite/sys_vars/t/optimizer_trace_basic.test:15
select * from performance_schema.session_variables where variable_name='optimizer_trace';
--#
-- source: suite/sys_vars/t/optimizer_trace_basic.test:23
set session optimizer_trace=1;
--#
-- source: suite/sys_vars/t/optimizer_trace_basic.test:27
set session optimizer_trace=0;
--#
-- source: suite/sys_vars/t/optimizer_trace_basic.test:29
set session optimizer_trace=default;
--#
-- source: suite/sys_vars/t/optimizer_trace_basic.test:40
set session optimizer_trace="foobar";
--#
-- source: suite/sys_vars/t/optimizer_trace_basic.test:43
SELECT @@global.optimizer_trace;
--#
-- source: suite/sys_vars/t/optimizer_trace_features_basic.test:3
SET @start_global_value = @@global.optimizer_trace_features;
--#
-- source: suite/sys_vars/t/optimizer_trace_features_basic.test:9
select @@global.optimizer_trace_features;
--#
-- source: suite/sys_vars/t/optimizer_trace_features_basic.test:10
select @@session.optimizer_trace_features;
--#
-- source: suite/sys_vars/t/optimizer_trace_features_basic.test:11
show global variables like 'optimizer_trace_features';
--#
-- source: suite/sys_vars/t/optimizer_trace_features_basic.test:12
show session variables like 'optimizer_trace_features';
--#
-- source: suite/sys_vars/t/optimizer_trace_features_basic.test:14
select * from performance_schema.global_variables where variable_name='optimizer_trace_features';
--#
-- source: suite/sys_vars/t/optimizer_trace_features_basic.test:15
select * from performance_schema.session_variables where variable_name='optimizer_trace_features';
--#
-- source: suite/sys_vars/t/optimizer_trace_features_basic.test:23
set session optimizer_trace_features=2;
--#
-- source: suite/sys_vars/t/optimizer_trace_features_basic.test:27
set session optimizer_trace_features=0;
--#
-- source: suite/sys_vars/t/optimizer_trace_features_basic.test:29
set session optimizer_trace_features=default;
--#
-- source: suite/sys_vars/t/optimizer_trace_features_basic.test:40
set session optimizer_trace_features="foobar";
--#
-- source: suite/sys_vars/t/optimizer_trace_features_basic.test:43
SELECT @@global.optimizer_trace_features;
--#
-- source: suite/sys_vars/t/optimizer_trace_limit_basic.test:7
SELECT @@global.optimizer_trace_limit;
--#
-- source: suite/sys_vars/t/optimizer_trace_limit_basic.test:9
show global variables like 'optimizer_trace_limit';
--#
-- source: suite/sys_vars/t/optimizer_trace_limit_basic.test:11
select * from performance_schema.global_variables where variable_name='optimizer_trace_limit';
--#
-- source: suite/sys_vars/t/optimizer_trace_limit_basic.test:14
select @@session.optimizer_trace_limit;
--#
-- source: suite/sys_vars/t/optimizer_trace_limit_basic.test:15
show session variables like 'optimizer_trace_limit';
--#
-- source: suite/sys_vars/t/optimizer_trace_limit_basic.test:17
select * from performance_schema.session_variables where variable_name='optimizer_trace_limit';
--#
-- source: suite/sys_vars/t/optimizer_trace_limit_basic.test:23
set session optimizer_trace_limit=10;
--#
-- source: suite/sys_vars/t/optimizer_trace_limit_basic.test:27
set session optimizer_trace_limit=0;
--#
-- source: suite/sys_vars/t/optimizer_trace_limit_basic.test:31
set session optimizer_trace_limit=-100;
--#
-- source: suite/sys_vars/t/optimizer_trace_limit_basic.test:35
set session optimizer_trace_limit=default;
--#
-- source: suite/sys_vars/t/optimizer_trace_limit_basic.test:40
select @@global.optimizer_trace_limit;
--#
-- source: suite/sys_vars/t/optimizer_trace_limit_basic.test:47
set optimizer_trace_limit=1.1;
--#
-- source: suite/sys_vars/t/optimizer_trace_limit_basic.test:49
set optimizer_trace_limit="foobar";
--#
-- source: suite/sys_vars/t/optimizer_trace_max_mem_size_basic.test:7
SELECT @@global.optimizer_trace_max_mem_size;
--#
-- source: suite/sys_vars/t/optimizer_trace_max_mem_size_basic.test:9
show global variables like 'optimizer_trace_max_mem_size';
--#
-- source: suite/sys_vars/t/optimizer_trace_max_mem_size_basic.test:11
select * from performance_schema.global_variables where variable_name='optimizer_trace_max_mem_size';
--#
-- source: suite/sys_vars/t/optimizer_trace_max_mem_size_basic.test:14
select @@session.optimizer_trace_max_mem_size;
--#
-- source: suite/sys_vars/t/optimizer_trace_max_mem_size_basic.test:15
show session variables like 'optimizer_trace_max_mem_size';
--#
-- source: suite/sys_vars/t/optimizer_trace_max_mem_size_basic.test:17
select * from performance_schema.session_variables where variable_name='optimizer_trace_max_mem_size';
--#
-- source: suite/sys_vars/t/optimizer_trace_max_mem_size_basic.test:23
set session optimizer_trace_max_mem_size=10;
--#
-- source: suite/sys_vars/t/optimizer_trace_max_mem_size_basic.test:27
set session optimizer_trace_max_mem_size=0;
--#
-- source: suite/sys_vars/t/optimizer_trace_max_mem_size_basic.test:31
set session optimizer_trace_max_mem_size=-100;
--#
-- source: suite/sys_vars/t/optimizer_trace_max_mem_size_basic.test:36
set session optimizer_trace_max_mem_size=2000000000;
--#
-- source: suite/sys_vars/t/optimizer_trace_max_mem_size_basic.test:40
set session optimizer_trace_max_mem_size=default;
--#
-- source: suite/sys_vars/t/optimizer_trace_max_mem_size_basic.test:45
select @@global.optimizer_trace_max_mem_size;
--#
-- source: suite/sys_vars/t/optimizer_trace_max_mem_size_basic.test:52
set optimizer_trace_max_mem_size=1.1;
--#
-- source: suite/sys_vars/t/optimizer_trace_max_mem_size_basic.test:54
set optimizer_trace_max_mem_size="foobar";
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_basic.test:9
show global variables like 'optimizer_trace_offset';
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_basic.test:11
select * from performance_schema.global_variables where variable_name='optimizer_trace_offset';
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_basic.test:14
select @@session.optimizer_trace_offset;
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_basic.test:15
show session variables like 'optimizer_trace_offset';
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_basic.test:17
select * from performance_schema.session_variables where variable_name='optimizer_trace_offset';
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_basic.test:23
set session optimizer_trace_offset=10;
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_basic.test:27
set session optimizer_trace_offset=0;
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_basic.test:31
set session optimizer_trace_offset=-100;
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_basic.test:36
set session optimizer_trace_offset=2000000000;
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_basic.test:40
set session optimizer_trace_offset=-2000000000;
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_basic.test:44
set session optimizer_trace_offset=default;
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_basic.test:49
select @@global.optimizer_trace_offset;
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_basic.test:56
set optimizer_trace_offset=1.1;
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_basic.test:58
set optimizer_trace_offset="foobar";
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_max.test:9
set session optimizer_trace_offset=-10;
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_max.test:13
set session optimizer_trace_offset=100;
--#
-- source: suite/sys_vars/t/original_commit_timestamp_basic.test:17
SELECT @@GLOBAL.original_commit_timestamp;
--#
-- source: suite/sys_vars/t/original_commit_timestamp_basic.test:19
SELECT @@SESSION.original_commit_timestamp;
--#
-- source: suite/sys_vars/t/original_commit_timestamp_basic.test:24
SHOW VARIABLES LIKE 'original_commit_timestamp';
--#
-- source: suite/sys_vars/t/original_commit_timestamp_basic.test:32
SET @@SESSION.original_commit_timestamp=123456;
--#
-- source: suite/sys_vars/t/original_commit_timestamp_basic.test:40
SET @@SESSION.original_commit_timestamp= -123456;
--#
-- source: suite/sys_vars/t/original_commit_timestamp_basic.test:44
SET @@SESSION.original_commit_timestamp= 0;
--#
-- source: suite/sys_vars/t/original_commit_timestamp_basic.test:48
SET @@SESSION.original_commit_timestamp= 123456789012345678901;
--#
-- source: suite/sys_vars/t/original_commit_timestamp_basic.test:52
SET @@SESSION.original_commit_timestamp= 'xyz';
--#
-- source: suite/sys_vars/t/original_commit_timestamp_basic.test:56
SET @@SESSION.original_commit_timestamp= xyz;
--#
-- source: suite/sys_vars/t/original_commit_timestamp_basic.test:60
SET @@SESSION.original_commit_timestamp= 36028797018963969;
--#
-- source: suite/sys_vars/t/original_commit_timestamp_basic.test:64
SET @@SESSION.original_commit_timestamp= 18446744073709551615;
--#
-- source: suite/sys_vars/t/original_commit_timestamp_basic.test:69
SET @@SESSION.original_commit_timestamp= 18446744073709551616;
--#
-- source: suite/sys_vars/t/original_commit_timestamp_basic.test:77
SELECT @@SESSION.original_commit_timestamp = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='original_commit_timestamp';
--#
-- source: suite/sys_vars/t/original_commit_timestamp_basic.test:81
SELECT COUNT(@@SESSION.original_commit_timestamp);
--#
-- source: suite/sys_vars/t/original_commit_timestamp_basic.test:83
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='original_commit_timestamp';
--#
-- source: suite/sys_vars/t/original_commit_timestamp_basic.test:91
SELECT COUNT(@@original_commit_timestamp);
--#
-- source: suite/sys_vars/t/original_commit_timestamp_basic.test:103
SET SESSION original_commit_timestamp= 0;
--#
-- source: suite/sys_vars/t/original_server_version_basic.test:16
SELECT @@GLOBAL.original_server_version;
--#
-- source: suite/sys_vars/t/original_server_version_basic.test:24
SHOW VARIABLES LIKE 'original_server_version';
--#
-- source: suite/sys_vars/t/original_server_version_basic.test:30
SET @@SESSION.original_server_version = 123456;
--#
-- source: suite/sys_vars/t/original_server_version_basic.test:40
SET @@SESSION.original_server_version = -123456;
--#
-- source: suite/sys_vars/t/original_server_version_basic.test:47
SET @@SESSION.original_server_version = 0;
--#
-- source: suite/sys_vars/t/original_server_version_basic.test:54
SET @@SESSION.original_server_version = 123456789012345678901;
--#
-- source: suite/sys_vars/t/original_server_version_basic.test:61
SET @@SESSION.original_server_version = 'xyz';
--#
-- source: suite/sys_vars/t/original_server_version_basic.test:68
SET @@SESSION.original_server_version = xyz;
--#
-- source: suite/sys_vars/t/original_server_version_basic.test:75
SET @@SESSION.original_server_version = 36028797018963969;
--#
-- source: suite/sys_vars/t/original_server_version_basic.test:82
SET @@SESSION.original_server_version = 18446744073709551615;
--#
-- source: suite/sys_vars/t/original_server_version_basic.test:90
SET @@SESSION.original_server_version = 18446744073709551616;
--#
-- source: suite/sys_vars/t/original_server_version_basic.test:127
SET SESSION original_server_version = 0;
--#
-- source: suite/sys_vars/t/parser_max_mem_size.test:5
SELECT @@global.parser_max_mem_size;
--#
-- source: suite/sys_vars/t/password_history_basic.test:31
SET @password_history_save = @@global.password_history;
--#
-- source: suite/sys_vars/t/password_history_basic.test:32
SELECT @password_history_save;
--#
-- source: suite/sys_vars/t/password_history_basic.test:41
SELECT @@global.password_history;
--#
-- source: suite/sys_vars/t/password_history_basic.test:44
SET @@session.password_history = 2;
--#
-- source: suite/sys_vars/t/password_history_basic.test:46
SET @@session.password_history = DEFAULT;
--#
-- source: suite/sys_vars/t/password_history_basic.test:48
SELECT @@session.password_history;
--#
-- source: suite/sys_vars/t/password_history_basic.test:64
SET @@session.password_history = NULL;
--#
-- source: suite/sys_vars/t/password_history_basic.test:67
SET @@session.password_history = '';
--#
-- source: suite/sys_vars/t/password_history_basic.test:70
SET @@session.password_history = ' ';
--#
-- source: suite/sys_vars/t/password_history_basic.test:133
SELECT @@global.password_history = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='password_history';
--#
-- source: suite/sys_vars/t/password_history_basic.test:146
SET global.password_history = 1;
--#
-- source: suite/sys_vars/t/password_history_basic.test:149
SET @@password_history = 1;
--#
-- source: suite/sys_vars/t/password_history_basic.test:152
SET password_history = 1;
--#
-- source: suite/sys_vars/t/password_history_basic.test:155
SELECT global.password_history;
--#
-- source: suite/sys_vars/t/password_history_basic.test:158
SELECT GLOBAL password_history;
--#
-- source: suite/sys_vars/t/password_history_basic.test:160
SELECT @@password_history;
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:32
SET @password_reuse_interval_save = @@global.password_reuse_interval;
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:33
SELECT @password_reuse_interval_save;
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:42
SELECT @@global.password_reuse_interval;
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:45
SET @@session.password_reuse_interval = 2;
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:47
SET @@session.password_reuse_interval = DEFAULT;
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:49
SELECT @@session.password_reuse_interval;
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:65
SET @@session.password_reuse_interval = NULL;
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:68
SET @@session.password_reuse_interval = '';
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:71
SET @@session.password_reuse_interval = ' ';
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:134
SELECT @@global.password_reuse_interval = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='password_reuse_interval';
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:147
SET global.password_reuse_interval = 1;
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:150
SET @@password_reuse_interval = 1;
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:153
SET password_reuse_interval = 1;
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:156
SELECT global.password_reuse_interval;
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:159
SELECT GLOBAL password_reuse_interval;
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:161
SELECT @@password_reuse_interval;
--#
-- source: suite/sys_vars/t/performance_schema_basic.test:6
select @@global.performance_schema;
--#
-- source: suite/sys_vars/t/performance_schema_basic.test:9
select @@session.performance_schema;
--#
-- source: suite/sys_vars/t/performance_schema_basic.test:11
show global variables like 'performance_schema';
--#
-- source: suite/sys_vars/t/performance_schema_basic.test:13
show session variables like 'performance_schema';
--#
-- source: suite/sys_vars/t/performance_schema_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema';
--#
-- source: suite/sys_vars/t/performance_schema_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema';
--#
-- source: suite/sys_vars/t/performance_schema_basic.test:31
set session performance_schema=1;
--#
-- source: suite/sys_vars/t/persist_only_admin_x509_subject_basic.test:9
SELECT @@GLOBAL.persist_only_admin_x509_subject;
--#
-- source: suite/sys_vars/t/persist_only_admin_x509_subject_basic.test:11
SELECT @@SESSION.persist_only_admin_x509_subject;
--#
-- source: suite/sys_vars/t/persist_only_admin_x509_subject_basic.test:18
SET SESSION persist_only_admin_x509_subject = 'haha';
--#
-- source: suite/sys_vars/t/persist_only_admin_x509_subject_basic.test:21
SELECT CHARSET(@@global.persist_only_admin_x509_subject);
--#
-- source: suite/sys_vars/t/persist_sensitive_variables_in_plaintext_basic.test:6
select @@global.persist_sensitive_variables_in_plaintext;
--#
-- source: suite/sys_vars/t/persist_sensitive_variables_in_plaintext_basic.test:9
show global variables like 'persist_sensitive_variables_in_plaintext';
--#
-- source: suite/sys_vars/t/persist_sensitive_variables_in_plaintext_basic.test:13
select * from performance_schema.global_variables where variable_name="persist_sensitive_variables_in_plaintext";
--#
-- source: suite/sys_vars/t/persisted_globals_load_basic.test:12
SELECT * FROM performance_schema.global_variables WHERE VARIABLE_NAME
  LIKE 'persisted_globals_load';
--#
-- source: suite/sys_vars/t/persisted_globals_load_basic.test:17
SELECT @@local.persisted_globals_load;
--#
-- source: suite/sys_vars/t/persisted_globals_load_basic.test:20
SELECT @@session.persisted_globals_load;
--#
-- source: suite/sys_vars/t/persisted_globals_load_basic.test:23
SELECT persisted_globals_load;
--#
-- source: suite/sys_vars/t/persisted_sysvars_with_aliases.test:110
The variable .* has been renamed to .*, and the old name deprecated.
.* is deprecated and will be removed in a future release. Please use .* instead.
;
--#
-- source: suite/sys_vars/t/pfs_accounts_size_basic.test:6
select @@global.performance_schema_accounts_size;
--#
-- source: suite/sys_vars/t/pfs_accounts_size_basic.test:9
select @@session.performance_schema_accounts_size;
--#
-- source: suite/sys_vars/t/pfs_accounts_size_basic.test:11
show global variables like 'performance_schema_accounts_size';
--#
-- source: suite/sys_vars/t/pfs_accounts_size_basic.test:13
show session variables like 'performance_schema_accounts_size';
--#
-- source: suite/sys_vars/t/pfs_accounts_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_accounts_size';
--#
-- source: suite/sys_vars/t/pfs_accounts_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_accounts_size';
--#
-- source: suite/sys_vars/t/pfs_accounts_size_basic.test:31
set session performance_schema_accounts_size=1;
--#
-- source: suite/sys_vars/t/pfs_digests_size_basic.test:6
select @@global.performance_schema_digests_size;
--#
-- source: suite/sys_vars/t/pfs_digests_size_basic.test:9
select @@session.performance_schema_digests_size;
--#
-- source: suite/sys_vars/t/pfs_digests_size_basic.test:11
show global variables like 'performance_schema_digests_size';
--#
-- source: suite/sys_vars/t/pfs_digests_size_basic.test:13
show session variables like 'performance_schema_digests_size';
--#
-- source: suite/sys_vars/t/pfs_digests_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_digests_size';
--#
-- source: suite/sys_vars/t/pfs_digests_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_digests_size';
--#
-- source: suite/sys_vars/t/pfs_digests_size_basic.test:31
set session performance_schema_digests_size=1;
--#
-- source: suite/sys_vars/t/pfs_error_size_basic.test:6
select @@global.performance_schema_error_size;
--#
-- source: suite/sys_vars/t/pfs_error_size_basic.test:9
select @@session.performance_schema_error_size;
--#
-- source: suite/sys_vars/t/pfs_error_size_basic.test:11
show global variables like 'performance_schema_error_size';
--#
-- source: suite/sys_vars/t/pfs_error_size_basic.test:13
show session variables like 'performance_schema_error_size';
--#
-- source: suite/sys_vars/t/pfs_error_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_error_size';
--#
-- source: suite/sys_vars/t/pfs_error_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_error_size';
--#
-- source: suite/sys_vars/t/pfs_error_size_basic.test:31
set session performance_schema_error_size=1;
--#
-- source: suite/sys_vars/t/pfs_events_stages_h_size_basic.test:6
select @@global.performance_schema_events_stages_history_size;
--#
-- source: suite/sys_vars/t/pfs_events_stages_h_size_basic.test:9
select @@session.performance_schema_events_stages_history_size;
--#
-- source: suite/sys_vars/t/pfs_events_stages_h_size_basic.test:11
show global variables like 'performance_schema_events_stages_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_stages_h_size_basic.test:13
show session variables like 'performance_schema_events_stages_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_stages_h_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_events_stages_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_stages_h_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_events_stages_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_stages_h_size_basic.test:31
set session performance_schema_events_stages_history_size=1;
--#
-- source: suite/sys_vars/t/pfs_events_stages_hl_size_basic.test:6
select @@global.performance_schema_events_stages_history_long_size;
--#
-- source: suite/sys_vars/t/pfs_events_stages_hl_size_basic.test:9
select @@session.performance_schema_events_stages_history_long_size;
--#
-- source: suite/sys_vars/t/pfs_events_stages_hl_size_basic.test:11
show global variables like 'performance_schema_events_stages_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_stages_hl_size_basic.test:13
show session variables like 'performance_schema_events_stages_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_stages_hl_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_events_stages_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_stages_hl_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_events_stages_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_stages_hl_size_basic.test:31
set session performance_schema_events_stages_history_long_size=1;
--#
-- source: suite/sys_vars/t/pfs_events_statements_h_size_basic.test:6
select @@global.performance_schema_events_statements_history_size;
--#
-- source: suite/sys_vars/t/pfs_events_statements_h_size_basic.test:9
select @@session.performance_schema_events_statements_history_size;
--#
-- source: suite/sys_vars/t/pfs_events_statements_h_size_basic.test:11
show global variables like 'performance_schema_events_statements_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_statements_h_size_basic.test:13
show session variables like 'performance_schema_events_statements_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_statements_h_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_events_statements_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_statements_h_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_events_statements_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_statements_h_size_basic.test:31
set session performance_schema_events_statements_history_size=1;
--#
-- source: suite/sys_vars/t/pfs_events_statements_hl_size_basic.test:6
select @@global.performance_schema_events_statements_history_long_size;
--#
-- source: suite/sys_vars/t/pfs_events_statements_hl_size_basic.test:9
select @@session.performance_schema_events_statements_history_long_size;
--#
-- source: suite/sys_vars/t/pfs_events_statements_hl_size_basic.test:11
show global variables like 'performance_schema_events_statements_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_statements_hl_size_basic.test:13
show session variables like 'performance_schema_events_statements_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_statements_hl_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_events_statements_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_statements_hl_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_events_statements_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_statements_hl_size_basic.test:31
set session performance_schema_events_statements_history_long_size=1;
--#
-- source: suite/sys_vars/t/pfs_events_transactions_h_size_basic.test:6
select @@global.performance_schema_events_transactions_history_size;
--#
-- source: suite/sys_vars/t/pfs_events_transactions_h_size_basic.test:9
select @@session.performance_schema_events_transactions_history_size;
--#
-- source: suite/sys_vars/t/pfs_events_transactions_h_size_basic.test:11
show global variables like 'performance_schema_events_transactions_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_transactions_h_size_basic.test:13
show session variables like 'performance_schema_events_transactions_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_transactions_h_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_events_transactions_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_transactions_h_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_events_transactions_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_transactions_h_size_basic.test:31
set session performance_schema_events_transactions_history_size=1;
--#
-- source: suite/sys_vars/t/pfs_events_transactions_hl_size_basic.test:6
select @@global.performance_schema_events_transactions_history_long_size;
--#
-- source: suite/sys_vars/t/pfs_events_transactions_hl_size_basic.test:9
select @@session.performance_schema_events_transactions_history_long_size;
--#
-- source: suite/sys_vars/t/pfs_events_transactions_hl_size_basic.test:11
show global variables like 'performance_schema_events_transactions_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_transactions_hl_size_basic.test:13
show session variables like 'performance_schema_events_transactions_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_transactions_hl_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_events_transactions_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_transactions_hl_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_events_transactions_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_transactions_hl_size_basic.test:31
set session performance_schema_events_transactions_history_long_size=1;
--#
-- source: suite/sys_vars/t/pfs_events_waits_h_size_basic.test:6
select @@global.performance_schema_events_waits_history_size;
--#
-- source: suite/sys_vars/t/pfs_events_waits_h_size_basic.test:9
select @@session.performance_schema_events_waits_history_size;
--#
-- source: suite/sys_vars/t/pfs_events_waits_h_size_basic.test:11
show global variables like 'performance_schema_events_waits_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_waits_h_size_basic.test:13
show session variables like 'performance_schema_events_waits_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_waits_h_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_events_waits_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_waits_h_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_events_waits_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_waits_h_size_basic.test:31
set session performance_schema_events_waits_history_size=1;
--#
-- source: suite/sys_vars/t/pfs_events_waits_hl_size_basic.test:6
select @@global.performance_schema_events_waits_history_long_size;
--#
-- source: suite/sys_vars/t/pfs_events_waits_hl_size_basic.test:8
select @@session.performance_schema_events_waits_history_long_size;
--#
-- source: suite/sys_vars/t/pfs_events_waits_hl_size_basic.test:10
show global variables like 'performance_schema_events_waits_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_waits_hl_size_basic.test:12
show session variables like 'performance_schema_events_waits_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_waits_hl_size_basic.test:15
select * from performance_schema.global_variables
  where variable_name='performance_schema_events_waits_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_waits_hl_size_basic.test:18
select * from performance_schema.session_variables
 where variable_name='performance_schema_events_waits_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_waits_hl_size_basic.test:30
set session performance_schema_events_waits_history_long_size=1;
--#
-- source: suite/sys_vars/t/pfs_hosts_size_basic.test:6
select @@global.performance_schema_hosts_size;
--#
-- source: suite/sys_vars/t/pfs_hosts_size_basic.test:9
select @@session.performance_schema_hosts_size;
--#
-- source: suite/sys_vars/t/pfs_hosts_size_basic.test:11
show global variables like 'performance_schema_hosts_size';
--#
-- source: suite/sys_vars/t/pfs_hosts_size_basic.test:13
show session variables like 'performance_schema_hosts_size';
--#
-- source: suite/sys_vars/t/pfs_hosts_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_hosts_size';
--#
-- source: suite/sys_vars/t/pfs_hosts_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_hosts_size';
--#
-- source: suite/sys_vars/t/pfs_hosts_size_basic.test:31
set session performance_schema_hosts_size=1;
--#
-- source: suite/sys_vars/t/pfs_max_cond_classes_basic.test:6
select @@global.performance_schema_max_cond_classes;
--#
-- source: suite/sys_vars/t/pfs_max_cond_classes_basic.test:9
select @@session.performance_schema_max_cond_classes;
--#
-- source: suite/sys_vars/t/pfs_max_cond_classes_basic.test:11
show global variables like 'performance_schema_max_cond_classes';
--#
-- source: suite/sys_vars/t/pfs_max_cond_classes_basic.test:13
show session variables like 'performance_schema_max_cond_classes';
--#
-- source: suite/sys_vars/t/pfs_max_cond_classes_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_cond_classes';
--#
-- source: suite/sys_vars/t/pfs_max_cond_classes_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_cond_classes';
--#
-- source: suite/sys_vars/t/pfs_max_cond_classes_basic.test:31
set session performance_schema_max_cond_classes=1;
--#
-- source: suite/sys_vars/t/pfs_max_cond_instances_basic.test:6
select @@global.performance_schema_max_cond_instances;
--#
-- source: suite/sys_vars/t/pfs_max_cond_instances_basic.test:9
select @@session.performance_schema_max_cond_instances;
--#
-- source: suite/sys_vars/t/pfs_max_cond_instances_basic.test:11
show global variables like 'performance_schema_max_cond_instances';
--#
-- source: suite/sys_vars/t/pfs_max_cond_instances_basic.test:13
show session variables like 'performance_schema_max_cond_instances';
--#
-- source: suite/sys_vars/t/pfs_max_cond_instances_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_cond_instances';
--#
-- source: suite/sys_vars/t/pfs_max_cond_instances_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_cond_instances';
--#
-- source: suite/sys_vars/t/pfs_max_cond_instances_basic.test:31
set session performance_schema_max_cond_instances=1;
--#
-- source: suite/sys_vars/t/pfs_max_digest_length_basic.test:6
select @@global.performance_schema_max_digest_length;
--#
-- source: suite/sys_vars/t/pfs_max_digest_length_basic.test:9
select @@session.performance_schema_max_digest_length;
--#
-- source: suite/sys_vars/t/pfs_max_digest_length_basic.test:11
show global variables like 'performance_schema_max_digest_length';
--#
-- source: suite/sys_vars/t/pfs_max_digest_length_basic.test:13
show session variables like 'performance_schema_max_digest_length';
--#
-- source: suite/sys_vars/t/pfs_max_digest_length_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_digest_length';
--#
-- source: suite/sys_vars/t/pfs_max_digest_length_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_digest_length';
--#
-- source: suite/sys_vars/t/pfs_max_digest_length_basic.test:31
set session performance_schema_max_digest_length=1;
--#
-- source: suite/sys_vars/t/pfs_max_digest_sample_age_basic.test:6
SET @global_start_value = @@global.performance_schema_max_digest_sample_age;
--#
-- source: suite/sys_vars/t/pfs_max_digest_sample_age_basic.test:15
SELECT @@global.performance_schema_max_digest_sample_age;
--#
-- source: suite/sys_vars/t/pfs_max_digest_sample_age_basic.test:21
SET performance_schema_max_digest_sample_age = 1;
--#
-- source: suite/sys_vars/t/pfs_max_digest_sample_age_basic.test:22
SELECT @@performance_schema_max_digest_sample_age;
--#
-- source: suite/sys_vars/t/pfs_max_digest_sample_age_basic.test:25
SELECT local.performance_schema_max_digest_sample_age;
--#
-- source: suite/sys_vars/t/pfs_max_digest_sample_age_basic.test:70
SELECT @@global.performance_schema_max_digest_sample_age =
  VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='performance_schema_max_digest_sample_age';
--#
-- source: suite/sys_vars/t/pfs_max_digest_sample_age_basic.test:76
SELECT VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='performance_schema_max_digest_sample_age';
--#
-- source: suite/sys_vars/t/pfs_max_file_classes_basic.test:6
select @@global.performance_schema_max_file_classes;
--#
-- source: suite/sys_vars/t/pfs_max_file_classes_basic.test:9
select @@session.performance_schema_max_file_classes;
--#
-- source: suite/sys_vars/t/pfs_max_file_classes_basic.test:11
show global variables like 'performance_schema_max_file_classes';
--#
-- source: suite/sys_vars/t/pfs_max_file_classes_basic.test:13
show session variables like 'performance_schema_max_file_classes';
--#
-- source: suite/sys_vars/t/pfs_max_file_classes_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_file_classes';
--#
-- source: suite/sys_vars/t/pfs_max_file_classes_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_file_classes';
--#
-- source: suite/sys_vars/t/pfs_max_file_classes_basic.test:31
set session performance_schema_max_file_classes=1;
--#
-- source: suite/sys_vars/t/pfs_max_file_handles_basic.test:6
select @@global.performance_schema_max_file_handles;
--#
-- source: suite/sys_vars/t/pfs_max_file_handles_basic.test:9
select @@session.performance_schema_max_file_handles;
--#
-- source: suite/sys_vars/t/pfs_max_file_handles_basic.test:11
show global variables like 'performance_schema_max_file_handles';
--#
-- source: suite/sys_vars/t/pfs_max_file_handles_basic.test:13
show session variables like 'performance_schema_max_file_handles';
--#
-- source: suite/sys_vars/t/pfs_max_file_handles_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_file_handles';
--#
-- source: suite/sys_vars/t/pfs_max_file_handles_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_file_handles';
--#
-- source: suite/sys_vars/t/pfs_max_file_handles_basic.test:31
set session performance_schema_max_file_handles=1;
--#
-- source: suite/sys_vars/t/pfs_max_file_instances_basic.test:6
select @@global.performance_schema_max_file_instances;
--#
-- source: suite/sys_vars/t/pfs_max_file_instances_basic.test:9
select @@session.performance_schema_max_file_instances;
--#
-- source: suite/sys_vars/t/pfs_max_file_instances_basic.test:11
show global variables like 'performance_schema_max_file_instances';
--#
-- source: suite/sys_vars/t/pfs_max_file_instances_basic.test:13
show session variables like 'performance_schema_max_file_instances';
--#
-- source: suite/sys_vars/t/pfs_max_file_instances_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_file_instances';
--#
-- source: suite/sys_vars/t/pfs_max_file_instances_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_file_instances';
--#
-- source: suite/sys_vars/t/pfs_max_file_instances_basic.test:31
set session performance_schema_max_file_instances=1;
--#
-- source: suite/sys_vars/t/pfs_max_index_stat_basic.test:6
select @@global.performance_schema_max_index_stat;
--#
-- source: suite/sys_vars/t/pfs_max_index_stat_basic.test:9
select @@session.performance_schema_max_index_stat;
--#
-- source: suite/sys_vars/t/pfs_max_index_stat_basic.test:11
show global variables like 'performance_schema_max_index_stat';
--#
-- source: suite/sys_vars/t/pfs_max_index_stat_basic.test:13
show session variables like 'performance_schema_max_index_stat';
--#
-- source: suite/sys_vars/t/pfs_max_index_stat_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_index_stat';
--#
-- source: suite/sys_vars/t/pfs_max_index_stat_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_index_stat';
--#
-- source: suite/sys_vars/t/pfs_max_index_stat_basic.test:31
set session performance_schema_max_index_stat=1;
--#
-- source: suite/sys_vars/t/pfs_max_logger_classes_basic.test:7
select @@global.performance_schema_max_logger_classes;
--#
-- source: suite/sys_vars/t/pfs_max_logger_classes_basic.test:10
select @@session.performance_schema_max_logger_classes;
--#
-- source: suite/sys_vars/t/pfs_max_logger_classes_basic.test:12
show global variables like 'performance_schema_max_logger_classes';
--#
-- source: suite/sys_vars/t/pfs_max_logger_classes_basic.test:14
show session variables like 'performance_schema_max_logger_classes';
--#
-- source: suite/sys_vars/t/pfs_max_logger_classes_basic.test:17
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_logger_classes';
--#
-- source: suite/sys_vars/t/pfs_max_logger_classes_basic.test:20
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_logger_classes';
--#
-- source: suite/sys_vars/t/pfs_max_logger_classes_basic.test:32
set session performance_schema_max_logger_classes=1;
--#
-- source: suite/sys_vars/t/pfs_max_memory_classes_basic.test:6
select @@global.performance_schema_max_memory_classes;
--#
-- source: suite/sys_vars/t/pfs_max_memory_classes_basic.test:9
select @@session.performance_schema_max_memory_classes;
--#
-- source: suite/sys_vars/t/pfs_max_memory_classes_basic.test:11
show global variables like 'performance_schema_max_memory_classes';
--#
-- source: suite/sys_vars/t/pfs_max_memory_classes_basic.test:13
show session variables like 'performance_schema_max_memory_classes';
--#
-- source: suite/sys_vars/t/pfs_max_memory_classes_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_memory_classes';
--#
-- source: suite/sys_vars/t/pfs_max_memory_classes_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_memory_classes';
--#
-- source: suite/sys_vars/t/pfs_max_memory_classes_basic.test:31
set session performance_schema_max_memory_classes=1;
--#
-- source: suite/sys_vars/t/pfs_max_metadata_locks_basic.test:6
select @@global.performance_schema_max_metadata_locks;
--#
-- source: suite/sys_vars/t/pfs_max_metadata_locks_basic.test:9
select @@session.performance_schema_max_metadata_locks;
--#
-- source: suite/sys_vars/t/pfs_max_metadata_locks_basic.test:11
show global variables like 'performance_schema_max_metadata_locks';
--#
-- source: suite/sys_vars/t/pfs_max_metadata_locks_basic.test:13
show session variables like 'performance_schema_max_metadata_locks';
--#
-- source: suite/sys_vars/t/pfs_max_metadata_locks_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_metadata_locks';
--#
-- source: suite/sys_vars/t/pfs_max_metadata_locks_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_metadata_locks';
--#
-- source: suite/sys_vars/t/pfs_max_metadata_locks_basic.test:31
set session performance_schema_max_metadata_locks=1;
--#
-- source: suite/sys_vars/t/pfs_max_meter_classes_basic.test:7
select @@global.performance_schema_max_meter_classes;
--#
-- source: suite/sys_vars/t/pfs_max_meter_classes_basic.test:10
select @@session.performance_schema_max_meter_classes;
--#
-- source: suite/sys_vars/t/pfs_max_meter_classes_basic.test:12
show global variables like 'performance_schema_max_meter_classes';
--#
-- source: suite/sys_vars/t/pfs_max_meter_classes_basic.test:14
show session variables like 'performance_schema_max_meter_classes';
--#
-- source: suite/sys_vars/t/pfs_max_meter_classes_basic.test:17
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_meter_classes';
--#
-- source: suite/sys_vars/t/pfs_max_meter_classes_basic.test:20
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_meter_classes';
--#
-- source: suite/sys_vars/t/pfs_max_meter_classes_basic.test:32
set session performance_schema_max_meter_classes=1;
--#
-- source: suite/sys_vars/t/pfs_max_metric_classes_basic.test:7
select @@global.performance_schema_max_metric_classes;
--#
-- source: suite/sys_vars/t/pfs_max_metric_classes_basic.test:10
select @@session.performance_schema_max_metric_classes;
--#
-- source: suite/sys_vars/t/pfs_max_metric_classes_basic.test:12
show global variables like 'performance_schema_max_metric_classes';
--#
-- source: suite/sys_vars/t/pfs_max_metric_classes_basic.test:14
show session variables like 'performance_schema_max_metric_classes';
--#
-- source: suite/sys_vars/t/pfs_max_metric_classes_basic.test:17
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_metric_classes';
--#
-- source: suite/sys_vars/t/pfs_max_metric_classes_basic.test:20
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_metric_classes';
--#
-- source: suite/sys_vars/t/pfs_max_metric_classes_basic.test:32
set session performance_schema_max_metric_classes=1;
--#
-- source: suite/sys_vars/t/pfs_max_mutex_classes_basic.test:6
select @@global.performance_schema_max_mutex_classes;
--#
-- source: suite/sys_vars/t/pfs_max_mutex_classes_basic.test:9
select @@session.performance_schema_max_mutex_classes;
--#
-- source: suite/sys_vars/t/pfs_max_mutex_classes_basic.test:11
show global variables like 'performance_schema_max_mutex_classes';
--#
-- source: suite/sys_vars/t/pfs_max_mutex_classes_basic.test:13
show session variables like 'performance_schema_max_mutex_classes';
--#
-- source: suite/sys_vars/t/pfs_max_mutex_classes_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_mutex_classes';
--#
-- source: suite/sys_vars/t/pfs_max_mutex_classes_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_mutex_classes';
--#
-- source: suite/sys_vars/t/pfs_max_mutex_classes_basic.test:31
set session performance_schema_max_mutex_classes=1;
--#
-- source: suite/sys_vars/t/pfs_max_mutex_instances_basic.test:6
select @@global.performance_schema_max_mutex_instances;
--#
-- source: suite/sys_vars/t/pfs_max_mutex_instances_basic.test:9
select @@session.performance_schema_max_mutex_instances;
--#
-- source: suite/sys_vars/t/pfs_max_mutex_instances_basic.test:11
show global variables like 'performance_schema_max_mutex_instances';
--#
-- source: suite/sys_vars/t/pfs_max_mutex_instances_basic.test:13
show session variables like 'performance_schema_max_mutex_instances';
--#
-- source: suite/sys_vars/t/pfs_max_mutex_instances_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_mutex_instances';
--#
-- source: suite/sys_vars/t/pfs_max_mutex_instances_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_mutex_instances';
--#
-- source: suite/sys_vars/t/pfs_max_mutex_instances_basic.test:31
set session performance_schema_max_mutex_instances=1;
--#
-- source: suite/sys_vars/t/pfs_max_prepared_statements_instances_basic.test:6
select @@global.performance_schema_max_prepared_statements_instances;
--#
-- source: suite/sys_vars/t/pfs_max_prepared_statements_instances_basic.test:16
select @@session.performance_schema_max_prepared_statements_instances;
--#
-- source: suite/sys_vars/t/pfs_max_prepared_statements_instances_basic.test:18
show global variables like 'performance_schema_max_prepared_statements_instances';
--#
-- source: suite/sys_vars/t/pfs_max_prepared_statements_instances_basic.test:20
show session variables like 'performance_schema_max_prepared_statements_instances';
--#
-- source: suite/sys_vars/t/pfs_max_prepared_statements_instances_basic.test:23
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_prepared_statements_instances';
--#
-- source: suite/sys_vars/t/pfs_max_prepared_statements_instances_basic.test:26
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_prepared_statements_instances';
--#
-- source: suite/sys_vars/t/pfs_max_prepared_statements_instances_basic.test:38
set session performance_schema_max_prepared_statements_instances=1;
--#
-- source: suite/sys_vars/t/pfs_max_prepared_statements_instances_basic.test:45
SELECT @@GLOBAL.performance_schema_max_prepared_statements_instances = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='performance_schema_max_prepared_statements_instances';
--#
-- source: suite/sys_vars/t/pfs_max_prepared_statements_instances_basic.test:61
SELECT @@performance_schema_max_prepared_statements_instances = @@GLOBAL.performance_schema_max_prepared_statements_instances;
--#
-- source: suite/sys_vars/t/pfs_max_program_instances_basic.test:6
select @@global.performance_schema_max_program_instances;
--#
-- source: suite/sys_vars/t/pfs_max_program_instances_basic.test:16
select @@session.performance_schema_max_program_instances;
--#
-- source: suite/sys_vars/t/pfs_max_program_instances_basic.test:18
show global variables like 'performance_schema_max_program_instances';
--#
-- source: suite/sys_vars/t/pfs_max_program_instances_basic.test:20
show session variables like 'performance_schema_max_program_instances';
--#
-- source: suite/sys_vars/t/pfs_max_program_instances_basic.test:23
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_program_instances';
--#
-- source: suite/sys_vars/t/pfs_max_program_instances_basic.test:26
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_program_instances';
--#
-- source: suite/sys_vars/t/pfs_max_program_instances_basic.test:38
set session performance_schema_max_program_instances=1;
--#
-- source: suite/sys_vars/t/pfs_max_program_instances_basic.test:45
SELECT @@GLOBAL.performance_schema_max_program_instances = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='performance_schema_max_program_instances';
--#
-- source: suite/sys_vars/t/pfs_max_program_instances_basic.test:61
SELECT @@performance_schema_max_program_instances = @@GLOBAL.performance_schema_max_program_instances;
--#
-- source: suite/sys_vars/t/pfs_max_rwlock_classes_basic.test:6
select @@global.performance_schema_max_rwlock_classes;
--#
-- source: suite/sys_vars/t/pfs_max_rwlock_classes_basic.test:9
select @@session.performance_schema_max_rwlock_classes;
--#
-- source: suite/sys_vars/t/pfs_max_rwlock_classes_basic.test:11
show global variables like 'performance_schema_max_rwlock_classes';
--#
-- source: suite/sys_vars/t/pfs_max_rwlock_classes_basic.test:13
show session variables like 'performance_schema_max_rwlock_classes';
--#
-- source: suite/sys_vars/t/pfs_max_rwlock_classes_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_rwlock_classes';
--#
-- source: suite/sys_vars/t/pfs_max_rwlock_classes_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_rwlock_classes';
--#
-- source: suite/sys_vars/t/pfs_max_rwlock_classes_basic.test:31
set session performance_schema_max_rwlock_classes=1;
--#
-- source: suite/sys_vars/t/pfs_max_rwlock_instances_basic.test:6
select @@global.performance_schema_max_rwlock_instances;
--#
-- source: suite/sys_vars/t/pfs_max_rwlock_instances_basic.test:9
select @@session.performance_schema_max_rwlock_instances;
--#
-- source: suite/sys_vars/t/pfs_max_rwlock_instances_basic.test:11
show global variables like 'performance_schema_max_rwlock_instances';
--#
-- source: suite/sys_vars/t/pfs_max_rwlock_instances_basic.test:13
show session variables like 'performance_schema_max_rwlock_instances';
--#
-- source: suite/sys_vars/t/pfs_max_rwlock_instances_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_rwlock_instances';
--#
-- source: suite/sys_vars/t/pfs_max_rwlock_instances_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_rwlock_instances';
--#
-- source: suite/sys_vars/t/pfs_max_rwlock_instances_basic.test:31
set session performance_schema_max_rwlock_instances=1;
--#
-- source: suite/sys_vars/t/pfs_max_socket_classes_basic.test:6
select @@global.performance_schema_max_socket_classes;
--#
-- source: suite/sys_vars/t/pfs_max_socket_classes_basic.test:9
select @@session.performance_schema_max_socket_classes;
--#
-- source: suite/sys_vars/t/pfs_max_socket_classes_basic.test:11
show global variables like 'performance_schema_max_socket_classes';
--#
-- source: suite/sys_vars/t/pfs_max_socket_classes_basic.test:13
show session variables like 'performance_schema_max_socket_classes';
--#
-- source: suite/sys_vars/t/pfs_max_socket_classes_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_socket_classes';
--#
-- source: suite/sys_vars/t/pfs_max_socket_classes_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_socket_classes';
--#
-- source: suite/sys_vars/t/pfs_max_socket_classes_basic.test:31
set session performance_schema_max_socket_classes=1;
--#
-- source: suite/sys_vars/t/pfs_max_socket_instances_basic.test:6
select @@global.performance_schema_max_socket_instances;
--#
-- source: suite/sys_vars/t/pfs_max_socket_instances_basic.test:9
select @@session.performance_schema_max_socket_instances;
--#
-- source: suite/sys_vars/t/pfs_max_socket_instances_basic.test:11
show global variables like 'performance_schema_max_socket_instances';
--#
-- source: suite/sys_vars/t/pfs_max_socket_instances_basic.test:13
show session variables like 'performance_schema_max_socket_instances';
--#
-- source: suite/sys_vars/t/pfs_max_socket_instances_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_socket_instances';
--#
-- source: suite/sys_vars/t/pfs_max_socket_instances_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_socket_instances';
--#
-- source: suite/sys_vars/t/pfs_max_socket_instances_basic.test:31
set session performance_schema_max_socket_instances=1;
--#
-- source: suite/sys_vars/t/pfs_max_sql_text_length_basic.test:6
select @@global.performance_schema_max_sql_text_length;
--#
-- source: suite/sys_vars/t/pfs_max_sql_text_length_basic.test:9
select @@session.performance_schema_max_sql_text_length;
--#
-- source: suite/sys_vars/t/pfs_max_sql_text_length_basic.test:11
show global variables like 'performance_schema_max_sql_text_length';
--#
-- source: suite/sys_vars/t/pfs_max_sql_text_length_basic.test:13
show session variables like 'performance_schema_max_sql_text_length';
--#
-- source: suite/sys_vars/t/pfs_max_sql_text_length_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_sql_text_length';
--#
-- source: suite/sys_vars/t/pfs_max_sql_text_length_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_sql_text_length';
--#
-- source: suite/sys_vars/t/pfs_max_sql_text_length_basic.test:31
set session performance_schema_max_sql_text_length=1;
--#
-- source: suite/sys_vars/t/pfs_max_stage_classes_basic.test:6
select @@global.performance_schema_max_stage_classes;
--#
-- source: suite/sys_vars/t/pfs_max_stage_classes_basic.test:9
select @@session.performance_schema_max_stage_classes;
--#
-- source: suite/sys_vars/t/pfs_max_stage_classes_basic.test:11
show global variables like 'performance_schema_max_stage_classes';
--#
-- source: suite/sys_vars/t/pfs_max_stage_classes_basic.test:13
show session variables like 'performance_schema_max_stage_classes';
--#
-- source: suite/sys_vars/t/pfs_max_stage_classes_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_stage_classes';
--#
-- source: suite/sys_vars/t/pfs_max_stage_classes_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_stage_classes';
--#
-- source: suite/sys_vars/t/pfs_max_stage_classes_basic.test:31
set session performance_schema_max_stage_classes=1;
--#
-- source: suite/sys_vars/t/pfs_max_statement_classes_basic.test:6
select @@global.performance_schema_max_statement_classes;
--#
-- source: suite/sys_vars/t/pfs_max_statement_classes_basic.test:9
select @@session.performance_schema_max_statement_classes;
--#
-- source: suite/sys_vars/t/pfs_max_statement_classes_basic.test:11
show global variables like 'performance_schema_max_statement_classes';
--#
-- source: suite/sys_vars/t/pfs_max_statement_classes_basic.test:13
show session variables like 'performance_schema_max_statement_classes';
--#
-- source: suite/sys_vars/t/pfs_max_statement_classes_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_statement_classes';
--#
-- source: suite/sys_vars/t/pfs_max_statement_classes_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_statement_classes';
--#
-- source: suite/sys_vars/t/pfs_max_statement_classes_basic.test:31
set session performance_schema_max_statement_classes=1;
--#
-- source: suite/sys_vars/t/pfs_max_statement_stack_basic.test:5
select @@global.performance_schema_max_statement_stack;
--#
-- source: suite/sys_vars/t/pfs_max_statement_stack_basic.test:14
select @@session.performance_schema_max_statement_stack;
--#
-- source: suite/sys_vars/t/pfs_max_statement_stack_basic.test:16
show global variables like 'performance_schema_max_statement_stack';
--#
-- source: suite/sys_vars/t/pfs_max_statement_stack_basic.test:18
show session variables like 'performance_schema_max_statement_stack';
--#
-- source: suite/sys_vars/t/pfs_max_statement_stack_basic.test:21
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_statement_stack';
--#
-- source: suite/sys_vars/t/pfs_max_statement_stack_basic.test:24
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_statement_stack';
--#
-- source: suite/sys_vars/t/pfs_max_statement_stack_basic.test:36
set session performance_schema_max_statement_stack=1;
--#
-- source: suite/sys_vars/t/pfs_max_statement_stack_basic.test:43
SELECT @@GLOBAL.performance_schema_max_statement_stack = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='performance_schema_max_statement_stack';
--#
-- source: suite/sys_vars/t/pfs_max_statement_stack_basic.test:59
SELECT @@performance_schema_max_statement_stack = @@GLOBAL.performance_schema_max_statement_stack;
--#
-- source: suite/sys_vars/t/pfs_max_table_handles_basic.test:6
select @@global.performance_schema_max_table_handles;
--#
-- source: suite/sys_vars/t/pfs_max_table_handles_basic.test:9
select @@session.performance_schema_max_table_handles;
--#
-- source: suite/sys_vars/t/pfs_max_table_handles_basic.test:11
show global variables like 'performance_schema_max_table_handles';
--#
-- source: suite/sys_vars/t/pfs_max_table_handles_basic.test:13
show session variables like 'performance_schema_max_table_handles';
--#
-- source: suite/sys_vars/t/pfs_max_table_handles_basic.test:15
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_table_handles';
--#
-- source: suite/sys_vars/t/pfs_max_table_handles_basic.test:18
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_table_handles';
--#
-- source: suite/sys_vars/t/pfs_max_table_handles_basic.test:29
set session performance_schema_max_table_handles=1;
--#
-- source: suite/sys_vars/t/pfs_max_table_instances_basic.test:6
select @@global.performance_schema_max_table_instances;
--#
-- source: suite/sys_vars/t/pfs_max_table_instances_basic.test:9
select @@session.performance_schema_max_table_instances;
--#
-- source: suite/sys_vars/t/pfs_max_table_instances_basic.test:11
show global variables like 'performance_schema_max_table_instances';
--#
-- source: suite/sys_vars/t/pfs_max_table_instances_basic.test:13
show session variables like 'performance_schema_max_table_instances';
--#
-- source: suite/sys_vars/t/pfs_max_table_instances_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_table_instances';
--#
-- source: suite/sys_vars/t/pfs_max_table_instances_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_table_instances';
--#
-- source: suite/sys_vars/t/pfs_max_table_instances_basic.test:31
set session performance_schema_max_table_instances=1;
--#
-- source: suite/sys_vars/t/pfs_max_table_lock_stat_basic.test:6
select @@global.performance_schema_max_table_lock_stat;
--#
-- source: suite/sys_vars/t/pfs_max_table_lock_stat_basic.test:9
select @@session.performance_schema_max_table_lock_stat;
--#
-- source: suite/sys_vars/t/pfs_max_table_lock_stat_basic.test:11
show global variables like 'performance_schema_max_table_lock_stat';
--#
-- source: suite/sys_vars/t/pfs_max_table_lock_stat_basic.test:13
show session variables like 'performance_schema_max_table_lock_stat';
--#
-- source: suite/sys_vars/t/pfs_max_table_lock_stat_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_table_lock_stat';
--#
-- source: suite/sys_vars/t/pfs_max_table_lock_stat_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_table_lock_stat';
--#
-- source: suite/sys_vars/t/pfs_max_table_lock_stat_basic.test:31
set session performance_schema_max_table_lock_stat=1;
--#
-- source: suite/sys_vars/t/pfs_max_thread_classes_basic.test:6
select @@global.performance_schema_max_thread_classes;
--#
-- source: suite/sys_vars/t/pfs_max_thread_classes_basic.test:9
select @@session.performance_schema_max_thread_classes;
--#
-- source: suite/sys_vars/t/pfs_max_thread_classes_basic.test:13
show session variables like 'performance_schema_max_thread_classes';
--#
-- source: suite/sys_vars/t/pfs_max_thread_classes_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_thread_classes';
--#
-- source: suite/sys_vars/t/pfs_max_thread_classes_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_thread_classes';
--#
-- source: suite/sys_vars/t/pfs_max_thread_classes_basic.test:31
set session performance_schema_max_thread_classes=1;
--#
-- source: suite/sys_vars/t/pfs_max_thread_instances_basic.test:6
select @@global.performance_schema_max_thread_instances;
--#
-- source: suite/sys_vars/t/pfs_max_thread_instances_basic.test:9
select @@session.performance_schema_max_thread_instances;
--#
-- source: suite/sys_vars/t/pfs_max_thread_instances_basic.test:13
show session variables like 'performance_schema_max_thread_instances';
--#
-- source: suite/sys_vars/t/pfs_max_thread_instances_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_thread_instances';
--#
-- source: suite/sys_vars/t/pfs_max_thread_instances_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_thread_instances';
--#
-- source: suite/sys_vars/t/pfs_max_thread_instances_basic.test:31
set session performance_schema_max_thread_instances=1;
--#
-- source: suite/sys_vars/t/pfs_session_connect_attrs_size_basic.test:6
select @@global.performance_schema_session_connect_attrs_size;
--#
-- source: suite/sys_vars/t/pfs_session_connect_attrs_size_basic.test:9
select @@session.performance_schema_session_connect_attrs_size;
--#
-- source: suite/sys_vars/t/pfs_session_connect_attrs_size_basic.test:11
show global variables like 'performance_schema_session_connect_attrs_size';
--#
-- source: suite/sys_vars/t/pfs_session_connect_attrs_size_basic.test:13
show session variables like 'performance_schema_session_connect_attrs_size';
--#
-- source: suite/sys_vars/t/pfs_session_connect_attrs_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_session_connect_attrs_size';
--#
-- source: suite/sys_vars/t/pfs_session_connect_attrs_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_session_connect_attrs_size';
--#
-- source: suite/sys_vars/t/pfs_session_connect_attrs_size_basic.test:31
set session performance_schema_session_connect_attrs_size=1;
--#
-- source: suite/sys_vars/t/pfs_setup_actors_size_basic.test:6
select @@global.performance_schema_setup_actors_size;
--#
-- source: suite/sys_vars/t/pfs_setup_actors_size_basic.test:9
select @@session.performance_schema_setup_actors_size;
--#
-- source: suite/sys_vars/t/pfs_setup_actors_size_basic.test:11
show global variables like 'performance_schema_setup_actors_size';
--#
-- source: suite/sys_vars/t/pfs_setup_actors_size_basic.test:13
show session variables like 'performance_schema_setup_actors_size';
--#
-- source: suite/sys_vars/t/pfs_setup_actors_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_setup_actors_size';
--#
-- source: suite/sys_vars/t/pfs_setup_actors_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_setup_actors_size';
--#
-- source: suite/sys_vars/t/pfs_setup_actors_size_basic.test:31
set session performance_schema_setup_actors_size=1;
--#
-- source: suite/sys_vars/t/pfs_setup_objects_size_basic.test:6
select @@global.performance_schema_setup_objects_size;
--#
-- source: suite/sys_vars/t/pfs_setup_objects_size_basic.test:9
select @@session.performance_schema_setup_objects_size;
--#
-- source: suite/sys_vars/t/pfs_setup_objects_size_basic.test:11
show global variables like 'performance_schema_setup_objects_size';
--#
-- source: suite/sys_vars/t/pfs_setup_objects_size_basic.test:13
show session variables like 'performance_schema_setup_objects_size';
--#
-- source: suite/sys_vars/t/pfs_setup_objects_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_setup_objects_size';
--#
-- source: suite/sys_vars/t/pfs_setup_objects_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_setup_objects_size';
--#
-- source: suite/sys_vars/t/pfs_setup_objects_size_basic.test:31
set session performance_schema_setup_objects_size=1;
--#
-- source: suite/sys_vars/t/pfs_show_processlist_basic.test:5
select @@global.performance_schema_show_processlist into @save;
--#
-- source: suite/sys_vars/t/pfs_show_processlist_basic.test:9
select @@session.performance_schema_show_processlist;
--#
-- source: suite/sys_vars/t/pfs_show_processlist_basic.test:11
show global variables like 'performance_schema_show_processlist';
--#
-- source: suite/sys_vars/t/pfs_show_processlist_basic.test:13
show session variables like 'performance_schema_show_processlist';
--#
-- source: suite/sys_vars/t/pfs_show_processlist_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_show_processlist';
--#
-- source: suite/sys_vars/t/pfs_show_processlist_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_show_processlist';
--#
-- source: suite/sys_vars/t/pfs_users_size_basic.test:6
select @@global.performance_schema_users_size;
--#
-- source: suite/sys_vars/t/pfs_users_size_basic.test:9
select @@session.performance_schema_users_size;
--#
-- source: suite/sys_vars/t/pfs_users_size_basic.test:11
show global variables like 'performance_schema_users_size';
--#
-- source: suite/sys_vars/t/pfs_users_size_basic.test:13
show session variables like 'performance_schema_users_size';
--#
-- source: suite/sys_vars/t/pfs_users_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_users_size';
--#
-- source: suite/sys_vars/t/pfs_users_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_users_size';
--#
-- source: suite/sys_vars/t/pfs_users_size_basic.test:31
set session performance_schema_users_size=1;
--#
-- source: suite/sys_vars/t/pid_file_basic.test:5
select @@global.pid_file;
--#
-- source: suite/sys_vars/t/pid_file_basic.test:7
select @@session.pid_file;
--#
-- source: suite/sys_vars/t/pid_file_basic.test:9
show global variables like 'pid_file';
--#
-- source: suite/sys_vars/t/pid_file_basic.test:11
show session variables like 'pid_file';
--#
-- source: suite/sys_vars/t/pid_file_basic.test:14
select * from performance_schema.global_variables where variable_name='pid_file';
--#
-- source: suite/sys_vars/t/pid_file_basic.test:16
select * from performance_schema.session_variables where variable_name='pid_file';
--#
-- source: suite/sys_vars/t/pid_file_basic.test:25
set session pid_file=1;
--#
-- source: suite/sys_vars/t/plugin_dir_basic.test:10
select @@global.plugin_dir;
--#
-- source: suite/sys_vars/t/plugin_dir_basic.test:12
select @@session.plugin_dir;
--#
-- source: suite/sys_vars/t/plugin_dir_basic.test:14
show global variables like 'plugin_dir';
--#
-- source: suite/sys_vars/t/plugin_dir_basic.test:16
show session variables like 'plugin_dir';
--#
-- source: suite/sys_vars/t/plugin_dir_basic.test:19
select * from performance_schema.global_variables where variable_name='plugin_dir';
--#
-- source: suite/sys_vars/t/plugin_dir_basic.test:21
select * from performance_schema.session_variables where variable_name='plugin_dir';
--#
-- source: suite/sys_vars/t/plugin_dir_basic.test:30
set session plugin_dir=1;
--#
-- source: suite/sys_vars/t/port_basic.test:5
select @@global.port;
--#
-- source: suite/sys_vars/t/port_basic.test:7
select @@session.port;
--#
-- source: suite/sys_vars/t/port_basic.test:9
show global variables like 'port';
--#
-- source: suite/sys_vars/t/port_basic.test:11
show session variables like 'port';
--#
-- source: suite/sys_vars/t/port_basic.test:14
select * from performance_schema.global_variables where variable_name='port';
--#
-- source: suite/sys_vars/t/port_basic.test:16
select * from performance_schema.session_variables where variable_name='port';
--#
-- source: suite/sys_vars/t/port_basic.test:25
set session port=1;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:38
SET @start_global_value = @@global.preload_buffer_size;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:40
SET @start_session_value = @@session.preload_buffer_size;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:51
SELECT @@global.preload_buffer_size;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:53
SET @@session.preload_buffer_size = 20000;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:54
SET @@session.preload_buffer_size = DEFAULT;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:55
SELECT @@session.preload_buffer_size;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:64
SELECT @@global.preload_buffer_size = 32768;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:67
SELECT @@session.preload_buffer_size = 32768;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:91
SET @@session.preload_buffer_size = 1024;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:93
SET @@session.preload_buffer_size = 1025;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:95
SET @@session.preload_buffer_size = 1073741824;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:97
SET @@session.preload_buffer_size = 1073741823;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:99
SET @@session.preload_buffer_size = 655536;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:122
SET @@session.preload_buffer_size = 64;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:124
SET @@session.preload_buffer_size = -2;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:127
SET @@session.preload_buffer_size = 65530.34;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:128
SET @@session.preload_buffer_size = 1023;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:130
SET @@session.preload_buffer_size = 1073741825;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:134
SET @@session.preload_buffer_size = test;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:144
SELECT @@global.preload_buffer_size = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='preload_buffer_size';
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:156
SELECT @@session.preload_buffer_size = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='preload_buffer_size';
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:179
SELECT @@preload_buffer_size = @@global.preload_buffer_size;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:187
SET @@preload_buffer_size = 5000;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:188
SELECT @@preload_buffer_size = @@local.preload_buffer_size;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:189
SELECT @@local.preload_buffer_size = @@session.preload_buffer_size;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:197
SET preload_buffer_size = 1024;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:198
SELECT @@preload_buffer_size;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:200
SELECT local.preload_buffer_size;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:202
SELECT session.preload_buffer_size;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:204
SELECT preload_buffer_size = @@session.preload_buffer_size;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:216
SET @@session.preload_buffer_size = 2048;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:236
SET @@session.preload_buffer_size = @start_session_value;
--#
-- source: suite/sys_vars/t/print_identified_with_as_hex_basic.test:5
SELECT @@GLOBAL.print_identified_with_as_hex, @@SESSION.print_identified_with_as_hex;
--#
-- source: suite/sys_vars/t/print_identified_with_as_hex_basic.test:8
SET SESSION print_identified_with_as_hex=1;
--#
-- source: suite/sys_vars/t/print_identified_with_as_hex_basic.test:17
SET SESSION print_identified_with_as_hex=0;
--#
-- source: suite/sys_vars/t/profiling_basic.test:8
SET @start_global_value = @@global.profiling;
--#
-- source: suite/sys_vars/t/profiling_basic.test:15
select @@session.profiling;
--#
-- source: suite/sys_vars/t/profiling_basic.test:16
show global variables like 'profiling';
--#
-- source: suite/sys_vars/t/profiling_basic.test:17
show session variables like 'profiling';
--#
-- source: suite/sys_vars/t/profiling_basic.test:19
select * from performance_schema.global_variables where variable_name='profiling';
--#
-- source: suite/sys_vars/t/profiling_basic.test:20
select * from performance_schema.session_variables where variable_name='profiling';
--#
-- source: suite/sys_vars/t/profiling_basic.test:27
set session profiling=ON;
--#
-- source: suite/sys_vars/t/profiling_basic.test:37
set session profiling=OFF;
--#
-- source: suite/sys_vars/t/profiling_basic.test:58
SELECT @@global.profiling;
--#
-- source: suite/sys_vars/t/profiling_h_size_basic.test:8
SET @start_global_value = @@global.profiling_history_size;
--#
-- source: suite/sys_vars/t/profiling_h_size_basic.test:15
select @@session.profiling_history_size;
--#
-- source: suite/sys_vars/t/profiling_h_size_basic.test:16
show global variables like 'profiling_history_size';
--#
-- source: suite/sys_vars/t/profiling_h_size_basic.test:17
show session variables like 'profiling_history_size';
--#
-- source: suite/sys_vars/t/profiling_h_size_basic.test:19
select * from performance_schema.global_variables where variable_name='profiling_history_size';
--#
-- source: suite/sys_vars/t/profiling_h_size_basic.test:20
select * from performance_schema.session_variables where variable_name='profiling_history_size';
--#
-- source: suite/sys_vars/t/profiling_h_size_basic.test:27
set session profiling_history_size=20;
--#
-- source: suite/sys_vars/t/profiling_h_size_basic.test:50
set session profiling_history_size=0;
--#
-- source: suite/sys_vars/t/profiling_h_size_basic.test:51
select @@profiling_history_size;
--#
-- source: suite/sys_vars/t/profiling_h_size_basic.test:52
set session profiling_history_size=101;
--#
-- source: suite/sys_vars/t/profiling_h_size_basic.test:56
SELECT @@global.profiling_history_size;
--#
-- source: suite/sys_vars/t/protocol_compression_algorithms_basic.test:30
SELECT @@local.protocol_compression_algorithms;
--#
-- source: suite/sys_vars/t/protocol_compression_algorithms_basic.test:32
SELECT @@session.protocol_compression_algorithms;
--#
-- source: suite/sys_vars/t/protocol_version_basic.test:4
select @@global.protocol_version;
--#
-- source: suite/sys_vars/t/protocol_version_basic.test:6
select @@session.protocol_version;
--#
-- source: suite/sys_vars/t/protocol_version_basic.test:7
show global variables like 'protocol_version';
--#
-- source: suite/sys_vars/t/protocol_version_basic.test:8
show session variables like 'protocol_version';
--#
-- source: suite/sys_vars/t/protocol_version_basic.test:10
select * from performance_schema.global_variables where variable_name='protocol_version';
--#
-- source: suite/sys_vars/t/protocol_version_basic.test:11
select * from performance_schema.session_variables where variable_name='protocol_version';
--#
-- source: suite/sys_vars/t/protocol_version_basic.test:20
set session protocol_version=1;
--#
-- source: suite/sys_vars/t/proxy_user_basic.test:1
SELECT @@SESSION.PROXY_USER FROM DUAL;
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:41
SET @session_start_value = @@session.pseudo_replica_mode;
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:49
SET @@session.pseudo_replica_mode = 0;
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:50
SET @@session.pseudo_replica_mode = DEFAULT;
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:53
SET @@session.pseudo_replica_mode = 1;
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:58
SET @@session.pseudo_slave_mode = DEFAULT;
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:68
SELECT @@pseudo_replica_mode;
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:71
SELECT session.pseudo_replica_mode;
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:74
SELECT local.pseudo_replica_mode;
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:76
SET session pseudo_replica_mode = 0;
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:97
SET @@session.pseudo_replica_mode = -1;
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:99
SET @@session.pseudo_replica_mode = 2;
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:101
SET @@session.pseudo_replica_mode = "T";
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:103
SET @@session.pseudo_replica_mode = "Y";
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:109
SET @@session.pseudo_replica_mode = OF;
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:115
SET @@session.pseudo_replica_mode = NO;
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:126
SELECT @@global.pseudo_replica_mode;
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:134
SELECT count(VARIABLE_VALUE) FROM performance_schema.session_variables WHERE VARIABLE_NAME='pseudo_replica_mode';
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:143
SELECT IF(@@session.pseudo_replica_mode, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='pseudo_replica_mode';
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:149
SELECT VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='pseudo_replica_mode';
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:159
SET @@session.pseudo_replica_mode = OFF;
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:161
SET @@session.pseudo_replica_mode = ON;
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:169
SET @@session.pseudo_replica_mode = TRUE;
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:171
SET @@session.pseudo_replica_mode = FALSE;
--#
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:210
SET @@session.pseudo_replica_mode = @session_start_value;
--#
-- source: suite/sys_vars/t/pseudo_thread_id_basic.test:10
select @@global.pseudo_thread_id;
--#
-- source: suite/sys_vars/t/pseudo_thread_id_basic.test:13
select @@session.pseudo_thread_id between 1 and 10000;
--#
-- source: suite/sys_vars/t/pseudo_thread_id_basic.test:16
show global variables like 'pseudo_thread_id';
--#
-- source: suite/sys_vars/t/pseudo_thread_id_basic.test:20
show session variables like 'pseudo_thread_id';
--#
-- source: suite/sys_vars/t/pseudo_thread_id_basic.test:25
select * from performance_schema.global_variables where variable_name='pseudo_thread_id';
--#
-- source: suite/sys_vars/t/pseudo_thread_id_basic.test:30
select @@session.pseudo_thread_id = variable_value from performance_schema.session_variables where variable_name='pseudo_thread_id';
--#
-- source: suite/sys_vars/t/pseudo_thread_id_basic.test:36
set session pseudo_thread_id=42;
--#
-- source: suite/sys_vars/t/pseudo_thread_id_basic.test:37
select @@session.pseudo_thread_id;
--#
-- source: suite/sys_vars/t/pseudo_thread_id_basic.test:40
select variable_value from performance_schema.session_variables where variable_name='pseudo_thread_id';
--#
-- source: suite/sys_vars/t/pseudo_thread_id_basic.test:49
set session pseudo_thread_id=1.1;
--#
-- source: suite/sys_vars/t/pseudo_thread_id_basic.test:51
set session pseudo_thread_id=1e1;
--#
-- source: suite/sys_vars/t/pseudo_thread_id_basic.test:53
set session pseudo_thread_id="foo";
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:37
SET @start_global_value = @@global.query_alloc_block_size;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:39
SET @start_session_value = @@session.query_alloc_block_size;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:50
SELECT @@global.query_alloc_block_size;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:52
SET @@session.query_alloc_block_size = 20000;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:53
SET @@session.query_alloc_block_size = DEFAULT;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:54
SELECT @@session.query_alloc_block_size;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:63
SELECT @@global.query_alloc_block_size = 8192;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:66
SELECT @@session.query_alloc_block_size = 8192;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:90
SET @@session.query_alloc_block_size = 1024;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:92
SET @@session.query_alloc_block_size = 1025;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:98
SET @@session.query_alloc_block_size = 655536;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:121
SET @@session.query_alloc_block_size = 64;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:123
SET @@session.query_alloc_block_size = -2;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:126
SET @@session.query_alloc_block_size = 65530.34;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:127
SET @@session.query_alloc_block_size = 1023;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:133
SET @@session.query_alloc_block_size = test;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:145
SET @@session.query_alloc_block_size = 12;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:148
SELECT @@global.query_alloc_block_size = 
VARIABLE_VALUE FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='query_alloc_block_size';
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:160
SELECT @@session.query_alloc_block_size = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='query_alloc_block_size';
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:183
SELECT @@query_alloc_block_size = @@global.query_alloc_block_size;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:191
SET @@query_alloc_block_size = 5000;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:192
SELECT @@query_alloc_block_size = @@local.query_alloc_block_size;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:193
SELECT @@local.query_alloc_block_size = @@session.query_alloc_block_size;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:201
SET query_alloc_block_size = 1024;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:202
SELECT @@query_alloc_block_size;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:204
SELECT local.query_alloc_block_size;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:206
SELECT session.query_alloc_block_size;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:208
SELECT query_alloc_block_size = @@session.query_alloc_block_size;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:217
SET @@session.query_alloc_block_size = @start_session_value;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:37
SET @start_global_value = @@global.query_prealloc_size ;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:39
SET @start_session_value = @@session.query_prealloc_size ;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:50
SELECT @@global.query_prealloc_size  ;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:52
SET @@session.query_prealloc_size   = 200;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:53
SET @@session.query_prealloc_size   = DEFAULT;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:54
SELECT @@session.query_prealloc_size  ;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:63
SELECT @@global.query_prealloc_size   = 8192;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:66
SELECT @@session.query_prealloc_size   = 8192;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:85
SET @@session.query_prealloc_size   = 8192;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:88
SET @@session.query_prealloc_size   = 655345;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:120
SET @@session.query_prealloc_size   = 0;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:123
SET @@session.query_prealloc_size   = -2;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:127
SET @@session.query_prealloc_size   = 65530.34;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:130
SET @@session.query_prealloc_size   = test;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:133
SET @@session.query_prealloc_size   = "test";
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:136
SET @@session.query_prealloc_size   = " ";
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:145
SELECT @@global.query_prealloc_size   = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='query_prealloc_size';
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:156
SELECT @@session.query_prealloc_size   = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='query_prealloc_size';
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:180
SELECT @@query_prealloc_size   = @@global.query_prealloc_size  ;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:189
SET @@query_prealloc_size   = 100;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:190
SELECT @@query_prealloc_size   = @@local.query_prealloc_size  ;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:191
SELECT @@local.query_prealloc_size   = @@session.query_prealloc_size  ;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:199
SET query_prealloc_size   = 1;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:200
SELECT @@query_prealloc_size  ;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:203
SELECT local.query_prealloc_size  ;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:206
SELECT session.query_prealloc_size  ;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:209
SELECT query_prealloc_size   = @@session.query_prealloc_size  ;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:218
SET @@session.query_prealloc_size   = @start_session_value;
--#
-- source: suite/sys_vars/t/query_prealloc_size_func.test:38
SET @start_value = @@global.query_prealloc_size;
--#
-- source: suite/sys_vars/t/query_prealloc_size_func.test:40
CREATE TABLE t1 (id INT AUTO_INCREMENT PRIMARY KEY, val TEXT(200));
--#
-- source: suite/sys_vars/t/query_prealloc_size_func.test:42
INSERT INTO t1 VALUES(NULL,'a');
--#
-- source: suite/sys_vars/t/query_prealloc_size_func.test:43
INSERT INTO t1 VALUES(NULL,'b');
--#
-- source: suite/sys_vars/t/query_prealloc_size_func.test:44
INSERT INTO t1 VALUES(NULL,'c');
--#
-- source: suite/sys_vars/t/query_prealloc_size_func.test:45
INSERT INTO t1 VALUES(NULL,'d');
--#
-- source: suite/sys_vars/t/query_prealloc_size_func.test:47
SELECT * FROM t1 ORDER BY val;
--#
-- source: suite/sys_vars/t/query_prealloc_size_func.test:49
SET SESSION query_prealloc_size = 8192;
--#
-- source: suite/sys_vars/t/query_prealloc_size_func.test:62
SELECT @@SESSION.query_prealloc_size;
--#
-- source: suite/sys_vars/t/query_prealloc_size_func.test:64
SET SESSION query_prealloc_size = 16384;
--#
-- source: suite/sys_vars/t/query_prealloc_size_func.test:82
SELECT @@GLOBAL.query_prealloc_size;
--#
-- source: suite/sys_vars/t/rand_seed1_basic.test:8
select @@global.rand_seed1;
--#
-- source: suite/sys_vars/t/rand_seed1_basic.test:9
select @@session.rand_seed1;
--#
-- source: suite/sys_vars/t/rand_seed1_basic.test:10
show global variables like 'rand_seed1';
--#
-- source: suite/sys_vars/t/rand_seed1_basic.test:11
show session variables like 'rand_seed1';
--#
-- source: suite/sys_vars/t/rand_seed1_basic.test:13
select * from performance_schema.global_variables where variable_name='rand_seed1';
--#
-- source: suite/sys_vars/t/rand_seed1_basic.test:14
select * from performance_schema.session_variables where variable_name='rand_seed1';
--#
-- source: suite/sys_vars/t/rand_seed1_basic.test:20
set session rand_seed1=1;
--#
-- source: suite/sys_vars/t/rand_seed1_basic.test:33
set session rand_seed1=1.1;
--#
-- source: suite/sys_vars/t/rand_seed1_basic.test:35
set session rand_seed1=1e1;
--#
-- source: suite/sys_vars/t/rand_seed1_basic.test:37
set session rand_seed1="foo";
--#
-- source: suite/sys_vars/t/rand_seed2_basic.test:9
select @@global.rand_seed2;
--#
-- source: suite/sys_vars/t/rand_seed2_basic.test:10
select @@session.rand_seed2;
--#
-- source: suite/sys_vars/t/rand_seed2_basic.test:11
show global variables like 'rand_seed2';
--#
-- source: suite/sys_vars/t/rand_seed2_basic.test:12
show session variables like 'rand_seed2';
--#
-- source: suite/sys_vars/t/rand_seed2_basic.test:14
select * from performance_schema.global_variables where variable_name='rand_seed2';
--#
-- source: suite/sys_vars/t/rand_seed2_basic.test:15
select * from performance_schema.session_variables where variable_name='rand_seed2';
--#
-- source: suite/sys_vars/t/rand_seed2_basic.test:21
set session rand_seed2=1;
--#
-- source: suite/sys_vars/t/rand_seed2_basic.test:34
set session rand_seed2=1.1;
--#
-- source: suite/sys_vars/t/rand_seed2_basic.test:36
set session rand_seed2=1e1;
--#
-- source: suite/sys_vars/t/rand_seed2_basic.test:38
set session rand_seed2="foo";
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:37
SET @start_global_value = @@global.range_alloc_block_size;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:39
SET @start_session_value = @@session.range_alloc_block_size;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:50
SELECT @@global.range_alloc_block_size;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:52
SET @@session.range_alloc_block_size = 200;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:53
SET @@session.range_alloc_block_size = DEFAULT;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:54
SELECT @@session.range_alloc_block_size;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:63
SELECT @@global.range_alloc_block_size = 2048;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:66
SELECT @@session.range_alloc_block_size = 2048;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:87
SET @@session.range_alloc_block_size = 2048;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:89
SET @@session.range_alloc_block_size = 4294967295;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:91
SET @@session.range_alloc_block_size = 4294967294;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:113
SET @@session.range_alloc_block_size = 0;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:115
SET @@session.range_alloc_block_size = -2;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:118
SET @@session.range_alloc_block_size = 65530.34;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:119
SET @@session.range_alloc_block_size = 4294967296;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:123
SET @@session.range_alloc_block_size = test;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:133
SELECT @@global.range_alloc_block_size = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='range_alloc_block_size';
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:144
SELECT @@session.range_alloc_block_size = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='range_alloc_block_size';
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:167
SELECT @@range_alloc_block_size = @@global.range_alloc_block_size;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:175
SET @@range_alloc_block_size = 100;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:176
SELECT @@range_alloc_block_size = @@local.range_alloc_block_size;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:177
SELECT @@local.range_alloc_block_size = @@session.range_alloc_block_size;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:185
SET range_alloc_block_size = 1;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:186
SELECT @@range_alloc_block_size;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:188
SELECT local.range_alloc_block_size;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:190
SELECT session.range_alloc_block_size;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:192
SELECT range_alloc_block_size = @@session.range_alloc_block_size;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:201
SET @@session.range_alloc_block_size = @start_session_value;
--#
-- source: suite/sys_vars/t/range_optimizer_max_mem_size_basic.test:9
SET @@session.range_optimizer_max_mem_size = DEFAULT;
--#
-- source: suite/sys_vars/t/range_optimizer_max_mem_size_basic.test:10
SELECT @@session.range_optimizer_max_mem_size;
--#
-- source: suite/sys_vars/t/range_optimizer_max_mem_size_basic.test:15
SET @@session.range_optimizer_max_mem_size = 4000;
--#
-- source: suite/sys_vars/t/range_optimizer_max_mem_size_basic.test:20
SET session range_optimizer_max_mem_size = 20000;
--#
-- source: suite/sys_vars/t/range_optimizer_max_mem_size_basic.test:26
SET @@session.range_optimizer_max_mem_size= 'NOT_CHAR_TYPE';
--#
-- source: suite/sys_vars/t/range_optimizer_max_mem_size_basic.test:28
SET @@session.range_optimizer_max_mem_size = -10;
--#
-- source: suite/sys_vars/t/range_optimizer_max_mem_size_basic.test:31
SET @@session.range_optimizer_max_mem_size = 0.5;
--#
-- source: suite/sys_vars/t/range_optimizer_max_mem_size_basic.test:37
SELECT * FROM performance_schema.session_variables
WHERE VARIABLE_NAME='range_optimizer_max_mem_size';
--#
-- source: suite/sys_vars/t/range_optimizer_max_mem_size_basic.test:43
SET @@session.range_optimizer_max_mem_size = TRUE;
--#
-- source: suite/sys_vars/t/range_optimizer_max_mem_size_basic.test:46
SET @@session.range_optimizer_max_mem_size = FALSE;
--#
-- source: suite/sys_vars/t/rbr_exec_mode_basic.test:6
set @saved_session_rbr_exec_mode = @@session.rbr_exec_mode;
--#
-- source: suite/sys_vars/t/rbr_exec_mode_basic.test:11
SELECT @@global.rbr_exec_mode;
--#
-- source: suite/sys_vars/t/rbr_exec_mode_basic.test:22
SELECT @@session.rbr_exec_mode;
--#
-- source: suite/sys_vars/t/rbr_exec_mode_basic.test:24
SET session rbr_exec_mode=DEFAULT;
--#
-- source: suite/sys_vars/t/rbr_exec_mode_basic.test:27
SET session rbr_exec_mode='IDEMPOTENT';
--#
-- source: suite/sys_vars/t/rbr_exec_mode_basic.test:30
SET session rbr_exec_mode='STRICT';
--#
-- source: suite/sys_vars/t/rbr_exec_mode_basic.test:36
SET session rbr_exec_mode='STIRCT';
--#
-- source: suite/sys_vars/t/rbr_exec_mode_basic.test:40
SET session rbr_exec_mode='';
--#
-- source: suite/sys_vars/t/rbr_exec_mode_basic.test:44
SET session rbr_exec_mode='1';
--#
-- source: suite/sys_vars/t/rbr_exec_mode_basic.test:48
SET session rbr_exec_mode=NULL;
--#
-- source: suite/sys_vars/t/rbr_exec_mode_basic.test:51
set session rbr_exec_mode = @saved_session_rbr_exec_mode;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:37
SET @start_global_value = @@global.read_buffer_size;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:39
SET @start_session_value = @@session.read_buffer_size;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:50
SELECT @@global.read_buffer_size;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:52
SET @@session.read_buffer_size = 2000;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:53
SET @@session.read_buffer_size = DEFAULT;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:54
SELECT @@session.read_buffer_size;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:63
SELECT @@global.read_buffer_size = 131072;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:66
SELECT @@session.read_buffer_size = 131072;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:88
SET @@session.read_buffer_size = 8200;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:90
SET @@session.read_buffer_size = 8201;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:92
SET @@session.read_buffer_size = 2147479552;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:94
SET @@session.read_buffer_size = 2147479551;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:116
SET @@session.read_buffer_size = 8199;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:118
SET @@session.read_buffer_size = -2;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:121
SET @@session.read_buffer_size = 65530.34;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:122
SET @@session.read_buffer_size = 2147479553;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:126
SET @@session.read_buffer_size = test;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:137
SELECT @@global.read_buffer_size = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='read_buffer_size';
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:148
SELECT @@session.read_buffer_size = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='read_buffer_size';
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:170
SELECT @@read_buffer_size = @@global.read_buffer_size;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:178
SET @@read_buffer_size = 9000;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:179
SELECT @@read_buffer_size = @@local.read_buffer_size;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:180
SELECT @@local.read_buffer_size = @@session.read_buffer_size;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:188
SET read_buffer_size = 9100;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:189
SELECT @@read_buffer_size;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:191
SELECT local.read_buffer_size;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:193
SELECT session.read_buffer_size;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:195
SELECT read_buffer_size = @@session.read_buffer_size;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:204
SET @@session.read_buffer_size = @start_session_value;
--#
-- source: suite/sys_vars/t/read_only_basic.test:38
SET @start_value = @@global.read_only;
--#
-- source: suite/sys_vars/t/read_only_basic.test:58
SELECT @@global.read_only = 0;
--#
-- source: suite/sys_vars/t/read_only_basic.test:114
SET @@session.read_only = 0;
--#
-- source: suite/sys_vars/t/read_only_basic.test:115
SELECT @@read_only;
--#
-- source: suite/sys_vars/t/read_only_basic.test:124
SELECT IF(@@global.read_only, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='read_only';
--#
-- source: suite/sys_vars/t/read_only_basic.test:128
SELECT IF(@@read_only, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='read_only';
--#
-- source: suite/sys_vars/t/read_only_basic.test:140
SELECT @@read_only = @@global.read_only;
--#
-- source: suite/sys_vars/t/read_only_basic.test:149
SET read_only = 1;
--#
-- source: suite/sys_vars/t/read_only_basic.test:152
SET local.read_only = 1;
--#
-- source: suite/sys_vars/t/read_only_basic.test:154
SELECT local.read_only;
--#
-- source: suite/sys_vars/t/read_only_basic.test:156
SET global.read_only = 1;
--#
-- source: suite/sys_vars/t/read_only_basic.test:158
SELECT global.read_only;
--#
-- source: suite/sys_vars/t/read_only_basic.test:160
SELECT read_only;
--#
-- source: suite/sys_vars/t/read_only_basic.test:162
SELECT @@session.read_only;
--#
-- source: suite/sys_vars/t/read_only_func.test:30
SET @default_read_only = @@read_only;
--#
-- source: suite/sys_vars/t/read_only_func.test:61
INSERT into t1(name) values("aaassssssssddddddddffffff");
--#
-- source: suite/sys_vars/t/read_only_func.test:67
update t1 set name="jfjdf" where id=1;
--#
-- source: suite/sys_vars/t/read_only_func.test:82
CREATE user sameea;
--#
-- source: suite/sys_vars/t/read_only_func.test:89
CREATE TABLE t2
(
id INT NOT NULL auto_increment,
PRIMARY KEY (id),
name BLOB
);
--#
-- source: suite/sys_vars/t/read_only_func.test:99
INSERT into t2(name) values("aaassssssssddddddddffffff");
--#
-- source: suite/sys_vars/t/read_only_func.test:103
UPDATE t2 SET name="samia" where id=1;
--#
-- source: suite/sys_vars/t/read_only_func.test:110
CREATE TEMPORARY TABLE t3(a int);
--#
-- source: suite/sys_vars/t/read_only_func.test:130
INSERT into t2(name) values("aaassssssssdddddddd");
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:38
SET @start_global_value = @@global.read_rnd_buffer_size;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:40
SET @start_session_value = @@session.read_rnd_buffer_size;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:51
SELECT @@global.read_rnd_buffer_size;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:53
SET @@session.read_rnd_buffer_size = 2000;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:54
SET @@session.read_rnd_buffer_size = DEFAULT;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:55
SELECT @@session.read_rnd_buffer_size;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:78
SET @@session.read_rnd_buffer_size = 1;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:80
SET @@session.read_rnd_buffer_size = 8200;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:82
SET @@session.read_rnd_buffer_size = 8201;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:84
SET @@session.read_rnd_buffer_size = 2147479552;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:86
SET @@session.read_rnd_buffer_size = 2147483647;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:108
SET @@session.read_rnd_buffer_size = 0;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:110
SET @@session.read_rnd_buffer_size = -1024;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:112
SET @@session.read_rnd_buffer_size = 2147483648;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:114
SET @@session.read_rnd_buffer_size = 4147483648;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:117
SET @@session.read_rnd_buffer_size = 65530.34;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:119
SET @@session.read_rnd_buffer_size = test;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:128
SELECT @@global.read_rnd_buffer_size = VARIABLE_VALUE FROM performance_schema.global_variables WHERE VARIABLE_NAME='read_rnd_buffer_size';
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:137
SELECT @@session.read_rnd_buffer_size = 
VARIABLE_VALUE FROM performance_schema.session_variables WHERE VARIABLE_NAME='read_rnd_buffer_size';
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:159
SELECT @@read_rnd_buffer_size = @@global.read_rnd_buffer_size;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:167
SET @@read_rnd_buffer_size = 9000;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:168
SELECT @@read_rnd_buffer_size = @@local.read_rnd_buffer_size;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:169
SELECT @@local.read_rnd_buffer_size = @@session.read_rnd_buffer_size;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:177
SET read_rnd_buffer_size = 9100;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:178
SELECT @@read_rnd_buffer_size;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:180
SELECT local.read_rnd_buffer_size;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:182
SELECT session.read_rnd_buffer_size;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:184
SELECT read_rnd_buffer_size = @@session.read_rnd_buffer_size;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:193
SET @@session.read_rnd_buffer_size = @start_session_value;
--#
-- source: suite/sys_vars/t/relay_log_basic.test:4
select @@global.relay_log;
--#
-- source: suite/sys_vars/t/relay_log_basic.test:6
select @@session.relay_log;
--#
-- source: suite/sys_vars/t/relay_log_basic.test:7
show global variables like 'relay_log';
--#
-- source: suite/sys_vars/t/relay_log_basic.test:8
show session variables like 'relay_log';
--#
-- source: suite/sys_vars/t/relay_log_basic.test:10
select * from performance_schema.global_variables where variable_name='relay_log';
--#
-- source: suite/sys_vars/t/relay_log_basic.test:11
select * from performance_schema.session_variables where variable_name='relay_log';
--#
-- source: suite/sys_vars/t/relay_log_basic.test:20
set session relay_log=1;
--#
-- source: suite/sys_vars/t/relay_log_purge_basic.test:37
SET @start_value = @@global.relay_log_purge;
--#
-- source: suite/sys_vars/t/relay_log_purge_basic.test:48
SELECT @@global.relay_log_purge;
--#
-- source: suite/sys_vars/t/relay_log_purge_basic.test:57
SELECT @@global.relay_log_purge = TRUE;
--#
-- source: suite/sys_vars/t/relay_log_purge_basic.test:115
SET @@session.relay_log_purge = 1;
--#
-- source: suite/sys_vars/t/relay_log_purge_basic.test:117
SELECT @@session.relay_log_purge;
--#
-- source: suite/sys_vars/t/relay_log_purge_basic.test:126
SELECT IF(@@global.relay_log_purge, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='relay_log_purge';
--#
-- source: suite/sys_vars/t/relay_log_purge_basic.test:137
SELECT @@relay_log_purge = @@global.relay_log_purge;
--#
-- source: suite/sys_vars/t/relay_log_purge_basic.test:146
SET relay_log_purge = 1;
--#
-- source: suite/sys_vars/t/relay_log_purge_basic.test:148
SET global.relay_log_purge = 1;
--#
-- source: suite/sys_vars/t/relay_log_purge_basic.test:150
SELECT global.relay_log_purge;
--#
-- source: suite/sys_vars/t/relay_log_purge_basic.test:152
SELECT relay_log_purge;
--#
-- source: suite/sys_vars/t/relay_log_recovery_basic.test:11
select @@global.relay_log_recovery;
--#
-- source: suite/sys_vars/t/relay_log_recovery_basic.test:13
select @@session.relay_log_recovery;
--#
-- source: suite/sys_vars/t/relay_log_recovery_basic.test:14
show global variables like 'relay_log_recovery';
--#
-- source: suite/sys_vars/t/relay_log_recovery_basic.test:15
show session variables like 'relay_log_recovery';
--#
-- source: suite/sys_vars/t/relay_log_recovery_basic.test:17
select * from performance_schema.global_variables where variable_name='relay_log_recovery';
--#
-- source: suite/sys_vars/t/relay_log_recovery_basic.test:18
select * from performance_schema.session_variables where variable_name='relay_log_recovery';
--#
-- source: suite/sys_vars/t/relay_log_space_limit_basic.test:4
select @@global.relay_log_space_limit;
--#
-- source: suite/sys_vars/t/relay_log_space_limit_basic.test:6
select @@session.relay_log_space_limit;
--#
-- source: suite/sys_vars/t/relay_log_space_limit_basic.test:7
show global variables like 'relay_log_space_limit';
--#
-- source: suite/sys_vars/t/relay_log_space_limit_basic.test:8
show session variables like 'relay_log_space_limit';
--#
-- source: suite/sys_vars/t/relay_log_space_limit_basic.test:10
select * from performance_schema.global_variables where variable_name='relay_log_space_limit';
--#
-- source: suite/sys_vars/t/relay_log_space_limit_basic.test:11
select * from performance_schema.session_variables where variable_name='relay_log_space_limit';
--#
-- source: suite/sys_vars/t/relay_log_space_limit_basic.test:20
set session relay_log_space_limit=1;
--#
-- source: suite/sys_vars/t/replica_transaction_retries_basic.test:41
SET @start_global_value = @@global.replica_transaction_retries;
--#
-- source: suite/sys_vars/t/replica_transaction_retries_basic.test:50
SELECT @@global.replica_transaction_retries;
--#
-- source: suite/sys_vars/t/replica_transaction_retries_basic.test:58
SELECT @@global.replica_transaction_retries = 10;
--#
-- source: suite/sys_vars/t/replica_transaction_retries_basic.test:104
SET @@replica_transaction_retries = 2;
--#
-- source: suite/sys_vars/t/replica_transaction_retries_basic.test:107
SET @@session.replica_transaction_retries = 3;
--#
-- source: suite/sys_vars/t/replica_transaction_retries_basic.test:110
SET @@local.replica_transaction_retries = 4;
--#
-- source: suite/sys_vars/t/replica_transaction_retries_basic.test:156
SELECT @@global.replica_transaction_retries = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='replica_transaction_retries';
--#
-- source: suite/sys_vars/t/replica_transaction_retries_basic.test:168
SELECT count(VARIABLE_VALUE) 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='replica_transaction_retries';
--#
-- source: suite/sys_vars/t/replica_transaction_retries_basic.test:192
SELECT @@replica_transaction_retries = @@global.replica_transaction_retries;
--#
-- source: suite/sys_vars/t/replica_transaction_retries_basic.test:202
SET replica_transaction_retries = 2048;
--#
-- source: suite/sys_vars/t/replica_transaction_retries_basic.test:204
SELECT replica_transaction_retries;
--#
-- source: suite/sys_vars/t/replica_transaction_retries_basic.test:206
SELECT @@replica_transaction_retries;
--#
-- source: suite/sys_vars/t/replication_optimize_for_static_plugin_config.test:87
GRANT SUPER ON *.* TO user1@'%';
--#
-- source: suite/sys_vars/t/report_host_basic.test:4
select @@global.report_host;
--#
-- source: suite/sys_vars/t/report_host_basic.test:6
select @@session.report_host;
--#
-- source: suite/sys_vars/t/report_host_basic.test:7
show global variables like 'report_host';
--#
-- source: suite/sys_vars/t/report_host_basic.test:8
show session variables like 'report_host';
--#
-- source: suite/sys_vars/t/report_host_basic.test:10
select * from performance_schema.global_variables where variable_name='report_host';
--#
-- source: suite/sys_vars/t/report_host_basic.test:11
select * from performance_schema.session_variables where variable_name='report_host';
--#
-- source: suite/sys_vars/t/report_host_basic.test:20
set session report_host=1;
--#
-- source: suite/sys_vars/t/report_password_basic.test:4
select @@global.report_password;
--#
-- source: suite/sys_vars/t/report_password_basic.test:6
select @@session.report_password;
--#
-- source: suite/sys_vars/t/report_password_basic.test:7
show global variables like 'report_password';
--#
-- source: suite/sys_vars/t/report_password_basic.test:8
show session variables like 'report_password';
--#
-- source: suite/sys_vars/t/report_password_basic.test:10
select * from performance_schema.global_variables where variable_name='report_password';
--#
-- source: suite/sys_vars/t/report_password_basic.test:11
select * from performance_schema.session_variables where variable_name='report_password';
--#
-- source: suite/sys_vars/t/report_password_basic.test:20
set session report_password=1;
--#
-- source: suite/sys_vars/t/report_port_basic.test:5
select @@global.report_port;
--#
-- source: suite/sys_vars/t/report_port_basic.test:7
select @@session.report_port;
--#
-- source: suite/sys_vars/t/report_port_basic.test:9
show global variables like 'report_port';
--#
-- source: suite/sys_vars/t/report_port_basic.test:11
show session variables like 'report_port';
--#
-- source: suite/sys_vars/t/report_port_basic.test:14
select * from performance_schema.global_variables where variable_name='report_port';
--#
-- source: suite/sys_vars/t/report_port_basic.test:16
select * from performance_schema.session_variables where variable_name='report_port';
--#
-- source: suite/sys_vars/t/report_port_basic.test:26
set session report_port=1;
--#
-- source: suite/sys_vars/t/report_user_basic.test:4
select @@global.report_user;
--#
-- source: suite/sys_vars/t/report_user_basic.test:6
select @@session.report_user;
--#
-- source: suite/sys_vars/t/report_user_basic.test:7
show global variables like 'report_user';
--#
-- source: suite/sys_vars/t/report_user_basic.test:8
show session variables like 'report_user';
--#
-- source: suite/sys_vars/t/report_user_basic.test:10
select * from performance_schema.global_variables where variable_name='report_user';
--#
-- source: suite/sys_vars/t/report_user_basic.test:11
select * from performance_schema.session_variables where variable_name='report_user';
--#
-- source: suite/sys_vars/t/report_user_basic.test:20
set session report_user=1;
--#
-- source: suite/sys_vars/t/require_row_format_basic.test:57
SET SESSION require_row_format=false;
--#
-- source: suite/sys_vars/t/require_row_format_basic.test:60
SET SESSION require_row_format=true;
--#
-- source: suite/sys_vars/t/require_row_format_basic.test:68
SET SESSION require_row_format=DEFAULT;
--#
-- source: suite/sys_vars/t/require_row_format_basic.test:74
GRANT SESSION_VARIABLES_ADMIN ON *.* TO u1@localhost;
--#
-- source: suite/sys_vars/t/require_row_format_basic.test:91
REVOKE SESSION_VARIABLES_ADMIN ON *.* FROM u1@localhost;
--#
-- source: suite/sys_vars/t/require_row_format_basic.test:118
SELECT @@SESSION.require_row_format = true;
--#
-- source: suite/sys_vars/t/require_row_format_basic.test:121
SELECT @@SESSION.require_row_format = false;
--#
-- source: suite/sys_vars/t/require_row_format_basic.test:130
SET SESSION require_row_format = -1;
--#
-- source: suite/sys_vars/t/require_row_format_basic.test:133
SET SESSION require_row_format = 100000000000;
--#
-- source: suite/sys_vars/t/require_row_format_basic.test:136
SET SESSION require_row_format = 10000.01;
--#
-- source: suite/sys_vars/t/require_row_format_basic.test:139
SET SESSION require_row_format = 'test';
--#
-- source: suite/sys_vars/t/require_row_format_basic.test:142
SET SESSION require_row_format = '';
--#
-- source: suite/sys_vars/t/require_row_format_basic.test:152
SET SESSION require_row_format=default;
--#
-- source: suite/sys_vars/t/require_row_format_restrictions.test:41
CREATE TABLE t3 (text VARCHAR(20));
--#
-- source: suite/sys_vars/t/require_row_format_restrictions.test:43
CREATE TEMPORARY TABLE temp1 (c1 INT);
--#
-- source: suite/sys_vars/t/require_row_format_restrictions.test:48
SET SESSION require_row_format= 1;
--#
-- source: suite/sys_vars/t/require_row_format_restrictions.test:56
UPDATE t1 SET c1 = 2 WHERE c1 = 1;
--#
-- source: suite/sys_vars/t/require_row_format_restrictions.test:68
REPLACE INTO t1 (c1) VALUES(2);
--#
-- source: suite/sys_vars/t/require_row_format_restrictions.test:72
REPLACE t1 SELECT * FROM t2;
--#
-- source: suite/sys_vars/t/require_row_format_restrictions.test:80
DELETE t1, t2 FROM t1, t2 WHERE t1.c1 = 1;
--#
-- source: suite/sys_vars/t/require_row_format_restrictions.test:84
UPDATE t1, t2 SET t1.c1=t2.c1 WHERE t1.c1 = 1;
--#
-- source: suite/sys_vars/t/require_row_format_restrictions.test:88
CREATE TEMPORARY TABLE temp2 (c1 INT);
--#
-- source: suite/sys_vars/t/require_row_format_restrictions.test:106
BINLOG '
mV5DXQ8BAAAAeAAAAHwAAAABAAQAOC4wLjE5LXRyLWRlYnVnAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAACZXkNdEwANAAgAAAAABAAEAAAAYAAEGggAAAAICAgCAAAACgoKKioAEjQA
CgHG1zdG';
--#
-- source: suite/sys_vars/t/require_row_format_restrictions.test:112
BINLOG '
mV5DXRMBAAAAMAAAADACAAAAAJoAAAAAAAEABHRlc3QAAnQxAAEDAAEBAQCnZmio
mV5DXR4BAAAAKAAAAFgCAAAAAJoAAAAAAAEAAgAB/wACAAAAntJyow==';
--#
-- source: suite/sys_vars/t/require_row_format_restrictions.test:123
SET SESSION require_row_format= 0;
--#
-- source: suite/sys_vars/t/require_row_format_restrictions.test:129
UPDATE t1 SET c1 = 4 WHERE c1 = 1;
--#
-- source: suite/sys_vars/t/require_row_format_restrictions.test:135
BINLOG '
mV5DXRMBAAAAMAAAAEEDAAAAAJoAAAAAAAEABHRlc3QAAnQxAAEDAAEBAQDNxAV8
mV5DXR4BAAAAKAAAAGkDAAAAAJoAAAAAAAEAAgAB/wADAAAAO7EClA==';
--#
-- source: suite/sys_vars/t/require_secure_transport_basic.test:37
SET @start_value = @@global.require_secure_transport;
--#
-- source: suite/sys_vars/t/require_secure_transport_basic.test:48
SELECT @@global.require_secure_transport;
--#
-- source: suite/sys_vars/t/require_secure_transport_basic.test:57
SELECT @@global.require_secure_transport = 0;
--#
-- source: suite/sys_vars/t/require_secure_transport_basic.test:113
SET @@session.require_secure_transport = 0;
--#
-- source: suite/sys_vars/t/require_secure_transport_basic.test:114
SELECT @@require_secure_transport;
--#
-- source: suite/sys_vars/t/require_secure_transport_basic.test:123
SELECT IF(@@global.require_secure_transport, "ON", "OFF") = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='require_secure_transport';
--#
-- source: suite/sys_vars/t/require_secure_transport_basic.test:127
SELECT IF(@@require_secure_transport, "ON", "OFF") = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='require_secure_transport';
--#
-- source: suite/sys_vars/t/require_secure_transport_basic.test:139
SELECT @@require_secure_transport = @@global.require_secure_transport;
--#
-- source: suite/sys_vars/t/require_secure_transport_basic.test:148
SET require_secure_transport = 1;
--#
-- source: suite/sys_vars/t/require_secure_transport_basic.test:151
SET local.require_secure_transport = 1;
--#
-- source: suite/sys_vars/t/require_secure_transport_basic.test:153
SELECT local.require_secure_transport;
--#
-- source: suite/sys_vars/t/require_secure_transport_basic.test:155
SET global.require_secure_transport = 1;
--#
-- source: suite/sys_vars/t/require_secure_transport_basic.test:157
SELECT global.require_secure_transport;
--#
-- source: suite/sys_vars/t/require_secure_transport_basic.test:159
SELECT require_secure_transport;
--#
-- source: suite/sys_vars/t/require_secure_transport_basic.test:161
SELECT @@session.require_secure_transport;
--#
-- source: suite/sys_vars/t/rpl_init_replica_func.test:40
SET @start_max_connections= @@global.max_connections;
--#
-- source: suite/sys_vars/t/rpl_init_replica_func.test:41
SET @start_init_replica= @@global.init_replica;
--#
-- source: suite/sys_vars/t/rpl_init_replica_func.test:53
CREATE TEMPORARY TABLE t1 AS SELECT @@global.init_replica AS my_column;
--#
-- source: suite/sys_vars/t/rpl_init_replica_func.test:56
select length(my_column) from t1;
--#
-- source: suite/sys_vars/t/rpl_init_replica_func.test:98
SHOW VARIABLES LIKE 'init_replica';
--#
-- source: suite/sys_vars/t/rpl_max_binlog_size_func.test:14
SET @saved_max_binlog_size= @@global.max_binlog_size;
--#
-- source: suite/sys_vars/t/rpl_max_binlog_size_func.test:16
CREATE TABLE t1(a CHAR(5));
--#
-- source: suite/sys_vars/t/rpl_max_binlog_size_func.test:22
INSERT INTO t1 VALUES ('mysql');
--#
-- source: suite/sys_vars/t/rpl_read_size_basic.test:34
SET @start_rpl_read_size = @@global.rpl_read_size;
--#
-- source: suite/sys_vars/t/rpl_read_size_basic.test:35
SELECT @start_rpl_read_size;
--#
-- source: suite/sys_vars/t/rpl_read_size_basic.test:44
SELECT @@global.rpl_read_size;
--#
-- source: suite/sys_vars/t/rpl_read_size_basic.test:53
SELECT @@global.rpl_read_size = 8192;
--#
-- source: suite/sys_vars/t/rpl_read_size_basic.test:96
SET @@session.rpl_read_size = 8192;
--#
-- source: suite/sys_vars/t/rpl_read_size_basic.test:98
SELECT @@session.rpl_read_size;
--#
-- source: suite/sys_vars/t/rpl_read_size_basic.test:106
SELECT @@global.rpl_read_size = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='rpl_read_size';
--#
-- source: suite/sys_vars/t/rpl_read_size_basic.test:110
SELECT @@rpl_read_size = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='rpl_read_size';
--#
-- source: suite/sys_vars/t/rpl_read_size_basic.test:121
SELECT @@rpl_read_size = @@global.rpl_read_size;
--#
-- source: suite/sys_vars/t/rpl_read_size_basic.test:130
SET rpl_read_size = 8192;
--#
-- source: suite/sys_vars/t/rpl_read_size_basic.test:131
SELECT @@rpl_read_size;
--#
-- source: suite/sys_vars/t/rpl_read_size_basic.test:133
SET local.rpl_read_size = 8192
--Error ER_UNKNOWN_TABLE
SELECT local.rpl_read_size;
--#
-- source: suite/sys_vars/t/rpl_read_size_basic.test:137
SET global.rpl_read_size = 8192;
--#
-- source: suite/sys_vars/t/rpl_read_size_basic.test:139
SELECT global.rpl_read_size;
--#
-- source: suite/sys_vars/t/rpl_read_size_basic.test:141
SELECT rpl_read_size;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_enabled_basic.test:12
select @@global.rpl_semi_sync_replica_enabled;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_enabled_basic.test:13
SET @start_global_value = @@global.rpl_semi_sync_replica_enabled;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_enabled_basic.test:15
select @@global.rpl_semi_sync_replica_enabled in (0,1);
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_enabled_basic.test:17
select @@session.rpl_semi_sync_replica_enabled;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_enabled_basic.test:18
show global variables like 'rpl_semi_sync_replica_enabled';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_enabled_basic.test:19
show session variables like 'rpl_semi_sync_replica_enabled';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_enabled_basic.test:21
select * from performance_schema.global_variables where variable_name='rpl_semi_sync_replica_enabled';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_enabled_basic.test:22
select * from performance_schema.session_variables where variable_name='rpl_semi_sync_replica_enabled';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_enabled_basic.test:30
set session rpl_semi_sync_replica_enabled=0;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_enabled_basic.test:42
set session rpl_semi_sync_replica_enabled=1;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_trace_level_basic.test:11
select @@global.rpl_semi_sync_replica_trace_level;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_trace_level_basic.test:12
SET @start_global_value = @@global.rpl_semi_sync_replica_trace_level;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_trace_level_basic.test:14
select @@global.rpl_semi_sync_replica_trace_level in (1,16,32,64);
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_trace_level_basic.test:16
select @@session.rpl_semi_sync_replica_trace_level;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_trace_level_basic.test:17
show global variables like 'rpl_semi_sync_replica_trace_level';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_trace_level_basic.test:18
show session variables like 'rpl_semi_sync_replica_trace_level';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_trace_level_basic.test:20
select * from performance_schema.global_variables where variable_name='rpl_semi_sync_replica_trace_level';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_trace_level_basic.test:21
select * from performance_schema.session_variables where variable_name='rpl_semi_sync_replica_trace_level';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_trace_level_basic.test:29
set session rpl_semi_sync_replica_trace_level=99;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_enabled_basic.test:12
select @@global.rpl_semi_sync_source_enabled;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_enabled_basic.test:13
SET @start_global_value = @@global.rpl_semi_sync_source_enabled;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_enabled_basic.test:15
select @@global.rpl_semi_sync_source_enabled in (0,1);
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_enabled_basic.test:17
select @@session.rpl_semi_sync_source_enabled;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_enabled_basic.test:18
show global variables like 'rpl_semi_sync_source_enabled';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_enabled_basic.test:19
show session variables like 'rpl_semi_sync_source_enabled';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_enabled_basic.test:21
select * from performance_schema.global_variables where variable_name='rpl_semi_sync_source_enabled';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_enabled_basic.test:22
select * from performance_schema.session_variables where variable_name='rpl_semi_sync_source_enabled';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_enabled_basic.test:30
set session rpl_semi_sync_source_enabled=0;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_enabled_basic.test:42
set session rpl_semi_sync_source_enabled=1;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_timeout_basic.test:11
select @@global.rpl_semi_sync_source_timeout;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_timeout_basic.test:12
SET @start_global_value = @@global.rpl_semi_sync_source_timeout;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_timeout_basic.test:15
select @@global.rpl_semi_sync_source_timeout between 1 and 100000;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_timeout_basic.test:17
select @@session.rpl_semi_sync_source_timeout;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_timeout_basic.test:18
show global variables like 'rpl_semi_sync_source_timeout';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_timeout_basic.test:19
show session variables like 'rpl_semi_sync_source_timeout';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_timeout_basic.test:21
select * from performance_schema.global_variables where variable_name='rpl_semi_sync_source_timeout';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_timeout_basic.test:22
select * from performance_schema.session_variables where variable_name='rpl_semi_sync_source_timeout';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_timeout_basic.test:30
set session rpl_semi_sync_source_timeout=99;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_trace_level_basic.test:11
select @@global.rpl_semi_sync_source_trace_level;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_trace_level_basic.test:12
SET @start_global_value = @@global.rpl_semi_sync_source_trace_level;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_trace_level_basic.test:14
select @@global.rpl_semi_sync_source_trace_level in (1,16,32,64);
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_trace_level_basic.test:16
select @@session.rpl_semi_sync_source_trace_level;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_trace_level_basic.test:17
show global variables like 'rpl_semi_sync_source_trace_level';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_trace_level_basic.test:18
show session variables like 'rpl_semi_sync_source_trace_level';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_trace_level_basic.test:20
select * from performance_schema.global_variables where variable_name='rpl_semi_sync_source_trace_level';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_trace_level_basic.test:21
select * from performance_schema.session_variables where variable_name='rpl_semi_sync_source_trace_level';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_trace_level_basic.test:29
set session rpl_semi_sync_source_trace_level=99;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_for_replica_count_basic.test:22
SELECT @@GLOBAL.rpl_semi_sync_source_wait_for_replica_count;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_for_replica_count_basic.test:24
SHOW GLOBAL VARIABLES LIKE 'rpl_semi_sync_source_wait_for_replica_count';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_for_replica_count_basic.test:27
SELECT * FROM performance_schema.global_variables WHERE
  VARIABLE_NAME = 'rpl_semi_sync_source_wait_for_replica_count';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_for_replica_count_basic.test:35
SELECT @@SESSION.rpl_semi_sync_source_wait_for_replica_count;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_for_replica_count_basic.test:37
SHOW SESSION VARIABLES LIKE 'rpl_semi_sync_source_wait_for_replica_count';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_for_replica_count_basic.test:40
SELECT * FROM performance_schema.session_variables WHERE
  VARIABLE_NAME ='rpl_semi_sync_source_wait_for_replica_count';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_for_replica_count_basic.test:61
SET SESSION rpl_semi_sync_source_wait_for_replica_count = 2;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_for_replica_count_basic.test:71
SHOW  VARIABLES LIKE 'rpl_semi_sync_source_wait_for_replica_count';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_no_replica_basic.test:12
select @@global.rpl_semi_sync_source_wait_no_replica;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_no_replica_basic.test:13
SET @start_global_value = @@global.rpl_semi_sync_source_wait_no_replica;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_no_replica_basic.test:15
select @@global.rpl_semi_sync_source_wait_no_replica in (0,1);
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_no_replica_basic.test:17
select @@session.rpl_semi_sync_source_wait_no_replica;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_no_replica_basic.test:18
show global variables like 'rpl_semi_sync_source_wait_no_replica';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_no_replica_basic.test:19
show session variables like 'rpl_semi_sync_source_wait_no_replica';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_no_replica_basic.test:21
select * from performance_schema.global_variables where variable_name='rpl_semi_sync_source_wait_no_replica';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_no_replica_basic.test:22
select * from performance_schema.session_variables where variable_name='rpl_semi_sync_source_wait_no_replica';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_no_replica_basic.test:30
set session rpl_semi_sync_source_wait_no_replica=0;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_no_replica_basic.test:42
set session rpl_semi_sync_source_wait_no_replica=1;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_point_basic.test:22
SELECT @@GLOBAL.rpl_semi_sync_source_wait_point;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_point_basic.test:24
SHOW GLOBAL VARIABLES LIKE 'rpl_semi_sync_source_wait_point';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_point_basic.test:27
SELECT * FROM performance_schema.global_variables WHERE
  VARIABLE_NAME = 'rpl_semi_sync_source_wait_point';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_point_basic.test:35
SELECT @@SESSION.rpl_semi_sync_source_wait_point;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_point_basic.test:37
SHOW SESSION VARIABLES LIKE 'rpl_semi_sync_source_wait_point';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_point_basic.test:40
SELECT * FROM performance_schema.session_variables WHERE
  VARIABLE_NAME ='rpl_semi_sync_source_wait_point';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_point_basic.test:62
SET SESSION rpl_semi_sync_source_wait_point = AFTER_COMMIT;
--#
-- source: suite/sys_vars/t/schema_definition_cache_basic.test:4
select @@global.schema_definition_cache;
--#
-- source: suite/sys_vars/t/schema_definition_cache_basic.test:6
select @@session.schema_definition_cache;
--#
-- source: suite/sys_vars/t/schema_definition_cache_basic.test:7
show global variables like 'schema_definition_cache';
--#
-- source: suite/sys_vars/t/schema_definition_cache_basic.test:8
show session variables like 'schema_definition_cache';
--#
-- source: suite/sys_vars/t/schema_definition_cache_basic.test:10
select * from performance_schema.global_variables where variable_name='schema_definition_cache';
--#
-- source: suite/sys_vars/t/schema_definition_cache_basic.test:11
select * from performance_schema.session_variables where variable_name='schema_definition_cache';
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:28
SET @start_value = @@session.secondary_engine_cost_threshold;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:30
SET @start_value_global = @@global.secondary_engine_cost_threshold;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:31
SELECT @start_value_global;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:37
SET @@session.secondary_engine_cost_threshold = 8734635;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:38
SET @@session.secondary_engine_cost_threshold = DEFAULT;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:39
SELECT @@session.secondary_engine_cost_threshold;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:46
SET @@session.secondary_engine_cost_threshold = 0;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:48
SET @@session.secondary_engine_cost_threshold = 99;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:50
SET @@session.secondary_engine_cost_threshold = 10;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:52
SET @@session.secondary_engine_cost_threshold = 10000.01;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:54
SET @@session.secondary_engine_cost_threshold = 21;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:61
SET @@session.secondary_engine_cost_threshold = -1;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:63
SET @@session.secondary_engine_cost_threshold = -1024;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:65
SET @@session.secondary_engine_cost_threshold = 42949672950;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:69
SET @@session.secondary_engine_cost_threshold = ON;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:72
SET @@session.secondary_engine_cost_threshold = 'test';
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:80
SELECT @@global.secondary_engine_cost_threshold,@@session.secondary_engine_cost_threshold;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:89
SELECT @@session.secondary_engine_cost_threshold = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='secondary_engine_cost_threshold';
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:93
SELECT @@global.secondary_engine_cost_threshold = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='secondary_engine_cost_threshold';
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:102
SET @@session.secondary_engine_cost_threshold = TRUE;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:104
SET @@session.secondary_engine_cost_threshold = FALSE;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:111
SET @@session.secondary_engine_cost_threshold = 1;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:112
SELECT @@secondary_engine_cost_threshold = @@session.secondary_engine_cost_threshold;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:119
SET local.secondary_engine_cost_threshold = 1;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:121
SELECT local.secondary_engine_cost_threshold;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:123
SET session.secondary_engine_cost_threshold = 1;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:125
SELECT session.secondary_engine_cost_threshold;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:127
SELECT secondary_engine_cost_threshold;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:133
SET @@session.secondary_engine_cost_threshold = @start_value;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:135
SELECT @@session.secondary_engine_cost_threshold,@@global.secondary_engine_cost_threshold;
--#
-- source: suite/sys_vars/t/secure_file_priv.test:4
CREATE TABLE t1 (c1 VARCHAR(50));
--#
-- source: suite/sys_vars/t/secure_file_priv.test:5
INSERT INTO t1 VALUES ("one"),("two"),("three"),("four"),("five");
--#
-- source: suite/sys_vars/t/secure_file_priv_basic.test:7
select @@global.secure_file_priv;
--#
-- source: suite/sys_vars/t/secure_file_priv_basic.test:9
select @@session.secure_file_priv;
--#
-- source: suite/sys_vars/t/secure_file_priv_basic.test:13
show session variables like 'secure_file_priv';
--#
-- source: suite/sys_vars/t/secure_file_priv_basic.test:16
select * from performance_schema.global_variables where variable_name='secure_file_priv';
--#
-- source: suite/sys_vars/t/secure_file_priv_basic.test:18
select * from performance_schema.session_variables where variable_name='secure_file_priv';
--#
-- source: suite/sys_vars/t/secure_file_priv_basic.test:27
set session secure_file_priv=1;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:11
SET @start_global_value = @@global.select_into_buffer_size;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:13
SET @start_session_value = @@session.select_into_buffer_size;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:24
SELECT @@global.select_into_buffer_size;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:26
SET @@session.select_into_buffer_size = 2048;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:27
SET @@session.select_into_buffer_size = DEFAULT;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:28
SELECT @@session.select_into_buffer_size;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:37
SELECT @@global.select_into_buffer_size = 4096;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:38
SET @@session.select_into_buffer_size = @start_session_value;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:39
SELECT @@session.select_into_buffer_size = 2048;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:60
SET @@session.select_into_buffer_size = 4096;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:62
SET @@session.select_into_buffer_size = 8192;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:64
SET @@session.select_into_buffer_size = 16384;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:89
SET @@session.select_into_buffer_size = 23;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:91
SET @@session.select_into_buffer_size = -2;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:93
SET @@session.select_into_buffer_size = 65550;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:97
SET @@session.select_into_buffer_size = ON;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:100
SET @@session.select_into_buffer_size = OFF;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:103
SET @@session.select_into_buffer_size = test;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:113
SELECT @@global.select_into_buffer_size = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='select_into_buffer_size';
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:123
SELECT @@session.select_into_buffer_size = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='select_into_buffer_size';
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:146
SELECT @@select_into_buffer_size = @@global.select_into_buffer_size;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:155
SET @@select_into_buffer_size = 16384;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:156
SELECT @@select_into_buffer_size = @@local.select_into_buffer_size;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:157
SELECT @@local.select_into_buffer_size = @@session.select_into_buffer_size;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:165
SET select_into_buffer_size = 1024;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:166
SELECT @@select_into_buffer_size;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:168
SELECT local.select_into_buffer_size;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:170
SELECT session.select_into_buffer_size;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:172
SELECT select_into_buffer_size = @@session.select_into_buffer_size;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:184
SET @@session.select_into_buffer_size = 15000;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:12
SET @start_value = @@select_into_disk_sync;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:20
SET @@select_into_disk_sync = 1;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:21
SET @@select_into_disk_sync = DEFAULT;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:22
SELECT @@select_into_disk_sync;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:30
SET @@select_into_disk_sync = 0;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:42
SET @@select_into_disk_sync = 2;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:44
SET @@select_into_disk_sync = -1;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:46
SET @@select_into_disk_sync = TRUEF;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:48
SET @@select_into_disk_sync = TRUE_F;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:50
SET @@select_into_disk_sync = FALSE0;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:52
SET @@select_into_disk_sync = OON;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:54
SET @@select_into_disk_sync = ONN;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:56
SET @@select_into_disk_sync = OOFF;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:58
SET @@select_into_disk_sync = 0FF;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:60
SET @@select_into_disk_sync = ' ';
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:62
SET @@select_into_disk_sync = " ";
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:64
SET @@select_into_disk_sync = '';
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:74
SELECT @@global.select_into_disk_sync;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:83
SELECT IF(@@select_into_disk_sync, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='select_into_disk_sync';
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:94
SET @@select_into_disk_sync = OFF;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:96
SET @@select_into_disk_sync = ON;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:104
SET @@select_into_disk_sync = TRUE;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:106
SET @@select_into_disk_sync = FALSE;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:117
SELECT @@select_into_disk_sync = @@session.select_into_disk_sync;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:119
SELECT @@select_into_disk_sync = @@local.select_into_disk_sync and @@local.select_into_disk_sync = @@session.select_into_disk_sync;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:126
SET select_into_disk_sync = 1;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:129
SET local.select_into_disk_sync = 1;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:131
SELECT local.select_into_disk_sync;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:133
SET session.select_into_disk_sync = 1;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:135
SELECT session.select_into_disk_sync;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:137
select select_into_disk_sync;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:144
SET @@select_into_disk_sync = @start_value;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:11
SET @start_global_value = @@global.select_into_disk_sync_delay;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:13
SET @start_session_value = @@session.select_into_disk_sync_delay;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:24
SELECT @@global.select_into_disk_sync_delay;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:26
SET @@session.select_into_disk_sync_delay = 3000;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:27
SET @@session.select_into_disk_sync_delay = DEFAULT;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:28
SELECT @@session.select_into_disk_sync_delay;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:37
SELECT @@global.select_into_disk_sync_delay = 10;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:38
SET @@session.select_into_disk_sync_delay = @start_session_value;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:39
SELECT @@session.select_into_disk_sync_delay = 20;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:60
SET @@session.select_into_disk_sync_delay = 4;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:62
SET @@session.select_into_disk_sync_delay = 8;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:64
SET @@session.select_into_disk_sync_delay = 17;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:89
SET @@session.select_into_disk_sync_delay = -1;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:91
SET @@session.select_into_disk_sync_delay = -2;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:96
SET @@session.select_into_disk_sync_delay = ON;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:101
SET @@session.select_into_disk_sync_delay = OFF;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:106
SET @@session.select_into_disk_sync_delay = test;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:111
SET @@session.select_into_disk_sync_delay = 85858585858585858585;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:122
SELECT @@global.select_into_disk_sync_delay = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='select_into_disk_sync_delay';
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:132
SELECT @@session.select_into_disk_sync_delay = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='select_into_disk_sync_delay';
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:142
SET @@session.select_into_disk_sync_delay = 1000;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:143
SELECT @@select_into_disk_sync_delay = @@global.select_into_disk_sync_delay;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:152
SET @@select_into_disk_sync_delay = 1000;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:153
SELECT @@select_into_disk_sync_delay = @@local.select_into_disk_sync_delay;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:154
SELECT @@local.select_into_disk_sync_delay = @@session.select_into_disk_sync_delay;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:162
SET select_into_disk_sync_delay = 1000;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:163
SELECT @@select_into_disk_sync_delay;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:165
SELECT local.select_into_disk_sync_delay;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:167
SELECT session.select_into_disk_sync_delay;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:169
SELECT select_into_disk_sync_delay = @@session.select_into_disk_sync_delay;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:181
SET @@session.select_into_disk_sync_delay = 2000;
--#
-- source: suite/sys_vars/t/server_id_basic.test:39
SET @start_global_value = @@global.server_id;
--#
-- source: suite/sys_vars/t/server_id_basic.test:57
SELECT @@global.server_id = 1;
--#
-- source: suite/sys_vars/t/server_id_basic.test:86
SET @@server_id = 2;
--#
-- source: suite/sys_vars/t/server_id_basic.test:89
SET @@session.server_id = 3;
--#
-- source: suite/sys_vars/t/server_id_basic.test:92
SET @@local.server_id = 4;
--#
-- source: suite/sys_vars/t/server_id_basic.test:126
SELECT @@global.server_id = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='server_id';
--#
-- source: suite/sys_vars/t/server_id_basic.test:138
SELECT count(VARIABLE_VALUE) 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='server_id';
--#
-- source: suite/sys_vars/t/server_id_basic.test:162
SELECT @@server_id = @@global.server_id;
--#
-- source: suite/sys_vars/t/server_id_basic.test:171
SET server_id = 2048;
--#
-- source: suite/sys_vars/t/server_id_basic.test:173
SELECT server_id;
--#
-- source: suite/sys_vars/t/server_id_basic.test:175
SELECT @@server_id;
--#
-- source: suite/sys_vars/t/server_id_bits_basic.test:37
SET @start_global_value = @@global.server_id_bits;
--#
-- source: suite/sys_vars/t/server_id_bits_basic.test:47
SELECT @@global.server_id_bits;
--#
-- source: suite/sys_vars/t/server_id_bits_basic.test:55
SELECT @@global.server_id_bits = 0;
--#
-- source: suite/sys_vars/t/server_id_bits_basic.test:80
SET @@server_id_bits = 2;
--#
-- source: suite/sys_vars/t/server_id_bits_basic.test:83
SET @@session.server_id_bits = 3;
--#
-- source: suite/sys_vars/t/server_id_bits_basic.test:86
SET @@local.server_id_bits = 4;
--#
-- source: suite/sys_vars/t/server_id_bits_basic.test:120
SELECT @@global.server_id_bits = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='server_id_bits';
--#
-- source: suite/sys_vars/t/server_id_bits_basic.test:132
SELECT count(VARIABLE_VALUE) 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='server_id_bits';
--#
-- source: suite/sys_vars/t/server_id_bits_basic.test:156
SELECT @@server_id_bits = @@global.server_id_bits;
--#
-- source: suite/sys_vars/t/server_id_bits_basic.test:165
SET server_id_bits = 2048;
--#
-- source: suite/sys_vars/t/server_id_bits_basic.test:167
SELECT server_id_bits;
--#
-- source: suite/sys_vars/t/server_id_bits_basic.test:169
SELECT @@server_id_bits;
--#
-- source: suite/sys_vars/t/server_memory_basic.test:9
select @@global.server_memory;
--#
-- source: suite/sys_vars/t/server_memory_basic.test:11
select @@session.server_memory;
--#
-- source: suite/sys_vars/t/server_memory_basic.test:12
show global variables like 'server_memory';
--#
-- source: suite/sys_vars/t/server_memory_basic.test:13
show session variables like 'server_memory';
--#
-- source: suite/sys_vars/t/server_memory_basic.test:15
select * from performance_schema.global_variables where variable_name='server_memory';
--#
-- source: suite/sys_vars/t/server_memory_basic.test:16
select * from performance_schema.session_variables where variable_name='server_memory';
--#
-- source: suite/sys_vars/t/server_memory_basic.test:25
set session server_memory=1G;
--#
-- source: suite/sys_vars/t/server_memory_basic.test:41
select @@server_memory;
--#
-- source: suite/sys_vars/t/server_memory_basic.test:53
call mtr.add_suppression("Warning.* option 'server_memory': value -1 adjusted to 0.");
--#
-- source: suite/sys_vars/t/server_uuid_basic.test:30
SELECT COUNT(@@GLOBAL.server_uuid);
--#
-- source: suite/sys_vars/t/server_uuid_basic.test:55
SELECT @@GLOBAL.server_uuid = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='server_uuid';
--#
-- source: suite/sys_vars/t/server_uuid_basic.test:65
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='server_uuid';
--#
-- source: suite/sys_vars/t/server_uuid_basic.test:77
SELECT @@server_uuid = @@GLOBAL.datadir;
--#
-- source: suite/sys_vars/t/server_uuid_basic.test:87
SELECT COUNT(@@server_uuid);
--#
-- source: suite/sys_vars/t/server_uuid_basic.test:91
SELECT COUNT(@@local.server_uuid);
--#
-- source: suite/sys_vars/t/server_uuid_basic.test:95
SELECT COUNT(@@SESSION.server_uuid);
--#
-- source: suite/sys_vars/t/session_track_gtids_basic.test:109
SET @@SESSION.session_track_gtids=DEFAULT;
--#
-- source: suite/sys_vars/t/session_track_gtids_basic.test:118
SET @@SESSION.session_track_gtids=OFF;
--#
-- source: suite/sys_vars/t/session_track_schema_basic.test:15
SELECT * FROM performance_schema.global_variables WHERE VARIABLE_NAME LIKE 'track_current%';
--#
-- source: suite/sys_vars/t/session_track_schema_basic.test:20
SELECT * FROM performance_schema.session_variables WHERE VARIABLE_NAME LIKE 'track_current%';
--#
-- source: suite/sys_vars/t/session_track_schema_basic.test:24
SET @global_saved_tmp =  @@global.session_track_schema;
--#
-- source: suite/sys_vars/t/session_track_schema_basic.test:42
SET @@session.session_track_schema = 0;
--#
-- source: suite/sys_vars/t/session_track_schema_basic.test:66
SET @@session.session_track_schema = DEFAULT;
--#
-- source: suite/sys_vars/t/session_track_schema_basic.test:83
SET @@session.session_track_schema = FALSE;
--#
-- source: suite/sys_vars/t/session_track_state_change_basic.test:8
SELECT @@global.session_track_state_change;
--#
-- source: suite/sys_vars/t/session_track_state_change_basic.test:10
SELECT @@session.session_track_state_change;
--#
-- source: suite/sys_vars/t/session_track_state_change_basic.test:15
SELECT * FROM performance_schema.global_variables WHERE VARIABLE_NAME LIKE '%track_state_change%';
--#
-- source: suite/sys_vars/t/session_track_state_change_basic.test:20
SELECT * FROM performance_schema.session_variables WHERE VARIABLE_NAME LIKE '%track_state_change%';
--#
-- source: suite/sys_vars/t/session_track_state_change_basic.test:24
SET @global_saved_tmp =  @@global.session_track_state_change;
--#
-- source: suite/sys_vars/t/session_track_state_change_basic.test:42
SET @@session.session_track_state_change = 0;
--#
-- source: suite/sys_vars/t/session_track_state_change_basic.test:66
SET @@session.session_track_state_change = DEFAULT;
--#
-- source: suite/sys_vars/t/session_track_state_change_basic.test:83
SET @@session.session_track_state_change = FALSE;
--#
-- source: suite/sys_vars/t/session_track_system_variables_basic.test:15
SELECT * FROM performance_schema.global_variables WHERE VARIABLE_NAME LIKE 'session_track%' ORDER BY VARIABLE_NAME;
--#
-- source: suite/sys_vars/t/session_track_system_variables_basic.test:20
SELECT * FROM performance_schema.session_variables WHERE VARIABLE_NAME LIKE 'session_track%' ORDER BY VARIABLE_NAME;
--#
-- source: suite/sys_vars/t/session_track_system_variables_basic.test:24
SET @global_saved_tmp =  @@global.session_track_system_variables;
--#
-- source: suite/sys_vars/t/session_track_system_variables_basic.test:34
SET @@session.session_track_system_variables='autocommit';
--#
-- source: suite/sys_vars/t/session_track_system_variables_basic.test:58
SET @@session.session_track_system_variables = DEFAULT;
--#
-- source: suite/sys_vars/t/session_track_system_variables_basic.test:73
SET @@session.session_track_system_variables = 'sql_mode';
--#
-- source: suite/sys_vars/t/session_track_system_variables_basic.test:92
SET @@session.session_track_system_variables = NULL;
--#
-- source: suite/sys_vars/t/session_track_system_variables_basic.test:103
SET @@session.session_track_system_variables= "time_zone";
--#
-- source: suite/sys_vars/t/session_track_system_variables_basic.test:108
SET @@session.session_track_system_variables= "sql_mode,sql_mode";
--#
-- source: suite/sys_vars/t/session_track_transaction_info_basic.test:22
SELECT @@global.session_track_transaction_info  INTO @old_track_tx_gbl;
--#
-- source: suite/sys_vars/t/session_track_transaction_info_basic.test:24
SELECT @@global.session_track_transaction_info;
--#
-- source: suite/sys_vars/t/session_track_transaction_info_basic.test:25
SELECT @@session.session_track_transaction_info;
--#
-- source: suite/sys_vars/t/session_track_transaction_info_basic.test:27
SET SESSION session_track_transaction_info=0;
--#
-- source: suite/sys_vars/t/session_track_transaction_info_basic.test:30
SET SESSION session_track_transaction_info=1;
--#
-- source: suite/sys_vars/t/session_track_transaction_info_basic.test:33
SET SESSION session_track_transaction_info=2;
--#
-- source: suite/sys_vars/t/session_track_transaction_info_basic.test:36
SET SESSION session_track_transaction_info=DEFAULT;
--#
-- source: suite/sys_vars/t/session_track_transaction_info_basic.test:40
SET SESSION session_track_transaction_info=1.1;
--#
-- source: suite/sys_vars/t/session_track_transaction_info_basic.test:42
SET SESSION session_track_transaction_info='OFF';
--#
-- source: suite/sys_vars/t/session_track_transaction_info_basic.test:46
SET SESSION session_track_transaction_info='on';
--#
-- source: suite/sys_vars/t/session_track_transaction_info_basic.test:48
SET SESSION session_track_transaction_info='STATE';
--#
-- source: suite/sys_vars/t/session_track_transaction_info_basic.test:51
SET SESSION session_track_transaction_info='CHARACTERISTICS';
--#
-- source: suite/sys_vars/t/session_track_transaction_info_basic.test:60
SET         session_track_transaction_info='CHARACTERISTICS';
--#
-- source: suite/sys_vars/t/session_track_transaction_info_basic.test:63
SELECT @@session_track_transaction_info;
--#
-- source: suite/sys_vars/t/session_track_transaction_info_basic.test:73
SET SESSION session_track_transaction_info=@old_track_tx;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_basic.test:37
SET @start_value = @@global.sha256_password_proxy_users;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_basic.test:55
SELECT @@global.sha256_password_proxy_users = 0;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_basic.test:113
SET @@session.sha256_password_proxy_users = 0;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_basic.test:114
SELECT @@sha256_password_proxy_users;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_basic.test:121
SELECT IF(@@global.sha256_password_proxy_users, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='sha256_password_proxy_users';
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_basic.test:125
SELECT IF(@@sha256_password_proxy_users, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sha256_password_proxy_users';
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_basic.test:135
SELECT @@sha256_password_proxy_users = @@global.sha256_password_proxy_users;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_basic.test:144
SET sha256_password_proxy_users = 1;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_basic.test:147
SET local.sha256_password_proxy_users = 1;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_basic.test:149
SELECT local.sha256_password_proxy_users;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_basic.test:151
SET global.sha256_password_proxy_users = 1;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_basic.test:153
SELECT global.sha256_password_proxy_users;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_basic.test:155
SELECT sha256_password_proxy_users;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_basic.test:157
SELECT @@session.sha256_password_proxy_users;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_cmdl.test:33
CALL mtr.add_suppression("option 'sha256_password_proxy_users': boolean value '-1' was not recognized. Set to OFF.");
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_cmdl.test:41
CALL mtr.add_suppression("option 'sha256_password_proxy_users': boolean value '43698' was not recognized. Set to OFF.");
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_cmdl.test:49
CALL mtr.add_suppression("option 'sha256_password_proxy_users': boolean value 'TEST' was not recognized. Set to OFF.");
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_cmdl.test:58
CALL mtr.add_suppression("option 'sha256_password_proxy_users': boolean value ''test'' was not recognized. Set to OFF.");
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_cmdl.test:67
CALL mtr.add_suppression("option 'sha256_password_proxy_users': boolean value '' was not recognized. Set to OFF.");
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:31
SET @default_sha256_password_proxy_users = @@global.sha256_password_proxy_users;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:79
CREATE USER proxy_sha256@localhost IDENTIFIED WITH sha256_password;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:81
GRANT PROXY ON proxy_base@localhost TO proxy_sha256@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:84
CREATE USER proxy_none@localhost IDENTIFIED WITH sha256_password;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:91
CREATE USER proxy_sha256_1@localhost IDENTIFIED WITH sha256_password;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:92
GRANT DELETE ON *.* TO proxy_sha256_1@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:93
CREATE USER proxy_sha256_2@localhost IDENTIFIED WITH sha256_password;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:94
GRANT INSERT,DELETE ON *.* TO proxy_sha256_2@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:95
CREATE USER proxy_sha256_3@localhost IDENTIFIED WITH sha256_password;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:96
GRANT SELECT,DELETE ON *.* TO proxy_sha256_3@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:97
GRANT PROXY ON proxy_base_multi@localhost TO proxy_sha256_1@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:98
GRANT PROXY ON proxy_base_multi@localhost TO proxy_sha256_2@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:99
GRANT PROXY ON proxy_base_multi@localhost TO proxy_sha256_3@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:102
CREATE USER proxy_sha256_4@localhost IDENTIFIED WITH sha256_password;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:103
CREATE USER proxy_sha256_41@localhost IDENTIFIED WITH sha256_password;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:104
GRANT PROXY ON proxy_base@localhost TO proxy_sha256_4@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:105
GRANT PROXY ON proxy_base_multi@localhost TO proxy_sha256_4@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:106
GRANT INSERT ON *.* TO proxy_sha256_4@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:107
GRANT PROXY ON proxy_sha256_4@localhost TO proxy_sha256_41@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:108
GRANT UPDATE ON *.* TO proxy_sha256_41@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:123
ALTER USER 'proxy_sha256'@'localhost' IDENTIFIED BY 'testpw';
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:130
ALTER USER 'proxy_sha256'@'localhost' IDENTIFIED BY '';
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:216
GRANT PROXY ON ''@localhost TO proxy_sha256_1@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:224
REVOKE PROXY ON ''@localhost FROM proxy_sha256_1@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:289
SELECT CURRENT_USER() IN ('proxy_sha256_4@localhost');
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:324
DROP USER proxy_sha256@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:326
DROP USER proxy_sha256_1@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:327
DROP USER proxy_sha256_2@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:328
DROP USER proxy_sha256_3@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:329
DROP USER proxy_sha256_4@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:330
DROP USER proxy_sha256_41@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_log.test:55
GRANT CREATE ON *.* TO proxy_sha256@localhost;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_log.test:102
SELECT count(argument) FROM test_log
       WHERE argument LIKE '%proxy_sha256@localhost on test%';
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_log.test:104
SELECT count(argument) FROM test_log
        WHERE argument LIKE '%proxy_sha256@localhost as proxy_base on test%';
--#
-- source: suite/sys_vars/t/shared_memory_base_name_basic.test:6
select @@global.shared_memory_base_name;
--#
-- source: suite/sys_vars/t/shared_memory_base_name_basic.test:8
select @@session.shared_memory_base_name;
--#
-- source: suite/sys_vars/t/shared_memory_base_name_basic.test:10
show global variables like 'shared_memory_base_name';
--#
-- source: suite/sys_vars/t/shared_memory_base_name_basic.test:12
show session variables like 'shared_memory_base_name';
--#
-- source: suite/sys_vars/t/shared_memory_base_name_basic.test:15
select * from performance_schema.global_variables where variable_name='shared_memory_base_name';
--#
-- source: suite/sys_vars/t/shared_memory_base_name_basic.test:17
select * from performance_schema.session_variables where variable_name='shared_memory_base_name';
--#
-- source: suite/sys_vars/t/shared_memory_base_name_basic.test:26
set session shared_memory_base_name=1;
--#
-- source: suite/sys_vars/t/shared_memory_basic.test:5
select @@global.shared_memory;
--#
-- source: suite/sys_vars/t/shared_memory_basic.test:7
select @@session.shared_memory;
--#
-- source: suite/sys_vars/t/shared_memory_basic.test:8
show global variables like 'shared_memory';
--#
-- source: suite/sys_vars/t/shared_memory_basic.test:9
show session variables like 'shared_memory';
--#
-- source: suite/sys_vars/t/shared_memory_basic.test:11
select * from performance_schema.global_variables where variable_name='shared_memory';
--#
-- source: suite/sys_vars/t/shared_memory_basic.test:12
select * from performance_schema.session_variables where variable_name='shared_memory';
--#
-- source: suite/sys_vars/t/shared_memory_basic.test:21
set session shared_memory=1;
--#
-- source: suite/sys_vars/t/show_create_table_skip_secondary_engine_basic.test:6
select @@session.show_create_table_skip_secondary_engine;
--#
-- source: suite/sys_vars/t/show_create_table_verbosity_basic.test:4
SELECT @@session.show_create_table_verbosity;
--#
-- source: suite/sys_vars/t/show_create_table_verbosity_basic.test:5
SHOW SESSION VARIABLES LIKE 'show_create_table_verbosity';
--#
-- source: suite/sys_vars/t/show_create_table_verbosity_basic.test:7
SELECT * FROM performance_schema.session_variables WHERE variable_name='show_create_table_verbosity';
--#
-- source: suite/sys_vars/t/show_create_table_verbosity_basic.test:11
SELECT @@global.show_create_table_verbosity;
--#
-- source: suite/sys_vars/t/show_create_table_verbosity_basic.test:12
SHOW GLOBAL VARIABLES LIKE 'show_create_table_verbosity';
--#
-- source: suite/sys_vars/t/show_create_table_verbosity_basic.test:14
SELECT * FROM performance_schema.global_variables WHERE variable_name='show_create_table_verbosity';
--#
-- source: suite/sys_vars/t/show_create_table_verbosity_basic.test:19
SET SESSION show_create_table_verbosity= ON;
--#
-- source: suite/sys_vars/t/show_create_table_verbosity_basic.test:22
SET SESSION show_create_table_verbosity= OFF;
--#
-- source: suite/sys_vars/t/show_create_table_verbosity_basic.test:25
SET SESSION show_create_table_verbosity= 1;
--#
-- source: suite/sys_vars/t/show_create_table_verbosity_basic.test:28
SET SESSION show_create_table_verbosity= 0;
--#
-- source: suite/sys_vars/t/show_create_table_verbosity_basic.test:32
SET SESSION show_create_table_verbosity= DEFAULT;
--#
-- source: suite/sys_vars/t/show_create_table_verbosity_basic.test:37
SET SESSION show_create_table_verbosity= 2;
--#
-- source: suite/sys_vars/t/show_create_table_verbosity_basic.test:41
SET show_create_table_verbosity= 1;
--#
-- source: suite/sys_vars/t/show_create_table_verbosity_basic.test:44
SELECT @@show_create_table_verbosity;
--#
-- source: suite/sys_vars/t/show_gipk_in_create_table_and_information_schema_basic.test:9
SET @saved_global_show_gipk_in_create_table_and_information_schema =
       @@global.show_gipk_in_create_table_and_information_schema;
--#
-- source: suite/sys_vars/t/show_gipk_in_create_table_and_information_schema_basic.test:87
SET SESSION show_gipk_in_create_table_and_information_schema=ON;
--#
-- source: suite/sys_vars/t/show_gipk_in_create_table_and_information_schema_basic.test:93
SET SESSION show_gipk_in_create_table_and_information_schema = ON;
--#
-- source: suite/sys_vars/t/skip_external_locking_basic.test:4
select @@global.skip_external_locking;
--#
-- source: suite/sys_vars/t/skip_external_locking_basic.test:6
select @@session.skip_external_locking;
--#
-- source: suite/sys_vars/t/skip_external_locking_basic.test:7
show global variables like 'skip_external_locking';
--#
-- source: suite/sys_vars/t/skip_external_locking_basic.test:8
show session variables like 'skip_external_locking';
--#
-- source: suite/sys_vars/t/skip_external_locking_basic.test:10
select * from performance_schema.global_variables where variable_name='skip_external_locking';
--#
-- source: suite/sys_vars/t/skip_external_locking_basic.test:11
select * from performance_schema.session_variables where variable_name='skip_external_locking';
--#
-- source: suite/sys_vars/t/skip_external_locking_basic.test:20
set session skip_external_locking=1;
--#
-- source: suite/sys_vars/t/skip_networking_basic.test:4
select @@global.skip_networking;
--#
-- source: suite/sys_vars/t/skip_networking_basic.test:6
select @@session.skip_networking;
--#
-- source: suite/sys_vars/t/skip_networking_basic.test:7
show global variables like 'skip_networking';
--#
-- source: suite/sys_vars/t/skip_networking_basic.test:8
show session variables like 'skip_networking';
--#
-- source: suite/sys_vars/t/skip_networking_basic.test:10
select * from performance_schema.global_variables where variable_name='skip_networking';
--#
-- source: suite/sys_vars/t/skip_networking_basic.test:11
select * from performance_schema.session_variables where variable_name='skip_networking';
--#
-- source: suite/sys_vars/t/skip_networking_basic.test:20
set session skip_networking=1;
--#
-- source: suite/sys_vars/t/skip_replica_start.test:137
GRANT SYSTEM_VARIABLES_ADMIN, PERSIST_RO_VARIABLES_ADMIN ON *.* TO user1@'%';
--#
-- source: suite/sys_vars/t/skip_show_database_basic.test:4
select @@global.skip_show_database;
--#
-- source: suite/sys_vars/t/skip_show_database_basic.test:6
select @@session.skip_show_database;
--#
-- source: suite/sys_vars/t/skip_show_database_basic.test:7
show global variables like 'skip_show_database';
--#
-- source: suite/sys_vars/t/skip_show_database_basic.test:8
show session variables like 'skip_show_database';
--#
-- source: suite/sys_vars/t/skip_show_database_basic.test:10
select * from performance_schema.global_variables where variable_name='skip_show_database';
--#
-- source: suite/sys_vars/t/skip_show_database_basic.test:11
select * from performance_schema.session_variables where variable_name='skip_show_database';
--#
-- source: suite/sys_vars/t/skip_show_database_basic.test:20
set session skip_show_database=1;
--#
-- source: suite/sys_vars/t/slow_launch_time_basic.test:36
SET @start_value = @@global.slow_launch_time;
--#
-- source: suite/sys_vars/t/slow_launch_time_basic.test:47
SELECT @@global.slow_launch_time;
--#
-- source: suite/sys_vars/t/slow_launch_time_basic.test:56
SELECT @@global.slow_launch_time = 2;
--#
-- source: suite/sys_vars/t/slow_launch_time_basic.test:108
SET @@session.slow_launch_time = 0;
--#
-- source: suite/sys_vars/t/slow_launch_time_basic.test:109
SELECT @@slow_launch_time;
--#
-- source: suite/sys_vars/t/slow_launch_time_basic.test:118
SELECT @@global.slow_launch_time = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='slow_launch_time';
--#
-- source: suite/sys_vars/t/slow_launch_time_basic.test:122
SELECT @@slow_launch_time = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='slow_launch_time';
--#
-- source: suite/sys_vars/t/slow_launch_time_basic.test:145
SELECT @@slow_launch_time = @@global.slow_launch_time;
--#
-- source: suite/sys_vars/t/slow_launch_time_basic.test:154
SET slow_launch_time = 1;
--#
-- source: suite/sys_vars/t/slow_launch_time_basic.test:157
SET local.slow_launch_time = 1;
--#
-- source: suite/sys_vars/t/slow_launch_time_basic.test:159
SELECT local.slow_launch_time;
--#
-- source: suite/sys_vars/t/slow_launch_time_basic.test:161
SET global.slow_launch_time = 1;
--#
-- source: suite/sys_vars/t/slow_launch_time_basic.test:163
SELECT global.slow_launch_time;
--#
-- source: suite/sys_vars/t/slow_launch_time_basic.test:165
SELECT slow_launch_time;
--#
-- source: suite/sys_vars/t/slow_launch_time_basic.test:167
SELECT @@session.slow_launch_time;
--#
-- source: suite/sys_vars/t/slow_launch_time_func.test:36
SET @global_slow_launch_time = @@GLOBAL.slow_launch_time;
--#
-- source: suite/sys_vars/t/slow_launch_time_func.test:47
SELECT @@GLOBAL.slow_launch_time;
--#
-- source: suite/sys_vars/t/slow_query_log_basic.test:37
SET @start_value = @@global.slow_query_log;
--#
-- source: suite/sys_vars/t/slow_query_log_basic.test:47
SELECT @@global.slow_query_log = 0;
--#
-- source: suite/sys_vars/t/slow_query_log_basic.test:56
SELECT @@global.slow_query_log;
--#
-- source: suite/sys_vars/t/slow_query_log_basic.test:97
SET @@session.slow_query_log = OFF;
--#
-- source: suite/sys_vars/t/slow_query_log_basic.test:99
SELECT @@session.slow_query_log;
--#
-- source: suite/sys_vars/t/slow_query_log_basic.test:108
SELECT IF(@@global.slow_query_log, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='slow_query_log';
--#
-- source: suite/sys_vars/t/slow_query_log_basic.test:141
SELECT @@slow_query_log = @@global.slow_query_log;
--#
-- source: suite/sys_vars/t/slow_query_log_basic.test:148
SET slow_query_log = ON;
--#
-- source: suite/sys_vars/t/slow_query_log_basic.test:150
SET local.slow_query_log = OFF;
--#
-- source: suite/sys_vars/t/slow_query_log_basic.test:152
SELECT local.slow_query_log;
--#
-- source: suite/sys_vars/t/slow_query_log_basic.test:154
SET global.slow_query_log = ON;
--#
-- source: suite/sys_vars/t/slow_query_log_basic.test:156
SELECT global.slow_query_log;
--#
-- source: suite/sys_vars/t/slow_query_log_basic.test:158
SELECT slow_query_log;
--#
-- source: suite/sys_vars/t/slow_query_log_file_basic.test:38
SET @start_value = @@global.slow_query_log_file;
--#
-- source: suite/sys_vars/t/slow_query_log_file_basic.test:46
SET @a=concat(left(@@hostname, instr(concat(@@hostname, '.'), '.')-1), '-slow.log');
--#
-- source: suite/sys_vars/t/slow_query_log_file_basic.test:47
SELECT RIGHT(@@global.slow_query_log_file, length(@a)) = @a;
--#
-- source: suite/sys_vars/t/slow_query_log_file_basic.test:66
SELECT @@global.slow_query_log_file = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='slow_query_log_file';
--#
-- source: suite/sys_vars/t/slow_query_log_func.test:2
SET @global_slow_query_log = @@global.slow_query_log;
--#
-- source: suite/sys_vars/t/slow_query_log_func.test:3
SET @global_log_output = @@global.log_output;
--#
-- source: suite/sys_vars/t/slow_query_log_func.test:8
SET @@session.long_query_time=1;
--#
-- source: suite/sys_vars/t/slow_query_log_func.test:32
SELECT count(*) > 0 FROM mysql.slow_log WHERE sql_text LIKE '% bug53630';
--#
-- source: suite/sys_vars/t/slow_query_log_func.test:33
SELECT thread_id - connection_id() FROM mysql.slow_log
                                   WHERE sql_text LIKE '% bug53630'
                                   ORDER BY start_time DESC LIMIT 1;
--#
-- source: suite/sys_vars/t/slow_query_log_func_myisam.test:23
CREATE TABLE t1 (c0 INT PRIMARY KEY AUTO_INCREMENT, c1 TIMESTAMP, c2 TIMESTAMP);
--#
-- source: suite/sys_vars/t/socket_basic.test:5
select @@global.socket;
--#
-- source: suite/sys_vars/t/socket_basic.test:7
select @@session.socket;
--#
-- source: suite/sys_vars/t/socket_basic.test:9
show global variables like 'socket';
--#
-- source: suite/sys_vars/t/socket_basic.test:11
show session variables like 'socket';
--#
-- source: suite/sys_vars/t/socket_basic.test:14
select * from performance_schema.global_variables where variable_name='socket';
--#
-- source: suite/sys_vars/t/socket_basic.test:16
select * from performance_schema.session_variables where variable_name='socket';
--#
-- source: suite/sys_vars/t/socket_basic.test:25
set session socket=1;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:50
SET @start_global_value = @@global.sort_buffer_size;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:51
SET @start_session_value = @@session.sort_buffer_size;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:63
SET @@session.sort_buffer_size = 2000;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:64
SET @@session.sort_buffer_size = DEFAULT;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:66
SELECT @@session.sort_buffer_size;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:119
SET @@session.sort_buffer_size = 32768;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:122
SET @@session.sort_buffer_size = 32777;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:125
SET @@session.sort_buffer_size = 4294967295;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:127
SET @@session.sort_buffer_size = 4294967294;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:133
SET @@session.sort_buffer_size = 18446744073709551615;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:177
SET @@session.sort_buffer_size = 32767;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:180
SET @@session.sort_buffer_size = -2;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:184
SET @@session.sort_buffer_size = 65530.34;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:187
SET @@session.sort_buffer_size = test;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:191
SET @@session.sort_buffer_size = 4294967296;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:194
SET @@session.sort_buffer_size = 42949672950;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:201
SET @@session.sort_buffer_size = 18446744073709551616;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:211
SELECT @@global.sort_buffer_size = VARIABLE_VALUE FROM 
       performance_schema.global_variables WHERE VARIABLE_NAME='sort_buffer_size';
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:241
SELECT @@sort_buffer_size = @@global.sort_buffer_size;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:248
SET @@sort_buffer_size = 9000;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:249
SELECT @@sort_buffer_size = @@local.sort_buffer_size;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:250
SELECT @@local.sort_buffer_size = @@session.sort_buffer_size;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:258
SET sort_buffer_size = 9100;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:260
SELECT @@sort_buffer_size;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:262
SELECT local.sort_buffer_size;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:264
SELECT session.sort_buffer_size;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:266
SELECT sort_buffer_size = @@session.sort_buffer_size;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:274
SET @@session.sort_buffer_size = @start_session_value;
--#
-- source: suite/sys_vars/t/sql_auto_is_null_basic.test:30
SELECT @@session.sql_auto_is_null;
--#
-- source: suite/sys_vars/t/sql_auto_is_null_basic.test:37
SET @@session.sql_auto_is_null=1;
--#
-- source: suite/sys_vars/t/sql_auto_is_null_basic.test:46
SELECT IF(@@session.sql_auto_is_null, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sql_auto_is_null';
--#
-- source: suite/sys_vars/t/sql_auto_is_null_basic.test:50
SELECT VARIABLE_VALUE FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sql_auto_is_null';
--#
-- source: suite/sys_vars/t/sql_auto_is_null_basic.test:59
SELECT @@sql_auto_is_null;
--#
-- source: suite/sys_vars/t/sql_auto_is_null_basic.test:60
SELECT @@local.sql_auto_is_null;
--#
-- source: suite/sys_vars/t/sql_auto_is_null_basic.test:63
SELECT @@global.sql_auto_is_null;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:37
SET @session_start_value = @@session.sql_big_selects;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:45
SET @@session.sql_big_selects = 0;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:46
SET @@session.sql_big_selects = DEFAULT;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:55
SET sql_big_selects = 1;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:56
SELECT @@sql_big_selects;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:59
SELECT session.sql_big_selects;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:62
SELECT local.sql_big_selects;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:64
SET session sql_big_selects = 0;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:75
SET @@session.sql_big_selects = 1;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:85
SET @@session.sql_big_selects = -1;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:87
SET @@session.sql_big_selects = 2;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:89
SET @@session.sql_big_selects = "T";
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:91
SET @@session.sql_big_selects = "Y";
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:97
SET @@session.sql_big_selects = OF;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:103
SET @@session.sql_big_selects = NO;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:112
SELECT @@global.sql_big_selects;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:121
SELECT count(VARIABLE_VALUE) 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='sql_big_selects';
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:132
SELECT IF(@@session.sql_big_selects, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sql_big_selects';
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:139
SELECT VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sql_big_selects';
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:149
SET @@session.sql_big_selects = OFF;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:151
SET @@session.sql_big_selects = ON;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:159
SET @@session.sql_big_selects = TRUE;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:161
SET @@session.sql_big_selects = FALSE;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:168
SET @@session.sql_big_selects = @session_start_value;
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:32
SET @session_sql_big_selects = @@SESSION.sql_big_selects;
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:33
SET @session_max_join_size = @@SESSION.max_join_size;
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:34
SET @global_max_join_size = @@GLOBAL.max_join_size;
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:37
SET MAX_JOIN_SIZE=9;
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:43
CREATE TEMPORARY TABLE t1(a varchar(20) not null, b varchar(20));
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:44
CREATE TEMPORARY TABLE t2(a varchar(20) null, b varchar(20));
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:46
INSERT INTO t1 VALUES('aa','bb');
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:47
INSERT INTO t1 VALUES('aa1','bb');
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:48
INSERT INTO t1 VALUES('aa2','bb');
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:49
INSERT INTO t1 VALUES('aa3','bb');
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:50
INSERT INTO t1 VALUES('aa4','bb');
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:52
INSERT INTO t2 VALUES('aa','bb');
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:53
INSERT INTO t2 VALUES('aa1','bb');
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:54
INSERT INTO t2 VALUES('aa2','bb');
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:55
INSERT INTO t2 VALUES('aa3','bb');
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:56
INSERT INTO t2 VALUES('aa4','bb');
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:67
SELECT * FROM t1 INNER JOIN t2 ON t1.a = t2.a;
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:75
SET SESSION SQL_BIG_SELECTS = 1;
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:80
SET SESSION SQL_BIG_SELECTS = 0;
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:83
DELETE FROM t2 WHERE a = 'aa4';
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:99
SELECT @@SESSION.sql_big_selects;
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:101
SET SESSION sql_big_selects = 0;
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:112
SET SESSION sql_big_selects = 1;
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:138
SET @@SESSION.sql_big_selects = @session_sql_big_selects;
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:139
SET @@SESSION.max_join_size = @session_max_join_size;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:37
SET @session_start_value = @@session.sql_buffer_result;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:45
SET @@session.sql_buffer_result = 0;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:46
SET @@session.sql_buffer_result = DEFAULT;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:47
SELECT @@session.sql_buffer_result;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:49
SET @@session.sql_buffer_result = 1;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:59
SET sql_buffer_result = 1;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:63
SELECT session.sql_buffer_result;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:66
SELECT local.sql_buffer_result;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:68
SET session sql_buffer_result = 0;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:89
SET @@session.sql_buffer_result = -1;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:91
SET @@session.sql_buffer_result = 2;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:93
SET @@session.sql_buffer_result = "TRU";
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:96
SET @@session.sql_buffer_result = 0.4;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:103
SET @@session.sql_buffer_result = OF;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:109
SET @@session.sql_buffer_result = NO;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:118
SELECT @@global.sql_buffer_result;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:128
SELECT count(VARIABLE_VALUE) 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='sql_buffer_result';
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:139
SELECT IF(@@session.sql_buffer_result, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sql_buffer_result';
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:145
SELECT VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sql_buffer_result';
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:155
SET @@session.sql_buffer_result = OFF;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:157
SET @@session.sql_buffer_result = ON;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:165
SET @@session.sql_buffer_result = TRUE;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:167
SET @@session.sql_buffer_result = FALSE;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:174
SET @@session.sql_buffer_result = @session_start_value;
--#
-- source: suite/sys_vars/t/sql_buffer_result_func.test:31
SET @original_sql_buffer_result = @@sql_buffer_result;
--#
-- source: suite/sys_vars/t/sql_buffer_result_func.test:37
CREATE TEMPORARY TABLE t1(a varchar(20), b varchar(20));
--#
-- source: suite/sys_vars/t/sql_buffer_result_func.test:50
SET SESSION sql_buffer_result = 1;
--#
-- source: suite/sys_vars/t/sql_buffer_result_func.test:70
SET SESSION sql_buffer_result = 0;
--#
-- source: suite/sys_vars/t/sql_buffer_result_func.test:90
SELECT @@SESSION.sql_buffer_result;
--#
-- source: suite/sys_vars/t/sql_buffer_result_func.test:93
SET SESSION sql_buffer_result = FALSE;
--#
-- source: suite/sys_vars/t/sql_buffer_result_func.test:104
SET SESSION sql_buffer_result = TRUE;
--#
-- source: suite/sys_vars/t/sql_buffer_result_func.test:131
SET @@sql_buffer_result = @original_sql_buffer_result;
--#
-- source: suite/sys_vars/t/sql_generate_invisible_primary_key_basic.test:9
SET @saved_global_sql_generate_invisible_primary_key =  @@global.sql_generate_invisible_primary_key;
--#
-- source: suite/sys_vars/t/sql_generate_invisible_primary_key_basic.test:93
GRANT SESSION_VARIABLES_ADMIN ON *.* TO user1@'%';
--#
-- source: suite/sys_vars/t/sql_log_bin_basic.test:37
SET @session_start_value = @@session.sql_log_bin;
--#
-- source: suite/sys_vars/t/sql_log_bin_basic.test:46
SET @@session.sql_log_bin = DEFAULT;
--#
-- source: suite/sys_vars/t/sql_log_bin_basic.test:60
SELECT @@sql_log_bin;
--#
-- source: suite/sys_vars/t/sql_log_bin_basic.test:63
SELECT session.sql_log_bin;
--#
-- source: suite/sys_vars/t/sql_log_bin_basic.test:66
SELECT local.sql_log_bin;
--#
-- source: suite/sys_vars/t/sql_log_bin_basic.test:68
SET session sql_log_bin = 0;
--#
-- source: suite/sys_vars/t/sql_log_bin_basic.test:89
SET @@session.sql_log_bin = -1;
--#
-- source: suite/sys_vars/t/sql_log_bin_basic.test:91
SET @@session.sql_log_bin = 2;
--#
-- source: suite/sys_vars/t/sql_log_bin_basic.test:93
SET @@session.sql_log_bin = "T";
--#
-- source: suite/sys_vars/t/sql_log_bin_basic.test:95
SET @@session.sql_log_bin = "Y";
--#
-- source: suite/sys_vars/t/sql_log_bin_basic.test:101
SET @@session.sql_log_bin = OF;
--#
-- source: suite/sys_vars/t/sql_log_bin_basic.test:107
SET @@session.sql_log_bin = NO;
--#
-- source: suite/sys_vars/t/sql_log_bin_basic.test:117
SELECT @@global.sql_log_bin;
--#
-- source: suite/sys_vars/t/sql_log_bin_basic.test:131
SELECT count(VARIABLE_VALUE) FROM performance_schema.global_variables WHERE VARIABLE_NAME='sql_log_bin';
--#
-- source: suite/sys_vars/t/sql_log_bin_basic.test:140
SELECT IF(@@session.sql_log_bin, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sql_log_bin';
--#
-- source: suite/sys_vars/t/sql_log_bin_basic.test:146
SELECT VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sql_log_bin';
--#
-- source: suite/sys_vars/t/sql_log_bin_basic.test:166
SET @@session.sql_log_bin = TRUE;
--#
-- source: suite/sys_vars/t/sql_log_bin_basic.test:168
SET @@session.sql_log_bin = FALSE;
--#
-- source: suite/sys_vars/t/sql_log_bin_basic.test:175
SET @@session.sql_log_bin = @session_start_value;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:36
SET @session_start_value = @@session.sql_log_off;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:44
SET @@session.sql_log_off = 0;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:45
SET @@session.sql_log_off = DEFAULT;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:46
SELECT @@session.sql_log_off;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:48
SET @@session.sql_log_off = 1;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:58
SET sql_log_off = 1;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:62
SELECT session.sql_log_off;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:65
SELECT local.sql_log_off;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:67
SET session sql_log_off = 0;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:88
SET @@session.sql_log_off = -1;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:90
SET @@session.sql_log_off = 2;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:92
SET @@session.sql_log_off = "T";
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:94
SET @@session.sql_log_off = "Y";
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:100
SET @@session.sql_log_off = OF;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:106
SET @@session.sql_log_off = NO;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:115
SELECT @@global.sql_log_off;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:125
SELECT count(VARIABLE_VALUE) 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='sql_log_off';
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:136
SELECT IF(@@session.sql_log_off, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sql_log_off';
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:142
SELECT VARIABLE_VALUE
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sql_log_off';
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:154
SET @@session.sql_log_off = ON;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:162
SET @@session.sql_log_off = TRUE;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:164
SET @@session.sql_log_off = FALSE;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:171
SET @@session.sql_log_off = @session_start_value;
--#
-- source: suite/sys_vars/t/sql_log_off_func.test:28
SET @default_sql_log_off = @@sql_log_off;
--#
-- source: suite/sys_vars/t/sql_log_off_func.test:40
INSERT INTO t1 VALUES('aa5','bb');
--#
-- source: suite/sys_vars/t/sql_log_off_func.test:47
SET SESSION sql_log_off = ON;
--#
-- source: suite/sys_vars/t/sql_log_off_func.test:49
UPDATE t1 SET a = 'aa1-updated' WHERE a = 'aa1';
--#
-- source: suite/sys_vars/t/sql_log_off_func.test:52
SELECT argument FROM mysql.general_log WHERE argument = 'UPDATE t1 SET a = \'aa1-updated\' WHERE a = \'aa1\'';
--#
-- source: suite/sys_vars/t/sql_log_off_func.test:59
SET SESSION sql_log_off = OFF;
--#
-- source: suite/sys_vars/t/sql_log_off_func.test:63
UPDATE t1 SET a = 'aa1' WHERE a = 'aa1-updated';
--#
-- source: suite/sys_vars/t/sql_log_off_func.test:67
SELECT argument FROM mysql.general_log WHERE argument = 'UPDATE t1 SET a = \'aa1\' WHERE a = \'aa1-updated\'';
--#
-- source: suite/sys_vars/t/sql_log_off_func.test:78
SELECT @@SESSION.sql_log_off;
--#
-- source: suite/sys_vars/t/sql_log_off_func.test:81
SET SESSION sql_log_off = FALSE;
--#
-- source: suite/sys_vars/t/sql_log_off_func.test:90
SET SESSION sql_log_off = TRUE;
--#
-- source: suite/sys_vars/t/sql_log_off_func.test:113
SET SESSION sql_log_off = @default_sql_log_off;
--#
-- source: suite/sys_vars/t/sql_low_priority_updates_func.test:44
SET @global_low_priority_updates = @@GLOBAL.low_priority_updates;
--#
-- source: suite/sys_vars/t/sql_low_priority_updates_func.test:45
SET @session_low_priority_updates = @@SESSION.low_priority_updates;
--#
-- source: suite/sys_vars/t/sql_low_priority_updates_func.test:61
SET SESSION low_priority_updates = ON;
--#
-- source: suite/sys_vars/t/sql_low_priority_updates_func.test:70
INSERT INTO t1 VALUES('2');
--#
-- source: suite/sys_vars/t/sql_low_priority_updates_func.test:71
INSERT INTO t1 VALUES('3');
--#
-- source: suite/sys_vars/t/sql_low_priority_updates_func.test:72
INSERT INTO t1 VALUES('4');
--#
-- source: suite/sys_vars/t/sql_low_priority_updates_func.test:73
INSERT INTO t1 VALUES('5');
--#
-- source: suite/sys_vars/t/sql_low_priority_updates_func.test:74
INSERT INTO t1 VALUES('6');
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:41
SET @global_start_value = @@global.sql_mode;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:44
SET @session_start_value = @@session.sql_mode;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:56
SET @@session.sql_mode = ANSI;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:57
SET @@session.sql_mode = DEFAULT;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:76
SET @@session.sql_mode = NULL;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:78
SET @@session.sql_mode = '';
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:81
SET @@session.sql_mode = ' ';
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:143
SET @@session.sql_mode = STRICT_TRANS_TABLES;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:145
SET @@session.sql_mode = TRADITIONAL;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:147
SET @@session.sql_mode = ALLOW_INVALID_DATES;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:149
SET @@session.sql_mode = ANSI_QUOTES;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:151
SET @@session.sql_mode = ERROR_FOR_DIVISION_BY_ZERO;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:153
SET @@session.sql_mode = HIGH_NOT_PRECEDENCE;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:155
SET @@session.sql_mode = IGNORE_SPACE;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:157
SET @@session.sql_mode = NO_AUTO_VALUE_ON_ZERO;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:159
SET @@session.sql_mode = NO_BACKSLASH_ESCAPES;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:161
SET @@session.sql_mode = NO_DIR_IN_CREATE;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:163
SET @@session.sql_mode = NO_ENGINE_SUBSTITUTION;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:165
SET @@session.sql_mode = NO_UNSIGNED_SUBTRACTION;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:167
SET @@session.sql_mode = NO_ZERO_DATE;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:169
SET @@session.sql_mode = NO_ZERO_IN_DATE;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:171
SET @@session.sql_mode = ONLY_FULL_GROUP_BY;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:173
SET @@session.sql_mode = PIPES_AS_CONCAT;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:175
SET @@session.sql_mode = REAL_AS_FLOAT;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:177
SET @@session.sql_mode = STRICT_ALL_TABLES;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:185
SET @@session.sql_mode = OFF;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:212
SET @@session.sql_mode = -1;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:214
SET @@session.sql_mode = ANSI_SINGLE_QUOTES;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:216
SET @@session.sql_mode = 'ON';
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:218
SET @@session.sql_mode = 'OF';
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:220
SET @@session.sql_mode = DISABLE;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:229
SELECT @@session.sql_mode = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sql_mode';
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:240
SELECT @@global.sql_mode = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='sql_mode';
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:288
SET sql_mode = 'ANSI';
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:291
SET session.sql_mode = 'ANSI';
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:293
SET global.sql_mode = 'ANSI';
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:295
SET session sql_mode = 1;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:306
SET @@session.sql_mode = 'TRADITIONAL,ALLOW_INVALID_DATES,ANSI_QUOTES';
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:314
SET @@session.sql_mode = 'ERROR_FOR_DIVISION_BY_ZERO,FOOBAR,IGNORE_SPACE';
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:317
SET @@sql_mode=',';
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:319
SET @@sql_mode=',,,,ANSI_QUOTES,,,';
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:322
SET @@sql_mode=',,,,FOOBAR,,,,,';
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:330
SET @@session.sql_mode= cast(pow(2,0) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:335
SET @@session.sql_mode= cast(pow(2,1) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:340
SET @@session.sql_mode= cast(pow(2,2) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:345
SET @@session.sql_mode= cast(pow(2,3) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:350
SET @@session.sql_mode= cast(pow(2,4) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:355
SET @@session.sql_mode= cast(pow(2,5) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:360
SET @@session.sql_mode= cast(pow(2,6) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:365
SET @@session.sql_mode= cast(pow(2,7) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:371
SET @@session.sql_mode= cast(pow(2,8) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:378
SET @@session.sql_mode= cast(pow(2,9) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:385
SET @@session.sql_mode= cast(pow(2,10) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:392
SET @@session.sql_mode= cast(pow(2,11) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:399
SET @@session.sql_mode= cast(pow(2,12) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:406
SET @@session.sql_mode= cast(pow(2,13) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:413
SET @@session.sql_mode= cast(pow(2,14) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:420
SET @@session.sql_mode= cast(pow(2,15) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:427
SET @@session.sql_mode= cast(pow(2,16) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:434
SET @@session.sql_mode= cast(pow(2,17) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:440
SET @@session.sql_mode= cast(pow(2,18) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:445
SET @@session.sql_mode= cast(pow(2,19) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:450
SET @@session.sql_mode= cast(pow(2,20) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:455
SET @@session.sql_mode= cast(pow(2,21) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:460
SET @@session.sql_mode= cast(pow(2,22) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:465
SET @@session.sql_mode= cast(pow(2,23) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:470
SET @@session.sql_mode= cast(pow(2,24) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:475
SET @@session.sql_mode= cast(pow(2,25) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:480
SET @@session.sql_mode= cast(pow(2,26) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:485
SET @@session.sql_mode= cast(pow(2,27) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:491
SET @@session.sql_mode= cast(pow(2,28) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:497
SET @@session.sql_mode= cast(pow(2,29) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:502
SET @@session.sql_mode= cast(pow(2,30) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:507
SET @@session.sql_mode= cast(pow(2,31) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:512
SET @@session.sql_mode= cast(pow(2,32) as unsigned integer);
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:522
SET @@session.sql_mode = 0;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:525
CREATE TRIGGER trg1 BEFORE INSERT ON t1 FOR EACH ROW SET @@session.sql_mode=1436549152;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:526
CREATE PROCEDURE p1() SET @@session.sql_mode=1436549152;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:531
SET @@session.sql_mode=1436549152;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:544
SET @session_pseudo_replica_mode = @@session.pseudo_replica_mode;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:569
SET @@session.pseudo_replica_mode = @session_pseudo_replica_mode;
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:579
SET @@session.sql_mode = @session_start_value;
--#
-- source: suite/sys_vars/t/sql_mode_func.test:38
SET @sql_mode_session = @@SESSION.sql_mode;
--#
-- source: suite/sys_vars/t/sql_mode_func.test:39
SET @sql_mode_global = @@GLOBAL.sql_mode;
--#
-- source: suite/sys_vars/t/sql_mode_func.test:55
SET SESSION sql_mode = ANSI;
--#
-- source: suite/sys_vars/t/sql_mode_func.test:57
SELECT @@SESSION.sql_mode;
--#
-- source: suite/sys_vars/t/sql_mode_func.test:59
INSERT INTO t1 VALUES('t1a1','t1b1');
--#
-- source: suite/sys_vars/t/sql_mode_func.test:60
INSERT INTO t1 VALUES('t1a2','t1b2');
--#
-- source: suite/sys_vars/t/sql_mode_func.test:61
INSERT INTO t1 VALUES('t1a3','t1b3');
--#
-- source: suite/sys_vars/t/sql_mode_func.test:62
INSERT INTO t1 VALUES('t1a4','t1b4');
--#
-- source: suite/sys_vars/t/sql_mode_func.test:64
INSERT INTO t2 VALUES('t2a1','t2b1');
--#
-- source: suite/sys_vars/t/sql_mode_func.test:65
INSERT INTO t2 VALUES('t2a2','t2b2');
--#
-- source: suite/sys_vars/t/sql_mode_func.test:66
INSERT INTO t2 VALUES('t2a3','t2b3');
--#
-- source: suite/sys_vars/t/sql_mode_func.test:67
INSERT INTO t2 VALUES('t2a4','t2b4');
--#
-- source: suite/sys_vars/t/sql_mode_func.test:70
SELECT * FROM t1 WHERE t1.a IN (SELECT MAX(t1.b) FROM t2);
--#
-- source: suite/sys_vars/t/sql_mode_func.test:77
SET SESSION sql_mode = @sql_mode_session;
--#
-- source: suite/sys_vars/t/sql_mode_func.test:89
SET SESSION sql_mode = STRICT_TRANS_TABLES;
--#
-- source: suite/sys_vars/t/sql_mode_func.test:98
INSERT INTO t2 VALUES(NULL,'t2b1');
--#
-- source: suite/sys_vars/t/sql_mode_func.test:107
SELECT * FROM t1 WHERE a = 't2a2';
--#
-- source: suite/sys_vars/t/sql_mode_func.test:123
SET SESSION sql_mode = TRADITIONAL;
--#
-- source: suite/sys_vars/t/sql_mode_func.test:159
SET SESSION sql_mode = 'TRADITIONAL';
--#
-- source: suite/sys_vars/t/sql_mode_func.test:169
SET SESSION sql_mode = 'ANSI';
--#
-- source: suite/sys_vars/t/sql_mode_func.test:182
SELECT @@GLOBAL.sql_mode;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:37
SET @session_start_value = @@session.sql_notes;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:46
SET @@session.sql_notes = 0;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:47
SET @@session.sql_notes = DEFAULT;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:48
SELECT @@session.sql_notes;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:50
SET @@session.sql_notes = 1;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:60
SET sql_notes = 1;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:64
SELECT session.sql_notes;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:67
SELECT local.sql_notes;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:69
SET session sql_notes = 0;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:90
SET @@session.sql_notes = -1;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:92
SET @@session.sql_notes = 2;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:94
SET @@session.sql_notes = "T";
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:96
SET @@session.sql_notes = "Y";
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:102
SET @@session.sql_notes = OF;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:108
SET @@session.sql_notes = NO;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:117
SELECT @@global.sql_notes;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:127
SELECT count(VARIABLE_VALUE) FROM performance_schema.global_variables WHERE VARIABLE_NAME='sql_notes';
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:136
SELECT IF(@@session.sql_notes, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sql_notes';
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:142
SELECT VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sql_notes';
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:152
SET @@session.sql_notes = OFF;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:154
SET @@session.sql_notes = ON;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:162
SET @@session.sql_notes = TRUE;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:164
SET @@session.sql_notes = FALSE;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:171
SET @@session.sql_notes = @session_start_value;
--#
-- source: suite/sys_vars/t/sql_notes_func.test:31
SET @default_sql_notes = @@sql_notes;
--#
-- source: suite/sys_vars/t/sql_notes_func.test:38
SET SESSION sql_notes = ON;
--#
-- source: suite/sys_vars/t/sql_notes_func.test:62
SET SESSION sql_notes = OFF;
--#
-- source: suite/sys_vars/t/sql_notes_func.test:91
SELECT @@SESSION.sql_notes;
--#
-- source: suite/sys_vars/t/sql_notes_func.test:94
SET SESSION sql_notes = FALSE;
--#
-- source: suite/sys_vars/t/sql_notes_func.test:104
SET SESSION sql_notes = TRUE;
--#
-- source: suite/sys_vars/t/sql_notes_func.test:127
SET SESSION sql_notes = @default_sql_notes;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:37
SET @session_start_value = @@session.sql_quote_show_create;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:45
SET @@session.sql_quote_show_create = 0;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:46
SET @@session.sql_quote_show_create = DEFAULT;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:47
SELECT @@session.sql_quote_show_create;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:49
SET @@session.sql_quote_show_create = 1;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:59
SET sql_quote_show_create = 1;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:63
SELECT session.sql_quote_show_create;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:66
SELECT local.sql_quote_show_create;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:68
SET session sql_quote_show_create = 0;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:89
SET @@session.sql_quote_show_create = -1;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:91
SET @@session.sql_quote_show_create = 2;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:93
SET @@session.sql_quote_show_create = "T";
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:95
SET @@session.sql_quote_show_create = "Y";
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:101
SET @@session.sql_quote_show_create = OF;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:107
SET @@session.sql_quote_show_create = NO;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:116
SELECT @@global.sql_quote_show_create;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:126
SELECT count(VARIABLE_VALUE) 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='sql_quote_show_create';
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:137
SELECT IF(@@session.sql_quote_show_create, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sql_quote_show_create';
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:143
SELECT VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sql_quote_show_create';
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:153
SET @@session.sql_quote_show_create = OFF;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:155
SET @@session.sql_quote_show_create = ON;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:163
SET @@session.sql_quote_show_create = TRUE;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:165
SET @@session.sql_quote_show_create = FALSE;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:172
SET @@session.sql_quote_show_create = @session_start_value;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_func.test:28
SET @default_sql_quote_show_create = @@sql_quote_show_create;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_func.test:41
SET SESSION sql_quote_show_create = TRUE;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_func.test:55
SET SESSION sql_quote_show_create = FALSE;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_func.test:73
SELECT @@SESSION.sql_quote_show_create;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_func.test:112
SET @@sql_quote_show_create = @default_sql_quote_show_create;
--#
-- source: suite/sys_vars/t/sql_replica_skip_counter_basic.test:33
select @@global.sql_replica_skip_counter;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:36
SET @session_start_value = @@session.sql_safe_updates;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:44
SET @@session.sql_safe_updates = 0;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:45
SET @@session.sql_safe_updates = DEFAULT;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:46
SELECT @@session.sql_safe_updates;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:48
SET @@session.sql_safe_updates = 1;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:58
SET sql_safe_updates = 1;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:62
SELECT session.sql_safe_updates;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:65
SELECT local.sql_safe_updates;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:67
SET session sql_safe_updates = 0;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:88
SET @@session.sql_safe_updates = -1;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:90
SET @@session.sql_safe_updates = 2;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:92
SET @@session.sql_safe_updates = "T";
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:94
SET @@session.sql_safe_updates = "Y";
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:100
SET @@session.sql_safe_updates = OF;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:106
SET @@session.sql_safe_updates = NO;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:115
SELECT @@global.sql_safe_updates;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:125
SELECT count(VARIABLE_VALUE) 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='sql_safe_updates';
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:136
SELECT IF(@@session.sql_safe_updates, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sql_safe_updates';
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:142
SELECT VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sql_safe_updates';
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:152
SET @@session.sql_safe_updates = OFF;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:154
SET @@session.sql_safe_updates = ON;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:162
SET @@session.sql_safe_updates = TRUE;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:164
SET @@session.sql_safe_updates = FALSE;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:171
SET @@session.sql_safe_updates = @session_start_value;
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:28
SET @default_sql_safe_updates = @@sql_safe_updates;
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:34
CREATE TEMPORARY TABLE t1(a int PRIMARY KEY, b varchar(20));
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:36
INSERT INTO t1 VALUES(1, 'val1');
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:37
INSERT INTO t1 VALUES(2, 'val2');
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:38
INSERT INTO t1 VALUES(3, 'val3');
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:39
INSERT INTO t1 VALUES(4, 'val4');
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:40
INSERT INTO t1 VALUES(5, 'val5');
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:41
INSERT INTO t1 VALUES(6, 'val6');
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:42
INSERT INTO t1 VALUES(7, 'val7');
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:43
INSERT INTO t1 VALUES(8, 'val8');
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:44
INSERT INTO t1 VALUES(9, 'val9');
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:56
SET SESSION sql_safe_updates = ON;
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:67
PREPARE stmt FROM 'DELETE FROM t1;';
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:78
DELETE FROM t1 LIMIT 2;
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:87
DELETE FROM t1 WHERE b='val1';
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:95
DELETE FROM t1 WHERE a=3;
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:105
SET SESSION sql_safe_updates = OFF;
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:120
DELETE FROM t1 WHERE a=5;
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:162
SELECT @@SESSION.sql_safe_updates;
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:165
SET SESSION sql_safe_updates = FALSE;
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:175
SET SESSION sql_safe_updates = TRUE;
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:199
SET SESSION sql_safe_updates = @default_sql_safe_updates;
--#
-- source: suite/sys_vars/t/sql_select_limit_basic.test:6
SET @start_global_value = @@global.sql_select_limit;
--#
-- source: suite/sys_vars/t/sql_select_limit_basic.test:12
select @@global.sql_select_limit;
--#
-- source: suite/sys_vars/t/sql_select_limit_basic.test:13
select @@session.sql_select_limit;
--#
-- source: suite/sys_vars/t/sql_select_limit_basic.test:14
show global variables like 'sql_select_limit';
--#
-- source: suite/sys_vars/t/sql_select_limit_basic.test:15
show session variables like 'sql_select_limit';
--#
-- source: suite/sys_vars/t/sql_select_limit_basic.test:17
select * from performance_schema.global_variables where variable_name='sql_select_limit';
--#
-- source: suite/sys_vars/t/sql_select_limit_basic.test:18
select * from performance_schema.session_variables where variable_name='sql_select_limit';
--#
-- source: suite/sys_vars/t/sql_select_limit_basic.test:25
set session sql_select_limit=20;
--#
-- source: suite/sys_vars/t/sql_select_limit_basic.test:46
SELECT @@global.sql_select_limit;
--#
-- source: suite/sys_vars/t/sql_select_limit_func.test:28
SET @session_sql_select_limit = @@SESSION.sql_select_limit;
--#
-- source: suite/sys_vars/t/sql_select_limit_func.test:29
SET @global_sql_select_limit = @@GLOBAL.sql_select_limit;
--#
-- source: suite/sys_vars/t/sql_select_limit_func.test:36
CREATE TEMPORARY TABLE t2(a int PRIMARY KEY, b varchar(20));
--#
-- source: suite/sys_vars/t/sql_select_limit_func.test:37
CREATE TEMPORARY TABLE t3(a int PRIMARY KEY, b varchar(20));
--#
-- source: suite/sys_vars/t/sql_select_limit_func.test:49
INSERT INTO t2 VALUES(5, 'val5');
--#
-- source: suite/sys_vars/t/sql_select_limit_func.test:50
INSERT INTO t2 VALUES(6, 'val6');
--#
-- source: suite/sys_vars/t/sql_select_limit_func.test:51
INSERT INTO t2 VALUES(7, 'val7');
--#
-- source: suite/sys_vars/t/sql_select_limit_func.test:52
INSERT INTO t2 VALUES(8, 'val8');
--#
-- source: suite/sys_vars/t/sql_select_limit_func.test:53
INSERT INTO t2 VALUES(9, 'val9');
--#
-- source: suite/sys_vars/t/sql_select_limit_func.test:67
SET SESSION sql_select_limit = DEFAULT;
--#
-- source: suite/sys_vars/t/sql_select_limit_func.test:81
SET SESSION sql_select_limit = 2;
--#
-- source: suite/sys_vars/t/sql_select_limit_func.test:89
SET SESSION sql_select_limit = 0;
--#
-- source: suite/sys_vars/t/sql_select_limit_func.test:104
SELECT * FROM t1 LIMIT 4;
--#
-- source: suite/sys_vars/t/sql_select_limit_func.test:107
SELECT * FROM t1 INNER JOIN t2 ON t1.a = t2.a LIMIT 3;
--#
-- source: suite/sys_vars/t/sql_select_limit_func.test:119
CREATE PROCEDURE TestProc()
BEGIN
        SELECT * FROM t1;
END|
delimiter ;|

call TestProc();
--echo Expecting affected rows: 9

DROP PROCEDURE TestProc;

delimiter;
--#
-- source: suite/sys_vars/t/sql_select_limit_func.test:132
CREATE PROCEDURE TestProc()
BEGIN
        SELECT * FROM t1 INNER JOIN t2 ON t1.a = t2.a;
END|
delimiter ;|

call TestProc();
--echo Expecting affected rows: 5

DROP PROCEDURE TestProc;

--echo '#-----------------------------FN_DYNVARS_165_05-----------------#'




SET SESSION sql_select_limit = 2;

CREATE TEMPORARY TABLE t4(a int PRIMARY KEY, b varchar(20)) SELECT * FROM t2;
--echo Expecting Records: 5

INSERT INTO t3 SELECT * FROM t1;
--echo Expecting Records: 9

--echo '#-----------------------------FN_DYNVARS_165_06---------------------#'



--disable_info

SET GLOBAL sql_select_limit = 2;

--echo ** Connecting con_int2 using root **
connect (con_int1,localhost,root,,);

--echo ** Connection con_int1 **
connection con_int1;
SELECT @@SESSION.sql_select_limit;
--echo 2 Expected

SET SESSION sql_select_limit = 10;

--echo ** Connecting con_int2 using root **
connect (con_int2,localhost,root,,);

--echo ** Connection con_int2 **
connection con_int2;
SELECT @@SESSION.sql_select_limit;
--echo 2 Expected

SET SESSION sql_select_limit = 12;

--echo ** Connection con_int2 **
connection con_int2;
SELECT @@SESSION.sql_select_limit;
--echo 12 Expected

--echo ** Connection con_int1 **
connection con_int1;
SELECT @@SESSION.sql_select_limit;
--echo 10 Expected

SELECT @@GLOBAL.sql_select_limit;
--echo 2 Expected

--echo ** Connection default **
connection default;

--echo Disconnecting Connections con_int1, con_int2
disconnect con_int1;
disconnect con_int2;






--disable_info

SET @@SESSION.sql_select_limit = @session_sql_select_limit;
SET @@GLOBAL.sql_select_limit = @global_sql_select_limit;

DROP TABLE t1;
DROP TABLE t2;
DROP TABLE t3;
DROP TABLE t4;
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:38
SET @session_start_value = @@session.sql_warnings;
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:47
SET @@session.sql_warnings = 0;
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:48
SET @@session.sql_warnings = DEFAULT;
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:49
SELECT @@session.sql_warnings;
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:51
SET @@session.sql_warnings = 1;
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:61
SET sql_warnings = 1;
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:62
SELECT @@sql_warnings;
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:65
SELECT session.sql_warnings;
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:68
SELECT local.sql_warnings;
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:70
SET session sql_warnings = 0;
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:91
SET @@session.sql_warnings = 0.6;
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:93
SET @@session.sql_warnings = "T";
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:95
SET @@session.sql_warnings = "Y";
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:101
SET @@session.sql_warnings = OF;
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:107
SET @@session.sql_warnings = NO;
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:116
SELECT @@global.sql_warnings;
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:127
SELECT count(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='sql_warnings';
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:139
SELECT IF(@@session.sql_warnings, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sql_warnings';
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:145
SELECT VARIABLE_VALUE
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sql_warnings';
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:155
SET @@session.sql_warnings = OFF;
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:157
SET @@session.sql_warnings = ON;
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:165
SET @@session.sql_warnings = TRUE;
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:167
SET @@session.sql_warnings = FALSE;
--#
-- source: suite/sys_vars/t/sql_warnings_basic.test:174
SET @@session.sql_warnings = @session_start_value;
--#
-- source: suite/sys_vars/t/sql_warnings_func.test:28
SET @default_sql_warnings = @@sql_warnings;
--#
-- source: suite/sys_vars/t/sql_warnings_func.test:34
CREATE TEMPORARY TABLE t1(a varchar(5), b varchar(20));
--#
-- source: suite/sys_vars/t/sql_warnings_func.test:43
SET @@sql_warnings = DEFAULT;
--#
-- source: suite/sys_vars/t/sql_warnings_func.test:45
INSERT IGNORE INTO t1 VALUES('abcdef', 'val1');
--#
-- source: suite/sys_vars/t/sql_warnings_func.test:52
SET @@sql_warnings = 0;
--#
-- source: suite/sys_vars/t/sql_warnings_func.test:61
SET @@sql_warnings = 1;
--#
-- source: suite/sys_vars/t/sql_warnings_func.test:78
SELECT @@SESSION.sql_warnings;
--#
-- source: suite/sys_vars/t/sql_warnings_func.test:81
SET SESSION sql_warnings = FALSE;
--#
-- source: suite/sys_vars/t/sql_warnings_func.test:91
SET SESSION sql_warnings = TRUE;
--#
-- source: suite/sys_vars/t/sql_warnings_func.test:117
SET @@sql_warnings = @default_sql_warnings;
--#
-- source: suite/sys_vars/t/ssl_ca_basic.test:30
SELECT COUNT(@@GLOBAL.ssl_ca);
--#
-- source: suite/sys_vars/t/ssl_ca_basic.test:55
SELECT @@GLOBAL.ssl_ca = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='ssl_ca';
--#
-- source: suite/sys_vars/t/ssl_ca_basic.test:65
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='ssl_ca';
--#
-- source: suite/sys_vars/t/ssl_ca_basic.test:77
SELECT @@ssl_ca = @@GLOBAL.ssl_ca;
--#
-- source: suite/sys_vars/t/ssl_ca_basic.test:87
SELECT COUNT(@@ssl_ca);
--#
-- source: suite/sys_vars/t/ssl_ca_basic.test:91
SELECT COUNT(@@local.ssl_ca);
--#
-- source: suite/sys_vars/t/ssl_ca_basic.test:95
SELECT COUNT(@@SESSION.ssl_ca);
--#
-- source: suite/sys_vars/t/ssl_ca_basic.test:102
SELECT ssl_ca;
--#
-- source: suite/sys_vars/t/ssl_capath_basic.test:29
SELECT COUNT(@@GLOBAL.ssl_capath);
--#
-- source: suite/sys_vars/t/ssl_capath_basic.test:54
SELECT @@GLOBAL.ssl_capath = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='ssl_capath';
--#
-- source: suite/sys_vars/t/ssl_capath_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='ssl_capath';
--#
-- source: suite/sys_vars/t/ssl_capath_basic.test:76
SELECT @@ssl_capath = @@GLOBAL.ssl_capath;
--#
-- source: suite/sys_vars/t/ssl_capath_basic.test:86
SELECT COUNT(@@ssl_capath);
--#
-- source: suite/sys_vars/t/ssl_capath_basic.test:90
SELECT COUNT(@@local.ssl_capath);
--#
-- source: suite/sys_vars/t/ssl_capath_basic.test:94
SELECT COUNT(@@SESSION.ssl_capath);
--#
-- source: suite/sys_vars/t/ssl_capath_basic.test:101
SELECT ssl_capath;
--#
-- source: suite/sys_vars/t/ssl_cert_basic.test:30
SELECT COUNT(@@GLOBAL.ssl_cert);
--#
-- source: suite/sys_vars/t/ssl_cert_basic.test:55
SELECT @@GLOBAL.ssl_cert = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='ssl_cert';
--#
-- source: suite/sys_vars/t/ssl_cert_basic.test:65
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='ssl_cert';
--#
-- source: suite/sys_vars/t/ssl_cert_basic.test:77
SELECT @@ssl_cert = @@GLOBAL.ssl_cert;
--#
-- source: suite/sys_vars/t/ssl_cert_basic.test:87
SELECT COUNT(@@ssl_cert);
--#
-- source: suite/sys_vars/t/ssl_cert_basic.test:91
SELECT COUNT(@@local.ssl_cert);
--#
-- source: suite/sys_vars/t/ssl_cert_basic.test:95
SELECT COUNT(@@SESSION.ssl_cert);
--#
-- source: suite/sys_vars/t/ssl_cert_basic.test:102
SELECT ssl_cert;
--#
-- source: suite/sys_vars/t/ssl_cipher_basic.test:29
SELECT COUNT(@@GLOBAL.ssl_cipher);
--#
-- source: suite/sys_vars/t/ssl_cipher_basic.test:54
SELECT @@GLOBAL.ssl_cipher = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='ssl_cipher';
--#
-- source: suite/sys_vars/t/ssl_cipher_basic.test:64
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='ssl_cipher';
--#
-- source: suite/sys_vars/t/ssl_cipher_basic.test:76
SELECT @@ssl_cipher = @@GLOBAL.ssl_cipher;
--#
-- source: suite/sys_vars/t/ssl_cipher_basic.test:86
SELECT COUNT(@@ssl_cipher);
--#
-- source: suite/sys_vars/t/ssl_cipher_basic.test:90
SELECT COUNT(@@local.ssl_cipher);
--#
-- source: suite/sys_vars/t/ssl_cipher_basic.test:94
SELECT COUNT(@@SESSION.ssl_cipher);
--#
-- source: suite/sys_vars/t/ssl_cipher_basic.test:101
SELECT ssl_cipher;
--#
-- source: suite/sys_vars/t/ssl_crl_basic.test:3
select @@ssl_crl;
--#
-- source: suite/sys_vars/t/ssl_crlpath_basic.test:3
select @@ssl_crlpath;
--#
-- source: suite/sys_vars/t/ssl_fips_mode_basic.test:5
SELECT @@GLOBAL.ssl_fips_mode;
--#
-- source: suite/sys_vars/t/ssl_fips_mode_basic.test:49
SET SESSION ssl_fips_mode=1;
--#
-- source: suite/sys_vars/t/ssl_fips_mode_basic.test:51
CREATE USER u1 IDENTIFIED BY 'pwd';
--#
-- source: suite/sys_vars/t/ssl_key_basic.test:30
SELECT COUNT(@@GLOBAL.ssl_key);
--#
-- source: suite/sys_vars/t/ssl_key_basic.test:55
SELECT @@GLOBAL.ssl_key = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='ssl_key';
--#
-- source: suite/sys_vars/t/ssl_key_basic.test:65
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='ssl_key';
--#
-- source: suite/sys_vars/t/ssl_key_basic.test:77
SELECT @@ssl_key = @@GLOBAL.ssl_key;
--#
-- source: suite/sys_vars/t/ssl_key_basic.test:87
SELECT COUNT(@@ssl_key);
--#
-- source: suite/sys_vars/t/ssl_key_basic.test:91
SELECT COUNT(@@local.ssl_key);
--#
-- source: suite/sys_vars/t/ssl_key_basic.test:95
SELECT COUNT(@@SESSION.ssl_key);
--#
-- source: suite/sys_vars/t/ssl_key_basic.test:102
SELECT ssl_key;
--#
-- source: suite/sys_vars/t/ssl_session_cache_mode_basic.test:6
SELECT @@GLOBAL.ssl_session_cache_mode;
--#
-- source: suite/sys_vars/t/ssl_session_cache_mode_basic.test:19
SELECT @@GLOBAL.ssl_session_cache_mode = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='ssl_session_cache_mode';
--#
-- source: suite/sys_vars/t/ssl_session_cache_mode_basic.test:28
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='ssl_session_cache_mode';
--#
-- source: suite/sys_vars/t/ssl_session_cache_mode_basic.test:37
SELECT @@ssl_session_cache_mode = @@GLOBAL.ssl_session_cache_mode;
--#
-- source: suite/sys_vars/t/ssl_session_cache_mode_basic.test:42
SELECT @@ssl_session_cache_mode;
--#
-- source: suite/sys_vars/t/ssl_session_cache_mode_basic.test:45
SELECT @@local.ssl_session_cache_mode;
--#
-- source: suite/sys_vars/t/ssl_session_cache_mode_basic.test:49
SELECT @@SESSION.ssl_session_cache_mode;
--#
-- source: suite/sys_vars/t/ssl_session_cache_mode_basic.test:56
SELECT ssl_session_cache_mode = @@SESSION.ssl_session_cache_mode;
--#
-- source: suite/sys_vars/t/ssl_session_cache_timeout_basic.test:6
SELECT @@GLOBAL.ssl_session_cache_timeout;
--#
-- source: suite/sys_vars/t/ssl_session_cache_timeout_basic.test:19
SELECT @@GLOBAL.ssl_session_cache_timeout = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='ssl_session_cache_timeout';
--#
-- source: suite/sys_vars/t/ssl_session_cache_timeout_basic.test:29
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='ssl_session_cache_timeout';
--#
-- source: suite/sys_vars/t/ssl_session_cache_timeout_basic.test:39
SELECT @@ssl_session_cache_timeout = @@GLOBAL.ssl_session_cache_timeout;
--#
-- source: suite/sys_vars/t/ssl_session_cache_timeout_basic.test:43
SELECT @@ssl_session_cache_timeout;
--#
-- source: suite/sys_vars/t/ssl_session_cache_timeout_basic.test:46
SELECT @@local.ssl_session_cache_timeout;
--#
-- source: suite/sys_vars/t/ssl_session_cache_timeout_basic.test:50
SELECT @@SESSION.ssl_session_cache_timeout;
--#
-- source: suite/sys_vars/t/ssl_session_cache_timeout_basic.test:57
SELECT ssl_session_cache_timeout = @@SESSION.ssl_session_cache_timeout;
