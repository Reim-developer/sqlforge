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
-- source: t/grant4.test:98
GRANT UPDATE (s2) ON v6 to mysqltest_u1@localhost;
--#
-- source: t/grant4.test:99
GRANT SHOW VIEW ON v2 to mysqltest_u1@localhost;
--#
-- source: t/grant4.test:100
GRANT SHOW VIEW, SELECT ON v3 to mysqltest_u1@localhost;
--#
-- source: t/grant4.test:101
ANALYZE TABLE t6;
--#
-- source: t/grant4.test:107
SELECT * FROM INFORMATION_SCHEMA.STATISTICS WHERE table_name='t5';
--#
-- source: t/grant4.test:113
SHOW INDEX FROM t5;
--#
-- source: t/grant4.test:115
SHOW INDEX FROM t6;
--#
-- source: t/grant4.test:119
CHECK TABLE t6;
--#
-- source: t/grant4.test:122
CHECK TABLE t5;
--#
-- source: t/grant4.test:127
CHECKSUM TABLE t6;
--#
-- source: t/grant4.test:129
CHECKSUM TABLE t_select_priv;
--#
-- source: t/grant4.test:142
drop database mysqltest_db1;
--#
-- source: t/grant4.test:143
drop user mysqltest_u1@localhost;
--#
-- source: t/grant4.test:151
call mtr.add_suppression("The plugin .* used to authenticate user .* is not loaded. Nobody can currently login using this account");
--#
-- source: t/grant4.test:152
call mtr.add_suppression("User entry .* has an empty plugin value. The user will be ignored and no one can login with this user anymore.");
--#
-- source: t/grant4.test:153
call mtr.add_suppression("Some of the user accounts with SUPER privileges were disabled because of empty mysql.user.plugin value.");
--#
-- source: t/grant4.test:154
call mtr.add_suppression("Found an entry in the 'role_edges' table with unknown authorization ID '`r3`@`%`'");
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
-- source: t/grant4.test:161
CREATE ROLE r1,r2,r3;
--#
-- source: t/grant4.test:162
GRANT r3 TO r2;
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
-- source: t/grant4.test:181
CREATE USER testuser@localhost;
--#
-- source: t/grant4.test:183
GRANT abc ON *.* TO testuser@localhost;
--#
-- source: t/grant4.test:184
REVOKE abc ON *.* FROM testuser@localhost;
--#
-- source: t/grant4.test:186
CREATE ROLE testrole;
--#
-- source: t/grant4.test:188
GRANT abc ON *.* TO testrole;
--#
-- source: t/grant4.test:189
REVOKE abc ON *.* FROM testrole;
--#
-- source: t/grant4.test:192
DROP USER testrole;
--#
-- source: t/grant4.test:197
CREATE USER ''@'';
--#
-- source: t/grant4.test:198
GRANT EXECUTE ON PROCEDURE sys.table_exists TO ''@'';
--#
-- source: t/grant4.test:199
GRANT SELECT ON db1.* TO ''@'';
--#
-- source: t/grant4.test:200
SHOW GRANTS FOR ''@'';
--#
-- source: t/grant4.test:201
DROP USER ''@'';
--#
-- source: t/grant4_myisam.test:16
call mtr.add_suppression("Got an error from thread_id=.*ha_myisam.cc:");
--#
-- source: t/grant4_myisam.test:17
call mtr.add_suppression("MySQL thread id .*, query id .* localhost.*mysqltest_u1 Checking table");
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
-- source: t/grant4_myisam.test:30
grant insert, select on mysqltest_db1.t1 to mysqltest_u1@localhost;
--#
-- source: t/grant4_myisam.test:43
check table mysqltest_db1.t1;
--#
-- source: t/grant4_myisam.test:47
repair table mysqltest_db1.t1, mysqltest_db1.t2;
--#
-- source: t/grant4_myisam.test:50
check table mysqltest_db1.t1, mysqltest_db1.t2;
--#
-- source: t/grant4_myisam.test:52
repair table mysqltest_db1.t1;
--#
-- source: t/grant_alter_user.test:12
CREATE USER u1@localhost;
--#
-- source: t/grant_alter_user.test:16
CREATE USER u2@localhost IDENTIFIED BY 'auth_string';
--#
-- source: t/grant_alter_user.test:26
CREATE USER u5@localhost REQUIRE SSL;
--#
-- source: t/grant_alter_user.test:30
CREATE USER u6@localhost IDENTIFIED BY 'auth_string' REQUIRE X509;
--#
-- source: t/grant_alter_user.test:37
ssl_cipher,x509_issuer,x509_subject,password_expired,password_lifetime FROM mysql.user WHERE USER='u7';
--#
-- source: t/grant_alter_user.test:43
CREATE USER u9@localhost REQUIRE SUBJECT 'sub';
--#
-- source: t/grant_alter_user.test:53
CREATE USER u11@localhost WITH MAX_QUERIES_PER_HOUR 2;
--#
-- source: t/grant_alter_user.test:57
CREATE USER u12@localhost IDENTIFIED BY 'auth_string'  WITH MAX_QUERIES_PER_HOUR 2;
--#
-- source: t/grant_alter_user.test:68
password_expired,password_lifetime FROM mysql.user WHERE USER='u14';
--#
-- source: t/grant_alter_user.test:84
max_questions,max_user_connections,password_expired,password_lifetime
       FROM mysql.user WHERE USER BETWEEN 'u18' AND 'u21' ORDER BY User;
--#
-- source: t/grant_alter_user.test:87
drop user u1@localhost, u2@localhost, u3@localhost, u4@localhost, u5@localhost,
          u6@localhost, u7@localhost, u8@localhost, u9@localhost, u10@localhost,
          u11@localhost, u12@localhost, u13@localhost, u14@localhost,
          u15@localhost, u16@localhost, u17@localhost, u18@localhost,
          u19@localhost, u20@localhost, u21@localhost;
--#
-- source: t/grant_alter_user.test:99
plugin,password_expired,
password_lifetime
FROM mysql.user WHERE USER='u1';
--#
-- source: t/grant_alter_user.test:103
ALTER USER u1@localhost;
--#
-- source: t/grant_alter_user.test:113
plugin,password_expired,
password_lifetime FROM mysql.user WHERE USER='u2';
--#
-- source: t/grant_alter_user.test:115
ALTER USER u2@localhost IDENTIFIED BY 'new_auth_string';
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
-- source: t/grant_alter_user.test:159
ALTER USER u6@localhost IDENTIFIED BY 'new_auth_string' REQUIRE SSL;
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
-- source: t/grant_alter_user.test:194
ALTER USER u9@localhost REQUIRE ISSUER "/C=SE/ST=Uppsala/L=Uppsala/O=MySQL AB";
--#
-- source: t/grant_alter_user.test:205
plugin,password_expired,
password_lifetime FROM mysql.user WHERE USER='u10';
--#
-- source: t/grant_alter_user.test:215
ALTER USER u11@localhost WITH MAX_QUERIES_PER_HOUR 6;
--#
-- source: t/grant_alter_user.test:226
plugin,password_expired,
password_lifetime FROM mysql.user WHERE USER='u13';
--#
-- source: t/grant_alter_user.test:228
ALTER USER u13@localhost PASSWORD EXPIRE;
--#
-- source: t/grant_alter_user.test:236
plugin,password_expired,max_user_connections,
password_lifetime FROM mysql.user WHERE USER='u14';
--#
-- source: t/grant_alter_user.test:238
ALTER USER u14@localhost WITH MAX_USER_CONNECTIONS 12 PASSWORD EXPIRE INTERVAL 365 DAY;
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
-- source: t/grant_alter_user.test:271
ALTER USER u18@localhost, u19@localhost,
           u20@localhost, u21@localhost
           REQUIRE SUBJECT '/C=SE/ST=Uppsala/O=MySQL AB'
           WITH MAX_QUERIES_PER_HOUR 2 MAX_USER_CONNECTIONS 2
           PASSWORD EXPIRE NEVER;
--#
-- source: t/grant_alter_user.test:290
CREATE USER u1@localhost PASSWORD EXPIRE NEVER;
--#
-- source: t/grant_alter_user.test:292
SELECT password_lifetime FROM mysql.user where user='u1';
--#
-- source: t/grant_alter_user.test:293
DROP USER u1@localhost;
--#
-- source: t/grant_alter_user.test:295
CREATE USER u1@localhost PASSWORD EXPIRE DEFAULT;
--#
-- source: t/grant_alter_user.test:297
SELECT password_expired,password_lifetime FROM mysql.user where user='u1';
--#
-- source: t/grant_alter_user.test:301
CREATE USER u1@localhost PASSWORD EXPIRE INTERVAL 4 DAY;
--#
-- source: t/grant_alter_user.test:307
CREATE USER u1@localhost PASSWORD EXPIRE;
--#
-- source: t/grant_alter_user.test:309
SELECT password_expired FROM mysql.user where user='u1';
--#
-- source: t/grant_alter_user.test:316
CREATE USER '' PASSWORD EXPIRE;
--#
-- source: t/grant_alter_user.test:318
CREATE USER '' PASSWORD EXPIRE NEVER;
--#
-- source: t/grant_alter_user.test:320
CREATE USER '' PASSWORD EXPIRE INTERVAL 4 DAY;
--#
-- source: t/grant_alter_user.test:324
CREATE USER u1@localhost IDENTIFIED BY 'abc';
--#
-- source: t/grant_alter_user.test:328
ALTER USER u1@localhost PASSWORD EXPIRE;
--#
-- source: t/grant_alter_user.test:350
ALTER USER user() IDENTIFIED BY 'abc';
--#
-- source: t/grant_alter_user.test:364
ALTER USER u1@localhost IDENTIFIED BY 'def';
--#
-- source: t/grant_alter_user.test:375
CREATE USER u1@localhost, u2@localhost IDENTIFIED BY 'abc';
--#
-- source: t/grant_alter_user.test:376
GRANT ALL ON *.* TO u2@localhost;
--#
-- source: t/grant_alter_user.test:380
ALTER USER USER() IDENTIFIED WITH 'sha256_password';
--#
-- source: t/grant_alter_user.test:382
ALTER USER USER() IDENTIFIED BY 'def', u2@localhost PASSWORD EXPIRE;
--#
-- source: t/grant_alter_user.test:386
ALTER USER ;
--#
-- source: t/grant_alter_user.test:390
DROP USER u1@localhost, u2@localhost;
--#
-- source: t/grant_alter_user.test:400
SHOW CREATE USER u1@localhost;
--#
-- source: t/grant_alter_user.test:401
ALTER USER u1@localhost IDENTIFIED BY 'auth_string';
--#
-- source: t/grant_alter_user.test:407
SHOW CREATE USER u2@localhost;
--#
-- source: t/grant_alter_user.test:413
SHOW CREATE USER u3@localhost;
--#
-- source: t/grant_alter_user.test:414
ALTER USER u3@localhost PASSWORD EXPIRE NEVER;
--#
-- source: t/grant_alter_user.test:419
SHOW CREATE USER u4@localhost;
--#
-- source: t/grant_alter_user.test:420
ALTER USER u4@localhost PASSWORD EXPIRE INTERVAL 365 DAY;
--#
-- source: t/grant_alter_user.test:426
SHOW CREATE USER u5@localhost;
--#
-- source: t/grant_alter_user.test:427
ALTER USER u5@localhost REQUIRE CIPHER "ECDHE-RSA-AES128-GCM-SHA256";
--#
-- source: t/grant_alter_user.test:433
SHOW CREATE USER u6@localhost;
--#
-- source: t/grant_alter_user.test:434
ALTER USER u6@localhost REQUIRE CIPHER "ECDHE-RSA-AES128-GCM-SHA256" WITH MAX_QUERIES_PER_HOUR 2;
--#
-- source: t/grant_alter_user.test:440
SHOW CREATE USER u7@localhost;
--#
-- source: t/grant_alter_user.test:441
ALTER USER u7@localhost REQUIRE NONE WITH MAX_USER_CONNECTIONS 12;
--#
-- source: t/grant_alter_user.test:447
SHOW CREATE USER u8@localhost;
--#
-- source: t/grant_alter_user.test:454
SHOW CREATE USER u9@localhost;
--#
-- source: t/grant_alter_user.test:455
ALTER USER u9@localhost;
--#
-- source: t/grant_alter_user.test:464
SHOW CREATE USER u10@localhost;
--#
-- source: t/grant_alter_user.test:465
ALTER USER u10@localhost PASSWORD EXPIRE NEVER;
--#
-- source: t/grant_alter_user.test:471
SHOW CREATE USER u11@localhost;
--#
-- source: t/grant_alter_user.test:472
ALTER USER u11@localhost WITH MAX_QUERIES_PER_HOUR 10;
--#
-- source: t/grant_alter_user.test:478
SHOW CREATE USER u12@localhost;
--#
-- source: t/grant_alter_user.test:479
ALTER USER u12@localhost REQUIRE SUBJECT '/C=SE/ST=Uppsala/O=MySQL AB' WITH MAX_QUERIES_PER_HOUR 10;
--#
-- source: t/grant_alter_user.test:485
SHOW CREATE USER u13@localhost;
--#
-- source: t/grant_alter_user.test:486
ALTER USER u13@localhost REQUIRE SUBJECT '/C=SE/ST=Uppsala/O=MySQL AB' WITH MAX_QUERIES_PER_HOUR 10;
--#
-- source: t/grant_alter_user.test:492
SHOW CREATE USER u14@localhost;
--#
-- source: t/grant_alter_user.test:493
ALTER USER u14@localhost REQUIRE SUBJECT '/C=SE/ST=Uppsala/O=MySQL AB' WITH MAX_QUERIES_PER_HOUR 10
           PASSWORD EXPIRE;
--#
-- source: t/grant_alter_user.test:502
SHOW CREATE USER u15@localhost;
--#
-- source: t/grant_alter_user.test:503
ALTER USER u15@localhost REQUIRE X509 PASSWORD EXPIRE INTERVAL 365 DAY;
--#
-- source: t/grant_alter_user.test:507
CREATE USER u16@localhost IDENTIFIED BY 'auth_string' PASSWORD EXPIRE;
--#
-- source: t/grant_alter_user.test:509
SHOW CREATE USER u16@localhost;
--#
-- source: t/grant_alter_user.test:510
ALTER USER u16@localhost REQUIRE X509 PASSWORD EXPIRE INTERVAL 365 DAY;
--#
-- source: t/grant_alter_user.test:514
CREATE USER u17@localhost WITH MAX_QUERIES_PER_HOUR 200
                               MAX_USER_CONNECTIONS 2 PASSWORD EXPIRE NEVER;
--#
-- source: t/grant_alter_user.test:517
SHOW CREATE USER u17@localhost;
--#
-- source: t/grant_alter_user.test:518
ALTER USER u17@localhost REQUIRE X509 PASSWORD EXPIRE INTERVAL 365 DAY;
--#
-- source: t/grant_alter_user.test:523
SHOW CREATE USER u18@localhost;
--#
-- source: t/grant_alter_user.test:524
ALTER USER u18@localhost PASSWORD EXPIRE NEVER;
--#
-- source: t/grant_alter_user.test:531
SHOW CREATE USER u19@localhost;
--#
-- source: t/grant_alter_user.test:532
ALTER USER u19@localhost WITH MAX_QUERIES_PER_HOUR 200
                         MAX_USER_CONNECTIONS 2 PASSWORD EXPIRE NEVER;
--#
-- source: t/grant_alter_user.test:537
drop user u1@localhost, u2@localhost, u3@localhost, u4@localhost, u5@localhost,
          u6@localhost, u7@localhost, u8@localhost, u9@localhost, u10@localhost,
          u11@localhost, u12@localhost, u13@localhost, u14@localhost,
          u15@localhost, u16@localhost, u17@localhost, u18@localhost,
          u19@localhost;
--#
-- source: t/grant_alter_user.test:550
CREATE USER 20553132_u1@localhost;
--#
-- source: t/grant_alter_user.test:551
CREATE USER 20553132_u2@localhost;
--#
-- source: t/grant_alter_user.test:552
CREATE USER '20553132_u3'@'%';
--#
-- source: t/grant_alter_user.test:553
GRANT ALL ON *.* TO 20553132_u1@localhost;
--#
-- source: t/grant_alter_user.test:554
ALTER USER 20553132_u1@localhost PASSWORD EXPIRE;
--#
-- source: t/grant_alter_user.test:555
ALTER USER '20553132_u3'@'%' PASSWORD EXPIRE;
--#
-- source: t/grant_alter_user.test:559
ALTER USER 20553132_u1@localhost PASSWORD EXPIRE NEVER;
--#
-- source: t/grant_alter_user.test:561
ALTER USER 20553132_u1@localhost PASSWORD EXPIRE DEFAULT;
--#
-- source: t/grant_alter_user.test:563
ALTER USER 20553132_u1@localhost, 20553132_u2@localhost IDENTIFIED BY 'abcd' PASSWORD EXPIRE NEVER;
--#
-- source: t/grant_alter_user.test:567
ALTER USER 20553132_u2@localhost IDENTIFIED BY 'abcd', 20553132_u1@localhost IDENTIFIED BY 'defg' PASSWORD EXPIRE NEVER;
--#
-- source: t/grant_alter_user.test:589
ALTER USER CURRENT_USER() IDENTIFIED BY 'abcd';
--#
-- source: t/grant_alter_user.test:599
ALTER USER '20553132_u3'@'%' IDENTIFIED BY 'abcd';
--#
-- source: t/grant_alter_user.test:605
DROP USER 20553132_u1@localhost;
--#
-- source: t/grant_alter_user.test:606
DROP USER 20553132_u2@localhost;
--#
-- source: t/grant_alter_user.test:607
DROP USER '20553132_u3'@'%';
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
-- source: t/grant_alter_user.test:648
CREATE USER bug20634154@localhost IDENTIFIED BY 'abc';
--#
-- source: t/grant_alter_user.test:653
ALTER USER bug20634154@localhost PASSWORD EXPIRE;
--#
-- source: t/grant_alter_user.test:659
GRANT USAGE ON *.* TO bug20634154@localhost;
--#
-- source: t/grant_alter_user.test:665
ALTER USER bug20634154@localhost;
--#
-- source: t/grant_alter_user.test:671
ALTER USER bug20634154@localhost IDENTIFIED BY 'def';
--#
-- source: t/grant_alter_user.test:676
ALTER USER bug20634154@localhost IDENTIFIED BY 'abc' PASSWORD EXPIRE;
--#
-- source: t/grant_alter_user.test:682
ALTER USER bug20634154@localhost IDENTIFIED BY 'def' PASSWORD EXPIRE INTERVAL 10 DAY;
--#
-- source: t/grant_alter_user.test:689
DROP USER bug20634154@localhost;
--#
-- source: t/grant_alter_user.test:695
CREATE USER bug22205360@localhost;
--#
-- source: t/grant_alter_user.test:733
DROP USER bug22205360@localhost;
--#
-- source: t/grant_alter_user_qa.test:19
call mtr.add_suppression("\\[Warning\\] \\[[^]]*\\] Server shutdown in progress");
--#
-- source: t/grant_alter_user_qa.test:28
CREATE USER user1;
--#
-- source: t/grant_alter_user_qa.test:38
CREATE USER user3@localhost BY 'auth_string' WITH 'sha_256_password';
--#
-- source: t/grant_alter_user_qa.test:40
CREATE USER "user2"@'%';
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
-- source: t/grant_alter_user_qa.test:193
CREATE USER u12@localhost IDENTIFIED BY 'auth_string'
                          WITH MAX_QUERIES_PER_HOUR 2 PASSWORD EXPIRE NEVER;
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
-- source: t/grant_alter_user_qa.test:248
DROP USER tu1@localhost,tu3@localhost,tu4@localhost,tu5@localhost,
          tu6@localhost,user1@'%',user2@'%',user4@localhost,user6@localhost,
          user7@localhost,user8@localhost,user10@localhost,u1@localhost,u2@localhost,
          u3@localhost,u4@localhost,u5@localhost,u6@localhost,u7@localhost,u8@localhost,
          u9@localhost,u10@localhost,u11@localhost,u12@localhost,u13@localhost,
          u14@localhost,u15@localhost,u16@localhost,u17@localhost,u18@localhost,
          u19@localhost,u20@localhost,u21@localhost,u22@localhost,u23@localhost;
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
-- source: t/grant_alter_user_qa.test:290
ALTER USER USER() IDENTIFIED BY 'abc';
--#
-- source: t/grant_alter_user_qa.test:298
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user WHERE USER='u3';
--#
-- source: t/grant_alter_user_qa.test:321
ALTER USER u3@localhost
           REQUIRE SUBJECT '/C=SE/ST=Stockholm/L=Stockholm/O=Oracle/OU=MySQL/CN=Client'
           WITH MAX_QUERIES_PER_HOUR 2 MAX_USER_CONNECTIONS 2
           PASSWORD EXPIRE NEVER;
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
-- source: t/grant_alter_user_qa.test:432
ALTER USER u9@localhost
           REQUIRE ISSUER "/C=SE/ST=Stockholm/L=Stockholm/O=Oracle/OU=MySQL/CN=CA";
--#
-- source: t/grant_alter_user_qa.test:452
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user WHERE USER='u10';
--#
-- source: t/grant_alter_user_qa.test:493
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user WHERE USER='u13';
--#
-- source: t/grant_alter_user_qa.test:506
ALTER USER USER() IDENTIFIED BY 'new_pwd_string';
--#
-- source: t/grant_alter_user_qa.test:519
plugin,password_expired,max_user_connections,
password_last_changed,password_lifetime FROM mysql.user WHERE USER='u14';
--#
-- source: t/grant_alter_user_qa.test:531
plugin,password_expired,max_user_connections,max_questions,
password_last_changed,password_lifetime FROM mysql.user WHERE USER='tu2';
--#
-- source: t/grant_alter_user_qa.test:533
ALTER USER tu2@localhost WITH MAX_USER_CONNECTIONS 12 MAX_QUERIES_PER_HOUR 543
                         PASSWORD EXPIRE INTERVAL 365 DAY;
--#
-- source: t/grant_alter_user_qa.test:589
plugin,password_expired,max_user_connections,
max_questions,password_last_changed,password_lifetime FROM mysql.user
WHERE USER BETWEEN 'u18' AND 'u23' order by 1;
--#
-- source: t/grant_alter_user_qa.test:592
ALTER USER u18@localhost,
           u19@localhost,
           u20@localhost,
           u21@localhost,
           u22@localhost,
           u23@localhost
           REQUIRE SUBJECT '/C=SE/ST=Stockholm/L=Stockholm/O=Oracle/OU=MySQL/CN=Client'
           WITH MAX_QUERIES_PER_HOUR 2 MAX_USER_CONNECTIONS 2
           PASSWORD EXPIRE NEVER;
--#
-- source: t/grant_alter_user_qa.test:607
DROP USER tu1@localhost,tu2@localhost,u1@localhost, u2@localhost, u3@localhost,
          u4@localhost, u5@localhost,u6@localhost, u7@localhost, u8@localhost,
          u9@localhost, u10@localhost,u11@localhost, u12@localhost, u13@localhost,
          u14@localhost,u15@localhost, u16@localhost, u17@localhost, u18@localhost,
          u19@localhost, u20@localhost, u21@localhost,u22@localhost,u23@localhost;
--#
-- source: t/grant_alter_user_qa.test:643
ALTER USER IDENTIFIED BY 'npwd';
--#
-- source: t/grant_alter_user_qa.test:680
ALTER USER u2@localhost IDENTIFIED BY 'auth_string'
                        PASSWORD EXPIRE INTERVAL 45 DAY;
--#
-- source: t/grant_alter_user_qa.test:702
DROP USER u2@localhost;
--#
-- source: t/grant_alter_user_qa.test:715
ALTER USER u3@localhost IDENTIFIED BY 'auth_string';
--#
-- source: t/grant_alter_user_qa.test:726
SHOW CREATE USER user1@localhost;
--#
-- source: t/grant_alter_user_qa.test:731
SHOW CREATE USER user2@localhost;
--#
-- source: t/grant_alter_user_qa.test:735
ALTER USER u5@localhost REQUIRE X509;
--#
-- source: t/grant_alter_user_qa.test:739
CREATE USER u6@localhost IDENTIFIED BY 'auth_string'
                         REQUIRE X509 PASSWORD EXPIRE INTERVAL 5 DAY;
--#
-- source: t/grant_alter_user_qa.test:744
ALTER USER u6@localhost IDENTIFIED BY 'auth_string'
                        REQUIRE X509 PASSWORD EXPIRE INTERVAL 19 DAY;
--#
-- source: t/grant_alter_user_qa.test:750
DROP USER u6@localhost;
--#
-- source: t/grant_alter_user_qa.test:818
DROP USER u15@localhost;
--#
-- source: t/grant_alter_user_qa.test:828
DROP USER user1@localhost,u1@localhost, u2@localhost, u3@localhost, u4@localhost,
          u5@localhost,u6@localhost, u7@localhost, u8@localhost, u9@localhost,
          u10@localhost,u11@localhost, u12@localhost, u13@localhost,
          u14@localhost,u15@localhost;
--#
-- source: t/grant_alter_user_qa.test:842
x509_issuer,x509_subject,max_user_connections,
max_questions,max_updates,max_connections FROM mysql.user
WHERE USER='user1';
--#
-- source: t/grant_alter_user_qa.test:847
GRANT SELECT ON *.* TO user1@localhost;
--#
-- source: t/grant_alter_user_qa.test:848
GRANT SELECT,INSERT,UPDATE ON mysql.* TO user1@localhost;
--#
-- source: t/grant_alter_user_qa.test:851
SHOW GRANTS FOR user1@localhost;
--#
-- source: t/grant_alter_user_qa.test:853
REVOKE INSERT,UPDATE ON mysql.* FROM user1@localhost;
--#
-- source: t/grant_alter_user_qa.test:858
CREATE USER user3@localhost IDENTIFIED BY 'auth_string';
--#
-- source: t/grant_alter_user_qa.test:861
DROP USER user1@localhost,user2@localhost,user3@localhost;
--#
-- source: t/grant_alter_user_qa.test:866
CREATE USER user1@localhost IDENTIFIED BY 'auth_string';
--#
-- source: t/grant_alter_user_qa.test:873
CREATE USER user4@localhost;
--#
-- source: t/grant_alter_user_qa.test:874
ALTER USER user4@localhost PASSWORD EXPIRE;
--#
-- source: t/grant_alter_user_qa.test:881
GRANT SELECT ON *.* TO user3@localhost;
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
-- source: t/grant_alter_user_qa.test:905
GRANT ALL ON *.* TO user4@localhost;
--#
-- source: t/grant_alter_user_qa.test:926
CREATE USER user6@localhost IDENTIFIED BY 'auth_string';
--#
-- source: t/grant_alter_user_qa.test:929
password_expired FROM mysql.user WHERE USER='user6';
--#
-- source: t/grant_alter_user_qa.test:950
DROP USER user1@localhost,user2@localhost,user3@localhost,
          user4@localhost,user5@localhost,user6@localhost;
--#
-- source: t/grant_alter_user_qa.test:969
SHOW GLOBAL VARIABLES LIKE 'log_bin';
--#
-- source: t/grant_alter_user_qa.test:986
CREATE USER u2@localhost IDENTIFIED BY 'meow';
--#
-- source: t/grant_alter_user_qa.test:1002
CREATE USER user13@localhost IDENTIFIED BY 'auth_string' ACCOUNT UNLOCK;
--#
-- source: t/grant_alter_user_qa.test:1003
ALTER USER user13@localhost WITH MAX_QUERIES_PER_HOUR 22
                            MAX_USER_CONNECTIONS 4 ACCOUNT LOCK PASSWORD EXPIRE NEVER;
--#
-- source: t/grant_alter_user_qa.test:1009
ALTER USER user15@localhost PASSWORD EXPIRE DEFAULT ACCOUNT LOCK;
--#
-- source: t/grant_alter_user_qa.test:1012
ALTER USER user16@localhost PASSWORD EXPIRE INTERVAL 10 DAY ACCOUNT LOCK;
--#
-- source: t/grant_alter_user_qa.test:1015
ALTER USER USER() IDENTIFIED BY 'new-auth';
--#
-- source: t/grant_alter_user_qa.test:1027
DROP USER user1@localhost,user8@localhost,user10@localhost,user11@localhost,
          user12@localhost,user13@localhost,user14@localhost,user15@localhost,
          user16@localhost,u10@localhost,u1,u2@localhost;
--#
-- source: t/grant_alter_user_qa.test:1032
TRUNCATE TABLE mysql.general_log;
--#
-- source: t/grant_alter_user_qa.test:1037
SET @old_general_log=         @@global.general_log;
--#
-- source: t/grant_alter_user_qa.test:1038
SET @old_general_log_file=    @@global.general_log_file;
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
-- source: t/grant_alter_user_qa.test:1133
CREATE USER bug20364862_user@localhost IDENTIFIED WITH test_plugin_server AS 'bug20364862_dest';
--#
-- source: t/grant_alter_user_qa.test:1134
CREATE USER bug20364862_dest@localhost IDENTIFIED BY 'dest_password';
--#
-- source: t/grant_alter_user_qa.test:1135
GRANT PROXY ON bug20364862_dest@localhost TO bug20364862_user@localhost;
--#
-- source: t/grant_alter_user_qa.test:1137
GRANT ALL PRIVILEGES ON db1.* TO bug20364862_dest@localhost WITH GRANT OPTION;
--#
-- source: t/grant_alter_user_qa.test:1151
SELECT USER, AUTHENTICATION_STRING FROM mysql.user WHERE user like 'bug20364862_user';
--#
-- source: t/grant_alter_user_qa.test:1154
GRANT UPDATE ON mysql.* TO bug20364862_dest@localhost;
--#
-- source: t/grant_alter_user_qa.test:1169
REVOKE UPDATE ON mysql.* FROM bug20364862_dest@localhost;
--#
-- source: t/grant_alter_user_qa.test:1170
GRANT CREATE USER ON *.* TO bug20364862_dest@localhost;
--#
-- source: t/grant_alter_user_qa.test:1184
DROP USER bug20364862_user@localhost;
--#
-- source: t/grant_alter_user_qa.test:1185
DROP USER bug20364862_dest@localhost;
--#
-- source: t/grant_alter_user_qa.test:1211
CREATE USER user2 IDENTIFIED BY 'pass2';
--#
-- source: t/grant_alter_user_qa.test:1215
SELECT USER(), CURRENT_USER();
--#
-- source: t/grant_alter_user_qa.test:1220
SHOW CREATE USER user2;
--#
-- source: t/grant_alter_user_qa.test:1222
SHOW CREATE USER invalid_user;
--#
-- source: t/grant_alter_user_qa.test:1227
GRANT SELECT ON mysql.* TO user1@localhost;
--#
-- source: t/grant_alter_user_qa.test:1241
GRANT ALL ON *.* TO user1@localhost;
--#
-- source: t/grant_alter_user_qa.test:1242
REVOKE SELECT ON *.* FROM user1@localhost;
--#
-- source: t/grant_alter_user_qa.test:1243
REVOKE CREATE USER ON *.* FROM user1@localhost;
--#
-- source: t/grant_alter_user_qa.test:1244
REVOKE SELECT ON mysql.* FROM user1@localhost;
--#
-- source: t/grant_alter_user_qa.test:1256
REVOKE ALL ON *.* FROM user1@localhost;
--#
-- source: t/grant_alter_user_qa.test:1258
GRANT UPDATE ON mysql.* TO user1@localhost;
--#
-- source: t/grant_alter_user_qa.test:1273
CREATE USER bug20625566_user@localhost IDENTIFIED WITH test_plugin_server
         AS 'bug20625566_dest';
--#
-- source: t/grant_alter_user_qa.test:1275
CREATE USER bug20625566_dest@localhost IDENTIFIED BY 'dest_password';
--#
-- source: t/grant_alter_user_qa.test:1276
GRANT PROXY ON bug20625566_dest@localhost TO bug20625566_user@localhost;
--#
-- source: t/grant_alter_user_qa.test:1280
SHOW CREATE USER bug20625566_user@localhost;
--#
-- source: t/grant_alter_user_qa.test:1282
SHOW CREATE USER bug20625566_dest@localhost;
--#
-- source: t/grant_debug.test:7
CREATE USER user_name_robert_golebiowski1234@oh_my_gosh_this_is_a_long_hostname_look_at_it_it_has_60_char;
--#
-- source: t/grant_debug.test:8
GRANT ALL PRIVILEGES ON *.* TO user_name_robert_golebiowski1234@oh_my_gosh_this_is_a_long_hostname_look_at_it_it_has_60_char WITH GRANT OPTION;
--#
-- source: t/grant_debug.test:10
CREATE USER user_name_robert_golebiowski1234@localhost;
--#
-- source: t/grant_debug.test:11
GRANT ALL PRIVILEGES ON *.* TO user_name_robert_golebiowski1234@localhost WITH GRANT OPTION;
--#
-- source: t/grant_debug.test:13
CREATE USER some_user@localhost;
--#
-- source: t/grant_debug.test:26
CREATE DATABASE db_1;
--#
-- source: t/grant_debug.test:27
CREATE TABLE db_1.test_table(ID INT);
--#
-- source: t/grant_debug.test:30
GRANT SELECT ON db_1.test_table TO some_user@localhost;
--#
-- source: t/grant_debug.test:32
SELECT Grantor FROM mysql.tables_priv WHERE USER = 'some_user';
--#
-- source: t/grant_debug.test:33
SELECT LENGTH(Grantor) FROM mysql.tables_priv WHERE USER = 'some_user';
--#
-- source: t/grant_debug.test:35
DROP USER user_name_robert_golebiowski1234@localhost;
--#
-- source: t/grant_debug.test:36
DROP USER some_user@localhost;
--#
-- source: t/grant_debug.test:37
DROP USER user_name_robert_golebiowski1234@oh_my_gosh_this_is_a_long_hostname_look_at_it_it_has_60_char;
--#
-- source: t/grant_debug.test:38
DROP DATABASE db_1;
--#
-- source: t/grant_debug.test:47
CREATE ROLE r1,r2;
--#
-- source: t/grant_debug.test:48
CREATE USER u1@localhost IDENTIFIED BY 'foo';
--#
-- source: t/grant_debug.test:49
GRANT all on *.* to u1@localhost;
--#
-- source: t/grant_debug.test:50
GRANT r1,r2 TO u1@localhost;
--#
-- source: t/grant_debug.test:51
GRANT ALL ON *.* TO r1;
--#
-- source: t/grant_debug.test:54
ALTER USER u1@localhost DEFAULT ROLE r1;
--#
-- source: t/grant_debug.test:56
GRANT r1 TO r2;
--#
-- source: t/grant_debug.test:63
REVOKE r1 FROM r2;
--#
-- source: t/grant_debug.test:79
DROP ROLE r1,r2;
--#
-- source: t/grant_debug.test:86
CREATE ROLE r1;
--#
-- source: t/grant_debug.test:87
GRANT r1 TO u1;
--#
-- source: t/grant_debug.test:88
GRANT SELECT ON *.* TO r1;
--#
-- source: t/grant_debug.test:89
SET DEFAULT ROLE ALL TO u1;
--#
-- source: t/grant_debug.test:90
SELECT * FROM mysql.role_edges;
--#
-- source: t/grant_debug.test:91
SELECT * FROM mysql.default_roles;
--#
-- source: t/grant_debug.test:114
DROP ROLE r1;
--#
-- source: t/grant_dynamic.test:6
call mtr.add_suppression(".*The system table mysql.global_grants.*");
--#
-- source: t/grant_dynamic.test:7
call mtr.add_suppression("ACL table mysql.global_grants missing. Some operations may fail.");
--#
-- source: t/grant_dynamic.test:8
call mtr.add_suppression("An empty or illegal privilege identifier was ignored when global privileges were read from disk.");
--#
-- source: t/grant_dynamic.test:9
CREATE TABLE mysql.backup_global_grants AS SELECT * FROM mysql.global_grants;
--#
-- source: t/grant_dynamic.test:15
CREATE USER 'u1'@'localhost' IDENTIFIED BY '123';
--#
-- source: t/grant_dynamic.test:16
GRANT SYSTEM_VARIABLES_ADMIN ON *.* TO u1@localhost;
--#
-- source: t/grant_dynamic.test:17
SHOW GRANTS FOR u1@localhost;
--#
-- source: t/grant_dynamic.test:18
SELECT * FROM mysql.global_grants ORDER BY USER, PRIV, WITH_GRANT_OPTION;
--#
-- source: t/grant_dynamic.test:21
GRANT SYSTEM_VARIABLES_ADMIN ON *.* TO u1@localhost WITH GRANT OPTION;
--#
-- source: t/grant_dynamic.test:43
SELECT * FROM information_schema.user_privileges WHERE GRANTEE LIKE '%u1%'
ORDER BY GRANTEE, PRIVILEGE_TYPE, IS_GRANTABLE;
--#
-- source: t/grant_dynamic.test:53
REVOKE SYSTEM_VARIABLES_ADMIN ON *.* FROM u1@localhost;
--#
-- source: t/grant_dynamic.test:56
REVOKE ALL ON *.* FROM u1@localhost;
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
-- source: t/grant_dynamic.test:78
GRANT SYSTEM_VARIABLES_ADMIN, ROLE_ADMIN, BINLOG_ADMIN ON *.* TO u1@localhost;
--#
-- source: t/grant_dynamic.test:79
GRANT GROUP_REPLICATION_ADMIN ON *.* TO u1@localhost WITH GRANT OPTION;
--#
-- source: t/grant_dynamic.test:80
RENAME USER u1@localhost TO u2@localhost;
--#
-- source: t/grant_dynamic.test:81
SHOW GRANTS FOR u2@localhost;
--#
-- source: t/grant_dynamic.test:91
SELECT * FROM information_schema.user_privileges WHERE GRANTEE LIKE '%u2%'
ORDER BY GRANTEE, PRIVILEGE_TYPE, IS_GRANTABLE;
--#
-- source: t/grant_dynamic.test:101
GRANT SYSTEM_VARIABLES_ADMIN, SELECT ON *.* TO u1@localhost WITH GRANT OPTION;
--#
-- source: t/grant_dynamic.test:110
CREATE TABLE t1 (c1 int);
--#
-- source: t/grant_dynamic.test:112
GRANT SYSTEM_VARIABLES_ADMIN ON t1.* TO u1@localhost;
--#
-- source: t/grant_dynamic.test:121
INSERT INTO mysql.global_grants VALUES('u1', '%', 'ROUTINE_GRANT', 'Y');
--#
-- source: t/grant_dynamic.test:124
SHOW GRANTS FOR `u1`@`%`;
--#
-- source: t/grant_dynamic.test:127
INSERT INTO mysql.global_grants VALUES('u1_non', '%', 'HELLOWORLD', 'Y');
--#
-- source: t/grant_dynamic.test:134
INSERT INTO mysql.global_grants VALUES('u1', 'localhost', 'HelloWorld', 'Y');
--#
-- source: t/grant_dynamic.test:136
SHOW GRANTS FOR `u1`@`localhost`;
--#
-- source: t/grant_dynamic.test:140
DELETE FROM mysql.global_grants;
--#
-- source: t/grant_dynamic.test:148
GRANT ROLE_ADMIN ON mysql.user TO u1@localhost;
--#
-- source: t/grant_dynamic.test:151
GRANT ROLE_ADMIN ON * TO u1@localhost;
--#
-- source: t/grant_dynamic.test:159
CREATE USER u2@localhost IDENTIFIED BY 'foo';
--#
-- source: t/grant_dynamic.test:160
INSERT INTO mysql.global_grants VALUES('u1', 'localhost', 'ROLE_ADMIN', 'Y');
--#
-- source: t/grant_dynamic.test:161
INSERT INTO mysql.global_grants
VALUES('u1', 'localhost', 'SYSTEM_VARIABLES_ADMIN', 'N');
--#
-- source: t/grant_dynamic.test:164
GRANT SYSTEM_VARIABLES_ADMIN ON *.* TO u2@localhost;
--#
-- source: t/grant_dynamic.test:167
SHOW GRANTS FOR CURRENT_USER();
--#
-- source: t/grant_dynamic.test:168
GRANT ROLE_ADMIN ON *.* TO u2@localhost;
--#
-- source: t/grant_dynamic.test:169
REVOKE ROLE_ADMIN ON *.* FROM u2@localhost;
--#
-- source: t/grant_dynamic.test:181
DROP USER IF EXISTS u1, r1;
--#
-- source: t/grant_dynamic.test:184
GRANT ROLE_ADMIN ON *.* to r1 WITH GRANT OPTION;
--#
-- source: t/grant_dynamic.test:185
GRANT r1 to u1@localhost;
--#
-- source: t/grant_dynamic.test:188
SET ROLE r1;
--#
-- source: t/grant_dynamic.test:189
GRANT ROLE_ADMIN ON *.* to u1@localhost;
--#
-- source: t/grant_dynamic.test:201
DROP USER IF EXISTS u1;
--#
-- source: t/grant_dynamic.test:202
CREATE USER u1, u1@localhost;
--#
-- source: t/grant_dynamic.test:203
GRANT ROLE_ADMIN ON *.* TO u1;
--#
-- source: t/grant_dynamic.test:204
INSERT INTO mysql.global_grants VALUES('u1', '%', 'non_documented_privilege',
'Y');
--#
-- source: t/grant_dynamic.test:206
INSERT INTO mysql.global_grants VALUES('u1', 'localhost',
'non_documented_privilege', 'Y');
--#
-- source: t/grant_dynamic.test:210
SHOW GRANTS FOR u1;
--#
-- source: t/grant_dynamic.test:213
REVOKE ALL ON *.* FROM u1;
--#
-- source: t/grant_dynamic.test:215
SELECT * FROM mysql.global_grants;
--#
-- source: t/grant_dynamic.test:226
DROP USER IF EXISTS 'u1'@'localhost';
--#
-- source: t/grant_dynamic.test:227
DROP TABLE IF EXISTS test.t1;
--#
-- source: t/grant_dynamic.test:228
CREATE TABLE test.t1(a int);
--#
-- source: t/grant_dynamic.test:229
CREATE USER 'u1'@'localhost' IDENTIFIED BY 'pwd';
--#
-- source: t/grant_dynamic.test:230
GRANT ALL ON test.t1 TO 'u1'@'localhost';
--#
-- source: t/grant_dynamic.test:231
GRANT CONNECTION_ADMIN, SYSTEM_VARIABLES_ADMIN, SELECT ON *.* TO u1@localhost;
--#
-- source: t/grant_dynamic.test:254
INSERT INTO test.t1 VALUES(1);
--#
-- source: t/grant_dynamic.test:269
SET sql_log_off = ON;
--#
-- source: t/grant_dynamic.test:270
SELECT 'helloworld';
--#
-- source: t/grant_dynamic.test:272
SELECT COUNT(*) FROM mysql.general_log WHERE ARGUMENT like '%helloworld%';
--#
-- source: t/grant_dynamic.test:273
SET sql_log_off = OFF;
--#
-- source: t/grant_dynamic.test:276
SELECT COUNT(*)>=2 FROM mysql.general_log WHERE ARGUMENT like '%helloworld%';
--#
-- source: t/grant_dynamic.test:281
REVOKE CONNECTION_ADMIN ON *.* from u1@localhost;
--#
-- source: t/grant_dynamic.test:292
GRANT CONNECTION_ADMIN ON *.* TO u1@localhost;
--#
-- source: t/grant_dynamic.test:333
SELECT COUNT(*)>0 FROM mysql.general_log WHERE ARGUMENT like '%helloworld%';
--#
-- source: t/grant_dynamic.test:353
DROP USER IF EXISTS u1, r1, r2;
--#
-- source: t/grant_dynamic.test:354
CREATE USER u1, r1, r2;
--#
-- source: t/grant_dynamic.test:355
GRANT ROLE_ADMIN, BINLOG_ADMIN, CREATE on *.* to r1;
--#
-- source: t/grant_dynamic.test:356
GRANT ROLE_ADMIN, GROUP_REPLICATION_ADMIN, ENCRYPTION_KEY_ADMIN, ALTER,
RELOAD on *.* to r2;
--#
-- source: t/grant_dynamic.test:358
GRANT SYSTEM_VARIABLES_ADMIN, REPLICATION_SLAVE_ADMIN, SELECT ON *.* to u1;
--#
-- source: t/grant_dynamic.test:359
GRANT r1, r2 TO u1;
--#
-- source: t/grant_dynamic.test:360
SHOW GRANTS FOR u1 using r1;
--#
-- source: t/grant_dynamic.test:361
SHOW GRANTS FOR u1 using r2;
--#
-- source: t/grant_dynamic.test:366
GRANT ALL ON *.* to u1;
--#
-- source: t/grant_dynamic.test:370
INSERT INTO mysql.global_grants VALUES('u1', '%',
'length_32_abcdefghijklmnopqrstux', 'Y');
--#
-- source: t/grant_dynamic.test:374
INSERT INTO mysql.global_grants VALUES('u1', '%',
'length_33_abcdefghijklmnopqrstuvw', 'Y');
--#
-- source: t/grant_dynamic.test:378
TRUNCATE TABLE mysql.global_grants;
--#
-- source: t/grant_dynamic.test:381
GRANT ALL ON *.* to root@localhost WITH GRANT OPTION;
--#
-- source: t/grant_dynamic.test:385
CREATE USER u1@localhost IDENTIFIED BY 'pwd';
--#
-- source: t/grant_dynamic.test:393
GRANT REPLICATION_SLAVE_ADMIN ON *.* to u1@localhost;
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
-- source: t/grant_dynamic.test:417
DROP USER u1@localhost, u1, r2;
--#
-- source: t/grant_dynamic.test:422
CREATE DATABASE db1_protected;
--#
-- source: t/grant_dynamic.test:424
GRANT ALL ON db1.* TO u1@localhost;
--#
-- source: t/grant_dynamic.test:425
DROP TABLE mysql.global_grants;
--#
-- source: t/grant_dynamic.test:429
DROP DATABASE db1_protected;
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
-- source: t/grant_dynamic.test:445
GRANT SYSTEM_VARIABLES_ADMIN ON *.* TO 'mysql.session'@localhost;
--#
-- source: t/grant_dynamic.test:446
GRANT AUTHENTICATION_POLICY_ADMIN ON *.* TO 'mysql.session'@localhost;
--#
-- source: t/grant_dynamic.test:447
GRANT SESSION_VARIABLES_ADMIN ON *.* TO 'mysql.session'@localhost;
--#
-- source: t/grant_dynamic.test:448
GRANT PERSIST_RO_VARIABLES_ADMIN ON *.* TO 'mysql.session'@localhost;
--#
-- source: t/grant_dynamic.test:449
GRANT CLONE_ADMIN ON *.* TO 'mysql.session'@localhost;
--#
-- source: t/grant_dynamic.test:450
GRANT BACKUP_ADMIN ON *.* TO 'mysql.session'@localhost;
--#
-- source: t/grant_dynamic.test:451
GRANT CONNECTION_ADMIN ON *.* TO 'mysql.session'@localhost;
--#
-- source: t/grant_dynamic.test:452
GRANT SYSTEM_USER ON *.* TO 'mysql.session'@localhost;
--#
-- source: t/grant_dynamic.test:456
GRANT ALL ON *.* TO root@localhost WITH GRANT OPTION;
--#
-- source: t/grant_dynamic.test:465
CREATE USER u3;
--#
-- source: t/grant_dynamic.test:466
GRANT SYSTEM_VARIABLES_ADMIN, SELECT ON *.* TO u1;
--#
-- source: t/grant_dynamic.test:467
GRANT SYSTEM_VARIABLES_ADMIN, SELECT ON *.* TO u2;
--#
-- source: t/grant_dynamic.test:469
GRANT XA_RECOVER_ADMIN ON *.* TO u1 WITH GRANT OPTION;
--#
-- source: t/grant_dynamic.test:473
GRANT XA_RECOVER_ADMIN ON *.* TO u2;
--#
-- source: t/grant_dynamic.test:475
SHOW GRANTS FOR u2;
--#
-- source: t/grant_dynamic.test:491
GRANT XA_RECOVER_ADMIN ON *.* TO u3;
--#
-- source: t/grant_dynamic.test:495
DROP USER u2;
--#
-- source: t/grant_dynamic.test:496
DROP USER u3;
--#
-- source: t/grant_dynamic.test:501
GRANT ALL ON *.* TO u1@localhost;
--#
-- source: t/grant_dynamic.test:506
REVOKE ALL ON *.* FROM CURRENT_USER();
--#
-- source: t/grant_dynamic.test:517
GRANT BINLOG_ADMIN ON *.* TO u1;
--#
-- source: t/grant_dynamic.test:518
GRANT INSERT ON *.* TO u1;
--#
-- source: t/grant_dynamic.test:520
SELECT * FROM mysql.global_grants WHERE USER='u1';
--#
-- source: t/grant_dynamic.test:522
GRANT GRANT OPTION ON *.* TO u1;
--#
-- source: t/grant_dynamic.test:525
GRANT SYSTEM_VARIABLES_ADMIN, RESOURCE_GROUP_ADMIN ON *.* TO u1;
--#
-- source: t/grant_dynamic.test:532
GRANT XA_RECOVER_ADMIN ON *.* TO u1;
--#
-- source: t/grant_dynamic.test:533
GRANT CONNECTION_ADMIN ON *.* TO u1 WITH GRANT OPTION;
--#
-- source: t/grant_dynamic.test:538
GRANT SELECT ON *.* TO u1 WITH GRANT OPTION;
--#
-- source: t/grant_dynamic.test:543
GRANT DELETE, GRANT OPTION ON *.* TO u1;
--#
-- source: t/grant_dynamic.test:546
GRANT PERSIST_RO_VARIABLES_ADMIN ON *.* TO u1;
--#
-- source: t/grant_dynamic.test:549
GRANT REPLICATION_SLAVE_ADMIN ON *.* TO u1 WITH GRANT OPTION;
--#
-- source: t/grant_dynamic.test:553
GRANT GRANT OPTION ON *.* TO u1 WITH GRANT OPTION;
--#
-- source: t/grant_dynamic.test:557
REVOKE RESOURCE_GROUP_ADMIN ON *.* FROM u1;
--#
-- source: t/grant_dynamic.test:562
REVOKE PERSIST_RO_VARIABLES_ADMIN, GRANT OPTION ON *.* FROM u1;
--#
-- source: t/grant_dynamic.test:571
GRANT SELECT ON *.* TO u1;
--#
-- source: t/grant_dynamic.test:573
GRANT PERSIST_RO_VARIABLES_ADMIN, DELETE ON *.* TO u1 WITH GRANT OPTION;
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
-- source: t/grant_dynamic_bugs.test:5
CREATE SCHEMA B30628160;
--#
-- source: t/grant_dynamic_bugs.test:6
CREATE PROCEDURE B30628160.p1() SELECT 1;
--#
-- source: t/grant_dynamic_bugs.test:7
CREATE USER B30628160@localhost;
--#
-- source: t/grant_dynamic_bugs.test:10
GRANT xyzzy ON PROCEDURE B30628160.p1 TO B30628160@localhost;
--#
-- source: t/grant_dynamic_bugs.test:12
DROP USER B30628160@localhost;
--#
-- source: t/grant_dynamic_bugs.test:13
DROP SCHEMA B30628160;
--#
-- source: t/grant_dynamic_flush.test:16
SELECT GRANTEE, PRIVILEGE_TYPE, IS_GRANTABLE FROM INFORMATION_SCHEMA.USER_PRIVILEGES
  WHERE PRIVILEGE_TYPE LIKE 'FLUSH_%' ORDER BY 1,2,3;
--#
-- source: t/grant_dynamic_flush.test:20
TRUNCATE TABLE performance_schema.host_cache;
--#
-- source: t/grant_dynamic_flush.test:24
FLUSH HOSTS;
--#
-- source: t/grant_dynamic_flush.test:27
CREATE USER wl14303@localhost;
--#
-- source: t/grant_dynamic_flush.test:28
GRANT FLUSH_OPTIMIZER_COSTS ON *.* TO  wl14303@localhost;
--#
-- source: t/grant_dynamic_flush.test:31
FLUSH OPTIMIZER_COSTS;
--#
-- source: t/grant_dynamic_flush.test:34
DROP USER wl14303@localhost;
--#
-- source: t/grant_dynamic_flush.test:38
GRANT FLUSH_STATUS ON *.* TO  wl14303@localhost;
--#
-- source: t/grant_dynamic_flush.test:48
GRANT FLUSH_USER_RESOURCES ON *.* TO  wl14303@localhost;
--#
-- source: t/grant_dynamic_flush.test:51
FLUSH USER_RESOURCES;
--#
-- source: t/grant_dynamic_flush.test:58
GRANT FLUSH_TABLES ON *.* TO wl14303@localhost;
--#
-- source: t/grant_dynamic_flush.test:60
GRANT ALL PRIVILEGES ON t1 TO wl14303@localhost;
--#
-- source: t/grant_dynamic_flush.test:65
FLUSH TABLES t1;
--#
-- source: t/grant_dynamic_flush.test:78
REVOKE ALL PRIVILEGES ON t1 FROM wl14303@localhost;
--#
-- source: t/grant_dynamic_flush.test:85
GRANT RELOAD ON *.* TO wl14303@localhost;
--#
-- source: t/grant_dynamic_flush.test:99
GRANT FLUSH_STATUS,FLUSH_USER_RESOURCES ON *.* TO  wl14303@localhost;
--#
-- source: t/grant_dynamic_flush.test:103
FLUSH STATUS,OPTIMIZER_COSTS;
--#
-- source: t/grant_dynamic_flush.test:106
FLUSH OPTIMIZER_COSTS,STATUS;
--#
-- source: t/grant_dynamic_flush.test:109
FLUSH STATUS,PRIVILEGES;
--#
-- source: t/grant_dynamic_flush.test:111
FLUSH STATUS,USER_RESOURCES;
--#
-- source: t/grant_dynamic_flush.test:117
SET @saved_log_output = @@global.log_output;
--#
-- source: t/grant_dynamic_flush.test:118
SET @saved_general_log = @@global.general_log;
--#
-- source: t/grant_dynamic_flush_privileges.test:7
SHOW GRANTS FOR 'root'@'localhost';
--#
-- source: t/grant_dynamic_flush_privileges.test:10
CREATE USER test@localhost;
--#
-- source: t/grant_dynamic_flush_privileges.test:24
GRANT FLUSH_PRIVILEGES ON mysql.* TO test@localhost;
--#
-- source: t/grant_dynamic_flush_privileges.test:27
GRANT FLUSH_PRIVILEGES, SYSTEM_VARIABLES_ADMIN ON *.* TO test@localhost;
--#
-- source: t/grant_dynamic_flush_privileges.test:34
SHOW VARIABLES LIKE 'general_log';
--#
-- source: t/grant_dynamic_flush_privileges.test:42
DELETE FROM mysql.global_grants WHERE user='test' AND priv='SYSTEM_VARIABLES_ADMIN';
--#
-- source: t/grant_dynamic_flush_privileges.test:57
SHOW GRANTS FOR CURRENT_USER;
--#
-- source: t/grant_dynamic_flush_privileges.test:68
CREATE USER test_2@localhost;
--#
-- source: t/grant_dynamic_flush_privileges.test:71
CREATE ROLE flusher;
--#
-- source: t/grant_dynamic_flush_privileges.test:72
GRANT FLUSH_PRIVILEGES ON *.* TO flusher;
--#
-- source: t/grant_dynamic_flush_privileges.test:75
GRANT flusher TO test_2@localhost;
--#
-- source: t/grant_dynamic_flush_privileges.test:81
SHOW GRANTS FOR CURRENT_USER USING flusher;
--#
-- source: t/grant_dynamic_flush_privileges.test:84
SET ROLE flusher;
--#
-- source: t/grant_dynamic_flush_privileges.test:92
DROP ROLE flusher;
--#
-- source: t/grant_dynamic_flush_privileges.test:93
DROP USER test@localhost;
--#
-- source: t/grant_dynamic_flush_privileges.test:94
DROP USER test_2@localhost;
--#
-- source: t/grant_dynamic_flush_privileges_upgrade.test:10
SELECT GRANTEE, PRIVILEGE_TYPE, IS_GRANTABLE FROM INFORMATION_SCHEMA.USER_PRIVILEGES
WHERE PRIVILEGE_TYPE LIKE 'FLUSH_PRIVILEGES' ORDER BY 1,2,3;
--#
-- source: t/grant_dynamic_flush_privileges_upgrade.test:13
REVOKE FLUSH_PRIVILEGES ON *.* FROM root@localhost;
--#
-- source: t/grant_dynamic_flush_privileges_upgrade.test:20
CREATE USER test@localhost, test_no_reload@localhost;
--#
-- source: t/grant_dynamic_flush_privileges_upgrade.test:21
GRANT RELOAD ON *.* TO test@localhost;
--#
-- source: t/grant_dynamic_flush_privileges_upgrade.test:24
SELECT GRANTEE, PRIVILEGE_TYPE, IS_GRANTABLE FROM INFORMATION_SCHEMA.USER_PRIVILEGES
WHERE PRIVILEGE_TYPE = 'RELOAD' ORDER BY 1,2,3;
--#
-- source: t/grant_dynamic_flush_privileges_upgrade.test:42
DROP USER test@localhost, test_no_reload@localhost;
--#
-- source: t/grant_dynamic_flush_privileges_upgrade.test:43
GRANT FLUSH_PRIVILEGES ON *.* TO root@localhost WITH GRANT OPTION;
--#
-- source: t/grant_dynamic_flush_upgrade.test:8
REVOKE FLUSH_TABLES, FLUSH_USER_RESOURCES, FLUSH_STATUS,
       FLUSH_OPTIMIZER_COSTS, FLUSH_PRIVILEGES ON *.* FROM root@localhost;
--#
-- source: t/grant_dynamic_flush_upgrade.test:14
CREATE USER wl14303@localhost, wl14303_no_reload@localhost;
--#
-- source: t/grant_dynamic_flush_upgrade.test:31
DROP USER wl14303@localhost, wl14303_no_reload@localhost;
--#
-- source: t/grant_dynamic_session_variables_admin.test:16
CREATE USER wl12217@localhost;
--#
-- source: t/grant_dynamic_session_variables_admin.test:17
CREATE DATABASE wl12217;
--#
-- source: t/grant_dynamic_session_variables_admin.test:18
GRANT ALL PRIVILEGES ON wl12217.* TO wl12217@localhost;
--#
-- source: t/grant_dynamic_session_variables_admin.test:21
GRANT SESSION_VARIABLES_ADMIN ON *.* TO wl12217@localhost;
--#
-- source: t/grant_dynamic_session_variables_admin.test:26
GRANT SESSION_VARIABLES_ADMIN ON mysql.* TO wl12217@localhost;
--#
-- source: t/grant_dynamic_session_variables_admin.test:29
DROP DATABASE wl12217;
--#
-- source: t/grant_dynamic_session_variables_admin.test:30
DROP USER wl12217@localhost;
--#
-- source: t/grant_dynamic_session_variables_admin.test:43
SET SESSION binlog_direct_non_transactional_updates = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:45
SET SESSION binlog_format = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:47
SET SESSION binlog_row_image = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:49
SET SESSION binlog_row_value_options = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:51
SET SESSION binlog_rows_query_log_events = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:53
SET SESSION bulk_insert_buffer_size = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:55
SET SESSION character_set_database = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:57
SET SESSION character_set_filesystem = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:59
SET SESSION pseudo_replica_mode = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:61
SET SESSION pseudo_thread_id = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:63
SET SESSION histogram_generation_max_mem_size = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:65
SET SESSION sql_log_off = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:67
SET SESSION original_commit_timestamp = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:69
SET SESSION sql_log_bin = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:79
SET SESSION auto_increment_increment = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:80
SET SESSION auto_increment_offset = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:89
SET SESSION collation_database = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:95
SET SESSION default_collation_for_utf8mb4 = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:96
SET SESSION explicit_defaults_for_timestamp = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:98
SET SESSION rbr_exec_mode = DEFAULT;
--#
-- source: t/grant_dynamic_session_variables_admin.test:114
GRANT SYSTEM_VARIABLES_ADMIN ON *.* TO wl12217@localhost;
--#
-- source: t/grant_dynamic_session_variables_admin.test:155
GRANT SUPER ON *.* TO wl12217@localhost;
--#
-- source: t/grant_dynamic_session_variables_admin.test:193
SHOW GRANTS for "mysql.session"@localhost;
--#
-- source: t/grant_dynamic_suid.test:13
CREATE USER wl15874@localhost,wl15874_2@localhost;
--#
-- source: t/grant_dynamic_suid.test:14
CREATE DATABASE wl15874;
--#
-- source: t/grant_dynamic_suid.test:15
GRANT TRIGGER,CREATE ROUTINE,CREATE VIEW,EVENT,DROP,CREATE ON wl15874.* TO wl15874@localhost;
--#
-- source: t/grant_dynamic_suid.test:16
GRANT CREATE USER ON *.* TO wl15874@localhost;
--#
-- source: t/grant_dynamic_suid.test:20
USE wl15874;
--#
-- source: t/grant_dynamic_suid.test:23
CREATE DEFINER=wl15874_2@localhost PROCEDURE p1() SELECT 1;
--#
-- source: t/grant_dynamic_suid.test:26
CREATE DEFINER=wl15874_2@localhost FUNCTION f1() RETURNS INT RETURN 12;
--#
-- source: t/grant_dynamic_suid.test:29
CREATE DEFINER=wl15874_2@localhost VIEW v1 AS SELECT 1 as 'a';
--#
-- source: t/grant_dynamic_suid.test:30
CREATE VIEW v1 AS SELECT 1 as 'a';
--#
-- source: t/grant_dynamic_suid.test:33
ALTER DEFINER=wl15874_2@localhost VIEW v1 AS SELECT 1 as 'a';
--#
-- source: t/grant_dynamic_suid.test:38
CREATE DEFINER=wl15874_2@localhost TRIGGER t1_trg1 AFTER INSERT ON t1 FOR EACH ROW SET @sum = @sum + 1;
--#
-- source: t/grant_dynamic_suid.test:41
CREATE DEFINER=wl15874_2@localhost EVENT wl15874_ev1
  ON SCHEDULE AT CURRENT_TIMESTAMP + INTERVAL 1 HOUR
  DO SET @sum = @sum + 1;
--#
-- source: t/grant_dynamic_suid.test:44
CREATE EVENT wl15874_ev1
ON SCHEDULE AT CURRENT_TIMESTAMP + INTERVAL 1 HOUR
DO SET @sum = @sum + 1;
--#
-- source: t/grant_dynamic_suid.test:49
ALTER DEFINER=wl15874_2@localhost EVENT wl15874_ev1
  ON SCHEDULE AT CURRENT_TIMESTAMP + INTERVAL 1 HOUR
  DO SET @sum = @sum + 2;
--#
-- source: t/grant_dynamic_suid.test:52
DROP EVENT wl15874_ev1;
--#
-- source: t/grant_dynamic_suid.test:55
CREATE DEFINER=CURRENT_USER PROCEDURE p1() SELECT 1;
--#
-- source: t/grant_dynamic_suid.test:60
GRANT SET_ANY_DEFINER ON *.* TO wl15874@localhost;
--#
-- source: t/grant_dynamic_suid.test:67
DROP USER wl15874_2@localhost;
--#
-- source: t/grant_dynamic_suid.test:87
DROP TRIGGER t1_trg1;
--#
-- source: t/grant_dynamic_suid.test:91
ALTER DEFINER=wl15874_2@localhost VIEW v1 AS SELECT 2 as 'a';
--#
-- source: t/grant_dynamic_suid.test:114
REVOKE SET_ANY_DEFINER ON *.* FROM wl15874@localhost;
--#
-- source: t/grant_dynamic_suid.test:115
GRANT ALLOW_NONEXISTENT_DEFINER ON *.* TO wl15874@localhost;
--#
-- source: t/grant_dynamic_suid.test:120
CREATE DEFINER=wl15874_na@localhost PROCEDURE p1() SELECT 1;
--#
-- source: t/grant_dynamic_suid.test:130
CREATE DEFINER=wl15874_na@localhost FUNCTION f1() RETURNS INT RETURN 12;
--#
-- source: t/grant_dynamic_suid.test:132
CREATE DEFINER=wl15874_na@localhost VIEW v1 AS SELECT 1 as 'a';
--#
-- source: t/grant_dynamic_suid.test:135
CREATE DEFINER=wl15874_na@localhost TRIGGER t1_trg1 AFTER INSERT ON t1 FOR EACH ROW SET @sum = @sum + 1;
--#
-- source: t/grant_dynamic_suid.test:137
ALTER DEFINER=wl15874_na@localhost VIEW v1 AS SELECT 2 as 'a';
--#
-- source: t/grant_dynamic_suid.test:139
CREATE DEFINER=wl15874_na@localhost EVENT wl15874_ev1
  ON SCHEDULE AT CURRENT_TIMESTAMP + INTERVAL 1 HOUR
  DO SET @sum = @sum + 1;
--#
-- source: t/grant_dynamic_suid.test:143
ALTER DEFINER=wl15874_na@localhost EVENT wl15874_ev1
  ON SCHEDULE AT CURRENT_TIMESTAMP + INTERVAL 1 HOUR
  DO SET @sum = @sum + 2;
--#
-- source: t/grant_dynamic_suid.test:147
CREATE USER wl15874_na@localhost;
--#
-- source: t/grant_dynamic_suid.test:149
DROP USER wl15874_na@localhost;
--#
-- source: t/grant_dynamic_suid.test:152
RENAME USER wl15874_na@localhost TO wl15874_na_ren@localhost;
--#
-- source: t/grant_dynamic_suid.test:153
DROP USER wl15874_na_ren@localhost;
--#
-- source: t/grant_dynamic_suid.test:155
CREATE ROLE wl15874_na@localhost;
--#
-- source: t/grant_dynamic_suid.test:157
DROP ROLE wl15874_na@localhost;
--#
-- source: t/grant_dynamic_suid.test:161
DROP ROLE wl15874_na_ren@localhost;
--#
-- source: t/grant_dynamic_suid.test:173
REVOKE ALLOW_NONEXISTENT_DEFINER ON *.* FROM wl15874@localhost;
--#
-- source: t/grant_dynamic_suid.test:191
CREATE VIEW v1 as SELECT 3 as 'a';
--#
-- source: t/grant_dynamic_suid.test:220
REVOKE TRIGGER,CREATE ROUTINE,CREATE VIEW,EVENT,DROP,CREATE ON wl15874.* FROM wl15874@localhost;
--#
-- source: t/grant_dynamic_suid.test:221
REVOKE CREATE USER ON *.* FROM wl15874@localhost;
--#
-- source: t/grant_dynamic_suid.test:223
DROP DATABASE wl15874;
--#
-- source: t/grant_dynamic_suid.test:224
DROP USER wl15874@localhost,wl15874_2@localhost;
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
-- source: t/grant_dynamic_suid_upgrade.test:28
CREATE USER wl15874@localhost;
--#
-- source: t/grant_dynamic_suid_upgrade.test:32
GRANT SET_USER_ID ON *.* TO wl15874@localhost;
--#
-- source: t/grant_dynamic_suid_upgrade.test:34
REVOKE SET_ANY_DEFINER,ALLOW_NONEXISTENT_DEFINER ON *.* FROM root@localhost;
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
-- source: t/grant_dynamic_suid_upgrade.test:69
REVOKE ALLOW_NONEXISTENT_DEFINER,SET_ANY_DEFINER ON *.* FROM wl15874@localhost;
--#
-- source: t/grant_dynamic_suid_upgrade.test:70
REVOKE ALLOW_NONEXISTENT_DEFINER,SET_ANY_DEFINER ON *.* FROM root@localhost;
--#
-- source: t/grant_dynamic_suid_upgrade.test:71
GRANT SUPER ON *.* TO wl15874@localhost WITH GRANT OPTION;
--#
-- source: t/grant_dynamic_suid_upgrade.test:86
SELECT GRANTEE FROM INFORMATION_SCHEMA.USER_PRIVILEGES
WHERE PRIVILEGE_TYPE = 'SUPER' ORDER BY 1;
--#
-- source: t/grant_dynamic_suid_upgrade.test:113
REVOKE SUPER ON *.* FROM wl15874@localhost;
--#
-- source: t/grant_dynamic_suid_upgrade.test:114
REVOKE SET_ANY_DEFINER, ALLOW_NONEXISTENT_DEFINER ON *.* FROM 'mysql.session'@'localhost';
--#
-- source: t/grant_dynamic_suid_upgrade.test:115
DROP USER wl15874@localhost;
--#
-- source: t/grant_explain_non_select.test:9
CREATE DATABASE privtest_db;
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
-- source: t/grant_explain_non_select.test:16
GRANT SELECT ON privtest_db.t2 TO 'privtest'@'localhost';
--#
-- source: t/grant_explain_non_select.test:21
USE privtest_db;
--#
-- source: t/grant_explain_non_select.test:29
EXPLAIN INSERT INTO t1 SELECT * FROM t2;
--#
-- source: t/grant_explain_non_select.test:34
GRANT INSERT ON privtest_db.t1 TO 'privtest'@'localhost';
--#
-- source: t/grant_explain_non_select.test:46
REVOKE ALL PRIVILEGES ON privtest_db.t1 FROM 'privtest'@'localhost';
--#
-- source: t/grant_explain_non_select.test:52
REPLACE INTO t1 VALUES (10);
--#
-- source: t/grant_explain_non_select.test:57
REPLACE INTO t1 SELECT * FROM t2;
--#
-- source: t/grant_explain_non_select.test:74
REVOKE INSERT ON privtest_db.t1 FROM 'privtest'@'localhost';
--#
-- source: t/grant_explain_non_select.test:75
GRANT DELETE ON privtest_db.t1 TO 'privtest'@'localhost';
--#
-- source: t/grant_explain_non_select.test:89
GRANT INSERT, DELETE ON privtest_db.t1 TO 'privtest'@'localhost';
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
-- source: t/grant_explain_non_select.test:114
GRANT UPDATE ON privtest_db.t1 TO 'privtest'@'localhost';
--#
-- source: t/grant_explain_non_select.test:128
REVOKE UPDATE ON privtest_db.t1 FROM 'privtest'@'localhost';
--#
-- source: t/grant_explain_non_select.test:129
GRANT SELECT ON privtest_db.t1 TO 'privtest'@'localhost';
--#
-- source: t/grant_explain_non_select.test:143
GRANT UPDATE, SELECT ON privtest_db.t1 TO 'privtest'@'localhost';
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
-- source: t/grant_explain_non_select.test:199
GRANT DELETE, SELECT ON privtest_db.t1 TO 'privtest'@'localhost';
--#
-- source: t/grant_explain_non_select.test:214
CREATE VIEW privtest_db.v1 (a) AS SELECT a FROM privtest_db.t1;
--#
-- source: t/grant_explain_non_select.test:215
GRANT SELECT, INSERT, UPDATE, DELETE ON privtest_db.v1 TO 'privtest'@'localhost';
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
-- source: t/grant_explain_non_select.test:259
DROP DATABASE privtest_db;
--#
-- source: t/grant_lowercase_fs.test:7
create database db1;
--#
-- source: t/grant_lowercase_fs.test:8
CREATE USER user_1@localhost, USER_1@localhost;
--#
-- source: t/grant_lowercase_fs.test:9
GRANT CREATE ON db1.* to user_1@localhost;
--#
-- source: t/grant_lowercase_fs.test:10
GRANT SELECT ON db1.* to USER_1@localhost;
--#
-- source: t/grant_lowercase_fs.test:19
CREATE TABLE t2(f1 int);
--#
-- source: t/grant_lowercase_fs.test:25
REVOKE ALL PRIVILEGES, GRANT OPTION FROM user_1@localhost;
--#
-- source: t/grant_lowercase_fs.test:26
REVOKE ALL PRIVILEGES, GRANT OPTION FROM USER_1@localhost;
--#
-- source: t/grant_lowercase_fs.test:27
DROP USER user_1@localhost;
--#
-- source: t/grant_lowercase_fs.test:28
DROP USER USER_1@localhost;
--#
-- source: t/grant_revoke_not_existing_privilege.test:9
CREATE ROLE rngp_role1, rngp_role2, rngp_role3;
--#
-- source: t/grant_revoke_not_existing_privilege.test:10
CREATE USER rngp_user1, rngp_user2, rngp_user3;
--#
-- source: t/grant_revoke_not_existing_privilege.test:11
CREATE DATABASE rngp_db;
--#
-- source: t/grant_revoke_not_existing_privilege.test:13
SET @saved_partial_revokes = @@global.partial_revokes;
--#
-- source: t/grant_revoke_not_existing_privilege.test:23
REVOKE DELETE ON rngp_db.* FROM rngp_user1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:26
GRANT SELECT, CREATE ON rngp_db.* TO rngp_user1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:27
SHOW GRANTS FOR rngp_user1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:31
GRANT SELECT ON rngp_db.* TO rngp_user1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:36
GRANT SELECT, UPDATE ON rngp_db.* TO rngp_user1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:41
REVOKE UPDATE ON rngp_db.* FROM rngp_user1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:45
REVOKE SELECT, INSERT ON rngp_db.* FROM rngp_user1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:52
SET original_server_version := 80200;
--#
-- source: t/grant_revoke_not_existing_privilege.test:56
SET @@session.original_server_version := CAST(
   SUBSTRING_INDEX(@@GLOBAL.version, '.', 1)*10000
   +SUBSTRING_INDEX(SUBSTRING_INDEX(@@GLOBAL.version, '.', 2), '.', -1)*100
   +SUBSTRING_INDEX(SUBSTRING_INDEX(@@GLOBAL.version, '-', 1), '.', -1)
   AS UNSIGNED);
--#
-- source: t/grant_revoke_not_existing_privilege.test:69
REVOKE CREATE ON rngp_db.* FROM rngp_user1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:74
REVOKE IF EXISTS SELECT ON rngp_db.* FROM rngp_user1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:81
REVOKE IF EXISTS CREATE, SELECT ON rngp_db.* FROM rngp_user1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:90
REVOKE DELETE ON rngp_db.* FROM rngp_role1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:93
GRANT SELECT, CREATE ON rngp_db.* TO rngp_role1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:94
SHOW GRANTS FOR rngp_role1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:98
GRANT SELECT ON rngp_db.* TO rngp_role1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:103
GRANT SELECT, UPDATE ON rngp_db.* TO rngp_role1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:108
REVOKE UPDATE ON rngp_db.* FROM rngp_role1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:112
REVOKE SELECT, INSERT ON rngp_db.* FROM rngp_role1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:136
REVOKE CREATE ON rngp_db.* FROM rngp_role1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:141
REVOKE IF EXISTS SELECT ON rngp_db.* FROM rngp_role1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:148
REVOKE IF EXISTS CREATE, SELECT ON rngp_db.* FROM rngp_role1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:156
REVOKE ALL PRIVILEGES, GRANT OPTION FROM rngp_user1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:160
REVOKE ALL PRIVILEGES ON rngp_db.* FROM rngp_user1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:189
REVOKE ALL PRIVILEGES, GRANT OPTION FROM rngp_role1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:193
REVOKE ALL PRIVILEGES ON rngp_db.* FROM rngp_role1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:227
GRANT SELECT ON *.* TO rngp_user1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:231
REVOKE SELECT ON rngp_db.* FROM rngp_user1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:246
REVOKE ALL ON *.* FROM rngp_user1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:248
GRANT SELECT, INSERT ON rngp_db.* TO rngp_user1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:270
REVOKE INSERT ON rngp_db.* FROM rngp_user1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:274
GRANT SELECT, INSERT ON *.* to rngp_user1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:278
REVOKE SELECT ON rngp_db.* FROM rngp_user1, rngp_user2;
--#
-- source: t/grant_revoke_not_existing_privilege.test:281
REVOKE IF EXISTS SELECT ON rngp_db.* FROM rngp_user1, rngp_user2;
--#
-- source: t/grant_revoke_not_existing_privilege.test:287
GRANT ALL ON rngp_db.* TO rngp_user3;
--#
-- source: t/grant_revoke_not_existing_privilege.test:288
REVOKE SELECT ON rngp_db.* FROM rngp_user3;
--#
-- source: t/grant_revoke_not_existing_privilege.test:292
SHOW GRANTS FOR rngp_user3;
--#
-- source: t/grant_revoke_not_existing_privilege.test:297
GRANT SELECT ON *.* TO rngp_role1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:301
REVOKE SELECT ON rngp_db.* FROM rngp_role1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:316
REVOKE ALL ON *.* FROM rngp_role1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:318
GRANT SELECT, INSERT ON rngp_db.* TO rngp_role1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:340
REVOKE INSERT ON rngp_db.* FROM rngp_role1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:344
GRANT SELECT, INSERT ON *.* to rngp_role1;
--#
-- source: t/grant_revoke_not_existing_privilege.test:348
REVOKE SELECT ON rngp_db.* FROM rngp_role1, rngp_role2;
--#
-- source: t/grant_revoke_not_existing_privilege.test:351
REVOKE IF EXISTS SELECT ON rngp_db.* FROM rngp_role1, rngp_role2;
--#
-- source: t/grant_revoke_not_existing_privilege.test:357
GRANT ALL ON rngp_db.* TO rngp_role3;
--#
-- source: t/grant_revoke_not_existing_privilege.test:358
REVOKE SELECT ON rngp_db.* FROM rngp_role3;
--#
-- source: t/grant_revoke_not_existing_privilege.test:362
SHOW GRANTS FOR rngp_role3;
--#
-- source: t/grant_revoke_not_existing_privilege.test:374
DROP ROLE rngp_role1, rngp_role2, rngp_role3;
--#
-- source: t/grant_revoke_not_existing_privilege.test:375
DROP USER rngp_user1, rngp_user2, rngp_user3;
--#
-- source: t/grant_revoke_not_existing_privilege.test:376
DROP DATABASE rngp_db;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:9
CREATE USER rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:10
CREATE ROLE rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:12
CREATE TABLE rngp_db.tb (x INT);
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:13
CREATE PROCEDURE rngp_db.rngp_proc() SELECT * FROM rngp_db.tb;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:19
REVOKE GRANT OPTION ON PROCEDURE rngp_db.rngp_proc FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:22
GRANT EXECUTE, GRANT OPTION ON PROCEDURE rngp_db.rngp_proc TO rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:23
SHOW GRANTS FOR rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:27
GRANT EXECUTE ON PROCEDURE rngp_db.rngp_proc TO rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:32
GRANT EXECUTE, ALTER ROUTINE ON PROCEDURE rngp_db.rngp_proc TO rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:43
REVOKE EXECUTE, GRANT OPTION ON PROCEDURE rngp_db.rngp_proc FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:50
SET @@session.original_server_version := 80200;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:54
SET @current_version := CAST(
   SUBSTRING_INDEX(@@GLOBAL.version, '.', 1)*10000
   +SUBSTRING_INDEX(SUBSTRING_INDEX(@@GLOBAL.version, '.', 2), '.', -1)*100
   +SUBSTRING_INDEX(SUBSTRING_INDEX(@@GLOBAL.version, '-', 1), '.', -1)
   AS UNSIGNED);
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:59
SET @@session.original_server_version := @current_version;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:68
REVOKE ALTER ROUTINE ON PROCEDURE rngp_db.rngp_proc FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:112
REVOKE GRANT OPTION ON PROCEDURE rngp_db.rngp_proc FROM rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:115
GRANT EXECUTE, GRANT OPTION ON PROCEDURE rngp_db.rngp_proc TO rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:116
SHOW GRANTS FOR rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:120
GRANT EXECUTE ON PROCEDURE rngp_db.rngp_proc TO rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:125
GRANT EXECUTE, ALTER ROUTINE ON PROCEDURE rngp_db.rngp_proc TO rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:136
REVOKE EXECUTE, GRANT OPTION ON PROCEDURE rngp_db.rngp_proc FROM rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:156
REVOKE ALTER ROUTINE ON PROCEDURE rngp_db.rngp_proc FROM rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:199
REVOKE ALL PRIVILEGES ON PROCEDURE rngp_db.rngp_proc FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:215
REVOKE ALL PRIVILEGES ON PROCEDURE rngp_db.rngp_proc FROM rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:228
SET @current_version := NULL;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:229
DROP ROLE rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:230
DROP USER rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_routine.test:231
DROP PROCEDURE rngp_db.rngp_proc;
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
-- source: t/grant_revoke_not_existing_privilege_table.test:20
REVOKE REFERENCES ON rngp_db.tb1 FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:22
REVOKE REFERENCES (no) ON rngp_db.tb2 FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:25
GRANT SELECT, INSERT ON rngp_db.tb1 TO rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:26
GRANT SELECT (no), INSERT (no) ON rngp_db.tb2 TO rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:31
GRANT SELECT ON rngp_db.tb1 TO rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:32
GRANT SELECT (no) ON rngp_db.tb2 TO rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:37
GRANT SELECT, UPDATE ON rngp_db.tb1 TO rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:38
GRANT SELECT (no), UPDATE (no) ON rngp_db.tb2 TO rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:43
REVOKE INSERT ON rngp_db.tb1 FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:44
REVOKE INSERT (no) ON rngp_db.tb2 FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:50
REVOKE SELECT, INSERT ON rngp_db.tb1 FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:52
REVOKE SELECT (no), INSERT (no) ON rngp_db.tb2 FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:83
REVOKE UPDATE ON rngp_db.tb1 FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:84
REVOKE UPDATE (no) ON rngp_db.tb2 FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:89
REVOKE IF EXISTS SELECT ON rngp_db.tb1 FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:91
REVOKE IF EXISTS SELECT (no) ON rngp_db.tb2 FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:102
REVOKE IF EXISTS INSERT, SELECT ON rngp_db.tb1 FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:105
REVOKE IF EXISTS INSERT (no), SELECT (no) ON rngp_db.tb2 FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:112
GRANT INSERT ON rngp_db.tb1 TO rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:113
GRANT INSERT (no) ON rngp_db.tb2 TO rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:136
REVOKE UPDATE, REFERENCES (x) ON rngp_db.tb1 FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:139
GRANT INSERT, SELECT (x) ON rngp_db.tb1 TO rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:149
GRANT UPDATE, INSERT, SELECT (x), REFERENCES (x) ON rngp_db.tb1 TO rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:154
REVOKE INSERT, SELECT (x) ON rngp_db.tb1 FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:160
REVOKE UPDATE, INSERT, SELECT (x), REFERENCES (x) ON rngp_db.tb1 FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:171
REVOKE IF EXISTS UPDATE, INSERT, SELECT (x), REFERENCES (x) ON rngp_db.tb1 FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:180
REVOKE REFERENCES ON rngp_db.tb1 FROM rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:182
REVOKE REFERENCES (no) ON rngp_db.tb2 FROM rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:185
GRANT SELECT, INSERT ON rngp_db.tb1 TO rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:186
GRANT SELECT (no), INSERT (no) ON rngp_db.tb2 TO rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:191
GRANT SELECT ON rngp_db.tb1 TO rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:192
GRANT SELECT (no) ON rngp_db.tb2 TO rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:197
GRANT SELECT, UPDATE ON rngp_db.tb1 TO rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:198
GRANT SELECT (no), UPDATE (no) ON rngp_db.tb2 TO rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:203
REVOKE INSERT ON rngp_db.tb1 FROM rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:204
REVOKE INSERT (no) ON rngp_db.tb2 FROM rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:210
REVOKE SELECT, INSERT ON rngp_db.tb1 FROM rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:212
REVOKE SELECT (no), INSERT (no) ON rngp_db.tb2 FROM rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:238
REVOKE UPDATE ON rngp_db.tb1 FROM rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:239
REVOKE UPDATE (no) ON rngp_db.tb2 FROM rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:244
REVOKE IF EXISTS SELECT ON rngp_db.tb1 FROM rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:246
REVOKE IF EXISTS SELECT (no) ON rngp_db.tb2 FROM rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:258
REVOKE IF EXISTS INSERT, SELECT ON rngp_db.tb1 FROM rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:260
REVOKE IF EXISTS INSERT (no), SELECT (no) ON rngp_db.tb2 FROM rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:266
GRANT INSERT ON rngp_db.tb1 TO rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:267
GRANT INSERT (no) ON rngp_db.tb2 TO rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:289
REVOKE ALL PRIVILEGES ON rngp_db.tb1 FROM rngp_role;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:305
REVOKE ALL PRIVILEGES ON rngp_db.tb1 FROM rngp_user;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:321
DROP TABLE rngp_db.tb1;
--#
-- source: t/grant_revoke_not_existing_privilege_table.test:322
DROP TABLE rngp_db.tb2;
--#
-- source: t/grant_user_lock.test:9
CREATE USER unlocked_user@localhost IDENTIFIED BY 'pas';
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
-- source: t/grant_user_lock.test:50
ALTER USER unlocked_user@localhost ACCOUNT UNLOCK;
--#
-- source: t/grant_user_lock.test:51
SELECT account_locked FROM mysql.user
  WHERE user = 'unlocked_user' and host = 'localhost';
--#
-- source: t/grant_user_lock.test:61
ALTER USER unlocked_user@localhost ACCOUNT LOCK;
--#
-- source: t/grant_user_lock.test:72
CREATE USER unlocked_user2@localhost IDENTIFIED BY 'pas';
--#
-- source: t/grant_user_lock.test:81
ALTER USER unlocked_user@localhost,
           unlocked_user2@localhost ACCOUNT UNLOCK;
--#
-- source: t/grant_user_lock.test:83
SELECT user, account_locked FROM mysql.user
  WHERE (user = 'unlocked_user' and host = 'localhost') or
        (user = 'unlocked_user2' and host = 'localhost') ORDER BY user;
--#
-- source: t/grant_user_lock.test:101
SHOW CREATE USER unlocked_user@localhost;
--#
-- source: t/grant_user_lock.test:109
DROP USER unlocked_user@localhost;
--#
-- source: t/grant_user_lock.test:110
DROP USER unlocked_user2@localhost;
--#
-- source: t/grant_user_lock.test:114
CREATE USER ''@localhost IDENTIFIED BY 'pass';
--#
-- source: t/grant_user_lock.test:119
DROP USER ''@localhost;
--#
-- source: t/grant_user_lock.test:123
CREATE USER ''@localhost IDENTIFIED BY 'pass' ACCOUNT UNLOCK;
--#
-- source: t/grant_user_lock.test:132
CREATE USER ''@localhost IDENTIFIED BY 'pass' ACCOUNT LOCK;
--#
-- source: t/grant_user_lock.test:142
ALTER USER ''@localhost ACCOUNT LOCK;
--#
-- source: t/grant_user_lock.test:152
ALTER USER ''@localhost ACCOUNT UNLOCK;
--#
-- source: t/grant_user_lock.test:164
ALTER USER ''@localhost PASSWORD EXPIRE ACCOUNT LOCK;
--#
-- source: t/grant_user_lock.test:170
CREATE user ''@localhost IDENTIFIED BY 'pass';
--#
-- source: t/grant_user_lock.test:171
CREATE USER 'unlocked_user'@localhost IDENTIFIED BY 'pass';
--#
-- source: t/grant_user_lock.test:194
CREATE USER u1@localhost IDENTIFIED BY 'pass';
--#
-- source: t/grant_user_lock.test:195
CREATE USER u2@localhost IDENTIFIED BY 'pass';
--#
-- source: t/grant_user_lock_qa.test:26
ALTER USER user1;
--#
-- source: t/grant_user_lock_qa.test:32
SHOW CREATE USER user1;
--#
-- source: t/grant_user_lock_qa.test:40
CREATE USER user2@localhost ACCOUNT UNLOCK;
--#
-- source: t/grant_user_lock_qa.test:55
GRANT CREATE USER ON *.* TO user2@localhost;
--#
-- source: t/grant_user_lock_qa.test:60
ALTER USER user2@localhost IDENTIFIED BY 'auth_string' ACCOUNT LOCK;
--#
-- source: t/grant_user_lock_qa.test:71
ALTER USER user2@localhost ACCOUNT LOCK;
--#
-- source: t/grant_user_lock_qa.test:84
ALTER USER 'user8'@'localhost' ACCOUNT LOCK PASSWORD EXPIRE NEVER;
--#
-- source: t/grant_user_lock_qa.test:91
ALTER USER 'user10'@'localhost' PASSWORD EXPIRE DEFAULT ACCOUNT LOCK;
--#
-- source: t/grant_user_lock_qa.test:95
ALTER USER 'user11'@'localhost' PASSWORD EXPIRE INTERVAL 10 DAY ACCOUNT LOCK;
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
-- source: t/grant_user_lock_qa.test:108
CREATE USER user3,user4@localhost ACCOUNT LOCK;
--#
-- source: t/grant_user_lock_qa.test:109
CREATE USER user6@'%',user7@localhost ACCOUNT LOCK;
--#
-- source: t/grant_user_lock_qa.test:110
ALTER USER user3,user4@localhost ACCOUNT UNLOCK;
--#
-- source: t/grant_user_lock_qa.test:111
ALTER USER user7@localhost,user6@'%' ACCOUNT UNLOCK;
--#
-- source: t/grant_user_lock_qa.test:114
password_lifetime,account_locked FROM mysql.user WHERE USER='user3';
--#
-- source: t/grant_user_lock_qa.test:117
password_lifetime,account_locked FROM mysql.user WHERE USER='user4';
--#
-- source: t/grant_user_lock_qa.test:119
ALTER USER user4@localhost,user3 ACCOUNT LOCK;
--#
-- source: t/grant_user_lock_qa.test:127
SHOW STATUS LIKE 'locked_connects';
--#
-- source: t/grant_user_lock_qa.test:131
SELECT * FROM INFORMATION_SCHEMA.user_privileges WHERE GRANTEE LIKE '%user%' AND GRANTEE NOT IN ("'mysql.session'@'localhost'");
--#
-- source: t/grant_user_lock_qa.test:134
DROP USER user1,user2@localhost,user3,user4@localhost,user6,user7@localhost,
          user8@localhost,user9@localhost,user10@localhost,user11@localhost;
--#
-- source: t/grant_user_lock_qa.test:138
CREATE USER u1@localhost ACCOUNT LOCK;
--#
-- source: t/grant_user_lock_qa.test:158
CREATE USER u2@localhost IDENTIFIED BY 'auth_string' ACCOUNT LOCK;
--#
-- source: t/grant_user_lock_qa.test:181
ALTER USER u2@localhost IDENTIFIED BY 'auth_string' ACCOUNT UNLOCK;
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
-- source: t/grant_user_lock_qa.test:268
SHOW CREATE USER user6@localhost;
--#
-- source: t/grant_user_lock_qa.test:295
password_lifetime,account_locked FROM mysql.user WHERE USER='user7';
--#
-- source: t/grant_user_lock_qa.test:298
SHOW CREATE USER user7@localhost;
--#
-- source: t/grant_user_lock_qa.test:325
password_lifetime,account_locked FROM mysql.user WHERE USER='user8';
--#
-- source: t/grant_user_lock_qa.test:328
SHOW CREATE USER user8@localhost;
--#
-- source: t/grant_user_lock_qa.test:349
CREATE USER u5@localhost REQUIRE SSL ACCOUNT LOCK PASSWORD EXPIRE;
--#
-- source: t/grant_user_lock_qa.test:352
password_lifetime,account_locked FROM mysql.user WHERE USER='u5';
--#
-- source: t/grant_user_lock_qa.test:361
ALTER USER u5@localhost REQUIRE SSL PASSWORD EXPIRE DEFAULT ACCOUNT UNLOCK;
--#
-- source: t/grant_user_lock_qa.test:368
CREATE USER u6@localhost IDENTIFIED BY 'auth_string' REQUIRE X509
                         ACCOUNT LOCK PASSWORD EXPIRE PASSWORD EXPIRE NEVER;
--#
-- source: t/grant_user_lock_qa.test:372
password_lifetime,account_locked FROM mysql.user WHERE USER='u6';
--#
-- source: t/grant_user_lock_qa.test:381
ALTER USER u6@localhost ACCOUNT UNLOCK;
--#
-- source: t/grant_user_lock_qa.test:399
x509_subject,password_expired,password_lifetime,account_locked FROM mysql.user WHERE USER='u7';
--#
-- source: t/grant_user_lock_qa.test:426
x509_subject,password_expired,password_lifetime,account_locked FROM mysql.user WHERE USER='u8';
--#
-- source: t/grant_user_lock_qa.test:447
CREATE USER u9@localhost
            REQUIRE SUBJECT "/C=SE/ST=Stockholm/L=Stockholm/O=Oracle/OU=MySQL/CN=Client"
            ACCOUNT LOCK PASSWORD EXPIRE NEVER;
--#
-- source: t/grant_user_lock_qa.test:452
x509_subject,password_expired,password_lifetime,account_locked FROM mysql.user WHERE USER='u9';
--#
-- source: t/grant_user_lock_qa.test:478
x509_subject,password_expired,password_lifetime,account_locked FROM mysql.user WHERE USER='u10';
--#
-- source: t/grant_user_lock_qa.test:487
ALTER USER u10@localhost REQUIRE CIPHER "ECDHE-RSA-AES128-GCM-SHA256"
           ACCOUNT UNLOCK PASSWORD EXPIRE DEFAULT ACCOUNT LOCK;
--#
-- source: t/grant_user_lock_qa.test:501
CREATE USER u11@localhost WITH MAX_QUERIES_PER_HOUR 2 ACCOUNT LOCK;
--#
-- source: t/grant_user_lock_qa.test:504
password_lifetime,account_locked FROM mysql.user WHERE USER='u11';
--#
-- source: t/grant_user_lock_qa.test:513
ALTER USER u11@localhost WITH MAX_QUERIES_PER_HOUR 6 ACCOUNT UNLOCK ACCOUNT UNLOCK;
--#
-- source: t/grant_user_lock_qa.test:521
DROP USER u11@localhost;
--#
-- source: t/grant_user_lock_qa.test:533
CREATE USER u12@localhost IDENTIFIED BY 'auth_string'
                          WITH MAX_QUERIES_PER_HOUR 4
                          ACCOUNT LOCK PASSWORD EXPIRE NEVER PASSWORD EXPIRE ACCOUNT UNLOCK;
--#
-- source: t/grant_user_lock_qa.test:538
password_lifetime,account_locked FROM mysql.user WHERE USER='u12';
--#
-- source: t/grant_user_lock_qa.test:557
ALTER USER u12@localhost ACCOUNT LOCK PASSWORD EXPIRE NEVER
                         PASSWORD EXPIRE NEVER ACCOUNT UNLOCK
                         ACCOUNT LOCK ACCOUNT LOCK ACCOUNT UNLOCK;
--#
-- source: t/grant_user_lock_qa.test:576
password_lifetime,account_locked FROM mysql.user WHERE USER='u13';
--#
-- source: t/grant_user_lock_qa.test:582
ALTER USER u13@localhost PASSWORD EXPIRE INTERVAL 20 DAY ACCOUNT UNLOCK;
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
-- source: t/grant_user_lock_qa.test:787
SHOW STATUS LIKE 'Locked_connects';
--#
-- source: t/grant_user_lock_qa.test:788
SHOW GLOBAL STATUS LIKE 'LOCKED_Connects';
--#
-- source: t/grant_user_lock_qa.test:789
SHOW SESSION STATUS LIKE 'locked_connects';
--#
-- source: t/grant_user_lock_qa.test:792
DROP USER user4@localhost,user5@localhost,user6@localhost,user7@localhost,user8@localhost,
          u1@localhost, u2@localhost, u3@localhost, u4@localhost, u5@localhost,
          u6@localhost, u7@localhost, u8@localhost, u9@localhost, u10@localhost,
          u11@localhost, u12@localhost, u13@localhost, u14@localhost,
          u15@localhost, u16@localhost, u17@localhost, u18@localhost,
          u19@localhost, u20@localhost, u21@localhost,u22@localhost,u23@localhost;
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
-- source: t/greedy_optimizer.test:175
set optimizer_prune_level=0;
--#
-- source: t/greedy_optimizer.test:178
set optimizer_search_depth=0;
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
-- source: t/greedy_optimizer.test:209
set optimizer_search_depth=1;
--#
-- source: t/greedy_optimizer.test:239
set optimizer_search_depth=62;
--#
-- source: t/greedy_optimizer.test:270
set optimizer_prune_level=1;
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
-- source: t/greedy_optimizer.test:381
SET optimizer_search_depth = 3;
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
-- source: t/greedy_optimizer.test:433
SET optimizer_search_depth = DEFAULT;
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
-- source: t/greedy_optimizer.test:684
SHOW CREATE TABLE t10;
--#
-- source: t/greedy_optimizer.test:685
SHOW CREATE TABLE t100;
--#
-- source: t/greedy_optimizer.test:686
SHOW CREATE TABLE t10000;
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
-- source: t/greedy_optimizer.test:847
set optimizer_search_depth=3;
--#
-- source: t/greedy_optimizer.test:980
SET OPTIMIZER_SEARCH_DEPTH = DEFAULT;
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
-- source: t/greedy_search.test:280
ANALYZE TABLE models, subtypes, colors, heating, windows, fuels, transmissions, steerings, interiors, drives, wheels, engine, price_ranges, countries, brands;
--#
-- source: t/greedy_search.test:284
SET SESSION optimizer_search_depth = 25;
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
-- source: t/group_by.test:59
EXPLAIN FORMAT=tree SELECT t2.userid, MIN(t1.score) FROM t1, t2 WHERE t1.userID=t2.userID GROUP BY t2.userid;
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
-- source: t/group_by.test:127
lock tables t1 read,t2 write;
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
-- source: t/group_by.test:326
SET BIG_TABLES=1;
--#
-- source: t/group_by.test:328
SELECT a FROM t1 GROUP BY a ORDER BY a;
--#
-- source: t/group_by.test:330
SELECT a,count(*) FROM t1 GROUP BY a ORDER BY a;
--#
-- source: t/group_by.test:339
SET BIG_TABLES=0;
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
-- source: t/group_by.test:438
set big_tables=1;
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
-- source: t/group_by.test:721
set sql_mode=ANSI_QUOTES;
--#
-- source: t/group_by.test:725
set sql_mode=DEFAULT;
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
-- source: t/group_by.test:838
SET SQL_MODE = 'ONLY_FULL_GROUP_BY';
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
-- source: t/group_by.test:865
SET SQL_MODE = '';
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
-- source: t/group_by.test:918
SET SQL_MODE = DEFAULT;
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
-- source: t/group_by.test:964
SET @save_sql_mode=@@sql_mode;
--#
-- source: t/group_by.test:965
SET @@sql_mode='ONLY_FULL_GROUP_BY';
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
-- source: t/group_by.test:1068
SET sql_mode=@save_sql_mode;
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
-- source: t/group_by.test:1127
SHOW SESSION STATUS LIKE 'Sort_scan%';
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
-- source: t/group_by.test:1186
SHOW VARIABLES LIKE 'core_file';
--#
-- source: t/group_by.test:1188
SET @@core_file = off;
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
-- source: t/group_by.test:1255
SET @old_sql_mode = @@sql_mode;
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
-- source: t/group_by.test:1564
PREPARE stmt FROM '
SELECT 1 FROM t2
LEFT JOIN t1 ON NULL
GROUP BY t2.b, t1.a
HAVING a <> 2';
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
-- source: t/group_by.test:1984
CREATE ALGORITHM=MERGE VIEW view1 AS
  SELECT CONCAT( table1.col_varchar_nokey , table2.col_varchar_key ) AS
field1
  FROM
    t2 AS table1 JOIN t1 AS table2
    ON table2.col_varchar_nokey = table1.col_varchar_key 
       AND
       table2.col_varchar_key >= table1.col_varchar_nokey 
ORDER BY field1
;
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
-- source: t/group_by.test:2450
CREATE OR REPLACE ALGORITHM = MERGE VIEW v1 AS
 SELECT * FROM t1 WHERE cc = 'AUS' ORDER BY n;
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
-- source: t/group_by.test:2477
ANALYZE TABLE t0,t1;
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
-- source: t/group_by.test:2683
SET sql_mode = ANSI;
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
-- source: t/group_by.test:2830
EXPLAIN FORMAT=tree SELECT (SELECT a) AS col1, COUNT(DISTINCT b) FROM t GROUP BY -col1;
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
-- source: t/group_by.test:2874
ALTER TABLE t1 ADD UNIQUE INDEX (i,j);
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
-- source: t/group_by.test:2911
EXPLAIN FORMAT=tree SELECT f1, f1 + 1, COUNT(DISTINCT f2) AS x FROM t1 GROUP BY f1 ORDER BY x;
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
-- source: t/group_by_hypergraph.test:55
EXPLAIN FORMAT=TREE
 SELECT DISTINCT MIN(t2.x), t1.x
 FROM t t1 JOIN t t2 USING (x)
 GROUP BY t2.x;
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
-- source: t/group_by_hypergraph.test:85
EXPLAIN FORMAT=TREE SELECT a,c,d,sum(e) FROM t1 GROUP BY a,c,d WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:88
EXPLAIN FORMAT=TREE SELECT a,d,c,sum(e) FROM t1 GROUP BY a,d,c WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:91
EXPLAIN FORMAT=TREE SELECT c,a,d,sum(e) FROM t1 GROUP BY c,a,d WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:94
EXPLAIN FORMAT=TREE SELECT d,a,c,sum(e) FROM t1 GROUP BY d,a,c WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:97
EXPLAIN FORMAT=TREE SELECT c,d,b,sum(e) FROM t1 GROUP BY c,d,b WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:100
EXPLAIN FORMAT=TREE SELECT d,c,a,sum(e) FROM t1 GROUP BY d,c,a WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:103
EXPLAIN FORMAT=TREE SELECT b,a,sum(e) FROM t1 GROUP BY b,a WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:106
EXPLAIN FORMAT=TREE SELECT b,sum(e) FROM t1 GROUP BY b WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:112
EXPLAIN FORMAT=TREE SELECT c,sum(e) FROM t1 GROUP BY c WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:114
SELECT c,sum(e) FROM t1 GROUP BY c WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:117
EXPLAIN FORMAT=TREE SELECT c,d,sum(e) FROM t1 GROUP BY c,d WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:119
SELECT c,d,sum(e) FROM t1 GROUP BY c,d WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:122
EXPLAIN FORMAT=TREE SELECT c,d,a,sum(e) FROM t1 GROUP BY c,d,a WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:124
SELECT c,d,a,sum(e) FROM t1 GROUP BY c,d,a WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:127
EXPLAIN FORMAT=TREE SELECT c,d,a,b,sum(e) FROM t1 GROUP BY c,d,a,b WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:129
SELECT c,d,a,b,sum(e) FROM t1 GROUP BY c,d,a,b WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:135
EXPLAIN FORMAT=TREE SELECT a,sum(e) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:137
SELECT a,sum(e) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:140
EXPLAIN FORMAT=TREE SELECT a,b,sum(e) FROM t1 GROUP BY a,b WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:142
SELECT a,b,sum(e) FROM t1 GROUP BY a,b WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:146
EXPLAIN FORMAT=TREE SELECT d,a,c,sum(e) FROM t1 GROUP BY d,a,c;
--#
-- source: t/group_by_hypergraph.test:148
SELECT d,a,c,sum(e) FROM t1 GROUP BY d,a,c;
--#
-- source: t/group_by_hypergraph.test:152
EXPLAIN FORMAT=TREE SELECT a,d,c,sum(e) FROM t1 GROUP BY a,d,c;
--#
-- source: t/group_by_hypergraph.test:154
SELECT a,d,c,sum(e) FROM t1 GROUP BY a,d,c;
--#
-- source: t/group_by_hypergraph.test:158
EXPLAIN FORMAT=TREE SELECT b,a,sum(e) FROM t1 GROUP BY b,a;
--#
-- source: t/group_by_hypergraph.test:160
SELECT b,a,sum(e) FROM t1 GROUP BY b,a;
--#
-- source: t/group_by_hypergraph.test:164
EXPLAIN FORMAT=TREE SELECT a,c,e,sum(d) FROM t1 GROUP BY a,c,e;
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
-- source: t/group_by_hypergraph.test:207
EXPLAIN ANALYZE SELECT 1 FROM t1 GROUP BY a;
--#
-- source: t/group_by_hypergraph.test:211
EXPLAIN ANALYZE SELECT 1 FROM t1 GROUP BY c;
--#
-- source: t/group_by_hypergraph.test:215
EXPLAIN ANALYZE SELECT 1 FROM t1 GROUP BY d,c;
--#
-- source: t/group_by_hypergraph.test:219
EXPLAIN ANALYZE SELECT 1 FROM t1 GROUP BY d,a;
--#
-- source: t/group_by_hypergraph.test:223
EXPLAIN ANALYZE SELECT 1 FROM t1 GROUP BY c,d,a;
--#
-- source: t/group_by_hypergraph.test:230
EXPLAIN ANALYZE SELECT 1 FROM t1 GROUP BY d,a,c WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:237
EXPLAIN ANALYZE SELECT 1 FROM t1 GROUP BY c,d,a WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:244
EXPLAIN ANALYZE SELECT 1 FROM t1 GROUP BY c,a,d WITH ROLLUP;
--#
-- source: t/group_by_hypergraph.test:248
EXPLAIN ANALYZE SELECT 1 FROM t1 GROUP BY c,a;
--#
-- source: t/group_by_hypergraph.test:252
EXPLAIN ANALYZE SELECT 1 FROM t1 GROUP BY c,b;
--#
-- source: t/group_by_hypergraph.test:256
EXPLAIN ANALYZE SELECT 1 FROM t1 GROUP BY e,f;
--#
-- source: t/group_by_hypergraph.test:260
EXPLAIN ANALYZE SELECT 1 FROM t1 GROUP BY g,h,i,j,k,l;
--#
-- source: t/group_by_hypergraph.test:262
ANALYZE TABLE t1 UPDATE HISTOGRAM ON a,b,c,d,e,f,g,h,i;
--#
-- source: t/group_by_hypergraph.test:267
EXPLAIN ANALYZE SELECT 1 FROM t1 GROUP BY e;
--#
-- source: t/group_by_hypergraph.test:275
EXPLAIN ANALYZE SELECT 1 FROM t1 WHERE b>95 GROUP BY e,f;
--#
-- source: t/group_by_hypergraph.test:279
EXPLAIN ANALYZE SELECT 1 FROM t1 GROUP BY c+0,e+0;
--#
-- source: t/group_by_hypergraph.test:283
EXPLAIN ANALYZE SELECT 1 FROM t1 WHERE b>95 GROUP BY c+0,e+0;
--#
-- source: t/group_by_hypergraph.test:288
EXPLAIN ANALYZE SELECT 1 FROM t1 GROUP BY a,e,c+0;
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
-- source: t/group_by_hypergraph.test:298
ANALYZE TABLE t2 UPDATE HISTOGRAM ON c3;
--#
-- source: t/group_by_hypergraph.test:303
EXPLAIN ANALYZE SELECT 1 FROM t1,t2 GROUP BY c1;
--#
-- source: t/group_by_hypergraph.test:307
EXPLAIN ANALYZE SELECT 1 FROM t1,t2 GROUP BY c2;
--#
-- source: t/group_by_hypergraph.test:311
EXPLAIN ANALYZE SELECT 1 FROM t1,t2 GROUP BY c3;
--#
-- source: t/group_by_hypergraph.test:315
EXPLAIN ANALYZE SELECT 1 FROM t1,t2 GROUP BY a,c3;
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
-- source: t/group_by_hypergraph.test:354
EXPLAIN FORMAT=TREE SELECT DISTINCT * FROM t GROUP BY col1 + col2;
--#
-- source: t/group_by_hypergraph.test:369
create table tb1(id int , id2 int, primary key (id));
--#
-- source: t/group_by_hypergraph.test:370
insert into tb1 values (1, 10), (2, 11), (3, 12), (4, 10), (5, 11), (6, 12), (7, 10), (8, 11), (9, 12), (10, 10), (11, 11), (12, 12);
--#
-- source: t/group_by_hypergraph.test:371
analyze table tb1;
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
-- source: t/group_by_hypergraph.test:385
analyze table tb2;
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
-- source: t/group_by_hypergraph.test:507
EXPLAIN FORMAT=TREE select sql_small_result avg(id), JSON_ARRAYAGG(id) from tb1 t1 group by id2 ;
--#
-- source: t/group_by_hypergraph.test:509
EXPLAIN FORMAT=TREE select sql_small_result avg(id) from tb1 group by 'abcd';
--#
-- source: t/group_by_hypergraph.test:513
EXPLAIN FORMAT=TREE select sql_big_result avg(id) from tb1 t1 group by id2;
--#
-- source: t/group_by_hypergraph.test:518
EXPLAIN FORMAT=TREE select sql_small_result avg(id2) from tb1 t1 group by id;
--#
-- source: t/group_by_hypergraph.test:520
truncate tb1;
--#
-- source: t/group_by_hypergraph.test:523
EXPLAIN FORMAT=TREE select sql_small_result avg(id) from tb1 t1 group by id2;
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
-- source: t/group_by_type_bit.test:6
SET internal_tmp_mem_storage_engine='memory';
--#
-- source: t/group_by_type_bit.test:8
SET internal_tmp_mem_storage_engine='TempTable';
--#
-- source: t/group_by_type_bit.test:10
SET internal_tmp_mem_storage_engine=default;
--#
-- source: t/group_by_type_bit.test:11
SET SESSION big_tables=true;
--#
-- source: t/group_by_type_bit.test:13
SET SESSION big_tables=default;
--#
-- source: t/group_min_max_ext-debug.test:11
SET debug= '+d,bug30769515_QUERY_INTERRUPTED';
--#
-- source: t/group_min_max_ext-debug.test:13
SELECT a, b, MAX(d), MIN(d) FROM t
WHERE (a > 6) AND (c = 3 OR c = 40) AND
      (d = 11 OR d = 12)
GROUP BY a, b;
--#
-- source: t/group_min_max_ext-debug.test:17
SET debug= '-d,bug30769515_QUERY_INTERRUPTED';
--#
-- source: t/group_min_max_ext-debug.test:21
ALTER TABLE t DROP KEY k1;
