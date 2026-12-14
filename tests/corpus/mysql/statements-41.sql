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
-- source: suite/innodb/t/lob_mvcc.test:22
drop table ibstd_12_j;
--#
-- source: suite/innodb/t/lob_mvcc_undo.test:5
CREATE TABLE t1
( pkey int not null auto_increment,
  j json,
  primary key (pkey)) engine=innodb row_format=dynamic;
--#
-- source: suite/innodb/t/lob_mvcc_undo.test:11
INSERT INTO t1(j) values
 (JSON_ARRAY(REPEAT("MySQL", 40), REPEAT("BlobPartialUpdate", 512)));
--#
-- source: suite/innodb/t/lob_mvcc_undo.test:16
set transaction_isolation = 'REPEATABLE-READ';
--#
-- source: suite/innodb/t/lob_mvcc_undo.test:20
select json_extract(j, '$[0]') into @var_0 from t1 where pkey = 1;
--#
-- source: suite/innodb/t/lob_mvcc_undo.test:28
update t1 set j = json_set(j, '$[0]', REPEAT("InnoDB", 10)) where pkey = 1;
--#
-- source: suite/innodb/t/lob_mvcc_undo.test:38
select @var_1 := json_extract(j, '$[0]') from t1 where pkey = 1;
--#
-- source: suite/innodb/t/lob_mvcc_undo.test:45
update t1 set j = json_set(j, '$[0]', REPEAT("PolarDB", 20)) where pkey = 1;
--#
-- source: suite/innodb/t/lob_mvcc_undo.test:53
update t1 set j = json_set(j, '$[0]', REPEAT("abcde", 14)) where pkey = 1;
--#
-- source: suite/innodb/t/lob_mvcc_undo.test:62
update t1 set j = json_set(j, '$[0]', REPEAT("fungo", 40)) where pkey = 1;
--#
-- source: suite/innodb/t/lob_mvcc_undo.test:71
update t1 set j = json_set(j, '$[0]', REPEAT("abcde", 18)) where pkey = 1;
--#
-- source: suite/innodb/t/lob_mvcc_undo.test:78
select @var_0;
--#
-- source: suite/innodb/t/lob_mvcc_undo.test:86
select @var_1;
--#
-- source: suite/innodb/t/lob_no_space.test:10
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* The table 't1' is full");
--#
-- source: suite/innodb/t/lob_no_space.test:11
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* The table 't2' is full");
--#
-- source: suite/innodb/t/lob_no_space.test:12
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* The table 't3' is full");
--#
-- source: suite/innodb/t/lob_no_space.test:15
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 LONGBLOB);
--#
-- source: suite/innodb/t/lob_no_space.test:16
SET DEBUG = '+d,innodb_alloc_lob_page_failed';
--#
-- source: suite/innodb/t/lob_no_space.test:18
INSERT INTO t1 VALUES (1, REPEAT('x', 81920));
--#
-- source: suite/innodb/t/lob_no_space.test:19
SET DEBUG = '-d,innodb_alloc_lob_page_failed';
--#
-- source: suite/innodb/t/lob_no_space.test:22
CREATE TABLE t2 (f1 INT PRIMARY KEY, f2 LONGBLOB);
--#
-- source: suite/innodb/t/lob_no_space.test:23
SET DEBUG = '+d,innodb_lob_data_page_alloc_failed';
--#
-- source: suite/innodb/t/lob_no_space.test:25
INSERT INTO t2 VALUES (1, REPEAT('x', 81920));
--#
-- source: suite/innodb/t/lob_no_space.test:26
SET DEBUG = '-d,innodb_lob_data_page_alloc_failed';
--#
-- source: suite/innodb/t/lob_no_space.test:29
CREATE TABLE t3 (f1 INT PRIMARY KEY, f2 LONGBLOB);
--#
-- source: suite/innodb/t/lob_no_space.test:30
SET DEBUG = '+d,innodb_lob_alloc_node_page_failed';
--#
-- source: suite/innodb/t/lob_no_space.test:32
INSERT INTO t3 VALUES (1, REPEAT('x', 163840));
--#
-- source: suite/innodb/t/lob_no_space.test:33
SET DEBUG = '-d,innodb_lob_alloc_node_page_failed';
--#
-- source: suite/innodb/t/lob_no_space.test:40
FLUSH TABLES t3 FOR EXPORT;
--#
-- source: suite/innodb/t/lob_partial_update.test:10
CREATE TABLE t(j1 JSON);
--#
-- source: suite/innodb/t/lob_partial_update.test:13
set @json_doc_1 = concat('["Sven", "', @data_1, '"]');
--#
-- source: suite/innodb/t/lob_partial_update.test:15
INSERT INTO t VALUES (@json_doc_1);
--#
-- source: suite/innodb/t/lob_partial_update.test:19
select json_extract(j1, '$[0]') from t;
--#
-- source: suite/innodb/t/lob_partial_update.test:23
savepoint a;
--#
-- source: suite/innodb/t/lob_partial_update.test:24
UPDATE t SET j1 = JSON_SET(j1, '$[0]', 'Anna');
--#
-- source: suite/innodb/t/lob_partial_update.test:28
rollback to a;
--#
-- source: suite/innodb/t/lob_partial_update.test:43
set debug = '+d,zlob_print_partial_update_hit';
--#
-- source: suite/innodb/t/lob_partial_update.test:45
CREATE TABLE t2(j1 JSON) row_format=compressed;
--#
-- source: suite/innodb/t/lob_partial_update.test:47
INSERT INTO t2 VALUES (@json_doc_1);
--#
-- source: suite/innodb/t/lob_partial_update.test:51
select json_extract(j1, '$[0]') from t2;
--#
-- source: suite/innodb/t/lob_partial_update.test:52
UPDATE t2 SET j1 = JSON_SET(j1, '$[0]', 'Knut');
--#
-- source: suite/innodb/t/lob_partial_update.test:56
UPDATE t2 SET j1 = JSON_SET(j1, '$[0]', 'Anna');
--#
-- source: suite/innodb/t/lob_partial_update.test:73
set debug = '-d,zlob_print_partial_update_hit';
--#
-- source: suite/innodb/t/lob_print.test:6
set debug='+d,innodb_lob_print';
--#
-- source: suite/innodb/t/lob_print.test:13
set debug='-d,innodb_lob_print';
--#
-- source: suite/innodb/t/lob_purge.test:15
SET DEBUG_SYNC = 'innodb_inplace_alter_table_enter SIGNAL start_dml WAIT_FOR alter_continue';
--#
-- source: suite/innodb/t/lob_purge.test:37
SET DEBUG_SYNC = 'now SIGNAL alter_continue';
--#
-- source: suite/innodb/t/lob_purge.test:51
SET DEBUG_SYNC = reset;
--#
-- source: suite/innodb/t/lob_purge.test:59
CREATE TABLE t1 (f1 INT AUTO_INCREMENT PRIMARY KEY, f2 LONGBLOB)
ENGINE=InnoDB;
--#
-- source: suite/innodb/t/lob_purge.test:62
SET @fs = (SELECT FILE_SIZE FROM INFORMATION_SCHEMA.INNODB_TABLESPACES
WHERE NAME='test/t1');
--#
-- source: suite/innodb/t/lob_purge.test:66
SET @fs_limit = 5 * 1024 * 1024;
--#
-- source: suite/innodb/t/lob_purge.test:78
INSERT INTO t1 (f2) VALUES (repeat('x', 65764));
--#
-- source: suite/innodb/t/lob_purge.test:97
SELECT @fs;
--#
-- source: suite/innodb/t/lob_purge.test:115
SET @fs_limit = 10 * 1024 * 1024;
--#
-- source: suite/innodb/t/lob_purge.test:127
UPDATE t1 set f2 = repeat('y', 66764) where f1=1;
--#
-- source: suite/innodb/t/lob_purge.test:128
UPDATE t1 set f2 = repeat('x', 65764) where f1=1;
--#
-- source: suite/innodb/t/lob_recovery.test:26
CREATE TABLE `ibstd_02` (
  `a` int NOT NULL,
  `d` int NOT NULL,
  `b` varchar(198) NOT NULL,
  `c` char(94) DEFAULT NULL,
  `nc02614` blob,
  `nc07663` decimal(10,0) NOT NULL,
  `nc02836` int DEFAULT NULL,
  `nc06406` bigint NOT NULL,
  `nc08713` mediumtext,
  `nc00159` char(9) DEFAULT NULL,
  `nc03394` varchar(198) NOT NULL,
  `nc09912` int DEFAULT NULL,
  `nc04074` mediumtext NOT NULL,
  `gc06942` geometry DEFAULT NULL,
  `nc01416` decimal(10,0) DEFAULT '-62775914',
  `nc02900` mediumtext,
  `nc01060` int NOT NULL,
  `nc09703` double DEFAULT NULL,
  `nc02361` char(19) DEFAULT NULL,
  `nc09146` tinytext NOT NULL,
  `nc01349` tinytext,
  `nc05115` varchar(83) DEFAULT NULL,
  `nc01550` blob,
  `nc01963` tinyint DEFAULT NULL,
  `nc03089` tinyint DEFAULT NULL,
  `nc03917` bigint NOT NULL,
  `nc00433` tinytext,
  `nc00080` tinytext,
  `nc03787` decimal(10,0) NOT NULL DEFAULT '-116224180',
  `nc04351` int NOT NULL,
  `nc05428` longblob,
  `nc02756` bigint DEFAULT '-7995081',
  `nc01152` double NOT NULL,
  `nc07297` decimal(10,0) NOT NULL,
  `nc07970` tinytext NOT NULL,
  `nc07670` varchar(239) DEFAULT '5dgword0.7621719722386470.227883050724099',
  `nc06861` tinyint NOT NULL,
  `nc08265` char(23) NOT NULL,
  `nc09700` longblob NOT NULL,
  `nc06366` decimal(10,0) DEFAULT '1744702',
  `nc03517` bigint NOT NULL DEFAULT '-109091878',
  `nc06783` double NOT NULL,
  `nc09164` char(21) DEFAULT NULL,
  `nc00539` blob,
  `nc05630` varchar(111) NOT NULL,
  `nc01824` varchar(411) NOT NULL DEFAULT '0.2748128049709210.5692422509033510.0247909802167818',
  `nc07849` longblob NOT NULL,
  `nc02543` tinyint DEFAULT NULL,
  `nc06790` double DEFAULT NULL,
  `nc08367` varchar(40) DEFAULT '0.678796587967447',
  `nc04269` mediumtext,
  `nc01684` char(21) NOT NULL,
  `nc09725` decimal(10,0) DEFAULT NULL,
  `nc06545` bigint DEFAULT NULL,
  `nc08187` varchar(232) DEFAULT NULL,
  `gc05904` multipoint DEFAULT NULL,
  `nc03479` longblob,
  `nc06046` tinyint DEFAULT NULL,
  `nc01036` decimal(10,0) NOT NULL DEFAULT '-7530867',
  `nc00735` tinyint DEFAULT NULL,
  `nc09430` varchar(117) DEFAULT NULL,
  `nc02844` blob NOT NULL,
  `nc00023` tinytext,
  `nc03094` tinyint DEFAULT NULL,
  `nc03312` tinytext NOT NULL,
  `nc03475` tinytext,
  `nc02475` mediumtext NOT NULL,
  `nc01252` decimal(10,0) NOT NULL DEFAULT '8615274',
  `nc01020` longblob NOT NULL,
  `nc04131` mediumtext NOT NULL,
  `nc05027` mediumtext,
  `nc02184` double NOT NULL,
  `nc07416` double DEFAULT NULL,
  `nc04127` varchar(135) DEFAULT NULL,
  `nc06159` longblob,
  `nc01122` int DEFAULT NULL,
  `nc01409` blob,
  `nc01326` decimal(10,0) NOT NULL,
  `nc03458` decimal(10,0) DEFAULT NULL,
  `nc03327` bigint NOT NULL,
  `nc00834` tinytext,
  `nc07637` bigint DEFAULT '-125873342',
  `nc07289` mediumtext NOT NULL,
  `nc00110` int NOT NULL,
  `nc09363` varchar(389) DEFAULT NULL,
  `nc02046` tinytext,
  `nc04790` bigint NOT NULL DEFAULT '81062191',
  `nc03499` tinyint NOT NULL DEFAULT '-100',
  `nc05566` decimal(10,0) DEFAULT NULL,
  `nc01148` tinyint NOT NULL,
  `nc03784` mediumtext,
  `nc06338` bigint NOT NULL DEFAULT '-92351690',
  `nc01068` tinytext,
  `nc08596` mediumtext NOT NULL,
  `nc02796` tinyint NOT NULL,
  `nc04875` decimal(10,0) DEFAULT NULL,
  `nc02799` int NOT NULL,
  `nc00074` int NOT NULL,
  `nc03703` decimal(10,0) NOT NULL,
  `nc06965` tinyint NOT NULL DEFAULT '0',
  `nc08710` mediumtext NOT NULL,
  `nc01675` varchar(200) DEFAULT NULL,
  `nc09917` decimal(10,0) NOT NULL,
  `nc08148` longblob,
  `nc01298` longblob,
  `nc01613` decimal(10,0) DEFAULT NULL,
  `nc01656` int DEFAULT NULL,
  `nc08402` char(19) DEFAULT NULL,
  `nc04340` tinytext,
  `nc05768` mediumtext,
  `nc03616` int DEFAULT NULL,
  `gc00680` point DEFAULT NULL,
  `nc06802` tinytext,
  `nc01681` tinytext NOT NULL,
  `nc00004` double NOT NULL DEFAULT '-110206412.196301',
  `nc07322` double NOT NULL,
  `nc05772` bigint DEFAULT NULL,
  `nc02010` varchar(338) DEFAULT NULL,
  KEY `d` (`d` DESC),
  KEY `a` (`a`),
  KEY `b` (`b`(10),`a`,`d` DESC),
  KEY `c` (`c`(56),`b`(56) DESC),
  KEY `b_2` (`b`(5),`c`(10),`a` DESC)
) /*!50100 TABLESPACE `innodb_file_per_table` */
  ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_0900_ai_ci STATS_PERSISTENT=1 ENCRYPTION='N';
--#
-- source: suite/innodb/t/lob_rollback_crash.test:7
CREATE TABLE t(j1 JSON) engine=innodb;
--#
-- source: suite/innodb/t/lob_rollback_crash.test:9
show create table t;
--#
-- source: suite/innodb/t/lob_rollback_crash.test:18
SET SESSION DEBUG='+d,crash_end_of_lob_rollback_0';
--#
-- source: suite/innodb/t/lob_rollback_crash_2.test:11
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 LONGBLOB, KEY(f2(50)))
ENGINE=InnoDB;
--#
-- source: suite/innodb/t/lob_rollback_crash_2.test:20
INSERT INTO t1 VALUES (1, REPEAT('abcdefghijklmnopqrstuvwxyz1234', 6006));
--#
-- source: suite/innodb/t/lob_rollback_crash_2.test:21
SET DEBUG = '+d,crash_almost_end_of_lob_rollback_0';
--#
-- source: suite/innodb/t/lob_rollback_crash_2.test:40
create table t1(i int primary key,
a geometry not null SRID 0, spatial index(a)) row_format=dynamic engine=innodb;
--#
-- source: suite/innodb/t/lob_rollback_crash_2.test:45
insert into t1 values(1, st_geomfromtext(concat('multilinestring(',repeat('(-4286 -5983,52762 -5983,52762 79876,-4286 79876,-4286 -5983),', 100),'(-4286  -5983,52762 -5983,52762 79876,-4286 79876,-4286 -5983))')));
--#
-- source: suite/innodb/t/lob_rollback_crash_3.test:18
SET DEBUG = '+d,crash_middle_of_lob_rollback_6';
--#
-- source: suite/innodb/t/lob_rollback_crash_4.test:10
CREATE TABLE t1 (j1 JSON) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/lob_rollback_crash_4.test:14
SET @long_str = REPEAT('abcdefghijklmnopqrstuvwxyz1234', 6006);
--#
-- source: suite/innodb/t/lob_rollback_crash_4.test:17
SET @medium_str_1 = REPEAT('a', 200);
--#
-- source: suite/innodb/t/lob_rollback_crash_4.test:18
SET @medium_str_2 = REPEAT('b', 200);
--#
-- source: suite/innodb/t/lob_rollback_crash_4.test:19
SET @json_doc = CONCAT('["', @long_str, '","', @medium_str_1 ,'" ]');
--#
-- source: suite/innodb/t/lob_rollback_crash_4.test:21
INSERT INTO t1 (j1) VALUES (@json_doc);
--#
-- source: suite/innodb/t/lob_rollback_crash_4.test:23
SELECT JSON_EXTRACT(j1, '$[1]') FROM t1;
--#
-- source: suite/innodb/t/lob_rollback_crash_4.test:27
UPDATE t1 SET j1 = JSON_REPLACE(j1, '$[1]', @medium_str_2);
--#
-- source: suite/innodb/t/lob_rollback_crash_4.test:44
SELECT JSON_EXTRACT(j1, '$[1]') FROM t1 FOR UPDATE;
--#
-- source: suite/innodb/t/lob_rollback_crash_5.test:10
CREATE TABLE t1 (c1 LONGBLOB) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/lob_rollback_crash_5.test:14
SET @long_str_1 = REPEAT('abcdefghijklmnopqrstuvwxyz1234', 6006);
--#
-- source: suite/innodb/t/lob_rollback_crash_5.test:17
SET @long_str_2 = REPEAT('1234abcdefghijklmnopqrstuvwxyz', 6006);
--#
-- source: suite/innodb/t/lob_rollback_crash_5.test:19
INSERT INTO t1 (c1) VALUES (@long_str_1);
--#
-- source: suite/innodb/t/lob_rollback_crash_5.test:21
SELECT SUBSTRING(c1, 1, 10) FROM t1;
--#
-- source: suite/innodb/t/lob_rollback_crash_5.test:25
UPDATE t1 SET c1 = @long_str_2;
--#
-- source: suite/innodb/t/lob_rollback_crash_5.test:43
SELECT SUBSTRING(c1, 1, 10) FROM t1 FOR UPDATE;
--#
-- source: suite/innodb/t/lob_rollback_deadlock.test:18
CREATE TABLE t1 (
  id INT PRIMARY KEY,
  make_big CHAR(200),
  val LONGBLOB
) TABLESPACE ts1;
--#
-- source: suite/innodb/t/lob_rollback_deadlock.test:23
CREATE TABLE t2 (
  id INT PRIMARY KEY,
  make_big CHAR(200),
  val LONGBLOB
) TABLESPACE ts1;
--#
-- source: suite/innodb/t/lob_rollback_deadlock.test:29
INSERT INTO t1 (id,val) VALUES (1,REPEAT('a',1000000));
--#
-- source: suite/innodb/t/lob_rollback_deadlock.test:30
INSERT INTO t2 (id,val) VALUES (1,REPEAT('a',1000000));
--#
-- source: suite/innodb/t/lob_rollback_deadlock.test:31
INSERT INTO t1 (id,val) VALUES (2,REPEAT('a',1000000));
--#
-- source: suite/innodb/t/lob_rollback_deadlock.test:32
INSERT INTO t2 (id,val) VALUES (2,REPEAT('a',1000000));
--#
-- source: suite/innodb/t/lob_rollback_deadlock.test:33
INSERT INTO t1 (id,val) VALUES (3,REPEAT('a',1000000));
--#
-- source: suite/innodb/t/lob_rollback_deadlock.test:39
INSERT INTO t2 (id,val) VALUES (3,REPEAT('a',523809));
--#
-- source: suite/innodb/t/lob_rollback_deadlock.test:46
UPDATE t2 SET val = REPEAT('b',10000) WHERE id=3;
--#
-- source: suite/innodb/t/lob_rollback_deadlock.test:47
SET DEBUG_SYNC=
    'ib_blob_update_rollback_will_reserve
    SIGNAL con1_will_reserve
    WAIT_FOR con1_can_reserve';
--#
-- source: suite/innodb/t/lob_rollback_deadlock.test:54
SET DEBUG_SYNC='now WAIT_FOR con1_will_reserve';
--#
-- source: suite/innodb/t/lob_rollback_deadlock.test:67
SET DEBUG_SYNC='now SIGNAL con1_can_reserve';
--#
-- source: suite/innodb/t/lob_rollback_problem_mini.test:6
CREATE TABLE t1 (
  id INT PRIMARY KEY,
  val LONGBLOB
);
--#
-- source: suite/innodb/t/lob_rollback_problem_mini.test:10
INSERT INTO t1 (id,val) VALUES (1,REPEAT('a',13));
--#
-- source: suite/innodb/t/lob_rollback_problem_mini.test:13
UPDATE t1 SET val = REPEAT('b',10000) WHERE id=1;
--#
-- source: suite/innodb/t/lob_rollback_update.test:4
CREATE TABLE `t1` (
  `a` int NOT NULL,
  `b` text,
  `c` text,
  PRIMARY KEY (`a`)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/lob_rollback_update.test:34
DELETE FROM t1 WHERE a = 24;
--#
-- source: suite/innodb/t/lob_rollback_update.test:38
INSERT INTO `t1` VALUES(24, repeat("c",49152),repeat("d",49152));
--#
-- source: suite/innodb/t/lob_update.test:9
CREATE TABLE tb
(id INT PRIMARY KEY,
 t1 LONGBLOB,
 t2 LONGBLOB,
 v1 CHAR(2) AS (SUBSTR(t1,2,2)) VIRTUAL,
 INDEX(id,v1)) ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb/t/lob_update.test:16
INSERT INTO tb (id,t1,t2) VALUES (1,REPEAT("x",100000),REPEAT("y",100000));
--#
-- source: suite/innodb/t/lob_update.test:17
UPDATE tb SET t1=REPEAT("y",100000),t2=REPEAT("x",100000) WHERE id=1;
--#
-- source: suite/innodb/t/lob_update.test:18
UPDATE tb SET t1="a" WHERE id=1;
--#
-- source: suite/innodb/t/lob_vjhi.test:3
create table t1 (f1 int primary key, j json, vjhi int as (json_unquote(j->'$.Year')) virtual);
--#
-- source: suite/innodb/t/lob_vjhi.test:9
select f1, vjhi from t1 order by f1;
--#
-- source: suite/innodb/t/lob_vjhi.test:19
UPDATE t1 SET j = JSON_SET(j, '$.Year', '2010');
--#
-- source: suite/innodb/t/lock-inherit-existing.test:10
INSERT INTO t1 (id) VALUES (1),(2),  (4),(5);
--#
-- source: suite/innodb/t/lock-inherit-existing.test:22
SELECT * FROM t1 FORCE INDEX (PRIMARY) WHERE id=3 FOR SHARE;
--#
-- source: suite/innodb/t/lock-inherit-existing.test:23
SET DEBUG_SYNC = 'lock_wait_will_wait SIGNAL c2_will_wait WAIT_FOR c2_can_go';
--#
-- source: suite/innodb/t/lock-inherit-existing.test:27
SELECT * FROM t1 FORCE INDEX (PRIMARY) WHERE id=2 FOR SHARE;
--#
-- source: suite/innodb/t/lock-inherit-existing.test:30
SET DEBUG_SYNC = 'now WAIT_FOR c2_will_wait';
--#
-- source: suite/innodb/t/lock-inherit-existing.test:31
SELECT trx_id
    FROM information_schema.innodb_trx
    WHERE trx_query =
      'SELECT * FROM t1 FORCE INDEX (PRIMARY) WHERE id=2 FOR SHARE'
    INTO @c2_trx_id;
--#
-- source: suite/innodb/t/lock-inherit-existing.test:75
SET DEBUG_SYNC = 'now SIGNAL c2_can_go';
--#
-- source: suite/innodb/t/lock_collision_report.test:40
CREATE TABLE t (
  id INT PRIMARY KEY
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/lock_collision_report.test:43
INSERT INTO t VALUES (10), (20), (30), (40), (50);
--#
-- source: suite/innodb/t/lock_collision_report.test:59
SELECT id FROM t FORCE INDEX (PRIMARY) WHERE id = 20 FOR SHARE;
--#
-- source: suite/innodb/t/lock_collision_report.test:69
INSERT INTO t VALUES (60), (70), (80), (90), (100), (110), (120);
--#
-- source: suite/innodb/t/lock_collision_report.test:75
SET DEBUG_SYNC = 'now WAIT_FOR reached_report_lock_collision';
--#
-- source: suite/innodb/t/lock_collision_report.test:76
SET DEBUG_SYNC = 'now SIGNAL continue_report_lock_collision';
--#
-- source: suite/innodb/t/lock_contention.test:27
CREATE TABLE t1 (
  a00 CHAR(255) NOT NULL DEFAULT 'a',
  a01 CHAR(255) NOT NULL DEFAULT 'a',
  a02 CHAR(255) NOT NULL DEFAULT 'a',
  a03 CHAR(255) NOT NULL DEFAULT 'a',
  a04 CHAR(255) NOT NULL DEFAULT 'a',
  a05 CHAR(255) NOT NULL DEFAULT 'a',
  a06 CHAR(255) NOT NULL DEFAULT 'a',
  b INT NOT NULL DEFAULT 0
) charset latin1 ENGINE = InnoDB;
--#
-- source: suite/innodb/t/lock_contention.test:38
ALTER TABLE t1 ADD CONSTRAINT pkey PRIMARY KEY(
  a00,
  a01,
  a02,
  a03,
  a04,
  a05,
  a06
);
--#
-- source: suite/innodb/t/lock_contention.test:54
SELECT CLUST_INDEX_SIZE FROM information_schema.INNODB_TABLESTATS WHERE NAME = 'test/t1';
--#
-- source: suite/innodb/t/lock_contention.test:63
INSERT INTO t1 (a00) VALUES ('aa');
--#
-- source: suite/innodb/t/lock_contention.test:64
INSERT INTO t1 (a00) VALUES ('ab');
--#
-- source: suite/innodb/t/lock_contention.test:65
INSERT INTO t1 (a00) VALUES ('ac');
--#
-- source: suite/innodb/t/lock_contention.test:66
INSERT INTO t1 (a00) VALUES ('ad');
--#
-- source: suite/innodb/t/lock_contention.test:67
INSERT INTO t1 (a00) VALUES ('ae');
--#
-- source: suite/innodb/t/lock_contention.test:68
INSERT INTO t1 (a00) VALUES ('af');
--#
-- source: suite/innodb/t/lock_contention.test:69
INSERT INTO t1 (a00) VALUES ('ag');
--#
-- source: suite/innodb/t/lock_contention.test:70
INSERT INTO t1 (a00) VALUES ('ah');
--#
-- source: suite/innodb/t/lock_contention.test:77
INSERT INTO t1 (a00) VALUES ('ai');
--#
-- source: suite/innodb/t/lock_contention.test:78
INSERT INTO t1 (a00) VALUES ('aj');
--#
-- source: suite/innodb/t/lock_contention.test:79
INSERT INTO t1 (a00) VALUES ('ak');
--#
-- source: suite/innodb/t/lock_contention.test:86
INSERT INTO t1 (a00) VALUES ('al');
--#
-- source: suite/innodb/t/lock_contention.test:87
INSERT INTO t1 (a00) VALUES ('am');
--#
-- source: suite/innodb/t/lock_contention.test:88
INSERT INTO t1 (a00) VALUES ('an');
--#
-- source: suite/innodb/t/lock_contention.test:89
INSERT INTO t1 (a00) VALUES ('ao');
--#
-- source: suite/innodb/t/lock_contention.test:90
INSERT INTO t1 (a00) VALUES ('ap');
--#
-- source: suite/innodb/t/lock_contention.test:91
INSERT INTO t1 (a00) VALUES ('aq');
--#
-- source: suite/innodb/t/lock_contention.test:92
INSERT INTO t1 (a00) VALUES ('ar');
--#
-- source: suite/innodb/t/lock_contention.test:99
INSERT INTO t1 (a00) VALUES ('as');
--#
-- source: suite/innodb/t/lock_contention.test:100
INSERT INTO t1 (a00) VALUES ('at');
--#
-- source: suite/innodb/t/lock_contention.test:101
INSERT INTO t1 (a00) VALUES ('au');
--#
-- source: suite/innodb/t/lock_contention.test:102
INSERT INTO t1 (a00) VALUES ('av');
--#
-- source: suite/innodb/t/lock_contention.test:103
INSERT INTO t1 (a00) VALUES ('aw');
--#
-- source: suite/innodb/t/lock_contention.test:104
INSERT INTO t1 (a00) VALUES ('ax');
--#
-- source: suite/innodb/t/lock_contention.test:105
INSERT INTO t1 (a00) VALUES ('ay');
--#
-- source: suite/innodb/t/lock_contention.test:112
INSERT INTO t1 (a00) VALUES ('az');
--#
-- source: suite/innodb/t/lock_contention.test:113
INSERT INTO t1 (a00) VALUES ('ba');
--#
-- source: suite/innodb/t/lock_contention.test:114
INSERT INTO t1 (a00) VALUES ('bb');
--#
-- source: suite/innodb/t/lock_contention.test:115
INSERT INTO t1 (a00) VALUES ('bc');
--#
-- source: suite/innodb/t/lock_contention.test:116
INSERT INTO t1 (a00) VALUES ('bd');
--#
-- source: suite/innodb/t/lock_contention.test:117
INSERT INTO t1 (a00) VALUES ('be');
--#
-- source: suite/innodb/t/lock_contention.test:118
INSERT INTO t1 (a00) VALUES ('bf');
--#
-- source: suite/innodb/t/lock_contention.test:126
INSERT INTO t1 (a00) VALUES ('bg');
--#
-- source: suite/innodb/t/lock_contention.test:127
INSERT INTO t1 (a00) VALUES ('bh');
--#
-- source: suite/innodb/t/lock_contention.test:128
INSERT INTO t1 (a00) VALUES ('bi');
--#
-- source: suite/innodb/t/lock_contention.test:129
INSERT INTO t1 (a00) VALUES ('bj');
--#
-- source: suite/innodb/t/lock_contention.test:130
INSERT INTO t1 (a00) VALUES ('bk');
--#
-- source: suite/innodb/t/lock_contention.test:131
INSERT INTO t1 (a00) VALUES ('bl');
--#
-- source: suite/innodb/t/lock_contention.test:132
INSERT INTO t1 (a00) VALUES ('bm');
--#
-- source: suite/innodb/t/lock_contention.test:139
INSERT INTO t1 (a00) VALUES ('bn');
--#
-- source: suite/innodb/t/lock_contention.test:140
INSERT INTO t1 (a00) VALUES ('bo');
--#
-- source: suite/innodb/t/lock_contention.test:141
INSERT INTO t1 (a00) VALUES ('bp');
--#
-- source: suite/innodb/t/lock_contention.test:142
INSERT INTO t1 (a00) VALUES ('bq');
--#
-- source: suite/innodb/t/lock_contention.test:143
INSERT INTO t1 (a00) VALUES ('br');
--#
-- source: suite/innodb/t/lock_contention.test:144
INSERT INTO t1 (a00) VALUES ('bs');
--#
-- source: suite/innodb/t/lock_contention.test:145
INSERT INTO t1 (a00) VALUES ('bt');
--#
-- source: suite/innodb/t/lock_contention.test:154
INSERT INTO t1 (a00) VALUES ('bu');
--#
-- source: suite/innodb/t/lock_contention.test:155
INSERT INTO t1 (a00) VALUES ('bv');
--#
-- source: suite/innodb/t/lock_contention.test:156
INSERT INTO t1 (a00) VALUES ('bw');
--#
-- source: suite/innodb/t/lock_contention.test:157
INSERT INTO t1 (a00) VALUES ('bx');
--#
-- source: suite/innodb/t/lock_contention.test:158
INSERT INTO t1 (a00) VALUES ('by');
--#
-- source: suite/innodb/t/lock_contention.test:159
INSERT INTO t1 (a00) VALUES ('bz');
--#
-- source: suite/innodb/t/lock_contention.test:160
INSERT INTO t1 (a00) VALUES ('ca');
--#
-- source: suite/innodb/t/lock_contention.test:162
INSERT INTO t1 (a00) VALUES ('cb');
--#
-- source: suite/innodb/t/lock_contention.test:163
INSERT INTO t1 (a00) VALUES ('cc');
--#
-- source: suite/innodb/t/lock_contention.test:164
INSERT INTO t1 (a00) VALUES ('cd');
--#
-- source: suite/innodb/t/lock_contention.test:165
INSERT INTO t1 (a00) VALUES ('ce');
--#
-- source: suite/innodb/t/lock_contention.test:166
INSERT INTO t1 (a00) VALUES ('cf');
--#
-- source: suite/innodb/t/lock_contention.test:167
INSERT INTO t1 (a00) VALUES ('cg');
--#
-- source: suite/innodb/t/lock_contention.test:168
INSERT INTO t1 (a00) VALUES ('ch');
--#
-- source: suite/innodb/t/lock_contention.test:170
INSERT INTO t1 (a00) VALUES ('ci');
--#
-- source: suite/innodb/t/lock_contention.test:171
INSERT INTO t1 (a00) VALUES ('cj');
--#
-- source: suite/innodb/t/lock_contention.test:172
INSERT INTO t1 (a00) VALUES ('ck');
--#
-- source: suite/innodb/t/lock_contention.test:173
INSERT INTO t1 (a00) VALUES ('cl');
--#
-- source: suite/innodb/t/lock_contention.test:174
INSERT INTO t1 (a00) VALUES ('cm');
--#
-- source: suite/innodb/t/lock_contention.test:175
INSERT INTO t1 (a00) VALUES ('cn');
--#
-- source: suite/innodb/t/lock_contention.test:176
INSERT INTO t1 (a00) VALUES ('co');
--#
-- source: suite/innodb/t/lock_contention.test:185
INSERT INTO t1 (a00) VALUES ('cp');
--#
-- source: suite/innodb/t/lock_contention.test:186
INSERT INTO t1 (a00) VALUES ('cq');
--#
-- source: suite/innodb/t/lock_contention.test:187
INSERT INTO t1 (a00) VALUES ('cr');
--#
-- source: suite/innodb/t/lock_contention.test:188
INSERT INTO t1 (a00) VALUES ('cs');
--#
-- source: suite/innodb/t/lock_contention.test:189
INSERT INTO t1 (a00) VALUES ('ct');
--#
-- source: suite/innodb/t/lock_contention.test:190
INSERT INTO t1 (a00) VALUES ('cu');
--#
-- source: suite/innodb/t/lock_contention.test:191
INSERT INTO t1 (a00) VALUES ('cv');
--#
-- source: suite/innodb/t/lock_contention.test:193
INSERT INTO t1 (a00) VALUES ('cw');
--#
-- source: suite/innodb/t/lock_contention.test:194
INSERT INTO t1 (a00) VALUES ('cx');
--#
-- source: suite/innodb/t/lock_contention.test:195
INSERT INTO t1 (a00) VALUES ('cy');
--#
-- source: suite/innodb/t/lock_contention.test:196
INSERT INTO t1 (a00) VALUES ('cz');
--#
-- source: suite/innodb/t/lock_contention.test:197
INSERT INTO t1 (a00) VALUES ('da');
--#
-- source: suite/innodb/t/lock_contention.test:198
INSERT INTO t1 (a00) VALUES ('db');
--#
-- source: suite/innodb/t/lock_contention.test:199
INSERT INTO t1 (a00) VALUES ('dc');
--#
-- source: suite/innodb/t/lock_contention.test:201
INSERT INTO t1 (a00) VALUES ('dd');
--#
-- source: suite/innodb/t/lock_contention.test:202
INSERT INTO t1 (a00) VALUES ('de');
--#
-- source: suite/innodb/t/lock_contention.test:203
INSERT INTO t1 (a00) VALUES ('df');
--#
-- source: suite/innodb/t/lock_contention.test:204
INSERT INTO t1 (a00) VALUES ('dg');
--#
-- source: suite/innodb/t/lock_contention.test:205
INSERT INTO t1 (a00) VALUES ('dh');
--#
-- source: suite/innodb/t/lock_contention.test:206
INSERT INTO t1 (a00) VALUES ('di');
--#
-- source: suite/innodb/t/lock_contention.test:207
INSERT INTO t1 (a00) VALUES ('dj');
--#
-- source: suite/innodb/t/lock_contention.test:209
INSERT INTO t1 (a00) VALUES ('dk');
--#
-- source: suite/innodb/t/lock_contention.test:210
INSERT INTO t1 (a00) VALUES ('dl');
--#
-- source: suite/innodb/t/lock_contention.test:211
INSERT INTO t1 (a00) VALUES ('dm');
--#
-- source: suite/innodb/t/lock_contention.test:212
INSERT INTO t1 (a00) VALUES ('dn');
--#
-- source: suite/innodb/t/lock_contention.test:213
INSERT INTO t1 (a00) VALUES ('do');
--#
-- source: suite/innodb/t/lock_contention.test:214
INSERT INTO t1 (a00) VALUES ('dp');
--#
-- source: suite/innodb/t/lock_contention.test:215
INSERT INTO t1 (a00) VALUES ('dq');
--#
-- source: suite/innodb/t/lock_contention.test:217
INSERT INTO t1 (a00) VALUES ('dr');
--#
-- source: suite/innodb/t/lock_contention.test:218
INSERT INTO t1 (a00) VALUES ('ds');
--#
-- source: suite/innodb/t/lock_contention.test:219
INSERT INTO t1 (a00) VALUES ('dt');
--#
-- source: suite/innodb/t/lock_contention.test:220
INSERT INTO t1 (a00) VALUES ('du');
--#
-- source: suite/innodb/t/lock_contention.test:221
INSERT INTO t1 (a00) VALUES ('dv');
--#
-- source: suite/innodb/t/lock_contention.test:222
INSERT INTO t1 (a00) VALUES ('dw');
--#
-- source: suite/innodb/t/lock_contention.test:223
INSERT INTO t1 (a00) VALUES ('dx');
--#
-- source: suite/innodb/t/lock_contention.test:225
INSERT INTO t1 (a00) VALUES ('dy');
--#
-- source: suite/innodb/t/lock_contention.test:226
INSERT INTO t1 (a00) VALUES ('dz');
--#
-- source: suite/innodb/t/lock_contention.test:227
INSERT INTO t1 (a00) VALUES ('ea');
--#
-- source: suite/innodb/t/lock_contention.test:228
INSERT INTO t1 (a00) VALUES ('eb');
--#
-- source: suite/innodb/t/lock_contention.test:229
INSERT INTO t1 (a00) VALUES ('ec');
--#
-- source: suite/innodb/t/lock_contention.test:230
INSERT INTO t1 (a00) VALUES ('ed');
--#
-- source: suite/innodb/t/lock_contention.test:231
INSERT INTO t1 (a00) VALUES ('ee');
--#
-- source: suite/innodb/t/lock_contention.test:233
INSERT INTO t1 (a00) VALUES ('ef');
--#
-- source: suite/innodb/t/lock_contention.test:234
INSERT INTO t1 (a00) VALUES ('eg');
--#
-- source: suite/innodb/t/lock_contention.test:235
INSERT INTO t1 (a00) VALUES ('eh');
--#
-- source: suite/innodb/t/lock_contention.test:236
INSERT INTO t1 (a00) VALUES ('ei');
--#
-- source: suite/innodb/t/lock_contention.test:237
INSERT INTO t1 (a00) VALUES ('ej');
--#
-- source: suite/innodb/t/lock_contention.test:238
INSERT INTO t1 (a00) VALUES ('ek');
--#
-- source: suite/innodb/t/lock_contention.test:239
INSERT INTO t1 (a00) VALUES ('el');
--#
-- source: suite/innodb/t/lock_contention.test:247
INSERT INTO t1 (a00) VALUES ('em');
--#
-- source: suite/innodb/t/lock_contention.test:248
INSERT INTO t1 (a00) VALUES ('en');
--#
-- source: suite/innodb/t/lock_contention.test:249
INSERT INTO t1 (a00) VALUES ('eo');
--#
-- source: suite/innodb/t/lock_contention.test:250
INSERT INTO t1 (a00) VALUES ('ep');
--#
-- source: suite/innodb/t/lock_contention.test:251
INSERT INTO t1 (a00) VALUES ('eq');
--#
-- source: suite/innodb/t/lock_contention.test:252
INSERT INTO t1 (a00) VALUES ('er');
--#
-- source: suite/innodb/t/lock_contention.test:253
INSERT INTO t1 (a00) VALUES ('es');
--#
-- source: suite/innodb/t/lock_contention.test:255
INSERT INTO t1 (a00) VALUES ('et');
--#
-- source: suite/innodb/t/lock_contention.test:256
INSERT INTO t1 (a00) VALUES ('eu');
--#
-- source: suite/innodb/t/lock_contention.test:257
INSERT INTO t1 (a00) VALUES ('ev');
--#
-- source: suite/innodb/t/lock_contention.test:258
INSERT INTO t1 (a00) VALUES ('ew');
--#
-- source: suite/innodb/t/lock_contention.test:259
INSERT INTO t1 (a00) VALUES ('ex');
--#
-- source: suite/innodb/t/lock_contention.test:260
INSERT INTO t1 (a00) VALUES ('ey');
--#
-- source: suite/innodb/t/lock_contention.test:261
INSERT INTO t1 (a00) VALUES ('ez');
--#
-- source: suite/innodb/t/lock_contention.test:263
INSERT INTO t1 (a00) VALUES ('fa');
--#
-- source: suite/innodb/t/lock_contention.test:264
INSERT INTO t1 (a00) VALUES ('fb');
--#
-- source: suite/innodb/t/lock_contention.test:265
INSERT INTO t1 (a00) VALUES ('fc');
--#
-- source: suite/innodb/t/lock_contention.test:266
INSERT INTO t1 (a00) VALUES ('fd');
--#
-- source: suite/innodb/t/lock_contention.test:267
INSERT INTO t1 (a00) VALUES ('fe');
--#
-- source: suite/innodb/t/lock_contention.test:268
INSERT INTO t1 (a00) VALUES ('ff');
--#
-- source: suite/innodb/t/lock_contention.test:269
INSERT INTO t1 (a00) VALUES ('fg');
--#
-- source: suite/innodb/t/lock_contention.test:271
INSERT INTO t1 (a00) VALUES ('fh');
--#
-- source: suite/innodb/t/lock_contention.test:272
INSERT INTO t1 (a00) VALUES ('fi');
--#
-- source: suite/innodb/t/lock_contention.test:273
INSERT INTO t1 (a00) VALUES ('fj');
--#
-- source: suite/innodb/t/lock_contention.test:274
INSERT INTO t1 (a00) VALUES ('fk');
--#
-- source: suite/innodb/t/lock_contention.test:275
INSERT INTO t1 (a00) VALUES ('fl');
--#
-- source: suite/innodb/t/lock_contention.test:276
INSERT INTO t1 (a00) VALUES ('fm');
--#
-- source: suite/innodb/t/lock_contention.test:277
INSERT INTO t1 (a00) VALUES ('fn');
--#
-- source: suite/innodb/t/lock_contention.test:279
INSERT INTO t1 (a00) VALUES ('fo');
--#
-- source: suite/innodb/t/lock_contention.test:280
INSERT INTO t1 (a00) VALUES ('fp');
--#
-- source: suite/innodb/t/lock_contention.test:281
INSERT INTO t1 (a00) VALUES ('fq');
--#
-- source: suite/innodb/t/lock_contention.test:282
INSERT INTO t1 (a00) VALUES ('fr');
--#
-- source: suite/innodb/t/lock_contention.test:283
INSERT INTO t1 (a00) VALUES ('fs');
--#
-- source: suite/innodb/t/lock_contention.test:284
INSERT INTO t1 (a00) VALUES ('ft');
--#
-- source: suite/innodb/t/lock_contention.test:285
INSERT INTO t1 (a00) VALUES ('fu');
--#
-- source: suite/innodb/t/lock_contention.test:287
INSERT INTO t1 (a00) VALUES ('fv');
--#
-- source: suite/innodb/t/lock_contention.test:288
INSERT INTO t1 (a00) VALUES ('fw');
--#
-- source: suite/innodb/t/lock_contention.test:289
INSERT INTO t1 (a00) VALUES ('fx');
--#
-- source: suite/innodb/t/lock_contention.test:290
INSERT INTO t1 (a00) VALUES ('fy');
--#
-- source: suite/innodb/t/lock_contention.test:291
INSERT INTO t1 (a00) VALUES ('fz');
--#
-- source: suite/innodb/t/lock_contention.test:292
INSERT INTO t1 (a00) VALUES ('ga');
--#
-- source: suite/innodb/t/lock_contention.test:293
INSERT INTO t1 (a00) VALUES ('gb');
--#
-- source: suite/innodb/t/lock_contention.test:295
INSERT INTO t1 (a00) VALUES ('gc');
--#
-- source: suite/innodb/t/lock_contention.test:296
INSERT INTO t1 (a00) VALUES ('gd');
--#
-- source: suite/innodb/t/lock_contention.test:297
INSERT INTO t1 (a00) VALUES ('ge');
--#
-- source: suite/innodb/t/lock_contention.test:298
INSERT INTO t1 (a00) VALUES ('gf');
--#
-- source: suite/innodb/t/lock_contention.test:299
INSERT INTO t1 (a00) VALUES ('gg');
--#
-- source: suite/innodb/t/lock_contention.test:300
INSERT INTO t1 (a00) VALUES ('gh');
--#
-- source: suite/innodb/t/lock_contention.test:325
INSERT INTO t1 (a00) VALUES ('bfa');
--#
-- source: suite/innodb/t/lock_contention.test:328
SET DEBUG_SYNC = 'before_insert_pessimitic_row_ins_clust SIGNAL reached WAIT_FOR continue';
--#
-- source: suite/innodb/t/lock_contention.test:331
INSERT INTO t1 (a00) VALUES ('bfb');
--#
-- source: suite/innodb/t/lock_contention.test:334
SET DEBUG_SYNC = 'now WAIT_FOR reached';
--#
-- source: suite/innodb/t/lock_contention.test:336
SELECT a00,a01 FROM t1 WHERE a00 = 'aa';
--#
-- source: suite/innodb/t/lock_contention.test:337
SELECT a00,a01 FROM t1 WHERE a00 = 'aq';
--#
-- source: suite/innodb/t/lock_contention.test:339
SELECT a00,a01 FROM t1 WHERE a00 = 'cp';
--#
-- source: suite/innodb/t/lock_contention.test:340
SELECT a00,a01 FROM t1 WHERE a00 = 'el';
--#
-- source: suite/innodb/t/lock_contention.test:342
SET DEBUG_SYNC = 'rw_s_lock_waiting SIGNAL lockwait1';
--#
-- source: suite/innodb/t/lock_contention.test:345
SELECT a00,a01 FROM t1 WHERE a00 = 'ar';
--#
-- source: suite/innodb/t/lock_contention.test:348
SET DEBUG_SYNC = 'rw_s_lock_waiting SIGNAL lockwait2';
--#
-- source: suite/innodb/t/lock_contention.test:351
SELECT a00,a01 FROM t1 WHERE a00 = 'cn';
--#
-- source: suite/innodb/t/lock_contention.test:354
SET DEBUG_SYNC = 'now WAIT_FOR lockwait1';
--#
-- source: suite/innodb/t/lock_contention.test:355
SET DEBUG_SYNC = 'now WAIT_FOR lockwait2';
--#
-- source: suite/innodb/t/lock_contention.test:356
SET DEBUG_SYNC = 'now SIGNAL continue';
--#
-- source: suite/innodb/t/lock_contention.test:384
INSERT INTO t1 (a00) VALUES ('coa');
--#
-- source: suite/innodb/t/lock_contention.test:390
INSERT INTO t1 (a00) VALUES ('cob');
--#
-- source: suite/innodb/t/lock_contention.test:436
INSERT INTO t1 (a00) VALUES ('gba');
--#
-- source: suite/innodb/t/lock_contention.test:442
INSERT INTO t1 (a00) VALUES ('gbb');
--#
-- source: suite/innodb/t/lock_contention.test:448
SELECT a00,a01 FROM t1 WHERE a00 = 'ek';
--#
-- source: suite/innodb/t/lock_contention.test:459
SELECT a00,a01 FROM t1 WHERE a00 = 'gb';
--#
-- source: suite/innodb/t/lock_contention_big.test:66
CREATE SCHEMA my_schema;
--#
-- source: suite/innodb/t/lock_contention_big.test:67
USE my_schema;
--#
-- source: suite/innodb/t/lock_contention_big.test:68
CREATE FUNCTION f_thread_id (i INT) RETURNS CHAR(4) DETERMINISTIC
RETURN CONCAT(LPAD(CAST(i AS CHAR),3,'_'),'_') ;
--#
-- source: suite/innodb/t/lock_contention_big.test:70
SELECT CONCAT('->', f_thread_id( 1), '<-');
--#
-- source: suite/innodb/t/lock_contention_big.test:71
SELECT CONCAT('->', f_thread_id(12), '<-');
--#
-- source: suite/innodb/t/lock_contention_big.test:76
SET @extra_int    = 1;
--#
-- source: suite/innodb/t/lock_contention_big.test:77
SET @extra_string = f_thread_id(@extra_int);
--#
-- source: suite/innodb/t/lock_contention_big.test:78
SELECT @extra_int , @extra_string;
--#
-- source: suite/innodb/t/lock_contention_big.test:98
RETURN i * 1000 + @extra_int ;
--#
-- source: suite/innodb/t/lock_contention_big.test:103
RETURN @extra_int * 10000000 + i ;
--#
-- source: suite/innodb/t/lock_contention_big.test:108
RETURN @extra_int ;
--#
-- source: suite/innodb/t/lock_contention_big.test:113
RETURN RPAD(@extra_string,(@@innodb_page_size / 2 ) + 1,'a');
--#
-- source: suite/innodb/t/lock_contention_big.test:119
RETURN LPAD(CAST(i AS CHAR),255,' ');
--#
-- source: suite/innodb/t/lock_contention_big.test:124
RETURN
CONCAT('B',
   LPAD(SUBSTR(CAST(i AS CHAR),1,(LENGTH(CAST(i AS CHAR)) DIV 2)),10,' '),
   @extra_string,
   RPAD(SUBSTR(CAST(i AS CHAR), -((LENGTH(CAST(i AS CHAR)) + 1) DIV 2)),10,' '),
   'E') ;
--#
-- source: suite/innodb/t/lock_contention_big.test:134
RETURN
CONCAT('B',
   RPAD(SUBSTR(CAST(i AS CHAR),1,(LENGTH(CAST(i AS CHAR)) DIV 2)),10,' '),
   @extra_string,
   LPAD(SUBSTR(CAST(i AS CHAR), -((LENGTH(CAST(i AS CHAR)) + 1) DIV 2)),10,' '),
   'E');
--#
-- source: suite/innodb/t/lock_contention_big.test:144
RETURN
CONCAT('B',@extra_string,LPAD(CAST(i AS CHAR),20,' '),'E');
--#
-- source: suite/innodb/t/lock_contention_big.test:150
RETURN
CONCAT('B',RPAD(CAST(i AS CHAR),20,' '),@extra_string,'E');
--#
-- source: suite/innodb/t/lock_contention_big.test:156
CREATE TABLE my_metrics LIKE information_schema.innodb_metrics;
--#
-- source: suite/innodb/t/lock_contention_big.test:157
ALTER TABLE my_metrics ADD COLUMN phase ENUM('after', 'before'),
DROP COLUMN SUBSYSTEM, DROP COLUMN TYPE, DROP COLUMN COMMENT,
ADD PRIMARY KEY (NAME,phase);
--#
-- source: suite/innodb/t/lock_contention_big.test:162
SELECT NAME, COUNT, MAX_COUNT, MIN_COUNT, AVG_COUNT,
COUNT_RESET, MAX_COUNT_RESET, MIN_COUNT_RESET, AVG_COUNT_RESET,
TIME_ENABLED, TIME_DISABLED, TIME_ELAPSED, TIME_RESET,
STATUS, 'before'
FROM information_schema.innodb_metrics
WHERE NAME LIKE 'innodb_rwlock_sx_%';
--#
-- source: suite/innodb/t/lock_contention_big.test:169
SELECT NAME, COUNT, MAX_COUNT, MIN_COUNT, AVG_COUNT,
COUNT_RESET, MAX_COUNT_RESET, MIN_COUNT_RESET, AVG_COUNT_RESET,
TIME_ENABLED, TIME_DISABLED, TIME_ELAPSED, TIME_RESET,
STATUS, 'after'
FROM information_schema.innodb_metrics
WHERE NAME LIKE 'innodb_rwlock_sx_%';
--#
-- source: suite/innodb/t/lock_contention_big.test:176
COUNT_RESET, MAX_COUNT_RESET, MIN_COUNT_RESET, AVG_COUNT_RESET,
TIME_ENABLED, TIME_DISABLED, TIME_ELAPSED, TIME_RESET, STATUS
FROM information_schema.innodb_metrics
WHERE NAME LIKE 'innodb_rwlock_sx_%'
ORDER BY NAME;
--#
-- source: suite/innodb/t/lock_contention_big.test:183
CREATE TABLE t1 (
   col_int0 BIGINT,
   col_int1 BIGINT,
   col_int2 BIGINT,
   col_int3 BIGINT,
   col_blob BLOB,
   col_char0 VARCHAR(255),
   col_char1 VARCHAR(30),
   col_char2 VARCHAR(30),
   col_char3 VARCHAR(30),
   col_char4 VARCHAR(30)
) ENGINE = InnoDB charset latin1;
--#
-- source: suite/innodb/t/lock_contention_big.test:198
ALTER TABLE t1 ADD UNIQUE KEY uidx_col_int0 (col_int0),
ADD UNIQUE KEY uidx1 (col_int1, col_char0),
ADD UNIQUE KEY uidx2 (col_int2, col_char0, col_int1),
ADD UNIQUE KEY uidx3 (col_int3, col_int2, col_char0),
ADD UNIQUE KEY uidx4 (col_char1, col_char0),
ADD UNIQUE KEY uidx5 (col_char2, col_char0, col_char1),
ADD UNIQUE KEY uidx6 (col_char3, col_char2, col_char0),
ADD UNIQUE KEY uidx7 (col_int1, col_int2, col_int3, col_char4,
                 col_char1, col_char2, col_char3, col_char0),
ADD KEY idx8 (col_blob(10), col_char4);
--#
-- source: suite/innodb/t/lock_contention_big.test:210
CREATE PROCEDURE proc_fill_t1 (max_row_count INT, load_unit INT)
BEGIN
   DECLARE my_count INTEGER DEFAULT 0;
   DECLARE max_load_count INTEGER DEFAULT 0;
   DROP TABLE IF EXISTS t0;
   CREATE TEMPORARY TABLE t0 (col_int0 BIGINT, PRIMARY KEY(col_int0));
   WHILE (my_count < load_unit ) DO
      SET my_count = my_count + 1;
      INSERT INTO t0 SET col_int0 = my_count;
   END WHILE;
   SET max_load_count = (SELECT (max_row_count DIV load_unit) + 1 );
   SELECT COUNT(col_int0) INTO @val FROM t1;
   SET my_count = 0;
   REPEAT
      INSERT INTO t1 (col_int0, col_int1, col_int2, col_int3, col_blob,
                      col_char0, col_char1, col_char2,col_char3,col_char4)
      SELECT col_int0 + @val,
             f_col_int1(col_int0 + @val),
             f_col_int2(col_int0 + @val),
             f_col_int3(col_int0 + @val),
             f_col_blob(col_int0 + @val),
             f_col_char0(col_int0 + @val),
             f_col_char1(col_int0 + @val),
             f_col_char2(col_int0 + @val),
             f_col_char3(col_int0 + @val),
             f_col_char4(col_int0 + @val)
      FROM t0;
      COMMIT;
      SELECT MAX(col_int0) INTO @val FROM t1;
      SET my_count = my_count + 1;
   UNTIL( my_count > max_load_count OR @val >= max_row_count )
   END REPEAT;
   DROP TEMPORARY TABLE t0;
END|
delimiter ;|

delimiter;
--#
-- source: suite/innodb/t/lock_empty_bitmap.test:25
SELECT LOCK_DATA
  FROM performance_schema.data_locks
  WHERE LOCK_TYPE = 'RECORD' AND OBJECT_SCHEMA = 'test';
--#
-- source: suite/innodb/t/lock_end_of_range.test:8
CREATE TABLE t1 (
  id INT NOT NULL,
  PRIMARY KEY (id ASC)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/lock_end_of_range.test:13
CREATE TABLE t2 (
  id INT NOT NULL,
  PRIMARY KEY (id DESC)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/lock_end_of_range.test:20
SET @conditions =  CONCAT(
  '<=0 <1 <=1 <7 <=7 <=8 <9 <=9 <=10 ',
  '>=10 >9 >=9 >3 >=3 >=2 >1 >=1 >0'
);
--#
-- source: suite/innodb/t/lock_granted_before_waiting.test:35
CREATE TABLE t1 (id INT NOT NULL PRIMARY KEY, val CHAR(200));
--#
-- source: suite/innodb/t/lock_granted_before_waiting.test:36
INSERT INTO t1 (id,val) VALUES (1, "a"),  (3, "c"), (1998,"x"), (2000, "z");
--#
-- source: suite/innodb/t/lock_granted_before_waiting.test:41
SELECT * FROM t1 FORCE INDEX (PRIMARY) WHERE id<=3 FOR SHARE;
--#
-- source: suite/innodb/t/lock_granted_before_waiting.test:53
SELECT * FROM t1 WHERE id=2000 FOR UPDATE;
--#
-- source: suite/innodb/t/lock_granted_before_waiting.test:56
CALL register_connection("con4");
--#
-- source: suite/innodb/t/lock_granted_before_waiting.test:58
SET DEBUG_SYNC='lock_wait_will_wait SIGNAL con4_will_wait';
--#
-- source: suite/innodb/t/lock_granted_before_waiting.test:62
SET DEBUG_SYNC='now WAIT_FOR con4_will_wait';
--#
-- source: suite/innodb/t/lock_granted_before_waiting.test:82
SELECT * FROM t1 WHERE id<=3 FOR SHARE;
--#
-- source: suite/innodb/t/lock_impl_to_expl.test:34
SELECT 1 FROM t1 WHERE v1=1 FOR SHARE;
--#
-- source: suite/innodb/t/lock_impl_to_expl.test:38
UPDATE t1 SET c2=13 WHERE id=1;
--#
-- source: suite/innodb/t/lock_impl_to_expl.test:41
SET DEBUG_SYNC='lock_wait_will_wait SIGNAL c1_will_wait';
--#
-- source: suite/innodb/t/lock_impl_to_expl.test:45
SET DEBUG_SYNC='now WAIT_FOR c1_will_wait';
--#
-- source: suite/innodb/t/lock_impl_to_expl.test:82
UPDATE t1 SET c1=55 WHERE id=1;
--#
-- source: suite/innodb/t/lock_impl_to_expl.test:93
SELECT 1 FROM t1 WHERE v1=1 FOR UPDATE;
--#
-- source: suite/innodb/t/lock_impl_to_expl.test:165
INSERT INTO t1 (id,c1,c2) VALUES (2,2,2);
--#
-- source: suite/innodb/t/lock_impl_to_expl.test:166
UPDATE t1 SET c2=13 WHERE id=2;
--#
-- source: suite/innodb/t/lock_impl_to_expl.test:206
UPDATE t1 SET c2=42 WHERE id=2;
--#
-- source: suite/innodb/t/lock_impl_to_expl.test:210
SELECT 1 FROM t1 WHERE v1=2 FOR SHARE;
--#
-- source: suite/innodb/t/lock_impl_to_expl.test:239
UPDATE t1 SET c1=10 WHERE id=2;
--#
-- source: suite/innodb/t/lock_impl_to_expl.test:361
SELECT 1 FROM t1 WHERE c1=1 FOR SHARE;
--#
-- source: suite/innodb/t/lock_impl_to_expl.test:420
SELECT 1 FROM t1 WHERE c1=1 FOR UPDATE;
--#
-- source: suite/innodb/t/lock_impl_to_expl.test:534
SELECT 1 FROM t1 WHERE c1=2 FOR SHARE;
--#
-- source: suite/innodb/t/lock_impl_to_expl.test:774
UPDATE t1 SET c3=13 WHERE id=1;
--#
-- source: suite/innodb/t/lock_impl_to_expl.test:925
UPDATE t1 SET c3=13 WHERE id=2;
--#
-- source: suite/innodb/t/lock_impl_to_expl_case_sensitivity.test:10
CREATE TABLE t1 (
    id INT PRIMARY KEY,
    val VARCHAR(50) NOT NULL COLLATE utf8mb4_0900_ai_ci,
    KEY(val)
  );
--#
-- source: suite/innodb/t/lock_impl_to_expl_case_sensitivity.test:16
INSERT INTO t1 (id,val) VALUES (1,"a"), (2,"a");
--#
-- source: suite/innodb/t/lock_impl_to_expl_case_sensitivity.test:21
UPDATE t1 SET val="A" WHERE id=2;
--#
-- source: suite/innodb/t/lock_impl_to_expl_case_sensitivity.test:23
SELECT index_name, lock_type, lock_mode, lock_status, lock_data
  FROM performance_schema.data_locks
  WHERE object_schema="test" AND object_name="t1"
  ORDER BY 1, 2, 3, 4, 5;
--#
-- source: suite/innodb/t/lock_partitions.test:25
CREATE TABLE t (
  `c0000` INT NOT NULL,
  `c0003` TINYINT NOT NULL,
  `c0004` INT NOT NULL,
  PRIMARY KEY (`c0000`,`c0003`,`c0004`)
)
PARTITION BY KEY (c0003) PARTITIONS 6;
--#
-- source: suite/innodb/t/lock_partitions.test:33
INSERT INTO t VALUES (123,12,0);
--#
-- source: suite/innodb/t/lock_partitions.test:34
INSERT INTO t VALUES (122,13,0);
--#
-- source: suite/innodb/t/lock_partitions.test:38
SELECT * FROM t WHERE `c0000` = 122 AND `c0003` = 13 FOR UPDATE;
--#
-- source: suite/innodb/t/lock_partitions.test:46
UPDATE t SET `c0003` = 16 WHERE `c0004`;
--#
-- source: suite/innodb/t/lock_partitions.test:80
INSERT INTO t VALUES (121,13,0);
--#
-- source: suite/innodb/t/lock_partitions.test:86
SELECT * FROM t WHERE `c0000` = 121 AND `c0003` = 13 AND `c0004` = 0 FOR UPDATE;
--#
-- source: suite/innodb/t/lock_partitions.test:87
SELECT LOCK_DATA
  FROM performance_schema.data_locks
  WHERE LOCK_TYPE = 'RECORD' AND OBJECT_NAME = 't';
--#
-- source: suite/innodb/t/lock_partitions.test:111
INSERT INTO t VALUES (1,10,0);
--#
-- source: suite/innodb/t/lock_partitions.test:112
INSERT INTO t VALUES (2,11,0);
--#
-- source: suite/innodb/t/lock_partitions.test:114
INSERT INTO t VALUES (4,13,0);
--#
-- source: suite/innodb/t/lock_partitions.test:115
INSERT INTO t VALUES (5,14,0);
--#
-- source: suite/innodb/t/lock_partitions.test:116
INSERT INTO t VALUES (6,15,0);
--#
-- source: suite/innodb/t/lock_partitions.test:117
INSERT INTO t VALUES (7,16,0);
--#
-- source: suite/innodb/t/lock_partitions.test:148
CREATE PROCEDURE check_locks_and_rollback()
BEGIN
  SELECT partition_name, lock_mode, lock_status, lock_type, lock_data
    FROM performance_schema.data_locks
    WHERE object_schema="test" AND OBJECT_NAME='t'
    ORDER BY partition_name, lock_type, lock_data;
  ROLLBACK;
END;
--#
-- source: suite/innodb/t/lock_partitions.test:157
CREATE PROCEDURE check_locks_le(n INT)
BEGIN
  SELECT i FROM t FORCE INDEX (PRIMARY) WHERE i <= n FOR UPDATE;
  CALL check_locks_and_rollback();
END;
--#
-- source: suite/innodb/t/lock_partitions.test:163
CREATE PROCEDURE check_locks_gt(n INT)
BEGIN
  SELECT i FROM t FORCE INDEX (PRIMARY) WHERE i > n FOR UPDATE;
  CALL check_locks_and_rollback();
END;
--#
-- source: suite/innodb/t/lock_partitions.test:169
CREATE PROCEDURE check_locks_between(a INT, b INT)
BEGIN
  SELECT i FROM t FORCE INDEX (PRIMARY) WHERE i BETWEEN a AND b FOR UPDATE;
  CALL check_locks_and_rollback();
END;
--#
-- source: suite/innodb/t/lock_partitions.test:176
INSERT INTO t VALUES (1), (2), (3), (7), (11), (13), (17), (19);
--#
-- source: suite/innodb/t/lock_partitions.test:178
SET @save_autocommit= @@autocommit;
--#
-- source: suite/innodb/t/lock_partitions.test:181
CALL check_locks_le(2);
--#
-- source: suite/innodb/t/lock_partitions.test:182
CALL check_locks_between(0, 3);
--#
-- source: suite/innodb/t/lock_partitions.test:183
CALL check_locks_between(2, 3);
--#
-- source: suite/innodb/t/lock_partitions.test:184
CALL check_locks_between(0, 17);
--#
-- source: suite/innodb/t/lock_partitions.test:185
CALL check_locks_between(3, 17);
--#
-- source: suite/innodb/t/lock_partitions.test:186
CALL check_locks_between(3, 21);
--#
-- source: suite/innodb/t/lock_partitions.test:187
CALL check_locks_between(12, 21);
--#
-- source: suite/innodb/t/lock_partitions.test:189
SET autocommit= @save_autocommit;
--#
-- source: suite/innodb/t/lock_partitions.test:193
CREATE TABLE t (
  i INT NOT NULL PRIMARY KEY
) ENGINE=INNODB
PARTITION BY HASH(i)
  PARTITIONS 2;
--#
-- source: suite/innodb/t/lock_partitions.test:199
INSERT INTO t VALUES (1), (2), (3), (4), (6), (7), (8), (9), (10);
--#
-- source: suite/innodb/t/lock_partitions.test:207
CALL check_locks_between(2, 6);
--#
-- source: suite/innodb/t/lock_partitions.test:210
CALL check_locks_between(3, 12);
--#
-- source: suite/innodb/t/lock_partitions.test:211
CALL check_locks_gt(9);
--#
-- source: suite/innodb/t/lock_partitions.test:215
DROP PROCEDURE check_locks_le;
--#
-- source: suite/innodb/t/lock_partitions.test:216
DROP PROCEDURE check_locks_gt;
--#
-- source: suite/innodb/t/lock_partitions.test:217
DROP PROCEDURE check_locks_between;
--#
-- source: suite/innodb/t/lock_partitions.test:218
DROP PROCEDURE check_locks_and_rollback;
--#
-- source: suite/innodb/t/lock_rec_unlock.test:34
CREATE TABLE t1 (
        id INT PRIMARY KEY,
        val INT
    ) Engine=InnoDB;
--#
-- source: suite/innodb/t/lock_rec_unlock.test:38
INSERT INTO t1 (id, val) VALUES (100,100),(200,200);
--#
-- source: suite/innodb/t/lock_rec_unlock.test:45
DELETE FROM t1 WHERE id=123;
--#
-- source: suite/innodb/t/lock_rec_unlock.test:59
SELECT * FROM t1 WHERE 100<=id AND id<=200 AND val=100 FOR UPDATE;
--#
-- source: suite/innodb/t/lock_rec_unlock.test:75
CREATE TABLE t1 (
        `a` int(11) NOT NULL auto_increment,
        `b` int(11) default NULL,
        `c` int default 7,
        PRIMARY KEY  (`a`),
        UNIQUE KEY `b` (`b`)
    ) ENGINE=innodb;
--#
-- source: suite/innodb/t/lock_rec_unlock.test:82
INSERT INTO t1 (a,b,c) VALUES (1,1,1), (2,2,2), (3,3,3), (4,4,4);
--#
-- source: suite/innodb/t/lock_rec_unlock.test:93
UPDATE t1 SET b=2 WHERE a=1;
--#
-- source: suite/innodb/t/lock_rec_unlock.test:108
SELECT a FROM t1 WHERE 2<=b AND b<=3 AND c=1 FOR SHARE;
--#
-- source: suite/innodb/t/lock_rec_unlock.test:160
SET DEBUG_SYNC = 'after_lock_clust_rec_read_check_and_lock SIGNAL con1_created_lock WAIT_FOR con2_will_wait';
--#
-- source: suite/innodb/t/lock_rec_unlock.test:164
SET DEBUG_SYNC = 'now WAIT_FOR con1_created_lock';
--#
-- source: suite/innodb/t/lock_s_to_implicit_x_escalation.test:26
SET DEBUG_SYNC = "lock_wait_will_wait SIGNAL con2_will_wait";
--#
-- source: suite/innodb/t/lock_s_to_implicit_x_escalation.test:30
SET DEBUG_SYNC = "now WAIT_FOR con2_will_wait";
--#
-- source: suite/innodb/t/lock_s_to_implicit_x_escalation.test:36
SET DEBUG_SYNC = "lock_wait_will_wait SIGNAL con3_will_wait";
--#
-- source: suite/innodb/t/lock_s_to_implicit_x_escalation.test:40
SET DEBUG_SYNC = "now WAIT_FOR con3_will_wait";
--#
-- source: suite/innodb/t/lock_sys_resize.test:14
SELECT @@innodb_buffer_pool_size;
--#
-- source: suite/innodb/t/lock_sys_resize.test:15
SELECT @@innodb_buffer_pool_chunk_size;
--#
-- source: suite/innodb/t/lock_sys_resize.test:17
CREATE TABLE t1 (id INT PRIMARY KEY, val VARCHAR(1000)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/lock_sys_resize.test:18
INSERT INTO t1 (id,val) VALUES (1,''),(2,''),(3,''),(4,''),(5,'');
--#
-- source: suite/innodb/t/lock_sys_resize.test:22
SET DEBUG_SYNC='lock_rec_restore_from_page_infimum_will_latch
    SIGNAL con1_will_latch
    WAIT_FOR con1_can_go';
--#
-- source: suite/innodb/t/lock_sys_resize.test:30
SET DEBUG_SYNC='now WAIT_FOR con1_will_latch';
--#
-- source: suite/innodb/t/lock_sys_resize.test:37
SET DEBUG_SYNC='now WAIT_FOR reached_after_lock_sys_resize_rec_hash';
--#
-- source: suite/innodb/t/lock_sys_resize.test:38
SET DEBUG_SYNC='now SIGNAL con1_can_go';
--#
-- source: suite/innodb/t/lock_sys_resize.test:41
SET DEBUG_SYNC='now SIGNAL continue_after_lock_sys_resize_rec_hash';
--#
-- source: suite/innodb/t/lock_sys_resize.test:56
SELECT SUBSTR(variable_value, 1, 9) = 'Completed'
  FROM performance_schema.global_status
  WHERE variable_name = 'innodb_buffer_pool_resize_status';
--#
-- source: suite/innodb/t/lock_trx_release_read_locks_in_x_mode.test:23
INSERT INTO t0 (id) VALUES (1);
--#
-- source: suite/innodb/t/lock_trx_release_read_locks_in_x_mode.test:36
SELECT * FROM t0 WHERE id=1 FOR UPDATE;
--#
-- source: suite/innodb/t/lock_trx_release_read_locks_in_x_mode.test:38
SET DEBUG_SYNC='lock_trx_release_read_locks_in_x_mode_will_release
    SIGNAL c0_releases_in_xmode';
--#
-- source: suite/innodb/t/lock_trx_release_read_locks_in_x_mode.test:40
SET DEBUG_SYNC='try_relatch_trx_and_shard_and_do_noted_expected_version
    SIGNAL c0_noted_expected_version
    WAIT_FOR c0_can_go
    EXECUTE 5';
--#
-- source: suite/innodb/t/lock_trx_release_read_locks_in_x_mode.test:51
SET DEBUG_SYNC = 'now WAIT_FOR c0_noted_expected_version';
--#
-- source: suite/innodb/t/lock_trx_release_read_locks_in_x_mode.test:59
SET DEBUG_SYNC='now WAIT_FOR c0_releases_in_xmode';
--#
-- source: suite/innodb/t/lock_trx_release_read_locks_in_x_mode.test:63
XA COMMIT 'x';
--#
-- source: suite/innodb/t/log_alter_table.test:15
CREATE TABLE t1 (a INT NOT NULL, b INT UNIQUE) ENGINE=InnoDB TABLESPACE=innodb_file_per_table;
--#
-- source: suite/innodb/t/log_alter_table.test:19
ALTER TABLE t1 ADD PRIMARY KEY(a), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/log_alter_table.test:21
ALTER TABLE t1 DROP INDEX b, ADD INDEX (b);
--#
-- source: suite/innodb/t/log_buffer_size.test:8
CREATE TABLE t (a INT NOT NULL PRIMARY KEY, b BLOB);
--#
-- source: suite/innodb/t/log_corruption.test:56
INSERT INTO t(a) VALUES(42);
--#
-- source: suite/innodb/t/log_corruption_1.test:24
CREATE TABLE t (a INT AUTO_INCREMENT PRIMARY KEY, b INT, INDEX b_idx(b))
ENGINE = InnoDB STATS_PERSISTENT = 0;
--#
-- source: suite/innodb/t/log_corruption_1.test:44
SET SESSION DEBUG = "+d,log_corruption_crash_1";
--#
-- source: suite/innodb/t/log_corruption_1.test:45
SET SESSION DEBUG = "+d,dict_set_index_corrupted";
--#
-- source: suite/innodb/t/log_corruption_1.test:60
ALTER TABLE t DROP INDEX b_idx;
--#
-- source: suite/innodb/t/log_corruption_1.test:63
ALTER TABLE t ADD INDEX b_idx (b);
--#
-- source: suite/innodb/t/log_corruption_1.test:81
SET SESSION DEBUG = "+d,log_corruption_1";
--#
-- source: suite/innodb/t/log_corruption_1.test:82
SET SESSION DEBUG = "+d,dict_set_clust_index_corrupted";
--#
-- source: suite/innodb/t/log_ddl_must_flush.test:3
SET DEBUG_SYNC='trx_flush_log_if_needed SIGNAL hit';
--#
-- source: suite/innodb/t/log_ddl_must_flush.test:10
SELECT SUM(count_reset) FROM information_schema.innodb_metrics
 WHERE name IN ("trx_on_log_no_waits", "trx_on_log_waits");
--#
-- source: suite/innodb/t/log_ddl_must_flush.test:13
CREATE PROCEDURE t () BEGIN END;
--#
-- source: suite/innodb/t/log_ddl_must_flush.test:19
SET DEBUG_SYNC='now WAIT_FOR hit';
--#
-- source: suite/innodb/t/log_ddl_must_flush.test:21
DROP PROCEDURE t;
--#
-- source: suite/innodb/t/log_encrypt_1.test:14
call mtr.add_suppression("\\[Warning\\] .* Ignoring tablespace .* because it could not be opened");
--#
-- source: suite/innodb/t/log_encrypt_1.test:15
call mtr.add_suppression("\\[Error\\] .* Encryption can't find master key, please check the keyring plugin is loaded.");
--#
-- source: suite/innodb/t/log_encrypt_1.test:16
call mtr.add_suppression("\\[ERROR\\] .* Failed to find tablespace for table `\.\.*`\.`\.\.*` in the cache.");
--#
-- source: suite/innodb/t/log_encrypt_1.test:17
call mtr.add_suppression("\\[ERROR\\] .* Operating system error number 2 in a file operation.");
--#
-- source: suite/innodb/t/log_encrypt_1.test:18
call mtr.add_suppression("\\[ERROR\\] .* The error means the system cannot find the path specified.");
--#
-- source: suite/innodb/t/log_encrypt_1.test:19
call mtr.add_suppression("\\[ERROR\\] .* Could not find a valid tablespace file for");
--#
-- source: suite/innodb/t/log_encrypt_1.test:20
call mtr.add_suppression("\\[ERROR\\] .* If you are installing InnoDB, remember that you must create directories yourself, InnoDB does not create them.");
--#
-- source: suite/innodb/t/log_encrypt_1.test:21
call mtr.add_suppression("\\[ERROR\\] .* Can't set redo log files to be encrypted.");
--#
-- source: suite/innodb/t/log_encrypt_1.test:24
CREATE TABLE t1(c1 INT, c2 char(20)) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/log_encrypt_1.test:28
INSERT INTO t1 VALUES(0, "aaaaa");
--#
-- source: suite/innodb/t/log_encrypt_1.test:29
INSERT INTO t1 VALUES(1, "bbbbb");
--#
-- source: suite/innodb/t/log_encrypt_1.test:30
INSERT INTO t1 VALUES(2, "ccccc");
--#
-- source: suite/innodb/t/log_encrypt_1.test:31
INSERT INTO t1 VALUES(3, "ddddd");
--#
-- source: suite/innodb/t/log_encrypt_1.test:32
INSERT INTO t1 VALUES(4, "eeeee");
--#
-- source: suite/innodb/t/log_encrypt_1.test:33
INSERT INTO t1 VALUES(5, "fffff");
--#
-- source: suite/innodb/t/log_encrypt_1.test:34
INSERT INTO t1 VALUES(6, "ggggg");
--#
-- source: suite/innodb/t/log_encrypt_1.test:35
INSERT INTO t1 VALUES(7, "hhhhh");
--#
-- source: suite/innodb/t/log_encrypt_1.test:36
INSERT INTO t1 VALUES(8, "iiiii");
--#
-- source: suite/innodb/t/log_encrypt_1.test:37
INSERT INTO t1 VALUES(9, "jjjjj");
--#
-- source: suite/innodb/t/log_encrypt_1.test:38
INSERT INTO t1 select * from t1;
--#
-- source: suite/innodb/t/log_encrypt_1.test:45
SELECT * FROM t1 ORDER BY c1 LIMIT 10;
--#
-- source: suite/innodb/t/log_encrypt_2.test:16
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Can't set redo log files to be encrypted.");
--#
-- source: suite/innodb/t/log_encrypt_2.test:20
SHOW VARIABLES LIKE "%innodb_redo_log_encrypt%";
--#
-- source: suite/innodb/t/log_encrypt_2.test:102
SET block_encryption_mode = 'aes-256-cbc';
--#
-- source: suite/innodb/t/log_encrypt_2.test:105
DROP DATABASE IF EXISTS tde_db;
--#
-- source: suite/innodb/t/log_encrypt_2.test:106
CREATE DATABASE tde_db;
--#
-- source: suite/innodb/t/log_encrypt_2.test:107
CREATE TABLE tde_db.t1(c1 INT PRIMARY KEY, c2 char(50)) ENCRYPTION = 'Y' ENGINE = InnoDB;
--#
-- source: suite/innodb/t/log_encrypt_2.test:110
INSERT INTO tde_db.t1 VALUES(0, 'abc');
--#
-- source: suite/innodb/t/log_encrypt_2.test:111
INSERT INTO tde_db.t1 VALUES(1, 'xyz');
--#
-- source: suite/innodb/t/log_encrypt_2.test:112
INSERT INTO tde_db.t1 VALUES(2, null);
--#
-- source: suite/innodb/t/log_encrypt_2.test:113
INSERT INTO tde_db.t1 VALUES(3, null);
--#
-- source: suite/innodb/t/log_encrypt_2.test:114
SELECT * FROM tde_db.t1 LIMIT 10;
--#
-- source: suite/innodb/t/log_encrypt_2.test:123
DROP DATABASE tde_db;
--#
-- source: suite/innodb/t/log_encrypt_2.test:132
INSERT INTO tde_db.t1 VALUES(4, null);
--#
-- source: suite/innodb/t/log_encrypt_3.test:15
call mtr.add_suppression("Error while loading keyring content. The keyring might be malformed");
--#
-- source: suite/innodb/t/log_encrypt_3.test:16
call mtr.add_suppression("ibd can't be decrypted, please confirm that keyring is loaded.");
--#
-- source: suite/innodb/t/log_encrypt_3.test:17
call mtr.add_suppression("\\[Warning\\] .* Plugin mysqlx reported.*");
--#
-- source: suite/innodb/t/log_encrypt_3.test:19
call mtr.add_suppression("\\[ERROR\\] .* Encryption can't find master key, please check the keyring is loaded.");
--#
-- source: suite/innodb/t/log_encrypt_3.test:27
USE tde_db;
--#
-- source: suite/innodb/t/log_encrypt_3.test:44
CREATE TABLE tde_db.t1 (a BIGINT PRIMARY KEY, b LONGBLOB) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/log_encrypt_3.test:46
SELECT a,LEFT(b,10) FROM tde_db.t1;
--#
-- source: suite/innodb/t/log_encrypt_3.test:47
CREATE TABLE tde_db.t2 (a BIGINT PRIMARY KEY, b LONGBLOB)
                        ENCRYPTION='Y' ENGINE=InnoDB;
--#
-- source: suite/innodb/t/log_encrypt_3.test:49
INSERT INTO t2 (a, b) VALUES (1, REPEAT('a', 6*512*512));
--#
-- source: suite/innodb/t/log_encrypt_3.test:50
SELECT a,LEFT(b,10) FROM tde_db.t2;
--#
-- source: suite/innodb/t/log_encrypt_3.test:53
CREATE TABLE tde_db.t3 (a BIGINT PRIMARY KEY, b LONGBLOB) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/log_encrypt_3.test:54
INSERT INTO t3 (a, b) VALUES (1, REPEAT('a', 6*512*512));
--#
-- source: suite/innodb/t/log_encrypt_3.test:55
SELECT a,LEFT(b,10) FROM tde_db.t3;
--#
-- source: suite/innodb/t/log_encrypt_3.test:56
CREATE TABLE tde_db.t4 (a BIGINT PRIMARY KEY, b LONGBLOB)
                        ENCRYPTION='Y' ENGINE=InnoDB;
--#
-- source: suite/innodb/t/log_encrypt_3.test:58
INSERT INTO t4 (a, b) VALUES (1, REPEAT('a', 6*512*512));
--#
-- source: suite/innodb/t/log_encrypt_3.test:59
SELECT a,LEFT(b,10) FROM tde_db.t4;
--#
-- source: suite/innodb/t/log_encrypt_3.test:66
SELECT * FROM performance_schema.keyring_component_status WHERE STATUS_KEY LIKE 'Component_name' OR STATUS_KEY LIKE 'Component_status';
--#
-- source: suite/innodb/t/log_encrypt_3.test:72
DROP TABLE tde_db.t1,tde_db.t2,tde_db.t3,tde_db.t4;
--#
-- source: suite/innodb/t/log_encrypt_3.test:87
INSERT INTO t1 (a, b) VALUES (2, REPEAT('a', 6*512*512));
--#
-- source: suite/innodb/t/log_encrypt_3.test:88
INSERT INTO t2 (a, b) VALUES (2, REPEAT('a', 6*512*512));
--#
-- source: suite/innodb/t/log_encrypt_3.test:104
INSERT INTO t3 (a, b) VALUES (2, REPEAT('a', 6*512*512));
--#
-- source: suite/innodb/t/log_encrypt_3.test:105
INSERT INTO t4 (a, b) VALUES (2, REPEAT('a', 6*512*512));
--#
-- source: suite/innodb/t/log_encrypt_3.test:114
SELECT * FROM performance_schema.keyring_component_status;
--#
-- source: suite/innodb/t/log_encrypt_3.test:137
CREATE USER encryptnonprivuser@localhost IDENTIFIED BY 'noauth';
--#
-- source: suite/innodb/t/log_encrypt_3.test:138
GRANT SELECT ON *.* to encryptnonprivuser@localhost;
--#
-- source: suite/innodb/t/log_encrypt_3.test:164
DROP USER encryptnonprivuser@localhost;
--#
-- source: suite/innodb/t/log_encrypt_4.test:14
call mtr.add_suppression("Encryption can't find master key, please check the keyring plugin is loaded.");
--#
-- source: suite/innodb/t/log_encrypt_4.test:15
call mtr.add_suppression("Resizing redo log from");
--#
-- source: suite/innodb/t/log_encrypt_4.test:16
call mtr.add_suppression("Redo log has been requested to resize");
--#
-- source: suite/innodb/t/log_encrypt_4.test:17
call mtr.add_suppression("Starting to delete and rewrite redo log files.");
--#
-- source: suite/innodb/t/log_encrypt_4.test:18
call mtr.add_suppression("New redo log files created, LSN=");
--#
-- source: suite/innodb/t/log_encrypt_4.test:19
call mtr.add_suppression("Can't set redo log files to be encrypted.");
--#
-- source: suite/innodb/t/log_encrypt_4.test:60
CREATE TABLE tab1(c1 INT, c2 VARCHAR(30));
--#
-- source: suite/innodb/t/log_encrypt_4.test:61
INSERT INTO tab1 VALUES(1, 'Test consistency undo*');
--#
-- source: suite/innodb/t/log_encrypt_4.test:62
SELECT * FROM tab1;
--#
-- source: suite/innodb/t/log_encrypt_4.test:63
CREATE TABLE tab2(c1 INT, c2 VARCHAR(30)) ENCRYPTION="Y";
--#
-- source: suite/innodb/t/log_encrypt_4.test:64
INSERT INTO tab2 VALUES(1, 'Test consistency undo*');
--#
-- source: suite/innodb/t/log_encrypt_4.test:65
SELECT * FROM tab2;
--#
-- source: suite/innodb/t/log_encrypt_4.test:66
DROP TABLE tab1,tab2;
--#
-- source: suite/innodb/t/log_encrypt_7.test:30
ALTER TABLE t1 ENCRYPTION="Y", algorithm=copy;
--#
-- source: suite/innodb/t/log_encrypt_7.test:49
CREATE TABLE tde_db.t4 (a BIGINT PRIMARY KEY, b LONGBLOB) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/log_encrypt_7.test:55
DROP TABLE tde_db.t4;
--#
-- source: suite/innodb/t/log_encrypt_kill.test:12
call mtr.add_suppression('Error in Log_event::read_log_event()');
--#
-- source: suite/innodb/t/log_encrypt_kill.test:39
select * from performance_schema.keyring_component_status;
--#
-- source: suite/innodb/t/log_encrypt_kill.test:42
CREATE TABLE tne_1(c1 INT, c2 varchar(2000)) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/log_encrypt_kill.test:43
INSERT INTO tne_1 VALUES (1,REPEAT('a',1990)),(2,REPEAT('b',1990)),(100,REPEAT('c',1990));
--#
-- source: suite/innodb/t/log_encrypt_kill.test:44
SELECT c1,LEFT(c2,10) FROM tne_1;
--#
-- source: suite/innodb/t/log_encrypt_kill.test:45
DROP TABLE tne_1;
--#
-- source: suite/innodb/t/log_encrypt_kill.test:84
SELECT @@global.innodb_undo_log_encrypt;
--#
-- source: suite/innodb/t/log_encrypt_kill.test:109
CREATE TABLE tde_db.t_encrypt(c2 INT NOT NULL PRIMARY KEY,
      c3 LONGBLOB
      ) ENCRYPTION="Y"  ENGINE = InnoDB;
--#
-- source: suite/innodb/t/log_encrypt_kill.test:113
CREATE TABLE tde_db.t_non_encrypt(c2 INT NOT NULL PRIMARY KEY,
      c3 LONGBLOB
      ) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/log_file_consumer.test:27
SET DEBUG_SYNC = 'now WAIT_FOR reached_log_before_file_consume';
--#
-- source: suite/innodb/t/log_file_consumer.test:38
SET DEBUG_SYNC = 'now WAIT_FOR reached_log_before_waiting_for_next_file';
--#
-- source: suite/innodb/t/log_file_consumer.test:43
SET DEBUG_SYNC = 'now SIGNAL continue_log_before_waiting_for_next_file';
--#
-- source: suite/innodb/t/log_file_consumer.test:59
SET DEBUG_SYNC = 'now SIGNAL continue_log_before_file_consume';
--#
-- source: suite/innodb/t/log_file_consumer.test:60
SET DEBUG_SYNC = 'now WAIT_FOR reached_log_after_file_produced';
--#
-- source: suite/innodb/t/log_file_consumer.test:63
SET DEBUG_SYNC = 'now SIGNAL continue_log_after_file_produced';
--#
-- source: suite/innodb/t/log_file_from_future.test:22
SET DEBUG_SYNC = 'now WAIT_FOR reached_log_before_file_marked_as_full';
--#
-- source: suite/innodb/t/log_file_name_1.test:11
insert into t1 values(1), (2);
--#
-- source: suite/innodb/t/log_file_name_1.test:24
update t1 set f1 = 2;
--#
-- source: suite/innodb/t/log_file_name_discover.test:12
CREATE DATABASE discover;
--#
-- source: suite/innodb/t/log_file_name_discover.test:13
use discover;
--#
-- source: suite/innodb/t/log_file_name_discover.test:24
SET SESSION debug="+d,fil_ibd_create_log";
--#
-- source: suite/innodb/t/log_file_name_discover.test:29
CREATE TABLE discover.t1(c INT) engine=InnoDB;
--#
-- source: suite/innodb/t/log_file_name_discover.test:33
CREATE TABLE discover.t2(c INT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/log_file_name_discover.test:48
DROP DATABASE discover;
--#
-- source: suite/innodb/t/log_file_producer.test:43
SET DEBUG_SYNC = 'now SIGNAL continue_log_before_file_produced WAIT_FOR reached_log_before_file_produced';
--#
-- source: suite/innodb/t/log_file_producer.test:44
SET DEBUG_SYNC = 'now SIGNAL continue_log_after_file_produced WAIT_FOR reached_log_after_file_produced';
--#
-- source: suite/innodb/t/log_file_producer.test:56
SET DEBUG_SYNC = 'now SIGNAL continue_log_before_file_produced,continue_log_after_file_produced';
--#
-- source: suite/innodb/t/log_file_resize_1.test:10
SELECT variable_name, variable_value FROM performance_schema.global_status
WHERE variable_name = 'Innodb_redo_log_capacity_resized';
--#
-- source: suite/innodb/t/log_file_resize_1.test:36
SELECT variable_value >= 10*1024*1024
  FROM performance_schema.global_status
  WHERE variable_name = 'Innodb_redo_log_logical_size';
--#
-- source: suite/innodb/t/log_file_resize_1.test:76
SELECT variable_value = 'OK'
  FROM performance_schema.global_status
  WHERE variable_name = 'Innodb_redo_log_resize_status';
--#
-- source: suite/innodb/t/log_file_resize_1.test:114
SELECT variable_value >= 10*1024*1024
  FROM performance_schema.global_status
  WHERE variable_name = 'Innodb_redo_log_physical_size';
--#
-- source: suite/innodb/t/log_file_resize_1.test:161
SELECT variable_value >= 20*1024*1024
  FROM performance_schema.global_status
  WHERE variable_name = 'Innodb_redo_log_physical_size';
--#
-- source: suite/innodb/t/log_file_resize_2.test:33
SELECT @@innodb_redo_log_capacity;
--#
-- source: suite/innodb/t/log_file_resize_2.test:37
SELECT 0.75*@@innodb_redo_log_capacity/1024/1024 <= variable_value
     FROM performance_schema.global_status WHERE variable_name = 'Innodb_redo_log_physical_size';
--#
-- source: suite/innodb/t/log_file_resize_2.test:57
SELECT variable_value <= @@innodb_redo_log_capacity/1024/1024
  FROM performance_schema.global_status WHERE variable_name = 'Innodb_redo_log_physical_size';
--#
-- source: suite/innodb/t/log_file_size_1.test:10
CREATE TABLE t1(id INT PRIMARY KEY,bfield BLOB) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/log_file_size_1.test:11
INSERT INTO t1 VALUES (1,repeat('a',2000)),(2,repeat('b',2000)),
(3,repeat('c',2000));
--#
-- source: suite/innodb/t/log_file_size_1.test:14
INSERT INTO t1 VALUES (11,repeat('a',2000)),(12,repeat('b',2000)),
(13,repeat('c',2000));
--#
-- source: suite/innodb/t/log_file_size_1.test:17
INSERT INTO t1 VALUES (21,repeat('a',2000)),(22,repeat('b',2000)),
(23,repeat('c',2000));
--#
-- source: suite/innodb/t/log_file_size_1.test:20
SELECT id,LEFT(bfield,20) FROM t1;
--#
-- source: suite/innodb/t/log_file_size_1.test:63
INSERT INTO t1 VALUES (21,repeat('a',2000));
--#
-- source: suite/innodb/t/log_file_size_1.test:64
INSERT INTO t1 VALUES (24,repeat('a',2000)),(25,repeat('b',2000));
--#
-- source: suite/innodb/t/log_file_system.test:8
call mtr.add_suppression("File '.*tablespaces.open..*' size is 0 bytes. Must be at least 12 bytes");
--#
-- source: suite/innodb/t/log_file_system.test:11
call mtr.add_suppression("Tablespace size stored in header is [0-9]* pages, but the sum of data file sizes is [0-9]* pages");
--#
-- source: suite/innodb/t/log_file_system.test:140
CREATE TEMPORARY TABLE t (a SERIAL) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/log_file_system.test:146
SELECT count>0 FROM information_schema.innodb_metrics
WHERE name='log_write_requests';
--#
-- source: suite/innodb/t/log_file_system.test:164
SELECT @@innodb_data_file_path;
--#
-- source: suite/innodb/t/log_file_system.test:165
SELECT FILE_NAME FROM INFORMATION_SCHEMA.FILES
  WHERE TABLESPACE_NAME='innodb_system';
--#
-- source: suite/innodb/t/log_file_truncate_1.test:5
CREATE TABLE t(a INT PRIMARY KEY, b INT);
--#
-- source: suite/innodb/t/log_file_truncate_1.test:6
INSERT INTO t(a, b) VALUES(1, 1);
--#
-- source: suite/innodb/t/log_file_truncate_1.test:17
SELECT variable_value <= 1024*1024
  FROM performance_schema.global_status
  WHERE variable_name = 'Innodb_redo_log_physical_size';
--#
-- source: suite/innodb/t/log_file_truncate_1.test:78
UPDATE t SET b = 2 WHERE a = 1;
--#
-- source: suite/innodb/t/log_file_truncate_1.test:80
CALL mtr.add_suppression("The last block of redo had corrupted first_rec_group");
--#
-- source: suite/innodb/t/log_first_rec_group.test:32
CREATE TABLE t (a INT NOT NULL, b INT NOT NULL AUTO_INCREMENT PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/log_first_rec_group.test:33
CREATE TABLE undo_prealloc (a INT PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/log_first_rec_group.test:34
INSERT INTO t (a) VALUES (100);
--#
-- source: suite/innodb/t/log_first_rec_group.test:45
INSERT INTO undo_prealloc VALUES (1);
--#
-- source: suite/innodb/t/log_first_rec_group.test:62
INSERT INTO t (a) VALUES(102);
--#
-- source: suite/innodb/t/log_first_rec_group.test:87
INSERT INTO t (a) VALUES (103);
--#
-- source: suite/innodb/t/log_first_rec_group.test:105
INSERT INTO t (a) VALUES (105);
--#
-- source: suite/innodb/t/log_first_rec_group.test:127
SELECT AUTO_INCREMENT FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 't';
--#
-- source: suite/innodb/t/log_first_rec_group.test:136
DROP TABLE t, undo_prealloc;
--#
-- source: suite/innodb/t/log_first_rec_group.test:162
INSERT INTO t (a) VALUES (200);
--#
-- source: suite/innodb/t/log_first_rec_group.test:195
INSERT INTO t (a) VALUES (202);
--#
-- source: suite/innodb/t/log_first_rec_group.test:222
INSERT INTO t (a) VALUES (204);
--#
-- source: suite/innodb/t/log_logical_size.test:4
CREATE TABLE t (a INT PRIMARY KEY, b CHAR(100));
--#
-- source: suite/innodb/t/log_logical_size.test:22
INSERT INTO t(a,b) VALUES (1, REPEAT('x',100)), (2, REPEAT('x',100)), (3, REPEAT('x',100)),
                          (4, REPEAT('x',100)), (5, REPEAT('x',100)), (6, REPEAT('x',100));
--#
-- source: suite/innodb/t/log_logical_size.test:24
UPDATE t SET b = REPEAT('y',100);
--#
-- source: suite/innodb/t/log_logical_size.test:28
SET DEBUG_SYNC = 'now WAIT_FOR reached_log_status_variables_updated';
--#
-- source: suite/innodb/t/log_logical_size.test:30
SET DEBUG_SYNC = 'now SIGNAL continue_log_status_variables_updated';
--#
-- source: suite/innodb/t/log_logical_size.test:39
UPDATE t SET b = REPEAT('z',100) WHERE a=1;
--#
-- source: suite/innodb/t/log_long_running_rollback.test:25
SET @@SESSION.debug="+d,log_long_rollback";
--#
-- source: suite/innodb/t/log_long_running_rollback.test:29
CREATE TABLE t (id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY, val varchar(12)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/log_process_redo_rename.test:6
RENAME TABLE t TO t1;
--#
-- source: suite/innodb/t/log_read_only.test:19
CREATE TABLE t (a INT PRIMARY KEY) ENGINE = INNODB;
--#
-- source: suite/innodb/t/log_read_only.test:23
SELECT COUNT > 0 FROM INFORMATION_SCHEMA.INNODB_METRICS
WHERE NAME = 'log_lsn_checkpoint_age';
--#
-- source: suite/innodb/t/log_writer_extra_margin.test:38
SELECT @@innodb_redo_log_capacity INTO @orig_redo_log_capacity;
--#
-- source: suite/innodb/t/log_writer_extra_margin.test:39
SELECT @@innodb_flush_log_at_trx_commit INTO @orig_flush_log_at_trx_commit;
--#
-- source: suite/innodb/t/log_writer_extra_margin.test:45
CREATE TABLE t (a INT PRIMARY KEY, b INT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/log_writer_extra_margin.test:46
INSERT INTO t(a,b) VALUES (1,0);
--#
-- source: suite/innodb/t/log_writer_extra_margin.test:65
SET DEBUG_SYNC = 'now WAIT_FOR reached_log_writer_entered_extra_margin';
--#
-- source: suite/innodb/t/log_writer_extra_margin.test:79
SET DEBUG_SYNC = 'now SIGNAL continue_log_writer_entered_extra_margin WAIT_FOR reached_log_writer_ran_out_space';
--#
-- source: suite/innodb/t/log_writer_extra_margin.test:88
SET DEBUG_SYNC = 'now SIGNAL continue_log_writer_ran_out_space';
--#
-- source: suite/innodb/t/log_writer_extra_margin.test:152
SET DEBUG_SYNC = 'now WAIT_FOR reached_log_writer_exited_extra_margin';
--#
-- source: suite/innodb/t/log_writer_extra_margin.test:154
SET DEBUG_SYNC = 'now SIGNAL continue_log_writer_exited_extra_margin';
--#
-- source: suite/innodb/t/log_writer_extra_margin.test:181
UPDATE t SET b=2 WHERE a=1;
--#
-- source: suite/innodb/t/log_writer_threads.test:5
SET @old_innodb_log_writer_threads = @@innodb_log_writer_threads;
--#
-- source: suite/innodb/t/log_writer_threads.test:16
CREATE TABLE t1 (a CHAR(8));
--#
-- source: suite/innodb/t/log_writer_threads.test:22
SET DEBUG_SYNC = 'log_flushed_by_writer SIGNAL log_flushed';
--#
-- source: suite/innodb/t/log_writer_threads.test:24
INSERT INTO t1 (a) VALUES ('a');
--#
-- source: suite/innodb/t/log_writer_threads.test:26
SET DEBUG_SYNC = 'now WAIT_FOR log_flushed';
--#
-- source: suite/innodb/t/log_writer_threads.test:32
SET DEBUG_SYNC = 'log_flushed_by_self SIGNAL log_flushed';
--#
-- source: suite/innodb/t/log_writer_threads_default.test:7
SELECT @@log_bin;
--#
-- source: suite/innodb/t/log_writer_threads_default.test:9
SELECT @@innodb_log_writer_threads;
--#
-- source: suite/innodb/t/long_deadlock_cycle.test:7
CREATE TABLE t1 (id INT NOT NULL PRIMARY KEY) Engine=InnoDB;
--#
-- source: suite/innodb/t/long_deadlock_cycle.test:8
INSERT INTO t1 (id) VALUES (1),(2),(3),(4),(5);
--#
-- source: suite/innodb/t/long_deadlock_cycle.test:23
SELECT * FROM t1 WHERE id = 3 FOR UPDATE;
--#
-- source: suite/innodb/t/long_deadlock_cycle.test:31
SET DEBUG_SYNC = 'lock_wait_will_wait SIGNAL con4_will_wait';
--#
-- source: suite/innodb/t/long_deadlock_cycle.test:35
SET DEBUG_SYNC = 'now WAIT_FOR con4_will_wait';
--#
-- source: suite/innodb/t/long_deadlock_cycle.test:54
CREATE TABLE t2 (id INT NOT NULL PRIMARY KEY) Engine=InnoDB;
--#
-- source: suite/innodb/t/long_deadlock_cycle.test:55
INSERT INTO t2 (id) VALUES (1),(2),(3),(4),(5);
--#
-- source: suite/innodb/t/max_trx_id.test:26
CREATE TABLE t (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY, c INT NOT NULL, INDEX(c)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/max_trx_id.test:32
INSERT INTO t (a, c) VALUES (NULL, 0);
--#
-- source: suite/innodb/t/max_trx_id.test:36
INSERT INTO t (a, c) VALUES (-1, 0);
--#
-- source: suite/innodb/t/merge-subtrees.test:3
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 char(255), f3 char(255),
   f4 char(255), f5 char(255));
--#
-- source: suite/innodb/t/merge-subtrees.test:6
SHOW VARIABLES LIKE 'innodb_ddl_threads';
--#
-- source: suite/innodb/t/merge-subtrees.test:7
SHOW VARIABLES LIKE 'innodb_parallel_read_threads';
--#
-- source: suite/innodb/t/merge-subtrees.test:8
SET innodb_ddl_threads = 64;
--#
-- source: suite/innodb/t/merge-subtrees.test:9
SET innodb_parallel_read_threads = 75;
--#
-- source: suite/innodb/t/merge-subtrees.test:18
repeat('b', 255),
     repeat('c', 255),
     repeat('d', 255),
     repeat('e', 255)
  );
--#
-- source: suite/innodb/t/merge-subtrees.test:30
ALTER TABLE t1 ADD INDEX k1 (f2(255), f3(255), f4(255));
--#
-- source: suite/innodb/t/merge-subtrees.test:31
ALTER TABLE t1 DROP INDEX k1;
--#
-- source: suite/innodb/t/merge-subtrees.test:32
ALTER TABLE t1 ROW_FORMAT = COMPRESSED;
--#
-- source: suite/innodb/t/metadata_table_reference_count.test:1
SELECT COUNT>=0 FROM information_schema.innodb_metrics WHERE name='metadata_table_reference_count';
--#
-- source: suite/innodb/t/minrecflag.test:10
CREATE TABLE t1
(f1 int primary key,
 f2 char(255),
 f3 char(255),
 f4 char(255));
--#
-- source: suite/innodb/t/minrecflag.test:22
repeat('b', 255), repeat('c', 255));
--#
-- source: suite/innodb/t/minrecflag.test:32
ALTER TABLE t1 ADD INDEX k1(f2);
--#
-- source: suite/innodb/t/minrecflag.test:46
ALTER TABLE t1 ADD INDEX k2(f3);
--#
-- source: suite/innodb/t/missing_redologs.test:12
CREATE TABLE t1(
  a INT NOT NULL PRIMARY KEY,
  c CHAR(200),
  b BLOB,
  INDEX(b(10))) ENGINE=innodb ROW_FORMAT=compressed ENCRYPTION='Y';
--#
-- source: suite/innodb/t/missing_redologs.test:18
CREATE TABLE t2(
  a INT NOT NULL PRIMARY KEY,
  c CHAR(200),
  b BLOB,
  INDEX(b(10))) ENGINE=innodb ROW_FORMAT=compressed ENCRYPTION='Y';
--#
-- source: suite/innodb/t/missing_redologs.test:24
CREATE TABLE t3(
  a INT NOT NULL PRIMARY KEY,
  c CHAR(200),
  b BLOB,
  INDEX(b(10))) ENGINE=innodb ENCRYPTION='Y';
--#
-- source: suite/innodb/t/missing_redologs.test:30
CREATE TABLE t4(
  a INT NOT NULL PRIMARY KEY,
  c CHAR(200),
  b BLOB,
  INDEX(b(10))) ENGINE=innodb ENCRYPTION='Y';
--#
-- source: suite/innodb/t/missing_redologs.test:53
INSERT INTO t4 SELECT * FROM t1;
--#
-- source: suite/innodb/t/missing_redologs.test:62
UPDATE t1 SET c = REPEAT('secret3', 20);
--#
-- source: suite/innodb/t/missing_redologs.test:63
UPDATE t2 SET c = REPEAT('secret4', 20);
--#
-- source: suite/innodb/t/missing_redologs.test:64
UPDATE t3 set c = REPEAT('secret4', 20);
--#
-- source: suite/innodb/t/missing_redologs.test:65
UPDATE t4 set c = REPEAT('secret4', 20);
--#
-- source: suite/innodb/t/missing_redologs.test:66
INSERT INTO t1 (a,c,b) VALUES (21, REPEAT('secret5',20), REPEAT('secret6',6000));
--#
-- source: suite/innodb/t/missing_redologs.test:67
INSERT INTO t2 (a,c,b) VALUES (21, REPEAT('secret7',20), REPEAT('secret8',6000));
--#
-- source: suite/innodb/t/missing_redologs.test:68
INSERT into t3 (a,c,b) VALUES (21, REPEAT('secret9',20), REPEAT('secre10',6000));
--#
-- source: suite/innodb/t/missing_redologs.test:69
INSERT into t4 (a,c,b) VALUES (21, REPEAT('secre11',20), REPEAT('secre12',6000));
--#
-- source: suite/innodb/t/missing_redologs.test:87
drop TABLE t1,t2,t3,t4;
--#
-- source: suite/innodb/t/missing_tablespaces.test:10
CREATE DATABASE `..................................................`;
--#
-- source: suite/innodb/t/missing_tablespaces.test:11
USE `..................................................`;
--#
-- source: suite/innodb/t/missing_tablespaces.test:12
CREATE TABLE `..................................................` (id int) engine=innodb;
--#
-- source: suite/innodb/t/missing_tablespaces.test:24
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Failed to find tablespace for table `\.\.*`\.`\.\.*` in the cache.");
--#
-- source: suite/innodb/t/missing_tablespaces.test:28
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Cannot calculate statistics for table `\.\.*`\.`\.\.*` because the \.ibd file is missing");
--#
-- source: suite/innodb/t/missing_tablespaces.test:33
select * from `..................................................`;
--#
-- source: suite/innodb/t/missing_tablespaces.test:34
DROP TABLE `..................................................`;
--#
-- source: suite/innodb/t/missing_tablespaces.test:35
DROP DATABASE `..................................................`;
--#
-- source: suite/innodb/t/missing_tablespaces.test:42
create database `test#_1`;
--#
-- source: suite/innodb/t/missing_tablespaces.test:43
create table `test#_1`.t1(f1 int);
--#
-- source: suite/innodb/t/missing_tablespaces.test:44
insert into `test#_1`.t1 values(1);
--#
-- source: suite/innodb/t/missing_tablespaces.test:45
insert into `test#_1`.t1 select * from `test#_1`.t1;
--#
-- source: suite/innodb/t/missing_tablespaces.test:49
insert into `test#_1`.t1 values(2);
--#
-- source: suite/innodb/t/missing_tablespaces.test:51
drop table `test#_1`.t1;
--#
-- source: suite/innodb/t/missing_tablespaces.test:52
drop database `test#_1`;
--#
-- source: suite/innodb/t/monitor.test:12
select name, status from information_schema.innodb_metrics;
--#
-- source: suite/innodb/t/monitor.test:18
select name from information_schema.innodb_metrics where status!='enabled';
--#
-- source: suite/innodb/t/monitor.test:36
select name from information_schema.innodb_metrics where status!='disabled';
--#
-- source: suite/innodb/t/monitor.test:42
select name from information_schema.innodb_metrics where count!=0;
--#
-- source: suite/innodb/t/monitor.test:48
select name from information_schema.innodb_metrics
where status != IF(name like "%lock%", 'enabled', 'disabled');
--#
-- source: suite/innodb/t/monitor.test:55
select name, status from information_schema.innodb_metrics
where name like "%lock%";
--#
-- source: suite/innodb/t/monitor.test:86
select name from information_schema.innodb_metrics
where status != IF(name like "log%", 'enabled', 'disabled');
--#
-- source: suite/innodb/t/monitor.test:97
select name, status from information_schema.innodb_metrics
where name like "os%";
--#
-- source: suite/innodb/t/monitor.test:111
create table monitor_test(col int) engine = innodb;
--#
-- source: suite/innodb/t/monitor.test:112
drop table monitor_test;
--#
-- source: suite/innodb/t/monitor.test:126
select * from monitor_test;
--#
-- source: suite/innodb/t/monitor.test:129
select name, max_count, min_count, count,
	max_count_reset, min_count_reset, count_reset, status
from information_schema.innodb_metrics
where name = "metadata_table_handles_opened";
--#
-- source: suite/innodb/t/monitor.test:208
create table monitor_test(col int) engine = innodb stats_persistent=0;
--#
-- source: suite/innodb/t/monitor.test:222
create index idx on monitor_test(col);
--#
-- source: suite/innodb/t/monitor.test:224
select name, max_count, min_count, count,
	max_count_reset, min_count_reset, count_reset, status
from information_schema.innodb_metrics
where name = "metadata_table_handles_closed";
--#
-- source: suite/innodb/t/monitor.test:229
select name, max_count, min_count, count,
	max_count_reset, min_count_reset, count_reset, status
from information_schema.innodb_metrics
where name like "metadata%";
--#
-- source: suite/innodb/t/monitor.test:255
insert into monitor_test values(9);
--#
-- source: suite/innodb/t/monitor.test:262
select name, max_count, min_count, count,
	max_count_reset, min_count_reset, count_reset, status
from information_schema.innodb_metrics
where name like "trx_rollbacks" or name like "trx_active_transactions";
--#
-- source: suite/innodb/t/monitor.test:276
update monitor_test use index () set col = 10 where col = 9;
--#
-- source: suite/innodb/t/monitor.test:278
select name, max_count, min_count, count,
	max_count_reset, min_count_reset, count_reset, status
from information_schema.innodb_metrics
where name like "dml%";
--#
-- source: suite/innodb/t/monitor.test:283
delete from monitor_test;
--#
-- source: suite/innodb/t/monitor.test:300
insert into monitor_test values(1);
--#
-- source: suite/innodb/t/monitor.test:356
select name, max_count, min_count, count,
       max_count_reset, min_count_reset, count_reset, status
from information_schema.innodb_metrics
where name like "file_num_open_files";
--#
-- source: suite/innodb/t/monitor.test:366
create table monitor_test(a char(3), b int, c char(2),
primary key (a(1), c(1)), key(b)) engine = innodb;
--#
-- source: suite/innodb/t/monitor.test:369
insert into monitor_test values("13", 2, "aa");
--#
-- source: suite/innodb/t/monitor.test:371
select a from monitor_test where b < 1 for update;
--#
-- source: suite/innodb/t/monitor.test:375
select name, count from information_schema.innodb_metrics
where name like "icp%";
--#
-- source: suite/innodb/t/monitor.test:379
select a from monitor_test where b < 3 for update;
--#
-- source: suite/innodb/t/monitor.test:391
select 1 from `information_schema`.`INNODB_METRICS`
where case (1) when (1) then (AVG_COUNT_RESET) else (1) end;
--#
-- source: suite/innodb/t/monitor.test:410
SELECT NAME, COUNT FROM INFORMATION_SCHEMA.INNODB_METRICS WHERE NAME
LIKE 'buffer_page_written_index_leaf';
--#
-- source: suite/innodb/t/monitor.test:427
INSERT INTO t1 VALUES (5), (6), (7), (8);
--#
-- source: suite/innodb/t/monitor.test:440
INSERT INTO t1 VALUES (9), (10), (11), (12);
--#
-- source: suite/innodb/t/monitor_restart.test:11
CREATE TABLE t1(a INT PRIMARY KEY, b BLOB) STATS_PERSISTENT=0;
--#
-- source: suite/innodb/t/monitor_restart.test:24
SET @saved_ahi = @@global.innodb_adaptive_hash_index;
--#
-- source: suite/innodb/t/mtr_memo_size.test:6
CREATE TABLE J (
  pk integer auto_increment,
  col_int int,
  col_int_key int,
  col_varchar_10_character_set_utf8mb4 varchar(10) character set utf8mb4,
  col_varchar_10_character_set_utf8mb4_key varchar(10) character set utf8mb4,

  col_varchar_10_character_set_latin1 varchar(10) character set latin1,
  col_varchar_10_character_set_latin1_key varchar(10) character set latin1,
  col_varchar_255_character_set_utf8mb4 varchar(255) character set utf8mb4,
  col_varchar_255_character_set_utf8mb4_key varchar(255) character set
utf8mb4,
  col_varchar_255_character_set_latin1 varchar(255) character set latin1,
  col_varchar_255_character_set_latin1_key varchar(255) character set latin1,

  col_date date,
  col_date_key date,
  col_datetime datetime,
  col_datetime_key datetime,
  primary key(pk)
);
--#
-- source: suite/innodb/t/mtr_memo_size.test:28
CREATE TABLE L (
  pk integer auto_increment,
  col_int int,
  col_int_key int,
  col_varchar_10_character_set_utf8mb4 varchar(10) character set utf8mb4,
  col_varchar_10_character_set_utf8mb4_key varchar(10) character set utf8mb4,

  col_varchar_10_character_set_latin1 varchar(10) character set latin1,
  col_varchar_10_character_set_latin1_key varchar(10) character set latin1,
  col_varchar_255_character_set_utf8mb4 varchar(255) character set utf8mb4,
  col_varchar_255_character_set_utf8mb4_key varchar(255) character set
utf8mb4,
  col_varchar_255_character_set_latin1 varchar(255) character set latin1,
  col_varchar_255_character_set_latin1_key varchar(255) character set latin1,

  col_date date,
  col_date_key date,
  col_datetime datetime,
  col_datetime_key datetime,
  primary key(pk)
);
--#
-- source: suite/innodb/t/mtr_memo_size.test:50
CREATE TABLE P (
  pk integer auto_increment,
  col_int int,
  col_int_key int,
  col_varchar_10_character_set_utf8mb4 varchar(10) character set utf8mb4,
  col_varchar_10_character_set_utf8mb4_key varchar(10) character set utf8mb4,

  col_varchar_10_character_set_latin1 varchar(10) character set latin1,
  col_varchar_10_character_set_latin1_key varchar(10) character set latin1,
  col_varchar_255_character_set_utf8mb4 varchar(255) character set utf8mb4,
  col_varchar_255_character_set_utf8mb4_key varchar(255) character set
utf8mb4,
  col_varchar_255_character_set_latin1 varchar(255) character set latin1,
  col_varchar_255_character_set_latin1_key varchar(255) character set latin1,

  col_date date,
  col_date_key date,
  col_datetime datetime,
  col_datetime_key datetime,
  primary key(pk)
);
--#
-- source: suite/innodb/t/mtr_memo_size.test:253
SET SESSION big_tables = ON;
--#
-- source: suite/innodb/t/mtr_memo_size.test:255
SELECT
  table2.col_varchar_255_character_set_utf8mb4_key AS field1,
  table1.col_int_key AS field2,
  table2.col_int_key AS field3,
  MAX(table1.col_int) AS field4
FROM
  P AS table1
  LEFT OUTER JOIN J AS table2 ON table1.pk = table2.pk
  LEFT JOIN L AS table3 ON table2.col_varchar_255_character_set_utf8mb4_key =
table3.col_varchar_255_character_set_latin1
WHERE
  table1.col_varchar_10_character_set_utf8mb4_key NOT LIKE ('a%')
  OR table1.col_varchar_255_character_set_utf8mb4_key > 'e'
  AND table1.col_varchar_255_character_set_utf8mb4_key <= 'S'
  AND table1.col_varchar_255_character_set_utf8mb4_key >= '9'
  AND table1.col_varchar_255_character_set_utf8mb4_key < 'z'
  OR table1.col_int_key != 10
  AND table1.col_int_key >= 80
  AND table1.col_int_key < (80 + 5)
  OR table1.col_int_key BETWEEN 7
  AND (7 + 1)
  OR table1.col_int_key >= 16
  AND table1.col_int_key <= (16 + 20)
  OR table1.col_int_key >= 28
  AND table1.col_int_key <= (28 + 1)
  OR table1.col_varchar_255_character_set_utf8mb4_key LIKE ('Connecticut')
  AND table1.pk IS NULL
  AND table1.pk < table2.col_int_key
GROUP BY
  field1,
  field2,
  field3
ORDER BY
  field1,
  field2,
  field3,
  field4 ASC;
--#
-- source: suite/innodb/t/mtr_memo_size.test:293
DROP TABLE J;
--#
-- source: suite/innodb/t/mtr_memo_size.test:294
DROP TABLE L;
--#
-- source: suite/innodb/t/mtr_memo_size.test:295
DROP TABLE P;
--#
-- source: suite/innodb/t/multi_value_basic.test:9
CREATE TABLE t1 (id INT UNSIGNED NOT NULL, arr JSON NOT NULL, PRIMARY KEY (id));
--#
-- source: suite/innodb/t/multi_value_basic.test:24
CREATE TABLE t1 (id INT NOT NULL KEY AUTO_INCREMENT, f1 JSON);
--#
-- source: suite/innodb/t/multi_value_basic.test:26
INSERT INTO t1(f1) VALUES(CAST('[1333,1321]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_basic.test:34
INSERT INTO t1(f1) VALUES(CAST('["13.33","13.21"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_basic.test:44
INSERT INTO t1 VALUES ('["foobar"]');
--#
-- source: suite/innodb/t/multi_value_basic.test:55
UPDATE t1 SET f1 = NULL;
--#
-- source: suite/innodb/t/multi_value_basic.test:58
SELECT * FROM t1 WHERE f1 IS NULL;
--#
-- source: suite/innodb/t/multi_value_basic.test:59
UPDATE t1 SET f1 = CAST('["13.33","13.21"]' AS JSON);
--#
-- source: suite/innodb/t/multi_value_basic.test:65
UPDATE t1 SET f1 = CAST('["12.34","56.78"]' AS JSON);
--#
-- source: suite/innodb/t/multi_value_basic.test:71
UPDATE t1 SET f1 = CAST('["43.21","98.76", "76.54"]' AS JSON);
--#
-- source: suite/innodb/t/multi_value_basic.test:87
UPDATE t1 SET j = CAST('["HelloMySQL"]' AS JSON);
--#
-- source: suite/innodb/t/multi_value_basic.test:96
INSERT INTO t1 VALUES('[1,2,3]'), ('[]'), (NULL);
--#
-- source: suite/innodb/t/multi_value_basic.test:98
UPDATE t1 SET j = '[]' WHERE j IS NULL;
--#
-- source: suite/innodb/t/multi_value_basic.test:102
UPDATE t1 SET j = NULL;
--#
-- source: suite/innodb/t/multi_value_basic.test:114
ALTER TABLE t1 DROP INDEX mv_idx_binary ;
--#
-- source: suite/innodb/t/multi_value_basic.test:127
INSERT INTO t1(j3) VALUES(CAST('[ "foobar", "HelloWorld", "MySQL", "1234" ]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_basic.test:128
INSERT INTO t1(j3) VALUES(CAST('[ "Hello", "World", "InnoDB", "56" ]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_basic.test:137
INSERT INTO t1 VALUES('{"id":1}');
--#
-- source: suite/innodb/t/multi_value_basic.test:138
INSERT INTO t1 VALUES('{"group":2}');
--#
-- source: suite/innodb/t/multi_value_basic.test:146
CREATE TABLE t1(j JSON);
--#
-- source: suite/innodb/t/multi_value_basic.test:148
INSERT INTO t1 VALUES('[]'), ('null');
--#
-- source: suite/innodb/t/multi_value_basic.test:160
INSERT INTO t1 VALUES ('[]'), ('[6,2]'), ('[]'), ('[1,4]'), ('[5]');
--#
-- source: suite/innodb/t/multi_value_basic.test:201
INSERT INTO t1(f1) VALUES(CAST('["abc", "abc "]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_basic.test:209
UPDATE t1 SET f1 = CAST('["def"]' AS JSON);
--#
-- source: suite/innodb/t/multi_value_basic.test:238
INSERT INTO t1 VALUES(2, CAST('[10]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_basic.test:242
INSERT INTO t1 VALUES(3, CAST('[10]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_basic.test:306
INSERT INTO t1 ( j4 ) VALUES( JSON_OBJECT( 'key1' , CAST( '2019-11-27 03:43:53' AS DATETIME)) );
--#
-- source: suite/innodb/t/multi_value_basic.test:308
DELETE FROM t1 WHERE ( JSON_OVERLAPS( JSON_OBJECT( 'key1' , CAST(null AS JSON)) , j1 -> '$[*]' ) ) XOR ( JSON_CONTAINS( j5 -> '$[*]' , JSON_OBJECT('key1' , CAST(CONCAT( '[ 1, 2, 3, ' , null, ', 5 ]' ) AS JSON)) ) );
--#
-- source: suite/innodb/t/multi_value_basic.test:311
UPDATE t1 SET j4 = '["foobar", "HelloWorld", "MySQL", "1234" ]' WHERE NOT ('');
--#
-- source: suite/innodb/t/multi_value_basic.test:328
ALTER TABLE t1 DROP INDEX mv_idx_decimal;
--#
-- source: suite/innodb/t/multi_value_basic.test:331
ALTER TABLE t1 DROP INDEX mv_idx_unsigned;
--#
-- source: suite/innodb/t/multi_value_basic.test:345
SET autocommit=0 ;
--#
-- source: suite/innodb/t/multi_value_basic.test:346
SET SESSION sql_mode ='' ;
--#
-- source: suite/innodb/t/multi_value_basic.test:347
DELETE FROM t1 WHERE 0 ;
--#
-- source: suite/innodb/t/multi_value_basic.test:348
INSERT INTO t1 SELECT * FROM t1  GROUP BY j2 ;
--#
-- source: suite/innodb/t/multi_value_basic.test:349
INSERT INTO t1 ( j4 ) VALUES( JSON_OBJECT( 'key1' , CAST( '2007-08-18' AS DATE)) ) ;
--#
-- source: suite/innodb/t/multi_value_basic.test:354
EXPLAIN DELETE FROM t1 ;
--#
-- source: suite/innodb/t/multi_value_basic.test:356
ALTER TABLE t1 RENAME KEY mv_idx_signed to new_idx_1 ;
--#
-- source: suite/innodb/t/multi_value_basic.test:357
ALTER TABLE t1 RENAME KEY new_idx_1 to mv_idx_signed ;
--#
-- source: suite/innodb/t/multi_value_basic.test:358
UPDATE t1  SET j5 = JSON_OBJECT( 'key1' , true) WHERE ( 1 ) AND ( 0 ) XOR ( '' ) ;
--#
-- source: suite/innodb/t/multi_value_basic.test:359
ALTER TABLE t1 DROP INDEX mv_idx_datetime ;
--#
-- source: suite/innodb/t/multi_value_basic.test:360
ALTER TABLE t1 ADD COLUMN extra JSON ;
--#
-- source: suite/innodb/t/multi_value_basic.test:361
UPDATE t1 SET extra = j1 ;
--#
-- source: suite/innodb/t/multi_value_basic.test:362
ALTER TABLE t1 DROP INDEX mv_idx_date ;
--#
-- source: suite/innodb/t/multi_value_basic.test:364
DELETE FROM t1 ;
--#
-- source: suite/innodb/t/multi_value_basic.test:365
EXPLAIN UPDATE t1 IGNORE KEY FOR JOIN ( mv_idx_decimal ) SET j4 = JSON_OBJECT( 'key1' , CAST( '12:58:44' AS TIME)) WHERE ( 1 ) OR ( '' ) ;
--#
-- source: suite/innodb/t/multi_value_basic.test:366
INSERT INTO t1 SELECT * FROM t1  GROUP BY j2 ORDER BY j6 DESC ;
--#
-- source: suite/innodb/t/multi_value_basic.test:367
UPDATE t1 USE INDEX FOR ORDER BY ( mv_idx_char , mv_idx_unsigned , mv_idx_binary ) SET j5 = JSON_ARRAY(CAST(-69.56 AS DECIMAL (10,3)), CAST(PI() AS DECIMAL(10,5)), 1947.95) WHERE 1 ;
--#
-- source: suite/innodb/t/multi_value_basic.test:368
INSERT INTO t1 ( j2 ) VALUES( JSON_OBJECT( 'key1' , 'to' ) ) ;
--#
-- source: suite/innodb/t/multi_value_basic.test:369
ALTER TABLE t1 DROP INDEX mv_idx_decimal ;
--#
-- source: suite/innodb/t/multi_value_basic.test:370
EXPLAIN SELECT * FROM t1  WHERE 0  ORDER BY j6 ;
--#
-- source: suite/innodb/t/multi_value_basic.test:372
UPDATE t1  SET j1 = CAST( '[ -1 , 10, 7, 6, -999 ]' AS JSON ) WHERE 0 ;
--#
-- source: suite/innodb/t/multi_value_basic.test:373
DELETE FROM t1 WHERE NOT ( '' ) ;
--#
-- source: suite/innodb/t/multi_value_basic.test:374
ALTER TABLE t1 RENAME KEY mv_idx_binary to new_idx_1 ;
--#
-- source: suite/innodb/t/multi_value_basic.test:375
ALTER TABLE t1 RENAME KEY new_idx_1 to mv_idx_binary ;
--#
-- source: suite/innodb/t/multi_value_basic.test:376
EXPLAIN INSERT INTO t1 ( j3 ) VALUES( JSON_OBJECT( 'key1' , CAST(null AS JSON)) ) ;
--#
-- source: suite/innodb/t/multi_value_basic.test:380
INSERT INTO t1 ( j4 ) VALUES( JSON_OBJECT() ) ;
--#
-- source: suite/innodb/t/multi_value_basic.test:383
EXPLAIN DELETE FROM t1 WHERE '' ;
--#
-- source: suite/innodb/t/multi_value_basic.test:386
UPDATE t1  SET j5 = '[7, 5, 1, -56, -45]' WHERE 0 ;
--#
-- source: suite/innodb/t/multi_value_basic.test:387
ALTER TABLE t1 DROP INDEX mv_idx_time ;
--#
-- source: suite/innodb/t/multi_value_basic.test:390
INSERT INTO t1 ( j4 ) VALUES( JSON_OBJECT( 'key1' , CAST( '1978-09-05 12:08:06' AS DATETIME)) ) ;
--#
-- source: suite/innodb/t/multi_value_basic.test:394
UPDATE t1  SET j3 = JSON_OBJECT( 'key1' , 3 ) WHERE ( '' ) XOR ( 1 ) OR ( 0 ) ;
--#
-- source: suite/innodb/t/multi_value_basic.test:400
SET SESSION sql_mode = default;
--#
-- source: suite/innodb/t/multi_value_basic.test:407
SET SESSION sql_mode ='';
--#
-- source: suite/innodb/t/multi_value_basic.test:412
INSERT INTO t1 SELECT * FROM t1 FORCE KEY FOR JOIN ( mv_idx_decimal , mv_idx_char );
--#
-- source: suite/innodb/t/multi_value_basic.test:413
SELECT * FROM t1 IGNORE INDEX FOR ORDER BY ( mv_idx_date , mv_idx_binary ) WHERE ( 0 ) XOR ( 1 ) GROUP BY j5 ORDER BY j3;
--#
-- source: suite/innodb/t/multi_value_basic.test:414
ALTER TABLE t1 DROP INDEX mv_idx_time;
--#
-- source: suite/innodb/t/multi_value_basic.test:417
SELECT * FROM t1  WHERE 0;
--#
-- source: suite/innodb/t/multi_value_basic.test:420
INSERT INTO t1 SELECT * FROM t1  GROUP BY j3 ORDER BY j7;
--#
-- source: suite/innodb/t/multi_value_basic.test:422
ALTER TABLE t1 ADD COLUMN extra JSON;
--#
-- source: suite/innodb/t/multi_value_basic.test:423
UPDATE t1 SET extra = j5;
--#
-- source: suite/innodb/t/multi_value_basic.test:424
ALTER TABLE t1 DROP INDEX mv_idx_datetime;
--#
-- source: suite/innodb/t/multi_value_basic.test:425
ALTER TABLE t1 DROP COLUMN j5;
--#
-- source: suite/innodb/t/multi_value_basic.test:426
ALTER TABLE t1 CHANGE COLUMN extra j5 JSON;
--#
-- source: suite/innodb/t/multi_value_basic.test:427
DELETE FROM t1 WHERE '';
--#
-- source: suite/innodb/t/multi_value_basic.test:428
INSERT INTO t1 ( j1 ) VALUES( JSON_OBJECT( 'key1' , CAST( '00:52:03' AS TIME)) );
--#
-- source: suite/innodb/t/multi_value_basic.test:431
ALTER TABLE t1 DROP INDEX mv_idx_date;
--#
-- source: suite/innodb/t/multi_value_basic.test:432
SELECT id, j1, j2, j3, j4 FROM t1;
--#
-- source: suite/innodb/t/multi_value_basic.test:467
UPDATE t1  SET j2 = JSON_OBJECT( 'key1' , 1772955722 ) WHERE ( JSON_OVERLAPS( j7 -> '$[*]' , '[ ]' ) ) XOR ( 1 );
--#
-- source: suite/innodb/t/multi_value_basic.test:469
INSERT INTO t1 SELECT * FROM t1  WHERE JSON_CONTAINS( JSON_ARRAY(-10,100,65,JSON_ARRAY(-101,25,12,0)) , j6 -> '$[*]' )   LIMIT 55;
--#
-- source: suite/innodb/t/multi_value_basic.test:471
INSERT INTO t1 SELECT * FROM t1  GROUP BY j8;
--#
-- source: suite/innodb/t/multi_value_basic.test:473
DELETE FROM t1 WHERE ( 0 ) XOR ( 1 ) AND ( JSON_CONTAINS( '[45, 61, 54, 0]' , j3 -> '$[*]' ) );
--#
-- source: suite/innodb/t/multi_value_basic.test:477
UPDATE t1  SET j3 = '["foobar", "HelloWorld", "MySQL", "1234" ]' WHERE JSON_OVERLAPS( JSON_ARRAY(DATE(NOW()), CAST( '2018-01-01' AS DATE), CAST( '0000-00-00' AS DATE)) , j7 -> '$[*]' );
--#
-- source: suite/innodb/t/multi_value_basic.test:481
SELECT * FROM t1 LIMIT 73;
--#
-- source: suite/innodb/t/multi_value_basic.test:485
INSERT INTO t1 SELECT * FROM t1 USE KEY FOR GROUP BY ( mv_idx_unsigned , mv_idx_signed ) GROUP BY j3 ORDER BY j1;
--#
-- source: suite/innodb/t/multi_value_basic.test:487
SELECT * FROM t1 IGNORE INDEX  ( mv_idx_datetime , mv_idx_char ) WHERE JSON_CONTAINS( j5 -> '$[*]' , JSON_OBJECT( 'key1' , CAST( '1981-06-09' AS DATE)) );
--#
-- source: suite/innodb/t/multi_value_basic.test:489
SELECT * FROM t1  WHERE JSON_OVERLAPS( j4 -> '$[*]' , JSON_ARRAY(CAST(-69.56 AS DECIMAL (10,3)), CAST(PI() AS DECIMAL(10,5)), 1947.95) ) GROUP BY j8;
--#
-- source: suite/innodb/t/multi_value_basic.test:506
INSERT INTO t1 VALUES ('[]'), ('null');
--#
-- source: suite/innodb/t/multi_value_basic.test:518
INSERT INTO t1(f1) VALUES(NULL);
--#
-- source: suite/innodb/t/multi_value_basic.test:529
UPDATE t1 SET f1 = CAST('["12.34", "56.78"]' AS JSON);
--#
-- source: suite/innodb/t/multi_value_basic.test:552
UPDATE t1 SET f1 = CAST('["13.33", "13.21"]' AS JSON);
--#
-- source: suite/innodb/t/multi_value_basic.test:569
INSERT INTO t1( j1 ) VALUES( CAST( '[ 0, -1, 9, -4 ]' AS JSON ) );
--#
-- source: suite/innodb/t/multi_value_basic.test:573
SELECT j1, j2, j3 FROM t1;
--#
-- source: suite/innodb/t/multi_value_basic.test:587
INSERT INTO t1 VALUES(1, CAST('["HelloWorld", "Hello"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_basic.test:588
INSERT INTO t1 VALUES(2, CAST('["HelloMySQL", "Hello"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_basic.test:596
INSERT INTO t1 VALUES(1, CAST('["HelloMySQL", "Hello"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_basic.test:622
UPDATE t1 SET j = CAST('["Helloworld", "Hello"]' AS JSON);
--#
-- source: suite/innodb/t/multi_value_basic.test:629
UPDATE t1 SET j = CAST('["Helloworld", "Hello", "World", "MySQL"]' AS JSON);
--#
-- source: suite/innodb/t/multi_value_basic.test:636
INSERT INTO t1 VALUES(3, CAST('["HelloInnoDB", "Hello", "MySQL", "hello"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_basic.test:666
INSERT INTO t1 VALUES(3, CAST('["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_basic.test:668
UPDATE t1 SET j = CAST('["a", "B", "C", "d", "E", "F", "g", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X"]' AS JSON);
--#
-- source: suite/innodb/t/multi_value_basic.test:709
UPDATE t1 SET j = CAST('["HelloMySQL", "Hello", "hello", "mysql"]' AS JSON);
--#
-- source: suite/innodb/t/multi_value_basic.test:724
UPDATE t1 SET j = CAST('["HelloMySQL", "Hello", "hello", "mysql", "MySQL"]' AS JSON);
--#
-- source: suite/innodb/t/multi_value_basic.test:727
UPDATE t1 SET j = CAST('["HelloMySQL", "Hello", "hello", "mySQL", "MYSQL"]' AS JSON);
--#
-- source: suite/innodb/t/multi_value_basic.test:733
UPDATE t1 SET j = CAST('["HelloMySQL", "Hello"]' AS JSON);
--#
-- source: suite/innodb/t/multi_value_basic.test:760
UPDATE t1 SET i = 3 WHERE i = 2;
--#
-- source: suite/innodb/t/multi_value_basic.test:770
CREATE VIEW vv AS SELECT t1.* FROM t1 STRAIGHT_JOIN (SELECT 1) AS dt;
--#
-- source: suite/innodb/t/multi_value_basic.test:771
EXPLAIN UPDATE vv SET i = 3 WHERE i = 4;
--#
-- source: suite/innodb/t/multi_value_basic.test:772
UPDATE vv SET i = 3 WHERE i = 4;
--#
-- source: suite/innodb/t/multi_value_basic.test:773
UPDATE vv SET i = 4 WHERE i = 3;
--#
-- source: suite/innodb/t/multi_value_basic.test:775
DROP VIEW vv;
--#
-- source: suite/innodb/t/multi_value_basic.test:778
UPDATE t1 SET i = 5 WHERE i = 4;
--#
-- source: suite/innodb/t/multi_value_basic.test:813
INSERT INTO t1 VALUES(1, 1, 1, CAST('["HelloWorld", "Hello"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_basic.test:815
UPDATE t1 SET b = 2;
--#
-- source: suite/innodb/t/multi_value_basic.test:819
UPDATE t1 SET a = 2;
--#
-- source: suite/innodb/t/multi_value_basic.test:884
INSERT INTO t1 values (1000,  CONCAT('[""]'));
--#
-- source: suite/innodb/t/multi_value_basic.test:890
INSERT INTO t1 VALUES(10,'[4, 5, 6]'), (1, '[1, 2, 3]'), (5, '[3, 4, 5]'), (8, '[4, 14, 24]');
--#
-- source: suite/innodb/t/multi_value_basic.test:917
INSERT INTO t values (1, 2, '{"val":[1,2,3,4,5]}'), (2, 1, '{"val":[2,3,4,5]}'), (3, 2, '{"val":[2,3,4,5]}'), (4, NULL, '{"val":[3,4,5]}'), (5, 2, '{"val":[4,5]}');
--#
-- source: suite/innodb/t/multi_value_basic.test:921
EXPLAIN SELECT COUNT(*) FROM t WHERE id = '1';
--#
-- source: suite/innodb/t/multi_value_basic.test:922
SELECT COUNT(*) FROM t WHERE id = '1';
--#
-- source: suite/innodb/t/multi_value_basic.test:924
EXPLAIN SELECT COUNT(*) FROM t FORCE INDEX (mv_id) WHERE id = '1';
--#
-- source: suite/innodb/t/multi_value_basic.test:925
SELECT COUNT(*) FROM t FORCE INDEX (mv_id) WHERE id = '1';
--#
-- source: suite/innodb/t/multi_value_basic.test:927
EXPLAIN SELECT COUNT(*) FROM t FORCE INDEX (mv_doc_id) WHERE doc_id = '2';
--#
-- source: suite/innodb/t/multi_value_basic.test:928
SELECT COUNT(*) FROM t FORCE INDEX (mv_doc_id) WHERE doc_id = '2';
--#
-- source: suite/innodb/t/multi_value_basic.test:930
EXPLAIN SELECT COUNT(*) FROM t FORCE INDEX (mv_doc_id) WHERE doc_id = '2' OR doc_id IS NULL;
--#
-- source: suite/innodb/t/multi_value_basic.test:931
SELECT COUNT(*) FROM t FORCE INDEX (mv_doc_id) WHERE doc_id = '2' OR doc_id IS NULL;
--#
-- source: suite/innodb/t/multi_value_basic.test:933
EXPLAIN SELECT * FROM t WHERE id = '1';
--#
-- source: suite/innodb/t/multi_value_basic.test:934
SELECT * FROM t WHERE id = '1';
--#
-- source: suite/innodb/t/multi_value_basic.test:936
EXPLAIN SELECT * FROM t FORCE INDEX (mv_id) WHERE id = '1';
--#
-- source: suite/innodb/t/multi_value_basic.test:937
SELECT * FROM t FORCE INDEX (mv_id) WHERE id = '1';
--#
-- source: suite/innodb/t/multi_value_basic.test:939
EXPLAIN SELECT * FROM t FORCE INDEX (mv_doc_id) WHERE doc_id = '2';
--#
-- source: suite/innodb/t/multi_value_basic.test:940
SELECT * FROM t FORCE INDEX (mv_doc_id) WHERE doc_id = '2';
--#
-- source: suite/innodb/t/multi_value_basic.test:942
EXPLAIN SELECT * FROM t FORCE INDEX (mv_doc_id) WHERE doc_id = '2' OR doc_id IS NULL;
--#
-- source: suite/innodb/t/multi_value_basic.test:946
SELECT * FROM t FORCE INDEX (mv_doc_id) WHERE doc_id = '2' OR doc_id IS NULL;
--#
-- source: suite/innodb/t/multi_value_basic.test:948
EXPLAIN SELECT * FROM t WHERE doc_id is NOT NULL;
--#
-- source: suite/innodb/t/multi_value_basic.test:949
SELECT * FROM t WHERE doc_id is NOT NULL;
--#
-- source: suite/innodb/t/multi_value_basic.test:951
EXPLAIN SELECT * FROM t FORCE INDEX (mv_doc_id) WHERE doc_id is NOT NULL;
--#
-- source: suite/innodb/t/multi_value_basic.test:953
SELECT * FROM t FORCE INDEX (mv_doc_id) WHERE doc_id is NOT NULL;
--#
-- source: suite/innodb/t/multi_value_basic.test:955
EXPLAIN SELECT * FROM t FORCE INDEX (mv_doc_id) WHERE doc_id <> 0;
--#
-- source: suite/innodb/t/multi_value_basic.test:957
SELECT * FROM t FORCE INDEX (mv_doc_id) WHERE doc_id <> 0;
--#
-- source: suite/innodb/t/multi_value_basic.test:959
EXPLAIN SELECT * FROM t FORCE INDEX (mv_doc_id) WHERE doc_id > 0;
--#
-- source: suite/innodb/t/multi_value_basic.test:961
SELECT * FROM t FORCE INDEX (mv_doc_id) WHERE doc_id > 0;
--#
-- source: suite/innodb/t/multi_value_basic.test:963
EXPLAIN SELECT * FROM t FORCE INDEX (mv_doc_id) WHERE doc_id < 2 OR doc_id IS NULL;
--#
-- source: suite/innodb/t/multi_value_basic.test:965
SELECT * FROM t FORCE INDEX (mv_doc_id) WHERE doc_id < 2 OR doc_id IS NULL;
--#
-- source: suite/innodb/t/multi_value_basic.test:967
EXPLAIN SELECT * FROM t FORCE INDEX (mv_doc_id) WHERE doc_id >= 1 AND doc_id < 2;
--#
-- source: suite/innodb/t/multi_value_basic.test:968
SELECT * FROM t FORCE INDEX (mv_doc_id) WHERE doc_id >= 1 AND doc_id < 2;
--#
-- source: suite/innodb/t/multi_value_basic.test:976
CREATE TABLE t1 (id BIGINT NOT NULL AUTO_INCREMENT, data JSON,PRIMARY KEY (id));
--#
-- source: suite/innodb/t/multi_value_basic.test:981
INSERT INTO t1 (data) VALUES ('{\"idArray\":[1]}');
--#
-- source: suite/innodb/t/multi_value_basic.test:982
INSERT INTO t1 (data) VALUES ('{\"parentID\":1,\"idArray\":[1]}');
--#
-- source: suite/innodb/t/multi_value_basic.test:987
CREATE TABLE t1 (id BIGINT NOT NULL , PRIMARY KEY (id));
--#
-- source: suite/innodb/t/multi_value_basic.test:988
CREATE TABLE t2(data JSON,child_id bigint GENERATED ALWAYS AS (data->'$.parentID') STORED,key(child_id));
--#
-- source: suite/innodb/t/multi_value_basic.test:990
ALTER TABLE t2 ADD CONSTRAINT fk_t1_parent FOREIGN KEY (child_id) REFERENCES t1 (id) ON DELETE CASCADE;
--#
-- source: suite/innodb/t/multi_value_basic.test:992
INSERT INTO t2 (data) VALUES ('{\"parentID\":1,\"idArray\":[1]}');
--#
-- source: suite/innodb/t/multi_value_debug.test:12
set debug = '+d, row_ins_sec_index_entry_lock_wait';
--#
-- source: suite/innodb/t/multi_value_debug.test:13
INSERT INTO t1(f1) VALUES(CAST('["11.11", "22.22", "33.33", "44.44", "55.55", "66.66", "77.77", "88.88", "99.99"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:30
INSERT INTO t1(f1) VALUES(CAST('["15.67","18.55"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:42
set debug = '+d, row_upd_sec_index_entry_lock_wait';
--#
-- source: suite/innodb/t/multi_value_debug.test:56
INSERT INTO t1(f1) VALUES(CAST('["13.33","13.21","13.45"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:57
INSERT INTO t1(f1) VALUES(CAST('["15.67","18.55","19.32"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:59
set debug = '-d, row_upd_sec_index_entry_lock_wait';
--#
-- source: suite/innodb/t/multi_value_debug.test:60
set debug = '+d, delete_one_multi_sec_index_entry_lock_wait';
--#
-- source: suite/innodb/t/multi_value_debug.test:117
set debug = '-d, delete_one_multi_sec_index_entry_lock_wait';
--#
-- source: suite/innodb/t/multi_value_debug.test:167
set debug = '-d, row_ins_sec_index_entry_lock_wait';
--#
-- source: suite/innodb/t/multi_value_debug.test:181
CREATE TABLE t1(id INT NOT NULL PRIMARY KEY AUTO_INCREMENT, f1 JSON);
--#
-- source: suite/innodb/t/multi_value_debug.test:183
INSERT INTO t1(f1) VALUES (CAST('[1,3]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:184
INSERT INTO t1(f1) VALUES (CAST('[1,3,9,8]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:185
INSERT INTO t1(f1) VALUES (CAST('[1,3,9,8,10,11,20,30]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:187
SET DEBUG='+d, ddl_add_multi_value';
--#
-- source: suite/innodb/t/multi_value_debug.test:195
SET DEBUG='-d, ddl_add_multi_value';
--#
-- source: suite/innodb/t/multi_value_debug.test:205
INSERT INTO t1 VALUES ('["test"]'), ('[]'), ('null');
--#
-- source: suite/innodb/t/multi_value_debug.test:213
SET DEBUG_SYNC='innodb_commit_inplace_alter_table_enter SIGNAL rolling_back WAIT_FOR drop_created';
--#
-- source: suite/innodb/t/multi_value_debug.test:217
SET DEBUG_SYNC='now WAIT_FOR rolling_back';
--#
-- source: suite/innodb/t/multi_value_debug.test:218
SET DEBUG_SYNC='row_search_for_mysql_before_return SIGNAL scanning WAIT_FOR continue_scan';
--#
-- source: suite/innodb/t/multi_value_debug.test:222
SET DEBUG_SYNC='now WAIT_FOR scanning';
--#
-- source: suite/innodb/t/multi_value_debug.test:223
SET DEBUG_SYNC='now SIGNAL drop_created';
--#
-- source: suite/innodb/t/multi_value_debug.test:230
SET DEBUG_SYNC='now SIGNAL continue_scan';
--#
-- source: suite/innodb/t/multi_value_debug.test:240
INSERT INTO t1 VALUES ('["Hello"]');
--#
-- source: suite/innodb/t/multi_value_debug.test:291
INSERT INTO t1 VALUES(1, CAST('["HelloWorld", "Hello"]' AS JSON), CAST('["HelloWorld", "Hello"]' AS JSON), CAST('["HelloWorld", "Hello"]' AS JSON), CAST('["HelloWorld", "Hello"]' AS JSON), CAST('["HelloWorld", "Hello"]' AS JSON), CAST('["HelloWorld", "Hello"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:296
INSERT INTO t1 VALUES(1, CAST('["Helloworl", "hell"]' AS JSON), CAST('["Helloworl", "hell"]' AS JSON), CAST('["helloworl", "hell"]' AS JSON), CAST('["helloworl", "hell"]' AS JSON), CAST('["helloworl", "well"]' AS JSON), CAST('["helloworl", "hell"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:327
INSERT INTO t1 VALUES(1, CAST('["90"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:331
INSERT INTO t1 VALUES(2, CAST('["100"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:335
SET DEBUG_SYNC='lock_rec_convert_impl_to_expl SIGNAL converting WAIT_FOR go';
--#
-- source: suite/innodb/t/multi_value_debug.test:339
SET DEBUG_SYNC='now WAIT_FOR converting';
--#
-- source: suite/innodb/t/multi_value_debug.test:349
SET DEBUG_SYNC='row_update_for_mysql_error SIGNAL del_fail WAIT_FOR delete_go';
--#
-- source: suite/innodb/t/multi_value_debug.test:353
SET DEBUG_SYNC='now WAIT_FOR del_fail';
--#
-- source: suite/innodb/t/multi_value_debug.test:355
INSERT INTO t1 VALUES(4, CAST('["100"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:356
SET DEBUG_SYNC='now SIGNAL delete_go';
--#
-- source: suite/innodb/t/multi_value_debug.test:383
INSERT INTO t1 (a,b,f) VALUES(1, 1, '["foobar"]');
--#
-- source: suite/innodb/t/multi_value_debug.test:387
CREATE TABLE t0 (a INT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/multi_value_debug.test:392
UPDATE t1 SET f = NULL;
--#
-- source: suite/innodb/t/multi_value_debug.test:394
ALTER TABLE t1 DROP INDEX mv_idx_binary, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/multi_value_debug.test:421
CREATE TABLE t1(a INT PRIMARY KEY, b INT, f1 JSON) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/multi_value_debug.test:424
INSERT INTO t1 VALUES(1, 1, CAST('["1111", "2222"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:425
INSERT INTO t1 VALUES(2, 2, CAST('["11111", "2222", "22222", "3333"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:426
INSERT INTO t1 VALUES(3, 3, CAST('["1111", "2222", "22222", "3333", "444"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:427
INSERT INTO t1 VALUES(4, 4, CAST('["22222", "3333", "444", "5555"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:429
SET DEBUG_SYNC='row_log_table_apply1_before SIGNAL before_apply WAIT_FOR apply';
--#
-- source: suite/innodb/t/multi_value_debug.test:436
SET DEBUG_SYNC='now WAIT_FOR before_apply';
--#
-- source: suite/innodb/t/multi_value_debug.test:437
INSERT INTO t1 VALUES(5, 5, CAST('["2222", "5555"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:439
INSERT INTO t1 VALUES(6, 6, CAST('["1111", "444"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:440
UPDATE t1 SET f1 = CAST('["11111", "2222"]' AS JSON) WHERE a = 1;
--#
-- source: suite/innodb/t/multi_value_debug.test:441
UPDATE t1 SET f1 = CAST('["11111", "22222", "33333", "44444"]' AS JSON) WHERE a = 3;
--#
-- source: suite/innodb/t/multi_value_debug.test:442
UPDATE t1 SET f1 = CAST('["2222", "5555", "6666"]' AS JSON) WHERE a = 5;
--#
-- source: suite/innodb/t/multi_value_debug.test:443
SET DEBUG_SYNC='now SIGNAL apply';
--#
-- source: suite/innodb/t/multi_value_debug.test:460
SET DEBUG_SYNC='row_log_table_apply1_before SIGNAL before_apply_1 WAIT_FOR apply_1';
--#
-- source: suite/innodb/t/multi_value_debug.test:464
SET DEBUG_SYNC='now WAIT_FOR before_apply_1';
--#
-- source: suite/innodb/t/multi_value_debug.test:465
INSERT INTO t1 VALUES(7, 7, CAST('["6666", "1111"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:467
INSERT INTO t1 VALUES(8, 8, CAST('["1111", "3333", "444", "6666"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:468
UPDATE t1 SET f1 = CAST('["5555", "2222", "6666", "777"]' AS JSON) WHERE a = 5;
--#
-- source: suite/innodb/t/multi_value_debug.test:469
UPDATE t1 SET f1 = CAST('["666", "777", "6666", "7777"]' AS JSON) WHERE a = 6;
--#
-- source: suite/innodb/t/multi_value_debug.test:470
SET DEBUG_SYNC='now SIGNAL apply_1';
--#
-- source: suite/innodb/t/multi_value_debug.test:522
INSERT INTO t1 VALUES(0, CAST(_utf8mb4'[5,-1,0]' AS JSON), CAST(_utf8mb4'[9,8,0,1]' AS JSON), CAST(_utf8mb4'["foobar"]' AS JSON), CAST(_utf8mb4'["HelloWorld"]' AS JSON), CAST(_utf8mb4'["HelloMySQL"]' AS JSON));
--#
-- source: suite/innodb/t/multi_value_debug.test:525
INSERT INTO t1 VALUES(0, CAST(_utf8mb4'[5,-1,0]' AS JSON), CAST(_utf8mb4'[9,8,0,1]' AS JSON), CAST(_utf8mb4'["foobar"]' AS JSON), CAST(_utf8mb4'["HelloWorld"]' AS JSON), '[]');
--#
-- source: suite/innodb/t/multi_value_debug.test:535
SET DEBUG_SYNC='innodb_commit_inplace_alter_table_enter SIGNAL rollback WAIT_FOR try_drop';
--#
-- source: suite/innodb/t/multi_value_debug.test:539
SET DEBUG_SYNC='now WAIT_FOR rollback';
--#
-- source: suite/innodb/t/multi_value_debug.test:540
SET DEBUG_SYNC='row_search_for_mysql_before_return SIGNAL scanning WAIT_FOR continue';
--#
-- source: suite/innodb/t/multi_value_debug.test:545
SET DEBUG_SYNC='now SIGNAL try_drop';
--#
-- source: suite/innodb/t/multi_value_debug.test:561
SET DEBUG_SYNC='innodb_inplace_alter_table_enter SIGNAL inplace_done WAIT_FOR upgrade_lock';
--#
-- source: suite/innodb/t/multi_value_debug.test:566
SET DEBUG_SYNC='now WAIT_FOR inplace_done';
--#
-- source: suite/innodb/t/multi_value_debug.test:567
SET DEBUG_SYNC='innodb_row_upd_clust_step_enter SIGNAL upgrade_lock';
--#
-- source: suite/innodb/t/multi_value_debug.test:593
set debug = 'd:t';
--#
-- source: suite/innodb/t/multi_value_debug.test:594
CREATE TABLE t1 (f1 JSON, id VARCHAR(64) AS (f1->"$[0]") STORED NOT NULL PRIMARY KEY);
--#
-- source: suite/innodb/t/multi_value_debug.test:597
SELECT * FROM t1 WHERE JSON_OVERLAPS(f1->'$[*]', '[4,3,7]') ORDER BY id;
--#
-- source: suite/innodb/t/multi_value_debug.test:599
set debug = default;
--#
-- source: suite/innodb/t/multi_value_index_merge_mvcc.test:14
INSERT INTO t1 VALUES
  (1, 99999, JSON_ARRAY(1)),
  (2, 1, JSON_ARRAY(99999)),
  (3, 99999, JSON_ARRAY(99999)),
  (4, 1, JSON_ARRAY(1));
--#
-- source: suite/innodb/t/multi_value_index_merge_mvcc.test:26
SET cte_max_recursion_depth=2000;
--#
-- source: suite/innodb/t/multi_value_index_merge_mvcc.test:27
INSERT INTO t1
WITH RECURSIVE seq(n) AS
  (SELECT 1 UNION ALL SELECT n + 1 FROM seq WHERE n < 2000)
SELECT 10000 + n, 99999, JSON_ARRAY(99999) FROM seq;
--#
-- source: suite/innodb/t/multi_value_index_merge_mvcc.test:36
SET DEBUG='+d,compare_end_range';
--#
-- source: suite/innodb/t/multi_value_index_merge_mvcc.test:46
SET DEBUG='-d,compare_end_range';
--#
-- source: suite/innodb/t/mvcc_cache.test:12
CREATE TABLE t1 (a INT PRIMARY KEY, b TEXT, c TEXT, INDEX (b(1)));
--#
-- source: suite/innodb/t/mvcc_cache.test:17
INSERT INTO t1 (a, b, c) VALUES (1, 'hello', repeat('blob ', 12345));
--#
-- source: suite/innodb/t/mvcc_cache.test:19
UPDATE t1 SET b=repeat('blob', 12345), c = 'world' where a = 1;
--#
-- source: suite/innodb/t/mvcc_cache.test:23
set debug = '+d, innodb_cached_old_vers_offsets';
--#
-- source: suite/innodb/t/mysql_tables_deadlocks.test:15
CREATE TABLE t1(f1 INT KEY,f2 INT);
--#
-- source: suite/innodb/t/mysql_tables_deadlocks.test:22
SELECT COUNT(1) FROM mysql.innodb_table_stats
WHERE database_name='test' AND table_name='t1' FOR SHARE;
--#
-- source: suite/innodb/t/mysql_tables_deadlocks.test:30
SELECT count(1) FROM mysql.innodb_table_stats
WHERE database_name='test' AND table_name='t1' FOR UPDATE;
--#
-- source: suite/innodb/t/mysql_tables_deadlocks.test:34
call mtr.add_suppression(
  "Cannot save table statistics for table `test`.`t1`: Deadlock"
);
--#
-- source: suite/innodb/t/mysql_tables_deadlocks.test:96
SET SESSION sql_mode = "";
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_1.test:26
call mtr.add_suppression("\\[Warning\\] \\[MY-013674\\] \\[InnoDB\\] Decrypting a page in doublewrite file failed: space_id=");
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_1.test:27
call mtr.add_suppression("\\[Warning\\] \\[MY-013675\\] \\[InnoDB\\] Encryption key missing: space_id=");
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_1.test:42
SELECT NAME, ENCRYPTION FROM INFORMATION_SCHEMA.INNODB_TABLESPACES WHERE NAME='mysql';
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_1.test:43
SELECT NAME,OPTIONS FROM mysql.tablespaces WHERE NAME='mysql';
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_1.test:63
SET SESSION debug= '+d,alter_encrypt_tablespace_page_10';
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_1.test:158
SET SESSION debug="+d,alter_encrypt_tablespace_crash_before_processing";
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_1.test:181
SET SESSION debug="-d,alter_encrypt_tablespace_crash_before_processing";
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_1.test:182
SET SESSION debug="+d,alter_encrypt_tablespace_crash_after_processing";
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_1.test:219
SET SESSION debug="+d,ib_crash_during_rotation_for_encryption";
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_1.test:233
SET SESSION debug="-d,ib_crash_during_rotation_for_encryption";
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_1.test:243
CREATE DATABASE priv_test;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_1.test:244
CREATE USER myuser@'localhost';
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_1.test:245
GRANT ALL ON priv_test.* TO myuser@'localhost';
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_1.test:258
GRANT CREATE TABLESPACE ON mysql.* TO myuser@'localhost';
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_1.test:259
GRANT CREATE TABLESPACE ON *.* TO myuser@'localhost';
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_1.test:278
DROP DATABASE priv_test;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_1.test:279
DROP USER myuser@localhost;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:28
call mtr.add_suppression("\\[ERROR\\] \\[[^]]*\\] \\[[^]]*\\] Check keyring fail, please check the keyring is loaded.");
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:29
call mtr.add_suppression("\\[ERROR\\] \\[[^]]*\\] \\[[^]]*\\] Encryption can't find master key, please check the keyring is loaded.");
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:30
call mtr.add_suppression("\\[ERROR\\] \\[[^]]*\\] \\[[^]]*\\] Component component_keyring_file reported:");
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:61
SELECT NAME, ENCRYPTION FROM INFORMATION_SCHEMA.INNODB_TABLESPACES where NAME='mysql';
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:82
ALTER TABLESPACE mysql ENCRYPTION=TRUE;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:84
ALTER TABLESPACE mysql ENCRYPTION=True;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:86
ALTER TABLESPACE mysql ENCRYPTION=true;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:94
ALTER TABLESPACE mysql ENCRYPTION=FALSE;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:96
ALTER TABLESPACE mysql ENCRYPTION=False;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:98
ALTER TABLESPACE mysql ENCRYPTION=false;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:100
ALTER TABLESPACE mysql ENCRYPTION=0;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:102
ALTER TABLESPACE mysql ENCRYPTION=1;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:104
ALTER TABLESPACE mysql ENCRYPTION=null;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:106
ALTER TABLESPACE mysql ENCRYPTION=-1;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:108
ALTER TABLESPACE mysql ENCRYPTION=n;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:110
ALTER TABLESPACE mysql ENCRYPTION=N;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:112
ALTER TABLESPACE mysql ENCRYPTION=y;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:114
ALTER TABLESPACE mysql ENCRYPTION=Y;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:170
CREATE TABLE t1(i int) TABLESPACE mysql;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:172
CREATE TEMPORARY TABLE t1(i int) TABLESPACE mysql;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:177
ALTER TABLE t1 TABLESPACE mysql;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:182
CREATE TABLE t1(i int) TABLESPACE encrypt_ts;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:188
CREATE TABLE t1(i int) TABLESPACE innodb_system;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:195
ALTER TABLE mysql.component TABLESPACE mysql;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:198
CREATE TEMPORARY TABLE t1(i int);
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:214
CREATE VIEW v1 AS SELECT * FROM t1 TABLESPACE mysql;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:222
ALTER TABLE mysql.events TABLESPACE innodb_file_per_table ENCRYPTION='Y';
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:224
ALTER TABLE mysql.events TABLESPACE innodb_file_per_table;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:226
ALTER TABLE mysql.events TABLESPACE innodb_temporary ENCRYPTION='Y';
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:228
ALTER TABLE mysql.events TABLESPACE innodb_temporary;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:230
ALTER TABLE mysql.events TABLESPACE innodb_system ENCRYPTION='Y';
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:232
ALTER TABLE mysql.events TABLESPACE innodb_system;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:234
ALTER TABLE mysql.events TABLESPACE encrypt_ts ENCRYPTION='Y';
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:236
ALTER TABLE mysql.events TABLESPACE encrypt_ts;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:244
DELETE FROM mysql.events;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:246
TRUNCATE TABLE mysql.events;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:248
DROP TABLE mysql.events;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:255
ALTER TABLE mysql.component ENCRYPTION='Y';
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:257
ALTER TABLE mysql.component ENCRYPTION='y';
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:258
ALTER TABLE mysql.component ENCRYPTION='N';
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:259
ALTER TABLE mysql.component ENCRYPTION='n';
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:264
SHOW CREATE TABLE mysql.plugin;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:292
SELECT help_keyword_id FROM mysql.help_keyword ORDER BY help_keyword_id LIMIT 2;
--#
-- source: suite/innodb/t/mysql_ts_alter_encrypt_2.test:320
SET DEBUG_SYNC = 'alter_encrypt_tablespace_wait_after_page5 SIGNAL s1 WAIT_FOR s2';
--#
-- source: suite/innodb/t/mysqld_core_dump_without_buffer_pool_dynamic.test:35
SELECT @@global.innodb_buffer_pool_in_core_file;
--#
-- source: suite/innodb/t/mysqldump_max_recordsize.test:25
call mtr.add_suppression("ERROR 1118 \\(42000\\) at line 106: Row size too large \\(> 8126\\)");
--#
-- source: suite/innodb/t/mysqldump_max_recordsize.test:57
CREATE TABLE tab1(col1 CHAR (255), col2 CHAR (255), col3 CHAR(255),col4 CHAR(255), col5 CHAR(255),
col6   CHAR(255), col7 CHAR(255),  col8 CHAR(255), col9 CHAR(255),col10 CHAR(255), col11  CHAR(255),
col12 CHAR(255), col13 CHAR(255),col14 CHAR(255),col15 CHAR(255),col16  CHAR(255), col17 CHAR(255),
col18 CHAR(255),col19 CHAR(255),col20 CHAR(255),col21 CHAR(255),col22  CHAR(255), col23 CHAR(255),
col24 CHAR(255),col25 CHAR(255),col26 CHAR(255),col27 CHAR(255),col28  CHAR(255), col29 CHAR(255),
col30 CHAR(255),col31 CHAR(255),col32 CHAR(255),col33 CHAR(255),col34  CHAR(255), col35 CHAR(255),
col36 CHAR(255),col37 CHAR(255),col38 CHAR(255),col39 CHAR(255),col40  CHAR(255), col41 CHAR(255),
col42 CHAR(255),col43 CHAR(255),col44 CHAR(255),col45 CHAR(255),col46  CHAR(255), col47 CHAR(255),
col48 CHAR(255),col49 CHAR(255),col50 CHAR(255),col51 CHAR(255),col52  CHAR(255), col53 CHAR(255),
col54 CHAR(255),col55 CHAR(255),col56 CHAR(255),col57 CHAR(255),col58  CHAR(255), col59 CHAR(255),
col60 CHAR(255),col61 CHAR(255),col62 CHAR(255),col63 CHAR(255)) ENGINE = innodb ;
--#
-- source: suite/innodb/t/mysqldump_max_recordsize.test:70
INSERT INTO tab1 VALUES(repeat('a1',127),repeat('a2',127),repeat('a3',127),repeat('a4',127),
repeat('a5',127),repeat('a6',127),repeat('a7',127),repeat('a8',127),repeat('a9',127),repeat('a10',62),
repeat('a11',62),repeat('a12',62),repeat('a13',62),repeat('a14',62),repeat('a15',62),repeat('a16',62),
repeat('a17',62),repeat('a18',62),repeat('a19',62),repeat('a20',62),repeat('a21',62),
repeat('a22',62),repeat('a23',62),repeat('a24',62),repeat('a25',62),repeat('a26',62),
repeat('a27',62),repeat('a28',62),repeat('a29',62),repeat('a30',62),repeat('a31',62),
repeat('a32',62),repeat('a33',62),repeat('a34',62),repeat('a35',62),repeat('a36',62),
repeat('a37',62),repeat('a38',62),repeat('a39',62),repeat('a40',62),repeat('a41',62),
repeat('a42',62),repeat('a43',62),repeat('a44',62),repeat('a45',62),repeat('a46',62),
repeat('a47',62),repeat('a48',62),repeat('a49',62),repeat('a50',62),repeat('a51',62),
repeat('a52',62),repeat('a53',62),repeat('a54',62),repeat('a55',62),repeat('a56',62),
repeat('a57',62),repeat('a58',62),repeat('a59',62),repeat('a60',62),repeat('a61',62),
repeat('a62',62),repeat('a63',62));
--#
-- source: suite/innodb/t/mysqldump_max_recordsize.test:86
CREATE TABLE tab2(col1 CHAR (255), col2 CHAR (255), col3 CHAR(255),col4 CHAR(255), col5 CHAR(255),
col6   CHAR(255), col7 CHAR(255),  col8 CHAR(255), col9 CHAR(255),col10 CHAR(255), col11  CHAR(255),
col12 CHAR(255), col13 CHAR(255),col14 CHAR(255),col15 CHAR(255),col16  CHAR(255), col17 CHAR(255),
col18 CHAR(255),col19 CHAR(255),col20 CHAR(255),col21 CHAR(255),col22  CHAR(255), col23 CHAR(255),
col24 CHAR(255),col25 CHAR(255),col26 CHAR(255),col27 CHAR(255),col28  CHAR(255), col29 CHAR(255),
col30 CHAR(255),col31 CHAR(255),col32 CHAR(255),col33 CHAR(255),col34  CHAR(255), col35 CHAR(255),
col36 CHAR(255),col37 CHAR(255),col38 CHAR(255),col39 CHAR(255),col40  CHAR(255), col41 CHAR(255),
col42 CHAR(255),col43 CHAR(255),col44 CHAR(255),col45 CHAR(255),col46  CHAR(255), col47 CHAR(255),
col48 CHAR(255),col49 CHAR(255),col50 CHAR(255),col51 CHAR(255),col52  CHAR(255), col53 CHAR(255),
col54 CHAR(255),col55 CHAR(255),col56 CHAR(255),col57 CHAR(255),col58  CHAR(255), col59 CHAR(255),
col60 CHAR(255),col61 CHAR(255),col62 CHAR(255),col63 CHAR(255),col64 CHAR(255)) ENGINE=innodb ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb/t/mysqldump_max_recordsize.test:100
INSERT INTO tab2 VALUES(repeat('a1',127),repeat('a2',127),repeat('a3',127),repeat('a4',127),
repeat('a5',127),repeat('a6',127),repeat('a7',127),repeat('a8',127),repeat('a9',127),repeat('a10',62),
repeat('a11',62),repeat('a12',62),repeat('a13',62),repeat('a14',62),repeat('a15',62),repeat('a16',62),
repeat('a17',62),repeat('a18',62),repeat('a19',62),repeat('a20',62),repeat('a21',62),
repeat('a22',62),repeat('a23',62),repeat('a24',62),repeat('a25',62),repeat('a26',62),
repeat('a27',62),repeat('a28',62),repeat('a29',62),repeat('a30',62),repeat('a31',62),
repeat('a32',62),repeat('a33',62),repeat('a34',62),repeat('a35',62),repeat('a36',62),
repeat('a37',62),repeat('a38',62),repeat('a39',62),repeat('a40',62),repeat('a41',62),
repeat('a42',62),repeat('a43',62),repeat('a44',62),repeat('a45',62),repeat('a46',62),
repeat('a47',62),repeat('a48',62),repeat('a49',62),repeat('a50',62),repeat('a51',62),
repeat('a52',62),repeat('a53',62),repeat('a54',62),repeat('a55',62),repeat('a56',62),
repeat('a57',62),repeat('a58',62),repeat('a59',62),repeat('a60',62),repeat('a61',62),
repeat('a62',62),repeat('a63',63),repeat('a64',63));
--#
-- source: suite/innodb/t/mysqldump_max_recordsize.test:116
CREATE TABLE tab3(col1 CHAR (255), col2 CHAR (255), col3 CHAR(255),col4 CHAR(255), col5 CHAR(255),
col6   CHAR(255), col7 CHAR(255),  col8 CHAR(255), col9 CHAR(255),col10 CHAR(255), col11  CHAR(255),
col12 CHAR(255), col13 CHAR(255),col14 CHAR(255),col15 CHAR(255),col16  CHAR(255), col17 CHAR(255),
col18 CHAR(255),col19 CHAR(255),col20 CHAR(255),col21 CHAR(255),col22  CHAR(255), col23 CHAR(255),
col24 CHAR(255),col25 CHAR(255),col26 CHAR(255),col27 CHAR(255),col28  CHAR(255), col29 CHAR(255),
col30 CHAR(255),col31 CHAR(255),col32 CHAR(255),col33 CHAR(255),col34  CHAR(255), col35 CHAR(255),
col36 CHAR(255),col37 CHAR(255),col38 CHAR(255),col39 CHAR(255),col40  CHAR(255), col41 CHAR(255),
col42 CHAR(255),col43 CHAR(255),col44 CHAR(255),col45 CHAR(255),col46  CHAR(255), col47 CHAR(255),
col48 CHAR(255),col49 CHAR(255),col50 CHAR(255),col51 CHAR(255),col52  CHAR(255), col53 CHAR(255),
col54 CHAR(255),col55 CHAR(255),col56 CHAR(255),col57 CHAR(255),col58  CHAR(255), col59 CHAR(255),
col60 CHAR(255),col61 CHAR(255),col62 CHAR(255),col63 CHAR(255)) ENGINE = innodb ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb/t/mysqldump_max_recordsize.test:128
INSERT INTO tab3 VALUES(repeat('a1',127),repeat('a2',127),repeat('a3',127),repeat('a4',127),
repeat('a5',127),repeat('a6',127),repeat('a7',127),repeat('a8',127),repeat('a9',127),repeat('a10',62),
repeat('a11',62),repeat('a12',62),repeat('a13',62),repeat('a14',62),repeat('a15',62),repeat('a16',62),
repeat('a17',62),repeat('a18',62),repeat('a19',62),repeat('a20',62),repeat('a21',62),
repeat('a22',62),repeat('a23',62),repeat('a24',62),repeat('a25',62),repeat('a26',62),
repeat('a27',62),repeat('a28',62),repeat('a29',62),repeat('a30',62),repeat('a31',62),
repeat('a32',62),repeat('a33',62),repeat('a34',62),repeat('a35',62),repeat('a36',62),
repeat('a37',62),repeat('a38',62),repeat('a39',62),repeat('a40',62),repeat('a41',62),
repeat('a42',62),repeat('a43',62),repeat('a44',62),repeat('a45',62),repeat('a46',62),
repeat('a47',62),repeat('a48',62),repeat('a49',62),repeat('a50',62),repeat('a51',62),
repeat('a52',62),repeat('a53',62),repeat('a54',62),repeat('a55',62),repeat('a56',62),
repeat('a57',62),repeat('a58',62),repeat('a59',62),repeat('a60',62),repeat('a61',62),
repeat('a62',62),repeat('a63',62));
--#
-- source: suite/innodb/t/mysqldump_max_recordsize.test:143
SELECT count(*) FROM tab1;
--#
-- source: suite/innodb/t/mysqldump_max_recordsize.test:146
SELECT count(*) FROM tab2;
--#
-- source: suite/innodb/t/mysqldump_max_recordsize.test:149
SELECT count(*) FROM tab3;
--#
-- source: suite/innodb/t/mysqldump_max_recordsize.test:182
SELECT @@innodb_strict_mode;
--#
-- source: suite/innodb/t/mysqldump_max_recordsize.test:263
SET innodb_strict_mode=Default;
--#
-- source: suite/innodb/t/nonmonotone_trx_ids.test:5
CREATE TABLE t1(id INT PRIMARY KEY, v INT NOT NULL) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/open_file_lru.test:13
SET @open_files = (select @@innodb_open_files);
--#
-- source: suite/innodb/t/open_file_lru.test:15
SET @total_tables = @open_files + 250;
--#
-- source: suite/innodb/t/open_file_lru.test:19
SELECT @total_tables;
--#
-- source: suite/innodb/t/open_file_lru.test:21
CREATE DATABASE lru_test;
--#
-- source: suite/innodb/t/open_file_lru.test:22
USE lru_test;
--#
-- source: suite/innodb/t/open_file_lru.test:28
CREATE PROCEDURE create_tables(IN max_tables INT)
BEGIN
  DECLARE i INT UNSIGNED DEFAULT 0;

  WHILE i < max_tables DO
    SET @name = CONCAT("t_", i);
    SET @sql = CONCAT('CREATE TABLE ', @name, '(c INT) ENGINE=InnoDB');
    PREPARE create_table FROM @sql;
    EXECUTE create_table;
    DEALLOCATE PREPARE create_table;
    SET i = i + 1;
  END WHILE;
END|

CREATE PROCEDURE ins(IN max_tables INT)
BEGIN
  DECLARE i INT UNSIGNED DEFAULT 0;

  WHILE i < max_tables DO
    SET @name = CONCAT("t_", i);
    SET @sql = CONCAT('INSERT INTO ', @name, ' VALUES(0)');
    PREPARE insert_value FROM @sql;
    EXECUTE insert_value;
    DEALLOCATE PREPARE insert_value;
    SET i = i + 1;
  END WHILE;
END|

CREATE PROCEDURE sel(IN max_tables INT)
BEGIN
  DECLARE i INT UNSIGNED DEFAULT 0;

  WHILE i < max_tables DO
    SET @name = CONCAT("t_", i);
    SET @sql = CONCAT('SELECT * FROM ', @name);
    PREPARE select_from FROM @sql;
    EXECUTE select_from ;
    DEALLOCATE PREPARE select_from;
    SET i = i + 1;
  END WHILE;
END|

DELIMITER ;|

CALL create_tables(@total_tables);
CALL ins(@total_tables);
CALL sel(@total_tables);

DROP PROCEDURE create_tables;
DROP PROCEDURE ins;
DROP PROCEDURE sel;

DROP DATABASE lru_test;

--disable_query_log
call mtr.add_suppression("Too many .* files are open the maximum allowed value is .*");
--enable_query_log
--#
-- source: suite/innodb/t/optimizer_temporary_table.test:67
select @@big_tables;
--#
-- source: suite/innodb/t/optimizer_temporary_table.test:69
create table t0 (m int, n int, key(m)) engine=innodb;
--#
-- source: suite/innodb/t/optimizer_temporary_table.test:71
select count(*) from t0;
--#
-- source: suite/innodb/t/optimizer_temporary_table.test:72
set @@session.sql_mode = ANSI;
--#
-- source: suite/innodb/t/optimizer_temporary_table.test:73
set @@session.tmp_table_size = 0;
--#
-- source: suite/innodb/t/optimizer_temporary_table.test:74
set @@session.big_tables = 1;
--#
-- source: suite/innodb/t/optimizer_temporary_table.test:77
select event_name, e.min_timer_wait, min(t.min_timer_wait) from
	performance_schema.events_waits_summary_global_by_event_name as e JOIN
	performance_schema.events_waits_summary_by_thread_by_event_name as t USING
	(event_name) group by event_name;
--#
-- source: suite/innodb/t/optimizer_temporary_table.test:82
select * from t0;
--#
-- source: suite/innodb/t/optimizer_temporary_table.test:105
SET @@session.max_heap_table_size=0;
--#
-- source: suite/innodb/t/optimizer_temporary_table.test:121
SET @@session.max_heap_table_size = default;
--#
-- source: suite/innodb/t/optimizer_temporary_table.test:134
select convert_tz(0,'a','a');
--#
-- source: suite/innodb/t/optimizer_temporary_table.test:148
HELP '%function_2';
--#
-- source: suite/innodb/t/optimizer_temporary_table.test:157
SELECT 'SUCCESS_INNODB_CMPMEM' FROM DUAL WHERE EXISTS
(SELECT * FROM INFORMATION_SCHEMA.INNODB_CMPMEM);
--#
-- source: suite/innodb/t/optimizer_temporary_table.test:160
SELECT 'SUCCESS_INNODB_CMP' FROM DUAL WHERE EXISTS
(SELECT * FROM INFORMATION_SCHEMA.INNODB_CMPMEM_RESET);
--#
-- source: suite/innodb/t/page_reorganize.test:10
create table t1 (f1 int auto_increment primary key,
   f2 char(255)) engine=innodb;
--#
-- source: suite/innodb/t/page_reorganize.test:20
insert into t1(f2) values (repeat('~', 50));
--#
-- source: suite/innodb/t/page_reorganize.test:28
select f1, f2 from t1 where f1 = 20 for update;
--#
-- source: suite/innodb/t/page_reorganize.test:33
select f1 from t1 where f1 = 20 for update;
--#
-- source: suite/innodb/t/page_reorganize.test:39
select count(*) = 1 from information_schema.processlist
  where INFO = 'select f1 from t1 where f1 = 20 for update';
--#
-- source: suite/innodb/t/page_reorganize.test:44
SET DEBUG='+d,do_page_reorganize,do_lock_reverse_page_reorganize';
--#
-- source: suite/innodb/t/page_reorganize.test:45
insert into t1(f2) values (repeat('+', 100));
--#
-- source: suite/innodb/t/page_reorganize.test:46
SET DEBUG='-d,do_page_reorganize,do_lock_reverse_page_reorganize';
--#
-- source: suite/innodb/t/parallel_read.test:23
call mtr.add_suppression("\\[Warning\\] .* Resource not available to create threads for parallel scan. Falling back to single thread mode.");
--#
-- source: suite/innodb/t/parallel_read.test:26
set debug="+d,innodb_pread_thread_OOR";
--#
-- source: suite/innodb/t/parallel_read.test:40
set debug="-d,innodb_pread_thread_OOR";
--#
-- source: suite/innodb/t/parallel_read_1.test:22
CREATE TABLE t1(
        class   INT,
        id      INT,
        title   VARCHAR(100),
        PRIMARY KEY(class)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/parallel_read_1.test:43
CREATE PROCEDURE populate_t1_t2()
BEGIN
DECLARE i int DEFAULT 1;

START TRANSACTION;
  WHILE (i <= 1000) DO
    INSERT INTO t1 VALUES (i, i, CONCAT('a', i));
    INSERT INTO t2 VALUES (i, i, CONCAT('a', i));
    SET i = i + 1;
  END WHILE;
COMMIT;
END |

--echo 
CREATE PROCEDURE select_count_partition_table()
BEGIN
  DECLARE i int DEFAULT 1;
  WHILE (i <= 256) DO
    SELECT COUNT(*) FROM t2;
    SET i = i + 1;
  END WHILE;
END |
DELIMITER ;|

--disable_result_log
--echo 
CALL populate_t1_t2();
--enable_result_log

--echo 
--echo 
--echo 
SET SESSION innodb_parallel_read_threads = 1;

--disable_result_log
CALL select_count_partition_table();
--enable_result_log

--echo 
--echo 
--echo 
SET SESSION innodb_parallel_read_threads = 16;

SET GLOBAL DEBUG="+d,ib_die_if_not_parallel_read";

SELECT COUNT(*) FROM t1;

SELECT COUNT(*) FROM t2;

SET GLOBAL DEBUG="-d,ib_die_if_not_parallel_read";

--echo 
--echo 
--echo 
DROP PROCEDURE populate_t1_t2;
DROP PROCEDURE select_count_partition_table;
DROP TABLE t1;
DROP TABLE t2;
--#
-- source: suite/innodb/t/partition-16k.test:23
SET @save_innodb_strict_mode=@@session.innodb_strict_mode;
--#
-- source: suite/innodb/t/partition-16k.test:24
SET SESSION innodb_strict_mode = 0;
--#
-- source: suite/innodb/t/partition-16k.test:26
ALTER TABLE t1 REORGANIZE PARTITION p1, p2 INTO (PARTITION p1 VALUES LESS THAN(2));
--#
-- source: suite/innodb/t/partition-16k.test:33
SET SESSION innodb_strict_mode=@save_innodb_strict_mode;
--#
-- source: suite/innodb/t/partition-16k.test:44
CREATE TABLE t1 (a INT NOT NULL, c VARCHAR(186), INDEX(c)) ENGINE = InnoDB ROW_FORMAT = COMPRESSED KEY_BLOCK_SIZE = 16 PARTITION BY LINEAR KEY(c) PARTITIONS 3;
--#
-- source: suite/innodb/t/partition-16k.test:49
ALTER TABLE t1 PARTITION BY LINEAR KEY(c) PARTITIONS 3;
--#
-- source: suite/innodb/t/partition-blob.test:9
INSERT INTO t1 VALUES(42,'Testing MySQL databases is a cool ');
--#
-- source: suite/innodb/t/partition-blob.test:10
INSERT INTO t1 VALUES(2,'Testing MySQL databases is a cool ');
--#
-- source: suite/innodb/t/partition-blob.test:11
INSERT INTO t1 VALUES(4,'Testing MySQL databases is a cool ');
--#
-- source: suite/innodb/t/partition-blob.test:13
select f1, f2 from t1 order by f1;
--#
-- source: suite/innodb/t/partition-blob.test:22
CREATE TABLE t1 (f1 INT, f2 TEXT, f3 INT,
                 PRIMARY KEY(f1))
                 PARTITION BY HASH(f1) PARTITIONS 1;
--#
-- source: suite/innodb/t/partition-blob.test:26
INSERT INTO t1 VALUES(1,'1', 3);
--#
-- source: suite/innodb/t/partition-blob.test:27
INSERT INTO t1 VALUES(2,'2', 2);
--#
-- source: suite/innodb/t/partition-blob.test:28
INSERT INTO t1 VALUES(3,'3', 2);
--#
-- source: suite/innodb/t/partition-blob.test:30
SELECT DISTINCT f3 FROM t1
HAVING (SELECT 1 FROM t1 HAVING f3 LIMIT 1)
ORDER BY f3;
--#
-- source: suite/innodb/t/partition-blob.test:44
INSERT INTO t1(a) VALUES(0);
--#
-- source: suite/innodb/t/partition-blob.test:45
ALTER TABLE t1 ADD COLUMN c DATE NOT NULL;
--#
-- source: suite/innodb/t/partition-blob.test:46
ALTER TABLE t1 drop partition p0;
--#
-- source: suite/innodb/t/partition-blob.test:47
ALTER TABLE t1 ADD COLUMN d DATE NOT NULL;
--#
-- source: suite/innodb/t/partition.test:6
CREATE TABLE t_nopart (a int PRIMARY KEY, b int, c varchar(64));
--#
-- source: suite/innodb/t/partition.test:8
SELECT lower(t.name), lower(c.name)
  FROM INFORMATION_SCHEMA.INNODB_COLUMNS c
  JOIN INFORMATION_SCHEMA.INNODB_TABLES t
  WHERE t.table_id = c.table_id and t.name like '%t_nopart%'
  ORDER BY t.name, c.name;
--#
-- source: suite/innodb/t/partition.test:14
DROP TABLE t_nopart;
--#
-- source: suite/innodb/t/partition.test:21
CREATE TABLE t_part
(a int,
 b int,
 c varchar(64),
 PRIMARY KEY (a),
 KEY (b),
 KEY (c,b))
ENGINE = InnoDB
PARTITION BY HASH (a) PARTITIONS 5;
--#
-- source: suite/innodb/t/partition.test:31
SELECT lower(t.name), lower(c.name)
  FROM INFORMATION_SCHEMA.INNODB_COLUMNS c
  JOIN INFORMATION_SCHEMA.INNODB_TABLES t
  WHERE t.table_id = c.table_id and t.name like '%t_part%'
  ORDER BY t.name, c.name;
--#
-- source: suite/innodb/t/partition.test:53
SELECT lower(t.name), lower(c.name)
  FROM INFORMATION_SCHEMA.INNODB_COLUMNS c
  JOIN INFORMATION_SCHEMA.INNODB_TABLES t
  WHERE t.table_id = c.table_id and t.name like '%t_subpart%'
  ORDER BY t.name, c.name;
--#
-- source: suite/innodb/t/partition.test:64
CREATE TABLE t0 (a int PRIMARY KEY, b int, c varchar(64));
--#
-- source: suite/innodb/t/partition.test:65
CREATE TABLE t1
(a int,
 b int,
 c varchar(64),
 PRIMARY KEY (a),
 KEY (b),
 KEY (c,b))
ENGINE = InnoDB
PARTITION BY HASH (a) PARTITIONS 5;
--#
-- source: suite/innodb/t/partition.test:89
INSERT INTO t0 VALUES (1,0,"common"),(2,0,"common"),(3,0,"common"),
(4,0,"common"),(5,0,"common"), (6,0,"common"),(7,0,"common"),(8,0,"common"),
(9,0,"common"),(10,0,"common");
--#
-- source: suite/innodb/t/partition.test:92
INSERT INTO t0 SELECT a + 10, b, c FROM t0;
--#
-- source: suite/innodb/t/partition.test:93
INSERT INTO t0 SELECT a + 20, b, c FROM t0;
--#
-- source: suite/innodb/t/partition.test:94
INSERT INTO t0 SELECT a + 40, b, c FROM t0;
--#
-- source: suite/innodb/t/partition.test:95
INSERT INTO t0 SELECT a + 80, b, c FROM t0;
--#
-- source: suite/innodb/t/partition.test:96
INSERT INTO t0 SELECT a + 160, b, c FROM t0;
--#
-- source: suite/innodb/t/partition.test:97
INSERT INTO t0 SELECT a + 320, b, c FROM t0;
--#
-- source: suite/innodb/t/partition.test:98
INSERT INTO t0 SELECT a + 640, b, c FROM t0;
--#
-- source: suite/innodb/t/partition.test:99
DELETE FROM t0 WHERE a BETWEEN 13 AND 450 AND (a % 5) <> 0;
--#
-- source: suite/innodb/t/partition.test:100
DELETE FROM t0 WHERE a > 450 AND (a % 5) = 0 LIMIT 250;
--#
-- source: suite/innodb/t/partition.test:107
UPDATE t0 SET b = a, c = "MATCH!" WHERE a <= 10;
--#
-- source: suite/innodb/t/partition.test:110
INSERT INTO t1 SELECT * FROM t0;
--#
-- source: suite/innodb/t/partition.test:114
EXPLAIN SELECT * FROM t1 WHERE a BETWEEN 1 AND 450 AND b BETWEEN 1 AND 10;
--#
-- source: suite/innodb/t/partition.test:120
SELECT * FROM performance_schema.session_status
WHERE VARIABLE_NAME LIKE 'dummy';
--#
-- source: suite/innodb/t/partition.test:126
SELECT * FROM t1 WHERE a BETWEEN 1 AND 450 AND b BETWEEN 1 AND 10;
--#
-- source: suite/innodb/t/partition.test:134
CREATE TABLE `t1` (
  `a` int(11) NOT NULL,
  `b` int(11) NOT NULL,
  KEY `a` (`a`),
  KEY `b` (`b`)
)
/*!50100 PARTITION BY HASH (a)
PARTITIONS 3 */;
--#
-- source: suite/innodb/t/partition.test:142
INSERT INTO t1 VALUES (0,0),(0,0),(1,0),(1,0),(2,0),(2,0),(0,0);
--#
-- source: suite/innodb/t/partition.test:143
INSERT INTO t1 SELECT t1.a,t1.b FROM t1, t1 t2;
--#
-- source: suite/innodb/t/partition.test:148
EXPLAIN SELECT * FROM t1 WHERE a = 4 OR b > 0;
--#
-- source: suite/innodb/t/partition.test:150
EXPLAIN DELETE FROM t1 WHERE a = 4 OR b > 0;
--#
-- source: suite/innodb/t/partition.test:152
SELECT * FROM t1 WHERE a = 4 OR b > 0;
--#
-- source: suite/innodb/t/partition.test:154
DELETE FROM t1 WHERE a = 4 OR b > 0;
--#
-- source: suite/innodb/t/partition.test:161
CREATE TABLE t1
(a int not null,
 b int not null,
 INDEX(a),
 INDEX(b))
engine=InnoDB
PARTITION BY KEY(a,b) PARTITIONS 5;
--#
-- source: suite/innodb/t/partition.test:168
INSERT INTO t1 VALUES (0,0),(1,1), (2,2), (3,3), (4,4),(5,5),(6,6),(7,7),(8,8),(9,9);
--#
-- source: suite/innodb/t/partition.test:169
INSERT INTO t1 SELECT a + 10, b + 10 FROM t1;
--#
-- source: suite/innodb/t/partition.test:170
INSERT INTO t1 SELECT a + 20, b + 20 FROM t1;
--#
-- source: suite/innodb/t/partition.test:171
INSERT INTO t1 SELECT a + 40, b + 40 FROM t1;
--#
-- source: suite/innodb/t/partition.test:172
INSERT INTO t1 SELECT a + 80, b + 80 FROM t1;
--#
-- source: suite/innodb/t/partition.test:173
INSERT INTO t1 SELECT a + 160, b + 160 FROM t1;
--#
-- source: suite/innodb/t/partition.test:178
EXPLAIN SELECT * FROM t1 WHERE a = 4 OR b < 3;
--#
-- source: suite/innodb/t/partition.test:180
SELECT * FROM t1 WHERE a = 4 OR b < 3;
--#
-- source: suite/innodb/t/partition.test:183
EXPLAIN SELECT * FROM t1 WHERE a BETWEEN 0 AND 20 OR b BETWEEN 10 AND 20;
--#
-- source: suite/innodb/t/partition.test:185
SELECT * FROM t1 WHERE a BETWEEN 0 AND 20 OR b BETWEEN 10 AND 20;
--#
-- source: suite/innodb/t/partition.test:188
EXPLAIN DELETE FROM t1 WHERE a = 4 OR b < 3;
--#
-- source: suite/innodb/t/partition.test:189
DELETE FROM t1 WHERE a = 4 OR b < 3;
--#
-- source: suite/innodb/t/partition.test:192
EXPLAIN DELETE FROM t1 WHERE a BETWEEN 0 AND 20 OR b BETWEEN 10 AND 20;
--#
-- source: suite/innodb/t/partition.test:194
DELETE FROM t1 WHERE a BETWEEN 0 AND 20 OR b BETWEEN 10 AND 20;
--#
-- source: suite/innodb/t/partition.test:202
CREATE TABLE `t1` (
  `c1` tinyint unsigned DEFAULT NULL,
  `c2` char(1) DEFAULT NULL,
  `pk` tinyint NOT NULL,
  PRIMARY KEY (`pk`),
  KEY `c1` (`c1`),
  KEY `c2` (`c2`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1
/*!50100 PARTITION BY HASH (pk)
PARTITIONS 2 */;
--#
-- source: suite/innodb/t/partition.test:216
CREATE TABLE t0
(a tinyint not null auto_increment primary key,
 b char(1) DEFAULT 'a',
 c tinyint DEFAULT 1);
--#
-- source: suite/innodb/t/partition.test:220
INSERT INTO t0 (a) VALUES (1), (2), (3), (4), (5), (6), (7), (8);
--#
-- source: suite/innodb/t/partition.test:221
INSERT INTO t0 (a) SELECT NULL FROM t0, t0 t0_2 LIMIT 50;
--#
-- source: suite/innodb/t/partition.test:222
UPDATE t0 SET c = NULL WHERE a IN (2,3,6,13,18);
--#
-- source: suite/innodb/t/partition.test:223
INSERT INTO t1 SELECT c,b,a FROM t0;
--#
-- source: suite/innodb/t/partition.test:229
EXPLAIN SELECT
pk
FROM `t1`
WHERE `c1` IS  NULL OR `c2` = '0';
--#
-- source: suite/innodb/t/partition.test:235
SELECT
pk
FROM `t1`
WHERE `c1` IS  NULL OR `c2` = '0';
--#
-- source: suite/innodb/t/partition.test:247
CREATE TABLE t1
(a int not null,
 d int not null,
 b varchar(198) not null,
 c varchar(177),
 index(d),
 index(a),
 PRIMARY KEY (b(10), a, d),
 INDEX (c(95), b(95)),
 INDEX (b(5), c(10), a))
ENGINE=InnoDB stats_persistent=DEFAULT
PARTITION BY LINEAR HASH(d) PARTITIONS 2;
--#
-- source: suite/innodb/t/partition.test:262
ALTER TABLE t1 DROP PRIMARY KEY, ALGORITHM=DEFAULT;
--#
-- source: suite/innodb/t/partition.test:274
col_1_int int,
  col_2_text text)
  ENGINE=InnoDB;
--#
-- source: suite/innodb/t/partition.test:281
INSERT INTO t1 VALUES (5, 'row to delete');
--#
-- source: suite/innodb/t/partition.test:282
INSERT INTO t1 VALUES (3, 'row to keep');
--#
-- source: suite/innodb/t/partition.test:284
SELECT * FROM t1 ORDER BY col_1_int;
--#
-- source: suite/innodb/t/partition.test:287
col_1_int int,
  col_2_int int,
  col_3_text text,
  PRIMARY KEY(col_1_int, col_3_text(100)),
  KEY idx1 (col_2_int, col_1_int))
  ENGINE=InnoDB
  PARTITION BY KEY(col_1_int) partitions 5;
--#
-- source: suite/innodb/t/partition.test:298
INSERT INTO t2 VALUES (91, 11, 'bigger value for no-op');
--#
-- source: suite/innodb/t/partition.test:299
INSERT INTO t2 VALUES ( 4, 25, 'smaller value to trigger delete');
--#
-- source: suite/innodb/t/partition.test:300
INSERT INTO t2 VALUES (35, 33, 'bigger value for no-op addlen');
--#
-- source: suite/innodb/t/partition.test:301
INSERT INTO t2 VALUES (55, 42, 'bigger value for no-op addlen + addlen + addlen');
--#
-- source: suite/innodb/t/partition.test:302
INSERT INTO t2 VALUES (82, 54, 'bigger value for no-op addlen + addlen');
--#
-- source: suite/innodb/t/partition.test:304
SELECT * FROM t2 ORDER BY col_1_int;
--#
-- source: suite/innodb/t/partition.test:307
DELETE t1 FROM t2, t1  WHERE t2.col_1_int <= t1.col_1_int;
--#
-- source: suite/innodb/t/partition.test:330
col_1_int int,
  col_2_int int,
  col_3_text text,
  PRIMARY KEY(col_2_int, col_1_int),
  KEY idx1(col_1_int, col_3_text(100)))
  ENGINE=InnoDB
  PARTITION BY KEY(col_2_int) partitions 5;
--#
-- source: suite/innodb/t/partition.test:363
INSERT INTO t1 VALUES (3), (4), (5), (1), (2);
--#
-- source: suite/innodb/t/partition.test:369
DELETE A FROM t1 AS A WHERE A.c1 IN
(SELECT c1 FROM t2 AS B WHERE B.c1 = A.c1);
--#
-- source: suite/innodb/t/partition.test:380
CREATE TABLE t1(
  col1 SET('') CHARACTER SET UTF16 COLLATE UTF16_SPANISH_CI,
  col2 INT,
  PRIMARY KEY (col2, col1),
  UNIQUE KEY (col1, col2))
  ENGINE=INNODB
  PARTITION BY KEY (col1);
--#
-- source: suite/innodb/t/partition.test:388
SELECT * from t1 WHERE col1 BETWEEN 0x92 AND "";
--#
-- source: suite/innodb/t/partition.test:396
CREATE TABLE t1(col1 INT PRIMARY KEY, col2 CHAR(10))
ENGINE=INNODB
PARTITION BY HASH(col1) PARTITIONS 2;
--#
-- source: suite/innodb/t/partition.test:400
INSERT INTO t1 VALUES(0, 'string1');
--#
-- source: suite/innodb/t/partition.test:401
ALTER TABLE t1 CHANGE col1 col1 INT UNSIGNED AUTO_INCREMENT;
--#
-- source: suite/innodb/t/partition.test:410
CREATE TABLE t1(col1 YEAR not null, col2 int, KEY(col1), KEY(col1, col2))
ENGINE=INNODB
PARTITION BY KEY(col1) PARTITIONS 2;
--#
-- source: suite/innodb/t/partition.test:414
INSERT INTO t1 VALUES('2015', 10);
--#
-- source: suite/innodb/t/partition.test:416
SELECT   a.col2 from t1 AS a
RIGHT JOIN t1 AS b on a.col1<=>null
RIGHT JOIN t1 AS c on 1;
--#
-- source: suite/innodb/t/partition.test:432
INSERT INTO t1 values(1, 10, 100);
--#
-- source: suite/innodb/t/partition.test:435
SELECT * from t1 WHERE col1 BETWEEN '2000-01-01 01:02:00' AND '2000-01-01 01:03:00';
--#
-- source: suite/innodb/t/partition.test:483
ALTER TABLE t1 ADD COLUMN f int;
--#
-- source: suite/innodb/t/partition.test:512
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Cannot calculate statistics for table .*");
--#
-- source: suite/innodb/t/partition.test:517
CREATE TABLE t1(c1 INT,c2 CHAR(1)) PARTITION BY KEY(c1) PARTITIONS 4;
--#
-- source: suite/innodb/t/partition.test:521
SELECT TABLE_ROWS FROM information_schema.tables where table_name = 't1';
--#
-- source: suite/innodb/t/partition.test:549
CREATE TABLE t1 (col1 INT PRIMARY KEY, col2 VARCHAR(1), col3 BLOB AS (REPEAT(col2, 500)) VIRTUAL, KEY(col3(100)))
ENGINE=INNODB
PARTITION BY HASH(col1) PARTITIONS 2;
--#
-- source: suite/innodb/t/partition.test:553
CREATE TABLE t2 (col1 INT PRIMARY KEY, col2 VARCHAR(1), col3 BLOB AS (REPEAT(col2, 500)) VIRTUAL, KEY(col3(100)))
ENGINE=INNODB
PARTITION BY HASH(col1) PARTITIONS 2;
--#
-- source: suite/innodb/t/partition.test:557
INSERT INTO t1 (col1, col2) VALUES(1, 'd'), (2, 'c'), (3, 'b'), (4, 'a');
--#
-- source: suite/innodb/t/partition.test:558
INSERT INTO t2 (col1, col2) VALUES(1, 'd'), (2, 'c'), (3, 'b'), (4, 'a');
--#
-- source: suite/innodb/t/partition.test:560
SELECT t1.col1 FROM t1, t2 where t1.col1 = 3 AND t1.col3 = t2.col3 ORDER BY t2.col1 DESC;
--#
-- source: suite/innodb/t/partition.test:569
CREATE TABLE t1 (col1 int, col2 BLOB AS ('a') VIRTUAL, col3 INT,
PRIMARY KEY(col1), KEY (col3, col2(1), col1))
ENGINE=INNODB
PARTITION BY KEY (col1) PARTITIONS 2;
--#
-- source: suite/innodb/t/partition.test:574
INSERT INTO t1(col1) values (1),(2);
--#
-- source: suite/innodb/t/partition.test:575
SELECT 1 FROM t1 WHERE col2 > 'a' GROUP BY col3;
--#
-- source: suite/innodb/t/partition.test:833
create table t (
   a int not null,
   b int generated always as (1) virtual not null,
   c int generated always as (1) virtual not null,
   key (c)
) engine=innodb partition by key (a) partitions 2;
--#
-- source: suite/innodb/t/partition.test:839
insert into t(a) values(1);
--#
-- source: suite/innodb/t/partition.test:840
select b from t group by c;
--#
-- source: suite/innodb/t/partition.test:845
create table t (
   a int not null,
   b blob generated always as ("a") virtual not null,
   c int generated always as (1) virtual not null,
   key (c)
) engine=innodb partition by key (a) partitions 2;
--#
-- source: suite/innodb/t/partition.test:861
CREATE TABLE t1 (
   col1 INT,
   col2 INT AS (col1) VIRTUAL NOT NULL,
   col3 INT AS (1) VIRTUAL,
   KEY (col3)
) ENGINE=INNODB PARTITION BY KEY (col1) PARTITIONS 2;
--#
-- source: suite/innodb/t/partition.test:868
CREATE TABLE t2 (col1 INTEGER);
--#
-- source: suite/innodb/t/partition.test:869
CREATE TABLE t3 (col1 INTEGER);
--#
-- source: suite/innodb/t/partition.test:871
CREATE TRIGGER t2_trig1 BEFORE INSERT ON t2 FOR EACH ROW
  INSERT INTO t3 SELECT col2 FROM t1 GROUP BY col3;
--#
-- source: suite/innodb/t/partition.test:875
INSERT IGNORE INTO t1(col1) values(NULL);
--#
-- source: suite/innodb/t/partition.test:881
DROP TRIGGER t2_trig1;
--#
-- source: suite/innodb/t/partition.test:890
CREATE TABLE t1(col1 INT AS(1), KEY(col1))
ENGINE=INNODB
PARTITION BY KEY(col1) PARTITIONS 2;
--#
-- source: suite/innodb/t/partition.test:895
SELECT * FROM t1 WHERE sha2(uuid_short(),256);
--#
-- source: suite/innodb/t/partition_autoinc.test:13
CREATE TABLE tr (
id INT NOT NULL AUTO_INCREMENT,
name VARCHAR(50),
purchased DATE,
KEY(id));
--#
-- source: suite/innodb/t/partition_autoinc.test:19
INSERT INTO tr VALUES
(1, 'desk organiser', '2003-10-15'),
(2, 'CD player', '1993-11-05'),
(3, 'TV set', '1996-03-10'),
(4, 'bookcase', '1982-01-10'),
(5, 'exercise bike', '2004-05-09'),
(6, 'sofa', '1987-06-05');
--#
-- source: suite/innodb/t/partition_autoinc.test:44
INSERT INTO t1 SELECT * FROM tr;
--#
-- source: suite/innodb/t/partition_autoinc.test:49
DELETE FROM t1 WHERE id = 6;
--#
-- source: suite/innodb/t/partition_autoinc.test:51
SELECT MAX(id) AS `Expect 5` FROM t1;
--#
-- source: suite/innodb/t/partition_autoinc.test:53
ALTER TABLE t1 ALGORITHM = INPLACE, ADD PARTITION (PARTITION p4 VALUES LESS THAN (2010), PARTITION p5 VALUES LESS THAN (2015));
--#
-- source: suite/innodb/t/partition_autoinc.test:59
INSERT INTO t1 VALUES (0, 'popcorn maker', '2010-11-22');
--#
-- source: suite/innodb/t/partition_autoinc.test:61
SELECT MAX(id) AS `Expect 7` FROM t1;
--#
-- source: suite/innodb/t/partition_autoinc.test:63
ALTER TABLE t1 ALGORITHM = INPLACE, ADD PARTITION (PARTITION p6 VALUES LESS THAN (2018), PARTITION p7 VALUES LESS THAN (2020));
--#
-- source: suite/innodb/t/partition_autoinc.test:73
INSERT INTO t1 VALUES
(0, 'aquarium', '2019-08-04'),
(0, 'study desk', '2016-06-18');
--#
-- source: suite/innodb/t/partition_autoinc.test:77
SELECT MAX(id) AS `Expect 9` FROM t1;
--#
-- source: suite/innodb/t/partition_autoinc.test:103
SELECT id FROM t1 PARTITION(p0);
--#
-- source: suite/innodb/t/partition_autoinc.test:104
SELECT id FROM t1 PARTITION(p1);
--#
-- source: suite/innodb/t/partition_autoinc.test:105
SELECT id FROM t1 PARTITION(p2);
--#
-- source: suite/innodb/t/partition_autoinc.test:106
SELECT id FROM t1 PARTITION(p3);
--#
-- source: suite/innodb/t/partition_autoinc.test:109
ALTER TABLE t1 ALGORITHM = INPLACE, DROP PARTITION p2;
--#
-- source: suite/innodb/t/partition_autoinc.test:115
INSERT INTO t1 VALUES (0, 'aquarium', '2001-07-02');
--#
-- source: suite/innodb/t/partition_autoinc.test:120
ALTER TABLE t1 ALGORITHM = INPLACE, DROP PARTITION p3;
--#
-- source: suite/innodb/t/partition_autoinc.test:124
SELECT MAX(id) AS `Expect 6` FROM t1;
--#
-- source: suite/innodb/t/partition_autoinc.test:128
INSERT INTO t1 VALUES(0, 'study desk', '1988-09-16');
--#
-- source: suite/innodb/t/partition_autoinc.test:130
SELECT MAX(id) AS `Expect 8` FROM t1;
--#
-- source: suite/innodb/t/partition_autoinc.test:132
ALTER TABLE t1 ALGORITHM = INPLACE, ADD PARTITION (PARTITION p3 VALUES LESS THAN (2008));
--#
-- source: suite/innodb/t/partition_autoinc.test:136
ALTER TABLE t1 ALGORITHM = INPLACE, DROP PARTITION p0;
--#
-- source: suite/innodb/t/partition_autoinc.test:146
INSERT INTO t1 VALUES(0, 'lava lamp', '2006-01-02');
--#
-- source: suite/innodb/t/partition_autoinc.test:150
DELETE FROM t1 WHERE id >= 0;
--#
-- source: suite/innodb/t/partition_autoinc.test:158
INSERT INTO t1 VALUES(0, 'lava lamp', '1992-01-15');
--#
-- source: suite/innodb/t/partition_autoinc.test:160
SELECT MAX(id) AS `Expect 10` FROM t1;
--#
-- source: suite/innodb/t/partition_autoinc.test:168
CREATE TABLE t1 (
id INT NOT NULL AUTO_INCREMENT,
name VARCHAR(50),
purchased DATE,
KEY(id))
PARTITION BY HASH( YEAR(purchased) ) PARTITIONS 4;
--#
-- source: suite/innodb/t/partition_autoinc.test:218
CREATE TABLE t1 (
id INT NOT NULL AUTO_INCREMENT,
name VARCHAR(50),
purchased DATE,
KEY(id))
PARTITION BY HASH( YEAR(purchased) ) PARTITIONS 8;
--#
-- source: suite/innodb/t/partition_autoinc.test:235
ALTER TABLE t1 ALGORITHM = INPLACE, COALESCE PARTITION 2;
--#
-- source: suite/innodb/t/partition_autoinc.test:247
ALTER TABLE t1 ALGORITHM = INPLACE, COALESCE PARTITION 4;
--#
-- source: suite/innodb/t/partition_autoinc.test:291
ALTER TABLE t1 ALGORITHM = INPLACE, REORGANIZE PARTITION p0, p1 INTO
(PARTITION p01 VALUES LESS THAN(1985), PARTITION p02 VALUES LESS THAN(1990),
PARTITION p11 VALUES LESS THAN(1993), PARTITION p12 VALUES LESS THAN(1995));
--#
-- source: suite/innodb/t/partition_autoinc.test:299
INSERT INTO t1 VALUES (0, 'popcorn maker', '2001-11-22');
--#
-- source: suite/innodb/t/partition_autoinc.test:305
ALTER TABLE t1 ALGORITHM = INPLACE, REORGANIZE PARTITION p2, p3 INTO
(PARTITION p21 VALUES LESS THAN(1997), PARTITION p22 VALUES LESS THAN(2000),
PARTITION p31 VALUES LESS THAN(2002), PARTITION p32 VALUES LESS THAN(2005));
--#
-- source: suite/innodb/t/partition_autoinc.test:313
INSERT INTO t1 VALUES
(0, 'aquarium', '2002-08-04'),
(0, 'study desk', '2004-06-18');
--#
-- source: suite/innodb/t/partition_autoinc.test:325
ALTER TABLE t1 ALGORITHM = INPLACE, REBUILD PARTITION p01, p02, p31, p32;
--#
-- source: suite/innodb/t/partition_autoinc.test:331
INSERT INTO t1 VALUES (0, 'lava lamp', '2000-12-10');
--#
-- source: suite/innodb/t/partition_autoinc.test:365
CREATE TABLE tp (
id INT NOT NULL AUTO_INCREMENT,
name VARCHAR(50),
purchased DATE,
KEY(id)) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/partition_autoinc.test:371
INSERT INTO tp VALUES (100, 'DVD player', '2002-03-21');
--#
-- source: suite/innodb/t/partition_autoinc.test:373
ALTER TABLE t1 EXCHANGE PARTITION p3 WITH TABLE tp;
--#
-- source: suite/innodb/t/partition_autoinc.test:380
INSERT INTO tp VALUES(0, 'DVD player', '2002-03-22');
--#
-- source: suite/innodb/t/partition_autoinc.test:381
INSERT INTO t1 VALUES(0, 'DVD player', '2002-03-23');
--#
-- source: suite/innodb/t/partition_autoinc.test:383
SELECT MAX(id) AS `Expect 101` FROM t1;
--#
-- source: suite/innodb/t/partition_autoinc.test:384
SELECT MAX(id) AS `Expect 101` FROM tp;
--#
-- source: suite/innodb/t/partition_autoinc.test:393
INSERT INTO tp VALUES(0, 'DVD player', '2002-03-24');
--#
-- source: suite/innodb/t/partition_autoinc.test:394
INSERT INTO t1 VALUES(0, 'DVD player', '2002-03-25');
--#
-- source: suite/innodb/t/partition_autoinc.test:396
SELECT MAX(id) AS `Expect 102` FROM t1;
--#
-- source: suite/innodb/t/partition_autoinc.test:397
SELECT MAX(id) AS `Expect 102` FROM tp;
--#
-- source: suite/innodb/t/partition_autoinc.test:399
DROP TABLE tp, t1;
--#
-- source: suite/innodb/t/partition_autoinc.test:429
INSERT INTO t1 VALUES
(0, 'popcorn maker', '2008-07-05'),
(0, 'lava lamp', '2009-01-23');
--#
-- source: suite/innodb/t/partition_autoinc.test:443
INSERT INTO t1 VALUES
(0, 'study desk', '2012-02-20');
--#
-- source: suite/innodb/t/partition_autoinc.test:448
DELETE FROM t1 WHERE id = 9;
--#
-- source: suite/innodb/t/partition_autoinc.test:458
INSERT INTO t1 VALUES
(0, 'study desk', '2009-05-06');
--#
-- source: suite/innodb/t/partition_autoinc.test:463
INSERT INTO t1 VALUES
(0, 'lava lamp', '2007-12-25'),
(0, 'lava lamp', '2007-12-26'),
(0, 'lava lamp', '2003-12-27');
--#
-- source: suite/innodb/t/partition_autoinc.test:480
INSERT INTO t1 VALUES(0, 'lava lamp', '2002-12-28');
--#
-- source: suite/innodb/t/partition_autoinc.test:482
SELECT MAX(id) AS `Expect 14` FROM t1;
--#
-- source: suite/innodb/t/partition_autoinc.test:484
ALTER TABLE t1 DROP PARTITION p21, p0;
--#
-- source: suite/innodb/t/partition_autoinc.test:490
INSERT INTO t1 VALUES
(0, 'lava lamp', '2005-12-30'),
(0, 'lava lamp', '2005-12-31');
--#
-- source: suite/innodb/t/partition_autoinc.test:494
SELECT MAX(id) AS `Expect 16` FROM t1;
--#
-- source: suite/innodb/t/partition_autoinc.test:500
DROP TABLE tr;
--#
-- source: suite/innodb/t/partition_debug.test:15
SELECT name, se_private_data FROM mysql.table_partitions;
--#
-- source: suite/innodb/t/partition_debug.test:19
ALTER TABLE t1 ADD PARTITION (PARTITION p_r13 VALUES IN ((741,377), (21,728)), PARTITION p_r23 VALUES IN ((102,337), (453,337), (-9,179)));
--#
-- source: suite/innodb/t/partition_import.test:9
CREATE SCHEMA `import80`;
--#
-- source: suite/innodb/t/partition_import.test:10
USE `import80`;
--#
-- source: suite/innodb/t/partition_import.test:12
CREATE TABLE `t5` (`c1` INT);
--#
-- source: suite/innodb/t/partition_import.test:13
INSERT INTO `t5` values (1);
--#
-- source: suite/innodb/t/partition_import.test:17
INSERT INTO `t6` values (1, 1);
--#
-- source: suite/innodb/t/partition_import.test:19
CREATE TABLE `t7` (`c1` INT) PARTITION BY KEY (`c1`) PARTITIONS 2;
--#
-- source: suite/innodb/t/partition_import.test:20
INSERT INTO `t7` values (1);
--#
-- source: suite/innodb/t/partition_import.test:24
INSERT INTO `t8` values (1, 1);
--#
-- source: suite/innodb/t/partition_import.test:26
FLUSH TABLES `t5`, `t6`, `t7`, `t8` FOR EXPORT;
--#
-- source: suite/innodb/t/partition_import.test:38
ALTER TABLE `t5` DISCARD TABLESPACE;
--#
-- source: suite/innodb/t/partition_import.test:39
ALTER TABLE `t6` DISCARD TABLESPACE;
--#
-- source: suite/innodb/t/partition_import.test:40
ALTER TABLE `t7` DISCARD TABLESPACE;
--#
-- source: suite/innodb/t/partition_import.test:41
ALTER TABLE `t8` DISCARD TABLESPACE;
--#
-- source: suite/innodb/t/partition_import.test:57
ALTER TABLE `t5` IMPORT TABLESPACE;
--#
-- source: suite/innodb/t/partition_import.test:60
ALTER TABLE `t6` IMPORT TABLESPACE;
--#
-- source: suite/innodb/t/partition_import.test:63
ALTER TABLE `t7` IMPORT TABLESPACE;
--#
-- source: suite/innodb/t/partition_import.test:64
select * from t7;
--#
-- source: suite/innodb/t/partition_import.test:66
ALTER TABLE `t8` IMPORT TABLESPACE;
--#
-- source: suite/innodb/t/partition_import.test:67
select * from t8;
--#
-- source: suite/innodb/t/partition_import.test:70
DROP TABLE `t5`, `t6`, t7, t8;
--#
-- source: suite/innodb/t/partition_import.test:71
USE `test`;
--#
-- source: suite/innodb/t/partition_import.test:72
DROP SCHEMA `import80`;
--#
-- source: suite/innodb/t/pct_cached_evict.test:8
SELECT cached.n_cached_pages AS n_cached_pages
FROM
information_schema.innodb_cached_indexes AS cached,
information_schema.innodb_indexes AS indexes,
information_schema.innodb_tables AS tables
WHERE
cached.index_id = indexes.index_id
AND cached.space_id = indexes.space
AND indexes.table_id = tables.table_id
AND tables.name LIKE '%pct_cached_evict';
--#
-- source: suite/innodb/t/pct_cached_evict.test:19
CREATE TABLE pct_cached_evict (a TEXT) ENGINE=INNODB;
--#
-- source: suite/innodb/t/pct_cached_evict.test:27
INSERT INTO pct_cached_evict VALUES (REPEAT('a', 1024));
--#
-- source: suite/innodb/t/pct_cached_evict.test:62
SELECT
                tables.name AS table_name,
                indexes.name AS index_name,
                cached.n_cached_pages AS n_cached_pages
                FROM
                information_schema.innodb_cached_indexes AS cached,
                information_schema.innodb_indexes AS indexes,
                information_schema.innodb_tables AS tables
                WHERE
                cached.index_id = indexes.index_id
                AND cached.space_id = indexes.space
                AND indexes.table_id = tables.table_id;
--#
-- source: suite/innodb/t/pct_cached_evict.test:75
SELECT * FROM information_schema.innodb_buffer_page;
--#
-- source: suite/innodb/t/pct_cached_evict.test:76
SELECT * FROM information_schema.innodb_buffer_pool_stats;
--#
-- source: suite/innodb/t/pct_cached_evict.test:80
DROP TABLE pct_cached_evict;
--#
-- source: suite/innodb/t/portability_basic.test:27
CREATE TABLE tab1(c1 int, c2 varchar(10)) TABLESPACE=ts1;
--#
-- source: suite/innodb/t/portability_basic.test:29
INSERT INTO tab1 VALUES(1, 'VISH');
--#
-- source: suite/innodb/t/portability_basic.test:31
CREATE TABLE tab2(c1 int, c2 varchar(10)) Engine=InnoDB;
--#
-- source: suite/innodb/t/portability_basic.test:33
INSERT INTO tab2 VALUES(2, 'VISH');
--#
-- source: suite/innodb/t/portability_basic.test:35
CREATE INDEX ix1 ON tab1(c2) USING BTREE;
--#
-- source: suite/innodb/t/portability_basic.test:37
CREATE INDEX ix1 ON tab2(c2) ;
--#
-- source: suite/innodb/t/portability_basic.test:44
SELECT  file_name,file_type,tablespace_name FROM 
        INFORMATION_SCHEMA.FILES 
        WHERE FILE_TYPE LIKE '%undo%';
--#
-- source: suite/innodb/t/portability_basic.test:74
SHOW CREATE TABLE tab1;
--#
-- source: suite/innodb/t/portability_basic.test:76
SHOW CREATE TABLE tab2;
--#
-- source: suite/innodb/t/portability_basic.test:91
SELECT name,space_type,state 
       FROM INFORMATION_SCHEMA.INNODB_TABLESPACES 
       WHERE space_type = 'Undo';
--#
-- source: suite/innodb/t/portability_basic.test:95
DELETE FROM tab1;
--#
-- source: suite/innodb/t/portability_basic.test:97
DELETE FROM tab2;
--#
-- source: suite/innodb/t/portability_basic.test:99
ALTER TABLE tab1 add column c3 varchar(10);
--#
-- source: suite/innodb/t/portability_basic.test:101
INSERT INTO tab1 VALUES(1, 'VISH','NATH');
--#
-- source: suite/innodb/t/portability_basic.test:130
DROP TABLE tab2;
--#
-- source: suite/innodb/t/portability_tablespace.test:71
empno INT, ename VARCHAR(30),sal NUMERIC(3))
ENGINE=InnoDB ROW_FORMAT=COMPRESSED
PARTITION by hash(empno) (
PARTITION P0 DATA DIRECTORY '$MYSQLD_OLD_REMOTE_DIR',
PARTITION P1 DATA DIRECTORY '$MYSQLD_OLD_REMOTE_DIR');
--#
-- source: suite/innodb/t/portability_tablespace.test:92
CREATE INDEX ix1 ON tab3(ename) USING BTREE;
--#
-- source: suite/innodb/t/portability_tablespace.test:94
INSERT INTO tab3 VALUES (100,'VISWANATH',100);
--#
-- source: suite/innodb/t/portability_tablespace.test:96
INSERT INTO tab3 VALUES (300,'VISWANATH',100);
--#
-- source: suite/innodb/t/portability_tablespace.test:103
SHOW CREATE TABLE tab3;
--#
-- source: suite/innodb/t/portability_tablespace.test:111
SELECT file_name,file_type,tablespace_name FROM INFORMATION_SCHEMA.FILES WHERE file_type LIKE '%undo%';
--#
-- source: suite/innodb/t/portability_tablespace.test:113
SELECT path FROM INFORMATION_SCHEMA.INNODB_DATAFILES WHERE path LIKE '%undo_0%' ORDER BY path;
--#
-- source: suite/innodb/t/portability_tablespace.test:165
SELECT @@innodb_undo_directory;
--#
-- source: suite/innodb/t/portability_tablespace.test:168
SELECT @@innodb_data_home_dir;
--#
-- source: suite/innodb/t/portability_tablespace.test:171
SELECT @@innodb_log_group_home_dir;
--#
-- source: suite/innodb/t/portability_tablespace.test:226
SELECT * FROM tab3;
--#
-- source: suite/innodb/t/portability_tablespace.test:232
DELETE FROM tab3;
--#
-- source: suite/innodb/t/portability_tablespace.test:234
ALTER TABLE tab3 ADD COLUMN c3 VARCHAR(15);
--#
-- source: suite/innodb/t/portability_tablespace.test:240
INSERT INTO tab3 VALUES (100,'VISWANATH',100,'New Column');
--#
-- source: suite/innodb/t/portability_tablespace.test:242
INSERT INTO tab3 VALUES (300,'VISWANATH',100,'New Column');
--#
-- source: suite/innodb/t/portability_tablespace.test:266
CREATE TABLE tab4(c1 int, c2 varchar(10)) TABLESPACE=ts2;
--#
-- source: suite/innodb/t/portability_tablespace.test:268
SHOW CREATE TABLE tab4;
--#
-- source: suite/innodb/t/portability_tablespace.test:270
INSERT INTO tab4 VALUES(1, 'VISH');
--#
-- source: suite/innodb/t/portability_tablespace.test:276
CREATE TABLE tab5(c1 int, c2 varchar(10)) TABLESPACE=ts3;
--#
-- source: suite/innodb/t/portability_tablespace.test:278
SHOW CREATE TABLE tab5;
--#
-- source: suite/innodb/t/portability_tablespace.test:280
INSERT INTO tab5 VALUES(1, 'VISH');
--#
-- source: suite/innodb/t/portability_tablespace.test:348
SHOW VARIABLES LIKE '%directories%';
--#
-- source: suite/innodb/t/portability_tablespace.test:354
CREATE TABLE tab6(c1 int, c2 varchar(10)) TABLESPACE=ts4;
--#
-- source: suite/innodb/t/portability_tablespace.test:356
INSERT INTO tab6 VALUES(1, 'VISH');
--#
-- source: suite/innodb/t/portability_tablespace.test:361
DELETE FROM tab4;
--#
-- source: suite/innodb/t/portability_tablespace.test:363
DELETE FROM tab5;
--#
-- source: suite/innodb/t/portability_tablespace.test:365
DELETE FROM tab6;
--#
-- source: suite/innodb/t/portability_tablespace.test:367
SELECT ENGINE, TABLESPACE_NAME FROM INFORMATION_SCHEMA.FILES ORDER BY TABLESPACE_NAME;
--#
-- source: suite/innodb/t/portability_tablespace.test:370
DROP TABLE tab3;
--#
-- source: suite/innodb/t/portability_tablespace.test:372
DROP TABLE tab4;
--#
-- source: suite/innodb/t/portability_tablespace.test:376
DROP TABLE tab6;
--#
-- source: suite/innodb/t/portability_tablespace.test:386
call mtr.add_suppression("Scan path '.*' is ignored because it is a sub-directory of");
--#
-- source: suite/innodb/t/portability_tablespace.test:388
call mtr.add_suppression("\\[ERROR\\].* Cannot create tablespace .* because the directory is not a valid location. The DATAFILE location must be in a known directory");
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:19
CREATE TABLE tab(c1 int);
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:21
INSERT INTO tab VALUES(10);
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:62
SHOW CREATE TABLE purchase;
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:67
SELECT TABLESPACE_NAME,FILE_TYPE,TABLE_NAME,ENGINE FROM INFORMATION_SCHEMA.FILES ORDER BY TABLESPACE_NAME,FILE_TYPE,TABLE_NAME,ENGINE;
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:114
DELETE FROM purchase;
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:119
ALTER TABLE tab4 ADD COLUMN c3 VARCHAR(15);
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:125
INSERT INTO tab3 VALUES (100,'VISWANATH',100,'Test1');
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:127
INSERT INTO tab3 VALUES (300,'VISWANATH',101,'Test2');
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:129
INSERT INTO tab4 VALUES(2, 'VISH', 'NATH');
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:131
INSERT INTO purchase VALUES(1,'1980-05-31');
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:132
INSERT INTO purchase VALUES(2,'1999-05-31');
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:133
INSERT INTO purchase VALUES(3,'1998-05-31');
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:134
INSERT INTO purchase VALUES(4,'1979-05-31');
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:135
INSERT INTO purchase VALUES(5,'1978-05-31');
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:136
INSERT INTO purchase VALUES(6,'1997-05-31');
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:144
SELECT * FROM tab4;
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:146
SELECT * FROM purchase;
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:228
ALTER TABLE tab3 ADD COLUMN c4 VARCHAR(15);
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:230
ALTER TABLE tab4 DROP COLUMN c3;
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:236
INSERT INTO tab3 VALUES (100,'VISWANATH',100,'Test1','Check1');
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:238
INSERT INTO tab3 VALUES (300,'VISWANATH',100,'Test1','Check2');
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:240
INSERT INTO tab4 VALUES(2, 'VISH');
--#
-- source: suite/innodb/t/portability_tablespace_linux.test:266
DROP TABLE purchase;
--#
-- source: suite/innodb/t/portability_tablespace_windows.test:60
SELECT TABLESPACE_NAME,FILE_TYPE,TABLE_NAME,ENGINE FROM INFORMATION_SCHEMA.FILES;
--#
-- source: suite/innodb/t/portability_tablespace_windows.test:120
INSERT INTO tab3 VALUES (300,'VISWANATH',100,'Test2');
--#
-- source: suite/innodb/t/portability_tablespace_windows.test:231
INSERT INTO tab3 VALUES (300,'VISWANATH',100,'Test2','Check2');
--#
-- source: suite/innodb/t/readahead.test:5
CREATE TABLE t1 (a INT NOT NULL, d INT NOT NULL, b BLOB NOT NULL, c
TEXT, INDEX(d), INDEX(a),  KEY (b(10), a, d), INDEX(c(120), b(120)),
INDEX(b(5), c(10), a) ) charset latin1 ENGINE=INNODB  ROW_FORMAT=COMPRESSED
KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb/t/readahead.test:19
call mtr.add_suppression("\\[ERROR\\].* '.*t1.ibd' read failed! - attempted to read 4 bytes, read only 0 bytes at offset 16418");
--#
-- source: suite/innodb/t/readahead.test:20
call mtr.add_suppression("\\[Warning\\].* Ignoring '.*t1.ibd' invalid tablespace ID in the header");
--#
-- source: suite/innodb/t/readonly.test:8
CREATE TABLE t1(a int PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/readonly.test:9
CREATE TABLE t2(b int PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/readonly.test:17
UPDATE t1,t2 SET t1.a = 2, t2.b = 2 WHERE t1.a = 1;
--#
-- source: suite/innodb/t/readonly.test:68
CREATE TABLE parent(pk INT PRIMARY KEY);
--#
-- source: suite/innodb/t/readonly.test:69
CREATE TABLE child(fk INT, CONSTRAINT c FOREIGN KEY (fk) REFERENCES parent (pk));
--#
-- source: suite/innodb/t/rec_offsets.test:3
CREATE TABLE t (
  id INT PRIMARY KEY,
   c0 INT,   c1 INT,   c2 INT,   c3 INT,   c4 INT,   c5 INT,   c6 INT,   c7 INT,   c8 INT,   c9 INT,
  c10 INT,  c11 INT,  c12 INT,  c13 INT,  c14 INT,  c15 INT,  c16 INT,  c17 INT,  c18 INT,  c19 INT,
  c20 INT,  c21 INT,  c22 INT,  c23 INT,  c24 INT,  c25 INT,  c26 INT,  c27 INT,  c28 INT,  c29 INT,
  c30 INT,  c31 INT,  c32 INT,  c33 INT,  c34 INT,  c35 INT,  c36 INT,  c37 INT,  c38 INT,  c39 INT,
  c40 INT,  c41 INT,  c42 INT,  c43 INT,  c44 INT,  c45 INT,  c46 INT,  c47 INT,  c48 INT,  c49 INT,
  c50 INT,  c51 INT,  c52 INT,  c53 INT,  c54 INT,  c55 INT,  c56 INT,  c57 INT,  c58 INT,  c59 INT,
  c60 INT,  c61 INT,  c62 INT,  c63 INT,  c64 INT,  c65 INT,  c66 INT,  c67 INT,  c68 INT,  c69 INT,
  c70 INT,  c71 INT,  c72 INT,  c73 INT,  c74 INT,  c75 INT,  c76 INT,  c77 INT,  c78 INT,  c79 INT,
  c80 INT,  c81 INT,  c82 INT,  c83 INT,  c84 INT,  c85 INT,  c86 INT,  c87 INT,  c88 INT,  c89 INT,
  c90 INT,  c91 INT,  c92 INT,  c93 INT,  c94 INT,  c95 INT,  c96 INT,  c97 INT,  c98 INT,  c99 INT,
  c100 INT UNIQUE KEY
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/rec_offsets.test:25
INSERT INTO t (id,c100) VALUES (1,1);
--#
-- source: suite/innodb/t/rec_offsets.test:27
INSERT INTO t (id,c100) VALUES (2,1);
--#
-- source: suite/innodb/t/records_in_range.test:9
CREATE TABLE records_in_range_test (
	c1 VARCHAR(16),
	c2 VARCHAR(512),
	PRIMARY KEY (c1)
) ENGINE=INNODB;
--#
-- source: suite/innodb/t/records_in_range.test:17
INSERT INTO records_in_range_test VALUES
('ccc', REPEAT('v', 512)),
('kkk01', REPEAT('v', 512)),
('kkk02', REPEAT('v', 512)),
('kkk03', REPEAT('v', 512)),
('kkk04', REPEAT('v', 512)),
('kkk05', REPEAT('v', 512)),
('kkk06', REPEAT('v', 512)),
('kkk07', REPEAT('v', 512)),
('kkk08', REPEAT('v', 512)),
('mmm', REPEAT('v', 512)),
('nnn', REPEAT('v', 512)),
('uuu01', REPEAT('v', 512)),
('uuu02', REPEAT('v', 512)),
('uuu03', REPEAT('v', 512)),
('uuu04', REPEAT('v', 512)),
('uuu05', REPEAT('v', 512)),
('uuu06', REPEAT('v', 512)),
('uuu07', REPEAT('v', 512)),
('uuu08', REPEAT('v', 512)),
('xxx', REPEAT('v', 512));
--#
-- source: suite/innodb/t/records_in_range.test:39
ANALYZE TABLE records_in_range_test;
--#
-- source: suite/innodb/t/records_in_range.test:45
SELECT index_name, stat_name, stat_value
FROM mysql.innodb_index_stats
WHERE
table_name='records_in_range_test' AND stat_name = 'n_leaf_pages';
--#
-- source: suite/innodb/t/records_in_range.test:54
SELECT index_name, stat_name, stat_value
FROM mysql.innodb_index_stats
WHERE
table_name='records_in_range_test' AND stat_name = 'size';
--#
-- source: suite/innodb/t/records_in_range.test:61
SET SESSION DEBUG='+d,print_btr_estimate_n_rows_in_range_return_value';
--#
-- source: suite/innodb/t/records_in_range.test:72
SELECT COUNT(*) FROM records_in_range_test WHERE c1 < 'aaa';
--#
-- source: suite/innodb/t/records_in_range.test:73
SELECT COUNT(*) FROM records_in_range_test WHERE c1 < 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:74
SELECT COUNT(*) FROM records_in_range_test WHERE c1 < 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:75
SELECT COUNT(*) FROM records_in_range_test WHERE c1 < 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:76
SELECT COUNT(*) FROM records_in_range_test WHERE c1 < 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:77
SELECT COUNT(*) FROM records_in_range_test WHERE c1 < 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:78
SELECT COUNT(*) FROM records_in_range_test WHERE c1 < 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:79
SELECT COUNT(*) FROM records_in_range_test WHERE c1 < 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:84
SELECT COUNT(*) FROM records_in_range_test WHERE c1 <= 'aaa';
--#
-- source: suite/innodb/t/records_in_range.test:85
SELECT COUNT(*) FROM records_in_range_test WHERE c1 <= 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:86
SELECT COUNT(*) FROM records_in_range_test WHERE c1 <= 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:87
SELECT COUNT(*) FROM records_in_range_test WHERE c1 <= 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:88
SELECT COUNT(*) FROM records_in_range_test WHERE c1 <= 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:89
SELECT COUNT(*) FROM records_in_range_test WHERE c1 <= 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:90
SELECT COUNT(*) FROM records_in_range_test WHERE c1 <= 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:91
SELECT COUNT(*) FROM records_in_range_test WHERE c1 <= 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:96
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'aaa';
--#
-- source: suite/innodb/t/records_in_range.test:97
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:98
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:99
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:100
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:101
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:102
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:103
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:108
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'aaa';
--#
-- source: suite/innodb/t/records_in_range.test:109
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:110
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:111
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:112
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:113
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:114
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:115
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:123
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'aaa' AND c1 < 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:124
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'aaa' AND c1 < 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:125
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'aaa' AND c1 < 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:126
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'aaa' AND c1 < 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:127
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'aaa' AND c1 < 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:128
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'aaa' AND c1 < 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:129
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'aaa' AND c1 < 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:130
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'aaa' AND c1 < 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:132
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'ccc' AND c1 < 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:133
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'ccc' AND c1 < 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:134
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'ccc' AND c1 < 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:135
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'ccc' AND c1 < 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:136
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'ccc' AND c1 < 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:137
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'ccc' AND c1 < 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:138
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'ccc' AND c1 < 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:139
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'ccc' AND c1 < 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:141
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'eee' AND c1 < 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:142
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'eee' AND c1 < 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:143
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'eee' AND c1 < 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:144
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'eee' AND c1 < 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:145
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'eee' AND c1 < 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:146
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'eee' AND c1 < 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:147
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'eee' AND c1 < 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:148
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'eee' AND c1 < 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:150
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'mmm' AND c1 < 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:151
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'mmm' AND c1 < 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:152
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'mmm' AND c1 < 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:153
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'mmm' AND c1 < 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:154
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'mmm' AND c1 < 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:155
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'mmm' AND c1 < 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:156
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'mmm' AND c1 < 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:157
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'mmm' AND c1 < 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:159
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'nnn' AND c1 < 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:160
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'nnn' AND c1 < 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:161
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'nnn' AND c1 < 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:162
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'nnn' AND c1 < 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:163
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'nnn' AND c1 < 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:164
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'nnn' AND c1 < 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:165
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'nnn' AND c1 < 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:166
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'nnn' AND c1 < 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:168
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'qqq' AND c1 < 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:169
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'qqq' AND c1 < 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:170
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'qqq' AND c1 < 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:171
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'qqq' AND c1 < 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:172
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'qqq' AND c1 < 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:173
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'qqq' AND c1 < 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:174
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'qqq' AND c1 < 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:175
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'qqq' AND c1 < 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:177
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'xxx' AND c1 < 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:178
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'xxx' AND c1 < 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:179
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'xxx' AND c1 < 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:180
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'xxx' AND c1 < 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:181
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'xxx' AND c1 < 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:182
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'xxx' AND c1 < 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:183
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'xxx' AND c1 < 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:184
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'xxx' AND c1 < 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:186
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'zzz' AND c1 < 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:187
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'zzz' AND c1 < 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:188
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'zzz' AND c1 < 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:189
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'zzz' AND c1 < 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:190
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'zzz' AND c1 < 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:191
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'zzz' AND c1 < 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:192
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'zzz' AND c1 < 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:193
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'zzz' AND c1 < 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:201
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'aaa' AND c1 < 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:202
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'aaa' AND c1 < 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:203
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'aaa' AND c1 < 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:204
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'aaa' AND c1 < 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:205
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'aaa' AND c1 < 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:206
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'aaa' AND c1 < 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:207
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'aaa' AND c1 < 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:208
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'aaa' AND c1 < 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:210
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'ccc' AND c1 < 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:211
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'ccc' AND c1 < 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:212
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'ccc' AND c1 < 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:213
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'ccc' AND c1 < 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:214
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'ccc' AND c1 < 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:215
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'ccc' AND c1 < 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:216
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'ccc' AND c1 < 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:217
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'ccc' AND c1 < 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:219
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'eee' AND c1 < 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:220
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'eee' AND c1 < 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:221
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'eee' AND c1 < 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:222
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'eee' AND c1 < 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:223
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'eee' AND c1 < 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:224
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'eee' AND c1 < 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:225
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'eee' AND c1 < 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:226
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'eee' AND c1 < 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:228
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'mmm' AND c1 < 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:229
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'mmm' AND c1 < 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:230
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'mmm' AND c1 < 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:231
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'mmm' AND c1 < 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:232
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'mmm' AND c1 < 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:233
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'mmm' AND c1 < 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:234
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'mmm' AND c1 < 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:235
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'mmm' AND c1 < 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:237
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'nnn' AND c1 < 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:238
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'nnn' AND c1 < 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:239
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'nnn' AND c1 < 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:240
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'nnn' AND c1 < 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:241
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'nnn' AND c1 < 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:242
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'nnn' AND c1 < 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:243
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'nnn' AND c1 < 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:244
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'nnn' AND c1 < 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:246
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'qqq' AND c1 < 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:247
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'qqq' AND c1 < 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:248
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'qqq' AND c1 < 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:249
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'qqq' AND c1 < 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:250
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'qqq' AND c1 < 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:251
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'qqq' AND c1 < 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:252
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'qqq' AND c1 < 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:253
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'qqq' AND c1 < 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:255
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'xxx' AND c1 < 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:256
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'xxx' AND c1 < 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:257
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'xxx' AND c1 < 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:258
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'xxx' AND c1 < 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:259
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'xxx' AND c1 < 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:260
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'xxx' AND c1 < 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:261
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'xxx' AND c1 < 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:262
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'xxx' AND c1 < 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:264
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'zzz' AND c1 < 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:265
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'zzz' AND c1 < 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:266
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'zzz' AND c1 < 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:267
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'zzz' AND c1 < 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:268
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'zzz' AND c1 < 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:269
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'zzz' AND c1 < 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:270
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'zzz' AND c1 < 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:271
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'zzz' AND c1 < 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:279
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'aaa' AND c1 <= 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:280
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'aaa' AND c1 <= 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:281
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'aaa' AND c1 <= 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:282
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'aaa' AND c1 <= 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:283
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'aaa' AND c1 <= 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:284
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'aaa' AND c1 <= 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:285
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'aaa' AND c1 <= 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:286
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'aaa' AND c1 <= 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:288
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'ccc' AND c1 <= 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:289
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'ccc' AND c1 <= 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:290
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'ccc' AND c1 <= 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:291
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'ccc' AND c1 <= 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:292
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'ccc' AND c1 <= 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:293
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'ccc' AND c1 <= 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:294
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'ccc' AND c1 <= 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:295
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'ccc' AND c1 <= 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:297
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'eee' AND c1 <= 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:298
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'eee' AND c1 <= 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:299
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'eee' AND c1 <= 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:300
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'eee' AND c1 <= 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:301
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'eee' AND c1 <= 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:302
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'eee' AND c1 <= 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:303
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'eee' AND c1 <= 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:304
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'eee' AND c1 <= 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:306
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'mmm' AND c1 <= 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:307
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'mmm' AND c1 <= 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:308
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'mmm' AND c1 <= 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:309
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'mmm' AND c1 <= 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:310
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'mmm' AND c1 <= 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:311
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'mmm' AND c1 <= 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:312
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'mmm' AND c1 <= 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:313
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'mmm' AND c1 <= 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:315
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'nnn' AND c1 <= 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:316
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'nnn' AND c1 <= 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:317
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'nnn' AND c1 <= 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:318
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'nnn' AND c1 <= 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:319
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'nnn' AND c1 <= 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:320
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'nnn' AND c1 <= 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:321
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'nnn' AND c1 <= 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:322
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'nnn' AND c1 <= 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:324
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'qqq' AND c1 <= 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:325
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'qqq' AND c1 <= 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:326
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'qqq' AND c1 <= 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:327
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'qqq' AND c1 <= 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:328
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'qqq' AND c1 <= 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:329
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'qqq' AND c1 <= 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:330
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'qqq' AND c1 <= 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:331
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'qqq' AND c1 <= 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:333
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'xxx' AND c1 <= 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:334
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'xxx' AND c1 <= 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:335
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'xxx' AND c1 <= 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:336
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'xxx' AND c1 <= 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:337
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'xxx' AND c1 <= 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:338
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'xxx' AND c1 <= 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:339
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'xxx' AND c1 <= 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:340
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'xxx' AND c1 <= 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:342
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'zzz' AND c1 <= 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:343
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'zzz' AND c1 <= 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:344
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'zzz' AND c1 <= 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:345
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'zzz' AND c1 <= 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:346
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'zzz' AND c1 <= 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:347
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'zzz' AND c1 <= 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:348
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'zzz' AND c1 <= 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:349
SELECT COUNT(*) FROM records_in_range_test WHERE c1 > 'zzz' AND c1 <= 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:357
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'aaa' AND c1 <= 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:358
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'aaa' AND c1 <= 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:359
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'aaa' AND c1 <= 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:360
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'aaa' AND c1 <= 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:361
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'aaa' AND c1 <= 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:362
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'aaa' AND c1 <= 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:363
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'aaa' AND c1 <= 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:364
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'aaa' AND c1 <= 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:366
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'ccc' AND c1 <= 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:367
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'ccc' AND c1 <= 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:368
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'ccc' AND c1 <= 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:369
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'ccc' AND c1 <= 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:370
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'ccc' AND c1 <= 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:371
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'ccc' AND c1 <= 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:372
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'ccc' AND c1 <= 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:373
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'ccc' AND c1 <= 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:375
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'eee' AND c1 <= 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:376
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'eee' AND c1 <= 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:377
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'eee' AND c1 <= 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:378
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'eee' AND c1 <= 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:379
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'eee' AND c1 <= 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:380
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'eee' AND c1 <= 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:381
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'eee' AND c1 <= 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:382
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'eee' AND c1 <= 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:384
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'mmm' AND c1 <= 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:385
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'mmm' AND c1 <= 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:386
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'mmm' AND c1 <= 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:387
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'mmm' AND c1 <= 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:388
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'mmm' AND c1 <= 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:389
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'mmm' AND c1 <= 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:390
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'mmm' AND c1 <= 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:391
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'mmm' AND c1 <= 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:393
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'nnn' AND c1 <= 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:394
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'nnn' AND c1 <= 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:395
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'nnn' AND c1 <= 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:396
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'nnn' AND c1 <= 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:397
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'nnn' AND c1 <= 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:398
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'nnn' AND c1 <= 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:399
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'nnn' AND c1 <= 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:400
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'nnn' AND c1 <= 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:402
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'qqq' AND c1 <= 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:403
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'qqq' AND c1 <= 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:404
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'qqq' AND c1 <= 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:405
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'qqq' AND c1 <= 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:406
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'qqq' AND c1 <= 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:407
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'qqq' AND c1 <= 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:408
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'qqq' AND c1 <= 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:409
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'qqq' AND c1 <= 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:411
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'xxx' AND c1 <= 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:412
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'xxx' AND c1 <= 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:413
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'xxx' AND c1 <= 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:414
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'xxx' AND c1 <= 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:415
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'xxx' AND c1 <= 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:416
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'xxx' AND c1 <= 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:417
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'xxx' AND c1 <= 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:418
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'xxx' AND c1 <= 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:420
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'zzz' AND c1 <= 'bbb';
--#
-- source: suite/innodb/t/records_in_range.test:421
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'zzz' AND c1 <= 'ccc';
--#
-- source: suite/innodb/t/records_in_range.test:422
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'zzz' AND c1 <= 'eee';
--#
-- source: suite/innodb/t/records_in_range.test:423
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'zzz' AND c1 <= 'mmm';
--#
-- source: suite/innodb/t/records_in_range.test:424
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'zzz' AND c1 <= 'nnn';
--#
-- source: suite/innodb/t/records_in_range.test:425
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'zzz' AND c1 <= 'qqq';
--#
-- source: suite/innodb/t/records_in_range.test:426
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'zzz' AND c1 <= 'xxx';
--#
-- source: suite/innodb/t/records_in_range.test:427
SELECT COUNT(*) FROM records_in_range_test WHERE c1 >= 'zzz' AND c1 <= 'zzz';
--#
-- source: suite/innodb/t/records_in_range.test:429
SET SESSION DEBUG='-d,print_btr_estimate_n_rows_in_range_return_value';
--#
-- source: suite/innodb/t/records_in_range.test:431
DROP TABLE records_in_range_test;
--#
-- source: suite/innodb/t/recover_xa_insert_only_trx.test:2
CALL mtr.add_suppression("Found 1 prepared XA transactions");
--#
-- source: suite/innodb/t/recover_xa_insert_only_trx.test:4
CALL mtr.add_suppression("innodb_force_recovery is on");
--#
-- source: suite/innodb/t/recover_xa_insert_only_trx.test:5
CALL mtr.add_suppression("Failed to compress the gtid_executed table");
--#
-- source: suite/innodb/t/recover_xa_insert_only_trx.test:12
XA BEGIN 'trx1';
--#
-- source: suite/innodb/t/recovery_ibuf_redo_overflow.test:4
CREATE TABLE `t1` (
  `id` int NOT NULL,
  `val` int NOT NULL,
  PRIMARY KEY (`id`)
);
--#
-- source: suite/innodb/t/recovery_ibuf_redo_overflow.test:14
INSERT INTO t1 SELECT id+(SELECT MAX(id) FROM t1),0 FROM t1;
--#
-- source: suite/innodb/t/recovery_ibuf_redo_overflow.test:18
UPDATE t1 SET val=id;
--#
-- source: suite/innodb/t/recovery_ibuf_redo_overflow.test:19
CREATE INDEX by_val ON t1(val);
--#
-- source: suite/innodb/t/recovery_ibuf_redo_overflow.test:24
SELECT @@GLOBAL.innodb_buffer_pool_size/1024/16;
--#
-- source: suite/innodb/t/recovery_ibuf_redo_overflow.test:46
SELECT `count`>6150000
  FROM INFORMATION_SCHEMA.INNODB_METRICS
  WHERE NAME LIKE 'log_lsn_checkpoint_age';
--#
-- source: suite/innodb/t/recovery_small_bp_read_deadlock.test:16
CREATE TABLE `t1` (
  `id` int NOT NULL,
  `val` int NOT NULL,
  `str` char(8),
  PRIMARY KEY (`id`)
);
--#
-- source: suite/innodb/t/recovery_small_bp_read_deadlock.test:22
INSERT INTO t1 VALUES (1,1,repeat('a',2));
--#
-- source: suite/innodb/t/recovery_small_bp_read_deadlock.test:26
INSERT INTO t1 SELECT id+(SELECT MAX(id) FROM t1),0,str FROM t1;
--#
-- source: suite/innodb/t/recovery_small_bp_read_deadlock.test:37
UPDATE t1 SET val=val+10 WHERE id MOD 60 = 1;
--#
-- source: suite/innodb/t/recovery_small_bp_read_deadlock.test:38
DELETE FROM t1 WHERE id MOD 47 = 1;
--#
-- source: suite/innodb/t/recovery_small_bp_read_deadlock.test:39
DELETE FROM t1 WHERE id MOD 19 = 1;
--#
-- source: suite/innodb/t/recovery_small_bp_read_deadlock.test:40
DELETE FROM t1 WHERE id MOD 15 = 1;
--#
-- source: suite/innodb/t/recovery_small_bp_read_deadlock.test:41
DELETE FROM t1 WHERE id MOD 11 = 1;
--#
-- source: suite/innodb/t/recovery_small_bp_read_deadlock.test:42
DELETE FROM t1 WHERE id MOD 9 = 1;
--#
-- source: suite/innodb/t/recovery_small_bp_read_deadlock.test:43
DELETE FROM t1 WHERE id MOD 7 = 1;
--#
-- source: suite/innodb/t/redo_log_archive_01.test:37
SELECT innodb_redo_log_archive_start('label1');
--#
-- source: suite/innodb/t/redo_log_archive_01.test:38
SELECT innodb_redo_log_archive_stop();
--#
-- source: suite/innodb/t/redo_log_archive_01.test:48
DO innodb_redo_log_archive_start('label1');
--#
-- source: suite/innodb/t/redo_log_archive_01.test:49
DO innodb_redo_log_archive_stop();
--#
-- source: suite/innodb/t/redo_log_archive_01.test:59
DO innodb_redo_log_archive_start('label1', NULL);
--#
-- source: suite/innodb/t/redo_log_archive_01.test:70
DO innodb_redo_log_archive_start('label1', '');
--#
-- source: suite/innodb/t/redo_log_archive_01.test:102
CREATE TABLE db1.t1(id int, b longblob) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/redo_log_archive_01.test:103
INSERT INTO db1.t1 VALUES(1, repeat(1, 22*1024*1024));
--#
-- source: suite/innodb/t/redo_log_archive_01.test:104
DELETE FROM db1.t1;
--#
-- source: suite/innodb/t/redo_log_archive_01.test:132
GRANT INNODB_REDO_LOG_ARCHIVE ON *.* TO mysqltest_u1@localhost;
--#
-- source: suite/innodb/t/redo_log_archive_01.test:158
SHOW GRANTS FOR mysqltest_u1@localhost;
--#
-- source: suite/innodb/t/redo_log_archive_02.test:27
DO innodb_redo_log_archive_start();
--#
-- source: suite/innodb/t/redo_log_archive_02.test:29
DO innodb_redo_log_archive_start(NULL);
--#
-- source: suite/innodb/t/redo_log_archive_02.test:31
DO innodb_redo_log_archive_start(1);
--#
-- source: suite/innodb/t/redo_log_archive_02.test:33
DO innodb_redo_log_archive_start('', 1);
--#
-- source: suite/innodb/t/redo_log_archive_02.test:35
DO innodb_redo_log_archive_start('', '', '');
--#
-- source: suite/innodb/t/redo_log_archive_02.test:37
DO innodb_redo_log_archive_stop(NULL);
--#
-- source: suite/innodb/t/redo_log_archive_02.test:39
DO innodb_redo_log_archive_stop(1);
--#
-- source: suite/innodb/t/redo_log_archive_02.test:41
DO innodb_redo_log_archive_stop('');
--#
-- source: suite/innodb/t/redo_log_archive_02.test:82
DO innodb_redo_log_archive_start('no-such-label');
--#
-- source: suite/innodb/t/redo_log_archive_02.test:91
DO innodb_redo_log_archive_start('label1', 'tmp/tmp');
--#
-- source: suite/innodb/t/redo_log_archive_02.test:203
DO innodb_redo_log_archive_start('1');
--#
-- source: suite/innodb/t/redo_log_archive_02.test:207
DO innodb_redo_log_archive_start('2');
--#
-- source: suite/innodb/t/redo_log_archive_02.test:211
DO innodb_redo_log_archive_start('3');
--#
-- source: suite/innodb/t/redo_log_archive_02.test:215
DO innodb_redo_log_archive_start('4');
--#
-- source: suite/innodb/t/redo_log_archive_02.test:219
DO innodb_redo_log_archive_start('5');
--#
-- source: suite/innodb/t/redo_log_archive_02.test:223
DO innodb_redo_log_archive_start('6');
--#
-- source: suite/innodb/t/redo_log_archive_02.test:227
DO innodb_redo_log_archive_start('7');
--#
-- source: suite/innodb/t/redo_log_archive_02.test:231
DO innodb_redo_log_archive_start('8');
--#
-- source: suite/innodb/t/redo_log_archive_02.test:235
DO innodb_redo_log_archive_start('9');
--#
-- source: suite/innodb/t/redo_log_archive_02.test:323
DO innodb_redo_log_archive_start('label2');
--#
-- source: suite/innodb/t/redo_log_archive_02.test:391
DO innodb_redo_log_archive_start("label1");
--#
-- source: suite/innodb/t/redo_log_archive_02.test:406
SELECT * FROM performance_schema.global_status WHERE variable_name like 'Innodb_redo_log_enabled';
--#
-- source: suite/innodb/t/redo_log_archive_03.test:28
SET @@session.debug = '+d,redo_log_archive_bad_alloc';
--#
-- source: suite/innodb/t/redo_log_archive_03.test:31
SET @@session.debug = '-d,redo_log_archive_bad_alloc';
--#
-- source: suite/innodb/t/redo_log_archive_03.test:41
SET @@session.debug = '+d,innodb_redo_log_archive_start_timeout';
--#
-- source: suite/innodb/t/redo_log_archive_03.test:44
SET @@session.debug = '-d,innodb_redo_log_archive_start_timeout';
--#
-- source: suite/innodb/t/redo_log_archive_04.test:20
SELECT @@global.innodb_redo_log_archive_dirs;
--#
-- source: suite/innodb/t/redo_log_archive_04.test:27
DO innodb_redo_log_archive_start('command_line_label');
--#
-- source: suite/innodb/t/redo_log_archive_05.test:20
CALL mtr.add_suppression("Retry attempts for writing partial data failed");
--#
-- source: suite/innodb/t/redo_log_archive_05.test:21
CALL mtr.add_suppression("bytes should have been written, only");
--#
-- source: suite/innodb/t/redo_log_archive_05.test:22
CALL mtr.add_suppression("Error number .* means");
--#
-- source: suite/innodb/t/redo_log_disable.test:10
SHOW STATUS LIKE 'Innodb_redo_log_enabled';
--#
-- source: suite/innodb/t/redo_log_disable.test:32
CREATE USER 'user_redo'@'localhost' IDENTIFIED BY '123';
--#
-- source: suite/innodb/t/redo_log_disable.test:34
GRANT SELECT ON performance_schema.* to 'user_redo'@'localhost';
--#
-- source: suite/innodb/t/redo_log_disable.test:50
GRANT INNODB_REDO_LOG_ENABLE ON *.* TO 'user_redo'@'localhost';
--#
-- source: suite/innodb/t/redo_log_disable.test:67
DROP USER 'user_redo'@'localhost';
--#
-- source: suite/innodb/t/redo_log_encryption_disabled.test:21
CREATE TABLE t1 (a BIGINT PRIMARY KEY, b LONGBLOB) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/redo_log_encryption_disabled.test:32
INSERT INTO t1 VALUES (1, REPEAT('b', 6*512*512));
--#
-- source: suite/innodb/t/redo_log_encryption_disabled.test:41
INSERT INTO t1 VALUES (2, REPEAT('c', 6*512*512));
--#
-- source: suite/innodb/t/redo_log_encryption_disabled.test:43
SELECT a, LEFT(b, 8) FROM t1 ORDER BY a;
--#
-- source: suite/innodb/t/redo_log_encryption_read_only.test:33
SELECT a, LEFT(b, 8) FROM t1;
--#
-- source: suite/innodb/t/rename_fk_1.test:8
show create table child;
--#
-- source: suite/innodb/t/rename_fk_1.test:11
SELECT * FROM INFORMATION_SCHEMA.INNODB_FOREIGN_COLS;
--#
-- source: suite/innodb/t/rename_fk_1.test:13
CREATE TABLE parent0 (pk INT PRIMARY KEY);
--#
-- source: suite/innodb/t/rename_fk_1.test:14
INSERT INTO parent0 VALUES (1);
--#
-- source: suite/innodb/t/rename_fk_1.test:33
ALTER TABLE parent0 RENAME parent;
--#
-- source: suite/innodb/t/rename_fk_2.test:7
CREATE TABLE `country` (
       `country_id` SMALLINT(5) UNSIGNED NOT NULL AUTO_INCREMENT,
       `country` VARCHAR(50) NOT NULL,
       `last_update` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
       PRIMARY KEY (`country_id`)
     ) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/rename_fk_2.test:14
CREATE TABLE `city` (
       `city_id` SMALLINT(5) UNSIGNED NOT NULL AUTO_INCREMENT,
       `city` VARCHAR(50) NOT NULL,
       `country_id` SMALLINT(5) UNSIGNED NOT NULL,
       `last_update` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
       PRIMARY KEY (`city_id`),
       KEY `idx_fk_country_id` (`country_id`),
       CONSTRAINT `fk_city_country` FOREIGN KEY (`country_id`) REFERENCES `country` (`country_id`) ON UPDATE CASCADE
     ) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/rename_fk_2.test:24
CREATE TABLE `address` (
       `address_id` SMALLINT(5) UNSIGNED NOT NULL AUTO_INCREMENT,
       `address` VARCHAR(50) NOT NULL,
       `city_id` SMALLINT(5) UNSIGNED NOT NULL,
       `postal_code` VARCHAR(10) DEFAULT NULL,
       `last_update` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
       PRIMARY KEY (`address_id`),
       KEY `idx_fk_city_id` (`city_id`),
       CONSTRAINT `fk_address_city` FOREIGN KEY (`city_id`) REFERENCES `city` (`city_id`) ON UPDATE CASCADE
     ) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/rename_fk_2.test:35
INSERT INTO country (`country_id`, `country`) VALUES
       (1, 'Canada'),
       (2, 'USA'),
       (3, 'Mexico'),
       (4, 'France'),
       (5, 'Spain');
--#
-- source: suite/innodb/t/rename_fk_2.test:42
INSERT INTO city (`city_id`, `city`, `country_id`) VALUES
       (1, 'Montral', 1),
       (2, 'New York', 2),
       (3, 'Durango',  3),
       (4, 'Paris',    4),
       (5, 'Madrid',   5);
--#
-- source: suite/innodb/t/rename_fk_2.test:49
INSERT INTO address (`address_id`, `address`, `city_id`, `postal_code`) VALUES
       (1, 'addy 1', 1, '10000'),
       (2, 'addy 2', 2, '20000'),
       (3, 'addy 3', 3, '30000'),
       (4, 'addy 4', 4, '40000'),
       (5, 'addy 5', 5, '50000');
--#
-- source: suite/innodb/t/rename_fk_2.test:59
DELETE FROM country WHERE country_id =1;
--#
-- source: suite/innodb/t/rename_fk_2.test:65
CREATE TABLE tmp_country LIKE country;
--#
-- source: suite/innodb/t/rename_fk_2.test:66
INSERT INTO tmp_country SELECT * FROM country;
--#
-- source: suite/innodb/t/rename_fk_2.test:70
DROP TABLE country;
--#
-- source: suite/innodb/t/rename_fk_2.test:72
RENAME TABLE tmp_country TO country;
--#
-- source: suite/innodb/t/rename_fk_2.test:84
DROP TABLE address;
--#
-- source: suite/innodb/t/rename_fk_2.test:85
DROP TABLE city;
--#
-- source: suite/innodb/t/rename_fk_2.test:93
CREATE TABLE t1(f1 INT,f2 INT)ENGINE=MEMORY;
--#
-- source: suite/innodb/t/rename_fk_2.test:95
CREATE TABLE t2
(id INT KEY,
 t1_id INT,
 INDEX par_ind (t1_id,id),
 FOREIGN KEY(t1_id) REFERENCES t1(id) ON DELETE CASCADE) ENGINE=INNODB;
--#
-- source: suite/innodb/t/rename_fk_2.test:100
RENAME TABLE t1 to t5,t2 to t1;
--#
-- source: suite/innodb/t/rename_table.test:2
DROP DATABASE IF EXISTS test_jfg2;
--#
-- source: suite/innodb/t/rename_table.test:3
DROP DATABASE IF EXISTS test_jfg;
--#
-- source: suite/innodb/t/rename_table.test:5
CREATE DATABASE test_jfg;
--#
-- source: suite/innodb/t/rename_table.test:6
CREATE DATABASE test_jfg2;
--#
-- source: suite/innodb/t/rename_table.test:7
CREATE TABLE test_jfg.test (a int unsigned NOT NULL PRIMARY KEY);
--#
-- source: suite/innodb/t/rename_table.test:8
RENAME TABLE test_jfg.test TO test_jfg2.test;
--#
-- source: suite/innodb/t/rename_table.test:12
SELECT * FROM INFORMATION_SCHEMA.INNODB_DATAFILES  WHERE PATH LIKE "%test%";
--#
-- source: suite/innodb/t/rename_table.test:14
DROP DATABASE test_jfg;
--#
-- source: suite/innodb/t/rename_table.test:19
DROP DATABASE test_jfg2;
--#
-- source: suite/innodb/t/rename_table.test:21
CREATE DATABASE abc_def;
--#
-- source: suite/innodb/t/rename_table.test:22
CREATE DATABASE abc_def2;
--#
-- source: suite/innodb/t/rename_table.test:24
CREATE TABLE abc_def.test (a int unsigned NOT NULL PRIMARY KEY);
--#
-- source: suite/innodb/t/rename_table.test:25
RENAME TABLE abc_def.test TO abc_def2.test1;
--#
-- source: suite/innodb/t/rename_table.test:31
DROP DATABASE abc_def;
--#
-- source: suite/innodb/t/rename_table.test:36
DROP DATABASE abc_def2;
--#
-- source: suite/innodb/t/rename_table.test:45
CREATE TABLE t1(a int, t1_new_col varchar(100));
--#
-- source: suite/innodb/t/rename_table.test:46
ALTER TABLE t1 ADD fulltext index full_t2_idx(t1_new_col);
--#
-- source: suite/innodb/t/rename_table.test:47
ALTER TABLE t1 DROP index full_t2_idx;
--#
-- source: suite/innodb/t/rename_table.test:53
RENAME TABLE t1 TO test1.t2;
--#
-- source: suite/innodb/t/rename_table.test:64
DROP TABLE test1.t2;
--#
-- source: suite/innodb/t/rename_table_generail_failure.test:3
CREATE TABLE t1 (c0 int unsigned NOT NULL PRIMARY KEY);
--#
-- source: suite/innodb/t/rename_table_generail_failure.test:5
SET DEBUG='+d,dictionary_client_update_fail_in_rename';
--#
-- source: suite/innodb/t/resurrection_logs.test:6
CREATE TABLE IF NOT EXISTS t1 (col1 VARCHAR(60), col2 VARCHAR(60), col3 VARCHAR(60));
--#
-- source: suite/innodb/t/row_format.test:16
SET @innodb_default_row_format_saved = @@global.innodb_default_row_format;
--#
-- source: suite/innodb/t/row_format.test:20
CREATE TABLE t_explicit_row_format (C1 INT KEY, C2 INT) ROW_FORMAT=REDUNDANT;
--#
-- source: suite/innodb/t/row_format.test:21
CREATE TABLE t_default_row_format (C1 INT KEY, C2 INT) ROW_FORMAT=DEFAULT;
--#
-- source: suite/innodb/t/row_format.test:22
CREATE TABLE t_implicit_row_format (C1 INT KEY, C2 INT);
--#
-- source: suite/innodb/t/row_format.test:24
SELECT TABLE_SCHEMA, TABLE_NAME, ENGINE, ROW_FORMAT, CREATE_OPTIONS
  FROM INFORMATION_SCHEMA.TABLES
  WHERE TABLE_NAME LIKE "t_%_row_format"
  ORDER BY TABLE_NAME;
--#
-- source: suite/innodb/t/row_format.test:31
ALTER TABLE t_explicit_row_format ADD INDEX IDX_DEFAULT(C2);
--#
-- source: suite/innodb/t/row_format.test:32
ALTER TABLE t_default_row_format ADD INDEX IDX_DEFAULT(C2);
--#
-- source: suite/innodb/t/row_format.test:33
ALTER TABLE t_implicit_row_format ADD INDEX IDX_DEFAULT(C2);
--#
-- source: suite/innodb/t/row_format.test:40
ALTER TABLE t_explicit_row_format DROP INDEX IDX_DEFAULT;
--#
-- source: suite/innodb/t/row_format.test:41
ALTER TABLE t_default_row_format DROP INDEX IDX_DEFAULT;
--#
-- source: suite/innodb/t/row_format.test:42
ALTER TABLE t_implicit_row_format DROP INDEX IDX_DEFAULT;
--#
-- source: suite/innodb/t/row_format.test:45
ALTER TABLE t_explicit_row_format ADD INDEX IDX_DEFAULT(C2), ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb/t/row_format.test:46
ALTER TABLE t_default_row_format ADD INDEX IDX_DEFAULT(C2), ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb/t/row_format.test:47
ALTER TABLE t_implicit_row_format ADD INDEX IDX_DEFAULT(C2), ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb/t/row_format.test:54
DROP TABLE t_explicit_row_format, t_default_row_format, t_implicit_row_format;
--#
-- source: suite/innodb/t/row_format.test:69
ALTER TABLE t_explicit_row_format ADD INDEX IDX_INPLACE(C2), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/row_format.test:70
ALTER TABLE t_default_row_format ADD INDEX IDX_INPLACE(C2), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/row_format.test:71
ALTER TABLE t_implicit_row_format ADD INDEX IDX_INPLACE(C2), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/row_format.test:78
ALTER TABLE t_explicit_row_format DROP INDEX IDX_INPLACE;
--#
-- source: suite/innodb/t/row_format.test:79
ALTER TABLE t_default_row_format DROP INDEX IDX_INPLACE;
--#
-- source: suite/innodb/t/row_format.test:80
ALTER TABLE t_implicit_row_format DROP INDEX IDX_INPLACE;
--#
-- source: suite/innodb/t/row_format.test:83
ALTER TABLE t_explicit_row_format ADD INDEX IDX_INPLACE(C2), FORCE, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/row_format.test:84
ALTER TABLE t_default_row_format ADD INDEX IDX_INPLACE(C2), FORCE, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/row_format.test:85
ALTER TABLE t_implicit_row_format ADD INDEX IDX_INPLACE(C2), FORCE, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/row_format.test:107
ALTER TABLE t_explicit_row_format ADD INDEX IDX_COPY(C2), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/row_format.test:108
ALTER TABLE t_default_row_format ADD INDEX IDX_COPY(C2), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/row_format.test:109
ALTER TABLE t_implicit_row_format ADD INDEX IDX_COPY(C2), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/row_format.test:117
DROP TABLE t_explicit_row_format;
--#
-- source: suite/innodb/t/row_format.test:118
DROP TABLE t_default_row_format;
--#
-- source: suite/innodb/t/row_format.test:119
DROP TABLE t_implicit_row_format;
--#
-- source: suite/innodb/t/row_format.test:129
CREATE TABLE t_explicit_redundant (
  C1 INT UNSIGNED NOT NULL AUTO_INCREMENT KEY,
  C2 VARCHAR(767) NOT NULL DEFAULT ''
) ROW_FORMAT=REDUNDANT;
--#
-- source: suite/innodb/t/row_format.test:134
CREATE TABLE t_implicit_redundant (
  C1 INT UNSIGNED NOT NULL AUTO_INCREMENT KEY,
  C2 VARCHAR(767) NOT NULL DEFAULT ''
);
--#
-- source: suite/innodb/t/row_format.test:139
SELECT TABLE_SCHEMA, TABLE_NAME, ENGINE, ROW_FORMAT, CREATE_OPTIONS
  FROM INFORMATION_SCHEMA.TABLES
  WHERE TABLE_NAME LIKE "t_%_redundant"
  ORDER BY TABLE_NAME;
--#
-- source: suite/innodb/t/row_format.test:146
SET @sql_mode_saved = @@sql_mode;
--#
-- source: suite/innodb/t/row_format.test:150
ALTER TABLE t_explicit_redundant ADD INDEX IDX(C2);
--#
-- source: suite/innodb/t/row_format.test:151
SHOW CREATE TABLE t_explicit_redundant;
--#
-- source: suite/innodb/t/row_format.test:153
ALTER TABLE t_implicit_redundant ADD INDEX IDX(C2);
--#
-- source: suite/innodb/t/row_format.test:158
ALTER TABLE t_explicit_redundant DROP INDEX IDX;
--#
-- source: suite/innodb/t/row_format.test:161
ALTER TABLE t_explicit_redundant ADD INDEX IDX(C2), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/row_format.test:164
ALTER TABLE t_implicit_redundant ADD INDEX IDX(C2), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/row_format.test:172
ALTER TABLE t_explicit_redundant ADD INDEX IDX(C2), MODIFY COLUMN C1 INT;
--#
-- source: suite/innodb/t/row_format.test:174
ALTER TABLE t_implicit_redundant ADD INDEX IDX(C2), MODIFY COLUMN C1 INT;
--#
-- source: suite/innodb/t/row_format.test:175
SHOW CREATE TABLE t_implicit_redundant;
--#
-- source: suite/innodb/t/row_format.test:181
DROP TABLE t_explicit_redundant, t_implicit_redundant;
--#
-- source: suite/innodb/t/row_format.test:202
ALTER TABLE t_explicit_redundant ADD INDEX IDX(C2), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/row_format.test:204
ALTER TABLE t_implicit_redundant ADD INDEX IDX(C2), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/row_format.test:211
ALTER TABLE t_implicit_redundant DROP INDEX IDX;
--#
-- source: suite/innodb/t/row_format.test:215
SET sql_mode=@sql_mode_saved;
--#
-- source: suite/innodb/t/row_format.test:224
DROP TABLE IF EXISTS t_compressed;
--#
-- source: suite/innodb/t/row_format.test:225
CREATE TABLE t_compressed (a INT) ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=2;
--#
-- source: suite/innodb/t/row_format.test:226
SHOW CREATE TABLE t_compressed;
--#
-- source: suite/innodb/t/row_format.test:228
SELECT TABLE_ID INTO @TID FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME LIKE "%t_compressed%";
--#
-- source: suite/innodb/t/row_format.test:232
ALTER TABLE t_compressed add index idx(a), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/row_format.test:236
SELECT TABLE_ID = @TID FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME LIKE "%t_compressed%";
--#
-- source: suite/innodb/t/row_format.test:240
DROP TABLE t_compressed;
--#
-- source: suite/innodb/t/row_format.test:247
call mtr.add_suppression("\\[ERROR\\] \\[MY-014073\\] \\[InnoDB\\] Index idx[0-9] of test\\.t[0-9] exceeds limit of 767 bytes per column.");
--#
-- source: suite/innodb/t/row_format.test:287
SHOW CREATE TABLE test.t1;
--#
-- source: suite/innodb/t/row_format.test:289
SHOW CREATE TABLE test.t2;
--#
-- source: suite/innodb/t/row_format.test:291
SHOW CREATE TABLE test.t3;
--#
-- source: suite/innodb/t/row_format.test:293
SHOW CREATE TABLE test.t4;
--#
-- source: suite/innodb/t/row_format.test:296
CHECK TABLE test.t1;
--#
-- source: suite/innodb/t/row_format.test:297
CHECK TABLE test.t2;
--#
-- source: suite/innodb/t/row_format.test:298
CHECK TABLE test.t3;
--#
-- source: suite/innodb/t/row_format.test:299
CHECK TABLE test.t4;
--#
-- source: suite/innodb/t/row_format.test:303
TRUNCATE TABLE test.t1;
--#
-- source: suite/innodb/t/row_format.test:305
TRUNCATE TABLE test.t2;
--#
-- source: suite/innodb/t/row_format.test:307
TRUNCATE TABLE test.t3;
--#
-- source: suite/innodb/t/row_format.test:309
TRUNCATE TABLE test.t4;
--#
-- source: suite/innodb/t/row_format.test:313
SELECT * FROM test.t1 FORCE INDEX (idx1);
--#
-- source: suite/innodb/t/row_format.test:315
SELECT * FROM test.t2 FORCE INDEX (idx1);
--#
-- source: suite/innodb/t/row_format.test:318
SELECT * FROM test.t3;
--#
-- source: suite/innodb/t/row_format.test:319
SELECT * FROM test.t4;
--#
-- source: suite/innodb/t/row_format.test:322
ALTER TABLE test.t1 DROP INDEX idx1;
--#
-- source: suite/innodb/t/row_format.test:323
ALTER TABLE test.t2 DROP INDEX idx1;
--#
-- source: suite/innodb/t/row_format.test:326
DROP TABLE test.t3;
--#
-- source: suite/innodb/t/row_format.test:327
DROP TABLE test.t4;
--#
-- source: suite/innodb/t/row_format.test:347
SET @saved_innodb_default_row_format= @@global.innodb_default_row_format;
--#
-- source: suite/innodb/t/row_format.test:351
CREATE TABLE t1(a VARCHAR(100) CHARACTER SET utf8mb4 NOT NULL, PRIMARY KEY (a));
--#
-- source: suite/innodb/t/row_format.test:355
ALTER TABLE t1 MODIFY a VARCHAR(500) CHARACTER SET utf8mb4 NOT NULL, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/row_format.test:358
ALTER TABLE t1 MODIFY a VARCHAR(500) CHARACTER SET utf8mb4 NOT NULL, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/row_format.test:360
ALTER TABLE t1 MODIFY a VARCHAR(500) CHARACTER SET utf8mb4 NOT NULL, ALGORITHM=DEFAULT;
--#
-- source: suite/innodb/t/row_format.test:362
ALTER TABLE t1 MODIFY a VARCHAR(500) CHARACTER SET utf8mb4 NOT NULL;
--#
-- source: suite/innodb/t/row_format.test:365
CREATE TABLE t2(a VARCHAR(100) CHARACTER SET utf8mb4 NOT NULL, PRIMARY KEY (a));
--#
-- source: suite/innodb/t/row_format.test:369
ALTER TABLE t2 MODIFY a VARCHAR(500) CHARACTER SET utf8mb4 NOT NULL, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/row_format.test:372
ALTER TABLE t2 MODIFY a VARCHAR(500) CHARACTER SET utf8mb4 NOT NULL, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/row_format.test:374
ALTER TABLE t2 MODIFY a VARCHAR(500) CHARACTER SET utf8mb4 NOT NULL, ALGORITHM=DEFAULT;
--#
-- source: suite/innodb/t/row_format.test:376
ALTER TABLE t2 MODIFY a VARCHAR(500) CHARACTER SET utf8mb4 NOT NULL;
--#
-- source: suite/innodb/t/row_format.test:379
CREATE TABLE t3(a VARCHAR(100) CHARACTER SET utf8mb4 NOT NULL, PRIMARY KEY (a));
--#
-- source: suite/innodb/t/row_format.test:380
ALTER TABLE t3 MODIFY a VARCHAR(500) CHARACTER SET utf8mb4 NOT NULL, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/row_format.test:383
CREATE TABLE t4(a VARCHAR(100) CHARACTER SET utf8mb4 NOT NULL, PRIMARY KEY (a));
--#
-- source: suite/innodb/t/row_format.test:384
ALTER TABLE t4 MODIFY a VARCHAR(500) CHARACTER SET utf8mb4 NOT NULL, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/row_format.test:386
CREATE TABLE t5(a VARCHAR(100) CHARACTER SET utf8mb4 NOT NULL, PRIMARY KEY (a));
--#
-- source: suite/innodb/t/row_format.test:387
ALTER TABLE t5 MODIFY a VARCHAR(500) CHARACTER SET utf8mb4 NOT NULL, ALGORITHM=DEFAULT;
--#
-- source: suite/innodb/t/row_format.test:389
CREATE TABLE t6(a VARCHAR(100) CHARACTER SET utf8mb4 NOT NULL, PRIMARY KEY (a));
--#
-- source: suite/innodb/t/row_format.test:390
ALTER TABLE t6 MODIFY a VARCHAR(500) CHARACTER SET utf8mb4 NOT NULL;
--#
-- source: suite/innodb/t/row_format.test:397
CREATE TABLE t1(a VARCHAR(100) CHARACTER SET utf8mb4 NOT NULL, KEY (a))
ROW_FORMAT=DEFAULT;
--#
-- source: suite/innodb/t/row_format.test:412
CREATE TABLE t2(a VARCHAR(100) CHARACTER SET utf8mb4 NOT NULL, KEY (a))
ROW_FORMAT=DEFAULT;
--#
-- source: suite/innodb/t/row_format.test:427
CREATE TABLE t3(a VARCHAR(100) CHARACTER SET utf8mb4 NOT NULL, KEY (a))
ROW_FORMAT=DEFAULT;
--#
-- source: suite/innodb/t/row_format.test:454
CREATE TABLE t4(a VARCHAR(100) CHARACTER SET utf8mb4 NOT NULL, KEY (a))
ROW_FORMAT=DEFAULT;
--#
-- source: suite/innodb/t/row_format.test:463
ALTER TABLE t3 MODIFY a VARCHAR(500) CHARACTER SET utf8mb4 NOT NULL, ALGORITHM=DEFAULT;
--#
-- source: suite/innodb/t/row_format.test:465
ALTER TABLE t4 MODIFY a VARCHAR(500) CHARACTER SET utf8mb4 NOT NULL;
--#
-- source: suite/innodb/t/row_format.test:500
CREATE TABLE t1(a VARCHAR(100) CHARACTER SET utf8mb4 NOT NULL, b VARCHAR(100) CHARACTER
SET utf8mb4 NOT NULL, KEY (a(10), b));
--#
-- source: suite/innodb/t/row_format.test:502
CREATE TABLE t2(a VARCHAR(100) CHARACTER SET utf8mb4 NOT NULL, b VARCHAR(100) CHARACTER
SET utf8mb4 NOT NULL, KEY (a(10), b));
--#
-- source: suite/innodb/t/row_format.test:504
CREATE TABLE t3(a VARCHAR(100) CHARACTER SET utf8mb4 NOT NULL, b VARCHAR(100) CHARACTER
SET utf8mb4 NOT NULL, KEY (a(10), b));
--#
-- source: suite/innodb/t/row_format.test:506
CREATE TABLE t4(a VARCHAR(100) CHARACTER SET utf8mb4 NOT NULL, b VARCHAR(100) CHARACTER
SET utf8mb4 NOT NULL, KEY (a(10), b));
--#
-- source: suite/innodb/t/row_format.test:511
ALTER TABLE t1 MODIFY b VARCHAR(500) CHARACTER SET utf8mb4 NOT NULL, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/row_format.test:515
ALTER TABLE t2 MODIFY b VARCHAR(500) CHARACTER SET utf8mb4 NOT NULL, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/row_format.test:517
ALTER TABLE t3 MODIFY b VARCHAR(500) CHARACTER SET utf8mb4 NOT NULL, ALGORITHM=DEFAULT;
--#
-- source: suite/innodb/t/row_format.test:519
ALTER TABLE t4 MODIFY b VARCHAR(500) CHARACTER SET utf8mb4 NOT NULL;
--#
-- source: suite/innodb/t/row_format.test:526
CREATE TABLE t1(a VARCHAR(100) CHARACTER SET utf8mb4 NOT NULL, KEY(a(10)));
--#
-- source: suite/innodb/t/row_format.test:527
CREATE TABLE t2(a VARCHAR(100) CHARACTER SET utf8mb4 NOT NULL, KEY(a(10)));
--#
-- source: suite/innodb/t/row_format.test:528
CREATE TABLE t3(a VARCHAR(100) CHARACTER SET utf8mb4 NOT NULL, KEY(a(10)));
--#
-- source: suite/innodb/t/row_format.test:529
CREATE TABLE t4(a VARCHAR(100) CHARACTER SET utf8mb4 NOT NULL, KEY(a(10)));
--#
-- source: suite/innodb/t/row_format_redundant.test:10
create table t1 (a int not null, d varchar(15) not null, b
varchar(198) not null, c char(156),
fulltext ftsic(c)) engine=InnoDB
row_format=redundant;
--#
-- source: suite/innodb/t/row_format_redundant.test:15
insert into t1 values(123, 'abcdef', 'jghikl', 'mnop');
--#
-- source: suite/innodb/t/row_format_redundant.test:16
insert into t1 values(456, 'abcdef', 'jghikl', 'mnop');
--#
-- source: suite/innodb/t/row_format_redundant.test:17
insert into t1 values(789, 'abcdef', 'jghikl', 'mnop');
--#
-- source: suite/innodb/t/row_format_redundant.test:18
insert into t1 values(134, 'kasdfsdsadf', 'adfjlasdkfjasd', 'adfsadflkasdasdfljasdf');
--#
-- source: suite/innodb/t/row_format_redundant.test:31
create table t2 (a int not null, d varchar(15) not null, b
varchar(198) not null, c char(156), fulltext ftsic(c)) engine=InnoDB
row_format=redundant;
--#
-- source: suite/innodb/t/row_format_redundant.test:37
create table t3 (a int not null, d varchar(15) not null, b varchar(198),
c varchar(150), index k1(c(99), b(56)), index k2(b(5), c(10))) engine=InnoDB
row_format=redundant;
--#
-- source: suite/innodb/t/row_format_redundant.test:41
insert into t3 values(444, 'dddd', 'bbbbb', 'aaaaa');
--#
-- source: suite/innodb/t/row_format_redundant.test:42
insert into t3 values(555, 'eeee', 'ccccc', 'aaaaa');
--#
-- source: suite/innodb/t/row_format_redundant.test:68
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Table `test`.`t1` in InnoDB data dictionary contains invalid flags. SYS_TABLES.MIX_LEN=255");
--#
-- source: suite/innodb/t/row_format_redundant.test:69
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Parent table of FTS auxiliary table test/FTS_.* not found.");
--#
-- source: suite/innodb/t/row_size.test:3
call mtr.add_suppression("Cannot create the table `test1`.`t1` because the record size will exceed the maximum allowed size for a record.");
--#
-- source: suite/innodb/t/row_size.test:4
call mtr.add_suppression("Cannot alter the table `test1`.`t1` because the record size will exceed the maximum allowed size for a record on the index 'PRIMARY'.");
--#
-- source: suite/innodb/t/row_size.test:5
call mtr.add_suppression("Trying to add or drop column\\(s\\) in table 'test1/t1'.*ADD or DROP column with ALGORITHM = INSTANT is not allowed.");
--#
-- source: suite/innodb/t/row_size.test:11
SET SESSION innodb_strict_mode=on;
--#
-- source: suite/innodb/t/row_size.test:13
CREATE TABLE `t1` (
      `c1` varchar(255),
      `c2` varchar(255),
      `c3` varchar(255),
      `c4` varchar(255),
      `c5` varchar(255),
      `c6` varchar(255),
      `c7` varchar(255),
      `c8` varchar(255),
      `c9` varchar(255),
      `c10` varchar(255),
      `c11` varchar(255),
       primary key (`c1`(40))
) ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb/t/row_size.test:28
SET SESSION innodb_strict_mode=off;
--#
-- source: suite/innodb/t/row_size.test:44
INSERT INTO test1.t1 SET c1="foobar";
--#
-- source: suite/innodb/t/row_size.test:48
ALTER TABLE test1.t1 ADD COLUMN c12 varchar(255), ADD COLUMN c13 varchar(255);
--#
-- source: suite/innodb/t/row_size.test:55
ALTER TABLE test1.t1 DROP COLUMN c12;
--#
-- source: suite/innodb/t/row_size.test:58
ALTER TABLE test1.t1 DROP COLUMN c13;
--#
-- source: suite/innodb/t/row_size.test:61
ALTER TABLE test1.t1 ADD COLUMN c13 varchar(255), algorithm=instant;
--#
-- source: suite/innodb/t/row_size.test:64
ALTER TABLE test1.t1 DROP COLUMN c12, algorithm=instant;
--#
-- source: suite/innodb/t/row_size.test:71
SELECT * FROM test1.t1;
--#
-- source: suite/innodb/t/sdi.test:49
CREATE TABLE t2 (a INT PRIMARY KEY, b BLOB);
--#
-- source: suite/innodb/t/sdi.test:50
CREATE TABLE t3 (a INT PRIMARY KEY, b SMALLINT, c TEXT, d JSON, UNIQUE KEY k1(b), KEY k2(b, c(20)));
--#
-- source: suite/innodb/t/sdi.test:51
CREATE TABLE t4 (a INT PRIMARY KEY, b TINYINT, c MEDIUMINT, d BIGINT);
--#
-- source: suite/innodb/t/sdi.test:52
CREATE TABLE t5 (a INT NOT NULL, b INT NOT NULL, PRIMARY KEY(a,b), c DECIMAL(5,2), d FLOAT(7,4), e DOUBLE);
--#
-- source: suite/innodb/t/sdi.test:53
create table `t6` (
  `c0291` char(140) not null,
  `c0292` int(10) unsigned zerofill not null,
  `c0293` time(3) default null,
  `c0294` int(11) not null,
  `c0295` binary(1) not null,
  `c0296` datetime(6) not null,
  `c0297` date default null,
  `c0298` mediumtext not null,
  `c0299` int(10) unsigned zerofill not null,
  `c0300` decimal(54,6) not null,
  primary key (`c0296`,`c0298`(186)),
  unique key `i0002` (`c0294`),
  unique key `i0005` (`c0298`(102)),
  unique key `i0007` (`c0299`,`c0292`,`c0297`),
  unique key `i0008` (`c0296`,`c0293`),
  unique key `i0001` (`c0297`,`c0298`(240),`c0296`,`c0293`,`c0294`),
  unique key `i0004` (`c0296`,`c0295`,`c0293`,`c0291`(95),`c0298`(215)),
  key `i0003` (`c0296`,`c0291`(26)),
  key `i0006` (`c0297`,`c0296`,`c0293`,`c0294`),
  key `i0009` (`c0299`,`c0292`,`c0300`) using btree
) engine=innodb default charset=latin1 row_format=compact;
--#
-- source: suite/innodb/t/sdi.test:76
CREATE TABLE t7(
	a TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	b INT NOT NULL DEFAULT '123',
	c TIMESTAMP NOT NULL DEFAULT '2000-01-01 00:00:00'
) ROW_FORMAT=REDUNDANT ENGINE=InnoDB;
--#
-- source: suite/innodb/t/sdi.test:83
CREATE TABLE t8(fld1 INT NOT NULL PRIMARY KEY) TABLESPACE=ts1 ENGINE=InnoDB;
--#
-- source: suite/innodb/t/sdi.test:84
CREATE TABLE t9(fld1 INT NOT NULL, fld2 INT AS (fld1) VIRTUAL, KEY(fld2),
                FOREIGN KEY(fld1) REFERENCES t8(fld1) ON UPDATE CASCADE) TABLESPACE=ts1 ENGINE=InnoDB;
--#
-- source: suite/innodb/t/sdi.test:87
CREATE TABLE t10(a INT PRIMARY KEY, b JSON, c BLOB, d LONGBLOB, e MEDIUMBLOB, f TINYBLOB);
--#
-- source: suite/innodb/t/sdi.test:89
CREATE TABLE t11 (a INT, b INT, c INT GENERATED ALWAYS AS(a+b), h VARCHAR(10),
j INT, m INT  GENERATED ALWAYS AS(b + x), n VARCHAR(10),
p VARCHAR(20) GENERATED ALWAYS AS(CONCAT(n, y)),
x INT, y CHAR(20), z INT, INDEX idx1(c), INDEX idx2 (m), INDEX idx3(p)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/sdi.test:106
CREATE TABLE t13 (
  FTS_DOC_ID BIGINT(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  id int(10) not null ,
  first_name varchar(50) NOT NULL,
  last_name varchar(50) NOT NULL,
  PRIMARY KEY (FTS_DOC_ID),
  UNIQUE KEY idx_1 (first_name, last_name),
  FULLTEXT KEY `idx_2` (first_name)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/sdi.test:116
CREATE TABLE t14 (
  i int(10) unsigned not null auto_increment primary key,
  a varchar(255) not null,
  FULLTEXT KEY (a)
) ENGINE = INNODB;
--#
-- source: suite/innodb/t/sdi.test:122
create table t15 (c1 int, c2 geometry not null SRID 0, spatial index (c2)) engine=innodb;
--#
-- source: suite/innodb/t/sdi.test:124
CREATE TABLE t16 (
        a INT,
        b INT,
        c INT,
        d INT,
        e INT,
        f INT,
        PRIMARY KEY (a),
        INDEX i1 (b),
        INDEX i2 (c),
        INDEX i3 (d),
        INDEX i4 (e)
) ENGINE=INNODB TABLESPACE=`innodb_system`;
--#
-- source: suite/innodb/t/sdi.test:140
CREATE TABLE t17(
        c1 iNT AUTO_INCREMENT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/sdi.test:355
ALTER TABLE t1 ADD COLUMN b INT, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/sdi.test:358
ALTER TABLE t2 ADD INDEX k1(b(10));
--#
-- source: suite/innodb/t/sdi.test:361
ALTER TABLE t3 DROP INDEX k2;
--#
-- source: suite/innodb/t/sdi.test:364
ALTER TABLE t4 DROP COLUMN d, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/sdi.test:367
ALTER TABLE t10 CHANGE a pk INT;
--#
-- source: suite/innodb/t/sdi.test:370
ALTER TABLE t11 DROP COLUMN m;
--#
-- source: suite/innodb/t/sdi.test:373
CREATE TABLE t19(a INT) TABLESPACE=`ts1`;
--#
-- source: suite/innodb/t/sdi.test:374
CREATE TABLE t20(a INT, b INT) TABLESPACE=`ts1`;
--#
-- source: suite/innodb/t/sdi.test:376
DROP TABLE t20;
--#
-- source: suite/innodb/t/sdi.test:464
call mtr.add_suppression("Tablespace .*, name 'ts1', file 'ts1.ibd' is missing!");
--#
-- source: suite/innodb/t/sdi.test:465
call mtr.add_suppression("Cannot find tablespace for 'ts1' in the tablespace memory cache");
--#
-- source: suite/innodb/t/sdi.test:471
CREATE DATABASE sdi;
--#
-- source: suite/innodb/t/sdi.test:473
CREATE TABLE sdi.t1(i int) TABLESPACE ts1;
--#
-- source: suite/innodb/t/sdi.test:484
ALTER TABLE sdi.t1 ADD COLUMN j INT;
--#
-- source: suite/innodb/t/sdi.test:486
ALTER TABLE sdi.t1 RENAME COLUMN i to j;
--#
-- source: suite/innodb/t/sdi.test:490
DROP DATABASE sdi;
--#
-- source: suite/innodb/t/sdi_debug.test:7
CREATE TABLE t1(a INT) TABLESPACE `ts1`;
--#
-- source: suite/innodb/t/sdi_delete_marked.test:7
CREATE TABLE t1(a INT PRIMARY KEY, b JSON, c BLOB, d LONGBLOB, e MEDIUMBLOB, f TINYBLOB);
--#
-- source: suite/innodb/t/sdi_delete_marked.test:15
ALTER TABLE t1 CHANGE a pk INT;
--#
-- source: suite/innodb/t/sdi_delete_marked.test:16
ALTER TABLE t1 CHANGE pk pk2 INT;
--#
-- source: suite/innodb/t/sdi_delete_marked.test:17
ALTER TABLE t1 CHANGE pk2 pk3 INT;
--#
-- source: suite/innodb/t/sdi_delete_marked.test:18
ALTER TABLE t1 CHANGE pk3 pk4 INT;
--#
-- source: suite/innodb/t/sdi_delete_marked.test:19
ALTER TABLE t1 CHANGE b b1 JSON;
--#
-- source: suite/innodb/t/sdi_delete_marked.test:20
ALTER TABLE t1 CHANGE c c2 BLOB;
--#
-- source: suite/innodb/t/sdi_delete_marked.test:21
ALTER TABLE t1 CHANGE d d2 LONGBLOB;
--#
-- source: suite/innodb/t/sdi_delete_marked.test:22
ALTER TABLE t1 CHANGE e e2 MEDIUMBLOB;
--#
-- source: suite/innodb/t/sdi_delete_marked.test:23
ALTER TABLE t1 CHANGE f f2 TINYBLOB;
--#
-- source: suite/innodb/t/sdi_fail.test:8
call mtr.add_suppression("sdi_delete failed: tablespace_id:");
--#
-- source: suite/innodb/t/sdi_fail.test:9
call mtr.add_suppression("Cannot save table statistics for table");
--#
-- source: suite/innodb/t/sdi_fail.test:13
create table t1(c1 int primary key, c2 char(1), c3 int unsigned);
--#
-- source: suite/innodb/t/secondary_unique_index_range_locking.test:1
CREATE TABLE t (
  id INT PRIMARY KEY,
  val INT UNIQUE KEY
);
--#
-- source: suite/innodb/t/secondary_unique_index_range_locking.test:5
INSERT INTO t (val,id) VALUES (10,4);
--#
-- source: suite/innodb/t/secondary_unique_index_range_locking.test:6
INSERT INTO t (val,id) VALUES (20,7);
--#
-- source: suite/innodb/t/secondary_unique_index_range_locking.test:17
DELETE FROM t WHERE val=10;
--#
-- source: suite/innodb/t/secondary_unique_index_range_locking.test:19
INSERT INTO t (val,id) VALUES (10,3);
--#
-- source: suite/innodb/t/secondary_unique_index_range_locking.test:36
SELECT LOCK_MODE, COUNT(*)
    FROM performance_schema.data_locks
    WHERE OBJECT_SCHEMA='test'
      AND OBJECT_NAME='t'
      AND INDEX_NAME='val'
      AND LOCK_TYPE='RECORD'
    GROUP BY 1;
--#
-- source: suite/innodb/t/select_count_perf.test:34
CREATE TABLE t1 (
	c1 INT AUTO_INCREMENT PRIMARY KEY,
	c2 INT,
	c3 INT,
	c4 INT,
	INDEX k2(c2)
) Engine=InnoDB;
--#
-- source: suite/innodb/t/select_count_perf.test:43
INSERT INTO t1(c2,c3,c4) VALUES (1, 1, 1);
--#
-- source: suite/innodb/t/select_count_perf.test:52
CREATE TABLE t3 (
	c1 INT AUTO_INCREMENT PRIMARY KEY,
	c2 INT,
	c3 INT,
	c4 INT,
	INDEX k2(c2)
) Engine=InnoDB PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: suite/innodb/t/select_count_perf.test:71
UPDATE t1 SET c2 = c2 * 3 WHERE c1 = 1;
--#
-- source: suite/innodb/t/select_count_perf.test:72
UPDATE t3 SET c2 = c2 * 3 WHERE c1 = 1;
--#
-- source: suite/innodb/t/select_count_perf.test:73
DELETE FROM t1 WHERE c1 = 6;
--#
-- source: suite/innodb/t/select_count_perf.test:74
DELETE FROM t3 WHERE c1 = 6;
--#
-- source: suite/innodb/t/select_count_perf.test:88
UPDATE t1 SET c2 = c2 * 5 WHERE c1 = 2;
--#
-- source: suite/innodb/t/select_count_perf.test:89
UPDATE t3 SET c2 = c2 * 5 WHERE c1 = 2;
--#
-- source: suite/innodb/t/select_count_perf.test:91
DELETE FROM t3 WHERE c1 = 7;
--#
-- source: suite/innodb/t/select_count_perf.test:92
INSERT INTO t1(c2,c3,c4) VALUES (100, 1, 1);
--#
-- source: suite/innodb/t/select_count_perf.test:93
INSERT INTO t3(c2,c3,c4) VALUES (100, 1, 1);
--#
-- source: suite/innodb/t/select_count_perf.test:102
SELECT COUNT(*) FROM t1 FOR UPDATE;
--#
-- source: suite/innodb/t/select_count_perf.test:113
UPDATE t1 SET c2 = c2 * 7 WHERE c1 = 3;
--#
-- source: suite/innodb/t/select_count_perf.test:114
DELETE FROM t1 WHERE c1 = 8;
--#
-- source: suite/innodb/t/select_count_perf.test:115
DELETE FROM t3 WHERE c1 = 8;
--#
-- source: suite/innodb/t/select_count_perf.test:116
INSERT INTO t1(c2,c3,c4) VALUES (1000, 1, 1);
--#
-- source: suite/innodb/t/select_count_perf.test:117
INSERT INTO t3(c2,c3,c4) VALUES (1000, 1, 1);
--#
-- source: suite/innodb/t/select_count_perf.test:129
UPDATE t1 SET c2 = c2 * 11 WHERE c1 = 4;
--#
-- source: suite/innodb/t/select_count_perf.test:130
UPDATE t3 SET c2 = c2 * 11 WHERE c1 = 4;
--#
-- source: suite/innodb/t/select_count_perf.test:131
INSERT INTO t1(c2,c3,c4) VALUES (10000, 1, 1);
--#
-- source: suite/innodb/t/select_count_perf.test:132
INSERT INTO t3(c2,c3,c4) VALUES (10000, 1, 1);
--#
-- source: suite/innodb/t/select_count_perf.test:133
DELETE FROM t1 WHERE c1 in(9);
--#
-- source: suite/innodb/t/select_count_perf.test:134
DELETE FROM t3 WHERE c1 in(9);
--#
-- source: suite/innodb/t/select_count_perf.test:186
SELECT c1, c2 FROM t1 WHERE c1 < ((SELECT COUNT(*) FROM t1) / 2) FOR UPDATE;
--#
-- source: suite/innodb/t/select_count_perf.test:203
EXPLAIN SELECT COUNT(*) FROM t3;
--#
-- source: suite/innodb/t/select_count_perf.test:205
EXPLAIN SELECT COUNT(c1) FROM t1;
--#
-- source: suite/innodb/t/select_count_perf.test:207
EXPLAIN SELECT COUNT(c2) FROM t1;
--#
-- source: suite/innodb/t/select_count_perf.test:209
EXPLAIN SELECT COUNT(c3) FROM t1;
--#
-- source: suite/innodb/t/select_count_perf.test:211
EXPLAIN SELECT SUM(c1) FROM t1;
--#
-- source: suite/innodb/t/select_count_perf.test:213
EXPLAIN SELECT SUM(c2) FROM t1;
--#
-- source: suite/innodb/t/select_count_perf.test:215
EXPLAIN SELECT AVG(c1), MAX(c1), MIN(c2), AVG(c3), SUM(c4) FROM t1;
--#
-- source: suite/innodb/t/select_count_perf.test:217
EXPLAIN SELECT AVG(c1), MAX(c1), MIN(c2), AVG(c3), SUM(c4) FROM t3;
--#
-- source: suite/innodb/t/select_count_perf.test:219
EXPLAIN SELECT c1, c2 FROM t1 WHERE c1 > ((SELECT COUNT(*) FROM t1) / 2);
--#
-- source: suite/innodb/t/select_count_perf.test:221
EXPLAIN SELECT c1, c2 FROM t1 WHERE c1 > ((SELECT COUNT(*) FROM t3) / 2);
--#
-- source: suite/innodb/t/select_count_perf.test:223
EXPLAIN SELECT COUNT(c2) FROM t1 WHERE c1 > ((SELECT COUNT(*) FROM t1) / 2);
--#
-- source: suite/innodb/t/select_count_perf.test:225
EXPLAIN SELECT COUNT(c2) FROM t1 WHERE c1 > ((SELECT COUNT(*) FROM t3) / 2);
--#
-- source: suite/innodb/t/select_count_perf.test:227
EXPLAIN SELECT COUNT(*) FROM t1 WHERE c1 > (SELECT AVG(c1) FROM t1);
--#
-- source: suite/innodb/t/select_count_perf.test:229
EXPLAIN SELECT COUNT(*) FROM t1 WHERE c1 > (SELECT AVG(c1) FROM t3);
--#
-- source: suite/innodb/t/select_count_perf.test:235
ALTER TABLE t2 row_format=redundant;
