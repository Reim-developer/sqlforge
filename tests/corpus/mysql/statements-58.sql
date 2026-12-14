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
-- source: suite/sys_vars/t/connect_timeout_basic.test:36
SET @start_value = @@global.connect_timeout;
--#
-- source: suite/sys_vars/t/connect_timeout_basic.test:46
SELECT @@global.connect_timeout;
--#
-- source: suite/sys_vars/t/connect_timeout_basic.test:55
SELECT @@global.connect_timeout = 5;
--#
-- source: suite/sys_vars/t/connect_timeout_basic.test:98
SET @@session.connect_timeout = 0;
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
-- source: suite/sys_vars/t/connect_timeout_basic.test:139
SET connect_timeout = 1;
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
-- source: suite/sys_vars/t/connection_memory_chunk_size_basic.test:9
SET @@session.connection_memory_chunk_size = 25666777;
--#
-- source: suite/sys_vars/t/connection_memory_chunk_size_basic.test:16
SET @@session.connection_memory_chunk_size = -5666777;
--#
-- source: suite/sys_vars/t/connection_memory_chunk_size_basic.test:23
SET @@session.connection_memory_chunk_size = -1;
--#
-- source: suite/sys_vars/t/connection_memory_chunk_size_basic.test:29
SET @@session.connection_memory_chunk_size = 0;
--#
-- source: suite/sys_vars/t/connection_memory_chunk_size_basic.test:34
SET @@session.connection_memory_chunk_size = default;
--#
-- source: suite/sys_vars/t/connection_memory_chunk_size_basic.test:41
SET @@session.connection_memory_chunk_size = NULL;
--#
-- source: suite/sys_vars/t/connection_memory_chunk_size_basic.test:50
SET @@session.connection_memory_chunk_size = 'foo';
--#
-- source: suite/sys_vars/t/connection_memory_limit_basic.test:4
SELECT @@global.connection_memory_limit;
--#
-- source: suite/sys_vars/t/connection_memory_limit_basic.test:5
SELECT @@session.connection_memory_limit;
--#
-- source: suite/sys_vars/t/connection_memory_limit_basic.test:10
SET @@session.connection_memory_limit = 25666777;
--#
-- source: suite/sys_vars/t/connection_memory_limit_basic.test:16
SET @@session.connection_memory_limit = -5666777;
--#
-- source: suite/sys_vars/t/connection_memory_limit_basic.test:22
SET @@session.connection_memory_limit = -1;
--#
-- source: suite/sys_vars/t/connection_memory_limit_basic.test:28
SET @@session.connection_memory_limit = 0;
--#
-- source: suite/sys_vars/t/connection_memory_limit_basic.test:32
SET @@session.connection_memory_limit = default;
--#
-- source: suite/sys_vars/t/connection_memory_limit_basic.test:39
SET @@session.connection_memory_limit = NULL;
--#
-- source: suite/sys_vars/t/connection_memory_limit_basic.test:48
SET @@session.connection_memory_limit = 'foo';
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
-- source: suite/sys_vars/t/container_aware_basic.test:15
show global variables like 'container_aware';
--#
-- source: suite/sys_vars/t/container_aware_basic.test:16
show session variables like 'container_aware';
--#
-- source: suite/sys_vars/t/container_aware_basic.test:18
select * from performance_schema.global_variables where variable_name='container_aware';
--#
-- source: suite/sys_vars/t/container_aware_basic.test:19
select * from performance_schema.session_variables where variable_name='container_aware';
--#
-- source: suite/sys_vars/t/container_aware_basic.test:27
set session container_aware=1;
--#
-- source: suite/sys_vars/t/core_file_basic.test:2
SELECT * FROM performance_schema.global_variables
WHERE VARIABLE_NAME = 'core_file';
--#
-- source: suite/sys_vars/t/core_file_basic.test:5
SHOW GLOBAL VARIABLES LIKE 'core_file';
--#
-- source: suite/sys_vars/t/create_admin_listener_thread_basic.test:9
select @@global.create_admin_listener_thread;
--#
-- source: suite/sys_vars/t/create_admin_listener_thread_basic.test:11
select @@session.create_admin_listener_thread;
--#
-- source: suite/sys_vars/t/create_admin_listener_thread_basic.test:12
show global variables like 'create_admin_listener_thread';
--#
-- source: suite/sys_vars/t/create_admin_listener_thread_basic.test:13
show session variables like 'create_admin_listener_thread';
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
-- source: suite/sys_vars/t/create_admin_listener_thread_basic.test:28
set session create_admin_listener_thread=1;
--#
-- source: suite/sys_vars/t/cte_max_recursion_depth_func.test:5
SELECT @@cte_max_recursion_depth;
--#
-- source: suite/sys_vars/t/cte_max_recursion_depth_func.test:32
SET @m = 1001;
--#
-- source: suite/sys_vars/t/cte_max_recursion_depth_func.test:36
SET @m = 1000;
--#
-- source: suite/sys_vars/t/cte_max_recursion_depth_func.test:39
SET cte_max_recursion_depth=10;
--#
-- source: suite/sys_vars/t/cte_max_recursion_depth_func.test:41
SET @m = 11;
--#
-- source: suite/sys_vars/t/cte_max_recursion_depth_func.test:45
SET @m = 10;
--#
-- source: suite/sys_vars/t/cte_max_recursion_depth_func.test:48
set cte_max_recursion_depth=default;
--#
-- source: suite/sys_vars/t/cte_max_recursion_depth_func.test:64
SET @m = 999;
--#
-- source: suite/sys_vars/t/cte_max_recursion_depth_func.test:82
SET @m = 9;
--#
-- source: suite/sys_vars/t/cte_max_recursion_depth_func.test:85
SET cte_max_recursion_depth=DEFAULT;
--#
-- source: suite/sys_vars/t/cte_max_recursion_depth_func.test:107
SET cte_max_recursion_depth=default;
--#
-- source: suite/sys_vars/t/cte_max_recursion_depth_func.test:112
SET cte_max_recursion_depth=0;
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
-- source: suite/sys_vars/t/debug_a_global_flagset_basic.test:15
SHOW GLOBAL VARIABLES LIKE 'debug_a_global_flagset';
--#
-- source: suite/sys_vars/t/debug_a_global_flagset_basic.test:18
SELECT * FROM performance_schema.global_variables WHERE variable_name="debug_a_global_flagset";
--#
-- source: suite/sys_vars/t/debug_a_global_flagset_basic.test:39
SELECT VARIABLE_VALUE FROM performance_schema.persisted_variables
  WHERE VARIABLE_NAME='debug_a_global_flagset';
--#
-- source: suite/sys_vars/t/debug_basic.test:5
set session debug="L";
--#
-- source: suite/sys_vars/t/debug_basic.test:7
select @@global.debug="1";
--#
-- source: suite/sys_vars/t/debug_basic.test:8
select @@session.debug;
--#
-- source: suite/sys_vars/t/debug_basic.test:10
show global variables like 'debug';
--#
-- source: suite/sys_vars/t/debug_basic.test:11
show session variables like 'debug';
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
-- source: suite/sys_vars/t/debug_sensitive_session_string_basic.test:12
show global variables like 'debug_sensitive_session_string';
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
-- source: suite/sys_vars/t/debug_set_operations_secondary_overflow_at_basic.test:12
show global variables like 'debug_set_operations_secondary_overflow_at';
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
-- source: suite/sys_vars/t/debug_sync_basic.test:9
show global variables like "debug_sync";
--#
-- source: suite/sys_vars/t/debug_sync_basic.test:10
show session variables like "debug_sync";
--#
-- source: suite/sys_vars/t/debug_sync_basic.test:13
select * from performance_schema.global_variables where variable_name="debug_sync";
--#
-- source: suite/sys_vars/t/debug_sync_basic.test:14
select * from performance_schema.session_variables where variable_name="debug_sync";
--#
-- source: suite/sys_vars/t/debug_sync_basic.test:18
set @@session.debug_sync=1;
--#
-- source: suite/sys_vars/t/debug_sync_basic.test:20
set @@session.debug_sync=1.1;
--#
-- source: suite/sys_vars/t/debug_sync_basic.test:22
set @@session.debug_sync=1e1;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:1
SELECT @@GLOBAL.default_collation_for_utf8mb4;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:2
SELECT @@SESSION.default_collation_for_utf8mb4;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:6
SET @@default_collation_for_utf8mb4 = DEFAULT;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:7
SELECT @@default_collation_for_utf8mb4;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:11
SET @@default_collation_for_utf8mb4 = utf8mb4_0900_ai_ci;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:16
SET @@default_collation_for_utf8mb4 = utf8mb4_general_ci;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:22
SET @@default_collation_for_utf8mb4 = utf8mb4;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:27
SET @@default_collation_for_utf8mb4 = latin2_general_ci;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:37
SELECT COLLATION(_utf8mb4 'a');
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:38
SELECT COLLATION(_utf8mb4 'b' COLLATE utf8mb4_0900_ai_ci);
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:82
ALTER DATABASE db1 CHARSET utf8mb4;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:88
CREATE DATABASE db2 CHARSET utf8mb4;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:90
ALTER DATABASE db2 CHARSET utf8mb4;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:92
ALTER DATABASE db2 CHARSET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:98
CREATE DATABASE db3 CHARSET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:104
CREATE DATABASE db4_latin1 CHARSET latin1;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:109
CREATE DATABASE db5_utf8mb4_general_ci CHARSET utf8mb4;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:124
DROP TABLE db4_latin1.t1;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:192
DROP FUNCTION db5_utf8mb4_general_ci.f1;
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
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:278
DROP DATABASE db4_latin1;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:279
DROP DATABASE db5_utf8mb4_general_ci;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:286
SET SESSION default_collation_for_utf8mb4 = utf8mb4_general_ci;
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:288
SHOW GLOBAL VARIABLES LIKE '%default_collation_for_utf8mb4%';
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:289
SHOW SESSION VARIABLES LIKE '%default_collation_for_utf8mb4%';
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:293
CREATE TABLE st1 (c1 INT ,c3 varchar(10) UNIQUE KEY);
--#
-- source: suite/sys_vars/t/default_collation_for_utf8mb4.test:294
SHOW CREATE TABLE st1;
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
-- source: suite/sys_vars/t/default_password_lifetime_basic.test:12
SET @saved_value = @@global.default_password_lifetime;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:28
SET @start_global_value = @@global.default_storage_engine;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:30
SET @start_session_value = @@session.default_storage_engine;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:41
SELECT @@global.default_storage_engine;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:43
SET @@session.default_storage_engine = INNODB;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:44
SET @@session.default_storage_engine = DEFAULT;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:45
SELECT @@session.default_storage_engine;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:66
SET @@session.default_storage_engine = MERGE;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:68
SET @@session.default_storage_engine = MEMORY;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:95
SET @@session.default_storage_engine = 8199;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:98
SET @@session.default_storage_engine = 65530.34;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:101
SET @@session.default_storage_engine = RECORD;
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
-- source: suite/sys_vars/t/default_storage_engine_basic.test:145
SET @@default_storage_engine = INNODB;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:146
SELECT @@default_storage_engine = @@local.default_storage_engine;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:147
SELECT @@local.default_storage_engine = @@session.default_storage_engine;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:155
SET default_storage_engine = MEMORY;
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
-- source: suite/sys_vars/t/default_storage_engine_basic.test:165
SET @@default_storage_engine = @start_global_value;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic.test:173
SET @@session.default_storage_engine = @start_session_value;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic_myisam.test:64
SET @@session.default_storage_engine = MYISAM;
--#
-- source: suite/sys_vars/t/default_storage_engine_basic_myisam.test:74
SET @@default_storage_engine = MYISAM;
--#
-- source: suite/sys_vars/t/default_table_encryption_basic.test:21
SET SESSION default_table_encryption=true;
--#
-- source: suite/sys_vars/t/default_table_encryption_basic.test:23
SET SESSION default_table_encryption=false;
--#
-- source: suite/sys_vars/t/default_table_encryption_basic.test:25
SET SESSION default_table_encryption=DEFAULT;
--#
-- source: suite/sys_vars/t/default_table_encryption_basic.test:41
GRANT TABLE_ENCRYPTION_ADMIN ON *.* TO u1@localhost;
--#
-- source: suite/sys_vars/t/default_table_encryption_basic.test:71
REVOKE TABLE_ENCRYPTION_ADMIN ON *.* FROM u1@localhost;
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
-- source: suite/sys_vars/t/default_table_encryption_basic.test:136
GRANT PERSIST_RO_VARIABLES_ADMIN ON *.* TO u1@localhost;
--#
-- source: suite/sys_vars/t/default_table_encryption_basic.test:183
REVOKE TABLE_ENCRYPTION_ADMIN, SYSTEM_VARIABLES_ADMIN,
       PERSIST_RO_VARIABLES_ADMIN ON *.* FROM u1@localhost;
--#
-- source: suite/sys_vars/t/default_table_encryption_basic.test:185
GRANT SUPER ON *.* TO u1@localhost;
--#
-- source: suite/sys_vars/t/default_table_encryption_basic.test:208
REVOKE SUPER ON *.* FROM u1@localhost;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:12
SET @start_global_value = @@global.default_tmp_storage_engine;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:14
SET @start_session_value = @@session.default_tmp_storage_engine;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:27
SET @@session.default_tmp_storage_engine = INNODB;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:28
SET @@session.default_tmp_storage_engine = DEFAULT;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:50
SET @@session.default_tmp_storage_engine = MERGE;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:52
SET @@session.default_tmp_storage_engine = MEMORY;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:79
SET @@session.default_tmp_storage_engine = 8199;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:82
SET @@session.default_tmp_storage_engine = 65530.34;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:85
SET @@session.default_tmp_storage_engine = RECORD;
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
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:127
SET default_tmp_storage_engine = MEMORY;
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
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:137
SET @@default_tmp_storage_engine = @start_global_value;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:139
SET default_tmp_storage_engine = InnoDB;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:141
CREATE TEMPORARY TABLE t2 (b INT);
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:153
SET default_tmp_storage_engine = DEFAULT;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:154
SET default_storage_engine = DEFAULT;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic.test:167
SET @@session.default_tmp_storage_engine = @start_session_value;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic_myisam.test:48
SET @@session.default_tmp_storage_engine = MYISAM;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic_myisam.test:58
SET @@default_tmp_storage_engine = MYISAM;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic_myisam.test:59
SELECT @@default_tmp_storage_engine = @@local.default_tmp_storage_engine;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic_myisam.test:60
SELECT @@local.default_tmp_storage_engine = @@session.default_tmp_storage_engine;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic_myisam.test:66
SET default_tmp_storage_engine = MyISAM;
--#
-- source: suite/sys_vars/t/default_tmp_storage_engine_basic_myisam.test:67
SET default_storage_engine = MyISAM;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:37
SET @start_global_value = @@global.default_week_format;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:39
SET @start_session_value = @@session.default_week_format;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:49
SELECT @@global.default_week_format;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:51
SET @@session.default_week_format = 200;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:52
SET @@session.default_week_format = DEFAULT;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:53
SELECT @@session.default_week_format;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:61
SELECT @@global.default_week_format = 0;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:63
SET @@session.default_week_format = @start_global_value;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:64
SELECT @@session.default_week_format = 0;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:84
SET @@session.default_week_format = 1;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:86
SET @@session.default_week_format = 0;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:88
SET @@session.default_week_format = 7;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:110
SET @@session.default_week_format = ON;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:113
SET @@session.default_week_format = 65530.30;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:115
SET @@session.default_week_format = 10;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:117
SET @@session.default_week_format = -2;
--#
-- source: suite/sys_vars/t/default_week_format_basic.test:119
SET @@session.default_week_format = 65550;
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
-- source: suite/sys_vars/t/default_week_format_basic.test:163
SET @@default_week_format = 1;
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
-- source: suite/sys_vars/t/default_week_format_basic.test:193
SET @@session.default_week_format = @start_session_value;
--#
-- source: suite/sys_vars/t/default_week_format_func.test:30
SELECT WEEK('2008-01-20');
--#
-- source: suite/sys_vars/t/default_week_format_func.test:38
SET @@session.default_week_format = 2;
--#
-- source: suite/sys_vars/t/default_week_format_func.test:43
SET @@session.default_week_format = 3;
--#
-- source: suite/sys_vars/t/default_week_format_func.test:48
SET @@session.default_week_format = 4;
--#
-- source: suite/sys_vars/t/default_week_format_func.test:53
SET @@session.default_week_format = 5;
--#
-- source: suite/sys_vars/t/default_week_format_func.test:58
SET @@session.default_week_format = 6;
--#
-- source: suite/sys_vars/t/delay_key_write_basic.test:37
SET @start_value = @@global.delay_key_write;
--#
-- source: suite/sys_vars/t/delay_key_write_basic.test:48
SELECT @@global.delay_key_write;
--#
-- source: suite/sys_vars/t/delay_key_write_basic.test:107
SET @@delay_key_write = 0;
--#
-- source: suite/sys_vars/t/delay_key_write_basic.test:109
SELECT @@session.delay_key_write;
--#
-- source: suite/sys_vars/t/delay_key_write_basic.test:118
SELECT @@delay_key_write = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='delay_key_write';
--#
-- source: suite/sys_vars/t/delay_key_write_basic.test:155
SET delay_key_write = ON;
--#
-- source: suite/sys_vars/t/delay_key_write_func.test:31
SET @start_value= @@global.delay_key_write;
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
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:40
SET @start_value = @@global.delayed_insert_limit;
--#
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:50
SELECT @@global.delayed_insert_limit;
--#
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:59
SELECT @@global.delayed_insert_limit = 100;
--#
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:132
SET @@session.delayed_insert_limit = 0;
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
-- source: suite/sys_vars/t/delayed_insert_limit_basic.test:184
SET delayed_insert_limit = 1;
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
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:36
SET @start_value = @@global.delayed_insert_timeout;
--#
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:46
SELECT @@global.delayed_insert_timeout;
--#
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:55
SELECT @@global.delayed_insert_timeout = 300;
--#
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:105
SET @@session.delayed_insert_timeout = 0;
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
-- source: suite/sys_vars/t/delayed_insert_timeout_basic.test:158
SET delayed_insert_timeout = 1;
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
-- source: suite/sys_vars/t/delayed_queue_size_basic.test:40
SET @start_value = @@global.delayed_queue_size;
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
-- source: suite/sys_vars/t/delayed_queue_size_basic.test:130
SET @@session.delayed_queue_size = 0;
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
-- source: suite/sys_vars/t/delayed_queue_size_basic.test:183
SET delayed_queue_size = 1;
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
-- source: suite/sys_vars/t/div_precision_increment_basic.test:37
SET @start_global_value = @@global.div_precision_increment;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:39
SET @start_session_value = @@session.div_precision_increment;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:49
SELECT @@global.div_precision_increment;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:51
SET @@session.div_precision_increment = 200;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:52
SET @@session.div_precision_increment = DEFAULT;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:53
SELECT @@session.div_precision_increment;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:61
SELECT @@global.div_precision_increment = 4;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:63
SET @@session.div_precision_increment = @start_session_value;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:64
SELECT @@session.div_precision_increment = 4;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:86
SET @@session.div_precision_increment = 1;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:88
SET @@session.div_precision_increment = 0;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:90
SET @@session.div_precision_increment = 7;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:92
SET @@session.div_precision_increment = 30;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:109
SET @@session.div_precision_increment = -1;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:111
SET @@session.div_precision_increment = 31;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:113
SET @@session.div_precision_increment = -1042;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:115
SET @@session.div_precision_increment = 65550;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:125
SET @@session.div_precision_increment = ON;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:128
SET @@session.div_precision_increment = 65530.30;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:135
SET @@session.div_precision_increment = " ";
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
-- source: suite/sys_vars/t/div_precision_increment_basic.test:182
SET @@div_precision_increment = 1;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:183
SELECT @@div_precision_increment = @@local.div_precision_increment;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:184
SELECT @@local.div_precision_increment = @@session.div_precision_increment;
--#
-- source: suite/sys_vars/t/div_precision_increment_basic.test:192
SET div_precision_increment = 1;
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
-- source: suite/sys_vars/t/div_precision_increment_func.test:50
SET @@session.div_precision_increment = 3;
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
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:4
SET @my_enable_secondary_engine_statistics =
    @@session.enable_secondary_engine_statistics;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:6
SET @global_enable_secondary_engine_statistics =
    @@global.enable_secondary_engine_statistics;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:10
SELECT @global_enable_secondary_engine_statistics;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:14
SET @@enable_secondary_engine_statistics = INVALID;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:15
SELECT @@enable_secondary_engine_statistics;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:17
SET @@enable_secondary_engine_statistics = "INVALID";
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:20
SET @@enable_secondary_engine_statistics = 12.45;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:23
SET @@enable_secondary_engine_statistics = 0;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:25
SET @@enable_secondary_engine_statistics = 1;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:28
SET @@enable_secondary_engine_statistics = 2;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:30
SET @@enable_secondary_engine_statistics = "OFF";
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:32
SET @@enable_secondary_engine_statistics = "ON";
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:34
SET @@enable_secondary_engine_statistics = OFF;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:36
SET @@enable_secondary_engine_statistics = ON;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:39
SET @@enable_secondary_engine_statistics = DEFAULT;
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
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:56
SET @@session.enable_secondary_engine_statistics = OFF;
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
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:71
SET @@session.enable_secondary_engine_statistics =
    @my_enable_secondary_engine_statistics;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:76
SET @orig = @@global.enable_secondary_engine_statistics;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:77
SELECT @orig;
--#
-- source: suite/sys_vars/t/enable_secondary_engine_statistics_basic.test:81
SELECT @@global.enable_secondary_engine_statistics;
--#
-- source: suite/sys_vars/t/end_markers_in_json_basic.test:1
SET @start_global_value = @@global.end_markers_in_json;
--#
-- source: suite/sys_vars/t/end_markers_in_json_basic.test:7
select @@global.end_markers_in_json;
--#
-- source: suite/sys_vars/t/end_markers_in_json_basic.test:8
select @@session.end_markers_in_json;
--#
-- source: suite/sys_vars/t/end_markers_in_json_basic.test:9
show global variables like 'end_markers_in_json';
--#
-- source: suite/sys_vars/t/end_markers_in_json_basic.test:10
show session variables like 'end_markers_in_json';
--#
-- source: suite/sys_vars/t/end_markers_in_json_basic.test:12
select * from performance_schema.global_variables where variable_name='end_markers_in_json';
--#
-- source: suite/sys_vars/t/end_markers_in_json_basic.test:13
select * from performance_schema.session_variables where variable_name='end_markers_in_json';
--#
-- source: suite/sys_vars/t/end_markers_in_json_basic.test:21
set session end_markers_in_json=1;
--#
-- source: suite/sys_vars/t/end_markers_in_json_basic.test:25
set session end_markers_in_json=0;
--#
-- source: suite/sys_vars/t/end_markers_in_json_basic.test:27
set session end_markers_in_json=on;
--#
-- source: suite/sys_vars/t/end_markers_in_json_basic.test:29
set session end_markers_in_json=off;
--#
-- source: suite/sys_vars/t/end_markers_in_json_basic.test:31
set session end_markers_in_json=default;
--#
-- source: suite/sys_vars/t/end_markers_in_json_basic.test:42
set session end_markers_in_json="foobar";
--#
-- source: suite/sys_vars/t/end_markers_in_json_basic.test:45
SELECT @@global.end_markers_in_json;
--#
-- source: suite/sys_vars/t/enforce_gtid_consistency_basic.test:6
SET @start_global_value = @@global.enforce_gtid_consistency;
--#
-- source: suite/sys_vars/t/enforce_gtid_consistency_basic.test:16
select @@global.enforce_gtid_consistency;
--#
-- source: suite/sys_vars/t/enforce_gtid_consistency_basic.test:18
select @@session.enforce_gtid_consistency;
--#
-- source: suite/sys_vars/t/enforce_gtid_consistency_basic.test:19
show global variables like 'enforce_gtid_consistency';
--#
-- source: suite/sys_vars/t/enforce_gtid_consistency_basic.test:20
show session variables like 'enforce_gtid_consistency';
--#
-- source: suite/sys_vars/t/enforce_gtid_consistency_basic.test:22
select * from performance_schema.global_variables where variable_name='enforce_gtid_consistency';
--#
-- source: suite/sys_vars/t/enforce_gtid_consistency_basic.test:23
select * from performance_schema.session_variables where variable_name='enforce_gtid_consistency';
--#
-- source: suite/sys_vars/t/enforce_gtid_consistency_basic.test:35
show variables like 'enforce_gtid_consistency';
--#
-- source: suite/sys_vars/t/enforce_gtid_consistency_basic.test:36
select variable_value from performance_schema.global_variables
  where variable_name= 'enforce_gtid_consistency';
--#
-- source: suite/sys_vars/t/enforce_gtid_consistency_basic.test:84
set session enforce_gtid_consistency= 1;
--#
-- source: suite/sys_vars/t/enforce_gtid_consistency_basic.test:120
SET SESSION GTID_NEXT = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:1';
--#
-- source: suite/sys_vars/t/enforce_gtid_consistency_basic.test:129
SET SESSION GTID_NEXT = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:2';
--#
-- source: suite/sys_vars/t/eq_range_index_dive_limit_basic.test:1
SET @start_global_value = @@global.eq_range_index_dive_limit;
--#
-- source: suite/sys_vars/t/eq_range_index_dive_limit_basic.test:7
select @@global.eq_range_index_dive_limit;
--#
-- source: suite/sys_vars/t/eq_range_index_dive_limit_basic.test:8
select @@session.eq_range_index_dive_limit;
--#
-- source: suite/sys_vars/t/eq_range_index_dive_limit_basic.test:9
show global variables like 'eq_range_index_dive_limit';
--#
-- source: suite/sys_vars/t/eq_range_index_dive_limit_basic.test:10
show session variables like 'eq_range_index_dive_limit';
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
-- source: suite/sys_vars/t/eq_range_index_dive_limit_basic.test:27
set session eq_range_index_dive_limit=10;
--#
-- source: suite/sys_vars/t/eq_range_index_dive_limit_basic.test:32
set session eq_range_index_dive_limit=0;
--#
-- source: suite/sys_vars/t/eq_range_index_dive_limit_basic.test:37
set session eq_range_index_dive_limit=4294967295;
--#
-- source: suite/sys_vars/t/eq_range_index_dive_limit_basic.test:40
set session eq_range_index_dive_limit=default;
--#
-- source: suite/sys_vars/t/eq_range_index_dive_limit_basic.test:55
set session eq_range_index_dive_limit=-1;
--#
-- source: suite/sys_vars/t/eq_range_index_dive_limit_basic.test:61
set session eq_range_index_dive_limit=4294967296;
--#
-- source: suite/sys_vars/t/eq_range_index_dive_limit_basic.test:73
SELECT @@global.eq_range_index_dive_limit;
--#
-- source: suite/sys_vars/t/error_count_basic.test:33
SELECT COUNT(@@SESSION.error_count);
--#
-- source: suite/sys_vars/t/error_count_basic.test:43
SET @@SESSION.error_count=1;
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
-- source: suite/sys_vars/t/event_scheduler_basic.test:36
SET @start_value = @@global.event_scheduler;
--#
-- source: suite/sys_vars/t/event_scheduler_basic.test:99
SET @@session.event_scheduler = OFF;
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
-- source: suite/sys_vars/t/event_scheduler_basic.test:150
SET event_scheduler = ON;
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
-- source: suite/sys_vars/t/explicit_defaults_for_timestamp_basic.test:7
show global variables like 'explicit_defaults_for_timestamp';
--#
-- source: suite/sys_vars/t/explicit_defaults_for_timestamp_basic.test:8
show session variables like 'explicit_defaults_for_timestamp';
--#
-- source: suite/sys_vars/t/explicit_defaults_for_timestamp_basic.test:10
select * from performance_schema.global_variables where variable_name='explicit_defaults_for_timestamp';
--#
-- source: suite/sys_vars/t/explicit_defaults_for_timestamp_basic.test:11
select * from performance_schema.session_variables where variable_name='explicit_defaults_for_timestamp';
--#
-- source: suite/sys_vars/t/explicit_defaults_for_timestamp_basic.test:18
SET SESSION explicit_defaults_for_timestamp=TRUE;
--#
-- source: suite/sys_vars/t/explicit_defaults_for_timestamp_basic.test:20
SET SESSION explicit_defaults_for_timestamp=@save_session_explicit_defaults_for_timestamp;
--#
-- source: suite/sys_vars/t/explicit_defaults_for_timestamp_basic.test:25
CREATE USER damn;
--#
-- source: suite/sys_vars/t/explicit_defaults_for_timestamp_basic.test:33
DROP USER damn;
--#
-- source: suite/sys_vars/t/explicit_defaults_for_timestamp_basic.test:40
SET explicit_defaults_for_timestamp = 0;
--#
-- source: suite/sys_vars/t/explicit_defaults_for_timestamp_basic.test:43
SET explicit_defaults_for_timestamp = default;
--#
-- source: suite/sys_vars/t/external_user_basic.test:1
SELECT @@SESSION.EXTERNAL_USER FROM DUAL;
--#
-- source: suite/sys_vars/t/flush_basic.test:36
SET @start_value = @@global.flush;
--#
-- source: suite/sys_vars/t/flush_basic.test:47
SELECT @@global.flush;
--#
-- source: suite/sys_vars/t/flush_basic.test:111
SET @@session.flush = 1;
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
-- source: suite/sys_vars/t/flush_basic.test:153
SET flush = 1;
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
-- source: suite/sys_vars/t/flush_time_basic.test:1
SET @start_global_value = @@global.flush_time;
--#
-- source: suite/sys_vars/t/flush_time_basic.test:6
select @@global.flush_time;
--#
-- source: suite/sys_vars/t/flush_time_basic.test:8
select @@session.flush_time;
--#
-- source: suite/sys_vars/t/flush_time_basic.test:9
show global variables like 'flush_time';
--#
-- source: suite/sys_vars/t/flush_time_basic.test:10
show session variables like 'flush_time';
--#
-- source: suite/sys_vars/t/flush_time_basic.test:12
select * from performance_schema.global_variables where variable_name='flush_time';
--#
-- source: suite/sys_vars/t/flush_time_basic.test:13
select * from performance_schema.session_variables where variable_name='flush_time';
--#
-- source: suite/sys_vars/t/flush_time_basic.test:22
set session flush_time=1;
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:37
SET @session_start_value = @@session.foreign_key_checks;
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:45
SET @@session.foreign_key_checks = 1;
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:46
SET @@session.foreign_key_checks = DEFAULT;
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
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:64
SET session foreign_key_checks = 0;
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:73
SET @@session.foreign_key_checks = 0;
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:85
SET @@session.foreign_key_checks = -1;
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:87
SET @@session.foreign_key_checks = 2;
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:89
SET @@session.foreign_key_checks = "T";
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:91
SET @@session.foreign_key_checks = "Y";
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:97
SET @@session.foreign_key_checks = OF;
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:103
SET @@session.foreign_key_checks = NO;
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
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:147
SET @@session.foreign_key_checks = OFF;
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:149
SET @@session.foreign_key_checks = ON;
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:157
SET @@session.foreign_key_checks = TRUE;
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:159
SET @@session.foreign_key_checks = FALSE;
--#
-- source: suite/sys_vars/t/foreign_key_checks_basic.test:166
SET @@session.foreign_key_checks = @session_start_value;
--#
-- source: suite/sys_vars/t/foreign_key_checks_func.test:55
CREATE TABLE t1(a INT PRIMARY KEY)ENGINE = INNODB;
--#
-- source: suite/sys_vars/t/foreign_key_checks_func.test:56
CREATE TABLE t2(a INT PRIMARY KEY,b INT)ENGINE = INNODB;
--#
-- source: suite/sys_vars/t/foreign_key_checks_func.test:58
ALTER TABLE t2
ADD CONSTRAINT fk FOREIGN KEY (b) REFERENCES t1 (a);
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
-- source: suite/sys_vars/t/foreign_key_checks_func.test:107
ALTER TABLE t2 DROP FOREIGN KEY fk;
--#
-- source: suite/sys_vars/t/foreign_key_checks_func.test:118
DELETE FROM t2 WHERE b not in (SELECT a from t1);
--#
-- source: suite/sys_vars/t/foreign_key_checks_func.test:123
INSERT INTO t2 values (20,2);
--#
-- source: suite/sys_vars/t/ft_boolean_syntax_basic.test:36
SET @global_start_value = @@global.ft_boolean_syntax;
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
-- source: suite/sys_vars/t/ft_boolean_syntax_basic.test:70
SET @@session.ft_boolean_syntax = '# -><()!*:""&|';
--#
-- source: suite/sys_vars/t/ft_boolean_syntax_basic.test:72
SET @@ft_boolean_syntax = '# -><()!*:""&|';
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
-- source: suite/sys_vars/t/ft_max_word_len_basic.test:7
show global variables like 'ft_max_word_len';
--#
-- source: suite/sys_vars/t/ft_max_word_len_basic.test:8
show session variables like 'ft_max_word_len';
--#
-- source: suite/sys_vars/t/ft_max_word_len_basic.test:10
select * from performance_schema.global_variables where variable_name='ft_max_word_len';
--#
-- source: suite/sys_vars/t/ft_max_word_len_basic.test:11
select * from performance_schema.session_variables where variable_name='ft_max_word_len';
--#
-- source: suite/sys_vars/t/ft_max_word_len_basic.test:20
set session ft_max_word_len=1;
--#
-- source: suite/sys_vars/t/ft_min_word_len_basic.test:4
select @@global.ft_min_word_len;
--#
-- source: suite/sys_vars/t/ft_min_word_len_basic.test:6
select @@session.ft_min_word_len;
--#
-- source: suite/sys_vars/t/ft_min_word_len_basic.test:7
show global variables like 'ft_min_word_len';
--#
-- source: suite/sys_vars/t/ft_min_word_len_basic.test:8
show session variables like 'ft_min_word_len';
--#
-- source: suite/sys_vars/t/ft_min_word_len_basic.test:10
select * from performance_schema.global_variables where variable_name='ft_min_word_len';
--#
-- source: suite/sys_vars/t/ft_min_word_len_basic.test:11
select * from performance_schema.session_variables where variable_name='ft_min_word_len';
--#
-- source: suite/sys_vars/t/ft_min_word_len_basic.test:20
set session ft_min_word_len=1;
--#
-- source: suite/sys_vars/t/ft_query_expansion_limit_basic.test:4
select @@global.ft_query_expansion_limit;
--#
-- source: suite/sys_vars/t/ft_query_expansion_limit_basic.test:6
select @@session.ft_query_expansion_limit;
--#
-- source: suite/sys_vars/t/ft_query_expansion_limit_basic.test:7
show global variables like 'ft_query_expansion_limit';
--#
-- source: suite/sys_vars/t/ft_query_expansion_limit_basic.test:8
show session variables like 'ft_query_expansion_limit';
--#
-- source: suite/sys_vars/t/ft_query_expansion_limit_basic.test:10
select * from performance_schema.global_variables where variable_name='ft_query_expansion_limit';
--#
-- source: suite/sys_vars/t/ft_query_expansion_limit_basic.test:11
select * from performance_schema.session_variables where variable_name='ft_query_expansion_limit';
--#
-- source: suite/sys_vars/t/ft_query_expansion_limit_basic.test:20
set session ft_query_expansion_limit=1;
--#
-- source: suite/sys_vars/t/ft_stopword_file_basic.test:4
select @@global.ft_stopword_file;
--#
-- source: suite/sys_vars/t/ft_stopword_file_basic.test:6
select @@session.ft_stopword_file;
--#
-- source: suite/sys_vars/t/ft_stopword_file_basic.test:7
show global variables like 'ft_stopword_file';
--#
-- source: suite/sys_vars/t/ft_stopword_file_basic.test:8
show session variables like 'ft_stopword_file';
--#
-- source: suite/sys_vars/t/ft_stopword_file_basic.test:10
select * from performance_schema.global_variables where variable_name='ft_stopword_file';
--#
-- source: suite/sys_vars/t/ft_stopword_file_basic.test:11
select * from performance_schema.session_variables where variable_name='ft_stopword_file';
--#
-- source: suite/sys_vars/t/ft_stopword_file_basic.test:20
set session ft_stopword_file=1;
--#
-- source: suite/sys_vars/t/general_log_basic.test:36
SET @start_value = @@global.general_log;
--#
-- source: suite/sys_vars/t/general_log_basic.test:46
SELECT @@global.general_log = 0;
--#
-- source: suite/sys_vars/t/general_log_basic.test:96
SET @@session.general_log = OFF;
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
-- source: suite/sys_vars/t/general_log_basic.test:147
SET general_log = ON;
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
-- source: suite/sys_vars/t/general_log_file_basic.test:38
SET @start_value = @@global.general_log_file;
--#
-- source: suite/sys_vars/t/general_log_file_basic.test:48
SET @a=concat(left(@@hostname, instr(concat(@@hostname, '.'), '.')-1), '.log');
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
-- source: suite/sys_vars/t/global_connection_memory_tracking_basic.test:9
SET @@session.global_connection_memory_tracking = ON;
--#
-- source: suite/sys_vars/t/global_connection_memory_tracking_basic.test:17
SET @@session.global_connection_memory_tracking = -5666777;
--#
-- source: suite/sys_vars/t/global_connection_memory_tracking_basic.test:25
SET @@session.global_connection_memory_tracking = -1;
--#
-- source: suite/sys_vars/t/global_connection_memory_tracking_basic.test:31
SET @@session.global_connection_memory_tracking = OFF;
--#
-- source: suite/sys_vars/t/global_connection_memory_tracking_basic.test:35
SET @@session.global_connection_memory_tracking = default;
--#
-- source: suite/sys_vars/t/global_connection_memory_tracking_basic.test:51
SET @@session.global_connection_memory_tracking = 'foo';
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:37
SET @start_global_value = @@global.group_concat_max_len;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:39
SET @start_session_value = @@session.group_concat_max_len;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:50
SELECT @@global.group_concat_max_len;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:52
SET @@session.group_concat_max_len = 200;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:53
SET @@session.group_concat_max_len = DEFAULT;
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
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:87
SET @@session.group_concat_max_len = 1;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:89
SET @@session.group_concat_max_len = 50050;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:91
SET @@session.group_concat_max_len = 65535;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:113
SET @@session.group_concat_max_len = 0;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:115
SET @@session.group_concat_max_len = -2;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:118
SET @@session.group_concat_max_len = 65530.34;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:119
SET @@session.group_concat_max_len = 65550;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:123
SET @@session.group_concat_max_len = test;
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
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:176
SET @@group_concat_max_len = 100;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:177
SELECT @@group_concat_max_len = @@local.group_concat_max_len;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:178
SELECT @@local.group_concat_max_len = @@session.group_concat_max_len;
--#
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:186
SET group_concat_max_len = 1;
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
-- source: suite/sys_vars/t/group_concat_max_len_basic.test:202
SET @@session.group_concat_max_len = @start_session_value;
--#
-- source: suite/sys_vars/t/group_concat_max_len_func.test:27
SET @save = @@global.group_concat_max_len;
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
-- source: suite/sys_vars/t/group_concat_max_len_func.test:90
SET @@session.group_concat_max_len = 10;
--#
-- source: suite/sys_vars/t/group_concat_max_len_func.test:104
SELECT @@session.group_concat_max_len = 4;
--#
-- source: suite/sys_vars/t/group_concat_max_len_func.test:108
SET @@session.group_concat_max_len = 20;
--#
-- source: suite/sys_vars/t/group_concat_max_len_func.test:123
SET @@session.group_concat_max_len = 26;
--#
-- source: suite/sys_vars/t/gtid_executed_basic.test:3
SET @start_global_value = @@global.gtid_executed;
--#
-- source: suite/sys_vars/t/gtid_executed_basic.test:9
select @@global.gtid_executed;
--#
-- source: suite/sys_vars/t/gtid_executed_basic.test:11
select @@session.gtid_executed;
--#
-- source: suite/sys_vars/t/gtid_executed_basic.test:12
show global variables like 'gtid_executed';
--#
-- source: suite/sys_vars/t/gtid_executed_basic.test:13
show session variables like 'gtid_executed';
--#
-- source: suite/sys_vars/t/gtid_executed_basic.test:15
select * from performance_schema.global_variables where variable_name='gtid_executed';
--#
-- source: suite/sys_vars/t/gtid_executed_basic.test:16
select * from performance_schema.session_variables where variable_name='gtid_executed';
--#
-- source: suite/sys_vars/t/gtid_executed_basic.test:26
set @@session.gtid_executed = '';
--#
-- source: suite/sys_vars/t/gtid_executed_compression_period_basic.test:10
SET @start_global_value = @@global.gtid_executed_compression_period;
--#
-- source: suite/sys_vars/t/gtid_executed_compression_period_basic.test:16
SELECT @@GLOBAL.gtid_executed_compression_period;
--#
-- source: suite/sys_vars/t/gtid_executed_compression_period_basic.test:18
SHOW GLOBAL VARIABLES LIKE 'gtid_executed_compression_period';
--#
-- source: suite/sys_vars/t/gtid_executed_compression_period_basic.test:21
SELECT * FROM performance_schema.global_variables WHERE
  VARIABLE_NAME = 'gtid_executed_compression_period';
--#
-- source: suite/sys_vars/t/gtid_executed_compression_period_basic.test:29
SELECT @@SESSION.gtid_executed_compression_period;
--#
-- source: suite/sys_vars/t/gtid_executed_compression_period_basic.test:32
SET SESSION gtid_executed_compression_period= 2;
--#
-- source: suite/sys_vars/t/gtid_executed_compression_period_basic.test:33
SHOW SESSION VARIABLES LIKE 'gtid_executed_compression_period';
--#
-- source: suite/sys_vars/t/gtid_executed_compression_period_basic.test:38
SELECT * FROM performance_schema.session_variables WHERE
  VARIABLE_NAME ='gtid_executed_compression_period';
--#
-- source: suite/sys_vars/t/gtid_executed_compression_period_basic.test:77
SELECT @@global.gtid_executed_compression_period;
--#
-- source: suite/sys_vars/t/gtid_mode_basic.test:8
SET @start_global_value = @@global.gtid_mode;
--#
-- source: suite/sys_vars/t/gtid_mode_basic.test:16
select @@global.gtid_mode;
--#
-- source: suite/sys_vars/t/gtid_mode_basic.test:18
select @@session.gtid_mode;
--#
-- source: suite/sys_vars/t/gtid_mode_basic.test:20
set gtid_mode = @start_global_value;
--#
-- source: suite/sys_vars/t/gtid_mode_basic.test:22
set @@session.gtid_mode = @start_global_value;
--#
-- source: suite/sys_vars/t/gtid_mode_basic.test:23
show global variables like 'gtid_mode';
--#
-- source: suite/sys_vars/t/gtid_mode_basic.test:24
show session variables like 'gtid_mode';
--#
-- source: suite/sys_vars/t/gtid_mode_basic.test:26
select * from performance_schema.global_variables where variable_name='gtid_mode';
--#
-- source: suite/sys_vars/t/gtid_mode_basic.test:27
select * from performance_schema.session_variables where variable_name='gtid_mode';
--#
-- source: suite/sys_vars/t/gtid_mode_basic.test:83
set session gtid_mode = ON;
--#
-- source: suite/sys_vars/t/gtid_mode_basic.test:140
SELECT @@global.gtid_purged;
--#
-- source: suite/sys_vars/t/gtid_next_basic.test:2
SET @start_global_value = @@session.gtid_next;
--#
-- source: suite/sys_vars/t/gtid_next_basic.test:12
select @@global.gtid_next;
--#
-- source: suite/sys_vars/t/gtid_next_basic.test:13
select @@session.gtid_next;
--#
-- source: suite/sys_vars/t/gtid_next_basic.test:14
show global variables like 'gtid_next';
--#
-- source: suite/sys_vars/t/gtid_next_basic.test:15
show session variables like 'gtid_next';
--#
-- source: suite/sys_vars/t/gtid_next_basic.test:17
select * from performance_schema.global_variables where variable_name='gtid_next';
--#
-- source: suite/sys_vars/t/gtid_next_basic.test:18
select * from performance_schema.session_variables where variable_name='gtid_next';
--#
-- source: suite/sys_vars/t/gtid_next_basic.test:26
set session gtid_next = "ANONYMOUS";
--#
-- source: suite/sys_vars/t/gtid_next_basic.test:33
set session gtid_next=default;
--#
-- source: suite/sys_vars/t/gtid_next_basic.test:41
set session gtid_next=NULL;
--#
-- source: suite/sys_vars/t/gtid_next_basic.test:65
SET @@SESSION.GTID_NEXT = default;
--#
-- source: suite/sys_vars/t/gtid_next_tag_privileges.test:112
SET GTID_NEXT= "11111111-1111-1111-1111-111111111111:bb:1";
--#
-- source: suite/sys_vars/t/gtid_next_tag_privileges.test:128
GRANT SYSTEM_VARIABLES_ADMIN ON *.* TO normal_user;
--#
-- source: suite/sys_vars/t/gtid_next_tag_privileges.test:164
GRANT TRANSACTION_GTID_TAG ON *.* TO normal_user;
--#
-- source: suite/sys_vars/t/gtid_next_tag_privileges.test:190
REVOKE SYSTEM_VARIABLES_ADMIN ON *.* FROM normal_user;
--#
-- source: suite/sys_vars/t/gtid_next_tag_privileges.test:217
GRANT SESSION_VARIABLES_ADMIN ON *.* TO normal_user;
--#
-- source: suite/sys_vars/t/gtid_next_tag_privileges.test:244
REVOKE SESSION_VARIABLES_ADMIN ON *.* FROM normal_user;
--#
-- source: suite/sys_vars/t/gtid_next_tag_privileges.test:245
GRANT REPLICATION_APPLIER ON *.* TO normal_user;
--#
-- source: suite/sys_vars/t/gtid_next_tag_privileges.test:273
DROP USER normal_user;
--#
-- source: suite/sys_vars/t/gtid_owned_basic.test:7
SET @start_global_value = @@global.gtid_owned;
--#
-- source: suite/sys_vars/t/gtid_owned_basic.test:16
select @@global.gtid_owned;
--#
-- source: suite/sys_vars/t/gtid_owned_basic.test:17
select @@session.gtid_owned;
--#
-- source: suite/sys_vars/t/gtid_owned_basic.test:18
show global variables like 'gtid_owned';
--#
-- source: suite/sys_vars/t/gtid_owned_basic.test:19
show session variables like 'gtid_owned';
--#
-- source: suite/sys_vars/t/gtid_owned_basic.test:21
select * from performance_schema.global_variables where variable_name='gtid_owned';
--#
-- source: suite/sys_vars/t/gtid_owned_basic.test:22
select * from performance_schema.session_variables where variable_name='gtid_owned';
--#
-- source: suite/sys_vars/t/gtid_owned_basic.test:31
set @@session.gtid_owned = 1;
--#
-- source: suite/sys_vars/t/gtid_owned_basic.test:38
set @@session.gtid_next = 'anonymous';
--#
-- source: suite/sys_vars/t/gtid_owned_basic.test:43
set @@session.gtid_next = 'automatic';
--#
-- source: suite/sys_vars/t/gtid_purged_basic.test:5
SET @start_global_value = @@global.gtid_purged;
--#
-- source: suite/sys_vars/t/gtid_purged_basic.test:7
SET @sql_log_bin_start_value = @@session.sql_log_bin;
--#
-- source: suite/sys_vars/t/gtid_purged_basic.test:12
select @@global.gtid_purged;
--#
-- source: suite/sys_vars/t/gtid_purged_basic.test:14
select @@session.gtid_purged;
--#
-- source: suite/sys_vars/t/gtid_purged_basic.test:15
show global variables like 'gtid_purged';
--#
-- source: suite/sys_vars/t/gtid_purged_basic.test:16
show session variables like 'gtid_purged';
--#
-- source: suite/sys_vars/t/gtid_purged_basic.test:18
select * from performance_schema.global_variables where variable_name='gtid_purged';
--#
-- source: suite/sys_vars/t/gtid_purged_basic.test:19
select * from performance_schema.session_variables where variable_name='gtid_purged';
--#
-- source: suite/sys_vars/t/gtid_purged_basic.test:41
SET @gtid_purged_new='11111111-1111-1111-1111-111111111111:1-2:4-5';
--#
-- source: suite/sys_vars/t/gtid_purged_basic.test:52
SET @@GTID_NEXT='11111111-1111-1111-1111-111111111111:3';
--#
-- source: suite/sys_vars/t/gtid_purged_basic.test:66
SET @gtid_executed_old= @@GLOBAL.GTID_EXECUTED;
--#
-- source: suite/sys_vars/t/gtid_purged_basic.test:76
SET AUTOCOMMIT= OFF;
--#
-- source: suite/sys_vars/t/gtid_purged_basic.test:77
SET @@session.sql_log_bin= @sql_log_bin_start_value;
--#
-- source: suite/sys_vars/t/gtid_purged_basic.test:78
SET AUTOCOMMIT= ON;
--#
-- source: suite/sys_vars/t/gtid_purged_basic.test:116
SET @gtid_purged_incr="11111111-1111-1111-1111-111111111111:6-6";
--#
-- source: suite/sys_vars/t/gtid_purged_tag_privileges.test:89
GRANT SYSTEM_VARIABLES_ADMIN ON *.* TO test_user;
--#
-- source: suite/sys_vars/t/gtid_purged_tag_privileges.test:103
GRANT TRANSACTION_GTID_TAG ON *.* TO test_user;
--#
-- source: suite/sys_vars/t/gtid_purged_tag_privileges.test:116
REVOKE SYSTEM_VARIABLES_ADMIN ON *.* FROM test_user;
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
-- source: suite/sys_vars/t/have_profiling_basic.test:8
show global variables like 'have_profiling';
--#
-- source: suite/sys_vars/t/have_profiling_basic.test:10
show session variables like 'have_profiling';
--#
-- source: suite/sys_vars/t/have_profiling_basic.test:13
select * from performance_schema.global_variables where variable_name='have_profiling';
--#
-- source: suite/sys_vars/t/have_profiling_basic.test:15
select * from performance_schema.session_variables where variable_name='have_profiling';
--#
-- source: suite/sys_vars/t/have_profiling_basic.test:24
set session have_profiling=1;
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
-- source: suite/sys_vars/t/histogram_generation_max_mem_size_basic.test:9
SET @@session.histogram_generation_max_mem_size = DEFAULT;
--#
-- source: suite/sys_vars/t/histogram_generation_max_mem_size_basic.test:10
SELECT @@session.histogram_generation_max_mem_size;
--#
-- source: suite/sys_vars/t/histogram_generation_max_mem_size_basic.test:15
SET @@session.histogram_generation_max_mem_size = 20000000;
--#
-- source: suite/sys_vars/t/histogram_generation_max_mem_size_basic.test:22
SET @@session.histogram_generation_max_mem_size = 0;
--#
-- source: suite/sys_vars/t/histogram_generation_max_mem_size_basic.test:28
SET @@session.histogram_generation_max_mem_size= 'NOT_CHAR_TYPE';
--#
-- source: suite/sys_vars/t/histogram_generation_max_mem_size_basic.test:30
SET @@session.histogram_generation_max_mem_size = -10;
--#
-- source: suite/sys_vars/t/histogram_generation_max_mem_size_basic.test:33
SET @@session.histogram_generation_max_mem_size = 0.5;
--#
-- source: suite/sys_vars/t/histogram_generation_max_mem_size_basic.test:39
SELECT * FROM performance_schema.session_variables
WHERE VARIABLE_NAME='histogram_generation_max_mem_size';
--#
-- source: suite/sys_vars/t/histogram_generation_max_mem_size_basic.test:45
SET @@session.histogram_generation_max_mem_size = TRUE;
--#
-- source: suite/sys_vars/t/histogram_generation_max_mem_size_basic.test:48
SET @@session.histogram_generation_max_mem_size = FALSE;
--#
-- source: suite/sys_vars/t/histogram_generation_max_mem_size_basic.test:58
CREATE USER non_root@localhost IDENTIFIED BY '';
--#
-- source: suite/sys_vars/t/histogram_generation_max_mem_size_basic.test:63
SET @@session.histogram_generation_max_mem_size = 450000000;
--#
-- source: suite/sys_vars/t/histogram_generation_max_mem_size_basic.test:67
DROP USER non_root@localhost;
--#
-- source: suite/sys_vars/t/host_cache_size_basic.test:6
select @@global.host_cache_size;
--#
-- source: suite/sys_vars/t/host_cache_size_basic.test:9
select @@session.host_cache_size;
--#
-- source: suite/sys_vars/t/host_cache_size_basic.test:11
show global variables like 'host_cache_size';
--#
-- source: suite/sys_vars/t/host_cache_size_basic.test:13
show session variables like 'host_cache_size';
--#
-- source: suite/sys_vars/t/host_cache_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='host_cache_size';
--#
-- source: suite/sys_vars/t/host_cache_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='host_cache_size';
--#
-- source: suite/sys_vars/t/host_cache_size_basic.test:40
set session host_cache_size=1;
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
-- source: suite/sys_vars/t/identity_basic.test:37
SET @start_value = @@session.identity;
--#
-- source: suite/sys_vars/t/identity_basic.test:46
SET @@session.identity = 99;
--#
-- source: suite/sys_vars/t/identity_basic.test:49
SELECT @@session.identity;
--#
-- source: suite/sys_vars/t/identity_basic.test:57
SET @@session.identity = @start_value;
--#
-- source: suite/sys_vars/t/identity_basic.test:58
SELECT @@session.identity = 0;
--#
-- source: suite/sys_vars/t/identity_basic.test:66
SET @@session.identity = 0;
--#
-- source: suite/sys_vars/t/identity_basic.test:68
SET @@session.identity = 1099;
--#
-- source: suite/sys_vars/t/identity_basic.test:70
SET @@session.identity = 1800;
--#
-- source: suite/sys_vars/t/identity_basic.test:72
SET @@session.identity = 65535;
--#
-- source: suite/sys_vars/t/identity_basic.test:81
SET @@session.identity = -1;
--#
-- source: suite/sys_vars/t/identity_basic.test:83
SET @@session.identity = 100000000000;
--#
-- source: suite/sys_vars/t/identity_basic.test:86
SET @@session.identity = 10000.01;
--#
-- source: suite/sys_vars/t/identity_basic.test:88
SET @@session.identity = -1024;
--#
-- source: suite/sys_vars/t/identity_basic.test:90
SET @@session.identity = 42949672950;
--#
-- source: suite/sys_vars/t/identity_basic.test:93
SET @@session.identity = " ";
--#
-- source: suite/sys_vars/t/identity_basic.test:96
SET @@session.identity = ' ';
--#
-- source: suite/sys_vars/t/identity_basic.test:100
SET @@session.identity = ON;
--#
-- source: suite/sys_vars/t/identity_basic.test:103
SET @@session.identity = 'test';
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
-- source: suite/sys_vars/t/identity_basic.test:150
SET @@session.identity = TRUE;
--#
-- source: suite/sys_vars/t/identity_basic.test:152
SET @@session.identity = FALSE;
--#
-- source: suite/sys_vars/t/identity_basic.test:161
SET @@session.identity = 1;
--#
-- source: suite/sys_vars/t/identity_basic.test:162
SELECT @@identity = @@session.identity;
--#
-- source: suite/sys_vars/t/identity_basic.test:163
SELECT @@session.identity = @@local.identity;
--#
-- source: suite/sys_vars/t/identity_basic.test:172
SET identity = 1;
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
-- source: suite/sys_vars/t/immediate_server_version_basic.test:24
SHOW VARIABLES LIKE 'immediate_server_version';
--#
-- source: suite/sys_vars/t/immediate_server_version_basic.test:30
SET @@SESSION.immediate_server_version = 123456;
--#
-- source: suite/sys_vars/t/immediate_server_version_basic.test:40
SET @@SESSION.immediate_server_version = -123456;
--#
-- source: suite/sys_vars/t/immediate_server_version_basic.test:47
SET @@SESSION.immediate_server_version = 0;
--#
-- source: suite/sys_vars/t/immediate_server_version_basic.test:54
SET @@SESSION.immediate_server_version = 123456789012345678901;
--#
-- source: suite/sys_vars/t/immediate_server_version_basic.test:61
SET @@SESSION.immediate_server_version = 'xyz';
--#
-- source: suite/sys_vars/t/immediate_server_version_basic.test:68
SET @@SESSION.immediate_server_version = xyz;
--#
-- source: suite/sys_vars/t/immediate_server_version_basic.test:75
SET @@SESSION.immediate_server_version = 36028797018963969;
--#
-- source: suite/sys_vars/t/immediate_server_version_basic.test:82
SET @@SESSION.immediate_server_version = 18446744073709551615;
--#
-- source: suite/sys_vars/t/immediate_server_version_basic.test:90
SET @@SESSION.immediate_server_version = 18446744073709551616;
--#
-- source: suite/sys_vars/t/immediate_server_version_basic.test:124
CREATE USER nosuper;
--#
-- source: suite/sys_vars/t/immediate_server_version_basic.test:127
SET SESSION immediate_server_version = 0;
--#
-- source: suite/sys_vars/t/immediate_server_version_basic.test:130
DROP USER nosuper;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:4
SELECT @@global.information_schema_stats_expiry;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:6
SET @@session.information_schema_stats_expiry = DEFAULT;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:7
SELECT @@session.information_schema_stats_expiry;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:17
SET @@session.information_schema_stats_expiry =6000;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:56
SET @@session.information_schema_stats_expiry = ON;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:60
SET @@session.information_schema_stats_expiry = OFF;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:62
SET @@session.information_schema_stats_expiry = True;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:65
SET @@session.information_schema_stats_expiry = False;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:70
SET @@session.information_schema_stats_expiry = "Test";
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:72
SET @@session.information_schema_stats_expiry = 65530.34;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:75
SET @@session.information_schema_stats_expiry = 'test';
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:76
SET @@session.information_schema_stats_expiry = 0;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:79
SET @@session.information_schema_stats_expiry = ' ';
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:87
SELECT @@information_schema_stats_expiry = @@global.information_schema_stats_expiry;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:92
SET @@information_schema_stats_expiry = 100;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:93
SELECT @@information_schema_stats_expiry = @@local.information_schema_stats_expiry;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:94
SELECT @@local.information_schema_stats_expiry = @@session.information_schema_stats_expiry;
--#
-- source: suite/sys_vars/t/information_schema_stats_expiry_basic.test:97
SET @@session.information_schema_stats_expiry = default;
--#
-- source: suite/sys_vars/t/init_connect_basic.test:35
SET @global_start_value = @@global.init_connect;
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
-- source: suite/sys_vars/t/init_connect_basic.test:72
SET @@session.init_connect = '';
--#
-- source: suite/sys_vars/t/init_connect_basic.test:74
SET @@init_connect = '';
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
-- source: suite/sys_vars/t/init_connect_basic.test:100
SHOW VARIABLES LIKE 'init_connect';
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
-- source: suite/sys_vars/t/init_file_basic.test:7
show global variables like 'init_file';
--#
-- source: suite/sys_vars/t/init_file_basic.test:8
show session variables like 'init_file';
--#
-- source: suite/sys_vars/t/init_file_basic.test:10
select * from performance_schema.global_variables where variable_name='init_file';
--#
-- source: suite/sys_vars/t/init_file_basic.test:11
select * from performance_schema.session_variables where variable_name='init_file';
--#
-- source: suite/sys_vars/t/init_file_basic.test:20
set session init_file=1;
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_basic.test:7
SET @start_global_value = @@global.innodb_adaptive_flushing;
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
-- source: suite/sys_vars/t/innodb_adaptive_flushing_basic.test:18
show global variables like 'innodb_adaptive_flushing';
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_basic.test:19
show session variables like 'innodb_adaptive_flushing';
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_adaptive_flushing';
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_adaptive_flushing';
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_basic.test:53
set session innodb_adaptive_flushing='OFF';
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_basic.test:55
set @@session.innodb_adaptive_flushing='ON';
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_basic.test:81
SELECT @@global.innodb_adaptive_flushing;
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_lwm_basic.test:37
SET @global_start_value = @@global.innodb_adaptive_flushing_lwm;
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_lwm_basic.test:47
SELECT @@global.innodb_adaptive_flushing_lwm;
--#
-- source: suite/sys_vars/t/innodb_adaptive_flushing_lwm_basic.test:55
SET innodb_adaptive_flushing_lwm = 1;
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
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_basic.test:7
SET @start_global_value = @@global.innodb_adaptive_hash_index;
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_basic.test:14
select @@global.innodb_adaptive_hash_index in (0, 1);
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_basic.test:17
select @@session.innodb_adaptive_hash_index;
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_basic.test:18
show global variables like 'innodb_adaptive_hash_index';
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_basic.test:19
show session variables like 'innodb_adaptive_hash_index';
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_adaptive_hash_index';
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_adaptive_hash_index';
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_basic.test:53
set session innodb_adaptive_hash_index='OFF';
--#
-- source: suite/sys_vars/t/innodb_adaptive_hash_index_basic.test:55
set @@session.innodb_adaptive_hash_index='ON';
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
-- source: suite/sys_vars/t/innodb_api_bk_commit_interval_basic.test:6
SET @start_global_value = @@global.innodb_api_bk_commit_interval;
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
-- source: suite/sys_vars/t/innodb_api_bk_commit_interval_basic.test:19
SHOW global variables LIKE 'innodb_api_bk_commit_interval';
--#
-- source: suite/sys_vars/t/innodb_api_bk_commit_interval_basic.test:20
SHOW session variables LIKE 'innodb_api_bk_commit_interval';
--#
-- source: suite/sys_vars/t/innodb_api_bk_commit_interval_basic.test:22
SELECT * FROM performance_schema.global_variables 
WHERE variable_name='innodb_api_bk_commit_interval';
--#
-- source: suite/sys_vars/t/innodb_api_bk_commit_interval_basic.test:24
SELECT * FROM performance_schema.session_variables 
WHERE variable_name='innodb_api_bk_commit_interval';
--#
-- source: suite/sys_vars/t/innodb_api_bk_commit_interval_basic.test:40
SET session innodb_api_bk_commit_interval=1;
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
-- source: suite/sys_vars/t/innodb_api_trx_level_basic.test:6
SET @start_global_value = @@global.innodb_api_trx_level;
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
-- source: suite/sys_vars/t/innodb_api_trx_level_basic.test:19
SHOW global variables LIKE 'innodb_api_trx_level';
--#
-- source: suite/sys_vars/t/innodb_api_trx_level_basic.test:20
SHOW session variables LIKE 'innodb_api_trx_level';
--#
-- source: suite/sys_vars/t/innodb_api_trx_level_basic.test:22
SELECT * FROM performance_schema.global_variables 
WHERE variable_name='innodb_api_trx_level';
--#
-- source: suite/sys_vars/t/innodb_api_trx_level_basic.test:24
SELECT * FROM performance_schema.session_variables 
WHERE variable_name='innodb_api_trx_level';
--#
-- source: suite/sys_vars/t/innodb_api_trx_level_basic.test:40
SET session innodb_api_trx_level=1;
--#
-- source: suite/sys_vars/t/innodb_autoextend_increment_basic.test:38
SET @global_start_value = @@global.innodb_autoextend_increment ;
--#
-- source: suite/sys_vars/t/innodb_autoextend_increment_basic.test:47
SELECT @@global.innodb_autoextend_increment ;
--#
-- source: suite/sys_vars/t/innodb_autoextend_increment_basic.test:55
SET innodb_autoextend_increment  = 1;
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
-- source: suite/sys_vars/t/innodb_autoinc_lock_mode_basic.test:37
SET @global_start_value = @@global.innodb_autoinc_lock_mode;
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
-- source: suite/sys_vars/t/innodb_background_drop_list_empty_basic.test:10
SET @orig = @@global.innodb_background_drop_list_empty;
--#
-- source: suite/sys_vars/t/innodb_background_drop_list_empty_basic.test:16
SELECT @@global.innodb_background_drop_list_empty;
--#
-- source: suite/sys_vars/t/innodb_buf_flush_list_now_basic.test:9
SELECT @@global.innodb_buf_flush_list_now;
--#
-- source: suite/sys_vars/t/innodb_buf_flush_list_now_basic.test:21
set innodb_buf_flush_list_now = ON;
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
-- source: suite/sys_vars/t/innodb_buffer_pool_dump_at_shutdown_basic.test:9
SET @orig = @@global.innodb_buffer_pool_dump_at_shutdown;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_dump_at_shutdown_basic.test:14
SELECT @@global.innodb_buffer_pool_dump_at_shutdown;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_dump_now_basic.test:7
SET @orig = @@global.innodb_buffer_pool_dump_now;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_dump_now_basic.test:13
SELECT @@global.innodb_buffer_pool_dump_now;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_dump_pct_basic.test:56
SET innodb_buffer_pool_dump_pct=50;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_evict_basic.test:4
SELECT @@global.innodb_buffer_pool_evict;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_filename_basic.test:11
SET @orig = @@global.innodb_buffer_pool_filename;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_in_core_file_basic.test:6
SELECT @@session.innodb_buffer_pool_in_core_file;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_in_core_file_basic.test:8
SHOW GLOBAL VARIABLES LIKE 'innodb_buffer_pool_in_core_file';
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_in_core_file_basic.test:9
SHOW SESSION VARIABLES LIKE 'innodb_buffer_pool_in_core_file';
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
-- source: suite/sys_vars/t/innodb_buffer_pool_load_abort_basic.test:7
SET @orig = @@global.innodb_buffer_pool_load_abort;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_load_abort_basic.test:14
SELECT @@global.innodb_buffer_pool_load_abort;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_load_at_startup_basic.test:7
SET @orig = @@global.innodb_buffer_pool_load_at_startup;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_load_now_basic.test:20
SET @orig = @@global.innodb_buffer_pool_load_now;
--#
-- source: suite/sys_vars/t/innodb_buffer_pool_size_basic.test:31
SET @start_buffer_pool_size = @@GLOBAL.innodb_buffer_pool_size;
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
-- source: suite/sys_vars/t/innodb_change_buffer_max_size_basic.test:7
SET @start_global_value = @@global.innodb_change_buffer_max_size;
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
-- source: suite/sys_vars/t/innodb_change_buffer_max_size_basic.test:18
show global variables like 'innodb_change_buffer_max_size';
--#
-- source: suite/sys_vars/t/innodb_change_buffer_max_size_basic.test:19
show session variables like 'innodb_change_buffer_max_size';
--#
-- source: suite/sys_vars/t/innodb_change_buffer_max_size_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_change_buffer_max_size';
--#
-- source: suite/sys_vars/t/innodb_change_buffer_max_size_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_change_buffer_max_size';
--#
-- source: suite/sys_vars/t/innodb_change_buffer_max_size_basic.test:35
set session innodb_change_buffer_max_size=1;
--#
-- source: suite/sys_vars/t/innodb_change_buffer_max_size_basic.test:70
SELECT @@global.innodb_change_buffer_max_size;
--#
-- source: suite/sys_vars/t/innodb_change_buffering_basic.test:7
SET @start_global_value = @@global.innodb_change_buffering;
--#
-- source: suite/sys_vars/t/innodb_change_buffering_basic.test:14
select @@global.innodb_change_buffering in ('all', 'deletes', 'changes', 'inserts', 'none', 'purges');
--#
-- source: suite/sys_vars/t/innodb_change_buffering_basic.test:17
select @@session.innodb_change_buffering;
--#
-- source: suite/sys_vars/t/innodb_change_buffering_basic.test:18
show global variables like 'innodb_change_buffering';
--#
-- source: suite/sys_vars/t/innodb_change_buffering_basic.test:19
show session variables like 'innodb_change_buffering';
--#
-- source: suite/sys_vars/t/innodb_change_buffering_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_change_buffering';
--#
-- source: suite/sys_vars/t/innodb_change_buffering_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_change_buffering';
--#
-- source: suite/sys_vars/t/innodb_change_buffering_basic.test:41
set session innodb_change_buffering='some';
--#
-- source: suite/sys_vars/t/innodb_change_buffering_basic.test:43
set @@session.innodb_change_buffering='some';
--#
-- source: suite/sys_vars/t/innodb_change_buffering_debug_basic.test:3
SET @start_global_value = @@global.innodb_change_buffering_debug;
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
-- source: suite/sys_vars/t/innodb_change_buffering_debug_basic.test:13
show global variables like 'innodb_change_buffering_debug';
--#
-- source: suite/sys_vars/t/innodb_change_buffering_debug_basic.test:14
show session variables like 'innodb_change_buffering_debug';
--#
-- source: suite/sys_vars/t/innodb_change_buffering_debug_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_change_buffering_debug';
--#
-- source: suite/sys_vars/t/innodb_change_buffering_debug_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_change_buffering_debug';
--#
-- source: suite/sys_vars/t/innodb_change_buffering_debug_basic.test:36
set session innodb_change_buffering_debug='some';
--#
-- source: suite/sys_vars/t/innodb_change_buffering_debug_basic.test:38
set @@session.innodb_change_buffering_debug='some';
--#
-- source: suite/sys_vars/t/innodb_change_buffering_debug_basic.test:59
SELECT @@global.innodb_change_buffering_debug;
--#
-- source: suite/sys_vars/t/innodb_checksum_algorithm_basic.test:4
SET @orig = @@global.innodb_checksum_algorithm;
--#
-- source: suite/sys_vars/t/innodb_cmp_per_index_enabled_basic.test:4
SELECT @@global.innodb_cmp_per_index_enabled;
--#
-- source: suite/sys_vars/t/innodb_cmp_per_index_enabled_basic.test:33
CREATE TABLE t (a INT) ENGINE=INNODB KEY_BLOCK_SIZE=8;
--#
-- source: suite/sys_vars/t/innodb_commit_concurrency_basic.test:37
SET @global_start_value = @@global.innodb_commit_concurrency;
--#
-- source: suite/sys_vars/t/innodb_commit_concurrency_basic.test:47
SELECT @@global.innodb_commit_concurrency;
--#
-- source: suite/sys_vars/t/innodb_commit_concurrency_basic.test:55
SET innodb_commit_concurrency = 1;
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
-- source: suite/sys_vars/t/innodb_compress_debug_basic.test:8
SET @backup_global_value = @@global.innodb_compress_debug;
--#
-- source: suite/sys_vars/t/innodb_compress_debug_basic.test:11
SET @start_global_value = @@global.innodb_compress_debug;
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
-- source: suite/sys_vars/t/innodb_compress_debug_basic.test:22
show global variables like 'innodb_compress_debug';
--#
-- source: suite/sys_vars/t/innodb_compress_debug_basic.test:23
show session variables like 'innodb_compress_debug';
--#
-- source: suite/sys_vars/t/innodb_compress_debug_basic.test:24
select * from performance_schema.global_variables where variable_name='innodb_compress_debug';
--#
-- source: suite/sys_vars/t/innodb_compress_debug_basic.test:25
select * from performance_schema.session_variables where variable_name='innodb_compress_debug';
--#
-- source: suite/sys_vars/t/innodb_compress_debug_basic.test:35
set session innodb_compress_debug="none";
--#
-- source: suite/sys_vars/t/innodb_compress_debug_basic.test:71
SELECT @@global.innodb_compress_debug;
--#
-- source: suite/sys_vars/t/innodb_compression_failure_threshold_pct_basic.test:38
SET @global_start_value = @@global.innodb_compression_failure_threshold_pct;
--#
-- source: suite/sys_vars/t/innodb_compression_failure_threshold_pct_basic.test:48
SELECT @@global.innodb_compression_failure_threshold_pct;
--#
-- source: suite/sys_vars/t/innodb_compression_failure_threshold_pct_basic.test:56
SET innodb_compression_failure_threshold_pct = 1;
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
-- source: suite/sys_vars/t/innodb_compression_level_basic.test:7
SET @start_global_value = @@global.innodb_compression_level;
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
-- source: suite/sys_vars/t/innodb_compression_level_basic.test:18
show global variables like 'innodb_compression_level';
--#
-- source: suite/sys_vars/t/innodb_compression_level_basic.test:19
show session variables like 'innodb_compression_level';
--#
-- source: suite/sys_vars/t/innodb_compression_level_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_compression_level';
--#
-- source: suite/sys_vars/t/innodb_compression_level_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_compression_level';
--#
-- source: suite/sys_vars/t/innodb_compression_level_basic.test:35
set session innodb_compression_level=4;
--#
-- source: suite/sys_vars/t/innodb_compression_level_basic.test:71
SELECT @@global.innodb_compression_level;
--#
-- source: suite/sys_vars/t/innodb_compression_pad_pct_max_basic.test:38
SET @global_start_value = @@global.innodb_compression_pad_pct_max;
--#
-- source: suite/sys_vars/t/innodb_compression_pad_pct_max_basic.test:47
SELECT @@global.innodb_compression_pad_pct_max;
--#
-- source: suite/sys_vars/t/innodb_compression_pad_pct_max_basic.test:55
SET innodb_compression_pad_pct_max = 1;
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
-- source: suite/sys_vars/t/innodb_concurrency_tickets_basic.test:37
SET @global_start_value = @@global.innodb_concurrency_tickets;
--#
-- source: suite/sys_vars/t/innodb_concurrency_tickets_basic.test:47
SELECT @@global.innodb_concurrency_tickets;
--#
-- source: suite/sys_vars/t/innodb_concurrency_tickets_basic.test:55
SET innodb_concurrency_tickets = 1;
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
-- source: suite/sys_vars/t/innodb_ddl_buffer_size_basic.test:7
SHOW GLOBAL VARIABLES LIKE  'innodb_ddl_buffer_size';
--#
-- source: suite/sys_vars/t/innodb_ddl_buffer_size_basic.test:8
SHOW SESSION VARIABLES LIKE 'innodb_ddl_buffer_size';
--#
-- source: suite/sys_vars/t/innodb_ddl_buffer_size_basic.test:10
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='innodb_ddl_buffer_size';
--#
-- source: suite/sys_vars/t/innodb_ddl_buffer_size_basic.test:13
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='innodb_ddl_buffer_size';
--#
-- source: suite/sys_vars/t/innodb_ddl_buffer_size_basic.test:20
set session innodb_ddl_buffer_size=65535;
--#
-- source: suite/sys_vars/t/innodb_ddl_buffer_size_basic.test:24
set session innodb_ddl_buffer_size=65536;
--#
-- source: suite/sys_vars/t/innodb_ddl_buffer_size_basic.test:34
set session innodb_ddl_buffer_size=4294967297;
--#
-- source: suite/sys_vars/t/innodb_ddl_buffer_size_basic.test:38
set session innodb_ddl_buffer_size=4294967295;
--#
-- source: suite/sys_vars/t/innodb_ddl_buffer_size_basic.test:48
set session innodb_ddl_buffer_size=1048576;
--#
-- source: suite/sys_vars/t/innodb_ddl_threads_basic.test:4
SELECT @@global.innodb_ddl_threads;
--#
-- source: suite/sys_vars/t/innodb_ddl_threads_basic.test:5
SELECT @@session.innodb_ddl_threads;
--#
-- source: suite/sys_vars/t/innodb_ddl_threads_basic.test:7
SHOW GLOBAL VARIABLES LIKE  'innodb_ddl_threads';
--#
-- source: suite/sys_vars/t/innodb_ddl_threads_basic.test:8
SHOW SESSION VARIABLES LIKE 'innodb_ddl_threads';
--#
-- source: suite/sys_vars/t/innodb_ddl_threads_basic.test:10
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='innodb_ddl_threads';
--#
-- source: suite/sys_vars/t/innodb_ddl_threads_basic.test:13
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='innodb_ddl_threads';
--#
-- source: suite/sys_vars/t/innodb_ddl_threads_basic.test:20
set session innodb_ddl_threads=8;
--#
-- source: suite/sys_vars/t/innodb_ddl_threads_basic.test:24
set session innodb_ddl_threads=4;
--#
-- source: suite/sys_vars/t/innodb_deadlock_detect_basic.test:2
SET @start_global_value = @@global.innodb_deadlock_detect;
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
-- source: suite/sys_vars/t/innodb_deadlock_detect_basic.test:15
show global variables like 'innodb_deadlock_detect';
--#
-- source: suite/sys_vars/t/innodb_deadlock_detect_basic.test:16
show session variables like 'innodb_deadlock_detect';
--#
-- source: suite/sys_vars/t/innodb_deadlock_detect_basic.test:23
set session innodb_deadlock_detect='OFF';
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
-- source: suite/sys_vars/t/innodb_directories_basic.test:8
show global variables like 'innodb_directories';
--#
-- source: suite/sys_vars/t/innodb_directories_basic.test:9
show session variables like 'innodb_directories';
--#
-- source: suite/sys_vars/t/innodb_directories_basic.test:11
select * from performance_schema.global_variables where variable_name='innodb_directories';
--#
-- source: suite/sys_vars/t/innodb_directories_basic.test:12
select * from performance_schema.session_variables where variable_name='innodb_directories';
--#
-- source: suite/sys_vars/t/innodb_directories_basic.test:19
set session innodb_directories=1;
--#
-- source: suite/sys_vars/t/innodb_disable_background_merge_basic.test:10
SET @orig = @@global.innodb_disable_background_merge;
--#
-- source: suite/sys_vars/t/innodb_disable_sort_file_cache_basic.test:7
SET @start_global_value = @@global.innodb_disable_sort_file_cache;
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
-- source: suite/sys_vars/t/innodb_disable_sort_file_cache_basic.test:18
show global variables like 'innodb_disable_sort_file_cache';
--#
-- source: suite/sys_vars/t/innodb_disable_sort_file_cache_basic.test:19
show session variables like 'innodb_disable_sort_file_cache';
--#
-- source: suite/sys_vars/t/innodb_disable_sort_file_cache_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_disable_sort_file_cache';
--#
-- source: suite/sys_vars/t/innodb_disable_sort_file_cache_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_disable_sort_file_cache';
--#
-- source: suite/sys_vars/t/innodb_disable_sort_file_cache_basic.test:53
set session innodb_disable_sort_file_cache='OFF';
--#
-- source: suite/sys_vars/t/innodb_disable_sort_file_cache_basic.test:55
set @@session.innodb_disable_sort_file_cache='ON';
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
-- source: suite/sys_vars/t/innodb_doublewrite_dir_basic.test:9
show global variables like 'innodb_doublewrite_dir';
--#
-- source: suite/sys_vars/t/innodb_doublewrite_dir_basic.test:10
show session variables like 'innodb_doublewrite_dir';
--#
-- source: suite/sys_vars/t/innodb_doublewrite_dir_basic.test:12
select * from performance_schema.global_variables where variable_name='innodb_doublewrite_dir';
--#
-- source: suite/sys_vars/t/innodb_doublewrite_dir_basic.test:13
select * from performance_schema.session_variables where variable_name='innodb_doublewrite_dir';
--#
-- source: suite/sys_vars/t/innodb_doublewrite_dir_basic.test:20
set session innodb_doublewrite_dir=1;
--#
-- source: suite/sys_vars/t/innodb_doublewrite_files_basic.test:4
select @@global.innodb_doublewrite_files in (2, 64);
--#
-- source: suite/sys_vars/t/innodb_doublewrite_files_basic.test:5
select @@global.innodb_doublewrite_files;
--#
-- source: suite/sys_vars/t/innodb_doublewrite_files_basic.test:6
show global variables like 'innodb_doublewrite_files';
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
-- source: suite/sys_vars/t/innodb_extend_and_initialize_basic.test:30
CALL mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* ignoring option '--innodb-extend-and-initialize'");
--#
-- source: suite/sys_vars/t/innodb_extend_and_initialize_basic.test:40
SET @start_global_value = @@global.innodb_extend_and_initialize;
--#
-- source: suite/sys_vars/t/innodb_extend_and_initialize_basic.test:43
SET @start_session_value = @@session.innodb_extend_and_initialize;
--#
-- source: suite/sys_vars/t/innodb_extend_and_initialize_basic.test:49
SELECT @@global.innodb_extend_and_initialize;
--#
-- source: suite/sys_vars/t/innodb_extend_and_initialize_basic.test:59
SET @@session.innodb_extend_and_initialize = DEFAULT;
--#
-- source: suite/sys_vars/t/innodb_fast_shutdown_basic.test:38
SET @global_start_value = @@global.innodb_fast_shutdown;
--#
-- source: suite/sys_vars/t/innodb_fast_shutdown_basic.test:58
SET innodb_fast_shutdown = 1;
--#
-- source: suite/sys_vars/t/innodb_fast_shutdown_basic.test:59
SELECT @@innodb_fast_shutdown;
--#
-- source: suite/sys_vars/t/innodb_fast_shutdown_basic.test:62
SELECT global.innodb_fast_shutdown;
--#
-- source: suite/sys_vars/t/innodb_fast_shutdown_basic.test:134
SET @@session.innodb_fast_shutdown = 0;
--#
-- source: suite/sys_vars/t/innodb_fast_shutdown_basic.test:137
SET @@innodb_fast_shutdown = 0;
--#
-- source: suite/sys_vars/t/innodb_fast_shutdown_basic.test:139
SET @@local.innodb_fast_shutdown = 0;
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
-- source: suite/sys_vars/t/innodb_fil_make_page_dirty_debug_basic.test:21
set innodb_fil_make_page_dirty_debug = ON;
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
-- source: suite/sys_vars/t/innodb_file_per_table_basic.test:26
SET @start_global_value = @@global.innodb_file_per_table;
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
-- source: suite/sys_vars/t/innodb_fill_factor_basic.test:13
show global variables like 'innodb_fill_factor';
--#
-- source: suite/sys_vars/t/innodb_fill_factor_basic.test:14
show session variables like 'innodb_fill_factor';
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
-- source: suite/sys_vars/t/innodb_flush_log_at_timeout_basic.test:39
SET @global_start_value = @@global.innodb_flush_log_at_timeout;
--#
-- source: suite/sys_vars/t/innodb_flush_log_at_timeout_basic.test:51
SELECT @@global.innodb_flush_log_at_timeout;
--#
-- source: suite/sys_vars/t/innodb_flush_log_at_timeout_basic.test:59
SET innodb_flush_log_at_timeout = 1;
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
-- source: suite/sys_vars/t/innodb_flush_log_at_trx_commit_basic.test:39
SET @global_start_value = @@global.innodb_flush_log_at_trx_commit;
--#
-- source: suite/sys_vars/t/innodb_flush_log_at_trx_commit_basic.test:59
SET innodb_flush_log_at_trx_commit = 1;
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
-- source: suite/sys_vars/t/innodb_flush_method_unix.test:5
call mtr.add_suppression("Failed to set O_DIRECT");
--#
-- source: suite/sys_vars/t/innodb_flush_method_unix.test:8
call mtr.add_suppression("Failed to set DIRECTIO_ON");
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
-- source: suite/sys_vars/t/innodb_flush_neighbors_basic.test:7
SET @start_global_value = @@global.innodb_flush_neighbors;
--#
-- source: suite/sys_vars/t/innodb_flush_neighbors_basic.test:13
select @@global.innodb_flush_neighbors;
--#
-- source: suite/sys_vars/t/innodb_flush_neighbors_basic.test:15
select @@session.innodb_flush_neighbors;
--#
-- source: suite/sys_vars/t/innodb_flush_neighbors_basic.test:16
show global variables like 'innodb_flush_neighbors';
--#
-- source: suite/sys_vars/t/innodb_flush_neighbors_basic.test:17
show session variables like 'innodb_flush_neighbors';
--#
-- source: suite/sys_vars/t/innodb_flush_neighbors_basic.test:19
select * from performance_schema.global_variables where variable_name='innodb_flush_neighbors';
--#
-- source: suite/sys_vars/t/innodb_flush_neighbors_basic.test:20
select * from performance_schema.session_variables where variable_name='innodb_flush_neighbors';
--#
-- source: suite/sys_vars/t/innodb_flush_neighbors_basic.test:57
set session innodb_flush_neighbors=0;
--#
-- source: suite/sys_vars/t/innodb_flush_neighbors_basic.test:59
set @@session.innodb_flush_neighbors=1;
--#
-- source: suite/sys_vars/t/innodb_flush_neighbors_basic.test:84
SELECT @@global.innodb_flush_neighbors;
--#
-- source: suite/sys_vars/t/innodb_flush_sync_basic.test:2
SET @start_global_value = @@global.innodb_flush_sync;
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
-- source: suite/sys_vars/t/innodb_flush_sync_basic.test:13
show global variables like 'innodb_flush_sync';
--#
-- source: suite/sys_vars/t/innodb_flush_sync_basic.test:14
show session variables like 'innodb_flush_sync';
--#
-- source: suite/sys_vars/t/innodb_flush_sync_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_flush_sync';
--#
-- source: suite/sys_vars/t/innodb_flush_sync_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_flush_sync';
--#
-- source: suite/sys_vars/t/innodb_flush_sync_basic.test:48
set session innodb_flush_sync='OFF';
--#
-- source: suite/sys_vars/t/innodb_flush_sync_basic.test:50
set @@session.innodb_flush_sync='ON';
--#
-- source: suite/sys_vars/t/innodb_flushing_avg_loops_basic.test:37
SET @global_start_value = @@global.innodb_flushing_avg_loops;
--#
-- source: suite/sys_vars/t/innodb_flushing_avg_loops_basic.test:47
SELECT @@global.innodb_flushing_avg_loops;
--#
-- source: suite/sys_vars/t/innodb_flushing_avg_loops_basic.test:55
SET innodb_flushing_avg_loops = 1;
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
-- source: suite/sys_vars/t/innodb_force_recovery_crash_basic.test:10
show global variables like 'innodb_force_recovery_crash';
--#
-- source: suite/sys_vars/t/innodb_force_recovery_crash_basic.test:11
show session variables like 'innodb_force_recovery_crash';
--#
-- source: suite/sys_vars/t/innodb_force_recovery_crash_basic.test:13
select * from performance_schema.global_variables where variable_name='innodb_force_recovery_crash';
--#
-- source: suite/sys_vars/t/innodb_force_recovery_crash_basic.test:14
select * from performance_schema.session_variables where variable_name='innodb_force_recovery_crash';
--#
-- source: suite/sys_vars/t/innodb_force_recovery_crash_basic.test:25
set session innodb_force_recovery_crash='some';
--#
-- source: suite/sys_vars/t/innodb_force_recovery_crash_basic.test:27
set @@session.innodb_force_recovery_crash='some';
--#
-- source: suite/sys_vars/t/innodb_fsync_freq_basic.test:7
SELECT @orig_fsync_threshold;
--#
-- source: suite/sys_vars/t/innodb_fsync_freq_basic.test:10
SELECT @@global.innodb_fsync_threshold;
--#
-- source: suite/sys_vars/t/innodb_ft_aux_table_basic.test:7
SET @start_global_value = @@global.innodb_ft_aux_table;
--#
-- source: suite/sys_vars/t/innodb_ft_aux_table_basic.test:14
select @@session.innodb_ft_aux_table;
--#
-- source: suite/sys_vars/t/innodb_ft_aux_table_basic.test:15
show global variables like 'innodb_ft_aux_table';
--#
-- source: suite/sys_vars/t/innodb_ft_aux_table_basic.test:16
show session variables like 'innodb_ft_aux_table';
--#
-- source: suite/sys_vars/t/innodb_ft_aux_table_basic.test:18
select * from performance_schema.global_variables where variable_name='innodb_ft_aux_table';
--#
-- source: suite/sys_vars/t/innodb_ft_aux_table_basic.test:19
select * from performance_schema.session_variables where variable_name='innodb_ft_aux_table';
--#
-- source: suite/sys_vars/t/innodb_ft_aux_table_basic.test:23
set session innodb_ft_aux_table='Salmon';
--#
-- source: suite/sys_vars/t/innodb_ft_aux_table_basic.test:25
set @@session.innodb_ft_aux_table='Salmon';
--#
-- source: suite/sys_vars/t/innodb_ft_aux_table_basic.test:42
SELECT @@global.innodb_ft_aux_table;
--#
-- source: suite/sys_vars/t/innodb_ft_aux_table_basic.test:44
set @a:=repeat(':/',128);
--#
-- source: suite/sys_vars/t/innodb_ft_aux_table_basic.test:47
set @a:=repeat(':/',256);
--#
-- source: suite/sys_vars/t/innodb_ft_cache_size_basic.test:10
select @@global.innodb_ft_cache_size;
--#
-- source: suite/sys_vars/t/innodb_ft_cache_size_basic.test:12
select @@session.innodb_ft_cache_size;
--#
-- source: suite/sys_vars/t/innodb_ft_cache_size_basic.test:13
show global variables like 'innodb_ft_cache_size';
--#
-- source: suite/sys_vars/t/innodb_ft_cache_size_basic.test:14
show session variables like 'innodb_ft_cache_size';
--#
-- source: suite/sys_vars/t/innodb_ft_cache_size_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_ft_cache_size';
--#
-- source: suite/sys_vars/t/innodb_ft_cache_size_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_ft_cache_size';
--#
-- source: suite/sys_vars/t/innodb_ft_cache_size_basic.test:26
set session innodb_ft_cache_size=1;
--#
-- source: suite/sys_vars/t/innodb_ft_enable_diag_print_basic.test:7
SET @start_global_value = @@global.innodb_ft_enable_diag_print;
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
-- source: suite/sys_vars/t/innodb_ft_enable_diag_print_basic.test:18
show global variables like 'innodb_ft_enable_diag_print';
--#
-- source: suite/sys_vars/t/innodb_ft_enable_diag_print_basic.test:19
show session variables like 'innodb_ft_enable_diag_print';
--#
-- source: suite/sys_vars/t/innodb_ft_enable_diag_print_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_ft_enable_diag_print';
--#
-- source: suite/sys_vars/t/innodb_ft_enable_diag_print_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_ft_enable_diag_print';
--#
-- source: suite/sys_vars/t/innodb_ft_enable_diag_print_basic.test:53
set session innodb_ft_enable_diag_print='OFF';
--#
-- source: suite/sys_vars/t/innodb_ft_enable_diag_print_basic.test:55
set @@session.innodb_ft_enable_diag_print='ON';
--#
-- source: suite/sys_vars/t/innodb_ft_enable_diag_print_basic.test:81
SELECT @@global.innodb_ft_enable_diag_print;
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:7
SET @start_global_value = @@global.innodb_ft_enable_stopword;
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
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:18
show global variables like 'innodb_ft_enable_stopword';
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:19
show session variables like 'innodb_ft_enable_stopword';
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_ft_enable_stopword';
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_ft_enable_stopword';
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:29
set session innodb_ft_enable_stopword='OFF';
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:37
set @@session.innodb_ft_enable_stopword=1;
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:45
set session innodb_ft_enable_stopword=0;
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:53
set @@session.innodb_ft_enable_stopword='ON';
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:67
set session innodb_ft_enable_stopword=1.1;
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:71
set session innodb_ft_enable_stopword=1e1;
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:75
set session innodb_ft_enable_stopword=2;
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:79
set session innodb_ft_enable_stopword='AUTO';
--#
-- source: suite/sys_vars/t/innodb_ft_enable_stopword_basic.test:83
set session innodb_ft_enable_stopword=-7;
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
-- source: suite/sys_vars/t/innodb_ft_max_token_size_basic.test:13
show global variables like 'innodb_ft_max_token_size';
--#
-- source: suite/sys_vars/t/innodb_ft_max_token_size_basic.test:14
show session variables like 'innodb_ft_max_token_size';
--#
-- source: suite/sys_vars/t/innodb_ft_max_token_size_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_ft_max_token_size';
--#
-- source: suite/sys_vars/t/innodb_ft_max_token_size_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_ft_max_token_size';
--#
-- source: suite/sys_vars/t/innodb_ft_max_token_size_basic.test:26
set session innodb_ft_max_token_size=1;
--#
-- source: suite/sys_vars/t/innodb_ft_min_token_size_basic.test:10
select @@global.innodb_ft_min_token_size;
--#
-- source: suite/sys_vars/t/innodb_ft_min_token_size_basic.test:12
select @@session.innodb_ft_min_token_size;
--#
-- source: suite/sys_vars/t/innodb_ft_min_token_size_basic.test:13
show global variables like 'innodb_ft_min_token_size';
--#
-- source: suite/sys_vars/t/innodb_ft_min_token_size_basic.test:14
show session variables like 'innodb_ft_min_token_size';
--#
-- source: suite/sys_vars/t/innodb_ft_min_token_size_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_ft_min_token_size';
--#
-- source: suite/sys_vars/t/innodb_ft_min_token_size_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_ft_min_token_size';
--#
-- source: suite/sys_vars/t/innodb_ft_min_token_size_basic.test:26
set session innodb_ft_min_token_size=1;
--#
-- source: suite/sys_vars/t/innodb_ft_num_word_optimize_basic.test:7
SET @start_global_value = @@global.innodb_ft_num_word_optimize;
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
-- source: suite/sys_vars/t/innodb_ft_num_word_optimize_basic.test:18
show global variables like 'innodb_ft_num_word_optimize';
--#
-- source: suite/sys_vars/t/innodb_ft_num_word_optimize_basic.test:19
show session variables like 'innodb_ft_num_word_optimize';
--#
-- source: suite/sys_vars/t/innodb_ft_num_word_optimize_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_ft_num_word_optimize';
--#
-- source: suite/sys_vars/t/innodb_ft_num_word_optimize_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_ft_num_word_optimize';
--#
-- source: suite/sys_vars/t/innodb_ft_num_word_optimize_basic.test:35
set session innodb_ft_num_word_optimize=1000;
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
-- source: suite/sys_vars/t/innodb_ft_result_cache_limit_basic.test:13
show global variables like 'innodb_ft_result_cache_limit';
--#
-- source: suite/sys_vars/t/innodb_ft_result_cache_limit_basic.test:14
show session variables like 'innodb_ft_result_cache_limit';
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
-- source: suite/sys_vars/t/innodb_ft_server_stopword_table_basic.test:7
SET @start_global_value = @@global.innodb_ft_server_stopword_table;
--#
-- source: suite/sys_vars/t/innodb_ft_server_stopword_table_basic.test:14
select @@session.innodb_ft_server_stopword_table;
--#
-- source: suite/sys_vars/t/innodb_ft_server_stopword_table_basic.test:15
show global variables like 'innodb_ft_server_stopword_table';
--#
-- source: suite/sys_vars/t/innodb_ft_server_stopword_table_basic.test:16
show session variables like 'innodb_ft_server_stopword_table';
--#
-- source: suite/sys_vars/t/innodb_ft_server_stopword_table_basic.test:18
select * from performance_schema.global_variables where variable_name='innodb_ft_server_stopword_table';
--#
-- source: suite/sys_vars/t/innodb_ft_server_stopword_table_basic.test:19
select * from performance_schema.session_variables where variable_name='innodb_ft_server_stopword_table';
--#
-- source: suite/sys_vars/t/innodb_ft_server_stopword_table_basic.test:22
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* user stopword table Salmon does not exist.");
--#
-- source: suite/sys_vars/t/innodb_ft_server_stopword_table_basic.test:25
set session innodb_ft_server_stopword_table='Salmon';
--#
-- source: suite/sys_vars/t/innodb_ft_server_stopword_table_basic.test:27
set @@session.innodb_ft_server_stopword_table='Salmon';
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
-- source: suite/sys_vars/t/innodb_ft_sort_pll_degree_basic.test:13
show global variables like 'innodb_ft_sort_pll_degree';
--#
-- source: suite/sys_vars/t/innodb_ft_sort_pll_degree_basic.test:14
show session variables like 'innodb_ft_sort_pll_degree';
--#
-- source: suite/sys_vars/t/innodb_ft_sort_pll_degree_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_ft_sort_pll_degree';
--#
-- source: suite/sys_vars/t/innodb_ft_sort_pll_degree_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_ft_sort_pll_degree';
--#
-- source: suite/sys_vars/t/innodb_ft_sort_pll_degree_basic.test:26
set session innodb_ft_sort_pll_degree=1;
--#
-- source: suite/sys_vars/t/innodb_ft_total_cache_size_basic.test:10
select @@global.innodb_ft_total_cache_size;
--#
-- source: suite/sys_vars/t/innodb_ft_total_cache_size_basic.test:12
select @@session.innodb_ft_total_cache_size;
--#
-- source: suite/sys_vars/t/innodb_ft_total_cache_size_basic.test:13
show global variables like 'innodb_ft_total_cache_size';
--#
-- source: suite/sys_vars/t/innodb_ft_total_cache_size_basic.test:14
show session variables like 'innodb_ft_total_cache_size';
--#
-- source: suite/sys_vars/t/innodb_ft_total_cache_size_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_ft_total_cache_size';
--#
-- source: suite/sys_vars/t/innodb_ft_total_cache_size_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_ft_total_cache_size';
--#
-- source: suite/sys_vars/t/innodb_ft_total_cache_size_basic.test:26
set session innodb_ft_total_cache_size=1;
--#
-- source: suite/sys_vars/t/innodb_ft_user_stopword_table_basic.test:7
SET @start_global_value = @@global.innodb_ft_user_stopword_table;
--#
-- source: suite/sys_vars/t/innodb_ft_user_stopword_table_basic.test:13
select @@session.innodb_ft_user_stopword_table;
--#
-- source: suite/sys_vars/t/innodb_ft_user_stopword_table_basic.test:15
show global variables like 'innodb_ft_user_stopword_table';
--#
-- source: suite/sys_vars/t/innodb_ft_user_stopword_table_basic.test:16
show session variables like 'innodb_ft_user_stopword_table';
--#
-- source: suite/sys_vars/t/innodb_ft_user_stopword_table_basic.test:19
select * from performance_schema.global_variables where variable_name='innodb_ft_user_stopword_table';
--#
-- source: suite/sys_vars/t/innodb_ft_user_stopword_table_basic.test:20
select * from performance_schema.session_variables where variable_name='innodb_ft_user_stopword_table';
--#
-- source: suite/sys_vars/t/innodb_ft_user_stopword_table_basic.test:26
set session innodb_ft_user_stopword_table='Salmon';
--#
-- source: suite/sys_vars/t/innodb_ft_user_stopword_table_basic.test:29
set @@session.innodb_ft_user_stopword_table='Salmon';
--#
-- source: suite/sys_vars/t/innodb_idle_flush_pct_basic.test:5
SET @start_global_value = @@global.innodb_idle_flush_pct;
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
-- source: suite/sys_vars/t/innodb_idle_flush_pct_basic.test:16
show global variables like 'innodb_idle_flush_pct';
--#
-- source: suite/sys_vars/t/innodb_idle_flush_pct_basic.test:17
show session variables like 'innodb_idle_flush_pct';
--#
-- source: suite/sys_vars/t/innodb_idle_flush_pct_basic.test:18
select * from performance_schema.global_variables where variable_name='innodb_idle_flush_pct';
--#
-- source: suite/sys_vars/t/innodb_idle_flush_pct_basic.test:19
select * from performance_schema.session_variables where variable_name='innodb_idle_flush_pct';
--#
-- source: suite/sys_vars/t/innodb_idle_flush_pct_basic.test:29
set session innodb_idle_flush_pct=1;
--#
-- source: suite/sys_vars/t/innodb_idle_flush_pct_basic.test:64
SELECT @@global.innodb_idle_flush_pct;
--#
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:3
SET @start_global_value = @@global.innodb_interpreter;
--#
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:9
select @@global.innodb_interpreter;
--#
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:12
show global variables like 'innodb_interpreter';
--#
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:13
show session variables like 'innodb_interpreter';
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
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:35
SET SESSION innodb_interpreter = CONCAT('find_fil_page_lsn ', @space_id, ' 0');
--#
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:36
SELECT @@session.innodb_interpreter_output INTO @fil_page_lsn;
--#
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:37
SET SESSION innodb_interpreter = 'make_ondisk_root_page_zeroes test/t1';
--#
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:57
SET @cmd = CONCAT('find_fil_page_lsn ', @space_id, ' 0');
--#
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:79
SET SESSION innodb_interpreter = 'find_flush_sync_lsn';
--#
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:80
SELECT @@session.innodb_interpreter_output INTO @lsn;
--#
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:86
SELECT @@global.innodb_interpreter;
--#
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:94
SET SESSION innodb_interpreter = null;
--#
-- source: suite/sys_vars/t/innodb_interpreter_basic.test:96
SET SESSION innodb_interpreter = 0;
--#
-- source: suite/sys_vars/t/innodb_interpreter_output_basic.test:4
SELECT @@global.innodb_interpreter_output;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_basic.test:7
SET @start_io_capacity = @@global.innodb_io_capacity;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_basic.test:8
SELECT @start_io_capacity;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_basic.test:10
SET @start_max_io_capacity = @@global.innodb_io_capacity_max;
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
-- source: suite/sys_vars/t/innodb_io_capacity_basic.test:21
show global variables like 'innodb_io_capacity';
--#
-- source: suite/sys_vars/t/innodb_io_capacity_basic.test:22
show session variables like 'innodb_io_capacity';
--#
-- source: suite/sys_vars/t/innodb_io_capacity_basic.test:24
select * from performance_schema.global_variables where variable_name='innodb_io_capacity';
--#
-- source: suite/sys_vars/t/innodb_io_capacity_basic.test:25
select * from performance_schema.session_variables where variable_name='innodb_io_capacity';
--#
-- source: suite/sys_vars/t/innodb_io_capacity_basic.test:38
set session innodb_io_capacity=233;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_basic.test:84
SELECT @@global.innodb_io_capacity;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_basic.test:87
SELECT @@global.innodb_io_capacity_max;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_max_basic.test:7
SET @start_innodb_max_capacity = @@global.innodb_io_capacity_max;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_max_basic.test:8
SELECT @start_innodb_max_capacity;
--#
-- source: suite/sys_vars/t/innodb_io_capacity_max_basic.test:10
SET @start_innodb_capacity = @@global.innodb_io_capacity;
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
-- source: suite/sys_vars/t/innodb_io_capacity_max_basic.test:21
show global variables like 'innodb_io_capacity_max';
--#
-- source: suite/sys_vars/t/innodb_io_capacity_max_basic.test:22
show session variables like 'innodb_io_capacity_max';
--#
-- source: suite/sys_vars/t/innodb_io_capacity_max_basic.test:24
select * from performance_schema.global_variables where variable_name='innodb_io_capacity_max';
--#
-- source: suite/sys_vars/t/innodb_io_capacity_max_basic.test:25
select * from performance_schema.session_variables where variable_name='innodb_io_capacity_max';
--#
-- source: suite/sys_vars/t/innodb_io_capacity_max_basic.test:38
set session innodb_io_capacity_max=444;
--#
-- source: suite/sys_vars/t/innodb_limit_optimistic_insert_debug_basic.test:3
SET @start_global_value = @@global.innodb_limit_optimistic_insert_debug;
--#
-- source: suite/sys_vars/t/innodb_limit_optimistic_insert_debug_basic.test:9
select @@global.innodb_limit_optimistic_insert_debug;
--#
-- source: suite/sys_vars/t/innodb_limit_optimistic_insert_debug_basic.test:11
select @@session.innodb_limit_optimistic_insert_debug;
--#
-- source: suite/sys_vars/t/innodb_limit_optimistic_insert_debug_basic.test:12
show global variables like 'innodb_limit_optimistic_insert_debug';
--#
-- source: suite/sys_vars/t/innodb_limit_optimistic_insert_debug_basic.test:13
show session variables like 'innodb_limit_optimistic_insert_debug';
--#
-- source: suite/sys_vars/t/innodb_limit_optimistic_insert_debug_basic.test:15
select * from performance_schema.global_variables where variable_name='innodb_limit_optimistic_insert_debug';
--#
-- source: suite/sys_vars/t/innodb_limit_optimistic_insert_debug_basic.test:16
select * from performance_schema.session_variables where variable_name='innodb_limit_optimistic_insert_debug';
--#
-- source: suite/sys_vars/t/innodb_limit_optimistic_insert_debug_basic.test:35
set session innodb_limit_optimistic_insert_debug='some';
--#
-- source: suite/sys_vars/t/innodb_limit_optimistic_insert_debug_basic.test:37
set @@session.innodb_limit_optimistic_insert_debug='some';
--#
-- source: suite/sys_vars/t/innodb_limit_optimistic_insert_debug_basic.test:55
SELECT @@global.innodb_limit_optimistic_insert_debug;
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:26
SET @start_global_value=@@global.innodb_lock_wait_timeout;
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:33
SELECT COUNT(@@GLOBAL.innodb_lock_wait_timeout);
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:44
SET session innodb_lock_wait_timeout=60;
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
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:104
set @@session.innodb_lock_wait_timeout=100;
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:105
set @@session.innodb_lock_wait_timeout=DEFAULT;
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:106
select @@session.innodb_lock_wait_timeout;
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:119
SET @@session.innodb_lock_wait_timeout=1;
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:121
SET @@session.innodb_lock_wait_timeout=1024;
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:123
SET @@session.innodb_lock_wait_timeout=1073741824;
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:148
SET @@session.innodb_lock_wait_timeout="T";
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:150
SET @@session.innodb_lock_wait_timeout=-1024;
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:152
SET @@session.innodb_lock_wait_timeout=1073999999;
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:155
SET @@session.innodb_lock_wait_timeout=' ';
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:158
SET @@session.innodb_lock_wait_timeout=" ";
--#
-- source: suite/sys_vars/t/innodb_lock_wait_timeout_basic.test:161
SET @@session.innodb_lock_wait_timeout=1.1;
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
-- source: suite/sys_vars/t/innodb_log_checkpoint_fuzzy_now_basic.test:3
SET @start_global_value = @@global.innodb_log_checkpoint_fuzzy_now;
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
-- source: suite/sys_vars/t/innodb_log_checkpoint_fuzzy_now_basic.test:13
show global variables like 'innodb_log_checkpoint_fuzzy_now';
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_fuzzy_now_basic.test:14
show session variables like 'innodb_log_checkpoint_fuzzy_now';
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_fuzzy_now_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_log_checkpoint_fuzzy_now';
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_fuzzy_now_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_log_checkpoint_fuzzy_now';
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_fuzzy_now_basic.test:56
set session innodb_log_checkpoint_fuzzy_now='some';
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_fuzzy_now_basic.test:59
set @@session.innodb_log_checkpoint_fuzzy_now='some';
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
-- source: suite/sys_vars/t/innodb_log_checkpoint_now_basic.test:13
show global variables like 'innodb_log_checkpoint_now';
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_now_basic.test:14
show session variables like 'innodb_log_checkpoint_now';
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_now_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_log_checkpoint_now';
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_now_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_log_checkpoint_now';
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_now_basic.test:56
set session innodb_log_checkpoint_now='some';
--#
-- source: suite/sys_vars/t/innodb_log_checkpoint_now_basic.test:59
set @@session.innodb_log_checkpoint_now='some';
--#
-- source: suite/sys_vars/t/innodb_log_checksums_basic.test:3
SET @orig = @@global.innodb_log_checksums;
--#
-- source: suite/sys_vars/t/innodb_log_checksums_basic.test:8
SELECT @@global.innodb_log_checksums;
--#
-- source: suite/sys_vars/t/innodb_log_checksums_basic.test:23
SET innodb_log_checksums = OFF;
--#
-- source: suite/sys_vars/t/innodb_log_compressed_pages_basic.test:2
SET @start_global_value = @@global.innodb_log_compressed_pages;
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
-- source: suite/sys_vars/t/innodb_log_flush_now_basic.test:3
SET @start_global_value = @@global.innodb_log_flush_now;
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
-- source: suite/sys_vars/t/innodb_log_flush_now_basic.test:13
show global variables like 'innodb_log_flush_now';
--#
-- source: suite/sys_vars/t/innodb_log_flush_now_basic.test:14
show session variables like 'innodb_log_flush_now';
--#
-- source: suite/sys_vars/t/innodb_log_flush_now_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_log_flush_now';
--#
-- source: suite/sys_vars/t/innodb_log_flush_now_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_log_flush_now';
--#
-- source: suite/sys_vars/t/innodb_log_flush_now_basic.test:56
set session innodb_log_flush_now='some';
--#
-- source: suite/sys_vars/t/innodb_log_flush_now_basic.test:59
set @@session.innodb_log_flush_now='some';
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
-- source: suite/sys_vars/t/innodb_log_write_ahead_size_basic.test:2
SET @start_global_value = @@global.innodb_log_write_ahead_size;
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
-- source: suite/sys_vars/t/innodb_log_write_ahead_size_basic.test:19
SHOW global variables LIKE 'innodb_log_write_ahead_size';
--#
-- source: suite/sys_vars/t/innodb_log_write_ahead_size_basic.test:20
SHOW session variables LIKE 'innodb_log_write_ahead_size';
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
-- source: suite/sys_vars/t/innodb_log_write_ahead_size_basic.test:40
SET session innodb_log_write_ahead_size=2048;
--#
-- source: suite/sys_vars/t/innodb_log_writer_threads_basic.test:2
SET @orig = @@global.innodb_log_writer_threads;
--#
-- source: suite/sys_vars/t/innodb_log_writer_threads_basic.test:5
SELECT @@global.innodb_log_writer_threads;
--#
-- source: suite/sys_vars/t/innodb_log_writer_threads_basic.test:23
SET innodb_log_writer_threads = OFF;
--#
-- source: suite/sys_vars/t/innodb_lru_scan_depth_basic.test:7
SET @start_global_value = @@global.innodb_lru_scan_depth;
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
-- source: suite/sys_vars/t/innodb_lru_scan_depth_basic.test:18
show global variables like 'innodb_lru_scan_depth';
--#
-- source: suite/sys_vars/t/innodb_lru_scan_depth_basic.test:19
show session variables like 'innodb_lru_scan_depth';
--#
-- source: suite/sys_vars/t/innodb_lru_scan_depth_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_lru_scan_depth';
--#
-- source: suite/sys_vars/t/innodb_lru_scan_depth_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_lru_scan_depth';
--#
-- source: suite/sys_vars/t/innodb_lru_scan_depth_basic.test:35
set session innodb_lru_scan_depth=444;
--#
-- source: suite/sys_vars/t/innodb_lru_scan_depth_basic.test:65
SELECT @@global.innodb_lru_scan_depth;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_basic.test:37
SET @global_start_value = @@global.innodb_max_dirty_pages_pct;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_basic.test:42
SET @global_start_max_dirty_lwm_value = @@global.innodb_max_dirty_pages_pct_lwm;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_basic.test:43
SELECT @global_start_max_dirty_lwm_value;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_basic.test:47
SELECT @@global.innodb_max_dirty_pages_pct_lwm;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_basic.test:64
SET innodb_max_dirty_pages_pct = 1;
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
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_func.test:27
SET @innodb_max_dirty_pages_pct = @@global.innodb_max_dirty_pages_pct;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_func.test:62
DROP PROCEDURE IF EXISTS add_records;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_func.test:63
DROP PROCEDURE IF EXISTS add_until;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_func.test:64
DROP PROCEDURE IF EXISTS check_pct;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_func.test:65
DROP FUNCTION IF EXISTS dirty_pct;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_lwm_basic.test:37
SET @pct_lwm_start_value = @@global.innodb_max_dirty_pages_pct_lwm;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_lwm_basic.test:38
SELECT @pct_lwm_start_value;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_lwm_basic.test:40
SET @pct_start_value = @@global.innodb_max_dirty_pages_pct;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_lwm_basic.test:41
SELECT @pct_start_value;
--#
-- source: suite/sys_vars/t/innodb_max_dirty_pages_pct_lwm_basic.test:58
SET innodb_max_dirty_pages_pct_lwm = 1;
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
-- source: suite/sys_vars/t/innodb_max_purge_lag_basic.test:36
SET @global_start_value = @@global.innodb_max_purge_lag;
--#
-- source: suite/sys_vars/t/innodb_max_purge_lag_basic.test:46
SELECT @@global.innodb_max_purge_lag;
--#
-- source: suite/sys_vars/t/innodb_max_purge_lag_basic.test:54
SET innodb_max_purge_lag = 1;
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
-- source: suite/sys_vars/t/innodb_merge_threshold_set_all_debug_basic.test:24
set innodb_merge_threshold_set_all_debug = 50;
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
-- source: suite/sys_vars/t/innodb_old_blocks_pct_basic.test:7
SET @start_global_value = @@global.innodb_old_blocks_pct;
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
-- source: suite/sys_vars/t/innodb_old_blocks_pct_basic.test:18
show global variables like 'innodb_old_blocks_pct';
--#
-- source: suite/sys_vars/t/innodb_old_blocks_pct_basic.test:19
show session variables like 'innodb_old_blocks_pct';
--#
-- source: suite/sys_vars/t/innodb_old_blocks_pct_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_old_blocks_pct';
--#
-- source: suite/sys_vars/t/innodb_old_blocks_pct_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_old_blocks_pct';
--#
-- source: suite/sys_vars/t/innodb_old_blocks_pct_basic.test:35
set session innodb_old_blocks_pct=1;
--#
-- source: suite/sys_vars/t/innodb_old_blocks_pct_basic.test:82
SELECT @@global.innodb_old_blocks_pct;
--#
-- source: suite/sys_vars/t/innodb_old_blocks_time_basic.test:7
SET @start_global_value = @@global.innodb_old_blocks_time;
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
-- source: suite/sys_vars/t/innodb_old_blocks_time_basic.test:18
show global variables like 'innodb_old_blocks_time';
--#
-- source: suite/sys_vars/t/innodb_old_blocks_time_basic.test:19
show session variables like 'innodb_old_blocks_time';
--#
-- source: suite/sys_vars/t/innodb_old_blocks_time_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_old_blocks_time';
--#
-- source: suite/sys_vars/t/innodb_old_blocks_time_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_old_blocks_time';
--#
-- source: suite/sys_vars/t/innodb_old_blocks_time_basic.test:35
set session innodb_old_blocks_time=1;
--#
-- source: suite/sys_vars/t/innodb_old_blocks_time_basic.test:57
SELECT @@global.innodb_old_blocks_time;
--#
-- source: suite/sys_vars/t/innodb_online_alter_log_max_size_basic.test:2
SET @start_global_value = @@global.innodb_online_alter_log_max_size;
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
-- source: suite/sys_vars/t/innodb_online_alter_log_max_size_basic.test:12
show global variables like 'innodb_online_alter_log_max_size';
--#
-- source: suite/sys_vars/t/innodb_online_alter_log_max_size_basic.test:13
show session variables like 'innodb_online_alter_log_max_size';
--#
-- source: suite/sys_vars/t/innodb_online_alter_log_max_size_basic.test:15
select * from performance_schema.global_variables where variable_name='innodb_online_alter_log_max_size';
--#
-- source: suite/sys_vars/t/innodb_online_alter_log_max_size_basic.test:16
select * from performance_schema.session_variables where variable_name='innodb_online_alter_log_max_size';
--#
-- source: suite/sys_vars/t/innodb_online_alter_log_max_size_basic.test:35
set session innodb_online_alter_log_max_size='some';
--#
-- source: suite/sys_vars/t/innodb_online_alter_log_max_size_basic.test:37
set @@session.innodb_online_alter_log_max_size='some';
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
-- source: suite/sys_vars/t/innodb_optimize_fulltext_only_basic.test:7
SET @start_global_value = @@global.innodb_optimize_fulltext_only;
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
-- source: suite/sys_vars/t/innodb_optimize_fulltext_only_basic.test:18
show global variables like 'innodb_optimize_fulltext_only';
--#
-- source: suite/sys_vars/t/innodb_optimize_fulltext_only_basic.test:19
show session variables like 'innodb_optimize_fulltext_only';
--#
-- source: suite/sys_vars/t/innodb_optimize_fulltext_only_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_optimize_fulltext_only';
--#
-- source: suite/sys_vars/t/innodb_optimize_fulltext_only_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_optimize_fulltext_only';
--#
-- source: suite/sys_vars/t/innodb_optimize_fulltext_only_basic.test:53
set session innodb_optimize_fulltext_only='OFF';
--#
-- source: suite/sys_vars/t/innodb_optimize_fulltext_only_basic.test:55
set @@session.innodb_optimize_fulltext_only='ON';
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
-- source: suite/sys_vars/t/innodb_page_hash_locks_basic.test:10
show global variables like 'innodb_page_hash_locks';
--#
-- source: suite/sys_vars/t/innodb_page_hash_locks_basic.test:11
show session variables like 'innodb_page_hash_locks';
--#
-- source: suite/sys_vars/t/innodb_page_hash_locks_basic.test:13
select * from performance_schema.global_variables where variable_name='innodb_page_hash_locks';
--#
-- source: suite/sys_vars/t/innodb_page_hash_locks_basic.test:14
select * from performance_schema.session_variables where variable_name='innodb_page_hash_locks';
--#
-- source: suite/sys_vars/t/innodb_page_hash_locks_basic.test:23
set @@session.innodb_page_hash_locks='some';
--#
-- source: suite/sys_vars/t/innodb_page_size_basic.test:7
SET @orig = @@global.innodb_page_size;
--#
-- source: suite/sys_vars/t/innodb_parallel_read_threads_basic.test:2
SET @start_global_value = @@global.innodb_parallel_read_threads;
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
-- source: suite/sys_vars/t/innodb_parallel_read_threads_basic.test:11
show global variables like 'innodb_parallel_read_threads';
--#
-- source: suite/sys_vars/t/innodb_parallel_read_threads_basic.test:12
show session variables like 'innodb_parallel_read_threads';
--#
-- source: suite/sys_vars/t/innodb_parallel_read_threads_basic.test:14
select * from performance_schema.global_variables where variable_name='innodb_parallel_read_threads';
--#
-- source: suite/sys_vars/t/innodb_parallel_read_threads_basic.test:15
select * from performance_schema.session_variables where variable_name='innodb_parallel_read_threads';
--#
-- source: suite/sys_vars/t/innodb_parallel_read_threads_basic.test:45
set session innodb_parallel_read_threads=2;
--#
-- source: suite/sys_vars/t/innodb_parallel_read_threads_basic.test:46
set @@session.innodb_parallel_read_threads=3;
--#
-- source: suite/sys_vars/t/innodb_parallel_read_threads_basic.test:70
SELECT @@global.innodb_parallel_read_threads;
--#
-- source: suite/sys_vars/t/innodb_print_all_deadlocks_basic.test:6
SET @start_global_value = @@global.innodb_print_all_deadlocks;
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
-- source: suite/sys_vars/t/innodb_print_all_deadlocks_basic.test:17
SHOW global variables LIKE 'innodb_print_all_deadlocks';
--#
-- source: suite/sys_vars/t/innodb_print_all_deadlocks_basic.test:18
SHOW session variables LIKE 'innodb_print_all_deadlocks';
--#
-- source: suite/sys_vars/t/innodb_print_all_deadlocks_basic.test:20
SELECT * FROM performance_schema.global_variables 
WHERE variable_name='innodb_print_all_deadlocks';
--#
-- source: suite/sys_vars/t/innodb_print_all_deadlocks_basic.test:22
SELECT * FROM performance_schema.session_variables 
WHERE variable_name='innodb_print_all_deadlocks';
--#
-- source: suite/sys_vars/t/innodb_print_all_deadlocks_basic.test:62
SET session innodb_print_all_deadlocks='OFF';
--#
-- source: suite/sys_vars/t/innodb_print_all_deadlocks_basic.test:64
SET @@session.innodb_print_all_deadlocks='ON';
--#
-- source: suite/sys_vars/t/innodb_purge_batch_size_basic.test:37
SET @global_start_value = @@global.innodb_purge_batch_size;
--#
-- source: suite/sys_vars/t/innodb_purge_batch_size_basic.test:47
SELECT @@global.innodb_purge_batch_size;
--#
-- source: suite/sys_vars/t/innodb_purge_batch_size_basic.test:55
SET innodb_purge_batch_size = 1;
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
-- source: suite/sys_vars/t/innodb_purge_rseg_truncate_frequency_basic.test:38
SET @global_start_value = @@global.innodb_purge_rseg_truncate_frequency;
--#
-- source: suite/sys_vars/t/innodb_purge_rseg_truncate_frequency_basic.test:48
SELECT @@global.innodb_purge_rseg_truncate_frequency;
--#
-- source: suite/sys_vars/t/innodb_purge_rseg_truncate_frequency_basic.test:57
SET innodb_purge_rseg_truncate_frequency = 1;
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
-- source: suite/sys_vars/t/innodb_purge_run_now_basic.test:22
SET @orig = @@global.innodb_purge_run_now;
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
-- source: suite/sys_vars/t/innodb_random_read_ahead_basic.test:7
SET @start_global_value = @@global.innodb_random_read_ahead;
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
-- source: suite/sys_vars/t/innodb_random_read_ahead_basic.test:18
show global variables like 'innodb_random_read_ahead';
--#
-- source: suite/sys_vars/t/innodb_random_read_ahead_basic.test:19
show session variables like 'innodb_random_read_ahead';
--#
-- source: suite/sys_vars/t/innodb_random_read_ahead_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_random_read_ahead';
--#
-- source: suite/sys_vars/t/innodb_random_read_ahead_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_random_read_ahead';
--#
-- source: suite/sys_vars/t/innodb_random_read_ahead_basic.test:53
set session innodb_random_read_ahead='OFF';
--#
-- source: suite/sys_vars/t/innodb_random_read_ahead_basic.test:55
set @@session.innodb_random_read_ahead='ON';
--#
-- source: suite/sys_vars/t/innodb_random_read_ahead_basic.test:81
SELECT @@global.innodb_random_read_ahead;
--#
-- source: suite/sys_vars/t/innodb_read_ahead_threshold_basic.test:7
SET @start_global_value = @@global.innodb_read_ahead_threshold;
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
-- source: suite/sys_vars/t/innodb_read_ahead_threshold_basic.test:18
show global variables like 'innodb_read_ahead_threshold';
--#
-- source: suite/sys_vars/t/innodb_read_ahead_threshold_basic.test:19
show session variables like 'innodb_read_ahead_threshold';
--#
-- source: suite/sys_vars/t/innodb_read_ahead_threshold_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_read_ahead_threshold';
--#
-- source: suite/sys_vars/t/innodb_read_ahead_threshold_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_read_ahead_threshold';
--#
-- source: suite/sys_vars/t/innodb_read_ahead_threshold_basic.test:35
set session innodb_read_ahead_threshold=1;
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
-- source: suite/sys_vars/t/innodb_read_io_threads_basic.test:13
show global variables like 'innodb_read_io_threads';
--#
-- source: suite/sys_vars/t/innodb_read_io_threads_basic.test:14
show session variables like 'innodb_read_io_threads';
--#
-- source: suite/sys_vars/t/innodb_read_io_threads_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_read_io_threads';
--#
-- source: suite/sys_vars/t/innodb_read_io_threads_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_read_io_threads';
--#
-- source: suite/sys_vars/t/innodb_read_io_threads_basic.test:26
set session innodb_read_io_threads=1;
--#
-- source: suite/sys_vars/t/innodb_read_only_basic.test:6
select @@global.innodb_read_only;
--#
-- source: suite/sys_vars/t/innodb_read_only_basic.test:8
select @@session.innodb_read_only;
--#
-- source: suite/sys_vars/t/innodb_read_only_basic.test:9
show global variables like 'innodb_read_only';
--#
-- source: suite/sys_vars/t/innodb_read_only_basic.test:10
show session variables like 'innodb_read_only';
--#
-- source: suite/sys_vars/t/innodb_read_only_basic.test:12
select * from performance_schema.global_variables where variable_name='innodb_read_only';
--#
-- source: suite/sys_vars/t/innodb_read_only_basic.test:13
select * from performance_schema.session_variables where variable_name='innodb_read_only';
--#
-- source: suite/sys_vars/t/innodb_read_only_basic.test:20
set session innodb_read_only=1;
--#
-- source: suite/sys_vars/t/innodb_redo_log_archive_dirs_basic.test:7
SET @innodb_redo_log_archive_dirs_sav= @@global.innodb_redo_log_archive_dirs;
--#
-- source: suite/sys_vars/t/innodb_redo_log_archive_dirs_basic.test:73
SET innodb_redo_log_archive_dirs="label1:/dir1";
--#
-- source: suite/sys_vars/t/innodb_redo_log_archive_dirs_basic.test:75
SET @@local.innodb_redo_log_archive_dirs="label1:/dir1";
--#
-- source: suite/sys_vars/t/innodb_redo_log_archive_dirs_basic.test:77
SET @@innodb_redo_log_archive_dirs="label1:/dir1";
--#
-- source: suite/sys_vars/t/innodb_redo_log_archive_dirs_basic.test:79
SET @@session.innodb_redo_log_archive_dirs="label1:/dir1";
--#
-- source: suite/sys_vars/t/innodb_redo_log_archive_dirs_basic.test:104
DROP PROCEDURE IF EXISTS test.innodb_redo_log_archive_dirs;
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
-- source: suite/sys_vars/t/innodb_redo_log_capacity_basic.test:31
SET @start_log_capacity = @@GLOBAL.innodb_redo_log_capacity;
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
-- source: suite/sys_vars/t/innodb_redo_log_encrypt_basic.test:2
call mtr.add_suppression("\\[Error\\] .*MY-\\d+.* Encryption can't find master key, please check the keyring is loaded.");
--#
-- source: suite/sys_vars/t/innodb_redo_log_encrypt_basic.test:6
SET @start_global_value = @@global.innodb_redo_log_encrypt;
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
-- source: suite/sys_vars/t/innodb_redo_log_encrypt_basic.test:16
show global variables like 'innodb_redo_log_encrypt';
--#
-- source: suite/sys_vars/t/innodb_redo_log_encrypt_basic.test:17
show session variables like 'innodb_redo_log_encrypt';
--#
-- source: suite/sys_vars/t/innodb_redo_log_encrypt_basic.test:19
select * from performance_schema.global_variables where variable_name='innodb_redo_log_encrypt';
--#
-- source: suite/sys_vars/t/innodb_redo_log_encrypt_basic.test:20
select * from performance_schema.session_variables where variable_name='innodb_redo_log_encrypt';
--#
-- source: suite/sys_vars/t/innodb_redo_log_encrypt_basic.test:40
set session innodb_redo_log_encrypt='some';
--#
-- source: suite/sys_vars/t/innodb_redo_log_encrypt_basic.test:42
set @@session.innodb_redo_log_encrypt='some';
--#
-- source: suite/sys_vars/t/innodb_replication_delay_basic.test:7
SET @start_global_value = @@global.innodb_replication_delay;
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
-- source: suite/sys_vars/t/innodb_replication_delay_basic.test:18
show global variables like 'innodb_replication_delay';
--#
-- source: suite/sys_vars/t/innodb_replication_delay_basic.test:19
show session variables like 'innodb_replication_delay';
--#
-- source: suite/sys_vars/t/innodb_replication_delay_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_replication_delay';
--#
-- source: suite/sys_vars/t/innodb_replication_delay_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_replication_delay';
--#
-- source: suite/sys_vars/t/innodb_replication_delay_basic.test:35
set session innodb_replication_delay=1;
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
-- source: suite/sys_vars/t/innodb_rollback_segments_basic.test:21
SET @start_global_value = @@global.innodb_rollback_segments;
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
-- source: suite/sys_vars/t/innodb_rollback_segments_basic.test:32
SHOW GLOBAL variables LIKE 'innodb_rollback_segments';
--#
-- source: suite/sys_vars/t/innodb_rollback_segments_basic.test:33
SHOW SESSION variables LIKE 'innodb_rollback_segments';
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
-- source: suite/sys_vars/t/innodb_rollback_segments_basic.test:79
SET SESSION innodb_rollback_segments=101;
--#
-- source: suite/sys_vars/t/innodb_saved_page_number_debug_basic.test:9
SELECT @@global.innodb_saved_page_number_debug;
--#
-- source: suite/sys_vars/t/innodb_saved_page_number_debug_basic.test:21
set innodb_saved_page_number_debug = ON;
--#
-- source: suite/sys_vars/t/innodb_segment_reserve_factor_basic.test:3
SET @start_value = @@innodb_segment_reserve_factor;
--#
-- source: suite/sys_vars/t/innodb_segment_reserve_factor_basic.test:7
SELECT @@innodb_segment_reserve_factor;
--#
-- source: suite/sys_vars/t/innodb_semaphore_wait_timeout_debug_basic.test:8
SELECT @@global.innodb_semaphore_wait_timeout_debug;
--#
-- source: suite/sys_vars/t/innodb_semaphore_wait_timeout_debug_basic.test:20
SET innodb_semaphore_wait_timeout_debug = 100;
--#
-- source: suite/sys_vars/t/innodb_sort_buffer_size_basic.test:10
select @@global.innodb_sort_buffer_size;
--#
-- source: suite/sys_vars/t/innodb_sort_buffer_size_basic.test:12
select @@session.innodb_sort_buffer_size;
--#
-- source: suite/sys_vars/t/innodb_sort_buffer_size_basic.test:13
show global variables like 'innodb_sort_buffer_size';
--#
-- source: suite/sys_vars/t/innodb_sort_buffer_size_basic.test:14
show session variables like 'innodb_sort_buffer_size';
--#
-- source: suite/sys_vars/t/innodb_sort_buffer_size_basic.test:16
select * from performance_schema.global_variables where variable_name='innodb_sort_buffer_size';
--#
-- source: suite/sys_vars/t/innodb_sort_buffer_size_basic.test:17
select * from performance_schema.session_variables where variable_name='innodb_sort_buffer_size';
--#
-- source: suite/sys_vars/t/innodb_sort_buffer_size_basic.test:26
set session innodb_sort_buffer_size=1;
--#
-- source: suite/sys_vars/t/innodb_spin_wait_delay_basic.test:7
SET @start_global_value = @@global.innodb_spin_wait_delay;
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
-- source: suite/sys_vars/t/innodb_spin_wait_delay_basic.test:18
show global variables like 'innodb_spin_wait_delay';
--#
-- source: suite/sys_vars/t/innodb_spin_wait_delay_basic.test:19
show session variables like 'innodb_spin_wait_delay';
--#
-- source: suite/sys_vars/t/innodb_spin_wait_delay_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_spin_wait_delay';
--#
-- source: suite/sys_vars/t/innodb_spin_wait_delay_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_spin_wait_delay';
--#
-- source: suite/sys_vars/t/innodb_spin_wait_delay_basic.test:35
set session innodb_spin_wait_delay=1;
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
-- source: suite/sys_vars/t/innodb_spin_wait_pause_multiplier_basic.test:1
SET @start_global_value = @@global.innodb_spin_wait_pause_multiplier;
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
-- source: suite/sys_vars/t/innodb_spin_wait_pause_multiplier_basic.test:12
show global variables like 'innodb_spin_wait_pause_multiplier';
--#
-- source: suite/sys_vars/t/innodb_spin_wait_pause_multiplier_basic.test:13
show session variables like 'innodb_spin_wait_pause_multiplier';
--#
-- source: suite/sys_vars/t/innodb_spin_wait_pause_multiplier_basic.test:15
select * from performance_schema.global_variables where variable_name='innodb_spin_wait_pause_multiplier';
--#
-- source: suite/sys_vars/t/innodb_spin_wait_pause_multiplier_basic.test:16
select * from performance_schema.session_variables where variable_name='innodb_spin_wait_pause_multiplier';
--#
-- source: suite/sys_vars/t/innodb_spin_wait_pause_multiplier_basic.test:29
set session innodb_spin_wait_pause_multiplier=1;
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
-- source: suite/sys_vars/t/innodb_stats_include_delete_marked_basic.test:31
SET SESSION innodb_stats_include_delete_marked=1;
--#
-- source: suite/sys_vars/t/innodb_stats_method_basic.test:6
SET @start_global_value = @@global.innodb_stats_method;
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
-- source: suite/sys_vars/t/innodb_stats_method_basic.test:18
SHOW global variables LIKE 'innodb_stats_method';
--#
-- source: suite/sys_vars/t/innodb_stats_method_basic.test:19
SHOW session variables LIKE 'innodb_stats_method';
--#
-- source: suite/sys_vars/t/innodb_stats_method_basic.test:21
SELECT * FROM performance_schema.global_variables 
WHERE variable_name='innodb_stats_method';
--#
-- source: suite/sys_vars/t/innodb_stats_method_basic.test:23
SELECT * FROM performance_schema.session_variables 
WHERE variable_name='innodb_stats_method';
--#
-- source: suite/sys_vars/t/innodb_stats_method_basic.test:56
SET session innodb_stats_method='nulls_equal';
--#
-- source: suite/sys_vars/t/innodb_stats_method_basic.test:58
SET @@session.innodb_stats_method='nulls_ignored';
--#
-- source: suite/sys_vars/t/innodb_stats_on_metadata_basic.test:7
SET @start_global_value = @@global.innodb_stats_on_metadata;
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
-- source: suite/sys_vars/t/innodb_stats_on_metadata_basic.test:18
show global variables like 'innodb_stats_on_metadata';
--#
-- source: suite/sys_vars/t/innodb_stats_on_metadata_basic.test:19
show session variables like 'innodb_stats_on_metadata';
--#
-- source: suite/sys_vars/t/innodb_stats_on_metadata_basic.test:21
select * from performance_schema.global_variables where variable_name='innodb_stats_on_metadata';
--#
-- source: suite/sys_vars/t/innodb_stats_on_metadata_basic.test:22
select * from performance_schema.session_variables where variable_name='innodb_stats_on_metadata';
--#
-- source: suite/sys_vars/t/innodb_stats_on_metadata_basic.test:53
set session innodb_stats_on_metadata='OFF';
--#
-- source: suite/sys_vars/t/innodb_stats_on_metadata_basic.test:55
set @@session.innodb_stats_on_metadata='ON';
--#
-- source: suite/sys_vars/t/innodb_stats_on_metadata_basic.test:81
SELECT @@global.innodb_stats_on_metadata;
--#
-- source: suite/sys_vars/t/innodb_stats_persistent_basic.test:7
SELECT @@innodb_stats_persistent;
--#
-- source: suite/sys_vars/t/innodb_stats_persistent_sample_pages_basic.test:7
SET @start_global_value = @@global.innodb_stats_persistent_sample_pages;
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
-- source: suite/sys_vars/t/innodb_stats_persistent_sample_pages_basic.test:18
SHOW global variables LIKE 'innodb_stats_persistent_sample_pages';
--#
-- source: suite/sys_vars/t/innodb_stats_persistent_sample_pages_basic.test:19
SHOW session variables LIKE 'innodb_stats_persistent_sample_pages';
--#
-- source: suite/sys_vars/t/innodb_stats_persistent_sample_pages_basic.test:21
SELECT * FROM performance_schema.global_variables 
WHERE variable_name='innodb_stats_persistent_sample_pages';
--#
-- source: suite/sys_vars/t/innodb_stats_persistent_sample_pages_basic.test:23
SELECT * FROM performance_schema.session_variables 
WHERE variable_name='innodb_stats_persistent_sample_pages';
--#
-- source: suite/sys_vars/t/innodb_stats_persistent_sample_pages_basic.test:39
SET session innodb_stats_persistent_sample_pages=1;
--#
-- source: suite/sys_vars/t/innodb_stats_persistent_sample_pages_basic.test:45
select @@global.innodb_stats_persistent_sample_pages;
--#
-- source: suite/sys_vars/t/innodb_stats_transient_sample_pages_basic.test:7
SET @start_global_value = @@global.innodb_stats_transient_sample_pages;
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
-- source: suite/sys_vars/t/innodb_stats_transient_sample_pages_basic.test:18
SHOW global variables LIKE 'innodb_stats_transient_sample_pages';
--#
-- source: suite/sys_vars/t/innodb_stats_transient_sample_pages_basic.test:19
SHOW session variables LIKE 'innodb_stats_transient_sample_pages';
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
