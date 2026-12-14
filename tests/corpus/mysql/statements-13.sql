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
-- source: t/mysql-bug45236.test:29
INSERT INTO t1 SELECT CONCAT(REPEAT('1', 1024*1024 - 27), 
                             "\'\r dummydb dummyhost");
--#
-- source: t/mysql.test:22
select "Test delimiter : from command line" as "_";
--#
-- source: t/mysql.test:25
select "Test delimiter :; from command line" as "_";
--#
-- source: t/mysql.test:28
select "Test 'go' command(vertical output) \G" as "_";
--#
-- source: t/mysql.test:31
select "Test  'go' command \g" as "_";
--#
-- source: t/mysql.test:83
create table t1(a int, b varchar(255), c int);
--#
-- source: t/mysql.test:173
create table t17583 (a int);
--#
-- source: t/mysql.test:174
insert into t17583 (a) values (0),(1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/mysql.test:175
insert into t17583 select a from t17583;
--#
-- source: t/mysql.test:183
select count(*) from t17583;
--#
-- source: t/mysql.test:185
drop table t17583;
--#
-- source: t/mysql.test:424
create table t1 (a char(5));
--#
-- source: t/mysql.test:425
insert into t1 values ('\0b\0');
--#
-- source: t/mysql_80_inplace_upgrade.test:119
SELECT COUNT(*) = 0 FROM mysql.help_topic;
--#
-- source: t/mysql_80_inplace_upgrade.test:127
SELECT COUNT(*) != 0 FROM mysql.help_topic;
--#
-- source: t/mysql_comments.test:23
drop trigger if exists t1_empty;
--#
-- source: t/mysql_comments.test:24
drop trigger if exists t1_bi;
--#
-- source: t/mysql_inplace_upgrade.test:15
CREATE TABLE db1.t1 (a INT) ENGINE=MYISAM;
--#
-- source: t/mysql_load_data_local_dir.test:35
CREATE TABLE test.wl13168(id INT PRIMARY KEY, data VARCHAR(50));
--#
-- source: t/mysql_load_data_local_dir.test:40
SELECT * FROM test.wl13168 ORDER BY id;
--#
-- source: t/mysql_load_data_local_dir.test:41
DELETE FROM test.wl13168;
--#
-- source: t/mysql_load_data_local_dir.test:104
DROP TABLE test.wl13168;
--#
-- source: t/mysql_max_packet.test:7
CREATE TABLE b34303841(id int key auto_increment, id2 longtext);
--#
-- source: t/mysql_max_packet.test:8
INSERT INTO b34303841 (id2) VALUES (repeat('a',16777216));
--#
-- source: t/mysql_max_packet.test:22
DROP TABLE b34303841;
--#
-- source: t/mysql_os_user.test:6
SELECT COUNT(*) AS must_be_zero_for_test FROM performance_schema.session_connect_attrs WHERE attr_name IN ('os_user', 'os_sudouser') AND PROCESSLIST_ID=CONNECTION_ID();
--#
-- source: t/mysql_tzinfo_to_sql.test:23
CREATE TABLE time_zone as SELECT * FROM mysql.time_zone WHERE 1 = 0;
--#
-- source: t/mysql_tzinfo_to_sql.test:24
CREATE TABLE time_zone_leap_second as SELECT * FROM mysql.time_zone_leap_second WHERE 1 = 0;
--#
-- source: t/mysql_tzinfo_to_sql.test:25
CREATE TABLE time_zone_name as SELECT * FROM mysql.time_zone_name WHERE 1 = 0;
--#
-- source: t/mysql_tzinfo_to_sql.test:26
CREATE TABLE time_zone_transition as SELECT * FROM mysql.time_zone_transition WHERE 1 = 0;
--#
-- source: t/mysql_tzinfo_to_sql.test:27
CREATE TABLE time_zone_transition_type as SELECT * FROM mysql.time_zone_transition_type WHERE 1 = 0;
--#
-- source: t/mysql_tzinfo_to_sql_sys.test:84
SELECT (count(*) > 0) FROM time_zone;
--#
-- source: t/mysql_tzinfo_to_sql_sys.test:85
SELECT (count(*) > 0) FROM time_zone_name;
--#
-- source: t/mysql_tzinfo_to_sql_sys.test:86
SELECT (count(*) > 0) FROM time_zone_transition;
--#
-- source: t/mysql_tzinfo_to_sql_sys.test:87
SELECT (count(*) > 0) FROM time_zone_transition_type;
--#
-- source: t/mysql_tzinfo_to_sql_sys.test:96
SELECT (count(*) > 1) AS OK FROM time_zone_leap_second;
--#
-- source: t/mysql_tzinfo_to_sql_sys.test:100
SELECT (count(*) = 0) AS OK FROM time_zone_leap_second;
--#
-- source: t/mysql_upgrade_slave_master_info.test:23
CREATE TABLE test.slave_master_info_backup LIKE mysql.slave_master_info;
--#
-- source: t/mysql_upgrade_slave_master_info.test:25
INSERT INTO test.slave_master_info_backup SELECT * FROM mysql.slave_master_info;
--#
-- source: t/mysql_upgrade_slave_master_info.test:27
CREATE TABLE test.original
SELECT COLUMN_NAME, ORDINAL_POSITION
  FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_NAME = "slave_master_info"
  AND TABLE_SCHEMA = "mysql";
--#
-- source: t/mysql_upgrade_slave_master_info.test:42
CREATE TABLE test.upgraded
SELECT COLUMN_NAME, ORDINAL_POSITION
  FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_NAME = "slave_master_info"
  AND TABLE_SCHEMA = "mysql";
--#
-- source: t/mysql_upgrade_slave_master_info.test:49
DROP TABLE test.upgraded;
--#
-- source: t/mysql_upgrade_slave_master_info.test:80
DROP table mysql.slave_master_info;
--#
-- source: t/mysql_upgrade_slave_master_info.test:82
CREATE TABLE `mysql`.`slave_master_info` (
  `Number_of_lines` int(10) unsigned NOT NULL COMMENT 'Number of lines in the file.',
  `Master_log_name` text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT 'The name of the master binary log currently being read from the master.',
  `Master_log_pos` bigint(20) unsigned NOT NULL COMMENT 'The master log position of the last read event.',
  `Host` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT 'The host name of the source.',
  `User_name` text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The user name used to connect to the master.',
  `User_password` text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The password used to connect to the master.',
  `Port` int(10) unsigned NOT NULL COMMENT 'The network port used to connect to the master.',
  `Connect_retry` int(10) unsigned NOT NULL COMMENT 'The period (in seconds) that the slave will wait before trying to reconnect to the master.',
  `Enabled_ssl` tinyint(1) NOT NULL COMMENT 'Indicates whether the server supports SSL connections.',
  `Ssl_ca` text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The file used for the Certificate Authority (CA) certificate.',
  `Ssl_capath` text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The path to the Certificate Authority (CA) certificates.',
  `Ssl_cert` text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The name of the SSL certificate file.',
  `Ssl_cipher` text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The name of the cipher in use for the SSL connection.',
  `Ssl_key` text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The name of the SSL key file.',
  `Ssl_verify_server_cert` tinyint(1) NOT NULL COMMENT 'Whether to verify the server certificate.',
  `Heartbeat` float NOT NULL,
  `Bind` text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'Displays which interface is employed when connecting to the MySQL server',
  `Ignored_server_ids` text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The number of server IDs to be ignored, followed by the actual server IDs',
  `Uuid` text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The master server uuid.',
  `Retry_count` bigint(20) unsigned NOT NULL COMMENT 'Number of reconnect attempts, to the master, before giving up.',
  `Ssl_crl` text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The file used for the Certificate Revocation List (CRL)',
  `Ssl_crlpath` text CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The path used for Certificate Revocation List (CRL) files',
  `Enabled_auto_position` tinyint(1) NOT NULL COMMENT 'Indicates whether GTIDs will be used to retrieve events from the master.',
  PRIMARY KEY (`Host`,`Port`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 STATS_PERSISTENT=0 COMMENT='Master Information';
--#
-- source: t/mysql_upgrade_slave_master_info.test:128
INSERT INTO mysql.slave_master_info SELECT * FROM test.slave_master_info_backup;
--#
-- source: t/mysql_upgrade_slave_master_info.test:134
DROP TABLE test.slave_master_info_backup;
--#
-- source: t/mysql_upgrade_slave_master_info.test:135
DROP TABLE test.original;
--#
-- source: t/mysql_upgrade_ssl.test:16
DROP TABLE IF EXISTS tmp_user;
--#
-- source: t/mysql_upgrade_ssl.test:17
CREATE TABLE tmp_user AS (SELECT * FROM mysql.user);
--#
-- source: t/mysql_upgrade_ssl.test:25
INSERT INTO mysql.user VALUES 
('%','user_sha_pass_wp','','N','N','N','N','N','N','N','N','N','N','N','N','N','N','N','N','N','N','N','N','N','N','N','N','N','N','N','N','N','','','','',0,0,0,0,'sha256_password','$5$J=M`}N+i=%1o6z\'$Ns0lpHRzOCs9T4n5df6ZxAYsUaK1yFMnRGlp3T48AW/','N');
--#
-- source: t/mysql_upgrade_ssl.test:31
UPDATE mysql.user SET Select_priv='Y', Insert_priv='Y', Update_priv='Y', Delete_priv='Y', Create_priv='Y', Drop_priv='Y', Reload_priv='Y', Shutdown_priv='Y', Process_priv='Y', File_priv='Y', Grant_priv='Y', References_priv='Y', Index_priv='Y', Alter_priv='Y', Show_db_priv='Y', Super_priv='Y', Create_tmp_table_priv='Y', Lock_tables_priv='Y', Execute_priv='Y', Repl_slave_priv='Y', Repl_client_priv='Y', Create_view_priv='Y', Show_view_priv='Y', Create_routine_priv='Y', Alter_routine_priv='Y', Create_user_priv='Y', Event_priv='Y', Trigger_priv='Y', Create_tablespace_priv='Y' where user="user_sha_pass_wp";
--#
-- source: t/mysql_upgrade_ssl.test:47
INSERT INTO mysql.user SELECT * FROM tmp_user;
--#
-- source: t/mysql_upgrade_ssl.test:49
DROP TABLE tmp_user;
--#
-- source: t/mysql_upgrade_with_inf_schema_user.test:15
DELETE FROM mysql.user WHERE user='mysql.infoschema';
--#
-- source: t/mysqlbinlog.test:18
drop table if exists t1,t2,t3,t4,t5,t03,t04;
--#
-- source: t/mysqlbinlog.test:21
create table t1 (word varchar(20));
--#
-- source: t/mysqlbinlog.test:22
create table t2 (id int auto_increment not null primary key);
--#
-- source: t/mysqlbinlog.test:25
insert into t1 values ("abirvalg");
--#
-- source: t/mysqlbinlog.test:40
insert into t1 values ("Alas");
--#
-- source: t/mysqlbinlog.test:45
select "--- Local --" as "";
--#
-- source: t/mysqlbinlog.test:139
select * from t5   ;
--#
-- source: t/mysqlbinlog.test:148
create table t5 (c1 int, c2 varchar(128) character set latin1 not null);
--#
-- source: t/mysqlbinlog.test:149
insert into t5 values (1, date_format('2001-01-01','%W'));
--#
-- source: t/mysqlbinlog.test:151
insert into t5 values (2, date_format('2001-01-01','%W'));
--#
-- source: t/mysqlbinlog.test:153
insert into t5 values (3, date_format('2001-01-01','%W'));
--#
-- source: t/mysqlbinlog.test:154
select * from t5 order by c1;
--#
-- source: t/mysqlbinlog_compressed_files.test:11
CREATE TABLE t1(s INT);
--#
-- source: t/mysqlbinlog_debug.test:36
CREATE TABLE T1(s INT);
--#
-- source: t/mysqlbinlog_debug.test:38
INSERT INTO T1 VALUES(@a);
--#
-- source: t/mysqlbinlog_mixed_or_statment.test:20
CREATE VIEW v1 AS (SELECT 1 FROM dual WHERE f1() = 1);
--#
-- source: t/mysqlbinlog_raw_mode.test:10
CREATE TABLE raw_mode_exit (exit_code INT);
--#
-- source: t/mysqlbinlog_raw_mode.test:42
SELECT ((@id := id) - id) from information_schema.processlist where processlist.command like '%Binlog%' and state like '%Source has sent%';
--#
-- source: t/mysqlbinlog_raw_mode.test:48
DROP TABLE raw_mode_exit;
--#
-- source: t/mysqlbinlog_row_big.test:84
INSERT INTO t1 VALUES (REPEAT('ManyMegaByteBlck', 4194304));
--#
-- source: t/mysqlbinlog_row_big.test:87
INSERT INTO t1 VALUES (REPEAT('ManyMegaByteBlck', 2097152));
--#
-- source: t/mysqlbinlog_row_big.test:90
INSERT INTO t1 VALUES (REPEAT('ManyMegaByteBlck', 262144));
--#
-- source: t/mysqlbinlog_row_big.test:93
INSERT INTO t1 VALUES (REPEAT('ManyMegaByteBlck', 32768));
--#
-- source: t/mysqlbinlog_row_big.test:105
UPDATE t1 SET c1 = CONCAT(c1, c1);
--#
-- source: t/mysqlbinlog_row_big.test:117
DELETE FROM t1 WHERE c1 >= 'ManyMegaByteBlck';
--#
-- source: t/mysqlbinlog_start_stop_streaming_input.test:35
INSERT INTO t1 VALUES(4);
--#
-- source: t/mysqlbinlog_start_stop_streaming_input.test:39
INSERT INTO t1 VALUES(5);
--#
-- source: t/mysqlcheck.test:7
DROP TABLE IF EXISTS t1, `t``1`, `t 1`;
--#
-- source: t/mysqlcheck.test:64
create view v1 as select * from information_schema.routines;
--#
-- source: t/mysqlcheck_myisam.test:21
create table `t``1`(a int) engine=myisam;
--#
-- source: t/mysqlcheck_myisam.test:22
create table `t 1`(a int) engine=myisam;
--#
-- source: t/mysqlcheck_myisam.test:25
drop table `t``1`, `t 1`;
--#
-- source: t/mysqlcheck_myisam.test:32
create table t_bug25347 (a int) engine=myisam;
--#
-- source: t/mysqlcheck_myisam.test:33
create view v_bug25347 as select * from t_bug25347;
--#
-- source: t/mysqlcheck_myisam.test:34
insert into t_bug25347 values (1),(2),(3);
--#
-- source: t/mysqlcheck_myisam.test:43
insert into t_bug25347 values (4),(5),(6);
--#
-- source: t/mysqlcheck_myisam.test:45
insert into t_bug25347 values (7),(8),(9);
--#
-- source: t/mysqlcheck_myisam.test:46
select * from t_bug25347;
--#
-- source: t/mysqlcheck_myisam.test:47
select * from v_bug25347;
--#
-- source: t/mysqlcheck_myisam.test:48
drop view v_bug25347;
--#
-- source: t/mysqlcheck_myisam.test:49
drop table t_bug25347;
--#
-- source: t/mysqlcheck_myisam.test:64
CREATE TABLE db2.t2 (a INT);
--#
-- source: t/mysqldump-binary.test:5
CREATE TABLE t1(
u CHAR(10),
b BINARY(16),
blo BLOB,
g GEOMETRY,
bi BIT(64));
--#
-- source: t/mysqldump-binary.test:13
INSERT INTO t1 VALUES(
'basic',
x'EE0C6D03C34C11E5B1640026B977EB17',
x'EE0C6D03C34C11E5B1640026B977EB17',
ST_GeomFromText('POINT(1 1)'),
x'EE0C6D03C34C11E5');
--#
-- source: t/mysqldump-binary.test:20
SELECT
u='basic',
HEX(b)='EE0C6D03C34C11E5B1640026B977EB17',
HEX(blo)='EE0C6D03C34C11E5B1640026B977EB17',
HEX(g)='000000000101000000000000000000F03F000000000000F03F',
HEX(bi)='EE0C6D03C34C11E5',
ST_AsText(g) FROM t1;
--#
-- source: t/mysqldump-library-debug.test:21
SELECT * FROM INFORMATION_SCHEMA.ROUTINE_LIBRARIES
WHERE ROUTINE_SCHEMA = 'mysqldump_test_db'
ORDER BY ROUTINE_SCHEMA, ROUTINE_NAME, ROUTINE_TYPE, LIBRARY_CATALOG, LIBRARY_SCHEMA, LIBRARY_NAME, LIBRARY_VERSION;
--#
-- source: t/mysqldump-library.test:83
SELECT * FROM INFORMATION_SCHEMA.ROUTINE_LIBRARIES
ORDER BY ROUTINE_SCHEMA, ROUTINE_NAME, ROUTINE_TYPE, LIBRARY_CATALOG, LIBRARY_SCHEMA, LIBRARY_NAME, LIBRARY_VERSION;
--#
-- source: t/mysqldump-library.test:91
CREATE LIBRARY "library_in_ansi_quotes_!@#$%^&*(){}[];<>/?'`_end" LANGUAGE JAVASCRIPT
AS $$ export function exported_function(n) {return n+1} $$;
--#
-- source: t/mysqldump-library.test:93
CREATE FUNCTION function_in_ansi_mode(n INTEGER) RETURNS INTEGER LANGUAGE JAVASCRIPT
USING ("library_in_ansi_quotes_!@#$%^&*(){}[];<>/?'`_end") AS $$ return 42 $$;
--#
-- source: t/mysqldump-library.test:96
CREATE FUNCTION function_using_both(n INTEGER) RETURNS INTEGER LANGUAGE JAVASCRIPT
USING ("library_in_ansi_quotes_!@#$%^&*(){}[];<>/?'`_end", `library_with_special_characters_!@#$%^&*(){}[];<>/?'"_end`) AS $$ return 42 $$;
--#
-- source: t/mysqldump-library.test:99
SHOW CREATE LIBRARY "library_in_ansi_quotes_!@#$%^&*(){}[];<>/?'`_end";
--#
-- source: t/mysqldump-long-query-time.test:37
CREATE TABLE t1 (i int, c char(255));
--#
-- source: t/mysqldump-long-query-time.test:39
INSERT INTO t1 VALUES (0, lpad('a', 250, 'b'));
--#
-- source: t/mysqldump-long-query-time.test:40
INSERT INTO t1 SELECT i+1,c FROM t1;
--#
-- source: t/mysqldump-long-query-time.test:41
INSERT INTO t1 SELECT i+2,c FROM t1;
--#
-- source: t/mysqldump-long-query-time.test:42
INSERT INTO t1 SELECT i+4,c FROM t1;
--#
-- source: t/mysqldump-long-query-time.test:43
INSERT INTO t1 SELECT i+8,c FROM t1;
--#
-- source: t/mysqldump-long-query-time.test:44
INSERT INTO t1 SELECT i+16,c FROM t1;
--#
-- source: t/mysqldump-max.test:7
create table t1 (id int(8), name varchar(32));
--#
-- source: t/mysqldump-max.test:8
create table t2 (id int(8), name varchar(32)) ENGINE="MyISAM";
--#
-- source: t/mysqldump-max.test:9
create table t3 (id int(8), name varchar(32)) ENGINE="MEMORY";
--#
-- source: t/mysqldump-max.test:10
create table t4 (id int(8), name varchar(32)) ENGINE="HEAP";
--#
-- source: t/mysqldump-max.test:11
create table t5 (id int(8), name varchar(32)) ENGINE="ARCHIVE";
--#
-- source: t/mysqldump-max.test:12
create table t6 (id int(8), name varchar(32)) ENGINE="InnoDB";
--#
-- source: t/mysqldump-max.test:14
insert into t1 values (1, 'first value');
--#
-- source: t/mysqldump-max.test:15
insert into t1 values (2, 'first value');
--#
-- source: t/mysqldump-max.test:16
insert into t1 values (3, 'first value');
--#
-- source: t/mysqldump-max.test:17
insert into t1 values (4, 'first value');
--#
-- source: t/mysqldump-max.test:18
insert into t1 values (5, 'first value');
--#
-- source: t/mysqldump-max.test:20
insert into t2 values (1, 'first value');
--#
-- source: t/mysqldump-max.test:21
insert into t2 values (2, 'first value');
--#
-- source: t/mysqldump-max.test:22
insert into t2 values (3, 'first value');
--#
-- source: t/mysqldump-max.test:23
insert into t2 values (4, 'first value');
--#
-- source: t/mysqldump-max.test:24
insert into t2 values (5, 'first value');
--#
-- source: t/mysqldump-max.test:26
insert into t3 values (1, 'first value');
--#
-- source: t/mysqldump-max.test:27
insert into t3 values (2, 'first value');
--#
-- source: t/mysqldump-max.test:28
insert into t3 values (3, 'first value');
--#
-- source: t/mysqldump-max.test:29
insert into t3 values (4, 'first value');
--#
-- source: t/mysqldump-max.test:30
insert into t3 values (5, 'first value');
--#
-- source: t/mysqldump-max.test:32
insert into t4 values (1, 'first value');
--#
-- source: t/mysqldump-max.test:33
insert into t4 values (2, 'first value');
--#
-- source: t/mysqldump-max.test:34
insert into t4 values (3, 'first value');
--#
-- source: t/mysqldump-max.test:35
insert into t4 values (4, 'first value');
--#
-- source: t/mysqldump-max.test:36
insert into t4 values (5, 'first value');
--#
-- source: t/mysqldump-max.test:38
insert into t5 values (1, 'first value');
--#
-- source: t/mysqldump-max.test:39
insert into t5 values (2, 'first value');
--#
-- source: t/mysqldump-max.test:40
insert into t5 values (3, 'first value');
--#
-- source: t/mysqldump-max.test:41
insert into t5 values (4, 'first value');
--#
-- source: t/mysqldump-max.test:42
insert into t5 values (5, 'first value');
--#
-- source: t/mysqldump-max.test:44
insert into t6 values (1, 'first value');
--#
-- source: t/mysqldump-max.test:45
insert into t6 values (2, 'first value');
--#
-- source: t/mysqldump-max.test:46
insert into t6 values (3, 'first value');
--#
-- source: t/mysqldump-max.test:47
insert into t6 values (4, 'first value');
--#
-- source: t/mysqldump-max.test:48
insert into t6 values (5, 'first value');
--#
-- source: t/mysqldump-max.test:54
select * from t5;
--#
-- source: t/mysqldump-max.test:55
select * from t6;
--#
-- source: t/mysqldump-tablespace-escape.test:45
CREATE TABLE "custo`mers" (
    "customer'_id" INT AUTO_INCREMENT PRIMARY KEY,
    "fir`st_`na`me" VARCHAR(50) NOT NULL,
    "last_'name" VARCHAR(50) NOT NULL,
    "em`ail" VARCHAR(100) UNIQUE NOT NULL,
    `pho"\ne` VARCHAR(15),
    "created'_'at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "updated'_'at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
--#
-- source: t/mysqldump-tablespace-escape.test:55
CREATE TABLE "prod'ucts" (
    "product`_`id" INT AUTO_INCREMENT PRIMARY KEY,
    "product'_`name" VARCHAR(100) NOT NULL,
    "descri`p`t`i`o`n" TEXT,
    "pr'i'ce" DECIMAL(10, 2) NOT NULL CHECK ("pr'i'ce" >= 0),
    `stock"_"qua\ntity` INT DEFAULT 0,
    `created'_'at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated"_'at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX ("product'_`name")
);
--#
-- source: t/mysqldump-tablespace-escape.test:66
CREATE TABLE "orders" (
    "order_id" INT AUTO_INCREMENT PRIMARY KEY,
    "customer_id" INT NOT NULL,
    "order_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "status" ENUM('Pending', 'Completed', 'Cancelled') NOT NULL,
    "total\n" DECIMAL(10, 2) NOT NULL CHECK ("total\n" >= 0),
    FOREIGN KEY (customer_id) REFERENCES "custo`mers"("customer'_id") ON DELETE CASCADE,
    INDEX (order_date)
);
--#
-- source: t/mysqldump-tablespace-escape.test:76
CREATE TABLE `'order'_'items'` (
    `order'_'item_id` INT AUTO_INCREMENT PRIMARY KEY,
    `'order'_'id'` INT NOT NULL,
    `product'_'id` INT NOT NULL,
    `qua\ntity` INT NOT NULL CHECK (`qua\ntity` > 0),
    `p'rice` DECIMAL(10,2) NOT NULL CHECK (`p'rice` >= 0),
    FOREIGN KEY (`'order'_'id'`) REFERENCES "orders"(order_id) ON DELETE CASCADE,
    FOREIGN KEY (`product'_'id`) REFERENCES "prod'ucts"("product`_`id") ON DELETE CASCADE,
    UNIQUE KEY (`'order'_'id'`, `product'_'id`)
);
--#
-- source: t/mysqldump.test:26
DROP TABLE IF EXISTS t1, `"t"1`, t1aa, t2, t2aa, t3;
--#
-- source: t/mysqldump.test:36
CREATE TABLE t1(a INT, KEY (a)) ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1 ENGINE=Innodb;
--#
-- source: t/mysqldump.test:47
CREATE TABLE t1 (a decimal(64, 20));
--#
-- source: t/mysqldump.test:48
INSERT INTO t1 VALUES ("1234567890123456789012345678901234567890"),
("0987654321098765432109876543210987654321");
--#
-- source: t/mysqldump.test:57
CREATE TABLE t1 (a double);
--#
-- source: t/mysqldump.test:58
INSERT IGNORE INTO t1 VALUES ('-9e999999');
--#
-- source: t/mysqldump.test:66
CREATE TABLE t1 (a DECIMAL(10,5), b FLOAT);
--#
-- source: t/mysqldump.test:70
INSERT INTO t1 VALUES (1.2345, 2.3456);
--#
-- source: t/mysqldump.test:71
INSERT INTO t1 VALUES ('1.2345', 2.3456);
--#
-- source: t/mysqldump.test:72
INSERT INTO t1 VALUES ("1.2345", 2.3456);
--#
-- source: t/mysqldump.test:86
CREATE TABLE t1(a int, b text, c varchar(3));
--#
-- source: t/mysqldump.test:87
INSERT INTO t1 VALUES (1, "test", "tes"), (2, "TEST", "TES");
--#
-- source: t/mysqldump.test:96
CREATE TABLE t1 (`a"b"` char(2));
--#
-- source: t/mysqldump.test:97
INSERT INTO t1 VALUES ("1\""), ("\"2");
--#
-- source: t/mysqldump.test:107
CREATE TABLE t1 (a  VARCHAR(255)) DEFAULT CHARSET koi8r;
--#
-- source: t/mysqldump.test:116
create table ```a` (i int);
--#
-- source: t/mysqldump.test:118
drop table ```a`;
--#
-- source: t/mysqldump.test:178
INSERT INTO t2 VALUES (4),(5),(6);
--#
-- source: t/mysqldump.test:187
CREATE TABLE t1 (`b` blob);
--#
-- source: t/mysqldump.test:188
INSERT INTO `t1` VALUES (0x602010000280100005E71A);
--#
-- source: t/mysqldump.test:198
INSERT INTO t1 VALUES (4),(5),(6);
--#
-- source: t/mysqldump.test:206
create table t1 (
 F_c4ca4238a0b923820dcc509a6f75849b int,
 F_c81e728d9d4c2f636f067f89cc14862c int,
 F_eccbc87e4b5ce2fe28308fd9f2a7baf3 int,
 F_a87ff679a2f3e71d9181a67b7542122c int,
 F_e4da3b7fbbce2345d7772b0674a318d5 int,
 F_1679091c5a880faf6fb5e6087eb1b2dc int,
 F_8f14e45fceea167a5a36dedd4bea2543 int,
 F_c9f0f895fb98ab9159f51fd0297e236d int,
 F_45c48cce2e2d7fbdea1afc51c7c6ad26 int,
 F_d3d9446802a44259755d38e6d163e820 int,
 F_6512bd43d9caa6e02c990b0a82652dca int,
 F_c20ad4d76fe97759aa27a0c99bff6710 int,
 F_c51ce410c124a10e0db5e4b97fc2af39 int,
 F_aab3238922bcc25a6f606eb525ffdc56 int,
 F_9bf31c7ff062936a96d3c8bd1f8f2ff3 int,
 F_c74d97b01eae257e44aa9d5bade97baf int,
 F_70efdf2ec9b086079795c442636b55fb int,
 F_6f4922f45568161a8cdf4ad2299f6d23 int,
 F_1f0e3dad99908345f7439f8ffabdffc4 int,
 F_98f13708210194c475687be6106a3b84 int,
 F_3c59dc048e8850243be8079a5c74d079 int,
 F_b6d767d2f8ed5d21a44b0e5886680cb9 int,
 F_37693cfc748049e45d87b8c7d8b9aacd int,
 F_1ff1de774005f8da13f42943881c655f int,
 F_8e296a067a37563370ded05f5a3bf3ec int,
 F_4e732ced3463d06de0ca9a15b6153677 int,
 F_02e74f10e0327ad868d138f2b4fdd6f0 int,
 F_33e75ff09dd601bbe69f351039152189 int,
 F_6ea9ab1baa0efb9e19094440c317e21b int,
 F_34173cb38f07f89ddbebc2ac9128303f int,
 F_c16a5320fa475530d9583c34fd356ef5 int,
 F_6364d3f0f495b6ab9dcf8d3b5c6e0b01 int,
 F_182be0c5cdcd5072bb1864cdee4d3d6e int,
 F_e369853df766fa44e1ed0ff613f563bd int,
 F_1c383cd30b7c298ab50293adfecb7b18 int,
 F_19ca14e7ea6328a42e0eb13d585e4c22 int,
 F_a5bfc9e07964f8dddeb95fc584cd965d int,
 F_a5771bce93e200c36f7cd9dfd0e5deaa int,
 F_d67d8ab4f4c10bf22aa353e27879133c int,
 F_d645920e395fedad7bbbed0eca3fe2e0 int,
 F_3416a75f4cea9109507cacd8e2f2aefc int,
 F_a1d0c6e83f027327d8461063f4ac58a6 int,
 F_17e62166fc8586dfa4d1bc0e1742c08b int,
 F_f7177163c833dff4b38fc8d2872f1ec6 int,
 F_6c8349cc7260ae62e3b1396831a8398f int,
 F_d9d4f495e875a2e075a1a4a6e1b9770f int,
 F_67c6a1e7ce56d3d6fa748ab6d9af3fd7 int,
 F_642e92efb79421734881b53e1e1b18b6 int,
 F_f457c545a9ded88f18ecee47145a72c0 int,
 F_c0c7c76d30bd3dcaefc96f40275bdc0a int,
 F_2838023a778dfaecdc212708f721b788 int,
 F_9a1158154dfa42caddbd0694a4e9bdc8 int,
 F_d82c8d1619ad8176d665453cfb2e55f0 int,
 F_a684eceee76fc522773286a895bc8436 int,
 F_b53b3a3d6ab90ce0268229151c9bde11 int,
 F_9f61408e3afb633e50cdf1b20de6f466 int,
 F_72b32a1f754ba1c09b3695e0cb6cde7f int,
 F_66f041e16a60928b05a7e228a89c3799 int,
 F_093f65e080a295f8076b1c5722a46aa2 int,
 F_072b030ba126b2f4b2374f342be9ed44 int,
 F_7f39f8317fbdb1988ef4c628eba02591 int,
 F_44f683a84163b3523afe57c2e008bc8c int,
 F_03afdbd66e7929b125f8597834fa83a4 int,
 F_ea5d2f1c4608232e07d3aa3d998e5135 int,
 F_fc490ca45c00b1249bbe3554a4fdf6fb int,
 F_3295c76acbf4caaed33c36b1b5fc2cb1 int,
 F_735b90b4568125ed6c3f678819b6e058 int,
 F_a3f390d88e4c41f2747bfa2f1b5f87db int,
 F_14bfa6bb14875e45bba028a21ed38046 int,
 F_7cbbc409ec990f19c78c75bd1e06f215 int,
 F_e2c420d928d4bf8ce0ff2ec19b371514 int,
 F_32bb90e8976aab5298d5da10fe66f21d int,
 F_d2ddea18f00665ce8623e36bd4e3c7c5 int,
 F_ad61ab143223efbc24c7d2583be69251 int,
 F_d09bf41544a3365a46c9077ebb5e35c3 int,
 F_fbd7939d674997cdb4692d34de8633c4 int,
 F_28dd2c7955ce926456240b2ff0100bde int,
 F_35f4a8d465e6e1edc05f3d8ab658c551 int,
 F_d1fe173d08e959397adf34b1d77e88d7 int,
 F_f033ab37c30201f73f142449d037028d int,
 F_43ec517d68b6edd3015b3edc9a11367b int,
 F_9778d5d219c5080b9a6a17bef029331c int,
 F_fe9fc289c3ff0af142b6d3bead98a923 int,
 F_68d30a9594728bc39aa24be94b319d21 int,
 F_3ef815416f775098fe977004015c6193 int,
 F_93db85ed909c13838ff95ccfa94cebd9 int,
 F_c7e1249ffc03eb9ded908c236bd1996d int,
 F_2a38a4a9316c49e5a833517c45d31070 int,
 F_7647966b7343c29048673252e490f736 int,
 F_8613985ec49eb8f757ae6439e879bb2a int,
 F_54229abfcfa5649e7003b83dd4755294 int,
 F_92cc227532d17e56e07902b254dfad10 int,
 F_98dce83da57b0395e163467c9dae521b int,
 F_f4b9ec30ad9f68f89b29639786cb62ef int,
 F_812b4ba287f5ee0bc9d43bbf5bbe87fb int,
 F_26657d5ff9020d2abefe558796b99584 int,
 F_e2ef524fbf3d9fe611d5a8e90fefdc9c int,
 F_ed3d2c21991e3bef5e069713af9fa6ca int,
 F_ac627ab1ccbdb62ec96e702f07f6425b int,
 F_f899139df5e1059396431415e770c6dd int,
 F_38b3eff8baf56627478ec76a704e9b52 int,
 F_ec8956637a99787bd197eacd77acce5e int,
 F_6974ce5ac660610b44d9b9fed0ff9548 int,
 F_c9e1074f5b3f9fc8ea15d152add07294 int,
 F_65b9eea6e1cc6bb9f0cd2a47751a186f int,
 F_f0935e4cd5920aa6c7c996a5ee53a70f int,
 F_a97da629b098b75c294dffdc3e463904 int,
 F_a3c65c2974270fd093ee8a9bf8ae7d0b int,
 F_2723d092b63885e0d7c260cc007e8b9d int,
 F_5f93f983524def3dca464469d2cf9f3e int,
 F_698d51a19d8a121ce581499d7b701668 int,
 F_7f6ffaa6bb0b408017b62254211691b5 int,
 F_73278a4a86960eeb576a8fd4c9ec6997 int,
 F_5fd0b37cd7dbbb00f97ba6ce92bf5add int,
 F_2b44928ae11fb9384c4cf38708677c48 int,
 F_c45147dee729311ef5b5c3003946c48f int,
 F_eb160de1de89d9058fcb0b968dbbbd68 int,
 F_5ef059938ba799aaa845e1c2e8a762bd int,
 F_07e1cd7dca89a1678042477183b7ac3f int,
 F_da4fb5c6e93e74d3df8527599fa62642 int,
 F_4c56ff4ce4aaf9573aa5dff913df997a int,
 F_a0a080f42e6f13b3a2df133f073095dd int,
 F_202cb962ac59075b964b07152d234b70 int,
 F_c8ffe9a587b126f152ed3d89a146b445 int,
 F_3def184ad8f4755ff269862ea77393dd int,
 F_069059b7ef840f0c74a814ec9237b6ec int,
 F_ec5decca5ed3d6b8079e2e7e7bacc9f2 int,
 F_76dc611d6ebaafc66cc0879c71b5db5c int,
 F_d1f491a404d6854880943e5c3cd9ca25 int,
 F_9b8619251a19057cff70779273e95aa6 int,
 F_1afa34a7f984eeabdbb0a7d494132ee5 int,
 F_65ded5353c5ee48d0b7d48c591b8f430 int,
 F_9fc3d7152ba9336a670e36d0ed79bc43 int,
 F_02522a2b2726fb0a03bb19f2d8d9524d int,
 F_7f1de29e6da19d22b51c68001e7e0e54 int,
 F_42a0e188f5033bc65bf8d78622277c4e int,
 F_3988c7f88ebcb58c6ce932b957b6f332 int,
 F_013d407166ec4fa56eb1e1f8cbe183b9 int,
 F_e00da03b685a0dd18fb6a08af0923de0 int,
 F_1385974ed5904a438616ff7bdb3f7439 int,
 F_0f28b5d49b3020afeecd95b4009adf4c int,
 F_a8baa56554f96369ab93e4f3bb068c22 int,
 F_903ce9225fca3e988c2af215d4e544d3 int,
 F_0a09c8844ba8f0936c20bd791130d6b6 int,
 F_2b24d495052a8ce66358eb576b8912c8 int,
 F_a5e00132373a7031000fd987a3c9f87b int,
 F_8d5e957f297893487bd98fa830fa6413 int,
 F_47d1e990583c9c67424d369f3414728e int,
 F_f2217062e9a397a1dca429e7d70bc6ca int,
 F_7ef605fc8dba5425d6965fbd4c8fbe1f int,
 F_a8f15eda80c50adb0e71943adc8015cf int,
 F_37a749d808e46495a8da1e5352d03cae int,
 F_b3e3e393c77e35a4a3f3cbd1e429b5dc int,
 F_1d7f7abc18fcb43975065399b0d1e48e int,
 F_2a79ea27c279e471f4d180b08d62b00a int,
 F_1c9ac0159c94d8d0cbedc973445af2da int,
 F_6c4b761a28b734fe93831e3fb400ce87 int,
 F_06409663226af2f3114485aa4e0a23b4 int,
 F_140f6969d5213fd0ece03148e62e461e int,
 F_b73ce398c39f506af761d2277d853a92 int,
 F_bd4c9ab730f5513206b999ec0d90d1fb int,
 F_82aa4b0af34c2313a562076992e50aa3 int,
 F_0777d5c17d4066b82ab86dff8a46af6f int,
 F_fa7cdfad1a5aaf8370ebeda47a1ff1c3 int,
 F_9766527f2b5d3e95d4a733fcfb77bd7e int,
 F_7e7757b1e12abcb736ab9a754ffb617a int,
 F_5878a7ab84fb43402106c575658472fa int,
 F_006f52e9102a8d3be2fe5614f42ba989 int,
 F_3636638817772e42b59d74cff571fbb3 int,
 F_149e9677a5989fd342ae44213df68868 int,
 F_a4a042cf4fd6bfb47701cbc8a1653ada int,
 F_1ff8a7b5dc7a7d1f0ed65aaa29c04b1e int,
 F_f7e6c85504ce6e82442c770f7c8606f0 int,
 F_bf8229696f7a3bb4700cfddef19fa23f int,
 F_82161242827b703e6acf9c726942a1e4 int,
 F_38af86134b65d0f10fe33d30dd76442e int,
 F_96da2f590cd7246bbde0051047b0d6f7 int,
 F_8f85517967795eeef66c225f7883bdcb int,
 F_8f53295a73878494e9bc8dd6c3c7104f int,
 F_045117b0e0a11a242b9765e79cbf113f int,
 F_fc221309746013ac554571fbd180e1c8 int,
 F_4c5bde74a8f110656874902f07378009 int,
 F_cedebb6e872f539bef8c3f919874e9d7 int,
 F_6cdd60ea0045eb7a6ec44c54d29ed402 int,
 F_eecca5b6365d9607ee5a9d336962c534 int,
 F_9872ed9fc22fc182d371c3e9ed316094 int,
 F_31fefc0e570cb3860f2a6d4b38c6490d int,
 F_9dcb88e0137649590b755372b040afad int,
 F_a2557a7b2e94197ff767970b67041697 int,
 F_cfecdb276f634854f3ef915e2e980c31 int,
 F_0aa1883c6411f7873cb83dacb17b0afc int,
 F_58a2fc6ed39fd083f55d4182bf88826d int,
 F_bd686fd640be98efaae0091fa301e613 int,
 F_a597e50502f5ff68e3e25b9114205d4a int,
 F_0336dcbab05b9d5ad24f4333c7658a0e int,
 F_084b6fbb10729ed4da8c3d3f5a3ae7c9 int,
 F_85d8ce590ad8981ca2c8286f79f59954 int,
 F_0e65972dce68dad4d52d063967f0a705 int,
 F_84d9ee44e457ddef7f2c4f25dc8fa865 int,
 F_3644a684f98ea8fe223c713b77189a77 int,
 F_757b505cfd34c64c85ca5b5690ee5293 int,
 F_854d6fae5ee42911677c739ee1734486 int,
 F_e2c0be24560d78c5e599c2a9c9d0bbd2 int,
 F_274ad4786c3abca69fa097b85867d9a4 int,
 F_eae27d77ca20db309e056e3d2dcd7d69 int,
 F_7eabe3a1649ffa2b3ff8c02ebfd5659f int,
 F_69adc1e107f7f7d035d7baf04342e1ca int,
 F_091d584fced301b442654dd8c23b3fc9 int,
 F_b1d10e7bafa4421218a51b1e1f1b0ba2 int,
 F_6f3ef77ac0e3619e98159e9b6febf557 int,
 F_eb163727917cbba1eea208541a643e74 int,
 F_1534b76d325a8f591b52d302e7181331 int,
 F_979d472a84804b9f647bc185a877a8b5 int,
 F_ca46c1b9512a7a8315fa3c5a946e8265 int,
 F_3b8a614226a953a8cd9526fca6fe9ba5 int,
 F_45fbc6d3e05ebd93369ce542e8f2322d int,
 F_63dc7ed1010d3c3b8269faf0ba7491d4 int,
 F_e96ed478dab8595a7dbda4cbcbee168f int,
 F_c0e190d8267e36708f955d7ab048990d int,
 F_ec8ce6abb3e952a85b8551ba726a1227 int,
 F_060ad92489947d410d897474079c1477 int,
 F_bcbe3365e6ac95ea2c0343a2395834dd int,
 F_115f89503138416a242f40fb7d7f338e int,
 F_13fe9d84310e77f13a6d184dbf1232f3 int,
 F_d1c38a09acc34845c6be3a127a5aacaf int,
 F_9cfdf10e8fc047a44b08ed031e1f0ed1 int,
 F_705f2172834666788607efbfca35afb3 int,
 F_74db120f0a8e5646ef5a30154e9f6deb int,
 F_57aeee35c98205091e18d1140e9f38cf int,
 F_6da9003b743b65f4c0ccd295cc484e57 int,
 F_9b04d152845ec0a378394003c96da594 int,
 F_be83ab3ecd0db773eb2dc1b0a17836a1 int,
 F_e165421110ba03099a1c0393373c5b43 int,
 F_289dff07669d7a23de0ef88d2f7129e7 int,
 F_577ef1154f3240ad5b9b413aa7346a1e int,
 F_01161aaa0b6d1345dd8fe4e481144d84 int,
 F_539fd53b59e3bb12d203f45a912eeaf2 int,
 F_ac1dd209cbcc5e5d1c6e28598e8cbbe8 int,
 F_555d6702c950ecb729a966504af0a635 int,
 F_335f5352088d7d9bf74191e006d8e24c int,
 F_f340f1b1f65b6df5b5e3f94d95b11daf int,
 F_e4a6222cdb5b34375400904f03d8e6a5 int,
 F_cb70ab375662576bd1ac5aaf16b3fca4 int,
 F_9188905e74c28e489b44e954ec0b9bca int,
 F_0266e33d3f546cb5436a10798e657d97 int,
 F_38db3aed920cf82ab059bfccbd02be6a int,
 F_3cec07e9ba5f5bb252d13f5f431e4bbb int,
 F_621bf66ddb7c962aa0d22ac97d69b793 int,
 F_077e29b11be80ab57e1a2ecabb7da330 int,
 F_6c9882bbac1c7093bd25041881277658 int,
 F_19f3cd308f1455b3fa09a282e0d496f4 int,
 F_03c6b06952c750899bb03d998e631860 int,
 F_c24cd76e1ce41366a4bbe8a49b02a028 int,
 F_c52f1bd66cc19d05628bd8bf27af3ad6 int,
 F_fe131d7f5a6b38b23cc967316c13dae2 int,
 F_f718499c1c8cef6730f9fd03c8125cab int,
 F_d96409bf894217686ba124d7356686c9 int,
 F_502e4a16930e414107ee22b6198c578f int,
 F_cfa0860e83a4c3a763a7e62d825349f7 int,
 F_a4f23670e1833f3fdb077ca70bbd5d66 int,
 F_b1a59b315fc9a3002ce38bbe070ec3f5 int,
 F_36660e59856b4de58a219bcf4e27eba3 int,
 F_8c19f571e251e61cb8dd3612f26d5ecf int,
 F_d6baf65e0b240ce177cf70da146c8dc8 int,
 F_e56954b4f6347e897f954495eab16a88 int,
 F_f7664060cc52bc6f3d620bcedc94a4b6 int,
 F_eda80a3d5b344bc40f3bc04f65b7a357 int,
 F_8f121ce07d74717e0b1f21d122e04521 int,
 F_06138bc5af6023646ede0e1f7c1eac75 int,
 F_39059724f73a9969845dfe4146c5660e int,
 F_7f100b7b36092fb9b06dfb4fac360931 int,
 F_7a614fd06c325499f1680b9896beedeb int,
 F_4734ba6f3de83d861c3176a6273cac6d int,
 F_d947bf06a885db0d477d707121934ff8 int,
 F_63923f49e5241343aa7acb6a06a751e7 int,
 F_db8e1af0cb3aca1ae2d0018624204529 int,
 F_20f07591c6fcb220ffe637cda29bb3f6 int,
 F_07cdfd23373b17c6b337251c22b7ea57 int,
 F_d395771085aab05244a4fb8fd91bf4ee int,
 F_92c8c96e4c37100777c7190b76d28233 int,
 F_e3796ae838835da0b6f6ea37bcf8bcb7 int,
 F_6a9aeddfc689c1d0e3b9ccc3ab651bc5 int,
 F_0f49c89d1e7298bb9930789c8ed59d48 int,
 F_46ba9f2a6976570b0353203ec4474217 int,
 F_0e01938fc48a2cfb5f2217fbfb00722d int,
 F_16a5cdae362b8d27a1d8f8c7b78b4330 int,
 F_918317b57931b6b7a7d29490fe5ec9f9 int,
 F_48aedb8880cab8c45637abc7493ecddd int,
 F_839ab46820b524afda05122893c2fe8e int,
 F_f90f2aca5c640289d0a29417bcb63a37 int,
 F_9c838d2e45b2ad1094d42f4ef36764f6 int,
 F_1700002963a49da13542e0726b7bb758 int,
 F_53c3bce66e43be4f209556518c2fcb54 int,
 F_6883966fd8f918a4aa29be29d2c386fb int,
 F_49182f81e6a13cf5eaa496d51fea6406 int,
 F_d296c101daa88a51f6ca8cfc1ac79b50 int,
 F_9fd81843ad7f202f26c1a174c7357585 int,
 F_26e359e83860db1d11b6acca57d8ea88 int,
 F_ef0d3930a7b6c95bd2b32ed45989c61f int,
 F_94f6d7e04a4d452035300f18b984988c int,
 F_34ed066df378efacc9b924ec161e7639 int,
 F_577bcc914f9e55d5e4e4f82f9f00e7d4 int,
 F_11b9842e0a271ff252c1903e7132cd68 int,
 F_37bc2f75bf1bcfe8450a1a41c200364c int,
 F_496e05e1aea0a9c4655800e8a7b9ea28 int,
 F_b2eb7349035754953b57a32e2841bda5 int,
 F_8e98d81f8217304975ccb23337bb5761 int,
 F_a8c88a0055f636e4a163a5e3d16adab7 int,
 F_eddea82ad2755b24c4e168c5fc2ebd40 int,
 F_06eb61b839a0cefee4967c67ccb099dc int,
 F_9dfcd5e558dfa04aaf37f137a1d9d3e5 int,
 F_950a4152c2b4aa3ad78bdd6b366cc179 int,
 F_158f3069a435b314a80bdcb024f8e422 int,
 F_758874998f5bd0c393da094e1967a72b int,
 F_ad13a2a07ca4b7642959dc0c4c740ab6 int,
 F_3fe94a002317b5f9259f82690aeea4cd int,
 F_5b8add2a5d98b1a652ea7fd72d942dac int,
 F_432aca3a1e345e339f35a30c8f65edce int,
 F_8d3bba7425e7c98c50f52ca1b52d3735 int,
 F_320722549d1751cf3f247855f937b982 int,
 F_caf1a3dfb505ffed0d024130f58c5cfa int,
 F_5737c6ec2e0716f3d8a7a5c4e0de0d9a int,
 F_bc6dc48b743dc5d013b1abaebd2faed2 int,
 F_f2fc990265c712c49d51a18a32b39f0c int,
 F_89f0fd5c927d466d6ec9a21b9ac34ffa int,
 F_a666587afda6e89aec274a3657558a27 int,
 F_b83aac23b9528732c23cc7352950e880 int,
 F_cd00692c3bfe59267d5ecfac5310286c int,
 F_6faa8040da20ef399b63a72d0e4ab575 int,
 F_fe73f687e5bc5280214e0486b273a5f9 int);
--#
-- source: t/mysqldump.test:537
insert into t1 (F_8d3bba7425e7c98c50f52ca1b52d3735) values (1);
--#
-- source: t/mysqldump.test:576
create table t1(a varchar(30) primary key, b int not null);
--#
-- source: t/mysqldump.test:577
create table t2(a varchar(30) primary key, b int not null);
--#
-- source: t/mysqldump.test:578
create table t3(a varchar(30) primary key, b int not null);
--#
-- source: t/mysqldump.test:581
select '------ Testing with illegal table names ------' as test_sequence ;
--#
-- source: t/mysqldump.test:620
select '------ Testing with illegal database names ------' as test_sequence ;
--#
-- source: t/mysqldump.test:637
create table t1 (a int(10));
--#
-- source: t/mysqldump.test:638
create table t2 (pk int primary key auto_increment,
a int(10), b varchar(30), c datetime, d blob, e text);
--#
-- source: t/mysqldump.test:640
insert into t1 values (NULL), (10), (20);
--#
-- source: t/mysqldump.test:641
insert into t2 (a, b) values (NULL, NULL),(10, NULL),(NULL, "twenty"),(30, "thirty");
--#
-- source: t/mysqldump.test:650
create table t1 (a text character set utf8mb3, b text character set latin1);
--#
-- source: t/mysqldump.test:651
insert t1 values (0x4F736E616272C3BC636B, 0x4BF66C6E);
--#
-- source: t/mysqldump.test:671
create table `t1` (
    t1_name varchar(255) default null,
    t1_id int(10) unsigned not null auto_increment,
    key (t1_name),
    primary key (t1_id)
) auto_increment = 1000 default charset=latin1;
--#
-- source: t/mysqldump.test:678
insert into t1 (t1_name) values('bla');
--#
-- source: t/mysqldump.test:726
DROP TABLE IF EXISTS `t1`;
--#
-- source: t/mysqldump.test:727
CREATE TABLE `t1` (
  `a b` INT,
  `c"d` INT,
  `e``f` INT,
  PRIMARY KEY (`a b`, `c"d`, `e``f`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/mysqldump.test:733
insert into t1 values (0815, 4711, 2006);
--#
-- source: t/mysqldump.test:750
CREATE TABLE t2 (
  a varchar(30) default NULL,
  KEY a (a(5))
);
--#
-- source: t/mysqldump.test:755
INSERT INTO t2 VALUES ('alfred');
--#
-- source: t/mysqldump.test:756
INSERT INTO t2 VALUES ('angie');
--#
-- source: t/mysqldump.test:757
INSERT INTO t2 VALUES ('bingo');
--#
-- source: t/mysqldump.test:758
INSERT INTO t2 VALUES ('waffle');
--#
-- source: t/mysqldump.test:759
INSERT INTO t2 VALUES ('lemon');
--#
-- source: t/mysqldump.test:763
drop view v2;
--#
-- source: t/mysqldump.test:776
create table t2 (a int, b varchar(10), primary key(a));
--#
-- source: t/mysqldump.test:777
insert into t2 values (1, "on"), (2, "off"), (10, "pol"), (12, "meg");
--#
-- source: t/mysqldump.test:778
insert into t1 values (289), (298), (234), (456), (789);
--#
-- source: t/mysqldump.test:798
select * from t2 order by a;
--#
-- source: t/mysqldump.test:811
create view v2 (c, d) as select * from t1;
--#
-- source: t/mysqldump.test:846
INSERT INTO t1 VALUES ('\'');
--#
-- source: t/mysqldump.test:854
create table t1(a int, b int, c varchar(30));
--#
-- source: t/mysqldump.test:856
insert into t1 values(1, 2, "one"), (2, 4, "two"), (3, 6, "three");
--#
-- source: t/mysqldump.test:858
create view v3 as
select * from t1;
--#
-- source: t/mysqldump.test:861
create  view v1 as
select * from v3 where b in (1, 2, 3, 4, 5, 6, 7);
--#
-- source: t/mysqldump.test:864
create  view v2 as
select v3.a from v3, v1 where v1.a=v3.a and v3.b=3 limit 1;
--#
-- source: t/mysqldump.test:869
drop view v1, v2, v3;
--#
-- source: t/mysqldump.test:876
CREATE TABLE t1 (a int, b bigint default NULL);
--#
-- source: t/mysqldump.test:2226
CREATE TRIGGER trig1 BEFORE INSERT ON t2
  FOR EACH ROW BEGIN
    INSERT INTO t2 VALUES(1);
END;
|
DELIMITER ;|

DELIMITER;
--#
-- source: t/mysqldump_bug29998457.test:16
CREATE TABLE t1 (
pk INT,
v1 VARCHAR(255),
v2 VARCHAR(255),
v3 VARCHAR(255),
v4 VARCHAR(128),
v5 VARCHAR(64),
v6 VARCHAR(16),
v7 VARCHAR(16),
v8 VARCHAR(8),
v9 VARBINARY(32),
v10 VARBINARY(32));
--#
-- source: t/mysqldump_bug29998457.test:29
SELECT '12345678901234567890123456789012345678901234567890' INTO @s;
--#
-- source: t/mysqldump_bug29998457.test:31
SELECT CONCAT(@s, @s, @s, @s, @s) INTO @s1;
--#
-- source: t/mysqldump_bug29998457.test:33
INSERT INTO t1 VALUES (1, @s1, @s1, @s1, @s1, @s1, @s1, @s1, @s1, '','NULL');
--#
-- source: t/mysqldump_bug29998457.test:35
SELECT * FROM test_bug29998457.t1;
--#
-- source: t/mysqldump_bugs.test:15
CREATE TABLE `b28380961.p2` (a INT);
--#
-- source: t/mysqldump_bugs.test:16
INSERT INTO `b28380961.p2` VALUES (1),(2),(3),(4);
--#
-- source: t/mysqldump_bugs.test:31
DROP TABLE `b28380961.p2`;
--#
-- source: t/mysqldump_bugs.test:39
CREATE TABLE b28373001 (a INT);
--#
-- source: t/mysqldump_bugs.test:40
INSERT INTO b28373001 VALUES (1), (2), (3), (4);
--#
-- source: t/mysqldump_bugs.test:46
DROP TABLE b28373001;
--#
-- source: t/mysqldump_bugs.test:79
CREATE TABLE t1 (i int not null, j int);
--#
-- source: t/mysqldump_bugs.test:129
CREATE TABLE wl13292(a INT PRIMARY KEY);
--#
-- source: t/mysqldump_bugs.test:136
DROP TABLE wl13292;
--#
-- source: t/mysqldump_bugs.test:144
CREATE TABLE x1 (c0 BLOB AS ('a') VIRTUAL, c1 INT);
--#
-- source: t/mysqldump_bugs.test:145
INSERT INTO x1(c1) VALUES (1);
--#
-- source: t/mysqldump_bugs.test:146
CREATE TABLE x2 (c1 INT, c0 BLOB AS ('a') VIRTUAL);
--#
-- source: t/mysqldump_bugs.test:147
INSERT INTO x2(c1) VALUES (1);
--#
-- source: t/mysqldump_bugs.test:148
CREATE TABLE x3 (c0 BLOB AS ('a') VIRTUAL INVISIBLE, c1 INT);
--#
-- source: t/mysqldump_bugs.test:149
INSERT INTO x3(c1) VALUES (1);
--#
-- source: t/mysqldump_bugs.test:150
CREATE TABLE x4 (c1 INT, c0 BLOB AS ('a') VIRTUAL INVISIBLE);
--#
-- source: t/mysqldump_bugs.test:151
INSERT INTO x4(c1) VALUES (1);
--#
-- source: t/mysqldump_bugs.test:152
CREATE TABLE x5 (c0 BLOB AS ('a') STORED, c1 INT);
--#
-- source: t/mysqldump_bugs.test:153
INSERT INTO x5(c1) VALUES (1);
--#
-- source: t/mysqldump_bugs.test:154
CREATE TABLE x6 (c1 INT, c0 BLOB AS ('a') STORED);
--#
-- source: t/mysqldump_bugs.test:155
INSERT INTO x6(c1) VALUES (1);
--#
-- source: t/mysqldump_bugs.test:156
CREATE TABLE x7 (c0 BLOB AS ('a') STORED INVISIBLE, c1 INT);
--#
-- source: t/mysqldump_bugs.test:157
INSERT INTO x7(c1) VALUES (1);
--#
-- source: t/mysqldump_bugs.test:158
CREATE TABLE x8 (c1 INT, c0 BLOB AS ('a') STORED INVISIBLE);
--#
-- source: t/mysqldump_bugs.test:159
INSERT INTO x8(c1) VALUES (1);
--#
-- source: t/mysqldump_bugs.test:163
DROP TABLE x1,x2,x3,x4,x5,x6,x7,x8;
--#
-- source: t/mysqldump_bugs.test:178
CREATE TABLE t1 (c0 CHAR);
--#
-- source: t/mysqldump_bugs.test:185
DROP TABLE B35205310.t1;
--#
-- source: t/mysqldump_bugs.test:197
CREATE TABLE B38284832.foo (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `col1` INT UNSIGNED NOT NULL,
  `col2` INT UNSIGNED NOT NULL,
  `data` JSON DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_col1` (`col1`),
  KEY `idx_col2` (`col2`)
);
--#
-- source: t/mysqldump_bugs.test:207
INSERT INTO B38284832.foo (`col1`, `col2`, `data`)
  VALUES (111, 222, JSON_OBJECT('data', REPEAT('LotsOfData', 250000)));
--#
-- source: t/mysqldump_bugs.test:227
CREATE TABLE B37353658.t1 (a INT);
--#
-- source: t/mysqldump_bugs.test:228
INSERT INTO B37353658.t1 VALUES (1),(2),(3),(4);
--#
-- source: t/mysqldump_event_terminology.test:36
CREATE TABLE mysqldump_test_db.t1 (a INT);
--#
-- source: t/mysqldump_myisam.test:94
DROP TABLE IF EXISTS `test1`;
--#
-- source: t/mysqldump_myisam.test:95
CREATE TABLE `test1` (
  `a1` int(11) default NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/mysqldump_myisam.test:99
DROP TABLE IF EXISTS `test2`;
--#
-- source: t/mysqldump_myisam.test:100
CREATE TABLE `test2` (
  `a2` int(11) default NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/mysqldump_myisam.test:211
CREATE PROCEDURE simpleproc1 (OUT param1 INT)
BEGIN
  SELECT COUNT(*) INTO param1 FROM t1;
END//
DELIMITER ;//

DELIMITER;
--#
-- source: t/mysqldump_replica_terminology.test:43
INSERT INTO mysqldump_test_db.t1 VALUES (1);
--#
-- source: t/mysqldump_replica_terminology.test:140
INSERT INTO mysqldump_test_db.t1 VALUES (2);
--#
-- source: t/mysqldump_replica_terminology.test:399
INSERT INTO mysqldump_test_db.t1 VALUES (3);
--#
-- source: t/mysqldump_restore.test:47
CREATE TABLE t1 (a DECIMAL(64, 20));
--#
-- source: t/mysqldump_single_trans_min_privs.test:11
CREATE TABLE bug(n INT);
--#
-- source: t/mysqldump_single_trans_min_privs.test:14
INSERT INTO bug VALUES(10);
--#
-- source: t/mysqldump_single_trans_min_privs.test:15
INSERT INTO bug VALUES(20);
--#
-- source: t/mysqldump_single_trans_min_privs.test:16
INSERT INTO bug VALUES(30);
--#
-- source: t/mysqldump_users.test:21
CREATE TABLE wl15658_table(a INT);
--#
-- source: t/mysqldump_users.test:280
DROP TABLE wl15658_table;
--#
-- source: t/mysqlimport.test:7
CREATE TABLE b12688860_db.b12688860_tab (c1 INT);
--#
-- source: t/mysqlimport.test:18
SELECT * FROM b12688860_db.b12688860_tab;
--#
-- source: t/mysqlimport.test:19
DROP TABLE b12688860_db.b12688860_tab;
--#
-- source: t/mysqlimport.test:37
DROP TABLE mysql.test;
--#
-- source: t/mysqlimport.test:45
CREATE TABLE mysql.test(a INT PRIMARY KEY);
--#
-- source: t/mysqlimport.test:62
CREATE TABLE b34999015_db.`KEY` (`ID` INT NOT NULL, PRIMARY KEY (`ID`));
--#
-- source: t/mysqlimport.test:75
DROP TABLE b34999015_db.`KEY`;
--#
-- source: t/mysqltest.test:49
select otto from (select 1 as otto) as t1;
--#
-- source: t/mysqltest.test:70
select friedrich from (select 1 as otto) as t1;
--#
-- source: t/mysqltest.test:145
garbage ;
--#
-- source: t/mysqltest.test:185
drop table if exists t1 ;
--#
-- source: t/mysqltest.test:202
select 3 from t1 ;
--#
-- source: t/mysqltest.test:235
create table t1 ( f1 char(10));
--#
-- source: t/mysqltest.test:397
garbage;
--#
-- source: t/mysqltest.test:402
select 2;
--#
-- source: t/mysqltest.test:404
select 3;
--#
-- source: t/mysqltest.test:405
select 5;
--#
-- source: t/mysqltest.test:414
select 3 from t1;
--#
-- source: t/mysqltest.test:415
select 7;
--#
-- source: t/mysqltest.test:431
select 5 from t1;
--#
-- source: t/mysqltest.test:435
select "CASE" as "LOWER";
--#
-- source: t/mysqltest.test:439
select "xyz" as name union select "abc" as name order by name desc;
--#
-- source: t/mysqltest.test:717
DROP TABLE table_does_not_exist;
--#
-- source: t/mysqltest.test:766
most popular open
     source database;
--#
-- source: t/mysqltest.test:774
- most popular open
- source database;
--#
-- source: t/mysqltest.test:785
- source database;
--#
-- source: t/mysqltest.test:811
test -e "select 1";
--#
-- source: t/mysqltest.test:910
" | $MYSQL_TEST 2>&1

--error 1
--exec echo "let \$=hi;
--#
-- source: t/mysqltest.test:913
" | $MYSQL_TEST  2>&1

--error 1
--exec echo "let \$1 hi;
--#
-- source: t/mysqltest.test:922
" | $MYSQL_TEST  2>&1

--error 1
--exec echo "let \$ hi;
--#
-- source: t/mysqltest.test:925
" | $MYSQL_TEST  2>&1

--error 1
--exec echo "let =hi;
--#
-- source: t/mysqltest.test:928
" | $MYSQL_TEST  2>&1

--error 1
--exec echo "let hi;
--#
-- source: t/mysqltest.test:1049
" | $MYSQL_TEST 2>&1

# Fix win paths
--replace_result \\ /
# Source a nonexisting file
--error 1
--exec echo "source non_existingFile;
--#
-- source: t/mysqltest.test:1061
" | $MYSQL_TEST 2>&1
remove_file $MYSQLTEST_VARDIR/tmp/recursive.sql;

# Source a file with error
--exec echo "garbage ;
--#
-- source: t/mysqltest.test:1068
" | $MYSQL_TEST 2>&1

remove_file $MYSQLTEST_VARDIR/tmp/error.sql;

# Test execution of source in a while loop
--write_file $MYSQLTEST_VARDIR/tmp/sourced.inc
echo here is the sourced script;
EOF
--disable_query_log
let $outer= 2; # Number of outer loops
while ($outer)
{
  eval SELECT '$outer = outer loop variable after while' AS "";

  --source $MYSQLTEST_VARDIR/tmp/sourced.inc

  eval SELECT '$outer = outer loop variable before dec' AS "";
  dec $outer;
  eval SELECT '$outer = outer loop variable after dec' AS "";
}

# Test source in an if in a while which is false on 1st iteration
# Also test --error and --disable_abort_on_error in same context
let $outer= 2; # Number of outer loops
let $ifval= 0; # false 1st time
while ($outer)
{
  echo outer=$outer ifval=$ifval;

  if ($ifval) {
    --source $MYSQLTEST_VARDIR/tmp/sourced.inc
    --error ER_NO_SUCH_TABLE
    SELECT * from nowhere;
    --disable_abort_on_error ONCE
# Statement giving a different error, to make sure we don't mask it
    SELECT * FROM nowhere else;
  }
  dec $outer;
  inc $ifval;
}


# Test execution of source in a while loop
--disable_abort_on_error
# Sourcing of a file within while loop, sourced file will
# source other file
let $num= 9;
while ($num)
{
   SELECT 'In loop' AS "";
   --source $MYSQLTEST_VARDIR/tmp/sourced.inc
   dec $num;
}
--enable_abort_on_error
--enable_query_log

# Test source $variable/<filename>
--source $MYSQLTEST_VARDIR/tmp/sourced.inc

--remove_file $MYSQLTEST_VARDIR/tmp/sourced.inc

--write_file $MYSQLTEST_VARDIR/tmp/sourced.inc
echo "hello";
EOF

let $x= sourced;
source $MYSQLTEST_VARDIR/tmp/$x.inc;

let $x= $MYSQLTEST_VARDIR;
source $x/tmp/sourced.inc;

--remove_file $MYSQLTEST_VARDIR/tmp/sourced.inc


# ----------------------------------------------------------------------------
# Test sleep command
# ----------------------------------------------------------------------------

sleep 0.5;
sleep 1;

# Parameter from variable, legal and illegal
let $sleep_var= 0.1;
sleep $sleep_var;
let $sleep_var= 1;
--sleep $sleep_var

--write_file $MYSQL_TMP_DIR/sleep.inc
let $sleep_var= xyz;
--sleep $sleep_var
EOF
--error 1
--exec $MYSQL_TEST < $MYSQL_TMP_DIR/sleep.inc 2>&1
--remove_file $MYSQL_TMP_DIR/sleep.inc

# Missing parameter
--error 1
--exec echo "sleep ;
--#
-- source: t/mysqltest.test:1165
" | $MYSQL_TEST 2>&1

# Illegal parameter
--error 1
--exec echo "sleep abc;
--#
-- source: t/mysqltest.test:1169
" | $MYSQL_TEST 2>&1

# ----------------------------------------------------------------------------
# Test inc
# ----------------------------------------------------------------------------
let $i= 0;
inc $i;
echo $i;
let $i=100;
inc $i;
echo $i;
let $i= -100;
inc $i;
echo $i;

--error 1
--exec echo "inc;
--#
-- source: t/mysqltest.test:1185
" | $MYSQL_TEST 2>&1
--error 1
--exec echo "inc i;
--#
-- source: t/mysqltest.test:1195
" | $MYSQL_TEST 2>&1

inc $i; inc $i; inc $i; --echo $i
echo $i;


# ----------------------------------------------------------------------------
# Test dec
# ----------------------------------------------------------------------------

let $d= 0;
dec $d;
echo $d;
let $d=100;
dec $d;
echo $d;

--error 1
--exec echo "dec;
--#
-- source: t/mysqltest.test:1213
" | $MYSQL_TEST 2>&1
--error 1
--exec echo "dec i;
--#
-- source: t/mysqltest.test:1694
" | $MYSQL_TEST 2>&1
--error 1
--exec echo "};
--#
-- source: t/mysqltest.test:1696
" | $MYSQL_TEST 2>&1
--error 1
--exec echo "end;
--#
-- source: t/mysqltest.test:1698
" | $MYSQL_TEST 2>&1
--error 1
--exec echo "{;
--#
-- source: t/mysqltest.test:1700
" | $MYSQL_TEST 2>&1

--write_file $MYSQLTEST_VARDIR/tmp/mysqltest.sql
while (0)
echo hej;
EOF
--error 1
--exec $MYSQL_TEST < $MYSQLTEST_VARDIR/tmp/mysqltest.sql 2>&1
remove_file $MYSQLTEST_VARDIR/tmp/mysqltest.sql;

--write_file $MYSQLTEST_VARDIR/tmp/mysqltest.sql
while (0)
{echo hej;
EOF
--error 1
--exec $MYSQL_TEST < $MYSQLTEST_VARDIR/tmp/mysqltest.sql 2>&1
remove_file $MYSQLTEST_VARDIR/tmp/mysqltest.sql;

--write_file $MYSQLTEST_VARDIR/tmp/mysqltest.sql
while (0){
 echo hej;
EOF
--error 1
--exec $MYSQL_TEST < $MYSQLTEST_VARDIR/tmp/mysqltest.sql 2>&1

remove_file $MYSQLTEST_VARDIR/tmp/mysqltest.sql;

# ----------------------------------------------------------------------------
# Test error messages returned from comments starting with a command
# ----------------------------------------------------------------------------
--error 1
--exec echo "--if the other server is down" | $MYSQL_TEST 2>&1

--error 1
--exec echo "




--replace_result a b
select "a" as col1, "c" as col2;
--#
-- source: t/mysqltest.test:1743
select "a" as col1, "c" as col2;
--#
-- source: t/mysqltest.test:1918
failing_statement;
--#
-- source: t/mysqltest.test:1923
SELECT 1 as a;
--#
-- source: t/mysqltest.test:1929
select 1 as `a'b`, 2 as `a"b`;
--#
-- source: t/mysqltest.test:1932
select 'aaa\\','aa''a',"aa""a";
--#
-- source: t/mysqltest.test:1949
"Here comes a very very long message that
    - is longer then 80 characters    and
    - consists of several lines";
--#
-- source: t/mysqltest.test:1957
.      - is longer then 80 characters    and
              .      - consists of several lines;
--#
-- source: t/mysqltest.test:2065
select "at" as col1, "c" as col2;
--#
-- source: t/mysqltest.test:2068
select "at" as col1, "AT" as col2, "c" as col3;
--#
-- source: t/mysqltest.test:2071
select "a" as col1, "ct" as col2;
--#
-- source: t/mysqltest.test:2074
select "strawberry","blueberry","potato";
--#
-- source: t/mysqltest.test:2095
insert into t1 values (1,3);
--#
-- source: t/mysqltest.test:2096
insert into t1 values (2,4);
--#
-- source: t/mysqltest.test:2112
select "a is a and less is more" as txt;
--#
-- source: t/mysqltest.test:2121
create table t2 ( a char(10));
--#
-- source: t/mysqltest.test:2135
insert into t1 values ("Abcd");
--#
-- source: t/mysqltest.test:2221
remove_files_wildcard non_existing_dir *;
--#
-- source: t/mysqltest.test:2224
remove_files_wildcard non_existing_dir non_existing_file;
--#
-- source: t/mysqltest.test:2931
//
delimiter ;
--#
-- source: t/mysqltest.test:3009
SELECT "bla bla file" as x;
--#
-- source: t/mysqltest.test:3027
SELECT 'c:\\a.txt' AS col;
--#
-- source: t/mysqltest.test:3095
select "a" as a;
--#
-- source: t/mysqltest.test:3264
SELECT 100 +   1 AS result;
--#
-- source: t/mysqltest.test:3284
SELECT 100   + 1 AS res1, 'ABC' AS res2;
--#
-- source: t/mysqltest.test:3292
SELECT 1 /*!,"\'" */;
--#
-- source: t/mysqltest.test:3300
SELECT 100 +   fail */ 1 AS result;
--#
-- source: t/mysqltest.test:3305
INSERT INTO t1 values (1),(5),(10)  ;
--#
-- source: t/mysqltest.test:3311
SELECT COUNT(*) FROM INFORMATION_SCHEMA.INNODB_TEMP_TABLE_INFO;
--#
-- source: t/mysqltest.test:3314
CREATE /*! TEMPORARY */ TABLE t1   (a INT) CHARSET utf8mb4;
--#
-- source: t/mysqltest.test:3325
SELECT 1 AS res;
--#
-- source: t/mysqltest.test:3873
CREATE TABLE t1(f FLOAT, k DOUBLE);
--#
-- source: t/mysqltest.test:3874
INSERT INTO t1 VALUES(124.7892,1.23456e200);
--#
-- source: t/mysqltest.test:3875
INSERT INTO t1 VALUES(6.9999999,1.000000000);
--#
-- source: t/mysqltest.test:3876
INSERT INTO t1 VALUES(12900.019,37489e-12);
--#
-- source: t/mysqltest.test:3886
SELECT 'aaaa(12.123484502750487)';
--#
-- source: t/mysqltest.test:3891
SELECT 19.955934879;
--#
-- source: t/mysqltest.test:4208
SELECT "this will not be executed" AS not_executed;
--#
-- source: t/mysqltest.test:4210
SELECT "this will be executed" AS executed;
--#
-- source: t/mysqltest.test:4323
CREATE TABLE t1 (
  c1 INT NOT NULL PRIMARY KEY, 
  c2 VARCHAR(2), 
  c3 SMALLINT, 
  c4 SMALLINT
);
--#
-- source: t/mysqltest.test:4347
INSERT INTO t1 VALUES (1, 'aaaaa', 32768, 1/0);
--#
-- source: t/mysqltest.test:4353
INSERT INTO t1 VALUES (2, 'aaaaa',32768, 1/0);
--#
-- source: t/mysqltest.test:4359
INSERT INTO t1 VALUES (3, 'aaaaa', 32768, 1/0);
--#
-- source: t/mysqltest.test:4370
INSERT INTO t1 VALUES (4, 'aaaaa',32768, 1/0);
--#
-- source: t/mysqltest.test:4380
INSERT INTO t1 VALUES (5, 'aaaaa',32768, 1/0);
--#
-- source: t/mysqltest.test:4387
INSERT INTO t1 VALUES (6, 'aaaaa',32768, 1/0);
--#
-- source: t/mysqltest.test:4394
INSERT INTO t1 VALUES (7, 'aaaaa',32768, 1/0);
--#
-- source: t/mysqltest.test:4401
INSERT INTO t1 VALUES (8, 'aaaaa',32768, 1/0);
--#
-- source: t/mysqltest.test:4408
INSERT INTO t1 VALUES (9, 'aaaaa',32768, 1/0);
--#
-- source: t/mysqltest.test:4415
INSERT INTO t1 VALUES (10, 'aaaaa',32768, 1/0);
--#
-- source: t/mysqltest.test:4421
INSERT INTO t1 VALUES (11, 'aaaaa',32768, 1/0);
--#
-- source: t/mysqltest.test:4428
INSERT INTO t1 VALUES (12, 'aaaaa',32768, 1/0);
--#
-- source: t/mysqltest.test:4436
INSERT INTO t1 VALUES (13, 'aaaaa',32768, 1/0);
--#
-- source: t/mysqltest.test:4443
INSERT INTO t1 VALUES (14, 'aaaaa',32768, 1/0);
--#
-- source: t/mysqltest.test:4449
INSERT INTO t1 VALUES (15, 'aaaaa',32768, 1/0);
--#
-- source: t/mysqltest.test:4456
INSERT INTO t1 VALUES (16, 'aaaaa',32768, 1/0);
--#
-- source: t/mysqltest.test:4462
INSERT INTO t1 VALUES (17, 'aaaaa',32768, 1/0);
--#
-- source: t/mysqltest.test:4467
INSERT INTO t1 VALUES (18, 'aaaaa',32768, 1/0);
--#
-- source: t/mysqltest.test:4473
INSERT INTO t1 VALUES (19, 'aaaaa',32768, 1/0);
--#
-- source: t/mysqltest.test:4477
INSERT INTO t1 VALUES (20, 'aaaaa',32768, 1/0);
--#
-- source: t/mysqltest.test:4651
INSERT INTO t1 VALUES (1, 'aaaa', 32768, 1/0);
--#
-- source: t/mysqltest.test:4740
SELECT 'b-','ab';
--#
-- source: t/mysqltest.test:4742
SELECT "$,*,." as escape_chars;
--#
-- source: t/mysqltest.test:4746
SELECT "(";
--#
-- source: t/mysqltest.test:4749
SELECT "[";
--#
-- source: t/mysqltest.test:4754
SELECT 0x00, 0xff;
--#
-- source: t/mysqltest.test:4760
SELECT 0x00;
--#
-- source: t/mysqltest.test:4764
SELECT "[ MY-012345 ]" as err;
--#
-- source: t/mysqltest.test:4768
SELECT CONCAT('winpath','\\');
--#
-- source: t/mysqltest.test:4772
SELECT "mtr";
--#
-- source: t/mysqltest.test:4784
SELECT "abc", "abd";
--#
-- source: t/mysqltest.test:4790
SELECT "many words form a sentence" as text;
--#
-- source: t/mysqltest.test:4797
SELECT "absolute", "accent";
--#
-- source: t/mysqltest.test:4801
SELECT 1 as num, "abc" as lc, "ABC" as uc;
--#
-- source: t/mysqltest.test:4804
SELECT 'a' as letter, 0x00 as nullchar, 0xff as nonprintable;
--#
-- source: t/mysqltest.test:4842
CREATE TABLE t1(col1 INT, col2 INT, col3 INT);
--#
-- source: t/mysqltest.test:4843
INSERT INTO t1 VALUES(1, RAND(), 4);
--#
-- source: t/mysqltest.test:4844
INSERT INTO t1 VALUES(2, RAND(), 5);
--#
-- source: t/mysqltest.test:4845
INSERT INTO t1 VALUES(3, RAND(), 6);
--#
-- source: t/mysqltest.test:4847
CREATE TABLE t2(col1 INT, col2 INT, col3 INT);
--#
-- source: t/mysqltest.test:4848
INSERT INTO t2 VALUES(1, RAND(), 4);
--#
-- source: t/mysqltest.test:4849
INSERT INTO t2 VALUES(2, RAND(), 5);
--#
-- source: t/mysqltest.test:4850
INSERT INTO t2 VALUES(3, RAND(), 6);
--#
-- source: t/mysqltest.test:4872
SELECT "abc 456.27" as c1;
--#
-- source: t/mysqltest.test:4909
assert(1);
--#
-- source: t/mysqltest.test:4917
CREATE TABLE t1 (i int primary key not null);
--#
-- source: t/mysqltest.test:4918
INSERT INTO t1 values(3);
--#
-- source: t/mysqltest.test:4919
assert(`select count(*) from t1`);
--#
-- source: t/mysqltest.test:4920
assert(! `select count(*) from t1 where i = 4`);
--#
-- source: t/mysqltest.test:4930
assert(3);
--#
-- source: t/mysqltest.test:4947
assert(0);
--#
-- source: t/mysqltest_json.test:41
["Afghanistan", "Bangladesh", "Cambodia"],
  ["Albania", "Belgium", "Cyprus"],
  ["Argentina", "Bolivia", "Colombia"],
  ["Angola", "Burundi", "Cameroon"]
];
--#
-- source: t/mysqltest_json.test:98
"author": "Kerstin Ekman",
    "title": "Grand final i skojarbranschen"
  },
  {
    "author": "Bjarne Stroustrup",
    "title": "The C++ Programming Language"
  },
  {
    "author": "Pelle Holmberg and Hans Marklund",
    "title": "Nya svampboken"
  }
];
--#
-- source: t/mysqltest_json.test:128
"name": "Apple",
    "fruit_color": "red",
    "flower_color": "white"
  },
  {
    "name": "Tussilago",
    "flower_color": "yellow"
  },
  {
    "name": "Chanterelle",
    "fruit_color": "yellow"
  }
];
--#
-- source: t/mysqltest_json.test:199
"first": "Ain't Talkin'",
  "second": "Don't Think Twice, It's All Right",
  "third": "It Ain't Me, Babe",
  "fourth": "Rollin' and Tumblin'",
  "fifth": "Where are you?"
};
--#
-- source: t/negation_elimination.test:10
insert into t1 values (NULL), (0), (1), (2), (3), (4), (5), (6), (7), (8), (9),
(10), (11), (12), (13), (14), (15), (16), (17), (18), (19);
--#
-- source: t/negation_elimination.test:15
explain select * from t1 where not(not(a));
--#
-- source: t/negation_elimination.test:16
select * from t1 where not(not(a));
--#
-- source: t/negation_elimination.test:17
explain select * from t1 where not(not(not(a > 10)));
--#
-- source: t/negation_elimination.test:18
select * from t1 where not(not(not(a > 10)));
--#
-- source: t/negation_elimination.test:19
explain select * from t1 where not(not(not(a < 5) and not(a > 10)));
--#
-- source: t/negation_elimination.test:20
select * from t1 where not(not(not(a < 5) and not(a > 10)));
--#
-- source: t/negation_elimination.test:21
explain select * from t1 where not(a = 10);
--#
-- source: t/negation_elimination.test:22
select * from t1 where not(a = 10);
--#
-- source: t/negation_elimination.test:23
explain select * from t1 where not(a != 10);
--#
-- source: t/negation_elimination.test:24
select * from t1 where not(a != 1);
--#
-- source: t/negation_elimination.test:25
explain select * from t1 where not(a < 10);
--#
-- source: t/negation_elimination.test:26
select * from t1 where not(a < 10);
--#
-- source: t/negation_elimination.test:27
explain select * from t1 where not(a >= 10);
--#
-- source: t/negation_elimination.test:28
select * from t1 where not(a >= 10);
--#
-- source: t/negation_elimination.test:29
explain select * from t1 where not(a > 10);
--#
-- source: t/negation_elimination.test:30
select * from t1 where not(a > 10);
--#
-- source: t/negation_elimination.test:31
explain select * from t1 where not(a <= 10);
--#
-- source: t/negation_elimination.test:32
select * from t1 where not(a <= 10);
--#
-- source: t/negation_elimination.test:33
explain select * from t1 where not(a is null);
--#
-- source: t/negation_elimination.test:34
select * from t1 where not(a is null);
--#
-- source: t/negation_elimination.test:35
explain select * from t1 where not(a is not null);
--#
-- source: t/negation_elimination.test:36
select * from t1 where not(a is not null);
--#
-- source: t/negation_elimination.test:37
explain select * from t1 where not(a < 5 or a > 15);
--#
-- source: t/negation_elimination.test:38
select * from t1 where not(a < 5 or a > 15);
--#
-- source: t/negation_elimination.test:39
explain select * from t1 where not(a < 15 and a > 5);
--#
-- source: t/negation_elimination.test:40
select * from t1 where not(a < 15 and a > 5);
--#
-- source: t/negation_elimination.test:42
explain select * from t1 where a = 2 or not(a < 10);
--#
-- source: t/negation_elimination.test:43
select * from t1 where a = 2 or not(a < 10);
--#
-- source: t/negation_elimination.test:44
explain select * from t1 where a > 5 and not(a > 10);
--#
-- source: t/negation_elimination.test:45
select * from t1 where a > 5 and not(a > 10);
--#
-- source: t/negation_elimination.test:46
explain select * from t1 where a > 5 xor a < 10;
--#
-- source: t/negation_elimination.test:47
select * from t1 where a > 5 xor a < 10;
--#
-- source: t/negation_elimination.test:49
explain select * from t1 where a = 2 or not(a < 5 or a > 15);
--#
-- source: t/negation_elimination.test:50
select * from t1 where a = 2 or not(a < 5 or a > 15);
--#
-- source: t/negation_elimination.test:51
explain select * from t1 where a = 7 or not(a < 15 and a > 5);
--#
-- source: t/negation_elimination.test:52
select * from t1 where a = 7 or not(a < 15 and a > 5);
--#
-- source: t/negation_elimination.test:54
explain select * from t1 where NULL or not(a < 15 and a > 5);
--#
-- source: t/negation_elimination.test:55
select * from t1 where NULL or not(a < 15 and a > 5);
--#
-- source: t/negation_elimination.test:56
explain select * from t1 where not(NULL and a > 5);
--#
-- source: t/negation_elimination.test:57
select * from t1 where not(NULL and a > 5);
--#
-- source: t/negation_elimination.test:58
explain select * from t1 where not(NULL or a);
--#
-- source: t/negation_elimination.test:59
select * from t1 where not(NULL or a);
--#
-- source: t/negation_elimination.test:60
explain select * from t1 where not(NULL and a);
--#
-- source: t/negation_elimination.test:61
select * from t1 where not(NULL and a);
--#
-- source: t/negation_elimination.test:63
explain select * from t1 where not((a < 5 or a < 10) and (not(a > 16) or a > 17));
--#
-- source: t/negation_elimination.test:64
select * from t1 where not((a < 5 or a < 10) and (not(a > 16) or a > 17));
--#
-- source: t/negation_elimination.test:65
explain select * from t1 where not((a < 5 and a < 10) and (not(a > 16) or a > 17));
--#
-- source: t/negation_elimination.test:66
select * from t1 where not((a < 5 and a < 10) and (not(a > 16) or a > 17));
--#
-- source: t/negation_elimination.test:67
explain select * from t1 where ((a between 5 and 15) and (not(a like 10)));
--#
-- source: t/negation_elimination.test:68
select * from t1 where ((a between 5 and 15) and (not(a like 10)));
--#
-- source: t/negation_elimination.test:73
SELECT * FROM t1 WHERE ((a > 5) XOR (a > 7));
--#
-- source: t/negation_elimination.test:76
SELECT * FROM t1 WHERE ((NOT (a > 5)) XOR (a > 7));
--#
-- source: t/negation_elimination.test:77
SELECT * FROM t1 WHERE ((a > 5) XOR (NOT (a > 7)));
--#
-- source: t/negation_elimination.test:78
SELECT * FROM t1 WHERE NOT ((a > 5) XOR (a > 7));
--#
-- source: t/negation_elimination.test:81
SELECT * FROM t1 WHERE NOT ((NOT (a > 5)) XOR (a > 7));
--#
-- source: t/negation_elimination.test:82
SELECT * FROM t1 WHERE NOT ((a > 5) XOR (NOT (a > 7)));
--#
-- source: t/negation_elimination.test:85
SELECT * FROM t1 WHERE NOT ((NOT (a > 5)) XOR (NOT (a > 7)));
--#
-- source: t/negation_elimination.test:88
SELECT * FROM t1 WHERE (NULL XOR (a > 7));
--#
-- source: t/negation_elimination.test:89
SELECT * FROM t1 WHERE NOT (NULL XOR (a > 7));
--#
-- source: t/negation_elimination.test:92
EXPLAIN SELECT * FROM t1 WHERE NOT ((NOT a) XOR (a));
--#
-- source: t/negation_elimination.test:95
EXPLAIN SELECT * FROM t1 WHERE NOT (a XOR (NOT a));
--#
-- source: t/negation_elimination.test:99
delete from t1 where a > 3;
--#
-- source: t/negation_elimination.test:100
select a, not(not(a)) from t1;
--#
-- source: t/negation_elimination.test:103
explain select a, not(not(a)), not(a <= 2 and not(a)), not(a not like "1"), not (a not in (1,2)), not(a != 2) from t1 where not(not(a)) having not(not(a));
--#
-- source: t/no-threads.test:6
select 1+1;
--#
-- source: t/no-threads.test:7
select 1+2;
--#
-- source: t/no-threads.test:15
select @@session.thread_handling;
--#
-- source: t/no_binlog.test:13
SELECT @@GLOBAL.log_bin;
--#
-- source: t/no_binlog.test:14
SELECT @@GLOBAL.log_replica_updates;
--#
-- source: t/no_binlog_gtid_mode_on.test:45
CREATE TABLE t1( i INT) engine=INNODB;
--#
-- source: t/no_binlog_gtid_mode_on.test:51
SELECT GTID_EXECUTED_FROM_TABLE();
--#
-- source: t/no_binlog_gtid_mode_on.test:57
INSERT INTO t1 VALUES (12);
--#
-- source: t/no_binlog_gtid_mode_on.test:81
UPDATE t1 SET i=13 WHERE i=12;
--#
-- source: t/no_binlog_gtid_mode_on.test:105
ALTER TABLE t1 ADD COLUMN other_column INT;
--#
-- source: t/no_binlog_gtid_mode_on.test:117
CREATE INDEX t_index ON t1(i);
--#
-- source: t/no_binlog_gtid_mode_on.test:129
DROP INDEX t_index ON t1;
--#
-- source: t/no_binlog_gtid_mode_on.test:165
CREATE TEMPORARY TABLE t1(i INT);
--#
-- source: t/no_binlog_gtid_mode_on.test:189
CREATE VIEW v1 as SELECT 1;
--#
-- source: t/no_binlog_gtid_mode_on.test:309
CREATE TABLE t1(dt DATETIME) engine=INNODB;
--#
-- source: t/no_binlog_gtid_mode_on.test:313
INSERT INTO t1 VALUES (CONVERT_TZ('2015-07-01 01:00:00', 'UTC', 'No-such-time-zone'));
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:48
CREATE TABLE t1 (a int) ENGINE=MyISAM;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:51
CREATE TABLE t5 (a int) ENGINE=InnoDB;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:91
DROP TABLE t1, t5;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:117
CREATE TEMPORARY TABLE tmp1 (a int);
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:154
SELECT user FROM mysql.user where user='u1';
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:167
SELECT user, column_name, column_priv FROM mysql.columns_priv;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts_anonymous.test:41
CREATE TABLE t2 (a int) ENGINE=InnoDB;
--#
-- source: t/no_binlog_gtid_next_temporary_table.test:54
CREATE TEMPORARY TABLE Temp1 SELECT RAND();
--#
-- source: t/no_binlog_gtid_next_temporary_table.test:59
CREATE TEMPORARY TABLE Temp2(c1 INT);
--#
-- source: t/no_binlog_gtid_next_temporary_table.test:64
CREATE TEMPORARY TABLE Temp3 LIKE Temp2;
--#
-- source: t/no_engine_substitution.test:9
SELECT @@disabled_storage_engines;
--#
-- source: t/no_engine_substitution.test:19
CREATE TABLE t1(c1 INT) ENGINE= MyISAM;
--#
-- source: t/no_engine_substitution.test:24
CREATE TABLE t2(c1 INT) ENGINE= InnoDB;
--#
-- source: t/no_engine_substitution.test:27
CREATE TEMPORARY TABLE t2(c1 INT) ENGINE= InnoDB;
--#
-- source: t/no_engine_substitution.test:33
CREATE TABLE t2 (c1 INT) ENGINE=MYISAM;
--#
-- source: t/no_engine_substitution.test:51
CREATE TABLE t2(c1 INT) ENGINE= MyISAM;
--#
-- source: t/no_engine_substitution.test:78
CREATE TABLE t1(a int) ENGINE=EXAMPLE;
--#
-- source: t/no_engine_substitution.test:95
CREATE TEMPORARY TABLE t4(c1 INT) ENGINE= MyISAM;
--#
-- source: t/no_engine_substitution.test:98
CREATE TABLE t5 (c1 INT) ENGINE= ARCHIVE;
--#
-- source: t/non_table_atomic_ddl.test:152
DROP TRIGGER trig2;
--#
-- source: t/non_table_atomic_ddl.test:260
CREATE VIEW v2 AS SELECT * FROM v1;
--#
-- source: t/non_table_atomic_ddl.test:348
CREATE VIEW v3 AS SELECT 1;
--#
-- source: t/non_table_atomic_ddl.test:349
CREATE VIEW v4 AS SELECT 1;
--#
-- source: t/non_table_atomic_ddl.test:352
DROP VIEW t1, v3, v4;
--#
-- source: t/non_table_atomic_ddl.test:358
DROP VIEW IF EXISTS v3, v4, v5;
--#
-- source: t/non_table_atomic_ddl.test:389
CREATE VIEW v1 AS SELECT 2 as f2;
--#
-- source: t/non_table_atomic_ddl.test:390
CREATE VIEW v2 AS SELECT f() as f1, v1.f2 FROM v1;
--#
-- source: t/nth.test:6
SELECT NTH_VALUE(6,1)    OVER ();
--#
-- source: t/nth.test:7
SELECT NTH_VALUE(NULL,1) OVER ();
--#
-- source: t/nth.test:8
SELECT NTH_VALUE(6,2)    OVER ();
--#
-- source: t/nth.test:9
SELECT NTH_VALUE(6,1)    OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/nth.test:10
SELECT NTH_VALUE(NULL,1) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/nth.test:11
SELECT NTH_VALUE(6,2)    OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/nth.test:13
CREATE TABLE t1 (d DOUBLE, id INT, sex CHAR(1));
--#
-- source: t/nth.test:14
INSERT INTO t1 VALUES (1.0, 1, 'M'),
                      (2.0, 2, 'F'),
                      (3.0, 3, 'F'),
                      (4.0, 4, 'F'),
                      (5.0, 5, 'M'),
                      (NULL, NULL, 'M'),
                      (10.0, 10, NULL),
                      (10.0, 10, NULL),
                      (11.0, 11, NULL);
--#
-- source: t/nth.test:31
SELECT id, sex, NTH_VALUE(id, 1.2) OVER () FROM t1;
--#
-- source: t/nth.test:33
SELECT id, sex, NTH_VALUE(id, 'a') OVER () FROM t1;
--#
-- source: t/nth.test:35
SELECT id, sex, NTH_VALUE(id, -3) OVER () le1 FROM t1;
--#
-- source: t/nth.test:38
SELECT id, sex, NTH_VALUE(id, NULL) OVER () FROM t1;
--#
-- source: t/nth.test:39
SELECT id, sex, NTH_VALUE(id, @oijlkjlkjxozijqlj) OVER () FROM t1;
--#
-- source: t/nth.test:67
SELECT id, sex, NTH_VALUE(id, 1) OVER () FROM t1;
--#
-- source: t/nth.test:68
SELECT id, sex, NTH_VALUE(id, 3) OVER () FROM t1;
--#
-- source: t/nth.test:70
SELECT id, sex, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (PARTITION BY sex ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING);
--#
-- source: t/nth.test:71
SELECT id, sex, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (PARTITION BY id ORDER BY sex ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING);
--#
-- source: t/nth.test:74
SELECT id, sex, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY ID ROWS UNBOUNDED PRECEDING);
--#
-- source: t/nth.test:75
SELECT id, sex, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY ID RANGE UNBOUNDED PRECEDING);
--#
-- source: t/nth.test:79
SELECT d, SUM(d) OVER w, sex, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY D ROWS 2 PRECEDING);
--#
-- source: t/nth.test:80
SELECT d, SUM(d) OVER w, sex, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY D RANGE 2 PRECEDING);
--#
-- source: t/nth.test:82
SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D ROWS 2 PRECEDING);
--#
-- source: t/nth.test:83
SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D ASC ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/nth.test:84
SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D ASC ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/nth.test:86
SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D RANGE 2 PRECEDING);
--#
-- source: t/nth.test:87
SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/nth.test:88
SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/nth.test:91
SELECT d, SUM(d) OVER w, sex, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY D DESC ROWS 2 PRECEDING);
--#
-- source: t/nth.test:92
SELECT d, SUM(d) OVER w, sex, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY D DESC RANGE 2 PRECEDING);
--#
-- source: t/nth.test:94
SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D DESC ROWS 2 PRECEDING);
--#
-- source: t/nth.test:95
SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D DESC ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/nth.test:96
SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D DESC ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/nth.test:98
SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D DESC RANGE 2 PRECEDING);
--#
-- source: t/nth.test:99
SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D DESC RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/nth.test:100
SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D DESC RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/nth.test:104
SELECT id, sex, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY id);
--#
-- source: t/nth.test:109
SELECT id, sex, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY ID ROWS 2 PRECEDING);
--#
-- source: t/nth.test:110
SELECT id, sex, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY ID RANGE 2 PRECEDING);
--#
-- source: t/nth.test:112
SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID ROWS 2 PRECEDING);
--#
-- source: t/nth.test:113
SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID ASC ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/nth.test:114
SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID ASC ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/nth.test:116
SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID RANGE 2 PRECEDING);
--#
-- source: t/nth.test:117
SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/nth.test:118
SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/nth.test:121
SELECT id, sex, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY ID DESC ROWS 2 PRECEDING);
--#
-- source: t/nth.test:122
SELECT id, sex, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY ID DESC RANGE 2 PRECEDING);
--#
-- source: t/nth.test:124
SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID DESC ROWS 2 PRECEDING);
--#
-- source: t/nth.test:125
SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID DESC ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/nth.test:126
SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID DESC ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/nth.test:128
SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID DESC RANGE 2 PRECEDING);
--#
-- source: t/nth.test:129
SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID DESC RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/nth.test:130
SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID DESC RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/nth.test:133
SELECT id, COUNT(*) OVER w,
       NTH_VALUE(id, 3) OVER w,
       FIRST_VALUE(id) OVER w,
       NTH_VALUE(id, 1) OVER w,
       NTH_VALUE(id, 2) OVER w FROM t1
  WINDOW w AS (ORDER BY id ASC ROWS BETWEEN 2 PRECEDING AND CURRENT ROW);
--#
-- source: t/nth.test:141
SELECT id, SUM(d) OVER w, COUNT(*) OVER w,
       NTH_VALUE(id, 3) OVER w,
       FIRST_VALUE(id) OVER w,
       NTH_VALUE(id, 1) OVER w,
       NTH_VALUE(id, 2) OVER w FROM t1
  WINDOW w AS (ORDER BY id ASC ROWS BETWEEN 2 PRECEDING AND CURRENT ROW);
--#
-- source: t/nth.test:182
SELECT dt, NTH_VALUE(dt, 3) OVER w1 nth,
           CAST(NTH_VALUE(ge, 3) OVER w1 AS JSON) ge
    FROM test WHERE `pk` = 2 WINDOW w1 AS ();
--#
-- source: t/nth.test:186
SELECT dt, NTH_VALUE(dt, 3) OVER w1 nth,
           CAST(NTH_VALUE(ge, 3) OVER w1 AS JSON) ge
    FROM test WHERE `pk` > 3 WINDOW w1 AS ();
--#
-- source: t/nth.test:190
SELECT dt, NTH_VALUE(CAST(dt AS TIME), 3) OVER w1
    FROM test WHERE `pk` > 3 WINDOW w1 AS ();
--#
-- source: t/nth.test:202
SELECT SUM(c/d), NTH_VALUE(SUM(c/d),1) OVER (ORDER BY a)  FROM t GROUP BY a,b;
--#
-- source: t/nth.test:203
SELECT NTH_VALUE(SUM(c/d), 3) OVER (ORDER BY a)  FROM t GROUP BY a,b;
--#
-- source: t/nth.test:204
SELECT 1+NTH_VALUE(SUM(c/d), 1) OVER (ORDER BY a)  FROM t GROUP BY a,b;
--#
-- source: t/nth.test:205
SELECT ROW_NUMBER() OVER () rn,
       1+NTH_VALUE(SUM(c/d), 1) OVER (ORDER BY a) plus_fv,
       1+NTH_VALUE(SUM(c/d), 2) OVER (ORDER BY a) plus_lv FROM t GROUP BY a,b;
--#
-- source: t/nth.test:215
SELECT ((MAKETIME(((QUARTER('| !*c>*{/'))<=>
               (NTH_VALUE(JSON_OBJECTAGG('key4',0x067c13d0d0d7d8c8d768aef7)
                    ,1)OVER())),'9236-05-27',0xe2a7d4))^(0x1109));
--#
-- source: t/nth.test:218
SELECT ((NTH_VALUE(JSON_MERGE_PATCH(1.755913e+308,'{ }'),246)OVER())<=(1));
--#
-- source: t/nth.test:220
SELECT ((NTH_VALUE(JSON_MERGE_PATCH(1.755913e+308,'{ }'),1)OVER())<=(1));
--#
-- source: t/nth.test:221
SELECT ((QUOTE(JSON_KEYS(NTH_VALUE(JSON_KEYS(EXP(-15676),ABS('d0')),
                          162)OVER())))>=(CONNECTION_ID()));
--#
-- source: t/nth.test:224
SELECT ((QUOTE(JSON_KEYS(NTH_VALUE(JSON_KEYS(EXP(-15676),ABS('d0')),
                          1)OVER())))>=(CONNECTION_ID()));
--#
-- source: t/nth.test:226
SELECT JSON_LENGTH(NTH_VALUE(JSON_OBJECTAGG('key2','*B'),172)OVER());
--#
-- source: t/nth.test:227
SELECT JSON_LENGTH(NTH_VALUE(JSON_OBJECTAGG('key2','*B'),1)OVER());
--#
-- source: t/null.test:10
select null,isnull(null),isnull(1/0),isnull(1/0 = null),ifnull(null,1),ifnull(null,"TRUE"),ifnull("TRUE","ERROR"),1/0 is null,1 is not null;
--#
-- source: t/null.test:11
explain select null,isnull(null),isnull(1/0),isnull(1/0 = null),ifnull(null,1),ifnull(null,"TRUE"),ifnull("TRUE","ERROR"),1/0 is null,1 is not null;
--#
-- source: t/null.test:12
select 1 | NULL,1 & NULL,1+NULL,1-NULL;
--#
-- source: t/null.test:13
select NULL=NULL,NULL<>NULL,IFNULL(NULL,1.1)+0,IFNULL(NULL,1) | 0;
--#
-- source: t/null.test:14
select strcmp("a",NULL),(1<NULL)+0.0,NULL regexp "a",null like "a%","a%" like null;
--#
-- source: t/null.test:15
select concat("a",NULL),replace(NULL,"a","b"),replace("string","i",NULL),replace("string",NULL,"i"),insert("abc",1,1,NULL),left(NULL,1);
--#
-- source: t/null.test:16
select repeat("a",0),repeat("ab",5+5),repeat("ab",-1),reverse(NULL);
--#
-- source: t/null.test:17
select field(NULL,"a","b","c");
--#
-- source: t/null.test:18
select 2 between null and 1,2 between 3 AND NULL,NULL between 1 and 2,2 between NULL and 3, 2 between 1 AND null;
--#
-- source: t/null.test:19
explain select 2 between null and 1,2 between 3 AND NULL,NULL between 1 and 2,2 between NULL and 3, 2 between 1 AND null;
--#
-- source: t/null.test:20
SELECT NULL AND NULL, 1 AND NULL, NULL AND 1, NULL OR NULL, 0 OR NULL, NULL OR 0;
--#
-- source: t/null.test:21
SELECT (NULL OR NULL) IS NULL;
--#
-- source: t/null.test:22
select NULL AND 0, 0 and NULL;
--#
-- source: t/null.test:23
select inet_ntoa(null),inet_aton(null);
--#
-- source: t/null.test:24
explain select inet_ntoa(null),inet_aton(null);
--#
-- source: t/null.test:25
select inet6_ntoa(null),inet6_aton(null);
--#
-- source: t/null.test:26
explain select inet6_ntoa(null), inet6_aton(null);
--#
-- source: t/null.test:30
select * from t1 where x != 0;
--#
-- source: t/null.test:37
CREATE TABLE t1 (
  indexed_field int default NULL,
  KEY indexed_field (indexed_field)
);
--#
-- source: t/null.test:42
SELECT * FROM t1 WHERE indexed_field=NULL;
--#
-- source: t/null.test:43
SELECT * FROM t1 WHERE indexed_field IS NULL;
--#
-- source: t/null.test:44
SELECT * FROM t1 WHERE indexed_field<=>NULL;
--#
-- source: t/null.test:51
insert into t1 values(20,null);
--#
-- source: t/null.test:52
select t2.b, ifnull(t2.b,"this is null") from t1 as t2 left join t1 as t3 on
t2.b=t3.a;
--#
-- source: t/null.test:54
select t2.b, ifnull(t2.b,"this is null") from t1 as t2 left join t1 as t3 on
t2.b=t3.a order by 1;
--#
-- source: t/null.test:56
insert into t1 values(10,null);
--#
-- source: t/null.test:65
CREATE TABLE t1 (a varchar(16) NOT NULL default '', b smallint(6) NOT NULL default 0, c datetime NOT NULL default '0000-00-00 00:00:00', d smallint(6) NOT NULL default 0);
--#
-- source: t/null.test:66
INSERT INTO t1 SET a = "", d= "2003-01-14 03:54:55";
--#
-- source: t/null.test:67
UPDATE t1 SET d=1/NULL;
--#
-- source: t/null.test:68
UPDATE t1 SET d=NULL;
--#
-- source: t/null.test:70
INSERT INTO t1 (a) values (null);
--#
-- source: t/null.test:72
INSERT INTO t1 (a) values (1/null);
--#
-- source: t/null.test:73
INSERT INTO t1 (a) values (null),(null);
--#
-- source: t/null.test:75
INSERT INTO t1 (b) values (null);
--#
-- source: t/null.test:77
INSERT INTO t1 (b) values (1/null);
--#
-- source: t/null.test:78
INSERT INTO t1 (b) values (null),(null);
--#
-- source: t/null.test:80
INSERT INTO t1 (c) values (null);
--#
-- source: t/null.test:82
INSERT INTO t1 (c) values (1/null);
--#
-- source: t/null.test:83
INSERT INTO t1 (c) values (null),(null);
--#
-- source: t/null.test:85
INSERT INTO t1 (d) values (null);
--#
-- source: t/null.test:87
INSERT INTO t1 (d) values (1/null);
--#
-- source: t/null.test:88
INSERT INTO t1 (d) values (null),(null);
--#
-- source: t/null.test:96
create table t1 (a int not null, b int not null, index idx(a));
--#
-- source: t/null.test:97
insert into t1 values
  (1,1), (2,2), (3,3), (4,4), (5,5), (6,6),
  (7,7), (8,8), (9,9), (10,10), (11,11), (12,12);
--#
-- source: t/null.test:101
explain select * from t1 where a between 2 and 3;
--#
-- source: t/null.test:102
explain select * from t1 where a between 2 and 3 or b is null;
--#
-- source: t/null.test:104
select cast(NULL as signed);
--#
-- source: t/null.test:110
create table t1(i int, key(i));
--#
-- source: t/null.test:112
insert into t1 select i*2 from t1;
--#
-- source: t/null.test:123
explain select * from t1 where i=2 or i is null;
--#
-- source: t/null.test:124
select count(*) from t1 where i=2 or i is null;
--#
-- source: t/null.test:139
create table t1 select
  null as c00,
  if(1, null, 'string') as c01,
  if(0, null, 'string') as c02,
  ifnull(null, 'string') as c03,
  ifnull('string', null) as c04,
  case when 0 then null else 'string' end as c05,
  case when 1 then null else 'string' end as c06,
  coalesce(null, 'string') as c07,
  coalesce('string', null) as c08,
  least('string',null) as c09,
  least(null, 'string') as c10,
  greatest('string',null) as c11,
  greatest(null, 'string') as c12,
  nullif('string', null) as c13,
  nullif(null, 'string') as c14,
  trim('string' from null) as c15,
  trim(null from 'string') as c16,
  substring_index('string', null, 1) as c17,
  substring_index(null, 'string', 1) as c18,
  elt(1, null, 'string') as c19,
  elt(1, 'string', null) as c20,
  concat('string', null) as c21,
  concat(null, 'string') as c22,
  concat_ws('sep', 'string', null) as c23,
  concat_ws('sep', null, 'string') as c24,
  concat_ws(null, 'string', 'string') as c25,
  make_set(3, 'string', null) as c26,
  make_set(3, null, 'string') as c27,
  export_set(3, null, 'off', 'sep') as c29,
  export_set(3, 'on', null, 'sep') as c30,
  export_set(3, 'on', 'off', null) as c31,
  replace(null, 'from', 'to') as c32,
  replace('str', null, 'to') as c33,
  replace('str', 'from', null) as c34,
  insert('str', 1, 2, null) as c35,
  insert(null, 1, 2, 'str') as c36,
  lpad('str', 10, null) as c37,
  rpad(null, 10, 'str') as c38;
--#
-- source: t/null.test:188
select 
  case 'str' when 'STR' then 'str' when null then 'null' end as c01,
  case 'str' when null then 'null' when 'STR' then 'str' end as c02,
  field(null, 'str1', 'str2') as c03,
  field('str1','STR1', null) as c04,
  field('str1', null, 'STR1') as c05,
  'string' in ('STRING', null) as c08,
  'string' in (null, 'STRING') as c09;
--#
-- source: t/null.test:203
create table bug19145a (e enum('a','b','c')          default 'b' , s set('x', 'y', 'z')          default 'y' );
--#
-- source: t/null.test:204
create table bug19145b (e enum('a','b','c')          default null, s set('x', 'y', 'z')          default null);
--#
-- source: t/null.test:206
create table bug19145c (e enum('a','b','c') not null default 'b' , s set('x', 'y', 'z') not null default 'y' );
--#
-- source: t/null.test:210
create table bug19145setnotnulldefaultnull (e enum('a','b','c')          default null, s set('x', 'y', 'z') not null default null);
--#
-- source: t/null.test:214
create table bug19145enumnotnulldefaultnull (e enum('a','b','c') not null default null, s set('x', 'y', 'z')          default null);
--#
-- source: t/null.test:237
drop table bug19145a;
--#
-- source: t/null.test:238
drop table bug19145b;
--#
-- source: t/null.test:239
drop table bug19145c;
--#
-- source: t/null.test:248
CREATE TABLE t1 (a DECIMAL (1, 0) ZEROFILL, b DECIMAL (1, 0) ZEROFILL);
--#
-- source: t/null.test:249
INSERT INTO t1 (a, b) VALUES (0, 0);
--#
-- source: t/null.test:251
CREATE TABLE t2 SELECT IFNULL(a, b) FROM t1;
--#
-- source: t/null.test:255
CREATE TABLE t2 SELECT IFNULL(a, NULL) FROM t1;
--#
-- source: t/null.test:259
CREATE TABLE t2 SELECT IFNULL(NULL, b) FROM t1;
--#
-- source: t/null.test:271
SELECT \N;
--#
-- source: t/null.test:278
create table t1 (
  pk int primary key,
  col_int_unique int,
  c char(255) not null default 'xxxx'
) engine = innoDb;
--#
-- source: t/null.test:283
create unique index ix1 ON t1(col_int_unique);
--#
-- source: t/null.test:285
insert into t1(pk,col_int_unique) values (1,1), (2,NULL);
--#
-- source: t/null.test:286
insert into t1(pk,col_int_unique) values (3,3), (4,4), (5,5), (6,6), (7,7), (8,8);
--#
-- source: t/null.test:291
EXPLAIN
SELECT STRAIGHT_JOIN *
 FROM t1 LEFT OUTER JOIN t1 AS t2
    ON t1.col_int_unique = t2.col_int_unique;
--#
-- source: t/null.test:298
SELECT STRAIGHT_JOIN *
 FROM t1 LEFT OUTER JOIN t1 AS t2
    ON t1.col_int_unique = t2.col_int_unique;
--#
-- source: t/null.test:312
SELECT STRAIGHT_JOIN *
 FROM t1 JOIN t1 AS t2
    ON t1.col_int_unique = t2.col_int_unique
 WHERE t1.pk = 2;
--#
-- source: t/null.test:322
SELECT NULL <=> (0 <=> NULL);
--#
-- source: t/odbc.test:19
create table t1 (a int not null auto_increment,b int not null,primary key (a,b));
--#
-- source: t/odbc.test:20
insert into t1 SET A=NULL,B=1;
--#
-- source: t/odbc.test:21
insert into t1 SET a=null,b=2;
--#
-- source: t/odbc.test:22
select * from t1 where a is null and b=2;
--#
-- source: t/odbc.test:25
explain select * from t1 where b is null;
--#
-- source: t/odbc.test:31
CREATE TABLE t1 (a INT AUTO_INCREMENT PRIMARY KEY);
--#
-- source: t/odbc.test:33
SELECT a, last_insert_id() FROM t1 WHERE a IS NULL;
--#
-- source: t/odbc.test:35
SELECT a, last_insert_id() FROM t1;
--#
-- source: t/odbc.test:44
CREATE TABLE t1(a BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY);
--#
-- source: t/odbc.test:45
CREATE TABLE t2(b INT);
--#
-- source: t/odbc.test:46
INSERT INTO t2 VALUES (2),(3),(4);
--#
-- source: t/odbc.test:52
SELECT * FROM t2 LEFT JOIN t1 ON a=b WHERE a IS NULL;
--#
-- source: t/odbc.test:59
SELECT * FROM t1 HAVING a IS NULL;
--#
-- source: t/odbc.test:60
SELECT a, a IS NULL FROM t1 WHERE a IS NULL;
--#
-- source: t/odbc.test:64
SELECT * FROM t1 WHERE a IS NULL;
--#
-- source: t/odbc.test:69
INSERT INTO t1 VALUES (9223372036854775807);
--#
-- source: t/olap.test:10
CREATE TABLE t1(
product VARCHAR(32),
country_id INTEGER NOT NULL,
year INTEGER,
profit INTEGER);
--#
-- source: t/olap.test:16
INSERT INTO t1  VALUES ( 'Computer', 2,2000, 1200),
( 'TV', 1, 1999, 150),
( 'Calculator', 1, 1999,50),
( 'Computer', 1, 1999,1500),
( 'Computer', 1, 2000,1500),
( 'TV', 1, 2000, 150),
( 'TV', 2, 2000, 100),
( 'TV', 2, 2000, 100),
( 'Calculator', 1, 2000,75),
( 'Calculator', 2, 2000,75),
( 'TV', 1, 1999, 100),
( 'Computer', 1, 1999,1200),
( 'Computer', 2, 2000,1500),
( 'Calculator', 2, 2000,75),
( 'Phone', 3, 2003,10)
;
--#
-- source: t/olap.test:33
CREATE TABLE t2 (
country_id INTEGER PRIMARY KEY,
country CHAR(20) NOT NULL);
--#
-- source: t/olap.test:37
INSERT INTO t2 VALUES (1, 'USA'),(2,'India'), (3,'Finland');
--#
-- source: t/olap.test:41
SELECT product, SUM(profit) FROM t1 GROUP BY product;
--#
-- source: t/olap.test:43
SELECT product, SUM(profit) FROM t1 GROUP BY product WITH ROLLUP;
--#
-- source: t/olap.test:45
SELECT product, SUM(profit) FROM t1 GROUP BY 1 WITH ROLLUP;
--#
-- source: t/olap.test:47
SELECT product, SUM(profit),AVG(profit) FROM t1 GROUP BY product WITH ROLLUP;
--#
-- source: t/olap.test:51
SELECT product, country_id , year, SUM(profit) FROM t1
GROUP BY product, country_id, year;
--#
-- source: t/olap.test:54
SELECT product, country_id , year, SUM(profit) FROM t1
GROUP BY product, country_id, year WITH ROLLUP;
--#
-- source: t/olap.test:57
EXPLAIN SELECT product, country_id , year, SUM(profit)
FROM t1 GROUP BY product, country_id, year WITH ROLLUP;
--#
-- source: t/olap.test:61
SELECT product, country_id , SUM(profit) FROM t1
GROUP BY product, country_id WITH ROLLUP
ORDER BY product DESC, GROUPING (country_id), country_id;
--#
-- source: t/olap.test:67
SELECT product, country_id , year, SUM(profit) FROM t1
GROUP BY product, country_id, year WITH ROLLUP LIMIT 5;
--#
-- source: t/olap.test:70
SELECT product, country_id , year, SUM(profit) FROM t1
GROUP BY product, country_id, year WITH ROLLUP limit 3,3;
--#
-- source: t/olap.test:74
SELECT product, country_id, COUNT(*), COUNT(distinct year)
FROM t1 GROUP BY product, country_id;
--#
-- source: t/olap.test:77
SELECT product, country_id, COUNT(*), COUNT(distinct year)
FROM t1 GROUP BY product, country_id WITH ROLLUP;
--#
-- source: t/olap.test:82
SELECT product, country_id , year, SUM(profit) FROM t1
GROUP BY product, country_id, year WITH ROLLUP HAVING country_id = 1;
--#
-- source: t/olap.test:85
SELECT product, country_id , year, SUM(profit) FROM t1
GROUP BY product, country_id, year WITH ROLLUP HAVING SUM(profit) > 200;
--#
-- source: t/olap.test:88
SELECT product, country_id , year, SUM(profit) FROM t1
GROUP BY product, country_id, year WITH ROLLUP HAVING SUM(profit) > 7000;
--#
-- source: t/olap.test:93
SELECT CONCAT(product,':',country_id) AS 'prod', CONCAT(":",year,":") AS 'year',
1+1, SUM(profit)/COUNT(*) FROM t1 GROUP BY 1,2 WITH ROLLUP;
--#
-- source: t/olap.test:96
SELECT product, SUM(profit)/COUNT(*) FROM t1 GROUP BY product WITH ROLLUP;
--#
-- source: t/olap.test:98
SELECT LEFT(product,4) AS prod, SUM(profit)/COUNT(*) FROM t1
GROUP BY prod WITH ROLLUP;
--#
-- source: t/olap.test:101
SELECT CONCAT(product,':',country_id), 1+1, SUM(profit)/COUNT(*) FROM t1
GROUP BY CONCAT(product,':',country_id) WITH ROLLUP;
--#
-- source: t/olap.test:106
SELECT UPPER(product) AS prod,
       SUM(profit)/COUNT(*)
  FROM t1 GROUP BY prod WITH ROLLUP HAVING prod='COMPUTER' ;
--#
-- source: t/olap.test:112
SELECT product, country , year, SUM(profit) FROM t1,t2 WHERE
t1.country_id=t2.country_id GROUP BY product, country, year WITH ROLLUP;
--#
-- source: t/olap.test:116
SELECT product, `SUM` FROM (SELECT product, SUM(profit) AS 'sum' FROM t1
                            GROUP BY product WITH ROLLUP) AS tmp
WHERE product is null;
--#
-- source: t/olap.test:119
SELECT product FROM t1 WHERE EXISTS
(SELECT product, country_id , SUM(profit) FROM t1 AS t2
 WHERE t1.product=t2.product GROUP BY product, country_id WITH ROLLUP
 HAVING SUM(profit) > 6000);
--#
-- source: t/olap.test:126
SELECT product, country_id , year, SUM(profit) FROM t1
GROUP BY product, country_id, year HAVING country_id is NULL;
--#
-- source: t/olap.test:128
SELECT CONCAT(':',product,':'), SUM(profit), AVG(profit) FROM t1
GROUP BY product WITH ROLLUP;
--#
-- source: t/olap.test:132
SELECT product, country_id , year, SUM(profit) FROM t1
GROUP BY CUBE (product, country_id, year);
--#
-- source: t/olap.test:135
EXPLAIN SELECT product, country_id , year, SUM(profit) FROM t1
GROUP BY CUBE (product, country_id, year);
--#
-- source: t/olap.test:138
SELECT product, country_id , year, SUM(profit) FROM t1
GROUP BY CUBE (product, country_id, year)
UNION ALL
SELECT product, country_id , year, SUM(profit) FROM t1
GROUP BY ROLLUP (product, country_id, year);
--#
-- source: t/olap.test:151
INSERT INTO t1 VALUES(100);
--#
-- source: t/olap.test:152
CREATE TABLE t2 (i int);
--#
-- source: t/olap.test:153
INSERT INTO t2 VALUES (100),(200);
--#
-- source: t/olap.test:154
SELECT i, COUNT(*) FROM t1 GROUP BY i WITH ROLLUP;
--#
-- source: t/olap.test:155
SELECT t1.i, t2.i, COUNT(*) FROM t1,t2 GROUP BY t1.i,t2.i WITH ROLLUP;
--#
-- source: t/olap.test:160
CREATE TABLE user_day(
  user_id INT NOT NULL,
  date DATE NOT NULL,
  UNIQUE INDEX user_date (user_id, date)
);
--#
-- source: t/olap.test:166
INSERT INTO user_day VALUES
  (1, '2004-06-06' ),
  (1, '2004-06-07' ),
  (2, '2004-06-06' );
--#
-- source: t/olap.test:171
SELECT
       d.date AS day,
       COUNT(d.user_id) as sample,
       COUNT(next_day.user_id) AS not_cancelled
  FROM user_day d
       LEFT JOIN user_day next_day
       ON next_day.user_id=d.user_id AND
          next_day.date= DATE_ADD( d.date, interval 1 day )
  GROUP BY day;
--#
-- source: t/olap.test:181
SELECT
       d.date AS day,
       COUNT(d.user_id) as sample,
       COUNT(next_day.user_id) AS not_cancelled
  FROM user_day d
       LEFT JOIN user_day next_day
       ON next_day.user_id=d.user_id AND
          next_day.date= DATE_ADD( d.date, interval 1 day )
  GROUP BY day
    WITH ROLLUP;
--#
-- source: t/olap.test:192
DROP TABLE user_day;
--#
-- source: t/olap.test:200
INSERT INTO t1 VALUES
  (1,4),
  (2,2), (2,2),
  (4,1), (4,1), (4,1), (4,1),
  (2,1), (2,1);
--#
-- source: t/olap.test:207
SELECT SUM(b) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:209
SELECT DISTINCT SUM(b) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:212
SELECT SUM(b), COUNT(DISTINCT b) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:214
SELECT DISTINCT SUM(b), COUNT(DISTINCT b) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:217
SELECT SUM(b), COUNT(*) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:219
SELECT DISTINCT SUM(b), COUNT(*) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:222
SELECT SUM(b), COUNT(DISTINCT b), COUNT(*) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:224
SELECT DISTINCT SUM(b), COUNT(DISTINCT b), COUNT(*) FROM t1
  GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:228
SELECT a, SUM(b) FROM t1 GROUP BY a,b WITH ROLLUP;
--#
-- source: t/olap.test:230
SELECT DISTINCT a, SUM(b) FROM t1 GROUP BY a,b WITH ROLLUP;
--#
-- source: t/olap.test:233
SELECT b, a, SUM(b) FROM t1 GROUP BY a,b WITH ROLLUP;
--#
-- source: t/olap.test:235
SELECT DISTINCT b,a, SUM(b) FROM t1 GROUP BY a,b WITH ROLLUP;
--#
-- source: t/olap.test:237
ALTER TABLE t1 ADD COLUMN c INT;
--#
-- source: t/olap.test:239
SELECT a,b,SUM(c) FROM t1 GROUP BY a,b,c WITH ROLLUP;
--#
-- source: t/olap.test:241
SELECT distinct a,b,SUM(c) FROM t1 GROUP BY a,b,c WITH ROLLUP;
--#
-- source: t/olap.test:257
SELECT a, SUM(b) FROM t1 GROUP BY a WITH ROLLUP LIMIT 1;
--#
-- source: t/olap.test:258
SELECT SQL_CALC_FOUND_ROWS a, SUM(b) FROM t1 GROUP BY a WITH ROLLUP LIMIT 1;
--#
-- source: t/olap.test:267
CREATE TABLE t1 (a int(11) NOT NULL);
--#
-- source: t/olap.test:270
SELECT a, SUM(a) m FROM  t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:271
SELECT * FROM ( SELECT a, SUM(a) m FROM  t1 GROUP BY a WITH ROLLUP ) t2;
--#
-- source: t/olap.test:280
CREATE TABLE t1 (a int(11));
--#
-- source: t/olap.test:283
SELECT a, SUM(a), SUM(a)+1 FROM (SELECT a FROM t1 UNION select 2) d
  GROUP BY a;
--#
-- source: t/olap.test:285
SELECT a, SUM(a), SUM(a)+1 FROM (SELECT a FROM t1 UNION select 2) d
  GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:288
SELECT a, SUM(a), SUM(a)+1 FROM (SELECT 1 a UNION select 2) d
  GROUP BY a;
--#
-- source: t/olap.test:290
SELECT a, SUM(a), SUM(a)+1 FROM (SELECT 1 a UNION select 2) d
  GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:293
SELECT a, SUM(a), SUM(a)+1, CONCAT(SUM(a),'x'), SUM(a)+SUM(a), SUM(a)
  FROM (SELECT 1 a, 2 b UNION SELECT 2,3 UNION SELECT 5,6 ) d
    GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:306
SELECT a, a+1, SUM(a) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:307
SELECT a+1 FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:308
SELECT a+SUM(a) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:309
SELECT a, a+1 as b FROM t1 GROUP BY a WITH ROLLUP HAVING b > 2;
--#
-- source: t/olap.test:310
SELECT a, a+1 as b FROM t1 GROUP BY a WITH ROLLUP HAVING a IS NULL;
--#
-- source: t/olap.test:311
SELECT a, a+1 as b FROM t1 GROUP BY a WITH ROLLUP HAVING b IS NULL;
--#
-- source: t/olap.test:312
SELECT IFNULL(a, 'TEST') FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:315
INSERT INTO t2 VALUES
  (1,4),
  (2,2), (2,2),
  (4,1), (4,1), (4,1), (4,1),
  (2,1), (2,1);
--#
-- source: t/olap.test:321
SELECT a,b,SUM(b) FROM t2 GROUP BY a,b WITH ROLLUP;
--#
-- source: t/olap.test:322
SELECT a,b,SUM(b), a+b as c FROM t2
  GROUP BY a,b WITH ROLLUP HAVING c IS NULL;
--#
-- source: t/olap.test:324
SELECT IFNULL(a, 'TEST'), COALESCE(b, 'TEST') FROM t2
  GROUP BY a, b WITH ROLLUP;
--#
-- source: t/olap.test:333
CREATE TABLE t1 (a INT(10) NOT NULL, b INT(10) NOT NULL);
--#
-- source: t/olap.test:367
SELECT a, b, a AS c, COUNT(*) AS count FROM t1 GROUP BY a, b, c WITH ROLLUP;
--#
-- source: t/olap.test:378
SELECT * FROM (SELECT a, a + 1, COUNT(*) FROM t1 GROUP BY a WITH ROLLUP) t;
--#
-- source: t/olap.test:379
SELECT * FROM (SELECT a, LENGTH(a), COUNT(*) FROM t1 GROUP BY a WITH ROLLUP) t;
--#
-- source: t/olap.test:386
CREATE TABLE t1 ( a VARCHAR(9), b INT );
--#
-- source: t/olap.test:387
INSERT INTO t1 VALUES('a',1),(NULL,2);
--#
-- source: t/olap.test:388
SELECT a, MAX(b) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:389
SELECT DISTINCT a, MAX(b) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:395
CREATE TABLE t1 (a VARCHAR(22) NOT NULL , b INT);
--#
-- source: t/olap.test:396
INSERT INTO t1 VALUES ("2006-07-01 21:30", 1), ("2006-07-01 23:30", 10);
--#
-- source: t/olap.test:398
SELECT LEFT(a,10), a, SUM(b) FROM t1 GROUP BY 1,2 WITH ROLLUP;
--#
-- source: t/olap.test:400
SELECT LEFT(a,10) x, a, SUM(b) FROM t1 GROUP BY x,a WITH ROLLUP;
--#
-- source: t/olap.test:408
INSERT INTO t1
  VALUES (2,10),(3,30),(2,40),(1,10),(2,30),(1,20),(2,10);
--#
-- source: t/olap.test:412
SELECT a, SUM(b) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:414
SELECT DISTINCT a, SUM(b) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:416
SELECT a, b, COUNT(*) FROM t1 GROUP BY a,b WITH ROLLUP;
--#
-- source: t/olap.test:418
SELECT DISTINCT a, b, COUNT(*) FROM t1 GROUP BY a,b WITH ROLLUP;
--#
-- source: t/olap.test:421
SELECT 'x', a, SUM(b) FROM t1 GROUP BY 1,2 WITH ROLLUP;
--#
-- source: t/olap.test:423
SELECT DISTINCT 'x', a, SUM(b) FROM t1 GROUP BY 1,2 WITH ROLLUP;
--#
-- source: t/olap.test:435
CREATE TABLE t1(id int, type char(1));
--#
-- source: t/olap.test:436
INSERT INTO t1 VALUES
  (1,"A"),(2,"C"),(3,"A"),(4,"A"),(5,"B"),
  (6,"B"),(7,"A"),(8,"C"),(9,"A"),(10,"C");
--#
-- source: t/olap.test:441
SELECT type FROM t1 GROUP BY type WITH ROLLUP;
--#
-- source: t/olap.test:442
SELECT type FROM v1 GROUP BY type WITH ROLLUP;
--#
-- source: t/olap.test:444
EXPLAIN SELECT type FROM v1 GROUP BY type WITH ROLLUP;
--#
-- source: t/olap.test:457
CREATE VIEW v1 AS
  SELECT a, LENGTH(a), COUNT(*) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:471
INSERT INTO t1 VALUES (3), (1), (4), (1), (3), (1), (1);
--#
-- source: t/olap.test:473
SELECT * FROM (SELECT a, SUM(a) FROM t1 GROUP BY a WITH ROLLUP) as t;
--#
-- source: t/olap.test:482
SELECT COUNT(a) FROM t1 GROUP BY NULL WITH ROLLUP;
--#
-- source: t/olap.test:491
SELECT 1 FROM t1 GROUP BY (DATE(NULL)) WITH ROLLUP;
--#
-- source: t/olap.test:499
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY);
--#
-- source: t/olap.test:502
INSERT INTO t2 VALUES (100);
--#
-- source: t/olap.test:511
SELECT a, b FROM t1, t2 GROUP BY a, b WITH ROLLUP;
--#
-- source: t/olap.test:513
SELECT DISTINCT b FROM t1, t2 GROUP BY a, b WITH ROLLUP;
--#
-- source: t/olap.test:527
SELECT b FROM t1, t2 GROUP BY a, b WITH ROLLUP;
--#
-- source: t/olap.test:539
CREATE TABLE t1 (f1 DATETIME);
--#
-- source: t/olap.test:541
INSERT INTO  t1 VALUES ('2012-12-20 00:00:00'), (NULL);
--#
-- source: t/olap.test:543
SELECT f1 FROM t1 GROUP BY
(SELECT f1 FROM t1 HAVING f1 < '2012-12-21 00:00:00') WITH ROLLUP;
--#
-- source: t/olap.test:549
INSERT INTO  t1 VALUES ('2012-12-20'), (NULL);
--#
-- source: t/olap.test:551
SELECT f1 FROM t1 GROUP BY
(SELECT f1 FROM t1 HAVING f1 < '2012-12-21') WITH ROLLUP;
--#
-- source: t/olap.test:556
CREATE TABLE t1 (f1 TIME);
--#
-- source: t/olap.test:557
INSERT INTO  t1 VALUES ('11:11:11'), (NULL);
--#
-- source: t/olap.test:559
SELECT f1 FROM t1 GROUP BY
(SELECT f1 FROM t1 HAVING f1 < '12:12:12') WITH ROLLUP;
--#
-- source: t/olap.test:572
SELECT NOW() FROM t1 GROUP BY (SELECT 1) WITH ROLLUP;
--#
-- source: t/olap.test:574
SELECT NOW(), (SELECT 1), GROUPING((SELECT 1)) FROM t1 GROUP BY (SELECT 1) WITH ROLLUP;
--#
-- source: t/olap.test:578
SELECT RELEASE_ALL_LOCKS() FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:579
SELECT RELEASE_ALL_LOCKS(), a, GROUPING(a) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:589
SELECT NOT EXISTS (SELECT 1) FROM t1 JOIN t1 a USING(a)
GROUP BY 1 WITH ROLLUP ORDER BY 1 DESC;
--#
-- source: t/olap.test:599
INSERT INTO t0 VALUES (1), (2), (3), (4), (5);
--#
-- source: t/olap.test:601
CREATE TABLE t1 (
  a INTEGER,
  b INTEGER,
  c INTEGER,
  INDEX k1 (a),
  INDEX k2 (a,b)
);
--#
-- source: t/olap.test:609
INSERT INTO t1
  SELECT i0 + (10 * i0) + (100 * i0),
    (i0 + (10 * i0) + (100 * i0)) % 100,
    (i0 + (10 * i0) + (100 * i0)) % 100
  FROM t0;
--#
-- source: t/olap.test:615
INSERT INTO t1
  SELECT i0 + (10 * i0) + (100 * i0),
    (i0 + (10 * i0) + (100 * i0) + 1) % 100,
    (i0 + (10 * i0) + (100 * i0) + 1) % 100
  FROM t0;
--#
-- source: t/olap.test:621
INSERT INTO t1
  SELECT i0 + (10 * i0) + (100 * i0),
    (i0 + (10 * i0) + (100 * i0) + 1) % 100,
    (i0 + (10 * i0) + (100 * i0) + 2) % 100
  FROM t0;
--#
-- source: t/olap.test:629
SELECT * FROM t1 ORDER BY a,b,c;
--#
-- source: t/olap.test:633
SELECT a, b, c, GROUPING(a) FROM t1 GROUP BY a,b,c WITH ROLLUP;
--#
-- source: t/olap.test:634
SELECT a, b, c, GROUPING(a, b) FROM t1 GROUP BY a,b,c WITH ROLLUP;
--#
-- source: t/olap.test:635
SELECT a, b, c, GROUPING(a, b, c) FROM t1 GROUP BY a,b,c WITH ROLLUP;
--#
-- source: t/olap.test:636
SELECT a, b FROM t1 GROUP BY a,b WITH ROLLUP HAVING GROUPING(b) = 1;
--#
-- source: t/olap.test:637
SELECT a, b, GROUPING(a) FROM t1 GROUP BY a,b;
--#
-- source: t/olap.test:641
SELECT a, b, GROUPING(c) FROM t1 GROUP BY a,b WITH ROLLUP;
--#
-- source: t/olap.test:643
SELECT a, b, GROUPING(a, b, c) FROM t1 GROUP BY a,b WITH ROLLUP;
--#
-- source: t/olap.test:645
SELECT a, GROUPING(SUM(a)) FROM t1 GROUP BY (a) WITH ROLLUP;
--#
-- source: t/olap.test:648
SELECT a, b, GROUPING(a) FROM t1;
--#
-- source: t/olap.test:650
SELECT a, b FROM t1 WHERE GROUPING(a)=1 GROUP BY a,b WITH ROLLUP;
--#
-- source: t/olap.test:652
SELECT a, b FROM t1 GROUP BY GROUPING(a),GROUPING(b) WITH ROLLUP;
--#
-- source: t/olap.test:656
SELECT a, b, c, GROUPING(1) FROM t1 GROUP BY a,b,c WITH ROLLUP;
--#
-- source: t/olap.test:658
SELECT a, GROUPING(1) FROM t1 GROUP BY 1 WITH ROLLUP;
--#
-- source: t/olap.test:660
SELECT GROUPING(1) FROM t1 GROUP BY 1 WITH ROLLUP;
--#
-- source: t/olap.test:690
SELECT a, b, GROUPING(c + c) FROM t1 GROUP BY a,b WITH ROLLUP;
--#
-- source: t/olap.test:692
SELECT a, b, GROUPING(c + c) FROM t1 GROUP BY a,b,(c + c) WITH ROLLUP;
--#
-- source: t/olap.test:696
SELECT GROUPING((SELECT MAX(b) FROM t1)) FROM t1
GROUP BY (SELECT MAX(b) FROM t1) WITH ROLLUP;
--#
-- source: t/olap.test:699
SELECT (SELECT MAX(b) FROM t1) FROM t1 GROUP BY (SELECT MAX(b) FROM t1)
  WITH ROLLUP HAVING GROUPING((SELECT 1 FROM DUAL))=0;
--#
-- source: t/olap.test:702
SELECT (SELECT MAX(b) FROM t1) FROM t1 GROUP BY (SELECT MAX(b) FROM t1)
  WITH ROLLUP HAVING GROUPING((SELECT MAX(b) FROM t1))=0;
--#
-- source: t/olap.test:706
SELECT 1 WHERE EXISTS (SELECT a FROM t1 GROUP BY a WITH ROLLUP);
--#
-- source: t/olap.test:732
SELECT  MAX(a) FROM t1 WHERE (b) IN (SELECT MIN(t2.b)
FROM (SELECT b from t1) AS t2 GROUP BY t2.b);
--#
-- source: t/olap.test:735
SELECT  MAX(a) FROM t1 WHERE (b) IN (SELECT MIN(t2.b)
FROM t1 AS t2 GROUP BY t2.b WITH
ROLLUP HAVING GROUPING (t2.b)=0);
--#
-- source: t/olap.test:739
SELECT  MAX(a) FROM t1 WHERE (b) IN (SELECT MIN(t2.b)
FROM (SELECT b from t1) AS t2 GROUP BY t2.b WITH
ROLLUP HAVING GROUPING (t2.b)=0);
--#
-- source: t/olap.test:743
WITH qn AS (SELECT a, b, c, GROUPING(a) as grouping_a FROM t1
            GROUP BY a,b,c WITH ROLLUP)
SELECT * FROM qn;
--#
-- source: t/olap.test:746
WITH qn AS (SELECT (SELECT  MAX(a) FROM t1) as field1 FROM t1
GROUP BY field1 WITH ROLLUP HAVING GROUPING(field1)=0)
SELECT * FROM qn;
--#
-- source: t/olap.test:749
with qn as (SELECT  MAX(a) FROM t1 WHERE (b) IN (
SELECT MIN(t2.b) FROM (SELECT b from t1) AS t2 GROUP BY t2.b WITH
ROLLUP HAVING GROUPING (t2.b)=0))
SELECT * FROM qn;
--#
-- source: t/olap.test:754
WITH qn AS(SELECT GROUPING((SELECT MAX(b) FROM t1)) as field1
           FROM t1 GROUP BY (SELECT MAX(b) FROM t1) WITH ROLLUP)
SELECT qn.field1 FROM qn;
--#
-- source: t/olap.test:761
SELECT a as Department,b as Employees, SUM(c), GROUPING(a) as GP_A,
       GROUPING(b) as GP_B FROM t1 GROUP BY a,b WITH ROLLUP;
--#
-- source: t/olap.test:765
SELECT a as Department,b as Employees, SUM(c), GROUPING(a) as GP_A,
       GROUPING(b) as GP_B FROM t1 GROUP BY a,b WITH ROLLUP
       HAVING GP_A=1 OR GP_B=1;
--#
-- source: t/olap.test:770
SELECT IF(GROUPING(a)=1,'All Departments', a) as Department,
       IF(GROUPING(b)=1, 'All Employees', b) as Employees,
       SUM(c) as SUM
FROM t1 GROUP BY a,b WITH ROLLUP;
--#
-- source: t/olap.test:778
INSERT INTO t1 values (1111,NULL,112);
--#
-- source: t/olap.test:779
INSERT INTO t1 values (1111,NULL,NULL);
--#
-- source: t/olap.test:780
INSERT INTO t1 values (NULL,112,NULL);
--#
-- source: t/olap.test:782
SELECT a as Department, b as Employees, SUM(c), GROUPING(a) as GP_A,
       GROUPING(b) as GP_B FROM t1 GROUP BY a,b WITH ROLLUP;
--#
-- source: t/olap.test:785
SELECT a as Department, b as Employees, SUM(c), GROUPING(a) as GP_A,
       GROUPING(b) as GP_B FROM t1 GROUP BY a,b WITH ROLLUP
       HAVING (GP_A =1 AND GP_B=1) OR (GP_B=1);
--#
-- source: t/olap.test:793
SELECT a, b, a + COALESCE(b, 0), AVG(b) OVER () FROM t1 GROUP BY a, b WITH ROLLUP;
--#
-- source: t/olap.test:795
DROP TABLE t0,t1;
--#
-- source: t/olap.test:804
INSERT INTO t VALUES(1),(2),(3);
--#
-- source: t/olap.test:806
SELECT COALESCE(a,'rollup_null') FROM v GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:821
CREATE TABLE t1 (i INTEGER, j INTEGER, k INTEGER, INDEX k1(i), INDEX k2(j,k));
--#
-- source: t/olap.test:843
SELECT i, j, AVG(k) FROM t1 GROUP BY i,j WITH ROLLUP ORDER BY i,j;
--#
-- source: t/olap.test:846
SELECT i, j, AVG(k) FROM t1 GROUP BY i,j WITH ROLLUP ORDER BY i,j LIMIT 5;
--#
-- source: t/olap.test:849
SELECT i, j, SUM(k) FROM t1 GROUP BY i,j WITH ROLLUP
HAVING i > 10 and j < 1000 ORDER BY i,j;
--#
-- source: t/olap.test:853
SELECT i, j, SUM(k)/COUNT(*) as avg FROM t1 GROUP BY i,j WITH ROLLUP
ORDER BY avg;
--#
-- source: t/olap.test:857
SELECT CONCAT(i,':',j) as ij, CONCAT(j,':',i) as ji FROM t1 GROUP BY ij, ji
WITH ROLLUP ORDER BY ij,ji;
--#
-- source: t/olap.test:861
SELECT i, sum FROM (SELECT i, SUM(j) AS 'sum' FROM t1 GROUP BY i WITH ROLLUP
                      ORDER BY i) AS tmp WHERE i is NULL;
--#
-- source: t/olap.test:866
SELECT i FROM t1 WHERE EXISTS (SELECT i, j, SUM(k) FROM t1 AS t2
                               WHERE t1.i=t2.i GROUP BY i,j WITH ROLLUP
                               HAVING SUM(k) > 40 ORDER BY i,j );
--#
-- source: t/olap.test:871
SELECT a, SUM(a), SUM(a)+1, CONCAT(SUM(a),'x'), SUM(a)+SUM(a), SUM(a)
  FROM (SELECT 1 a, 2 b UNION SELECT 2,3 UNION SELECT 5,6 ) d
      GROUP BY a WITH ROLLUP ORDER BY SUM(a);
--#
-- source: t/olap.test:876
SELECT i, j, i AS k, COUNT(*) AS count FROM t1 GROUP BY i, j, k WITH ROLLUP;
--#
-- source: t/olap.test:879
SELECT * FROM (SELECT i, j, SUM(k) FROM t1 GROUP BY i, j WITH ROLLUP) as tmp
ORDER BY i,j;
--#
-- source: t/olap.test:889
SELECT i, j, i+j, AVG(j) over () from t1 GROUP BY i,j WITH ROLLUP
HAVING i+j is NULL ORDER BY i;
--#
-- source: t/olap.test:891
SELECT i, j, i+j, FIRST_VALUE(i) over () from t1 GROUP BY i,j WITH ROLLUP
HAVING i+j is NULL ORDER BY i;
--#
-- source: t/olap.test:897
SELECT i,j FROM t1 GROUP BY i,j WITH ROLLUP HAVING i=111 ORDER BY i;
--#
-- source: t/olap.test:899
SELECT i,j FROM t1 GROUP BY i,j WITH ROLLUP HAVING i+j < 200 ORDER BY i;
--#
-- source: t/olap.test:900
SELECT i, j, i+j, AVG(k) from t1 GROUP BY i,j WITH ROLLUP
HAVING i+j is NULL ORDER BY i;
--#
-- source: t/olap.test:902
SELECT i, j, i+j, AVG(k) from t1 GROUP BY i,j WITH ROLLUP
HAVING i+j is NOT NULL ORDER BY i+j;
--#
-- source: t/olap.test:905
SELECT i, GROUPING(i+j), AVG(k) from t1 GROUP BY i,i+j WITH ROLLUP
HAVING i is NOT NULL ORDER BY i+j;
--#
-- source: t/olap.test:908
SELECT i, GROUPING(i+j), AVG(k) from t1 GROUP BY i,i+j WITH ROLLUP
HAVING AVG(k) > 10 ORDER BY i;
--#
-- source: t/olap.test:911
SELECT i, GROUPING(i+j), AVG(k) from t1 GROUP BY i,i+j WITH ROLLUP
HAVING AVG(k) + 20 < 35 ORDER BY i;
--#
-- source: t/olap.test:917
SELECT DISTINCT i,j FROM t1 GROUP BY i,j WITH ROLLUP HAVING i=111 ORDER BY i;
--#
-- source: t/olap.test:919
SELECT DISTINCT i FROM t1 GROUP BY i,j WITH ROLLUP HAVING i=111 ORDER BY i;
--#
-- source: t/olap.test:921
SELECT DISTINCT i,j FROM t1 GROUP BY i,j WITH ROLLUP
HAVING i+j < 200 ORDER BY i;
--#
-- source: t/olap.test:923
SELECT DISTINCT i, j, i+j, AVG(k) from t1 GROUP BY i,j WITH ROLLUP
HAVING i+j is NULL ORDER BY i;
--#
-- source: t/olap.test:925
SELECT DISTINCT i, j, i+j, AVG(k) from t1 GROUP BY i,j WITH ROLLUP
HAVING i+j is NOT NULL ORDER BY i+j;
--#
-- source: t/olap.test:928
SELECT DISTINCT i, i+j, GROUPING(i+j), AVG(k) from t1 GROUP BY i,i+j WITH ROLLUP
HAVING i is NOT NULL ORDER BY i+j;
--#
-- source: t/olap.test:931
SELECT DISTINCT i, GROUPING(i+j), AVG(k) from t1 GROUP BY i,i+j WITH ROLLUP
HAVING AVG(k) > 10 ORDER BY i;
--#
-- source: t/olap.test:934
SELECT DISTINCT i, GROUPING(i+j), AVG(k) from t1 GROUP BY i,i+j WITH ROLLUP
HAVING AVG(k) + 20 < 35 ORDER BY i;
--#
-- source: t/olap.test:942
SELECT i, j, AVG(k) FROM t1 GROUP BY i,j WITH ROLLUP
ORDER BY GROUPING(i),i,GROUPING(j),j;
--#
-- source: t/olap.test:946
SELECT i, j, AVG(k) FROM t1 GROUP BY i,j WITH ROLLUP
ORDER BY GROUPING(i),i,GROUPING(j),j LIMIT 5;
--#
-- source: t/olap.test:950
SELECT i, j, SUM(k) FROM t1 GROUP BY i,j WITH ROLLUP
HAVING i > 10 and j < 1000 ORDER BY GROUPING(i),i,GROUPING(j),j;
--#
-- source: t/olap.test:954
SELECT CONCAT(i,':',j) as ij, CONCAT(j,':',i) as ji FROM t1
GROUP BY ij, ji WITH ROLLUP ORDER BY GROUPING(ij),ij,GROUPING(ji),ji;
--#
-- source: t/olap.test:958
SELECT i, 'sum' FROM (SELECT i, SUM(j) AS 'sum' FROM t1 GROUP BY i
                      WITH ROLLUP ORDER BY GROUPING(i),i) AS tmp WHERE i is NULL;
--#
-- source: t/olap.test:963
SELECT i FROM t1 WHERE EXISTS (SELECT i, j, SUM(k) FROM t1 AS t2
                               WHERE t1.i=t2.i GROUP BY i,j WITH ROLLUP
                               HAVING SUM(k) > 40 ORDER BY GROUPING(i),i,
                               GROUPING(j),j);
--#
-- source: t/olap.test:969
SELECT a, SUM(a), SUM(a)+1, CONCAT(SUM(a),'x'), SUM(a)+SUM(a), SUM(a)
  FROM (SELECT 1 a, 2 b UNION SELECT 2,3 UNION SELECT 5,6 ) d
      GROUP BY a WITH ROLLUP ORDER BY GROUPING(a),a;
--#
-- source: t/olap.test:974
SELECT i, j, i AS k, COUNT(*) AS count FROM t1 GROUP BY i, j, k WITH ROLLUP
ORDER BY GROUPING(i),i, GROUPING(j),j, GROUPING(k),k;
--#
-- source: t/olap.test:978
SELECT * FROM (SELECT i, j, SUM(k) FROM t1 GROUP BY i, j WITH ROLLUP
               ORDER BY GROUPING(i),i, GROUPING(j),j) as tmp;
--#
-- source: t/olap.test:982
SELECT i, j, i+j, AVG(j) over () from t1 GROUP BY i,j WITH ROLLUP
HAVING i+j is NULL ORDER BY GROUPING(i);
--#
-- source: t/olap.test:984
SELECT i, j, i+j, FIRST_VALUE(i) over () from t1 GROUP BY i,j WITH ROLLUP
HAVING i+j is NULL ORDER BY GROUPING(i);
--#
-- source: t/olap.test:986
SELECT i, j, i+j, FIRST_VALUE(i) over () from t1 GROUP BY i,j WITH ROLLUP
HAVING GROUPING(i) = 1 ORDER BY GROUPING(i);
--#
-- source: t/olap.test:988
SELECT i, j, i+j, FIRST_VALUE(i) over () from t1 GROUP BY i,j WITH ROLLUP
HAVING 1 + 2 - GROUPING(i) = 2 ORDER BY GROUPING(i);
--#
-- source: t/olap.test:990
SELECT i, j, i+j, AVG(j), AVG(j) over () from t1 GROUP BY i,j WITH ROLLUP
HAVING GROUPING(j)+AVG(j) > 11 ORDER BY GROUPING(i);
--#
-- source: t/olap.test:994
SELECT i,j, SUM(k), GROUPING(i), GROUPING(j) FROM t1 GROUP BY i,j
WITH ROLLUP HAVING GROUPING(i) = 1 OR GROUPING (j) = 1
ORDER BY GROUPING(i),i,GROUPING(j),j;
--#
-- source: t/olap.test:1000
SELECT DISTINCT GROUPING(i), GROUPING(j) FROM t1 GROUP BY i,j WITH ROLLUP;
--#
-- source: t/olap.test:1001
SELECT DISTINCT GROUPING(i), GROUPING(j) FROM t1 GROUP BY i,j WITH ROLLUP
ORDER BY GROUPING(i), GROUPING(j);
--#
-- source: t/olap.test:1004
SELECT DISTINCT j, GROUPING(j) FROM t1 GROUP BY i,j WITH ROLLUP;
--#
-- source: t/olap.test:1008
SELECT i, j, AVG(k) FROM t1 GROUP BY i,j+GROUPING(i) WITH ROLLUP;
--#
-- source: t/olap.test:1016
CREATE TABLE t1 (
  f1 INTEGER,
  pk INTEGER NOT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/olap.test:1022
INSERT INTO t1 VALUES(7,3);
--#
-- source: t/olap.test:1026
SELECT  alias1.f1 AS field1, alias1.f1 AS field2, (alias1.f1 +1) AS field3 FROM
  ( t1 AS alias1, t1 as alias2 ) WHERE alias1.pk = 3
  GROUP BY field1, field2, field3 WITH ROLLUP  ORDER BY field2;
--#
-- source: t/olap.test:1030
SELECT f1 FROM t1 WHERE pk = 3 GROUP BY f1 WITH ROLLUP ORDER BY f1;
--#
-- source: t/olap.test:1033
CREATE TABLE t1(
  pk INTEGER NOT NULL AUTO_INCREMENT,
  col_time time DEFAULT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/olap.test:1039
INSERT INTO t1 VALUES (1,'00:20:09'),(2,'00:20:01'),(3,'00:20:02');
--#
-- source: t/olap.test:1041
SELECT GROUPING(table2.col_time) AS field1 FROM t1 AS table1,t1 as table2
  WHERE table2.pk = 1 GROUP BY table2.col_time WITH ROLLUP
  ORDER BY GROUPING(table2.col_time);
--#
-- source: t/olap.test:1051
CREATE TABLE t(a INT,b BLOB);
--#
-- source: t/olap.test:1052
INSERT INTO t VALUES (1,'a'),(1,'b'),(2,'c'),(3,'d');
--#
-- source: t/olap.test:1062
SELECT a + COUNT(*) OVER () FROM t GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:1064
SELECT a, b, a + SUM(a) OVER () FROM t GROUP BY a,b WITH ROLLUP;
--#
-- source: t/olap.test:1079
SELECT (a+1) IS NULL, GROUPING(a+1) FROM t1 GROUP BY a+1 WITH ROLLUP;
--#
-- source: t/olap.test:1090
SELECT a AS f1, 'w' AS f2 FROM t GROUP BY f1, f2 WITH ROLLUP HAVING ISNULL(f2);
--#
-- source: t/olap.test:1091
SELECT a AS f1, 'w' AS f2 FROM t GROUP BY f1, f2 WITH ROLLUP HAVING ISNULL(f1);
--#
-- source: t/olap.test:1092
SELECT a AS f1, 'w' AS f2 FROM t GROUP BY f1, f2 WITH ROLLUP HAVING GROUPING(f2)=1;
--#
-- source: t/olap.test:1093
SELECT a AS f1, 'w' AS f2 FROM t GROUP BY f1, f2 WITH ROLLUP HAVING GROUPING(f2)=0;
--#
-- source: t/olap.test:1094
SELECT a AS f1, 'w' AS f2 FROM t GROUP BY f1, f2 WITH ROLLUP HAVING GROUPING(f1)=0;
--#
-- source: t/olap.test:1099
SELECT a = 3,          a AS f1 FROM t GROUP BY f1 WITH ROLLUP;
--#
-- source: t/olap.test:1100
SELECT a = 3 or a = 3, a AS f1 FROM t GROUP BY f1 WITH ROLLUP;
--#
-- source: t/olap.test:1109
INSERT INTO t1 VALUES (2, 10), (3, NULL);
--#
-- source: t/olap.test:1111
SELECT DISTINCT COUNT(*), f1+f2 FROM t1 GROUP BY f1+F2 WITH ROLLUP;
--#
-- source: t/olap.test:1112
SELECT COUNT(*), f1+f2 FROM t1 GROUP BY f1+F2 WITH ROLLUP;
--#
-- source: t/olap.test:1118
CREATE TABLE t1 ( f1 VARCHAR(10) COLLATE utf8mb4_da_0900_ai_ci );
--#
-- source: t/olap.test:1119
CREATE TABLE t2 AS SELECT f1, COUNT(*) FROM t1 GROUP BY f1 WITH ROLLUP;
--#
-- source: t/olap.test:1129
INSERT INTO t1 VALUES (1,1), (1,2), (2,3), (2,4);
--#
-- source: t/olap.test:1130
SELECT a, b, 2*a+b, SUM(a+b) OVER () FROM t1 GROUP BY a, b WITH ROLLUP;
--#
-- source: t/olap.test:1137
CREATE TABLE IF NOT EXISTS t1 (a DECIMAL(6,3));
--#
-- source: t/olap.test:1138
INSERT INTO t1 VALUES (1.1);
--#
-- source: t/olap.test:1139
SELECT a FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:1146
CREATE TABLE t1 (f1 INTEGER,f2 INTEGER);
--#
-- source: t/olap.test:1148
SELECT f1, SUM(f2) FROM t1 GROUP BY f1 WITH ROLLUP HAVING SUM(f2) IS NOT NULL;
--#
-- source: t/olap.test:1156
CREATE VIEW v1 AS SELECT f1 FROM t1 GROUP BY f1 WITH ROLLUP;
--#
-- source: t/olap.test:1167
SELECT ( SELECT 'a' ) AS f1
  FROM t1 AS alias1, t1 alias2
  GROUP BY f1 WITH ROLLUP
  HAVING f1 < 7;
--#
-- source: t/olap.test:1177
CREATE TABLE t1 ( i INTEGER NOT NULL PRIMARY KEY );
--#
-- source: t/olap.test:1179
SELECT DISTINCT i FROM t1 WHERE i = 1 GROUP BY i WITH ROLLUP;
--#
-- source: t/olap.test:1186
CREATE TABLE t1 ( a TIME );
--#
-- source: t/olap.test:1201
CREATE TABLE t1 (f1 INTEGER PRIMARY KEY);
--#
-- source: t/olap.test:1202
INSERT INTO t1 values (1);
--#
-- source: t/olap.test:1205
SELECT CONCAT(INSTR(f1,'w')) FROM t1 GROUP BY f1 WITH ROLLUP;
--#
-- source: t/olap.test:1221
CREATE TABLE t1 ( a VARCHAR(10), b TIMESTAMP );
--#
-- source: t/olap.test:1223
SELECT
  REPLACE( IF( t2.a = t2.b, _latin1 'a', 'e'), 'd', 'b' )
FROM
  t1, t1 AS t2
GROUP BY
  REPLACE( IF( t2.a = t2.b, _latin1 'a', 'e'), 'd', 'b' )
WITH ROLLUP;
--#
-- source: t/olap.test:1231
SELECT
  REPLACE( IF( t2.a = t2.b, _latin1 'a', 'e'), 'd', 'b' ) AS rep,
  GROUPING(REPLACE( IF( t2.a = t2.b, _latin1 'a', 'e'), 'd', 'b' )) AS grp
FROM
  t1, t1 AS t2
GROUP BY
  REPLACE( IF( t2.a = t2.b, _latin1 'a', 'e'), 'd', 'b' )
WITH ROLLUP;
--#
-- source: t/olap.test:1247
INSERT INTO t1 VALUES (2020, 2);
--#
-- source: t/olap.test:1252
SELECT a, GROUPING(a) AS ga
  FROM t1 JOIN t2 USING (b)
  GROUP BY a WITH ROLLUP
  HAVING ga = 0;
--#
-- source: t/olap.test:1264
INSERT INTO t VALUES (NULL), (0), (1), (2), (3);
--#
-- source: t/olap.test:1266
SELECT DISTINCT x AS a, x AS b FROM t GROUP BY a, b WITH ROLLUP;
--#
-- source: t/olap.test:1273
CREATE TABLE t (id BIGINT AUTO_INCREMENT PRIMARY KEY, i1 INT, i2 INT, i3 INT, s1 VARCHAR(20), s2 VARCHAR(20)) ENGINE=INNODB;
--#
-- source: t/olap.test:1284
SELECT DISTINCT t1.i1, t1.i2 FROM t AS t1 JOIN t AS t2 ON t1.i3 = t2.i2 GROUP BY t1.i1, t1.i2 WITH ROLLUP ORDER BY t1.i1, t1.i2;
--#
-- source: t/olap.test:1285
SELECT DISTINCT i1, i2, GROUPING(i1), GROUPING(i2), GROUPING(i1+i2), GROUPING(i1) + GROUPING(i2) FROM t GROUP BY i1, i2, i1 + i2 WITH ROLLUP ORDER BY i1, i2, i1+i2;
--#
-- source: t/olap.test:1287
SELECT DISTINCT i1, i2, GROUPING(i1), GROUPING(i2) FROM t GROUP BY i1, i2 WITH ROLLUP ORDER BY i1, i2, GROUPING(i1+i2);
--#
-- source: t/olap.test:1296
SELECT 1 FROM t AS t1, t AS t2,
(SELECT DISTINCT GROUPING(t3.x) FROM t AS t3, t AS t4
 GROUP BY ROLLUP(t3.x)) AS dt;
--#
-- source: t/olap.test:1305
CREATE TABLE t(x TEXT);
--#
-- source: t/olap.test:1306
INSERT INTO t VALUES ('a'), ('b'), ('b');
--#
-- source: t/olap.test:1322
CREATE TABLE t(i INTEGER);
--#
-- source: t/olap.test:1334
CREATE TABLE t1 (f1 JSON);
--#
-- source: t/olap.test:1351
SELECT a, COUNT(*) FROM t GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:1352
SELECT GROUPING(a), a, COUNT(*) FROM t GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:1356
CREATE TABLE t1 (a INT NOT NULL,
                 b INT NOT NULL,
                 c INT NOT NULL);
--#
-- source: t/olap.test:1359
SELECT a, b, c, COUNT(*) AS count FROM t1 GROUP BY a, b, c WITH ROLLUP;
--#
-- source: t/olap.test:1367
SELECT SUM(TAN(0)) OVER() FROM t1 GROUP BY TAN(0) WITH ROLLUP;
--#
-- source: t/olap.test:1374
INSERT INTO t VALUES (NULL);
--#
-- source: t/olap.test:1375
SELECT a, GROUPING(a),
       COUNT(*),
       COUNT(*) OVER(),
       COUNT(a) OVER() 
FROM t GROUP BY a WITH ROLLUP
ORDER BY a;
--#
-- source: t/olap.test:1389
SELECT SUM(UTC_DATE()) OVER() FROM t1 GROUP BY UTC_DATE() WITH ROLLUP;
--#
-- source: t/olap.test:1397
CREATE TABLE t1 (f1 INTEGER, f2 INTEGER, PRIMARY KEY (f1));
--#
-- source: t/olap.test:1457
INSERT INTO t1 VALUES (1,1), (1,2), (2,1);
--#
-- source: t/olap.test:1458
SELECT GROUPING(f1) FROM t1 GROUP BY f1;
--#
-- source: t/olap.test:1460
SELECT GROUPING(f2) FROM t1 GROUP BY f1;
--#
-- source: t/olap.test:1462
SELECT GROUPING(f3) FROM t1 GROUP BY f1;
--#
-- source: t/olap.test:1464
SELECT f1, f2, GROUPING(f3) FROM t1 GROUP BY f1;
--#
-- source: t/olap.test:1465
SELECT f1, f1+GROUPING(f1) FROM t1 GROUP BY f1;
--#
-- source: t/olap.test:1466
SELECT f1 FROM t1 GROUP BY f1 HAVING GROUPING(f1) = 0;
--#
-- source: t/olap.test:1468
SELECT f1 FROM t1 GROUP BY f1 HAVING GROUPING(f2) = 0;
--#
-- source: t/olap.test:1469
SELECT f1 FROM t1 GROUP BY f1 HAVING f1+GROUPING(f1) = 0;
--#
-- source: t/olap.test:1470
SELECT f1 FROM t1 GROUP BY f1 ORDER BY GROUPING(f1);
--#
-- source: t/olap.test:1471
SELECT SUM(f1) OVER(PARTITION BY GROUPING(f1)) FROM t1 GROUP BY f1;
--#
-- source: t/olap.test:1473
SELECT SUM(f1) OVER(PARTITION BY GROUPING(f2)) FROM t1 GROUP BY f1;
--#
-- source: t/olap.test:1475
SELECT f1 FROM t1 GROUP BY f1 ORDER BY GROUPING(f2);
--#
-- source: t/olap.test:1477
SELECT f1 FROM t1 GROUP BY f1 ORDER BY GROUPING(f1+f1);
--#
-- source: t/olap.test:1478
SELECT 1 FROM t1 GROUP BY (f1+f1) ORDER BY GROUPING(f1+f1);
--#
-- source: t/olap.test:1485
CREATE TABLE t1 (i int, j INT);
--#
-- source: t/olap.test:1492
INSERT INTO t1 VALUES (1, 2), (2,3),  (1, 2),  (1, 2),  (3, 4), (4,3);
--#
-- source: t/olap.test:1529
CREATE TABLE t1 (`col_date3` date DEFAULT NULL) ENGINE = InnoDB;
--#
-- source: t/olap.test:1531
CREATE TABLE t2 (`col_date3` date DEFAULT NULL) ENGINE = InnoDB;
--#
-- source: t/olap.test:1569
CREATE TABLE t1 (
  `pk` int NOT NULL AUTO_INCREMENT,
  `col_int` int DEFAULT NULL,
  `col_int_key` int DEFAULT NULL,
  `col_varchar_key` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`pk`),
  KEY `idx_CC_col_int_key` (`col_int_key`),
  KEY `idx_CC_col_varchar_key` (`col_varchar_key`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
--#
-- source: t/olap.test:1595
CREATE TABLE t (pk int PRIMARY KEY);
--#
-- source: t/olap.test:1597
INSERT INTO t VALUES
(1),(2),(3),(4),(5),(6),(7),(8),(9),(10),(11),
(12),(13),(14),(15),(16),(17),(18),(19),(20);
--#
-- source: t/olap.test:1614
INSERT INTO t VALUES (1), (2);
--#
-- source: t/olap_myisam.test:14
CREATE TABLE t1 (a INTEGER) ENGINE=InnoDB;
--#
-- source: t/olap_myisam.test:15
CREATE TABLE t2 (c INTEGER) ENGINE=MyISAM;
--#
-- source: t/olap_myisam.test:17
INSERT INTO t1 VALUES (7),(8);
--#
-- source: t/olap_myisam.test:18
INSERT INTO t2 VALUES (-3);
--#
-- source: t/olap_myisam.test:20
SELECT c, a, SUM(c) OVER () FROM t1,t2 GROUP BY c,a WITH ROLLUP;
--#
-- source: t/olap_myisam.test:28
CREATE TABLE t1 (pk INTEGER, PRIMARY KEY (pk))ENGINE= MYISAM;
--#
-- source: t/olap_myisam.test:29
CREATE TABLE t2 (pk INTEGER, PRIMARY KEY (pk))ENGINE= MYISAM;
--#
-- source: t/olap_myisam.test:33
SELECT GROUPING(alias2.pk) AS field2 FROM t2 AS alias1 LEFT JOIN t1 AS alias2
  ON 0 GROUP BY alias2.pk WITH ROLLUP ORDER BY GROUPING(alias2.pk);
--#
-- source: t/olap_myisam.test:38
CREATE TABLE t1 (
pk INTEGER NOT NULL AUTO_INCREMENT,
col_varchar_key varchar(1) DEFAULT NULL,
PRIMARY KEY (pk),
KEY col_varchar_key (col_varchar_key)
);
--#
-- source: t/olap_myisam.test:45
INSERT INTO t1 VALUES (12,'a'),(16,'c'),(3,'d'),(20,'g'),(6,'h'),(15,'h'),
(4,'i'),(19,'l'),(7,'p'),(9,'p'),(17,'q'),(13,'r'),(5,'t'),(14,'u'),(8,'v'),
(10,'w'),(2,'x'),(18,'x'),(1,'z'),(11,'z');
--#
-- source: t/olap_myisam.test:49
CREATE TABLE t2(
pk INTEGER NOT NULL AUTO_INCREMENT,
PRIMARY KEY (pk)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/olap_myisam.test:56
SELECT  CONCAT(alias1.col_varchar_key,1) AS field1 FROM t1 AS alias1
 RIGHT JOIN t2 ON (alias1.pk = 1) GROUP BY field1 WITH ROLLUP HAVING
 field1 >= 'n' ORDER BY field1;
--#
-- source: t/olap_myisam.test:62
CREATE TABLE t1 (
  pk INTEGER NOT NULL AUTO_INCREMENT,
  col_int INTEGER DEFAULT NULL,
  PRIMARY KEY (pk)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/olap_myisam.test:70
SELECT ((table1.col_int) * (table1.col_int)) AS field2 FROM (t1 AS table1)
  WHERE (table1.col_int != 1 OR table1.pk) GROUP BY field2 WITH ROLLUP
  HAVING (field2 <> 239 ) ORDER BY GROUPING(field2);
--#
-- source: t/openssl_1.test:8
A partial dump from a server that has GTIDs
A dump from a server that has GTIDs enabled
;
--#
-- source: t/openssl_1.test:20
insert into t1 values (5);
--#
-- source: t/openssl_1.test:167
DROP TABLE IF EXISTS thread_status;
--#
-- source: t/opt_costmodel.test:24
CREATE TABLE t1 (
  i1 INTEGER,
  i2 INTEGER,
  i3 INTEGER,
  KEY(i1,i2)
) ENGINE=InnoDB;
--#
-- source: t/opt_costmodel.test:31
INSERT INTO t1 VALUES (1, 1, 1), (1, 1, 1),(1, 1, 1),(1, 1, 1),
                      (2, 2, 1), (2, 2, 1),(2, 2, 1),(2, 2, 1),
                      (3, 3, 1), (3, 3, 1),(3, 3, 1),(3, 3, 1);
--#
-- source: t/opt_costmodel.test:104
UPDATE mysql.server_cost
SET cost_value = 2 * cost_value;
--#
-- source: t/opt_costmodel.test:107
UPDATE mysql.engine_cost
SET cost_value = 2 * cost_value;
--#
-- source: t/opt_costmodel.test:111
SELECT cost_name, cost_value FROM mysql.server_cost;
--#
-- source: t/opt_costmodel.test:112
SELECT cost_name, cost_value FROM mysql.engine_cost;
--#
-- source: t/opt_costmodel.test:133
UPDATE mysql.server_cost
SET cost_value=DEFAULT;
--#
-- source: t/opt_costmodel.test:136
UPDATE mysql.engine_cost
SET cost_value=DEFAULT;
--#
-- source: t/opt_costmodel.test:148
CREATE TABLE t1 (
  pk INTEGER PRIMARY KEY,
  a INTEGER,
  b INTEGER,
  c CHAR(255),
  UNIQUE KEY k1 (a)
);
--#
-- source: t/opt_costmodel.test:156
INSERT INTO t1 VALUES (1, 1, NULL, "Abc"), (2, 2, NULL, "Abc"),
                      (3, 3, NULL, "Abc"), (4, 4, NULL, "Abc");
--#
-- source: t/opt_costmodel.test:158
INSERT INTO t1 SELECT a + 4, a + 4, b, c FROM t1;
--#
-- source: t/opt_costmodel.test:159
INSERT INTO t1 SELECT a + 8, a + 8, b, c FROM t1;
--#
-- source: t/opt_costmodel.test:160
INSERT INTO t1 SELECT a + 16, a + 16, b, c FROM t1;
--#
-- source: t/opt_costmodel.test:161
INSERT INTO t1 SELECT a + 32, a + 32, b, c FROM t1;
--#
-- source: t/opt_costmodel.test:162
INSERT INTO t1 SELECT a + 64, a + 64, b, c FROM t1;
--#
-- source: t/opt_costmodel.test:163
INSERT INTO t1 SELECT a + 128, a + 128, b, c FROM t1;
--#
-- source: t/opt_costmodel.test:165
CREATE TABLE t2 (
  d INTEGER PRIMARY KEY,
  e INTEGER
);
--#
-- source: t/opt_costmodel.test:234
UPDATE mysql.server_cost
SET cost_value = 0.5 * cost_value;
--#
-- source: t/opt_costmodel.test:237
UPDATE mysql.engine_cost
SET cost_value = 0.5 * cost_value;
--#
-- source: t/opt_costmodel_flush.test:11
CREATE TABLE t0 (
  i1 INTEGER
);
--#
-- source: t/opt_costmodel_flush.test:18
CREATE TABLE t1 (
  pk INTEGER PRIMARY KEY,
  i1 INTEGER NOT NULL,
  c1 CHAR(250),
  c2 CHAR(250),
  c3 CHAR(250),
  c4 CHAR(250),
  INDEX i1_key (i1)
) ENGINE=InnoDB;
--#
-- source: t/opt_costmodel_flush.test:34
INSERT INTO t1
SELECT a0.i1 + 10 * a1.i1, a0.i1, 'abc', 'def', 'ghi', 'jkl'
FROM t0 AS a0, t0 AS a1 ORDER BY a0.i1, a1.i1;
--#
-- source: t/opt_costmodel_flush.test:59
UPDATE mysql.server_cost
SET cost_value=0.4
WHERE cost_name="row_evaluate_cost";
--#
-- source: t/opt_costmodel_flush.test:88
UPDATE mysql.server_cost
SET cost_value=0.2
WHERE cost_name="row_evaluate_cost";
--#
-- source: t/opt_costmodel_flush.test:123
UPDATE mysql.server_cost
SET cost_value=0.1
WHERE cost_name="key_compare_cost";
--#
-- source: t/opt_costmodel_flush.test:153
SELECT * FROM t1
WHERE i1 IN (SELECT i1 FROM t1);
--#
-- source: t/opt_costmodel_flush.test:161
UPDATE mysql.server_cost
SET cost_value=10.0
WHERE cost_name="memory_temptable_create_cost";
--#
-- source: t/opt_costmodel_flush.test:199
UPDATE mysql.server_cost
SET cost_value=0.2
WHERE cost_name="memory_temptable_row_cost";
--#
-- source: t/opt_costmodel_flush.test:239
SELECT * FROM t1
WHERE c1 IN (SELECT c1 FROM t1);
--#
-- source: t/opt_costmodel_flush.test:247
UPDATE mysql.server_cost
SET cost_value=40.0
WHERE cost_name="disk_temptable_create_cost";
--#
-- source: t/opt_costmodel_flush.test:287
UPDATE mysql.server_cost
SET cost_value=1.0
WHERE cost_name="disk_temptable_row_cost";
--#
-- source: t/opt_costmodel_flush.test:329
UPDATE mysql.engine_cost
SET cost_value=0.5
WHERE cost_name="memory_block_read_cost";
--#
-- source: t/opt_costmodel_myisam.test:18
UPDATE mysql.engine_cost
SET cost_value=2
WHERE cost_name="io_block_read_cost";
--#
-- source: t/opt_costmodel_myisam.test:25
SELECT engine_name, device_type, cost_name, cost_value
FROM mysql.engine_cost
WHERE cost_name="memory_block_read_cost"
   OR cost_name="io_block_read_cost";
--#
-- source: t/opt_costmodel_myisam.test:32
CREATE TABLE t1 (
  i1 INTEGER,
  c1 CHAR(200),
  INDEX idx (i1)
) ENGINE=MyISAM;
--#
-- source: t/opt_costmodel_myisam.test:38
INSERT INTO t1 VALUES (1, "Ullensvang"), (2, "Odda"), (3, "Jondal");
--#
-- source: t/opt_costmodel_pfs.test:11
SELECT * FROM performance_schema.setup_instruments
WHERE NAME LIKE 'Wait/Synch/Mutex/sql/Cost_constant_cache%';
--#
-- source: t/opt_costmodel_restart.test:13
SELECT cost_name,cost_value FROM mysql.server_cost;
--#
-- source: t/opt_costmodel_restart.test:14
SELECT engine_name,cost_name,cost_value FROM mysql.engine_cost;
--#
-- source: t/opt_costmodel_restart.test:26
CREATE TABLE t1_innodb (
  pk INTEGER PRIMARY KEY,
  i1 INTEGER NOT NULL,
  c1 CHAR(250),
  c2 CHAR(250),
  c3 CHAR(250),
  c4 CHAR(250),
  INDEX i1_key (i1)
) ENGINE=InnoDB;
--#
-- source: t/opt_costmodel_restart.test:42
INSERT INTO t1_innodb
SELECT a0.i1 + 10 * a1.i1, a0.i1, 'abc', 'def', 'ghi', 'jkl'
FROM t0 AS a0, t0 AS a1 ORDER BY a0.i1, a1.i1;
--#
-- source: t/opt_costmodel_restart.test:66
UPDATE mysql.engine_cost
SET cost_value=2.0
WHERE cost_name="memory_block_read_cost";
--#
-- source: t/opt_costmodel_restart.test:70
UPDATE mysql.engine_cost
SET cost_value=2.0
WHERE cost_name="io_block_read_cost";
--#
-- source: t/opt_costmodel_restart.test:79
SELECT engine_name, cost_name, cost_value FROM mysql.engine_cost;
--#
-- source: t/opt_costmodel_restart.test:121
DELETE FROM mysql.engine_cost
WHERE engine_name NOT LIKE "default";
--#
-- source: t/opt_costmodel_restart.test:127
DROP TABLE t0, t1_innodb;
--#
-- source: t/opt_costmodel_restart_myisam.test:29
CREATE TABLE t1_myisam (
  pk INTEGER PRIMARY KEY,
  i1 INTEGER NOT NULL,
  c1 CHAR(250),
  c2 CHAR(250),
  c3 CHAR(250),
  c4 CHAR(250),
  INDEX i1_key (i1)
) ENGINE=MyISAM;
--#
-- source: t/opt_costmodel_restart_myisam.test:45
INSERT INTO t1_myisam
SELECT a0.i1 + 10 * a1.i1, a0.i1, 'abc', 'def', 'ghi', 'jkl'
FROM t0 AS a0, t0 AS a1 ORDER BY a0.i1, a1.i1;
--#
-- source: t/opt_costmodel_restart_myisam.test:131
DROP TABLE t0, t1_myisam;
--#
-- source: t/opt_costmodel_tables.test:12
SELECT * FROM mysql.server_cost;
--#
-- source: t/opt_costmodel_tables.test:28
SELECT * FROM mysql.engine_cost;
--#
-- source: t/opt_costmodel_tables.test:45
UPDATE mysql.server_cost
SET cost_value=0.1
WHERE cost_name="row_evaluate_cost";
--#
-- source: t/opt_costmodel_tables.test:50
SELECT *
FROM mysql.server_cost
WHERE cost_name="row_evaluate_cost";
--#
-- source: t/opt_costmodel_tables.test:55
UPDATE mysql.server_cost
SET cost_value=DEFAULT
WHERE cost_name="row_evaluate_cost";
--#
-- source: t/opt_costmodel_tables.test:73
DELETE FROM mysql.server_cost
WHERE cost_name="lunch_cost";
--#
-- source: t/opt_costmodel_tables.test:100
UPDATE mysql.engine_cost
SET cost_value=0.1
WHERE cost_name="io_block_read_cost";
--#
-- source: t/opt_costmodel_tables.test:105
SELECT *
FROM mysql.engine_cost
WHERE cost_name="io_block_read_cost";
--#
-- source: t/opt_costmodel_tables.test:110
UPDATE mysql.engine_cost
SET cost_value=DEFAULT
WHERE cost_name="io_block_read_cost";
--#
-- source: t/opt_costmodel_tables.test:129
DELETE FROM mysql.engine_cost
WHERE cost_name LIKE "lunch_cost%";
--#
-- source: t/opt_costmodel_tables.test:146
DELETE FROM mysql.engine_cost
WHERE cost_name="lunch_cost";
--#
-- source: t/opt_costmodel_tables.test:169
CREATE TABLE server_cost_tmp (
  cost_name VARCHAR(64) NOT NULL,
  last_update TIMESTAMP
);
--#
-- source: t/opt_costmodel_tables.test:174
CREATE TABLE engine_cost_tmp (
  cost_name VARCHAR(64) NOT NULL,
  last_update TIMESTAMP
);
--#
-- source: t/opt_costmodel_tables.test:180
INSERT INTO server_cost_tmp
SELECT cost_name, last_update FROM mysql.server_cost;
--#
-- source: t/opt_costmodel_tables.test:182
INSERT INTO engine_cost_tmp
SELECT cost_name, last_update FROM mysql.engine_cost;
--#
-- source: t/opt_costmodel_tables.test:198
SELECT mysql.server_cost.cost_name
FROM mysql.server_cost JOIN server_cost_tmp 
  ON mysql.server_cost.cost_name = server_cost_tmp.cost_name
WHERE mysql.server_cost.last_update > server_cost_tmp.last_update;
--#
-- source: t/opt_costmodel_tables.test:218
SELECT mysql.engine_cost.cost_name
FROM mysql.engine_cost JOIN engine_cost_tmp 
  ON mysql.engine_cost.cost_name = engine_cost_tmp.cost_name
WHERE mysql.engine_cost.last_update > engine_cost_tmp.last_update;
--#
-- source: t/opt_costmodel_tables.test:228
DROP TABLE server_cost_tmp, engine_cost_tmp;
--#
-- source: t/opt_costmodel_tables.test:235
SELECT COUNT(*) FROM mysql.server_cost WHERE default_value IS NULL;
--#
-- source: t/opt_costmodel_tables.test:236
SELECT COUNT(*) FROM mysql.engine_cost WHERE default_value IS NULL;
--#
-- source: t/opt_costmodel_tables.test:240
UPDATE mysql.server_cost SET default_value = 1.0;
--#
-- source: t/opt_costmodel_tables.test:242
UPDATE mysql.engine_cost SET default_value = 1.0;
--#
-- source: t/opt_costmodel_upgrade.test:16
ALTER TABLE mysql.server_cost DROP COLUMN default_value;
--#
-- source: t/opt_costmodel_upgrade.test:17
ALTER TABLE mysql.engine_cost DROP COLUMN default_value;
--#
-- source: t/opt_costmodel_warnings.test:70
UPDATE mysql.server_cost
SET cost_value=-1.0
WHERE cost_name="row_evaluate_cost";
--#
-- source: t/opt_costmodel_warnings.test:75
UPDATE mysql.server_cost
SET cost_value=0.0
WHERE cost_name="key_compare_cost";
--#
-- source: t/opt_costmodel_warnings.test:88
DELETE FROM mysql.server_cost
WHERE cost_name LIKE "lunch_cost%";
--#
-- source: t/opt_costmodel_warnings.test:91
UPDATE mysql.server_cost
SET cost_value=NULL
WHERE cost_name="row_evaluate_cost";
--#
-- source: t/opt_costmodel_warnings.test:95
UPDATE mysql.server_cost
SET cost_value=NULL
WHERE cost_name="key_compare_cost";
--#
-- source: t/opt_costmodel_warnings.test:116
UPDATE mysql.engine_cost
SET cost_value=0.0
WHERE cost_name="io_block_read_cost";
--#
-- source: t/opt_costmodel_warnings.test:141
UPDATE mysql.engine_cost
SET cost_value=NULL;
--#
-- source: t/opt_costmodel_warnings.test:144
DELETE FROM mysql.engine_cost
WHERE device_type = -1;
--#
-- source: t/opt_costmodel_warnings.test:147
DELETE FROM mysql.engine_cost
WHERE engine_name LIKE "Falcon";
--#
-- source: t/opt_hints_join_order.test:4
INSERT INTO t1 VALUES (9),(0), (7);
--#
-- source: t/opt_hints_join_order.test:10
CREATE TABLE t3 (f1 INT NOT NULL);
--#
-- source: t/opt_hints_join_order.test:11
INSERT INTO t3 VALUES (9),(0), (7), (4), (5);
--#
-- source: t/opt_hints_join_order.test:13
CREATE TABLE t4 (f1 INT NOT NULL);
--#
-- source: t/opt_hints_join_order.test:14
INSERT INTO t4 VALUES (0), (7);
--#
-- source: t/opt_hints_join_order.test:16
CREATE TABLE t5 (f1 INT NOT NULL, PRIMARY KEY(f1));
--#
-- source: t/opt_hints_join_order.test:17
INSERT INTO t5 VALUES (7);
--#
-- source: t/opt_hints_join_order.test:19
CREATE TABLE t6(f1 INT NOT NULL, PRIMARY KEY(f1));
--#
-- source: t/opt_hints_join_order.test:20
INSERT INTO t6 VALUES (7);
--#
-- source: t/opt_hints_join_order.test:213
DROP TABLE t1, t2, t3, t4 ,t5, t6;
--#
-- source: t/opt_hints_join_order.test:220
CREATE TABLE t4 (f1 INT);
--#
-- source: t/opt_hints_join_order.test:222
EXPLAIN SELECT   1  FROM t1
    JOIN t2 ON 1
      RIGHT JOIN t3 ON 1
    JOIN t4 ON  1;
--#
-- source: t/opt_hints_join_order.test:259
CREATE TABLE t1
(
  f1 INT(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (f1)
);
--#
-- source: t/opt_hints_join_order.test:265
CREATE TABLE t2
(
  f1 INT(11) DEFAULT NULL
);
--#
-- source: t/opt_hints_join_order.test:270
CREATE TABLE t3
(
  f1 INT(11) DEFAULT NULL
);
--#
-- source: t/opt_hints_join_order.test:315
CREATE TABLE t1(f1 INT) ENGINE=MyISAM;
--#
-- source: t/opt_hints_join_order.test:318
CREATE TABLE t2(f1 INT) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:321
EXPLAIN SELECT   1 FROM t1 JOIN t2 ON t1.f1 = t2.f1;
--#
-- source: t/opt_hints_join_order.test:331
CREATE TABLE t1 (
f1 int(11) NOT NULL AUTO_INCREMENT,
f2 varchar(255) DEFAULT NULL,
PRIMARY KEY (f1));
--#
-- source: t/opt_hints_join_order.test:336
CREATE TABLE t2 (
f1 int(11) NOT NULL AUTO_INCREMENT,
f2 varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
f3 varchar(10) DEFAULT NULL,
PRIMARY KEY (f1),
KEY f3(f3));
--#
-- source: t/opt_hints_join_order.test:343
EXPLAIN SELECT   t2.f3 FROM t2 LEFT JOIN t1
 ON t2.f1 = t1.f1 WHERE t1.f2 NOT LIKE ('FMGAU') OR t2.f2 > 't';
--#
-- source: t/opt_hints_join_order.test:349
CREATE TABLE t1
(
  f1 int(11) DEFAULT NULL,
  KEY f1 (f1)
);
--#
-- source: t/opt_hints_join_order.test:355
CREATE TABLE t2
(
  f1 int(11) DEFAULT NULL,
  f2 varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  KEY f2 (f2),
  KEY f1 (f1)
);
--#
-- source: t/opt_hints_join_order.test:363
CREATE TABLE t3 (
  f1 int(11) DEFAULT NULL,
  f2 varchar(255) CHARACTER SET cp932 DEFAULT NULL,
  KEY f1 (f1),
  KEY f2 (f2)
);
--#
-- source: t/opt_hints_join_order.test:370
EXPLAIN SELECT   t3.f1
  FROM ( t2 INNER JOIN t3 ON t3.f2 = t2.f2 LEFT JOIN t1 ON t1.f1 = t3.f1 )
   WHERE NOT (t2.f1 >= 7);
--#
-- source: t/opt_hints_join_order.test:380
CREATE TABLE t1 (
  f1 INT(11) NOT NULL AUTO_INCREMENT,
  f2 INT(11) DEFAULT NULL,
  PRIMARY KEY (f1)
);
--#
-- source: t/opt_hints_join_order.test:386
CREATE TABLE t2 (
  f1 INT(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (f1)
);
--#
-- source: t/opt_hints_join_order.test:391
EXPLAIN SELECT   t2.f1 FROM t1 JOIN t2 ON t1.f2 = t2.f1;
--#
-- source: t/opt_hints_join_order.test:395
CREATE TABLE t1
(
  f1 DATETIME,
  f2 DATE,
  f3 VARCHAR(1),
  KEY (f1)
) ENGINE=myisam;
--#
-- source: t/opt_hints_join_order.test:403
CREATE TABLE t2
(
  f1 VARCHAR(1),
  f2 INT,
  f3 VARCHAR(1),
  KEY (f1)
) ENGINE=innodb;
--#
-- source: t/opt_hints_join_order.test:411
CREATE TABLE t3
(
  f1 VARCHAR(1),
  f2 DATE,
  f3 DATETIME,
  f4 INT
) ENGINE=myisam;
--#
-- source: t/opt_hints_join_order.test:419
EXPLAIN
UPDATE   t3 AS als1
   JOIN t1 AS als2 ON (als1.f3 = als2 .f1)
     JOIN t1 AS als3 ON (als1.f1 = als3.f3)
       RIGHT OUTER JOIN t3 AS als4 ON (als1.f3 = als4.f2)
SET als1.f4 = 'eogqjvbhzodzimqahyzlktkbexkhdwxwgifikhcgblhgswxyutepc'
WHERE ('i','b') IN (SELECT f3, f1 FROM t2 WHERE f2 <> f2 AND als2.f2 IS NULL);
--#
-- source: t/opt_hints_join_order.test:430
CREATE TABLE t1(
f1 VARCHAR(1)) ENGINE=myisam;
--#
-- source: t/opt_hints_join_order.test:433
CREATE TABLE t2(
f1 VARCHAR(1),
f2 VARCHAR(1),
f3 DATETIME,
KEY(f2)) ENGINE=innodb;
--#
-- source: t/opt_hints_join_order.test:439
CREATE TABLE t3(
f1 INT,
f2 DATE,
f3 VARCHAR(1),
KEY(f3)) ENGINE=myisam;
--#
-- source: t/opt_hints_join_order.test:445
CREATE TABLE t4(
f1 VARCHAR(1),
KEY(f1)) ENGINE=innodb;
--#
-- source: t/opt_hints_join_order.test:449
INSERT INTO t4 VALUES ('x'), (NULL), ('d'), ('x'), ('u');
--#
-- source: t/opt_hints_join_order.test:452
CREATE TABLE t5(
f1 VARCHAR(1),
KEY(f1) ) ENGINE=myisam;
--#
-- source: t/opt_hints_join_order.test:455
INSERT INTO t5 VALUES  (NULL), ('s'), ('c'), ('x'), ('z');
--#
-- source: t/opt_hints_join_order.test:457
EXPLAIN UPDATE   t3 AS alias1
  JOIN t5 ON (alias1.f3 = t5.f1)
    JOIN t3 AS alias3 ON (alias1.f2 = alias3.f2 )
      RIGHT OUTER JOIN t1 ON (alias1.f3 = t1.f1)
SET alias1.f1 = -1
WHERE ( 'v', 'o' )  IN
(SELECT DISTINCT t2.f1, t2.f2 FROM t4 RIGHT OUTER JOIN t2 ON (t4.f1 = t2.f1)
 WHERE t2.f3 BETWEEN '2001-10-04' AND '2003-05-15');
--#
-- source: t/opt_hints_join_order.test:468
CREATE TABLE t1 (
  f1 INT(11) DEFAULT NULL,
  f3 VARCHAR(1) DEFAULT NULL,
  f2 INT(11) DEFAULT NULL,
  KEY (f1)
) ENGINE=MyISAM;
--#
-- source: t/opt_hints_join_order.test:475
CREATE TABLE t2(
  f1 INT(11) DEFAULT NULL
) ENGINE=MyISAM;
--#
-- source: t/opt_hints_join_order.test:479
CREATE TABLE t3 (
  f1 VARCHAR(1) DEFAULT NULL,
  f2 VARCHAR(1) DEFAULT NULL,
  KEY (f2)
) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:486
EXPLAIN UPDATE  
  t1 AS ta1 JOIN t1 AS ta2 ON ta1.f1 = ta2.f1 RIGHT JOIN t2 ON (ta1.f1 = t2.f1)
SET ta1.f2 = '', ta2.f3 = ''
WHERE ('n', 'r') IN (SELECT f2, f1 FROM t3 WHERE f1 <> f2 XOR ta2.f3 IS NULL);
--#
-- source: t/opt_hints_join_order.test:494
CREATE TABLE t2(f1 VARCHAR(255) DEFAULT NULL, f2 INT(11) DEFAULT NULL,
  KEY (f1), KEY (f2)) charset latin1 ENGINE=MyISAM;
--#
-- source: t/opt_hints_join_order.test:497
CREATE TABLE t4(f1 INT(11) DEFAULT NULL, f2 INT(11) DEFAULT NULL, KEY (f1))
charset latin1 ENGINE=MyISAM;
--#
-- source: t/opt_hints_join_order.test:499
CREATE TABLE t5(f1 INT(11) NOT NULL AUTO_INCREMENT, f2 INT(11) DEFAULT NULL, PRIMARY KEY (f1))
charset latin1 ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:501
CREATE TABLE t6(f1 INT(11) NOT NULL AUTO_INCREMENT, PRIMARY KEY (f1))
charset latin1 ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:503
CREATE TABLE t7 (f1 VARCHAR(255) DEFAULT NULL)
charset latin1 ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:506
CREATE TABLE t10(f1 INT(11) NOT NULL AUTO_INCREMENT,f2 INT(11) DEFAULT NULL,f3 VARCHAR(10) DEFAULT NULL,
  PRIMARY KEY (f1),KEY (f2),KEY (f3)) charset latin1 ENGINE=MyISAM;
--#
-- source: t/opt_hints_join_order.test:509
CREATE TABLE t11(f1 INT(11) DEFAULT NULL,f2 VARCHAR(10) DEFAULT NULL,
  KEY (f1),KEY (f2)) charset latin1 ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:532
CREATE TABLE t1 (f1 VARCHAR(255) DEFAULT NULL, f2 VARCHAR(255) DEFAULT NULL,
  KEY (f1), KEY (f2)) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:535
CREATE TABLE t2(f1 VARCHAR(255) DEFAULT NULL, f2 INT(11) DEFAULT NULL,
  KEY (f1), KEY (f2)) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:538
CREATE TABLE t3(
  f1 INT(11) NOT NULL AUTO_INCREMENT, f2 VARCHAR(255) DEFAULT NULL,
  PRIMARY KEY (f1), KEY (f2)) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:542
CREATE TABLE t4(f1 INT(11) DEFAULT NULL, f2 INT(11) DEFAULT NULL, KEY (f1)) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:543
CREATE TABLE t6(f1 INT(11) NOT NULL AUTO_INCREMENT, PRIMARY KEY (f1)) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:544
CREATE TABLE t7 (f1 VARCHAR(255) DEFAULT NULL) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:546
CREATE TABLE t10(f1 INT(11) NOT NULL AUTO_INCREMENT,f2 INT(11) DEFAULT NULL,f3 VARCHAR(10) DEFAULT NULL,
  PRIMARY KEY (f1),KEY (f2),KEY (f3)) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:569
CREATE TABLE t1 (
f1 int(11) NOT NULL AUTO_INCREMENT,
f2 int(11) DEFAULT NULL,
f3 int(11) DEFAULT NULL,
PRIMARY KEY (f1),
KEY f2 (f2))
ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
--#
-- source: t/opt_hints_join_order.test:577
CREATE TABLE t2 (
f1 int(11) NOT NULL AUTO_INCREMENT,
f2 int(11) DEFAULT NULL,
f3 int(11) DEFAULT NULL,
PRIMARY KEY (f1),
KEY f2 (f2))
ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
--#
-- source: t/opt_hints_join_order.test:585
EXPLAIN SELECT   alias2.f3 AS field1
  FROM ( SELECT * FROM t1 ) AS alias1 JOIN ( SELECT * FROM t2 ) AS alias2
    ON alias1.f2 = alias2.f3
WHERE alias2.f2 IS NULL HAVING (field1 != 3 AND field1 >= 8);
--#
-- source: t/opt_hints_join_order.test:595
CREATE TABLE t1
(
  f1 int(11) NOT NULL AUTO_INCREMENT,
  f2 INT(11) DEFAULT NULL,
  PRIMARY KEY (f1)
);
--#
-- source: t/opt_hints_join_order.test:602
CREATE TABLE t2
(
  f1 int(11) NOT NULL AUTO_INCREMENT,
  f2 INT(11) DEFAULT NULL,
  PRIMARY KEY (f1),
  KEY (f2)
);
--#
-- source: t/opt_hints_join_order.test:610
EXPLAIN SELECT   t2.f1 FROM t1 JOIN t2 ON t1.f1 = t2.f2
  WHERE (t1.f2 > 5 AND t1.f1 <= 5);
--#
-- source: t/opt_hints_join_order.test:629
CREATE TABLE t1
(
  f1 INT(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (f1)
) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:635
CREATE TABLE t2
(
  f1 VARCHAR(1) DEFAULT NULL
) ENGINE=MyISAM;
--#
-- source: t/opt_hints_join_order.test:640
CREATE TABLE t3
(
  f1 VARCHAR(1) DEFAULT NULL
) ENGINE=MyISAM;
--#
-- source: t/opt_hints_join_order.test:645
EXPLAIN SELECT   t1.f1 FROM t1, t2
WHERE t2.f1 IN (SELECT t3.f1 FROM t3) AND t1.f1 = 183;
--#
-- source: t/opt_hints_join_order.test:654
CREATE TABLE t1(f1 INT(11) NOT NULL);
--#
-- source: t/opt_hints_join_order.test:657
CREATE TABLE t2
(
  f1 INT(11) NOT NULL AUTO_INCREMENT,
  f2 INT(11) DEFAULT NULL,
  PRIMARY KEY (f1),
  KEY (f2)
);
--#
-- source: t/opt_hints_join_order.test:664
INSERT INTO t2 VALUES (1, 7), (2, 1), (4, 7);
--#
-- source: t/opt_hints_join_order.test:666
CREATE TABLE t4(f1 INT DEFAULT NULL);
--#
-- source: t/opt_hints_join_order.test:672
SELECT
COUNT(*) FROM t1 JOIN t2 AS ta3 JOIN t2 AS ta4
WHERE ta4.f1 IN (SELECT   f1 FROM t4) AND
      ta3.f2 IN (SELECT   f2 FROM t2);
--#
-- source: t/opt_hints_join_order.test:710
DROP TABLE t1, t2, t4;
--#
-- source: t/opt_hints_lowercase.test:8
INSERT INTO t1 VALUES
(1,1),(2,2),(3,3);
--#
-- source: t/opt_hints_lowercase.test:11
CREATE TABLE T1 (f1 INT NOT NULL, f2 INT, f3 VARCHAR(32),
                PRIMARY KEY(f1), KEY f2_idx(f1), KEY f3_idx(f3));
--#
-- source: t/opt_hints_lowercase.test:13
INSERT INTO T1 VALUES
(1, 1, 'qwerty'), (2, 1, 'ytrewq'),
(3, 2, 'uiop'), (4, 2, 'poiu'), (5, 2, 'lkjh'),
(6, 2, 'uiop'), (7, 2, 'poiu'), (8, 2, 'lkjh'),
(9, 2, 'uiop'), (10, 2, 'poiu'), (11, 2, 'lkjh'),
(12, 2, 'uiop'), (13, 2, 'poiu'), (14, 2, 'lkjh');
--#
-- source: t/opt_hints_lowercase.test:19
INSERT INTO T1 SELECT f1 + 20, f2, f3 FROM T1;
--#
-- source: t/opt_hints_lowercase.test:20
INSERT INTO T1 SELECT f1 + 40, f2, f3 FROM T1;
--#
-- source: t/opt_hints_lowercase.test:25
EXPLAIN SELECT   * FROM t1 t1, T1 T1 WHERE T1.f1 between 1 and 3
AND t1.f2 = T1.f2;
--#
-- source: t/opt_hints_lowercase.test:30
DROP TABLE t1, T1;
--#
-- source: t/opt_hints_pfs.test:24
SELECT * FROM t1, t2;
--#
-- source: t/opt_hints_pfs.test:48
SELECT * FROM t2, t1;
--#
-- source: t/optimize_table.test:7
CREATE TABLE test01.tbl01 (id int primary key, a varchar(100));
--#
-- source: t/optimize_table.test:8
INSERT INTO test01.tbl01 SET id = 1, a = "xyz";
--#
-- source: t/optimize_table.test:11
SELECT COUNT(*)=1 FROM mysql.global_grants WHERE USER='root' AND priv='OPTIMIZE_LOCAL_TABLE';
--#
-- source: t/optimize_table.test:46
SELECT COUNT(*)=1 FROM mysql.global_grants WHERE USER='user01' AND priv='OPTIMIZE_LOCAL_TABLE';
--#
-- source: t/optimize_table.test:47
SELECT COUNT(*)=1 from INFORMATION_SCHEMA.USER_PRIVILEGES WHERE GRANTEE="'user01'@'localhost'" and PRIVILEGE_TYPE ="OPTIMIZE_LOCAL_TABLE";
--#
-- source: t/optimize_table.test:71
INSERT INTO mysql.global_grants VALUES('user02', 'localhost', 'OPTIMIZE_LOCAL_TABLE', 'Y');
--#
-- source: t/optimizer_bug12837084.test:11
CREATE TABLE t1 (
  col_varchar_1024_utf8_key varchar(1024),
  pk int,
  col_int_key int,
  col_int int,
  PRIMARY KEY (pk),
  KEY col_varchar_1024_utf8_key (col_varchar_1024_utf8_key(333)),
  KEY col_int_key (col_int_key)
) charset latin1;
--#
-- source: t/optimizer_bug12837084.test:21
INSERT INTO t1 VALUES
('pvg',1,5,773586944),('akl',2,NULL,NULL),('from',3,NULL,8),
('qmx',4,4,-693436416),('p',5,3,5),('want',6,-34930688,-1647247360),
('q',19,6,-805896192),('kov',20,7,NULL),('d',21,NULL,1752498176);
--#
-- source: t/optimizer_bug12837084.test:30
CREATE TABLE t2 (
  col_varchar_1024_utf8_key varchar(1024),
  col_int int,
  col_int_key int,
  pk int,
  PRIMARY KEY (pk),
  KEY col_varchar_1024_utf8_key (col_varchar_1024_utf8_key(255)),
  KEY col_int_key (col_int_key)
) charset latin1;
--#
-- source: t/optimizer_bug12837084.test:40
INSERT INTO t2 VALUES
('he',1,NULL,1),('y',551288832,NULL,2),('uac',NULL,166789120,3),
('jhu',-1002176512,NULL,4),('t',NULL,5,5),('z',1017970688,NULL,6),
('jnp',8,NULL,7),('up',-1243742208,-857014272,8),('q',8,NULL,9),
('hqn',NULL,0,10),('afk',5,NULL,11),('e',9,0,12),('noq',NULL,-239075328,13),
('they',7,NULL,14),('slb',NULL,NULL,15),('cxh',2,-599130112,16),
('it\'s',0,1571749888,17),('acx',8,-1055457280,18),('out',NULL,NULL,19),
('a',-1747648512,1182400512,20),('we',NULL,NULL,21),('I',NULL,1886846976,22),
('y',9,8,23),('something',8,NULL,24),('s',-738590720,NULL,25);
--#
-- source: t/optimizer_bug12837084.test:51
CREATE TABLE t3 (
  col_varchar_1024_utf8 varchar(1024),
  pk int,
  col_varchar_1024_latin1_key varchar(1024),
  col_varchar_1024_utf8_key varchar(1024),
  col_int int,
  PRIMARY KEY (pk),
  KEY col_varchar_1024_latin1_key (col_varchar_1024_latin1_key(1000)),
  KEY col_varchar_1024_utf8_key (col_varchar_1024_utf8_key(333))
) charset latin1;
--#
-- source: t/optimizer_bug12837084.test:63
INSERT INTO t3 VALUES
('nxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbrfmfnhqbgdorlshvmcbgmwjtvabjjujnpejevaahvattzdoyrcdhuopipfrnremgvkixcqhhyqbvwgfkedhkhjrjxdfzwywvlihysszxioksqoxhrnhleorevadbmkdkrcuaecfgwhjbltrmamphyfcrwgwrwcopcjzztsuacxcbmcjtkwdljofrqckbcqwgjrxqmmofrexhnjytqcakutgjwrfxaubfwnewarkbvecqyepiqbsbdapsjdsdvjgvbozrvbwdudngkxhaawixfsvgbevpmivovfajydafkbaahbozvylysfqpgtnaojrnrhfifbrlohyzqsigsnoqayhhwlstorvogfjznkssvkpsjtycgstwenmcsyuoavfraswnqjmdamsvghmzsvzxsjbaamjlmsaihmuckfniwlqadutvnqaskdgfviojrymdxncdfuka',1,'knxgvcphmpqaonbf','dknx',1108148224),
('ftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjiv',2,'lftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqg','was',1),
('u',3,'r','l',-1089929216),
('so',4,'qliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefel','see',8),
('could',5,'oh','had',5),
('i',6,'v','zpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbr',8),
('lnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbrfmfnhqbgdorlshvmcbgmwjtvabjjujnpejevaahvattzdoyrcdhuopipfrnremgvkixcqhhyqbvwgfkedhkhjrjxdfzwywvlihysszxioksqoxhrnhleorevadbmkdkrcuaecfgwhjbltrmamphyfcrwgwrwcopcjzztsuacxcbmcjtkwdljofrqckbcqwgjrxqmmofrexhnjytqcakutgjwrfxaubfwnewarkbvecqyepiqbsbda',7,'olnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbrfmfnhqbgdorlshvmcbgmwjtvabjjujnpejevaahvattzdoyrcdhuopipfrnremgvkixcqhhyqbvwgfkedhkhjrjxdfzwywvlihysszx','l',-813367296),
('jkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoow',8,'ok','tcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurw',3),
('m',9,'b','they',NULL),
('a',10,'up','z',NULL),
('ok',11,'yjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbrfmfnhqbgdorlshvmcbgmwjtvabjjujnpejevaahvattzdoyrcdhuopipfrnremgvkixcqhhyqbvwgfkedhkhjrjxdfzwywvlihysszxioksqoxhrnhleorevadbmkdkrcuaecfgwhjbltrmamphyfcrwgwrwcopcjzztsuacxcbmcjtkwdljofrqckbcqwgjrxqmmofrexhnjytqcakutgjwrfxaubfwnewarkbvecqyepiqbsbdapsjdsdvjgvbozrvbwdudngkxhaawixfsvgbevpmivovfajydafkbaahb','if',66322432),
('y',12,'okay','q',9),
('but',13,'hshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbrfmfnhqbgdorlshvmcbgmwjtvabjjujnpejevaahvattzdoyrcdhuopipfrnremgvkixcqhhyqbvwgfkedhkhjrjxdfzwywvlihysszxioksqoxhrnhleorevadbmkdkrcuaecfgwhjbltrmamphyfcrwgwrwcopcjzztsuacxcbmcjtkwdljofrqckbcqwgjrxqmmofrexhnjytqcakutgjwrfxaubfwnewarkbvecqyepi','ichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixat',NULL),
('had',14,'v','z',0),
('bvjichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvn',15,'time','why',-2018770944),
('a',16,'her','w',7),
('want',17,'v','some',-1528823808),
('about',18,'why','who',NULL),
('a',19,'psuoqenwelutabvjichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbrfmfnhqbgdorlshvmcbgmwjtvabjjujnpejevaahvattzdoyrcdhuopipfrnremgvkixcqhhyqbvwgfkedhkhjrjxdfzwywvlihysszxioksqoxhrnhleorevadbmkdkrcuaecfgwhjbltrmamphyfcrwgwrwcopcjzztsuacxcbmcjtkwdljofrqckbcqwgjrxqmmofrexhnjytqcakutgjwrfxaubfwnewarkbvecqyepiqbsbdapsjdsdvjgvbozrvbwdudngkxhaawixfsvgbevpmivovfajydafkbaahbozvylysfqpgtnaojrnrhfifbrlohyzqsigsnoqayhhwlstorvogfjznkssvkpsjtycgstwenmcsyuoavfraswnqjmdamsvghmzsvzxsjbaamjlmsaihmuckfniwlqadutvnqaskdgfviojrymdxncdfu','v',3),
('mpsuoqenwelutabvjichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbrfmfnhqbgdorlshvmcbgmwjtva',20,'and','l',3),
('l',21,'fijtmpsuoqenwelutabvjichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwa','cfijtmpsuoqenwelutabvjichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbrfmfnhqbgdorlshvmcbgmwjtvabjjujnpejevaahvattzdoyrcdhuopipfrnremgvkixcqhhyqbv',NULL),
('t',22,'v','vepbcfijtmpsuoqenwelutabvjichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmr',5),
('now',23,'g','pvepbcfijtmpsuoqenwelutabvjichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbrfmfnhqbgdorlshvmcbgmwjtvabjjujnpejevaahvattzdoyrcdhuopipfrnremgvkixcqhhyqbvwgfkedhkhjrjxdfzwywvlihysszxioksqoxhrnhleorevadbmkdkrcuaecfgwhjbltrmamphyfcrwgwrwcopcj',9),
('but',24,'she','raipvepbcfijtmpsuoqenwelutabvjichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijak',183435264),
('f',25,'tell','jklraipvepbcfijtmpsuoqenwelutabvjichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuef',NULL);
--#
-- source: t/optimizer_bug12837084.test:91
CREATE TABLE t4 (
  pk int,
  PRIMARY KEY (pk)
);
--#
-- source: t/optimizer_bug12837084.test:96
SELECT a2.col_int AS f1,a1.pk AS f2,a1.col_int_key AS f3
FROM
( 
   t2 AS a2
   RIGHT JOIN
   (  
      t3 AS a3
      LEFT JOIN
      (
         t4 AS a4
         LEFT OUTER JOIN
         t2 AS a5
         ON a4.pk = a5.col_int_key
      )
      ON a3.pk = a4.pk
   )
   ON a2.pk = a3.pk
)
LEFT JOIN
t1 AS a1
ON a1.col_varchar_1024_utf8_key = a2.col_varchar_1024_utf8_key
WHERE (a3.col_int > 7 AND a1.col_int = 8)
ORDER BY f1,f2,f3 DESC;
--#
-- source: t/optimizer_debug_sync.test:13
CREATE TABLE t(i INT NOT NULL PRIMARY KEY, f INT) ENGINE = InnoDB;
--#
-- source: t/optimizer_debug_sync.test:14
INSERT INTO t VALUES (1,1),(2,2);
--#
-- source: t/optimizer_debug_sync.test:17
UPDATE t SET f=100 WHERE i=2;
--#
-- source: t/optimizer_debug_sync.test:41
SELECT COUNT(*) = 2 FROM information_schema.processlist 
  WHERE state = 'Optimizing' and info = 'SELECT MAX(i) FROM t FOR UPDATE';
--#
-- source: t/optimizer_switch.test:11
select @@optimizer_switch;
--#
-- source: t/optimizer_switch.test:57
create table t1 (a1 char(8), a2 char(8));
--#
-- source: t/optimizer_switch.test:58
create table t2 (b1 char(8), b2 char(8));
--#
-- source: t/optimizer_switch.test:60
insert into t1 values ('1 - 00', '2 - 00');
--#
-- source: t/optimizer_switch.test:61
insert into t1 values ('1 - 01', '2 - 01');
--#
-- source: t/optimizer_switch.test:62
insert into t1 values ('1 - 02', '2 - 02');
--#
-- source: t/optimizer_switch.test:64
insert into t2 values ('1 - 01', '2 - 01');
--#
-- source: t/optimizer_switch.test:66
insert into t2 values ('1 - 02', '2 - 02');
--#
-- source: t/optimizer_switch.test:68
insert into t2 values ('1 - 03', '2 - 03');
--#
-- source: t/optimizer_switch.test:98
CREATE PROCEDURE p1 () BEGIN SELECT f1 FROM t1 WHERE f1 IN (SELECT f1 FROM t2); END|
delimiter ;|
CALL p1;
ALTER TABLE t2 CHANGE COLUMN f1 my_column INT;
CALL p1;
DROP PROCEDURE p1;
--echo 
ALTER TABLE t2 CHANGE COLUMN my_column f1 INT;

SET SESSION optimizer_switch = 'semijoin=on';
delimiter;
--#
-- source: t/optimizer_switch.test:110
CREATE PROCEDURE p1 () BEGIN SELECT f1 FROM t1 WHERE f1 IN (SELECT f1 FROM t2); END|
delimiter ;|
CALL p1;
ALTER TABLE t2 CHANGE COLUMN f1 my_column INT;
CALL p1;
DROP PROCEDURE p1;
DROP TABLE t1, t2;
SET SESSION optimizer_switch = 'default';


--echo 
--echo 
--echo 
--echo 

--disable_warnings
DROP TABLE IF EXISTS t1, t2;
DROP VIEW IF EXISTS v1;
DROP PROCEDURE IF EXISTS p1;
--enable_warnings

CREATE TABLE t1 ( f1 int );
CREATE TABLE t2 ( f1 int );

insert into t2 values (5), (7);

CREATE OR REPLACE VIEW v1 AS SELECT * FROM t1 LIMIT 2;

create procedure p1() 
select COUNT(*) 
FROM v1 WHERE f1 IN 
(SELECT f1 FROM t2 WHERE f1 = ANY (SELECT f1 FROM v1));

SET SESSION optimizer_switch = 'semijoin=on';
CALL p1();
SET SESSION optimizer_switch = 'semijoin=off';
CALL p1();

drop table t1, t2;
drop view v1;
drop procedure p1;

set SESSION optimizer_switch='default';

--echo 

--echo 
--echo 
--echo 

CREATE TABLE it (
  id INT NOT NULL,
  expr_key INT NOT NULL,
  expr_nokey INT NOT NULL,
  expr_padder INT DEFAULT NULL,
  KEY expr_key(expr_key)
);
INSERT INTO it VALUES (135,218264606,218264606,100);
INSERT INTO it VALUES (201,810783319,810783319,200);
CREATE TABLE ot (
  id INT NOT NULL,
  expr_key INT NOT NULL,
  expr_nokey INT NOT NULL,
  KEY expr_key(expr_key)
);
delimiter;
--#
-- source: t/order_by_limit.test:10
CREATE TABLE t1 (
  pk INT PRIMARY KEY AUTO_INCREMENT,
  i INT,
  j INT,
  INDEX (i),
  INDEX (j)
);
--#
-- source: t/order_by_limit.test:18
INSERT INTO t1 (i,j) VALUES (1,1);
--#
-- source: t/order_by_limit.test:44
CREATE TABLE t1 (
  pk INTEGER PRIMARY KEY,
  i1 INTEGER NOT NULL,
  i2 INTEGER NOT NULL,
  INDEX k1 (i1),
  INDEX k2 (i1,i2)
) ENGINE=InnoDB;
--#
-- source: t/order_by_limit.test:52
INSERT INTO t1
SELECT a0.i0 + 10*a1.i0 + 100*a0.i0 + 1000*a1.i0,
       (a0.i0 + 10*a1.i0 + 100*a0.i0 + 1000*a1.i0) % 1000,
       (a0.i0 + 10*a1.i0 + 100*a0.i0 + 1000*a1.i0) % 1000
FROM t0 AS a0, t0 AS a1;
--#
-- source: t/order_by_limit.test:58
CREATE TABLE t2 (
  pk INTEGER PRIMARY KEY,
  i1 INTEGER NOT NULL,
  INDEX k1 (i1)
) ENGINE=InnoDB;
--#
-- source: t/order_by_limit.test:64
INSERT INTO t2
SELECT a0.i0 + 10*a1.i0 + 100*a0.i0 + 1000*a1.i0,
              (a0.i0 + 10*a1.i0 + 100*a0.i0 + 1000*a1.i0) % 500
  FROM t0 AS a0, t0 AS a1;
--#
-- source: t/order_by_limit.test:74
SELECT * FROM t1 STRAIGHT_JOIN t2 ON t1.i1=t2.i1
WHERE t1.pk > 7000 and t1.i1 > 2
ORDER BY t1.i1 LIMIT 2;
--#
-- source: t/order_by_limit.test:84
SELECT * FROM t1 STRAIGHT_JOIN t2 ON t1.i1=t2.i1
WHERE t1.pk > 7000 and t1.i1 > 2
ORDER BY t1.i1 LIMIT 5;
--#
-- source: t/order_by_limit.test:96
SELECT * FROM t1 STRAIGHT_JOIN t2 ON t1.i1=t2.i1
WHERE t1.pk > 7000 and t1.i1 > 800
ORDER BY t1.i1 LIMIT 5;
--#
-- source: t/order_by_limit.test:109
SELECT * FROM t1 STRAIGHT_JOIN t2 ON t1.i1=t2.i1
WHERE t1.pk > 7000 ORDER BY t1.i1 LIMIT 5;
--#
-- source: t/order_by_limit.test:118
SELECT * FROM t1 STRAIGHT_JOIN t2 ON t1.i1=t2.i1
WHERE t1.pk > 1000 ORDER BY t1.i1 LIMIT 5;
--#
-- source: t/order_by_limit.test:128
SELECT t1.i1,t1.i2 FROM t1 STRAIGHT_JOIN t2 ON t1.i1=t2.i1 
WHERE t1.pk > 100 ORDER BY t1.i1 LIMIT 5;
--#
-- source: t/order_by_limit.test:138
SELECT * FROM t1 STRAIGHT_JOIN t2 ON t1.i1=t2.i1
WHERE t1.pk > 7000 and t2.pk = 100 ORDER BY t1.i1 LIMIT 5;
--#
-- source: t/order_by_limit.test:148
INSERT INTO t2
SELECT a0.i0 + 10*a1.i0 + 100*a0.i0 + 1000*a1.i0 + 1,
              (a0.i0 + 10*a1.i0 + 100*a0.i0 + 1000*a1.i0) % 500
  FROM t0 AS a0, t0 AS a1;
--#
-- source: t/order_by_limit.test:168
SELECT * FROM t1 FORCE INDEX FOR ORDER BY (k2) STRAIGHT_JOIN t2 ON
t1.i1=t2.i1 WHERE t1.pk > 7000 ORDER BY t1.i1 LIMIT 5;
--#
-- source: t/order_by_limit.test:183
CREATE TABLE t1 (
  pk int(11) NOT NULL,
  col_int int(11),
  col_varchar_key varchar(20),
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key),
  KEY col_varchar_key_2 (col_varchar_key(5))
);
--#
-- source: t/order_by_limit.test:194
INSERT INTO t1 VALUES (1,2,'t'), (2,5,'efqsdksj'),
       (3,NULL,'fqsdksjijcs'),(4,8,'qsdksjijc'),
       (5,40,NULL),(6,3,'dkz'),(7,2,NULL),
       (8,3,'dks'),(9,0,'ksjijcsz'),
       (10,84,'sjijcszxwbjj');
--#
-- source: t/order_by_limit.test:201
SELECT DISTINCT col_int
FROM t1
WHERE col_varchar_key <> 'c'
   OR col_varchar_key > 'w'
ORDER BY col_varchar_key
LIMIT 100;
--#
-- source: t/order_by_limit.test:220
CREATE TABLE t1 (
  col_int_unique INT DEFAULT NULL,
  col_int_key INT DEFAULT NULL,
  UNIQUE KEY col_int_unique (col_int_unique),
  KEY col_int_key (col_int_key)
);
--#
-- source: t/order_by_limit.test:227
INSERT INTO t1 VALUES (49,49), (9,7), (0,1), (2,42);
--#
-- source: t/order_by_limit.test:229
CREATE TABLE t2 (
  col_int_unique INT DEFAULT NULL,
  pk INT NOT NULL,
  PRIMARY KEY (pk),
  UNIQUE KEY col_int_unique (col_int_unique)
);
--#
-- source: t/order_by_limit.test:236
INSERT INTO t2 VALUES (2,8), (5,2), (6,1);
--#
-- source: t/order_by_limit.test:239
EXPLAIN
SELECT STRAIGHT_JOIN t1.col_int_key AS field1
FROM t1 JOIN t2
  ON t2.pk = t1.col_int_unique OR
     t2.col_int_unique = t1.col_int_key
ORDER BY field1 LIMIT 2;
--#
-- source: t/order_by_limit.test:253
CREATE TABLE t (id BIGINT NOT NULL, other_id BIGINT NOT NULL,
 covered_column VARCHAR(50) NOT NULL, non_covered_column VARCHAR(50) NOT NULL,
 PRIMARY KEY (id),
 INDEX index_other_id_covered_column (other_id, covered_column));
--#
-- source: t/order_by_limit.test:276
EXPLAIN SELECT non_covered_column FROM t WHERE other_id > 3 ORDER BY id ASC LIMIT 2;
--#
-- source: t/order_by_limit.test:278
SELECT (trace LIKE '%"plan_changed": true%') AS should_be_1 FROM information_schema.optimizer_trace;
--#
-- source: t/order_by_limit.test:284
SELECT (trace LIKE '%"plan_changed": true%') AS should_be_0 FROM information_schema.optimizer_trace;
--#
-- source: t/order_by_limit.test:318
EXPLAIN SELECT non_covered_column FROM t WHERE id > 8 GROUP BY other_id LIMIT 1;
--#
-- source: t/order_by_limit.test:330
EXPLAIN SELECT non_covered_column FROM t WHERE id > 8 GROUP BY id LIMIT 1;
--#
-- source: t/order_by_limit.test:353
CREATE TABLE p (
  pid int unsigned NOT NULL AUTO_INCREMENT,
  cid int unsigned NOT NULL,
  pl char(255) DEFAULT '',
  PRIMARY KEY (pid),
  KEY cid (cid)
);
--#
-- source: t/order_by_limit.test:360
INSERT INTO p (cid) VALUES (1), (2), (3), (4), (5), (6), (7), (8);
--#
-- source: t/order_by_limit.test:361
INSERT INTO p (cid) SELECT 1 FROM p;
--#
-- source: t/order_by_limit.test:362
INSERT INTO p (cid) SELECT 2 FROM p;
--#
-- source: t/order_by_limit.test:363
INSERT INTO p (cid) SELECT 3 FROM p;
--#
-- source: t/order_by_limit.test:364
INSERT INTO p (cid) SELECT 4 FROM p;
--#
-- source: t/order_by_limit.test:365
INSERT INTO p (cid) SELECT 5 FROM p;
--#
-- source: t/order_by_limit.test:402
CREATE TABLE t (x INTEGER PRIMARY KEY, y INTEGER);
--#
-- source: t/order_by_limit.test:404
SELECT * FROM t ORDER BY x LIMIT 18446744073709551614;
--#
-- source: t/order_by_limit.test:411
CREATE TABLE test (
a bigint NOT NULL AUTO_INCREMENT,
b int not null,
c date NOT NULL,
d int NOT NULL,
PRIMARY KEY (a),
KEY ix_ordered_date (c,a)
);
--#
-- source: t/order_by_sortkey.test:9
CREATE TABLE t1(
  f0 int auto_increment PRIMARY KEY,
  f1 int,
  f2 varchar(200)
) charset latin1;
--#
-- source: t/order_by_sortkey.test:15
INSERT INTO t1(f1, f2) VALUES 
(0,"0"),(1,"1"),(2,"2"),(3,"3"),(4,"4"),(5,"5"),
(6,"6"),(7,"7"),(8,"8"),(9,"9"),(10,"10"),
(11,"11"),(12,"12"),(13,"13"),(14,"14"),(15,"15"),
(16,"16"),(17,"17"),(18,"18"),(19,"19"),(20,"20"),
(21,"21"),(22,"22"),(23,"23"),(24,"24"),(25,"25"),
(26,"26"),(27,"27"),(28,"28"),(29,"29"),(30,"30"),
(31,"31"),(32,"32"),(33,"33"),(34,"34"),(35,"35"),
(36,"36"),(37,"37"),(38,"38"),(39,"39"),(40,"40"),
(41,"41"),(42,"42"),(43,"43"),(44,"44"),(45,"45"),
(46,"46"),(47,"47"),(48,"48"),(49,"49"),(50,"50"),
(51,"51"),(52,"52"),(53,"53"),(54,"54"),(55,"55"),
(56,"56"),(57,"57"),(58,"58"),(59,"59"),(60,"60"),
(61,"61"),(62,"62"),(63,"63"),(64,"64"),(65,"65"),
(66,"66"),(67,"67"),(68,"68"),(69,"69"),(70,"70"),
(71,"71"),(72,"72"),(73,"73"),(74,"74"),(75,"75"),
(76,"76"),(77,"77"),(78,"78"),(79,"79"),(80,"80"),
(81,"81"),(82,"82"),(83,"83"),(84,"84"),(85,"85"),
(86,"86"),(87,"87"),(88,"88"),(89,"89"),(90,"90"),
(91,"91"),(92,"92"),(93,"93"),(94,"94"),(95,"95"),
(96,"96"),(97,"97"),(98,"98"),(99,"99");
--#
-- source: t/order_by_sortkey.test:37
CREATE TEMPORARY TABLE tmp (f1 int, f2 varchar(20)) charset latin1;
--#
-- source: t/order_by_sortkey.test:38
INSERT INTO tmp SELECT f1,f2 FROM t1;
--#
-- source: t/order_by_sortkey.test:39
INSERT INTO t1(f1,f2) SELECT * FROM tmp;
--#
-- source: t/order_by_sortkey.test:60
SELECT * FROM t1 ORDER BY f2,f0 LIMIT 101;
--#
-- source: t/order_by_sortkey.test:68
INSERT INTO t2 VALUES (0), (0);
--#
-- source: t/order_by_sortkey.test:69
SELECT * FROM t2 where f1 =
(SELECT f2 from t1 where t1.f1 = t2.f1 ORDER BY f1 LIMIT 1);
--#
-- source: t/order_by_sortkey.test:74
DROP TABLE t1, t2, tmp;
--#
-- source: t/order_by_sortkey.test:79
CREATE TABLE t (
col1 INTEGER NOT NULL,
col2 BINARY(16) NOT NULL,
col3 VARCHAR(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
col4 INTEGER NOT NULL,
col5 TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
col6 BLOB,
PRIMARY KEY (col1),
UNIQUE KEY uc_key (col2, col3, col4)
);
--#
-- source: t/order_by_sortkey.test:94
SELECT t.col1, t.col2, t.col3, t.col4, t.col5, t.col6
FROM t
WHERE t.col2 IN (x'4142434445464748494a414243444546') AND
      t.col3 IN ('WRITEBACK')
ORDER BY t.col2 DESC, t.col3 DESC, t.col4 DESC
LIMIT 1;
--#
-- source: t/order_by_sortkey.test:108
CREATE TABLE t1(vc VARCHAR(20) CHARACTER SET latin1);
--#
-- source: t/order_by_sortkey.test:109
INSERT INTO t1 VALUES('2021-02-08'), ('21-02-08');
--#
-- source: t/order_fill_sortbuf.test:13
CREATE TABLE `t1` (
  `id` int(11) NOT NULL default '0',
  `id2` int(11) NOT NULL default '0',
  `id3` int(11) NOT NULL default '0');
--#
-- source: t/order_fill_sortbuf.test:25
create table t2 select id2 from t1 order by id3;
--#
-- source: t/outfile.test:21
create table t1 (`a` blob);
--#
-- source: t/outfile.test:22
insert into t1 values("hello world"),("Hello mars"),(NULL);
--#
-- source: t/outfile.test:26
select load_file(concat(@tmpdir,"/outfile-test.1"));
--#
-- source: t/outfile.test:30
select load_file(concat(@tmpdir,"/outfile-test.2"));
--#
-- source: t/outfile.test:34
select length(load_file(concat(@tmpdir,"/outfile-test.3")));
--#
-- source: t/outfile.test:48
select load_file(concat(@tmpdir,"/outfile-test.not-exist"));
--#
-- source: t/outfile.test:58
select load_file(concat(@tmpdir,"/outfile-test.4"));
--#
-- source: t/outfile.test:85
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
FROM information_schema.schemata LIMIT 0, 5;
--#
-- source: t/outfile.test:93
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
FROM schemata LIMIT 0, 5;
--#
-- source: t/outfile_fsync_debug.test:22
CREATE TABLE t1 (a TEXT, b TEXT) ENGINE=INNODB;
--#
-- source: t/outfile_fsync_debug.test:25
CREATE TABLE t2 (a TEXT, b TEXT) ENGINE=INNODB;
--#
-- source: t/outfile_fsync_debug.test:29
INSERT INTO t2 (a, b) VALUES (REPEAT('a', 512), REPEAT('b', 512));
--#
-- source: t/outfile_fsync_debug.test:30
INSERT INTO t2 (a, b) VALUES (REPEAT('A', 512), REPEAT('B', 512));
--#
-- source: t/outfile_fsync_debug.test:33
INSERT INTO t2 (a, b) SELECT a, b FROM t2;
--#
-- source: t/outfile_fsync_debug.test:55
INSERT INTO t2 (a, b) VALUES (REPEAT('a', 10000), REPEAT('b', 10000));
--#
-- source: t/outfile_fsync_debug.test:83
SELECT  
  @@select_into_disk_sync_delay, @@select_into_disk_sync, @@select_into_buffer_size;
--#
-- source: t/outfile_loaddata.test:10
CREATE TABLE t1 (i1 int, i2 int, c1 VARCHAR(256), c2 VARCHAR(256));
--#
-- source: t/outfile_loaddata.test:11
INSERT INTO t1 VALUES (101, 202, '-r-', '=raker=');
--#
-- source: t/outfile_loaddata.test:95
INSERT INTO t1 VALUES (0xC3);
--#
-- source: t/outfile_loaddata.test:171
SELECT * FROM t1 UNION SELECT * FROM t2 ORDER BY a, b, c;
--#
-- source: t/outfile_loaddata.test:267
CREATE TABLE t1 (a BLOB) CHARSET latin1;
--#
-- source: t/outfile_loaddata.test:288
SELECT LENGTH(a) FROM t2;
--#
-- source: t/outfile_loaddata.test:301
CREATE TABLE t1(c1 VARCHAR(10), c2 VARCHAR(10));
--#
-- source: t/outfile_loaddata.test:302
INSERT INTO t1 VALUES('aaaaa', 'bbbbb');
--#
-- source: t/outfile_loaddata.test:308
CREATE TABLE t2(c1 VARCHAR(10));
--#
-- source: t/outfile_loaddata.test:324
INSERT INTO t1 VALUES(-1.7976931348623157e308);
--#
-- source: t/outfile_loaddata.test:337
CREATE TABLE t1 (a FLOAT);
--#
-- source: t/outfile_loaddata.test:338
INSERT INTO t1 VALUES(-3.40282346638528859811704183484516925e+38);
--#
-- source: t/packet.test:24
SELECT length("aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa") as len;
--#
-- source: t/packet.test:25
select repeat('a',2000);
--#
-- source: t/packet.test:32
select @@net_buffer_length, @@max_allowed_packet;
--#
-- source: t/packet.test:45
SELECT length("aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa") as len;
--#
-- source: t/packet.test:46
select length(repeat('a',2000));
--#
-- source: t/packet.test:60
CREATE TABLE t1 (c11 INT NOT NULL, c12 LONGTEXT,
                 PRIMARY KEY (c11)) charset latin1;
--#
-- source: t/packet.test:62
CREATE TABLE t2 (c21 INT NOT NULL, c22 LONGTEXT,
                 PRIMARY KEY (c21)) charset latin1;
--#
-- source: t/packet.test:64
INSERT INTO t1 VALUES(100,'abcd');
--#
-- source: t/packet.test:65
INSERT INTO t2 VALUES(100,'xyz');
--#
-- source: t/packet.test:68
UPDATE t1
SET c12= REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet.test:71
UPDATE IGNORE t1
SET c12= REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet.test:75
UPDATE t1, t2
SET c12= REPEAT('ab', @max_allowed_packet),
    c22= 'ab';
--#
-- source: t/packet.test:79
UPDATE IGNORE t1, t2
SET c12= REPEAT('ab', @max_allowed_packet),
    c22= 'ab';
--#
-- source: t/packet.test:84
INSERT INTO t1
VALUES (101, REPEAT('ab', @max_allowed_packet));
--#
-- source: t/packet.test:88
INSERT INTO t1
SELECT 101, REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet.test:91
INSERT IGNORE INTO t1
SELECT 101, REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet.test:95
REPLACE INTO t1
VALUES (102, REPEAT('ab', @max_allowed_packet));
--#
-- source: t/packet.test:99
REPLACE INTO t1
SET c11= 102,
    c12= REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet.test:104
REPLACE INTO t1
SELECT 102, REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet.test:109
DELETE FROM t1
WHERE c12 <=> REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet.test:113
DELETE FROM t1, t2
USING t1 INNER JOIN t2
WHERE t1.c11 = t2.c21 AND
      t2.c22 <=> REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet.test:119
DELETE IGNORE FROM t1, t2
USING t1 INNER JOIN t2
WHERE t1.c11 = t2.c21 AND
      t2.c22 <=> REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet.test:135
SELECT c11, LENGTH(c12) FROM t1;
--#
-- source: t/packet.test:142
INSERT INTO t1
SELECT 102, REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet_myisam.test:25
CREATE TABLE t3 (c31 INT NOT NULL, c32 LONGTEXT,
                 PRIMARY KEY (c31)) charset latin1 ENGINE=MYISAM;
--#
-- source: t/packet_myisam.test:27
CREATE TABLE t4 (c41 INT NOT NULL, c42 LONGTEXT,
                 PRIMARY KEY (c41)) charset latin1 ENGINE=MYISAM;
--#
-- source: t/packet_myisam.test:30
INSERT INTO t3 VALUES(100,'a');
--#
-- source: t/packet_myisam.test:31
INSERT INTO t3 VALUES(111,'abcd');
--#
-- source: t/packet_myisam.test:32
INSERT INTO t3 VALUES(122,'b');
--#
-- source: t/packet_myisam.test:34
INSERT INTO t4
SELECT c31, CONCAT(c32,
                   REPEAT('a', @max_allowed_packet-1))
FROM t3;
--#
-- source: t/packet_myisam.test:39
SELECT c41, LENGTH(c42) FROM t4;
--#
-- source: t/packet_myisam.test:43
UPDATE t3
SET c32= CONCAT(c32,
                REPEAT('a', @max_allowed_packet-1));
--#
-- source: t/packet_myisam.test:48
SELECT c31, LENGTH(c32) FROM t3;
--#
-- source: t/parser.test:25
create table ADDDATE(a int);
--#
-- source: t/parser.test:26
drop table ADDDATE;
--#
-- source: t/parser.test:27
create table ADDDATE (a int);
--#
-- source: t/parser.test:32
create table BIT_AND (a int);
--#
-- source: t/parser.test:33
drop table BIT_AND;
--#
-- source: t/parser.test:37
create table BIT_OR (a int);
--#
-- source: t/parser.test:38
drop table BIT_OR;
--#
-- source: t/parser.test:42
create table BIT_XOR (a int);
--#
-- source: t/parser.test:43
drop table BIT_XOR;
--#
-- source: t/parser.test:47
create table CAST (a int);
--#
-- source: t/parser.test:48
drop table CAST;
--#
-- source: t/parser.test:52
create table COUNT (a int);
--#
-- source: t/parser.test:53
drop table COUNT;
--#
-- source: t/parser.test:57
create table CURDATE (a int);
--#
-- source: t/parser.test:58
drop table CURDATE;
--#
-- source: t/parser.test:62
create table CURTIME (a int);
--#
-- source: t/parser.test:63
drop table CURTIME;
--#
-- source: t/parser.test:67
create table DATE_ADD (a int);
--#
-- source: t/parser.test:68
drop table DATE_ADD;
--#
-- source: t/parser.test:72
create table DATE_SUB (a int);
--#
-- source: t/parser.test:73
drop table DATE_SUB;
--#
-- source: t/parser.test:77
create table EXTRACT (a int);
--#
-- source: t/parser.test:78
drop table EXTRACT;
--#
-- source: t/parser.test:82
create table GROUP_CONCAT (a int);
--#
-- source: t/parser.test:83
drop table GROUP_CONCAT;
--#
-- source: t/parser.test:86
create table GROUP_UNIQUE_USERS(a int);
--#
-- source: t/parser.test:87
drop table GROUP_UNIQUE_USERS;
--#
-- source: t/parser.test:88
create table GROUP_UNIQUE_USERS (a int);
--#
-- source: t/parser.test:93
create table MAX (a int);
--#
-- source: t/parser.test:94
drop table MAX;
--#
-- source: t/parser.test:98
create table MID (a int);
--#
-- source: t/parser.test:99
drop table MID;
--#
-- source: t/parser.test:103
create table MIN (a int);
--#
-- source: t/parser.test:104
drop table MIN;
--#
-- source: t/parser.test:108
create table NOW (a int);
--#
-- source: t/parser.test:109
drop table NOW;
--#
-- source: t/parser.test:113
create table POSITION (a int);
--#
-- source: t/parser.test:114
drop table POSITION;
--#
-- source: t/parser.test:116
create table SESSION_USER(a int);
--#
-- source: t/parser.test:117
drop table SESSION_USER;
--#
-- source: t/parser.test:118
create table SESSION_USER (a int);
--#
-- source: t/parser.test:123
create table STD (a int);
--#
-- source: t/parser.test:124
drop table STD;
--#
-- source: t/parser.test:128
create table STDDEV (a int);
--#
-- source: t/parser.test:129
drop table STDDEV;
--#
-- source: t/parser.test:133
create table STDDEV_POP (a int);
--#
-- source: t/parser.test:134
drop table STDDEV_POP;
--#
-- source: t/parser.test:138
create table STDDEV_SAMP (a int);
--#
-- source: t/parser.test:139
drop table STDDEV_SAMP;
--#
-- source: t/parser.test:141
create table SUBDATE(a int);
--#
-- source: t/parser.test:142
drop table SUBDATE;
--#
-- source: t/parser.test:143
create table SUBDATE (a int);
--#
-- source: t/parser.test:148
create table SUBSTR (a int);
--#
-- source: t/parser.test:149
drop table SUBSTR;
--#
-- source: t/parser.test:153
create table SUBSTRING (a int);
--#
-- source: t/parser.test:154
drop table SUBSTRING;
--#
-- source: t/parser.test:158
create table SUM (a int);
--#
-- source: t/parser.test:159
drop table SUM;
--#
-- source: t/parser.test:163
create table SYSDATE (a int);
--#
-- source: t/parser.test:164
drop table SYSDATE;
--#
-- source: t/parser.test:166
create table SYSTEM_USER(a int);
--#
-- source: t/parser.test:167
drop table SYSTEM_USER;
--#
-- source: t/parser.test:168
create table SYSTEM_USER (a int);
--#
-- source: t/parser.test:173
create table TRIM (a int);
--#
-- source: t/parser.test:174
drop table TRIM;
--#
-- source: t/parser.test:177
create table UNIQUE_USERS(a int);
--#
-- source: t/parser.test:178
drop table UNIQUE_USERS;
--#
-- source: t/parser.test:179
create table UNIQUE_USERS (a int);
--#
-- source: t/parser.test:184
create table VARIANCE (a int);
--#
-- source: t/parser.test:185
drop table VARIANCE;
--#
-- source: t/parser.test:189
create table VAR_POP (a int);
--#
-- source: t/parser.test:190
drop table VAR_POP;
--#
-- source: t/parser.test:194
create table VAR_SAMP (a int);
--#
-- source: t/parser.test:195
drop table VAR_SAMP;
--#
-- source: t/parser.test:375
CREATE TABLE t1 (i INT KEY);
--#
-- source: t/parser.test:378
CREATE TABLE t2 (i INT UNIQUE);
--#
-- source: t/parser.test:381
CREATE TABLE t3 (i INT UNIQUE KEY);
--#
-- source: t/parser.test:395
DROP TABLE IF EXISTS table_25930_a;
--#
-- source: t/parser.test:396
DROP TABLE IF EXISTS table_25930_b;
--#
-- source: t/parser.test:400
CREATE TABLE table_25930_a ( "blah" INT );
--#
-- source: t/parser.test:401
CREATE TABLE table_25930_b SELECT "blah" - 1 FROM table_25930_a;
--#
-- source: t/parser.test:407
DROP TABLE table_25930_a;
--#
-- source: t/parser.test:408
DROP TABLE table_25930_b;
--#
-- source: t/parser_57.test:13
CREATE TABLE t1 (k SERIAL, i INT) ENGINE=InnoDB;
--#
-- source: t/parser_57.test:14
INSERT INTO t1 (i) VALUES (10), (2), (30), (4), (50);
--#
-- source: t/parser_57.test:17
(SELECT * FROM t1) LIMIT 4;
--#
-- source: t/parser_57.test:19
(SELECT * FROM t1) ORDER BY i;
--#
-- source: t/parser_57.test:21
(SELECT * FROM t1) ORDER BY i LIMIT 4;
--#
-- source: t/parser_57.test:24
(SELECT * FROM t1 LIMIT 3) LIMIT 4;
--#
-- source: t/parser_57.test:26
(SELECT * FROM t1 LIMIT 3) ORDER BY i DESC;
--#
-- source: t/parser_57.test:28
(SELECT * FROM t1 LIMIT 3) ORDER BY i DESC LIMIT 4;
--#
-- source: t/parser_57.test:31
(SELECT * FROM t1 ORDER BY i DESC LIMIT 3) LIMIT 4;
--#
-- source: t/parser_57.test:33
(SELECT * FROM t1 ORDER BY i DESC LIMIT 3) ORDER BY i;
--#
-- source: t/parser_57.test:35
(SELECT * FROM t1 ORDER BY i DESC LIMIT 3) ORDER BY i LIMIT 4;
--#
-- source: t/parser_57.test:37
((SELECT * FROM t1 ORDER BY i) ORDER BY i) ORDER BY i;
--#
-- source: t/parser_57.test:44
((SELECT * FROM t1 LIMIT 1) LIMIT 2) LIMIT 3;
--#
-- source: t/parser_precedence.test:4
drop table if exists t1_30237_bool;
--#
-- source: t/parser_precedence.test:7
create table t1_30237_bool(A boolean, B boolean, C boolean);
--#
-- source: t/parser_precedence.test:9
insert into t1_30237_bool values
(FALSE, FALSE, FALSE),
(FALSE, FALSE, NULL),
(FALSE, FALSE, TRUE),
(FALSE, NULL, FALSE),
(FALSE, NULL, NULL),
(FALSE, NULL, TRUE),
(FALSE, TRUE, FALSE),
(FALSE, TRUE, NULL),
(FALSE, TRUE, TRUE),
(NULL, FALSE, FALSE),
(NULL, FALSE, NULL),
(NULL, FALSE, TRUE),
(NULL, NULL, FALSE),
(NULL, NULL, NULL),
(NULL, NULL, TRUE),
(NULL, TRUE, FALSE),
(NULL, TRUE, NULL),
(NULL, TRUE, TRUE),
(TRUE, FALSE, FALSE),
(TRUE, FALSE, NULL),
(TRUE, FALSE, TRUE),
(TRUE, NULL, FALSE),
(TRUE, NULL, NULL),
(TRUE, NULL, TRUE),
(TRUE, TRUE, FALSE),
(TRUE, TRUE, NULL),
(TRUE, TRUE, TRUE) ;
--#
-- source: t/parser_precedence.test:39
select A, B, A OR B, A XOR B, A AND B
  from t1_30237_bool where C is null order by A, B;
--#
-- source: t/parser_precedence.test:43
select A, B, C, (A OR B) OR C, A OR (B OR C), A OR B OR C
 from t1_30237_bool order by A, B, C;
--#
-- source: t/parser_precedence.test:46
select count(*) from t1_30237_bool
  where ((A OR B) OR C) != (A OR (B OR C));
--#
-- source: t/parser_precedence.test:50
select A, B, C, (A XOR B) XOR C, A XOR (B XOR C), A XOR B XOR C
  from t1_30237_bool order by A, B, C;
--#
-- source: t/parser_precedence.test:53
select count(*) from t1_30237_bool
  where ((A XOR B) XOR C) != (A XOR (B XOR C));
--#
-- source: t/parser_precedence.test:57
select A, B, C, (A AND B) AND C, A AND (B AND C), A AND B AND C
  from t1_30237_bool order by A, B, C;
--#
-- source: t/parser_precedence.test:60
select count(*) from t1_30237_bool
  where ((A AND B) AND C) != (A AND (B AND C));
--#
-- source: t/parser_precedence.test:64
select A, B, C, (A OR B) AND C, A OR (B AND C), A OR B AND C
  from t1_30237_bool order by A, B, C;
--#
-- source: t/parser_precedence.test:66
select count(*) from t1_30237_bool
  where (A OR (B AND C)) != (A OR B AND C);
--#
-- source: t/parser_precedence.test:68
select A, B, C, (A AND B) OR C, A AND (B OR C), A AND B OR C
  from t1_30237_bool order by A, B, C;
--#
-- source: t/parser_precedence.test:70
select count(*) from t1_30237_bool
  where ((A AND B) OR C) != (A AND B OR C);
--#
-- source: t/parser_precedence.test:74
select A, B, C, (A XOR B) AND C, A XOR (B AND C), A XOR B AND C
  from t1_30237_bool order by A, B, C;
--#
-- source: t/parser_precedence.test:76
select count(*) from t1_30237_bool
  where (A XOR (B AND C)) != (A XOR B AND C);
--#
-- source: t/parser_precedence.test:78
select A, B, C, (A AND B) XOR C, A AND (B XOR C), A AND B XOR C
  from t1_30237_bool order by A, B, C;
--#
-- source: t/parser_precedence.test:80
select count(*) from t1_30237_bool
  where ((A AND B) XOR C) != (A AND B XOR C);
--#
-- source: t/parser_precedence.test:84
select A, B, C, (A XOR B) OR C, A XOR (B OR C), A XOR B OR C
  from t1_30237_bool order by A, B, C;
--#
-- source: t/parser_precedence.test:86
select count(*) from t1_30237_bool
  where ((A XOR B) OR C) != (A XOR B OR C);
--#
-- source: t/parser_precedence.test:88
select A, B, C, (A OR B) XOR C, A OR (B XOR C), A OR B XOR C
  from t1_30237_bool order by A, B, C;
--#
-- source: t/parser_precedence.test:90
select count(*) from t1_30237_bool
  where (A OR (B XOR C)) != (A OR B XOR C);
--#
-- source: t/parser_precedence.test:93
drop table t1_30237_bool;
--#
-- source: t/parser_precedence.test:96
select (NOT FALSE) OR TRUE, NOT (FALSE OR TRUE), NOT FALSE OR TRUE;
--#
-- source: t/parser_precedence.test:99
select (NOT FALSE) XOR FALSE, NOT (FALSE XOR FALSE), NOT FALSE XOR FALSE;
--#
-- source: t/parser_precedence.test:102
select (NOT FALSE) AND FALSE, NOT (FALSE AND FALSE), NOT FALSE AND FALSE;
--#
-- source: t/parser_precedence.test:105
select NOT NOT TRUE, NOT NOT NOT FALSE;
--#
-- source: t/parser_precedence.test:108
select (NOT NULL) IS TRUE, NOT (NULL IS TRUE), NOT NULL IS TRUE;
--#
-- source: t/parser_precedence.test:109
select (NOT NULL) IS NOT TRUE, NOT (NULL IS NOT TRUE), NOT NULL IS NOT TRUE;
--#
-- source: t/parser_precedence.test:110
select (NOT NULL) IS FALSE, NOT (NULL IS FALSE), NOT NULL IS FALSE;
--#
-- source: t/parser_precedence.test:111
select (NOT NULL) IS NOT FALSE, NOT (NULL IS NOT FALSE), NOT NULL IS NOT FALSE;
--#
-- source: t/parser_precedence.test:112
select (NOT TRUE) IS UNKNOWN, NOT (TRUE IS UNKNOWN), NOT TRUE IS UNKNOWN;
--#
-- source: t/parser_precedence.test:113
select (NOT TRUE) IS NOT UNKNOWN, NOT (TRUE IS NOT UNKNOWN), NOT TRUE IS NOT UNKNOWN;
--#
-- source: t/parser_precedence.test:114
select (NOT TRUE) IS NULL, NOT (TRUE IS NULL), NOT TRUE IS NULL;
--#
-- source: t/parser_precedence.test:115
select (NOT TRUE) IS NOT NULL, NOT (TRUE IS NOT NULL), NOT TRUE IS NOT NULL;
--#
-- source: t/parser_precedence.test:134
select FALSE IS NULL IS NULL IS NULL;
--#
-- source: t/parser_precedence.test:135
select TRUE IS NOT NULL IS NOT NULL IS NOT NULL;
--#
-- source: t/parser_precedence.test:138
select 1 <=> 2 <=> 2, (1 <=> 2) <=> 2, 1 <=> (2 <=> 2);
--#
-- source: t/parser_precedence.test:139
select 1 = 2 = 2, (1 = 2) = 2, 1 = (2 = 2);
--#
-- source: t/parser_precedence.test:140
select 1 != 2 != 3, (1 != 2) != 3, 1 != (2 != 3);
--#
-- source: t/parser_precedence.test:141
select 1 <> 2 <> 3, (1 <> 2) <> 3, 1 <> (2 <> 3);
--#
-- source: t/parser_precedence.test:142
select 1 < 2 < 3, (1 < 2) < 3, 1 < (2 < 3);
--#
-- source: t/parser_precedence.test:143
select 3 <= 2 <= 1, (3 <= 2) <= 1, 3 <= (2 <= 1);
--#
-- source: t/parser_precedence.test:144
select 1 > 2 > 3, (1 > 2) > 3, 1 > (2 > 3);
--#
-- source: t/parser_precedence.test:145
select 1 >= 2 >= 3, (1 >= 2) >= 3, 1 >= (2 >= 3);
--#
-- source: t/parser_precedence.test:148
select 0xF0 | 0x0F | 0x55, (0xF0 | 0x0F) | 0x55, 0xF0 | (0x0F | 0x55);
--#
-- source: t/parser_precedence.test:151
select 0xF5 & 0x5F & 0x55, (0xF5 & 0x5F) & 0x55, 0xF5 & (0x5F & 0x55);
--#
-- source: t/parser_precedence.test:154
select 4 << 3 << 2, (4 << 3) << 2, 4 << (3 << 2);
--#
-- source: t/parser_precedence.test:157
select 256 >> 3 >> 2, (256 >> 3) >> 2, 256 >> (3 >> 2);
--#
-- source: t/parser_precedence.test:160
select 0xF0 & 0x0F | 0x55, (0xF0 & 0x0F) | 0x55, 0xF0 & (0x0F | 0x55);
--#
-- source: t/parser_precedence.test:161
select 0x55 | 0xF0 & 0x0F, (0x55 | 0xF0) & 0x0F, 0x55 | (0xF0 & 0x0F);
--#
-- source: t/parser_precedence.test:164
select 0x0F << 4 | 0x0F, (0x0F << 4) | 0x0F, 0x0F << (4 | 0x0F);
--#
-- source: t/parser_precedence.test:165
select 0x0F | 0x0F << 4, (0x0F | 0x0F) << 4, 0x0F | (0x0F << 4);
--#
-- source: t/parser_precedence.test:168
select 0xF0 >> 4 | 0xFF, (0xF0 >> 4) | 0xFF, 0xF0 >> (4 | 0xFF);
--#
-- source: t/parser_precedence.test:169
select 0xFF | 0xF0 >> 4, (0xFF | 0xF0) >> 4, 0xFF | (0xF0 >> 4);
--#
-- source: t/parser_precedence.test:172
select 0x0F << 4 & 0xF0, (0x0F << 4) & 0xF0, 0x0F << (4 & 0xF0);
--#
-- source: t/parser_precedence.test:173
select 0xF0 & 0x0F << 4, (0xF0 & 0x0F) << 4, 0xF0 & (0x0F << 4);
--#
-- source: t/parser_precedence.test:176
select 0xF0 >> 4 & 0x55, (0xF0 >> 4) & 0x55, 0xF0 >> (4 & 0x55);
--#
-- source: t/parser_precedence.test:177
select 0x0F & 0xF0 >> 4, (0x0F & 0xF0) >> 4, 0x0F & (0xF0 >> 4);
--#
-- source: t/parser_precedence.test:180
select 0xFF >> 4 << 2, (0xFF >> 4) << 2, 0xFF >> (4 << 2);
--#
-- source: t/parser_precedence.test:181
select 0x0F << 4 >> 2, (0x0F << 4) >> 2, 0x0F << (4 >> 2);
--#
-- source: t/parser_precedence.test:184
select 1 + 2 + 3, (1 + 2) + 3, 1 + (2 + 3);
--#
-- source: t/parser_precedence.test:187
select 1 - 2 - 3, (1 - 2) - 3, 1 - (2 - 3);
--#
-- source: t/parser_precedence.test:191
select 1 + 2 - 3, (1 + 2) - 3, 1 + (2 - 3);
--#
-- source: t/parser_precedence.test:192
select 1 - 2 + 3, (1 - 2) + 3, 1 - (2 + 3);
--#
-- source: t/parser_precedence.test:195
select 0xF0 + 0x0F | 0x55, (0xF0 + 0x0F) | 0x55, 0xF0 + (0x0F | 0x55);
--#
-- source: t/parser_precedence.test:196
select 0x55 | 0xF0 + 0x0F, (0x55 | 0xF0) + 0x0F, 0x55 | (0xF0 + 0x0F);
--#
-- source: t/parser_precedence.test:199
select 0xF0 + 0x0F & 0x55, (0xF0 + 0x0F) & 0x55, 0xF0 + (0x0F & 0x55);
--#
-- source: t/parser_precedence.test:200
select 0x55 & 0xF0 + 0x0F, (0x55 & 0xF0) + 0x0F, 0x55 & (0xF0 + 0x0F);
--#
-- source: t/parser_precedence.test:203
select 2 + 3 << 4, (2 + 3) << 4, 2 + (3 << 4);
--#
-- source: t/parser_precedence.test:204
select 3 << 4 + 2, (3 << 4) + 2, 3 << (4 + 2);
--#
-- source: t/parser_precedence.test:207
select 4 + 3 >> 2, (4 + 3) >> 2, 4 + (3 >> 2);
--#
-- source: t/parser_precedence.test:208
select 3 >> 2 + 1, (3 >> 2) + 1, 3 >> (2 + 1);
--#
-- source: t/parser_precedence.test:211
select 0xFF - 0x0F | 0x55, (0xFF - 0x0F) | 0x55, 0xFF - (0x0F | 0x55);
--#
-- source: t/parser_precedence.test:212
select 0x55 | 0xFF - 0xF0, (0x55 | 0xFF) - 0xF0, 0x55 | (0xFF - 0xF0);
--#
-- source: t/parser_precedence.test:215
select 0xFF - 0xF0 & 0x55, (0xFF - 0xF0) & 0x55, 0xFF - (0xF0 & 0x55);
--#
-- source: t/parser_precedence.test:216
select 0x55 & 0xFF - 0x49, (0x55 & 0xFF) - 0x49, 0x55 & (0xFF - 0x49);
--#
-- source: t/parser_precedence.test:219
select 16 - 3 << 2, (16 - 3) << 2, 16 - (3 << 2);
--#
-- source: t/parser_precedence.test:220
select 4 << 3 - 2, (4 << 3) - 2, 4 << (3 - 2);
--#
-- source: t/parser_precedence.test:223
select 16 - 3 >> 2, (16 - 3) >> 2, 16 - (3 >> 2);
--#
-- source: t/parser_precedence.test:224
select 16 >> 3 - 2, (16 >> 3) - 2, 16 >> (3 - 2);
--#
-- source: t/parser_precedence.test:227
select 2 * 3 * 4, (2 * 3) * 4, 2 * (3 * 4);
--#
-- source: t/parser_precedence.test:230
select 2 * 0x40 | 0x0F, (2 * 0x40) | 0x0F, 2 * (0x40 | 0x0F);
--#
-- source: t/parser_precedence.test:231
select 0x0F | 2 * 0x40, (0x0F | 2) * 0x40, 0x0F | (2 * 0x40);
--#
-- source: t/parser_precedence.test:234
select 2 * 0x40 & 0x55, (2 * 0x40) & 0x55, 2 * (0x40 & 0x55);
--#
-- source: t/parser_precedence.test:235
select 0xF0 & 2 * 0x40, (0xF0 & 2) * 0x40, 0xF0 & (2 * 0x40);
--#
-- source: t/parser_precedence.test:241
select 5 * 3 << 4, (5 * 3) << 4, 5 * (3 << 4);
--#
-- source: t/parser_precedence.test:242
select 2 << 3 * 4, (2 << 3) * 4, 2 << (3 * 4);
--#
-- source: t/parser_precedence.test:247
select 3 * 4 >> 2, (3 * 4) >> 2, 3 * (4 >> 2);
--#
-- source: t/parser_precedence.test:248
select 4 >> 2 * 3, (4 >> 2) * 3, 4 >> (2 * 3);
--#
-- source: t/parser_precedence.test:251
select 2 * 3 + 4, (2 * 3) + 4, 2 * (3 + 4);
--#
-- source: t/parser_precedence.test:252
select 2 + 3 * 4, (2 + 3) * 4, 2 + (3 * 4);
--#
-- source: t/parser_precedence.test:255
select 4 * 3 - 2, (4 * 3) - 2, 4 * (3 - 2);
--#
-- source: t/parser_precedence.test:256
select 4 - 3 * 2, (4 - 3) * 2, 4 - (3 * 2);
--#
-- source: t/parser_precedence.test:259
select 15 / 5 / 3, (15 / 5) / 3, 15 / (5 / 3);
--#
-- source: t/parser_precedence.test:262
select 105 / 5 | 2, (105 / 5) | 2, 105 / (5 | 2);
--#
-- source: t/parser_precedence.test:263
select 105 | 2 / 5, (105 | 2) / 5, 105 | (2 / 5);
--#
-- source: t/parser_precedence.test:266
select 105 / 5 & 0x0F, (105 / 5) & 0x0F, 105 / (5 & 0x0F);
--#
-- source: t/parser_precedence.test:267
select 0x0F & 105 / 5, (0x0F & 105) / 5, 0x0F & (105 / 5);
--#
-- source: t/parser_precedence.test:270
select 0x80 / 4 << 2, (0x80 / 4) << 2, 0x80 / (4 << 2);
--#
-- source: t/parser_precedence.test:271
select 0x80 << 4 / 2, (0x80 << 4) / 2, 0x80 << (4 / 2);
--#
-- source: t/parser_precedence.test:274
select 0x80 / 4 >> 2, (0x80 / 4) >> 2, 0x80 / (4 >> 2);
--#
-- source: t/parser_precedence.test:275
select 0x80 >> 4 / 2, (0x80 >> 4) / 2, 0x80 >> (4 / 2);
--#
-- source: t/parser_precedence.test:278
select 0x80 / 2 + 2, (0x80 / 2) + 2, 0x80 / (2 + 2);
--#
-- source: t/parser_precedence.test:279
select 0x80 + 2 / 2, (0x80 + 2) / 2, 0x80 + (2 / 2);
--#
-- source: t/parser_precedence.test:282
select 0x80 / 4 - 2, (0x80 / 4) - 2, 0x80 / (4 - 2);
--#
-- source: t/parser_precedence.test:283
select 0x80 - 4 / 2, (0x80 - 4) / 2, 0x80 - (4 / 2);
--#
-- source: t/parser_precedence.test:288
select 0xFF ^ 0xF0 ^ 0x0F, (0xFF ^ 0xF0) ^ 0x0F, 0xFF ^ (0xF0 ^ 0x0F);
--#
-- source: t/parser_precedence.test:289
select 0xFF ^ 0xF0 ^ 0x55, (0xFF ^ 0xF0) ^ 0x55, 0xFF ^ (0xF0 ^ 0x55);
--#
-- source: t/parser_precedence.test:292
select 0xFF ^ 0xF0 | 0x0F, (0xFF ^ 0xF0) | 0x0F, 0xFF ^ (0xF0 | 0x0F);
--#
-- source: t/parser_precedence.test:293
select 0xF0 | 0xFF ^ 0xF0, (0xF0 | 0xFF) ^ 0xF0, 0xF0 | (0xFF ^ 0xF0);
--#
-- source: t/parser_precedence.test:296
select 0xFF ^ 0xF0 & 0x0F, (0xFF ^ 0xF0) & 0x0F, 0xFF ^ (0xF0 & 0x0F);
--#
-- source: t/parser_precedence.test:297
select 0x0F & 0xFF ^ 0xF0, (0x0F & 0xFF) ^ 0xF0, 0x0F & (0xFF ^ 0xF0);
--#
-- source: t/parser_precedence.test:300
select 0xFF ^ 0xF0 << 2, (0xFF ^ 0xF0) << 2, 0xFF ^ (0xF0 << 2);
--#
-- source: t/parser_precedence.test:301
select 0x0F << 2 ^ 0xFF, (0x0F << 2) ^ 0xFF, 0x0F << (2 ^ 0xFF);
--#
-- source: t/parser_precedence.test:304
select 0xFF ^ 0xF0 >> 2, (0xFF ^ 0xF0) >> 2, 0xFF ^ (0xF0 >> 2);
--#
-- source: t/parser_precedence.test:305
select 0xFF >> 2 ^ 0xF0, (0xFF >> 2) ^ 0xF0, 0xFF >> (2 ^ 0xF0);
--#
-- source: t/parser_precedence.test:308
select 0xFF ^ 0xF0 + 0x0F, (0xFF ^ 0xF0) + 0x0F, 0xFF ^ (0xF0 + 0x0F);
--#
-- source: t/parser_precedence.test:309
select 0x0F + 0xFF ^ 0xF0, (0x0F + 0xFF) ^ 0xF0, 0x0F + (0xFF ^ 0xF0);
--#
-- source: t/parser_precedence.test:312
select 0xFF ^ 0xF0 - 1, (0xFF ^ 0xF0) - 1, 0xFF ^ (0xF0 - 1);
--#
-- source: t/parser_precedence.test:313
select 0x65 - 0x0F ^ 0x55, (0x65 - 0x0F) ^ 0x55, 0x65 - (0x0F ^ 0x55);
--#
-- source: t/parser_precedence.test:316
select 0xFF ^ 0xF0 * 2, (0xFF ^ 0xF0) * 2, 0xFF ^ (0xF0 * 2);
--#
-- source: t/parser_precedence.test:317
select 2 * 0xFF ^ 0xF0, (2 * 0xFF) ^ 0xF0, 2 * (0xFF ^ 0xF0);
--#
-- source: t/parser_precedence.test:320
select 0xFF ^ 0xF0 / 2, (0xFF ^ 0xF0) / 2, 0xFF ^ (0xF0 / 2);
--#
-- source: t/parser_precedence.test:321
select 0xF2 / 2 ^ 0xF0, (0xF2 / 2) ^ 0xF0, 0xF2 / (2 ^ 0xF0);
--#
-- source: t/parser_precedence.test:324
select 0xFF ^ 0xF0 % 0x20, (0xFF ^ 0xF0) % 0x20, 0xFF ^ (0xF0 % 0x20);
--#
-- source: t/parser_precedence.test:325
select 0xFF % 0x20 ^ 0xF0, (0xFF % 0x20) ^ 0xF0, 0xFF % (0x20 ^ 0xF0);
--#
-- source: t/parser_precedence.test:328
select 0xFF ^ 0xF0 DIV 2, (0xFF ^ 0xF0) DIV 2, 0xFF ^ (0xF0 DIV 2);
--#
-- source: t/parser_precedence.test:329
select 0xF2 DIV 2 ^ 0xF0, (0xF2 DIV 2) ^ 0xF0, 0xF2 DIV (2 ^ 0xF0);
--#
-- source: t/parser_precedence.test:332
select 0xFF ^ 0xF0 MOD 0x20, (0xFF ^ 0xF0) MOD 0x20, 0xFF ^ (0xF0 MOD 0x20);
--#
-- source: t/parser_stack.test:9
SELECT
((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((
((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((
((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((
1
))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
;
--#
-- source: t/parser_stack.test:35
drop view if exists view_overflow;
--#
-- source: t/parser_stack.test:38
CREATE VIEW view_overflow AS
SELECT
((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((
((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((
((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((
1
))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
;
--#
-- source: t/parser_stack.test:49
SELECT * from view_overflow;
--#
-- source: t/parser_stack.test:51
drop view view_overflow;
--#
-- source: t/parser_stack.test:59
CREATE PROCEDURE proc_overflow()
BEGIN

  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN

  select 1;
  select 2;
  select 3;

  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;

END $$

delimiter ;$$

call proc_overflow();

drop procedure proc_overflow;

--disable_warnings
drop function if exists func_overflow;
--enable_warnings

delimiter;
--#
-- source: t/parser_stack.test:102
create function func_overflow() returns int
BEGIN
  DECLARE x int default 0;

  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN

  SET x=x+1;
  SET x=x+2;
  SET x=x+3;

  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;

  return x;
END $$

delimiter ;$$

select func_overflow();

drop function func_overflow;

--disable_warnings
drop table if exists table_overflow;
--enable_warnings

create table table_overflow(a int, b int);

delimiter;
--#
-- source: t/parser_stack.test:149
create trigger trigger_overflow before insert on table_overflow
for each row
BEGIN

  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN

  SET NEW.b := NEW.a;
  SET NEW.b := NEW.b + 1;
  SET NEW.b := NEW.b + 2;
  SET NEW.b := NEW.b + 3;

  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;

END $$

delimiter ;$$

insert into table_overflow set a=10;
insert into table_overflow set a=20;
select * from table_overflow;

drop table table_overflow;

--disable_warnings
drop procedure if exists proc_35577;
--enable_warnings

delimiter;
--#
-- source: t/parser_stack.test:196
CREATE PROCEDURE proc_35577()
BEGIN
  DECLARE z_done INT DEFAULT 0;
  DECLARE t_done VARCHAR(5000);
  outer_loop: LOOP
    IF t_done=1  THEN
      LEAVE outer_loop;
    END IF;

    inner_block:BEGIN
      DECLARE z_done INT DEFAULT  0;
      SET z_done = 0;
      inner_loop: LOOP
        IF z_done=1  THEN
          LEAVE inner_loop;
        END IF;
        IF (t_done = 'a') THEN
          IF (t_done <> 0) THEN
            IF ( t_done > 0) THEN
              IF (t_done = 'a') THEN
                SET t_done = 'a';
              ELSEIF (t_done = 'a') THEN
                SET t_done = 'a';
              ELSEIF(t_done = 'a') THEN
                SET t_done = 'a';
              ELSEIF(t_done = 'a') THEN
                SET t_done = 'a';
              ELSEIF(t_done = 'a') THEN
                SET t_done = 'a';
              ELSEIF(t_done = 'a') THEN
                SET t_done = 'a';
              ELSEIF(t_done = 'a') THEN
                SET t_done = 'a';
              ELSEIF(t_done = 'a') THEN
                SET t_done = 'a';
              END IF;
            END IF;
          END IF;
        END IF;
      END LOOP inner_loop;
    END inner_block;
  END LOOP outer_loop;
END $$

delimiter ;$$

drop procedure proc_35577;





--disable_warnings
drop procedure if exists p_37269;
--enable_warnings

delimiter;
--#
-- source: t/parser_stack.test:254
create procedure p_37269()
begin
  declare done int default 0;
  declare varb int default 0;
  declare vara int default 0;

  repeat
    select now();
  until done end repeat;
  while varb do
    select now();
    begin
      select now();
      repeat
        select now();
      until done end repeat;
      if vara then 
        select now();
        repeat
          select now();
          loop
            select now();
          end loop;
          repeat
            select now();
            label1: while varb do
              select now();
            end while label1;
            if vara then 
              select now();
              repeat
                select now();
              until done end repeat;
              begin
                select now();
                while varb do
                  select now();
                  label1: while varb do
                    select now();
                  end while label1;
                  if vara then 
                    select now();
                    while varb do
                      select now();
                      loop
                        select now();
                      end loop;
                      repeat
                        select now();
                        loop
                          select now();
                          while varb do
                            select now();
                          end while;
                          repeat
                            select now();
                            label1: loop
                              select now();
                              if vara then 
                                select now();
                              end if;
                            end loop label1;
                          until done end repeat;
                        end loop;
                      until done end repeat;
                    end while;
                  end if;
                end while;
              end;
            end if;
          until done end repeat;
        until done end repeat;
      end if;
    end;
  end while;
end $$

delimiter ;$$

drop procedure p_37269;






--disable_warnings
drop procedure if exists p_37228;
--enable_warnings

delimiter;
--#
-- source: t/partition.test:25
CREATE TABLE t1 (
       id MEDIUMINT NOT NULL AUTO_INCREMENT,
       dt DATE, st VARCHAR(255), uid INT,
       id2nd LONGBLOB, filler VARCHAR(255), PRIMARY KEY(id, dt)
);
--#
-- source: t/partition.test:30
INSERT INTO t1 (dt, st, uid, id2nd, filler) VALUES
   ('1991-03-14', 'Initial Insert', 200, 1234567, 'No Data'),
   ('1991-02-26', 'Initial Insert', 201, 1234567, 'No Data'),
   ('1992-03-16', 'Initial Insert', 234, 1234567, 'No Data'),
   ('1992-07-02', 'Initial Insert', 287, 1234567, 'No Data'),
   ('1991-05-26', 'Initial Insert', 256, 1234567, 'No Data'),
   ('1991-04-25', 'Initial Insert', 222, 1234567, 'No Data'),
   ('1993-03-12', 'Initial Insert', 267, 1234567, 'No Data'),
   ('1993-03-14', 'Initial Insert', 291, 1234567, 'No Data'),
   ('1991-12-20', 'Initial Insert', 298, 1234567, 'No Data'),
   ('1994-10-31', 'Initial Insert', 220, 1234567, 'No Data');
--#
-- source: t/partition.test:46
INSERT INTO t1 (dt, st, uid, id2nd, filler) VALUES
   ('1991-07-14', 'After Partitioning Insert', 299, 1234567, 'Insert row');
--#
-- source: t/partition.test:48
UPDATE t1 SET filler='Updating the row' WHERE uid=298;
--#
-- source: t/partition.test:55
CREATE TABLE t1 (
a char(2) NOT NULL,
b char(2) NOT NULL,
c int(10) unsigned NOT NULL,
d varchar(255) DEFAULT NULL,
e varchar(1000) DEFAULT NULL,
PRIMARY KEY (a, b, c),
KEY (a),
KEY (a, b)
)
/*!50100 PARTITION BY KEY (a)
PARTITIONS 20 */;
--#
-- source: t/partition.test:85
UPDATE t1 AS A,
(SELECT '03' AS a, '06' AS b, 343 AS c, 'last' AS d) AS B
SET A.e = B.d  
WHERE A.a = '03'  
AND A.b = '06' 
AND A.c = 343;
--#
-- source: t/partition.test:97
CREATE TABLE t1 (a VARCHAR(51) CHARACTER SET latin1)
PARTITION BY KEY (a) PARTITIONS 1;
--#
-- source: t/partition.test:101
EXPLAIN SELECT 1 FROM t1 WHERE a > 1;
--#
-- source: t/partition.test:108
CREATE TABLE t1 (a INT NOT NULL, b INT NOT NULL)
PARTITION BY KEY (a) PARTITIONS 2;
--#
-- source: t/partition.test:110
INSERT INTO t1 VALUES (0,1), (0,2);
--#
-- source: t/partition.test:115
UPDATE t1 SET a = 1, b = 1 WHERE a = 0 AND b = 2;
--#
-- source: t/partition.test:125
CREATE TABLE t1
(id INT NOT NULL PRIMARY KEY,
 name VARCHAR(16) NOT NULL,
 year YEAR,
 INDEX name (name(8))
)
PARTITION BY HASH(id) PARTITIONS 2;
--#
-- source: t/partition.test:133
INSERT INTO t1 VALUES ( 1, 'FooBar', '1924' );
--#
-- source: t/partition.test:139
UPDATE t1, t2 SET t1.year = '1955' WHERE t1.name = 'FooBar';
--#
-- source: t/partition.test:147
CREATE TABLE t1 (
  `id` int NOT NULL,
  `user_num` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB CHARSET=latin1;
--#
-- source: t/partition.test:152
INSERT INTO t1 VALUES (1,8601);
--#
-- source: t/partition.test:153
INSERT INTO t1 VALUES (2,8601);
--#
-- source: t/partition.test:154
INSERT INTO t1 VALUES (3,8601);
--#
-- source: t/partition.test:155
INSERT INTO t1 VALUES (4,8601);
--#
-- source: t/partition.test:156
CREATE TABLE t2 (
  `id` int(11) NOT NULL,
  `user_num` int DEFAULT NULL,
  `name` varchar(64) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB CHARSET=latin1
PARTITION BY HASH (id)
PARTITIONS 2;
--#
-- source: t/partition.test:164
INSERT INTO t2 VALUES (1,8601,'John');
--#
-- source: t/partition.test:165
INSERT INTO t2 VALUES (2,8601,'JS');
--#
-- source: t/partition.test:166
INSERT INTO t2 VALUES (3,8601,'John S');
--#
-- source: t/partition.test:168
UPDATE t1, t2 SET t2.name = 'John Smith' WHERE t1.user_num = t2.user_num;
--#
-- source: t/partition.test:190
SELECT PARTITION_EXPRESSION, SUBPARTITION_EXPRESSION FROM INFORMATION_SCHEMA.PARTITIONS WHERE TABLE_NAME='t1';
--#
-- source: t/partition.test:206
CREATE TABLE t1 (
  a int NOT NULL,
  b int NOT NULL);
--#
-- source: t/partition.test:210
CREATE TABLE t2 (
  a int NOT NULL,
  b int NOT NULL,
  INDEX(b)
)
PARTITION BY HASH(a) PARTITIONS 2;
--#
-- source: t/partition.test:217
INSERT INTO t1 VALUES (399, 22);
--#
-- source: t/partition.test:218
INSERT INTO t2 VALUES (1, 22), (1, 42);
--#
-- source: t/partition.test:220
INSERT INTO t2 SELECT 1, 399 FROM t2, t1
WHERE t1.b = t2.b;
--#
-- source: t/partition.test:238
INSERT INTO t1 VALUES ('2007-07-30 17:35:48', 'p1');
--#
-- source: t/partition.test:239
INSERT INTO t1 VALUES ('2009-07-14 17:35:55', 'pmax');
--#
-- source: t/partition.test:240
INSERT INTO t1 VALUES ('2009-09-21 17:31:42', 'pmax');
--#
-- source: t/partition.test:243
SELECT * FROM t1 where a between '2007-01-01' and '2007-08-01';
--#
-- source: t/partition.test:245
EXPLAIN SELECT * FROM t1 where a between '2007-01-01' and '2007-08-01';
--#
-- source: t/partition.test:246
EXPLAIN SELECT * FROM t1 where a = '2007-07-30 17:35:48';
--#
-- source: t/partition.test:276
insert into t1 values (1,1),(2,1),(2,2),(2,3);
--#
-- source: t/partition.test:286
create table t1 (a int)
partition by hash (a);
--#
-- source: t/partition.test:293
create index i2 on t1 (a);
--#
-- source: t/partition.test:299
CREATE TABLE t0 (a INT PRIMARY KEY);
--#
-- source: t/partition.test:301
CREATE TABLE t1 (a INT, FOREIGN KEY (a) REFERENCES t0 (a))
PARTITION BY HASH (a);
--#
-- source: t/partition.test:308
CREATE TABLE t1 (
  pk INT NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (pk)
)
/*!50100 PARTITION BY HASH (pk)
PARTITIONS 2 */;
--#
-- source: t/partition.test:317
SELECT * FROM t1 WHERE pk < 0 ORDER BY pk;
--#
-- source: t/partition.test:324
CREATE TABLE t1 (a INT)
ENGINE=NonExistentEngine;
--#
-- source: t/partition.test:327
CREATE TABLE t1 (a INT)
ENGINE=NonExistentEngine
PARTITION BY HASH (a);
--#
-- source: t/partition.test:374
INSERT INTO t1 VALUES (2), (40), (40), (70), (60), (90), (199);
--#
-- source: t/partition.test:375
SELECT a FROM t1 WHERE a BETWEEN 60 AND 95 ORDER BY a ASC;
--#
-- source: t/partition.test:377
SELECT a FROM t1 WHERE a BETWEEN 60 AND 95;
--#
-- source: t/partition.test:378
INSERT INTO t1 VALUES (200), (250), (210);
--#
-- source: t/partition.test:379
SELECT a FROM t1 WHERE a BETWEEN 60 AND 220 ORDER BY a ASC;
--#
-- source: t/partition.test:380
SELECT a FROM t1 WHERE a BETWEEN 200 AND 220 ORDER BY a ASC;
--#
-- source: t/partition.test:381
SELECT a FROM t1 WHERE a BETWEEN 60 AND 95 ORDER BY a DESC;
--#
-- source: t/partition.test:382
SELECT a FROM t1 WHERE a BETWEEN 60 AND 220 ORDER BY a DESC;
--#
-- source: t/partition.test:383
SELECT a FROM t1 WHERE a BETWEEN 200 AND 220 ORDER BY a DESC;
--#
-- source: t/partition.test:385
SELECT a FROM t1 WHERE a BETWEEN 60 AND 220;
--#
-- source: t/partition.test:387
SELECT a FROM t1 WHERE a BETWEEN 200 AND 220;
--#
-- source: t/partition.test:408
INSERT INTO t1 VALUES (1,1,0), (1,1,1), (1,1,2), (1,1,53), (1,1,4), (1,1,5),
(1,1,6), (1,1,7), (1,1,8), (1,1,9), (1,1,10), (1,1,11), (1,1,12), (1,1,13),
(1,1,14), (1,1,15), (1,1,16), (1,1,67), (1,1,18), (1,1,19), (1,1,20), (1,1,21),
(1,1,22), (1,1,23), (1,1,24), (1,1,75), (1,1,26), (1,1,27), (1,1,128),
(1,1,79), (1,1,30), (1,1,31), (1,1,32), (1,1,33), (1,1,34), (1,1,85), (1,1,36),
(1,1,37), (1,1,38), (1,1,39), (1,1,40), (1,1,241), (1,1,42), (1,1,43),
(1,1,44), (1,1,45), (1,1,46), (1,1,147), (1,1,48), (1,1,49), (1,2,0), (1,2,1),
(1,2,2), (1,2,3), (1,2,4), (1,2,5), (1,2,6), (1,2,7), (1,2,8), (1,2,9),
(1,2,10), (1,2,11), (1,2,12), (1,2,13), (1,2,14), (1,2,15), (1,2,16), (1,2,17),
(1,2,18), (1,2,19), (1,2,20), (1,2,21), (1,2,22), (1,2,23), (1,2,24), (1,2,25),
(1,2,26), (1,2,27), (1,2,28), (1,2,29), (1,2,30), (1,2,31), (1,2,32), (1,2,33),
(1,2,34), (1,2,35), (1,2,36), (1,2,37), (1,2,38), (1,2,39), (1,2,40), (1,2,41),
(1,2,42), (1,2,43), (1,2,44), (1,2,45), (1,2,46), (1,2,47), (1,2,48), (1,2,49),
(1,6,0), (1,6,1), (1,6,2), (1,6,3), (1,6,4), (1,6,5), (1,6,6), (1,6,7),
(1,6,8), (1,6,9), (1,6,10), (1,6,11), (1,6,12), (1,6,13), (1,6,14), (1,6,15),
(1,6,16), (1,6,17), (1,6,18), (1,6,19), (1,6,20), (1,6,21), (1,6,22), (1,6,23),
(1,6,24), (1,6,25), (1,6,26), (1,6,27), (1,6,28), (1,6,29), (1,6,30), (1,6,31),
(1,6,32), (1,6,33), (1,6,34), (1,6,35), (1,6,36), (1,6,37), (1,6,38), (1,6,39),
(1,6,40), (1,6,41), (1,6,42), (1,6,43), (1,6,44), (1,6,45), (1,6,46), (1,6,47),
(1,6,48), (1,6,49), (1,7,0), (1,7,1), (1,7,2), (1,7,3), (1,7,4), (1,7,5),
(1,7,6), (1,7,7), (1,7,8), (1,7,9), (1,7,10), (1,7,11), (1,7,12), (1,7,13),
(1,7,14), (1,7,15), (1,7,16), (1,7,17), (1,7,18), (1,7,19), (1,7,20), (1,7,21),
(1,7,22), (1,7,23), (1,7,24), (1,7,25), (1,7,26), (1,7,27), (1,7,28), (1,7,29),
  (1,7,30), (1,7,31), (1,7,32), (1,7,33), (1,7,34), (1,7,35), (1,7,38), (1,7,39),
(1,7,90), (1,7,41), (1,7,43), (1,7,48), (1,7,49), (1,9,0), (1,9,1), (1,9,2),
(1,9,3), (1,9,4), (1,9,5), (1,9,6), (1,9,7), (1,9,8), (1,9,9), (1,9,10),
(1,9,11), (1,9,12), (1,9,13), (1,9,14), (1,9,15), (1,9,16), (1,9,17), (1,9,18),
(1,9,19), (1,9,20), (1,9,21), (1,9,22), (1,9,23), (1,9,24), (1,9,25), (1,9,26),
(1,9,29), (1,9,32), (1,9,35), (1,9,38), (1,10,0), (1,10,1), (1,10,2), (1,10,3),
(1,10,4), (1,10,5), (1,10,6), (1,10,7), (1,10,8), (1,10,9), (1,10,10),
(1,10,11), (1,10,13), (1,10,14), (1,10,15), (1,10,16), (1,10,17), (1,10,18),
(1,10,22), (1,10,24), (1,10,25), (1,10,26), (1,10,28), (1,10,131), (1,10,33),
(1,10,84), (1,10,35), (1,10,40), (1,10,42), (1,10,49), (1,11,0), (1,11,1),
(1,11,2), (1,11,3), (1,11,4), (1,11,5), (1,11,6), (1,11,7), (1,11,8), (1,11,9),
(1,11,10), (1,11,11), (1,11,12), (1,11,13), (1,11,14), (1,11,15), (1,11,16),
(1,11,17), (1,11,18), (1,11,19), (1,11,20), (1,11,21), (1,11,22), (1,11,23),
(1,11,24), (1,11,25), (1,11,26), (1,11,27), (1,11,28), (1,11,30), (1,11,31),
(1,11,32), (1,11,33), (1,11,34), (1,11,35), (1,11,37), (1,11,39), (1,11,40),
(1,11,42), (1,11,44), (1,11,45), (1,11,47), (1,11,48), (1,14,104), (1,14,58),
(1,14,12), (1,14,13), (1,14,15), (1,14,16), (1,14,17), (1,14,34), (1,15,0),
(1,15,1), (1,15,2), (1,15,3), (1,15,4), (1,15,5), (1,15,7), (1,15,9),
(1,15,15), (1,15,27), (1,15,49), (1,16,0), (1,16,1), (1,16,3), (1,17,4),
(1,19,1);
--#
-- source: t/partition.test:451
SELECT COUNT(*) FROM t1 WHERE b NOT IN ( 1,2,6,7,9,10,11 );
--#
-- source: t/partition.test:452
SELECT SUM(c) FROM t1 WHERE b NOT IN ( 1,2,6,7,9,10,11 );
--#
-- source: t/partition.test:463
CREATE TABLE `t1` (
  `c1` int(11) DEFAULT NULL,
  KEY `c1` (`c1`)
) DEFAULT CHARSET=latin1;
--#
-- source: t/partition.test:473
INSERT INTO `t1` VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),(11),(12),(13),(14),(15),(16),(17),(18),(19),(20);
--#
-- source: t/partition.test:474
INSERT INTO `t2` VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),(11),(12),(13),(14),(15),(16),(17),(18),(19),(20);
--#
-- source: t/partition.test:477
EXPLAIN SELECT c1 FROM t1 WHERE (c1 > 10 AND c1 < 13) OR (c1 > 17 AND c1 < 20);
--#
-- source: t/partition.test:480
SELECT c1 FROM t1 WHERE (c1 > 10 AND c1 < 13) OR (c1 > 17 AND c1 < 20);
--#
-- source: t/partition.test:483
EXPLAIN SELECT c1 FROM t2 WHERE (c1 > 10 AND c1 < 13) OR (c1 > 17 AND c1 < 20);
--#
-- source: t/partition.test:486
SELECT c1 FROM t2 WHERE (c1 > 10 AND c1 < 13) OR (c1 > 17 AND c1 < 20);
--#
-- source: t/partition.test:509
EXPLAIN SELECT c1 FROM t1 WHERE (c1 > 2 AND c1 < 5);
--#
-- source: t/partition.test:512
SELECT c1 FROM t1 WHERE (c1 > 2 AND c1 < 5);
--#
-- source: t/partition.test:515
EXPLAIN SELECT c1 FROM t2 WHERE (c1 > 2 AND c1 < 5);
--#
-- source: t/partition.test:518
SELECT c1 FROM t2 WHERE (c1 > 2 AND c1 < 5);
--#
-- source: t/partition.test:521
EXPLAIN SELECT c1 FROM t1 WHERE (c1 > 12 AND c1 < 15);
--#
-- source: t/partition.test:524
SELECT c1 FROM t1 WHERE (c1 > 12 AND c1 < 15);
--#
-- source: t/partition.test:527
EXPLAIN SELECT c1 FROM t2 WHERE (c1 > 12 AND c1 < 15);
--#
-- source: t/partition.test:530
SELECT c1 FROM t2 WHERE (c1 > 12 AND c1 < 15);
--#
-- source: t/partition.test:560
SELECT * FROM t1 LIMIT 1;
--#
-- source: t/partition.test:568
create table t1 (id int auto_increment, s1 int, primary key (id));
--#
-- source: t/partition.test:571
insert into t1 values (null,6);
--#
-- source: t/partition.test:587
create table t1 (a int)
partition by key(a)
partitions 0.2+e1;
--#
-- source: t/partition.test:591
create table t1 (a int)
partition by key(a)
partitions -1;
--#
-- source: t/partition.test:599
create table t1 (a int)
partition by key(a)
partitions 1e+300;
--#
-- source: t/partition.test:639
create table t1 (a bigint unsigned)
partition by hash (a);
--#
-- source: t/partition.test:641
insert into t1 values (0xFFFFFFFFFFFFFFFD);
--#
-- source: t/partition.test:642
insert into t1 values (0xFFFFFFFFFFFFFFFE);
--#
-- source: t/partition.test:643
select * from t1 where (a + 1) < 10;
--#
-- source: t/partition.test:644
select * from t1 where (a + 1) > 10;
--#
-- source: t/partition.test:663
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key(a,b))
partition by key (a);
--#
-- source: t/partition.test:684
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key(a,b))
partition by key (a, b);
--#
-- source: t/partition.test:809
CREATE TABLE t1 (
a int not null)
partition by key(a);
--#
-- source: t/partition.test:816
insert into t1 values (3);
--#
-- source: t/partition.test:817
insert into t1 values (4);
--#
-- source: t/partition.test:831
INSERT INTO t1 VALUES
(1, 'desk organiser', '2003-10-15'),
(2, 'CD player', '1993-11-05'),
(3, 'TV set', '1996-03-10'),
(4, 'bookcase', '1982-01-10'),
(5, 'exercise bike', '2004-05-09'),
(6, 'sofa', '1987-06-05'),
(7, 'popcorn maker', '2001-11-22'),
(8, 'acquarium', '1992-08-04'),
(9, 'study desk', '1984-09-16'),
(10, 'lava lamp', '1998-12-25');
--#
-- source: t/partition.test:843
SELECT * from t1 ORDER BY a;
--#
-- source: t/partition.test:868
CREATE TABLE t1 (a int, b int, primary key(a,b))
PARTITION BY KEY(b,a) PARTITIONS 4;
--#
-- source: t/partition.test:871
insert into t1 values (0,0),(1,1),(2,2),(3,3),(4,4),(5,5),(6,6);
--#
-- source: t/partition.test:872
select * from t1 where a = 4;
--#
-- source: t/partition.test:882
INSERT INTO t1 VALUES (0,0),(1,1),(2,2),(3,3),(4,4),(5,5),(6,6);
--#
-- source: t/partition.test:883
SELECT * FROM t1 WHERE c1 = 4;
--#
-- source: t/partition.test:905
REPLACE t1 SET a = 4;
--#
-- source: t/partition.test:915
insert into t1 values (2), (3);
--#
-- source: t/partition.test:925
CREATE TABLE t1 (a int)
PARTITION BY HASH(a)
PARTITIONS 5;
--#
-- source: t/partition.test:942
update t1 set a = 5;
--#
-- source: t/partition.test:1009
insert into t1 values(10,10,'10');
--#
-- source: t/partition.test:1010
insert into t1 values(2,2,'2');
--#
-- source: t/partition.test:1011
select * from t1 where f1 = 2;
--#
-- source: t/partition.test:1023
insert into t1 values(10,1);
--#
-- source: t/partition.test:1024
select * from t1 where f1 = 10;
--#
-- source: t/partition.test:1044
create table t1 (f_int1 integer, f_int2 integer, primary key (f_int1))
  partition by hash(f_int1) partitions 2;
--#
-- source: t/partition.test:1047
replace into t1 values (1,1),(2,2);
--#
-- source: t/partition.test:1138
INSERT INTO t1 SET f_int1 = NULL , f_int2 = -20, f_char1 = CAST(-20 AS CHAR),
                   f_char2 = CAST(-20 AS CHAR), f_charbig = '#NULL#';
--#
-- source: t/partition.test:1140
SELECT * FROM t1 WHERE f_int1 IS NULL;
--#
-- source: t/partition.test:1157
INSERT INTO t1 SET f_int1 = 2, f_int2 = 2, f_char1 = '2', f_char2 = '2', f_charbig = '===2===';
--#
-- source: t/partition.test:1168
create procedure p ()
begin
create table t1 (s1 mediumint,s2 mediumint)
partition by list (s2)
(partition p1 values in (0),
 partition p2 values in (1));
end//

call p()//
drop procedure p//
drop table t1;

create procedure p ()
begin
create table t1 (a int not null,b int not null,c int not null,primary key (a,b))
partition by range (a)
subpartition by hash (a+b)
(partition x1 values less than (1)
 (subpartition x11,
  subpartition x12),
 partition x2 values less than (5)
 (subpartition x21,
  subpartition x22));
end//

call p()//
drop procedure p//
drop table t1//
delimiter ;//






create table t1 (a int,b int,c int,key(a,b))
partition by range (a)
partitions 3
(partition x1 values less than (0),
 partition x2 values less than (10),
 partition x3 values less than maxvalue);

insert into t1 values (NULL, 1, 1);
insert into t1 values (0, 1, 1);
insert into t1 values (12, 1, 1);

--sorted_result
select partition_name, partition_description, table_rows
from information_schema.partitions where table_schema ='test';
SHOW CREATE TABLE t1;
drop table t1;


--error ER_MULTIPLE_DEF_CONST_IN_LIST_PART_ERROR
create table t1 (a int,b int, c int)
partition by list(a)
partitions 2
(partition x123 values in (11,12),
 partition x234 values in (1 ,NULL, NULL));

--error ER_MULTIPLE_DEF_CONST_IN_LIST_PART_ERROR
create table t1 (a int,b int, c int)
partition by list(a)
partitions 2
(partition x123 values in (11, NULL),
 partition x234 values in (1 ,NULL));

create table t1 (a int,b int, c int)
partition by list(a)
partitions 2
(partition x123 values in (11, 12),
 partition x234 values in (5, 1));
--error ER_NO_PARTITION_FOR_GIVEN_VALUE
insert into t1 values (NULL,1,1);
drop table t1;

create table t1 (a int,b int, c int)
partition by list(a)
partitions 2
(partition x123 values in (11, 12),
 partition x234 values in (NULL, 1));

insert into t1 values (11,1,6);
insert into t1 values (NULL,1,1);

--sorted_result
select partition_name, partition_description, table_rows
from information_schema.partitions where table_schema ='test';
drop table t1;




create table t1 (a int)
partition by list (a)
(partition p0 values in (1));

--error ER_PARSE_ERROR
alter table t1 rebuild partition;

drop table t1;




create table t1 (a int)
partition by list (a)
(partition p0 values in (5));

--error ER_NO_PARTITION_FOR_GIVEN_VALUE
insert into t1 values (0);

drop table t1;




create table t1 (a int)
partition by range (a) subpartition by hash (a)
(partition p0 values less than (100));

show create table t1;
alter table t1 add partition (partition p1 values less than (200)
(subpartition subpart21));

show create table t1;

drop table t1;

create table t1 (a int)
partition by key (a);

show create table t1;
alter table t1 add partition (partition p1);
show create table t1;

drop table t1;




--error ER_PARSE_ERROR
create table t1 (a int, b int)
partition by range (a)
subpartition by hash(a)
(partition p0 values less than (0) (subpartition sp0),
 partition p1 values less than (1));

--error ER_PARSE_ERROR
create table t1 (a int, b int)
partition by range (a)
subpartition by hash(a)
(partition p0 values less than (0),
 partition p1 values less than (1) (subpartition sp0));




--error ER_PARSE_ERROR
create table t1 (a int, b int)
partition by list (a)
subpartition by hash(a)
(partition p0 values in (0),
 partition p1 values in (1) (subpartition sp0));





--error ER_SUBPARTITION_ERROR
create table t1 (a int)
partition by hash (a)
(partition p0 (subpartition sp0));




create table t1 (a int)
partition by range (a)
(partition p0 values less than (1));

--error ER_PARTITION_WRONG_VALUES_ERROR
alter table t1 add partition (partition p1 values in (2));
--error ER_PARTITION_REQUIRES_VALUES_ERROR
alter table t1 add partition (partition p1);

drop table t1;

create table t1 (a int)
partition by list (a)
(partition p0 values in (1));

--error ER_PARTITION_WRONG_VALUES_ERROR
alter table t1 add partition (partition p1 values less than (2));
--error ER_PARTITION_REQUIRES_VALUES_ERROR
alter table t1 add partition (partition p1);

drop table t1;

create table t1 (a int)
partition by hash (a)
(partition p0);

--error ER_PARTITION_WRONG_VALUES_ERROR
alter table t1 add partition (partition p1 values less than (2));
--error ER_PARTITION_WRONG_VALUES_ERROR
alter table t1 add partition (partition p1 values in (2));

drop table t1;




create table t1 (a int)
partition by list (a)
(partition p0 values in (1));

--error ER_PARSE_ERROR
alter table t1 rebuild partition;

drop table t1;




create table t2 (s1 int not null auto_increment, primary key (s1)) partition by list (s1) (partition p1 values in (1),partition p2 values in (2),partition p3 values in (3),partition p4 values in (4));
insert into t2 values (null),(null),(null);
select * from t2;
select * from t2 where s1 < 2;
update t2 set s1 = s1 + 1 order by s1 desc;
select * from t2 where s1 < 3;
select * from t2 where s1 = 2;
drop table t2;




--error ER_PARTITION_NO_TEMPORARY
create temporary table t1 (a int) partition by hash(a);





create table t1 (a int, b int) partition by list (a)
  (partition p1 values in (1), partition p2 values in (2));
--error ER_UNIQUE_KEY_NEED_ALL_FIELDS_IN_PF
alter table t1 add primary key (b);
show create table t1;
drop table t1;











create table t1 (a int unsigned not null auto_increment primary key)
partition by key(a);
alter table t1 rename t2, add c char(10), comment "no comment";
show create table t2;

drop table t2;




create table t1 (f1 int) partition by hash (f1) as select 1;
drop table t1;




prepare stmt1 from 'create table t1 (s1 int) partition by hash (s1)';
execute stmt1;
--error ER_TABLE_EXISTS_ERROR
execute stmt1;
drop table t1;




delimiter |;
eval CREATE PROCEDURE test.p1(IN i INT)
BEGIN
  DECLARE CONTINUE HANDLER FOR sqlexception BEGIN END;
  DROP TABLE IF EXISTS t1;
  CREATE TABLE t1 (num INT,PRIMARY KEY(num));
  START TRANSACTION;
    INSERT INTO t1 VALUES(i);
    savepoint t1_save;
    INSERT INTO t1 VALUES (14);
    ROLLBACK to savepoint t1_save;
    COMMIT;
END|
delimiter ;|
CALL test.p1(12);
CALL test.p1(13);
drop table t1;
drop procedure test.p1;




CREATE TABLE t1 (a int not null)
partition by key(a)
(partition p0 COMMENT='first partition');
drop table t1;




CREATE TABLE t1 (`a b` int not null)
partition by key(`a b`);
drop table t1;

CREATE TABLE t1 (`a b` int not null)
partition by hash(`a b`);
drop table t1;





create table t1 (f1 integer) partition by range(f1)
(partition p1 values less than (0), partition p2 values less than (10));
insert into t1 set f1 = null;
select * from t1 where f1 is null;
analyze table t1;
explain select * from t1 where f1 is null;
drop table t1;

create table t1 (f1 integer) partition by list(f1)
(partition p1 values in (1), partition p2 values in (null));
insert into t1 set f1 = null;
insert into t1 set f1 = 1;
select * from t1 where f1 is null or f1 = 1;
drop table t1;

create table t1 (f1 smallint)
partition by list (f1) (partition p0 values in (null));
insert into t1 values (null);
select * from t1 where f1 is null;
select * from t1 where f1 < 1;
select * from t1 where f1 <= NULL;
select * from t1 where f1 < NULL;
select * from t1 where f1 >= NULL;
select * from t1 where f1 > NULL;
select * from t1 where f1 > 1;
drop table t1;

create table t1 (f1 smallint)
partition by range (f1) (partition p0 values less than (0));
insert into t1 values (null);
select * from t1 where f1 is null;
drop table t1;

create table t1 (f1 integer) partition by list(f1)
(
 partition p1 values in (1),
 partition p2 values in (NULL),
 partition p3 values in (2),
 partition p4 values in (3),
 partition p5 values in (4)
);

insert into t1 values (1),(2),(3),(4),(null);
select * from t1 where f1 < 3;
analyze table t1;
explain select * from t1 where f1 < 3;
select * from t1 where f1 is null;
explain select * from t1 where f1 is null;
drop table t1;

create table t1 (f1 int) partition by list(f1 div 2)
(
 partition p1 values in (1),
 partition p2 values in (NULL),
 partition p3 values in (2),
 partition p4 values in (3),
 partition p5 values in (4)
);

insert into t1 values (2),(4),(6),(8),(null);
select * from t1 where f1 < 3;
analyze table t1;
explain select * from t1 where f1 < 3;
select * from t1 where f1 is null;
explain select * from t1 where f1 is null;
drop table t1;

create table t1 (a int) partition by LIST(a) (
  partition pn values in (NULL),
  partition p0 values in (0),
  partition p1 values in (1),
  partition p2 values in (2)
);
insert into t1 values (NULL),(0),(1),(2);
select * from t1 where a is null or a < 2;
analyze table t1;
explain select * from t1 where a is null or a < 2;
select * from t1 where a is null or a < 0 or a > 1;
explain select * from t1 where a is null or a < 0 or a > 1;
drop table t1;




CREATE TABLE t1 (id INT NOT NULL PRIMARY KEY, name VARCHAR(20)) 
DEFAULT CHARSET=latin1
PARTITION BY RANGE(id)
(PARTITION p0  VALUES LESS THAN (10),
PARTITION p1 VALUES LESS THAN (20),
PARTITION p2 VALUES LESS THAN (30));
analyze table t1;
--replace_column 6 0 7 0 8 0 9 0 12 NULL 13 NULL 14 NULL
SHOW TABLE STATUS;
DROP TABLE t1;




--error ER_PARTITION_CONST_DOMAIN_ERROR
create table t1 (a bigint unsigned)
partition by list (a)
(partition p0 values in (0-1));

create table t1 (a bigint unsigned)
partition by range (a)
(partition p0 values less than (10));

--error ER_NO_PARTITION_FOR_GIVEN_VALUE
insert into t1 values (0xFFFFFFFFFFFFFFFF);

drop table t1;




create table t1 (a int)
partition by list (a)
(partition `s1 s2` values in (0));
drop table t1;

create table t1 (a int)
partition by list (a)
(partition `7` values in (0));
drop table t1;

--error ER_WRONG_PARTITION_NAME
create table t1 (a int)
partition by list (a)
(partition `s1 s2 ` values in (0));

--error ER_WRONG_PARTITION_NAME
create table t1 (a int)
partition by list (a)
subpartition by hash (a)
(partition p1 values in (0) (subpartition `p1 p2 `));




CREATE TABLE t1 (a int)
PARTITION BY LIST (a)
(PARTITION p0 VALUES IN (NULL));
SHOW CREATE TABLE t1;
DROP TABLE t1;

--error ER_NULL_IN_VALUES_LESS_THAN
CREATE TABLE t1 (a int)
PARTITION BY RANGE(a)
(PARTITION p0 VALUES LESS THAN (NULL));




create table t1 (s1 int auto_increment primary key)
partition by list (s1)
(partition p1 values in (1),
 partition p2 values in (2),
 partition p3 values in (3));
insert into t1 values (null);
insert into t1 values (null);
insert into t1 values (null);
analyze table t1;
select auto_increment from information_schema.tables where table_name='t1';
select * from t1;
drop table t1;




create table t1 (a int)
partition by key(a);
insert into t1 values (1);
create index inx1 on t1(a);
drop table t1;




--error ER_PARTITION_MERGE_ERROR
create table t1 (a int)
partition by key (a)
(partition p0 engine = MERGE);




create table t1 (a varchar(1))
partition by key (a)
as select 'a';

show create table t1;
drop table t1;




CREATE TABLE t1 (a int) PARTITION BY KEY(a);
INSERT into t1 values (1), (2);
analyze table t1;
--replace_column 9 0 12 NULL 13 NULL 14 NULL
SHOW TABLE STATUS;
DELETE from t1 where a = 1;
analyze table t1;
--replace_column 9 0 12 NULL 13 NULL 14 NULL
SHOW TABLE STATUS;
ALTER TABLE t1 OPTIMIZE PARTITION p0;
analyze table t1;
--replace_column 12 NULL 13 NULL 14 NULL
SHOW TABLE STATUS;
DROP TABLE t1;




CREATE TABLE t1 (a int, index(a)) PARTITION BY KEY(a);
ALTER TABLE t1 DISABLE KEYS;
ALTER TABLE t1 ENABLE KEYS;
DROP TABLE t1;





create table t1 (a int)
partition by key (a);

REPAIR TABLE t1;
OPTIMIZE TABLE t1;
CHECK TABLE t1;
ANALYZE TABLE t1;

drop table t1;




--disable_warnings
drop procedure if exists mysqltest_1;
--enable_warnings

create table t1 (a int)
partition by list (a)
(partition p0 values in (0));

insert into t1 values (0);
delimiter;
--#
-- source: t/partition_binlog.test:17
INSERT INTO t1 VALUES (1), (10), (100), (1000);
--#
-- source: t/partition_binlog_stmt.test:16
CREATE TABLE t1
(id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
 name TINYBLOB NOT NULL,
 modified TIMESTAMP DEFAULT '0000-00-00 00:00:00',
 INDEX namelocs (name(255))) ENGINE = InnoDB
PARTITION BY HASH(id) PARTITIONS 2;
--#
-- source: t/partition_binlog_stmt.test:25
INTO TABLE t1 (name);
--#
-- source: t/partition_charset.test:20
insert into t1 values (1),(3);
--#
-- source: t/partition_check_myisam.test:6
CREATE TABLE t1 (c1 INT, PRIMARY KEY (c1)) ENGINE=INNODB;
--#
-- source: t/partition_check_myisam.test:7
CREATE TABLE t2 (c1 INT, PRIMARY KEY (c1),
                 FOREIGN KEY (c1) REFERENCES t1 (c1)
                 ON DELETE CASCADE)
ENGINE=INNODB;
--#
-- source: t/partition_column.test:23
INSERT INTO t1 VALUES(1, 'Ann', 'dep1', 'Russia');
--#
-- source: t/partition_column.test:24
INSERT INTO t1 VALUES(2, 'Bob', 'dep1', 'Croatia');
--#
-- source: t/partition_column.test:25
INSERT INTO t1 VALUES(3, 'Cecil', 'dep2', 'Russia');
--#
-- source: t/partition_column.test:27
INSERT INTO t1 VALUES(3, 'Dan', 'dep2', 'Croatia');
--#
-- source: t/partition_column.test:29
SELECT PARTITION_NAME,TABLE_ROWS
FROM INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_NAME = 't1';
--#
-- source: t/partition_column.test:33
SELECT * FROM t1 WHERE department = 'dep2' and country = 'Croatia';
--#
-- source: t/partition_column.test:34
SELECT * FROM t1 WHERE department = 'dep1' and country = 'Croatia';
--#
-- source: t/partition_column.test:111
insert into t1 values (0x00410000);
--#
-- source: t/partition_column.test:112
select hex(a) from t1 where a like 'A_';
--#
-- source: t/partition_column.test:114
explain select hex(a) from t1 where a like 'A_';
--#
-- source: t/partition_column.test:119
insert into t1 values ('A_');
--#
-- source: t/partition_column.test:136
select * from t1 where a > 'B' collate latin1_bin;
--#
-- source: t/partition_column.test:137
select * from t1 where a <> 'B' collate latin1_bin;
--#
-- source: t/partition_column.test:148
insert into t1 values ('A','A');
--#
-- source: t/partition_column.test:149
select * from t1 where b <> 'a' collate latin1_bin AND
                       a = 'A' collate latin1_bin;
--#
-- source: t/partition_column.test:200
select partition_method, partition_expression, partition_description
  from information_schema.partitions where table_name = "t1";
--#
-- source: t/partition_column.test:211
create table t1 (a int, b int)
partition by list columns(a,b)
( partition p0 values in ((maxvalue, 0)));
--#
-- source: t/partition_column.test:219
alter table t1 add partition
(partition p1 values in (maxvalue, maxvalue));
--#
-- source: t/partition_column.test:226
create table t1 (a int, b int)
partition by key (a,a);
--#
-- source: t/partition_column.test:240
insert into t1 values (NULL),(0),(1),(2),(2),(4),(4),(4),(8),(8);
--#
-- source: t/partition_column.test:241
select * from t1 where NULL <= a;
--#
-- source: t/partition_column.test:244
explain select * from t1 where a is null;
--#
-- source: t/partition_column.test:245
select * from t1 where a <= 1;
--#
-- source: t/partition_column.test:253
select * from t1 where a <= NULL;
--#
-- source: t/partition_column.test:272
insert into t1 values (3, NULL);
--#
-- source: t/partition_column.test:273
insert into t1 values (NULL, 1);
--#
-- source: t/partition_column.test:275
insert into t1 values (1, NULL);
--#
-- source: t/partition_column.test:276
insert into t1 values (2, NULL);
--#
-- source: t/partition_column.test:278
insert into t1 values (2,2);
--#
-- source: t/partition_column.test:279
select * from t1 where a = 1;
--#
-- source: t/partition_column.test:280
select * from t1 where a = 2;
--#
-- source: t/partition_column.test:281
select * from t1 where a > 8;
--#
-- source: t/partition_column.test:282
select * from t1 where a not between 8 and 8;
--#
-- source: t/partition_column.test:346
insert into t1 values (1,'a','b',1),(2,'a','b',2),(3,'a','b',3);
--#
-- source: t/partition_column.test:347
insert into t1 values (1,'b','c',1),(2,'b','c',2),(3,'b','c',3);
--#
-- source: t/partition_column.test:348
insert into t1 values (1,'c','d',1),(2,'c','d',2),(3,'c','d',3);
--#
-- source: t/partition_column.test:349
insert into t1 values (1,'d','e',1),(2,'d','e',2),(3,'d','e',3);
--#
-- source: t/partition_column.test:350
select * from t1 where (a = 1 AND b < 'd' AND (c = 'b' OR (c = 'c' AND d = 1)) OR
                       (a = 1 AND b >= 'a' AND (c = 'c' OR (c = 'd' AND d = 2))));
--#
-- source: t/partition_column.test:362
insert into t1 values (1, 'A', 1);
--#
-- source: t/partition_column.test:364
explain select * from t1 where a = 1 AND b <= 'A' and c = 1;
--#
-- source: t/partition_column.test:365
select * from t1 where a = 1 AND b <= 'A' and c = 1;
--#
-- source: t/partition_column.test:371
insert into t1 (a) values ('a');
--#
-- source: t/partition_column.test:372
select * from t1 where a = 'a';
--#
-- source: t/partition_column.test:409
insert into t1 values (99,998);
--#
-- source: t/partition_column.test:410
select * from t1 where b = 998;
--#
-- source: t/partition_column.test:413
create table t1 as select to_seconds(null) as to_seconds;
--#
-- source: t/partition_column.test:414
select data_type from information_schema.columns
where column_name='to_seconds';
--#
-- source: t/partition_column.test:419
create table t1 (a int, b int)
partition by list columns(a,b)
(partition p0 values in ((maxvalue,maxvalue)));
--#
-- source: t/partition_column.test:431
select partition_method from information_schema.partitions where table_name='t1';
--#
-- source: t/partition_column.test:438
insert into t1 values ('F23456');
--#
-- source: t/partition_column.test:472
insert into t1 values (11,0);
--#
-- source: t/partition_column.test:473
insert into t1 values (0,1),(1,1),(2,1),(3,1),(3,4),(4,9),(9,1);
--#
-- source: t/partition_column.test:482
explain select * from t1 where b < 2;
--#
-- source: t/partition_column.test:483
select * from t1 where b < 2;
--#
-- source: t/partition_column.test:484
explain select * from t1 where b < 4;
--#
-- source: t/partition_column.test:485
select * from t1 where b < 4;
--#
-- source: t/partition_column.test:518
insert into t1 values (1000,1000);
--#
-- source: t/partition_column_prune.test:6
drop table if exists t1,t2,t3,t4,t5,t6,t7,t8,t9;
--#
-- source: t/partition_column_prune.test:12
insert into t1 values ('a', NULL, 'd');
--#
-- source: t/partition_column_prune.test:14
explain select * from t1 where a = 'a' AND c = 'd';
--#
-- source: t/partition_column_prune.test:15
select * from t1 where a = 'a' AND c = 'd';
--#
-- source: t/partition_column_prune.test:28
insert into t1 values (5),(15),(25),(35),(45),(55),(65);
--#
-- source: t/partition_column_prune.test:40
insert into t2 values (5),(15),(25),(35),(45),(55),(65);
--#
-- source: t/partition_column_prune.test:44
explain select * from t1 where a > 35 and a < 45;
--#
-- source: t/partition_column_prune.test:45
explain select * from t2 where a > 35 and a < 45;
--#
-- source: t/partition_column_prune.test:64
insert into t1 values (2,5), (2,15), (2,25),
  (4,5), (4,15), (4,25), (6,5), (6,15), (6,25);
--#
-- source: t/partition_column_prune.test:69
explain select * from t1 where a=2;
--#
-- source: t/partition_column_prune.test:70
explain select * from t1 where a=4;
--#
-- source: t/partition_column_prune.test:73
explain select * from t1 where a=2 and b < 22;
--#
-- source: t/partition_datatype.test:15
create table t1 (a bit not null) partition by key (a);
--#
-- source: t/partition_datatype.test:16
insert into t1 values (b'1');
--#
-- source: t/partition_datatype.test:17
select hex(a) from t1 where a = b'1';
--#
-- source: t/partition_datatype.test:19
create table t1 (a tinyint not null) partition by key (a);
--#
-- source: t/partition_datatype.test:23
create table t1 (a smallint not null) partition by key (a);
--#
-- source: t/partition_datatype.test:27
create table t1 (a mediumint not null) partition by key (a);
--#
-- source: t/partition_datatype.test:31
create table t1 (a int not null) partition by key (a);
--#
-- source: t/partition_datatype.test:35
create table t1 (a bigint not null) partition by key (a);
--#
-- source: t/partition_datatype.test:39
create table t1 (a float not null) partition by key (a);
--#
-- source: t/partition_datatype.test:40
insert into t1 values (0.5);
--#
-- source: t/partition_datatype.test:41
select * from t1 where a = 0.5;
--#
-- source: t/partition_datatype.test:43
create table t1 (a double not null) partition by key (a);
--#
-- source: t/partition_datatype.test:47
create table t1 (a decimal(4,2) not null) partition by key (a);
--#
-- source: t/partition_datatype.test:48
insert into t1 values (2.1);
--#
-- source: t/partition_datatype.test:49
select * from t1 where a = 2.1;
--#
-- source: t/partition_datatype.test:51
create table t1 (a date not null) partition by key (a);
--#
-- source: t/partition_datatype.test:52
insert into t1 values ('2001-01-01');
--#
-- source: t/partition_datatype.test:53
select * from t1 where a = '2001-01-01';
--#
-- source: t/partition_datatype.test:55
create table t1 (a datetime not null) partition by key (a);
--#
-- source: t/partition_datatype.test:56
insert into t1 values ('2001-01-01 01:02:03');
--#
-- source: t/partition_datatype.test:57
select * from t1 where a = '2001-01-01 01:02:03';
--#
-- source: t/partition_datatype.test:59
create table t1 (a timestamp not null) partition by key (a);
--#
-- source: t/partition_datatype.test:63
create table t1 (a time not null) partition by key (a);
--#
-- source: t/partition_datatype.test:64
insert into t1 values ('01:02:03');
--#
-- source: t/partition_datatype.test:65
select * from t1 where a = '01:02:03';
--#
-- source: t/partition_datatype.test:67
create table t1 (a year not null) partition by key (a);
--#
-- source: t/partition_datatype.test:68
insert into t1 values ('2001');
--#
-- source: t/partition_datatype.test:69
select * from t1 where a = '2001';
--#
-- source: t/partition_datatype.test:71
create table t1 (a varchar(10) character set utf8mb3 not null) partition by key (a);
--#
-- source: t/partition_datatype.test:72
insert into t1 values ('abc');
--#
-- source: t/partition_datatype.test:73
select * from t1 where a = 'abc';
--#
-- source: t/partition_datatype.test:75
create table t1 (a varchar(300) character set utf8mb3 not null) partition by key (a);
--#
-- source: t/partition_datatype.test:79
create table t1 (a varchar(10) character set latin1 not null) partition by key (a);
--#
-- source: t/partition_datatype.test:83
create table t1 (a varchar(300) character set latin1 not null) partition by key (a);
--#
-- source: t/partition_datatype.test:87
create table t1 (a char(10) character set utf8mb3 not null) partition by key (a);
--#
-- source: t/partition_datatype.test:91
create table t1 (a char(10) character set latin1 not null) partition by key (a);
--#
-- source: t/partition_datatype.test:95
create table t1 (a enum('y','n') not null) partition by key (a);
--#
-- source: t/partition_datatype.test:97
select * from t1 where a = 'y';
--#
-- source: t/partition_datatype.test:99
create table t1 (a set('y','n') not null) partition by key (a);
--#
-- source: t/partition_datatype.test:104
create table t1 (a bit) partition by key (a);
--#
-- source: t/partition_datatype.test:108
select hex(a) from t1 where a is NULL;
--#
-- source: t/partition_datatype.test:111
create table t1 (a tinyint) partition by key (a);
--#
-- source: t/partition_datatype.test:115
create table t1 (a smallint) partition by key (a);
--#
-- source: t/partition_datatype.test:119
create table t1 (a mediumint) partition by key (a);
--#
-- source: t/partition_datatype.test:123
create table t1 (a int) partition by key (a);
--#
-- source: t/partition_datatype.test:127
create table t1 (a bigint) partition by key (a);
--#
-- source: t/partition_datatype.test:131
create table t1 (a float) partition by key (a);
--#
-- source: t/partition_datatype.test:135
create table t1 (a double) partition by key (a);
--#
-- source: t/partition_datatype.test:139
create table t1 (a decimal(4,2)) partition by key (a);
--#
-- source: t/partition_datatype.test:143
create table t1 (a date) partition by key (a);
--#
-- source: t/partition_datatype.test:147
create table t1 (a datetime) partition by key (a);
--#
-- source: t/partition_datatype.test:151
create table t1 (a timestamp null) partition by key (a);
--#
-- source: t/partition_datatype.test:155
create table t1 (a time) partition by key (a);
--#
-- source: t/partition_datatype.test:159
create table t1 (a year) partition by key (a);
--#
-- source: t/partition_datatype.test:163
create table t1 (a varchar(10) character set utf8mb3) partition by key (a);
--#
-- source: t/partition_datatype.test:167
create table t1 (a varchar(300) character set utf8mb3) partition by key (a);
--#
-- source: t/partition_datatype.test:171
create table t1 (a varchar(10) character set latin1) partition by key (a);
--#
-- source: t/partition_datatype.test:175
create table t1 (a varchar(300) character set latin1) partition by key (a);
--#
-- source: t/partition_datatype.test:179
create table t1 (a char(10) character set utf8mb3) partition by key (a);
--#
-- source: t/partition_datatype.test:183
create table t1 (a char(10) character set latin1) partition by key (a);
--#
-- source: t/partition_datatype.test:187
create table t1 (a enum('y','n')) partition by key (a);
--#
-- source: t/partition_datatype.test:191
create table t1 (a set('y','n')) partition by key (a);
--#
-- source: t/partition_datatype.test:195
create table t1 (a varchar(3068)) charset latin1 partition by key (a);
--#
-- source: t/partition_datatype.test:196
insert into t1 values ('bbbb');
--#
-- source: t/partition_datatype.test:198
select * from t1 where a = 'aaaa';
--#
-- source: t/partition_datatype.test:199
select * from t1 where a like 'aaa%';
--#
-- source: t/partition_datatype.test:200
select * from t1 where a = 'bbbb';
--#
-- source: t/partition_datatype.test:202
create table t1 (a varchar(3069)) charset latin1 partition by key (a);
--#
-- source: t/partition_datatype.test:209
create table t1 (a varchar(3070) not null) charset latin1 partition by key (a);
--#
-- source: t/partition_datatype.test:217
create table t1 (a varchar(3070)) partition by key (a);
--#
-- source: t/partition_datatype.test:219
create table t1 (a varchar(65533)) charset latin1 partition by key (a);
--#
-- source: t/partition_datatype.test:221
create table t1 (a varchar(65534) not null) charset latin1 partition by key (a);
--#
-- source: t/partition_datatype.test:223
create table t1 (a varchar(65535)) charset latin1 partition by key (a);
--#
-- source: t/partition_datatype.test:232
insert into t1 values (1),(4),(7),(10),(13),(16),(19),(22),(25),(28),(31),(34);
--#
-- source: t/partition_datatype.test:233
select hex(a) from t1 where a = 7;
--#
-- source: t/partition_datatype.test:241
CREATE TABLE t1
(a TIMESTAMP NULL,
 tz varchar(16));
--#
-- source: t/partition_datatype.test:258
INSERT INTO t1 VALUES (NULL, 'UTC');
--#
-- source: t/partition_datatype.test:259
INSERT INTO t1 VALUES ('0000-00-00 00:00:00', 'UTC');
--#
-- source: t/partition_datatype.test:261
INSERT INTO t1 VALUES ('1901-01-01 00:00:00', 'UTCI');
--#
-- source: t/partition_datatype.test:262
INSERT INTO t1 VALUES ('1969-12-31 23:59:59', 'UTCI');
--#
-- source: t/partition_datatype.test:263
INSERT INTO t1 VALUES ('2038-01-19 03:14:08', 'UTCI');
--#
-- source: t/partition_datatype.test:264
INSERT INTO t1 VALUES ('1970-01-01 00:00:00', 'UTCI');
--#
-- source: t/partition_datatype.test:266
INSERT INTO t1 VALUES ('1970-01-01 00:00:01', 'UTC');
--#
-- source: t/partition_datatype.test:267
INSERT INTO t1 VALUES ('1974-02-05 21:28:16', 'UTC');
--#
-- source: t/partition_datatype.test:269
INSERT INTO t1 VALUES ('2038-01-19 03:14:06', 'UTC');
--#
-- source: t/partition_datatype.test:270
INSERT INTO t1 VALUES ('2038-01-19 03:14:07', 'UTC');
--#
-- source: t/partition_datatype.test:272
INSERT INTO t1 VALUES ('2011-03-26 22:59:59', 'UTC');
--#
-- source: t/partition_datatype.test:273
INSERT INTO t1 VALUES ('2011-03-26 23:00:00', 'UTC');
--#
-- source: t/partition_datatype.test:274
INSERT INTO t1 VALUES ('2011-03-26 23:00:01', 'UTC');
--#
-- source: t/partition_datatype.test:275
INSERT INTO t1 VALUES ('2011-10-29 21:59:59', 'UTC');
--#
-- source: t/partition_datatype.test:276
INSERT INTO t1 VALUES ('2011-10-29 22:00:00', 'UTC');
--#
-- source: t/partition_datatype.test:277
INSERT INTO t1 VALUES ('2011-10-29 22:00:01', 'UTC');
--#
-- source: t/partition_datatype.test:278
INSERT INTO t1 VALUES ('2011-10-29 22:59:59', 'UTC');
--#
-- source: t/partition_datatype.test:279
INSERT INTO t1 VALUES ('2011-10-29 23:00:00', 'UTC');
--#
-- source: t/partition_datatype.test:280
INSERT INTO t1 VALUES ('2011-10-29 23:00:01', 'UTC');
--#
-- source: t/partition_datatype.test:281
INSERT INTO t1 VALUES ('2011-10-29 23:59:59', 'UTC');
--#
-- source: t/partition_datatype.test:282
INSERT INTO t1 VALUES ('2011-10-30 00:00:00', 'UTC');
--#
-- source: t/partition_datatype.test:283
INSERT INTO t1 VALUES ('2011-10-30 00:00:01', 'UTC');
--#
-- source: t/partition_datatype.test:288
INSERT INTO t1 VALUES (NULL, 'Moscow');
--#
-- source: t/partition_datatype.test:289
INSERT INTO t1 VALUES ('0000-00-00 00:00:00', 'Moscow');
--#
-- source: t/partition_datatype.test:291
INSERT INTO t1 VALUES ('0000-00-00 03:00:00', 'MoscowI');
--#
-- source: t/partition_datatype.test:292
INSERT INTO t1 VALUES ('1901-01-01 00:00:00', 'MoscowI');
--#
-- source: t/partition_datatype.test:293
INSERT INTO t1 VALUES ('1969-12-31 23:59:59', 'MoscowI');
--#
-- source: t/partition_datatype.test:294
INSERT INTO t1 VALUES ('1970-01-01 02:29:29', 'MoscowI');
--#
-- source: t/partition_datatype.test:295
INSERT INTO t1 VALUES ('2038-01-19 06:14:08', 'MoscowI');
--#
-- source: t/partition_datatype.test:296
INSERT INTO t1 VALUES ('1970-01-01 03:00:00', 'MoscowI');
--#
-- source: t/partition_datatype.test:298
INSERT INTO t1 VALUES ('2011-03-27 02:00:00', 'MoscowI');
--#
-- source: t/partition_datatype.test:299
INSERT INTO t1 VALUES ('2011-03-27 02:00:01', 'MoscowI');
--#
-- source: t/partition_datatype.test:300
INSERT INTO t1 VALUES ('2011-03-27 02:59:59', 'MoscowI');
--#
-- source: t/partition_datatype.test:302
INSERT INTO t1 VALUES ('1970-01-01 03:00:01', 'Moscow');
--#
-- source: t/partition_datatype.test:303
INSERT INTO t1 VALUES ('1974-02-05 21:28:16', 'Moscow');
--#
-- source: t/partition_datatype.test:305
INSERT INTO t1 VALUES ('2038-01-19 06:14:06', 'Moscow');
--#
-- source: t/partition_datatype.test:306
INSERT INTO t1 VALUES ('2038-01-19 06:14:07', 'Moscow');
--#
-- source: t/partition_datatype.test:308
INSERT INTO t1 VALUES ('2011-03-27 01:59:59', 'Moscow');
--#
-- source: t/partition_datatype.test:309
INSERT INTO t1 VALUES ('2011-03-27 03:00:00', 'Moscow');
--#
-- source: t/partition_datatype.test:310
INSERT INTO t1 VALUES ('2011-03-27 03:00:01', 'Moscow');
--#
-- source: t/partition_datatype.test:311
INSERT INTO t1 VALUES ('2011-10-30 01:59:59', 'Moscow');
--#
-- source: t/partition_datatype.test:313
INSERT INTO t1 VALUES ('2011-10-30 02:00:00', 'MoscowD');
--#
-- source: t/partition_datatype.test:314
INSERT INTO t1 VALUES ('2011-10-30 02:00:01', 'MoscowD');
--#
-- source: t/partition_datatype.test:315
INSERT INTO t1 VALUES ('2011-10-30 02:59:59', 'MoscowD');
--#
-- source: t/partition_datatype.test:316
INSERT INTO t1 VALUES ('2011-10-30 03:00:00', 'Moscow');
--#
-- source: t/partition_datatype.test:317
INSERT INTO t1 VALUES ('2011-10-30 03:00:01', 'Moscow');
--#
-- source: t/partition_datatype.test:332
SELECT PARTITION_NAME, TABLE_ROWS FROM INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_NAME = 't2' ORDER BY PARTITION_NAME;
--#
-- source: t/partition_datatype.test:335
SELECT * FROM t1 ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:336
SELECT * FROM t2 ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:338
SELECT * FROM t2
WHERE a BETWEEN '2011-03-01 00:00:00' and '2011-03-26 23:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:340
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-03-01 00:00:00' and '2011-03-26 23:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:344
SELECT * FROM t2
WHERE a BETWEEN '2011-03-01 00:00:00' and '2011-03-26 22:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:346
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-03-01 00:00:00' and '2011-03-26 22:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:351
SELECT * FROM t2
WHERE a BETWEEN '2011-03-26 22:59:59' and '2011-03-28 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:353
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-03-26 22:59:59' and '2011-03-28 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:357
SELECT * FROM t2
WHERE a BETWEEN '2011-03-26 23:00:00' and '2011-03-28 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:359
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-03-26 23:00:00' and '2011-03-28 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:365
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 23:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:367
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 23:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:371
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 22:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:373
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 22:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:378
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 22:59:59' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:380
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 22:59:59' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:384
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 23:00:00' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:386
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 23:00:00' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:392
DELETE FROM t2 WHERE a = 0;
--#
-- source: t/partition_datatype.test:395
INSERT INTO t2 VALUES ('1970-01-01 00:00:00', 'UTC');
--#
-- source: t/partition_datatype.test:398
SELECT COUNT(*) FROM t2 WHERE a = 0;
--#
-- source: t/partition_datatype.test:399
SELECT * FROM t2 ORDER BY a, tz LIMIT 3;
--#
-- source: t/partition_datatype.test:400
SELECT * FROM t2 ORDER BY a DESC, tz LIMIT 3;
--#
-- source: t/partition_datatype.test:403
UPDATE t2 SET a = TIMESTAMPADD(SECOND, 1, a);
--#
-- source: t/partition_datatype.test:404
SELECT MIN(a), MAX(a) FROM t2;
--#
-- source: t/partition_datatype.test:417
UPDATE t2 STRAIGHT_JOIN (SELECT 1) AS dt SET a = TIMESTAMPADD(SECOND, 1, a);
--#
-- source: t/partition_datatype.test:432
UPDATE t2 SET a = TIMESTAMPADD(SECOND, -1, a);
--#
-- source: t/partition_datatype.test:454
SELECT * FROM t2
WHERE a BETWEEN '2011-03-01 00:00:00' and '2011-03-27 03:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:456
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-03-01 00:00:00' and '2011-03-27 03:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:460
SELECT * FROM t2
WHERE a BETWEEN '2011-03-01 00:00:00' and '2011-03-27 01:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:462
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-03-01 00:00:00' and '2011-03-27 01:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:467
SELECT * FROM t2
WHERE a BETWEEN '2011-03-26 01:59:59' and '2011-03-28 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:469
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-03-26 01:59:59' and '2011-03-28 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:473
SELECT * FROM t2
WHERE a BETWEEN '2011-03-26 03:00:00' and '2011-03-28 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:475
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-03-26 03:00:00' and '2011-03-28 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:482
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 02:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:484
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 02:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:488
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 02:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:490
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 02:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:495
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 03:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:497
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 03:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:501
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 01:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:503
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 01:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:509
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 02:00:00' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:511
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 02:00:00' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:515
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 02:59:59' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:517
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 02:59:59' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:522
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 03:00:00' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:524
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 03:00:00' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:528
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 01:59:59' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:530
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 01:59:59' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:540
INSERT INTO t2 VALUES ('1970-01-01 00:00:00', 'Moscow');
--#
-- source: t/partition_debug.test:9
CREATE TABLE t1 (a INT, b VARCHAR(64), KEY(b,a))
PARTITION BY HASH (a) PARTITIONS 3;
--#
-- source: t/partition_debug.test:11
INSERT INTO t1 VALUES (1, "1"), (2, "2"), (3, "3"), (4, "Four"), (5, "Five"),
(6, "Six"), (7, "Seven"), (8, "Eight"), (9, "Nine");
--#
-- source: t/partition_debug.test:15
SELECT * FROM t1 WHERE b = "Seven";
--#
-- source: t/partition_debug.test:33
CREATE TABLE t1_normal_table ( f1 INT PRIMARY KEY,
			     f2 iNT , f3 INT,
			     KEY `IDX_F3` (f3),
			     KEY `IDX_F2` (f2)
			   ) ENGINE=INNODB;
--#
-- source: t/partition_debug.test:39
INSERT INTO t1_part_table VALUES (5,10,20),(6,30,40),(15,50,60),(17,70,80);
--#
-- source: t/partition_debug.test:40
INSERT INTO t1_normal_table VALUES (19,90,100),(18,110,120);
--#
-- source: t/partition_debug.test:44
SELECT t.NAME AS TABLE_NAME , i.NAME AS INDEX_NAME , i.ORDINAL_POSITION
 FROM mysql.indexes i JOIN mysql.tables t ON i.TABLE_ID = t.ID
 WHERE t.NAME='t1_normal_table' ORDER BY i.ORDINAL_POSITION;
--#
-- source: t/partition_debug.test:50
SELECT t.NAME AS TABLE_NAME, p.NAME AS PARTITION_NAME , i.NAME AS INDEX_NAME, i.ORDINAL_POSITION
  FROM  mysql.tables t JOIN mysql.table_partitions p ON t.ID = p.TABLE_ID
        JOIN mysql.index_partitions ip ON p.ID = ip.PARTITION_ID
        JOIN mysql.indexes i ON i.ID = ip.INDEX_ID
  WHERE t.NAME= 't1_part_table' ORDER BY i.ORDINAL_POSITION,p.NAME;
--#
-- source: t/partition_debug.test:78
SELECT * FROM t1_part_table;
--#
-- source: t/partition_debug.test:79
SELECT * FROM t1_normal_table;
--#
-- source: t/partition_debug.test:80
DROP TABLE t1_part_table;
--#
-- source: t/partition_debug.test:81
DROP TABLE t1_normal_table;
--#
-- source: t/partition_debug.test:92
SELECT COUNT(*)FROM t1;
--#
-- source: t/partition_debug.test:120
CREATE TABLE t2 (
    LogTime TIMESTAMP NOT NULL DEFAULT '2000-01-01 00:00:00',
    UserAgent VARCHAR(256) COLLATE utf8mb4_bin DEFAULT NULL,
    KEY IX_LogTime (LogTime)
) ENGINE=INNODB;
--#
-- source: t/partition_debug.test:127
INSERT INTO t2 VALUES('2014-08-02 00:00:00','useragent');
--#
-- source: t/partition_debug_sync.test:115
SELECT AUTO_INCREMENT FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 't1';
--#
-- source: t/partition_debug_sync.test:154
INSERT INTO t2 VALUES (3), (NULL), (4);
--#
-- source: t/partition_error.test:22
CREATE OR REPLACE VIEW v1 AS SELECT * FROM t1;
--#
-- source: t/partition_error.test:33
CREATE TABLE t1 (a INT, b INT, PRIMARY KEY (a,b))
PARTITION BY KEY(a, b, a);
--#
-- source: t/partition_error.test:35
CREATE TABLE t1 (a INT, b INT, PRIMARY KEY (a,b))
PARTITION BY KEY(A, b);
--#
-- source: t/partition_error.test:39
CREATE TABLE t1 (a INT, b INT, PRIMARY KEY (a,b))
PARTITION BY KEY(a, b, A);
--#
-- source: t/partition_error.test:66
INSERT IGNORE INTO t1 VALUES ('test'),('a'),('5');
--#
-- source: t/partition_error.test:82
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (TO_DAYS(a));
--#
-- source: t/partition_error.test:84
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (TO_DAYS(a));
--#
-- source: t/partition_error.test:87
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (TO_DAYS(a));
--#
-- source: t/partition_error.test:91
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (TO_DAYS(a));
--#
-- source: t/partition_error.test:94
CREATE TABLE t1 (a INT)
PARTITION BY HASH (TO_DAYS(a));
--#
-- source: t/partition_error.test:98
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (DAYOFMONTH(a));
--#
-- source: t/partition_error.test:100
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (DAYOFMONTH(a));
--#
-- source: t/partition_error.test:103
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (DAYOFMONTH(a));
--#
-- source: t/partition_error.test:107
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (DAYOFMONTH(a));
--#
-- source: t/partition_error.test:110
CREATE TABLE t1 (a INT)
PARTITION BY HASH (DAYOFMONTH(a));
--#
-- source: t/partition_error.test:114
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (MONTH(a));
--#
-- source: t/partition_error.test:116
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (MONTH(a));
--#
-- source: t/partition_error.test:119
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (MONTH(a));
--#
-- source: t/partition_error.test:123
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (MONTH(a));
--#
-- source: t/partition_error.test:126
CREATE TABLE t1 (a INT)
PARTITION BY HASH (MONTH(a));
--#
-- source: t/partition_error.test:130
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (DAYOFYEAR(a));
--#
-- source: t/partition_error.test:132
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (DAYOFYEAR(a));
--#
-- source: t/partition_error.test:135
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (DAYOFYEAR(a));
--#
-- source: t/partition_error.test:139
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (DAYOFYEAR(a));
--#
-- source: t/partition_error.test:142
CREATE TABLE t1 (a INT)
PARTITION BY HASH (DAYOFYEAR(a));
--#
-- source: t/partition_error.test:145
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (HOUR(a));
--#
-- source: t/partition_error.test:149
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (HOUR(a));
--#
-- source: t/partition_error.test:151
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (HOUR(a));
--#
-- source: t/partition_error.test:155
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (HOUR(a));
--#
-- source: t/partition_error.test:158
CREATE TABLE t1 (a INT)
PARTITION BY HASH (HOUR(a));
--#
-- source: t/partition_error.test:161
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (MINUTE(a));
--#
-- source: t/partition_error.test:165
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (MINUTE(a));
--#
-- source: t/partition_error.test:167
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (MINUTE(a));
--#
-- source: t/partition_error.test:171
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (MINUTE(a));
--#
-- source: t/partition_error.test:174
CREATE TABLE t1 (a INT)
PARTITION BY HASH (MINUTE(a));
--#
-- source: t/partition_error.test:178
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (QUARTER(a));
--#
-- source: t/partition_error.test:180
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (QUARTER(a));
--#
-- source: t/partition_error.test:183
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (QUARTER(a));
--#
-- source: t/partition_error.test:187
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (QUARTER(a));
--#
-- source: t/partition_error.test:190
CREATE TABLE t1 (a INT)
PARTITION BY HASH (QUARTER(a));
--#
-- source: t/partition_error.test:193
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (SECOND(a));
--#
-- source: t/partition_error.test:197
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (SECOND(a));
--#
-- source: t/partition_error.test:199
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (SECOND(a));
--#
-- source: t/partition_error.test:203
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (SECOND(a));
--#
-- source: t/partition_error.test:206
CREATE TABLE t1 (a INT)
PARTITION BY HASH (SECOND(a));
--#
-- source: t/partition_error.test:210
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (YEARWEEK(a));
--#
-- source: t/partition_error.test:212
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (YEARWEEK(a));
--#
-- source: t/partition_error.test:215
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (YEARWEEK(a));
--#
-- source: t/partition_error.test:219
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (YEARWEEK(a));
--#
-- source: t/partition_error.test:222
CREATE TABLE t1 (a INT)
PARTITION BY HASH (YEARWEEK(a));
--#
-- source: t/partition_error.test:226
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (WEEKDAY(a));
--#
-- source: t/partition_error.test:228
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (WEEKDAY(a));
--#
-- source: t/partition_error.test:231
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (WEEKDAY(a));
--#
-- source: t/partition_error.test:235
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (WEEKDAY(a));
--#
-- source: t/partition_error.test:238
CREATE TABLE t1 (a INT)
PARTITION BY HASH (WEEKDAY(a));
--#
-- source: t/partition_error.test:243
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (TO_SECONDS(a));
--#
-- source: t/partition_error.test:245
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (TO_SECONDS(a));
--#
-- source: t/partition_error.test:248
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (TO_SECONDS(a));
--#
-- source: t/partition_error.test:252
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (TO_SECONDS(a));
--#
-- source: t/partition_error.test:255
CREATE TABLE t1 (a INT)
PARTITION BY HASH (TO_SECONDS(a));
--#
-- source: t/partition_error.test:258
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (TIME_TO_SEC(a));
--#
-- source: t/partition_error.test:262
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (TIME_TO_SEC(a));
--#
-- source: t/partition_error.test:264
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (TIME_TO_SEC(a));
--#
-- source: t/partition_error.test:268
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (TIME_TO_SEC(a));
--#
-- source: t/partition_error.test:271
CREATE TABLE t1 (a INT)
PARTITION BY HASH (TIME_TO_SEC(a));
--#
-- source: t/partition_error.test:275
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (FROM_DAYS(a));
--#
-- source: t/partition_error.test:278
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (FROM_DAYS(a));
--#
-- source: t/partition_error.test:281
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (FROM_DAYS(a));
--#
-- source: t/partition_error.test:284
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (TO_DAYS(FROM_DAYS(a)));
--#
-- source: t/partition_error.test:287
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (FROM_DAYS(a));
--#
-- source: t/partition_error.test:290
CREATE TABLE t1 (a INT)
PARTITION BY HASH (TO_DAYS(FROM_DAYS(a)));
--#
-- source: t/partition_error.test:293
CREATE TABLE t1 (a INT)
PARTITION BY HASH (FROM_DAYS(a));
--#
-- source: t/partition_error.test:296
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (MICROSECOND(a));
--#
-- source: t/partition_error.test:300
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (MICROSECOND(a));
--#
-- source: t/partition_error.test:302
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (MICROSECOND(a));
--#
-- source: t/partition_error.test:306
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (MICROSECOND(a));
--#
-- source: t/partition_error.test:309
CREATE TABLE t1 (a INT)
PARTITION BY HASH (MICROSECOND(a));
--#
-- source: t/partition_error.test:323
CREATE TABLE t1
(`date` date,
 `extracted_week` int,
 `yearweek` int,
 `week` int,
 `default_week_format` int);
--#
-- source: t/partition_error.test:331
INSERT INTO t1 VALUES ('2000-01-01', EXTRACT(WEEK FROM '2000-01-01'), YEARWEEK('2000-01-01'), WEEK('2000-01-01'), @@default_week_format);
--#
-- source: t/partition_error.test:351
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(YEAR FROM a));
--#
-- source: t/partition_error.test:353
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(YEAR FROM a));
