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
-- source: t/grant2.test:354
insert ignore into mysql.user set host='%', user='mysqltest_B';
--#
-- source: t/grant2.test:367
create table mysqltest_1.t1 (i int);
--#
-- source: t/grant2.test:368
insert into mysqltest_1.t1 values (1),(2),(3);
--#
-- source: t/grant2.test:379
drop table mysqltest_1.t1;
--#
-- source: t/grant2.test:395
select host, length(authentication_string) from mysql.user where user like 'mysqltest\_1';
--#
-- source: t/grant2.test:478
create temporary table t1 as select * from mysql.user;
--#
-- source: t/grant2.test:479
delete from mysql.user where host='localhost';
--#
-- source: t/grant2.test:480
INSERT INTO mysql.user (host, user) VALUES
('%','mysqltest_1');
--#
-- source: t/grant2.test:482
INSERT INTO mysql.db (host, db, user, select_priv) VALUES
('%','TESTDB','mysqltest_1','Y');
--#
-- source: t/grant2.test:497
delete from mysql.user;
--#
-- source: t/grant2.test:498
delete from mysql.db where host='%' and user='mysqltest_1' and db='TESTDB';
--#
-- source: t/grant2.test:499
insert into mysql.user select * from t1;
--#
-- source: t/grant2.test:516
CREATE TABLE t2 (s1 INT);
--#
-- source: t/grant3.test:58
SELECT user, host FROM mysql.user where user = 'CUser' order by 1,2;
--#
-- source: t/grant3.test:59
SELECT user, host, db, select_priv FROM mysql.db where user = 'CUser' order by 1,2;
--#
-- source: t/grant3.test:85
SELECT user, host, db, Table_name, Table_priv, Column_priv FROM mysql.tables_priv where user = 'CUser' order by 1,2;
--#
-- source: t/grant3.test:138
SELECT user, host FROM mysql.user where user = 'CUser2' order by 1,2;
--#
-- source: t/grant3.test:139
SELECT user, host, db, select_priv FROM mysql.db where user = 'CUser2' order by 1,2;
--#
-- source: t/grant3.test:164
CREATE TABLE mysqltest_1.t1 (a INT);
--#
-- source: t/grant3.test:174
SELECT * FROM mysqltest_1.t1;
--#
-- source: t/grant3.test:187
CREATE TABLE temp.t1(a INT, b VARCHAR(10));
--#
-- source: t/grant3.test:188
INSERT INTO temp.t1 VALUES(1, 'name1');
--#
-- source: t/grant3.test:189
INSERT INTO temp.t1 VALUES(2, 'name2');
--#
-- source: t/grant3.test:190
INSERT INTO temp.t1 VALUES(3, 'name3');
--#
-- source: t/grant3.test:205
SELECT a FROM temp.t1;
--#
-- source: t/grant3.test:210
SELECT b FROM temp.t1;
--#
-- source: t/grant4.test:7
create table t_column_priv_only (a int, b int);
--#
-- source: t/grant4.test:8
create table t_select_priv like t_column_priv_only;
--#
-- source: t/grant4.test:9
create table t_no_priv like t_column_priv_only;
--#
-- source: t/grant4.test:25
insert into mysqltest_db1.t_column_priv_only (a) VALUES (1);
--#
-- source: t/grant4.test:31
select column_name as 'Field',column_type as 'Type',is_nullable as 'Null',column_key as 'Key',column_default as 'Default',extra as 'Extra' from information_schema.columns where table_schema='mysqltest_db1' and table_name='t_column_priv_only';
--#
-- source: t/grant4.test:39
select column_name as 'Field',column_type as 'Type',is_nullable as 'Null',column_key as 'Key',column_default as 'Default',extra as 'Extra' from information_schema.columns where table_schema='mysqltest_db1' and table_name='t_no_priv';
--#
-- source: t/grant4.test:44
create table test.t_no_priv like mysqltest_db1.column_priv_only;
--#
-- source: t/grant4.test:49
select * from mysqltest_db1.t_column_priv_only;
--#
-- source: t/grant4.test:68
drop table if exists test.t_duplicated;
--#
-- source: t/grant4.test:70
create table test.t_duplicated like mysqltest_db1.t_select_priv;
--#
-- source: t/grant4.test:71
drop table test.t_duplicated;
--#
-- source: t/grant4.test:89
CREATE TABLE t5 (s1 INT);
--#
-- source: t/grant4.test:90
CREATE INDEX i ON t5 (s1);
--#
-- source: t/grant4.test:91
CREATE TABLE t6 (s1 INT, s2 INT);
--#
-- source: t/grant4.test:92
CREATE VIEW v5 AS SELECT * FROM t5;
--#
-- source: t/grant4.test:93
CREATE VIEW v6 AS SELECT * FROM t6;
--#
-- source: t/grant4.test:94
CREATE VIEW v2 AS SELECT * FROM t_select_priv;
--#
-- source: t/grant4.test:95
CREATE VIEW v3 AS SELECT * FROM t_select_priv;
--#
-- source: t/grant4.test:96
CREATE INDEX i ON t6 (s1);
--#
-- source: t/grant4.test:107
SELECT * FROM INFORMATION_SCHEMA.STATISTICS WHERE table_name='t5';
--#
-- source: t/grant4.test:156
CREATE TEMPORARY TABLE save_user AS SELECT * FROM mysql.user;
--#
-- source: t/grant4.test:157
CREATE TEMPORARY TABLE save_role_edges AS SELECT * FROM mysql.role_edges;
--#
-- source: t/grant4.test:160
INSERT INTO mysql.user(user,plugin,ssl_cipher,x509_issuer,x509_subject) VALUES ('foo','bar','','',''),('bar','bar','','',''),('baz','bar','','','');
--#
-- source: t/grant4.test:165
UPDATE mysql.user SET plugin='';
--#
-- source: t/grant4.test:171
DELETE FROM mysql.user;
--#
-- source: t/grant4.test:172
INSERT INTO mysql.user SELECT * FROM save_user;
--#
-- source: t/grant4.test:173
DELETE FROM mysql.role_edges;
--#
-- source: t/grant4.test:174
INSERT INTO mysql.role_edges SELECT * FROM save_role_edges;
--#
-- source: t/grant4_myisam.test:24
create table mysqltest_db1.t1 (a int, key(a)) engine=myisam;
--#
-- source: t/grant4_myisam.test:25
create table mysqltest_db1.t2 (b int);
--#
-- source: t/grant4_myisam.test:26
insert into mysqltest_db1.t1 values (1), (2);
--#
-- source: t/grant4_myisam.test:27
insert into mysqltest_db1.t2 values (1);
--#
-- source: t/grant_alter_user.test:37
ssl_cipher,x509_issuer,x509_subject,password_expired,password_lifetime FROM mysql.user WHERE USER='u7';
--#
-- source: t/grant_alter_user.test:68
password_expired,password_lifetime FROM mysql.user WHERE USER='u14';
--#
-- source: t/grant_alter_user.test:84
max_questions,max_user_connections,password_expired,password_lifetime
       FROM mysql.user WHERE USER BETWEEN 'u18' AND 'u21' ORDER BY User;
--#
-- source: t/grant_alter_user.test:99
plugin,password_expired,
password_lifetime
FROM mysql.user WHERE USER='u1';
--#
-- source: t/grant_alter_user.test:113
plugin,password_expired,
password_lifetime FROM mysql.user WHERE USER='u2';
--#
-- source: t/grant_alter_user.test:124
plugin,password_expired,
password_lifetime FROM mysql.user WHERE USER='u3';
--#
-- source: t/grant_alter_user.test:134
plugin,password_expired,
password_lifetime FROM mysql.user WHERE USER='u4';
--#
-- source: t/grant_alter_user.test:146
plugin,password_expired,
password_lifetime FROM mysql.user WHERE USER='u5';
--#
-- source: t/grant_alter_user.test:157
plugin,password_expired,
password_lifetime FROM mysql.user WHERE USER='u6';
--#
-- source: t/grant_alter_user.test:168
plugin,password_expired,
password_lifetime FROM mysql.user WHERE USER='u7';
--#
-- source: t/grant_alter_user.test:180
plugin,password_expired,
password_lifetime FROM mysql.user WHERE USER='u8';
--#
-- source: t/grant_alter_user.test:192
plugin,password_expired,
password_lifetime FROM mysql.user WHERE USER='u9';
--#
-- source: t/grant_alter_user.test:205
plugin,password_expired,
password_lifetime FROM mysql.user WHERE USER='u10';
--#
-- source: t/grant_alter_user.test:226
plugin,password_expired,
password_lifetime FROM mysql.user WHERE USER='u13';
--#
-- source: t/grant_alter_user.test:236
plugin,password_expired,max_user_connections,
password_lifetime FROM mysql.user WHERE USER='u14';
--#
-- source: t/grant_alter_user.test:248
plugin,password_expired,
password_lifetime FROM mysql.user
WHERE USER BETWEEN 'u15' AND 'u17' order by 1;
--#
-- source: t/grant_alter_user.test:268
plugin,password_expired,max_user_connections,
max_questions,password_lifetime FROM mysql.user
WHERE USER BETWEEN 'u18' AND 'u21' order by 1;
--#
-- source: t/grant_alter_user.test:292
SELECT password_lifetime FROM mysql.user where user='u1';
--#
-- source: t/grant_alter_user.test:297
SELECT password_expired,password_lifetime FROM mysql.user where user='u1';
--#
-- source: t/grant_alter_user.test:309
SELECT password_expired FROM mysql.user where user='u1';
--#
-- source: t/grant_alter_user.test:380
ALTER USER USER() IDENTIFIED WITH 'sha256_password';
--#
-- source: t/grant_alter_user.test:382
ALTER USER USER() IDENTIFIED BY 'def', u2@localhost PASSWORD EXPIRE;
--#
-- source: t/grant_alter_user.test:384
ALTER USER USER() IDENTIFIED BY 'def' PASSWORD EXPIRE;
--#
-- source: t/grant_alter_user.test:386
ALTER USER ;
--#
-- source: t/grant_alter_user.test:622
ALTER USER u1 IDENTIFIED BY PASSWORD '*67092806AE91BFB6BE72DE6C7BE2B7CCA8CFA9DF';
--#
-- source: t/grant_alter_user.test:625
ALTER USER u1 IDENTIFIED BY PASSWORD '*67092806AE91BFB6BE72DE6C7BE2B7CCA8CFA9DF'
      PASSWORD EXPIRE;
--#
-- source: t/grant_alter_user.test:629
ALTER USER u1 IDENTIFIED BY PASSWORD '*67092806AE91BFB6BE72DE6C7BE2B7CCA8CFA9DF'
      WITH MAX_QUERIES_PER_HOUR 2 MAX_USER_CONNECTIONS 2;
--#
-- source: t/grant_alter_user.test:633
ALTER USER u1 IDENTIFIED BY PASSWORD '*67092806AE91BFB6BE72DE6C7BE2B7CCA8CFA9DF'
      REQUIRE CIPHER "ECDHE-RSA-AES128-GCM-SHA256" AND
      SUBJECT "/C=SE/ST=Stockholm/L=Stockholm/O=Oracle/OU=MySQL/CN=Client";
--#
-- source: t/grant_alter_user.test:638
ALTER USER u1 IDENTIFIED BY PASSWORD '*67092806AE91BFB6BE72DE6C7BE2B7CCA8CFA9DF'
      PASSWORD EXPIRE DEFAULT;
--#
-- source: t/grant_alter_user_qa.test:34
CREATE USER user3@%;
--#
-- source: t/grant_alter_user_qa.test:38
CREATE USER user3@localhost BY 'auth_string' WITH 'sha_256_password';
--#
-- source: t/grant_alter_user_qa.test:63
CREATE USER user5@localhost IDENTIFIED  AS 'auth_string';
--#
-- source: t/grant_alter_user_qa.test:104
password_lifetime FROM mysql.user WHERE USER='user8';
--#
-- source: t/grant_alter_user_qa.test:115
password_expired FROM mysql.user WHERE USER='tu1';
--#
-- source: t/grant_alter_user_qa.test:149
x509_issuer,x509_subject FROM mysql.user WHERE USER='u7';
--#
-- source: t/grant_alter_user_qa.test:155
x509_subject,password_expired,password_lifetime FROM mysql.user WHERE USER='u8';
--#
-- source: t/grant_alter_user_qa.test:165
x509_issuer,x509_subject FROM mysql.user WHERE USER='u9';
--#
-- source: t/grant_alter_user_qa.test:173
x509_subject,password_expired,password_lifetime FROM mysql.user WHERE USER='u10';
--#
-- source: t/grant_alter_user_qa.test:187
x509_subject,max_questions,max_user_connections FROM mysql.user WHERE USER='tu6';
--#
-- source: t/grant_alter_user_qa.test:196
password_expired,password_lifetime FROM mysql.user WHERE USER='u12';
--#
-- source: t/grant_alter_user_qa.test:212
plugin,password_expired,password_lifetime
FROM mysql.user WHERE USER='u15';
--#
-- source: t/grant_alter_user_qa.test:215
plugin,password_expired,password_lifetime
FROM mysql.user WHERE USER='u16';
--#
-- source: t/grant_alter_user_qa.test:218
plugin,password_expired,password_lifetime
FROM mysql.user WHERE USER='u17';
--#
-- source: t/grant_alter_user_qa.test:230
x509_issuer,x509_subject,max_questions,max_user_connections,password_expired,
password_lifetime FROM mysql.user WHERE USER='u18';
--#
-- source: t/grant_alter_user_qa.test:233
x509_issuer,x509_subject,max_questions,max_user_connections,password_expired,
password_lifetime FROM mysql.user WHERE USER='u19';
--#
-- source: t/grant_alter_user_qa.test:236
x509_issuer,x509_subject,max_questions,max_user_connections,password_expired,
password_lifetime FROM mysql.user WHERE USER='u20';
--#
-- source: t/grant_alter_user_qa.test:239
x509_issuer,x509_subject,max_questions,max_user_connections,password_expired,
password_lifetime FROM mysql.user WHERE USER='u21';
--#
-- source: t/grant_alter_user_qa.test:242
x509_issuer,x509_subject,max_questions,max_user_connections,password_expired,
password_lifetime FROM mysql.user WHERE USER='u22';
--#
-- source: t/grant_alter_user_qa.test:245
x509_issuer,x509_subject,max_questions,max_user_connections,password_expired,
password_lifetime FROM mysql.user WHERE USER='u23';
--#
-- source: t/grant_alter_user_qa.test:261
plugin,password_expired,
password_last_changed,password_lifetime
FROM mysql.user WHERE USER='u1';
--#
-- source: t/grant_alter_user_qa.test:276
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user WHERE USER='u2';
--#
-- source: t/grant_alter_user_qa.test:298
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user WHERE USER='u3';
--#
-- source: t/grant_alter_user_qa.test:333
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user WHERE USER='u4';
--#
-- source: t/grant_alter_user_qa.test:345
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user WHERE USER='u5';
--#
-- source: t/grant_alter_user_qa.test:365
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user WHERE USER='u6';
--#
-- source: t/grant_alter_user_qa.test:378
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user WHERE USER='u7';
--#
-- source: t/grant_alter_user_qa.test:398
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user WHERE USER='u8';
--#
-- source: t/grant_alter_user_qa.test:417
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user WHERE USER='tu1';
--#
-- source: t/grant_alter_user_qa.test:430
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user WHERE USER='u9';
--#
-- source: t/grant_alter_user_qa.test:452
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user WHERE USER='u10';
--#
-- source: t/grant_alter_user_qa.test:493
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user WHERE USER='u13';
--#
-- source: t/grant_alter_user_qa.test:519
plugin,password_expired,max_user_connections,
password_last_changed,password_lifetime FROM mysql.user WHERE USER='u14';
--#
-- source: t/grant_alter_user_qa.test:531
plugin,password_expired,max_user_connections,max_questions,
password_last_changed,password_lifetime FROM mysql.user WHERE USER='tu2';
--#
-- source: t/grant_alter_user_qa.test:589
plugin,password_expired,max_user_connections,
max_questions,password_last_changed,password_lifetime FROM mysql.user
WHERE USER BETWEEN 'u18' AND 'u23' order by 1;
--#
-- source: t/grant_alter_user_qa.test:643
ALTER USER IDENTIFIED BY 'npwd';
--#
-- source: t/grant_alter_user_qa.test:842
x509_issuer,x509_subject,max_user_connections,
max_questions,max_updates,max_connections FROM mysql.user
WHERE USER='user1';
--#
-- source: t/grant_alter_user_qa.test:888
password_lifetime FROM mysql.user where  user='user3';
--#
-- source: t/grant_alter_user_qa.test:896
password_expired,password_lifetime FROM mysql.user where  user='user4';
--#
-- source: t/grant_alter_user_qa.test:901
password_expired,password_lifetime FROM mysql.user where  user='user5';
--#
-- source: t/grant_alter_user_qa.test:929
password_expired FROM mysql.user WHERE USER='user6';
--#
-- source: t/grant_alter_user_qa.test:1092
SELECT argument FROM mysql.general_log WHERE argument LIKE 'CREATE USER %' AND
                                             command_type NOT LIKE 'Prepare';
--#
-- source: t/grant_alter_user_qa.test:1094
SELECT argument FROM mysql.general_log WHERE argument LIKE 'ALTER USER %' AND
                                             command_type NOT LIKE 'Prepare';
--#
-- source: t/grant_alter_user_qa.test:1096
SELECT argument FROM mysql.general_log WHERE argument LIKE 'SET PASSWORD %';
--#
-- source: t/grant_alter_user_qa.test:1097
SELECT argument FROM mysql.general_log WHERE argument LIKE 'GRANT %'AND
                                             command_type NOT LIKE 'Prepare';
--#
-- source: t/grant_alter_user_qa.test:1151
SELECT USER, AUTHENTICATION_STRING FROM mysql.user WHERE user like 'bug20364862_user';
--#
-- source: t/grant_alter_user_qa.test:1215
SELECT USER(), CURRENT_USER();
--#
-- source: t/grant_debug.test:27
CREATE TABLE db_1.test_table(ID INT);
--#
-- source: t/grant_debug.test:32
SELECT Grantor FROM mysql.tables_priv WHERE USER = 'some_user';
--#
-- source: t/grant_debug.test:33
SELECT LENGTH(Grantor) FROM mysql.tables_priv WHERE USER = 'some_user';
--#
-- source: t/grant_debug.test:90
SELECT * FROM mysql.role_edges;
--#
-- source: t/grant_debug.test:91
SELECT * FROM mysql.default_roles;
--#
-- source: t/grant_dynamic.test:9
CREATE TABLE mysql.backup_global_grants AS SELECT * FROM mysql.global_grants;
--#
-- source: t/grant_dynamic.test:18
SELECT * FROM mysql.global_grants ORDER BY USER, PRIV, WITH_GRANT_OPTION;
--#
-- source: t/grant_dynamic.test:43
SELECT * FROM information_schema.user_privileges WHERE GRANTEE LIKE '%u1%'
ORDER BY GRANTEE, PRIVILEGE_TYPE, IS_GRANTABLE;
--#
-- source: t/grant_dynamic.test:61
INSERT INTO mysql.global_grants VALUES ('u1','localhost','RUBBISH','N');
--#
-- source: t/grant_dynamic.test:65
INSERT INTO mysql.global_grants VALUES ('u1','localhost','RUBBISH','Y');
--#
-- source: t/grant_dynamic.test:66
INSERT INTO mysql.global_grants VALUES ('u1','localhoster','RUBBISH','N');
--#
-- source: t/grant_dynamic.test:91
SELECT * FROM information_schema.user_privileges WHERE GRANTEE LIKE '%u2%'
ORDER BY GRANTEE, PRIVILEGE_TYPE, IS_GRANTABLE;
--#
-- source: t/grant_dynamic.test:110
CREATE TABLE t1 (c1 int);
--#
-- source: t/grant_dynamic.test:121
INSERT INTO mysql.global_grants VALUES('u1', '%', 'ROUTINE_GRANT', 'Y');
--#
-- source: t/grant_dynamic.test:127
INSERT INTO mysql.global_grants VALUES('u1_non', '%', 'HELLOWORLD', 'Y');
--#
-- source: t/grant_dynamic.test:134
INSERT INTO mysql.global_grants VALUES('u1', 'localhost', 'HelloWorld', 'Y');
--#
-- source: t/grant_dynamic.test:140
DELETE FROM mysql.global_grants;
--#
-- source: t/grant_dynamic.test:160
INSERT INTO mysql.global_grants VALUES('u1', 'localhost', 'ROLE_ADMIN', 'Y');
--#
-- source: t/grant_dynamic.test:161
INSERT INTO mysql.global_grants
VALUES('u1', 'localhost', 'SYSTEM_VARIABLES_ADMIN', 'N');
--#
-- source: t/grant_dynamic.test:204
INSERT INTO mysql.global_grants VALUES('u1', '%', 'non_documented_privilege',
'Y');
--#
-- source: t/grant_dynamic.test:206
INSERT INTO mysql.global_grants VALUES('u1', 'localhost',
'non_documented_privilege', 'Y');
--#
-- source: t/grant_dynamic.test:215
SELECT * FROM mysql.global_grants;
--#
-- source: t/grant_dynamic.test:227
DROP TABLE IF EXISTS test.t1;
--#
-- source: t/grant_dynamic.test:228
CREATE TABLE test.t1(a int);
--#
-- source: t/grant_dynamic.test:254
INSERT INTO test.t1 VALUES(1);
--#
-- source: t/grant_dynamic.test:270
SELECT 'helloworld';
--#
-- source: t/grant_dynamic.test:272
SELECT COUNT(*) FROM mysql.general_log WHERE ARGUMENT like '%helloworld%';
--#
-- source: t/grant_dynamic.test:276
SELECT COUNT(*)>=2 FROM mysql.general_log WHERE ARGUMENT like '%helloworld%';
--#
-- source: t/grant_dynamic.test:333
SELECT COUNT(*)>0 FROM mysql.general_log WHERE ARGUMENT like '%helloworld%';
--#
-- source: t/grant_dynamic.test:370
INSERT INTO mysql.global_grants VALUES('u1', '%',
'length_32_abcdefghijklmnopqrstux', 'Y');
--#
-- source: t/grant_dynamic.test:374
INSERT INTO mysql.global_grants VALUES('u1', '%',
'length_33_abcdefghijklmnopqrstuvw', 'Y');
--#
-- source: t/grant_dynamic.test:405
REVOKE 'C' @c06 ON c02.`z1` FROM 'C' @c03;
--#
-- source: t/grant_dynamic.test:407
GRANT '' @c05 ON TABLE *.* TO ''@'' IDENTIFIED WITH c06 BY '' REQUIRE X509;
--#
-- source: t/grant_dynamic.test:409
GRANT '' @c05 ON TABLE * TO CURRENT_USER()IDENTIFIED WITH c07 REQUIRE X509 WITH  MAX_QUERIES_PER_HOUR 0x2e3;
--#
-- source: t/grant_dynamic.test:411
GRANT WRAPPER @c04 ON FUNCTION c02.* TO CURRENT_USER IDENTIFIED WITH '' BY '?'  REQUIRE SSL;
--#
-- source: t/grant_dynamic.test:413
GRANT '' @c03 ON c05.* TO '' @ '';
--#
-- source: t/grant_dynamic.test:425
DROP TABLE mysql.global_grants;
--#
-- source: t/grant_dynamic.test:435
CREATE TABLE IF NOT EXISTS mysql.global_grants
(
 USER CHAR(32) BINARY DEFAULT '' NOT NULL,
 HOST CHAR(255) CHARACTER SET ASCII DEFAULT '' NOT NULL,
 PRIV CHAR(32) COLLATE utf8mb3_GENERAL_CI DEFAULT '' NOT NULL,
 WITH_GRANT_OPTION ENUM('N','Y') COLLATE utf8mb3_GENERAL_CI DEFAULT 'N' NOT NULL,
PRIMARY KEY (USER,HOST,PRIV)
) engine=InnoDB STATS_PERSISTENT=0 CHARACTER SET utf8mb3 COLLATE utf8mb3_bin
comment='Extended global grants' ROW_FORMAT=DYNAMIC TABLESPACE=mysql;
--#
-- source: t/grant_dynamic.test:520
SELECT * FROM mysql.global_grants WHERE USER='u1';
--#
-- source: t/grant_dynamic.test:584
INSERT INTO mysql.global_grants (user, host, priv) values ('', '%', ' ');
--#
-- source: t/grant_dynamic.test:586
DELETE FROM mysql.global_grants WHERE user = '' AND host = '%' AND priv = ' ';
--#
-- source: t/grant_dynamic.test:587
INSERT INTO mysql.global_grants (user, host, priv) values ('', '', '');
--#
-- source: t/grant_dynamic.test:589
DELETE FROM mysql.global_grants WHERE user = '' AND host = '' AND priv = '';
--#
-- source: t/grant_dynamic.test:590
INSERT INTO mysql.global_grants (user, host, priv) values (' ', '', '');
--#
-- source: t/grant_dynamic.test:592
DELETE FROM mysql.global_grants WHERE user = '' AND host = ' ' AND priv = '';
--#
-- source: t/grant_dynamic.test:593
INSERT INTO mysql.global_grants (user, host, priv) values (' ', ' ', '');
--#
-- source: t/grant_dynamic.test:595
DELETE FROM mysql.global_grants WHERE user = ' ' AND host = ' ' AND priv = '';
--#
-- source: t/grant_dynamic.test:596
INSERT INTO mysql.global_grants (user, host, priv) values ('', '', ' ');
--#
-- source: t/grant_dynamic.test:598
DELETE FROM mysql.global_grants WHERE user = '' AND host = '' AND priv = ' ';
--#
-- source: t/grant_dynamic.test:603
INSERT INTO mysql.global_grants SELECT * FROM mysql.backup_global_grants;
--#
-- source: t/grant_dynamic.test:605
DROP TABLE mysql.backup_global_grants;
--#
-- source: t/grant_dynamic_flush.test:16
SELECT GRANTEE, PRIVILEGE_TYPE, IS_GRANTABLE FROM INFORMATION_SCHEMA.USER_PRIVILEGES
  WHERE PRIVILEGE_TYPE LIKE 'FLUSH_%' ORDER BY 1,2,3;
--#
-- source: t/grant_dynamic_flush.test:24
FLUSH HOSTS;
--#
-- source: t/grant_dynamic_flush_privileges.test:42
DELETE FROM mysql.global_grants WHERE user='test' AND priv='SYSTEM_VARIABLES_ADMIN';
--#
-- source: t/grant_dynamic_flush_privileges_upgrade.test:10
SELECT GRANTEE, PRIVILEGE_TYPE, IS_GRANTABLE FROM INFORMATION_SCHEMA.USER_PRIVILEGES
WHERE PRIVILEGE_TYPE LIKE 'FLUSH_PRIVILEGES' ORDER BY 1,2,3;
--#
-- source: t/grant_dynamic_flush_privileges_upgrade.test:24
SELECT GRANTEE, PRIVILEGE_TYPE, IS_GRANTABLE FROM INFORMATION_SCHEMA.USER_PRIVILEGES
WHERE PRIVILEGE_TYPE = 'RELOAD' ORDER BY 1,2,3;
--#
-- source: t/grant_dynamic_suid.test:30
CREATE VIEW v1 AS SELECT 1 as 'a';
--#
-- source: t/grant_dynamic_suid.test:87
DROP TRIGGER t1_trg1;
--#
-- source: t/grant_dynamic_suid.test:191
CREATE VIEW v1 as SELECT 3 as 'a';
--#
-- source: t/grant_dynamic_suid_upgrade.test:16
SELECT GRANTEE FROM INFORMATION_SCHEMA.USER_PRIVILEGES
WHERE PRIVILEGE_TYPE = 'SET_USER_ID' ORDER BY 1;
--#
-- source: t/grant_dynamic_suid_upgrade.test:20
SELECT GRANTEE FROM INFORMATION_SCHEMA.USER_PRIVILEGES
WHERE PRIVILEGE_TYPE = 'SET_ANY_DEFINER' ORDER BY 1;
--#
-- source: t/grant_dynamic_suid_upgrade.test:24
SELECT GRANTEE FROM INFORMATION_SCHEMA.USER_PRIVILEGES
WHERE PRIVILEGE_TYPE = 'ALLOW_NONEXISTENT_DEFINER' ORDER BY 1;
--#
-- source: t/grant_dynamic_suid_upgrade.test:35
INSERT INTO mysql.global_grants(USER,HOST,PRIV, WITH_GRANT_OPTION)
  VALUES ('wl15874', 'localhost', 'SET_USER_ID', 'Y');
--#
-- source: t/grant_dynamic_suid_upgrade.test:37
INSERT INTO mysql.global_grants(USER,HOST,PRIV, WITH_GRANT_OPTION)
  VALUES ('root', 'localhost', 'SET_USER_ID', 'Y');
--#
-- source: t/grant_dynamic_suid_upgrade.test:53
select COUNT(*) FROM performance_schema.error_log
  WHERE PRIO='Warning' AND DATA REGEXP 'SET_USER_ID.*deprecated';
--#
-- source: t/grant_dynamic_suid_upgrade.test:86
SELECT GRANTEE FROM INFORMATION_SCHEMA.USER_PRIVILEGES
WHERE PRIVILEGE_TYPE = 'SUPER' ORDER BY 1;
--#
-- source: t/grant_explain_non_select.test:11
CREATE TABLE privtest_db.t1 (a INT);
--#
-- source: t/grant_explain_non_select.test:12
CREATE TABLE privtest_db.t2 (a INT);
--#
-- source: t/grant_explain_non_select.test:13
INSERT INTO privtest_db.t2 VALUES (1), (2), (3);
--#
-- source: t/grant_explain_non_select.test:29
EXPLAIN INSERT INTO t1 SELECT * FROM t2;
--#
-- source: t/grant_explain_non_select.test:52
REPLACE INTO t1 VALUES (10);
--#
-- source: t/grant_explain_non_select.test:57
REPLACE INTO t1 SELECT * FROM t2;
--#
-- source: t/grant_explain_non_select.test:104
EXPLAIN UPDATE t1 SET a = a + 1;
--#
-- source: t/grant_explain_non_select.test:106
UPDATE t1 SET a = a + 1;
--#
-- source: t/grant_explain_non_select.test:109
EXPLAIN UPDATE t1, t2 SET t1.a = t1.a + 1 WHERE t1.a = t2.a;
--#
-- source: t/grant_explain_non_select.test:111
UPDATE t1, t2 SET t1.a = t1.a + 1 WHERE t1.a = t2.a;
--#
-- source: t/grant_explain_non_select.test:159
EXPLAIN DELETE FROM t1 WHERE a = 10;
--#
-- source: t/grant_explain_non_select.test:161
DELETE FROM t1 WHERE a = 10;
--#
-- source: t/grant_explain_non_select.test:164
EXPLAIN DELETE FROM t1 USING t1, t2 WHERE t1.a = t2.a;
--#
-- source: t/grant_explain_non_select.test:166
DELETE FROM t1 USING t1, t2 WHERE t1.a = t2.a;
--#
-- source: t/grant_explain_non_select.test:214
CREATE VIEW privtest_db.v1 (a) AS SELECT a FROM privtest_db.t1;
--#
-- source: t/grant_explain_non_select.test:223
EXPLAIN INSERT INTO v1 VALUES (10);
--#
-- source: t/grant_explain_non_select.test:227
EXPLAIN INSERT INTO v1 SELECT * FROM t2;
--#
-- source: t/grant_explain_non_select.test:228
INSERT INTO v1 SELECT * FROM t2;
--#
-- source: t/grant_explain_non_select.test:231
EXPLAIN REPLACE  INTO v1 VALUES (10);
--#
-- source: t/grant_explain_non_select.test:232
REPLACE  INTO v1 VALUES (10);
--#
-- source: t/grant_explain_non_select.test:235
EXPLAIN REPLACE INTO v1 SELECT * FROM t2;
--#
-- source: t/grant_explain_non_select.test:236
REPLACE INTO v1 SELECT * FROM t2;
--#
-- source: t/grant_explain_non_select.test:239
EXPLAIN UPDATE v1 SET a = a + 1;
--#
-- source: t/grant_explain_non_select.test:240
UPDATE v1 SET a = a + 1;
--#
-- source: t/grant_explain_non_select.test:243
EXPLAIN UPDATE v1, t2 SET v1.a = v1.a + 1 WHERE v1.a = t2.a;
--#
-- source: t/grant_explain_non_select.test:244
UPDATE v1, t2 SET v1.a = v1.a + 1 WHERE v1.a = t2.a;
--#
-- source: t/grant_explain_non_select.test:247
EXPLAIN DELETE FROM v1 WHERE a = 10;
--#
-- source: t/grant_explain_non_select.test:248
DELETE FROM v1 WHERE a = 10;
--#
-- source: t/grant_explain_non_select.test:251
EXPLAIN DELETE FROM v1 USING v1, t2 WHERE v1.a = t2.a;
--#
-- source: t/grant_explain_non_select.test:252
DELETE FROM v1 USING v1, t2 WHERE v1.a = t2.a;
--#
-- source: t/grant_lowercase_fs.test:19
CREATE TABLE t2(f1 int);
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:12
CREATE TABLE rngp_db.tb (x INT);
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:232
DROP TABLE rngp_db.tb;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:13
CREATE TABLE rngp_db.tb1 (x INT);
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:14
CREATE TABLE rngp_db.tb2 (no INT, name VARCHAR(20));
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:321
DROP TABLE rngp_db.tb1;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:322
DROP TABLE rngp_db.tb2;
--#
-- source: t/grant_user_lock.test:10
SELECT account_locked FROM mysql.user
  WHERE user='unlocked_user' and host = 'localhost';
--#
-- source: t/grant_user_lock.test:16
UPDATE mysql.user SET account_locked='Y'
  WHERE user='unlocked_user' and host = 'localhost';
--#
-- source: t/grant_user_lock.test:36
UPDATE mysql.user SET account_locked='y'
  WHERE user='unlocked_user' and host = 'localhost';
--#
-- source: t/grant_user_lock.test:51
SELECT account_locked FROM mysql.user
  WHERE user = 'unlocked_user' and host = 'localhost';
--#
-- source: t/grant_user_lock.test:83
SELECT user, account_locked FROM mysql.user
  WHERE (user = 'unlocked_user' and host = 'localhost') or
        (user = 'unlocked_user2' and host = 'localhost') ORDER BY user;
--#
-- source: t/grant_user_lock_qa.test:50
ALTER USER user() IDENTIFIED BY 'auth_string' ACCOUNT LOCK;
--#
-- source: t/grant_user_lock_qa.test:99
CREATE USER ACCOUNT UNLOCK user5@localhost;
--#
-- source: t/grant_user_lock_qa.test:101
CREATE USER ACCOUNT LOCK user6@localhost;
--#
-- source: t/grant_user_lock_qa.test:103
ALTER USER ACCOUNT LOCK user2@localhost;
--#
-- source: t/grant_user_lock_qa.test:105
ALTER USER ACCOUNT UNLOCK user2@localhot;
--#
-- source: t/grant_user_lock_qa.test:114
password_lifetime,account_locked FROM mysql.user WHERE USER='user3';
--#
-- source: t/grant_user_lock_qa.test:117
password_lifetime,account_locked FROM mysql.user WHERE USER='user4';
--#
-- source: t/grant_user_lock_qa.test:131
SELECT * FROM INFORMATION_SCHEMA.user_privileges WHERE GRANTEE LIKE '%user%' AND GRANTEE NOT IN ("'mysql.session'@'localhost'");
--#
-- source: t/grant_user_lock_qa.test:197
password_lifetime,account_locked FROM mysql.user WHERE USER='u3';
--#
-- source: t/grant_user_lock_qa.test:229
password_lifetime,account_locked FROM mysql.user WHERE USER='u4';
--#
-- source: t/grant_user_lock_qa.test:266
password_lifetime,account_locked FROM mysql.user WHERE USER='user6';
--#
-- source: t/grant_user_lock_qa.test:295
password_lifetime,account_locked FROM mysql.user WHERE USER='user7';
--#
-- source: t/grant_user_lock_qa.test:325
password_lifetime,account_locked FROM mysql.user WHERE USER='user8';
--#
-- source: t/grant_user_lock_qa.test:352
password_lifetime,account_locked FROM mysql.user WHERE USER='u5';
--#
-- source: t/grant_user_lock_qa.test:372
password_lifetime,account_locked FROM mysql.user WHERE USER='u6';
--#
-- source: t/grant_user_lock_qa.test:399
x509_subject,password_expired,password_lifetime,account_locked FROM mysql.user WHERE USER='u7';
--#
-- source: t/grant_user_lock_qa.test:426
x509_subject,password_expired,password_lifetime,account_locked FROM mysql.user WHERE USER='u8';
--#
-- source: t/grant_user_lock_qa.test:452
x509_subject,password_expired,password_lifetime,account_locked FROM mysql.user WHERE USER='u9';
--#
-- source: t/grant_user_lock_qa.test:478
x509_subject,password_expired,password_lifetime,account_locked FROM mysql.user WHERE USER='u10';
--#
-- source: t/grant_user_lock_qa.test:504
password_lifetime,account_locked FROM mysql.user WHERE USER='u11';
--#
-- source: t/grant_user_lock_qa.test:538
password_lifetime,account_locked FROM mysql.user WHERE USER='u12';
--#
-- source: t/grant_user_lock_qa.test:576
password_lifetime,account_locked FROM mysql.user WHERE USER='u13';
--#
-- source: t/grant_user_lock_qa.test:599
x509_subject,max_user_connections,password_expired,password_lifetime,account_locked
FROM mysql.user WHERE USER='u14';
--#
-- source: t/grant_user_lock_qa.test:664
x509_subject,max_questions,max_user_connections,password_expired,password_lifetime,
account_locked FROM mysql.user WHERE USER='u18';
--#
-- source: t/grant_user_lock_qa.test:668
x509_subject,max_questions,max_user_connections,password_expired,password_lifetime,
account_locked FROM mysql.user WHERE USER='u19';
--#
-- source: t/grant_user_lock_qa.test:672
x509_subject,max_questions,max_user_connections,password_expired,password_lifetime,
account_locked FROM mysql.user WHERE USER='u20';
--#
-- source: t/grant_user_lock_qa.test:676
x509_subject,max_questions,max_user_connections,password_expired,password_lifetime,
account_locked FROM mysql.user WHERE USER='u21';
--#
-- source: t/grant_user_lock_qa.test:680
x509_issuer,x509_subject,max_questions,max_user_connections,password_expired,
password_lifetime,account_locked FROM mysql.user WHERE USER='u22';
--#
-- source: t/grant_user_lock_qa.test:684
x509_issuer,x509_subject,max_questions,max_user_connections,password_expired,
password_lifetime,account_locked FROM mysql.user WHERE USER='u23';
--#
-- source: t/grant_user_lock_qa.test:744
x509_subject,max_questions,max_user_connections,password_expired,password_lifetime,
account_locked FROM mysql.user WHERE USER='u22';
--#
-- source: t/grant_user_lock_qa.test:748
x509_subject,max_questions,max_user_connections,password_expired,password_lifetime,
account_locked FROM mysql.user WHERE USER='u23';
--#
-- source: t/grant_user_lock_qa.test:805
CREATE TABLE test.t1(counter INT);
--#
-- source: t/grant_user_lock_qa.test:806
INSERT INTO test.t1 VALUES(0);
--#
-- source: t/grant_user_lock_qa.test:807
CREATE TABLE test.t2(update_count INT);
--#
-- source: t/grant_user_lock_qa.test:812
CREATE DEFINER = u1@localhost TRIGGER test.t1_update_count
BEFORE UPDATE ON test.t1 FOR EACH ROW
BEGIN
  UPDATE test.t2 SET update_count = update_count + 1;
END|
DELIMITER ;|

--echo 
DELIMITER;
--#
-- source: t/grant_user_lock_qa.test:821
CREATE DEFINER = u1@localhost PROCEDURE test.p1()
BEGIN
  UPDATE test.t1 SET counter= counter + 1;
  UPDATE test.t1 SET counter= counter + 1;
  UPDATE test.t1 SET counter= counter + 1;
  SELECT counter FROM test.t1;
END|
DELIMITER ;|
CALL test.p1();
SELECT update_count FROM test.t2;

--echo 
DELIMITER;
--#
-- source: t/greedy_optimizer.test:20
drop table if exists t1,t2,t3,t4,t5,t6,t7;
--#
-- source: t/greedy_optimizer.test:23
create table t1 (
  c11 integer,c12 integer,c13 integer,c14 integer,c15 integer,c16 integer,
  primary key (c11)
);
--#
-- source: t/greedy_optimizer.test:27
create table t2 (
  c21 integer,c22 integer,c23 integer,c24 integer,c25 integer,c26 integer
);
--#
-- source: t/greedy_optimizer.test:30
create table t3 (
  c31 integer,c32 integer,c33 integer,c34 integer,c35 integer,c36 integer,
  primary key (c31)
);
--#
-- source: t/greedy_optimizer.test:34
create table t4 (
  c41 integer,c42 integer,c43 integer,c44 integer,c45 integer,c46 integer
);
--#
-- source: t/greedy_optimizer.test:37
create table t5 (
  c51 integer,c52 integer,c53 integer,c54 integer,c55 integer,c56 integer,
  primary key (c51)
);
--#
-- source: t/greedy_optimizer.test:41
create table t6 (
  c61 integer,c62 integer,c63 integer,c64 integer,c65 integer,c66 integer
);
--#
-- source: t/greedy_optimizer.test:44
create table t7 (
  c71 integer,c72 integer,c73 integer,c74 integer,c75 integer,c76 integer,
  primary key (c71)
);
--#
-- source: t/greedy_optimizer.test:53
insert into t1 values (1,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:54
insert into t1 values (2,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:55
insert into t1 values (3,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:57
insert into t2 values (1,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:58
insert into t2 values (2,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:59
insert into t2 values (3,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:60
insert into t2 values (4,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:61
insert into t2 values (5,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:62
insert into t2 values (6,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:64
insert into t3 values (1,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:65
insert into t3 values (2,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:66
insert into t3 values (3,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:67
insert into t3 values (4,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:68
insert into t3 values (5,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:69
insert into t3 values (6,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:70
insert into t3 values (7,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:71
insert into t3 values (8,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:72
insert into t3 values (9,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:74
insert into t4 values (1,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:75
insert into t4 values (2,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:76
insert into t4 values (3,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:77
insert into t4 values (4,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:78
insert into t4 values (5,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:79
insert into t4 values (6,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:80
insert into t4 values (7,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:81
insert into t4 values (8,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:82
insert into t4 values (9,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:83
insert into t4 values (10,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:84
insert into t4 values (11,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:85
insert into t4 values (12,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:87
insert into t5 values (1,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:88
insert into t5 values (2,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:89
insert into t5 values (3,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:90
insert into t5 values (4,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:91
insert into t5 values (5,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:92
insert into t5 values (6,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:93
insert into t5 values (7,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:94
insert into t5 values (8,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:95
insert into t5 values (9,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:96
insert into t5 values (10,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:97
insert into t5 values (11,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:98
insert into t5 values (12,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:99
insert into t5 values (13,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:100
insert into t5 values (14,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:101
insert into t5 values (15,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:103
insert into t6 values (1,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:104
insert into t6 values (2,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:105
insert into t6 values (3,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:106
insert into t6 values (4,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:107
insert into t6 values (5,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:108
insert into t6 values (6,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:109
insert into t6 values (7,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:110
insert into t6 values (8,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:111
insert into t6 values (9,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:112
insert into t6 values (10,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:113
insert into t6 values (11,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:114
insert into t6 values (12,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:115
insert into t6 values (13,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:116
insert into t6 values (14,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:117
insert into t6 values (15,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:118
insert into t6 values (16,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:119
insert into t6 values (17,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:120
insert into t6 values (18,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:122
insert into t7 values (1,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:123
insert into t7 values (2,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:124
insert into t7 values (3,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:125
insert into t7 values (4,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:126
insert into t7 values (5,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:127
insert into t7 values (6,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:128
insert into t7 values (7,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:129
insert into t7 values (8,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:130
insert into t7 values (9,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:131
insert into t7 values (10,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:132
insert into t7 values (11,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:133
insert into t7 values (12,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:134
insert into t7 values (13,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:135
insert into t7 values (14,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:136
insert into t7 values (15,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:137
insert into t7 values (16,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:138
insert into t7 values (17,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:139
insert into t7 values (18,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:140
insert into t7 values (19,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:141
insert into t7 values (20,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:142
insert into t7 values (21,2,3,4,5,6);
--#
-- source: t/greedy_optimizer.test:150
select @@optimizer_search_depth;
--#
-- source: t/greedy_optimizer.test:151
select @@optimizer_prune_level;
--#
-- source: t/greedy_optimizer.test:183
select t1.c11 from t1, t2, t3, t4, t5, t6, t7 where t1.c12 = t2.c21 and t2.c22 = t3.c31 and t3.c32 = t4.c41 and t4.c42 = t5.c51 and t5.c52 = t6.c61 and t6.c62 = t7.c71;
--#
-- source: t/greedy_optimizer.test:187
select t1.c11 from t7, t6, t5, t4, t3, t2, t1 where t1.c12 = t2.c21 and t2.c22 = t3.c31 and t3.c32 = t4.c41 and t4.c42 = t5.c51 and t5.c52 = t6.c61 and t6.c62 = t7.c71;
--#
-- source: t/greedy_optimizer.test:192
select t1.c11 from t1, t2, t3, t4, t5, t6, t7 where t1.c11 = t2.c21 and t1.c12 = t3.c31 and t1.c13 = t4.c41 and t1.c14 = t5.c51 and t1.c15 = t6.c61 and t1.c16 = t7.c71;
--#
-- source: t/greedy_optimizer.test:196
select t1.c11 from t7, t6, t5, t4, t3, t2, t1 where t1.c11 = t2.c21 and t1.c12 = t3.c31 and t1.c13 = t4.c41 and t1.c14 = t5.c51 and t1.c15 = t6.c61 and t1.c16 = t7.c71;
--#
-- source: t/greedy_optimizer.test:201
select t1.c11 from t1, t2, t3, t4, t5, t6, t7 where t1.c11 = t2.c21 and t1.c12 = t3.c31 and t1.c13 = t4.c41 and t1.c14 = t5.c51 and t1.c15 = t6.c61 and t1.c16 = t7.c71 and t2.c22 = t3.c32 and t2.c23 = t4.c42 and t2.c24 = t5.c52 and t2.c25 = t6.c62 and t2.c26 = t7.c72 and t3.c33 = t4.c43 and t3.c34 = t5.c53 and t3.c35 = t6.c63 and t3.c36 = t7.c73 and t4.c42 = t5.c54 and t4.c43 = t6.c64 and t4.c44 = t7.c74 and t5.c52 = t6.c65 and t5.c53 = t7.c75 and t6.c62 = t7.c76;
--#
-- source: t/greedy_optimizer.test:205
select t1.c11 from t7, t6, t5, t4, t3, t2, t1 where t1.c11 = t2.c21 and t1.c12 = t3.c31 and t1.c13 = t4.c41 and t1.c14 = t5.c51 and t1.c15 = t6.c61 and t1.c16 = t7.c71 and t2.c22 = t3.c32 and t2.c23 = t4.c42 and t2.c24 = t5.c52 and t2.c25 = t6.c62 and t2.c26 = t7.c72 and t3.c33 = t4.c43 and t3.c34 = t5.c53 and t3.c35 = t6.c63 and t3.c36 = t7.c73 and t4.c42 = t5.c54 and t4.c43 = t6.c64 and t4.c44 = t7.c74 and t5.c52 = t6.c65 and t5.c53 = t7.c75 and t6.c62 = t7.c76;
--#
-- source: t/greedy_optimizer.test:363
drop table t1,t2,t3,t4,t5,t6,t7;
--#
-- source: t/greedy_optimizer.test:371
CREATE TABLE t1 (a int, b int, d int, i int);
--#
-- source: t/greedy_optimizer.test:371
INSERT INTO t1 VALUES (1,1,1,1);
--#
-- source: t/greedy_optimizer.test:372
CREATE TABLE t2 (b int, c int, j int);
--#
-- source: t/greedy_optimizer.test:372
INSERT INTO t2 VALUES (1,1,1);
--#
-- source: t/greedy_optimizer.test:373
CREATE TABLE t2_1 (j int);
--#
-- source: t/greedy_optimizer.test:373
INSERT INTO t2_1 VALUES (1);
--#
-- source: t/greedy_optimizer.test:374
CREATE TABLE t3 (c int, f int);
--#
-- source: t/greedy_optimizer.test:375
CREATE TABLE t3_1 (f int);
--#
-- source: t/greedy_optimizer.test:375
INSERT INTO t3_1 VALUES (1);
--#
-- source: t/greedy_optimizer.test:376
CREATE TABLE t4 (d int, e int, k int);
--#
-- source: t/greedy_optimizer.test:376
INSERT INTO t4 VALUES (1,1,1);
--#
-- source: t/greedy_optimizer.test:377
CREATE TABLE t4_1 (k int);
--#
-- source: t/greedy_optimizer.test:377
INSERT INTO t4_1 VALUES (1);
--#
-- source: t/greedy_optimizer.test:378
CREATE TABLE t5 (g int, d int, h int, l int);
--#
-- source: t/greedy_optimizer.test:378
INSERT INTO t5 VALUES (1,1,1,1);
--#
-- source: t/greedy_optimizer.test:379
CREATE TABLE t5_1 (l int);
--#
-- source: t/greedy_optimizer.test:379
INSERT INTO t5_1 VALUES (1);
--#
-- source: t/greedy_optimizer.test:383
SELECT 1
FROM t1
LEFT JOIN (
  t2 JOIN t3 ON t3.c = t2.c
) ON t2.b = t1.b
LEFT JOIN (
  t4 JOIN t5 ON t5.d = t4.d
) ON t4.d = t1.d
;
--#
-- source: t/greedy_optimizer.test:393
SELECT 1
FROM t1
LEFT JOIN (
  t2 LEFT JOIN (t3 JOIN t3_1 ON t3.f = t3_1.f) ON t3.c = t2.c
) ON t2.b = t1.b
LEFT JOIN (
  t4 JOIN t5 ON t5.d = t4.d
) ON t4.d = t1.d
;
--#
-- source: t/greedy_optimizer.test:403
SELECT 1
FROM t1
LEFT JOIN (
 (t2 JOIN t2_1 ON t2.j = t2_1.j) JOIN t3 ON t3.c = t2.c
) ON t2.b = t1.b
LEFT JOIN (
  t4 JOIN t5 ON t5.d = t4.d
) ON t4.d = t1.d
;
--#
-- source: t/greedy_optimizer.test:413
SELECT 1
FROM t1
LEFT JOIN (
  t2 JOIN t3 ON t3.c = t2.c
) ON t2.b = t1.b
LEFT JOIN (
  (t4 JOIN t4_1 ON t4.k = t4_1.k) LEFT JOIN t5 ON t5.d = t4.d
) ON t4.d = t1.d
;
--#
-- source: t/greedy_optimizer.test:423
SELECT 1
FROM t1
LEFT JOIN (
  t2 JOIN t3 ON t3.c = t2.c
) ON t2.b = t1.b
LEFT JOIN (
  t4 LEFT JOIN (t5 JOIN t5_1 ON t5.l = t5_1.l) ON t5.d = t4.d
) ON t4.d = t1.d
;
--#
-- source: t/greedy_optimizer.test:434
DROP TABLE t1,t2,t2_1,t3,t3_1,t4,t4_1,t5,t5_1;
--#
-- source: t/greedy_optimizer.test:444
CREATE TABLE t10(
  K INT NOT NULL AUTO_INCREMENT,
  I INT,
  PRIMARY KEY(K)
);
--#
-- source: t/greedy_optimizer.test:449
INSERT INTO t10(I) VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(0);
--#
-- source: t/greedy_optimizer.test:451
CREATE TABLE t100 LIKE t10;
--#
-- source: t/greedy_optimizer.test:452
INSERT INTO t100(I)
SELECT X.I FROM t10 AS X,t10 AS Y;
--#
-- source: t/greedy_optimizer.test:455
CREATE TABLE t10000 LIKE t10;
--#
-- source: t/greedy_optimizer.test:456
INSERT INTO t10000(I)
SELECT X.I FROM t100 AS X, t100 AS Y;
--#
-- source: t/greedy_optimizer.test:461
select sum(variable_value) from performance_schema.session_status
 where VARIABLE_NAME like 'Handler_read%';
--#
-- source: t/greedy_optimizer.test:467
EXPLAIN SELECT * FROM t10,t100,t10000;
--#
-- source: t/greedy_optimizer.test:468
EXPLAIN SELECT * FROM t10,t10000,t100;
--#
-- source: t/greedy_optimizer.test:469
EXPLAIN SELECT * FROM t100,t10,t10000;
--#
-- source: t/greedy_optimizer.test:470
EXPLAIN SELECT * FROM t100,t10000,t10;
--#
-- source: t/greedy_optimizer.test:471
EXPLAIN SELECT * FROM t10000,t10,t100;
--#
-- source: t/greedy_optimizer.test:472
EXPLAIN SELECT * FROM t10000,t100,t10;
--#
-- source: t/greedy_optimizer.test:479
SELECT STRAIGHT_JOIN COUNT(*) FROM t10,t100,t10000
WHERE t100.K=t10.I
  AND t10000.K=t10.I;
--#
-- source: t/greedy_optimizer.test:486
SELECT STRAIGHT_JOIN COUNT(*) FROM t10,t10000,t100
WHERE t100.K=t10.I
  AND t10000.K=t10.I;
--#
-- source: t/greedy_optimizer.test:495
SELECT COUNT(*) FROM t10,t100,t10000
WHERE t100.K=t10.I
  AND t10000.K=t10.I;
--#
-- source: t/greedy_optimizer.test:501
SELECT COUNT(*) FROM t10,t10000,t100
WHERE t100.K=t10.I
  AND t10000.K=t10.I;
--#
-- source: t/greedy_optimizer.test:507
SELECT COUNT(*) FROM t10,t100,t10000
WHERE t100.K=t10.I
  AND t10000.K=t10.K;
--#
-- source: t/greedy_optimizer.test:513
SELECT COUNT(*) FROM t10,t10000,t100
WHERE t100.K=t10.I
  AND t10000.K=t10.K;
--#
-- source: t/greedy_optimizer.test:519
SELECT COUNT(*) FROM t100,t10,t10000
WHERE t100.K=t10.I
  AND t10000.K=t10.K;
--#
-- source: t/greedy_optimizer.test:525
SELECT COUNT(*) FROM t100,t10000,t10
WHERE t100.K=t10.I
  AND t10000.K=t10.K;
--#
-- source: t/greedy_optimizer.test:531
SELECT COUNT(*) FROM t10000,t10,t100
WHERE t100.K=t10.I
  AND t10000.K=t10.K;
--#
-- source: t/greedy_optimizer.test:537
SELECT COUNT(*) FROM t10000,t100,t10
WHERE t100.K=t10.I
  AND t10000.K=t10.K;
--#
-- source: t/greedy_optimizer.test:550
SELECT STRAIGHT_JOIN COUNT(*) FROM t10,t100,t10000
WHERE t100.K=t10.I
  AND t10000.I=t10.I;
--#
-- source: t/greedy_optimizer.test:556
SELECT COUNT(*) FROM t10,t100,t10000
WHERE t100.K=t10.I
  AND t10000.I=t10.I;
--#
-- source: t/greedy_optimizer.test:562
SELECT COUNT(*) FROM t10,t10000,t100
WHERE t100.K=t10.I
  AND t10000.I=t10.I;
--#
-- source: t/greedy_optimizer.test:570
SELECT STRAIGHT_JOIN COUNT(*) FROM t10,t10000,t100
WHERE t100.I=t10.I
  AND t10000.K=t10.I;
--#
-- source: t/greedy_optimizer.test:577
SELECT COUNT(*) FROM t10,t100,t10000
WHERE t100.I=t10.I
  AND t10000.K=t10.I;
--#
-- source: t/greedy_optimizer.test:584
SELECT COUNT(*) FROM t10,t10000,t100
WHERE t100.I=t10.I
  AND t10000.K=t10.I;
--#
-- source: t/greedy_optimizer.test:592
SELECT STRAIGHT_JOIN COUNT(*) FROM t10,t10000,t100
WHERE t100.I=t10.I
  AND t10000.K=t100.I;
--#
-- source: t/greedy_optimizer.test:598
SELECT COUNT(*) FROM t10,t100,t10000
WHERE t100.I=t10.I
  AND t10000.K=t100.I;
--#
-- source: t/greedy_optimizer.test:604
SELECT COUNT(*) FROM t10,t10000,t100
WHERE t100.I=t10.I
  AND t10000.K=t100.I;
--#
-- source: t/greedy_optimizer.test:618
SELECT STRAIGHT_JOIN COUNT(*) FROM t10,t10000 x,t10000 y
WHERE x.k=t10.i;
--#
-- source: t/greedy_optimizer.test:623
SELECT COUNT(*) FROM t10,t10000 x,t10000 y
WHERE x.k=t10.i;
--#
-- source: t/greedy_optimizer.test:628
SELECT COUNT(*) FROM t10,t10000 y,t10000 x
WHERE x.k=t10.i;
--#
-- source: t/greedy_optimizer.test:635
SELECT STRAIGHT_JOIN COUNT(*) FROM t10,t10000 x,t10000 y
WHERE x.k=t10.i
  AND y.i=t10.i;
--#
-- source: t/greedy_optimizer.test:641
SELECT COUNT(*) FROM t10,t10000 x,t10000 y
WHERE x.k=t10.i
  AND y.i=t10.i;
--#
-- source: t/greedy_optimizer.test:647
SELECT COUNT(*) FROM t10,t10000 y,t10000 x
WHERE x.k=t10.i
  AND y.i=t10.i;
--#
-- source: t/greedy_optimizer.test:655
SELECT STRAIGHT_JOIN COUNT(*) FROM t10,t10000 x,t10000 y
WHERE x.k=t10.i
  AND y.i=x.k;
--#
-- source: t/greedy_optimizer.test:661
SELECT COUNT(*) FROM t10,t10000 x,t10000 y
WHERE x.k=t10.i
  AND y.i=x.k;
--#
-- source: t/greedy_optimizer.test:667
SELECT COUNT(*) FROM t10,t10000 y,t10000 x
WHERE x.k=t10.i
  AND y.i=x.k;
--#
-- source: t/greedy_optimizer.test:675
CREATE INDEX IX ON t10(I);
--#
-- source: t/greedy_optimizer.test:676
CREATE INDEX IX ON t100(I);
--#
-- source: t/greedy_optimizer.test:677
CREATE INDEX IX ON t10000(I);
--#
-- source: t/greedy_optimizer.test:789
DROP TABLE t10, t10000;
--#
-- source: t/greedy_optimizer.test:794
( K INT NOT NULL AUTO_INCREMENT,
  I INT,
  A INT,
  PRIMARY KEY(K), KEY IX(A)
) engine = InnoDB;
--#
-- source: t/greedy_search.test:9
UPDATE mysql.engine_cost
SET cost_value = 1.0
WHERE cost_name = 'memory_block_read_cost';
--#
-- source: t/greedy_search.test:34
CREATE TABLE brands (
  id_pk int PRIMARY KEY, 
  id_nokey int, 
  name varchar(100)
);
--#
-- source: t/greedy_search.test:48
CREATE TABLE models (
  id_pk int PRIMARY KEY, 
  id_nokey int, 
  brand_id int, 
  name varchar(100), 
  INDEX(`brand_id`)
);
--#
-- source: t/greedy_search.test:71
CREATE TABLE subtypes (
  id_pk int primary key, 
  id_nokey int, 
  name varchar(100)
);
--#
-- source: t/greedy_search.test:85
CREATE TABLE colors (
  id_pk int primary key, 
  id_nokey int, 
  name varchar(100)
);
--#
-- source: t/greedy_search.test:99
CREATE TABLE heating (
  id_pk int primary key, 
  id_nokey int, 
  name varchar(100)
);
--#
-- source: t/greedy_search.test:113
CREATE TABLE windows (
  id_pk int primary key, 
  id_nokey int, 
  name varchar(100)
);
--#
-- source: t/greedy_search.test:127
CREATE TABLE fuels (
  id_pk int primary key, 
  id_nokey int, 
  name varchar(100)
);
--#
-- source: t/greedy_search.test:141
CREATE TABLE transmissions (
  id_pk int primary key, 
  id_nokey int, 
  name varchar(100)
);
--#
-- source: t/greedy_search.test:155
CREATE TABLE steerings (
  id_pk int primary key, 
  id_nokey int, 
  name varchar(100)
);
--#
-- source: t/greedy_search.test:169
CREATE TABLE interiors (
  id_pk int primary key, 
  id_nokey int, 
  name varchar(100)
);
--#
-- source: t/greedy_search.test:183
CREATE TABLE drives (
  id_pk int primary key, 
  id_nokey int, 
  name varchar(100)
);
--#
-- source: t/greedy_search.test:196
CREATE TABLE wheels (
  id_pk int primary key, 
  id_nokey int, 
  name varchar(100)
);
--#
-- source: t/greedy_search.test:209
CREATE TABLE engine (
  id_pk int primary key, 
  id_nokey int, 
  name varchar(100)
);
--#
-- source: t/greedy_search.test:222
CREATE TABLE price_ranges (
  id_pk int primary key, 
  id_nokey int, 
  name varchar(100)
);
--#
-- source: t/greedy_search.test:235
CREATE TABLE countries (
  id_pk int primary key, 
  id_nokey int, 
  name varchar(100)
);
--#
-- source: t/greedy_search.test:248
CREATE TABLE vehicles (
  id int primary key, 
  model_id int, 
  subtype_id int, 
  color_id int, 
  heating_id int, 
  window_id int, 
  fuel_id int, 
  transmission_id int, 
  steering_id int, 
  interior_id int, 
  drive_id int, 
  price_range_id int, 
  assembled_in int, 
  engine_id int, 
  wheels_id int
);
--#
-- source: t/greedy_search.test:295
SELECT *
FROM vehicles
  JOIN models        ON vehicles.model_id        = models.id_pk
  JOIN subtypes      ON vehicles.subtype_id      = subtypes.id_pk
  JOIN colors        ON vehicles.color_id        = colors.id_pk
  JOIN heating       ON vehicles.heating_id      = heating.id_pk
  JOIN windows       ON vehicles.window_id       = windows.id_pk
  JOIN fuels         ON vehicles.fuel_id         = fuels.id_pk
  JOIN transmissions ON vehicles.transmission_id = transmissions.id_pk
  JOIN steerings     ON vehicles.steering_id     = steerings.id_pk
  JOIN interiors     ON vehicles.interior_id     = interiors.id_pk
  JOIN drives        ON vehicles.drive_id        = drives.id_pk
  JOIN wheels        ON vehicles.wheels_id       = wheels.id_pk
  JOIN engine        ON vehicles.engine_id       = engine.id_pk
  JOIN price_ranges  ON vehicles.price_range_id  = price_ranges.id_pk
  JOIN countries     ON vehicles.assembled_in    = countries.id_pk
  JOIN brands        ON models.brand_id          = brands.id_pk;
--#
-- source: t/greedy_search.test:320
SELECT *
FROM vehicles
  JOIN models        ON vehicles.model_id        = models.id_nokey
  JOIN subtypes      ON vehicles.subtype_id      = subtypes.id_pk
  JOIN colors        ON vehicles.color_id        = colors.id_pk
  JOIN heating       ON vehicles.heating_id      = heating.id_nokey
  JOIN windows       ON vehicles.window_id       = windows.id_pk
  JOIN fuels         ON vehicles.fuel_id         = fuels.id_pk
  JOIN transmissions ON vehicles.transmission_id = transmissions.id_nokey
  JOIN steerings     ON vehicles.steering_id     = steerings.id_pk
  JOIN interiors     ON vehicles.interior_id     = interiors.id_pk
  JOIN drives        ON vehicles.drive_id        = drives.id_pk
  JOIN wheels        ON vehicles.wheels_id       = wheels.id_nokey
  JOIN engine        ON vehicles.engine_id       = engine.id_pk
  JOIN price_ranges  ON vehicles.price_range_id  = price_ranges.id_pk
  JOIN countries     ON vehicles.assembled_in    = countries.id_pk
  JOIN brands        ON models.brand_id          = brands.id_nokey;
--#
-- source: t/greedy_search.test:342
DROP TABLE vehicles, models, subtypes, colors, heating, windows, 
           fuels, transmissions, steerings, interiors, drives, 
           price_ranges, countries, brands, wheels, engine;
--#
-- source: t/greedy_search.test:444
UPDATE mysql.engine_cost
SET cost_value = DEFAULT
WHERE cost_name = 'memory_block_read_cost';
--#
-- source: t/group_by.test:15
SELECT 1 FROM (SELECT 1) as a  GROUP BY SUM(1);
--#
-- source: t/group_by.test:21
CREATE TABLE t1 (
  spID int(10) unsigned,
  userID int(10) unsigned,
  score smallint(5) unsigned,
  lsg char(40),
  date date
);
--#
-- source: t/group_by.test:29
INSERT INTO t1 VALUES (1,1,1,'','0000-00-00');
--#
-- source: t/group_by.test:30
INSERT INTO t1 VALUES (2,2,2,'','0000-00-00');
--#
-- source: t/group_by.test:31
INSERT INTO t1 VALUES (2,1,1,'','0000-00-00');
--#
-- source: t/group_by.test:32
INSERT INTO t1 VALUES (3,3,3,'','0000-00-00');
--#
-- source: t/group_by.test:34
CREATE TABLE t2 (
  userID int(10) unsigned NOT NULL auto_increment,
  niName char(15),
  passwd char(8),
  mail char(50),
  isAukt enum('N','Y') DEFAULT 'N',
  vName char(30),
  nName char(40),
  adr char(60),
  plz char(5),
  ort char(35),
  land char(20),
  PRIMARY KEY (userID)
);
--#
-- source: t/group_by.test:49
INSERT INTO t2 VALUES (1,'name','pass','mail','Y','v','n','adr','1','1','1');
--#
-- source: t/group_by.test:50
INSERT INTO t2 VALUES (2,'name','pass','mail','Y','v','n','adr','1','1','1');
--#
-- source: t/group_by.test:51
INSERT INTO t2 VALUES (3,'name','pass','mail','Y','v','n','adr','1','1','1');
--#
-- source: t/group_by.test:52
INSERT INTO t2 VALUES (4,'name','pass','mail','Y','v','n','adr','1','1','1');
--#
-- source: t/group_by.test:53
INSERT INTO t2 VALUES (5,'name','pass','mail','Y','v','n','adr','1','1','1');
--#
-- source: t/group_by.test:62
SELECT t2.userid, MIN(t1.score) FROM t1, t2 WHERE t1.userID=t2.userID GROUP BY t2.userid;
--#
-- source: t/group_by.test:64
SELECT t2.userid, MIN(t1.score) FROM t1, t2 WHERE t1.userID=t2.userID GROUP BY t2.userid ORDER BY NULL;
--#
-- source: t/group_by.test:66
SELECT t2.userid, MIN(t1.score) FROM t1, t2 WHERE t1.userID=t2.userID AND t1.spID=2  GROUP BY t2.userid;
--#
-- source: t/group_by.test:68
SELECT t2.userid, MIN(t1.score+0.0) FROM t1, t2 WHERE t1.userID=t2.userID AND t1.spID=2  GROUP BY t2.userid;
--#
-- source: t/group_by.test:70
SELECT t2.userid, MIN(t1.score+0.0) FROM t1, t2 WHERE t1.userID=t2.userID AND t1.spID=2  GROUP BY t2.userid ORDER BY NULL;
--#
-- source: t/group_by.test:72
EXPLAIN SELECT t2.userid, MIN(t1.score+0.0) FROM t1, t2 WHERE t1.userID=t2.userID AND t1.spID=2  GROUP BY t2.userid ORDER BY NULL;
--#
-- source: t/group_by.test:79
CREATE TABLE t1 (
  PID int(10) unsigned NOT NULL auto_increment,
  payDate date DEFAULT '0000-00-00' NOT NULL,
  recDate datetime DEFAULT '0000-00-00 00:00:00' NOT NULL,
  URID int(10) unsigned DEFAULT '0' NOT NULL,
  CRID int(10) unsigned DEFAULT '0' NOT NULL,
  amount int(10) unsigned DEFAULT '0' NOT NULL,
  operator int(10) unsigned,
  method enum('unknown','cash','dealer','check','card','lazy','delayed','test') DEFAULT 'unknown' NOT NULL,
  DIID int(10) unsigned,
  reason char(1) binary DEFAULT '' NOT NULL,
  code_id int(10) unsigned,
  qty mediumint(8) unsigned DEFAULT '0' NOT NULL,
  PRIMARY KEY (PID),
  KEY URID (URID),
  KEY reason (reason),
  KEY method (method),
  KEY payDate (payDate)
);
--#
-- source: t/group_by.test:99
INSERT INTO t1 VALUES (1,'1970-01-01','1997-10-17 00:00:00',2529,1,21000,11886,'check',0,'F',16200,6);
--#
-- source: t/group_by.test:102
SELECT COUNT(P.URID),SUM(P.amount),P.method, MIN(PP.recdate+0) > 19980501000000   AS IsNew FROM t1 AS P JOIN t1 as PP WHERE P.URID = PP.URID GROUP BY method,IsNew;
--#
-- source: t/group_by.test:111
CREATE TABLE t1 (
  cid mediumint(9) NOT NULL auto_increment,
  firstname varchar(32) DEFAULT '' NOT NULL,
  surname varchar(32) DEFAULT '' NOT NULL,
  PRIMARY KEY (cid)
);
--#
-- source: t/group_by.test:117
INSERT INTO t1 VALUES (1,'That','Guy');
--#
-- source: t/group_by.test:118
INSERT INTO t1 VALUES (2,'Another','Gent');
--#
-- source: t/group_by.test:120
CREATE TABLE t2 (
  call_id mediumint(8) NOT NULL auto_increment,
  contact_id mediumint(8) DEFAULT '0' NOT NULL,
  PRIMARY KEY (call_id),
  KEY contact_id (contact_id)
);
--#
-- source: t/group_by.test:129
INSERT INTO t2 VALUES (10,2);
--#
-- source: t/group_by.test:130
INSERT INTO t2 VALUES (18,2);
--#
-- source: t/group_by.test:131
INSERT INTO t2 VALUES (62,2);
--#
-- source: t/group_by.test:132
INSERT INTO t2 VALUES (91,2);
--#
-- source: t/group_by.test:133
INSERT INTO t2 VALUES (92,2);
--#
-- source: t/group_by.test:135
SELECT cid, CONCAT(firstname, ' ', surname), COUNT(call_id) FROM t1 LEFT JOIN t2 ON cid=contact_id WHERE firstname like '%foo%' GROUP BY cid;
--#
-- source: t/group_by.test:136
SELECT cid, CONCAT(firstname, ' ', surname), COUNT(call_id) FROM t1 LEFT JOIN t2 ON cid=contact_id WHERE firstname like '%foo%' GROUP BY cid ORDER BY NULL;
--#
-- source: t/group_by.test:137
SELECT HIGH_PRIORITY cid, CONCAT(firstname, ' ', surname), COUNT(call_id) FROM t1 LEFT JOIN t2 ON cid=contact_id WHERE firstname like '%foo%' GROUP BY cid ORDER BY surname, firstname;
--#
-- source: t/group_by.test:147
CREATE TABLE t1 (
  bug_id mediumint(9) NOT NULL auto_increment,
  groupset bigint(20) DEFAULT '0' NOT NULL,
  assigned_to mediumint(9) DEFAULT '0' NOT NULL,
  bug_file_loc text,
  bug_severity enum('blocker','critical','major','normal','minor','trivial','enhancement') DEFAULT 'blocker' NOT NULL,
  bug_status enum('','NEW','ASSIGNED','REOPENED','RESOLVED','VERIFIED','CLOSED') DEFAULT 'NEW' NOT NULL,
  creation_ts datetime DEFAULT '0000-00-00 00:00:00' NOT NULL,
  delta_ts timestamp,
  short_desc mediumtext,
  long_desc mediumtext,
  op_sys enum('All','Windows 3.1','Windows 95','Windows 98','Windows NT','Windows 2000','Linux','other') DEFAULT 'All' NOT NULL,
  priority enum('P1','P2','P3','P4','P5') DEFAULT 'P1' NOT NULL,
  product varchar(64) DEFAULT '' NOT NULL,
  rep_platform enum('All','PC','VTD-8','Other'),
  reporter mediumint(9) DEFAULT '0' NOT NULL,
  version varchar(16) DEFAULT '' NOT NULL,
  component varchar(50) DEFAULT '' NOT NULL,
  resolution enum('','FIXED','INVALID','WONTFIX','LATER','REMIND','DUPLICATE','WORKSFORME') DEFAULT '' NOT NULL,
  target_milestone varchar(20) DEFAULT '' NOT NULL,
  qa_contact mediumint(9) DEFAULT '0' NOT NULL,
  status_whiteboard mediumtext NOT NULL,
  votes mediumint(9) DEFAULT '0' NOT NULL,
  PRIMARY KEY (bug_id),
  KEY assigned_to (assigned_to),
  KEY creation_ts (creation_ts),
  KEY delta_ts (delta_ts),
  KEY bug_severity (bug_severity),
  KEY bug_status (bug_status),
  KEY op_sys (op_sys),
  KEY priority (priority),
  KEY product (product),
  KEY reporter (reporter),
  KEY version (version),
  KEY component (component),
  KEY resolution (resolution),
  KEY target_milestone (target_milestone),
  KEY qa_contact (qa_contact),
  KEY votes (votes)
);
--#
-- source: t/group_by.test:188
INSERT INTO t1 VALUES (1,0,0,'','normal','','2000-02-10 09:25:12',20000321114747,'','','Linux','P1','TestProduct','PC',3,'other','TestComponent','','M1',0,'',0);
--#
-- source: t/group_by.test:189
INSERT INTO t1 VALUES (9,0,0,'','enhancement','','2000-03-10 11:49:36',20000321114747,'','','All','P5','AAAAA','PC',3,'2.00 CD - Pre','BBBBBBBBBBBBB - conversion','','',0,'',0);
--#
-- source: t/group_by.test:190
INSERT INTO t1 VALUES (10,0,0,'','enhancement','','2000-03-10 18:10:16',20000321114747,'','','All','P4','AAAAA','PC',3,'2.00 CD - Pre','BBBBBBBBBBBBB - conversion','','',0,'',0);
--#
-- source: t/group_by.test:191
INSERT INTO t1 VALUES (7,0,0,'','critical','','2000-03-09 10:50:21',20000321114747,'','','All','P1','AAAAA','PC',3,'2.00 CD - Pre','BBBBBBBBBBBBB - generic','','',0,'',0);
--#
-- source: t/group_by.test:192
INSERT INTO t1 VALUES (6,0,0,'','normal','','2000-03-09 10:42:44',20000321114747,'','','All','P2','AAAAA','PC',3,'2.00 CD - Pre','kkkkkkkkkkk lllllllllll','','',0,'',0);
--#
-- source: t/group_by.test:193
INSERT INTO t1 VALUES (8,0,0,'','major','','2000-03-09 11:32:14',20000321114747,'','','All','P3','AAAAA','PC',3,'2.00 CD - Pre','kkkkkkkkkkk lllllllllll','','',0,'',0);
--#
-- source: t/group_by.test:194
INSERT INTO t1 VALUES (5,0,0,'','enhancement','','2000-03-09 10:38:59',20000321114747,'','','All','P5','CCC/CCCCCC','PC',5,'7.00','Administration','','',0,'',0);
--#
-- source: t/group_by.test:195
INSERT INTO t1 VALUES (4,0,0,'','normal','','2000-03-08 18:32:14',20000321114747,'','','other','P2','TestProduct','Other',3,'other','TestComponent2','','',0,'',0);
--#
-- source: t/group_by.test:196
INSERT INTO t1 VALUES (3,0,0,'','normal','','2000-03-08 18:30:52',20000321114747,'','','other','P2','TestProduct','Other',3,'other','TestComponent','','',0,'',0);
--#
-- source: t/group_by.test:197
INSERT INTO t1 VALUES (2,0,0,'','enhancement','','2000-03-08 18:24:51',20000321114747,'','','All','P2','TestProduct','Other',4,'other','TestComponent2','','',0,'',0);
--#
-- source: t/group_by.test:198
INSERT INTO t1 VALUES (11,0,0,'','blocker','','2000-03-13 09:43:41',20000321114747,'','','All','P2','CCC/CCCCCC','PC',5,'7.00','DDDDDDDDD','','',0,'',0);
--#
-- source: t/group_by.test:199
INSERT INTO t1 VALUES (12,0,0,'','normal','','2000-03-13 16:14:31',20000321114747,'','','All','P2','AAAAA','PC',3,'2.00 CD - Pre','kkkkkkkkkkk lllllllllll','','',0,'',0);
--#
-- source: t/group_by.test:200
INSERT INTO t1 VALUES (13,0,0,'','normal','','2000-03-15 16:20:44',20000321114747,'','','other','P2','TestProduct','Other',3,'other','TestComponent','','',0,'',0);
--#
-- source: t/group_by.test:201
INSERT INTO t1 VALUES (14,0,0,'','blocker','','2000-03-15 18:13:47',20000321114747,'','','All','P1','AAAAA','PC',3,'2.00 CD - Pre','BBBBBBBBBBBBB - generic','','',0,'',0);
--#
-- source: t/group_by.test:202
INSERT INTO t1 VALUES (15,0,0,'','minor','','2000-03-16 18:03:28',20000321114747,'','','All','P2','CCC/CCCCCC','Other',5,'7.00','DDDDDDDDD','','',0,'',0);
--#
-- source: t/group_by.test:203
INSERT INTO t1 VALUES (16,0,0,'','normal','','2000-03-16 18:33:41',20000321114747,'','','All','P2','CCC/CCCCCC','Other',5,'7.00','Administration','','',0,'',0);
--#
-- source: t/group_by.test:204
INSERT INTO t1 VALUES (17,0,0,'','normal','','2000-03-16 18:34:18',20000321114747,'','','All','P2','CCC/CCCCCC','Other',5,'7.00','Administration','','',0,'',0);
--#
-- source: t/group_by.test:205
INSERT INTO t1 VALUES (18,0,0,'','normal','','2000-03-16 18:34:56',20000321114747,'','','All','P2','CCC/CCCCCC','Other',5,'7.00','Administration','','',0,'',0);
--#
-- source: t/group_by.test:206
INSERT INTO t1 VALUES (19,0,0,'','enhancement','','2000-03-16 18:35:34',20000321114747,'','','All','P2','CCC/CCCCCC','Other',5,'7.00','Administration','','',0,'',0);
--#
-- source: t/group_by.test:207
INSERT INTO t1 VALUES (20,0,0,'','enhancement','','2000-03-16 18:36:23',20000321114747,'','','All','P2','CCC/CCCCCC','Other',5,'7.00','Administration','','',0,'',0);
--#
-- source: t/group_by.test:208
INSERT INTO t1 VALUES (21,0,0,'','enhancement','','2000-03-16 18:37:23',20000321114747,'','','All','P2','CCC/CCCCCC','Other',5,'7.00','Administration','','',0,'',0);
--#
-- source: t/group_by.test:209
INSERT INTO t1 VALUES (22,0,0,'','enhancement','','2000-03-16 18:38:16',20000321114747,'','','All','P2','CCC/CCCCCC','Other',5,'7.00','Administration','','',0,'',0);
--#
-- source: t/group_by.test:210
INSERT INTO t1 VALUES (23,0,0,'','normal','','2000-03-16 18:58:12',20000321114747,'','','All','P2','CCC/CCCCCC','Other',5,'7.00','DDDDDDDDD','','',0,'',0);
--#
-- source: t/group_by.test:211
INSERT INTO t1 VALUES (24,0,0,'','normal','','2000-03-17 11:08:10',20000321114747,'','','All','P2','AAAAAAAA-AAA','PC',3,'2.8','Web Interface','','',0,'',0);
--#
-- source: t/group_by.test:212
INSERT INTO t1 VALUES (25,0,0,'','normal','','2000-03-17 11:10:45',20000321114747,'','','All','P2','AAAAAAAA-AAA','PC',3,'2.8','Web Interface','','',0,'',0);
--#
-- source: t/group_by.test:213
INSERT INTO t1 VALUES (26,0,0,'','normal','','2000-03-17 11:15:47',20000321114747,'','','All','P2','AAAAAAAA-AAA','PC',3,'2.8','Web Interface','','',0,'',0);
--#
-- source: t/group_by.test:214
INSERT INTO t1 VALUES (27,0,0,'','normal','','2000-03-17 17:45:41',20000321114747,'','','All','P2','CCC/CCCCCC','PC',5,'7.00','DDDDDDDDD','','',0,'',0);
--#
-- source: t/group_by.test:215
INSERT INTO t1 VALUES (28,0,0,'','normal','','2000-03-20 09:51:45',20000321114747,'','','Windows NT','P2','TestProduct','PC',8,'other','TestComponent','','',0,'',0);
--#
-- source: t/group_by.test:216
INSERT INTO t1 VALUES (29,0,0,'','normal','','2000-03-20 11:15:09',20000321114747,'','','All','P5','AAAAAAAA-AAA','PC',3,'2.8','Web Interface','','',0,'',0);
--#
-- source: t/group_by.test:217
CREATE TABLE t2 (
  value tinytext,
  program varchar(64),
  initialowner tinytext NOT NULL,
  initialqacontact tinytext NOT NULL,
  description mediumtext NOT NULL
);
--#
-- source: t/group_by.test:225
INSERT INTO t2 VALUES ('TestComponent','TestProduct','id0001','','');
--#
-- source: t/group_by.test:226
INSERT INTO t2 VALUES ('BBBBBBBBBBBBB - conversion','AAAAA','id0001','','');
--#
-- source: t/group_by.test:227
INSERT INTO t2 VALUES ('BBBBBBBBBBBBB - generic','AAAAA','id0001','','');
--#
-- source: t/group_by.test:228
INSERT INTO t2 VALUES ('TestComponent2','TestProduct','id0001','','');
--#
-- source: t/group_by.test:229
INSERT INTO t2 VALUES ('BBBBBBBBBBBBB - eeeeeeeee','AAAAA','id0001','','');
--#
-- source: t/group_by.test:230
INSERT INTO t2 VALUES ('kkkkkkkkkkk lllllllllll','AAAAA','id0001','','');
--#
-- source: t/group_by.test:231
INSERT INTO t2 VALUES ('Test Procedures','AAAAA','id0001','','');
--#
-- source: t/group_by.test:232
INSERT INTO t2 VALUES ('Documentation','AAAAA','id0003','','');
--#
-- source: t/group_by.test:233
INSERT INTO t2 VALUES ('DDDDDDDDD','CCC/CCCCCC','id0002','','');
--#
-- source: t/group_by.test:234
INSERT INTO t2 VALUES ('Eeeeeeee Lite','CCC/CCCCCC','id0002','','');
--#
-- source: t/group_by.test:235
INSERT INTO t2 VALUES ('Eeeeeeee Full','CCC/CCCCCC','id0002','','');
--#
-- source: t/group_by.test:236
INSERT INTO t2 VALUES ('Administration','CCC/CCCCCC','id0002','','');
--#
-- source: t/group_by.test:237
INSERT INTO t2 VALUES ('Distribution','CCC/CCCCCC','id0002','','');
--#
-- source: t/group_by.test:238
INSERT INTO t2 VALUES ('Setup','CCC/CCCCCC','id0002','','');
--#
-- source: t/group_by.test:239
INSERT INTO t2 VALUES ('Unspecified','CCC/CCCCCC','id0002','','');
--#
-- source: t/group_by.test:240
INSERT INTO t2 VALUES ('Web Interface','AAAAAAAA-AAA','id0001','','');
--#
-- source: t/group_by.test:241
INSERT INTO t2 VALUES ('Host communication','AAAAA','id0001','','');
--#
-- source: t/group_by.test:245
select value,description,bug_id from t2 left join t1 on t2.program=t1.product and t2.value=t1.component where program="AAAAA";
--#
-- source: t/group_by.test:247
select value,description,COUNT(bug_id) from t2 left join t1 on t2.program=t1.product and t2.value=t1.component where program="AAAAA" group by value;
--#
-- source: t/group_by.test:249
select value,description,COUNT(bug_id) from t2 left join t1 on t2.program=t1.product and t2.value=t1.component where program="AAAAA" group by value having COUNT(bug_id) IN (0,2);
--#
-- source: t/group_by.test:253
select row_number() over (), value,description,COUNT(DISTINCT bug_id) from t2 left join t1 on t2.program=t1.product and t2.value=t1.component where program="AAAAA" group by value having COUNT(DISTINCT bug_id) IN (0,2);
--#
-- source: t/group_by.test:262
create table t1 (foo int);
--#
-- source: t/group_by.test:264
select 1+1, "a",count(*) from t1 where foo in (2);
--#
-- source: t/group_by.test:266
select 1+1,"a",count(*) from t1 where foo in (2);
--#
-- source: t/group_by.test:272
CREATE TABLE t1 (
  spID int(10) unsigned,
  userID int(10) unsigned,
  score smallint(5) unsigned,
  key (spid),
  key (score)
);
--#
-- source: t/group_by.test:280
INSERT INTO t1 VALUES (1,1,1),(2,2,2),(2,1,1),(3,3,3),(4,3,3),(5,3,3),(6,3,3),(7,3,3);
--#
-- source: t/group_by.test:282
explain select userid,count(*) from t1 group by userid order by userid desc;
--#
-- source: t/group_by.test:283
explain select userid,count(*) from t1 group by userid order by null;
--#
-- source: t/group_by.test:284
select userid,count(*) from t1 group by userid order by userid desc;
--#
-- source: t/group_by.test:285
select userid,count(*) from t1 group by userid having (count(*)+1) IN (4,3) order by userid desc;
--#
-- source: t/group_by.test:286
select userid,count(*) from t1 group by userid having 3  IN (1,COUNT(*)) order by userid desc;
--#
-- source: t/group_by.test:287
explain select spid,count(*) from t1 where spid between 1 and 2 group by spid order by spid desc;
--#
-- source: t/group_by.test:288
explain select spid,count(*) from t1 where spid between 1 and 2 group by spid;
--#
-- source: t/group_by.test:289
explain select spid,count(*) from t1 where spid between 1 and 2 group by spid order by null;
--#
-- source: t/group_by.test:290
select spid,count(*) from t1 where spid between 1 and 2 group by spid;
--#
-- source: t/group_by.test:291
select spid,count(*) from t1 where spid between 1 and 2 group by spid order by spid desc;
--#
-- source: t/group_by.test:292
explain select sql_big_result spid,sum(userid) from t1 group by spid order by spid desc;
--#
-- source: t/group_by.test:293
explain select sql_big_result spid,sum(userid) from t1 group by spid order by null;
--#
-- source: t/group_by.test:294
select sql_big_result spid,sum(userid) from t1 group by spid order by spid desc;
--#
-- source: t/group_by.test:295
explain select sql_big_result score,count(*) from t1 group by score order by score desc;
--#
-- source: t/group_by.test:296
explain select sql_big_result score,count(*) from t1 group by score order by null;
--#
-- source: t/group_by.test:297
select sql_big_result score,count(*) from t1 group by score order by score desc;
--#
-- source: t/group_by.test:302
create table t1 (a date default null, b date default null);
--#
-- source: t/group_by.test:303
insert t1 values ('1999-10-01','2000-01-10'), ('1997-01-01','1998-10-01');
--#
-- source: t/group_by.test:304
select a,min(b) c,count(distinct rand()) from t1 group by a having c<a + interval 1 day;
--#
-- source: t/group_by.test:309
CREATE TABLE t1 (a char(1));
--#
-- source: t/group_by.test:310
INSERT INTO t1 VALUES ('A'),('B'),('A'),('B'),('A'),('B'),(NULL),('a'),('b'),(NULL),('A'),('B'),(NULL);
--#
-- source: t/group_by.test:316
SELECT a,count(*) FROM t1 GROUP BY a;
--#
-- source: t/group_by.test:328
SELECT a FROM t1 GROUP BY a ORDER BY a;
--#
-- source: t/group_by.test:330
SELECT a,count(*) FROM t1 GROUP BY a ORDER BY a;
--#
-- source: t/group_by.test:348
CREATE TABLE t1 (
  `a` char(193) default NULL,
  `b` char(63) default NULL
);
--#
-- source: t/group_by.test:352
INSERT INTO t1 VALUES ('abc','def'),('hij','klm');
--#
-- source: t/group_by.test:353
SELECT CONCAT(a, b) FROM t1 GROUP BY 1;
--#
-- source: t/group_by.test:354
SELECT CONCAT(a, b),count(*) FROM t1 GROUP BY 1;
--#
-- source: t/group_by.test:355
SELECT CONCAT(a, b),count(distinct a) FROM t1 GROUP BY 1;
--#
-- source: t/group_by.test:356
SELECT 1 FROM t1 GROUP BY CONCAT(a, b);
--#
-- source: t/group_by.test:357
INSERT INTO t1 values ('hij','klm');
--#
-- source: t/group_by.test:365
create table t1 (One int unsigned, Two int unsigned, Three int unsigned, Four int unsigned);
--#
-- source: t/group_by.test:366
insert into t1 values (1,2,1,4),(1,2,2,4),(1,2,3,4),(1,2,4,4),(1,1,1,4),(1,1,2,4),(1,1,3,4),(1,1,4,4),(1,3,1,4),(1,3,2,4),(1,3,3,4),(1,3,4,4);
--#
-- source: t/group_by.test:368
select One, Two, sum(Four) from t1 group by One,Two;
--#
-- source: t/group_by.test:371
create table t1 (id integer primary key not null auto_increment, gender char(1));
--#
-- source: t/group_by.test:372
insert into t1 values (NULL, 'M'), (NULL, 'F'),(NULL, 'F'),(NULL, 'F'),(NULL, 'M');
--#
-- source: t/group_by.test:373
create table t2 (user_id integer not null, date date);
--#
-- source: t/group_by.test:374
insert into t2 values (1, '2002-06-09'),(2, '2002-06-09'),(1, '2002-06-09'),(3, '2002-06-09'),(4, '2002-06-09'),(4, '2002-06-09');
--#
-- source: t/group_by.test:375
select u.gender as gender, count(distinct  u.id) as dist_count, (count(distinct u.id)/5*100) as percentage from t1 u, t2 l where l.user_id = u.id group by u.gender;
--#
-- source: t/group_by.test:376
select u.gender as  gender, count(distinct  u.id) as dist_count, (count(distinct u.id)/5*100) as percentage from t1 u, t2 l where l.user_id = u.id group by u.gender  order by percentage;
--#
-- source: t/group_by.test:383
CREATE TABLE t1 (ID1 int, ID2 int, ID int NOT NULL AUTO_INCREMENT,PRIMARY KEY(ID
));
--#
-- source: t/group_by.test:385
insert into t1 values (1,244,NULL),(2,243,NULL),(134,223,NULL),(185,186,NULL);
--#
-- source: t/group_by.test:387
select S.ID as xID, S.ID1 as xID1 from t1 as S left join t1 as yS  on S.ID1 between yS.ID1 and yS.ID2;
--#
-- source: t/group_by.test:388
select S.ID as xID, S.ID1 as xID1, repeat('*',count(distinct yS.ID)) as Level from t1 as S left join t1 as yS  on S.ID1 between yS.ID1 and yS.ID2 group by xID order by xID1;
--#
-- source: t/group_by.test:395
CREATE TABLE t1 (
  pid int(11) unsigned NOT NULL default '0',
  c1id int(11) unsigned default NULL,
  c2id int(11) unsigned default NULL,
  value int(11) unsigned NOT NULL default '0',
  UNIQUE KEY pid2 (pid,c1id,c2id),
  UNIQUE KEY pid (pid,value)
) ENGINE=INNODB;
--#
-- source: t/group_by.test:404
INSERT INTO t1 VALUES (1, 1, NULL, 1),(1, 2, NULL, 2),(1, NULL, 3, 3),(1, 4, NULL, 4),(1, 5, NULL, 5);
--#
-- source: t/group_by.test:406
CREATE TABLE t2 (
  id int(11) unsigned NOT NULL default '0',
  active enum('Yes','No') NOT NULL default 'Yes',
  PRIMARY KEY  (id)
) ENGINE=INNODB;
--#
-- source: t/group_by.test:412
INSERT INTO t2 VALUES (1, 'Yes'),(2, 'No'),(4, 'Yes'),(5, 'No');
--#
-- source: t/group_by.test:414
CREATE TABLE t3 (
  id int(11) unsigned NOT NULL default '0',
  active enum('Yes','No') NOT NULL default 'Yes',
  PRIMARY KEY  (id)
);
--#
-- source: t/group_by.test:419
INSERT INTO t3 VALUES (3, 'Yes');
--#
-- source: t/group_by.test:422
select * from t1 AS m LEFT JOIN t2 AS c1 ON m.c1id = 
c1.id AND c1.active = 'Yes' LEFT JOIN t3 AS c2 ON m.c2id = c2.id AND 
c2.active = 'Yes' WHERE m.pid=1  AND (c1.id IS NOT NULL OR c2.id IS NOT NULL);
--#
-- source: t/group_by.test:425
select max(value) from t1 AS m LEFT JOIN t2 AS c1 ON 
m.c1id = c1.id AND c1.active = 'Yes' LEFT JOIN t3 AS c2 ON m.c2id = 
c2.id AND c2.active = 'Yes' WHERE m.pid=1  AND (c1.id IS NOT NULL OR c2.id IS 
NOT NULL);
--#
-- source: t/group_by.test:435
create table t1 (a blob null);
--#
-- source: t/group_by.test:436
insert into t1 values (NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(""),(""),(""),("b");
--#
-- source: t/group_by.test:437
select a,count(*) from t1 group by a;
--#
-- source: t/group_by.test:446
create table t1 (a int not null, b int not null);
--#
-- source: t/group_by.test:447
insert into t1 values (1,1),(1,2),(3,1),(3,2),(2,2),(2,1);
--#
-- source: t/group_by.test:448
create table t2 (a int not null, b int not null, key(a));
--#
-- source: t/group_by.test:449
insert into t2 values (1,3),(3,1),(2,2),(1,1);
--#
-- source: t/group_by.test:451
select t1.a,t2.b from t1,t2 where t1.a=t2.a group by t1.a,t2.b;
--#
-- source: t/group_by.test:452
select t1.a,t2.b from t1,t2 where t1.a=t2.a group by t1.a,t2.b ORDER BY NULL;
--#
-- source: t/group_by.test:454
explain select t1.a,t2.b from t1,t2 where t1.a=t2.a group by t1.a,t2.b;
--#
-- source: t/group_by.test:456
explain select t1.a,t2.b from t1,t2 where t1.a=t2.a group by t1.a,t2.b ORDER BY NULL;
--#
-- source: t/group_by.test:464
insert into t1 values (1, 4),(10, 40),(1, 4),(10, 43),(1, 4),(10, 41),(1, 4),(10, 43),(1, 4);
--#
-- source: t/group_by.test:465
select a, MAX(b), INTERVAL (MAX(b), 1,3,10,30,39,40,50,60,100,1000) from t1 group by a;
--#
-- source: t/group_by.test:466
select a, MAX(b), CASE MAX(b) when 4 then 4 when 43 then 43 else 0 end from t1 group by a;
--#
-- source: t/group_by.test:467
select a, MAX(b), FIELD(MAX(b), '43', '4', '5') from t1 group by a;
--#
-- source: t/group_by.test:468
select a, MAX(b), CONCAT_WS(MAX(b), '43', '4', '5') from t1 group by a;
--#
-- source: t/group_by.test:469
select a, MAX(b), ELT(MAX(b), 'a', 'b', 'c', 'd', 'e', 'f') from t1 group by a;
--#
-- source: t/group_by.test:470
select a, MAX(b), MAKE_SET(MAX(b), 'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h') from t1 group by a;
--#
-- source: t/group_by.test:477
create table t1 (id int not null, qty int not null);
--#
-- source: t/group_by.test:478
insert into t1 values (1,2),(1,3),(2,4),(2,5);
--#
-- source: t/group_by.test:479
select id, sum(qty) as sqty, count(qty) as cqty from t1 group by id having sum(qty)>2 and cqty>1;
--#
-- source: t/group_by.test:480
select id, sum(qty) as sqty from t1 group by id having sqty>2 and count(qty)>1;
--#
-- source: t/group_by.test:481
select id, sum(qty) as sqty, count(qty) as cqty from t1 group by id having sqty>2 and cqty>1;
--#
-- source: t/group_by.test:482
select id, sum(qty) as sqty, count(qty) as cqty from t1 group by id having sum(qty)>2 and count(qty)>1;
--#
-- source: t/group_by.test:483
select count(*), case interval(qty,2,3,4,5,6,7,8) when -1 then NULL when 0 then "zero" when 1 then "one" when 2 then "two" end as category from t1 group by category;
--#
-- source: t/group_by.test:484
select count(*), interval(qty,2,3,4,5,6,7,8) as category from t1 group by category;
--#
-- source: t/group_by.test:490
CREATE TABLE t1 (
  userid int(10) unsigned,
  score smallint(5) unsigned,
  key (score)
);
--#
-- source: t/group_by.test:495
INSERT INTO t1 VALUES (1,1),(2,2),(1,1),(3,3),(3,3),(3,3),(3,3),(3,3);
--#
-- source: t/group_by.test:497
SELECT userid,count(*) FROM t1 GROUP BY userid ORDER BY userid DESC;
--#
-- source: t/group_by.test:498
EXPLAIN SELECT userid,count(*) FROM t1 GROUP BY userid ORDER BY userid DESC;
--#
-- source: t/group_by.test:500
CREATE TABLE t1 (
  i int(11) default NULL,
  j int(11) default NULL
);
--#
-- source: t/group_by.test:504
INSERT INTO t1 VALUES (1,2),(2,3),(4,5),(3,5),(1,5),(23,5);
--#
-- source: t/group_by.test:507
SELECT i, COUNT(DISTINCT(i)) FROM t1 GROUP BY j ORDER BY NULL;
--#
-- source: t/group_by.test:508
explain SELECT i, COUNT(DISTINCT(i)) FROM t1 GROUP BY j ORDER BY NULL;
--#
-- source: t/group_by.test:514
insert into t1 values(null);
--#
-- source: t/group_by.test:515
select min(a) is null from t1;
--#
-- source: t/group_by.test:516
select min(a) is null or null from t1;
--#
-- source: t/group_by.test:517
select 1 and min(a) is null from t1;
--#
-- source: t/group_by.test:521
create table t1 ( col1 int, col2 int );
--#
-- source: t/group_by.test:522
insert into t1 values (1,1),(1,2),(1,3),(2,1),(2,2);
--#
-- source: t/group_by.test:523
select group_concat( distinct col1 ) as alias from t1
  group by col2 having alias like '%';
--#
-- source: t/group_by.test:532
CREATE TABLE t1 (a INTEGER, b INTEGER, c INTEGER);
--#
-- source: t/group_by.test:533
INSERT INTO t1 (a,b) VALUES (1,2),(1,3),(2,5);
--#
-- source: t/group_by.test:535
SELECT a, 0.1*0+1 r2, SUM(1) r1 FROM t1 WHERE a = 1 GROUP BY a HAVING r1>1 AND r2=1;
--#
-- source: t/group_by.test:537
SELECT a, ROUND(RAND(100)*10) r2, SUM(1) r1 FROM t1 GROUP BY a;
--#
-- source: t/group_by.test:545
SELECT a, ROUND(RAND(100)*10) r2, SUM(1) r1 FROM t1 GROUP BY a
  HAVING r1>=1 AND r2<=7 AND r2 > 0;
--#
-- source: t/group_by.test:549
SELECT a, ROUND(RAND(100)*10) r2, SUM(1) r1 FROM t1 GROUP BY a
  HAVING r1>=1 AND (SELECT r2<=7 AND r2 > 0 FROM t1 AS t2 LIMIT 1);
--#
-- source: t/group_by.test:557
SELECT a, ROUND(RAND(100)*10) r2, SUM(1) r1 FROM t1 WHERE a = 1
 GROUP BY a HAVING r1>1 AND r2<=2;
--#
-- source: t/group_by.test:560
SELECT a, ROUND(RAND(100)*10) r2, SUM(1) r1 FROM t1 WHERE a = 1
 GROUP BY a HAVING r1>1 AND r2<=2 ORDER BY a+r2+r1;
--#
-- source: t/group_by.test:562
SELECT a,SUM(b) FROM t1 WHERE a=1 GROUP BY c;
--#
-- source: t/group_by.test:563
SELECT a*SUM(b) FROM t1 WHERE a=1 GROUP BY c;
--#
-- source: t/group_by.test:564
SELECT SUM(a)*SUM(b) FROM t1 WHERE a=1 GROUP BY c;
--#
-- source: t/group_by.test:565
SELECT a,SUM(b) FROM t1 WHERE a=1 GROUP BY c HAVING a=1;
--#
-- source: t/group_by.test:566
SELECT a AS d,SUM(b) FROM t1 WHERE a=1 GROUP BY c HAVING d=1;
--#
-- source: t/group_by.test:567
SELECT SUM(a)*SUM(b) AS d FROM t1 WHERE a=1 GROUP BY c HAVING d > 0;
--#
-- source: t/group_by.test:569
SELECT a, ROUND(RAND(100)*10) r2 FROM t1;
--#
-- source: t/group_by.test:571
SELECT ROUND(RAND(100)*10) r2 FROM t1 GROUP BY r2;
--#
-- source: t/group_by.test:577
INSERT INTO t1 VALUES (NULL),(1);
--#
-- source: t/group_by.test:578
SELECT DISTINCT STD(i)+0 as splus0, i+0 as plain FROM t1 GROUP BY i ;
--#
-- source: t/group_by.test:583
create table t1(a int) ENGINE=INNODB;
--#
-- source: t/group_by.test:584
insert into t1 values (0),(1),(2),(3),(4),(5),(6),(8),(9);
--#
-- source: t/group_by.test:585
create table t2 (
  a int,
  b varchar(200) NOT NULL,
  c varchar(50) NOT NULL,
  d varchar(100) NOT NULL,
  primary key (a,b(132),c,d),
  key a (a,b)
) ENGINE=INNODB charset=utf8mb3;
--#
-- source: t/group_by.test:594
insert into t2 select 
   x3.a,  
   concat('val-', x3.a + 3*x4.a), 
   concat('val-', @a:=x3.a + 3*x4.a + 12*C.a), 
   concat('val-', @a + 120*D.a)
from t1 x3, t1 x4, t1 C, t1 D where x3.a < 3 and x4.a < 4 and D.a < 4
order by x3.a, x4.a, C.a, D.a;
--#
-- source: t/group_by.test:602
delete from t2  where a = 2 and b = 'val-2' order by a,b,c,d limit 30;
--#
-- source: t/group_by.test:605
explain select c from t2 where a = 2 and b = 'val-2' group by c;
--#
-- source: t/group_by.test:607
select c from t2 where a = 2 and b = 'val-2' group by c;
--#
-- source: t/group_by.test:612
create table t1 (b int4 unsigned not null);
--#
-- source: t/group_by.test:613
insert into t1 values(3000000000);
--#
-- source: t/group_by.test:615
select min(b) from t1;
--#
-- source: t/group_by.test:622
CREATE TABLE t1 (id int PRIMARY KEY, user_id int, hostname longtext);
--#
-- source: t/group_by.test:624
INSERT INTO t1 VALUES
  (1, 7, 'cache-dtc-af05.proxy.aol.com'),
  (2, 3, 'what.ever.com'),
  (3, 7, 'cache-dtc-af05.proxy.aol.com'),
  (4, 7, 'cache-dtc-af05.proxy.aol.com');
--#
-- source: t/group_by.test:630
SELECT hostname, COUNT(DISTINCT user_id) as no FROM t1
  WHERE hostname LIKE '%aol%'
    GROUP BY hostname;
--#
-- source: t/group_by.test:641
INSERT INTO t1 VALUES (1,2), (1,3);
--#
-- source: t/group_by.test:644
SELECT a, b FROM t1 GROUP BY 'const';
--#
-- source: t/group_by.test:645
SELECT DISTINCT a, b FROM t1 GROUP BY 'const';
--#
-- source: t/group_by.test:654
CREATE TABLE t1 (id INT, dt DATETIME);
--#
-- source: t/group_by.test:655
INSERT INTO t1 VALUES ( 1, '2005-05-01 12:30:00' );
--#
-- source: t/group_by.test:661
SELECT dt DIV 1 AS f, id FROM t1 GROUP BY f;
--#
-- source: t/group_by.test:671
CREATE TABLE t1 (id varchar(20) NOT NULL);
--#
-- source: t/group_by.test:672
INSERT INTO t1 VALUES ('trans1'), ('trans2');
--#
-- source: t/group_by.test:673
CREATE TABLE t2 (id varchar(20) NOT NULL, err_comment blob NOT NULL);
--#
-- source: t/group_by.test:674
INSERT INTO t2 VALUES ('trans1', 'a problem');
--#
-- source: t/group_by.test:675
SELECT COUNT(DISTINCT(t1.id)), LEFT(err_comment, 256) AS comment
  FROM t1 LEFT JOIN t2 ON t1.id=t2.id GROUP BY comment;
--#
-- source: t/group_by.test:684
create table t1 (f1 date);
--#
-- source: t/group_by.test:685
insert into t1 values('2005-06-06');
--#
-- source: t/group_by.test:687
select date(left(f1+0,8)) from t1 group by 1;
--#
-- source: t/group_by.test:694
CREATE TABLE t1 (n int);
--#
-- source: t/group_by.test:696
SELECT n+1 AS n FROM t1 GROUP BY n;
--#
-- source: t/group_by.test:703
create table t1(f1 varchar(5) key);
--#
-- source: t/group_by.test:705
select sql_buffer_result max(f1) is null from t1;
--#
-- source: t/group_by.test:706
select sql_buffer_result max(f1)+1 from t1;
--#
-- source: t/group_by.test:715
SELECT a FROM t1 GROUP BY 'a';
--#
-- source: t/group_by.test:716
SELECT a FROM t1 GROUP BY "a";
--#
-- source: t/group_by.test:719
SELECT a FROM t1 GROUP BY `a`;
--#
-- source: t/group_by.test:727
SELECT a FROM t1 HAVING 'a' > 1;
--#
-- source: t/group_by.test:728
SELECT a FROM t1 HAVING "a" > 1;
--#
-- source: t/group_by.test:729
SELECT a FROM t1 HAVING `a` > 1;
--#
-- source: t/group_by.test:731
SELECT a FROM t1 ORDER BY 'a' DESC;
--#
-- source: t/group_by.test:732
SELECT a FROM t1 ORDER BY "a" DESC;
--#
-- source: t/group_by.test:733
SELECT a FROM t1 ORDER BY `a` DESC;
--#
-- source: t/group_by.test:740
CREATE TABLE t1 (
    f1 int(10) unsigned NOT NULL auto_increment primary key,
    f2 varchar(100) NOT NULL default ''
);
--#
-- source: t/group_by.test:744
CREATE TABLE t2 (
    f1 varchar(10) NOT NULL default '',
    f2 char(3) NOT NULL default '',
    PRIMARY KEY  (`f1`),
    KEY `k1` (`f2`,`f1`)
);
--#
-- source: t/group_by.test:751
INSERT INTO t1 values(NULL, '');
--#
-- source: t/group_by.test:752
INSERT INTO `t2` VALUES ('486878','WDT'),('486910','WDT');
--#
-- source: t/group_by.test:753
SELECT SQL_BUFFER_RESULT avg(t2.f1) FROM t1, t2 where t2.f2 = 'SIR' GROUP BY t1.f1;
--#
-- source: t/group_by.test:754
SELECT avg(t2.f1) FROM t1, t2 where t2.f2 = 'SIR' GROUP BY t1.f1;
--#
-- source: t/group_by.test:764
create table t1 (c1 char(3), c2 char(3));
--#
-- source: t/group_by.test:765
create table t2 (c3 char(3), c4 char(3));
--#
-- source: t/group_by.test:766
insert into t1 values ('aaa', 'bb1'), ('aaa', 'bb2');
--#
-- source: t/group_by.test:767
insert into t2 values ('aaa', 'bb1'), ('aaa', 'bb2');
--#
-- source: t/group_by.test:772
select t1.c1 as c2 from t1, t2 where t1.c2 = t2.c4
group by c2;
--#
-- source: t/group_by.test:778
select t1.c1 as c2 from t1, t2 where t1.c2 = t2.c4
group by t1.c1;
--#
-- source: t/group_by.test:786
CREATE TABLE t1 (a tinyint(3), b varchar(255), PRIMARY KEY  (a));
--#
-- source: t/group_by.test:788
INSERT INTO t1 VALUES (1,'-----'), (6,'Allemagne'), (17,'Autriche'), 
    (25,'Belgique'), (54,'Danemark'), (62,'Espagne'), (68,'France');
--#
-- source: t/group_by.test:791
CREATE TABLE t2 (a tinyint(3), b tinyint(3), PRIMARY KEY  (a), KEY b (b));
--#
-- source: t/group_by.test:793
INSERT INTO t2 VALUES (1,1), (2,1), (6,6), (18,17), (15,25), (16,25),
 (17,25), (10,54), (5,62),(3,68);
--#
-- source: t/group_by.test:796
CREATE VIEW v1 AS select t1.a, concat(t1.b,'') AS b, t1.b as real_b from t1;
--#
-- source: t/group_by.test:801
explain 
SELECT straight_join v1.a, v1.b, v1.real_b from t2, v1
where t2.b=v1.a GROUP BY t2.b;
--#
-- source: t/group_by.test:804
SELECT straight_join v1.a, v1.b, v1.real_b from t2, v1
where t2.b=v1.a GROUP BY t2.b;
--#
-- source: t/group_by.test:813
CREATE TABLE t1 (a INT PRIMARY KEY, b INT, key (b));
--#
-- source: t/group_by.test:816
INSERT INTO t1 SELECT  a + 1 , MOD(a + 1 , 20) FROM t1;
--#
-- source: t/group_by.test:817
INSERT INTO t1 SELECT  a + 2 , MOD(a + 2 , 20) FROM t1;
--#
-- source: t/group_by.test:818
INSERT INTO t1 SELECT  a + 4 , MOD(a + 4 , 20) FROM t1;
--#
-- source: t/group_by.test:819
INSERT INTO t1 SELECT  a + 8 , MOD(a + 8 , 20) FROM t1;
--#
-- source: t/group_by.test:820
INSERT INTO t1 SELECT  a + 16, MOD(a + 16, 20) FROM t1;
--#
-- source: t/group_by.test:821
INSERT INTO t1 SELECT  a + 32, MOD(a + 32, 20) FROM t1;
--#
-- source: t/group_by.test:822
INSERT INTO t1 SELECT  a + 64, MOD(a + 64, 20) FROM t1;
--#
-- source: t/group_by.test:824
SELECT MIN(b), MAX(b) from t1;
--#
-- source: t/group_by.test:826
EXPLAIN SELECT b, sum(1) FROM t1 GROUP BY b;
--#
-- source: t/group_by.test:827
EXPLAIN SELECT SQL_BIG_RESULT b, sum(1) FROM t1 GROUP BY b;
--#
-- source: t/group_by.test:828
SELECT b, sum(1) FROM t1 GROUP BY b;
--#
-- source: t/group_by.test:829
SELECT SQL_BIG_RESULT b, sum(1) FROM t1 GROUP BY b;
--#
-- source: t/group_by.test:836
INSERT INTO t1 VALUES (1,1),(2,1),(3,2),(4,2),(5,3),(6,3);
--#
-- source: t/group_by.test:839
SELECT MAX(a)-MIN(a) FROM t1 GROUP BY b;
--#
-- source: t/group_by.test:840
SELECT CEILING(MIN(a)) FROM t1 GROUP BY b;
--#
-- source: t/group_by.test:841
SELECT CASE WHEN AVG(a)>=0 THEN 'Positive' ELSE 'Negative' END FROM t1 
 GROUP BY b;
--#
-- source: t/group_by.test:843
SELECT a + 1 FROM t1 GROUP BY a;
--#
-- source: t/group_by.test:845
SELECT a + b FROM t1 GROUP BY b;
--#
-- source: t/group_by.test:846
SELECT (SELECT t1_outer.a FROM t1 AS t1_inner GROUP BY b LIMIT 1) 
  FROM t1 AS t1_outer;
--#
-- source: t/group_by.test:848
SELECT 1 FROM t1 as t1_outer GROUP BY a 
  HAVING (SELECT t1_outer.a FROM t1 AS t1_inner GROUP BY b LIMIT 1);
--#
-- source: t/group_by.test:851
SELECT (SELECT t1_outer.a FROM t1 AS t1_inner LIMIT 1) 
  FROM t1 AS t1_outer GROUP BY t1_outer.b;
--#
-- source: t/group_by.test:854
SELECT 1 FROM t1 as t1_outer GROUP BY a 
  HAVING (SELECT t1_outer.b FROM t1 AS t1_inner LIMIT 1);
--#
-- source: t/group_by.test:856
SELECT (SELECT SUM(t1_inner.a) FROM t1 AS t1_inner LIMIT 1) 
  FROM t1 AS t1_outer GROUP BY t1_outer.b;
--#
-- source: t/group_by.test:858
SELECT (SELECT SUM(t1_inner.a) FROM t1 AS t1_inner GROUP BY t1_inner.b LIMIT 1)
  FROM t1 AS t1_outer;
--#
-- source: t/group_by.test:862
SELECT (SELECT SUM(t1_outer.a) FROM t1 AS t1_inner LIMIT 1) 
  FROM t1 AS t1_outer GROUP BY t1_outer.b;
--#
-- source: t/group_by.test:869
SELECT (SELECT SUM(t1_outer.a+0*t1_inner.a) FROM t1 AS t1_inner LIMIT 1) 
  FROM t1 AS t1_outer GROUP BY t1_outer.b;
--#
-- source: t/group_by.test:880
SELECT 1 FROM t1 as t1_outer 
  WHERE (SELECT t1_outer.b FROM t1 AS t1_inner GROUP BY t1_inner.b LIMIT 1);
--#
-- source: t/group_by.test:883
SELECT b FROM t1 GROUP BY b HAVING CEILING(b) > 0;
--#
-- source: t/group_by.test:885
SELECT 1 FROM t1 GROUP BY b HAVING b = 2 OR b = 3 OR SUM(a) > 12;
--#
-- source: t/group_by.test:886
SELECT 1 FROM t1 GROUP BY b HAVING ROW (b,b) = ROW (1,1);
--#
-- source: t/group_by.test:889
SELECT 1 FROM t1 GROUP BY b HAVING a = 2;
--#
-- source: t/group_by.test:891
SELECT 1 FROM t1 GROUP BY SUM(b);
--#
-- source: t/group_by.test:894
SELECT b
FROM t1 AS t1_outer
GROUP BY a
HAVING t1_outer.a IN
  (SELECT SUM(t1_inner.b) + t1_outer.b
   FROM t1 AS t1_inner
   GROUP BY t1_inner.a
   HAVING SUM(t1_inner.b) + t1_outer.b > 5
  );
--#
-- source: t/group_by.test:911
select * from t1 group by f1;
--#
-- source: t/group_by.test:913
select * from t1 group by f2;
--#
-- source: t/group_by.test:914
select * from t1 group by f1, f2;
--#
-- source: t/group_by.test:916
select t1.f1,t.* from t1, t1 t group by 1;
--#
-- source: t/group_by.test:924
CREATE TABLE t1(
  id INT AUTO_INCREMENT PRIMARY KEY, 
  c1 INT NOT NULL, 
  c2 INT NOT NULL,
  UNIQUE KEY (c2,c1));
--#
-- source: t/group_by.test:930
INSERT INTO t1(c1,c2) VALUES (5,1), (4,1), (3,5), (2,3), (1,3);
--#
-- source: t/group_by.test:933
SELECT * FROM t1 ORDER BY c1;
--#
-- source: t/group_by.test:934
SELECT * FROM t1 GROUP BY id ORDER BY c1;
--#
-- source: t/group_by.test:937
SELECT * FROM t1 GROUP BY id ORDER BY id DESC;
--#
-- source: t/group_by.test:941
SELECT * FROM t1 GROUP BY c2 ,c1, id ORDER BY c2, c1;
--#
-- source: t/group_by.test:942
SELECT * FROM t1 GROUP BY c2, c1, id ORDER BY c2 DESC, c1;
--#
-- source: t/group_by.test:943
SELECT * FROM t1 GROUP BY c2, c1, id ORDER BY c2 DESC, c1 DESC;
--#
-- source: t/group_by.test:950
SELECT * FROM t1 GROUP BY c2  ORDER BY c2, c1;
--#
-- source: t/group_by.test:952
SELECT * FROM t1 GROUP BY c2  ORDER BY c2 DESC, c1;
--#
-- source: t/group_by.test:954
SELECT * FROM t1 GROUP BY c2  ORDER BY c2 DESC, c1 DESC;
--#
-- source: t/group_by.test:967
CREATE TABLE t1 (a INT, b INT, c INT DEFAULT 0);
--#
-- source: t/group_by.test:968
INSERT INTO t1 (a, b) VALUES (3,3), (2,2), (3,3), (2,2), (3,3), (4,4);
--#
-- source: t/group_by.test:970
SELECT COUNT(*) FROM t1 ORDER BY COUNT(*);
--#
-- source: t/group_by.test:971
SELECT COUNT(*) FROM t1 ORDER BY COUNT(*) + 1;
--#
-- source: t/group_by.test:974
SELECT COUNT(*) FROM t1 ORDER BY COUNT(*) + a;
--#
-- source: t/group_by.test:975
SELECT COUNT(*) FROM t1 ORDER BY COUNT(*), 1;
--#
-- source: t/group_by.test:976
SELECT COUNT(*) FROM t1 ORDER BY COUNT(*), a;
--#
-- source: t/group_by.test:977
SELECT COUNT(*) FROM t1 ORDER BY SUM(a);
--#
-- source: t/group_by.test:978
SELECT COUNT(*) FROM t1 ORDER BY SUM(a + 1);
--#
-- source: t/group_by.test:979
SELECT COUNT(*) FROM t1 ORDER BY SUM(a) + 1;
--#
-- source: t/group_by.test:980
SELECT COUNT(*) FROM t1 ORDER BY SUM(a), b;
--#
-- source: t/group_by.test:982
SELECT SUM(a) FROM t1 ORDER BY COUNT(b);
--#
-- source: t/group_by.test:984
SELECT t1.a FROM t1 ORDER BY (SELECT SUM(t2.a) FROM t2);
--#
-- source: t/group_by.test:987
SELECT t1.a FROM t1 ORDER BY (SELECT SUM(t2.a), t2.a FROM t2);
--#
-- source: t/group_by.test:988
SELECT t1.a FROM t1 ORDER BY (SELECT SUM(t2.a) FROM t2 ORDER BY t2.a);
--#
-- source: t/group_by.test:990
SELECT t1.a FROM t1 ORDER BY (SELECT t2.a FROM t2 ORDER BY SUM(t2.b) LIMIT 1);
--#
-- source: t/group_by.test:993
SELECT t1.a FROM t1
  WHERE t1.a = (SELECT t2.a FROM t2 ORDER BY SUM(t2.b) LIMIT 1);
--#
-- source: t/group_by.test:996
SELECT t1.a FROM t1 GROUP BY t1.a
  HAVING t1.a = (SELECT t2.a FROM t2 ORDER BY SUM(t2.a) LIMIT 1);
--#
-- source: t/group_by.test:998
SELECT t1.a FROM t1 GROUP BY t1.a
  HAVING t1.a IN (SELECT t2.a FROM t2 ORDER BY SUM(t1.b));
--#
-- source: t/group_by.test:1001
SELECT t1.a FROM t1 GROUP BY t1.a
  HAVING t1.a IN (SELECT t2.a FROM t2 ORDER BY t2.a, SUM(t2.b));
--#
-- source: t/group_by.test:1008
SELECT t1.a FROM t1
  WHERE t1.a = (SELECT t2.a FROM t2 ORDER BY SUM(t1.b));
--#
-- source: t/group_by.test:1011
SELECT 1 FROM t1 GROUP BY t1.a
  HAVING (SELECT AVG(SUM(t1.b) + 1) FROM t2 ORDER BY SUM(t2.a) LIMIT 1);
--#
-- source: t/group_by.test:1013
SELECT 1 FROM t1 GROUP BY t1.a
  HAVING (SELECT AVG(SUM(t1.b) + t2.b) FROM t2 ORDER BY SUM(t2.a) LIMIT 1);
--#
-- source: t/group_by.test:1016
SELECT 1 FROM t1 GROUP BY t1.a
  HAVING (SELECT AVG(t1.b + t2.b) FROM t2 ORDER BY SUM(t2.a) LIMIT 1);
--#
-- source: t/group_by.test:1019
SELECT 1 FROM t1 GROUP BY t1.a
  HAVING (SELECT AVG(SUM(t1.b) + 1) FROM t2 ORDER BY t2.a LIMIT 1);
--#
-- source: t/group_by.test:1021
SELECT 1 FROM t1 GROUP BY t1.a
  HAVING (SELECT AVG(SUM(t1.b) + t2.b) FROM t2 ORDER BY t2.a LIMIT 1);
--#
-- source: t/group_by.test:1024
SELECT 1 FROM t1 GROUP BY t1.a
  HAVING (SELECT AVG(t1.b + t2.b) FROM t2 ORDER BY t2.a LIMIT 1);
--#
-- source: t/group_by.test:1028
SELECT t1.a FROM t1 
  WHERE t1.a = (SELECT t2.a FROM t2 GROUP BY t2.a
                  ORDER BY SUM(t2.b), SUM(t1.b) LIMIT 1);
--#
-- source: t/group_by.test:1033
SELECT t1.a, SUM(t1.b) FROM t1 
  WHERE t1.a = (SELECT SUM(t2.b) FROM t2 GROUP BY t2.a
                  ORDER BY SUM(t2.b), SUM(t1.b) LIMIT 1)
  GROUP BY t1.a;
--#
-- source: t/group_by.test:1039
SELECT t1.a, SUM(t1.b) FROM t1 
  WHERE t1.a = (SELECT SUM(t2.b) FROM t2
                  ORDER BY SUM(t2.b) + SUM(t1.b) LIMIT 1)
  GROUP BY t1.a;
--#
-- source: t/group_by.test:1045
SELECT t1.a, SUM(t1.b) FROM t1 
  WHERE t1.a = (SELECT SUM(t2.b) FROM t2
                  ORDER BY SUM(t2.b + t1.a) LIMIT 1)
  GROUP BY t1.a;
--#
-- source: t/group_by.test:1050
SELECT t1.a FROM t1 GROUP BY t1.a
    HAVING (1, 1) = (SELECT SUM(t1.a), t1.a FROM t2 LIMIT 1);
--#
-- source: t/group_by.test:1053
select avg (
  (select
    (select sum(outr.a + innr.a) from t1 as innr limit 1) as tt
   from t1 as outr order by outr.a limit 1))
from t1 as most_outer;
--#
-- source: t/group_by.test:1060
select avg (
  (select (
    (select sum(outr.a + innr.a) from t1 as innr limit 1)) as tt
   from t1 as outr order by count(outr.a) limit 1)) as tt
from t1 as most_outer;
--#
-- source: t/group_by.test:1066
select (select sum(outr.a + t1.a) from t1 limit 1) as tt from t1 as outr order by outr.a;
--#
-- source: t/group_by.test:1074
CREATE TABLE t1 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  int_nokey int(11) NOT NULL,
  int_key int(11) NOT NULL,
  varchar_key varchar(1) NOT NULL,
  varchar_nokey varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY int_key (int_key),
  KEY varchar_key (varchar_key)
);
--#
-- source: t/group_by.test:1084
INSERT INTO t1 VALUES 
(1,5,5, 'h','h'),
(2,1,1, '{','{'),
(3,1,1, 'z','z'),
(4,8,8, 'x','x'),
(5,7,7, 'o','o'),
(6,3,3, 'p','p'),
(7,9,9, 'c','c'),
(8,0,0, 'k','k'),
(9,6,6, 't','t'),
(10,0,0,'c','c');
--#
-- source: t/group_by.test:1096
explain SELECT COUNT(varchar_key) AS x FROM t1 WHERE pk = 8 having 'foo'='bar';
--#
-- source: t/group_by.test:1097
SELECT COUNT(varchar_key) AS x FROM t1 WHERE pk = 8 having 'foo'='bar';
--#
-- source: t/group_by.test:1105
CREATE TABLE t1 (a INT, b INT,
                 PRIMARY KEY (a),
                 KEY i2(a,b));
--#
-- source: t/group_by.test:1108
INSERT INTO t1 VALUES (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8);
--#
-- source: t/group_by.test:1109
INSERT INTO t1 SELECT a + 8,b FROM t1;
--#
-- source: t/group_by.test:1110
INSERT INTO t1 SELECT a + 16,b FROM t1;
--#
-- source: t/group_by.test:1111
INSERT INTO t1 SELECT a + 32,b FROM t1;
--#
-- source: t/group_by.test:1112
INSERT INTO t1 SELECT a + 64,b FROM t1;
--#
-- source: t/group_by.test:1113
INSERT INTO t1 SELECT a + 128,b FROM t1 limit 16;
--#
-- source: t/group_by.test:1115
EXPLAIN SELECT a FROM t1 WHERE a < 2;
--#
-- source: t/group_by.test:1116
EXPLAIN SELECT a FROM t1 WHERE a < 2 ORDER BY a;
--#
-- source: t/group_by.test:1117
EXPLAIN SELECT a FROM t1 WHERE a < 2 GROUP BY a;
--#
-- source: t/group_by.test:1118
EXPLAIN SELECT a FROM t1 IGNORE INDEX (PRIMARY,i2);
--#
-- source: t/group_by.test:1119
EXPLAIN SELECT a FROM t1 IGNORE INDEX FOR JOIN (PRIMARY,i2);
--#
-- source: t/group_by.test:1135
SELECT a FROM t1 IGNORE INDEX FOR ORDER BY (PRIMARY,i2) ORDER BY a;
--#
-- source: t/group_by.test:1136
EXPLAIN SELECT a FROM t1 IGNORE INDEX FOR ORDER BY (PRIMARY)
  IGNORE INDEX FOR GROUP BY (i2) GROUP BY a;
--#
-- source: t/group_by.test:1138
EXPLAIN SELECT a FROM t1 IGNORE INDEX (PRIMARY) IGNORE INDEX FOR ORDER BY (i2);
--#
-- source: t/group_by.test:1139
EXPLAIN SELECT a FROM t1 FORCE INDEX (i2);
--#
-- source: t/group_by.test:1140
EXPLAIN SELECT a FROM t1 USE INDEX ();
--#
-- source: t/group_by.test:1141
EXPLAIN SELECT a FROM t1 USE INDEX () USE INDEX (i2);
--#
-- source: t/group_by.test:1143
EXPLAIN SELECT a FROM t1 
  FORCE INDEX (PRIMARY) 
  IGNORE INDEX FOR GROUP BY (i2)
  IGNORE INDEX FOR ORDER BY (i2)
  USE INDEX (i2);
--#
-- source: t/group_by.test:1148
EXPLAIN SELECT a FROM t1 USE INDEX (i2) USE INDEX ();
--#
-- source: t/group_by.test:1158
EXPLAIN SELECT a FROM t1 USE INDEX FOR JOIN (i2) 
  USE INDEX FOR GROUP BY (i2) GROUP BY a;
--#
-- source: t/group_by.test:1160
EXPLAIN SELECT a FROM t1 FORCE INDEX FOR JOIN (i2) 
  FORCE INDEX FOR GROUP BY (i2) GROUP BY a;
--#
-- source: t/group_by.test:1162
EXPLAIN SELECT a FROM t1 USE INDEX () IGNORE INDEX (i2);
--#
-- source: t/group_by.test:1163
EXPLAIN SELECT a FROM t1 IGNORE INDEX (i2) USE INDEX ();
--#
-- source: t/group_by.test:1165
EXPLAIN SELECT a FROM t1 
  USE INDEX FOR GROUP BY (i2) 
  USE INDEX FOR ORDER BY (i2)
  USE INDEX FOR JOIN (i2);
--#
-- source: t/group_by.test:1170
EXPLAIN SELECT a FROM t1 
  USE INDEX FOR JOIN (i2) 
  USE INDEX FOR JOIN (i2) 
  USE INDEX FOR JOIN (i2,i2);
--#
-- source: t/group_by.test:1175
EXPLAIN SELECT 1 FROM t1 WHERE a IN
  (SELECT a FROM t1 USE INDEX (i2) IGNORE INDEX (i2));
--#
-- source: t/group_by.test:1178
CREATE TABLE t2 (a INT, b INT, KEY(a));
--#
-- source: t/group_by.test:1179
INSERT INTO t2 VALUES (1, 1), (2, 2), (3,3), (4,4);
--#
-- source: t/group_by.test:1181
EXPLAIN SELECT a, SUM(b) FROM t2 GROUP BY a LIMIT 2;
--#
-- source: t/group_by.test:1182
EXPLAIN SELECT a, SUM(b) FROM t2 IGNORE INDEX (a) GROUP BY a LIMIT 2;
--#
-- source: t/group_by.test:1183
EXPLAIN SELECT 1 FROM t2 WHERE a IN
  (SELECT a FROM t1 USE INDEX (i2) IGNORE INDEX (i2));
--#
-- source: t/group_by.test:1214
EXPLAIN SELECT c,b,d FROM t1 GROUP BY c,b,d;
--#
-- source: t/group_by.test:1215
SELECT c,b,d FROM t1 GROUP BY c,b,d;
--#
-- source: t/group_by.test:1216
EXPLAIN SELECT c,b,d FROM t1 GROUP BY c,b,d ORDER BY NULL;
--#
-- source: t/group_by.test:1217
SELECT c,b,d FROM t1 GROUP BY c,b,d ORDER BY NULL;
--#
-- source: t/group_by.test:1218
EXPLAIN SELECT c,b,d FROM t1 ORDER BY c,b,d;
--#
-- source: t/group_by.test:1219
SELECT c,b,d FROM t1 ORDER BY c,b,d;
--#
-- source: t/group_by.test:1221
EXPLAIN SELECT c,b,d FROM t1 GROUP BY c,b;
--#
-- source: t/group_by.test:1222
SELECT c,b,d FROM t1 GROUP BY c,b;
--#
-- source: t/group_by.test:1223
EXPLAIN SELECT c,b   FROM t1 GROUP BY c,b;
--#
-- source: t/group_by.test:1224
SELECT c,b   FROM t1 GROUP BY c,b;
--#
-- source: t/group_by.test:1226
EXPLAIN SELECT a,b from t2 ORDER BY a,b;
--#
-- source: t/group_by.test:1227
SELECT a,b from t2 ORDER BY a,b;
--#
-- source: t/group_by.test:1228
EXPLAIN SELECT a,b from t2 GROUP BY a,b;
--#
-- source: t/group_by.test:1229
SELECT a,b from t2 GROUP BY a,b;
--#
-- source: t/group_by.test:1230
EXPLAIN SELECT a from t2 GROUP BY a;
--#
-- source: t/group_by.test:1231
SELECT a from t2 GROUP BY a;
--#
-- source: t/group_by.test:1232
EXPLAIN SELECT b from t2 GROUP BY b;
--#
-- source: t/group_by.test:1233
SELECT b from t2 GROUP BY b;
--#
-- source: t/group_by.test:1241
CREATE TABLE t1 ( a INT, b INT );
--#
-- source: t/group_by.test:1243
SELECT b c, (SELECT a FROM t1 WHERE b = c)
FROM t1;
--#
-- source: t/group_by.test:1246
SELECT b c, (SELECT a FROM t1 WHERE b = c)
FROM t1 
HAVING b = 10;
--#
-- source: t/group_by.test:1251
SELECT MAX(b) c, (SELECT a FROM t1 WHERE b = c)
FROM t1 
HAVING b = 10;
--#
-- source: t/group_by.test:1274
INSERT INTO t1 VALUES (2, 1);
--#
-- source: t/group_by.test:1292
INSERT INTO t1 VALUES (1), (10);
--#
-- source: t/group_by.test:1295
SELECT COUNT(i) FROM t1;
--#
-- source: t/group_by.test:1296
SELECT COUNT(i) FROM t1 WHERE i > 1;
--#
-- source: t/group_by.test:1307
INSERT INTO t1 VALUES (4, 40), (1, 10), (2, 20), (2, 20), (3, 30);
--#
-- source: t/group_by.test:1310
SELECT (SELECT t1.a) aa, COUNT(DISTINCT b) FROM t1 GROUP BY aa;
--#
-- source: t/group_by.test:1312
SELECT (SELECT (SELECT t1.a)) aa, COUNT(DISTINCT b) FROM t1 GROUP BY aa;
--#
-- source: t/group_by.test:1316
SELECT (SELECT t1.a) aa, COUNT(DISTINCT b) FROM t1 GROUP BY aa+0;
--#
-- source: t/group_by.test:1319
SELECT (SELECT t1.a) aa, COUNT(DISTINCT b) FROM t1 GROUP BY -aa;
--#
-- source: t/group_by.test:1323
EXPLAIN
SELECT (SELECT t1.a) aa, COUNT(DISTINCT b) FROM t1 GROUP BY aa+0;
--#
-- source: t/group_by.test:1326
EXPLAIN
SELECT (SELECT t1.a) aa, COUNT(DISTINCT b) FROM t1 GROUP BY -aa;
--#
-- source: t/group_by.test:1332
SELECT (SELECT tt.a FROM t1 tt LIMIT 1) aa, COUNT(DISTINCT b) FROM t1
  GROUP BY aa;
--#
-- source: t/group_by.test:1335
CREATE TABLE t2 SELECT DISTINCT a FROM t1;
--#
-- source: t/group_by.test:1340
SELECT (SELECT t2.a FROM t2 WHERE t2.a = t1.a) aa, b, COUNT(DISTINCT b)
  FROM t1 GROUP BY aa, b;
--#
-- source: t/group_by.test:1342
SELECT (SELECT t2.a FROM t2 WHERE t2.a = t1.a) aa, b, COUNT(         b)
  FROM t1 GROUP BY aa, b;
--#
-- source: t/group_by.test:1347
SELECT (SELECT t2.a FROM t2 WHERE t2.a = t1.a) aa, b, COUNT(DISTINCT b)
  FROM t1 GROUP BY aa, b ORDER BY -aa, -b;
--#
-- source: t/group_by.test:1349
SELECT (SELECT t2.a FROM t2 WHERE t2.a = t1.a) aa, b, COUNT(         b)
  FROM t1 GROUP BY aa, b ORDER BY -aa, -b;
--#
-- source: t/group_by.test:1360
CREATE TABLE t2 (a INT PRIMARY KEY);
--#
-- source: t/group_by.test:1363
EXPLAIN SELECT MIN(t2.a) FROM t2 LEFT JOIN t1 ON t2.a = t1.a;
--#
-- source: t/group_by.test:1364
SELECT MIN(t2.a) FROM t2 LEFT JOIN t1 ON t2.a = t1.a;
--#
-- source: t/group_by.test:1365
EXPLAIN SELECT MAX(t2.a) FROM t2 LEFT JOIN t1 ON t2.a = t1.a;
--#
-- source: t/group_by.test:1366
SELECT MAX(t2.a) FROM t2 LEFT JOIN t1 ON t2.a = t1.a;
--#
-- source: t/group_by.test:1378
SELECT SUBSTRING(a,1,10), LENGTH(a), GROUP_CONCAT(b) FROM t1 GROUP BY a;
--#
-- source: t/group_by.test:1381
SELECT SUBSTRING(a,1,10), LENGTH(a) FROM t1 GROUP BY a;
--#
-- source: t/group_by.test:1389
CREATE TABLE t1(f1 INT NOT NULL);
--#
-- source: t/group_by.test:1390
INSERT INTO t1 VALUES (16777214),(0);
--#
-- source: t/group_by.test:1392
SELECT COUNT(*) FROM t1 LEFT JOIN t1 t2
ON 1 WHERE t2.f1 > 1 GROUP BY t2.f1;
--#
-- source: t/group_by.test:1405
CREATE TABLE t2 (pk int PRIMARY KEY);
--#
-- source: t/group_by.test:1406
INSERT INTO t2 VALUES (10);
--#
-- source: t/group_by.test:1408
CREATE VIEW v1 AS SELECT t2.pk FROM t2;
--#
-- source: t/group_by.test:1410
SELECT v1.pk
FROM t1 LEFT JOIN v1 ON t1.i = v1.pk 
GROUP BY v1.pk;
--#
-- source: t/group_by.test:1422
CREATE TABLE t1 (
  a INT,
  b INT,
  c INT,
  KEY (a, b)
);
--#
-- source: t/group_by.test:1429
INSERT INTO t1 VALUES
  ( 1, 1,  1 ),
  ( 1, 2,  2 ),
  ( 1, 3,  3 ),
  ( 1, 4,  6 ),
  ( 1, 5,  5 ),
  ( 1, 9, 13 ),

  ( 2, 1,  6 ),
  ( 2, 2,  7 ),
  ( 2, 3,  8 );
--#
-- source: t/group_by.test:1443
EXPLAIN
SELECT a, AVG(t1.b),
(SELECT t11.c FROM t1 t11 WHERE t11.a = t1.a AND t11.b = AVG(t1.b)) AS t11c,
(SELECT t12.c FROM t1 t12 WHERE t12.a = t1.a AND t12.b = AVG(t1.b)) AS t12c
FROM t1 GROUP BY a;
--#
-- source: t/group_by.test:1449
SELECT a, AVG(t1.b),
(SELECT t11.c FROM t1 t11 WHERE t11.a = t1.a AND t11.b = AVG(t1.b)) AS t11c,
(SELECT t12.c FROM t1 t12 WHERE t12.a = t1.a AND t12.b = AVG(t1.b)) AS t12c
FROM t1 GROUP BY a;
--#
-- source: t/group_by.test:1464
SELECT 1 FROM t1 GROUP BY IF(`a`,'','');
--#
-- source: t/group_by.test:1465
SELECT 1 FROM t1 GROUP BY TRIM(LEADING RAND() FROM '');
--#
-- source: t/group_by.test:1469
SELECT 1 FROM t1 GROUP BY SUBSTRING(SYSDATE() FROM 'K' FOR 'jxW<');
--#
-- source: t/group_by.test:1482
CREATE TABLE t1 (f1 int, f2 DATE);
--#
-- source: t/group_by.test:1484
INSERT INTO t1 VALUES (1,'2004-04-19'), (1,'0000-00-00'), (1,'2004-04-18'),
(2,'2004-05-19'), (2,'0001-01-01'), (3,'2004-04-10');
--#
-- source: t/group_by.test:1487
SELECT MIN(f2),MAX(f2) FROM t1;
--#
-- source: t/group_by.test:1488
SELECT f1,MIN(f2),MAX(f2) FROM t1 GROUP BY 1;
--#
-- source: t/group_by.test:1492
CREATE TABLE t1 ( f1 int, f2 time);
--#
-- source: t/group_by.test:1493
INSERT INTO t1 VALUES (1,'01:27:35'), (1,'06:11:01'), (2,'19:53:05'),
(2,'21:44:25'), (3,'10:55:12'), (3,'05:45:11'), (4,'00:25:00');
--#
-- source: t/group_by.test:1511
CREATE TABLE t1 (
  pk INT NOT NULL,
  col_int_nokey INT,
  PRIMARY KEY (pk)
);
--#
-- source: t/group_by.test:1517
INSERT INTO t1 VALUES (10,7);
--#
-- source: t/group_by.test:1518
INSERT INTO t1 VALUES (11,1);
--#
-- source: t/group_by.test:1519
INSERT INTO t1 VALUES (12,5);
--#
-- source: t/group_by.test:1520
INSERT INTO t1 VALUES (13,3);
--#
-- source: t/group_by.test:1524
SELECT pk AS field1, col_int_nokey AS field2 
FROM t1 
WHERE col_int_nokey > 0
GROUP BY field1, field2;
--#
-- source: t/group_by.test:1531
CREATE TABLE where_subselect
  SELECT pk AS field1, col_int_nokey AS field2
  FROM t1
  WHERE col_int_nokey > 0
  GROUP BY field1, field2
;
--#
-- source: t/group_by.test:1540
SELECT * 
FROM where_subselect
WHERE (field1, field2) IN (
  SELECT pk AS field1, col_int_nokey AS field2
  FROM t1
  WHERE col_int_nokey > 0
  GROUP BY field1, field2
);
--#
-- source: t/group_by.test:1550
DROP TABLE where_subselect;
--#
-- source: t/group_by.test:1559
CREATE TABLE t1(a INT, KEY(a));
--#
-- source: t/group_by.test:1561
CREATE TABLE t2(b INT, KEY(b));
--#
-- source: t/group_by.test:1562
INSERT INTO t2 VALUES (0),(0);
--#
-- source: t/group_by.test:1581
CREATE TABLE t1 (
pk INT, col_int_key INT,
col_varchar_key VARCHAR(1), col_varchar_nokey VARCHAR(1)
);
--#
-- source: t/group_by.test:1585
INSERT INTO t1 VALUES
(10,7,'v','v'),(11,0,'s','s'),(12,9,'l','l'),(13,3,'y','y'),(14,4,'c','c'),
(15,2,'i','i'),(16,5,'h','h'),(17,3,'q','q'),(18,1,'a','a'),(19,3,'v','v'),
(20,6,'u','u'),(21,7,'s','s'),(22,5,'y','y'),(23,1,'z','z'),(24,204,'h','h'),
(25,224,'p','p'),(26,9,'e','e'),(27,5,'i','i'),(28,0,'y','y'),(29,3,'w','w');
--#
-- source: t/group_by.test:1591
CREATE TABLE t2 (
pk INT, col_int_key INT,
col_varchar_key VARCHAR(1), col_varchar_nokey VARCHAR(1),
PRIMARY KEY (pk)
);
--#
-- source: t/group_by.test:1596
INSERT INTO t2 VALUES
(1,4,'b','b'),(2,8,'y','y'),(3,0,'p','p'),(4,0,'f','f'),(5,0,'p','p'),
(6,7,'d','d'),(7,7,'f','f'),(8,5,'j','j'),(9,3,'e','e'),(10,188,'u','u'),
(11,4,'v','v'),(12,9,'u','u'),(13,6,'i','i'),(14,1,'x','x'),(15,5,'l','l'),
(16,6,'q','q'),(17,2,'n','n'),(18,4,'r','r'),(19,231,'c','c'),(20,4,'h','h'),
(21,3,'k','k'),(22,3,'t','t'),(23,7,'t','t'),(24,6,'k','k'),(25,7,'g','g'),
(26,9,'z','z'),(27,4,'n','n'),(28,4,'j','j'),(29,2,'l','l'),(30,1,'d','d'),
(31,2,'t','t'),(32,194,'y','y'),(33,2,'i','i'),(34,3,'j','j'),(35,8,'r','r'),
(36,4,'b','b'),(37,9,'o','o'),(38,4,'k','k'),(39,5,'a','a'),(40,5,'f','f'),
(41,9,'t','t'),(42,3,'c','c'),(43,8,'c','c'),(44,0,'r','r'),(45,98,'k','k'),
(46,3,'l','l'),(47,1,'o','o'),(48,0,'t','t'),(49,189,'v','v'),(50,8,'x','x'),
(51,3,'j','j'),(52,3,'x','x'),(53,9,'k','k'),(54,6,'o','o'),(55,8,'z','z'),
(56,3,'n','n'),(57,9,'c','c'),(58,5,'d','d'),(59,9,'s','s'),(60,2,'j','j'),
(61,2,'w','w'),(62,5,'f','f'),(63,8,'p','p'),(64,6,'o','o'),(65,9,'f','f'),
(66,0,'x','x'),(67,3,'q','q'),(68,6,'g','g'),(69,5,'x','x'),(70,8,'p','p'),
(71,2,'q','q'),(72,120,'q','q'),(73,25,'v','v'),(74,1,'g','g'),(75,3,'l','l'),
(76,1,'w','w'),(77,3,'h','h'),(78,153,'c','c'),(79,5,'o','o'),(80,9,'o','o'),
(81,1,'v','v'),(82,8,'y','y'),(83,7,'d','d'),(84,6,'p','p'),(85,2,'z','z'),
(86,4,'t','t'),(87,7,'b','b'),(88,3,'y','y'),(89,8,'k','k'),(90,4,'c','c'),
(91,6,'z','z'),(92,1,'t','t'),(93,7,'o','o'),(94,1,'u','u'),(95,0,'t','t'),
(96,2,'k','k'),(97,7,'u','u'),(98,2,'b','b'),(99,1,'m','m'),(100,5,'o','o');
--#
-- source: t/group_by.test:1621
SELECT SUM(alias2.col_varchar_nokey) , alias2.pk AS field2 FROM t1 AS alias1
STRAIGHT_JOIN t2 AS alias2 ON alias2.pk = alias1.col_int_key WHERE alias1.pk
GROUP BY field2 ORDER BY alias1.col_int_key,alias2.pk ;
--#
-- source: t/group_by.test:1656
CREATE TABLE t1 (vc varchar(1), INDEX vc_idx (vc)) ;
--#
-- source: t/group_by.test:1657
INSERT INTO t1 VALUES (NULL), ('o'), (NULL), ('p'), ('c');
--#
-- source: t/group_by.test:1661
SELECT vc FROM t1 GROUP BY vc;
--#
-- source: t/group_by.test:1672
CREATE TABLE t1 (col1 int, col2 int) ;
--#
-- source: t/group_by.test:1673
INSERT INTO t1 VALUES (10,1),(11,7);
--#
-- source: t/group_by.test:1675
CREATE TABLE t2 (col1 int, col2 int) ;
--#
-- source: t/group_by.test:1676
INSERT INTO t2 VALUES (10,8);
--#
-- source: t/group_by.test:1697
CREATE TABLE t1(
 col1 int, 
 INDEX idx (col1)
);
--#
-- source: t/group_by.test:1702
INSERT INTO t1 VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
   (11),(12),(13),(14),(15),(16),(17),(18),(19),(20);
--#
-- source: t/group_by.test:1718
SELECT SQL_BIG_RESULT col1 AS field1, col1 AS field2
FROM v1 
GROUP BY field1, field2;
--#
-- source: t/group_by.test:1722
SELECT SQL_BIG_RESULT tbl1.col1 AS field1, tbl2.col1 AS field2
FROM t1 as tbl1, t1 as tbl2 
GROUP BY field1, field2
ORDER BY field1, field2
LIMIT 3;
--#
-- source: t/group_by.test:1736
CREATE TABLE it (
  pk INT NOT NULL,
  col_int_nokey INT NOT NULL,
  PRIMARY KEY (pk)
) ENGINE=INNODB;
--#
-- source: t/group_by.test:1742
CREATE TABLE ot (
  pk int(11) NOT NULL,
  col_int_nokey int(11) NOT NULL,
  PRIMARY KEY (pk)
) ENGINE=INNODB;
--#
-- source: t/group_by.test:1747
INSERT INTO ot VALUES (10,8);
--#
-- source: t/group_by.test:1752
SELECT col_int_nokey, MAX( pk ) 
FROM ot 
WHERE (8, 1) IN ( SELECT pk, COUNT( col_int_nokey ) FROM it );
--#
-- source: t/group_by.test:1759
DROP TABLE it,ot;
--#
-- source: t/group_by.test:1765
CREATE TABLE t1 (i INT) ENGINE=INNODB;
--#
-- source: t/group_by.test:1768
CREATE TABLE t2 (j INT) ENGINE=INNODB;
--#
-- source: t/group_by.test:1774
SELECT i, j, COUNT(i) FROM t1 JOIN t2 WHERE j=3;
--#
-- source: t/group_by.test:1786
CREATE TABLE t1 (
  a varchar(1)
) ENGINE=INNODB;
--#
-- source: t/group_by.test:1792
CREATE TABLE t2 (
  a varchar(1),
  b int(11)
) ENGINE=INNODB;
--#
-- source: t/group_by.test:1797
INSERT INTO t2 VALUES ('a',1);
--#
-- source: t/group_by.test:1802
SELECT (SELECT MAX(b) FROM t2 WHERE t2.a != t1.a) as MAX 
FROM t1;
--#
-- source: t/group_by.test:1818
CREATE TABLE t1 (
  pk INT,
  col_int_key INT,
  col_int_nokey INT,
  col_varchar_key VARCHAR(10),
  col_varchar_nokey VARCHAR(10),
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key)
);
--#
-- source: t/group_by.test:1830
SELECT alias1.col_int_nokey AS field1,
  (SELECT alias2.col_int_key
   FROM t1 AS alias2
   WHERE alias1.col_varchar_key <= alias1.col_varchar_nokey
  ) AS field2
FROM t1 AS alias1
GROUP BY field1, field2;
--#
-- source: t/group_by.test:1839
SELECT alias1.col_int_nokey AS field1,
  (SELECT alias2.col_int_key
   FROM t1 AS alias2
   WHERE alias1.col_varchar_key <= alias1.col_varchar_nokey
  ) AS field2
FROM t1 AS alias1
GROUP BY field1,
  (SELECT alias2.col_int_key
   FROM t1 AS alias2
   WHERE alias1.col_varchar_key <= alias1.col_varchar_nokey
  );
--#
-- source: t/group_by.test:1900
INSERT INTO t2 VALUES(3),(4);
--#
-- source: t/group_by.test:1902
EXPLAIN SELECT
pk AS foo, col_int_key AS bar, (SELECT a FROM t2 WHERE a=t1.pk) AS baz
FROM t1
GROUP BY foo, col_int_key, baz ORDER BY pk, bar, (SELECT a FROM t2 WHERE a=t1.pk);
--#
-- source: t/group_by.test:1908
EXPLAIN SELECT
pk AS foo, col_int_key AS foo, (SELECT a FROM t2 WHERE a=t1.pk) AS foo
FROM t1
GROUP BY pk, col_int_key, (SELECT a FROM t2 WHERE a=t1.pk)
ORDER BY pk, col_int_key, (SELECT a FROM t2 WHERE a=t1.pk);
--#
-- source: t/group_by.test:1923
CREATE TABLE t1 (  
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_datetime_key datetime NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_datetime_key (col_datetime_key),
  KEY col_varchar_key (col_varchar_key)
);
--#
-- source: t/group_by.test:1932
CREATE TABLE t2 (  
  pk int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (pk)
);
--#
-- source: t/group_by.test:1937
CREATE TABLE t3 (  
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_varchar_key varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key)
);
--#
-- source: t/group_by.test:1944
CREATE VIEW view1 AS SELECT * FROM t1;
--#
-- source: t/group_by.test:1946
EXPLAIN
SELECT
    alias1.col_datetime_key AS field1
FROM (
        view1 AS alias1,
        t3 AS alias2
    )
WHERE (
    (SELECT MIN(sq1_alias1.pk)
     FROM t2 AS sq1_alias1
    )
) OR (alias1.col_varchar_key = alias2.col_varchar_key
  AND alias1.col_varchar_key = 'j'
) AND alias1.pk IS NULL
GROUP BY
    field1;
--#
-- source: t/group_by.test:1964
DROP VIEW view1;
--#
-- source: t/group_by.test:1968
CREATE TABLE t1 (
  col_int_key int(11) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_varchar_nokey varchar(1) DEFAULT NULL,
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key,col_int_key)
);
--#
-- source: t/group_by.test:1976
CREATE TABLE t2 (
  col_int_key int(11) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_varchar_nokey varchar(1) DEFAULT NULL,
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key,col_int_key)
);
--#
-- source: t/group_by.test:1995
EXPLAIN SELECT * FROM view1;
--#
-- source: t/group_by.test:2002
CREATE TABLE t1 (col_varchar_nokey varchar(1) DEFAULT NULL);
--#
-- source: t/group_by.test:2003
INSERT INTO t1 VALUES ('v'),('c');
--#
-- source: t/group_by.test:2005
EXPLAIN SELECT (SELECT 150) AS field5
FROM (SELECT * FROM t1) AS alias1
GROUP BY field5;
--#
-- source: t/group_by.test:2020
select a from t1 group by b;
--#
-- source: t/group_by.test:2021
select 1 from t1 group by b;
--#
-- source: t/group_by.test:2023
select 1 from t1 group by b order by a;
--#
-- source: t/group_by.test:2025
select a from t1 group by b order by b;
--#
-- source: t/group_by.test:2031
CREATE TABLE t1 (pk int, i1 int,  v1 varchar(1), primary key (pk));
--#
-- source: t/group_by.test:2032
INSERT INTO t1 VALUES (0,2,'b'),(1,4,'a'),(2,0,'a'),(3,7,'b'),(4,7,'c');
--#
-- source: t/group_by.test:2035
SELECT a1.v1,a2.v1 FROM t1 AS a1 JOIN t1 AS a2 ON a2.pk = a1.i1 group by
a1.v1,a2.v1 ORDER BY a1.i1,a2.pk,a2.v1 ASC;
--#
-- source: t/group_by.test:2038
SELECT a1.v1,a2.v1 FROM t1 AS a1 JOIN t1 AS a2 ON a2.pk = a1.i1 group by
a1.v1,a2.v1 ORDER BY             a2.v1 ASC;
--#
-- source: t/group_by.test:2045
CREATE TABLE t1 (pk int(11) NOT NULL AUTO_INCREMENT, col_int_key int(11) NOT
NULL, col_varchar_key varchar(1) NOT NULL, col_varchar_nokey varchar(1) NOT
NULL, PRIMARY KEY (pk), KEY col_int_key (col_int_key), KEY col_varchar_key
(col_varchar_key,col_int_key));
--#
-- source: t/group_by.test:2049
CREATE TABLE t2 (pk int(11) NOT NULL AUTO_INCREMENT, col_int_key int(11) NOT
NULL, col_varchar_key varchar(1) NOT NULL, col_varchar_nokey varchar(1) NOT
NULL, PRIMARY KEY (pk), KEY col_int_key (col_int_key), KEY col_varchar_key
(col_varchar_key,col_int_key));
--#
-- source: t/group_by.test:2054
SELECT SUM(alias2.col_varchar_nokey) , alias2.pk AS field2 FROM t1 AS alias1
STRAIGHT_JOIN t2 AS alias2 ON alias2.pk = alias1.col_int_key WHERE alias1.pk
group by field2 ORDER BY alias1.col_int_key,alias2.pk ;
--#
-- source: t/group_by.test:2062
CREATE TABLE t1 (pk int(11) NOT NULL AUTO_INCREMENT, col_int_key int(11) NOT
NULL, col_datetime_key datetime NOT NULL, col_varchar_key varchar(1) NOT
NULL, col_varchar_nokey varchar(1) NOT NULL, PRIMARY KEY (pk), KEY
col_int_key (col_int_key), KEY col_datetime_key (col_datetime_key), KEY
col_varchar_key (col_varchar_key,col_int_key));
--#
-- source: t/group_by.test:2067
CREATE TABLE t2 (pk int(11) NOT NULL AUTO_INCREMENT, col_int_key int(11) NOT
NULL, col_datetime_key datetime NOT NULL, col_varchar_key varchar(1) NOT
NULL, col_varchar_nokey varchar(1) NOT NULL, PRIMARY KEY (pk), KEY
col_int_key (col_int_key), KEY col_datetime_key (col_datetime_key), KEY
col_varchar_key (col_varchar_key,col_int_key));
--#
-- source: t/group_by.test:2074
SELECT alias2.col_varchar_key AS field1 ,
COUNT(DISTINCT alias1.col_varchar_nokey), alias2.pk AS field4
FROM t1 AS alias1
RIGHT JOIN t2 AS alias2 ON alias2.pk = alias1.col_int_key
GROUP BY field1 , field4
ORDER BY alias1.col_datetime_key ;
--#
-- source: t/group_by.test:2089
select count(*) > 3 from t1 group by a order by b;
--#
-- source: t/group_by.test:2096
select a from t2 group by a
                 order by (select a from t1 order by t2.b limit 1);
--#
-- source: t/group_by.test:2103
create table t1 (branch varchar(40), id int);
--#
-- source: t/group_by.test:2107
select count(*) from t1 group by branch having
branch<>'mumbai' order by id desc,branch desc limit 100;
--#
-- source: t/group_by.test:2110
select branch, count(*)/max(id) from t1 group by branch
having (branch<>'mumbai' OR count(*)<2)
order by id desc,branch desc limit 100;
--#
-- source: t/group_by.test:2132
insert into t1 values (1, 2), (1, 3), (null, null);
--#
-- source: t/group_by.test:2135
select sum(a), count(*) from t1 group by a;
--#
-- source: t/group_by.test:2137
select round(sum(a)), count(*) from t1 group by a;
--#
-- source: t/group_by.test:2139
select ifnull(a, 'xyz') from t1 group by a;
--#
-- source: t/group_by.test:2150
CREATE TABLE t1 (
  a int,
  b varchar(1),
  KEY (b,a)
) charset utf8mb4;
--#
-- source: t/group_by.test:2156
INSERT INTO t1 VALUES (1,NULL),(0,'a'),(1,NULL),(0,'a');
--#
-- source: t/group_by.test:2157
INSERT INTO t1 VALUES (1,'a'),(0,'a'),(1,'a'),(0,'a');
--#
-- source: t/group_by.test:2161
SELECT SQL_BUFFER_RESULT MIN(a), b FROM t1 WHERE t1.b = 'a' GROUP BY b;
--#
-- source: t/group_by.test:2191
CREATE TABLE t1 (
  i INT PRIMARY KEY AUTO_INCREMENT,
  kp1 INT,
  kp2 INT,
  INDEX idx_noncov(kp1),
  INDEX idx_cov(kp1,kp2)
) ENGINE=InnoDB;
--#
-- source: t/group_by.test:2199
INSERT INTO t1 VALUES (NULL, 1, 1);
--#
-- source: t/group_by.test:2201
INSERT INTO t1 SELECT NULL, kp1, kp2+1 from t1;
--#
-- source: t/group_by.test:2202
INSERT INTO t1 SELECT NULL, kp1, kp2+2 from t1;
--#
-- source: t/group_by.test:2203
INSERT INTO t1 SELECT NULL, kp1, kp2+4 from t1;
--#
-- source: t/group_by.test:2204
INSERT INTO t1 SELECT NULL, kp1, kp2 from t1;
--#
-- source: t/group_by.test:2212
EXPLAIN SELECT kp1, SUM(kp2) FROM t1 GROUP BY kp1;
--#
-- source: t/group_by.test:2224
SELECT a FROM t1 ORDER BY COUNT(*);
--#
-- source: t/group_by.test:2227
SELECT a FROM t1 WHERE a > 0 ORDER BY COUNT(*);
--#
-- source: t/group_by.test:2230
SELECT SUM(a) FROM t1 ORDER BY COUNT(*);
--#
-- source: t/group_by.test:2234
SELECT COUNT(*) AS c FROM t1 ORDER BY COUNT(*);
--#
-- source: t/group_by.test:2236
SELECT COUNT(*) AS c FROM t1 ORDER BY c;
--#
-- source: t/group_by.test:2240
SELECT a, COUNT(*) FROM t1 GROUP BY a ORDER BY COUNT(*);
--#
-- source: t/group_by.test:2243
SELECT a, COUNT(*) AS c FROM t1 GROUP BY a ORDER BY COUNT(*);
--#
-- source: t/group_by.test:2246
SELECT a, COUNT(*) AS c FROM t1 GROUP BY a ORDER BY c;
--#
-- source: t/group_by.test:2249
SELECT a AS c FROM t1 GROUP BY a ORDER BY COUNT(*);
--#
-- source: t/group_by.test:2252
SELECT 1 FROM t1 HAVING COUNT(*) > 1 ORDER BY COUNT(*);
--#
-- source: t/group_by.test:2255
SELECT (SELECT 1 AS foo ORDER BY a) AS x
FROM t1;
--#
-- source: t/group_by.test:2258
SELECT (SELECT 1 AS foo ORDER BY t1.a) AS x
FROM t1;
--#
-- source: t/group_by.test:2262
SELECT (SELECT 1 AS foo ORDER BY COUNT(a)) AS x
FROM t1;
--#
-- source: t/group_by.test:2265
SELECT (SELECT 1 AS foo ORDER BY COUNT(t1.a)) AS x
FROM t1;
--#
-- source: t/group_by.test:2270
SELECT (SELECT 1 AS foo ORDER BY COUNT(*)) AS x
FROM t1;
--#
-- source: t/group_by.test:2275
SELECT a FROM t1 ORDER BY (SELECT COUNT(t1.a) FROM t1 AS t2);
--#
-- source: t/group_by.test:2277
SELECT SUM(a) FROM t1 ORDER BY (SELECT COUNT(t1.a) FROM t1 AS t2);
--#
-- source: t/group_by.test:2282
(SELECT a FROM t1 ORDER BY COUNT(*))
UNION
SELECT a FROM t1;
--#
-- source: t/group_by.test:2287
(SELECT a FROM t1 ORDER BY COUNT(*))
UNION ALL
SELECT a FROM t1;
--#
-- source: t/group_by.test:2292
(SELECT a FROM t1 ORDER BY COUNT(*) LIMIT 1)
UNION
SELECT a FROM t1;
--#
-- source: t/group_by.test:2297
(SELECT a FROM t1 ORDER BY COUNT(*) LIMIT 1)
UNION ALL
SELECT a FROM t1;
--#
-- source: t/group_by.test:2302
SELECT a FROM t1
UNION
(SELECT a FROM t1 ORDER BY COUNT(*));
--#
-- source: t/group_by.test:2307
SELECT a FROM t1
UNION ALL
(SELECT a FROM t1 ORDER BY COUNT(*));
--#
-- source: t/group_by.test:2312
SELECT a FROM t1
UNION
(SELECT a FROM t1 ORDER BY COUNT(*) LIMIT 1 OFFSET 1);
--#
-- source: t/group_by.test:2317
SELECT a FROM t1
UNION ALL
(SELECT a FROM t1 ORDER BY COUNT(*) LIMIT 1 OFFSET 1);
--#
-- source: t/group_by.test:2322
(SELECT a FROM t1 ORDER BY COUNT(*))
UNION
(SELECT a FROM t1 ORDER BY COUNT(*));
--#
-- source: t/group_by.test:2327
(SELECT a FROM t1 ORDER BY COUNT(*))
UNION ALL
(SELECT a FROM t1 ORDER BY COUNT(*));
--#
-- source: t/group_by.test:2332
(SELECT a FROM t1 ORDER BY COUNT(*) LIMIT 1)
UNION
(SELECT a FROM t1 ORDER BY COUNT(*) LIMIT 1 OFFSET 1);
--#
-- source: t/group_by.test:2337
(SELECT a FROM t1 ORDER BY COUNT(*) LIMIT 1)
UNION ALL
(SELECT a FROM t1 ORDER BY COUNT(*) LIMIT 1 OFFSET 1);
--#
-- source: t/group_by.test:2342
(SELECT COUNT(*) FROM t1 ORDER BY a) ORDER BY COUNT(*);
--#
-- source: t/group_by.test:2351
CREATE TABLE r(c BLOB) ENGINE=INNODB;
--#
-- source: t/group_by.test:2353
INSERT INTO r VALUES('');
--#
-- source: t/group_by.test:2355
SELECT 1 FROM r GROUP BY MAKE_SET(1,c) WITH ROLLUP;
--#
-- source: t/group_by.test:2366
CREATE TABLE AA (
col_varchar_1024_latin1 varchar(1024)  CHARACTER SET latin1,
pk integer auto_increment,
col_varchar_1024_utf8_key varchar(1024)  CHARACTER SET utf8mb3,
col_varchar_1024_latin1_key varchar(1024)  CHARACTER SET latin1,
col_varchar_10_utf8_key varchar(10)  CHARACTER SET utf8mb3,
col_varchar_10_latin1_key varchar(10)  CHARACTER SET latin1,
col_int int,
col_varchar_10_latin1 varchar(10)  CHARACTER SET latin1,
col_varchar_10_utf8 varchar(10)  CHARACTER SET utf8mb3,
col_varchar_1024_utf8 varchar(1024)  CHARACTER SET utf8mb3,
col_int_key int,
primary key (pk),
key (col_varchar_1024_utf8_key ),
key (col_varchar_1024_latin1_key ),
key (col_varchar_10_utf8_key ),
key (col_varchar_10_latin1_key ),
key (col_int_key )) ENGINE=innodb ROW_FORMAT=DYNAMIC;
--#
-- source: t/group_by.test:2385
CREATE OR REPLACE VIEW view_AA AS SELECT * FROM AA;
--#
-- source: t/group_by.test:2387
CREATE TABLE B (
col_varchar_1024_latin1_key varchar(1024)  CHARACTER SET latin1,
col_varchar_10_latin1 varchar(10)  CHARACTER SET latin1,
col_varchar_10_utf8_key varchar(10)  CHARACTER SET utf8mb3,
col_int_key int,
col_varchar_1024_latin1 varchar(1024)  CHARACTER SET latin1,
col_varchar_1024_utf8_key varchar(1024)  CHARACTER SET utf8mb3,
col_varchar_10_utf8 varchar(10)  CHARACTER SET utf8mb3,
col_int int,
pk integer auto_increment,
col_varchar_10_latin1_key varchar(10)  CHARACTER SET latin1,
col_varchar_1024_utf8 varchar(1024)  CHARACTER SET utf8mb3,
key (col_varchar_1024_latin1_key ),
key (col_varchar_10_utf8_key ),
key (col_int_key ),
key (col_varchar_1024_utf8_key ),
primary key (pk),
key (col_varchar_10_latin1_key )) ENGINE=INNODB;
--#
-- source: t/group_by.test:2406
INSERT INTO B VALUES  ('at', repeat('a',1000), 'the',
-1622540288, 'as', repeat('a',1000), 'want', 1810890752, NULL, 'v', 'just');
--#
-- source: t/group_by.test:2409
SELECT
DISTINCT table1 . pk AS field1
FROM  view_AA AS table1  LEFT  JOIN B AS table2
ON  table1 . col_varchar_10_latin1_key =  table2 .
col_varchar_1024_latin1_key
WHERE ( ( table2 . pk > table1 . col_int_key AND table1 . pk NOT
BETWEEN 3 AND ( 3 + 3 ) ) AND table2 . pk <> 6 )
GROUP BY table1 . pk;
--#
-- source: t/group_by.test:2418
DROP TABLE AA,B;
--#
-- source: t/group_by.test:2419
DROP VIEW view_AA;
--#
-- source: t/group_by.test:2429
CREATE TABLE t1(a INT, b INT) ENGINE=INNODB;
--#
-- source: t/group_by.test:2430
INSERT INTO t1 VALUES (1,2), (3,4);
--#
-- source: t/group_by.test:2432
SELECT
  EXISTS
  (
    SELECT 1
    FROM (SELECT a FROM t1) t_inner
    GROUP BY t_inner.a
    ORDER BY MIN(t_outer.b)
  )
FROM t1 t_outer;
--#
-- source: t/group_by.test:2448
CREATE TABLE t1(cc CHAR(1), n CHAR(1), d CHAR(1));
--#
-- source: t/group_by.test:2453
SELECT d, COUNT(*) FROM v1 GROUP BY d;
--#
-- source: t/group_by.test:2462
CREATE TABLE t0 ( a INT );
--#
-- source: t/group_by.test:2463
INSERT INTO t0 VALUES (1), (2), (3), (4), (5), (6), (7), (8), (9), (10);
--#
-- source: t/group_by.test:2465
CREATE TABLE t1 (
  pk INT NOT NULL AUTO_INCREMENT,
  a INT,
  b INT,
  PRIMARY KEY (pk),
  KEY idx1 (a),
  KEY idx2 (b, a),
  KEY idx3 (a, b)
) ENGINE = InnoDB;
--#
-- source: t/group_by.test:2475
INSERT INTO t1 (a, b) SELECT t01.a, t02.a FROM t0 t01, t0 t02;
--#
-- source: t/group_by.test:2480
SELECT DISTINCT a, MAX(b) FROM t1 WHERE a >= 0 GROUP BY a,a;
--#
-- source: t/group_by.test:2489
CREATE TABLE t1(
 a INTEGER,
 b BLOB(1),
 c BLOB(1),
 PRIMARY KEY(a,b(1)),
 UNIQUE KEY (a,c(1))
);
--#
-- source: t/group_by.test:2497
INSERT INTO t1 VALUES(1,2,1),(2,4,1);
--#
-- source: t/group_by.test:2500
SELECT a, (SELECT SUM(a + c) FROM (SELECT b as c FROM t1) AS v1) FROM t1;
--#
-- source: t/group_by.test:2514
CREATE TABLE cc (pk int,  i int, c varchar(1),
                 PRIMARY KEY (pk, i), KEY c_key(c)) ENGINE=InnoDB;
--#
-- source: t/group_by.test:2517
SELECT c, i, pk FROM cc WHERE (cc.pk = 1)  GROUP BY c, i, pk;
--#
-- source: t/group_by.test:2525
CREATE TABLE t1
(
  a INT GENERATED ALWAYS AS (1) VIRTUAL,
  b INT GENERATED ALWAYS AS (a) VIRTUAL,
  c INT GENERATED ALWAYS AS (1) VIRTUAL
);
--#
-- source: t/group_by.test:2546
CREATE TABLE t1
(
  f1 INTEGER NOT NULL,
  f2 DATETIME NOT NULL,
  f3 VARCHAR(1) NOT NULL,
  KEY (f3)
);
--#
-- source: t/group_by.test:2554
INSERT INTO t1(f1, f2, f3) VALUES
(5, '2001-07-25 08:40:24.058646', 'j'),
(2, '1900-01-01 00:00:00', 's'),
(4, '2001-01-20 12:47:23.022022', 'x');
--#
-- source: t/group_by.test:2560
CREATE TABLE t2 (f1 VARCHAR(1) NOT NULL);
--#
-- source: t/group_by.test:2564
EXPLAIN SELECT MIN(t1.f3 ) FROM t1
WHERE t1.f3 IN (SELECT t2.f1 FROM t2 WHERE NOT t1.f2 IS NOT NULL) AND t1.f1 IS NULL OR
  NOT t1 . f3 < 'q';
--#
-- source: t/group_by.test:2581
CREATE TABLE t(txt TEXT, i INT);
--#
-- source: t/group_by.test:2582
INSERT INTO t VALUES ('a', 2), ('b', 8), ('b', 0), ('c', 2);
--#
-- source: t/group_by.test:2583
SELECT txt, AVG(i) a FROM t GROUP BY txt ORDER BY a, txt;
--#
-- source: t/group_by.test:2584
SELECT txt, VAR_POP(i) v FROM t GROUP BY txt ORDER BY v, txt;
--#
-- source: t/group_by.test:2585
SELECT txt, STDDEV_POP(i) s FROM t GROUP BY txt ORDER BY s, txt;
--#
-- source: t/group_by.test:2589
SELECT SQL_BUFFER_RESULT txt, AVG(i) a FROM t GROUP BY txt ORDER BY a, txt;
--#
-- source: t/group_by.test:2590
SELECT SQL_BUFFER_RESULT txt, VAR_POP(i) v FROM t GROUP BY txt ORDER BY v, txt;
--#
-- source: t/group_by.test:2591
SELECT SQL_BUFFER_RESULT txt, STDDEV_POP(i) s FROM t
GROUP BY txt ORDER BY s, txt;
--#
-- source: t/group_by.test:2598
CREATE TABLE t1 (col_varchar VARCHAR(10), col_int_key INT);
--#
-- source: t/group_by.test:2599
INSERT INTO t1 VALUES('r',83);
--#
-- source: t/group_by.test:2600
SELECT col_varchar as field1, MAX(col_int_key) AS field3 FROM t1
GROUP BY col_varchar HAVING (field1 >= 'i' OR field3 <= 9);
--#
-- source: t/group_by.test:2602
SELECT CONCAT(col_varchar) as field1, MAX(col_int_key) AS field3
FROM t1 GROUP BY col_varchar HAVING (field1 >= 'i' OR field3 <= 9);
--#
-- source: t/group_by.test:2611
INSERT INTO t VALUES (0), (1), (1), (2);
--#
-- source: t/group_by.test:2616
SELECT COUNT(*) AS c FROM t GROUP BY (SELECT 1 HAVING c);
--#
-- source: t/group_by.test:2618
SELECT COUNT(*) + 1 AS c FROM t GROUP BY (SELECT 1 HAVING c);
--#
-- source: t/group_by.test:2620
SELECT SUM(a) AS s FROM t GROUP BY (SELECT 1 HAVING s);
--#
-- source: t/group_by.test:2622
SELECT SUM(a) + 1 AS s FROM t GROUP BY (SELECT 1 HAVING s);
--#
-- source: t/group_by.test:2624
SELECT (SELECT COUNT(*) AS c FROM t GROUP BY (SELECT 1 HAVING c));
--#
-- source: t/group_by.test:2626
SELECT (SELECT COUNT(*) AS c FROM t GROUP BY (SELECT 1 HAVING c) LIMIT 1);
--#
-- source: t/group_by.test:2628
SELECT (SELECT COUNT(*) + 1 AS c FROM t GROUP BY (SELECT 1 HAVING c));
--#
-- source: t/group_by.test:2630
SELECT COUNT(*) AS c1, (SELECT 1 HAVING c1) AS c2
FROM t GROUP BY (SELECT 1 WHERE c2);
--#
-- source: t/group_by.test:2633
SELECT COUNT(*) + 1 AS c1, (SELECT 1 HAVING c1) + 1 AS c2
FROM t GROUP BY (SELECT 1 WHERE c2);
--#
-- source: t/group_by.test:2638
SELECT COUNT(*) AS c FROM t ORDER BY (SELECT 1 HAVING c);
--#
-- source: t/group_by.test:2639
SELECT COUNT(*) AS c FROM t ORDER BY c;
--#
-- source: t/group_by.test:2640
SELECT COUNT(*) AS c FROM t ORDER BY c+1;
--#
-- source: t/group_by.test:2641
SELECT COUNT(*) AS c FROM t ORDER BY c+c;
--#
-- source: t/group_by.test:2642
SELECT COUNT(*) AS c FROM t HAVING (SELECT 1 HAVING c);
--#
-- source: t/group_by.test:2643
SELECT COUNT(*) AS c FROM t HAVING c;
--#
-- source: t/group_by.test:2644
SELECT a, COUNT(*) AS c FROM t GROUP BY a WITH ROLLUP
HAVING (SELECT 1 HAVING c);
--#
-- source: t/group_by.test:2646
SELECT a, COUNT(*) AS c FROM t GROUP BY a WITH ROLLUP HAVING c;
--#
-- source: t/group_by.test:2647
SELECT (SELECT COUNT(*) AS c FROM t HAVING c <> 0);
--#
-- source: t/group_by.test:2648
SELECT (SELECT COUNT(*) FROM t HAVING COUNT(*) <> 0);
--#
-- source: t/group_by.test:2649
SELECT (SELECT COUNT(*) AS c FROM t ORDER BY c);
--#
-- source: t/group_by.test:2650
SELECT (SELECT COUNT(*) FROM t ORDER BY COUNT(*));
--#
-- source: t/group_by.test:2651
SELECT 1 FROM t t1 HAVING (SELECT SUM(t1.a) s FROM t t2
                                  GROUP BY (SELECT 1 HAVING s > 0)) > 0;
--#
-- source: t/group_by.test:2653
SELECT (SELECT SUM(a)) FROM t;
--#
-- source: t/group_by.test:2654
SELECT SUM(a) AS s, (SELECT SUM(a)) FROM t;
--#
-- source: t/group_by.test:2655
SELECT a, (SELECT SUM(a)) s FROM t GROUP BY a;
--#
-- source: t/group_by.test:2656
SELECT 1 FROM t t1 HAVING (SELECT SUM(t1.a) s FROM t t2 HAVING s > 5);
--#
-- source: t/group_by.test:2657
SELECT (SELECT SUM(t1.a) s FROM t t2 WHERE t2.a = 0 HAVING s > 3) FROM t t1;
--#
-- source: t/group_by.test:2658
SELECT 1 FROM t HAVING (SELECT SUM(a)) > 0;
--#
-- source: t/group_by.test:2662
SELECT SUM(a) AS s, (SELECT 1 HAVING s) FROM t;
--#
-- source: t/group_by.test:2663
SELECT SUM(a) AS s, (SELECT 1 HAVING s IS NULL) FROM t;
--#
-- source: t/group_by.test:2664
SELECT COUNT(a) AS c, (SELECT 1 HAVING c) FROM t;
--#
-- source: t/group_by.test:2665
SELECT COUNT(a) AS c, (SELECT 1 HAVING c = 0) FROM t;
--#
-- source: t/group_by.test:2672
SELECT a, COUNT(*) c FROM t GROUP BY a ORDER BY (SELECT -a HAVING c > 0);
--#
-- source: t/group_by.test:2677
SELECT * FROM t t1 WHERE (SELECT SUM(t1.a) s FROM t t2 HAVING s = 0);
--#
-- source: t/group_by.test:2678
SELECT 1 FROM t t1 GROUP BY (SELECT SUM(t1.a) s FROM t t2 ORDER BY s);
--#
-- source: t/group_by.test:2679
SELECT 1 FROM t t1 GROUP BY (SELECT SUM(t1.a) s FROM t t2 ORDER BY s + 1);
--#
-- source: t/group_by.test:2680
SELECT 1 FROM t t1 GROUP BY (SELECT SUM(t1.a) s);
--#
-- source: t/group_by.test:2681
SELECT 1 FROM t WHERE (SELECT SUM(a)) > 0;
--#
-- source: t/group_by.test:2682
SELECT 1 FROM t GROUP BY (SELECT SUM(a));
--#
-- source: t/group_by.test:2701
SELECT COUNT(*) AS c FROM t GROUP BY (SELECT c);
--#
-- source: t/group_by.test:2703
SELECT COUNT(*) + 1 AS c FROM t GROUP BY (SELECT c);
--#
-- source: t/group_by.test:2705
SELECT COUNT(*) AS c FROM t GROUP BY (SELECT 1 WHERE c);
--#
-- source: t/group_by.test:2707
SELECT COUNT(*) + 1 AS c FROM t GROUP BY (SELECT 1 WHERE c);
--#
-- source: t/group_by.test:2709
SELECT COUNT(*) AS c FROM t GROUP BY (SELECT c HAVING c);
--#
-- source: t/group_by.test:2711
SELECT COUNT(*) + 1 AS c FROM t GROUP BY (SELECT c HAVING c);
--#
-- source: t/group_by.test:2713
SELECT COUNT(*) AS c FROM t GROUP BY (SELECT c WHERE c);
--#
-- source: t/group_by.test:2715
SELECT c FROM (SELECT COUNT(*) AS c FROM t GROUP BY (SELECT 1 ORDER BY c)) tt;
--#
-- source: t/group_by.test:2717
SELECT COUNT(*) AS c FROM t
GROUP BY (SELECT COUNT(*) FROM t HAVING (SELECT c));
--#
-- source: t/group_by.test:2720
SELECT COUNT(*) AS c FROM t
GROUP BY (SELECT COUNT(*) FROM t ORDER BY (SELECT c));
--#
-- source: t/group_by.test:2723
SELECT (SELECT COUNT(*) AS c FROM t GROUP BY c);
--#
-- source: t/group_by.test:2725
SELECT (SELECT COUNT(*) FROM t GROUP BY COUNT(*));
--#
-- source: t/group_by.test:2727
SELECT 1 FROM t t1 WHERE (SELECT SUM(t1.a) s FROM t t2 GROUP BY s);
--#
-- source: t/group_by.test:2729
SELECT 1 FROM t t1 WHERE (SELECT SUM(t1.a) s FROM t t2 GROUP BY s+1);
--#
-- source: t/group_by.test:2731
SELECT 1 FROM t t1 ORDER BY (SELECT SUM(t1.a) s FROM t t2 GROUP BY s) > 0;
--#
-- source: t/group_by.test:2733
SELECT 1 FROM t t1 ORDER BY (SELECT SUM(t1.a) s FROM t t2 GROUP BY s+1) > 0;
--#
-- source: t/group_by.test:2735
SELECT 1 FROM t t1 ORDER BY (SELECT SUM(t1.a) s FROM t t2
                                    GROUP BY (SELECT s)) > 0;
--#
-- source: t/group_by.test:2738
SELECT 1 FROM t t1 ORDER BY (SELECT SUM(t1.a) s FROM t t2
                                    GROUP BY (SELECT s+1)) > 0;
--#
-- source: t/group_by.test:2741
SELECT 1 FROM t ORDER BY (SELECT SUM(a));
--#
-- source: t/group_by.test:2743
SELECT 1 FROM t t1 HAVING (SELECT SUM(t1.a) s FROM t t2 WHERE s > 5);
--#
-- source: t/group_by.test:2745
SELECT a, (SELECT SUM(a)) s FROM t GROUP BY a, s;
--#
-- source: t/group_by.test:2747
SELECT EXISTS (SELECT SUM(t1.a) s FROM t t2 GROUP BY s) FROM t t1;
--#
-- source: t/group_by.test:2749
SELECT SUM(a) s, s FROM t;
--#
-- source: t/group_by.test:2751
SELECT 1 FROM t t1 HAVING (SELECT SUM(t1.a) s FROM t t2 GROUP BY s) > 0;
--#
-- source: t/group_by.test:2753
SELECT 1 FROM t t1 HAVING (SELECT SUM(t1.a) s FROM t t2 GROUP BY s+1) > 0;
--#
-- source: t/group_by.test:2755
SELECT 1 FROM t t1 HAVING (SELECT SUM(t1.a) s FROM t t2
                                  HAVING (SELECT 1 GROUP BY s+1)) > 0;
--#
-- source: t/group_by.test:2758
SELECT COUNT(*) AS c FROM t ORDER BY (SELECT c);
--#
-- source: t/group_by.test:2760
SELECT COUNT(*) AS c FROM t ORDER BY (SELECT 1 ORDER BY c);
--#
-- source: t/group_by.test:2762
SELECT COUNT(*) AS c FROM t ORDER BY (SELECT c ORDER BY c);
--#
-- source: t/group_by.test:2764
SELECT COUNT(*) AS c FROM t HAVING (SELECT c);
--#
-- source: t/group_by.test:2766
SELECT COUNT(*) AS c FROM t HAVING (SELECT 1 ORDER BY c);
--#
-- source: t/group_by.test:2768
SELECT COUNT(*) AS c FROM t HAVING (SELECT c ORDER BY c);
--#
-- source: t/group_by.test:2770
SELECT a, COUNT(*) AS c FROM t GROUP BY a WITH ROLLUP
HAVING (SELECT c);
--#
-- source: t/group_by.test:2773
SELECT a, COUNT(*) AS c FROM t GROUP BY a WITH ROLLUP
HAVING (SELECT 1 ORDER BY c);
--#
-- source: t/group_by.test:2776
SELECT a, COUNT(*) AS c FROM t GROUP BY a WITH ROLLUP
HAVING (SELECT c ORDER BY c);
--#
-- source: t/group_by.test:2779
SELECT COUNT(*) AS c FROM t ORDER BY (SELECT COUNT(*) FROM t HAVING (SELECT c));
--#
-- source: t/group_by.test:2781
SELECT c FROM (SELECT COUNT(*) AS c FROM t ORDER BY (SELECT 1 ORDER BY c)) tt;
--#
-- source: t/group_by.test:2783
SELECT COUNT(*) AS c FROM t
ORDER BY (SELECT COUNT(*) FROM t GROUP BY (SELECT c));
--#
-- source: t/group_by.test:2786
SELECT COUNT(*) AS c FROM t
HAVING (SELECT COUNT(*) FROM t GROUP BY (SELECT c));
--#
-- source: t/group_by.test:2789
SELECT SUM(a) AS s, (SELECT s) FROM t;
--#
-- source: t/group_by.test:2791
SELECT EXISTS (SELECT SUM(t1.a) s FROM t t2 GROUP BY (SELECT s)) FROM t t1;
--#
-- source: t/group_by.test:2793
SELECT (SELECT SUM(t1.a) s FROM t t2 HAVING (SELECT s > 5)) FROM t t1;
--#
-- source: t/group_by.test:2795
SELECT 1 FROM t t1 HAVING (SELECT SUM(t1.a) s FROM t t2 HAVING (SELECT s) < 0);
--#
-- source: t/group_by.test:2797
SELECT 1 FROM t t1 HAVING (SELECT SUM(t1.a) s FROM t t2 GROUP BY (SELECT s));
--#
-- source: t/group_by.test:2799
SELECT 1 FROM t t1 HAVING (SELECT SUM(t1.a) s FROM t t2 HAVING (SELECT -s) > 0);
--#
-- source: t/group_by.test:2801
SELECT 1 FROM t t1 HAVING (SELECT SUM(t1.a) s FROM t t2 GROUP BY (SELECT -s));
--#
-- source: t/group_by.test:2809
CREATE TABLE t(d DATE, i INT);
--#
-- source: t/group_by.test:2810
INSERT INTO t VALUES(NULL,1),('2017-01-14',3);
--#
-- source: t/group_by.test:2811
SELECT WEEK(d)/10, GROUP_CONCAT(i) FROM t GROUP BY WEEK(d)/10;
--#
-- source: t/group_by.test:2812
SELECT WEEK(d)/10, GROUP_CONCAT(i) FROM t GROUP BY WEEK(d)/10 ORDER BY WEEK(d)/10 DESC;
--#
-- source: t/group_by.test:2825
INSERT INTO t VALUES ('1', 10), ('1', 11), ('2', 20), ('2', 20), ('3', 30);
--#
-- source: t/group_by.test:2832
SELECT (SELECT a) AS col1, COUNT(DISTINCT b) FROM t GROUP BY -col1;
--#
-- source: t/group_by.test:2835
SELECT (SELECT a) AS col1, COUNT(b) FROM t GROUP BY -col1;
--#
-- source: t/group_by.test:2838
SELECT SQL_BIG_RESULT (SELECT a) AS col1, COUNT(b) FROM t GROUP BY -col1;
--#
-- source: t/group_by.test:2840
SELECT (SELECT a) AS col1, COUNT(b) FROM t GROUP BY -col1 WITH ROLLUP;
--#
-- source: t/group_by.test:2850
CREATE TABLE t1 (i INTEGER NOT NULL, j INTEGER NOT NULL, key(i,j));
--#
-- source: t/group_by.test:2851
INSERT INTO t1 VALUES (1,2),(1,4),(1,3),(2,5),(5,3),(2,6),(6,2);
--#
-- source: t/group_by.test:2855
SELECT i, SUM(j) FROM t1 GROUP BY i ASC;
--#
-- source: t/group_by.test:2857
SELECT i, SUM(j) FROM t1 GROUP BY i DESC;
--#
-- source: t/group_by.test:2861
EXPLAIN SELECT i, SUM(j) FROM t1 GROUP BY i;
--#
-- source: t/group_by.test:2862
SELECT i, SUM(j) FROM t1 GROUP BY i;
--#
-- source: t/group_by.test:2866
EXPLAIN SELECT i, SUM(j) FROM t1 GROUP BY i ORDER BY i;
--#
-- source: t/group_by.test:2867
SELECT i, SUM(j) FROM t1 GROUP BY i ORDER BY i;
--#
-- source: t/group_by.test:2871
EXPLAIN SELECT i, SUM(j) FROM t1 GROUP BY i ORDER BY SUM(j);
--#
-- source: t/group_by.test:2872
SELECT i, SUM(j) FROM t1 GROUP BY i ORDER BY SUM(j);
--#
-- source: t/group_by.test:2877
EXPLAIN SELECT i FROM t1 GROUP BY j,i ORDER BY i,j;
--#
-- source: t/group_by.test:2878
SELECT i, SUM(j) FROM t1 GROUP BY j,i ORDER BY i,j;
--#
-- source: t/group_by.test:2888
CREATE TABLE t1 (
	f1 INTEGER,
	f2 INTEGER,
	KEY k1 ( f1 )
);
--#
-- source: t/group_by.test:2894
INSERT INTO t1 VALUES ( 1, 1 );
--#
-- source: t/group_by.test:2895
INSERT INTO t1 VALUES ( 1, 2 );
--#
-- source: t/group_by.test:2896
INSERT INTO t1 VALUES ( 1, 3 );
--#
-- source: t/group_by.test:2897
INSERT INTO t1 VALUES ( 2, 1 );
--#
-- source: t/group_by.test:2898
INSERT INTO t1 VALUES ( 2, 2 );
--#
-- source: t/group_by.test:2899
INSERT INTO t1 VALUES ( 3, 5 );
--#
-- source: t/group_by.test:2912
SELECT f1, f1 + 1, COUNT(DISTINCT f2) AS x FROM t1 GROUP BY f1 ORDER BY x;
--#
-- source: t/group_by.test:2918
CREATE TABLE t1 (
  vc varchar(255) DEFAULT NULL,
  b tinyint DEFAULT NULL
);
--#
-- source: t/group_by.test:2923
INSERT INTO t1 (vc, b) VALUES (1, true), (2, false), (3, true), (4, false);
--#
-- source: t/group_by.test:2924
INSERT INTO t1 (vc) VALUES (5), (6), (7), (8), (9), (10);
--#
-- source: t/group_by.test:2926
SELECT COUNT(b), COUNT(*)
FROM t1;
--#
-- source: t/group_by.test:2929
SELECT COUNT(b)
FROM t1
HAVING COUNT(1) > 0;
--#
-- source: t/group_by.test:2937
CREATE TABLE d (pk INT PRIMARY KEY);
--#
-- source: t/group_by.test:2938
INSERT INTO d VALUES (1),(2),(3),(4),(5);
--#
-- source: t/group_by.test:2940
CREATE TABLE c (col_varchar VARCHAR(1));
--#
-- source: t/group_by.test:2941
INSERT INTO c VALUES ('a'),('b'),('c'),('d'),('e');
--#
-- source: t/group_by.test:2943
SELECT COUNT(pk) FROM d WHERE EXISTS (SELECT col_varchar FROM c);
--#
-- source: t/group_by.test:2945
DROP TABLE c, d;
--#
-- source: t/group_by.test:2957
CREATE TABLE t1 (
  f1 integer,
  f2 integer,
  f3 integer
);
--#
-- source: t/group_by.test:2962
SELECT * FROM t1 GROUP BY f3,f2,f1 WITH ROLLUP;
--#
-- source: t/group_by.test:2969
CREATE TABLE t1 (
  id_aams int NOT NULL ,
  PRIMARY KEY (id_aams)
);
--#
-- source: t/group_by.test:2974
CREATE TABLE t2 (
  id int NOT NULL,
  id_game int DEFAULT NULL,
  code_id char(11) DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY codeid (code_id,id_game)
);
--#
-- source: t/group_by.test:2982
select count(distinct x.id_aams)
from (select *
      from (select t1.id_aams, t2.*
            from t1 left join t2
                 on t2.code_id='G0000000012' and
                    t1.id_aams=t2.id_game
            where t1.id_aams=1715000360
            order by t2.id desc
           ) as g
      group by g.id_aams
      having g.id is null
     ) as x;
--#
-- source: t/group_by_hypergraph.test:51
CREATE TABLE t (x INTEGER);
--#
-- source: t/group_by_hypergraph.test:66
CREATE TABLE t1(
  a INT,
  b INT,
  c INT,
  d INT,
  e INT,
    PRIMARY KEY(a,b),
  KEY ix1 (c,d)
);
--#
-- source: t/group_by_hypergraph.test:76
INSERT INTO t1 VALUES (0,0,0,0,1), (1,0,1,0,1), (0,1,2,0,1), (2,0,2,0,1), (4,0,0,0,1);
--#
-- source: t/group_by_hypergraph.test:114
SELECT c,sum(e) FROM t1 GROUP BY c WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:119
SELECT c,d,sum(e) FROM t1 GROUP BY c,d WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:124
SELECT c,d,a,sum(e) FROM t1 GROUP BY c,d,a WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:129
SELECT c,d,a,b,sum(e) FROM t1 GROUP BY c,d,a,b WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:137
SELECT a,sum(e) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:142
SELECT a,b,sum(e) FROM t1 GROUP BY a,b WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:148
SELECT d,a,c,sum(e) FROM t1 GROUP BY d,a,c;
--#
-- source: t/group_by_hypergraph.test:154
SELECT a,d,c,sum(e) FROM t1 GROUP BY a,d,c;
--#
-- source: t/group_by_hypergraph.test:160
SELECT b,a,sum(e) FROM t1 GROUP BY b,a;
--#
-- source: t/group_by_hypergraph.test:175
CREATE VIEW num1000 AS
SELECT d1.n+d2.n*10+d3.n*100 n FROM num10 d1, num10 d2, num10 d3;
--#
-- source: t/group_by_hypergraph.test:178
CREATE TABLE t1(
  a INT,
  b INT,
  c INT,
  d INT,
  e INT,
  f INT,
  g INT,
  h INT,
  i INT,
  j INT,
  k INT,
  l INT,
  PRIMARY KEY(a,b),
  KEY ix1 (c,d),
  KEY ix2 (d,a,c),
  KEY ix3 (g,h,i,j),
  KEY ix4 (k,j,l),
  KEY ix5 (k,l)
);
--#
-- source: t/group_by_hypergraph.test:199
INSERT INTO t1
  SELECT n/100,n%100,n%5,n%7,n%11,n%13,n%10,n%10,n%10,n%10,n%10,n%10
  FROM num1000;
--#
-- source: t/group_by_hypergraph.test:290
CREATE TABLE t2 (
  c1 INT,
  c2 INT,
  c3 INT,
  PRIMARY KEY(c1,c2)
);
--#
-- source: t/group_by_hypergraph.test:297
INSERT INTO t2 SELECT n%5,n/5,n%3 FROM num10;
--#
-- source: t/group_by_hypergraph.test:317
DROP VIEW num1000;
--#
-- source: t/group_by_hypergraph.test:318
DROP TABLE num10, t1, t2;
--#
-- source: t/group_by_hypergraph.test:324
CREATE TABLE t (
col1 INT, col2 INT, col3 INT, col4 INT, col5 INT, col6 INT,
col7 INT, col8 INT, col9 INT, col10 INT, col11 INT, col12 INT,
col13 INT, col14 INT, col15 INT, col16 INT, col17 INT, col18 INT,
col19 INT, col20 INT, col21 INT, col22 INT, col23 INT, col24 INT,
col25 INT, col26 INT, col27 INT, col28 INT, col29 INT, col30 INT,
col31 INT, col32 INT, col33 INT, col34 INT, col35 INT, col36 INT,
col37 INT, col38 INT, col39 INT, col40 INT, col41 INT, col42 INT,
col43 INT, col44 INT, col45 INT, col46 INT, col47 INT, col48 INT,
col49 INT, col50 INT, col51 INT, col52 INT, col53 INT, col54 INT,
col55 INT, col56 INT, col57 INT, col58 INT, col59 INT, col60 INT,
col61 INT, col62 INT, col63 INT, col64 INT,
KEY (col1, col2), KEY (col2, col3), KEY (col3), KEY (col4), KEY (col5),
KEY (col6), KEY (col7), KEY (col8), KEY (col9), KEY (col10),
KEY (col11), KEY (col12), KEY (col13), KEY (col14), KEY (col15),
KEY (col16), KEY (col17), KEY (col18), KEY (col19), KEY (col20),
KEY (col21), KEY (col22), KEY (col23), KEY (col24), KEY (col25),
KEY (col26), KEY (col27), KEY (col28), KEY (col29), KEY (col30),
KEY (col31), KEY (col32), KEY (col33), KEY (col34), KEY (col35),
KEY (col36), KEY (col37), KEY (col38), KEY (col39), KEY (col40),
KEY (col41), KEY (col42), KEY (col43), KEY (col44), KEY (col45),
KEY (col46), KEY (col47), KEY (col48), KEY (col49), KEY (col50),
KEY (col51), KEY (col52), KEY (col53), KEY (col54), KEY (col55),
KEY (col56), KEY (col57), KEY (col58), KEY (col59), KEY (col60),
KEY (col61), KEY (col62), KEY (col63), KEY (col64));
--#
-- source: t/group_by_hypergraph.test:369
create table tb1(id int , id2 int, primary key (id));
--#
-- source: t/group_by_hypergraph.test:370
insert into tb1 values (1, 10), (2, 11), (3, 12), (4, 10), (5, 11), (6, 12), (7, 10), (8, 11), (9, 12), (10, 10), (11, 11), (12, 12);
--#
-- source: t/group_by_hypergraph.test:372
select sql_small_result avg(id) , id2 from tb1 where id2 != 5 group by id2;
--#
-- source: t/group_by_hypergraph.test:373
select sql_small_result avg(id) , id2 + 2 from tb1 group by id2;
--#
-- source: t/group_by_hypergraph.test:374
select sql_small_result avg(id), any_value(id) from tb1 group by id2;
--#
-- source: t/group_by_hypergraph.test:375
select sql_small_result 2000 + avg(id) * 100 , avg(id*2) a , id2 * 4 i from tb1 group by id2 * 4 order by a desc;
--#
-- source: t/group_by_hypergraph.test:377
select sql_small_result 2000 + avg(id) * 100 , avg(id*2) a , id2 * 4 i from tb1 group by id2 * 4 having i  < 48 order by a desc;
--#
-- source: t/group_by_hypergraph.test:383
create table tb2(id int , id3 int, primary key (id));
--#
-- source: t/group_by_hypergraph.test:384
insert into tb2 select * from tb1;
--#
-- source: t/group_by_hypergraph.test:386
select sql_small_result id2, (select avg(tb1.id) + id3 from tb2 where tb2.id = tb1.id2) from tb1 group by id2;
--#
-- source: t/group_by_hypergraph.test:388
select sql_small_result tb2.id, tb2.id3, id2, avg(tb1.id) from tb1, tb2 group by id2;
--#
-- source: t/group_by_hypergraph.test:390
drop table tb2;
--#
-- source: t/group_by_hypergraph.test:393
select sql_small_result ROUND(RAND(100)*10) r2, sum(1) r1 from tb1 group by id2  HAVING r1 = 4 and r2=2 ;
--#
-- source: t/group_by_hypergraph.test:394
select sql_small_result ROUND(RAND(100)*10) r2, sum(1) r1 from tb1 group by id2  HAVING r1 = 4 and (select r2=2);
--#
-- source: t/group_by_hypergraph.test:395
select sql_small_result ROUND(RAND(100)*any_value(id)) r2, sum(1) r1 from tb1 group by id2  HAVING r1 = 4 and r2=2 ;
--#
-- source: t/group_by_hypergraph.test:396
select sql_small_result id, ROUND(RAND(100)*10) r2, sum(1) r1 from tb1 group by id2  HAVING r1 = 4 and any_value(id)=2;
--#
-- source: t/group_by_hypergraph.test:397
select sql_small_result ROUND(RAND(100)*10) r2, sum(1) r1 , id from tb1 group by id2  HAVING r1 = 4 and (select any_value(id)=2) ;
--#
-- source: t/group_by_hypergraph.test:400
select sql_small_result id2, avg(id) + id, (select avg(id) + id), avg(id) + id2, (select avg(id) + id2) from tb1 group by id2;
--#
-- source: t/group_by_hypergraph.test:402
select sql_small_result distinct round(avg(id)/10-.2) from tb1 group by id2 order by id;
--#
-- source: t/group_by_hypergraph.test:409
create table tb2(a int , b int);
--#
-- source: t/group_by_hypergraph.test:410
insert into tb2 values (1, 10), (2, 11), (1, 13);
--#
-- source: t/group_by_hypergraph.test:411
select sql_small_result (select count(*) from tb2 where b + 5 > avg(tb1.id) + tb1.id2) e from tb1 group by id2 ;
--#
-- source: t/group_by_hypergraph.test:416
select sql_small_result SQL_BUFFER_RESULT 2000 + avg(id) * 100 , avg(id*2) a , id2 * 4 i from tb1 group by id2 * 4 having i  < 48 order by a desc;
--#
-- source: t/group_by_hypergraph.test:423
INSERT INTO t VALUES ('z', 12), ('m', 81), ('q', 9), ('e', 7),
                     ('z', 2), ('m', 8), ('q', 19), ('e', 17),
                     ('a', 92), ('b', 8), ('b', 0), ('c', 2);
--#
-- source: t/group_by_hypergraph.test:426
select sql_small_result txt, AVG(i) a, row_number() over() r FROM t GROUP BY txt order by a, txt;
--#
-- source: t/group_by_hypergraph.test:427
select sql_small_result txt, AVG(i), row_number() over() FROM t GROUP BY txt order by AVG(i);
--#
-- source: t/group_by_hypergraph.test:428
select sql_small_result txt, AVG(i)+2 a , row_number() over() FROM t GROUP BY txt order by -a;
--#
-- source: t/group_by_hypergraph.test:429
select sql_small_result txt, AVG(i)+2 a, (SELECT AVG(i) + 2) b, row_number() over() FROM t GROUP BY txt order by -b;
--#
-- source: t/group_by_hypergraph.test:430
select sql_small_result txt, AVG(i)+2 a, (SELECT AVG(i) + 2) b, row_number() over() FROM t GROUP BY txt order by b;
--#
-- source: t/group_by_hypergraph.test:431
select sql_small_result txt, AVG(i)+2 a, row_number() over()  FROM t GROUP BY txt order by a;
--#
-- source: t/group_by_hypergraph.test:432
select sql_small_result txt, AVG(i) a, row_number() over()  FROM t GROUP BY txt order by a;
--#
-- source: t/group_by_hypergraph.test:433
select sql_small_result txt, AVG(i) * 2 a, row_number() over()  FROM t GROUP BY txt order by txt;
--#
-- source: t/group_by_hypergraph.test:434
select sql_small_result txt, AVG(i) a, row_number() over()  FROM t GROUP BY txt order by txt;
--#
-- source: t/group_by_hypergraph.test:435
select sql_small_result txt, AVG(i) a , row_number() over() r FROM t GROUP BY txt order by 0-a;
--#
-- source: t/group_by_hypergraph.test:436
select sql_small_result txt, AVG(i) a , row_number() over() r FROM t GROUP BY txt order by a;
--#
-- source: t/group_by_hypergraph.test:437
select sql_small_result txt, AVG(i) a , row_number() over() r FROM t GROUP BY txt order by txt;
--#
-- source: t/group_by_hypergraph.test:441
select sql_small_result round(stddev(id2),5) from tb1 t1 group by (id + id2)%5;
--#
-- source: t/group_by_hypergraph.test:442
select sql_small_result round(stddev(id2),5) from tb1 t1 group by (select (id + id2)%5);
--#
-- source: t/group_by_hypergraph.test:443
select sql_small_result round(stddev(id2),5) from tb1 t1 group by (select (t2.id + t2.id2)%5 from tb1 t2 where t2.id = t1.id);
--#
-- source: t/group_by_hypergraph.test:446
create table t1 (oref int, grp int, ie int) ;
--#
-- source: t/group_by_hypergraph.test:447
insert into t1 (oref, grp, ie) values (1, 1, 1), (1, 1, 1), (1, 2, NULL), (2, 1, 3), (3, 1, 4), (3, 2, NULL);
--#
-- source: t/group_by_hypergraph.test:448
create table t2 (oref int, a int);
--#
-- source: t/group_by_hypergraph.test:449
insert into t2 values (1, 1), (2, 2), (3, 3), (4, NULL), (2, NULL);
--#
-- source: t/group_by_hypergraph.test:452
select a, oref, a in (select sql_small_result max(ie)  from t1
  where oref=t2.oref group by grp) Z from t2;
--#
-- source: t/group_by_hypergraph.test:455
select a, oref, a in (select sql_small_result any_value(ie) from t1 where oref=t2.oref
  group by grp having max(ie) is null or max(ie) is not null) Z from t2;
--#
-- source: t/group_by_hypergraph.test:462
create table tb2(pk int, col_int int, col_varchar varchar(1), PRIMARY KEY (pk));
--#
-- source: t/group_by_hypergraph.test:463
select count(alias2.col_int) as field1, alias1.pk as field2 from tb2 as alias1
  right join tb2 as alias2 on alias1.col_varchar = alias2.col_varchar
  where (alias2.col_int = alias1.col_int and alias1.pk IS NULL) group by field2;
--#
-- source: t/group_by_hypergraph.test:471
CREATE TABLE t1 (pk INTEGER, f1 INTEGER, f2 LONGTEXT, f3 VARCHAR(10),
                 f4 TIMESTAMP, PRIMARY KEY(pk));
--#
-- source: t/group_by_hypergraph.test:473
INSERT INTO t1 VALUES (1, NULL,  'fsfd', NULL, NULL),
                      (2, 34, 'fsfsfd', NULL, "1993-07-20 08:10:46");
--#
-- source: t/group_by_hypergraph.test:484
SELECT SQL_SMALL_RESULT avg(id) - 6.6 AS field1, id2  FROM tb1 GROUP BY id2
  ORDER BY abs(field1);
--#
-- source: t/group_by_hypergraph.test:486
SELECT SQL_BIG_RESULT   avg(id) - 6.6 AS field1, id2  FROM tb1 GROUP BY id2
  ORDER BY abs(field1);
--#
-- source: t/group_by_hypergraph.test:491
select avg(id) , id2 from tb1 where id2 != 5 group by id2 with rollup;
--#
-- source: t/group_by_hypergraph.test:499
select avg(id2*2)  over(), id2 from tb1 group by id2;
--#
-- source: t/group_by_hypergraph.test:528
create table t1(id int, id2 int);
--#
-- source: t/group_by_hypergraph.test:529
insert into t1 values (1, 10), (2, 11), (3, 12), (4, 10), (5, 11), (6, 12);
--#
-- source: t/group_by_hypergraph.test:531
SELECT sql_small_result 1 col1 FROM t1 GROUP BY @a := id LIMIT 1;
--#
-- source: t/group_by_hypergraph.test:532
SELECT * FROM (SELECT sql_small_result 1 col1 FROM t1 GROUP BY @a := id) s LIMIT 1;
--#
-- source: t/group_by_hypergraph.test:538
CREATE TABLE t(a INT PRIMARY KEY);
--#
-- source: t/group_by_hypergraph.test:540
SELECT 1 AS x
FROM t USE INDEX FOR GROUP BY()
GROUP BY ROLLUP(1);
--#
-- source: t/group_by_hypergraph.test:547
drop table tb1;
--#
-- source: t/group_min_max_ext-debug.test:13
SELECT a, b, MAX(d), MIN(d) FROM t
WHERE (a > 6) AND (c = 3 OR c = 40) AND
      (d = 11 OR d = 12)
GROUP BY a, b;
--#
-- source: t/group_min_max_innodb.test:10
drop table if exists t1,t4;
--#
-- source: t/group_min_max_innodb.test:18
create table t4 (
  pk_col int auto_increment primary key, a1 char(64), a2 char(64), b char(16), c char(16) not null, d char(16), dummy char(64) default ' '
) engine=innodb;
--#
-- source: t/group_min_max_innodb.test:23
insert into t4 (a1, a2, b, c, d) values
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
-- source: t/group_min_max_innodb.test:57
create index idx12672_0 on t4 (a1);
--#
-- source: t/group_min_max_innodb.test:58
create index idx12672_1 on t4 (a1,a2,b,c);
--#
-- source: t/group_min_max_innodb.test:59
create index idx12672_2 on t4 (a1,a2,b);
--#
-- source: t/group_min_max_innodb.test:62
select distinct a1 from t4 where pk_col not in (1,2,3,4);
--#
-- source: t/group_min_max_innodb.test:72
create table t1 (
  a varchar(30), b varchar(30), primary key(a), key(b)
) engine=innodb;
--#
-- source: t/group_min_max_innodb.test:84
create table t1(a int, key(a)) engine=innodb;
--#
-- source: t/group_min_max_innodb.test:87
select a, count(a) from t1 group by a with rollup;
--#
-- source: t/group_min_max_innodb.test:94
create table t1 (f1 int, f2 char(1), primary key(f1,f2)) charset utf8mb4 engine=innodb
stats_persistent=0;
--#
-- source: t/group_min_max_innodb.test:96
insert into t1 values ( 1,"e"),(2,"a"),( 3,"c"),(4,"d");
--#
-- source: t/group_min_max_innodb.test:98
explain select distinct f1 a, f1 b from t1;
--#
-- source: t/group_min_max_innodb.test:99
explain select distinct f1, f2 from t1;
--#
-- source: t/group_min_max_innodb.test:107
create table t1(pk int primary key) engine=innodb;
--#
-- source: t/group_min_max_innodb.test:108
create view v1 as select pk from t1 where pk < 20;
--#
-- source: t/group_min_max_innodb.test:110
insert into t1 values (1), (2), (3), (4);
--#
-- source: t/group_min_max_innodb.test:111
select distinct pk from v1;
--#
-- source: t/group_min_max_innodb.test:113
insert into t1 values (5), (6), (7);
--#
-- source: t/group_min_max_innodb.test:126
CREATE TABLE t1 (a CHAR(1), b CHAR(1), PRIMARY KEY (a,b))
charset utf8mb4 ENGINE=InnoDB;
--#
-- source: t/group_min_max_innodb.test:128
INSERT INTO t1 VALUES ('a', 'b'), ('c', 'd');
--#
-- source: t/group_min_max_innodb.test:129
EXPLAIN SELECT COUNT(DISTINCT a) FROM t1 WHERE b = 'b';
--#
-- source: t/group_min_max_innodb.test:130
SELECT COUNT(DISTINCT a) FROM t1 WHERE b = 'b';
--#
-- source: t/group_min_max_innodb.test:133
CREATE TABLE t1 (a CHAR(1) NOT NULL, b CHAR(1) NOT NULL, UNIQUE KEY (a,b))
charset utf8mb4 ENGINE=InnoDB;
--#
-- source: t/group_min_max_innodb.test:146
CREATE TABLE t0 (
  i1 INTEGER NOT NULL
);
--#
-- source: t/group_min_max_innodb.test:150
INSERT INTO t0 VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
                      (11),(12),(13),(14),(15),(16),(17),(18),(19),(20),
                      (21),(22),(23),(24),(25),(26),(27),(28),(29),(30);
--#
-- source: t/group_min_max_innodb.test:154
CREATE TABLE t1 (
  c1 CHAR(1) NOT NULL,
  i1 INTEGER NOT NULL,
  i2 INTEGER NOT NULL,
  UNIQUE KEY k1 (c1,i2)
) charset utf8mb4 ENGINE=InnoDB;
--#
-- source: t/group_min_max_innodb.test:161
INSERT INTO t1 SELECT 'A',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:162
INSERT INTO t1 SELECT 'B',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:163
INSERT INTO t1 SELECT 'C',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:164
INSERT INTO t1 SELECT 'D',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:165
INSERT INTO t1 SELECT 'E',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:166
INSERT INTO t1 SELECT 'F',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:168
CREATE TABLE t2 (
  c1 CHAR(1) NOT NULL,
  i1 INTEGER NOT NULL,
  i2 INTEGER NOT NULL,
  UNIQUE KEY k2 (c1,i1,i2)
) charset utf8mb4 ENGINE=InnoDB;
--#
-- source: t/group_min_max_innodb.test:175
INSERT INTO t2 SELECT 'A',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:176
INSERT INTO t2 SELECT 'B',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:177
INSERT INTO t2 SELECT 'C',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:178
INSERT INTO t2 SELECT 'D',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:179
INSERT INTO t2 SELECT 'E',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:180
INSERT INTO t2 SELECT 'F',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:192
SELECT TRACE RLIKE 'minmax_keypart_in_disjunctive_query'
AS OK FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: t/group_min_max_innodb.test:196
SELECT c1, max(i2) FROM t1 WHERE (c1 = 'C' AND i2 = 17) OR ( c1 = 'F')
GROUP BY c1;
--#
-- source: t/group_min_max_innodb.test:205
SELECT c1, max(i2) FROM t1 WHERE (c1 = 'C' OR ( c1 = 'F' AND i2 = 17))
GROUP BY c1;
--#
-- source: t/group_min_max_innodb.test:214
SELECT c1, max(i2) FROM t1 WHERE (c1 = 'C' OR c1 = 'F' ) AND ( i2 = 17 )
GROUP BY c1;
--#
-- source: t/group_min_max_innodb.test:223
SELECT c1, max(i2) FROM t1 
WHERE ((c1 = 'C' AND (i2 = 40 OR i2 = 30)) OR ( c1 = 'F' AND (i2 = 40 )))
GROUP BY c1;
--#
-- source: t/group_min_max_innodb.test:233
SELECT c1, i1, max(i2) FROM t2
WHERE (c1 = 'C' OR ( c1 = 'F' AND i1 < 35)) AND ( i2 = 17 )
GROUP BY c1,i1;
--#
-- source: t/group_min_max_innodb.test:243
SELECT c1, i1, max(i2) FROM t2 
WHERE (((c1 = 'C' AND i1 < 40) OR ( c1 = 'F' AND i1 < 35)) AND ( i2 = 17 ))
GROUP BY c1,i1;
--#
-- source: t/group_min_max_innodb.test:253
SELECT c1, i1, max(i2) FROM t2 
WHERE ((c1 = 'C' AND i1 < 40) OR ( c1 = 'F' AND i1 < 35) OR ( i2 = 17 ))
GROUP BY c1,i1;
--#
-- source: t/group_min_max_innodb.test:266
DROP TABLE t0,t1,t2;
--#
-- source: t/group_min_max_innodb.test:273
CREATE TABLE t1 (
  pk_col INT AUTO_INCREMENT PRIMARY KEY,
  a1 CHAR(64),
  KEY a1_idx (a1)
) charset utf8mb4 ENGINE=INNODB;
--#
-- source: t/group_min_max_innodb.test:278
INSERT INTO t1 (a1) VALUES ('a'),('a'),('a'),('a'), ('a');
--#
-- source: t/group_min_max_innodb.test:280
CREATE TABLE t2 (
  pk_col1 INT NOT NULL,
  pk_col2 INT NOT NULL,
  a1 CHAR(64),
  a2 CHAR(64),
  PRIMARY KEY(pk_col1, pk_col2),
  KEY a1_idx (a1),
  KEY a1_a2_idx (a1, a2)
) charset utf8mb4 ENGINE=INNODB;
--#
-- source: t/group_min_max_innodb.test:289
INSERT INTO t2 (pk_col1, pk_col2, a1, a2) VALUES (1,1,'a','b'),(1,2,'a','b'),
                                                 (1,3,'a','c'),(1,4,'a','c'),
                                                 (2,1,'a','d');
--#
-- source: t/group_min_max_innodb.test:297
SELECT DISTINCT a1
FROM t1
WHERE (pk_col = 2 OR pk_col = 22) AND a1 = 'a';
--#
-- source: t/group_min_max_innodb.test:303
SELECT COUNT(DISTINCT a1)
FROM t1
GROUP BY a1,pk_col;
--#
-- source: t/group_min_max_innodb.test:309
SELECT COUNT(DISTINCT a1)
FROM t2
GROUP BY a1,pk_col1;
--#
-- source: t/group_min_max_innodb.test:315
SELECT COUNT(DISTINCT a1)
FROM t2
GROUP BY a1,a2;
--#
-- source: t/group_min_max_innodb.test:348
CREATE TABLE t1 (
id int NOT NULL,
c1 int NOT NULL,
c2 int,
PRIMARY KEY(id),
INDEX c1_c2_idx(c1, c2));
--#
-- source: t/group_min_max_innodb.test:355
INSERT INTO t1 (id, c1, c2) VALUES (1,1,1), (2,2,2), (10,10,1), (11,10,8),
                                   (12,10,1), (13,10,2);
--#
-- source: t/group_min_max_innodb.test:362
SELECT DISTINCT c1
FROM t1
WHERE EXISTS (SELECT *
              FROM DUAL
              WHERE (c2 = 2));
--#
-- source: t/group_min_max_innodb.test:370
SELECT DISTINCT c1
FROM t1
WHERE 1 IN (2,
            (SELECT 1
            FROM DUAL
            WHERE (c2 = 2)),
            3);
--#
-- source: t/group_min_max_innodb.test:380
SELECT DISTINCT c1
FROM t1
WHERE c2 = 2;
--#
-- source: t/group_min_max_innodb.test:386
SELECT DISTINCT c1
FROM t1 IGNORE INDEX (c1_c2_idx)
WHERE EXISTS (SELECT *
              FROM DUAL
              WHERE (c2 = 2));
--#
-- source: t/group_min_max_innodb.test:394
SELECT DISTINCT c1
FROM t1 IGNORE INDEX (c1_c2_idx)
WHERE 1 IN (2,
            (SELECT 1
            FROM DUAL
            WHERE (c2 = 2)),
            3);
--#
-- source: t/group_min_max_innodb.test:412
SELECT TRACE INTO @trace FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: t/group_min_max_innodb.test:414
SELECT @trace RLIKE "keypart_reference_from_where_clause";
--#
-- source: t/group_min_max_innodb.test:430
CREATE TABLE t1(
  pk INT NOT NULL,
  c1 CHAR(2),
  c2 INT,
  PRIMARY KEY(pk),
  UNIQUE KEY ukey(c1, c2)
);
--#
-- source: t/group_min_max_innodb.test:438
INSERT INTO t1(pk, c1, c2) VALUES (1,1,1),(2,2,2),(3,3,3),(4,5,4);
--#
-- source: t/group_min_max_innodb.test:441
INSERT IGNORE INTo t1(pk, c1, c2)
  SELECT (@a:=@a+1),@a,@a FROM t1, t1 t2,t1 t3, t1 t4;
--#
-- source: t/group_min_max_innodb.test:446
SELECT * FROM t1 WHERE pk = 1 OR pk = 231;
--#
-- source: t/group_min_max_innodb.test:450
SELECT DISTINCT c1
FROM t1 FORCE INDEX(ukey)
WHERE pk IN (1,231) and c1 IS NOT NULL;
--#
-- source: t/group_min_max_innodb.test:455
SELECT DISTINCT c1
FROM t1 IGNORE INDEX(ukey)
WHERE pk IN (1,231) and c1 IS NOT NULL;
--#
-- source: t/group_min_max_innodb.test:471
CREATE TABLE t1 (
  pk INT NOT NULL AUTO_INCREMENT,
  c1 varchar(100) DEFAULT NULL,
  c2 INT NOT NULL,
  PRIMARY KEY (pk),
  UNIQUE KEY ukey (c2,c1)
);
--#
-- source: t/group_min_max_innodb.test:479
INSERT INTO t1(pk, c2) VALUES (100, 0), (101, 0), (102, 0), (103, 0);
--#
-- source: t/group_min_max_ps_protocol.test:13
CREATE TABLE t1 (a INT, b INT, INDEX (a,b));
--#
-- source: t/group_min_max_ps_protocol.test:14
INSERT INTO t1 (a, b) VALUES (1,1), (1,2), (1,3), (1,4), (1,5),
       (2,2), (2,3), (2,1), (3,1), (4,1), (4,2), (4,3), (4,4), (4,5), (4,6),
       (5,1), (5,2), (5,3), (5,4), (5,5);
--#
-- source: t/group_min_max_ps_protocol.test:19
EXPLAIN SELECT max(b), a FROM t1 GROUP BY a;
--#
-- source: t/group_min_max_ps_protocol.test:21
SELECT max(b), a FROM t1 GROUP BY a;
--#
-- source: t/group_min_max_ps_protocol.test:27
CREATE TABLE t2 SELECT max(b), a FROM t1 GROUP BY a;
--#
-- source: t/group_min_max_ps_protocol.test:31
SELECT * FROM (SELECT max(b), a FROM t1 GROUP BY a) b;
--#
-- source: t/group_min_max_ps_protocol.test:35
(SELECT max(b), a FROM t1 GROUP BY a) UNION
 (SELECT max(b), a FROM t1 GROUP BY a);
--#
-- source: t/group_min_max_ps_protocol.test:40
EXPLAIN (SELECT max(b), a FROM t1 GROUP BY a) UNION
 (SELECT max(b), a FROM t1 GROUP BY a);
--#
-- source: t/group_min_max_ps_protocol.test:45
EXPLAIN SELECT (SELECT max(b) FROM t1 GROUP BY a HAVING a < 2) x
  FROM t1 AS t1_outer;
--#
-- source: t/group_min_max_ps_protocol.test:48
EXPLAIN SELECT 1 FROM t1 AS t1_outer WHERE EXISTS
  (SELECT max(b) FROM t1 GROUP BY a HAVING a < 2);
--#
-- source: t/group_min_max_ps_protocol.test:51
EXPLAIN SELECT 1 FROM t1 AS t1_outer WHERE
  (SELECT max(b) FROM t1 GROUP BY a HAVING a < 2) > 12;
--#
-- source: t/group_min_max_ps_protocol.test:54
EXPLAIN SELECT 1 FROM t1 AS t1_outer WHERE
  a IN (SELECT max(b) FROM t1 GROUP BY a HAVING a < 2);
--#
-- source: t/group_min_max_ps_protocol.test:57
EXPLAIN SELECT 1 FROM t1 AS t1_outer GROUP BY a HAVING
  a > (SELECT max(b) FROM t1 GROUP BY a HAVING a < 2);
--#
-- source: t/group_min_max_ps_protocol.test:60
EXPLAIN SELECT 1 FROM t1 AS t1_outer1 LEFT JOIN t1 AS t1_outer2
   ON t1_outer1.a = (SELECT max(b) FROM t1 GROUP BY a HAVING a < 2)
   AND t1_outer1.b = t1_outer2.b;
--#
-- source: t/group_min_max_ps_protocol.test:64
EXPLAIN SELECT (SELECT (SELECT max(b) FROM t1 GROUP BY a HAVING a < 2) x
  FROM t1 AS t1_outer) x2 FROM t1 AS t1_outer2;
--#
-- source: t/group_min_max_ps_protocol.test:75
INSERT INTO t3 SELECT a,MAX(b) FROM t1 GROUP BY a;
--#
-- source: t/group_min_max_ps_protocol.test:80
INSERT INTO t3 SELECT 1, (SELECT MAX(b) FROM t1 GROUP BY a HAVING a < 2) 
  FROM t1 LIMIT 1;
--#
-- source: t/group_min_max_ps_protocol.test:85
DELETE FROM t3 WHERE (SELECT MAX(b) FROM t1 GROUP BY a HAVING a < 2) > 10000;
--#
-- source: t/group_min_max_ps_protocol.test:90
DELETE FROM t3 WHERE (SELECT (SELECT MAX(b) FROM t1 GROUP BY a HAVING a < 2) x 
                      FROM t1) > 10000;
--#
-- source: t/group_skip_scan.test:20
CREATE TABLE t1 ( a INT, KEY (a) );
--#
-- source: t/group_skip_scan.test:23
INSERT INTO t1 VALUES (NULL), (NULL);
--#
-- source: t/group_skip_scan.test:28
CREATE TABLE t1 ( a INT NOT NULL PRIMARY KEY);
--#
-- source: t/group_skip_scan_ext.test:13
SELECT a, b, MIN(d) FROM t
WHERE (a > 4) AND (c = 3 or c = 40) AND (d > 7)  GROUP BY a, b;
--#
-- source: t/group_skip_scan_ext.test:23
EXPLAIN SELECT a, b FROM t  WHERE (a > 4) AND (c = 3 OR c > 6)  GROUP BY a, b;
--#
-- source: t/group_skip_scan_ext.test:24
EXPLAIN SELECT a, b FROM t  WHERE (a > 4) AND (c = 3 OR c = 40) AND
        (d = -1 OR d = -2 OR d > 7)  GROUP BY a, b;
--#
-- source: t/group_skip_scan_ext.test:31
EXPLAIN SELECT a, b, MIN(d) FROM t WHERE (a > 9) AND (c = 3) GROUP BY a, b;
--#
-- source: t/group_skip_scan_ext.test:32
SELECT a, b, MIN(d) FROM t WHERE (a > 9) AND (c = 3) GROUP BY a, b;
--#
-- source: t/group_skip_scan_ext.test:33
EXPLAIN SELECT a, b, MIN(d), MAX(d) FROM t WHERE (a > 9) AND (c = 3) GROUP BY a, b;
--#
-- source: t/group_skip_scan_ext.test:34
SELECT a, b, MIN(d), MAX(d) FROM t WHERE (a > 9) AND (c = 3) GROUP BY a, b;
--#
-- source: t/group_skip_scan_hypergraph.test:15
CREATE TABLE t(a INT, b INT, c INT, KEY k1 (a,b));
--#
-- source: t/group_skip_scan_hypergraph.test:16
INSERT INTO t(a,b) VALUES (1,1),(1,2),(1,3),(2,1),(2,2),(2,2),(2,2),(2,3),(2,3),(2,4);
--#
-- source: t/group_skip_scan_hypergraph.test:28
CREATE TABLE t1 (pk INT AUTO_INCREMENT, int_val INT, int_key INT, PRIMARY KEY(pk));
--#
-- source: t/group_skip_scan_hypergraph.test:29
CREATE INDEX idx_t1_int_key ON t1(int_key);
--#
-- source: t/group_skip_scan_hypergraph.test:30
CREATE TABLE t2 (i1 BIGINT NOT NULL PRIMARY KEY);
--#
-- source: t/group_skip_scan_hypergraph.test:31
INSERT INTO t2 VALUES (8),(4),(6),(7);
--#
-- source: t/group_skip_scan_hypergraph.test:33
SELECT int_key AS field1 FROM t1 WHERE (int_key, NULL) IN
  (((SELECT i1 FROM t2 WHERE i1 = 7), 4), (ASCII('p'), 4) , (6 , 7))
GROUP BY field1;
--#
-- source: t/group_skip_scan_hypergraph.test:45
CREATE TABLE t (a INT, b INT, KEY k1 (a, b));
--#
-- source: t/group_skip_scan_hypergraph.test:46
INSERT INTO t VALUES (1,1), (1,2), (1,3), (2,1), (2,2),
                     (2,2), (2,2), (2,3), (2,3), (2,4);
--#
-- source: t/group_skip_scan_hypergraph.test:54
SELECT DISTINCT a, b FROM t WHERE b > 0 HAVING b < 10;
--#
-- source: t/gtids_anonymous_trxs_violations.test:28
CREATE TEMPORARY TABLE t1(a INT key);
--#
-- source: t/gtids_anonymous_trxs_violations.test:59
CREATE TABLE t1 SELECT 1 a;
--#
-- source: t/handler_debug.test:7
CREATE TABLE t(c1 INT, KEY k1(c1));
--#
-- source: t/handler_debug.test:8
INSERT INTO t VALUES (1),(2),(3),(5),(7);
--#
-- source: t/handler_myisam.test:29
CREATE TABLE t1 AS SELECT 1 AS f1;
--#
-- source: t/handler_myisam.test:36
CREATE TEMPORARY TABLE t1 AS SELECT 1 AS f1;
--#
-- source: t/handler_myisam.test:58
CREATE TABLE t1(a INT, b INT, PRIMARY KEY(a), KEY b(b), KEY ab(a, b));
--#
-- source: t/handler_myisam.test:68
INSERT INTO t1 VALUES (2, 20), (1, 10), (4, 40), (3, 30);
--#
-- source: t/handler_myisam.test:117
CREATE TEMPORARY TABLE IF NOT EXISTS t1 SELECT 1 AS f1;
--#
-- source: t/handler_myisam.test:147
ALTER TABLE t1 ADD COLUMN b INT;
--#
-- source: t/handler_myisam.test:153
CREATE INDEX b ON t1 (b);
--#
-- source: t/handler_myisam.test:175
CREATE TEMPORARY TABLE t1(a INT, b INT, INDEX i(a));
--#
-- source: t/handler_non_debug.test:8
CREATE TABLE s1.t1(c1 INTEGER, c2 INTEGER, KEY k1(c1), KEY k2(c2));
--#
-- source: t/handler_non_debug.test:9
INSERT INTO s1.t1 VALUES (1,10), (2,20), (3,30);
--#
-- source: t/handler_non_debug.test:64
DROP TABLE s1.t1;
--#
-- source: t/handler_read_last.test:5
CREATE TABLE t1 (a INT, INDEX (a));
--#
-- source: t/handler_read_last.test:9
SELECT a FROM t1 ORDER BY a LIMIT 1;
--#
-- source: t/handler_read_last.test:13
SELECT a FROM t1 ORDER BY a DESC LIMIT 1;
--#
-- source: t/handler_read_last.test:17
SELECT a FROM t1 ORDER BY a LIMIT 3;
--#
-- source: t/handler_read_last.test:21
SELECT a FROM t1 ORDER BY a DESC LIMIT 3;
--#
-- source: t/hash_join_hypergraph.test:9
CREATE TABLE t1(
  a INT NOT NULL PRIMARY KEY,
  b INT NOT NULL,
  c INT NOT NULL
);
--#
-- source: t/hash_join_hypergraph.test:15
INSERT INTO t1
WITH RECURSIVE qn(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM qn WHERE n<20)
SELECT n, n%7, n%5 FROM qn;
--#
-- source: t/hash_join_hypergraph.test:44
CREATE TABLE small_tab(x INT);
--#
-- source: t/hash_join_hypergraph.test:45
INSERT INTO small_tab VALUES (1), (2), (3), (4), (5), (6);
--#
-- source: t/hash_join_hypergraph.test:47
CREATE TABLE large_tab(x INT);
--#
-- source: t/hash_join_hypergraph.test:48
INSERT INTO large_tab SELECT x FROM small_tab;
--#
-- source: t/hash_join_hypergraph.test:49
INSERT INTO large_tab SELECT x FROM large_tab;
--#
-- source: t/hash_join_hypergraph.test:54
SELECT COUNT(*) FROM small_tab;
--#
-- source: t/hash_join_hypergraph.test:55
SELECT COUNT(*) FROM large_tab;
--#
-- source: t/hash_join_hypergraph.test:65
DROP TABLE large_tab;
--#
-- source: t/hash_join_hypergraph.test:66
DROP TABLE small_tab;
--#
-- source: t/hash_join_hypergraph.test:72
CREATE TABLE narrow (a INT);
--#
-- source: t/hash_join_hypergraph.test:73
CREATE TABLE wide (a INT, c VARCHAR(2048));
--#
-- source: t/hash_join_hypergraph.test:75
INSERT INTO narrow
  WITH RECURSIVE qn(n) AS (
    SELECT 1 UNION ALL SELECT n+1 FROM qn WHERE n < 256
  )
  SELECT n FROM qn;
--#
-- source: t/hash_join_hypergraph.test:81
INSERT INTO wide SELECT a, REPEAT('X', 2048) FROM narrow LIMIT 240;
--#
-- source: t/hash_join_hypergraph.test:93
DROP TABLE narrow,wide;
--#
-- source: t/hash_join_hypergraph.test:108
SELECT 1 FROM t1 x1 JOIN t1 x2 ON x1.x=x2.x;
--#
-- source: t/hash_join_hypergraph.test:111
SELECT REGEXP_SUBSTR(trace, "- [{]HASH_JOIN",1,1,'n') IS NULL first,
REGEXP_SUBSTR(trace, "- [{]HASH_JOIN",1,2,'n') IS NULL second
FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: t/hash_join_hypergraph.test:127
CREATE TABLE t1 (col1 INT, pad CHAR(50) DEFAULT 'x');
--#
-- source: t/hash_join_hypergraph.test:128
INSERT INTO t1 (col1) VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10);
--#
-- source: t/hash_join_hypergraph.test:146
SELECT * FROM t1, t2 WHERE t1.col1 = t2.col1 LIMIT 3;
--#
-- source: t/hash_join_hypergraph.test:148
SELECT trace LIKE '%allow_spill_to_disk=false%' AS no_spill_proposed
  FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: t/hash_join_hypergraph.test:154
SELECT * FROM t1, t2 WHERE t1.col1 = t2.col1;
--#
-- source: t/hash_join_hypergraph.test:162
SELECT * FROM t1 STRAIGHT_JOIN t2 ON t1.col1 = t2.col1 LIMIT 3;
--#
-- source: t/hash_join_hypergraph.test:171
SELECT * FROM t1 LEFT JOIN t2 ON t1.col1 = t2.col1 LIMIT 3;
--#
-- source: t/hash_join_hypergraph.test:180
(SELECT t1.col1 FROM t1 JOIN t2 ON t1.col1 = t2.col1)
UNION DISTINCT
(SELECT col1 FROM t2) LIMIT 3;
--#
-- source: t/hash_join_hypergraph.test:197
CREATE TABLE t3 (col1 INT, pad CHAR(200) DEFAULT 'x');
--#
-- source: t/hash_join_hypergraph.test:198
INSERT INTO t3 (col1)
  WITH RECURSIVE seq(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM seq WHERE n<1000)
  SELECT n FROM seq;
--#
-- source: t/hash_join_hypergraph.test:201
CREATE TABLE t4 SELECT * FROM t3;
--#
-- source: t/hash_join_hypergraph.test:230
SELECT * FROM t3, t4 WHERE t3.col1 = t4.col1 LIMIT 3;
--#
-- source: t/hash_join_hypergraph.test:236
SELECT * FROM t3, t4 WHERE t3.col1 = t4.col1;
--#
-- source: t/hash_join_hypergraph.test:249
DROP TABLE t3, t4;
--#
-- source: t/having.test:9
select count(a) as b from t1 where a=0 having b > 0;
--#
-- source: t/having.test:12
select count(a) as b from t1 where a=0 having b >=0;
--#
-- source: t/having.test:14
explain select count(a) as b from t1 where a=0 having b >=0;
--#
-- source: t/having.test:21
CREATE TABLE t1 (
  raw_id int(10) NOT NULL default '0',
  chr_start int(10) NOT NULL default '0',
  chr_end int(10) NOT NULL default '0',
  raw_start int(10) NOT NULL default '0',
  raw_end int(10) NOT NULL default '0',
  raw_ori int(2) NOT NULL default '0'
);
--#
-- source: t/having.test:30
INSERT INTO t1 VALUES (469713,1,164123,1,164123,1),(317330,164124,317193,101,153170,1),(469434,317194,375620,101,58527,1),(591816,375621,484273,1,108653,1),(591807,484274,534671,91,50488,1),(318885,534672,649362,101,114791,1),(318728,649363,775520,102,126259,1),(336829,775521,813997,101,38577,1),(317740,813998,953227,101,139330,1),(1,813998,953227,101,139330,1);
--#
-- source: t/having.test:32
CREATE TABLE t2 (
  id int(10) unsigned NOT NULL default '0',
  contig_id int(10) unsigned NOT NULL default '0',
  seq_start int(10) NOT NULL default '0',
  seq_end int(10) NOT NULL default '0',
  strand tinyint(2) NOT NULL default '0',
  KEY id (id)
);
--#
-- source: t/having.test:40
INSERT INTO t2 VALUES (133195,469713,61327,61384,1),(133196,469713,64113,64387,1),(133197,1,1,1,0),(133197,1,1,1,-2);
--#
-- source: t/having.test:41
SELECT e.id,
   MIN( IF(sgp.raw_ori=1,
          (e.seq_start+sgp.chr_start-sgp.raw_start),  
          (sgp.chr_start+sgp.raw_end-e.seq_end))) as start, 
   MAX( IF(sgp.raw_ori=1,
           (e.seq_end+sgp.chr_start-sgp.raw_start),  
           (sgp.chr_start+sgp.raw_end-e.seq_start))) as end, 
   AVG(IF (sgp.raw_ori=1,e.strand,(-e.strand))) as chr_strand 
FROM  t1 sgp,
      t2 e  
WHERE sgp.raw_id=e.contig_id 
GROUP BY e.id 
HAVING chr_strand= -1 and end >= 0 
  AND start <= 999660;
--#
-- source: t/having.test:61
CREATE TABLE t1 (Fld1 int(11) default NULL,Fld2 int(11) default NULL);
--#
-- source: t/having.test:62
INSERT INTO t1 VALUES (1,10),(1,20),(2,NULL),(2,NULL),(3,50);
--#
-- source: t/having.test:63
select Fld1, max(Fld2) as q from t1 group by Fld1 having q is not null;
--#
-- source: t/having.test:64
select Fld1, max(Fld2) from t1 group by Fld1 having max(Fld2) is not null;
--#
-- source: t/having.test:65
select Fld1, max(Fld2) from t1 group by Fld1 having avg(Fld2) is not null;
--#
-- source: t/having.test:66
select Fld1, max(Fld2) from t1 group by Fld1 having std(Fld2) is not null;
--#
-- source: t/having.test:67
select Fld1, max(Fld2) from t1 group by Fld1 having variance(Fld2) is not null;
--#
-- source: t/having.test:75
select id, sum(qty) as sqty from t1 group by id having sqty>2;
--#
-- source: t/having.test:76
select sum(qty) as sqty from t1 group by id having count(id) > 0;
--#
-- source: t/having.test:77
select sum(qty) as sqty from t1 group by id having count(distinct id) > 0;
--#
-- source: t/having.test:85
CREATE TABLE t1 (
  `id` bigint(20) NOT NULL default '0',
  `description` text
);
--#
-- source: t/having.test:90
CREATE TABLE t2 (
  `id` bigint(20) NOT NULL default '0',
  `description` varchar(20)
);
--#
-- source: t/having.test:95
INSERT INTO t1  VALUES (1, 'test');
--#
-- source: t/having.test:96
INSERT INTO t2 VALUES (1, 'test');
--#
-- source: t/having.test:98
CREATE TABLE t3 (
  `id`       bigint(20) NOT NULL default '0',
  `order_id` bigint(20) NOT NULL default '0'
);
--#
-- source: t/having.test:103
select
	a.id, a.description,
	count(b.id) as c 
from t1 a left join t3 b on a.id=b.order_id 
group by a.id, a.description 
having (a.description is not null) and (c=0);
--#
-- source: t/having.test:110
select
	a.*, 
	count(b.id) as c 
from t2 a left join t3 b on a.id=b.order_id 
group by a.id, a.description
having (a.description is not null) and (c=0);
--#
-- source: t/having.test:117
INSERT INTO t1  VALUES (2, 'test2');
--#
-- source: t/having.test:132
INSERT INTO t1 VALUES (3), (4), (1), (3), (1);
--#
-- source: t/having.test:135
SELECT SUM(a) FROM t1 GROUP BY a HAVING SUM(a)>0;
--#
-- source: t/having.test:137
SELECT SUM(a) FROM t1 GROUP BY a HAVING SUM(a);
--#
-- source: t/having.test:146
INSERT INTO t1 VALUES (1), (2), (1), (3), (2), (1);
--#
-- source: t/having.test:148
SELECT a FROM t1 GROUP BY a HAVING a > 1;
--#
-- source: t/having.test:149
SELECT a FROM t1 GROUP BY a HAVING 1 != 1 AND a > 1;
--#
-- source: t/having.test:150
SELECT 0 AS x, a FROM t1 GROUP BY x,a HAVING x=1 AND a > 1;
--#
-- source: t/having.test:153
EXPLAIN SELECT a FROM t1 GROUP BY a HAVING 1 != 1 AND a > 1;
--#
-- source: t/having.test:154
EXPLAIN SELECT 0 AS x, a FROM t1 GROUP BY x,a HAVING x=1 AND a > 1;
--#
-- source: t/having.test:156
DROP table t1;
--#
-- source: t/having.test:163
CREATE TABLE t2 (b int PRIMARY KEY, a int);
--#
-- source: t/having.test:164
CREATE TABLE t3 (b int, flag int);
--#
-- source: t/having.test:167
INSERT INTO t2 VALUES (1,1), (2,1), (3,1);
--#
-- source: t/having.test:168
INSERT INTO t3(b,flag) VALUES (2, 1);
--#
-- source: t/having.test:170
SELECT t1.a
  FROM t1 INNER JOIN t2 ON t1.a=t2.a LEFT JOIN t3 ON t2.b=t3.b
    GROUP BY t1.a, t2.b HAVING MAX(t3.flag)=0;
--#
-- source: t/having.test:174
SELECT DISTINCT t1.a, MAX(t3.flag)
  FROM t1 INNER JOIN t2 ON t1.a=t2.a LEFT JOIN t3 ON t2.b=t3.b
    GROUP BY t1.a, t2.b HAVING MAX(t3.flag)=0;
--#
-- source: t/having.test:178
SELECT DISTINCT t1.a
  FROM t1 INNER JOIN t2 ON t1.a=t2.a LEFT JOIN t3 ON t2.b=t3.b
    GROUP BY t1.a, t2.b HAVING MAX(t3.flag)=0;
--#
-- source: t/having.test:196
create table t1 (col1 int, col2 varchar(5), col_t1 int);
--#
-- source: t/having.test:197
create table t2 (col1 int, col2 varchar(5), col_t2 int);
--#
-- source: t/having.test:198
create table t3 (col1 int, col2 varchar(5), col_t3 int);
--#
-- source: t/having.test:200
insert into t1 values(10,'hello',10);
--#
-- source: t/having.test:201
insert into t1 values(20,'hello',20);
--#
-- source: t/having.test:202
insert into t1 values(30,'hello',30);
--#
-- source: t/having.test:203
insert into t1 values(10,'bye',10);
--#
-- source: t/having.test:204
insert into t1 values(10,'sam',10);
--#
-- source: t/having.test:205
insert into t1 values(10,'bob',10);
--#
-- source: t/having.test:208
insert into t3 select * from t1;
--#
-- source: t/having.test:210
select count(*) from t1 group by col1 having col1 = 10;
--#
-- source: t/having.test:211
select count(*) as count_col1 from t1 group by col1 having col1 = 10;
--#
-- source: t/having.test:212
select count(*) as count_col1 from t1 as tmp1 group by col1 having col1 = 10;
--#
-- source: t/having.test:213
select count(*) from t1 group by col2 having col2 = 'hello';
--#
-- source: t/having.test:215
select count(*) from t1 group by col2 having col1 = 10;
--#
-- source: t/having.test:217
select col1 as count_col1 from t1 as tmp1 group by col1 having col1 = 10;
--#
-- source: t/having.test:219
select col1 as count_col1 from t1 as tmp1 group by col1 having count_col1 = 10;
--#
-- source: t/having.test:221
select col1 as count_col1 from t1 as tmp1 group by count_col1 having col1 = 10;
--#
-- source: t/having.test:226
select col1 as count_col1 from t1 as tmp1 group by count_col1 having count_col1 = 10;
--#
-- source: t/having.test:230
select col1 as count_col1,col2 from t1 as tmp1 group by col1,col2 having col1 = 10;
--#
-- source: t/having.test:232
select col1 as count_col1,col2 from t1 as tmp1 group by col1,col2 having count_col1 = 10;
--#
-- source: t/having.test:234
select col1 as count_col1,col2 from t1 as tmp1 group by col1,col2 having col2 = 'hello';
--#
-- source: t/having.test:236
select col1 as count_col1,col2 as group_col2 from t1 as tmp1 group by col1,col2 having group_col2 = 'hello';
--#
-- source: t/having.test:238
select sum(col1) as co12 from t1 group by col2 having col2 10;
--#
-- source: t/having.test:240
select sum(col1) as co2, count(col2) as cc from t1 group by col1 having col1 =10;
--#
-- source: t/having.test:242
select t2.col2 from t2 group by t2.col1, t2.col2 having t1.col1 <= 10;
--#
-- source: t/having.test:250
select t1.col1 from t1
where t1.col2 in 
      (select t2.col2 from t2 
       group by t2.col1, t2.col2 having t2.col1 <= 10);
--#
-- source: t/having.test:255
select t1.col1 from t1
where t1.col2 in 
      (select t2.col2 from t2
       group by t2.col1, t2.col2
       having t2.col1 <=
              (select min(t3.col1) from t3));
--#
-- source: t/having.test:264
select t1.col1 from t1
where t1.col2 in
      (select t2.col2 from t2 
       group by t2.col1, t2.col2 having t1.col1 <= 10);
--#
-- source: t/having.test:271
select t1.col1 from t1
where t1.col2 in 
      (select t2.col2 from t2 
       group by t2.col1, t2.col2 having col_t1 <= 10);
--#
-- source: t/having.test:277
select sum(col1) from t1
group by col_t1
having (select col_t1 from t2 where col_t1 = col_t2 order by col_t2 limit 1);
--#
-- source: t/having.test:284
select t1.col1 from t1
where t1.col2 in 
      (select t2.col2 from t2 
       group by t2.col1, t2.col2 having col_t1 <= 10)
having col_t1 <= 20;
--#
-- source: t/having.test:292
select t1.col1 from t1
where t1.col2 in 
      (select t2.col2 from t2 
       group by t2.col1, t2.col2 having col_t1 <= 10)
group by col_t1
having col_t1 <= 20;
--#
-- source: t/having.test:305
select col_t1, sum(col1) from t1
group by col_t1
having col_t1 > 10 and
       exists (select sum(t2.col1) from t2
               group by t2.col2 having t2.col2 > 'b');
--#
-- source: t/having.test:315
select sum(col1) from t1
group by col_t1
having col_t1 in (select sum(t2.col1) from t2
                  group by t2.col2, t2.col1 having t2.col1 = t1.col1);
--#
-- source: t/having.test:322
select sum(col1) from t1
group by col_t1
having col_t1 in (select sum(t2.col1) from t2
                  group by t2.col2, t2.col1 having t2.col1 = col_t1);
--#
-- source: t/having.test:331
select t1.col1, t2.col1 from t1, t2 where t1.col1 = t2.col1
group by t1.col1, t2.col1 having col1 = 2;
--#
-- source: t/having.test:335
select t1.col1*10+t2.col1 from t1,t2 where t1.col1=t2.col1
group by t1.col1, t2.col1 having col1 = 2;
--#
-- source: t/having.test:344
select count(*) from t1 group by s1 having s1 is null;
--#
-- source: t/having.test:348
select s1*0 as s1 from t1 group by s1 having s1 <> 0;
--#
-- source: t/having.test:354
select s1*0 from t1 group by s1 having s1 = 0;
--#
-- source: t/having.test:356
select s1 from t1 group by 1 having 1 = 0;
--#
-- source: t/having.test:358
select count(s1) from t1 group by s1 having count(1+1)=2;
--#
-- source: t/having.test:362
select count(s1) from t1 group by s1 having s1*0=0;
--#
-- source: t/having.test:365
select * from t1 a, t1 b group by a.s1 having s1 is null;
--#
-- source: t/having.test:377
create table t1 (s1 char character set latin1 collate latin1_german1_ci);
--#
-- source: t/having.test:381
select s1,count(s1) from t1
group by s1 collate latin1_swedish_ci having s1 = 'y';
--#
-- source: t/having.test:402
CREATE TABLE STAFF
 (EMPNUM   CHAR(3) NOT NULL UNIQUE,
  EMPNAME  CHAR(20),
  GRADE    DECIMAL(4),
  CITY     CHAR(15));
--#
-- source: t/having.test:408
CREATE TABLE PROJ
 (PNUM     CHAR(3) NOT NULL UNIQUE,
  PNAME    CHAR(20),
  PTYPE    CHAR(6),
  BUDGET   DECIMAL(9),
  CITY     CHAR(15));
--#
-- source: t/having.test:415
INSERT INTO STAFF VALUES ('E1','Alice',12,'Deale');
--#
-- source: t/having.test:416
INSERT INTO STAFF VALUES ('E2','Betty',10,'Vienna');
--#
-- source: t/having.test:417
INSERT INTO STAFF VALUES ('E3','Carmen',13,'Vienna');
--#
-- source: t/having.test:418
INSERT INTO STAFF VALUES ('E4','Don',12,'Deale');
--#
-- source: t/having.test:419
INSERT INTO STAFF VALUES ('E5','Ed',13,'Akron');
--#
-- source: t/having.test:421
INSERT INTO PROJ VALUES  ('P1','MXSS','Design',10000,'Deale');
--#
-- source: t/having.test:422
INSERT INTO PROJ VALUES  ('P2','CALM','Code',30000,'Vienna');
--#
-- source: t/having.test:423
INSERT INTO PROJ VALUES  ('P3','SDP','Test',30000,'Tampa');
--#
-- source: t/having.test:424
INSERT INTO PROJ VALUES  ('P4','SDP','Design',20000,'Deale');
--#
-- source: t/having.test:425
INSERT INTO PROJ VALUES  ('P5','IRM','Test',10000,'Vienna');
--#
-- source: t/having.test:426
INSERT INTO PROJ VALUES  ('P6','PAYR','Design',50000,'Deale');
--#
-- source: t/having.test:442
select f1 from t1 having max(f1)=f1;
--#
-- source: t/having.test:444
select f1 from t1 group by f1 having max(f1)=f1;
--#
-- source: t/having.test:456
CREATE TABLE t1 ( a INT, b INT);
--#
-- source: t/having.test:457
INSERT INTO t1 VALUES (1, 1), (2,2), (3, NULL);
--#
-- source: t/having.test:458
SELECT b, COUNT(DISTINCT a) FROM t1 GROUP BY b HAVING b is NULL;
--#
-- source: t/having.test:466
CREATE TABLE t1
(
 id1 INT,
 id2 INT NOT NULL,
 INDEX id1(id2)
);
--#
-- source: t/having.test:473
INSERT INTO t1 SET id1=1, id2=1;
--#
-- source: t/having.test:474
INSERT INTO t1 SET id1=2, id2=1;
--#
-- source: t/having.test:475
INSERT INTO t1 SET id1=3, id2=1;
--#
-- source: t/having.test:477
SELECT t1.id1,
(SELECT 0 FROM DUAL
 WHERE t1.id1=t1.id1) AS amount FROM t1
WHERE t1.id2 = 1
HAVING amount > 0
ORDER BY t1.id1;
--#
-- source: t/having.test:489
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 INT, f3 INT);
--#
-- source: t/having.test:490
INSERT INTO t1 VALUES (2,7,9), (4,7,9), (6,2,9), (17,0,9);
--#
-- source: t/having.test:492
SELECT table1.f1, table2.f2
FROM t1 AS table1
JOIN t1 AS table2 ON table1.f3 = table2.f3
WHERE table2.f1 = 2
GROUP BY table1.f1, table2.f2
HAVING (table2.f2 = 8 AND table1.f1 >= 6);
--#
-- source: t/having.test:499
EXPLAIN
SELECT table1.f1, table2.f2
FROM t1 AS table1
JOIN t1 AS table2 ON table1.f3 = table2.f3
WHERE table2.f1 = 2
GROUP BY table1.f1, table2.f2
HAVING (table2.f2 = 8 AND table1.f1 >= 6);
--#
-- source: t/having.test:507
EXPLAIN
SELECT table1.f1, table2.f2
FROM t1 AS table1
JOIN t1 AS table2 ON table1.f3 = table2.f3
WHERE table2.f1 = 2
GROUP BY table1.f1, table2.f2
HAVING (table2.f2 = 8);
--#
-- source: t/having.test:521
INSERT INTO t1 VALUES (10,8);
--#
-- source: t/having.test:523
INSERT INTO t2 VALUES (5);
--#
-- source: t/having.test:525
SELECT  COUNT(f1) FROM t2
HAVING (7, 9)  IN (SELECT f1, MIN(f2) FROM t1);
--#
-- source: t/having.test:530
CREATE TABLE t1 (f1 INT, f2 VARCHAR(1));
--#
-- source: t/having.test:531
INSERT INTO t1 VALUES (16,'f');
--#
-- source: t/having.test:533
CREATE TABLE t2 (f1 INT, f2 VARCHAR(1));
--#
-- source: t/having.test:534
INSERT INTO t2 VALUES (13,'f');
--#
-- source: t/having.test:535
INSERT INTO t2 VALUES (20,'f');
--#
-- source: t/having.test:536
CREATE TABLE t3 (f1 INT, f2 VARCHAR(1));
--#
-- source: t/having.test:537
INSERT INTO t3 VALUES (7,'f');
--#
-- source: t/having.test:539
SELECT t1.f2 FROM t1
STRAIGHT_JOIN (t2 JOIN t3 ON t3.f2  = t2.f2  ) ON t3 .f2  = t2 .f2
HAVING ('v', 'i') NOT IN (SELECT f2, MIN(f2) FROM t1)
ORDER BY f2;
--#
-- source: t/having.test:550
INSERT INTO t1 VALUES (16,'d');
--#
-- source: t/having.test:552
INSERT INTO t2 VALUES (13,'e');
--#
-- source: t/having.test:553
INSERT INTO t2 VALUES (20,'d');
--#
-- source: t/having.test:555
SELECT MAX(t2.f2) FROM t2 JOIN t1 ON t1.f2
HAVING ('e' , 'd') IN
(SELECT ts1.f2, ts2.f2 FROM t2 ts1 JOIN t2 ts2 ON ts1.f1)
ORDER BY t1.f2;
--#
-- source: t/having.test:568
CREATE TABLE t1 (f1 INT(11), f2 VARCHAR(1), PRIMARY KEY (f1));
--#
-- source: t/having.test:569
INSERT INTO t1 VALUES (1,'f');
--#
-- source: t/having.test:571
CREATE TABLE t2 (f1 INT(11), f2 VARCHAR(1));
--#
-- source: t/having.test:572
INSERT INTO t2 VALUES (2,'m');
--#
-- source: t/having.test:573
INSERT INTO t2 VALUES (3,'m');
--#
-- source: t/having.test:574
INSERT INTO t2 VALUES (11,NULL);
--#
-- source: t/having.test:575
INSERT INTO t2 VALUES (12,'k');
--#
-- source: t/having.test:577
SELECT MAX(t1.f1) field1
FROM t1 JOIN t2 ON t2.f2 LIKE 'x'
HAVING field1 < 7;
--#
-- source: t/having.test:588
INSERT INTO t1 VALUES (1, 0), (2, 1), (3, 2);
--#
-- source: t/having.test:591
SELECT t1.f1
FROM t1
HAVING (3, 2) IN (SELECT f1, f2 FROM t2) AND t1.f1  >= 0
ORDER BY t1.f1;
--#
-- source: t/having.test:596
SELECT t1.f1
FROM t1
HAVING (3, 2) IN (SELECT 4, 2) AND t1.f1  >= 0
ORDER BY t1.f1;
--#
-- source: t/having.test:601
SELECT t1.f1
FROM t1
HAVING 2 IN (SELECT f2 FROM t2) AND t1.f1  >= 0
ORDER BY t1.f1;
--#
-- source: t/having.test:616
CREATE TABLE t2 (
  f1 INT,
  PRIMARY KEY (f1)
);
--#
-- source: t/having.test:622
CREATE TABLE t1 (
  f1 INT,
  f2 VARCHAR(1),
  f3 VARCHAR(1),
  PRIMARY KEY (f1),
  KEY (f2, f1)
);
--#
-- source: t/having.test:629
INSERT INTO t1 VALUES (8, 'g', 'g'), (11, 'a', 'a');
--#
-- source: t/having.test:631
SELECT t1.f1 FROM t1 JOIN t2 ON t2.f1 = t1.f1
WHERE t1.f3 AND t1.f2 IN ('f')
HAVING (1 ,6) IN (SELECT 3, 6)
ORDER BY t1.f1;
--#
-- source: t/having.test:642
CREATE TABLE t1 (pk INT PRIMARY KEY, i4 INT);
--#
-- source: t/having.test:643
INSERT INTO t1 VALUES (2,7), (4,7), (6,2), (17,0);
--#
-- source: t/having.test:646
SELECT MIN(table1.i4), MIN(table2.pk) as min_pk
FROM t1 as table1, t1 as table2
WHERE table1.pk = 1;
--#
-- source: t/having.test:651
SELECT MIN(table1.i4), MIN(table2.pk) as min_pk
FROM t1 as table1, t1 as table2
WHERE table1.pk = 1
HAVING min_pk <= 10;
--#
-- source: t/having.test:666
insert into t1 values(1,10),(2,20),(3,30);
--#
-- source: t/having.test:667
select a from t1 having a=3;
--#
-- source: t/having.test:668
select a as x from t1 having x=3;
--#
-- source: t/having.test:669
select avg(a) as x from t1 having x=2;
--#
-- source: t/having.test:670
select a as foo, sum(b) as bar from t1 group by a having foo<10;
--#
-- source: t/having.test:671
select a as foo, sum(b) as bar from t1
 group by a
 having bar>10
 order by foo+10;
--#
-- source: t/having.test:675
select a as foo,
  (select t1_inner.b from t1 as t1_inner where
   t1_inner.a=t1_outer.a+1)
 as bar from t1 as t1_outer
 group by a
 having bar<30
 order by bar+5;
--#
-- source: t/having.test:682
select a as foo,
  (select t1_inner.b from t1 as t1_inner where
   t1_inner.a=t1_outer.a+1)
 as bar from t1 as t1_outer
 group by foo
 having bar<30
 order by bar+5;
--#
-- source: t/having.test:697
SELECT a FROM (SELECT 1 FROM t1 AS From1) AS From2 
  NATURAL RIGHT OUTER JOIN t1 AS Outjoin3 
GROUP BY 1 HAVING (
  SELECT 1 FROM t1 AS Grouphaving4 GROUP BY 1 HAVING a);
--#
-- source: t/having.test:701
SELECT a FROM (SELECT 1 FROM t1 AS From1) AS From2
  NATURAL RIGHT OUTER JOIN t1 AS Outjoin3
GROUP BY 1 HAVING
  sin((SELECT 1 FROM t1 AS Grouphaving4 GROUP BY 1 HAVING a));
--#
-- source: t/having.test:706
CREATE TABLE t2 (a INT) ENGINE=INNODB;
--#
-- source: t/having.test:707
SELECT Outjoin3.a FROM (SELECT 1 FROM t1 AS From1) AS From2 
NATURAL RIGHT OUTER JOIN t2 AS Outjoin3 
GROUP BY 1 HAVING (
SELECT 1 FROM t1 AS GroupHaving4 GROUP BY 1 HAVING a);
--#
-- source: t/having.test:722
CREATE TABLE series (
  val INT(10) UNSIGNED NOT NULL
);
--#
-- source: t/having.test:725
INSERT INTO series VALUES(1);
--#
-- source: t/having.test:726
CREATE TABLE seq_calls (
  c INT
);
--#
-- source: t/having.test:729
INSERT INTO seq_calls VALUES(0);
--#
-- source: t/having_myisam.test:9
CREATE TABLE `t1` (
  `pk` int(11) NOT NULL AUTO_INCREMENT,
  `int_key` int(11) NOT NULL,
  PRIMARY KEY (`pk`),
  KEY `int_key` (`int_key`)
) AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
--#
-- source: t/having_myisam.test:16
INSERT INTO `t1` VALUES (1,7),(2,9);
--#
-- source: t/having_myisam.test:18
SELECT `pk`, `int_key` field1
FROM t1 WHERE  `pk`  <  3
HAVING  field1  <  8
ORDER  BY field1;
--#
-- source: t/having_myisam.test:31
CREATE TABLE ot (i int) ENGINE=MyISAM;
--#
-- source: t/having_myisam.test:32
INSERT INTO ot VALUES (1);
--#
-- source: t/having_myisam.test:34
CREATE TABLE it (i int) ENGINE=MyISAM;
--#
-- source: t/having_myisam.test:35
INSERT INTO it VALUES (7), (8);
--#
-- source: t/having_myisam.test:37
SELECT COUNT(i) AS x
FROM ot
WHERE (i) IN (SELECT i FROM it WHERE it.i <= 4) OR i IS NULL
HAVING x > 1;
--#
-- source: t/having_myisam.test:43
SELECT BIT_AND(i) AS x
FROM ot
WHERE f(2) < 2
HAVING x < 2;
--#
-- source: t/having_myisam.test:53
CREATE TABLE t1 (
  col_int_key INT,
  pk INT NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
) ENGINE=MyISAM;
--#
-- source: t/having_myisam.test:60
INSERT INTO t1 VALUES (6, 1);
--#
-- source: t/having_myisam.test:67
INSERT INTO t2 VALUES (5), (6), (7), (8);
--#
-- source: t/having_myisam.test:70
SELECT col_int_key
FROM t1 AS alias1
HAVING (2, 7) NOT IN
 (SELECT pk, SUM(pk)
  FROM t1
  WHERE pk <> (SELECT t2_alias1 .pk
               FROM t2 AS t2_alias1 JOIN t2 AS t2_alias2
              )
  GROUP BY pk
 );
--#
-- source: t/heap.test:12
create table t1 (a int not null,b int not null, primary key (a)) engine=heap comment="testing heaps" avg_row_length=100 min_rows=1 max_rows=100;
--#
-- source: t/heap.test:13
insert into t1 values(1,1),(2,2),(3,3),(4,4);
--#
-- source: t/heap.test:14
delete from t1 where a=1 or a=0;
--#
-- source: t/heap.test:19
select * from t1 where a=4;
--#
-- source: t/heap.test:20
update t1 set b=5 where a=4;
--#
-- source: t/heap.test:21
update t1 set b=b+1 where a>=3;
--#
-- source: t/heap.test:22
replace t1 values (3,3);
--#
-- source: t/heap.test:27
create table t1 (a int not null,b int not null, primary key (a)) engine=memory comment="testing heaps";
--#
-- source: t/heap.test:29
delete from t1 where a > 0;
--#
-- source: t/heap.test:33
create table t1 (a int not null,b int not null, primary key (a)) engine=heap comment="testing heaps";
--#
-- source: t/heap.test:40
create table t1 (a int not null) engine=heap;
--#
-- source: t/heap.test:41
insert into t1 values (869751),(736494),(226312),(802616),(728912);
--#
-- source: t/heap.test:42
select * from t1 where a > 736494;
--#
-- source: t/heap.test:45
select * from t1 where a = 736494;
--#
-- source: t/heap.test:47
select * from t1 where a=869751 or a=736494;
--#
-- source: t/heap.test:49
select * from t1 where a in (869751,736494,226312,802616);
--#
-- source: t/heap.test:52
explain select * from t1 where a in (869751,736494,226312,802616);
--#
-- source: t/heap.test:55
create table t1 (x int not null, y int not null, key x (x), unique y (y))
engine=heap;
--#
-- source: t/heap.test:57
insert into t1 values (1,1),(2,2),(1,3),(2,4),(2,5),(2,6);
--#
-- source: t/heap.test:59
select * from t1 where x=1;
--#
-- source: t/heap.test:61
select * from t1,t1 as t2 where t1.x=t2.y;
--#
-- source: t/heap.test:62
explain select * from t1,t1 as t2 where t1.x=t2.y;
--#
-- source: t/heap.test:65
create table t1 (a int) engine=heap;
--#
-- source: t/heap.test:67
select max(a) from t1;
--#
-- source: t/heap.test:70
CREATE TABLE t1 ( a int not null default 0, b int not null default 0,  key(a),  key(b)  ) ENGINE=HEAP;
--#
-- source: t/heap.test:71
insert into t1 values(1,1),(1,2),(2,3),(1,3),(1,4),(1,5),(1,6);
--#
-- source: t/heap.test:73
select * from t1 where a=1;
--#
-- source: t/heap.test:79
create table t1 (id int unsigned not null, primary key (id)) engine=HEAP;
--#
-- source: t/heap.test:81
select max(id) from t1;
--#
-- source: t/heap.test:84
replace into t1 values(1);
--#
-- source: t/heap.test:87
create table t1 (n int) engine=heap;
--#
-- source: t/heap.test:95
CREATE table t1(f1 int not null,f2 char(20) not 
null,index(f2)) engine=heap;
--#
-- source: t/heap.test:97
INSERT into t1 set f1=12,f2="bill";
--#
-- source: t/heap.test:98
INSERT into t1 set f1=13,f2="bill";
--#
-- source: t/heap.test:99
INSERT into t1 set f1=14,f2="bill";
--#
-- source: t/heap.test:100
INSERT into t1 set f1=15,f2="bill";
--#
-- source: t/heap.test:101
INSERT into t1 set f1=16,f2="ted";
--#
-- source: t/heap.test:102
INSERT into t1 set f1=12,f2="ted";
--#
-- source: t/heap.test:106
delete from t1 where f2="bill";
--#
-- source: t/heap.test:114
create table t1 (btn char(10) not null, key(btn)) charset utf8mb4 engine=heap;
--#
-- source: t/heap.test:115
insert into t1 values ("hello"),("hello"),("hello"),("hello"),("hello"),("a"),("b"),("c"),("d"),("e"),("f"),("g"),("h"),("i");
--#
-- source: t/heap.test:116
explain select * from t1 where btn like "q%";
--#
-- source: t/heap.test:117
select * from t1 where btn like "q%";
--#
-- source: t/heap.test:119
update t1 set new_col=left(btn,1);
--#
-- source: t/heap.test:120
explain select * from t1 where btn="a";
--#
-- source: t/heap.test:121
explain select * from t1 where btn="a" and new_col="a";
--#
-- source: t/heap.test:128
CREATE TABLE t1 (
  a int default NULL,
  b int default NULL,
  KEY a (a),
  UNIQUE b (b)
) engine=heap;
--#
-- source: t/heap.test:134
INSERT INTO t1 VALUES (NULL,99),(99,NULL),(1,1),(2,2),(1,3);
--#
-- source: t/heap.test:135
SELECT * FROM t1 WHERE a=NULL;
--#
-- source: t/heap.test:136
explain SELECT * FROM t1 WHERE a IS NULL;
--#
-- source: t/heap.test:137
SELECT * FROM t1 WHERE a<=>NULL;
--#
-- source: t/heap.test:138
SELECT * FROM t1 WHERE b=NULL;
--#
-- source: t/heap.test:139
explain SELECT * FROM t1 WHERE b IS NULL;
--#
-- source: t/heap.test:140
SELECT * FROM t1 WHERE b<=>NULL;
--#
-- source: t/heap.test:146
CREATE TABLE t1 (
  a int default NULL,
  key a (a)
) ENGINE=HEAP;
--#
-- source: t/heap.test:150
INSERT INTO t1 VALUES (10), (10), (10);
--#
-- source: t/heap.test:151
EXPLAIN SELECT * FROM t1 WHERE a=10;
--#
-- source: t/heap.test:152
SELECT * FROM t1 WHERE a=10;
--#
-- source: t/heap.test:159
CREATE TABLE t1 (a int not null, primary key(a)) engine=heap;
--#
-- source: t/heap.test:160
INSERT into t1 values (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),(11);
--#
-- source: t/heap.test:161
DELETE from t1 where a < 100;
--#
-- source: t/heap.test:168
CREATE TABLE `job_titles` (
  `job_title_id` int(6) unsigned NOT NULL default '0',
  `job_title` char(18) NOT NULL default '',
  PRIMARY KEY  (`job_title_id`),
  UNIQUE KEY `job_title_id` (`job_title_id`,`job_title`)
) ENGINE=HEAP;
--#
-- source: t/heap.test:175
SELECT MAX(job_title_id) FROM job_titles;
--#
-- source: t/heap.test:177
DROP TABLE job_titles;
--#
-- source: t/heap.test:184
CREATE TABLE t1 (a INT NOT NULL, B INT, KEY(B)) ENGINE=HEAP;
--#
-- source: t/heap.test:185
INSERT INTO t1 VALUES(1,1), (1,NULL);
--#
-- source: t/heap.test:186
SELECT * FROM t1 WHERE B is not null;
--#
-- source: t/heap.test:193
CREATE TABLE t1 (pseudo char(35) PRIMARY KEY, date int(10) unsigned NOT NULL) ENGINE=HEAP;
--#
-- source: t/heap.test:194
INSERT INTO t1 VALUES ('massecot',1101106491),('altec',1101106492),('stitch+',1101106304),('Seb Corgan',1101106305),('beerfilou',1101106263),('flaker',1101106529),('joce8',5),('M4vrick',1101106418),('gabay008',1101106525),('Vamp irX',1101106291),('ZoomZip',1101106546),('rip666',1101106502),('CBP ',1101106397),('guezpard',1101106496);
--#
-- source: t/heap.test:195
DELETE FROM t1 WHERE date<1101106546;
--#
-- source: t/heap.test:203
create table t1(a char(2)) engine=memory;
--#
-- source: t/heap.test:204
insert into t1 values (NULL), (NULL);
--#
-- source: t/heap.test:206
insert into t1 values ('2'), ('3');
--#
-- source: t/heap.test:222
create table t1 (v varchar(10), c char(10), t varchar(50)) charset utf8mb4;
--#
-- source: t/heap.test:223
insert into t1 values('+ ', '+ ', '+ ');
--#
-- source: t/heap.test:225
insert into t1 values (concat('+',@a),concat('+',@a),concat('+',@a));
--#
-- source: t/heap.test:226
select concat('*',v,'*',c,'*',t,'*') from t1;
--#
-- source: t/heap.test:232
create table t3 charset utf8mb4 select * from t1;
--#
-- source: t/heap.test:248
create table t1 (v varchar(10), c char(10), t varchar(50), key(v), key(c), key(t(10))) charset latin1;
--#
-- source: t/heap.test:266
insert into t1 values(concat('a','!'),concat('a','!'),concat('a','!'));
--#
-- source: t/heap.test:267
select count(*) from t1 where v='a';
--#
-- source: t/heap.test:268
select count(*) from t1 where c='a';
--#
-- source: t/heap.test:269
select count(*) from t1 where t='a';
--#
-- source: t/heap.test:270
select count(*) from t1 where v='a  ';
--#
-- source: t/heap.test:271
select count(*) from t1 where c='a  ';
--#
-- source: t/heap.test:272
select count(*) from t1 where t='a  ';
--#
-- source: t/heap.test:273
select count(*) from t1 where v between 'a' and 'a ';
--#
-- source: t/heap.test:274
select count(*) from t1 where v between 'a' and 'a ' and v between 'a  ' and 'b\n';
--#
-- source: t/heap.test:275
select count(*) from t1 where v like 'a%';
--#
-- source: t/heap.test:276
select count(*) from t1 where c like 'a%';
--#
-- source: t/heap.test:277
select count(*) from t1 where t like 'a%';
--#
-- source: t/heap.test:278
select count(*) from t1 where v like 'a %';
--#
-- source: t/heap.test:279
explain select count(*) from t1 where v='a  ';
--#
-- source: t/heap.test:280
explain select count(*) from t1 where c='a  ';
--#
-- source: t/heap.test:281
explain select count(*) from t1 where t='a  ';
--#
-- source: t/heap.test:282
explain select count(*) from t1 where v like 'a%';
--#
-- source: t/heap.test:283
explain select count(*) from t1 where v between 'a' and 'a ';
--#
-- source: t/heap.test:284
explain select count(*) from t1 where v between 'a' and 'a ' and v between 'a  ' and 'b\n';
--#
-- source: t/heap.test:288
select concat('*',v,'*',c,'*',t,'*') as qq from t1 where v='a' order by length(concat('*',v,'*',c,'*',t,'*'));
--#
-- source: t/heap.test:289
explain select * from t1 where v='a';
--#
-- source: t/heap.test:293
select v,count(*) from t1 group by v order by v limit 9;
--#
-- source: t/heap.test:294
select v,count(t) from t1 group by v order by v limit 10;
--#
-- source: t/heap.test:295
select v,count(c) from t1 group by v order by v limit 10;
--#
-- source: t/heap.test:296
select sql_big_result trim(v),count(t) from t1 group by v order by v limit 10;
--#
-- source: t/heap.test:297
select sql_big_result trim(v),count(c) from t1 group by v order by v limit 10;
--#
-- source: t/heap.test:298
select c,count(*) from t1 group by c order by c limit 10;
--#
-- source: t/heap.test:299
select c,count(t) from t1 group by c order by c limit 10;
--#
-- source: t/heap.test:300
select sql_big_result c,count(t) from t1 group by c order by c limit 10;
--#
-- source: t/heap.test:301
select t,count(*) from t1 group by t order by t limit 10;
--#
-- source: t/heap.test:302
select t,count(t) from t1 group by t order by t limit 10;
--#
-- source: t/heap.test:303
select sql_big_result trim(t),count(t) from t1 group by t order by t limit 10;
--#
-- source: t/heap.test:310
create table t1 (a char(10), unique (a)) charset latin1;
--#
-- source: t/heap.test:317
insert into t1 values ('a '),('a  '),('a   '),('a         ');
--#
-- source: t/heap.test:324
update t1 set a='a      ' where a like 'a ';
--#
-- source: t/heap.test:332
create table t1 (v varchar(10), c char(10), t varchar(50), key using btree (v), key using btree (c), key using btree (t(10))) charset latin1;
--#
-- source: t/heap.test:350
insert into t1 values(concat('a',char(1)),concat('a',char(1)),concat('a',char(1)));
--#
-- source: t/heap.test:408
create table t1 (v varchar(10), c char(10), t varchar(50), key(v(5)), key(c(5)), key(t(5))) charset utf8mb4;
--#
-- source: t/heap.test:412
create table t1 (v varchar(65530), key(v(10))) charset latin1;
--#
-- source: t/heap.test:414
insert into t1 values(repeat('a',65530));
--#
-- source: t/heap.test:415
select length(v) from t1 where v=repeat('a',65530);
--#
-- source: t/heap.test:427
create table t1 (a bigint unsigned auto_increment primary key, b int,
  key (b, a)) engine=heap;
--#
-- source: t/heap.test:429
insert t1 (b) values (1),(1),(1),(1),(1),(1),(1),(1);
--#
-- source: t/heap.test:433
create table t1 (a int not null, b int not null auto_increment,
  primary key(a, b), key(b)) engine=heap;
--#
-- source: t/heap.test:435
insert t1 (a) values (1),(1),(1),(1),(1),(1),(1),(1);
--#
-- source: t/heap.test:440
create table t1 (a int not null, b int not null auto_increment,
  primary key(a, b)) engine=heap;
--#
-- source: t/heap.test:446
create table t1 (c char(255), primary key(c(90)));
--#
-- source: t/heap.test:447
insert into t1 values ("abcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz");
--#
-- source: t/heap.test:455
CREATE TABLE t1 (a int, key(a)) engine=heap;
--#
-- source: t/heap.test:460
select * from t1 where a = 0;
--#
-- source: t/heap.test:468
create table t1 (c char(10)) charset utf8mb4 engine=memory;
--#
-- source: t/heap.test:469
create table t2 (c varchar(10)) charset utf8mb4 engine=memory;
--#
-- source: t/heap.test:479
CREATE TABLE t1(a VARCHAR(1), b VARCHAR(2), c VARCHAR(256),
                KEY(a), KEY(b), KEY(c)) ENGINE=MEMORY;
--#
-- source: t/heap.test:481
INSERT INTO t1 VALUES('a','aa',REPEAT('a', 256)),('a','aa',REPEAT('a',256));
--#
-- source: t/heap.test:482
SELECT COUNT(*) FROM t1 WHERE a='a';
--#
-- source: t/heap.test:483
SELECT COUNT(*) FROM t1 WHERE b='aa';
--#
-- source: t/heap.test:484
SELECT COUNT(*) FROM t1 WHERE c=REPEAT('a',256);
--#
-- source: t/heap.test:492
CREATE TABLE t1(c1 VARCHAR(100), c2 INT) ENGINE=MEMORY;
--#
-- source: t/heap.test:493
INSERT INTO t1 VALUES('', 0);
--#
-- source: t/heap.test:495
SELECT c2 FROM t1;
--#
-- source: t/heap.test:503
CREATE TABLE h1 (f1 VARCHAR(1), f2 INT NOT NULL,
                 UNIQUE KEY h1i (f1,f2) USING BTREE ) ENGINE=HEAP;
--#
-- source: t/heap.test:505
INSERT INTO h1 VALUES(NULL,0),(NULL,1);
--#
-- source: t/heap.test:506
SELECT 'wrong' as 'result' FROM dual WHERE ('h', 0) NOT IN (SELECT * FROM h1);
--#
-- source: t/heap.test:508
CREATE TABLE t1 (  
  pk int NOT NULL,  
  col_int_nokey INT,  
  col_varchar_nokey VARCHAR(1),  
  PRIMARY KEY (pk)  
);
--#
-- source: t/heap.test:515
INSERT INTO t1 VALUES (19,5,'h'),(20,5,'h');
--#
-- source: t/heap.test:517
CREATE TABLE t2 (col_int_nokey INT);
--#
-- source: t/heap.test:521
CREATE VIEW v1 AS
  SELECT col_varchar_nokey, COUNT( col_varchar_nokey )
  FROM t1
  WHERE col_int_nokey <= 141 AND pk <= 4
;
--#
-- source: t/heap.test:527
SELECT col_int_nokey FROM t2
WHERE ('h', 0) NOT IN ( SELECT * FROM v1);
--#
-- source: t/heap.test:530
EXPLAIN SELECT col_int_nokey FROM t2
WHERE ('h', 0) NOT IN ( SELECT * FROM v1);
--#
-- source: t/heap.test:533
DROP TABLE t1,t2,h1;
--#
-- source: t/heap.test:540
CREATE TABLE t1 (
    c1 VARCHAR(10) NOT NULL,
    KEY i1 (c1(3))
) ENGINE=MEMORY DEFAULT CHARSET=latin1;
--#
-- source: t/heap.test:544
INSERT INTO t1 VALUES ('foo1'), ('bar2'), ('baz3');
--#
-- source: t/heap.test:546
SELECT * FROM t1 WHERE c1='bar2';
--#
-- source: t/heap.test:549
SELECT * FROM t1 IGNORE INDEX (i1) WHERE c1='bar2';
--#
-- source: t/heap_auto_increment.test:10
create table t1 (a int not null auto_increment,b int, primary key (a)) engine=heap auto_increment=3;
--#
-- source: t/heap_auto_increment.test:26
create table t1 (
  skey tinyint unsigned NOT NULL auto_increment PRIMARY KEY,
  sval char(20)
) engine=heap;
--#
-- source: t/heap_btree.test:24
insert into t1 values(-2,-2),(-1,-1),(0,0),(1,1),(2,2),(3,3),(4,4);
--#
-- source: t/heap_btree.test:25
delete from t1 where a > -3;
--#
-- source: t/heap_btree.test:29
create table t1 (x int not null, y int not null, key x  using BTREE (x,y), unique y  using BTREE (y))
engine=heap;
--#
-- source: t/heap_btree.test:32
explain select * from t1 where x=1;
--#
-- source: t/heap_btree.test:44
CREATE TABLE t1 ( a int not null default 0, b int not null default 0,  key  using BTREE (a,b),  key  using BTREE (b)  ) ENGINE=HEAP;
--#
-- source: t/heap_btree.test:52
explain select * from t1 where a=1 order by a,b;
--#
-- source: t/heap_btree.test:54
explain select * from t1 where a=1 order by b;
--#
-- source: t/heap_btree.test:55
select * from t1 where b=1;
--#
-- source: t/heap_btree.test:57
explain select * from t1 where b=1;
--#
-- source: t/heap_btree.test:95
create table t1 (btn char(10) not null, key using BTREE (btn)) charset utf8mb4 engine=heap;
--#
-- source: t/heap_btree.test:97
explain select * from t1 where btn like "i%";
--#
-- source: t/heap_btree.test:99
explain select * from t1 where btn like "h%";
--#
-- source: t/heap_btree.test:100
explain select * from t1 where btn like "a%";
--#
-- source: t/heap_btree.test:101
explain select * from t1 where btn like "b%";
--#
-- source: t/heap_btree.test:103
select * from t1 where btn like "ff%";
--#
-- source: t/heap_btree.test:104
select * from t1 where btn like " %";
--#
-- source: t/heap_btree.test:116
CREATE TABLE t1 (
  a int default NULL,
  b int default NULL,
  KEY a using BTREE (a),
  UNIQUE b using BTREE (b)
) engine=heap;
--#
-- source: t/heap_btree.test:134
CREATE TABLE t1 (a int, b int, c int, key using BTREE (a, b, c)) engine=heap;
--#
-- source: t/heap_btree.test:135
INSERT INTO t1 VALUES (1, NULL, NULL), (1, 1, NULL), (1, NULL, 1);
--#
-- source: t/heap_btree.test:136
SELECT * FROM t1 WHERE a=1 and b IS NULL;
--#
-- source: t/heap_btree.test:137
SELECT * FROM t1 WHERE a=1 and c IS NULL;
--#
-- source: t/heap_btree.test:138
SELECT * FROM t1 WHERE a=1 and b IS NULL and c IS NULL;
--#
-- source: t/heap_btree.test:155
create table t1(a int not null, key using btree(a)) engine=heap;
--#
-- source: t/heap_btree.test:156
insert into t1 values (2), (2), (2), (1), (1), (3), (3), (3), (3);
--#
-- source: t/heap_btree.test:157
select a from t1 where a > 2 order by a;
--#
-- source: t/heap_btree.test:158
delete from t1 where a < 4;
--#
-- source: t/heap_btree.test:159
select a from t1 order by a;
--#
-- source: t/heap_btree.test:161
select a from t1 where a > 4 order by a;
--#
-- source: t/heap_btree.test:162
delete from t1 where a > 4;
--#
-- source: t/heap_btree.test:164
select a from t1 where a > 3 order by a;
--#
-- source: t/heap_btree.test:165
delete from t1 where a >= 2;
--#
-- source: t/heap_btree.test:172
CREATE TABLE t1 (
  c1 CHAR(3),
  c2 INTEGER,
  KEY USING BTREE(c1),
  KEY USING BTREE(c2)
) ENGINE= MEMORY;
--#
-- source: t/heap_btree.test:178
INSERT INTO t1 VALUES ('ABC',0), ('A',0), ('B',0), ('C',0);
--#
-- source: t/heap_btree.test:179
UPDATE t1 SET c2= c2 + 1 WHERE c1 = 'A';
--#
-- source: t/heap_btree.test:191
INSERT INTO t1 VALUES('1'), ('2');
--#
-- source: t/heap_btree.test:203
CREATE TABLE t1 (a INT, KEY USING BTREE(a)) ENGINE=MEMORY;
--#
-- source: t/heap_btree.test:204
INSERT INTO t1 VALUES(1),(2),(2);
--#
-- source: t/heap_btree.test:205
DELETE FROM t1 WHERE a=2;
--#
-- source: t/heap_btree.test:214
CREATE TABLE t1(val INT, KEY USING BTREE(val)) ENGINE=memory;
--#
-- source: t/heap_btree.test:215
INSERT INTO t1 VALUES(0);
--#
-- source: t/heap_btree.test:217
SELECT INDEX_LENGTH FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='t1';
--#
-- source: t/heap_btree.test:218
UPDATE t1 SET val=1;
--#
-- source: t/heap_btree.test:228
INSERT INTO t1 VALUES(NULL),(NULL);
--#
-- source: t/heap_btree.test:234
create table t1(a varchar(255), b varchar(255), 
                key using btree (a,b)) engine=memory;
--#
-- source: t/heap_btree.test:236
insert into t1 values (1, 1), (3, 3), (2, 2), (NULL, 1), (NULL, NULL), (0, 0);
--#
-- source: t/heap_btree.test:245
CREATE TABLE t1(a INT, KEY USING BTREE (a)) ENGINE=MEMORY;
--#
-- source: t/heap_btree.test:246
INSERT INTO t1 VALUES(1),(1);
--#
-- source: t/heap_btree.test:247
DELETE a1 FROM t1 AS a1, t1 AS a2 WHERE a1.a=a2.a;
--#
-- source: t/heap_btree.test:253
CREATE TABLE t1(
  id INT AUTO_INCREMENT PRIMARY KEY,
  c1 INT NOT NULL,
  c2 INT NOT NULL,
  UNIQUE KEY USING BTREE (c2,c1)) ENGINE = MEMORY;
--#
-- source: t/heap_btree.test:261
EXPLAIN SELECT c2, COUNT(c1) FROM t1 GROUP BY c2;
--#
-- source: t/heap_btree.test:262
SELECT c2, COUNT(c1) FROM t1 GROUP BY c2;
--#
-- source: t/heap_hash.test:30
create table t1 (x int not null, y int not null, key x  using HASH (x), unique y  using HASH (y))
engine=heap;
--#
-- source: t/heap_hash.test:45
CREATE TABLE t1 ( a int not null default 0, b int not null default 0,  key  using HASH (a),  key  using HASH (b)  ) ENGINE=HEAP;
--#
-- source: t/heap_hash.test:89
create table t1 (btn char(10) not null, key using HASH (btn)) charset utf8mb4 engine=heap;
--#
-- source: t/heap_hash.test:103
CREATE TABLE t1 (
  a int default NULL,
  b int default NULL,
  KEY a using HASH (a),
  UNIQUE b using HASH (b)
) engine=heap;
--#
-- source: t/heap_hash.test:135
create table t1
(
  a char(8) not null,
  b char(20) not null,
  c int not null,
  key (a)
) charset utf8mb4 engine=heap;
--#
-- source: t/heap_hash.test:143
insert into t1 values ('aaaa', 'prefill-hash=5',0);
--#
-- source: t/heap_hash.test:144
insert into t1 values ('aaab', 'prefill-hash=0',0);
--#
-- source: t/heap_hash.test:145
insert into t1 values ('aaac', 'prefill-hash=7',0);
--#
-- source: t/heap_hash.test:146
insert into t1 values ('aaad', 'prefill-hash=2',0);
--#
-- source: t/heap_hash.test:147
insert into t1 values ('aaae', 'prefill-hash=1',0);
--#
-- source: t/heap_hash.test:148
insert into t1 values ('aaaf', 'prefill-hash=4',0);
--#
-- source: t/heap_hash.test:149
insert into t1 values ('aaag', 'prefill-hash=3',0);
--#
-- source: t/heap_hash.test:150
insert into t1 values ('aaah', 'prefill-hash=6',0);
--#
-- source: t/heap_hash.test:152
explain select * from t1 where a='aaaa';
--#
-- source: t/heap_hash.test:153
explain select * from t1 where a='aaab';
--#
-- source: t/heap_hash.test:154
explain select * from t1 where a='aaac';
--#
-- source: t/heap_hash.test:155
explain select * from t1 where a='aaad';
--#
-- source: t/heap_hash.test:173
create table t2 as select * from t1;
--#
-- source: t/heap_hash.test:184
create table t1 (
  id int unsigned not null primary key auto_increment, 
  name varchar(20) not null,
  index heap_idx(name),
  index btree_idx using btree(name)
) charset latin1 engine=heap;
--#
-- source: t/heap_hash.test:191
create table t2 (
  id int unsigned not null primary key auto_increment, 
  name varchar(20) not null,
  index btree_idx using btree(name),
  index heap_idx(name)
) charset latin1 engine=heap;
--#
-- source: t/heap_hash.test:198
insert into t1 (name) values ('Matt'), ('Lilu'), ('Corbin'), ('Carly'), 
  ('Suzy'), ('Hoppy'), ('Burrito'), ('Mimi'), ('Sherry'), ('Ben'), ('Phil'), 
  ('Emily');
--#
-- source: t/heap_hash.test:202
explain select * from t1 where name='matt';
--#
-- source: t/heap_hash.test:203
explain select * from t2 where name='matt';
--#
-- source: t/heap_hash.test:205
explain select * from t1 where name='Lilu';
--#
-- source: t/heap_hash.test:206
explain select * from t2 where name='Lilu';
--#
-- source: t/heap_hash.test:208
explain select * from t1 where name='Phil';
--#
-- source: t/heap_hash.test:209
explain select * from t2 where name='Phil';
--#
-- source: t/heap_hash.test:214
insert into t1 (name) select name from t2;
--#
-- source: t/heap_hash.test:221
select count(*) from t1 where name='Matt';
--#
-- source: t/heap_hash.test:222
explain select * from t1 ignore index (btree_idx) where name='matt';
--#
-- source: t/heap_hash.test:228
create table t3
(
  a varchar(20) not null,
  b varchar(20) not null,
  key (a,b)
) charset latin1 engine=heap;
--#
-- source: t/heap_hash.test:234
insert into t3 select name, name from t1;
--#
-- source: t/heap_hash.test:239
explain select * from t1 ignore key(btree_idx), t3 where t1.name='matt' and t3.a = concat('',t1.name) and t3.b=t1.name;
--#
-- source: t/heap_hash.test:244
create temporary table t1 ( a int, index (a) ) engine=memory;
--#
-- source: t/heap_hash.test:245
insert into t1 values (1),(2),(3),(4),(5);
--#
-- source: t/heap_hash.test:246
select a from t1 where a in (1,3);
--#
-- source: t/heap_hash.test:247
explain select a from t1 where a in (1,3);
--#
-- source: t/heap_hash.test:258
CREATE TABLE t1(col1 VARCHAR(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL, 
                col2 VARCHAR(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL, 
                UNIQUE KEY key1 USING HASH (col1, col2)) ENGINE=MEMORY;
--#
-- source: t/heap_hash.test:261
INSERT INTO t1 VALUES('A', 'A');
--#
-- source: t/heap_hash.test:265
CREATE TABLE t1(col1 VARCHAR(32) CHARACTER SET latin1 COLLATE latin1_bin NOT NULL, 
                col2 VARCHAR(32) CHARACTER SET latin1 COLLATE latin1_bin NOT NULL, 
                UNIQUE KEY key1 USING HASH (col1, col2)) ENGINE=MEMORY;
--#
-- source: t/heap_hash.test:280
CREATE TABLE t1 (col_int_nokey INT,
                 col_int_key INT,
		 INDEX(col_int_key) USING HASH) ENGINE = HEAP;
--#
-- source: t/heap_hash.test:283
INSERT INTO t1 (col_int_nokey, col_int_key) VALUES (3, 0), (4, 0), (3, 1);
--#
-- source: t/heap_hash.test:285
DELETE FROM t1 WHERE col_int_nokey = 5 ORDER BY col_int_key LIMIT 2;
--#
-- source: t/heap_hash.test:294
CREATE TABLE t1
(
   pk INT PRIMARY KEY,
   val INT,
   UNIQUE KEY USING HASH(val)
) ENGINE=MEMORY;
--#
-- source: t/heap_hash.test:301
INSERT INTO t1 VALUES (1, NULL);
--#
-- source: t/heap_hash.test:302
INSERT INTO t1 VALUES (2, NULL);
--#
-- source: t/heap_hash.test:303
INSERT INTO t1 VALUES (3, NULL);
--#
-- source: t/heap_hash.test:304
INSERT INTO t1 VALUES (4, NULL);
--#
-- source: t/heap_hash.test:307
SELECT * FROM t1 WHERE val IS NULL;
--#
-- source: t/heap_hash.test:308
EXPLAIN SELECT * FROM t1 WHERE val IS NULL;
--#
-- source: t/heap_hash.test:316
CREATE TABLE t1(
  id INT AUTO_INCREMENT PRIMARY KEY,
  c1 INT NOT NULL,
  c2 INT NOT NULL,
  UNIQUE KEY USING HASH (c2,c1)) ENGINE = MEMORY;
--#
-- source: t/heap_hash.test:334
CREATE TABLE t1 (
  f1 int NOT NULL,
  f2 int NOT NULL,
  f3 date NOT NULL,
  KEY k1 (f2,f3) USING HASH
) ENGINE=MEMORY;
--#
-- source: t/heap_hash.test:341
INSERT INTO t1 VALUES
(1, 15409, '2019-02-25'), (2, 15911, '2019-02-25'), (3, 15929, '2019-02-25'), (4, 15936, '2019-02-25'),
(5, 16004, '2019-02-25'), (6, 16005, '2019-02-25'), (7, 16007, '2019-02-25'),(8, 16029, '2019-02-25'),
(9, 16031, '2019-02-25'), (10, 16052, '2019-02-25'), (11, 16054, '2019-02-25'), (12, 16040, '2019-02-25'),
(13, 12485, '2019-02-25'), (14, 15892, '2019-02-25'), (15, 16035, '2019-02-25'), (16, 16060, '2019-02-25'),
(17, 16066, '2019-02-25'), (18, 16093, '2019-02-25'), (19, 16057, '2019-02-25'), (20, 16027, '2019-02-25'),
(21, 15988, '2019-02-25');
--#
-- source: t/help.test:17
insert into mysql.help_category(help_category_id,name)values(10001,'impossible_category_1');
--#
-- source: t/help.test:18
select @category1_id:= 10001;
--#
-- source: t/help.test:19
insert into mysql.help_category(help_category_id,name)values(10002,'impossible_category_2');
--#
-- source: t/help.test:20
select @category2_id:= 10002;
--#
-- source: t/help.test:21
insert into mysql.help_category(help_category_id,name,parent_category_id)values(10003,'impossible_category_3',@category2_id);
--#
-- source: t/help.test:22
select @category3_id:= 10003;
--#
-- source: t/help.test:24
insert into mysql.help_topic(help_topic_id,name,help_category_id,description,example)values(10101,'impossible_function_1',@category1_id,'description of \n impossible_function1\n','example of \n impossible_function1');
--#
-- source: t/help.test:25
select @topic1_id:= 10101;
--#
-- source: t/help.test:26
insert into mysql.help_topic(help_topic_id,name,help_category_id,description,example)values(10102,'impossible_function_2',@category1_id,'description of \n impossible_function2\n','example of \n impossible_function2');
--#
-- source: t/help.test:27
select @topic2_id:= 10102;
--#
-- source: t/help.test:28
insert into mysql.help_topic(help_topic_id,name,help_category_id,description,example)values(10103,'impossible_function_3',@category2_id,'description of \n impossible_function3\n','example of \n impossible_function3');
--#
-- source: t/help.test:29
select @topic3_id:= 10103;
--#
-- source: t/help.test:30
insert into mysql.help_topic(help_topic_id,name,help_category_id,description,example)values(10104,'impossible_function_4',@category2_id,'description of \n impossible_function4\n','example of \n impossible_function4');
--#
-- source: t/help.test:31
select @topic4_id:= 10104;
--#
-- source: t/help.test:32
insert into mysql.help_topic(help_topic_id,name,help_category_id,description,example)values(10105,'impossible_function_7',@category3_id,'description of \n impossible_function5\n','example of \n impossible_function7');
--#
-- source: t/help.test:33
select @topic5_id:= 10105;
--#
-- source: t/help.test:35
insert into mysql.help_keyword(help_keyword_id,name)values(10201,'impossible_function_1');
--#
-- source: t/help.test:36
select @keyword1_id:= 10201;
--#
-- source: t/help.test:37
insert into mysql.help_keyword(help_keyword_id,name)values(10202,'impossible_function_5');
--#
-- source: t/help.test:38
select @keyword2_id:= 10202;
--#
-- source: t/help.test:39
insert into mysql.help_keyword(help_keyword_id,name)values(10203,'impossible_function_6');
--#
-- source: t/help.test:40
select @keyword3_id:= 10203;
--#
-- source: t/help.test:42
insert into mysql.help_relation(help_keyword_id,help_topic_id)values(@keyword1_id,@topic2_id);
--#
-- source: t/help.test:43
insert into mysql.help_relation(help_keyword_id,help_topic_id)values(@keyword2_id,@topic1_id);
--#
-- source: t/help.test:44
insert into mysql.help_relation(help_keyword_id,help_topic_id)values(@keyword3_id,@topic3_id);
--#
-- source: t/help.test:45
insert into mysql.help_relation(help_keyword_id,help_topic_id)values(@keyword3_id,@topic4_id);
--#
-- source: t/help.test:67
delete from mysql.help_topic where help_topic_id=@topic1_id;
--#
-- source: t/help.test:68
delete from mysql.help_topic where help_topic_id=@topic2_id;
--#
-- source: t/help.test:69
delete from mysql.help_topic where help_topic_id=@topic3_id;
--#
-- source: t/help.test:70
delete from mysql.help_topic where help_topic_id=@topic4_id;
--#
-- source: t/help.test:71
delete from mysql.help_topic where help_topic_id=@topic5_id;
--#
-- source: t/help.test:73
delete from mysql.help_category where help_category_id=@category3_id;
--#
-- source: t/help.test:74
delete from mysql.help_category where help_category_id=@category2_id;
--#
-- source: t/help.test:75
delete from mysql.help_category where help_category_id=@category1_id;
--#
-- source: t/help.test:77
delete from mysql.help_keyword where help_keyword_id=@keyword1_id;
--#
-- source: t/help.test:78
delete from mysql.help_keyword where help_keyword_id=@keyword2_id;
--#
-- source: t/help.test:79
delete from mysql.help_keyword where help_keyword_id=@keyword3_id;
--#
-- source: t/help.test:81
delete from mysql.help_relation where help_keyword_id=@keyword1_id and help_topic_id=@topic2_id;
--#
-- source: t/help.test:82
delete from mysql.help_relation where help_keyword_id=@keyword2_id and help_topic_id=@topic1_id;
--#
-- source: t/help.test:83
delete from mysql.help_relation where help_keyword_id=@keyword3_id and help_topic_id=@topic3_id;
--#
-- source: t/help.test:84
delete from mysql.help_relation where help_keyword_id=@keyword3_id and help_topic_id=@topic4_id;
--#
-- source: t/help_verbose.test:105
SELECT PLUGIN_NAME, PLUGIN_STATUS, LOAD_OPTION FROM INFORMATION_SCHEMA.PLUGINS
  WHERE PLUGIN_NAME IN ('ARCHIVE', 'BLACKHOLE', 'FEDERATED')
  ORDER BY PLUGIN_NAME;
--#
-- source: t/histogram_auto_update.test:7
CREATE TABLE t1 (x INT);
--#
-- source: t/histogram_auto_update.test:11
SELECT histogram->'$."auto-update"' AS should_be_false FROM INFORMATION_SCHEMA.COLUMN_STATISTICS;
--#
-- source: t/histogram_auto_update.test:19
SELECT histogram->'$."auto-update"' AS should_be_true FROM INFORMATION_SCHEMA.COLUMN_STATISTICS;
--#
-- source: t/histogram_auto_update.test:28
CREATE TABLE t1 (c1 INT, c2 INT, c3 INT, c4 INT) STATS_AUTO_RECALC=0;
--#
-- source: t/histogram_auto_update.test:33
SELECT COLUMN_NAME, histogram->'$."buckets"' FROM INFORMATION_SCHEMA.COLUMN_STATISTICS ORDER BY COLUMN_NAME;
--#
-- source: t/histogram_auto_update.test:35
INSERT INTO t1 VALUES (1, 1, 1, 1);
--#
-- source: t/histogram_auto_update.test:43
CREATE TABLE t1 (x INT) STATS_AUTO_RECALC=0;
--#
-- source: t/histogram_auto_update.test:47
SELECT histogram->'$."histogram-type"' AS should_be_singleton FROM INFORMATION_SCHEMA.COLUMN_STATISTICS;
--#
-- source: t/histogram_auto_update.test:48
SELECT histogram->'$."number-of-buckets-specified"' AS should_be_3 FROM INFORMATION_SCHEMA.COLUMN_STATISTICS;
--#
-- source: t/histogram_auto_update.test:52
INSERT INTO t1 VALUES (3), (4), (5);
--#
-- source: t/histogram_auto_update.test:54
SELECT histogram->'$."histogram-type"' AS should_be_equiheight FROM INFORMATION_SCHEMA.COLUMN_STATISTICS;
--#
-- source: t/histogram_auto_update.test:75
SELECT get_filter_percentage(@v) AS should_be_33;
--#
-- source: t/histogram_auto_update.test:84
SELECT get_filter_percentage(@v) AS should_be_100;
--#
-- source: t/histogram_auto_update.test:92
INSERT INTO t1 VALUES (1), (1), (1), (1), (1);
--#
-- source: t/histogram_auto_update.test:110
INSERT INTO t1 VALUES (2), (2), (2), (2), (2);
--#
-- source: t/histogram_auto_update.test:118
SELECT get_filter_percentage(@v) AS should_be_50;
--#
-- source: t/histogram_auto_update.test:129
SELECT histogram->'$."buckets"' AS should_be_empty FROM INFORMATION_SCHEMA.COLUMN_STATISTICS ORDER BY COLUMN_NAME;
--#
-- source: t/histogram_auto_update.test:142
SELECT histogram->'$."buckets"' AS should_be_nonempty FROM INFORMATION_SCHEMA.COLUMN_STATISTICS ORDER BY COLUMN_NAME;
--#
-- source: t/histogram_auto_update.test:150
CREATE TABLE t2 (x INT) STATS_AUTO_RECALC=0;
--#
-- source: t/histogram_auto_update.test:156
SELECT TABLE_NAME, histogram->'$."buckets"' AS should_be_nonempty FROM INFORMATION_SCHEMA.COLUMN_STATISTICS ORDER BY COLUMN_NAME;
--#
-- source: t/histogram_background_error.test:45
INSERT INTO t1 VALUES (4), (5), (6);
--#
-- source: t/histogram_background_error_throttling.test:21
CREATE TABLE t2 (x INT);
--#
-- source: t/histogram_background_error_throttling.test:41
SELECT COUNT(*) AS should_be_one FROM performance_schema.error_log WHERE ERROR_CODE = 'MY-015116';
--#
-- source: t/histogram_equi_height.test:4
CREATE TABLE tbl_int (col1 INT);
--#
-- source: t/histogram_equi_height.test:5
INSERT INTO tbl_int VALUES (1), (2), (3), (4), (5), (6), (7), (8), (NULL), (NULL);
--#
-- source: t/histogram_equi_height.test:10
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 0;
--#
-- source: t/histogram_equi_height.test:11
EXPLAIN SELECT * FROM tbl_int WHERE 0 < col1;
--#
-- source: t/histogram_equi_height.test:14
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 8;
--#
-- source: t/histogram_equi_height.test:15
EXPLAIN SELECT * FROM tbl_int WHERE 8 < col1;
--#
-- source: t/histogram_equi_height.test:18
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 10;
--#
-- source: t/histogram_equi_height.test:19
EXPLAIN SELECT * FROM tbl_int WHERE 10 > col1;
--#
-- source: t/histogram_equi_height.test:22
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 6;
--#
-- source: t/histogram_equi_height.test:23
EXPLAIN SELECT * FROM tbl_int WHERE 6 <= col1;
--#
-- source: t/histogram_equi_height.test:26
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= -100;
--#
-- source: t/histogram_equi_height.test:27
EXPLAIN SELECT * FROM tbl_int WHERE -100 <= col1;
--#
-- source: t/histogram_equi_height.test:30
EXPLAIN SELECT * FROM tbl_int WHERE col1 != 8;
--#
-- source: t/histogram_equi_height.test:31
EXPLAIN SELECT * FROM tbl_int WHERE 8 != col1;
--#
-- source: t/histogram_equi_height.test:32
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 8;
--#
-- source: t/histogram_equi_height.test:33
EXPLAIN SELECT * FROM tbl_int WHERE 8 <> col1;
--#
-- source: t/histogram_equi_height.test:37
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 100;
--#
-- source: t/histogram_equi_height.test:38
EXPLAIN SELECT * FROM tbl_int WHERE 100 = col1;
--#
-- source: t/histogram_equi_height.test:41
EXPLAIN SELECT * FROM tbl_int WHERE col1 IS NULL;
--#
-- source: t/histogram_equi_height.test:44
EXPLAIN SELECT * FROM tbl_int WHERE col1 IS NOT NULL;
--#
-- source: t/histogram_equi_height.test:47
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 1 AND 3;
--#
-- source: t/histogram_equi_height.test:50
EXPLAIN SELECT * FROM tbl_int WHERE col1 NOT BETWEEN 1 AND 3;
--#
-- source: t/histogram_equi_height.test:53
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (1, 3, 4, 5, 6, 7);
--#
-- source: t/histogram_equi_height.test:56
EXPLAIN SELECT * FROM tbl_int WHERE col1 NOT IN (1, 3, 4, 5, 6, 7);
--#
-- source: t/histogram_equi_height.test:58
DROP TABLE tbl_int;
--#
-- source: t/histogram_equi_height.test:63
CREATE TABLE tbl_varchar (col1 VARCHAR(255));
--#
-- source: t/histogram_equi_height.test:72
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 > "b";
--#
-- source: t/histogram_equi_height.test:73
EXPLAIN SELECT * FROM tbl_varchar WHERE "b" < col1;
--#
-- source: t/histogram_equi_height.test:76
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 > "lp";
--#
-- source: t/histogram_equi_height.test:77
EXPLAIN SELECT * FROM tbl_varchar WHERE "lp" < col1;
--#
-- source: t/histogram_equi_height.test:80
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 < "sierra";
--#
-- source: t/histogram_equi_height.test:81
EXPLAIN SELECT * FROM tbl_varchar WHERE "sierra" > col1;
--#
-- source: t/histogram_equi_height.test:84
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 >= "abcd";
--#
-- source: t/histogram_equi_height.test:85
EXPLAIN SELECT * FROM tbl_varchar WHERE "abcd" <= col1;
--#
-- source: t/histogram_equi_height.test:88
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 >= "";
--#
-- source: t/histogram_equi_height.test:89
EXPLAIN SELECT * FROM tbl_varchar WHERE "" <= col1;
--#
-- source: t/histogram_equi_height.test:92
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 != "lorem ipsum";
