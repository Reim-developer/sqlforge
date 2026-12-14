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
-- source: t/read_only.test:100
update t4,t3 set t4.a=t3.a+1 where t4.a=t3.a;
--#
-- source: t/read_only.test:103
delete t1 from t1,t3 where t1.a=t3.a;
--#
-- source: t/read_only.test:105
delete t3 from t1,t3 where t1.a=t3.a;
--#
-- source: t/read_only.test:107
delete t4 from t3,t4 where t4.a=t3.a;
--#
-- source: t/read_only.test:281
delete from mysql.user where User like 'mysqltest_%';
--#
-- source: t/read_only.test:282
delete from mysql.db where User like 'mysqltest_%';
--#
-- source: t/read_only.test:283
delete from mysql.tables_priv where User like 'mysqltest_%';
--#
-- source: t/read_only.test:284
delete from mysql.columns_priv where User like 'mysqltest_%';
--#
-- source: t/read_only.test:352
UPDATE t1 SET a= 1;
--#
-- source: t/read_only.test:379
CREATE TEMPORARY TABLE t1(a1 INT);
--#
-- source: t/read_only.test:380
CREATE TEMPORARY TABLE t3(a3 INT);
--#
-- source: t/read_only.test:427
CREATE TABLE t1(fld1 INT);
--#
-- source: t/read_only.test:434
ALTER TABLE t1 RENAME COLUMN fld1 TO fld1;
--#
-- source: t/read_only.test:446
CREATE INDEX idx1 ON t1 (fld1) USING BTREE;
--#
-- source: t/read_only.test:449
DROP INDEX idx1 ON t1;
--#
-- source: t/read_only.test:460
CREATE TABLE t2(fld1 INT) ENGINE=MYISAM;
--#
-- source: t/read_only.test:472
FOR EACH ROW BEGIN END;
--#
-- source: t/read_only.test:503
ADD DATAFILE 'ts1.ibd' ENGINE=INNODB;
--#
-- source: t/read_only.test:545
EVERY 10 HOUR DO SELECT 1;
--#
-- source: t/read_only_ddl.test:8
create table t_alter(i int);
--#
-- source: t/read_only_ddl.test:9
insert into t_alter values(1);
--#
-- source: t/read_only_ddl.test:35
select * from t_create;
--#
-- source: t/read_only_ddl.test:36
drop table t_create;
--#
-- source: t/read_only_ddl.test:39
select @@innodb_read_only, @@transaction_read_only, @@read_only, @@super_read_only;
--#
-- source: t/read_only_ddl.test:47
create table t_create (a int);
--#
-- source: t/read_only_ddl.test:314
drop table t_alter;
--#
-- source: t/read_only_innodb.test:10
DROP TABLE IF EXISTS table_11733 ;
--#
-- source: t/read_only_innodb.test:26
create table table_11733 (a int) engine=InnoDb;
--#
-- source: t/read_only_innodb.test:30
insert into table_11733 values(11733);
--#
-- source: t/read_only_innodb.test:37
select * from table_11733 ;
--#
-- source: t/read_only_innodb.test:43
drop table table_11733 ;
--#
-- source: t/read_only_innodb.test:101
CREATE TABLE db1.t1 (a INT) ENGINE=INNODB;
--#
-- source: t/read_only_innodb.test:102
CREATE TABLE db1.t2 (a INT) ENGINE=INNODB;
--#
-- source: t/read_only_innodb.test:104
INSERT INTO db1.t2 VALUES (2);
--#
-- source: t/read_only_innodb.test:114
CREATE TEMPORARY TABLE temp (a INT) ENGINE=INNODB;
--#
-- source: t/read_only_innodb.test:115
INSERT INTO temp VALUES (1);
--#
-- source: t/read_only_innodb.test:116
DROP TABLE temp;
--#
-- source: t/read_only_innodb.test:124
INSERT INTO temp values (1);
--#
-- source: t/read_only_innodb.test:140
SELECT * FROM temp;
--#
-- source: t/read_only_innodb.test:159
CREATE TEMPORARY TABLE t1 (a INT) ENGINE=INNODB;
--#
-- source: t/read_only_innodb.test:169
CREATE TEMPORARY TABLE temp1 (a INT) ENGINE=INNODB;
--#
-- source: t/read_only_innodb.test:170
CREATE TEMPORARY TABLE temp2 LIKE temp1;
--#
-- source: t/read_only_innodb.test:172
INSERT INTO temp1 VALUES (10);
--#
-- source: t/read_only_innodb.test:173
INSERT INTO temp2 VALUES (10);
--#
-- source: t/read_only_innodb.test:174
INSERT INTO temp1 SELECT * FROM t1;
--#
-- source: t/read_only_innodb.test:175
INSERT INTO temp2 SELECT * FROM t2;
--#
-- source: t/read_only_innodb.test:176
SELECT * FROM temp1 ORDER BY a;
--#
-- source: t/read_only_innodb.test:177
SELECT * FROM temp2 ORDER BY a;
--#
-- source: t/read_only_innodb.test:179
SELECT * FROM temp1,temp2;
--#
-- source: t/read_only_innodb.test:188
DELETE temp1, temp2 FROM temp1, temp2;
--#
-- source: t/read_only_innodb.test:195
DROP TABLE temp1, temp2;
--#
-- source: t/read_only_innodb.test:201
INSERT INTO temp1 (a) VALUES ((SELECT MAX(a) FROM t1));
--#
-- source: t/read_only_innodb.test:203
INSERT INTO temp2 (a) VALUES ((SELECT MAX(a) FROM t2));
--#
-- source: t/read_only_innodb.test:206
INSERT INTO temp1 SELECT * FROM t1 WHERE a < (SELECT MAX(a) FROM t2);
--#
-- source: t/read_only_innodb.test:207
INSERT INTO temp2 SELECT * FROM t2 WHERE a > (SELECT MAX(a) FROM t1);
--#
-- source: t/read_only_innodb.test:221
INSERT INTO temp1 VALUES (1),(2);
--#
-- source: t/read_only_innodb.test:222
INSERT INTO temp2 VALUES (3),(4);
--#
-- source: t/read_only_innodb.test:223
UPDATE temp1,temp2 SET temp1.a = 5, temp2.a = 10;
--#
-- source: t/read_only_innodb.test:224
SELECT * FROM temp1, temp2;
--#
-- source: t/read_only_persisted_plugin_variables.test:38
SELECT count(*) from performance_schema.persisted_variables;
--#
-- source: t/read_only_persisted_plugin_variables.test:50
SELECT * FROM performance_schema.persisted_variables ORDER BY VARIABLE_NAME;
--#
-- source: t/read_only_persisted_plugin_variables.test:51
SELECT VARIABLE_NAME FROM performance_schema.variables_info WHERE VARIABLE_SOURCE = 'PERSISTED' ORDER BY VARIABLE_NAME;
--#
-- source: t/read_only_persisted_variables.test:63
SELECT @@global.binlog_gtid_simple_recovery;
--#
-- source: t/read_only_persisted_variables.test:81
SELECT @@global.ft_query_expansion_limit;
--#
-- source: t/read_only_persisted_variables.test:82
SELECT @@global.innodb_api_enable_mdl;
--#
-- source: t/read_only_persisted_variables.test:116
SELECT @@global.innodb_read_io_threads;
--#
-- source: t/read_only_persisted_variables.test:117
SELECT @@global.log_replica_updates;
--#
-- source: t/read_only_persisted_variables.test:142
SELECT @@global.max_connections, @@global.session_track_system_variables;
--#
-- source: t/read_only_persisted_variables.test:143
SELECT @@global.transaction_isolation;
--#
-- source: t/read_only_persisted_variables.test:202
SELECT @@global.relay_log_space_limit, @@global.replica_type_conversions;
--#
-- source: t/read_only_persisted_variables.test:267
SELECT * FROM performance_schema.persisted_variables
  WHERE VARIABLE_NAME = 'replica_type_conversions';
--#
-- source: t/read_only_persisted_variables.test:270
SELECT * FROM performance_schema.persisted_variables
  WHERE VARIABLE_NAME IN ('auto_increment_increment')
  ORDER BY 1;
--#
-- source: t/read_only_persisted_variables.test:367
SELECT VARIABLE_SOURCE, SET_USER, SET_HOST FROM performance_schema.variables_info
  WHERE VARIABLE_NAME = 'max_connections';
--#
-- source: t/read_only_persisted_variables.test:405
select @@global.log_replica_updates, @@global.super_read_only, @@global.end_markers_in_json;
--#
-- source: t/read_only_persisted_variables.test:433
SELECT FORMAT_BYTES(@@global.innodb_buffer_pool_size) AS Size, @@global.innodb_buffer_pool_instances AS Instances;
--#
-- source: t/regexp_bug38311161.test:2
CREATE PROCEDURE return_alpha_from_10k_uuids()
SQL SECURITY INVOKER
BEGIN
  DECLARE STRLEN int;
  DECLARE p1 int default 10;
  DECLARE p2 int default 0;
  DECLARE retval varchar(50) default '';
  DECLARE myuuid char(50) default '';

  label1: WHILE p1 > 0 DO
    SET p1 = p1 - 1;
    select uuid() into myuuid;
    set retval='';
    set p2 = 0;
    label2: WHILE p2 < 36 DO
      set p2 = p2 + 1;
      set retval = concat(retval,if(substring(myuuid, p2, 1) REGEXP '[[:alpha:]]', substring(myuuid, p2, 1), ''));
    END WHILE label2;
    
  END WHILE label1;
END$$
DELIMITER ;$$

call return_alpha_from_10k_uuids();

DROP PROCEDURE return_alpha_from_10k_uuids;
--#
-- source: t/regular_expressions_func.test:2
select regexp_like('abc','abc')  ;
--#
-- source: t/regular_expressions_func.test:3
select regexp_like('xbc','abc')  ;
--#
-- source: t/regular_expressions_func.test:4
select regexp_like('axc','abc')  ;
--#
-- source: t/regular_expressions_func.test:5
select regexp_like('abx','abc')  ;
--#
-- source: t/regular_expressions_func.test:6
select regexp_like('xabcy','abc')  ;
--#
-- source: t/regular_expressions_func.test:7
select regexp_like('ababc','abc')  ;
--#
-- source: t/regular_expressions_func.test:8
select regexp_like('abc','ab*c')  ;
--#
-- source: t/regular_expressions_func.test:9
select regexp_like('abc','ab*bc')  ;
--#
-- source: t/regular_expressions_func.test:10
select regexp_like('abbc','ab*bc')  ;
--#
-- source: t/regular_expressions_func.test:11
select regexp_like('abbbbc','ab*bc')  ;
--#
-- source: t/regular_expressions_func.test:12
select regexp_like('abbbbc','.{1}')  ;
--#
-- source: t/regular_expressions_func.test:13
select regexp_like('abbbbc','.{3,4}')  ;
--#
-- source: t/regular_expressions_func.test:14
select regexp_like('abbbbc','ab{0,}bc')  ;
--#
-- source: t/regular_expressions_func.test:15
select regexp_like('abbc','ab+bc')  ;
--#
-- source: t/regular_expressions_func.test:16
select regexp_like('abc','ab+bc')  ;
--#
-- source: t/regular_expressions_func.test:17
select regexp_like('abq','ab+bc')  ;
--#
-- source: t/regular_expressions_func.test:18
select regexp_like('abq','ab{1,}bc')  ;
--#
-- source: t/regular_expressions_func.test:19
select regexp_like('abbbbc','ab+bc')  ;
--#
-- source: t/regular_expressions_func.test:20
select regexp_like('abbbbc','ab{1,}bc')  ;
--#
-- source: t/regular_expressions_func.test:21
select regexp_like('abbbbc','ab{1,3}bc')  ;
--#
-- source: t/regular_expressions_func.test:22
select regexp_like('abbbbc','ab{3,4}bc')  ;
--#
-- source: t/regular_expressions_func.test:23
select regexp_like('abbbbc','ab{4,5}bc')  ;
--#
-- source: t/regular_expressions_func.test:24
select regexp_like('abbc','ab?bc')  ;
--#
-- source: t/regular_expressions_func.test:25
select regexp_like('abc','ab?bc')  ;
--#
-- source: t/regular_expressions_func.test:26
select regexp_like('abc','ab{0,1}bc')  ;
--#
-- source: t/regular_expressions_func.test:27
select regexp_like('abbbbc','ab?bc')  ;
--#
-- source: t/regular_expressions_func.test:28
select regexp_like('abc','ab?c')  ;
--#
-- source: t/regular_expressions_func.test:29
select regexp_like('abc','ab{0,1}c')  ;
--#
-- source: t/regular_expressions_func.test:30
select regexp_like('abc','^abc$')  ;
--#
-- source: t/regular_expressions_func.test:31
select regexp_like('abcc','^abc$')  ;
--#
-- source: t/regular_expressions_func.test:32
select regexp_like('abcc','^abc')  ;
--#
-- source: t/regular_expressions_func.test:33
select regexp_like('aabc','^abc$')  ;
--#
-- source: t/regular_expressions_func.test:34
select regexp_like('aabc','abc$')  ;
--#
-- source: t/regular_expressions_func.test:35
select regexp_like('aabcd','abc$')  ;
--#
-- source: t/regular_expressions_func.test:36
select regexp_like('abc','^')  ;
--#
-- source: t/regular_expressions_func.test:37
select regexp_like('abc','$')  ;
--#
-- source: t/regular_expressions_func.test:38
select regexp_like('abc','a.c')  ;
--#
-- source: t/regular_expressions_func.test:39
select regexp_like('axc','a.c')  ;
--#
-- source: t/regular_expressions_func.test:40
select regexp_like('axyzc','a.*c')  ;
--#
-- source: t/regular_expressions_func.test:41
select regexp_like('axyzd','a.*c')  ;
--#
-- source: t/regular_expressions_func.test:42
select regexp_like('abc','a[bc]d')  ;
--#
-- source: t/regular_expressions_func.test:43
select regexp_like('abd','a[bc]d')  ;
--#
-- source: t/regular_expressions_func.test:44
select regexp_like('abd','a[b-d]e')  ;
--#
-- source: t/regular_expressions_func.test:45
select regexp_like('ace','a[b-d]e')  ;
--#
-- source: t/regular_expressions_func.test:46
select regexp_like('aac','a[b-d]')  ;
--#
-- source: t/regular_expressions_func.test:47
select regexp_like('a-','a[-b]')  ;
--#
-- source: t/regular_expressions_func.test:48
select regexp_like('a-','a[b-]')  ;
--#
-- source: t/regular_expressions_func.test:50
select regexp_like('-','a[b-a]')  ;
--#
-- source: t/regular_expressions_func.test:52
select regexp_like('-','a[]b')  ;
--#
-- source: t/regular_expressions_func.test:54
select regexp_like('-','a[')  ;
--#
-- source: t/regular_expressions_func.test:55
select regexp_like('a]','a]')  ;
--#
-- source: t/regular_expressions_func.test:56
select regexp_like('a]b','a[]]b')  ;
--#
-- source: t/regular_expressions_func.test:57
select regexp_like('aed','a[^bc]d')  ;
--#
-- source: t/regular_expressions_func.test:58
select regexp_like('abd','a[^bc]d')  ;
--#
-- source: t/regular_expressions_func.test:59
select regexp_like('adc','a[^-b]c')  ;
--#
-- source: t/regular_expressions_func.test:60
select regexp_like('a-c','a[^-b]c')  ;
--#
-- source: t/regular_expressions_func.test:61
select regexp_like('a]c','a[^]b]c')  ;
--#
-- source: t/regular_expressions_func.test:62
select regexp_like('adc','a[^]b]c')  ;
--#
-- source: t/regular_expressions_func.test:63
select regexp_like('a-','\\ba\\b')  ;
--#
-- source: t/regular_expressions_func.test:64
select regexp_like('-a','\\ba\\b')  ;
--#
-- source: t/regular_expressions_func.test:65
select regexp_like('-a-','\\ba\\b')  ;
--#
-- source: t/regular_expressions_func.test:66
select regexp_like('xy','\\by\\b')  ;
--#
-- source: t/regular_expressions_func.test:67
select regexp_like('yz','\\by\\b')  ;
--#
-- source: t/regular_expressions_func.test:68
select regexp_like('xyz','\\by\\b')  ;
--#
-- source: t/regular_expressions_func.test:69
select regexp_like('a-','\\Ba\\B')  ;
--#
-- source: t/regular_expressions_func.test:70
select regexp_like('-a','\\Ba\\B')  ;
--#
-- source: t/regular_expressions_func.test:71
select regexp_like('-a-','\\Ba\\B')  ;
--#
-- source: t/regular_expressions_func.test:72
select regexp_like('xy','\\By\\b')  ;
--#
-- source: t/regular_expressions_func.test:73
select regexp_like('yz','\\by\\B')  ;
--#
-- source: t/regular_expressions_func.test:74
select regexp_like('xyz','\\By\\B')  ;
--#
-- source: t/regular_expressions_func.test:75
select regexp_like('a','\\w')  ;
--#
-- source: t/regular_expressions_func.test:76
select regexp_like('-','\\w')  ;
--#
-- source: t/regular_expressions_func.test:77
select regexp_like('a','\\W')  ;
--#
-- source: t/regular_expressions_func.test:78
select regexp_like('-','\\W')  ;
--#
-- source: t/regular_expressions_func.test:79
select regexp_like('a b','a\\sb')  ;
--#
-- source: t/regular_expressions_func.test:80
select regexp_like('a-b','a\\sb')  ;
--#
-- source: t/regular_expressions_func.test:81
select regexp_like('a b','a\\Sb')  ;
--#
-- source: t/regular_expressions_func.test:82
select regexp_like('a-b','a\\Sb')  ;
--#
-- source: t/regular_expressions_func.test:83
select regexp_like('1','\\d')  ;
--#
-- source: t/regular_expressions_func.test:84
select regexp_like('-','\\d')  ;
--#
-- source: t/regular_expressions_func.test:85
select regexp_like('1','\\D')  ;
--#
-- source: t/regular_expressions_func.test:86
select regexp_like('-','\\D')  ;
--#
-- source: t/regular_expressions_func.test:87
select regexp_like('a','[\\w]')  ;
--#
-- source: t/regular_expressions_func.test:88
select regexp_like('-','[\\w]')  ;
--#
-- source: t/regular_expressions_func.test:89
select regexp_like('a','[\\W]')  ;
--#
-- source: t/regular_expressions_func.test:90
select regexp_like('-','[\\W]')  ;
--#
-- source: t/regular_expressions_func.test:91
select regexp_like('a b','a[\\s]b')  ;
--#
-- source: t/regular_expressions_func.test:92
select regexp_like('a-b','a[\\s]b')  ;
--#
-- source: t/regular_expressions_func.test:93
select regexp_like('a b','a[\\S]b')  ;
--#
-- source: t/regular_expressions_func.test:94
select regexp_like('a-b','a[\\S]b')  ;
--#
-- source: t/regular_expressions_func.test:95
select regexp_like('1','[\\d]')  ;
--#
-- source: t/regular_expressions_func.test:96
select regexp_like('-','[\\d]')  ;
--#
-- source: t/regular_expressions_func.test:97
select regexp_like('1','[\\D]')  ;
--#
-- source: t/regular_expressions_func.test:98
select regexp_like('-','[\\D]')  ;
--#
-- source: t/regular_expressions_func.test:99
select regexp_like('abc','ab|cd')  ;
--#
-- source: t/regular_expressions_func.test:100
select regexp_like('abcd','ab|cd')  ;
--#
-- source: t/regular_expressions_func.test:101
select regexp_like('def','()ef')  ;
--#
-- source: t/regular_expressions_func.test:103
select regexp_like('-','*a')  ;
--#
-- source: t/regular_expressions_func.test:105
select regexp_like('-','(*)b')  ;
--#
-- source: t/regular_expressions_func.test:106
select regexp_like('b','$b')  ;
--#
-- source: t/regular_expressions_func.test:108
select regexp_like('-','a\\')  ;
--#
-- source: t/regular_expressions_func.test:109
select regexp_like('a(b','a\\(b')  ;
--#
-- source: t/regular_expressions_func.test:110
select regexp_like('ab','a\\(*b')  ;
--#
-- source: t/regular_expressions_func.test:111
select regexp_like('a((b','a\\(*b')  ;
--#
-- source: t/regular_expressions_func.test:112
select regexp_like('a\\b','a\\\\b')  ;
--#
-- source: t/regular_expressions_func.test:114
select regexp_like('-','abc)')  ;
--#
-- source: t/regular_expressions_func.test:116
select regexp_like('-','(abc')  ;
--#
-- source: t/regular_expressions_func.test:117
select regexp_like('abc','((a))')  ;
--#
-- source: t/regular_expressions_func.test:118
select regexp_like('abc','(a)b(c)')  ;
--#
-- source: t/regular_expressions_func.test:119
select regexp_like('aabbabc','a+b+c')  ;
--#
-- source: t/regular_expressions_func.test:120
select regexp_like('aabbabc','a{1,}b{1,}c')  ;
--#
-- source: t/regular_expressions_func.test:122
select regexp_like('-','a**')  ;
--#
-- source: t/regular_expressions_func.test:123
select regexp_like('abcabc','a.+?c')  ;
--#
-- source: t/regular_expressions_func.test:124
select regexp_like('ab','(a+|b)*')  ;
--#
-- source: t/regular_expressions_func.test:125
select regexp_like('ab','(a+|b){0,}')  ;
--#
-- source: t/regular_expressions_func.test:126
select regexp_like('ab','(a+|b)+')  ;
--#
-- source: t/regular_expressions_func.test:127
select regexp_like('ab','(a+|b){1,}')  ;
--#
-- source: t/regular_expressions_func.test:128
select regexp_like('ab','(a+|b)?')  ;
--#
-- source: t/regular_expressions_func.test:129
select regexp_like('ab','(a+|b){0,1}')  ;
--#
-- source: t/regular_expressions_func.test:131
select regexp_like('-',')(')  ;
--#
-- source: t/regular_expressions_func.test:132
select regexp_like('cde','[^ab]*')  ;
--#
-- source: t/regular_expressions_func.test:133
select regexp_like('','abc')  ;
--#
-- source: t/regular_expressions_func.test:134
select regexp_like('','a*')  ;
--#
-- source: t/regular_expressions_func.test:135
select regexp_like('abbbcd','([abc])*d')  ;
--#
-- source: t/regular_expressions_func.test:136
select regexp_like('abcd','([abc])*bcd')  ;
--#
-- source: t/regular_expressions_func.test:137
select regexp_like('e','a|b|c|d|e')  ;
--#
-- source: t/regular_expressions_func.test:138
select regexp_like('ef','(a|b|c|d|e)f')  ;
--#
-- source: t/regular_expressions_func.test:139
select regexp_like('abcdefg','abcd*efg')  ;
--#
-- source: t/regular_expressions_func.test:140
select regexp_like('xabyabbbz','ab*')  ;
--#
-- source: t/regular_expressions_func.test:141
select regexp_like('xayabbbz','ab*')  ;
--#
-- source: t/regular_expressions_func.test:142
select regexp_like('abcde','(ab|cd)e')  ;
--#
-- source: t/regular_expressions_func.test:143
select regexp_like('hij','[abhgefdc]ij')  ;
--#
-- source: t/regular_expressions_func.test:144
select regexp_like('abcde','^(ab|cd)e')  ;
--#
-- source: t/regular_expressions_func.test:145
select regexp_like('abcdef','(abc|)ef')  ;
--#
-- source: t/regular_expressions_func.test:146
select regexp_like('abcd','(a|b)c*d')  ;
--#
-- source: t/regular_expressions_func.test:147
select regexp_like('abc','(ab|ab*)bc')  ;
--#
-- source: t/regular_expressions_func.test:148
select regexp_like('abc','a([bc]*)c*')  ;
--#
-- source: t/regular_expressions_func.test:149
select regexp_like('abcd','a([bc]*)(c*d)')  ;
--#
-- source: t/regular_expressions_func.test:150
select regexp_like('abcd','a([bc]+)(c*d)')  ;
--#
-- source: t/regular_expressions_func.test:151
select regexp_like('abcd','a([bc]*)(c+d)')  ;
--#
-- source: t/regular_expressions_func.test:152
select regexp_like('adcdcde','a[bcd]*dcdcde')  ;
--#
-- source: t/regular_expressions_func.test:153
select regexp_like('adcdcde','a[bcd]+dcdcde')  ;
--#
-- source: t/regular_expressions_func.test:154
select regexp_like('abc','(ab|a)b*c')  ;
--#
-- source: t/regular_expressions_func.test:155
select regexp_like('abcd','((a)(b)c)(d)')  ;
--#
-- source: t/regular_expressions_func.test:156
select regexp_like('alpha','[a-zA-Z_][a-zA-Z0-9_]*')  ;
--#
-- source: t/regular_expressions_func.test:157
select regexp_like('abh','^a(bc+|b[eh])g|.h$')  ;
--#
-- source: t/regular_expressions_func.test:158
select regexp_like('effgz','(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:159
select regexp_like('ij','(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:160
select regexp_like('effg','(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:161
select regexp_like('bcdd','(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:162
select regexp_like('reffgz','(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:163
select regexp_like('a','((((((((((a))))))))))')  ;
--#
-- source: t/regular_expressions_func.test:164
select regexp_like('aa','((((((((((a))))))))))\\10')  ;
--#
-- source: t/regular_expressions_func.test:165
select regexp_like('a','(((((((((a)))))))))')  ;
--#
-- source: t/regular_expressions_func.test:166
select regexp_like('uh-uh','multiple words of text')  ;
--#
-- source: t/regular_expressions_func.test:167
select regexp_like('multiple words, yeah','multiple words')  ;
--#
-- source: t/regular_expressions_func.test:168
select regexp_like('abcde','(.*)c(.*)')  ;
--#
-- source: t/regular_expressions_func.test:169
select regexp_like('(a, b)','\\((.*), (.*)\\)')  ;
--#
-- source: t/regular_expressions_func.test:170
select regexp_like('ab','[k]')  ;
--#
-- source: t/regular_expressions_func.test:171
select regexp_like('abcd','abcd')  ;
--#
-- source: t/regular_expressions_func.test:172
select regexp_like('abcd','a(bc)d')  ;
--#
-- source: t/regular_expressions_func.test:173
select regexp_like('ac','a[-]?c')  ;
--#
-- source: t/regular_expressions_func.test:174
select regexp_like('abcabc','(abc)\\1')  ;
--#
-- source: t/regular_expressions_func.test:175
select regexp_like('abcabc','([a-c]*)\\1')  ;
--#
-- source: t/regular_expressions_func.test:177
select regexp_like('-','\\1')  ;
--#
-- source: t/regular_expressions_func.test:179
select regexp_like('-','\\2')  ;
--#
-- source: t/regular_expressions_func.test:180
select regexp_like('a','(a)|\\1')  ;
--#
-- source: t/regular_expressions_func.test:181
select regexp_like('x','(a)|\\1')  ;
--#
-- source: t/regular_expressions_func.test:183
select regexp_like('-','(a)|\\2')  ;
--#
-- source: t/regular_expressions_func.test:184
select regexp_like('ababbbcbc','(([a-c])b*?\\2)*')  ;
--#
-- source: t/regular_expressions_func.test:185
select regexp_like('ababbbcbc','(([a-c])b*?\\2){3}')  ;
--#
-- source: t/regular_expressions_func.test:186
select regexp_like('aaxabxbaxbbx','((\\3|b)\\2(a)x)+')  ;
--#
-- source: t/regular_expressions_func.test:187
select regexp_like('aaaxabaxbaaxbbax','((\\3|b)\\2(a)x)+')  ;
--#
-- source: t/regular_expressions_func.test:188
select regexp_like('bbaababbabaaaaabbaaaabba','((\\3|b)\\2(a)){2,}')  ;
--#
-- source: t/regular_expressions_func.test:189
select regexp_like('b','(a)|(b)')  ;
--#
-- source: t/regular_expressions_func.test:190
select regexp_like('ABC','(?i)abc')  ;
--#
-- source: t/regular_expressions_func.test:191
select regexp_like('XBC','(?i)abc')  ;
--#
-- source: t/regular_expressions_func.test:192
select regexp_like('AXC','(?i)abc')  ;
--#
-- source: t/regular_expressions_func.test:193
select regexp_like('ABX','(?i)abc')  ;
--#
-- source: t/regular_expressions_func.test:194
select regexp_like('XABCY','(?i)abc')  ;
--#
-- source: t/regular_expressions_func.test:195
select regexp_like('ABABC','(?i)abc')  ;
--#
-- source: t/regular_expressions_func.test:196
select regexp_like('ABC','(?i)ab*c')  ;
--#
-- source: t/regular_expressions_func.test:197
select regexp_like('ABC','(?i)ab*bc')  ;
--#
-- source: t/regular_expressions_func.test:198
select regexp_like('ABBC','(?i)ab*bc')  ;
--#
-- source: t/regular_expressions_func.test:199
select regexp_like('ABBBBC','(?i)ab*?bc')  ;
--#
-- source: t/regular_expressions_func.test:200
select regexp_like('ABBBBC','(?i)ab{0,}?bc')  ;
--#
-- source: t/regular_expressions_func.test:201
select regexp_like('ABBC','(?i)ab+?bc')  ;
--#
-- source: t/regular_expressions_func.test:202
select regexp_like('ABC','(?i)ab+bc')  ;
--#
-- source: t/regular_expressions_func.test:203
select regexp_like('ABQ','(?i)ab+bc')  ;
--#
-- source: t/regular_expressions_func.test:204
select regexp_like('ABQ','(?i)ab{1,}bc')  ;
--#
-- source: t/regular_expressions_func.test:205
select regexp_like('ABBBBC','(?i)ab+bc')  ;
--#
-- source: t/regular_expressions_func.test:206
select regexp_like('ABBBBC','(?i)ab{1,}?bc')  ;
--#
-- source: t/regular_expressions_func.test:207
select regexp_like('ABBBBC','(?i)ab{1,3}?bc')  ;
--#
-- source: t/regular_expressions_func.test:208
select regexp_like('ABBBBC','(?i)ab{3,4}?bc')  ;
--#
-- source: t/regular_expressions_func.test:209
select regexp_like('ABBBBC','(?i)ab{4,5}?bc')  ;
--#
-- source: t/regular_expressions_func.test:210
select regexp_like('ABBC','(?i)ab??bc')  ;
--#
-- source: t/regular_expressions_func.test:211
select regexp_like('ABC','(?i)ab??bc')  ;
--#
-- source: t/regular_expressions_func.test:212
select regexp_like('ABC','(?i)ab{0,1}?bc')  ;
--#
-- source: t/regular_expressions_func.test:213
select regexp_like('ABBBBC','(?i)ab??bc')  ;
--#
-- source: t/regular_expressions_func.test:214
select regexp_like('ABC','(?i)ab??c')  ;
--#
-- source: t/regular_expressions_func.test:215
select regexp_like('ABC','(?i)ab{0,1}?c')  ;
--#
-- source: t/regular_expressions_func.test:216
select regexp_like('ABC','(?i)^abc$')  ;
--#
-- source: t/regular_expressions_func.test:217
select regexp_like('ABCC','(?i)^abc$')  ;
--#
-- source: t/regular_expressions_func.test:218
select regexp_like('ABCC','(?i)^abc')  ;
--#
-- source: t/regular_expressions_func.test:219
select regexp_like('AABC','(?i)^abc$')  ;
--#
-- source: t/regular_expressions_func.test:220
select regexp_like('AABC','(?i)abc$')  ;
--#
-- source: t/regular_expressions_func.test:221
select regexp_like('ABC','(?i)^')  ;
--#
-- source: t/regular_expressions_func.test:222
select regexp_like('ABC','(?i)$')  ;
--#
-- source: t/regular_expressions_func.test:223
select regexp_like('ABC','(?i)a.c')  ;
--#
-- source: t/regular_expressions_func.test:224
select regexp_like('AXC','(?i)a.c')  ;
--#
-- source: t/regular_expressions_func.test:225
select regexp_like('AXYZC','(?i)a.*?c')  ;
--#
-- source: t/regular_expressions_func.test:226
select regexp_like('AXYZD','(?i)a.*c')  ;
--#
-- source: t/regular_expressions_func.test:227
select regexp_like('ABC','(?i)a[bc]d')  ;
--#
-- source: t/regular_expressions_func.test:228
select regexp_like('ABD','(?i)a[bc]d')  ;
--#
-- source: t/regular_expressions_func.test:229
select regexp_like('ABD','(?i)a[b-d]e')  ;
--#
-- source: t/regular_expressions_func.test:230
select regexp_like('ACE','(?i)a[b-d]e')  ;
--#
-- source: t/regular_expressions_func.test:231
select regexp_like('AAC','(?i)a[b-d]')  ;
--#
-- source: t/regular_expressions_func.test:232
select regexp_like('A-','(?i)a[-b]')  ;
--#
-- source: t/regular_expressions_func.test:233
select regexp_like('A-','(?i)a[b-]')  ;
--#
-- source: t/regular_expressions_func.test:235
select regexp_like('-','(?i)a[b-a]')  ;
--#
-- source: t/regular_expressions_func.test:237
select regexp_like('-','(?i)a[]b')  ;
--#
-- source: t/regular_expressions_func.test:239
select regexp_like('-','(?i)a[')  ;
--#
-- source: t/regular_expressions_func.test:240
select regexp_like('A]','(?i)a]')  ;
--#
-- source: t/regular_expressions_func.test:241
select regexp_like('A]B','(?i)a[]]b')  ;
--#
-- source: t/regular_expressions_func.test:242
select regexp_like('AED','(?i)a[^bc]d')  ;
--#
-- source: t/regular_expressions_func.test:243
select regexp_like('ABD','(?i)a[^bc]d')  ;
--#
-- source: t/regular_expressions_func.test:244
select regexp_like('ADC','(?i)a[^-b]c')  ;
--#
-- source: t/regular_expressions_func.test:245
select regexp_like('A-C','(?i)a[^-b]c')  ;
--#
-- source: t/regular_expressions_func.test:246
select regexp_like('A]C','(?i)a[^]b]c')  ;
--#
-- source: t/regular_expressions_func.test:247
select regexp_like('ADC','(?i)a[^]b]c')  ;
--#
-- source: t/regular_expressions_func.test:248
select regexp_like('ABC','(?i)ab|cd')  ;
--#
-- source: t/regular_expressions_func.test:249
select regexp_like('ABCD','(?i)ab|cd')  ;
--#
-- source: t/regular_expressions_func.test:250
select regexp_like('DEF','(?i)()ef')  ;
--#
-- source: t/regular_expressions_func.test:252
select regexp_like('-','(?i)*a')  ;
--#
-- source: t/regular_expressions_func.test:254
select regexp_like('-','(?i)(*)b')  ;
--#
-- source: t/regular_expressions_func.test:255
select regexp_like('B','(?i)$b')  ;
--#
-- source: t/regular_expressions_func.test:257
select regexp_like('-','(?i)a\\')  ;
--#
-- source: t/regular_expressions_func.test:258
select regexp_like('A(B','(?i)a\\(b')  ;
--#
-- source: t/regular_expressions_func.test:259
select regexp_like('AB','(?i)a\\(*b')  ;
--#
-- source: t/regular_expressions_func.test:260
select regexp_like('A((B','(?i)a\\(*b')  ;
--#
-- source: t/regular_expressions_func.test:261
select regexp_like('A\\B','(?i)a\\\\b')  ;
--#
-- source: t/regular_expressions_func.test:263
select regexp_like('-','(?i)abc)')  ;
--#
-- source: t/regular_expressions_func.test:265
select regexp_like('-','(?i)(abc')  ;
--#
-- source: t/regular_expressions_func.test:266
select regexp_like('ABC','(?i)((a))')  ;
--#
-- source: t/regular_expressions_func.test:267
select regexp_like('ABC','(?i)(a)b(c)')  ;
--#
-- source: t/regular_expressions_func.test:268
select regexp_like('AABBABC','(?i)a+b+c')  ;
--#
-- source: t/regular_expressions_func.test:269
select regexp_like('AABBABC','(?i)a{1,}b{1,}c')  ;
--#
-- source: t/regular_expressions_func.test:271
select regexp_like('-','(?i)a**')  ;
--#
-- source: t/regular_expressions_func.test:272
select regexp_like('ABCABC','(?i)a.+?c')  ;
--#
-- source: t/regular_expressions_func.test:273
select regexp_like('ABCABC','(?i)a.*?c')  ;
--#
-- source: t/regular_expressions_func.test:274
select regexp_like('ABCABC','(?i)a.{0,5}?c')  ;
--#
-- source: t/regular_expressions_func.test:275
select regexp_like('AB','(?i)(a+|b)*')  ;
--#
-- source: t/regular_expressions_func.test:276
select regexp_like('AB','(?i)(a+|b){0,}')  ;
--#
-- source: t/regular_expressions_func.test:277
select regexp_like('AB','(?i)(a+|b)+')  ;
--#
-- source: t/regular_expressions_func.test:278
select regexp_like('AB','(?i)(a+|b){1,}')  ;
--#
-- source: t/regular_expressions_func.test:279
select regexp_like('AB','(?i)(a+|b)?')  ;
--#
-- source: t/regular_expressions_func.test:280
select regexp_like('AB','(?i)(a+|b){0,1}')  ;
--#
-- source: t/regular_expressions_func.test:281
select regexp_like('AB','(?i)(a+|b){0,1}?')  ;
--#
-- source: t/regular_expressions_func.test:283
select regexp_like('-','(?i))(')  ;
--#
-- source: t/regular_expressions_func.test:284
select regexp_like('CDE','(?i)[^ab]*')  ;
--#
-- source: t/regular_expressions_func.test:285
select regexp_like('','(?i)abc')  ;
--#
-- source: t/regular_expressions_func.test:286
select regexp_like('','(?i)a*')  ;
--#
-- source: t/regular_expressions_func.test:287
select regexp_like('ABBBCD','(?i)([abc])*d')  ;
--#
-- source: t/regular_expressions_func.test:288
select regexp_like('ABCD','(?i)([abc])*bcd')  ;
--#
-- source: t/regular_expressions_func.test:289
select regexp_like('E','(?i)a|b|c|d|e')  ;
--#
-- source: t/regular_expressions_func.test:290
select regexp_like('EF','(?i)(a|b|c|d|e)f')  ;
--#
-- source: t/regular_expressions_func.test:291
select regexp_like('ABCDEFG','(?i)abcd*efg')  ;
--#
-- source: t/regular_expressions_func.test:292
select regexp_like('XABYABBBZ','(?i)ab*')  ;
--#
-- source: t/regular_expressions_func.test:293
select regexp_like('XAYABBBZ','(?i)ab*')  ;
--#
-- source: t/regular_expressions_func.test:294
select regexp_like('ABCDE','(?i)(ab|cd)e')  ;
--#
-- source: t/regular_expressions_func.test:295
select regexp_like('HIJ','(?i)[abhgefdc]ij')  ;
--#
-- source: t/regular_expressions_func.test:296
select regexp_like('ABCDE','(?i)^(ab|cd)e')  ;
--#
-- source: t/regular_expressions_func.test:297
select regexp_like('ABCDEF','(?i)(abc|)ef')  ;
--#
-- source: t/regular_expressions_func.test:298
select regexp_like('ABCD','(?i)(a|b)c*d')  ;
--#
-- source: t/regular_expressions_func.test:299
select regexp_like('ABC','(?i)(ab|ab*)bc')  ;
--#
-- source: t/regular_expressions_func.test:300
select regexp_like('ABC','(?i)a([bc]*)c*')  ;
--#
-- source: t/regular_expressions_func.test:301
select regexp_like('ABCD','(?i)a([bc]*)(c*d)')  ;
--#
-- source: t/regular_expressions_func.test:302
select regexp_like('ABCD','(?i)a([bc]+)(c*d)')  ;
--#
-- source: t/regular_expressions_func.test:303
select regexp_like('ABCD','(?i)a([bc]*)(c+d)')  ;
--#
-- source: t/regular_expressions_func.test:304
select regexp_like('ADCDCDE','(?i)a[bcd]*dcdcde')  ;
--#
-- source: t/regular_expressions_func.test:305
select regexp_like('ADCDCDE','(?i)a[bcd]+dcdcde')  ;
--#
-- source: t/regular_expressions_func.test:306
select regexp_like('ABC','(?i)(ab|a)b*c')  ;
--#
-- source: t/regular_expressions_func.test:307
select regexp_like('ABCD','(?i)((a)(b)c)(d)')  ;
--#
-- source: t/regular_expressions_func.test:308
select regexp_like('ALPHA','(?i)[a-zA-Z_][a-zA-Z0-9_]*')  ;
--#
-- source: t/regular_expressions_func.test:309
select regexp_like('ABH','(?i)^a(bc+|b[eh])g|.h$')  ;
--#
-- source: t/regular_expressions_func.test:310
select regexp_like('EFFGZ','(?i)(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:311
select regexp_like('IJ','(?i)(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:312
select regexp_like('EFFG','(?i)(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:313
select regexp_like('BCDD','(?i)(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:314
select regexp_like('REFFGZ','(?i)(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:315
select regexp_like('A','(?i)((((((((((a))))))))))')  ;
--#
-- source: t/regular_expressions_func.test:316
select regexp_like('AA','(?i)((((((((((a))))))))))\\10')  ;
--#
-- source: t/regular_expressions_func.test:317
select regexp_like('A','(?i)(((((((((a)))))))))')  ;
--#
-- source: t/regular_expressions_func.test:318
select regexp_like('A','(?i)(?:(?:(?:(?:(?:(?:(?:(?:(?:(a))))))))))')  ;
--#
-- source: t/regular_expressions_func.test:319
select regexp_like('C','(?i)(?:(?:(?:(?:(?:(?:(?:(?:(?:(a|b|c))))))))))')  ;
--#
-- source: t/regular_expressions_func.test:320
select regexp_like('UH-UH','(?i)multiple words of text')  ;
--#
-- source: t/regular_expressions_func.test:321
select regexp_like('MULTIPLE WORDS, YEAH','(?i)multiple words')  ;
--#
-- source: t/regular_expressions_func.test:322
select regexp_like('ABCDE','(?i)(.*)c(.*)')  ;
--#
-- source: t/regular_expressions_func.test:323
select regexp_like('(A, B)','(?i)\\((.*), (.*)\\)')  ;
--#
-- source: t/regular_expressions_func.test:324
select regexp_like('AB','(?i)[k]')  ;
--#
-- source: t/regular_expressions_func.test:325
select regexp_like('ABCD','(?i)abcd')  ;
--#
-- source: t/regular_expressions_func.test:326
select regexp_like('ABCD','(?i)a(bc)d')  ;
--#
-- source: t/regular_expressions_func.test:327
select regexp_like('AC','(?i)a[-]?c')  ;
--#
-- source: t/regular_expressions_func.test:328
select regexp_like('ABCABC','(?i)(abc)\\1')  ;
--#
-- source: t/regular_expressions_func.test:329
select regexp_like('ABCABC','(?i)([a-c]*)\\1')  ;
--#
-- source: t/regular_expressions_func.test:330
select regexp_like('abad','a(?!b).')  ;
--#
-- source: t/regular_expressions_func.test:331
select regexp_like('abad','a(?=d).')  ;
--#
-- source: t/regular_expressions_func.test:332
select regexp_like('abad','a(?=c|d).')  ;
--#
-- source: t/regular_expressions_func.test:333
select regexp_like('ace','a(?:b|c|d)(.)')  ;
--#
-- source: t/regular_expressions_func.test:334
select regexp_like('ace','a(?:b|c|d)*(.)')  ;
--#
-- source: t/regular_expressions_func.test:335
select regexp_like('ace','a(?:b|c|d)+?(.)')  ;
--#
-- source: t/regular_expressions_func.test:336
select regexp_like('acdbcdbe','a(?:b|c|d)+?(.)')  ;
--#
-- source: t/regular_expressions_func.test:337
select regexp_like('acdbcdbe','a(?:b|c|d)+(.)')  ;
--#
-- source: t/regular_expressions_func.test:338
select regexp_like('acdbcdbe','a(?:b|c|d){2}(.)')  ;
--#
-- source: t/regular_expressions_func.test:339
select regexp_like('acdbcdbe','a(?:b|c|d){4,5}(.)')  ;
--#
-- source: t/regular_expressions_func.test:340
select regexp_like('acdbcdbe','a(?:b|c|d){4,5}?(.)')  ;
--#
-- source: t/regular_expressions_func.test:341
select regexp_like('foobar','((foo)|(bar))*')  ;
--#
-- source: t/regular_expressions_func.test:343
select regexp_like('-',':(?:')  ;
--#
-- source: t/regular_expressions_func.test:344
select regexp_like('acdbcdbe','a(?:b|c|d){6,7}(.)')  ;
--#
-- source: t/regular_expressions_func.test:345
select regexp_like('acdbcdbe','a(?:b|c|d){6,7}?(.)')  ;
--#
-- source: t/regular_expressions_func.test:346
select regexp_like('acdbcdbe','a(?:b|c|d){5,6}(.)')  ;
--#
-- source: t/regular_expressions_func.test:347
select regexp_like('acdbcdbe','a(?:b|c|d){5,6}?(.)')  ;
--#
-- source: t/regular_expressions_func.test:348
select regexp_like('acdbcdbe','a(?:b|c|d){5,7}(.)')  ;
--#
-- source: t/regular_expressions_func.test:349
select regexp_like('acdbcdbe','a(?:b|c|d){5,7}?(.)')  ;
--#
-- source: t/regular_expressions_func.test:350
select regexp_like('ace','a(?:b|(c|e){1,2}?|d)+?(.)')  ;
--#
-- source: t/regular_expressions_func.test:351
select regexp_like('AB','^(.+)?B')  ;
--#
-- source: t/regular_expressions_func.test:352
select regexp_like('.','^([^a-z])|(\\^)$')  ;
--#
-- source: t/regular_expressions_func.test:353
select regexp_like('<&OUT','^[<>]&')  ;
--#
-- source: t/regular_expressions_func.test:354
select regexp_like('aaaaaaaaaa','^(a\\1?){4}$')  ;
--#
-- source: t/regular_expressions_func.test:355
select regexp_like('aaaaaaaaa','^(a\\1?){4}$')  ;
--#
-- source: t/regular_expressions_func.test:356
select regexp_like('aaaaaaaaaaa','^(a\\1?){4}$')  ;
--#
-- source: t/regular_expressions_func.test:359
select regexp_like('aaaaaaaaaa','^(a(?(1)\\1)){4}$')  ;
--#
-- source: t/regular_expressions_func.test:362
select regexp_like('aaaaaaaaa','^(a(?(1)\\1)){4}$')  ;
--#
-- source: t/regular_expressions_func.test:365
select regexp_like('aaaaaaaaaaa','^(a(?(1)\\1)){4}$')  ;
--#
-- source: t/regular_expressions_func.test:366
select regexp_like('aaaaaaaaa','((a{4})+)')  ;
--#
-- source: t/regular_expressions_func.test:367
select regexp_like('aaaaaaaaaa','(((aa){2})+)')  ;
--#
-- source: t/regular_expressions_func.test:368
select regexp_like('aaaaaaaaaa','(((a{2}){2})+)')  ;
--#
-- source: t/regular_expressions_func.test:369
select regexp_like('foobar','(?:(f)(o)(o)|(b)(a)(r))*')  ;
--#
-- source: t/regular_expressions_func.test:370
select regexp_like('ab','(?<=a)b')  ;
--#
-- source: t/regular_expressions_func.test:371
select regexp_like('cb','(?<=a)b')  ;
--#
-- source: t/regular_expressions_func.test:372
select regexp_like('b','(?<=a)b')  ;
--#
-- source: t/regular_expressions_func.test:373
select regexp_like('ab','(?<!c)b')  ;
--#
-- source: t/regular_expressions_func.test:374
select regexp_like('cb','(?<!c)b')  ;
--#
-- source: t/regular_expressions_func.test:375
select regexp_like('b','(?<!c)b')  ;
--#
-- source: t/regular_expressions_func.test:377
select regexp_like('-','(?<%)b')  ;
--#
-- source: t/regular_expressions_func.test:378
select regexp_like('aba','(?:..)*a')  ;
--#
-- source: t/regular_expressions_func.test:379
select regexp_like('aba','(?:..)*?a')  ;
--#
-- source: t/regular_expressions_func.test:380
select regexp_like('abc','^(?:b|a(?=(.)))*\\1')  ;
--#
-- source: t/regular_expressions_func.test:381
select regexp_like('abc','^(){3,5}')  ;
--#
-- source: t/regular_expressions_func.test:382
select regexp_like('aax','^(a+)*ax')  ;
--#
-- source: t/regular_expressions_func.test:383
select regexp_like('aax','^((a|b)+)*ax')  ;
--#
-- source: t/regular_expressions_func.test:384
select regexp_like('aax','^((a|bc)+)*ax')  ;
--#
-- source: t/regular_expressions_func.test:385
select regexp_like('cab','(a|x)*ab')  ;
--#
-- source: t/regular_expressions_func.test:386
select regexp_like('cab','(a)*ab')  ;
--#
-- source: t/regular_expressions_func.test:387
select regexp_like('ab','(?:(?i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:388
select regexp_like('ab','((?i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:389
select regexp_like('Ab','(?:(?i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:390
select regexp_like('Ab','((?i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:391
select regexp_like('aB','(?:(?i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:392
select regexp_like('aB','((?i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:393
select regexp_like('ab','(?i:a)b')  ;
--#
-- source: t/regular_expressions_func.test:394
select regexp_like('ab','((?i:a))b')  ;
--#
-- source: t/regular_expressions_func.test:395
select regexp_like('Ab','(?i:a)b')  ;
--#
-- source: t/regular_expressions_func.test:396
select regexp_like('Ab','((?i:a))b')  ;
--#
-- source: t/regular_expressions_func.test:397
select regexp_like('aB','(?i:a)b')  ;
--#
-- source: t/regular_expressions_func.test:398
select regexp_like('aB','((?i:a))b')  ;
--#
-- source: t/regular_expressions_func.test:399
select regexp_like('ab','(?i)(?:(?-i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:400
select regexp_like('ab','(?i)((?-i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:401
select regexp_like('aB','(?i)(?:(?-i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:402
select regexp_like('aB','(?i)((?-i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:403
select regexp_like('Ab','(?i)(?:(?-i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:404
select regexp_like('Ab','(?i)((?-i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:405
select regexp_like('AB','(?i)(?:(?-i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:406
select regexp_like('AB','(?i)((?-i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:407
select regexp_like('ab','(?i)(?-i:a)b')  ;
--#
-- source: t/regular_expressions_func.test:408
select regexp_like('ab','(?i)((?-i:a))b')  ;
--#
-- source: t/regular_expressions_func.test:409
select regexp_like('aB','(?i)(?-i:a)b')  ;
--#
-- source: t/regular_expressions_func.test:410
select regexp_like('aB','(?i)((?-i:a))b')  ;
--#
-- source: t/regular_expressions_func.test:411
select regexp_like('Ab','(?i)(?-i:a)b')  ;
--#
-- source: t/regular_expressions_func.test:412
select regexp_like('Ab','(?i)((?-i:a))b')  ;
--#
-- source: t/regular_expressions_func.test:413
select regexp_like('AB','(?i)(?-i:a)b')  ;
--#
-- source: t/regular_expressions_func.test:414
select regexp_like('AB','(?i)((?-i:a))b')  ;
--#
-- source: t/regular_expressions_func.test:415
select regexp_like('a\nB','(?i)((?-i:a.))b')  ;
--#
-- source: t/regular_expressions_func.test:416
select regexp_like('a\nB','(?i)((?s-i:a.))b')  ;
--#
-- source: t/regular_expressions_func.test:417
select regexp_like('B\nB','(?i)((?s-i:a.))b')  ;
--#
-- source: t/regular_expressions_func.test:418
select regexp_like('cabbbb','(?:c|d)(?:)(?:a(?:)(?:b)(?:b(?:))(?:b(?:)(?:b)))')  ;
--#
-- source: t/regular_expressions_func.test:419
select regexp_like('caaaaaaaabbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb','(?:c|d)(?:)(?:aaaaaaaa(?:)(?:bbbbbbbb)(?:bbbbbbbb(?:))(?:bbbbbbbb(?:)(?:bbbbbbbb)))')  ;
--#
-- source: t/regular_expressions_func.test:420
select regexp_like('Ab4ab','(?i)(ab)\\d\\1')  ;
--#
-- source: t/regular_expressions_func.test:421
select regexp_like('ab4Ab','(?i)(ab)\\d\\1')  ;
--#
-- source: t/regular_expressions_func.test:422
select regexp_like('foobar1234baz','foo\\w*\\d{4}baz')  ;
--#
-- source: t/regular_expressions_func.test:425
select regexp_like('cabd','a(?{})b')  ;
--#
-- source: t/regular_expressions_func.test:427
select regexp_like('-','a(?{)b')  ;
--#
-- source: t/regular_expressions_func.test:429
select regexp_like('-','a(?{{})b')  ;
--#
-- source: t/regular_expressions_func.test:431
select regexp_like('-','a(?{}})b')  ;
--#
-- source: t/regular_expressions_func.test:433
select regexp_like('-','a(?{"{"})b')  ;
--#
-- source: t/regular_expressions_func.test:436
select regexp_like('cabd','a(?{"\\{"})b')  ;
--#
-- source: t/regular_expressions_func.test:438
select regexp_like('-','a(?{"{"}})b')  ;
--#
-- source: t/regular_expressions_func.test:441
select regexp_like('caxbd','a(?{$bl="\\{"}).b')  ;
--#
-- source: t/regular_expressions_func.test:442
select regexp_like('x~~','x(~~)*(?:(?:F)?)?')  ;
--#
-- source: t/regular_expressions_func.test:443
select regexp_like('aaac','^a(?#xxx){3}c')  ;
--#
-- source: t/regular_expressions_func.test:444
select regexp_like('aaac','(?x)^a (?#xxx) (?#yyy) {3}c')  ;
--#
-- source: t/regular_expressions_func.test:445
select regexp_like('dbcb','(?<![cd])b')  ;
--#
-- source: t/regular_expressions_func.test:446
select regexp_like('dbaacb','(?<![cd])[ab]')  ;
--#
-- source: t/regular_expressions_func.test:447
select regexp_like('dbcb','(?<!(c|d))b')  ;
--#
-- source: t/regular_expressions_func.test:448
select regexp_like('dbaacb','(?<!(c|d))[ab]')  ;
--#
-- source: t/regular_expressions_func.test:449
select regexp_like('cdaccb','(?<!cd)[ab]')  ;
--#
-- source: t/regular_expressions_func.test:450
select regexp_like('a--','^(?:a?b?)*$')  ;
--#
-- source: t/regular_expressions_func.test:451
select regexp_like('a\nb\nc\n','((?s)^a(.))((?m)^b$)')  ;
--#
-- source: t/regular_expressions_func.test:452
select regexp_like('a\nb\nc\n','((?m)^b$)')  ;
--#
-- source: t/regular_expressions_func.test:453
select regexp_like('a\nb\n','(?m)^b')  ;
--#
-- source: t/regular_expressions_func.test:454
select regexp_like('a\nb\n','(?m)^(b)')  ;
--#
-- source: t/regular_expressions_func.test:455
select regexp_like('a\nb\n','((?m)^b)')  ;
--#
-- source: t/regular_expressions_func.test:456
select regexp_like('a\nb\n','\n((?m)^b)')  ;
--#
-- source: t/regular_expressions_func.test:457
select regexp_like('a\nb\nc\n','((?s).)c(?!.)')  ;
--#
-- source: t/regular_expressions_func.test:458
select regexp_like('a\nb\nc\n','((?s)b.)c(?!.)')  ;
--#
-- source: t/regular_expressions_func.test:459
select regexp_like('a\nb\nc\n','^b')  ;
--#
-- source: t/regular_expressions_func.test:460
select regexp_like('a\nb\nc\n','()^b')  ;
--#
-- source: t/regular_expressions_func.test:461
select regexp_like('a\nb\nc\n','((?m)^b)')  ;
--#
-- source: t/regular_expressions_func.test:464
select regexp_like('a','(?(1)a|b)')  ;
--#
-- source: t/regular_expressions_func.test:467
select regexp_like('a','(?(1)b|a)')  ;
--#
-- source: t/regular_expressions_func.test:470
select regexp_like('a','(x)?(?(1)a|b)')  ;
--#
-- source: t/regular_expressions_func.test:473
select regexp_like('a','(x)?(?(1)b|a)')  ;
--#
-- source: t/regular_expressions_func.test:476
select regexp_like('a','()?(?(1)b|a)')  ;
--#
-- source: t/regular_expressions_func.test:479
select regexp_like('a','()(?(1)b|a)')  ;
--#
-- source: t/regular_expressions_func.test:482
select regexp_like('a','()?(?(1)a|b)')  ;
--#
-- source: t/regular_expressions_func.test:485
select regexp_like('(blah)','^(\\()?blah(?(1)(\\)))$')  ;
--#
-- source: t/regular_expressions_func.test:488
select regexp_like('blah','^(\\()?blah(?(1)(\\)))$')  ;
--#
-- source: t/regular_expressions_func.test:491
select regexp_like('blah)','^(\\()?blah(?(1)(\\)))$')  ;
--#
-- source: t/regular_expressions_func.test:494
select regexp_like('(blah','^(\\()?blah(?(1)(\\)))$')  ;
--#
-- source: t/regular_expressions_func.test:497
select regexp_like('(blah)','^(\\(+)?blah(?(1)(\\)))$')  ;
--#
-- source: t/regular_expressions_func.test:500
select regexp_like('blah','^(\\(+)?blah(?(1)(\\)))$')  ;
--#
-- source: t/regular_expressions_func.test:503
select regexp_like('blah)','^(\\(+)?blah(?(1)(\\)))$')  ;
--#
-- source: t/regular_expressions_func.test:506
select regexp_like('(blah','^(\\(+)?blah(?(1)(\\)))$')  ;
--#
-- source: t/regular_expressions_func.test:508
select regexp_like('a','(?(1?)a|b)')  ;
--#
-- source: t/regular_expressions_func.test:510
select regexp_like('a','(?(1)a|b|c)')  ;
--#
-- source: t/regular_expressions_func.test:513
select regexp_like('a','(?(?{0})a|b)')  ;
--#
-- source: t/regular_expressions_func.test:516
select regexp_like('a','(?(?{0})b|a)')  ;
--#
-- source: t/regular_expressions_func.test:519
select regexp_like('a','(?(?{1})b|a)')  ;
--#
-- source: t/regular_expressions_func.test:522
select regexp_like('a','(?(?{1})a|b)')  ;
--#
-- source: t/regular_expressions_func.test:525
select regexp_like('a','(?(?!a)a|b)')  ;
--#
-- source: t/regular_expressions_func.test:528
select regexp_like('a','(?(?!a)b|a)')  ;
--#
-- source: t/regular_expressions_func.test:531
select regexp_like('a','(?(?=a)b|a)')  ;
--#
-- source: t/regular_expressions_func.test:534
select regexp_like('a','(?(?=a)a|b)')  ;
--#
-- source: t/regular_expressions_func.test:535
select regexp_like('aaab','(?=(a+?))(\\1ab)')  ;
--#
-- source: t/regular_expressions_func.test:536
select regexp_like('aaab','^(?=(a+?))\\1ab')  ;
--#
-- source: t/regular_expressions_func.test:537
select regexp_like('one:','(\\w+:)+')  ;
--#
-- source: t/regular_expressions_func.test:538
select regexp_like('a','$(?<=^(a))')  ;
--#
-- source: t/regular_expressions_func.test:539
select regexp_like('abcd:','([\\w:]+::)?(\\w+)$')  ;
--#
-- source: t/regular_expressions_func.test:540
select regexp_like('abcd','([\\w:]+::)?(\\w+)$')  ;
--#
-- source: t/regular_expressions_func.test:541
select regexp_like('xy:z:::abcd','([\\w:]+::)?(\\w+)$')  ;
--#
-- source: t/regular_expressions_func.test:542
select regexp_like('aexycd','^[^bcd]*(c+)')  ;
--#
-- source: t/regular_expressions_func.test:543
select regexp_like('caab','(a*)b+')  ;
--#
-- source: t/regular_expressions_func.test:546
select regexp_like('yaaxxaaaacd','(?{$a=2})a*aa(?{local$a=$a+1})k*c(?{$b=$a})')  ;
--#
-- source: t/regular_expressions_func.test:549
select regexp_like('yaaxxaaaacd','(?{$a=2})(a(?{local$a=$a+1}))*aak*c(?{$b=$a})')  ;
--#
-- source: t/regular_expressions_func.test:550
select regexp_like('aaab','(>a+)ab')  ;
--#
-- source: t/regular_expressions_func.test:551
select regexp_like('aaab','(?>a+)b')  ;
--#
-- source: t/regular_expressions_func.test:552
select regexp_like('a:[b]:','([\\[:]+)')  ;
--#
-- source: t/regular_expressions_func.test:553
select regexp_like('a=[b]=','([\\[=]+)')  ;
--#
-- source: t/regular_expressions_func.test:554
select regexp_like('a.[b].','([\\[.]+)')  ;
--#
-- source: t/regular_expressions_func.test:556
select regexp_like('-','[a[:xyz:')  ;
--#
-- source: t/regular_expressions_func.test:558
select regexp_like('-','[a[:xyz:]')  ;
--#
-- source: t/regular_expressions_func.test:559
select regexp_like('abc','[a\\[:]b[:c]')  ;
--#
-- source: t/regular_expressions_func.test:561
select regexp_like('pbaq','([a[:xyz:]b]+)')  ;
--#
-- source: t/regular_expressions_func.test:589
select regexp_like('-','[[:foo:]]')  ;
--#
-- source: t/regular_expressions_func.test:591
select regexp_like('-','[[:^foo:]]')  ;
--#
-- source: t/regular_expressions_func.test:592
select regexp_like('aaab','((?>a+)b)')  ;
--#
-- source: t/regular_expressions_func.test:593
select regexp_like('aaab','(?>(a+))b')  ;
--#
-- source: t/regular_expressions_func.test:594
select regexp_like('((abc(ade)ufh()()x','((?>[^()]+)|\\([^()]*\\))+')  ;
--#
-- source: t/regular_expressions_func.test:596
select regexp_like('-','(?<=x+)y')  ;
--#
-- source: t/regular_expressions_func.test:598
select regexp_like('-','a{37,17}')  ;
--#
-- source: t/regular_expressions_func.test:599
select regexp_like('a\nb\n','\\Z')  ;
--#
-- source: t/regular_expressions_func.test:600
select regexp_like('a\nb\n','\\z')  ;
--#
-- source: t/regular_expressions_func.test:601
select regexp_like('a\nb\n','$')  ;
--#
-- source: t/regular_expressions_func.test:602
select regexp_like('b\na\n','\\Z')  ;
--#
-- source: t/regular_expressions_func.test:603
select regexp_like('b\na\n','\\z')  ;
--#
-- source: t/regular_expressions_func.test:604
select regexp_like('b\na\n','$')  ;
--#
-- source: t/regular_expressions_func.test:605
select regexp_like('b\na','\\Z')  ;
--#
-- source: t/regular_expressions_func.test:606
select regexp_like('b\na','\\z')  ;
--#
-- source: t/regular_expressions_func.test:607
select regexp_like('b\na','$')  ;
--#
-- source: t/regular_expressions_func.test:608
select regexp_like('a\nb\n','(?m)\\Z')  ;
--#
-- source: t/regular_expressions_func.test:609
select regexp_like('a\nb\n','(?m)\\z')  ;
--#
-- source: t/regular_expressions_func.test:610
select regexp_like('a\nb\n','(?m)$')  ;
--#
-- source: t/regular_expressions_func.test:611
select regexp_like('b\na\n','(?m)\\Z')  ;
--#
-- source: t/regular_expressions_func.test:612
select regexp_like('b\na\n','(?m)\\z')  ;
--#
-- source: t/regular_expressions_func.test:613
select regexp_like('b\na\n','(?m)$')  ;
--#
-- source: t/regular_expressions_func.test:614
select regexp_like('b\na','(?m)\\Z')  ;
--#
-- source: t/regular_expressions_func.test:615
select regexp_like('b\na','(?m)\\z')  ;
--#
-- source: t/regular_expressions_func.test:616
select regexp_like('b\na','(?m)$')  ;
--#
-- source: t/regular_expressions_func.test:617
select regexp_like('a\nb\n','a\\Z')  ;
--#
-- source: t/regular_expressions_func.test:618
select regexp_like('a\nb\n','a\\z')  ;
--#
-- source: t/regular_expressions_func.test:619
select regexp_like('a\nb\n','a$')  ;
--#
-- source: t/regular_expressions_func.test:620
select regexp_like('b\na\n','a\\Z')  ;
--#
-- source: t/regular_expressions_func.test:621
select regexp_like('b\na\n','a\\z')  ;
--#
-- source: t/regular_expressions_func.test:622
select regexp_like('b\na\n','a$')  ;
--#
-- source: t/regular_expressions_func.test:623
select regexp_like('b\na','a\\Z')  ;
--#
-- source: t/regular_expressions_func.test:624
select regexp_like('b\na','a\\z')  ;
--#
-- source: t/regular_expressions_func.test:625
select regexp_like('b\na','a$')  ;
--#
-- source: t/regular_expressions_func.test:626
select regexp_like('a\nb\n','(?m)a\\Z')  ;
--#
-- source: t/regular_expressions_func.test:627
select regexp_like('a\nb\n','(?m)a\\z')  ;
--#
-- source: t/regular_expressions_func.test:628
select regexp_like('a\nb\n','(?m)a$')  ;
--#
-- source: t/regular_expressions_func.test:629
select regexp_like('b\na\n','(?m)a\\Z')  ;
--#
-- source: t/regular_expressions_func.test:630
select regexp_like('b\na\n','(?m)a\\z')  ;
--#
-- source: t/regular_expressions_func.test:631
select regexp_like('b\na\n','(?m)a$')  ;
--#
-- source: t/regular_expressions_func.test:632
select regexp_like('b\na','(?m)a\\Z')  ;
--#
-- source: t/regular_expressions_func.test:633
select regexp_like('b\na','(?m)a\\z')  ;
--#
-- source: t/regular_expressions_func.test:634
select regexp_like('b\na','(?m)a$')  ;
--#
-- source: t/regular_expressions_func.test:635
select regexp_like('aa\nb\n','aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:636
select regexp_like('aa\nb\n','aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:637
select regexp_like('aa\nb\n','aa$')  ;
--#
-- source: t/regular_expressions_func.test:638
select regexp_like('b\naa\n','aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:639
select regexp_like('b\naa\n','aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:640
select regexp_like('b\naa\n','aa$')  ;
--#
-- source: t/regular_expressions_func.test:641
select regexp_like('b\naa','aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:642
select regexp_like('b\naa','aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:643
select regexp_like('b\naa','aa$')  ;
--#
-- source: t/regular_expressions_func.test:644
select regexp_like('aa\nb\n','(?m)aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:645
select regexp_like('aa\nb\n','(?m)aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:646
select regexp_like('aa\nb\n','(?m)aa$')  ;
--#
-- source: t/regular_expressions_func.test:647
select regexp_like('b\naa\n','(?m)aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:648
select regexp_like('b\naa\n','(?m)aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:649
select regexp_like('b\naa\n','(?m)aa$')  ;
--#
-- source: t/regular_expressions_func.test:650
select regexp_like('b\naa','(?m)aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:651
select regexp_like('b\naa','(?m)aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:652
select regexp_like('b\naa','(?m)aa$')  ;
--#
-- source: t/regular_expressions_func.test:653
select regexp_like('ac\nb\n','aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:654
select regexp_like('ac\nb\n','aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:655
select regexp_like('ac\nb\n','aa$')  ;
--#
-- source: t/regular_expressions_func.test:656
select regexp_like('b\nac\n','aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:657
select regexp_like('b\nac\n','aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:658
select regexp_like('b\nac\n','aa$')  ;
--#
-- source: t/regular_expressions_func.test:659
select regexp_like('b\nac','aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:660
select regexp_like('b\nac','aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:661
select regexp_like('b\nac','aa$')  ;
--#
-- source: t/regular_expressions_func.test:662
select regexp_like('ac\nb\n','(?m)aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:663
select regexp_like('ac\nb\n','(?m)aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:664
select regexp_like('ac\nb\n','(?m)aa$')  ;
--#
-- source: t/regular_expressions_func.test:665
select regexp_like('b\nac\n','(?m)aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:666
select regexp_like('b\nac\n','(?m)aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:667
select regexp_like('b\nac\n','(?m)aa$')  ;
--#
-- source: t/regular_expressions_func.test:668
select regexp_like('b\nac','(?m)aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:669
select regexp_like('b\nac','(?m)aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:670
select regexp_like('b\nac','(?m)aa$')  ;
--#
-- source: t/regular_expressions_func.test:671
select regexp_like('ca\nb\n','aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:672
select regexp_like('ca\nb\n','aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:673
select regexp_like('ca\nb\n','aa$')  ;
--#
-- source: t/regular_expressions_func.test:674
select regexp_like('b\nca\n','aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:675
select regexp_like('b\nca\n','aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:676
select regexp_like('b\nca\n','aa$')  ;
--#
-- source: t/regular_expressions_func.test:677
select regexp_like('b\nca','aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:678
select regexp_like('b\nca','aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:679
select regexp_like('b\nca','aa$')  ;
--#
-- source: t/regular_expressions_func.test:680
select regexp_like('ca\nb\n','(?m)aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:681
select regexp_like('ca\nb\n','(?m)aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:682
select regexp_like('ca\nb\n','(?m)aa$')  ;
--#
-- source: t/regular_expressions_func.test:683
select regexp_like('b\nca\n','(?m)aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:684
select regexp_like('b\nca\n','(?m)aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:685
select regexp_like('b\nca\n','(?m)aa$')  ;
--#
-- source: t/regular_expressions_func.test:686
select regexp_like('b\nca','(?m)aa\\Z')  ;
--#
-- source: t/regular_expressions_func.test:687
select regexp_like('b\nca','(?m)aa\\z')  ;
--#
-- source: t/regular_expressions_func.test:688
select regexp_like('b\nca','(?m)aa$')  ;
--#
-- source: t/regular_expressions_func.test:689
select regexp_like('ab\nb\n','ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:690
select regexp_like('ab\nb\n','ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:691
select regexp_like('ab\nb\n','ab$')  ;
--#
-- source: t/regular_expressions_func.test:692
select regexp_like('b\nab\n','ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:693
select regexp_like('b\nab\n','ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:694
select regexp_like('b\nab\n','ab$')  ;
--#
-- source: t/regular_expressions_func.test:695
select regexp_like('b\nab','ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:696
select regexp_like('b\nab','ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:697
select regexp_like('b\nab','ab$')  ;
--#
-- source: t/regular_expressions_func.test:698
select regexp_like('ab\nb\n','(?m)ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:699
select regexp_like('ab\nb\n','(?m)ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:700
select regexp_like('ab\nb\n','(?m)ab$')  ;
--#
-- source: t/regular_expressions_func.test:701
select regexp_like('b\nab\n','(?m)ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:702
select regexp_like('b\nab\n','(?m)ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:703
select regexp_like('b\nab\n','(?m)ab$')  ;
--#
-- source: t/regular_expressions_func.test:704
select regexp_like('b\nab','(?m)ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:705
select regexp_like('b\nab','(?m)ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:706
select regexp_like('b\nab','(?m)ab$')  ;
--#
-- source: t/regular_expressions_func.test:707
select regexp_like('ac\nb\n','ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:708
select regexp_like('ac\nb\n','ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:709
select regexp_like('ac\nb\n','ab$')  ;
--#
-- source: t/regular_expressions_func.test:710
select regexp_like('b\nac\n','ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:711
select regexp_like('b\nac\n','ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:712
select regexp_like('b\nac\n','ab$')  ;
--#
-- source: t/regular_expressions_func.test:713
select regexp_like('b\nac','ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:714
select regexp_like('b\nac','ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:715
select regexp_like('b\nac','ab$')  ;
--#
-- source: t/regular_expressions_func.test:716
select regexp_like('ac\nb\n','(?m)ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:717
select regexp_like('ac\nb\n','(?m)ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:718
select regexp_like('ac\nb\n','(?m)ab$')  ;
--#
-- source: t/regular_expressions_func.test:719
select regexp_like('b\nac\n','(?m)ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:720
select regexp_like('b\nac\n','(?m)ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:721
select regexp_like('b\nac\n','(?m)ab$')  ;
--#
-- source: t/regular_expressions_func.test:722
select regexp_like('b\nac','(?m)ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:723
select regexp_like('b\nac','(?m)ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:724
select regexp_like('b\nac','(?m)ab$')  ;
--#
-- source: t/regular_expressions_func.test:725
select regexp_like('ca\nb\n','ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:726
select regexp_like('ca\nb\n','ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:727
select regexp_like('ca\nb\n','ab$')  ;
--#
-- source: t/regular_expressions_func.test:728
select regexp_like('b\nca\n','ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:729
select regexp_like('b\nca\n','ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:730
select regexp_like('b\nca\n','ab$')  ;
--#
-- source: t/regular_expressions_func.test:731
select regexp_like('b\nca','ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:732
select regexp_like('b\nca','ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:733
select regexp_like('b\nca','ab$')  ;
--#
-- source: t/regular_expressions_func.test:734
select regexp_like('ca\nb\n','(?m)ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:735
select regexp_like('ca\nb\n','(?m)ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:736
select regexp_like('ca\nb\n','(?m)ab$')  ;
--#
-- source: t/regular_expressions_func.test:737
select regexp_like('b\nca\n','(?m)ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:738
select regexp_like('b\nca\n','(?m)ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:739
select regexp_like('b\nca\n','(?m)ab$')  ;
--#
-- source: t/regular_expressions_func.test:740
select regexp_like('b\nca','(?m)ab\\Z')  ;
--#
-- source: t/regular_expressions_func.test:741
select regexp_like('b\nca','(?m)ab\\z')  ;
--#
-- source: t/regular_expressions_func.test:742
select regexp_like('b\nca','(?m)ab$')  ;
--#
-- source: t/regular_expressions_func.test:743
select regexp_like('abb\nb\n','abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:744
select regexp_like('abb\nb\n','abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:745
select regexp_like('abb\nb\n','abb$')  ;
--#
-- source: t/regular_expressions_func.test:746
select regexp_like('b\nabb\n','abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:747
select regexp_like('b\nabb\n','abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:748
select regexp_like('b\nabb\n','abb$')  ;
--#
-- source: t/regular_expressions_func.test:749
select regexp_like('b\nabb','abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:750
select regexp_like('b\nabb','abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:751
select regexp_like('b\nabb','abb$')  ;
--#
-- source: t/regular_expressions_func.test:752
select regexp_like('abb\nb\n','(?m)abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:753
select regexp_like('abb\nb\n','(?m)abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:754
select regexp_like('abb\nb\n','(?m)abb$')  ;
--#
-- source: t/regular_expressions_func.test:755
select regexp_like('b\nabb\n','(?m)abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:756
select regexp_like('b\nabb\n','(?m)abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:757
select regexp_like('b\nabb\n','(?m)abb$')  ;
--#
-- source: t/regular_expressions_func.test:758
select regexp_like('b\nabb','(?m)abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:759
select regexp_like('b\nabb','(?m)abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:760
select regexp_like('b\nabb','(?m)abb$')  ;
--#
-- source: t/regular_expressions_func.test:761
select regexp_like('ac\nb\n','abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:762
select regexp_like('ac\nb\n','abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:763
select regexp_like('ac\nb\n','abb$')  ;
--#
-- source: t/regular_expressions_func.test:764
select regexp_like('b\nac\n','abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:765
select regexp_like('b\nac\n','abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:766
select regexp_like('b\nac\n','abb$')  ;
--#
-- source: t/regular_expressions_func.test:767
select regexp_like('b\nac','abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:768
select regexp_like('b\nac','abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:769
select regexp_like('b\nac','abb$')  ;
--#
-- source: t/regular_expressions_func.test:770
select regexp_like('ac\nb\n','(?m)abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:771
select regexp_like('ac\nb\n','(?m)abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:772
select regexp_like('ac\nb\n','(?m)abb$')  ;
--#
-- source: t/regular_expressions_func.test:773
select regexp_like('b\nac\n','(?m)abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:774
select regexp_like('b\nac\n','(?m)abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:775
select regexp_like('b\nac\n','(?m)abb$')  ;
--#
-- source: t/regular_expressions_func.test:776
select regexp_like('b\nac','(?m)abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:777
select regexp_like('b\nac','(?m)abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:778
select regexp_like('b\nac','(?m)abb$')  ;
--#
-- source: t/regular_expressions_func.test:779
select regexp_like('ca\nb\n','abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:780
select regexp_like('ca\nb\n','abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:781
select regexp_like('ca\nb\n','abb$')  ;
--#
-- source: t/regular_expressions_func.test:782
select regexp_like('b\nca\n','abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:783
select regexp_like('b\nca\n','abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:784
select regexp_like('b\nca\n','abb$')  ;
--#
-- source: t/regular_expressions_func.test:785
select regexp_like('b\nca','abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:786
select regexp_like('b\nca','abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:787
select regexp_like('b\nca','abb$')  ;
--#
-- source: t/regular_expressions_func.test:788
select regexp_like('ca\nb\n','(?m)abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:789
select regexp_like('ca\nb\n','(?m)abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:790
select regexp_like('ca\nb\n','(?m)abb$')  ;
--#
-- source: t/regular_expressions_func.test:791
select regexp_like('b\nca\n','(?m)abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:792
select regexp_like('b\nca\n','(?m)abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:793
select regexp_like('b\nca\n','(?m)abb$')  ;
--#
-- source: t/regular_expressions_func.test:794
select regexp_like('b\nca','(?m)abb\\Z')  ;
--#
-- source: t/regular_expressions_func.test:795
select regexp_like('b\nca','(?m)abb\\z')  ;
--#
-- source: t/regular_expressions_func.test:796
select regexp_like('b\nca','(?m)abb$')  ;
--#
-- source: t/regular_expressions_func.test:797
select regexp_like('ca','(^|x)(c)')  ;
--#
-- source: t/regular_expressions_func.test:798
select regexp_like('x','a*abc?xyz+pqr{3}ab{2,}xy{4,5}pq{0,6}AB{0,}zz')  ;
--#
-- source: t/regular_expressions_func.test:801
select regexp_like('yabz','a(?{$a=2;$b=3;($b)=$a})b')  ;
--#
-- source: t/regular_expressions_func.test:802
select regexp_like('_I(round(xs * sz),1)','round\\(((?>[^()]+))\\)')  ;
--#
-- source: t/regular_expressions_func.test:803
select regexp_like('x ','(?x)((?x:.) )')  ;
--#
-- source: t/regular_expressions_func.test:804
select regexp_like('x ','(?x)((?-x:.) )')  ;
--#
-- source: t/regular_expressions_func.test:805
select regexp_like('foo.bart','foo.bart')  ;
--#
-- source: t/regular_expressions_func.test:806
select regexp_like('abcd\ndxxx','(?m)^d[x][x][x]')  ;
--#
-- source: t/regular_expressions_func.test:807
select regexp_like('xxxtt','tt+$')  ;
--#
-- source: t/regular_expressions_func.test:808
select regexp_like('za-9z','([a\\-\\d]+)')  ;
--#
-- source: t/regular_expressions_func.test:809
select regexp_like('a0-za','([\\d-z]+)')  ;
--#
-- source: t/regular_expressions_func.test:810
select regexp_like('a0- z','([\\d-\\s]+)')  ;
--#
-- source: t/regular_expressions_func.test:811
select regexp_like('za-9z','([a-[:digit:]]+)')  ;
--#
-- source: t/regular_expressions_func.test:812
select regexp_like('=0-z=','([[:digit:]-z]+)')  ;
--#
-- source: t/regular_expressions_func.test:813
select regexp_like('=0-z=','([[:digit:]-[:alpha:]]+)')  ;
--#
-- source: t/regular_expressions_func.test:814
select regexp_like('aaaXbX','\\GX.*X')  ;
--#
-- source: t/regular_expressions_func.test:815
select regexp_like('3.1415926','(\\d+\\.\\d+)')  ;
--#
-- source: t/regular_expressions_func.test:816
select regexp_like('have a web browser','(\\ba.{0,10}br)')  ;
--#
-- source: t/regular_expressions_func.test:817
select regexp_like('Changes','(?i)\\.c(pp|xx|c)?$')  ;
--#
-- source: t/regular_expressions_func.test:818
select regexp_like('IO.c','(?i)\\.c(pp|xx|c)?$')  ;
--#
-- source: t/regular_expressions_func.test:819
select regexp_like('IO.c','(?i)(\\.c(pp|xx|c)?$)')  ;
--#
-- source: t/regular_expressions_func.test:820
select regexp_like('C:/','^([a-z]:)')  ;
--#
-- source: t/regular_expressions_func.test:821
select regexp_like('\nx aa','(?m)^\\S\\s+aa$')  ;
--#
-- source: t/regular_expressions_func.test:822
select regexp_like('ab','(^|a)b')  ;
--#
-- source: t/regular_expressions_func.test:823
select regexp_like('abac','^([ab]*?)(b)?(c)$')  ;
--#
-- source: t/regular_expressions_func.test:824
select regexp_like('abcab','(\\w)?(abc)\\1b')  ;
--#
-- source: t/regular_expressions_func.test:825
select regexp_like('a,b,c','^(?:.,){2}c')  ;
--#
-- source: t/regular_expressions_func.test:826
select regexp_like('a,b,c','^(.,){2}c')  ;
--#
-- source: t/regular_expressions_func.test:827
select regexp_like('a,b,c','^(?:[^,]*,){2}c')  ;
--#
-- source: t/regular_expressions_func.test:828
select regexp_like('a,b,c','^([^,]*,){2}c')  ;
--#
-- source: t/regular_expressions_func.test:829
select regexp_like('aaa,b,c,d','^([^,]*,){3}d')  ;
--#
-- source: t/regular_expressions_func.test:830
select regexp_like('aaa,b,c,d','^([^,]*,){3,}d')  ;
--#
-- source: t/regular_expressions_func.test:831
select regexp_like('aaa,b,c,d','^([^,]*,){0,3}d')  ;
--#
-- source: t/regular_expressions_func.test:832
select regexp_like('aaa,b,c,d','^([^,]{1,3},){3}d')  ;
--#
-- source: t/regular_expressions_func.test:833
select regexp_like('aaa,b,c,d','^([^,]{1,3},){3,}d')  ;
--#
-- source: t/regular_expressions_func.test:834
select regexp_like('aaa,b,c,d','^([^,]{1,3},){0,3}d')  ;
--#
-- source: t/regular_expressions_func.test:835
select regexp_like('aaa,b,c,d','^([^,]{1,},){3}d')  ;
--#
-- source: t/regular_expressions_func.test:836
select regexp_like('aaa,b,c,d','^([^,]{1,},){3,}d')  ;
--#
-- source: t/regular_expressions_func.test:837
select regexp_like('aaa,b,c,d','^([^,]{1,},){0,3}d')  ;
--#
-- source: t/regular_expressions_func.test:838
select regexp_like('aaa,b,c,d','^([^,]{0,3},){3}d')  ;
--#
-- source: t/regular_expressions_func.test:839
select regexp_like('aaa,b,c,d','^([^,]{0,3},){3,}d')  ;
--#
-- source: t/regular_expressions_func.test:840
select regexp_like('aaa,b,c,d','^([^,]{0,3},){0,3}d')  ;
--#
-- source: t/regular_expressions_func.test:841
select regexp_like('','(?i)')  ;
--#
-- source: t/regular_expressions_func.test:842
select regexp_like('a\nxb\n','(?m)(?!\\A)x')  ;
--#
-- source: t/regular_expressions_func.test:843
select regexp_like('aba','^(a(b)?)+$')  ;
--#
-- source: t/regular_expressions_func.test:844
select regexp_like('123\nabcabcabcabc\n','(?m)^.{9}abc.*\n')  ;
--#
-- source: t/regular_expressions_func.test:845
select regexp_like('a','^(a)?a$')  ;
--#
-- source: t/regular_expressions_func.test:848
select regexp_like('a','^(a)?(?(1)a|b)+$')  ;
--#
-- source: t/regular_expressions_func.test:849
select regexp_like('aaaaaa','^(a\\1?)(a\\1?)(a\\2?)(a\\3?)$')  ;
--#
-- source: t/regular_expressions_func.test:850
select regexp_like('aaaaaa','^(a\\1?){4}$')  ;
--#
-- source: t/regular_expressions_func.test:851
select regexp_like('x1','^(0+)?(?:x(1))?')  ;
--#
-- source: t/regular_expressions_func.test:852
select regexp_like('012cxx0190','^([0-9a-fA-F]+)(?:x([0-9a-fA-F]+)?)(?:x([0-9a-fA-F]+))?')  ;
--#
-- source: t/regular_expressions_func.test:853
select regexp_like('bbbac','^(b+?|a){1,2}c')  ;
--#
-- source: t/regular_expressions_func.test:854
select regexp_like('bbbbac','^(b+?|a){1,2}c')  ;
--#
-- source: t/regular_expressions_func.test:855
select regexp_like('cd. (A. Tw)','\\((\\w\\. \\w+)\\)')  ;
--#
-- source: t/regular_expressions_func.test:856
select regexp_like('aaaacccc','((?:aaaa|bbbb)cccc)?')  ;
--#
-- source: t/regular_expressions_func.test:857
select regexp_like('bbbbcccc','((?:aaaa|bbbb)cccc)?')  ;
--#
-- source: t/regular_expressions_func.test:858
select regexp_like('a','(a)?(a)+')  ;
--#
-- source: t/regular_expressions_func.test:859
select regexp_like('ab','(ab)?(ab)+')  ;
--#
-- source: t/regular_expressions_func.test:860
select regexp_like('abc','(abc)?(abc)+')  ;
--#
-- source: t/regular_expressions_func.test:861
select regexp_like('a\nb\n','(?m)b\\s^')  ;
--#
-- source: t/regular_expressions_func.test:862
select regexp_like('a','\\ba')  ;
--#
-- source: t/regular_expressions_func.test:865
select regexp_like('ab','^(a(??{"(?!)"})|(a)(?{1}))b')  ;
--#
-- source: t/regular_expressions_func.test:866
select regexp_like('AbCd','ab(?i)cd')  ;
--#
-- source: t/regular_expressions_func.test:867
select regexp_like('abCd','ab(?i)cd')  ;
--#
-- source: t/regular_expressions_func.test:870
select regexp_like('CD','(A|B)*(?(1)(CD)|(CD))')  ;
--#
-- source: t/regular_expressions_func.test:873
select regexp_like('ABCD','(A|B)*(?(1)(CD)|(CD))')  ;
--#
-- source: t/regular_expressions_func.test:876
select regexp_like('CD','(A|B)*?(?(1)(CD)|(CD))')  ;
--#
-- source: t/regular_expressions_func.test:879
select regexp_like('ABCD','(A|B)*?(?(1)(CD)|(CD))')  ;
--#
-- source: t/regular_expressions_func.test:880
select regexp_like('Oo','(?i)^(o)(?!.*\\1)')  ;
--#
-- source: t/regular_expressions_func.test:881
select regexp_like('abc12bc','(.*)\\d+\\1')  ;
--#
-- source: t/regular_expressions_func.test:882
select regexp_like('foo\n bar','(?m:(foo\\s*$))')  ;
--#
-- source: t/regular_expressions_func.test:883
select regexp_like('abcd','(.*)c')  ;
--#
-- source: t/regular_expressions_func.test:884
select regexp_like('abcd','(.*)(?=c)')  ;
--#
-- source: t/regular_expressions_func.test:885
select regexp_like('abcd','(.*)(?=c)c')  ;
--#
-- source: t/regular_expressions_func.test:886
select regexp_like('abcd','(.*)(?=b|c)')  ;
--#
-- source: t/regular_expressions_func.test:887
select regexp_like('abcd','(.*)(?=b|c)c')  ;
--#
-- source: t/regular_expressions_func.test:888
select regexp_like('abcd','(.*)(?=c|b)')  ;
--#
-- source: t/regular_expressions_func.test:889
select regexp_like('abcd','(.*)(?=c|b)c')  ;
--#
-- source: t/regular_expressions_func.test:890
select regexp_like('abcd','(.*)(?=[bc])')  ;
--#
-- source: t/regular_expressions_func.test:891
select regexp_like('abcd','(.*)(?=[bc])c')  ;
--#
-- source: t/regular_expressions_func.test:892
select regexp_like('abcd','(.*)(?<=b)')  ;
--#
-- source: t/regular_expressions_func.test:893
select regexp_like('abcd','(.*)(?<=b)c')  ;
--#
-- source: t/regular_expressions_func.test:894
select regexp_like('abcd','(.*)(?<=b|c)')  ;
--#
-- source: t/regular_expressions_func.test:895
select regexp_like('abcd','(.*)(?<=b|c)c')  ;
--#
-- source: t/regular_expressions_func.test:896
select regexp_like('abcd','(.*)(?<=c|b)')  ;
--#
-- source: t/regular_expressions_func.test:897
select regexp_like('abcd','(.*)(?<=c|b)c')  ;
--#
-- source: t/regular_expressions_func.test:898
select regexp_like('abcd','(.*)(?<=[bc])')  ;
--#
-- source: t/regular_expressions_func.test:899
select regexp_like('abcd','(.*)(?<=[bc])c')  ;
--#
-- source: t/regular_expressions_func.test:900
select regexp_like('abcd','(.*?)c')  ;
--#
-- source: t/regular_expressions_func.test:901
select regexp_like('abcd','(.*?)(?=c)')  ;
--#
-- source: t/regular_expressions_func.test:902
select regexp_like('abcd','(.*?)(?=c)c')  ;
--#
-- source: t/regular_expressions_func.test:903
select regexp_like('abcd','(.*?)(?=b|c)')  ;
--#
-- source: t/regular_expressions_func.test:904
select regexp_like('abcd','(.*?)(?=b|c)c')  ;
--#
-- source: t/regular_expressions_func.test:905
select regexp_like('abcd','(.*?)(?=c|b)')  ;
--#
-- source: t/regular_expressions_func.test:906
select regexp_like('abcd','(.*?)(?=c|b)c')  ;
--#
-- source: t/regular_expressions_func.test:907
select regexp_like('abcd','(.*?)(?=[bc])')  ;
--#
-- source: t/regular_expressions_func.test:908
select regexp_like('abcd','(.*?)(?=[bc])c')  ;
--#
-- source: t/regular_expressions_func.test:909
select regexp_like('abcd','(.*?)(?<=b)')  ;
--#
-- source: t/regular_expressions_func.test:910
select regexp_like('abcd','(.*?)(?<=b)c')  ;
--#
-- source: t/regular_expressions_func.test:911
select regexp_like('abcd','(.*?)(?<=b|c)')  ;
--#
-- source: t/regular_expressions_func.test:912
select regexp_like('abcd','(.*?)(?<=b|c)c')  ;
--#
-- source: t/regular_expressions_func.test:913
select regexp_like('abcd','(.*?)(?<=c|b)')  ;
--#
-- source: t/regular_expressions_func.test:914
select regexp_like('abcd','(.*?)(?<=c|b)c')  ;
--#
-- source: t/regular_expressions_func.test:915
select regexp_like('abcd','(.*?)(?<=[bc])')  ;
--#
-- source: t/regular_expressions_func.test:916
select regexp_like('abcd','(.*?)(?<=[bc])c')  ;
--#
-- source: t/regular_expressions_func.test:917
select regexp_like('2','2(]*)?$\\1')  ;
--#
-- source: t/regular_expressions_func.test:920
select regexp_like('x','(??{})')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:7
select regexp_like('bbbbXcXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.X(.+)+X')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:9
select regexp_like('bbbbXcXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.X(.+)+XX')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:11
select regexp_like('bbbbXXcXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.XX(.+)+X')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:13
select regexp_like('bbbbXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.X(.+)+X')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:15
select regexp_like('bbbbXXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.X(.+)+XX')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:17
select regexp_like('bbbbXXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.XX(.+)+X')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:19
select regexp_like('bbbbXcXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.X(.+)+[X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:21
select regexp_like('bbbbXcXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.X(.+)+[X][X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:23
select regexp_like('bbbbXXcXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.XX(.+)+[X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:25
select regexp_like('bbbbXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.X(.+)+[X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:27
select regexp_like('bbbbXXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.X(.+)+[X][X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:29
select regexp_like('bbbbXXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.XX(.+)+[X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:31
select regexp_like('bbbbXcXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.[X](.+)+[X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:33
select regexp_like('bbbbXcXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.[X](.+)+[X][X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:35
select regexp_like('bbbbXXcXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.[X][X](.+)+[X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:37
select regexp_like('bbbbXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.[X](.+)+[X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:39
select regexp_like('bbbbXXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.[X](.+)+[X][X]')  ;
--#
-- source: t/regular_expressions_func_icu_54.test:41
select regexp_like('bbbbXXXaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','.[X][X](.+)+[X]')  ;
--#
-- source: t/regular_expressions_utf-8.test:7
CREATE TABLE t1 (
  subject char(10),
  pattern char(10)
);
--#
-- source: t/regular_expressions_utf-8.test:17
SELECT regexp_instr( 'abc', 'a' );
--#
-- source: t/regular_expressions_utf-8.test:18
SELECT regexp_instr( 'abc', 'b' );
--#
-- source: t/regular_expressions_utf-8.test:19
SELECT regexp_instr( 'abc', 'c' );
--#
-- source: t/regular_expressions_utf-8.test:20
SELECT regexp_instr( 'abc', 'd' );
--#
-- source: t/regular_expressions_utf-8.test:21
SELECT regexp_instr( NULL, 'a' );
--#
-- source: t/regular_expressions_utf-8.test:22
SELECT regexp_instr( 'a', NULL );
--#
-- source: t/regular_expressions_utf-8.test:23
SELECT regexp_instr( NULL, NULL );
--#
-- source: t/regular_expressions_utf-8.test:29
SELECT hex( concat(regexp_instr( 'a', 'a' )) );
--#
-- source: t/regular_expressions_utf-8.test:33
SELECT regexp_instr( 1, 'a' );
--#
-- source: t/regular_expressions_utf-8.test:34
SELECT regexp_instr( 1.1, 'a' );
--#
-- source: t/regular_expressions_utf-8.test:35
SELECT regexp_instr( 'a', 1 );
--#
-- source: t/regular_expressions_utf-8.test:36
SELECT regexp_instr( 'a', 1.1 );
--#
-- source: t/regular_expressions_utf-8.test:38
SELECT regexp_instr( subject, pattern ) FROM t1;
--#
-- source: t/regular_expressions_utf-8.test:41
SELECT regexp_instr( 'a', '[[:invalid_bracket_expression:]]' );
--#
-- source: t/regular_expressions_utf-8.test:45
SELECT regexp_instr( 'abcabcabc', 'a+', 1 );
--#
-- source: t/regular_expressions_utf-8.test:46
SELECT regexp_instr( 'abcabcabc', 'a+', 2 );
--#
-- source: t/regular_expressions_utf-8.test:47
SELECT regexp_instr( 'abcabcabc', 'b+', 1 );
--#
-- source: t/regular_expressions_utf-8.test:48
SELECT regexp_instr( 'abcabcabc', 'b+', 2 );
--#
-- source: t/regular_expressions_utf-8.test:49
SELECT regexp_instr( 'abcabcabc', 'b+', 3 );
--#
-- source: t/regular_expressions_utf-8.test:52
SELECT regexp_instr( 'a', 'a+', 3 );
--#
-- source: t/regular_expressions_utf-8.test:56
SELECT regexp_instr( 'abcabcabc', 'a+', 1, 2 );
--#
-- source: t/regular_expressions_utf-8.test:57
SELECT regexp_instr( 'abcabcabc', 'a+', 1, 3 );
--#
-- source: t/regular_expressions_utf-8.test:58
SELECT regexp_instr( 'abcabcabc', 'a+', 1, 4 );
--#
-- source: t/regular_expressions_utf-8.test:59
SELECT regexp_instr( 'abcabcabc', 'a+', 4, 2 );
--#
-- source: t/regular_expressions_utf-8.test:64
SELECT regexp_instr( 'a', 'a+', 1, 1, 2 );
--#
-- source: t/regular_expressions_utf-8.test:66
SELECT regexp_instr( 'a', 'a+', 1, 1, -1 );
--#
-- source: t/regular_expressions_utf-8.test:67
SELECT regexp_instr( 'a', 'a+', 1, 1, NULL );
--#
-- source: t/regular_expressions_utf-8.test:68
SELECT regexp_instr( 'abcabcabc', 'a+', 1, 1, 0 );
--#
-- source: t/regular_expressions_utf-8.test:69
SELECT regexp_instr( 'abcabcabc', 'a+', 1, 1, 1 );
--#
-- source: t/regular_expressions_utf-8.test:70
SELECT regexp_instr( 'aaabcabcabc', 'a+', 1, 1, 1 );
--#
-- source: t/regular_expressions_utf-8.test:74
SELECT regexp_instr( 'aaabcabcabc', 'A+', 1, 1, 1, 'c' );
--#
-- source: t/regular_expressions_utf-8.test:75
SELECT regexp_instr( 'aaabcabcabc', 'A+', 1, 1, 1, 'i' );
--#
-- source: t/regular_expressions_utf-8.test:76
SELECT regexp_instr( 'aaabcabcabc', 'A+', 1, 1, 1, 'ci' );
--#
-- source: t/regular_expressions_utf-8.test:77
SELECT regexp_instr( 'aaabcabcabc', 'A+', 1, 1, 1, 'cic' );
--#
-- source: t/regular_expressions_utf-8.test:80
SELECT regexp_instr( 'a', 'a+', 1, 1, 1, 'x' );
--#
-- source: t/regular_expressions_utf-8.test:81
SELECT regexp_instr( 'a', 'a+', 1, 1, 1, NULL );
--#
-- source: t/regular_expressions_utf-8.test:89
SELECT regexp_like( 'abc', 'a' );
--#
-- source: t/regular_expressions_utf-8.test:90
SELECT regexp_like( 'abc', 'b' );
--#
-- source: t/regular_expressions_utf-8.test:91
SELECT regexp_like( 'abc', 'c' );
--#
-- source: t/regular_expressions_utf-8.test:92
SELECT regexp_like( 'abc', 'd' );
--#
-- source: t/regular_expressions_utf-8.test:93
SELECT regexp_like( 'a', 'a.*' );
--#
-- source: t/regular_expressions_utf-8.test:94
SELECT regexp_like( 'ab', 'a.*' );
--#
-- source: t/regular_expressions_utf-8.test:95
SELECT regexp_like( NULL, 'a' );
--#
-- source: t/regular_expressions_utf-8.test:96
SELECT regexp_like( 'a', NULL );
--#
-- source: t/regular_expressions_utf-8.test:97
SELECT regexp_like( NULL, NULL );
--#
-- source: t/regular_expressions_utf-8.test:103
SELECT hex( concat(regexp_like( 'a', 'a' )) );
--#
-- source: t/regular_expressions_utf-8.test:107
SELECT regexp_like( 'abc', 'A', 'i' );
--#
-- source: t/regular_expressions_utf-8.test:108
SELECT regexp_like( 'abc', 'A', 'c' );
--#
-- source: t/regular_expressions_utf-8.test:111
SELECT regexp_like( 'a', 'a+', 'x' );
--#
-- source: t/regular_expressions_utf-8.test:113
SELECT regexp_like( 'a', 'a+', 'cmnux' );
--#
-- source: t/regular_expressions_utf-8.test:114
SELECT regexp_like( 'a', 'a+', NULL );
--#
-- source: t/regular_expressions_utf-8.test:117
SELECT regexp_like( 1, 'a' );
--#
-- source: t/regular_expressions_utf-8.test:118
SELECT regexp_like( 1.1, 'a' );
--#
-- source: t/regular_expressions_utf-8.test:119
SELECT regexp_like( 'a', 1 );
--#
-- source: t/regular_expressions_utf-8.test:120
SELECT regexp_like( 'a', 1.1 );
--#
-- source: t/regular_expressions_utf-8.test:123
SELECT regexp_like('a', '[[:invalid_bracket_expression:]]');
--#
-- source: t/regular_expressions_utf-8.test:131
SELECT regexp_replace( 'aaa', 'a', 'X' );
--#
-- source: t/regular_expressions_utf-8.test:132
SELECT regexp_replace( 'abc', 'b', 'X' );
--#
-- source: t/regular_expressions_utf-8.test:133
SELECT regexp_replace( NULL, 'a', 'X' );
--#
-- source: t/regular_expressions_utf-8.test:134
SELECT regexp_replace( 'aaa', NULL, 'X' );
--#
-- source: t/regular_expressions_utf-8.test:135
SELECT regexp_replace( 'aaa', 'a', NULL );
--#
-- source: t/regular_expressions_utf-8.test:140
SELECT concat( regexp_replace( 'aaa', 'a', 'X' ), 'x' );
--#
-- source: t/regular_expressions_utf-8.test:144
SELECT regexp_replace( 'aaa', 'a', 'X', 0 );
--#
-- source: t/regular_expressions_utf-8.test:145
SELECT regexp_replace( 'aaa', 'a', 'X', 1 );
--#
-- source: t/regular_expressions_utf-8.test:148
SELECT regexp_replace( 'a', 'a+', 'b', 3 );
--#
-- source: t/regular_expressions_utf-8.test:152
SELECT regexp_replace( 'aaabbccbbddaa', 'b+', 'X', 0, 1 );
--#
-- source: t/regular_expressions_utf-8.test:153
SELECT regexp_replace( 'aaabbccbbddaa', 'b+', 'X', 1, 1 );
--#
-- source: t/regular_expressions_utf-8.test:154
SELECT regexp_replace( 'aaabbccbbddaa', 'b+', 'X', 1, 2 );
--#
-- source: t/regular_expressions_utf-8.test:155
SELECT regexp_replace( 'aaabbccbbddaa', '(b+)', '<$1>', 1, 2 );
--#
-- source: t/regular_expressions_utf-8.test:156
SELECT regexp_replace( 'aaabbccbbddaa', 'x+', 'x', 1, 0 );
--#
-- source: t/regular_expressions_utf-8.test:157
SELECT regexp_replace( 'aaabbccbbddaa', 'b+', 'x', 1, 0 );
--#
-- source: t/regular_expressions_utf-8.test:158
SELECT regexp_replace( 'aaab', 'b', 'x', 1, 2 );
--#
-- source: t/regular_expressions_utf-8.test:159
SELECT regexp_replace( 'aaabccc', 'b', 'x', 1, 2 );
--#
-- source: t/regular_expressions_utf-8.test:162
SELECT regexp_replace( 'abcbdb', 'b', 'X' );
--#
-- source: t/regular_expressions_utf-8.test:164
SELECT regexp_replace( 'abcbdb', 'b', 'X', 3 );
--#
-- source: t/regular_expressions_utf-8.test:165
SELECT regexp_replace( 'aaabcbdb', 'b', 'X', 1 );
--#
-- source: t/regular_expressions_utf-8.test:166
SELECT regexp_replace( 'aaabcbdb', 'b', 'X', 2 );
--#
-- source: t/regular_expressions_utf-8.test:167
SELECT regexp_replace( 'aaabcbdb', 'b', 'X', 3 );
--#
-- source: t/regular_expressions_utf-8.test:170
SELECT regexp_replace( 'a', '[[:invalid_bracket_expression:]]', '$1' );
--#
-- source: t/regular_expressions_utf-8.test:175
SELECT regexp_replace( 'aaa', 'a', 'X', 2 );
--#
-- source: t/regular_expressions_utf-8.test:176
SELECT regexp_replace( 'aaa', 'a', 'XX', 2 );
--#
-- source: t/regular_expressions_utf-8.test:184
SELECT regexp_substr( 'a' );
--#
-- source: t/regular_expressions_utf-8.test:187
SELECT regexp_substr( 'a', 'b', 'c', 'd', 'e', 'f' );
--#
-- source: t/regular_expressions_utf-8.test:190
SELECT regexp_substr( 'ab ac ad', '.d' );
--#
-- source: t/regular_expressions_utf-8.test:191
SELECT regexp_substr( 'ab ac ad', '.D' );
--#
-- source: t/regular_expressions_utf-8.test:196
SELECT concat( regexp_substr( 'aaa', 'a+' ), 'x' );
--#
-- source: t/regular_expressions_utf-8.test:200
SELECT regexp_substr( 'ab ac ad', 'a.', 0 );
--#
-- source: t/regular_expressions_utf-8.test:201
SELECT regexp_substr( 'ab ac ad', 'A.', 3 );
--#
-- source: t/regular_expressions_utf-8.test:202
SELECT regexp_substr( 'ab ac ad', 'A.', 3, 1 );
--#
-- source: t/regular_expressions_utf-8.test:203
SELECT regexp_substr( 'ab ac ad', 'A.', 3, 2 );
--#
-- source: t/regular_expressions_utf-8.test:204
SELECT regexp_substr( 'ab ac ad', 'A.', 3, 3 );
--#
-- source: t/regular_expressions_utf-8.test:205
SELECT regexp_substr( 'ab ac ad', 'A.', 3, 3 ) IS NULL;
--#
-- source: t/regular_expressions_utf-8.test:208
SELECT regexp_substr( 'ab ac ad', 'A.', 1, 1, 'c' );
--#
-- source: t/regular_expressions_utf-8.test:209
SELECT regexp_substr( 'ab\nac\nad', 'A.', 1, 1, 'i' );
--#
-- source: t/regular_expressions_utf-8.test:210
SELECT regexp_substr( 'ab\nac\nad', 'A.', 1, 1, 'im' );
--#
-- source: t/regular_expressions_utf-8.test:213
SELECT regexp_substr('a', '[[:invalid_bracket_expression:]]');
--#
-- source: t/regular_expressions_utf-8.test:216
CREATE TABLE t2 ( g GEOMETRY NOT NULL );
--#
-- source: t/regular_expressions_utf-8.test:217
INSERT INTO t2 VALUES ( POINT(1,2) );
--#
-- source: t/regular_expressions_utf-8.test:218
SELECT concat( regexp_like(g, g), 'x' ) FROM t2;
--#
-- source: t/regular_expressions_utf-8.test:234
SELECT regexp_instr( '', '((((((((){80}){}){11}){11}){11}){80}){11}){4}' );
--#
-- source: t/regular_expressions_utf-8.test:246
SELECT regexp_instr( '', '(((((((){120}){11}){11}){11}){80}){11}){4}' );
--#
-- source: t/regular_expressions_utf-8.test:251
SELECT regexp_instr( '', '((((((){11}){11}){11}){160}){11}){160}' );
--#
-- source: t/regular_expressions_utf-8.test:254
SELECT regexp_instr( '', '(((((){150}){11}){160}){11}){160}' );
--#
-- source: t/regular_expressions_utf-8.test:257
SELECT regexp_instr( '', '((((){255}){255}){255}){255}' );
--#
-- source: t/regular_expressions_utf-8.test:264
SELECT regexp_instr( 'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAC', '(A+)+B' );
--#
-- source: t/regular_expressions_utf-8.test:316
CREATE TABLE t1( a INT, subject CHAR(10) );
--#
-- source: t/regular_expressions_utf-8.test:317
CREATE TABLE t2( pattern CHAR(10) );
--#
-- source: t/regular_expressions_utf-8.test:319
insert into t1 values (0, 'apa');
--#
-- source: t/regular_expressions_utf-8.test:320
insert into t2 values ('apa');
--#
-- source: t/regular_expressions_utf-8_icu_58.test:6
SELECT regexp_like( 'abc\n123\n456\nxyz\n', '(?m)^\\d+\\R\\d+$' );
--#
-- source: t/regular_expressions_utf-8_icu_58.test:8
SELECT regexp_like( 'a\nb', '(*CR)a.b' );
--#
-- source: t/regular_expressions_utf-8_icu_58.test:9
SELECT regexp_like( 'a\nb', 'a\\vb' );
--#
-- source: t/regular_expressions_utf-8_icu_59.test:14
SELECT regexp_like('', "(((((((){120}){11}){11}){11}){80}){11}){4}" );
--#
-- source: t/regular_expressions_utf-8_icu_67.test:31
SELECT "hello hello" regexp '\\X' as yesno;
--#
-- source: t/removed_features.test:41
CREATE TABLE testdb.t4 (
    a VARCHAR (200),
    b VARCHAR (10),
    c VARCHAR (100),
    KEY (a),
    KEY (b(5))
) PARTITION BY KEY(c) PARTITIONS 10;
--#
-- source: t/removed_features.test:52
CREATE TABLE testdb.t5 (
    a VARCHAR (10000),
    b VARCHAR (25),
    c VARCHAR (10),
    PRIMARY KEY (a(10),b,c(2))
);
--#
-- source: t/removed_features.test:73
CREATE TABLE testdb.t7 (
    a VARCHAR (200),
    b VARCHAR (10),
    c VARCHAR (100),
    KEY (a),
    KEY (b(5))
) PARTITION BY KEY(B) PARTITIONS 2;
--#
-- source: t/removed_features.test:83
CREATE TABLE testdb.t8 (
    A VARCHAR (200),
    B VARCHAR (10),
    C VARCHAR (100),
    KEY (A),
    KEY (B(5))
) PARTITION BY KEY(b) PARTITIONS 2;
--#
-- source: t/removed_features.test:93
CREATE TABLE testdb.m1 (
    firstname VARCHAR (25) NOT NULL,
    lastname VARCHAR (25) NOT NULL,
    username VARCHAR (16) NOT NULL,
    email VARCHAR (35),
    joined DATE NOT NULL
) PARTITION BY KEY(joined) PARTITIONS 6;
--#
-- source: t/rename.test:9
drop table if exists t0,t1,t2,t3,t4;
--#
-- source: t/rename.test:11
drop table if exists t0,t5,t6,t7,t8,t9,t1_1,t1_2,t9_1,t9_2;
--#
-- source: t/rename.test:14
create table t0 SELECT 1,"table 1";
--#
-- source: t/rename.test:15
create table t2 SELECT 2,"table 2";
--#
-- source: t/rename.test:16
create table t3 SELECT 3,"table 3";
--#
-- source: t/rename.test:73
drop table t2, t4;
--#
-- source: t/rename.test:91
alter table v1 rename to v2;
--#
-- source: t/rename.test:104
create table t1(f1 int) engine=innodb;
--#
-- source: t/rename.test:128
CREATE TABLE t2 (j INT);
--#
-- source: t/rename.test:153
CREATE TABLE t1 (fk INT, FOREIGN KEY(fk) REFERENCES t3(pk));
--#
-- source: t/rename.test:155
CREATE TABLE t0 (pk INT PRIMARY KEY);
--#
-- source: t/rename.test:207
INSERT INTO t5 values (1);
--#
-- source: t/rename.test:275
CREATE TABLE t6(k INT);
--#
-- source: t/rename.test:315
CREATE TABLE t2 (j INT) ENGINE=InnoDB;
--#
-- source: t/rename.test:316
CREATE TABLE t3 (k INT) ENGINE=InnoDB;
--#
-- source: t/rename.test:317
CREATE TABLE t4 (l INT) ENGINE=InnoDB;
--#
-- source: t/rename.test:382
INSERT INTO v3 VALUES (1);
--#
-- source: t/rename.test:390
SELECT * FROM v3;
--#
-- source: t/rename.test:414
SELECT * FROM v0;
--#
-- source: t/rename.test:429
CREATE TABLE t3 (fk INT);
--#
-- source: t/rename.test:430
CREATE TABLE t4 (pk INT NOT NULL, UNIQUE(pk));
--#
-- source: t/rename.test:450
SELECT unique_constraint_name FROM information_schema.referential_constraints WHERE table_name = 't3';
--#
-- source: t/rename.test:460
CREATE TABLE t1 (pk INT NOT NULL, UNIQUE(pk));
--#
-- source: t/rename_debug_myisam.test:32
CREATE TABLE t0 (m INT) ENGINE=MyISAM;
--#
-- source: t/rename_debug_myisam.test:49
SELECT * FROM t00;
--#
-- source: t/rename_debug_myisam.test:53
SELECT * FROM t01;
--#
-- source: t/rename_debug_myisam.test:93
CREATE TABLE t0 (l INT) ENGINE=MyISAM;
--#
-- source: t/rename_debug_myisam.test:105
SELECT * FROM mysqltest.t0;
--#
-- source: t/rename_myisam.test:107
INSERT INTO mysqltest.t1 VALUES (1);
--#
-- source: t/rename_myisam.test:127
DROP TABLE mysqltest.t1;
--#
-- source: t/rename_myisam.test:135
CREATE TABLE t4 (l INT) ENGINE=MyISAM;
--#
-- source: t/rename_roles.test:30
CREATE TABLE db1.t1 (c1 INT);
--#
-- source: t/rename_roles.test:44
SELECT * FROM mysql.default_roles ORDER BY default_role_user;
--#
-- source: t/rename_roles.test:47
SELECT CURRENT_ROLE();
--#
-- source: t/rename_roles.test:50
SELECT * FROM db1.t1;
--#
-- source: t/rename_roles.test:53
SELECT CURRENT_USER(), CURRENT_ROLE();
--#
-- source: t/rename_roles.test:113
SELECT current_role();
--#
-- source: t/rename_sync.test:33
SELECT ID FROM INFORMATION_SCHEMA.PROCESSLIST WHERE INFO LIKE "RENAME TABLE%" INTO @thread_id;
--#
-- source: t/renamedb.test:37
rename database testdb1 to testdb2;
--#
-- source: t/repair.test:21
create table t1 SELECT 1,"table 1";
--#
-- source: t/repair.test:30
create table t1(id int PRIMARY KEY, st varchar(10), KEY st_key(st));
--#
-- source: t/repair.test:31
insert into t1 values(1, "One");
--#
-- source: t/repair.test:44
create table t1 engine=myisam SELECT 1,"table 1";
--#
-- source: t/repair.test:123
DROP TABLE IF EXISTS tt1;
--#
-- source: t/repair.test:125
CREATE TEMPORARY TABLE tt1 (c1 INT);
--#
-- source: t/replace.test:9
CREATE TABLE t1 (
  gesuchnr int(11) DEFAULT '0' NOT NULL,
  benutzer_id int(11) DEFAULT '0' NOT NULL,
  PRIMARY KEY (gesuchnr,benutzer_id)
);
--#
-- source: t/replace.test:15
replace into t1 (gesuchnr,benutzer_id) values (2,1);
--#
-- source: t/replace.test:16
replace into t1 (gesuchnr,benutzer_id) values (1,1);
--#
-- source: t/replace.test:26
create table t1 (a tinyint not null auto_increment primary key, b char(20) default "default_value");
--#
-- source: t/replace.test:27
insert into t1 values (126,"first"),(63, "middle"),(0,"last");
--#
-- source: t/replace.test:29
insert into t1 values (0,"error");
--#
-- source: t/replace.test:31
replace into t1 values (0,"error");
--#
-- source: t/replace.test:32
replace into t1 values (126,"first updated");
--#
-- source: t/replace.test:45
REPLACE INTO v1 (f1) VALUES (1);
--#
-- source: t/reset_connection.test:32
CREATE TEMPORARY TABLE temp1(a int);
--#
-- source: t/reset_connection.test:33
INSERT INTO temp1 VALUES (1),(2),(3),(4);
--#
-- source: t/reset_connection.test:34
SELECT * FROM temp1 ORDER BY 1;
--#
-- source: t/reset_connection.test:98
CREATE TABLE newt( a int );
--#
-- source: t/reset_connection.test:99
INSERT INTO newt VALUES (1),(2);
--#
-- source: t/reset_connection.test:100
SELECT * FROM newt ORDER BY 1;
--#
-- source: t/reset_connection.test:101
DELETE FROM newt;
--#
-- source: t/reset_connection.test:102
DROP TABLE newt;
--#
-- source: t/reset_connection.test:130
CREATE TABLE t2(a int not null auto_increment, key(a));
--#
-- source: t/reset_connection.test:138
INSERT INTO t2 VALUES (NULL), (NULL);
--#
-- source: t/reset_connection.test:194
CREATE TABLE T(a DOUBLE);
--#
-- source: t/reset_connection.test:197
INSERT INTO T VALUES(rand());
--#
-- source: t/reset_connection.test:203
SELECT IF(a=rand(),'1','0') FROM T;
--#
-- source: t/reset_connection.test:221
SELECT 2;
--#
-- source: t/reset_connection.test:239
SELECT @@session.wait_timeout - @@global.wait_timeout;
--#
-- source: t/reset_persisted_variables.test:24
select * from performance_schema.persisted_variables ORDER BY 1;
--#
-- source: t/reset_persisted_variables.test:89
SELECT count(*) FROM performance_schema.persisted_variables
  WHERE variable_name = 'max_connections';
--#
-- source: t/resource_group_unsupported.test:22
SELECT * FROM INFORMATION_SCHEMA.RESOURCE_GROUPS;
--#
-- source: t/revoke_if_exists.test:11
CREATE TABLE wl14690.t(i int, j int);
--#
-- source: t/revoke_if_exists.test:21
SELECT COUNT(*) FROM mysql.user where user = 'unknown_user';
--#
-- source: t/rewrite_general_log.test:34
CREATE TABLE     t1(f1 INT, f2 INT, f3 INT, f4 INT);
--#
-- source: t/rewrite_general_log.test:97
CREATE TABLE test_log (argument TEXT);
--#
-- source: t/rewrite_general_log.test:100
INTO TABLE test_log FIELDS TERMINATED BY '\n' LINES TERMINATED BY '\n';
--#
-- source: t/rewrite_general_log.test:105
SELECT argument FROM test_log WHERE argument LIKE CONCAT('%azun','dris%');
--#
-- source: t/rewrite_general_log.test:108
SELECT argument FROM mysql.general_log WHERE argument LIKE CONCAT('%azun','dris%');
--#
-- source: t/rewrite_general_log.test:113
SELECT TRIM(LEADING '\t' FROM MID(argument,LOCATE('Query',argument)+5)) FROM
                test_log WHERE (argument LIKE '%BY %' OR argument LIKE '%AS %'
                OR argument LIKE '%PASSWORD %')
                AND argument NOT LIKE '%Prepare%';
--#
-- source: t/rewrite_general_log.test:118
SELECT argument FROM mysql.general_log WHERE (argument LIKE '%BY %' OR
                    argument LIKE '%AS %' OR argument LIKE '%PASSWORD %')
                    AND command_type NOT LIKE 'Prepare';
--#
-- source: t/rewrite_general_log.test:124
SELECT argument FROM mysql.general_log WHERE argument LIKE CONCAT('set ','character set %');
--#
-- source: t/rewrite_general_log.test:125
SELECT argument FROM mysql.general_log WHERE argument LIKE CONCAT('set ','names %');
--#
-- source: t/rewrite_general_log.test:126
SELECT argument FROM mysql.general_log WHERE argument LIKE 'GRANT %' AND command_type NOT LIKE 'Prepare';
--#
-- source: t/rewrite_general_log.test:130
SELECT COUNT(*)=1 OR COUNT(*)=2 FROM mysql.general_log WHERE argument LIKE 'CREATE USER%' AND argument LIKE CONCAT('%AS %');
--#
-- source: t/rewrite_general_log.test:136
EXPLAIN SELECT @a=5,@b:=10,@c:=20,@d:=40+5,(@e:=80)+5;
--#
-- source: t/rewrite_general_log.test:162
SELECT command_type, argument FROM mysql.general_log WHERE argument LIKE "DROP TABLE 18616826_does_not_exist";
--#
-- source: t/rewrite_general_log.test:204
SELECT count(*)=6 or count(*)=9 FROM mysql.general_log WHERE argument LIKE '%plaintext_test%' or argument like '%789%';
--#
-- source: t/rewrite_general_log.test:207
DROP TABLE test_log;
--#
-- source: t/rewrite_slow_log.test:84
CREATE TABLE test_log (sql_text TEXT);
--#
-- source: t/rewrite_slow_log.test:91
SELECT sql_text FROM test_log WHERE sql_text LIKE CONCAT('%azun','dris%');
--#
-- source: t/rewrite_slow_log.test:94
SELECT sql_text FROM mysql.slow_log WHERE sql_text LIKE CONCAT('%azun','dris%');
--#
-- source: t/rewrite_slow_log.test:98
SELECT count(*)=1 OR count(*)=2 FROM mysql.slow_log WHERE sql_text LIKE '%REPLACE%';
--#
-- source: t/rewrite_slow_log.test:101
SELECT count(*)=1 OR count(*)=2 FROM test_log WHERE sql_text LIKE 'CREATE USER %' AND sql_text LIKE '%<secret>%';
--#
-- source: t/rewrite_slow_log.test:102
SELECT sql_text FROM test_log WHERE sql_text LIKE 'CHANGE REPLICATION SOURCE TO SOURCE_BIND %';
--#
-- source: t/rewrite_slow_log.test:103
SELECT count(*) FROM test_log WHERE sql_text LIKE 'SET PASSWORD %' AND sql_text LIKE '%<secret>%';
--#
-- source: t/rewrite_slow_log.test:105
SELECT count(*)=1 OR count(*)=2 FROM mysql.slow_log WHERE sql_text LIKE 'CREATE USER %' AND sql_text LIKE '%<secret>%';
--#
-- source: t/roles-admin.test:20
CREATE TABLE db1.t1 (c1 INT, c2 INT, c3 INT);
--#
-- source: t/roles-admin.test:21
CREATE TABLE db1.t2 (c1 INT, c2 INT, c3 INT);
--#
-- source: t/roles-admin.test:22
CREATE TABLE db2.t1 (c1 INT, c2 INT, c3 INT);
--#
-- source: t/roles-admin.test:23
CREATE TABLE db2.t2 (c1 INT, c2 INT, c3 INT);
--#
-- source: t/roles-admin.test:41
INSERT INTO db1.t1 VALUES (1,2,3);
--#
-- source: t/roles-admin.test:42
INSERT INTO db1.t2 VALUES (1,2,3);
--#
-- source: t/roles-admin.test:43
INSERT INTO db2.t1 VALUES (1,2,3);
--#
-- source: t/roles-admin.test:46
SELECT * FROM db1.t2;
--#
-- source: t/roles-admin.test:47
SELECT * FROM db2.t1;
--#
-- source: t/roles-admin.test:63
INSERT INTO db2.t2 VALUES (1,2,3);
--#
-- source: t/roles-admin.test:65
SELECT * FROM db2.t2;
--#
-- source: t/roles-admin.test:86
SELECT ExtractValue(ROLES_GRAPHML(),'count(//node)') as num_nodes;
--#
-- source: t/roles-admin.test:87
SELECT ExtractValue(ROLES_GRAPHML(),'count(//edge)') as num_edges;
--#
-- source: t/roles-admin.test:162
SELECT user,host FROM mysql.user;
--#
-- source: t/roles-ddl.test:29
CREATE TABLE db2.test (c1 int);
--#
-- source: t/roles-ddl.test:37
CREATE TABLE db2.t1 (c1 INT);
--#
-- source: t/roles-ddl.test:38
DROP TABLE db2.t1;
--#
-- source: t/roles-ddl.test:40
INSERT INTO db2.t1 VALUES (1),(2),(3);
--#
-- source: t/roles-ddl.test:46
SELECT c1 FROM db2.t1;
--#
-- source: t/roles-ddl.test:48
UPDATE db2.t1 SET c1=1;
--#
-- source: t/roles-sp.test:7
CREATE TABLE db1.t1 (c1 int);
--#
-- source: t/roles-sp.test:8
CREATE TABLE db1.t2 (c1 int);
--#
-- source: t/roles-sp.test:9
CREATE TABLE db2.t1 (c1 int);
--#
-- source: t/roles-sp.test:10
CREATE TABLE db2.t2 (c1 int);
--#
-- source: t/roles-sp.test:13
CREATE PROCEDURE db1.sp1()
SQL SECURITY DEFINER
BEGIN
  SELECT * FROM db1.t1;
END//
CREATE PROCEDURE db2.sp1()
SQL SECURITY DEFINER
BEGIN
  SELECT * FROM db2.t1;
END//
CREATE PROCEDURE test.sp1()
SQL SECURITY DEFINER
BEGIN
  SELECT * FROM db1.t1;
END//
CREATE PROCEDURE db1.sp2()
SQL SECURITY DEFINER
BEGIN
  SELECT * FROM db1.t2;
END//
CREATE PROCEDURE db1.sp3()
SQL SECURITY INVOKER
BEGIN
  SELECT * FROM db1.t2;
END//
DELIMITER ;//


--echo ++ Test global level privileges
GRANT EXECUTE ON *.* TO r1;
SHOW GRANTS FOR u1@localhost USING r1;

connect(con1, localhost, u1, foo, test);
SET ROLE r1;
--echo ++ Positive test
CALL db1.sp1();

--echo ++ Negative test
--error ER_TABLEACCESS_DENIED_ERROR
CALL db1.sp3();

--echo ++ Test revoke
connection default;
REVOKE EXECUTE ON *.* FROM r1;
SHOW GRANTS FOR u1@localhost USING r1;
connection con1;
SET ROLE r1;
--error ER_PROCACCESS_DENIED_ERROR
CALL db1.sp1();

--echo ++ Test schema level privileges
connection default;
GRANT EXECUTE ON db1.* TO r1;
SHOW GRANTS FOR u1@localhost USING r1;
connection con1;

--echo ++ Positive test
CALL db1.sp1();
CALL db1.sp2();

--echo ++ Negative test
--error ER_PROCACCESS_DENIED_ERROR
CALL db2.sp1();
--error ER_TABLEACCESS_DENIED_ERROR
CALL db1.sp3();

connection default;
REVOKE EXECUTE ON db1.* FROM r1;

--echo ++ Test routine level privileges
GRANT EXECUTE ON PROCEDURE db1.sp1 TO r1;
connection con1;

--echo ++ Positive test
CALL db1.sp1();

--echo ++ Negative test
--error ER_PROCACCESS_DENIED_ERROR
CALL db1.sp2();
--error ER_PROCACCESS_DENIED_ERROR
CALL db2.sp1();
--error ER_PROCACCESS_DENIED_ERROR
CALL db1.sp3();

--echo ++ Test Security invoker model
connection default;
GRANT EXECUTE, SELECT ON db1.* TO r1;
connection con1;

--echo ++ Positive test
CALL db1.sp3();

connection default;
--echo 
--echo 
--echo 
CREATE SCHEMA world;
USE world;
CREATE PROCEDURE world.proc_empty() BEGIN END;
CREATE FUNCTION world.func_plusone(i int) RETURNS INT DETERMINISTIC RETURN i+1;
CREATE FUNCTION world.func_plustwo(i int) RETURNS INT DETERMINISTIC RETURN i+2;
CREATE ROLE r_worldrou;
GRANT EXECUTE ON PROCEDURE world.proc_empty TO r_worldrou;
GRANT EXECUTE ON FUNCTION world.func_plusone TO r_worldrou;
CREATE USER u_worldrou@localhost IDENTIFIED BY 'xxx' DEFAULT ROLE r_worldrou;
SHOW GRANTS FOR u_worldrou@localhost USING r_worldrou;

connect(con_world,localhost,u_worldrou,xxx,world);
SELECT CURRENT_ROLE();
CALL world.proc_empty();
SELECT world.func_plusone(1);
--error ER_PROCACCESS_DENIED_ERROR
SELECT world.func_plustwo(1);

connection default;
disconnect con_world;
DROP SCHEMA world;
DROP ROLE r_worldrou;
DROP USER u_worldrou@localhost;


--echo ++ Clean up
connection default;
DROP DATABASE db1;
DROP DATABASE db2;
DROP USER u1@localhost;
DROP ROLE r1;
DROP PROCEDURE test.sp1;
disconnect con1;
--#
-- source: t/roles-upgrade.test:10
DROP TABLE mysql.role_edges;
--#
-- source: t/roles-upgrade.test:11
DROP TABLE mysql.default_roles;
--#
-- source: t/roles-upgrade.test:55
CREATE TABLE test.t1(c1 int);
--#
-- source: t/roles-view.test:26
SELECT * FROM db2.v1;
--#
-- source: t/roles-view.test:27
SELECT * FROM v4;
--#
-- source: t/roles-view.test:92
SELECT * FROM v5;
--#
-- source: t/roles-view.test:105
SELECT * FROM db1.v5;
--#
-- source: t/roles-view.test:106
SELECT * FROM db1.v2;
--#
-- source: t/roles-view.test:110
SELECT * FROM db1.v4;
--#
-- source: t/roles-view.test:158
CREATE VIEW v3 AS SELECT * FROM t2;
--#
-- source: t/roles-view.test:159
CREATE VIEW v4 AS SELECT * FROM v3;
--#
-- source: t/roles-view.test:171
DROP VIEW v1, v2, v3, v4;
--#
-- source: t/roles.test:20
CREATE ROLE r1 IDENTIFIED BY 'test';
--#
-- source: t/roles.test:25
SELECT user,host, plugin,IF(account_locked = 'Y',"Account is locked","ERROR") FROM mysql.user u WHERE u.user NOT IN ('root', 'mysql.sys', 'mysql.session', 'mysql.infoschema');
--#
-- source: t/roles.test:37
SELECT count_alloc - count_free FROM performance_schema.memory_summary_global_by_event_name WHERE event_name LIKE '%acl_map_cache';
--#
-- source: t/roles.test:88
GRANT engineering ON *.*, SUPER ON *.* TO joan, sally;
--#
-- source: t/roles.test:217
CREATE TABLE t_external (c1 INT, c2 INT, c3 INT);
--#
-- source: t/roles.test:240
SELECT IF(USER='joe' AND HOST='localhost' and DEFAULT_ROLE_USER='wp_administrators', "ALL OK", "ERROR! WRONG DEFAULT ROLE!") AS Default_roles_check FROM mysql.default_roles;
--#
-- source: t/roles.test:278
SELECT user, host from mysql.user where user='role';
--#
-- source: t/roles.test:287
SELECT IF (COUNT(*) > 0, "ERROR! There shouldn't be any edges in the table", "ALL OK!") AS health_check FROM mysql.role_edges;
--#
-- source: t/roles.test:288
DROP TABLE t_external;
--#
-- source: t/roles.test:337
UPDATE t1 SET c1=1;
--#
-- source: t/roles.test:356
CREATE TABLE joes.t1 (c1 INT);
--#
-- source: t/roles.test:357
DROP TABLE joes.t1;
--#
-- source: t/roles.test:361
SELECT * FROM mysql.user;
--#
-- source: t/roles.test:375
CREATE TABLE db1.t1 (c1 int, c2 int);
--#
-- source: t/roles.test:381
INSERT INTO db1.t1 VALUES (1,2),(3,4);
--#
-- source: t/roles.test:382
INSERT INTO db1.t2 VALUES (1),(2),(3),(4);
--#
-- source: t/roles.test:393
UPDATE db1.t1 SET c1=1;
--#
-- source: t/roles.test:394
UPDATE db1.t1 SET c2=1;
--#
-- source: t/roles.test:405
CREATE PROCEDURE db1.sp1()
BEGIN
  SELECT * FROM db1.t1;
END//
CREATE PROCEDURE test.sp1()
BEGIN
  SELECT * FROM db1.t1;
END//
CREATE PROCEDURE db1.sp2()
SQL SECURITY DEFINER
BEGIN
  SELECT * FROM db1.t2;
END//
DELIMITER ;//
GRANT EXECUTE ON PROCEDURE db1.sp1 TO `db_admin`;
GRANT EXECUTE ON PROCEDURE db1.sp2 TO `db_admin`;
connection con2;
SHOW GRANTS FOR CURRENT_USER() USING `db_admin`;
CALL db1.sp1();
--error ER_PROCACCESS_DENIED_ERROR
CALL test.sp1();

connection default;
SHOW STATUS LIKE '%acl_cache%';
--echo ++ Set schema level execution privilege
GRANT EXECUTE ON test.* TO 'joe_schema_designer'@'localhost';
connection con2;
SET ROLE db_admin;
SELECT CURRENT_ROLE();
SHOW GRANTS FOR CURRENT_USER() USING db_admin;
CALL db1.sp1();
CALL test.sp1();
CALL db1.sp2();
SHOW STATUS LIKE '%acl_cache%';

connection con4;
SET ROLE db_admin;
connection con5;
SET ROLE db_admin;
SHOW STATUS LIKE '%acl_cache%';

--echo ++ Flushing and reloading privileges shouldn't break the server
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
FLUSH PRIVILEGES;
connection default;
FLUSH PRIVILEGES;

SELECT * FROM mysql.role_edges;
SELECT * FROM mysql.default_roles;

DROP DATABASE db1;
DROP PROCEDURE test.sp1;
SELECT user,host FROM mysql.user WHERE user NOT IN ('root', 'mysql.sys', 'mysql.session', 'mysql.infoschema');
DROP ROLE maintenance_admin;
DROP ROLE user_admin;
DROP ROLE security_admin;
DROP ROLE schema_admin;
DROP ROLE schema_designer;
DROP ROLE db_admin;
DROP ROLE replication_admin;
DROP ROLE backup_admin;
DROP ROLE process_admin;
DROP ROLE monitor_admin;
DROP USER `joe_schema_designer`@`localhost`;
disconnect con1;
disconnect con2;
disconnect con3;
disconnect con4;
disconnect con5;
SHOW STATUS LIKE '%acl_cache%';
SELECT count_alloc - count_free FROM performance_schema.memory_summary_global_by_event_name WHERE event_name LIKE '%acl_map_cache';
#
# Make sure we're using CURRENT_USER for host names

CREATE ROLE r1;
CREATE USER `u1`@`%` IDENTIFIED BY 'foo';
SHOW GRANTS FOR u1@`%`;
GRANT SELECT ON *.* TO r1;
GRANT r1 TO u1@`%`;
SHOW GRANTS FOR u1@`%` USING r1;
connect(con1, localhost, u1, foo, test);
SET ROLE r1;
connection default;
disconnect con1;
DROP USER `u1`@`%`;
DROP ROLE r1;

--echo 
--echo 
--echo 
CREATE USER hoho@localhost IDENTIFIED BY 'foo';
CREATE DATABASE haha;
CREATE ROLE rr;
GRANT rr TO hoho@localhost;
connect(con1, localhost, hoho, foo, test);
--echo ** Connecting as hoho@localhost
--error ER_DBACCESS_DENIED_ERROR
USE haha;
SET  ROLE rr;
--error ER_DBACCESS_DENIED_ERROR
USE haha;
connection default;
--echo ** continue as root
GRANT ALL ON haha.* TO hoho@localhost;
connection con1;
--echo ** continue as hoho@localhost
USE haha;
connection default;
--echo ** done
disconnect con1;
DROP USER hoho@localhost;
DROP ROLE rr;
DROP DATABASE haha;

--echo 
--echo 
--echo 
CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE ROLE r1;
CREATE ROLE r2;
CREATE ROLE r3;
CREATE ROLE r4;
CREATE ROLE r5;
CREATE ROLE r6;
CREATE ROLE r7;
CREATE ROLE r8;
CREATE ROLE r9;
CREATE ROLE r10;

GRANT r1,r2,r3,r4,r5,r6,r7,r8,r9,r10 TO u1@localhost;
GRANT SELECT ON *.* TO r1;
SELECT * FROM mysql.default_roles;
ALTER USER u1@localhost DEFAULT ROLE ALL;
SELECT * FROM mysql.default_roles ORDER BY default_role_user;
ALTER USER u1@localhost DEFAULT ROLE NONE;
SELECT * FROM mysql.default_roles ORDER BY default_role_user;
ALTER USER u1@localhost DEFAULT ROLE ALL;
connect(con1, localhost, u1, foo, test);
SELECT CURRENT_ROLE();
SET DEFAULT ROLE NONE TO 'u1'@'localhost';
connection default;
SELECT * FROM mysql.default_roles ORDER BY default_role_user;
connection con1;
SET DEFAULT ROLE ALL TO u1@localhost;
connection default;
SELECT * FROM mysql.default_roles ORDER BY default_role_user;
disconnect con1;
DROP USER u1@localhost;
DROP ROLE r1;
DROP ROLE r2;
DROP ROLE r3;
DROP ROLE r4;
DROP ROLE r5;
DROP ROLE r6;
DROP ROLE r7;
DROP ROLE r8;
DROP ROLE r9;
DROP ROLE r10;





SHOW PRIVILEGES;




CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE ROLE r1;
GRANT r1 TO u1@localhost;
GRANT USAGE ON *.* TO u1@localhost;
GRANT CREATE ROLE, DROP ROLE ON *.* TO r1;
GRANT SELECT ON test.* TO r1;
ALTER USER u1@localhost DEFAULT ROLE r1;
connect(con1, localhost, u1, foo, test);
CREATE ROLE r2;
DROP ROLE r2;
SET ROLE NONE;
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
CREATE ROLE r2;
connection default;
disconnect con1;
DROP ROLE r1;
DROP USER u1@localhost;




CREATE USER u1@localhost IDENTIFIED BY 'foo';
GRANT SELECT ON test.* TO u1@localhost;
CREATE USER r1;
--error ER_ROLE_NOT_GRANTED
ALTER USER u1@localhost DEFAULT ROLE r1;
GRANT r1 TO u1@localhost;
ALTER USER u1@localhost DEFAULT ROLE r1;
GRANT UPDATE ON *.* TO r1;
SELECT * FROM mysql.default_roles;
SHOW GRANTS FOR u1@localhost;

connect(con1, localhost, u1, foo, test);
--echo ++ Shows default r1.
SELECT CURRENT_ROLE();
--echo ++ charset should be utf8mb3
SELECT CHARSET(CURRENT_ROLE());
SET ROLE DEFAULT;
SELECT CURRENT_ROLE();
SET ROLE DEFAULT;
SELECT CURRENT_ROLE();
connection default;
REVOKE r1 FROM u1@localhost;
disconnect con1;
connect(con1, localhost, u1, foo, test);
--echo ++ Default role is r1 but this isn't granted.
SELECT CURRENT_ROLE();
--echo ++ Only global select on test.* should be active and none from r1
SHOW GRANTS;
connection default;
DROP USER u1@localhost, r1;
disconnect con1;
#
# A user shouldn't be denied access to a database for which he has


CREATE DATABASE other;
USE other;
CREATE TABLE t1(a int);
INSERT INTO t1 VALUES (7);
CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE USER r1;
GRANT SELECT ON other.t1 TO r1;
GRANT r1 TO u1@localhost;
ALTER USER u1@localhost DEFAULT ROLE r1;

GRANT SELECT ON test.* TO u1@localhost;

connect(con1, localhost, u1, foo, test);
--echo 
USE other;
SELECT * FROM other.t1;
connection default;
GRANT SELECT ON other.t1 TO u1@localhost;

connection con1;
use other;



--error ER_ROLE_NOT_GRANTED
SET ROLE `no such role`;
--error ER_ROLE_NOT_GRANTED
SET DEFAULT ROLE `rrrrr` TO u1@localhost;
connection default;
--error ER_ROLE_NOT_GRANTED
SET DEFAULT ROLE `rrrrr` TO u1@localhost;
connection con1;
SET ROLE DEFAULT;
--error ER_ROLE_NOT_GRANTED
ALTER USER u1@localhost DEFAULT ROLE `asdasd`;
connection default;
--error ER_ROLE_NOT_GRANTED
ALTER USER u1@localhost DEFAULT ROLE `asdasd`;
connection con1;
SET ROLE DEFAULT;
SET ROLE ALL;
SET ROLE NONE;

connection default;
disconnect con1;
DROP DATABASE other;
DROP USER u1@localhost;
DROP USER r1;



CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE ROLE r1;
REVOKE r1 from u1@localhost;
DROP ROLE r1;
DROP USER u1@localhost;



CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE USER r1, r11;
GRANT r1 TO r11;
GRANT r11 TO u1@localhost;
connect(con1, localhost, u1, foo, test);
--error ER_ROLE_NOT_GRANTED
SET ROLE r1;
SET ROLE r11;
connection default;
disconnect con1;
DROP USER u1@localhost, r1, r11;



CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE ROLE r1@vilhelmina;
--error ER_UNKNOWN_AUTHID
GRANT R1@Vilhelmina TO u1@localhost;
GRANT r1@Vilhelmina TO u1@localhost;
connect(con1, localhost, u1, foo, test);
SET ROLE r1@Vilhelmina;
--error ER_ROLE_NOT_GRANTED
SET ROLE R1@vilhelmina;
--error ER_ROLE_NOT_GRANTED
SET ROLE R1@Vilhelmina;
connection default;
disconnect con1;
DROP USER u1@localhost, r1@vilhelmina;



CREATE ROLE `u1234567890123456789012345678901`;
CREATE USER 'u1'@'localhost';
GRANT u1234567890123456789012345678901 TO u1@localhost;
GRANT SELECT, UPDATE ON *.* TO u1234567890123456789012345678901;
SHOW GRANTS FOR u1@localhost USING u1234567890123456789012345678901;
REVOKE u1234567890123456789012345678901 FROM u1@localhost;
DROP ROLE u1234567890123456789012345678901;
DROP USER u1@localhost;
--error ER_WRONG_STRING_LENGTH
CREATE ROLE `u12345678901234567890123456789012`;
CREATE ROLE `PUBLIC`,`EVENT_SCHEDULER`,`127.0.0.1`,`a b`;
DROP ROLE `PUBLIC`,`EVENT_SCHEDULER`,`127.0.0.1`,`a b`;
CREATE ROLE PUBLIC;
DROP ROLE PUBLIC;



CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE ROLE r1;
GRANT r1 TO u1@localhost;
CREATE ROLE r2;
connect(con1, localhost, u1, foo, test);
SHOW GRANTS;
--error ER_ROLE_NOT_GRANTED
ALTER USER u1@localhost DEFAULT ROLE r2;
ALTER USER u1@localhost DEFAULT ROLE r1;
connection default;
disconnect con1;
DROP USER u1@localhost;
DROP ROLE r1,r2;



CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE ROLE r1;
GRANT r1 TO u1@localhost;
CREATE ROLE r2;
GRANT r2 TO r1;
SELECT ExtractValue(ROLES_GRAPHML(),'//node[text()="`mysql.sys`@`localhost`"]');
SELECT ExtractValue(ROLES_GRAPHML(),'//node[text()="`mysql.session`@`localhost`"]');
SELECT ExtractValue(ROLES_GRAPHML(),'count(//node)') as num_nodes;
SELECT ExtractValue(ROLES_GRAPHML(),'count(//edge)') as num_edges;
connect(con1, localhost, u1, foo, test);
SELECT ExtractValue(ROLES_GRAPHML(),'//node[text()="`mysql.sys`@`localhost`"]');
SELECT ExtractValue(ROLES_GRAPHML(),'//node[text()="`mysql.session`@`localhost`"]');
SELECT ExtractValue(ROLES_GRAPHML(),'count(//node)') as num_nodes;
SELECT ExtractValue(ROLES_GRAPHML(),'count(//edge)') as num_edges;
connection default;
disconnect con1;
DROP USER u1@localhost;
DROP ROLE r1,r2;








CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE ROLE r1,r2;
GRANT r2 TO u1@localhost;
GRANT ALL ON test.* TO r2;
--error ER_ROLE_NOT_GRANTED
ALTER USER u1@localhost DEFAULT ROLE r1,r2;
SELECT * FROM mysql.default_roles;
connect(con1, localhost, u1, foo, test);
SELECT current_role();
SET ROLE DEFAULT;
disconnect con1;
connection default;
DROP ROLE r1,r2;
DROP USER u1@localhost;



DROP TABLE IF EXISTS test.t5;
CREATE ROLE r1, r2;
GRANT CREATE ON test.* to r1 WITH GRANT OPTION;
GRANT r1 TO r2;
ALTER USER r2 DEFAULT ROLE r1;
ALTER USER r2 ACCOUNT UNLOCK;
--connect (con_r1, localhost, r2,,)
--error ER_MUST_CHANGE_PASSWORD
SELECT CURRENT_ROLE();
SET PASSWORD='test';
SELECT CURRENT_ROLE();
CREATE TABLE test.t5(a int);
GRANT CREATE ON test.* to r2;

connection default;
DROP ROLE r1, r2;
DROP TABLE test.t5;

--echo 
DROP USER IF EXISTS baseuser, admin1, admin2, r1, r2;
CREATE USER baseuser IDENTIFIED WITH caching_sha2_password,
            admin1 IDENTIFIED WITH caching_sha2_password,
            admin2 IDENTIFIED WITH caching_sha2_password;
GRANT PROXY ON baseuser TO admin1;
GRANT PROXY ON baseuser TO admin2;

CREATE ROLE r1, r2;
GRANT SELECT ON mysql.db to r1;
GRANT SELECT ON mysql.user to r2;
GRANT SELECT ON test.* to r2;
GRANT r1, r2 TO baseuser;
ALTER USER baseuser default role r2;

connect(con_base,localhost, baseuser,,);
SELECT USER(), CURRENT_USER(), CURRENT_ROLE();
SET ROLE ALL;
SELECT CURRENT_USER();
DISCONNECT con_base;

connect(con_admin1,localhost, admin1,,);
SELECT USER(), CURRENT_USER(), CURRENT_ROLE();
SET ROLE ALL;
SELECT CURRENT_USER();
DISCONNECT con_admin1;

connect(con_admin2, localhost, admin2,,);
SELECT USER(), CURRENT_USER(), CURRENT_ROLE();
SET ROLE ALL;
SELECT CURRENT_USER();
DISCONNECT con_admin2;

CONNECTION default;
DROP USER baseuser, admin1, admin2, r1, r2;

--echo 
--echo 
--echo 
CREATE ROLE a,a@localhost,`b`,`b`@local,`c c`,`aaa`, `a`@`a`;
CREATE USER u1 IDENTIFIED BY 'foo' DEFAULT ROLE a,a@localhost,`b`,`b`@local,`c c`,`aaa`, `a`@`a`;
--replace_regex /AS '(.*)'/AS '<hash>'/
SHOW CREATE USER u1;
--error ER_CANNOT_USER
CREATE USER u1;
--echo 
--replace_regex /AS '(.*)'/AS '<hash>'/
SHOW CREATE USER u1;
--echo 
CREATE ROLE r1;
CREATE USER u2 DEFAULT ROLE r1 REQUIRE SSL ACCOUNT LOCK;
SHOW CREATE USER u2;
SELECT user,host FROM mysql.user;
SELECT * FROM mysql.default_roles;
DROP USER u1,u2;
DROP ROLE a,a@localhost,`b`,`b`@local,`c c`,`aaa`, `a`@`a`;
CREATE USER u1;
--echo 
GRANT r1 TO u1;
ALTER USER u1 DEFAULT ROLE r1;
SHOW CREATE USER u1;
SELECT * FROM mysql.default_roles;
DROP USER u1;
DROP ROLE r1;
SELECT * FROM mysql.default_roles;

--echo 
--echo 
--echo 
CREATE USER u1@localhost IDENTIFIED BY 'foo';
CREATE ROLE r1;
--error ER_ROLE_NOT_GRANTED
SET DEFAULT ROLE 'r1' TO u1@localhost;
--error ER_ROLE_NOT_GRANTED
ALTER USER u1@localhost DEFAULT ROLE 'r1';
GRANT r1 TO u1@localhost;
SET DEFAULT ROLE 'r1' TO u1@localhost;
ALTER USER u1@localhost DEFAULT ROLE 'r1';
DROP USER u1@localhost;
CREATE ROLE r2;
--echo 
--error ER_USER_DOES_NOT_EXIST
CREATE USER u1@localhost IDENTIFIED BY 'foo' DEFAULT ROLE 'rr1';
--echo 
CREATE USER u1@localhost IDENTIFIED BY 'foo' DEFAULT ROLE 'r2';
GRANT r1 TO u1@localhost;
--echo 
SELECT * FROM mysql.role_edges;
SELECT * FROM mysql.default_roles;
DROP ROLE r1,r2;
DROP USER u1@localhost;
CREATE USER foo@localhost IDENTIFIED BY 'foo';
CREATE ROLE r1;
GRANT r1 to foo@localhost;
SET DEFAULT ROLE ALL TO foo@localhost;
--echo 
SELECT count(*) as 'ONE' FROM mysql.default_roles;
DROP ROLE r1;
--echo 
SELECT count(*) as 'ZERO' FROM mysql.default_roles;
CREATE ROLE r1;
GRANT r1 TO foo@localhost;
SET DEFAULT ROLE ALL TO foo@localhost;
--echo 
SELECT count(*) as 'ONE' FROM mysql.default_roles;
DROP USER foo@localhost;
--echo 
SELECT count(*) as 'ZERO' FROM mysql.default_roles;
CREATE USER foo@localhost IDENTIFIED BY 'foo' DEFAULT ROLE r1;
--echo 
SELECT count(*) as 'ONE' FROM mysql.default_roles;
REVOKE r1 FROM foo@localhost;
--echo 
SELECT count(*) as 'ZERO' FROM mysql.default_roles;
GRANT CREATE USER ON *.* TO r1;
GRANT SELECT ON test.* TO r1;
GRANT r1 TO foo@localhost;
SET DEFAULT ROLE r1 TO foo@localhost;
connect(con_foo, localhost, foo, foo,test);
SELECT CURRENT_USER(),CURRENT_ROLE();
--echo 
CREATE USER 'ok' IDENTIFIED BY 'ok';
--echo 
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
CREATE USER 'fail' IDENTIFIED BY 'fail' DEFAULT ROLE 'r1';
connection default;
disconnect con_foo;
DROP USER foo@localhost,ok;
DROP ROLE r1;
CREATE USER foo@localhost;
CREATE ROLE r1;
GRANT r1 TO foo@localhost;
SET DEFAULT ROLE ALL TO foo@localhost;
--echo 
SELECT count(*) as 'ONE' FROM mysql.default_roles;
--echo 
SELECT * FROM mysql.role_edges;
DROP USER r1;
--echo 
SELECT count(*) as 'ZERO' FROM mysql.default_roles;
--echo 
SELECT * FROM mysql.role_edges;
DROP USER foo@localhost;
--#
-- source: t/roles2.test:25
UPDATE db1.t1 SET c1=2;
--#
-- source: t/roles2.test:114
SELECT c1 FROM db1.t2;
--#
-- source: t/roles2.test:116
SELECT c2 FROM db1.t1;
--#
-- source: t/roles2.test:120
SELECT c1 FROM db1.t1;
--#
-- source: t/roles2.test:153
CREATE TABLE db1.t3 (c1 INT, c2 INT, c3 INT);
--#
-- source: t/roles2.test:172
UPDATE db1.t2 SET c1=2;
--#
-- source: t/roles2.test:244
SELECT * FROM db1.t3;
--#
-- source: t/roles2.test:273
SELECT c1 FROM db1.t3;
--#
-- source: t/roles2.test:468
CREATE TABLE db2.t1 (c2 INT);
--#
-- source: t/roles2.test:469
CREATE TABLE dddddb1.t1 (c2 INT);
--#
-- source: t/roles2.test:470
CREATE TABLE db1aaaa.t1 (c2 INT);
--#
-- source: t/roles2.test:471
CREATE TABLE secdb1.t1 (c1 INT);
--#
-- source: t/roles2.test:472
CREATE TABLE secdb2.t1 (c2 INT);
--#
-- source: t/roles2.test:474
INSERT INTO db1.t1 VALUES (1),(2),(3);
--#
-- source: t/roles2.test:476
INSERT INTO dddddb1.t1 VALUES (1),(2),(3);
--#
-- source: t/roles2.test:477
INSERT INTO db1aaaa.t1 VALUES (1),(2),(3);
--#
-- source: t/roles2.test:496
SELECT * FROM db1aaaa.t1;
--#
-- source: t/roles2.test:498
SELECT * FROM dddddb1.t1;
--#
-- source: t/roles2.test:546
INSERT INTO dddddb1.t1 VALUES (1);
--#
-- source: t/roles2.test:550
INSERT INTO db2.t1 VALUES (1);
--#
-- source: t/roles_bugs.test:9
SELECT CHARSET(CURRENT_ROLE()) = @@character_set_system;
--#
-- source: t/roles_bugs.test:10
SELECT CHARSET(ROLES_GRAPHML()) = @@character_set_system;
--#
-- source: t/roles_bugs.test:13
CREATE TABLE t1 AS
  SELECT CURRENT_ROLE() AS CURRENT_ROLE, ROLES_GRAPHML() AS ROLES_GRAPHML;
--#
-- source: t/roles_bugs.test:62
CREATE table my_db.t1 (id int primary key);
--#
-- source: t/roles_bugs.test:74
CREATE DEFINER=foo@localhost PROCEDURE my_db.foo_proc()
BEGIN
INSERT into my_db.t1 values(2) on duplicate key UPDATE id = values(id) + 200;
END $$
DELIMITER ;$$



DELIMITER;
--#
-- source: t/roles_bugs.test:83
CREATE DEFINER=baz@localhost PROCEDURE my_db.baz_proc()
BEGIN
set ROLE all;
INSERT into my_db.t1 values(4) on duplicate key UPDATE id = values(id) + 400;
END $$
DELIMITER ;$$

--connect(my_user_con, localhost, my_user,,,)
INSERT into my_db.t1 values(5);
--echo 
INSERT into my_db.t1 values(8) on duplicate key UPDATE id = values(id) + 800;
CALL my_db.foo_proc();
CALL my_db.baz_proc();

connection default;
--echo 
REVOKE ALL ON *.* FROM my_role;
REVOKE ALL ON *.* FROM foo@localhost;
GRANT EXECUTE ON *.* TO foo@localhost;

--echo 
connection my_user_con;
--error ER_TABLEACCESS_DENIED_ERROR
INSERT into my_db.t1 values(10);
--error ER_TABLEACCESS_DENIED_ERROR
CALL my_db.baz_proc();
--error ER_TABLEACCESS_DENIED_ERROR
CALL my_db.foo_proc();
--echo 
connection default;
disconnect my_user_con;
DROP DATABASE my_db;
DROP USER my_user;
DROP USER foo@localhost, baz@localhost;
DROP ROLE my_role;

--echo 
--echo 
--echo 
CREATE USER u1, u2;
CREATE ROLE r1, r2;
GRANT r2 TO r1 WITH ADMIN OPTION;
GRANT r1 TO u1 WITH ADMIN OPTION;
connect(conn_u1,localhost, u1,,,,);
GRANT r1 TO u2;
REVOKE r1 FROM u2;
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
GRANT r2 TO u2;
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
REVOKE r2 FROM u2;
SET ROLE r1;
GRANT r1 TO u2;
REVOKE r1 FROM u2;
GRANT r2 TO u2;
REVOKE r2 FROM u2;
connection default;
disconnect conn_u1;
DROP ROLE r1, r2;
DROP USER u1, u2;

CREATE USER u1;
CREATE ROLE r1, r2;
GRANT CREATE USER ON *.* TO u1;
GRANT r1 TO u1 WITH ADMIN OPTION;
connect(conn_u1, localhost, u1,,,,);
CREATE USER u2 DEFAULT ROLE r1;
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
CREATE USER u3 DEFAULT ROLE r2;
connection default;
disconnect conn_u1;
DROP ROLE r1, r2;
DROP USER u1, u2;

--echo 
--echo 
--echo 
--echo 

--echo 
CREATE DATABASE bug_test;
CREATE TABLE bug_test.test_table (test_id int, test_data varchar(50),
row_is_verified bool);
INSERT INTO bug_test.test_table VALUES(1, 'valueA', FALSE);

--echo 
CREATE ROLE `r_verifier`@`localhost`;
CREATE USER `TestUserFails`@`localhost` IDENTIFIED BY 'test';
CREATE USER `TestUserWorks`@`localhost` IDENTIFIED BY 'test';

--echo 
GRANT SELECT ON bug_test.* TO `r_verifier`@`localhost`;
GRANT UPDATE (row_is_verified) ON bug_test.test_table TO `r_verifier`@`localhost`;

--echo 
GRANT SELECT ON bug_test.* TO `TestUserWorks`@`localhost`;
GRANT UPDATE (row_is_verified) ON bug_test.test_table TO `TestUserWorks`@`localhost`;

--echo 
GRANT `r_verifier`@`localhost` TO `TestUserFails`@`localhost`;
SET DEFAULT ROLE `r_verifier`@`localhost` TO `TestUserFails`@`localhost`;

SHOW GRANTS FOR `r_verifier`@`localhost`;
SHOW GRANTS FOR `TestUserFails`@`localhost`;

connect(con1, localhost, TestUserWorks, test, bug_test);
SELECT CURRENT_USER(), CURRENT_ROLE();
SELECT test_id, test_data, row_is_verified FROM bug_test.test_table;
UPDATE bug_test.test_table SET row_is_verified = TRUE WHERE test_id=1;
SELECT test_id, test_data, row_is_verified FROM bug_test.test_table;

--echo 
connect(con2, localhost, TestUserFails, test, bug_test);
SELECT CURRENT_USER(), CURRENT_ROLE();
SELECT test_id, test_data, row_is_verified FROM bug_test.test_table;
UPDATE bug_test.test_table SET row_is_verified = TRUE WHERE test_id=1;

--echo 
connection default;
disconnect con1;
disconnect con2;

DROP USER `TestUserFails`@`localhost`, `TestUserWorks`@`localhost`;
DROP ROLE `r_verifier`@`localhost`;
DROP DATABASE bug_test;


--echo 
--echo 
--echo 
CREATE ROLE r1,r2,r3,r4;
GRANT r1 TO r2;
GRANT r2 TO r3;
GRANT r4 TO r3;

--error ER_ROLE_GRANTED_TO_ITSELF
GRANT r1 TO r1;
--error ER_ROLE_GRANTED_TO_ITSELF
GRANT r2 TO r1;
--error ER_ROLE_GRANTED_TO_ITSELF
GRANT r3 TO r1;

SET @save_mandatory_roles = @@global.mandatory_roles;
SET GLOBAL mandatory_roles = 'r4';
--error ER_ROLE_GRANTED_TO_ITSELF
GRANT r3 TO r4;

SET GLOBAL mandatory_roles = @save_mandatory_roles;
DROP ROLE r1,r2,r3,r4;


--echo 
--echo 
--echo 
--echo 
CREATE ROLE test_role;
GRANT SELECT ON *.* TO test_role;
CREATE USER test_user DEFAULT ROLE test_role;

--echo 
connect(con1,localhost,test_user,,);
SELECT current_role(), current_user();
SHOW GRANTS FOR test_role;
SHOW GRANTS FOR test_user;
SHOW CREATE DATABASE mysql;
--echo 
connection default;
DROP ROLE test_role;
DROP USER test_user;
disconnect con1;


--echo 
--echo 
--echo 

CREATE DATABASE testdb1;
CREATE TABLE testdb1.t1(c1 int);
CREATE USER testuser;
GRANT ALL PRIVILEGES ON testdb1.* TO testuser;

--echo 
connect(con1,localhost,testuser,,);
SELECT CURRENT_USER();

--echo 
USE testdb1;
SHOW TABLES;
SET ROLE DEFAULT;
SHOW TABLES;
SET ROLE ALL;
SHOW TABLES;
SET ROLE NONE;
SHOW TABLES;

--echo 
connection default;
SELECT CURRENT_USER();

CREATE DATABASE testdb2;
CREATE TABLE testdb2.t2(c2 int);
CREATE ROLE testrole;
GRANT ALL PRIVILEGES ON testdb2.* TO testrole;
GRANT testrole TO testuser;

--echo 
connection con1;
SELECT CURRENT_USER();

--echo 
SET ROLE testrole;
USE testdb2;
SHOW TABLES;
SET ROLE DEFAULT;
--error 1044
SHOW TABLES;
SET ROLE testrole;
USE testdb2;
SHOW TABLES;
SET ROLE ALL EXCEPT testrole;
--error 1044
SHOW TABLES;

--echo 
connection default;
DROP DATABASE testdb1;
DROP DATABASE testdb2;
DROP ROLE testrole;
DROP USER testuser;
disconnect con1;

--echo
--echo 
--echo


--source include/wait_until_count_sessions.inc
--#
-- source: t/roles_bugs_debug.test:43
INSERT into my_db.t1 values(9) on duplicate key UPDATE id = values(id) + 90;
--#
-- source: t/roles_bugs_debug.test:80
CREATE TABLE t35471453(c1 INT);
--#
-- source: t/roles_bugs_debug.test:107
DROP VIEW v35471453;
--#
-- source: t/roles_bugs_debug.test:108
DROP TABLE t35471453;
--#
-- source: t/rollback.test:7
CREATE TABLE t0 (j INT);
--#
-- source: t/rollback.test:9
CREATE TEMPORARY TABLE tt AS SELECT * FROM t1;
--#
-- source: t/rollback.test:10
INSERT INTO tt VALUES (1), (2), (3);
--#
-- source: t/rollback.test:20
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "DROP TABLES t0, t1";
--#
-- source: t/rollback_myisam.test:15
create table t1 (n int not null primary key) engine=myisam;
--#
-- source: t/rollback_myisam.test:22
select @@warning_count,@@error_count;
--#
-- source: t/round.test:7
CREATE TABLE t1 (sint8 tinyint not null);
--#
-- source: t/round.test:8
INSERT INTO t1 VALUES ('0.1');
--#
-- source: t/round.test:9
INSERT INTO t1 VALUES ('0.5');
--#
-- source: t/round.test:10
INSERT INTO t1 VALUES ('127.4');
--#
-- source: t/round.test:11
INSERT INTO t1 VALUES ('127.5');
--#
-- source: t/round.test:12
INSERT INTO t1 VALUES ('-0.1');
--#
-- source: t/round.test:13
INSERT INTO t1 VALUES ('-0.5');
--#
-- source: t/round.test:14
INSERT INTO t1 VALUES ('-127.4');
--#
-- source: t/round.test:15
INSERT INTO t1 VALUES ('-127.5');
--#
-- source: t/round.test:16
INSERT INTO t1 VALUES ('-128.4');
--#
-- source: t/round.test:17
INSERT INTO t1 VALUES ('-128.5');
--#
-- source: t/round.test:21
CREATE TABLE t1 (uint8 tinyint unsigned not null);
--#
-- source: t/round.test:28
INSERT INTO t1 VALUES ('255.4');
--#
-- source: t/round.test:29
INSERT INTO t1 VALUES ('255.5');
--#
-- source: t/round.test:34
CREATE TABLE t1 (sint16 smallint not null);
--#
-- source: t/round.test:37
INSERT INTO t1 VALUES ('32767.4');
--#
-- source: t/round.test:38
INSERT INTO t1 VALUES ('32767.5');
--#
-- source: t/round.test:41
INSERT INTO t1 VALUES ('-32767.4');
--#
-- source: t/round.test:42
INSERT INTO t1 VALUES ('-32767.5');
--#
-- source: t/round.test:43
INSERT INTO t1 VALUES ('-32768.4');
--#
-- source: t/round.test:44
INSERT INTO t1 VALUES ('-32768.5');
--#
-- source: t/round.test:49
CREATE TABLE t1 (uint16 smallint unsigned not null);
--#
-- source: t/round.test:56
INSERT INTO t1 VALUES ('65535.4');
--#
-- source: t/round.test:57
INSERT INTO t1 VALUES ('65535.5');
--#
-- source: t/round.test:61
CREATE TABLE t1 (sint24 mediumint not null);
--#
-- source: t/round.test:64
INSERT INTO t1 VALUES ('8388607.4');
--#
-- source: t/round.test:65
INSERT INTO t1 VALUES ('8388607.5');
--#
-- source: t/round.test:68
INSERT INTO t1 VALUES ('-8388607.4');
--#
-- source: t/round.test:69
INSERT INTO t1 VALUES ('-8388607.5');
--#
-- source: t/round.test:70
INSERT INTO t1 VALUES ('-8388608.4');
--#
-- source: t/round.test:71
INSERT INTO t1 VALUES ('-8388608.5');
--#
-- source: t/round.test:75
CREATE TABLE t1 (uint24 mediumint unsigned not null);
--#
-- source: t/round.test:82
INSERT INTO t1 VALUES ('16777215.4');
--#
-- source: t/round.test:83
INSERT INTO t1 VALUES ('16777215.5');
--#
-- source: t/round.test:87
CREATE TABLE t1 (sint64 bigint not null);
--#
-- source: t/round.test:90
INSERT INTO t1 VALUES ('9223372036854775807.4');
--#
-- source: t/round.test:91
INSERT INTO t1 VALUES ('9223372036854775807.5');
--#
-- source: t/round.test:94
INSERT INTO t1 VALUES ('-9223372036854775807.4');
--#
-- source: t/round.test:95
INSERT INTO t1 VALUES ('-9223372036854775807.5');
--#
-- source: t/round.test:96
INSERT INTO t1 VALUES ('-9223372036854775808.4');
--#
-- source: t/round.test:97
INSERT INTO t1 VALUES ('-9223372036854775808.5');
--#
-- source: t/round.test:101
CREATE TABLE t1 (uint64 bigint unsigned not null);
--#
-- source: t/round.test:108
INSERT INTO t1 VALUES ('18446744073709551615.4');
--#
-- source: t/round.test:109
INSERT INTO t1 VALUES ('18446744073709551615.5');
--#
-- source: t/round.test:110
INSERT INTO t1 VALUES ('1844674407370955161.0');
--#
-- source: t/round.test:111
INSERT INTO t1 VALUES ('1844674407370955161.1');
--#
-- source: t/round.test:112
INSERT INTO t1 VALUES ('1844674407370955161.2');
--#
-- source: t/round.test:113
INSERT INTO t1 VALUES ('1844674407370955161.3');
--#
-- source: t/round.test:114
INSERT INTO t1 VALUES ('1844674407370955161.4');
--#
-- source: t/round.test:115
INSERT INTO t1 VALUES ('1844674407370955161.5');
--#
-- source: t/round.test:116
INSERT INTO t1 VALUES ('1844674407370955161.0e1');
--#
-- source: t/round.test:117
INSERT INTO t1 VALUES ('1844674407370955161.1e1');
--#
-- source: t/round.test:118
INSERT INTO t1 VALUES ('1844674407370955161.2e1');
--#
-- source: t/round.test:119
INSERT INTO t1 VALUES ('1844674407370955161.3e1');
--#
-- source: t/round.test:120
INSERT INTO t1 VALUES ('1844674407370955161.4e1');
--#
-- source: t/round.test:121
INSERT INTO t1 VALUES ('1844674407370955161.5e1');
--#
-- source: t/round.test:122
INSERT INTO t1 VALUES ('18446744073709551610e-1');
--#
-- source: t/round.test:123
INSERT INTO t1 VALUES ('18446744073709551611e-1');
--#
-- source: t/round.test:124
INSERT INTO t1 VALUES ('18446744073709551612e-1');
--#
-- source: t/round.test:125
INSERT INTO t1 VALUES ('18446744073709551613e-1');
--#
-- source: t/round.test:126
INSERT INTO t1 VALUES ('18446744073709551614e-1');
--#
-- source: t/round.test:127
INSERT INTO t1 VALUES ('18446744073709551615e-1');
--#
-- source: t/round.test:131
CREATE TABLE t1 (str varchar(128), sint64 bigint not null default 0);
--#
-- source: t/round.test:132
INSERT INTO t1 (str) VALUES ('1.5');
--#
-- source: t/round.test:133
INSERT INTO t1 (str) VALUES ('1.00005e4');
--#
-- source: t/round.test:134
INSERT INTO t1 (str) VALUES ('1.0005e3');
--#
-- source: t/round.test:135
INSERT INTO t1 (str) VALUES ('1.005e2');
--#
-- source: t/round.test:136
INSERT INTO t1 (str) VALUES ('1.05e1');
--#
-- source: t/round.test:137
INSERT INTO t1 (str) VALUES ('1.5e0');
--#
-- source: t/round.test:138
INSERT INTO t1 (str) VALUES ('100005e-1');
--#
-- source: t/round.test:139
INSERT INTO t1 (str) VALUES ('100050e-2');
--#
-- source: t/round.test:140
INSERT INTO t1 (str) VALUES ('100500e-3');
--#
-- source: t/round.test:141
INSERT INTO t1 (str) VALUES ('105000e-4');
--#
-- source: t/round.test:142
INSERT INTO t1 (str) VALUES ('150000e-5');
--#
-- source: t/round.test:143
UPDATE t1 SET sint64=str;
--#
-- source: t/round.test:150
SELECT ROUND(4054410556, -90121447944986105767675502273012972);
--#
-- source: t/row.test:6
select (1,2,3) IN ((3,2,3), (1,2,3), (1,3,3));
--#
-- source: t/row.test:7
select row(10,2,3) IN (row(3,2,3), row(1,2,3), row(1,3,3));
--#
-- source: t/row.test:8
select row(1,2,3) IN (row(3,NULL,3), row(1,2,3), row(1,3,3));
--#
-- source: t/row.test:9
select row(10,2,3) IN (row(3,NULL,3), row(1,2,3), row(1,3,3));
--#
-- source: t/row.test:10
select row('a',1.5,3) IN (row(1,2,3), row('a',1.5,3), row('a','a','a'));
--#
-- source: t/row.test:11
select row('a',0,3) IN (row(3,2,3), row('a','a','3'), row(1,3,3));
--#
-- source: t/row.test:12
select row('a',0,3) IN (row(3,2,3), row('a','0','3'), row(1,3,3));
--#
-- source: t/row.test:13
select row('a',1.5,3) IN (row(3,NULL,3), row('a',1.5,3), row(1,3,3));
--#
-- source: t/row.test:14
select row('b',1.5,3) IN (row(3,NULL,3), row('a',1.5,3), row(1,3,3));
--#
-- source: t/row.test:15
select row('b',1.5,3) IN (row('b',NULL,3), row('a',1.5,3), row(1,3,3));
--#
-- source: t/row.test:16
select row('b',1.5,3) IN (row('b',NULL,4), row('a',1.5,3), row(1,3,3));
--#
-- source: t/row.test:17
select (1,2,(3,4)) IN ((3,2,(3,4)), (1,2,(3,4)));
--#
-- source: t/row.test:19
select row(1,2,row(3,4)) IN (row(3,2,row(3,4)), row(1,2,4));
--#
-- source: t/row.test:20
select row(1,2,row(3,4)) IN (row(3,2,row(3,4)), row(1,2,row(3,NULL)));
--#
-- source: t/row.test:21
explain select row(1,2,row(3,4)) IN (row(3,2,row(3,4)), row(1,2,row(3,NULL)));
--#
-- source: t/row.test:22
select row(1,2,row(3,null)) IN (row(3,2,row(3,4)), row(1,2,row(4,5)));
--#
-- source: t/row.test:23
select row(1,2,row(3,null)) IN (row(3,2,row(3,4)), row(1,2,row(3,5)));
--#
-- source: t/row.test:25
SELECT (1,2,3)=(0,NULL,3);
--#
-- source: t/row.test:26
SELECT (1,2,3)=(1,NULL,3);
--#
-- source: t/row.test:27
SELECT (1,2,3)=(1,NULL,0);
--#
-- source: t/row.test:29
SELECT ROW(1,2,3)=ROW(1,2,3);
--#
-- source: t/row.test:30
SELECT ROW(2,2,3)=ROW(1+1,2,3);
--#
-- source: t/row.test:31
SELECT ROW(1,2,3)=ROW(1+1,2,3);
--#
-- source: t/row.test:32
SELECT ROW(1,2,3)<ROW(1+1,2,3);
--#
-- source: t/row.test:33
SELECT ROW(1,2,3)>ROW(1+1,2,3);
--#
-- source: t/row.test:34
SELECT ROW(1,2,3)<=ROW(1+1,2,3);
--#
-- source: t/row.test:35
SELECT ROW(1,2,3)>=ROW(1+1,2,3);
--#
-- source: t/row.test:36
SELECT ROW(1,2,3)<>ROW(1+1,2,3);
--#
-- source: t/row.test:37
SELECT ROW(NULL,2,3)=ROW(NULL,2,3);
--#
-- source: t/row.test:38
SELECT ROW(NULL,2,3)<=>ROW(NULL,2,3);
--#
-- source: t/row.test:39
SELECT ROW(1,2,ROW(3,4,5))=ROW(1,2,ROW(3,4,5));
--#
-- source: t/row.test:40
SELECT ROW('test',2,3.33)=ROW('test',2,3.33);
--#
-- source: t/row.test:42
SELECT ROW('test',2,3.33)=ROW('test',2,3.33,4);
--#
-- source: t/row.test:43
SELECT ROW('test',2,ROW(3,33))=ROW('test',2,ROW(3,33));
--#
-- source: t/row.test:44
SELECT ROW('test',2,ROW(3,33))=ROW('test',2,ROW(3,3));
--#
-- source: t/row.test:45
SELECT ROW('test',2,ROW(3,33))=ROW('test',2,ROW(3,NULL));
--#
-- source: t/row.test:47
SELECT ROW('test',2,ROW(3,33))=ROW('test',2,4);
--#
-- source: t/row.test:49
create table t1 ( a int, b int, c int);
--#
-- source: t/row.test:50
insert into t1 values (1,2,3), (2,3,1), (3,2,1), (1,2,NULL);
--#
-- source: t/row.test:51
select * from t1 where ROW(1,2,3)=ROW(a,b,c);
--#
-- source: t/row.test:52
select * from t1 where ROW(0,2,3)=ROW(a,b,c);
--#
-- source: t/row.test:53
select * from t1 where ROW(1,2,3)<ROW(a,b,c);
--#
-- source: t/row.test:54
select ROW(a,2,3) IN(row(1,b,c), row(2,3,1)) from t1;
--#
-- source: t/row.test:55
select ROW(c,2,3) IN(row(1,b,a), row(2,3,1)) from t1;
--#
-- source: t/row.test:56
select ROW(a,b,c) IN(row(1,2,3), row(3,2,1)) from t1;
--#
-- source: t/row.test:57
select ROW(1,2,3) IN(row(a,b,c), row(1,2,3)) from t1;
--#
-- source: t/row.test:61
select ROW(1,1);
--#
-- source: t/row.test:65
select 1 from t1 where ROW(1,1);
--#
-- source: t/row.test:67
select count(*) from t1 order by ROW(1,1);
--#
-- source: t/row.test:69
select count(*) from t1 having (1,1) order by i;
--#
-- source: t/row.test:73
insert into t1 values (1, 4);
--#
-- source: t/row.test:74
insert into t1 values (10, 40);
--#
-- source: t/row.test:76
insert into t1 values (10, 43);
--#
-- source: t/row.test:78
insert into t1 values (10, 41);
--#
-- source: t/row.test:82
select a, MAX(b), (1, MAX(b)) = (1, 4) from t1 group by a;
--#
-- source: t/row.test:84
SELECT ROW(2,10) <=> ROW(3,4);
--#
-- source: t/row.test:85
SELECT ROW(NULL,10) <=> ROW(3,NULL);
--#
-- source: t/row.test:92
SELECT ROW(1,ROW(2,3)) IN (ROW(1,ROW(2,3)),ROW(1,1));
--#
-- source: t/row.test:94
SELECT ROW(1,ROW(2,3)) IN (ROW(1,ROW(2,3)),ROW(1,1),ROW(1,ROW(2,3)));
--#
-- source: t/row.test:96
SELECT ROW(1,ROW(2,3)) IN (ROW(1,ROW(2,3)),ROW(1,ROW(2,2,2)));
--#
-- source: t/row.test:98
SELECT ROW(1,ROW(2,3,4)) IN (ROW(1,ROW(2,3,4)),ROW(1,ROW(2,2)));
--#
-- source: t/row.test:101
SELECT ROW(1,ROW(2,3)) IN (ROW(1,ROW(2,3)),(SELECT 1,1));
--#
-- source: t/row.test:103
SELECT ROW(1,ROW(2,3)) IN (ROW(1,ROW(2,3)),(SELECT 1,1),ROW(1,ROW(2,4)));
--#
-- source: t/row.test:105
SELECT ROW(1,ROW(2,3)) IN ((SELECT 1,1),ROW(1,ROW(2,3)));
--#
-- source: t/row.test:108
SELECT ROW(2,1) IN (ROW(21,2),ROW(ROW(1,1,3),0));
--#
-- source: t/row.test:110
SELECT ROW(2,1) IN (ROW(ROW(1,1,3),0),ROW(21,2));
--#
-- source: t/row.test:115
CREATE TABLE t1(a int, b int, c int);
--#
-- source: t/row.test:116
INSERT INTO t1 VALUES (1, 2, 3),
  (NULL, 2, 3  ), (1, NULL, 3  ), (1, 2,   NULL),
  (NULL, 2, 3+1), (1, NULL, 3+1), (1, 2+1, NULL),
  (NULL, 2, 3-1), (1, NULL, 3-1), (1, 2-1, NULL);
--#
-- source: t/row.test:121
SELECT (1,2,3) = (1,   NULL, 3);
--#
-- source: t/row.test:122
SELECT (1,2,3) = (1+1, NULL, 3);
--#
-- source: t/row.test:123
SELECT (1,2,3) = (1,   NULL, 3+1);
--#
-- source: t/row.test:124
SELECT * FROM t1 WHERE (a,b,c) = (1,2,3);
--#
-- source: t/row.test:126
SELECT (1,2,3) <> (1,   NULL, 3);
--#
-- source: t/row.test:127
SELECT (1,2,3) <> (1+1, NULL, 3);
--#
-- source: t/row.test:128
SELECT (1,2,3) <> (1,   NULL, 3+1);
--#
-- source: t/row.test:129
SELECT * FROM t1 WHERE (a,b,c) <> (1,2,3);
--#
-- source: t/row.test:131
SELECT (1,2,3) < (NULL, 2,    3);
--#
-- source: t/row.test:132
SELECT (1,2,3) < (1,    NULL, 3);
--#
-- source: t/row.test:133
SELECT (1,2,3) < (1-1,  NULL, 3);
--#
-- source: t/row.test:134
SELECT (1,2,3) < (1+1,  NULL, 3);
--#
-- source: t/row.test:135
SELECT * FROM t1 WHERE (a,b,c) < (1,2,3);
--#
-- source: t/row.test:137
SELECT (1,2,3) <= (NULL, 2,    3);
--#
-- source: t/row.test:138
SELECT (1,2,3) <= (1,    NULL, 3);
--#
-- source: t/row.test:139
SELECT (1,2,3) <= (1-1,  NULL, 3);
--#
-- source: t/row.test:140
SELECT (1,2,3) <= (1+1,  NULL, 3);
--#
-- source: t/row.test:141
SELECT * FROM t1 WHERE (a,b,c) <= (1,2,3);
--#
-- source: t/row.test:143
SELECT (1,2,3) > (NULL, 2,    3);
--#
-- source: t/row.test:144
SELECT (1,2,3) > (1,    NULL, 3);
--#
-- source: t/row.test:145
SELECT (1,2,3) > (1-1,  NULL, 3);
--#
-- source: t/row.test:146
SELECT (1,2,3) > (1+1,  NULL, 3);
--#
-- source: t/row.test:147
SELECT * FROM t1 WHERE (a,b,c) > (1,2,3);
--#
-- source: t/row.test:149
SELECT (1,2,3) >= (NULL, 2,    3);
--#
-- source: t/row.test:150
SELECT (1,2,3) >= (1,    NULL, 3);
--#
-- source: t/row.test:151
SELECT (1,2,3) >= (1-1,  NULL, 3);
--#
-- source: t/row.test:152
SELECT (1,2,3) >= (1+1,  NULL, 3);
--#
-- source: t/row.test:153
SELECT * FROM t1 WHERE (a,b,c) >= (1,2,3);
--#
-- source: t/row.test:162
SELECT ROW(1,1,1) = ROW(1,1,1) as `1`, ROW(1,1,1) = ROW(1,2,1) as `0`, ROW(1,NULL,1) = ROW(2,2,1) as `0`, ROW(1,NULL,1) = ROW(1,2,2) as `0`, ROW(1,NULL,1) = ROW(1,2,1) as `null` ;
--#
-- source: t/row.test:163
select row(NULL,1)=(2,0);
--#
-- source: t/row.test:169
CREATE TABLE t1 (a int, b int, PRIMARY KEY (a,b));
--#
-- source: t/row.test:170
INSERT INTO t1 VALUES (1,1), (2,1), (3,1), (1,2), (3,2), (3,3);
--#
-- source: t/row.test:173
EXPLAIN SELECT * FROM t1 WHERE a=3 AND b=2;
--#
-- source: t/row.test:174
EXPLAIN SELECT * FROM t1 WHERE (a,b)=(3,2);
--#
-- source: t/row.test:175
SELECT * FROM t1 WHERE a=3 and b=2;
--#
-- source: t/row.test:176
SELECT * FROM t1 WHERE (a,b)=(3,2);
--#
-- source: t/row.test:178
CREATE TABLE t2 (a int, b int, c int, PRIMARY KEY (a,b,c));
--#
-- source: t/row.test:179
INSERT INTO t2 VALUES
  (1,1,2), (3,1,3), (1,2,2), (4,4,2),
  (1,1,1), (3,1,1), (1,2,1);
--#
-- source: t/row.test:184
EXPLAIN SELECT * FROM t1,t2 WHERE t1.a=t2.a AND t1.b=t2.b;
--#
-- source: t/row.test:187
EXPLAIN SELECT * FROM t1,t2 WHERE (t1.a,t1.b)=(t2.a,t2.b);
--#
-- source: t/row.test:190
SELECT * FROM t1,t2 WHERE t1.a=t2.a and t1.b=t2.b;
--#
-- source: t/row.test:191
SELECT * FROM t1,t2 WHERE (t1.a,t1.b)=(t2.a,t2.b);
--#
-- source: t/row.test:193
EXPLAIN SELECT * FROM t1,t2 WHERE t1.a=t2.a AND t1.b=2;
--#
-- source: t/row.test:194
EXPLAIN SELECT * FROM t1,t2 WHERE (t1.a,t1.b)=(t2.a,2);
--#
-- source: t/row.test:196
SELECT * FROM t1,t2 WHERE t1.a=1 and t1.b=t2.b;
--#
-- source: t/row.test:197
SELECT * FROM t1,t2 WHERE (t1.a,t1.b)=(t2.a,2);
--#
-- source: t/row.test:199
EXPLAIN SELECT * FROM t1,t2 WHERE (t1.a,t1.b)=(t2.a,t2.b+1);
--#
-- source: t/row.test:200
SELECT * FROM t1,t2 WHERE (t1.a,t1.b)=(t2.a,t2.b+1);
--#
-- source: t/row.test:202
EXPLAIN SELECT * FROM t1,t2 WHERE (t1.a-1,t1.b)=(t2.a-1,t2.b+1);
--#
-- source: t/row.test:204
SELECT * FROM t1,t2 WHERE (t1.a-1,t1.b)=(t2.a-1,t2.b+1);
--#
-- source: t/row.test:206
EXPLAIN SELECT * FROM t2 WHERE a=3 AND b=2;
--#
-- source: t/row.test:207
EXPLAIN SELECT * FROM t2 WHERE (a,b)=(3,2);
--#
-- source: t/row.test:208
SELECT * FROM t2 WHERE a=3 and b=2;
--#
-- source: t/row.test:209
SELECT * FROM t2 WHERE (a,b)=(3,2);
--#
-- source: t/row.test:211
EXPLAIN SELECT * FROM t1,t2 WHERE t2.a=t1.a AND t2.b=2 AND t2.c=1;
--#
-- source: t/row.test:212
EXPLAIN SELECT * FROM t1,t2 WHERE (t2.a,(t2.b,t2.c))=(t1.a,(2,1));
--#
-- source: t/row.test:214
SELECT * FROM t1,t2 WHERE (t2.a,(t2.b,t2.c))=(t1.a,(2,1));
--#
-- source: t/row.test:216
EXPLAIN SELECT * FROM t1,t2 WHERE t2.a=t1.a AND (t2.b,t2.c)=(2,1);
--#
-- source: t/row.test:218
SELECT * FROM t1,t2 WHERE t2.a=t1.a AND (t2.b,t2.c)=(2,1);
--#
-- source: t/row.test:226
CREATE TABLE t1(
 a int, b int, c int, d int, e int, f int, g int, h int,
 PRIMARY KEY (a,b,c,d,e,f,g)
);
--#
-- source: t/row.test:230
INSERT INTO t1 VALUES (1,2,3,4,5,6,7,99);
--#
-- source: t/row.test:232
SELECT h FROM t1 WHERE (a,b,c,d,e,f,g)=(1,2,3,4,5,6,7);
--#
-- source: t/row.test:235
SELECT @x;
--#
-- source: t/row.test:247
SELECT ROW(a, 1) IN (SELECT SUM(b), 1) FROM t1 GROUP BY a;
--#
-- source: t/row.test:248
SELECT ROW(a, 1) IN (SELECT SUM(b), 3) FROM t1 GROUP BY a;
--#
-- source: t/row.test:263
insert into t1 (a) values('abc');
--#
-- source: t/row.test:264
insert into t2 (c) values('abc');
--#
-- source: t/row.test:265
select * from t1,t2 where (a,b) = (c,d);
--#
-- source: t/row.test:267
select host,user from mysql.user where (host,user) = ('localhost','test');
--#
-- source: t/row.test:273
CREATE TABLE t1 (a TIME NOT NULL, b TINYINT);
--#
-- source: t/row.test:274
INSERT IGNORE INTO t1 VALUES (0, 0),(0, 0);
--#
-- source: t/row.test:275
SELECT 1 FROM t1 WHERE ROW(a, b) >=
ROW('1', (SELECT 1 FROM t1 WHERE a > '1234abc'));
--#
-- source: t/row.test:283
SELECT ROW(1,2) = (SELECT 1,2 FROM DUAL WHERE 1 = 0);
--#
-- source: t/row.test:284
SELECT ROW(1,2) = (SELECT 1,3 FROM DUAL WHERE 1 = 0);
--#
-- source: t/row.test:289
SELECT ROW(1,2) = (SELECT 1,2 FROM t1 WHERE 1 = 0);
--#
-- source: t/row.test:290
SELECT ROW(1,2) = (SELECT 1,3 FROM t1 WHERE 1 = 0);
--#
-- source: t/row.test:291
SELECT i FROM t1 WHERE ROW(1,2) = (SELECT 1,2 FROM DUAL WHERE 1 = 0);
--#
-- source: t/row.test:292
SELECT i FROM t1 WHERE ROW(1,2) = (SELECT 1,3 FROM DUAL WHERE 1 = 0);
--#
-- source: t/row.test:302
CREATE TABLE t1 ( a INT ) ENGINE = INNODB;
--#
-- source: t/row.test:307
SELECT row( 1, 1, 1 ) = row( 1, 1 ) FROM t1 GROUP BY a;
--#
-- source: t/row.test:310
SELECT row( min(a), 1 ) = row( a, 1 ) AS al FROM t1 GROUP BY a;
--#
-- source: t/row.test:315
SELECT row( min(a), 1 ) <> row( a, 1 ) AS al FROM t1 GROUP BY a;
--#
-- source: t/row.test:320
SELECT row( min(a), 1 ) <=> row( a, 1 ) AS al FROM t1 GROUP BY a;
--#
-- source: t/row.test:325
SELECT row( min(a), 1 ) > row( a, 1 ) AS al FROM t1 GROUP BY a;
--#
-- source: t/row.test:330
SELECT row( min(a), 1 ) >= row( a, 1 ) AS al FROM t1 GROUP BY a;
--#
-- source: t/row.test:335
SELECT row( min(a), 1 ) < row( a, 1 ) AS al FROM t1 GROUP BY a;
--#
-- source: t/row.test:340
SELECT row( min(a), 1 ) <= row( a, 1 ) AS al FROM t1 GROUP BY a;
--#
-- source: t/row.test:345
SELECT row( row( min(a), 1 ), 1 ) = row( row( a, 1 ), 1 ) AS al
FROM t1 GROUP BY a;
--#
-- source: t/row.test:352
SELECT 1 <=>ALL (SELECT 1);
--#
-- source: t/row.test:361
SELECT ROW(ST_Intersection(POINT(1, 1), 1), (SELECT 1));
--#
-- source: t/row.test:363
SELECT ROW(1, ST_Intersection(POINT(1, 1), 1), (SELECT 1));
--#
-- source: t/row.test:365
SELECT ROW(POW(1000, 1000), (SELECT 1));
--#
-- source: t/row.test:367
SELECT ROW(1, 2, POW(1000, 1000), (SELECT 1));
--#
-- source: t/row.test:372
CREATE TABLE v0(v1 DEC, v2 INT);
--#
-- source: t/row.test:373
INSERT INTO v0 VALUES (64, 93);
--#
-- source: t/rpad.test:4
SELECT RPAD(NULL, 5, 'x') AS result;
--#
-- source: t/rpad.test:5
SELECT RPAD(NULL, NULL, 'x') AS result;
--#
-- source: t/rpad.test:6
SELECT RPAD(NULL, NULL, NULL) AS result;
--#
-- source: t/rpad.test:7
SELECT RPAD('a', NULL, 'x') AS result;
--#
-- source: t/rpad.test:8
SELECT RPAD('a', NULL, NULL) AS result;
--#
-- source: t/rpad.test:9
SELECT RPAD('a', 5, NULL) AS result;
--#
-- source: t/rpad.test:10
SELECT RPAD(NULL, 5, NULL) AS result;
--#
-- source: t/rpad.test:13
SELECT RPAD('a', 0, 'x') AS result;
--#
-- source: t/rpad.test:14
SELECT RPAD('a', 0, '') AS result;
--#
-- source: t/rpad.test:15
SELECT RPAD('', 0, 'x') AS result;
--#
-- source: t/rpad.test:16
SELECT RPAD('', 0, '') AS result;
--#
-- source: t/rpad.test:19
SELECT RPAD('a', -1, 'x');
--#
-- source: t/rpad.test:21
SELECT RPAD('a', -9223372036854775808, 'x');
--#
-- source: t/rpad.test:23
SELECT RPAD('a', -9223372036854775809, 'x');
--#
-- source: t/rpad.test:28
SELECT RPAD('a', 9223372036854775807, 'x');
--#
-- source: t/rpad.test:30
SELECT RPAD('a', 9223372036854775808, 'x');
--#
-- source: t/rpad.test:32
SELECT RPAD('a', 18446744073709551615, 'x');
--#
-- source: t/rpad.test:34
SELECT RPAD('a', 18446744073709551616, 'x');
--#
-- source: t/rpad.test:37
SELECT RPAD('a', 5, '') AS result;
--#
-- source: t/rpad.test:41
SELECT RPAD('12345', 5, 'x');
--#
-- source: t/rpad.test:45
SELECT RPAD('123456787890', 1, 'x');
--#
-- source: t/rpad.test:46
SELECT RPAD('123456787890', 5, 'x');
--#
-- source: t/rpad.test:50
SELECT RPAD('123', 5, 'x');
--#
-- source: t/rpad.test:53
SELECT RPAD('a', 5, 'xy');
--#
-- source: t/rpad.test:59
SELECT RPAD("I LOVE SQL", 20, "");
--#
-- source: t/rpad.test:60
SELECT RPAD("I LOVE SQL in the morning", 20, "");
--#
-- source: t/rpl_lock_backup.test:27
CREATE TEMPORARY TABLE temptable_1 (tt1 int);
--#
-- source: t/rpl_lock_backup.test:28
INSERT INTO temptable_1 SELECT * FROM t1;
--#
-- source: t/rpl_lock_backup.test:29
SELECT * FROM temptable_1;
--#
-- source: t/rpl_lock_backup.test:37
CREATE TABLE testtable_1 (c1 int, c2 varchar(10)) TABLESPACE testtablespace;
--#
-- source: t/rpl_lock_backup.test:43
INSERT INTO testtable_1 VALUES(1,'aaa'),(2,'bbbbbb'),(3,'cccccccc');
--#
-- source: t/rpl_lock_backup.test:44
INSERT INTO testtable_1 VALUES(4,'ddd'),(5,'eeeee'),(3,'fffffff');
--#
-- source: t/rpl_lock_backup.test:45
UPDATE testtable_1 SET c1=11, c2='yyy' WHERE c1=1;
--#
-- source: t/rpl_lock_backup.test:46
DELETE FROM testtable_1 WHERE c2 LIKE "aa";
--#
-- source: t/rpl_lock_backup.test:58
DROP TABLE testtable_1;
--#
-- source: t/savepoint_debug.test:8
SAVEPOINT save_1;
--#
-- source: t/schema.test:45
CREATE TABLE schema1.t1 (a INT);
--#
-- source: t/schema.test:48
INSERT INTO schema1.t1 VALUES (1);
--#
-- source: t/schema.test:87
CREATE TABLE schema1.t1 (id INT);
--#
-- source: t/schema.test:123
INSERT INTO db1.t1 VALUES (1), (2);
--#
-- source: t/schema.test:172
CREATE TABLE db1.t1 (id INT);
--#
-- source: t/schema.test:364
CREATE VIEW s.v AS SELECT * FROM mysql.time_zone;
--#
-- source: t/schema.test:381
CREATE TABLE s.t (pk INTEGER PRIMARY KEY) ENGINE= InnoDB;
--#
-- source: t/schema.test:398
CREATE TABLE s.t_innodb (pk INTEGER PRIMARY KEY) ENGINE= InnoDB;
--#
-- source: t/schema.test:415
ALTER TABLE s.t_innodb ADD COLUMN c INTEGER;
--#
-- source: t/schema.test:483
DROP TABLE s.t_innodb;
--#
-- source: t/schema.test:571
CREATE TABLE db1.t1(id INT, title VARCHAR(100),
                    FULLTEXT fidx(title), PRIMARY KEY(id));
--#
-- source: t/schema.test:595
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for schema metadata lock" AND
        info = "DROP DATABASE db1";
--#
-- source: t/schema_myisam.test:36
CREATE TABLE s.t (pk INTEGER PRIMARY KEY);
--#
-- source: t/schema_myisam.test:53
CREATE TABLE s.t_myisam (pk INTEGER PRIMARY KEY);
--#
-- source: t/schema_myisam.test:70
ALTER TABLE s.t_myisam ADD COLUMN c INTEGER;
--#
-- source: t/schema_myisam.test:136
DROP TABLE s.t_myisam;
--#
-- source: t/sdi_tablespace.test:13
CREATE TABLE t1 (a INT NOT NULL, PRIMARY KEY(a));
--#
-- source: t/sdi_tablespace.test:14
CREATE TABLE t2 (a INT NOT NULL, PRIMARY KEY(a));
--#
-- source: t/sdi_tablespace.test:20
CREATE TABLE src_t1(c1 INT);
--#
-- source: t/sdi_tablespace.test:21
INSERT INTO src_t1 VALUES (0), (1), (2);
--#
-- source: t/sdi_tablespace.test:29
INSERT INTO src_t2 VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/sdi_tablespace.test:30
SELECT c1 FROM src_t2 ORDER BY c1;
--#
-- source: t/sdi_tablespace.test:35
CREATE TABLE dst_t1(c1 INT);
--#
-- source: t/sdi_tablespace.test:43
INSERT INTO dst_t2 VALUES (1), (2), (3);
--#
-- source: t/sdi_tablespace.test:44
INSERT INTO dst_t2 VALUES (7), (8), (9);
--#
-- source: t/sdi_tablespace.test:45
SELECT c1 FROM dst_t2 ORDER BY c1;
--#
-- source: t/sdi_tablespace.test:55
/last_altered.*/LAST_ALTERED/ /id.*/ID/ /\/\//\//;
--#
-- source: t/sdi_tablespace.test:131
SELECT * FROM dst_t2 ORDER BY c1;
--#
-- source: t/sdi_tablespace.test:179
DROP TABLE src_t1;
--#
-- source: t/sdi_tablespace.test:180
DROP TABLE src_t2;
--#
-- source: t/sdi_tablespace.test:183
DROP TABLE dst_t1;
--#
-- source: t/sdi_tablespace.test:184
DROP TABLE dst_t2;
--#
-- source: t/sdi_tablespace.test:189
DROP TABLE pt1;
--#
-- source: t/secure_file_priv_win.test:9
CREATE TABLE t1 (c1 longtext);
--#
-- source: t/secure_file_priv_win.test:10
INSERT INTO t1 values ('a');
--#
-- source: t/select_count.test:18
CREATE TABLE t_myisam(c1 INT NOT NULL PRIMARY KEY,
                      c2 INT NOT NULL DEFAULT 1,
                      c3 char(20),
                      KEY c3_idx(c3)) ENGINE=MYISAM;
--#
-- source: t/select_count.test:23
INSERT INTO t_myisam(c1) VALUES (1), (2);
--#
-- source: t/select_count.test:77
CREATE TABLE t_nopk(c1 INT NOT NULL , c2 INT NOT NULL)ENGINE=INNODB;
--#
-- source: t/select_count.test:78
INSERT INTO t_nopk SELECT c1, c2 FROM t_innodb;
--#
-- source: t/select_count.test:91
CREATE INDEX c2_idx on t_nopk(c2);
--#
-- source: t/select_count.test:101
DROP TABLE t_nopk;
--#
-- source: t/select_count.test:105
CREATE TABLE t_innodb_nopk_sk(c1 INT NOT NULL,
                              c2 INT NOT NULL, KEY c2_idx(c2))ENGINE=INNODB;
--#
-- source: t/select_count.test:107
CREATE TABLE t_innodb_pk_nosk(c1 INT NOT NULL PRIMARY KEY,
                              c2 INT NOT NULL)ENGINE=INNODB;
--#
-- source: t/select_count.test:109
CREATE TABLE t_innodb_nopk_nosk(c1 INT NOT NULL,
                                c2 INT NOT NULL)ENGINE=INNODB;
--#
-- source: t/select_count.test:111
INSERT INTO t_innodb_nopk_sk(c1,c2) VALUES (1, 1), (2,2), (3,3);
--#
-- source: t/select_count.test:112
INSERT INTO t_innodb_pk_nosk(c1,c2) SELECT * FROM t_innodb_nopk_sk;
--#
-- source: t/select_count.test:113
INSERT INTO t_innodb_nopk_nosk(c1,c2) SELECT * FROM t_innodb_nopk_sk;
--#
-- source: t/select_count.test:148
DROP TABLE t_innodb_pk_nosk, t_innodb_nopk_sk, t_innodb_nopk_nosk;
--#
-- source: t/select_count.test:151
CREATE TABLE t_heap(c1 INT NOT NULL PRIMARY KEY,
                      c2 INT NOT NULL,
                      c3 char(20)) ENGINE=HEAP;
--#
-- source: t/select_count.test:154
CREATE TABLE t_archive(c1 INT NOT NULL, c2 char(20)) ENGINE=ARCHIVE;
--#
-- source: t/select_count.test:156
INSERT INTO t_heap SELECT * FROM t_innodb WHERE c1 > 1;
--#
-- source: t/select_count.test:157
INSERT INTO t_archive SELECT c1, c3 FROM t_innodb WHERE c1 > 1;
--#
-- source: t/select_count.test:188
DROP TABLE t_archive, t_heap;
--#
-- source: t/select_count.test:213
SELECT COUNT(*) FROM (SELECT DISTINCT c1 FROM t_myisam) dt, t_myisam;
--#
-- source: t/select_count.test:217
SELECT @s, COUNT(*) FROM t_innodb;
--#
-- source: t/select_count.test:221
SELECT 1 AS c1, (SELECT COUNT(*) FROM t_innodb HAVING c1 > 0) FROM DUAL;
--#
-- source: t/select_count.test:222
SELECT 1 FROM t_innodb HAVING COUNT(*) > 1;
--#
-- source: t/select_count.test:224
SELECT COUNT(*) c FROM t_innodb HAVING c > 1;
--#
-- source: t/select_count.test:226
SELECT COUNT(*) c FROM t_innodb HAVING c > 7;
--#
-- source: t/select_count.test:236
SELECT COUNT(*) c FROM t_innodb LIMIT 10 OFFSET 5;
--#
-- source: t/select_count.test:242
SELECT SQL_BIG_RESULT COUNT(*) FROM t_innodb;
--#
-- source: t/select_count.test:243
SELECT SQL_BIG_RESULT COUNT(*) FROM t_innodb, t_myisam;
--#
-- source: t/select_count.test:249
SELECT   -(t1.c1 + t2.c1) FROM t_innodb t1, t_innodb t2
UNION ALL SELECT COUNT(*) FROM t_innodb;
--#
-- source: t/select_count.test:252
DROP TABLE t_innodb, t_myisam;
--#
-- source: t/select_distinct_debug.test:9
CREATE TABLE t1 (
  a1 CHAR(64),
  a2 CHAR(64),
  b CHAR(16),
  c CHAR(16) NOT NULL,
  d CHAR(16),
  dummy CHAR(248) DEFAULT ' '
  );
--#
-- source: t/select_distinct_debug.test:18
INSERT INTO t1 (a1, a2, b, c, d) VALUES
('a','a','a','a111','xy1'),('a','a','a','b111','xy2'),('a','a','a','c111','xy3'),('a','a','a','d111','xy4'),
('a','a','b','e112','xy1'),('a','a','b','f112','xy2'),('a','a','b','g112','xy3'),('a','a','b','h112','xy4'),
('a','b','a','i121','xy1'),('a','b','a','j121','xy2'),('a','b','a','k121','xy3'),('a','b','a','l121','xy4'),
('a','b','b','m122','xy1'),('a','b','b','n122','xy2'),('a','b','b','o122','xy3'),('a','b','b','p122','xy4'),
('b','a','a','a211','xy1'),('b','a','a','b211','xy2'),('b','a','a','c211','xy3'),('b','a','a','d211','xy4'),
('b','a','b','e212','xy1'),('b','a','b','f212','xy2'),('b','a','b','g212','xy3'),('b','a','b','h212','xy4'),
('b','b','a','i221','xy1'),('b','b','a','j221','xy2'),('b','b','a','k221','xy3'),('b','b','a','l221','xy4'),
('b','b','b','m222','xy1'),('b','b','b','n222','xy2'),('b','b','b','o222','xy3'),('b','b','b','p222','xy4'),
('c','a','a','a311','xy1'),('c','a','a','b311','xy2'),('c','a','a','c311','xy3'),('c','a','a','d311','xy4'),
('c','a','b','e312','xy1'),('c','a','b','f312','xy2'),('c','a','b','g312','xy3'),('c','a','b','h312','xy4'),
('c','b','a','i321','xy1'),('c','b','a','j321','xy2'),('c','b','a','k321','xy3'),('c','b','a','l321','xy4'),
('c','b','b','m322','xy1'),('c','b','b','n322','xy2'),('c','b','b','o322','xy3'),('c','b','b','p322','xy4'),
('d','a','a','a411','xy1'),('d','a','a','b411','xy2'),('d','a','a','c411','xy3'),('d','a','a','d411','xy4'),
('d','a','b','e412','xy1'),('d','a','b','f412','xy2'),('d','a','b','g412','xy3'),('d','a','b','h412','xy4'),
('d','b','a','i421','xy1'),('d','b','a','j421','xy2'),('d','b','a','k421','xy3'),('d','b','a','l421','xy4'),
('d','b','b','m422','xy1'),('d','b','b','n422','xy2'),('d','b','b','o422','xy3'),('d','b','b','p422','xy4'),
('a','a','a','a111','xy1'),('a','a','a','b111','xy2'),('a','a','a','c111','xy3'),('a','a','a','d111','xy4'),
('a','a','b','e112','xy1'),('a','a','b','f112','xy2'),('a','a','b','g112','xy3'),('a','a','b','h112','xy4'),
('a','b','a','i121','xy1'),('a','b','a','j121','xy2'),('a','b','a','k121','xy3'),('a','b','a','l121','xy4'),
('a','b','b','m122','xy1'),('a','b','b','n122','xy2'),('a','b','b','o122','xy3'),('a','b','b','p122','xy4'),
('b','a','a','a211','xy1'),('b','a','a','b211','xy2'),('b','a','a','c211','xy3'),('b','a','a','d211','xy4'),
('b','a','b','e212','xy1'),('b','a','b','f212','xy2'),('b','a','b','g212','xy3'),('b','a','b','h212','xy4'),
('b','b','a','i221','xy1'),('b','b','a','j221','xy2'),('b','b','a','k221','xy3'),('b','b','a','l221','xy4'),
('b','b','b','m222','xy1'),('b','b','b','n222','xy2'),('b','b','b','o222','xy3'),('b','b','b','p222','xy4'),
('c','a','a','a311','xy1'),('c','a','a','b311','xy2'),('c','a','a','c311','xy3'),('c','a','a','d311','xy4'),
('c','a','b','e312','xy1'),('c','a','b','f312','xy2'),('c','a','b','g312','xy3'),('c','a','b','h312','xy4'),
('c','b','a','i321','xy1'),('c','b','a','j321','xy2'),('c','b','a','k321','xy3'),('c','b','a','l321','xy4'),
('c','b','b','m322','xy1'),('c','b','b','n322','xy2'),('c','b','b','o322','xy3'),('c','b','b','p322','xy4'),
('d','a','a','a411','xy1'),('d','a','a','b411','xy2'),('d','a','a','c411','xy3'),('d','a','a','d411','xy4'),
('d','a','b','e412','xy1'),('d','a','b','f412','xy2'),('d','a','b','g412','xy3'),('d','a','b','h412','xy4'),
('d','b','a','i421','xy1'),('d','b','a','j421','xy2'),('d','b','a','k421','xy3'),('d','b','a','l421','xy4'),
('d','b','b','m422','xy1'),('d','b','b','n422','xy2'),('d','b','b','o422','xy3'),('d','b','b','p422','xy4');
--#
-- source: t/select_distinct_debug.test:52
CREATE INDEX idx_t1_0 ON t1 (a1);
--#
-- source: t/select_distinct_debug.test:53
CREATE INDEX idx_t1_1 ON t1 (a1,a2,b,c);
--#
-- source: t/select_distinct_debug.test:54
CREATE INDEX idx_t1_2 on t1 (a1,a2,b);
--#
-- source: t/select_distinct_debug.test:70
SELECT @@innodb_purge_stop_now INTO @old_val;
--#
-- source: t/select_distinct_debug.test:73
DELETE FROM t1 WHERE a1 = 'b';
--#
-- source: t/select_distinct_debug.test:75
SELECT DISTINCT a1
FROM t1
WHERE a1 IN ('a', 'd')
    AND a2 = 'b';
--#
-- source: t/select_for_update.test:10
create procedure p1()
begin
  declare counter integer default 0;
  declare continue handler for sqlexception begin set counter = counter + 1;end;
  repeat
   if rand()>0.5 then start transaction; end if;
   if rand()>0.5 then select count(*) from t1 for update; end if;
   update t1 set a = 1 where a >= 0;
   set counter = counter + 1;
  until counter >= 50 end repeat;
end $
delimiter ;$

--enable_connect_log
--connect(con1, localhost, root)
--disable_result_log
--send call p1();   
--connection default
call p1();
--connection con1
--echo reap
--reap
--echo reap done
--disconnect con1
--source include/wait_until_disconnected.inc 
--enable_result_log
--connection default
--disable_connect_log

drop procedure p1;
drop table t1;
--#
-- source: t/select_found.test:10
create table t1 (a int not null auto_increment, b int not null, primary key(a));
--#
-- source: t/select_found.test:11
insert into t1 (b) values (2),(3),(5),(5),(5),(6),(7),(9);
--#
-- source: t/select_found.test:14
select SQL_CALC_FOUND_ROWS * from t1 limit 1;
--#
-- source: t/select_found.test:16
select SQL_BUFFER_RESULT SQL_CALC_FOUND_ROWS * from t1 limit 1;
--#
-- source: t/select_found.test:18
select SQL_CALC_FOUND_ROWS * from t1 order by b desc limit 1;
--#
-- source: t/select_found.test:20
select SQL_CALC_FOUND_ROWS distinct b from t1 limit 1;
--#
-- source: t/select_found.test:22
select SQL_CALC_FOUND_ROWS b,count(*) as c from t1 group by b order by c desc limit 1;
--#
-- source: t/select_found.test:24
select SQL_CALC_FOUND_ROWS * from t1 left join t1 as t2 on (t1.b=t2.a) limit 2,1;
--#
-- source: t/select_found.test:31
select SQL_CALC_FOUND_ROWS * from t1 limit 10 offset 100;
--#
-- source: t/select_found.test:39
create table t1 (a int not null primary key);
--#
-- source: t/select_found.test:41
select sql_calc_found_rows a from t1 where a in (1,2,3) order by a desc limit 0,2;
--#
-- source: t/select_found.test:42
select FOUND_ROWS();
--#
-- source: t/select_found.test:43
select sql_calc_found_rows a from t1 where a in (1,2,3) order by a+2 desc limit 0,2;
--#
-- source: t/select_found.test:51
CREATE TABLE t1 (
`id` smallint(5) unsigned NOT NULL auto_increment,
`kid` smallint(5) unsigned NOT NULL default '0',
PRIMARY KEY (`id`),
KEY `kid` (`kid`)
) charset utf8mb4;
--#
-- source: t/select_found.test:58
CREATE TABLE t2 (
  id smallint(5) unsigned NOT NULL auto_increment,
  name varchar(50) NOT NULL default '',
  email varchar(50) NOT NULL default '',
  PRIMARY KEY  (id),
  UNIQUE KEY e_n (email,name)
) charset utf8mb4;
--#
-- source: t/select_found.test:89
SELECT SQL_CALC_FOUND_ROWS DISTINCT email FROM t2 LEFT JOIN t1  ON kid = t2.id WHERE t1.id IS NULL order by email LIMIT 10;
--#
-- source: t/select_found.test:92
SELECT DISTINCT email FROM t2 LEFT JOIN t1  ON kid = t2.id WHERE t1.id IS NULL LIMIT 10;
--#
-- source: t/select_found.test:93
SELECT DISTINCT email FROM t2 LEFT JOIN t1  ON kid = t2.id WHERE t1.id IS NULL ORDER BY email LIMIT 10;
--#
-- source: t/select_found.test:94
INSERT INTO `t1` (`id`, `kid`) VALUES ('0', '150');
--#
-- source: t/select_found.test:96
SELECT SQL_CALC_FOUND_ROWS DISTINCT email FROM t2 LEFT JOIN t1  ON kid = t2.id WHERE t1.id IS NULL LIMIT 10;
--#
-- source: t/select_found.test:105
CREATE TABLE `t1` (
  `titre` char(80) NOT NULL default '',
  `numeropost` mediumint(8) unsigned NOT NULL auto_increment,
  `maxnumrep` int(10) unsigned NOT NULL default '0',
  PRIMARY KEY  (`numeropost`),
  KEY `maxnumrep` (`maxnumrep`)
) ENGINE=MyISAM ROW_FORMAT=FIXED;
--#
-- source: t/select_found.test:112
INSERT INTO t1 (titre,maxnumrep) VALUES
('test1','1'),('test2','2'),('test3','3');
--#
-- source: t/select_found.test:114
SELECT SQL_CALC_FOUND_ROWS titre,numeropost,maxnumrep FROM t1 WHERE numeropost IN (1,2) ORDER BY maxnumrep DESC LIMIT 0, 1;
--#
-- source: t/select_found.test:116
SELECT SQL_CALC_FOUND_ROWS 1 FROM (SELECT 1) as a LIMIT 0;
--#
-- source: t/select_found.test:118
SELECT SQL_CALC_FOUND_ROWS * FROM t1 WHERE numeropost > 1  LIMIT 0;
--#
-- source: t/select_found.test:120
SELECT SQL_CALC_FOUND_ROWS * FROM t1 LIMIT 0;
--#
-- source: t/select_found.test:122
SELECT SQL_CALC_FOUND_ROWS * FROM t1 ORDER BY numeropost  LIMIT 0;
--#
-- source: t/select_found.test:130
create table t1 (id int, primary key (id));
--#
-- source: t/select_found.test:132
select SQL_CALC_FOUND_ROWS * from t1 where id > 3 limit 0, 1;
--#
-- source: t/select_found.test:134
select SQL_CALC_FOUND_ROWS * from t1 where id > 3 AND 1=2 limit 0, 1;
--#
-- source: t/select_found.test:136
select SQL_CALC_FOUND_ROWS * from t1 where id > 6 limit 0, 1;
--#
-- source: t/select_found.test:146
CREATE TABLE t1 ( a int not null, b int not null, KEY ab(a,b) );
--#
-- source: t/select_found.test:147
INSERT INTO t1 VALUES ( 47,    1  );
--#
-- source: t/select_found.test:148
INSERT INTO t1 VALUES ( 70,    1  );
--#
-- source: t/select_found.test:149
SELECT * FROM t1
WHERE
(
 ( b =1 AND a BETWEEN 14 AND 21 ) OR
 ( b =2 AND a BETWEEN 16 AND 18 ) OR
 ( b =3 AND a BETWEEN 15 AND 19 )
);
--#
-- source: t/select_found.test:160
CREATE TABLE t1 ( a integer, u varchar(15), r integer, key uao_idx( r, a, u));
--#
-- source: t/select_found.test:161
DELETE  FROM t1
WHERE (  r = 1 AND a IN ( 1, 2    ) AND ( u = 'w'   OR u LIKE 'w/%'   ) )
   OR (  r = 1 AND a IN (       3 ) AND ( u = 'w/U' OR u LIKE 'w/U/%' ) )
   OR (  r = 1 AND a IN ( 1, 2, 3 ) AND ( u = 'w'                     ) );
--#
-- source: t/select_found.test:171
CREATE TABLE t1 (a VARCHAR(16), UNIQUE(a));
--#
-- source: t/select_found.test:172
INSERT INTO t1 VALUES ('1'), ('2'), ('3');
--#
-- source: t/select_found.test:173
SELECT SQL_CALC_FOUND_ROWS * FROM t1 WHERE a = '2' LIMIT 0, 1;
--#
-- source: t/select_found.test:182
INSERT INTO t1 VALUES (0), (0), (1), (2);
--#
-- source: t/select_found.test:183
SELECT SQL_CALC_FOUND_ROWS * FROM t1 WHERE a = 0 GROUP BY a HAVING a > 10;
--#
-- source: t/select_found.test:191
SELECT 'foo';
--#
-- source: t/select_found.test:193
SELECT SQL_CALC_FOUND_ROWS 'foo';
--#
-- source: t/select_found.test:195
SELECT SQL_CALC_FOUND_ROWS 'foo' limit 0;
--#
-- source: t/select_found.test:199
SELECT SQL_CALC_FOUND_ROWS 'foo' UNION SELECT 'bar' LIMIT 0;
--#
-- source: t/select_found.test:207
INSERT INTO t1 VALUES (1,2), (1,3), (1,4), (1,5);
--#
-- source: t/select_found.test:208
SELECT SQL_CALC_FOUND_ROWS DISTINCT 'a' FROM t1 GROUP BY b LIMIT 2;
--#
-- source: t/select_found.test:222
(SELECT SQL_CALC_FOUND_ROWS * FROM t1 LIMIT 2 OFFSET 2)
UNION ALL
(SELECT 1 FROM t1 WHERE FALSE);
--#
-- source: t/select_found.test:233
CREATE TABLE t1 (c1 int) ;
--#
-- source: t/select_found.test:236
(SELECT SQL_CALC_FOUND_ROWS * FROM t1 WHERE false LIMIT 8, 1)
UNION ALL
(SELECT * FROM t1 LIMIT 4, 4);
--#
-- source: t/select_safe.test:10
create table t1 (a int auto_increment primary key, b char(20)) charset utf8mb4;
--#
-- source: t/select_safe.test:11
insert into t1 values(1,"test");
--#
-- source: t/select_safe.test:12
SELECT SQL_BUFFER_RESULT * from t1;
--#
-- source: t/select_safe.test:13
update t1 set b="a" where a=1;
--#
-- source: t/select_safe.test:15
insert into t1 values(1,"test"),(2,"test2");
--#
-- source: t/select_safe.test:18
select 1 from t1,t1 as t2,t1 as t3;
--#
-- source: t/select_safe.test:22
update t1 set b="a";
--#
-- source: t/select_safe.test:24
update t1 set b="a" where b="test";
--#
-- source: t/select_safe.test:28
delete from t1 where b="test";
--#
-- source: t/select_safe.test:30
delete from t1 where a+0=1;
--#
-- source: t/select_safe.test:35
select 1 from t1,t1 as t2,t1 as t3,t1 as t4,t1 as t5, t1 as t6;
--#
-- source: t/select_safe.test:43
update t1 set b="a" limit 1;
--#
-- source: t/select_safe.test:44
update t1 set b="a" where b="b" limit 2;
--#
-- source: t/select_safe.test:45
delete from t1 where b="test" limit 1;
--#
-- source: t/select_safe.test:46
delete from t1 where a+0=1 limit 2;
--#
-- source: t/select_safe.test:52
SELECT @@MAX_JOIN_SIZE, @@SQL_BIG_SELECTS;
--#
-- source: t/select_safe.test:53
insert into t1 values (null,"a"),(null,"a"),(null,"a"),(null,"a"),(null,"a"),(null,"a"),(null,"a"),(null,"a"),(null,"a"),(null,"a");
--#
-- source: t/select_safe.test:55
SELECT * from t1 order by a;
--#
-- source: t/select_safe.test:70
explain select STRAIGHT_JOIN * from t1,t1 as t2 where t1.b=t2.b;
--#
-- source: t/select_safe.test:87
select * from (select * from t1) x;
--#
-- source: t/select_safe.test:95
select * from (select a.a as aa, b.a as ba from t1 a, t1 b) x;
--#
-- source: t/select_safe.test:100
select * from (select 1 union select 2 union select 3) x;
--#
-- source: t/select_safe.test:111
CREATE TABLE t1 (c1 INT NOT NULL, c2 VARCHAR(200) NOT NULL,
                 UNIQUE KEY idx1 (c1), UNIQUE KEY idx2 (c2));
--#
-- source: t/select_safe.test:113
CREATE TABLE t2 (c1 INT NOT NULL, c2 VARCHAR(200) NOT NULL,
                 UNIQUE KEY idx1 (c1));
--#
-- source: t/select_safe.test:115
INSERT INTO t1 VALUES (1, 'a'), (2, 'b'), (3, 'c'), (4, 'd');
--#
-- source: t/select_safe.test:116
INSERT INTO t2 VALUES (11, 'a'), (12, 'b'), (3, 'c'), (14, 'd');
--#
-- source: t/select_safe.test:196
CREATE TABLE t1(id INT PRIMARY KEY, x INT);
--#
-- source: t/select_safe.test:197
INSERT INTO t1
WITH RECURSIVE qn AS (SELECT 1 AS n UNION ALL SELECT 1+n FROM qn WHERE n < 100)
SELECT n, n FROM qn;
--#
-- source: t/select_safe.test:202
CREATE TABLE t2(id INT PRIMARY KEY, x INT);
--#
-- source: t/select_safe.test:203
INSERT INTO t2 SELECT * FROM t1 WHERE id <= 10;
--#
-- source: t/select_safe.test:208
SELECT  
COUNT(*) FROM t1, t2 WHERE t1.x = t2.x;
--#
-- source: t/select_safe.test:218
SELECT  
COUNT(*) FROM t1, t2 WHERE t1.id = t2.x;
--#
-- source: t/select_safe.test:225
SELECT   COUNT(x) FROM t1
UNION ALL SELECT COUNT(x) FROM t2;
--#
-- source: t/select_safe.test:227
SELECT   COUNT(x) FROM t1
UNION SELECT COUNT(x) FROM t2;
--#
-- source: t/select_safe.test:244
SELECT   COUNT(*) FROM t1, t2
WHERE t1.x=t2.x AND (SELECT MAX(t1.id+t2.id+t3.id) FROM t2 AS t3);
--#
-- source: t/select_safe.test:262
SELECT COUNT(*) FROM t1 LEFT JOIN t2
ON t1.x=t2.x AND (SELECT MAX(t1.id+t2.id+t3.id) FROM t2 AS t3);
--#
-- source: t/select_safe.test:282
SELECT COUNT(*) FROM t1, t2
WHERE t1.x=t2.x AND (SELECT DISTINCT t3.x>0 FROM t2 AS t3);
--#
-- source: t/select_safe.test:292
SELECT   COUNT(*) FROM
(SELECT DISTINCT x FROM t1) AS dt1,
(SELECT DISTINCT x FROM t2) AS dt2 WHERE dt1.x=dt2.x;
--#
-- source: t/select_safe.test:303
CREATE TABLE t(id INT PRIMARY KEY AUTO_INCREMENT, x INT, y INT, KEY (x));
--#
-- source: t/select_safe.test:304
INSERT INTO t(x, y) VALUES (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
                           (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/select_safe.test:306
INSERT INTO t(x, y) SELECT x, y FROM t;
--#
-- source: t/select_safe.test:314
SELECT 1 FROM t LIMIT 10;
--#
-- source: t/select_safe.test:316
SELECT x FROM t ORDER BY x LIMIT 10;
--#
-- source: t/select_safe.test:318
SELECT * FROM t ORDER BY id LIMIT 10;
--#
-- source: t/select_safe.test:352
SELECT 1 FROM t WHERE y = 3 ORDER BY x LIMIT 3;
--#
-- source: t/select_safe.test:358
SELECT   y FROM t ORDER BY y LIMIT 10;
--#
-- source: t/select_safe.test:366
SELECT SUM(y) FROM t LIMIT 10;
--#
-- source: t/select_safe.test:368
SELECT SUM(y) FROM t GROUP BY x LIMIT 10;
--#
-- source: t/select_safe.test:370
SELECT SUM(x) FROM t GROUP BY y LIMIT 10;
--#
-- source: t/select_safe.test:382
(SELECT 1 FROM t LIMIT 3) UNION DISTINCT (SELECT 1 FROM t LIMIT 4);
--#
-- source: t/select_safe.test:384
(SELECT 1 FROM t LIMIT 3) UNION DISTINCT (SELECT 1 FROM t LIMIT 4) LIMIT 1;
--#
-- source: t/select_safe.test:386
(SELECT 1 FROM t LIMIT 3) UNION ALL (SELECT 1 FROM t LIMIT 4);
--#
-- source: t/select_safe.test:388
(SELECT 1 FROM t LIMIT 3) UNION ALL (SELECT 1 FROM t LIMIT 4) LIMIT 10;
--#
-- source: t/select_safe.test:400
(SELECT 1 FROM t LIMIT 3) UNION ALL (SELECT 1 FROM t LIMIT 4) LIMIT 5;
--#
-- source: t/select_safe.test:414
SELECT 1 FROM t AS t1, t AS t2 WHERE t1.x = t2.x LIMIT 16;
--#
-- source: t/select_safe.test:423
SELECT 1 FROM t AS t1, t AS t2 WHERE t1.y = t2.y LIMIT 16;
--#
-- source: t/sensitive_variables_permission.test:21
SELECT @@global.test_component.sensitive_string_1;
--#
-- source: t/sensitive_variables_permission.test:24
SELECT @@session.test_component.sensitive_string_1;
--#
-- source: t/sensitive_variables_permission.test:27
SELECT @@global.test_component.sensitive_ro_string_1;
--#
-- source: t/sensitive_variables_permission.test:30
SELECT @@session.test_component.sensitive_ro_string_1;
--#
-- source: t/sensitive_variables_permission.test:57
SELECT @@session.session_track_system_variables INTO @save_session_track_system_variables;
--#
-- source: t/sensitive_variables_permission.test:58
SELECT @@session.autocommit INTO @save_session_autocommit;
--#
-- source: t/sensitive_variables_permission.test:173
SELECT @@session.debug_sensitive_session_string INTO @save_debug_sensitive_session_string;
--#
-- source: t/sensitive_variables_persistence_without_keyring.test:25
SELECT @@global.persist_sensitive_variables_in_plaintext;
--#
-- source: t/sensitive_variables_persistence_without_keyring.test:77
SELECT a.variable_name, b.variable_value, a.variable_source FROM performance_schema.variables_info AS a, performance_schema.global_variables AS b WHERE a.variable_name = b.variable_name AND a.variable_name LIKE 'test_component.sensitive%';
--#
-- source: t/sensitive_variables_rewrite.test:52
SELECT COUNT(*) FROM mysql.general_log WHERE argument LIKE ('%haha%');
--#
-- source: t/sensitive_variables_rewrite.test:55
SELECT COUNT(*) FROM mysql.general_log WHERE argument LIKE ('%REDACTED%');
--#
-- source: t/sensitive_variables_rewrite.test:58
SELECT argument FROM mysql.general_log WHERE argument LIKE ('SET%');
--#
-- source: t/sensitive_variables_upgrade.test:22
SELECT * FROM performance_schema.persisted_variables ORDER BY variable_name ASC;
--#
-- source: t/sensitive_variables_upgrade.test:25
SELECT @@global.partial_revokes;
--#
-- source: t/sensitive_variables_upgrade.test:26
SELECT @@global.auto_increment_increment;
--#
-- source: t/sensitive_variables_upgrade.test:28
SELECT @@global.back_log;
--#
-- source: t/server_offline_2.test:8
SELECT * FROM performance_schema.global_variables WHERE variable_name LIKE '%offline_mode%';
--#
-- source: t/server_offline_4.test:21
CREATE TABLE t2 (c1 int,c2 char(10));
--#
-- source: t/server_offline_4.test:22
INSERT INTO t2 VALUES (1,'aaaaaaaaaa');
--#
-- source: t/server_offline_4.test:23
INSERT INTO t2 VALUES (2,'bbbbbbbbbb');
--#
-- source: t/server_offline_4.test:35
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "alter table t2 add column j int";
--#
-- source: t/server_offline_4.test:47
SELECT COUNT(USER) FROM INFORMATION_SCHEMA.PROCESSLIST;
--#
-- source: t/server_offline_4.test:55
SELECT * FROM t2 ORDER BY c1;
--#
-- source: t/server_offline_7.test:26
SELECT COUNT(USER) FROM INFORMATION_SCHEMA.PROCESSLIST WHERE DB LIKE 'wl3836';
--#
-- source: t/server_offline_7.test:40
CREATE TABLE t1 (id INT PRIMARY KEY AUTO_INCREMENT) ENGINE=MYISAM;
--#
-- source: t/server_offline_7.test:41
CREATE TABLE t2 (id INT UNSIGNED NOT NULL);
--#
-- source: t/server_offline_7.test:43
INSERT INTO t1 VALUES
(0),(0),(0),(0),(0),(0),(0),(0), (0),(0),(0),(0),(0),(0),(0),(0),
(0),(0),(0),(0),(0),(0),(0),(0), (0),(0),(0),(0),(0),(0),(0),(0),
(0),(0),(0),(0),(0),(0),(0),(0), (0),(0),(0),(0),(0),(0),(0),(0),
(0),(0),(0),(0),(0),(0),(0),(0), (0),(0),(0),(0),(0),(0),(0),(0);
--#
-- source: t/server_offline_7.test:49
INSERT t1 SELECT 0 FROM t1 AS a1, t1 AS a2 LIMIT 4032;
--#
-- source: t/server_offline_7.test:52
INSERT INTO t2 SELECT id FROM t1;
--#
-- source: t/server_offline_7.test:58
(SELECT DISTINCT a.id FROM t2 a, t2 b, t2 c, t2 d
     GROUP BY ACOS(1/a.id), b.id, c.id, d.id
     HAVING a.id BETWEEN 10 AND 20);
--#
-- source: t/session_tracker.test:18
SELECT @@session.session_track_schema;
--#
-- source: t/session_tracker.test:19
SELECT @@session.session_track_system_variables;
--#
-- source: t/session_tracker.test:22
SELECT @@global.session_track_schema;
--#
-- source: t/session_tracker.test:34
SELECT @@session.character_set_client, @@session.character_set_results, @@session.character_set_connection;
--#
-- source: t/session_tracker.test:48
SELECT @@session.time_zone;
--#
-- source: t/session_tracker.test:100
SELECT @@session.sql_mode;
--#
-- source: t/session_tracker.test:149
CREATE PROCEDURE my_proc() BEGIN
  SET @@session.autocommit=OFF;
  SET @@session.time_zone='-6:00';
  SET @@session.transaction_isolation='READ-COMMITTED';
END;|

DELIMITER ;|
CALL my_proc;
CALL my_proc;
DROP PROCEDURE my_proc;

--echo 
SHOW VARIABLES LIKE 'var1';
SHOW VARIABLES LIKE 'var1';
--echo 
SET @@session.session_track_system_variables='var1,sql_mode,var2';
SELECT @@session.session_track_system_variables;
--echo

SET @@session.sql_mode='ANSI';

--echo 
--echo
SELECT @@session.sql_mode;
SET @@session.sql_mode=@@session.sql_mode;

--echo 
--echo
SET @@session.session_track_system_variables='session_track_system_variables';
SELECT @@session.session_track_system_variables;

--echo
--echo 
--echo
SELECT @@session.session_track_schema;

USE mysql;
USE test;
--echo 
--error ER_BAD_DB_ERROR
USE non_existing_db;
USE mysql;
USE mysql;
USE test;

--echo 
--echo
SET @@session.session_track_schema=false;
SELECT @@session.session_track_schema;

--echo 
USE mysql;
--echo 
USE test;
--echo

--echo 
--echo
--error ER_WRONG_VALUE_FOR_VAR
SET @@session.session_track_schema=ONN;
SELECT @@session.session_track_schema;

--echo 
USE mysql;
--echo 
USE test;
--echo

--echo 
SET @@session.session_track_schema=ON;
USE test;

--echo 
--error ER_WRONG_VALUE_FOR_VAR
SET @@session.session_track_schema=OFFF;
USE test;

--echo 
--echo
--change_user root,,mysql

--echo 
--echo 
--echo
SET @@session.session_track_schema=OFF;
SELECT @@global.session_track_schema;
SELECT @@session.session_track_schema;
SET @@session.session_track_schema=@@global.session_track_schema;
SELECT @@session.session_track_schema;

--disable_session_track_info

--echo 
--echo 
--echo 
--echo 

call mtr.add_suppression("Dictionary file not specified");

SELECT @@global.session_track_system_variables;
SELECT @@session.session_track_system_variables;
--echo

SET @@session.session_track_system_variables='validate_password_policy,autocommit';

--echo 
--replace_regex /\.dll/.so/
eval INSTALL PLUGIN validate_password SONAME '$VALIDATE_PASSWORD';
--echo 
--echo

SELECT @@session.session_track_system_variables;
--echo 
SET @@session.session_track_system_variables='validate_password_policy,autocommit';
--echo

--echo 
UNINSTALL PLUGIN validate_password;


--echo 
--echo 
--echo 

--enable_session_track_info

--echo
--echo 
--echo 
--echo 
--echo 
--echo 

--echo 
--echo 
--echo 
--echo 

--echo 
--reset_connection

CREATE TABLE test.t(i INT);
SET @@session.session_track_state_change=ON;
--echo 
--echo expect 1
CREATE TEMPORARY TABLE test.t1(i INT);
--echo expect 1
DROP TEMPORARY TABLE test.t1;

SET @@session.session_track_state_change=OFF;
--echo 
CREATE TEMPORARY TABLE test.t1(i INT);
DROP TEMPORARY TABLE test.t1;

CREATE TEMPORARY TABLE test.t1(i INT);
SET @@session.session_track_state_change=ON;
--echo expect 1
ALTER TABLE test.t1 ADD COLUMN (j INT);
--echo expect 1
DROP TEMPORARY TABLE test.t1;

SET @@session.session_track_state_change=ON;
--echo 
--echo expect 1
PREPARE p1 FROM 'SELECT i FROM test.t';
--echo expect 1
DEALLOCATE PREPARE p1;

SET @@session.session_track_state_change=OFF;
--echo 
PREPARE p1 FROM 'SELECT i FROM test.t';
DEALLOCATE PREPARE p1;

SET @@session.session_track_state_change=ON;
--echo 
--echo expect 1
SET NAMES 'utf8mb3';

SET @@session.session_track_state_change=OFF;
--echo 
SET NAMES 'utf8mb3';

--echo 
--reset_connection

SET @@session.session_track_state_change=ON;
--echo 
--echo expect 1
USE test;

SET @@session.session_track_state_change=OFF;
--echo 
USE test;

--echo 
--reset_connection

SET @@session.session_track_state_change=ON;
--echo 
--echo expect 1
SET @var1=20;

SET @@session.session_track_state_change=OFF;
--echo 
SET @var1=20;

--echo 
--reset_connection

--echo
--echo 
--echo

SET @@session.session_track_state_change=ON;
--echo 
PREPARE p1 FROM 'SELECT i FROM test.t';
--echo 
PREPARE p2 FROM 'SELECT i FROM test.t';
--echo 
DEALLOCATE PREPARE p1;
--echo expect 1
CREATE TEMPORARY TABLE test.t1(i INT);
--echo expect 1
DROP TEMPORARY TABLE test.t1;
--echo 
DEALLOCATE PREPARE p2;

SET @@session.session_track_state_change=ON;
--echo 
USE test;
--echo 
SET @var3= 10;
--echo 
CREATE TEMPORARY TABLE test.t1(i INT);
--echo 
ALTER TABLE test.t1 ADD COLUMN (j INT);
--echo expect 1
DROP TEMPORARY TABLE test.t1;
--reset_connection

--echo
--echo 
--echo

--echo 
SET @@session.session_track_state_change=OFF;
USE test;
SET @@session.session_track_state_change=ON;
--echo 
PREPARE p1 FROM 'SELECT i FROM test.t';
--echo 
--echo 
DEALLOCATE PREPARE p1;

--echo 
SET @@session.session_track_state_change=OFF;
PREPARE p1 FROM 'SELECT i FROM test.t';
SET @@session.session_track_state_change=ON;
--echo 
CREATE TEMPORARY TABLE test.t1(i INT);
--echo 
--echo 
DROP TEMPORARY TABLE test.t1;
--echo 
DEALLOCATE PREPARE p1;

--echo 
SET @@session.session_track_state_change=OFF;
SET @var1= 20;
SET @@session.session_track_state_change=ON;
--echo 
PREPARE p1 FROM 'SELECT i FROM test.t';
--echo 
DEALLOCATE PREPARE p1;

--echo 
SET @@session.session_track_state_change=OFF;
SET autocommit= 1;
SET @@session.session_track_state_change=ON;
--echo 
PREPARE p1 FROM 'SELECT i FROM test.t';
--echo 
CREATE TEMPORARY TABLE test.t1(i INT);
--echo 
DROP TEMPORARY TABLE test.t1;
--echo 
DEALLOCATE PREPARE p1;

--echo 
SET @@session.session_track_state_change=OFF;
CREATE TEMPORARY TABLE test.t1(i INT);
SET @@session.session_track_state_change=ON;
--echo 
PREPARE p1 FROM 'SELECT i FROM test.t';
--echo 
DEALLOCATE PREPARE p1;

--echo 
--reset_connection

--echo
--echo 
--echo

SET @@session.session_track_state_change=1;
--echo 
PREPARE p1 FROM 'SELECT i FROM test.t';
SET @@session.session_track_state_change=0;
EXECUTE p1;
SET @@session.session_track_state_change=True;
--echo 
DEALLOCATE PREPARE p1;
SET @@session.session_track_state_change=falSe;
DROP TABLE test.t;

--echo
--echo 
--echo

--error ER_WRONG_VALUE_FOR_VAR
SET @@session.session_track_state_change=oNN;
--error ER_WRONG_VALUE_FOR_VAR
SET @@session.session_track_state_change=FALS;
--error ER_WRONG_VALUE_FOR_VAR
SET @@session.session_track_state_change=20;
--error ER_WRONG_VALUE_FOR_VAR
SET @@session.session_track_state_change=OFFF;
--error ER_WRONG_VALUE_FOR_VAR
SET @@session.session_track_state_change=NULL;
--error ER_WRONG_VALUE_FOR_VAR
SET @@session.session_track_state_change='';

--echo
--echo 
--echo

--echo 
SET @@session.session_track_system_variables='time_zone,transaction_isolation';
SET @@session.time_zone='-6:00';
SET @@session.session_track_state_change=1;
--echo 
SET @@session.transaction_isolation='READ-COMMITTED';
--echo 
SET @var2= 20;

--echo 
SET @@session.session_track_state_change=1;
SET @@session.session_track_schema=1;
--echo 
USE test;

--echo 
--echo 
SET @@session.time_zone='-6:00';
SET @@session.session_track_state_change=1;
--echo 
SET @var2= 20;
SET @@session.session_track_schema=1;
--echo 
USE test;

--echo 
SET @@session.session_track_state_change=1;
--echo 
SET @@session.session_track_system_variables='transaction_isolation';
--echo 
SET @@session.session_track_schema=1;
--echo 
SET @@session.session_track_state_change=1;
SET @@session.session_track_state_change=0;

--echo 

SET @@session.session_track_state_change=1;
SELECT @@session.session_track_state_change;
--reset_connection
--echo 
SELECT @@session.session_track_state_change;

--echo 

--reset_connection
SHOW VARIABLES like 'session_track_state_change';
SET @@session.session_track_state_change=1;
SHOW VARIABLES like 'session_track_state_change';
--reset_connection
SHOW VARIABLES like 'session_track_state_change';

connection default;

--echo 
--echo 
--echo 

delimiter $;
create function f() returns longtext no sql
begin
  declare continue handler for sqlexception begin end;
  replace into asd values();
  return 'a';
end $
delimiter ;$

set session_track_system_variables=f();
set session_track_system_variables=DEFAULT;

drop function f;

--echo
--echo
--#
-- source: t/session_tracker_trx_state.test:78
SELECT @@session.session_track_system_variables INTO @old_track_list;
--#
-- source: t/session_tracker_trx_state.test:83
SELECT @@session.session_track_state_change INTO @old_track_enable;
--#
-- source: t/session_tracker_trx_state.test:86
SELECT @@session.session_track_transaction_info INTO @old_track_tx;
--#
-- source: t/session_tracker_trx_state.test:108
CREATE TABLE t1 (f1 INT) ENGINE="InnoDB";
--#
-- source: t/session_tracker_trx_state.test:135
SELECT f1 FROM t1 LIMIT 1 INTO @dummy;
--#
-- source: t/session_tracker_trx_state.test:137
SELECT f1 FROM t1;
--#
-- source: t/session_tracker_trx_state.test:140
BEGIN WORK;
--#
-- source: t/session_tracker_trx_state.test:145
SELECT RAND(22) INTO @dummy;
--#
-- source: t/session_tracker_trx_state.test:168
CREATE TABLE t2 (f1 INT) ENGINE="InnoDB";
--#
-- source: t/session_tracker_trx_state.test:366
ALTER TABLE t1 ADD COLUMN f2 INT;
--#
-- source: t/session_tracker_trx_state.test:371
INSERT INTO t1 VALUES(2,2);
--#
-- source: t/session_tracker_trx_state.test:373
ALTER TABLE t1 ADD COLUMN f3 INT;
--#
-- source: t/session_tracker_trx_state_myisam.test:92
CREATE TABLE t2 (f1 INT) ENGINE="MyISAM";
--#
-- source: t/session_tracker_trx_state_myisam.test:95
SELECT 1 FROM DUAL;
--#
-- source: t/session_tracker_trx_state_myisam.test:123
SELECT 1 FROM DUAL INTO @x;
--#
-- source: t/session_tracker_trx_state_myisam.test:152
SELECT f1 FROM t2;
--#
-- source: t/session_tracker_trx_state_myisam.test:188
SELECT 1 FROM DUAL INTO @dummy;
--#
-- source: t/session_tracker_trx_state_myisam.test:209
COMMIT; INSERT INTO t2 VALUES (1); BEGIN; |
delimiter ;|
COMMIT;
DROP TABLE t2;
--echo 
CREATE TABLE t1 (f1 INT) ENGINE="InnoDB";
CREATE TABLE t2 (f1 INT) ENGINE="MyISAM";
BEGIN;




delimiter;
--#
-- source: t/session_tracker_trx_state_myisam.test:222
COMMIT; INSERT INTO t2 VALUES (1); BEGIN; INSERT INTO t1 VALUES (99); |
delimiter ;|
COMMIT;
DROP TABLE t1;
DROP TABLE t2;
--echo


--echo 
--echo 
--echo 
--echo 
CREATE TABLE t1 (f1 INT) ENGINE="InnoDB";
CREATE TABLE t2 (f1 INT) ENGINE="MyISAM";
INSERT INTO t1 VALUES (1);
INSERT INTO t2 VALUES (2);
DELIMITER;
--#
-- source: t/session_tracker_trx_state_myisam.test:239
CREATE PROCEDURE proc1()
BEGIN
  SET @dummy = 0;
  IF (SELECT f1 FROM t1) THEN
    SET @dummy = 1;
  END IF;
END|
CREATE PROCEDURE proc2()
BEGIN
  CALL proc1();
  UPDATE t1 SET f1=4;
END|
CREATE PROCEDURE proc3()
BEGIN
  DECLARE x CHAR(36);
  SET x=UUID();
END|
CREATE PROCEDURE proc4(x CHAR(36))
BEGIN
END|
CREATE PROCEDURE proc5()
BEGIN
  SELECT f1 FROM t1;
  SELECT f1 FROM t2;
END|
CREATE PROCEDURE proc6a()
BEGIN
  IF (SELECT f1 FROM t1) THEN
    SET @dummy = 1;
  END IF;
  ALTER TABLE t1 ADD COLUMN f2 INT;
  IF (SELECT f1 FROM t2) THEN
    SET @dummy = 1;
  END IF;
END|
CREATE PROCEDURE proc6b()
BEGIN
  SELECT f1 FROM t1;
  ALTER TABLE t1 ADD COLUMN f3 INT;
  SELECT f1 FROM t2;
END|
CREATE PROCEDURE proc7(x INT)
BEGIN
  SELECT f1   FROM t1;
  SELECT f1*2 FROM t1;
END|
CREATE PROCEDURE proc8(x INT)
BEGIN
  SELECT f1   FROM t1;
  IF (SELECT f1 FROM t2) THEN
    SET @dummy = 1;
  END IF;
END|
CREATE PROCEDURE proc9(x INT)
BEGIN
  SELECT f1   FROM t1;
  IF (SELECT f1 FROM t1) THEN
    SET @dummy = 1;
  END IF;
END|
DELIMITER ;|
BEGIN;
--echo 
CALL proc3();
--echo 
CALL proc1();
--echo 
CALL proc2();
COMMIT;
BEGIN;
CALL proc4(UUID());
COMMIT;
--echo 
--echo 
CALL proc5();
--echo
BEGIN;
--echo 
--echo 
CALL proc5();
COMMIT;
SET autocommit=0;
--echo 
--echo 
CALL proc5();
COMMIT;
--echo
BEGIN;
--echo 
--echo 
CALL proc5();
COMMIT;
--echo
--echo 
BEGIN;
--echo 
--echo 
CALL proc6b();
COMMIT;
BEGIN;
--echo 
--echo 
CALL proc6a();
COMMIT;
--echo
--echo 
BEGIN;

SELECT 1 FROM DUAL;
CALL proc7((SELECT f1 FROM t2));
COMMIT;
SET autocommit=1;
--echo 
BEGIN;

SELECT 1 FROM DUAL;
CALL proc7((SELECT f1 FROM t2));
COMMIT;
--echo 
CALL proc8((SELECT f1 FROM t2));
--echo
BEGIN;
--echo 
CALL proc8((SELECT f1 FROM t2));
COMMIT;
--echo
BEGIN;
--echo 
CALL proc9((SELECT f1 FROM t2));
COMMIT;
--echo
DROP PROCEDURE proc1;
DROP PROCEDURE proc2;
DROP PROCEDURE proc3;
DROP PROCEDURE proc4;
DROP PROCEDURE proc5;
DROP PROCEDURE proc6a;
DROP PROCEDURE proc6b;
DROP PROCEDURE proc7;
DROP PROCEDURE proc8;
DROP PROCEDURE proc9;
DROP TABLE t1;
DROP TABLE t2;
--echo 
--echo 
--echo 
--echo 
CREATE TABLE t2 (f1 INT) ENGINE="MyISAM";
BEGIN;
	




SELECT CONVERT_TZ('2004-01-01 12:00:00','GMT','MET');
COMMIT;
DROP TABLE t2;

--echo 
--echo 
--echo 
--echo 
--echo 
CREATE TABLE t1 (f1 INT) ENGINE="InnoDB";
CREATE TABLE t2 (f1 INT) ENGINE="MyISAM";
SET autocommit=0;
SELECT 1  FROM DUAL;
SELECT f1 FROM t1;
--echo 
UNLOCK TABLES;
--echo 
LOCK TABLES t1 WRITE;
INSERT INTO t1 VALUES (1);
INSERT INTO t1 VALUES (2);
SELECT f1 FROM t1;
COMMIT;
SET TRANSACTION READ ONLY;
SET TRANSACTION READ WRITE;
UNLOCK TABLES;
--echo
SET autocommit=1;
LOCK TABLE t1 WRITE, t2 WRITE;
INSERT INTO t2 VALUES (3);
INSERT INTO t1 VALUES (3);
SELECT f1 FROM t1 WHERE f1 > 2;
UNLOCK TABLES;
--echo 
SET SESSION session_track_transaction_info="CHARACTERISTICS";
LOCK TABLE t1 WRITE;
INSERT INTO t1 VALUES (3);
SELECT f1 FROM t1 WHERE f1 > 2;
UNLOCK TABLES;
SET session_track_transaction_info="STATE";
DROP TABLE t1;
DROP TABLE t2;

--echo 
--echo 
--echo 
--echo 

--disable_session_track_info

SET SESSION session_track_system_variables= @old_track_list;
SET SESSION session_track_state_change=@old_track_enable;
SET SESSION session_track_transaction_info=@old_track_tx;
--#
-- source: t/shm_server_restart.test:30
SELECT 100;
--#
-- source: t/show_check_cs.test:29
drop table if exists t1aa,t2aa;
--#
-- source: t/show_check_cs.test:33
delete from mysql.user where user='mysqltest_1' || user='mysqltest_2' || user='mysqltest_3';
--#
-- source: t/show_check_cs.test:34
delete from mysql.db where user='mysqltest_1' || user='mysqltest_2' || user='mysqltest_3';
--#
-- source: t/show_check_cs.test:39
create table t1 (a int not null primary key, b int not null,c int not null, key(b,c));
--#
-- source: t/show_check_cs.test:40
insert into t1 values (1,2,2),(2,2,3),(3,2,4),(4,2,4);
--#
-- source: t/show_check_cs.test:50
insert into t1 values (5,5,5);
--#
-- source: t/show_check_cs.test:103
create table t1 (
  test_set set( 'val1', 'val2', 'val3' ) not null default '',
  name char(20) default 'O''Brien' comment 'O''Brien as default',
  c int not null comment 'int column',
  `c-b` int comment 'name with a minus',
  `space 2` int comment 'name with a space'
  ) comment = 'it\'s a table' ;
--#
-- source: t/show_check_cs.test:117
create table t1 (a int not null, unique aa (a));
--#
-- source: t/show_check_cs.test:120
create table t1 (a int not null, primary key (a));
--#
-- source: t/show_check_cs.test:138
create table t1 (a decimal(9,2), b decimal (9,0), e double(9,2), f double(5,0), h float(3,2), i float(3,0));
--#
-- source: t/show_check_cs.test:147
create table t2 select max(a) from t1;
--#
-- source: t/show_check_cs.test:153
create table t1 (c decimal, d double, f float, r real);
--#
-- source: t/show_check_cs.test:157
create table t1 (c decimal(3,3), d double(3,3), f float(3,3));
--#
-- source: t/show_check_cs.test:168
CREATE TABLE ```ab``cd``` (i INT);
--#
-- source: t/show_check_cs.test:170
DROP TABLE ```ab``cd```;
--#
-- source: t/show_check_cs.test:172
CREATE TABLE ```ab````cd``` (i INT);
--#
-- source: t/show_check_cs.test:174
DROP TABLE ```ab````cd```;
--#
-- source: t/show_check_cs.test:176
CREATE TABLE ```a` (i INT);
--#
-- source: t/show_check_cs.test:178
DROP TABLE ```a`;
--#
-- source: t/show_check_cs.test:180
CREATE TABLE `a.1` (i INT);
--#
-- source: t/show_check_cs.test:182
DROP TABLE `a.1`;
--#
-- source: t/show_check_cs.test:186
CREATE TABLE """a" (i INT);
--#
-- source: t/show_check_cs.test:187
SHOW CREATE TABLE """a";
--#
-- source: t/show_check_cs.test:188
DROP TABLE """a";
--#
-- source: t/show_check_cs.test:199
CREATE TABLE `table` (i INT);
--#
-- source: t/show_check_cs.test:201
DROP TABLE `table`;
--#
-- source: t/show_check_cs.test:210
select @@max_heap_table_size;
--#
-- source: t/show_check_cs.test:212
CREATE TABLE t1 (
 a int(11) default NULL,
 KEY a USING BTREE (a)
) ENGINE=HEAP;
--#
-- source: t/show_check_cs.test:217
CREATE TABLE t2 (
 b int(11) default NULL,
 index(b)
) ENGINE=HEAP;
--#
-- source: t/show_check_cs.test:222
CREATE TABLE t3 (
 a int(11) default NULL,
 b int(11) default NULL,
 KEY a USING BTREE (a),
 index(b)
) ENGINE=HEAP;
--#
-- source: t/show_check_cs.test:231
insert into t3 values (1,1),(2,2);
--#
-- source: t/show_check_cs.test:235
insert into t1 values (3),(4);
--#
-- source: t/show_check_cs.test:236
insert into t2 values (3),(4);
--#
-- source: t/show_check_cs.test:237
insert into t3 values (3,3),(4,4);
--#
-- source: t/show_check_cs.test:242
insert into t2 values (5);
--#
-- source: t/show_check_cs.test:243
insert into t3 values (5,5);
--#
-- source: t/show_check_cs.test:247
delete from t1 where a=3;
--#
-- source: t/show_check_cs.test:248
delete from t2 where b=3;
--#
-- source: t/show_check_cs.test:265
delete from t1 where a=5;
--#
-- source: t/show_check_cs.test:266
delete from t2 where b=5;
--#
-- source: t/show_check_cs.test:267
delete from t3 where a=5;
--#
-- source: t/show_check_cs.test:280
create table mysqltest.t1(a int);
--#
-- source: t/show_check_cs.test:281
insert into mysqltest.t1 values(1);
--#
-- source: t/show_check_cs.test:330
CREATE TABLE t1(
  field1 text NOT NULL,
  PRIMARY KEY(field1(750))
);
--#
-- source: t/show_check_cs.test:384
SELECT 1 FROM t1;
--#
-- source: t/show_check_cs.test:385
SELECT 1 FROM t2;
--#
-- source: t/show_check_cs.test:447
select 1 from t1 limit 1;
--#
-- source: t/show_check_cs.test:535
CREATE TABLE t1(c INT NOT NULL PRIMARY KEY);
--#
-- source: t/show_check_cs.test:588
SELECT
  TABLE_CATALOG,
  TABLE_SCHEMA,
  TABLE_NAME,
  TABLE_TYPE,
  ENGINE,
  ROW_FORMAT,
  TABLE_COLLATION,
  CREATE_OPTIONS,
  TABLE_COMMENT
FROM INFORMATION_SCHEMA.TABLES
WHERE table_name = 't1';
--#
-- source: t/show_check_cs.test:605
SELECT
  TABLE_CATALOG,
  TABLE_SCHEMA,
  TABLE_NAME,
  COLUMN_NAME,
  COLUMN_DEFAULT,
  IS_NULLABLE,
  DATA_TYPE,
  CHARACTER_SET_NAME,
  COLLATION_NAME,
  COLUMN_TYPE,
  COLUMN_KEY,
  EXTRA,
  PRIVILEGES,
  COLUMN_COMMENT
FROM INFORMATION_SCHEMA.COLUMNS
WHERE table_name = 't1';
--#
-- source: t/show_check_cs.test:642
SELECT
  TRIGGER_CATALOG,
  TRIGGER_SCHEMA,
  TRIGGER_NAME,
  EVENT_MANIPULATION,
  EVENT_OBJECT_CATALOG,
  EVENT_OBJECT_SCHEMA,
  EVENT_OBJECT_TABLE,
  ACTION_CONDITION,
  ACTION_STATEMENT,
  ACTION_ORIENTATION,
  ACTION_TIMING,
  ACTION_REFERENCE_OLD_TABLE,
  ACTION_REFERENCE_NEW_TABLE,
  ACTION_REFERENCE_OLD_ROW,
  ACTION_REFERENCE_NEW_ROW,
  SQL_MODE,
  DEFINER
FROM INFORMATION_SCHEMA.TRIGGERS
WHERE trigger_name = 't1_bi';
--#
-- source: t/show_check_cs.test:671
SELECT *
FROM INFORMATION_SCHEMA.VIEWS
WHERE table_name = 'v1';
--#
-- source: t/show_check_cs.test:681
SELECT
  SPECIFIC_NAME,
  ROUTINE_CATALOG,
  ROUTINE_SCHEMA,
  ROUTINE_NAME,
  ROUTINE_TYPE,
  DTD_IDENTIFIER,
  ROUTINE_BODY,
  ROUTINE_DEFINITION,
  EXTERNAL_NAME,
  EXTERNAL_LANGUAGE,
  PARAMETER_STYLE,
  IS_DETERMINISTIC,
  SQL_DATA_ACCESS,
  SQL_PATH,
  SECURITY_TYPE,
  SQL_MODE,
  ROUTINE_COMMENT,
  DEFINER
FROM INFORMATION_SCHEMA.ROUTINES
WHERE routine_name = 'p1';
--#
-- source: t/show_check_cs.test:709
SELECT
  SPECIFIC_NAME,
  ROUTINE_CATALOG,
  ROUTINE_SCHEMA,
  ROUTINE_NAME,
  ROUTINE_TYPE,
  DTD_IDENTIFIER,
  ROUTINE_BODY,
  ROUTINE_DEFINITION,
  EXTERNAL_NAME,
  EXTERNAL_LANGUAGE,
  PARAMETER_STYLE,
  IS_DETERMINISTIC,
  SQL_DATA_ACCESS,
  SQL_PATH,
  SECURITY_TYPE,
  SQL_MODE,
  ROUTINE_COMMENT,
  DEFINER
FROM INFORMATION_SCHEMA.ROUTINES
WHERE routine_name = 'f1';
--#
-- source: t/show_check_cs.test:820
delete from mysql.user where user='mysqltest_4';
--#
-- source: t/show_check_cs.test:821
delete from mysql.db where user='mysqltest_4';
--#
-- source: t/show_check_cs.test:822
delete from mysql.tables_priv where user='mysqltest_4';
--#
-- source: t/show_check_cs.test:839
create table `mysqlttest\1`.`a\b` (a int);
--#
-- source: t/show_check_cs.test:844
drop table `mysqlttest\1`.`a\b`;
--#
-- source: t/show_check_cs.test:1002
CREATE TABLE t1(c1 CHAR(10));
--#
-- source: t/show_check_cs.test:1078
SELECT COUNT(*)=0 FROM INFORMATION_SCHEMA.PROCESSLIST WHERE
  INFO= "KILL QUERY $ID";
--#
-- source: t/show_check_cs.test:1198
DROP TRIGGER t1_bi;
--#
-- source: t/show_check_cs.test:1224
SELECT RELEASE_LOCK('t');
--#
-- source: t/show_check_cs.test:1247
CREATE TEMPORARY TABLE t1 (b INT);
--#
-- source: t/show_check_cs.test:1264
SHOW AUTHORS;
--#
-- source: t/show_check_cs.test:1266
SHOW CONTRIBUTORS;
--#
-- source: t/show_check_cs.test:1274
CREATE TABLE t1 (i CHAR(3),
                 n CHAR(20) CHARACTER SET utf8mb3 GENERATED ALWAYS AS (sha2(i,256)));
--#
-- source: t/show_check_cs.test:1282
CREATE TABLE `t1` (
  `i` char(3) DEFAULT NULL,
  `n` char(20) CHARACTER SET utf8mb3 GENERATED ALWAYS AS (sha2(i,256)) VIRTUAL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/show_check_cs.test:1325
CREATE TABLE t1 (c1 int(11) NOT NULL,
                 c2 int(11) DEFAULT NULL,
                 c3 text,
                 PRIMARY KEY (c1));
--#
-- source: t/show_check_cs.test:1329
CREATE INDEX c2d ON t1(c2);
--#
-- source: t/show_check_cs.test:1337
SELECT table_name, column_name, column_type FROM
       INFORMATION_SCHEMA.COLUMNS WHERE table_name='t1';
--#
-- source: t/show_check_cs.test:1349
SELECT table_schema, table_name, index_name, column_name FROM
       INFORMATION_SCHEMA.STATISTICS WHERE table_name='t1';
--#
-- source: t/show_check_cs.test:1352
SELECT * FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS WHERE table_name='t1';
--#
-- source: t/show_check_cs.test:1354
SELECT constraint_schema, constraint_name, table_name, column_name FROM
       INFORMATION_SCHEMA.KEY_COLUMN_USAGE WHERE table_name='t1';
--#
-- source: t/show_check_cs.test:1366
CREATE TEMPORARY TABLE t1 (f1 INT, f2 INT);
--#
-- source: t/show_check_cs.test:1386
ALTER TABLE t1 ADD COLUMN f5 CHAR(1);
--#
-- source: t/show_check_cs_myisam.test:7
create table t1 (f1 int not null, f2 int not null, f3 int not null, f4 int not null, primary key(f1,f2,f3,f4)) engine=myisam;
--#
-- source: t/show_check_cs_myisam.test:8
insert into t1 values (1,1,1,0),(1,1,2,0),(1,1,3,0),(1,2,1,0),(1,2,2,0),(1,2,3,0),(1,3,1,0),(1,3,2,0),(1,3,3,0),(1,1,1,1),(1,1,2,1),(1,1,3,1),(1,2,1,1),(1,2,2,1),(1,2,3,1),(1,3,1,1),(1,3,2,1),(1,3,3,1);
--#
-- source: t/show_check_cs_myisam.test:33
create table t1 (a int not null, b VARCHAR(10), INDEX (b) ) AVG_ROW_LENGTH=10 CHECKSUM=1 COMMENT="test" ENGINE=MYISAM MIN_ROWS=10 MAX_ROWS=100 PACK_KEYS=1 DELAY_KEY_WRITE=1 ROW_FORMAT=fixed;
--#
-- source: t/show_check_cs_myisam.test:45
create table t1 (
type_bool bool not null default 0,
type_tiny tinyint not null auto_increment primary key,
type_short smallint(3),
type_mediumint mediumint,
type_bigint bigint,
type_decimal decimal(5,2),
type_numeric numeric(5,2),
empty_char char(0),
type_char char(2),
type_varchar varchar(10),
type_timestamp timestamp not null default current_timestamp on update current_timestamp,
type_date date not null default '0000-00-00',
type_time time not null default '00:00:00',
type_datetime datetime not null default '0000-00-00 00:00:00',
type_year year,
type_enum enum ('red', 'green', 'blue'),
type_set enum ('red', 'green', 'blue'),
type_tinyblob tinyblob,
type_blob blob,
type_medium_blob mediumblob,
type_long_blob longblob,
index(type_short)
) AVG_ROW_LENGTH=10 CHECKSUM=1 COMMENT="test" ENGINE=MYISAM MIN_ROWS=10 MAX_ROWS=100 PACK_KEYS=1 DELAY_KEY_WRITE=1 ROW_FORMAT=fixed CHARSET=latin1;
--#
-- source: t/show_check_cs_myisam.test:72
insert into t1 (type_timestamp) values ("2003-02-07 10:00:01");
--#
-- source: t/show_check_cs_myisam.test:79
CREATE TABLE t1 (i int, KEY (i)) ENGINE=MEMORY;
--#
-- source: t/show_check_cs_myisam.test:82
CREATE TABLE t1 (i int, KEY USING HASH (i)) ENGINE=MEMORY;
--#
-- source: t/show_check_cs_myisam.test:85
CREATE TABLE t1 (i int, KEY USING BTREE (i)) ENGINE=MEMORY;
--#
-- source: t/show_check_cs_myisam.test:88
CREATE TABLE t1 (i int, KEY (i)) ENGINE=MyISAM;
--#
-- source: t/show_check_cs_myisam.test:91
CREATE TABLE t1 (i int, KEY USING BTREE (i)) ENGINE=MyISAM;
--#
-- source: t/show_check_cs_myisam.test:115
CREATE TABLE `tab1` (
  `c1` int(11) default NULL,
  `c2` char(20) default NULL,
  `c3` char(20) default NULL,
  KEY `k1` (`c2`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/show_check_cs_myisam.test:121
INSERT INTO tab1 values(1, "hello", "world");
--#
-- source: t/show_check_cs_myisam.test:122
INSERT INTO tab1 values(2, "hello2", "world2");
--#
-- source: t/show_check_cs_myisam.test:123
INSERT INTO tab1 values(3, "hello3", "world3");
--#
-- source: t/show_check_cs_myisam.test:125
select SQL_NO_CACHE * from tab1;
--#
-- source: t/show_check_cs_myisam.test:136
drop table tab1;
--#
-- source: t/show_check_cs_myisam.test:146
CREATE TABLE t1 (
 Codigo int(10) unsigned NOT NULL auto_increment,
 Nombre varchar(255) default NULL,
 Telefono varchar(255) default NULL,
 Observaciones longtext,
 Direccion varchar(255) default NULL,
 Dni varchar(255) default NULL,
 CP int(11) default NULL,
 Provincia varchar(255) default NULL,
 Poblacion varchar(255) default NULL,
 PRIMARY KEY  (Codigo)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3;
--#
-- source: t/show_parse_tree.test:5
SHOW PARSE_TREE SELECT t3.col3, t1.col1 / t2. col2 FROM tab t1
    JOIN tab t2 ON t1.col1=t2.col2 JOIN tab t3 ON t1.col1 <= t3.col3;
--#
-- source: t/show_parse_tree.test:7
SHOW PARSE_TREE SELECT a, b, func(c), SUM(c) OVER (PARTITION BY a,b ) FROM Y;
--#
-- source: t/show_parse_tree.test:8
SHOW PARSE_TREE SELECT a, b, c, SUM(c) OVER
  (PARTITION BY a,b
   OrDER              BY a,b RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
  FROM Y;
--#
-- source: t/show_parse_tree.test:12
SHOW PARSE_TREE SELECT id, FIRST_VALUE(id) OVER w FROM t_date
  WINDOW w AS (ORDER BY id RANGE BETWEEN INTERVAL col1 DAY PRECEDING AND INTERVAL 1 DAY PRECEDING);
--#
-- source: t/show_parse_tree.test:15
SHOW PARSE_TREE select (select 1) from t ORDER BY 1 DESC, 2;
--#
-- source: t/show_parse_tree.test:16
SHOW PARSE_TREE SELECT 1 < 2, col1 NOT between 1 and 2, 1 IN (1, 2), 1 IN (1), 1 NOT IN (1);
--#
-- source: t/show_parse_tree.test:17
SHOW PARSE_TREE SELECT avg(distinct col1) from tab GROUP BY col2, col3;
--#
-- source: t/show_parse_tree.test:18
SHOW PARSE_TREE SELECT not 1 or 2 is true or 0 is not false alias_name;
--#
-- source: t/show_parse_tree.test:19
SHOW PARSE_TREE select 1 and 2 or 3 and 4, {u '2022/22/2' }, 1 < all (select 1);
--#
-- source: t/show_parse_tree.test:20
SHOW PARSE_TREE SELECT 1 - INTERVAL 2 HOUR_MINUTE, curtime(4), utc_time(2);
--#
-- source: t/show_parse_tree.test:21
SHOW PARSE_TREE SELECT * FROM t1 WHERE
  MATCH(a,b) AGAINST ("collections" IN BOOLEAN MODE ) OR
  MATCH(a,b) AGAINST ("indexes" IN NATURAL LANGUAGE MODE WITH QUERY EXPANSION);
--#
-- source: t/show_parse_tree.test:24
SHOW PARSE_TREE SELECT cast('30' as time(2)), cast(30 as decimal(6, 3)),
  cast(30 as decimal), cast(30 as float), cast('30' as char(40) charset utf8mb3),
  cast(30 as decimal array);
--#
-- source: t/show_parse_tree.test:29
SHOW PARSE_TREE SELECT CASE a WHEN b THEN c WHEN d THEN e ELSE f END,
                       CASE a WHEN b THEN c END,
                       CASE WHEN a THEN b ELSE c END;
--#
-- source: t/show_parse_tree.test:33
SHOW PARSE_TREE SELECT
       CASE a
       WHEN
          CASE WHEN a1 THEN b2 END
       THEN c
       ELSE f END;
--#
-- source: t/show_parse_tree.test:40
SHOW PARSE_TREE SELECT 1 union (select 2 intersect ALL select 3 limit 2 offset 10) limit 1, 5;
--#
-- source: t/show_parse_tree.test:41
SHOW PARSE_TREE select SQL_SMALL_RESULT STRAIGHT_JOIN SQL_BUFFER_RESULT 1 and 2 and 3;
--#
-- source: t/show_parse_tree.test:42
SHOW PARSE_TREE WITH der(col1, col2) AS (SELECT 1, 2), der1 AS (SELECT 2) SELECT * FROM der;
--#
-- source: t/show_parse_tree.test:43
SHOW PARSE_TREE SELECT * FROM t STRAIGHT_JOIN t2 USING (col1, col2);
--#
-- source: t/show_parse_tree.test:44
SHOW PARSE_TREE SELECT * FROM t RIGHT OUTER JOIN t3 on col1/col2;
--#
-- source: t/show_parse_tree.test:45
SHOW PARSE_TREE SELECT * FROM LATERAL (SELECT * FROM mydb.bar bar_alias) AS t(i, j);
--#
-- source: t/show_parse_tree.test:46
SHOW PARSE_TREE SELECT * FROM t JOIN t2 JOIN t3 JOIN t4;
--#
-- source: t/show_parse_tree.test:47
SHOW PARSE_TREE SELECT * FROM t JOIN t2 JOIN (t3 JOIN t4);
--#
-- source: t/show_parse_tree.test:48
SHOW PARSE_TREE SELECT * FROM t JOIN t2 NATURAL JOIN t3 LEFT JOIN t4 USING (col1, col2);
--#
-- source: t/show_parse_tree.test:49
SHOW PARSE_TREE SELECT * FROM t JOIN t2 NATURAL JOIN (t3 LEFT JOIN t4 USING (col1, col2));
--#
-- source: t/show_parse_tree.test:50
SHOW PARSE_TREE SELECT * FROM t JOIN t2 JOIN t3 USING (col1, col2) JOIN (SELECT * FROM tab) AS t4;
--#
-- source: t/show_parse_tree.test:53
SHOW PARSE_TREE SELECT db.func(), char(col1), char(col1 USING utf8mb4), concat(a,b), concat(a,b) COLLATE utf8mb4_turkish_ci;
--#
-- source: t/show_parse_tree.test:56
SHOW PARSE_TREE UPDATE tab SET O = 1;
--#
-- source: t/show_parse_tree.test:58
SHOW PARSE_TREE CREATE TABLE tab(id INT);
--#
-- source: t/show_parse_tree.test:60
SHOW PARSE_TREE CREATE TABLE tab(id INVALID_SYNTAX);
--#
-- source: t/show_parse_tree.test:68
SHOW PARSE_TREE SET @b:=(SELECT a FROM t);
--#
-- source: t/show_parse_tree.test:71
SHOW PARSE_TREE CREATE SCHEMA s1;
--#
-- source: t/show_variables.test:46
CREATE TABLE t1(a INTEGER, b INTEGER, c INTEGER, d INTEGER);
--#
-- source: t/signal.test:13
drop table if exists signal_non_reserved;
--#
-- source: t/signal.test:16
create table signal_non_reserved (
  class_origin int,
  subclass_origin int,
  constraint_catalog int,
  constraint_schema int,
  constraint_name int,
  catalog_name int,
  schema_name int,
  table_name int,
  column_name int,
  cursor_name int,
  message_text int,
  sqlcode int
);
--#
-- source: t/signal.test:31
drop table signal_non_reserved;
--#
-- source: t/signal.test:34
drop table if exists diag_non_reserved;
--#
-- source: t/signal.test:37
create table diag_non_reserved (
  diagnostics int,
  current int,
  stacked int,
  exception int
);
--#
-- source: t/signal.test:44
drop table diag_non_reserved;
--#
-- source: t/signal.test:47
drop table if exists diag_cond_non_reserved;
--#
-- source: t/signal.test:50
create table diag_cond_non_reserved (
  condition_identifier int,
  condition_number int,
  condition_name int,
  connection_name int,
  message_length int,
  message_octet_length int,
  parameter_mode int,
  parameter_name int,
  parameter_ordinal_position int,
  returned_sqlstate int,
  routine_catalog int,
  routine_name int,
  routine_schema int,
  server_name int,
  specific_name int,
  trigger_catalog int,
  trigger_name int,
  trigger_schema int
);
--#
-- source: t/signal.test:71
drop table diag_cond_non_reserved;
--#
-- source: t/signal.test:74
drop table if exists diag_stmt_non_reserved;
--#
-- source: t/signal.test:77
create table diag_stmt_non_reserved (
  number int,
  more int,
  command_function int,
  command_function_code int,
  dynamic_function int,
  dynamic_function_code int,
  row_count int,
  transactions_committed int,
  transactions_rolled_back int,
  transaction_active int
);
--#
-- source: t/signal.test:90
drop table diag_stmt_non_reserved;
--#
-- source: t/signal.test:93
drop table if exists test_reserved;
--#
-- source: t/signal.test:97
create table test_reserved (signal int);
--#
-- source: t/signal.test:100
create table test_reserved (resignal int);
--#
-- source: t/signal.test:103
create table test_reserved (condition int);
--#
-- source: t/signal.test:118
create procedure test_invalid()
begin
  SIGNAL;
end $$

--error ER_SP_COND_MISMATCH
create procedure test_invalid()
begin
  SIGNAL foo;
end $$

--error ER_SIGNAL_BAD_CONDITION_TYPE
create procedure test_invalid()
begin
  DECLARE foo CONDITION FOR 1234;
  SIGNAL foo;
end $$

create procedure test_signal_syntax()
begin
  DECLARE foo CONDITION FOR SQLSTATE '12345';
  SIGNAL foo;
end $$
drop procedure test_signal_syntax $$

create procedure test_signal_syntax()
begin
  SIGNAL SQLSTATE '23000';
end $$
drop procedure test_signal_syntax $$

create procedure test_signal_syntax()
begin
  SIGNAL SQLSTATE VALUE '23000';
end $$
drop procedure test_signal_syntax $$

create procedure test_signal_syntax()
begin
  DECLARE foo CONDITION FOR SQLSTATE '12345';
  SIGNAL foo SET CLASS_ORIGIN = 'foo';
end $$
drop procedure test_signal_syntax $$

create procedure test_signal_syntax()
begin
  DECLARE foo CONDITION FOR SQLSTATE '12345';
  SIGNAL foo SET SUBCLASS_ORIGIN = 'foo';
end $$
drop procedure test_signal_syntax $$

create procedure test_signal_syntax()
begin
  DECLARE foo CONDITION FOR SQLSTATE '12345';
  SIGNAL foo SET CONSTRAINT_CATALOG = 'foo';
end $$
drop procedure test_signal_syntax $$

create procedure test_signal_syntax()
begin
  DECLARE foo CONDITION FOR SQLSTATE '12345';
  SIGNAL foo SET CONSTRAINT_SCHEMA = 'foo';
end $$
drop procedure test_signal_syntax $$

create procedure test_signal_syntax()
begin
  DECLARE foo CONDITION FOR SQLSTATE '12345';
  SIGNAL foo SET CONSTRAINT_NAME = 'foo';
end $$
drop procedure test_signal_syntax $$

create procedure test_signal_syntax()
begin
  DECLARE foo CONDITION FOR SQLSTATE '12345';
  SIGNAL foo SET CATALOG_NAME = 'foo';
end $$
drop procedure test_signal_syntax $$

create procedure test_signal_syntax()
begin
  DECLARE foo CONDITION FOR SQLSTATE '12345';
  SIGNAL foo SET SCHEMA_NAME = 'foo';
end $$
drop procedure test_signal_syntax $$

create procedure test_signal_syntax()
begin
  DECLARE foo CONDITION FOR SQLSTATE '12345';
  SIGNAL foo SET TABLE_NAME = 'foo';
end $$
drop procedure test_signal_syntax $$

create procedure test_signal_syntax()
begin
  DECLARE foo CONDITION FOR SQLSTATE '12345';
  SIGNAL foo SET COLUMN_NAME = 'foo';
end $$
drop procedure test_signal_syntax $$

create procedure test_signal_syntax()
begin
  DECLARE foo CONDITION FOR SQLSTATE '12345';
  SIGNAL foo SET CURSOR_NAME = 'foo';
end $$
drop procedure test_signal_syntax $$

create procedure test_signal_syntax()
begin
  DECLARE foo CONDITION FOR SQLSTATE '12345';
  SIGNAL foo SET MESSAGE_TEXT = 'foo';
end $$
drop procedure test_signal_syntax $$

create procedure test_signal_syntax()
begin
  DECLARE foo CONDITION FOR SQLSTATE '12345';
  SIGNAL foo SET MYSQL_ERRNO = 'foo';
end $$
drop procedure test_signal_syntax $$

--error ER_DUP_SIGNAL_SET
create procedure test_invalid()
begin
  DECLARE foo CONDITION FOR SQLSTATE '12345';
  SIGNAL foo SET CLASS_ORIGIN = 'foo', CLASS_ORIGIN = 'bar';
end $$

--error ER_DUP_SIGNAL_SET
create procedure test_invalid()
begin
  DECLARE foo CONDITION FOR SQLSTATE '12345';
  SIGNAL foo SET MESSAGE_TEXT = 'foo', MESSAGE_TEXT = 'bar';
end $$

--error ER_DUP_SIGNAL_SET
create procedure test_invalid()
begin
  DECLARE foo CONDITION FOR SQLSTATE '12345';
  SIGNAL foo SET MYSQL_ERRNO = 'foo', MYSQL_ERRNO = 'bar';
end $$

create procedure test_signal_syntax()
begin
  DECLARE foo CONDITION FOR SQLSTATE '12345';
  SIGNAL foo SET
    CLASS_ORIGIN = 'foo',
    SUBCLASS_ORIGIN = 'foo',
    CONSTRAINT_CATALOG = 'foo',
    CONSTRAINT_SCHEMA = 'foo',
    CONSTRAINT_NAME = 'foo',
    CATALOG_NAME = 'foo',
    SCHEMA_NAME = 'foo',
    TABLE_NAME = 'foo',
    COLUMN_NAME = 'foo',
    CURSOR_NAME = 'foo',
    MESSAGE_TEXT = 'foo',
    MYSQL_ERRNO = 'foo';
end $$
drop procedure test_signal_syntax $$

--error ER_SP_BAD_SQLSTATE
SIGNAL SQLSTATE '00000' $$

--error ER_SP_BAD_SQLSTATE
SIGNAL SQLSTATE '00001' $$

--error ER_SP_BAD_SQLSTATE
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '00000';
end $$

--error ER_SP_BAD_SQLSTATE
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '00001';
end $$

--echo 
--echo 
--echo 

--error ER_PARSE_ERROR
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '12345' SET bla_bla = 'foo';
end $$

--error ER_PARSE_ERROR
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '12345' SET CONDITION_IDENTIFIER = 'foo';
end $$

--error ER_PARSE_ERROR
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '12345' SET CONDITION_NUMBER = 'foo';
end $$

--error ER_PARSE_ERROR
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '12345' SET CONNECTION_NAME = 'foo';
end $$

--error ER_PARSE_ERROR
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '12345' SET MESSAGE_LENGTH = 'foo';
end $$

--error ER_PARSE_ERROR
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '12345' SET MESSAGE_OCTET_LENGTH = 'foo';
end $$

--error ER_PARSE_ERROR
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '12345' SET PARAMETER_MODE = 'foo';
end $$

--error ER_PARSE_ERROR
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '12345' SET PARAMETER_NAME = 'foo';
end $$

--error ER_PARSE_ERROR
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '12345' SET PARAMETER_ORDINAL_POSITION = 'foo';
end $$

--error ER_PARSE_ERROR
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '12345' SET RETURNED_SQLSTATE = 'foo';
end $$

--error ER_PARSE_ERROR
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '12345' SET ROUTINE_CATALOG = 'foo';
end $$

--error ER_PARSE_ERROR
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '12345' SET ROUTINE_NAME = 'foo';
end $$

--error ER_PARSE_ERROR
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '12345' SET ROUTINE_SCHEMA = 'foo';
end $$

--error ER_PARSE_ERROR
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '12345' SET SERVER_NAME = 'foo';
end $$

--error ER_PARSE_ERROR
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '12345' SET SPECIFIC_NAME = 'foo';
end $$

--error ER_PARSE_ERROR
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '12345' SET TRIGGER_CATALOG = 'foo';
end $$

--error ER_PARSE_ERROR
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '12345' SET TRIGGER_NAME = 'foo';
end $$

--error ER_PARSE_ERROR
create procedure test_invalid()
begin
  SIGNAL SQLSTATE '12345' SET TRIGGER_SCHEMA = 'foo';
end $$

delimiter ;$$

--echo 
--echo 
--echo 

--disable_warnings
drop procedure if exists test_invalid;
drop procedure if exists test_resignal_syntax;
--enable_warnings

delimiter;
--#
-- source: t/signal.test:2682
CREATE PROCEDURE p1()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLWARNING
  BEGIN
    RESIGNAL;
    RESIGNAL;
  END;

  SELECT 10 + 'a';
END $$
delimiter ;$$

CALL p1();
DROP PROCEDURE p1;

delimiter;
--#
-- source: t/signal.test:2698
CREATE PROCEDURE p1()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLWARNING
  BEGIN
    RESIGNAL SET MESSAGE_TEXT= '1st resignal';
    RESIGNAL SET MESSAGE_TEXT= '2nd resignal';
  END;

  SELECT 10 + 'a';
END $$
delimiter ;$$

CALL p1();
DROP PROCEDURE p1;

delimiter;
--#
-- source: t/signal.test:2714
CREATE PROCEDURE p1()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLWARNING
  BEGIN
    RESIGNAL SQLSTATE '01000' SET MESSAGE_TEXT= '1st resignal';
    RESIGNAL SQLSTATE '01000' SET MESSAGE_TEXT= '2nd resignal';
  END;

  SELECT 10 + 'a';
END $$
delimiter ;$$

CALL p1();
DROP PROCEDURE p1;

--echo 
--echo 

delimiter;
--#
-- source: t/signal.test:2733
CREATE PROCEDURE p1()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLWARNING
  BEGIN
    RESIGNAL SQLSTATE '01000' SET MESSAGE_TEXT= '1st resignal';
    RESIGNAL SQLSTATE 'HY000' SET MESSAGE_TEXT= '2nd resignal';
  END;

  SELECT 10 + 'a';
END $$
delimiter ;$$

--error ER_SIGNAL_EXCEPTION
CALL p1();
SHOW WARNINGS;
DROP PROCEDURE p1;

--echo 
--echo 

delimiter;
--#
-- source: t/signal.test:2754
CREATE PROCEDURE p1()
BEGIN
  DECLARE CONTINUE HANDLER FOR 1051
  BEGIN
    DROP DATABASE none;  
  END;
  DROP TABLE none;  
END $$
delimiter ;$$

--error ER_DB_DROP_EXISTS
CALL p1();
SHOW WARNINGS; 
DROP PROCEDURE p1;

--echo 
--echo 

delimiter;
--#
-- source: t/signal.test:2773
CREATE PROCEDURE p1()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLWARNING RESIGNAL SET MESSAGE_TEXT = asdf;
  SELECT 10 + 'a';
END $$

CREATE PROCEDURE p2()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION SELECT 'handled' as Msg;
  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLWARNING RESIGNAL SET MESSAGE_TEXT = asdf;
    SELECT 10 + 'a';
  END;
END $$

CREATE PROCEDURE p3()
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION SELECT 'handled' as Msg;
  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLWARNING RESIGNAL SET MESSAGE_TEXT = asdf;
    SELECT 10 + 'a';
  END;
END $$

CREATE PROCEDURE p4()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLWARNING
    RESIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = asdf;
  SELECT 10 + 'a';
END $$

CREATE PROCEDURE p5()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION SELECT 'handled' as Msg;
  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLWARNING
      RESIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = asdf;
    SELECT 10 + 'a';
  END;
END $$

CREATE PROCEDURE p6()
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION SELECT 'handled' as Msg;
  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLWARNING
      RESIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = asdf;
    SELECT 10 + 'a';
  END;
END $$
delimiter ;$$

--error ER_BAD_FIELD_ERROR
CALL p1();
CALL p2();
CALL p3();
--error ER_BAD_FIELD_ERROR
CALL p4();
CALL p5();
CALL p6();

DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP PROCEDURE p3;
DROP PROCEDURE p4;
DROP PROCEDURE p5;
DROP PROCEDURE p6;

--echo 
--echo 

delimiter;
--#
-- source: t/signal.test:2845
CREATE PROCEDURE p1()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION RESIGNAL SET MESSAGE_TEXT = asdf;
  DROP TABLE none;
END $$

CREATE PROCEDURE p2()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION SELECT 'handled' as Msg;
  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION RESIGNAL SET MESSAGE_TEXT = asdf;
    DROP TABLE none;
  END;
END $$

CREATE PROCEDURE p3()
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION SELECT 'handled' as Msg;
  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION RESIGNAL SET MESSAGE_TEXT = asdf;
    DROP TABLE none;
  END;
END $$

CREATE PROCEDURE p4()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    RESIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = asdf;
  DROP TABLE none;
END $$

CREATE PROCEDURE p5()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION SELECT 'handled' as Msg;
  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
      RESIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = asdf;
    DROP TABLE none;
  END;
END $$

CREATE PROCEDURE p6()
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION SELECT 'handled' as Msg;
  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
      RESIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = asdf;
    DROP TABLE none;
  END;
END $$
delimiter ;$$

--error ER_BAD_FIELD_ERROR
CALL p1();
CALL p2();
CALL p3();
--error ER_BAD_FIELD_ERROR
CALL p4();
CALL p5();
CALL p6();

DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP PROCEDURE p3;
DROP PROCEDURE p4;
DROP PROCEDURE p5;
DROP PROCEDURE p6;

--echo 
--echo 
--echo 

DELIMITER |;
CREATE FUNCTION f1() RETURNS INTEGER
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION RESIGNAL;
  INSERT INTO none VALUES (NULL);
  RETURN 1;
END|

CREATE PROCEDURE p1()
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION RESIGNAL;
  SELECT f1();
END|
DELIMITER ;|

--error ER_NO_SUCH_TABLE
CALL p1();

DROP PROCEDURE p1;
DROP FUNCTION f1;

--echo 
--echo 

delimiter |;
CREATE PROCEDURE p1()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION RESIGNAL;
  SIGNAL SQLSTATE 'HY000';
END|

CREATE PROCEDURE p2()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLWARNING RESIGNAL;
  SIGNAL SQLSTATE '01000';
END|

CREATE PROCEDURE p3()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    RESIGNAL SET MESSAGE_TEXT= 'custom error msg';
  SIGNAL SQLSTATE 'HY000';
END|

CREATE PROCEDURE p4()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLWARNING
    RESIGNAL SET MESSAGE_TEXT= 'custom warning msg';
  SIGNAL SQLSTATE '01000';
END|

CREATE PROCEDURE p5()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    RESIGNAL SQLSTATE '45000' SET MESSAGE_TEXT= 'custom error msg';
  SIGNAL SQLSTATE 'HY000';
END|

CREATE PROCEDURE p6()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLWARNING
    RESIGNAL SQLSTATE '45000' SET MESSAGE_TEXT= 'custom warning msg';
  SIGNAL SQLSTATE '01000';
END|

CREATE PROCEDURE p7()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION SELECT 'handled' AS Msg;
  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION RESIGNAL;
    SIGNAL SQLSTATE 'HY000';
  END;
END|

CREATE PROCEDURE p8()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLWARNING SELECT 'handled' AS Msg;
  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLWARNING RESIGNAL;
    SIGNAL SQLSTATE '01000';
  END;
END|

CREATE PROCEDURE p9()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION SELECT 'handled' AS Msg;
  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
      RESIGNAL SET MESSAGE_TEXT= 'custom error msg';
    SIGNAL SQLSTATE 'HY000';
  END;
END|

CREATE PROCEDURE p10()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLWARNING SELECT 'handled' AS Msg;
  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLWARNING
      RESIGNAL SET MESSAGE_TEXT= 'custom warning msg';
    SIGNAL SQLSTATE '01000';
  END;
END|

CREATE PROCEDURE p11()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION SELECT 'handled' AS Msg;
  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
      RESIGNAL SQLSTATE '45000' SET MESSAGE_TEXT= 'custom error msg';
    SIGNAL SQLSTATE 'HY000';
  END;
END|

CREATE PROCEDURE p12()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION SELECT 'handled' AS Msg;
  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLWARNING
      RESIGNAL SQLSTATE '45000' SET MESSAGE_TEXT= 'custom warning msg';
    SIGNAL SQLSTATE '01000';
  END;
END|
delimiter ;|

SET max_error_count= 0;
--error ER_SIGNAL_EXCEPTION
CALL p1();
CALL p2();
--error ER_SIGNAL_EXCEPTION
CALL p3();
CALL p4();
--error ER_SIGNAL_EXCEPTION
CALL p5();
CALL p6();
CALL p7();
CALL p8();
CALL p9();
CALL p10();
CALL p11();
CALL p12();
SET max_error_count= DEFAULT;

DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP PROCEDURE p3;
DROP PROCEDURE p4;
DROP PROCEDURE p5;
DROP PROCEDURE p6;
DROP PROCEDURE p7;
DROP PROCEDURE p8;
DROP PROCEDURE p9;
DROP PROCEDURE p10;
DROP PROCEDURE p11;
DROP PROCEDURE p12;
SET sql_mode = default;
--#
-- source: t/signal_code.test:14
create procedure signal_proc()
begin
  DECLARE foo CONDITION FOR SQLSTATE '12345';

  SIGNAL foo;
  SIGNAL foo SET MESSAGE_TEXT = "This is an error message";
  RESIGNAL foo;
  RESIGNAL foo SET MESSAGE_TEXT = "This is an error message";
end $$

create function signal_func() returns int
begin
  DECLARE foo CONDITION FOR SQLSTATE '12345';

  SIGNAL foo;
  SIGNAL foo SET MESSAGE_TEXT = "This is an error message";
  RESIGNAL foo;
  RESIGNAL foo SET MESSAGE_TEXT = "This is an error message";
  return 0;
end $$

delimiter ;$$

show procedure code signal_proc;
drop procedure signal_proc;

show function code signal_func;
drop function signal_func;
--#
-- source: t/signal_demo1.test:35
create table ab_physical_person (
  person_id integer,
  first_name VARCHAR(50),
  middle_initial CHAR,
  last_name VARCHAR(50),
  primary key (person_id));
--#
-- source: t/signal_demo1.test:42
create table ab_moral_person (
  company_id integer,
  name VARCHAR(100),
  primary key (company_id));
--#
-- source: t/signal_demo1.test:47
create table in_inventory (
  item_id integer,
  descr VARCHAR(50),
  stock integer,
  primary key (item_id));
--#
-- source: t/signal_demo1.test:53
create table po_order (
  po_id integer auto_increment,
  cust_type char,  
  cust_id integer,  
  primary key (po_id));
--#
-- source: t/signal_demo1.test:59
create table po_order_line (
  po_id integer,  
  line_no integer,
  item_id integer,  
  qty integer);
--#
-- source: t/signal_demo1.test:71
create procedure check_pk_person(in person_type char, in id integer)
begin
  declare x integer;
  declare msg varchar(128);

   
  case person_type
    when 'P' then
    begin
      select count(person_id) from ab_physical_person
        where ab_physical_person.person_id = id
        into x;

      if (x != 1)
      then
        set msg= concat('No such physical person, PK:', id);
        SIGNAL SQLSTATE '45000' SET
          MESSAGE_TEXT = msg,
          MYSQL_ERRNO = 10000;
      end if;
    end;
    
    when 'M' then
    begin
      select count(company_id) from ab_moral_person
        where ab_moral_person.company_id = id
        into x;

      if (x != 1)
      then
        set msg= concat('No such moral person, PK:', id);
        SIGNAL SQLSTATE '45000' SET
          MESSAGE_TEXT = msg,
          MYSQL_ERRNO = 10000;
      end if;
    end;

    else
    begin
      set msg= concat('No such person type:', person_type);
      SIGNAL SQLSTATE '45000' SET
        MESSAGE_TEXT = msg,
        MYSQL_ERRNO = 50000;
    end;
  end case;
end
$$

create procedure check_pk_inventory(in id integer)
begin
  declare x integer;
  declare msg varchar(128);

  select count(item_id) from in_inventory
    where in_inventory.item_id = id
    into x;

  if (x != 1)
  then
    set msg= concat('Failed integrity constraint, table in_inventory, PK:',
                    id);
    SIGNAL SQLSTATE '45000' SET
      MESSAGE_TEXT = msg,
      MYSQL_ERRNO = 10000;
  end if;
end
$$

create procedure check_pk_order(in id integer)
begin
  declare x integer;
  declare msg varchar(128);

  select count(po_id) from po_order
    where po_order.po_id = id
    into x;

  if (x != 1)
  then
    set msg= concat('Failed integrity constraint, table po_order, PK:', id);
    SIGNAL SQLSTATE '45000' SET
      MESSAGE_TEXT = msg,
      MYSQL_ERRNO = 10000;
  end if;
end
$$

create trigger po_order_bi before insert on po_order
for each row
begin
  call check_pk_person(NEW.cust_type, NEW.cust_id);
end
$$

create trigger po_order_bu before update on po_order
for each row
begin
  call check_pk_person(NEW.cust_type, NEW.cust_id);
end
$$

create trigger po_order_line_bi before insert on po_order_line
for each row
begin
  call check_pk_order(NEW.po_id);
  call check_pk_inventory(NEW.item_id);
end
$$

create trigger po_order_line_bu before update on po_order_line
for each row
begin
  call check_pk_order(NEW.po_id);
  call check_pk_inventory(NEW.item_id);
end
$$

--echo 
--echo 
--echo 

create procedure po_create_order(
  in p_cust_type char,
  in p_cust_id integer,
  out id integer)
begin
  insert into po_order set cust_type = p_cust_type, cust_id = p_cust_id;
  set id = last_insert_id();
end
$$

create procedure po_add_order_line(
  in po integer,
  in line integer,
  in item integer,
  in q integer)
begin
  insert into po_order_line set
    po_id = po, line_no = line, item_id = item, qty = q;
end
$$

delimiter ;$$

--echo 
--echo 
--echo 

insert into ab_physical_person values
  ( 1, "John", "A", "Doe"),
  ( 2, "Marry", "B", "Smith")
;

insert into ab_moral_person values
  ( 3, "ACME real estate, INC"),
  ( 4, "Local school")
;

insert into in_inventory values
  ( 100, "Table, dinner", 5),
  ( 101, "Chair", 20),
  ( 200, "Table, coffee", 3),
  ( 300, "School table", 25),
  ( 301, "School chairs", 50)
;

select * from ab_physical_person order by person_id;
select * from ab_moral_person order by company_id;
select * from in_inventory order by item_id;

--echo 
--echo 
--echo 

set @my_po = 0;

 
call po_create_order("P", 1, @my_po);

call po_add_order_line (@my_po, 1, 100, 1);
call po_add_order_line (@my_po, 2, 101, 4);

 
  call po_create_order("P", 2, @my_po);

  call po_add_order_line (@my_po, 1, 200, 1);

  --echo 
  --echo 
  --echo 


  --error 10000
  call po_add_order_line (@my_po, 1, 999, 1);

  --echo 
  --echo 
  --echo 


  --error 10000
  call po_add_order_line (99, 1, 100, 1);

  --echo 
  --echo 
  --echo 


  --error 10000
call po_create_order("M", 7, @my_po);

--echo 
--echo 
--echo 


--error 50000
call po_create_order("X", 1, @my_po);

 
call po_create_order("M", 4, @my_po);

call po_add_order_line (@my_po, 1, 300, 10);
call po_add_order_line (@my_po, 2, 301, 20);


select * from po_order;
select * from po_order_line;



select po_id as "PO#",
  ( case cust_type
  when "P" then concat (pp.first_name,
                   " ",
                   pp.middle_initial,
                   " ",
                   pp.last_name)
  when "M" then mp.name
  end ) as "Sold to"
  from po_order po
  left join ab_physical_person pp on po.cust_id = pp.person_id
  left join ab_moral_person mp on po.cust_id = company_id
;

select po_id as "PO#",
  ol.line_no as "Line",
  ol.item_id as "Item",
  inv.descr as "Description",
  ol.qty as "Quantity"
  from po_order_line ol, in_inventory inv
  where inv.item_id = ol.item_id
  order by ol.item_id, ol.line_no;

drop database demo;
--#
-- source: t/signal_demo3.test:9
SELECT @start_global_value;
--#
-- source: t/signal_demo3.test:11
SELECT @start_session_value;
--#
-- source: t/signal_demo3.test:23
create procedure proc_1()
begin
  declare exit handler for sqlexception
    resignal sqlstate '45000' set message_text='Oops in proc_1';

  call proc_2();
end
$$

create procedure proc_2()
begin
  declare exit handler for sqlexception
    resignal sqlstate '45000' set message_text='Oops in proc_2';

  call proc_3();
end
$$

create procedure proc_3()
begin
  declare exit handler for sqlexception
    resignal sqlstate '45000' set message_text='Oops in proc_3';

  call proc_4();
end
$$

create procedure proc_4()
begin
  declare exit handler for sqlexception
    resignal sqlstate '45000' set message_text='Oops in proc_4';

  call proc_5();
end
$$

create procedure proc_5()
begin
  declare exit handler for sqlexception
    resignal sqlstate '45000' set message_text='Oops in proc_5';

  call proc_6();
end
$$

create procedure proc_6()
begin
  declare exit handler for sqlexception
    resignal sqlstate '45000' set message_text='Oops in proc_6';

  call proc_7();
end
$$

create procedure proc_7()
begin
  declare exit handler for sqlexception
    resignal sqlstate '45000' set message_text='Oops in proc_7';

  call proc_8();
end
$$

create procedure proc_8()
begin
  declare exit handler for sqlexception
    resignal sqlstate '45000' set message_text='Oops in proc_8';

  call proc_9();
end
$$

create procedure proc_9()
begin
  declare exit handler for sqlexception
    resignal sqlstate '45000' set message_text='Oops in proc_9';

  
  drop table oops_it_is_not_here;
end
$$

delimiter ;$$


call proc_1();





show warnings;

SET @@session.max_error_count = 5;
SELECT @@session.max_error_count;


call proc_1();
show warnings;

SET @@session.max_error_count = 7;
SELECT @@session.max_error_count;


call proc_1();
show warnings;

SET @@session.max_error_count = 9;
SELECT @@session.max_error_count;


call proc_1();
show warnings;

drop database demo;



SET @@global.max_error_count = @start_global_value;
SELECT @@global.max_error_count;
SET @@session.max_error_count = @start_session_value;
SELECT @@session.max_error_count;
--#
-- source: t/signal_sqlmode.test:16
create procedure p()
begin
  declare utf8_var VARCHAR(128) CHARACTER SET utf8mb3;
  set utf8_var = concat(repeat('A', 128), 'X');
  show warnings;
  select length(utf8_var), utf8_var;
end
$$

create procedure p2()
begin
  declare msg VARCHAR(129) CHARACTER SET utf8mb3;
  set msg = concat(repeat('A', 128), 'X');
  select length(msg), msg;

  signal sqlstate '55555' set message_text = msg;
end
$$

create procedure p3()
begin
  declare name VARCHAR(65) CHARACTER SET utf8mb3;
  set name = concat(repeat('A', 64), 'X');
  select length(name), name;

  signal sqlstate '55555' set
    message_text = 'Message',
    table_name = name;
end
$$
delimiter ;$$

call p;

--error ER_SIGNAL_EXCEPTION
call p2;

--error ER_SIGNAL_EXCEPTION
call p3;

drop procedure p;
drop procedure p2;
drop procedure p3;

SET sql_mode=default;

delimiter;
--#
-- source: t/signal_sqlmode.test:64
create procedure p()
begin
  declare utf8_var VARCHAR(128) CHARACTER SET utf8mb3;
  set utf8_var = concat(repeat('A', 128), 'X');
  select length(utf8_var), utf8_var;
end
$$

create procedure p2()
begin
  declare msg VARCHAR(129) CHARACTER SET utf8mb3;
  set msg = concat(repeat('A', 128), 'X');
  select length(msg), msg;

  signal sqlstate '55555' set message_text = msg;
end
$$

create procedure p3()
begin
  declare name VARCHAR(65) CHARACTER SET utf8mb3;
  set name = concat(repeat('A', 64), 'X');
  select length(name), name;

  signal sqlstate '55555' set
    message_text = 'Message',
    table_name = name;
end
$$

delimiter ;$$

--error ER_DATA_TOO_LONG
call p;

--error ER_COND_ITEM_TOO_LONG
call p2;

--error ER_COND_ITEM_TOO_LONG
call p3;

drop procedure p;
drop procedure p2;
drop procedure p3;

SET @@sql_mode=@save_sql_mode;
--#
-- source: t/single_delete_update.test:18
INSERT INTO t1 VALUES (10),(11),(12),(13),(14),(15),(16),(17),(18),(19),
                      (20),(21),(22),(23),(24),(25),(26),(27),(28),(29),
                      (30),(31),(32),(33),(34),(35);
--#
-- source: t/single_delete_update.test:22
CREATE TABLE t2(a INT, i INT PRIMARY KEY);
--#
-- source: t/single_delete_update.test:23
INSERT INTO t2 (i) SELECT i FROM t1;
--#
-- source: t/single_delete_update.test:26
SELECT * FROM t2 WHERE i > 10 AND i <= 18 ORDER BY i LIMIT 1;
--#
-- source: t/single_delete_update.test:34
DELETE FROM t2 WHERE i > 10 AND i <= 18 ORDER BY i LIMIT 1;
--#
-- source: t/single_delete_update.test:40
SELECT * FROM t2 WHERE i > 10 AND i <= 18 ORDER BY i;
--#
-- source: t/single_delete_update.test:48
CREATE TABLE t2(a INT, i CHAR(2), INDEX(i(1)));
--#
-- source: t/single_delete_update.test:75
CREATE TABLE t2(a INT, b INT, c INT, d INT, INDEX(a, b, c));
--#
-- source: t/single_delete_update.test:76
INSERT INTO t2 (a, b, c) SELECT i, i, i FROM t1;
--#
-- source: t/single_delete_update.test:79
SELECT * FROM t2 WHERE b = 10 ORDER BY a, c LIMIT 12;
--#
-- source: t/single_delete_update.test:89
DELETE FROM t2 WHERE b = 10 ORDER BY a, c LIMIT 12;
--#
-- source: t/single_delete_update.test:108
INSERT INTO t2 (a, b, c) SELECT t1.i, t1.i, t1.i FROM t1, t1 x1, t1 x2;
--#
-- source: t/single_delete_update.test:136
CREATE TABLE t2 (a CHAR(2), b CHAR(2), c CHAR(2), d CHAR(2), INDEX (a,b(1),c));
--#
-- source: t/single_delete_update.test:137
INSERT INTO t2 SELECT i, i, i, i FROM t1;
--#
-- source: t/single_delete_update.test:140
SELECT * FROM t2 WHERE b = 10 ORDER BY a, c LIMIT 1;
--#
-- source: t/single_delete_update.test:148
DELETE FROM t2 WHERE b = 10 ORDER BY a, c LIMIT 1;
--#
-- source: t/single_delete_update.test:154
SELECT * FROM t2 WHERE b = 10 ORDER BY a, c;
--#
-- source: t/single_delete_update.test:162
CREATE TABLE t2 (a CHAR(2), b CHAR(2), c CHAR(2), d CHAR(2), INDEX (a,b,c)) ENGINE=HEAP;
--#
-- source: t/single_delete_update.test:166
SELECT * FROM t2 WHERE b = 10 ORDER BY a, c LIMIT 5;
--#
-- source: t/single_delete_update.test:174
DELETE FROM t2 WHERE b = 10 ORDER BY a, c LIMIT 5;
--#
-- source: t/single_delete_update.test:188
CREATE TABLE t2 (i INT, key1 INT, key2 INT, INDEX (key1), INDEX (key2))
ENGINE= MyISAM;
--#
-- source: t/single_delete_update.test:190
INSERT INTO t2 (key1, key2) SELECT i, i FROM t1;
--#
-- source: t/single_delete_update.test:192
SELECT * FROM t2 WHERE key1 < 13 or key2 < 14 ORDER BY key1;
--#
-- source: t/single_delete_update.test:199
EXPLAIN SELECT * FROM t2 WHERE key1 < 13 or key2 < 14 ORDER BY key1;
--#
-- source: t/single_delete_update.test:202
DELETE FROM t2 WHERE key1 < 13 or key2 < 14 ORDER BY key1;
--#
-- source: t/single_delete_update.test:221
SELECT * FROM t2 WHERE i > 10 AND i <= 18 ORDER BY i DESC LIMIT 1;
--#
-- source: t/single_delete_update.test:229
DELETE FROM t2 WHERE i > 10 AND i <= 18 ORDER BY i DESC LIMIT 1;
--#
-- source: t/single_delete_update.test:243
CREATE TABLE t2 (a CHAR(2), b CHAR(2), c CHAR(2), INDEX (a, b));
--#
-- source: t/single_delete_update.test:244
INSERT INTO t2 SELECT i, i, i FROM t1;
--#
-- source: t/single_delete_update.test:247
SELECT * FROM t2 ORDER BY a, b DESC LIMIT 5;
--#
-- source: t/single_delete_update.test:255
DELETE FROM t2 ORDER BY a, b DESC LIMIT 5;
--#
-- source: t/single_delete_update.test:261
SELECT * FROM t2 ORDER BY a, b DESC;
--#
-- source: t/single_delete_update.test:270
INSERT INTO t2 (a, b) SELECT i, i FROM t1;
--#
-- source: t/single_delete_update.test:271
INSERT INTO t2 (a, b) SELECT t1.i, t1.i FROM t1, t1 x1, t1 x2;
--#
-- source: t/single_delete_update.test:274
SELECT * FROM t2 ORDER BY a, b LIMIT 5;
--#
-- source: t/single_delete_update.test:282
SELECT * FROM t2 ORDER BY a DESC, b DESC LIMIT 5;
--#
-- source: t/single_delete_update.test:290
DELETE FROM t2 ORDER BY a DESC, b DESC LIMIT 5;
--#
-- source: t/single_delete_update.test:296
SELECT * FROM t2 WHERE c = 10 ORDER BY a DESC, b DESC;
--#
-- source: t/single_delete_update.test:323
UPDATE t2 SET a = 10 WHERE i > 10 AND i <= 18 ORDER BY i LIMIT 1;
--#
-- source: t/single_delete_update.test:341
SELECT * FROM t2 WHERE i > 10 AND i <= 18 ORDER BY i LIMIT 5;
--#
-- source: t/single_delete_update.test:349
UPDATE t2 SET a = 10 WHERE i > 10 AND i <= 18 ORDER BY i LIMIT 5;
--#
-- source: t/single_delete_update.test:378
UPDATE t2 SET d = 10 WHERE b = 10 ORDER BY a, c LIMIT 12;
--#
-- source: t/single_delete_update.test:385
SELECT COUNT(*) FROM t2 WHERE b = 10 AND d = 10 ORDER BY a, c;
--#
-- source: t/single_delete_update.test:437
UPDATE t2 SET d = 10 WHERE b = 10 ORDER BY a, c LIMIT 5;
--#
-- source: t/single_delete_update.test:492
UPDATE t2 SET i = 123 WHERE key1 < 13 or key2 < 14 ORDER BY key1;
--#
-- source: t/single_delete_update.test:520
UPDATE t2 SET a = 10 WHERE i > 10 AND i <= 18 ORDER BY i DESC LIMIT 1;
--#
-- source: t/single_delete_update.test:546
UPDATE t2 SET c = 10 ORDER BY a, b DESC LIMIT 5;
--#
-- source: t/single_delete_update.test:552
SELECT * FROM t2 WHERE c = 10 ORDER BY a, b DESC;
--#
-- source: t/single_delete_update.test:581
UPDATE t2 SET c = 10 ORDER BY a DESC, b DESC LIMIT 5;
--#
-- source: t/single_delete_update.test:597
CREATE TABLE t1 (
  pk INT NOT NULL AUTO_INCREMENT,
  c1_idx CHAR(1) DEFAULT 'y',
  c2 INT,
  PRIMARY KEY (pk),
  INDEX c1_idx (c1_idx)
) ENGINE=InnoDB;
--#
-- source: t/single_delete_update.test:608
SELECT * FROM t1 WHERE c1_idx = 'y' ORDER BY pk DESC LIMIT 2;
--#
-- source: t/single_delete_update.test:609
UPDATE t1 SET c2 = 0 WHERE c1_idx = 'y' ORDER BY pk DESC LIMIT 2;
--#
-- source: t/single_delete_update.test:611
SELECT * FROM t1 WHERE c1_idx = 'y' ORDER BY pk DESC;
--#
-- source: t/single_delete_update.test:613
DELETE FROM t1 WHERE c1_idx = 'y' ORDER BY pk DESC LIMIT 2;
--#
-- source: t/skip_grants.test:92
DROP TRIGGER ti_ai;
--#
-- source: t/skip_grants.test:93
DROP TRIGGER ti_bu;
--#
-- source: t/skip_grants.test:118
select count(*) from information_schema.COLUMN_PRIVILEGES;
--#
-- source: t/skip_grants.test:119
select count(*) from information_schema.SCHEMA_PRIVILEGES;
--#
-- source: t/skip_grants.test:120
select count(*) from information_schema.TABLE_PRIVILEGES;
--#
-- source: t/skip_grants.test:121
select count(*) from information_schema.USER_PRIVILEGES;
--#
-- source: t/skip_name_resolve.test:46
SELECT @@skip_name_resolve;
--#
-- source: t/skip_name_resolve.test:48
SELECT @@LOCAL.skip_name_resolve;
--#
-- source: t/skip_name_resolve.test:49
SELECT @@GLOBAL.skip_name_resolve;
--#
-- source: t/skip_name_resolve.test:67
UPDATE mysql.user SET host='localhost1' WHERE user='b20438524';
--#
-- source: t/skip_name_resolve.test:71
DELETE FROM mysql.user WHERE user='b20438524';
--#
-- source: t/skip_name_resolve.test:89
UPDATE mysql.user SET host='localhost' WHERE user='b20438524';
--#
-- source: t/skip_records_in_range.test:18
CREATE TABLE t1 (
  pk_col1 INT NOT NULL,
  a1 CHAR(64),
  a2 CHAR(64),
  PRIMARY KEY(pk_col1),
  KEY t1_a1_idx (a1),
  KEY t1_a1_a2_idx (a1, a2)
) ENGINE=INNODB;
--#
-- source: t/skip_records_in_range.test:27
INSERT INTO t1 (pk_col1, a1, a2) VALUES (1,'a','b'), (2,'a','b'), (3,'d','c'),
                                        (4,'b','c'), (5,'c','d'), (6,'a','b');
--#
-- source: t/skip_records_in_range.test:29
CREATE TABLE t2 (
  pk_col1 INT NOT NULL,
  pk_col2 INT NOT NULL,
  a1 CHAR(64),
  a2 CHAR(64),
  PRIMARY KEY(pk_col1, pk_col2),
  KEY t2_a1_idx (a1),
  KEY t2_a1_a2_idx (a1, a2)
) ENGINE=INNODB;
--#
-- source: t/skip_records_in_range.test:39
INSERT INTO t2 (pk_col1, pk_col2, a1, a2) VALUES (1,1,'a','b'),(1,2,'a','b'),
                                                 (1,3,'d','c'),(1,4,'b','c'),
                                                 (2,1,'c','d'),(3,1,'a','b');
--#
-- source: t/skip_records_in_range.test:67
SELECT t2.a1, t2.a2
FROM t1 FORCE INDEX(t1_a1_a2_idx) JOIN t2 ON (t1.pk_col1 = t2.pk_col2)
WHERE t1.a1 > 'a';
--#
-- source: t/skip_records_in_range.test:116
CREATE TABLE t1 (v3 INT, KEY(v3));
--#
-- source: t/skip_records_in_range.test:117
CREATE view v1 AS SELECT v3  FROM t1 FORCE KEY (v3) GROUP BY v3;
--#
-- source: t/skip_records_in_range.test:131
CREATE TABLE t1 (c1 INT, KEY (c1));
--#
-- source: t/skip_records_in_range.test:132
INSERT INTO t1 VALUES (1), (2), (3), (4), (5), (6), (7), (8), (NULL), (NULL);
--#
-- source: t/skip_records_in_range.test:136
SELECT * FROM t1 FORCE INDEX(c1) WHERE c1 > 0;
--#
-- source: t/skip_records_in_range.test:137
SELECT * FROM t1 FORCE INDEX(c1) WHERE c1 IS NOT NULL;
--#
-- source: t/skip_records_in_range.test:147
CREATE TABLE t1 (c1 INT, UNIQUE KEY (c1));
--#
-- source: t/skip_records_in_range.test:153
EXPLAIN SELECT * FROM t1 FORCE INDEX(c1) WHERE c1 IS NULL;
--#
-- source: t/skip_records_in_range.test:168
INSERT INTO t1 VALUES
  (NULL), (NULL), (NULL), (NULL), (NULL),
  (NULL), (NULL), (NULL), (NULL), (NULL),
  (NULL), (NULL), (NULL), (NULL), (NULL),
  (NULL), (NULL), (NULL), (NULL), (NULL),
  (1), (2), (3);
--#
-- source: t/skip_records_in_range.test:178
EXPLAIN SELECT * FROM t1 WHERE c1 IS NULL OR c1 IN (1);
--#
-- source: t/skip_records_in_range.test:179
EXPLAIN SELECT * FROM t1 WHERE c1 IS NULL OR c1 IN (1, 2);
--#
-- source: t/skip_records_in_range.test:183
EXPLAIN SELECT * FROM t1 WHERE c1 IS NULL OR c1 IN (1, 2, 3);
--#
-- source: t/skip_records_in_range.test:191
EXPLAIN SELECT * FROM t1 WHERE c1 IS NULL OR c1 IN (1, 2, 3, 4);
--#
-- source: t/skip_records_in_range.test:203
CREATE TABLE t1 (
  a INT,
  c1 INT,
  c2 INT,
  KEY a(a),
  KEY c1_c2(c1, c2)
) ENGINE=InnoDB;
--#
-- source: t/skip_records_in_range.test:211
INSERT INTO t1 VALUES (0,1,1), (0,2,2), (0,3,3), (0,4,4);
--#
-- source: t/skip_records_in_range.test:214
EXPLAIN SELECT * FROM t1 IGNORE INDEX(a)
WHERE (c1 = 1 AND c2 = 1) OR (c1 = 2 AND c2 = 2);
--#
-- source: t/skip_records_in_range.test:230
CREATE TABLE t1 (
  c1 INT,
  KEY i1 USING HASH (c1)
) ENGINE=MEMORY;
--#
-- source: t/skip_records_in_range.test:235
INSERT INTO t1 VALUES
  (1),(1),(1),(1),(1),(1),(1),(1),(1),(1),
  (1),(1),(1),(1),(1),(1),(1),(1),(1),(1),
  (2),
  (3),(4),(5),(6),(7),(8),(9),(10),(11),(12);
--#
-- source: t/skip_records_in_range.test:241
EXPLAIN SELECT * FROM t1 WHERE c1 IN (1, 2);
--#
-- source: t/skip_scan_hypergraph.test:16
CREATE TABLE `t1` (
  `pk` int NOT NULL AUTO_INCREMENT,
  `col_int_key` int DEFAULT NULL,
  `col_varchar_key` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`pk`),
  KEY `idx_t1_col_int_key` (`col_int_key`),
  KEY `idx_t1_col_varchar_key` (`col_varchar_key`));
--#
-- source: t/skip_scan_hypergraph.test:24
CREATE TABLE `t2` (
  `pk` int NOT NULL AUTO_INCREMENT,
  `col_varchar_key` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`pk`),
  KEY `idx_t2_col_varchar_key` (`col_varchar_key`));
--#
-- source: t/skip_scan_hypergraph.test:31
SELECT SUBQUERY1_t1.col_varchar_key AS SUBQUERY1_field1
FROM t2 AS SUBQUERY1_t1
WHERE (SUBQUERY1_t1.pk > 5 AND
       SUBQUERY1_t1.col_varchar_key NOT IN (SELECT CHILD_SUBQUERY1_t1 .col_varchar_key AS CHILD_SUBQUERY1_field1
                                            FROM t1 AS CHILD_SUBQUERY1_t1
                                            WHERE CHILD_SUBQUERY1_t1.col_int_key = 3));
--#
-- source: t/slow_log.test:109
SELECT @@log_output,@@slow_query_log,@@long_query_time;
--#
-- source: t/slow_log.test:176
SELECT "con1 is still here.";
--#
-- source: t/slow_log.test:245
SELECT COUNT(argument)/@protdiv
  FROM mysql.general_log
 WHERE INSTR(argument,"CREATE USER")=1
   AND INSTR(argument," IDENTIFIED BY <secret>")>0
   AND event_time>=@my_start
 ORDER BY event_time;
--#
-- source: t/slow_log.test:252
SELECT COUNT(argument)/@protdiv
  FROM mysql.general_log
 WHERE INSTR(argument,"CREATE USER")=1
   AND INSTR(argument," IDENTIFIED BY <secret>")=0
   AND event_time>=@my_start
 ORDER BY event_time;
--#
-- source: t/slow_log.test:260
SELECT COUNT(sql_text)/@protdiv
  FROM mysql.slow_log
 WHERE INSTR(sql_text,"CREATE USER")=1
   AND INSTR(sql_text," IDENTIFIED BY <secret>")>0
   AND start_time>=@my_start
 ORDER BY start_time;
--#
-- source: t/slow_log.test:267
SELECT COUNT(sql_text)/@protdiv
  FROM mysql.slow_log
 WHERE INSTR(sql_text,"CREATE USER")=1
   AND INSTR(sql_text," IDENTIFIED BY <secret>")=0
   AND start_time>=@my_start
 ORDER BY start_time;
--#
-- source: t/slow_log_extra-big.test:30
DROP TABLE IF EXISTS big_table_slow;
--#
-- source: t/slow_log_extra-big.test:31
CREATE TABLE big_table_slow (id INT PRIMARY KEY AUTO_INCREMENT, v VARCHAR(100), t TEXT) ENGINE=InnoDB KEY_BLOCK_SIZE=8;
--#
-- source: t/slow_log_extra-big.test:46
SELECT COUNT(*) FROM big_table_slow;
--#
-- source: t/slow_log_extra-big.test:51
SELECT COUNT(*) FROM big_table_slow WHERE id>100 AND id<200;
--#
-- source: t/slow_log_extra-big.test:53
SELECT * FROM big_table_slow WHERE id=2;
--#
-- source: t/slow_log_extra-big.test:55
SELECT COUNT(*) FROM big_table_slow WHERE id>100;
--#
-- source: t/slow_log_extra-big.test:57
SELECT COUNT(*) FROM big_table_slow WHERE id<100;
--#
-- source: t/slow_log_extra-big.test:65
SELECT COUNT(*)=2 FROM performance_schema.threads WHERE name="thread/sql/one_connection" AND processlist_command="Sleep";
--#
-- source: t/slow_log_extra-big.test:78
DROP TABLE big_table_slow;
--#
-- source: t/slow_log_extra.test:67
DROP TABLE IF EXISTS islow;
--#
-- source: t/slow_log_extra.test:70
CREATE TABLE islow(i INT) ENGINE=innodb;
--#
-- source: t/slow_log_extra.test:71
INSERT INTO islow VALUES (1), (2), (3), (4), (5), (6), (7), (8);
--#
-- source: t/slow_log_extra.test:73
SELECT * FROM islow;
--#
-- source: t/slow_log_extra.test:84
DROP TABLE islow;
--#
-- source: t/slow_log_extra.test:126
CREATE TABLE b(id INT NOT NULL AUTO_INCREMENT);
--#
-- source: t/slow_log_extra_myisam.test:26
DROP TABLE IF EXISTS mslow;
--#
-- source: t/slow_log_extra_myisam.test:32
CREATE TABLE mslow(i INT) ENGINE=myisam;
--#
-- source: t/slow_log_extra_myisam.test:33
INSERT INTO mslow VALUES (1), (2), (3), (4), (5), (6), (7), (8);
--#
-- source: t/slow_log_extra_myisam.test:38
SELECT * FROM mslow;
--#
-- source: t/slow_log_extra_myisam.test:50
DROP TABLE mslow;
--#
-- source: t/sort_buffer_size_functionality.test:29
SELECT COUNT(@@GLOBAL.sort_buffer_size);
--#
-- source: t/sort_buffer_size_functionality.test:30
SELECT COUNT(@@SESSION.sort_buffer_size);
--#
-- source: t/sort_buffer_size_functionality.test:32
SELECT @@GLOBAL.sort_buffer_size;
--#
-- source: t/sort_buffer_size_functionality.test:33
SELECT @@SESSION.sort_buffer_size;
--#
-- source: t/sort_buffer_size_functionality.test:84
SELECT @@GLOBAL.sort_buffer_size = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='sort_buffer_size';
--#
-- source: t/sort_buffer_size_functionality.test:88
SELECT @@session.sort_buffer_size = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='sort_buffer_size';
--#
-- source: t/sort_buffer_size_functionality.test:94
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='sort_buffer_size';
--#
-- source: t/sort_buffer_size_functionality.test:105
SELECT @@sort_buffer_size = @@GLOBAL.sort_buffer_size;
--#
-- source: t/sort_buffer_size_functionality.test:107
SELECT COUNT(@@sort_buffer_size);
--#
-- source: t/sort_buffer_size_functionality.test:109
SELECT COUNT(@@local.sort_buffer_size);
--#
-- source: t/sort_buffer_size_functionality.test:116
SELECT sort_buffer_size = @@SESSION.sort_buffer_size;
--#
-- source: t/sort_buffer_size_functionality.test:128
select @@session.sort_buffer_size;
--#
-- source: t/sort_buffer_size_functionality.test:168
select variable_value from performance_schema.session_status where variable_name ='Sort_merge_passes';
--#
-- source: t/sort_buffer_size_functionality.test:169
select variable_value from performance_schema.session_status where variable_name ='Sort_rows';
--#
-- source: t/sort_buffer_size_functionality.test:170
select variable_value from performance_schema.session_status where variable_name ='Sort_scan';
--#
-- source: t/sort_buffer_size_functionality.test:182
select count(1) from (select b.* from tab1 b inner join tab1 c inner join tab1 d inner join tab1 e inner join tab1 f order by 1) a;
--#
-- source: t/sort_buffer_size_functionality.test:186
select ( select variable_value from performance_schema.global_status where variable_name ='Sort_merge_passes') - @Sort_merge_passes;
--#
-- source: t/sort_buffer_size_functionality.test:188
select (select variable_value from performance_schema.global_status where variable_name ='Sort_rows') - @Sort_rows;
--#
-- source: t/sort_buffer_size_functionality.test:189
select (select variable_value from performance_schema.global_status where variable_name ='Sort_scan') - @Sort_scan;
--#
-- source: t/sort_buffer_size_functionality.test:205
DROP TABLE IF EXISTS tab1;
--#
-- source: t/sp-bugs.test:11
CREATE FUNCTION f2 () RETURNS INTEGER
BEGIN
   DECLARE CONTINUE HANDLER FOR SQLSTATE '42000' SET @aux = 1;
   RETURN f_not_exists () ;
END|
CREATE PROCEDURE p3 ( arg1 VARCHAR(32) )
BEGIN
   CALL p_not_exists ( );
END|
DELIMITER ;|
--echo 
--error ER_SP_DOES_NOT_EXIST
CALL p3 ( f2 () );

DROP SCHEMA testdb;

CREATE SCHEMA testdb;
USE testdb;
DELIMITER;
--#
-- source: t/sp-bugs.test:30
CREATE FUNCTION f2 () RETURNS INTEGER
BEGIN
   DECLARE CONTINUE HANDLER FOR SQLSTATE '42000' SET @aux = 1;
   RETURN f_not_exists () ;
END|
CREATE PROCEDURE p3 ( arg2 INTEGER )
BEGIN
   CALL p_not_exists ( );
END|
DELIMITER ;|
--echo 
--error ER_SP_DOES_NOT_EXIST
CALL p3 ( f2 () );

DROP SCHEMA testdb;

CREATE SCHEMA testdb;
USE testdb;
DELIMITER;
--#
-- source: t/sp-bugs.test:49
CREATE FUNCTION f2 () RETURNS INTEGER
BEGIN
   DECLARE CONTINUE HANDLER FOR SQLSTATE '42000' SET @aux = 1;
   RETURN f_not_exists () ;
END|
DELIMITER ;|
--echo 
SELECT f2 ();

DROP SCHEMA testdb;

USE test;

--echo 
--echo 
--echo 

--disable_warnings
DROP TABLE IF EXISTS t1;
DROP TRIGGER IF EXISTS tr1;
DROP PROCEDURE IF EXISTS p1;
--enable_warnings

CREATE TABLE t1 (f1 INTEGER);
CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW SET @aux = 1;
CREATE PROCEDURE p1 () DROP TRIGGER tr1;

CALL p1 ();
--error ER_TRG_DOES_NOT_EXIST
CALL p1 ();

DROP TABLE t1;
DROP PROCEDURE p1;

--echo 
--echo 
--echo 

--disable_warnings
DROP TABLE IF EXISTS t1;
DROP TRIGGER IF EXISTS tr1;
DROP PROCEDURE IF EXISTS p1;
--enable_warnings

CREATE TABLE t1 (f1 INTEGER);
CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW SET @aux = 1;
CREATE PROCEDURE p1 () DROP TRIGGER tr1;

CALL p1 ();
--error ER_TRG_DOES_NOT_EXIST
CALL p1 ();

DROP TABLE t1;
DROP PROCEDURE p1;

--echo 
--echo 
--echo 
--echo 

--disable_warnings
SET @@SQL_MODE = 'STRICT_ALL_TABLES';
DROP DATABASE IF EXISTS db1;
CREATE DATABASE db1;
USE db1;
DROP TABLE IF EXISTS t1;
CREATE TABLE t1 (c1 int NOT NULL PRIMARY KEY);
INSERT INTO t1 VALUES (1);
DELIMITER $$;
CREATE FUNCTION f1 (
	some_value int
)
RETURNS smallint
DETERMINISTIC
BEGIN
	INSERT INTO t1 SET c1 = some_value;
        RETURN(LAST_INSERT_ID());
END$$
DELIMITER ;$$
DROP DATABASE IF EXISTS db2;
CREATE DATABASE db2;
--enable_warnings
USE db2;
SELECT DATABASE();
--error ER_DUP_ENTRY
SELECT db1.f1(1);
SELECT DATABASE();
USE test;
DROP FUNCTION db1.f1;
DROP TABLE db1.t1;
DROP DATABASE db1;
DROP DATABASE db2;

--echo 
--echo 
--echo 
--echo 

--disable_warnings
DROP DATABASE IF EXISTS testdb;
--enable_warnings
CREATE DATABASE testdb;
USE testdb;
CREATE TABLE t1 (id1 INT PRIMARY KEY);
DELIMITER $;
CREATE PROCEDURE `p1`()
BEGIN
    CREATE TABLE IF NOT EXISTS t2(id INT PRIMARY KEY,
    CONSTRAINT FK FOREIGN KEY (id) REFERENCES t1( id1 ));
END$
DELIMITER ;$
CALL p1();
--echo 
CALL p1(); 
DROP DATABASE testdb;
USE test;

--echo End of 5.1 tests

--echo 
--echo 
--echo 
--echo 

CREATE FUNCTION sf() RETURNS BLOB RETURN "";
SELECT sf();
DROP FUNCTION sf;

--echo 
--echo 
--echo 
SET @@SQL_MODE = '';
DELIMITER $;
CREATE FUNCTION testf_bug11763507() RETURNS INT
BEGIN
    RETURN 0;
END
$

CREATE PROCEDURE testp_bug11763507()
BEGIN
    SELECT "PROCEDURE testp_bug11763507";
END
$

DELIMITER ;$


SELECT testf_bug11763507();
SELECT TESTF_bug11763507();

--replace_column 6 
SHOW FUNCTION STATUS LIKE  'testf_bug11763507';
--replace_column 6 
SHOW FUNCTION STATUS WHERE NAME='testf_bug11763507';
--replace_column 6 
SHOW FUNCTION STATUS LIKE  'TESTF_bug11763507';
--replace_column 6 
SHOW FUNCTION STATUS WHERE NAME='TESTF_bug11763507';

SHOW CREATE FUNCTION testf_bug11763507;
SHOW CREATE FUNCTION TESTF_bug11763507;


CALL testp_bug11763507();
CALL TESTP_bug11763507();

--replace_column 6 
SHOW PROCEDURE STATUS LIKE  'testp_bug11763507';
--replace_column 6 
SHOW PROCEDURE STATUS WHERE NAME='testp_bug11763507';
--replace_column 6 
SHOW PROCEDURE STATUS LIKE  'TESTP_bug11763507';
--replace_column 6 
SHOW PROCEDURE STATUS WHERE NAME='TESTP_bug11763507';

SHOW CREATE PROCEDURE testp_bug11763507;
SHOW CREATE PROCEDURE TESTP_bug11763507;


SELECT specific_name FROM INFORMATION_SCHEMA.ROUTINES WHERE specific_name LIKE 'testf_bug11763507';
SELECT specific_name FROM INFORMATION_SCHEMA.ROUTINES WHERE specific_name LIKE 'TESTF_bug11763507';

SELECT specific_name FROM INFORMATION_SCHEMA.ROUTINES WHERE specific_name='testf_bug11763507';
SELECT specific_name FROM INFORMATION_SCHEMA.ROUTINES WHERE specific_name='TESTF_bug11763507';

DROP PROCEDURE testp_bug11763507;
DROP FUNCTION testf_bug11763507;

--echo 

--echo 
--echo 
--echo 

SET sql_mode='NO_ENGINE_SUBSTITUTION';

delimiter;
--#
-- source: t/sp-bugs.test:247
CREATE FUNCTION f1(arg TINYINT UNSIGNED) RETURNS TINYINT
BEGIN
  RETURN abs('1abcd');
END|
delimiter ;|
SELECT f1(-25);
SELECT f1(25);
SET sql_mode=default;

--error ER_WARN_DATA_OUT_OF_RANGE
SELECT f1(-25);
SELECT f1(10);
DROP FUNCTION f1;

SET sql_mode='NO_ENGINE_SUBSTITUTION';

delimiter;
--#
-- source: t/sp-bugs.test:264
CREATE PROCEDURE f1(IN arg TINYINT UNSIGNED)
BEGIN
  DECLARE arg1 TINYINT;
  select abs('1abcd') into arg;
END|
delimiter ;|
CALL f1(-25);
CALL f1(25);
SET sql_mode=default;

--error ER_WARN_DATA_OUT_OF_RANGE
CALL f1(-25);
CALL f1(10);
DROP PROCEDURE f1;


SELECT SUBTIME('2006-07-16' , '05:05:02.040778');
SELECT abs('1bcd');


delimiter;
--#
-- source: t/sp-bugs.test:285
CREATE PROCEDURE sp1()
BEGIN
SELECT SUBTIME('2006-07-16' , '05:05:02.040778');
END|
CREATE PROCEDURE sp2()
BEGIN
DECLARE v1 TINYINT DEFAULT 450000;
END|
delimiter ;|
CALL sp1();
--error ER_WARN_DATA_OUT_OF_RANGE
CALL sp2();
DROP PROCEDURE sp1;
DROP PROCEDURE sp2;


CREATE FUNCTION fn1(arg TINYINT UNSIGNED) RETURNS float deterministic RETURN abs('1abcd');
delimiter;
--#
-- source: t/sp-bugs.test:303
CREATE FUNCTION fn2() RETURNS tinyint
BEGIN
DECLARE v1 TINYINT DEFAULT 450000;
RETURN v1;
END|
delimiter ;|

--error ER_TRUNCATED_WRONG_VALUE
SELECT fn1(25);

--error ER_WARN_DATA_OUT_OF_RANGE
SELECT fn1(-25);

--error ER_WARN_DATA_OUT_OF_RANGE
SELECT fn2();
SET sql_mode='NO_ENGINE_SUBSTITUTION';
--error ER_TRUNCATED_WRONG_VALUE
SELECT fn1(-25);
DROP FUNCTION fn1;
DROP FUNCTION fn2;


CREATE FUNCTION fn1() RETURNS float deterministic RETURN floor('1.1a');

SET sql_mode=default;
CREATE TABLE t1(a INT);
CREATE FUNCTION fn2() RETURNS float deterministic RETURN floor('1.1a');
CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW SET @a=fn2();

--error ER_TRUNCATED_WRONG_VALUE
INSERT INTO t1 VALUES(1);
DROP TRIGGER tr1;
CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW SET @a=fn1();

INSERT INTO t1 VALUES(1);
DROP FUNCTION fn1;
DROP FUNCTION fn2;
DROP TRIGGER tr1;
DROP TABLE t1;


SET sql_mode=traditional;

SELECT 1/0;
SET sql_mode='';
delimiter;
--#
-- source: t/sp-bugs.test:349
CREATE PROCEDURE proc_c()
BEGIN
  DECLARE div_zero INTEGER;
  SET SQL_MODE='TRADITIONAL';
  SELECT 1/0;
END|
delimiter ;|

CALL proc_c();
DROP PROCEDURE proc_c;

SET sql_mode=traditional;
delimiter;
