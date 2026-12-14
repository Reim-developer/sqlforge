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
-- source: suite/auth_sec/t/admin_channel_tls.test:238
SET SESSION admin_ssl_crlpath = 'gizmo';
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:240
SET SESSION admin_ssl_cipher = 'gizmo';
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:242
SET SESSION admin_tls_ciphersuites = 'gizmo';
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:244
SET SESSION admin_tls_version = 'gizmo';
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:247
SELECT COUNT(*) FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_admin';
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:259
SET @orig_admin_ssl_cert = @@global.admin_ssl_cert;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:260
SET @orig_admin_ssl_key = @@global.admin_ssl_key;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:262
SET @orig_ssl_ca = @@global.ssl_ca;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:263
SET @orig_ssl_cert = @@global.ssl_cert;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:264
SET @orig_ssl_key = @@global.ssl_key;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:268
SELECT COUNT(*) FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_admin' AND PROPERTY = 'Current_tls_cert' AND VALUE = @orig_admin_ssl_cert;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:269
SELECT COUNT(*) FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_admin' AND PROPERTY = 'Current_tls_key' AND VALUE = @orig_admin_ssl_key;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:271
SELECT COUNT(*) FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_main' AND PROPERTY = 'Current_tls_ca' AND VALUE = @orig_ssl_ca;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:272
SELECT COUNT(*) FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_main' AND PROPERTY = 'Current_tls_cert' AND VALUE = @orig_ssl_cert;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:273
SELECT COUNT(*) FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_main' AND PROPERTY = 'Current_tls_key' AND VALUE = @orig_ssl_key;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:284
SELECT COUNT(*) FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_admin' AND PROPERTY = 'current_tls_ca' AND VALUE = @orig_admin_ssl_ca;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:285
SELECT COUNT(*) FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_admin' AND PROPERTY = 'current_tls_cert' AND VALUE = @orig_admin_ssl_cert;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:286
SELECT COUNT(*) FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_admin' AND PROPERTY = 'current_tls_key' AND VALUE = @orig_admin_ssl_key;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:314
DROP USER admin_user;
--#
-- source: suite/auth_sec/t/anonymous_grants.test:5
create user ''@'localhost';
--#
-- source: suite/auth_sec/t/anonymous_grants.test:6
grant all privileges on *.* to ''@'localhost';
--#
-- source: suite/auth_sec/t/anonymous_grants.test:11
drop user ''@'localhost';
--#
-- source: suite/auth_sec/t/atomic_alter_roles.test:9
CREATE USER userX, userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_alter_roles.test:11
CREATE ROLE 'administrator', 'qa', 'developer', 'manager';
--#
-- source: suite/auth_sec/t/atomic_alter_roles.test:13
GRANT 'administrator', 'qa', 'developer', 'manager' to userX, userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_alter_roles.test:15
SELECT COUNT(*) FROM mysql.user;
--#
-- source: suite/auth_sec/t/atomic_alter_roles.test:17
SELECT COUNT(*) FROM mysql.default_roles;
--#
-- source: suite/auth_sec/t/atomic_alter_roles.test:27
SET DEFAULT ROLE 'administrator', 'qa' to userX, invalidUser;
--#
-- source: suite/auth_sec/t/atomic_alter_roles.test:42
SET DEFAULT ROLE administrator, qa to userX, userY;
--#
-- source: suite/auth_sec/t/atomic_alter_roles.test:61
SET DEFAULT ROLE ALL to userY, userZ, invalidUser;
--#
-- source: suite/auth_sec/t/atomic_alter_roles.test:76
SET DEFAULT ROLE ALL to userX, userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_alter_roles.test:94
SET DEFAULT ROLE NONE to userY, invalidUser;
--#
-- source: suite/auth_sec/t/atomic_alter_roles.test:107
SET DEFAULT ROLE NONE to userX, userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_alter_roles.test:125
DROP ROLE 'administrator', 'qa', 'developer', 'manager';
--#
-- source: suite/auth_sec/t/atomic_alter_roles.test:127
DROP USER userX, userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_alter_user.test:7
CALL mtr.add_suppression('Following users were specified in ALTER USER IF EXISTS');
--#
-- source: suite/auth_sec/t/atomic_alter_user.test:16
SELECT user, authentication_string FROM mysql.user;
--#
-- source: suite/auth_sec/t/atomic_alter_user.test:19
ALTER USER userX IDENTIFIED BY 'abcd',
           userY IDENTIFIED BY 'efgh',
           userZ IDENTIFIED BY 'ijkl';
--#
-- source: suite/auth_sec/t/atomic_alter_user.test:34
ALTER USER userW IDENTIFIED BY 'haha',
           userX IDENTIFIED BY '',
           userV IDENTIFIED BY 'haha';
--#
-- source: suite/auth_sec/t/atomic_alter_user.test:48
DELETE FROM mysql.user WHERE user LIKE 'userX';
--#
-- source: suite/auth_sec/t/atomic_alter_user.test:53
ALTER USER userY IDENTIFIED BY '',
           userX IDENTIFIED BY 'haha';
--#
-- source: suite/auth_sec/t/atomic_alter_user.test:78
SELECT user FROM mysql.user;
--#
-- source: suite/auth_sec/t/atomic_alter_user.test:85
DROP USER userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_alter_user.test:95
CALL mtr.add_suppression("Following users were specified in ALTER USER IF NOT EXISTS but they do not exist.");
--#
-- source: suite/auth_sec/t/atomic_alter_user.test:97
CREATE USER userX, userY;
--#
-- source: suite/auth_sec/t/atomic_alter_user.test:101
ALTER USER IF EXISTS userW IDENTIFIED BY 'abcd',
                     userX IDENTIFIED BY 'efgh',
                     userY IDENTIFIED BY 'ijkl',
                     userZ IDENTIFIED BY 'mnop';
--#
-- source: suite/auth_sec/t/atomic_alter_user.test:118
ALTER USER IF EXISTS userX IDENTIFIED BY 'abcd',
                     userY IDENTIFIED BY '';
--#
-- source: suite/auth_sec/t/atomic_alter_user.test:128
GRANT ALL ON *.* TO userY;
--#
-- source: suite/auth_sec/t/atomic_alter_user.test:132
ALTER USER IF EXISTS userY, userW PASSWORD EXPIRE;
--#
-- source: suite/auth_sec/t/atomic_alter_user.test:143
ALTER USER IF EXISTS userY IDENTIFIED BY 'abcd', userW IDENTIFIED BY 'haha';
--#
-- source: suite/auth_sec/t/atomic_alter_user.test:151
DROP USER userY;
--#
-- source: suite/auth_sec/t/atomic_create_role.test:11
CREATE USER userX;
--#
-- source: suite/auth_sec/t/atomic_create_role.test:12
CREATE ROLE roleX;
--#
-- source: suite/auth_sec/t/atomic_create_role.test:18
CREATE ROLE userZ, roleZ, userX, roleX;
--#
-- source: suite/auth_sec/t/atomic_create_role.test:21
SELECT user FROM mysql.user WHERE user LIKE 'user%';
--#
-- source: suite/auth_sec/t/atomic_create_role.test:22
SELECT user FROM mysql.user WHERE user LIKE 'role%';
--#
-- source: suite/auth_sec/t/atomic_create_role.test:32
CREATE ROLE roleZ, roleA;
--#
-- source: suite/auth_sec/t/atomic_create_role.test:40
DROP USER userX;
--#
-- source: suite/auth_sec/t/atomic_create_role.test:41
DROP ROLE roleX, roleZ, roleA;
--#
-- source: suite/auth_sec/t/atomic_create_role.test:55
CREATE ROLE IF NOT EXISTS roleX, roleY, roleZ;
--#
-- source: suite/auth_sec/t/atomic_create_role.test:71
DROP ROLE roleX, roleY, roleZ;
--#
-- source: suite/auth_sec/t/atomic_create_user.test:15
CREATE USER userY, userZ, userX;
--#
-- source: suite/auth_sec/t/atomic_create_user.test:28
CREATE USER userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_create_user.test:38
CREATE USER ''@localhost,
            userA IDENTIFIED BY 'abcd'
            PASSWORD EXPIRE;
--#
-- source: suite/auth_sec/t/atomic_create_user.test:43
CREATE USER ''@'' PASSWORD EXPIRE;
--#
-- source: suite/auth_sec/t/atomic_create_user.test:70
CREATE TABLE mysql.tmp_user LIKE mysql.user;
--#
-- source: suite/auth_sec/t/atomic_create_user.test:71
INSERT INTO mysql.tmp_user SELECT * FROM mysql.user WHERE user LIKE 'userX';
--#
-- source: suite/auth_sec/t/atomic_create_user.test:72
UPDATE mysql.tmp_user SET user='userW' WHERE user LIKE 'userX';
--#
-- source: suite/auth_sec/t/atomic_create_user.test:73
INSERT INTO mysql.user SELECT * FROM mysql.tmp_user;
--#
-- source: suite/auth_sec/t/atomic_create_user.test:74
DROP TABLE mysql.tmp_user;
--#
-- source: suite/auth_sec/t/atomic_create_user.test:82
CREATE USER userW IDENTIFIED BY 'abcd', userV IDENTIFIED BY 'haha';
--#
-- source: suite/auth_sec/t/atomic_create_user.test:93
DROP USER userW, userX, userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_create_user.test:103
CALL mtr.add_suppression("Following users were specified in CREATE USER IF NOT EXISTS but they already exist.");
--#
-- source: suite/auth_sec/t/atomic_create_user.test:109
CREATE USER IF NOT EXISTS userX, userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_create_user.test:128
CREATE USER IF NOT EXISTS ''@'' PASSWORD EXPIRE;
--#
-- source: suite/auth_sec/t/atomic_create_user.test:131
CREATE USER IF NOT EXISTS ''@localhost PASSWORD EXPIRE;
--#
-- source: suite/auth_sec/t/atomic_create_user.test:167
CREATE USER IF NOT EXISTS userW IDENTIFIED BY 'abcd',
                          userV IDENTIFIED BY 'haha';
--#
-- source: suite/auth_sec/t/atomic_create_user.test:176
DROP USER userV, userW, userX, userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_create_user.test:186
CREATE ROLE 'roleX', 'roleY', 'roleZ';
--#
-- source: suite/auth_sec/t/atomic_create_user.test:191
CREATE USER userY, userZ, userX DEFAULT ROLE 'roleX';
--#
-- source: suite/auth_sec/t/atomic_create_user.test:194
SELECT user FROM mysql.default_roles where user LIKE 'user%';
--#
-- source: suite/auth_sec/t/atomic_create_user.test:203
CREATE USER userY, userZ DEFAULT ROLE 'roleX', 'roleY';
--#
-- source: suite/auth_sec/t/atomic_create_user.test:220
SELECT user FROM mysql.default_roles WHERE user LIKE 'user%';
--#
-- source: suite/auth_sec/t/atomic_drop_role.test:11
CREATE ROLE roleX, roleY, roleZ;
--#
-- source: suite/auth_sec/t/atomic_drop_role.test:16
DROP ROLE roleX, roleY;
--#
-- source: suite/auth_sec/t/atomic_drop_role.test:28
DROP ROLE roleZ, roleX;
--#
-- source: suite/auth_sec/t/atomic_drop_role.test:38
DROP ROLE roleZ;
--#
-- source: suite/auth_sec/t/atomic_drop_role.test:52
DROP ROLE IF EXISTS roleX, roleY, roleZ;
--#
-- source: suite/auth_sec/t/atomic_drop_user.test:13
DROP USER userZ;
--#
-- source: suite/auth_sec/t/atomic_drop_user.test:17
SELECT user from mysql.user WHERE user LIKE 'user%';
--#
-- source: suite/auth_sec/t/atomic_drop_user.test:31
DELETE FROM mysql.user WHERE user LIKE 'userY';
--#
-- source: suite/auth_sec/t/atomic_drop_user.test:36
DROP USER userX, userY;
--#
-- source: suite/auth_sec/t/atomic_drop_user.test:56
DROP USER IF EXISTS userX, userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:15
SHOW GRANTS FOR userX;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:16
SHOW GRANTS FOR userY;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:17
SHOW GRANTS FOR userZ;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:21
GRANT SUPER ON *.* TO userX, userY, userA;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:28
SELECT user, Super_priv FROM mysql.user WHERE user like 'user%';
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:38
CREATE USER userW IDENTIFIED BY 'abcd';
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:39
UPDATE mysql.user SET plugin="" WHERE user like 'userW';
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:47
GRANT SUPER ON *.* TO userX, userW, userY;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:62
UPDATE mysql.user SET plugin="caching_sha2_password" WHERE user like 'userW';
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:69
CREATE USER userSUPER;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:70
GRANT SUPER ON *.* TO userSUPER WITH GRANT OPTION;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:76
GRANT SUPER ON *.* TO userX, userY, userA , userB;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:93
GRANT SUPER ON *.* TO userX, userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:105
DROP USER userW, userX, userY, userZ, userSUPER;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:121
GRANT INSERT ON mysql.* TO userX;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:131
GRANT SELECT ON mysql.* TO userX, userY, userA;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:138
SELECT user, db, Insert_priv, Select_priv FROM mysql.db WHERE user like 'user%';
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:157
GRANT SELECT ON mysql.* TO userX, userW, userY;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:178
CREATE USER userSELECT;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:179
GRANT SELECT ON mysql.* TO userSELECT WITH GRANT OPTION;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:186
GRANT SELECT ON mysql.* TO userX, userY, userA , userB;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:204
GRANT SELECT ON mysql.* TO userX, userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:220
GRANT SUPER ON mysql.* TO userX, userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:234
DROP USER userW, userX, userY, userZ, userSELECT;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:245
CREATE USER proxied;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:255
GRANT PROXY ON proxied TO userX, userY, userA;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:279
GRANT PROXY ON proxied TO userX, userW, userY;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:299
CREATE USER userPROXY;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:303
GRANT PROXY ON proxied TO userPROXY WITH GRANT OPTION;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:308
GRANT PROXY ON proxied TO userX, userY, userA, userB;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:324
GRANT PROXY ON proxied TO userX, userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:335
DROP USER proxied, userW, userX, userY, userZ, userPROXY;
--#
-- source: suite/auth_sec/t/atomic_grant_role.test:17
GRANT roleX, roleY TO userX, userY;
--#
-- source: suite/auth_sec/t/atomic_grant_role.test:20
SELECT FROM_USER, TO_USER FROM mysql.role_edges;
--#
-- source: suite/auth_sec/t/atomic_grant_role.test:29
GRANT roleZ, roleA TO userX, userY;
--#
-- source: suite/auth_sec/t/atomic_grant_role.test:32
GRANT roleZ TO userX, userA;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:13
SELECT user, authentication_string FROM mysql.user WHERE user like 'user%';
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:17
RENAME USER userX TO userA, userY TO userB, userZ TO userC;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:28
RENAME USER userA TO userX, user_ne1 TO user_ne2, userC TO userZ;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:40
INSERT INTO mysql.tmp_user SELECT * FROM mysql.user WHERE user LIKE 'userC';
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:41
UPDATE mysql.tmp_user SET user='userZ' WHERE user LIKE 'userC';
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:52
RENAME USER userA TO userX, userB TO userY, userC TO userZ;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:67
RENAME USER userA TO userX, userB TO userX;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:78
RENAME USER userA TO userX, userB TO userA, userZ TO userB, userC TO userZ;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:87
DROP USER userA, userB, userX, userZ;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:93
call mtr.add_suppression('.*does not support system tables.*');
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:94
call mtr.add_suppression('.*Column count of mysql.user is wrong.*');
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:97
RENAME TABLE mysql.user TO mysql.user_bak;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:98
CREATE TABLE mysql.user(dummy INT) ENGINE=MyISAM;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:102
RENAME TABLE mysql.user_bak TO mysql.user;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:109
CREATE USER a;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:110
GRANT CREATE USER ON *.* TO a;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:112
SELECT user(), current_user();
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:113
RENAME USER a TO b;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:118
DROP USER b;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:124
RENAME USER a TO b, b TO c;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:129
DROP USER c;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:135
RENAME USER a TO b, b TO c, c TO a;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:140
DROP USER a;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:146
RENAME USER a TO a@1;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:151
DROP USER a@1;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:157
RENAME USER a TO b@1;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:162
DROP USER b@1;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:165
CREATE USER ''@'localhost';
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:166
GRANT CREATE USER ON *.* TO ''@'localhost';
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:170
RENAME USER ''@'localhost' TO a;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:11
CREATE USER userX, userY, userA;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:14
GRANT SUPER ON *.* TO userX, userA;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:15
GRANT SELECT ON db1.* TO userX, userA;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:16
GRANT PROXY ON userY TO userX, userA;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:26
REVOKE SUPER ON *.* FROM useX, userZ;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:29
REVOKE SELECT ON db1.* FROM userX, userZ;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:32
REVOKE PROXY ON userY FROM userX, userZ;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:51
REVOKE SELECT ON db1.* FROM userY;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:54
REVOKE PROXY ON userX FROM userY;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:69
REVOKE SUPER ON *.* FROM userX, userA;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:75
REVOKE SELECT ON db1.* FROM userX, userA;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:81
REVOKE PROXY ON userY FROM userX, userA;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:89
DROP USER userX, userY, userA;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:100
CREATE TABLE db1.table1(c1 int, c2 int, c3 int);
--#
-- source: suite/auth_sec/t/atomic_revokes.test:102
GRANT SELECT ON db1.table1 TO userX, userA;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:103
GRANT INSERT(c1, c2) ON db1.table1 TO userX, userA;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:113
REVOKE SELECT ON db1.table1 FROM userX, userZ;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:116
REVOKE INSERT(c1, c2) ON db1.table1 FROM userX, userZ;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:132
REVOKE SELECT ON db1.table1 FROM userX, userY;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:135
REVOKE INSERT(c1, c2) ON db1.table1 FROM userX, userY;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:150
REVOKE SELECT ON db1.table1 FROM userX, userA;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:156
REVOKE INSERT(c1, c2) ON db1.table1 FROM userX, userA;
--#
-- source: suite/auth_sec/t/atomic_revokes.test:165
DROP TABLE db1.table1;
--#
-- source: suite/auth_sec/t/atomic_table_column_grants.test:17
GRANT SELECT ON db1.table1 TO userX, userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_table_column_grants.test:29
GRANT INSERT , UPDATE ON db1.table1 TO userX, userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_table_column_grants.test:42
CREATE USER userA, userB;
--#
-- source: suite/auth_sec/t/atomic_table_column_grants.test:43
GRANT SELECT ON db1.table1 to userX WITH GRANT OPTION;
--#
-- source: suite/auth_sec/t/atomic_table_column_grants.test:48
SHOW GRANTS FOR userA;
--#
-- source: suite/auth_sec/t/atomic_table_column_grants.test:49
SHOW GRANTS FOR userB;
--#
-- source: suite/auth_sec/t/atomic_table_column_grants.test:55
GRANT SELECT ON db1.table1 TO userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_table_column_grants.test:59
GRANT SELECT ON db1.table1 TO userA, userB, userC;
--#
-- source: suite/auth_sec/t/atomic_table_column_grants.test:76
DROP USER userX, userY, userZ, userA, userB;
--#
-- source: suite/auth_sec/t/atomic_table_column_grants.test:92
GRANT SELECT(c1, c2) ON db1.table1 TO userX, userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_table_column_grants.test:104
GRANT INSERT(c1, c3), UPDATE(c2, c3) ON db1.table1 TO userX, userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_table_column_grants.test:118
GRANT SELECT(c1, c3) ON db1.table1 to userX WITH GRANT OPTION;
--#
-- source: suite/auth_sec/t/atomic_table_column_grants.test:130
GRANT SELECT(c1) ON db1.table1 TO userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_table_column_grants.test:134
GRANT SELECT(c1) ON db1.table1 TO userA, userB, userC;
--#
-- source: suite/auth_sec/t/atomic_table_column_grants.test:179
GRANT INSERT(c1, c3) , UPDATE ON db1.table1 TO userX, userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_table_column_grants.test:193
GRANT SELECT(c1, c3), INSERT ON db1.table1 to userX WITH GRANT OPTION;
--#
-- source: suite/auth_sec/t/atomic_table_column_grants.test:205
GRANT SELECT(c1), INSERT ON db1.table1 TO userY, userZ;
--#
-- source: suite/auth_sec/t/atomic_table_column_grants.test:209
GRANT SELECT(c1), INSERT ON db1.table1 TO userA, userB, userC;
--#
-- source: suite/auth_sec/t/chained_ssl_certificates.test:41
CREATE USER 'user1'@'%' REQUIRE SSL;
--#
-- source: suite/auth_sec/t/chained_ssl_certificates.test:78
DROP USER 'user1';
--#
-- source: suite/auth_sec/t/ciphers_configuration_at_startup.test:7
CALL mtr.add_suppression("Value for option .* contains cipher .* that is blocked.");
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:15
CREATE USER arthurdent@localhost;
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:16
GRANT SERVICE_CONNECTION_ADMIN ON *.* TO arthurdent@localhost;
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:17
CREATE DATABASE cipher_data;
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:18
CREATE TABLE cipher_data.acceptable(ciphers JSON);
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:19
CREATE TABLE cipher_data.blocked(ciphers JSON);
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:46
INSERT INTO cipher_data.acceptable VALUES ('["ECDHE-RSA-AES128-GCM-SHA256",
                                             "ECDHE-RSA-AES256-GCM-SHA384",
                                             "DHE-RSA-AES128-GCM-SHA256",
                                             "DHE-RSA-AES256-GCM-SHA384"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:50
INSERT INTO cipher_data.blocked VALUES ('["ECDHE-RSA-AES128-SHA256",
                                          "ECDHE-RSA-AES256-SHA384",
                                          "DHE-RSA-AES256-SHA256",
                                          "DHE-RSA-AES128-SHA256",
                                          "DHE-RSA-AES128-SHA",
                                          "DHE-RSA-AES256-SHA",
                                          "DHE-RSA-CAMELLIA256-SHA",
                                          "DHE-RSA-CAMELLIA128-SHA",
                                          "AES128-GCM-SHA256",
                                          "AES256-GCM-SHA384",
                                          "AES128-SHA256",
                                          "AES256-SHA256",
                                          "AES128-SHA",
                                          "AES256-SHA",
                                          "CAMELLIA256-SHA",
                                          "CAMELLIA128-SHA",
                                          "AECDH-NULL-SHA",
                                          "ECDHE-RSA-NULL-SHA",
                                          "ECDHE-ECDSA-NULL-SHA",
                                          "GOST94-NULL-GOST94",
                                          "GOST2001-GOST89-GOST89",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "NULL-SHA256",
                                          "NULL-SHA",
                                          "NULL-MD5",
                                          "AECDH-AES256-SHA",
                                          "ADH-AES256-GCM-SHA384",
                                          "ADH-AES256-SHA256",
                                          "ADH-AES256-SHA",
                                          "ADH-CAMELLIA256-SHA256",
                                          "ADH-CAMELLIA256-SHA",
                                          "AECDH-AES128-SHA",
                                          "ADH-AES128-GCM-SHA256",
                                          "ADH-AES128-SHA256",
                                          "ADH-AES128-SHA",
                                          "ADH-CAMELLIA128-SHA256",
                                          "AADH-CAMELLIA128-SHA",
                                          "AECDH-RC4-SHA",
                                          "ADH-RC4-MD5",
                                          "AECDH-DES-CBC3-SHA",
                                          "ADH-DES-CBC3-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-DES-CBC-SHA",
                                          "EXP-DH-DSS-DES-CBC-SHA",
                                          "EXP-DH-RSA-DES-CBC-SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP-KRB5-DES-CBC-SHA",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP-KRB5-RC4-SHA",
                                          "EXP-KRB5-DES-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-MD5",
                                          "EXP-KRB5-RC4-MD5",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "TLS_RSA_EXPORT_WITH_DES40_CBC_SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP1024-DES-CBC-SHA",
                                          "EXP1024-RC4-SHA",
                                          "EXP1024-RC4-MD5",
                                          "EXP1024-RC2-CBC-MD5",
                                          "EXP1024-DHE-DSS-DES-CBC-SHA",
                                          "EXP1024-DHE-DSS-RC4-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-RC2-MD5",
                                          "EDH-RSA-DES-CBC-SHA",
                                          "EDH-DSS-DES-CBC-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "DES-CBC-SHA",
                                          "ADH-RC4-MD5",
                                          "RC4-MD5",
                                          "NULL-MD5",
                                          "ECDHE-RSA-RC4-SHA",
                                          "ECDHE-ECDSA-RC4-SHA",
                                          "AECDH-RC4-SHA",
                                          "ECDH-RSA-RC4-SHA",
                                          "ECDH-ECDSA-RC4-SHA",
                                          "RC4-SHA",
                                          "AECDH-NULL-SHA",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "PSK-AES256-CBC-SHA",
                                          "PSK-AES128-CBC-SHA",
                                          "PSK-3DES-EDE-CBC-SHA",
                                          "PSK-RC4-SHA",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP1024-RC2-CBC-MD5",
                                          "RC2-CBC-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "DH-RSA-AES128-SHA256",
                                          "DH-RSA-AES256-SHA256",
                                          "DH-DSS-AES128-SHA256",
                                          "DH-DSS-AES128-SHA",
                                          "DH-DSS-AES256-SHA",
                                          "DH-DSS-AES256-SHA256",
                                          "DH-RSA-AES128-SHA",
                                          "DH-RSA-AES256-SHA",
                                          "DH-DSS-AES128-GCM-SHA256",
                                          "DH-DSS-AES256-GCM-SHA384",
                                          "DH-RSA-AES128-GCM-SHA256",
                                          "DH-RSA-AES256-GCM-SHA384",
                                          "DH-DSS-DES-CBC3-SHA",
                                          "DH-RSA-DES-CBC3-SHA",
                                          "EDH-DSS-DES-CBC3-SHA",
                                          "EDH-RSA-DES-CBC3-SHA",
                                          "ECDH-RSA-DES-CBC3-SHA",
                                          "ECDH-ECDSA-DES-CBC3-SHA",
                                          "ECDHE-RSA-DES-CBC3-SHA",
                                          "ECDHE-ECDSA-DES-CBC3-SHA",
                                          "DES-CBC3-SHA"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:194
TRUNCATE TABLE cipher_data.acceptable;
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:195
TRUNCATE TABLE cipher_data.blocked;
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:196
INSERT INTO cipher_data.acceptable VALUES ('["ECDHE-ECDSA-AES128-GCM-SHA256",
                                             "ECDHE-ECDSA-AES256-GCM-SHA384"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:198
INSERT INTO cipher_data.blocked VALUES ('["ECDHE-ECDSA-AES128-SHA256",
                                          "ECDHE-ECDSA-AES256-SHA384",
                                          "ECDHE-ECDSA-AES128-SHA",
                                          "ECDHE-ECDSA-AES256-SHA",
                                          "ECDH-ECDSA-AES128-SHA256",
                                          "ECDH-ECDSA-AES256-SHA384",
                                          "ECDH-ECDSA-AES128-SHA",
                                          "ECDH-ECDSA-AES256-SHA",
                                          "ECDH-ECDSA-AES128-GCM-SHA256",
                                          "ECDH-ECDSA-AES256-GCM-SHA384",
                                          "AECDH-NULL-SHA",
                                          "ECDHE-RSA-NULL-SHA",
                                          "ECDHE-ECDSA-NULL-SHA",
                                          "GOST94-NULL-GOST94",
                                          "GOST2001-GOST89-GOST89",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "NULL-SHA256",
                                          "NULL-SHA",
                                          "NULL-MD5",
                                          "AECDH-AES256-SHA",
                                          "ADH-AES256-GCM-SHA384",
                                          "ADH-AES256-SHA256",
                                          "ADH-AES256-SHA",
                                          "ADH-CAMELLIA256-SHA256",
                                          "ADH-CAMELLIA256-SHA",
                                          "AECDH-AES128-SHA",
                                          "ADH-AES128-GCM-SHA256",
                                          "ADH-AES128-SHA256",
                                          "ADH-AES128-SHA",
                                          "ADH-CAMELLIA128-SHA256",
                                          "AADH-CAMELLIA128-SHA",
                                          "AECDH-RC4-SHA",
                                          "ADH-RC4-MD5",
                                          "AECDH-DES-CBC3-SHA",
                                          "ADH-DES-CBC3-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-DES-CBC-SHA",
                                          "EXP-DH-DSS-DES-CBC-SHA",
                                          "EXP-DH-RSA-DES-CBC-SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP-KRB5-DES-CBC-SHA",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP-KRB5-RC4-SHA",
                                          "EXP-KRB5-DES-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-MD5",
                                          "EXP-KRB5-RC4-MD5",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "TLS_RSA_EXPORT_WITH_DES40_CBC_SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP1024-DES-CBC-SHA",
                                          "EXP1024-RC4-SHA",
                                          "EXP1024-RC4-MD5",
                                          "EXP1024-RC2-CBC-MD5",
                                          "EXP1024-DHE-DSS-DES-CBC-SHA",
                                          "EXP1024-DHE-DSS-RC4-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-RC2-MD5",
                                          "EDH-RSA-DES-CBC-SHA",
                                          "EDH-DSS-DES-CBC-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "DES-CBC-SHA",
                                          "ADH-RC4-MD5",
                                          "RC4-MD5",
                                          "NULL-MD5",
                                          "ECDHE-RSA-RC4-SHA",
                                          "ECDHE-ECDSA-RC4-SHA",
                                          "AECDH-RC4-SHA",
                                          "ECDH-RSA-RC4-SHA",
                                          "ECDH-ECDSA-RC4-SHA",
                                          "RC4-SHA",
                                          "AECDH-NULL-SHA",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "PSK-AES256-CBC-SHA",
                                          "PSK-AES128-CBC-SHA",
                                          "PSK-3DES-EDE-CBC-SHA",
                                          "PSK-RC4-SHA",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP1024-RC2-CBC-MD5",
                                          "RC2-CBC-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "DH-RSA-AES128-SHA256",
                                          "DH-RSA-AES256-SHA256",
                                          "DH-DSS-AES128-SHA256",
                                          "DH-DSS-AES128-SHA",
                                          "DH-DSS-AES256-SHA",
                                          "DH-DSS-AES256-SHA256",
                                          "DH-RSA-AES128-SHA",
                                          "DH-RSA-AES256-SHA",
                                          "DH-DSS-AES128-GCM-SHA256",
                                          "DH-DSS-AES256-GCM-SHA384",
                                          "DH-RSA-AES128-GCM-SHA256",
                                          "DH-RSA-AES256-GCM-SHA384",
                                          "DH-DSS-DES-CBC3-SHA",
                                          "DH-RSA-DES-CBC3-SHA",
                                          "EDH-DSS-DES-CBC3-SHA",
                                          "EDH-RSA-DES-CBC3-SHA",
                                          "ECDH-RSA-DES-CBC3-SHA",
                                          "ECDH-ECDSA-DES-CBC3-SHA",
                                          "ECDHE-RSA-DES-CBC3-SHA",
                                          "ECDHE-ECDSA-DES-CBC3-SHA",
                                          "DES-CBC3-SHA"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:338
INSERT INTO cipher_data.blocked VALUES ('["ECDH-RSA-AES128-SHA256",
                                          "ECDH-RSA-AES256-SHA384",
                                          "ECDH-RSA-AES128-SHA",
                                          "ECDH-RSA-AES256-SHA",
                                          "ECDH-RSA-AES128-GCM-SHA256",
                                          "ECDH-RSA-AES256-GCM-SHA384",
                                          "AECDH-NULL-SHA",
                                          "ECDHE-RSA-NULL-SHA",
                                          "ECDHE-ECDSA-NULL-SHA",
                                          "GOST94-NULL-GOST94",
                                          "GOST2001-GOST89-GOST89",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "NULL-SHA256",
                                          "NULL-SHA",
                                          "NULL-MD5",
                                          "AECDH-AES256-SHA",
                                          "ADH-AES256-GCM-SHA384",
                                          "ADH-AES256-SHA256",
                                          "ADH-AES256-SHA",
                                          "ADH-CAMELLIA256-SHA256",
                                          "ADH-CAMELLIA256-SHA",
                                          "AECDH-AES128-SHA",
                                          "ADH-AES128-GCM-SHA256",
                                          "ADH-AES128-SHA256",
                                          "ADH-AES128-SHA",
                                          "ADH-CAMELLIA128-SHA256",
                                          "AADH-CAMELLIA128-SHA",
                                          "AECDH-RC4-SHA",
                                          "ADH-RC4-MD5",
                                          "AECDH-DES-CBC3-SHA",
                                          "ADH-DES-CBC3-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-DES-CBC-SHA",
                                          "EXP-DH-DSS-DES-CBC-SHA",
                                          "EXP-DH-RSA-DES-CBC-SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP-KRB5-DES-CBC-SHA",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP-KRB5-RC4-SHA",
                                          "EXP-KRB5-DES-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-MD5",
                                          "EXP-KRB5-RC4-MD5",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "TLS_RSA_EXPORT_WITH_DES40_CBC_SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP1024-DES-CBC-SHA",
                                          "EXP1024-RC4-SHA",
                                          "EXP1024-RC4-MD5",
                                          "EXP1024-RC2-CBC-MD5",
                                          "EXP1024-DHE-DSS-DES-CBC-SHA",
                                          "EXP1024-DHE-DSS-RC4-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-RC2-MD5",
                                          "EDH-RSA-DES-CBC-SHA",
                                          "EDH-DSS-DES-CBC-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "DES-CBC-SHA",
                                          "ADH-RC4-MD5",
                                          "RC4-MD5",
                                          "NULL-MD5",
                                          "ECDHE-RSA-RC4-SHA",
                                          "ECDHE-ECDSA-RC4-SHA",
                                          "AECDH-RC4-SHA",
                                          "ECDH-RSA-RC4-SHA",
                                          "ECDH-ECDSA-RC4-SHA",
                                          "RC4-SHA",
                                          "AECDH-NULL-SHA",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "PSK-AES256-CBC-SHA",
                                          "PSK-AES128-CBC-SHA",
                                          "PSK-3DES-EDE-CBC-SHA",
                                          "PSK-RC4-SHA",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP1024-RC2-CBC-MD5",
                                          "RC2-CBC-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "DH-RSA-AES128-SHA256",
                                          "DH-RSA-AES256-SHA256",
                                          "DH-DSS-AES128-SHA256",
                                          "DH-DSS-AES128-SHA",
                                          "DH-DSS-AES256-SHA",
                                          "DH-DSS-AES256-SHA256",
                                          "DH-RSA-AES128-SHA",
                                          "DH-RSA-AES256-SHA",
                                          "DH-DSS-AES128-GCM-SHA256",
                                          "DH-DSS-AES256-GCM-SHA384",
                                          "DH-RSA-AES128-GCM-SHA256",
                                          "DH-RSA-AES256-GCM-SHA384",
                                          "DH-DSS-DES-CBC3-SHA",
                                          "DH-RSA-DES-CBC3-SHA",
                                          "EDH-DSS-DES-CBC3-SHA",
                                          "EDH-RSA-DES-CBC3-SHA",
                                          "ECDH-RSA-DES-CBC3-SHA",
                                          "ECDH-ECDSA-DES-CBC3-SHA",
                                          "ECDHE-RSA-DES-CBC3-SHA",
                                          "ECDHE-ECDSA-DES-CBC3-SHA",
                                          "DES-CBC3-SHA"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:457
DROP DATABASE cipher_data;
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:458
DROP USER arthurdent@localhost;
--#
-- source: suite/auth_sec/t/ciphers_tlsv13.test:47
INSERT INTO cipher_data.acceptable VALUES ('["ECDHE-RSA-AES128-GCM-SHA256",
                                             "ECDHE-RSA-AES256-GCM-SHA384",
                                             "ECDHE-RSA-CHACHA20-POLY1305",
                                             "DHE-RSA-AES128-GCM-SHA256",
                                             "DHE-RSA-AES256-GCM-SHA384",
                                             "DHE-RSA-AES256-CCM",
                                             "DHE-RSA-AES128-CCM",
                                             "DHE-RSA-CHACHA20-POLY1305"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv13.test:55
INSERT INTO cipher_data.blocked VALUES ('["DHE-RSA-AES256-CCM8",
                                          "DHE-RSA-AES128-CCM8",
                                          "ECDHE-RSA-AES128-SHA256",
                                          "ECDHE-RSA-AES256-SHA384",
                                          "DHE-RSA-AES256-SHA256",
                                          "DHE-RSA-AES128-SHA256",
                                          "DHE-RSA-CAMELLIA256-SHA256",
                                          "DHE-RSA-CAMELLIA128-SHA256",
                                          "DHE-RSA-AES128-SHA",
                                          "DHE-RSA-AES256-SHA",
                                          "DHE-RSA-CAMELLIA256-SHA",
                                          "DHE-RSA-CAMELLIA128-SHA",
                                          "AES128-GCM-SHA256",
                                          "AES128-CCM",
                                          "AES128-CCM8",
                                          "AES256-GCM-SHA384",
                                          "AES256-CCM",
                                          "AES256-CCM8",
                                          "AES128-SHA256",
                                          "AES256-SHA256",
                                          "AES128-SHA",
                                          "AES256-SHA",
                                          "CAMELLIA256-SHA",
                                          "CAMELLIA128-SHA",
                                          "AECDH-NULL-SHA",
                                          "ECDHE-RSA-NULL-SHA",
                                          "ECDHE-ECDSA-NULL-SHA",
                                          "GOST94-NULL-GOST94",
                                          "GOST2001-GOST89-GOST89",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "NULL-SHA256",
                                          "NULL-SHA",
                                          "NULL-MD5",
                                          "AECDH-AES256-SHA",
                                          "ADH-AES256-GCM-SHA384",
                                          "ADH-AES256-SHA256",
                                          "ADH-AES256-SHA",
                                          "ADH-CAMELLIA256-SHA256",
                                          "ADH-CAMELLIA256-SHA",
                                          "AECDH-AES128-SHA",
                                          "ADH-AES128-GCM-SHA256",
                                          "ADH-AES128-SHA256",
                                          "ADH-AES128-SHA",
                                          "ADH-CAMELLIA128-SHA256",
                                          "AADH-CAMELLIA128-SHA",
                                          "AECDH-RC4-SHA",
                                          "ADH-RC4-MD5",
                                          "AECDH-DES-CBC3-SHA",
                                          "ADH-DES-CBC3-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-DES-CBC-SHA",
                                          "EXP-DH-DSS-DES-CBC-SHA",
                                          "EXP-DH-RSA-DES-CBC-SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP-KRB5-DES-CBC-SHA",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP-KRB5-RC4-SHA",
                                          "EXP-KRB5-DES-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-MD5",
                                          "EXP-KRB5-RC4-MD5",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "TLS_RSA_EXPORT_WITH_DES40_CBC_SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP1024-DES-CBC-SHA",
                                          "EXP1024-RC4-SHA",
                                          "EXP1024-RC4-MD5",
                                          "EXP1024-RC2-CBC-MD5",
                                          "EXP1024-DHE-DSS-DES-CBC-SHA",
                                          "EXP1024-DHE-DSS-RC4-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-RC2-MD5",
                                          "EDH-RSA-DES-CBC-SHA",
                                          "EDH-DSS-DES-CBC-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "DES-CBC-SHA",
                                          "ADH-RC4-MD5",
                                          "RC4-MD5",
                                          "NULL-MD5",
                                          "ECDHE-RSA-RC4-SHA",
                                          "ECDHE-ECDSA-RC4-SHA",
                                          "AECDH-RC4-SHA",
                                          "ECDH-RSA-RC4-SHA",
                                          "ECDH-ECDSA-RC4-SHA",
                                          "RC4-SHA",
                                          "AECDH-NULL-SHA",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "PSK-AES256-CBC-SHA",
                                          "PSK-AES128-CBC-SHA",
                                          "PSK-3DES-EDE-CBC-SHA",
                                          "PSK-RC4-SHA",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP1024-RC2-CBC-MD5",
                                          "RC2-CBC-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "DH-RSA-AES128-SHA256",
                                          "DH-RSA-AES256-SHA256",
                                          "DH-DSS-AES128-SHA256",
                                          "DH-DSS-AES128-SHA",
                                          "DH-DSS-AES256-SHA",
                                          "DH-DSS-AES256-SHA256",
                                          "DH-RSA-AES128-SHA",
                                          "DH-RSA-AES256-SHA",
                                          "DH-DSS-AES128-GCM-SHA256",
                                          "DH-DSS-AES256-GCM-SHA384",
                                          "DH-RSA-AES128-GCM-SHA256",
                                          "DH-RSA-AES256-GCM-SHA384",
                                          "DH-DSS-DES-CBC3-SHA",
                                          "DH-RSA-DES-CBC3-SHA",
                                          "EDH-DSS-DES-CBC3-SHA",
                                          "EDH-RSA-DES-CBC3-SHA",
                                          "ECDH-RSA-DES-CBC3-SHA",
                                          "ECDH-ECDSA-DES-CBC3-SHA",
                                          "ECDHE-RSA-DES-CBC3-SHA",
                                          "ECDHE-ECDSA-DES-CBC3-SHA",
                                          "DES-CBC3-SHA"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv13.test:193
INSERT INTO cipher_data.acceptable VALUES ('["TLS_AES_128_GCM_SHA256",
                                             "TLS_AES_256_GCM_SHA384",
                                             "TLS_CHACHA20_POLY1305_SHA256",
                                             "TLS_AES_128_CCM_SHA256"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv13.test:197
INSERT INTO cipher_data.blocked VALUES ('["TLS_AES_128_CCM_8_SHA256"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv13.test:224
INSERT INTO cipher_data.acceptable VALUES ('["ECDHE-ECDSA-AES128-GCM-SHA256",
                                             "ECDHE-ECDSA-AES256-GCM-SHA384",
                                             "ECDHE-ECDSA-CHACHA20-POLY1305",
                                             "ECDHE-ECDSA-AES256-CCM",
                                             "ECDHE-ECDSA-AES128-CCM"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv13.test:229
INSERT INTO cipher_data.blocked VALUES ('["ECDHE-ECDSA-AES256-CCM8",
                                          "ECDHE-ECDSA-AES128-CCM8",
                                          "ECDHE-ECDSA-AES128-SHA256",
                                          "ECDHE-ECDSA-AES256-SHA384",
                                          "ECDHE-ECDSA-AES128-SHA",
                                          "ECDHE-ECDSA-AES256-SHA",
                                          "AECDH-NULL-SHA",
                                          "ECDHE-RSA-NULL-SHA",
                                          "ECDHE-ECDSA-NULL-SHA",
                                          "GOST94-NULL-GOST94",
                                          "GOST2001-GOST89-GOST89",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "NULL-SHA256",
                                          "NULL-SHA",
                                          "NULL-MD5",
                                          "AECDH-AES256-SHA",
                                          "ADH-AES256-GCM-SHA384",
                                          "ADH-AES256-SHA256",
                                          "ADH-AES256-SHA",
                                          "ADH-CAMELLIA256-SHA256",
                                          "ADH-CAMELLIA256-SHA",
                                          "AECDH-AES128-SHA",
                                          "ADH-AES128-GCM-SHA256",
                                          "ADH-AES128-SHA256",
                                          "ADH-AES128-SHA",
                                          "ADH-CAMELLIA128-SHA256",
                                          "AADH-CAMELLIA128-SHA",
                                          "AECDH-RC4-SHA",
                                          "ADH-RC4-MD5",
                                          "AECDH-DES-CBC3-SHA",
                                          "ADH-DES-CBC3-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-DES-CBC-SHA",
                                          "EXP-DH-DSS-DES-CBC-SHA",
                                          "EXP-DH-RSA-DES-CBC-SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP-KRB5-DES-CBC-SHA",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP-KRB5-RC4-SHA",
                                          "EXP-KRB5-DES-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-MD5",
                                          "EXP-KRB5-RC4-MD5",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "TLS_RSA_EXPORT_WITH_DES40_CBC_SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP1024-DES-CBC-SHA",
                                          "EXP1024-RC4-SHA",
                                          "EXP1024-RC4-MD5",
                                          "EXP1024-RC2-CBC-MD5",
                                          "EXP1024-DHE-DSS-DES-CBC-SHA",
                                          "EXP1024-DHE-DSS-RC4-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-RC2-MD5",
                                          "EDH-RSA-DES-CBC-SHA",
                                          "EDH-DSS-DES-CBC-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "DES-CBC-SHA",
                                          "ADH-RC4-MD5",
                                          "RC4-MD5",
                                          "NULL-MD5",
                                          "ECDHE-RSA-RC4-SHA",
                                          "ECDHE-ECDSA-RC4-SHA",
                                          "AECDH-RC4-SHA",
                                          "ECDH-RSA-RC4-SHA",
                                          "ECDH-ECDSA-RC4-SHA",
                                          "RC4-SHA",
                                          "AECDH-NULL-SHA",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "PSK-AES256-CBC-SHA",
                                          "PSK-AES128-CBC-SHA",
                                          "PSK-3DES-EDE-CBC-SHA",
                                          "PSK-RC4-SHA",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP1024-RC2-CBC-MD5",
                                          "RC2-CBC-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "DH-RSA-AES128-SHA256",
                                          "DH-RSA-AES256-SHA256",
                                          "DH-DSS-AES128-SHA256",
                                          "DH-DSS-AES128-SHA",
                                          "DH-DSS-AES256-SHA",
                                          "DH-DSS-AES256-SHA256",
                                          "DH-RSA-AES128-SHA",
                                          "DH-RSA-AES256-SHA",
                                          "DH-DSS-AES128-GCM-SHA256",
                                          "DH-DSS-AES256-GCM-SHA384",
                                          "DH-RSA-AES128-GCM-SHA256",
                                          "DH-RSA-AES256-GCM-SHA384",
                                          "DH-DSS-DES-CBC3-SHA",
                                          "DH-RSA-DES-CBC3-SHA",
                                          "EDH-DSS-DES-CBC3-SHA",
                                          "EDH-RSA-DES-CBC3-SHA",
                                          "ECDH-RSA-DES-CBC3-SHA",
                                          "ECDH-ECDSA-DES-CBC3-SHA",
                                          "ECDHE-RSA-DES-CBC3-SHA",
                                          "ECDHE-ECDSA-DES-CBC3-SHA",
                                          "DES-CBC3-SHA"]');
--#
-- source: suite/auth_sec/t/fips.test:23
call mtr.add_suppression("Resizing redo log");
--#
-- source: suite/auth_sec/t/fips.test:24
call mtr.add_suppression("Starting to delete and rewrite");
--#
-- source: suite/auth_sec/t/fips.test:25
call mtr.add_suppression("New redo log files created");
--#
-- source: suite/auth_sec/t/fips_persisted_option.test:24
SELECT @@global.ssl_fips_mode;
--#
-- source: suite/auth_sec/t/flush_privileges.test:10
CREATE USER u31491261;
--#
-- source: suite/auth_sec/t/flush_privileges.test:11
CREATE DATABASE db31491261;
--#
-- source: suite/auth_sec/t/flush_privileges.test:12
CREATE PROCEDURE db31491261.p31491261() SELECT 1;
--#
-- source: suite/auth_sec/t/flush_privileges.test:13
GRANT EXECUTE ON PROCEDURE db31491261.p31491261 TO u31491261;
--#
-- source: suite/auth_sec/t/flush_privileges.test:14
CALL mtr.add_suppression("'procs_priv' entry 'p31491261' ignored, bad routine type");
--#
-- source: suite/auth_sec/t/flush_privileges.test:20
SHOW GRANTS FOR 'u31491261';
--#
-- source: suite/auth_sec/t/flush_privileges.test:22
UPDATE mysql.procs_priv SET Routine_type = '0' WHERE User like 'u31491261';
--#
-- source: suite/auth_sec/t/flush_privileges.test:36
UPDATE mysql.procs_priv SET Routine_type = 'PROCEDURE' WHERE User like 'u31491261';
--#
-- source: suite/auth_sec/t/flush_privileges.test:45
DROP DATABASE db31491261;
--#
-- source: suite/auth_sec/t/flush_privileges.test:46
DROP USER u31491261;
--#
-- source: suite/auth_sec/t/grant_as_ddl.test:15
SET @start_partial_revokes = @@global.partial_revokes;
--#
-- source: suite/auth_sec/t/grant_as_ddl.test:19
CALL mtr.add_suppression("one or more privileges granted through");
--#
-- source: suite/auth_sec/t/grant_as_ddl.test:20
CALL mtr.add_suppression("these are not valid database privileges");
--#
-- source: suite/auth_sec/t/grant_as_ddl.test:21
CALL mtr.add_suppression("corresponding global privilege(s) are not granted");
--#
-- source: suite/auth_sec/t/host_sort.test:3
CREATE USER 'user'@'localhost';
--#
-- source: suite/auth_sec/t/host_sort.test:4
CREATE USER 'user'@'127.0.0.1';
--#
-- source: suite/auth_sec/t/host_sort.test:10
DROP USER 'user'@'127.0.0.1';
--#
-- source: suite/auth_sec/t/host_sort.test:26
CREATE USER 'user'@'127.0.0.1/255.255.255.255';
--#
-- source: suite/auth_sec/t/host_sort.test:32
DROP USER 'user'@'127.0.0.1/255.255.255.255';
--#
-- source: suite/auth_sec/t/host_sort.test:76
CREATE USER 'user'@'127.0.0.1/32';
--#
-- source: suite/auth_sec/t/host_sort.test:82
DROP USER 'user'@'127.0.0.1/32';
--#
-- source: suite/auth_sec/t/host_sort.test:100
CREATE USER 'user'@'127.0.0.0/255.255.255.0';
--#
-- source: suite/auth_sec/t/host_sort.test:101
CREATE USER ''@'127.0.0.1';
--#
-- source: suite/auth_sec/t/host_sort.test:105
DROP USER 'user'@'127.0.0.0/255.255.255.0';
--#
-- source: suite/auth_sec/t/host_sort.test:107
DROP USER ''@'127.0.0.1';
--#
-- source: suite/auth_sec/t/host_sort.test:150
CREATE USER 'user'@'localhos%';
--#
-- source: suite/auth_sec/t/host_sort.test:151
CREATE USER 'user'@'localhos_';
--#
-- source: suite/auth_sec/t/host_sort.test:155
DROP USER 'user'@'localhos%';
--#
-- source: suite/auth_sec/t/host_sort.test:158
DROP USER 'user'@'localhos_';
--#
-- source: suite/auth_sec/t/host_sort.test:179
CREATE USER 'user'@'::1';
--#
-- source: suite/auth_sec/t/host_sort.test:186
DROP USER 'user'@'::1';
--#
-- source: suite/auth_sec/t/key_gen_acc_to_sec_level.test:13
call mtr.add_suppression("Failed to setup SSL");
--#
-- source: suite/auth_sec/t/key_gen_acc_to_sec_level.test:14
call mtr.add_suppression("SSL error: SSL_CTX_set_default_verify_paths failed");
--#
-- source: suite/auth_sec/t/key_rotation.test:9
ALTER INSTANCE ROTATE BLAH MASTER KEY;
--#
-- source: suite/auth_sec/t/key_rotation.test:11
CREATE USER u1@localhost IDENTIFIED BY 'AbCd13!#';
--#
-- source: suite/auth_sec/t/key_value_auth.test:39
CREATE USER 'Tanjotuser2'@'127.0.0.1' IDENTIFIED BY 'abc';
--#
-- source: suite/auth_sec/t/key_value_auth.test:46
select (select plugin from mysql.user where User='Tanjotuser2' and Host='127.0.0.1')=@default_plugin;
--#
-- source: suite/auth_sec/t/key_value_auth.test:87
DROP USER 'Tanjotuser1'@'localhost';
--#
-- source: suite/auth_sec/t/key_value_auth.test:88
DROP USER 'Tanjotuser2'@'127.0.0.1';
--#
-- source: suite/auth_sec/t/key_value_auth.test:107
select (select plugin from mysql.user where User='Tanjotuser1' and Host='localhost')='sha256_password';
--#
-- source: suite/auth_sec/t/key_value_auth.test:110
select (select plugin from mysql.user where User='Tanjotuser2' and Host='127.0.0.1')='sha256_password';
--#
-- source: suite/auth_sec/t/key_value_auth.test:216
CREATE USER 'Tanjotuser1'@'localhost' IDENTIFIED BY 'aaaaaaaaaabbbbbbbbbbccccccccccddddddddddeeeeeeeeeeaaaaaaaaaannnnnnnnnnaaaaaaaaaahhhhhhhhhh1111111111gggggggggg2222222222';
--#
-- source: suite/auth_sec/t/key_value_auth.test:218
CREATE USER 'Tanjotuser2'@'127.0.0.1' IDENTIFIED BY 'aaaaaaaaaabbbbbbbbbbccccccccccddddddddddeeeeeeeeeeaaaaaaaaaannnnnnnnnnaaaaaaaaaahhhhhhhhhh1111111111gggggggggg2222222222';
--#
-- source: suite/auth_sec/t/key_value_auth.test:310
CREATE USER 'Tanjotuser1'@'localhost' IDENTIFIED BY '';
--#
-- source: suite/auth_sec/t/key_value_auth.test:312
CREATE USER 'Tanjotuser2'@'127.0.0.1' IDENTIFIED BY '';
--#
-- source: suite/auth_sec/t/key_value_auth.test:479
GRANT ALL ON *.* TO 'Tanjotuser1'@'localhost';
--#
-- source: suite/auth_sec/t/key_value_auth.test:480
GRANT ALL ON *.* TO 'Tanjotuser2'@'127.0.0.1';
--#
-- source: suite/auth_sec/t/key_value_auth.test:513
CREATE USER 'Tanjotuser3'@'localhost' IDENTIFIED by 'abc';
--#
-- source: suite/auth_sec/t/key_value_auth.test:515
Grant all on *.* to 'Tanjotuser3'@'localhost';
--#
-- source: suite/auth_sec/t/key_value_auth.test:524
DROP USER 'Tanjotuser3'@'localhost';
--#
-- source: suite/auth_sec/t/mandatory_roles.test:1
call mtr.add_suppression("Can't set mandatory_role.*");
--#
-- source: suite/auth_sec/t/mandatory_roles.test:2
SHOW VARIABLES LIKE 'mandatory_roles';
--#
-- source: suite/auth_sec/t/mandatory_roles.test:3
CREATE ROLE PUBLIC;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:5
GRANT SELECT,INSERT,UPDATE,DELETE,CREATE,DROP ON test2.* TO PUBLIC@`%`;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:6
SHOW GRANTS FOR PUBLIC;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:8
SET DEFAULT ROLE PUBLIC TO u1@localhost;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:9
SHOW GRANTS FOR u1@localhost USING PUBLIC;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:16
use test2;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:18
SET ROLE PUBLIC;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:22
CREATE DATABASE test3;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:24
CREATE ROLE team_share;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:45
REVOKE PUBLIC FROM u1@localhost;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:47
DROP ROLE PUBLIC;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:50
DROP ROLE team_share;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:67
CREATE ROLE r2,r3,r4,r5;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:68
GRANT r2,r3,r4,r5 TO u1@localhost;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:82
SHOW GRANTS FOR u1@localhost USING `PUBLIC`@`%`,`r1`@`%`,`r2`@`%`,`r3`@`%`,`r4`@`%`,`r5`@`%`;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:88
REVOKE ALL ON *.* from r1,r2;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:95
SHOW GRANTS FOR u1@localhost USING r2;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:121
DROP ROLE rr1;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:123
CREATE ROLE rr1;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:124
GRANT SELECT ON test.* TO rr1;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:143
DROP ROLE r1,r2,r3,r4,r5,rr1;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:154
DROP USER u1@localhost, r1, r2, r3;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:160
GRANT ALL ON sys.* TO ''@'localhost';
--#
-- source: suite/auth_sec/t/mandatory_roles.test:165
CREATE USER u1@localhost identified by 'foo';
--#
-- source: suite/auth_sec/t/mandatory_roles.test:166
GRANT SELECT ON *.* To u1@localhost;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:183
GRANT ''@'localhost' TO u1@localhost;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:185
DROP USER u1@localhost, ''@'localhost';
--#
-- source: suite/auth_sec/t/mandatory_roles.test:190
CREATE USER paul@localhost IDENTIFIED BY 'foo';
--#
-- source: suite/auth_sec/t/mandatory_roles.test:191
GRANT r3 TO paul@localhost;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:192
GRANT INSERT ON test.* TO r3;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:194
SET DEFAULT ROLE ALL TO paul@localhost;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:202
ALTER USER paul@localhost DEFAULT ROLE ALL;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:211
SET ROLE r1,r1,r1,r1,r1,r2,r2,r2,r2,r3,r3,r3,r3;
--#
-- source: suite/auth_sec/t/mandatory_roles.test:215
DROP USER paul@localhost;
--#
-- source: suite/auth_sec/t/mandatory_roles_bugs.test:11
GRANT ALL ON t1 TO r1;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:12
CREATE USER arthurdent@localhost IDENTIFIED BY 'abcd';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:13
CREATE USER marvintheparanoidandroid@localhost IDENTIFIED BY 'efghi';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:14
CREATE USER zaphodbeeblebrox@localhost IDENTIFIED BY 'xyz';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:17
GRANT CREATE USER ON *.* TO arthurdent@localhost;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:18
GRANT UPDATE ON mysql.* TO zaphodbeeblebrox@localhost;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:19
GRANT APPLICATION_PASSWORD_ADMIN ON *.* TO marvintheparanoidandroid@localhost;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:33
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS ADDITIONAL_PASSWORD_FOR_ARTHURDENT FROM mysql.user
WHERE user LIKE 'arthurdent';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:38
ALTER USER arthurdent@localhost IDENTIFIED BY 'efghi' RETAIN CURRENT PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:45
SET @additional_password_1=(SELECT JSON_EXTRACT(mysql.user.user_attributes,
'$.additional_password') FROM mysql.user WHERE user LIKE 'arthurdent');
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:49
ALTER USER arthurdent@localhost IDENTIFIED by 'xyz' RETAIN CURRENT PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:56
SET @additional_password_2=(SELECT JSON_EXTRACT(mysql.user.user_attributes,
'$.additional_password') FROM mysql.user WHERE user LIKE 'arthurdent');
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:60
SELECT @additional_password_1 <> @additional_password_2 AS
ADDITIONAL_PASSWORD_CHANGED;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:64
ALTER USER arthurdent@localhost IDENTIFIED BY 'abcd';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:67
SELECT COUNT(*) AS ADDITIONAL_PASSWORD_FOR_ARTHURDENT FROM mysql.user
WHERE user LIKE 'arthurdent';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:70
SET @additional_password_3=(SELECT JSON_EXTRACT(mysql.user.user_attributes,
'$.additional_password') FROM mysql.user WHERE user LIKE 'arthurdent');
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:74
SELECT @additional_password_2 = @additional_password_3 AS
ADDITIONAL_PASSWORD_NOT_CHANGED;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:81
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS ADDITONAL_PASSWORD_FOR_MARVINTHEPARANOIDANDROID FROM
mysql.user WHERE user LIKE 'marvintheparanoidandroid';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:86
ALTER USER marvintheparanoidandroid@localhost IDENTIFIED BY 'abcd'
RETAIN CURRENT PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:95
ALTER USER marvintheparanoidandroid@localhost DISCARD OLD PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:106
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS ADDITIONAL_PASSWORD_FOR_ZAPHODBEEBLEBROX FROM
mysql.user WHERE user LIKE 'zaphodbeeblebrox';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:118
SET @additional_password_1=(SELECT JSON_EXTRACT(mysql.user.user_attributes,
'$.additional_password') FROM mysql.user WHERE user LIKE 'zaphodbeeblebrox');
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:129
SET @additional_password_2=(SELECT JSON_EXTRACT(mysql.user.user_attributes,
'$.additional_password') FROM mysql.user WHERE user LIKE 'zaphodbeeblebrox');
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:144
SET @additional_password_3=(SELECT JSON_EXTRACT(mysql.user.user_attributes,
'$.additional_password') FROM mysql.user WHERE user LIKE 'zaphodbeeblebrox');
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:155
RENAME USER arthurdent@localhost TO arthurdent1@localhost;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:158
SELECT COUNT(JSON_KEYS(mysql.user.user_attributes)) AS
ADDITIONAL_PASSWORD_FOR_ARTHURDENT FROM mysql.user
WHERE user LIKE 'arthurdent';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:162
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS ADDITIONAL_PASSWORD_FOR_ARTHURDENT1 FROM mysql.user
WHERE user LIKE 'arthurdent1';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:167
RENAME USER arthurdent1@localhost TO arthurdent@localhost;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:181
CREATE USER u1@localhost IDENTIFIED BY 'abcd';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:182
CREATE USER u2@localhost IDENTIFIED BY 'abcd';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:185
ALTER USER u1@localhost IDENTIFIED BY 'efghi' RETAIN CURRENT PASSWORD,
           u2@localhost IDENTIFIED BY 'efghi' RETAIN CURRENT PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:189
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS ADDITIONAL_PASSWORD_FOR_U1 FROM mysql.user WHERE user LIKE 'u1';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:192
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS ADDITIONAL_PASSWORD_FOR_U2 FROM mysql.user WHERE user LIKE 'u2';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:209
ALTER USER arthurdent@localhost DISCARD OLD PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:211
ALTER USER zaphodbeeblebrox@localhost DISCARD OLD PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:213
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS NO_ADDITIONAL_PASSWORDS FROM mysql.user;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:217
ALTER USER arthurdent@localhost IDENTIFIED by '1234' RETAIN CURRENT PASSWORD,
           marvintheparanoidandroid@localhost IDENTIFIED BY '5678',
           zaphodbeeblebrox@localhost IDENTIFIED BY '9012' RETAIN CURRENT PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:222
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS TWO_ADDITIONAL_PASSWORDS FROM mysql.user;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:263
ALTER USER marvintheparanoidandroid@localhost
IDENTIFIED BY 'efgh' RETAIN CURRENT PASSWORD,
arthurdent@localhost DISCARD OLD PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:272
ALTER USER plug IDENTIFIED BY '123' RETAIN CURRENT PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:273
ALTER USER plug DISCARD OLD PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:284
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS ZERO_ADDITIONAL_PASSWORDS FROM mysql.user;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:287
ALTER USER arthurdent@localhost IDENTIFIED BY 'abcd' RETAIN CURRENT PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:288
ALTER USER  marvintheparanoidandroid@localhost IDENTIFIED BY 'efgh'
RETAIN CURRENT PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:290
ALTER USER zaphodbeeblebrox@localhost IDENTIFIED BY 'ijkl'
RETAIN CURRENT PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:293
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS THREE_ADDITIONAL_PASSWORDS FROM mysql.user;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:318
CREATE USER userX IDENTIFIED BY 'abcd', userY IDENTIFIED BY 'efgh';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:320
ALTER USER userX IDENTIFIED BY 'efgh' RETAIN CURRENT PASSWORD,
           userY IDENTIFIED BY 'ijkl' RETAIN CURRENT PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:344
ALTER USER arthurdent@localhost IDENTIFIED BY 'abcd' PASSWORD REQUIRE CURRENT;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:347
ALTER USER arthurdent@localhost IDENTIFIED BY 'efgh' RETAIN CURRENT PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:351
ALTER USER arthurdent@localhost IDENTIFIED BY 'ijkl' REPLACE 'efgh';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:354
ALTER USER arthurdent@localhost IDENTIFIED BY 'uvwx' REPLACE 'qrst' RETAIN CURRENT PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:357
ALTER USER arthurdent@localhost IDENTIFIED BY 'abcd' REPLACE 'qrst';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:373
ALTER USER USER() IDENTIFIED BY 'ijkl' RETAIN CURRENT PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:374
ALTER USER USER() DISCARD OLD PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:386
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS ONE_ADDITIONAL_PASSWORDS FROM mysql.user;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:390
ALTER USER arthurdent@localhost IDENTIFIED WITH caching_sha2_password BY 'ijkl';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:410
ALTER USER marvintheparanoidandroid@localhost IDENTIFIED BY 'abcd';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:416
ALTER USER arthurdent@localhost IDENTIFIED BY '';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:428
ALTER USER arthurdent@localhost IDENTIFIED BY '' RETAIN CURRENT PASSWORD;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:491
DROP USER marvintheparanoidandroid@localhost;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:492
DROP USER zaphodbeeblebrox@localhost;
--#
-- source: suite/auth_sec/t/mysql_no_login.test:10
CREATE DATABASE noauthdb;
--#
-- source: suite/auth_sec/t/mysql_no_login.test:11
CREATE TABLE noauthdb.t1 (a INT);
--#
-- source: suite/auth_sec/t/mysql_no_login.test:12
CREATE TABLE noauthdb.t2 (a INT);
--#
-- source: suite/auth_sec/t/mysql_no_login.test:13
INSERT INTO noauthdb.t1 VALUES (1), (2);
--#
-- source: suite/auth_sec/t/mysql_no_login.test:14
INSERT INTO noauthdb.t2 VALUES (3), (4);
--#
-- source: suite/auth_sec/t/mysql_no_login.test:18
CREATE USER otheruser@localhost;
--#
-- source: suite/auth_sec/t/mysql_no_login.test:19
GRANT SELECT, UPDATE, INSERT ON noauthdb.* TO noauth@localhost;
--#
-- source: suite/auth_sec/t/mysql_no_login.test:22
CREATE DEFINER = noauth@localhost SQL SECURITY DEFINER VIEW noauthdb.v1 AS SELECT * FROM noauthdb.t1 WHERE a % 2 = 0;
--#
-- source: suite/auth_sec/t/mysql_no_login.test:23
CREATE DEFINER = noauth@localhost PROCEDURE noauthdb.p1 () CONTAINS SQL SQL SECURITY DEFINER UPDATE noauthdb.t2 SET a = 5 WHERE a = 3;
--#
-- source: suite/auth_sec/t/mysql_protocol_types.test:35
CREATE USER 'user_tcp'@'127.0.0.1';
--#
-- source: suite/auth_sec/t/mysql_protocol_types.test:36
GRANT ALL PRIVILEGES ON *.* TO 'user_tcp'@'127.0.0.1';
--#
-- source: suite/auth_sec/t/mysql_protocol_types.test:37
CREATE USER 'user_ssl'@'127.0.0.1';
--#
-- source: suite/auth_sec/t/mysql_protocol_types.test:38
GRANT ALL PRIVILEGES ON *.* TO 'user_ssl'@'127.0.0.1';
--#
-- source: suite/auth_sec/t/mysql_protocol_types.test:149
SELECT argument FROM mysql.general_log where command_type='connect' and user_host not like '%mysql.session%';
--#
-- source: suite/auth_sec/t/mysql_protocol_types.test:153
DROP table test_log;
--#
-- source: suite/auth_sec/t/mysql_protocol_types.test:161
DROP USER 'user_tcp'@'127.0.0.1', 'user_ssl'@'127.0.0.1';
--#
-- source: suite/auth_sec/t/mysql_protocol_types_windows.test:35
SELECT connection_type FROM performance_schema.threads WHERE processlist_command='Query';
--#
-- source: suite/auth_sec/t/mysql_protocol_types_windows.test:70
SELECT argument FROM mysql.general_log where command_type='connect';
--#
-- source: suite/auth_sec/t/mysql_sha256_plugin_deprecate.test:10
DROP USER 'test_user1'@'localhost';
--#
-- source: suite/auth_sec/t/mysql_ssl_connection.test:9
CREATE USER u_20693153@localhost IDENTIFIED BY 'abcd';
--#
-- source: suite/auth_sec/t/mysql_ssl_connection.test:14
DROP USER u_20693153@localhost;
--#
-- source: suite/auth_sec/t/noacl_imply_nonet.test:1
SHOW VARIABLES LIKE 'skip_networking';
--#
-- source: suite/auth_sec/t/noacl_imply_nonet.test:13
UPDATE t1 SET c1=0;
--#
-- source: suite/auth_sec/t/openssl_cert_generation.test:51
select @@global.auto_generate_certs;
--#
-- source: suite/auth_sec/t/openssl_cert_generation.test:53
select @@global.sha256_password_auto_generate_rsa_keys;
--#
-- source: suite/auth_sec/t/openssl_cert_generation.test:114
drop user wl7699_sha256;
--#
-- source: suite/auth_sec/t/openssl_cert_generation.test:232
SELECT VARIABLE_NAME,VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME IN ('auto_generate_certs', 'ssl_ca', 'ssl_cert', 'ssl_key') ORDER BY 1;
--#
-- source: suite/auth_sec/t/openssl_cert_generation.test:237
SELECT VARIABLE_NAME,VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME LIKE 'sha256%' ORDER BY 1;
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:36
CREATE USER foo;
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:38
GRANT INSERT ON *.* to foo;
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:39
REVOKE INSERT ON mysql.* FROM foo;
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:43
GRANT INSERT ON mysql.* to foo;
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:51
DROP USER foo;
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:52
SHOW VARIABLES LIKE 'partial_revokes';
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:83
SHOW GRANTS FOR foo;
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:90
CREATE USER bar;
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:91
GRANT SELECT ON *.* TO bar;
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:92
UPDATE mysql.user SET user_attributes = '{"Restrictions": [{"Database": "mysql", "Privileges": ["SELECT"]}]}' WHERE USER = 'bar';
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:95
SHOW GRANTS FOR bar;
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:101
DROP USER bar;
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:106
CREATE USER baz;
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:108
GRANT SELECT ON *.* TO baz;
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:109
UPDATE mysql.user SET user_attributes = '{"Restrictions": [{"Database": "mysql", "Privileges": ["SELECT"]}]}' WHERE USER = 'baz';
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:125
SHOW GRANTS FOR baz;
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:126
DROP USER baz;
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:161
call mtr.add_suppression(".*At least one partial revoke .* Turning ON the system variable .*");
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:10
CREATE ROLE administrator;
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:11
GRANT SELECT, CREATE TEMPORARY TABLES, CREATE USER ON *.*
  TO administrator WITH GRANT OPTION;
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:13
GRANT CREATE TEMPORARY TABLES ON sys.* TO administrator WITH GRANT OPTION;
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:14
REVOKE CREATE TEMPORARY TABLES ON mysql.* FROM administrator;
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:17
CREATE USER test_user@'127.0.0.1', test_user@'%';
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:18
GRANT administrator TO test_user@'127.0.0.1' WITH ADMIN OPTION;
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:21
SET ROLE administrator;
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:22
GRANT CREATE TEMPORARY TABLES ON sys.* TO test_user@'127.0.0.1';
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:23
GRANT CREATE TEMPORARY TABLES ON *.* TO test_user@'%';
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:24
REVOKE CREATE TEMPORARY TABLES ON sys.* FROM test_user@'%';
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:29
GRANT SELECT ON *.* TO test_user@'%';
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:30
SHOW GRANTS FOR test_user@'%';
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:34
DROP USER test_user@'127.0.0.1', test_user@'%';
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:37
CREATE USER test_user@'%', test_user@'192.0.2.1';
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:38
GRANT administrator TO test_user@'%' WITH ADMIN OPTION;
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:42
GRANT CREATE TEMPORARY TABLES ON *.* TO test_user@'192.0.2.1';
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:43
REVOKE CREATE TEMPORARY TABLES ON sys.* FROM test_user@'192.0.2.1';
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:47
GRANT SELECT ON *.* TO test_user@'192.0.2.1';
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:48
SHOW GRANTS FOR test_user@'192.0.2.1';
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:52
DROP USER test_user@'%', test_user@'192.0.2.1';
--#
-- source: suite/auth_sec/t/partial_revokes_bug38921524.test:53
DROP ROLE administrator;
--#
-- source: suite/auth_sec/t/partial_revokes_proxy.test:13
CREATE TABLE db1.t1(c1 int);
--#
-- source: suite/auth_sec/t/partial_revokes_proxy.test:14
INSERT INTO db1.t1 VALUES (1), (2), (3);
--#
-- source: suite/auth_sec/t/partial_revokes_proxy.test:21
GRANT SELECT ON *.* TO qa_test_3_user;
--#
-- source: suite/auth_sec/t/partial_revokes_proxy.test:24
GRANT SELECT ON *.* TO qa_test_3_dest;
--#
-- source: suite/auth_sec/t/partial_revokes_proxy.test:25
REVOKE SELECT ON db1.* FROM qa_test_3_dest;
--#
-- source: suite/auth_sec/t/partial_revokes_proxy.test:38
DROP USER qa_test_3_dest, qa_test_3_user;
--#
-- source: suite/auth_sec/t/partial_revokes_proxy.test:45
GRANT SELECT ON *.* TO qa_test_4_user;
--#
-- source: suite/auth_sec/t/partial_revokes_proxy.test:46
REVOKE SELECT ON db1.* FROM qa_test_4_user;
--#
-- source: suite/auth_sec/t/partial_revokes_proxy.test:49
GRANT SELECT ON *.* TO qa_test_4_dest;
--#
-- source: suite/auth_sec/t/partial_revokes_proxy.test:60
DROP USER qa_test_4_dest, qa_test_4_user;
--#
-- source: suite/auth_sec/t/partial_revokes_proxy.test:65
DROP TABLE db1.t1;
--#
-- source: suite/auth_sec/t/password_expired.test:43
SET @default_plugin=REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(@@authentication_policy, '^[^:^,]+:', ''), ',.*$', ''), '^\\*$', 'caching_sha2_password');
--#
-- source: suite/auth_sec/t/password_expired.test:75
select (select password_expired from mysql.user where User='Tanjotuser3' and Host='localhost')='N';
--#
-- source: suite/auth_sec/t/password_expired.test:87
Alter user 'Tanjotuser3'@'localhost' password expire;
--#
-- source: suite/auth_sec/t/password_expired.test:133
select (select password_expired from mysql.user where User='Tanjotuser3' and Host='localhost')='Y';
--#
-- source: suite/auth_sec/t/password_expired.test:204
drop user 'Tanjotuser1'@'localhost';
--#
-- source: suite/auth_sec/t/password_expired.test:205
drop user 'Tanjotuser3'@'localhost';
--#
-- source: suite/auth_sec/t/password_expired.test:251
select (select password_expired from mysql.user where User='Tanjotuser1' and Host='localhost')='N';
--#
-- source: suite/auth_sec/t/password_expired.test:282
update mysql.user set password_expired='Y' where User='Tanjotuser1' and Host='localhost';
--#
-- source: suite/auth_sec/t/password_expired.test:284
update mysql.user set password_expired='Y' where User='Tanjotuser3' and Host='localhost';
--#
-- source: suite/auth_sec/t/password_expired.test:546
select (select password_expired from mysql.user where User='Tanjotuser1' and Host='localhost')='Y';
--#
-- source: suite/auth_sec/t/password_expired.test:788
CREATE USER user_name_len_25_01234567@localhost IDENTIFIED BY 'password' PASSWORD EXPIRE;
--#
-- source: suite/auth_sec/t/password_expired.test:812
DROP USER user_name_len_25_01234567@localhost;
--#
-- source: suite/auth_sec/t/password_expiry.test:14
CREATE USER u1 IDENTIFIED by 'u1';
--#
-- source: suite/auth_sec/t/password_expiry.test:15
UPDATE mysql.user SET password_last_changed=DATE_SUB(NOW(), INTERVAL 3 DAY), 
password_lifetime=2 WHERE user='u1';
--#
-- source: suite/auth_sec/t/password_expiry.test:23
SELECT 'Password_Expired_SandBoxMode_Test';
--#
-- source: suite/auth_sec/t/password_expiry.test:25
SELECT 'Normal_Statement_Can_Be_Executed';
--#
-- source: suite/auth_sec/t/password_expiry.test:28
SELECT password_expired FROM mysql.user WHERE user='u1';
--#
-- source: suite/auth_sec/t/password_expiry.test:34
UPDATE mysql.user SET password_last_changed=DATE_SUB(NOW(), INTERVAL 2 DAY), 
password_lifetime=3 WHERE user='u1';
--#
-- source: suite/auth_sec/t/password_expiry.test:48
UPDATE mysql.user SET password_last_changed=DATE_SUB(NOW(), INTERVAL 2 DAY), 
password_lifetime=0 WHERE user='u1';
--#
-- source: suite/auth_sec/t/password_expiry.test:63
UPDATE mysql.user SET password_last_changed=DATE_SUB(NOW(), INTERVAL 3 DAY), 
password_lifetime=null WHERE user='u1';
--#
-- source: suite/auth_sec/t/password_expiry.test:79
UPDATE mysql.user SET password_last_changed=DATE_SUB(NOW(), INTERVAL 2 DAY), 
password_lifetime=null WHERE user='u1';
--#
-- source: suite/auth_sec/t/password_expiry.test:139
UPDATE mysql.user SET password_expired='Y' WHERE user='u1';
--#
-- source: suite/auth_sec/t/password_expiry.test:142
ALTER USER 'u1' PASSWORD EXPIRE INTERVAL 5 DAY;
--#
-- source: suite/auth_sec/t/password_expiry.test:149
ALTER USER 'u1' PASSWORD EXPIRE;
--#
-- source: suite/auth_sec/t/password_expiry.test:176
UPDATE mysql.user SET password_last_changed=DATE_SUB(NOW(), INTERVAL 361 DAY), 
password_lifetime=null WHERE user='u1';
--#
-- source: suite/auth_sec/t/password_expiry_message.test:7
CALL mtr.add_suppression("Password for the account");
--#
-- source: suite/auth_sec/t/password_expiry_message.test:11
CREATE USER u33822602 IDENTIFIED BY 'some_password' PASSWORD EXPIRE;
--#
-- source: suite/auth_sec/t/password_expiry_message.test:19
DROP USER u33822602;
--#
-- source: suite/auth_sec/t/password_require_current.test:28
SELECT @@global.password_require_current;
--#
-- source: suite/auth_sec/t/password_require_current.test:173
PASSWORD REQUIRE CURRENT;
--#
-- source: suite/auth_sec/t/password_require_current.test:192
CREATE USER u1, u2, u3;
--#
-- source: suite/auth_sec/t/password_require_current.test:194
GRANT SELECT, CREATE USER ON *.* to 'u1' WITH GRANT OPTION;
--#
-- source: suite/auth_sec/t/password_require_current.test:197
SELECT user, password_require_current FROM mysql.user WHERE USER LIKE 'u%';
--#
-- source: suite/auth_sec/t/password_require_current.test:199
ALTER USER u1 IDENTIFIED BY '' REPLACE '', u2 IDENTIFIED BY '',
           u3 IDENTIFIED BY '' PASSWORD REQUIRE CURRENT OPTIONAL;
--#
-- source: suite/auth_sec/t/password_require_current.test:205
ALTER USER u2 IDENTIFIED BY '', u1 IDENTIFIED BY '' REPLACE '',
           u3 IDENTIFIED BY '';
--#
-- source: suite/auth_sec/t/password_require_current.test:208
ALTER USER u3 IDENTIFIED BY '' , u2 IDENTIFIED BY '',
           u1 IDENTIFIED BY '' REPLACE '';
--#
-- source: suite/auth_sec/t/password_require_current.test:212
ALTER USER u1 IDENTIFIED BY '' REPLACE '', u2 IDENTIFIED BY '' REPLACE '';
--#
-- source: suite/auth_sec/t/password_require_current.test:215
ALTER USER u2 IDENTIFIED BY '' REPLACE '', u1 IDENTIFIED BY '';
--#
-- source: suite/auth_sec/t/password_require_current.test:218
ALTER USER u1 IDENTIFIED BY '123',
           u2 IDENTIFIED BY '123' REPLACE '',
           u3 IDENTIFIED BY '';
--#
-- source: suite/auth_sec/t/password_require_current.test:224
DROP USER u1, u2, u3;
--#
-- source: suite/auth_sec/t/password_require_current.test:236
ALTER USER u1 IDENTIFIED BY '' REPLACE '' PASSWORD REQUIRE CURRENT;
--#
-- source: suite/auth_sec/t/password_require_current.test:248
ALTER USER u1 IDENTIFIED BY '' PASSWORD REQUIRE CURRENT OPTIONAL;
--#
-- source: suite/auth_sec/t/password_require_current.test:263
CREATE USER non_priv_usr PASSWORD REQUIRE;
--#
-- source: suite/auth_sec/t/password_require_current.test:266
CREATE USER non_priv_usr PASSWORD REQUIRE PASSWORD EXPIRE DEFAULT;
--#
-- source: suite/auth_sec/t/password_require_current.test:272
ALTER USER user() IDENTIFIED BY 'pwd1' REPLACE;
--#
-- source: suite/auth_sec/t/password_require_current.test:280
ALTER USER user() IDENTIFIED AS '$A$005$THISISACOMBINATIONOFINVALIDSALTANDPASSWORDTHATMUSTNEVERBRBEUSED' replace '' ;
--#
-- source: suite/auth_sec/t/plugin_auth_caching_sha2_password_auto_generate.test:49
select @@global.caching_sha2_password_auto_generate_rsa_keys;
--#
-- source: suite/auth_sec/t/plugin_auth_caching_sha2_password_auto_generate.test:54
show status like 'Caching_sha2_password_rsa_public_key';
--#
-- source: suite/auth_sec/t/plugin_auth_caching_sha2_password_pbkdf2.test:6
SELECT @@caching_sha2_password_storage_format INTO @saved_value;
--#
-- source: suite/auth_sec/t/random_password.test:7
SELECT @@GLOBAL.generated_random_password_length;
--#
-- source: suite/auth_sec/t/random_password.test:8
SELECT @@SESSION.generated_random_password_length;
--#
-- source: suite/auth_sec/t/random_password.test:11
CREATE USER u1 IDENTIFIED BY RANDOM PASSWORD, u2 IDENTIFIED BY RANDOM PASSWORD, u3 IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:13
CREATE USER u4 IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:20
select current_user;
--#
-- source: suite/auth_sec/t/random_password.test:63
set session generated_random_password_length=6;
--#
-- source: suite/auth_sec/t/random_password.test:69
set session generated_random_password_length=66;
--#
-- source: suite/auth_sec/t/random_password.test:76
DROP USER u1,u2,u3,u4,foo;
--#
-- source: suite/auth_sec/t/random_password.test:79
CREATE USER usr IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:98
DROP USER usr1;
--#
-- source: suite/auth_sec/t/random_password.test:110
CREATE USER 'usr'@'localhost' IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:113
ALTER USER 'usr'@'localhost' IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:118
DROP USER 'usr'@'localhost';
--#
-- source: suite/auth_sec/t/random_password.test:123
CREATE USER 'usr' IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:126
ALTER USER 'usr' IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:131
DROP USER 'usr';
--#
-- source: suite/auth_sec/t/random_password.test:136
CREATE USER 'usr'@'%' IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:139
ALTER USER 'usr'@'%' IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:144
DROP USER 'usr'@'%';
--#
-- source: suite/auth_sec/t/random_password.test:152
ALTER USER usr IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:162
CREATE USER usr@localhost IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:165
ALTER USER usr@localhost IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:170
DROP USER usr@localhost;
--#
-- source: suite/auth_sec/t/random_password.test:175
CREATE USER usr@'%' IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:178
ALTER USER usr@'%' IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:183
DROP USER usr@'%';
--#
-- source: suite/auth_sec/t/random_password.test:188
CREATE USER 'usr'@localhost IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:191
ALTER USER 'usr'@localhost IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:196
DROP USER 'usr'@localhost;
--#
-- source: suite/auth_sec/t/random_password.test:201
CREATE USER usr@'localhost' IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:204
ALTER USER usr@'localhost' IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:209
DROP USER usr@'localhost';
--#
-- source: suite/auth_sec/t/random_password.test:214
CREATE USER usr IDENTIFIED BY Random Password;
--#
-- source: suite/auth_sec/t/random_password.test:218
CREATE USER usr IDENTIFIED BY random password;
--#
-- source: suite/auth_sec/t/random_password.test:222
CREATE USER usr IDENTIFIED BY rANDOm PASSword;
--#
-- source: suite/auth_sec/t/random_password.test:228
CREATE USER usr1 IDENTIFIED BY RANDOM PASSWORD,
     usr2 IDENTIFIED BY RANDOM PASSWORD,
     usr3 IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:233
ALTER USER usr1 IDENTIFIED BY RANDOM PASSWORD,
     usr2 IDENTIFIED BY RANDOM PASSWORD,
     usr3 IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:238
DROP USER usr2;
--#
-- source: suite/auth_sec/t/random_password.test:239
DROP USER usr3;
--#
-- source: suite/auth_sec/t/random_password.test:250
CREATE USER usr IDENTIFIED BY RANDOM;
--#
-- source: suite/auth_sec/t/random_password.test:254
CREATE USER usr IDENTIFIED BY RANDOM PASSWD;
--#
-- source: suite/auth_sec/t/random_password.test:258
CREATE USER usr IDENTIFIED RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:262
CREATE USER usr BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:270
ALTER USER usr IDENTIFIED BY RANDOM;
--#
-- source: suite/auth_sec/t/random_password.test:274
ALTER USER usr IDENTIFIED BY RANDOM PASSWD;
--#
-- source: suite/auth_sec/t/random_password.test:278
ALTER USER usr IDENTIFIED RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:282
ALTER USER usr BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:320
CREATE USER usr_temp IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:350
ALTER USER usr_temp IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:356
CREATE USER usr_ntemp IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:363
DROP USER usr_temp;
--#
-- source: suite/auth_sec/t/random_password.test:378
GRANT ALL ON *.* TO usr;
--#
-- source: suite/auth_sec/t/random_password.test:462
DROP USER usr_ntemp;
--#
-- source: suite/auth_sec/t/random_password.test:472
GRANT INSERT ON *.* TO usr_temp;
--#
-- source: suite/auth_sec/t/random_password.test:496
CREATE USER usr IDENTIFIED by 'foobar';
--#
-- source: suite/auth_sec/t/random_password.test:533
CREATE USER usr;
--#
-- source: suite/auth_sec/t/random_password.test:571
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS ADDITIONAL_PASSWORD_FOR_USR FROM mysql.user WHERE user LIKE 'usr';
--#
-- source: suite/auth_sec/t/random_password.test:582
SET @pswd1=(SELECT JSON_EXTRACT(mysql.user.user_attributes,
'$.additional_password') FROM mysql.user WHERE user LIKE 'usr');
--#
-- source: suite/auth_sec/t/random_password.test:593
SET @pswd2=(SELECT JSON_EXTRACT(mysql.user.user_attributes,
'$.additional_password') FROM mysql.user WHERE user LIKE 'usr');
--#
-- source: suite/auth_sec/t/random_password.test:597
SELECT @pswd1 <> @pswd2 AS ADDITIONAL_PASSWORD_CHANGED;
--#
-- source: suite/auth_sec/t/random_password.test:619
SELECT COUNT(*) AS ADDITIONAL_PASSWORD_FOR_USR FROM mysql.user
WHERE user LIKE 'usr';
--#
-- source: suite/auth_sec/t/random_password.test:622
SET @pswd3=(SELECT JSON_EXTRACT(mysql.user.user_attributes,
'$.additional_password') FROM mysql.user WHERE user LIKE 'usr');
--#
-- source: suite/auth_sec/t/random_password.test:626
SELECT @pswd2 = @pswd3 AS ADDITIONAL_PASSWORD_NOT_CHANGED;
--#
-- source: suite/auth_sec/t/random_password.test:649
ALTER USER usr@localhost DISCARD OLD PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:690
select CURRENT_USER();
--#
-- source: suite/auth_sec/t/random_password.test:719
ALTER USER usr IDENTIFIED BY RANDOM PASSWORD REPLACE 'qrst';
--#
-- source: suite/auth_sec/t/random_password.test:735
CREATE USER usr1@localhost IDENTIFIED BY RANDOM PASSWORD, usr2@localhost IDENTIFIED BY RANDOM PASSWORD, usr3@localhost IDENTIFIED BY RANDOM PASSWORD ;
--#
-- source: suite/auth_sec/t/random_password.test:794
DROP USER usr1@localhost;
--#
-- source: suite/auth_sec/t/random_password.test:795
DROP USER usr2@localhost;
--#
-- source: suite/auth_sec/t/random_password.test:796
DROP USER usr3@localhost;
--#
-- source: suite/auth_sec/t/random_password.test:864
CREATE USER usr1 IDENTIFIED BY RANDOM PASSWORD, usr2 IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:870
ALTER USER usr1 IDENTIFIED BY RANDOM PASSWORD, usr2 IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:881
DROP USER usr1, usr2;
--#
-- source: suite/auth_sec/t/random_password.test:888
SHOW VARIABLES LIKE 'generated_random_password_length';
--#
-- source: suite/auth_sec/t/random_password.test:890
SELECT @@LOCAL.generated_random_password_length;
--#
-- source: suite/auth_sec/t/random_password.test:892
SELECT @@generated_random_password_length;
--#
-- source: suite/auth_sec/t/random_password.test:899
SET SESSION generated_random_password_length = 30;
--#
-- source: suite/auth_sec/t/random_password.test:907
SET @@SESSION.generated_random_password_length = 50;
--#
-- source: suite/auth_sec/t/random_password.test:917
SET @@generated_random_password_length = 80;
--#
-- source: suite/auth_sec/t/random_password.test:921
SET generated_random_password_length = 90;
--#
-- source: suite/auth_sec/t/random_password.test:925
SET SESSION generated_random_password_length = DEFAULT;
--#
-- source: suite/auth_sec/t/random_password.test:946
SET @@SESSION.generated_random_password_length = 5;
--#
-- source: suite/auth_sec/t/random_password.test:950
SET @@SESSION.generated_random_password_length = 4;
--#
-- source: suite/auth_sec/t/random_password.test:965
SET @@LOCAL.generated_random_password_length = '4';
--#
-- source: suite/auth_sec/t/random_password.test:968
SET LOCAL generated_random_password_length = '10';
--#
-- source: suite/auth_sec/t/random_password.test:974
SET SESSION generated_random_password_length = 800000000000000000000000000000000000;
--#
-- source: suite/auth_sec/t/random_password.test:982
SET LOCAL generated_random_password_length = -10;
--#
-- source: suite/auth_sec/t/random_password.test:999
SET @@SESSION.generated_random_password_length = 255;
--#
-- source: suite/auth_sec/t/random_password.test:1003
SET @@SESSION.generated_random_password_length = 256;
--#
-- source: suite/auth_sec/t/random_password.test:1333
SET @@SESSION.generated_random_password_length = 0;
--#
-- source: suite/auth_sec/t/random_password.test:1396
SET @@SESSION.generated_random_password_length = 48;
--#
-- source: suite/auth_sec/t/random_password.test:1401
GRANT SYSTEM_VARIABLES_ADMIN ON *.* TO usr;
--#
-- source: suite/auth_sec/t/random_password.test:1419
REVOKE SYSTEM_VARIABLES_ADMIN ON *.* FROM usr;
--#
-- source: suite/auth_sec/t/random_password.test:1421
drop user usr;
--#
-- source: suite/auth_sec/t/require_secure_transport.test:11
CREATE USER 'user_requiressl'@'localhost' REQUIRE SSL;
--#
-- source: suite/auth_sec/t/require_secure_transport.test:12
GRANT ALL PRIVILEGES ON *.* TO 'user_requiressl'@'localhost';
--#
-- source: suite/auth_sec/t/require_secure_transport.test:99
DROP USER 'user_tcp'@'127.0.0.1', 'user_ssl'@'127.0.0.1', 'user_requiressl'@'localhost';
--#
-- source: suite/auth_sec/t/secure_file_priv_null.test:17
show variables like 'secure_file_priv';
--#
-- source: suite/auth_sec/t/secure_file_priv_null.test:21
drop table if exists secure_file_priv_test_null;
--#
-- source: suite/auth_sec/t/secure_file_priv_null.test:23
create table secure_file_priv_test_null(c1 int);
--#
-- source: suite/auth_sec/t/secure_file_priv_null.test:24
insert into secure_file_priv_test_null values (1), (2), (3), (4);
--#
-- source: suite/auth_sec/t/secure_file_priv_null.test:29
drop table secure_file_priv_test_null;
--#
-- source: suite/auth_sec/t/secure_file_priv_warnings.test:22
SHOW VARIABLES LIKE 'secure_file_priv';
--#
-- source: suite/auth_sec/t/server_send_client_plugin.test:10
SELECT user,plugin FROM mysql.user WHERE user='u1' or user='u2';
--#
-- source: suite/auth_sec/t/server_send_client_plugin.test:20
SELECT @@debug,current_user();
--#
-- source: suite/auth_sec/t/server_withssl_client_withoutssl.test:34
call mtr.add_suppression(".*SSL.*");
--#
-- source: suite/auth_sec/t/server_withssl_client_withoutssl.test:232
GRANT ALL on *.* to 'Tanjotuser1'@'localhost';
--#
-- source: suite/auth_sec/t/skip_grant_protocols_windows.test:26
SELECT CURRENT_USER;
--#
-- source: suite/auth_sec/t/ssl_auto_detect.test:12
call mtr.add_suppression(".*SSL_CTX_set_default_verify_paths failed");
--#
-- source: suite/auth_sec/t/ssl_auto_detect.test:50
SELECT VALUE FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_main' AND PROPERTY = 'Enabled';
--#
-- source: suite/auth_sec/t/ssl_auto_detect.test:54
SHOW VARIABLES LIKE 'ssl_ca';
--#
-- source: suite/auth_sec/t/ssl_auto_detect.test:55
SHOW VARIABLES LIKE 'ssl_cert';
--#
-- source: suite/auth_sec/t/ssl_auto_detect.test:56
SHOW VARIABLES LIKE 'ssl_key';
--#
-- source: suite/auth_sec/t/ssl_mode.test:7
CREATE USER 'user1'@'%' require ssl;
--#
-- source: suite/auth_sec/t/ssl_mode.test:8
grant all on *.* to 'user1'@'%' ;
--#
-- source: suite/auth_sec/t/status_tls_library_version.test:6
SELECT "PASSED" AS TEST_RESULT FROM performance_schema.global_status
  WHERE VARIABLE_NAME='Tls_library_version' AND LENGTH(VARIABLE_VALUE) > 0;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:15
CREATE USER sys_user, non_sys_user;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:16
CREATE ROLE system_user_role;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:17
GRANT SYSTEM_USER ON *.* TO system_user_role;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:18
GRANT CONNECTION_ADMIN ON *.* TO non_sys_user;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:37
GRANT SYSTEM_USER ON *.* TO sys_user;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:48
REVOKE SYSTEM_USER ON *.* FROM sys_user;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:67
GRANT SYSTEM_USER ON *.* TO sys_user,non_sys_user;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:87
REVOKE SYSTEM_USER ON *.* FROM non_sys_user, sys_user;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:93
GRANT system_user_role TO sys_user;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:96
SET ROLE system_user_role;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:105
GRANT system_user_role TO non_sys_user;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:129
SET ROLE ALL EXCEPT system_user_role;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:141
REVOKE system_user_role FROM non_sys_user;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:143
GRANT SELECT ON test.* TO sys_user;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:150
SET DEFAULT ROLE system_user_role TO sys_user;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:159
GRANT SYSTEM_USER ON *.* TO non_sys_user;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:172
REVOKE SYSTEM_USER ON *.* FROM non_sys_user;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:173
SET DEFAULT ROLE NONE TO sys_user;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:260
CREATE USER baz@localhost;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:261
GRANT EXECUTE ON *.* TO non_sys_user;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:262
GRANT EXECUTE ON *.* TO baz@localhost;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:263
GRANT system_user_role TO baz@localhost;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:264
CREATE DEFINER=baz@localhost PROCEDURE test.role_proc()SET ROLE system_user_role;
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:267
CALL role_proc();
--#
-- source: suite/auth_sec/t/system_user_kill_connection.test:279
GRANT CONNECTION_ADMIN ON *.* TO foo@localhost;
--#
-- source: suite/auth_sec/t/system_user_kill_query.test:19
GRANT CONNECTION_ADMIN, SYSTEM_VARIABLES_ADMIN ON *.* TO non_sys_user;
--#
-- source: suite/auth_sec/t/system_user_kill_query.test:20
GRANT SYSTEM_USER, CREATE, SELECT, INSERT, EXECUTE,
      SYSTEM_VARIABLES_ADMIN ON *.* TO sys_user;
--#
-- source: suite/auth_sec/t/system_user_kill_query.test:42
SET SESSION optimizer_search_depth=0;
--#
-- source: suite/auth_sec/t/system_user_kill_query.test:65
SET DEBUG_SYNC= 'before_join_optimize SIGNAL in_sync WAIT_FOR continue';
--#
-- source: suite/auth_sec/t/system_user_kill_query.test:72
SET DEBUG_SYNC= 'now WAIT_FOR in_sync';
--#
-- source: suite/auth_sec/t/system_user_kill_query.test:131
DROP USER sys_user, non_sys_user;
--#
-- source: suite/auth_sec/t/system_user_priv.test:18
CREATE USER sys_usr IDENTIFIED BY 'pwd';
--#
-- source: suite/auth_sec/t/system_user_priv.test:19
SHOW GRANTS FOR sys_usr;
--#
-- source: suite/auth_sec/t/system_user_priv.test:20
GRANT SYSTEM_USER ON *.* TO sys_usr WITH GRANT OPTION;
--#
-- source: suite/auth_sec/t/system_user_priv.test:25
CREATE USER non_sys_usr IDENTIFIED BY 'pwd';
--#
-- source: suite/auth_sec/t/system_user_priv.test:26
GRANT ALL ON *.* TO non_sys_usr;
--#
-- source: suite/auth_sec/t/system_user_priv.test:27
REVOKE SYSTEM_USER ON *.* FROM non_sys_usr;
--#
-- source: suite/auth_sec/t/system_user_priv.test:30
REVOKE UPDATE ON *.* FROM non_sys_usr;
--#
-- source: suite/auth_sec/t/system_user_priv.test:36
CREATE ROLE sys_role;
--#
-- source: suite/auth_sec/t/system_user_priv.test:37
SHOW GRANTS FOR sys_role;
--#
-- source: suite/auth_sec/t/system_user_priv.test:38
GRANT SYSTEM_USER ON *.* TO sys_role WITH GRANT OPTION;
--#
-- source: suite/auth_sec/t/system_user_priv.test:43
CREATE USER non_sys_role;
--#
-- source: suite/auth_sec/t/system_user_priv.test:44
GRANT ALL ON *.* TO non_sys_role;
--#
-- source: suite/auth_sec/t/system_user_priv.test:45
REVOKE SYSTEM_USER ON *.* FROM non_sys_role;
--#
-- source: suite/auth_sec/t/system_user_priv.test:55
CREATE USER test_usr;
--#
-- source: suite/auth_sec/t/system_user_priv.test:57
ALTER USER non_sys_usr IDENTIFIED BY 'pwd';
--#
-- source: suite/auth_sec/t/system_user_priv.test:59
RENAME USER non_sys_usr TO power_usr;
--#
-- source: suite/auth_sec/t/system_user_priv.test:61
DROP USER non_sys_usr;
--#
-- source: suite/auth_sec/t/system_user_priv.test:70
ALTER USER test_user IDENTIFIED BY 'pwd';
--#
-- source: suite/auth_sec/t/system_user_priv.test:71
RENAME USER test_user TO temp_user;
--#
-- source: suite/auth_sec/t/system_user_priv.test:72
DROP USER temp_user;
--#
-- source: suite/auth_sec/t/system_user_priv.test:74
ALTER USER sys_usr IDENTIFIED BY 'pwd';
--#
-- source: suite/auth_sec/t/system_user_priv.test:76
RENAME USER sys_usr TO power_usr;
--#
-- source: suite/auth_sec/t/system_user_priv.test:78
DROP USER sys_usr;
--#
-- source: suite/auth_sec/t/system_user_priv.test:88
GRANT SYSTEM_USER ON *.* TO test_user;
--#
-- source: suite/auth_sec/t/system_user_priv.test:90
REVOKE SYSTEM_USER FROM sys_usr;
--#
-- source: suite/auth_sec/t/system_user_priv.test:92
GRANT SYSTEM_USER ON *.* TO sys_role;
--#
-- source: suite/auth_sec/t/system_user_priv.test:94
GRANT SYSTEM_USER ON *.* TO non_sys_role;
--#
-- source: suite/auth_sec/t/system_user_priv.test:96
REVOKE SYSTEM_USER ON *.* FROM sys_role;
--#
-- source: suite/auth_sec/t/system_user_priv.test:98
GRANT sys_role to test_user;
--#
-- source: suite/auth_sec/t/system_user_priv.test:100
GRANT sys_role TO test_user;
--#
-- source: suite/auth_sec/t/system_user_priv.test:101
SHOW GRANTS FOR test_user;
--#
-- source: suite/auth_sec/t/system_user_priv.test:104
REVOKE sys_role FROM test_user;
--#
-- source: suite/auth_sec/t/system_user_priv.test:145
GRANT SYSTEM_USER ON *.* TO 'test_role';
--#
-- source: suite/auth_sec/t/system_user_priv.test:161
GRANT sys_role TO r1;
--#
-- source: suite/auth_sec/t/system_user_priv.test:193
SELECT @@mandatory_roles;
--#
-- source: suite/auth_sec/t/system_user_priv.test:257
DROP ROLE r1, r2;
--#
-- source: suite/auth_sec/t/system_user_priv.test:273
CREATE TABLE test.t1 (c1 INT);
--#
-- source: suite/auth_sec/t/system_user_priv.test:274
CREATE DATABASE restricted;
--#
-- source: suite/auth_sec/t/system_user_priv.test:275
CREATE TABLE restricted.t1 (c1 int, restricted int);
--#
-- source: suite/auth_sec/t/system_user_priv.test:276
INSERT INTO restricted.t1 VALUES (1,2);
--#
-- source: suite/auth_sec/t/system_user_priv.test:277
GRANT SET_ANY_DEFINER ON *.* TO sys_usr;
--#
-- source: suite/auth_sec/t/system_user_priv.test:283
SELECT * FROM restricted.t1;
--#
-- source: suite/auth_sec/t/system_user_priv.test:285
CREATE DEFINER=root@localhost PROCEDURE p1() SELECT * FROM restricted.t1;
--#
-- source: suite/auth_sec/t/system_user_priv.test:288
CREATE DEFINER=root@localhost FUNCTION f1(i INT) RETURNS INT(10) DETERMINISTIC
RETURN i*10;
--#
-- source: suite/auth_sec/t/system_user_priv.test:291
SELECT f1(2);
--#
-- source: suite/auth_sec/t/system_user_priv.test:297
CREATE DEFINER=root@localhost PROCEDURE p2() SELECT * FROM restricted.t1;
--#
-- source: suite/auth_sec/t/system_user_priv.test:299
CREATE DEFINER=root@localhost FUNCTION f2(i INT) RETURNS INT(10) DETERMINISTIC
RETURN i*10;
--#
-- source: suite/auth_sec/t/system_user_priv.test:304
ALTER PROCEDURE test.p1 SQL SECURITY INVOKER;
--#
-- source: suite/auth_sec/t/system_user_priv.test:306
DROP PROCEDURE test.p1;
--#
-- source: suite/auth_sec/t/system_user_priv.test:308
ALTER FUNCTION test.f1 SQL SECURITY INVOKER;
--#
-- source: suite/auth_sec/t/system_user_priv.test:310
DROP FUNCTION test.f1;
--#
-- source: suite/auth_sec/t/system_user_priv.test:315
CREATE DEFINER=root@localhost TRIGGER test.tr1 BEFORE INSERT ON test.t1
FOR EACH ROW INSERT INTO restricted.t1 VALUES (1,1);
--#
-- source: suite/auth_sec/t/system_user_priv.test:318
INSERT INTO test.t1 VALUES (1);
--#
-- source: suite/auth_sec/t/system_user_priv.test:323
CREATE DEFINER=root@localhost TRIGGER test.tr2 BEFORE INSERT ON test.t1
FOR EACH ROW INSERT INTO restricted.t1 VALUES (1,1);
--#
-- source: suite/auth_sec/t/system_user_priv.test:329
GRANT INSERT(restricted) ON restricted.t1 TO sys_usr;
--#
-- source: suite/auth_sec/t/system_user_priv.test:332
CREATE DEFINER=root@localhost SQL SECURITY DEFINER VIEW v1 AS
SELECT a.restricted FROM restricted.t1 as a;
--#
-- source: suite/auth_sec/t/system_user_priv.test:338
CREATE DEFINER=root@localhost SQL SECURITY DEFINER VIEW v2 AS
SELECT a.restricted FROM restricted.t1 as a;
--#
-- source: suite/auth_sec/t/system_user_priv.test:341
ALTER ALGORITHM=MERGE VIEW v1 AS SELECT a.restricted FROM restricted.t1 as a;
--#
-- source: suite/auth_sec/t/system_user_priv.test:348
CREATE DEFINER=root@localhost EVENT test.eve1 ON SCHEDULE AT
CURRENT_TIMESTAMP + INTERVAL 2 HOUR
DO BEGIN
  INSERT INTO restricted.t1 VALUES (5,5);
END ;$$
DELIMITER ;$$
connection non_sys_usr_con;
DELIMITER;
--#
-- source: suite/auth_sec/t/system_user_priv.test:357
CREATE DEFINER=root@localhost EVENT test.eve2 ON SCHEDULE AT
CURRENT_TIMESTAMP + INTERVAL 2 SECOND
DO BEGIN
  INSERT INTO restricted.t1 VALUES (5,5);
END ;$$
DELIMITER ;$$
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
ALTER EVENT test.eve1 RENAME TO test.eve2;
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
DROP EVENT test.eve1;
--echo 
connection default;
DROP TRIGGER test.tr1;
DROP PROCEDURE p1;
DROP FUNCTION f1;
DROP DATABASE restricted;
DROP VIEW test.v1;
DROP TABLE test.t1;
DROP EVENT test.eve1;
--echo 
--echo 
--echo 
--echo 
USE test;
CREATE TABLE test.t1 (c1 int, c2 int);
INSERT INTO test.t1 VALUES(1,2);
CREATE USER test_user@localhost;
GRANT sys_role TO test_user@localhost;
GRANT ALL ON test.* TO test_user@localhost;
GRANT EXECUTE ON *.*  TO test_user@localhost;
--echo
--echo 
--echo 
CREATE DEFINER=test_user@localhost PROCEDURE p1() SELECT * FROM test.t1;
SHOW GRANTS FOR test_user@localhost;
connection non_sys_usr_con;
CALL p1();
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
ALTER PROCEDURE test.p1 SQL SECURITY INVOKER;
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
DROP PROCEDURE test.p1;
--echo 
connection default;
CREATE DEFINER=test_user@localhost FUNCTION f1(i INT) RETURNS INT(10) DETERMINISTIC
RETURN i*10;
connection non_sys_usr_con;
SELECT f1(2);
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
ALTER FUNCTION test.f1 SQL SECURITY INVOKER;
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
DROP FUNCTION test.f1;
--echo 
connection default;
CREATE DEFINER=test_user@localhost SQL SECURITY DEFINER VIEW v1 AS
SELECT a.c1 FROM test.t1 as a;
SELECT * FROM v1;
connection non_sys_usr_con;
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
ALTER VIEW v1 AS SELECT a.c1 FROM test.t1 as a;
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
DROP VIEW v1;
--echo
--echo 
connection default;
DELIMITER;
--#
-- source: suite/auth_sec/t/tls.test:15
call mtr.add_suppression("Failed to set up SSL because of");
--#
-- source: suite/auth_sec/t/tls.test:16
call mtr.add_suppression("Plugin mysqlx reported: 'Failed at SSL configuration");
--#
-- source: suite/auth_sec/t/tls_sni.test:19
SHOW SESSION STATUS LIKE 'Tls_sni_server_name';
--#
-- source: suite/auth_sec/t/tls_sni.test:20
CREATE TABLE init_connect_log(SNI_VALUE VARCHAR(256) CHARACTER SET latin1);
--#
-- source: suite/auth_sec/t/tls_sni.test:22
CREATE USER wl14839;
--#
-- source: suite/auth_sec/t/tls_sni.test:23
GRANT INSERT,SELECT ON test.init_connect_log TO wl14839;
--#
-- source: suite/auth_sec/t/tls_sni.test:28
SELECT * FROM init_connect_log;
--#
-- source: suite/auth_sec/t/tls_sni.test:29
DELETE FROM init_connect_log;
--#
-- source: suite/auth_sec/t/tls_sni.test:135
REVOKE INSERT,SELECT ON test.init_connect_log FROM wl14839;
--#
-- source: suite/auth_sec/t/tls_sni.test:136
DROP USER wl14839;
--#
-- source: suite/auth_sec/t/tls_sni.test:138
DROP TABLE init_connect_log;
--#
-- source: suite/auth_sec/t/user_attributes_column.test:18
SELECT user, user_attributes FROM mysql.user WHERE user = 'foo';
--#
-- source: suite/auth_sec/t/user_attributes_column.test:19
GRANT INSERT ON *.* TO foo;
--#
-- source: suite/auth_sec/t/user_attributes_column.test:25
GRANT INSERT ON mysql.* TO foo;
--#
-- source: suite/auth_sec/t/user_attributes_column.test:31
CREATE USER foo@localhost FAILED_LOGIN_ATTEMPTS 4 PASSWORD_LOCK_TIME 6;
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:13
SELECT @@ssl_cipher INTO @saved_ssl_cipher;
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:14
SELECT @@admin_ssl_cipher INTO @saved_admin_ssl_cipher;
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:15
SELECT @@tls_ciphersuites INTO @saved_tls_ciphersuites;
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:16
SELECT @@admin_tls_ciphersuites INTO @saved_admin_tls_ciphersuites;
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:18
CREATE DATABASE cipher_db;
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:19
CREATE TABLE cipher_db.ciphers_data(ciphers JSON);
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:27
INSERT INTO cipher_db.ciphers_data VALUES ('["ECDHE-RSA-AES128-GCM-SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:29
TRUNCATE TABLE cipher_db.ciphers_data;
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:32
INSERT INTO cipher_db.ciphers_data VALUES ('["ECDHE-RSA-AES128-GCM-SHA256",
                                             "ECDHE-RSA-AES256-GCM-SHA384"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:38
INSERT INTO cipher_db.ciphers_data VALUES ('["ECDHE-RSA-AES128-SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:43
INSERT INTO cipher_db.ciphers_data VALUES ('["ECDHE-RSA-AES128-SHA256",
                                             "DHE-RSA-AES256-SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:49
INSERT INTO cipher_db.ciphers_data VALUES ('["ECDHE-RSA-AES128-GCM-SHA256",
                                             "ECDHE-RSA-AES128-SHA256",
                                             "DHE-RSA-AES256-SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:56
INSERT INTO cipher_db.ciphers_data VALUES ('["!ECDHE-RSA-AES128-SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:61
INSERT INTO cipher_db.ciphers_data VALUES ('["!ECDHE-RSA-AES128-GCM-SHA256",
                                             "!ECDHE-RSA-AES256-GCM-SHA384"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:67
INSERT INTO cipher_db.ciphers_data VALUES ('["ECDHE-RSA-AES128-GCM-SHA256",
                                             "!ECDHE-RSA-AES128-SHA256",
                                             "!DHE-RSA-AES256-SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:76
INSERT INTO cipher_db.ciphers_data VALUES ('["TLS_AES_128_GCM_SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:81
INSERT INTO cipher_db.ciphers_data VALUES ('["TLS_AES_128_GCM_SHA256",
                                             "TLS_AES_256_GCM_SHA384"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:87
INSERT INTO cipher_db.ciphers_data VALUES ('["TLS_AES_128_CCM_8_SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:92
INSERT INTO cipher_db.ciphers_data VALUES ('["TLS_AES_128_GCM_SHA256",
                                             "TLS_AES_128_CCM_8_SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:98
INSERT INTO cipher_db.ciphers_data VALUES ('["!TLS_AES_128_CCM_8_SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:103
INSERT INTO cipher_db.ciphers_data VALUES ('["TLS_AES_128_GCM_SHA256",
                                             "TLS_AES_128_CCM_8_SHA256",
                                             "TLS_CHACHA20_POLY1305_SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:110
INSERT INTO cipher_db.ciphers_data VALUES ('["TLS_AES_128_GCM_SHA256",
                                             "!TLS_AES_128_CCM_8_SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:126
DROP DATABASE cipher_db;
--#
-- source: suite/auth_sec/t/wl15751_validate_password_changed_characters.test:21
CREATE USER wl15751_user_c PASSWORD REQUIRE CURRENT;
--#
-- source: suite/auth_sec/t/wl15751_validate_password_changed_characters.test:22
CREATE USER wl15751_user_o PASSWORD REQUIRE CURRENT OPTIONAL;
--#
-- source: suite/auth_sec/t/wl15751_validate_password_changed_characters.test:23
CREATE USER wl15751_user_d;
--#
-- source: suite/auth_sec/t/wl15751_validate_password_changed_characters.test:24
CREATE USER wl15751_user_p PASSWORD REQUIRE CURRENT;
--#
-- source: suite/auth_sec/t/wl15751_validate_password_changed_characters.test:25
GRANT CREATE USER ON *.* TO wl15751_user_p;
--#
-- source: suite/auth_sec/t/wl15751_validate_password_changed_characters.test:42
ALTER USER CURRENT_USER() IDENTIFIED BY 'Abcd1234@';
--#
-- source: suite/auth_sec/t/wl15751_validate_password_changed_characters.test:46
ALTER USER CURRENT_USER() IDENTIFIED BY 'Abcd1234@' REPLACE '';
--#
-- source: suite/auth_sec/t/wl15751_validate_password_changed_characters.test:63
ALTER USER CURRENT_USER() IDENTIFIED BY 'Abcd1234@' REPLACE 'Abcd1234@';
--#
-- source: suite/auth_sec/t/wl15751_validate_password_changed_characters.test:103
ALTER USER CURRENT_USER() IDENTIFIED BY 'AbcD01234@@' REPLACE 'Abcd1234@';
--#
-- source: suite/auth_sec/t/wl15751_validate_password_changed_characters.test:105
ALTER USER CURRENT_USER() IDENTIFIED BY 'AbccD01234@@' REPLACE 'Abcd1234@';
--#
-- source: suite/auth_sec/t/wl15751_validate_password_changed_characters.test:107
ALTER USER CURRENT_USER() IDENTIFIED BY 'AbccDD001234@@' REPLACE 'Abcd1234@';
--#
-- source: suite/auth_sec/t/wl15751_validate_password_changed_characters.test:136
ALTER USER CURRENT_USER() IDENTIFIED BY 'AbPq01234@%' REPLACE 'Abcd1234@';
--#
-- source: suite/auth_sec/t/wl15751_validate_password_changed_characters.test:155
ALTER USER CURRENT_USER() IDENTIFIED BY 'FghIj56789#?' REPLACE 'AbPq01234@%';
--#
-- source: suite/auth_sec/t/wl15751_validate_password_changed_characters.test:187
SHOW VARIABLES LIKE '%validate_password%';
--#
-- source: suite/auth_sec/t/wl15751_validate_password_changed_characters.test:203
ALTER USER CURRENT_USER() IDENTIFIED BY 'Ab12*&' REPLACE 'FghIj56789#?';
--#
-- source: suite/auth_sec/t/wl15751_validate_password_changed_characters.test:205
ALTER USER CURRENT_USER() IDENTIFIED BY 'Abcdef*&' REPLACE 'FghIj56789#?';
--#
-- source: suite/auth_sec/t/wl15751_validate_password_changed_characters.test:207
ALTER USER CURRENT_USER() IDENTIFIED BY 'Abcd1234' REPLACE 'FghIj56789#?';
--#
-- source: suite/auth_sec/t/wl15751_validate_password_changed_characters.test:238
ALTER USER CURRENT_USER() IDENTIFIED BY 'FghIj56789#?';
--#
-- source: suite/auth_sec/t/wl15751_validate_password_changed_characters.test:245
DROP USER wl15751_user_c, wl15751_user_o, wl15751_user_d, wl15751_user_p;
--#
-- source: suite/binlog/t/binlog_after_commit_order_info_schema.test:48
SET DEBUG_SYNC= 'bgc_after_enrolling_for_after_commit_stage SIGNAL signal.after_commit_reached WAIT_FOR signal.after_commit_unblocked';
--#
-- source: suite/binlog/t/binlog_after_commit_order_info_schema.test:56
SET DEBUG_SYNC= "now WAIT_FOR signal.after_commit_reached";
--#
-- source: suite/binlog/t/binlog_after_commit_order_info_schema.test:81
SET DEBUG_SYNC= "now SIGNAL signal.after_commit_unblocked";
--#
-- source: suite/binlog/t/binlog_atomic_ddl_rollback.test:19
CREATE VIEW v_12 AS SELECT t1.a AS a, t2.a AS b FROM t1,t2;
--#
-- source: suite/binlog/t/binlog_atomic_ddl_rollback.test:22
CREATE TEMPORARY TABLE tmp (a INT) ENGINE=innodb;
--#
-- source: suite/binlog/t/binlog_atomic_ddl_rollback.test:25
SET DEBUG_SYNC= 'action_after_write_bin_log WAIT_FOR continue';
--#
-- source: suite/binlog/t/binlog_atomic_ddl_rollback.test:41
DELETE FROM tmp;
--#
-- source: suite/binlog/t/binlog_atomic_ddl_rollback.test:54
DROP VIEW v_12;
--#
-- source: suite/binlog/t/binlog_backup_lock_purge_binary_logs.test:30
CREATE TABLE t1 (c INT);
--#
-- source: suite/binlog/t/binlog_backup_locked_by_flush_logs.test:52
SET SESSION lock_wait_timeout = 1;
--#
-- source: suite/binlog/t/binlog_bgc_ticket_manager_stress.test:6
CREATE TABLE t (
  c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  c2 INT,
  c3 DATETIME DEFAULT CURRENT_TIMESTAMP);
--#
-- source: suite/binlog/t/binlog_cache_temp_file_encrypt_cover.test:34
CREATE TABLE t1 (c1 TEXT);
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:37
call mtr.add_suppression("An error occurred during flush stage of the commit");
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:38
call mtr.add_suppression("Attempting backtrace. You can use the following information to find out*");
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:39
call mtr.add_suppression(".*Error writing file.*");
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:41
CREATE TABLE t1(c1 varchar(8192));
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:42
CREATE TABLE t2(c1 varchar(8192));
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:43
CREATE TABLE t3(c1 varchar(8192));
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:54
INSERT INTO t1 VALUES (repeat('a', 2048));
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:57
SAVEPOINT sp1;
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:58
INSERT INTO t2 VALUES (repeat('a', 4096));
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:59
INSERT INTO t3 VALUES (repeat('b', 4096));
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:63
SET SESSION debug = "+d,simulate_error_during_flush_cache_to_file";
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:64
ROLLBACK TO sp1;
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:65
SET SESSION debug = "-d,simulate_error_during_flush_cache_to_file";
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:67
INSERT INTO t1 VALUES (repeat('c', 8192));
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:78
INSERT INTO t1 VALUES (repeat('a', 8192));
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:108
SET SESSION debug = "+d,fault_injection_reinit_io_cache_while_flushing_to_file";
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:111
SET SESSION debug = "-d,fault_injection_reinit_io_cache_while_flushing_to_file";
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:141
select @@global.binlog_cache_size;
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:147
INSERT INTO t2 VALUES (repeat('b', 8192));
--#
-- source: suite/binlog/t/binlog_check_flush_log_assertion.test:24
call mtr.add_suppression("Can't generate a unique log-filename");
--#
-- source: suite/binlog/t/binlog_check_flush_log_assertion.test:25
call mtr.add_suppression("MYSQL_BIN_LOG::open failed to generate new file name.");
--#
-- source: suite/binlog/t/binlog_check_flush_log_assertion.test:26
call mtr.add_suppression("Failed to locate old binlog or relay log files");
--#
-- source: suite/binlog/t/binlog_check_flush_log_assertion.test:27
call mtr.add_suppression('Could not open .*');
--#
-- source: suite/binlog/t/binlog_checksum.test:12
set @save_binlog_checksum = @@global.binlog_checksum;
--#
-- source: suite/binlog/t/binlog_checksum.test:13
set @save_source_verify_checksum = @@global.source_verify_checksum;
--#
-- source: suite/binlog/t/binlog_collation_assert.test:15
SET @session_start_value = @@collation_database;
--#
-- source: suite/binlog/t/binlog_collation_assert.test:17
CREATE DATABASE collation_test DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_as_ci;
--#
-- source: suite/binlog/t/binlog_collation_assert.test:19
USE collation_test;
--#
-- source: suite/binlog/t/binlog_collation_assert.test:20
SET @@session.collation_database='utf8mb4_vi_0900_as_cs';
--#
-- source: suite/binlog/t/binlog_collation_assert.test:24
DROP DATABASE collation_test;
--#
-- source: suite/binlog/t/binlog_compression_mem_usage.test:34
SELECT @@global.binlog_transaction_compression;
--#
-- source: suite/binlog/t/binlog_compression_mem_usage.test:36
CREATE TABLE t1 (f1 LONGTEXT, b int PRIMARY KEY);
--#
-- source: suite/binlog/t/binlog_compression_perf_schema_recover.test:36
XA START '1';
--#
-- source: suite/binlog/t/binlog_compression_perf_schema_recover.test:37
INSERT INTO t1 VALUES (10), (11), (12);
--#
-- source: suite/binlog/t/binlog_compression_perf_schema_recover.test:38
XA END '1';
--#
-- source: suite/binlog/t/binlog_compression_perf_schema_recover.test:39
XA PREPARE '1';
--#
-- source: suite/binlog/t/binlog_compression_perf_schema_recover.test:50
XA COMMIT '1';
--#
-- source: suite/binlog/t/binlog_compression_size_higher.test:30
CREATE TABLE t1 (id bigint NOT NULL AUTO_INCREMENT PRIMARY KEY,
                 x mediumblob NOT NULL) ENGINE=InnoDB;
--#
-- source: suite/binlog/t/binlog_compression_size_higher.test:35
PREPARE s FROM "INSERT INTO t1 (x) VALUES (?)";
--#
-- source: suite/binlog/t/binlog_compression_size_higher.test:36
SET @a = LOAD_FILE('../../std_data/binlog_compression.gz');
--#
-- source: suite/binlog/t/binlog_crash_safe_master_checksum.test:27
call mtr.add_suppression("Attempting backtrace");
--#
-- source: suite/binlog/t/binlog_crash_safe_master_checksum.test:28
call mtr.add_suppression("allocated tablespace *., old maximum was 0");
--#
-- source: suite/binlog/t/binlog_crash_safe_master_checksum.test:29
call mtr.add_suppression("Error in Log_event::read_log_event()");
--#
-- source: suite/binlog/t/binlog_crash_safe_master_checksum.test:30
call mtr.add_suppression("Buffered warning: Performance schema disabled");
--#
-- source: suite/binlog/t/binlog_crash_safe_master_checksum.test:34
CREATE TABLE t1(a LONGBLOB) ENGINE=INNODB;
--#
-- source: suite/binlog/t/binlog_crash_safe_master_checksum.test:44
INSERT INTO t1 (a) VALUES (REPEAT('a',1));
--#
-- source: suite/binlog/t/binlog_crash_safe_master_checksum.test:48
INSERT INTO t1 (a) VALUES (REPEAT('a',2));
--#
-- source: suite/binlog/t/binlog_crash_safe_master_checksum.test:52
INSERT INTO t1 (a) VALUES (REPEAT('a',3));
--#
-- source: suite/binlog/t/binlog_create_drop_temporary_table.test:26
SET @@session.binlog_format= MIXED;
--#
-- source: suite/binlog/t/binlog_create_drop_temporary_table.test:27
SELECT @@session.binlog_format;
--#
-- source: suite/binlog/t/binlog_create_if_not_exists.test:31
SELECT routine_name FROM information_schema.routines WHERE routine_schema = "test";
--#
-- source: suite/binlog/t/binlog_create_if_not_exists.test:32
SELECT name FROM mysql.func WHERE name = 'metaphon';
--#
-- source: suite/binlog/t/binlog_create_if_not_exists.test:33
SELECT trigger_name FROM information_schema.triggers WHERE trigger_schema = "test";
--#
-- source: suite/binlog/t/binlog_create_if_not_exists.test:34
SELECT table_name FROM information_schema.views WHERE table_schema = "test";
--#
-- source: suite/binlog/t/binlog_database.test:6
set binlog_format=statement;
--#
-- source: suite/binlog/t/binlog_database.test:10
set binlog_format='row';
--#
-- source: suite/binlog/t/binlog_delete_and_flush_index.test:71
binlog-b34582.000001
EOF


FLUSH LOGS;
--#
-- source: suite/binlog/t/binlog_dmls_on_tmp_tables_readonly.test:21
DROP TABLE IF EXISTS t1 ;
--#
-- source: suite/binlog/t/binlog_dmls_on_tmp_tables_readonly.test:46
UPDATE t1 SET a=30 WHERE a=10;
--#
-- source: suite/binlog/t/binlog_dmls_on_tmp_tables_readonly.test:48
UPDATE t1 SET a=40 WHERE a=20;
--#
-- source: suite/binlog/t/binlog_dmls_on_tmp_tables_readonly.test:58
INSERT INTO t1 VALUES(50);
--#
-- source: suite/binlog/t/binlog_dmls_on_tmp_tables_readonly.test:64
SELECT @@GLOBAL.READ_ONLY;
--#
-- source: suite/binlog/t/binlog_dmls_on_tmp_tables_readonly.test:74
UPDATE t1 SET a=60 WHERE a=50;
--#
-- source: suite/binlog/t/binlog_drop_if_exists.test:48
DROP PROCEDURE IF EXISTS db_bug_13684.p;
--#
-- source: suite/binlog/t/binlog_drop_if_exists.test:49
DROP FUNCTION IF EXISTS db_bug_13684.f;
--#
-- source: suite/binlog/t/binlog_drop_if_exists.test:50
DROP TRIGGER IF EXISTS db_bug_13684.tr;
--#
-- source: suite/binlog/t/binlog_drop_if_exists.test:51
DROP VIEW IF EXISTS db_bug_13684.v;
--#
-- source: suite/binlog/t/binlog_drop_if_exists.test:52
DROP EVENT IF EXISTS db_bug_13684.e;
--#
-- source: suite/binlog/t/binlog_drop_if_exists.test:53
DROP TABLE IF EXISTS db_bug_13684.t;
--#
-- source: suite/binlog/t/binlog_drop_if_exists.test:54
DROP DATABASE IF EXISTS db_bug_13684;
--#
-- source: suite/binlog/t/binlog_drop_if_exists.test:67
CREATE DATABASE db_bug_13684;
--#
-- source: suite/binlog/t/binlog_drop_if_exists.test:69
CREATE TABLE db_bug_13684.t (a int);
--#
-- source: suite/binlog/t/binlog_drop_if_exists.test:71
CREATE EVENT db_bug_13684.e
  ON SCHEDULE AT CURRENT_TIMESTAMP + INTERVAL 1 HOUR
  DO
    UPDATE db_bug_13684.t SET a = a + 1;
--#
-- source: suite/binlog/t/binlog_drop_if_exists.test:76
CREATE VIEW db_bug_13684.v 
  AS SELECT * FROM db_bug_13684.t;
--#
-- source: suite/binlog/t/binlog_drop_if_exists.test:79
CREATE TRIGGER db_bug_13684.tr BEFORE INSERT ON db_bug_13684.t
  FOR EACH ROW BEGIN
  END;
--#
-- source: suite/binlog/t/binlog_drop_if_exists.test:83
CREATE PROCEDURE db_bug_13684.p (OUT p1 INT)
  BEGIN
  END;
--#
-- source: suite/binlog/t/binlog_encryption_random_access.test:18
CALL mtr.add_suppression('Unsafe statement written to the binary log using statement format');
--#
-- source: suite/binlog/t/binlog_encryption_random_access.test:29
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 TEXT, pos INT);
--#
-- source: suite/binlog/t/binlog_error_action.test:29
call mtr.add_suppression("Binlog_index::add_log_to_index failed to copy index file to crash safe index file.");
--#
-- source: suite/binlog/t/binlog_error_action.test:30
call mtr.add_suppression("Disk is full writing *");
--#
-- source: suite/binlog/t/binlog_error_action.test:31
call mtr.add_suppression("Retry in 60 secs. *");
--#
-- source: suite/binlog/t/binlog_error_action.test:32
call mtr.add_suppression("Error writing file*");
--#
-- source: suite/binlog/t/binlog_error_action.test:33
call mtr.add_suppression("Could not open .*");
--#
-- source: suite/binlog/t/binlog_error_action.test:34
call mtr.add_suppression("Could not use .*");
--#
-- source: suite/binlog/t/binlog_error_action.test:35
call mtr.add_suppression("The server was unable to create a new log file *");
--#
-- source: suite/binlog/t/binlog_error_action.test:37
call mtr.add_suppression("An error occurred during sync stage of the commit");
--#
-- source: suite/binlog/t/binlog_error_action.test:38
call mtr.add_suppression("Either disk is full or file system is read only");
--#
-- source: suite/binlog/t/binlog_error_action.test:39
call mtr.add_suppression("Can't open file:*");
--#
-- source: suite/binlog/t/binlog_error_action.test:40
call mtr.add_suppression("Can't generate a unique log-filename*");
--#
-- source: suite/binlog/t/binlog_error_action.test:67
SET SESSION debug="+d,fault_injection_updating_index";
--#
-- source: suite/binlog/t/binlog_error_action.test:79
SET SESSION debug="+d,simulate_disk_full_on_open_binlog";
--#
-- source: suite/binlog/t/binlog_error_action.test:89
SET SESSION debug="+d,fault_injection_init_name";
--#
-- source: suite/binlog/t/binlog_error_action.test:105
CREATE TABLE t1 ( f int );
--#
-- source: suite/binlog/t/binlog_error_action.test:119
CREATE TABLE t2 (f int );
--#
-- source: suite/binlog/t/binlog_error_action.test:122
SET SESSION debug="-d,fault_injection_updating_index";
--#
-- source: suite/binlog/t/binlog_error_action.test:135
SET SESSION debug="-d,simulate_disk_full_on_open_binlog";
--#
-- source: suite/binlog/t/binlog_error_action.test:147
SET SESSION debug="-d,fault_injection_init_name";
--#
-- source: suite/binlog/t/binlog_error_action.test:172
SET SESSION debug='+d,error_unique_log_filename';
--#
-- source: suite/binlog/t/binlog_error_action.test:247
SET SESSION debug ="+d,simulate_error_during_flush_cache_to_file";
--#
-- source: suite/binlog/t/binlog_error_action.test:285
SET SESSION debug = "+d,simulate_error_during_sync_binlog_file";
--#
-- source: suite/binlog/t/binlog_error_action.test:314
SET SESSION debug = "-d,simulate_error_during_sync_binlog_file";
--#
-- source: suite/binlog/t/binlog_error_action.test:328
SET SESSION debug = "+d,simulate_do_write_cache_failure";
--#
-- source: suite/binlog/t/binlog_error_action.test:387
SET DEBUG_SYNC = "bgc_before_flush_stage SIGNAL about_to_enter_flush_stage WAIT_FOR binlog_closed";
--#
-- source: suite/binlog/t/binlog_error_action.test:391
SET DEBUG_SYNC = "now wait_for about_to_enter_flush_stage";
--#
-- source: suite/binlog/t/binlog_error_action.test:394
SET DEBUG_SYNC = "after_binlog_closed_due_to_error SIGNAL binlog_closed";
--#
-- source: suite/binlog/t/binlog_error_action.test:408
DROP table t1, t2;
--#
-- source: suite/binlog/t/binlog_error_action.test:428
SET DEBUG_SYNC = "before_binlog_closed_due_to_error SIGNAL binlog_about_to_be_closed WAIT_FOR in_the_middle_of_flush_stage";
--#
-- source: suite/binlog/t/binlog_error_action.test:433
SET DEBUG_SYNC = "now wait_for binlog_about_to_be_closed";
--#
-- source: suite/binlog/t/binlog_error_action.test:436
SET DEBUG_SYNC = "waiting_in_the_middle_of_flush_stage SIGNAL in_the_middle_of_flush_stage";
--#
-- source: suite/binlog/t/binlog_error_action.test:470
SET DEBUG_SYNC = "before_binlog_closed_due_to_error SIGNAL binlog_about_to_be_closed WAIT_FOR another_group_encountered_flush_error";
--#
-- source: suite/binlog/t/binlog_error_action.test:478
SET DEBUG_SYNC = "before_binlog_closed_due_to_error SIGNAL another_group_encountered_flush_error";
--#
-- source: suite/binlog/t/binlog_expire_logs_seconds.test:151
CALL mtr.add_suppression("You need to use --log-bin to make --binlog-expire-logs-seconds");
--#
-- source: suite/binlog/t/binlog_expire_logs_seconds.test:152
CALL mtr.add_suppression("You need to use --log-bin to make --binlog-format");
--#
-- source: suite/binlog/t/binlog_foreign_key_parent_table_deleted.test:12
call mtr.add_suppression("Foreign Key referenced table test.t1 not found for foreign table test.t2");
--#
-- source: suite/binlog/t/binlog_foreign_key_parent_table_deleted.test:14
SET @saved_foreign_key_checks= @@session.foreign_key_checks;
--#
-- source: suite/binlog/t/binlog_foreign_key_parent_table_deleted.test:18
CREATE TABLE t2 (c1 INT PRIMARY KEY, FOREIGN KEY (c1) REFERENCES t1(c1));
--#
-- source: suite/binlog/t/binlog_foreign_key_parent_table_deleted.test:27
DELETE FROM t2 WHERE c1=1;
--#
-- source: suite/binlog/t/binlog_foreign_key_parent_table_deleted.test:31
SET @@session.foreign_key_checks= @saved_foreign_key_checks;
--#
-- source: suite/binlog/t/binlog_functional_index.test:11
SET @start_row_image_value = @@session.binlog_row_image;
--#
-- source: suite/binlog/t/binlog_functional_index.test:13
CREATE TABLE t1 (col1 INT, col2 INT NOT NULL, col3 INT, col4 INT, UNIQUE INDEX ((ABS(col2))));
--#
-- source: suite/binlog/t/binlog_functional_index.test:14
SET @@session.binlog_row_image = MINIMAL;
--#
-- source: suite/binlog/t/binlog_functional_index.test:15
INSERT INTO t1 VALUES (1, 2, 3, 4), (2, 3, 4, 5);
--#
-- source: suite/binlog/t/binlog_functional_index.test:16
UPDATE t1 SET col1 = 2 WHERE ABS(col2) = 2;
--#
-- source: suite/binlog/t/binlog_functional_index.test:17
SET @@session.binlog_row_image = FULL;
--#
-- source: suite/binlog/t/binlog_functional_index.test:18
INSERT INTO t1 VALUES (10, 20, 30, 40), (20, 30, 40, 50);
--#
-- source: suite/binlog/t/binlog_functional_index.test:19
UPDATE t1 SET col1 = 20 WHERE ABS(col2) = 20;
--#
-- source: suite/binlog/t/binlog_functional_index.test:20
SET @@session.binlog_row_image = NOBLOB;
--#
-- source: suite/binlog/t/binlog_functional_index.test:21
INSERT INTO t1 VALUES (100, 200, 300, 400), (200, 300, 400, 500);
--#
-- source: suite/binlog/t/binlog_functional_index.test:22
UPDATE t1 SET col1 = 200 WHERE ABS(col2) = 200;
--#
-- source: suite/binlog/t/binlog_functional_index.test:38
CREATE TABLE t1 (
  col1 INT NOT NULL
, col2 INT NOT NULL
, col3 INT NOT NULL
, UNIQUE INDEX idx1 ((ABS(col1))));
--#
-- source: suite/binlog/t/binlog_functional_index.test:43
INSERT INTO t1 VALUES (1, 1, 1);
--#
-- source: suite/binlog/t/binlog_functional_index.test:45
SET binlog_row_image = MINIMAL;
--#
-- source: suite/binlog/t/binlog_functional_index.test:46
UPDATE t1 SET col2 = 2 WHERE ABS(col1) = 1;
--#
-- source: suite/binlog/t/binlog_functional_index.test:48
SET binlog_row_image = FULL;
--#
-- source: suite/binlog/t/binlog_functional_index.test:49
UPDATE t1 SET col2 = 3 WHERE ABS(col1) = 1;
--#
-- source: suite/binlog/t/binlog_functional_index.test:51
SET binlog_row_image = NOBLOB;
--#
-- source: suite/binlog/t/binlog_functional_index.test:52
UPDATE t1 SET col2 = 4 WHERE ABS(col1) = 1;
--#
-- source: suite/binlog/t/binlog_functional_index.test:57
SET @@session.binlog_row_image = @start_row_image_value;
--#
-- source: suite/binlog/t/binlog_grant.test:12
set @saved_binlog_format = @@global.binlog_format;
--#
-- source: suite/binlog/t/binlog_grant.test:26
set session sql_log_bin = 1;
--#
-- source: suite/binlog/t/binlog_grant.test:42
set session binlog_format = 'row';
--#
-- source: suite/binlog/t/binlog_grant.test:62
GRANT REPLICATION CLIENT ON *.* TO 'mysqltest_1'@'localhost';
--#
-- source: suite/binlog/t/binlog_grant.test:83
CREATE USER b31869146@localhost;
--#
-- source: suite/binlog/t/binlog_grant.test:84
CREATE DATABASE b31869146_db;
--#
-- source: suite/binlog/t/binlog_grant.test:85
CREATE TABLE b31869146_db.t1 (a INT);
--#
-- source: suite/binlog/t/binlog_grant.test:86
GRANT SELECT,GRANT OPTION ON *.* TO b31869146@localhost AS 'root'@'localhost' WITH ROLE NONE;
--#
-- source: suite/binlog/t/binlog_grant.test:87
GRANT SELECT,GRANT OPTION ON b31869146_db.* TO b31869146@localhost;
--#
-- source: suite/binlog/t/binlog_grant.test:88
GRANT SELECT,GRANT OPTION ON b31869146_db.t1 TO b31869146@localhost;
--#
-- source: suite/binlog/t/binlog_grant.test:89
GRANT SELECT (a),GRANT OPTION ON b31869146_db.t1 TO b31869146@localhost;
--#
-- source: suite/binlog/t/binlog_grant.test:90
GRANT SELECT ON *.* TO b31869146@localhost WITH GRANT OPTION AS 'root'@'localhost' WITH ROLE NONE;
--#
-- source: suite/binlog/t/binlog_grant.test:91
GRANT SELECT ON b31869146_db.* TO b31869146@localhost WITH GRANT OPTION;
--#
-- source: suite/binlog/t/binlog_grant.test:92
GRANT SELECT ON b31869146_db.t1 TO b31869146@localhost WITH GRANT OPTION;
--#
-- source: suite/binlog/t/binlog_grant.test:93
GRANT SELECT (a) ON b31869146_db.t1 TO b31869146@localhost WITH GRANT OPTION;
--#
-- source: suite/binlog/t/binlog_grant.test:100
DROP USER b31869146@localhost;
--#
-- source: suite/binlog/t/binlog_grant.test:101
DROP DATABASE b31869146_db;
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:33
CREATE USER user3@localhost BY 'auth_string' WITH 'caching_sha2_password';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:95
password_expired FROM mysql.user WHERE USER='tu2';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:126
x509_issuer,x509_subject FROM mysql.user WHERE USER='u8';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:138
x509_issuer,x509_subject FROM mysql.user WHERE USER='u10';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:188
x509_issuer,x509_subject,max_questions,max_user_connections FROM mysql.user WHERE USER='u18';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:190
x509_issuer,x509_subject,max_questions,max_user_connections FROM mysql.user WHERE USER='u19';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:192
x509_issuer,x509_subject,max_questions,max_user_connections FROM mysql.user WHERE USER='u20';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:194
x509_issuer,x509_subject,max_questions,max_user_connections FROM mysql.user WHERE USER='u22';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:196
x509_issuer,x509_subject,max_questions,max_user_connections FROM mysql.user WHERE USER='u23';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:198
DROP USER tu1@localhost,tu2@localhost,tu3@localhost,tu4@localhost,tu5@localhost,
          tu6@localhost,user1@'%',user2@'%',user4@localhost,user6@localhost,
          user7@localhost,user8@localhost, u1@localhost,u2@localhost,u3@localhost,
          u4@localhost,u5@localhost,u6@localhost, u7@localhost, u8@localhost,
          u9@localhost, u10@localhost,u11@localhost, u12@localhost,u13@localhost,
          u14@localhost,u15@localhost,u16@localhost,u17@localhost,u18@localhost,
          u19@localhost, u20@localhost,u21@localhost,u22@localhost,u23@localhost;
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:223
CREATE USER u2@localhost IDENTIFIED BY 'password_string';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:311
CREATE USER u6@localhost IDENTIFIED BY 'auth_string' REQUIRE X509 ACCOUNT UNLOCK ACCOUNT LOCK PASSWORD EXPIRE INTERVAL 80 DAY;
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:484
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user
WHERE USER='u15';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:489
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user
WHERE USER='u16';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:494
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user
WHERE USER='u17';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:527
plugin,password_expired,max_user_connections,
max_questions,password_last_changed,password_lifetime FROM mysql.user
WHERE USER='u18';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:532
plugin,password_expired,max_user_connections,
max_questions,password_last_changed,password_lifetime FROM mysql.user
WHERE USER='u19';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:537
plugin,password_expired,max_user_connections,
max_questions,password_last_changed,password_lifetime FROM mysql.user
WHERE USER='u20';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:542
plugin,password_expired,max_user_connections,
max_questions,password_last_changed,password_lifetime FROM mysql.user
WHERE USER='u21';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:547
plugin,password_expired,max_user_connections,
max_questions,password_last_changed,password_lifetime FROM mysql.user
WHERE USER='u22';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:552
plugin,password_expired,max_user_connections,
max_questions,password_last_changed,password_lifetime FROM mysql.user
WHERE USER='u23';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:593
DROP USER tu1@localhost,tu2@localhost,u1@localhost, u2@localhost, u3@localhost,
          u4@localhost,u5@localhost,u6@localhost, u7@localhost, u8@localhost,
          u9@localhost,u10@localhost,u11@localhost,u12@localhost,u13@localhost,
          u14@localhost,u15@localhost,u16@localhost,u17@localhost,u18@localhost,
          u19@localhost,u20@localhost,u21@localhost,u22@localhost,u23@localhost;
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:659
ALTER USER USER() IDENTIFIED WITH 'caching_sha2_password';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:760
DROP USER user1@localhost,u1@localhost,u2@localhost,u3@localhost,u4@localhost,
          u5@localhost,u6@localhost, u7@localhost, u8@localhost,u9@localhost,
          u10@localhost,u11@localhost,u12@localhost,u13@localhost,u14@localhost,
          u15@localhost;
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:791
GRANT SELECT,INSERT,UPDATE ON *.* TO user2@localhost;
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:799
x509_issuer,x509_subject,max_user_connections,
max_questions,max_updates,max_connections FROM mysql.user WHERE USER='user2';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:831
password_lifetime FROM mysql.user WHERE user='user3';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:838
password_lifetime FROM mysql.user WHERE user='user4';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:842
password_lifetime FROM mysql.user WHERE user='user5';
--#
-- source: suite/binlog/t/binlog_group_commit_flush_crash.test:14
CREATE TABLE t1(c1 INT) ENGINE= InnoDB;
--#
-- source: suite/binlog/t/binlog_group_commit_flush_crash.test:18
SET SESSION DEBUG="+d,crash_after_flush_engine_log";
--#
-- source: suite/binlog/t/binlog_group_commit_flush_crash.test:41
SET SESSION DEBUG="+d,crash_after_flush_binlog";
--#
-- source: suite/binlog/t/binlog_group_commit_indefinite_wait.test:17
CREATE TABLE t(id INT PRIMARY KEY, v INT NOT NULL) ENGINE INNODB;
--#
-- source: suite/binlog/t/binlog_group_commit_indefinite_wait.test:19
INSERT INTO t VALUES(1, 100), (2, 100), (3, 100), (4, 100);
--#
-- source: suite/binlog/t/binlog_group_commit_indefinite_wait.test:26
UPDATE t set v = v + 100 WHERE id = 1;
--#
-- source: suite/binlog/t/binlog_group_commit_indefinite_wait.test:36
UPDATE t set v = v + 100 WHERE id = 3;
--#
-- source: suite/binlog/t/binlog_group_commit_sync_delay.test:14
SET @clock_in = SYSDATE();
--#
-- source: suite/binlog/t/binlog_group_commit_sync_delay.test:15
CREATE TABLE t1 (c1 INT) Engine=InnoDB;
--#
-- source: suite/binlog/t/binlog_group_commit_sync_delay.test:16
SET @elapsed = TIMESTAMPDIFF(MICROSECOND, @clock_in, SYSDATE());
--#
-- source: suite/binlog/t/binlog_group_commit_sync_delay_error.test:22
CREATE TABLE t(s INT);
--#
-- source: suite/binlog/t/binlog_group_commit_sync_delay_error.test:32
INSERT INTO t VALUES(10);
--#
-- source: suite/binlog/t/binlog_group_commit_sync_no_delay_count.test:16
CREATE TABLE t2 (c1 INT) Engine=InnoDB;
--#
-- source: suite/binlog/t/binlog_group_commit_sync_no_delay_count.test:29
SET DEBUG_SYNC='bgc_after_flush_stage_before_sync_stage SIGNAL go_con2_to_flush WAIT_FOR go_con1_to_sync';
--#
-- source: suite/binlog/t/binlog_group_commit_sync_no_delay_count.test:35
SET DEBUG_SYNC='bgc_before_flush_stage SIGNAL go_con1_to_sync WAIT_FOR go_con2_to_flush';
--#
-- source: suite/binlog/t/binlog_group_commit_sync_no_delay_count.test:36
SET DEBUG_SYNC='bgc_after_flush_stage_before_sync_stage WAIT_FOR go_con2_to_sync';
--#
-- source: suite/binlog/t/binlog_group_commit_sync_no_delay_count.test:46
SET DEBUG_SYNC = "now SIGNAL go_con2_to_sync";
--#
-- source: suite/binlog/t/binlog_group_commit_sync_no_delay_count.test:69
SET DEBUG_SYNC='bgc_after_flush_stage_before_sync_stage WAIT_FOR go_con1_to_wait';
--#
-- source: suite/binlog/t/binlog_group_commit_sync_no_delay_count.test:70
SET DEBUG_SYNC='bgc_wait_count_or_timeout SIGNAL go_con2_to_flush WAIT_FOR go_con1_resume_wait';
--#
-- source: suite/binlog/t/binlog_group_commit_sync_no_delay_count.test:76
SET DEBUG_SYNC='bgc_before_flush_stage SIGNAL go_con1_to_wait WAIT_FOR go_con2_to_flush';
--#
-- source: suite/binlog/t/binlog_group_commit_sync_no_delay_count.test:77
SET DEBUG_SYNC='bgc_after_enrolling_for_sync_stage SIGNAL go_con1_resume_wait';
--#
-- source: suite/binlog/t/binlog_half_crash_safe_ddl.test:53
call mtr.add_suppression("Could not find a valid tablespace file for");
--#
-- source: suite/binlog/t/binlog_incident.test:16
call mtr.add_suppression("Replica SQL for channel '': The incident LOST_EVENTS occurred on the source.");
--#
-- source: suite/binlog/t/binlog_incident.test:17
call mtr.add_suppression("Non-transactional changes were not written to the binlog. An incident event has been written to the binary log which will stop the replicas.");
--#
-- source: suite/binlog/t/binlog_incident.test:32
CREATE TABLE t1(c1 INT PRIMARY KEY, data TEXT(30000)) ENGINE=MyIsam;
--#
-- source: suite/binlog/t/binlog_incident_concurrent.test:42
CREATE TABLE t2 (a INT PRIMARY KEY, b VARCHAR(400)) engine=InnoDB;
--#
-- source: suite/binlog/t/binlog_index.test:11
call mtr.add_suppression('Attempting backtrace');
--#
-- source: suite/binlog/t/binlog_index.test:12
call mtr.add_suppression('MYSQL_BIN_LOG::purge_logs failed to process registered files that would be purged.');
--#
-- source: suite/binlog/t/binlog_index.test:13
call mtr.add_suppression('MYSQL_BIN_LOG::open failed to sync the index file');
--#
-- source: suite/binlog/t/binlog_index.test:14
call mtr.add_suppression('Turning logging off for the whole duration of the MySQL server process.');
--#
-- source: suite/binlog/t/binlog_index.test:16
call mtr.add_suppression('MYSQL_BIN_LOG::purge_logs failed to clean registers before purging logs.');
--#
-- source: suite/binlog/t/binlog_index.test:37
CREATE USER binlog_admin@localhost IDENTIFIED BY 'foo';
--#
-- source: suite/binlog/t/binlog_index.test:38
GRANT BINLOG_ADMIN ON *.* TO binlog_admin@localhost;
--#
-- source: suite/binlog/t/binlog_index.test:46
REVOKE binlog_admin ON *.* FROM binlog_admin@localhost;
--#
-- source: suite/binlog/t/binlog_index.test:51
DROP USER binlog_admin@localhost;
--#
-- source: suite/binlog/t/binlog_index.test:105
SET SESSION debug="+d,crash_purge_before_update_index";
--#
-- source: suite/binlog/t/binlog_index.test:124
SET SESSION debug="+d,crash_purge_non_critical_after_update_index";
--#
-- source: suite/binlog/t/binlog_index.test:146
SET SESSION debug="+d,crash_purge_critical_after_update_index";
--#
-- source: suite/binlog/t/binlog_index.test:168
SET SESSION debug="+d,crash_create_non_critical_before_update_index";
--#
-- source: suite/binlog/t/binlog_index.test:185
SET SESSION debug="+d,crash_create_critical_before_update_index";
--#
-- source: suite/binlog/t/binlog_index.test:204
SET SESSION debug="+d,crash_create_after_update_index";
--#
-- source: suite/binlog/t/binlog_index.test:231
SET SESSION debug="+d,fault_injection_registering_index";
--#
-- source: suite/binlog/t/binlog_index.test:308
SET SESSION debug="+d,crash_create_before_rename_index_file";
--#
-- source: suite/binlog/t/binlog_index.test:330
SET SESSION debug="+d,crash_create_after_rename_index_file";
--#
-- source: suite/binlog/t/binlog_index.test:404
SET SESSION debug="+d,fault_injection_copy_part_file";
--#
-- source: suite/binlog/t/binlog_index.test:425
SET SESSION debug="d,force_index_file_delete_failure";
--#
-- source: suite/binlog/t/binlog_index.test:428
call mtr.add_suppression("Failed to delete the existing index file");
--#
-- source: suite/binlog/t/binlog_index.test:429
call mtr.add_suppression("failed to move crash safe index file to index file");
--#
-- source: suite/binlog/t/binlog_index.test:430
call mtr.add_suppression("failed to update the index file");
--#
-- source: suite/binlog/t/binlog_index.test:458
SET SESSION debug="+d,force_index_file_delete_failure";
--#
-- source: suite/binlog/t/binlog_index.test:459
SET SESSION debug="+d,force_rotate";
--#
-- source: suite/binlog/t/binlog_index.test:485
SET SESSION debug="+d,simulate_index_file_delete_failure";
--#
-- source: suite/binlog/t/binlog_index.test:486
SET SESSION debug="+d,simulate_crash_safe_index_file_rename_failure";
--#
-- source: suite/binlog/t/binlog_innodb_row.test:11
CREATE TABLE t1 (i int unique) ENGINE=innodb;
--#
-- source: suite/binlog/t/binlog_innodb_row.test:20
update t1 set i = 3 where i < 3;
--#
-- source: suite/binlog/t/binlog_innodb_row.test:35
insert into t1 values (3),(4),(1),(2);
--#
-- source: suite/binlog/t/binlog_innodb_row.test:55
CREATE TABLE t1 ( c1 int , primary key (c1)) ENGINE=InnoDB;
--#
-- source: suite/binlog/t/binlog_innodb_row.test:57
CREATE TEMPORARY TABLE IF NOT EXISTS  t2 LIKE t1;
--#
-- source: suite/binlog/t/binlog_innodb_row.test:69
CREATE TEMPORARY TABLE t1 (c1 int) Engine=InnoDB;
--#
-- source: suite/binlog/t/binlog_innodb_row_myisam.test:13
CREATE TABLE t1(a INT PRIMARY KEY) engine=innodb;
--#
-- source: suite/binlog/t/binlog_innodb_row_myisam.test:14
CREATE TABLE t2(a INT) engine=myisam;
--#
-- source: suite/binlog/t/binlog_innodb_row_myisam.test:19
INSERT IGNORE INTO t1 VALUES (1);
--#
-- source: suite/binlog/t/binlog_innodb_row_myisam.test:25
UPDATE IGNORE t1 SET a=1 WHERE a=2;
--#
-- source: suite/binlog/t/binlog_invisible_columns.test:21
INSERT INTO t1(f1) VALUES (1);
--#
-- source: suite/binlog/t/binlog_invisible_columns.test:22
UPDATE t1 SET f3=10905 WHERE f1 = 1 AND f2 = 10;
--#
-- source: suite/binlog/t/binlog_invisible_columns.test:24
INSERT INTO t1(f1) VALUES (2);
--#
-- source: suite/binlog/t/binlog_invisible_columns.test:25
UPDATE t1 SET f3=10905 WHERE f1 = 2 AND f2 = 10;
--#
-- source: suite/binlog/t/binlog_invisible_columns.test:27
INSERT INTO t1(f1) VALUES (3);
--#
-- source: suite/binlog/t/binlog_invisible_columns.test:28
UPDATE t1 SET f3=10905 WHERE f1 =3 AND f2 = 10;
--#
-- source: suite/binlog/t/binlog_jdv.test:15
CREATE TABLE p_t1 (f1 INT PRIMARY KEY, f2 INT);
--#
-- source: suite/binlog/t/binlog_jdv.test:16
CREATE TABLE p_t2 (f3 INT PRIMARY KEY, f4 INT);
--#
-- source: suite/binlog/t/binlog_jdv.test:126
SET SESSION binlog_row_image='FULL';
--#
-- source: suite/binlog/t/binlog_jdv.test:128
SET SESSION binlog_row_image='MINIMAL';
--#
-- source: suite/binlog/t/binlog_jdv.test:130
SET SESSION binlog_row_image='NOBLOB';
--#
-- source: suite/binlog/t/binlog_jdv.test:136
DROP TABLE p_t1, p_t2;
--#
-- source: suite/binlog/t/binlog_json_mysqlbinlog.test:29
CREATE TABLE t (i INT, j JSON);
--#
-- source: suite/binlog/t/binlog_json_mysqlbinlog.test:30
SET @@SESSION.BINLOG_ROW_IMAGE = MINIMAL;
--#
-- source: suite/binlog/t/binlog_json_mysqlbinlog.test:31
INSERT INTO t VALUES (1, '{"a" : 1}');
--#
-- source: suite/binlog/t/binlog_json_mysqlbinlog.test:37
UPDATE t SET j = '1' WHERE i = 1;
--#
-- source: suite/binlog/t/binlog_killed.test:18
create table t1 (a int auto_increment, b int, PRIMARY KEY (a)) ENGINE=InnoDB;
--#
-- source: suite/binlog/t/binlog_killed.test:19
create table t2 (a int auto_increment, b int, PRIMARY KEY (a)) ENGINE=MyISAM;
--#
-- source: suite/binlog/t/binlog_killed.test:20
create table t3 (a int auto_increment, b int, PRIMARY KEY (a)) ENGINE=InnoDB;
--#
-- source: suite/binlog/t/binlog_killed.test:45
select count(*) = 1 from information_schema.processlist
  where info like "%insert into t2 values%" and state like 'User lock';
--#
-- source: suite/binlog/t/binlog_killed.test:64
(@a:=load_file("$MYSQLTEST_VARDIR/tmp/kill_query_calling_sp.binlog"))
is not null;
--#
-- source: suite/binlog/t/binlog_killed.test:84
select @result  ;
--#
-- source: suite/binlog/t/binlog_killed.test:89
select RELEASE_LOCK("a");
--#
-- source: suite/binlog/t/binlog_killed.test:106
update t1 set b=11 where a=2;
--#
-- source: suite/binlog/t/binlog_killed.test:130
select * from t1  order by a  ;
--#
-- source: suite/binlog/t/binlog_killed.test:160
delete from t1 where a=2;
--#
-- source: suite/binlog/t/binlog_killed.test:206
create table t4 (a int, b int) engine=innodb;
--#
-- source: suite/binlog/t/binlog_killed.test:207
insert into t4 values (3, 3);
--#
-- source: suite/binlog/t/binlog_killed.test:208
insert into t1 values (3, 3);
--#
-- source: suite/binlog/t/binlog_killed.test:232
create table t4 (a int, b int) ENGINE=MyISAM  ;
--#
-- source: suite/binlog/t/binlog_killed_simulate.test:18
create table t1  (a int) engine=MyISAM;
--#
-- source: suite/binlog/t/binlog_killed_simulate.test:22
update t1 set a=2  ;
--#
-- source: suite/binlog/t/binlog_killed_simulate.test:30
(@a:=load_file("$MYSQLTEST_VARDIR/tmp/binlog_killed_bug27571.binlog"))
is not null AS Loaded;
--#
-- source: suite/binlog/t/binlog_killed_simulate.test:45
create table t2 (a int, b int) ENGINE=MyISAM;
--#
-- source: suite/binlog/t/binlog_magic_buffer_read_failure.test:14
CREATE TABLE t1 (c1 INT) ENGINE=InnoDB;
--#
-- source: suite/binlog/t/binlog_magic_buffer_read_failure.test:17
SET DEBUG='+d,simulate_magic_header_io_failure';
--#
-- source: suite/binlog/t/binlog_magic_buffer_read_failure.test:20
SET DEBUG='-d,simulate_magic_header_io_failure';
--#
-- source: suite/binlog/t/binlog_max_extension.test:23
call mtr.add_suppression("Next log extension: 2147483647. Remaining log filename extensions: 0.");
--#
-- source: suite/binlog/t/binlog_max_extension.test:24
call mtr.add_suppression("Log filename extension number exhausted:");
--#
-- source: suite/binlog/t/binlog_max_extension.test:49
binlog.2147483646
EOF




SET GLOBAL binlog_error_action= IGNORE_ERROR;
--#
-- source: suite/binlog/t/binlog_mix_drop_temp_table_on_disconnect.test:31
CREATE TEMPORARY TABLE tmp1 ENGINE=InnoDB SELECT * FROM t1;
--#
-- source: suite/binlog/t/binlog_mix_drop_temp_table_on_disconnect.test:32
CREATE TEMPORARY TABLE tmp5 (a INT) ENGINE=InnoDB;
--#
-- source: suite/binlog/t/binlog_mix_drop_temp_table_on_disconnect.test:33
CREATE TEMPORARY TABLE tmp7 LIKE t1;
--#
-- source: suite/binlog/t/binlog_mix_drop_temp_table_on_disconnect_myisam.test:34
CREATE TEMPORARY TABLE tmp2 ENGINE=MyISAM SELECT * FROM t2;
--#
-- source: suite/binlog/t/binlog_mix_drop_temp_table_on_disconnect_myisam.test:35
CREATE TEMPORARY TABLE tmp3 ENGINE=MyISAM SELECT * FROM t1;
--#
-- source: suite/binlog/t/binlog_mix_drop_temp_table_on_disconnect_myisam.test:36
CREATE TEMPORARY TABLE tmp4 ENGINE=InnoDB SELECT * FROM t2;
--#
-- source: suite/binlog/t/binlog_mix_drop_temp_table_on_disconnect_myisam.test:37
CREATE TEMPORARY TABLE tmp6 (a INT) ENGINE=MyISAM;
--#
-- source: suite/binlog/t/binlog_mix_drop_temp_table_on_disconnect_myisam.test:38
CREATE TEMPORARY TABLE tmp8 LIKE t2;
--#
-- source: suite/binlog/t/binlog_mix_insert_select_limit.test:27
INSERT INTO employees VALUES (5);
--#
-- source: suite/binlog/t/binlog_mix_insert_select_limit.test:29
CREATE TABLE t1 (m INT);
--#
-- source: suite/binlog/t/binlog_mix_insert_select_limit.test:30
INSERT INTO t1 VALUES (9);
--#
-- source: suite/binlog/t/binlog_mix_insert_select_limit.test:31
INSERT INTO employees SELECT 5 FROM t1 LIMIT 3;
--#
-- source: suite/binlog/t/binlog_mix_load_data.test:14
CREATE TABLE t1 (word CHAR(20) NOT NULL) ENGINE=MYISAM;
--#
-- source: suite/binlog/t/binlog_mix_unsafe_default_expression_in_trigger.test:36
CREATE TABLE t1 (a DOUBLE DEFAULT (PI()),
                 b DOUBLE DEFAULT (RAND()));
--#
-- source: suite/binlog/t/binlog_mix_unsafe_default_expression_in_trigger.test:39
CREATE TABLE t3 (y DOUBLE DEFAULT (PI()));
--#
-- source: suite/binlog/t/binlog_mix_unsafe_default_expression_in_trigger.test:50
DROP TRIGGER t2_trigger;
--#
-- source: suite/binlog/t/binlog_mix_unsafe_default_expression_in_trigger.test:52
CREATE TRIGGER t2_trigger AFTER INSERT ON t2
FOR EACH ROW INSERT INTO t1(a) VALUES (1);
--#
-- source: suite/binlog/t/binlog_mix_unsafe_default_expression_in_trigger.test:66
CREATE TRIGGER t2_trigger AFTER INSERT ON t2
FOR EACH ROW INSERT INTO t1(b) VALUES (1);
--#
-- source: suite/binlog/t/binlog_mix_unsafe_default_expression_in_trigger.test:74
CREATE TRIGGER t2_trigger AFTER INSERT ON t2
FOR EACH ROW UPDATE t1 SET a = DEFAULT;
--#
-- source: suite/binlog/t/binlog_mix_unsafe_default_expression_in_trigger.test:81
CREATE TRIGGER t2_trigger AFTER INSERT ON t2
FOR EACH ROW UPDATE t1 SET b = DEFAULT;
--#
-- source: suite/binlog/t/binlog_mix_unsafe_default_expression_in_trigger.test:113
INSERT INTO t1 (b) VALUES (1);
--#
-- source: suite/binlog/t/binlog_mix_unsafe_read_acl_tables_in_dml_ddl.test:30
INSERT INTO t1 VALUES (33);
--#
-- source: suite/binlog/t/binlog_multi_valued_index.test:37
INSERT INTO t1 VALUES (1, 1, '[1,2,3,4]'), (2, 2, '[5,6,7,8]');
--#
-- source: suite/binlog/t/binlog_multi_valued_index.test:38
UPDATE t1 SET j = '[9,0]' WHERE JSON_CONTAINS(CAST(j AS JSON),'2');
--#
-- source: suite/binlog/t/binlog_multi_valued_index.test:40
INSERT INTO t1 VALUES (10, 10, '[10,20,30,40]'), (20, 20, '[50,60,70,80]');
--#
-- source: suite/binlog/t/binlog_multi_valued_index.test:41
UPDATE t1 SET j = '[11,12,13,14]' WHERE JSON_CONTAINS(CAST(j AS JSON),'10');
--#
-- source: suite/binlog/t/binlog_multi_valued_index.test:43
INSERT INTO t1 VALUES (100, 100, '[100,200,300,400]'),
  (200, 200, '[500,600,700,800]');
--#
-- source: suite/binlog/t/binlog_multi_valued_index.test:45
UPDATE t1 SET j = '[101,201,301,401]' WHERE JSON_CONTAINS(CAST(j AS JSON),'200');
--#
-- source: suite/binlog/t/binlog_multi_valued_index.test:60
UPDATE t1 SET j = '[2,9,10]' WHERE JSON_CONTAINS(CAST(j AS JSON),'2');
--#
-- source: suite/binlog/t/binlog_multi_valued_index.test:63
UPDATE t1 SET j = '[2,11,12]' WHERE JSON_CONTAINS(CAST(j AS JSON),'2');
--#
-- source: suite/binlog/t/binlog_multi_valued_index.test:66
UPDATE t1 SET j = '[2,13,14]' WHERE JSON_CONTAINS(CAST(j AS JSON),'2');
--#
-- source: suite/binlog/t/binlog_mysqlbinlog-cp932.test:9
create table t3 (f text character set utf8mb3);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog-cp932.test:10
create table t4 (f text character set cp932);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog-cp932.test:18
rename table t3 to t03, t4 to t04;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog-cp932.test:25
select HEX(f) from t03;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog-cp932.test:26
select HEX(f) from t3;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog-cp932.test:27
select HEX(f) from t04;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog-cp932.test:28
select HEX(f) from t4;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog-cp932.test:30
drop table t3, t4, t03, t04;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_4g_start_position.test:44
INSERT INTO t1 VALUES (REPEAT('a', 1073741824/2));
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_4g_start_position.test:64
INSERT INTO t2 SELECT f1 FROM t1 UNION ALL SELECT f1 FROM t1 UNION ALL SELECT
f1 FROM t1 UNION ALL SELECT f1 FROM t1 UNION ALL SELECT f1 FROM t1 UNION ALL
SELECT f1 FROM t1 UNION ALL SELECT f1 FROM t1 UNION ALL SELECT f1 FROM t1;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_base64.test:16
update t1 set a=a+2 where a=2;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_base64.test:17
update t1 set a=a+2 where a=3;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_base64.test:19
create table t2 (word varchar(20));
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_base64.test:52
insert into t2 select * from t2;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_base64.test:91
SET @old_binlog_format= @@binlog_format;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_base64.test:92
SET SESSION binlog_format='ROW';
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_base64.test:107
SET SESSION binlog_format= @old_binlog_format;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_big_event.test:21
CREATE TABLE t2 (word LONGBLOB);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_big_event.test:24
SET @string = 'testing ';
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_big_event.test:27
SET @string = CONCAT(@string, 'testing ');
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_big_event.test:31
INSERT INTO t2 VALUES(@string);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_compression.test:38
SET SESSION binlog_transaction_compression = ON;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_compression.test:51
CREATE TABLE t1 (c1 INT UNSIGNED PRIMARY KEY, c2 LONGTEXT);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_compression.test:323
SET SESSION SQL_LOG_BIN=0;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_compression.test:327
SET SESSION SQL_LOG_BIN=1;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_filter.test:23
call mtr.add_suppression("Unsafe statement written to the binary log using statement format since BINLOG_FORMAT = STATEMENT.");
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_filter.test:24
CREATE TABLE foo (i int, j int, bar int auto_increment, unique key (bar))
engine= innodb;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_intvar.test:14
call mtr.add_suppression("Unsafe statement written to the binary log using statement format since BINLOG_FORMAT = STATEMENT. *");
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_intvar.test:22
CREATE TABLE t2 (j INT PRIMARY KEY AUTO_INCREMENT);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_intvar.test:25
SET @foo = 1;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_intvar.test:26
INSERT INTO t1 VALUES (@foo);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_intvar.test:29
INSERT INTO t1 VALUES (rand() * 10);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_linux.test:67
CREATE TABLE t (a LONGTEXT);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_linux.test:68
INSERT INTO t VALUES (REPEAT('a', 1000000));
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_raw_rewrite_db.test:29
CREATE TABLE t1 (i LONGTEXT);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_require_row_format_output.test:35
CREATE TABLE t1 (c01 BIT);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_rewrite_db.test:41
UPDATE t1 SET i= i+1;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_rewrite_db.test:42
DELETE FROM t1 WHERE i=2;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_rewrite_db.test:82
CREATE DATABASE new_db1;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_rewrite_db.test:93
SELECT * FROM new_db1.t1;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_rewrite_db.test:108
DROP DATABASE new_db1;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_signedness_metadata.test:31
CREATE TABLE `t1` (
  `col_key` CHAR(255) DEFAULT "",
  `col_year_key` YEAR DEFAULT NULL,
  `col_float_key` FLOAT UNSIGNED,
  `col_bigint_key` BIGINT DEFAULT NULL,
  PRIMARY KEY (`col_key`)
) ENGINE=InnoDB;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_signedness_metadata.test:39
INSERT INTO t1 VALUES  ('key', '1985', 1.7, 23);
--#
-- source: suite/binlog/t/binlog_noop_dml_with_readonly.test:43
SET @saved_value_super= @@GLOBAL.SUPER_READ_ONLY;
--#
-- source: suite/binlog/t/binlog_noop_dml_with_readonly.test:44
SET @saved_value= @@GLOBAL.read_only;
--#
-- source: suite/binlog/t/binlog_noop_dml_with_readonly.test:54
UPDATE t1 SET a = 1;
--#
-- source: suite/binlog/t/binlog_noop_dml_with_readonly.test:82
CREATE TEMPORARY TABLE t2 (a INT ) ENGINE=INNODB;
--#
-- source: suite/binlog/t/binlog_noop_dml_with_readonly.test:90
INSERT INTO t2 values(10);
--#
-- source: suite/binlog/t/binlog_noop_dml_with_readonly.test:111
GRANT CREATE TEMPORARY TABLES, UPDATE, DROP ON *.* TO test@localhost;
--#
-- source: suite/binlog/t/binlog_noop_dml_with_readonly.test:138
CREATE TEMPORARY TABLE t2 (a INT) ENGINE=INNODB;
--#
-- source: suite/binlog/t/binlog_priv_checks_user_set_vars.test:75
CREATE USER 'u1'@'localhost';
--#
-- source: suite/binlog/t/binlog_priv_checks_user_set_vars.test:94
SET auto_increment_increment = 1;
--#
-- source: suite/binlog/t/binlog_priv_checks_user_set_vars.test:95
SET auto_increment_offset = 1;
--#
-- source: suite/binlog/t/binlog_priv_checks_user_set_vars.test:96
SET collation_database = 1;
--#
-- source: suite/binlog/t/binlog_priv_checks_user_set_vars.test:97
SET explicit_defaults_for_timestamp = 1;
--#
-- source: suite/binlog/t/binlog_priv_checks_user_set_vars.test:98
SET default_collation_for_utf8mb4 = utf8mb4_0900_ai_ci;
--#
-- source: suite/binlog/t/binlog_priv_checks_user_set_vars.test:99
SET rbr_exec_mode = IDEMPOTENT;
--#
-- source: suite/binlog/t/binlog_priv_checks_user_set_vars.test:116
SET gtid_next = AUTOMATIC;
--#
-- source: suite/binlog/t/binlog_priv_checks_user_set_vars.test:118
SET original_commit_timestamp = 1;
--#
-- source: suite/binlog/t/binlog_priv_checks_user_set_vars.test:120
SET original_server_version = 1;
--#
-- source: suite/binlog/t/binlog_priv_checks_user_set_vars.test:122
SET immediate_server_version = 1;
--#
-- source: suite/binlog/t/binlog_priv_checks_user_set_vars.test:124
SET pseudo_replica_mode = 1;
--#
-- source: suite/binlog/t/binlog_priv_checks_user_set_vars.test:129
GRANT REPLICATION_APPLIER ON *.* TO 'u1'@'localhost';
--#
-- source: suite/binlog/t/binlog_priv_checks_user_set_vars.test:161
SET pseudo_thread_id = 1;
--#
-- source: suite/binlog/t/binlog_priv_checks_user_set_vars.test:163
SET sql_require_primary_key = 1;
--#
-- source: suite/binlog/t/binlog_priv_checks_user_set_vars.test:165
SET default_table_encryption = 1;
--#
-- source: suite/binlog/t/binlog_purge_with_backuplock.test:35
CALL mtr.add_suppression("Could not purge binary logs since another session is executing LOCK INSTANCE FOR BACKUP. Wait for that session to release the lock.");
--#
-- source: suite/binlog/t/binlog_rbr_only_savepoint.test:19
CREATE TABLE t1 (c1 INT AUTO_INCREMENT PRIMARY KEY, c2 TEXT, c3 INT DEFAULT 0);
--#
-- source: suite/binlog/t/binlog_rbr_only_savepoint.test:50
SAVEPOINT `a`;
--#
-- source: suite/binlog/t/binlog_rbr_only_savepoint.test:67
ROLLBACK TO SAVEPOINT `a`;
--#
-- source: suite/binlog/t/binlog_reader_coverage.test:5
call mtr.add_suppression("Binary logging not possible");
--#
-- source: suite/binlog/t/binlog_reader_coverage.test:12
SET debug = "+d,simulate_init_io_cache_failure";
--#
-- source: suite/binlog/t/binlog_reader_coverage.test:15
SET debug = "-d,simulate_init_io_cache_failure";
--#
-- source: suite/binlog/t/binlog_reader_coverage.test:17
SET debug = "+d,simulate_allocate_failure";
--#
-- source: suite/binlog/t/binlog_reader_coverage.test:20
SET debug = "-d,simulate_allocate_failure";
--#
-- source: suite/binlog/t/binlog_reader_coverage.test:22
SET debug = "+d,simulate_seek_failure";
--#
-- source: suite/binlog/t/binlog_reader_coverage.test:27
SET debug = "-d,simulate_seek_failure";
--#
-- source: suite/binlog/t/binlog_reader_coverage.test:30
SET debug = "+d,simulate_ostream_write_failure";
--#
-- source: suite/binlog/t/binlog_reset_master_active_trx.test:105
SET debug_sync="ha_commit_trans_before_acquire_commit_lock SIGNAL reached WAIT_FOR insert_continue";
--#
-- source: suite/binlog/t/binlog_reset_master_active_trx.test:109
SET debug_sync="bgc_before_flush_stage SIGNAL reached WAIT_FOR insert_continue";
--#
-- source: suite/binlog/t/binlog_reset_master_active_trx.test:113
SET debug_sync="bgc_after_flush_stage_before_sync_stage SIGNAL reached WAIT_FOR insert_continue";
--#
-- source: suite/binlog/t/binlog_reset_master_active_trx.test:117
SET debug_sync="bgc_after_sync_stage_before_commit_stage SIGNAL reached WAIT_FOR insert_continue";
--#
-- source: suite/binlog/t/binlog_reset_master_active_trx.test:121
SET debug_sync="bgc_after_commit_stage_before_rotation SIGNAL reached WAIT_FOR insert_continue";
--#
-- source: suite/binlog/t/binlog_reset_master_active_trx.test:131
SET debug_sync="now WAIT_FOR reached";
--#
-- source: suite/binlog/t/binlog_reset_master_active_trx.test:149
SET debug_sync="now SIGNAL insert_continue";
--#
-- source: suite/binlog/t/binlog_reset_master_active_trx.test:220
SET debug_sync="RESET";
--#
-- source: suite/binlog/t/binlog_reset_master_delete_file_failure.test:35
call mtr.add_suppression("Failed to delete file.*");
--#
-- source: suite/binlog/t/binlog_reset_master_to_option.test:17
call mtr.add_suppression("Next log extension.* Remaining log filename extensions.");
--#
-- source: suite/binlog/t/binlog_reset_master_to_option.test:83
CREATE USER user1@localhost IDENTIFIED BY 'pass1';
--#
-- source: suite/binlog/t/binlog_reset_master_to_option.test:90
GRANT RELOAD ON *.* TO 'user1'@'localhost';
--#
-- source: suite/binlog/t/binlog_reset_master_to_option.test:119
CREATE FUNCTION f1(a int) RETURNS INT RETURN (a+10);
--#
-- source: suite/binlog/t/binlog_restart_server_with_exhausted_index_value.test:33
call mtr.add_suppression("Next log extension: 2147483647. Remaining log filename extensions: 0. Please consider archiving some logs");
--#
-- source: suite/binlog/t/binlog_restart_server_with_exhausted_index_value.test:34
call mtr.add_suppression("Log filename extension number exhausted: 2147483647. Please fix this by archiving old logs and updating the index files.");
--#
-- source: suite/binlog/t/binlog_restart_server_with_exhausted_index_value.test:35
call mtr.add_suppression("Can't generate a unique log-filename .*");
--#
-- source: suite/binlog/t/binlog_rewrite.test:19
CREATE USER user1@localhost IDENTIFIED BY 'secret';
--#
-- source: suite/binlog/t/binlog_rewrite.test:20
CREATE USER user2@localhost IDENTIFIED BY 'secret';
--#
-- source: suite/binlog/t/binlog_rewrite.test:25
ALTER USER user1@localhost IDENTIFIED BY 'secret';
--#
-- source: suite/binlog/t/binlog_rewrite.test:26
ALTER USER user1@localhost IDENTIFIED BY 'secret', user2@localhost IDENTIFIED BY 'secret2'  WITH MAX_QUERIES_PER_HOUR 90;
--#
-- source: suite/binlog/t/binlog_rewrite.test:27
ALTER USER user1@localhost IDENTIFIED BY 'secret', user2@localhost IDENTIFIED BY 'secret2'  REQUIRE SSL   WITH MAX_QUERIES_PER_HOUR 90;
--#
-- source: suite/binlog/t/binlog_rewrite.test:28
ALTER USER user1@localhost IDENTIFIED BY 'secret', user2@localhost IDENTIFIED BY 'secret2';
--#
-- source: suite/binlog/t/binlog_rewrite.test:30
GRANT UPDATE ON *.* TO user1@localhost WITH GRANT OPTION;
--#
-- source: suite/binlog/t/binlog_rewrite.test:31
GRANT UPDATE ON *.*  TO  user1@localhost;
--#
-- source: suite/binlog/t/binlog_rewrite.test:33
GRANT UPDATE ON *.* TO user1@localhost, user2@localhost;
--#
-- source: suite/binlog/t/binlog_rewrite.test:34
REVOKE UPDATE ON *.* FROM user1@localhost, user2@localhost;
--#
-- source: suite/binlog/t/binlog_rewrite.test:36
CREATE PROCEDURE p1() SQL SECURITY INVOKER SELECT 1;
--#
-- source: suite/binlog/t/binlog_rewrite.test:37
GRANT EXECUTE ON PROCEDURE p1 TO user1@localhost, user2@localhost;
--#
-- source: suite/binlog/t/binlog_rewrite.test:40
REVOKE EXECUTE ON PROCEDURE p1 FROM user1@localhost, user2@localhost;
--#
-- source: suite/binlog/t/binlog_rewrite.test:42
CREATE FUNCTION f1() RETURNS INT RETURN 123;
--#
-- source: suite/binlog/t/binlog_rewrite.test:44
REVOKE EXECUTE ON FUNCTION f1 FROM user1@localhost, user2@localhost;
--#
-- source: suite/binlog/t/binlog_rewrite.test:46
DROP USER user1@localhost, user2@localhost;
--#
-- source: suite/binlog/t/binlog_rewrite.test:51
CREATE USER test_user1 IDENTIFIED BY 'azundris1';
--#
-- source: suite/binlog/t/binlog_rewrite.test:52
GRANT ALL on *.* TO test_user1;
--#
-- source: suite/binlog/t/binlog_rewrite_db_noleak.test:24
INSERT INTO db1.t1 VALUES(1);
--#
-- source: suite/binlog/t/binlog_rewrite_db_noleak.test:25
INSERT INTO db1.t1 VALUES(2);
--#
-- source: suite/binlog/t/binlog_rewrite_db_noleak.test:30
CREATE TABLE db2.t1 (i INT);
--#
-- source: suite/binlog/t/binlog_rewrite_db_noleak.test:33
INSERT INTO db2.t1 VALUES(3);
--#
-- source: suite/binlog/t/binlog_rewrite_db_noleak.test:34
INSERT INTO db2.t1 VALUES(4);
--#
-- source: suite/binlog/t/binlog_rewrite_db_noleak.test:35
INSERT INTO db2.t1 VALUES(5);
--#
-- source: suite/binlog/t/binlog_rewrite_db_noleak.test:36
UPDATE db2.t1 SET i= i+1;
--#
-- source: suite/binlog/t/binlog_rewrite_db_noleak.test:37
DELETE FROM db2.t1 WHERE i=4;
--#
-- source: suite/binlog/t/binlog_rewrite_db_noleak.test:44
call mtr.add_suppression("Replica SQL: Error executing row event:*");
--#
-- source: suite/binlog/t/binlog_rewrite_order.test:13
call mtr.add_suppression("WARNING: The option --database has been used. It may filter parts of transactions,");
--#
-- source: suite/binlog/t/binlog_rotate_bgc_sync.test:51
CREATE TABLE t1 (c1 INT) ENGINE = MyISAM;
--#
-- source: suite/binlog/t/binlog_rotate_bgc_sync.test:54
SET DEBUG_SYNC= 'bgc_between_flush_and_sync SIGNAL
  holding_between_flush_and_sync WAIT_FOR continue_between_flush_and_sync';
--#
-- source: suite/binlog/t/binlog_rotate_bgc_sync.test:61
SET DEBUG_SYNC= 'now WAIT_FOR holding_between_flush_and_sync';
--#
-- source: suite/binlog/t/binlog_rotate_bgc_sync.test:65
SET DEBUG_SYNC= 'binlog_rotate_between_close_and_open SIGNAL
  holding_between_close_and_open WAIT_FOR continue_rotate_binlog_file';
--#
-- source: suite/binlog/t/binlog_rotate_bgc_sync.test:74
SET DEBUG_SYNC= 'now WAIT_FOR holding_between_close_and_open';
--#
-- source: suite/binlog/t/binlog_rotate_bgc_sync.test:77
SET DEBUG_SYNC= 'now SIGNAL continue_between_flush_and_sync';
--#
-- source: suite/binlog/t/binlog_rotate_bgc_sync.test:87
SET DEBUG_SYNC = 'now SIGNAL continue_rotate_binlog_file';
--#
-- source: suite/binlog/t/binlog_row_mix_drop_tmp_tbl_myisam.test:14
CREATE TEMPORARY TABLE temp_non_trx(a INT) ENGINE=MyISAM;
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_db_filter.test:34
CREATE TABLE t3 (txt TEXT);
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_db_filter.test:35
CREATE TABLE t4 (a int) ENGINE= InnoDB;
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_db_filter.test:45
CREATE DATABASE b42941;
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_db_filter.test:46
use b42941;
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_db_filter.test:60
INSERT INTO test.t1 VALUES (5);
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_db_filter.test:64
UPDATE test.t1 t11, b42941.t1 t12 SET t11.id=10, t12.id=100;
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_db_filter.test:67
INSERT INTO test.t4 VALUES (1);
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_db_filter.test:68
INSERT INTO b42941.t4 VALUES (1);
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_db_filter.test:69
UPDATE test.t4 tn4, b42941.t4 tt4 SET tn4.a= 10, tt4.a= 100;
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_db_filter.test:156
DROP DATABASE b42941;
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_verbose.test:41
create table raw_binlog_rows (txt varchar(1000));
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_verbose.test:47
select replace(txt,'\r', '') as stmt from raw_binlog_rows where txt like '###%';
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_verbose.test:48
drop table raw_binlog_rows;
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_verbose.test:93
SET @@SESSION.BINLOG_ROWS_QUERY_LOG_EVENTS = 1;
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_verbose.test:98
INSERT INTO t1 VALUES ("
  GRANT ALL ON *.* TO 'batman'/*!*/;
  ");
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_verbose.test:124
<FILE> };
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_verbose.test:125
close(FILE) or die("Unable to close file.");
--#
-- source: suite/binlog/t/binlog_row_query_log_events.test:10
CREATE TABLE t1 (a VARCHAR(256));
--#
-- source: suite/binlog/t/binlog_rows_query_log_bug.test:26
CREATE TABLE t (name VARCHAR(255));
--#
-- source: suite/binlog/t/binlog_set_trans_dependency_deadlock.test:46
SET DEBUG_SYNC="purge_logs_after_lock_index_before_thread_count SIGNAL purge_ready WAIT_FOR finish_purge";
--#
-- source: suite/binlog/t/binlog_set_trans_dependency_deadlock.test:52
SET DEBUG_SYNC="materialize_session_variable_array_THD_locked SIGNAL pfs_ready WAIT_FOR finish_pfs";
--#
-- source: suite/binlog/t/binlog_set_trans_dependency_deadlock.test:58
SET DEBUG_SYNC="show_binlogs_after_lock_log_before_lock_index SIGNAL show_ready WAIT_FOR finish_show";
--#
-- source: suite/binlog/t/binlog_set_trans_dependency_deadlock.test:64
SET DEBUG_SYNC="now WAIT_FOR purge_ready";
--#
-- source: suite/binlog/t/binlog_set_trans_dependency_deadlock.test:65
SET DEBUG_SYNC="now WAIT_FOR pfs_ready";
--#
-- source: suite/binlog/t/binlog_set_trans_dependency_deadlock.test:66
SET DEBUG_SYNC="now WAIT_FOR show_ready";
--#
-- source: suite/binlog/t/binlog_set_trans_dependency_deadlock.test:68
SET DEBUG_SYNC="now SIGNAL finish_purge";
--#
-- source: suite/binlog/t/binlog_set_trans_dependency_deadlock.test:69
SET DEBUG_SYNC="now SIGNAL finish_pfs";
--#
-- source: suite/binlog/t/binlog_set_trans_dependency_deadlock.test:70
SET DEBUG_SYNC="now SIGNAL finish_show";
--#
-- source: suite/binlog/t/binlog_sf.test:16
create function fn16456_1() returns int  return 1;
--#
-- source: suite/binlog/t/binlog_sf.test:24
set binlog_format=STATEMENT;
--#
-- source: suite/binlog/t/binlog_sf.test:28
create function fn16456()
       returns int
begin
       return unix_timestamp();
end|
delimiter ;|

--error ER_BINLOG_UNSAFE_ROUTINE
alter function fn16456_1 comment "fails" contains SQL;
--error ER_BINLOG_UNSAFE_ROUTINE
alter function fn16456_1 MODIFIES SQL DATA;
drop function fn16456_1;





set global log_bin_trust_function_creators=1;

delimiter;
--#
-- source: suite/binlog/t/binlog_sf.test:48
create function fn16456()
       returns int
begin
       return unix_timestamp();
end|
delimiter ;|

set global log_bin_trust_function_creators=0;





set binlog_format='ROW';

--replace_column 1 timestamp
select fn16456();





set binlog_format=STATEMENT;

--error ER_BINLOG_UNSAFE_ROUTINE
select fn16456();





drop function fn16456;





set global log_bin_trust_function_creators=0;

delimiter;
--#
-- source: suite/binlog/t/binlog_sf.test:88
create function fn16456()
       returns int deterministic
begin
       return unix_timestamp();
end|
delimiter ;|





set binlog_format='ROW';

--replace_column 1 timestamp
select fn16456();





set binlog_format=STATEMENT;

--replace_column 1 timestamp
select fn16456();





drop function fn16456;




set global log_bin_trust_function_creators=0;

delimiter;
--#
-- source: suite/binlog/t/binlog_sf.test:125
create function fn16456()
       returns int no sql
begin
       return unix_timestamp();
end|
delimiter ;|





set binlog_format='ROW';

--replace_column 1 timestamp
select fn16456();





set binlog_format=STATEMENT;

--replace_column 1 timestamp
select fn16456();




drop function fn16456;





set global log_bin_trust_function_creators=0;

delimiter;
--#
-- source: suite/binlog/t/binlog_sql_mode.test:16
SET @old_sql_mode=  @@global.sql_mode;
--#
-- source: suite/binlog/t/binlog_sql_mode.test:17
SET @old_binlog_format=@@session.binlog_format;
--#
-- source: suite/binlog/t/binlog_sql_mode.test:19
SET SESSION sql_mode=8;
--#
-- source: suite/binlog/t/binlog_sql_mode.test:26
CREATE PROCEDURE testProc() SELECT * FROM t1;
--#
-- source: suite/binlog/t/binlog_sql_mode.test:27
CREATE VIEW testView as SELECT * from t1;
--#
-- source: suite/binlog/t/binlog_sql_mode.test:30
CREATE FUNCTION testFunc()
  RETURNS INT
  BEGIN
    return 1;
  END;|
DELIMITER ;|

DELIMITER;
--#
-- source: suite/binlog/t/binlog_sql_mode.test:38
CREATE TRIGGER testTrig BEFORE INSERT ON t1
  FOR EACH ROW BEGIN
    UPDATE t1 SET id = id +1;
  END;|
DELIMITER ;|

DELIMITER;
--#
-- source: suite/binlog/t/binlog_start_comment.test:12
create table t1 (word varchar(20)) 
create table t2 (word varchar(20)) 
load data infile '../../std_data/words.dat' into table t1 
insert into t2 values ("Ada");
--#
-- source: suite/binlog/t/binlog_stm_do_db.test:40
SET @old_isolation_level= @@session.transaction_isolation;
--#
-- source: suite/binlog/t/binlog_stm_do_db.test:41
SET @@session.transaction_isolation= 'READ-COMMITTED';
--#
-- source: suite/binlog/t/binlog_stm_do_db.test:57
SET @@session.sql_log_bin= 0;
--#
-- source: suite/binlog/t/binlog_stm_do_db.test:60
SET @@session.sql_log_bin= 1;
--#
-- source: suite/binlog/t/binlog_stm_do_db.test:64
INSERT INTO t2 VALUES (1,2), (1,3), (1,4);
--#
-- source: suite/binlog/t/binlog_stm_do_db.test:89
SET @@session.transaction_isolation= @old_isolation_level;
--#
-- source: suite/binlog/t/binlog_stm_ps.test:23
prepare s from "insert into t1 values (@a),(?)";
--#
-- source: suite/binlog/t/binlog_stm_ps.test:24
set @a=98;
--#
-- source: suite/binlog/t/binlog_stm_ps.test:25
prepare s from "insert into t1 values (?)";
--#
-- source: suite/binlog/t/binlog_stm_ps.test:26
set @a=99;
--#
-- source: suite/binlog/t/binlog_stm_ps.test:27
prepare s from "insert into t1 select 100 limit ?";
--#
-- source: suite/binlog/t/binlog_stm_ps.test:28
set @a=100;
--#
-- source: suite/binlog/t/binlog_stm_row.test:29
set @saved_global_binlog_format = @@global.binlog_format;
--#
-- source: suite/binlog/t/binlog_stm_row.test:30
set @saved_local_binlog_format = @@session.binlog_format;
--#
-- source: suite/binlog/t/binlog_stm_row.test:32
SET SESSION BINLOG_FORMAT = STATEMENT;
--#
-- source: suite/binlog/t/binlog_stm_row.test:36
select @@SESSION.BINLOG_FORMAT;
--#
-- source: suite/binlog/t/binlog_stm_row.test:66
SELECT COUNT(*) = 1 FROM information_schema.processlist WHERE
  state = "Waiting for table level lock" and info = "INSERT INTO t2 VALUES (3)";
--#
-- source: suite/binlog/t/binlog_stm_row.test:69
SELECT RELEASE_LOCK('Bug#34306');
--#
-- source: suite/binlog/t/binlog_stm_row.test:85
SET SESSION BINLOG_FORMAT = 'ROW';
--#
-- source: suite/binlog/t/binlog_stm_row.test:101
INSERT INTO t2 VALUES (4);
--#
-- source: suite/binlog/t/binlog_stm_row.test:118
SET SESSION BINLOG_FORMAT = @saved_local_binlog_format;
--#
-- source: suite/binlog/t/binlog_stm_unsafe_default_expression_in_trigger.test:34
CALL mtr.add_suppression('Unsafe statement written to the binary log using statement format since BINLOG_FORMAT = STATEMENT.');
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:37
CREATE TABLE t1 (a int, b int, primary key (a));
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:38
INSERT INTO t1 VALUES (1,2), (2,3);
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:39
UPDATE t1 SET b='4' WHERE a=1 LIMIT 1;
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:40
UPDATE t1 SET b='5' WHERE a=2 ORDER BY a LIMIT 1;
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:45
SET SQL_LOG_BIN= 0;
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:57
SET SQL_LOG_BIN= 1;
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:63
CREATE DATABASE b42851;
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:64
USE b42851;
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:77
CREATE TABLE t1 (a VARCHAR(1000));
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:78
INSERT INTO t1 VALUES (CURRENT_USER());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:79
INSERT INTO t1 VALUES (FOUND_ROWS());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:81
INSERT INTO t1 VALUES (IS_FREE_LOCK('tmp'));
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:82
INSERT INTO t1 VALUES (IS_USED_LOCK('tmp'));
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:83
INSERT INTO t1 VALUES (LOAD_FILE('../../std_data/words2.dat'));
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:84
INSERT INTO t1 VALUES (SOURCE_POS_WAIT('dummy arg', 4711, 1));
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:85
INSERT INTO t1 VALUES (RELEASE_LOCK('tmp'));
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:86
INSERT INTO t1 VALUES (ROW_COUNT());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:87
INSERT INTO t1 VALUES (SESSION_USER());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:89
INSERT INTO t1 VALUES (SYSDATE());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:90
INSERT INTO t1 VALUES (SYSTEM_USER());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:91
INSERT INTO t1 VALUES (USER());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:92
INSERT INTO t1 VALUES (UUID());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:93
INSERT INTO t1 VALUES (UUID_SHORT());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:94
INSERT INTO t1 VALUES (VERSION());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:95
INSERT INTO t1 VALUES (RAND());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:98
DROP DATABASE b42851;
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:108
SET @old_log_error_verbosity = @@log_error_verbosity;
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:113
CREATE TABLE t1 (a VARCHAR(36), b VARCHAR(15));
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:158
CREATE TABLE t2 (a int auto_increment primary key, b int);
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:159
CREATE TRIGGER tr_bug50192 AFTER INSERT ON t1 FOR EACH ROW INSERT INTO t2 (b) VALUES (1);
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:163
CREATE FUNCTION sf_bug50192() RETURNS INTEGER
BEGIN
   INSERT INTO t2(b) VALUES(2);
   RETURN 1;
END |

DELIMITER ;|

INSERT INTO t1 VALUES (0);
SHOW WARNINGS;
SELECT sf_bug50192();
SHOW WARNINGS;



DROP FUNCTION sf_bug50192;
DROP TRIGGER tr_bug50192;
DROP TABLE t1, t2;
--#
-- source: suite/binlog/t/binlog_stm_user_variables.test:14
CREATE TABLE t1 (`tinyint` TINYINT,
                 `smallint` SMALLINT,
                 `mediumint` MEDIUMINT,
                 `integer` INTEGER,
                 `bigint` BIGINT,
                 `utinyint` TINYINT UNSIGNED,
                 `usmallint` SMALLINT UNSIGNED,
                 `umediumint` MEDIUMINT UNSIGNED,
                 `uinteger` INTEGER UNSIGNED,
                 `ubigint` BIGINT UNSIGNED,
                 `double` DOUBLE,
                 `float` FLOAT,
                 `real` REAL(30,2),
                 `decimal` DECIMAL(30,2)) ENGINE = MyISAM;
--#
-- source: suite/binlog/t/binlog_stm_user_variables.test:38
INSERT IGNORE INTO t1 VALUES (@positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive);
--#
-- source: suite/binlog/t/binlog_stm_user_variables.test:68
INSERT IGNORE INTO t1 VALUES (@negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative);
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:11
set @save_binlog_format= @@global.binlog_format;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:12
set @save_binlog_dirct= @@global.binlog_direct_non_transactional_updates;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:13
create table t1 (a int) engine= myisam;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:14
create table t2 (a int) engine= innodb;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:17
SELECT @@session.binlog_direct_non_transactional_updates;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:18
SELECT @@session.sql_log_bin;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:24
set @@session.binlog_format= statement;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:25
set @@session.binlog_direct_non_transactional_updates= TRUE;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:26
set @@session.sql_log_bin= FALSE;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:39
set @@session.binlog_direct_non_transactional_updates= FALSE;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:49
set @@session.binlog_format= 'row';
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:74
set AUTOCOMMIT=0;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:77
set @@session.sql_log_bin= TRUE;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:99
insert into t2 values (4);
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:122
SELECT @@global.binlog_format;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:126
SELECT @@global.binlog_direct_non_transactional_updates;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:132
create table t3(a int, b int) engine= innodb;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:133
create table t4(a int) engine= innodb;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:134
create table t5(a int) engine= innodb;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:137
insert into t4(a) values(1);
    set @@session.binlog_format= statement;
    insert into t4(a) values(2);
    insert into t5(a) values(3);
end |
delimiter ;|

--echo 
--echo 
--echo 
--error ER_STORED_FUNCTION_PREVENTS_SWITCH_BINLOG_FORMAT
insert into t3(a,b) values(1,1);
SELECT @@session.binlog_format;

create table t6(a int, b int) engine= innodb;
create table t7(a int) engine= innodb;
create table t8(a int) engine= innodb;
delimiter;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:156
insert into t7(a) values(1);
    set @@session.binlog_direct_non_transactional_updates= TRUE;
    insert into t7(a) values(2);
    insert into t8(a) values(3);
end |
delimiter ;|

--echo 
--echo 
--echo 
--echo 
--error ER_STORED_FUNCTION_PREVENTS_SWITCH_BINLOG_DIRECT
insert into t6(a,b) values(1,1);
SELECT @@session.binlog_direct_non_transactional_updates;

create table t9(a int, b int) engine= innodb;
create table t10(a int) engine= innodb;
create table t11(a int) engine= innodb;
delimiter;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:176
insert into t10(a) values(1);
    set @@session.sql_log_bin= TRUE;
    insert into t10(a) values(2);
    insert into t11(a) values(3);
end |
delimiter ;|

--echo 
--echo 
--echo 
--error ER_STORED_FUNCTION_PREVENTS_SWITCH_SQL_LOG_BIN
insert into t9(a,b) values(1,1);
SELECT @@session.sql_log_bin;

drop table t1;
drop table t2;
drop table t3;
drop table t4;
drop table t5;
drop table t6;
drop table t7;
drop table t8;
drop table t9;
drop table t10;
drop table t11;
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:38
CREATE TABLE t1(c_year YEAR, c_date DATE, c_time TIME, c_time_f TIME(3),
  c_datetime DATETIME, c_datetime_f DATETIME(3),
  c_timestamp TIMESTAMP, c_timestamp_f TIMESTAMP(3) DEFAULT "2017-1-1 10:10:10");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:42
INSERT INTO t1(c_year) VALUES(2017);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:51
CREATE TABLE t1 (c_json JSON, c_char CHAR(100));
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:52
INSERT INTO t1(c_char) VALUES("abc");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:61
CREATE TABLE t1 (c_geo GEOMETRY, c_point POINT, c_linestring LINESTRING,
  c_polygon POLYGON, c_multi_point MULTIPOINT,
  c_multi_linestring MULTILINESTRING, c_multi_polygon MULTIPOLYGON,
  c_geometrycollection GEOMETRYCOLLECTION, c_char CHAR(100));
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:66
INSERT INTO t1(c_point) VALUES(ST_PointFromText('POINT(10 10)'));
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:82
CREATE TABLE t1(c_bit BIT(10), c_bool BOOL, c_smallint SMALLINT,
  c_mediumint MEDIUMINT, c_int INT UNSIGNED, c_bigint BIGINT,
  c_float FLOAT UNSIGNED, c_double DOUBLE, c_decimal DECIMAL(10, 2));
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:87
INSERT INTO t1(c_bool) VALUES(1);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:109
INSERT INTO t1(c_char) VALUES("1");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:143
INSERT INTO t1 VALUES("1", "2", "3");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:167
CREATE TABLE t1(c_binary BINARY(10), c_varbinary VARBINARY(10),
  c_tinyblob TINYBLOB, c_blob BLOB,
  c_mediumblob MEDIUMBLOB, c_longblob LONGBLOB);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:171
INSERT INTO t1 VALUES("1", "2", "3", "4", "5", "6");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:230
CREATE TABLE t1(c_not_null1 INT NOT NULL, c_null1 INT, c_not_null2 INT NOT NULL,
                c_null2 INT);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:233
INSERT INTO t1 VALUES(1, 2, 3, 4);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:242
CREATE TABLE t1(c_key1 INT, c_key3 INT, c_not_key INT, c_key2 INT,
PRIMARY KEY(c_key1, c_key2, c_key3));
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:253
CREATE TABLE t1(c_key1 CHAR(100), c_key3 CHAR(100), c_not_key INT, c_key2 CHAR(10),
PRIMARY KEY(c_key1(5), c_key2, c_key3(10)));
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:256
INSERT INTO t1 VALUES("1", "2", 3, "4");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:263
INSERT INTO t1 VALUES("2", "2", 3, "4");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:273
SET SESSION debug = 'd, dont_log_column_name';
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:274
INSERT INTO t1 VALUES("3", "2", 3, "4");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:284
CREATE TABLE t1(c1 int, c2 BLOB);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:286
SET SESSION debug = 'd,inject_invalid_column_type';
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:287
INSERT INTO t1 VALUES(1, "a");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:298
SET SESSION debug = 'd,inject_invalid_blob_size';
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:299
INSERT INTO t1 VALUES(2, "b");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:310
CREATE TABLE t1(c_geometry GEOMETRY, c_point POINT, c_multilinestring MULTILINESTRING);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:314
SET SESSION debug = 'd,inject_invalid_geometry_type';
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:328
CREATE TABLE t1(c_int INT, c_tiny_int_unsigned TINYINT UNSIGNED,
  c_binary BINARY(10), c_text TEXT, c_point POINT);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:331
SET session debug='d,simulate_no_optional_metadata';
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:332
INSERT INTO t1(c_int) VALUES(1);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:344
CREATE TABLE t1(c1 char(10) PRIMARY KEY);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:346
SET session debug='d,simulate_init_charset_field_error';
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:347
INSERT INTO t1 VALUES("a");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:350
SET session debug='d,simulate_init_primary_key_field_error';
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:351
INSERT INTO t1 VALUES("b");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:377
UPDATE t1 SET c1=4 WHERE c4=5;
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:383
INSERT INTO t1(c1, c4) VALUES(3, 6);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:385
UPDATE t1 SET c1=4 WHERE c4=6;
--#
-- source: suite/binlog/t/binlog_temp_table_prevents_switch_session_binlog_format.test:51
CREATE TEMPORARY TABLE t1 (a VARCHAR(100));
--#
-- source: suite/binlog/t/binlog_temporary_tables_user_var_event.test:24
CREATE TEMPORARY TABLE t2(id INT);
--#
-- source: suite/binlog/t/binlog_temporary_tables_user_var_event.test:25
SET @id := 1;
--#
-- source: suite/binlog/t/binlog_temporary_tables_user_var_event.test:26
DELETE FROM t1 WHERE id LIKE @id;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:26
CREATE TABLE t1 (f1 BINARY(2) PRIMARY KEY);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:28
CREATE TABLE t2 (f1 BINARY(2) PRIMARY KEY, f2 BINARY(2),
FOREIGN KEY(f1) REFERENCES t1(f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:31
CREATE TABLE t3 (f1 BINARY(2) PRIMARY KEY, f2 BINARY(2),
FOREIGN KEY(f2) REFERENCES t1(f1) ON DELETE SET NULL ON UPDATE SET NULL);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:34
CREATE TABLE t22 (f1 BINARY(2) PRIMARY KEY, f2 BINARY(2),
FOREIGN KEY(f1) REFERENCES t2(f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:38
INSERT INTO t2 VALUES (10, 10), (20, 20), (30, 30);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:39
INSERT INTO t3 VALUES (10, 10), (20, 20), (30, 30);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:40
INSERT INTO t22 VALUES (10, 10), (20, 20), (30, 30);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:55
UPDATE t1 SET f1=50 WHERE f1=20;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:71
DELETE FROM t1 WHERE f1=10;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:84
DROP TABLE t22, t3, t2, t1;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql_triggers.test:31
CREATE TABLE logtable (id BINARY(1) PRIMARY KEY, action VARCHAR(128), oldval BINARY(2), newval BINARY(2));
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql_triggers.test:39
CREATE TRIGGER trg1 AFTER DELETE ON t1
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES (1, "t1-AFTER-DELETE", OLD.f1, 0);
END//

CREATE TRIGGER trg2 AFTER DELETE ON t2
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES (2, "t2-AFTER-DELETE", OLD.f2, 0);
END//

CREATE TRIGGER trg3 AFTER UPDATE ON t1
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES (3, "t1-AFTER-UPDATE", OLD.f1, NEW.f1);
END//

CREATE TRIGGER trg4 AFTER UPDATE ON t2
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES (4, "t2-AFTER-UPDATE", OLD.f2, NEW.f2);
END//
delimiter ;//

--echo
SELECT * FROM t1 ORDER BY f1;
SELECT * FROM t2 ORDER BY f1;
SELECT * FROM logtable ORDER by id;


--echo
--echo 
--echo 
--echo 
--echo 
SET enable_cascade_triggers = ON;
SET @@GLOBAL.DEBUG= '+d,PKE_assert_single_primary_key_generated_update_fk_sql_triggers';
UPDATE t1 SET f1=50 WHERE f1=20;
SET @@GLOBAL.DEBUG= '-d,PKE_assert_single_primary_key_generated_update_fk_sql_triggers';

--echo
SELECT * FROM t1 ORDER BY f1;
SELECT * FROM t2 ORDER BY f1;
SELECT * FROM logtable ORDER by id;


--echo
--echo 
--echo 
--echo 
--echo 
SET enable_cascade_triggers = ON;
SET @@GLOBAL.DEBUG= '+d,PKE_assert_single_primary_key_generated_delete_fk_sql_triggers';
DELETE FROM t1 WHERE f1=10;
UPDATE t1 SET f1=50 where f1=20;
SET @@GLOBAL.DEBUG= '-d,PKE_assert_single_primary_key_generated_delete_fk_sql_triggers';

--echo
SELECT * FROM t1 ORDER BY f1;
SELECT * FROM t2 ORDER BY f1;
SELECT * FROM logtable ORDER by id;


--echo
--echo 
--echo 
SET enable_cascade_triggers = DEFAULT;
DROP TABLE logtable, t2, t1;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:23
CREATE TABLE t1(a int primary key);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:24
CREATE TABLE t2(a int primary key);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:32
SAVEPOINT S1;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:34
INSERT INTO t1 values(4);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:35
SAVEPOINT S2;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:36
INSERT INTO t1 values(5);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:37
INSERT INTO t1 values(6);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:38
SAVEPOINT S3;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:39
SAVEPOINT S4;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:45
RELEASE SAVEPOINT S4;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:47
INSERT INTO t1 values(7);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:54
ROLLBACK TO S2;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:61
ROLLBACK TO S3;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:83
INSERT INTO t1 values (5);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:89
UPDATE t1,t2 SET t1.a=3, t2.a=3;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:94
ROLLBACK TO SAVEPOINT S1;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_clear_identifiers.test:21
SET @save_session_debug= @@SESSION.debug;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_clear_identifiers.test:22
SET @@SESSION.debug = "+d,transaction_write_set_savepoint_clear_on_commit_rollback";
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_clear_identifiers.test:27
SAVEPOINT S0;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_clear_identifiers.test:46
SET @@SESSION.debug= @save_session_debug;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_insert_overwrite_identifier.test:21
SET @@SESSION.debug = "+d,transaction_write_set_savepoint_add_savepoint";
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_insert_overwrite_identifier.test:31
ROLLBACK TO S0;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_level.test:31
SET @@SESSION.debug = "+d,transaction_write_set_savepoint_level";
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_level.test:33
CREATE TABLE t1 (c1 INT NOT NULL PRIMARY KEY);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_level.test:34
CREATE TABLE t2 (c1 INT NOT NULL PRIMARY KEY);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_level.test:35
CREATE TABLE t3 (c1 INT NOT NULL PRIMARY KEY);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_level.test:36
CREATE TABLE t4 (c1 INT NOT NULL PRIMARY KEY);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_level.test:43
CREATE TRIGGER t1_tr1 BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  SAVEPOINT S1;
  INSERT INTO t2 VALUES (NEW.c1);
END|




CREATE FUNCTION f1(x INT) RETURNS INT
BEGIN
  INSERT INTO t2 VALUES (x);
  SAVEPOINT S1;
  INSERT INTO t1 VALUES (100);
  ROLLBACK TO S1;

  RETURN (1);
END|

DELIMITER ;|

BEGIN;


SAVEPOINT S1;
INSERT INTO t1 VALUES (1);


ROLLBACK TO S1;



SELECT f1(102);



SET @@SESSION.debug = "+d,transaction_write_set_size_2";



SELECT f1(101);

COMMIT;

SET @@SESSION.debug= @save_session_debug;




DELIMITER;
--#
-- source: suite/binlog/t/binlog_truncate_kill.test:28
CREATE TABLE t0(id INT AUTO_INCREMENT PRIMARY KEY, a INT, b INT) ENGINE=MyISAM;
--#
-- source: suite/binlog/t/binlog_truncate_kill.test:30
INSERT INTO t1(a, b) VALUES(1,2),(2,4),(3,6),(4,8),(5,10);
--#
-- source: suite/binlog/t/binlog_truncate_kill.test:31
SET DEBUG_SYNC = "open_and_process_table signal truncate_before_lock wait_for forever";
--#
-- source: suite/binlog/t/binlog_truncate_kill.test:35
SET DEBUG_SYNC = "now wait_for truncate_before_lock";
--#
-- source: suite/binlog/t/binlog_truncate_kill.test:42
SELECT ((@id := id) - id) FROM information_schema.processlist WHERE processlist.info LIKE '%TRUNCATE t1%' AND state LIKE '%open_and_process_table%';
--#
-- source: suite/binlog/t/binlog_truncate_kill.test:59
DROP TABLE t1, t0;
--#
-- source: suite/binlog/t/binlog_truncate_myisam.test:5
SET @old_binlog_format=@@binlog_format;
--#
-- source: suite/binlog/t/binlog_truncate_myisam.test:19
SET BINLOG_FORMAT=@old_binlog_format;
--#
-- source: suite/binlog/t/binlog_trx_compression_level_zstd_no_effect.test:48
SET @@session.binlog_transaction_compression = ON;
--#
-- source: suite/binlog/t/binlog_trx_compression_level_zstd_no_effect.test:55
SET @@session.binlog_transaction_compression_level_zstd = 1;
--#
-- source: suite/binlog/t/binlog_trx_compression_level_zstd_no_effect.test:64
INSERT INTO t VALUES (LOAD_FILE('../../std_data/mysqldump_57.sql'));
--#
-- source: suite/binlog/t/binlog_trx_compression_level_zstd_no_effect.test:80
SET @@session.binlog_transaction_compression_level_zstd = 19;
--#
-- source: suite/binlog/t/binlog_unsafe_commit_db.test:16
CREATE TABLE t1(c1 INT AUTO_INCREMENT PRIMARY KEY, c2 VARCHAR(200))
  PARTITION BY HASH (c1) PARTITIONS 4;
--#
-- source: suite/binlog/t/binlog_unsafe_commit_db.test:18
INSERT INTO t1 VALUES(1, ""), (2, ""), (3, ""),(4, "");
--#
-- source: suite/binlog/t/binlog_unsafe_commit_parent.test:94
INSERT INTO t1(c2) VALUES("use max_comitted as last_committed");
--#
-- source: suite/binlog/t/binlog_unsafe_commit_parent.test:110
INSERT INTO t1(c2) VALUES("use 0 as last_committed");
--#
-- source: suite/binlog/t/binlog_user_if_exists.test:6
SET SESSION sql_log_bin= 0;
--#
-- source: suite/binlog/t/binlog_user_if_exists.test:7
call mtr.add_suppression("Following users were specified in CREATE USER IF NOT EXISTS");
--#
-- source: suite/binlog/t/binlog_user_if_exists.test:8
call mtr.add_suppression("Following users were specified in ALTER USER IF EXISTS");
--#
-- source: suite/binlog/t/binlog_user_if_exists.test:9
SET SESSION sql_log_bin= 1;
--#
-- source: suite/binlog/t/binlog_user_if_exists.test:16
CREATE USER IF NOT EXISTS u1@localhost, u2@localhost;
--#
-- source: suite/binlog/t/binlog_user_if_exists.test:17
ALTER USER IF EXISTS u1@localhost ACCOUNT LOCK;
--#
-- source: suite/binlog/t/binlog_user_if_exists.test:19
DROP USER IF EXISTS u2@localhost;
--#
-- source: suite/binlog/t/binlog_user_if_exists.test:26
CREATE USER IF NOT EXISTS b21807286@localhost IDENTIFIED BY 'haha';
--#
-- source: suite/binlog/t/binlog_user_if_exists.test:27
CREATE USER IF NOT EXISTS b21807286@localhost IDENTIFIED BY 'haha2';
--#
-- source: suite/binlog/t/binlog_user_if_exists.test:28
ALTER USER IF EXISTS b21807286@localhost IDENTIFIED BY 'haha3';
--#
-- source: suite/binlog/t/binlog_user_if_exists.test:29
ALTER USER IF EXISTS b21807286_not_exists@localhost IDENTIFIED BY 'haha4';
--#
-- source: suite/binlog/t/binlog_variables_log_statements_unsafe_for_binlog.test:26
CALL mtr.add_suppression("Unsafe statement written to the binary log");
--#
-- source: suite/binlog/t/binlog_variables_log_statements_unsafe_for_binlog.test:31
CREATE TABLE test.unsafe (i int auto_increment primary key, j int) engine = innodb;
--#
-- source: suite/binlog/t/binlog_variables_log_statements_unsafe_for_binlog.test:33
INSERT INTO test.unsafe (j) VALUES (1), (2), (3);
--#
-- source: suite/binlog/t/binlog_variables_log_statements_unsafe_for_binlog.test:43
UPDATE test.unsafe SET j = 4 LIMIT 1;
--#
-- source: suite/binlog/t/binlog_variables_log_statements_unsafe_for_binlog.test:73
DROP TABLE test.unsafe;
--#
-- source: suite/binlog/t/binlog_write_error.test:31
DROP TRIGGER IF EXISTS tr1;
--#
-- source: suite/binlog/t/binlog_write_error.test:32
DROP TRIGGER IF EXISTS tr2;
--#
-- source: suite/binlog/t/binlog_write_error.test:33
DROP VIEW IF EXISTS v1, v2;
--#
-- source: suite/binlog/t/binlog_writeset_tracking_with_mixed.test:36
CREATE TABLE t1 (a INT PRIMARY KEY AUTO_INCREMENT, b INT);
--#
-- source: suite/binlog/t/binlog_writeset_tracking_with_mixed.test:39
INSERT INTO t1 (b) VALUES(4), (5), (6);
--#
-- source: suite/binlog/t/binlog_writeset_tracking_with_mixed.test:46
SET binlog_format=MIXED;
--#
-- source: suite/binlog/t/binlog_writeset_tracking_with_mixed.test:49
UPDATE t1 SET b=55 WHERE a=5;
--#
-- source: suite/binlog/t/binlog_writeset_tracking_with_mixed.test:50
INSERT INTO t1 (b) VALUES(ceil(rand()*100));
--#
-- source: suite/binlog/t/binlog_wrong_last_committed.test:39
CREATE TABLE t1(c1 INT PRIMARY KEY, c2 INT) ENGINE = InnoDB;
--#
-- source: suite/binlog/t/binlog_wrong_last_committed.test:42
SET DEBUG_SYNC = "bgc_after_enrolling_for_commit_stage
                  SIGNAL insert1_ready WAIT_FOR continue_commit_stage";
--#
-- source: suite/binlog/t/binlog_wrong_last_committed.test:51
SET DEBUG_SYNC = "now WAIT_FOR insert1_ready";
--#
-- source: suite/binlog/t/binlog_wrong_last_committed.test:56
SET DEBUG_SYNC = "reached_finish_commit WAIT_FOR insert2_finish";
--#
-- source: suite/binlog/t/binlog_wrong_last_committed.test:67
SET DEBUG_SYNC = "now SIGNAL continue_commit_stage";
--#
-- source: suite/binlog/t/binlog_wrong_last_committed.test:71
UPDATE t1 SET c2 = 2 WHERE c1 = 2;
--#
-- source: suite/binlog/t/binlog_wrong_last_committed.test:73
SET DEBUG_SYNC = "now SIGNAL insert2_finish";
--#
-- source: suite/binlog/t/binlog_xa_commit_failure.test:63
SET @debug_save= @@GLOBAL.DEBUG;
--#
-- source: suite/binlog/t/binlog_xa_handling.test:13
CALL mtr.add_suppression("Statement is unsafe because it is being used inside a XA transaction");
--#
-- source: suite/binlog/t/binlog_xa_handling.test:18
XA START'','';
--#
-- source: suite/binlog/t/binlog_xa_handling.test:23
BINLOG '
SOgWTg8BAAAAbgAAAHIAAAAAAAQANS42LjMtbTUtZGVidWctbG9nAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAABI6BZOEzgNAAgAEgAEBAQEEgAAVgAEGggAAAAICAgCAAAAAAVAYI8=';
--#
-- source: suite/binlog/t/binlog_xa_handling.test:26
XA END'';
--#
-- source: suite/binlog/t/binlog_xa_handling.test:27
XA PREPARE'';
--#
-- source: suite/binlog/t/binlog_xa_handling.test:28
XA COMMIT'';
--#
-- source: suite/binlog/t/binlog_xa_handling.test:42
SELECT  @@session.pseudo_replica_mode;
--#
-- source: suite/binlog/t/binlog_xa_handling.test:45
SET @@session.pseudo_replica_mode=1;
--#
-- source: suite/binlog/t/binlog_xa_handling.test:53
SET @@gtid_next = "AUTOMATIC";
--#
-- source: suite/binlog/t/binlog_xa_handling.test:54
XA START 'xa_rollback';
--#
-- source: suite/binlog/t/binlog_xa_handling.test:58
XA END 'xa_rollback';
--#
-- source: suite/binlog/t/binlog_xa_handling.test:59
XA ROLLBACK 'xa_rollback';
--#
-- source: suite/binlog/t/binlog_xa_handling.test:71
XA START 'xa_disconnect';
--#
-- source: suite/binlog/t/binlog_xa_handling.test:78
XA START 'xa_commit';
--#
-- source: suite/binlog/t/binlog_xa_handling.test:82
XA END 'xa_commit';
--#
-- source: suite/binlog/t/binlog_xa_handling.test:83
XA PREPARE 'xa_commit';
--#
-- source: suite/binlog/t/binlog_xa_handling.test:84
XA COMMIT 'xa_commit';
--#
-- source: suite/binlog/t/binlog_xa_handling.test:111
XA BEGIN 'xa1';
--#
-- source: suite/binlog/t/binlog_xa_handling.test:116
XA COMMIT 'xa1' ONE PHASE;
--#
-- source: suite/binlog/t/binlog_xa_prepare_failure.test:37
SET @@SESSION.debug = "+d,simulate_xa_prepare_failure_in_cache_finalize";
--#
-- source: suite/binlog/t/binlog_xa_prepare_failure.test:41
SET @@SESSION.debug = "+d,simulate_failure_in_before_commit_hook";
--#
-- source: suite/binlog/t/binlog_xa_prepare_failure.test:45
SET @@SESSION.debug = "+d,simulate_transaction_rollback_request";
--#
-- source: suite/binlog/t/binlog_xa_recovery_errors.test:60
.*Storage engines failed to recover one or more transactions*
.*Can.t init tc log.*
.*Aborting.*;
--#
-- source: suite/binlog/t/binlog_xa_rollback_failure.test:15
CREATE TABLE t1(id INT PRIMARY KEY);
--#
-- source: suite/binlog/t/binlog_xa_rollback_failure.test:38
XA ROLLBACK '2';
--#
-- source: suite/binlog/t/binlog_xa_trx_split_across_binlog.test:29
SET @save_max_binlog_size=@@global.max_binlog_size;
--#
-- source: suite/binlog/t/binlog_xa_trx_split_across_binlog.test:36
CREATE TABLE t1(i varchar(4096));
--#
-- source: suite/binlog/t/binlog_xa_trx_split_across_binlog.test:38
INSERT INTO t1 VALUES (REPEAT('a', 4096));
--#
-- source: suite/binlog/t/binlog_xid_xa_nullbyte.test:49
INSERT INTO t VALUES (2);
--#
-- source: suite/binlog/t/compression_extra.test:18
CREATE TABLE t1(c1 INT PRIMARY KEY, data TEXT(30000));
--#
-- source: suite/binlog/t/compression_extra.test:19
CREATE TABLE t2(c1 INT PRIMARY KEY, data TEXT(30000));
--#
-- source: suite/binlog/t/compression_extra.test:24
INSERT INTO t1 VALUES (1, REPEAT ('a', 1000));
--#
-- source: suite/binlog/t/compression_extra.test:25
INSERT INTO t2 VALUES (1, REPEAT ('b', 1000));
--#
-- source: suite/binlog/t/compression_extra.test:65
INSERT INTO t1 VALUES (1, REPEAT ('1', 1000));
--#
-- source: suite/binlog/t/compression_extra.test:68
SET @@binlog_transaction_compression_level_zstd = 10;
--#
-- source: suite/binlog/t/compression_extra.test:71
INSERT INTO t1 VALUES (2, REPEAT ('2', 1000));
--#
-- source: suite/binlog/t/compression_incident_event.test:12
call mtr.add_suppression("An incident event has been written to the binary log which will stop the replicas");
--#
-- source: suite/binlog/t/show_binlog_events_no_lock.test:28
SET DEBUG_SYNC = "wait_in_show_binlog_events_loop SIGNAL reached_for_loop WAIT_FOR go_ahead";
--#
-- source: suite/binlog/t/show_binlog_events_no_lock.test:33
SET DEBUG_SYNC = "now WAIT_FOR reached_for_loop";
--#
-- source: suite/binlog/t/show_binlog_events_no_lock.test:42
SET DEBUG_SYNC = "now SIGNAL go_ahead";
--#
-- source: suite/binlog_gtid/t/binlog_flush_logs_error.test:27
call mtr.add_suppression("An out-of-memory error occurred while saving the set of GTID.*");
--#
-- source: suite/binlog_gtid/t/binlog_flush_logs_error.test:29
call mtr.add_suppression("Got error .*");
--#
-- source: suite/binlog_gtid/t/binlog_flush_logs_error.test:30
CALL mtr.add_suppression("Unable to create a new binlog file.");
--#
-- source: suite/binlog_gtid/t/binlog_group_commit_gtid_order.test:37
SET @free_intervals_mutex_before= (
  SELECT COUNT_STAR
  FROM performance_schema.events_waits_summary_global_by_event_name WHERE
  EVENT_NAME='wait/synch/mutex/sql/Gtid_set::gtid_executed::free_intervals_mutex');
--#
-- source: suite/binlog_gtid/t/binlog_group_commit_gtid_order.test:51
SET DEBUG_SYNC='reached_finish_commit SIGNAL go_con2 WAIT_FOR go_con1';
--#
-- source: suite/binlog_gtid/t/binlog_group_commit_gtid_order.test:69
SET DEBUG_SYNC='now WAIT_FOR go_con2';
--#
-- source: suite/binlog_gtid/t/binlog_group_commit_gtid_order.test:79
SET DEBUG_SYNC='now WAIT_FOR signal_leaving_finish_commit';
--#
-- source: suite/binlog_gtid/t/binlog_group_commit_gtid_order.test:89
SET DEBUG_SYNC='now SIGNAL go_con1';
--#
-- source: suite/binlog_gtid/t/binlog_group_commit_gtid_order.test:110
SET @free_intervals_mutex_after= (
  SELECT COUNT_STAR
  FROM performance_schema.events_waits_summary_global_by_event_name WHERE
  EVENT_NAME='wait/synch/mutex/sql/Gtid_set::gtid_executed::free_intervals_mutex');
--#
-- source: suite/binlog_gtid/t/binlog_gtid_accessible_table_with_readonly.test:108
SET DEBUG = "d,simulate_max_binlog_size";
--#
-- source: suite/binlog_gtid/t/binlog_gtid_automatic_using_rolled_back.test:46
SELECT @@GLOBAL.GTID_EXECUTED, @@GLOBAL.GTID_OWNED;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_bgc_ticket_manager.test:8
CREATE TABLE t (
  c1 INT NOT NULL PRIMARY KEY,
  c2 INT
);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_binlog_recovery_errors.test:237
.*Found.*prepared XA transactions.*
.*Can.t init tc log.*
.*Aborting.*;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_binlog_recovery_errors.test:296
XA START 'y';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_binlog_recovery_errors.test:298
XA END 'y';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_binlog_recovery_errors.test:299
XA PREPARE 'y';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_binlog_recovery_errors.test:331
CREATE TABLE tmp1 (i INT) ENGINE=MyISAM;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_binlog_recovery_errors.test:333
SET @@SESSION.binlog_format = STATEMENT;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_cache.test:13
CREATE TABLE t (a VARCHAR(1000000)) ENGINE = InnoDB;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_cache.test:15
INSERT INTO t VALUES (REPEAT('a', 20000));
--#
-- source: suite/binlog_gtid/t/binlog_gtid_cache.test:16
SAVEPOINT sp;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_cache.test:18
ROLLBACK TO sp;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_compress_at_server_start.test:32
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY) ENGINE=INNODB;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_diagnostic_area.test:42
CALL mtr.add_suppression("Error persisting GTIDs to table");
--#
-- source: suite/binlog_gtid/t/binlog_gtid_diagnostic_area.test:45
CREATE TABLE t0(c0 int);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_diagnostic_area.test:68
INSERT INTO t0 VALUES(10);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_diagnostic_area.test:107
ALTER TABLE mysql.gtid_executed DROP COLUMN interval_end;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_diagnostic_area.test:113
ALTER TABLE mysql.gtid_executed ADD  interval_end BIGINT NOT NULL COMMENT 'Last number of interval.' AFTER interval_start;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:53
SELECT @@GLOBAL.GTID_EXECUTED;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:55
SELECT @@SESSION.GTID_EXECUTED;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:66
SELECT @@GLOBAL.GTID_PURGED;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:69
SELECT @@SESSION.GTID_PURGED;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:77
SELECT @@GLOBAL.GTID_OWNED;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:78
SELECT @@SESSION.GTID_OWNED;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:88
SELECT @@SESSION.GTID_NEXT;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:90
SET @@SESSION.GTID_NEXT= 'AUTOMATIC';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:130
SET @@SESSION.GTID_NEXT= NULL;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:134
SET @@SESSION.GTID_NEXT= 10;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:138
SET @@SESSION.GTID_NEXT= '10';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:174
CREATE USER nonsuper@localhost;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:175
GRANT SELECT ON *.* TO nonsuper@localhost;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:185
SELECT @@GLOBAL.GTID_NEXT;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:189
SET GTID_NEXT = 'AUTOMATIC';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:194
SELECT set_var();
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:195
DROP FUNCTION set_var;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:201
DROP TRIGGER t;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:205
SET @@SESSION.GTID_NEXT = f();
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:295
CREATE TABLE t2 ENGINE=MyISAM AS SELECT * FROM t1;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:311
DROP USER nonsuper@localhost;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:319
BEGIN
  SET @@SESSION.GTID_NEXT = '$ida:16';
  ROLLBACK;
  SET @@SESSION.GTID_NEXT = 'AUTOMATIC';
END;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_exhausted.test:30
CREATE TABLE t1 (a INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_log_status_errors.test:18
CHANGE REPLICATION SOURCE TO SOURCE_HOST='127.0.0.1';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_log_status_errors.test:24
SELECT * FROM performance_schema.log_status;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_log_status_errors.test:64
SELECT * FROM performance_schema.log_status ORDER BY 1;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_myisam.test:16
CREATE TABLE `t2` (
  `a` int(11) NOT NULL auto_increment,
  `b` int(11) default NULL,
  PRIMARY KEY  (`a`)
) ENGINE=INNODB DEFAULT CHARSET=latin1 ;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_next_partially_failed_grant.test:30
call mtr.add_suppression("REVOKE/GRANT failed while storing table level and column level grants in the privilege tables. An incident event has been written to the binary log which will stop the replicas.");
--#
-- source: suite/binlog_gtid/t/binlog_gtid_next_partially_failed_stmts.test:31
call mtr.add_suppression("Did not write failed .* into binary log while storing table level and column level grants in the privilege tables");
--#
-- source: suite/binlog_gtid/t/binlog_gtid_next_partially_failed_stmts.test:69
GRANT SELECT(a) ON t1 TO u1@h;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_not_yet_determined_reacquire.test:63
BINLOG
'3cTpWw8BAAAAeAAAAHwAAAABAAQAOC4wLjE0LWRlYnVnAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAADdxOlbEwANAAgAAAAABAAEAAAAYAAEGggAAAAICAgCAAAACgoKKioAEjQA
CgEyBOzV';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_not_yet_determined_reacquire.test:96
SET @@GTID_NEXT = "AUTOMATIC";
--#
-- source: suite/binlog_gtid/t/binlog_gtid_ok_packet_all_gtids.test:54
SET SESSION session_track_gtids='ALL_GTIDS';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_ok_packet_all_gtids.test:60
SET SESSION session_track_gtids='OWN_GTID';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_ok_packet_all_gtids.test:66
SET SESSION session_track_gtids='OFF';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_ps_reprepare.test:96
PREPARE stmt1 FROM 'INSERT INTO t1 VALUES (1)';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:17
CREATE TABLE log (
  c1 INT AUTO_INCREMENT PRIMARY KEY,
  c2 TEXT,
  c3 INT NOT NULL DEFAULT 0);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:30
SET GTID_NEXT=AUTOMATIC;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:36
INSERT INTO log (c2) VALUES ('XA COMMIT');
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:43
INSERT INTO log (c2) VALUES ('XA ROLLBACK');
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:45
XA PREPARE 'b';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:56
INSERT INTO log (c2) VALUES ('SBR only DML transaction');
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:61
INSERT INTO log (c2) VALUES ('SBR and RBR DML transaction');
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:62
INSERT INTO log (c2, c3) VALUES ('SBR and RBR DML transaction', RAND()*100);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:67
INSERT INTO log (c2, c3) VALUES ('RBR only DML transaction', RAND()*100);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:72
INSERT INTO log (c2, c3) VALUES ('RBR only DML transaction with SAVEPOINT', RAND()*100);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:75
SAVEPOINT `b`;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:80
SET @@SESSION.binlog_rows_query_log_events = ON;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:82
INSERT INTO log (c2, c3) VALUES ('DML with rows query info', RAND()*100);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:84
SET @@SESSION.binlog_rows_query_log_events = OFF;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:92
DROP TABLE t1, t2, log;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_response_packet.test:16
set session session_track_gtids='own_gtid';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_response_packet.test:19
set session session_track_gtids='all_gtids';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_response_packet.test:22
set session session_track_gtids='off';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_response_packet.test:37
SELECT @@server_uuid;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_response_packet.test:39
SET SESSION SESSION_TRACK_GTIDS=OFF;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_response_packet.test:40
SET SESSION GTID_NEXT='11111111-AAAA-2222-BBBB-000000000000:1';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_response_packet.test:44
SET SESSION SESSION_TRACK_GTIDS=OWN_GTID;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_response_packet.test:45
SET SESSION GTID_NEXT='11111111-AAAA-2222-BBBB-111111111111:1';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_response_packet.test:49
SET SESSION SESSION_TRACK_GTIDS=ALL_GTIDS;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_response_packet.test:50
CREATE TABLE t3 (c1 INT) Engine=InnoDB;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_table_readonly.test:90
SET DEBUG = "d,gtid_executed_readonly";
--#
-- source: suite/binlog_gtid/t/binlog_gtid_table_readonly.test:93
CALL mtr.add_suppression(".Turning logging off for the whole duration of the MySQL server process.");
--#
-- source: suite/binlog_gtid/t/binlog_gtid_table_readonly.test:94
CALL mtr.add_suppression(".Gtid table is not ready to be used.");
--#
-- source: suite/binlog_gtid/t/binlog_gtid_table_readonly.test:126
SET DEBUG = "d,gtid_executed_readonly,simulate_max_binlog_size";
--#
-- source: suite/binlog_gtid/t/binlog_gtid_table_readonly.test:163
CALL mtr.add_suppression(".");
--#
-- source: suite/binlog_gtid/t/binlog_gtid_tag_and_mode.test:126
CREATE TABLE t1 (a INT AUTO_INCREMENT PRIMARY KEY) engine=Innodb;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_tag_and_mode.test:128
SET GTID_NEXT= "AUTOMATIC:aa";
--#
-- source: suite/binlog_gtid/t/binlog_gtid_tag_and_mode.test:151
SET GTID_NEXT='AUTOMATIC:tag_other';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_tag_and_mode.test:157
SET GTID_NEXT= "11111111-1111-1111-1111-111111111111:tag_other:1";
--#
-- source: suite/binlog_gtid/t/binlog_gtid_tag_and_mode.test:182
SET GTID_NEXT= "11111111-1111-1111-1111-111111111111:tag_other:2";
--#
-- source: suite/binlog_gtid/t/binlog_gtid_tag_and_mode.test:188
SET GTID_NEXT= "AUTOMATIC";
--#
-- source: suite/binlog_gtid/t/binlog_gtid_tag_and_mode.test:206
SET GTID_NEXT='AUTOMATIC:tag';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_tag_and_mode.test:266
SET GTID_NEXT='AUTOMATIC:test_3';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_tagged_log_event_encoding.test:39
SET SESSION original_commit_timestamp = 1;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_tagged_log_event_encoding.test:41
SET GTID_NEXT= "11111111-1111-1111-1111-111111111111:tag:1";
--#
-- source: suite/binlog_gtid/t/binlog_gtid_unknown_xid.test:64
SET @@AUTOCOMMIT=0;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_unknown_xid.test:66
SET SESSION GTID_NEXT='aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee:1';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_unknown_xid.test:74
SET @@AUTOCOMMIT=1;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_unknown_xid.test:82
SET SESSION GTID_NEXT='aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee:2';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_unknown_xid.test:110
SET SESSION GTID_NEXT='aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee:3';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_unknown_xid.test:126
SET SESSION GTID_NEXT='aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee:4';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_unknown_xid.test:128
INSERT INTO t2 VALUES(4);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_plus_normal_multiple_failures.test:89
.*Found .* prepared XA transactions.*
.*Storage engines failed to recover one or more transactions*;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_prepare_recover_before_gtid_externalization.test:29
XA START 'xa_prepare_detach_on';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_prepare_recover_before_gtid_externalization.test:31
XA END 'xa_prepare_detach_on';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_prepare_recover_before_gtid_externalization.test:58
XA ROLLBACK 'xa_prepare_detach_on';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_prepare_recover_before_gtid_externalization.test:61
SET @@SESSION.xa_detach_on_prepare = OFF;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_prepare_recover_before_gtid_externalization.test:64
XA START 'xa_prepare_detach_off';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_prepare_recover_before_gtid_externalization.test:66
XA END 'xa_prepare_detach_off';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_prepare_recover_before_gtid_externalization.test:92
XA ROLLBACK 'xa_prepare_detach_off';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_prepare_recover_before_gtid_externalization_no_order.test:36
XA START 'xa_prepare_no_order';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_prepare_recover_before_gtid_externalization_no_order.test:38
XA END 'xa_prepare_no_order';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_prepare_recover_before_gtid_externalization_no_order.test:65
XA ROLLBACK 'xa_prepare_no_order';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:39
SET SESSION sql_log_bin=0;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:40
XA START 'old_commit';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:42
XA END 'old_commit';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:43
XA PREPARE 'old_commit';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:44
XA COMMIT 'old_commit';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:47
SET SESSION sql_log_bin=1;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:48
XA START 'after_commit';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:50
XA END 'after_commit';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:51
XA PREPARE 'after_commit';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:56
XA ROLLBACK 'after_commit';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:62
XA START 'old_rollback';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:64
XA END 'old_rollback';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:65
XA PREPARE 'old_rollback';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:66
XA ROLLBACK 'old_rollback';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:70
XA START 'after_rollback';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:72
XA END 'after_rollback';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:73
XA PREPARE 'after_rollback';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:78
XA ROLLBACK 'after_rollback';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:83
SET SESSION xa_detach_on_prepare=ON;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:85
XA START 'detached_commit';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:87
XA END 'detached_commit';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:88
XA PREPARE 'detached_commit';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:89
XA COMMIT 'detached_commit';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:94
XA START 'detached_rollback';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:95
INSERT INTO t1 VALUES (7);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:96
XA END 'detached_rollback';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:97
XA PREPARE 'detached_rollback';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:98
XA ROLLBACK 'detached_rollback';
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:100
INSERT INTO t1 VALUES (8);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_recover_before_gtid_externalization.test:68
XA PREPARE 'xa_rollback';
--#
-- source: suite/binlog_gtid/t/binlog_gtids_table_gcov.test:27
call mtr.add_suppression("Failed to save the set of Global Transaction "
                         "Identifiers of the last binary log into the "
                         "mysql.gtid_executed table while the server was "
                         "shutting down. The next server restart will make "
                         "another attempt to save Global Transaction "
                         "Identifiers into the table.");
--#
-- source: suite/binlog_gtid/t/binlog_gtids_table_gcov.test:49
SELECT * FROM mysql.gtid_executed;
--#
-- source: suite/binlog_gtid/t/binlog_gtids_table_gcov.test:54
call mtr.add_suppression(".* Turning logging off for the whole duration of the "
                         "MySQL server process. To turn it on again: fix the "
                         "cause, shutdown the MySQL server and restart it.");
--#
-- source: suite/binlog_gtid/t/binlog_gtids_table_gcov.test:57
call mtr.add_suppression("ERROR.*Unable to create a new binlog file: Table "
                         "`mysql.gtid_executed` couldn't be opened. Current"
                         " binlog file was flushed to disk and will be kept"
                         " in use.");
--#
-- source: suite/binlog_gtid/t/binlog_mts_logical_clock_gtid_myisam.test:14
CREATE TABLE t1 (a int) ENGINE= innodb;
--#
-- source: suite/binlog_gtid/t/binlog_mts_logical_clock_gtid_myisam.test:15
CREATE TABLE tm (a int) ENGINE= MyISAM;
--#
-- source: suite/binlog_gtid/t/binlog_mts_logical_clock_gtid_myisam.test:17
CREATE TEMPORARY TABLE ttm1 (a INT) ENGINE=MyISAM;
--#
-- source: suite/binlog_gtid/t/binlog_mts_logical_clock_gtid_myisam.test:18
CREATE TEMPORARY TABLE tti1 (a INT) ENGINE=Innodb;
--#
-- source: suite/binlog_gtid/t/binlog_mts_logical_clock_gtid_myisam.test:22
DROP TABLE tm,t1,ttm1,tti1;
--#
-- source: suite/binlog_gtid/t/binlog_mysqlbinlog_concat.test:61
INSERT INTO t2 values (2);
--#
-- source: suite/binlog_gtid/t/binlog_mysqlbinlog_concat.test:72
INSERT INTO t3 values (3);
--#
-- source: suite/binlog_gtid/t/binlog_shutdown_hang.test:25
CREATE TABLE t (f INT PRIMARY KEY) ENGINE=INNODB;
--#
-- source: suite/binlog_gtid/t/binlog_shutdown_hang.test:27
INSERT INTO t VALUES (10);
--#
-- source: suite/binlog_gtid/t/binlog_simulate_crash_and_error_on_compress_gtid_table.test:29
call mtr.add_suppression("Failed to compress the gtid_executed table.");
--#
-- source: suite/binlog_gtid/t/binlog_simulate_crash_and_error_on_compress_gtid_table.test:41
SET DEBUG_SYNC= 'now SIGNAL notified_thread_complete';
--#
-- source: suite/binlog_gtid/t/binlog_simulate_crash_and_error_on_compress_gtid_table.test:75
SET DEBUG_SYNC='now WAIT_FOR compression_failed';
--#
-- source: suite/binlog_gtid/t/binlog_simulate_crash_and_error_on_compress_gtid_table.test:96
SET DEBUG_SYNC='now WAIT_FOR fetch_thread_stage';
--#
-- source: suite/binlog_gtid/t/binlog_simulate_crash_and_error_on_compress_gtid_table.test:106
call mtr.add_suppression("Failed to delete the row: .* from "
                         "the gtid_executed table.");
--#
-- source: suite/binlog_gtid/t/binlog_wait_for_executed_gtid_set_interrupted.test:10
CREATE TABLE t1 (c1 INT NOT NULL PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/binlog_gtid/t/binlog_wait_for_executed_gtid_set_invalid_input.test:19
SET @save_sql_mode=@@SESSION.SQL_MODE;
--#
-- source: suite/binlog_gtid/t/binlog_wait_for_executed_gtid_set_invalid_input.test:20
SET @@SESSION.SQL_MODE="STRICT_ALL_TABLES";
--#
-- source: suite/binlog_gtid/t/binlog_wait_for_executed_gtid_set_invalid_input.test:27
SET @@SESSION.SQL_MODE="";
--#
-- source: suite/binlog_gtid/t/binlog_wait_for_executed_gtid_set_invalid_input.test:31
SET @@SESSION.SQL_MODE=@save_sql_mode;
--#
-- source: suite/binlog_gtid/t/binlog_wait_for_executed_gtid_set_unsafe_statement.test:7
call mtr.add_suppression("Unsafe statement written to the binary log using*");
--#
-- source: suite/binlog_gtid/t/binlog_wait_for_executed_gtid_set_unsafe_statement.test:21
DROP TABLE wait_for_executed_gtid_set;
--#
-- source: suite/binlog_gtid/t/binlog_xa_empty_rollback.test:106
XA START 'trx';
--#
-- source: suite/binlog_gtid/t/binlog_xa_empty_rollback.test:107
XA END 'trx';
--#
-- source: suite/binlog_gtid/t/binlog_xa_empty_rollback.test:111
XA ROLLBACK 'trx';
--#
-- source: suite/binlog_gtid/t/binlog_xa_empty_rollback.test:138
SET @@SESSION.GTID_NEXT= 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:1';
--#
-- source: suite/binlog_gtid/t/binlog_xa_empty_rollback.test:174
SET @@SESSION.GTID_NEXT= 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:2';
--#
-- source: suite/binlog_gtid/t/binlog_xa_empty_rollback.test:183
XA COMMIT 'trx' ONE PHASE;
--#
-- source: suite/binlog_gtid/t/binlog_xa_empty_rollback.test:190
SET @@SESSION.GTID_NEXT= 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:3';
--#
-- source: suite/binlog_gtid/t/binlog_xa_empty_rollback.test:242
SET @@SESSION.GTID_NEXT= 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:4';
--#
-- source: suite/binlog_gtid/t/binlog_xa_empty_rollback.test:286
XA PREPARE 'trx';
--#
-- source: suite/binlog_gtid/t/binlog_xa_empty_rollback.test:287
XA COMMIT 'trx';
--#
-- source: suite/binlog_gtid/t/binlog_xa_empty_rollback.test:294
SET @@SESSION.GTID_NEXT= 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:5';
--#
-- source: suite/binlog_gtid/t/binlog_xa_modify_gtid_executed_explicitly.test:31
INSERT INTO mysql.gtid_executed VALUES("aaaaaaaa-aaaa-aaaa-aaaa-bug#21452916", '', 1, 1);
--#
-- source: suite/binlog_gtid/t/binlog_xa_modify_gtid_executed_explicitly.test:53
UPDATE mysql.gtid_executed SET source_uuid = "aaaaaaaa-aaaa-aaaa-aaaa-bug#21452916" WHERE source_uuid = '$master_uuid';
--#
-- source: suite/binlog_gtid/t/binlog_xa_modify_gtid_executed_explicitly.test:73
DELETE FROM mysql.gtid_executed WHERE source_uuid = '$master_uuid';
--#
-- source: suite/binlog_gtid/t/binlog_xa_select_gtid_executed_explicitly_crash.test:76
XA ROLLBACK '1';
--#
-- source: suite/binlog_gtid/t/binlog_xa_trx_gtid_response_packet.test:24
SET SESSION session_track_gtids='all_gtids';
--#
-- source: suite/binlog_gtid/t/binlog_xa_trx_gtid_response_packet.test:26
XA START '1-trx';
--#
-- source: suite/binlog_gtid/t/binlog_xa_trx_gtid_response_packet.test:28
XA END '1-trx';
--#
-- source: suite/binlog_gtid/t/binlog_xa_trx_gtid_response_packet.test:29
XA PREPARE '1-trx';
--#
-- source: suite/binlog_gtid/t/binlog_xa_trx_gtid_response_packet.test:30
XA COMMIT '1-trx';
--#
-- source: suite/binlog_gtid/t/binlog_xa_trx_gtid_response_packet.test:34
SET SESSION session_track_gtids='own_gtid';
--#
-- source: suite/binlog_gtid/t/binlog_xa_trx_gtid_response_packet.test:36
XA START '2-trx';
--#
-- source: suite/binlog_gtid/t/binlog_xa_trx_gtid_response_packet.test:38
XA END '2-trx';
--#
-- source: suite/binlog_gtid/t/binlog_xa_trx_gtid_response_packet.test:39
XA PREPARE '2-trx';
--#
-- source: suite/binlog_gtid/t/binlog_xa_trx_gtid_response_packet.test:40
XA COMMIT '2-trx';
--#
-- source: suite/binlog_gtid/t/cstreams_reader_basic.test:42
INSERT INTO t1 VALUES (11);
--#
-- source: suite/binlog_nogtid/t/binlog_anonymous_ownership.test:65
CREATE TABLE statements (
  id INT PRIMARY KEY AUTO_INCREMENT,
  comment VARCHAR(100) NOT NULL,
  connection INT,
  statement VARCHAR(1000),
  gtid_next VARCHAR(100) NOT NULL,
  gtid_owned VARCHAR(100) NOT NULL,
  anonymous_count INT NOT NULL,
  sync_point VARCHAR(100) NOT NULL,
  error VARCHAR(100) NOT NULL
) ENGINE = InnoDB;
--#
-- source: suite/binlog_nogtid/t/binlog_anonymous_ownership.test:77
INSERT INTO statements
(comment, connection, statement, gtid_next, gtid_owned, anonymous_count,
 sync_point, error)
VALUES


('Nothing should be owned by default.',
 1, '',                              'AUTOMATIC', '',          0,  '',  ''),

('Set gtid_next (automatic->anonymous) acquires ownership.',
 1, 'SET GTID_NEXT="ANONYMOUS"',     'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),

('Implicit commit releases ownership.',
 1, 'CREATE TABLE t1 (a INT)',       'ANONYMOUS', '',          0,  '',  ''),

('Implicitly committing statement re-acquires ownership.',
 1, 'CREATE TABLE t2 (a INT)',       '',          '',          1,  '->before_execute_sql_command',  ''),

('Implicitly committing statement releases ownership at the end.',
 1, '#CREATE TABLE t2 (a INT)',      'ANONYMOUS', '',          0,  'before_execute_sql_command->',  ''),

('Set gtid_next (anonymous->anonymous) acquires ownership.',
 1, 'SET GTID_NEXT="ANONYMOUS"',     'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),

('Nothing special happens with ownership while inside a transaction.',
 1, 'BEGIN',                         'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),
('',
 1, 'INSERT INTO t1 VALUES (1)',     'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),

('Commit releases ownership.',
 1, 'COMMIT',                        'ANONYMOUS', '',          0,  '',  ''),

('Begin acquires ownership.',
 1, 'BEGIN',                         'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),

('Commit releases ownership even if nothing executed.',
 1, 'COMMIT',                        'ANONYMOUS', '',          0,  '',  ''),

('Rollback releases ownership.',
 1, 'BEGIN',                         'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),

('',
 1, 'ROLLBACK',                      'ANONYMOUS', '',          0,  '',  ''),

('Implicit commit in transaction releases ownership.',
 1, 'BEGIN',                         'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),

('',
 1, 'INSERT INTO t1 VALUES (1)',     'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),

('',
 1, 'DROP TABLE t2',                 'ANONYMOUS', '',          0,  '->after_implicit_pre_commit', ''),

('',
 1, '#DROP TABLE t2',                'ANONYMOUS', '',          0,  'after_implicit_pre_commit->', ''),

('Autocommit transaction acquires ownership.',
 1, 'INSERT INTO t1 VALUES (1)',     '',          '',          1,  '->before_execute_sql_command', ''),

('Autocommit transaction releases ownership at end.',
 1, '#INSERT INTO t1 VALUES (1)',    'ANONYMOUS', '',          0,  'before_execute_sql_command->', ''),

('SET does not acquire ownership.',
 1, 'SET AUTOCOMMIT = 0',            'ANONYMOUS', '',          0,  '',  ''),

('Non-autocommitted DML acquires ownership.',
 1, 'INSERT INTO t1 VALUES (1)',     'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),
('',
 1, 'INSERT INTO t1 VALUES (1)',     'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),
('',
 1, 'ROLLBACK',                      'ANONYMOUS', '',          0,  '',  ''),

('Client disconnect releases ownership.',
 1, 'BEGIN',                         'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),
('',
 1, 'reconnect',                     'AUTOMATIC', '',          0,  '',  ''),

('Ongoing_anonymous_transaction_count > 1 when there are concurrent transactions.',
 1, 'SET GTID_NEXT="ANONYMOUS"',     'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),
('',
 2, '',                              'AUTOMATIC', '',          1,  '',  ''),
('',
 2, 'SET GTID_NEXT="ANONYMOUS"',     'ANONYMOUS', 'ANONYMOUS', 2,  '',  ''),
('',
 3, '',                              'AUTOMATIC', '',          2,  '',  ''),
('',
 3, 'SET GTID_NEXT="ANONYMOUS"',     'ANONYMOUS', 'ANONYMOUS', 3,  '',  ''),
('',
 2, 'reconnect',                     'AUTOMATIC', '',          2,  '',  ''),
('',
 1, 'COMMIT',                        'ANONYMOUS', '',          1,  '',  ''),
('',
 3, 'ROLLBACK',                      'ANONYMOUS', '',          0,  '',  ''),

('Set gtid_next (anonymous->automatic) works.',
 1, 'SET GTID_NEXT="AUTOMATIC"',     'AUTOMATIC', '',          0,  '',  ''),

('Set gtid_next (automatic->automatic) works.',
 1, 'SET GTID_NEXT="AUTOMATIC"',     'AUTOMATIC', '',          0,  '',  ''),

('Can set gtid_mode!=on when Ongoing_anonymous_transaction_count > 0.',
 2, 'SET GTID_NEXT="ANONYMOUS"',     'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),
('',
 1, 'SET GLOBAL GTID_MODE="OFF_PERMISSIVE"','AUTOMATIC', '',   1,  '',  ''),
('',
 1, 'SET GLOBAL GTID_MODE="ON_PERMISSIVE"', 'AUTOMATIC', '',   1,  '',  ''),
('',
 1, 'SET GLOBAL GTID_MODE="ON_PERMISSIVE"', 'AUTOMATIC', '',   1,  '',  ''),
('',
 1, 'SET GLOBAL GTID_MODE="OFF_PERMISSIVE"','AUTOMATIC', '',   1,  '',  ''),
('',
 1, 'SET GLOBAL GTID_MODE="OFF_PERMISSIVE"','AUTOMATIC', '',   1,  '',  ''),
('',
 1, 'SET GLOBAL GTID_MODE="OFF"',    'AUTOMATIC', '',          1,  '',  ''),
('',
 1, 'SET GLOBAL GTID_MODE="OFF"',    'AUTOMATIC', '',          1,  '',  ''),
('',
 2, 'ROLLBACK',                      'ANONYMOUS', '',          0,  '',  '');
--#
-- source: suite/binlog_nogtid/t/binlog_anonymous_ownership.test:317
SELECT @@GLOBAL.GTID_MODE;
--#
-- source: suite/binlog_nogtid/t/binlog_anonymous_ownership.test:327
DROP TABLE statements;
--#
-- source: suite/binlog_nogtid/t/binlog_bug23533.test:12
CREATE TABLE t1 (a INT NOT NULL AUTO_INCREMENT, b TEXT, PRIMARY KEY(a)) ENGINE=InnoDB;
--#
-- source: suite/binlog_nogtid/t/binlog_bug23533.test:40
SHOW TABLES LIKE 't%';
--#
-- source: suite/binlog_nogtid/t/binlog_enforce_gtid_consistency_multiple_warnings.test:17
call mtr.add_suppression("Statement violates GTID consistency:");
--#
-- source: suite/binlog_nogtid/t/binlog_enforce_gtid_consistency_multiple_warnings.test:23
CREATE TABLE t2 (c1 INT) Engine=MyISAM;
--#
-- source: suite/binlog_nogtid/t/binlog_enforce_gtid_consistency_multiple_warnings.test:28
CREATE TEMPORARY TABLE temp1 (a INT);
--#
-- source: suite/binlog_nogtid/t/binlog_enforce_gtid_consistency_multiple_warnings.test:45
UPDATE t1, t2 SET t1.c1=2, t2.c1=1000;
--#
-- source: suite/binlog_nogtid/t/binlog_enforce_gtid_consistency_option.test:42
CALL mtr.add_suppression("option 'enforce-gtid-consistency': value '.*' was");
--#
-- source: suite/binlog_nogtid/t/binlog_enforce_gtid_consistency_option.test:46
SELECT @@GLOBAL.ENFORCE_GTID_CONSISTENCY;
--#
-- source: suite/binlog_nogtid/t/binlog_gtid_next_single_stmt_trx_rollback.test:19
call mtr.add_suppression("Did not write failed 'GRANT ALL ON *.* TO user2' into binary log while granting/revoking privileges in databases.");
--#
-- source: suite/binlog_nogtid/t/binlog_gtid_next_single_stmt_trx_rollback.test:20
call mtr.add_suppression("Did not write failed 'REVOKE ALL PRIVILEGES ON *.* FROM user2' into binary log while granting/revoking privileges in databases.");
--#
-- source: suite/binlog_nogtid/t/binlog_gtid_reset_consistency_violation_on_fail.test:45
SET DEBUG_SYNC='restore_previous_state_after_statement_failed SIGNAL failure';
--#
-- source: suite/binlog_nogtid/t/binlog_gtid_reset_consistency_violation_on_fail.test:53
SET DEBUG_SYNC='now WAIT_FOR failure';
--#
-- source: suite/binlog_nogtid/t/binlog_gtid_reset_consistency_violation_on_fail.test:59
SET DEBUG_SYNC='persist_new_state_after_statement_succeeded SIGNAL success';
--#
-- source: suite/binlog_nogtid/t/binlog_gtid_reset_consistency_violation_on_fail.test:61
CREATE TEMPORARY TABLE t1 (c INT) ENGINE=InnoDB;
--#
-- source: suite/binlog_nogtid/t/binlog_gtid_reset_consistency_violation_on_fail.test:64
SET DEBUG_SYNC='now WAIT_FOR success';
--#
-- source: suite/binlog_nogtid/t/binlog_gtid_simple_recovery.test:59
CREATE TABLE t1 (
  c1 INT NOT NULL PRIMARY KEY
);
--#
-- source: suite/binlog_nogtid/t/binlog_gtid_state_update_deadlock.test:46
SET @@SESSION.DEBUG_SYNC = 'update_gtid_state_before_global_tsid_lock SIGNAL before_global_tsid_lock WAIT_FOR have_gtid_mode_lock';
--#
-- source: suite/binlog_nogtid/t/binlog_gtid_state_update_deadlock.test:49
SET @@SESSION.DEBUG_SYNC = 'update_gtid_state_after_global_tsid_lock SIGNAL have_global_tsid_lock';
--#
-- source: suite/binlog_nogtid/t/binlog_gtid_state_update_deadlock.test:50
SET @@SESSION.GTID_NEXT= 'ANONYMOUS';
--#
-- source: suite/binlog_nogtid/t/binlog_gtid_state_update_deadlock.test:55
SET @@SESSION.DEBUG_SYNC = 'now WAIT_FOR before_global_tsid_lock';
--#
-- source: suite/binlog_nogtid/t/binlog_gtid_state_update_deadlock.test:60
SET @@SESSION.DEBUG_SYNC= 'after_log_file_name_initialized SIGNAL have_gtid_mode_lock WAIT_FOR have_global_tsid_lock';
--#
-- source: suite/binlog_nogtid/t/binlog_mts_logical_clock.test:24
CALL mtr.add_suppression("Some non-transactional changed tables couldn't be rolled back");
--#
-- source: suite/binlog_nogtid/t/binlog_mts_logical_clock.test:29
CREATE PROCEDURE p1 ()
BEGIN
  START TRANSACTION;
  INSERT INTO t1 SET a=1;
  INSERT INTO tm SET a=2;
  COMMIT;
  START TRANSACTION;
  INSERT INTO t1 SET a=1;
  INSERT INTO tm SET a=2;
  ROLLBACK;
END;
--#
-- source: suite/binlog_nogtid/t/binlog_mts_logical_clock.test:41
CREATE PROCEDURE p2 ()
BEGIN
  START TRANSACTION;
  INSERT INTO t1 SET a=1;
  COMMIT;
  START TRANSACTION;
  INSERT INTO t1 SET a=2;
  COMMIT;
  START TRANSACTION;
  INSERT INTO t1 SET a=3;
  COMMIT;
END;
--#
-- source: suite/binlog_nogtid/t/binlog_mts_logical_clock.test:62
INSERT INTO t1 SET a=1;
--#
-- source: suite/binlog_nogtid/t/binlog_mts_logical_clock.test:63
INSERT INTO tm SET a=2;
--#
-- source: suite/binlog_nogtid/t/binlog_mts_logical_clock.test:90
CALL p2();
--#
-- source: suite/binlog_nogtid/t/binlog_mts_logical_clock.test:97
DROP TABLE tm,t1;
--#
-- source: suite/binlog_nogtid/t/binlog_mysqlbinlog_row_trans.test:46
SAVEPOINT tx_0;
--#
-- source: suite/binlog_nogtid/t/binlog_mysqlbinlog_row_trans.test:47
ROLLBACK TO SAVEPOINT tx_0;
--#
-- source: suite/binlog_nogtid/t/binlog_mysqlbinlog_row_trans_myisam.test:63
INSERT INTO t1 VALUES (1,'varchar-1'), (2,'varchar-2'), (3,'varchar-3');
--#
-- source: suite/binlog_nogtid/t/binlog_mysqlbinlog_row_trans_myisam.test:64
UPDATE t1 SET c1 = c1 + 10;
--#
-- source: suite/binlog_nogtid/t/binlog_mysqlbinlog_row_trans_myisam.test:65
DELETE FROM t1 WHERE c1 = 12;
--#
-- source: suite/binlog_nogtid/t/binlog_mysqlbinlog_row_trans_myisam.test:108
INSERT INTO t2 VALUES (1,'varchar-1'), (2,'varchar-2'), (3,'varchar-3');
--#
-- source: suite/binlog_nogtid/t/binlog_mysqlbinlog_row_trans_myisam.test:109
UPDATE t2 SET c1 = c1 + 10;
--#
-- source: suite/binlog_nogtid/t/binlog_mysqlbinlog_row_trans_myisam.test:110
DELETE FROM t2 WHERE c1 = 12;
--#
-- source: suite/binlog_nogtid/t/binlog_nogtid_create_drop_temporary_table.test:25
CREATE TEMPORARY TABLE tmp1 (a INT) ENGINE=InnoDB;
--#
-- source: suite/binlog_nogtid/t/binlog_nogtid_create_drop_temporary_table.test:27
CREATE TEMPORARY TABLE tmp2 (a INT) ENGINE=MyISAM;
--#
-- source: suite/binlog_nogtid/t/binlog_persist_only_variables.test:40
CREATE TABLE rplvars (id INT PRIMARY KEY AUTO_INCREMENT, varname VARCHAR(64), varvalue VARCHAR(256));
--#
-- source: suite/binlog_nogtid/t/binlog_persist_only_variables.test:43
INSERT INTO rplvars (varname, varvalue)
 SELECT * FROM performance_schema.global_variables
 WHERE (VARIABLE_NAME LIKE '%binlog%' OR
        VARIABLE_NAME LIKE '%gtid%' OR
        VARIABLE_NAME LIKE '%log_bin%' OR
        VARIABLE_NAME LIKE '%master%' OR
        VARIABLE_NAME LIKE '%relay%' OR
        VARIABLE_NAME LIKE '%replica%' OR
        VARIABLE_NAME LIKE '%rpl%' OR
        VARIABLE_NAME LIKE '%semi_sync%' OR
        VARIABLE_NAME LIKE '%slave%' OR
        VARIABLE_NAME LIKE '%source%') AND
       (VARIABLE_NAME NOT IN ('innodb_api_enable_binlog',
        'innodb_master_thread_disabled_debug', 'innodb_replication_delay'))
       ORDER BY VARIABLE_NAME;
--#
-- source: suite/binlog_nogtid/t/binlog_persist_only_variables.test:61
CREATE TABLE non_persisted (name VARCHAR(100) PRIMARY KEY);
--#
-- source: suite/binlog_nogtid/t/binlog_persist_only_variables.test:62
INSERT INTO non_persisted VALUES
  ('gtid_executed'), ('gtid_owned'), ('gtid_purged'), ('log_bin'),
  ('log_bin_basename'), ('log_bin_index'), ('relay_log'), ('relay_log_basename'),
  ('relay_log_index'), ('replica_load_tmpdir'),
  ('slave_load_tmpdir');
--#
-- source: suite/binlog_nogtid/t/binlog_persist_only_variables.test:68
CREATE TABLE aliases (
  name VARCHAR(100) PRIMARY KEY
);
--#
-- source: suite/binlog_nogtid/t/binlog_persist_only_variables.test:71
INSERT INTO aliases(name) VALUES
  ('init_slave'), ('rpl_stop_slave_timeout'), ('log_slow_slave_statements'),
  ('slave_max_allowed_packet'), ('slave_compressed_protocol'),
  ('slave_exec_mode'), ('slave_type_conversions'),
  ('slave_sql_verify_checksum'),
  ('slave_preserve_commit_order'), ('master_verify_checksum'),
  ('log_slave_updates'), ('slave_allow_batching'), ('slave_load_tmpdir'),
  ('slave_net_timeout'), ('sql_slave_skip_counter'), ('slave_skip_errors'),
  ('slave_checkpoint_period'), ('slave_checkpoint_group'),
  ('sync_master_info'), ('slave_transaction_retries'),
  ('slave_parallel_workers'), ('slave_pending_jobs_size_max'),
  ('pseudo_slave_mode'), ('skip_slave_start');
--#
-- source: suite/binlog_nogtid/t/binlog_persist_only_variables.test:182
SET @varvalue=NULL;
--#
-- source: suite/binlog_nogtid/t/binlog_persist_only_variables.test:186
DROP TABLE rplvars;
--#
-- source: suite/binlog_nogtid/t/binlog_persist_only_variables.test:187
DROP TABLE aliases;
--#
-- source: suite/binlog_nogtid/t/binlog_persist_only_variables.test:188
DROP TABLE non_persisted;
--#
-- source: suite/binlog_nogtid/t/binlog_replication_applier_priv_checks.test:57
CREATE USER 'u1'@'localhost' IDENTIFIED BY 'pass';
--#
-- source: suite/binlog_nogtid/t/binlog_replication_applier_priv_checks.test:58
GRANT CREATE, SELECT ON *.* TO 'u1'@'localhost';
--#
-- source: suite/binlog_nogtid/t/binlog_replication_applier_priv_checks.test:60
CREATE DATABASE rpl_priv;
--#
-- source: suite/binlog_nogtid/t/binlog_replication_applier_priv_checks.test:61
USE rpl_priv;
--#
-- source: suite/binlog_nogtid/t/binlog_replication_applier_priv_checks.test:64
CALL mtr.add_suppression("INSERT command denied to user 'u1'@'localhost' for table 't1'");
--#
-- source: suite/binlog_nogtid/t/binlog_replication_applier_priv_checks.test:78
BINLOG '
jbMGXQ8BAAAAeAAAAHwAAAAAAAQAOC4wLjE4LXRyLWRlYnVnAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAACNswZdEwANAAgAAAAABAAEAAAAYAAEGggAAAAICAgCAAAACgoKKioAEjQA
CgGQNwbk';
--#
-- source: suite/binlog_nogtid/t/binlog_replication_applier_priv_checks.test:104
BINLOG '
g2YSXRMBAAAANAAAAG0BAAAAAJoAAAAAAAEACHJwbF9wcml2AAJ0MQABAwABAQEAdXCMmg==
g2YSXR4BAAAAMgAAAJ8BAAAAAJoAAAAAAAEAAgAB/wAKAAAAAAsAAAAADAAAAGmCVP4=
';
--#
-- source: suite/binlog_nogtid/t/binlog_replication_applier_priv_checks.test:111
GRANT INSERT ON *.* TO 'u1'@'localhost';
--#
-- source: suite/binlog_nogtid/t/binlog_replication_applier_priv_checks.test:142
REVOKE INSERT, REPLICATION_APPLIER ON *.* FROM 'u1'@'localhost';
--#
-- source: suite/binlog_nogtid/t/binlog_replication_applier_priv_checks.test:143
GRANT BINLOG_ADMIN ON *.* TO 'u1'@'localhost';
--#
-- source: suite/binlog_nogtid/t/binlog_replication_applier_priv_checks.test:173
REVOKE BINLOG_ADMIN ON *.* FROM 'u1'@'localhost';
--#
-- source: suite/binlog_nogtid/t/binlog_replication_applier_priv_checks.test:174
GRANT SUPER ON *.* TO 'u1'@'localhost';
--#
-- source: suite/binlog_nogtid/t/binlog_replication_applier_priv_checks.test:203
DROP DATABASE rpl_priv;
--#
-- source: suite/binlog_nogtid/t/binlog_row_binlog.test:7
SELECT @@session.binlog_row_image INTO @saved_binlog_row_image;
--#
-- source: suite/binlog_nogtid/t/binlog_row_binlog.test:8
SET binlog_row_image= MINIMAL;
--#
-- source: suite/binlog_nogtid/t/binlog_row_binlog.test:9
SHOW VARIABLES LIKE 'binlog_row_image';
--#
-- source: suite/binlog_nogtid/t/binlog_row_binlog.test:11
CREATE TABLE t1(a INT PRIMARY KEY, data VARCHAR(100)) ENGINE=Innodb;
--#
-- source: suite/binlog_nogtid/t/binlog_row_binlog.test:12
INSERT INTO t1 VALUES (1,'a'), (2,'b'), (3, 'c');
--#
-- source: suite/binlog_nogtid/t/binlog_row_binlog.test:18
SET binlog_row_image= @saved_binlog_row_image;
--#
-- source: suite/binlog_nogtid/t/binlog_row_binlog_myisam.test:33
CREATE DATABASE bug39182 DEFAULT CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci;
--#
-- source: suite/binlog_nogtid/t/binlog_row_binlog_myisam.test:34
USE bug39182;
--#
-- source: suite/binlog_nogtid/t/binlog_row_binlog_myisam.test:35
CREATE TABLE t1 (a VARCHAR(255) COLLATE utf8mb3_unicode_ci)
  DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
--#
-- source: suite/binlog_nogtid/t/binlog_row_binlog_myisam.test:40
CREATE PROCEDURE p1()
BEGIN
  DECLARE s1 VARCHAR(255);
  SET s1= "test";
  CREATE TEMPORARY TABLE tmp1
    SELECT * FROM t1 WHERE a LIKE CONCAT("%", s1, "%");
  SELECT
    COLLATION(NAME_CONST('s1', _utf8mb3'test')) c1,
    COLLATION(NAME_CONST('s1', _utf8mb3'test' COLLATE utf8mb3_unicode_ci)) c2,
    COLLATION(s1) c3,
    COERCIBILITY(NAME_CONST('s1', _utf8mb3'test')) d1,
    COERCIBILITY(NAME_CONST('s1', _utf8mb3'test' COLLATE utf8mb3_unicode_ci)) d2,
    COERCIBILITY(s1) d3;
  DROP TEMPORARY TABLE tmp1;
END//

DELIMITER ;//

CALL p1();
source include/rpl/deprecated/show_binlog_events.inc;

DROP PROCEDURE p1;
DROP TABLE t1;
DROP DATABASE bug39182;
USE test;





DELIMITER;
--#
-- source: suite/binlog_nogtid/t/binlog_row_create_select_crash.test:28
SET SESSION autocommit= 0;
--#
-- source: suite/binlog_nogtid/t/binlog_row_create_select_crash.test:29
CREATE TABLE t1 AS SELECT 1 AS col1;
--#
-- source: suite/binlog_nogtid/t/binlog_row_create_select_crash.test:37
SET SESSION DEBUG= '+d,mysql_lock_tables_kill_query';
--#
-- source: suite/binlog_nogtid/t/binlog_row_create_select_crash.test:39
CREATE TABLE t2 AS SELECT 1 AS col1;
--#
-- source: suite/binlog_nogtid/t/binlog_row_create_select_crash.test:40
SET SESSION DEBUG= '-d,mysql_lock_tables_kill_query';
--#
-- source: suite/binlog_nogtid/t/binlog_row_create_select_crash.test:45
SET SESSION autocommit= 1;
--#
-- source: suite/binlog_nogtid/t/binlog_row_ctype_cp932_myisam.test:10
create table t2 (a char(1));
--#
-- source: suite/binlog_nogtid/t/binlog_row_ctype_cp932_myisam.test:11
insert into t2 values ('0'),('1'),('2'),('3'),('4'),('5'),('6'),('7');
--#
-- source: suite/binlog_nogtid/t/binlog_row_ctype_cp932_myisam.test:12
insert into t2 values ('8'),('9'),('A'),('B'),('C'),('D'),('E'),('F');
--#
-- source: suite/binlog_nogtid/t/binlog_row_ctype_cp932_myisam.test:13
create table t1 (
  a varchar(2) character set cp932
) engine=myisam;
--#
-- source: suite/binlog_nogtid/t/binlog_row_ctype_cp932_myisam.test:17
insert into t1
select unhex(concat(t24.a, t23.a, t22.a, t21.a)) as x
from t2 t21, t2 t22, t2 t23, t2 t24 order by x;
--#
-- source: suite/binlog_nogtid/t/binlog_row_ctype_cp932_myisam.test:21
delete from t1 where a='';
--#
-- source: suite/binlog_nogtid/t/binlog_row_ctype_cp932_myisam.test:22
alter table t1 add key(a);
--#
-- source: suite/binlog_nogtid/t/binlog_set_gtid_mode_ongoing_transaction_errors.test:48
CALL mtr.add_suppression("Statement violates GTID consistency:");
--#
-- source: suite/binlog_nogtid/t/binlog_set_gtid_mode_ongoing_transaction_errors.test:50
CREATE TABLE innodb (a INT) ENGINE = InnoDB;
--#
-- source: suite/binlog_nogtid/t/binlog_set_gtid_mode_ongoing_transaction_errors.test:51
CREATE TABLE myisam (a INT) ENGINE = MyISAM;
--#
-- source: suite/binlog_nogtid/t/binlog_set_gtid_mode_ongoing_transaction_errors.test:60
INSERT INTO innodb VALUES (1);
--#
-- source: suite/binlog_nogtid/t/binlog_set_gtid_mode_ongoing_transaction_errors.test:92
INSERT INTO myisam VALUES (1);
--#
-- source: suite/binlog_nogtid/t/binlog_set_gtid_mode_ongoing_transaction_errors.test:237
DROP TABLE innodb, myisam;
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:28
SET @old_binlog_format= @@global.binlog_format;
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:43
SET binlog_format = STATEMENT;
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:45
CREATE TABLE t_row (a VARCHAR(100)) ENGINE = InnoDB;
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:47
ALTER TABLE t_row ADD COLUMN b INT;
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:49
CREATE TRIGGER trig_row BEFORE INSERT ON t_row FOR EACH ROW INSERT INTO t_stmt VALUES (1);
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:51
CREATE INDEX i ON t_row(a);
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:54
CREATE TABLE t_row_new ENGINE = InnoDB SELECT * FROM t_row;
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:56
DROP TABLE t_row;
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:72
SET binlog_format = 'ROW';
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:73
CREATE TABLE t_stmt (a VARCHAR(100)) ENGINE = EXAMPLE;
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:76
ALTER TABLE t_stmt ADD COLUMN b INT;
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:78
CREATE TRIGGER trig_stmt BEFORE INSERT ON t_stmt FOR EACH ROW INSERT INTO t_stmt VALUES (1);
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:81
CREATE INDEX i ON t_stmt(a);
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:84
CREATE TABLE t_stmt_new ENGINE = EXAMPLE SELECT * FROM t_stmt;
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:86
DROP TABLE t_stmt;
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:97
SET @@session.binlog_format = @old_binlog_format;
--#
-- source: suite/binlog_nogtid/t/binlog_stm_binlog.test:19
insert into t1 values (1,2);
--#
-- source: suite/binlog_nogtid/t/binlog_stm_mix_innodb_myisam.test:8
CALL mtr.add_suppression("Statement may not be safe to log in statement format.");
--#
-- source: suite/binlog_nogtid/t/binlog_stm_mix_innodb_myisam.test:12
set @@session.binlog_format=statement;
--#
-- source: suite/binlog_nogtid/t/binlog_stm_mix_innodb_myisam.test:14
set @@session.binlog_format=@@global.binlog_format;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:120
CREATE TABLE t0 (a VARCHAR(510));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:121
CREATE TABLE t1 (a CHAR(100));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:122
CREATE TABLE t2 (a CHAR(100));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:123
CREATE TABLE t3 (a CHAR(100));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:124
CREATE TABLE ta0 (a CHAR(100));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:125
CREATE TABLE ta1 (a CHAR(100));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:126
CREATE TABLE ta2 (a CHAR(100));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:127
CREATE TABLE ta3 (a CHAR(100));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:128
CREATE TABLE autoinc_table (a INT PRIMARY KEY AUTO_INCREMENT);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:129
CREATE TABLE data_table (a CHAR(100));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:130
INSERT INTO data_table VALUES ('foo');
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:131
CREATE TABLE trigger_table_1 (a INT);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:132
CREATE TABLE trigger_table_2 (a INT);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:133
CREATE TABLE trigger_table_3 (a INT);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:134
CREATE TABLE double_autoinc_table (a INT PRIMARY KEY AUTO_INCREMENT);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:137
CREATE TRIGGER double_autoinc_trig
BEFORE INSERT ON double_autoinc_table FOR EACH ROW
BEGIN
  INSERT INTO autoinc_table VALUES (NULL);
END;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:143
CREATE FUNCTION multi_unsafe_func() RETURNS INT
BEGIN
  INSERT INTO t0 VALUES(CONCAT(@@hostname, @@hostname));
  INSERT INTO t0 VALUES(0);
  INSERT INTO t0 VALUES(CONCAT(UUID(), @@hostname));
  RETURN 1;
END;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:363
DROP TABLE t0, t1, t2, t3, ta0, ta1, ta2, ta3,
  autoinc_table, double_autoinc_table,
  data_table,
  trigger_table_1, trigger_table_2, trigger_table_3;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:367
DROP FUNCTION myfunc_int;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:368
DROP FUNCTION multi_unsafe_func;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:376
INSERT INTO t1 VALUES (@@session.auto_increment_increment);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:377
INSERT INTO t1 VALUES (@@session.auto_increment_offset);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:378
INSERT INTO t1 VALUES (@@session.character_set_client);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:379
INSERT INTO t1 VALUES (@@session.character_set_connection);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:380
INSERT INTO t1 VALUES (@@session.character_set_database);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:381
INSERT INTO t1 VALUES (@@session.character_set_server);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:382
INSERT INTO t1 VALUES (@@session.collation_connection);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:383
INSERT INTO t1 VALUES (@@session.collation_database);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:384
INSERT INTO t1 VALUES (@@session.collation_server);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:385
INSERT INTO t1 VALUES (@@session.foreign_key_checks);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:386
INSERT INTO t1 VALUES (@@session.identity);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:387
INSERT INTO t1 VALUES (@@session.last_insert_id);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:388
INSERT INTO t1 VALUES (@@session.lc_time_names);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:389
INSERT INTO t1 VALUES (@@session.pseudo_thread_id);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:390
INSERT INTO t1 VALUES (@@session.sql_auto_is_null);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:391
INSERT INTO t1 VALUES (@@session.timestamp);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:392
INSERT INTO t1 VALUES (@@session.time_zone);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:393
INSERT INTO t1 VALUES (@@session.unique_checks);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:395
SET @my_var= 4711;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:396
INSERT INTO t1 VALUES (@my_var);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:399
SET insert_id= 12;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:400
INSERT INTO autoinc_table VALUES (NULL);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:404
INSERT INTO t1 VALUES (@@session.sql_mode);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:405
INSERT INTO t1 VALUES (@@session.insert_id);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:408
DROP TABLE t1, autoinc_table;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:415
CREATE TABLE t1(a INT, b INT, KEY(a), PRIMARY KEY(b));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:416
INSERT INTO t1 SELECT * FROM t1 LIMIT 1;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:417
REPLACE INTO t1 SELECT * FROM t1 LIMIT 1;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:418
UPDATE t1 SET a=1 LIMIT 1;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:421
CREATE PROCEDURE p1()
BEGIN
  INSERT INTO t1 SELECT * FROM t1 LIMIT 1;
  REPLACE INTO t1 SELECT * FROM t1 LIMIT 1;
  UPDATE t1 SET a=1 LIMIT 1;
  DELETE FROM t1 LIMIT 1;
END|
delimiter ;|
CALL p1();
DROP PROCEDURE p1;
DROP TABLE t1;





--disable_warnings
DROP TABLE IF EXISTS t1;
--enable_warnings

CREATE TABLE t1 (a VARCHAR(100), b VARCHAR(100));
INSERT INTO t1 VALUES ('a','b');
UPDATE t1 SET b = '%s%s%s%s%s%s%s%s%s%s%s%s%s%s' WHERE a = 'a' LIMIT 1;
DROP TABLE t1;





--disable_warnings
DROP TABLE IF EXISTS t1, t2;
--enable_warnings
CREATE TABLE t1(i INT PRIMARY KEY);
CREATE TABLE t2(i INT PRIMARY KEY);
CREATE TABLE t3(i INT, ch CHAR(50));

--echo "Should issue message Statement may not be safe to log in statement format."
INSERT INTO t1 SELECT * FROM t2 LIMIT 1;

DELIMITER;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:461
CREATE FUNCTION func6()
RETURNS INT
BEGIN
  INSERT INTO t1 VALUES (10);
  INSERT INTO t1 VALUES (11);
  INSERT INTO t1 VALUES (12);
  RETURN 0;
END|
DELIMITER ;|
--echo "Should issue message Statement may not be safe to log in statement format only once"
INSERT INTO t3 VALUES(func6(), UUID());

--echo "Check whether SET @@SQL_LOG_BIN = 0/1 doesn't work in substatements"
DELIMITER;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:475
CREATE FUNCTION fun_check_log_bin() RETURNS INT
BEGIN
  SET @@SQL_LOG_BIN = 0;
  INSERT INTO t1 VALUES(@@global.sync_binlog);
  RETURN 100;
END|
DELIMITER ;|
--echo "One unsafe warning should be issued in the following statement"
--error ER_STORED_FUNCTION_PREVENTS_SWITCH_SQL_LOG_BIN
SELECT fun_check_log_bin();
--echo "SQL_LOG_BIN should be ON still"
SHOW VARIABLES LIKE "SQL_LOG_BIN";

set @save_log_bin = @@SESSION.SQL_LOG_BIN;
set @@SESSION.SQL_LOG_BIN = 0;
--echo "Should NOT have any warning message issued in the following statements"
INSERT INTO t1 SELECT * FROM t2 LIMIT 1;
DROP TABLE t1,t2;

--echo "Should NOT have any warning message issued in the following func7() and trig"
CREATE TABLE t1 (a INT);
CREATE TABLE t2 (a TEXT);
CREATE TABLE trigger_table (a CHAR(7));
DELIMITER;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:499
CREATE FUNCTION func7()
RETURNS INT
BEGIN
  INSERT INTO t1 VALUES (@@global.sync_binlog);
  INSERT INTO t1 VALUES (@@session.insert_id);
  INSERT INTO t2 SELECT UUID();
  INSERT INTO t2 VALUES (@@session.sql_mode);
  INSERT INTO t2 VALUES (@@global.init_replica);
  RETURN 0;
END|
DELIMITER ;|
SHOW VARIABLES LIKE "SQL_LOG_BIN";
SELECT func7();

--echo --

DELIMITER;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:777
CREATE FUNCTION f() RETURNS INT
BEGIN
INSERT INTO t VALUES ();
RETURN 123;
END|
DELIMITER ;|


SELECT f();
DROP FUNCTION f;
DROP TABLE t;

SET GLOBAL log_output=@old_log_output;
TRUNCATE TABLE mysql.general_log;
--echo "End of tests"
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe_stmt_capable_engine.test:121
SET @old_debug= @@global.debug;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe_stmt_capable_engine.test:307
DROP TABLE t0, t1, t2, ta0, ta1, ta2,
  autoinc_table, double_autoinc_table,
  data_table,
  trigger_table_1, trigger_table_2, trigger_table_3;
--#
-- source: suite/binlog_nogtid/t/binlog_xa_gtid_consistency_violation.test:80
CREATE TEMPORARY TABLE temp_table_1 (a INT);
--#
-- source: suite/binlog_nogtid/t/binlog_xa_gtid_consistency_violation.test:84
XA PREPARE 'trx1';
--#
-- source: suite/binlog_nogtid/t/binlog_xa_gtid_consistency_violation.test:85
SET @@SESSION.GTID_NEXT = 'ANONYMOUS';
--#
-- source: suite/binlog_nogtid/t/binlog_xa_gtid_consistency_violation.test:92
XA COMMIT 'trx1' ONE PHASE;
--#
-- source: suite/binlog_nogtid/t/binlog_xa_gtid_consistency_violation.test:108
XA COMMIT 'trx1';
--#
-- source: suite/binlog_nogtid/t/binlog_xa_gtid_consistency_violation.test:111
XA ROLLBACK 'trx1';
--#
-- source: suite/binlog_nogtid/t/compression_non_trans.test:25
CREATE TABLE t1(c1 INT PRIMARY KEY, data TEXT(30000)) ENGINE = MYISAM;
--#
-- source: suite/binlog_nogtid/t/compression_non_trans.test:26
CREATE TABLE t2(c1 INT PRIMARY KEY, data TEXT(30000)) ENGINE = InnoDB;
--#
-- source: suite/binlog_nogtid/t/compression_non_trans.test:39
INSERT INTO t1 VALUES (2, REPEAT ('c', 1000));
--#
-- source: suite/binlog_nogtid/t/compression_non_trans.test:53
UPDATE t1, t2 SET t1.c1 = 2, t2.c1=2;
--#
-- source: suite/binlog_nogtid/t/compression_non_trans.test:75
UPDATE t2 SET c1=2;
--#
-- source: suite/binlog_nogtid/t/compression_non_trans.test:76
UPDATE t1 SET c1=2;
--#
-- source: suite/classic_hashing/t/fips.test:18
SELECT MD5('hello');
--#
-- source: suite/classic_hashing/t/fips.test:19
SELECT SHA1('hello');
--#
-- source: suite/classic_hashing/t/fips.test:20
SELECT SHA('hello');
--#
-- source: suite/classic_hashing/t/func_md5.test:6
select md5('a'), hex(md5('a'));
--#
-- source: suite/classic_hashing/t/func_md5.test:7
create table t1 as select md5('a') as c1;
--#
-- source: suite/classic_hashing/t/func_md5.test:11
select md5('hello');
--#
-- source: suite/classic_hashing/t/func_md5.test:12
explain select md5('hello');
--#
-- source: suite/classic_hashing/t/func_md5.test:13
select length(unhex(md5("abrakadabra")));
--#
-- source: suite/classic_hashing/t/func_md5.test:19
create table t1 (f1 varchar(4), f2 varchar(64), unique key k1 (f1,f2));
--#
-- source: suite/classic_hashing/t/func_md5.test:20
insert into t1 values ( 'test',md5('test')), ('test', sha('test'));
--#
-- source: suite/classic_hashing/t/func_md5.test:21
select * from t1 where f1='test' and (f2= md5("test") or f2= md5("TEST"));
--#
-- source: suite/classic_hashing/t/func_md5.test:22
select * from t1 where f1='test' and (f2= md5("TEST") or f2= md5("test"));
--#
-- source: suite/classic_hashing/t/func_md5.test:23
select * from t1 where f1='test' and (f2= sha("test") or f2= sha("TEST"));
--#
-- source: suite/classic_hashing/t/func_md5.test:24
select * from t1 where f1='test' and (f2= sha("TEST") or f2= sha("test"));
--#
-- source: suite/classic_hashing/t/func_md5.test:29
create table t1 (a varchar(1024), b varbinary(32) generated always as (md5(a)) virtual) charset latin1;
--#
-- source: suite/classic_hashing/t/func_sha1.test:10
SELECT SHA1( x'a8' ) = '99f2aa95e36f95c2acb0eaf23998f030638f3f15' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:11
SELECT SHA1( x'3000' ) = 'f944dcd635f9801f7ac90a407fbc479964dec024' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:12
SELECT SHA1( x'42749e' ) = 'a444319e9b6cc1e8464c511ec0969c37d6bb2619' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:13
SELECT SHA1( x'9fc3fe08' ) = '16a0ff84fcc156fd5d3ca3a744f20a232d172253' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:14
SELECT SHA1( x'b5c1c6f1af' ) = 'fec9deebfcdedaf66dda525e1be43597a73a1f93' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:15
SELECT SHA1( x'e47571e5022e' ) = '8ce051181f0ed5e9d0c498f6bc4caf448d20deb5' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:16
SELECT SHA1( x'3e1b28839fb758' ) = '67da53837d89e03bf652ef09c369a3415937cfd3' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:17
SELECT SHA1( x'a81350cbb224cb90' ) = '305e4ff9888ad855a78573cddf4c5640cce7e946' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:18
SELECT SHA1( x'c243d167923dec3ce1' ) = '5902b77b3265f023f9bbc396ba1a93fa3509bde7' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:19
SELECT SHA1( x'50ac18c59d6a37a29bf4' ) = 'fcade5f5d156bf6f9af97bdfa9c19bccfb4ff6ab' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:20
SELECT SHA1( x'98e2b611ad3b1cccf634f6' ) = '1d20fbe00533c10e3cbd6b27088a5de0c632c4b5' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:21
SELECT SHA1( x'73fe9afb68e1e8712e5d4eec' ) = '7e1b7e0f7a8f3455a9c03e9580fd63ae205a2d93' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:22
SELECT SHA1( x'9e701ed7d412a9226a2a130e66' ) = '706f0677146307b20bb0e8d6311e329966884d13' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:23
SELECT SHA1( x'6d3ee90413b0a7cbf69e5e6144ca' ) = 'a7241a703aaf0d53fe142f86bf2e849251fa8dff' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:24
SELECT SHA1( x'fae24d56514efcb530fd4802f5e71f' ) = '400f53546916d33ad01a5e6df66822dfbdc4e9e6' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:25
SELECT SHA1( x'c5a22dd6eda3fe2bdc4ddb3ce6b35fd1' ) = 'fac8ab93c1ae6c16f0311872b984f729dc928ccd' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:26
SELECT SHA1( x'd98cded2adabf08fda356445c781802d95' ) = 'fba6d750c18da58f6e2aab10112b9a5ef3301b3b' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:27
SELECT SHA1( x'bcc6d7087a84f00103ccb32e5f5487a751a2' ) = '29d27c2d44c205c8107f0351b05753ac708226b6' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:28
SELECT SHA1( x'36ecacb1055434190dbbc556c48bafcb0feb0d' ) = 'b971bfc1ebd6f359e8d74cb7ecfe7f898d0ba845' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:29
SELECT SHA1( x'5ff9edb69e8f6bbd498eb4537580b7fba7ad31d0' ) = '96d08c430094b9fcc164ad2fb6f72d0a24268f68' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:30
SELECT SHA1( x'c95b441d8270822a46a798fae5defcf7b26abace36' ) = 'a287ea752a593d5209e287881a09c49fa3f0beb1' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:31
SELECT SHA1( x'83104c1d8a55b28f906f1b72cb53f68cbb097b44f860' ) = 'a06c713779cbd88519ed4a585ac0cb8a5e9d612b' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:32
SELECT SHA1( x'755175528d55c39c56493d697b790f099a5ce741f7754b' ) = 'bff7d52c13a3688132a1d407b1ab40f5b5ace298' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:33
SELECT SHA1( x'088fc38128bbdb9fd7d65228b3184b3faac6c8715f07272f' ) = 'c7566b91d7b6f56bdfcaa9781a7b6841aacb17e9' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:34
SELECT SHA1( x'a4a586eb9245a6c87e3adf1009ac8a49f46c07e14185016895' ) = 'ffa30c0b5c550ea4b1e34f8a60ec9295a1e06ac1' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:35
SELECT SHA1( x'8e7c555270c006092c2a3189e2a526b873e2e269f0fb28245256' ) = '29e66ed23e914351e872aa761df6e4f1a07f4b81' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:36
SELECT SHA1( x'a5f3bfa6bb0ba3b59f6b9cbdef8a558ec565e8aa3121f405e7f2f0' ) = 'b28cf5e5b806a01491d41f69bd9248765c5dc292' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:37
SELECT SHA1( x'589054f0d2bd3c2c85b466bfd8ce18e6ec3e0b87d944cd093ba36469' ) = '60224fb72c46069652cd78bcd08029ef64da62f3' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:38
SELECT SHA1( x'a0abb12083b5bbc78128601bf1cbdbc0fdf4b862b24d899953d8da0ff3' ) = 'b72c4a86f72608f24c05f3b9088ef92fba431df7' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:39
SELECT SHA1( x'82143f4cea6fadbf998e128a8811dc75301cf1db4f079501ea568da68eeb' ) = '73779ad5d6b71b9b8328ef7220ff12eb167076ac' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:40
SELECT SHA1( x'9f1231dd6df1ff7bc0b0d4f989d048672683ce35d956d2f57913046267e6f3' ) = 'a09671d4452d7cf50015c914a1e31973d20cc1a0' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:41
SELECT SHA1( x'041c512b5eed791f80d3282f3a28df263bb1df95e1239a7650e5670fc2187919' ) = 'e88cdcd233d99184a6fd260b8fca1b7f7687aee0' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:42
SELECT SHA1( x'17e81f6ae8c2e5579d69dafa6e070e7111461552d314b691e7a3e7a4feb3fae418' ) = '010def22850deb1168d525e8c84c28116cb8a269' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:43
SELECT SHA1( x'd15976b23a1d712ad28fad04d805f572026b54dd64961fda94d5355a0cc98620cf77' ) = 'aeaa40ba1717ed5439b1e6ea901b294ba500f9ad' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:44
SELECT SHA1( x'09fce4d434f6bd32a44e04b848ff50ec9f642a8a85b37a264dc73f130f22838443328f' ) = 'c6433791238795e34f080a5f1f1723f065463ca0' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:45
SELECT SHA1( x'f17af27d776ec82a257d8d46d2b46b639462c56984cc1be9c1222eadb8b26594a25c709d' ) = 'e21e22b89c1bb944a32932e6b2a2f20d491982c3' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:46
SELECT SHA1( x'b13ce635d6f8758143ffb114f2f601cb20b6276951416a2f94fbf4ad081779d79f4f195b22' ) = '575323a9661f5d28387964d2ba6ab92c17d05a8a' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:47
SELECT SHA1( x'5498793f60916ff1c918dde572cdea76da8629ba4ead6d065de3dfb48de94d234cc1c5002910' ) = 'feb44494af72f245bfe68e86c4d7986d57c11db7' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:48
SELECT SHA1( x'498a1e0b39fa49582ae688cd715c86fbaf8a81b8b11b4d1594c49c902d197c8ba8a621fd6e3be5' ) = 'cff2290b3648ba2831b98dde436a72f9ebf51eee' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:49
SELECT SHA1( x'3a36ae71521f9af628b3e34dcb0d4513f84c78ee49f10416a98857150b8b15cb5c83afb4b570376e' ) = '9b4efe9d27b965905b0c3dab67b8d7c9ebacd56c' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:50
SELECT SHA1( x'dcc76b40ae0ea3ba253e92ac50fcde791662c5b6c948538cffc2d95e9de99cac34dfca38910db2678f' ) = 'afedb0ff156205bcd831cbdbda43db8b0588c113' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:51
SELECT SHA1( x'5b5ec6ec4fd3ad9c4906f65c747fd4233c11a1736b6b228b92e90cddabb0c7c2fcf9716d3fad261dff33' ) = '8deb1e858f88293a5e5e4d521a34b2a4efa70fc4' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:52
SELECT SHA1( x'df48a37b29b1d6de4e94717d60cdb4293fcf170bba388bddf7a9035a15d433f20fd697c3e4c8b8c5f590ab' ) = '95cbdac0f74afa69cebd0e5c7defbc6faf0cbeaf' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:53
SELECT SHA1( x'1f179b3b82250a65e1b0aee949e218e2f45c7a8dbfd6ba08de05c55acfc226b48c68d7f7057e5675cd96fcfc' ) = 'f0307bcb92842e5ae0cd4f4f14f3df7f877fbef2' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:54
SELECT SHA1( x'ee3d72da3a44d971578972a8e6780ce64941267e0f7d0179b214fa97855e1790e888e09fbe3a70412176cb3b54' ) = '7b13bb0dbf14964bd63b133ac85e22100542ef55' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:55
SELECT SHA1( x'd4d4c7843d312b30f610b3682254c8be96d5f6684503f8fbfbcd15774fc1b084d3741afb8d24aaa8ab9c104f7258' ) = 'c314d2b6cf439be678d2a74e890d96cfac1c02ed' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:56
SELECT SHA1( x'32c094944f5936a190a0877fb9178a7bf60ceae36fd530671c5b38c5dbd5e6a6c0d615c2ac8ad04b213cc589541cf6' ) = '4d0be361e410b47a9d67d8ce0bb6a8e01c53c078' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:57
SELECT SHA1( x'e5d3180c14bf27a5409fa12b104a8fd7e9639609bfde6ee82bbf9648be2546d29688a65e2e3f3da47a45ac14343c9c02' ) = 'e5353431ffae097f675cbf498869f6fbb6e1c9f2' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:58
SELECT SHA1( x'e7b6e4b69f724327e41e1188a37f4fe38b1dba19cbf5a7311d6e32f1038e97ab506ee05aebebc1eed09fc0e357109818b9' ) = 'b8720a7068a085c018ab18961de2765aa6cd9ac4' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:59
SELECT SHA1( x'bc880cb83b8ac68ef2fedc2da95e7677ce2aa18b0e2d8b322701f67af7d5e7a0d96e9e33326ccb7747cfff0852b961bfd475' ) = 'b0732181568543ba85f2b6da602b4b065d9931aa' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:60
SELECT SHA1( x'235ea9c2ba7af25400f2e98a47a291b0bccdaad63faa2475721fda5510cc7dad814bce8dabb611790a6abe56030b798b75c944' ) = '9c22674cf3222c3ba921672694aafee4ce67b96b' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:61
SELECT SHA1( x'07e3e29fed63104b8410f323b975fd9fba53f636af8c4e68a53fb202ca35dd9ee07cb169ec5186292e44c27e5696a967f5e67709' ) = 'd128335f4cecca9066cdae08958ce656ff0b4cfc' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:62
SELECT SHA1( x'65d2a1dd60a517eb27bfbf530cf6a5458f9d5f4730058bd9814379547f34241822bf67e6335a6d8b5ed06abf8841884c636a25733f' ) = '0b67c57ac578de88a2ae055caeaec8bb9b0085a0' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:63
SELECT SHA1( x'dcc86b3bd461615bab739d8daafac231c0f462e819ad29f9f14058f3ab5b75941d4241ea2f17ebb8a458831b37a9b16dead4a76a9b0e' ) = 'c766f912a89d4ccda88e0cce6a713ef5f178b596' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:64
SELECT SHA1( x'4627d54f0568dc126b62a8c35fb46a9ac5024400f2995e51635636e1afc4373dbb848eb32df23914230560b82477e9c3572647a7f2bb92' ) = '9aa3925a9dcb177b15ccff9b78e70cf344858779' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:65
SELECT SHA1( x'ba531affd4381168ef24d8b275a84d9254c7f5cc55fded53aa8024b2c5c5c8aa7146fe1d1b83d62b70467e9a2e2cb67b3361830adbab28d7' ) = '4811fa30042fc076acf37c8e2274d025307e5943' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:66
SELECT SHA1( x'8764dcbcf89dcf4282eb644e3d568bdccb4b13508bfa7bfe0ffc05efd1390be22109969262992d377691eb4f77f3d59ea8466a74abf57b2ef4' ) = '6743018450c9730761ee2b130df9b91c1e118150' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:67
SELECT SHA1( x'497d9df9ddb554f3d17870b1a31986c1be277bc44feff713544217a9f579623d18b5ffae306c25a45521d2759a72c0459b58957255ab592f3be4' ) = '71ad4a19d37d92a5e6ef3694ddbeb5aa61ada645' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:68
SELECT SHA1( x'72c3c2e065aefa8d9f7a65229e818176eef05da83f835107ba90ec2e95472e73e538f783b416c04654ba8909f26a12db6e5c4e376b7615e4a25819' ) = 'a7d9dc68dacefb7d6116186048cb355cc548e11d' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:69
SELECT SHA1( x'7cc9894454d0055ab5069a33984e2f712bef7e3124960d33559f5f3b81906bb66fe64da13c153ca7f5cabc89667314c32c01036d12ecaf5f9a78de98' ) = '142e429f0522ba5abf5131fa81df82d355b96909' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:70
SELECT SHA1( x'74e8404d5a453c5f4d306f2cfa338ca65501c840ddab3fb82117933483afd6913c56aaf8a0a0a6b2a342fc3d9dc7599f4a850dfa15d06c61966d74ea59' ) = 'ef72db70dcbcab991e9637976c6faf00d22caae9' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:71
SELECT SHA1( x'46fe5ed326c8fe376fcc92dc9e2714e2240d3253b105adfbb256ff7a19bc40975c604ad7c0071c4fd78a7cb64786e1bece548fa4833c04065fe593f6fb10' ) = 'f220a7457f4588d639dc21407c942e9843f8e26b' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:72
SELECT SHA1( x'836dfa2524d621cf07c3d2908835de859e549d35030433c796b81272fd8bc0348e8ddbc7705a5ad1fdf2155b6bc48884ac0cd376925f069a37849c089c8645' ) = 'ddd2117b6e309c233ede85f962a0c2fc215e5c69' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:73
SELECT SHA1( x'7e3a4c325cb9c52b88387f93d01ae86d42098f5efa7f9457388b5e74b6d28b2438d42d8b64703324d4aa25ab6aad153ae30cd2b2af4d5e5c00a8a2d0220c6116' ) = 'a3054427cdb13f164a610b348702724c808a0dcc' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:80
SELECT * FROM t1 WHERE a=sha1('a');
--#
-- source: suite/classic_hashing/t/func_sha1.test:81
SELECT * FROM t1 WHERE a=sha2('a',224);
--#
-- source: suite/clone/t/ddl_compress.test:5
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Punch hole failed for .*");
--#
-- source: suite/clone/t/ddl_sys_encrypt_file_copy.test:22
CREATE TABLE t1(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
TABLESPACE = tbs;
--#
-- source: suite/clone/t/ddl_sys_encrypt_file_copy.test:26
CREATE TABLE t2(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
TABLESPACE = tbs;
--#
-- source: suite/clone/t/ddl_truncate_same.test:13
CALL execute_dml(0, 0, 10, 10, 10, 0);
--#
-- source: suite/clone/t/ddl_truncate_same.test:19
SET DEBUG_SYNC = 'clone_before_init_meta SIGNAL start_ddl_0 WAIT_FOR resume_clone_0';
--#
-- source: suite/clone/t/ddl_truncate_same.test:20
SET DEBUG_SYNC = 'clone_file_copy SIGNAL start_ddl_1 WAIT_FOR resume_clone_1';
--#
-- source: suite/clone/t/ddl_truncate_same.test:21
SET DEBUG_SYNC = 'clone_file_copy_end_before_ack SIGNAL start_ddl_2 WAIT_FOR resume_clone_2';
--#
-- source: suite/clone/t/ddl_truncate_same.test:22
SET DEBUG_SYNC = 'clone_before_file_ddl_meta SIGNAL start_ddl_3 WAIT_FOR resume_clone_3';
--#
-- source: suite/clone/t/ddl_truncate_same.test:23
SET DEBUG_SYNC = 'clone_page_copy SIGNAL start_ddl_4 WAIT_FOR resume_clone_4';
--#
-- source: suite/clone/t/ddl_truncate_same.test:24
SET DEBUG_SYNC = 'clone_before_page_ddl_meta SIGNAL start_ddl_5 WAIT_FOR resume_clone_5';
--#
-- source: suite/clone/t/ddl_truncate_same.test:25
SET DEBUG_SYNC = 'clone_redo_copy SIGNAL start_ddl_6 WAIT_FOR resume_clone_6';
--#
-- source: suite/clone/t/ddl_truncate_same.test:32
SET DEBUG_SYNC = 'now WAIT_FOR start_ddl_0';
--#
-- source: suite/clone/t/ddl_truncate_same.test:37
SET DEBUG_SYNC = 'now SIGNAL resume_clone_0';
--#
-- source: suite/clone/t/ddl_truncate_same.test:40
SET DEBUG_SYNC = 'now WAIT_FOR start_ddl_1';
--#
-- source: suite/clone/t/ddl_truncate_same.test:45
SET DEBUG_SYNC = 'now SIGNAL resume_clone_1';
--#
-- source: suite/clone/t/ddl_truncate_same.test:48
SET DEBUG_SYNC = 'now WAIT_FOR start_ddl_2';
--#
-- source: suite/clone/t/ddl_truncate_same.test:53
SET DEBUG_SYNC = 'now SIGNAL resume_clone_2';
--#
-- source: suite/clone/t/ddl_truncate_same.test:56
SET DEBUG_SYNC = 'now WAIT_FOR start_ddl_3';
