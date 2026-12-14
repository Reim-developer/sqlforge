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
-- source: suite/perfschema/t/unary_digest.test:38
insert into expect_full_reduce values (0, 0, -1);
--#
-- source: suite/perfschema/t/unary_digest.test:40
insert into expect_full_reduce values (0, 0, +1);
--#
-- source: suite/perfschema/t/unary_digest.test:42
insert into expect_full_reduce values (0, -1, 0);
--#
-- source: suite/perfschema/t/unary_digest.test:44
insert into expect_full_reduce values (0, -1, -1);
--#
-- source: suite/perfschema/t/unary_digest.test:46
insert into expect_full_reduce values (0, -1, +1);
--#
-- source: suite/perfschema/t/unary_digest.test:48
insert into expect_full_reduce values (0, +1, 0);
--#
-- source: suite/perfschema/t/unary_digest.test:50
insert into expect_full_reduce values (0, +1, -1);
--#
-- source: suite/perfschema/t/unary_digest.test:52
insert into expect_full_reduce values (0, +1, +1);
--#
-- source: suite/perfschema/t/unary_digest.test:54
insert into expect_full_reduce values (-1, 0, 0);
--#
-- source: suite/perfschema/t/unary_digest.test:56
insert into expect_full_reduce values (-1, 0, -1);
--#
-- source: suite/perfschema/t/unary_digest.test:58
insert into expect_full_reduce values (-1, 0, +1);
--#
-- source: suite/perfschema/t/unary_digest.test:60
insert into expect_full_reduce values (-1, -1, 0);
--#
-- source: suite/perfschema/t/unary_digest.test:62
insert into expect_full_reduce values (-1, -1, -1);
--#
-- source: suite/perfschema/t/unary_digest.test:64
insert into expect_full_reduce values (-1, -1, +1);
--#
-- source: suite/perfschema/t/unary_digest.test:66
insert into expect_full_reduce values (-1, +1, 0);
--#
-- source: suite/perfschema/t/unary_digest.test:68
insert into expect_full_reduce values (-1, +1, -1);
--#
-- source: suite/perfschema/t/unary_digest.test:70
insert into expect_full_reduce values (-1, +1, +1);
--#
-- source: suite/perfschema/t/unary_digest.test:72
insert into expect_full_reduce values (+1, 0, 0);
--#
-- source: suite/perfschema/t/unary_digest.test:74
insert into expect_full_reduce values (+1, 0, -1);
--#
-- source: suite/perfschema/t/unary_digest.test:76
insert into expect_full_reduce values (+1, 0, +1);
--#
-- source: suite/perfschema/t/unary_digest.test:78
insert into expect_full_reduce values (+1, -1, 0);
--#
-- source: suite/perfschema/t/unary_digest.test:80
insert into expect_full_reduce values (+1, -1, -1);
--#
-- source: suite/perfschema/t/unary_digest.test:82
insert into expect_full_reduce values (+1, -1, +1);
--#
-- source: suite/perfschema/t/unary_digest.test:84
insert into expect_full_reduce values (+1, +1, 0);
--#
-- source: suite/perfschema/t/unary_digest.test:86
insert into expect_full_reduce values (+1, +1, -1);
--#
-- source: suite/perfschema/t/unary_digest.test:88
insert into expect_full_reduce values (+1, +1, +1);
--#
-- source: suite/perfschema/t/unary_digest.test:91
select a-b, a+b, -a, -b, +a, +b from expect_unchanged;
--#
-- source: suite/perfschema/t/unary_digest.test:96
select * from expect_where_eq where a = 1;
--#
-- source: suite/perfschema/t/unary_digest.test:98
select * from expect_where_eq where a = -1;
--#
-- source: suite/perfschema/t/unary_digest.test:100
select * from expect_where_eq where a = +1;
--#
-- source: suite/perfschema/t/unary_digest.test:103
select * from expect_where_ne where a != 1;
--#
-- source: suite/perfschema/t/unary_digest.test:105
select * from expect_where_ne where a != -1;
--#
-- source: suite/perfschema/t/unary_digest.test:107
select * from expect_where_ne where a <> +1;
--#
-- source: suite/perfschema/t/unary_digest.test:110
select * from expect_where_lt where a < 1;
--#
-- source: suite/perfschema/t/unary_digest.test:112
select * from expect_where_lt where a < -1;
--#
-- source: suite/perfschema/t/unary_digest.test:114
select * from expect_where_lt where a < +1;
--#
-- source: suite/perfschema/t/unary_digest.test:117
select * from expect_where_gt where a > 1;
--#
-- source: suite/perfschema/t/unary_digest.test:119
select * from expect_where_gt where a > -1;
--#
-- source: suite/perfschema/t/unary_digest.test:121
select * from expect_where_gt where a > +1;
--#
-- source: suite/perfschema/t/unary_digest.test:124
select * from expect_where_le where a <= 1;
--#
-- source: suite/perfschema/t/unary_digest.test:126
select * from expect_where_le where a <= -1;
--#
-- source: suite/perfschema/t/unary_digest.test:128
select * from expect_where_le where a <= +1;
--#
-- source: suite/perfschema/t/unary_digest.test:131
select * from expect_where_ge where a >= 1;
--#
-- source: suite/perfschema/t/unary_digest.test:133
select * from expect_where_ge where a >= -1;
--#
-- source: suite/perfschema/t/unary_digest.test:135
select * from expect_where_ge where a >= +1;
--#
-- source: suite/perfschema/t/unary_digest.test:138
select * from expect_where_spaceship where a <=> 1;
--#
-- source: suite/perfschema/t/unary_digest.test:140
select * from expect_where_spaceship where a <=> -1;
--#
-- source: suite/perfschema/t/unary_digest.test:142
select * from expect_where_spaceship where a <=> +1;
--#
-- source: suite/perfschema/t/unary_digest.test:147
select case when a > 0 then 1 end from expect_case_then;
--#
-- source: suite/perfschema/t/unary_digest.test:149
select case when a > 0 then -1 end from expect_case_then;
--#
-- source: suite/perfschema/t/unary_digest.test:151
select case when a > 0 then +1 end from expect_case_then;
--#
-- source: suite/perfschema/t/unary_digest.test:155
select case when a > 0 then 1 else 0 end from expect_case_then_else1;
--#
-- source: suite/perfschema/t/unary_digest.test:157
select case when a > 0 then -1 else 0 end from expect_case_then_else1;
--#
-- source: suite/perfschema/t/unary_digest.test:159
select case when a > 0 then +1 else 0 end from expect_case_then_else1;
--#
-- source: suite/perfschema/t/unary_digest.test:163
select case when a > 0 then 0 else 1 end from expect_case_else;
--#
-- source: suite/perfschema/t/unary_digest.test:165
select case when a > 0 then 0 else -1 end from expect_case_else;
--#
-- source: suite/perfschema/t/unary_digest.test:167
select case when a > 0 then 0 else +1 end from expect_case_else;
--#
-- source: suite/perfschema/t/unary_digest.test:171
select case when a > 0 then 1 else 2 end from expect_case_both;
--#
-- source: suite/perfschema/t/unary_digest.test:173
select case when a > 0 then -1 else -2 end from expect_case_both;
--#
-- source: suite/perfschema/t/unary_digest.test:175
select case when a > 0 then +1 else +2 end from expect_case_both;
--#
-- source: suite/perfschema/t/unary_digest.test:179
select case when a > 0 then case when b > 0 then 1 else 2 end else 3 end from expect_nested_case;
--#
-- source: suite/perfschema/t/unary_digest.test:181
select case when a > 0 then case when b > 0 then -1 else -2 end else -3 end from expect_nested_case;
--#
-- source: suite/perfschema/t/unary_digest.test:183
select case when a > 0 then case when b > 0 then +1 else +2 end else +3 end from expect_nested_case;
--#
-- source: suite/perfschema/t/user_var_func.test:6
select @v1a, @v2a, @v3a, @v4a, @v_unknown;
--#
-- source: suite/perfschema/t/user_var_func.test:8
select VARIABLE_NAME, VARIABLE_VALUE
  from performance_schema.user_variables_by_thread
  order by VARIABLE_NAME;
--#
-- source: suite/perfschema/t/user_var_func.test:19
select @v1b, @v2b, @v3b, @v4b, @v_unknown;
--#
-- source: suite/perfschema/t/user_var_func.test:43
select length(@blob_under_16_bits);
--#
-- source: suite/perfschema/t/user_var_func.test:44
select length(@blob_under_24_bits);
--#
-- source: suite/perfschema/t/user_var_func.test:47
select variable_name, length(variable_value)
  from performance_schema.user_variables_by_thread
  where VARIABLE_NAME like "blob%"
  order by VARIABLE_NAME;
--#
-- source: suite/perfschema/t/user_var_func.test:58
CREATE procedure test_user_val
(IN input INT,OUT output INT)
BEGIN
    SELECT input + input
    INTO output;
END|
DELIMITER ;|

CALL test_user_val(@a , @total);
select VARIABLE_NAME,VARIABLE_VALUE from performance_schema.user_variables_by_thread 
where variable_name in ('a','total') order by VARIABLE_NAME;




create table t1 (c1 int);

DELIMITER;
--#
-- source: suite/perfschema/t/user_var_func.test:76
CREATE TRIGGER test_uvar_trigger
    AFTER INSERT ON t1
     FOR EACH ROW BEGIN
     set @a=@a+@a;
END|
DELIMITER ;|

insert into t1 values(1);
select VARIABLE_NAME,VARIABLE_VALUE from performance_schema.user_variables_by_thread 
where variable_name ='a' order by VARIABLE_NAME;

insert into t1 values(1);
select VARIABLE_NAME,VARIABLE_VALUE from performance_schema.user_variables_by_thread 
where variable_name ='a' order by VARIABLE_NAME;

drop table t1;
drop procedure test_user_val;


--echo 
--echo 
--echo 

SET @bc=123.656;
SET @cde='123.656';

SELECT @bc,@cde,variable_name,variable_value,CAST(variable_value AS CHAR) val_char,CAST(variable_value AS DEC(9,4)) val_num
    FROM performance_schema.user_variables_by_thread
    WHERE (variable_name='bc' OR variable_name='cde')
    ORDER BY variable_name;
--#
-- source: suite/perfschema/t/variables_info.test:11
create table test.marker(before_marker timestamp, after_marker timestamp);
--#
-- source: suite/perfschema/t/variables_info.test:19
select VARIABLE_NAME, VARIABLE_SOURCE, SET_TIME, SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_SOURCE = 'EXPLICIT' AND
  VARIABLE_NAME LIKE 'performance%'
  order by VARIABLE_NAME;
--#
-- source: suite/perfschema/t/variables_info.test:27
select VARIABLE_NAME, VARIABLE_SOURCE, SET_TIME, SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_SOURCE = 'COMMAND_LINE' AND
  (VARIABLE_NAME = 'max_connections' OR
  VARIABLE_NAME = 'skip_networking')
  order by VARIABLE_NAME;
--#
-- source: suite/perfschema/t/variables_info.test:41
select VARIABLE_NAME, VARIABLE_SOURCE, SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_SOURCE = 'COMMAND_LINE' AND
  (VARIABLE_NAME = 'max_connections' OR
  VARIABLE_NAME = 'skip_networking')
  order by VARIABLE_NAME;
--#
-- source: suite/perfschema/t/variables_info.test:55
select VARIABLE_NAME, VARIABLE_SOURCE, SET_TIME, SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_SOURCE = 'PERSISTED'
  order by VARIABLE_NAME;
--#
-- source: suite/perfschema/t/variables_info.test:67
select VARIABLE_NAME, VARIABLE_SOURCE, SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_SOURCE = 'PERSISTED'
  order by VARIABLE_NAME;
--#
-- source: suite/perfschema/t/variables_info.test:74
SELECT now() into @before_timestamp;
--#
-- source: suite/perfschema/t/variables_info.test:87
SELECT now() into @after_timestamp;
--#
-- source: suite/perfschema/t/variables_info.test:90
insert into test.marker values (@before_timestamp, @after_timestamp);
--#
-- source: suite/perfschema/t/variables_info.test:98
select VARIABLE_NAME, VARIABLE_SOURCE,
  if (SET_TIME >= @before_timestamp, "pass", "fail") as SET_TIME_BEFORE_CHECK,
  if (SET_TIME <= @after_timestamp, "pass", "fail") as SET_TIME_AFTER_CHECK,
  SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_NAME in
    ('sort_buffer_size',
     'max_heap_table_size',
     'replica_net_timeout',
     'max_execution_time',
     'max_user_connections',
     'innodb_default_row_format')
  order by VARIABLE_NAME;
--#
-- source: suite/perfschema/t/variables_info.test:127
select VARIABLE_NAME, VARIABLE_SOURCE
  from performance_schema.variables_info
  where VARIABLE_NAME = 'innodb_fast_shutdown' OR
  VARIABLE_NAME = 'innodb_file_per_table';
--#
-- source: suite/perfschema/t/variables_info.test:139
select VARIABLE_NAME, VARIABLE_SOURCE, SET_TIME, SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_NAME = 'innodb_fast_shutdown' OR
  VARIABLE_NAME = 'innodb_file_per_table';
--#
-- source: suite/perfschema/t/variables_info.test:176
select VARIABLE_NAME, VARIABLE_SOURCE,
  if (SET_TIME >= @before_timestamp, "pass", "fail") as SET_TIME_BEFORE_CHECK,
  if (SET_TIME <= @after_timestamp, "pass", "fail") as SET_TIME_AFTER_CHECK,
  SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_NAME = 'max_heap_table_size';
--#
-- source: suite/perfschema/t/variables_info.test:188
select before_marker, after_marker into @before_timestamp, @after_timestamp
  from test.marker;
--#
-- source: suite/perfschema/t/variables_info.test:200
select VARIABLE_NAME, VARIABLE_SOURCE, SET_TIME, SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_NAME = 'session_track_system_variables';
--#
-- source: suite/perfschema/t/variables_info.test:222
select VARIABLE_NAME, VARIABLE_SOURCE,
  if (SET_TIME >= @before_timestamp, "pass", "fail") as SET_TIME_BEFORE_CHECK,
  if (SET_TIME <= @after_timestamp, "pass", "fail") as SET_TIME_AFTER_CHECK,
  SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_NAME = 'session_track_system_variables';
--#
-- source: suite/perfschema/t/variables_info.test:259
select SET_TIME
  from performance_schema.variables_info
  where VARIABLE_NAME = 'sql_auto_is_null';
--#
-- source: suite/perfschema/t/variables_info.test:268
select SET_TIME is not null as CHECK_TIME
  from performance_schema.variables_info
  where VARIABLE_NAME = 'sql_auto_is_null';
--#
-- source: suite/perfschema/t/variables_info.test:272
select SET_TIME
  from performance_schema.variables_info
  where VARIABLE_NAME = 'sort_buffer_size';
--#
-- source: suite/perfschema/t/variables_info.test:281
select SET_TIME is not null as CHECK_TIME
  from performance_schema.variables_info
  where VARIABLE_NAME = 'sort_buffer_size';
--#
-- source: suite/perfschema/t/variables_info.test:289
select SET_TIME is not null as CHECK_TIME
  from performance_schema.variables_info
  where VARIABLE_NAME = 'foreign_key_checks';
--#
-- source: suite/perfschema/t/variables_info.test:305
select VARIABLE_NAME, VARIABLE_SOURCE,
  if (SET_TIME >= @before_timestamp, "pass", "fail") as SET_TIME_BEFORE_CHECK,
  if (SET_TIME <= @after_timestamp, "pass", "fail") as SET_TIME_AFTER_CHECK,
  SET_USER, SET_HOST
  from performance_schema.variables_info
  where VARIABLE_NAME = 'foreign_key_checks';
--#
-- source: suite/perfschema/t/variables_info.test:312
select SET_TIME
  from performance_schema.variables_info
  where VARIABLE_NAME = 'sql_log_bin';
--#
-- source: suite/perfschema/t/variables_info_autocommit.test:4
select * from performance_schema.variables_info
  where VARIABLE_NAME in ("autocommit", "big_tables");
--#
-- source: suite/query_rewrite_plugins/t/basic.test:11
SELECT PLUGIN_NAME, PLUGIN_TYPE
FROM information_schema.plugins
WHERE plugin_name = 'Rewriter';
--#
-- source: suite/query_rewrite_plugins/t/character_set.test:15
SELECT * FROM mydb.mytable WHERE mycol = 'xxx';
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:30
SELECT PLUGIN_NAME, PLUGIN_TYPE, PLUGIN_VERSION, PLUGIN_TYPE_VERSION
FROM information_schema.plugins
WHERE plugin_name LIKE 'ddl_rewriter';
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:54
CREATE TABLE t(i int)   ;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:57
CREATE TABLE t(i int, `j encryption='n'j` int);
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:77
CREATE TABLE t(i int) DATA DIRECTORY = "/tmp";
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:80
CREATE TABLE t(i int) ENCRYPTION = "n";
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:90
CREATE TABLE s.t(i int) DATA DIRECTORY = '/tmp';
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:93
CREATE TABLE t(i int);
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:111
CREATE TABLE t(i int) DATA DIRECTORY = '/tmp', ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:113
create table t(i int) DATA DIRECTORY = '/tmp', ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:116
CREATE TABLE t(i int) data directory = '/tmp', ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:119
CREATE TABLE t(i int) INDEX DIRECTORY = '/tmp', ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:121
CREATE TABLE t(i int) index directory = '/tmp', ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:124
CREATE TABLE t(i int) ENCRYPTION = 'N', ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:126
CREATE TABLE t(i int) encryption = 'n', ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:128
CREATE TABLE t(i int) ENCRYPTION = 'Y', ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:130
CREATE TABLE t(i int) ENCRYPTION = 'y', ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:138
CREATE TABLE t(i int) ENGINE = MyISAM ENCRYPTION = 'N';
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:140
CREATE TABLE t(i int) ENGINE = MyISAM,ENCRYPTION = 'N';
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:142
CREATE TABLE t(i int) ENGINE = MyISAM, ENCRYPTION = 'N';
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:144
CREATE TABLE t(i int) ENGINE = MyISAM ,ENCRYPTION = 'N';
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:146
CREATE TABLE t(i int) ENGINE = MyISAM , ENCRYPTION = 'N';
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:154
CREATE TABLE t(i int) ENCRYPTION = 'N' ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:156
CREATE TABLE t(i int) ENCRYPTION = 'N',ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:160
CREATE TABLE t(i int) ENCRYPTION = 'N' ,ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:162
CREATE TABLE t(i int) ENCRYPTION = 'N' , ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:170
CREATE TABLE t(i int) ENCRYPTION 'N' ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:172
CREATE TABLE t(i int) ENCRYPTION='N' ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:174
CREATE TABLE t(i int) ENCRYPTION= 'N' ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:176
CREATE TABLE t(i int) ENCRYPTION ='N' ENGINE = MyISAM;
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:186
CREATE TABLE t(i int) ENCRYPTION ='N'
                      ,ENGINE = MyISAM
                      DATA
                      DIRECTORY = '/tmp'
                      DEFAULT CHARSET latin1
                      INDEX

                      DIRECTORY '/t
                      mp';
--#
-- source: suite/query_rewrite_plugins/t/ddl_rewriter.test:202
CREATE TABLE t (
    i  int NOT NULL AUTO_INCREMENT,
    mt mediumtext NOT NULL,
    c  varchar(10) NOT NULL,
    ti tinyint(1) unsigned NOT NULL,
    PRIMARY KEY (i, ti)
  )
  ENGINE = InnoDB AUTO_INCREMENT = 0
  DEFAULT CHARSET = latin1, DATA DIRECTORY = '/tmp'
  PARTITION BY LIST (ti) (
    PARTITION p0 VALUES IN (0) ENGINE = InnoDB,
    PARTITION p1 VALUES IN (1) DATA DIRECTORY = '/tmp' ,ENGINE = InnoDB
  );
--#
-- source: suite/query_rewrite_plugins/t/delete.test:15
INSERT INTO t1 VALUES (1, 2), (3, 4), (5, 2), (7, 4);
--#
-- source: suite/query_rewrite_plugins/t/delete.test:16
INSERT INTO t2 VALUES (10, 20), (30, 40), (50, 60);
--#
-- source: suite/query_rewrite_plugins/t/delete.test:17
CREATE VIEW v1 AS SELECT t1.* FROM t1 JOIN t2 ON t1.b=t2.b;
--#
-- source: suite/query_rewrite_plugins/t/delete.test:18
CREATE VIEW v2 AS SELECT b, a FROM t1 WHERE b > 20;
--#
-- source: suite/query_rewrite_plugins/t/delete.test:22
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'DELETE FROM test.t1 PARTITION (p0) WHERE a = ? ORDER BY b LIMIT 2',
         'DELETE FROM test.t1 PARTITION (p0) WHERE b = ? ORDER BY b LIMIT 2' ),

       ( 'DELETE test.t1 FROM test.t1 join test.t2 WHERE test.t1.a = ?',
         'DELETE test.t1 FROM test.t1 join test.t2 WHERE test.t1.a IN (?,3,5)' ),

       ( 'DELETE test.v1 FROM test.v1 join test.t2 WHERE test.v1.a = ?',
         'DELETE test.v1 FROM test.v1 join test.t2 WHERE test.v1.a IN (?,3,5)' ),

       ( 'DELETE test.v2 FROM test.v2 WHERE test.v2.a = ?',
         'DELETE test.v2 FROM test.v2 WHERE test.v2.a IN (?,3,5)' ),

       ( 'DELETE FROM test.v1',
         'DELETE FROM test.t2' );
--#
-- source: suite/query_rewrite_plugins/t/delete.test:40
DELETE FROM test.t1 PARTITION (p0) WHERE a = 4 ORDER BY b LIMIT 2;
--#
-- source: suite/query_rewrite_plugins/t/delete.test:43
DELETE test.t1 FROM test.t1 join test.t2 WHERE test.t1.a = 1;
--#
-- source: suite/query_rewrite_plugins/t/delete.test:48
DELETE test.v1 FROM test.v1 join test.t2 WHERE test.v1.a = 1;
--#
-- source: suite/query_rewrite_plugins/t/delete.test:51
DELETE test.v2 FROM test.v2 WHERE test.v2.a = 1;
--#
-- source: suite/query_rewrite_plugins/t/delete.test:54
DELETE FROM test.v1;
--#
-- source: suite/query_rewrite_plugins/t/deleted_rule.test:7
CREATE TABLE t1 ( c1 VARCHAR(10) );
--#
-- source: suite/query_rewrite_plugins/t/deleted_rule.test:8
INSERT INTO t1 VALUES ( 'abc' ), ( 'def' );
--#
-- source: suite/query_rewrite_plugins/t/deleted_rule.test:10
CREATE TABLE t2 ( c1 VARCHAR(10) );
--#
-- source: suite/query_rewrite_plugins/t/deleted_rule.test:11
INSERT INTO t2 VALUES ( '123' ), ( '456' );
--#
-- source: suite/query_rewrite_plugins/t/deleted_rule.test:15
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT * FROM test.t1', 'SELECT * FROM test.t2' );
--#
-- source: suite/query_rewrite_plugins/t/deleted_rule.test:23
DELETE FROM query_rewrite.rewrite_rules
WHERE pattern = 'SELECT * FROM test.t1';
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:20
SELECT character_maximum_length INTO @max_pattern_length
FROM information_schema.columns
WHERE table_name = 'rewrite_rules'
AND column_name = 'pattern';
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:30
SELECT @query_term, @a_union_branch, @max_pattern_length, @no_unions_that_fit;
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:38
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement  )
VALUES ( @pattern1, 'SELECT "Rewrite rule #1"' ),
       ( @pattern2, 'SELECT "Rewrite rule #2"' );
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:44
SELECT group_concat(replacement) =
  'SELECT "Rewrite rule #1",SELECT "Rewrite rule #2"'
AS digests_indeed_collide
FROM query_rewrite.rewrite_rules
GROUP BY pattern_digest;
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:50
SELECT char_length(pattern) FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:52
PREPARE pattern1_stmt FROM @pattern1;
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:55
PREPARE pattern2_stmt FROM @pattern2;
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:60
PREPARE nonmatching_stmt FROM @nonmatching_query;
--#
-- source: suite/query_rewrite_plugins/t/digest_collision.test:67
SELECT search_error_log( '[Note]', '%Plugin Rewriter reported: ''Statement "SELECT * FROM test.t1 ' ||
                           'WHERE a = "digest_collision.test"%' );
--#
-- source: suite/query_rewrite_plugins/t/disabled_rule.test:7
CREATE TABLE t1 ( c1 VARCHAR(10), c2 VARCHAR(10) );
--#
-- source: suite/query_rewrite_plugins/t/disabled_rule.test:9
INSERT INTO t1 VALUES ( 'abc', 'def' ), ( 'ghi', 'klm' ), ( 'nop', 'qrs' );
--#
-- source: suite/query_rewrite_plugins/t/disabled_rule.test:13
INSERT INTO t2 VALUES ( 'abc' ), ( 'klm' );
--#
-- source: suite/query_rewrite_plugins/t/disabled_rule.test:17
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement, enabled )
VALUES ( 'SELECT * FROM test.t2',
         'SELECT * FROM test.t1 JOIN test.t2 ON test.t1.c1 = test.t2.c1', 'NO'
         );
--#
-- source: suite/query_rewrite_plugins/t/disabled_rule.test:25
SELECT * FROM test.t2;
--#
-- source: suite/query_rewrite_plugins/t/disabled_rule.test:28
SELECT pattern, replacement, enabled FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/disabled_rule.test:31
UPDATE query_rewrite.rewrite_rules
SET enabled = 'YES'
WHERE pattern = 'SELECT * FROM test.t2';
--#
-- source: suite/query_rewrite_plugins/t/disabled_rule.test:41
UPDATE query_rewrite.rewrite_rules
SET enabled = 'NO'
WHERE pattern = 'SELECT * FROM test.t2';
--#
-- source: suite/query_rewrite_plugins/t/engines.test:9
ALTER TABLE query_rewrite.rewrite_rules DROP COLUMN pattern_digest;
--#
-- source: suite/query_rewrite_plugins/t/engines.test:12
SELECT engine FROM information_schema.tables WHERE table_name = 'rewrite_rules';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:22
SELECT load_rewrite_rules();
--#
-- source: suite/query_rewrite_plugins/t/errors.test:26
INSERT INTO t1 VALUES( 'abc', 'def' ), ( 'ghi', 'klm' ), ( 'nop', 'qrs' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:28
CREATE TABLE t2( c1 VARCHAR(10) );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:29
INSERT INTO t2 VALUES ( 'tuv' ), ( 'wxy' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:35
CREATE TABLE query_rewrite.rewrite_rules ( pattern INT, replacement INT );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:47
SELECT search_error_log( '[Error]', "%Plugin Rewriter reported: 'Wrong%" );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:55
CREATE TABLE query_rewrite.rewrite_rules ( enabled CHAR(1) DEFAULT 'Y' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:82
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c1 FROM test.t1 WHERE c1 = ?', 'SELECT c1 FROM test.t2 WHERE q c1 = ?' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:91
SELECT c1 FROM test.t1 WHERE c1 = 'abc';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:93
SELECT * FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/errors.test:96
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c1 FROM test.t1', 'SELECT * FROM test.t1' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:108
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c1 FROM test.t1 WHERE dqdq c1 = ? OR c2 = ?',
         'SELECT * FROM test.t1 WHERE c2 = ? OR c1 = ?' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:121
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c1 FROM test.t1 WHERE c2 = ?', '' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:132
DELETE FROM query_rewrite.rewrite_rules
WHERE pattern = 'SELECT c1 FROM test.t1 WHERE c2 = ?';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:138
INSERT INTO query_rewrite.rewrite_rules ( pattern )
VALUES ( 'SELECT c1 FROM test.t1 WHERE c2 = ?' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:155
INSERT INTO query_rewrite.rewrite_rules ( replacement )
VALUES ( 'SELECT c1 FROM test.t1 WHERE c2 = ?' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:167
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES
( 'SELECT * FROM test.t1 WHERE c1 = ?', 'SELECT * FROM test.t2 WHERE c2 = ? AND c1 = ?' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:177
SELECT * FROM test.t1 WHERE c1 = 'abc';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:183
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT "Fail, please", ?', 'SELECT 1 LIMIT ?' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:197
SELECT 'Fail, please', 'a';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:200
SELECT c1 FROM test.t1;
--#
-- source: suite/query_rewrite_plugins/t/errors.test:203
UPDATE query_rewrite.rewrite_rules
SET replacement = 'SELECT c1 FROM test.t2 WHERE c1 = ?', enabled = 'YES'
WHERE pattern = 'SELECT c1 FROM test.t1 WHERE c1 = ?';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:213
SELECT c1 FROM test.t2 WHERE c1 = 'tuv';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:221
DELETE FROM query_rewrite.rewrite_rules WHERE pattern <> 'SELECT c1 FROM test.t1';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:222
DELETE FROM query_rewrite.rewrite_rules WHERE pattern IS NULL;
--#
-- source: suite/query_rewrite_plugins/t/errors.test:223
DELETE FROM query_rewrite.rewrite_rules WHERE replacement IS NULL;
--#
-- source: suite/query_rewrite_plugins/t/errors.test:230
SELECT c1 FROM t1 WHERE c1 = 'abc';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:237
DELETE FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/errors.test:239
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'error', 'error' ),
       ( 'select 1', 'select 2' );
--#
-- source: suite/query_rewrite_plugins/t/errors.test:254
UPDATE performance_schema.setup_consumers
SET enabled = 'NO'
WHERE NAME = 'statements_digest';
--#
-- source: suite/query_rewrite_plugins/t/errors.test:265
UPDATE performance_schema.setup_consumers
SET enabled = 'YES'
WHERE NAME = 'statements_digest';
--#
-- source: suite/query_rewrite_plugins/t/insert.test:7
CREATE TABLE t1 ( a INT, b INT , c INT, PRIMARY KEY(a));
--#
-- source: suite/query_rewrite_plugins/t/insert.test:8
CREATE TABLE t2 ( c INT, d INT );
--#
-- source: suite/query_rewrite_plugins/t/insert.test:9
INSERT INTO t1 (a, b) VALUES (1, 2), (3, 4), (4, 5);
--#
-- source: suite/query_rewrite_plugins/t/insert.test:10
INSERT INTO t2 VALUES (10, 20);
--#
-- source: suite/query_rewrite_plugins/t/insert.test:14
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'INSERT INTO test.t1 ( a, b ) VALUES ( ?, ? )
          ON DUPLICATE KEY UPDATE c = ?, a = ?',
         'INSERT INTO test.t1 ( b, a ) VALUES ( ?, ? )
          ON DUPLICATE KEY UPDATE c = ?, a = 25' ),
       ( 'INSERT INTO test.t1 ( a, b ) SELECT c, d FROM test.t2 WHERE c IN (?, ?)',
         'INSERT INTO test.t1 ( a, b ) VALUES ( ?, ? )' ),
       ( 'REPLACE INTO test.t1 ( a, b ) SELECT c, d FROM test.t2 WHERE c IN (?, ?)',
         'REPLACE INTO test.t1 ( a, b ) VALUES ( ?, ? )' ),
        ('INSERT INTO test.t1 ( a, b ) SELECT c + 2222, 2 FROM test.t2',
         'INSERT /*+ QB_NAME(hi) */ INTO test.t1 ( a, b )
          SELECT c + 2222, 2 FROM test.t2'),
        ('INSERT INTO test.t1(a, c) VALUES(?, ?), (?, ?)',
        'INSERT INTO test.t1(a, b) VALUES(?, ?), (?, ?)'),
        ('REPLACE INTO test.t1(a, c) VALUES(?, ?)',
        'REPLACE INTO test.t1(a, c) VALUES(?, 2)'),
        ('INSERT INTO test.t1 ( a, b ) SELECT ?, ? FROM test.t2',
        'INSERT INTO test.t1 ( a, c ) SELECT ?, ? FROM test.t2');
--#
-- source: suite/query_rewrite_plugins/t/insert.test:36
INSERT INTO test.t1 ( a, b ) VALUES ( 2, 1 )
ON DUPLICATE KEY UPDATE c = 5, a = 5;
--#
-- source: suite/query_rewrite_plugins/t/insert.test:40
INSERT INTO test.t1 ( a, b ) SELECT c, d FROM test.t2 WHERE c IN (11, 31);
--#
-- source: suite/query_rewrite_plugins/t/insert.test:43
INSERT INTO test.t1( a, b ) SELECT c + 2222, 2 FROM test.t2;
--#
-- source: suite/query_rewrite_plugins/t/insert.test:46
REPLACE INTO test.t1 ( a, b ) SELECT c, d FROM test.t2 WHERE c IN (100, 300);
--#
-- source: suite/query_rewrite_plugins/t/insert.test:50
INSERT INTO test.t1(a, c) VALUES(1001, 200), (1000, 2000);
--#
-- source: suite/query_rewrite_plugins/t/insert.test:51
REPLACE INTO test.t1(a, c) VALUES(1002, 200);
--#
-- source: suite/query_rewrite_plugins/t/insert.test:55
INSERT INTO test.t1 ( a, b ) SELECT 22, 3 FROM test.t2;
--#
-- source: suite/query_rewrite_plugins/t/insert.test:58
INSERT INTO test.t1 ( a, b ) SELECT c, d FROM test.t2;
--#
-- source: suite/query_rewrite_plugins/t/joins.test:3
CREATE TABLE t1 ( c1 INTEGER, c2 INTEGER );
--#
-- source: suite/query_rewrite_plugins/t/joins.test:4
CREATE TABLE t2 ( c1 INTEGER, c2 INTEGER );
--#
-- source: suite/query_rewrite_plugins/t/joins.test:5
INSERT INTO t1 VALUES (1, 2), (2, 0), (3, 1), (4, 3), (5, 4), (6, 1), (7, 2);
--#
-- source: suite/query_rewrite_plugins/t/joins.test:6
INSERT INTO t2 VALUES (1, 1), (3, 3), (4, 0), (6, 3), (9, 1), (8, 10);
--#
-- source: suite/query_rewrite_plugins/t/joins.test:12
INSERT INTO query_rewrite.rewrite_rules( pattern, replacement  )
VALUES ( 'SELECT * FROM test.t1 JOIN test.t2 ON ' ||
         '( test.t1.c1 = test.t2.c1 AND test.t1.c2 > ? )',
         'SELECT * FROM test.t1 JOIN test.t2 ON ' ||
         '( test.t1.c1 = test.t2.c1 AND test.t2.c2 > ? )' ),
       ( 'SELECT * FROM ( SELECT * FROM test.t2 WHERE c1=? ) b',
         'SELECT * FROM test.t1 WHERE c1=?' ),
       ( 'SELECT ( SELECT c1 FROM test.t2 WHERE c2=? ) c1',
         'SELECT c1, c2 FROM test.t1 WHERE c2=?' ),
       ( 'SELECT * FROM test.t1 ' ||
         'JOIN ( SELECT * FROM test.t2 WHERE c1 > ? ) a ' ||
         'ON ( test.t1.c1 = test.t2.c1 AND test.t1.c2 <> ? )',
         'SELECT * FROM test.t1 JOIN test.t2 ' ||
         'ON ( test.t1.c1 = test.t2.c1 AND test.t2.c1 > ? AND test.t1.c2 <> ? )'),
       ( 'WITH qn AS ( SELECT c1 FROM test.t2 WHERE c2 = ? ) SELECT c1 FROM qn',
         'SELECT c1, c2+1 FROM test.t1 WHERE c2=?' ),
       ( 'WITH qn AS ( SELECT c1 FROM test.t2 WHERE c2 = ? ) SELECT * FROM qn, qn AS qn1',
         'WITH qn(a,b) AS ( SELECT c1,c2+1 FROM test.t1 WHERE c2 = ? ) SELECT * FROM qn, qn AS qn1'
       );
--#
-- source: suite/query_rewrite_plugins/t/joins.test:36
SELECT * FROM t1 JOIN t2 ON ( t1.c1 = t2.c1 AND t2.c2 > 2 );
--#
-- source: suite/query_rewrite_plugins/t/joins.test:38
SELECT * FROM ( SELECT * FROM test.t2 WHERE c1 = 3 ) b;
--#
-- source: suite/query_rewrite_plugins/t/joins.test:40
SELECT ( SELECT c1 FROM test.t2 WHERE c2 = 1 ) c1;
--#
-- source: suite/query_rewrite_plugins/t/joins.test:42
SELECT *
FROM test.t1 JOIN ( SELECT * FROM test.t2 WHERE c1 > 1 ) a
ON ( test.t1.c1 = test.t2.c1 AND test.t1.c2 <> 3 );
--#
-- source: suite/query_rewrite_plugins/t/joins.test:46
WITH qn AS ( SELECT c1 FROM test.t2 WHERE c2 = 1 ) SELECT c1 FROM qn;
--#
-- source: suite/query_rewrite_plugins/t/joins.test:49
WITH qn AS ( SELECT c1 FROM test.t2 WHERE c2 = 1 ) SELECT * FROM qn, qn AS qn1;
--#
-- source: suite/query_rewrite_plugins/t/logging_general.test:9
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement  )
  VALUES ( 'SELECT"The_original_query"', 'SELECT"The_rewritten_query"');
--#
-- source: suite/query_rewrite_plugins/t/logging_general.test:16
SELECT 'The_original_query';
--#
-- source: suite/query_rewrite_plugins/t/logging_general_raw.test:11
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement  )
VALUES ( 'SELECT"The_original_query"', 'SELECT"The_rewritten_query"' );
--#
-- source: suite/query_rewrite_plugins/t/multiple.test:19
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT "abc"', 'SELECT "Rewritten"' );
--#
-- source: suite/query_rewrite_plugins/t/multiple.test:26
SELECT 'abc';
--#
-- source: suite/query_rewrite_plugins/t/multiple.test:27
SELECT 'ABC';
--#
-- source: suite/query_rewrite_plugins/t/new_rule.test:23
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )

VALUES ( 'SELECT * FROM test.t1 WHERE ( c1 = ? AND TRUE ) OR c2 = ?',
         'SELECT c1 FROM test.t1 WHERE c1 = ?' ),

       ( 'SELECT * FROM test.t2',
         'SELECT * FROM test.t1 JOIN test.t2 ON test.t1.c1 = t2.c1' );
--#
-- source: suite/query_rewrite_plugins/t/new_rule.test:37
SELECT c2 FROM test.t1;
--#
-- source: suite/query_rewrite_plugins/t/new_rule.test:42
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c2 FROM test.t1', 'SELECT * FROM test.t1' );
--#
-- source: suite/query_rewrite_plugins/t/normalized.test:16
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ('SELECT /*+ NO_MRR(t1 idx1) */ * FROM test.t1',
        'SELECT /*+ MRR(t1) */ * FROM test.t1');
--#
-- source: suite/query_rewrite_plugins/t/normalized.test:21
SELECT normalized_pattern FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/optional_columns.test:27
ALTER TABLE query_rewrite.rewrite_rules DROP COLUMN message;
--#
-- source: suite/query_rewrite_plugins/t/optional_columns.test:34
ALTER TABLE query_rewrite.rewrite_rules DROP COLUMN normalized_pattern;
--#
-- source: suite/query_rewrite_plugins/t/performance_schema.test:10
SELECT enabled INTO @original_setting
FROM performance_schema.setup_consumers
WHERE NAME = 'statements_digest';
--#
-- source: suite/query_rewrite_plugins/t/performance_schema.test:20
SELECT 'original';
--#
-- source: suite/query_rewrite_plugins/t/performance_schema.test:24
SELECT sql_text, digest
FROM performance_schema.events_statements_history
WHERE sql_text = "SELECT 'original'";
--#
-- source: suite/query_rewrite_plugins/t/performance_schema.test:32
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT "original"', 'SELECT "rewritten"' );
--#
-- source: suite/query_rewrite_plugins/t/performance_schema.test:43
SELECT sql_text, digest
FROM performance_schema.events_statements_history
WHERE sql_text LIKE 'SELECT %' AND sql_text NOT LIKE '%@@skip_networking%@@skip_name_resolve%' ORDER BY event_id;
--#
-- source: suite/query_rewrite_plugins/t/performance_schema.test:48
UPDATE performance_schema.setup_consumers
SET enabled = @original_setting
WHERE NAME = 'statements_digest';
--#
-- source: suite/query_rewrite_plugins/t/pre_parse_example.test:9
SELECT PLUGIN_NAME, PLUGIN_TYPE
FROM information_schema.plugins
WHERE plugin_name LIKE 'rewrite%';
--#
-- source: suite/query_rewrite_plugins/t/pre_parse_example.test:17
SELECT 'LOWERCASE';
--#
-- source: suite/query_rewrite_plugins/t/pre_parse_example.test:20
SELECT 'LOWERCASE AGAIN';
--#
-- source: suite/query_rewrite_plugins/t/pre_parse_example.test:24
SELECT @c1p1;
--#
-- source: suite/query_rewrite_plugins/t/pre_parse_example.test:25
SELECT @c2p1;
--#
-- source: suite/query_rewrite_plugins/t/pre_parse_example.test:32
SELECT 'UPPERCASE';
--#
-- source: suite/query_rewrite_plugins/t/prepared_statements.test:7
CREATE TABLE t1 ( a INTEGER, b CHAR(1) );
--#
-- source: suite/query_rewrite_plugins/t/prepared_statements.test:8
INSERT INTO t1 VALUES ( 1, 'a' ), ( 2, 'b' ), ( 3, 'c' );
--#
-- source: suite/query_rewrite_plugins/t/prepared_statements.test:12
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT a FROM test.t1 WHERE a = ?',
         'SELECT b FROM test.t1 WHERE a = ?' ),
       ( 'SELECT 1, ?', 'SELECT "rewritten"' );
--#
-- source: suite/query_rewrite_plugins/t/prepared_statements.test:19
SELECT a FROM test.t1 WHERE a = 1;
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:15
INSERT INTO query_rewrite.rewrite_rules ( pattern ) VALUES ( '' );
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:17
INSERT INTO query_rewrite.rewrite_rules ( replacement ) VALUES ( '' );
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:19
INSERT INTO query_rewrite.rewrite_rules ( enabled ) VALUES ( '' );
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:21
INSERT INTO query_rewrite.rewrite_rules ( message ) VALUES ( '' );
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:24
SELECT pattern FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:26
SELECT replacement FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:28
SELECT enabled FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:30
SELECT message FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:33
UPDATE query_rewrite.rewrite_rules SET pattern = '';
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:35
UPDATE query_rewrite.rewrite_rules SET replacement = '';
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:37
UPDATE query_rewrite.rewrite_rules SET enabled = '';
--#
-- source: suite/query_rewrite_plugins/t/privileges.test:39
UPDATE query_rewrite.rewrite_rules SET message = '';
--#
-- source: suite/query_rewrite_plugins/t/recovery.test:9
SELECT plugin_name, plugin_type
FROM information_schema.plugins
WHERE plugin_name = 'Rewriter';
--#
-- source: suite/query_rewrite_plugins/t/recovery.test:13
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT "Rewrite"', 'SELECT "Rewritten"' );
--#
-- source: suite/query_rewrite_plugins/t/recovery.test:19
SELECT 'Rewrite';
--#
-- source: suite/query_rewrite_plugins/t/refresh_thread.test:31
SELECT COUNT(user) FROM information_schema.processlist WHERE user LIKE 'root';
--#
-- source: suite/query_rewrite_plugins/t/rpl_ddl_rewriter.test:36
CREATE TABLE t1(i int) DATA DIRECTORY = '/tmp';
--#
-- source: suite/query_rewrite_plugins/t/rpl_ddl_rewriter.test:37
CREATE TABLE t2(i int) INDEX DIRECTORY = '/tmp';
--#
-- source: suite/query_rewrite_plugins/t/rpl_ddl_rewriter.test:38
CREATE TABLE t3(i int) ENCRYPTION = 'n';
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:47
SELECT PLUGIN_NAME, PLUGIN_TYPE, PLUGIN_VERSION, PLUGIN_TYPE_VERSION
FROM information_schema.plugins
WHERE plugin_name LIKE 'Rewriter';
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:51
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement)
VALUES ('INSERT INTO test.t1 (a,b) VALUES (?, ?)',
        'INSERT INTO test.t1 (b,a) VALUES (?, ?)');
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:77
CREATE TABLE test.t1 ( a INT, b INT , c INT, PRIMARY KEY(a));
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:78
INSERT INTO test.t1 (a, b) VALUES (1, 2);
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:101
INSERT INTO test.t1 (a, b) VALUES (3, 4);
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:127
INSERT INTO test.t1 (a, b) VALUES (5, 6);
--#
-- source: suite/query_rewrite_plugins/t/rpl_skip_rewrite.test:148
INSERT INTO test.t1 (a, b) VALUES (7, 8);
--#
-- source: suite/query_rewrite_plugins/t/rules_table.test:9
CREATE TABLE IF NOT EXISTS query_rewrite.rewrite_rules (
  pattern_database VARCHAR(20),
  enabled ENUM('YES', 'NO') CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL
    DEFAULT 'YES',
  replacement VARCHAR(1000),
  message VARCHAR(100),
  pattern VARCHAR(1000)
);
--#
-- source: suite/query_rewrite_plugins/t/rules_table.test:20
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT "rewrite me"', 'SELECT "rewritten"' );
--#
-- source: suite/query_rewrite_plugins/t/rules_table.test:25
SELECT pattern, pattern_database, replacement, message
FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/rules_table.test:28
SELECT "rewrite me";
--#
-- source: suite/query_rewrite_plugins/t/schema.test:21
CREATE TABLE t1 ( a VARCHAR(23) );
--#
-- source: suite/query_rewrite_plugins/t/schema.test:22
INSERT INTO t1 VALUES ( 'This was not rewritten.' );
--#
-- source: suite/query_rewrite_plugins/t/schema.test:26
INSERT
INTO query_rewrite.rewrite_rules ( pattern, pattern_database, replacement )
VALUES ( 'SELECT * FROM db1.nonexistent_table1', NULL, 'SELECT "Rule #1"' ),
       ( 'SELECT * FROM db2.nonexistent_table2', NULL, 'SELECT "Rule #2"' ),
       ( 'SELECT * FROM nonexistent_table_db1', 'db1', 'SELECT "Rule #3"' ),
       ( 'SELECT * FROM nonexistent_table_db2', 'db2', 'SELECT "Rule #4"' ),
       ( 'SELECT * FROM nonexistent_table',      NULL, 'SELECT "Rule #5"' ),
       ( 'SELECT * FROM test.t1',              'test', 'SELECT "Rule #6"' ),
       ( 'SELECT 1 FROM t1',                   'test', 'SELECT 4 FROM t1' ),
       ( 'SELECT 2 FROM t1',                     NULL, 'SELECT 5 FROM t1' ),
       ( 'SELECT 3 FROM test.t1',                NULL, 'SELECT 6 FROM t1' );
--#
-- source: suite/query_rewrite_plugins/t/schema.test:45
SELECT * FROM db1.nonexistent_table1;
--#
-- source: suite/query_rewrite_plugins/t/schema.test:46
SELECT * FROM db2.nonexistent_table2;
--#
-- source: suite/query_rewrite_plugins/t/schema.test:48
SELECT * FROM nonexistent_table_db1;
--#
-- source: suite/query_rewrite_plugins/t/schema.test:50
SELECT * FROM nonexistent_table_db2;
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:7
INSERT INTO query_rewrite.rewrite_rules (pattern, replacement)
    VALUES ( 'INSERT INTO test.t1 VALUES(?, ?, ?)',
             'INSERT INTO test.t1 VALUES(?, NULL, ?)' );
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:11
INSERT INTO query_rewrite.rewrite_rules (pattern, replacement)
    VALUES ( 'REPLACE INTO test.t1 VALUES(?, ?, ?)',
             'REPLACE INTO test.t1 VALUES(? + 1, ? + 1, ? + 1)' );
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:15
INSERT INTO query_rewrite.rewrite_rules (pattern, replacement)
    VALUES ( 'UPDATE test.t1 SET b = ? WHERE a = ?',
             'UPDATE test.t1 SET b = 123 WHERE a = ?' );
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:19
INSERT INTO query_rewrite.rewrite_rules (pattern, replacement)
    VALUES ( 'DELETE FROM test.t1 WHERE a = ?',
             'DELETE FROM test.t1' );
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:23
INSERT INTO query_rewrite.rewrite_rules (pattern, replacement)
    VALUES ( 'SELECT a, b FROM test.t1',
             'SELECT a, b, c FROM test.t1' );
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:29
CREATE TABLE t1 (a INT, b INT, c INT);
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:40
SELECT a, b FROM test.t1;
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:42
INSERT INTO test.t1 VALUES (2, 2, 2);
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:45
REPLACE INTO test.t1 VALUES (2, 2, 2);
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:48
UPDATE test.t1 SET b = 3 WHERE a = 2;
--#
-- source: suite/query_rewrite_plugins/t/skip_rewrite.test:51
DELETE FROM test.t1 WHERE a = 1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:6
CREATE TABLE t1 ( c1 INTEGER, c2 CHAR(1), c3 CHAR(1) );
--#
-- source: suite/query_rewrite_plugins/t/special.test:8
INSERT INTO t1 VALUES ( 1, 'd', 'a' ),
                      ( 3, 'c', 'b' ),
                      ( 2, 'b', 'c' ),
                      ( 4, 'a', 'a' ),
                      ( 6, 'd', 'b' ),
                      ( 5, 'f', 'c' ),
                      ( 8, 'd', 'a' ),
                      ( 7, 'e', 'b' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:19
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c1, c2 FROM test.t1 ORDER BY 1',
         'SELECT c1, c2 FROM test.t1 ORDER BY 2, 1 DESC' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:26
SELECT c1, c2 FROM test.t1 ORDER BY 1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:29
SELECT c1, c2 FROM test.t1 ORDER BY c1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:31
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c1, c2 FROM test.t1 LIMIT ?',
         'SELECT c1, c2 FROM test.t1 ORDER BY 1 LIMIT 1, ?' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:38
SELECT c1, c2 FROM test.t1 LIMIT 2;
--#
-- source: suite/query_rewrite_plugins/t/special.test:41
SELECT c1, c2 FROM test.t1 LIMIT 4;
--#
-- source: suite/query_rewrite_plugins/t/special.test:44
SELECT c1, c2 FROM test.t1 LIMIT 2, 1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:47
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c1 + ? AS c FROM test.t1',
         'SELECT c1 + ? * 2 AS c FROM test.t1 ORDER BY c' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:54
SELECT c1 + 3 AS c FROM test.t1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:57
SELECT c1 + 20 AS c FROM test.t1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:60
SELECT c1 + 3 * 2 AS c FROM test.t1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:62
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES  (  'SELECT c1 * ? FROM test.t1', 'SELECT c1 + ? FROM test.t1'  );
--#
-- source: suite/query_rewrite_plugins/t/special.test:68
SELECT c1 * 3 FROM test.t1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:71
SELECT c1 + 3 FROM test.t1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:73
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT COUNT( c1 ), c2, c3 FROM test.t1 GROUP BY 2, 3',
         'SELECT SUM( c1 ), c2, c3 FROM test.t1 GROUP BY 2, 3' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:77
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT COUNT( c1 ), c2, c3 FROM test.t1 GROUP BY 3, 2',
         'SELECT SUM( c1 ), c2, c3 FROM test.t1 GROUP BY 3, 2' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:85
SELECT COUNT( c1 ), c2, c3 FROM test.t1 GROUP BY 2, 3;
--#
-- source: suite/query_rewrite_plugins/t/special.test:89
SELECT COUNT( c1 ), c2, c3 FROM test.t1 GROUP BY 3, 2;
--#
-- source: suite/query_rewrite_plugins/t/special.test:93
SELECT COUNT( c1 ), c2, c3 FROM test.t1 GROUP BY c2, c3;
--#
-- source: suite/query_rewrite_plugins/t/special.test:95
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT COUNT(c1) as c, c2, c3 FROM test.t1 GROUP BY 2, 3 HAVING c > ?',
         'SELECT COUNT(c1) as c, c2, c3 FROM test.t1 GROUP BY 2, 3 HAVING c < ?'
         );
--#
-- source: suite/query_rewrite_plugins/t/special.test:100
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT COUNT(c1) as c, c2, c3 FROM test.t1 GROUP BY 3, 2 HAVING c > ?',
         'SELECT COUNT(c1) as c, c2, c3 FROM test.t1 GROUP BY 3, 2 HAVING c < ?'
         );
--#
-- source: suite/query_rewrite_plugins/t/special.test:108
SELECT COUNT( c1 ) as c, c2, c3 FROM test.t1 GROUP BY 2, 3 HAVING c > 2;
--#
-- source: suite/query_rewrite_plugins/t/special.test:111
SELECT COUNT( c1 ) as c, c2, c3 FROM test.t1 GROUP BY 3, 2 HAVING c > 3;
--#
-- source: suite/query_rewrite_plugins/t/special.test:114
CREATE TABLE t2 ( c1 INTEGER, c2 CHAR ( 1 ), c3 CHAR ( 1 ) );
--#
-- source: suite/query_rewrite_plugins/t/special.test:116
INSERT INTO t2 VALUES ( 1, 'd', 'a' ),
                      ( 2, 'b', 'c' ),
                      ( 6, 'd', 'b' ),
                      ( 5, 'f', 'c' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:121
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c.c1, c.c2 FROM test.t1 AS c JOIN test.t2 AS d ON(c.c1=d.c1)WHERE c.c1=1',
         'SELECT c.c1, c.c2 FROM test.t1 AS c JOIN test.t2 AS d ON ( c.c1=d.c1 )' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:127
SELECT c.c1, c.c2 FROM test.t1 AS c JOIN test.t2 AS d ON ( c.c1=d.c1 ) WHERE c.c1=1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:129
SELECT c.c1, c.c2 FROM test.t1 AS d JOIN test.t2 AS c ON ( c.c1=d.c1 ) WHERE c.c1=1;
--#
-- source: suite/query_rewrite_plugins/t/special.test:132
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c.c1 FROM ( SELECT c1 FROM test.t1 WHERE c1=? ) c',
         'SELECT c1 FROM test.t1 WHERE c1=?' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:138
SELECT c.c1 FROM ( SELECT c1 FROM test.t1 WHERE c1=3 ) c;
--#
-- source: suite/query_rewrite_plugins/t/special.test:141
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c1,c2,c3 FROM test.t1 WHERE c1=? ' ||
         'UNION ' ||
         'SELECT c1 FROM test.t1 WHERE c1=? ORDER BY 2',
         'SELECT c1,c2, c3 FROM test.t1 WHERE c1 IN ( ?,? ) ORDER BY 2' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:150
SELECT c1, c2, c3 FROM test.t1 WHERE c1 = 1
UNION
SELECT c1 FROM test.t1 WHERE c1 = 2 ORDER BY 2;
--#
-- source: suite/query_rewrite_plugins/t/special.test:155
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT c1, c2 FROM test.t1 WHERE c1 IN ' ||
         '( ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ? )',

         'SELECT c1, c2 FROM test.t1 WHERE c1 NOT IN ' ||
         '( ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ? )' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:164
SELECT c1, c2
FROM test.t1
WHERE c1 IN ( 1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 12, 13, 14 );
--#
-- source: suite/query_rewrite_plugins/t/special.test:168
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT test.t1.c1,  ( SELECT c1 FROM test.t2 WHERE c1=? ) t'
         ' FROM test.t1, '
         '      ( SELECT * FROM ( SELECT * FROM test.t2 WHERE c1=? ) tb ) tc'
         ' WHERE test.t1.c2=tc.c2 AND tc.c1 < ?',
          'SELECT test.t1.c1, test.t2.c1, test.t2.c2, test.t1.c2'
          ' FROM test.t1 JOIN test.t2 ON ( test.t1.c1=t2.c1 AND test.t2.c1 IN ( ?, ? ) )'
          ' WHERE test.t1.c1 > ?' );
--#
-- source: suite/query_rewrite_plugins/t/special.test:179
SELECT test.t1.c1,  ( SELECT c1 FROM test.t2 WHERE c1=2 ) t
FROM test.t1,
      ( SELECT * FROM ( SELECT * FROM test.t2 WHERE c1=1 ) tb ) tc
WHERE test.t1.c2=tc.c2 AND tc.c1 < 0;
--#
-- source: suite/query_rewrite_plugins/t/stored_procedures.test:12
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT ?, ?, ?', 'SELECT ?, ?' );
--#
-- source: suite/query_rewrite_plugins/t/stored_procedures.test:17
SELECT 1, 2, 3;
--#
-- source: suite/query_rewrite_plugins/t/stored_procedures.test:21
CREATE PROCEDURE p1() SELECT 1, 2, 3//

CREATE PROCEDURE p2()
BEGIN
  SELECT 1, 2, 3;
  SELECT 4, 5, 6;
END//

DELIMITER ;//

CALL p1();
CALL p2();

DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP TABLE t1;
--source suite/query_rewrite_plugins/include/uninstall_rewriter.inc
--#
-- source: suite/query_rewrite_plugins/t/transactions.test:15
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT "Rewrite me conn 1"', 'SELECT "Rewritten conn 1 rule 1"' );
--#
-- source: suite/query_rewrite_plugins/t/transactions.test:24
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT "Rewrite me conn 2"', 'SELECT "Rewritten conn 2 rule 1"' );
--#
-- source: suite/query_rewrite_plugins/t/transactions.test:30
SELECT "Rewrite me conn 1";
--#
-- source: suite/query_rewrite_plugins/t/transactions.test:31
SELECT "Rewrite me conn 2";
--#
-- source: suite/query_rewrite_plugins/t/transactions.test:47
SELECT xxx(pattern) FROM query_rewrite.rewrite_rules;
--#
-- source: suite/query_rewrite_plugins/t/transactions.test:61
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT "Rewrite me"', 'SELECT "Rewritten w/rule 1"' );
--#
-- source: suite/query_rewrite_plugins/t/transactions.test:65
SELECT 'Rewrite me';
--#
-- source: suite/query_rewrite_plugins/t/transactions.test:147
INSERT INTO query_rewrite.rewrite_rules (pattern, replacement)
        VALUES('SELECT ?', 'SELECT ? + 1');
--#
-- source: suite/query_rewrite_plugins/t/type.test:7
CREATE TABLE t1 ( c1 INT, c2 DECIMAL(2,1), c3 FLOAT, c4 CHAR(4) );
--#
-- source: suite/query_rewrite_plugins/t/type.test:9
INSERT INTO t1 VALUES ( 2, 2.1, -32032.6809e+10, 0x63617474 ),
                      ( 3, 3.5, -56.58, 'abcd' ),
                      ( x'ffff', 2.2, 59e-5, 'aaaa' );
--#
-- source: suite/query_rewrite_plugins/t/type.test:16
INSERT INTO query_rewrite.rewrite_rules( pattern, replacement )
VALUES ( 'SELECT * FROM test.t1 WHERE c1 = ?',
         'SELECT c1 FROM test.t1 WHERE c1 = ?' ),
       ( 'SELECT * FROM test.t1 WHERE c2 = ?',
         'SELECT c2 FROM test.t1 WHERE c2 = ?' ),
       ( 'SELECT * FROM test.t1 WHERE c3 = ?',
         'SELECT c3 FROM test.t1 WHERE c3 = ?' ),
       ( 'SELECT * FROM test.t1 WHERE c4 <> ? AND c1 = ?',
         'SELECT c4 FROM test.t1 WHERE c4 <> ? AND c1 = ?' ),
       ( 'SELECT * FROM test.t1 WHERE c4 = ?',
         'SELECT c4 FROM test.t1 WHERE c4 = ?' );
--#
-- source: suite/query_rewrite_plugins/t/type.test:30
SELECT * FROM test.t1 WHERE c1 = x'02';
--#
-- source: suite/query_rewrite_plugins/t/type.test:32
SELECT * FROM test.t1 WHERE c1 = 65535;
--#
-- source: suite/query_rewrite_plugins/t/type.test:34
SELECT * FROM test.t1 WHERE c2 = 2.1;
--#
-- source: suite/query_rewrite_plugins/t/type.test:36
SELECT * FROM test.t1 WHERE c3 < 1e-1;
--#
-- source: suite/query_rewrite_plugins/t/type.test:38
SELECT * FROM test.t1 WHERE c4 = 'catt';
--#
-- source: suite/query_rewrite_plugins/t/type.test:40
SELECT * FROM test.t1 WHERE c4 = 0x41414141;
--#
-- source: suite/query_rewrite_plugins/t/type.test:43
SELECT * FROM test.t1 WHERE c4 = 'cattnfwefhewfewfewhufewfwefw';
--#
-- source: suite/query_rewrite_plugins/t/type.test:45
SELECT * FROM test.t1
WHERE c4 <> 'defreeghhgiregrhghurehgiurheiugirehiugreihgiurhrrrrrrrrrreewvew'
AND c1 = 2;
--#
-- source: suite/query_rewrite_plugins/t/update.test:7
CREATE TABLE t1 (a INT NOT NULL, b int, PRIMARY KEY (a));
--#
-- source: suite/query_rewrite_plugins/t/update.test:9
INSERT INTO t1 VALUES (1, 10), (2, 20), (3, 30);
--#
-- source: suite/query_rewrite_plugins/t/update.test:14
INSERT INTO query_rewrite.rewrite_rules ( pattern, pattern_database, replacement )
VALUES ( 'UPDATE test.t1 SET a = ? WHERE b = ? ORDER BY 3 LIMIT ?', 'test',
         'UPDATE test.t1 SET b = ? WHERE b = ? ORDER BY a LIMIT 4'),
       ( 'UPDATE test.t1, test.t2 SET t1.a = ?, t2.a = ? WHERE t1.b = ?', 'test',
         'UPDATE test.t1, test.t2 SET t1.a = ?, t1.b = ? WHERE t1.a = ?' ),
       ('UPDATE t1 LEFT JOIN t2 ON t1.a = ? SET t1.b = 20 WHERE t1.b > 25', 'test',
        'UPDATE t1 LEFT JOIN t2 ON t2.a = ? SET t1.b = 20 WHERE t1.b > 25') ;
--#
-- source: suite/query_rewrite_plugins/t/update.test:27
UPDATE test.t1 SET a = 0 WHERE b = 2 ORDER BY 3 LIMIT 2;
--#
-- source: suite/query_rewrite_plugins/t/update.test:30
UPDATE test.t1 SET a = 0 WHERE b = 2 ORDER BY a LIMIT 2;
--#
-- source: suite/query_rewrite_plugins/t/update.test:35
UPDATE test.t1, test.t2 SET t1.a = 2, t2.a = 25 WHERE t1.b = 21;
--#
-- source: suite/query_rewrite_plugins/t/update.test:40
UPDATE t1 LEFT JOIN t2 ON t1.a = 25 SET t1.b = 20 WHERE t1.b > 25;
--#
-- source: suite/query_rewrite_plugins/t/verbose.test:14
SELECT @@log_error_verbosity;
--#
-- source: suite/query_rewrite_plugins/t/verbose.test:16
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SELECT 1', 'SELECT "rewritten"' );
--#
-- source: suite/query_rewrite_plugins/t/verbose.test:21
UPDATE performance_schema.setup_consumers
SET enabled = 'YES'
WHERE NAME = 'events_statements_history';
--#
-- source: suite/query_rewrite_plugins/t/verbose.test:28
SELECT 'nonrewritten';
--#
-- source: suite/query_rewrite_plugins/t/verbose.test:33
SELECT search_error_log( '[Note]', "%Plugin Rewriter reported: " ||
                         "'Statement \"SELECT 'nonrewritten'\"%" ) INTO @line;
--#
-- source: suite/query_rewrite_plugins/t/verbose.test:35
SELECT @line;
--#
-- source: suite/query_rewrite_plugins/t/verbose.test:37
SELECT digest INTO @pfs_digest
FROM performance_schema.events_statements_history_long
WHERE sql_text = "SELECT 'nonrewritten'"
LIMIT 1;
--#
-- source: suite/query_rewrite_plugins/t/verbose.test:43
SELECT substring_index(substring_index(@line, 'digest "', -1), '"', 1)
INTO @log_digest;
--#
-- source: suite/query_rewrite_plugins/t/verbose.test:46
SELECT @pfs_digest = @log_digest AS digest_is_correct;
--#
-- source: suite/query_rewrite_plugins/t/warnings.test:12
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'LOAD DATA INFILE "tab1.data" INTO TABLE test.t1',
         'LOAD DATA INFILE "tab2.data" INTO TABLE test.t1' ),
       ( 'DO CONCAT("a", "b")', 'DO CONCAT("c", "d")' );
--#
-- source: suite/query_rewrite_plugins/t/warnings.test:21
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SHOW WARNINGS', 'SHOW /* I rewrote it */ WARNINGS' );
--#
-- source: suite/query_rewrite_plugins/t/warnings.test:31
SELECT @p1;
--#
-- source: suite/query_rewrite_plugins/t/warnings.test:32
SELECT @p2;
--#
-- source: suite/query_rewrite_plugins/t/warnings.test:36
SHOW WARNINGS and give me a parse error, please;
--#
-- source: suite/query_rewrite_plugins/t/warnings.test:44
INSERT INTO query_rewrite.rewrite_rules ( pattern, replacement )
VALUES ( 'SHOW WARNINGS', 'SELECT "used to be SHOW WARNINGS"' ),
       ( 'SELECT 1', 'SHOW WARNINGS' );
--#
-- source: suite/router/t/authentication_db_account.test:64
-a basic_json
  --path /svc/authentication/login
  --expected-status Unauthorized
  -u account1 -p pwd1;
--#
-- source: suite/router/t/authentication_db_account.test:73
-a basic_json
  --path /svc/authentication/login
  --expected-status Unauthorized
  -u account2 -p pwd2;
--#
-- source: suite/router/t/authentication_invalidate_user.test:38
insert into mysql_rest_service_metadata.mrs_user(id, auth_app_id, name,
vendor_user_id, login_permitted)
values (0x11EFD1DC9D62CD2E89FABBBF8E89057E,
(select id from mysql_rest_service_metadata.auth_app limit 1),
"user_valid", "user_valid@%", 1);
--#
-- source: suite/router/t/authentication_invalidate_user.test:44
insert into mysql_rest_service_metadata.mrs_user_has_role(user_id, role_id)
values (0x11EFD1DC9D62CD2E89FABBBF8E89057E, 0x31000000000000000000000000000000);
--#
-- source: suite/router/t/authentication_invalidate_user.test:62
update mysql_rest_service_metadata.mrs_user set login_permitted = 0 where id = 0x11EFD1DC9D62CD2E89FABBBF8E89057E;
--#
-- source: suite/router/t/authentication_invalidate_user.test:80
update mysql_rest_service_metadata.mrs_user set login_permitted = 1 where id = 0x11EFD1DC9D62CD2E89FABBBF8E89057E;
--#
-- source: suite/router/t/authentication_invalidate_user.test:98
delete from mysql_rest_service_metadata.mrs_user where id = 0x11EFD1DC9D62CD2E89FABBBF8E89057E;
--#
-- source: suite/router/t/authentication_invalidate_user_jwt.test:59
delete from mysql_rest_service_metadata.mrs_user;
--#
-- source: suite/router/t/authentication_limit_host.test:64
UPDATE  `mysql_rest_service_metadata`.`config` SET data=
  '{"authentication":{"throttling":{"perHost":{"maximumAttemptsPerMinute":1}}}}';
--#
-- source: suite/router/t/authentication_limit_host.test:108
UPDATE  `mysql_rest_service_metadata`.`config` SET data=
  '{"authentication":{"throttling":{"perHost":{"maximumAttemptsPerMinute":2},"blockWhenAttemptsExceededInSeconds":2}}}';
--#
-- source: suite/router/t/authentication_limit_host.test:138
UPDATE  `mysql_rest_service_metadata`.`config` SET data=
  '{"authentication":{"throttling":{"perHost":{"minimumTimeBetweenRequestsInMs":1000}}}}';
--#
-- source: suite/router/t/authentication_limit_users.test:57
UPDATE  `mysql_rest_service_metadata`.`config` SET data=
  '{"authentication":{"throttling":{"perAccount":{"maximumAttemptsPerMinute":1}}}}';
--#
-- source: suite/router/t/authentication_limit_users.test:120
UPDATE  `mysql_rest_service_metadata`.`config` SET data=
  '{"authentication":{"throttling":{"perAccount":{"maximumAttemptsPerMinute":2},"blockWhenAttemptsExceededInSeconds":2}}}';
--#
-- source: suite/router/t/authentication_limit_users.test:161
UPDATE  `mysql_rest_service_metadata`.`config` SET data=
  '{"authentication":{"throttling":{"perAccount":{"minimumTimeBetweenRequestsInMs":1000}}}}';
--#
-- source: suite/router/t/authentication_mysql_accounts.test:93
-a BASIC
  --path /svc/authentication/login
  --expected-status Unauthorized
  -u user_no_login -p pwd;
--#
-- source: suite/router/t/authentication_mysql_accounts.test:99
-a BASIC
  --path /svc/authentication/login
  --expected-status Unauthorized
  -u user_wrong_host -p pwd;
--#
-- source: suite/router/t/authentication_mysql_accounts.test:105
-a BASIC
  --path /svc/authentication/login
  --expected-status Unauthorized
  -u user_locked -p pwd;
--#
-- source: suite/router/t/authentication_mysql_accounts.test:114
-a BASIC
  --path /svc/authentication/login
  --expected-status Unauthorized
  -u user_valid
  -p invalid_password;
--#
-- source: suite/router/t/authentication_mysql_accounts.test:124
-a BASIC
  --path /svc/authentication/login
  --expected-status Unauthorized
  -u user_valid_empty_pass;
--#
-- source: suite/router/t/authentication_mysql_cookie.test:250
-a BASIC
  --expected-status Unauthorized
  --path /svc_local/authentication/login?onCompletionRedirect=
  -u mrsuser -p S3kre7;
--#
-- source: suite/router/t/authentication_mysql_cookie.test:259
-a BASIC
  --expected-status Unauthorized
  --path /svc_local/authentication/login?onCompletionRedirect=/remote/index.html
  -u mrsuser -p S3kre7;
--#
-- source: suite/router/t/authentication_mysql_cookie.test:268
-a BASIC
  --expected-status Unauthorized
  --path /svc_bad/authentication/login?onCompletionRedirect=/something/here/file.txt
  -u mrsuser -p S3kre7;
--#
-- source: suite/router/t/authentication_mysql_cookie.test:277
-a BASIC
  --expected-status Unauthorized
  --path /svc_aaa/authentication/login?onCompletionRedirect=aaa!
  -u mrsuser -p S3kre7;
--#
-- source: suite/router/t/authentication_mysql_cookie.test:286
-a BASIC
  --path /svc_local/authentication/login?onCompletionRedirect=/local/something/1
  -u mrsuser -p S3kre7;
--#
-- source: suite/router/t/authentication_session.test:28
UPDATE mysql_rest_service_metadata.config SET data='{"session": {"expiration": 3, "inactivity": 1}}';
--#
-- source: suite/router/t/authentication_url_host.test:49
create table host_tests.table1(id int unsigned NOT NULL AUTO_INCREMENT, value VARCHAR(30), PRIMARY KEY (id));
--#
-- source: suite/router/t/authentication_url_host.test:50
create table host_tests.table2(id int unsigned NOT NULL AUTO_INCREMENT, value VARCHAR(30), PRIMARY KEY (id));
--#
-- source: suite/router/t/authentication_url_host.test:51
create table host_tests.table3(id int unsigned NOT NULL AUTO_INCREMENT, value VARCHAR(30), PRIMARY KEY (id));
--#
-- source: suite/router/t/authentication_url_host.test:52
insert into host_tests.table1 values(1, "TABLE1");
--#
-- source: suite/router/t/authentication_url_host.test:53
insert into host_tests.table2 values(2, "TABLE2");
--#
-- source: suite/router/t/authentication_url_host.test:54
insert into host_tests.table3 values(3, "TABLE3");
--#
-- source: suite/router/t/authentication_url_host.test:183
UPDATE `mysql_rest_service_metadata`.`db_schema` SET requires_auth=1;
--#
-- source: suite/router/t/authentication_url_host.test:295
INSERT INTO `mysql_rest_service_metadata`.`service_has_auth_app`(service_id,auth_app_id) VALUES(@service_id4, @auth_app_mysql);
--#
-- source: suite/router/t/bootstrap_mrs_conf_set_option.test:16
/ Bootstrapping MySQL Router.* instance at '.*'.*/ Bootstrapping MySQL Router instance at 'DIRECTORY'/
   /Creating configuration .*mysqlrouter.conf/Creating configuration ...\/mysqlrouter.conf/
   /.*mysqlrouter.* -c .*mysqlrouter.conf/$ mysqlrouter -c ...\/mysqlrouter.conf/
   /Adjusting configuration file .*mysqlrouter.conf/Adjusting configuration file ...\/mysqlrouter.conf/
   /- Adjusting permissions of generated files\n//
   ;
--#
-- source: suite/router/t/bootstrap_mrs_conf_set_option.test:35
/mysql_user=mysql_router_mrs1_.*/mysql_user=mysql_router_mrs1_RANDOM/
                /user=mysql_router1_.*/user=mysql_router1_RANDOM/
                /plugin_folder=.*/plugin_folder=ROUTER_PLUGIN_DIRECTORY/
                /destinations=.*/destinations=ADDR:PORT/ ;
--#
-- source: suite/router/t/bootstrap_mrs_developer.test:35
select JSON_EXTRACT(attributes, "$.developer") as developer from mysql_rest_service_metadata.router;
--#
-- source: suite/router/t/bootstrap_mrs_no_permissions.test:10
/ Bootstrapping MySQL Router.* instance at '.*'.*/ Bootstrapping MySQL Router instance at 'DIRECTORY'/
   /Creating configuration .*mysqlrouter.conf/Creating configuration ...\/mysqlrouter.conf/
   /.*mysqlrouter.* -c .*mysqlrouter.conf/$ mysqlrouter -c ...\/mysqlrouter.conf/
   /.*Adjusting permissions of generated files.*\n//
   ;
--#
-- source: suite/router/t/bootstrap_mrs_no_schema.test:17
/ Bootstrapping MySQL Router.* instance at \'.*/ Bootstrapping MySQL Router instance at 'DIRECTORY'/
   /Creating configuration .*mysqlrouter.conf/Creating configuration ...\/mysqlrouter.conf/
   /.*mysqlrouter.* -c .*mysqlrouter.conf/$ mysqlrouter -c ...\/mysqlrouter.conf/
   /\(mysql_router1_[^)]+\)/(mysql_router1_RANDOM)/
   / Using existing certificates from the '.*' directory/Using existing certificates from the 'TEMP_DIRECTORY' directory/
   /Reconfiguring MySQL Router.* instance at \'.*\'/Reconfiguring MySQL Router instance at 'DIRECTORY'/
   /.*Adjusting permissions of generated files.*\n//
   ;

--error 1,2,256

exec $MYSQLROUTER_BOOTSTRAP
   --conf-set-option=DEFAULT.plugin_folder=$ROUTER_PLUGIN_DIRECTORY
   -B mrs_bootstrap_user:pass@127.0.0.1:$MASTER_MYPORT
   --directory $MYSQL_TMP_DIR/bootstrap_folder/
   --mrs --mrs-global-secret something_important 2>&1;

# Make sure the user(s) autocreated by the boorstrap were deleted
--assert(`SELECT count(*)=0 from mysql.user WHERE user like "mysql_router1_%"`)
--assert(`SELECT count(*)=0 from mysql.user WHERE user like "mysql_router_mrs1_%"`)

# NOTE: we do not remove `bootstrap_folder` in the cleanup as it should be
# cleaned up by the failed bootstrap. The MTR will check that.

# Cleanup
DROP USER 'mrs_bootstrap_user'@'%';
--source ../include/innodb_cluster/cleanup.inc
--source include/rpl/sync.inc
--source include/group_replication_end.inc
--#
-- source: suite/router/t/configuration_invalid.test:33
UPDATE mysql_rest_service_metadata.config SET `data` = '{
       "responseCache": {
         "maxCacheSize": "xyz"
       }
     }';
--#
-- source: suite/router/t/configuration_invalid.test:50
UPDATE mysql_rest_service_metadata.config SET `data` = '{
       "fileCache": {
         "maxCacheSize": "xyz"
       }
     }';
--#
-- source: suite/router/t/configuration_invalid.test:67
UPDATE mysql_rest_service_metadata.config SET `data` = '{
       "session": {
         "expiration": "xyz"
       }
     }';
--#
-- source: suite/router/t/configuration_invalid.test:84
UPDATE mysql_rest_service_metadata.config SET `data` = '{
       "session": {
         "inactivity": "xyz"
       }
     }';
--#
-- source: suite/router/t/configuration_invalid.test:101
UPDATE mysql_rest_service_metadata.config SET `data` = '{
       "jwt": {
         "expiration": "xyz"
       }
     }';
--#
-- source: suite/router/t/configuration_invalid.test:119
UPDATE mysql_rest_service_metadata.config SET `data` = '{
       "session": {
         "expiration": 100000000000
        }
     }';
--#
-- source: suite/router/t/configuration_invalid.test:136
UPDATE mysql_rest_service_metadata.config SET `data` = '{
       "session": {
         "inactivity": 100000000000
       }
     }';
--#
-- source: suite/router/t/configuration_invalid.test:153
UPDATE mysql_rest_service_metadata.config SET `data` = '{
       "jwt": {
         "expiration": 100000000000
       }
     }';
--#
-- source: suite/router/t/content_files_directory_index.test:36
UPDATE  `mysql_rest_service_metadata`.`config` SET data='{"directoryIndexDirective":["second.html"]}';
--#
-- source: suite/router/t/destination_offline.test:14
create table test_schema.tab(id int unsigned NOT NULL AUTO_INCREMENT, value VARCHAR(30), PRIMARY KEY (id));
--#
-- source: suite/router/t/destination_offline.test:15
insert into test_schema.tab values(1, "Andresh");
--#
-- source: suite/router/t/document_etags.test:54
update `mysql_rest_service_metadata`.`object_field` set no_check = 1 where name = "cvarchar";
--#
-- source: suite/router/t/document_etags.test:64
update basic_schema.table3 set cvarchar = "new_value" where id = 1;
--#
-- source: suite/router/t/document_etags.test:73
update basic_schema.table3 set cdouble = 12.12 where id = 1;
--#
-- source: suite/router/t/field_filters.test:22
UPDATE `mysql_rest_service_metadata`.`object_field` SET enabled=(name="id" or name="cenum" or name="ctext");
--#
-- source: suite/router/t/function_media.test:153
-t POST
  --expected-status BadRequest;
--#
-- source: suite/router/t/function_media.test:217
-t PUT --payload '{}';
--#
-- source: suite/router/t/json_view.test:14
create table sakila.not_auto_inc (
  id int primary key,
  data text
);
--#
-- source: suite/router/t/json_view.test:19
create table sakila.compound (
  id1 int,
  id2 int,
  data text,
  primary key(id1, id2)
);
--#
-- source: suite/router/t/json_view.test:25
insert into sakila.compound values (1,1,'one'), (1,2,'two'), (3,1,'three');
--#
-- source: suite/router/t/json_view.test:416
insert into sakila.country (country_id, country) values (2222, 'New Country');
--#
-- source: suite/router/t/json_view.test:417
insert into sakila.city (city_id, city, country_id) values (3000, 'Capital City', 2222), (3001, 'Just a City', 2222), (3002, 'Another City', 2222), (3003, 'Deleted City', 2222);
--#
-- source: suite/router/t/json_view.test:460
insert into sakila.not_auto_inc values (10, ''), (11, ''), (12, ''), (13, ''), (14, ''), (15, '');
--#
-- source: suite/router/t/metadata_schema_version_compat.test:55
that minor and patch version is higher than expected;
--#
-- source: suite/router/t/metadata_upgrade.test:39
DROP view `mysql_rest_service_metadata`.`schema_version`;
--#
-- source: suite/router/t/metadata_upgrade.test:80
select major from `mysql_rest_service_metadata`.`msm_schema_version`;
--#
-- source: suite/router/t/mrs_metadata_logger.test:80
UPDATE mysql_rest_service_metadata.config SET data =
        JSON_SET(IFNULL(data, "{}"), "$.mrsMetadataLogger",
                        JSON_OBJECT("logLevel", "INFO", "flushInterval", 1, "bufferSize", "inv"));
--#
-- source: suite/router/t/mrs_metadata_logger.test:102
UPDATE mysql_rest_service_metadata.config SET data =
    JSON_SET(IFNULL(data, "{}"),
                    "$.mrsMetadataLogger", JSON_OBJECT("logLevel", "INVALID",
                                                       "flushInterval", 1));
--#
-- source: suite/router/t/mrs_metadata_logger.test:114
UPDATE mysql_rest_service_metadata.config SET data =
    JSON_SET(IFNULL(data, "{}"),
                    "$.mrsMetadataLogger", JSON_OBJECT("logLevel", "INFO",
                                                       "flushInterval", "inv",
                                                       "bufferSize", 1));
--#
-- source: suite/router/t/mrs_metadata_logger.test:127
UPDATE mysql_rest_service_metadata.config SET data =
    JSON_SET(IFNULL(data, "{}"),
                    "$.mrsMetadataLogger", JSON_OBJECT("logLevel", "INFO",
                                                       "flushInterval", 0,
                                                       "bufferSize", 1));
--#
-- source: suite/router/t/mrs_metadata_logger.test:140
UPDATE mysql_rest_service_metadata.config SET data =
    JSON_SET(IFNULL(data, "{}"),
                    "$.mrsMetadataLogger", JSON_OBJECT("logLevel", "INFO",
                                                       "flushInterval", 86401,
                                                       "bufferSize", 1));
--#
-- source: suite/router/t/mrs_metadata_logger.test:153
UPDATE mysql_rest_service_metadata.config SET data =
    JSON_SET(IFNULL(data, "{}"),
                    "$.mrsMetadataLogger", JSON_OBJECT("logLevel", "INFO",
                                                       "flushInterval", "1",
                                                       "bufferSize", "inv"));
--#
-- source: suite/router/t/mrs_metadata_logger.test:166
UPDATE mysql_rest_service_metadata.config SET data =
    JSON_SET(IFNULL(data, "{}"),
                    "$.mrsMetadataLogger", JSON_OBJECT("logLevel", "INFO",
                                                       "flushInterval", 1,
                                                       "bufferSize", 0));
--#
-- source: suite/router/t/mrs_metadata_logger.test:179
UPDATE mysql_rest_service_metadata.config SET data =
    JSON_SET(IFNULL(data, "{}"),
                    "$.mrsMetadataLogger", JSON_OBJECT("logLevel", "INFO",
                                                       "flushInterval", 1,
                                                       "bufferSize", 10001));
--#
-- source: suite/router/t/mrs_metadata_logger.test:194
UPDATE mysql_rest_service_metadata.config SET data =
    JSON_SET(IFNULL(data, "{}"),
                    "$.mrsMetadataLogger", JSON_OBJECT("logLevel", "DEBUG",
                                                       "flushInterval", 1,
                                                       "bufferSize", 1));
--#
-- source: suite/router/t/mrs_schema_monitor.test:32
DELETE from mysql_rest_service_metadata.router where id = 1;
--#
-- source: suite/router/t/mrs_schema_monitor.test:35
SELECT id from mysql_rest_service_metadata.router where id = 1;
--#
-- source: suite/router/t/mrs_schema_monitor.test:42
DROP view `mysql_rest_service_metadata`.`msm_schema_version`;
--#
-- source: suite/router/t/mrs_schema_monitor.test:62
update `mysql_rest_service_metadata`.`config` set service_enabled = 0;
--#
-- source: suite/router/t/mrs_schema_monitor.test:64
update `mysql_rest_service_metadata`.`config` set service_enabled = 1;
--#
-- source: suite/router/t/mrs_schema_monitor.test:88
delete from `mysql_rest_service_metadata`.`audit_log`;
--#
-- source: suite/router/t/openapi_authentication_db_object.test:145
-t GET
  --path /svc/different_types/open-api-catalog/all_types
  --expected-status 401;
--#
-- source: suite/router/t/openapi_authentication_db_object.test:163
"type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/different_types/all_types"]}}
  }
}';
--let $mrs_client_arg_exclude_json_pointer=/components/schemas/basic_schema_table2/properties/date/example,/components/schemas/pk_types_schema_t_timestamp/properties/id/example,/components/schemas/basic_schema_view1/properties/date/example,/components/schemas/basic_schema_table3/properties/cdatetime/example,/components/schemas/basic_schema_table3/properties/ctimestamp/example
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # II.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session.dat;

--let $mrs_client_arg_path='/svc/different_types/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/different_types/all_types"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # II.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session.dat;

exec $MRS_CLIENT_ARGS
  -t GET
  --path /svc/different_types/open-api-catalog/all_types
  --expected-status 401;


--echo
--echo #
--echo # III.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
# Explicity checking if "all_types" DB Object exists in OpenAPI description
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types/all_types"]}
  }
}';
--let $mrs_client_arg_exclude_json_pointer=/components/schemas/basic_schema_table2/properties/date/example,/components/schemas/basic_schema_table3/properties/cdatetime/example,/components/schemas/basic_schema_table3/properties/ctimestamp/example,/components/schemas/pk_types_schema_t_timestamp/properties/id/example,/components/schemas/basic_schema_view1/properties/date/example
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/different_types/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
# Explicity checking if "all_types" DB Object exists in OpenAPI description
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types/all_types"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/different_types/open-api-catalog/all_types'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
# Explicity checking if "all_types" DB Object exists in OpenAPI description
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types/all_types"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
# Explicity checking if "all_types" DB Object exists in OpenAPI description
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types/all_types"]}
  }
}';
--let $mrs_client_arg_exclude_json_pointer=/components/schemas/basic_schema_table2/properties/date/example,/components/schemas/basic_schema_table3/properties/cdatetime/example,/components/schemas/basic_schema_table3/properties/ctimestamp/example,/components/schemas/pk_types_schema_t_timestamp/properties/id/example,/components/schemas/basic_schema_view1/properties/date/example
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/different_types/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
# Explicity checking if "all_types" DB Object exists in OpenAPI description
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types/all_types"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/different_types/open-api-catalog/all_types'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
# Explicity checking if "all_types" DB Object exists in OpenAPI description
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types/all_types"]}
  }
}';
--source ../include/mrs/mrs_client.inc


# Cleanup
remove_file $MYSQL_TMP_DIR/user_session.dat;
remove_file $MYSQL_TMP_DIR/user_session2.dat;
remove_file $MYSQL_TMP_DIR/user_session3.dat;
drop user user1@'%';
drop user user2@'%';
drop user user3@'%';
--source ../include/mrs/cleanup.inc
--#
-- source: suite/router/t/openapi_authentication_db_schema.test:120
"type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/different_types_as_pk/t_decimal"]}}
  }
}';
--let $mrs_client_arg_exclude_json_pointer=/components/schemas/basic_schema_table2/properties/date/example,/components/schemas/basic_schema_table3/properties/ctimestamp/example,components/schemas/basic_schema_table3/properties/cdatetime/example,/components/schemas/basic_schema_view1/properties/date/example
--source ../include/mrs/mrs_client.inc

--echo
--echo #
--echo # I.2
exec $MRS_CLIENT_ARGS
  -t GET
  --path /svc/different_types_as_pk/open-api-catalog/
  --expected-status 401;

--echo
--echo #
--echo # I.3
exec $MRS_CLIENT_ARGS
  -t GET
  --path /svc/different_types_as_pk/open-api-catalog/t_decimal
  --expected-status 401;

--echo
--echo #
--echo # II.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/different_types_as_pk/t_decimal"]}}
  }
}';
--let $mrs_client_arg_exclude_json_pointer=/components/schemas/basic_schema_table2/properties/date/example,/components/schemas/basic_schema_table3/properties/ctimestamp/example,components/schemas/basic_schema_table3/properties/cdatetime/example,/components/schemas/basic_schema_view1/properties/date/example
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # II.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session.dat;

exec $MRS_CLIENT_ARGS
  -t GET
  --path /svc/different_types_as_pk/open-api-catalog/
  --expected-status 401;


--echo
--echo #
--echo # II.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session.dat;

exec $MRS_CLIENT_ARGS
  -t GET
  --path /svc/different_types_as_pk/open-api-catalog/
  --expected-status 401;


--echo
--echo #
--echo # III.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types_as_pk/t_decimal"]}
  }
}';
--let $mrs_client_arg_exclude_json_pointer=/components/schemas/basic_schema_table2/properties/date/example,/components/schemas/basic_schema_table3/properties/ctimestamp/example,components/schemas/basic_schema_table3/properties/cdatetime/example,components/schemas/pk_types_schema_t_timestamp/properties/id/example,/components/schemas/basic_schema_view1/properties/date/example
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/different_types_as_pk/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types_as_pk/t_decimal"]}
  }
}';
--let $mrs_client_arg_exclude_json_pointer=components/schemas/pk_types_schema_t_timestamp/properties/id/example
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/different_types_as_pk/open-api-catalog/t_decimal'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types_as_pk/t_decimal"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types_as_pk/t_decimal"]}
  }
}';
--let $mrs_client_arg_exclude_json_pointer=/components/schemas/basic_schema_table2/properties/date/example,/components/schemas/basic_schema_table3/properties/ctimestamp/example,components/schemas/basic_schema_table3/properties/cdatetime/example,components/schemas/pk_types_schema_t_timestamp/properties/id/example,/components/schemas/basic_schema_view1/properties/date/example
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/different_types_as_pk/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types_as_pk/t_decimal"]}
  }
}';
--let $mrs_client_arg_exclude_json_pointer=components/schemas/pk_types_schema_t_timestamp/properties/id/example
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/different_types_as_pk/open-api-catalog/t_decimal'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/different_types_as_pk/t_decimal"]}
  }
}';
--source ../include/mrs/mrs_client.inc


# Cleanup
remove_file $MYSQL_TMP_DIR/user_session.dat;
remove_file $MYSQL_TMP_DIR/user_session2.dat;
remove_file $MYSQL_TMP_DIR/user_session3.dat;
drop user user1@'%';
drop user user2@'%';
drop user user3@'%';
--source ../include/mrs/cleanup.inc
--#
-- source: suite/router/t/openapi_db_service_basic.test:11
UPDATE `mysql_rest_service_metadata`.`service` SET comments="A comment" WHERE url_context_root="/svc";
--#
-- source: suite/router/t/openapi_function_auth.test:99
UPDATE `mysql_rest_service_metadata`.`service` SET name="" WHERE url_context_root="/svc";
--#
-- source: suite/router/t/openapi_function_auth.test:154
"type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/func/nothing"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # I.2
--let $mrs_client_arg_path='/svc/func/open-api-catalog/'
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/func/nothing"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # I.3
exec $MRS_CLIENT_ARGS
  -t GET
  --path /svc/func/open-api-catalog/nothing
  --expected-status 401;


--echo
--echo #
--echo # II.1
exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user_valid
  -p pwd
  --session-file $MYSQL_TMP_DIR/user_session.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/func/nothing"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # II.2
exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u root
  --session-file $MYSQL_TMP_DIR/user_session.dat;

--let $mrs_client_arg_path='/svc/func/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/func/nothing"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # II.3
exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u root
  --session-file $MYSQL_TMP_DIR/user_session.dat;

--let $mrs_client_arg_path='/svc/func/open-api-catalog/nothing'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/func/nothing"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session1.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session1.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/func/nothing"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session1.dat;

--let $mrs_client_arg_path='/svc/func/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session1.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/func/nothing"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session1.dat;

exec $MRS_CLIENT_ARGS
  -t GET
  --path /svc/func/open-api-catalog/nothing
  --expected-status 401;


--echo
--echo #
--echo # IV.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/func/nothing/put"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/func/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/func/nothing/put"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/func/open-api-catalog/nothing'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/func/nothing/put"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # V.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/func/nothing"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # V.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/func/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/func/nothing"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # V.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/func/open-api-catalog/nothing'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/func/nothing"]}
  }
}';
--source ../include/mrs/mrs_client.inc


# Cleanup
DROP USER user_valid@'%';
remove_file $MYSQL_TMP_DIR/user_session.dat;
remove_file $MYSQL_TMP_DIR/user_session1.dat;
remove_file $MYSQL_TMP_DIR/user_session2.dat;
remove_file $MYSQL_TMP_DIR/user_session3.dat;
drop user user1@'%';
drop user user2@'%';
drop user user3@'%';
--source ../include/mrs/cleanup.inc
--#
-- source: suite/router/t/openapi_procedure_auth.test:164
-t GET
  --path /svc/proc/open-api-catalog/one
  --expected-status 401;
--#
-- source: suite/router/t/openapi_procedure_auth.test:182
"type":"object",
  "properties": {
     "paths" : {"required":["/svc/proc/one"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # II.2
exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u root
  --session-file $MYSQL_TMP_DIR/user_session.dat;

--let $mrs_client_arg_path='/svc/proc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/proc/one"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # II.3
exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u root
  --session-file $MYSQL_TMP_DIR/user_session.dat;

--let $mrs_client_arg_path='/svc/proc/open-api-catalog/one'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/proc/one"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.1
exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session1.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session1.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/proc/one"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.2
exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session1.dat;

--let $mrs_client_arg_path='/svc/proc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session1.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/proc/one"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # III.3
exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session1.dat;

exec $MRS_CLIENT_ARGS
  -t GET
  --path /svc/proc/open-api-catalog/one
  --expected-status 401;


--echo
--echo #
--echo # IV.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/proc/one/put"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/proc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/proc/one/put"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # IV.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user2
  -p secretpass2
  --session-file $MYSQL_TMP_DIR/user_session2.dat;

--let $mrs_client_arg_path='/svc/proc/open-api-catalog/one'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session2.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"not":{"required":["/svc/proc/one/put"]}}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # V.1

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/proc/one"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # V.2

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/proc/open-api-catalog/'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/proc/one"]}
  }
}';
--source ../include/mrs/mrs_client.inc


--echo
--echo #
--echo # V.3

exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc/authentication/login
  -u user3
  -p secretpass3
  --session-file $MYSQL_TMP_DIR/user_session3.dat;

--let $mrs_client_arg_path='/svc/proc/open-api-catalog/one'
--let $mrs_client_arg_session_file=$MYSQL_TMP_DIR/user_session3.dat
let $mrs_client_arg_json_schema='{
  "type":"object",
  "properties": {
     "paths" : {"required":["/svc/proc/one"]}
  }
}';
--source ../include/mrs/mrs_client.inc


# Cleanup
DROP USER user_valid@'%';
remove_file $MYSQL_TMP_DIR/user_session.dat;
remove_file $MYSQL_TMP_DIR/user_session1.dat;
remove_file $MYSQL_TMP_DIR/user_session2.dat;
remove_file $MYSQL_TMP_DIR/user_session3.dat;
drop user user1@'%';
drop user user2@'%';
drop user user3@'%';
--source ../include/mrs/cleanup.inc
--#
-- source: suite/router/t/openapi_with_functions.test:74
UPDATE `mysql_rest_service_metadata`.`service` SET name="" WHERE url_context_root="/svc2";
--#
-- source: suite/router/t/options_files_directory_index.test:24
UPDATE  `mysql_rest_service_metadata`.`config` SET data='{"directoryIndexDirective":["second.html"],"defaultStaticContent":{"first.html":"first page", "second.html":"second page"}}';
--#
-- source: suite/router/t/options_files_share_content_set.test:30
UPDATE  `mysql_rest_service_metadata`.`config` SET data='{}';
--#
-- source: suite/router/t/options_files_share_global.test:89
UPDATE  `mysql_rest_service_metadata`.`config` SET data='{"defaultStaticContent":{"index.html":"first page", "other.html":"second page"}}';
--#
-- source: suite/router/t/options_files_share_global.test:124
UPDATE  `mysql_rest_service_metadata`.`config` SET data='{"defaultStaticContent":{"index.html":"first page", "other.html":"second page"}, "directoryIndexDirective":["other.html"],"logging":{"exceptions":true, "request":{"headers":true, "body":true}, "response":{"headers":true, "body":true}}}';
--#
-- source: suite/router/t/options_files_share_global.test:156
UPDATE  `mysql_rest_service_metadata`.`config` SET data='{"defaultStaticContent":{"index.html":"first page", "other.html":"second page"}, "directoryIndexDirective":["other.html"],"defaultRedirects":{"redirect.html":"/svc1/sch1/obj1/1"}}';
--#
-- source: suite/router/t/options_files_share_global.test:189
UPDATE  `mysql_rest_service_metadata`.`config` SET data=NULL;
--#
-- source: suite/router/t/options_files_share_global_no_service.test:40
SELECT data from  `mysql_rest_service_metadata`.`config`;
--#
-- source: suite/router/t/passthrough_db_user.test:7
create table db1.tbl (a int primary key auto_increment, user varchar(100) default (current_user()));
--#
-- source: suite/router/t/passthrough_db_user.test:8
create table db1.tbl2 (a int primary key auto_increment, user varchar(100) default (current_user()));
--#
-- source: suite/router/t/register_name.test:48
select router_name from mysql_rest_service_metadata.router;
--#
-- source: suite/router/t/response_cache.test:11
create table basic_schema.counter(id int primary key auto_increment);
--#
-- source: suite/router/t/response_cache_table_update.test:18
update mysql_rest_service_metadata.config set data = json_merge_patch(data, '{"responseCache":{"maxCacheSize":100200}}');
--#
-- source: suite/router/t/restart.test:7
SELECT 1 as column_name;
--#
-- source: suite/router/t/role_privileges.test:11
create table test_schema.tbl (id int primary key);
--#
-- source: suite/router/t/role_privileges.test:12
insert into test_schema.tbl values (1), (2), (3), (4), (5);
--#
-- source: suite/router/t/role_privileges.test:359
update mysql_rest_service_metadata.mrs_role set derived_from_role_id=@tmp where caption='circ';
--#
-- source: suite/router/t/scripting_base_tests.test:63
(class {
    static { _classThis = this;
--#
-- source: suite/router/t/scripting_base_tests.test:69
static helloUser() {
      const userId = getCurrentMrsUserId();
--#
-- source: suite/router/t/scripting_base_tests.test:71
const query = 'SELECT name FROM mysql_rest_service_metadata.mrs_user WHERE id = UNHEX(?)';
--#
-- source: suite/router/t/scripting_base_tests.test:72
const result = getSession().runSql(query, [userId]).fetchOneObject();
--#
-- source: suite/router/t/scripting_base_tests.test:73
return 'Hello ' + result.name + '!';
--#
-- source: suite/router/t/scripting_base_tests.test:76
static helloSomeone(someone) {
      return 'Hello ' + someone + '!';
--#
-- source: suite/router/t/scripting_base_tests.test:80
static getSampleContentSetPath() {
      return getContentSetPath('Sample');
--#
-- source: suite/router/t/scripting_base_tests.test:84
static errorCCallbackMissingParams() {
      return getContentSetPath();
--#
-- source: suite/router/t/scripting_base_tests.test:90
return 'Unexpected successful response!';
--#
-- source: suite/router/t/scripting_base_tests.test:93
return _classThis;
--#
-- source: suite/router/t/scripting_base_tests.test:93
export { Sample };
--#
-- source: suite/router/t/scripting_base_tests.test:93
";

--source ../include/mrs/content_file/add.inc
SET @auth_content_file_id=@content_file_id;


--let $default_script_file="/Sample.js"
--let $default_script_class_name=Sample


# helloWorld end point registration
--let $script_function_name=helloWorld
--source scripting_add_endpoint.inc

# helloUser end point registration
--let $script_function_name=helloUser
--let $mrs_add_db_object_auth=1
--source scripting_add_endpoint.inc

# getSampleContentSetPath
--let $script_function_name=getSampleContentSetPath
--source scripting_add_endpoint.inc

# errorCCallbackMissingParams
--let $script_function_name=errorCCallbackMissingParams
--source scripting_add_endpoint.inc

# helloSomeone
--let $script_function_name=helloSomeone
--let $mrs_add_object_fields=sample
--let $mrs_add_object_field_types=VARCHAR(10)
--source scripting_add_endpoint.inc

# defaultTimeOut
--let $script_function_name=defaultTimeOut
--source scripting_add_endpoint.inc


--source ../include/mrs/end_object_definition.inc

## Test starts here
--echo
--echo  Calls JavaScript functions to exercise the functionality provided out
--echo  of the box, including:
--echo
--echo  The global functions:
--echo  - getSession()
--echo  - getContentSetPath()
--echo  - getSession()
--echo  - getCurrentMrsUserId
--echo
--echo  Passing parameters in the request
--echo  The default timeout

# Simple hello world test
exec $MRS_CLIENT_ARGS
  --path /svc1/basic_schema/helloWorld;

# Tests getContentSetPath() global function
exec $MRS_CLIENT_ARGS
  --path /svc1/basic_schema/getSampleContentSetPath;


exec $MRS_CLIENT_ARGS
  -a BASIC
  --path /svc1/authentication/login
  -u user1
  -p secretpass1
  --session-file $MYSQL_TMP_DIR/user_session1.dat;

# Testing getCurrentMrsUserId() global function and getSession() global function
exec $MRS_CLIENT_ARGS
  --path /svc1/basic_schema/helloUser
  --session-file $MYSQL_TMP_DIR/user_session1.dat;

# Testing return of passed parameter
--let $mrs_client_arg_path='/svc1/basic_schema/helloSomeone'
--let $mrs_client_arg_request_type=PUT
--let $mrs_client_arg_payload='{"sample":"dude!"}'
--source ../include/mrs/mrs_client.inc  

# Negative Tests Cases
# --------------------
# The following test is here to verify the session is perfectly usable in
# subsequent requests, i.e. the next one should successfully timeout, rather
# than immediately returning with 'Commands out of sync; you can't run...'

# Testing defaultTimeOut
exec $MRS_CLIENT_ARGS
  --path /svc1/basic_schema/defaultTimeOut
  --expected-status RequestTimeout;


# Invalid parameters format
--let $mrs_client_arg_path='/svc1/basic_schema/helloWorld'
--let $mrs_client_arg_request_type=PUT
--let $mrs_client_arg_payload='["one", "two"]'
--let $mrs_client_arg_expected_status=BadRequest
--source ../include/mrs/mrs_client.inc  


# Invalid parameters, function receives no parameters
--let $mrs_client_arg_path='/svc1/basic_schema/helloWorld'
--let $mrs_client_arg_request_type=PUT
--let $mrs_client_arg_payload='{"invalid_value":"some value"}'
--let $mrs_client_arg_expected_status=BadRequest
--source ../include/mrs/mrs_client.inc  


# Invalid parameters, missing parameters
# TODO(rennox): should it validate based on object_fields??
# Right now, the function is called with no parameters which is valid in
# JavaScript
exec $MRS_CLIENT_ARGS
  --path /svc1/basic_schema/helloSomeone;

# Invalid parameters received
--let $mrs_client_arg_path='/svc1/basic_schema/helloSomeone'
--let $mrs_client_arg_request_type=PUT
--let $mrs_client_arg_payload='{"invalid_value":"some value"}'
--let $mrs_client_arg_expected_status=BadRequest
--source ../include/mrs/mrs_client.inc  


# Testing missing parameters in backend exposed function
exec $MRS_CLIENT_ARGS
  --path /svc1/basic_schema/errorCCallbackMissingParams
  --json-pointer /status,/message;

# Cleanup

remove_file $MYSQL_TMP_DIR/user_session1.dat;
drop user user1@'%';

--source ../include/mrs/cleanup.inc
--#
-- source: suite/router/t/scripting_multi_service.test:55
";

--source ../include/mrs/content_file/add.inc
SET @auth_content_file_id=@content_file_id;

--let $default_script_file="/Sample.js"
--let $default_script_class_name=Sample

# helloWorld end point registration
--let $script_function_name=helloWorld
--source scripting_add_endpoint.inc


######## DEFINITION OF SERVICE 2 ########
--let $mrs_grant_privilege_service_path=/svc2
--let $mrs_grant_privilege_schema_path=*
--let $mrs_grant_privilege_object_path=*
--let $mrs_grant_privilege_crud_operations=READ,CREATE,UPDATE,DELETE
--source ../include/mrs/role/grant_privilege.inc

# Service
--let $mrs_add_service_path="/svc2"
--let $mrs_add_host_name=""
--source ../include/mrs/service/add.inc

# A schema is needed to create the db_object
--let $mrs_add_schema=basic_schema
--let $mrs_add_schema_path=/basic_schema
--source ../include/mrs/db_schema/add.inc


# Content Set
--let $mrs_add_content_set_path=/set
--let $mrs_add_content_set_enabled=1
--let $mrs_add_content_set_options='{"script_module_files":[{"class_name":"Sample","file_to_load":"/Sample.js"}],"contains_mrs_scripts":true}'
--let $mrs_add_content_set_content_type='SCRIPTS'
--source ../include/mrs/content_set/add.inc
SET @my_set=@content_set_id;

# Content files
--let $mrs_add_content_file_path=/Sample.js
let $mrs_add_content="let Sample = (() => {
  let _classThis;
--#
-- source: suite/router/t/scripting_type_bridging.test:70
export { Types };
--#
-- source: suite/router/t/static_file_access.test:520
-t POST
  --path /svc1/set/redirect.html
  --response-type RAW
  --expected-status 403;
--#
-- source: suite/router/t/static_file_access.test:526
-t PUT
  --path /svc1/set/redirect.html
  --response-type RAW
  --expected-status 403;
--#
-- source: suite/router/t/static_file_access.test:532
-t DELETE
  --path /svc1/set/redirect.html
  --response-type RAW
  --expected-status 403;
--#
-- source: suite/router/t/static_file_access.test:542
-t POST
  --path /svc1/set/
  --response-type RAW
  --expected-status 403;
--#
-- source: suite/router/t/static_file_access.test:548
-t PUT
  --path /svc1/set/
  --response-type RAW
  --expected-status 403;
--#
-- source: suite/router/t/static_file_access.test:554
-t DELETE
  --path /svc1/set/
  --response-type RAW
  --expected-status 403;
--#
-- source: suite/router/t/static_file_access.test:564
-t POST
  --path /svc1/set/b.txt
  --response-type RAW
  --expected-status 403;
--#
-- source: suite/router/t/static_file_access.test:570
-t PUT
  --path /svc1/set/b.txt
  --response-type RAW
  --expected-status 403;
--#
-- source: suite/router/t/static_file_access.test:576
-t DELETE
  --path /svc1/set/b.txt
  --response-type RAW
  --expected-status 403;
--#
-- source: suite/router/t/static_file_cache.test:8
update mysql_rest_service_metadata.config set data = json_merge_patch(data, '{"responseCache":{"maxCacheSize":200}, "fileCache":{"maxCacheSize":80}}');
--#
-- source: suite/router/t/static_file_cache.test:89
update mysql_rest_service_metadata.config set data = json_merge_patch(data, '{"responseCache":{"maxCacheSize":200}, "fileCache":{"maxCacheSize":40}}');
--#
-- source: suite/router/t/table_create_access.test:119
UPDATE mysql_rest_service_metadata.object_field
   SET allow_sorting=1 WHERE name = "id";
--#
-- source: suite/router/t/table_filter_object.test:42
UPDATE `mysql_rest_service_metadata`.`object_field` SET allow_sorting=TRUE;
--#
-- source: suite/router/t/table_invalid_metadata.test:30
UPDATE `mysql_rest_service_metadata`.`object_field`
   SET `db_column`=JSON_SET(`db_column`, "$.id_generation", "xyz")
   WHERE `name`="ctinyint";
--#
-- source: suite/router/t/table_invalid_metadata.test:34
UPDATE `mysql_rest_service_metadata`.`object_field`
   SET `db_column`=JSON_SET(`db_column`, "$.datatype", "MYSQL_SUPER_TYPE")
   WHERE `name`="cmediumint";
--#
-- source: suite/router/t/table_offset_limit.test:6
CREATE TABLE test.id_unsigned_int(
  id INTEGER UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  value INTEGER);
--#
-- source: suite/router/t/table_offset_limit.test:10
INSERT INTO test.id_unsigned_int(id, value)
   VALUES(1, 1), (2, 2), (3, 3), (4, 4);
--#
-- source: suite/router/t/table_offset_limit.test:13
CREATE TABLE test.id_unsigned_bigint(
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  value INTEGER);
--#
-- source: suite/router/t/table_offset_limit.test:17
INSERT INTO test.id_unsigned_bigint(id, value)
   VALUES(1, 1), (2, 2), (3, 3), (4, 4);
--#
-- source: suite/router/t/table_offset_limit.test:20
CREATE TABLE test.id_bigint(
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  value INTEGER);
--#
-- source: suite/router/t/table_offset_limit.test:24
INSERT INTO test.id_bigint(id, value)
   VALUES(1, 1), (2, 2), (3, 3), (4, 4);
--#
-- source: suite/router/t/table_offset_limit.test:136
DROP TABLE test.id_unsigned_int;
--#
-- source: suite/router/t/table_offset_limit.test:137
DROP TABLE test.id_unsigned_bigint;
--#
-- source: suite/router/t/table_offset_limit.test:138
DROP TABLE test.id_bigint;
--#
-- source: suite/router/t/table_pagination_set_to_null.test:77
UPDATE `mysql_rest_service_metadata`.`db_object`
  SET request_path="/m25", items_per_page=NULL
  WHERE request_path="/m2";
--#
-- source: suite/router/t/table_type_bigints.test:6
CREATE TABLE test.num(
  id INTEGER,
  b BIGINT AUTO_INCREMENT PRIMARY KEY,
  ub BIGINT UNSIGNED,
  d DECIMAL);
--#
-- source: suite/router/t/table_type_bigints.test:12
INSERT INTO test.num(id,b,ub,d) VALUES(-10,-10, 0, -15922.638440778302);
--#
-- source: suite/router/t/table_type_bigints.test:13
INSERT INTO test.num(id,b,ub,d) VALUES(0, 0, 0, 0.0);
--#
-- source: suite/router/t/table_type_bigints.test:14
INSERT INTO test.num(id,b,ub,d) VALUES(10, 10, 10, 10.1);
--#
-- source: suite/router/t/table_type_bigints.test:15
INSERT INTO test.num(id,b,ub,d) VALUES(2147483647, 9223372036854775807, 18446744073709551615, 15922.638440778302);
--#
-- source: suite/router/t/table_type_bigints.test:176
DROP TABLE test.num;
--#
-- source: suite/router/t/table_type_boolean.test:6
CREATE TABLE IF NOT EXISTS test.type_boolean(id INT AUTO_INCREMENT NOT NULL,  name VARCHAR(5), is_active BOOL, PRIMARY KEY (id));
--#
-- source: suite/router/t/table_type_boolean.test:7
CREATE TABLE IF NOT EXISTS test.type_tinyint1(id INT AUTO_INCREMENT NOT NULL, name VARCHAR(5), is_active TINYINT(1), PRIMARY KEY (id));
--#
-- source: suite/router/t/table_type_boolean.test:8
CREATE TABLE IF NOT EXISTS test.type_bit1(id INT AUTO_INCREMENT NOT NULL,     name VARCHAR(5), is_active BIT(1), PRIMARY KEY (id));
--#
-- source: suite/router/t/table_type_boolean.test:9
CREATE TABLE IF NOT EXISTS test.type_tinyint2(id INT AUTO_INCREMENT NOT NULL, name VARCHAR(5), is_active TINYINT(2), PRIMARY KEY (id));
--#
-- source: suite/router/t/table_type_boolean.test:10
CREATE TABLE IF NOT EXISTS test.type_bit2(id INT AUTO_INCREMENT NOT NULL,     name VARCHAR(5), is_active BIT(2), PRIMARY KEY (id));
--#
-- source: suite/router/t/table_type_boolean.test:12
INSERT INTO test.type_boolean(name, is_active)  VALUES("0", 0),("1",1),("TRUE", TRUE), ("FALSE", FALSE);
--#
-- source: suite/router/t/table_type_boolean.test:13
INSERT INTO test.type_tinyint1(name, is_active) VALUES("0", 0),("1",1),("TRUE", TRUE), ("FALSE", FALSE);
--#
-- source: suite/router/t/table_type_boolean.test:14
INSERT INTO test.type_bit1(name, is_active)     VALUES("0", 0),("1",1),("TRUE", TRUE), ("FALSE", FALSE);
--#
-- source: suite/router/t/table_type_boolean.test:15
INSERT INTO test.type_tinyint2(name, is_active) VALUES("0", 0),("1",1),("TRUE", TRUE), ("FALSE", FALSE);
--#
-- source: suite/router/t/table_type_boolean.test:16
INSERT INTO test.type_bit2(name, is_active)     VALUES("0", 0),("1",1),("TRUE", TRUE), ("FALSE", FALSE);
--#
-- source: suite/router/t/table_type_boolean.test:154
DROP TABLE test.type_boolean;
--#
-- source: suite/router/t/table_type_boolean.test:155
DROP TABLE test.type_tinyint1;
--#
-- source: suite/router/t/table_type_boolean.test:156
DROP TABLE test.type_bit1;
--#
-- source: suite/router/t/table_type_boolean.test:157
DROP TABLE test.type_tinyint2;
--#
-- source: suite/router/t/table_type_boolean.test:158
DROP TABLE test.type_bit2;
--#
-- source: suite/router/t/table_type_date.test:7
CREATE TABLE `test`.`date_values` (
             `id` int NOT NULL AUTO_INCREMENT, `dt` date DEFAULT NULL, PRIMARY KEY (`id`));
--#
-- source: suite/router/t/table_type_date.test:9
INSERT INTO `test`.`date_values` (id, dt) VALUES 
           (1, '2024-10-01'),
           (2, '2025-10-01'),
           (3, NULL),
           (4, '2026-10-01'),
           (5, '1908-10-01');
--#
-- source: suite/router/t/table_type_geometry.test:8
CREATE TABLE test.geo0(
  id INTEGER AUTO_INCREMENT PRIMARY KEY,
  g GEOMETRY SRID 0);
--#
-- source: suite/router/t/table_type_geometry.test:12
CREATE TABLE test.geo4326(
  id INTEGER AUTO_INCREMENT PRIMARY KEY,
  g GEOMETRY SRID 4326);
--#
-- source: suite/router/t/table_type_geometry.test:17
INSERT INTO test.geo0(g)
   VALUES(ST_GeomFromText('POINT(0 0)')),
         (ST_GeomFromText('LINESTRING(110 100, 20 30)')),
         (ST_GeomFromText('POLYGON((-110 100, 0 0, 0 100, -110 100))')),
         (NULL);
--#
-- source: suite/router/t/table_type_geometry.test:23
INSERT INTO test.geo4326(g)
   VALUES(ST_GeomFromText('POINT(0 0)',4326)),
         (ST_GeomFromText('POINT(90 89)',4326)),
         (ST_GeomFromText('POINT(80 0)',4326)),
         (ST_GeomFromText('POINT(-90 89)',4326)),
         (NULL);
--#
-- source: suite/router/t/table_type_geometry.test:212
DROP TABLE test.geo0;
--#
-- source: suite/router/t/table_type_geometry.test:213
DROP TABLE test.geo4326;
--#
-- source: suite/router/t/table_type_geometry_collection.test:6
CREATE TABLE test.geo0(
  id INTEGER AUTO_INCREMENT PRIMARY KEY,
  gc GEOMETRYCOLLECTION SRID 0);
--#
-- source: suite/router/t/table_type_geometry_collection.test:10
CREATE TABLE test.geo4326(
  id INTEGER AUTO_INCREMENT PRIMARY KEY,
  gc GEOMETRYCOLLECTION SRID 4326);
--#
-- source: suite/router/t/table_type_geometry_collection.test:15
INSERT INTO test.geo0(gc)
   VALUES(ST_GeomFromText('GEOMETRYCOLLECTION(POINT(10 10), POINT(30 30), LINESTRING(15 15, 20 20))')),
         (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(20 20), POINT(40 40), LINESTRING(25 25, 30 30))')),
         (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(20 20), POINT(40 40), POINT(60 60))'));
--#
-- source: suite/router/t/table_type_geometry_collection.test:20
INSERT INTO test.geo4326(gc)
   VALUES(ST_GeomFromText('GEOMETRYCOLLECTION(POINT(1 1), POINT(2 2))', 4326)),
         (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(2 2), LINESTRING(2 2, 3 3))', 4326)),
         (ST_GeomFromText('GEOMETRYCOLLECTION(POINT(2 2), POINT(3 3))', 4326)),
         (NULL);
--#
-- source: suite/router/t/table_type_vector.test:12
INSERT INTO test.vec(v)
   VALUES(STRING_TO_VECTOR('[0]')),
         (STRING_TO_VECTOR('[1,2]')),
         (STRING_TO_VECTOR('[0,2]')),
         (NULL);
--#
-- source: suite/router/t/table_type_vector.test:90
DROP TABLE test.vec;
--#
-- source: suite/router/t/timeout.test:8
update mysql_rest_service_metadata.config set data = json_merge_patch(data, '{"sqlQuery":{"timeout":1000}}');
--#
-- source: suite/router/t/timeout.test:10
create table basic_schema.sig (a int, b int);
--#
-- source: suite/router/t/timeout.test:11
insert into basic_schema.sig values (1,0), (2,0);
--#
-- source: suite/router/t/url_host.test:24
insert into host_tests.table2 values(1, "TABLE2");
--#
-- source: suite/router/t/url_host.test:27
insert into host_tests.table3 values(1, "TABLE3");
--#
-- source: suite/router/t/user_id_basic.test:31
CREATE TABLE IF NOT EXISTS `test`.`user1` (
  `user_id` BINARY(16) NOT NULL,
  `nickname` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NULL,
  PRIMARY KEY (`user_id`))
ENGINE = InnoDB;
--#
-- source: suite/router/t/user_id_basic.test:38
CREATE TABLE IF NOT EXISTS `test`.`user2` (
  `id` int AUTO_INCREMENT PRIMARY KEY,
  `user_id` BINARY(16) NOT NULL,
  `nickname` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NULL)
ENGINE = InnoDB;
--#
-- source: suite/router/t/user_id_basic.test:45
INSERT INTO `test`.`user2`(user_id, nickname, email) VALUES(0, "none", "no-email");
--#
-- source: suite/router/t/user_id_basic.test:237
DROP TABLE `test`.`user1`;
--#
-- source: suite/router/t/user_id_basic.test:238
DROP TABLE `test`.`user2`;
--#
-- source: suite/router/t/user_id_basic.test:239
DROP TABLE `test`.`note`;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:27
CREATE TABLE test_table (
  id bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  t_id char(64) NOT NULL,
  s_id char(64) NOT NULL,
  a_type char(64) NOT NULL,
  a_no char(192) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_idx_t` (`s_id`(3),`a_type`(3),`a_no`(3),`t_id`(3))
) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:44
INSERT INTO test_table VALUES (1, 1, 'aaabbb', 'bbbccc', 2);
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:47
DELETE FROM test_table WHERE id = 1;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:57
INSERT INTO test_table VALUES (2, 1, 'aaaddd', 'bbbeee', 2);
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:68
DROP TABLE IF EXISTS test2;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:70
CREATE TABLE test2 (
  id char(64) NOT NULL,
  did int DEFAULT NULL,
  PRIMARY KEY (`id`(3))
) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:83
INSERT INTO test2 VALUES ('aaabbb', 1);
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:86
DELETE FROM test2 WHERE did = 1;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:89
INSERT INTO test2 VALUES ('aaabbc', 2);
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:92
DELETE FROM test2 WHERE did = 2;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:95
INSERT INTO test2 VALUES ('aaabbf', 3);
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:98
DELETE FROM test2 WHERE did = 3;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:113
DROP TABLE test_table;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_char.test:114
DROP TABLE test2;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_text.test:27
CREATE TABLE test_table (
  id bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  t_id text(64) NOT NULL,
  s_id text(64) NOT NULL,
  a_type text(64) NOT NULL,
  a_no text(192) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_idx_t` (`s_id`(3),`a_type`(3),`a_no`(3),`t_id`(3))
) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_text.test:70
CREATE TABLE test2 (
  id text(64) NOT NULL,
  did int DEFAULT NULL,
  PRIMARY KEY (`id`(3))
) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_varchar.test:27
CREATE TABLE test_table (
  id bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  t_id varchar(64) NOT NULL,
  s_id varchar(64) NOT NULL,
  a_type varchar(64) NOT NULL,
  a_no varchar(1800) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_idx_t` (`s_id`(3),`a_type`(3),`a_no`(3),`t_id`(3))
) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/binlog_multi_column_write_set_varchar.test:70
CREATE TABLE test2 (
  id varchar(64) NOT NULL,
  did int DEFAULT NULL,
  PRIMARY KEY (`id`(3))
) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/default_row_format_01.test:25
CREATE TABLE tab1(a INT PRIMARY KEY, b VARCHAR(5000),KEY idx1(b(3070)))
ENGINE= InnoDB
DEFAULT CHARACTER SET latin1;
--#
-- source: suite/rpl/t/default_row_format_01.test:30
INSERT INTO tab VALUES (100,'VISWANATH',100);
--#
-- source: suite/rpl/t/default_row_format_01.test:31
INSERT INTO tab VALUES (300,'VISWANATH',200);
--#
-- source: suite/rpl/t/default_row_format_01.test:33
INSERT INTO tab1(a,b) VALUES(1,'Check with max prefix');
--#
-- source: suite/rpl/t/default_row_format_01.test:42
SELECT * FROM tab ORDER BY empno;
--#
-- source: suite/rpl/t/default_row_format_01.test:43
SELECT * FROM tab1 ORDER BY a;
--#
-- source: suite/rpl/t/default_row_format_01.test:54
DROP TABLE tab,tab1;
--#
-- source: suite/rpl/t/default_row_format_01.test:61
CREATE TABLE tab(a INT PRIMARY KEY, b VARCHAR(5000),KEY idx1(b(768)))
ENGINE= InnoDB
DEFAULT CHARACTER SET latin1;
--#
-- source: suite/rpl/t/default_row_format_01.test:80
CREATE TABLE tab(a INT PRIMARY KEY, b VARCHAR(5000),KEY idx1(b(767)))
ENGINE= InnoDB ROW_FORMAT=COMPACT
DEFAULT CHARACTER SET latin1;
--#
-- source: suite/rpl/t/default_row_format_01.test:84
INSERT INTO tab(a,b) VALUES(1,'Check with max prefix');
--#
-- source: suite/rpl/t/rpl_000013.test:25
insert into t1 values (4),(5);
--#
-- source: suite/rpl/t/rpl_000013.test:27
insert into t2 select * from t1 as t10;
--#
-- source: suite/rpl/t/rpl_000013.test:33
sync_with_master 1;
--#
-- source: suite/rpl/t/rpl_000013.test:35
insert into t2 values(6);
--#
-- source: suite/rpl/t/rpl_DML_error.test:8
CREATE TABLE t1(c1 INT KEY) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_DML_error.test:9
CREATE TABLE t2(c1 INT KEY) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_LD_INFILE.test:18
CREATE TABLE test.t1 (a VARCHAR(255), PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_LD_INFILE.test:20
DELETE FROM test.t1 WHERE a = 'abashed';
--#
-- source: suite/rpl/t/rpl_LD_INFILE.test:25
SELECT * FROM test.t1 ORDER BY a DESC;
--#
-- source: suite/rpl/t/rpl_alter.test:4
create table mysqltest.t1 (n int PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_alter.test:5
alter table mysqltest.t1 add m int;
--#
-- source: suite/rpl/t/rpl_alter.test:6
insert into mysqltest.t1 values (1,2);
--#
-- source: suite/rpl/t/rpl_alter.test:7
create table mysqltest.t2 (n int PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_alter.test:8
insert into mysqltest.t2 values (45);
--#
-- source: suite/rpl/t/rpl_alter.test:11
select * from mysqltest.t2;
--#
-- source: suite/rpl/t/rpl_alter.test:12
select * from mysqltest.t3;
--#
-- source: suite/rpl/t/rpl_alter_db.test:28
create table temp_db.t(i int);
--#
-- source: suite/rpl/t/rpl_alter_db.test:31
insert into temp_db.t values(1);
--#
-- source: suite/rpl/t/rpl_alter_db.test:38
insert into temp_db.t values(2);
--#
-- source: suite/rpl/t/rpl_alter_db.test:51
select * from temp_db.t;
--#
-- source: suite/rpl/t/rpl_alter_db.test:57
drop table temp_db.t;
--#
-- source: suite/rpl/t/rpl_alter_user.test:238
SELECT * FROM INFORMATION_SCHEMA.USER_ATTRIBUTES WHERE USER = 'u1' OR USER = 'u2';
--#
-- source: suite/rpl/t/rpl_alter_user.test:246
SELECT * FROM INFORMATION_SCHEMA.USER_ATTRIBUTES WHERE USER = 'u1';
--#
-- source: suite/rpl/t/rpl_alter_user.test:264
SELECT * FROM INFORMATION_SCHEMA.USER_ATTRIBUTES WHERE USER = 'u2';
--#
-- source: suite/rpl/t/rpl_alter_user_empty_auth.test:34
CREATE TABLE test.rpl_empty_auth_master
SELECT user, host, plugin, authentication_string, password_expired
FROM mysql.user
WHERE user LIKE 'rpl_empty_auth_%'
ORDER BY user;
--#
-- source: suite/rpl/t/rpl_alter_user_empty_auth.test:44
CREATE TABLE test.rpl_empty_auth_slave
SELECT user, host, plugin, authentication_string, password_expired
FROM mysql.user
WHERE user LIKE 'rpl_empty_auth_%'
ORDER BY user;
--#
-- source: suite/rpl/t/rpl_alter_user_empty_auth.test:59
DROP TABLE test.rpl_empty_auth_master;
--#
-- source: suite/rpl/t/rpl_alter_user_empty_auth.test:66
DROP TABLE test.rpl_empty_auth_slave;
--#
-- source: suite/rpl/t/rpl_applier_blocked_by_backup.test:23
CREATE TABLE t1 (c1 INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_applier_blocked_by_backup.test:56
Could not purge binary logs since another session is executing LOCK INSTANCE FOR BACKUP. Wait for that session to release the lock.
Could not purge binary logs since another session is executing LOCK INSTANCE FOR BACKUP. Wait for that session to release the lock.;
--#
-- source: suite/rpl/t/rpl_applier_metrics_basic.test:100
INSERT INTO t1 (a) VALUES(1);
--#
-- source: suite/rpl/t/rpl_applier_metrics_basic.test:205
INSERT INTO t1 (a) VALUES(2);
--#
-- source: suite/rpl/t/rpl_applier_metrics_debug.test:67
SELECT CHANNEL_NAME FROM performance_schema.replication_applier_metrics ORDER BY CHANNEL_NAME;
--#
-- source: suite/rpl/t/rpl_applier_metrics_debug.test:69
SELECT CHANNEL_NAME FROM performance_schema.replication_applier_progress_by_worker ORDER BY CHANNEL_NAME;
--#
-- source: suite/rpl/t/rpl_applier_metrics_multi_source.test:56
CREATE TABLE t1(c1 INT UNSIGNED PRIMARY KEY, c2 LONGTEXT);
--#
-- source: suite/rpl/t/rpl_applier_metrics_multi_source.test:65
CREATE TABLE t3(c1 INT UNSIGNED PRIMARY KEY, c2 LONGTEXT);
--#
-- source: suite/rpl/t/rpl_applier_metrics_multi_source.test:106
INSERT INTO t1 VALUES (1, REPEAT('a', 100));
--#
-- source: suite/rpl/t/rpl_applier_metrics_multi_source.test:111
INSERT INTO t3 VALUES (1, REPEAT('a', 100));
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:102
UPDATE t1 SET a = 11 WHERE a = 1;
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:103
UPDATE t1 SET a = 21 WHERE a = 11;
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:151
INSERT INTO t1 (a) VALUES(3);
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:152
INSERT INTO t1 (a) VALUES(4);
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:191
CREATE TABLE t2(c1 INT UNSIGNED PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:262
CREATE TABLE t4(c1 INT UNSIGNED PRIMARY KEY, c2 LONGTEXT);
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:287
INSERT INTO t3 VALUES (1, REPEAT('a', 550));
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:288
INSERT INTO t4 VALUES (1, REPEAT('a', 550));
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:340
INSERT INTO t2 (c1) VALUES(20000);
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:351
INSERT INTO t1 (a) VALUES(30000);
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:352
INSERT INTO t2 (c1) VALUES(40000);
--#
-- source: suite/rpl/t/rpl_applier_metrics_waits.test:379
INSERT INTO t2 VALUES (50000);
--#
-- source: suite/rpl/t/rpl_atomic_user.test:68
CREATE TABLE test.user_1
SELECT * FROM mysql.user
WHERE user != 'root' AND user NOT LIKE 'mysql.%'
ORDER BY user;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:159
CREATE TABLE test.user_2
SELECT * FROM mysql.user
WHERE user != 'root' AND user NOT LIKE 'mysql.%'
ORDER BY user;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:199
DROP TABLE test.user_1;
--#
-- source: suite/rpl/t/rpl_atomic_user.test:200
DROP TABLE test.user_2;
--#
-- source: suite/rpl/t/rpl_auto_increment_11932.test:24
CREATE TABLE `t1` (
  `id` int(10) unsigned NOT NULL auto_increment,
  `fname` varchar(100) default NULL,
  PRIMARY KEY  (`id`)
) DEFAULT CHARSET=latin1 AUTO_INCREMENT=2 ;
--#
-- source: suite/rpl/t/rpl_auto_increment_11932.test:30
INSERT INTO `t1` VALUES (1, 'blablabla');
--#
-- source: suite/rpl/t/rpl_auto_increment_11932.test:32
CREATE TABLE `t2` (
  `id` int(10) NOT NULL auto_increment,
  `comment` varchar(255) NOT NULL default '',
  PRIMARY KEY  (`id`)
) AUTO_INCREMENT=3 ;
--#
-- source: suite/rpl/t/rpl_auto_increment_11932.test:38
INSERT INTO `t2` VALUES (1, 'testtest 1');
--#
-- source: suite/rpl/t/rpl_auto_increment_11932.test:39
INSERT INTO `t2` VALUES (2, 'test 2');
--#
-- source: suite/rpl/t/rpl_auto_increment_11932.test:42
CREATE PROCEDURE simpleproc3 ()
    NOT DETERMINISTIC
    BEGIN
    INSERT INTO t1 (fname) (SELECT t2.comment FROM t2 WHERE t2.id = '1');
    INSERT INTO t1 (fname) VALUES('test');
    END
    $
DELIMITER ;$

--disable_warnings
CALL simpleproc3();
--enable_warnings

select * from t2;

TRUNCATE TABLE `t1`;
--disable_warnings
CALL simpleproc3();
--enable_warnings

select * from t1;

--source include/rpl/sync_to_replica.inc

SET SESSION sql_log_bin= 0;
call mtr.add_suppression('Unsafe statement written to the binary log using statement format since BINLOG_FORMAT = STATEMENT.');
SET SESSION sql_log_bin= 1;

use test1;
select * from t1;

connection master;
drop database test1;
--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_auto_increment_bug45679.test:16
create table ti (b int auto_increment, a int, primary key (a,b)) engine= innodb;
--#
-- source: suite/rpl/t/rpl_auto_increment_bug45679.test:17
create table ti (b int auto_increment, a int, primary key (b,a)) engine= innodb;
--#
-- source: suite/rpl/t/rpl_auto_increment_bug45679.test:21
insert into ti set b=null, a=1;
--#
-- source: suite/rpl/t/rpl_auto_increment_bug45679_myisam.test:18
create table tm (b int auto_increment, a int, primary key (a,b)) engine= myisam;
--#
-- source: suite/rpl/t/rpl_auto_increment_bug45679_myisam.test:22
insert into tm set b=null, a=1;
--#
-- source: suite/rpl/t/rpl_auto_increment_bug45679_myisam.test:26
create function multi_part_pk_with_autoinc (arg int)
returns int
begin
  insert into tm set b=null, a=arg;
  return arg;
end//
delimiter ;//

select multi_part_pk_with_autoinc (3);
--echo *** autoincrement field is not the first in PK warning must be there: ***
show warnings;

set @@binlog_format=mixed;
insert into tm set b=null, a=2;

--source include/rpl/sync_to_replica.inc

if (`select count(*) <> 3 from tm`)
{
  --echo Wrong result from SELECT on the slave side.
  select * from tm;
  --die
}



--connection master

drop table tm;
drop function multi_part_pk_with_autoinc;

--source include/rpl/sync_to_replica.inc

--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_auto_increment_update_failure.test:66
create table t2(i1 int not null auto_increment, a int, primary key(i1)) engine=innodb;
--#
-- source: suite/rpl/t/rpl_auto_increment_update_failure.test:68
CREATE FUNCTION f1_two_inserts() RETURNS INTEGER
BEGIN
   INSERT INTO t2(a) values(2);
   INSERT INTO t2(a) values(2);
   RETURN 1;
END//
delimiter ;//
begin;
insert into t1(a) values(f1_two_inserts());

connection master1;

insert into t2(a) values(4),(5);

connection master;
commit;
insert into t1(a) values(f1_two_inserts());
commit;

connection master;
--echo 
select * from t2 ORDER BY i1;

--source include/rpl/sync_to_replica.inc
connection slave;
--echo 
select * from t2 ORDER BY i1;

connection master;
drop table t1;
drop table t2;
drop function f1_two_inserts;
--source include/rpl/sync_to_replica.inc

--echo 
connection master;
create table t1(a int) engine=innodb;
create table t2(i1 int not null auto_increment, a int, b int, primary key(i1)) engine=innodb;
delimiter;
--#
-- source: suite/rpl/t/rpl_autoextend_ddl.test:23
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE from INFORMATION_SCHEMA.INNODB_TABLESPACES
  WHERE NAME like '%t1%';
--#
-- source: suite/rpl/t/rpl_autoextend_ddl.test:57
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE from INFORMATION_SCHEMA.INNODB_TABLESPACES
  WHERE NAME like '%myspace%';
--#
-- source: suite/rpl/t/rpl_autoextend_ddl.test:77
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE from INFORMATION_SCHEMA.INNODB_TABLESPACES
  WHERE NAME like '%tpart%';
--#
-- source: suite/rpl/t/rpl_autoextend_ddl.test:87
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE from INFORMATION_SCHEMA.INNODB_TABLESPACES
  WHERE NAME like '%tsubpart%';
--#
-- source: suite/rpl/t/rpl_autogen_query_multi_byte_char.test:41
PREPARE STMT FROM @s;
--#
-- source: suite/rpl/t/rpl_autoinc_lock_style.test:26
CREATE TABLE t (i INT AUTO_INCREMENT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_binlog_cache_temp_file_encryption.test:47
CREATE TABLE t1 (c1 TEXT) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_binlog_cache_temp_file_encryption.test:78
INSERT INTO t1 VALUES ("567");
--#
-- source: suite/rpl/t/rpl_binlog_cache_temp_file_encryption.test:81
INSERT INTO t1 VALUES ("789");
--#
-- source: suite/rpl/t/rpl_binlog_cache_temp_file_encryption_myisam.test:48
CREATE TABLE t2 (c2 TEXT) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_binlog_cache_temp_file_encryption_myisam.test:80
INSERT INTO t2 VALUES ("567");
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:104
CREATE TABLE t2 (a VARCHAR(16383)) Engine=InnoDB;
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:105
CREATE TABLE t4 (a VARCHAR(16383)) Engine=MyISAM;
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:194
INSERT INTO t2 VALUES ('muse');
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:256
INSERT INTO t2 VALUES (@xxx),(@yyy);
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:295
INSERT INTO t2 VALUES (@aaa), (@bbb), (@ccc);
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:317
DELETE FROM t4 WHERE a IN (@xxx, @yyy) or a <> '1';
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:332
DELETE FROM t2 WHERE a IN (@aaa, @bbb, @ccc) or a <> '1';
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:357
INSERT INTO t2 VALUES ('aaa'), ('bbb'), ('ccc'), ('ddd');
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:358
INSERT INTO t4 VALUES ('eee'), ('fff'), ('ggg'), ('hhh');
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:405
INSERT INTO t4 VALUES ('bbbbb');
--#
-- source: suite/rpl/t/rpl_binlog_errors.test:406
INSERT INTO t2 VALUES ('aaaaa');
--#
-- source: suite/rpl/t/rpl_binlog_failed_drop_table.test:40
CREATE TABLE `t1` (`ID` bigint(20) primary key) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_binlog_failed_drop_table.test:42
CREATE TABLE `t2` (`ID` bigint(20) primary key) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_binlog_failed_drop_table.test:44
CREATE TABLE `t3` (`ID` bigint(20) primary key) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_binlog_failed_drop_table.test:52
DROP TABLE IF EXISTS `db1`.`t1`;
--#
-- source: suite/rpl/t/rpl_binlog_failed_drop_table.test:62
DROP TABLE `t3`, `t1`, `t2`;
--#
-- source: suite/rpl/t/rpl_binlog_failed_drop_table_myisam.test:43
CREATE TABLE `t0` (`ID` bigint(20) primary key) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_binlog_failed_drop_table_myisam.test:56
DROP TABLE `t0`, `t1`, `t2`;
--#
-- source: suite/rpl/t/rpl_binlog_grant.test:15
create table t (s1 int) engine=innodb;
--#
-- source: suite/rpl/t/rpl_binlog_grant.test:18
insert into t values (1);
--#
-- source: suite/rpl/t/rpl_binlog_grant.test:30
insert into t values (2);
--#
-- source: suite/rpl/t/rpl_binlog_sender_packet_shrink.test:24
CREATE TABLE t1 (a TEXT(1048576));
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_history_size.test:41
CREATE TABLE test.tab1 (a INT PRIMARY KEY AUTO_INCREMENT NOT NULL);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_history_size.test:42
CREATE TABLE test.tab2 (a INT);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_history_size.test:48
INSERT INTO tab1 VALUES (NULL);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_history_size.test:57
INSERT INTO tab2 VALUES (1);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_history_size.test:66
INSERT INTO tab1 VALUES (NULL), (NULL), (NULL);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_history_size.test:93
DROP TABLE test.tab1, test.tab2;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:60
INSERT INTO `tests` (`id`, `description`, `results`) VALUES
(1,  'Writeset',                  '0 1;1 2;1 3;1 4;3 5;3 6;4 7;7 8;6 9;9 10'),
(2,  'Writeset+DDL',              '0 1;1 2;1 3;1 4;4 5;5 6;6 7;7 8;4 9;7 10;10 11;9 12;12 13'),
(3,  'Writeset+rotation',         '0 1;0 2;1 3;3 4;2 5;5 6'),
(4,  'Writeset+history',          '0 1;1 2;1 3;1 4;4 5;4 6;6 7;7 8;6 9;9 10'),
(5,  'Commit_order',              '0 1;1 2;1 3;3 4;4 5;4 6;6 7;7 8;7 9;9 10'),
(6,  'Commit_order+DDL',          '0 1;1 2;1 3;3 4;4 5;5 6;6 7;7 8;4 9;9 10;10 11;10 12;12 13'),
(7,  'Commit_order+rotation',     '0 1;0 2;2 3;3 4;3 5;5 6'),
(8,  'Commit_order+history',      '0 1;1 2;1 3;3 4;4 5;4 6;6 7;7 8;7 9;9 10');
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:116
CREATE TABLE `t1` (`id` int(11) NOT NULL, `val` int(11) NOT NULL,
      PRIMARY KEY (`id`)) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:151
CREATE TABLE `t2` (`id` int(11) NOT NULL, `val` int(11) NOT NULL) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:235
CREATE TABLE t1 (c1 int(10) NOT NULL, c2 varchar(20) NOT NULL, PRIMARY KEY (c1),
                 UNIQUE KEY (c1, c2)) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:251
CREATE TABLE t1 (c1 VARCHAR(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:267
CREATE TABLE t1 (c1 VARCHAR(20) NOT NULL PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:271
CREATE TABLE t2 (c1 BINARY(3) NOT NULL PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:291
CREATE TABLE t1 (c1 varchar(20) NOT NULL PRIMARY KEY)
ENGINE=InnoDB CHARACTER SET utf8mb3 COLLATE utf8mb3_bin;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:311
CREATE TABLE nopk (a INT);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:313
CREATE TABLE child (a INT PRIMARY KEY, FOREIGN KEY (a) REFERENCES parent(a));
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:337
INSERT INTO nopk VALUES (1);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking.test:368
DROP TABLE nopk;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_filters.test:41
CREATE TABLE nodbt1 (a INT PRIMARY KEY NOT NULL AUTO_INCREMENT);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_filters.test:42
CREATE TABLE db1t1 (a INT PRIMARY KEY NOT NULL AUTO_INCREMENT);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_filters.test:46
INSERT INTO db1t1 VALUES (NULL);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_filters.test:51
INSERT INTO nodbt1 VALUES (NULL);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_fk.test:72
CREATE TABLE parent1 (a INT NOT NULL PRIMARY KEY, b VARCHAR(50));
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_fk.test:73
CREATE TABLE parent2 (a INT NOT NULL PRIMARY KEY, b VARCHAR(50));
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_fk.test:77
INSERT INTO parent1 VALUES (1, 1), (2, 2);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_fk.test:113
INSERT INTO parent1 VALUES (3, 3);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_fk.test:128
INSERT INTO parent1 VALUEs (4, 4);
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_fk.test:149
UPDATE parent1 SET a=5 WHERE a=1;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_invisible_columns.test:14
CREATE TABLE t (a INT NOT NULL,
                b INT NOT NULL INVISIBLE,
                UNIQUE KEY(b));
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_invisible_columns.test:18
INSERT INTO t SET a = 1, b = 1;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_invisible_columns.test:20
UPDATE t SET b = 2;
--#
-- source: suite/rpl/t/rpl_binlog_transaction_dependency_tracking_with_invisible_columns.test:22
INSERT INTO t SET a = 3, b = 3;
--#
-- source: suite/rpl/t/rpl_bit.test:66
INSERT INTO test.t1  VALUES (6,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'111111',b'111110',b'110101',4,5,5,5,5,5,5,5,5,5,3,2,1);
--#
-- source: suite/rpl/t/rpl_bit.test:67
INSERT INTO  test.t1 VALUES (1,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'111111',b'000000',b'100100',4,5,5,5,5,5,5,5,5,5,3,2,1);
--#
-- source: suite/rpl/t/rpl_bit.test:68
INSERT INTO  test.t1 VALUES (2,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'000000',b'101010',b'010101',4,5,5,5,5,5,5,5,5,5,3,2,1);
--#
-- source: suite/rpl/t/rpl_bit.test:69
INSERT INTO  test.t1 VALUES (3,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'101010',b'111111',b'000000',4,5,5,5,5,5,5,5,5,5,3,2,1);
--#
-- source: suite/rpl/t/rpl_bit.test:70
INSERT INTO  test.t1 VALUES (4,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,4,5,5,5,5,5,5,5,5,5,3,2,1);
--#
-- source: suite/rpl/t/rpl_bit.test:71
INSERT INTO  test.t1 VALUES (5,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,4,5,5,5,5,5,5,5,5,5,3,2,1);
--#
-- source: suite/rpl/t/rpl_bit.test:72
INSERT INTO  test.t1 VALUES (7,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,4,5,5,5,5,5,5,5,5,5,3,2,1);
--#
-- source: suite/rpl/t/rpl_bit.test:73
INSERT INTO  test.t1 VALUES (8,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,4,5,5,5,5,5,5,5,5,5,3,2,1);
--#
-- source: suite/rpl/t/rpl_bit.test:77
SELECT  oSupp, sSuppD, GSuppDf, VNotSupp, x034 FROM test.t1;
--#
-- source: suite/rpl/t/rpl_bit.test:78
SELECT hex(bit1) FROM test.t1 ORDER BY bit1;
--#
-- source: suite/rpl/t/rpl_bit.test:79
SELECT hex(bit2) from test.t1 ORDER BY bit2;
--#
-- source: suite/rpl/t/rpl_bit.test:80
SELECT hex(bit3) from test.t1 ORDER BY bit3;
--#
-- source: suite/rpl/t/rpl_bit_npk.test:21
CREATE TABLE test.t1 (
                dummyKey INTEGER NOT NULL,
                f01 TINYINT,
                f10 TINYINT,
                f12 TINYINT,
                f15 TINYINT,
                f16 TINYINT,
                f7 TINYINT,
                f9 TINYINT,
                f29 TINYINT,
                f0 TINYINT,
                fA1 TINYINT,
                C32 TINYINT,
                A42 TINYINT,
                CA3 TINYINT,
                A044 TINYINT,
                f001 TINYINT,
                A3002 TINYINT,
                fC003 TINYINT,
                CA300 TINYINT,
                A305 TINYINT,
                CA321 TINYINT,
                r001 TINYINT,
                bit1 BIT(6),
                bit2 BIT(6),
                bit3 BIT(6),
                State1 TINYINT,
                State2 TINYINT,
                State3 TINYINT,
                State4 TINYINT,
                SubState TINYINT,
                gState TINYINT,
                oSupp TINYINT,
                tSupp TINYINT,
                sSuppD TINYINT,
                mSuppf TINYINT,
                GSuppDf TINYINT,
                VNotSupp TINYINT,
                x034 TINYINT);
--#
-- source: suite/rpl/t/rpl_bit_npk.test:62
INSERT INTO test.t1  VALUES (6,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'111111',b'111110',b'110101',4,5,5,5,5,5,5,5,5,5,3,NULL,1);
--#
-- source: suite/rpl/t/rpl_bit_npk.test:66
INSERT INTO  test.t1 VALUES (4,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'0',1,1,4,5,5,5,5,5,5,5,5,5,3,2,1);
--#
-- source: suite/rpl/t/rpl_bit_npk.test:72
UPDATE test.t1 set x034 = 50 where bit3 = b'000000';
--#
-- source: suite/rpl/t/rpl_bit_npk.test:73
UPDATE test.t1 set VNotSupp = 33 where bit1 = b'0';
--#
-- source: suite/rpl/t/rpl_bit_npk.test:74
SELECT  oSupp, sSuppD, GSuppDf, VNotSupp, x034
    FROM test.t1
    ORDER BY oSupp, sSuppD, GSuppDf, VNotSupp, x034;
--#
-- source: suite/rpl/t/rpl_bit_npk.test:77
SELECT hex(bit1) from test.t1 ORDER BY bit1;
--#
-- source: suite/rpl/t/rpl_bit_npk.test:90
CREATE TABLE test.t2 (a INT, b BIT(1));
--#
-- source: suite/rpl/t/rpl_bit_npk.test:91
INSERT INTO test.t2 VALUES (1, b'0');
--#
-- source: suite/rpl/t/rpl_bit_npk.test:92
INSERT INTO test.t2 VALUES (1, b'1');
--#
-- source: suite/rpl/t/rpl_bit_npk.test:93
UPDATE test.t2 SET a = 2 WHERE b = b'1';
--#
-- source: suite/rpl/t/rpl_bit_npk.test:95
CREATE TABLE test.t3 (a INT, b INT);
--#
-- source: suite/rpl/t/rpl_bit_npk.test:96
INSERT INTO test.t3 VALUES (1, NULL);
--#
-- source: suite/rpl/t/rpl_bit_npk.test:97
INSERT INTO test.t3 VALUES (1, 0);
--#
-- source: suite/rpl/t/rpl_bit_npk.test:98
UPDATE test.t3 SET a = 2 WHERE b = 0;
--#
-- source: suite/rpl/t/rpl_bit_npk.test:100
SELECT a, hex(b) FROM test.t2 ORDER BY a,b;
--#
-- source: suite/rpl/t/rpl_bit_npk.test:101
SELECT * FROM test.t3 ORDER BY a,b;
--#
-- source: suite/rpl/t/rpl_bit_npk.test:110
DROP TABLE IF EXISTS test.t3;
--#
-- source: suite/rpl/t/rpl_blackhole.test:26
CREATE TABLE t2 (a INT, b INT, c INT);
--#
-- source: suite/rpl/t/rpl_blackhole.test:32
INSERT INTO t2 VALUES (1,9,1), (2,9,2), (3,9,3), (4,9,4);
--#
-- source: suite/rpl/t/rpl_bug26395.test:57
CREATE TABLE tinnodb (a INT) ENGINE = INNODB;
--#
-- source: suite/rpl/t/rpl_bug26395.test:85
sync_with_master 0;
--#
-- source: suite/rpl/t/rpl_bug26395.test:132
DROP TABLE tinnodb;
--#
-- source: suite/rpl/t/rpl_bug37426.test:11
CREATE TABLE char128_utf8 (i1 INT NOT NULL, c CHAR(128) CHARACTER SET utf8mb3 NOT NULL, i2 INT NOT NULL);
--#
-- source: suite/rpl/t/rpl_bug37426.test:12
INSERT INTO char128_utf8 VALUES ( 1, "123", 1 );
--#
-- source: suite/rpl/t/rpl_bug37426.test:14
SELECT * FROM char128_utf8;
--#
-- source: suite/rpl/t/rpl_bug37426.test:21
DROP TABLE char128_utf8;
--#
-- source: suite/rpl/t/rpl_caching_sha2_password_digest_rounds.test:8
SELECT @@global.caching_sha2_password_digest_rounds;
--#
-- source: suite/rpl/t/rpl_caching_sha2_password_digest_rounds.test:10
SELECT SUBSTRING(authentication_string, 4,3) AS length FROM mysql.user WHERE user='wl_14281_7000';
--#
-- source: suite/rpl/t/rpl_caching_sha2_password_digest_rounds.test:12
SELECT user FROM information_schema.USER_ATTRIBUTES;
--#
-- source: suite/rpl/t/rpl_caching_sha2_password_multi_format_support.test:6
SELECT @@global.caching_sha2_password_storage_format INTO @saved_storage_format;
--#
-- source: suite/rpl/t/rpl_caching_sha2_password_multi_format_support.test:7
SELECT @@global.caching_sha2_password_enforce_storage_format INTO @saved_enforce_storage_format;
--#
-- source: suite/rpl/t/rpl_caching_sha2_password_multi_format_support.test:29
SELECT user, SUBSTRING(authentication_string, 1, 7) as format FROM mysql.user WHERE user IN ('arthur', 'marvin', 'zaphod', 'ford') ORDER BY user ASC;
--#
-- source: suite/rpl/t/rpl_cast.test:20
CREATE TABLE wl529 (id INT PRIMARY KEY NOT NULL AUTO_INCREMENT, bt BLOB,
                    vt VARCHAR(25), tt TEXT, ft FLOAT, it INT, itu INT
                    UNSIGNED, jt JSON, dt DOUBLE, dc DECIMAL(16,8),
                    dat DATE, yt YEAR);
--#
-- source: suite/rpl/t/rpl_cast.test:25
INSERT INTO wl529(bt, vt, tt, ft, it, itu, jt, dt, dc, dat, yt) VALUES
('string', '837498713.8472812', '8240921.0982421', 09385.82471, 1234, 12984, "3980921", 98453.8324732, 4824.89247, '2011-04-03', '2012'),
('varchar', '-494804.48724', '48744.84783', 1234.1223, -1234, 938432, "9218421", 384734.84732, 589239.948091, '2010-11-11', '2010'),
('text', '7848094.874821', '48973847.8743', 3875328.9824721, 3473, 3984013, "1", -8478.89247, -402984.8742, '1980-01-01', '1980'),
('blob', '908249214.8742', '7634109.9843040', -9824821.274921, -98347, 3814031, "8742.43", -384731.837438, -4824.89247, '1970-01-01', '1970'),
('json', '4827410.7404', '-87484.874897447', -4873284.98438, 5398432, 8549, "8392", -892472.8748931, 49852.53985, '2020-02-20', '2020');
--#
-- source: suite/rpl/t/rpl_cast.test:32
CREATE TABLE wl529_insert (f1 FLOAT, f2 VARCHAR(15), f3 TEXT, f4 BLOB, f5 FLOAT,
                           f6 FLOAT, f7 DOUBLE, f8 DOUBLE, f9 DECIMAL(65,30),
                           f10 DECIMAL, f11 DECIMAL(16, 10));
--#
-- source: suite/rpl/t/rpl_cast.test:36
INSERT INTO wl529_insert SELECT CAST(bt AS FLOAT), CAST(vt AS FLOAT), CAST(tt AS FLOAT), CAST(ft AS FLOAT), CAST(it AS FLOAT), CAST(itu AS FLOAT), CAST(jt AS FLOAT), CAST(dt AS FLOAT), CAST(dc AS FLOAT), CAST(dat AS FLOAT), CAST(yt AS FLOAT) FROM wl529;
--#
-- source: suite/rpl/t/rpl_cast.test:37
INSERT INTO wl529_insert SELECT CAST(bt AS DOUBLE), CAST(vt AS DOUBLE), CAST(tt AS DOUBLE), CAST(ft AS DOUBLE), CAST(it AS DOUBLE), CAST(itu AS DOUBLE), CAST(jt AS DOUBLE), CAST(dt AS DOUBLE), CAST(dc AS DOUBLE), CAST(dat AS DOUBLE), CAST(yt AS DOUBLE) FROM wl529;
--#
-- source: suite/rpl/t/rpl_cast.test:38
INSERT INTO wl529_insert SELECT CAST(bt AS REAL), CAST(vt AS REAL), CAST(tt AS REAL), CAST(ft AS REAL), CAST(it AS REAL), CAST(itu AS REAL), CAST(jt AS REAL), CAST(dt AS REAL), CAST(dc AS REAL), CAST(dat AS REAL), CAST(yt AS REAL) FROM wl529;
--#
-- source: suite/rpl/t/rpl_cast.test:45
SELECT * FROM wl529;
--#
-- source: suite/rpl/t/rpl_cast.test:46
SELECT * FROM wl529_insert;
--#
-- source: suite/rpl/t/rpl_cast.test:56
UPDATE wl529 SET dt = CAST(vt AS DOUBLE) WHERE id = 2;
--#
-- source: suite/rpl/t/rpl_cast.test:57
UPDATE wl529 SET dt = CAST(vt AS REAL) WHERE id = 3;
--#
-- source: suite/rpl/t/rpl_cast.test:65
SELECT * FROM wl529 WHERE id < 4;
--#
-- source: suite/rpl/t/rpl_cast.test:74
DELETE FROM wl529 WHERE CAST(vt AS DOUBLE) = dt;
--#
-- source: suite/rpl/t/rpl_cast.test:92
DROP TABLE wl529, wl529_insert;
--#
-- source: suite/rpl/t/rpl_change_master_open_temp_tables.test:29
CREATE TEMPORARY TABLE t1(a int);
--#
-- source: suite/rpl/t/rpl_change_master_to_require_table_primary_key_check.test:35
CHANGE REPLICATION SOURCE TO REQUIRE_TABLE_PRIMARY_KEY_CHECK = 1;
--#
-- source: suite/rpl/t/rpl_change_master_to_require_table_primary_key_check.test:38
CHANGE REPLICATION SOURCE TO REQUIRE_TABLE_PRIMARY_KEY_CHECK = 'ON';
--#
-- source: suite/rpl/t/rpl_change_master_to_require_table_primary_key_check.test:41
CHANGE REPLICATION SOURCE TO REQUIRE_TABLE_PRIMARY_KEY_CHECK = 0;
--#
-- source: suite/rpl/t/rpl_change_master_to_require_table_primary_key_check.test:44
CHANGE REPLICATION SOURCE TO REQUIRE_TABLE_PRIMARY_KEY_CHECK = -1;
--#
-- source: suite/rpl/t/rpl_change_master_without_stopping_slave.test:285
SOURCE_HOST= '127.0.0.1',
  SOURCE_USER= 'root',
  SOURCE_DELAY= 0,
  IGNORE_SERVER_IDS= (),
  SOURCE_SSL_CA= '',
  SOURCE_SSL_CERT= '',
  SOURCE_SSL_KEY= '',
  SOURCE_SSL_VERIFY_SERVER_CERT= 0;
--#
-- source: suite/rpl/t/rpl_charset_sjis.test:9
create table t1 (a varchar(255) character set sjis);
--#
-- source: suite/rpl/t/rpl_charset_sjis.test:16
select "--- on master ---";
--#
-- source: suite/rpl/t/rpl_charset_sjis.test:17
select hex(a) from t1 ;
--#
-- source: suite/rpl/t/rpl_charset_sjis.test:20
select "--- on slave ---";
--#
-- source: suite/rpl/t/rpl_check_constraints.test:10
CREATE TABLE t1 (f1 int primary key, CHECK(f1 < 100));
--#
-- source: suite/rpl/t/rpl_check_constraints.test:12
INSERT INTO t1 (f1) VALUES(20);
--#
-- source: suite/rpl/t/rpl_check_constraints.test:20
update t1 set f1 = 80;
--#
-- source: suite/rpl/t/rpl_check_constraints.test:29
insert into t1 values(90);
--#
-- source: suite/rpl/t/rpl_check_sql_mode_differences.test:33
CREATE TABLE t1 (
  first DOUBLE,
  gen_col TIME(1) GENERATED ALWAYS AS (`first`) VIRTUAL,
  KEY (gen_col)
) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_check_sql_mode_differences.test:68
INSERT INTO t1 (first) VALUES(1.55);
--#
-- source: suite/rpl/t/rpl_check_sql_mode_differences.test:74
DELETE FROM t1 WHERE gen_col="00:00:01.5";
--#
-- source: suite/rpl/t/rpl_colSize.test:32
a float     (47),
  b double    (143,9),
  c decimal   (65,30),
  d numeric   (4,0),
  e bit       (32),
  f char      (21),
  g varchar   (1300),
  h binary    (33),
  j varbinary (200),
  k enum      ('5','6','7', '8','9','0'),
  l set       ('1','2','3','4','5','6','7','8','9','0','11','12','13','14','15','16','17','18','19','21','22','23','24','25','26','27','28','29'),
  m TINYBLOB,
  n BLOB,
  o MEDIUMBLOB,
  p LONGBLOB,
  q TINYTEXT,
  r TEXT,
  s MEDIUMTEXT,
  t LONGTEXT
);
--#
-- source: suite/rpl/t/rpl_colSize.test:56
a float     (44),
  b double    (10,3),
  c decimal   (10,2),
  d numeric   (3,0),
  e bit       (16),
  f char      (10),
  g varchar   (100),
  h binary    (20),
  j varbinary (20),
  k enum      ('5','6','7'),
  l set       ('1','2','3','4','5','6','7','8','9','0'),
  m TINYBLOB,
  n BLOB,
  o MEDIUMBLOB,
  p LONGBLOB,
  q TINYTEXT,
  r TEXT,
  s MEDIUMTEXT,
  t LONGTEXT
);
--#
-- source: suite/rpl/t/rpl_colSize.test:137
CREATE TABLE t1 (
  a VARCHAR(50),
  b VARCHAR(100),
  c VARCHAR(300),
  d CHAR(5)
);
--#
-- source: suite/rpl/t/rpl_colSize.test:156
INSERT INTO t1 VALUES ("This is a test of col a.", 
                       "This is another test of col b.",
                       "This is a test of the large col c.",
                       "Col d");
--#
-- source: suite/rpl/t/rpl_colSize.test:187
CREATE TABLE t1 (
  a BIT(7),
  b BIT(8),
  c BIT(21),
  d BIT(11),
  e BIT(11)
);
--#
-- source: suite/rpl/t/rpl_colSize.test:199
CREATE TABLE t1 (
  a BIT(16),
  b BIT(22),
  c BIT(54),
  d BIT(25),
  e BIT(13)
);
--#
-- source: suite/rpl/t/rpl_colSize.test:210
INSERT INTO t1 VALUES (
  b'1010101',
  b'10101011',
  b'101010110101010101111',
  b'10101010101',
  b'10101011111'
  );
--#
-- source: suite/rpl/t/rpl_colSize.test:218
SELECT BIN(a), BIN(b), BIN(c), BIN(d), BIN(e) FROM t1;
--#
-- source: suite/rpl/t/rpl_colSize.test:255
CREATE TABLE t2(i INTEGER);
--#
-- source: suite/rpl/t/rpl_compress_1g.test:73
CREATE TABLE t1 (x LONGBLOB);
--#
-- source: suite/rpl/t/rpl_compress_bound.test:33
CREATE TABLE t (info TEXT, data BLOB);
--#
-- source: suite/rpl/t/rpl_compress_bound.test:38
INSERT INTO t VALUES('compressible', REPEAT('a', 1024));
--#
-- source: suite/rpl/t/rpl_compress_bound.test:39
INSERT INTO t VALUES('non-compressible', RANDOM_BYTES(1024));
--#
-- source: suite/rpl/t/rpl_conditional_comments.test:73
SELECT c1 FROM /*!99999 t1 WHEREN;


--echo #
--echo # Bug#53373 Comments are not properly removed from the
--echo #           pre-processed query buffer.
--echo #
CREATE/*!*/EVENT e1 ON SCHEDULE EVERY 10 DAY DO/*!*/SELECT 'abc';
--#
-- source: suite/rpl/t/rpl_connection_compression.test:42
CREATE TABLE algorithms (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name TEXT NOT NULL);
--#
-- source: suite/rpl/t/rpl_connection_compression.test:45
INSERT INTO algorithms(name) VALUES
  ('default'),
  ('zlib'),
  ('zstd'),
  ('uncompressed'),
  ('zlib,zstd'),
  ('zlib,uncompressed'),
  ('zstd,uncompressed'),
  ('zlib,zstd,uncompressed');
--#
-- source: suite/rpl/t/rpl_connection_compression.test:72
CREATE TABLE levels (
  id INT AUTO_INCREMENT PRIMARY KEY COMMENT 'order in which to set option',
  level TEXT NOT NULL COMMENT 'compression level',
  position INT NOT NULL COMMENT 'expected ordinal position of achieved compression'
);
--#
-- source: suite/rpl/t/rpl_connection_compression.test:80
INSERT INTO levels(level, position) VALUES

  
  ('default', 3),
  
  
  ('22', 5);
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:38
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C1';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:39
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C1';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:44
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C2';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:45
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C2';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:50
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C3';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:51
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C3';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:57
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C4';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:58
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C4';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:64
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C5';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:65
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C5';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:71
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C6';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:72
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C6';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:79
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C7';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:80
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C7';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:87
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C8';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:88
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C8';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:95
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C9';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:96
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C9';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:103
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C10';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:104
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C10';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:111
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C11';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:112
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C11';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:118
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C12';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:119
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C12';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:125
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C13';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:126
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C13';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:132
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C14';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:133
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C14';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:139
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C15';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:140
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C15';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:146
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C16';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:147
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C16';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:152
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C17';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:153
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C17';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:174
SELECT MASTER_COMPRESSION_ALGORITHM, MASTER_ZSTD_COMPRESSION_LEVEL FROM mysql.slave_master_info WHERE CHANNEL_NAME = 'C21';
--#
-- source: suite/rpl/t/rpl_connection_compression_configuration.test:175
SELECT COMPRESSION_ALGORITHM, ZSTD_COMPRESSION_LEVEL FROM performance_schema.replication_connection_configuration where CHANNEL_NAME = 'C21';
--#
-- source: suite/rpl/t/rpl_corruption.test:41
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY, b VARCHAR(10), c VARCHAR(100));
--#
-- source: suite/rpl/t/rpl_crash_safe_master.test:177
INSERT INTO t1 (a) VALUES (REPEAT('a',6144));
--#
-- source: suite/rpl/t/rpl_crash_safe_master_myisam.test:45
CREATE TABLE t2(a LONGBLOB) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_crash_safe_master_myisam.test:52
INSERT INTO t2 (a) VALUES (REPEAT('a',16384));
--#
-- source: suite/rpl/t/rpl_create_database.test:30
CREATE TABLE t1 (b int);
--#
-- source: suite/rpl/t/rpl_create_drop_temp_table.test:37
CREATE TEMPORARY TABLE temp (i INT);
--#
-- source: suite/rpl/t/rpl_deprecations.test:32
.* is deprecated and will be removed in a future release.*
;
--#
-- source: suite/rpl/t/rpl_deprecations.test:38
The syntax '--master-retry-count' is deprecated and will be removed in a future release.*
;
--#
-- source: suite/rpl/t/rpl_deprecations.test:44
The syntax 'log_slave_updates' is deprecated and will be removed in a future release. Please use log_replica_updates instead.
;
--#
-- source: suite/rpl/t/rpl_deprecations.test:73
'--sync-relay-log-info' is deprecated and will be removed in a future release.
    ;
--#
-- source: suite/rpl/t/rpl_deprecations.test:82
'@@binlog_format' is deprecated and will be removed in a future release.
    '@@sync_relay_log_info' is deprecated and will be removed in a future release.
    ;
--#
-- source: suite/rpl/t/rpl_deprecations.test:93
'binlog_format' is deprecated and will be removed in a future release.
;
--#
-- source: suite/rpl/t/rpl_different_index_master_slave.test:29
CREATE TABLE t1 (a INT, b INT, PRIMARY KEY(b));
--#
-- source: suite/rpl/t/rpl_different_index_master_slave.test:32
CREATE TABLE t1 (a INT, b INT NOT NULL, UNIQUE KEY(b), PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_different_index_master_slave.test:52
DELETE FROM t1 WHERE b != 0 ORDER BY b DESC;
--#
-- source: suite/rpl/t/rpl_do_db_per_channel_filter.test:66
INSERT INTO t1 values(23);
--#
-- source: suite/rpl/t/rpl_do_db_per_channel_filter.test:71
INSERT INTO t2 values(23);
--#
-- source: suite/rpl/t/rpl_drop_db.test:15
CREATE TABLE test1.t1 (n INT);
--#
-- source: suite/rpl/t/rpl_drop_db.test:16
INSERT INTO test1.t1 VALUES(1);
--#
-- source: suite/rpl/t/rpl_drop_db.test:20
CREATE TABLE test1.t2 (n INT);
--#
-- source: suite/rpl/t/rpl_drop_db.test:21
CREATE TABLE test1.t3 (n INT);
--#
-- source: suite/rpl/t/rpl_drop_db.test:47
CREATE TABLE test1.t5(n INT) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_drop_db.test:65
INSERT INTO t1 VALUES (1234);
--#
-- source: suite/rpl/t/rpl_drop_db_fail.test:19
CREATE TABLE a(id INT);
--#
-- source: suite/rpl/t/rpl_drop_db_fail.test:20
CREATE VIEW v AS SELECT * FROM a;
--#
-- source: suite/rpl/t/rpl_drop_db_fail.test:21
CREATE TABLE table_father(id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(20)) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_drop_db_fail.test:26
CREATE TABLE table_child(id INT PRIMARY KEY, info VARCHAR(20), father_id INT) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_drop_temp_tbl_with_rewrite_db.test:38
CREATE TEMPORARY TABLE t1(id int);
--#
-- source: suite/rpl/t/rpl_drop_view.test:9
drop view if exists v1, v2, v3, not_exist_view;
--#
-- source: suite/rpl/t/rpl_drop_view.test:13
create table t3 (c int);
--#
-- source: suite/rpl/t/rpl_drop_view.test:16
create view v3 as select * from t3;
--#
-- source: suite/rpl/t/rpl_drop_view.test:18
drop view not_exist_view;
--#
-- source: suite/rpl/t/rpl_drop_view.test:20
drop view v1, not_exist_view;
--#
-- source: suite/rpl/t/rpl_dual_pos_advance.test:31
create table t2 (n int);
--#
-- source: suite/rpl/t/rpl_dual_pos_advance.test:38
create table t3 (n int) engine=innodb;
--#
-- source: suite/rpl/t/rpl_dual_pos_advance.test:44
insert into t3 values(@a);
--#
-- source: suite/rpl/t/rpl_dual_pos_advance.test:50
insert into t3 values(2);
--#
-- source: suite/rpl/t/rpl_dual_pos_advance.test:53
insert into t3 values(4);
--#
-- source: suite/rpl/t/rpl_dual_pos_advance.test:88
create table t4 (n int);
--#
-- source: suite/rpl/t/rpl_dual_pos_advance.test:89
create table t5 (n int);
--#
-- source: suite/rpl/t/rpl_dual_pos_advance.test:90
create table t6 (n int);
--#
-- source: suite/rpl/t/rpl_dual_pos_advance.test:103
drop table t1, t2, t3, t4, t5, t6;
--#
-- source: suite/rpl/t/rpl_dump_thread_heartbeat_stress.test:45
CREATE TABLE test.t(a INT);
--#
-- source: suite/rpl/t/rpl_err_ignoredtable.test:22
create table t1 (a int primary key) engine = myisam;
--#
-- source: suite/rpl/t/rpl_err_ignoredtable.test:23
create table t4 (a int primary key);
--#
-- source: suite/rpl/t/rpl_err_ignoredtable.test:35
insert into t4 values (1),(2);
--#
-- source: suite/rpl/t/rpl_err_ignoredtable.test:41
SELECT * FROM test.t4 ORDER BY a;
--#
-- source: suite/rpl/t/rpl_err_ignoredtable.test:56
create table t2 (a int primary key) engine = myisam;
--#
-- source: suite/rpl/t/rpl_err_ignoredtable.test:81
insert into t4 values (3),(4);
--#
-- source: suite/rpl/t/rpl_error_on_multiple_row_update.test:35
CREATE TABLE t1 (a INT UNIQUE KEY, b JSON);
--#
-- source: suite/rpl/t/rpl_error_on_multiple_row_update.test:36
INSERT INTO t1 VALUES (1, '{ "long string": "long string", "x": 2}');
--#
-- source: suite/rpl/t/rpl_error_on_multiple_row_update.test:49
INSERT INTO t2 VALUES (f());
--#
-- source: suite/rpl/t/rpl_eventlog_psi_memory.test:61
UPDATE t1 SET c1 = 10;
--#
-- source: suite/rpl/t/rpl_events.test:20
CREATE TABLE t28953 (a INT);
--#
-- source: suite/rpl/t/rpl_events.test:23
CREATE EVENT event1 ON SCHEDULE EVERY 1 YEAR
DO BEGIN
	select * from t28953;
END;|
DELIMITER ;|

ALTER EVENT event1 RENAME TO event2;

--source include/rpl/sync_to_replica.inc

connection master;

DROP EVENT event2;







CREATE TABLE test.t1(details CHAR(30));

CREATE EVENT /*!50000 event44331_1 */
  ON SCHEDULE AT CURRENT_TIMESTAMP
  ON COMPLETION PRESERVE DISABLE
  DO INSERT INTO test.t1 VALUES('event event44331_1 fired - no definer');

CREATE DEFINER=CURRENT_USER /*!50000 EVENT event44331_2 */
  ON SCHEDULE AT CURRENT_TIMESTAMP
  ON COMPLETION PRESERVE DISABLE
  DO INSERT INTO test.t1 VALUES('event event44331_2 fired - DEFINER=CURRENT_USER');
            
CREATE DEFINER=CURRENT_USER() EVENT event44331_3
  ON SCHEDULE AT CURRENT_TIMESTAMP
  ON COMPLETION PRESERVE DISABLE
  DO INSERT INTO test.t1 VALUES('event event44331_3 fired - DEFINER=CURRENT_USER() function');

DELIMITER;
--#
-- source: suite/rpl/t/rpl_events.test:61
CREATE /*!50000 DEFINER='user44331' */ EVENT event44331_4
  ON SCHEDULE AT CURRENT_TIMESTAMP
  ON COMPLETION PRESERVE DISABLE
  DO INSERT INTO test.t1 VALUES('event event44331_4 fired - DEFINER=user1');


  SELECT 'ABC';
  SELECT '123'|
DELIMITER ;|

--echo 
select EVENT_SCHEMA, EVENT_NAME, DEFINER from information_schema.events
  where EVENT_NAME='event44331_1';
select EVENT_SCHEMA, EVENT_NAME, DEFINER from information_schema.events
  where EVENT_NAME='event44331_2';
select EVENT_SCHEMA, EVENT_NAME, DEFINER from information_schema.events
  where EVENT_NAME='event44331_3';
select EVENT_SCHEMA, EVENT_NAME, DEFINER from information_schema.events
  where EVENT_NAME='event44331_4';

--source include/rpl/sync_to_replica.inc
connection slave;
--echo 
select EVENT_SCHEMA, EVENT_NAME, DEFINER from information_schema.events
  where EVENT_NAME='event44331_1';
select EVENT_SCHEMA, EVENT_NAME, DEFINER from information_schema.events
  where EVENT_NAME='event44331_2';
select EVENT_SCHEMA, EVENT_NAME, DEFINER from information_schema.events
  where EVENT_NAME='event44331_3';
select EVENT_SCHEMA, EVENT_NAME, DEFINER from information_schema.events
  where EVENT_NAME='event44331_4';

connection master;
SET @@global.event_scheduler= @old_event_scheduler;
DROP TABLE t28953;
DROP TABLE t1;
DROP EVENT event44331_1;
DROP EVENT event44331_2;
DROP EVENT event44331_3;
DROP EVENT event44331_4;
--source include/rpl/sync_to_replica.inc


connection master;
DELIMITER \\;
CREATE EVENT event1 ON SCHEDULE EVERY 100 SECOND STARTS '2000-01-01 00:00:00'
ON COMPLETION PRESERVE ENABLE DO
BEGIN
   SET @dummy = 100;
END\\


CREATE PROCEDURE proc1()
BEGIN
  DECLARE dummy INT UNSIGNED;
  SET dummy = 100;
  ALTER EVENT EVENT1 ON SCHEDULE EVERY dummy SECOND
  STARTS '2000-01-01 00:00:00' ENABLE;
END \\

DELIMITER ;\\

CALL proc1();
--source include/rpl/sync_to_replica.inc


connection master;
DROP EVENT event1;
DROP PROCEDURE proc1;






connection master;
call mtr.add_suppression("Unsafe statement written to the binary log");
--disable_warnings
set @secs=100;
DELIMITER;
--#
-- source: suite/rpl/t/rpl_events.test:141
CREATE EVENT EVENT_WITH_SYSDATE_AND_VARIABLES
ON SCHEDULE EVERY @secs MINUTE STARTS sysdate()
ON COMPLETION PRESERVE
DO BEGIN
DECLARE EXIT HANDLER FOR SQLEXCEPTION
SELECT CONCAT('SAMPLE MSG');
END |

ALTER EVENT EVENT_WITH_SYSDATE_AND_VARIABLES
ON SCHEDULE
EVERY @secs HOUR
STARTS sysdate() |

DROP EVENT EVENT_WITH_SYSDATE_AND_VARIABLES |
--enable_warnings
DELIMITER ;|
--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_explicit_defaults_timestamp_generated_not_null.test:43
CREATE TABLE `t` (
 `id_col` int NOT NULL AUTO_INCREMENT,
 `datetime_col` datetime(6) DEFAULT NULL,
 `timestamp_col2` timestamp(6) GENERATED ALWAYS AS (`datetime_col`) STORED NOT NULL, PRIMARY KEY (`id_col`)
);
--#
-- source: suite/rpl/t/rpl_explicit_defaults_timestamp_generated_not_null.test:49
insert ignore into t(datetime_col) values(NULL);
--#
-- source: suite/rpl/t/rpl_explicit_undo_tablespaces.test:20
SELECT name,space_type,state
       FROM INFORMATION_SCHEMA.INNODB_TABLESPACES
       WHERE space_type = 'Undo' ORDER BY name;
--#
-- source: suite/rpl/t/rpl_explicit_undo_tablespaces.test:94
CREATE TABLE tab2(c1 int , c2 varchar(10)) Engine=InnoDB;
--#
-- source: suite/rpl/t/rpl_explicit_undo_tablespaces.test:97
CREATE INDEX ix2 ON tab2(c2) ;
--#
-- source: suite/rpl/t/rpl_explicit_undo_tablespaces.test:159
DROP table tab2;
--#
-- source: suite/rpl/t/rpl_extra_row_data.test:28
create table raw_data(txt varchar(1000));
--#
-- source: suite/rpl/t/rpl_extra_row_data.test:36
select replace(txt, '\r', '') from raw_data where txt like '%### Extra row ndb info: data_format:%' order by txt;
--#
-- source: suite/rpl/t/rpl_extra_row_data.test:38
drop table raw_data;
--#
-- source: suite/rpl/t/rpl_extra_row_data.test:41
INSERT INTO t1 SELECT a+10 FROM t1;
--#
-- source: suite/rpl/t/rpl_extra_row_data.test:42
INSERT INTO t1 SELECT a+20 FROM t1;
--#
-- source: suite/rpl/t/rpl_extra_row_data.test:43
INSERT INTO t1 SELECT a+40 FROM t1;
--#
-- source: suite/rpl/t/rpl_extra_row_data.test:45
UPDATE t1 SET a = a+1;
--#
-- source: suite/rpl/t/rpl_extra_row_data.test:54
DELETE FROM t1 WHERE a > 390;
--#
-- source: suite/rpl/t/rpl_filter_rewrite_db_dynamic.test:29
SELECT * from db1.t1;
--#
-- source: suite/rpl/t/rpl_filter_warnings.test:34
CREATE TABLE t2 (c1 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_filter_warnings.test:38
INSERT INTO test.t2 VALUES (100);
--#
-- source: suite/rpl/t/rpl_filter_warnings.test:39
INSERT INTO test.t2 VALUES (200);
--#
-- source: suite/rpl/t/rpl_filter_warnings.test:40
INSERT INTO test.t2 VALUES (300);
--#
-- source: suite/rpl/t/rpl_filter_wild_tables_dynamic.test:26
CREATE TABLE a1 (a INT);
--#
-- source: suite/rpl/t/rpl_filter_wild_tables_dynamic.test:29
CREATE TABLE b1 (a INT);
--#
-- source: suite/rpl/t/rpl_filter_wild_tables_dynamic.test:32
CREATE TABLE c1 (a INT);
--#
-- source: suite/rpl/t/rpl_filter_wild_tables_dynamic.test:34
INSERT INTO a1 VALUES (1);
--#
-- source: suite/rpl/t/rpl_filter_wild_tables_dynamic.test:35
INSERT INTO b1 VALUES (2);
--#
-- source: suite/rpl/t/rpl_filter_wild_tables_dynamic.test:36
INSERT INTO c1 VALUES (3);
--#
-- source: suite/rpl/t/rpl_filter_wild_tables_dynamic.test:72
DROP TABLE IF EXISTS a1,b1,c1;
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:47
SELECT FILTER_NAME, FILTER_RULE, CONFIGURED_BY FROM performance_schema.replication_applier_global_filters ORDER BY FILTER_NAME;
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:49
SELECT FILTER_NAME, FILTER_RULE, CONFIGURED_BY, COUNTER FROM performance_schema.replication_applier_filters ORDER BY FILTER_NAME;
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:56
CREATE TABLE test.t1 (a INT);
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:58
CREATE TABLE test.itable (a INT);
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:59
CREATE TABLE test.itable2 (a INT);
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:68
UPDATE test.t1 SET a=2 WHERE a=1;
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:71
UPDATE db1.t1 SET a=2 WHERE a=1;
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:73
INSERT INTO nodb.t1 VALUES (1);
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:75
INSERT INTO test.itable VALUES (1);
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:76
INSERT INTO test.itable2 SELECT * FROM nodb.t1;
--#
-- source: suite/rpl/t/rpl_filters_check_counter.test:92
DROP TABLE IF EXISTS test.t1, test.t2, test.itable, test.itable2;
--#
-- source: suite/rpl/t/rpl_filters_reset_slave_cmds.test:54
SELECT FILTER_NAME, FILTER_RULE, CONFIGURED_BY, COUNTER FROM performance_schema.replication_applier_filters WHERE CHANNEL_NAME='ch1' ORDER BY FILTER_NAME;
--#
-- source: suite/rpl/t/rpl_filters_reset_slave_cmds.test:94
SELECT FILTER_NAME, FILTER_RULE, CONFIGURED_BY, COUNTER FROM performance_schema.replication_applier_filters WHERE CHANNEL_NAME='' ORDER BY FILTER_NAME;
--#
-- source: suite/rpl/t/rpl_filters_reset_slave_cmds.test:129
SELECT CHANNEL_NAME, FILTER_NAME, FILTER_RULE, CONFIGURED_BY, COUNTER FROM performance_schema.replication_applier_filters ORDER BY FILTER_NAME;
--#
-- source: suite/rpl/t/rpl_flush_log_after_sync_stage.test:37
CREATE TABLE t1(c1 INT) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_flushlog_loop.test:21
CREATE TABLE t1 (a INT KEY) ENGINE= MyISAM;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:20
CREATE TABLE bitwise_table(id INT PRIMARY KEY NOT NULL AUTO_INCREMENT, vbin1 VARBINARY(32), vbin2 VARBINARY(32));
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:22
INSERT INTO bitwise_table(vbin1, vbin2) VALUES
(x'59', x'6a'),
(x'5939', x'6ac3'),
(x'5939a998', x'6ac35d2a'),
(x'5939a99861154f35', x'6ac35d2a3ab34bda'),
(x'5939a99861154f3587d5440618e9b28b', x'6ac35d2a3ab34bda8ac412ea0141852c'),
(x'5939a99861154f3587d5440618e9b28b166181c5ca514ab1b8e9c970ae5e421a', x'6ac35d2a3ab34bda8ac412ea0141852c3c8e38bb19934a7092a40bb19db13a80'),
(x'5939a99861154f3587d5440618e9b28b', x'8ac412ea0141852c'),
(x'5939a99861154f35', x'6ac35d2a3ab34bda8ac412ea0141852c');
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:33
INSERT INTO bitwise_table(vbin1, vbin2)
SELECT (vbin1 & vbin2) , (vbin1 | vbin2) FROM bitwise_table WHERE id <= 6;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:36
INSERT INTO bitwise_table(vbin1, vbin2)
SELECT (vbin1 ^ vbin2) , ( ~ vbin1 ) FROM bitwise_table WHERE id <= 6;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:39
INSERT INTO bitwise_table(vbin1, vbin2)
SELECT (vbin1 >> 4 ) , ( vbin2 << 3 ) FROM bitwise_table WHERE id <= 6;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:42
INSERT INTO bitwise_table(vbin1, vbin2)
SELECT (vbin1 ^ x'6ac3'), (vbin2 & x'5939') FROM bitwise_table WHERE id = 2;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:47
INSERT INTO bitwise_table(vbin1, vbin2)
SELECT (vbin1 & vbin2) , (vbin1 | vbin2) FROM bitwise_table WHERE id = 7;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:55
SELECT HEX(vbin1), BIT_COUNT(vbin1), HEX(vbin2), BIT_COUNT(vbin2) FROM bitwise_table;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:57
SELECT (vbin1 | NULL ), (vbin2 & NULL) FROM bitwise_table;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:59
SELECT HEX(vbin1), HEX(BIT_AND(vbin1)), HEX(BIT_OR(vbin1)), HEX(BIT_XOR(vbin1)), BIT_COUNT(vbin1)  FROM bitwise_table GROUP BY id;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:61
SELECT HEX(vbin2), HEX(BIT_AND(vbin2)), HEX(BIT_OR(vbin2)), HEX(BIT_XOR(vbin2)), BIT_COUNT(vbin2)  FROM bitwise_table GROUP BY id;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:71
UPDATE bitwise_table SET vbin1 = (vbin1 | vbin2) WHERE id <= 6;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:72
UPDATE bitwise_table SET vbin2 = (vbin1 & vbin2) WHERE id <= 6;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:79
SELECT HEX(vbin1), HEX(vbin2) FROM bitwise_table WHERE id <= 6;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:87
UPDATE bitwise_table SET vbin1 = (vbin1 ^ vbin2) WHERE id <= 6;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:88
UPDATE bitwise_table SET vbin2 = (~ vbin1) WHERE id <= 6;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:105
DELETE FROM bitwise_table WHERE BIT_COUNT(vbin1) <= 8;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:112
SELECT HEX(vbin1), HEX(vbin2) FROM bitwise_table;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:123
DROP TABLE bitwise_table;
--#
-- source: suite/rpl/t/rpl_func_bitwise_ops.test:131
SELECT * FROM bitwise_table;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:24
CREATE TABLE uuid_table ( pkey INT NOT NULL PRIMARY KEY AUTO_INCREMENT, bin BINARY(16), vbn VARBINARY(16), tbl TINYBLOB, ttx TINYTEXT CHARACTER SET binary, blb BLOB );
--#
-- source: suite/rpl/t/rpl_func_uuid.test:28
INSERT INTO uuid_table VALUES( NULL, UUID_TO_BIN('12345678123456781234567812345678'),
                               UUID_TO_BIN('12345678123456781234567812345678'),
                               UUID_TO_BIN('12345678123456781234567812345678'),
                               UUID_TO_BIN('12345678123456781234567812345678'),
                               UUID_TO_BIN('12345678123456781234567812345678'));
--#
-- source: suite/rpl/t/rpl_func_uuid.test:34
INSERT INTO uuid_table VALUES( NULL, UUID_TO_BIN('12345678-1234-5678-1234-567812345678'),
                               UUID_TO_BIN('12345678-1234-5678-1234-567812345678'),
                               UUID_TO_BIN('12345678-1234-5678-1234-567812345678'),
                               UUID_TO_BIN('12345678-1234-5678-1234-567812345678'),
                               UUID_TO_BIN('12345678-1234-5678-1234-567812345678'));
--#
-- source: suite/rpl/t/rpl_func_uuid.test:40
INSERT INTO uuid_table VALUES( NULL, UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7}'),
                               UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7}'),
                               UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7}'),
                               UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7}'),
                               UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7}'));
--#
-- source: suite/rpl/t/rpl_func_uuid.test:49
INSERT INTO uuid_table(bin) VALUES ( UUID_TO_BIN('{c8eb4b15cb09-48bb-bbb2-e6a0b6b4d5c7}'));
--#
-- source: suite/rpl/t/rpl_func_uuid.test:51
INSERT INTO uuid_table(bin) VALUES ( UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c76}'));
--#
-- source: suite/rpl/t/rpl_func_uuid.test:53
INSERT INTO uuid_table(bin) VALUES ( UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c}'));
--#
-- source: suite/rpl/t/rpl_func_uuid.test:55
INSERT INTO uuid_table(bin) VALUES ( UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2e6-a0b6b4d5c7}'));
--#
-- source: suite/rpl/t/rpl_func_uuid.test:57
INSERT INTO uuid_table(bin) VALUES ( UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d}5c7'));
--#
-- source: suite/rpl/t/rpl_func_uuid.test:64
SELECT BIN_TO_UUID(bin) AS a, BIN_TO_UUID(vbn) AS b, BIN_TO_UUID(tbl) AS c, BIN_TO_UUID(ttx) AS d, BIN_TO_UUID(blb) AS e
FROM uuid_table
WHERE pkey <= 2;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:68
SELECT HEX(UUID_TO_BIN(BIN_TO_UUID(bin, TRUE))) AS a, BIN_TO_UUID(vbn, TRUE) AS b, HEX(UUID_TO_BIN(BIN_TO_UUID(tbl, TRUE))) AS c, BIN_TO_UUID(ttx, IS_UUID(BIN_TO_UUID(ttx))) AS d, HEX(UUID_TO_BIN(BIN_TO_UUID(blb, FALSE))) AS e
FROM uuid_table
WHERE pkey = 3;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:72
SELECT IS_UUID(BIN_TO_UUID(bin)) AS a, IS_UUID(BIN_TO_UUID(vbn)) AS b, IS_UUID(BIN_TO_UUID(tbl)) AS c, IS_UUID(BIN_TO_UUID(ttx)) AS d, IS_UUID(BIN_TO_UUID(blb)) AS e
FROM uuid_table
WHERE pkey <= 3;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:85
UPDATE uuid_table SET bin = (UUID_TO_BIN('c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7', IS_UUID('12345678-1234-5678-1234-567812345678')))
WHERE pkey = 1;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:93
SELECT HEX(UUID_TO_BIN(BIN_TO_UUID(bin))), BIN_TO_UUID(vbn), HEX(UUID_TO_BIN(BIN_TO_UUID(tbl))), BIN_TO_UUID(ttx), HEX(UUID_TO_BIN(BIN_TO_UUID(blb)))
FROM uuid_table
WHERE pkey = 1;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:105
DELETE FROM uuid_table WHERE blb = UUID_TO_BIN('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7}');
--#
-- source: suite/rpl/t/rpl_func_uuid.test:112
SELECT * FROM uuid_table WHERE pkey = 3;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:122
CREATE TABLE invalid_uuid ( pkey INT NOT NULL PRIMARY KEY AUTO_INCREMENT, col VARCHAR(50) );
--#
-- source: suite/rpl/t/rpl_func_uuid.test:124
INSERT into invalid_uuid VALUES ( NULL, '1234567812345678123456781234567' ),
                      ( NULL, '1234-5678-1234-567812345678-12345678' ),
                      ( NULL, '123456781234567812345678123456789' ),
                      ( NULL, '12345678-1234-5678-1234567812345678' ),
                      ( NULL, '{123456781234567812345678123456}78' );
--#
-- source: suite/rpl/t/rpl_func_uuid.test:137
SELECT BIN_TO_UUID(UNHEX(col)) FROM invalid_uuid;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:147
CREATE TABLE uuid_gencol (col1 VARCHAR(100), gcol2 BINARY(16) AS (UUID_TO_BIN(col1)) VIRTUAL, INDEX(gcol2));
--#
-- source: suite/rpl/t/rpl_func_uuid.test:149
INSERT INTO uuid_gencol (col1) VALUES
('{12345678-1234-5678-1234-567812345678}'),
('12345679123456781234567812345678'),
('12345670-1234-5678-1234-567812345678');
--#
-- source: suite/rpl/t/rpl_func_uuid.test:159
EXPLAIN SELECT * FROM uuid_gencol WHERE gcol2=x'12345679123456781234567812345678';
--#
-- source: suite/rpl/t/rpl_func_uuid.test:160
SELECT col1, BIN_TO_UUID(gcol2) FROM uuid_gencol WHERE gcol2=x'12345679123456781234567812345678';
--#
-- source: suite/rpl/t/rpl_func_uuid.test:162
EXPLAIN SELECT * FROM uuid_gencol WHERE UUID_TO_BIN(col1)=x'12345679123456781234567812345678';
--#
-- source: suite/rpl/t/rpl_func_uuid.test:163
SELECT col1, HEX(UUID_TO_BIN(BIN_TO_UUID(gcol2))) FROM uuid_gencol WHERE UUID_TO_BIN(col1)=x'12345679123456781234567812345678';
--#
-- source: suite/rpl/t/rpl_func_uuid.test:173
DROP TABLE uuid_table;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:174
DROP TABLE invalid_uuid;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:175
DROP TABLE uuid_gencol;
--#
-- source: suite/rpl/t/rpl_func_uuid.test:184
SELECT * FROM uuid_table;
--#
-- source: suite/rpl/t/rpl_function_defaults.test:12
SELECT CURRENT_TIMESTAMP;
--#
-- source: suite/rpl/t/rpl_function_defaults.test:22
CREATE TABLE t1 (
  a TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  b TIMESTAMP(1) NOT NULL DEFAULT CURRENT_TIMESTAMP(1),
  c TIMESTAMP(2) NOT NULL DEFAULT CURRENT_TIMESTAMP(2),
  d TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  e TIMESTAMP(4) NOT NULL DEFAULT CURRENT_TIMESTAMP(4),
  f TIMESTAMP(5) NOT NULL DEFAULT CURRENT_TIMESTAMP(5),
  g TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  h DATETIME     DEFAULT CURRENT_TIMESTAMP,
  i DATETIME(1)  DEFAULT CURRENT_TIMESTAMP(1),
  j DATETIME(2)  DEFAULT CURRENT_TIMESTAMP(2),
  k DATETIME(3)  DEFAULT CURRENT_TIMESTAMP(3),
  l DATETIME(4)  DEFAULT CURRENT_TIMESTAMP(4),
  m DATETIME(5)  DEFAULT CURRENT_TIMESTAMP(5),
  n DATETIME(6)  DEFAULT CURRENT_TIMESTAMP(6),
  o INT
);
--#
-- source: suite/rpl/t/rpl_function_defaults.test:40
INSERT INTO t1 ( o ) VALUES ( 1 );
--#
-- source: suite/rpl/t/rpl_function_defaults.test:44
CREATE TABLE t2 (
  a TIMESTAMP    NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP,
  b TIMESTAMP(1) NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP(1),
  c TIMESTAMP(2) NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP(2),
  d TIMESTAMP(3) NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP(3),
  e TIMESTAMP(4) NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP(4),
  f TIMESTAMP(5) NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP(5),
  g TIMESTAMP(6) NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE CURRENT_TIMESTAMP(6),
  h DATETIME     ON UPDATE CURRENT_TIMESTAMP,
  i DATETIME(1)  ON UPDATE CURRENT_TIMESTAMP(1),
  j DATETIME(2)  ON UPDATE CURRENT_TIMESTAMP(2),
  k DATETIME(3)  ON UPDATE CURRENT_TIMESTAMP(3),
  l DATETIME(4)  ON UPDATE CURRENT_TIMESTAMP(4),
  m DATETIME(5)  ON UPDATE CURRENT_TIMESTAMP(5),
  n DATETIME(6)  ON UPDATE CURRENT_TIMESTAMP(6),
  o INT
);
--#
-- source: suite/rpl/t/rpl_function_defaults.test:62
INSERT INTO t2 ( o ) VALUES ( 1 );
--#
-- source: suite/rpl/t/rpl_function_defaults.test:81
UPDATE t1 SET o = 2;
--#
-- source: suite/rpl/t/rpl_function_defaults.test:82
UPDATE t2 SET o = 2;
--#
-- source: suite/rpl/t/rpl_functional_index.test:7
INSERT INTO t1 VALUES (-12);
--#
-- source: suite/rpl/t/rpl_functional_index.test:23
EXPLAIN SELECT col1 FROM t1 WHERE ABS(col1) = 12;
--#
-- source: suite/rpl/t/rpl_functional_index.test:74
CREATE TABLE t1 (col1 INT, UNIQUE INDEX idx ((col1 + col1)));
--#
-- source: suite/rpl/t/rpl_functional_index.test:83
INSERT INTO t1 (col1) VALUES (1), (2);
--#
-- source: suite/rpl/t/rpl_functional_index.test:93
INSERT INTO t1 (col1) VALUES (3), (4);
--#
-- source: suite/rpl/t/rpl_functional_index.test:94
SELECT col1 FROM t1;
--#
-- source: suite/rpl/t/rpl_functional_index.test:106
CREATE TABLE t(a INT, b INT, UNIQUE INDEX c ((a + b)));
--#
-- source: suite/rpl/t/rpl_functional_index.test:107
INSERT INTO t VALUES (1, 2);
--#
-- source: suite/rpl/t/rpl_functional_index.test:108
INSERT INTO t VALUES (2, 3);
--#
-- source: suite/rpl/t/rpl_functional_index.test:109
INSERT INTO t VALUES (3, 4);
--#
-- source: suite/rpl/t/rpl_functional_index.test:112
SELECT a, b FROM t;
--#
-- source: suite/rpl/t/rpl_functional_index.test:114
UPDATE t SET b = 5 WHERE b - a = 1;
--#
-- source: suite/rpl/t/rpl_functional_index.test:124
CREATE TABLE t (a INT, b INT, INDEX c ((a + b)));
--#
-- source: suite/rpl/t/rpl_functional_index.test:125
INSERT INTO t VALUES (3, 5);
--#
-- source: suite/rpl/t/rpl_functional_index.test:127
INSERT INTO t VALUES (2, 7);
--#
-- source: suite/rpl/t/rpl_functional_index.test:129
UPDATE t SET a = 4 WHERE a + b = 3;
--#
-- source: suite/rpl/t/rpl_functional_index.test:134
UPDATE t SET a = 9 WHERE a + b = 8;
--#
-- source: suite/rpl/t/rpl_functional_index.test:168
CREATE TABLE t (a INT, INDEX ((a+1)));
--#
-- source: suite/rpl/t/rpl_functional_index.test:169
ALTER TABLE t ADD COLUMN b INT;
--#
-- source: suite/rpl/t/rpl_functional_index.test:173
CREATE TABLE t (a INT, b INT, INDEX ((a+1)));
--#
-- source: suite/rpl/t/rpl_functional_index.test:199
INSERT INTO t1 VALUES(1,'[1046, 2995]',1);
--#
-- source: suite/rpl/t/rpl_general_log.test:18
CREATE TABLE t1 (i int NOT NULL PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_generated_invisible_primary_key_on_replica.test:132
CREATE TABLE t3(a int);
--#
-- source: suite/rpl/t/rpl_generated_invisible_primary_key_on_replica.test:178
ALTER TABLE t4 RENAME COLUMN a TO my_row_id;
--#
-- source: suite/rpl/t/rpl_generated_invisible_primary_key_on_replica.test:191
CREATE TABLE t5(a int);
--#
-- source: suite/rpl/t/rpl_generated_invisible_primary_key_on_replica.test:211
CREATE TABLE t6 (my_row_id TEXT);
--#
-- source: suite/rpl/t/rpl_generated_invisible_primary_key_on_replica.test:249
Replica SQL for channel .*: Worker .* failed executing transaction .* at .*, end_log_pos .* Error 'Duplicate column name 'my_row_id''
Replica SQL for channel .*: Worker .* failed executing transaction .* at .*, end_log_pos .* Error 'Multiple primary key defined' on query.
Replica SQL for channel .*: Worker .* failed executing transaction .* at .*, end_log_pos .* Error 'Failed to generate invisible primary key. Column 'my_row_id' already exists.'
Replica SQL for channel .*: ... The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.
Replica SQL for channel '': Error 'Duplicate column name 'my_row_id'' on query.
Replica: Duplicate column name 'my_row_id' Error_code:
Replica SQL for channel '': Error 'Multiple primary key defined' on query.
Replica: Multiple primary key defined Error_code:
Replica SQL for channel '': Error 'Failed to generate invisible primary key. Column 'my_row_id' already exists.'
Replica: Failed to generate invisible primary key. Column 'my_row_id' already exists.
;
--#
-- source: suite/rpl/t/rpl_geometry.test:8
create table t1(a varchar(100),
       	        b multipoint not null,
		c varchar(256));
--#
-- source: suite/rpl/t/rpl_geometry.test:12
insert into t1 set
       a='hello',
       b=ST_GeomFromText('multipoint(1 1)'),
       c='geometry';
--#
-- source: suite/rpl/t/rpl_geometry.test:17
create table t2 (a int(11) not null auto_increment primary key,
       	     	 b geometrycollection default null,
		 c decimal(10,0));
--#
-- source: suite/rpl/t/rpl_geometry.test:21
insert into t2(c) values (null);
--#
-- source: suite/rpl/t/rpl_get_lock.test:11
dirty_close master;
--#
-- source: suite/rpl/t/rpl_get_lock.test:15
select release_lock("lock");
--#
-- source: suite/rpl/t/rpl_get_lock.test:36
select is_free_lock("lock"), is_used_lock("lock") = connection_id();
--#
-- source: suite/rpl/t/rpl_get_lock.test:37
explain select is_free_lock("lock"), is_used_lock("lock");
--#
-- source: suite/rpl/t/rpl_get_lock.test:39
select is_free_lock("lock2");
--#
-- source: suite/rpl/t/rpl_gipk_on_replica_only.test:81
INSERT INTO t1 VALUES (1, 10);
--#
-- source: suite/rpl/t/rpl_gipk_on_replica_only.test:82
INSERT INTO t1 VALUES (2, 20);
--#
-- source: suite/rpl/t/rpl_gipk_on_replica_only.test:97
INSERT INTO t1 (my_row_id,f1,f2) VALUES (3, 3, 30);
--#
-- source: suite/rpl/t/rpl_gipk_on_replica_only.test:101
INSERT INTO t1 VALUES (4, 40);
--#
-- source: suite/rpl/t/rpl_gipk_on_replica_only.test:122
UPDATE t1 SET t1.f2 = 60 WHERE t1.f1=2;
--#
-- source: suite/rpl/t/rpl_gipk_on_replica_only.test:124
DELETE FROM t1 WHERE t1.f1=1;
--#
-- source: suite/rpl/t/rpl_gipk_on_source_minimal_binlog_row_image.test:79
UPDATE t1 SET t1.f1 = 3 WHERE t1.f1=1;
--#
-- source: suite/rpl/t/rpl_gipk_on_source_minimal_binlog_row_image.test:107
Replica SQL for channel .*: Worker .* failed executing transaction .* at source log master-bin.000001, end_log_pos .* Could not execute Update_rows event on table test
Replica SQL for channel .*: ... The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.
Replica SQL for channel .*: Could not execute Update_rows event on table test.t1
Replica: Can.* find record in 't1'
;
--#
-- source: suite/rpl/t/rpl_gipk_on_source_only.test:69
INSERT INTO t1 VALUES (5, 50);
--#
-- source: suite/rpl/t/rpl_gipk_on_source_only.test:87
UPDATE t1 SET t1.f2 = 100 WHERE t1.f1=5;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:69
CREATE TABLE t3(f1 INT, f2 INT);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:84
CREATE TABLE t2(f1 INT);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:85
CREATE TABLE t3(f1 INT, f2 INT, f3 INT);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:94
INSERT INTO t1 VALUES (11, 11);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:95
INSERT INTO t1 VALUES (12, 12);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:101
INSERT INTO t2 VALUES (21, 21);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:102
INSERT INTO t2 VALUES (21, 22);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:103
INSERT INTO t2 VALUES (21, 23);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:105
INSERT INTO t3 VALUES (31, 31);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:106
INSERT INTO t3 VALUES (32, 32);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:136
UPDATE t1 SET t1.f2 = 13 WHERE t1.f1=12;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:138
DELETE FROM t1 WHERE t1.f1=11;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:142
DELETE FROM t2 WHERE t2.f2=21;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:144
UPDATE t2 SET t2.f2 = 24 WHERE t2.f2=23;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:148
UPDATE t3 SET t3.f2 = 33 WHERE t3.f1=31;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:150
DELETE FROM t3 WHERE t3.f1=32;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:193
UPDATE t2 SET t2.f1 = 22 WHERE t2.f2=22;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:228
CREATE TABLE t4(f1 INT, f2 INT);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:230
CREATE TABLE t5(f1 INT, f2 INT);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:232
CREATE TABLE t6(f1 INT, f2 INT);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:236
ALTER TABLE t5 DROP COLUMN f2;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:247
INSERT INTO t4 VALUES (41, 41);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:248
INSERT INTO t4 VALUES (42, 42);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:254
INSERT INTO t5 VALUES (51, 51);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:255
INSERT INTO t5 VALUES (51, 52);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:256
INSERT INTO t5 VALUES (51, 53);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:258
INSERT INTO t6 VALUES (61, 61);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:259
INSERT INTO t6 VALUES (62, 62);
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:289
UPDATE t4 SET t4.f2 = 43 WHERE t4.f1=42;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:291
DELETE FROM t4 WHERE t4.f1=41;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:295
DELETE FROM t5 WHERE t5.f2=51;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:297
UPDATE t5 SET t5.f2 = 54 WHERE t5.f2=53;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:301
UPDATE t6 SET t6.f2 = 63 WHERE t6.f1=61;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:303
DELETE FROM t6 WHERE t6.f1=62;
--#
-- source: suite/rpl/t/rpl_gipk_with_column_differences.test:346
UPDATE t5 SET t5.f1 = 52 WHERE t5.f2=52;
--#
-- source: suite/rpl/t/rpl_gipk_with_extra_auto_inc_on_replica.test:41
CREATE TABLE t1(f1 INT, f2 INT, extra_column INT NOT NULL AUTO_INCREMENT, PRIMARY KEY (extra_column));
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:57
CREATE TABLE t1 (f1 BIGINT UNSIGNED, f2 TEXT, INDEX ((f1*1)));
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:59
CREATE TABLE t2 (f1 CHAR(25), f2 INT);
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:61
CREATE TABLE t3 (f1 INT, f2 CHAR(25), f3 BIGINT, INDEX ((f1+2)));
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:69
CREATE TABLE t1 (f1 BIGINT UNSIGNED, f2 TEXT);
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:70
CREATE TABLE t2 (f1 CHAR(25), f2 INT, INDEX ((f1+1)));
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:71
CREATE TABLE t3 (f1 INT, f2 CHAR(25), INDEX ((f1+2)));
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:81
INSERT INTO t1 VALUES (1, '1');
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:83
INSERT INTO t2 VALUES ('2', 2);
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:85
INSERT INTO t3 VALUES (3, '3');
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:123
CREATE TABLE t4 (f1 INT UNSIGNED, INDEX idx1 ((f1*1)));
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:125
CREATE TABLE t5 (f1 VARCHAR(20), f2 TINYINT);
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:127
CREATE TABLE t6 (f1 BIGINT UNSIGNED);
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:131
DROP INDEX `idx1` ON t4;
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:137
ALTER TABLE t6 ADD f3 INT;
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:146
INSERT INTO t4 VALUES (40);
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:148
INSERT INTO t5 VALUES ('text', 5);
--#
-- source: suite/rpl/t/rpl_gipk_with_functional_indexes.test:150
INSERT INTO t6 VALUES (6);
--#
-- source: suite/rpl/t/rpl_gipk_with_type_conversions.test:63
CREATE TABLE t1 (f1 varchar(800), f2 enum('1','2','3', '4','5'));
--#
-- source: suite/rpl/t/rpl_gipk_with_type_conversions.test:64
CREATE TABLE t2 (f1 BIGINT UNSIGNED);
--#
-- source: suite/rpl/t/rpl_gipk_with_type_conversions.test:72
CREATE TABLE t1 (f1 varchar(100), f2 enum('1','2','3'));
--#
-- source: suite/rpl/t/rpl_gipk_with_type_conversions.test:73
CREATE TABLE t2 (f1 INT UNSIGNED);
--#
-- source: suite/rpl/t/rpl_gipk_with_type_conversions.test:83
INSERT INTO t1 VALUES ('abbbb xyz', '2');
--#
-- source: suite/rpl/t/rpl_gipk_with_type_conversions.test:117
CREATE TABLE t3 (f1  TINYINT UNSIGNED);
--#
-- source: suite/rpl/t/rpl_gipk_with_type_conversions.test:119
CREATE TABLE t4 (f1 VARCHAR(20), f2 TINYINT);
--#
-- source: suite/rpl/t/rpl_gipk_with_type_conversions.test:138
INSERT INTO t4 VALUES ('text', 4);
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:38
SELECT * FROM INFORMATION_SCHEMA.ST_GEOMETRY_COLUMNS ORDER BY column_name;
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:59
SELECT ST_SRID(no_srid) AS no_srid,
       ST_SRID(srid_0) AS srid_0,
       ST_SRID(srid_4326) AS srid_4326 FROM t1;
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:69
SELECT * FROM INFORMATION_SCHEMA.ST_GEOMETRY_COLUMNS ORDER BY COLUMN_NAME;
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:79
SELECT ST_SRID(no_srid) AS no_srid,
       ST_SRID(no_srid_2) AS no_srid_2,
       ST_SRID(srid_0) AS srid_0 FROM t1;
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:101
INSERT INTO t1 (no_srid, no_srid_2, srid_4326)
  VALUES (ST_GeomFromText('POINT(0 0)', 2000),
          ST_GeomFromText('POINT(0 0)', 0),
          ST_GeomFromText('POINT(0 0)', 4326));
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:106
INSERT INTO t1 (no_srid, no_srid_2, srid_4326)
  VALUES (ST_GeomFromText('POINT(1 1)', 4326),
          ST_GeomFromText('POINT(1 1)', 2000),
          ST_GeomFromText('POINT(1 1)', 4326));
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:119
SELECT ST_SRID(no_srid) AS no_srid,
       ST_SRID(no_srid_2) AS no_srid_2,
       ST_SRID(srid_4326) AS srid_4326 FROM t1;
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:138
INSERT INTO t1 (col1) VALUES (ST_GeomFromText('POINT(0 0)', 4326));
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:151
SELECT ST_SRID(col1) AS srid_4326, ST_SRID(col2) AS srid_0 FROM t1;
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:161
INSERT INTO t1 (col1) VALUES (ST_GeomFromText('POINT(0 0)', 2000));
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:162
INSERT INTO t1 (col1) VALUES (ST_GeomFromText('POINT(1 1)', 2000));
--#
-- source: suite/rpl/t/rpl_gis_ddl.test:174
SELECT ST_SRID(col1) AS srid_2000, ST_SRID(col2) AS srid_4326 FROM t1;
--#
-- source: suite/rpl/t/rpl_gis_ddl_myisam.test:34
CREATE TABLE t1 (col1 POINT, col2 POINT SRID 4326) ENGINE = MyISAM;
--#
-- source: suite/rpl/t/rpl_gis_ddl_myisam.test:36
CREATE TABLE t1 (col1 POINT, col2 POINT SRID 2000) ENGINE = MyISAM;
--#
-- source: suite/rpl/t/rpl_gis_ddl_myisam.test:38
INSERT INTO t1(col1, col2)
  VALUES (ST_GeomFromText('POINT(0 0)'),
          ST_GeomFromText('POINT(0 0)', 2000));
--#
-- source: suite/rpl/t/rpl_gis_ddl_myisam.test:42
INSERT INTO t1(col1, col2)
  VALUES (ST_GeomFromText('POINT(1 1)', 2000),
          ST_GeomFromText('POINT(1 1)', 2000));
--#
-- source: suite/rpl/t/rpl_gis_ddl_myisam.test:54
SELECT ST_SRID(col1) AS no_srid, ST_SRID(col2) AS srid_2000 FROM t1;
--#
-- source: suite/rpl/t/rpl_gis_ddl_myisam.test:64
INSERT INTO t1(col1, col2)
  VALUES (ST_GeomFromText('POINT(0 0)', 2000),
          ST_GeomFromText('POINT(0 0)', 0));
--#
-- source: suite/rpl/t/rpl_gis_ddl_myisam.test:68
INSERT INTO t1(col1, col2)
  VALUES (ST_GeomFromText('POINT(1 1)', 2000),
          ST_GeomFromText('POINT(1 1)', 0));
--#
-- source: suite/rpl/t/rpl_gis_ddl_myisam.test:82
SELECT ST_SRID(col1) AS srid_2000, ST_SRID(col2) AS srid_0 FROM t1;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:34
CREATE TABLE point_geom(id INT PRIMARY KEY, pt POINT NOT NULL SRID 0, SPATIAL INDEX(pt));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:35
CREATE TABLE linestring_geom(id INT PRIMARY KEY, lnstr LINESTRING NOT NULL SRID 0, SPATIAL INDEX(lnstr));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:36
CREATE TABLE polygon_geom(id INT PRIMARY KEY, poly POLYGON NOT NULL SRID 0, SPATIAL INDEX(poly));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:37
CREATE TABLE multipoint_geom(id INT PRIMARY KEY, mpt MULTIPOINT NOT NULL SRID 0, SPATIAL INDEX(mpt));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:38
CREATE TABLE multilinestring_geom(id INT PRIMARY KEY, mlnstr MULTILINESTRING NOT NULL SRID 0, SPATIAL INDEX(mlnstr));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:39
CREATE TABLE multipolygon_geom(id INT PRIMARY KEY, mpoly MULTIPOLYGON NOT NULL SRID 0, SPATIAL INDEX(mpoly));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:40
CREATE TABLE geometrycollection_geom(id INT PRIMARY KEY, geomcoll GEOMETRYCOLLECTION NOT NULL SRID 0, SPATIAL INDEX(geomcoll));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:41
CREATE TABLE geom_data(id INT PRIMARY KEY , geom GEOMETRY NOT NULL SRID 0, SPATIAL INDEX(geom));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:45
INSERT INTO point_geom VALUES
    (10,ST_GEOMFROMTEXT('POINT(0 0)')),
    (11,ST_GEOMFROMTEXT('POINT(6 4)')),
    (12,ST_GEOMFROMTEXT('POINT(3 4)')),
    (13,ST_GEOMFROMTEXT('POINT(5 5)')),
    (14,ST_GEOMFROMTEXT('POINT(2 1)'));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:52
INSERT INTO linestring_geom VALUES
    (20,ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,6 6)')),
    (21,ST_GEOMFROMTEXT('LINESTRING(2 3,4 5)')),
    (22,ST_GEOMFROMTEXT('LINESTRING(3 0,7 5,6 3,2 0)')),
    (23,ST_GEOMFROMTEXT('LINESTRING(5 0,9 5,2 6)')),
    (24,ST_GEOMFROMTEXT('LINESTRING(0 0,5 3,3 4,7 7,9 0)'));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:59
INSERT INTO polygon_geom VALUES
    (30,ST_GEOMFROMTEXT('POLYGON((0 0,6 7,8 8,3 9,0 0),(3 6,4 6,4 7,3 6))')),
    (31,ST_GEOMFROMTEXT('POLYGON((1 2,5 4,9 9,1 9,1 2))')),
    (32,ST_GEOMFROMTEXT('POLYGON((2 3,3 5,8 1,2 6,2 3))')),
    (33,ST_GEOMFROMTEXT('POLYGON((8 0,2 7,5 6,9 5,8 0))')),
    (34,ST_GEOMFROMTEXT('POLYGON((5 2,5 10,10 10,10 2,5 2),(7 5,9 5,8 8,6 9,7 5))'));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:66
INSERT INTO multipoint_geom VALUES
    (40,ST_GEOMFROMTEXT('MULTIPOINT(2 2,3 3,4 4)')),
    (41,ST_GEOMFROMTEXT('MULTIPOINT(1 2,3 0,7 4,6 6)')),
    (42,ST_GEOMFROMTEXT('MULTIPOINT(2 9,3 4,6 4,5 5,3 3)')),
    (43,ST_GEOMFROMTEXT('MULTIPOINT(8 7,2 1,5 4,3 4,2 8,4 5)')),
    (44,ST_GEOMFROMTEXT('MULTIPOINT(3 6,2 3,7 3)'));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:73
INSERT INTO multilinestring_geom VALUES
    (50,ST_GEOMFROMTEXT('MULTILINESTRING((0 0,2 3,4 5),(6 6,8 8,9 9,10 10))')),
    (51,ST_GEOMFROMTEXT('MULTILINESTRING((2 3,5 6,4 4,1 1),(2 6,5 8,7 9,9 10))')),
    (52,ST_GEOMFROMTEXT('MULTILINESTRING((0 1,6 3,7 5),(6 2,5 8,6 9))')),
    (53,ST_GEOMFROMTEXT('MULTILINESTRING((5 5,3 7,7 8),(2 2,6 9,10 9),(1 2,6 7,9 9))')),
    (54,ST_GEOMFROMTEXT('MULTILINESTRING((0 1,5 3,8 5),(7 6,9 8,10 9,10 11))'));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:80
INSERT INTO multipolygon_geom VALUES
    (60,ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((2 2,4 5,6 2,2 2)))')),
    (61,ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 6,6 6,6 0,0 0)),((2 1,2 3,5 3,5 1,2 1)))')),
    (62,ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 7,7 7,7 0,0 0)),((3 3,5 6,7 3,3 3)),((2 6,5 8,8 6,2 6)))')),
    (63,ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 8,8 8,8 0,0 0)),((0 0,0 2,2 2,2 0,0 0)))')),
    (64,ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 9,9 9,9 0,0 0)),((1 1,1 3,3 3,3 1,1 1)))'));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:87
INSERT INTO geometrycollection_geom VALUES
    (70,ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                            'POINT(0 0),'
                            'LINESTRING(0 0,10 10),'
                            'POLYGON((0 0,0 10,10 10,10 0, 0 0)),'
                            'MULTIPOINT(0 0,2 2,4 4,6 6,8 8,10 10),'
                            'MULTILINESTRING((0 0,10 10),(0 10,10 0)),'
                            'MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((5 5,5 10,10 10,10 5,5 5))))')),
    (71,ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                            'POINT(4 5),'
                            'LINESTRING(0 0,10 10,11 11),'
                            'POLYGON((0 0,0 8,8 8,8 0, 0 0)),'
                            'MULTIPOINT(0 0,4 4,6 4,8 6,9 9,12 12),'
                            'MULTILINESTRING((0 0,11 11),(0 8,1 0)),'
                            'MULTIPOLYGON(((0 0,0 9,9 9,9 0,0 0)),((1 1,4 4,4 1,1 1))))')),
    (72,ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                            'POINT(0 0),'
                            'LINESTRING(0 0,2 2,3 3,4 4),'
                            'POLYGON((0 0,0 5,5 5,5 0, 0 0)),'
                            'MULTIPOINT(0 5,1 6),'
                            'MULTILINESTRING((0 0,9 9,10 10),(0 1,1 0),(1 0,1 1,1 2,1 3,1 4)),'
                            'MULTIPOLYGON(((0 0,0 6,6 6,6 0,0 0)),((1 1,7 10,9 8,7 4,1 1))))'));
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:110
INSERT INTO geom_data SELECT * FROM point_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:111
INSERT INTO geom_data SELECT * FROM linestring_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:112
INSERT INTO geom_data SELECT * FROM polygon_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:113
INSERT INTO geom_data SELECT * FROM multipoint_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:114
INSERT INTO geom_data SELECT * FROM multilinestring_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:115
INSERT INTO geom_data SELECT * FROM multipolygon_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:116
INSERT INTO geom_data SELECT * FROM geometrycollection_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:122
SELECT id, ST_ASTEXT(geom) FROM geom_data;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:123
SELECT COUNT(*) FROM geom_data;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:124
SELECT ST_AREA(geom) FROM geom_data WHERE ST_GEOMETRYTYPE(geom) = 'POLYGON';
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:137
CREATE VIEW linestring_view
AS SELECT ST_NUMPOINTS(geom) AS numpoints, ST_LENGTH(geom) AS length
FROM geom_data WHERE ST_GEOMETRYTYPE(geom) = 'LINESTRING';
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:142
CREATE VIEW geomcollection_view
AS SELECT ST_NUMGEOMETRIES(geom) as numgeometries, ST_GEOMETRYN(geom,3) as nthgeom
FROM geom_data WHERE ST_GEOMETRYTYPE(geom) = 'GEOMETRYCOLLECTION';
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:150
SELECT * FROM linestring_view;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:151
SELECT numgeometries, ST_ASTEXT(nthgeom) FROM geomcollection_view;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:164
DROP VIEW linestring_view;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:165
DROP VIEW geomcollection_view;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:175
SELECT * FROM geomcollection_view;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:185
UPDATE geom_data SET geom = ST_GEOMFROMTEXT('POINT(4 5)') WHERE id = 10;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:191
SELECT id, ST_ASTEXT(geom) FROM geom_data WHERE id = 10;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:204
DELETE FROM geom_data WHERE id = 13;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:210
SELECT COUNT(geom) FROM geom_data;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:255
ALTER TABLE geom_data ADD COLUMN geom1 GEOMETRY;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:258
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('POINT(2 3)') WHERE id = 10;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:259
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('POINT(0 0)') WHERE id = 11;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:260
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('POINT(9 9)') WHERE id = 12;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:261
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('POINT(8 7)') WHERE id = 14;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:263
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('LINESTRING(0 0,1 1,2 2,3 3)') WHERE id = 20;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:264
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('LINESTRING(5 5,6 7,2 3,9 9)') WHERE id = 21;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:265
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('LINESTRING(6 6,8 9,6 7,10 10)') WHERE id = 22;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:266
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('LINESTRING(7 7,5 5,7 8,4 5)') WHERE id = 23;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:267
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('LINESTRING(9 9,1 6,0 0,2 3)') WHERE id = 24;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:269
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('POLYGON((0 0,0 6,6 6,6 0,0 0))') WHERE id = 30;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:270
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('POLYGON((0 0,6 6,6 0,0 0))') WHERE id = 31;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:271
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('POLYGON((0 0,0 7,7 7,7 0,0 0))') WHERE id = 32;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:272
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('POLYGON((1 1,1 6,6 6,6 1,1 1))') WHERE id = 33;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:273
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('POLYGON((2 2,2 8,8 8,8 2,2 2))') WHERE id = 34;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:275
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOINT(3 4,5 6,10 10,4 4)') WHERE id = 40;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:276
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOINT(0 0,2 2,3 3)') WHERE id = 41;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:277
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOINT(5 5,5 6,5 7,5 8)') WHERE id = 42;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:278
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOINT(7 8,2 3,5 6)') WHERE id = 43;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:279
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOINT(6 7,3 4,2 5,7 8,9 9)') WHERE id = 44;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:281
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTILINESTRING((5 6,8 8,9 9),(0 0,3 3,6 7))') WHERE id = 50;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:282
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTILINESTRING((5 6,8 8,9 9),(0 0,3 3,6 7),(1 1,5 5))') WHERE id = 51;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:283
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTILINESTRING((6 7,9 9,10 10),(0 0,3 3,6 7))') WHERE id = 52;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:284
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTILINESTRING((7 6,7 8,7 9),(1 1,4 4,7 7))') WHERE id = 53;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:285
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTILINESTRING((4 6,9 8,7 9),(3 0,3 3,3 7))') WHERE id = 54;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:287
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 3,3 3,3 0,0 0)),((3 7,6 9,9 7,3 7)))') WHERE id = 60;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:288
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOLYGON(((1 1,1 4,4 4,4 1,1 1)),((4 7,7 9,10 7,4 7)))') WHERE id = 61;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:289
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOLYGON(((2 2,2 5,5 5,5 2,2 2)),((5 6,7 10,9 7,5 6)),((0 0,5 5,5 0,0 0)))') WHERE id = 62;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:290
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOLYGON(((3 3,3 6,6 6,6 3,3 3)),((0 0,0 2,2 2,2 0,0 0)))') WHERE id = 63;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:291
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('MULTIPOLYGON(((4 4,4 7,7 7,7 4,4 4)),((5 7,6 9,9 7,5 7)))') WHERE id = 64;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:293
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                 'POINT(6 7),'
                                                 'LINESTRING(4 4,5 5,8 8,10 10),'
                                                 'POLYGON((3 3,3 6,6 6,6 3,3 3)),'
                                                 'MULTIPOINT(5 5,7 8,9 10,10 10),'
                                                 'MULTILINESTRING((2 2,3 4,5 5),(5 6,7 7,7 8,9 9)),'
                                                 'MULTIPOLYGON(((4 4,4 7,7 7,7 4,4 4)),((3 3,5 6,7 3,3 3))))')
                                              WHERE id = 70;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:301
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                 'POINT(7 8),'
                                                 'LINESTRING(5 5,6 6,9 9,10 10),'
                                                 'POLYGON((0 0,0 8,8 8,8 0,0 0)),'
                                                 'MULTIPOINT(7 5,7 8,7 10,7 11),'
                                                 'MULTILINESTRING((2 1,3 6,9 5),(9 6,8 7,7 6,5 9)),'
                                                 'MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((6 3,5 6,7 3,6 3))))')
                                              WHERE id = 71;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:309
UPDATE geom_data SET geom1 = ST_GEOMFROMTEXT('GEOMETRYCOLLECTION('
                                                 'POINT(9 6),'
                                                 'LINESTRING(7 8,7 9,7 10),'
                                                 'POLYGON((4 5,6 7,9 5,4 5)),'
                                                 'MULTIPOINT(5 0,6 0),'
                                                 'MULTILINESTRING((4 3,4 7,4 8),(4 4,5 6,7 6,8 8,10 10)),'
                                                 'MULTIPOLYGON(((7 7,7 10,10 10,10 7,7 7)),((3 4,5 7,7 4,3 4))))')
                                              WHERE id = 72;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:323
SELECT id, ST_ASTEXT(geom1), ST_GEOMETRYTYPE(geom1), ST_DIMENSION(geom1) FROM geom_data;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:337
ALTER TABLE geom_data DROP COLUMN geom1;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:354
DROP TABLE point_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:355
DROP TABLE linestring_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:356
DROP TABLE polygon_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:357
DROP TABLE multipoint_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:358
DROP TABLE multilinestring_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:359
DROP TABLE multipolygon_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:360
DROP TABLE geometrycollection_geom;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:361
DROP TABLE geom_data;
--#
-- source: suite/rpl/t/rpl_gis_geometry.test:368
SELECT COUNT(id) FROM geom_data;
--#
-- source: suite/rpl/t/rpl_gis_srs.test:49
SELECT * FROM INFORMATION_SCHEMA.ST_SPATIAL_REFERENCE_SYSTEMS WHERE SRS_ID >= 1000000000 AND SRS_ID <= 1000000002;
--#
-- source: suite/rpl/t/rpl_gis_srs.test:56
SELECT ST_SRID(ST_GeomFromText('POINT(0 0)', 1000000000));
--#
-- source: suite/rpl/t/rpl_gis_srs.test:57
SELECT ST_SRID(ST_GeomFromText('POINT(0 0)', 1000000001));
--#
-- source: suite/rpl/t/rpl_gis_srs.test:58
SELECT ST_SRID(ST_GeomFromText('POINT(0 0)', 1000000002));
--#
-- source: suite/rpl/t/rpl_gis_srs.test:72
SELECT * FROM INFORMATION_SCHEMA.ST_SPATIAL_REFERENCE_SYSTEMS WHERE SRS_ID = 1000000002;
--#
-- source: suite/rpl/t/rpl_gis_srs.test:94
SELECT * FROM INFORMATION_SCHEMA.ST_GEOMETRY_COLUMNS WHERE SRS_ID = 1000000000;
--#
-- source: suite/rpl/t/rpl_global_filters.test:219
CREATE VIEW test.v1 AS SELECT FILTER_NAME, FILTER_RULE, CONFIGURED_BY FROM performance_schema.replication_applier_filters;
--#
-- source: suite/rpl/t/rpl_global_filters.test:220
CREATE VIEW test.v2 AS SELECT FILTER_NAME, FILTER_RULE, CONFIGURED_BY FROM performance_schema.replication_applier_global_filters;
--#
-- source: suite/rpl/t/rpl_gtid_events.test:47
CREATE TABLE t1 (a VARCHAR(10000));
--#
-- source: suite/rpl/t/rpl_gtid_events.test:74
INSERT INTO t1 VALUES ('2');
--#
-- source: suite/rpl/t/rpl_gtid_events.test:84
INSERT INTO t1 VALUES ('3');
--#
-- source: suite/rpl/t/rpl_gtid_events.test:144
INSERT INTO t1 VALUES ('6');
--#
-- source: suite/rpl/t/rpl_gtid_events.test:154
INSERT INTO t1 VALUES ('7');
--#
-- source: suite/rpl/t/rpl_gtid_events.test:175
INSERT INTO t1 VALUES ('9');
--#
-- source: suite/rpl/t/rpl_gtid_events.test:191
CREATE TEMPORARY TABLE binlogs
  (id INT PRIMARY KEY AUTO_INCREMENT, filename VARCHAR(512));
--#
-- source: suite/rpl/t/rpl_gtid_events.test:219
CREATE TEMPORARY TABLE relay_logs
  (id INT PRIMARY KEY AUTO_INCREMENT, filename VARCHAR(512));
--#
-- source: suite/rpl/t/rpl_hash_scan_collision.test:44
CREATE TABLE t1 (
      a BIGINT UNSIGNED NOT NULL,
      b BIGINT UNSIGNED NOT NULL,
      c INT DEFAULT NULL,
      KEY idx (c)
    ) ENGINE= InnoDB ;
--#
-- source: suite/rpl/t/rpl_hash_scan_collision.test:52
CREATE TABLE t1 (
      a BIGINT UNSIGNED NOT NULL,
      b BIGINT UNSIGNED NOT NULL,
      c INT DEFAULT NULL
    ) ENGINE= InnoDB ;
--#
-- source: suite/rpl/t/rpl_hash_scan_collision.test:59
INSERT INTO t1 VALUES(0xa8e8ee744ced7ca8, 0x6850119e455ee4ed, null);
--#
-- source: suite/rpl/t/rpl_hash_scan_collision.test:60
INSERT INTO t1 VALUES(0x135cd25c170db910, 0x6916c5057592c796, null);
--#
-- source: suite/rpl/t/rpl_hash_scan_collision.test:68
UPDATE t1 SET b=1 WHERE a=0x135cd25c170db910;
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:79
select heartbeat_interval from performance_schema.replication_connection_configuration;
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:205
select count_received_heartbeats from performance_schema.replication_connection_status;
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:302
SELECT unix_timestamp() into @time_0;
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:312
SELECT unix_timestamp() into @time_1;
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:384
CREATE TABLE t1 (a INT PRIMARY KEY, b VARCHAR(10), c LONGTEXT);
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:386
INSERT INTO t1 VALUES (1, 'on slave', NULL);
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:388
INSERT INTO t1 VALUES (1, 'on master', NULL);
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:536
CREATE TABLE t1 (a INT PRIMARY KEY, b VARCHAR(10));
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:537
INSERT INTO t1 VALUES(1, 'on master');
--#
-- source: suite/rpl/t/rpl_heartbeat_basic.test:545
INSERT INTO t1 VALUES(2, 'on slave');
--#
-- source: suite/rpl/t/rpl_heartbeat_version.test:46
CREATE TABLE t(s int);
--#
-- source: suite/rpl/t/rpl_histograms.test:5
CREATE TABLE not_replicated (col1 INT);
--#
-- source: suite/rpl/t/rpl_histograms.test:6
CREATE TABLE replicated (col1 INT);
--#
-- source: suite/rpl/t/rpl_histograms.test:7
INSERT INTO not_replicated VALUES (1), (2);
--#
-- source: suite/rpl/t/rpl_histograms.test:8
INSERT INTO replicated VALUES (1), (2);
--#
-- source: suite/rpl/t/rpl_histograms.test:30
DROP TABLE replicated, not_replicated;
--#
-- source: suite/rpl/t/rpl_ib_redolog_arch.test:20
CREATE TABLE tab(c1 int , c2 text) ;
--#
-- source: suite/rpl/t/rpl_ib_redolog_arch.test:22
INSERT INTO tab VALUES(1, 'test the wl');
--#
-- source: suite/rpl/t/rpl_idempotency.test:16
INSERT INTO t1 VALUES (-1),(-2),(-3);
--#
-- source: suite/rpl/t/rpl_idempotency.test:17
INSERT INTO t2 VALUES (-1),(-2),(-3);
--#
-- source: suite/rpl/t/rpl_idempotency.test:29
DELETE FROM t1 WHERE a = -2;
--#
-- source: suite/rpl/t/rpl_idempotency.test:30
DELETE FROM t2 WHERE a = -2;
--#
-- source: suite/rpl/t/rpl_idempotency.test:67
UPDATE t1 SET a = 1 WHERE a = -1;
--#
-- source: suite/rpl/t/rpl_idempotency.test:68
UPDATE t2 SET a = 1 WHERE a = -1;
--#
-- source: suite/rpl/t/rpl_ignore_db_per_channel_filter.test:64
CREATE TABLE db1.t1(a int primary key);
--#
-- source: suite/rpl/t/rpl_ignore_db_per_channel_filter.test:69
CREATE TABLE db2.t2(a int primary key);
--#
-- source: suite/rpl/t/rpl_ignore_db_per_channel_filter.test:106
CREATE TABLE db3.t1(a int primary key);
--#
-- source: suite/rpl/t/rpl_ignore_db_per_channel_filter.test:111
CREATE TABLE db4.t2(a int primary key);
--#
-- source: suite/rpl/t/rpl_ignore_grant.test:12
delete from mysql.user where user=_binary'rpl_ignore_grant';
--#
-- source: suite/rpl/t/rpl_ignore_grant.test:13
delete from mysql.db where user=_binary'rpl_ignore_grant';
--#
-- source: suite/rpl/t/rpl_ignore_grant.test:37
select count(*) from mysql.user where user=_binary'rpl_ignore_grant';
--#
-- source: suite/rpl/t/rpl_ignore_grant.test:38
select count(*) from mysql.db where user=_binary'rpl_ignore_grant';
--#
-- source: suite/rpl/t/rpl_ignore_grant.test:51
select authentication_string<>_binary'' from mysql.user where user=_binary'rpl_ignore_grant';
--#
-- source: suite/rpl/t/rpl_ignore_revoke.test:18
select select_priv from mysql.user where user='user_foo'  ;
--#
-- source: suite/rpl/t/rpl_ignore_revoke.test:50
delete from mysql.user where user="user_foo";
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:13
drop table if exists mysqltest_foo;
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:14
drop table if exists mysqltest_bar;
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:17
create table mysqltest_foo (n int);
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:18
insert into mysqltest_foo values(4);
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:22
insert into mysqltest_foo values(5);
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:23
create table mysqltest_bar (m int);
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:24
insert into mysqltest_bar values(15);
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:25
create table t1 (k int);
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:26
insert into t1 values(55);
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:30
select mysqltest_foo.n,mysqltest_bar.m,t1.k from mysqltest_foo,mysqltest_bar,t1;
--#
-- source: suite/rpl/t/rpl_ignore_table_update.test:32
drop table mysqltest_foo,mysqltest_bar,t1;
--#
-- source: suite/rpl/t/rpl_inconsistent_error.test:41
CREATE TABLE t1(s INT, UNIQUE(s)) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_inconsistent_error.test:50
INSERT INTO t1 VALUES (5),(10);
--#
-- source: suite/rpl/t/rpl_inconsistent_error.test:53
CREATE TABLE t2(s INT);
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:48
CREATE TABLE st1 (c1 INT, c2 INT, INDEX(c2));
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:51
CREATE TABLE st2 (c1 INT, c2 INT);
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:54
CREATE TABLE st3 (c1 INT, c2 INT, UNIQUE KEY(c2));
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:57
CREATE TABLE st4 (c1 INT, c2 INT NOT NULL, UNIQUE KEY(c2));
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:65
CREATE TABLE st1 (c1 INT, c2 INT, c3 INT NOT NULL AUTO_INCREMENT, INDEX(c2), PRIMARY KEY(c3));
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:67
CREATE TABLE st2 (c1 INT, c2 INT, c3 INT NOT NULL AUTO_INCREMENT, PRIMARY KEY(c3));
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:69
CREATE TABLE st3 (c1 INT, c2 INT, c3 INT NOT NULL AUTO_INCREMENT, UNIQUE KEY(c2), PRIMARY KEY(c3));
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:71
CREATE TABLE st4 (c1 INT, c2 INT NOT NULL, c3 INT NOT NULL AUTO_INCREMENT, UNIQUE KEY(c2), PRIMARY KEY(c3));
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:126
DROP TABLE st1;
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:127
DROP TABLE st2;
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:128
DROP TABLE st3;
--#
-- source: suite/rpl/t/rpl_index_on_table_and_extra_pk_on_replica.test:129
DROP TABLE st4;
--#
-- source: suite/rpl/t/rpl_innodb_bug28430.test:52
CREATE PROCEDURE test.proc_norm()
BEGIN
   DECLARE ins_count INT DEFAULT 1000;
   DECLARE del_count INT;
   DECLARE cur_user VARCHAR(255);
   DECLARE local_uuid VARCHAR(255);
   DECLARE local_time TIMESTAMP;

   SET local_time= NOW();
   SET cur_user= CURRENT_USER();
   SET local_uuid= UUID();

   WHILE ins_count > 0 DO
     INSERT INTO test.regular_tbl VALUES (NULL, NOW(), USER() , UUID(),
                                   ins_count,'Going to test MBR for MySQL');
     SET ins_count = ins_count - 1;
   END WHILE;

   SELECT MAX(id) FROM test.regular_tbl INTO del_count;
   WHILE del_count > 0 DO
     DELETE FROM test.regular_tbl WHERE id = del_count;
     SET del_count = del_count - 2;
   END WHILE;
END|

CREATE PROCEDURE test.proc_bykey()
BEGIN
   DECLARE ins_count INT DEFAULT 1000;
   DECLARE del_count INT;
   DECLARE cur_user VARCHAR(255);
   DECLARE local_uuid VARCHAR(255);
   DECLARE local_time TIMESTAMP;

   SET local_time= NOW();
   SET cur_user= CURRENT_USER();
   SET local_uuid= UUID();

   WHILE ins_count > 0 DO
     INSERT INTO test.bykey_tbl VALUES (NULL, NOW(), USER() , UUID(),
                                   ins_count,'Going to test MBR for MySQL');
     SET ins_count = ins_count - 1;
   END WHILE;

   SELECT MAX(id) FROM test.bykey_tbl INTO del_count;
   WHILE del_count > 0 DO
     DELETE FROM test.bykey_tbl WHERE id = del_count;
     SET del_count = del_count - 2;
   END WHILE;
END|

CREATE PROCEDURE test.proc_byrange()
BEGIN
   DECLARE ins_count INT DEFAULT 1000;
   DECLARE del_count INT;
   DECLARE cur_user VARCHAR(255);
   DECLARE local_uuid VARCHAR(255);
   DECLARE local_time TIMESTAMP;

   SET local_time= NOW();
   SET cur_user = CURRENT_USER();
   SET local_uuid=UUID();

   WHILE ins_count > 0 DO
     INSERT INTO test.byrange_tbl VALUES (NULL, NOW(), USER(), UUID(),
                                    ins_count,'Going to test MBR for MySQL');
     SET ins_count = ins_count - 1;
   END WHILE;

   SELECT MAX(id) FROM test.byrange_tbl INTO del_count;
   WHILE del_count > 0 DO
     DELETE FROM test.byrange_tbl WHERE id = del_count;
   SET del_count = del_count - 2;
   END WHILE;
END|

delimiter ;|






CALL test.proc_norm();
SELECT count(*) as "Master regular" FROM test.regular_tbl;
CALL test.proc_bykey();
SELECT count(*) as "Master bykey" FROM test.bykey_tbl;
CALL test.proc_byrange();
SELECT count(*) as "Master byrange" FROM test.byrange_tbl;

--source include/rpl/sync_to_replica.inc
connection slave;
show create table test.byrange_tbl;
SELECT count(*) "Slave norm" FROM test.regular_tbl;
SELECT count(*) "Slave bykey" FROM test.bykey_tbl;
SELECT count(*) "Slave byrange" FROM test.byrange_tbl;



connection master;
DROP PROCEDURE test.proc_norm;
DROP PROCEDURE test.proc_bykey;
DROP PROCEDURE test.proc_byrange;
DROP TABLE test.regular_tbl;
DROP TABLE test.bykey_tbl;
DROP TABLE test.byrange_tbl;

--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_innodb_bug30888.test:23
CREATE PROCEDURE test.proc_norm()
BEGIN
   DECLARE ins_count INT DEFAULT 1000;
   DECLARE del_count INT;
   DECLARE cur_user VARCHAR(255);
   DECLARE local_uuid VARCHAR(255);
   DECLARE local_time TIMESTAMP;

   SET local_time= NOW();
   SET cur_user= CURRENT_USER();
   SET local_uuid= UUID();

   WHILE ins_count > 0 DO
     INSERT INTO test.regular_tbl VALUES (NULL, NOW(), USER() , UUID(),
                                   ins_count,'Going to test MBR for MySQL');
     SET ins_count = ins_count - 1;
   END WHILE;

   SELECT MAX(id) FROM test.regular_tbl INTO del_count;
   WHILE del_count > 0 DO
     DELETE FROM test.regular_tbl WHERE id = del_count;
     SET del_count = del_count - 2;
   END WHILE;
END|

delimiter ;|






CALL test.proc_norm();

--source include/rpl/sync_to_replica.inc



connection master;
DROP PROCEDURE test.proc_norm;
DROP TABLE test.regular_tbl;

--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_innodb_doublewrite_dir_01.test:68
CREATE TABLE tab(c1 int,c2 TEXT);
--#
-- source: suite/rpl/t/rpl_innodb_doublewrite_dir_01.test:70
INSERT INTO tab VALUES(1,'Testing of WL#5655');
--#
-- source: suite/rpl/t/rpl_innodb_info_tbl_slave_tmp_tbl_mismatch.test:17
CREATE TEMPORARY TABLE TEMP1 (a int);
--#
-- source: suite/rpl/t/rpl_innodb_redo_log.test:17
SELECT * FROM performance_schema.global_status WHERE variable_name = 'innodb_redo_log_enabled';
--#
-- source: suite/rpl/t/rpl_innodb_redo_log.test:21
CREATE TABLE tab1(c1 int,c2 text);
--#
-- source: suite/rpl/t/rpl_innodb_redo_log.test:22
INSERT INTO tab1 VALUES(1,'Test');
--#
-- source: suite/rpl/t/rpl_innodb_redo_log.test:58
CREATE TABLE tab2(c1 int,c2 text);
--#
-- source: suite/rpl/t/rpl_innodb_redo_log.test:59
INSERT INTO tab2 VALUES(1,'Test');
--#
-- source: suite/rpl/t/rpl_insert_on_update.test:30
CREATE TABLE t(id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,k INT,UNIQUE KEY(k)) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_insert_on_update.test:32
INSERT INTO t(k) VALUES (1), (2), (3);
--#
-- source: suite/rpl/t/rpl_insert_on_update.test:33
INSERT INTO t(k) VALUES (2), (4), (5) ON DUPLICATE KEY UPDATE id=10;
--#
-- source: suite/rpl/t/rpl_instant_add_column.test:10
CREATE TABLE t1 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY, b INT);
--#
-- source: suite/rpl/t/rpl_instant_add_column.test:21
SELECT name, default_value FROM information_schema.innodb_columns WHERE name = 'c1' AND has_default = 1;
--#
-- source: suite/rpl/t/rpl_instant_add_column.test:23
INSERT INTO t1(a, c1) VALUES(6, 1);
--#
-- source: suite/rpl/t/rpl_instant_add_column.test:24
SELECT count(*) = max(a) FROM t1 WHERE c1 IS NULL;
--#
-- source: suite/rpl/t/rpl_instant_add_column.test:169
SELECT @@session.explicit_defaults_for_timestamp;
--#
-- source: suite/rpl/t/rpl_instant_add_column.test:182
INSERT INTO t1 VALUES(2,NULL,NULL,NULL);
--#
-- source: suite/rpl/t/rpl_instant_add_column.test:226
INSERT INTO t1 VALUES(2,NULL,'2001-01-01 00:00:00',NULL);
--#
-- source: suite/rpl/t/rpl_invisible_columns.test:9
CREATE TABLE t1 (f1 INT PRIMARY KEY AUTO_INCREMENT INVISIBLE,
                 f2 INT INVISIBLE DEFAULT 5, f3 INT);
--#
-- source: suite/rpl/t/rpl_invisible_indexes.test:19
CREATE TABLE t1 ( i INT , KEY (i));
--#
-- source: suite/rpl/t/rpl_invisible_indexes.test:20
INSERT INTO t1 VALUES (2),(3),(5),(7),(11),(13);
--#
-- source: suite/rpl/t/rpl_invisible_indexes.test:44
EXPLAIN SELECT * FROM t1 WHERE i=3;
--#
-- source: suite/rpl/t/rpl_invisible_indexes.test:65
CREATE UNIQUE INDEX idx ON t1(i) INVISIBLE;
--#
-- source: suite/rpl/t/rpl_invisible_indexes_myisam.test:9
CREATE TABLE t1  (i INT, KEY(i) INVISIBLE) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_invisible_indexes_myisam.test:10
INSERT INTO t1 VALUES (2),(3),(5),(7),(11);
--#
-- source: suite/rpl/t/rpl_invisible_indexes_myisam.test:15
EXPLAIN SELECT i FROM t1;
--#
-- source: suite/rpl/t/rpl_invisible_indexes_row.test:18
CREATE TABLE t1 ( a INT NOT NULL, b INT NOT NULL, C INT, PRIMARY KEY (a));
--#
-- source: suite/rpl/t/rpl_invisible_indexes_row.test:25
CREATE TABLE t1 (
  a INT NOT NULL,
  b INT NOT NULL,
  c INT,
  PRIMARY KEY (b),
  UNIQUE KEY(a) INVISIBLE
);
--#
-- source: suite/rpl/t/rpl_invisible_indexes_row.test:36
INSERT INTO t1 VALUES (1, 1, 1), (2, 2, 2), (3, 3, 3);
--#
-- source: suite/rpl/t/rpl_invisible_indexes_row.test:38
UPDATE t1 SET c = 100 WHERE a = 1;
--#
-- source: suite/rpl/t/rpl_invisible_indexes_row.test:47
SELECT 1 AS not_using_index FROM performance_schema.global_status
WHERE variable_name = 'Replica_rows_last_search_algorithm_used'
AND variable_value <> 'INDEX_SCAN';
--#
-- source: suite/rpl/t/rpl_io_thd_blocked_show_slave_status.test:38
INSERT INTO t1 (c1) VALUES (2);
--#
-- source: suite/rpl/t/rpl_jdv_crud.test:97
UPDATE p_dv1 SET data = '{
    "f4": 400,
    "_id": 2,
    "ChildNode": {
        "f1": 2,
        "f2": 400
    },
    "_metadata": {
        "etag": "aa5116936fc25283af51df31f4cbe0f7"
    }
}';
--#
-- source: suite/rpl/t/rpl_jdv_crud.test:196
assert(!`SELECT COUNT(*) FROM INFORMATION_SCHEMA.JSON_DUALITY_VIEWS`);
--#
-- source: suite/rpl/t/rpl_jdv_crud.test:197
assert(!`SELECT COUNT(*) FROM INFORMATION_SCHEMA.JSON_DUALITY_VIEW_TABLES`);
--#
-- source: suite/rpl/t/rpl_jdv_crud.test:198
assert(!`SELECT COUNT(*) FROM INFORMATION_SCHEMA.JSON_DUALITY_VIEW_COLUMNS`);
--#
-- source: suite/rpl/t/rpl_jdv_crud.test:199
assert(!`SELECT COUNT(*) FROM INFORMATION_SCHEMA.JSON_DUALITY_VIEW_LINKS`);
--#
-- source: suite/rpl/t/rpl_json.test:27
CREATE TABLE t1 (i INT PRIMARY KEY, j JSON);
--#
-- source: suite/rpl/t/rpl_json.test:29
INSERT INTO t1 VALUES (1, '{"a": 2}');
--#
-- source: suite/rpl/t/rpl_json.test:30
INSERT INTO t1 VALUES (2, '[1,2]');
--#
-- source: suite/rpl/t/rpl_json.test:31
INSERT INTO t1 VALUES (3, '{"a":"b", "c":"d","ab":"abc", "bc": ["x", "y"]}');
--#
-- source: suite/rpl/t/rpl_json.test:32
INSERT INTO t1 VALUES (4, '["here", ["I", "am"], "!!!"]');
--#
-- source: suite/rpl/t/rpl_json.test:33
INSERT INTO t1 VALUES (5, '"scalar string"');
--#
-- source: suite/rpl/t/rpl_json.test:34
INSERT INTO t1 VALUES (6, 'true');
--#
-- source: suite/rpl/t/rpl_json.test:35
INSERT INTO t1 VALUES (7, 'false');
--#
-- source: suite/rpl/t/rpl_json.test:36
INSERT INTO t1 VALUES (8, 'null');
--#
-- source: suite/rpl/t/rpl_json.test:37
INSERT INTO t1 VALUES (9, '-1');
--#
-- source: suite/rpl/t/rpl_json.test:38
INSERT INTO t1 VALUES (10, CAST(CAST(1 AS UNSIGNED) AS JSON));
--#
-- source: suite/rpl/t/rpl_json.test:39
INSERT INTO t1 VALUES (11, '32767');
--#
-- source: suite/rpl/t/rpl_json.test:40
INSERT INTO t1 VALUES (12, '32768');
--#
-- source: suite/rpl/t/rpl_json.test:41
INSERT INTO t1 VALUES (13, '-32768');
--#
-- source: suite/rpl/t/rpl_json.test:42
INSERT INTO t1 VALUES (14, '-32769');
--#
-- source: suite/rpl/t/rpl_json.test:43
INSERT INTO t1 VALUES (15, '2147483647');
--#
-- source: suite/rpl/t/rpl_json.test:44
INSERT INTO t1 VALUES (16, '2147483648');
--#
-- source: suite/rpl/t/rpl_json.test:45
INSERT INTO t1 VALUES (17, '-2147483648');
--#
-- source: suite/rpl/t/rpl_json.test:46
INSERT INTO t1 VALUES (18, '-2147483649');
--#
-- source: suite/rpl/t/rpl_json.test:47
INSERT INTO t1 VALUES (19, '18446744073709551615');
--#
-- source: suite/rpl/t/rpl_json.test:48
INSERT INTO t1 VALUES (20, '18446744073709551616');
--#
-- source: suite/rpl/t/rpl_json.test:49
INSERT INTO t1 VALUES (21, '3.14');
--#
-- source: suite/rpl/t/rpl_json.test:50
INSERT INTO t1 VALUES (22, '{}');
--#
-- source: suite/rpl/t/rpl_json.test:51
INSERT INTO t1 VALUES (23, '[]');
--#
-- source: suite/rpl/t/rpl_json.test:52
INSERT INTO t1 VALUES (24, CAST(CAST('2015-01-15 23:24:25' AS DATETIME) AS JSON));
--#
-- source: suite/rpl/t/rpl_json.test:53
INSERT INTO t1 VALUES (25, CAST(CAST('23:24:25' AS TIME) AS JSON));
--#
-- source: suite/rpl/t/rpl_json.test:54
INSERT INTO t1 VALUES (26, CAST(CAST('2015-01-15' AS DATE) AS JSON));
--#
-- source: suite/rpl/t/rpl_json.test:56
INSERT INTO t1 VALUES (28, CAST(ST_GeomFromText('POINT(1 1)') AS JSON));
--#
-- source: suite/rpl/t/rpl_json.test:58
INSERT INTO t1 VALUES (30, CAST(x'cafebabe' AS JSON));
--#
-- source: suite/rpl/t/rpl_json.test:62
CREATE TABLE t2 (i INT PRIMARY KEY, j JSON);
--#
-- source: suite/rpl/t/rpl_json.test:64
SELECT *, JSON_TYPE(j) FROM t2 ORDER BY i;
--#
-- source: suite/rpl/t/rpl_json.test:67
CREATE TABLE t3 (i INT PRIMARY KEY, txt TEXT);
--#
-- source: suite/rpl/t/rpl_json.test:69
SELECT *, JSON_TYPE(txt) FROM t3 ORDER BY i;
--#
-- source: suite/rpl/t/rpl_json.test:72
CREATE TABLE t4 (i INT PRIMARY KEY, j JSON);
--#
-- source: suite/rpl/t/rpl_json.test:74
SELECT *, JSON_TYPE(j) FROM t4 ORDER BY i;
--#
-- source: suite/rpl/t/rpl_json.test:80
CREATE TABLE t5 (id INT PRIMARY KEY AUTO_INCREMENT, j JSON, x INT);
--#
-- source: suite/rpl/t/rpl_json.test:81
INSERT INTO t5(j) VALUES (NULL), (CAST(0 AS JSON)), (CAST(1 AS JSON)),
(CAST(2 AS JSON)), (CAST(3 AS JSON)), (CAST(3.14 AS JSON)), ('3.14'),
('"0"'), ('"1"'), ('"2"'), ('"3"'), ('true'), ('false'), ('"true"'),
('"false"'), ('null'), ('"null"'), (JSON_ARRAY(1, 2, 3)), ('"[1, 2, 3]"'),
(JSON_ARRAY(1.0e0, 2.0e0, 3.0e0)), (JSON_ARRAY(1, 2, 3.1)),
(JSON_OBJECT()), (JSON_OBJECT('a', 'b')), (JSON_OBJECT('a', 'c'));
--#
-- source: suite/rpl/t/rpl_json.test:87
SELECT * FROM t5 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:90
UPDATE t5 SET x = 1 WHERE j = 0;
--#
-- source: suite/rpl/t/rpl_json.test:91
SELECT * FROM t5 WHERE x = 1 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:94
UPDATE t5 SET x = 2 WHERE j = "0";
--#
-- source: suite/rpl/t/rpl_json.test:95
SELECT * FROM t5 WHERE x = 2 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:98
UPDATE t5 SET x = 3 WHERE j = true;
--#
-- source: suite/rpl/t/rpl_json.test:99
SELECT * FROM t5 WHERE x = 3 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:102
UPDATE t5 SET x = 4 WHERE j = false;
--#
-- source: suite/rpl/t/rpl_json.test:103
SELECT * FROM t5 WHERE x = 4 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:106
UPDATE t5 SET x = 5 WHERE j = 'true';
--#
-- source: suite/rpl/t/rpl_json.test:107
SELECT * FROM t5 WHERE x = 5 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:110
UPDATE t5 SET x = 6 WHERE j = 'false';
--#
-- source: suite/rpl/t/rpl_json.test:111
SELECT * FROM t5 WHERE x = 6 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:114
UPDATE t5 SET x = 7 WHERE j = '[1, 2, 3]';
--#
-- source: suite/rpl/t/rpl_json.test:115
SELECT * FROM t5 WHERE x = 7 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:118
UPDATE t5 SET x = 8 WHERE j = JSON_ARRAY(1, 2, 3);
--#
-- source: suite/rpl/t/rpl_json.test:119
SELECT * FROM t5 WHERE x = 8 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:122
UPDATE t5 SET x = 9 WHERE j = 3.14;
--#
-- source: suite/rpl/t/rpl_json.test:123
SELECT * FROM t5 WHERE x = 9 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:126
UPDATE t5 SET x = 10 WHERE j = '3.14';
--#
-- source: suite/rpl/t/rpl_json.test:127
SELECT * FROM t5 WHERE x = 10 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:130
UPDATE t5 SET x = 11 WHERE j = CAST('{"a":"b"}' AS JSON);
--#
-- source: suite/rpl/t/rpl_json.test:131
SELECT * FROM t5 WHERE x = 11 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:134
UPDATE t5 SET x = 12 WHERE JSON_EXTRACT(j, '$[0]') = 1;
--#
-- source: suite/rpl/t/rpl_json.test:135
SELECT * FROM t5 WHERE x = 12 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:138
UPDATE t5 SET x = 13 WHERE JSON_EXTRACT(j, '$[0]') = '1';
--#
-- source: suite/rpl/t/rpl_json.test:139
SELECT * FROM t5 WHERE x = 13 ORDER BY id;
--#
-- source: suite/rpl/t/rpl_json.test:146
INSERT INTO t2 SELECT i, j FROM t1 ORDER BY j, i;
--#
-- source: suite/rpl/t/rpl_json.test:147
INSERT INTO t2 SELECT i + 100, j FROM t1 ORDER BY j DESC, i;
--#
-- source: suite/rpl/t/rpl_json.test:148
INSERT INTO t2 SELECT id + 200, j FROM t5 ORDER BY j, id;
--#
-- source: suite/rpl/t/rpl_json.test:149
INSERT INTO t2 SELECT id + 300, j FROM t5 ORDER BY j DESC, id;
--#
-- source: suite/rpl/t/rpl_json.test:156
ALTER TABLE t1 ADD COLUMN j2 JSON;
--#
-- source: suite/rpl/t/rpl_json.test:158
UPDATE t1 SET j2 = JSON_ARRAY(JSON_TYPE(j));
--#
-- source: suite/rpl/t/rpl_json.test:161
UPDATE t1 SET j2 = CAST(JSON_VALID(j) AS JSON);
--#
-- source: suite/rpl/t/rpl_json.test:164
UPDATE t1 SET j2 = JSON_KEYS(j);
--#
-- source: suite/rpl/t/rpl_json.test:167
UPDATE t1 SET j2 = JSON_ARRAY(j,j,j);
--#
-- source: suite/rpl/t/rpl_json.test:170
UPDATE t1 SET j2 = JSON_EXTRACT(j2, '$[1]');
--#
-- source: suite/rpl/t/rpl_json.test:173
UPDATE t1 SET j2 = JSON_REMOVE(j, '$[1]');
--#
-- source: suite/rpl/t/rpl_json.test:176
UPDATE t1 SET j2 = JSON_ARRAY_APPEND(j, '$[1]', 'abc');
--#
-- source: suite/rpl/t/rpl_json.test:179
UPDATE t1 SET j2 = JSON_SET(j, '$[1]', 'abc');
--#
-- source: suite/rpl/t/rpl_json.test:182
UPDATE t1 SET j2 = JSON_INSERT(j, '$[1]', 'abc');
--#
-- source: suite/rpl/t/rpl_json.test:185
UPDATE t1 SET j2 = JSON_REPLACE(j, '$[1]', 'abc');
--#
-- source: suite/rpl/t/rpl_json.test:188
UPDATE t1 SET j2 = JSON_MERGE_PATCH(j, '{"a": "patched", "c": null}');
--#
-- source: suite/rpl/t/rpl_json.test:191
UPDATE t1 SET j2 = JSON_MERGE_PRESERVE(j, j);
--#
-- source: suite/rpl/t/rpl_json.test:194
UPDATE t1 SET j2 = JSON_SEARCH(j, 'one', 'abc');
--#
-- source: suite/rpl/t/rpl_json.test:197
UPDATE t1 SET j2 = CAST(JSON_CONTAINS(j, '[1]') AS JSON);
--#
-- source: suite/rpl/t/rpl_json.test:200
UPDATE t1 SET j2 = CAST(JSON_CONTAINS_PATH(j, 'one', '$.a') AS JSON);
--#
-- source: suite/rpl/t/rpl_json.test:203
UPDATE t1 SET j2 = CAST(JSON_LENGTH(j) AS JSON);
--#
-- source: suite/rpl/t/rpl_json.test:206
UPDATE t1 SET j2 = CAST(JSON_DEPTH(j) AS JSON);
--#
-- source: suite/rpl/t/rpl_json.test:209
UPDATE t1 SET j2 = JSON_OBJECT('a', j, 'b', j);
--#
-- source: suite/rpl/t/rpl_json.test:212
UPDATE t1 SET j2 = JSON_ARRAY(JSON_UNQUOTE(j));
--#
-- source: suite/rpl/t/rpl_json.test:215
UPDATE t1 SET j2 = CAST(JSON_QUOTE(CAST(j AS CHAR)) AS JSON);
--#
-- source: suite/rpl/t/rpl_json.test:218
ALTER TABLE t1 ADD COLUMN j3 JSON AS (JSON_EXTRACT(j2, '$.abc'));
--#
-- source: suite/rpl/t/rpl_json.test:220
UPDATE t1 SET j2 = JSON_OBJECT('abc', j);
--#
-- source: suite/rpl/t/rpl_json.test:246
CREATE TABLE data_table (pkey INT PRIMARY KEY AUTO_INCREMENT,
                         txt TEXT, vcol VARCHAR(20), num INT,
                         gcol INT AS (num * 2) VIRTUAL);
--#
-- source: suite/rpl/t/rpl_json.test:250
CREATE TABLE json_data (nkey INT PRIMARY KEY AUTO_INCREMENT, jcol JSON);
--#
-- source: suite/rpl/t/rpl_json.test:253
INSERT INTO data_table(txt, vcol, num) VALUES ('ailemac', 'namor', 15),
                                              ('nielk', 'uciov', 12),
                                              ('nuicarc', 'ierdna', 13),
                                              ('ihcseruj', 'elisav', 14),
                                              ('qweasdas', 'jugcvb', 16);
--#
-- source: suite/rpl/t/rpl_json.test:260
INSERT INTO json_data(jcol) SELECT JSON_OBJECTAGG(pkey, gcol) FROM data_table;
--#
-- source: suite/rpl/t/rpl_json.test:261
INSERT INTO json_data(jcol) SELECT JSON_ARRAYAGG(txt) FROM data_table;
--#
-- source: suite/rpl/t/rpl_json.test:262
INSERT INTO json_data(jcol) SELECT JSON_ARRAYAGG(gcol) FROM data_table;
--#
-- source: suite/rpl/t/rpl_json.test:263
INSERT INTO json_data(jcol) SELECT JSON_OBJECTAGG(num , vcol) FROM data_table;
--#
-- source: suite/rpl/t/rpl_json.test:264
INSERT INTO json_data(jcol) SELECT JSON_OBJECTAGG(pkey , txt) FROM data_table;
--#
-- source: suite/rpl/t/rpl_json.test:265
INSERT INTO json_data(jcol) SELECT JSON_ARRAYAGG(pkey) FROM data_table;
--#
-- source: suite/rpl/t/rpl_json.test:273
SELECT * FROM json_data;
--#
-- source: suite/rpl/t/rpl_json.test:274
SELECT JSON_OBJECTAGG(t1.pkey, t2.jcol) FROM data_table AS t1, json_data AS t2
WHERE t2.nkey = 6;
--#
-- source: suite/rpl/t/rpl_json.test:276
SELECT JSON_ARRAYAGG(jcol) FROM json_data;
--#
-- source: suite/rpl/t/rpl_json.test:286
UPDATE json_data SET jcol= (SELECT JSON_ARRAYAGG(vcol) FROM data_table) WHERE nkey = 1;
--#
-- source: suite/rpl/t/rpl_json.test:292
SELECT * FROM json_data WHERE nkey = 1;
--#
-- source: suite/rpl/t/rpl_json.test:302
DELETE FROM json_data WHERE jcol  = (SELECT JSON_ARRAYAGG(pkey) FROM data_table);
--#
-- source: suite/rpl/t/rpl_json.test:316
DROP TABLE data_table;
--#
-- source: suite/rpl/t/rpl_json.test:317
DROP TABLE json_data;
--#
-- source: suite/rpl/t/rpl_json.test:329
CREATE TABLE data (pkey INT PRIMARY KEY AUTO_INCREMENT,
                         txt TEXT, vcol VARCHAR(20), num INT,
                         gcol INT AS (num * 2) VIRTUAL,
                         gcol2 JSON AS (JSON_PRETTY(JSON_OBJECT(num,gcol))));
--#
-- source: suite/rpl/t/rpl_json.test:334
CREATE TABLE json_data(pk INT PRIMARY KEY AUTO_INCREMENT, jcol TEXT, jgcol TEXT AS (JSON_PRETTY(jcol)));
--#
-- source: suite/rpl/t/rpl_json.test:337
INSERT INTO data (txt, vcol, num) VALUES ('abc', 'namotgr', 150),
                                         ('fwjh4', 'ucierov', 142),
                                         ('8942rhkjh', 'roiu3r', 913),
                                         ('imfmf', 'r3jr2', 15),
                                         ('32rj2jr', 'r2ihrhr', 32);
--#
-- source: suite/rpl/t/rpl_json.test:344
INSERT INTO json_data(jcol) SELECT JSON_PRETTY(JSON_OBJECTAGG(pkey, gcol)) FROM data;
--#
-- source: suite/rpl/t/rpl_json.test:345
INSERT INTO json_data(jcol) SELECT JSON_PRETTY(JSON_ARRAYAGG(txt)) FROM data;
--#
-- source: suite/rpl/t/rpl_json.test:346
INSERT INTO json_data(jcol) SELECT JSON_PRETTY(JSON_PRETTY(gcol2)) FROM data;
--#
-- source: suite/rpl/t/rpl_json.test:347
INSERT INTO json_data(jcol) SELECT JSON_PRETTY(JSON_OBJECT(num , vcol)) FROM data;
--#
-- source: suite/rpl/t/rpl_json.test:348
INSERT INTO json_data(jcol) SELECT JSON_PRETTY(JSON_OBJECTAGG(pkey , txt)) FROM data;
--#
-- source: suite/rpl/t/rpl_json.test:349
INSERT INTO json_data(jcol) SELECT JSON_PRETTY(JSON_ARRAY(gcol)) FROM data;
--#
-- source: suite/rpl/t/rpl_json.test:358
SELECT gcol2  FROM data;
--#
-- source: suite/rpl/t/rpl_json.test:371
UPDATE json_data SET jcol= (SELECT JSON_PRETTY(JSON_ARRAYAGG(gcol2)) FROM data) WHERE pk= 2;
--#
-- source: suite/rpl/t/rpl_json.test:372
UPDATE json_data SET jcol= (SELECT JSON_PRETTY(JSON_OBJECTAGG(pk,gcol)) FROM data) WHERE pk = 1;
--#
-- source: suite/rpl/t/rpl_json.test:389
DELETE FROM json_data WHERE JSON_PRETTY(jgcol)  = (SELECT JSON_PRETTY(JSON_OBJECTAGG(pkey,txt)) FROM data);
--#
-- source: suite/rpl/t/rpl_json.test:403
DROP TABLE data;
--#
-- source: suite/rpl/t/rpl_json.test:418
CREATE TABLE json_data(pk INT PRIMARY KEY AUTO_INCREMENT,
                       id INT,
                       jd JSON,
                       td TEXT,
                       gcol INT AS (JSON_STORAGE_SIZE(jd)),
                       gcol2 INT AS (JSON_STORAGE_FREE(jd)) VIRTUAL,
                       gcol3 JSON AS (JSON_ARRAY(id,jd,td,gcol,gcol2)),
                       gcol4 JSON AS (JSON_OBJECT(id,jd,gcol,td)) VIRTUAL);
--#
-- source: suite/rpl/t/rpl_json.test:429
INSERT INTO json_data(id,jd,td) VALUES(10, '{"a":1}', 'characters'),
                                      (20, '[10,20,30]', 'alphabet'),
                                      (30, '[{"a":"abc"},{"b":"abcd"}]', 'words'),
                                      (40, '{"key":["array", "of", "strings"]}', 'letters'),
                                      (50, '{"key":[{"key":"value"},{"key":"value2"}]}', 'strings');
--#
-- source: suite/rpl/t/rpl_json.test:450
UPDATE json_data SET jd = JSON_REPLACE(jd, '$[0].a',"a");
--#
-- source: suite/rpl/t/rpl_json.test:458
SELECT JSON_STORAGE_SIZE(gcol3), JSON_STORAGE_SIZE(gcol4) FROM json_data;
--#
-- source: suite/rpl/t/rpl_json.test:459
SELECT JSON_STORAGE_FREE(gcol3), JSON_STORAGE_FREE(gcol4) FROM json_data;
--#
-- source: suite/rpl/t/rpl_json.test:469
UPDATE json_data SET jd = JSON_SET(jd, '$.key[0]', "ar");
--#
-- source: suite/rpl/t/rpl_json.test:488
UPDATE json_data SET jd = JSON_REPLACE(jd, '$.key', "hello");
--#
-- source: suite/rpl/t/rpl_json.test:507
UPDATE json_data SET jd= JSON_SET(jd, '$.key', '["h","e","l","l","o"]');
--#
-- source: suite/rpl/t/rpl_json.test:520
CREATE VIEW json_data_view AS SELECT * FROM json_data;
--#
-- source: suite/rpl/t/rpl_json.test:521
UPDATE json_data_view SET jd = JSON_SET(jd, '$.key', '[]'),
                          jd = JSON_REMOVE(jd, '$[0].a');
--#
-- source: suite/rpl/t/rpl_json.test:541
DROP VIEW json_data_view;
--#
-- source: suite/rpl/t/rpl_json.test:555
CREATE TABLE json_data(pk INT PRIMARY KEY AUTO_INCREMENT,
                       id INT,
                       jd JSON,
                       td TEXT,
                       gcol JSON AS (JSON_EXTRACT(jd, '$[last -2 to last]')) VIRTUAL,
                       gcol2 VARCHAR(100) AS (JSON_EXTRACT(td, '$[0 to 3]')) STORED,
                       gcol3 JSON AS (JSON_EXTRACT(JSON_ARRAY(id,jd,td,gcol,gcol2),
                                                   '$[2][last -3 to last -1]')) VIRTUAL,
                       gcol4 JSON AS (JSON_EXTRACT(JSON_OBJECT(id,jd,gcol,td),
                                                   '$.id[0 to last]')) STORED,
                       key(gcol2));
--#
-- source: suite/rpl/t/rpl_json.test:569
INSERT INTO json_data(id,jd,td) VALUES(10, '["abc", "def", "ghi", "jkl", "mno"]',
                                           '["pqr", "stu", "vwx", "xyz"]'),
                                      (20, '[10, 20, 30, 40, 50]',
                                           '["alpha", "beta", "gamma", "delta"]'),
                                      (30, '["z", "y", "x", "w", "v"]',
                                           '["Bengaluru", "Mysuru", "Davangere", "Belagaum"]'),
                                      (40, '["array", "of", "strings", "and", "more"]',
                                           '[2, 3, 5, 7]'),
                                      (50, '[{"key":[{"key":"value"},{"key":"value2"}]},
                                             {"key":[{"key":"value3"},{"key":"value4"}]}]',
                                           '["N", "U", "L", "L"]');
--#
-- source: suite/rpl/t/rpl_json.test:596
UPDATE json_data SET jd = JSON_SET(jd, '$[1]', "replaced") WHERE
JSON_CONTAINS(JSON_EXTRACT(jd, '$[0 to last]'), '[10, 20, 30, 40, 50]');
--#
-- source: suite/rpl/t/rpl_json.test:605
SELECT JSON_EXTRACT(td, '$[0 to last]') FROM json_data;
--#
-- source: suite/rpl/t/rpl_json.test:625
CREATE TABLE json_data(pk INT PRIMARY KEY AUTO_INCREMENT,
                       id INT,
                       jd JSON,
                       td TEXT,
                       gcol VARCHAR(30) AS (JSON_EXTRACT(JSON_MERGE_PATCH(jd,JSON_OBJECT(id,td)), '$.a')) VIRTUAL,
                       KEY(gcol));
--#
-- source: suite/rpl/t/rpl_json.test:634
INSERT INTO json_data(id,jd,td) VALUES(10,'["a","b","c","d","e"]', "pink"),
                                      (20,'{"a":[1,2,6,7,9]}', "floyd"),
                                      (30,'{"a":["ears","nose","eyes"]}', "megadeth"),
                                      (40,'[null,null,"null",0,1]', "def"),
                                      (50,'{"a":null}', "leppard");
--#
-- source: suite/rpl/t/rpl_json.test:655
CREATE TABLE json_data2(field1 JSON);
--#
-- source: suite/rpl/t/rpl_json.test:656
INSERT INTO json_data2
SELECT JSON_MERGE_PATCH(JSON_ARRAYAGG(jd), JSON_OBJECTAGG(pk, jd))
FROM json_data;
--#
-- source: suite/rpl/t/rpl_json.test:660
CREATE TABLE json_data3(field1 JSON);
--#
-- source: suite/rpl/t/rpl_json.test:661
INSERT INTO json_data3
SELECT JSON_MERGE_PATCH(JSON_OBJECTAGG(id, gcol), JSON_ARRAYAGG(td))
FROM json_data;
--#
-- source: suite/rpl/t/rpl_json.test:665
CREATE TABLE json_data4(field1 JSON);
--#
-- source: suite/rpl/t/rpl_json.test:666
INSERT INTO json_data4
SELECT JSON_MERGE_PATCH(JSON_OBJECT(id, jd), JSON_ARRAY(gcol))
FROM json_data;
--#
-- source: suite/rpl/t/rpl_json.test:675
SELECT * FROM json_data2;
--#
-- source: suite/rpl/t/rpl_json.test:676
SELECT * FROM json_data3;
--#
-- source: suite/rpl/t/rpl_json.test:677
SELECT * FROM json_data4;
--#
-- source: suite/rpl/t/rpl_json.test:679
SELECT JSON_MERGE_PATCH(t1.field1, t2.field1) FROM json_data2 as t1, json_data3 as t2;
--#
-- source: suite/rpl/t/rpl_json.test:682
SELECT JSON_MERGE_PRESERVE(t1.field1, t2.field1) FROM json_data3 as t1, json_data4 as t2;
--#
-- source: suite/rpl/t/rpl_json.test:689
UPDATE json_data SET jd = JSON_SET(jd, '$[1]', JSON_MERGE_PATCH(JSON_ARRAY(pk),JSON_ARRAY(td))) WHERE id IN (10,40);
--#
-- source: suite/rpl/t/rpl_json.test:706
DROP TABLE json_data, json_data2, json_data3, json_data4;
--#
-- source: suite/rpl/t/rpl_json.test:718
CREATE TABLE json_data(j json);
--#
-- source: suite/rpl/t/rpl_json.test:719
INSERT INTO json_data VALUES('{"a":1, "b":"trucks", "c":[1,2,3], "d":"taste", "e":"93-01-01", "f":"03:48:07"}');
--#
-- source: suite/rpl/t/rpl_json.test:720
INSERT INTO json_data VALUES('{"a":2, "b":"rickshaws", "c":{"key":"value"}, "d":"smell" , "e":"12-11-12", "f":"09:09:10"}');
--#
-- source: suite/rpl/t/rpl_json.test:721
INSERT INTO json_data VALUES('{"a":3, "b":"cars", "c":["a","b","c","d"], "d":"sight", "e":"01-01-01", "f":"05:18:12"}');
--#
-- source: suite/rpl/t/rpl_json.test:722
INSERT INTO json_data VALUES('{"a":4, "b":"bikes", "c":{"a":[1,2]}, "d":"hearing", "e":"98-05-06", "f":"00:00:00" }');
--#
-- source: suite/rpl/t/rpl_json.test:723
INSERT INTO json_data VALUES('{"a":5, "b":"mopeds", "c":["one", "two", "three"], "d":"touch", "e":"56-12-07", "f":"12:12:12"}');
--#
-- source: suite/rpl/t/rpl_json.test:725
CREATE TABLE data(i INT, v VARCHAR(10), j JSON, b BLOB, d DATE, t TIME, n JSON);
--#
-- source: suite/rpl/t/rpl_json.test:733
SELECT * FROM data;
--#
-- source: suite/rpl/t/rpl_json.test:752
SELECT j,v FROM data;
--#
-- source: suite/rpl/t/rpl_json.test:779
DROP TABLE data,json_data;
--#
-- source: suite/rpl/t/rpl_json.test:797
INSERT INTO t VALUES ('["abc", "abcdefghij"]');
--#
-- source: suite/rpl/t/rpl_json.test:798
UPDATE t SET j = JSON_SET(j, '$[0]', 'a');
--#
-- source: suite/rpl/t/rpl_json.test:800
SELECT j, JSON_STORAGE_SIZE(j), JSON_STORAGE_FREE(j) FROM t;
--#
-- source: suite/rpl/t/rpl_json.test:802
INSERT INTO t VALUES ('["a", "abcdefghij"]');
--#
-- source: suite/rpl/t/rpl_killed_ddl.test:72
DROP TRIGGER IF EXISTS tr3;
--#
-- source: suite/rpl/t/rpl_killed_ddl.test:73
DROP TRIGGER IF EXISTS tr4;
--#
-- source: suite/rpl/t/rpl_killed_ddl.test:86
CREATE PROCEDURE p1 (OUT rownum INT)
    BEGIN
        SELECT COUNT(*) INTO rownum FROM t1;
    END;
    //
DELIMITER ;//

CREATE SERVER s1
FOREIGN DATA WRAPPER mysql
OPTIONS (USER 'user1', HOST '192.168.1.106', DATABASE 'test');

CREATE TABLE t1 (a int);
CREATE TABLE t3 (a int);

DELIMITER;
--#
-- source: suite/rpl/t/rpl_late_abort.test:44
SELECT c1 FROM t1 WHERE c1=0 FOR UPDATE;
--#
-- source: suite/rpl/t/rpl_lcase_tblnames_rewrite_db.test:36
CREATE TABLE T1 (a int);
--#
-- source: suite/rpl/t/rpl_loaddata_charset.test:12
create table t1 (a varchar(10) character set utf8mb3);
--#
-- source: suite/rpl/t/rpl_loaddata_m.test:20
CREATE TABLE t1(a INT, b INT, UNIQUE(b));
--#
-- source: suite/rpl/t/rpl_loaddata_m.test:29
SELECT COUNT(*) FROM mysqltest.t1;
--#
-- source: suite/rpl/t/rpl_loaddata_map.test:34
create table t1 (id int not null primary key auto_increment);
--#
-- source: suite/rpl/t/rpl_loaddata_map.test:49
create table t2 (id int not null primary key auto_increment);
--#
-- source: suite/rpl/t/rpl_loaddata_map.test:51
select @@session.read_buffer_size - @@session.max_allowed_packet > 0 ;
--#
-- source: suite/rpl/t/rpl_loaddata_simple.test:4
CREATE TABLE t1 (word CHAR(20) NOT NULL);
--#
-- source: suite/rpl/t/rpl_loaddata_special_character.test:18
INSERT INTO t1 VALUES(1, 1), (2, 2);
--#
-- source: suite/rpl/t/rpl_loaddata_special_character.test:24
FIELDS TERMINATED BY '\b' ENCLOSED BY '\0'
     LINES TERMINATED BY '\n\r';
--#
-- source: suite/rpl/t/rpl_loaddata_symlink.test:12
create table t1(a int not null auto_increment, b int, primary key(a) );
--#
-- source: suite/rpl/t/rpl_loadfile.test:75
CREATE TABLE t1 (t text);
--#
-- source: suite/rpl/t/rpl_locale.test:9
create table t1 (s1 char(10));
--#
-- source: suite/rpl/t/rpl_locale.test:11
insert into t1 values (date_format('2001-01-01','%W'));
--#
-- source: suite/rpl/t/rpl_long_invoker_hostname.test:23
CREATE TABLE t1(counter INT);
--#
-- source: suite/rpl/t/rpl_many_optimize.test:6
create table t1 (a int not null auto_increment primary key, b int, key(b));
--#
-- source: suite/rpl/t/rpl_many_optimize.test:7
INSERT INTO t1 (a) VALUES (1),(2);
--#
-- source: suite/rpl/t/rpl_master_connection.test:32
SELECT user, plugin FROM mysql.user WHERE user NOT IN ('root', 'mysql.sys','mysql.session', 'mysql.infoschema');
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:21
CREATE TABLE logtbl (sect INT, test INT, count INT);
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:24
INSERT INTO t1 SELECT 2*a+3 FROM t1;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:49
SELECT SQL_CALC_FOUND_ROWS * FROM t1 WHERE a > 5 ORDER BY a LIMIT 1;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:60
SELECT SQL_CALC_FOUND_ROWS * FROM t1 WHERE a < 5 ORDER BY a LIMIT 1;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:71
SELECT * FROM logtbl WHERE sect = 1 ORDER BY sect,test;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:91
SELECT log_rows(2,1), log_rows(2,2);
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:105
INSERT INTO t2 VALUES (2,3), (2,4);
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:109
DROP TRIGGER t2_tr;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:120
INSERT INTO t2 VALUES (2,5), (2,6);
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:151
SELECT * FROM logtbl WHERE sect = 2 ORDER BY sect,test;
--#
-- source: suite/rpl/t/rpl_mix_found_rows.test:156
DROP TABLE t1, t2, logtbl;
--#
-- source: suite/rpl/t/rpl_mix_missing_data_on_slave.test:45
CREATE TABLE `t1` (
  `id` bigint unsigned NOT NULL auto_increment,
  `val` varchar(255),
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/rpl/t/rpl_mix_missing_data_on_slave.test:51
INSERT INTO t1 (val) VALUES (REPEAT('a', 255));
--#
-- source: suite/rpl/t/rpl_mix_missing_data_on_slave.test:52
INSERT INTO t1 (val) SELECT val FROM t1;
--#
-- source: suite/rpl/t/rpl_mix_row_default_as_expr_alter.test:28
CREATE TABLE t1 (z VARCHAR(36));
--#
-- source: suite/rpl/t/rpl_mix_row_default_as_expr_alter.test:30
ALTER TABLE t1 ADD COLUMN a char(36) DEFAULT (PI());
--#
-- source: suite/rpl/t/rpl_mix_row_default_as_expr_alter.test:32
ALTER TABLE t1 ADD COLUMN b char(36) DEFAULT (RAND());
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:43
DROP TABLE IF EXISTS t1,t2,t3,t4,t5,t6,t7,t8;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:44
CREATE TABLE t1 (`bit_key` bit, `bit` bit, key (`bit_key` )) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:45
CREATE TABLE t2 (`bit_key` bit(4), `bit` bit, key (`bit_key` )) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:46
CREATE TABLE t3 (`bit_key` bit(7), `bit` bit, key (`bit_key` )) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:47
CREATE TABLE t4 (`bit_key` bit(8), `bit` bit, key (`bit_key` )) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:48
CREATE TABLE t5 (`bit_key` bit(9), `bit` bit, key (`bit_key` )) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:49
CREATE TABLE t6 (`bit_key` bit(14), `bit` bit, key (`bit_key` )) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:50
CREATE TABLE t7 (`bit_key` bit(15), `bit` bit, key (`bit_key` )) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:51
CREATE TABLE t8 (`bit_key` bit(16), `bit` bit, key (`bit_key` )) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:54
INSERT INTO `t1` ( `bit` ) VALUES ( 0 );
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:55
DELETE FROM `t1` WHERE `bit` < 2 LIMIT 4;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:57
INSERT INTO `t2` ( `bit` ) VALUES ( 0 );
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:58
DELETE FROM `t2` WHERE `bit` < 2 LIMIT 4;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:60
INSERT INTO `t3` ( `bit` ) VALUES ( 0 );
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:61
DELETE FROM `t3` WHERE `bit` < 2 LIMIT 4;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:63
INSERT INTO `t4` ( `bit` ) VALUES ( 0 );
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:64
DELETE FROM `t4` WHERE `bit` < 2 LIMIT 4;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:66
INSERT INTO `t5` ( `bit` ) VALUES ( 0 );
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:67
DELETE FROM `t5` WHERE `bit` < 2 LIMIT 4;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:69
INSERT INTO `t6` ( `bit` ) VALUES ( 0 );
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:70
DELETE FROM `t6` WHERE `bit` < 2 LIMIT 4;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:72
INSERT INTO `t7` ( `bit` ) VALUES ( 0 );
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:73
DELETE FROM `t7` WHERE `bit` < 2 LIMIT 4;
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:75
INSERT INTO `t8` ( `bit` ) VALUES ( 0 );
--#
-- source: suite/rpl/t/rpl_mixed_bit_pk.test:76
DELETE FROM `t8` WHERE `bit` < 2 LIMIT 4;
--#
-- source: suite/rpl/t/rpl_msr_temp_table_prevents_switch_global_binlog_format.test:82
CREATE TEMPORARY TABLE temp1(a INT);
--#
-- source: suite/rpl/t/rpl_mts_delete_file_event.test:27
CREATE TABLE t1 (c1 INT KEY) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:33
CREATE TABLE parent (a INT NOT NULL PRIMARY KEY, b VARCHAR(50));
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:34
CREATE TABLE child ( a INT NOT NULL PRIMARY KEY, b INT,
  FOREIGN KEY(a) REFERENCES parent (a) ON DELETE RESTRICT);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:37
INSERT INTO parent VALUES (1, 'a1');
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:38
INSERT INTO parent VALUES (2, 'a2');
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:39
INSERT INTO parent VALUES (3, 'a3');
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:40
INSERT INTO parent VALUES (4, 'a4');
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:42
INSERT INTO child VALUES (1,1);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:43
INSERT INTO child VALUES (2,1);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:44
INSERT INTO child VALUES (3,1);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:45
INSERT INTO child VALUES (4,1);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:55
DELETE FROM child WHERE a=3;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_applier_error_concurrent_stop_slave.test:59
DELETE FROM parent WHERE a=3;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_crash.test:13
CREATE TABLE t1(c1 INT PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_crash.test:14
CREATE TABLE t2(c1 INT PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_crash.test:25
INSERT INTO t2 VALUES(99);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:17
CREATE TABLE t1 (a int primary key) engine=innodb;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:18
CREATE TABLE t2 (a int primary key) engine=innodb;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:19
CREATE TABLE t3 (a int primary key) engine=innodb;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:20
CREATE TABLE t4 (a int primary key) engine=innodb;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:42
INSERT INTO t1 values (0);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:47
UPDATE t2 SET a= a+1 WHERE a=3;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:52
INSERT INTO t3 values (1),(2),(3);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:53
UPDATE t3 SET a= a+1 WHERE a=3;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:58
INSERT INTO t4 values (1),(2),(3);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:59
UPDATE t4 SET a= a+1 WHERE a=3;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:65
UPDATE t1 SET a= a+1 WHERE a=3;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:79
INSERT INTO t1 (a) VALUES (4);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:80
INSERT INTO t2 (a) VALUES (4);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:81
INSERT INTO t3 (a) VALUES (4);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_recovery.test:82
INSERT INTO t4 (a) VALUES (4);
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_timestamping.test:46
INSERT INTO t1 SET a=2;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_timestamping.test:50
INSERT INTO t1 SET a=3;
--#
-- source: suite/rpl/t/rpl_mts_logical_clock_timestamping.test:125
INSERT INTO t1 SET a=0;
--#
-- source: suite/rpl/t/rpl_mts_pending_max.test:65
CREATE TABLE db1.t (c1 INT PRIMARY KEY, a TEXT) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_mts_pending_max.test:66
CREATE TABLE db2.t (c1 INT PRIMARY KEY, a TEXT) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order.test:93
CREATE TABLE t1 (a INT, id INT AUTO_INCREMENT KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order.test:117
SELECT * FROM t1 WHERE id <> a;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:32
INSERT INTO t1 VALUES(1, NULL),(2, 2), (3, NULL), (4, 4), (5, NULL), (6, 6);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:60
INSERT INTO t1 VALUES(11, NULL);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:61
DELETE   FROM t1 WHERE c2 <= 3;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:66
INSERT INTO t1 VALUES(11, 11);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:96
INSERT INTO t1 VALUES(20, NULL);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:100
INSERT INTO t1 VALUES(21, NULL);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:103
INSERT INTO t1 VALUES(22, 22);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:105
INSERT INTO t1 VALUES(23, 23);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:106
INSERT INTO t1 VALUES(24, 24);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:107
INSERT INTO t1 VALUES(25, 25);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:113
INSERT INTO t1 VALUES(21, 21);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:150
INSERT INTO t1 VALUES(1, NULL),(2, 2), (3, NULL), (4, 4), (5, NULL), (32, 32);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:160
INSERT INTO t1 VALUES(30, NULL);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:165
INSERT INTO t1 VALUES(31, NULL);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:166
INSERT INTO t1 VALUES(33, NULL);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:173
INSERT INTO t1 VALUES(31, 31);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:179
INSERT INTO t1 VALUES(33, 33);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:216
CREATE TABLE t2(database_name VARCHAR(200), table_name VARCHAR(200));
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:217
INSERT INTO t2 SELECT database_name, table_name FROM mysql.innodb_table_stats;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:256
INSERT INTO t1 VALUES(50, 50);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:261
INSERT INTO t1 VALUES(51, NULL);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:263
INSERT INTO t1 VALUES(52, 52);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:265
INSERT INTO t1 VALUES(53, 53);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:266
INSERT INTO t1 VALUES(54, 54);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:267
INSERT INTO t1 VALUES(55, 55);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock.test:273
INSERT INTO t1 VALUES(51, 51);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock_error.test:83
INSERT INTO t1 VALUES(1, 1),(2, 2);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock_error.test:97
INSERT INTO t1 VALUES(3, 1);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock_error.test:103
DELETE   FROM t1 WHERE c2 <= 1;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock_error.test:104
INSERT INTO t2 values(1);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_deadlock_error.test:114
INSERT INTO t1 VALUES(3, 3);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:19
CREATE TABLE t_w1 (c1 int PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:20
CREATE TABLE t_w2 (c1 int PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:21
CREATE TABLE t_w3 (c1 int PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:22
CREATE TABLE t_w4 (c1 int PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:26
INSERT INTO t_w2 VALUES(1);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:33
INSERT INTO t_w1 VALUES(1);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:34
INSERT INTO t_w1 VALUES(2);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:35
INSERT INTO t_w1 VALUES(3);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:36
INSERT INTO t_w1 VALUES(4);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:37
INSERT INTO t_w1 VALUES(5);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:42
INSERT INTO t_w2 VALUES(2);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:46
INSERT INTO t_w3 VALUES(1);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:47
INSERT INTO t_w3 VALUES(2);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:48
INSERT INTO t_w3 VALUES(3);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:49
INSERT INTO t_w3 VALUES(4);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:52
INSERT INTO t_w4 VALUES(1);
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:83
DELETE FROM t_w2 WHERE c1 = 1;
--#
-- source: suite/rpl/t/rpl_mts_replica_preserve_commit_order_error.test:98
DROP TABLE t_w1, t_w2, t_w3, t_w4;
--#
-- source: suite/rpl/t/rpl_mts_spco_deadlock_hang_on_non_temp_error.test:116
DELETE t1 FROM t1 FORCE INDEX (c2) WHERE c2 <= 1;
--#
-- source: suite/rpl/t/rpl_mts_spco_deadlock_hang_on_non_temp_error.test:123
INSERT INTO t1 values(10,10);
--#
-- source: suite/rpl/t/rpl_mts_spco_deadlock_slave_trans_retries_hang.test:190
INSERT INTO t1 VALUES(24, NULL);
--#
-- source: suite/rpl/t/rpl_mts_spco_deadlock_slave_trans_retries_hang.test:194
INSERT INTO t1 VALUES(26, 26);
--#
-- source: suite/rpl/t/rpl_mts_spco_deadlock_slave_trans_retries_hang.test:195
INSERT INTO t1 VALUES(27, 27);
--#
-- source: suite/rpl/t/rpl_mts_spco_deadlock_slave_trans_retries_hang.test:196
INSERT INTO t1 VALUES(28, 28);
--#
-- source: suite/rpl/t/rpl_mts_stop_slave_report_pos.test:37
CREATE TABLE db1.t1 ( id INT(11) PRIMARY KEY ) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_mts_stop_slave_report_pos.test:38
CREATE TABLE db2.t1 ( id INT(11) PRIMARY KEY ) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_mts_stop_slave_report_pos.test:39
INSERT INTO db1.t1 VALUES (40);
--#
-- source: suite/rpl/t/rpl_mts_stop_slave_report_pos.test:40
INSERT INTO db2.t1 VALUES (40);
--#
-- source: suite/rpl/t/rpl_mts_stop_slave_report_pos.test:89
INSERT INTO db1.t1 VALUES (50);
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:20
drop table if exists a;
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:22
CREATE TABLE a (i INT);
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:23
INSERT INTO a VALUES(1);
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:24
DELETE alias FROM a alias WHERE alias.i=1;
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:25
SELECT * FROM a;
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:26
insert into a values(2),(3);
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:27
delete alias FROM a alias where alias.i=2;
--#
-- source: suite/rpl/t/rpl_multi_delete2.test:28
select * from a;
--#
-- source: suite/rpl/t/rpl_multi_engine.test:18
CREATE TABLE t1 (id MEDIUMINT NOT NULL, b1 BIT(8), vc
VARCHAR(255), bc CHAR(255), d DECIMAL(10,4) DEFAULT 0, f FLOAT DEFAULT
0, total BIGINT UNSIGNED, y YEAR, t TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP 
ON UPDATE CURRENT_TIMESTAMP,PRIMARY KEY(id));
--#
-- source: suite/rpl/t/rpl_multi_row_update_and_extra_pk_on_replica.test:43
CREATE TABLE t1 (i INT NOT NULL, i2 INT NOT NULL AUTO_INCREMENT PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:38
CREATE TABLE db1.t1 ( a int);
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:53
CREATE TABLE db3.t1 (a int);
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:131
CREATE TABLE dbcommon.t11(a int);
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:148
CREATE TABLE dbcommon.t33(a int);
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:203
CREATE TABLE dbcommon.t101(a int, PRIMARY KEY (a));
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:235
CREATE TABLE IF NOT EXISTS dbcommon.t101(a int, PRIMARY KEY (a));
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:289
INSERT INTO dbcommon.t101 values(1729);
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:298
INSERT INTO dbcommon.t101 values (1729);
--#
-- source: suite/rpl/t/rpl_multi_source_basic.test:337
DELETE FROM dbcommon.t101 where a=1729;
--#
-- source: suite/rpl/t/rpl_multi_source_channel_name_relay_log.test:123
SOURCE_USER="root";
--#
-- source: suite/rpl/t/rpl_multi_source_cmd_errors.test:39
SELECT SOURCE_POS_WAIT("dummy-bin.000001", 4);
--#
-- source: suite/rpl/t/rpl_multi_source_cmd_errors.test:42
START REPLICA UNTIL SOURCE_LOG_FILE = "dummy-bin.0000001", SOURCE_LOG_POS = 1729




--error ER_REPLICA_MULTIPLE_CHANNELS_CMD
START REPLICA UNTIL SOURCE_LOG_FILE = "dummy-bin.000001", SOURCE_LOG_POS = 4;
--#
-- source: suite/rpl/t/rpl_multi_source_cmd_errors.test:70
SELECT SOURCE_POS_WAIT("dummy-bin.00001",4, 3, "non_existtent");
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:199
CREATE TABLE db1.t11 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:200
INSERT INTO db1.t11 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:203
INSERT INTO db1.t2 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:214
CREATE TABLE db3.t1 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:215
INSERT INTO db3.t1 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:216
CREATE TABLE db3.t11 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:217
CREATE TABLE db3.t2 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:218
INSERT INTO db3.t2 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:220
CREATE TABLE db333.t1 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:221
INSERT INTO db333.t1 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:230
CREATE TABLE db4.t4 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:240
CREATE TABLE db5.t1 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:241
INSERT INTO db5.t1 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:242
CREATE TABLE db5.t2 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:243
INSERT INTO db5.t2 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:245
CREATE TABLE db55.t1 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:246
INSERT INTO db55.t1 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:256
CREATE TABLE db6.t1 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:257
INSERT INTO db6.t1 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:258
CREATE TABLE db6.t2 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:259
INSERT INTO db6.t2 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:261
CREATE TABLE db66.t1 (c1 int);
--#
-- source: suite/rpl/t/rpl_multi_source_filter.test:262
INSERT INTO db66.t1 VALUES (1);
--#
-- source: suite/rpl/t/rpl_multi_source_mts_reset_worker_info.test:47
DELETE FROM mysql.slave_worker_info WHERE channel_name like 'ch_a';
--#
-- source: suite/rpl/t/rpl_multi_source_mts_slave_retry.test:27
CREATE TABLE t1( a int unique);
--#
-- source: suite/rpl/t/rpl_multi_source_relay_log.test:181
SOURCE_USER="root" FOR CHANNEL '';
--#
-- source: suite/rpl/t/rpl_multi_source_row_stages.test:32
CREATE TABLE t1(a int, PRIMARY KEY (a));
--#
-- source: suite/rpl/t/rpl_multi_source_row_stages.test:45
CREATE TABLE if not exists t1 (a int);
--#
-- source: suite/rpl/t/rpl_multi_source_row_stages.test:72
Begin;
--#
-- source: suite/rpl/t/rpl_multi_source_row_stages.test:74
UPDATE t1 SET a= 2;
--#
-- source: suite/rpl/t/rpl_multi_source_row_stages.test:76
Commit;
--#
-- source: suite/rpl/t/rpl_multi_source_row_stages.test:157
Drop table t1;
--#
-- source: suite/rpl/t/rpl_multi_source_row_stages.test:166
Drop table if exists t1;
--#
-- source: suite/rpl/t/rpl_multi_valued_index_debug.test:25
DELETE FROM t1 WHERE JSON_CONTAINS(CAST(j AS JSON),'2');
--#
-- source: suite/rpl/t/rpl_multi_valued_index_debug.test:36
INSERT INTO t1 VALUES (3, 3, NULL);
--#
-- source: suite/rpl/t/rpl_name_const.test:26
create procedure test_procedure(_id int)
begin
insert into t1 (id)
select a.id
from 
( select _id as id ) a;
end;$$
delimiter ;$$

--echo ==== enable the binary log, then call the procedure ====
call test_procedure(1234);


--echo [on slave]
--source include/rpl/sync_to_replica.inc
select * from t1 order by id;

--echo ==== Clean up ====

--echo [on master]
connection master;
drop table t1;
drop procedure test_procedure;
--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_network_namespace_unknown.test:16
Unknown network namespace 'unknown'
Replica I/O for channel 'ch1': Fatal error: failed to set network namespace 'unknown', Error_code: MY-013117
Replica I/O for channel 'ch1': Fatal error: Network Namespaces is not supported on this platform, Error_code: MY-013117
Network Namespaces is not supported on this platform
;
--#
-- source: suite/rpl/t/rpl_nondeterministic_functions.test:25
INSERT INTO t1 VALUES (CONNECTION_ID());
--#
-- source: suite/rpl/t/rpl_nondeterministic_functions.test:50
INSERT INTO t1 VALUES (LAST_INSERT_ID());
--#
-- source: suite/rpl/t/rpl_oom_creating_temp_table_for_conversion_error.test:40
CREATE TABLE t (a TINYINT);
--#
-- source: suite/rpl/t/rpl_opt_hints.test:12
CREATE TABLE t1 (f1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY, f2 INT);
--#
-- source: suite/rpl/t/rpl_opt_hints.test:13
INSERT   
INTO t1 VALUES (NULL, @@tmp_table_size), (NULL, @@tmp_table_size);
--#
-- source: suite/rpl/t/rpl_optimize.test:28
INSERT INTO t1 (a) VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10);
--#
-- source: suite/rpl/t/rpl_optimize.test:30
INSERT INTO t1 (a) SELECT null FROM t1;
--#
-- source: suite/rpl/t/rpl_optimize.test:47
update t1 set b=(a/2*rand());
--#
-- source: suite/rpl/t/rpl_optimize.test:48
delete from t1 order by b limit 10000;
--#
-- source: suite/rpl/t/rpl_packet.test:50
create table `t1` (`f1` LONGTEXT);
--#
-- source: suite/rpl/t/rpl_packet.test:52
INSERT INTO `t1`(`f1`) VALUES ('aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa2048');
--#
-- source: suite/rpl/t/rpl_packet.test:58
select ras.SERVICE_STATE as Replica_SQL_Running, rcs.SERVICE_STATE as Replica_IO_Running 
from performance_schema.replication_applier_status ras, 
performance_schema.replication_connection_status rcs;
--#
-- source: suite/rpl/t/rpl_packet.test:102
CREATE TABLE `t1` (`f1` LONGTEXT);
--#
-- source: suite/rpl/t/rpl_packet.test:109
INSERT INTO t1 VALUES (REPEAT('a', @@global.max_allowed_packet));
--#
-- source: suite/rpl/t/rpl_packet.test:139
CREATE TABLE t1 (f1 int PRIMARY KEY, f2 LONGTEXT, f3 LONGTEXT) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_packet.test:143
INSERT INTO t1(f1, f2, f3) VALUES(1, REPEAT('a', @@global.max_allowed_packet), REPEAT('b', @@global.max_allowed_packet));
--#
-- source: suite/rpl/t/rpl_packet.test:180
SELECT @max_allowed_packet_0, @max_allowed_packet_1, @max_allowed_packet_2;
--#
-- source: suite/rpl/t/rpl_packet.test:201
select @@global.net_buffer_length;
--#
-- source: suite/rpl/t/rpl_packet.test:207
CREATE TABLE t1 (a TEXT) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_packet.test:256
open(FILE, "$file") or die("Unable to open $file: $!\n");
--#
-- source: suite/rpl/t/rpl_packet.test:260
break;
--#
-- source: suite/rpl/t/rpl_packet.test:267
seek(FILE, 0, 0);
--#
-- source: suite/rpl/t/rpl_packet.test:272
close(FILE);
--#
-- source: suite/rpl/t/rpl_parallel_alter_db_table.test:15
CREATE TABLE d1.t1 (a INT NOT NULL, b VARCHAR(10));
--#
-- source: suite/rpl/t/rpl_parallel_alter_db_table.test:31
INSERT INTO d1.t1 VALUES(1, "");
--#
-- source: suite/rpl/t/rpl_parallel_alter_db_table.test:66
DROP TABLE d1.t1;
--#
-- source: suite/rpl/t/rpl_parallel_conf_limits.test:24
create view coord_wait_list as
       SELECT id from Information_Schema.processlist
              where state like 'Waiting for Replica Worker%';
--#
-- source: suite/rpl/t/rpl_parallel_conf_limits.test:42
create view worker_wait_list as
       SELECT id from Information_Schema.processlist
              where state like 'Waiting for an event from Coordinator';
--#
-- source: suite/rpl/t/rpl_parallel_conf_limits.test:68
create table d0.t0 (a int auto_increment primary key, b text null) engine=innodb;
--#
-- source: suite/rpl/t/rpl_parallel_conf_limits.test:74
insert into d0.t0 set a= 1;
--#
-- source: suite/rpl/t/rpl_parallel_conf_limits.test:131
drop view coord_wait_list;
--#
-- source: suite/rpl/t/rpl_parallel_conf_limits.test:132
drop view worker_wait_list;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:43
CREATE TABLE db1.t1 (c1 INT PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:44
CREATE TABLE db2.t1 (c1 INT PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:45
CREATE TABLE db3.t1 (c1 INT PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:57
SELECT * FROM db1.t1 WHERE c1 = 1 FOR UPDATE;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:62
SELECT * FROM db3.t1 WHERE c1 = 1 FOR UPDATE;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:66
UPDATE db1.t1 SET c1 = 100 WHERE c1 = 1;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:72
UPDATE db2.t1 SET c1 = 100 WHERE c1 = 1;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:77
UPDATE db1.t1 SET c1 = 1000 WHERE c1 = 100;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:78
UPDATE db3.t1 SET c1 = 100 WHERE c1 = 1;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:159
CREATE TABLE `exists_only_on_replica` (c1 INT);
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:163
INSERT INTO exists_only_on_replica VALUES (1);
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:173
UPDATE t1 SET c1 = 100 WHERE c1 = 1;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:174
UPDATE t1 SET c1 = 200 WHERE c1 = 2;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:175
UPDATE t1 SET c1 = 300 WHERE c1 = 3;
--#
-- source: suite/rpl/t/rpl_parallel_conflicts.test:178
DROP TABLE IF EXISTS `exists_only_on_replica`;
--#
-- source: suite/rpl/t/rpl_parallel_seconds_behind_master.test:53
create table t1 (f1 int) engine=innodb;
--#
-- source: suite/rpl/t/rpl_parallel_seconds_behind_master.test:54
create table t2 (f1 int) engine=innodb;
--#
-- source: suite/rpl/t/rpl_partial_event_type.test:54
UPDATE t SET a= 2;
--#
-- source: suite/rpl/t/rpl_partial_event_type.test:58
UPDATE t SET a= 3;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:35
CREATE TABLE employees (id INT NOT NULL, store_id INT NOT NULL);
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:40
INSERT INTO employees VALUES (1, 3);
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:41
INSERT INTO employees VALUES (2, 7);
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:42
INSERT INTO employees VALUES (3, 12);
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:48
INSERT INTO employees VALUES (4, 19);
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:64
INSERT INTO employees VALUES (2, 4);
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:81
CREATE TABLE employees1 LIKE employees;
--#
-- source: suite/rpl/t/rpl_partition_id_commands.test:91
DROP TABLE employees1;
--#
-- source: suite/rpl/t/rpl_partition_info.test:65
CREATE TABLE employees (store_id INT NOT NULL);
--#
-- source: suite/rpl/t/rpl_partition_info.test:72
INSERT INTO employees VALUES(22);
--#
-- source: suite/rpl/t/rpl_partition_info.test:80
INSERT INTO employees VALUES(38);
--#
-- source: suite/rpl/t/rpl_partition_info.test:88
UPDATE employees SET store_id = 39 WHERE store_id = 38;
--#
-- source: suite/rpl/t/rpl_partition_info.test:97
UPDATE employees SET store_id = 28 WHERE store_id = 39;
--#
-- source: suite/rpl/t/rpl_partition_info.test:111
INSERT INTO employees VALUES(4), (5);
--#
-- source: suite/rpl/t/rpl_partition_info.test:123
INSERT INTO employees VALUES(7), (15);
--#
-- source: suite/rpl/t/rpl_partition_info.test:136
UPDATE employees SET store_id = 9 WHERE store_id < 6;
--#
-- source: suite/rpl/t/rpl_partition_info.test:148
UPDATE employees SET store_id = 12 WHERE store_id < 25 AND store_id > 10;
--#
-- source: suite/rpl/t/rpl_partition_info.test:160
UPDATE employees SET store_id = store_id + 2 WHERE store_id < 10;
--#
-- source: suite/rpl/t/rpl_partition_info.test:173
DELETE FROM employees where store_id < 10;
--#
-- source: suite/rpl/t/rpl_partition_info.test:184
DELETE FROM employees where store_id < 40;
--#
-- source: suite/rpl/t/rpl_partition_info.test:269
INSERT INTO tp VALUES(126), (127), (128);
--#
-- source: suite/rpl/t/rpl_partition_info.test:281
INSERT INTO sp VALUES(101, 31);
--#
-- source: suite/rpl/t/rpl_partition_info.test:288
INSERT INTO sp VALUES (102, 32);
--#
-- source: suite/rpl/t/rpl_partition_info.test:302
INSERT INTO sp VALUES(103, 31), (105, 32);
--#
-- source: suite/rpl/t/rpl_partition_info.test:315
INSERT INTO sp VALUES(104, 32), (105, 32);
--#
-- source: suite/rpl/t/rpl_partition_info.test:330
UPDATE sp set age=31 where id = 102 or id=104;
--#
-- source: suite/rpl/t/rpl_partition_info.test:343
UPDATE sp set age=29 where id = 102 or id=103;
--#
-- source: suite/rpl/t/rpl_partition_info.test:358
DELETE FROM sp where id = 101 or id=105;
--#
-- source: suite/rpl/t/rpl_partition_info.test:371
DELETE FROM sp where id = 102 or id=103;
--#
-- source: suite/rpl/t/rpl_partition_info.test:384
CREATE TABLE t(s int, x int);
--#
-- source: suite/rpl/t/rpl_partition_info.test:385
INSERT INTO t VALUES (11, 2);
--#
-- source: suite/rpl/t/rpl_partition_info.test:386
INSERT INTO t VALUES (13, 4);
--#
-- source: suite/rpl/t/rpl_partition_info.test:392
INSERT INTO t VALUES (10, 1), (11, 20);
--#
-- source: suite/rpl/t/rpl_partition_info.test:399
UPDATE t SET s= 7 WHERE x > 3;
--#
-- source: suite/rpl/t/rpl_partition_info.test:407
DELETE from t where x < 4;
--#
-- source: suite/rpl/t/rpl_partition_info.test:429
DROP TABLE sp;
--#
-- source: suite/rpl/t/rpl_partition_info.test:446
INSERT INTO t1 VALUES (1), (11), (15);
--#
-- source: suite/rpl/t/rpl_partition_info.test:474
UPDATE t1 SET  store_id = 8 WHERE store_id = 11;
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:63
INSERT INTO employees VALUES(10);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:73
INSERT INTO employees VALUES(28);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:86
INSERT INTO employees VALUES(4), (8);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:98
INSERT INTO employees VALUES(4), (6);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:110
UPDATE employees SET store_id = 9 WHERE store_id = 4 OR store_id = 8 ;
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:121
UPDATE employees SET store_id = 8 WHERE store_id = 6 OR store_id = 10;
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:134
DELETE FROM employees where store_id = 8;
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:145
DELETE FROM employees where store_id = 9 OR store_id = 28;
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:165
INSERT INTO sp VALUES(101, 3);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:170
INSERT INTO sp VALUES (102, 3);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:171
INSERT INTO sp VALUES (107, 4);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:172
INSERT INTO sp VALUES (108, 10);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:181
INSERT INTO sp VALUES(103, 2), (105, 5);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:195
INSERT INTO sp VALUES(103, 2), (104, 7);
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:210
UPDATE sp SET age=5 WHERE id = 102 OR id=104;
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:223
UPDATE sp SET age=11 WHERE id = 102 OR id=105;
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:238
DELETE FROM sp WHERE id = 101 OR id=105;
--#
-- source: suite/rpl/t/rpl_partition_info_hash_list.test:251
DELETE FROM sp WHERE id = 108 OR id=107;
--#
-- source: suite/rpl/t/rpl_perfschema_connect_config.test:170
SOURCE_USER= 'replssl',
  SOURCE_PASSWORD= '',
  SOURCE_RETRY_COUNT= 1,
  SOURCE_SSL= 1,
  SOURCE_SSL_CA= '$MYSQL_TEST_DIR/std_data/cacert.pem',
  SOURCE_SSL_CERT= '$MYSQL_TEST_DIR/std_data/client-cert.pem',
  SOURCE_SSL_KEY= '$MYSQL_TEST_DIR/std_data/client-key.pem';
--#
-- source: suite/rpl/t/rpl_perfschema_connect_config.test:296
SOURCE_AUTO_POSITION= 0,
  SOURCE_SSL_CRL= '',
  SOURCE_SSL_CRLPATH= '',
  SOURCE_SSL_CA= '',
  SOURCE_SSL_CERT= '',
  SOURCE_SSL_KEY='';
--#
-- source: suite/rpl/t/rpl_perfschema_connect_status.test:179
SOURCE_USER='replssl',
  SOURCE_PASSWORD='';
--#
-- source: suite/rpl/t/rpl_perfschema_connect_status.test:349
insert into t values(1);
--#
-- source: suite/rpl/t/rpl_perfschema_log_status.test:38
CREATE TABLE ils_copy (
  uuid VARCHAR(36) PRIMARY KEY,
  master JSON NOT NULL,
  channels JSON NOT NULL,
  storage_engines JSON NOT NULL);
--#
-- source: suite/rpl/t/rpl_perfschema_log_status.test:178
SELECT COUNT(*) FROM performance_schema.global_variables;
--#
-- source: suite/rpl/t/rpl_perfschema_log_status.test:214
DROP TABLE ils_copy, t1;
--#
-- source: suite/rpl/t/rpl_perfschema_log_status_blockage.test:43
CREATE TABLE t1_innodb (c1 INT);
--#
-- source: suite/rpl/t/rpl_perfschema_log_status_blockage.test:45
CREATE TABLE t2_myisam (c1 INT) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_perfschema_log_status_blockage.test:142
INSERT INTO t1_innodb VALUES (1);
--#
-- source: suite/rpl/t/rpl_perfschema_log_status_blockage.test:143
INSERT INTO t2_myisam VALUES (1);
--#
-- source: suite/rpl/t/rpl_perfschema_log_status_blockage.test:145
INSERT INTO t1_innodb VALUES (2);
--#
-- source: suite/rpl/t/rpl_perfschema_log_status_blockage.test:146
INSERT INTO t2_myisam VALUES (2);
--#
-- source: suite/rpl/t/rpl_perfschema_log_status_blockage.test:294
DROP TABLE ils_copy, t1_innodb, t2_myisam;
--#
-- source: suite/rpl/t/rpl_pfs_empty_filter.test:40
SELECT FILTER_NAME, FILTER_RULE FROM performance_schema.replication_applier_filters ORDER BY FILTER_RULE;
--#
-- source: suite/rpl/t/rpl_pitr_create_select_replay.test:33
CREATE TABLE pitr_ctas_source (id INT);
--#
-- source: suite/rpl/t/rpl_pitr_create_select_replay.test:34
INSERT INTO pitr_ctas_source VALUES (1), (2), (3);
--#
-- source: suite/rpl/t/rpl_pitr_create_select_replay.test:35
CREATE TABLE pitr_ctas_target AS SELECT * FROM pitr_ctas_source;
--#
-- source: suite/rpl/t/rpl_pitr_create_select_replay.test:36
INSERT INTO pitr_ctas_target VALUES (4), (5), (6);
--#
-- source: suite/rpl/t/rpl_pitr_create_select_replay.test:49
DROP TABLE pitr_ctas_source, pitr_ctas_target;
--#
-- source: suite/rpl/t/rpl_plugin_load.test:18
SELECT * FROM INFORMATION_SCHEMA.ENGINES WHERE ENGINE='EXAMPLE';
--#
-- source: suite/rpl/t/rpl_priv_checks_user_not_set_inplace_upgrade.test:56
ALTER TABLE mysql.slave_relay_log_info DROP COLUMN Privilege_checks_username;
--#
-- source: suite/rpl/t/rpl_priv_checks_user_not_set_inplace_upgrade.test:57
ALTER TABLE mysql.slave_relay_log_info DROP COLUMN Privilege_checks_hostname;
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:93
CREATE TABLE t_system (c1 INT);
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:94
INSERT INTO t_system VALUES (1), (2);
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:137
CREATE TABLE t_super (c1 INT);
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:138
INSERT INTO t_super VALUES (1), (2);
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:179
CREATE TABLE t_session (c1 INT);
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:180
INSERT INTO t_session VALUES (1), (2);
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:255
DROP TABLE t_super;
--#
-- source: suite/rpl/t/rpl_priv_checks_user_set_vars.test:256
DROP TABLE t_session;
--#
-- source: suite/rpl/t/rpl_priv_checks_user_slave_extra_columns.test:70
ALTER TABLE test.t1 ADD COLUMN b INT;
--#
-- source: suite/rpl/t/rpl_priv_checks_user_slave_extra_columns.test:97
CREATE TABLE test.t2 (a INT, b INT, c VARCHAR(50));
--#
-- source: suite/rpl/t/rpl_priv_checks_user_slave_extra_columns.test:103
ALTER TABLE test.t2 DROP COLUMN c;
--#
-- source: suite/rpl/t/rpl_priv_checks_user_slave_extra_columns.test:111
INSERT INTO test.t2 VALUES (1,1,"a string of characters");
--#
-- source: suite/rpl/t/rpl_ps.test:19
create table t1(n char(30));
--#
-- source: suite/rpl/t/rpl_ps.test:26
SELECT * FROM t1 ORDER BY n;
--#
-- source: suite/rpl/t/rpl_ps.test:80
CREATE TABLE t1(db_name CHAR(32), db_col_name CHAR(32));
--#
-- source: suite/rpl/t/rpl_ps_status_by_worker_index.test:32
SELECT COUNT(*) = 1
  FROM performance_schema.threads
  WHERE THREAD_ID IN
    (SELECT THREAD_ID
      FROM performance_schema.replication_applier_status_by_worker)
  AND PROCESSLIST_STATE = "Waiting for table metadata lock";
--#
-- source: suite/rpl/t/rpl_rbr_to_sbr.test:10
CREATE TABLE t1 (a INT, b LONG);
--#
-- source: suite/rpl/t/rpl_rbr_to_sbr.test:12
INSERT INTO t1 VALUES (3,UUID()), (4,UUID());
--#
-- source: suite/rpl/t/rpl_read_size.test:20
CREATE TABLE t1(i INT, t LONGTEXT);
--#
-- source: suite/rpl/t/rpl_read_size.test:33
INSERT INTO t1 VALUES (1, 'start');
--#
-- source: suite/rpl/t/rpl_read_size.test:54
INSERT INTO t1 VALUES (1, lpad("foo", 7000, "bar"));
--#
-- source: suite/rpl/t/rpl_read_size.test:97
SELECT @@GLOBAL.rpl_read_size;
--#
-- source: suite/rpl/t/rpl_read_size.test:102
INSERT INTO t1 VALUES (0, "");
--#
-- source: suite/rpl/t/rpl_recovery_replicate_same_server_id.test:49
CREATE TABLE t1 ( n INT);
--#
-- source: suite/rpl/t/rpl_relay_log_rotation_on_worker_failure.test:112
Worker 1 failed executing transaction
The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.
Replica worker thread has failed to apply an event.
Error writing relay log repository data while a thread is being killed
;
--#
-- source: suite/rpl/t/rpl_relay_log_space_limit.test:92
CREATE TABLE t (a LONGBLOB) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_relay_log_space_limit.test:93
INSERT INTO t VALUES (REPEAT('a', 1000));
--#
-- source: suite/rpl/t/rpl_relay_log_space_limit.test:107
INSERT INTO t VALUES (REPEAT('a', 10000));
--#
-- source: suite/rpl/t/rpl_relay_log_space_limit.test:131
INSERT INTO t VALUES (REPEAT('a', 15000));
--#
-- source: suite/rpl/t/rpl_replica_read_lock.test:66
CREATE TABLE t1 (a INT PRIMARY KEY, b INT) ENGINE=innodb;
--#
-- source: suite/rpl/t/rpl_replica_read_lock.test:69
CREATE TABLE t1 (a INT, b INT, key(a)) ENGINE=innodb;
--#
-- source: suite/rpl/t/rpl_replica_read_lock.test:72
CREATE TABLE t1 (a INT, b INT, KEY(a), KEY(b)) ENGINE=innodb;
--#
-- source: suite/rpl/t/rpl_replica_read_lock.test:73
INSERT INTO t1 VALUES (10, 10), (10, 20), (10, 30), (20, 10), (20, 20);
--#
-- source: suite/rpl/t/rpl_replica_read_lock.test:76
CREATE TABLE t1 (a INT, b INT) ENGINE=innodb;
--#
-- source: suite/rpl/t/rpl_replica_read_lock.test:79
INSERT INTO t1 VALUES (10, 10), (20, 20);
--#
-- source: suite/rpl/t/rpl_replica_read_lock.test:99
SELECT * FROM t1 WHERE b = 20 FOR UPDATE;
--#
-- source: suite/rpl/t/rpl_replica_read_lock.test:102
"select count_transactions_retries from
  performance_schema.replication_applier_status",count_transactions_retries, 1);
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_column_populated_with_json_function.test:92
CREATE TABLE `log_data` (
      `id` INT UNSIGNED NOT NULL,
      `data` MEDIUMTEXT NOT NULL,
      `gcol` JSON GENERATED ALWAYS AS (json_extract(`data`,'$.x')) STORED
    ) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_column_populated_with_json_function.test:129
CREATE TABLE `log_data` (
      `id` INT UNSIGNED NOT NULL,
      `data` MEDIUMTEXT NOT NULL,
      PRIMARY KEY (`id`)
    ) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_column_populated_with_json_function.test:138
CREATE TABLE `log_data` (
      `id` INT UNSIGNED NOT NULL,
      `data` MEDIUMTEXT NOT NULL,
      `gcol` JSON GENERATED ALWAYS AS (json_extract(`data`,'$.x')) STORED,
      PRIMARY KEY (`id`)
    ) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_column_populated_with_json_function.test:190
INSERT INTO log_data (id, data) VALUES(1, '{"x":"aaa"}');
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_column_populated_with_json_function.test:202
UPDATE log_data SET data = '{}';
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_column_populated_with_json_function.test:212
UPDATE log_data SET data='{"x":"a"}';
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_column_populated_with_json_function.test:225
DELETE FROM log_data WHERE data = '{"x":"a"}';
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_column_populated_with_json_function.test:236
DROP TABLE log_data;
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_columns.test:57
CREATE TABLE `log_data` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `series` INT UNSIGNED NOT NULL,
  `tm_ts` VARCHAR(14) DEFAULT NULL,
  `data` BLOB,
  `v1_gcol` INT GENERATED ALWAYS AS (`series` + 1) VIRTUAL NOT NULL,
  `s1_gcol` INT GENERATED ALWAYS AS (`series` + 1) STORED NOT NULL,
  `v2_gcol` INT GENERATED ALWAYS AS (`series` + 2) VIRTUAL NOT NULL,
  `s2_gcol` INT GENERATED ALWAYS AS (`series` + 2) STORED NOT NULL,
  PRIMARY KEY (`id`),
  KEY `v1_idx` (`v1_gcol`),
  KEY `s1_idx` (`s1_gcol`)
) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_columns.test:123
INSERT INTO `log_data` (`series`, `tm_ts`, `data`)
SELECT *
FROM
  (
    WITH RECURSIVE sequence AS (
      SELECT
        1 AS level
      UNION ALL
      SELECT
        level + 1
      FROM
        sequence
      WHERE
        level < 10
    )
    SELECT
      1,
      CURDATE()+ 0,
      REPEAT(
        rand(),
        3
      )
    FROM
      sequence
  ) AS F;
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_columns.test:169
UPDATE `log_data` SET `tm_ts` = "20210101", `series` = 2;
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_columns.test:191
DELETE FROM `log_data` WHERE `id` < 11;
--#
-- source: suite/rpl/t/rpl_replica_stored_generated_columns.test:201
DROP TABLE `log_data`;
--#
-- source: suite/rpl/t/rpl_replication_observers_example_before_dml.test:20
CREATE TABLE t2 (c1 char(50) NOT NULL PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_replication_observers_example_plugin.test:37
CREATE TABLE t1 (c1 INT PRIMARY KEY) Engine=InnoDB;
--#
-- source: suite/rpl/t/rpl_replication_observers_example_plugin.test:39
INSERT t1 VALUES(1);
--#
-- source: suite/rpl/t/rpl_replication_observers_example_plugin.test:42
INSERT t1 VALUES(2);
--#
-- source: suite/rpl/t/rpl_report.test:9
select * from performance_schema.global_variables where variable_name like 'report_host';
--#
-- source: suite/rpl/t/rpl_report.test:10
select * from performance_schema.global_variables where variable_name like 'report_port';
--#
-- source: suite/rpl/t/rpl_report.test:11
select * from performance_schema.global_variables where variable_name like 'report_user';
--#
-- source: suite/rpl/t/rpl_report.test:12
select * from performance_schema.global_variables where variable_name like 'report_password';
--#
-- source: suite/rpl/t/rpl_require_table_primary_key_check_behavior.test:220
CREATE TABLE t4 (a INT PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_require_table_primary_key_check_behavior.test:279
CREATE TABLE t7 (a INT);
--#
-- source: suite/rpl/t/rpl_reset_slave_all.test:17
CREATE TABLE t1 (c1 INT KEY) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_rewrite_db_filter_counter.test:61
SELECT COUNTER=6
  FROM performance_schema.replication_applier_filters
  WHERE CHANNEL_NAME = '' AND FILTER_NAME = 'REPLICATE_REWRITE_DB';
--#
-- source: suite/rpl/t/rpl_rewrite_db_filter_counter.test:65
SELECT COUNT(*) FROM db2.t1;
--#
-- source: suite/rpl/t/rpl_rewrite_db_per_channel_filter.test:71
CREATE TABLE db2.t1(a int primary key);
--#
-- source: suite/rpl/t/rpl_rewrite_db_per_channel_filter.test:114
CREATE TABLE db4.t1(a int primary key);
--#
-- source: suite/rpl/t/rpl_rotate_purge_deadlock.test:29
create table t1 (f text) engine=innodb;
--#
-- source: suite/rpl/t/rpl_rotate_purge_deadlock.test:36
SELECT COUNT(*) = 1 FROM INFORMATION_SCHEMA.PROCESSLIST
    WHERE STATE like "debug sync point: at_purge_logs_before_date%";
--#
-- source: suite/rpl/t/rpl_rotate_purge_deadlock.test:43
insert into t1 set f=repeat('b', 4096);
--#
-- source: suite/rpl/t/rpl_rotate_purge_deadlock.test:88
SELECT COUNT(*) = 1 FROM INFORMATION_SCHEMA.PROCESSLIST
    WHERE command like 'Binlog Dump%' and STATE like "Source has sent all binlog to replica%";
--#
-- source: suite/rpl/t/rpl_row_NOW.test:19
DROP TABLE IF EXISTS mysqltest1.t1;
--#
-- source: suite/rpl/t/rpl_row_NOW.test:24
CREATE TABLE mysqltest1.t1 (n MEDIUMINT NOT NULL AUTO_INCREMENT,
                      a TIMESTAMP DEFAULT '2005-05-05 01:01:01',
                      b TIMESTAMP DEFAULT '2005-05-05 01:01:01',
                      PRIMARY KEY(n));
--#
-- source: suite/rpl/t/rpl_row_NOW.test:29
CREATE FUNCTION mysqltest1.f1() RETURNS TIMESTAMP
BEGIN
  DECLARE v1 INT DEFAULT 300;
  WHILE v1 > 0 DO
     SET v1 = v1 - 1;
  END WHILE;  
  RETURN NOW();
END|
delimiter ;|

INSERT INTO mysqltest1.t1 VALUES(NULL,NOW(),mysqltest1.f1());

delimiter;
--#
-- source: suite/rpl/t/rpl_row_USER.test:33
CREATE TABLE mysqltest1.t1 (a INT, users VARCHAR(255), PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_USER.test:34
INSERT INTO mysqltest1.t1 VALUES(1,USER());
--#
-- source: suite/rpl/t/rpl_row_USER.test:35
INSERT INTO mysqltest1.t1 VALUES(2,CURRENT_USER());
--#
-- source: suite/rpl/t/rpl_row_USER.test:37
CREATE PROCEDURE mysqltest1.p1()
BEGIN
 INSERT INTO mysqltest1.t1 VALUES(3,USER());
 INSERT INTO mysqltest1.t1 VALUES(4,CURRENT_USER());
END|
DELIMITER ;|

CALL mysqltest1.p1();
connection master;
SELECT * FROM mysqltest1.t1 ORDER BY a;
--source include/rpl/sync_to_replica.inc
SELECT * FROM mysqltest1.t1 ORDER BY a;

connection master;



disconnect m_1;
DROP DATABASE mysqltest1;
REVOKE ALL ON mysqltest1.* FROM 'tester'@'%';
REVOKE ALL ON mysqltest1.* FROM ''@'localhost%';
DROP USER tester@'%';
DROP USER ''@'localhost%';

--source include/rpl/sync_to_replica.inc


connection master;
--disable_warnings
DROP DATABASE IF EXISTS mysqltest1;
CREATE DATABASE mysqltest1;
--enable_warnings


CREATE USER 'tester1'@'' IDENTIFIED BY 'test';
GRANT ALL ON mysqltest1.* TO 'tester1'@'';
FLUSH PRIVILEGES;
connect (m_2,localhost,tester1,test,mysqltest1);

connection m_2;
CREATE TABLE mysqltest1.t1 (a INT, users VARCHAR(255), PRIMARY KEY(a));
INSERT INTO mysqltest1.t1 VALUES(1,USER());
INSERT INTO mysqltest1.t1 VALUES(2,CURRENT_USER());
DELIMITER;
--#
-- source: suite/rpl/t/rpl_row_USER.test:81
CREATE PROCEDURE mysqltest1.p1()
BEGIN
 INSERT INTO mysqltest1.t1 VALUES(3,USER());
 INSERT INTO mysqltest1.t1 VALUES(4,CURRENT_USER());
END|
DELIMITER ;|

CALL mysqltest1.p1();
connection master;
SELECT * FROM mysqltest1.t1 ORDER BY a;
--source include/rpl/sync_to_replica.inc
SELECT * FROM mysqltest1.t1 ORDER BY a;

connection master;


disconnect m_2;
DROP DATABASE mysqltest1;
REVOKE ALL ON mysqltest1.* FROM 'tester1'@'';
DROP USER tester1@'';

--source include/rpl/sync_to_replica.inc


--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:29
INSERT INTO t2 VALUES (3,3), (4,4);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:56
UPDATE t1 SET a=99 WHERE a = 0;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:88
INSERT INTO t1 VALUES (7),(8),(9);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:103
CREATE TABLE t1 (a BIT(1), b INT) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:108
SELECT HEX(a),b FROM t1;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:113
UPDATE t1 SET a=0 WHERE b=2;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:132
CREATE TABLE t1_myisam (k INT, a BIT(1), b BIT(9)) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:133
CREATE TABLE t1_innodb (k INT, a BIT(1), b BIT(9)) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:134
CREATE TABLE t2_myisam (k INT, a BIT(1) NOT NULL, b BIT(4) NOT NULL) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:135
CREATE TABLE t2_innodb (k INT, a BIT(1) NOT NULL, b BIT(4) NOT NULL) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:146
INSERT INTO t1_myisam VALUES(1, b'0', 257);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:147
INSERT INTO t1_myisam VALUES(2, b'1', 256);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:148
INSERT INTO t1_innodb VALUES(1, b'0', 257);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:149
INSERT INTO t1_innodb VALUES(2, b'1', 256);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:150
SELECT k, HEX(a),HEX(b) FROM t1_myisam;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:151
SELECT k, HEX(a),HEX(b) FROM t1_innodb;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:152
INSERT INTO t2_myisam VALUES(1, b'0', 9);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:153
INSERT INTO t2_myisam VALUES(2, b'1', 8);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:154
INSERT INTO t2_innodb VALUES(1, b'0', 9);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:155
INSERT INTO t2_innodb VALUES(2, b'1', 8);
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:156
SELECT k, HEX(a),HEX(b) FROM t2_myisam;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:157
SELECT k, HEX(a),HEX(b) FROM t2_innodb;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:167
UPDATE t1_myisam SET a=0 WHERE k=2;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:169
UPDATE t1_innodb SET a=0 WHERE k=2;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:171
UPDATE t2_myisam SET a=0 WHERE k=2;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:173
UPDATE t2_innodb SET a=0 WHERE k=2;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:184
DROP TABLE IF EXISTS t1_myisam, t1_innodb, t2_myisam, t2_innodb;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:241
CREATE TABLE t1 (a INT PRIMARY KEY, b SET('master','slave'));
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:242
INSERT INTO t1 VALUES (1,'master,slave'), (2,'master,slave');
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:245
UPDATE t1 SET a = 5, b = 'slave' WHERE a = 1;
--#
-- source: suite/rpl/t/rpl_row_basic_11bugs.test:253
UPDATE t1 SET a = 5, b = 'master' WHERE a = 1;
--#
-- source: suite/rpl/t/rpl_row_basic_8partition.test:138
CREATE TABLE t1 (id MEDIUMINT NOT NULL, b1 BIT(8), vc VARCHAR(255), 
                 bc CHAR(255), d DECIMAL(10,4) DEFAULT 0, 
                 f FLOAT DEFAULT 0, total BIGINT UNSIGNED, 
                 y YEAR, t DATE)
                 PARTITION BY HASH( YEAR(t) ) 
                 PARTITIONS 4;
--#
-- source: suite/rpl/t/rpl_row_colSize.test:96
'01','02','03','04','05','06','07','08','09',
            '11','12','13','14','15','16','17','18','19',
            '21','22','23','24','25','26','27','28','29',
            '31','32','33','34','35','36','37','38','39',
            '41','42','43','44','45','46','47','48','49',
            '51','52','53','54','55','56','57','58','59',
            '61','62','63','64','65','66','67','68','69',
            '71','72','73','74','75','76','77','78','79',
            '81','82','83','84','85','86','87','88','89',
            '91','92','93','94','95','96','97','98','99',
            '101','102','103','104','105','106','107','108','109',
            '111','112','113','114','115','116','117','118','119',
            '121','122','123','124','125','126','127','128','129',
            '131','132','133','134','135','136','137','138','139',
            '141','142','143','144','145','146','147','148','149',
            '151','152','153','154','155','156','157','158','159',
            '161','162','163','164','165','166','167','168','169',
            '171','172','173','174','175','176','177','178','179',
            '181','182','183','184','185','186','187','188','189',
            '191','192','193','194','195','196','197','198','199',
            '201','202','203','204','205','206','207','208','209',
            '211','212','213','214','215','216','217','218','219',
            '221','222','223','224','225','226','227','228','229',
            '231','232','233','234','235','236','237','238','239',
            '241','242','243','244','245','246','247','248','249',
            '251','252','253','254','255','256','257','258','259',
            '261','262','263','264','265','266','267','268','269',
            '271','272','273','274','275','276','277','278','279',
            '281','282','283','284','285','286','287','288','289',
            '291','292','293','294','295','296','297','298','299'
            ));
--#
-- source: suite/rpl/t/rpl_row_col_conversion.test:33
CREATE TABLE t1 (col MEDIUMTEXT);
--#
-- source: suite/rpl/t/rpl_row_col_conversion.test:39
CREATE TABLE t1 (col LONGTEXT);
--#
-- source: suite/rpl/t/rpl_row_col_conversion.test:42
INSERT INTO t1(col) VALUES (REPEAT('a',65534)), (REPEAT('b',65535)), (REPEAT('c',65536)), (REPEAT('d',100000));
--#
-- source: suite/rpl/t/rpl_row_corrupt.test:26
CREATE TABLE t1(a varchar(40000))ENGINE=INNODB CHARACTER SET latin1;
--#
-- source: suite/rpl/t/rpl_row_corrupt.test:27
INSERT INTO t1 VALUES (REPEAT('a',37000));
--#
-- source: suite/rpl/t/rpl_row_corrupt.test:28
INSERT INTO t1 VALUES (REPEAT('b',32543));
--#
-- source: suite/rpl/t/rpl_row_find_row.test:26
CREATE TABLE t (a int, b int, c int, key(b));
--#
-- source: suite/rpl/t/rpl_row_find_row.test:36
INSERT INTO t VALUES (4,3,4);
--#
-- source: suite/rpl/t/rpl_row_find_row.test:61
CREATE TABLE t1 (c1 INT NOT NULL, c2 INT NOT NULL, c3 INT, UNIQUE KEY(c1,c3), KEY(c2));
--#
-- source: suite/rpl/t/rpl_row_find_row.test:63
INSERT INTO t1(c1,c2) VALUES(1,2);
--#
-- source: suite/rpl/t/rpl_row_find_row.test:64
UPDATE t1 SET c1=1000 WHERE c2=2;
--#
-- source: suite/rpl/t/rpl_row_find_row.test:78
CREATE TABLE t1 ( id INT, KEY idx_id(id) );
--#
-- source: suite/rpl/t/rpl_row_find_row.test:91
SELECT table_name, index_name, is_visible
FROM information_schema.statistics
WHERE index_name = 'idx_id';
--#
-- source: suite/rpl/t/rpl_row_find_row.test:105
SELECT * FROM sys.schema_unused_indexes WHERE index_name = 'idx_id';
--#
-- source: suite/rpl/t/rpl_row_find_row.test:108
SELECT rows_selected
FROM sys.schema_index_statistics
WHERE index_name = 'idx_id';
--#
-- source: suite/rpl/t/rpl_row_find_row_myisam.test:26
CREATE TABLE t (a int, b int, c int, key(b)) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_row_find_row_myisam.test:51
CREATE TABLE t2 (col4 CHAR(25) DEFAULT NULL,
                 col1 BIGINT,
                 col2 TINYINT NOT NULL,
                 col5 VARCHAR(25) DEFAULT ''
                ) ENGINE = myisam;
--#
-- source: suite/rpl/t/rpl_row_find_row_myisam.test:58
INSERT INTO t2 ( col4 , col2 ) VALUES ( 'Hello', -77 ) ;
--#
-- source: suite/rpl/t/rpl_row_find_row_myisam.test:59
UPDATE t2 SET col1 = 13 WHERE col2 = -77;
--#
-- source: suite/rpl/t/rpl_row_func001.test:27
create table test.t1 (a int, PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_func001.test:30
create function test.f1(i int) returns int
begin
insert into test.t1 values(i);
return 0;
end//
delimiter ;//

select test.f1(1);
select test.f1(2);
select * from test.t1;

save_master_pos;
--source include/rpl/sync_to_replica.inc
connection slave;

select * from test.t1;

connection master;






DROP FUNCTION test.f1;
DROP TABLE test.t1;
--source include/rpl/sync_to_replica.inc


--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_row_func002.test:35
CREATE TABLE test.t1 (a INT NOT NULL AUTO_INCREMENT, t TIMESTAMP, t2 TIMESTAMP, PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_func002.test:36
CREATE TABLE test.t2 (a INT NOT NULL AUTO_INCREMENT, t TIMESTAMP, t2 TIMESTAMP, PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:17
CREATE TABLE t2 (c1 INT PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:18
CREATE TABLE t3 (c1 INT UNIQUE KEY NOT NULL);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:19
CREATE TABLE t4 (c1 INT KEY);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:31
UPDATE t1 SET c1= 6;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:35
UPDATE t2 SET c1= 6;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:39
UPDATE t3 SET c1= 6;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:43
UPDATE t4 SET c1= 6;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:50
CREATE TABLE t5(c1 INT, c2 INT, KEY(c2));
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:51
INSERT INTO t5 VALUES (1,1),(2,2),(3,1),(4,NULL),(5,2),(6,3);
