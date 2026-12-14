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
-- source: suite/sys_vars/t/lo_trace_missing_unlock_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order_trace_missing_unlock';
--#
-- source: suite/sys_vars/t/local_infile_basic.test:47
SELECT @@global.local_infile;
--#
-- source: suite/sys_vars/t/local_infile_basic.test:55
SELECT @@global.local_infile = 1;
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
-- source: suite/sys_vars/t/lock_order_basic.test:17
select * from performance_schema.global_variables
  where variable_name='lock_order';
--#
-- source: suite/sys_vars/t/lock_order_basic.test:20
select * from performance_schema.session_variables
  where variable_name='lock_order';
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:49
SELECT @@global.lock_wait_timeout;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:53
SELECT @@session.lock_wait_timeout;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:62
SELECT @@global.lock_wait_timeout = 31536000;
--#
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:64
SELECT @@session.lock_wait_timeout = 31536000;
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
-- source: suite/sys_vars/t/lock_wait_timeout_basic.test:201
SELECT @@lock_wait_timeout = @@global.lock_wait_timeout;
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
-- source: suite/sys_vars/t/locked_in_memory_basic.test:11
select * from performance_schema.global_variables where variable_name='locked_in_memory';
--#
-- source: suite/sys_vars/t/locked_in_memory_basic.test:12
select * from performance_schema.session_variables where variable_name='locked_in_memory';
--#
-- source: suite/sys_vars/t/log_bin_basic.test:5
select @@global.log_bin;
--#
-- source: suite/sys_vars/t/log_bin_basic.test:7
select @@session.log_bin;
--#
-- source: suite/sys_vars/t/log_bin_basic.test:11
select * from performance_schema.global_variables where variable_name='log_bin';
--#
-- source: suite/sys_vars/t/log_bin_basic.test:12
select * from performance_schema.session_variables where variable_name='log_bin';
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_basic.test:48
SELECT @@global.log_bin_trust_function_creators;
--#
-- source: suite/sys_vars/t/log_bin_trust_function_creators_basic.test:56
SELECT @@global.log_bin_trust_function_creators = 'FALSE';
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
-- source: suite/sys_vars/t/log_diagnostic_basic.test:11
select * from performance_schema.global_variables where variable_name='log_diagnostic';
--#
-- source: suite/sys_vars/t/log_diagnostic_basic.test:12
select * from performance_schema.session_variables where variable_name='log_diagnostic';
--#
-- source: suite/sys_vars/t/log_diagnostic_enable_basic.test:5
select @@global.log_diagnostic_enable;
--#
-- source: suite/sys_vars/t/log_diagnostic_enable_basic.test:7
select @@session.log_diagnostic_enable;
--#
-- source: suite/sys_vars/t/log_diagnostic_enable_basic.test:11
select * from performance_schema.global_variables where variable_name='log_diagnostic_enable';
--#
-- source: suite/sys_vars/t/log_diagnostic_enable_basic.test:12
select * from performance_schema.session_variables where variable_name='log_diagnostic_enable';
--#
-- source: suite/sys_vars/t/log_error_basic.test:4
select @@global.log_error;
--#
-- source: suite/sys_vars/t/log_error_basic.test:6
select @@session.log_error;
--#
-- source: suite/sys_vars/t/log_error_basic.test:10
select * from performance_schema.global_variables where variable_name='log_error';
--#
-- source: suite/sys_vars/t/log_error_basic.test:11
select * from performance_schema.session_variables where variable_name='log_error';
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
-- source: suite/sys_vars/t/log_error_suppression_list_basic.test:107
SELECT @@log_error_suppression_list;
--#
-- source: suite/sys_vars/t/log_error_suppression_list_basic.test:116
SELECT * FROM performance_schema.global_variables
  WHERE VARIABLE_NAME = 'log_error_suppression_list';
--#
-- source: suite/sys_vars/t/log_error_suppression_list_basic.test:119
SELECT * FROM performance_schema.variables_info
  WHERE VARIABLE_NAME = 'log_error_suppression_list';
--#
-- source: suite/sys_vars/t/log_output_basic.test:48
SELECT @@global.log_output;
--#
-- source: suite/sys_vars/t/log_output_basic.test:138
SELECT @@session.log_output;
--#
-- source: suite/sys_vars/t/log_output_basic.test:147
SELECT @@log_output = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='log_output';
--#
-- source: suite/sys_vars/t/log_output_func.test:84
SELECT count(*)>4 FROM mysql.general_log;
--#
-- source: suite/sys_vars/t/log_queries_not_using_indexes_basic.test:29
SELECT @@global.log_queries_not_using_indexes;
--#
-- source: suite/sys_vars/t/log_queries_not_using_indexes_basic.test:104
SET @@global log_queries_not_using_indexes= TRUE;
--#
-- source: suite/sys_vars/t/log_queries_not_using_indexes_basic.test:107
SET @@SESSION log_queries_not_using_indexes= TRUE;
--#
-- source: suite/sys_vars/t/log_slow_admin_statements_basic.test:29
SELECT @@global.log_slow_admin_statements;
--#
-- source: suite/sys_vars/t/log_slow_admin_statements_basic.test:104
SET @@global log_slow_admin_statements= TRUE;
--#
-- source: suite/sys_vars/t/log_slow_admin_statements_basic.test:107
SET @@SESSION log_slow_admin_statements= TRUE;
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
-- source: suite/sys_vars/t/log_slow_extra_basic.test:36
SELECT @@global.log_slow_extra;
--#
-- source: suite/sys_vars/t/log_slow_extra_basic.test:54
SELECT @@global.log_slow_extra INTO @old;
--#
-- source: suite/sys_vars/t/log_slow_extra_basic.test:57
SELECT @@global.log_slow_extra!=@old;
--#
-- source: suite/sys_vars/t/log_statements_unsafe_for_binlog_basic.test:29
SELECT @@global.log_statements_unsafe_for_binlog;
--#
-- source: suite/sys_vars/t/log_statements_unsafe_for_binlog_basic.test:104
SET @@global log_statements_unsafe_for_binlog= TRUE;
--#
-- source: suite/sys_vars/t/log_statements_unsafe_for_binlog_basic.test:107
SET @@SESSION log_statements_unsafe_for_binlog= TRUE;
--#
-- source: suite/sys_vars/t/log_throttle_qni_basic.test:26
SELECT @@global.log_throttle_queries_not_using_indexes;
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
-- source: suite/sys_vars/t/long_query_time_basic.test:189
SELECT @@long_query_time = @@local.long_query_time;
--#
-- source: suite/sys_vars/t/long_query_time_basic.test:190
SELECT @@local.long_query_time = @@session.long_query_time;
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
-- source: suite/sys_vars/t/low_priority_updates_basic.test:50
SELECT @@global.low_priority_updates;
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
-- source: suite/sys_vars/t/low_priority_updates_basic.test:135
SET @@session.low_priority_updates = OF;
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
-- source: suite/sys_vars/t/low_priority_updates_basic.test:180
SELECT @@low_priority_updates = @@global.low_priority_updates;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:190
SELECT @@low_priority_updates = @@local.low_priority_updates;
--#
-- source: suite/sys_vars/t/low_priority_updates_basic.test:191
SELECT @@local.low_priority_updates = @@session.low_priority_updates;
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
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:61
SELECT @@session.max_allowed_packet;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:70
SELECT @@global.max_allowed_packet = 67108864;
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
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:208
SELECT @@max_allowed_packet = @@local.max_allowed_packet;
--#
-- source: suite/sys_vars/t/max_allowed_packet_basic.test:209
SELECT @@local.max_allowed_packet = @@session.max_allowed_packet;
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
-- source: suite/sys_vars/t/max_allowed_packet_func.test:37
CREATE TABLE t1
(
id INT NOT NULL auto_increment,
PRIMARY KEY (id),
name BLOB
);
--#
-- source: suite/sys_vars/t/max_allowed_packet_func.test:57
SELECT @@session.net_buffer_length;
--#
-- source: suite/sys_vars/t/max_allowed_packet_func.test:78
INSERT into t1(name) values("aaassssssssddddddddffffffgggggggg, askdlfjalsdkjfalksdjflaksdjfalkjdflaksjdflakjdflajsflajflajdfalsjfdlajfladjslfajdflajdsflajsflakjsdfla;kjflsdjkf;aljfa;lkdsfjla;sjlkajffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllakjsdffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa;;;;;;;;;;;;;;;;;;;;;;;;;;;dsklfjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjkljffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdkskkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk");
--#
-- source: suite/sys_vars/t/max_binlog_cache_size_basic.test:43
SELECT @start_max_binlog_cache_size;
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
-- source: suite/sys_vars/t/max_binlog_stmt_cache_size_basic.test:43
SELECT @start_max_binlog_stmt_cache_size;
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
-- source: suite/sys_vars/t/max_connect_errors_basic.test:52
SELECT @@global.max_connect_errors;
--#
-- source: suite/sys_vars/t/max_connect_errors_basic.test:60
SELECT @@global.max_connect_errors = 100;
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
-- source: suite/sys_vars/t/max_connections_basic.test:56
SELECT @@global.max_connections = 151;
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
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:50
SELECT @@global.max_delayed_threads;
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
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:210
SELECT @@max_delayed_threads = @@local.max_delayed_threads;
--#
-- source: suite/sys_vars/t/max_delayed_threads_basic.test:211
SELECT @@local.max_delayed_threads = @@session.max_delayed_threads;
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
-- source: suite/sys_vars/t/max_digest_length_basic.test:6
select @@global.max_digest_length;
--#
-- source: suite/sys_vars/t/max_digest_length_basic.test:9
select @@session.max_digest_length;
--#
-- source: suite/sys_vars/t/max_digest_length_basic.test:16
select * from performance_schema.global_variables
  where variable_name='max_digest_length';
--#
-- source: suite/sys_vars/t/max_digest_length_basic.test:19
select * from performance_schema.session_variables
  where variable_name='max_digest_length';
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:50
SELECT @@global.max_error_count;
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
-- source: suite/sys_vars/t/max_error_count_basic.test:194
SELECT @@max_error_count = @@local.max_error_count;
--#
-- source: suite/sys_vars/t/max_error_count_basic.test:195
SELECT @@local.max_error_count = @@session.max_error_count;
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
-- source: suite/sys_vars/t/max_execution_time_basic.test:5
SELECT @@global.max_execution_time, @@session.max_execution_time;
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
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:63
SELECT @@global.max_heap_table_size = 16777216;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:66
SELECT @@session.max_heap_table_size = 16777216;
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
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:195
SELECT @@max_heap_table_size = @@local.max_heap_table_size;
--#
-- source: suite/sys_vars/t/max_heap_table_size_basic.test:196
SELECT @@local.max_heap_table_size = @@session.max_heap_table_size;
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
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:50
SELECT @@global.max_insert_delayed_threads;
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
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:202
SELECT @@max_insert_delayed_threads = @@local.max_insert_delayed_threads;
--#
-- source: suite/sys_vars/t/max_insert_delayed_threads_basic.test:203
SELECT @@local.max_insert_delayed_threads = @@session.max_insert_delayed_threads;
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
-- source: suite/sys_vars/t/max_join_size_basic.test:14
select @@global.max_join_size;
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:15
select @@session.max_join_size;
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:19
select * from performance_schema.global_variables where variable_name='max_join_size';
--#
-- source: suite/sys_vars/t/max_join_size_basic.test:20
select * from performance_schema.session_variables where variable_name='max_join_size';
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
-- source: suite/sys_vars/t/max_join_size_basic.test:112
select @@sql_big_selects;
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
-- source: suite/sys_vars/t/max_join_size_func.test:79
SELECT * FROM t1 INNER JOIN t2 ON t1.id = t2.id;
--#
-- source: suite/sys_vars/t/max_join_size_func.test:119
Drop table t1, t2;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:48
SELECT @@max_points_in_geometry = 65536;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:56
select @@global.max_points_in_geometry = @@session.max_points_in_geometry;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:67
SELECT @@max_points_in_geometry, @@session.max_points_in_geometry,
       @@max_points_in_geometry=@@session.max_points_in_geometry;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:70
SELECT @@max_points_in_geometry, @@global.max_points_in_geometry,
       @@max_points_in_geometry=@@global.max_points_in_geometry;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:92
SELECT @@max_points_in_geometry;
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:103
SELECT @@max_points_in_geometry = VARIABLE_VALUE
FROM performance_schema.session_variables
WHERE VARIABLE_NAME='max_points_in_geometry';
--#
-- source: suite/sys_vars/t/max_points_in_geometry_basic.test:133
SELECT @@max_points_in_geometry = @@local.max_points_in_geometry and
       @@max_points_in_geometry = @@session.max_points_in_geometry;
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
-- source: suite/sys_vars/t/max_prepared_stmt_count_basic.test:52
SELECT @@global.max_prepared_stmt_count;
--#
-- source: suite/sys_vars/t/max_prepared_stmt_count_basic.test:61
SELECT @@global.max_prepared_stmt_count = 16382;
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
-- source: suite/sys_vars/t/max_relay_log_size_basic.test:49
SELECT @@global.max_relay_log_size;
--#
-- source: suite/sys_vars/t/max_relay_log_size_basic.test:58
SELECT @@global.max_relay_log_size = 1024;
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
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:84
SELECT @@global.max_seeks_for_key;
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
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:298
SELECT @@max_seeks_for_key = @@local.max_seeks_for_key;
--#
-- source: suite/sys_vars/t/max_seeks_for_key_basic.test:299
SELECT @@local.max_seeks_for_key = @@session.max_seeks_for_key;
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
-- source: suite/sys_vars/t/max_seeks_for_key_func.test:12
CREATE TABLE t1
(a INT AUTO_INCREMENT PRIMARY KEY,
b CHAR(20)
);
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
-- source: suite/sys_vars/t/max_sort_length_basic.test:51
SELECT @@global.max_sort_length;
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
-- source: suite/sys_vars/t/max_sort_length_basic.test:208
SELECT @@max_sort_length = @@local.max_sort_length;
--#
-- source: suite/sys_vars/t/max_sort_length_basic.test:209
SELECT @@local.max_sort_length = @@session.max_sort_length;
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
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:51
SELECT @@global.max_sp_recursion_depth;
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
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:204
SELECT @@max_sp_recursion_depth = @@local.max_sp_recursion_depth;
--#
-- source: suite/sys_vars/t/max_sp_recursion_depth_basic.test:205
SELECT @@local.max_sp_recursion_depth = @@session.max_sp_recursion_depth;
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
-- source: suite/sys_vars/t/max_user_connections_basic.test:62
SELECT @@global.max_user_connections = 0;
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
-- source: suite/sys_vars/t/maximum_basic.test:14
SELECT @@session.tmp_table_size;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:54
SELECT @@global.min_examined_row_limit;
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
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:245
SELECT @@min_examined_row_limit = @@local.min_examined_row_limit;
--#
-- source: suite/sys_vars/t/min_examined_row_limit_basic.test:246
SELECT @@local.min_examined_row_limit = @@session.min_examined_row_limit;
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
-- source: suite/sys_vars/t/myisam_data_pointer_size_basic.test:47
SELECT @@global.myisam_data_pointer_size;
--#
-- source: suite/sys_vars/t/myisam_data_pointer_size_basic.test:55
SELECT @@global.myisam_data_pointer_size = 6;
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
-- source: suite/sys_vars/t/myisam_data_pointer_size_basic.test:170
SELECT myisam_data_pointer_size;
--#
-- source: suite/sys_vars/t/myisam_data_pointer_size_basic.test:172
SELECT @@myisam_data_pointer_size;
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
-- source: suite/sys_vars/t/myisam_max_sort_file_size_basic.test:71
SELECT @@global.myisam_max_sort_file_size;
--#
-- source: suite/sys_vars/t/myisam_max_sort_file_size_basic.test:79
SELECT @@global.myisam_max_sort_file_size = 2147483648;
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
-- source: suite/sys_vars/t/myisam_mmap_size_basic.test:14
select * from performance_schema.global_variables where variable_name='myisam_mmap_size';
--#
-- source: suite/sys_vars/t/myisam_mmap_size_basic.test:16
select * from performance_schema.session_variables where variable_name='myisam_mmap_size';
--#
-- source: suite/sys_vars/t/myisam_recover_options_basic.test:4
select @@global.myisam_recover_options;
--#
-- source: suite/sys_vars/t/myisam_recover_options_basic.test:6
select @@session.myisam_recover_options;
--#
-- source: suite/sys_vars/t/myisam_recover_options_basic.test:10
select * from performance_schema.global_variables where variable_name='myisam_recover_options';
--#
-- source: suite/sys_vars/t/myisam_recover_options_basic.test:11
select * from performance_schema.session_variables where variable_name='myisam_recover_options';
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:54
SELECT @@global.myisam_sort_buffer_size  ;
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
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:112
SELECT @@session.myisam_sort_buffer_size;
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
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:237
SELECT @@myisam_sort_buffer_size   = @@local.myisam_sort_buffer_size  ;
--#
-- source: suite/sys_vars/t/myisam_sort_buffer_size_basic.test:238
SELECT @@local.myisam_sort_buffer_size   = @@session.myisam_sort_buffer_size  ;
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
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:54
SELECT @@session.myisam_stats_method;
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
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:186
SET session.myisam_stats_method = 'nulls_equal';
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:188
SET global.myisam_stats_method = 'nulls_equal';
--#
-- source: suite/sys_vars/t/myisam_stats_method_basic.test:191
SELECT @@myisam_stats_method;
--#
-- source: suite/sys_vars/t/myisam_stats_method_func.test:54
CREATE TABLE t1 (a INT, KEY (a));
--#
-- source: suite/sys_vars/t/myisam_stats_method_func.test:55
INSERT INTO t1 VALUES (0),(1),(2),(3),(4);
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
-- source: suite/sys_vars/t/mysqlx_enable_hello_notice_basic.test:32
SELECT @@global.mysqlx_enable_hello_notice;
--#
-- source: suite/sys_vars/t/mysqlx_interactive_timeout_basic.test:12
SELECT @@global.mysqlx_interactive_timeout;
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
-- source: suite/sys_vars/t/mysqlx_port_open_timeout_basic.test:13
SELECT COUNT(@@local.Mysqlx_port_open_timeout);
--#
-- source: suite/sys_vars/t/mysqlx_port_open_timeout_basic.test:16
SELECT COUNT(@@SESSION.Mysqlx_port_open_timeout);
--#
-- source: suite/sys_vars/t/mysqlx_read_timeout_basic.test:12
SELECT @@global.mysqlx_read_timeout;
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
-- source: suite/sys_vars/t/mysqlx_socket_basic.test:6
select @@global.mysqlx_socket;
--#
-- source: suite/sys_vars/t/mysqlx_socket_basic.test:8
select @@session.mysqlx_socket;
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
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:13
SELECT @@global.mysqlx_wait_timeout;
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
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:88
SELECT @@session.mysqlx_wait_timeout = @max_mysqlx_wait_timeout;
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
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:111
SELECT @@mysqlx_wait_timeout = @@local.mysqlx_wait_timeout;
--#
-- source: suite/sys_vars/t/mysqlx_wait_timeout_basic.test:112
SELECT @@local.mysqlx_wait_timeout = @@session.mysqlx_wait_timeout;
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
-- source: suite/sys_vars/t/mysqlx_write_timeout_basic.test:12
SELECT @@global.mysqlx_write_timeout;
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
-- source: suite/sys_vars/t/named_pipe_basic.test:5
select @@global.named_pipe;
--#
-- source: suite/sys_vars/t/named_pipe_basic.test:7
select @@session.named_pipe;
--#
-- source: suite/sys_vars/t/named_pipe_basic.test:11
select * from performance_schema.global_variables where variable_name='named_pipe';
--#
-- source: suite/sys_vars/t/named_pipe_basic.test:12
select * from performance_schema.session_variables where variable_name='named_pipe';
--#
-- source: suite/sys_vars/t/named_pipe_full_access_group_basic.test:5
select @@global.named_pipe_full_access_group;
--#
-- source: suite/sys_vars/t/named_pipe_full_access_group_basic.test:7
select @@session.named_pipe_full_access_group;
--#
-- source: suite/sys_vars/t/named_pipe_full_access_group_basic.test:14
select * from performance_schema.global_variables where variable_name='named_pipe_full_access_group';
--#
-- source: suite/sys_vars/t/named_pipe_full_access_group_basic.test:15
select * from performance_schema.session_variables where variable_name='named_pipe_full_access_group';
--#
-- source: suite/sys_vars/t/net_buffer_length_basic.test:71
SELECT @@global.net_buffer_length = 16384;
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
-- source: suite/sys_vars/t/net_read_timeout_basic.test:51
SELECT @@global.net_read_timeout;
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
-- source: suite/sys_vars/t/net_read_timeout_basic.test:182
SELECT @@net_read_timeout = @@local.net_read_timeout;
--#
-- source: suite/sys_vars/t/net_read_timeout_basic.test:183
SELECT @@local.net_read_timeout = @@session.net_read_timeout;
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
-- source: suite/sys_vars/t/net_retry_count_basic.test:54
SELECT @@global.net_retry_count;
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
-- source: suite/sys_vars/t/net_retry_count_basic.test:244
SELECT @@net_retry_count = @@local.net_retry_count;
--#
-- source: suite/sys_vars/t/net_retry_count_basic.test:245
SELECT @@local.net_retry_count = @@session.net_retry_count;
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
-- source: suite/sys_vars/t/net_write_timeout_basic.test:51
SELECT @@global.net_write_timeout;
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
-- source: suite/sys_vars/t/net_write_timeout_basic.test:139
SELECT @@global.net_write_timeout = VARIABLE_VALUE FROM performance_schema.global_variables WHERE VARIABLE_NAME='net_write_timeout';
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:148
SELECT @@session.net_write_timeout = VARIABLE_VALUE FROM performance_schema.session_variables WHERE VARIABLE_NAME='net_write_timeout';
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:169
SELECT @@net_write_timeout = @@global.net_write_timeout;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:178
SELECT @@net_write_timeout = @@local.net_write_timeout;
--#
-- source: suite/sys_vars/t/net_write_timeout_basic.test:179
SELECT @@local.net_write_timeout = @@session.net_write_timeout;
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
-- source: suite/sys_vars/t/ngram_token_size_basic.test:15
select @@global.ngram_token_size;
--#
-- source: suite/sys_vars/t/ngram_token_size_basic.test:17
select @@session.ngram_token_size;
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
-- source: suite/sys_vars/t/old_alter_table_basic.test:12
select @@global.old_alter_table;
--#
-- source: suite/sys_vars/t/old_alter_table_basic.test:13
select @@session.old_alter_table;
--#
-- source: suite/sys_vars/t/old_alter_table_basic.test:17
select * from performance_schema.global_variables where variable_name='old_alter_table';
--#
-- source: suite/sys_vars/t/old_alter_table_basic.test:18
select * from performance_schema.session_variables where variable_name='old_alter_table';
--#
-- source: suite/sys_vars/t/old_alter_table_basic.test:40
SELECT @@global.old_alter_table;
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
-- source: suite/sys_vars/t/open_files_limit_basic.test:14
select * from performance_schema.global_variables where variable_name='open_files_limit';
--#
-- source: suite/sys_vars/t/open_files_limit_basic.test:16
select * from performance_schema.session_variables where variable_name='open_files_limit';
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:50
SELECT @@global.optimizer_prune_level;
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
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:144
SET @@session.optimizer_prune_level = OF;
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
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:189
SELECT @@optimizer_prune_level = @@global.optimizer_prune_level;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:199
SELECT @@optimizer_prune_level = @@local.optimizer_prune_level;
--#
-- source: suite/sys_vars/t/optimizer_prune_level_basic.test:200
SELECT @@local.optimizer_prune_level = @@session.optimizer_prune_level;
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
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:50
SELECT @@global.optimizer_search_depth;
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
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:189
SELECT @@optimizer_search_depth = @@local.optimizer_search_depth;
--#
-- source: suite/sys_vars/t/optimizer_search_depth_basic.test:190
SELECT @@local.optimizer_search_depth = @@session.optimizer_search_depth;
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
-- source: suite/sys_vars/t/optimizer_switch_basic.test:14
select @@global.optimizer_switch;
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:16
select @@session.optimizer_switch;
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:23
select * from performance_schema.global_variables where variable_name='optimizer_switch';
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:25
select * from performance_schema.session_variables where variable_name='optimizer_switch';
--#
-- source: suite/sys_vars/t/optimizer_switch_basic.test:97
SELECT @@optimizer_switch = @saved_optimizer_switch;
--#
-- source: suite/sys_vars/t/optimizer_trace_basic.test:9
select @@global.optimizer_trace;
--#
-- source: suite/sys_vars/t/optimizer_trace_basic.test:10
select @@session.optimizer_trace;
--#
-- source: suite/sys_vars/t/optimizer_trace_basic.test:14
select * from performance_schema.global_variables where variable_name='optimizer_trace';
--#
-- source: suite/sys_vars/t/optimizer_trace_basic.test:15
select * from performance_schema.session_variables where variable_name='optimizer_trace';
--#
-- source: suite/sys_vars/t/optimizer_trace_basic.test:43
SELECT @@global.optimizer_trace;
--#
-- source: suite/sys_vars/t/optimizer_trace_features_basic.test:9
select @@global.optimizer_trace_features;
--#
-- source: suite/sys_vars/t/optimizer_trace_features_basic.test:10
select @@session.optimizer_trace_features;
--#
-- source: suite/sys_vars/t/optimizer_trace_features_basic.test:14
select * from performance_schema.global_variables where variable_name='optimizer_trace_features';
--#
-- source: suite/sys_vars/t/optimizer_trace_features_basic.test:15
select * from performance_schema.session_variables where variable_name='optimizer_trace_features';
--#
-- source: suite/sys_vars/t/optimizer_trace_features_basic.test:43
SELECT @@global.optimizer_trace_features;
--#
-- source: suite/sys_vars/t/optimizer_trace_limit_basic.test:7
SELECT @@global.optimizer_trace_limit;
--#
-- source: suite/sys_vars/t/optimizer_trace_limit_basic.test:11
select * from performance_schema.global_variables where variable_name='optimizer_trace_limit';
--#
-- source: suite/sys_vars/t/optimizer_trace_limit_basic.test:14
select @@session.optimizer_trace_limit;
--#
-- source: suite/sys_vars/t/optimizer_trace_limit_basic.test:17
select * from performance_schema.session_variables where variable_name='optimizer_trace_limit';
--#
-- source: suite/sys_vars/t/optimizer_trace_limit_basic.test:40
select @@global.optimizer_trace_limit;
--#
-- source: suite/sys_vars/t/optimizer_trace_max_mem_size_basic.test:7
SELECT @@global.optimizer_trace_max_mem_size;
--#
-- source: suite/sys_vars/t/optimizer_trace_max_mem_size_basic.test:11
select * from performance_schema.global_variables where variable_name='optimizer_trace_max_mem_size';
--#
-- source: suite/sys_vars/t/optimizer_trace_max_mem_size_basic.test:14
select @@session.optimizer_trace_max_mem_size;
--#
-- source: suite/sys_vars/t/optimizer_trace_max_mem_size_basic.test:17
select * from performance_schema.session_variables where variable_name='optimizer_trace_max_mem_size';
--#
-- source: suite/sys_vars/t/optimizer_trace_max_mem_size_basic.test:45
select @@global.optimizer_trace_max_mem_size;
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_basic.test:11
select * from performance_schema.global_variables where variable_name='optimizer_trace_offset';
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_basic.test:14
select @@session.optimizer_trace_offset;
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_basic.test:17
select * from performance_schema.session_variables where variable_name='optimizer_trace_offset';
--#
-- source: suite/sys_vars/t/optimizer_trace_offset_basic.test:49
select @@global.optimizer_trace_offset;
--#
-- source: suite/sys_vars/t/original_commit_timestamp_basic.test:17
SELECT @@GLOBAL.original_commit_timestamp;
--#
-- source: suite/sys_vars/t/original_commit_timestamp_basic.test:19
SELECT @@SESSION.original_commit_timestamp;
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
-- source: suite/sys_vars/t/original_server_version_basic.test:16
SELECT @@GLOBAL.original_server_version;
--#
-- source: suite/sys_vars/t/parser_max_mem_size.test:5
SELECT @@global.parser_max_mem_size;
--#
-- source: suite/sys_vars/t/password_history_basic.test:32
SELECT @password_history_save;
--#
-- source: suite/sys_vars/t/password_history_basic.test:41
SELECT @@global.password_history;
--#
-- source: suite/sys_vars/t/password_history_basic.test:48
SELECT @@session.password_history;
--#
-- source: suite/sys_vars/t/password_history_basic.test:133
SELECT @@global.password_history = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='password_history';
--#
-- source: suite/sys_vars/t/password_history_basic.test:146
SET global.password_history = 1;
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
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:33
SELECT @password_reuse_interval_save;
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:42
SELECT @@global.password_reuse_interval;
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:49
SELECT @@session.password_reuse_interval;
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:134
SELECT @@global.password_reuse_interval = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='password_reuse_interval';
--#
-- source: suite/sys_vars/t/password_reuse_interval_basic.test:147
SET global.password_reuse_interval = 1;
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
-- source: suite/sys_vars/t/performance_schema_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema';
--#
-- source: suite/sys_vars/t/performance_schema_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema';
--#
-- source: suite/sys_vars/t/persist_only_admin_x509_subject_basic.test:9
SELECT @@GLOBAL.persist_only_admin_x509_subject;
--#
-- source: suite/sys_vars/t/persist_only_admin_x509_subject_basic.test:11
SELECT @@SESSION.persist_only_admin_x509_subject;
--#
-- source: suite/sys_vars/t/persist_only_admin_x509_subject_basic.test:21
SELECT CHARSET(@@global.persist_only_admin_x509_subject);
--#
-- source: suite/sys_vars/t/persist_sensitive_variables_in_plaintext_basic.test:6
select @@global.persist_sensitive_variables_in_plaintext;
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
-- source: suite/sys_vars/t/pfs_accounts_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_accounts_size';
--#
-- source: suite/sys_vars/t/pfs_accounts_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_accounts_size';
--#
-- source: suite/sys_vars/t/pfs_digests_size_basic.test:6
select @@global.performance_schema_digests_size;
--#
-- source: suite/sys_vars/t/pfs_digests_size_basic.test:9
select @@session.performance_schema_digests_size;
--#
-- source: suite/sys_vars/t/pfs_digests_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_digests_size';
--#
-- source: suite/sys_vars/t/pfs_digests_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_digests_size';
--#
-- source: suite/sys_vars/t/pfs_error_size_basic.test:6
select @@global.performance_schema_error_size;
--#
-- source: suite/sys_vars/t/pfs_error_size_basic.test:9
select @@session.performance_schema_error_size;
--#
-- source: suite/sys_vars/t/pfs_error_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_error_size';
--#
-- source: suite/sys_vars/t/pfs_error_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_error_size';
--#
-- source: suite/sys_vars/t/pfs_events_stages_h_size_basic.test:6
select @@global.performance_schema_events_stages_history_size;
--#
-- source: suite/sys_vars/t/pfs_events_stages_h_size_basic.test:9
select @@session.performance_schema_events_stages_history_size;
--#
-- source: suite/sys_vars/t/pfs_events_stages_h_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_events_stages_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_stages_h_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_events_stages_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_stages_hl_size_basic.test:6
select @@global.performance_schema_events_stages_history_long_size;
--#
-- source: suite/sys_vars/t/pfs_events_stages_hl_size_basic.test:9
select @@session.performance_schema_events_stages_history_long_size;
--#
-- source: suite/sys_vars/t/pfs_events_stages_hl_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_events_stages_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_stages_hl_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_events_stages_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_statements_h_size_basic.test:6
select @@global.performance_schema_events_statements_history_size;
--#
-- source: suite/sys_vars/t/pfs_events_statements_h_size_basic.test:9
select @@session.performance_schema_events_statements_history_size;
--#
-- source: suite/sys_vars/t/pfs_events_statements_h_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_events_statements_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_statements_h_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_events_statements_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_statements_hl_size_basic.test:6
select @@global.performance_schema_events_statements_history_long_size;
--#
-- source: suite/sys_vars/t/pfs_events_statements_hl_size_basic.test:9
select @@session.performance_schema_events_statements_history_long_size;
--#
-- source: suite/sys_vars/t/pfs_events_statements_hl_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_events_statements_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_statements_hl_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_events_statements_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_transactions_h_size_basic.test:6
select @@global.performance_schema_events_transactions_history_size;
--#
-- source: suite/sys_vars/t/pfs_events_transactions_h_size_basic.test:9
select @@session.performance_schema_events_transactions_history_size;
--#
-- source: suite/sys_vars/t/pfs_events_transactions_h_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_events_transactions_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_transactions_h_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_events_transactions_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_transactions_hl_size_basic.test:6
select @@global.performance_schema_events_transactions_history_long_size;
--#
-- source: suite/sys_vars/t/pfs_events_transactions_hl_size_basic.test:9
select @@session.performance_schema_events_transactions_history_long_size;
--#
-- source: suite/sys_vars/t/pfs_events_transactions_hl_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_events_transactions_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_transactions_hl_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_events_transactions_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_waits_h_size_basic.test:6
select @@global.performance_schema_events_waits_history_size;
--#
-- source: suite/sys_vars/t/pfs_events_waits_h_size_basic.test:9
select @@session.performance_schema_events_waits_history_size;
--#
-- source: suite/sys_vars/t/pfs_events_waits_h_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_events_waits_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_waits_h_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_events_waits_history_size';
--#
-- source: suite/sys_vars/t/pfs_events_waits_hl_size_basic.test:6
select @@global.performance_schema_events_waits_history_long_size;
--#
-- source: suite/sys_vars/t/pfs_events_waits_hl_size_basic.test:8
select @@session.performance_schema_events_waits_history_long_size;
--#
-- source: suite/sys_vars/t/pfs_events_waits_hl_size_basic.test:15
select * from performance_schema.global_variables
  where variable_name='performance_schema_events_waits_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_events_waits_hl_size_basic.test:18
select * from performance_schema.session_variables
 where variable_name='performance_schema_events_waits_history_long_size';
--#
-- source: suite/sys_vars/t/pfs_hosts_size_basic.test:6
select @@global.performance_schema_hosts_size;
--#
-- source: suite/sys_vars/t/pfs_hosts_size_basic.test:9
select @@session.performance_schema_hosts_size;
--#
-- source: suite/sys_vars/t/pfs_hosts_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_hosts_size';
--#
-- source: suite/sys_vars/t/pfs_hosts_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_hosts_size';
--#
-- source: suite/sys_vars/t/pfs_max_cond_classes_basic.test:6
select @@global.performance_schema_max_cond_classes;
--#
-- source: suite/sys_vars/t/pfs_max_cond_classes_basic.test:9
select @@session.performance_schema_max_cond_classes;
--#
-- source: suite/sys_vars/t/pfs_max_cond_classes_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_cond_classes';
--#
-- source: suite/sys_vars/t/pfs_max_cond_classes_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_cond_classes';
--#
-- source: suite/sys_vars/t/pfs_max_cond_instances_basic.test:6
select @@global.performance_schema_max_cond_instances;
--#
-- source: suite/sys_vars/t/pfs_max_cond_instances_basic.test:9
select @@session.performance_schema_max_cond_instances;
--#
-- source: suite/sys_vars/t/pfs_max_cond_instances_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_cond_instances';
--#
-- source: suite/sys_vars/t/pfs_max_cond_instances_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_cond_instances';
--#
-- source: suite/sys_vars/t/pfs_max_digest_length_basic.test:6
select @@global.performance_schema_max_digest_length;
--#
-- source: suite/sys_vars/t/pfs_max_digest_length_basic.test:9
select @@session.performance_schema_max_digest_length;
--#
-- source: suite/sys_vars/t/pfs_max_digest_length_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_digest_length';
--#
-- source: suite/sys_vars/t/pfs_max_digest_length_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_digest_length';
--#
-- source: suite/sys_vars/t/pfs_max_digest_sample_age_basic.test:15
SELECT @@global.performance_schema_max_digest_sample_age;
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
-- source: suite/sys_vars/t/pfs_max_file_classes_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_file_classes';
--#
-- source: suite/sys_vars/t/pfs_max_file_classes_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_file_classes';
--#
-- source: suite/sys_vars/t/pfs_max_file_handles_basic.test:6
select @@global.performance_schema_max_file_handles;
--#
-- source: suite/sys_vars/t/pfs_max_file_handles_basic.test:9
select @@session.performance_schema_max_file_handles;
--#
-- source: suite/sys_vars/t/pfs_max_file_handles_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_file_handles';
--#
-- source: suite/sys_vars/t/pfs_max_file_handles_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_file_handles';
--#
-- source: suite/sys_vars/t/pfs_max_file_instances_basic.test:6
select @@global.performance_schema_max_file_instances;
--#
-- source: suite/sys_vars/t/pfs_max_file_instances_basic.test:9
select @@session.performance_schema_max_file_instances;
--#
-- source: suite/sys_vars/t/pfs_max_file_instances_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_file_instances';
--#
-- source: suite/sys_vars/t/pfs_max_file_instances_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_file_instances';
--#
-- source: suite/sys_vars/t/pfs_max_index_stat_basic.test:6
select @@global.performance_schema_max_index_stat;
--#
-- source: suite/sys_vars/t/pfs_max_index_stat_basic.test:9
select @@session.performance_schema_max_index_stat;
--#
-- source: suite/sys_vars/t/pfs_max_index_stat_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_index_stat';
--#
-- source: suite/sys_vars/t/pfs_max_index_stat_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_index_stat';
--#
-- source: suite/sys_vars/t/pfs_max_logger_classes_basic.test:7
select @@global.performance_schema_max_logger_classes;
--#
-- source: suite/sys_vars/t/pfs_max_logger_classes_basic.test:10
select @@session.performance_schema_max_logger_classes;
--#
-- source: suite/sys_vars/t/pfs_max_logger_classes_basic.test:17
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_logger_classes';
--#
-- source: suite/sys_vars/t/pfs_max_logger_classes_basic.test:20
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_logger_classes';
--#
-- source: suite/sys_vars/t/pfs_max_memory_classes_basic.test:6
select @@global.performance_schema_max_memory_classes;
--#
-- source: suite/sys_vars/t/pfs_max_memory_classes_basic.test:9
select @@session.performance_schema_max_memory_classes;
--#
-- source: suite/sys_vars/t/pfs_max_memory_classes_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_memory_classes';
--#
-- source: suite/sys_vars/t/pfs_max_memory_classes_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_memory_classes';
--#
-- source: suite/sys_vars/t/pfs_max_metadata_locks_basic.test:6
select @@global.performance_schema_max_metadata_locks;
--#
-- source: suite/sys_vars/t/pfs_max_metadata_locks_basic.test:9
select @@session.performance_schema_max_metadata_locks;
--#
-- source: suite/sys_vars/t/pfs_max_metadata_locks_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_metadata_locks';
--#
-- source: suite/sys_vars/t/pfs_max_metadata_locks_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_metadata_locks';
--#
-- source: suite/sys_vars/t/pfs_max_meter_classes_basic.test:7
select @@global.performance_schema_max_meter_classes;
--#
-- source: suite/sys_vars/t/pfs_max_meter_classes_basic.test:10
select @@session.performance_schema_max_meter_classes;
--#
-- source: suite/sys_vars/t/pfs_max_meter_classes_basic.test:17
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_meter_classes';
--#
-- source: suite/sys_vars/t/pfs_max_meter_classes_basic.test:20
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_meter_classes';
--#
-- source: suite/sys_vars/t/pfs_max_metric_classes_basic.test:7
select @@global.performance_schema_max_metric_classes;
--#
-- source: suite/sys_vars/t/pfs_max_metric_classes_basic.test:10
select @@session.performance_schema_max_metric_classes;
--#
-- source: suite/sys_vars/t/pfs_max_metric_classes_basic.test:17
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_metric_classes';
--#
-- source: suite/sys_vars/t/pfs_max_metric_classes_basic.test:20
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_metric_classes';
--#
-- source: suite/sys_vars/t/pfs_max_mutex_classes_basic.test:6
select @@global.performance_schema_max_mutex_classes;
--#
-- source: suite/sys_vars/t/pfs_max_mutex_classes_basic.test:9
select @@session.performance_schema_max_mutex_classes;
--#
-- source: suite/sys_vars/t/pfs_max_mutex_classes_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_mutex_classes';
--#
-- source: suite/sys_vars/t/pfs_max_mutex_classes_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_mutex_classes';
--#
-- source: suite/sys_vars/t/pfs_max_mutex_instances_basic.test:6
select @@global.performance_schema_max_mutex_instances;
--#
-- source: suite/sys_vars/t/pfs_max_mutex_instances_basic.test:9
select @@session.performance_schema_max_mutex_instances;
--#
-- source: suite/sys_vars/t/pfs_max_mutex_instances_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_mutex_instances';
--#
-- source: suite/sys_vars/t/pfs_max_mutex_instances_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_mutex_instances';
--#
-- source: suite/sys_vars/t/pfs_max_prepared_statements_instances_basic.test:6
select @@global.performance_schema_max_prepared_statements_instances;
--#
-- source: suite/sys_vars/t/pfs_max_prepared_statements_instances_basic.test:16
select @@session.performance_schema_max_prepared_statements_instances;
--#
-- source: suite/sys_vars/t/pfs_max_prepared_statements_instances_basic.test:23
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_prepared_statements_instances';
--#
-- source: suite/sys_vars/t/pfs_max_prepared_statements_instances_basic.test:26
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_prepared_statements_instances';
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
-- source: suite/sys_vars/t/pfs_max_program_instances_basic.test:23
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_program_instances';
--#
-- source: suite/sys_vars/t/pfs_max_program_instances_basic.test:26
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_program_instances';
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
-- source: suite/sys_vars/t/pfs_max_rwlock_classes_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_rwlock_classes';
--#
-- source: suite/sys_vars/t/pfs_max_rwlock_classes_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_rwlock_classes';
--#
-- source: suite/sys_vars/t/pfs_max_rwlock_instances_basic.test:6
select @@global.performance_schema_max_rwlock_instances;
--#
-- source: suite/sys_vars/t/pfs_max_rwlock_instances_basic.test:9
select @@session.performance_schema_max_rwlock_instances;
--#
-- source: suite/sys_vars/t/pfs_max_rwlock_instances_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_rwlock_instances';
--#
-- source: suite/sys_vars/t/pfs_max_rwlock_instances_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_rwlock_instances';
--#
-- source: suite/sys_vars/t/pfs_max_socket_classes_basic.test:6
select @@global.performance_schema_max_socket_classes;
--#
-- source: suite/sys_vars/t/pfs_max_socket_classes_basic.test:9
select @@session.performance_schema_max_socket_classes;
--#
-- source: suite/sys_vars/t/pfs_max_socket_classes_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_socket_classes';
--#
-- source: suite/sys_vars/t/pfs_max_socket_classes_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_socket_classes';
--#
-- source: suite/sys_vars/t/pfs_max_socket_instances_basic.test:6
select @@global.performance_schema_max_socket_instances;
--#
-- source: suite/sys_vars/t/pfs_max_socket_instances_basic.test:9
select @@session.performance_schema_max_socket_instances;
--#
-- source: suite/sys_vars/t/pfs_max_socket_instances_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_socket_instances';
--#
-- source: suite/sys_vars/t/pfs_max_socket_instances_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_socket_instances';
--#
-- source: suite/sys_vars/t/pfs_max_sql_text_length_basic.test:6
select @@global.performance_schema_max_sql_text_length;
--#
-- source: suite/sys_vars/t/pfs_max_sql_text_length_basic.test:9
select @@session.performance_schema_max_sql_text_length;
--#
-- source: suite/sys_vars/t/pfs_max_sql_text_length_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_sql_text_length';
--#
-- source: suite/sys_vars/t/pfs_max_sql_text_length_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_sql_text_length';
--#
-- source: suite/sys_vars/t/pfs_max_stage_classes_basic.test:6
select @@global.performance_schema_max_stage_classes;
--#
-- source: suite/sys_vars/t/pfs_max_stage_classes_basic.test:9
select @@session.performance_schema_max_stage_classes;
--#
-- source: suite/sys_vars/t/pfs_max_stage_classes_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_stage_classes';
--#
-- source: suite/sys_vars/t/pfs_max_stage_classes_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_stage_classes';
--#
-- source: suite/sys_vars/t/pfs_max_statement_classes_basic.test:6
select @@global.performance_schema_max_statement_classes;
--#
-- source: suite/sys_vars/t/pfs_max_statement_classes_basic.test:9
select @@session.performance_schema_max_statement_classes;
--#
-- source: suite/sys_vars/t/pfs_max_statement_classes_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_statement_classes';
--#
-- source: suite/sys_vars/t/pfs_max_statement_classes_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_statement_classes';
--#
-- source: suite/sys_vars/t/pfs_max_statement_stack_basic.test:5
select @@global.performance_schema_max_statement_stack;
--#
-- source: suite/sys_vars/t/pfs_max_statement_stack_basic.test:14
select @@session.performance_schema_max_statement_stack;
--#
-- source: suite/sys_vars/t/pfs_max_statement_stack_basic.test:21
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_statement_stack';
--#
-- source: suite/sys_vars/t/pfs_max_statement_stack_basic.test:24
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_statement_stack';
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
-- source: suite/sys_vars/t/pfs_max_table_handles_basic.test:15
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_table_handles';
--#
-- source: suite/sys_vars/t/pfs_max_table_handles_basic.test:18
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_table_handles';
--#
-- source: suite/sys_vars/t/pfs_max_table_instances_basic.test:6
select @@global.performance_schema_max_table_instances;
--#
-- source: suite/sys_vars/t/pfs_max_table_instances_basic.test:9
select @@session.performance_schema_max_table_instances;
--#
-- source: suite/sys_vars/t/pfs_max_table_instances_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_table_instances';
--#
-- source: suite/sys_vars/t/pfs_max_table_instances_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_table_instances';
--#
-- source: suite/sys_vars/t/pfs_max_table_lock_stat_basic.test:6
select @@global.performance_schema_max_table_lock_stat;
--#
-- source: suite/sys_vars/t/pfs_max_table_lock_stat_basic.test:9
select @@session.performance_schema_max_table_lock_stat;
--#
-- source: suite/sys_vars/t/pfs_max_table_lock_stat_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_table_lock_stat';
--#
-- source: suite/sys_vars/t/pfs_max_table_lock_stat_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_table_lock_stat';
--#
-- source: suite/sys_vars/t/pfs_max_thread_classes_basic.test:6
select @@global.performance_schema_max_thread_classes;
--#
-- source: suite/sys_vars/t/pfs_max_thread_classes_basic.test:9
select @@session.performance_schema_max_thread_classes;
--#
-- source: suite/sys_vars/t/pfs_max_thread_classes_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_thread_classes';
--#
-- source: suite/sys_vars/t/pfs_max_thread_classes_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_thread_classes';
--#
-- source: suite/sys_vars/t/pfs_max_thread_instances_basic.test:6
select @@global.performance_schema_max_thread_instances;
--#
-- source: suite/sys_vars/t/pfs_max_thread_instances_basic.test:9
select @@session.performance_schema_max_thread_instances;
--#
-- source: suite/sys_vars/t/pfs_max_thread_instances_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_max_thread_instances';
--#
-- source: suite/sys_vars/t/pfs_max_thread_instances_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_max_thread_instances';
--#
-- source: suite/sys_vars/t/pfs_session_connect_attrs_size_basic.test:6
select @@global.performance_schema_session_connect_attrs_size;
--#
-- source: suite/sys_vars/t/pfs_session_connect_attrs_size_basic.test:9
select @@session.performance_schema_session_connect_attrs_size;
--#
-- source: suite/sys_vars/t/pfs_session_connect_attrs_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_session_connect_attrs_size';
--#
-- source: suite/sys_vars/t/pfs_session_connect_attrs_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_session_connect_attrs_size';
--#
-- source: suite/sys_vars/t/pfs_setup_actors_size_basic.test:6
select @@global.performance_schema_setup_actors_size;
--#
-- source: suite/sys_vars/t/pfs_setup_actors_size_basic.test:9
select @@session.performance_schema_setup_actors_size;
--#
-- source: suite/sys_vars/t/pfs_setup_actors_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_setup_actors_size';
--#
-- source: suite/sys_vars/t/pfs_setup_actors_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_setup_actors_size';
--#
-- source: suite/sys_vars/t/pfs_setup_objects_size_basic.test:6
select @@global.performance_schema_setup_objects_size;
--#
-- source: suite/sys_vars/t/pfs_setup_objects_size_basic.test:9
select @@session.performance_schema_setup_objects_size;
--#
-- source: suite/sys_vars/t/pfs_setup_objects_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_setup_objects_size';
--#
-- source: suite/sys_vars/t/pfs_setup_objects_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_setup_objects_size';
--#
-- source: suite/sys_vars/t/pfs_show_processlist_basic.test:5
select @@global.performance_schema_show_processlist into @save;
--#
-- source: suite/sys_vars/t/pfs_show_processlist_basic.test:9
select @@session.performance_schema_show_processlist;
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
-- source: suite/sys_vars/t/pfs_users_size_basic.test:16
select * from performance_schema.global_variables
  where variable_name='performance_schema_users_size';
--#
-- source: suite/sys_vars/t/pfs_users_size_basic.test:19
select * from performance_schema.session_variables
  where variable_name='performance_schema_users_size';
--#
-- source: suite/sys_vars/t/pid_file_basic.test:5
select @@global.pid_file;
--#
-- source: suite/sys_vars/t/pid_file_basic.test:7
select @@session.pid_file;
--#
-- source: suite/sys_vars/t/pid_file_basic.test:14
select * from performance_schema.global_variables where variable_name='pid_file';
--#
-- source: suite/sys_vars/t/pid_file_basic.test:16
select * from performance_schema.session_variables where variable_name='pid_file';
--#
-- source: suite/sys_vars/t/plugin_dir_basic.test:10
select @@global.plugin_dir;
--#
-- source: suite/sys_vars/t/plugin_dir_basic.test:12
select @@session.plugin_dir;
--#
-- source: suite/sys_vars/t/plugin_dir_basic.test:19
select * from performance_schema.global_variables where variable_name='plugin_dir';
--#
-- source: suite/sys_vars/t/plugin_dir_basic.test:21
select * from performance_schema.session_variables where variable_name='plugin_dir';
--#
-- source: suite/sys_vars/t/port_basic.test:5
select @@global.port;
--#
-- source: suite/sys_vars/t/port_basic.test:7
select @@session.port;
--#
-- source: suite/sys_vars/t/port_basic.test:14
select * from performance_schema.global_variables where variable_name='port';
--#
-- source: suite/sys_vars/t/port_basic.test:16
select * from performance_schema.session_variables where variable_name='port';
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:51
SELECT @@global.preload_buffer_size;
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
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:188
SELECT @@preload_buffer_size = @@local.preload_buffer_size;
--#
-- source: suite/sys_vars/t/preload_buffer_size_basic.test:189
SELECT @@local.preload_buffer_size = @@session.preload_buffer_size;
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
-- source: suite/sys_vars/t/print_identified_with_as_hex_basic.test:5
SELECT @@GLOBAL.print_identified_with_as_hex, @@SESSION.print_identified_with_as_hex;
--#
-- source: suite/sys_vars/t/profiling_basic.test:15
select @@session.profiling;
--#
-- source: suite/sys_vars/t/profiling_basic.test:19
select * from performance_schema.global_variables where variable_name='profiling';
--#
-- source: suite/sys_vars/t/profiling_basic.test:20
select * from performance_schema.session_variables where variable_name='profiling';
--#
-- source: suite/sys_vars/t/profiling_basic.test:58
SELECT @@global.profiling;
--#
-- source: suite/sys_vars/t/profiling_h_size_basic.test:15
select @@session.profiling_history_size;
--#
-- source: suite/sys_vars/t/profiling_h_size_basic.test:19
select * from performance_schema.global_variables where variable_name='profiling_history_size';
--#
-- source: suite/sys_vars/t/profiling_h_size_basic.test:20
select * from performance_schema.session_variables where variable_name='profiling_history_size';
--#
-- source: suite/sys_vars/t/profiling_h_size_basic.test:51
select @@profiling_history_size;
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
-- source: suite/sys_vars/t/protocol_version_basic.test:10
select * from performance_schema.global_variables where variable_name='protocol_version';
--#
-- source: suite/sys_vars/t/protocol_version_basic.test:11
select * from performance_schema.session_variables where variable_name='protocol_version';
--#
-- source: suite/sys_vars/t/proxy_user_basic.test:1
SELECT @@SESSION.PROXY_USER FROM DUAL;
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
-- source: suite/sys_vars/t/pseudo_replica_mode_basic.test:109
SET @@session.pseudo_replica_mode = OF;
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
-- source: suite/sys_vars/t/pseudo_thread_id_basic.test:10
select @@global.pseudo_thread_id;
--#
-- source: suite/sys_vars/t/pseudo_thread_id_basic.test:13
select @@session.pseudo_thread_id between 1 and 10000;
--#
-- source: suite/sys_vars/t/pseudo_thread_id_basic.test:25
select * from performance_schema.global_variables where variable_name='pseudo_thread_id';
--#
-- source: suite/sys_vars/t/pseudo_thread_id_basic.test:30
select @@session.pseudo_thread_id = variable_value from performance_schema.session_variables where variable_name='pseudo_thread_id';
--#
-- source: suite/sys_vars/t/pseudo_thread_id_basic.test:37
select @@session.pseudo_thread_id;
--#
-- source: suite/sys_vars/t/pseudo_thread_id_basic.test:40
select variable_value from performance_schema.session_variables where variable_name='pseudo_thread_id';
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:50
SELECT @@global.query_alloc_block_size;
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
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:192
SELECT @@query_alloc_block_size = @@local.query_alloc_block_size;
--#
-- source: suite/sys_vars/t/query_alloc_block_size_basic.test:193
SELECT @@local.query_alloc_block_size = @@session.query_alloc_block_size;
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
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:50
SELECT @@global.query_prealloc_size  ;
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
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:190
SELECT @@query_prealloc_size   = @@local.query_prealloc_size  ;
--#
-- source: suite/sys_vars/t/query_prealloc_size_basic.test:191
SELECT @@local.query_prealloc_size   = @@session.query_prealloc_size  ;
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
-- source: suite/sys_vars/t/query_prealloc_size_func.test:62
SELECT @@SESSION.query_prealloc_size;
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
-- source: suite/sys_vars/t/rand_seed1_basic.test:13
select * from performance_schema.global_variables where variable_name='rand_seed1';
--#
-- source: suite/sys_vars/t/rand_seed1_basic.test:14
select * from performance_schema.session_variables where variable_name='rand_seed1';
--#
-- source: suite/sys_vars/t/rand_seed2_basic.test:9
select @@global.rand_seed2;
--#
-- source: suite/sys_vars/t/rand_seed2_basic.test:10
select @@session.rand_seed2;
--#
-- source: suite/sys_vars/t/rand_seed2_basic.test:14
select * from performance_schema.global_variables where variable_name='rand_seed2';
--#
-- source: suite/sys_vars/t/rand_seed2_basic.test:15
select * from performance_schema.session_variables where variable_name='rand_seed2';
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:50
SELECT @@global.range_alloc_block_size;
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
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:176
SELECT @@range_alloc_block_size = @@local.range_alloc_block_size;
--#
-- source: suite/sys_vars/t/range_alloc_block_size_basic.test:177
SELECT @@local.range_alloc_block_size = @@session.range_alloc_block_size;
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
-- source: suite/sys_vars/t/range_optimizer_max_mem_size_basic.test:10
SELECT @@session.range_optimizer_max_mem_size;
--#
-- source: suite/sys_vars/t/range_optimizer_max_mem_size_basic.test:37
SELECT * FROM performance_schema.session_variables
WHERE VARIABLE_NAME='range_optimizer_max_mem_size';
--#
-- source: suite/sys_vars/t/rbr_exec_mode_basic.test:11
SELECT @@global.rbr_exec_mode;
--#
-- source: suite/sys_vars/t/rbr_exec_mode_basic.test:22
SELECT @@session.rbr_exec_mode;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:50
SELECT @@global.read_buffer_size;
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
-- source: suite/sys_vars/t/read_buffer_size_basic.test:179
SELECT @@read_buffer_size = @@local.read_buffer_size;
--#
-- source: suite/sys_vars/t/read_buffer_size_basic.test:180
SELECT @@local.read_buffer_size = @@session.read_buffer_size;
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
-- source: suite/sys_vars/t/read_only_basic.test:58
SELECT @@global.read_only = 0;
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
-- source: suite/sys_vars/t/read_only_func.test:61
INSERT into t1(name) values("aaassssssssddddddddffffff");
--#
-- source: suite/sys_vars/t/read_only_func.test:67
update t1 set name="jfjdf" where id=1;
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
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:51
SELECT @@global.read_rnd_buffer_size;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:55
SELECT @@session.read_rnd_buffer_size;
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
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:168
SELECT @@read_rnd_buffer_size = @@local.read_rnd_buffer_size;
--#
-- source: suite/sys_vars/t/read_rnd_buffer_size_basic.test:169
SELECT @@local.read_rnd_buffer_size = @@session.read_rnd_buffer_size;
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
-- source: suite/sys_vars/t/relay_log_basic.test:4
select @@global.relay_log;
--#
-- source: suite/sys_vars/t/relay_log_basic.test:6
select @@session.relay_log;
--#
-- source: suite/sys_vars/t/relay_log_basic.test:10
select * from performance_schema.global_variables where variable_name='relay_log';
--#
-- source: suite/sys_vars/t/relay_log_basic.test:11
select * from performance_schema.session_variables where variable_name='relay_log';
--#
-- source: suite/sys_vars/t/relay_log_purge_basic.test:48
SELECT @@global.relay_log_purge;
--#
-- source: suite/sys_vars/t/relay_log_purge_basic.test:57
SELECT @@global.relay_log_purge = TRUE;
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
-- source: suite/sys_vars/t/relay_log_space_limit_basic.test:10
select * from performance_schema.global_variables where variable_name='relay_log_space_limit';
--#
-- source: suite/sys_vars/t/relay_log_space_limit_basic.test:11
select * from performance_schema.session_variables where variable_name='relay_log_space_limit';
--#
-- source: suite/sys_vars/t/replica_transaction_retries_basic.test:50
SELECT @@global.replica_transaction_retries;
--#
-- source: suite/sys_vars/t/replica_transaction_retries_basic.test:58
SELECT @@global.replica_transaction_retries = 10;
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
-- source: suite/sys_vars/t/replica_transaction_retries_basic.test:204
SELECT replica_transaction_retries;
--#
-- source: suite/sys_vars/t/replica_transaction_retries_basic.test:206
SELECT @@replica_transaction_retries;
--#
-- source: suite/sys_vars/t/report_host_basic.test:4
select @@global.report_host;
--#
-- source: suite/sys_vars/t/report_host_basic.test:6
select @@session.report_host;
--#
-- source: suite/sys_vars/t/report_host_basic.test:10
select * from performance_schema.global_variables where variable_name='report_host';
--#
-- source: suite/sys_vars/t/report_host_basic.test:11
select * from performance_schema.session_variables where variable_name='report_host';
--#
-- source: suite/sys_vars/t/report_password_basic.test:4
select @@global.report_password;
--#
-- source: suite/sys_vars/t/report_password_basic.test:6
select @@session.report_password;
--#
-- source: suite/sys_vars/t/report_password_basic.test:10
select * from performance_schema.global_variables where variable_name='report_password';
--#
-- source: suite/sys_vars/t/report_password_basic.test:11
select * from performance_schema.session_variables where variable_name='report_password';
--#
-- source: suite/sys_vars/t/report_port_basic.test:5
select @@global.report_port;
--#
-- source: suite/sys_vars/t/report_port_basic.test:7
select @@session.report_port;
--#
-- source: suite/sys_vars/t/report_port_basic.test:14
select * from performance_schema.global_variables where variable_name='report_port';
--#
-- source: suite/sys_vars/t/report_port_basic.test:16
select * from performance_schema.session_variables where variable_name='report_port';
--#
-- source: suite/sys_vars/t/report_user_basic.test:4
select @@global.report_user;
--#
-- source: suite/sys_vars/t/report_user_basic.test:6
select @@session.report_user;
--#
-- source: suite/sys_vars/t/report_user_basic.test:10
select * from performance_schema.global_variables where variable_name='report_user';
--#
-- source: suite/sys_vars/t/report_user_basic.test:11
select * from performance_schema.session_variables where variable_name='report_user';
--#
-- source: suite/sys_vars/t/require_row_format_basic.test:118
SELECT @@SESSION.require_row_format = true;
--#
-- source: suite/sys_vars/t/require_row_format_basic.test:121
SELECT @@SESSION.require_row_format = false;
--#
-- source: suite/sys_vars/t/require_row_format_restrictions.test:41
CREATE TABLE t3 (text VARCHAR(20));
--#
-- source: suite/sys_vars/t/require_row_format_restrictions.test:43
CREATE TEMPORARY TABLE temp1 (c1 INT);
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
-- source: suite/sys_vars/t/require_row_format_restrictions.test:129
UPDATE t1 SET c1 = 4 WHERE c1 = 1;
--#
-- source: suite/sys_vars/t/require_secure_transport_basic.test:48
SELECT @@global.require_secure_transport;
--#
-- source: suite/sys_vars/t/require_secure_transport_basic.test:57
SELECT @@global.require_secure_transport = 0;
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
-- source: suite/sys_vars/t/rpl_init_replica_func.test:53
CREATE TEMPORARY TABLE t1 AS SELECT @@global.init_replica AS my_column;
--#
-- source: suite/sys_vars/t/rpl_init_replica_func.test:56
select length(my_column) from t1;
--#
-- source: suite/sys_vars/t/rpl_max_binlog_size_func.test:16
CREATE TABLE t1(a CHAR(5));
--#
-- source: suite/sys_vars/t/rpl_max_binlog_size_func.test:22
INSERT INTO t1 VALUES ('mysql');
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
-- source: suite/sys_vars/t/rpl_semi_sync_replica_enabled_basic.test:15
select @@global.rpl_semi_sync_replica_enabled in (0,1);
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_enabled_basic.test:17
select @@session.rpl_semi_sync_replica_enabled;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_enabled_basic.test:21
select * from performance_schema.global_variables where variable_name='rpl_semi_sync_replica_enabled';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_enabled_basic.test:22
select * from performance_schema.session_variables where variable_name='rpl_semi_sync_replica_enabled';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_trace_level_basic.test:11
select @@global.rpl_semi_sync_replica_trace_level;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_trace_level_basic.test:14
select @@global.rpl_semi_sync_replica_trace_level in (1,16,32,64);
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_trace_level_basic.test:16
select @@session.rpl_semi_sync_replica_trace_level;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_trace_level_basic.test:20
select * from performance_schema.global_variables where variable_name='rpl_semi_sync_replica_trace_level';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_replica_trace_level_basic.test:21
select * from performance_schema.session_variables where variable_name='rpl_semi_sync_replica_trace_level';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_enabled_basic.test:12
select @@global.rpl_semi_sync_source_enabled;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_enabled_basic.test:15
select @@global.rpl_semi_sync_source_enabled in (0,1);
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_enabled_basic.test:17
select @@session.rpl_semi_sync_source_enabled;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_enabled_basic.test:21
select * from performance_schema.global_variables where variable_name='rpl_semi_sync_source_enabled';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_enabled_basic.test:22
select * from performance_schema.session_variables where variable_name='rpl_semi_sync_source_enabled';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_timeout_basic.test:11
select @@global.rpl_semi_sync_source_timeout;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_timeout_basic.test:15
select @@global.rpl_semi_sync_source_timeout between 1 and 100000;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_timeout_basic.test:17
select @@session.rpl_semi_sync_source_timeout;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_timeout_basic.test:21
select * from performance_schema.global_variables where variable_name='rpl_semi_sync_source_timeout';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_timeout_basic.test:22
select * from performance_schema.session_variables where variable_name='rpl_semi_sync_source_timeout';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_trace_level_basic.test:11
select @@global.rpl_semi_sync_source_trace_level;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_trace_level_basic.test:14
select @@global.rpl_semi_sync_source_trace_level in (1,16,32,64);
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_trace_level_basic.test:16
select @@session.rpl_semi_sync_source_trace_level;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_trace_level_basic.test:20
select * from performance_schema.global_variables where variable_name='rpl_semi_sync_source_trace_level';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_trace_level_basic.test:21
select * from performance_schema.session_variables where variable_name='rpl_semi_sync_source_trace_level';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_for_replica_count_basic.test:22
SELECT @@GLOBAL.rpl_semi_sync_source_wait_for_replica_count;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_for_replica_count_basic.test:27
SELECT * FROM performance_schema.global_variables WHERE
  VARIABLE_NAME = 'rpl_semi_sync_source_wait_for_replica_count';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_for_replica_count_basic.test:35
SELECT @@SESSION.rpl_semi_sync_source_wait_for_replica_count;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_for_replica_count_basic.test:40
SELECT * FROM performance_schema.session_variables WHERE
  VARIABLE_NAME ='rpl_semi_sync_source_wait_for_replica_count';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_no_replica_basic.test:12
select @@global.rpl_semi_sync_source_wait_no_replica;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_no_replica_basic.test:15
select @@global.rpl_semi_sync_source_wait_no_replica in (0,1);
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_no_replica_basic.test:17
select @@session.rpl_semi_sync_source_wait_no_replica;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_no_replica_basic.test:21
select * from performance_schema.global_variables where variable_name='rpl_semi_sync_source_wait_no_replica';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_no_replica_basic.test:22
select * from performance_schema.session_variables where variable_name='rpl_semi_sync_source_wait_no_replica';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_point_basic.test:22
SELECT @@GLOBAL.rpl_semi_sync_source_wait_point;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_point_basic.test:27
SELECT * FROM performance_schema.global_variables WHERE
  VARIABLE_NAME = 'rpl_semi_sync_source_wait_point';
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_point_basic.test:35
SELECT @@SESSION.rpl_semi_sync_source_wait_point;
--#
-- source: suite/sys_vars/t/rpl_semi_sync_source_wait_point_basic.test:40
SELECT * FROM performance_schema.session_variables WHERE
  VARIABLE_NAME ='rpl_semi_sync_source_wait_point';
--#
-- source: suite/sys_vars/t/schema_definition_cache_basic.test:4
select @@global.schema_definition_cache;
--#
-- source: suite/sys_vars/t/schema_definition_cache_basic.test:6
select @@session.schema_definition_cache;
--#
-- source: suite/sys_vars/t/schema_definition_cache_basic.test:10
select * from performance_schema.global_variables where variable_name='schema_definition_cache';
--#
-- source: suite/sys_vars/t/schema_definition_cache_basic.test:11
select * from performance_schema.session_variables where variable_name='schema_definition_cache';
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:31
SELECT @start_value_global;
--#
-- source: suite/sys_vars/t/secondary_engine_cost_threshold_basic.test:39
SELECT @@session.secondary_engine_cost_threshold;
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
-- source: suite/sys_vars/t/secure_file_priv_basic.test:16
select * from performance_schema.global_variables where variable_name='secure_file_priv';
--#
-- source: suite/sys_vars/t/secure_file_priv_basic.test:18
select * from performance_schema.session_variables where variable_name='secure_file_priv';
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:24
SELECT @@global.select_into_buffer_size;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:28
SELECT @@session.select_into_buffer_size;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:37
SELECT @@global.select_into_buffer_size = 4096;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:39
SELECT @@session.select_into_buffer_size = 2048;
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
-- source: suite/sys_vars/t/select_into_buffer_size.test:156
SELECT @@select_into_buffer_size = @@local.select_into_buffer_size;
--#
-- source: suite/sys_vars/t/select_into_buffer_size.test:157
SELECT @@local.select_into_buffer_size = @@session.select_into_buffer_size;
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
-- source: suite/sys_vars/t/select_into_disk_sync.test:22
SELECT @@select_into_disk_sync;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:74
SELECT @@global.select_into_disk_sync;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:83
SELECT IF(@@select_into_disk_sync, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='select_into_disk_sync';
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:117
SELECT @@select_into_disk_sync = @@session.select_into_disk_sync;
--#
-- source: suite/sys_vars/t/select_into_disk_sync.test:119
SELECT @@select_into_disk_sync = @@local.select_into_disk_sync and @@local.select_into_disk_sync = @@session.select_into_disk_sync;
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
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:24
SELECT @@global.select_into_disk_sync_delay;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:28
SELECT @@session.select_into_disk_sync_delay;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:37
SELECT @@global.select_into_disk_sync_delay = 10;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:39
SELECT @@session.select_into_disk_sync_delay = 20;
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
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:143
SELECT @@select_into_disk_sync_delay = @@global.select_into_disk_sync_delay;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:153
SELECT @@select_into_disk_sync_delay = @@local.select_into_disk_sync_delay;
--#
-- source: suite/sys_vars/t/select_into_disk_sync_delay.test:154
SELECT @@local.select_into_disk_sync_delay = @@session.select_into_disk_sync_delay;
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
-- source: suite/sys_vars/t/server_id_basic.test:57
SELECT @@global.server_id = 1;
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
-- source: suite/sys_vars/t/server_id_basic.test:173
SELECT server_id;
--#
-- source: suite/sys_vars/t/server_id_basic.test:175
SELECT @@server_id;
--#
-- source: suite/sys_vars/t/server_id_bits_basic.test:47
SELECT @@global.server_id_bits;
--#
-- source: suite/sys_vars/t/server_id_bits_basic.test:55
SELECT @@global.server_id_bits = 0;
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
-- source: suite/sys_vars/t/server_memory_basic.test:15
select * from performance_schema.global_variables where variable_name='server_memory';
--#
-- source: suite/sys_vars/t/server_memory_basic.test:16
select * from performance_schema.session_variables where variable_name='server_memory';
--#
-- source: suite/sys_vars/t/server_memory_basic.test:41
select @@server_memory;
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
-- source: suite/sys_vars/t/session_track_schema_basic.test:15
SELECT * FROM performance_schema.global_variables WHERE VARIABLE_NAME LIKE 'track_current%';
--#
-- source: suite/sys_vars/t/session_track_schema_basic.test:20
SELECT * FROM performance_schema.session_variables WHERE VARIABLE_NAME LIKE 'track_current%';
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
-- source: suite/sys_vars/t/session_track_system_variables_basic.test:15
SELECT * FROM performance_schema.global_variables WHERE VARIABLE_NAME LIKE 'session_track%' ORDER BY VARIABLE_NAME;
--#
-- source: suite/sys_vars/t/session_track_system_variables_basic.test:20
SELECT * FROM performance_schema.session_variables WHERE VARIABLE_NAME LIKE 'session_track%' ORDER BY VARIABLE_NAME;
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
-- source: suite/sys_vars/t/session_track_transaction_info_basic.test:63
SELECT @@session_track_transaction_info;
--#
-- source: suite/sys_vars/t/sha256_password_proxy_users_basic.test:55
SELECT @@global.sha256_password_proxy_users = 0;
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
-- source: suite/sys_vars/t/sha256_password_proxy_users_func.test:289
SELECT CURRENT_USER() IN ('proxy_sha256_4@localhost');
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
-- source: suite/sys_vars/t/shared_memory_base_name_basic.test:15
select * from performance_schema.global_variables where variable_name='shared_memory_base_name';
--#
-- source: suite/sys_vars/t/shared_memory_base_name_basic.test:17
select * from performance_schema.session_variables where variable_name='shared_memory_base_name';
--#
-- source: suite/sys_vars/t/shared_memory_basic.test:5
select @@global.shared_memory;
--#
-- source: suite/sys_vars/t/shared_memory_basic.test:7
select @@session.shared_memory;
--#
-- source: suite/sys_vars/t/shared_memory_basic.test:11
select * from performance_schema.global_variables where variable_name='shared_memory';
--#
-- source: suite/sys_vars/t/shared_memory_basic.test:12
select * from performance_schema.session_variables where variable_name='shared_memory';
--#
-- source: suite/sys_vars/t/show_create_table_skip_secondary_engine_basic.test:6
select @@session.show_create_table_skip_secondary_engine;
--#
-- source: suite/sys_vars/t/show_create_table_verbosity_basic.test:4
SELECT @@session.show_create_table_verbosity;
--#
-- source: suite/sys_vars/t/show_create_table_verbosity_basic.test:7
SELECT * FROM performance_schema.session_variables WHERE variable_name='show_create_table_verbosity';
--#
-- source: suite/sys_vars/t/show_create_table_verbosity_basic.test:11
SELECT @@global.show_create_table_verbosity;
--#
-- source: suite/sys_vars/t/show_create_table_verbosity_basic.test:14
SELECT * FROM performance_schema.global_variables WHERE variable_name='show_create_table_verbosity';
--#
-- source: suite/sys_vars/t/show_create_table_verbosity_basic.test:44
SELECT @@show_create_table_verbosity;
--#
-- source: suite/sys_vars/t/skip_external_locking_basic.test:4
select @@global.skip_external_locking;
--#
-- source: suite/sys_vars/t/skip_external_locking_basic.test:6
select @@session.skip_external_locking;
--#
-- source: suite/sys_vars/t/skip_external_locking_basic.test:10
select * from performance_schema.global_variables where variable_name='skip_external_locking';
--#
-- source: suite/sys_vars/t/skip_external_locking_basic.test:11
select * from performance_schema.session_variables where variable_name='skip_external_locking';
--#
-- source: suite/sys_vars/t/skip_networking_basic.test:4
select @@global.skip_networking;
--#
-- source: suite/sys_vars/t/skip_networking_basic.test:6
select @@session.skip_networking;
--#
-- source: suite/sys_vars/t/skip_networking_basic.test:10
select * from performance_schema.global_variables where variable_name='skip_networking';
--#
-- source: suite/sys_vars/t/skip_networking_basic.test:11
select * from performance_schema.session_variables where variable_name='skip_networking';
--#
-- source: suite/sys_vars/t/skip_show_database_basic.test:4
select @@global.skip_show_database;
--#
-- source: suite/sys_vars/t/skip_show_database_basic.test:6
select @@session.skip_show_database;
--#
-- source: suite/sys_vars/t/skip_show_database_basic.test:10
select * from performance_schema.global_variables where variable_name='skip_show_database';
--#
-- source: suite/sys_vars/t/skip_show_database_basic.test:11
select * from performance_schema.session_variables where variable_name='skip_show_database';
--#
-- source: suite/sys_vars/t/slow_launch_time_basic.test:47
SELECT @@global.slow_launch_time;
--#
-- source: suite/sys_vars/t/slow_launch_time_basic.test:56
SELECT @@global.slow_launch_time = 2;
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
-- source: suite/sys_vars/t/slow_launch_time_func.test:47
SELECT @@GLOBAL.slow_launch_time;
--#
-- source: suite/sys_vars/t/slow_query_log_basic.test:47
SELECT @@global.slow_query_log = 0;
--#
-- source: suite/sys_vars/t/slow_query_log_basic.test:56
SELECT @@global.slow_query_log;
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
-- source: suite/sys_vars/t/slow_query_log_file_basic.test:47
SELECT RIGHT(@@global.slow_query_log_file, length(@a)) = @a;
--#
-- source: suite/sys_vars/t/slow_query_log_file_basic.test:66
SELECT @@global.slow_query_log_file = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='slow_query_log_file';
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
-- source: suite/sys_vars/t/socket_basic.test:14
select * from performance_schema.global_variables where variable_name='socket';
--#
-- source: suite/sys_vars/t/socket_basic.test:16
select * from performance_schema.session_variables where variable_name='socket';
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:66
SELECT @@session.sort_buffer_size;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:211
SELECT @@global.sort_buffer_size = VARIABLE_VALUE FROM 
       performance_schema.global_variables WHERE VARIABLE_NAME='sort_buffer_size';
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:241
SELECT @@sort_buffer_size = @@global.sort_buffer_size;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:249
SELECT @@sort_buffer_size = @@local.sort_buffer_size;
--#
-- source: suite/sys_vars/t/sort_buffer_size_basic.test:250
SELECT @@local.sort_buffer_size = @@session.sort_buffer_size;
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
-- source: suite/sys_vars/t/sql_auto_is_null_basic.test:30
SELECT @@session.sql_auto_is_null;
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
-- source: suite/sys_vars/t/sql_big_selects_basic.test:56
SELECT @@sql_big_selects;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:59
SELECT session.sql_big_selects;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:62
SELECT local.sql_big_selects;
--#
-- source: suite/sys_vars/t/sql_big_selects_basic.test:97
SET @@session.sql_big_selects = OF;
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
-- source: suite/sys_vars/t/sql_big_selects_func.test:83
DELETE FROM t2 WHERE a = 'aa4';
--#
-- source: suite/sys_vars/t/sql_big_selects_func.test:99
SELECT @@SESSION.sql_big_selects;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:47
SELECT @@session.sql_buffer_result;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:63
SELECT session.sql_buffer_result;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:66
SELECT local.sql_buffer_result;
--#
-- source: suite/sys_vars/t/sql_buffer_result_basic.test:103
SET @@session.sql_buffer_result = OF;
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
-- source: suite/sys_vars/t/sql_buffer_result_func.test:37
CREATE TEMPORARY TABLE t1(a varchar(20), b varchar(20));
--#
-- source: suite/sys_vars/t/sql_buffer_result_func.test:90
SELECT @@SESSION.sql_buffer_result;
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
-- source: suite/sys_vars/t/sql_log_bin_basic.test:101
SET @@session.sql_log_bin = OF;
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
-- source: suite/sys_vars/t/sql_log_off_basic.test:46
SELECT @@session.sql_log_off;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:62
SELECT session.sql_log_off;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:65
SELECT local.sql_log_off;
--#
-- source: suite/sys_vars/t/sql_log_off_basic.test:100
SET @@session.sql_log_off = OF;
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
-- source: suite/sys_vars/t/sql_log_off_func.test:40
INSERT INTO t1 VALUES('aa5','bb');
--#
-- source: suite/sys_vars/t/sql_log_off_func.test:49
UPDATE t1 SET a = 'aa1-updated' WHERE a = 'aa1';
--#
-- source: suite/sys_vars/t/sql_log_off_func.test:52
SELECT argument FROM mysql.general_log WHERE argument = 'UPDATE t1 SET a = \'aa1-updated\' WHERE a = \'aa1\'';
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
-- source: suite/sys_vars/t/sql_mode_basic.test:291
SET session.sql_mode = 'ANSI';
--#
-- source: suite/sys_vars/t/sql_mode_basic.test:293
SET global.sql_mode = 'ANSI';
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
-- source: suite/sys_vars/t/sql_mode_func.test:98
INSERT INTO t2 VALUES(NULL,'t2b1');
--#
-- source: suite/sys_vars/t/sql_mode_func.test:107
SELECT * FROM t1 WHERE a = 't2a2';
--#
-- source: suite/sys_vars/t/sql_mode_func.test:182
SELECT @@GLOBAL.sql_mode;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:48
SELECT @@session.sql_notes;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:64
SELECT session.sql_notes;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:67
SELECT local.sql_notes;
--#
-- source: suite/sys_vars/t/sql_notes_basic.test:102
SET @@session.sql_notes = OF;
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
-- source: suite/sys_vars/t/sql_notes_func.test:91
SELECT @@SESSION.sql_notes;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:47
SELECT @@session.sql_quote_show_create;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:63
SELECT session.sql_quote_show_create;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:66
SELECT local.sql_quote_show_create;
--#
-- source: suite/sys_vars/t/sql_quote_show_create_basic.test:101
SET @@session.sql_quote_show_create = OF;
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
-- source: suite/sys_vars/t/sql_quote_show_create_func.test:73
SELECT @@SESSION.sql_quote_show_create;
--#
-- source: suite/sys_vars/t/sql_replica_skip_counter_basic.test:33
select @@global.sql_replica_skip_counter;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:46
SELECT @@session.sql_safe_updates;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:62
SELECT session.sql_safe_updates;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:65
SELECT local.sql_safe_updates;
--#
-- source: suite/sys_vars/t/sql_safe_updates_basic.test:100
SET @@session.sql_safe_updates = OF;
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
-- source: suite/sys_vars/t/sql_safe_updates_func.test:78
DELETE FROM t1 LIMIT 2;
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:87
DELETE FROM t1 WHERE b='val1';
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:95
DELETE FROM t1 WHERE a=3;
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:120
DELETE FROM t1 WHERE a=5;
--#
-- source: suite/sys_vars/t/sql_safe_updates_func.test:162
SELECT @@SESSION.sql_safe_updates;
--#
-- source: suite/sys_vars/t/sql_select_limit_basic.test:12
select @@global.sql_select_limit;
--#
-- source: suite/sys_vars/t/sql_select_limit_basic.test:13
select @@session.sql_select_limit;
--#
-- source: suite/sys_vars/t/sql_select_limit_basic.test:17
select * from performance_schema.global_variables where variable_name='sql_select_limit';
--#
-- source: suite/sys_vars/t/sql_select_limit_basic.test:18
select * from performance_schema.session_variables where variable_name='sql_select_limit';
--#
-- source: suite/sys_vars/t/sql_select_limit_basic.test:46
SELECT @@global.sql_select_limit;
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
-- source: suite/sys_vars/t/sql_warnings_basic.test:49
SELECT @@session.sql_warnings;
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
-- source: suite/sys_vars/t/sql_warnings_basic.test:101
SET @@session.sql_warnings = OF;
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
-- source: suite/sys_vars/t/sql_warnings_func.test:34
CREATE TEMPORARY TABLE t1(a varchar(5), b varchar(20));
--#
-- source: suite/sys_vars/t/sql_warnings_func.test:45
INSERT IGNORE INTO t1 VALUES('abcdef', 'val1');
--#
-- source: suite/sys_vars/t/sql_warnings_func.test:78
SELECT @@SESSION.sql_warnings;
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
--#
-- source: suite/sys_vars/t/ssl_session_cache_timeout_basic.test:89
SELECT MAX_VALUE FROM performance_schema.variables_info
  WHERE VARIABLE_NAME = 'ssl_session_cache_timeout';
--#
-- source: suite/sys_vars/t/stored_program_cache_basic.test:16
SELECT @@global.stored_program_cache;
--#
-- source: suite/sys_vars/t/stored_program_cache_basic.test:19
SELECT @@global.stored_program_cache  = 256;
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
-- source: suite/sys_vars/t/stored_program_definition_cache_basic.test:10
select * from performance_schema.global_variables where variable_name='stored_program_definition_cache';
--#
-- source: suite/sys_vars/t/stored_program_definition_cache_basic.test:11
select * from performance_schema.session_variables where variable_name='stored_program_definition_cache';
--#
-- source: suite/sys_vars/t/super_read_only_basic.test:41
SELECT @start_read_only, @start_super_read_only;
--#
-- source: suite/sys_vars/t/super_read_only_basic.test:60
SELECT @@global.super_read_only = 0;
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
-- source: suite/sys_vars/t/super_read_only_func.test:95
UPDATE t1 SET name="samia" where id=1;
--#
-- source: suite/sys_vars/t/sync_binlog_basic.test:48
SELECT @@global.sync_binlog;
--#
-- source: suite/sys_vars/t/sync_binlog_basic.test:57
SELECT @@global.sync_binlog = 1;
--#
-- source: suite/sys_vars/t/sync_binlog_basic.test:111
SELECT @@sync_binlog;
--#
-- source: suite/sys_vars/t/sync_binlog_basic.test:120
SELECT @@global.sync_binlog = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='sync_binlog';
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
-- source: suite/sys_vars/t/sync_relay_log_basic.test:8
select @@global.sync_relay_log;
--#
-- source: suite/sys_vars/t/sync_relay_log_basic.test:10
select @@session.sync_relay_log;
--#
-- source: suite/sys_vars/t/sync_relay_log_basic.test:14
select * from performance_schema.global_variables where variable_name='sync_relay_log';
--#
-- source: suite/sys_vars/t/sync_relay_log_basic.test:15
select * from performance_schema.session_variables where variable_name='sync_relay_log';
--#
-- source: suite/sys_vars/t/sync_relay_log_basic.test:45
SELECT @@global.sync_relay_log;
--#
-- source: suite/sys_vars/t/sync_relay_log_info_basic.test:8
select @@global.sync_relay_log_info;
--#
-- source: suite/sys_vars/t/sync_relay_log_info_basic.test:10
select @@session.sync_relay_log_info;
--#
-- source: suite/sys_vars/t/sync_relay_log_info_basic.test:14
select * from performance_schema.global_variables where variable_name='sync_relay_log_info';
--#
-- source: suite/sys_vars/t/sync_relay_log_info_basic.test:15
select * from performance_schema.session_variables where variable_name='sync_relay_log_info';
--#
-- source: suite/sys_vars/t/sync_relay_log_info_basic.test:45
SELECT @@global.sync_relay_log_info;
--#
-- source: suite/sys_vars/t/sync_source_info_basic.test:8
select @@global.sync_source_info;
--#
-- source: suite/sys_vars/t/sync_source_info_basic.test:10
select @@session.sync_source_info;
--#
-- source: suite/sys_vars/t/sync_source_info_basic.test:14
select * from performance_schema.global_variables where variable_name='sync_source_info';
--#
-- source: suite/sys_vars/t/sync_source_info_basic.test:15
select * from performance_schema.session_variables where variable_name='sync_source_info';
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
-- source: suite/sys_vars/t/table_definition_cache_basic.test:142
SET global.table_definition_cache = 1;
--#
-- source: suite/sys_vars/t/table_definition_cache_basic.test:144
SELECT global.table_definition_cache;
--#
-- source: suite/sys_vars/t/table_encryption_privilege_check_basic.test:125
SELECT @@global.table_encryption_privilege_check = false;
--#
-- source: suite/sys_vars/t/table_encryption_privilege_check_basic.test:148
SELECT @@global.table_encryption_privilege_check = true;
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
-- source: suite/sys_vars/t/table_open_cache_basic.test:128
SELECT @@global.table_open_cache = VARIABLE_VALUE FROM performance_schema.global_variables WHERE VARIABLE_NAME='table_open_cache';
--#
-- source: suite/sys_vars/t/table_open_cache_basic.test:150
SELECT @@table_open_cache = @@global.table_open_cache ;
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
-- source: suite/sys_vars/t/table_open_cache_triggers_basic.test:27
SELECT @@global.table_open_cache_triggers;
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
-- source: suite/sys_vars/t/thread_cache_size_basic.test:12
select @@global.thread_cache_size;
--#
-- source: suite/sys_vars/t/thread_cache_size_basic.test:14
select @@session.thread_cache_size;
--#
-- source: suite/sys_vars/t/thread_cache_size_basic.test:18
select * from performance_schema.global_variables where variable_name='thread_cache_size';
--#
-- source: suite/sys_vars/t/thread_cache_size_basic.test:19
select * from performance_schema.session_variables where variable_name='thread_cache_size';
--#
-- source: suite/sys_vars/t/thread_cache_size_basic.test:37
SELECT @@global.thread_cache_size ;
--#
-- source: suite/sys_vars/t/thread_cache_size_basic.test:43
SELECT @@global.thread_cache_size;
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
-- source: suite/sys_vars/t/thread_stack_basic.test:10
select * from performance_schema.global_variables where variable_name='thread_stack';
--#
-- source: suite/sys_vars/t/thread_stack_basic.test:11
select * from performance_schema.session_variables where variable_name='thread_stack';
--#
-- source: suite/sys_vars/t/time_zone_basic.test:51
SELECT @@time_zone;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:55
SELECT @@global.time_zone;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:67
SELECT @@session.time_zone AS res_is_02_00;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:71
SELECT @@global.time_zone AS res_is_05_00;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:73
SELECT @@global.time_zone=@@session.time_zone AS res_is_false;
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
-- source: suite/sys_vars/t/time_zone_basic.test:272
SET @@time_zone = GMT+;
--#
-- source: suite/sys_vars/t/time_zone_basic.test:298
SELECT @@time_zone = @@local.time_zone and @@time_zone = @@session.time_zone;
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
-- source: suite/sys_vars/t/time_zone_func.test:31
CREATE TABLE t1 (a datetime);
--#
-- source: suite/sys_vars/t/time_zone_func.test:32
CREATE TABLE t2 (a timestamp);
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
-- source: suite/sys_vars/t/time_zone_func.test:142
SELECT @@SESSION.time_zone;
--#
-- source: suite/sys_vars/t/time_zone_func.test:168
SELECT @@GLOBAL.time_zone;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:46
SELECT FLOOR(@@timestamp) = UNIX_TIMESTAMP();
--#
-- source: suite/sys_vars/t/timestamp_basic.test:70
SELECT @temp_ts;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:110
SELECT @@timestamp;
--#
-- source: suite/sys_vars/t/timestamp_basic.test:124
SELECT @@timestamp = @@local.timestamp and @@timestamp = @@session.timestamp;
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
-- source: suite/sys_vars/t/timestamp_func.test:29
SELECT date(now()) = date(sysdate());
--#
-- source: suite/sys_vars/t/timestamp_func.test:31
SELECT date(now()) != date(sysdate());
--#
-- source: suite/sys_vars/t/timestamp_func.test:36
SELECT @@session.timestamp != 1100000000;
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
-- source: suite/sys_vars/t/tls_version_basic.test:71
SELECT @@GLOBAL.tls_version;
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
-- source: suite/sys_vars/t/tmp_table_size_basic.test:185
SELECT @@tmp_table_size = @@global.tmp_table_size;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:194
SELECT @@tmp_table_size = @@local.tmp_table_size;
--#
-- source: suite/sys_vars/t/tmp_table_size_basic.test:195
SELECT @@local.tmp_table_size = @@session.tmp_table_size;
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
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:51
SELECT @@global.transaction_alloc_block_size;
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
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:185
SELECT @@transaction_alloc_block_size = @@global.transaction_alloc_block_size;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:195
SELECT @@transaction_alloc_block_size = @@local.transaction_alloc_block_size;
--#
-- source: suite/sys_vars/t/transaction_alloc_block_size_basic.test:196
SELECT @@local.transaction_alloc_block_size = @@session.transaction_alloc_block_size;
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
-- source: suite/sys_vars/t/transaction_allow_batching_basic.test:3
SELECT @start_global_value as "Should be off by default";
--#
-- source: suite/sys_vars/t/transaction_allow_batching_basic.test:9
select @@global.transaction_allow_batching;
--#
-- source: suite/sys_vars/t/transaction_allow_batching_basic.test:10
select @@session.transaction_allow_batching;
--#
-- source: suite/sys_vars/t/transaction_allow_batching_basic.test:14
select * from performance_schema.global_variables where variable_name='transaction_allow_batching';
--#
-- source: suite/sys_vars/t/transaction_allow_batching_basic.test:15
select * from performance_schema.session_variables where variable_name='transaction_allow_batching';
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:31
SELECT @@session.transaction_isolation;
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
-- source: suite/sys_vars/t/transaction_isolation_basic.test:166
SET session.transaction_isolation = 'REPEATABLE-READ';
--#
-- source: suite/sys_vars/t/transaction_isolation_basic.test:168
SET global.transaction_isolation = 'REPEATABLE-READ';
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
-- source: suite/sys_vars/t/transaction_isolation_func.test:114
UPDATE t1 SET b = 11 WHERE a % 2 = 0;
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:123
INSERT INTO t1 VALUES(7, 7);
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
-- source: suite/sys_vars/t/transaction_isolation_func.test:238
UPDATE t1 SET b = 15 WHERE a % 2 = 0;
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:248
INSERT INTO t1 VALUES(15, 15);
--#
-- source: suite/sys_vars/t/transaction_isolation_func.test:290
SELECT @@GLOBAL.transaction_isolation;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:49
SELECT @@global.transaction_prealloc_size;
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
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:186
SELECT @@transaction_prealloc_size = @@local.transaction_prealloc_size;
--#
-- source: suite/sys_vars/t/transaction_prealloc_size_basic.test:187
SELECT @@local.transaction_prealloc_size = @@session.transaction_prealloc_size;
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
-- source: suite/sys_vars/t/transaction_read_only_basic.test:24
SELECT @@global.transaction_read_only;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:28
SELECT @@session.transaction_read_only;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:94
SET @@session.transaction_read_only = OF;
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
-- source: suite/sys_vars/t/transaction_read_only_basic.test:137
SELECT @@transaction_read_only = @@global.transaction_read_only;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:146
SELECT @@transaction_read_only = @@local.transaction_read_only;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:147
SELECT @@local.transaction_read_only = @@session.transaction_read_only;
--#
-- source: suite/sys_vars/t/transaction_read_only_basic.test:163
SELECT session.transaction_read_only;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:47
SELECT @@session.unique_checks;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:115
SELECT IF(@@session.unique_checks, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='unique_checks';
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:127
SELECT @@unique_checks = @@local.unique_checks;
--#
-- source: suite/sys_vars/t/unique_checks_basic.test:128
SELECT @@local.unique_checks = @@session.unique_checks;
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
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:51
SELECT @@global.updatable_views_with_limit;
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
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:238
SELECT @@updatable_views_with_limit = @@local.updatable_views_with_limit;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_basic.test:239
SELECT @@local.updatable_views_with_limit = @@session.updatable_views_with_limit;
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
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:67
UPDATE v1 SET x=x+6 LIMIT 1;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:75
UPDATE v1 SET x=x+5;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:86
SELECT @@SESSION.UPDATABLE_VIEWS_WITH_LIMIT;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:89
UPDATE v1 SET x=x+10 LIMIT 1;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:103
UPDATE v1 SET x=x+1 LIMIT 1;
--#
-- source: suite/sys_vars/t/updatable_views_with_limit_func.test:124
UPDATE v1 SET x=x+2 LIMIT 1;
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
-- source: suite/sys_vars/t/wait_timeout_basic.test:48
SELECT @@global.wait_timeout;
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
-- source: suite/sys_vars/t/wait_timeout_basic.test:161
SELECT @@session.wait_timeout = @max_wait_timeout;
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
-- source: suite/sys_vars/t/wait_timeout_basic.test:207
SELECT @@wait_timeout = @@local.wait_timeout;
--#
-- source: suite/sys_vars/t/wait_timeout_basic.test:208
SELECT @@local.wait_timeout = @@session.wait_timeout;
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
-- source: suite/sys_vars/t/windowing_use_high_precision_basic.test:7
SELECT @@global.windowing_use_high_precision;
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
-- source: suite/sysschema/t/pr_create_synonym_db.test:20
SELECT TABLE_NAME, SECURITY_TYPE FROM information_schema.VIEWS WHERE TABLE_SCHEMA = 'test1' ORDER BY TABLE_NAME;
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:30
SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA = 'test2';
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:35
SELECT TABLE_NAME, SECURITY_TYPE FROM information_schema.VIEWS WHERE TABLE_SCHEMA = 'is' ORDER BY TABLE_NAME;
--#
-- source: suite/sysschema/t/pr_create_synonym_db.test:40
SELECT TABLE_NAME, SECURITY_TYPE FROM information_schema.VIEWS WHERE TABLE_SCHEMA = 'i`s' ORDER BY TABLE_NAME;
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
-- source: suite/sysschema/t/pr_ps_trace_statement_digest.test:23
CREATE TABLE t1 (id INT PRIMARY KEY, val int);
--#
-- source: suite/sysschema/t/pr_ps_trace_statement_digest.test:26
INSERT INTO test.t1 VALUES (1, 9);
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:5
SELECT user, host FROM mysql.user;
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
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:88
SELECT * FROM INFORMATION_SCHEMA.SCHEMA_PRIVILEGES WHERE TABLE_SCHEMA = 'test_db' AND GRANTEE NOT IN ('''root''@''localhost''', '''mysql.infoschema''@''localhost''', '''mysql.session''@''localhost''', '''mysql.sys''@''localhost''') ORDER BY PRIVILEGE_TYPE;
--#
-- source: suite/sysschema/t/pr_revoke_schema_privileges_from_all_accounts_except.test:90
SELECT grantee, privilege_type FROM INFORMATION_SCHEMA.USER_PRIVILEGES WHERE GRANTEE NOT IN ('''root''@''localhost''', '''mysql.infoschema''@''localhost''', '''mysql.session''@''localhost''', '''mysql.sys''@''localhost''') ORDER BY PRIVILEGE_TYPE;
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:26
DROP VIEW IF EXISTS view_digests;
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
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:93
INSERT INTO t1 VALUES (2, 0);
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:94
UPDATE t1 SET val = 1 WHERE id = 2;
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:161
SELECT DIGEST, COUNT_STAR FROM performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:260
CREATE TABLE test.tmp_unsupported LIKE test.tmp_digests_ini;
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:270
ALTER TABLE test.tmp_unsupported ADD COLUMN myvar int DEFAULT 0;
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:285
DELETE FROM sys.sys_config WHERE variable = 'statement_performance_analyzer.view';
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:322
DROP TABLE test.tmp_unsupported;
--#
-- source: suite/sysschema/t/pr_statement_performance_analyzer.test:324
DROP VIEW view_digests;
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
-- source: suite/sysschema/t/t_sys_config.test:6
SELECT variable, value, set_by FROM sys.sys_config;
--#
-- source: suite/sysschema/t/t_sys_config.test:9
UPDATE sys.sys_config SET value = 128 WHERE variable = 'statement_truncate_len';
