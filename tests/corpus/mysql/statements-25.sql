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
-- source: t/validate_password_component.test:30
CREATE USER 'user1'@'localhost' IDENTIFIED BY 'pass';
--#
-- source: t/validate_password_component.test:31
GRANT ALL ON mysql.* TO 'user1'@'localhost';
--#
-- source: t/validate_password_component.test:43
CREATE USER 'user'@'localhost' IDENTIFIED BY '';
--#
-- source: t/validate_password_component.test:45
ALTER USER 'base_user'@'localhost' IDENTIFIED BY 'aweg';
--#
-- source: t/validate_password_component.test:46
ALTER USER 'base_user'@'localhost' IDENTIFIED BY 'password3';
--#
-- source: t/validate_password_component.test:47
ALTER USER 'base_user'@'localhost' IDENTIFIED BY 'password';
--#
-- source: t/validate_password_component.test:49
ALTER USER 'base_user'@'localhost' IDENTIFIED BY 'passwor';
--#
-- source: t/validate_password_component.test:52
ALTER USER 'base_user'@'localhost' IDENTIFIED BY 'afrgtyhlp98';
--#
-- source: t/validate_password_component.test:53
ALTER USER 'base_user'@'localhost' IDENTIFIED BY 'iuyt567nbvfA';
--#
-- source: t/validate_password_component.test:58
ALTER USER 'base_user'@'localhost' IDENTIFIED BY '';
--#
-- source: t/validate_password_component.test:59
ALTER USER 'base_user'@'localhost' IDENTIFIED BY 'p';
--#
-- source: t/validate_password_component.test:69
PREPARE stmt1 FROM 'UPDATE mysql.user SET authentication_string=(?) where USER = ?';
--#
-- source: t/validate_password_component.test:70
SET @a = REPEAT('a',2147483647);
--#
-- source: t/validate_password_component.test:71
SET @b = 'user@localhost';
--#
-- source: t/validate_password_component.test:72
EXECUTE stmt1 USING @a,@b;
--#
-- source: t/validate_password_component.test:77
SET @a = REPEAT('a',1048576);
--#
-- source: t/validate_password_component.test:90
CREATE USER 'user'@'localhost' IDENTIFIED BY 'aedfoiASE$%';
--#
-- source: t/validate_password_component.test:92
ALTER USER 'user'@'localhost' IDENTIFIED BY 'foiuiuytd78';
--#
-- source: t/validate_password_component.test:94
ALTER USER 'user'@'localhost' IDENTIFIED BY 'abcdefgh';
--#
-- source: t/validate_password_component.test:96
ALTER USER 'user'@'localhost' IDENTIFIED BY 'abcdeFGH';
--#
-- source: t/validate_password_component.test:97
ALTER USER 'user'@'localhost' IDENTIFIED BY 'pasretryFRGH&^98';
--#
-- source: t/validate_password_component.test:100
CREATE USER 'user'@'localhost' IDENTIFIED BY 'aedSWEhjui';
--#
-- source: t/validate_password_component.test:101
ALTER USER 'user'@'localhost' IDENTIFIED BY 'gruyuHOIU&*(';
--#
-- source: t/validate_password_component.test:102
ALTER USER 'user'@'localhost' IDENTIFIED BY 'passwor0987**&';
--#
-- source: t/validate_password_component.test:104
ALTER USER 'base_user'@'localhost' IDENTIFIED BY 'piufgklol';
--#
-- source: t/validate_password_component.test:105
ALTER USER 'base_user'@'localhost' IDENTIFIED BY 'password1A#';
--#
-- source: t/validate_password_component.test:110
ALTER USER 'base_user'@'localhost' IDENTIFIED BY 'erftuiik';
--#
-- source: t/validate_password_component.test:112
ALTER USER 'base_user'@'localhost' IDENTIFIED BY 'erftuIIK';
--#
-- source: t/validate_password_component.test:114
ALTER USER 'base_user'@'localhost' IDENTIFIED BY 'erftu123';
--#
-- source: t/validate_password_component.test:119
ALTER USER 'base_user'@'localhost' IDENTIFIED BY 'password12A#';
--#
-- source: t/validate_password_component.test:124
ALTER USER 'base_user'@'localhost' IDENTIFIED BY 'password1AB#';
--#
-- source: t/validate_password_component.test:144
CREATE USER 'user'@'localhost' IDENTIFIED BY 'password';
--#
-- source: t/validate_password_component.test:148
ALTER USER 'base_user'@'localhost' IDENTIFIED BY 'pass12345A#';
--#
-- source: t/validate_password_component.test:150
ALTER USER 'base_user'@'localhost' IDENTIFIED BY 'pass0000A#';
--#
-- source: t/validate_password_component.test:155
SELECT VALIDATE_PASSWORD_STRENGTH('password', 0);
--#
-- source: t/validate_password_component.test:157
SELECT VALIDATE_PASSWORD_STRENGTH();
--#
-- source: t/validate_password_component.test:158
SELECT VALIDATE_PASSWORD_STRENGTH('');
--#
-- source: t/validate_password_component.test:159
SELECT VALIDATE_PASSWORD_STRENGTH('pass');
--#
-- source: t/validate_password_component.test:160
SELECT VALIDATE_PASSWORD_STRENGTH('password');
--#
-- source: t/validate_password_component.test:161
SELECT VALIDATE_PASSWORD_STRENGTH('password0000');
--#
-- source: t/validate_password_component.test:162
SELECT VALIDATE_PASSWORD_STRENGTH('password1A#');
--#
-- source: t/validate_password_component.test:163
SELECT VALIDATE_PASSWORD_STRENGTH('PA12wrd!#');
--#
-- source: t/validate_password_component.test:164
SELECT VALIDATE_PASSWORD_STRENGTH('PA00wrd!#');
--#
-- source: t/validate_password_component.test:188
CREATE USER 'user2'@'localhost' IDENTIFIED BY 'password';
--#
-- source: t/validate_password_component.test:189
CREATE USER 'user2'@'localhost' IDENTIFIED BY 'PA00wrd!#';
--#
-- source: t/validate_password_component.test:191
ALTER USER 'user2'@'localhost' IDENTIFIED BY 'password';
--#
-- source: t/validate_password_component.test:192
ALTER USER 'user2'@'localhost' IDENTIFIED BY 'PA00wrd!#';
--#
-- source: t/validate_password_component.test:198
DROP USER 'base_user'@'localhost';
--#
-- source: t/validate_password_component.test:200
DROP USER 'user'@'localhost';
--#
-- source: t/validate_password_component.test:208
SELECT @@validate_password.length,
       @@validate_password.number_count,
       @@validate_password.mixed_case_count,
       @@validate_password.special_char_count,
       @@validate_password.policy,
       @@validate_password.dictionary_file;
--#
-- source: t/validate_password_component.test:234
CREATE USER 'user1'@'localhost' IDENTIFIED BY 'passWORD123#';
--#
-- source: t/validate_password_component.test:240
SELECT VARIABLE_VALUE FROM performance_schema.global_status
  WHERE VARIABLE_NAME = 'validate_password.dictionary_file_words_count';
--#
-- source: t/validate_password_component.test:243
SELECT VARIABLE_VALUE into @ts1 FROM performance_schema.global_status
  WHERE VARIABLE_NAME = "validate_password.dictionary_file_last_parsed";
--#
-- source: t/validate_password_component.test:248
SELECT @ts1;
--#
-- source: t/validate_password_component.test:251
SELECT LENGTH(@ts1);
--#
-- source: t/validate_password_component.test:263
SELECT VARIABLE_VALUE into @ts2 FROM performance_schema.global_status
  WHERE VARIABLE_NAME = "validate_password.dictionary_file_last_parsed";
--#
-- source: t/validate_password_component.test:267
SELECT @ts1 <> @ts2;
--#
-- source: t/validate_password_component.test:270
CREATE USER 'user2'@'localhost' IDENTIFIED BY 'passWORD123#';
--#
-- source: t/validate_password_component.test:278
SELECT NAME FROM performance_schema.setup_instruments WHERE NAME LIKE '%validate%';
--#
-- source: t/validate_password_component.test:279
SELECT NAME FROM performance_schema.rwlock_instances WHERE NAME LIKE '%validate%';
--#
-- source: t/validate_password_component.test:282
DROP USER 'user1'@'localhost', 'user2'@'localhost';
--#
-- source: t/validate_password_component.test:309
SET @@session.session_track_system_variables='validate_password.policy,autocommit';
--#
-- source: t/validate_password_component.test:326
SELECT VALIDATE_PASSWORD_STRENGTH(REPEAT("aA1#", 26));
--#
-- source: t/validate_password_component.test:333
SELECT VALIDATE_PASSWORD_STRENGTH(NULL);
--#
-- source: t/validate_password_component.test:334
SELECT VALIDATE_PASSWORD_STRENGTH('NULL');
--#
-- source: t/validate_password_component.test:397
SELECT @@GLOBAL.VALIDATE_PASSWORD.LENGTH;
--#
-- source: t/validate_password_component.test:398
SELECT @@GLOBAL.VALIDATE_PASSWORD.NUMBER_COUNT;
--#
-- source: t/validate_password_component.test:399
SELECT @@GLOBAL.VALIDATE_PASSWORD.MIXED_CASE_COUNT;
--#
-- source: t/validate_password_component.test:400
SELECT @@GLOBAL.VALIDATE_PASSWORD.SPECIAL_CHAR_COUNT;
--#
-- source: t/validate_password_component.test:442
SET @a='Aaaaaaaaa1!';
--#
-- source: t/validate_password_component.test:445
SELECT VALIDATE_PASSWORD_STRENGTH(@a);
--#
-- source: t/validate_password_component.test:459
CREATE USER 'sha256user'@'localhost' IDENTIFIED WITH sha256_password;
--#
-- source: t/validate_password_component.test:466
CREATE USER passtest@localhost;
--#
-- source: t/validate_password_component.test:467
CREATE TABLE test.t1 (a int);
--#
-- source: t/validate_password_component.test:488
SELECT VALIDATE_PASSWORD_STRENGTH( 0x6E616E646F73617135234552 );
--#
-- source: t/validate_password_component.test:489
SELECT VALIDATE_PASSWORD_STRENGTH( 0xae4fb3774143790d0036033d6e );
--#
-- source: t/validate_password_component.test:501
CREATE USER 'passtest'@'localhost' IDENTIFIED BY 'My!Complex@Passw0rd';
--#
-- source: t/validate_password_component.test:503
GRANT ALL ON *.* TO 'passtest'@'localhost';
--#
-- source: t/validate_password_component.test:504
DROP USER 'passtest'@'localhost';
--#
-- source: t/validate_password_component.test:525
show variables like 'validate_password%';
--#
-- source: t/validate_password_component.test:563
SELECT VALIDATE_PASSWORD_STRENGTH(CAST(0xd2 AS CHAR(10)));
--#
-- source: t/validate_password_component.test:564
SELECT VALIDATE_PASSWORD_STRENGTH(CAST(0xd2 AS BINARY(10)));
--#
-- source: t/validate_password_component.test:572
DO validate_password_strength(export_set('a','a','a','a','a'));
--#
-- source: t/validate_password_component.test:574
SELECT export_set('a','a','a','a','a');
--#
-- source: t/validate_password_component.test:576
SELECT isnull(export_set('a','a','a','a','a'));
--#
-- source: t/validate_password_component.test:588
create user user@localhost identified by 'ABCabc1!';
--#
-- source: t/validate_password_component.test:589
grant all privileges on *.* to user@localhost;
--#
-- source: t/validate_password_component_check_user.test:13
SET @@session.validate_password.check_user_name= ON;
--#
-- source: t/validate_password_component_check_user.test:17
SET validate_password.check_user_name= ON;
--#
-- source: t/validate_password_component_check_user.test:31
CREATE USER "base_user"@localhost IDENTIFIED BY 'base_user';
--#
-- source: t/validate_password_component_check_user.test:32
GRANT ALL PRIVILEGES ON test.* TO "base_user"@localhost;
--#
-- source: t/validate_password_component_check_user.test:36
ALTER USER "base_user"@localhost IDENTIFIED BY 'base_user';
--#
-- source: t/validate_password_component_check_user.test:39
CREATE USER foo@localhost IDENTIFIED BY 'root';
--#
-- source: t/validate_password_component_check_user.test:41
SELECT VALIDATE_PASSWORD_STRENGTH('root') = 0;
--#
-- source: t/validate_password_component_check_user.test:43
SELECT VALIDATE_PASSWORD_STRENGTH('toor') = 0;
--#
-- source: t/validate_password_component_check_user.test:45
SELECT VALIDATE_PASSWORD_STRENGTH('Root') <> 0;
--#
-- source: t/validate_password_component_check_user.test:47
SELECT VALIDATE_PASSWORD_STRENGTH('Toor') <> 0;
--#
-- source: t/validate_password_component_check_user.test:49
SELECT VALIDATE_PASSWORD_STRENGTH('fooHoHo%1') <> 0;
--#
-- source: t/validate_password_component_check_user.test:63
SELECT VALIDATE_PASSWORD_STRENGTH('base_user') = 0;
--#
-- source: t/validate_password_component_check_user.test:65
SELECT VALIDATE_PASSWORD_STRENGTH('resu_esab') = 0;
--#
-- source: t/validate_password_component_check_user.test:72
REVOKE ALL PRIVILEGES ON test.* FROM "base_user"@localhost;
--#
-- source: t/validate_password_component_check_user.test:73
DROP USER "base_user"@localhost;
--#
-- source: t/validate_password_component_check_user.test:76
CREATE USER ""@localhost;
--#
-- source: t/validate_password_component_check_user.test:77
GRANT ALL PRIVILEGES ON test.* TO ""@localhost;
--#
-- source: t/validate_password_component_check_user.test:84
SELECT VALIDATE_PASSWORD_STRENGTH('login_user') = 0;
--#
-- source: t/validate_password_component_check_user.test:87
SELECT VALIDATE_PASSWORD_STRENGTH('resu_nigol') = 0;
--#
-- source: t/validate_password_component_check_user.test:92
REVOKE ALL PRIVILEGES ON test.* FROM ""@localhost;
--#
-- source: t/validate_password_component_check_user.test:93
DROP USER ""@localhost;
--#
-- source: t/validate_password_component_random_password.test:9
CREATE USER 'usr1'@'localhost' IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: t/validate_password_component_random_password.test:11
CREATE USER 'usr2'@'localhost' IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: t/validate_password_component_random_password.test:12
GRANT ALL ON mysql.* TO 'usr1'@'localhost';
--#
-- source: t/validate_password_component_random_password.test:26
CREATE USER 'usr3'@'localhost' IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: t/validate_password_component_random_password.test:28
ALTER USER 'usr1'@'localhost' IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: t/validate_password_component_random_password.test:31
DROP USER 'usr3'@'localhost';
--#
-- source: t/validate_password_component_random_password.test:164
DROP USER 'usr1'@'localhost';
--#
-- source: t/validate_password_component_random_password.test:165
DROP USER 'usr2'@'localhost';
--#
-- source: t/validate_password_plugin.test:10
CREATE USER 'base_user'@'localhost' IDENTIFIED BY 'pass',
  'user1'@'localhost' IDENTIFIED BY 'pass';
--#
-- source: t/validate_password_plugin.test:36
ALTER USER 'base_user'@'localhost' IDENTIFIED BY 'password1234';
--#
-- source: t/validate_password_plugin.test:126
ALTER USER 'base_user'@'localhost' IDENTIFIED BY 'PA00wrd!#';
--#
-- source: t/validate_password_plugin.test:184
SELECT @@validate_password_length,
       @@validate_password_number_count,
       @@validate_password_mixed_case_count,
       @@validate_password_special_char_count,
       @@validate_password_policy,
       @@validate_password_dictionary_file;
--#
-- source: t/validate_password_plugin.test:216
SELECT VARIABLE_VALUE FROM performance_schema.global_status
  WHERE VARIABLE_NAME = 'validate_password_dictionary_file_words_count';
--#
-- source: t/validate_password_plugin.test:219
SELECT VARIABLE_VALUE into @ts1 FROM performance_schema.global_status
  WHERE VARIABLE_NAME = "validate_password_dictionary_file_last_parsed";
--#
-- source: t/validate_password_plugin.test:239
SELECT VARIABLE_VALUE into @ts2 FROM performance_schema.global_status
  WHERE VARIABLE_NAME = "validate_password_dictionary_file_last_parsed";
--#
-- source: t/validate_password_plugin_check_user.test:7
SELECT @@global.validate_password_check_user_name;
--#
-- source: t/validate_password_plugin_check_user.test:11
SET @@session.validate_password_check_user_name= ON;
--#
-- source: t/validate_password_plugin_check_user.test:15
SET validate_password_check_user_name= ON;
--#
-- source: t/varbinary.test:13
select 0x41,0x41+0,0x41 | 0x7fffffffffffffff | 0,0xffffffffffffffff | 0 ;
--#
-- source: t/varbinary.test:14
select 0x31+1,concat(0x31)+1,-0xf;
--#
-- source: t/varbinary.test:15
select x'31',X'ffff'+0;
--#
-- source: t/varbinary.test:21
create table t1 (ID int(8) unsigned zerofill not null auto_increment,UNIQ bigint(21) unsigned zerofill not null,primary key (ID),unique (UNIQ) );
--#
-- source: t/varbinary.test:22
insert into t1 set UNIQ=0x38afba1d73e6a18a;
--#
-- source: t/varbinary.test:23
insert into t1 set UNIQ=123;
--#
-- source: t/varbinary.test:25
explain select * from t1 where UNIQ=0x38afba1d73e6a18a;
--#
-- source: t/varbinary.test:32
select x'hello';
--#
-- source: t/varbinary.test:39
create table t1 select 1 as x, 2 as xx;
--#
-- source: t/varbinary.test:40
select x,xx from t1;
--#
-- source: t/varbinary.test:50
drop table if exists table_28127_a;
--#
-- source: t/varbinary.test:51
drop table if exists table_28127_b;
--#
-- source: t/varbinary.test:55
show create table table_28127_a;
--#
-- source: t/varbinary.test:58
show create table table_28127_b;
--#
-- source: t/varbinary.test:60
drop table table_28127_a;
--#
-- source: t/varbinary.test:61
drop table table_28127_b;
--#
-- source: t/varbinary.test:67
select 0b01000001;
--#
-- source: t/varbinary.test:69
select 0x41;
--#
-- source: t/varbinary.test:71
select b'01000001';
--#
-- source: t/varbinary.test:73
select x'41', 0+x'41';
--#
-- source: t/varbinary.test:75
select N'abc', length(N'abc');
--#
-- source: t/varbinary.test:77
select N'', length(N'');
--#
-- source: t/varbinary.test:79
select '', length('');
--#
-- source: t/varbinary.test:81
select b'', 0+b'';
--#
-- source: t/varbinary.test:83
select x'', 0+x'';
--#
-- source: t/varbinary.test:86
select 0x;
--#
-- source: t/varbinary.test:89
select 0b;
--#
-- source: t/varbinary.test:92
create TABLE t1(a INT, b VARBINARY(4), c VARBINARY(4));
--#
-- source: t/varbinary.test:93
INSERT INTO t1 VALUES
(1, 0x31393831, 0x31303037),
(2, 0x31393832, 0x31303038),
(3, 0x31393833, 0x31303039),
(3, 0x31393834, 0x31393831),
(4, 0x31393835, 0x31393832),
(5, 0x31393836, 0x31303038);
--#
-- source: t/varbinary.test:105
SELECT
hex(b & c), hex(b & 0x31393838), b & NULL, hex(b & 0b00000000000000000000000000001011),
hex(0x31393838 & b), NULL & b, hex(0b00000000000000000000000000001011 & b)
FROM t1;
--#
-- source: t/varbinary.test:110
SELECT
hex(b | c), hex(b | 0x31393838), b | NULL, hex(b | 0b00000000000000000000000000001011),
hex(0x31393838 | b), NULL | b, hex(0b00000000000000000000000000001011 | b)
FROM t1;
--#
-- source: t/varbinary.test:115
SELECT
hex(b ^ c), hex(b ^ 0x31393838), b ^ NULL, hex(b ^ 0b00000000000000000000000000001011),
hex(0x31393838 ^ b), NULL ^ b, hex(0b00000000000000000000000000001011 ^ b)
FROM t1;
--#
-- source: t/varbinary.test:120
SELECT BIT_COUNT(b), HEX(~b), HEX(b << 1), HEX(b >> 1) from t1;
--#
-- source: t/varbinary.test:121
SELECT HEX(BIT_AND(b)), HEX(BIT_OR(b)), HEX(BIT_XOR(b)) FROM t1 GROUP BY a;
--#
-- source: t/varbinary.test:128
CREATE PROCEDURE test_bin_op()
SELECT
HEX(b & c), HEX(b & 0x31393838), b & NULL, HEX(b & 0b00000000000000000000000000001011),
HEX(0x31393838 & b), NULL & b, HEX(0b00000000000000000000000000001011 & b),
HEX(b | c), HEX(b | 0x31393838), b | NULL, HEX(b | 0b00000000000000000000000000001011),
HEX(0x31393838 | b), NULL | b, HEX(0b00000000000000000000000000001011 | b),
HEX(b ^ c), HEX(b ^ 0x31393838), b ^ NULL, HEX(b ^ 0b00000000000000000000000000001011),
HEX(0x31393838 ^ b), NULL ^ b, HEX(0b00000000000000000000000000001011 ^ b),
BIT_COUNT(b), HEX(~b), HEX(b << 1), HEX(b >> 1)
FROM t1;
--#
-- source: t/varbinary.test:139
CALL test_bin_op();
--#
-- source: t/varbinary.test:141
DROP PROCEDURE test_bin_op;
--#
-- source: t/varbinary.test:143
CREATE PROCEDURE test_bin_op()
SELECT HEX(BIT_AND(b)), HEX(BIT_OR(b)), HEX(BIT_XOR(b)) FROM t1 GROUP BY a;
--#
-- source: t/varbinary.test:150
CREATE PROCEDURE test_bin_op()
SELECT HEX(BIT_AND(b)), HEX(BIT_OR(b)), HEX(BIT_XOR(b)) FROM t1;
--#
-- source: t/varbinary.test:161
PREPARE s1 FROM
"SELECT
HEX(b & c), HEX(b & 0x31393838), b & NULL, HEX(b & 0b00000000000000000000000000001011),
HEX(0x31393838 & b), NULL & b, HEX(0b00000000000000000000000000001011 & b),
HEX(b | c), HEX(b | 0x31393838), b | NULL, HEX(b | 0b00000000000000000000000000001011),
HEX(0x31393838 | b), NULL | b, HEX(0b00000000000000000000000000001011 | b),
HEX(b ^ c), HEX(b ^ 0x31393838), b ^ NULL, HEX(b ^ 0b00000000000000000000000000001011),
HEX(0x31393838 ^ b), NULL ^ b, HEX(0b00000000000000000000000000001011 ^ b),
BIT_COUNT(b), HEX( ~b), HEX(b << 1), HEX(b >> 1)
FROM t1;";
--#
-- source: t/varbinary.test:175
PREPARE s2 from "SELECT HEX(BIT_AND(b)), HEX(BIT_OR(b)), HEX(BIT_XOR(b)) FROM t1 GROUP BY a";
--#
-- source: t/varbinary.test:179
PREPARE s2 from "SELECT HEX(BIT_AND(b)), HEX(BIT_OR(b)), HEX(BIT_XOR(b)) FROM t1";
--#
-- source: t/varbinary.test:187
CREATE VIEW v1 AS
SELECT
HEX(b & c), HEX(b & 0x31393838), b & NULL, HEX(b & 0b00000000000000000000000000001011),
HEX(0x31393838 & b), NULL & b, HEX(0b00000000000000000000000000001011 & b),
HEX(b | c), HEX(b | 0x31393838), b | NULL, HEX(b | 0b00000000000000000000000000001011),
HEX(0x31393838 | b), NULL | b, HEX(0b00000000000000000000000000001011 | b),
HEX(b ^ c), HEX(b ^ 0x31393838), b ^ NULL, HEX(b ^ 0b00000000000000000000000000001011),
HEX(0x31393838 ^ b), NULL ^ b, HEX(0b00000000000000000000000000001011 ^ b),
BIT_COUNT(b), HEX(~b), HEX(b << 1), HEX(b >> 1)
FROM t1;
--#
-- source: t/varbinary.test:197
SELECT * from v1;
--#
-- source: t/varbinary.test:200
CREATE VIEW v2 AS
SELECT HEX(BIT_AND(b)), HEX(BIT_OR(b)), HEX(BIT_XOR(b)) FROM t1 GROUP BY a;
--#
-- source: t/varbinary.test:202
SELECT * from v2;
--#
-- source: t/varbinary.test:205
CREATE VIEW v3 AS
SELECT HEX(BIT_AND(b)), HEX(BIT_OR(b)), HEX(BIT_XOR(b)) FROM t1;
--#
-- source: t/varbinary.test:207
SELECT * from v3;
--#
-- source: t/varbinary.test:216
SELECT
a & 0x31393838, 0x31393838 & a, 0x31393838 & 0x31393838, 0x31393838 & NULL,
0x31393838 & 0b1011, NULL & 0x31393838, 0b1011 & 0x31393838, NULL & NULL,
NULL & 0b1011, 0b1011 & NULL, 0b1011 & 0b1011, BIT_COUNT(a)
FROM t1;
--#
-- source: t/varbinary.test:222
SELECT
a | 0x31393838, 0x31393838 | a, 0x31393838 | 0x31393838, 0x31393838 | NULL,
0x31393838 | 0b1011, NULL | 0x31393838, 0b1011 | 0x31393838, NULL | NULL,
NULL | 0b1011, 0b1011 | NULL, 0b1011 | 0b1011
FROM t1;
--#
-- source: t/varbinary.test:228
SELECT
a ^ 0x31393838, 0x31393838 ^ a, 0x31393838 ^ 0x31393838, 0x31393838 ^ NULL,
0x31393838 ^ 0b1011, NULL ^ 0x31393838, 0b1011 ^ 0x31393838, NULL ^ NULL,
NULL ^ 0b1011, 0b1011 ^ NULL, 0b1011 ^ 0b1011
FROM t1;
--#
-- source: t/varbinary.test:234
SELECT a, BIT_AND(a), BIT_OR(a), BIT_XOR(a),
~NULL, NULL << 1, NULL >> 1, 1 << NULL, 1 >> NULL,
~0x31393838, 0x31393838 << 1, 0x31393838 >> 1,
~0b1011, 0b1011 << 1, 0b1011 >> 1
FROM t1
GROUP BY a;
--#
-- source: t/varbinary.test:248
SELECT '12' | '12';
--#
-- source: t/varbinary.test:249
SELECT _binary '12' | '12';
--#
-- source: t/varbinary.test:250
SELECT _binary '12' | _binary '12';
--#
-- source: t/varbinary.test:251
SELECT _binary '12' | 0x0001;
--#
-- source: t/varbinary.test:252
SELECT _binary '12' | 1;
--#
-- source: t/varbinary.test:257
SELECT '12' | 0x01;
--#
-- source: t/varbinary.test:258
SELECT '12' | 1;
--#
-- source: t/varbinary.test:259
SELECT CAST('12' AS binary) | 0x0001;
--#
-- source: t/varbinary.test:260
SELECT CAST('12' AS binary) | 1;
--#
-- source: t/varbinary.test:261
SELECT CAST(b AS char) | 0x31393838 FROM t1 LIMIT 1;
--#
-- source: t/varbinary.test:262
SELECT (b + 0) | 0x31393838 FROM t1 LIMIT 1;
--#
-- source: t/varbinary.test:263
SELECT CAST(0x01 AS char) | 0x31393838 FROM t1 LIMIT 1;
--#
-- source: t/varbinary.test:264
SELECT 0x01 << 1;
--#
-- source: t/varbinary.test:265
SELECT _binary '12' << 1;
--#
-- source: t/varbinary.test:267
SELECT CAST('12' AS binary) << 1;
--#
-- source: t/varbinary.test:268
SELECT CAST(b AS char) << 1 FROM t1 LIMIT 1;
--#
-- source: t/varbinary.test:269
SELECT CAST(b AS unsigned) << 1 FROM t1 LIMIT 1;
--#
-- source: t/varbinary.test:270
SELECT (b + 0) << 1 FROM t1 LIMIT 1;
--#
-- source: t/varbinary.test:271
SELECT CAST(b AS unsigned) | 0x31393838 FROM t1 LIMIT 1;
--#
-- source: t/varbinary.test:272
SELECT CAST(b AS unsigned) | CAST(c AS unsigned) FROM t1 LIMIT 1;
--#
-- source: t/varbinary.test:278
PREPARE ps FROM 'SELECT (~?)';
--#
-- source: t/varbinary.test:279
SET @a:=0;
--#
-- source: t/varbinary.test:280
EXECUTE ps USING @a;
--#
-- source: t/varbinary.test:281
SET @a:='abcd';
--#
-- source: t/varbinary.test:283
SET @a:=_binary 'abcd';
--#
-- source: t/varbinary.test:285
SET @a:=34;
--#
-- source: t/varbinary.test:288
SELECT _binary '1' + 0;
--#
-- source: t/varbinary.test:291
SELECT 1.0 * (x'312E35' | x'312E35');
--#
-- source: t/varbinary.test:294
SELECT CONCAT("", (0x39 | NULL));
--#
-- source: t/varbinary.test:295
SELECT ~(CONCAT ("", NULL));
--#
-- source: t/varbinary.test:300
SELECT DATEDIFF((_binary '2012-05-19 09:06:07' | _binary '2012-05-19 09:06:07'), '2012-05-21 09:06:07');
--#
-- source: t/varbinary.test:301
SELECT DATEDIFF(20120519090607 | 20120519090607, '2012-05-21 09:06:07');
--#
-- source: t/varbinary.test:302
SELECT DATEDIFF(20120519090607, '2012-05-21 09:06:07');
--#
-- source: t/varbinary.test:303
SELECT SUBTIME((_binary '2012-05-19 09:06:07' | _binary '2012-05-19 09:06:07'),'1 1:1:1.000002');
--#
-- source: t/varbinary.test:304
SELECT SUBTIME(20120519090607 | 20120519090607 ,'1 1:1:1.000002');
--#
-- source: t/varbinary.test:305
SELECT SUBTIME(20120519090607 ,'1 1:1:1.000002');
--#
-- source: t/varbinary.test:310
SELECT DATEDIFF((_binary '12012-05-19 09:06:07' | _binary '12012-05-19 09:06:07'), '2012-05-21 09:06:07');
--#
-- source: t/varbinary.test:311
SELECT DATEDIFF(120120519090607 | 120120519090607, '2012-05-21 09:06:07');
--#
-- source: t/varbinary.test:312
SELECT DATEDIFF(120120519090607, '12012-05-21 09:06:07');
--#
-- source: t/varbinary.test:313
SELECT SUBTIME((_binary '12007-12-31 23:59:59.999999' | _binary '12007-12-31 23:59:59.999999'),'1 1:1:1.000002');
--#
-- source: t/varbinary.test:314
SELECT SUBTIME(120120519090607 | 120120519090607 ,'1 1:1:1.000002');
--#
-- source: t/varbinary.test:315
SELECT SUBTIME(120120519090607 ,'1 1:1:1.000002');
--#
-- source: t/varbinary.test:317
CREATE TABLE t1(gid INT, a VARBINARY(20), b BIGINT);
--#
-- source: t/varbinary.test:318
INSERT INTO t1 VALUES(1, _binary '2012-05-19 09:06:07', 20120519090607),
(1, _binary '2012-05-19 09:06:07', 20120519090607),
(2, _binary '12012-05-19 09:06:07', 120120519090607),
(2, _binary '12012-05-19 09:06:07', 120120519090607);
--#
-- source: t/varbinary.test:323
SELECT DATEDIFF(BIT_OR(a), '2012-05-21 09:06:07') FROM t1 GROUP BY gid;
--#
-- source: t/varbinary.test:324
SELECT DATEDIFF(BIT_OR(b), '2012-05-21 09:06:07') FROM t1 GROUP BY gid;
--#
-- source: t/varbinary.test:326
SELECT DATEDIFF(BIT_OR(a), '2012-05-21 09:06:07') FROM t1 WHERE gid = 1;
--#
-- source: t/varbinary.test:327
SELECT DATEDIFF(BIT_OR(b), '2012-05-21 09:06:07') FROM t1 WHERE gid = 1;
--#
-- source: t/varbinary.test:329
SELECT DATEDIFF(BIT_OR(a), '2012-05-21 09:06:07') FROM t1 WHERE gid = 2;
--#
-- source: t/varbinary.test:330
SELECT DATEDIFF(BIT_OR(b), '2012-05-21 09:06:07') FROM t1 WHERE gid = 2;
--#
-- source: t/varbinary.test:332
SELECT SUBTIME(BIT_OR(a), '1 1:1:1.000002') FROM t1 GROUP BY gid;
--#
-- source: t/varbinary.test:333
SELECT SUBTIME(BIT_OR(b), '1 1:1:1.000002') FROM t1 GROUP BY gid;
--#
-- source: t/varbinary.test:335
SELECT SUBTIME(BIT_OR(a), '1 1:1:1.000002') FROM t1 WHERE gid = 1;
--#
-- source: t/varbinary.test:336
SELECT SUBTIME(BIT_OR(b), '1 1:1:1.000002') FROM t1 WHERE gid = 1;
--#
-- source: t/varbinary.test:338
SELECT SUBTIME(BIT_OR(a), '1 1:1:1.000002') FROM t1 WHERE gid = 2;
--#
-- source: t/varbinary.test:339
SELECT SUBTIME(BIT_OR(b), '1 1:1:1.000002') FROM t1 WHERE gid = 2;
--#
-- source: t/varbinary.test:346
CREATE TABLE t1(vb varbinary(10), i INT, d DECIMAL(5,2), f FLOAT(5,2), dd DOUBLE(5,2), gid INT);
--#
-- source: t/varbinary.test:348
INSERT INTO t1 VALUES (_binary "-98765.23", 98765, 0.0, 0.0, 0.0, 1);
--#
-- source: t/varbinary.test:349
INSERT INTO t1 VALUES (_binary "-98765.23", 98765, 1.0, 1.0, 1.0, 2);
--#
-- source: t/varbinary.test:351
SELECT
d + (vb | vb) , f + (vb | vb), dd + (vb | vb), CAST((vb | vb) AS DECIMAL(10,2)),
d + (i | i) , f + (i | i), dd + (i | i), CAST((i | i) AS DECIMAL(10,2))
FROM t1
WHERE gid = 1;
--#
-- source: t/varbinary.test:357
SELECT
d * (vb | vb) , f * (vb | vb), dd * (vb | vb),
(vb | vb) / d , (vb | vb) / f, (vb | vb) / dd,
d * (i | i) , f * (i | i), dd * (i | i),
(i | i) / d , (i | i) / f, (i | i) / dd
FROM t1 WHERE gid = 2;
--#
-- source: t/varbinary.test:365
SELECT
d + BIT_OR(vb), f + BIT_OR(vb), dd + BIT_OR(vb), CAST(BIT_OR(vb) AS DECIMAL(10,2)),
d + BIT_OR(i), f + BIT_OR(i), dd + BIT_OR(i), CAST(BIT_OR(i) AS DECIMAL(10,2))
FROM t1
WHERE gid= 1;
--#
-- source: t/varbinary.test:371
SELECT
d * BIT_OR(vb), f * BIT_OR(vb), dd * BIT_OR(vb), BIT_OR(vb) / d,
CAST(BIT_OR(vb) AS DECIMAL(10,2)), BIT_OR(vb) / f, BIT_OR(vb) / dd,
d * BIT_OR(i), f * BIT_OR(i), dd * BIT_OR(i), BIT_OR(i) / d,
CAST(BIT_OR(i) AS DECIMAL(10,2)), BIT_OR(i) / f, BIT_OR(i) / dd
FROM t1
WHERE gid= 2;
--#
-- source: t/varbinary.test:379
SELECT
d + BIT_OR(vb), f + BIT_OR(vb), dd + BIT_OR(vb),
d + BIT_OR(i), f + BIT_OR(i), dd + BIT_OR(i)
FROM t1
WHERE gid= 1
GROUP BY gid;
--#
-- source: t/varbinary.test:386
SELECT
d * BIT_OR(vb), f * BIT_OR(vb), dd * BIT_OR(vb),  BIT_OR(vb) / d,
BIT_OR(vb) / f, BIT_OR(vb) / dd,
d * BIT_OR(i), f * BIT_OR(i), dd * BIT_OR(i),  BIT_OR(i) / d,
BIT_OR(i) / f, BIT_OR(i) / dd
FROM t1
WHERE gid= 2
GROUP BY gid;
--#
-- source: t/variables-big.test:36
SET @def_var= @@session.transaction_prealloc_size;
--#
-- source: t/variables-big.test:39
SET SESSION transaction_prealloc_size=1024*1024*1024*1;
--#
-- source: t/variables-big.test:43
SET SESSION transaction_prealloc_size=1024*1024*1024*2;
--#
-- source: t/variables-big.test:47
SET SESSION transaction_prealloc_size=1024*1024*1024*3;
--#
-- source: t/variables-big.test:51
SET SESSION transaction_prealloc_size=1024*1024*1024*4;
--#
-- source: t/variables-big.test:55
SET SESSION transaction_prealloc_size=1024*1024*1024*5;
--#
-- source: t/variables-big.test:61
SET @@session.transaction_prealloc_size= @def_var;
--#
-- source: t/variables-win.test:10
SELECT
  LOCATE('/', @@basedir) <> 0 AS have_slashes,
  LOCATE('\\', @@basedir) <> 0 AS have_backslashes;
--#
-- source: t/variables.test:18
set @my_log_error_verbosity       =@@global.log_error_verbosity;
--#
-- source: t/variables.test:19
set @my_connect_timeout           =@@global.connect_timeout;
--#
-- source: t/variables.test:20
set @my_delayed_insert_timeout    =@@global.delayed_insert_timeout;
--#
-- source: t/variables.test:21
set @my_delayed_queue_size        =@@global.delayed_queue_size;
--#
-- source: t/variables.test:22
set @my_flush                     =@@global.flush;
--#
-- source: t/variables.test:23
set @my_flush_time                =@@global.flush_time;
--#
-- source: t/variables.test:24
set @my_key_buffer_size           =@@global.key_buffer_size;
--#
-- source: t/variables.test:25
set @my_max_binlog_cache_size     =@@global.max_binlog_cache_size;
--#
-- source: t/variables.test:26
set @my_binlog_cache_size         =@@global.binlog_cache_size;
--#
-- source: t/variables.test:27
set @my_max_binlog_size           =@@global.max_binlog_size;
--#
-- source: t/variables.test:28
set @my_max_connect_errors        =@@global.max_connect_errors;
--#
-- source: t/variables.test:29
set @my_max_connections           =@@global.max_connections;
--#
-- source: t/variables.test:30
set @my_max_delayed_threads       =@@global.max_delayed_threads;
--#
-- source: t/variables.test:31
set @my_max_heap_table_size       =@@global.max_heap_table_size;
--#
-- source: t/variables.test:32
set @my_max_insert_delayed_threads=@@global.max_insert_delayed_threads;
--#
-- source: t/variables.test:33
set @my_max_join_size             =@@global.max_join_size;
--#
-- source: t/variables.test:34
set @my_myisam_data_pointer_size  =@@global.myisam_data_pointer_size;
--#
-- source: t/variables.test:35
set @my_myisam_max_sort_file_size =@@global.myisam_max_sort_file_size;
--#
-- source: t/variables.test:36
set @my_net_buffer_length         =@@global.net_buffer_length;
--#
-- source: t/variables.test:37
set @my_net_write_timeout         =@@global.net_write_timeout;
--#
-- source: t/variables.test:38
set @my_net_read_timeout          =@@global.net_read_timeout;
--#
-- source: t/variables.test:39
set @my_server_id                 =@@global.server_id;
--#
-- source: t/variables.test:40
set @my_slow_launch_time          =@@global.slow_launch_time;
--#
-- source: t/variables.test:41
set @my_storage_engine            =@@global.default_storage_engine;
--#
-- source: t/variables.test:42
set @my_max_allowed_packet        =@@global.max_allowed_packet;
--#
-- source: t/variables.test:43
set @my_join_buffer_size          =@@global.join_buffer_size;
--#
-- source: t/variables.test:47
set @TEST=2;
--#
-- source: t/variables.test:56
set @select=2,@t5=1.23456;
--#
-- source: t/variables.test:58
set @test_int=10,@test_double=1e-10,@test_string="abcdeghi",@test_string2="abcdefghij",@select=NULL;
--#
-- source: t/variables.test:62
set @test_int="hello",@test_double="hello",@test_string="hello",@test_string2="hello";
--#
-- source: t/variables.test:63
select @test_int,@test_double,@test_string,@test_string2;
--#
-- source: t/variables.test:64
set @test_int="hellohello",@test_double="hellohello",@test_string="hellohello",@test_string2="hellohello";
--#
-- source: t/variables.test:66
set @test_int=null,@test_double=null,@test_string=null,@test_string2=null;
--#
-- source: t/variables.test:68
select @t1:=(@t2:=1)+@t3:=4,@t1,@t2,@t3;
--#
-- source: t/variables.test:69
explain select @t1:=(@t2:=1)+@t3:=4,@t1,@t2,@t3;
--#
-- source: t/variables.test:70
select @t5;
--#
-- source: t/variables.test:76
CREATE TABLE t1 (c_id INT(4) NOT NULL, c_name CHAR(20), c_country CHAR(3), PRIMARY KEY(c_id));
--#
-- source: t/variables.test:77
INSERT INTO t1 VALUES (1,'Bozo','USA'),(2,'Ronald','USA'),(3,'Kinko','IRE'),(4,'Mr. Floppy','GB');
--#
-- source: t/variables.test:78
SELECT @min_cid:=min(c_id), @max_cid:=max(c_id) from t1;
--#
-- source: t/variables.test:79
SELECT * FROM t1 WHERE c_id=@min_cid OR c_id=@max_cid;
--#
-- source: t/variables.test:80
SELECT * FROM t1 WHERE c_id=@min_cid OR c_id=@max_cid OR c_id=666;
--#
-- source: t/variables.test:82
select * from t1 where c_id=@min_cid OR c_id=@max_cid;
--#
-- source: t/variables.test:93
show variables like 'max_join_size';
--#
-- source: t/variables.test:101
select * from performance_schema.session_variables where variable_name like 'max_join_size';
--#
-- source: t/variables.test:104
show global variables like 'max_join_size';
--#
-- source: t/variables.test:107
select * from performance_schema.global_variables where variable_name like 'max_join_size';
--#
-- source: t/variables.test:114
set max_join_size=DEFAULT;
--#
-- source: t/variables.test:128
set @@max_join_size=1000, @@global.max_join_size=2000;
--#
-- source: t/variables.test:129
select @@local.max_join_size, @@global.max_join_size;
--#
-- source: t/variables.test:130
select @@identity,  length(@@version)>0;
--#
-- source: t/variables.test:131
select @@VERSION=version();
--#
-- source: t/variables.test:132
select last_insert_id(345);
--#
-- source: t/variables.test:133
explain select last_insert_id(345);
--#
-- source: t/variables.test:134
select @@IDENTITY,last_insert_id(), @@identity;
--#
-- source: t/variables.test:135
explain select @@IDENTITY,last_insert_id(), @@identity;
--#
-- source: t/variables.test:137
set big_tables=OFF, big_tables=ON, big_tables=0, big_tables=1, big_tables="OFF", big_tables="ON";
--#
-- source: t/variables.test:140
show variables like 'concurrent_insert';
--#
-- source: t/variables.test:142
select * from performance_schema.session_variables where variable_name like 'concurrent_insert';
--#
-- source: t/variables.test:155
select @@concurrent_insert;
--#
-- source: t/variables.test:157
set default_storage_engine=MYISAM, default_storage_engine="HEAP", global default_storage_engine="MERGE";
--#
-- source: t/variables.test:158
show local variables like 'default_storage_engine';
--#
-- source: t/variables.test:160
select * from performance_schema.session_variables where variable_name like 'default_storage_engine';
--#
-- source: t/variables.test:162
show global variables like 'default_storage_engine';
--#
-- source: t/variables.test:164
select * from performance_schema.global_variables where variable_name like 'default_storage_engine';
--#
-- source: t/variables.test:168
show global variables like 'myisam_max_sort_file_size';
--#
-- source: t/variables.test:170
select * from performance_schema.global_variables where variable_name like 'myisam_max_sort_file_size';
--#
-- source: t/variables.test:183
show global variables like 'net_%';
--#
-- source: t/variables.test:185
select * from performance_schema.global_variables where variable_name like 'net_%' order by 1;
--#
-- source: t/variables.test:187
show session variables like 'net_%';
--#
-- source: t/variables.test:189
select * from performance_schema.session_variables where variable_name like 'net_%' order by 1;
--#
-- source: t/variables.test:197
show global variables like 'net_buffer_length';
--#
-- source: t/variables.test:199
select * from performance_schema.global_variables where variable_name like 'net_buffer_length';
--#
-- source: t/variables.test:208
set character set cp1251_koi8;
--#
-- source: t/variables.test:209
show variables like "character_set_client";
--#
-- source: t/variables.test:211
select * from performance_schema.session_variables where variable_name like 'character_set_client';
--#
-- source: t/variables.test:213
select @@timestamp>0;
--#
-- source: t/variables.test:216
select ROUND(RAND(),5);
--#
-- source: t/variables.test:226
SHOW VARIABLES WHERE variable_name IN ('range_alloc_block_size',
'query_alloc_block_size', 'query_prealloc_size',
'transaction_alloc_block_size', 'transaction_prealloc_size');
--#
-- source: t/variables.test:233
SELECT * FROM performance_schema.session_variables
WHERE variable_name IN ('range_alloc_block_size',
'query_alloc_block_size', 'query_prealloc_size',
'transaction_alloc_block_size', 'transaction_prealloc_size') ORDER BY 1;
--#
-- source: t/variables.test:239
set @@range_alloc_block_size=1024*15+1024;
--#
-- source: t/variables.test:240
set @@query_alloc_block_size=1024*15+1024*2;
--#
-- source: t/variables.test:241
set @@query_prealloc_size=1024*18-1024;
--#
-- source: t/variables.test:242
set @@transaction_alloc_block_size=1024*21-1024*1;
--#
-- source: t/variables.test:243
set @@transaction_prealloc_size=1024*21-2048;
--#
-- source: t/variables.test:245
select @@query_alloc_block_size;
--#
-- source: t/variables.test:260
set @@range_alloc_block_size=1024*16+1023;
--#
-- source: t/variables.test:261
set @@query_alloc_block_size=1024*17+2;
--#
-- source: t/variables.test:262
set @@query_prealloc_size=1024*18-1023;
--#
-- source: t/variables.test:263
set @@transaction_alloc_block_size=1024*20-1;
--#
-- source: t/variables.test:264
set @@transaction_prealloc_size=1024*21-1;
--#
-- source: t/variables.test:279
set @@range_alloc_block_size=default;
--#
-- source: t/variables.test:280
set @@query_alloc_block_size=default, @@query_prealloc_size=default;
--#
-- source: t/variables.test:281
set transaction_alloc_block_size=default, @@transaction_prealloc_size=default;
--#
-- source: t/variables.test:293
SELECT @@version LIKE 'non-existent';
--#
-- source: t/variables.test:294
SELECT @@version_compile_os LIKE 'non-existent';
--#
-- source: t/variables.test:299
set big_tables=OFFF;
--#
-- source: t/variables.test:301
set big_tables="OFFF";
--#
-- source: t/variables.test:303
set unknown_variable=1;
--#
-- source: t/variables.test:305
set max_join_size="hello";
--#
-- source: t/variables.test:307
set default_storage_engine=UNKNOWN_TABLE_TYPE;
--#
-- source: t/variables.test:309
set default_storage_engine=MERGE, big_tables=2;
--#
-- source: t/variables.test:312
set character_set_client=UNKNOWN_CHARACTER_SET;
--#
-- source: t/variables.test:314
set collation_connection=UNKNOWN_COLLATION;
--#
-- source: t/variables.test:316
set character_set_client=NULL;
--#
-- source: t/variables.test:318
set collation_connection=NULL;
--#
-- source: t/variables.test:320
select @@global.timestamp;
--#
-- source: t/variables.test:322
set @@version='';
--#
-- source: t/variables.test:324
set @@concurrent_insert=1;
--#
-- source: t/variables.test:326
set myisam_max_sort_file_size=100;
--#
-- source: t/variables.test:328
set @@SQL_WARNINGS=NULL;
--#
-- source: t/variables.test:332
set autocommit=1;
--#
-- source: t/variables.test:334
select @@autocommit, @@big_tables;
--#
-- source: t/variables.test:336
set bulk_insert_buffer_size=100;
--#
-- source: t/variables.test:341
select @@delay_key_write;
--#
-- source: t/variables.test:353
set insert_id=1;
--#
-- source: t/variables.test:354
set interactive_timeout=100;
--#
-- source: t/variables.test:355
set join_buffer_size=100;
--#
-- source: t/variables.test:356
set last_insert_id=1;
--#
-- source: t/variables.test:358
set long_query_time=0.000001;
--#
-- source: t/variables.test:359
select @@long_query_time;
--#
-- source: t/variables.test:360
set long_query_time=100.000001;
--#
-- source: t/variables.test:362
set low_priority_updates=1;
--#
-- source: t/variables.test:369
set max_heap_table_size=100;
--#
-- source: t/variables.test:371
set max_sort_length=100;
--#
-- source: t/variables.test:373
select @@max_user_connections;
--#
-- source: t/variables.test:375
set myisam_sort_buffer_size=100;
--#
-- source: t/variables.test:377
set net_read_timeout=100;
--#
-- source: t/variables.test:378
set net_write_timeout=100;
--#
-- source: t/variables.test:379
set read_buffer_size=100;
--#
-- source: t/variables.test:380
set read_rnd_buffer_size=100;
--#
-- source: t/variables.test:383
set sort_buffer_size=100;
--#
-- source: t/variables.test:384
set @@max_sp_recursion_depth=10;
--#
-- source: t/variables.test:385
select @@max_sp_recursion_depth;
--#
-- source: t/variables.test:386
set @@max_sp_recursion_depth=0;
--#
-- source: t/variables.test:388
set sql_auto_is_null=1;
--#
-- source: t/variables.test:389
select @@sql_auto_is_null;
--#
-- source: t/variables.test:390
set @@sql_auto_is_null=0;
--#
-- source: t/variables.test:392
set sql_big_selects=1;
--#
-- source: t/variables.test:393
set sql_buffer_result=1;
--#
-- source: t/variables.test:394
set sql_log_bin=1;
--#
-- source: t/variables.test:395
set sql_log_off=1;
--#
-- source: t/variables.test:401
set sql_warnings=1;
--#
-- source: t/variables.test:404
set timestamp=1, timestamp=default;
--#
-- source: t/variables.test:405
set tmp_table_size=100;
--#
-- source: t/variables.test:406
set transaction_isolation="READ-COMMITTED";
--#
-- source: t/variables.test:407
set wait_timeout=100;
--#
-- source: t/variables.test:409
set sort_buffer_size=default;
--#
-- source: t/variables.test:416
select @@session.insert_id;
--#
-- source: t/variables.test:417
set @save_insert_id=@@session.insert_id;
--#
-- source: t/variables.test:418
set session insert_id=20;
--#
-- source: t/variables.test:421
set session last_insert_id=100;
--#
-- source: t/variables.test:423
select @@session.last_insert_id;
--#
-- source: t/variables.test:426
set @@session.insert_id=@save_insert_id;
--#
-- source: t/variables.test:433
create table t1 (a int not null auto_increment, primary key(a));
--#
-- source: t/variables.test:434
create table t2 (a int not null auto_increment, primary key(a));
--#
-- source: t/variables.test:435
insert into t1 values(null),(null),(null);
--#
-- source: t/variables.test:436
insert into t2 values(null),(null),(null);
--#
-- source: t/variables.test:439
select * from t1 where a=2;
--#
-- source: t/variables.test:440
select * from t2 where a=3;
--#
-- source: t/variables.test:441
check table t1,t2;
--#
-- source: t/variables.test:442
select max(a) +1, max(a) +2 into @xx,@yy from t1;
--#
-- source: t/variables.test:450
select @@xxxxxxxxxx;
--#
-- source: t/variables.test:454
select @@session.key_buffer_size;
--#
-- source: t/variables.test:457
set ft_boolean_syntax = @@init_connect;
--#
-- source: t/variables.test:461
set init_connect = NULL;
--#
-- source: t/variables.test:484
select @@global.max_user_connections,@@local.max_join_size;
--#
-- source: t/variables.test:485
set @svc=@@global.max_user_connections, @svj=@@local.max_join_size;
--#
-- source: t/variables.test:494
set @a=@b, @b=@a;
--#
-- source: t/variables.test:500
SET max_join_size = @my_max_join_size;
--#
-- source: t/variables.test:521
create table t1 (
  c1 tinyint,
  c2 smallint,
  c3 mediumint,
  c4 int,
  c5 bigint);
--#
-- source: t/variables.test:531
set @arg00= 8, @arg01= 8.8, @arg02= 'a string', @arg03= 0.2e0;
--#
-- source: t/variables.test:532
create table t1 as select @arg00 as c1, @arg01 as c2, @arg02 as c3, @arg03 as c4;
--#
-- source: t/variables.test:546
SHOW VARIABLES LIKE 'MYISAM_DATA_POINTER_SIZE';
--#
-- source: t/variables.test:548
SELECT * FROM performance_schema.session_variables WHERE VARIABLE_NAME LIKE 'MYISAM_DATA_POINTER_SIZE';
--#
-- source: t/variables.test:556
SHOW VARIABLES LIKE 'table_open_cache';
--#
-- source: t/variables.test:558
SELECT * FROM performance_schema.session_variables WHERE VARIABLE_NAME LIKE 'table_open_cache';
--#
-- source: t/variables.test:566
set character_set_results=NULL;
--#
-- source: t/variables.test:567
select ifnull(@@character_set_results,"really null");
--#
-- source: t/variables.test:578
set @@lc_time_names='ru_ru';
--#
-- source: t/variables.test:579
select @@lc_time_names;
--#
-- source: t/variables.test:581
set @lc='JA_JP';
--#
-- source: t/variables.test:582
set @@lc_time_names=@lc;
--#
-- source: t/variables.test:585
set lc_time_names=concat('de','_','DE');
--#
-- source: t/variables.test:588
set lc_time_names=concat('de','+','DE');
--#
-- source: t/variables.test:591
set @@lc_time_names=1+2;
--#
-- source: t/variables.test:594
set @@lc_time_names=1/0;
--#
-- source: t/variables.test:599
set lc_time_names=NULL;
--#
-- source: t/variables.test:601
set lc_time_names=-1;
--#
-- source: t/variables.test:604
set lc_time_names=110;
--#
-- source: t/variables.test:608
set lc_time_names=111;
--#
-- source: t/variables.test:611
set lc_time_names=0;
--#
-- source: t/variables.test:617
select @@global.lc_time_names, @@lc_time_names;
--#
-- source: t/variables.test:624
set @@lc_time_names=ru_RU;
--#
-- source: t/variables.test:630
set lc_time_names=default;
--#
-- source: t/variables.test:634
set @@lc_time_names=default;
--#
-- source: t/variables.test:641
set @test = @@query_prealloc_size;
--#
-- source: t/variables.test:642
set @@query_prealloc_size = @test;
--#
-- source: t/variables.test:643
select @@query_prealloc_size = @test;
--#
-- source: t/variables.test:659
select a into @x from t1;
--#
-- source: t/variables.test:668
set @@warning_count=1;
--#
-- source: t/variables.test:677
set @@max_heap_table_size= 4294967296;
--#
-- source: t/variables.test:678
select @@max_heap_table_size > 0;
--#
-- source: t/variables.test:688
select @@character_set_system;
--#
-- source: t/variables.test:697
set character_set_filesystem=latin1;
--#
-- source: t/variables.test:703
set character_set_filesystem=default;
--#
-- source: t/variables.test:706
select @@global.character_set_filesystem;
--#
-- source: t/variables.test:711
set @old_sql_big_selects = @@sql_big_selects;
--#
-- source: t/variables.test:712
set @@sql_big_selects = 1;
--#
-- source: t/variables.test:713
show variables like 'sql_big_selects';
--#
-- source: t/variables.test:715
select * from performance_schema.session_variables where variable_name like 'sql_big_selects';
--#
-- source: t/variables.test:717
set @@sql_big_selects = @old_sql_big_selects;
--#
-- source: t/variables.test:723
set @@sql_notes = 0, @@sql_warnings = 0;
--#
-- source: t/variables.test:724
show variables like 'sql_notes';
--#
-- source: t/variables.test:726
select * from performance_schema.session_variables where variable_name like 'sql_notes';
--#
-- source: t/variables.test:728
show variables like 'sql_warnings';
--#
-- source: t/variables.test:730
select * from performance_schema.session_variables where variable_name like 'sql_warnings';
--#
-- source: t/variables.test:732
set @@sql_notes = 1, @@sql_warnings = 1;
--#
-- source: t/variables.test:747
select @@system_time_zone;
--#
-- source: t/variables.test:754
select @@version, @@version_comment, @@version_compile_machine,
       @@version_compile_os;
--#
-- source: t/variables.test:763
select @@basedir, @@datadir, @@tmpdir;
--#
-- source: t/variables.test:765
show variables like 'basedir';
--#
-- source: t/variables.test:768
select * from performance_schema.session_variables where variable_name like 'basedir';
--#
-- source: t/variables.test:771
show variables like 'datadir';
--#
-- source: t/variables.test:774
select * from performance_schema.session_variables where variable_name like 'datadir';
--#
-- source: t/variables.test:777
show variables like 'tmpdir';
--#
-- source: t/variables.test:780
select * from performance_schema.session_variables where variable_name like 'tmpdir';
--#
-- source: t/variables.test:788
select @@ssl_ca, @@ssl_capath, @@ssl_cert, @@ssl_cipher, @@ssl_key;
--#
-- source: t/variables.test:790
show variables like 'ssl%';
--#
-- source: t/variables.test:793
select * from performance_schema.session_variables where variable_name like 'ssl%' order by 1;
--#
-- source: t/variables.test:800
select @@log_queries_not_using_indexes;
--#
-- source: t/variables.test:801
show variables like 'log_queries_not_using_indexes';
--#
-- source: t/variables.test:803
select * from performance_schema.session_variables where variable_name like 'log_queries_not_using_indexes';
--#
-- source: t/variables.test:810
select @@"";
--#
-- source: t/variables.test:812
select @@&;
--#
-- source: t/variables.test:814
select @@@;
--#
-- source: t/variables.test:821
select @@hostname;
--#
-- source: t/variables.test:823
set @@hostname= "anothername";
--#
-- source: t/variables.test:825
show variables like 'hostname';
--#
-- source: t/variables.test:832
SET @@myisam_mmap_size= 500M;
--#
-- source: t/variables.test:840
SET TIMESTAMP=2*1024*1024*1024;
--#
-- source: t/variables.test:843
SELECT UTC_DATE();
--#
-- source: t/variables.test:856
set join_buffer_size=1;
--#
-- source: t/variables.test:858
set @save_join_buffer_size=@@join_buffer_size;
--#
-- source: t/variables.test:860
set join_buffer_size=@save_join_buffer_size;
--#
-- source: t/variables.test:902
show global variables where Variable_name='table_definition_cache';
--#
-- source: t/variables.test:927
SHOW VARIABLES like 'ft_max_word_len';
--#
-- source: t/variables.test:929
SELECT @@session.ft_max_word_len;
--#
-- source: t/variables.test:930
SELECT @@global.ft_max_word_len;
--#
-- source: t/variables.test:932
SET @@session.ft_max_word_len= 7;
--#
-- source: t/variables.test:937
SHOW VARIABLES like 'ft_min_word_len';
--#
-- source: t/variables.test:939
SELECT @@session.ft_min_word_len;
--#
-- source: t/variables.test:940
SELECT @@global.ft_min_word_len;
--#
-- source: t/variables.test:942
SET @@session.ft_min_word_len= 7;
--#
-- source: t/variables.test:947
SHOW VARIABLES like 'ft_query_expansion_limit';
--#
-- source: t/variables.test:949
SELECT @@session.ft_query_expansion_limit;
--#
-- source: t/variables.test:952
SET @@session.ft_query_expansion_limit= 7;
--#
-- source: t/variables.test:957
SHOW VARIABLES like 'ft_stopword_file';
--#
-- source: t/variables.test:959
SELECT @@session.ft_stopword_file;
--#
-- source: t/variables.test:960
SELECT @@global.ft_stopword_file;
--#
-- source: t/variables.test:962
SET @@session.ft_stopword_file= 'x';
--#
-- source: t/variables.test:969
SHOW VARIABLES like 'back_log';
--#
-- source: t/variables.test:971
SELECT @@session.back_log;
--#
-- source: t/variables.test:974
SET @@session.back_log= 7;
--#
-- source: t/variables.test:980
SHOW VARIABLES like 'large_files_support';
--#
-- source: t/variables.test:982
SELECT @@session.large_files_support;
--#
-- source: t/variables.test:984
SELECT @@global.large_files_support;
--#
-- source: t/variables.test:986
SET @@session.large_files_support= true;
--#
-- source: t/variables.test:994
SELECT @@session.character_sets_dir;
--#
-- source: t/variables.test:996
SELECT @@global.character_sets_dir;
--#
-- source: t/variables.test:998
SET @@session.character_sets_dir= 'x';
--#
-- source: t/variables.test:1004
SHOW VARIABLES like 'init_file';
--#
-- source: t/variables.test:1006
SELECT @@session.init_file;
--#
-- source: t/variables.test:1008
SELECT @@global.init_file;
--#
-- source: t/variables.test:1010
SET @@session.init_file= 'x';
--#
-- source: t/variables.test:1016
SHOW VARIABLES like 'lc_messages_dir';
--#
-- source: t/variables.test:1018
SELECT @@session.lc_messages_dir;
--#
-- source: t/variables.test:1020
SELECT @@global.lc_messages_dir;
--#
-- source: t/variables.test:1022
SET @@session.lc_messages_dir= 'x';
--#
-- source: t/variables.test:1028
SHOW VARIABLES like 'large_page_size';
--#
-- source: t/variables.test:1030
SELECT @@session.large_page_size;
--#
-- source: t/variables.test:1032
SELECT @@global.large_page_size;
--#
-- source: t/variables.test:1034
SET @@session.large_page_size= 7;
--#
-- source: t/variables.test:1040
SHOW VARIABLES like 'large_pages';
--#
-- source: t/variables.test:1042
SELECT @@session.large_pages;
--#
-- source: t/variables.test:1044
SELECT @@global.large_pages;
--#
-- source: t/variables.test:1046
SET @@session.large_pages= true;
--#
-- source: t/variables.test:1052
SHOW VARIABLES like 'log_bin';
--#
-- source: t/variables.test:1054
SELECT @@session.log_bin;
--#
-- source: t/variables.test:1056
SELECT @@global.log_bin;
--#
-- source: t/variables.test:1058
SET @@session.log_bin= true;
--#
-- source: t/variables.test:1064
SHOW VARIABLES like 'log_error';
--#
-- source: t/variables.test:1066
SELECT @@session.log_error;
--#
-- source: t/variables.test:1068
SELECT @@global.log_error;
--#
-- source: t/variables.test:1070
SET @@session.log_error= 'x';
--#
-- source: t/variables.test:1076
SHOW VARIABLES like 'lower_case_file_system';
--#
-- source: t/variables.test:1078
SELECT @@session.lower_case_file_system;
--#
-- source: t/variables.test:1080
SELECT @@global.lower_case_file_system;
--#
-- source: t/variables.test:1082
SET @@session.lower_case_file_system= true;
--#
-- source: t/variables.test:1088
SHOW VARIABLES like 'lower_case_table_names';
--#
-- source: t/variables.test:1090
SELECT @@session.lower_case_table_names;
--#
-- source: t/variables.test:1092
SELECT @@global.lower_case_table_names;
--#
-- source: t/variables.test:1094
SET @@session.lower_case_table_names= 7;
--#
-- source: t/variables.test:1099
SHOW VARIABLES like 'myisam_recover_options';
--#
-- source: t/variables.test:1101
SELECT @@session.myisam_recover_options;
--#
-- source: t/variables.test:1104
SET @@session.myisam_recover_options= 'x';
--#
-- source: t/variables.test:1110
SHOW VARIABLES like 'open_files_limit';
--#
-- source: t/variables.test:1112
SELECT @@session.open_files_limit;
--#
-- source: t/variables.test:1114
SELECT @@global.open_files_limit;
--#
-- source: t/variables.test:1116
SET @@session.open_files_limit= 7;
--#
-- source: t/variables.test:1122
SHOW VARIABLES like 'pid_file';
--#
-- source: t/variables.test:1124
SELECT @@session.pid_file;
--#
-- source: t/variables.test:1126
SELECT @@global.pid_file;
--#
-- source: t/variables.test:1128
SET @@session.pid_file= 'x';
--#
-- source: t/variables.test:1134
SHOW VARIABLES like 'plugin_dir';
--#
-- source: t/variables.test:1136
SELECT @@session.plugin_dir;
--#
-- source: t/variables.test:1138
SELECT @@global.plugin_dir;
--#
-- source: t/variables.test:1140
SET @@session.plugin_dir= 'x';
--#
-- source: t/variables.test:1146
SHOW VARIABLES like 'port';
--#
-- source: t/variables.test:1148
SELECT @@session.port;
--#
-- source: t/variables.test:1150
SELECT @@global.port;
--#
-- source: t/variables.test:1152
SET @@session.port= 7;
--#
-- source: t/variables.test:1157
SHOW VARIABLES like 'protocol_version';
--#
-- source: t/variables.test:1159
SELECT @@session.protocol_version;
--#
-- source: t/variables.test:1160
SELECT @@global.protocol_version;
--#
-- source: t/variables.test:1162
SET @@session.protocol_version= 7;
--#
-- source: t/variables.test:1167
SHOW VARIABLES like 'skip_external_locking';
--#
-- source: t/variables.test:1169
SELECT @@session.skip_external_locking;
--#
-- source: t/variables.test:1170
SELECT @@global.skip_external_locking;
--#
-- source: t/variables.test:1172
SET @@session.skip_external_locking= true;
--#
-- source: t/variables.test:1177
SHOW VARIABLES like 'skip_networking';
--#
-- source: t/variables.test:1179
SELECT @@session.skip_networking;
--#
-- source: t/variables.test:1180
SELECT @@global.skip_networking;
--#
-- source: t/variables.test:1182
SET @@session.skip_networking= true;
--#
-- source: t/variables.test:1187
SHOW VARIABLES like 'skip_show_database';
--#
-- source: t/variables.test:1189
SELECT @@session.skip_show_database;
--#
-- source: t/variables.test:1190
SELECT @@global.skip_show_database;
--#
-- source: t/variables.test:1192
SET @@session.skip_show_database= true;
--#
-- source: t/variables.test:1198
SHOW VARIABLES like 'thread_stack';
--#
-- source: t/variables.test:1200
SELECT @@session.thread_stack;
--#
-- source: t/variables.test:1202
SELECT @@global.thread_stack;
--#
-- source: t/variables.test:1204
SET @@session.thread_stack= 7;
--#
-- source: t/variables.test:1219
select @@default_storage_engine;
--#
-- source: t/variables.test:1226
SET @old_server_id = @@GLOBAL.server_id;
--#
-- source: t/variables.test:1228
SELECT @@GLOBAL.server_id;
--#
-- source: t/variables.test:1244
SELECT @@GLOBAL.INIT_FILE, @@GLOBAL.INIT_FILE IS NULL;
--#
-- source: t/variables.test:1248
SET @bug42778= @@sql_safe_updates;
--#
-- source: t/variables.test:1249
SET @@sql_safe_updates= 0;
--#
-- source: t/variables.test:1250
DELETE FROM t1 ORDER BY (@@GLOBAL.INIT_FILE) ASC LIMIT 10;
--#
-- source: t/variables.test:1251
SET @@sql_safe_updates= @bug42778;
--#
-- source: t/variables.test:1259
SET @old_max_binlog_cache_size = @@GLOBAL.max_binlog_cache_size;
--#
-- source: t/variables.test:1262
SELECT @@GLOBAL.max_binlog_cache_size;
--#
-- source: t/variables.test:1277
SET @kbs=@@global.key_buffer_size;
--#
-- source: t/variables.test:1278
SET @kcbs=@@global.key_cache_block_size;
--#
-- source: t/variables.test:1281
SET SQL_MODE=STRICT_ALL_TABLES;
--#
-- source: t/variables.test:1314
CREATE TABLE t1(f1 DECIMAL(1,1) UNSIGNED);
--#
-- source: t/variables.test:1315
INSERT INTO t1 VALUES (0.2),(0.1);
--#
-- source: t/variables.test:1316
SELECT 1 FROM t1 GROUP BY @a:= (SELECT ROUND(f1) FROM t1 WHERE @a=f1);
--#
-- source: t/variables.test:1319
CREATE TABLE t1 AS SELECT @a:= CAST(1 AS UNSIGNED) AS a;
--#
-- source: t/variables.test:1342
SET @sql_notes_saved = @@sql_notes;
--#
-- source: t/variables.test:1345
SET @@sql_notes = ON;
--#
-- source: t/variables.test:1346
SELECT @@sql_notes;
--#
-- source: t/variables.test:1350
SET @@sql_notes = OF;
--#
-- source: t/variables.test:1354
SET @@sql_notes = OFF;
--#
-- source: t/variables.test:1358
SET @@sql_notes = @sql_notes_saved;
--#
-- source: t/variables.test:1362
SET @delay_key_write_saved = @@delay_key_write;
--#
-- source: t/variables.test:1366
SELECT @@delay_key_write;
--#
-- source: t/variables.test:1391
SET @sql_safe_updates_saved = @@sql_safe_updates;
--#
-- source: t/variables.test:1394
SET @@sql_safe_updates = ON;
--#
-- source: t/variables.test:1395
SELECT @@sql_safe_updates;
--#
-- source: t/variables.test:1399
SET @@sql_safe_updates = OF;
--#
-- source: t/variables.test:1403
SET @@sql_safe_updates = OFF;
--#
-- source: t/variables.test:1407
SET @@sql_safe_updates = @sql_safe_updates_saved;
--#
-- source: t/variables.test:1411
SET @foreign_key_checks_saved = @@foreign_key_checks;
--#
-- source: t/variables.test:1414
SET @@foreign_key_checks = ON;
--#
-- source: t/variables.test:1415
SELECT @@foreign_key_checks;
--#
-- source: t/variables.test:1419
SET @@foreign_key_checks = OF;
--#
-- source: t/variables.test:1423
SET @@foreign_key_checks = OFF;
--#
-- source: t/variables.test:1427
SET @@foreign_key_checks = @foreign_key_checks_saved;
--#
-- source: t/variables.test:1431
SET @unique_checks_saved = @@unique_checks;
--#
-- source: t/variables.test:1434
SET @@unique_checks = ON;
--#
-- source: t/variables.test:1435
SELECT @@unique_checks;
--#
-- source: t/variables.test:1439
SET @@unique_checks = OF;
--#
-- source: t/variables.test:1443
SET @@unique_checks = OFF;
--#
-- source: t/variables.test:1447
SET @@unique_checks = @unique_checks_saved;
--#
-- source: t/variables.test:1451
SET @sql_buffer_result_saved = @@sql_buffer_result;
--#
-- source: t/variables.test:1454
SET @@sql_buffer_result = ON;
--#
-- source: t/variables.test:1455
SELECT @@sql_buffer_result;
--#
-- source: t/variables.test:1459
SET @@sql_buffer_result = OF;
--#
-- source: t/variables.test:1463
SET @@sql_buffer_result = OFF;
--#
-- source: t/variables.test:1467
SET @@sql_buffer_result = @sql_buffer_result_saved;
--#
-- source: t/variables.test:1471
SET @sql_quote_show_create_saved = @@sql_quote_show_create;
--#
-- source: t/variables.test:1474
SET @@sql_quote_show_create = ON;
--#
-- source: t/variables.test:1475
SELECT @@sql_quote_show_create;
--#
-- source: t/variables.test:1479
SET @@sql_quote_show_create = OF;
--#
-- source: t/variables.test:1483
SET @@sql_quote_show_create = OFF;
--#
-- source: t/variables.test:1487
SET @@sql_quote_show_create = @sql_quote_show_create_saved;
--#
-- source: t/variables.test:1499
drop function if exists t1_max;
--#
-- source: t/variables.test:1500
drop function if exists t1_min;
--#
-- source: t/variables.test:1504
insert into t1(a) values (0), (1);
--#
-- source: t/variables.test:1505
create function t1_max() returns int return (select max(a) from t1);
--#
-- source: t/variables.test:1506
create function t1_min() returns int return (select min(a) from t1);
--#
-- source: t/variables.test:1507
select t1_min();
--#
-- source: t/variables.test:1508
select t1_max();
--#
-- source: t/variables.test:1509
set @@session.autocommit=t1_min(), @@session.autocommit=t1_max(),
    @@session.autocommit=t1_min(), @@session.autocommit=t1_max(),
    @@session.autocommit=t1_min(), @@session.autocommit=t1_max();
--#
-- source: t/variables.test:1515
drop function t1_min;
--#
-- source: t/variables.test:1516
drop function t1_max;
--#
-- source: t/variables.test:1527
set session character_set_results = 2048;
--#
-- source: t/variables.test:1529
set session character_set_client=2048;
--#
-- source: t/variables.test:1531
set session character_set_connection=2048;
--#
-- source: t/variables.test:1533
set session character_set_server=2048;
--#
-- source: t/variables.test:1535
set session collation_server=2048;
--#
-- source: t/variables.test:1537
set session character_set_filesystem=2048;
--#
-- source: t/variables.test:1539
set session character_set_database=2048;
--#
-- source: t/variables.test:1541
set session collation_connection=2048;
--#
-- source: t/variables.test:1543
set session collation_database=2048;
--#
-- source: t/variables.test:1565
SET @@sql_mode= cast(pow(2,34) as unsigned);
--#
-- source: t/variables.test:1582
show variables like 'log_slow%';
--#
-- source: t/variables.test:1584
show global variables like 'log_slow_admin_statements';
--#
-- source: t/variables.test:1586
select * from performance_schema.global_variables where variable_name like 'log_slow_admin_statements';
--#
-- source: t/variables.test:1589
show global variables like 'log_slow_replica_statements';
--#
-- source: t/variables.test:1591
select * from performance_schema.global_variables where variable_name like 'log_slow_replica_statements';
--#
-- source: t/variables.test:1599
SHOW VARIABLES LIKE 'sql_mode';
--#
-- source: t/variables.test:1605
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* You need to use --log-bin to make --binlog-format work.");
--#
-- source: t/variables.test:1610
set @my_replica_net_timeout         =@@global.replica_net_timeout;
--#
-- source: t/variables.test:1622
show variables like 'replica_compressed_protocol';
--#
-- source: t/variables.test:1624
show variables like 'replica_load_tmpdir';
--#
-- source: t/variables.test:1627
show variables like 'replica_skip_errors';
--#
-- source: t/variables.test:1645
SHOW VARIABLES like 'log_replica_updates';
--#
-- source: t/variables.test:1647
SELECT @@session.log_replica_updates;
--#
-- source: t/variables.test:1650
SET @@session.log_replica_updates= true;
--#
-- source: t/variables.test:1656
SHOW VARIABLES like 'relay_log';
--#
-- source: t/variables.test:1658
SELECT @@session.relay_log;
--#
-- source: t/variables.test:1660
SELECT @@global.relay_log;
--#
-- source: t/variables.test:1662
SET @@session.relay_log= 'x';
--#
-- source: t/variables.test:1668
SHOW VARIABLES like 'relay_log_basename';
--#
-- source: t/variables.test:1670
SELECT @@session.relay_log_basename;
--#
-- source: t/variables.test:1672
SELECT @@global.relay_log_basename;
--#
-- source: t/variables.test:1674
SET @@session.relay_log_basename= 'x';
--#
-- source: t/variables.test:1680
SHOW VARIABLES like 'log_bin_basename';
--#
-- source: t/variables.test:1682
SELECT @@session.log_bin_basename;
--#
-- source: t/variables.test:1684
SELECT @@global.log_bin_basename;
--#
-- source: t/variables.test:1686
SET @@session.log_bin_basename= 'x';
--#
-- source: t/variables.test:1692
SHOW VARIABLES like 'relay_log_index';
--#
-- source: t/variables.test:1694
SELECT @@session.relay_log_index;
--#
-- source: t/variables.test:1696
SELECT @@global.relay_log_index;
--#
-- source: t/variables.test:1698
SET @@session.relay_log_index= 'x';
--#
-- source: t/variables.test:1704
SHOW VARIABLES like 'log_bin_index';
--#
-- source: t/variables.test:1706
SELECT @@session.log_bin_index;
--#
-- source: t/variables.test:1708
SELECT @@global.log_bin_index;
--#
-- source: t/variables.test:1710
SET @@session.log_bin_index= 'x';
--#
-- source: t/variables.test:1715
SHOW VARIABLES like 'relay_log_space_limit';
--#
-- source: t/variables.test:1717
SELECT @@session.relay_log_space_limit;
--#
-- source: t/variables.test:1718
SELECT @@global.relay_log_space_limit;
--#
-- source: t/variables.test:1720
SET @@session.relay_log_space_limit= 7;
--#
-- source: t/variables.test:1726
SHOW VARIABLES like 'replica_load_tmpdir';
--#
-- source: t/variables.test:1728
SELECT @@session.replica_load_tmpdir;
--#
-- source: t/variables.test:1730
SELECT @@global.replica_load_tmpdir;
--#
-- source: t/variables.test:1732
SET @@session.replica_load_tmpdir= 'x';
--#
-- source: t/variables.test:1737
SHOW VARIABLES like 'replica_skip_errors';
--#
-- source: t/variables.test:1739
SELECT @@session.replica_skip_errors;
--#
-- source: t/variables.test:1740
SELECT @@global.replica_skip_errors;
--#
-- source: t/variables.test:1742
SET @@session.replica_skip_errors= 7;
--#
-- source: t/variables.test:1752
CREATE TABLE t1 (a MEDIUMTEXT);
--#
-- source: t/variables.test:1757
SHOW SESSION VARIABLES LIKE 'max_allowed_packet';
--#
-- source: t/variables.test:1758
SHOW SESSION VARIABLES LIKE 'net_buffer_length';
--#
-- source: t/variables.test:1761
INSERT INTO t1 VALUES ('123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890');
--#
-- source: t/variables.test:1766
SELECT LENGTH(a) FROM t1;
--#
-- source: t/variables.test:1784
SET @sql_big_selects_save=@@sql_big_selects;
--#
-- source: t/variables.test:1785
SET @@sql_big_selects=1;
--#
-- source: t/variables.test:1786
CREATE TABLE all_vars (id INT PRIMARY KEY AUTO_INCREMENT, var_name VARCHAR(64), var_value VARCHAR(1024));
--#
-- source: t/variables.test:1788
INSERT INTO all_vars (var_name, var_value)
SELECT a.variable_name,a.variable_value
FROM performance_schema.session_variables a
LEFT JOIN performance_schema.global_variables b
ON a.variable_name=b.variable_name
WHERE b.variable_name IS NULL
AND a.variable_name NOT IN ('debug_sync')
ORDER BY a.variable_name;
--#
-- source: t/variables.test:1808
SET @@sql_big_selects=@sql_big_selects_save;
--#
-- source: t/variables.test:1809
DROP TABLE all_vars;
--#
-- source: t/variables.test:1814
SET character_set_client = @undefined_var;
--#
-- source: t/variables.test:1816
PREPARE s FROM "set character_set_client = ?";
--#
-- source: t/variables.test:1817
SET @x = NULL;
--#
-- source: t/variables.test:1819
EXECUTE s USING @x;
--#
-- source: t/variables.test:1827
SET sql_log_off = 0;
--#
-- source: t/variables.test:1829
SELECT @@sql_log_off;
--#
-- source: t/variables.test:1831
PREPARE ps from "SET sql_log_off = 1";
--#
-- source: t/variables.test:1839
CREATE PROCEDURE sp()
BEGIN
  SET sql_log_off = 1;
  SELECT @@sql_log_off;
END
//
delimiter ;//

SET sql_log_off = 0;

CALL sp;

DROP PROCEDURE sp;

SET sql_log_off = DEFAULT;

--echo 
--echo 
--echo 
--echo 
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'O';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'OX';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'ONX';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'ONN';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'OF';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'OFX';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'OFFF';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'OFFX';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'ONF';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'OFN';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = '1';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = '0';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'true';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'false';

--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'O';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'OX';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'ONX';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'ONN';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'OF';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'OFX';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'OFFF';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'OFFX';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'ONF';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'OFN';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = '1';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = '0';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'true';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'false';

--source include/rpl/set_gtid_mode_on.inc
--#
-- source: t/variables_community.test:8
show global status like "Uptime_%";
--#
-- source: t/variables_debug.test:3
SET @old_debug = @@GLOBAL.debug;
--#
-- source: t/variables_debug.test:9
set debug= 'T';
--#
-- source: t/variables_debug.test:10
select @@debug;
--#
-- source: t/variables_debug.test:11
set debug= '+P';
--#
-- source: t/variables_debug.test:13
set debug= '-P';
--#
-- source: t/variables_debug.test:20
SELECT @@session.debug, @@global.debug;
--#
-- source: t/variables_debug.test:22
SET SESSION debug = '';
--#
-- source: t/variables_debug.test:32
SELECT @@global.debug;
--#
-- source: t/variables_debug.test:42
SET @old_local_debug = @@debug;
--#
-- source: t/variables_debug.test:44
SET @@debug='d,foo';
--#
-- source: t/variables_debug.test:45
SELECT @@debug;
--#
-- source: t/variables_debug.test:46
SET @@debug='';
--#
-- source: t/variables_debug.test:49
SET @@debug = @old_local_debug;
--#
-- source: t/variables_debug.test:58
SET @old_globaldebug = @@global.debug;
--#
-- source: t/variables_debug.test:59
SET @old_sessiondebug= @@session.debug;
--#
-- source: t/variables_debug.test:63
SET SESSION debug= '-d:-t:-i';
--#
-- source: t/variables_debug.test:66
SET SESSION debug= '';
--#
-- source: t/variables_debug.test:121
SET SESSION debug= '+O,../../log/bug46165.5.trace';
--#
-- source: t/variables_debug.test:122
SET SESSION debug= '+O,../../log/bug46165.6.trace';
--#
-- source: t/variables_debug.test:123
SET SESSION debug= '-O';
--#
-- source: t/variables_debug.test:126
SET SESSION debug= @old_sessiondebug;
--#
-- source: t/variables_dynamic_privs.test:6
GRANT r2 TO u2@localhost;
--#
-- source: t/variables_dynamic_privs.test:25
DROP ROLE r2,r1;
--#
-- source: t/view.test:4
drop table if exists t1,t2,t3,t4,t9,`t1a``b`,v1,v2,v3,v4,v5,v6;
--#
-- source: t/view.test:5
drop view if exists t1,t2,`t1a``b`,v1,v2,v3,v4,v5,v6;
--#
-- source: t/view.test:19
create view v1 (c,d) as select a,b from t1;
--#
-- source: t/view.test:24
create view v1 (c) as select b+1 from t1;
--#
-- source: t/view.test:28
insert into t1 values (1,2), (1,3), (2,4), (2,5), (3,10);
--#
-- source: t/view.test:32
create view v1 (c,d) as select a,b+@@global.max_user_connections from t1;
--#
-- source: t/view.test:34
create view v1 (c,d) as select a,b from t1
  where a = @@global.max_user_connections;
--#
-- source: t/view.test:37
CREATE VIEW v1 AS SELECT @a=1 FROM DUAL;
--#
-- source: t/view.test:39
CREATE VIEW v1 AS SELECT 1 FROM DUAL WHERE @a>1;
--#
-- source: t/view.test:41
CREATE VIEW v1 AS SELECT (@a:= 1) AS one FROM DUAL;
--#
-- source: t/view.test:43
CREATE VIEW v1 AS SELECT 1 FROM DUAL WHERE (@a:= 1);
--#
-- source: t/view.test:47
select c from v1;
--#
-- source: t/view.test:48
select is_updatable from information_schema.views where table_name='v1';
--#
-- source: t/view.test:59
show create view t1;
--#
-- source: t/view.test:64
select a from v1;
--#
-- source: t/view.test:66
select v1.a from v1;
--#
-- source: t/view.test:68
select b from v1;
--#
-- source: t/view.test:70
select v1.b from v1;
--#
-- source: t/view.test:76
explain select c from v1;
--#
-- source: t/view.test:77
create algorithm=temptable view v2 (c) as select b+1 from t1;
--#
-- source: t/view.test:78
show create view v2;
--#
-- source: t/view.test:79
select c from v2;
--#
-- source: t/view.test:81
explain select c from v2;
--#
-- source: t/view.test:85
create view v3 (c) as select a+1 from v1;
--#
-- source: t/view.test:87
create view v3 (c) as select b+1 from v1;
--#
-- source: t/view.test:91
create view v3 (c) as select c+1 from v1;
--#
-- source: t/view.test:92
select c from v3;
--#
-- source: t/view.test:94
explain select c from v3;
--#
-- source: t/view.test:95
create algorithm=temptable view v4 (c) as select c+1 from v2;
--#
-- source: t/view.test:96
select c from v4;
--#
-- source: t/view.test:98
explain select c from v4;
--#
-- source: t/view.test:99
create view v5 (c) as select c+1 from v2;
--#
-- source: t/view.test:100
select c from v5;
--#
-- source: t/view.test:102
explain select c from v5;
--#
-- source: t/view.test:103
create algorithm=temptable view v6 (c) as select c+1 from v1;
--#
-- source: t/view.test:104
select c from v6;
--#
-- source: t/view.test:106
explain select c from v6;
--#
-- source: t/view.test:114
drop view v1,v2,v3,v4,v5,v6;
--#
-- source: t/view.test:123
create view v2 as select c, d from v1;
--#
-- source: t/view.test:125
select * from v2;
--#
-- source: t/view.test:137
alter view v2 as select c, d from v1;
--#
-- source: t/view.test:140
create or replace view v2 as select c, d from v1;
--#
-- source: t/view.test:143
alter view v1 (c,d) as select a,max(b) from t1 group by a;
--#
-- source: t/view.test:151
drop view v100;
--#
-- source: t/view.test:163
drop view v1,v2;
--#
-- source: t/view.test:172
create view v1 (a) as select a+1 from t1;
--#
-- source: t/view.test:173
create view v2 (a) as select a-1 from t1;
--#
-- source: t/view.test:176
select * from t1 natural left join v1;
--#
-- source: t/view.test:178
select * from v2 natural left join t1;
--#
-- source: t/view.test:180
select * from v2 natural left join v1;
--#
-- source: t/view.test:190
insert into t1 values (1), (2), (3), (1), (2), (3);
--#
-- source: t/view.test:192
create view v1 as select distinct a from t1;
--#
-- source: t/view.test:205
create view v1 as select distinct a from t1 WITH CHECK OPTION;
--#
-- source: t/view.test:206
create view v1 as select a from t1 WITH CHECK OPTION;
--#
-- source: t/view.test:207
create view v2 as select a from t1 WITH CASCADED CHECK OPTION;
--#
-- source: t/view.test:208
create view v3 as select a from t1 WITH LOCAL CHECK OPTION;
--#
-- source: t/view.test:209
drop view v3 RESTRICT;
--#
-- source: t/view.test:210
drop view v2 CASCADE;
--#
-- source: t/view.test:220
select test.c from v1 test;
--#
-- source: t/view.test:222
select test.c from v2 test;
--#
-- source: t/view.test:223
select test1.* from v1 test1, v2 test2 where test1.c=test2.c;
--#
-- source: t/view.test:224
select test2.* from v1 test1, v2 test2 where test1.c=test2.c;
--#
-- source: t/view.test:234
create view v1 as select a+1 from t1 order by 1 desc limit 2;
--#
-- source: t/view.test:246
create view v1 as select a+1 from t1;
--#
-- source: t/view.test:247
create table t2 select * from v1;
--#
-- source: t/view.test:256
create table t1 (a int, b int, primary key(a));
--#
-- source: t/view.test:257
insert into t1 values (10,2), (20,3), (30,4), (40,5), (50,10);
--#
-- source: t/view.test:258
create view v1 (a,c) as select a, b+1 from t1;
--#
-- source: t/view.test:259
create algorithm=temptable view v2 (a,c) as select a, b+1 from t1;
--#
-- source: t/view.test:260
select is_updatable from information_schema.views where table_name='v2';
--#
-- source: t/view.test:264
update v1 set c=a+c;
--#
-- source: t/view.test:267
update v2 set a=a+c;
--#
-- source: t/view.test:269
update v1 set a=a+c;
--#
-- source: t/view.test:280
create table t2 (x int);
--#
-- source: t/view.test:281
insert into t2 values (10), (20);
--#
-- source: t/view.test:286
update t2,v1 set v1.c=v1.a+v1.c where t2.x=v1.a;
--#
-- source: t/view.test:289
update t2,v2 set v2.a=v2.a+c where t2.x=v2.a;
--#
-- source: t/view.test:291
update t2,v1 set v1.a=v1.a+v1.c where t2.x=v1.a;
--#
-- source: t/view.test:300
create table t1 (a int, b int, primary key(b));
--#
-- source: t/view.test:301
insert into t1 values (1,20), (2,30), (3,40), (4,50), (5,100);
--#
-- source: t/view.test:303
create view v1 (c) as select b from t1 where a<3;
--#
-- source: t/view.test:309
update v1 set c=c+1;
--#
-- source: t/view.test:312
create view v2 (c) as select b from t1 where a>=3;
--#
-- source: t/view.test:314
select * from v1, v2;
--#
-- source: t/view.test:322
insert into t1 values (1,2), (2,3), (3,4), (4,5), (5,10);
--#
-- source: t/view.test:327
delete from v2 where c < 4;
--#
-- source: t/view.test:329
delete from v1 where c < 4;
--#
-- source: t/view.test:341
insert into t2 values (1), (2), (3), (4);
--#
-- source: t/view.test:346
delete v2 from t2,v2 where t2.x=v2.a;
--#
-- source: t/view.test:348
delete v1 from t2,v1 where t2.x=v1.a;
--#
-- source: t/view.test:357
create table t1 (a int, b int, c int, primary key(a,b));
--#
-- source: t/view.test:358
insert into t1 values (10,2,-1), (20,3,-2), (30,4,-3), (40,5,-4), (50,10,-5);
--#
-- source: t/view.test:359
create view v1 (x,y) as select a, b from t1;
--#
-- source: t/view.test:360
create view v2 (x,y) as select a, c from t1;
--#
-- source: t/view.test:361
set updatable_views_with_limit=NO;
--#
-- source: t/view.test:362
update v1 set x=x+1;
--#
-- source: t/view.test:363
update v2 set x=x+1;
--#
-- source: t/view.test:364
update v1 set x=x+1 limit 1;
--#
-- source: t/view.test:366
update v2 set x=x+1 limit 1;
--#
-- source: t/view.test:368
delete from v2 limit 1;
--#
-- source: t/view.test:369
set updatable_views_with_limit=YES;
--#
-- source: t/view.test:372
set updatable_views_with_limit=DEFAULT;
--#
-- source: t/view.test:373
show variables like "updatable_views_with_limit";
--#
-- source: t/view.test:382
insert into t1 values (10,2,-1), (20,3,-2);
--#
-- source: t/view.test:383
create view v1 (x,y,z) as select c, b, a from t1;
--#
-- source: t/view.test:384
create view v2 (x,y) as select b, a from t1;
--#
-- source: t/view.test:385
create view v3 (x,y,z) as select b, a, b from t1;
--#
-- source: t/view.test:386
create view v4 (x,y,z) as select c+1, b, a from t1;
--#
-- source: t/view.test:387
create algorithm=temptable view v5 (x,y,z) as select c, b, a from t1;
--#
-- source: t/view.test:390
insert into v3 values (-60,4,30);
--#
-- source: t/view.test:393
insert into v4 values (-60,4,30);
--#
-- source: t/view.test:396
insert into v5 values (-60,4,30);
--#
-- source: t/view.test:397
insert into v1 values (-60,4,30);
--#
-- source: t/view.test:398
insert into v1 (z,y,x) values (50,6,-100);
--#
-- source: t/view.test:399
insert into v2 values (5,40);
--#
-- source: t/view.test:403
drop view v1,v2,v3,v4,v5;
--#
-- source: t/view.test:410
create table t2 (a int, b int, c int, primary key(a,b));
--#
-- source: t/view.test:411
insert into t2 values (30,4,-60);
--#
-- source: t/view.test:419
insert into v3 select c, b, a from t2;
--#
-- source: t/view.test:422
insert into v4 select c, b, a from t2;
--#
-- source: t/view.test:425
insert into v5 select c, b, a from t2;
--#
-- source: t/view.test:426
insert into v1 select c, b, a from t2;
--#
-- source: t/view.test:427
insert into v1 (z,y,x) select a+20,b+2,-100 from t2;
--#
-- source: t/view.test:428
insert into v2 select b+1, a+10 from t2;
--#
-- source: t/view.test:439
create view v1 (x) as select a from t1 where a > 1;
--#
-- source: t/view.test:440
select t1.a, v1.x from t1 left join v1 on (t1.a= v1.x);
--#
-- source: t/view.test:448
insert into t1 values (1), (2), (3), (200);
--#
-- source: t/view.test:450
create view v2 (y) as select x from v1 where x < 100;
--#
-- source: t/view.test:460
create ALGORITHM=TEMPTABLE view v1 (x) as select a from t1;
--#
-- source: t/view.test:461
create view v2 (y) as select x from v1;
--#
-- source: t/view.test:463
update v2 set y=10 where y=2;
--#
-- source: t/view.test:470
create table t1 (a int not null auto_increment, b int not null, primary key(a), unique(b));
--#
-- source: t/view.test:471
create view v1 (x) as select b from t1;
--#
-- source: t/view.test:472
insert into v1 values (1);
--#
-- source: t/view.test:474
insert into t1 (b) values (2);
--#
-- source: t/view.test:483
set sql_mode='ansi';
--#
-- source: t/view.test:484
create table t1 ("a*b" int);
--#
-- source: t/view.test:485
create view v1 as select "a*b" from t1;
--#
-- source: t/view.test:494
create table t1 (t_column int);
--#
-- source: t/view.test:495
create view v1 as select 'a';
--#
-- source: t/view.test:496
select * from v1, t1;
--#
-- source: t/view.test:503
create table `t1a``b` (col1 char(2));
--#
-- source: t/view.test:504
create view v1 as select * from `t1a``b`;
--#
-- source: t/view.test:506
describe v1;
--#
-- source: t/view.test:508
drop table `t1a``b`;
--#
-- source: t/view.test:514
create table t1 (col1 char(5),col2 char(5));
--#
-- source: t/view.test:517
create table t1 (col1 char(5),newcol2 char(5));
--#
-- source: t/view.test:519
insert into v1 values('a','aa');
--#
-- source: t/view.test:529
create view v1 (a,a) as select 'a','a';
--#
-- source: t/view.test:534
create table t1 (col1 int,col2 char(22));
--#
-- source: t/view.test:535
insert into t1 values(5,'Hello, world of views');
--#
-- source: t/view.test:537
create view v2 as select * from v1;
--#
-- source: t/view.test:538
update v2 set col2='Hello, view world';
--#
-- source: t/view.test:539
select is_updatable from information_schema.views where
table_schema != 'sys' and table_schema != 'information_schema';
--#
-- source: t/view.test:549
create view v1 as select a, sum(b) from t1 group by a;
--#
-- source: t/view.test:551
select b from v1 use index (some_index) where b=1;
--#
-- source: t/view.test:559
create view v1 (col1,col2) as select col1,col2 from t1;
--#
-- source: t/view.test:560
insert into v1 values('s1','p1'),('s1','p2'),('s1','p3'),('s1','p4'),('s2','p1'),('s3','p2'),('s4','p4');
--#
-- source: t/view.test:561
select distinct first.col2 from t1 first where first.col2 in (select second.col2 from t1 second where second.col1<>first.col1);
--#
-- source: t/view.test:562
select distinct first.col2 from v1 first where first.col2 in (select second.col2 from t1 second where second.col1<>first.col1);
--#
-- source: t/view.test:574
SET @v0 = '2';
--#
-- source: t/view.test:575
PREPARE stmt FROM 'UPDATE v1 SET a = ?';
--#
-- source: t/view.test:576
EXECUTE stmt USING @v0;
--#
-- source: t/view.test:580
SET @v0 = '3';
--#
-- source: t/view.test:581
PREPARE stmt FROM 'insert into v1 values (?)';
--#
-- source: t/view.test:586
SET @v0 = '4';
--#
-- source: t/view.test:587
PREPARE stmt FROM 'insert into v1 (a) values (?)';
--#
-- source: t/view.test:600
CREATE VIEW v02 AS SELECT * FROM DUAL;
--#
-- source: t/view.test:606
CREATE VIEW v1 AS SELECT EXISTS (SELECT 1 UNION SELECT 2);
--#
-- source: t/view.test:616
create index i1 on v1 (col1);
--#
-- source: t/view.test:623
CREATE VIEW v1 (f1,f2,f3,f4) AS SELECT connection_id(), pi(), current_user(), version();
--#
-- source: t/view.test:631
create table t2 (s2 int);
--#
-- source: t/view.test:633
insert into t2 values (2), (3);
--#
-- source: t/view.test:634
create view v1 as select * from t1,t2 union all select * from t1,t2;
--#
-- source: t/view.test:645
create view v1 as select count(*) from t1;
--#
-- source: t/view.test:665
CREATE VIEW `v 1` AS select 5 AS `5`;
--#
-- source: t/view.test:666
show create view `v 1`;
--#
-- source: t/view.test:667
drop view `v 1`;
--#
-- source: t/view.test:673
create table mysqltest.t1 (a int, b int);
--#
-- source: t/view.test:674
create view mysqltest.v1 as select a from mysqltest.t1;
--#
-- source: t/view.test:675
alter view mysqltest.v1 as select b from mysqltest.t1;
--#
-- source: t/view.test:676
alter view mysqltest.v1 as select a from mysqltest.t1;
--#
-- source: t/view.test:682
CREATE TABLE t1 (c1 int not null auto_increment primary key, c2 varchar(20), fulltext(c2));
--#
-- source: t/view.test:683
insert into t1 (c2) VALUES ('real Beer'),('Water'),('Kossu'),('Coca-Cola'),('Vodka'),('Wine'),('almost real Beer');
--#
-- source: t/view.test:694
insert into t1 values (1),(1),(2),(2),(3),(3);
--#
-- source: t/view.test:696
select distinct a from v1;
--#
-- source: t/view.test:697
select distinct a from v1 limit 2;
--#
-- source: t/view.test:698
select distinct a from t1 limit 2;
--#
-- source: t/view.test:699
prepare stmt1 from "select distinct a from v1 limit 2";
--#
-- source: t/view.test:709
create table t1 (tg_column bigint);
--#
-- source: t/view.test:710
create view v1 as select count(tg_column) as vg_column from t1;
--#
-- source: t/view.test:711
select avg(vg_column) from v1;
--#
-- source: t/view.test:718
create table t1 (col1 bigint not null, primary key (col1));
--#
-- source: t/view.test:719
create table t2 (col1 bigint not null, key (col1));
--#
-- source: t/view.test:721
create view v2 as select * from t2;
--#
-- source: t/view.test:723
insert into v2 values (1);
--#
-- source: t/view.test:724
create view v3 (a,b) as select v1.col1 as a, v2.col1 as b from v1, v2 where v1.col1 = v2.col1;
--#
-- source: t/view.test:725
select * from v3;
--#
-- source: t/view.test:726
show create view v3;
--#
-- source: t/view.test:727
drop view v3, v2, v1;
--#
-- source: t/view.test:733
create function `f``1` () returns int return 5;
--#
-- source: t/view.test:738
drop function `f``1`;
--#
-- source: t/view.test:743
create function a() returns int return 5;
--#
-- source: t/view.test:744
create view v1 as select a();
--#
-- source: t/view.test:752
create table t2 (col1 char collate latin1_german2_ci);
--#
-- source: t/view.test:753
create view v2 as select col1 collate latin1_german1_ci from t2;
--#
-- source: t/view.test:764
create view v1 as select 5 from t1 order by 1;
--#
-- source: t/view.test:772
create function x1 () returns int return 5;
--#
-- source: t/view.test:774
create view v1 as select x1() from t1;
--#
-- source: t/view.test:775
drop function x1;
--#
-- source: t/view.test:786
create view v1 as select 99999999999999999999999999999999999999999999999999999 as col1;
--#
-- source: t/view.test:794
SET @old_cs_client = @@character_set_client;
--#
-- source: t/view.test:795
SET @old_cs_results = @@character_set_results;
--#
-- source: t/view.test:796
SET @old_cs_connection = @@character_set_connection;
--#
-- source: t/view.test:806
SET character_set_client = @old_cs_client;
--#
-- source: t/view.test:807
SET character_set_results = @old_cs_results;
--#
-- source: t/view.test:808
SET character_set_connection = @old_cs_connection;
--#
-- source: t/view.test:815
create view v1(c) as select a+1 from t1 where b >= 4;
--#
-- source: t/view.test:816
select c from v1 where exists (select * from t1 where a=2 and b=c);
--#
-- source: t/view.test:823
create view v1 as select cast(1 as char(3));
--#
-- source: t/view.test:833
create view v3 as select a from t1;
--#
-- source: t/view.test:836
rename table v1 to mysqltest.v1;
--#
-- source: t/view.test:837
rename table v1 to v2;
--#
-- source: t/view.test:839
rename table v3 to v1, v2 to t1;
--#
-- source: t/view.test:841
drop view v2,v3;
--#
-- source: t/view.test:847
create view v1 as select 'a',1;
--#
-- source: t/view.test:848
create view v2 as select * from v1 union all select * from v1;
--#
-- source: t/view.test:849
create view v3 as select * from v2 where 1 = (select `1` from v2);
--#
-- source: t/view.test:850
create view v4 as select * from v3;
--#
-- source: t/view.test:853
drop view v4, v3, v2, v1;
--#
-- source: t/view.test:859
create view v1 as select 5 into @w;
--#
-- source: t/view.test:863
create view v1 as select 1 from (select 1) as d1;
--#
-- source: t/view.test:870
create table t1 (s1 int, primary key (s1));
--#
-- source: t/view.test:872
insert into v1 values (1) on duplicate key update s1 = 7;
--#
-- source: t/view.test:883
create table t3 (col1 datetime not null);
--#
-- source: t/view.test:886
create view v3 as select v2.col1 from v2,t2 where v2.col1 = t2.col1;
--#
-- source: t/view.test:888
update v2 set col1 = (select max(col1) from v1);
--#
-- source: t/view.test:890
update v2 set col1 = (select max(col1) from t1);
--#
-- source: t/view.test:892
update v2 set col1 = (select max(col1) from v2);
--#
-- source: t/view.test:894
update v2,t2 set v2.col1 = (select max(col1) from v1) where v2.col1 = t2.col1;
--#
-- source: t/view.test:896
update t1,t2 set t1.col1 = (select max(col1) from v1) where t1.col1 = t2.col1;
--#
-- source: t/view.test:898
update v1,t2 set v1.col1 = (select max(col1) from v1) where v1.col1 = t2.col1;
--#
-- source: t/view.test:900
update t2,v2 set v2.col1 = (select max(col1) from v1) where v2.col1 = t2.col1;
--#
-- source: t/view.test:902
update t2,t1 set t1.col1 = (select max(col1) from v1) where t1.col1 = t2.col1;
--#
-- source: t/view.test:904
update t2,v1 set v1.col1 = (select max(col1) from v1) where v1.col1 = t2.col1;
--#
-- source: t/view.test:906
update v2,t2 set v2.col1 = (select max(col1) from t1) where v2.col1 = t2.col1;
--#
-- source: t/view.test:910
update v1,t2 set v1.col1 = (select max(col1) from t1) where v1.col1 = t2.col1;
--#
-- source: t/view.test:912
update t2,v2 set v2.col1 = (select max(col1) from t1) where v2.col1 = t2.col1;
--#
-- source: t/view.test:914
update t2,t1 set t1.col1 = (select max(col1) from t1) where t1.col1 = t2.col1;
--#
-- source: t/view.test:916
update t2,v1 set v1.col1 = (select max(col1) from t1) where v1.col1 = t2.col1;
--#
-- source: t/view.test:918
update v2,t2 set v2.col1 = (select max(col1) from v2) where v2.col1 = t2.col1;
--#
-- source: t/view.test:920
update t1,t2 set t1.col1 = (select max(col1) from v2) where t1.col1 = t2.col1;
--#
-- source: t/view.test:922
update v1,t2 set v1.col1 = (select max(col1) from v2) where v1.col1 = t2.col1;
--#
-- source: t/view.test:924
update t2,v2 set v2.col1 = (select max(col1) from v2) where v2.col1 = t2.col1;
--#
-- source: t/view.test:926
update t2,t1 set t1.col1 = (select max(col1) from v2) where t1.col1 = t2.col1;
--#
-- source: t/view.test:928
update t2,v1 set v1.col1 = (select max(col1) from v2) where v1.col1 = t2.col1;
--#
-- source: t/view.test:930
update v3 set v3.col1 = (select max(col1) from v1);
--#
-- source: t/view.test:932
update v3 set v3.col1 = (select max(col1) from t1);
--#
-- source: t/view.test:934
update v3 set v3.col1 = (select max(col1) from v2);
--#
-- source: t/view.test:936
update v3 set v3.col1 = (select max(col1) from v3);
--#
-- source: t/view.test:938
delete from v2 where col1 = (select max(col1) from v1);
--#
-- source: t/view.test:940
delete from v2 where col1 = (select max(col1) from t1);
--#
-- source: t/view.test:942
delete from v2 where col1 = (select max(col1) from v2);
--#
-- source: t/view.test:944
delete v2 from v2,t2 where (select max(col1) from v1) > 0 and v2.col1 = t2.col1;
--#
-- source: t/view.test:946
delete t1 from t1,t2 where (select max(col1) from v1) > 0 and t1.col1 = t2.col1;
--#
-- source: t/view.test:948
delete v1 from v1,t2 where (select max(col1) from v1) > 0 and v1.col1 = t2.col1;
--#
-- source: t/view.test:950
delete v2 from v2,t2 where (select max(col1) from t1) > 0 and v2.col1 = t2.col1;
--#
-- source: t/view.test:952
delete t1 from t1,t2 where (select max(col1) from t1) > 0 and t1.col1 = t2.col1;
--#
-- source: t/view.test:954
delete v1 from v1,t2 where (select max(col1) from t1) > 0 and v1.col1 = t2.col1;
--#
-- source: t/view.test:956
delete v2 from v2,t2 where (select max(col1) from v2) > 0 and v2.col1 = t2.col1;
--#
-- source: t/view.test:958
delete t1 from t1,t2 where (select max(col1) from v2) > 0 and t1.col1 = t2.col1;
--#
-- source: t/view.test:960
delete v1 from v1,t2 where (select max(col1) from v2) > 0 and v1.col1 = t2.col1;
--#
-- source: t/view.test:962
insert into v2 values ((select max(col1) from v1));
--#
-- source: t/view.test:964
insert into t1 values ((select max(col1) from v1));
--#
-- source: t/view.test:968
insert into v2 values ((select max(col1) from t1));
--#
-- source: t/view.test:970
insert into t1 values ((select max(col1) from t1));
--#
-- source: t/view.test:974
insert into v2 values ((select max(col1) from v2));
--#
-- source: t/view.test:976
insert into t1 values ((select max(col1) from v2));
--#
-- source: t/view.test:980
insert into v3 (col1) values ((select max(col1) from v1));
--#
-- source: t/view.test:982
insert into v3 (col1) values ((select max(col1) from t1));
--#
-- source: t/view.test:984
insert into v3 (col1) values ((select max(col1) from v2));
--#
-- source: t/view.test:987
insert into v3 (col1) values ((select CONVERT_TZ('20050101000000','UTC','MET') from v2));
--#
-- source: t/view.test:988
insert into v3 (col1) values ((select CONVERT_TZ('20050101000000','UTC','MET') from t2));
--#
-- source: t/view.test:990
insert into t3 values ((select CONVERT_TZ('20050101000000','UTC','MET') from t2));
--#
-- source: t/view.test:992
create algorithm=temptable view v4 as select * from t1;
--#
-- source: t/view.test:994
insert into t1 (col1) values ((select max(col1) from v4));
--#
-- source: t/view.test:997
drop view v4,v3,v2,v1;
--#
-- source: t/view.test:1006
handler v1 open as xx;
--#
-- source: t/view.test:1016
insert into t2 select a from t1 where a > 1;
--#
-- source: t/view.test:1017
create view v1 as select a from t1 where a > 1;
--#
-- source: t/view.test:1019
select * from t1 left join (t2 as t, v1) on v1.a=t1.a;
--#
-- source: t/view.test:1021
select * from t1 left join (t2 as t, t2) on t2.a=t1.a;
--#
-- source: t/view.test:1028
create table t1 (s1 char) charset latin1;
--#
-- source: t/view.test:1029
create view v1 as select s1 collate latin1_german1_ci as s1 from t1;
--#
-- source: t/view.test:1030
insert into v1 values ('a');
--#
-- source: t/view.test:1032
update v1 set s1='b';
--#
-- source: t/view.test:1034
update v1,t1 set v1.s1='c' where t1.s1=v1.s1;
--#
-- source: t/view.test:1036
prepare stmt1 from "update v1,t1 set v1.s1=? where t1.s1=v1.s1";
--#
-- source: t/view.test:1037
set @arg='d';
--#
-- source: t/view.test:1038
execute stmt1 using @arg;
--#
-- source: t/view.test:1040
set @arg='e';
--#
-- source: t/view.test:1053
lock tables t1 read, v1 read;
--#
-- source: t/view.test:1065
create view v1 as select * from t1 where a < 2 with check option;
--#
-- source: t/view.test:1067
insert into v1 values(1);
--#
-- source: t/view.test:1069
insert into v1 values(3);
--#
-- source: t/view.test:1071
insert ignore into v1 values (2),(3),(0);
--#
-- source: t/view.test:1076
insert into v1 SELECT 1;
--#
-- source: t/view.test:1078
insert into v1 SELECT 3;
--#
-- source: t/view.test:1081
insert into t2 values (2),(3),(0);
--#
-- source: t/view.test:1083
insert ignore into v1 SELECT a from t2;
--#
-- source: t/view.test:1084
select * from t1 order by a desc;
--#
-- source: t/view.test:1086
update v1 set a=-1 where a=0;
--#
-- source: t/view.test:1088
update v1 set a=2 where a=1;
--#
-- source: t/view.test:1091
update v1 set a=0 where a=0;
--#
-- source: t/view.test:1094
update v1,t2 set v1.a=v1.a-1 where v1.a=t2.a;
--#
-- source: t/view.test:1097
update v1 set a=a+1;
--#
-- source: t/view.test:1099
update ignore v1,t2 set v1.a=v1.a+1 where v1.a=t2.a;
--#
-- source: t/view.test:1110
create view v2 as select * from v1 where a > 0 with local check option;
--#
-- source: t/view.test:1111
create view v3 as select * from v1 where a > 0 with cascaded check option;
--#
-- source: t/view.test:1113
insert into v3 values (1);
--#
-- source: t/view.test:1115
insert into v2 values (0);
--#
-- source: t/view.test:1117
insert into v3 values (0);
--#
-- source: t/view.test:1119
insert into v2 values (2);
--#
-- source: t/view.test:1121
insert into v3 values (2);
--#
-- source: t/view.test:1123
drop view v3,v2,v1;
--#
-- source: t/view.test:1131
insert into v1 values (1) on duplicate key update a=2;
--#
-- source: t/view.test:1134
insert ignore into v1 values (1) on duplicate key update a=2;
--#
-- source: t/view.test:1146
alter view v1 as select * from v2;
--#
-- source: t/view.test:1148
alter view v1 as select * from v1;
--#
-- source: t/view.test:1150
create or replace view v1 as select * from v2;
--#
-- source: t/view.test:1152
create or replace view v1 as select * from v1;
--#
-- source: t/view.test:1153
drop view v2,v1;
--#
-- source: t/view.test:1162
alter algorithm=undefined view v1 as select * from t1 with check option;
--#
-- source: t/view.test:1164
alter algorithm=merge view v1 as select * from t1 with cascaded check option;
--#
-- source: t/view.test:1166
alter algorithm=temptable view v1 as select * from t1;
--#
-- source: t/view.test:1175
create table t2 (s1 int);
--#
-- source: t/view.test:1176
create view v2 as select * from t2 where s1 in (select s1 from t1);
--#
-- source: t/view.test:1177
insert into v2 values (5);
--#
-- source: t/view.test:1180
update v2 set s1 = 0;
--#
-- source: t/view.test:1184
alter view v2 as select * from t2 where s1 in (select s1 from t1) with check option;
--#
-- source: t/view.test:1187
update v2 set s1 = 1;
--#
-- source: t/view.test:1193
prepare stmt1 from "select * from v2;";
--#
-- source: t/view.test:1206
create view v1 as select substring_index(t,':',2) as t from t1;
--#
-- source: t/view.test:1207
insert into t1 (t) values ('12:24:10');
--#
-- source: t/view.test:1208
select substring_index(t,':',2) from t1;
--#
-- source: t/view.test:1209
select substring_index(t,':',2) from v1;
--#
-- source: t/view.test:1216
create table t1 (s1 tinyint);
--#
-- source: t/view.test:1217
create view v1 as select * from t1 where s1 <> 0 with local check option;
--#
-- source: t/view.test:1218
create view v2 as select * from v1 with cascaded check option;
--#
-- source: t/view.test:1228
create view v1 as select * from t1 where s1 < 5 with check option;
--#
-- source: t/view.test:1230
insert ignore into v1 values (6);
--#
-- source: t/view.test:1232
insert ignore into v1 values (6),(3);
--#
-- source: t/view.test:1242
create trigger t1_bi before insert on t1 for each row set new.s1 = 500;
--#
-- source: t/view.test:1243
create view v1 as select * from t1 where s1 <> 127 with check option;
--#
-- source: t/view.test:1245
insert into v1 values (0);
--#
-- source: t/view.test:1248
drop trigger t1_bi;
--#
-- source: t/view.test:1256
create view v1 as select * from t1 where s1 <> 0;
--#
-- source: t/view.test:1257
create view v2 as select * from v1 where s1 <> 1 with cascaded check option;
--#
-- source: t/view.test:1272
create view v1 as select * from t1 where a <> 'Field A' with check option;
--#
-- source: t/view.test:1276
select concat('|',a,'|'), concat('|',b,'|') from v1;
--#
-- source: t/view.test:1287
create view v1 as select * from t1 where a != 0 with check option;
--#
-- source: t/view.test:1301
create table t1 (a text, b text) ;
--#
-- source: t/view.test:1317
create table t1 (s1 smallint);
--#
-- source: t/view.test:1318
create view v1 as select * from t1 where 20 < (select (s1) from t1);
--#
-- source: t/view.test:1320
insert into v1 values (30);
--#
-- source: t/view.test:1322
create view v3 as select * from t1 where 20 < (select (s1) from v2);
--#
-- source: t/view.test:1324
insert into v3 values (30);
--#
-- source: t/view.test:1325
create view v4 as select * from v2 where 20 < (select (s1) from t1);
--#
-- source: t/view.test:1327
insert into v4 values (30);
--#
-- source: t/view.test:1336
check table t1,v1;
--#
-- source: t/view.test:1337
check table v1,t1;
--#
-- source: t/view.test:1339
check table v1;
--#
-- source: t/view.test:1349
insert into t2 values (1), (3);
--#
-- source: t/view.test:1350
insert into t3 values (1), (2), (4);
--#
-- source: t/view.test:1351
analyze table t1,t2,t3;
--#
-- source: t/view.test:1353
create view v3 (a,b) as select t1.a as a, t2.a as b from t1 left join t2 on (t1.a=t2.a);
--#
-- source: t/view.test:1354
select * from t3 left join v3 on (t3.a = v3.a);
--#
-- source: t/view.test:1356
explain select * from t3 left join v3 on (t3.a = v3.a);
--#
-- source: t/view.test:1358
create view v1 (a) as select a from t1;
--#
-- source: t/view.test:1359
create view v2 (a) as select a from t2;
--#
-- source: t/view.test:1360
create view v4 (a,b) as select v1.a as a, v2.a as b from v1 left join v2 on (v1.a=v2.a);
--#
-- source: t/view.test:1361
select * from t3 left join v4 on (t3.a = v4.a);
--#
-- source: t/view.test:1363
explain select * from t3 left join v4 on (t3.a = v4.a);
--#
-- source: t/view.test:1366
prepare stmt1 from "select * from t3 left join v4 on (t3.a = v4.a);";
--#
-- source: t/view.test:1376
create table t1 (a int, primary key (a), b int);
--#
-- source: t/view.test:1378
insert into t1 values (1,100), (2,200);
--#
-- source: t/view.test:1381
create view v3 (a,b) as select t1.a as a, t2.a as b from t1, t2;
--#
-- source: t/view.test:1382
update v3 set a= 10 where a=1;
--#
-- source: t/view.test:1387
create view v2 (a,b) as select t1.b as a, t2.a as b from t1, t2;
--#
-- source: t/view.test:1391
update v2 set a= 10 where a=200 limit 1;
--#
-- source: t/view.test:1399
set @a= 10;
--#
-- source: t/view.test:1400
set @b= 100;
--#
-- source: t/view.test:1401
prepare stmt1 from "update v3 set a= ? where a=?";
--#
-- source: t/view.test:1402
execute stmt1 using @a,@b;
--#
-- source: t/view.test:1405
set @a= 300;
--#
-- source: t/view.test:1406
set @b= 10;
--#
-- source: t/view.test:1411
drop view v3,v2;
--#
-- source: t/view.test:1417
create table t2 (a int, primary key (a), b int);
--#
-- source: t/view.test:1418
insert into t2 values (1000, 2000);
--#
-- source: t/view.test:1422
insert into v3 values (1,2);
--#
-- source: t/view.test:1424
insert into v3 select * from t2;
--#
-- source: t/view.test:1427
insert into v3(a,b) values (1,2);
--#
-- source: t/view.test:1429
insert into v3(a,b) select * from t2;
--#
-- source: t/view.test:1431
update v3 set a=1,b=2;
--#
-- source: t/view.test:1433
insert into v3(a) values (1);
--#
-- source: t/view.test:1434
insert into v3(b) values (10);
--#
-- source: t/view.test:1435
insert into v3(a) select a from t2;
--#
-- source: t/view.test:1437
insert into v3(b) select b from t2;
--#
-- source: t/view.test:1438
insert into v3(a) values (1) on duplicate key update a=a+10000+VALUES(a);
--#
-- source: t/view.test:1445
delete from v3;
--#
-- source: t/view.test:1447
delete v3,t1 from v3,t1;
--#
-- source: t/view.test:1449
delete t1,v3 from t1,v3;
--#
-- source: t/view.test:1453
prepare stmt1 from "insert into v3(a) values (?);";
--#
-- source: t/view.test:1454
set @a= 100;
--#
-- source: t/view.test:1459
prepare stmt1 from "insert into v3(a) select ?;";
--#
-- source: t/view.test:1460
set @a= 101;
--#
-- source: t/view.test:1462
set @a= 301;
--#
-- source: t/view.test:1468
drop view v3;
--#
-- source: t/view.test:1475
create view v1 as select f1 from t1;
--#
-- source: t/view.test:1476
select * from v1 where F1 = 1;
--#
-- source: t/view.test:1484
create table t2(c2 int);
--#
-- source: t/view.test:1487
SELECT c1 FROM t1 WHERE c1 IN (SELECT c2 FROM t2);
--#
-- source: t/view.test:1488
SELECT c1 FROM t1 WHERE EXISTS (SELECT c2 FROM t2 WHERE c2 = c1);
--#
-- source: t/view.test:1489
create view v1 as SELECT c1 FROM t1 WHERE c1 IN (SELECT c2 FROM t2);
--#
-- source: t/view.test:1490
create view v2 as SELECT c1 FROM t1 WHERE EXISTS (SELECT c2 FROM t2 WHERE c2 = c1);
--#
-- source: t/view.test:1493
select * from (select c1 from v2) X;
--#
-- source: t/view.test:1500
CREATE TABLE t1 (C1 INT, C2 INT);
--#
-- source: t/view.test:1501
CREATE TABLE t2 (C2 INT);
--#
-- source: t/view.test:1502
CREATE VIEW v1 AS SELECT C2 FROM t2;
--#
-- source: t/view.test:1503
CREATE VIEW v2 AS SELECT C1 FROM t1 LEFT OUTER JOIN v1 USING (C2);
--#
-- source: t/view.test:1511
create table t1 (col1 char(5),col2 int,col3 int);
--#
-- source: t/view.test:1512
insert into t1 values ('one',10,25), ('two',10,50), ('two',10,50), ('one',20,25), ('one',30,25);
--#
-- source: t/view.test:1514
select col1,group_concat(col2,col3) from t1 group by col1;
--#
-- source: t/view.test:1515
select col1,group_concat(col2,col3) from v1 group by col1;
--#
-- source: t/view.test:1522
create table t1 (s1 int, s2 char);
--#
-- source: t/view.test:1523
create view v1 as select s1, s2 from t1;
--#
-- source: t/view.test:1525
select s2 from v1 vq1 where 2 = (select count(*) from v1 vq2 having vq1.s2 = vq2.s2);
--#
-- source: t/view.test:1526
select s2 from v1 vq1 where 2 = (select count(*) aa from v1 vq2 having vq1.s2 = aa);
--#
-- source: t/view.test:1533
CREATE TABLE t1 (a1 int);
--#
-- source: t/view.test:1537
CREATE VIEW v1(a,b) AS SELECT a1,a2 FROM t1 JOIN t2 ON a1=a2 WHERE a1>1;
--#
-- source: t/view.test:1540
CREATE TABLE t3 SELECT * FROM v1;
--#
-- source: t/view.test:1552
create view v1 as select t1.a x, t2.a y from t1 join t2 where t1.a=t2.a;
--#
-- source: t/view.test:1553
insert into t3 select x from v1;
--#
-- source: t/view.test:1554
insert into t2 select x from v1;
--#
-- source: t/view.test:1562
CREATE TABLE t1 (col1 int PRIMARY KEY, col2 varchar(10));
--#
-- source: t/view.test:1563
INSERT INTO t1 VALUES(1,'trudy');
--#
-- source: t/view.test:1564
INSERT INTO t1 VALUES(2,'peter');
--#
-- source: t/view.test:1565
INSERT INTO t1 VALUES(3,'sanja');
--#
-- source: t/view.test:1566
INSERT INTO t1 VALUES(4,'monty');
--#
-- source: t/view.test:1567
INSERT INTO t1 VALUES(5,'david');
--#
-- source: t/view.test:1568
INSERT INTO t1 VALUES(6,'kent');
--#
-- source: t/view.test:1569
INSERT INTO t1 VALUES(7,'carsten');
--#
-- source: t/view.test:1570
INSERT INTO t1 VALUES(8,'ranger');
--#
-- source: t/view.test:1571
INSERT INTO t1 VALUES(10,'matt');
--#
-- source: t/view.test:1572
CREATE TABLE t2 (col1 int, col2 int, col3 char(1));
--#
-- source: t/view.test:1573
INSERT INTO t2 VALUES (1,1,'y');
--#
-- source: t/view.test:1574
INSERT INTO t2 VALUES (1,2,'y');
--#
-- source: t/view.test:1575
INSERT INTO t2 VALUES (2,1,'n');
--#
-- source: t/view.test:1576
INSERT INTO t2 VALUES (3,1,'n');
--#
-- source: t/view.test:1577
INSERT INTO t2 VALUES (4,1,'y');
--#
-- source: t/view.test:1578
INSERT INTO t2 VALUES (4,2,'n');
--#
-- source: t/view.test:1579
INSERT INTO t2 VALUES (4,3,'n');
--#
-- source: t/view.test:1580
INSERT INTO t2 VALUES (6,1,'n');
--#
-- source: t/view.test:1581
INSERT INTO t2 VALUES (8,1,'y');
--#
-- source: t/view.test:1586
SELECT a.col1,a.col2,b.col2,b.col3
  FROM t1 a LEFT JOIN t2 b ON a.col1=b.col1
    WHERE b.col2 IS NULL OR
          b.col2=(SELECT MAX(col2) FROM t2 b WHERE b.col1=a.col1);
--#
-- source: t/view.test:1592
SELECT a.col1,a.col2,b.col2,b.col3
  FROM v1 a LEFT JOIN t2 b ON a.col1=b.col1
    WHERE b.col2 IS NULL OR
          b.col2=(SELECT MAX(col2) FROM t2 b WHERE b.col1=a.col1);
--#
-- source: t/view.test:1600
SELECT a.col1,a.col2,b.col2,b.col3
  FROM v2 b RIGHT JOIN v1 a ON a.col1=b.col1
    WHERE b.col2 IS NULL OR
          b.col2=(SELECT MAX(col2) FROM v2 b WHERE b.col1=a.col1);
--#
-- source: t/view.test:1607
SELECT a.col1,a.col2,b.col2,b.col3
  FROM v2 b RIGHT JOIN v1 a ON a.col1=b.col1
    WHERE a.col1 IN (1,5,9) AND
         (b.col2 IS NULL OR
          b.col2=(SELECT MAX(col2) FROM v2 b WHERE b.col1=a.col1));
--#
-- source: t/view.test:1613
CREATE VIEW v3 AS SELECT * FROM t1 WHERE col1 IN (1,5,9);
--#
-- source: t/view.test:1615
SELECT a.col1,a.col2,b.col2,b.col3
  FROM v2 b RIGHT JOIN v3 a ON a.col1=b.col1
    WHERE b.col2 IS NULL OR
          b.col2=(SELECT MAX(col2) FROM v2 b WHERE b.col1=a.col1);
--#
-- source: t/view.test:1627
create table t1 as select 1 A union select 2 union select 3;
--#
-- source: t/view.test:1629
create view v1 as select * from t1 where a in (select * from t2);
--#
-- source: t/view.test:1630
select * from v1 A, v1 B where A.a = B.a;
--#
-- source: t/view.test:1631
create table t3 as select a a,a b from t2;
--#
-- source: t/view.test:1632
create view v2 as select * from t3 where
  a in (select * from t1) or b in (select * from t2);
--#
-- source: t/view.test:1634
select * from v2 A, v2 B where A.a = B.b;
--#
-- source: t/view.test:1644
INSERT INTO t2 VALUES (4), (2);
--#
-- source: t/view.test:1646
CREATE VIEW v1 AS SELECT * FROM t1,t2 WHERE t1.a=t2.b;
--#
-- source: t/view.test:1653
DROP VIEW v2,v1;
--#
-- source: t/view.test:1660
create view v1 as select sum(a) from t1 group by a;
--#
-- source: t/view.test:1662
create procedure p1()
begin
select * from v1;
end//
delimiter ;//
call p1();
call p1();
drop procedure p1;
drop view v1;
drop table t1;




CREATE TABLE t1(a char(2) primary key, b char(2));
CREATE TABLE t2(a char(2), b char(2), index i(a));
INSERT INTO t1 VALUES ('a','1'), ('b','2');
INSERT INTO t2 VALUES ('a','5'), ('a','6'), ('b','5'), ('b','6');
CREATE VIEW v1 AS
  SELECT t1.b as c, t2.b as d FROM t1,t2 WHERE t1.a=t2.a;
SELECT d, c FROM v1 ORDER BY d,c;
DROP VIEW v1;
DROP TABLE t1, t2;



create table t1 (s1 int);
create view  v1 as select sum(distinct s1) from t1;
select * from v1;
drop view v1;
create view  v1 as select avg(distinct s1) from t1;
select * from v1;
drop view v1;
drop table t1;




create view v1 as select cast(1 as decimal);
select * from v1;
drop view v1;




create table t1(f1 int);
create table t2(f2 int);
insert into t1 values(1),(2),(3);
insert into t2 values(1),(2),(3);
create view v1 as select * from t1,t2 where f1=f2;
create table t3 (f1 int, f2 int);
insert into t3 select * from v1 order by 1;
select * from t3;
drop view v1;
drop table t1,t2,t3;





create view v1 as select '\\','\\shazam';
select * from v1;
drop view v1;
create view v1 as select '\'','\shazam';
select * from v1;
drop view v1;

create view v1 as select 'k','K';
select * from v1;
drop view v1;
create table t1 (s1 int);

create view v1 as select s1, 's1' from t1;
select * from v1;
drop view v1;
create view v1 as select 's1', s1 from t1;
select * from v1;
drop view v1;

create view v1 as select 's1', s1, 1 as Name_exp_s1 from t1;
select * from v1;
drop view v1;
create view v1 as select 1 as Name_exp_s1, 's1', s1  from t1;
select * from v1;
drop view v1;

create view v1 as select 1 as s1, 's1', 's1' from t1;
select * from v1;
drop view v1;
create view v1 as select 's1', 's1', 1 as s1 from t1;
select * from v1;
drop view v1;

create view v1 as select s1, 's1', 's1' from t1;
select * from v1;
drop view v1;
create view v1 as select 's1', 's1', s1 from t1;
select * from v1;
drop view v1;


create view v1 as select 1 as s1, 's1', s1 from t1;

create view v1 as select 's1', s1, 1 as s1 from t1;
drop table t1;


create view v1(k, K) as select 1,2;




create view v1 as SELECT TIME_FORMAT(SEC_TO_TIME(3600),'%H:%i') as t;
select * from v1;
drop view v1;




create table t1 (a timestamp default now());
create table t2 (b timestamp default now());
create view v1 as select a,b,t1.a < now() from t1,t2 where t1.a < now();
SHOW CREATE VIEW v1;
drop view v1;
drop table t1, t2;
CREATE TABLE t1 ( a varchar(50) );
CREATE VIEW v1 AS SELECT * FROM t1 WHERE a = CURRENT_USER();
SHOW CREATE VIEW v1;
DROP VIEW v1;
CREATE VIEW v1 AS SELECT * FROM t1 WHERE a = VERSION();
SHOW CREATE VIEW v1;
DROP VIEW v1;
CREATE VIEW v1 AS SELECT * FROM t1 WHERE a = DATABASE();
SHOW CREATE VIEW v1;
DROP VIEW v1;
DROP TABLE t1;




CREATE TABLE t1 (col1 time);
CREATE TABLE t2 (col1 time);
CREATE VIEW v1 AS SELECT CONVERT_TZ(col1,'GMT','MET') FROM t1;
CREATE VIEW v2 AS SELECT CONVERT_TZ(col1,'GMT','MET') FROM t2;
CREATE VIEW v3 AS SELECT CONVERT_TZ(col1,'GMT','MET') FROM t1;
CREATE VIEW v4 AS SELECT CONVERT_TZ(col1,'GMT','MET') FROM t2;
CREATE VIEW v5 AS SELECT CONVERT_TZ(col1,'GMT','MET') FROM t1;
CREATE VIEW v6 AS SELECT CONVERT_TZ(col1,'GMT','MET') FROM t2;
DROP TABLE t1;
CHECK TABLE v1, v2, v3, v4, v5, v6;
drop view v1, v2, v3, v4, v5, v6;
drop table t2;

--disable_warnings
drop function if exists f1;
drop function if exists f2;
--enable_warnings
CREATE TABLE t1 (col1 time);
CREATE TABLE t2 (col1 time);
CREATE TABLE t3 (col1 time);
create function f1 () returns int return (select max(col1) from t1);
create function f2 () returns int return (select max(col1) from t2);
CREATE VIEW v1 AS SELECT f1() FROM t3;
CREATE VIEW v2 AS SELECT f2() FROM t3;
CREATE VIEW v3 AS SELECT f1() FROM t3;
CREATE VIEW v4 AS SELECT f2() FROM t3;
CREATE VIEW v5 AS SELECT f1() FROM t3;
CREATE VIEW v6 AS SELECT f2() FROM t3;
drop function f1;
CHECK TABLE v1, v2, v3, v4, v5, v6;
create function f1 () returns int return (select max(col1) from t1);
DROP TABLE t1;
CHECK TABLE v1, v2, v3, v4, v5, v6;
drop function f1;
drop function f2;
drop view v1, v2, v3, v4, v5, v6;
drop table t2,t3;




create table t1 (f1 date);
insert into t1 values ('2005-01-01'),('2005-02-02');
create view v1 as select * from t1;
select * from v1 where f1='2005.02.02';
select * from v1 where '2005.02.02'=f1;
drop view v1;
drop table t1;




CREATE VIEW v1 AS SELECT SUBSTRING_INDEX("dkjhgd:kjhdjh", ":", 1);
SELECT * FROM v1;
drop view v1;




create table t1 (f59 int, f60 int, f61 int);
insert into t1 values (19,41,32);
create view v1 as select f59, f60 from t1 where f59 in
         (select f59 from t1);

update v1 set f60=2345;

update t1 set f60=(select max(f60) from v1);
drop view v1;
drop table t1;




create table t1 (s1 int);
create view v1 as select var_samp(s1) from t1;
show create view v1;
drop view v1;
drop table t1;






CREATE TABLE t1 (col1 INT NOT NULL, col2 INT NOT NULL);
CREATE VIEW v1 (vcol1) AS SELECT col1 FROM t1;
CREATE VIEW v2 (vcol1) AS SELECT col1 FROM t1 WHERE col2 > 2;

INSERT INTO t1 (col1) VALUES(12);

INSERT INTO v1 (vcol1) VALUES(12);

INSERT INTO v2 (vcol1) VALUES(12);
drop view v2,v1;
drop table t1;





create table t1 (f1 int);
insert into t1 values (1);
create view v1 as select f1 from t1;
select f1 as alias from v1;
drop view v1;
drop table t1;






CREATE TABLE t1 (s1 int, s2 int);
INSERT  INTO t1 VALUES (1,2);
CREATE VIEW v1 AS SELECT s2 AS s1, s1 AS s2 FROM t1;
SELECT * FROM v1;
CREATE PROCEDURE p1 () SELECT * FROM v1;
CALL p1();
ALTER VIEW v1 AS SELECT s1 AS s1, s2 AS s2 FROM t1;
CALL p1();
DROP VIEW v1;
CREATE VIEW v1 AS SELECT s2 AS s1, s1 AS s2 FROM t1;
CALL p1();

DROP PROCEDURE p1;
DROP VIEW v1;
DROP TABLE t1;





create table t1 (f1 int, f2 int);
create view v1 as select f1 as f3, f2 as f1 from t1;
insert into t1 values (1,3),(2,1),(3,2);
select * from v1 order by f1;
drop view v1;
drop table t1;





CREATE TABLE t1 (f1 char);
INSERT INTO t1 VALUES ('A');
CREATE VIEW  v1 AS SELECT * FROM t1;

INSERT INTO t1 VALUES('B');
SELECT * FROM v1;
SELECT * FROM t1;

DROP VIEW v1;
DROP TABLE t1;





CREATE TABLE t1 ( bug_table_seq   INTEGER NOT NULL);
CREATE OR REPLACE VIEW v1 AS SELECT * from t1;
DROP PROCEDURE IF EXISTS p1;
delimiter;
--#
-- source: t/view.test:1964
CREATE PROCEDURE p1 ( )
BEGIN
        DO (SELECT  @next := IFNULL(max(bug_table_seq),0) + 1 FROM v1);
        INSERT INTO t1 VALUES (1);
END //
delimiter ;//
CALL p1();
DROP PROCEDURE p1;
DROP VIEW v1;
DROP TABLE t1;





create table t1(f1 datetime);
insert into t1 values('2005.01.01 12:0:0');
create view v1 as select f1, subtime(f1, '1:1:1') as sb from t1;
select * from v1;
drop view v1;
drop table t1;





CREATE TABLE t1 (
  aid int PRIMARY KEY,
  fn varchar(20) NOT NULL,
  ln varchar(20) NOT NULL
);
CREATE TABLE t2 (
  aid int NOT NULL,
  pid int NOT NULL
);
INSERT INTO t1 VALUES(1,'a','b'), (2,'c','d');
INSERT INTO t2 values (1,1), (2,1), (2,2);

CREATE VIEW v1 AS SELECT t1.*,t2.pid FROM t1,t2 WHERE t1.aid = t2.aid;

SELECT pid,GROUP_CONCAT(CONCAT(fn,' ',ln) ORDER BY 1) FROM t1,t2
  WHERE t1.aid = t2.aid GROUP BY pid;
SELECT pid,GROUP_CONCAT(CONCAT(fn,' ',ln) ORDER BY 1) FROM v1 GROUP BY pid;

DROP VIEW v1;
DROP TABLE t1,t2;






CREATE TABLE t1 (id int PRIMARY KEY, f varchar(255));
CREATE VIEW v1 AS SELECT id, f FROM t1 WHERE id <= 2;
INSERT INTO t1 VALUES (2, 'foo2');
INSERT INTO t1 VALUES (1, 'foo1');

--sorted_result
SELECT * FROM v1;
--sorted_result
SELECT * FROM v1;

DROP VIEW v1;
DROP TABLE t1;






CREATE TABLE t1 (pk int PRIMARY KEY, b int);
CREATE TABLE t2 (pk int PRIMARY KEY, fk int, INDEX idx(fk));
CREATE TABLE t3 (pk int PRIMARY KEY, fk int, INDEX idx(fk));
CREATE TABLE t4 (pk int PRIMARY KEY, fk int, INDEX idx(fk));
CREATE TABLE t5 (pk int PRIMARY KEY, fk int, INDEX idx(fk));
CREATE VIEW v1 AS
  SELECT t1.pk as a FROM t1,t2,t3,t4,t5
    WHERE t1.b IS NULL AND
          t1.pk=t2.fk AND t2.pk=t3.fk AND t3.pk=t4.fk AND t4.pk=t5.fk;

SELECT a FROM v1;

DROP VIEW v1;
DROP TABLE t1,t2,t3,t4,t5;





create view v1 as select timestampdiff(day,'1997-01-01 00:00:00','1997-01-02 00:00:00') as f1;
select * from v1;
drop view v1;




create table t1(a int);
create procedure p1() create view v1 as select * from t1;
drop table t1;

call p1();

call p1();
drop procedure p1;





create table t1 (f1 int);
create table t2 (f1 int);
insert into t1 values (1);
insert into t2 values (2);
create view v1 as select * from t1 union select * from t2 union all select * from t2;
select * from v1;
drop view v1;
drop table t1,t2;






CREATE TEMPORARY TABLE t1 (a int);
CREATE FUNCTION f1 () RETURNS int RETURN (SELECT COUNT(*) FROM t1);

CREATE VIEW v1 AS SELECT f1();

DROP FUNCTION f1;
DROP TABLE t1;





--disable_warnings
DROP TABLE IF EXISTS t1;
DROP VIEW  IF EXISTS v1;
--enable_warnings

CREATE TABLE t1 (f4 CHAR(5));
CREATE VIEW v1 AS SELECT * FROM t1;
DESCRIBE v1;

ALTER TABLE t1 CHANGE COLUMN f4 f4x CHAR(5);
--error ER_VIEW_INVALID
DESCRIBE v1;
DROP TABLE t1;
DROP VIEW v1;





create table t1 (f1 char);
create view v1 as select strcmp(f1,'a') from t1;
select * from v1;
drop view v1;
drop table t1;





create table t1 (f1 int, f2 int,f3 int);
insert into t1 values (1,10,20),(2,0,0);
create view v1 as select * from t1;
--source include/turn_off_only_full_group_by.inc
select if(sum(f1)>1,f2,f3) from v1 group by f1;
--source include/restore_sql_mode_after_turn_off_only_full_group_by.inc
drop view v1;
drop table t1;




--disable_warnings
create table t1 (
  r_object_id char(16) NOT NULL,
  group_name varchar(32) NOT NULL
) engine = InnoDB;

create table t2 (
  r_object_id char(16) NOT NULL,
  i_position int(11) NOT NULL,
  users_names varchar(32) default NULL
) Engine = InnoDB;
--enable_warnings

create view v1 as select r_object_id, group_name from t1;
create view v2 as select r_object_id, i_position, users_names from t2;

create unique index r_object_id on t1(r_object_id);
create index group_name on t1(group_name);
create unique index r_object_id_i_position on t2(r_object_id,i_position);
create index users_names on t2(users_names);

insert into t1 values('120001a080000542','tstgroup1');
insert into t2 values('120001a080000542',-1, 'guser01');
insert into t2 values('120001a080000542',-2, 'guser02');

select v1.r_object_id, v2.users_names from v1, v2
where (v1.group_name='tstgroup1') and v2.r_object_id=v1.r_object_id
order by users_names;

drop view v1, v2;
drop table t1, t2;






create table t1 (s1 int);
create view abc as select * from t1 as abc;
drop table t1;
drop view abc;





create table t1(f1 char(1));
create view v1 as select * from t1;
select * from (select f1 as f2 from v1) v where v.f2='a';
drop view v1;
drop table t1;





create view v1 as SELECT CONVERT_TZ('2004-01-01 12:00:00','GMT','MET');
select * from v1;
drop view v1;






CREATE TABLE t1 (date DATE NOT NULL);
INSERT INTO  t1 VALUES ('2005-09-06');

CREATE VIEW v1 AS SELECT DAYNAME(date) FROM t1;
SHOW CREATE VIEW v1;

CREATE VIEW v2 AS SELECT DAYOFWEEK(date) FROM t1;
SHOW CREATE VIEW v2;

CREATE VIEW v3 AS SELECT WEEKDAY(date) FROM t1;
SHOW CREATE VIEW v3;

SELECT DAYNAME('2005-09-06');
SELECT DAYNAME(date) FROM t1;
SELECT * FROM v1;

SELECT DAYOFWEEK('2005-09-06');
SELECT DAYOFWEEK(date) FROM t1;
SELECT * FROM v2;

SELECT WEEKDAY('2005-09-06');
SELECT WEEKDAY(date) FROM t1;
SELECT * FROM v3;

DROP TABLE t1;
DROP VIEW  v1, v2, v3;






CREATE TABLE t1 ( a int, b int );
INSERT INTO t1 VALUES (1,1),(2,2),(3,3);
CREATE VIEW v1 AS SELECT a,b FROM t1;
SELECT t1.a FROM t1 GROUP BY t1.a HAVING a > 1;
SELECT v1.a FROM v1 GROUP BY v1.a HAVING a > 1;

DROP VIEW v1;
DROP TABLE t1;






CREATE TABLE t1 ( a int, b int );
INSERT INTO t1 VALUES (1,1),(2,2),(3,3);
CREATE VIEW v1 AS SELECT a,b FROM t1;
SELECT t1.a FROM t1 GROUP BY t1.a HAVING t1.a > 1;
SELECT v1.a FROM v1 GROUP BY v1.a HAVING v1.a > 1;
SELECT t_1.a FROM t1 AS t_1 GROUP BY t_1.a HAVING t_1.a IN (1,2,3);
SELECT v_1.a FROM v1 AS v_1 GROUP BY v_1.a HAVING v_1.a IN (1,2,3);

DROP VIEW v1;
DROP TABLE t1;






CREATE TABLE t1 (a INT, b INT, INDEX(a,b));
CREATE TABLE t2 LIKE t1;
CREATE TABLE t3 (a INT);
INSERT INTO t1 VALUES (1,1),(2,2),(3,3);
INSERT INTO t2 VALUES (1,1),(2,2),(3,3);
INSERT INTO t3 VALUES (1),(2),(3);
ANALYZE TABLE t1,t2,t3;
CREATE VIEW v1 AS SELECT t1.* FROM t1,t2 WHERE t1.a=t2.a AND t1.b=t2.b;
CREATE VIEW v2 AS SELECT t3.* FROM t1,t3 WHERE t1.a=t3.a;
--replace_column 10 
EXPLAIN SELECT t1.* FROM t1 JOIN t2 WHERE t1.a=t2.a AND t1.b=t2.b AND t1.a=1;
--replace_column 10 
EXPLAIN SELECT * FROM v1 WHERE a=1;
--replace_column 10 
EXPLAIN SELECT * FROM v2 WHERE a=1;
DROP VIEW v1,v2;
DROP TABLE t1,t2,t3;





create table t1 (f1 int);
create view v1 as select t1.f1 as '123
456' from t1;
select * from v1;
drop view v1;
drop table t1;




create table t1 (f1 int, f2 int);
insert into t1 values(1,1),(1,2),(1,3);
create view v1 as select f1 ,group_concat(f2 order by f2 asc) from t1 group by f1;
create view v2 as select f1 ,group_concat(f2 order by f2 desc) from t1 group by f1;
select * from v1;
select * from v2;
drop view v1,v2;
drop table t1;





create table t1 (x int, y int);
create table t2 (x int, y int, z int);
create table t3 (x int, y int, z int);
create table t4 (x int, y int, z int);

create view v1 as
select t1.x
from (
  (t1 join t2 on ((t1.y = t2.y)))
  join
  (t3 left join t4 on (t3.y = t4.y) and (t3.z = t4.z))
);

prepare stmt1 from "select count(*) from v1 where x = ?";
set @parm1=1;

execute stmt1 using @parm1;
execute stmt1 using @parm1;
drop view v1;
drop table t1,t2,t3,t4;






CREATE TABLE t1(id INT);
CREATE VIEW v1 AS SELECT id FROM t1;

OPTIMIZE TABLE v1;
ANALYZE TABLE v1;
REPAIR TABLE v1;

DROP TABLE t1;
OPTIMIZE TABLE v1;
ANALYZE TABLE v1;
REPAIR TABLE v1;

DROP VIEW v1;






create definer = current_user() sql security invoker view v1 as select 1;
show create view v1;
drop view v1;

create definer = current_user sql security invoker view v1 as select 1;
show create view v1;
drop view v1;





create table t1 (id INT, primary key(id));
insert into t1 values (1),(2);
analyze table t1;
create view v1 as select * from t1;
--replace_column 10 
explain select id from v1 order by id;
drop view v1;
drop table t1;





create table t1(f1 int, f2 int);
insert into t1 values (null, 10), (null,2);
select f1, sum(f2) from t1 group by f1;
create view v1 as select * from t1;
select f1, sum(f2) from v1 group by f1;
drop view v1;
drop table t1;






--disable_warnings
drop procedure if exists p1;
--enable_warnings
delimiter;
--#
-- source: t/view.test:2399
create procedure p1 () deterministic
begin
create view v1 as select 1;
end;
//
delimiter ;//
call p1();
show create view v1;
drop view v1;
drop procedure p1;





CREATE VIEW v1 AS SELECT 42 AS Meaning;
--disable_warnings
DROP FUNCTION IF EXISTS f1;
--enable_warnings
DELIMITER;
--#
-- source: t/view.test:2419
CREATE FUNCTION f1() RETURNS INTEGER
BEGIN
  DECLARE retn INTEGER;
  SELECT Meaning FROM v1 INTO retn;
  RETURN retn;
END
//
DELIMITER ;//
CREATE VIEW v2 AS SELECT f1();
select * from v2;
drop view v2,v1;
drop function f1;





create table t1 (id numeric, warehouse_id numeric);
create view v1 as select id from t1;
create view v2 as
select t1.warehouse_id, v1.id as receipt_id
from t1, v1 where t1.id = v1.id;

insert into t1 (id, warehouse_id) values(3, 2);
insert into t1 (id, warehouse_id) values(4, 2);
insert into t1 (id, warehouse_id) values(5, 1);

select v2.receipt_id as alias1, v2.receipt_id as alias2 from v2
order by v2.receipt_id;

drop view v2, v1;
drop table t1;






CREATE TABLE t1 (a int PRIMARY KEY, b int);
INSERT INTO t1 VALUES (2,20), (3,10), (1,10), (0,30), (5,10);

ANALYZE TABLE t1;

CREATE VIEW v1 AS SELECT * FROM t1;

SELECT MAX(a) FROM t1;
SELECT MAX(a) FROM v1;

EXPLAIN SELECT MAX(a) FROM t1;
EXPLAIN SELECT MAX(a) FROM v1;

SELECT MIN(a) FROM t1;
SELECT MIN(a) FROM v1;

EXPLAIN SELECT MIN(a) FROM t1;
EXPLAIN SELECT MIN(a) FROM v1;

DROP VIEW v1;
DROP TABLE t1;






CREATE TABLE t1 (x varchar(10));
INSERT INTO t1 VALUES (null), ('foo'), ('bar'), (null);
CREATE VIEW v1 AS SELECT * FROM t1;

SELECT IF(x IS NULL, 'blank', 'not blank') FROM v1 GROUP BY x;
SELECT IF(x IS NULL, 'blank', 'not blank') AS x FROM t1 GROUP BY x;
SELECT IF(x IS NULL, 'blank', 'not blank') AS x FROM v1;
SELECT IF(x IS NULL, 'blank', 'not blank') AS y FROM v1 GROUP BY y;
SELECT IF(x IS NULL, 'blank', 'not blank') AS x FROM v1 GROUP BY x;

DROP VIEW v1;
DROP TABLE t1;






delimiter;
--#
-- source: t/view.test:2503
drop table if exists t1;
drop view if exists v1;
create table t1 (id int);
create view v1 as select * from t1;
drop table t1;
show create view v1;
drop view v1;
//
delimiter ;//





create table t1(f1 int, f2 int);
create view v1 as select ta.f1 as a, tb.f1 as b from t1 ta, t1 tb where ta.f1=tb
.f1 and ta.f2=tb.f2;
insert into t1 values(1,1),(2,2);
create view v2 as select * from v1 where a > 1 with local check option;
select * from v2;
update v2 set b=3 where a=2;
select * from v2;
drop view v2, v1;
drop table t1;






CREATE TABLE t1 (a int);
INSERT INTO t1 VALUES (1), (2);

CREATE VIEW v1 AS SELECT SQRT(a) my_sqrt FROM t1;

SELECT my_sqrt FROM v1 ORDER BY my_sqrt;

DROP VIEW v1;
DROP TABLE t1;






CREATE TABLE t1 (id int PRIMARY KEY);
CREATE TABLE t2 (id int PRIMARY KEY);

INSERT INTO t1 VALUES (1), (3);
INSERT INTO t2 VALUES (1), (2), (3);

CREATE VIEW v2 AS SELECT * FROM t2;

SELECT COUNT(*) FROM t1 LEFT JOIN t2 ON t1.id=t2.id;
SELECT * FROM t1 LEFT JOIN t2 ON t1.id=t2.id;

SELECT COUNT(*) FROM t1 LEFT JOIN v2 ON t1.id=v2.id;

DROP VIEW v2;

DROP TABLE t1, t2;







CREATE TABLE t1 (id int NOT NULL PRIMARY KEY,
                 td date DEFAULT NULL, KEY idx(td));

INSERT INTO t1 VALUES
 (1, '2005-01-01'), (2, '2005-01-02'), (3, '2005-01-02'),
 (4, '2005-01-03'), (5, '2005-01-04'), (6, '2005-01-05'),
 (7, '2005-01-05'), (8, '2005-01-05'), (9, '2005-01-06');

CREATE VIEW v1 AS SELECT * FROM t1;

--disable_warnings
--sorted_result
SELECT * FROM t1 WHERE td BETWEEN CAST('2005.01.02' AS DATE) AND CAST('2005.01.04' AS DATE);
--sorted_result
SELECT * FROM v1 WHERE td BETWEEN CAST('2005.01.02' AS DATE) AND CAST('2005.01.04' AS DATE);
--enable_warnings

DROP VIEW v1;
DROP TABLE t1;






create table t1 (a int);
create view v1 as select * from t1;
create view v2 as select * from v1;
drop table t1;
rename table v2 to t1;

select * from v1;
drop view t1, v1;

create table t1 (a int);
delimiter;
--#
-- source: t/view_alias.test:40
CREATE VIEW v1 AS SELECT '0000000000 1111111111 2222222222 3333333333 4444444444 5555555555';
--#
-- source: t/view_alias.test:47
CREATE VIEW v1 AS SELECT 'c1', 'c2 ', ' c3', ' c4 ';
--#
-- source: t/view_alias.test:54
CREATE VIEW v1 AS SELECT 'c1', 'c2 ', ' c3', ' c4 ', 'Name_exp_2';
--#
-- source: t/view_alias.test:61
CREATE VIEW v1 AS SELECT (SELECT ' c1 ');
--#
-- source: t/view_alias.test:71
CREATE VIEW v1 AS SELECT a FROM t1 WHERE EXISTS (SELECT 1 FROM t2 AS b WHERE b.a = 0);
--#
-- source: t/view_alias.test:78
CREATE VIEW v1 AS SELECT a FROM t1 WHERE EXISTS (SELECT a AS alias FROM t1 GROUP BY alias);
--#
-- source: t/view_alias.test:86
CREATE VIEW v1 AS SELECT a FROM t1 WHERE EXISTS (SELECT '  a   ' AS alias FROM t1 GROUP BY alias);
--#
-- source: t/view_alias_bug32695103.test:25
CREATE VIEW v1 AS
SELECT
  GROUPING(a2345678901234567890123456789012345678901234.a),
  GROUPING(a2345678901234567890123456789012345678901234.a),
  GROUPING(a2345678901234567890123456789012345678901234.a)
FROM t1 AS a2345678901234567890123456789012345678901234
GROUP BY a WITH ROLLUP;
--#
-- source: t/view_alias_bug32695103.test:35
CREATE VIEW v2 AS
SELECT
  GROUPING(a2345678901234567890123456789012345678901234xxxxxxxxxxxxxxxx.a),
  GROUPING(a2345678901234567890123456789012345678901234xxxxxxxxxxxxxxxx.a),
  GROUPING(a2345678901234567890123456789012345678901234xxxxxxxxxxxxxxxx.a)
FROM t1 AS a2345678901234567890123456789012345678901234xxxxxxxxxxxxxxxx
GROUP BY a WITH ROLLUP;
--#
-- source: t/view_debug.test:8
CREATE TABLE test.t1(fld1 INT);
--#
-- source: t/view_debug.test:9
CREATE VIEW test.v1 AS SELECT * FROM test.t1;
--#
-- source: t/view_debug.test:11
SET SESSION debug= "+d, inject_error_ha_write_row";
--#
-- source: t/view_debug.test:13
ALTER VIEW test.v1 AS SELECT * FROM test.t1;
--#
-- source: t/view_debug.test:14
SET SESSION debug= "-d, inject_error_ha_write_row";
--#
-- source: t/view_debug.test:22
DROP VIEW test.v1;
--#
-- source: t/view_debug.test:32
CREATE VIEW v1 AS SELECT 1 FROM DUAL;
--#
-- source: t/view_debug.test:33
CREATE TABLE t1(c INT,d INT,KEY(c));
--#
-- source: t/view_debug.test:34
ALTER DEFINER=s@1 VIEW v1 AS SELECT * FROM t1;
--#
-- source: t/view_debug.test:37
SET SESSION DEBUG= "+d,enable_stack_overrun_simulation";
--#
-- source: t/view_debug.test:41
ALTER TABLE t1 KEY_BLOCK_SIZE=8;
--#
-- source: t/view_debug.test:44
SET SESSION DEBUG= "-d,enable_stack_overrun_simulation";
--#
-- source: t/view_grant.test:10
drop view if exists v1,v2,v3;
--#
-- source: t/view_grant.test:15
grant create view on test.* to test@localhost;
--#
-- source: t/view_grant.test:16
show grants for test@localhost;
--#
-- source: t/view_grant.test:17
revoke create view on test.* from test@localhost;
--#
-- source: t/view_grant.test:29
create table mysqltest.t2 (a int, b int);
--#
-- source: t/view_grant.test:31
grant select on mysqltest.t1 to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:32
grant create view,select on test.* to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:38
create definer=root@localhost view v1 as select * from mysqltest.t1;
--#
-- source: t/view_grant.test:39
create view v1 as select * from mysqltest.t1;
--#
-- source: t/view_grant.test:42
alter view v1 as select * from mysqltest.t1;
--#
-- source: t/view_grant.test:44
create or replace view v1 as select * from mysqltest.t1;
--#
-- source: t/view_grant.test:47
create view mysqltest.v2  as select * from mysqltest.t1;
--#
-- source: t/view_grant.test:50
create view v2 as select * from mysqltest.t2;
--#
-- source: t/view_grant.test:56
grant create view,drop,select on test.* to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:67
revoke all privileges on test.* from mysqltest_1@localhost;
--#
-- source: t/view_grant.test:70
drop view test.v1;
--#
-- source: t/view_grant.test:79
create view mysqltest.v1 (c,d) as select a+1,b+1 from mysqltest.t1;
--#
-- source: t/view_grant.test:80
grant select (c) on mysqltest.v1 to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:83
select c from mysqltest.v1;
--#
-- source: t/view_grant.test:86
select d from mysqltest.v1;
--#
-- source: t/view_grant.test:89
revoke all privileges on mysqltest.v1 from mysqltest_1@localhost;
--#
-- source: t/view_grant.test:97
create algorithm=temptable view mysqltest.v1 (c,d) as select a+1,b+1 from mysqltest.t1;
--#
-- source: t/view_grant.test:122
create algorithm=temptable view mysqltest.v2 (c,d) as select a+1,b+1 from mysqltest.t1;
--#
-- source: t/view_grant.test:123
create view mysqltest.v3 (c,d) as select a+1,b+1 from mysqltest.t2;
--#
-- source: t/view_grant.test:124
create algorithm=temptable view mysqltest.v4 (c,d) as select a+1,b+1 from mysqltest.t2;
--#
-- source: t/view_grant.test:126
create view mysqltest.v5 (c,d) as select a+1,b+1 from mysqltest.t1;
--#
-- source: t/view_grant.test:127
grant select on mysqltest.v1 to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:128
grant select on mysqltest.v2 to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:129
grant select on mysqltest.v3 to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:130
grant select on mysqltest.v4 to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:131
grant show view on mysqltest.v5 to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:136
select c from mysqltest.v2;
--#
-- source: t/view_grant.test:137
select c from mysqltest.v3;
--#
-- source: t/view_grant.test:138
select c from mysqltest.v4;
--#
-- source: t/view_grant.test:140
select c from mysqltest.v5;
--#
-- source: t/view_grant.test:142
show columns from mysqltest.v1;
--#
-- source: t/view_grant.test:143
show columns from mysqltest.v2;
--#
-- source: t/view_grant.test:146
explain select c from mysqltest.v1;
--#
-- source: t/view_grant.test:148
show create view mysqltest.v1;
--#
-- source: t/view_grant.test:150
explain select c from mysqltest.v2;
--#
-- source: t/view_grant.test:152
show create view mysqltest.v2;
--#
-- source: t/view_grant.test:154
explain select c from mysqltest.v3;
--#
-- source: t/view_grant.test:156
show create view mysqltest.v3;
--#
-- source: t/view_grant.test:158
explain select c from mysqltest.v4;
--#
-- source: t/view_grant.test:160
show create view mysqltest.v4;
--#
-- source: t/view_grant.test:162
explain select c from mysqltest.v5;
--#
-- source: t/view_grant.test:165
show create view mysqltest.v5;
--#
-- source: t/view_grant.test:167
grant select on mysqltest.v5 to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:179
grant show view on mysqltest.v1 to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:181
revoke select on mysqltest.v5 from mysqltest_1@localhost;
--#
-- source: t/view_grant.test:206
grant show view on mysqltest.* to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:222
revoke all privileges, grant option from mysqltest_1@localhost;
--#
-- source: t/view_grant.test:234
create table mysqltest.t1 (a int, b int, primary key(a));
--#
-- source: t/view_grant.test:235
insert into mysqltest.t1 values (10,2), (20,3), (30,4), (40,5), (50,10);
--#
-- source: t/view_grant.test:236
create table mysqltest.t2 (x int);
--#
-- source: t/view_grant.test:237
insert into mysqltest.t2 values (3), (4), (5), (6);
--#
-- source: t/view_grant.test:238
create view mysqltest.v1 (a,c) as select a, b+1 from mysqltest.t1;
--#
-- source: t/view_grant.test:239
create view mysqltest.v2 (a,c) as select a, b from mysqltest.t1;
--#
-- source: t/view_grant.test:240
create view mysqltest.v3 (a,c) as select a, b+1 from mysqltest.t1;
--#
-- source: t/view_grant.test:242
grant update (a) on mysqltest.v2 to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:243
grant update on mysqltest.v1 to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:249
update t2,v1 set v1.a=v1.a+v1.c where t2.x=v1.c;
--#
-- source: t/view_grant.test:254
update t2,v2 set v2.a=v2.a+v2.c where t2.x=v2.c;
--#
-- source: t/view_grant.test:260
update t2,v2 set v2.c=v2.a+v2.c where t2.x=v2.c;
--#
-- source: t/view_grant.test:262
update v2 set c=a+c;
--#
-- source: t/view_grant.test:265
update t2,v3 set v3.a=v3.a+v3.c where t2.x=v3.c;
--#
-- source: t/view_grant.test:267
update v3 set a=a+c;
--#
-- source: t/view_grant.test:271
REVOKE ALL PRIVILEGES, GRANT OPTION FROM mysqltest_1@localhost;
--#
-- source: t/view_grant.test:281
insert into mysqltest.t1 values (1,2), (2,3), (3,4), (4,5), (5,10);
--#
-- source: t/view_grant.test:285
create view mysqltest.v2 (a,c) as select a, b+1 from mysqltest.t1;
--#
-- source: t/view_grant.test:287
grant delete on mysqltest.v1 to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:295
delete v1 from t2,v1 where t2.x=v1.c;
--#
-- source: t/view_grant.test:299
delete v2 from t2,v2 where t2.x=v2.c;
--#
-- source: t/view_grant.test:315
insert into mysqltest.t1 values (1,2), (2,3);
--#
-- source: t/view_grant.test:316
create table mysqltest.t2 (x int, y int);
--#
-- source: t/view_grant.test:317
insert into mysqltest.t2 values (3,4);
--#
-- source: t/view_grant.test:318
create view mysqltest.v1 (a,c) as select a, b from mysqltest.t1;
--#
-- source: t/view_grant.test:321
grant insert on mysqltest.v1 to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:327
insert into v1 values (5,6);
--#
-- source: t/view_grant.test:329
insert into v1 select x,y from t2;
--#
-- source: t/view_grant.test:333
insert into v2 values (5,6);
--#
-- source: t/view_grant.test:335
insert into v2 select x,y from t2;
--#
-- source: t/view_grant.test:352
grant update(b) on mysqltest.t2 to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:353
grant create view,update on test.* to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:358
create view v2 as select b from mysqltest.t2;
--#
-- source: t/view_grant.test:361
create view mysqltest.v1 as select * from mysqltest.t1;
--#
-- source: t/view_grant.test:364
create view v3 as select a from mysqltest.t2;
--#
-- source: t/view_grant.test:368
create table mysqltest.v3 (b int);
--#
-- source: t/view_grant.test:369
grant create view on mysqltest.v3 to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:370
drop table mysqltest.v3;
--#
-- source: t/view_grant.test:372
create view mysqltest.v3 as select b from mysqltest.t2;
--#
-- source: t/view_grant.test:376
grant create view, update on mysqltest.v3 to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:377
drop view mysqltest.v3;
--#
-- source: t/view_grant.test:384
create view v4 as select b+1 from mysqltest.t2;
--#
-- source: t/view_grant.test:387
grant create view,update,select on test.* to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:393
grant update,select(b) on mysqltest.t2 to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:400
drop view v1,v2,v4;
--#
-- source: t/view_grant.test:407
create table mysqltest.t1 (a int);
--#
-- source: t/view_grant.test:408
grant all privileges on mysqltest.* to mysqltest_1@localhost;
--#
-- source: t/view_grant.test:437
revoke select on mysqltest.t1 from mysqltest_1@localhost;
--#
-- source: t/view_grant.test:457
create function f2 () returns int begin declare v int; select s1 from t2
into v; return v; end//
delimiter ;//
create algorithm=TEMPTABLE view v1 as select f2() from t1;
create algorithm=MERGE view v2 as select f2() from t1;
create algorithm=TEMPTABLE SQL SECURITY INVOKER view v3 as select f2() from t1;
create algorithm=MERGE SQL SECURITY INVOKER view v4 as select f2() from t1;
create SQL SECURITY INVOKER view v5 as select * from v4;
grant select on v1 to mysqltest_1@localhost;
grant select on v2 to mysqltest_1@localhost;
grant select on v3 to mysqltest_1@localhost;
grant select on v4 to mysqltest_1@localhost;
grant select on v5 to mysqltest_1@localhost;

connection user1;
use mysqltest;
select * from v1;
select * from v2;
--error ER_VIEW_INVALID
select * from v3;
--error ER_VIEW_INVALID
select * from v4;
--error ER_VIEW_INVALID
select * from v5;
use test;

connection root;
drop view v1, v2, v3, v4, v5;
drop function f2;
drop table t1, t2;
use test;
REVOKE ALL PRIVILEGES, GRANT OPTION FROM mysqltest_1@localhost;
drop database mysqltest;






connection root;
create database mysqltest;

use mysqltest;
create table t1 (a int);
insert into t1 values (1);
create table t2 (s1 int);
delimiter;
--#
-- source: t/view_myisam.test:14
create table t1 (a int, b char(10)) charset latin1 engine=Myisam;
--#
-- source: t/view_myisam.test:23
select * from v1 order by a,b;
--#
-- source: t/view_myisam.test:33
create table t1 (a int, primary key (a), b int) engine=myisam;
--#
-- source: t/view_myisam.test:34
create table t2 (a int, primary key (a), b int) engine=myisam;
--#
-- source: t/view_myisam.test:54
select * from t1 ;
--#
-- source: t/view_myisam.test:80
select * from v3 ;
--#
-- source: t/view_myisam.test:92
DROP TABLE IF EXISTS t1, t2, t3, table_broken;
--#
-- source: t/view_myisam.test:93
DROP VIEW IF EXISTS view_broken;
--#
-- source: t/view_myisam.test:125
CREATE VIEW view_broken AS SELECT * FROM t1, t2, t3;
--#
-- source: t/view_myisam.test:129
CREATE TABLE table_broken AS SELECT * FROM t1, t2, t3;
--#
-- source: t/view_myisam.test:136
CREATE TABLE t3(c INT);
--#
-- source: t/view_myisam.test:137
CREATE TABLE t4(d INT);
--#
-- source: t/wait_for_disk_space.test:18
CALL mtr.add_suppression('Disk is full writing');
--#
-- source: t/wait_for_disk_space.test:19
CALL mtr.add_suppression('Retry in 60 secs');
--#
-- source: t/wait_for_disk_space.test:22
CREATE TABLE t1 (c1 INT, c2 LONGTEXT) ENGINE=MyISAM;
--#
-- source: t/wait_for_disk_space.test:23
INSERT INTO t1 VALUES (1, REPEAT("a", 8192));
--#
-- source: t/wait_for_disk_space.test:24
INSERT INTO t1 VALUES (2, REPEAT("b", 8192));
--#
-- source: t/wait_for_disk_space.test:25
INSERT INTO t1 VALUES (3, REPEAT("c", 8192));
--#
-- source: t/wait_timeout.test:30
SET SESSION wait_timeout=100;
--#
-- source: t/wait_timeout.test:32
SET @aborted_clients= 0;
--#
-- source: t/wait_timeout.test:70
SELECT 3;
--#
-- source: t/wait_timeout.test:187
SELECT "Check that we don't reconnect with reconnection disabled.";
--#
-- source: t/wait_timeout.test:197
SELECT COUNT(*) > 0 AS EXPECTED_LOG_MESSAGE_FOUND
FROM performance_schema.error_log
WHERE ERROR_CODE = 'MY-015123';
--#
-- source: t/warnings.test:6
set @@session.sql_mode='';
--#
-- source: t/warnings.test:20
create table t2(a int) default charset qwerty;
--#
-- source: t/warnings.test:28
insert ignore into t1 values ("hej");
--#
-- source: t/warnings.test:30
set SQL_WARNINGS=1;
--#
-- source: t/warnings.test:34
set SQL_WARNINGS=0;
--#
-- source: t/warnings.test:41
drop table if exists not_exists_table;
--#
-- source: t/warnings.test:42
show warnings limit 1;
--#
-- source: t/warnings.test:43
drop database if exists not_exists_db;
--#
-- source: t/warnings.test:46
create table if not exists t1(id int);
--#
-- source: t/warnings.test:55
create table t1(a tinyint, b int not null, c date, d char(5));
--#
-- source: t/warnings.test:67
create table t1(a tinyint NOT NULL, b tinyint unsigned, c char(5));
--#
-- source: t/warnings.test:68
insert ignore into t1 values(NULL,100,'mysql'),(10,-1,'mysql ab'),(500,256,'open source'),(20,NULL,'test');
--#
-- source: t/warnings.test:70
alter table t1 modify c char(4);
--#
-- source: t/warnings.test:72
alter table t1 add d char(2);
--#
-- source: t/warnings.test:73
update ignore t1 set a=NULL where a=10;
--#
-- source: t/warnings.test:76
update ignore t1 set c='mysql ab' where c='test';
--#
-- source: t/warnings.test:77
update ignore t1 set d=c;
--#
-- source: t/warnings.test:78
create table t2(a tinyint NOT NULL, b char(3));
--#
-- source: t/warnings.test:79
insert ignore into t2 select b,c from t1;
--#
-- source: t/warnings.test:80
insert ignore into t2(b) values('mysqlab');
--#
-- source: t/warnings.test:83
set sql_warnings=0;
--#
-- source: t/warnings.test:90
create table t1(a char(10));
--#
-- source: t/warnings.test:99
alter table t1 add b char;
--#
-- source: t/warnings.test:100
set max_error_count=10;
--#
-- source: t/warnings.test:101
update ignore t1 set b=a;
--#
-- source: t/warnings.test:107
set max_error_count=0;
--#
-- source: t/warnings.test:108
show variables like 'max_error_count';
--#
-- source: t/warnings.test:109
update ignore t1 set b='hi';
--#
-- source: t/warnings.test:114
set max_error_count=65535;
--#
-- source: t/warnings.test:127
update ignore t1 set a='abc';
--#
-- source: t/warnings.test:128
show warnings limit 2, 1;
--#
-- source: t/warnings.test:129
show warnings limit 0, 10;
--#
-- source: t/warnings.test:130
show warnings limit 9, 1;
--#
-- source: t/warnings.test:131
show warnings limit 10, 1;
--#
-- source: t/warnings.test:132
show warnings limit 9, 2;
--#
-- source: t/warnings.test:133
show warnings limit 0, 0;
--#
-- source: t/warnings.test:135
show warnings limit 0;
--#
-- source: t/warnings.test:136
show warnings limit 1, 0;
--#
-- source: t/warnings.test:139
select * from t1 limit 1, 0;
--#
-- source: t/warnings.test:140
select * from t1 limit 0, 0;
--#
-- source: t/warnings.test:149
CREATE TABLE t1( f1 CHAR(20) );
--#
-- source: t/warnings.test:150
CREATE TABLE t2( f1 CHAR(20), f2 CHAR(25) );
--#
-- source: t/warnings.test:151
CREATE TABLE t3( f1 CHAR(20), f2 CHAR(25), f3 DATE );
--#
-- source: t/warnings.test:153
INSERT INTO t1 VALUES ( 'a`' );
--#
-- source: t/warnings.test:154
INSERT INTO t2 VALUES ( 'a`', 'a`' );
--#
-- source: t/warnings.test:155
INSERT INTO t3 VALUES ( 'a`', 'a`', '1000-01-1' );
--#
-- source: t/warnings.test:158
DROP PROCEDURE IF EXISTS sp2;
--#
-- source: t/warnings.test:159
DROP PROCEDURE IF EXISTS sp3;
--#
-- source: t/warnings.test:162
CREATE PROCEDURE sp1()
BEGIN
   DECLARE x NUMERIC ZEROFILL;
   SELECT f1 INTO x FROM t1 LIMIT 1;
END//
CREATE PROCEDURE sp2()
BEGIN
   DECLARE x NUMERIC ZEROFILL;
   SELECT f1 INTO x FROM t2 LIMIT 1;
END//
CREATE PROCEDURE sp3()
BEGIN
   DECLARE x NUMERIC ZEROFILL;
   SELECT f1 INTO x FROM t3 LIMIT 1;
END//
delimiter ;//
CALL sp1();
CALL sp2();
CALL sp3();

DROP PROCEDURE IF EXISTS sp1;
delimiter;
--#
-- source: t/warnings.test:184
CREATE PROCEDURE sp1()
BEGIN
declare x numeric unsigned zerofill;
SELECT f1 into x from t2 limit 1;
END//
delimiter ;//
CALL sp1();
DROP TABLE t1;
DROP TABLE t2;
DROP TABLE t3;
DROP PROCEDURE sp1;
DROP PROCEDURE sp2;
DROP PROCEDURE sp3;
SET sql_mode = default;





create table t1 (c_char char(255), c_varchar varchar(255), c_tinytext tinytext);
create table t2 (c_tinyblob tinyblob); 
set @c = repeat(' ', 256);
set @q = repeat('q', 256);

set sql_mode = '';

insert into t1 values(@c, @c, @c);
insert into t2 values(@c);
insert into t1 values(@q, @q, @q);
insert into t2 values(@q);

set sql_mode = 'traditional';

insert into t1 values(@c, @c, @c);
--error 1406
insert into t2 values(@c);
--error 1406
insert into t1 values(@q, NULL, NULL);
--error 1406
insert into t1 values(NULL, @q, NULL);
--error 1406
insert into t1 values(NULL, NULL, @q);
--error 1406
insert into t2 values(@q);

drop table t1, t2;




--error ER_BAD_TABLE_ERROR
DROP TABLE t1;
SHOW ERRORS;

--echo End of 5.0 tests





--echo
--echo 
--echo

--disable_warnings
DROP TABLE IF EXISTS t1;
DROP FUNCTION IF EXISTS f1;
--enable_warnings

CREATE TABLE t1(a INT UNIQUE);

delimiter |;

CREATE FUNCTION f1(x INT) RETURNS INT
BEGIN
  INSERT INTO t1 VALUES(x);
  INSERT INTO t1 VALUES(x);
  RETURN x;
END|

delimiter ;|

--echo

--error ER_DUP_ENTRY
SHOW TABLES WHERE f1(11) = 11;

--echo

SHOW WARNINGS;

--echo

DROP TABLE t1;
DROP FUNCTION f1;
--#
-- source: t/warnings_engine_disabled.test:16
create table t1 (id int) engine=FEDERATED;
--#
-- source: t/warnings_engine_disabled.test:18
alter table t1 engine=FEDERATED;
--#
-- source: t/warnings_engine_disabled.test:25
SELECT ENGINE, SUPPORT FROM INFORMATION_SCHEMA.ENGINES WHERE ENGINE='FEDERATED';
--#
-- source: t/warnings_engine_disabled.test:26
SELECT PLUGIN_NAME, PLUGIN_STATUS FROM INFORMATION_SCHEMA.PLUGINS WHERE
PLUGIN_NAME='FEDERATED';
--#
-- source: t/window_bitwise_ops.test:1
SET SESSION windowing_use_high_precision=FALSE;
--#
-- source: t/window_bitwise_ops.test:3
SET SESSION windowing_use_high_precision=TRUE;
--#
-- source: t/window_functions.test:13
select group_concat('3') over ();
--#
-- source: t/window_functions.test:16
CREATE TABLE t(i INT, j INT);
--#
-- source: t/window_functions.test:17
INSERT INTO t VALUES (1,1);
--#
-- source: t/window_functions.test:18
INSERT INTO t VALUES (1,4);
--#
-- source: t/window_functions.test:19
INSERT INTO t VALUES (1,2);
--#
-- source: t/window_functions.test:24
SELECT i, j, SUM(i+j) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t;
--#
-- source: t/window_functions.test:25
SELECT i, j, SUM(i+j) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) foo FROM t;
--#
-- source: t/window_functions.test:26
SELECT i, j, SUM(i+j) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo;
--#
-- source: t/window_functions.test:27
SELECT i, j, SUM(i+j) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo DESC;
--#
-- source: t/window_functions.test:32
SELECT i, j, SUM(i+j) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY NULL DESC;
--#
-- source: t/window_functions.test:43
SELECT i, j, SUM(i+j) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo DESC LIMIT 3;
--#
-- source: t/window_functions.test:45
CREATE TABLE t1 (i INT) ;
--#
-- source: t/window_functions.test:46
INSERT INTO t1 (i) VALUES (1);
--#
-- source: t/window_functions.test:47
INSERT INTO t1 (i) VALUES (2);
--#
-- source: t/window_functions.test:48
INSERT INTO t1 (i) VALUES (3);
--#
-- source: t/window_functions.test:49
INSERT INTO t1 (i) VALUES (4);
--#
-- source: t/window_functions.test:50
INSERT INTO t1 (i) VALUES (5);
--#
-- source: t/window_functions.test:51
SELECT i, SUM(i) OVER (ORDER BY i ROWS BETWEEN 2 PRECEDING AND 2 FOLLOWING) FROM t1 LIMIT 3;
--#
-- source: t/window_functions.test:57
SELECT i, j, SUM(i+j) OVER (ORDER BY j ROWS UNBOUNDED PRECEDING) foo FROM t;
--#
-- source: t/window_functions.test:58
SELECT i, j, SUM(i+j) OVER (ORDER BY j ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo;
--#
-- source: t/window_functions.test:59
SELECT i, j, SUM(i+j) OVER (ORDER BY j ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo DESC;
--#
-- source: t/window_functions.test:61
SELECT i, j, SUM(i+j) OVER (ORDER BY j DESC ROWS UNBOUNDED PRECEDING) foo FROM t;
--#
-- source: t/window_functions.test:63
SELECT i, j, SUM(i+j) OVER (ORDER BY jj DESC ROWS UNBOUNDED PRECEDING) foo FROM t;
--#
-- source: t/window_functions.test:66
CREATE VIEW v AS
SELECT i, j, SUM(i+j) OVER (ORDER BY j DESC ROWS UNBOUNDED PRECEDING) foo FROM t;
--#
-- source: t/window_functions.test:72
SELECT i, j, SUM(i+j) OVER (ORDER BY j DESC ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo;
--#
-- source: t/window_functions.test:73
SELECT i, j, SUM(i+j) OVER (ORDER BY j DESC ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo DESC;
--#
-- source: t/window_functions.test:79
SELECT SUM(i) OVER () FROM t;
--#
-- source: t/window_functions.test:84
CREATE TABLE t(i INT, j INT, k INT);
--#
-- source: t/window_functions.test:85
INSERT INTO t VALUES (1,1,1);
--#
-- source: t/window_functions.test:86
INSERT INTO t VALUES (1,4,1);
--#
-- source: t/window_functions.test:87
INSERT INTO t VALUES (1,2,1);
--#
-- source: t/window_functions.test:89
INSERT INTO t VALUES (1,1,2);
--#
-- source: t/window_functions.test:90
INSERT INTO t VALUES (1,4,2);
--#
-- source: t/window_functions.test:91
INSERT INTO t VALUES (1,2,2);
--#
-- source: t/window_functions.test:93
INSERT INTO t VALUES (1,1,3);
--#
-- source: t/window_functions.test:94
INSERT INTO t VALUES (1,4,3);
--#
-- source: t/window_functions.test:95
INSERT INTO t VALUES (1,2,3);
--#
-- source: t/window_functions.test:97
INSERT INTO t VALUES (1,1,4);
--#
-- source: t/window_functions.test:98
INSERT INTO t VALUES (1,4,4);
--#
-- source: t/window_functions.test:99
INSERT INTO t VALUES (1,2,4);
--#
-- source: t/window_functions.test:107
CREATE TABLE tb(a INT, b INT);
--#
-- source: t/window_functions.test:110
SELECT a, SUM(b) FROM tb GROUP BY a;
--#
-- source: t/window_functions.test:117
SELECT a, SUM(b) OVER () FROM tb GROUP BY a;
--#
-- source: t/window_functions.test:120
SELECT k, SUM(k) OVER (ROWS UNBOUNDED PRECEDING) wf FROM t;
--#
-- source: t/window_functions.test:121
SELECT k, MIN(i), SUM(j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) wf FROM t GROUP BY (k);
--#
-- source: t/window_functions.test:122
SELECT k, MIN(i), SUM(j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) wf FROM t GROUP BY (k) ORDER BY wf DESC;
--#
-- source: t/window_functions.test:124
SELECT k, GROUP_CONCAT(j ORDER BY j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t GROUP BY (k);
--#
-- source: t/window_functions.test:125
SELECT k, AVG(DISTINCT j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t GROUP BY (k);
--#
-- source: t/window_functions.test:126
SELECT k, GROUP_CONCAT(j ORDER BY j), SUM(k+1) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t GROUP BY (k);
--#
-- source: t/window_functions.test:127
SELECT k, GROUP_CONCAT(j ORDER BY j), SUM(k+1) OVER (ORDER BY k DESC ROWS UNBOUNDED PRECEDING) foo FROM t GROUP BY (k);
--#
-- source: t/window_functions.test:130
SELECT i/SUM(j) OVER (PARTITION BY k) AS x FROM t GROUP BY x;
--#
-- source: t/window_functions.test:132
SELECT i/SUM(j) OVER (PARTITION BY kk) AS x FROM t;
--#
-- source: t/window_functions.test:134
SELECT i/SUM(j) OVER (PARTITION BY 1) AS x FROM t;
--#
-- source: t/window_functions.test:136
CREATE TABLE t1 (id INTEGER, sex CHAR(1));
--#
-- source: t/window_functions.test:137
INSERT INTO t1 VALUES (1, 'M');
--#
-- source: t/window_functions.test:138
INSERT INTO t1 VALUES (2, 'F');
--#
-- source: t/window_functions.test:139
INSERT INTO t1 VALUES (3, 'F');
--#
-- source: t/window_functions.test:140
INSERT INTO t1 VALUES (4, 'F');
--#
-- source: t/window_functions.test:141
INSERT INTO t1 VALUES (5, 'M');
--#
-- source: t/window_functions.test:142
INSERT INTO t1 VALUES (10, NULL);
--#
-- source: t/window_functions.test:143
INSERT INTO t1 VALUES (11, NULL);
--#
-- source: t/window_functions.test:145
CREATE TABLE ss(c CHAR(1));
--#
-- source: t/window_functions.test:146
INSERT INTO ss VALUES ('M');
--#
-- source: t/window_functions.test:149
SELECT sex, AVG(id), ROW_NUMBER() OVER w FROM t1
    GROUP BY sex
    WINDOW w AS () ORDER BY sex DESC;
--#
-- source: t/window_functions.test:152
SELECT sex, AVG(id), SUM(AVG(id)) OVER w FROM t1
    GROUP BY sex
    WINDOW w AS (ROWS UNBOUNDED PRECEDING) ORDER BY sex DESC;
--#
-- source: t/window_functions.test:162
PREPARE p FROM "SELECT sex, AVG(id), ROW_NUMBER() OVER w FROM t1
    GROUP BY sex HAVING sex='M' OR sex IS NULL
    WINDOW w AS () ORDER BY sex DESC";
--#
-- source: t/window_functions.test:166
EXECUTE p;
--#
-- source: t/window_functions.test:170
SELECT sex, AVG(id), ROW_NUMBER() OVER w FROM t1
    GROUP BY sex HAVING sex='M' OR sex IS NULL
    WINDOW w AS () ORDER BY sex DESC;
--#
-- source: t/window_functions.test:174
SELECT sex, AVG(id), SUM(AVG(id)) OVER w FROM t1
    GROUP BY sex HAVING sex='M' OR sex='F' OR sex IS NULL
    WINDOW w AS (ROWS UNBOUNDED PRECEDING) ORDER BY sex DESC;
--#
-- source: t/window_functions.test:179
SELECT sex, AVG(id), ROW_NUMBER() OVER w FROM t1
    GROUP BY sex HAVING sex=(SELECT c FROM ss LIMIT 1) OR sex IS NULL
    WINDOW w AS () ORDER BY sex DESC;
--#
-- source: t/window_functions.test:183
SELECT sex, AVG(id), SUM(AVG(id)) OVER w FROM t1
    GROUP BY sex HAVING sex=(SELECT c FROM ss LIMIT 1) OR sex='F' OR sex IS NULL
    WINDOW w AS (ROWS UNBOUNDED PRECEDING) ORDER BY sex DESC;
--#
-- source: t/window_functions.test:189
SELECT sex, AVG(id), NTILE(2) OVER w FROM t1
    GROUP BY sex
    WINDOW w AS (ORDER BY sex) ORDER BY sex DESC;
--#
-- source: t/window_functions.test:193
SELECT sex, AVG(id), SUM(AVG(id)) OVER w, NTILE(2) OVER w FROM t1
    GROUP BY sex
    WINDOW w AS (ORDER BY sex ROWS UNBOUNDED PRECEDING) ORDER BY sex DESC;
--#
-- source: t/window_functions.test:199
SELECT sex, AVG(id), NTILE(2) OVER w FROM t1
    GROUP BY sex HAVING sex=(SELECT c FROM ss LIMIT 1) OR sex IS NULL
    WINDOW w AS (ORDER BY sex) ORDER BY sex DESC;
--#
-- source: t/window_functions.test:202
SELECT sex, AVG(id), SUM(AVG(id)) OVER w, NTILE(2) OVER w FROM t1
    GROUP BY sex HAVING sex=(SELECT c FROM ss LIMIT 1) OR sex='F' OR sex IS NULL
    WINDOW w AS (ORDER BY sex ROWS UNBOUNDED PRECEDING) ORDER BY sex DESC;
--#
-- source: t/window_functions.test:208
SELECT sex, NTILE(2) OVER w, SUM(ASCII(sex)) OVER w s FROM t1
   HAVING sex=(SELECT c FROM ss LIMIT 1)
   WINDOW w AS (ORDER BY sex ROWS UNBOUNDED PRECEDING);
--#
-- source: t/window_functions.test:213
PREPARE p FROM "SELECT sex, AVG(id), SUM(AVG(id)) OVER w, NTILE(2) OVER w FROM t1
    GROUP BY sex HAVING sex=(SELECT c FROM ss LIMIT 1) OR sex='F' OR sex IS NULL
    WINDOW w AS (ORDER BY sex ROWS UNBOUNDED PRECEDING) ORDER BY sex DESC";
--#
-- source: t/window_functions.test:222
SELECT k, MIN(i), SUM(j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) wf FROM t
  GROUP BY (k) WITH ROLLUP;
--#
-- source: t/window_functions.test:224
SELECT    MIN(i), SUM(j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) wf FROM t
  GROUP BY (k) WITH ROLLUP;
--#
-- source: t/window_functions.test:227
SELECT k, MIN(i), SUM(j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) wf FROM t
GROUP BY (k) WITH ROLLUP ORDER BY wf DESC;
--#
-- source: t/window_functions.test:230
SELECT k, MIN(i), SUM(j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) wf FROM t
GROUP BY k,j WITH ROLLUP;
--#
-- source: t/window_functions.test:232
SELECT    MIN(i), SUM(j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) wf FROM t
GROUP BY k,j WITH ROLLUP;
--#
-- source: t/window_functions.test:240
SELECT sex, AVG(id), ROW_NUMBER() OVER w FROM t1
GROUP BY sex WITH ROLLUP WINDOW w AS ();
--#
-- source: t/window_functions.test:242
SELECT sex, AVG(id), ROW_NUMBER() OVER w FROM t1
GROUP BY sex WITH ROLLUP HAVING sex='M' OR sex IS NULL
WINDOW w AS ();
--#
-- source: t/window_functions.test:246
SELECT sex, AVG(id) FROM t1
   GROUP BY sex WITH ROLLUP
   HAVING (sex='M' OR sex IS NULL) AND AVG(id)=3.0
   ORDER BY GROUPING(sex), sex;
--#
-- source: t/window_functions.test:251
SELECT sex, AVG(id), ROW_NUMBER() OVER w FROM t1
   GROUP BY sex WITH ROLLUP
   HAVING (sex='M' OR sex IS NULL) AND AVG(id)=3.0
   WINDOW w AS ();
--#
-- source: t/window_functions.test:259
SELECT id, FIRST_VALUE(id) OVER w first, LAST_VALUE(id) OVER w last, sex FROM t1
   WINDOW w AS (PARTITION BY sex
                ORDER BY id ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:263
SELECT id, FIRST_VALUE(id) OVER w first, LAST_VALUE(id) OVER w last, sex FROM t1
   WINDOW w AS (PARTITION BY sex
                ORDER BY id RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:273
SELECT (SELECT SUM(t_b.a) OVER () FROM t_b WHERE t_b.a = t_a.a) aa, b FROM t_a GROUP BY aa, b;
--#
-- source: t/window_functions.test:291
SELECT sex, COUNT(id) OVER (ORDER BY id RANGE BETWEEN 1 PRECEDING and 2 PRECEDING) FROM t1;
--#
-- source: t/window_functions.test:293
CREATE TABLE t_time(t TIME, ts TIMESTAMP);
--#
-- source: t/window_functions.test:294
INSERT INTO t_time VALUES ('12:30', '2016-07-05 08:30:42');
--#
-- source: t/window_functions.test:296
SELECT t, FIRST_VALUE(t) OVER (ORDER BY t ) FROM t_time;
--#
-- source: t/window_functions.test:319
PREPARE p FROM "SELECT sex, COUNT(id) OVER (ORDER BY id ROWS BETWEEN ? PRECEDING and ? PRECEDING) FROM t1";
--#
-- source: t/window_functions.test:320
SET @p1= 1;
--#
-- source: t/window_functions.test:321
SET @p2= 2;
--#
-- source: t/window_functions.test:323
EXECUTE p USING @p1, @p2;
--#
-- source: t/window_functions.test:325
EXECUTE p USING @p2, @p1;
--#
-- source: t/window_functions.test:328
PREPARE p FROM "SELECT sex, COUNT(id) OVER (ORDER BY id ROWS BETWEEN ? FOLLOWING and ? FOLLOWING) FROM t1";
--#
-- source: t/window_functions.test:338
SET @p1= -1;
--#
-- source: t/window_functions.test:346
PREPARE p FROM "SELECT sex, COUNT(id) OVER (ORDER BY id ROWS ? PRECEDING) FROM t1";
--#
-- source: t/window_functions.test:353
PREPARE p FROM "SELECT sex, COUNT(id) OVER (ORDER BY id RANGE ? PRECEDING) FROM t1";
--#
-- source: t/window_functions.test:354
SET @p1= -0.1;
--#
-- source: t/window_functions.test:359
PREPARE p FROM "SELECT sex, COUNT(id) OVER (ORDER BY id ROWS BETWEEN CURRENT ROW AND ? FOLLOWING) FROM t1";
--#
-- source: t/window_functions.test:366
PREPARE p FROM "SELECT t, FIRST_VALUE(t) OVER (ORDER BY t RANGE INTERVAL ? HOUR PRECEDING) FROM t_time";
--#
-- source: t/window_functions.test:371
PREPARE p FROM "SELECT t, FIRST_VALUE(t) OVER (ORDER BY t RANGE BETWEEN INTERVAL ? HOUR PRECEDING AND INTERVAL ? HOUR PRECEDING) FROM t_time";
--#
-- source: t/window_functions.test:381
PREPARE p FROM "SELECT t, FIRST_VALUE(t) OVER (ORDER BY t RANGE BETWEEN INTERVAL ? HOUR PRECEDING AND INTERVAL ? HOUR_MINUTE PRECEDING) FROM t_time";
--#
-- source: t/window_functions.test:382
SET @p1= '-2:2';
--#
-- source: t/window_functions.test:385
SET @p1= '2:2';
--#
-- source: t/window_functions.test:388
DROP TABLE t, t1, ss, t_time;
--#
-- source: t/window_functions.test:399
CREATE TABLE t2 (user_id INTEGER NOT NULL, date DATE);
--#
-- source: t/window_functions.test:400
INSERT INTO t2 VALUES (1, '2002-06-09');
--#
-- source: t/window_functions.test:401
INSERT INTO t2 VALUES (2, '2002-06-09');
--#
-- source: t/window_functions.test:403
INSERT INTO t2 VALUES (3, '2002-06-09');
--#
-- source: t/window_functions.test:404
INSERT INTO t2 VALUES (4, '2002-06-09');
--#
-- source: t/window_functions.test:406
INSERT INTO t2 VALUES (5, '2002-06-09');
--#
-- source: t/window_functions.test:408
SELECT RANK() OVER (ORDER BY user_id) r FROM t2;
--#
-- source: t/window_functions.test:409
SELECT DENSE_RANK() OVER (ORDER BY user_id) r FROM t2;
--#
-- source: t/window_functions.test:410
SELECT PERCENT_RANK() OVER (ORDER BY user_id) r FROM t2;
--#
-- source: t/window_functions.test:411
SELECT CUME_DIST() OVER (ORDER BY user_id) cd FROM t2;
--#
-- source: t/window_functions.test:414
SELECT RANK() OVER () r FROM t2;
--#
-- source: t/window_functions.test:415
SELECT DENSE_RANK() OVER () r FROM t2;
--#
-- source: t/window_functions.test:416
SELECT PERCENT_RANK() OVER () r FROM t2;
--#
-- source: t/window_functions.test:417
SELECT CUME_DIST() OVER () cd FROM t2;
--#
-- source: t/window_functions.test:419
SELECT sex, SUM(DISTINCT id) AS uids FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex ORDER BY uids;
--#
-- source: t/window_functions.test:423
SELECT id, sex, RANK() OVER (ORDER BY sex) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:424
SELECT id, sex, DENSE_RANK() OVER (ORDER BY sex) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:425
SELECT id, sex, PERCENT_RANK() OVER (ORDER BY sex) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:426
SELECT id, sex, CUME_DIST() OVER (ORDER BY sex) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:429
SELECT sex, RANK() OVER (ORDER BY sex DESC) `rank`, AVG(DISTINCT id) AS uids FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex ORDER BY sex;
--#
-- source: t/window_functions.test:431
SELECT sex, PERCENT_RANK() OVER (ORDER BY sex DESC) `rank`, AVG(DISTINCT id) AS uids FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex ORDER BY sex;
--#
-- source: t/window_functions.test:433
SELECT sex, CUME_DIST() OVER (ORDER BY sex DESC) `cume_dist`, AVG(DISTINCT id) AS uids FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex ORDER BY sex;
--#
-- source: t/window_functions.test:437
SELECT  sex, AVG(id) AS uids, RANK() OVER w `rank` FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex
   WINDOW w AS (ORDER BY AVG(id));
--#
-- source: t/window_functions.test:440
SELECT  sex, AVG(id) AS uids, PERCENT_RANK() OVER w `p_rank` FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex
   WINDOW w AS (ORDER BY AVG(id));
--#
-- source: t/window_functions.test:443
SELECT  sex, AVG(id) AS uids, CUME_DIST() OVER w `c_dist` FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex
   WINDOW w AS (ORDER BY AVG(id));
--#
-- source: t/window_functions.test:448
SELECT  sex, AVG(DISTINCT id) AS uids, RANK() OVER w `rank` FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex
   WINDOW w AS (ORDER BY AVG(DISTINCT id) DESC) ORDER BY sex;
--#
-- source: t/window_functions.test:451
SELECT  sex, AVG(DISTINCT id) AS uids, PERCENT_RANK() OVER w `p_rank` FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex
   WINDOW w AS (ORDER BY AVG(DISTINCT id) DESC) ORDER BY sex;
--#
-- source: t/window_functions.test:454
SELECT  sex, AVG(DISTINCT id) AS uids, CUME_DIST() OVER w `c_dist` FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex
   WINDOW w AS (ORDER BY AVG(DISTINCT id) DESC) ORDER BY sex;
--#
-- source: t/window_functions.test:459
SELECT  sex, AVG(id) AS uids, RANK() OVER w `rank` FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex
   WINDOW w AS (ORDER BY AVG(id) DESC)
   ORDER BY `rank` DESC;
--#
-- source: t/window_functions.test:464
SELECT  sex, AVG(id) AS uids, PERCENT_RANK() OVER w `p_rank`, CUME_DIST() OVER w `c_dist`
   FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex
   WINDOW w AS (ORDER BY AVG(id) DESC)
   ORDER BY `p_rank` DESC;
--#
-- source: t/window_functions.test:474
SELECT id, sex, RANK() OVER w, DENSE_RANK() OVER w FROM t1
   WINDOW w AS (ORDER BY sex) ORDER BY id;
--#
-- source: t/window_functions.test:476
SELECT id, sex, PERCENT_RANK() OVER w, CUME_DIST() OVER w FROM t1
   WINDOW w AS (ORDER BY sex) ORDER BY id;
--#
-- source: t/window_functions.test:478
SELECT id, sex, RANK() OVER (ORDER BY sex DESC) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:479
SELECT id, sex, PERCENT_RANK() OVER (ORDER BY sex DESC) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:480
SELECT id, sex, CUME_DIST() OVER (ORDER BY sex DESC) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:486
SELECT id value,
       SUM(id) OVER (ROWS UNBOUNDED PRECEDING)
       FROM t1 u LEFT JOIN t2 ON t2.user_id = u.id;
--#
-- source: t/window_functions.test:491
SELECT AVG(id) average,
       SUM(AVG(id)) OVER (ORDER BY sex DESC ROWS UNBOUNDED PRECEDING)
       FROM t1 u, t2 WHERE t2.user_id = u.id GROUP BY sex;
--#
-- source: t/window_functions.test:498
SELECT sex, AVG(id), RANK() OVER (ORDER BY AVG(id) DESC) FROM t1 GROUP BY sex ORDER BY sex;
--#
-- source: t/window_functions.test:500
SELECT sex, PERCENT_RANK() OVER (ORDER BY AVG(id) DESC) FROM t1 GROUP BY sex ORDER BY sex;
--#
-- source: t/window_functions.test:501
SELECT sex, CUME_DIST() OVER (ORDER BY AVG(id) DESC) FROM t1 GROUP BY sex ORDER BY sex;
--#
-- source: t/window_functions.test:502
SELECT sex, RANK() OVER (ORDER BY AVG(id) DESC) FROM t1 GROUP BY sex ORDER BY sex;
--#
-- source: t/window_functions.test:508
SELECT          RANK() OVER (ORDER BY AVG(id)) FROM t1;
--#
-- source: t/window_functions.test:509
SELECT          PERCENT_RANK() OVER (ORDER BY AVG(id)) FROM t1;
--#
-- source: t/window_functions.test:510
SELECT          CUME_DIST() OVER (ORDER BY AVG(id)) FROM t1;
--#
-- source: t/window_functions.test:511
SELECT AVG(id), RANK() OVER (ORDER BY AVG(id)) FROM t1;
--#
-- source: t/window_functions.test:512
SELECT AVG(id), PERCENT_RANK() OVER (ORDER BY AVG(id)) FROM t1;
--#
-- source: t/window_functions.test:513
SELECT AVG(id), CUME_DIST() OVER (ORDER BY AVG(id)) FROM t1;
--#
-- source: t/window_functions.test:514
SELECT AVG(id), SUM(AVG(id)) OVER (ORDER BY AVG(id) ROWS UNBOUNDED PRECEDING) FROM t1;
--#
-- source: t/window_functions.test:517
SELECT sex, id, RANK() OVER (PARTITION BY sex ORDER BY id DESC) FROM t1;
--#
-- source: t/window_functions.test:518
SELECT sex, id, PERCENT_RANK() OVER (PARTITION BY sex ORDER BY id DESC) FROM t1;
--#
-- source: t/window_functions.test:519
SELECT sex, id, CUME_DIST() OVER (PARTITION BY sex ORDER BY id DESC) FROM t1;
--#
-- source: t/window_functions.test:520
SELECT sex, id, RANK() OVER (PARTITION BY sex ORDER BY id ASC) FROM t1;
--#
-- source: t/window_functions.test:521
SELECT sex, id, PERCENT_RANK() OVER (PARTITION BY sex ORDER BY id ASC) FROM t1;
--#
-- source: t/window_functions.test:522
SELECT sex, id, CUME_DIST() OVER (PARTITION BY sex ORDER BY id ASC) FROM t1;
--#
-- source: t/window_functions.test:525
SELECT sex, id, SUM(id) OVER w summ, RANK() OVER w `rank` FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ASC ROWS UNBOUNDED PRECEDING);
--#
-- source: t/window_functions.test:527
SELECT sex, id, SUM(id) OVER w summ, PERCENT_RANK() OVER w `p_rank`,
       CUME_DIST() OVER w `c_dist` FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ASC ROWS UNBOUNDED PRECEDING);
--#
-- source: t/window_functions.test:530
SELECT sex, id, SUM(id) OVER w summ, RANK() OVER w `rank` FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ASC ROWS UNBOUNDED PRECEDING) ORDER BY summ;
--#
-- source: t/window_functions.test:532
SELECT sex, id, SUM(id) OVER w summ, PERCENT_RANK() OVER w `p_rank`,
       CUME_DIST() OVER w `c_dist` FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ASC ROWS UNBOUNDED PRECEDING) ORDER BY summ;
--#
-- source: t/window_functions.test:540
SELECT  sex, AVG(DISTINCT id),
             RANK() OVER w `uids`
    FROM t1 u, t2 WHERE t2.user_id = u.id GROUP BY sex
    WINDOW w AS (ORDER BY uids DESC) ORDER BY sex;
--#
-- source: t/window_functions.test:546
SELECT  sex, AVG(DISTINCT id),
             RANK() OVER (ORDER BY uids DESC) `uids`
    FROM t1 u, t2 WHERE t2.user_id = u.id
    GROUP BY sex  ORDER BY sex;
--#
-- source: t/window_functions.test:552
CREATE TABLE t(d decimal(10,2), date DATE);
--#
-- source: t/window_functions.test:554
INSERT INTO t values (10.4, '2002-06-09');
--#
-- source: t/window_functions.test:555
INSERT INTO t values (20.5, '2002-06-09');
--#
-- source: t/window_functions.test:556
INSERT INTO t values (10.4, '2002-06-10');
--#
-- source: t/window_functions.test:557
INSERT INTO t values (3,    '2002-06-09');
--#
-- source: t/window_functions.test:558
INSERT INTO t values (40.2, '2015-08-01');
--#
-- source: t/window_functions.test:559
INSERT INTO t values (40.2, '2002-06-09');
--#
-- source: t/window_functions.test:560
INSERT INTO t values (5,    '2015-08-01');
--#
-- source: t/window_functions.test:562
SELECT * FROM (SELECT  RANK() OVER (ORDER BY d) AS `rank`, d, date FROM t) alias ORDER BY `rank`, d, date;
--#
-- source: t/window_functions.test:563
SELECT * FROM (SELECT  PERCENT_RANK() OVER (ORDER BY d) AS `p_rank`, d, date FROM t) alias ORDER BY `p_rank`, d, date;
--#
-- source: t/window_functions.test:564
SELECT * FROM (SELECT  CUME_DIST() OVER (ORDER BY d) AS `c_dist`, d, date FROM t) alias ORDER BY `c_dist`, d, date;
--#
-- source: t/window_functions.test:565
SELECT * FROM (SELECT RANK() OVER (ORDER BY date) AS `rank`, date, d FROM t) alias ORDER BY `rank`, d DESC;
--#
-- source: t/window_functions.test:566
SELECT * FROM (SELECT PERCENT_RANK() OVER (ORDER BY date) AS `p_rank`, date, d FROM t) alias ORDER BY `p_rank`, d DESC;
--#
-- source: t/window_functions.test:567
SELECT * FROM (SELECT CUME_DIST() OVER (ORDER BY date) AS `c_dist`, date, d FROM t) alias ORDER BY `c_dist`, d DESC;
--#
-- source: t/window_functions.test:573
INSERT INTO t VALUES (1,NULL);
--#
-- source: t/window_functions.test:578
INSERT INTO t VALUES (2,1);
--#
-- source: t/window_functions.test:579
INSERT INTO t VALUES (2,2);
--#
-- source: t/window_functions.test:580
INSERT INTO t VALUES (2,NULL);
--#
-- source: t/window_functions.test:582
SELECT i, j, SUM(j) OVER (PARTITION BY i  ORDER BY j ROWS UNBOUNDED PRECEDING) FROM t;
--#
-- source: t/window_functions.test:584
SELECT SUM(id), SUM(SUM(id)) OVER (ORDER BY sex ROWS UNBOUNDED PRECEDING) FROM t1,t2 WHERE t1.id=t2.user_id GROUP BY sex;
--#
-- source: t/window_functions.test:586
SELECT id, SUM(SUM(id)) OVER (ORDER BY sex ROWS UNBOUNDED PRECEDING) FROM t1,t2 WHERE t1.id=t2.user_id GROUP BY sex;
--#
-- source: t/window_functions.test:588
SELECT SUM(id) OVER (ORDER BY sex ROWS UNBOUNDED PRECEDING) FROM t1,t2 WHERE t1.id=t2.user_id GROUP BY sex;
--#
-- source: t/window_functions.test:590
SELECT RANK() OVER w FROM t1,t2 WHERE t1.id=t2.user_id WINDOW w AS (PARTITION BY id ORDER BY sex);
--#
-- source: t/window_functions.test:591
SELECT PERCENT_RANK() OVER w FROM t1,t2 WHERE t1.id=t2.user_id WINDOW w AS (PARTITION BY id ORDER BY sex);
--#
-- source: t/window_functions.test:592
SELECT CUME_DIST() OVER w FROM t1,t2 WHERE t1.id=t2.user_id WINDOW w AS (PARTITION BY id ORDER BY sex);
--#
-- source: t/window_functions.test:593
SELECT RANK() OVER w FROM (SELECT * FROM t1,t2 WHERE t1.id=t2.user_id) t WINDOW w AS (PARTITION BY id ORDER BY sex);
--#
-- source: t/window_functions.test:594
SELECT PERCENT_RANK() OVER w FROM (SELECT * FROM t1,t2 WHERE t1.id=t2.user_id) t WINDOW w AS (PARTITION BY id ORDER BY sex);
--#
-- source: t/window_functions.test:595
SELECT CUME_DIST() OVER w FROM (SELECT * FROM t1,t2 WHERE t1.id=t2.user_id) t WINDOW w AS (PARTITION BY id ORDER BY sex);
--#
-- source: t/window_functions.test:599
SELECT NTH_VALUE(id, id) OVER w FROM (SELECT * FROM t1,t2 WHERE t1.id=t2.user_id) t WINDOW w AS (PARTITION BY id ORDER BY sex);
--#
-- source: t/window_functions.test:605
SELECT  SUM(id) OVER (PARTITION BY sex ORDER BY id ROWS UNBOUNDED PRECEDING) summ, sex FROM t1;
--#
-- source: t/window_functions.test:607
CREATE TABLE t3(t3_id INT, k INT);
--#
-- source: t/window_functions.test:608
INSERT INTO t3 VALUES (0, 0);
--#
-- source: t/window_functions.test:610
INSERT INTO t3 VALUES (2, 0);
--#
-- source: t/window_functions.test:612
INSERT INTO t3 VALUES (4, 0);
--#
-- source: t/window_functions.test:614
INSERT INTO t3 VALUES (6, 0);
--#
-- source: t/window_functions.test:616
INSERT INTO t3 VALUES (8, 0);
--#
-- source: t/window_functions.test:618
INSERT INTO t3 VALUES (1, 1);
--#
-- source: t/window_functions.test:620
INSERT INTO t3 VALUES (3, 1);
--#
-- source: t/window_functions.test:622
INSERT INTO t3 VALUES (5, 1);
--#
-- source: t/window_functions.test:624
INSERT INTO t3 VALUES (7, 1);
--#
-- source: t/window_functions.test:626
INSERT INTO t3 VALUES (9, 1);
--#
-- source: t/window_functions.test:630
SELECT t3_id, AVG(t3_id) OVER w,
              CUME_DIST() OVER w,
              k FROM t3
       WINDOW w AS (PARTITION BY k ORDER BY t3_id
                    RANGE BETWEEN 4 PRECEDING AND 2 PRECEDING);
--#
-- source: t/window_functions.test:637
SELECT t3_id, SUM(t3_id) OVER w,
              CUME_DIST() OVER w,
              LEAD(t3_id, 2) OVER w `lead2`,
              NTH_VALUE(t3_id, 3) OVER w `nth`,
              k FROM t3
       WINDOW w AS (PARTITION BY k ORDER BY t3_id);
--#
-- source: t/window_functions.test:645
SELECT t3_id, SUM(t3_id) OVER w,
              CUME_DIST() OVER w,
              LEAD(t3_id, 2) OVER w `lead2`,
              NTH_VALUE(t3_id, 3) OVER w `nth`,
              k FROM t3
       WINDOW w AS (PARTITION BY k ORDER BY t3_id RANGE UNBOUNDED PRECEDING);
--#
-- source: t/window_functions.test:653
SELECT t3_id, LAST_VALUE(t3_id) OVER w, k FROM t3
       WINDOW w AS (PARTITION BY k ORDER BY t3_id RANGE UNBOUNDED PRECEDING);
--#
-- source: t/window_functions.test:656
SELECT t3_id, LAST_VALUE(t3_id) OVER w, k FROM t3
       WINDOW w AS (PARTITION BY k ORDER BY t3_id RANGE 2 PRECEDING);
--#
-- source: t/window_functions.test:664
SELECT user_id, ROW_NUMBER() OVER (PARTITION BY user_id) FROM t2 t1;
--#
-- source: t/window_functions.test:667
SELECT * FROM t1,t2 WHERE t1.id=t2.user_id;
--#
-- source: t/window_functions.test:669
SELECT sex, id, date, ROW_NUMBER() OVER w AS row_no, RANK() OVER w AS `rank` FROM t1,t2
       WHERE t1.id=t2.user_id
       WINDOW w AS (PARTITION BY id ORDER BY sex);
--#
-- source: t/window_functions.test:673
SELECT sex, id, date, ROW_NUMBER() OVER w AS row_no, RANK() OVER w AS `rank` FROM t1,t2
       WHERE t1.id=t2.user_id
       WINDOW w AS (PARTITION BY date ORDER BY id);
--#
-- source: t/window_functions.test:678
SELECT CONCAT(ROW_NUMBER() OVER (), 1);
--#
-- source: t/window_functions.test:679
SELECT CONCAT(RANK() OVER (ORDER BY NULL), 1);
--#
-- source: t/window_functions.test:680
SELECT CONCAT(CUME_DIST() OVER (ORDER BY NULL), 1);
--#
-- source: t/window_functions.test:681
SELECT CONCAT(PERCENT_RANK() OVER (ORDER BY NULL), 1);
--#
-- source: t/window_functions.test:682
SELECT CONCAT(NTILE(3) OVER (ORDER BY NULL), 1);
--#
-- source: t/window_functions.test:687
SELECT  date,id, RANK() OVER w AS `rank` FROM t1,t2 WINDOW w AS (PARTITION BY date ORDER BY id);
--#
-- source: t/window_functions.test:688
SELECT * from (SELECT  date,id, RANK() OVER w AS `rank` FROM t1,t2 WINDOW w AS (PARTITION BY date ORDER BY id)) t;
--#
-- source: t/window_functions.test:689
SELECT * from (SELECT  date,id, PERCENT_RANK() OVER w AS `p_rank`, CUME_DIST() OVER w as `c_dist` FROM t1,t2 WINDOW w AS (PARTITION BY date ORDER BY id)) t;
--#
-- source: t/window_functions.test:695
SELECT t.*, SUM(t.`rank`) OVER (ROWS UNBOUNDED PRECEDING) FROM
   (SELECT sex, id, date, ROW_NUMBER() OVER w AS row_no, RANK() OVER w AS `rank` FROM t1,t2
       WHERE t1.id=t2.user_id
       WINDOW w AS (PARTITION BY date ORDER BY id)
   ) AS t;
--#
-- source: t/window_functions.test:701
SELECT t.*, SUM(t.`p_rank`) OVER (ROWS UNBOUNDED PRECEDING) FROM
   (SELECT sex, id, date, ROW_NUMBER() OVER w AS row_no, PERCENT_RANK() OVER w AS `p_rank`,
       CUME_DIST() OVER w as `c_dist` FROM t1,t2
       WHERE t1.id=t2.user_id
       WINDOW w AS (PARTITION BY date ORDER BY id)
   ) AS t;
--#
-- source: t/window_functions.test:710
SELECT t1.*, RANK() OVER (ORDER BY sex), SUM(id) OVER (ORDER BY sex,id ROWS UNBOUNDED PRECEDING) FROM t1;
--#
-- source: t/window_functions.test:711
SELECT t1.*, PERCENT_RANK() OVER (ORDER BY sex), SUM(id) OVER (ORDER BY sex,id ROWS UNBOUNDED PRECEDING) FROM t1;
--#
-- source: t/window_functions.test:712
SELECT t1.*, CUME_DIST() OVER (ORDER BY sex), SUM(id) OVER (ORDER BY sex,id ROWS UNBOUNDED PRECEDING) FROM t1;
--#
-- source: t/window_functions.test:713
SELECT * from (SELECT t1.*, SUM(id) OVER (ROWS UNBOUNDED PRECEDING), RANK() OVER (ORDER BY sex) FROM t1) alias ORDER BY id;
--#
-- source: t/window_functions.test:714
SELECT * from (SELECT t1.*, SUM(id) OVER (ROWS UNBOUNDED PRECEDING), PERCENT_RANK() OVER (ORDER BY sex) FROM t1) alias ORDER BY id;
--#
-- source: t/window_functions.test:715
SELECT * from (SELECT t1.*, SUM(id) OVER (ROWS UNBOUNDED PRECEDING), CUME_DIST() OVER (ORDER BY sex) FROM t1) alias ORDER BY id;
--#
-- source: t/window_functions.test:718
SELECT t1.*, SUM(id) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING),
             RANK() OVER (ORDER BY sex,id),
             ROW_NUMBER() OVER (ORDER BY sex,id)
             FROM t1;
--#
-- source: t/window_functions.test:724
SELECT t1.*, SUM(id) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING),
             PERCENT_RANK() OVER (ORDER BY sex,id),
             CUME_DIST() OVER (ORDER BY sex,id),
             ROW_NUMBER() OVER (ORDER BY sex,id)
             FROM t1;
--#
-- source: t/window_functions.test:731
SELECT t.*, SUM(id + r00 + r01) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING) AS s FROM (
   SELECT t1.*,
       RANK() OVER (ORDER BY sex, id) AS r00,
       RANK() OVER (ORDER BY sex, id DESC) AS r01,
       RANK() OVER (ORDER BY sex, id DESC) AS r02,
       RANK() OVER (PARTITION BY id ORDER BY sex) AS r03,
       RANK() OVER (ORDER BY sex,id) AS r04,
       RANK() OVER (ORDER BY sex,id) AS r05,
       RANK() OVER (ORDER BY sex, id) AS r06,
       RANK() OVER (ORDER BY sex, id) AS r07,
       RANK() OVER (ORDER BY sex, id) AS r08,
       RANK() OVER (ORDER BY sex, id) AS r09,
       RANK() OVER (ORDER BY sex, id) AS r10,
       RANK() OVER (ORDER BY sex, id) AS r11,
       RANK() OVER (ORDER BY sex, id) AS r12,
       RANK() OVER (ORDER BY sex, id) AS r13,
       RANK() OVER (ORDER BY sex, id) AS r14
       FROM t1) t;
--#
-- source: t/window_functions.test:751
SELECT t.*, SUM(id + r00 + r01) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING) AS s FROM (
   SELECT t1.*,
       RANK() OVER (ORDER BY sex, id) AS r00,
       RANK() OVER (ORDER BY sex DESC, id) AS r01,
       RANK() OVER (ORDER BY sex, id DESC) AS r02,
       RANK() OVER (PARTITION BY id ORDER BY sex) AS r03,
       RANK() OVER (ORDER BY sex, id) AS r04,
       RANK() OVER (ORDER BY sex, id) AS r05,
       RANK() OVER (ORDER BY sex, id) AS r06,
       RANK() OVER (ORDER BY sex, id) AS r07,
       RANK() OVER (ORDER BY sex, id) AS r08,
       RANK() OVER (ORDER BY sex, id) AS r09,
       RANK() OVER (ORDER BY sex, id) AS r10,
       RANK() OVER (ORDER BY sex, id) AS r11,
       RANK() OVER (ORDER BY sex, id) AS r12,
       RANK() OVER (ORDER BY sex, id) AS r13,
       RANK() OVER (ORDER BY sex, id) AS r14
       FROM t1 LIMIT 4) t;
--#
-- source: t/window_functions.test:770
SELECT t.*, SUM(id + r00 + r01) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING) AS s FROM (
   SELECT t1.*,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r00,
       PERCENT_RANK() OVER (ORDER BY sex DESC, id) AS r01,
       PERCENT_RANK() OVER (ORDER BY sex, id DESC) AS r02,
       PERCENT_RANK() OVER (PARTITION BY id ORDER BY sex) AS r03,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r04,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r05,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r06,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r07,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r08,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r09,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r10,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r11,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r12,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r13,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r14
       FROM t1) t;
--#
-- source: t/window_functions.test:789
SELECT t.*, SUM(id + r00 + r01) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING) AS s FROM (
   SELECT t1.*,
       CUME_DIST() OVER (ORDER BY sex, id) AS r00,
       CUME_DIST() OVER (ORDER BY sex DESC, id) AS r01,
       CUME_DIST() OVER (ORDER BY sex, id DESC) AS r02,
       CUME_DIST() OVER (PARTITION BY id ORDER BY sex) AS r03,
       CUME_DIST() OVER (ORDER BY sex, id) AS r04,
       CUME_DIST() OVER (ORDER BY sex, id) AS r05,
       CUME_DIST() OVER (ORDER BY sex, id) AS r06,
       CUME_DIST() OVER (ORDER BY sex, id) AS r07,
       CUME_DIST() OVER (ORDER BY sex, id) AS r08,
       CUME_DIST() OVER (ORDER BY sex, id) AS r09,
       CUME_DIST() OVER (ORDER BY sex, id) AS r10,
       CUME_DIST() OVER (ORDER BY sex, id) AS r11,
       CUME_DIST() OVER (ORDER BY sex, id) AS r12,
       CUME_DIST() OVER (ORDER BY sex, id) AS r13,
       CUME_DIST() OVER (ORDER BY sex, id) AS r14
       FROM t1) t;
--#
-- source: t/window_functions.test:809
SELECT t.*, SUM(id + r00 + r01) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING) AS s FROM (
   SELECT t1.*,
       RANK() OVER w00 AS r00,
       RANK() OVER w01 AS r01,
       RANK() OVER w02 AS r02,
       RANK() OVER w03 AS r03,
       RANK() OVER w04 AS r04,
       RANK() OVER w05 AS r05,
       RANK() OVER w06 AS r06,
       RANK() OVER w07 AS r07,
       RANK() OVER w08 AS r08,
       RANK() OVER w09 AS r09,
       RANK() OVER w10 AS r10,
       RANK() OVER w11 AS r11,
       RANK() OVER w12 AS r12,
       RANK() OVER w13 AS r13,
       RANK() OVER w14 AS r14
       FROM t1
       WINDOW w00 AS (ORDER BY sex),
              w01 AS (ORDER BY sex DESC),
              w02 AS (ORDER BY sex, id DESC),
              w03 AS (PARTITION BY id ORDER BY sex),
              w04 AS (ORDER BY sex),
              w05 AS (ORDER BY sex),
              w06 AS (ORDER BY sex),
              w07 AS (ORDER BY sex),
              w08 AS (ORDER BY sex),
              w09 AS (ORDER BY sex),
              w10 AS (ORDER BY sex),
              w11 AS (ORDER BY sex),
              w12 AS (ORDER BY sex),
              w13 AS (ORDER BY sex),
              w14 AS (ORDER BY sex)) t;
--#
-- source: t/window_functions.test:866
SELECT SUM(id) OVER w * 2, AVG(id) OVER w, COUNT(id) OVER w FROM t1
       WINDOW w AS (PARTITION BY sex);
--#
-- source: t/window_functions.test:869
SELECT * FROM (
SELECT id, SUM(id) OVER w, COUNT(*) OVER w, sex FROM t1
       WINDOW w AS (PARTITION BY sex)
       ) alias ORDER BY id;
--#
-- source: t/window_functions.test:874
SELECT SUM(id) OVER w FROM t1 WINDOW w AS (PARTITION BY sex);
--#
-- source: t/window_functions.test:876
SELECT id, SUM(id) OVER w, sex FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:881
CREATE VIEW v AS
SELECT id, SUM(id) OVER w, sex FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:889
SELECT SUM(id) OVER w FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:893
SELECT id, SUM(id) OVER w, sex FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:897
SELECT SUM(id) OVER w, COUNT(*) OVER w FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:901
SELECT id, AVG(id) OVER (ROWS UNBOUNDED PRECEDING) FROM t1;
--#
-- source: t/window_functions.test:903
SELECT id, AVG(id) OVER w, COUNT(id) OVER w FROM t1
       WINDOW w AS (ORDER BY id ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/window_functions.test:907
CREATE TABLE td(d DOUBLE);
--#
-- source: t/window_functions.test:908
INSERT INTO td VALUES (2);
--#
-- source: t/window_functions.test:910
INSERT INTO td VALUES (3);
--#
-- source: t/window_functions.test:911
INSERT INTO td VALUES (1);
--#
-- source: t/window_functions.test:912
INSERT INTO td VALUES (1.2);
--#
-- source: t/window_functions.test:913
INSERT INTO td VALUES (NULL);
--#
-- source: t/window_functions.test:914
SELECT d, SUM(d) OVER (ORDER BY d), AVG(d) OVER (ORDER BY d) FROM td;
--#
-- source: t/window_functions.test:915
SELECT d, SUM(d) OVER (ORDER BY d), AVG(d) OVER () FROM td;
--#
-- source: t/window_functions.test:916
SELECT d, SUM(d) OVER (ORDER BY d), AVG(d) OVER (ORDER BY d ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING) FROM td;
--#
-- source: t/window_functions.test:919
TRUNCATE td;
--#
-- source: t/window_functions.test:920
INSERT INTO td VALUES (1.7976931348623157E+307);
--#
-- source: t/window_functions.test:924
SHOW VARIABLES LIKE 'windowing_use_high_precision';
--#
-- source: t/window_functions.test:925
SELECT d, SUM(d) OVER (ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING) FROM td;
--#
-- source: t/window_functions.test:934
INSERT INTO td VALUES (10);
--#
-- source: t/window_functions.test:938
INSERT INTO td VALUES (4);
--#
-- source: t/window_functions.test:939
INSERT INTO td VALUES (5);
--#
-- source: t/window_functions.test:940
INSERT INTO td VALUES (6);
--#
-- source: t/window_functions.test:941
INSERT INTO td VALUES (7);
--#
-- source: t/window_functions.test:942
INSERT INTO td VALUES (8);
--#
-- source: t/window_functions.test:943
INSERT INTO td VALUES (9);
--#
-- source: t/window_functions.test:944
SELECT d, SUM(d) OVER w, AVG(d) OVER w FROM td
  WINDOW w AS (ORDER BY d RANGE BETWEEN 2 PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:946
SELECT d, SUM(d) OVER w, AVG(d) OVER w FROM td
  WINDOW w AS (ORDER BY d RANGE BETWEEN 2 PRECEDING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:948
SELECT d, SUM(d) OVER w, AVG(d) OVER w FROM td
  WINDOW w AS (ORDER BY d RANGE BETWEEN CURRENT ROW AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:959
INSERT INTO td SELECT * FROM td;
--#
-- source: t/window_functions.test:975
DROP TABLE td;
--#
-- source: t/window_functions.test:983
SELECT id, NTILE(0) OVER w FROM t1 WINDOW w AS ();
--#
-- source: t/window_functions.test:988
PREPARE s FROM
  'SELECT id, NTILE(?) OVER w FROM t1 WINDOW w AS (ORDER BY id)';
--#
-- source: t/window_functions.test:993
EXECUTE s USING @a;
--#
-- source: t/window_functions.test:995
SELECT id, NTILE(@s) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:996
SELECT id, NTILE(1) OVER w FROM t1 WINDOW w AS ();
--#
-- source: t/window_functions.test:997
SELECT id, NTILE(5) OVER w FROM t1 WINDOW w AS ();
--#
-- source: t/window_functions.test:998
SELECT id, NTILE(1) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:999
SELECT id, NTILE(2) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:1000
SELECT id, NTILE(5) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:1001
SELECT id, NTILE(11) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:1003
SELECT id, ROW_NUMBER() OVER w, NTILE(4) OVER w, SUM(id) OVER w FROM t1
    WINDOW w AS (ORDER BY id ROWS 1 PRECEDING);
--#
-- source: t/window_functions.test:1006
DELETE FROM t1 WHERE id=11;
--#
-- source: t/window_functions.test:1007
SELECT id, NTILE(3) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:1010
PREPARE p FROM "SELECT id, NTILE(?) OVER w FROM t1 WINDOW w AS (ORDER BY id)";
--#
-- source: t/window_functions.test:1024
SELECT (ROW_NUMBER() OVER w1 * 5 - 1) DIV (COUNT(*) OVER w2) + 1 AS cnt
    FROM t1 WINDOW w1 AS (ORDER BY id ASC),
                   w2 AS ();
--#
-- source: t/window_functions.test:1028
SELECT  (ROW_NUMBER() OVER w1 * 5 - 1) DIV (COUNT(*) OVER w2) + 1 AS ntile_manually,
        COUNT(*) OVER w3
    FROM t1 WINDOW w1 AS (ORDER BY id ASC),
                   w2 AS (), w3 AS ();
--#
-- source: t/window_functions.test:1034
SELECT id, ROW_NUMBER() OVER w, SUM(id) OVER w, NTILE(5) OVER w FROM t1
    WINDOW w AS (ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND 2 PRECEDING);
--#
-- source: t/window_functions.test:1042
SELECT ROW_NUMBER() OVER w, id, SUM(id) OVER w, sex FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1045
SELECT ROW_NUMBER() OVER w, SUM(id) OVER w FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:1051
SELECT RANK() OVER w, id, SUM(id) OVER w, sex FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id);
--#
-- source: t/window_functions.test:1054
SELECT RANK() OVER w, SUM(id) OVER w FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:1058
SELECT id, sex, SUM(id) OVER w,
                ROW_NUMBER() OVER w,
                RANK() OVER w  FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1063
SELECT id, sex, SUM(id) OVER w,
                ROW_NUMBER() OVER w,
                CUME_DIST() OVER w  FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1076
SELECT id+2, ROW_NUMBER() OVER () FROM t1;
--#
-- source: t/window_functions.test:1078
SELECT id+2, FIRST_VALUE(sex) OVER (ORDER BY sex ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING) FROM t1;
--#
-- source: t/window_functions.test:1081
SELECT id+2, NTILE(2) OVER (ORDER BY sex) FROM t1;
--#
-- source: t/window_functions.test:1082
SELECT NTILE(2) OVER (ORDER BY sex) FROM t1 ORDER BY id+2 DESC;
--#
-- source: t/window_functions.test:1087
INSERT INTO t1 VALUES (NULL, 'M');
--#
-- source: t/window_functions.test:1090
SELECT FIRST_VALUE(6) OVER ();
--#
-- source: t/window_functions.test:1091
SELECT FIRST_VALUE(6.0) OVER ();
--#
-- source: t/window_functions.test:1092
SELECT FIRST_VALUE(CAST(6.0 AS DECIMAL(4,2))) OVER ();
--#
-- source: t/window_functions.test:1093
SELECT FIRST_VALUE('6') OVER ();
--#
-- source: t/window_functions.test:1094
SELECT FIRST_VALUE(NULL) OVER ();
--#
-- source: t/window_functions.test:1095
SELECT FIRST_VALUE(6)    OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1096
SELECT FIRST_VALUE(NULL) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1098
SELECT LAST_VALUE(6)    OVER ();
--#
-- source: t/window_functions.test:1099
SELECT LAST_VALUE(NULL) OVER ();
--#
-- source: t/window_functions.test:1100
SELECT LAST_VALUE(6)    OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1101
SELECT LAST_VALUE(NULL) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1104
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS ();
--#
-- source: t/window_functions.test:1105
select id, FIRST_VALUE(id) OVER (ROWS UNBOUNDED PRECEDING) FROM t1;
--#
-- source: t/window_functions.test:1106
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:1107
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (PARTITION BY sex ORDER BY id);
--#
-- source: t/window_functions.test:1108
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id DESC);
--#
-- source: t/window_functions.test:1109
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id ROWS  2 PRECEDING);
--#
-- source: t/window_functions.test:1110
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id RANGE 2 PRECEDING);
--#
-- source: t/window_functions.test:1111
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1112
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1113
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1114
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1116
CREATE VIEW v AS
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1122
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1123
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id RANGE BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1125
CREATE TABLE td1 (id DOUBLE, sex CHAR(1));
--#
-- source: t/window_functions.test:1126
INSERT INTO td1 SELECT * FROM t1;
--#
-- source: t/window_functions.test:1128
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS ();
--#
-- source: t/window_functions.test:1129
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:1130
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (PARTITION BY sex ORDER BY id);
--#
-- source: t/window_functions.test:1131
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id DESC);
--#
-- source: t/window_functions.test:1132
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id ROWS  2 PRECEDING);
--#
-- source: t/window_functions.test:1133
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id RANGE 2 PRECEDING);
--#
-- source: t/window_functions.test:1134
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1135
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1136
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1137
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1138
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1139
SELECT id, FIRST_VALUE(id) OVER w, CUME_DIST() OVER w FROM td1 WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1140
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id RANGE BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1141
SELECT id, FIRST_VALUE(id) OVER w, CUME_DIST() OVER w FROM td1 WINDOW w AS (ORDER BY id RANGE BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1143
DROP TABLE td1;
--#
-- source: t/window_functions.test:1145
CREATE TABLE td_dec (id DECIMAL(10,2), sex CHAR(1));
--#
-- source: t/window_functions.test:1146
INSERT INTO td_dec SELECT * FROM t1;
--#
-- source: t/window_functions.test:1147
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS ();
--#
-- source: t/window_functions.test:1148
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:1149
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (PARTITION BY sex ORDER BY id);
--#
-- source: t/window_functions.test:1150
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id DESC);
--#
-- source: t/window_functions.test:1151
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id ROWS  2 PRECEDING);
--#
-- source: t/window_functions.test:1152
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id RANGE 2 PRECEDING);
--#
-- source: t/window_functions.test:1153
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1154
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1155
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1156
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1157
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1158
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id RANGE BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1159
DROP TABLE td_dec;
--#
-- source: t/window_functions.test:1161
CREATE TABLE td_str (id VARCHAR(20), sex CHAR(1));
--#
-- source: t/window_functions.test:1162
INSERT INTO td_str SELECT * FROM t1;
--#
-- source: t/window_functions.test:1163
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS ();
--#
-- source: t/window_functions.test:1164
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:1165
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (PARTITION BY sex ORDER BY id);
--#
-- source: t/window_functions.test:1166
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id DESC);
--#
-- source: t/window_functions.test:1167
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id ROWS  2 PRECEDING);
--#
-- source: t/window_functions.test:1169
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id RANGE 2 PRECEDING);
--#
-- source: t/window_functions.test:1170
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1172
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1173
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1174
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1175
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1177
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id RANGE BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1178
DROP TABLE td_str;
--#
-- source: t/window_functions.test:1180
CREATE TABLE t_date(id DATE);
--#
-- source: t/window_functions.test:1181
INSERT INTO t_date VALUES ('2002-06-09');
--#
-- source: t/window_functions.test:1183
INSERT INTO t_date VALUES ('2002-06-10');
--#
-- source: t/window_functions.test:1185
INSERT INTO t_date VALUES ('2015-08-01');
--#
-- source: t/window_functions.test:1189
SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS ();
--#
-- source: t/window_functions.test:1190
SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:1191
SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id DESC);
--#
-- source: t/window_functions.test:1192
SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id ROWS  2 PRECEDING);
--#
-- source: t/window_functions.test:1194
SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1196
SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1197
SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1199
CREATE VIEW v AS
SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1205
SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1214
DROP TABLE t_date;
--#
-- source: t/window_functions.test:1218
INSERT INTO t_time VALUES ('22:30', '2015-07-05 08:30:43');
--#
-- source: t/window_functions.test:1219
INSERT INTO t_time VALUES ('13:30', '2014-07-05 08:30:44');
--#
-- source: t/window_functions.test:1220
INSERT INTO t_time VALUES ('01:30', '2013-07-05 08:30:45');
--#
-- source: t/window_functions.test:1221
INSERT INTO t_time VALUES ('15:30', '2016-08-05 08:31:42');
--#
-- source: t/window_functions.test:1222
INSERT INTO t_time VALUES ('20:30', '2016-09-05 08:32:42');
--#
-- source: t/window_functions.test:1223
INSERT INTO t_time VALUES ('04:30', '2016-10-05 08:33:42');
--#
-- source: t/window_functions.test:1224
INSERT INTO t_time VALUES ('06:30', '2016-11-05 08:34:42');
--#
-- source: t/window_functions.test:1225
INSERT INTO t_time VALUES ('18:30', '2016-07-05 09:30:42');
--#
-- source: t/window_functions.test:1226
INSERT INTO t_time VALUES ('21:30', '2016-07-06 10:30:42');
--#
-- source: t/window_functions.test:1227
INSERT INTO t_time VALUES ('00:30', '2016-07-07 11:30:42');
--#
-- source: t/window_functions.test:1228
INSERT INTO t_time VALUES ('00:31', '2016-07-08 12:30:42');
--#
-- source: t/window_functions.test:1230
CREATE TABLE t_time2(t TIME, ts TIMESTAMP, p INTEGER DEFAULT 1);
--#
-- source: t/window_functions.test:1231
INSERT INTO t_time2(t, ts) SELECT * FROM t_time;
--#
-- source: t/window_functions.test:1232
UPDATE t_time2 SET p=p+1;
--#
-- source: t/window_functions.test:1235
SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS ();
--#
-- source: t/window_functions.test:1236
SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t);
--#
-- source: t/window_functions.test:1237
SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t DESC);
--#
-- source: t/window_functions.test:1238
SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t ROWS  2 PRECEDING);
--#
-- source: t/window_functions.test:1240
SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1242
SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1243
SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1244
SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1247
SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t);
--#
-- source: t/window_functions.test:1248
SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t DESC);
--#
-- source: t/window_functions.test:1249
SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t ROWS  2 PRECEDING);
--#
-- source: t/window_functions.test:1251
SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1253
SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1254
SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1255
SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1258
DROP TABLE t_time, t_time2;
--#
-- source: t/window_functions.test:1267
CREATE TABLE t11 (id INTEGER, sex CHAR(1), p INTEGER DEFAULT 1);
--#
-- source: t/window_functions.test:1268
INSERT INTO t11(id, sex) SELECT * FROM t1;
--#
-- source: t/window_functions.test:1269
UPDATE t11 SET p=p+1;
--#
-- source: t/window_functions.test:1273
CREATE TABLE t22 (user_id INTEGER NOT NULL, date DATE, p INTEGER DEFAULT 1);
--#
-- source: t/window_functions.test:1274
INSERT INTO t22(user_id, date) SELECT * FROM t2;
--#
-- source: t/window_functions.test:1275
UPDATE t22 SET p=p+1;
--#
-- source: t/window_functions.test:1280
SELECT id, SUM(id) OVER (ORDER BY id RANGE 2 PRECEDING) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:1281
SELECT id, SUM(id) OVER (ORDER BY id RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:1282
SELECT id, SUM(id) OVER (ORDER BY id RANGE UNBOUNDED PRECEDING) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:1284
SELECT p, id, SUM(id) OVER (PARTITION BY p ORDER BY id RANGE 2 PRECEDING) FROM t11 ORDER BY p,id;
--#
-- source: t/window_functions.test:1285
SELECT p, id, SUM(id) OVER (PARTITION BY p ORDER BY id RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING) FROM t11 ORDER BY p,id;
--#
-- source: t/window_functions.test:1286
SELECT p, id, SUM(id) OVER (PARTITION BY p ORDER BY id RANGE UNBOUNDED PRECEDING) FROM t11 ORDER BY p,id;
--#
-- source: t/window_functions.test:1290
SELECT user_id, SUM(user_id) OVER w, AVG(user_id) OVER w FROM t2 WINDOW w AS (ORDER BY user_id);
--#
-- source: t/window_functions.test:1292
SELECT p, user_id, SUM(user_id) OVER w, AVG(user_id) OVER w FROM t22 WINDOW w AS (PARTITION BY p ORDER BY user_id) ORDER BY p;
--#
-- source: t/window_functions.test:1298
SELECT user_id, SUM(user_id) OVER w, AVG(user_id) OVER w1 FROM t2
    WINDOW w AS (ORDER BY user_id), w1 AS (ORDER BY user_id);
--#
-- source: t/window_functions.test:1303
SELECT NTILE(5) OVER w, ROW_NUMBER() OVER w, id, SUM(id) OVER w FROM t1
    WINDOW w AS (ORDER BY id DESC RANGE 2 PRECEDING);
--#
-- source: t/window_functions.test:1305
SELECT p, NTILE(5) OVER w, ROW_NUMBER() OVER w, id, SUM(id) OVER w FROM t11
    WINDOW w AS (PARTITION BY p ORDER BY id DESC RANGE 2 PRECEDING);
--#
-- source: t/window_functions.test:1311
update t2 set date=date + user_id;
--#
-- source: t/window_functions.test:1314
SELECT user_id, date, COUNT(*) OVER (ORDER BY date RANGE 1 PRECEDING) FROM t2;
--#
-- source: t/window_functions.test:1316
CREATE TABLE t3(d DOUBLE);
--#
-- source: t/window_functions.test:1317
INSERT INTO t3 VALUES (1.1);
--#
-- source: t/window_functions.test:1318
INSERT INTO t3 VALUES (1.9);
--#
-- source: t/window_functions.test:1319
INSERT INTO t3 VALUES (4.0);
--#
-- source: t/window_functions.test:1320
INSERT INTO t3 VALUES (8.3);
--#
-- source: t/window_functions.test:1321
INSERT INTO t3 VALUES (16.0);
--#
-- source: t/window_functions.test:1322
INSERT INTO t3 VALUES (24.0);
--#
-- source: t/window_functions.test:1323
INSERT INTO t3 VALUES (20.1);
--#
-- source: t/window_functions.test:1324
INSERT INTO t3 VALUES (22.0);
--#
-- source: t/window_functions.test:1325
INSERT INTO t3 VALUES (23.0);
--#
-- source: t/window_functions.test:1327
SELECT d, SUM(d) OVER w, COUNT(*) OVER w FROM t3 WINDOW w AS (ORDER BY d RANGE BETWEEN 2.1 PRECEDING AND 1.1 FOLLOWING);
--#
-- source: t/window_functions.test:1330
CREATE TABLE t4(c VARCHAR(30), i INT, j INT);
--#
-- source: t/window_functions.test:1332
SELECT COUNT(*) OVER (ORDER BY c RANGE 3 PRECEDING) FROM t4;
--#
-- source: t/window_functions.test:1334
SELECT COUNT(*) OVER (ORDER BY i,j RANGE 3 PRECEDING) FROM t4;
--#
-- source: t/window_functions.test:1340
CREATE TABLE tj(j JSON, i INT DEFAULT 7);
--#
-- source: t/window_functions.test:1341
INSERT INTO tj(j) VALUES ('1');
--#
-- source: t/window_functions.test:1342
INSERT INTO tj(j) VALUES ('2');
--#
-- source: t/window_functions.test:1343
INSERT INTO tj(j) VALUES ('3');
--#
-- source: t/window_functions.test:1344
INSERT INTO tj(j) VALUES ('4');
--#
-- source: t/window_functions.test:1345
INSERT INTO tj(j) VALUES ('5');
--#
-- source: t/window_functions.test:1346
INSERT INTO tj(j) VALUES (NULL);
--#
-- source: t/window_functions.test:1347
INSERT INTO tj(j) VALUES ('3.14');
--#
-- source: t/window_functions.test:1348
INSERT INTO tj(j) VALUES ('[1,2,3]');
--#
-- source: t/window_functions.test:1349
SELECT CAST(SUM(j) OVER () AS JSON) FROM tj;
--#
-- source: t/window_functions.test:1355
SELECT DISTINCT i,COUNT(*) OVER () FROM tj;
--#
-- source: t/window_functions.test:1357
SELECT DISTINCT i,NTILE(3) OVER (ORDER BY i), SUM(i) OVER (), COUNT(*) OVER () FROM tj ORDER BY NTILE(3) OVER (ORDER BY i);
--#
-- source: t/window_functions.test:1359
UPDATE tj SET i=i+CASE WHEN JSON_TYPE(j) = 'ARRAY' THEN 1 ELSE j END;
--#
-- source: t/window_functions.test:1360
UPDATE tj SET i=7 where i=8 AND JSON_TYPE(j) != 'ARRAY';
--#
-- source: t/window_functions.test:1362
CREATE TABLE tj2 AS SELECT * FROM tj;
--#
-- source: t/window_functions.test:1363
UPDATE tj2 SET i=MOD(i,3);
--#
-- source: t/window_functions.test:1364
SELECT * FROM tj2;
--#
-- source: t/window_functions.test:1367
SELECT          COUNT(*) OVER (), MOD(SUM(i),2) FROM tj2 GROUP BY i;
--#
-- source: t/window_functions.test:1369
SELECT DISTINCT COUNT(*) OVER (), MOD(SUM(i),2) FROM tj2 GROUP BY i;
--#
-- source: t/window_functions.test:1373
SELECT i, SUM(i) OVER (), MOD(SUM(i),2) FROM tj2 GROUP BY i;
--#
-- source: t/window_functions.test:1375
SELECT i, SUM(SUM(i)) OVER (), SUM(i) OVER (ORDER BY i), MOD(SUM(i),2), SUM(i) FROM tj2 GROUP BY i;
--#
-- source: t/window_functions.test:1377
DROP TABLE tj2;
--#
-- source: t/window_functions.test:1384
SELECT LAST_VALUE(j) OVER w, FIRST_VALUE(j) OVER w FROM tj WINDOW w AS (PARTITION BY i ORDER BY j ROWS UNBOUNDED PRECEDING);
--#
-- source: t/window_functions.test:1386
SELECT i, LAST_VALUE((CAST(j AS UNSIGNED))) OVER w, FIRST_VALUE(CAST(j AS UNSIGNED)) OVER w FROM tj
    WINDOW w AS (PARTITION BY i ORDER BY CAST(j AS UNSIGNED) RANGE UNBOUNDED PRECEDING);
--#
-- source: t/window_functions.test:1390
SELECT j,CAST(SUM(j) OVER (PARTITION BY i) AS JSON), CAST(SUM(j) OVER () AS JSON) FROM tj;
--#
-- source: t/window_functions.test:1392
SELECT j,CAST(SUM(j) OVER (PARTITION BY i ROWS UNBOUNDED PRECEDING) AS JSON), CAST(SUM(j) OVER (PARTITION BY i ROWS UNBOUNDED PRECEDING) AS JSON) FROM tj;
--#
-- source: t/window_functions.test:1395
SELECT i, ROW_NUMBER() OVER () FROM tj UNION ALL SELECT i, ROW_NUMBER() OVER () FROM tj;
--#
-- source: t/window_functions.test:1396
SELECT * FROM (SELECT i, j, ROW_NUMBER() OVER (ORDER BY j) FROM tj UNION SELECT i, j, ROW_NUMBER() OVER (ORDER BY j) FROM tj) alias;
--#
-- source: t/window_functions.test:1400
SELECT i, RANK() OVER (ORDER BY i) FROM tj UNION ALL SELECT i, RANK() OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1401
SELECT i, DENSE_RANK() OVER (ORDER BY i) FROM tj UNION ALL SELECT i, DENSE_RANK() OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1402
SELECT i, CUME_DIST() OVER (ORDER BY i) FROM tj UNION ALL SELECT i, CUME_DIST() OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1403
SELECT i, PERCENT_RANK() OVER (ORDER BY i) FROM tj UNION ALL SELECT i, PERCENT_RANK() OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1404
SELECT i, NTILE(3) OVER (ORDER BY i) FROM tj UNION ALL SELECT i, NTILE(3) OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1405
SELECT i, SUM(i) OVER (ORDER BY i) FROM tj UNION ALL SELECT i, SUM(i) OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1406
SELECT i, NTH_VALUE(i,3) OVER (ORDER BY i) FROM tj UNION ALL SELECT i, NTH_VALUE(i, 3) OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1407
SELECT i, NTH_VALUE(i + 3,3) OVER (ORDER BY i) FROM tj UNION ALL SELECT i, NTH_VALUE(i + 3, 3) OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1408
SELECT i, LEAD(i,3) OVER (ORDER BY i) FROM tj UNION ALL SELECT i, LEAD(i, 3) OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1409
SELECT i, FIRST_VALUE(i) OVER (ORDER BY i) FROM tj UNION ALL SELECT i, FIRST_VALUE(i) OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1410
SELECT i, LAST_VALUE(i) OVER (ORDER BY i) FROM tj UNION ALL SELECT i, LAST_VALUE(i) OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1413
DROP TABLE tj;
--#
-- source: t/window_functions.test:1418
CREATE TABLE tj(j JSON);
--#
-- source: t/window_functions.test:1419
INSERT INTO tj VALUES ('1');
--#
-- source: t/window_functions.test:1420
INSERT INTO tj VALUES ('2');
--#
-- source: t/window_functions.test:1421
INSERT INTO tj VALUES ('3');
--#
-- source: t/window_functions.test:1422
INSERT INTO tj VALUES ('4');
--#
-- source: t/window_functions.test:1423
INSERT INTO tj VALUES ('5');
--#
-- source: t/window_functions.test:1424
INSERT INTO tj VALUES (NULL);
--#
-- source: t/window_functions.test:1425
SELECT j, JSON_TYPE(j), SUM(j) OVER (ORDER BY j ROWS 3 PRECEDING) FROM tj;
--#
-- source: t/window_functions.test:1427
SELECT j, JSON_TYPE(j), SUM(j) OVER (ORDER BY j RANGE 3 PRECEDING) FROM tj;
--#
-- source: t/window_functions.test:1428
INSERT INTO tj VALUES ('3.14');
--#
-- source: t/window_functions.test:1430
INSERT INTO tj VALUES ('[1,2,3]');
--#
-- source: t/window_functions.test:1431
SELECT j,
       JSON_TYPE(j),
       SUM(CASE WHEN JSON_TYPE(j) = 'ARRAY' THEN j->"$[0]" ELSE j END)
         OVER (ORDER BY j ROWS 3 PRECEDING)
  FROM tj;
--#
-- source: t/window_functions.test:1438
CREATE TABLE t5(b BIGINT UNSIGNED);
--#
-- source: t/window_functions.test:1439
INSERT INTO t5 VALUES (1);
--#
-- source: t/window_functions.test:1440
INSERT INTO t5 VALUES (2);
--#
-- source: t/window_functions.test:1441
INSERT INTO t5 VALUES (3);
--#
-- source: t/window_functions.test:1442
INSERT INTO t5 VALUES (4);
--#
-- source: t/window_functions.test:1444
INSERT INTO t5 VALUES (6);
--#
-- source: t/window_functions.test:1447
SELECT b, COUNT(*) OVER (ORDER BY b RANGE BETWEEN 1 FOLLOWING AND  100 FOLLOWING) bb FROM t5;
--#
-- source: t/window_functions.test:1449
CREATE TABLE t6(t TIME, ts TIMESTAMP);
--#
-- source: t/window_functions.test:1450
INSERT INTO t6 VALUES ('12:30', '2016-07-05 08:30:42');
--#
-- source: t/window_functions.test:1451
INSERT INTO t6 VALUES ('22:30', '2015-07-05 08:30:43');
--#
-- source: t/window_functions.test:1452
INSERT INTO t6 VALUES ('13:30', '2014-07-05 08:30:44');
--#
-- source: t/window_functions.test:1453
INSERT INTO t6 VALUES ('01:30', '2013-07-05 08:30:45');
--#
-- source: t/window_functions.test:1454
INSERT INTO t6 VALUES ('15:30', '2016-08-05 08:31:42');
--#
-- source: t/window_functions.test:1455
INSERT INTO t6 VALUES ('20:30', '2016-09-05 08:32:42');
--#
-- source: t/window_functions.test:1456
INSERT INTO t6 VALUES ('04:30', '2016-10-05 08:33:42');
--#
-- source: t/window_functions.test:1457
INSERT INTO t6 VALUES ('06:30', '2016-11-05 08:34:42');
--#
-- source: t/window_functions.test:1458
INSERT INTO t6 VALUES ('18:30', '2016-07-05 09:30:42');
--#
-- source: t/window_functions.test:1459
INSERT INTO t6 VALUES ('21:30', '2016-07-06 10:30:42');
--#
-- source: t/window_functions.test:1460
INSERT INTO t6 VALUES ('00:30', '2016-07-07 11:30:42');
--#
-- source: t/window_functions.test:1461
INSERT INTO t6 VALUES ('00:31', '2016-07-08 12:30:42');
--#
-- source: t/window_functions.test:1480
SELECT t, COUNT(t) OVER w1 FROM t6
    WINDOW w1 AS (),
           w2 AS (w1 PARTITION BY t);
--#
-- source: t/window_functions.test:1485
SELECT t, COUNT(t) OVER w1 FROM t6
    WINDOW w1 AS (ORDER BY t),
           w2 AS (w1 ORDER BY t);
--#
-- source: t/window_functions.test:1513
SELECT id, AVG(id) OVER (PARTITION BY id) summ FROM t1;
--#
-- source: t/window_functions.test:1514
SELECT     AVG(id) OVER (PARTITION BY id) summ FROM t1;
--#
-- source: t/window_functions.test:1516
SELECT id, AVG(id) OVER (PARTITION BY id) summ,
           AVG(id) OVER (PARTITION BY id) summ2 FROM t1;
--#
-- source: t/window_functions.test:1519
SELECT     AVG(id) OVER (PARTITION BY id) summ,
           AVG(id) OVER (PARTITION BY id) summ2 FROM t1;
--#
-- source: t/window_functions.test:1524
INSERT INTO t1 VALUES (NULL, 'F');
--#
-- source: t/window_functions.test:1525
SELECT COUNT(id) OVER w, id, AVG(id) OVER w, SUM(id) OVER w, FIRST_VALUE(id) OVER w FROM t1
  WINDOW w AS (ORDER BY id RANGE 1 PRECEDING);
--#
-- source: t/window_functions.test:1529
CREATE TABLE t1r (id REAL, sex CHAR(1));
--#
-- source: t/window_functions.test:1530
INSERT INTO t1r VALUES (1.0, 'M');
--#
-- source: t/window_functions.test:1531
INSERT INTO t1r VALUES (2.0, 'F');
--#
-- source: t/window_functions.test:1532
INSERT INTO t1r VALUES (3.0, 'F');
--#
-- source: t/window_functions.test:1533
INSERT INTO t1r VALUES (4.0, 'F');
--#
-- source: t/window_functions.test:1534
INSERT INTO t1r VALUES (5.0, 'M');
--#
-- source: t/window_functions.test:1535
INSERT INTO t1r VALUES (10.0, NULL);
--#
-- source: t/window_functions.test:1536
INSERT INTO t1r VALUES (11.0, NULL);
--#
-- source: t/window_functions.test:1538
INSERT INTO t1r VALUES (NULL, 'M');
--#
-- source: t/window_functions.test:1539
INSERT INTO t1r VALUES (NULL, 'F');
--#
-- source: t/window_functions.test:1540
SET windowing_use_high_precision= OFF;
--#
-- source: t/window_functions.test:1541
SELECT COUNT(id) OVER w, id, AVG(id) OVER w, SUM(id) OVER w, FIRST_VALUE(id) OVER w FROM t1r
  WINDOW w AS (ORDER BY id RANGE 1 PRECEDING);
--#
-- source: t/window_functions.test:1543
SET windowing_use_high_precision= ON;
--#
-- source: t/window_functions.test:1544
DROP TABLE t1r;
--#
-- source: t/window_functions.test:1548
SELECT id, count(id) over w, count(*) over w, FIRST_VALUE(id) OVER w FROM t1
  WINDOW w AS (ORDER BY id ASC  RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1551
SELECT id, count(id) over w, count(*) over w, FIRST_VALUE(id) OVER w FROM t1
  WINDOW w AS (ORDER BY id DESC RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1555
DROP TABLE t1, t11, t2, t22, t3, t4, t5, t6, tj;
--#
-- source: t/window_functions.test:1562
INSERT INTO t VALUES (NULL), (NULL), (1), (2), (3), (4), (5);
--#
-- source: t/window_functions.test:1564
SELECT COUNT(*) OVER (ORDER BY i RANGE BETWEEN 1 FOLLOWING AND UNBOUNDED FOLLOWING) FROM t;
--#
-- source: t/window_functions.test:1565
SELECT COUNT(*) OVER (ORDER BY i RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING) FROM t;
--#
-- source: t/window_functions.test:1566
SELECT COUNT(*) OVER (ORDER BY i RANGE BETWEEN 1 PRECEDING AND 2 FOLLOWING) FROM t;
--#
-- source: t/window_functions.test:1567
SELECT COUNT(*) OVER (ORDER BY i RANGE BETWEEN 1 PRECEDING AND UNBOUNDED FOLLOWING) FROM  t;
--#
-- source: t/window_functions.test:1568
SELECT COUNT(*) OVER (ORDER BY i RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING) FROM  t;
