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
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:52
DELETE FROM t5 ORDER BY c1;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:58
CREATE TABLE t5(c1 BIGINT, c2 BIGINT, KEY(c2));
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:66
CREATE TABLE t5(c1 INT, c2 VARCHAR(20), KEY(c2));
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:67
INSERT INTO t5 VALUES (1,"value1"),(2,"value2"),(3,"value1"),(4,NULL),(5,"value2"),(6,"value3");
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:75
CREATE TABLE t5(c1 INT, c2 INT, c3 VARCHAR(20), KEY(c2,c3));
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:76
INSERT INTO t5 VALUES (1,1,"ab"),(2,2,"cde"),(3,1,"12345"),(4,4,"random"),(5,NULL,NULL),(6,5,NULL),(7,NULL,"lmnopqr");
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:99
CREATE TABLE t6(num INT, year INT, KEY year (year))
    PARTITION BY HASH(num) PARTITIONS 5;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:101
INSERT INTO t6 VALUES(6, 1977);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:102
INSERT INTO t6 VALUES(1, 1983);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:103
INSERT INTO t6 VALUES(9, 1977);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:106
DELETE FROM t6 WHERE num= 9;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:110
UPDATE t6 SET num= 10 WHERE num= 9;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:128
INSERT INTO t6 VALUES(9, 1987);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:129
INSERT INTO t6 VALUES(9, 9);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:130
INSERT INTO t6 VALUES(9, 1555555500);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:150
CREATE TABLE t6(num INT, year INT, num_2 INT, KEY year (year))
    PARTITION BY HASH(num_2-num) PARTITIONS 5;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:152
INSERT INTO t6 VALUES(6, 1977, 1);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:153
INSERT INTO t6 VALUES(1, 1983, 2);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:154
INSERT INTO t6 VALUES(9, 1977, 1);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:155
INSERT INTO t6 VALUES(9, 1983, 1);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:156
INSERT INTO t6 VALUES(9, 1977, 3);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:159
DELETE FROM t6 WHERE num_2= 1;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:163
UPDATE t6 SET num= 10 WHERE num_2= 1;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:181
INSERT INTO t6 VALUES(10, 1977);
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:185
DELETE FROM t6 WHERE num= 10;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:189
UPDATE t6 SET num= 9 WHERE num= 10;
--#
-- source: suite/rpl/t/rpl_row_hash_scan_sanity.test:212
DROP TABLE IF EXISTS t1, t2, t3, t4;
--#
-- source: suite/rpl/t/rpl_row_image_check_for_insert_select.test:49
CREATE TABLE a.test (id INT PRIMARY KEY, name VARCHAR(50) DEFAULT NULL, age BIGINT)ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_row_image_check_for_insert_select.test:50
CREATE TABLE b.test (id INT PRIMARY KEY, name VARCHAR(50) DEFAULT NULL, age BIGINT)ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_row_img_misc.test:11
CREATE TABLE t0 ( col1 INT NOT NULL, col2 INT ) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_row_img_misc.test:12
INSERT INTO t0 (col1,col2) VALUES (4,7),(4,8);
--#
-- source: suite/rpl/t/rpl_row_img_misc.test:17
CREATE TABLE t1 (col3 DECIMAL(35,0) DEFAULT NULL, 
                 col1 INT NOT NULL, 
                 col2 INT NOT NULL DEFAULT '0', 
                 PRIMARY KEY (col1)) 
  ENGINE=MyISAM DEFAULT CHARSET=latin1 ;
--#
-- source: suite/rpl/t/rpl_row_img_misc.test:26
REPLACE INTO t1 ( col1,col2) SELECT col1,col2 FROM t0;
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:53
CREATE TABLE t (c1 int, c2 int, c3 blob, primary key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:105
CREATE TABLE t (c1 int, c2 int, c3 blob);
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:110
CREATE TABLE t (c1 int, c2 int, c3 blob, key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:115
CREATE TABLE t (c1 int, c2 int, c3 blob, unique key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:125
CREATE TABLE t (c1 int NOT NULL, c2 int, c3 blob, unique key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:270
CREATE TABLE t (a INT, b INT DEFAULT 1000);
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:319
CREATE TABLE t (c1 INT PRIMARY KEY, c2 INT DEFAULT 100, c3 INT);
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:324
CREATE TABLE t (c1 INT NOT NULL UNIQUE KEY, c2 INT DEFAULT 100, c3 INT, c4 INT, PRIMARY KEY(c2,c3));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:365
CREATE TABLE t (c1 INT NOT NULL, c2 INT NOT NULL, KEY (c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:366
INSERT INTO t VALUES (30,40);
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:410
CREATE TABLE t (c1 INT, c2 BLOB, c3 INT DEFAULT 1000, c4 BLOB NOT NULL, c5 INT, UNIQUE KEY(c4(512)), PRIMARY KEy(c1, c2(512)));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:415
CREATE TABLE t (c1 INT PRIMARY KEY, c2 BLOB, c3 INT DEFAULT 1000, c4 BLOB, c5 INT);
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:474
CREATE TABLE t (c1 int, c2 int, c3 blob, primary key(c1,c3(512)));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:512
CREATE TABLE t (c1 int, c2 int, c3 blob, primary key(c1,c2));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:551
CREATE TABLE t (c1 int NOT NULL AUTO_INCREMENT, c2 int, c3 blob, primary key(c1,c2));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:575
CREATE TABLE t (c1 int, c2 int, primary key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:602
CREATE TABLE t (c1 int, c2 int);
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:606
CREATE TABLE t (c1 int, c2 int, c3 int DEFAULT 2005);
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:639
CREATE TABLE t (c1 int NOT NULL, c2 int, c3 int, primary key(c1, c3), unique key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:643
CREATE TABLE t (c1 int NOT NULL, c2 int, unique key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:676
CREATE TABLE t (c1 int NOT NULL, c2 int, c3 int, primary key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:680
CREATE TABLE t (c1 int NOT NULL, c2 int, c3 int, c4 blob, unique key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:742
CREATE TABLE t (c1 int NOT NULL, c2 int, c3 int, primary key(c3));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:746
CREATE TABLE t (c1 int NOT NULL, c2 int, primary key(c1));
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:751
UPDATE t SET c2=4 WHERE c2=2;
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:789
CREATE TABLE t1(id INT PRIMARY KEY, a INT) ENGINE = INNODB;
--#
-- source: suite/rpl/t/rpl_row_img_sanity.test:800
EXPLAIN UPDATE t1 SET a=a+1 WHERE id < 2;
--#
-- source: suite/rpl/t/rpl_row_invisible_columns.test:25
UPDATE t1 SET f2 = 10 WHERE f1 = 1;
--#
-- source: suite/rpl/t/rpl_row_json_null_for_not_null.test:14
CREATE TABLE t (i INT, j JSON NOT NULL);
--#
-- source: suite/rpl/t/rpl_row_json_null_for_not_null.test:17
INSERT IGNORE INTO t VALUES (1, NULL);
--#
-- source: suite/rpl/t/rpl_row_jsondiff_binarydiff.test:24
CREATE TABLE t1(i INT, j1 JSON, o INT, j2 JSON);
--#
-- source: suite/rpl/t/rpl_row_jsondiff_binarydiff.test:26
INSERT INTO t1 VALUES(1, '["Apple", "abcdefghijklmnopqghijklmnopqr"]', 2, '["Orange", "abcdefghijklmnopqghijklmnopqr"]');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_binarydiff.test:40
UPDATE t1 SET j1 = JSON_REPLACE(j1, '$[0]', 'Mango');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_binarydiff.test:49
ALTER TABLE t1 ADD u JSON;
--#
-- source: suite/rpl/t/rpl_row_jsondiff_binarydiff.test:54
UPDATE t1 SET j1 = JSON_REPLACE(j1, '$[0]', 'Fish');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_generated_col.test:36
CREATE TABLE t (i INT, j JSON,
                v VARCHAR(256) AS (JSON_PRETTY(j)) VIRTUAL,
                s VARCHAR(256) AS (JSON_PRETTY(j)) STORED);
--#
-- source: suite/rpl/t/rpl_row_jsondiff_generated_col.test:40
INSERT INTO t (j) VALUES ('[{"a":"abc"},{"b":"abcd"}]'),
                         ('{"key":[{"key":"value"},{"key":"value2"}]}');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_generated_col.test:50
UPDATE t SET j= JSON_REPLACE(j, '$[0].a',"a");
--#
-- source: suite/rpl/t/rpl_row_jsondiff_generated_col.test:57
UPDATE t SET j= JSON_SET(j, '$.key[0]', "a");
--#
-- source: suite/rpl/t/rpl_row_jsondiff_generated_col.test:64
UPDATE t SET j= JSON_REMOVE(j, '$.key[0].key');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_missing_col_slave.test:30
INSERT INTO t1 VALUES (1, '{"a":"b"}');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_missing_col_slave.test:34
UPDATE t1 SET j=JSON_SET(j, '$.c', "d"), i=2;
--#
-- source: suite/rpl/t/rpl_row_jsondiff_multitables.test:46
INSERT INTO t1 VALUES (1, '["a-1", "b-1"]');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_multitables.test:47
INSERT INTO t2 VALUES (1, '["c-1", "d-1"]');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_multitables.test:55
UPDATE t1, t2 SET t1.j= JSON_SET(t1.j, '$[0]', 'a-2'),
                  t2.j= JSON_SET(t2.j, '$[0]', 'c-2');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_multitables.test:66
UPDATE t1, t2 SET t1.j= JSON_SET(t1.j, '$[0]', 'a-3'),
                  t2.j= '["c-3", "d-1"]';
--#
-- source: suite/rpl/t/rpl_row_jsondiff_multitables.test:77
UPDATE t1, t2 SET t1.j= '["a-4", "b-1"]',
                  t2.j= JSON_SET(t2.j, '$[0]', 'c-4');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_multitables.test:88
UPDATE t1, t2 SET t1.j= '["a-5", "b-1"]',
                  t2.j= '["c-5", "d-1"]';
--#
-- source: suite/rpl/t/rpl_row_jsondiff_partial_to_full.test:19
INSERT INTO t VALUES (1, '{"name": "strawberry", "price": 1}');
--#
-- source: suite/rpl/t/rpl_row_jsondiff_partial_to_full.test:22
UPDATE t SET j= JSON_REPLACE(j, '$.name', "apple");
--#
-- source: suite/rpl/t/rpl_row_loaddata_concurrent.test:8
CREATE TABLE t1 (c1 char(50));
--#
-- source: suite/rpl/t/rpl_row_loaddata_concurrent_innodb.test:18
CREATE TABLE t1 (word CHAR(20) NOT NULL PRIMARY KEY) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_row_merge_engine.test:23
CREATE TABLE t2 (a int) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_row_merge_engine.test:27
CREATE TEMPORARY TABLE IF NOT EXISTS tt1_merge LIKE t1;
--#
-- source: suite/rpl/t/rpl_row_merge_engine.test:29
CREATE TABLE t1_merge LIKE tt1_merge;
--#
-- source: suite/rpl/t/rpl_row_merge_engine.test:40
UPDATE t1_merge SET a=10 WHERE a=1;
--#
-- source: suite/rpl/t/rpl_row_merge_engine.test:41
DELETE FROM t1_merge WHERE a=10;
--#
-- source: suite/rpl/t/rpl_row_merge_engine.test:52
DROP TABLE t1_merge, t1, t2;
--#
-- source: suite/rpl/t/rpl_row_multi_update_of_same_row.test:28
CREATE TABLE t2 (j INT NOT NULL PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_row_rec_comp_myisam.test:22
INSERT INTO t1(c1,c2) VALUES (10, b'1');
--#
-- source: suite/rpl/t/rpl_row_rec_comp_myisam.test:23
INSERT INTO t1(c1,c2) VALUES (NULL, b'1');
--#
-- source: suite/rpl/t/rpl_row_rec_comp_myisam.test:24
UPDATE t1 SET c1= 0;
--#
-- source: suite/rpl/t/rpl_row_record_find_myisam.test:10
CREATE TABLE t1 ( i1 int, c1 char(1), key ( i1 ));
--#
-- source: suite/rpl/t/rpl_row_record_find_myisam.test:11
INSERT IGNORE INTO t1 VALUES (1, 'a');
--#
-- source: suite/rpl/t/rpl_row_record_find_myisam.test:12
UPDATE t1 SET c1 = 'b' WHERE i1 = 1;
--#
-- source: suite/rpl/t/rpl_row_record_find_myisam.test:20
CREATE TABLE table1_myisam ( `bit_key` bit, `int_key` int, key (`bit_key` ), key (`int_key` ));
--#
-- source: suite/rpl/t/rpl_row_record_find_myisam.test:22
INSERT IGNORE INTO table1_myisam VALUES ('1', '-2146992385');
--#
-- source: suite/rpl/t/rpl_row_record_find_myisam.test:24
UPDATE `table1_myisam` SET `bit_key` = 0 WHERE `bit_key` = 1;
--#
-- source: suite/rpl/t/rpl_row_record_find_myisam.test:25
DROP TABLE table1_myisam;
--#
-- source: suite/rpl/t/rpl_row_slave_skip_error_all.test:28
CREATE TABLE t (name VARCHAR(25) DEFAULT NULL) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_row_slave_skip_error_all.test:49
UPDATE t SET name='New';
--#
-- source: suite/rpl/t/rpl_row_slave_skip_error_all.test:61
UPDATE t SET name='Old';
--#
-- source: suite/rpl/t/rpl_row_sp001.test:37
create table test.t1 (n MEDIUMINT NOT NULL AUTO_INCREMENT, f FLOAT, d DATETIME, PRIMARY KEY(n));
--#
-- source: suite/rpl/t/rpl_row_sp005.test:30
CREATE TABLE IF NOT EXISTS test.t1(id INT, data CHAR(16),PRIMARY KEY(id));
--#
-- source: suite/rpl/t/rpl_row_sp005.test:31
CREATE TABLE IF NOT EXISTS test.t2(id2 INT,PRIMARY KEY(id2));
--#
-- source: suite/rpl/t/rpl_row_sp005.test:32
CREATE TABLE IF NOT EXISTS test.t3(id3 INT,PRIMARY KEY(id3), c CHAR(16));
--#
-- source: suite/rpl/t/rpl_row_sp008.test:26
CREATE TABLE test.t1 (a INT,PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_sp008.test:27
CREATE TABLE test.t2 (a INT,PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_sp008.test:28
INSERT INTO test.t1 VALUES(1),(2);
--#
-- source: suite/rpl/t/rpl_row_sp009.test:21
CREATE TABLE test.t1 (a INT, PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_sp009.test:22
INSERT INTO test.t1 VALUES (1),(2),(3),(4);
--#
-- source: suite/rpl/t/rpl_row_sp009.test:23
CREATE TABLE test.t2 (a INT, PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_sp009.test:26
CREATE PROCEDURE test.p1 (arg1 CHAR(1))
BEGIN
  DECLARE b, c INT;
  IF arg1 = 'a' THEN
    BEGIN
      DECLARE cur1 CURSOR FOR SELECT A FROM test.t1 WHERE a % 2;
      DECLARE continue handler for not found set b = 1;
      SET b = 0;
      OPEN cur1;
      c1_repeat: REPEAT
        FETCH cur1 INTO c;
        IF (b = 1) THEN
          LEAVE c1_repeat;
        END IF;

        INSERT INTO test.t2 VALUES (c);
        UNTIL b = 1
      END REPEAT;
      CLOSE cur1;
    END;
  END IF;
  IF arg1 = 'b' THEN
    BEGIN
      DECLARE cur2 CURSOR FOR SELECT a FROM test.t1 WHERE NOT a % 2;
      DECLARE continue handler for not found set b = 1;
      SET b = 0;
      OPEN cur2;
      c2_repeat: REPEAT
        FETCH cur2 INTO c;
        IF (b = 1) THEN
          LEAVE c2_repeat;
        END IF;

        INSERT INTO test.t2 VALUES (c);
        UNTIL b = 1
      END REPEAT;
      CLOSE cur2;
    END;
  END IF;
END|
delimiter ;|

CALL test.p1('a');
SELECT * FROM test.t2 ORDER BY a;
--source include/rpl/sync_to_replica.inc
SELECT * FROM test.t2 ORDER BY a;
connection master;
truncate test.t2;


call test.p1('b');
select * from test.t2 ORDER BY a;
--source include/rpl/sync_to_replica.inc
SELECT * FROM test.t2 ORDER BY a;

connection master;
truncate test.t2;
SELECT * FROM test.t2 ORDER BY a;
--source include/rpl/sync_to_replica.inc
SELECT * FROM test.t2 ORDER BY a;


connection master;

DROP PROCEDURE test.p1;
DROP TABLE test.t1;
DROP TABLE test.t2;
--source include/rpl/sync_to_replica.inc


--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_row_sp010.test:20
CREATE PROCEDURE test.p1()
BEGIN
  INSERT INTO test.t1 VALUES(2);
END|
CREATE PROCEDURE test.p2()
BEGIN
  DROP TEMPORARY TABLE IF EXISTS test.t1;
  CREATE TEMPORARY TABLE test.t1 (a int, PRIMARY KEY(a));
  INSERT INTO test.t1 VALUES(1);
  CALL test.p1();
END|
delimiter ;|
CALL test.p2();
SELECT * FROM test.t1 ORDER BY a;

--source include/rpl/sync_to_replica.inc
show tables;

connection master;
delimiter;
--#
-- source: suite/rpl/t/rpl_row_sp010.test:40
CREATE PROCEDURE test.p3()
BEGIN
  INSERT INTO test.t2 VALUES(7);
END|
CREATE PROCEDURE test.p4()
BEGIN
  DROP TABLE IF EXISTS test.t2;
  CREATE TABLE test.t2 (a int, PRIMARY KEY(a));
  INSERT INTO test.t2 VALUES(6);
  CALL test.p3();
END|
delimiter ;|
CALL test.p4();
SELECT * FROM test.t2 ORDER BY a;

--source include/rpl/sync_to_replica.inc
SELECT * FROM test.t2 ORDER BY a;


connection master;

DROP PROCEDURE IF EXISTS test.p1;
DROP PROCEDURE IF EXISTS test.p2;
DROP PROCEDURE IF EXISTS test.p3;
DROP PROCEDURE IF EXISTS test.p4;
DROP TABLE IF EXISTS test.t1;
DROP TABLE IF EXISTS test.t2;
--source include/rpl/sync_to_replica.inc


--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_row_sp011.test:25
CREATE TABLE test.t1 (a int, PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_stages.test:40
UPDATE t1 SET c1= 2;
--#
-- source: suite/rpl/t/rpl_row_stages.test:41
DELETE FROM t1 WHERE c1=2;
--#
-- source: suite/rpl/t/rpl_row_stages.test:316
UPDATE t1 SET c1= 1000;
--#
-- source: suite/rpl/t/rpl_row_stages.test:317
DELETE FROM t1 WHERE c1=1000;
--#
-- source: suite/rpl/t/rpl_row_stages.test:378
UPDATE performance_schema.setup_instruments SET ENABLED = 'NO' WHERE NAME LIKE 'stage/sql/Applying batch of row changes%';
--#
-- source: suite/rpl/t/rpl_row_stages.test:435
UPDATE performance_schema.setup_instruments SET ENABLED = 'YES' WHERE NAME LIKE 'stage/sql/Applying batch of row changes%';
--#
-- source: suite/rpl/t/rpl_row_tbl_metadata.test:40
CREATE TABLE `t1` (
  `c1` int(11) NOT NULL AUTO_INCREMENT,
  `c2` varchar(30) NOT NULL,
  `c3` varchar(30) DEFAULT NULL,
  `c4` varchar(30) DEFAULT NULL,
  `c5` varchar(30) DEFAULT NULL,
  `c6` varchar(30) DEFAULT NULL,
  `c7` varchar(30) DEFAULT NULL,
  `c8` varchar(30) DEFAULT NULL,
  `c9` varchar(30) DEFAULT NULL,
  `c10` varchar(30) DEFAULT NULL,
  `c11` varchar(30) DEFAULT NULL,
  `c12` varchar(30) DEFAULT NULL,
  `c13` varchar(30) DEFAULT NULL,
  `c14` varchar(30) DEFAULT NULL,
  `c15` varchar(30) DEFAULT NULL,
  `c16` varchar(30) DEFAULT NULL,
  `c17` varchar(30) DEFAULT NULL,
  `c18` varchar(30) DEFAULT NULL,
  `c19` varchar(30) DEFAULT NULL,
  `c20` varchar(30) DEFAULT NULL,
  `c21` varchar(30) DEFAULT NULL,
  `c22` varchar(30) DEFAULT NULL,
  `c23` varchar(30) DEFAULT NULL,
  `c24` varchar(30) DEFAULT NULL,
  `c25` varchar(30) DEFAULT NULL,
  `c26` varchar(30) DEFAULT NULL,
  `c27` varchar(30) DEFAULT NULL,
  `c28` varchar(30) DEFAULT NULL,
  `c29` varchar(30) DEFAULT NULL,
  `c30` varchar(30) DEFAULT NULL,
  `c31` varchar(30) DEFAULT NULL,
  `c32` varchar(30) DEFAULT NULL,
  `c33` varchar(30) DEFAULT NULL,
  `c34` varchar(30) DEFAULT NULL,
  `c35` varchar(30) DEFAULT NULL,
  `c36` varchar(30) DEFAULT NULL,
  `c37` varchar(30) DEFAULT NULL,
  `c38` varchar(30) DEFAULT NULL,
  `c39` varchar(30) DEFAULT NULL,
  `c40` varchar(30) DEFAULT NULL,
  `c41` varchar(30) DEFAULT NULL,
  `c42` varchar(30) DEFAULT NULL,
  `c43` varchar(30) DEFAULT NULL,
  `c44` varchar(30) DEFAULT NULL,
  `c45` varchar(30) DEFAULT NULL,
  `c46` varchar(30) DEFAULT NULL,
  `c47` varchar(30) DEFAULT NULL,
  `c48` varchar(30) DEFAULT NULL,
  `c49` varchar(30) DEFAULT NULL,
  `c50` varchar(30) DEFAULT NULL,
  `c51` varchar(30) DEFAULT NULL,
  `c52` varchar(30) DEFAULT NULL,
  `c53` varchar(30) DEFAULT NULL,
  `c54` varchar(30) DEFAULT NULL,
  `c55` varchar(30) DEFAULT NULL,
  `c56` varchar(30) DEFAULT NULL,
  `c57` varchar(30) DEFAULT NULL,
  `c58` varchar(30) DEFAULT NULL,
  `c59` varchar(30) DEFAULT NULL,
  `c60` varchar(30) DEFAULT NULL,
  `c61` varchar(30) DEFAULT NULL,
  `c62` varchar(30) DEFAULT NULL,
  `c63` varchar(30) DEFAULT NULL,
  `c64` varchar(30) DEFAULT NULL,
  `c65` varchar(30) DEFAULT NULL,
  `c66` varchar(30) DEFAULT NULL,
  `c67` varchar(30) DEFAULT NULL,
  `c68` varchar(30) DEFAULT NULL,
  `c69` varchar(30) DEFAULT NULL,
  `c70` varchar(30) DEFAULT NULL,
  `c71` varchar(30) DEFAULT NULL,
  `c72` varchar(30) DEFAULT NULL,
  `c73` varchar(30) DEFAULT NULL,
  `c74` varchar(30) DEFAULT NULL,
  `c75` varchar(30) DEFAULT NULL,
  `c76` varchar(30) DEFAULT NULL,
  `c77` varchar(30) DEFAULT NULL,
  `c78` varchar(30) DEFAULT NULL,
  `c79` varchar(30) DEFAULT NULL,
  `c80` varchar(30) DEFAULT NULL,
  `c81` varchar(30) DEFAULT NULL,
  `c82` varchar(30) DEFAULT NULL,
  `c83` varchar(30) DEFAULT NULL,
  `c84` varchar(30) DEFAULT NULL,
  `c85` varchar(30) DEFAULT NULL,
  `c86` varchar(30) DEFAULT NULL,
  `c87` varchar(30) DEFAULT NULL,
  `c88` varchar(30) DEFAULT NULL,
  `c89` varchar(30) DEFAULT NULL,
  `c90` varchar(30) DEFAULT NULL,
  `c91` varchar(30) DEFAULT NULL,
  `c92` varchar(30) DEFAULT NULL,
  `c93` varchar(30) DEFAULT NULL,
  `c94` varchar(30) DEFAULT NULL,
  `c95` varchar(30) DEFAULT NULL,
  `c96` varchar(30) DEFAULT NULL,
  `c97` varchar(30) DEFAULT NULL,
  `c98` varchar(30) DEFAULT NULL,
  `c99` varchar(30) DEFAULT NULL,
  `c100` varchar(30) DEFAULT NULL,
  `c101` varchar(30) DEFAULT NULL,
  `c102` varchar(30) DEFAULT NULL,
  `c103` varchar(30) DEFAULT NULL,
  `c104` varchar(30) DEFAULT NULL,
  `c105` varchar(30) DEFAULT NULL,
  `c106` varchar(30) DEFAULT NULL,
  `c107` varchar(30) DEFAULT NULL,
  `c108` varchar(30) DEFAULT NULL,
  `c109` varchar(30) DEFAULT NULL,
  `c110` varchar(30) DEFAULT NULL,
  `c111` varchar(30) DEFAULT NULL,
  `c112` varchar(30) DEFAULT NULL,
  `c113` varchar(30) DEFAULT NULL,
  `c114` varchar(30) DEFAULT NULL,
  `c115` varchar(30) DEFAULT NULL,
  `c116` varchar(30) DEFAULT NULL,
  `c117` varchar(30) DEFAULT NULL,
  `c118` varchar(30) DEFAULT NULL,
  `c119` varchar(30) DEFAULT NULL,
  `c120` varchar(30) DEFAULT NULL,
  `c121` varchar(30) DEFAULT NULL,
  `c122` varchar(30) DEFAULT NULL,
  `c123` varchar(30) DEFAULT NULL,
  `c124` varchar(30) DEFAULT NULL,
  `c125` varchar(30) DEFAULT NULL,
  `c126` varchar(30) DEFAULT NULL,
  `c127` varchar(30) DEFAULT NULL,
  `c128` varchar(30) DEFAULT NULL,
  `c129` varchar(30) DEFAULT NULL,
  `c130` varchar(30) DEFAULT NULL,
  `c131` varchar(30) DEFAULT NULL,
  `c132` varchar(30) DEFAULT NULL,
  `c133` varchar(30) DEFAULT NULL,
  `c134` varchar(30) DEFAULT NULL,
  `c135` varchar(30) DEFAULT NULL,
  `c136` varchar(30) DEFAULT NULL,
  `c137` varchar(30) DEFAULT NULL,
  `c138` varchar(30) DEFAULT NULL,
  `c139` varchar(30) DEFAULT NULL,
  `c140` varchar(30) DEFAULT NULL,
  `c141` varchar(30) DEFAULT NULL,
  `c142` varchar(30) DEFAULT NULL,
  `c143` varchar(30) DEFAULT NULL,
  `c144` varchar(30) DEFAULT NULL,
  `c145` varchar(30) DEFAULT NULL,
  `c146` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`c1`)
) ENGINE=InnoDB CHARACTER SET latin1;
--#
-- source: suite/rpl/t/rpl_row_tbl_metadata.test:193
INSERT INTO `t1`(c2) VALUES ('1');
--#
-- source: suite/rpl/t/rpl_row_tbl_metadata.test:258
open(FILE, ">", "$file") or die "Unable to open bug 50018 generated SQL file: $!" ;
--#
-- source: suite/rpl/t/rpl_row_tbl_metadata.test:300
EOF
















--source include/rpl/sync_to_replica.inc


FLUSH LOGS;
--#
-- source: suite/rpl/t/rpl_row_trig001.test:23
DROP TRIGGER test.t2_ai;
--#
-- source: suite/rpl/t/rpl_row_trig001.test:25
DROP TRIGGER test.t3_bi_t2;
--#
-- source: suite/rpl/t/rpl_row_trig001.test:36
CREATE TABLE test.t1 (n MEDIUMINT NOT NULL, d DATETIME, PRIMARY KEY(n));
--#
-- source: suite/rpl/t/rpl_row_trig001.test:37
CREATE TABLE test.t2 (n MEDIUMINT NOT NULL AUTO_INCREMENT, f FLOAT, d DATETIME, PRIMARY KEY(n));
--#
-- source: suite/rpl/t/rpl_row_trig001.test:38
CREATE TABLE test.t3 (n MEDIUMINT NOT NULL AUTO_INCREMENT, d DATETIME, PRIMARY KEY(n));
--#
-- source: suite/rpl/t/rpl_row_trig001.test:40
INSERT INTO test.t1 VALUES (1,NOW());
--#
-- source: suite/rpl/t/rpl_row_trig002.test:29
CREATE TABLE test.t2 (value CHAR(30),domain_id INT, mailaccount_id INT, program CHAR(30),keey CHAR(30),PRIMARY KEY(domain_id));
--#
-- source: suite/rpl/t/rpl_row_trig002.test:31
CREATE TABLE test.t3 (value CHAR(30),domain_id INT, mailaccount_id INT, program CHAR(30),keey CHAR(30),PRIMARY KEY(domain_id));
--#
-- source: suite/rpl/t/rpl_row_trig002.test:33
CREATE TABLE test.t1 (id INT,domain CHAR(30),PRIMARY KEY(id));
--#
-- source: suite/rpl/t/rpl_row_trig002.test:36
CREATE TRIGGER test.t2_ai AFTER INSERT ON test.t2 FOR EACH ROW UPDATE test.t3 ms, test.t1 d  SET ms.value='No' WHERE ms.domain_id = (SELECT max(id) FROM test.t1 WHERE domain='example.com') AND ms.mailaccount_id IS NULL  AND ms.program='spamfilter' AND ms.keey='scan_incoming'|
delimiter ;|

INSERT INTO test.t1 VALUES (1, 'example.com'),(2, 'mysql.com'),(3, 'earthmotherwear.com'), (4, 'yahoo.com'),(5, 'example.com');

SELECT * FROM test.t1 ORDER BY id;

--source include/rpl/sync_to_replica.inc
SELECT * FROM test.t1 ORDER BY id;
connection master;

INSERT INTO test.t3 VALUES ('Yes', 5, NULL, 'spamfilter','scan_incoming');
INSERT INTO test.t3 VALUES ('Yes', 1, NULL, 'spamfilter','scan_incoming');
INSERT INTO test.t2 VALUES ('Yes', 1, NULL, 'spamfilter','scan_incoming');

select * from test.t2;
select * from test.t3 order by value;
--source include/rpl/sync_to_replica.inc
select * from test.t2;
select * from test.t3 order by value;
connection master;

DELETE FROM test.t1 WHERE id = 1;

SELECT * FROM test.t1 ORDER BY id;
connection master;
SELECT * FROM test.t1 ORDER BY id;
--source include/rpl/sync_to_replica.inc
SELECT * FROM test.t1 ORDER BY id;


connection master;

DROP TRIGGER test.t2_ai;
DROP TABLE test.t1;
DROP TABLE test.t2;
DROP TABLE test.t3;
--source include/rpl/sync_to_replica.inc


--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_row_trig003.test:23
DROP TRIGGER test.t1_bi;
--#
-- source: suite/rpl/t/rpl_row_trig003.test:27
DROP TRIGGER test.t1_bu;
--#
-- source: suite/rpl/t/rpl_row_trig003.test:29
DROP TRIGGER test.t2_au;
--#
-- source: suite/rpl/t/rpl_row_trig003.test:31
DROP TRIGGER test.t1_bd;
--#
-- source: suite/rpl/t/rpl_row_trig003.test:33
DROP TRIGGER test.t2_ad;
--#
-- source: suite/rpl/t/rpl_row_trig003.test:41
CREATE TABLE test.t1 (id MEDIUMINT NOT NULL AUTO_INCREMENT, b1 BIT(8), vc VARCHAR(255), bc CHAR(255), d DECIMAL(10,4) DEFAULT 0, f FLOAT DEFAULT 0, total BIGINT UNSIGNED, y YEAR, t TIMESTAMP,PRIMARY KEY(id));
--#
-- source: suite/rpl/t/rpl_row_trig003.test:42
CREATE TABLE test.t2 (id MEDIUMINT NOT NULL AUTO_INCREMENT, b1 BIT(8), vc VARCHAR(255), bc CHAR(255), d DECIMAL(10,4) DEFAULT 0, f FLOAT DEFAULT 0, total BIGINT UNSIGNED, y YEAR, t TIMESTAMP,PRIMARY KEY(id));
--#
-- source: suite/rpl/t/rpl_row_trig003.test:43
CREATE TABLE test.t3 (id MEDIUMINT NOT NULL AUTO_INCREMENT, b1 BIT(8), vc VARCHAR(255), bc CHAR(255), d DECIMAL(10,4) DEFAULT 0, f FLOAT DEFAULT 0, total BIGINT UNSIGNED, y YEAR, t TIMESTAMP,PRIMARY KEY(id));
--#
-- source: suite/rpl/t/rpl_row_trunc_temp.test:13
CREATE TEMPORARY TABLE t1(c1 INTEGER);
--#
-- source: suite/rpl/t/rpl_row_trunc_temp.test:14
CREATE TABLE t2(c1 INTEGER);
--#
-- source: suite/rpl/t/rpl_row_trunc_temp.test:17
CREATE TABLE t1(c1 INTEGER);
--#
-- source: suite/rpl/t/rpl_row_unsafe_funcs.test:16
INSERT INTO t1 VALUES (2),(3),(4),(5),(6);
--#
-- source: suite/rpl/t/rpl_row_unsafe_funcs.test:19
INSERT INTO t2 SELECT 1, ROW_COUNT();
--#
-- source: suite/rpl/t/rpl_row_unsafe_funcs.test:21
INSERT INTO t1 VALUES (2),(3),(4);
--#
-- source: suite/rpl/t/rpl_row_unsafe_funcs.test:22
INSERT INTO t2 SELECT 2, ROW_COUNT();
--#
-- source: suite/rpl/t/rpl_row_unsafe_funcs.test:25
SELECT b FROM t2 ORDER BY a;
--#
-- source: suite/rpl/t/rpl_row_utf16.test:9
CREATE TABLE t1(c1 CHAR(10) CHARACTER SET utf16 DEFAULT 'ola');
--#
-- source: suite/rpl/t/rpl_row_utf32.test:15
CREATE TABLE t1 (c1 char(255) DEFAULT NULL, KEY c1 (c1))
ROW_FORMAT=DYNAMIC DEFAULT CHARSET=utf32;
--#
-- source: suite/rpl/t/rpl_row_utf32.test:36
CREATE TABLE t1 ( c1 varchar(255) DEFAULT NULL, KEY c1 (c1))
ROW_FORMAT=DYNAMIC DEFAULT CHARSET=utf32;
--#
-- source: suite/rpl/t/rpl_row_utf32.test:43
INSERT INTO t1(c1) VALUES ('insert into t1');
--#
-- source: suite/rpl/t/rpl_row_view01.test:20
CREATE TABLE mysqltest1.t1 (a INT, c CHAR(6),PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_view01.test:21
CREATE TABLE mysqltest1.t2 (a INT, c CHAR(6),PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_view01.test:22
CREATE TABLE mysqltest1.t3 (a INT, c CHAR(6), c2 CHAR(6), PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_view01.test:23
CREATE TABLE mysqltest1.t4 (a INT, qty INT, price INT,PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_view01.test:24
CREATE TABLE mysqltest1.t5 (qty INT, price INT, total INT, PRIMARY KEY(qty));
--#
-- source: suite/rpl/t/rpl_row_view01.test:25
INSERT INTO mysqltest1.t1 VALUES (1,'Thank'),(2,'it'),(3,'Friday');
--#
-- source: suite/rpl/t/rpl_row_view01.test:26
INSERT INTO mysqltest1.t2 VALUES (1,'GOD'),(2,'is'),(3,'TGIF');
--#
-- source: suite/rpl/t/rpl_row_view01.test:27
INSERT INTO mysqltest1.t4 VALUES(1, 3, 50),(2, 18, 3),(4, 4, 4);
--#
-- source: suite/rpl/t/rpl_row_view01.test:30
CREATE VIEW mysqltest1.v2 AS SELECT qty, price, qty*price AS value FROM mysqltest1.t4 ORDER BY qty;
--#
-- source: suite/rpl/t/rpl_row_view01.test:31
CREATE VIEW mysqltest1.v1 AS SELECT t1.a, t1.c, t2.c as c2 FROM mysqltest1.t1 as t1, mysqltest1.t2 AS t2 WHERE mysqltest1.t1.a = mysqltest1.t2.a ORDER BY a;
--#
-- source: suite/rpl/t/rpl_row_view01.test:32
CREATE VIEW mysqltest1.v3 AS SELECT * FROM mysqltest1.t1;
--#
-- source: suite/rpl/t/rpl_row_view01.test:36
SELECT * FROM mysqltest1.v2;
--#
-- source: suite/rpl/t/rpl_row_view01.test:37
SELECT * FROM mysqltest1.v1;
--#
-- source: suite/rpl/t/rpl_row_view01.test:45
CREATE TABLE mysqltest1.t10 (a INT, PRIMARY KEY(a));
--#
-- source: suite/rpl/t/rpl_row_view01.test:54
INSERT INTO mysqltest1.t5 SELECT * FROM mysqltest1.v2;
--#
-- source: suite/rpl/t/rpl_row_view01.test:55
INSERT INTO mysqltest1.t3 SELECT * FROM mysqltest1.v1;
--#
-- source: suite/rpl/t/rpl_row_view01.test:57
SELECT * FROM mysqltest1.t5 ORDER BY qty;
--#
-- source: suite/rpl/t/rpl_row_view01.test:58
SELECT * FROM mysqltest1.t3 ORDER BY a;
--#
-- source: suite/rpl/t/rpl_row_view01.test:64
INSERT INTO mysqltest1.v4 VALUES (4,'TEST');
--#
-- source: suite/rpl/t/rpl_row_view01.test:66
SELECT * FROM mysqltest1.t1 ORDER BY a;
--#
-- source: suite/rpl/t/rpl_row_view01.test:67
SELECT * FROM mysqltest1.v4 ORDER BY a;
--#
-- source: suite/rpl/t/rpl_row_view01.test:75
DROP VIEW IF EXISTS mysqltest1.v1;
--#
-- source: suite/rpl/t/rpl_row_view01.test:76
DROP VIEW IF EXISTS mysqltest1.v2;
--#
-- source: suite/rpl/t/rpl_row_view01.test:77
DROP VIEW IF EXISTS mysqltest1.v3;
--#
-- source: suite/rpl/t/rpl_row_view01.test:78
DROP VIEW IF EXISTS mysqltest1.v4;
--#
-- source: suite/rpl/t/rpl_row_view01.test:79
DROP TABLE IF EXISTS mysqltest1.t3;
--#
-- source: suite/rpl/t/rpl_row_view01.test:81
DROP TABLE IF EXISTS mysqltest1.t2;
--#
-- source: suite/rpl/t/rpl_row_view01.test:82
DROP TABLE IF EXISTS mysqltest1.t4;
--#
-- source: suite/rpl/t/rpl_row_view01.test:83
DROP TABLE IF EXISTS mysqltest1.t10;
--#
-- source: suite/rpl/t/rpl_row_wide_table.test:15
DROP TABLE IF EXISTS t300;
--#
-- source: suite/rpl/t/rpl_row_wide_table.test:20
create table t300 (
f1 int,
f2 int,
f3 int,
f4 int,
f5 int,
f6 int,
f7 int,
f8 int,
f9 int,
f10 int,
f11 int,
f12 int,
f13 int,
f14 int,
f15 int,
f16 int,
f17 int,
f18 int,
f19 int,
f20 int,
f21 int,
f22 int,
f23 int,
f24 int,
f25 int,
f26 int,
f27 int,
f28 int,
f29 int,
f30 int,
f31 int,
f32 int,
f33 int,
f34 int,
f35 int,
f36 int,
f37 int,
f38 int,
f39 int,
f40 int,
f41 int,
f42 int,
f43 int,
f44 int,
f45 int,
f46 int,
f47 int,
f48 int,
f49 int,
f50 int,
f51 int,
f52 int,
f53 int,
f54 int,
f55 int,
f56 int,
f57 int,
f58 int,
f59 int,
f60 int,
f61 int,
f62 int,
f63 int,
f64 int,
f65 int,
f66 int,
f67 int,
f68 int,
f69 int,
f70 int,
f71 int,
f72 int,
f73 int,
f74 int,
f75 int,
f76 int,
f77 int,
f78 int,
f79 int,
f80 int,
f81 int,
f82 int,
f83 int,
f84 int,
f85 int,
f86 int,
f87 int,
f88 int,
f89 int,
f90 int,
f91 int,
f92 int,
f93 int,
f94 int,
f95 int,
f96 int,
f97 int,
f98 int,
f99 int,
f100 int,
f101 int,
f102 int,
f103 int,
f104 int,
f105 int,
f106 int,
f107 int,
f108 int,
f109 int,
f110 int,
f111 int,
f112 int,
f113 int,
f114 int,
f115 int,
f116 int,
f117 int,
f118 int,
f119 int,
f120 int,
f121 int,
f122 int,
f123 int,
f124 int,
f125 int,
f126 int,
f127 int,
f128 int,
f129 int,
f130 int,
f131 int,
f132 int,
f133 int,
f134 int,
f135 int,
f136 int,
f137 int,
f138 int,
f139 int,
f140 int,
f141 int,
f142 int,
f143 int,
f144 int,
f145 int,
f146 int,
f147 int,
f148 int,
f149 int,
f150 int,
f151 int,
f152 int,
f153 int,
f154 int,
f155 int,
f156 int,
f157 int,
f158 int,
f159 int,
f160 int,
f161 int,
f162 int,
f163 int,
f164 int,
f165 int,
f166 int,
f167 int,
f168 int,
f169 int,
f170 int,
f171 int,
f172 int,
f173 int,
f174 int,
f175 int,
f176 int,
f177 int,
f178 int,
f179 int,
f180 int,
f181 int,
f182 int,
f183 int,
f184 int,
f185 int,
f186 int,
f187 int,
f188 int,
f189 int,
f190 int,
f191 int,
f192 int,
f193 int,
f194 int,
f195 int,
f196 int,
f197 int,
f198 int,
f199 int,
f200 int,
f201 int,
f202 int,
f203 int,
f204 int,
f205 int,
f206 int,
f207 int,
f208 int,
f209 int,
f210 int,
f211 int,
f212 int,
f213 int,
f214 int,
f215 int,
f216 int,
f217 int,
f218 int,
f219 int,
f220 int,
f221 int,
f222 int,
f223 int,
f224 int,
f225 int,
f226 int,
f227 int,
f228 int,
f229 int,
f230 int,
f231 int,
f232 int,
f233 int,
f234 int,
f235 int,
f236 int,
f237 int,
f238 int,
f239 int,
f240 int,
f241 int,
f242 int,
f243 int,
f244 int,
f245 int,
f246 int,
f247 int,
f248 int,
f249 int,
f250 int,
f251 int,
f252 int,
f253 int,
f254 int,
f255 int,
f256 int,
f257 int,
f258 int,
f259 int,
f260 int,
f261 int,
f262 int,
f263 int,
f264 int,
f265 int,
f266 int,
f267 int,
f268 int,
f269 int,
f270 int,
f271 int,
f272 int,
f273 int,
f274 int,
f275 int,
f276 int,
f277 int,
f278 int,
f279 int,
f280 int,
f281 int,
f282 int,
f283 int,
f284 int,
f285 int,
f286 int,
f287 int,
f288 int,
f289 int,
f290 int,
f291 int,
f292 int,
f293 int,
f294 int,
f295 int,
f296 int,
f297 int,
f298 int,
f299 int,
f300 int,
 primary key (f1));
--#
-- source: suite/rpl/t/rpl_row_wide_table.test:323
insert into t300 set f1= 1;
--#
-- source: suite/rpl/t/rpl_row_wide_table.test:331
select count(*) as one from t300;
--#
-- source: suite/rpl/t/rpl_row_wide_table.test:335
DROP TABLE t300;
--#
-- source: suite/rpl/t/rpl_savepoint.test:15
DROP TABLE IF EXISTS tt, nt;
--#
-- source: suite/rpl/t/rpl_savepoint.test:19
CREATE TABLE nt (i INT) ENGINE = MyISAM;
--#
-- source: suite/rpl/t/rpl_savepoint.test:22
INSERT INTO nt VALUES (1);
--#
-- source: suite/rpl/t/rpl_savepoint.test:23
SAVEPOINT insert_statement;
--#
-- source: suite/rpl/t/rpl_savepoint.test:24
INSERT INTO tt VALUES (1);
--#
-- source: suite/rpl/t/rpl_savepoint.test:34
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND info = "DROP TABLE tt";
--#
-- source: suite/rpl/t/rpl_savepoint.test:37
ROLLBACK TO SAVEPOINT insert_statement;
--#
-- source: suite/rpl/t/rpl_savepoint.test:48
DROP TABLE nt;
--#
-- source: suite/rpl/t/rpl_seconds_behind_master.test:219
INSERT INTO t1 VALUES (47);
--#
-- source: suite/rpl/t/rpl_semi_sync_compressed_protocol_connection_drop.test:47
CREATE TABLE t1(id int, number int);
--#
-- source: suite/rpl/t/rpl_semi_sync_compressed_protocol_connection_drop.test:52
INSERT INTO t1 values (1, 2);
--#
-- source: suite/rpl/t/rpl_semi_sync_compressed_protocol_connection_drop.test:53
INSERT INTO t2 values (2, 1);
--#
-- source: suite/rpl/t/rpl_semi_sync_event.test:55
INSERT INTO t1 (f) VALUES ('a'),('a'),('a'),('a'),('a');
--#
-- source: suite/rpl/t/rpl_semi_sync_event.test:57
INSERT INTO t1 SELECT i+5, f FROM t1;
--#
-- source: suite/rpl/t/rpl_semi_sync_event.test:58
INSERT INTO t1 SELECT i+10, f FROM t1;
--#
-- source: suite/rpl/t/rpl_semi_sync_turn_on_off_optimize_for_static_plugin_config.test:53
CREATE TABLE t (a int);
--#
-- source: suite/rpl/t/rpl_session_var.test:12
create table t1(a varchar(100),b int);
--#
-- source: suite/rpl/t/rpl_session_var.test:14
insert into t1 values('My'||'SQL', 1);
--#
-- source: suite/rpl/t/rpl_session_var.test:16
insert into t1 values('1'||'2', 2);
--#
-- source: suite/rpl/t/rpl_session_var.test:17
select * from t1 where b<3 order by a;
--#
-- source: suite/rpl/t/rpl_session_var.test:24
insert into t1 values(LTRIM          ('  MySQL'), 3);
--#
-- source: suite/rpl/t/rpl_session_var.test:26
create table "t2" ("a" int);
--#
-- source: suite/rpl/t/rpl_session_var.test:29
create table t1(a int auto_increment primary key);
--#
-- source: suite/rpl/t/rpl_session_var.test:30
create table t2(b int, a int);
--#
-- source: suite/rpl/t/rpl_session_var.test:49
insert into t2 select 1,a from t1 where a is null;
--#
-- source: suite/rpl/t/rpl_session_var_myisam.test:18
CREATE TABLE t1 (
  `id` int(11) NOT NULL auto_increment,
  `data` varchar(100),
  PRIMARY KEY  (`id`)
 ) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_session_var_myisam.test:24
INSERT INTO t1(data) VALUES(SESSION_USER());
--#
-- source: suite/rpl/t/rpl_session_var_myisam.test:27
SELECT length(data) < 100 FROM t1;
--#
-- source: suite/rpl/t/rpl_set_charset.test:12
create table t1 (a varchar(255) character set latin2, b varchar(4));
--#
-- source: suite/rpl/t/rpl_set_charset.test:25
select hex(a),b from t1 order by b;
--#
-- source: suite/rpl/t/rpl_show_errors.test:19
CREATE TABLE t1 (a INT, b blob, PRIMARY KEY(b(512)));
--#
-- source: suite/rpl/t/rpl_show_slave_running.test:23
select rcs.SERVICE_STATE as Replica_IO_Running, ras.SERVICE_STATE as Replica_SQL_Running from performance_schema.replication_applier_status ras, performance_schema.replication_connection_status rcs;
--#
-- source: suite/rpl/t/rpl_show_slave_status_deadlock.test:26
CREATE TABLE t1 (f INT) ENGINE= INNODB;
--#
-- source: suite/rpl/t/rpl_skip_error.test:32
create table t1 (n int not null primary key);
--#
-- source: suite/rpl/t/rpl_skip_error.test:43
insert into t1 values (2),(3);
--#
-- source: suite/rpl/t/rpl_skip_error.test:47
select * from t1 order by n;
--#
-- source: suite/rpl/t/rpl_skip_error.test:50
insert into t1 values (7),(8);
--#
-- source: suite/rpl/t/rpl_skip_error.test:54
insert into t1 values (7), (8), (9);
--#
-- source: suite/rpl/t/rpl_skip_error.test:70
create table t1(a int primary key);
--#
-- source: suite/rpl/t/rpl_skip_error.test:99
CREATE TABLE t1(id INT NOT NULL PRIMARY KEY, data INT) Engine=InnoDB;
--#
-- source: suite/rpl/t/rpl_skip_error.test:113
INSERT INTO t1 VALUES(2, 1);
--#
-- source: suite/rpl/t/rpl_skip_error.test:115
INSERT INTO t1 VALUES(4, 1);
--#
-- source: suite/rpl/t/rpl_skip_error.test:118
DELETE FROM t1 WHERE id = 4;
--#
-- source: suite/rpl/t/rpl_skip_error.test:120
UPDATE t1 SET id= id + 3, data = 2;
--#
-- source: suite/rpl/t/rpl_skip_error_myisam.test:43
CREATE TABLE t2(id INT NOT NULL PRIMARY KEY, data INT) Engine=MyIsam;
--#
-- source: suite/rpl/t/rpl_skip_error_myisam.test:55
INSERT INTO t2 VALUES(2, 1);
--#
-- source: suite/rpl/t/rpl_skip_error_myisam.test:56
INSERT INTO t2 VALUES(3, 1);
--#
-- source: suite/rpl/t/rpl_skip_error_myisam.test:57
INSERT INTO t2 VALUES(5, 1);
--#
-- source: suite/rpl/t/rpl_skip_error_myisam.test:60
DELETE FROM t2 WHERE id = 5;
--#
-- source: suite/rpl/t/rpl_skip_error_myisam.test:62
UPDATE t2 SET id= id + 3, data = 2;
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave.test:22
CREATE TABLE t1_trans (n INT NOT NULL PRIMARY KEY) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave.test:28
CREATE TABLE t2_trans (a INT) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave.test:29
INSERT INTO t1_trans VALUES (1);
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave.test:30
INSERT INTO t1_trans VALUES (2);
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave.test:34
CREATE TABLE t2_trans (a INT);
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave.test:75
DROP TABLE t1_trans, t2_trans;
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave_myisam.test:25
CREATE TABLE t1_nontrans (n INT NOT NULL PRIMARY KEY) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave_myisam.test:30
CREATE TABLE t2_nontrans (a INT) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave_myisam.test:31
INSERT INTO t1_nontrans VALUES (1);
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave_myisam.test:32
INSERT INTO t1_nontrans VALUES (2);
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave_myisam.test:36
CREATE TABLE t2_nontrans (a INT);
--#
-- source: suite/rpl/t/rpl_skip_error_no_binlog_slave_myisam.test:76
DROP TABLE t1_nontrans, t2_nontrans;
--#
-- source: suite/rpl/t/rpl_skip_incident_error.test:58
INSERT INTO t1 (c1, data) VALUES (2, 'b');
--#
-- source: suite/rpl/t/rpl_skip_slave_err_warnings.test:27
INSERT INTO test.t1 VALUES (100);
--#
-- source: suite/rpl/t/rpl_slave_grp_exec.test:32
CREATE TABLE t1 (a INT NOT NULL, b VARCHAR(10)) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_slave_load_in.test:44
create table t2(a int not null auto_increment, b int, primary key(a)) engine=innodb;
--#
-- source: suite/rpl/t/rpl_slave_load_in.test:48
insert into t2(b) values (1);
--#
-- source: suite/rpl/t/rpl_slave_load_in.test:49
insert into t2(b) values (2);
--#
-- source: suite/rpl/t/rpl_slave_load_in_myisam.test:46
create table t1(a int not null auto_increment, b int, primary key(a)) engine=myisam;
--#
-- source: suite/rpl/t/rpl_slave_load_remove_tmpfile.test:36
create table t1(a int not null auto_increment, b int, primary key(a)) engine=innodb;
--#
-- source: suite/rpl/t/rpl_slave_load_remove_tmpfile.test:39
insert into t1(b) values (1);
--#
-- source: suite/rpl/t/rpl_slave_load_remove_tmpfile.test:40
insert into t1(b) values (2);
--#
-- source: suite/rpl/t/rpl_slow_query_log.test:72
SELECT * FROM mysql.slow_log;
--#
-- source: suite/rpl/t/rpl_source_retry_count_zero_reconnect_limit.test:53
CREATE TABLE t_retry_zero (id INT PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_source_retry_count_zero_reconnect_limit.test:54
INSERT INTO t_retry_zero VALUES (1);
--#
-- source: suite/rpl/t/rpl_source_retry_count_zero_reconnect_limit.test:61
DROP TABLE t_retry_zero;
--#
-- source: suite/rpl/t/rpl_sp_privileges.test:23
CREATE TABLE t1 (f INT NOT NULL PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_spec_variables.test:60
CREATE TABLE t2 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY, b VARCHAR(10), c CHAR(254)) ENGINE=MEMORY;
--#
-- source: suite/rpl/t/rpl_spec_variables.test:65
INSERT INTO t2 (b,c) VALUES ('slave', REPEAT('A', 254));
--#
-- source: suite/rpl/t/rpl_spec_variables.test:98
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY, b VARCHAR(10));
--#
-- source: suite/rpl/t/rpl_spec_variables.test:99
CREATE TABLE t2 (a INT NOT NULL PRIMARY KEY, b VARCHAR(10)) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_spec_variables.test:102
CREATE TABLE t3 (a INT NOT NULL PRIMARY KEY, b VARCHAR(10));
--#
-- source: suite/rpl/t/rpl_spec_variables.test:136
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY, b VARCHAR(10), c DATE);
--#
-- source: suite/rpl/t/rpl_spec_variables.test:137
INSERT INTO t1 VALUES (1, 'master', '0000-00-00');
--#
-- source: suite/rpl/t/rpl_spec_variables.test:142
INSERT INTO t1 VALUES (1, 'slave', '0000-00-00');
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:36
CREATE TABLE t1 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY, b VARCHAR(10)) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:37
INSERT INTO t1 (b) VALUES ('master');
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:42
CREATE TABLE t2 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY, b VARCHAR(10)) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:43
INSERT INTO t1 (b) VALUES ('slave');
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:45
INSERT INTO t2 (b) VALUES ('slave');
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:96
CREATE TABLE s1.t1 (a INT NOT NULL PRIMARY KEY, b VARCHAR(10)) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:104
CREATE TABLE s1.t2 (a INT NOT NULL PRIMARY KEY, b VARCHAR(10)) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:105
CREATE TABLE s2.t1 (a INT NOT NULL PRIMARY KEY, b VARCHAR(10)) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:109
DROP TABLE s2.t1;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:121
DROP TABLE IF EXISTS s1.t1,s1.t2;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:140
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY, b VARCHAR(10), c INT) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:141
INSERT INTO t1 VALUES (1, 'master ', WEEK('2008-01-07'));
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:145
INSERT INTO t1 VALUES (2, 'slave ', WEEK('2008-01-07'));
--#
-- source: suite/rpl/t/rpl_spec_variables_myisam.test:166
CREATE TABLE t1 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY, b VARCHAR(20), c CHAR(254)) ENGINE=MyISAM;
--#
-- source: suite/rpl/t/rpl_special_charset.test:18
CREATE TABLE t1(i VARCHAR(20)) CHARACTER SET latin1;
--#
-- source: suite/rpl/t/rpl_special_charset.test:19
INSERT INTO t1 VALUES (0xFFFF);
--#
-- source: suite/rpl/t/rpl_sql_require_primary_key.test:19
CREATE TABLE t2 (c1 INT, c2 TEXT);
--#
-- source: suite/rpl/t/rpl_ssl.test:23
create table t1 (t int auto_increment, KEY(t));
--#
-- source: suite/rpl/t/rpl_ssl.test:32
SOURCE_USER='replssl',
  SOURCE_PASSWORD='',
  SOURCE_SSL_CA ='$MYSQL_TEST_DIR/std_data/cacert.pem',
  SOURCE_SSL_CERT='$MYSQL_TEST_DIR/std_data/client-cert.pem',
  SOURCE_SSL_KEY='$MYSQL_TEST_DIR/std_data/client-key.pem';
--#
-- source: suite/rpl/t/rpl_ssl.test:102
select count(*) t1;
--#
-- source: suite/rpl/t/rpl_ssl1.test:14
create table t1 (t int);
--#
-- source: suite/rpl/t/rpl_ssl1.test:75
SOURCE_HOST="localhost",
 SOURCE_SSL=1 ,
 SOURCE_SSL_CA ='$MYSQL_TEST_DIR/std_data/cacert.pem',
 SOURCE_SSL_CERT='$MYSQL_TEST_DIR/std_data/client-cert.pem',
 SOURCE_SSL_KEY='$MYSQL_TEST_DIR/std_data/client-key.pem',
 SOURCE_SSL_VERIFY_SERVER_CERT=1;
--#
-- source: suite/rpl/t/rpl_start_replica_until.test:39
create table t1(n int not null auto_increment primary key);
--#
-- source: suite/rpl/t/rpl_start_replica_until.test:44
create table t2(n int not null auto_increment primary key);
--#
-- source: suite/rpl/t/rpl_start_replica_until.test:154
create table t1 (a int primary key auto_increment);
--#
-- source: suite/rpl/t/rpl_start_replica_until.test:173
insert into t1 set a=null;
--#
-- source: suite/rpl/t/rpl_start_replica_until.test:176
select count(*) as two from t1;
--#
-- source: suite/rpl/t/rpl_start_replica_until.test:186
select count(*) as one from t1;
--#
-- source: suite/rpl/t/rpl_statement_digest.test:15
CREATE TABLE test.t1 (a VARCHAR(1000));
--#
-- source: suite/rpl/t/rpl_statement_digest.test:16
INSERT INTO test.t1 SELECT statement_digest("SELECT * FROM foo");
--#
-- source: suite/rpl/t/rpl_statement_digest.test:19
CREATE TABLE test.t2 (a VARCHAR(1000));
--#
-- source: suite/rpl/t/rpl_statement_digest.test:21
INSERT INTO test.t2 SELECT statement_digest_text("SELECT * FROM foo");
--#
-- source: suite/rpl/t/rpl_stm_auto_increment_bug33029.test:31
CREATE TABLE t2 (id INT AUTO_INCREMENT PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:22
CREATE TABLE logtbl (sect INT, test INT, count INT) ENGINE = InnoDB;
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:40
SELECT FOUND_ROWS() INTO @a;
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:41
INSERT INTO logtbl VALUES(1,1,@a);
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:48
INSERT INTO logtbl VALUES(1,2,@a);
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:85
SELECT FOUND_ROWS() INTO @found_rows;
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:108
SELECT log_rows(3,1,@found_rows), log_rows(3,2,@found_rows);
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:110
SELECT * FROM logtbl WHERE sect = 3 ORDER BY sect,test;
--#
-- source: suite/rpl/t/rpl_stm_found_rows.test:119
DROP TABLE t1, logtbl;
--#
-- source: suite/rpl/t/rpl_stm_ignore.test:33
CREATE VIEW view_b AS SELECT NULL;
--#
-- source: suite/rpl/t/rpl_stm_ignore.test:73
CREATE TABLE t2 (f INT PRIMARY KEY) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_stm_ignore.test:82
UPDATE t2 SET f=f+2 WHERE f>=2;
--#
-- source: suite/rpl/t/rpl_stm_no_op.test:45
insert into t1 values(2,1);
--#
-- source: suite/rpl/t/rpl_stm_no_op.test:65
UPDATE t1, t2 SET t1.a = t2.a;
--#
-- source: suite/rpl/t/rpl_stm_relay_ign_space.test:25
CREATE TABLE t1 (c1 TEXT) engine=InnoDB;
--#
-- source: suite/rpl/t/rpl_stm_relay_ign_space.test:27
INSERT INTO t1 VALUES ('xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx');
--#
-- source: suite/rpl/t/rpl_stm_sql_mode.test:9
CREATE TABLE t1 (pk integer auto_increment , primary key (pk));
--#
-- source: suite/rpl/t/rpl_stm_sql_mode.test:17
INSERT INTO t1 (`pk`) VALUES (1), (1);
--#
-- source: suite/rpl/t/rpl_stm_user_variables.test:156
CREATE TABLE t1 ( c INT, PRIMARY KEY (c)) Engine=MyISAM;
--#
-- source: suite/rpl/t/rpl_stm_user_variables.test:165
INSERT INTO t1 VALUES (@aux) , (@aux1);
--#
-- source: suite/rpl/t/rpl_stm_user_variables_innodb.test:21
INSERT INTO t1 VALUES (@var1, 0), (@var1, 0);
--#
-- source: suite/rpl/t/rpl_sync.test:34
CREATE TABLE t1(a INT, PRIMARY KEY(a)) engine=innodb;
--#
-- source: suite/rpl/t/rpl_sync.test:36
insert into t1(a) values(1);
--#
-- source: suite/rpl/t/rpl_sync.test:37
insert into t1(a) values(2);
--#
-- source: suite/rpl/t/rpl_sync.test:38
insert into t1(a) values(3);
--#
-- source: suite/rpl/t/rpl_sync.test:51
insert into t1(a) values(4);
--#
-- source: suite/rpl/t/rpl_sync.test:52
insert into t1(a) values(5);
--#
-- source: suite/rpl/t/rpl_sync.test:53
insert into t1(a) values(6);
--#
-- source: suite/rpl/t/rpl_tablespace_without_datafile_option.test:12
CREATE TABLE t1 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY, b INT) ENGINE=InnoDB TABLESPACE=ts;
--#
-- source: suite/rpl/t/rpl_temp_table.test:12
create table t2 (n int, PRIMARY KEY(n));
--#
-- source: suite/rpl/t/rpl_temp_table.test:14
create temporary table t3 (n int not null);
--#
-- source: suite/rpl/t/rpl_temp_table.test:16
insert into t1 values(1),(2),(3),(100),(25),(26),(200),(300);
--#
-- source: suite/rpl/t/rpl_temp_table.test:23
insert into t3 values (1010);
--#
-- source: suite/rpl/t/rpl_temp_table.test:25
insert into t2 select * from t3;
--#
-- source: suite/rpl/t/rpl_temp_table.test:29
insert into t2 values (1012);
--#
-- source: suite/rpl/t/rpl_temp_table.test:47
insert into t2 values(61);
--#
-- source: suite/rpl/t/rpl_temp_table.test:58
select sum(n) from t2;
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:9
CREATE TABLE t1
(
 ts0 TIMESTAMP(0),
 ts1 TIMESTAMP(1),
 ts2 TIMESTAMP(2),
 ts3 TIMESTAMP(3),
 ts4 TIMESTAMP(4),
 ts5 TIMESTAMP(5),
 ts6 TIMESTAMP(6)
);
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:23
INSERT INTO t1 VALUES (@ts, @ts, @ts, @ts, @ts, @ts, @ts);
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:24
INSERT INTO t1 VALUES (NOW(), NOW(), NOW(), NOW(), NOW(), NOW(), NOW());
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:25
INSERT INTO t1 VALUES (NOW(6), NOW(6), NOW(6), NOW(6), NOW(6), NOW(6), NOW(6));
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:36
CREATE TABLE t1
(
 dt0 DATETIME(0),
 dt1 DATETIME(1),
 dt2 DATETIME(2),
 dt3 DATETIME(3),
 dt4 DATETIME(4),
 dt5 DATETIME(5),
 dt6 DATETIME(6)
);
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:60
CREATE TABLE t1
(
 t0 TIME(0),
 t1 TIME(1),
 t2 TIME(2),
 t3 TIME(3),
 t4 TIME(4),
 t5 TIME(5),
 t6 TIME(6)
);
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:71
INSERT INTO t1 VALUES (@t, @t, @t, @t, @t, @t, @t);
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:72
INSERT INTO t1 VALUES (CURTIME(), CURTIME(), CURTIME(), CURTIME(), CURTIME(), CURTIME(), CURTIME());
--#
-- source: suite/rpl/t/rpl_temporal_fractional.test:73
INSERT INTO t1 VALUES (CURTIME(6), CURTIME(6), CURTIME(6), CURTIME(6), CURTIME(6), CURTIME(6), CURTIME(6));
--#
-- source: suite/rpl/t/rpl_temporary_error_table_repository.test:23
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT) ENGINE= InnoDB;
--#
-- source: suite/rpl/t/rpl_temporary_error_table_repository.test:36
INSERT INTO t1 VALUES (7,0);
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:11
INSERT INTO t1 VALUES (1,1), (2,2), (3,3), (4,4);
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:14
SELECT count_transactions_retries FROM performance_schema.replication_applier_status;
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:18
UPDATE t1 SET a = 5, b = 47 WHERE a = 1;
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:22
UPDATE t1 SET a = 5, b = 5 WHERE a = 1;
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:56
INSERT INTO t1 SET a = 6, b = 7;
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:59
INSERT INTO t1 SET a = 99, b = 99;
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:61
INSERT INTO t1 SET a = 6, b = 6;
--#
-- source: suite/rpl/t/rpl_temporary_errors.test:75
SELECT count_transactions_retries FROM performance_schema.replication_applier_status INTO @last_retries;
--#
-- source: suite/rpl/t/rpl_terminology_use_previous.test:147
[
  "mutex",
  "rwlock",
  "cond",
  "memory",
  "thread",
  "stage",
  "command"
];
--#
-- source: suite/rpl/t/rpl_terminology_use_previous.test:325
"schema": "performance_schema",
  "column": "EVENT_NAME",
  "use_prefix": 1,
  "row_count": -1
};
--#
-- source: suite/rpl/t/rpl_terminology_use_previous.test:340
"mutex": [
     { "old": "Master_info::data_lock",
       "new": "Source_info::data_lock" },
     { "old": "Master_info::run_lock",
       "new": "Source_info::run_lock" },
     { "old": "Master_info::sleep_lock",
       "new": "Source_info::sleep_lock" },
     { "old": "Master_info::info_thd_lock",
       "new": "Source_info::info_thd_lock" },
     { "old": "Master_info::rotate_lock",
       "new": "Source_info::rotate_lock" },
     { "old": "Slave_reporting_capability::err_lock",
       "new": "Replica_reporting_capability::err_lock" },
     { "old": "key_mts_temp_table_LOCK",
       "new": "key_mta_temp_table_LOCK" },
     { "old": "key_mts_gaq_LOCK",
       "new": "key_mta_gaq_LOCK" },
     { "old": "LOCK_slave_list",
       "new": "LOCK_replica_list" },
     { "old": "LOCK_slave_net_timeout",
       "new": "LOCK_replica_net_timeout" },
     { "old": "LOCK_sql_slave_skip_counter",
       "new": "LOCK_sql_replica_skip_counter" }
  ],

  "rwlock": [
     { "old": "LOCK_sys_init_slave",
       "new": "LOCK_sys_init_replica" }
  ],

  "cond": [
     { "old": "Master_info::data_cond",
       "new": "Source_info::data_cond" },
     { "old": "Master_info::start_cond",
       "new": "Source_info::start_cond" },
     { "old": "Master_info::stop_cond",
       "new": "Source_info::stop_cond" },
     { "old": "Master_info::sleep_cond",
       "new": "Source_info::sleep_cond" },
     { "old": "Master_info::rotate_cond",
       "new": "Source_info::rotate_cond" },
     { "old": "Relay_log_info::mts_gaq_cond",
       "new": "Relay_log_info::mta_gaq_cond" }
  ],

  "memory": [
     { "old": "Slave_job_group::group_relay_log_name",
       "new": "Replica_job_group::group_relay_log_name" },
     { "old": "rpl_slave::check_temp_dir",
       "new": "rpl_replica::check_temp_dir" },
     { "old": "SLAVE_INFO",
       "new": "REPLICA_INFO" },
     { "old": "show_slave_status_io_gtid_set",
       "new": "show_replica_status_io_gtid_set" },
     { "old": "Relay_log_info::mts_coor",
       "new": "Relay_log_info::mta_coor" }
  ],

  "thread": [
     { "old": "slave_io",
       "new": "replica_io" },
     { "old": "slave_sql",
       "new": "replica_sql" },
     { "old": "slave_worker",
       "new": "replica_worker" }
  ],

  "stage": [
     { "old": "Changing master",
       "new": "Changing replication source" },
     { "old": "Checking master version",
       "new": "Checking source version" },
     { "old": "Connecting to master",
       "new": "Connecting to source" },
     { "old": "Flushing relay log and master info repository.",
       "new": "Flushing relay log and source info repository." },
     { "old": "Killing slave",
       "new": "Killing replica" },
     { "old": "Master has sent all binlog to slave; waiting for more updates",
       "new": "Source has sent all binlog to replica; waiting for more updates" },
     { "old": "Queueing master event to the relay log",
       "new": "Queueing source event to the relay log" },
     { "old": "Reconnecting after a failed master event read",
       "new": "Reconnecting after a failed source event read" },
     { "old": "Reconnecting after a failed registration on master",
       "new": "Reconnecting after a failed registration on source" },
     { "old": "Registering slave on master",
       "new": "Registering replica on source" },
     { "old": "Sending binlog event to slave",
       "new": "Sending binlog event to replica" },
     { "old": "Slave has read all relay log; waiting for more updates",
       "new": "Replica has read all relay log; waiting for more updates" },
     { "old": "Waiting for slave workers to process their queues",
       "new": "Waiting for replica workers to process their queues" },
     { "old": "Waiting for Slave Worker queue",
       "new": "Waiting for Replica Worker queue" },
     { "old": "Waiting for Slave Workers to free pending events",
       "new": "Waiting for Replica Workers to free pending events" },
     { "old": "Waiting for Slave Worker to release partition",
       "new": "Waiting for Replica Worker to release partition" },
     { "old": "Waiting until MASTER_DELAY seconds after master executed event",
       "new": "Waiting until SOURCE_DELAY seconds after source executed event" },
     { "old": "Waiting for master to send event",
       "new": "Waiting for source to send event" },
     { "old": "Waiting for master update",
       "new": "Waiting for source update" },
     { "old": "Waiting for the slave SQL thread to free enough relay log space",
       "new": "Waiting for the replica SQL thread to free relay log space" },
     { "old": "Waiting for slave mutex on exit",
       "new": "Waiting for replica mutex on exit" },
     { "old": "Waiting for slave thread to start",
       "new": "Waiting for replica thread to start" },
     { "old": "Waiting for the slave SQL thread to advance position",
       "new": "Waiting for the replica SQL thread to advance position" },
     { "old": "Waiting to reconnect after a failed registration on master",
       "new": "Waiting to reconnect after a failed registration on source" },
     { "old": "Waiting to reconnect after a failed master event read",
       "new": "Waiting to reconnect after a failed source event read" }
  ],

  "command": [
     { "old": "Register Slave",
       "new": "Register Replica",
       "con": 1 }
  ]
};
--#
-- source: suite/rpl/t/rpl_terminology_use_previous_replica_connect.test:49
Failed on request_dump.. for channel
;
--#
-- source: suite/rpl/t/rpl_terminology_use_previous_replica_connect.test:54
"failed_registration",
  "failed_binlog_dump",
  "failed_event_read"
];
--#
-- source: suite/rpl/t/rpl_terminology_use_previous_replica_connect.test:59
"replica_waiting_to_reconnect",
  "replica_reconnecting"
];
--#
-- source: suite/rpl/t/rpl_terminology_use_previous_replica_connect.test:94
SELECT STATE FROM INFORMATION_SCHEMA.PROCESSLIST WHERE STATE LIKE '%connect%after a failed%';
--#
-- source: suite/rpl/t/rpl_terminology_use_previous_replica_connect.test:96
SELECT STATE FROM performance_schema.processlist WHERE STATE LIKE '%connect%after a failed%';
--#
-- source: suite/rpl/t/rpl_terminology_use_previous_replica_connect.test:98
SELECT PROCESSLIST_STATE FROM performance_schema.threads WHERE PROCESSLIST_STATE LIKE '%connect%after a failed%';
--#
-- source: suite/rpl/t/rpl_time_zone.test:31
create table t1 (t timestamp, n int not null auto_increment, PRIMARY KEY(n));
--#
-- source: suite/rpl/t/rpl_time_zone.test:32
create table t2 (t char(32), n int not null auto_increment, PRIMARY KEY(n));
--#
-- source: suite/rpl/t/rpl_time_zone.test:35
select @@time_zone;
--#
-- source: suite/rpl/t/rpl_time_zone.test:46
insert into t1 values ('20050101000000', NULL), ('20050611093902',NULL);
--#
-- source: suite/rpl/t/rpl_time_zone.test:47
insert into t1 values ('20040101000000',NULL), ('20040611093902',NULL);
--#
-- source: suite/rpl/t/rpl_time_zone.test:98
SELECT * FROM t2 ORDER BY n;
--#
-- source: suite/rpl/t/rpl_time_zone.test:106
insert into t2 values (current_timestamp,NULL), (current_date,NULL), (current_time,NULL);
--#
-- source: suite/rpl/t/rpl_time_zone.test:115
insert into t2 values (from_unixtime(1000000000),NULL),
                      (unix_timestamp('2001-09-09 03:46:40'),NULL);
--#
-- source: suite/rpl/t/rpl_time_zone.test:134
insert into t2 values(convert_tz('2004-01-01 00:00:00','MET',@@time_zone),NULL);
--#
-- source: suite/rpl/t/rpl_time_zone.test:135
insert into t2 values(convert_tz('2005-01-01 00:00:00','MET','Japan'),NULL);
--#
-- source: suite/rpl/t/rpl_time_zone.test:157
CREATE TABLE t1 (a INT, b TIMESTAMP);
--#
-- source: suite/rpl/t/rpl_time_zone.test:158
INSERT INTO t1 VALUES (1, NOW());
--#
-- source: suite/rpl/t/rpl_time_zone.test:162
UPDATE t1 SET b= '1970-01-01 08:59:59' WHERE a= 1;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:24
CREATE TABLE t1 (a CHAR(30));
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:25
CREATE TEMPORARY TABLE t2 (b CHAR(60));
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:30
INSERT INTO t2 VALUES ("CREATE FUNCTION f1 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:38
INSERT INTO t2 VALUES ("ALTER FUNCTION f2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:43
INSERT INTO t2 VALUES ("DROP FUNCTION f2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:48
INSERT INTO t2 VALUES ("CREATE PROCEDURE p1 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:56
INSERT INTO t2 VALUES ("ALTER PROCEDURE P2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:60
INSERT INTO t2 VALUES ("DROP PROCEDURE p2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:65
INSERT INTO t2 VALUES ("CREATE EVENT e1 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:73
INSERT INTO t2 VALUES ("ALTER EVENT e2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:77
INSERT INTO t2 VALUES ("DROP EVENT e2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:82
INSERT INTO t2 VALUES ("CREATE DATABASE mysqltest1 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:90
INSERT INTO t2 VALUES ("DROP DATABASE mysqltest2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:98
INSERT INTO t2 VALUES ("CREATE USER test_1@localhost with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:106
INSERT INTO t2 VALUES ("GRANT select on table to user with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:110
INSERT INTO t2 VALUES ("GRANT ALL ON f2 TO test_2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:114
INSERT INTO t2 VALUES ("GRANT ALL ON p2 TO test_2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:118
INSERT INTO t2 VALUES ("GRANT USAGE ON *.* TO test_2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:123
INSERT INTO t2 VALUES ("REVOKE ALL PRIVILEGES on function to user with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:127
INSERT INTO t2 VALUES ("REVOKE ALL PRIVILEGES on procedure to user with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:131
INSERT INTO t2 VALUES ("REVOKE ALL PRIVILEGES on table to user with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:135
INSERT INTO t2 VALUES ("REVOKE USAGE ON *.* TO test_2 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:140
INSERT INTO t2 VALUES ("RENAME USER test_2 TO test_3 with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:148
INSERT INTO t2 VALUES ("DROP USER test_3@localhost with table locked");
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:155
CREATE TABLE db.t1 LIKE t2;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL.test:182
CREATE TABLE t1 LIKE temp_t1;
--#
-- source: suite/rpl/t/rpl_tmp_table_and_DDL_myisam.test:35
CREATE TABLE t2 LIKE temp_t2;
--#
-- source: suite/rpl/t/rpl_transaction_size.test:43
CREATE TABLE t1 (c1 INT AUTO_INCREMENT PRIMARY KEY, c2 LONGTEXT);
--#
-- source: suite/rpl/t/rpl_transaction_size.test:74
CREATE TABLE t2 (c1 INT AUTO_INCREMENT PRIMARY KEY, c2 TEXT);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:15
CREATE TABLE t1 (a BINARY(1) PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:31
CREATE TABLE t1 (a BINARY(1), b BINARY(1) PRIMARY KEY INVISIBLE);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:35
INSERT INTO t1 (a, b) VALUES(0, 1);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:38
UPDATE t1 SET b=3 WHERE b=1;
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:47
CREATE TABLE t1(a BINARY(1), b BINARY(1), PRIMARY KEY(a, b));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:63
CREATE TABLE t1 (c1 BINARY(1) PRIMARY KEY, c2 BINARY(1) NOT NULL UNIQUE, c3 BINARY(1) NOT NULL UNIQUE);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:69
UPDATE t1 SET c1=5 WHERE c1=1;
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:77
CREATE TABLE t1 (a BINARY(1), d BINARY(1), b BINARY(1) NOT NULL UNIQUE, c BINARY(1) NOT NULL UNIQUE, PRIMARY KEY(a, d));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:92
CREATE TABLE t1 (a BINARY(1), d BINARY(1), b BINARY(1) NOT NULL UNIQUE INVISIBLE, c BINARY(1) NOT NULL UNIQUE INVISIBLE, PRIMARY KEY(a, d));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:96
INSERT INTO t1 (a, d, b, c) VALUES (1, 2, 3, 4);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:110
CREATE TABLE t2 (b BINARY(1) PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:111
CREATE TABLE t3 (c1 BINARY(1), c2 BINARY(1) NOT NULL UNIQUE, PRIMARY KEY(c1, c2), FOREIGN KEY(c1) REFERENCES t1(a), FOREIGN KEY(c2) REFERENCES t2(b));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:122
UPDATE t3 SET c1=3 WHERE c1=1;
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:134
CREATE TABLE t1 (c1 BINARY(1) PRIMARY KEY, c2 BINARY(1), UNIQUE KEY(c2));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:135
CREATE TABLE t2 (x1 BINARY(1) PRIMARY KEY, x2 BINARY(1), FOREIGN KEY (x2) REFERENCES t1(c2));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:146
UPDATE t2 SET x2=2 WHERE x1=1;
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:157
CREATE TABLE t1 (c1 BINARY(1) PRIMARY KEY, c2 BINARY(1) INVISIBLE, UNIQUE KEY(c2));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:159
CREATE TABLE t2 (x1 BINARY(1) PRIMARY KEY, x2 BINARY(1) INVISIBLE, FOREIGN KEY (x2) REFERENCES t1(c2));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:162
INSERT INTO t1 (c1, c2) VALUES (1,1);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:165
INSERT INTO t1 (c1, c2) VALUES (2,2);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:168
INSERT INTO t2 (x1, x2) VALUES (1,1);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:182
CREATE TABLE t1 (c1 BINARY(1) PRIMARY KEY, c2 BINARY(1), KEY(c2));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:205
CREATE TABLE t1(a BINARY(1), b BINARY(1), c BINARY(1), PRIMARY KEY (a,b,c));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:206
CREATE TABLE t2(d BINARY(1), e BINARY(1), f BINARY(1), PRIMARY KEY (d,e,f), CONSTRAINT foreign_key_t2_t1 FOREIGN KEY (d,e,f) REFERENCES t1(a,b,c));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:209
INSERT INTO t1 VALUES (4,2,3);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:213
INSERT INTO t2 VALUES (1,2,3);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:217
UPDATE t2 SET d=4 WHERE d=1;
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:228
CREATE TABLE t1 (a BINARY(1) PRIMARY KEY, b BINARY(1) NOT NULL, c BINARY(1) NOT NULL, UNIQUE KEY key_b_c(b,c));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:229
CREATE TABLE t2 (d BINARY(1) PRIMARY KEY, e BINARY(1) NOT NULL, f BINARY(1) NOT NULL, UNIQUE KEY key_e_f(e,f), FOREIGN KEY(e,f) REFERENCES t1(b,c));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:235
INSERT INTO t1 VALUES (4,5,6);
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:243
UPDATE t2 SET d=4,e=5,f=6 WHERE d=1;
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:254
CREATE TABLE t1(a VARCHAR(64), PRIMARY KEY(a(4)));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:255
INSERT INTO t1 VALUES ('aaaaxxxx');
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:259
INSERT INTO t1 VALUES ('ddddxxxx');
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:263
UPDATE t1 SET a = 'bbbbxxxx' WHERE a = 'ddddxxxx';
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:273
CREATE TABLE t1(a VARCHAR(64), b VARCHAR(64), PRIMARY KEY(a(4), b(4)));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:278
INSERT INTO t1 VALUES ('aaaaxxxx', 'ccccxxxx');
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:282
UPDATE t1 SET b = 'ddddxxxx' WHERE b = 'ccccxxxx';
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:292
CREATE TABLE t1(p BINARY, a VARCHAR(64), PRIMARY KEY(p), UNIQUE KEY(a(4)));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:293
INSERT INTO t1 VALUES (1, 'aaaaxxxx');
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:297
INSERT INTO t1 VALUES (2, 'bbbbxxxx');
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:301
UPDATE t1 SET a = 'ddddxxxx' WHERE a = 'bbbbxxxx';
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:311
CREATE TABLE t1(p BINARY, a VARCHAR(64), b VARCHAR(64), PRIMARY KEY(p), UNIQUE KEY(a(4), b(4)));
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:312
INSERT INTO t1 VALUES (1, 'aaaaxxxx', 'bbbbxxxx');
--#
-- source: suite/rpl/t/rpl_transaction_write_set_extraction.test:316
INSERT INTO t1 VALUES (2, 'aaaaxxxx', 'ccccxxxx');
--#
-- source: suite/rpl/t/rpl_trigger_with_extra_key_on_replica.test:42
CREATE TABLE t1 (f1 INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_trigger_with_extra_key_on_replica.test:44
CREATE TABLE t2 (f1 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_trigger_with_extra_key_on_replica.test:46
CREATE TABLE t3 (f1 TEXT);
--#
-- source: suite/rpl/t/rpl_trigger_with_extra_key_on_replica.test:91
INSERT INTO t1 VALUES (99);
--#
-- source: suite/rpl/t/rpl_trigger_with_extra_key_on_replica.test:93
SELECT multi_event_function();
--#
-- source: suite/rpl/t/rpl_trigger_with_extra_key_on_replica.test:114
DROP TRIGGER insert_trigger;
--#
-- source: suite/rpl/t/rpl_truncate_relaylog.test:81
CREATE TABLE t1 (c1 INT NOT NULL PRIMARY KEY AUTO_INCREMENT, c2 LONGTEXT) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_truncate_relaylog_load.test:88
CREATE TABLE src_wait_for_flush_to_finish (c INT) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_truncate_relaylog_load.test:146
DROP TABLE src_wait_for_flush_to_finish;
--#
-- source: suite/rpl/t/rpl_trx_boundary_parser_warning.test:46
CREATE TABLE t1 (c1 INT) ENGINE= InnoDB;
--#
-- source: suite/rpl/t/rpl_trx_boundary_parser_warning.test:48
CREATE TABLE t2 (c1 INT) ENGINE= MyISAM;
--#
-- source: suite/rpl/t/rpl_trx_boundary_parser_warning.test:91
CREATE TABLE saved_positions (id INTEGER, pos INTEGER);
--#
-- source: suite/rpl/t/rpl_trx_boundary_parser_warning.test:330
DROP TABLE saved_positions;
--#
-- source: suite/rpl/t/rpl_type_conv_utf8_utf8mb4.test:111
CREATE TABLE t1 (c1 LONGBLOB);
--#
-- source: suite/rpl/t/rpl_type_conv_utf8_utf8mb4.test:115
CREATE TABLE t1 (c1 TINYBLOB);
--#
-- source: suite/rpl/t/rpl_typeconv_innodb.test:14
CREATE TABLE t1(b1 BIT(1), b2 BIT(2), b3 BIT(3)) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_typeconv_innodb.test:15
INSERT INTO t1 VALUES (b'0', b'01', b'101');
--#
-- source: suite/rpl/t/rpl_unsafe_skip_locked_nowait.test:11
CREATE TABLE t1( a INT PRIMARY KEY, b INT );
--#
-- source: suite/rpl/t/rpl_unsafe_skip_locked_nowait.test:12
INSERT INTO t1 VALUES (1, 1), (2, 1), (3, 1);
--#
-- source: suite/rpl/t/rpl_unsafe_skip_locked_nowait.test:14
CREATE TABLE t2( a INT, b INT );
--#
-- source: suite/rpl/t/rpl_unsafe_skip_locked_nowait.test:15
CREATE TABLE t3( a INT, b INT );
--#
-- source: suite/rpl/t/rpl_unsafe_skip_locked_nowait.test:19
SELECT * FROM t1 WHERE a = 2 FOR UPDATE;
--#
-- source: suite/rpl/t/rpl_unsafe_skip_locked_nowait.test:24
INSERT INTO t2 SELECT * FROM t1 FOR UPDATE NOWAIT;
--#
-- source: suite/rpl/t/rpl_unsafe_skip_locked_nowait.test:25
INSERT INTO t2 SELECT * FROM t1 FOR UPDATE SKIP LOCKED;
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:34
CREATE TABLE t1(id INT AUTO_INCREMENT, i INT, PRIMARY KEY (id)) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:35
CREATE TABLE t2(id INT AUTO_INCREMENT, i INT, PRIMARY KEY (id)) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:46
INSERT INTO t2(i) VALUES (1);
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:51
INSERT INTO t1(i) VALUES(2);
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:56
INSERT INTO t1(i) VALUES(3);
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:81
CREATE TABLE t1(i INT) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:85
INSERT INTO t1 values (1), (2), (3);
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:96
INSERT INTO t2(i) SELECT i FROM t1;
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:124
CREATE TABLE t1(i INT, j INT, UNIQUE KEY(i), UNIQUE KEY(j)) ENGINE=INNODB;
--#
-- source: suite/rpl/t/rpl_unsafe_statements.test:127
INSERT INTO t1 (i,j) VALUES (1,2) ON DUPLICATE KEY UPDATE j=j+1;
--#
-- source: suite/rpl/t/rpl_unsafe_statements_myisam.test:26
CREATE TABLE t1(i int, id INT AUTO_INCREMENT, PRIMARY KEY (i, id)) ENGINE=MYISAM;
--#
-- source: suite/rpl/t/rpl_unsafe_statements_myisam.test:29
INSERT INTO t1 (i) values (1);
--#
-- source: suite/rpl/t/rpl_unsafe_statements_myisam.test:34
INSERT INTO t1 (i) values (2);
--#
-- source: suite/rpl/t/rpl_user.test:12
delete from mysql.user where Host='fakehost';
--#
-- source: suite/rpl/t/rpl_user.test:114
SELECT Host, User, Plugin FROM mysql.user WHERE user='9591_user';
--#
-- source: suite/rpl/t/rpl_user.test:147
SELECT user, Password_require_current FROM mysql.user WHERE user like '11544_u%';
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:9
SELECT user_attributes FROM mysql.user WHERE user='password_lock_both';
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:15
SELECT user_attributes FROM mysql.user WHERE user='failed_login_attempts';
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:21
SELECT user_attributes FROM mysql.user WHERE user='password_lock_time';
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:27
SELECT user_attributes FROM mysql.user WHERE user='password_lock_time_unbounded';
--#
-- source: suite/rpl/t/rpl_user_account_password_lock.test:33
SELECT user_attributes FROM mysql.user WHERE user='password_lock_none';
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:232
CREATE USER IF NOT EXISTS u1 PASSWORD EXPIRE INTERVAL 66666888888888888888 DAY;
--#
-- source: suite/rpl/t/rpl_user_if_exists.test:234
ALTER USER IF EXISTS u1 PASSWORD EXPIRE INTERVAL 66666888888888888888 DAY;
--#
-- source: suite/rpl/t/rpl_user_lock.test:22
DROP TRIGGER IF EXISTS trig_t1_ins;
--#
-- source: suite/rpl/t/rpl_user_lock.test:39
INSERT INTO t1 SELECT IS_USED_LOCK('a'),   2;
--#
-- source: suite/rpl/t/rpl_user_lock.test:41
INSERT INTO t1 SELECT IS_FREE_LOCK('a'),   3;
--#
-- source: suite/rpl/t/rpl_user_lock.test:43
INSERT INTO t1 SELECT RELEASE_LOCK('a'),   4;
--#
-- source: suite/rpl/t/rpl_user_lock.test:45
INSERT INTO t1 SELECT RELEASE_ALL_LOCKS(), 5;
--#
-- source: suite/rpl/t/rpl_user_lock.test:62
INSERT INTO t1 VALUES (6,6), (7,7), (8,8);
--#
-- source: suite/rpl/t/rpl_user_variables.test:53
create table t1(n char(30)) CHARACTER SET latin1;
--#
-- source: suite/rpl/t/rpl_user_variables.test:58
insert into t1 values (@i1), (@i2), (@i3), (@i4);
--#
-- source: suite/rpl/t/rpl_user_variables.test:59
insert into t1 values (@r1), (@r2);
--#
-- source: suite/rpl/t/rpl_user_variables.test:60
insert into t1 values (@s1), (@s2), (@s3), (@s4), (@s5);
--#
-- source: suite/rpl/t/rpl_user_variables.test:61
insert into t1 values (@n1);
--#
-- source: suite/rpl/t/rpl_user_variables.test:62
insert into t1 values (@n2);
--#
-- source: suite/rpl/t/rpl_user_variables.test:63
insert into t1 values (@a:=0), (@a:=@a+1), (@a:=@a+1);
--#
-- source: suite/rpl/t/rpl_user_variables.test:64
insert into t1 values (@a+(@b:=@a+1));
--#
-- source: suite/rpl/t/rpl_user_variables.test:66
insert t1 values (@q), (@q:=concat(@q, 'n1')), (@q:=concat(@q, 'n2'));
--#
-- source: suite/rpl/t/rpl_user_variables.test:68
insert into t1 values (@a),(@a);
--#
-- source: suite/rpl/t/rpl_user_variables.test:71
select * from t1 where n = '<nonexistant>';
--#
-- source: suite/rpl/t/rpl_user_variables.test:73
insert into t1 values (@a),(@a),(@a*5);
--#
-- source: suite/rpl/t/rpl_user_variables.test:78
insert into t1 select * FROM (select @var1 union  select @var2) AS t2;
--#
-- source: suite/rpl/t/rpl_user_variables.test:99
DROP TABLE IF EXISTS t20;
--#
-- source: suite/rpl/t/rpl_user_variables.test:100
DROP TABLE IF EXISTS t21;
--#
-- source: suite/rpl/t/rpl_user_variables.test:104
CREATE TABLE t20 (a VARCHAR(20));
--#
-- source: suite/rpl/t/rpl_user_variables.test:105
CREATE TABLE t21 (a VARCHAR(20));
--#
-- source: suite/rpl/t/rpl_user_variables.test:110
CREATE PROCEDURE test.insert()
BEGIN
  IF (@VAR)
  THEN
      INSERT INTO test.t20 VALUES ('SP_TRUE');
  ELSE
      INSERT INTO test.t20 VALUES ('SP_FALSE');
  END IF;
END|



CREATE TRIGGER test.insert_bi BEFORE INSERT
    ON test.t20 FOR EACH ROW
    BEGIN
      IF (@VAR)
      THEN
        INSERT INTO test.t21 VALUES ('TRIG_TRUE');
      ELSE
        INSERT INTO test.t21 VALUES ('TRIG_FALSE');
      END IF;
    END|
DELIMITER ;|

--source include/rpl/sync_to_replica.inc
connection master;



SET @VAR=0;
CALL test.insert();
SET @VAR=1;
CALL test.insert();

--echo On master: Check the tables for correct data

SELECT * FROM t20;
SELECT * FROM t21;

--source include/rpl/sync_to_replica.inc

--echo On slave: Check the tables for correct data and it matches master

SELECT * FROM t20;
SELECT * FROM t21;
connection master;



DROP TABLE t20;
DROP TABLE t21;
DROP PROCEDURE test.insert;




--disable_warnings
DROP TABLE IF EXISTS t1;
DROP FUNCTION IF EXISTS test.square;
--enable_warnings

CREATE TABLE t1 (i INT);



CREATE FUNCTION test.square() RETURNS INTEGER DETERMINISTIC RETURN 
(@var * @var);



SET @var = 1;
INSERT INTO t1 VALUES (square());
SET @var = 2;
INSERT INTO t1 VALUES (square());
SET @var = 3;
INSERT INTO t1 VALUES (square());
SET @var = 4;
INSERT INTO t1 VALUES (square());
SET @var = 5;
INSERT INTO t1 VALUES (square());

--echo On master: Retrieve the values from the table

SELECT * FROM t1;

--source include/rpl/sync_to_replica.inc

--echo On slave: Retrieve the values from the table and verify they are the same as on master

SELECT * FROM t1;

connection master;



DROP TABLE t1;
DROP FUNCTION test.square;





--disable_warnings
DROP TABLE IF EXISTS t1;
DROP FUNCTION IF EXISTS f1;
DROP FUNCTION IF EXISTS f2;
--enable_warnings

CREATE TABLE t1(a int);
DELIMITER;
--#
-- source: suite/rpl/t/rpl_user_variables.test:225
CREATE FUNCTION f1() returns int deterministic BEGIN
  return @a;
END |

CREATE FUNCTION f2() returns int deterministic BEGIN
  IF (@b > 0) then
    SET @c = (@a + @b);
  else
    SET @c = (@a - 1);
  END if;
  return @c;
END |
DELIMITER ;|

--source include/rpl/sync_to_replica.inc
connection master;




SET @a=500;
INSERT INTO t1 values(f1());
SET @b = 125;
SET @c = 1;
INSERT INTO t1 values(f2());

--echo On master: Retrieve the values from the table

--source include/rpl/sync_to_replica.inc
connection master;

SELECT * from t1;

connection slave;

--echo On slave: Check the tables for correct data and it matches master

SELECT * from t1;

connection master;



DROP TABLE t1;
DROP FUNCTION f1;
DROP FUNCTION f2;







--disable_warnings
DROP TABLE IF EXISTS t1;
DROP TABLE IF EXISTS t2;
--enable_warnings
CREATE TABLE t1 (i int);
CREATE TABLE t2 (k int);
DELIMITER;
--#
-- source: suite/rpl/t/rpl_user_variables.test:289
CREATE trigger t1_bi before INSERT on t1 for each row BEGIN
  INSERT INTO t2 values (@a);
  SET @a:=42;
  INSERT INTO t2 values (@a);
END |
DELIMITER ;|

--source include/rpl/sync_to_replica.inc
connection master;



SET @a:=100;
INSERT INTO t1 values (5);

--echo On master: Check to see that data was inserted correctly in both tables

SELECT * from t1;
SELECT * from t2;

--source include/rpl/sync_to_replica.inc

--echo On slave: Check the tables for correct data and it matches master

SELECT * from t1;
SELECT * from t2;

connection master;
drop table t1, t2;




connection master;
create table t1(a int, b int);
prepare s1 from 'insert into t1 values (@x:=@x+1, ?)';
set @x=1; execute s1 using @x;
select * from t1;
--source include/rpl/sync_to_replica.inc
connection slave;
select * from t1;
connection master;
drop table t1;





connection master;
create table t1(a int);
insert into t1 values (1),(2);
prepare s1 from 'insert into t1 select a from t1 limit ?';
--echo First, execute query using a signed integer
set @x=CAST(1 AS SIGNED);
--disable_warnings
execute s1 using @x;
--enable_warnings
--echo Next, execute query using an unsigned integer
set @x=CAST(1 AS UNSIGNED);
--disable_warnings
execute s1 using @x;
--enable_warnings
select * from t1;
--source include/rpl/sync_to_replica.inc
connection slave;
select * from t1;
connection master;
drop table t1;

--echo End of 5.0 tests.







--disable_warnings
DROP FUNCTION IF EXISTS f1;
DROP FUNCTION IF EXISTS f2;
--enable_warnings

CREATE TABLE t1 (i INT);




CREATE FUNCTION f1() RETURNS INT RETURN @a; DELIMITER;
--#
-- source: suite/rpl/t/rpl_user_variables.test:376
CREATE 
FUNCTION f2() RETURNS INT BEGIN
  INSERT INTO t1 VALUES (10 + @a);
  RETURN 0;
END|
DELIMITER ;|

--source include/rpl/sync_to_replica.inc
connection master;



SET @a:=123;
SELECT f1(), f2();

--echo On master: Check to see that data was inserted correctly

INSERT INTO t1 VALUES(f1());
SELECT * FROM t1;

--source include/rpl/sync_to_replica.inc

--echo On slave: Check the table for correct data and it matches master

SELECT * FROM t1;

connection master;



DROP FUNCTION f1;
DROP FUNCTION f2;
DROP TABLE t1;

--source include/rpl/sync_to_replica.inc

--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_variables.test:152
CREATE TABLE tstmt (id INT AUTO_INCREMENT PRIMARY KEY,
                    truth BOOLEAN,
                    num INT,
                    text VARCHAR(100));
--#
-- source: suite/rpl/t/rpl_variables.test:156
CREATE TABLE tproc LIKE tstmt;
--#
-- source: suite/rpl/t/rpl_variables.test:157
CREATE TABLE tfunc LIKE tstmt;
--#
-- source: suite/rpl/t/rpl_variables.test:158
CREATE TABLE ttrig LIKE tstmt;
--#
-- source: suite/rpl/t/rpl_variables.test:159
CREATE TABLE tprep LIKE tstmt;
--#
-- source: suite/rpl/t/rpl_variables.test:162
CREATE TABLE trigger_table (text CHAR(4));
--#
-- source: suite/rpl/t/rpl_variables.test:171
INSERT INTO tstmt(truth) VALUES (@@global.relay_log_purge);
--#
-- source: suite/rpl/t/rpl_variables.test:177
INSERT INTO tstmt(num) VALUES (@@global.sync_binlog);
--#
-- source: suite/rpl/t/rpl_variables.test:183
INSERT INTO tstmt(text) VALUES (@@global.init_replica);
--#
-- source: suite/rpl/t/rpl_variables.test:189
INSERT INTO tstmt(text) VALUES (@@global.replica_exec_mode);
--#
-- source: suite/rpl/t/rpl_variables.test:198
INSERT INTO tstmt(truth) VALUES (@@sql_big_selects);
--#
-- source: suite/rpl/t/rpl_variables.test:204
INSERT INTO tstmt(num) VALUES (@@last_insert_id);
--#
-- source: suite/rpl/t/rpl_variables.test:213
INSERT INTO tstmt(truth) VALUES (@@global.low_priority_updates);
--#
-- source: suite/rpl/t/rpl_variables.test:214
INSERT INTO tstmt(truth) VALUES (@@local.low_priority_updates);
--#
-- source: suite/rpl/t/rpl_variables.test:223
INSERT INTO tstmt(num) VALUES (@@global.default_week_format);
--#
-- source: suite/rpl/t/rpl_variables.test:224
INSERT INTO tstmt(num) VALUES (@@local.default_week_format);
--#
-- source: suite/rpl/t/rpl_variables.test:233
INSERT INTO tstmt(text) VALUES (@@global.lc_time_names);
--#
-- source: suite/rpl/t/rpl_variables.test:234
INSERT INTO tstmt(text) VALUES (@@local.lc_time_names);
--#
-- source: suite/rpl/t/rpl_variables.test:243
INSERT INTO tstmt(text) VALUES (@@global.sql_mode);
--#
-- source: suite/rpl/t/rpl_variables.test:244
INSERT INTO tstmt(text) VALUES (@@local.sql_mode);
--#
-- source: suite/rpl/t/rpl_variables.test:254
INSERT INTO tstmt(num) VALUES (@user_num);
--#
-- source: suite/rpl/t/rpl_variables.test:260
INSERT INTO tstmt(text) VALUES (@user_text);
--#
-- source: suite/rpl/t/rpl_variables.test:268
CREATE PROCEDURE proc()
BEGIN

  

  
  SET @@global.relay_log_purge = ON;
  INSERT INTO tproc(truth) VALUES (@@global.relay_log_purge);
  SET @@global.relay_log_purge = OFF;
  INSERT INTO tproc(truth) VALUES (@@global.relay_log_purge);

  
  SET @@global.sync_binlog = 2000000;
  INSERT INTO tproc(num) VALUES (@@global.sync_binlog);
  SET @@global.sync_binlog = 3000000;
  INSERT INTO tproc(num) VALUES (@@global.sync_binlog);

  
  SET @@global.init_replica = 'SELECT 2';
  INSERT INTO tproc(text) VALUES (@@global.init_replica);
  SET @@global.init_replica = 'SELECT 3';
  INSERT INTO tproc(text) VALUES (@@global.init_replica);

  
  SET @@global.replica_exec_mode = 'IDEMPOTENT';
  INSERT INTO tproc(text) VALUES (@@global.replica_exec_mode);
  SET @@global.replica_exec_mode = 'STRICT';
  INSERT INTO tproc(text) VALUES (@@global.replica_exec_mode);

  

  
  SET @@sql_big_selects = ON;
  INSERT INTO tproc(truth) VALUES (@@sql_big_selects);
  SET @@sql_big_selects = OFF;
  INSERT INTO tproc(truth) VALUES (@@sql_big_selects);

  
  SET @@last_insert_id = 20;
  INSERT INTO tproc(num) VALUES (@@last_insert_id);
  SET @@last_insert_id = 30;
  INSERT INTO tproc(num) VALUES (@@last_insert_id);

  

  
  SET @@global.low_priority_updates = ON;
  SET @@local.low_priority_updates = OFF;
  INSERT INTO tproc(truth) VALUES (@@global.low_priority_updates);
  INSERT INTO tproc(truth) VALUES (@@local.low_priority_updates);
  SET @@global.low_priority_updates = OFF;
  SET @@local.low_priority_updates = ON;
  INSERT INTO tproc(truth) VALUES (@@global.low_priority_updates);
  INSERT INTO tproc(truth) VALUES (@@local.low_priority_updates);

  
  SET @@global.default_week_format = 3;
  SET @@local.default_week_format = 4;
  INSERT INTO tproc(num) VALUES (@@global.default_week_format);
  INSERT INTO tproc(num) VALUES (@@local.default_week_format);
  SET @@global.default_week_format = 5;
  SET @@local.default_week_format = 6;
  INSERT INTO tproc(num) VALUES (@@global.default_week_format);
  INSERT INTO tproc(num) VALUES (@@local.default_week_format);

  
  SET @@global.lc_time_names = 'sv_SE';
  SET @@local.lc_time_names = 'sv_FI';
  INSERT INTO tproc(text) VALUES (@@global.lc_time_names);
  INSERT INTO tproc(text) VALUES (@@local.lc_time_names);
  SET @@global.lc_time_names = 'ar_TN';
  SET @@local.lc_time_names = 'ar_IQ';
  INSERT INTO tproc(text) VALUES (@@global.lc_time_names);
  INSERT INTO tproc(text) VALUES (@@local.lc_time_names);

  
  SET @@global.sql_mode = '';
  SET @@local.sql_mode = 'IGNORE_SPACE';
  INSERT INTO tproc(text) VALUES (@@global.sql_mode);
  INSERT INTO tproc(text) VALUES (@@local.sql_mode);
  SET @@global.sql_mode = 'NO_AUTO_VALUE_ON_ZERO,NO_BACKSLASH_ESCAPES,NO_DIR_IN_CREATE,NO_ENGINE_SUBSTITUTION';
  SET @@local.sql_mode = '';
  INSERT INTO tproc(text) VALUES (@@global.sql_mode);
  INSERT INTO tproc(text) VALUES (@@local.sql_mode);

  

  
  SET @user_num = 20;
  INSERT INTO tproc(num) VALUES (@user_num);
  SET @user_num = 30;
  INSERT INTO tproc(num) VALUES (@user_num);

  
  SET @user_text = 'Bergsbrunna';
  INSERT INTO tproc(text) VALUES (@user_text);
  SET @user_text = 'Centrum';
  INSERT INTO tproc(text) VALUES (@user_text);

END|
DELIMITER ;|

CALL proc();


--echo ==== Insert variables from a stored function ====

DELIMITER;
--#
-- source: suite/rpl/t/rpl_variables.test:376
CREATE FUNCTION func()
RETURNS INT
BEGIN

  

  
  SET @@global.relay_log_purge = ON;
  INSERT INTO tfunc(truth) VALUES (@@global.relay_log_purge);
  SET @@global.relay_log_purge = OFF;
  INSERT INTO tfunc(truth) VALUES (@@global.relay_log_purge);

  
  SET @@global.sync_binlog = 2000000;
  INSERT INTO tfunc(num) VALUES (@@global.sync_binlog);
  SET @@global.sync_binlog = 3000000;
  INSERT INTO tfunc(num) VALUES (@@global.sync_binlog);

  
  SET @@global.init_replica = 'SELECT 2';
  INSERT INTO tfunc(text) VALUES (@@global.init_replica);
  SET @@global.init_replica = 'SELECT 3';
  INSERT INTO tfunc(text) VALUES (@@global.init_replica);

  
  SET @@global.replica_exec_mode = 'IDEMPOTENT';
  INSERT INTO tfunc(text) VALUES (@@global.replica_exec_mode);
  SET @@global.replica_exec_mode = 'STRICT';
  INSERT INTO tfunc(text) VALUES (@@global.replica_exec_mode);

  

  
  SET @@sql_big_selects = ON;
  INSERT INTO tfunc(truth) VALUES (@@sql_big_selects);
  SET @@sql_big_selects = OFF;
  INSERT INTO tfunc(truth) VALUES (@@sql_big_selects);

  
  SET @@last_insert_id = 20;
  INSERT INTO tfunc(num) VALUES (@@last_insert_id);
  SET @@last_insert_id = 30;
  INSERT INTO tfunc(num) VALUES (@@last_insert_id);

  

  
  SET @@global.low_priority_updates = ON;
  SET @@local.low_priority_updates = OFF;
  INSERT INTO tfunc(truth) VALUES (@@global.low_priority_updates);
  INSERT INTO tfunc(truth) VALUES (@@local.low_priority_updates);
  SET @@global.low_priority_updates = OFF;
  SET @@local.low_priority_updates = ON;
  INSERT INTO tfunc(truth) VALUES (@@global.low_priority_updates);
  INSERT INTO tfunc(truth) VALUES (@@local.low_priority_updates);

  
  SET @@global.default_week_format = 3;
  SET @@local.default_week_format = 4;
  INSERT INTO tfunc(num) VALUES (@@global.default_week_format);
  INSERT INTO tfunc(num) VALUES (@@local.default_week_format);
  SET @@global.default_week_format = 5;
  SET @@local.default_week_format = 6;
  INSERT INTO tfunc(num) VALUES (@@global.default_week_format);
  INSERT INTO tfunc(num) VALUES (@@local.default_week_format);

  
  SET @@global.lc_time_names = 'sv_SE';
  SET @@local.lc_time_names = 'sv_FI';
  INSERT INTO tfunc(text) VALUES (@@global.lc_time_names);
  INSERT INTO tfunc(text) VALUES (@@local.lc_time_names);
  SET @@global.lc_time_names = 'ar_TN';
  SET @@local.lc_time_names = 'ar_IQ';
  INSERT INTO tfunc(text) VALUES (@@global.lc_time_names);
  INSERT INTO tfunc(text) VALUES (@@local.lc_time_names);

  
  SET @@global.sql_mode = '';
  SET @@local.sql_mode = 'IGNORE_SPACE';
  INSERT INTO tfunc(text) VALUES (@@global.sql_mode);
  INSERT INTO tfunc(text) VALUES (@@local.sql_mode);
  SET @@global.sql_mode = 'NO_AUTO_VALUE_ON_ZERO,NO_BACKSLASH_ESCAPES,NO_DIR_IN_CREATE,NO_ENGINE_SUBSTITUTION';
  SET @@local.sql_mode = '';
  INSERT INTO tfunc(text) VALUES (@@global.sql_mode);
  INSERT INTO tfunc(text) VALUES (@@local.sql_mode);

  

  
  SET @user_num = 20;
  INSERT INTO tfunc(num) VALUES (@user_num);
  SET @user_num = 30;
  INSERT INTO tfunc(num) VALUES (@user_num);

  
  SET @user_text = 'Bergsbrunna';
  INSERT INTO tfunc(text) VALUES (@user_text);
  SET @user_text = 'Centrum';
  INSERT INTO tfunc(text) VALUES (@user_text);

  RETURN 0;
END|
DELIMITER ;|

SELECT func();


--echo ==== Insert variables from a trigger ====

DELIMITER;
--#
-- source: suite/rpl/t/rpl_view.test:7
drop table if exists t1,v1;
--#
-- source: suite/rpl/t/rpl_view.test:8
drop view if exists t1,v1;
--#
-- source: suite/rpl/t/rpl_view.test:20
insert into v1 values (2);
--#
-- source: suite/rpl/t/rpl_view.test:21
select * from v1 order by a;
--#
-- source: suite/rpl/t/rpl_view.test:26
update v1 set a=3 where a=1;
--#
-- source: suite/rpl/t/rpl_view.test:31
delete from v1 where a=2;
--#
-- source: suite/rpl/t/rpl_view.test:39
select * from v1 order by 1;
--#
-- source: suite/rpl/t/rpl_view.test:91
/*!50003 CREATE VIEW v1 AS SELECT * FROM t1 */;
--#
-- source: suite/rpl/t/rpl_view.test:136
insert into t1 values (1, 1), (1, 2), (1, 3);
--#
-- source: suite/rpl/t/rpl_view.test:137
create view  v1(a, b) as select a, sum(b) from t1 group by a;
--#
-- source: suite/rpl/t/rpl_view.test:186
CREATE VIEW v1 AS SELECT a FROM t1;
--#
-- source: suite/rpl/t/rpl_view.test:190
CREATE VIEW IF NOT EXISTS v1 AS SELECT a FROM t1;
--#
-- source: suite/rpl/t/rpl_view_multi.test:52
select count(*) = 1 from information_schema.processlist
  where state = "User lock" and info like "insert into v1 %lock_bg25144%";
--#
-- source: suite/rpl/t/rpl_view_multi.test:60
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and info = "drop view v1";
--#
-- source: suite/rpl/t/rpl_view_multi.test:64
select release_lock("lock_bg25144");
--#
-- source: suite/rpl/t/rpl_view_multi.test:110
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
  info = "alter view v1 as select * from t2";
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:22
INSERT INTO gtable (doc) VALUES
  ('{"id": 1, "name": "abcd efgh"}'),
  ('{"id": 2, "name": "abcd ijk"}');
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:25
ALTER TABLE gtable ADD COLUMN gtext JSON
  GENERATED ALWAYS AS (JSON_EXTRACT(doc, '$.name')) VIRTUAL;
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:32
UPDATE gtable SET doc = JSON_SET(doc, '$.name', 'abcd lmnopqrstuvxz')
                          WHERE JSON_EXTRACT(doc, '$.id') = 2;
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:43
UPDATE gtable SET doc = '{ "id": 4, "name": "abc aba" }' where doc IS NULL;
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:47
UPDATE gtable SET doc = NULL WHERE JSON_EXTRACT(doc, '$.id') = 4;
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:59
CREATE TABLE gtable(id INT, doc JSON, gcol JSON AS (JSON_ARRAY(id, doc)));
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:60
INSERT INTO gtable(id, doc) VALUES(10, '{"a": 1}');
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:64
UPDATE gtable SET doc = JSON_REPLACE(gcol, '$[0].a',"a");
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:76
CREATE TABLE gtable (doc TEXT);
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:77
INSERT INTO gtable (doc) VALUES ('point(1 1)'), ('point(2 2)');
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:78
ALTER TABLE gtable ADD COLUMN gtext GEOMETRY
  GENERATED ALWAYS AS (ST_GEOMFROMTEXT(doc)) VIRTUAL;
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:81
UPDATE gtable SET doc = 'POINT(3 3)' WHERE ST_X(ST_GEOMFROMTEXT(doc)) = 2;
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:83
UPDATE gtable SET doc = 'POINT(4 4)' where doc IS NULL;
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:84
UPDATE gtable SET doc = NULL WHERE ST_X(ST_GEOMFROMTEXT(doc)) = 4;
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:96
CREATE TABLE gtable(a DOUBLE,
                    b DOUBLE AS (a * a));
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:98
INSERT INTO gtable (a) VALUES (1);
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:102
UPDATE gtable SET a= 2;
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:115
CREATE TABLE gtable(geo GEOMETRY, gcol GEOMETRY AS (GEOMETRYCOLLECTION(geo, geo)));
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:116
INSERT INTO gtable (geo) VALUES (POINT(1, 1));
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:120
UPDATE gtable SET geo = LINESTRING(POINT(1, 1), POINT(2, 2));
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:143
CREATE TABLE gtable(id INT, jd JSON, td TEXT,
                    gcol JSON AS (JSON_OBJECT(id,jd,JSON_KEYS(jd),td)));
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:145
INSERT INTO gtable(id,jd,td) VALUES(100, '{"a":1}', 'characters');
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:156
UPDATE gtable SET jd = JSON_REPLACE(jd, '$[0].a',"a");
--#
-- source: suite/rpl/t/rpl_virtual_gcol.test:165
UPDATE gtable SET jd= JSON_SET(jd, '$.key', '["h","e","l","l","o"]');
--#
-- source: suite/rpl/t/rpl_wild_do_table_per_channel_filter.test:69
CREATE TABLE db1.t21(a int primary key);
--#
-- source: suite/rpl/t/rpl_wild_do_table_per_channel_filter.test:70
INSERT INTO t21 values(23);
--#
-- source: suite/rpl/t/rpl_wild_do_table_per_channel_filter.test:72
CREATE TABLE db1.m1(a int primary key);
--#
-- source: suite/rpl/t/rpl_wild_do_table_per_channel_filter.test:73
INSERT INTO m1 values(23);
--#
-- source: suite/rpl/t/rpl_wild_do_table_per_channel_filter.test:121
CREATE TABLE t21(a int primary key);
--#
-- source: suite/rpl/t/rpl_wild_do_table_per_channel_filter.test:124
CREATE TABLE m2(a int primary key);
--#
-- source: suite/rpl/t/rpl_wild_do_table_per_channel_filter.test:125
INSERT INTO m2 values(23);
--#
-- source: suite/rpl/t/rpl_wild_ignore_table_per_channel_filter.test:126
CREATE TABLE m1(a int primary key);
--#
-- source: suite/rpl/t/rpl_window_functions.test:10
CREATE TABLE t1 (pk INT PRIMARY KEY,a DECIMAL(5,2),
                 b DOUBLE, c CHAR(10), d VARCHAR(20),
                 e DATE, f DATETIME, g TEXT, h BLOB, i VARBINARY(32));
--#
-- source: suite/rpl/t/rpl_window_functions.test:14
INSERT INTO t1 VALUES
(1, 258, 6.8, 'Orange', 'Australia', '2002-02-20', '2011-07-29 02:43:24', 'Cookley', 'FgaBAi419MbgSXyFgaBAi4QYYtKp4EotEr6nHrFyw', x'24c38d4ac1e8def7c9beff99d2ef7bd0'),
(2, null, 2, 'Blue', 'Australia', '2004-07-17', '2010-06-04 21:51:57', 'Temp', '1cNnegQruhm9r6M7s96Lt8t2vDP5LLoz5', x'5fb4efd5f7e90783a792c6134ceb539f'),
(3, 72, 44.44, 'Blue', 'Madagascar', '1999-09-09', '2006-08-11 06:55:50', 'Bigtax', '199utjJtezqMHCewY', x'f9e4f8c6d7b5657b0854ceb1d628c9e7'),
(4, 9.2, 253, 'Green', 'Russia', '2004-09-16', '1996-10-22 11:59:17', 'Stim', '1JmpHmWbpyBNBJavMBt7NS48UEoWcJ7GSvJavMas', x'018f672ec2ab8c9bdf8160f79b7bf283'),
(5, 6, 44.44, 'Crimson', 'Netherlands', '2003-01-27', '2017-01-02 01:43:16', 'Bytecard', '1FZaNCRe6fzyFiBVyqwfg72eHvo3hZXQXFasasf', x'64ed41f90735e3ab48513ab920d1c6d7'),
(6, 70, 83932, 'Indigo', 'India', '2011-08-09', '2008-08-12 13:18:47', 'Alpha', '1Phng2CeXWwmbmdY9qwdqwdnTqBv6ecWgZBj3BKs', x'71048e95216358a9d95e1ed946a457ad'),
(7, 96, 6, 'Khaki', 'Luxembourg', '2009-10-22', '1997-11-30 15:00:16', 'Zontrax', '1Ph2ZUtAVskwebMnyKLRG5GasfasfG4RkdTQujTc', x'88b67753fb0c181d1f7f21e31c3c92c9'),
(8, 8.43, 2, 'Pink', 'China', '2005-06-15', '1998-11-02 17:47:53', 'Gembucket', '14BbxEvaUK7nyCzXc9YvkxQasfdewefwefTiZrnVHVFj1', x'e7f08241ac2573e39be9bdc4c8f42a44'),
(9, 221, -8.67, 'Magenta', 'Australia', '2010-09-20', '2007-08-27 14:06:53', 'Y-find', '138GWMWSZTqkkm8eQk3sdfsdfsdJDpv72i6cFuyemc', x'583b4cb865f1f2644bf1420595a08c53'),
(10, 430, 1.23456, 'Turquoise', 'Philippines', '2002-08-02', '2000-02-19 02:49:17', 'Tin', '1CPkZjahzzRgoqz4W1NfmHsdfsdfsdf5vueJ3irb7Ae', x'7273d3dc246ecfe4bdc7c8155d1ee6b7'),
(11, 80, 6.8, 'Orange', 'Australia', '2002-02-20', '2011-07-29 02:43:24', 'Cookley', '19MbgSXyFgaBAi4sdfsdfQYYtKp4EotEr6nHrFyw', x'a17d1e699322177dfa7c415bb35f22a2'),
(12, 95 , 2, 'Blue', 'Australia', '2004-07-17', '2010-06-04 21:51:57', 'Temp', '1cNnegQr1234234uhm9r6M7s96Lt8t2vDP5LLoz5', x'435f41a9060f01f0669942eeb4ed2e80'),
(13, 72, 69179, 'Blue', 'Madagascar', '1999-09-09', '2006-08-11 06:55:50', 'Bigtax', 'nmklaw9utjJtezqMHCewR9YpKtm3LaXmt5h4PY', x'92d3b9ee039b388673e575c7f269ce60'),
(14, 6, 2531, 'Turquoise', 'Russia', '2004-09-16', '1996-10-22 11:59:17', 'Stim', 'avMBt7NasdasdsadS48UEoWcJ7GSv', x'f0688d9f99b6c80ec459bf9e4a79f411'),
(15, 9.2, 44, 'Indigo', 'Netherlands', '2003-01-27', '2017-01-02 01:43:16', 'Bytecard', '1asdfRe6fzyFiBVyqwfg72eHvo3hZXQXF', x'3d643793f96df74f4f680557eebf5326'),
(16, 72, 832, 'Green', 'India', '2011-08-09', '2008-08-12 13:18:47', 'Alpha', 'XWwmbmdY9nTqBv6ecWgZBj3BKs', x'fd7d92a8fe576067319ddd0fe44ddb44'),
(17, 70, 1.23456, 'Khaki', 'Luxembourg', '2009-10-22', '1997-11-30 15:00:16', 'Zontrax', '1Ph2ZUtAVskwebMnyKwEFWEFLRG5GG4RkdTQujTc', x'4063e204f4ac3578c71c1f33a7968a53'),
(18, 96, 2, 'Pink', 'China', '2005-06-15', '1998-11-02 17:47:53', 'Gembucket', '14BbxEvaUK7nyCzXcewaf9YvkxQTiZrnVHVFj1', x'7c146d3cc41ad9a48be5864d3d05e6d0'),
(19, 21, -8.67, 'Magenta', 'Australia', '2010-09-20', '2007-08-27 14:06:53', 'Y-find', '138GWMWSZTqkkm8eQk3JaweffwDpv72i6cFuyemc', x'05534c032b05ad0527a6768d45d36568'),
(20, 8.43, 253, 'Crimson', 'Philippines', '2002-08-02', '2000-02-19 02:49:17', 'Tin', '1CPkZjahzzRgoqz4W1NfmH5vueJ3irb7Ae', x'e7f7807e521c9f9a2276b438cc0ca203');
--#
-- source: suite/rpl/t/rpl_window_functions.test:38
CREATE TABLE  t2  (
   c1 int unsigned NOT NULL DEFAULT '0',
   c2 int unsigned NOT NULL DEFAULT '0',
   c3 int unsigned NOT NULL DEFAULT '0',
   c4 int unsigned DEFAULT NULL,
   c5 double NOT NULL DEFAULT '0',
   c6 double NOT NULL DEFAULT '0'
);
--#
-- source: suite/rpl/t/rpl_window_functions.test:47
INSERT INTO t2 SELECT
   ROW_NUMBER() OVER w1 c1,
   RANK() OVER w1 c2,
   DENSE_RANK() OVER w1 c3,
   NTILE(3) OVER w1 c4,
   PERCENT_RANK() OVER w1 c5,
   CUME_DIST() OVER w1 c6
   FROM t1 WINDOW w1 AS (PARTITION BY c ORDER BY f);
--#
-- source: suite/rpl/t/rpl_window_functions.test:56
INSERT INTO t2 SELECT
   ROW_NUMBER() OVER (PARTITION BY b) c1,
   RANK() OVER (PARTITION BY a ORDER BY e) c2,
   DENSE_RANK() OVER (PARTITION BY a ORDER BY i) c3,
   NTILE(3) OVER (ORDER BY b) c4,
   PERCENT_RANK() OVER (ORDER BY a,b,c,d) c5,
   CUME_DIST() OVER (ORDER BY e,f,g,h,i) c6
   FROM t1;
--#
-- source: suite/rpl/t/rpl_window_functions.test:67
CREATE TABLE  t3a  (
   c1 decimal(27,2) DEFAULT NULL,
   c2 double DEFAULT NULL,
   c3 bigint(21) NOT NULL DEFAULT '0',
   c4 int DEFAULT NULL,
   c5 int DEFAULT NULL,
   c6 varbinary(32),
   c7 date DEFAULT NULL,
   c8 datetime DEFAULT NULL,
   c9 double DEFAULT NULL,
   c10 double DEFAULT NULL,
   c11 double DEFAULT NULL,
   c12 double DEFAULT NULL,
   c13 json,
   c14 json
);
--#
-- source: suite/rpl/t/rpl_window_functions.test:84
INSERT INTO t3a SELECT
   SUM(a) OVER (ROWS UNBOUNDED PRECEDING) c1,
   AVG(b) OVER (ORDER BY pk ROWS BETWEEN 2 PRECEDING AND 2 FOLLOWING) c2a,
   COUNT(*) OVER (PARTITION BY d ORDER BY pk ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) c3,
   BIT_AND(pk) OVER (PARTITION BY d ORDER BY pk ROWS BETWEEN 2 PRECEDING AND UNBOUNDED FOLLOWING) c4,
   BIT_OR(a) OVER (PARTITION BY d ORDER BY e ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) c5,
   BIT_XOR(i) OVER (PARTITION BY c) c6,
   MIN(e) OVER (ORDER BY e ROWS BETWEEN 2 PRECEDING AND UNBOUNDED FOLLOWING) c7,
   MAX(f) OVER (ORDER BY f ROWS BETWEEN CURRENT ROW AND 3 FOLLOWING) c8,
   STDDEV_SAMP(a) OVER (ORDER BY pk ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) c9,
   VAR_SAMP(a) OVER (ORDER BY pk ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) c10,
   STDDEV_POP(b) OVER () c11,
   VAR_POP(a) OVER () c12,
   JSON_ARRAYAGG(e) OVER (PARTITION BY d ORDER BY pk ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) c13,
   JSON_OBJECTAGG(pk, a) OVER (ORDER BY a ROWS BETWEEN CURRENT ROW AND 4 FOLLOWING) c14
   FROM t1;
--#
-- source: suite/rpl/t/rpl_window_functions.test:131
CREATE TABLE  t3b  (
   c1  decimal(27,2) DEFAULT NULL,
   c2  double DEFAULT NULL,
   c3  bigint(21) NOT NULL DEFAULT '0',
   c4  int DEFAULT NULL,
   c5  int DEFAULT NULL,
   c6  varbinary(32),
   c7  date DEFAULT NULL,
   c8  datetime DEFAULT NULL,
   c9  double DEFAULT NULL,
   c10  double DEFAULT NULL,
   c11  double DEFAULT NULL,
   c12  double DEFAULT NULL,
   c13 json,
   c14 json
);
--#
-- source: suite/rpl/t/rpl_window_functions.test:148
INSERT INTO t3b SELECT
   SUM(a) OVER (ROWS UNBOUNDED PRECEDING) c1,
   AVG(b) OVER (ORDER BY pk ROWS BETWEEN 2 PRECEDING AND 2 FOLLOWING) c2a,
   COUNT(*) OVER (PARTITION BY d ORDER BY pk ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) c3,
   BIT_AND(pk) OVER (PARTITION BY d ORDER BY pk ROWS BETWEEN 2 PRECEDING AND UNBOUNDED FOLLOWING) c4,
   BIT_OR(a) OVER (PARTITION BY d ORDER BY e ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) c5,
   BIT_XOR(i) OVER (PARTITION BY c) c6,
   MIN(e) OVER (ORDER BY e ROWS BETWEEN 2 PRECEDING AND UNBOUNDED FOLLOWING) c7,
   MAX(f) OVER (ORDER BY f ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) c8,
   STDDEV_SAMP(a) OVER (ORDER BY pk ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) c9,
   VAR_SAMP(a) OVER (ORDER BY pk ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) c10,
   STDDEV_POP(b) OVER () c11,
   VAR_POP(a) OVER () c12,
   JSON_ARRAYAGG(b) OVER (ROWS UNBOUNDED PRECEDING) c13,
   JSON_OBJECTAGG(pk, f) OVER (PARTITION BY e ORDER BY pk RANGE BETWEEN CURRENT ROW AND 3 FOLLOWING) c14
   FROM t1;
--#
-- source: suite/rpl/t/rpl_window_functions.test:196
CREATE TABLE t4 (c1 decimal(5,2), c2 double, c3 char(10), c4 varchar(20), c5 date, c6 datetime, c7 text, c8 blob);
--#
-- source: suite/rpl/t/rpl_window_functions.test:198
INSERT INTO t4 SELECT
   FIRST_VALUE(a) OVER w1,
   FIRST_VALUE(b) OVER w1,
   FIRST_VALUE(c) OVER w1,
   FIRST_VALUE(d) OVER w1,
   FIRST_VALUE(e) OVER w1,
   FIRST_VALUE(f) OVER w1,
   FIRST_VALUE(g) OVER (PARTITION BY b ORDER BY pk ROWS 2 PRECEDING),
   FIRST_VALUE(h) OVER (PARTITION BY b ORDER BY pk RANGE UNBOUNDED PRECEDING)
   FROM t1
   WINDOW w1 AS (PARTITION BY b ORDER BY pk);
--#
-- source: suite/rpl/t/rpl_window_functions.test:210
INSERT INTO t4 SELECT
   LAST_VALUE(a) OVER w1,
   LAST_VALUE(b) OVER w1,
   LAST_VALUE(c) OVER w1,
   LAST_VALUE(d) OVER w2,
   LAST_VALUE(e) OVER w2,
   LAST_VALUE(f) OVER w1,
   LAST_VALUE(g) OVER w2,
   LAST_VALUE(h) OVER w1
   FROM t1
   WINDOW w1 AS (PARTITION BY c ORDER BY d ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING),
          w2 AS (ORDER BY c,d);
--#
-- source: suite/rpl/t/rpl_window_functions.test:223
INSERT INTO t4 SELECT
   NTH_VALUE(a,1) OVER w1,
   NTH_VALUE(b,2) OVER w1,
   NTH_VALUE(c,3) OVER w1,
   NTH_VALUE(d,1) OVER w1,
   NTH_VALUE(e,2) OVER w1,
   NTH_VALUE(f,3) OVER w1,
   NTH_VALUE(g,1) OVER (PARTITION BY b ORDER BY pk ROWS 2 PRECEDING),
   NTH_VALUE(h,2) OVER (PARTITION BY b ORDER BY pk RANGE BETWEEN UNBOUNDED PRECEDING AND 1 FOLLOWING)
   FROM t1
   WINDOW w1 AS (PARTITION BY b ORDER BY pk);
--#
-- source: suite/rpl/t/rpl_window_functions.test:235
INSERT INTO t4 SELECT
   LEAD(a,1,3) OVER w1,
   LEAD(b,2) OVER w1,
   LEAD(c) OVER w1,
   LEAD(d,1) OVER w1,
   LEAD(e,2) OVER w1,
   LEAD(f,1) OVER w1,
   LEAD(g,1) OVER w1,
   LEAD(h,2) OVER w1
   FROM t1
   WINDOW w1 AS (PARTITION BY b ORDER BY pk);
--#
-- source: suite/rpl/t/rpl_window_functions.test:247
INSERT INTO t4 SELECT
   LAG(a,1,2) OVER w2,
   LAG(b,2) OVER w1,
   LAG(c) OVER w1,
   LAG(d,1) OVER w2,
   LAG(e,2) OVER w1,
   LAG(f,1) OVER w2,
   LAG(g,1) OVER w1,
   LAG(h,2) OVER w3
   FROM t1
   WINDOW w1 AS (ORDER BY pk),
          w2 AS (PARTITION BY g ORDER BY h),
          w3 AS (PARTITION BY d ORDER BY NULL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:283
UPDATE t2 SET c1 = c1 + 1 WHERE c1 NOT IN (SELECT ROW_NUMBER() OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:284
UPDATE t2 SET c2 = c2 + 2 WHERE c2 IN (SELECT RANK() OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:285
UPDATE t2 SET c3 = c3 + 1 WHERE c3 IN (SELECT CUME_DIST() OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:286
UPDATE t4 SET c1=100 WHERE c1 IN (SELECT FIRST_VALUE(221) OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:290
UPDATE t4 SET c5='2017-01-01' WHERE c5 IN (SELECT LAG('2010-09-20',0) OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:291
UPDATE t4 SET c6='2017-01-01 12:30:45' WHERE c6 IN (SELECT CAST(FIRST_VALUE('2007-08-27 14:06:53') OVER () AS DATETIME) FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:292
UPDATE t4 SET c7='Updated' WHERE c7 IN (SELECT LAST_VALUE('Alpha') OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:293
UPDATE t4 SET c8='Updated' WHERE c8 IN (SELECT NTH_VALUE('199utjJtezqMHCewY',1) OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:307
DELETE FROM t2 WHERE c1 IN (SELECT 1 + DENSE_RANK() OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:313
DELETE FROM t4 WHERE c5 IN (SELECT LAG('2017-01-01',0) OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:314
DELETE FROM t4 WHERE c6 IN (SELECT CAST(FIRST_VALUE('2017-01-01 12:30:45') OVER () AS DATETIME) FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:315
DELETE FROM t4 WHERE c7 IN (SELECT LEAD('Updated') OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:316
DELETE FROM t4 WHERE c8 IN (SELECT NTH_VALUE('Updated',1) OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:323
SELECT * FROM t2 where c1 IN (SELECT ROW_NUMBER() OVER () FROM DUAL);
--#
-- source: suite/rpl/t/rpl_window_functions.test:338
DROP TABLE t3a;
--#
-- source: suite/rpl/t/rpl_window_functions.test:339
DROP TABLE t3b;
--#
-- source: suite/rpl/t/rpl_worker_metrics.test:58
CREATE TABLE t2(c1 INT UNSIGNED PRIMARY KEY, c2 LONGTEXT);
--#
-- source: suite/rpl/t/rpl_worker_metrics.test:73
INSERT INTO t2 VALUES (1, REPEAT('a', 100));
--#
-- source: suite/rpl/t/rpl_worker_metrics.test:125
INSERT INTO t1 VALUES (2, REPEAT('a', 1));
--#
-- source: suite/rpl/t/rpl_worker_metrics.test:160
INSERT INTO t1 VALUES (4, REPEAT('a', 1000), 4);
--#
-- source: suite/rpl/t/rpl_worker_metrics.test:161
INSERT INTO t2 VALUES (4, REPEAT('a', 1000));
--#
-- source: suite/rpl/t/rpl_writeset_add_unique_key.test:56
CREATE TABLE t( a tinyint unsigned primary key, b tinyint, c int, d bigint,
f char(10), g char(255), h text, i longtext, unique key(g,f),
unique key(f,c), key(c,d,b), key(i(10),f(10),b)) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_writeset_add_unique_key.test:62
create procedure p(p_i bigint)
begin
  declare v_i bigint default 0;
  repeat
    replace into t values(
    floor(rand()*5),floor(rand()*5),floor(rand()*5),floor(rand()*5),
    floor(rand()*5),floor(rand()*5),floor(rand()*5),floor(rand()*5)
    ),
    (
    floor(rand()*5),floor(rand()*5),floor(rand()*5),floor(rand()*5),
    floor(rand()*5),floor(rand()*5),floor(rand()*5),floor(rand()*5)
    );
    set v_i=v_i+1;
  until v_i > p_i end repeat;
end|
delimiter ;|

--echo 
--echo 
--echo 
--source include/rpl/connection_source.inc
call p(1000);

--source include/rpl/sync_to_replica.inc

--echo 
--echo 
--echo 
--source include/rpl/connection_source.inc
SET SESSION binlog_row_image= @old_binlog_row_image;


--source include/rpl/connection_replica.inc
CALL mtr.add_suppression("Worker .* failed executing transaction.*");


--source include/rpl/connection_source.inc
DROP TABLE t;
DROP PROCEDURE p;
--source include/rpl/sync_to_replica.inc
eval SET @@global.replica_transaction_retries = @old_replica_transaction_retries;

--source include/rpl/deinit.inc
--#
-- source: suite/rpl/t/rpl_xa_commit_failure_recovery.test:149
DELETE FROM t1 WHERE col1 = 1;
--#
-- source: suite/rpl/t/rpl_xa_gap_lock.test:51
CREATE TABLE t1 (
  c1 INT NOT NULL,
  KEY(c1)
) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_xa_gap_lock.test:56
CREATE TABLE t2 (
  c1 INT NOT NULL,
  FOREIGN KEY(c1) REFERENCES t1(c1)
) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_xa_gap_lock.test:62
INSERT INTO t1 VALUES (1), (3), (4);
--#
-- source: suite/rpl/t/rpl_xa_gap_lock.test:75
INSERT INTO t2 values(3);
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:73
CREATE TABLE st2 (
	c1 VARCHAR(10),
	c2 CHAR(2) GENERATED ALWAYS AS (SUBSTRING(c1,1,2)) STORED PRIMARY KEY
);
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:137
CREATE TABLE t1 (a INT, b INT GENERATED ALWAYS AS (a-10) STORED, PRIMARY KEY(b));
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:139
CREATE TABLE st4 (
	c1 INT PRIMARY KEY,
	c2 INT GENERATED ALWAYS AS (c1%10) STORED,
	FOREIGN KEY(c2) REFERENCES t1(b)
);
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:173
CREATE TABLE vt1 (c1 DATE PRIMARY KEY, c2 INT AS (year(c1)) VIRTUAL);
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:199
CREATE TABLE vt2 (
	c1 TEXT, PRIMARY KEY(c1(20)),
	c2 TEXT GENERATED ALWAYS AS (SUBSTRING(c1, 1, 2)) VIRTUAL,
	UNIQUE(c2(2))
);
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:230
CREATE TABLE t2(
	a INT PRIMARY KEY,
	b INT GENERATED ALWAYS AS (a+1) VIRTUAL,
	INDEX(b)
);
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:236
CREATE TABLE vt3(
	a INT PRIMARY KEY,
	b INT,
	FOREIGN KEY(b) REFERENCES t2(a) ON UPDATE SET NULL ON DELETE RESTRICT,
	c INT AS (a*b) VIRTUAL
);
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:276
CREATE TABLE gt1 (a INT, b INT AS (a+1) STORED PRIMARY KEY);
--#
-- source: suite/rpl/t/rpl_xa_generated_columns.test:277
ALTER TABLE gt1 ADD COLUMN c INT GENERATED ALWAYS AS (b+1) VIRTUAL;
--#
-- source: suite/rpl/t/rpl_xa_one_phase_error.test:28
CREATE TABLE t1 ( id int(11) NOT NULL AUTO_INCREMENT, PRIMARY KEY (id)) ENGINE=InnoDB;
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:25
CREATE VIEW v_processlist  as SELECT * FROM performance_schema.threads where type = 'FOREGROUND';
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:30
CREATE TABLE d1.t (a INT) ENGINE=innodb;
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:31
CREATE TABLE d2.t (a INT) ENGINE=innodb;
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:37
INSERT INTO d1.t VALUES (1);
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:51
INSERT INTO d2.t VALUES (1);
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:62
INSERT INTO d1.t VALUES (2);
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:84
INSERT INTO d1.t VALUES (3);
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:93
INSERT INTO d2.t VALUES (4);
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:106
SELECT * FROM d1.t;
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:185
INSERT INTO d1.t VALUES (4);
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:202
INSERT INTO d1.t VALUES (64);
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:219
INSERT INTO d1.t VALUES (0);
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:299
DELETE FROM d1.t;
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:300
DELETE FROM d2.t;
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:301
DROP TABLE d1.t, d2.t;
--#
-- source: suite/rpl/t/rpl_xa_survive_disconnect.test:304
DROP VIEW v_processlist;
--#
-- source: suite/rpl/t/rpl_xa_unsafe_for_sbr.test:40
INSERT INTO t1 VALUES (@one);
--#
-- source: suite/rpl/t/rpl_xa_unsafe_for_sbr.test:52
INSERT INTO t1 VALUES (@two);
--#
-- source: suite/rpl/t/rpl_xa_unsafe_for_sbr.test:76
DELETE t1 FROM t1 FORCE INDEX (PRIMARY) WHERE c1 = 7;
--#
-- source: suite/rpl/t/telemetry_traces_server.test:14
CREATE TABLE mysqltest.t1 (n INT PRIMARY KEY);
--#
-- source: suite/rpl_gtid/t/mysqldump_bug33630199.test:62
CREATE TABLE t(num INT, num2 INT);
--#
-- source: suite/rpl_gtid/t/rpl_applier_metrics_with_restart_and_reset.test:103
INSERT INTO t2 (a) VALUES(22);
--#
-- source: suite/rpl_gtid/t/rpl_applier_metrics_with_restart_and_reset.test:104
INSERT INTO t1 (a) VALUES(11);
--#
-- source: suite/rpl_gtid/t/rpl_applier_metrics_with_restart_and_reset.test:105
INSERT INTO t2 (a) VALUES(222);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:52
SELECT asynchronous_connection_failover_add_managed('ch1', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:64
SELECT asynchronous_connection_failover_add_managed('ch1', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310, '', 80, 60, 11);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:80
SELECT asynchronous_connection_failover_add_managed(9, 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310, '', 80, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:96
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '', 3310, '', 80, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:112
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', '3310', '', 80, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:129
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310, '', 0, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:141
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310, '', 180, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:153
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310, '', '80', 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:170
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310, '', 80, 0);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:182
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310, '', 80, 160);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:194
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310, '', 80, '60');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:210
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3310, '', 80, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:230
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaabb', '127.0.0.1', 3310, 100, 80, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:244
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaabb', '10.0.0.10', 1111, 'nets', 20, 10);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:258
SELECT asynchronous_connection_failover_add_managed('ch1', 'GroupReplication', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaabb', '10.0.0.11', 2222, 'blue', 25, 15);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:271
SELECT asynchronous_connection_failover_delete_managed('', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaabb');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:272
SELECT asynchronous_connection_failover_delete_managed('ch1', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaabb');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:284
SELECT asynchronous_connection_failover_delete_managed('');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:296
SELECT asynchronous_connection_failover_delete_managed('', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 3);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:312
SELECT asynchronous_connection_failover_delete_managed(9, 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:328
SELECT asynchronous_connection_failover_delete_managed('', '');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:339
SELECT asynchronous_connection_failover_delete_managed('', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:363
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-bbbb-aaaa-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3100, '', 80, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:366
SELECT asynchronous_connection_failover_delete_managed('', 'aaaaaaaa-bbbb-aaaa-aaaa-aaaaaaaaaaaa');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:369
SELECT * FROM mysql.replication_asynchronous_connection_failover;
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:372
SELECT * FROM mysql.replication_asynchronous_connection_failover_managed;
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:390
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'aaaaaaaa-bbbb-bbbb-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3100, '', 80, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:396
SELECT asynchronous_connection_failover_add_managed('', 'AsyncReplication', 'aaaaaaaa-bbbb-bbbb-aaaa-aaaaaaaaaaaa', '127.0.0.1', 3100, '', 80, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:399
SELECT asynchronous_connection_failover_add_managed('', 'GroupReplication', 'UUID', '127.0.0.1', 3100, '', 80, 60);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:401
SELECT asynchronous_connection_failover_delete_managed('', 'aaaaaaaa-bbbb-bbbb-aaaa-aaaaaaaaaaaa');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_managed_udf_check.test:407
SELECT asynchronous_connection_failover_delete_managed('', 'UUID');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:26
SELECT asynchronous_connection_failover_add_source('ch1', '127.0.0.1', 3101, 'net1');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:27
SELECT asynchronous_connection_failover_add_source('ch1', '127.0.0.1', 3102, 'net2');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:28
SELECT asynchronous_connection_failover_add_source('ch1', '192.168.0.1', 3101, 'net2', 40);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:30
SELECT asynchronous_connection_failover_add_source('ch2', '127.0.0.1', 3102);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:31
SELECT asynchronous_connection_failover_add_source('ch2', '127.0.0.1', 3103);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:32
SELECT asynchronous_connection_failover_add_source('ch2', '192.168.0.1', 3101, 'net1', 40);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:140
SELECT asynchronous_connection_failover_delete_source('ch1', '127.0.0.1', 3101, 'net1');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:141
SELECT asynchronous_connection_failover_delete_source('ch1', '127.0.0.1', 3102, 'net2');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:142
SELECT asynchronous_connection_failover_delete_source('ch1', '192.168.0.1', 3101, 'net2');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:144
SELECT asynchronous_connection_failover_delete_source('ch2', '127.0.0.1', 3102);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:145
SELECT asynchronous_connection_failover_delete_source('ch2', '127.0.0.1', 3103);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_perfschema.test:146
SELECT asynchronous_connection_failover_delete_source('ch2', '192.168.0.1', 3101, 'net1');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_reset_udf.test:48
SELECT asynchronous_connection_failover_reset(1);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_reset_udf.test:52
SELECT asynchronous_connection_failover_reset("");
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_reset_udf.test:89
SELECT asynchronous_connection_failover_add_source('ch1', '127.0.0.1', 3100);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:53
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:61
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1', 3100, 'net', 30, 11);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:73
SELECT asynchronous_connection_failover_add_source(9, '127.0.0.1', 3100);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:85
SELECT asynchronous_connection_failover_add_source('', '', 3100);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:97
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1', '3100');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:109
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1', 3100, '', 0);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:117
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1', 3100, '', 200);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:125
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1', 3100, '', '100');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:136
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1', 3100);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:146
SELECT asynchronous_connection_failover_delete_source('', '127.0.0.1', 3100);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:159
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1', 3100, 100);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:172
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1', 3100, 'blue');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:205
SELECT asynchronous_connection_failover_delete_source('', '127.0.0.1');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:213
SELECT asynchronous_connection_failover_delete_source('', '127.0.0.1', 3100, 'net', 30);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:225
SELECT asynchronous_connection_failover_delete_source(9, '127.0.0.1', 3100);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:237
SELECT asynchronous_connection_failover_delete_source('', '', 3100);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:249
SELECT asynchronous_connection_failover_delete_source('', '127.0.0.1', '3100');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:261
SELECT asynchronous_connection_failover_delete_source('', '127.0.0.1', 3100, 100);
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:273
SELECT asynchronous_connection_failover_add_source('', '127.0.0.1', 3100, '');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:279
SELECT asynchronous_connection_failover_delete_source('', '127.0.0.1', 3100, '');
--#
-- source: suite/rpl_gtid/t/rpl_async_conn_failover_udf_check.test:286
SELECT asynchronous_connection_failover_delete_source('ch2', '127.0.0.1', 77100);
--#
-- source: suite/rpl_gtid/t/rpl_atomic_ddl_binlogless.test:51
DROP TRIGGER IF EXISTS test1.trig_t1;
--#
-- source: suite/rpl_gtid/t/rpl_change_rep_source_to_gtid_only_syntax_pfs.test:61
CHANGE REPLICATION SOURCE TO GTID_ONLY = 2;
--#
-- source: suite/rpl_gtid/t/rpl_change_rep_source_to_gtid_only_syntax_pfs.test:64
CHANGE REPLICATION SOURCE TO GTID_ONLY = '1';
--#
-- source: suite/rpl_gtid/t/rpl_change_rep_source_to_gtid_only_syntax_pfs.test:67
CHANGE REPLICATION SOURCE TO GTID_ONLY = ON;
--#
-- source: suite/rpl_gtid/t/rpl_check_gtid.test:90
CREATE TABLE t1(id INTEGER) ENGINE= Innodb;
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:111
INSERT INTO t1 VALUES ('abz');
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:112
UPDATE t1 SET word = 'luis';
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:256
INSERT INTO t1 VALUES ('blah');
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:258
INSERT INTO t1 VALUES ('foo');
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:259
ROLLBACK TO SAVEPOINT sp;
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:260
INSERT INTO t1 VALUES ('bar');
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:325
CREATE TABLE tload (c1 TEXT);
--#
-- source: suite/rpl_gtid/t/rpl_check_privileges_filters.test:350
DROP TABLE tload;
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:39
CREATE TABLE t1(c1 char(100));
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:40
CREATE VIEW test.v_user AS SELECT * FROM mysql.user WHERE User LIKE 'bug48321%';
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:41
CREATE VIEW test.v_tables_priv AS SELECT * FROM mysql.tables_priv WHERE User LIKE 'bug48321%';
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:42
CREATE VIEW test.v_procs_priv AS SELECT * FROM mysql.procs_priv WHERE User LIKE 'bug48321%';
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:43
CREATE VIEW test.v_event AS SELECT definer FROM information_schema.events WHERE event_name = 'e1';
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:173
INSERT INTO t1 VALUES(CURRENT_USER()), ('1234');
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:186
UPDATE t1 SET c1=CURRENT_USER() WHERE c1='1234';
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:199
DELETE FROM t1 WHERE c1=CURRENT_USER();
--#
-- source: suite/rpl_gtid/t/rpl_current_user.test:212
CREATE TABLE t2(c1 char(100));
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:57
CREATE TABLE t1 (a VARCHAR(100), b INT);
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:58
INSERT INTO t1 VALUES ("zero", 0);
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:80
INSERT INTO t1 VALUES ('normal setup', 1);
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:95
INSERT INTO t1 SELECT delay_on_slave(3), 2;
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:101
INSERT INTO t1 VALUES ('slave is already lagging: this statement should execute immediately', 3);
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:106
INSERT INTO t1 SELECT delay_on_slave(2), 4;
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:125
INSERT INTO t1 VALUES ('STOP REPLICA and START REPLICA: DML', 5);
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:159
CREATE TABLE t_check_dml_not_executed_prematurely (a INT);
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:233
CHANGE REPLICATION SOURCE TO SOURCE_DELAY = -1;
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:243
CHANGE REPLICATION SOURCE TO SOURCE_DELAY = blah;
--#
-- source: suite/rpl_gtid/t/rpl_delayed_slave.test:256
DROP TABLE t1, t_check_dml_not_executed_prematurely;
--#
-- source: suite/rpl_gtid/t/rpl_drop_temp_gtid.test:18
CREATE TEMPORARY TABLE temp_t1 (c1 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_drop_temp_gtid.test:22
INSERT INTO temp_t1 VALUES (1);
--#
-- source: suite/rpl_gtid/t/rpl_drop_temp_gtid.test:26
INSERT INTO t1 VALUES ((SELECT COUNT(*) FROM temp_t1));
--#
-- source: suite/rpl_gtid/t/rpl_drop_temp_gtid.test:50
DROP TABLE t1, temp_t1;
--#
-- source: suite/rpl_gtid/t/rpl_empty_multi_update.test:16
CREATE TABLE t1(c1 int) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_empty_multi_update.test:17
CREATE TABLE t2(c1 int) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_empty_multi_update.test:34
UPDATE t1,t2 SET t1.c1 = 0;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_assign_gtid_to_anonymous_transactions_with_master_gtid_mode_on.test:111
INSERT INTO t VALUES(20);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_bgc_ticket_manager.test:16
"GLOBAL.replica_preserve_commit_order",
  "GLOBAL.replica_parallel_workers"
];
--#
-- source: suite/rpl_gtid/t/rpl_gtid_bgc_ticket_manager.test:29
INSERT INTO t VALUES (0, 0);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_commit_order_manager_seq_nr_wrap_around.test:36
"GLOBAL.replica_preserve_commit_order"
];
--#
-- source: suite/rpl_gtid/t/rpl_gtid_commit_order_manager_seq_nr_wrap_around.test:55
"INSERT INTO t VALUES (1)",
  "INSERT INTO t VALUES (2)",
  "INSERT INTO t VALUES (3)",
  "INSERT INTO t VALUES (4)",
  "INSERT INTO t VALUES (5)"
];
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:63
CREATE TABLE mem_t1 (c1 INT) ENGINE= MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:64
CREATE TABLE mem_t2 (c1 INT) ENGINE= MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:65
CREATE TABLE mem_t3 (c1 INT) ENGINE= MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:66
CREATE TABLE mem_t4 (c1 INT) ENGINE= MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:67
CREATE TABLE mem_t5 (c1 INT) ENGINE= MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:68
CREATE TABLE mem_t6 (c1 INT) ENGINE= MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:69
CREATE TABLE mem_t7 (c1 INT) ENGINE= MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:70
CREATE TABLE mem_t8 (c1 INT) ENGINE= MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:71
INSERT INTO mem_t1 VALUES (1), (2), (3), (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:72
INSERT INTO mem_t2 VALUES (1), (2), (3), (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:73
INSERT INTO mem_t3 VALUES (1), (2), (3), (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:74
INSERT INTO mem_t4 VALUES (1), (2), (3), (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:75
INSERT INTO mem_t5 VALUES (1), (2), (3), (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:76
INSERT INTO mem_t6 VALUES (1), (2), (3), (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:77
INSERT INTO mem_t7 VALUES (1), (2), (3), (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:78
INSERT INTO mem_t8 VALUES (1), (2), (3), (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:108
CREATE TABLE mem_t9 LIKE mem_t3;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:129
UPDATE mem_t6, mem_t7 SET mem_t6.c1 = mem_t6.c1 + 1, mem_t7.c1 = mem_t7.c1 + 1;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_drop_mem_table.test:149
DROP TABLE mem_t1, mem_t2, mem_t3, mem_t4, mem_t5, mem_t6, mem_t7, mem_t8, mem_t9;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:66
CREATE TABLE t_ignore(id INT);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:67
INSERT INTO t_ignore VALUES (1);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:68
DROP TABLE t_ignore;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:70
CREATE TABLE t_ignore_wild(id INT);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:71
INSERT INTO t_ignore_wild VALUES (1);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:72
DROP TABLE t_ignore_wild;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:192
CREATE TABLE t1(id INT) ENGINE = InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_empty_transaction.test:211
UPDATE t1 SET id= 1 WHERE id = 0;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_execution.test:51
CREATE table t (a INT PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_execution.test:115
CREATE TABLE stmts (
  id INT PRIMARY KEY NOT NULL,
  connection INT NOT NULL,
  stmt_type TEXT(100) NOT NULL,
  gtid_executed TEXT(10000) NOT NULL,
  session_gtid_owned TEXT(10000) NOT NULL,
  global_gtid_owned TEXT(10000) NOT NULL,
  error INT NOT NULL)
  ENGINE = InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_execution.test:128
(1000, 1, '1:1',              '',           '1:1',   '1:1',   0)
 ,(1001, 1, 'AUTOCOMMIT=1',     '',           '',      '',      0)
 ,(1002, 1, 'INSERT',           '1:1',        '~1:1',  '~1:1',  0)
 ,(1003, 1, '1:3',              '',           '1:3',   '1:3',   0)
 ,(1004, 1, 'INSERT',           '1:3',        '~1:3',  '~1:3',  0)
  
 ,(1010, 1, '1:3',              '',           '',      '',      0)
 ,(1011, 1, 'INSERT',           '',           '',      '',      0)
 ,(1012, 1, '1:1',              '',           '',      '',      0)
 ,(1013, 1, 'INSERT',           '',           '',      '',      0)
  
 ,(1020, 1, '2:3',              '',           '2:3',   '2:3',   0)
 ,(1021, 1, 'CREATE',           '2:3',        '~2:3',  '~2:3',  0)
 ,(1022, 1, '2:4',              '',           '2:4',   '2:4',   0)
 ,(1023, 1, 'CREATE',           '2:4',        '~2:4',  '~2:4',  0)
  
 ,(1030, 1, '2:3',              '',           '',      '',      0)
 ,(1031, 1, 'CREATE-NODROP',    '',           '',      '',      0)
 ,(1032, 1, '2:4',              '',           '',      '',      0)
 ,(1033, 1, 'CREATE-NODROP',    '',           '',      '',      0)
  
 ,(1040, 1, '4:1',              '',           '4:1',   '4:1',   0)
 ,(1041, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1042, 1,   'INSERT',         '',           '',      '',      0)
 ,(1043, 1,   'INSERT',         '',           '',      '',      0)
 ,(1044, 1, 'COMMIT',           '4:1',        '~4:1',  '~4:1',  0)
  
 ,(1050, 1, '4:1',              '',           '',      '',      0)
 ,(1051, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1052, 1,   'INSERT',         '',           '',      '',      0)
 ,(1053, 1,   'INSERT',         '',           '',      '',      0)
 ,(1054, 1, 'COMMIT',           '',           '',      '',      0)
  
 ,(1060, 1, '6:1',              '',           '6:1',   '6:1',   0)
 ,(1061, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1062, 1,   'INSERT',         '',           '',      '',      0)
 ,(1063, 1,   'INSERT',         '',           '',      '',      0)
 ,(1064, 1, 'ROLLBACK',         '',           '~6:1',  '~6:1',  0)
  
 ,(1070, 1, '6:1',              '',           '6:1',   '6:1',   0)
 ,(1071, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1072, 1,   'SAVEPOINT 1',    '',           '',      '',      0)
 ,(1073, 1,     'SAVEPOINT 2',  '',           '',      '',      0)
 ,(1074, 1,       'INSERT',     '',           '',      '',      0)
 ,(1075, 1,       'INSERT',     '',           '',      '',      0)
 ,(1076, 1,     'ROLLBACK 2',   '',           '',      '',      0)
 ,(1077, 1,     'SAVEPOINT 3',  '',           '',      '',      0)
 ,(1078, 1,       'INSERT',     '',           '',      '',      0)
 ,(1079, 1,       'SAVEPOINT 4','',           '',      '',      0)
 ,(1080, 1,     'ROLLBACK 3',   '',           '',      '',      0)
 ,(1081, 1,     'INSERT',       '',           '',      '',      0)
 ,(1082, 1,     'SAVEPOINT 2',  '',           '',      '',      0)
 ,(1083, 1,     'ROLLBACK 2',   '',           '',      '',      0)
 ,(1084, 1,   'ROLLBACK 1',     '',           '',      '',      0)
 ,(1085, 1, 'ROLLBACK',         '',           '~6:1',  '~6:1',  0)
  
 ,(1090, 1, '9:1',              '',           '9:1',   '9:1',   0)
 ,(1091, 1, 'COMMIT',           '9:1',        '~9:1',  '~9:1',  0)
  
 ,(1100, 1, '9:1',              '',           '',      '',      0)
 ,(1101, 1, 'COMMIT',           '',           '',      '',      0)
  
 ,(1110, 1, '11:1',             '',           '11:1',  '11:1',  0)
 ,(1111, 1, 'ROLLBACK',         '',           '~11:1', '~11:1', 0)
  
 ,(1120, 1, '12:1',             '',           '12:1',  '12:1',  0)
 ,(1121, 2, 'send 12:1',        '',           '',      '',      0)
 ,(1122, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1123, 1, 'INSERT',           '',           '',      '',      0)
 ,(1124, 2, 'running',          '',           '',      '',      0)
 ,(1125, 1, 'COMMIT',           '12:1',       '~12:1', '~12:1', 0)
 ,(1126, 2, 'reap',             '12:1',       '',      '~12:1', 0)
  
 ,(1130, 1, '13:1',             '',           '13:1',  '13:1',  0)
 ,(1131, 2, 'send 13:1',        '',           '',      '',      0)
 ,(1132, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1133, 1, 'INSERT',           '',           '',      '',      0)
 ,(1134, 2, 'running',          '',           '',      '',      0)
 ,(1135, 1, 'ROLLBACK',         '',           '~13:1', '',      0)
 ,(1136, 2, 'reap',             '',           '13:1',  '',      0)
 ,(1137, 2, 'BEGIN',            '',           '',      '',      0)
 ,(1138, 2, 'INSERT',           '',           '',      '',      0)
 ,(1139, 2, 'COMMIT',           '13:1',       '~13:1', '~13:1', 0)
  
 ,(1140, 1, '14:1',             '',           '14:1',  '14:1',  0)
 ,(1141, 2, 'send 14:1',        '',           '',      '',      0)
 ,(1142, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1143, 1,   'INSERT',         '',           '',      '',      0)
 ,(1144, 2, 'running',          '',           '',      '',      0)
 ,(1145, 1, 'ROLLBACK',         '',           '~14:1', '',      0)
 ,(1146, 2, 'reap',             '',           '14:1',  '',      0)
 ,(1147, 2, 'BEGIN',            '',           '',      '',      0)
 ,(1148, 2,   'INSERT',         '',           '',      '',      0)
 ,(1149, 3, 'send 14:1',        '',           '',      '',      0)
 ,(1150, 3, 'running',          '',           '',      '',      0)
 ,(1151, 2, 'ROLLBACK',         '',           '~14:1', '',      0)
 ,(1152, 3, 'reap',             '',           '14:1',  '',      0)
 ,(1153, 1, 'send 14:1',        '',           '',      '',      0)
 ,(1154, 3, 'BEGIN',            '',           '',      '',      0)
 ,(1155, 3,   'INSERT',         '',           '',      '',      0)
 ,(1156, 1, 'running',          '',           '',      '',      0)
 ,(1157, 3, 'ROLLBACK',         '',           '~14:1', '',      0)
 ,(1158, 1, 'reap',             '',           '14:1',  '',      0)
 ,(1159, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1160, 1,   'INSERT',         '',           '',      '',      0)
 ,(1161, 1, 'COMMIT',           '14:1',       '~14:1', '~14:1', 0)
  
 ,(1170, 1, '17:1',             '',           '17:1',  '17:1',  0)
 ,(1171, 2, 'send 17:1',        '',           '',      '',      0)
 ,(1172, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1173, 1,   'SAVEPOINT 1',    '',           '',      '',      0)
 ,(1174, 1,     'INSERT',       '',           '',      '',      0)
 ,(1175, 1,   'ROLLBACK 1',     '',           '',      '',      0)
 ,(1176, 1,   'INSERT',         '',           '',      '',      0)
 ,(1177, 2, 'running',          '',           '',      '',      0)
 ,(1178, 1, 'ROLLBACK',         '',           '~17:1', '',      0)
 ,(1179, 2, 'reap',             '',           '17:1',  '',      0)
 ,(1180, 2, 'BEGIN',            '',           '',      '',      0)
 ,(1181, 2, 'INSERT',           '',           '',      '',      0)
 ,(1182, 2, 'COMMIT',           '17:1',       '~17:1', '~17:1', 0)
  
 ,(1190, 1, '19:1',             '',           '19:1',  '19:1',  0)
 ,(1191, 1, 'BEGIN',            '',           '',      '',      0)
 ,(1192, 1,   'SAVEPOINT 1',    '',           '',      '',      0)
 ,(1193, 1,     'SAVEPOINT 2',  '',           '',      '',      0)
 ,(1194, 1,       'INSERT',     '',           '',      '',      0)
 ,(1195, 1,       'INSERT',     '',           '',      '',      0)
 ,(1196, 1,     'ROLLBACK 2',   '',           '',      '',      0)
 ,(1197, 1,     'SAVEPOINT 3',  '',           '',      '',      0)
 ,(1198, 1,       'INSERT',     '',           '',      '',      0)
 ,(1199, 1,       'SAVEPOINT 4','',           '',      '',      0)
 ,(1200, 1,     'ROLLBACK 3',   '',           '',      '',      0)
 ,(1201, 1,     'INSERT',       '',           '',      '',      0)
 ,(1202, 1,     'SAVEPOINT 2',  '',           '',      '',      0)
 ,(1203, 1,     'ROLLBACK 2',   '',           '',      '',      0)
 ,(1204, 1,   'ROLLBACK 1',     '',           '',      '',      0)
 ,(1205, 1, 'COMMIT',           '19:1',       '~19:1', '~19:1', 0)











;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_failover.test:16
create table t1 (a int not null auto_increment, b int not null, primary key(a)) engine=innodb;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_failover.test:49
insert into t1 values (NULL, 2);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_heartbeat_bogus_data_error.test:36
CREATE TABLE t1 (c1 INT PRIMARY KEY AUTO_INCREMENT, c2 TEXT);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_heartbeat_bogus_data_error.test:38
INSERT INTO t1 (c2) VALUES ('MySQL');
--#
-- source: suite/rpl_gtid/t/rpl_gtid_ignore_server_id_gtid_mode_on_start_server.test:48
Cannot start replication channel '' because IGNORE_SERVER_IDS are configured along with GTID MODE = ON.;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_ignore_server_id_gtid_mode_on_start_server.test:55
UPDATE mysql.slave_master_info SET IGNORED_SERVER_IDS= "1 10";
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mts_recovery_with_missing_relay_log.test:47
Recovery from source pos .* and file .* for channel ''*
Error looking for file after .*slave-relay-bin.000007.*
Replica: Failed to initialize the connection metadata structure for channel .* its record may still be present in*
Failed to create or recover replication info repositories.*
Replica SQL for channel .* Replica failed to initialize applier metadata structure from the repository, Error_code*
;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mts_spco_deadlock_other_locks.test:233
INSERT INTO t1 VALUES(16, 16);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mts_spco_deadlock_other_locks.test:245
INSERT INTO t1 VALUES(20, 20);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mts_spco_deadlock_other_locks.test:295
INSERT INTO t1 VALUES(30, 30);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mts_spco_deadlock_other_locks.test:309
INSERT INTO t1 VALUES(34, 34);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mts_spco_deadlock_other_locks.test:327
INSERT INTO t1 VALUES(41, 41);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_mts_spco_deadlock_other_locks_retries.test:217
INSERT INTO t1 VALUES(17, 17);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_only_relay_log_recovery.test:103
Relay log recovery on channel with GTID_ONLY=1. The channel will switch to a new relay log and the GTID protocol will be used to replicate unapplied transactions.
;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_parallel.test:127
CREATE TABLE t_end (a INT);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_parallel.test:179
DROP TABLE t_end;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_parallel_pitr.test:56
INSERT INTO t VALUES (NULL), (NULL), (NULL);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_purged_settable.test:57
CREATE TABLE db.t (a INT);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_purged_settable.test:58
INSERT INTO db.t SET a=1;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_replay_relaylog.test:24
CREATE TABLE t1(i INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_replica_skip_errors.test:107
CREATE TABLE t (a TEXT);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_replica_skip_errors.test:345
INSERT INTO t VALUES (3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_replica_skip_errors.test:370
INSERT INTO t VALUES (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_server_sighup.test:100
DELETE FROM pid_table;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_skips_no_sync_source_info.test:38
UPDATE performance_schema.setup_objects SET ENABLED='yes', TIMED='yes' WHERE OBJECT_SCHEMA='mysql';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_skips_no_sync_source_info.test:42
CREATE TABLE t1 (f INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_skips_no_sync_source_info.test:70
UPDATE performance_schema.setup_objects SET ENABLED='no', TIMED='no' WHERE OBJECT_SCHEMA='mysql';
--#
-- source: suite/rpl_gtid/t/rpl_gtid_sql_until_before_after.test:17
CREATE TABLE t1(c1 INTEGER) ENGINE= Innodb;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_table_flush_privileges_gap.test:59
CREATE TABLE mysqlslap_t(id INT PRIMARY KEY, c INT NOT NULL);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_table_flush_privileges_gap.test:117
DROP TABLE mysqlslap_t;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:88
CREATE TABLE t3 (c1 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:99
INSERT INTO t3 VALUES (4);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:100
INSERT INTO t3 VALUES (5);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:111
CREATE TABLE t4 (c1 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:124
INSERT INTO t4 VALUES (3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:128
INSERT INTO t4 VALUES (5);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tag_multi_source.test:139
CREATE TABLE t5 (c1 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_tagged_event_from_future.test:85
Could not parse relay log event entry
Relay log write failure: could not queue event from source
;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_transaction_split_across_relay_logs.test:38
CREATE TABLE t1 (i VARCHAR(8192)) ENGINE=MyISAM;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_transaction_split_across_relay_logs.test:41
INSERT INTO t1 VALUES(repeat('a',8192)), (repeat('b', 8192));
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:54
CREATE TABLE mem_t1(c1 INT PRIMARY KEY) ENGINE = MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:55
CREATE TABLE mem_t2(c1 INT PRIMARY KEY) ENGINE = MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:56
CREATE TABLE db1.mem_t1(c1 INT PRIMARY KEY) ENGINE = MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:57
CREATE TABLE db1.mem_t2(c1 INT PRIMARY KEY) ENGINE = MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:58
CREATE TABLE db2.mem_t1(c1 INT PRIMARY KEY) ENGINE = MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:59
CREATE TABLE db2.mem_t2(c1 INT PRIMARY KEY) ENGINE = MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:60
CREATE TABLE db2.mem_t3(c1 INT PRIMARY KEY) ENGINE = MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:61
CREATE TABLE db2.mem_t4(c1 INT PRIMARY KEY) ENGINE = MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:62
CREATE TABLE db2.mem_t5(c1 INT PRIMARY KEY) ENGINE = MEMORY;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:71
INSERT INTO mem_t1 VALUES(1),(2),(3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:72
INSERT INTO mem_t2 VALUES(1),(2),(3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:73
INSERT INTO db1.mem_t1 VALUES(1),(2),(3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:74
INSERT INTO db1.mem_t2 VALUES(1),(2),(3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:75
INSERT INTO db2.mem_t1 VALUES(1),(2),(3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:76
INSERT INTO db2.mem_t2 VALUES(1),(2),(3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:77
INSERT INTO db2.mem_t3 VALUES(1),(2),(3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:78
INSERT INTO db2.mem_t4 VALUES(1),(2),(3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:79
INSERT INTO db2.mem_t5 VALUES(1),(2),(3);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:143
SELECT * FROM mem_t1;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:144
SELECT * FROM mem_t2;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:153
CREATE TABLE t3 LIKE db2.mem_t1;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:164
SELECT * FROM db2.mem_t1;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:174
INSERT INTO t3 SELECT * FROM db2.mem_t2 UNION SELECT 10;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:186
SELECT * FROM db2.mem_t2;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:208
SELECT * FROM db2.mem_t3;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:217
ALTER TABLE db2.mem_t4 ADD COLUMN c2 INT;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:228
SELECT * FROM db2.mem_t4;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:235
DROP TABLE db2.mem_t5;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_truncate_memory_table_after_start_server.test:242
DROP TABLE t1, t2, t3, mem_t1, mem_t2;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_channel_and_client.test:32
CREATE TABLE t1(c1 INTEGER PRIMARY KEY) ENGINE= Innodb;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_channel_and_client.test:53
CREATE TABLE t2(c1 INTEGER PRIMARY KEY) ENGINE= Innodb;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_channel_and_client.test:137
INSERT INTO t2 VALUES(9);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_channel_and_client.test:196
INSERT INTO t1 VALUES(11);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_failures.test:22
CREATE TABLE t1(c1 INTEGER PRIMARY KEY);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_failures.test:27
Worker .* failed executing transaction
The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.
Replica worker thread has failed to apply an event.
Error writing relay log repository data while a thread is being killed
Failed during replica worker thread creation for channel *
Replica: Coordinator experienced an error or was killed while scheduling an event at*
Error while waiting for the worker threads to apply the transactions. Please check the GTID_EXECUTED for any missing transaction.
Query execution was interrupted*
Replica: Coordinator experienced an error or was killed while scheduling an event at relay-log name*
Replica SQL for channel '': Relay log read failure: Could not parse relay log event entry*
Replica SQL for channel '': Error 'Duplicate entry '2' for key 't1.PRIMARY''*
Replica SQL for channel '': Could not execute Write_rows event on table test.t1*
;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_failures.test:96
DELETE FROM t1 WHERE C1 = 2;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_multi_channel.test:45
CREATE TABLE t3 (c1 int primary key);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_transaction_not_applied_gtid_state_reached.test:66
CREATE TABLE test.t1(c1 INTEGER PRIMARY KEY) ENGINE= Innodb;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_transaction_not_applied_gtid_state_reached.test:76
CREATE TABLE test.t2(c1 INTEGER PRIMARY KEY) ENGINE= Innodb;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_transaction_not_applied_gtid_state_reached.test:78
The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.
Received all the transactions mentioned in the option SQL_AFTER_GTIDS. Timeout waiting for worker threads to apply the transactions. Please check the GTID_EXECUTED for any missing transaction.
;
--#
-- source: suite/rpl_gtid/t/rpl_gtid_until_after_transaction_not_applied_gtid_state_reached.test:114
INSERT INTO test.t2 VALUES(1);
--#
-- source: suite/rpl_gtid/t/rpl_gtid_validate_slave_gtids.test:113
DELETE FROM mysql.gtid_executed;
--#
-- source: suite/rpl_gtid/t/rpl_gtids_table.test:47
CREATE TABLE IF NOT EXISTS t1 (a INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_gtids_table.test:48
CREATE TABLE t2 (a INT) ENGINE=MyISAM;
--#
-- source: suite/rpl_gtid/t/rpl_gtids_table.test:66
CREATE TEMPORARY TABLE tmp1 (c1 INT) Engine=MyISAM;
--#
-- source: suite/rpl_gtid/t/rpl_gtids_table.test:221
INSERT INTO t1 VALUES(12);
--#
-- source: suite/rpl_gtid/t/rpl_heartbeat_lock_leak.test:40
INSERT INTO t VALUES(12);
--#
-- source: suite/rpl_gtid/t/rpl_heartbeat_log_pos_4gb.test:59
CREATE TABLE t (a LONGBLOB);
--#
-- source: suite/rpl_gtid/t/rpl_heartbeat_log_pos_4gb.test:89
INSERT INTO t VALUES ('Hi!');
--#
-- source: suite/rpl_gtid/t/rpl_invalid_position_with_gtid_only.test:124
INSERT INTO t VALUES(2);
--#
-- source: suite/rpl_gtid/t/rpl_low_slave_net_time_out.test:41
CREATE TABLE t1(i INT) engine=innodb;
--#
-- source: suite/rpl_gtid/t/rpl_mta_commit_order_gtid_update_nobinlog.test:73
CREATE TABLE source_writes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  pad VARCHAR(64)
) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_mta_commit_order_gtid_update_nobinlog.test:77
CREATE TABLE replica_writes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  pad VARCHAR(64)
) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_mta_commit_order_gtid_update_nobinlog.test:82
CREATE TABLE checksum_test.table_checksums (
  table_name VARCHAR(64) NOT NULL,
  chunk INT NOT NULL,
  row_count INT,
  row_crc VARCHAR(40),
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (table_name, chunk)
) ENGINE=InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_mta_commit_order_gtid_update_nobinlog.test:152
DROP TABLE source_writes;
--#
-- source: suite/rpl_gtid/t/rpl_mta_commit_order_gtid_update_nobinlog.test:153
DROP TABLE replica_writes;
--#
-- source: suite/rpl_gtid/t/rpl_mta_require_row_format_filters.test:95
CREATE TABLE test.t1 (c1 INT PRIMARY KEY);
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_crash_nobinlog.test:85
CREATE TABLE t1 (c1 INT PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_mts_replica_preserve_commit_order_crash_nobinlog.test:86
CREATE TABLE t2 (c1 INT PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/rpl_gtid/t/rpl_mts_until.test:17
CREATE TABLE db1.t1(c1 INT PRIMARY KEY, c2 CHAR(20));
--#
-- source: suite/rpl_gtid/t/rpl_mts_until.test:18
CREATE TABLE db2.t1(c1 INT PRIMARY KEY, c2 CHAR(20));
--#
-- source: suite/rpl_gtid/t/rpl_mts_until.test:19
CREATE TABLE db3.t1(c1 INT PRIMARY KEY, c2 CHAR(20));
--#
-- source: suite/rpl_gtid/t/rpl_mts_until.test:21
CREATE VIEW db1.v1 AS SELECT * FROM db1.t1 WHERE c1 <= 4;
--#
-- source: suite/rpl_gtid/t/rpl_mts_xa_retry.test:48
INSERT INTO t1 SET a = 10, b = 11;
--#
-- source: suite/rpl_gtid/t/rpl_mts_xa_retry.test:52
INSERT INTO t1 SET a = 22, b = 22;
--#
-- source: suite/rpl_gtid/t/rpl_mts_xa_retry.test:54
INSERT INTO t1 SET a = 10, b = 1;
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_mtr_includes.test:126
DELETE FROM t1 WHERE c1 = 4;
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_timestamps.test:39
CREATE TABLE db1.t1(a int);
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_timestamps.test:41
UPDATE db1.t1 SET a=2;
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_timestamps.test:42
DELETE FROM db1.t1 WHERE a=1;
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_timestamps.test:55
CREATE TABLE db2.t2(a int);
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_timestamps.test:56
INSERT INTO db2.t2 VALUES(1);
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_timestamps.test:57
UPDATE db2.t2 SET a=2;
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_timestamps.test:58
DELETE FROM db2.t2 WHERE a=1;
--#
-- source: suite/rpl_gtid/t/rpl_multi_source_timestamps.test:59
DROP TABLE db2.t2;
--#
-- source: suite/rpl_gtid/t/rpl_mysqlbinlog_gtid_on.test:83
INSERT INTO t1 VALUES (NULL)  ;
--#
-- source: suite/rpl_gtid/t/rpl_ps_worker_start_slave.test:40
CREATE TABLE t1 (a INT UNIQUE);
--#
-- source: suite/rpl_gtid/t/rpl_relay_log_space_limit_half_logged_transaction.test:38
CREATE TABLE t1 (c1 INT UNSIGNED PRIMARY KEY NOT NULL AUTO_INCREMENT, c2 LONGTEXT);
--#
-- source: suite/rpl_gtid/t/rpl_relay_log_space_limit_half_logged_transaction.test:52
INSERT INTO test.t1 (c2) VALUES (REPEAT('a', 1000000));
--#
-- source: suite/rpl_gtid/t/rpl_relay_log_space_limit_half_logged_transaction.test:53
INSERT INTO test.t1 (c2) VALUES (REPEAT('b', 1000000));
--#
-- source: suite/rpl_gtid/t/rpl_relay_log_space_limit_half_logged_transaction.test:82
INSERT INTO test.t1 (c2) VALUES (REPEAT('c', 1200000));
--#
-- source: suite/rpl_gtid/t/rpl_reset_master_kill.test:24
CREATE TABLE t1(c1 int);
--#
-- source: suite/rpl_gtid/t/rpl_source_pos_wait_after_startup.test:34
Insert into t1 values(1);
--#
-- source: suite/rpl_gtid/t/rpl_source_pos_wait_with_gtid_only.test:114
CREATE TABLE query_result(res INT);
--#
-- source: suite/rpl_gtid/t/rpl_source_pos_wait_with_gtid_only.test:124
INSERT INTO t VALUES(3);
--#
-- source: suite/rpl_gtid/t/rpl_source_pos_wait_with_gtid_only.test:158
DROP TABLE query_result;
--#
-- source: suite/rpl_gtid/t/rpl_sql_delay_multi_source.test:98
UPDATE t2 SET a=2;
--#
-- source: suite/rpl_gtid/t/rpl_start_replica_until_pos_with_gtid_only.test:88
INSERT INTO t VALUES(4);
--#
-- source: suite/rpl_gtid/t/rpl_start_replica_until_pos_with_gtid_only.test:129
INSERT INTO t VALUES(6);
--#
-- source: suite/rpl_gtid/t/rpl_start_replica_until_pos_with_gtid_only.test:150
INSERT INTO t VALUES(7);
--#
-- source: suite/rpl_gtid/t/rpl_start_replica_until_pos_with_gtid_only.test:155
INSERT INTO t VALUES(8);
--#
-- source: suite/rpl_gtid/t/rpl_statement_create_drop_temporary_in_transaction.test:53
CREATE TEMPORARY TABLE temp1 (i INT);
--#
-- source: suite/rpl_gtid/t/rpl_statement_create_drop_temporary_in_transaction.test:125
CREATE PROCEDURE sp1 ()
BEGIN
  CREATE TEMPORARY TABLE temp1 (i INT);
END//
delimiter ;//

delimiter;
--#
-- source: suite/rpl_gtid/t/rpl_statement_create_drop_temporary_in_transaction.test:132
CREATE PROCEDURE sp2 ()
BEGIN
  DROP TEMPORARY TABLE temp1;
END//
delimiter ;//

delimiter;
--#
-- source: suite/rpl_gtid/t/rpl_statement_create_drop_temporary_in_transaction.test:139
CREATE PROCEDURE sp3 ()
BEGIN
  INSERT INTO t1 VALUES (9);
  CREATE TEMPORARY TABLE temp1 (i INT);
END//
delimiter ;//

delimiter;
--#
-- source: suite/rpl_gtid/t/rpl_stm_drop_temporary_table_in_function.test:30
CREATE FUNCTION create_temp_table() RETURNS INT DETERMINISTIC
BEGIN
CREATE TEMPORARY TABLE temp1 (i INT);
return 1;
END//
delimiter ;//

delimiter;
--#
-- source: suite/rpl_gtid/t/rpl_tablespace.test:24
CREATE TABLE t1 (a INT PRIMARY KEY) ENGINE=INNODB;
--#
-- source: suite/rpl_gtid/t/rpl_transaction_ctx_service.test:192
INSERT t1 VALUES(3);
--#
-- source: suite/rpl_gtid/t/rpl_transaction_ctx_service.test:195
INSERT t1 VALUES(4);
--#
-- source: suite/rpl_gtid/t/rpl_verify_delay_time.test:28
CREATE TABLE t1 (a varchar(50));
--#
-- source: suite/rpl_gtid/t/rpl_wait_for_executed_gtid_set.test:150
CREATE TABLE dummy(a INT);
--#
-- source: suite/rpl_gtid/t/rpl_xa_commit_fail_preceding_trx.test:147
SELECT count(*) = 2
    FROM performance_schema.threads
    WHERE PROCESSLIST_STATE="Waiting for preceding transaction to commit";
--#
-- source: suite/rpl_gtid/t/utf8alias.test:14
CREATE TABLE t1(
  a CHAR(42) CHARACTER SET UTF8,
  b CHAR(42) CHARACTER SET UTF8
  GENERATED ALWAYS AS (regexp_like(a, _UTF8'^[a-z0-9-]+$')) VIRTUAL
  );
--#
-- source: suite/rpl_gtid/t/utf8alias.test:46
CREATE TABLE t2(
  a CHAR(42) CHARACTER SET UTF8,
  b CHAR(42) CHARACTER SET UTF8
  GENERATED ALWAYS AS (regexp_like(a, _UTF8'^[a-z0-9-]+$')) VIRTUAL
  );
--#
-- source: suite/rpl_ndb/t/rpl_ndb_compressed_binlog.test:24
CREATE TABLE t1 ( a int primary key, b varchar(32)) ENGINE = NDB;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_compressed_binlog.test:25
INSERT INTO t1 VALUES (1, "Row 1"), (2, "Row 2"), (3, "Row 3");
--#
-- source: suite/rpl_ndb/t/rpl_ndb_gcol_write_row_event_consistency.test:75
INSERT INTO t (id, name) VALUES (1, "Scott Summers"), (2, "Ororo Munroe"), (3, "Remy LeBeau"), (4, "James Howlett"), (5, "Jean Grey");
--#
-- source: suite/rpl_ndb/t/rpl_ndb_gcol_write_row_event_consistency.test:76
SELECT CONCAT(welcome, ". Your ", description, ".") FROM t ORDER BY id;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_gcol_write_row_event_consistency.test:89
UPDATE t SET nick= "cycl0ps" WHERE id = 1;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_gcol_write_row_event_consistency.test:90
UPDATE t SET nick= "st0rm" WHERE id = 2;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_gcol_write_row_event_consistency.test:91
UPDATE t SET nick= "gamb1t" WHERE id = 3;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_gcol_write_row_event_consistency.test:92
UPDATE t SET nick= "l0gan" WHERE id = 4;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_gcol_write_row_event_consistency.test:93
UPDATE t SET nick= "f3nix" WHERE id = 5;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_gcol_write_row_event_consistency.test:108
INSERT INTO t (id, name, nick, state) VALUES (6, "Anna Marie", "r0gu3", 1), (7, "Alex Summers", "hav0k", 2), (8, "Warren Worthington", "ang3l", 1), (9, "Lorna Dane", "p0lar1s", 1);
--#
-- source: suite/rpl_ndb/t/rpl_ndb_multi_update2_innodb.test:18
UPDATE t1, (SELECT 3 as b) AS x SET t1.a = x.b;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_typeconv_all.test:14
CREATE TABLE type_conversions (
       TestNo INT AUTO_INCREMENT PRIMARY KEY,
       Source TEXT,
       Target TEXT,
       Flags TEXT,
       On_Master TEXT,
       On_Slave TEXT,
       Expected TEXT,
       Compare INT,
       Error TEXT);
--#
-- source: suite/rpl_ndb/t/rpl_ndb_typeconv_all.test:25
SELECT @@global.replica_type_conversions;
--#
-- source: suite/rpl_ndb/t/rpl_ndb_typeconv_all.test:46
DROP TABLE type_conversions;
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:21
CREATE TABLE t_innodb (id INTEGER) engine= Innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:58
INSERT INTO t_innodb VALUES (1), (2), (3);
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:60
ALTER TABLE mysql.slave_relay_log_info DROP COLUMN Number_of_workers;
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:81
UPDATE mysql.slave_relay_log_info SET Number_of_workers= 0;
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:152
ALTER TABLE mysql.slave_master_info DROP COLUMN Enabled_auto_position;
--#
-- source: suite/rpl_nogtid/t/rpl_alter_repository.test:175
UPDATE mysql.slave_master_info SET Enabled_auto_position= 0;
--#
-- source: suite/rpl_nogtid/t/rpl_applier_metrics_with_backlog.test:61
INSERT INTO t1 (a) VALUES(0);
--#
-- source: suite/rpl_nogtid/t/rpl_applier_metrics_with_backlog.test:62
INSERT INTO t2 (a) VALUES(0);
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions.test:257
CHANGE REPLICATION SOURCE TO ASSIGN_GTIDS_TO_ANONYMOUS_TRANSACTIONS = ON;
--#
-- source: suite/rpl_nogtid/t/rpl_assign_gtids_to_anonymous_transactions_concurrent_channels.test:128
SET @@session.sql_log_bin = 0;
  DROP PROCEDURE workload;
  DROP TABLE t;
  SET @@session.sql_log_bin = 1;
--#
-- source: suite/rpl_nogtid/t/rpl_begin_commit_rollback.test:41
CREATE TABLE replicate_do_db.t1 (a INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_nogtid/t/rpl_begin_commit_rollback.test:42
CREATE TABLE replicate_do_db.t2 (s CHAR(255)) ENGINE=MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:234
CREATE TABLE t_row (a VARCHAR(100)) ENGINE = INNODB;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:236
CREATE TABLE t_slave_stmt (a VARCHAR(100)) ENGINE = MYISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:237
CREATE TABLE t_autoinc (a INT KEY AUTO_INCREMENT) ENGINE = MYISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:238
CREATE TABLE t_double_autoinc (a INT KEY AUTO_INCREMENT) ENGINE = MYISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:251
DROP TABLE t_slave_stmt;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:252
CREATE TABLE t_slave_stmt (a INT) ENGINE = EXAMPLE;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:274
INSERT INTO t_stmt VALUES (1);
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:275
SELECT * FROM t_stmt  ;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:276
SELECT * FROM t_row  ;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:277
DROP TRIGGER trig_2;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:285
INSERT INTO t_slave_stmt VALUES (1);
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:293
SELECT * FROM t_slave_stmt  ;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:322
INSERT INTO t_stmt VALUES (UUID());
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:323
SELECT * FROM t_stmt;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:329
INSERT INTO t_double_autoinc SELECT CONCAT(UUID(), @@hostname, NULL) FROM mysql.general_log LIMIT 1;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:330
SELECT * FROM t_double_autoinc;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:347
INSERT INTO t_row VALUES (1);
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:352
INSERT INTO test.t_row VALUES (1);
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:356
DELETE FROM test.t_row;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:398
INSERT INTO t VALUES (COALESCE(1, UUID()));
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:404
INSERT INTO test.t VALUES (COALESCE(1, UUID()));
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:431
DROP TRIGGER trig_autoinc;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:432
DROP TRIGGER trig_double_autoinc;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_format_errors.test:433
DROP TABLE t, t_row, t_stmt, t_slave_stmt, t_autoinc, t_double_autoinc;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_gcommit_options.test:20
CREATE TABLE t (a INT NOT NULL, b VARCHAR(200), c TEXT, d DATETIME NOT NULL, e BIGINT NOT NULL, KEY(d,e)) ENGINE=InnoDB;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_gcommit_options.test:48
SELECT COUNT(a) FROM t;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_invalid_event.test:4
CREATE TABLE t1(c1 VARCHAR(10240)) ENGINE = INNODB;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_json.test:23
CREATE TABLE tab1 (json_col1 JSON);
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_json.test:24
INSERT INTO tab1 (json_col1) VALUES ('{"key": "value", "key2": [1, 2, 3]}');
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_json.test:25
SELECT json_col1 FROM tab1;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_json.test:29
UPDATE tab1 SET json_col1 = JSON_SET(json_col1, '$.key3', 'abc');
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_json.test:34
UPDATE tab1 SET json_col1 = NULL;
--#
-- source: suite/rpl_nogtid/t/rpl_binlog_json.test:39
UPDATE tab1 SET json_col1 = '[ 1, { "k" : "v" } ]' WHERE json_col1 IS NULL;
--#
-- source: suite/rpl_nogtid/t/rpl_bug58546.test:21
CREATE TABLE t1 (c1 INT KEY, c2 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_nogtid/t/rpl_bug58546.test:39
UPDATE t1 SET c2 = 2 WHERE c1 = 1;
--#
-- source: suite/rpl_nogtid/t/rpl_bug58546.test:45
UPDATE t1 SET c2 = 3 WHERE c1 = 1;
--#
-- source: suite/rpl_nogtid/t/rpl_checksum.test:201
create table t3 (a int, b char(5));
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:41
CREATE TABLE t2 (a INT NOT NULL AUTO_INCREMENT, b VARCHAR(100), c INT NOT NULL, PRIMARY KEY(a)) ENGINE=InnoDB;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:66
INSERT INTO t2(b,c) VALUES('A',1);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:68
INSERT INTO t2(b,c) VALUES('B',1);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:70
INSERT INTO t2(b,c) VALUES('C',1);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:72
INSERT INTO t2(b,c) VALUES('D',1);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:85
SELECT 'Master A',b,COUNT(*) FROM t2 WHERE c = 1 GROUP BY b ORDER BY b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:87
SELECT 'Master B',b,COUNT(*) FROM t2 WHERE c = 1 GROUP BY b ORDER BY b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:89
SELECT 'Master C',b,COUNT(*) FROM t2 WHERE c = 1 GROUP BY b ORDER BY b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:91
SELECT 'Master D',b,COUNT(*) FROM t2 WHERE c = 1 GROUP BY b ORDER BY b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:106
INSERT INTO t2(b,c) VALUES('A',2);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:108
INSERT INTO t2(b,c) VALUES('B',2);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:110
INSERT INTO t2(b,c) VALUES('C',2);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:112
INSERT INTO t2(b,c) VALUES('D',2);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:125
SELECT 'Master A',b,COUNT(*) FROM t2 WHERE c = 2 GROUP BY b ORDER BY b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:127
SELECT 'Master B',b,COUNT(*) FROM t2 WHERE c = 2 GROUP BY b ORDER BY b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:129
SELECT 'Master C',b,COUNT(*) FROM t2 WHERE c = 2 GROUP BY b ORDER BY b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts.test:131
SELECT 'Master D',b,COUNT(*) FROM t2 WHERE c = 2 GROUP BY b ORDER BY b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:43
CREATE TABLE t1 (a INT NOT NULL AUTO_INCREMENT, b VARCHAR(100), c INT NOT NULL, PRIMARY KEY(a)) ENGINE=MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:62
INSERT INTO t1(b,c) VALUES('A',1);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:64
INSERT INTO t1(b,c) VALUES('B',1);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:66
INSERT INTO t1(b,c) VALUES('C',1);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:68
INSERT INTO t1(b,c) VALUES('D',1);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:73
SELECT 'Master A',a,b FROM t1 WHERE c = 1 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:75
SELECT 'Master B',a,b FROM t1 WHERE c = 1 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:77
SELECT 'Master C',a,b FROM t1 WHERE c = 1 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:79
SELECT 'Master D',a,b FROM t1 WHERE c = 1 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:99
INSERT INTO t1 VALUES(6,'C',2);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:107
INSERT INTO t1(b,c) VALUES('B',2);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:119
INSERT INTO t1(b,c) VALUES('A',2);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:122
INSERT INTO t1(b,c) VALUES('D',2);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:135
SELECT 'Master A',a,b FROM t1 WHERE c = 2 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:137
SELECT 'Master B',a,b FROM t1 WHERE c = 2 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:139
SELECT 'Master C',a,b FROM t1 WHERE c = 2 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:141
SELECT 'Master D',a,b FROM t1 WHERE c = 2 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:180
INSERT INTO t1(b,c) VALUES('A',3);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:182
INSERT INTO t1(b,c) VALUES('B',3);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:184
INSERT INTO t1(b,c) VALUES('D',3);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:191
SELECT 'Master A',a,b FROM t1 WHERE c = 3 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:193
SELECT 'Master B',a,b FROM t1 WHERE c = 3 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:195
SELECT 'Master C',a,b FROM t1 WHERE c = 3 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:197
SELECT 'Master D',a,b FROM t1 WHERE c = 3 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:209
DELETE FROM t1 WHERE a = 6;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:232
SELECT 'Master A',a,b FROM t1 WHERE c IN (2,3) ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:234
SELECT 'Master B',a,b FROM t1 WHERE c IN (2,3) ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:236
SELECT 'Master C',a,b FROM t1 WHERE c IN (2,3) ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:238
SELECT 'Master D',a,b FROM t1 WHERE c IN (2,3) ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:244
INSERT INTO t1(b,c) VALUES('A',4);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:246
INSERT INTO t1(b,c) VALUES('B',4);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:248
INSERT INTO t1(b,c) VALUES('C',4);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:250
INSERT INTO t1(b,c) VALUES('D',4);
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:256
SELECT 'Master A',a,b FROM t1 WHERE c = 4 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:258
SELECT 'Master B',a,b FROM t1 WHERE c = 4 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:260
SELECT 'Master C',a,b FROM t1 WHERE c = 4 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_circular_for_4_hosts_myisam.test:262
SELECT 'Master D',a,b FROM t1 WHERE c = 4 ORDER BY a,b;
--#
-- source: suite/rpl_nogtid/t/rpl_concurrency_error.test:34
CREATE TABLE t (i INT, PRIMARY KEY(i), f CHAR(8)) engine = Innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_concurrency_error.test:35
CREATE TABLE n (d DATETIME, f CHAR(32)) engine = MyIsam;
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:39
CREATE TABLE IF NOT EXISTS t(c1 int);
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:40
CREATE TABLE IF NOT EXISTS t1 LIKE t;
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:41
CREATE TABLE IF NOT EXISTS t2 SELECT * FROM t;
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:93
CREATE TABLE t3(c1 INTEGER);
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:94
INSERT INTO t3 VALUES(33);
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:97
CREATE TEMPORARY TABLE t2(c1 INTEGER);
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:168
CREATE VIEW v1 AS SELECT 1 as a;
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:170
CREATE TABLE IF NOT EXISTS v1 SELECT 2 as a;
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:185
CREATE TEMPORARY TABLE t1 (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_create_if_not_exists.test:186
CREATE TABLE IF NOT EXISTS t2 LIKE t1;
--#
-- source: suite/rpl_nogtid/t/rpl_create_tmp_table_if_not_exists.test:32
CREATE TEMPORARY TABLE IF NOT EXISTS tmp(c1 int);
--#
-- source: suite/rpl_nogtid/t/rpl_create_tmp_table_if_not_exists.test:34
CREATE TEMPORARY TABLE IF NOT EXISTS tmp1 LIKE tmp;
--#
-- source: suite/rpl_nogtid/t/rpl_create_tmp_table_if_not_exists.test:36
CREATE TEMPORARY TABLE IF NOT EXISTS tmp2 SELECT * FROM tmp;
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:16
delete from mysql.user where user=_binary'rpl_do_grant';
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:17
delete from mysql.db where user=_binary'rpl_do_grant';
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:38
select authentication_string<>_binary'' from mysql.user where user=_binary'rpl_do_grant';
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:44
update mysql.user set authentication_string='' where user='rpl_do_grant';
--#
-- source: suite/rpl_nogtid/t/rpl_do_grant.test:46
select authentication_string<>'' from mysql.user where user='rpl_do_grant';
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:67
CREATE TABLE t1 (id int, a int);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:68
CREATE TABLE t2 (id int, b int);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:69
CREATE TABLE t3 (id int, c int);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:72
CREATE TABLE t4 (id int, d int);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:73
CREATE TABLE t5 (id int, e int);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:74
CREATE TABLE t6 (id int, f int);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:77
CREATE TABLE t7 (id int, g int);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:78
CREATE TABLE t8 (id int, h int);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:79
CREATE TABLE t9 (id int, i int);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:82
INSERT INTO t2 VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:83
INSERT INTO t3 VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:85
INSERT INTO t4 VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:86
INSERT INTO t5 VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:87
INSERT INTO t6 VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:89
INSERT INTO t7 VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:90
INSERT INTO t8 VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:91
INSERT INTO t9 VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:105
UPDATE t7 LEFT JOIN t4 ON (t4.id=t7.id) SET d=0, g=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:106
UPDATE t7 LEFT JOIN (t4, t5, t6) ON (t7.id=t4.id and t7.id=t5.id and t7.id=t6.id) SET d=0, e=0, f=0, g=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:107
UPDATE t4 LEFT JOIN (t7, t8, t9) ON (t4.id=t7.id and t4.id=t8.id and t4.id=t9.id) SET d=0, g=0, h=0, i=0 where t4.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:108
UPDATE t7 LEFT JOIN (t8, t9) ON (t7.id=t8.id and t7.id=t9.id) SET g=0, h=0, i=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:114
UPDATE t1 LEFT JOIN t4 ON (t1.id=t4.id) SET d=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:115
UPDATE t1 LEFT JOIN t7 ON (t1.id=t7.id) SET g=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:116
UPDATE t1 LEFT JOIN (t4, t5, t6) ON (t1.id=t4.id and t1.id=t5.id and t1.id=t6.id) SET d=0, e=0, f=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:117
UPDATE t1 LEFT JOIN (t4, t5, t8) ON (t1.id=t4.id and t1.id=t5.id and t1.id=t8.id) SET d=0, e=0, h=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:118
UPDATE t1 LEFT JOIN (t7, t8, t5) ON (t1.id=t7.id and t1.id=t8.id and t1.id=t5.id) SET g=0, h=0, e=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:119
UPDATE t1 LEFT JOIN (t2, t3, t5) ON (t1.id=t2.id and t1.id=t3.id and t1.id=t5.id) SET e=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:125
UPDATE t4 LEFT JOIN t1 ON (t1.id=t4.id) SET a=0, d=0 where t4.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:126
UPDATE t4 LEFT JOIN (t1, t7) ON (t4.id=t1.id and t7.id=t4.id) SET a = 0, d=0, g=0 where t4.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:127
UPDATE t4 LEFT JOIN (t1, t2, t3) ON (t1.id=t4.id and t2.id=t4.id and t3.id=t4.id) SET a=0, b=0, c=0, d=0 where t4.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:128
UPDATE t4 LEFT JOIN (t1, t2, t5) ON (t1.id=t4.id and t2.id=t4.id and t5.id=t4.id) SET a=0, b=0, e=0, d=0 where t4.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:129
UPDATE t4 LEFT JOIN (t1, t6, t7) ON (t4.id=t1.id and t4.id=t6.id and t4.id=t7.id) SET a=0, d=0, f=0, g=0 where t4.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:130
UPDATE t7 LEFT JOIN (t4, t1, t2) ON (t7.id=t4.id and t7.id=t1.id and t7.id=t2.id) SET a=0, b=0, d=0, g=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:131
UPDATE t7 LEFT JOIN (t8, t4, t1) ON (t7.id=t8.id and t7.id=t4.id and t7.id=t1.id) SET a=0, d=0, g=0, h=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:149
UPDATE t1 LEFT JOIN t4 ON (t1.id=t4.id) SET a=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:152
UPDATE t1 LEFT JOIN (t4, t7) ON (t1.id=t4.id and t1.id=t7.id) SET a=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:155
UPDATE t1 LEFT JOIN (t2, t4, t7) ON (t1.id=t2.id and t1.id=t4.id and t1.id=t7.id) SET a=0, b=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:158
UPDATE t1 LEFT JOIN (t2, t3, t7) ON (t1.id=t2.id and t1.id=t3.id and t1.id=t7.id) SET a=0, b=0, c=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:165
UPDATE t1 LEFT JOIN t7 ON (t1.id=t7.id) SET a=0, g=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:168
UPDATE t7 LEFT JOIN t1 ON (t1.id=t7.id) SET a=0, g=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:171
UPDATE t1 LEFT JOIN (t4, t5, t7) ON (t1.id=t4.id and t1.id=t5.id and t1.id=t7.id) SET a=0, g=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:174
UPDATE t1 LEFT JOIN (t4, t7, t8) ON (t1.id=t4.id and t1.id=t7.id and t1.id=t8.id) SET a=0, g=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:177
UPDATE t1 LEFT JOIN (t7, t8, t9) ON (t1.id=t7.id and t1.id=t8.id and t1.id=t9.id) SET a=0, g=0, h=0, i=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:180
UPDATE t7 LEFT JOIN (t1, t2, t3) ON (t7.id=t1.id and t7.id=t2.id and t7.id=t3.id) SET g=0, a=0, b=0, c=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:183
UPDATE t7 LEFT JOIN (t4, t5, t3) ON (t7.id=t4.id and t7.id=t5.id and t7.id=t3.id) SET g=0, c=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:186
UPDATE t7 LEFT JOIN (t8, t9, t3) ON (t7.id=t8.id and t7.id=t9.id and t7.id=t3.id) SET g=0, h=0, i=0, c=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:192
UPDATE t1 LEFT JOIN t4 ON (t1.id=t4.id) SET a=0, d=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:195
UPDATE t1 LEFT JOIN (t4, t5, t6) ON (t1.id=t4.id and t1.id=t5.id and t1.id=t6.id) SET a=0, d=0, e=0, f=0 where t1.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:198
UPDATE t4 LEFT JOIN (t1, t5, t6) ON (t4.id=t1.id and t4.id=t5.id and t4.id=t6.id) SET a=0, e=0, f=0 where t4.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_dynamic.test:201
UPDATE t7 LEFT JOIN (t1, t4, t2) ON (t7.id=t1.id and t7.id=t4.id and t7.id=t2.id) SET a=0, b=0, d=0, g=0 where t7.id=1;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:215
CREATE TABLE test.t5 (a INT AUTO_INCREMENT PRIMARY KEY, b DECIMAL(20,20), c INT);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:223
CREATE TABLE test.t_slave (a INT AUTO_INCREMENT PRIMARY KEY, b DECIMAL(20,20), c INT);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:231
INSERT INTO t5 VALUES (NULL, RAND(), @c);
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:232
SELECT b into @b FROM test.t5;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:234
UPDATE test.t1 SET a=2;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:239
SELECT a AS 'ONE' into @a FROM test.t_slave;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:240
SELECT c AS 'NULL' into @c FROM test.t_slave;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:248
SELECT * FROM test.t_slave;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:252
SELECT b into @b FROM test.t_slave;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:261
drop table test.t5;
--#
-- source: suite/rpl_nogtid/t/rpl_filter_tables_not_exist.test:265
drop table test.t_slave;
--#
-- source: suite/rpl_nogtid/t/rpl_gipk_cross_version_schema_changes.test:49
CREATE TABLE t1 (c1 BIGINT, c2 TEXT);
--#
-- source: suite/rpl_nogtid/t/rpl_gipk_cross_version_schema_changes.test:161
Replica SQL for channel .*: Worker .* failed executing transaction .* at .* end_log_pos .* Failed to apply row event with 1 columns,
Replica SQL for channel .*: Worker .* failed executing transaction .* at .* end_log_pos .* Failed to apply row event with 4 columns
Replica SQL for channel .*: Worker .* failed executing transaction .* at .* end_log_pos .* Column 3 .* of table 'test.t1' cannot be converted from type
The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state
Replica SQL for channel .*: Failed to apply row event with 1 columns, originating from a server of version 8.0.28
Replica SQL for channel .*: Failed to apply row event with 4 columns, originating from a server of version unknown
Replica SQL for channel .*: Column 3 .* of table 'test.t1' cannot be converted from type
;
--#
-- source: suite/rpl_nogtid/t/rpl_grant.test:14
SELECT user, host FROM mysql.user WHERE user like 'dummy%';
--#
-- source: suite/rpl_nogtid/t/rpl_grant.test:15
SELECT COUNT(*) FROM mysql.user WHERE user like 'dummy%';
--#
-- source: suite/rpl_nogtid/t/rpl_grant.test:18
SELECT user,host FROM mysql.user WHERE user like 'dummy%';
--#
-- source: suite/rpl_nogtid/t/rpl_grant.test:60
CREATE TABLE t1 ( c1 INT, c2 INT, c3 INT );
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:448
INSERT INTO t5 VALUES(2);
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:529
CREATE TABLE t6(a int);
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:538
INSERT INTO t6 VALUES(2);
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:632
CREATE TABLE t7(a int);
--#
-- source: suite/rpl_nogtid/t/rpl_gtid_mode.test:640
INSERT INTO t7 values (1);
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:20
CREATE TABLE test.t4 (a int);
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:24
UPDATE test.t4 NATURAL JOIN test.t1 SET t1.a=5;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:48
create table test.t4(a int);
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:69
create table mysqltest2.t2 (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:75
insert ignore into mysql.user (user, host) values ("mysqltest5", "somehost");
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:142
drop table t1, mysqltest2.t2;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:145
delete from mysql.user where user like "mysqltest%";
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:146
delete from mysql.db where user like "mysqltest%";
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:151
delete from mysql.columns_priv where user like "mysqltest%";
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:158
delete from mysql.tables_priv where user like "mysqltest%";
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:173
CREATE TABLE t5 (
 word varchar(50) COLLATE utf8mb3_unicode_ci NOT NULL default ''
) DEFAULT CHARSET=utf8mb3 COLLATE utf8mb3_unicode_ci;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:177
CREATE TEMPORARY TABLE tmptbl504451f4258$1 (id INT NOT NULL) ENGINE=MEMORY;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:179
SELECT HEX(word) FROM t5;
--#
-- source: suite/rpl_nogtid/t/rpl_ignore_table.test:185
SELECT * FROM tmptbl504451f4258$1;
--#
-- source: suite/rpl_nogtid/t/rpl_insert_priv_check_partial_revoke.test:44
CREATE TABLE t(c INT);
--#
-- source: suite/rpl_nogtid/t/rpl_invoked_features.test:30
DROP VIEW IF EXISTS v11;
--#
-- source: suite/rpl_nogtid/t/rpl_invoked_features.test:31
DROP TABLE IF EXISTS t11,t12,t13;
--#
-- source: suite/rpl_nogtid/t/rpl_invoked_features_myisam.test:48
INSERT INTO t1 VALUES (1,1,'1');
--#
-- source: suite/rpl_nogtid/t/rpl_invoked_features_myisam.test:50
INSERT INTO t1 VALUES (2,2,UUID());
--#
-- source: suite/rpl_nogtid/t/rpl_invoked_features_myisam.test:53
INSERT INTO t2 VALUES (1,1,'1');
--#
-- source: suite/rpl_nogtid/t/rpl_invoked_features_myisam.test:55
INSERT INTO t2 VALUES (2,2,UUID());
--#
-- source: suite/rpl_nogtid/t/rpl_load_query_priv_check.test:81
CREATE TABLE t1(word CHAR(20) NOT NULL);
--#
-- source: suite/rpl_nogtid/t/rpl_load_query_priv_check.test:130
CREATE TABLE t1 (c1 INT NOT NULL, PRIMARY KEY (c1)) ENGINE = MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_loaddatalocal.test:107
SELECT @@SESSION.sql_mode INTO @old_mode;
--#
-- source: suite/rpl_nogtid/t/rpl_loaddatalocal.test:171
SELECT 'Master', COUNT(*) FROM t1;
--#
-- source: suite/rpl_nogtid/t/rpl_loaddatalocal.test:175
SELECT 'Slave', COUNT(*) FROM t1;
--#
-- source: suite/rpl_nogtid/t/rpl_loaddatalocal.test:202
CREATE TABLE t2(f1 INT, f2 TIMESTAMP);
--#
-- source: suite/rpl_nogtid/t/rpl_loaddatalocal.test:204
INSERT INTO t2 VALUES(1, '2011-03-22 21:01:28');
--#
-- source: suite/rpl_nogtid/t/rpl_loaddatalocal.test:205
INSERT INTO t2 VALUES(2, '2011-03-21 21:01:28');
--#
-- source: suite/rpl_nogtid/t/rpl_loaddatalocal.test:206
INSERT INTO t2 VALUES(3, '2011-03-20 21:01:28');
--#
-- source: suite/rpl_nogtid/t/rpl_loaddatalocal.test:210
CREATE VIEW v1 AS SELECT * FROM t2
  WHERE f1 IN (SELECT f1 FROM t3 WHERE (t3.f2 IS NULL));
--#
-- source: suite/rpl_nogtid/t/rpl_log_pos.test:34
create table if not exists t1 (n int);
--#
-- source: suite/rpl_nogtid/t/rpl_log_pos.test:44
select * from t1 ORDER BY n;
--#
-- source: suite/rpl_nogtid/t/rpl_manual_change_index_file.test:96
CREATE TABLE t3(c1 INT);
--#
-- source: suite/rpl_nogtid/t/rpl_manual_change_index_file.test:98
CREATE TABLE t4(c1 INT);
--#
-- source: suite/rpl_nogtid/t/rpl_manual_change_index_file.test:129
CREATE TABLE t2(c1 int);
--#
-- source: suite/rpl_nogtid/t/rpl_misc_functions.test:10
create table t1(id int, i int, r1 int, r2 int, p varchar(100));
--#
-- source: suite/rpl_nogtid/t/rpl_misc_functions.test:11
insert into t1 values(1, connection_id(), 0, 0, "");
--#
-- source: suite/rpl_nogtid/t/rpl_misc_functions.test:14
insert into t1 values(2, 0, rand()*1000, rand()*1000, "");
--#
-- source: suite/rpl_nogtid/t/rpl_misc_functions.test:18
insert into t1 values(6, 0, rand(), rand(), "");
--#
-- source: suite/rpl_nogtid/t/rpl_misc_functions.test:19
delete from t1 where id=6;
--#
-- source: suite/rpl_nogtid/t/rpl_misc_functions.test:24
create temporary table t2 like t1;
--#
-- source: suite/rpl_nogtid/t/rpl_misc_functions.test:29
select * from t1, t2 where (t1.id=t2.id) and not(t1.i=t2.i and t1.r1=t2.r1 and t1.r2=t2.r2 and t1.p=t2.p);
--#
-- source: suite/rpl_nogtid/t/rpl_misc_functions.test:45
CREATE TABLE t1 (id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  col_a DOUBLE DEFAULT NULL);
--#
-- source: suite/rpl_nogtid/t/rpl_mixed_ddl_dml.test:15
create table t1 (n int auto_increment primary key);
--#
-- source: suite/rpl_nogtid/t/rpl_mixed_ddl_dml.test:32
create table t2(id int auto_increment primary key, created datetime);
--#
-- source: suite/rpl_nogtid/t/rpl_mixed_ddl_dml.test:34
insert into t2 set created=now();
--#
-- source: suite/rpl_nogtid/t/rpl_mixed_ddl_dml.test:40
create temporary table t4 like t2;
--#
-- source: suite/rpl_nogtid/t/rpl_mixed_ddl_dml.test:41
create table t5 select * from t4;
--#
-- source: suite/rpl_nogtid/t/rpl_mixed_ddl_dml.test:54
drop table t2,t3,t5;
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:20
CREATE TABLE db_1.test_1 (id INTEGER) engine=Innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:21
CREATE TABLE db_2.test_1 (id INTEGER) engine=Innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:40
INSERT INTO db_1.test_1 VALUES(0);
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:46
INSERT INTO db_1.test_1 VALUES(1);
--#
-- source: suite/rpl_nogtid/t/rpl_mts_debug.test:49
INSERT INTO db_2.test_1 VALUES(1);
--#
-- source: suite/rpl_nogtid/t/rpl_mts_relay_log_recovery_on_error.test:71
DELETE FROM d2.t WHERE a=2;
--#
-- source: suite/rpl_nogtid/t/rpl_mts_relay_log_recovery_on_error.test:72
DELETE FROM d2.t WHERE a=3;
--#
-- source: suite/rpl_nogtid/t/rpl_mts_relay_log_recovery_on_error.test:73
DELETE FROM d1.t WHERE a=3;
--#
-- source: suite/rpl_nogtid/t/rpl_multi_update4.test:23
create table d1.t0 (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_multi_update4.test:29
insert into t2 select id + 3 from t1;
--#
-- source: suite/rpl_nogtid/t/rpl_multi_update4.test:31
update t1 join t2 using (id) set t1.id = 0;
--#
-- source: suite/rpl_nogtid/t/rpl_multi_update4.test:32
insert into d1.t0 values (0);
--#
-- source: suite/rpl_nogtid/t/rpl_multi_update4.test:38
select * from t0 where id=0;
--#
-- source: suite/rpl_nogtid/t/rpl_no_gtid_truncate_memory_table_after_start_server.test:46
CREATE TABLE t2(c1 INT) ENGINE = MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_no_gtid_truncate_memory_table_after_start_server.test:65
CREATE TABLE t3 SELECT * FROM mem_t1 UNION SELECT 10;
--#
-- source: suite/rpl_nogtid/t/rpl_no_gtid_truncate_memory_table_after_start_server.test:82
INSERT INTO t2 SELECT * FROM mem_t2 UNION SELECT 10;
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:17
CREATE TABLE v1 (i VARCHAR(36) DEFAULT (RAND()), j VARCHAR(36) DEFAULT (PI()));
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:18
INSERT INTO v1(i, j) VALUES ("a","b");
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:19
INSERT INTO v1 VALUES ("a","b");
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:20
INSERT INTO v1(i) VALUES ("a");
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:22
INSERT INTO v1(j) VALUES ("b");
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:25
DROP TABLE v1;
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:27
CREATE TABLE t1(
id INTEGER NOT NULL AUTO_INCREMENT,
token VARCHAR(255) DEFAULT (UUID()),
PRIMARY KEY (id),
KEY token (token)
);
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:38
CREATE TABLE t2 (i VARCHAR(36) DEFAULT (UUID()));
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:40
INSERT INTO t2(i) VALUES('MySQL');
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_mix_row_default_as_expr.test:49
ALTER TABLE t2 ADD COLUMN c char(36) DEFAULT (PI());
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_stmt_default_as_expr.test:61
create table t1 ( i double DEFAULT ( RAND() ) ) ;
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_stmt_default_as_expr.test:62
insert into t1 values (1),(2) ;
--#
-- source: suite/rpl_nogtid/t/rpl_nogtid_stmt_default_as_expr.test:64
update t1 set i = DEFAULT where i = 2 ;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:44
CREATE TABLE t3 (c1 INT) ENGINE=MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:45
CREATE TABLE t4 (c1 INT) ENGINE=BLACKHOLE;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:46
CREATE TEMPORARY TABLE t5 (c1 INT);
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:48
CREATE TABLE t7 (c1 INT NOT NULL) ENGINE=CSV;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:56
INSERT INTO t7 VALUES (1);
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:74
UPDATE t7 SET t7.c1 = 2;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:75
UPDATE t2 SET t2.c1 = 2;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:76
UPDATE t1 SET t1.c1 =2;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:80
UPDATE t7,t2 SET t7.c1=3, t2.c1=3;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:102
UPDATE t7, t2 SET t7.c1 = 4, t2.c1 =4;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:151
UPDATE t1, t4 SET t1.c1=2, t4.c1=2;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:163
UPDATE t1, t5 SET t1.c1=3, t5.c1=3;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:176
UPDATE t3 SET t3.c1=2;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:177
DELETE FROM t6;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:191
UPDATE t1 SET t1.c1=9;
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:192
UPDATE performance_schema.setup_actors
SET ENABLED = 'NO', HISTORY = 'NO' WHERE HOST = '%' AND USER = '%';
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:203
UPDATE performance_schema.setup_actors
SET ENABLED = 'YES', HISTORY = 'YES' WHERE HOST = '%' AND USER = '%';
--#
-- source: suite/rpl_nogtid/t/rpl_non_trans_mix_engine_warning.test:212
UPDATE t1,t2 SET t1.c1=100, t2.c1=100;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:26
CREATE TABLE d1.t1 (a int unique) ENGINE=INNODB;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:27
CREATE TABLE d2.t1 (a int unique) ENGINE=INNODB;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:29
INSERT INTO d1.t1 VALUES (1);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:39
INSERT INTO d1.t1 VALUES (3);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:41
INSERT INTO d1.t1 VALUES (5);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:64
INSERT INTO d1.t1 VALUES (13);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:68
INSERT INTO d1.t1 VALUES (6);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:69
INSERT INTO d2.t1 VALUES (7);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:75
INSERT INTO d2.t1 VALUES (8);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:80
INSERT INTO d2.t1 VALUES (9);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:115
SELECT @@global.relay_log_recovery as 'must be ON';
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:124
SELECT @@global.relay_log_recovery as 'must be OFF';
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_change_master.test:126
DELETE FROM d1.t1 WHERE a = 13;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_load_data.test:40
CREATE TABLE db1.tb1 (f1 int) ENGINE=MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_load_data.test:41
CREATE TABLE db2.tb2 (f1 int) ENGINE=InnoDB;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_load_data.test:47
SELECT COUNT(*) FROM db2.tb2;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:26
create view worker_proc_list as SELECT id  from Information_Schema.processlist
       where state like 'Waiting for an event from Coordinator';
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:28
create view coord_proc_list  as SELECT id from Information_Schema.processlist where state like 'Replica has read all relay log%';
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:44
select min(id) from worker_proc_list into @w_id;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:69
select id from coord_proc_list into @c_id;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:151
create table t2m (a int) engine=myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:152
insert into t2m values (1);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:159
update t1 set a=31 where a=3;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:160
insert into t1 values (5),(6),(7);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:161
update t1 set a=a+10;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:166
update t1 set a=20 where a=2;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:167
insert into t2m values (2);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:168
update t1 set a=30 where a=3;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:179
update t1 set a=21 where a=2;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:201
select max(a) + 1 from t1 into @a;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:202
insert into t1 set a=@a;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:269
drop table t2m;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:273
drop view worker_proc_list;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:274
drop view coord_proc_list;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:298
START REPLICA until sql_after_mts_gaps relay_log_file='dummy';
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:300
START REPLICA until sql_after_mts_gaps relay_log_pos=0;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:302
START REPLICA until sql_after_mts_gaps SOURCE_LOG_FILE='dummy';
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:304
START REPLICA until sql_after_mts_gaps SOURCE_LOG_POS=0;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:306
START REPLICA until sql_after_mts_gaps SQL_BEFORE_GTIDS='dummy';
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:318
create table d1.t1 (a int primary key) engine=innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:319
create table d2.t1 (a int primary key) engine=innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:320
create table d1.t2m (a int) engine=myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:321
insert into d1.t1 values (1),(2),(3);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:322
insert into d2.t1 values (1),(2),(3);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:323
insert into d1.t2m values (1);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:329
update d1.t1 set a=31 where a=3;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:330
insert into d1.t1 values (5),(6),(7);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:335
update d1.t1 set a=20 where a=2;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:336
insert into d1.t2m values (2);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:337
update d1.t1 set a=30 where a=3;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:338
insert into d1.t1 values (4);
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:343
delete from d2.t1;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:355
delete from d1.t1;
--#
-- source: suite/rpl_nogtid/t/rpl_parallel_start_stop.test:370
update d1.t1 set a=21 where a=2;
--#
-- source: suite/rpl_nogtid/t/rpl_partition_create_select.test:22
INSERT INTO store VALUES (5);
--#
-- source: suite/rpl_nogtid/t/rpl_partition_create_select.test:23
INSERT INTO store VALUES (12);
--#
-- source: suite/rpl_nogtid/t/rpl_partition_create_select.test:53
INSERT INTO emp values (3, 12);
--#
-- source: suite/rpl_nogtid/t/rpl_partition_create_select.test:59
INSERT INTO emp values (4, 6), (5, 13) ;
--#
-- source: suite/rpl_nogtid/t/rpl_partition_create_select.test:65
DROP TABLE store;
--#
-- source: suite/rpl_nogtid/t/rpl_perfschema_applier_status_by_worker.test:120
create table t(a int primary key);
--#
-- source: suite/rpl_nogtid/t/rpl_perfschema_applier_status_by_worker.test:142
select Last_Error_Message from performance_schema.replication_applier_status_by_worker;
--#
-- source: suite/rpl_nogtid/t/rpl_perfschema_applier_status_by_worker.test:245
create table d1.t1(a int);
--#
-- source: suite/rpl_nogtid/t/rpl_perfschema_applier_status_by_worker.test:246
insert into d1.t1 values(1);
--#
-- source: suite/rpl_nogtid/t/rpl_perfschema_applier_status_by_worker.test:258
SELECT worker_id from performance_schema.replication_applier_status_by_worker;
--#
-- source: suite/rpl_nogtid/t/rpl_read_only.test:20
create table t1(a int) engine=InnoDB;
--#
-- source: suite/rpl_nogtid/t/rpl_read_only.test:21
insert into t1 values(1001);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only.test:27
select @@read_only;
--#
-- source: suite/rpl_nogtid/t/rpl_read_only.test:50
insert into t1 values(1002);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only.test:55
insert into t1 values(1003);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only.test:71
insert into t1 values(1004);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only.test:89
insert into t1 values(1005);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only.test:99
insert into t1 values(1006);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only_myisam.test:22
create table t2(a int) engine=MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_read_only_myisam.test:23
insert into t2 values(2001);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only_myisam.test:53
insert into t2 values(2002);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only_myisam.test:59
insert into t2 values(2003);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only_myisam.test:75
insert into t2 values(2004);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only_myisam.test:93
insert into t2 values(2005);
--#
-- source: suite/rpl_nogtid/t/rpl_read_only_myisam.test:103
insert into t2 values(2006);
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:14
insert into t2 values(4);
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:16
create table t2 (s char(20));
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:18
insert into t2 values('five');
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:19
create table t1 (m int);
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:20
insert into t1 values(15),(16),(17);
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:21
update t1 set m=20 where m=16;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:22
delete from t1 where m=17;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:25
select * from t1 ORDER BY m;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:30
drop table if exists t1,t2,t11;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:58
drop trigger trg1;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_do.test:59
drop trigger trg2;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_ignore_db.test:18
select * from mysqltest1.t1;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_ignore_db.test:25
select * from mysqltest2.t1;
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_same_server_id.test:71
CREATE TABLE t1(n int);
--#
-- source: suite/rpl_nogtid/t/rpl_replicate_same_server_id.test:74
CREATE TABLE t2(n int);
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:25
create temporary table temp_table (a char(80) not null);
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:26
insert into temp_table values ("testing temporary tables");
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:28
insert into t1 values('Could not break replica'),('Tried hard');
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:46
create table t2(m int not null auto_increment primary key);
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:47
insert into t2 values (34),(67),(123);
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:50
create table t3 select * from temp_table;
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:60
drop table temp_table, t3;
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:69
insert into t2 values(1234);
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:74
insert into t2 values(NULL);
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:115
insert into t2 values (65);
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:146
insert into temp_table values ("testing temporary tables part 2");
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:152
create table t3 (n int);
--#
-- source: suite/rpl_nogtid/t/rpl_rotate_logs.test:166
create table t4 select * from temp_table;
--#
-- source: suite/rpl_nogtid/t/rpl_row_create_select.test:14
CREATE TABLE t1 AS SELECT REPEAT('A', 1000) DIV 1 AS a;
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:54
INSERT INTO t1 VALUES (1), (1), (2), (3);
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:59
INSERT INTO t1 VALUES (2), (1), (3), (1);
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:62
UPDATE t1 SET a=1000 WHERE a=1;
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:69
DELETE FROM t1 WHERE a=1000;
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:70
DELETE FROM t1 WHERE a=2 OR a=3;
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:156
CREATE TABLE t1 (a INT, b TINYBLOB);
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:157
INSERT INTO t1 VALUES (1,'a'), (1, 'b'), (2,'aa'), (2, 'aa');
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:159
UPDATE t1 SET b='c' WHERE a=1;
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:166
UPDATE t1 SET a=10000 WHERE b='aa';
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:174
UPDATE t1 SET b='c' WHERE b='aa';
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:182
DELETE FROM t1 WHERE b='c';
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:204
CREATE TABLE t1 (a TINYBLOB, b TINYBLOB);
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:205
INSERT INTO t1 VALUES ('a','a'), ('b', 'b'), ('a','aa'), ('a', 'aa');
--#
-- source: suite/rpl_nogtid/t/rpl_row_hash_scan.test:222
INSERT INTO t1 VALUES (NULL,NULL), (NULL, NULL);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:30
create table t1(a int, b int) engine= myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:31
insert into t1(a,b) values(1,1),(2,1);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:32
update t1 set a = a + 5 where b = 1 LIMIT 1;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:33
delete from t1 where a = 6;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:36
create table t2(a int, b int) engine=innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:38
insert into t2(a,b) values(2,1),(3,1);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:39
update t2 set a = a + 5 where b = 1;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:40
delete from t2 where a = 7;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:45
insert into t1(a,b) values(1,5);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:46
insert into t2(a,b) values(2,5);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:47
insert into t2(a,b) values(2,6);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:48
insert into t1(a,b) values(1,7);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:54
create table t3(a int, b int) engine= myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:55
create table t4(a int, b int) engine= myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:56
create table t5(a int, b int) engine= myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:57
insert into t3(a, b) values(1,1);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:60
insert into t4(a, b) values(2,1);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:63
update t3,t4 set t3.a=3, t4.a=4 where t3.b=t4.b;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:67
insert into t5(a, b) values(3,1);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:70
update t4,t5 set t4.a=4, t5.a=5 where t4.b=t5.b;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:75
create table t6(a VARCHAR(60)) engine= myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:78
drop table t3, t6;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:79
drop table t4, t5;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:111
create table t7(a bigint) engine= myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:112
insert into t7(a) values(1),(2);
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:113
delete from t7 where a = 1;
--#
-- source: suite/rpl_nogtid/t/rpl_row_ignorable_event.test:119
insert into t7(a) values(UUID_SHORT());
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:24
select "---Setup Section  --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:32
CREATE TABLE t1(word VARCHAR(20));
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:33
CREATE TABLE t2(id INT AUTO_INCREMENT NOT NULL PRIMARY KEY);
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:42
CREATE TABLE t3(c1 INT NOT NULL PRIMARY KEY, c2 LONGBLOB, c3 TIMESTAMP, c4 TEXT, c5 FLOAT);
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:55
INSERT INTO t1 VALUES ("abirvalg");
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:79
select "---Test1 check table load  --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:84
SELECT COUNT(*) from t3;
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:85
SELECT * FROM t1 ORDER BY word LIMIT 5;
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:86
SELECT * FROM t2 ORDER BY id LIMIT 5;
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:87
SELECT c1, c3, c4, c5  FROM t3 ORDER BY c1 LIMIT 5;
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:109
select "--- Test 1 Dump binlog to file --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:121
select "--- Test 1 delete tables, clean master and slave  --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:145
select "--- Test 1 Load from Dump binlog file --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:150
select "--- Test 1 Check Load Results --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:179
select "--- Test 2 position test --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:188
select "--- Test 3 First Remote test --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:195
select "--- Test 4 Second Remote test --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:262
select "--- Test 5 LOAD DATA --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:271
select "--- Test 6 reading stdin --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:277
select "--- Test 7 reading stdin w/position --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:286
select "--- Test 8 switch internal charset --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:305
create table t4 (f text character set utf8mb3);
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:306
create table t5 (f text character set cp932);
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:319
select HEX(f) from t05;
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:320
select HEX(f) from t5;
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:330
select "--- Test cleanup --" as "";
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:342
CREATE TABLE t1 (a INT NOT NULL KEY, b INT);
--#
-- source: suite/rpl_nogtid/t/rpl_row_mysqlbinlog.test:361
DROP TABLE IF EXISTS t1, t2, t3, t04, t05, t4, t5;
--#
-- source: suite/rpl_nogtid/t/rpl_row_until.test:16
CREATE TABLE t1(n INT NOT NULL AUTO_INCREMENT PRIMARY KEY);
--#
-- source: suite/rpl_nogtid/t/rpl_row_until.test:27
CREATE TABLE t2(n INT NOT NULL AUTO_INCREMENT PRIMARY KEY);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:236
CREATE TABLE t2(c1 INT) ENGINE=innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:245
CREATE TEMPORARY TABLE t3 SELECT c1 FROM t2 where 1=1;
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:250
INSERT INTO t2 VALUES(22);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:287
insert into t1 values (500);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:503
Insert into t1 values (4);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync.test:546
select subsystem, error_code
  from performance_schema.error_log
 where error_code="MY-011170" limit 1;
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_ack_thread.test:40
CREATE TABLE t1(c1 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_ack_thread.test:127
SELECT name, type, processlist_state FROM performance_schema.threads
  WHERE name LIKE "%Ack_receiver";
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_binlog_suffix_exceed_six_digit.test:34
Timeout waiting for reply of binlog
Got an error reading communication packets
Semi-sync source failed on net_flush.. before waiting for replica reply
;
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_binlog_suffix_exceed_six_digit.test:81
CREATE TABLE t2 (s VARCHAR(4096));
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_binlog_suffix_exceed_six_digit.test:88
INSERT INTO t2 VALUES (REPEAT("a", 4096));
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:86
INSERT INTO t1 VALUES(102);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:87
INSERT INTO t1 VALUES(103);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:100
INSERT INTO t1 VALUES(101);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:262
INSERT INTO t1 VALUES(106);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:263
INSERT INTO t1 VALUES(107);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:272
INSERT INTO t1 VALUES(108);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:273
INSERT INTO t1 VALUES(109);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:290
INSERT INTO t1 VALUES(110);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:291
INSERT INTO t1 VALUES(111);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:302
INSERT INTO t1 VALUES(112);
--#
-- source: suite/rpl_nogtid/t/rpl_semi_sync_wait_slave_count.test:303
INSERT INTO t1 VALUES(113);
--#
-- source: suite/rpl_nogtid/t/rpl_skip_locked.test:45
CREATE TABLE t3 SELECT * FROM t1 FOR UPDATE SKIP LOCKED;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:22
CREATE TABLE t1 (a INT, b INT) ENGINE=MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:23
CREATE TABLE t2 (c INT, d INT) ENGINE=MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:24
INSERT INTO t1 VALUES (1,1),(2,4),(3,9);
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:25
INSERT INTO t2 VALUES (1,1),(2,8),(3,27);
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:27
UPDATE t1,t2 SET b = d, d = b * 2 WHERE a = c;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:71
INSERT INTO t1 VALUES(@foo, 2*@foo);
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:99
CREATE TABLE t4 (a INT, b VARCHAR(20)) ENGINE=innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:100
CREATE TABLE t5 (a INT, b VARCHAR(20)) ENGINE=innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:101
CREATE TABLE t6 (a INT, b VARCHAR(20)) ENGINE=innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:110
INSERT INTO t4 VALUES (2, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:111
INSERT INTO t5 VALUES (2, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:112
INSERT INTO t6 VALUES (2, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:116
INSERT INTO t4 VALUES (3, 'master/slave');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:117
INSERT INTO t5 VALUES (3, 'master/slave');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:118
INSERT INTO t6 VALUES (3, 'master/slave');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:121
SELECT * FROM t4 ORDER BY a;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:122
SELECT * FROM t5 ORDER BY a;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:146
INSERT INTO t4 VALUES (6, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:147
INSERT INTO t5 VALUES (6, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:148
INSERT INTO t6 VALUES (6, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:152
INSERT INTO t4 VALUES (7, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:153
INSERT INTO t5 VALUES (7, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:154
INSERT INTO t6 VALUES (7, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:182
INSERT INTO t4 VALUES (4, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:183
INSERT INTO t5 VALUES (4, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:184
INSERT INTO t6 VALUES (4, 'master only');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:187
INSERT INTO t4 VALUES (5, 'master/slave');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:188
INSERT INTO t5 VALUES (5, 'master/slave');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:189
INSERT INTO t6 VALUES (5, 'master/slave');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip.test:209
DROP TABLE t4, t5, t6;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip_myisam.test:105
CREATE TABLE t1 (a INT, b VARCHAR(20)) ENGINE=myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip_myisam.test:106
CREATE TABLE t2 (a INT, b VARCHAR(20)) ENGINE=myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip_myisam.test:107
CREATE TABLE t3 (a INT, b VARCHAR(20)) ENGINE=myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip_myisam.test:109
INSERT INTO t1 VALUES (1,'master/slave');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip_myisam.test:110
INSERT INTO t2 VALUES (1,'master/slave');
--#
-- source: suite/rpl_nogtid/t/rpl_slave_skip_myisam.test:111
INSERT INTO t3 VALUES (1,'master/slave');
--#
-- source: suite/rpl_nogtid/t/rpl_sp_effects.test:19
create table t1 (a int) engine = innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_sp_effects.test:26
create procedure p1()
begin
  declare spv int default 0;
  while spv < 5 do
    insert into t1 values(spv+1);
    set spv=spv+1;
  end while;
end//
delimiter ;//

call p1();

--source include/rpl/sync_to_replica.inc
connection slave;
SELECT * FROM t1 ORDER BY a;
connection master;
SELECT * FROM t1 ORDER BY a;


delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_sp_effects.test:46
create procedure p2()
begin
  declare a int default 4;
  create table t2 engine = innodb as select a;
end//
delimiter ;//

call p2();
SELECT * FROM t2 ORDER BY a;
--source include/rpl/sync_to_replica.inc
connection slave;
SELECT * FROM t2 ORDER BY a;

connection master;
drop procedure p1;
drop procedure p2;
drop table t2;



delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_sp_effects.test:67
create function f1(x int) returns int
begin
  insert into t1 values(x);
  return x+1;
end//

create procedure p1(a int, b int)
begin
  declare v int default f1(5);
  if (f1(6)) then
    select 'yes';
  end if;
  set v = f1(7);
  while f1(8) < 1 do 
    select 'this cant be';
  end while;

end//
delimiter ;//

call p1(f1(1), f1(2));
SELECT * FROM t1 ORDER BY a;

create table t2(a int) engine = innodb;
insert into t2 values (10),(11);
SELECT a,f1(a) FROM t2 ORDER BY a;


insert into t2 select f1(3);
SELECT 'master:',a FROM t1 ORDER BY a;

--source include/rpl/sync_to_replica.inc
connection slave;
SELECT 'slave:',a FROM t1 ORDER BY a;

connection master;
drop procedure p1;
delete from t1;
delete from t2;


delete from t1;
insert into t2 values(1),(2);
create view v1 as select f1(a) as f from t2;
select * from v1 order by f;
--skip_if_hypergraph  
SELECT 'master:',a FROM t1 ORDER BY a;

--source include/rpl/sync_to_replica.inc
connection slave;
--skip_if_hypergraph  
SELECT 'slave:',a FROM t1 ORDER BY a;

connection master;
drop view v1;
delete from t1;


prepare s1 from 'select f1(?)';
set @xx=123;
execute s1 using @xx;
SELECT 'master:',a FROM t1 ORDER BY a;

--source include/rpl/sync_to_replica.inc
connection slave;
SELECT 'slave:',a FROM t1 ORDER BY a;

connection master;
delete from t1;



delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_sp_effects.test:140
create procedure p1(spv int)
begin
  declare c cursor for select f1(spv) from t2;
  while (spv > 2) do
    open c;
    fetch c into spv;
    close c;
    set spv= spv - 10;
  end while;
end//
delimiter ;//
call p1(15);
SELECT 'master:',a FROM t1 ORDER BY a;
--source include/rpl/sync_to_replica.inc
connection slave;
SELECT 'slave:',a FROM t1 ORDER BY a;

connection master;
drop procedure p1;
drop function f1;
drop table t1,t2;


create table t1 (a int);
delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_sp_effects.test:165
create procedure p1()
begin
  insert into t1 values(@x);
  set @x=@x+1;
  insert into t1 values(@x);
  if (f2()) then
    insert into t1 values(1243);
  end if;
end//

create function f2() returns int
begin
  insert into t1 values(@z);
  set @z=@z+1;
  insert into t1 values(@z);
  return 0;
end//

create function f1() returns int
begin
  insert into t1 values(@y);
  call p1();
  return 0;
end//

delimiter ;//

set @x=10;
set @y=20;
set @z=100;
select f1();

set @x=30;
call p1();

SELECT 'master', a FROM t1 ORDER BY a;
--source include/rpl/sync_to_replica.inc
connection slave;
SELECT 'slave', a FROM t1 ORDER BY a;





connection master;
drop table t1;
drop function f1;
drop function f2;
drop procedure p1;
--source include/rpl/sync_to_replica.inc





connection master;

create table t2 (b BIT(7));
delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_sp_effects.test:224
create procedure sp_bug26199(bitvalue BIT(7))
begin
  insert into t2 set b = bitvalue;
end //

create function sf_bug26199(b BIT(7)) returns int
begin
  insert ignore into t2 values(b);
  return 0;
end//

DELIMITER ;//



call   sp_bug26199(b'1110');
call   sp_bug26199('\0');
select sf_bug26199(b'1111111');
select sf_bug26199(b'101111111');
select sf_bug26199('\'');
select hex(b) from t2;

--source include/rpl/sync_to_replica.inc

select hex(b) from t2;




connection master;
drop table t2;
drop procedure sp_bug26199;
drop function sf_bug26199;

SET @@global.log_bin_trust_function_creators= @old_log_bin_trust_function_creators;
SET sql_mode = default;

--source include/rpl/sync_to_replica.inc

--echo end of the tests
--source include/rpl/deinit.inc
--#
-- source: suite/rpl_nogtid/t/rpl_sporadic_master.test:11
insert into t1 values (4),(NULL);
--#
-- source: suite/rpl_nogtid/t/rpl_sporadic_master.test:19
insert into t1 values (10),(NULL),(NULL),(NULL),(NULL),(NULL);
--#
-- source: suite/rpl_nogtid/t/rpl_ssl_semisync.test:26
CREATE TABLE table1 (a INT);
--#
-- source: suite/rpl_nogtid/t/rpl_ssl_semisync.test:35
INSERT INTO table1 VALUES(1);
--#
-- source: suite/rpl_nogtid/t/rpl_ssl_semisync.test:45
INSERT INTO table1 VALUES(2);
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:20
create table t1 (word char(20) not null);
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:24
select * from t1 limit 10;
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:44
create table t3(n int);
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:45
insert into t3 values(1),(2);
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:48
select sum(length(word)) from t1;
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:94
insert into t2 values(connection_id());
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:98
create temporary table t3(n int);
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:107
select count(*) > 0 from information_schema.processlist
  where state = "User lock" and info like "update t1%";
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:110
select (@id := id) - id from t2;
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:135
insert into t1 values(3456);
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:137
select select_priv,user from mysql.user where user = _binary'blafasel2';
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:138
update mysql.user set Select_priv = "Y" where User= _binary"blafasel2";
--#
-- source: suite/rpl_nogtid/t/rpl_stm_000001.test:145
delete from mysql.user where user="blafasel2";
--#
-- source: suite/rpl_nogtid/t/rpl_stm_loaddata_concurrent.test:9
CREATE TABLE t1 (c1 char(50)) ENGINE=MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_stm_mixing_engines.test:22
CREATE TABLE `t1` ( 
  `c1` int(10) unsigned NOT NULL AUTO_INCREMENT, 
  `c2` tinyint(1) unsigned DEFAULT NULL, 
  `c3` varchar(300) DEFAULT NULL, 
  `c4` int(10) unsigned NOT NULL, 
  `c5` int(10) unsigned DEFAULT NULL, 
  PRIMARY KEY (`c1`)) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: suite/rpl_nogtid/t/rpl_stm_mixing_engines.test:36
INSERT INTO t1 (c1,c2,c3,c4,c5) VALUES (1, 1, 'X', 1, NULL);
--#
-- source: suite/rpl_nogtid/t/rpl_stm_non_trans_mix_engine_warning.test:36
CREATE TABLE t5 (c1 INT) ENGINE=MyISAM;
--#
-- source: suite/rpl_nogtid/t/rpl_stm_non_trans_mix_engine_warning.test:48
UPDATE t1,t2 SET t1.c1=2, t2.c1=2;
--#
-- source: suite/rpl_nogtid/t/rpl_stm_non_trans_mix_engine_warning.test:75
CREATE TRIGGER before_trigger BEFORE UPDATE ON t1 FOR EACH ROW
    BEGIN
        UPDATE t2 SET t2.c1 = 3;
    END|

CREATE TRIGGER after_trigger AFTER UPDATE ON t4 FOR EACH ROW
    BEGIN
        UPDATE t5 SET t5.c1 = 3;
    END|

DELIMITER ;|

UPDATE t1 SET t1.c1 = 3;
UPDATE t4 SET t4.c1 = 3;

--echo 
--echo 
--echo 

DELIMITER;
--#
-- source: suite/rpl_nogtid/t/rpl_stm_non_trans_mix_engine_warning.test:96
CREATE PROCEDURE proc()
BEGIN
   UPDATE t1,t3 SET t1.c1 = 4, t3.c1 = 4;
END|

DELIMITER ;|

CALL proc();

--echo 
--echo 
--echo 

DROP TRIGGER IF EXISTS before_trigger;
DROP TRIGGER IF EXISTS after_trigger;
DROP PROCEDURE IF EXISTS proc;
DROP TABLE t1,t2,t3,t4,t5;
--source include/rpl/deinit.inc
--#
-- source: suite/rpl_nogtid/t/rpl_stop_slave.test:20
CREATE TABLE t2(c1 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_nogtid/t/rpl_stop_slave.test:43
SELECT c1 FROM t2;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:55
CREATE TABLE t1 (a varchar(100));
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:59
insert into t1 values("work_2_");
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:64
insert into t1 values(concat(UUID(),"work_3_"));
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:68
insert into t1 values(concat("for_4_",UUID()));
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:69
insert into t1 select "yesterday_5_";
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:72
create temporary table tmp(a char(100));
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:73
insert into tmp values("see_6_");
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:76
insert into t1 select * from tmp;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:91
insert into t1 values("work_8_");
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:96
insert into t1 values("work_9_");
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:100
insert into t1 values("for_10_");
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:101
insert into t1 select "yesterday_11_";
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:111
insert into t1 values("work_13_");
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:116
insert into t1 values("work_14_");
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:120
insert into t1 values("for_15_");
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:121
insert into t1 select "yesterday_16_";
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:132
insert into t1 values("work_18_");
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:137
insert into t1 values(concat(UUID(),"work_19_"));
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:141
insert into t1 values(concat("for_20_",UUID()));
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:142
insert into t1 select "yesterday_21_";
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:145
insert into t1 values(concat(UUID(),"work_22_"));
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:149
insert into t1 values(concat("for_23_",UUID()));
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:150
insert into t1 select "yesterday_24_";
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:154
create table t2 select rpad(UUID(),100,' ');
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:155
create table t3 select 1 union select UUID();
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:158
create table t5 select * from t1 where 3 in (select 1 union select 2 union select curdate() union select 3);
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:161
insert ignore into t5 select UUID() from t1 where 3 in (select 1 union select 2 union select 3);
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:167
create procedure foo()
begin
insert into t1 values("work_25_");
insert into t1 values(concat("for_26_",UUID()));
insert into t1 select "yesterday_27_";
end|
create procedure foo2()
begin
insert into t1 values(concat("emergency_28_",UUID()));
insert into t1 values("work_29_");
insert into t1 values(concat("for_30_",UUID()));
set session binlog_format='row'; 
insert into t1 values("more work_31_");
set session binlog_format=mixed;
end|
create function foo3() returns bigint unsigned
begin
  set session binlog_format='row'; 
  insert into t1 values("alarm");
  return 100;
end|
create procedure foo4(x varchar(100))
begin
insert into t1 values(concat("work_250_",x));
insert into t1 select "yesterday_270_";
end|
delimiter ;|
call foo();
call foo2();
call foo4("hello");
call foo4(UUID());
call foo4("world");


--error ER_STORED_FUNCTION_PREVENTS_SWITCH_BINLOG_FORMAT
select foo3();
select * from t1 where a="alarm";






drop function foo3;
delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:212
create function foo3() returns bigint unsigned
begin
  insert into t1 values("foo3_32_");
  call foo();
  return 100;
end|
delimiter ;|
insert into t2 select foo3();

prepare stmt1 from 'insert into t2 select foo3()';
execute stmt1;
execute stmt1;
deallocate prepare stmt1;




delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:230
create function foo4() returns bigint unsigned
begin
  insert into t2 select foo3();
  return 100;
end|
delimiter ;|
select foo4();

prepare stmt1 from 'select foo4()';
execute stmt1;
execute stmt1;
deallocate prepare stmt1;


delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:245
create function foo5() returns bigint unsigned
begin
  insert into t2 select UUID();
  return 100;
end|
delimiter ;|
select foo5();

prepare stmt1 from 'select foo5()';
execute stmt1;
execute stmt1;
deallocate prepare stmt1;


delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:260
create function foo6(x varchar(100)) returns bigint unsigned
begin
  insert into t2 select x;
  return 100;
end|
delimiter ;|
select foo6("foo6_1_");
select foo6(concat("foo6_2_",UUID()));

prepare stmt1 from 'select foo6(concat("foo6_3_",UUID()))';
execute stmt1;
execute stmt1;
deallocate prepare stmt1;




create view v1 as select uuid();
create table t11 (data varchar(255));
insert into t11 select * from v1;



insert into t11 select TABLE_NAME from INFORMATION_SCHEMA.TABLES where TABLE_SCHEMA='mysqltest1' and TABLE_NAME IN ('v1','t11');
prepare stmt1 from "insert into t11 select TABLE_NAME from INFORMATION_SCHEMA.TABLES where TABLE_SCHEMA='mysqltest1' and TABLE_NAME IN ('v1','t11')";
execute stmt1;
execute stmt1;
deallocate prepare stmt1;


delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:367
create function f (x varchar(100)) returns int deterministic
begin
 insert into t1 values(null,x);
 insert into t2 values(null,x);
 return 1;
end|
delimiter ;|
select f("try_41_");


--source include/rpl/sync_to_replica.inc
use mysqltest1;
insert into t2 values(2,null),(3,null),(4,null);
delete from t2 where a>=2;

connection master;

select f("try_42_");
--source include/rpl/sync_to_replica.inc




insert into t2 values(3,null),(4,null);
delete from t2 where a>=3;

connection master;
prepare stmt1 from 'select f(?)';
set @string="try_43_";
insert into t1 values(null,"try_44_"); 
execute stmt1 using @string; 
deallocate prepare stmt1;
--source include/rpl/sync_to_replica.inc




connection master;
create table t12 select * from t1; 
drop table t1;
create table t1 (a int, b varchar(100), key(a));
select f("try_45_");


create table t13 select * from t1;
drop table t1;
create table t1 (a int primary key auto_increment, b varchar(100));



drop function f;

create table t14 (unique (a)) select * from t2;
truncate table t2;
delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:422
create function f1 (x varchar(100)) returns int deterministic
begin
 insert into t1 values(null,x);
 return 1;
end|
create function f2 (x varchar(100)) returns int deterministic
begin
 insert into t2 values(null,x);
 return 1;
end|
delimiter ;|
select f1("try_46_"),f2("try_47_");

--source include/rpl/sync_to_replica.inc
insert into t2 values(2,null),(3,null),(4,null);
delete from t2 where a>=2;

connection master;

select f1("try_48_"),f2("try_49_");
insert into t3 values(concat("try_50_",f1("try_51_"),f2("try_52_")));
--source include/rpl/sync_to_replica.inc



connection master;
drop function f2;
delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_switch_stm_row_mixed.test:450
create function f2 (x varchar(100)) returns int deterministic
begin
 declare y int;
 insert into t1 values(null,x);
 set y = (select count(*) from t2);
 return y;
end|
delimiter ;|
select f1("try_53_"),f2("try_54_");
--source include/rpl/sync_to_replica.inc



connection master;
drop function f2;
delimiter;
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:39
CREATE TABLE t2 ( i1 INT NOT NULL AUTO_INCREMENT, PRIMARY KEY (i1) );
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:40
CREATE TABLE t3 ( i1 INT NOT NULL AUTO_INCREMENT, PRIMARY KEY (i1) );
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:44
CREATE TEMPORARY TABLE t1_tmp (i1 int);
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:47
ALTER TABLE t1_tmp ADD COLUMN b INT;
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:53
CREATE TEMPORARY TABLE t2_tmp (a int);
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:56
ALTER TABLE t1_tmp ADD COLUMN c INT;
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:65
DROP TABLE t1_tmp, t2;
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:100
CREATE TEMPORARY TABLE t1(c1 INT) ENGINE=InnoDB;
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:111
CREATE TABLE t1 ENGINE=MyISAM SELECT rand();
--#
-- source: suite/rpl_nogtid/t/rpl_temp_table_mix_row.test:133
INSERT INTO t1 VALUES(Rand());
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:52
CREATE TEMPORARY TABLE t1 (a char(1));
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:91
SELECT @@session.sql_select_limit = @save_select_limit;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:108
create table t1(f int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:109
create table t2(f int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:115
create temporary table t3(f int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:116
insert into t3 select * from t1 where f<6;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:124
insert into t2 select count(*) from t3;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:129
insert into t3 select * from t1 where f>=4;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:140
select * from t2 ORDER BY f;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:188
create temporary table t3 (f int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:199
create temporary table t4 (f int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:200
create table t5 (f int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:232
create temporary table t101 (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:233
create temporary table t102 (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:235
create temporary table t201 (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:236
create temporary table `t``201` (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:238
create temporary table `#sql_not_user_table202` (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:240
create temporary table t301 (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:241
create temporary table t302 (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:242
create temporary table `#sql_not_user_table303` (id int);
--#
-- source: suite/rpl_nogtid/t/rpl_temporary.test:311
SELECT id INTO @id FROM information_schema.processlist WHERE user='system user' LIMIT 1;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary_myisam.test:52
CREATE TEMPORARY TABLE `t1`(`a` tinyint,`b` char(1))engine=myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_temporary_myisam.test:53
INSERT IGNORE INTO `t1` set `a`=128,`b`='128';
--#
-- source: suite/rpl_nogtid/t/rpl_trigger.test:38
create table t1 (a int auto_increment, primary key (a), b int, rand_value double not null);
--#
-- source: suite/rpl_nogtid/t/rpl_trigger.test:39
create table t2 (a int auto_increment, primary key (a), b int);
--#
-- source: suite/rpl_nogtid/t/rpl_trigger.test:40
create table t3 (a int auto_increment, primary key (a), name varchar(64) not null, old_a int, old_b int, rand_value double not null);
--#
-- source: suite/rpl_nogtid/t/rpl_trigger_myisam.test:43
create table t1 ( f int ) engine = innodb;
--#
-- source: suite/rpl_nogtid/t/rpl_trigger_myisam.test:44
create table log ( r int ) engine = myisam;
--#
-- source: suite/rpl_nogtid/t/rpl_trigger_myisam.test:51
insert into t1 values ( 1 );
--#
-- source: suite/rpl_nogtid/t/rpl_trigger_myisam.test:63
drop table t1, log;
--#
-- source: suite/rpl_nogtid/t/rpl_typeconv.test:75
SELECT RPAD(Source, 15, ' ') AS Source_Type,
       RPAD(Target, 15, ' ') AS Target_Type,
       RPAD(Flags, 25, ' ') AS All_Type_Conversion_Flags,
       IF(Compare IS NULL AND Error IS NOT NULL, '<Correct error>',
          IF(Compare, '<Correct value>',
             CONCAT("'", On_Slave, "' != '", Expected, "'")))
         AS Value_On_Slave
  FROM type_conversions;
--#
-- source: suite/rpl_nogtid/t/rpl_upgrade_slave_master_info.test:69
DROP TABLE `slave_master_info`;
--#
-- source: suite/rpl_nogtid/t/rpl_upgrade_slave_master_info.test:70
CREATE TABLE `slave_master_info` (
  `Number_of_lines` INT(10) UNSIGNED NOT NULL COMMENT 'Number of lines in the file.',
  `Master_log_name` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT 'The name of the master binary log currently being read from the master.',
  `Master_log_pos` bigint(20) UNSIGNED NOT NULL COMMENT 'The master log position of the last read event.',
  `Host` CHAR(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT 'The host name of the master.',
  `User_name` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The user name used to connect to the master.',
  `User_password` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The password used to connect to the master.',
  `Port` INT(10) UNSIGNED NOT NULL COMMENT 'The network port used to connect to the master.',
  `Connect_retry` INT(10) UNSIGNED NOT NULL COMMENT 'The period (in seconds) that the slave will wait before trying to reconnect to the master.',
  `Enabled_ssl` TINYINT(1) NOT NULL COMMENT 'Indicates whether the server supports SSL connections.',
  `Ssl_ca` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The file used for the Certificate Authority (CA) certificate.',
  `Ssl_capath` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The path to the Certificate Authority (CA) certificates.',
  `Ssl_cert` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The name of the SSL certificate file.',
  `Ssl_cipher` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The name of the cipher in use for the SSL connection.',
  `Ssl_key` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The name of the SSL key file.',
  `Ssl_verify_server_cert` TINYINT(1) NOT NULL COMMENT 'Whether to verify the server certificate.',
  `Heartbeat` FLOAT NOT NULL,
  `Bind` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'Displays which interface is employed when connecting to the MySQL server',
  `Ignored_server_ids` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The number of server IDs to be ignored, followed by the actual server IDs',
  `Uuid` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The master server uuid.',
  `Retry_count` BIGINT(20) UNSIGNED NOT NULL COMMENT 'Number of reconnect attempts, to the master, before giving up.',
  `Ssl_crl` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The file used for the Certificate Revocation List (CRL)',
  `Ssl_crlpath` TEXT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin COMMENT 'The path used for Certificate Revocation List (CRL) files',
  `Enabled_auto_position` TINYINT(1) NOT NULL COMMENT 'Indicates whether GTIDs will be used to retrieve events from the master.',
  PRIMARY KEY (`Host`,`Port`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 STATS_PERSISTENT=0 COMMENT='Master Information' TABLESPACE=mysql;
--#
-- source: suite/rpl_nogtid/t/rpl_upgrade_slave_master_info.test:281
UPDATE slave_master_info SET Tls_version="" WHERE Channel_name="";
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:28
CREATE TABLE t1 (a INT) ;
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:32
CREATE TABLE t1part (id INT, year_col INT);
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:38
CREATE TABLE t3part (id INT, year_col INT)
PARTITION BY HASH(year_col)
PARTITIONS 4;
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:46
CREATE TABLE t1prim (a INT, b INT PRIMARY KEY);
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:47
CREATE TABLE t1opt (id INT , content TEXT, author_id INT,
                    article_title VARCHAR(120), article_hash INT);
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:49
CREATE TABLE t1bin (c INT);
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:50
CREATE TABLE t2bin SELECT * FROM t1bin;
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:51
CREATE TABLE t1myisam (c INT) ENGINE = MYISAM;
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:52
CREATE TABLE t1innodb (c INT) ENGINE = INNODB;
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:53
CREATE TABLE t3967_1 (id INT(11) NOT NULL AUTO_INCREMENT,
                      b INT(11) DEFAULT NULL, PRIMARY KEY (id))
                      ENGINE = INNODB;
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:56
CREATE TABLE t3967_2 (id INT(11) NOT NULL AUTO_INCREMENT,
                      b INT(11) DEFAULT NULL, PRIMARY KEY (id))
                      ENGINE = INNODB;
--#
-- source: suite/rpl_nogtid/t/transactional_ddl_locking.test:59
CREATE TABLE `t1_30138` (id INT) ENGINE = INNODB;
--#
-- source: suite/secondary_engine/t/cost_threshold.test:10
SELECT @@secondary_engine_cost_threshold,
       @@global.secondary_engine_cost_threshold;
--#
-- source: suite/secondary_engine/t/cost_threshold.test:16
SELECT @@secondary_engine_cost_threshold;
--#
-- source: suite/secondary_engine/t/cost_threshold.test:22
CREATE VIEW v1 AS
SELECT t1.x x1, t2.x x2, t3.x x3, t4.x x4, t5.x x5, t6.x x6, t7.x x7,
       t8.x x8, t9.x x9, t10.x x10, t11.x x11, t12.x x12, t13.x x13
FROM t1, t1 t2, t1 t3, t1 t4, t1 t5, t1 t6, t1 t7, t1 t8, t1 t9,
     t1 t10, t1 t11, t1 t12, t1 t13;
--#
-- source: suite/secondary_engine/t/define.test:83
CREATE TABLE t1 (a INT) SECONDARY_LOAD;
--#
-- source: suite/secondary_engine/t/define.test:85
CREATE TABLE t1 (a INT) SECONDARY_ENGINE NONEXISTENT, SECONDARY_LOAD;
--#
-- source: suite/secondary_engine/t/define.test:143
ALTER TABLE t1 SECONDARY_LOAD, ADD KEY idx(i);
--#
-- source: suite/secondary_engine/t/index_statistics.test:11
INSERT INTO t1 VALUES
       (1, 1, 1),
       (2, 1, 1),
       (3, 1, 1),
       (4, 1, 1),
       (5, 1, 1),
       (6, 1, 1),
       (7, 1, 1),
       (8, 2, 2),
       (9, 2, 2),
       (10, 3, 3);
--#
-- source: suite/secondary_engine/t/index_statistics.test:117
INSERT INTO geom VALUES (POINT(1, 1)), (POINT(2, 2)), (POINT(3, 3));
--#
-- source: suite/secondary_engine/t/index_statistics.test:125
DROP TABLE geom;
--#
-- source: suite/secondary_engine/t/install.test:5
SELECT PLUGIN_NAME, PLUGIN_STATUS, PLUGIN_TYPE
FROM INFORMATION_SCHEMA.PLUGINS
WHERE PLUGIN_NAME="MOCK";
--#
-- source: suite/secondary_engine/t/install.test:10
CREATE TABLE t1 (a INT) ENGINE MOCK;
--#
-- source: suite/secondary_engine/t/load.test:43
ALTER TABLE t1 SECONDARY_LOAD, FORCE;
--#
-- source: suite/secondary_engine/t/load.test:52
ALTER TABLE t1 SECONDARY_LOAD, ALGORITHM=INPLACE;
--#
-- source: suite/secondary_engine/t/load.test:54
ALTER TABLE t1 SECONDARY_UNLOAD, ALGORITHM=INPLACE;
--#
-- source: suite/secondary_engine/t/load.test:56
ALTER TABLE t1 SECONDARY_LOAD, ALGORITHM=COPY;
--#
-- source: suite/secondary_engine/t/load.test:58
ALTER TABLE t1 SECONDARY_UNLOAD, ALGORITHM=COPY;
--#
-- source: suite/secondary_engine/t/load.test:156
SELECT LOCATE('SECONDARY_LOAD="1"', CREATE_OPTIONS) > 0 AS IS_LOADED FROM information_schema.tables WHERE TABLE_SCHEMA = 'test' AND TABLE_NAME = 't2';
--#
-- source: suite/secondary_engine/t/load.test:174
ALTER TABLE t1 SECONDARY_LOAD PARTITION();
--#
-- source: suite/secondary_engine/t/load.test:179
ALTER TABLE t1 SECONDARY_UNLOAD PARTITION();
--#
-- source: suite/secondary_engine/t/load.test:182
ALTER TABLE t1 SECONDARY_LOAD PARTITION(p1), MODIFY B VARCHAR(100) DEFAULT NULL;
--#
-- source: suite/secondary_engine/t/load.test:199
SELECT CREATE_OPTIONS FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'test' AND TABLE_NAME = 't1';
--#
-- source: suite/secondary_engine/t/load.test:200
SELECT PARTITION_NAME, SUBPARTITION_NAME, SECONDARY_LOAD FROM INFORMATION_SCHEMA.PARTITIONS WHERE TABLE_SCHEMA = 'test' AND TABLE_NAME = 't1' ORDER BY PARTITION_NAME, SUBPARTITION_NAME;
--#
-- source: suite/secondary_engine/t/optimizer_trace.test:17
SELECT  
  * FROM t ORDER BY x;
--#
-- source: suite/secondary_engine/t/optimizer_trace.test:20
SELECT JSON_PRETTY(JSON_REMOVE(TRACE->'$**.secondary_engine_not_used',
                               '$[0].cost')) AS trace
  FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: suite/secondary_engine/t/optimizer_trace.test:47
SELECT JSON_PRETTY(
         JSON_REPLACE(
           TRACE->'$**.current_query_cost',
           '$[0].query_cost', 'FILTERED COST',
           '$[0].query_blocks[0].query_block_cost', 'FILTERED COST',
           '$[0].query_blocks[1].query_block_cost', 'FILTERED COST'
         )
       ) AS trace
FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:15
INSERT INTO t1 VALUES (1, 2), (3, 4);
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:18
INSERT INTO t2 VALUES (1, 2), (3, 4);
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:20
INSERT INTO t3 VALUES (1, 2), (3, 4);
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:26
EXPLAIN SELECT * FROM t1 JOIN t2 ON t1.x = t2.y LEFT JOIN t3 ON t2.x = t3.y;
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:27
SELECT TRACE->'$**.secondary_engine_cost' FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:35
EXPLAIN SELECT * FROM t1 AS X JOIN t2 ON X.x = t2.y LEFT JOIN t3 ON t2.x = t3.y;
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:36
EXPLAIN SELECT * FROM t1 JOIN t2 AS X ON t1.x = X.y LEFT JOIN t3 ON X.x = t3.y;
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:37
EXPLAIN SELECT * FROM t1 JOIN t2 ON t1.x = t2.y LEFT JOIN t3 AS X ON t2.x = X.y;
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:46
SELECT * FROM t1 a, t2 b, t1 c, t2 d
    WHERE a.x = b.x AND b.x = c.y AND a.x >= d.y;
--#
-- source: suite/secondary_engine/t/plan_cost_debug.test:49
SELECT JSON_LENGTH(
           TRACE->'\$**.considered_execution_plans**.secondary_engine_cost')
    FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: suite/secondary_engine/t/query_preparation.test:12
INSERT INTO t1 VALUES (1, 2, 3), (4, 5, 6), (7, 8, 9);
--#
-- source: suite/secondary_engine/t/query_preparation.test:13
CREATE INDEX t1_x ON t1(x);
--#
-- source: suite/secondary_engine/t/query_preparation.test:17
CREATE TABLE t2(id INT PRIMARY KEY, z INT);
--#
-- source: suite/secondary_engine/t/query_preparation.test:20
CREATE VIEW v1 AS SELECT t1.id, t1.x, t2.z FROM t1, t2 WHERE t1.id = t2.id;
--#
-- source: suite/secondary_engine/t/query_preparation.test:23
CREATE TABLE t_primary_only(id INT PRIMARY KEY, x INT);
--#
-- source: suite/secondary_engine/t/query_preparation.test:24
INSERT INTO t_primary_only VALUES (1, 1), (2, 2);
--#
-- source: suite/secondary_engine/t/query_preparation.test:74
SELECT * FROM t1 JOIN t2 USING (id);
--#
-- source: suite/secondary_engine/t/query_preparation.test:75
SELECT * FROM t1 WHERE t1.x IN (SELECT t2.z FROM t2);
--#
-- source: suite/secondary_engine/t/query_preparation.test:76
SELECT SUM(x) FROM t1 GROUP BY y;
--#
-- source: suite/secondary_engine/t/query_preparation.test:77
SELECT (SELECT MAX(x) FROM t1), (SELECT MIN(z) FROM t2), s FROM
(SELECT SUM(z) AS s FROM t2) AS dt;
--#
-- source: suite/secondary_engine/t/query_preparation.test:80
SELECT * FROM v1, t2 WHERE v1.id = t2.id;
--#
-- source: suite/secondary_engine/t/query_preparation.test:81
SELECT SUM(x) FROM v1;
--#
-- source: suite/secondary_engine/t/query_preparation.test:86
SELECT x FROM t1 FORCE INDEX (t1_x);
--#
-- source: suite/secondary_engine/t/query_preparation.test:154
SELECT * FROM t1, t_primary_only tp WHERE t1.id = tp.id;
--#
-- source: suite/secondary_engine/t/query_preparation.test:159
SELECT * FROM t1, t2, t_primary_only tp WHERE t1.id = t2.id AND t2.id = tp.id;
--#
-- source: suite/secondary_engine/t/query_preparation.test:164
SELECT * FROM t1, INFORMATION_SCHEMA.COLUMN_PRIVILEGES t2;
--#
-- source: suite/secondary_engine/t/query_preparation.test:172
INSERT INTO t_with_autoinc(x) VALUES (4), (5), (6);
--#
-- source: suite/secondary_engine/t/query_preparation.test:174
SELECT * FROM t_with_autoinc;
--#
-- source: suite/secondary_engine/t/query_preparation.test:175
DROP TABLE t_with_autoinc;
--#
-- source: suite/secondary_engine/t/query_preparation.test:182
INSERT INTO t_partitioned VALUES (1, 2), (2, 3), (3, 4), (4, 5);
--#
-- source: suite/secondary_engine/t/query_preparation.test:184
SELECT * FROM t_partitioned;
--#
-- source: suite/secondary_engine/t/query_preparation.test:185
DROP TABLE t_partitioned;
--#
-- source: suite/secondary_engine/t/query_preparation.test:189
FLUSH STATUS;
SELECT * FROM t1;
PREPARE ps FROM 'SELECT * FROM t1';
EXECUTE ps;
SELECT * FROM t1, t_primary_only tp WHERE t1.id = tp.id;
EXECUTE ps;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
ALTER TABLE t1 SECONDARY_UNLOAD;
SELECT * FROM t1;
EXECUTE ps;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
ALTER TABLE t1 SECONDARY_LOAD;
EXECUTE ps;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
DROP PREPARE ps|
DELIMITER ;|


FLUSH STATUS;
PREPARE ps FROM 'SELECT x FROM t1 WHERE id = ?';
SET @a=1;
EXECUTE ps USING @a;
EXECUTE ps USING @a;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
ALTER TABLE t1 SECONDARY_UNLOAD;
EXECUTE ps USING @a;
EXECUTE ps USING @a;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
ALTER TABLE t1 SECONDARY_LOAD;
EXECUTE ps USING @a;
EXECUTE ps USING @a;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
DROP PREPARE ps;


FLUSH STATUS;
--sorted_result
SELECT JSON_EXTRACT(j, '$') FROM
(SELECT '[]' AS j FROM DUAL UNION ALL SELECT '{}' FROM DUAL) AS dt
LEFT JOIN t1 ON (TRUE);
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';



FLUSH STATUS;
--error ER_INVALID_JSON_TEXT_IN_PARAM
SELECT JSON_EXTRACT(j, '$') FROM
(SELECT '[]' AS j FROM DUAL UNION ALL SELECT 'not-json' FROM DUAL) AS dt
LEFT JOIN t1 ON (TRUE);
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
FLUSH STATUS;
PREPARE ps FROM "SELECT JSON_EXTRACT(j, '$') FROM
(SELECT '[]' AS j FROM DUAL UNION ALL SELECT 'not-json' FROM DUAL) AS dt
LEFT JOIN t1 ON (TRUE)";
--error ER_INVALID_JSON_TEXT_IN_PARAM
EXECUTE ps;
--error ER_INVALID_JSON_TEXT_IN_PARAM
EXECUTE ps;
DROP PREPARE ps;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';

FLUSH STATUS;
CREATE PROCEDURE p1() SELECT COUNT(*) FROM t1;
CALL p1();
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
PREPARE ps1 FROM 'SELECT * FROM t1';
EXECUTE ps1;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
CREATE PROCEDURE p2() EXECUTE ps1;
CREATE PROCEDURE p3() PREPARE ps2 FROM 'SELECT * FROM t1';
FLUSH STATUS;
CALL p2();
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
CALL p3();
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
EXECUTE ps1;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
EXECUTE ps2;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
DROP PREPARE ps1;
DROP PREPARE ps2;
DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP PROCEDURE p3;


FLUSH STATUS;
CREATE TABLE t_with_trigger(x INT);
CREATE TRIGGER tr AFTER INSERT ON t_with_trigger
FOR EACH ROW SELECT COUNT(*) FROM t1 INTO @a;
INSERT INTO t_with_trigger VALUES (1);
SELECT @a;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
DROP TABLE t_with_trigger;


CREATE TABLE t_nonexistent(x INT) SECONDARY_ENGINE NONEXISTENT;
INSERT INTO t_nonexistent VALUES (1);
FLUSH STATUS;
SELECT * FROM t_nonexistent;
SELECT * FROM t1 a, t_nonexistent b WHERE a.id = b.x;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
DROP TABLE t_nonexistent;



CREATE TABLE t_case1(x INT) SECONDARY_ENGINE 'MOCK';
CREATE TABLE t_case2(y INT) SECONDARY_ENGINE 'mock ';
CREATE TABLE t_case3(z INT) SECONDARY_ENGINE 'MoCk  ';
INSERT INTO t_case1 VALUES (1);
INSERT INTO t_case2 VALUES (2);
INSERT INTO t_case3 VALUES (3);
ALTER TABLE t_case1 SECONDARY_LOAD;
ALTER TABLE t_case2 SECONDARY_LOAD;
ALTER TABLE t_case3 SECONDARY_LOAD;
FLUSH STATUS;
SELECT * FROM t_case1, t_case2, t_case3;
SHOW SESSION STATUS LIKE 'Secondary_engine_execution_count';
DROP TABLE t_case1, t_case2, t_case3;


CREATE TABLE tf(x INT) SECONDARY_ENGINE MOCK;
INSERT INTO tf VALUES (123);
ALTER TABLE tf SECONDARY_LOAD;
DELIMITER;
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:62
INSERT INTO t2 VALUES (3), (4), (5);
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:77
SELECT (SELECT y FROM t2 WHERE y = 1) FROM t1;
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:79
SELECT * FROM t1 UNION ALL SELECT * FROM t2;
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:81
SELECT * FROM t1 UNION DISTINCT SELECT * FROM t2;
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:104
SELECT ID FROM INFORMATION_SCHEMA.PROCESSLIST
       WHERE INFO = 'SELECT * FROM t' INTO @thread_id;
--#
-- source: suite/secondary_engine/t/query_preparation_debug.test:143
SELECT COUNT(*) FROM mysql.general_log WHERE argument = 'SELECT * FROM t';
--#
-- source: suite/secondary_engine/t/system_variables.test:10
SELECT @@use_secondary_engine;
--#
-- source: suite/secondary_engine/t/uninstall.test:10
SELECT PLUGIN_STATUS FROM INFORMATION_SCHEMA.PLUGINS WHERE PLUGIN_NAME='MOCK';
--#
-- source: suite/service_status_var_registration/t/status_var_service.test:21
SELECT * FROM performance_schema.session_status WHERE VARIABLE_NAME LIKE 'test_component%';
--#
-- source: suite/service_status_var_registration/t/status_var_service.test:23
SELECT * FROM performance_schema.global_status WHERE VARIABLE_NAME LIKE 'test_component%';
--#
-- source: suite/service_status_var_registration/t/status_var_service_3_comp.test:19
SELECT * FROM performance_schema.global_status WHERE VARIABLE_NAME LIKE '%component%';
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:11
SELECT VARIABLE_NAME, MIN_VALUE, MAX_VALUE FROM performance_schema.variables_info
       WHERE VARIABLE_NAME LIKE '%component%'
       ORDER BY VARIABLE_NAME;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:16
SELECT @@test_component.int_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:17
SELECT @@global.test_component.int_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:18
SELECT @@global.test_component.bool_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:19
SELECT @@test_component.int_sys_var, @@test_component.bool_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:41
SELECT @@test_component.enum_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:46
SELECT @@test_component.str_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:53
SELECT @@test_component.uint_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:60
SELECT @@test_component.long_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:67
SELECT @@test_component.ulong_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:74
SELECT @@test_component.longlong_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg.test:81
SELECT @@test_component.ulonglong_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg_diff.test:110
SELECT @@test_component_int.int_sys_var;
--#
-- source: suite/service_sys_var_registration/t/rpl_sys_var_reg_diff.test:111
SELECT @@test_component_str.str_sys_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:13
SELECT @@test_component.int_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:15
SELECT @@global.test_component.int_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:16
SELECT @@global.test_component.bool_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:17
SELECT @@test_component.int_session_var, @@test_component.bool_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:43
SELECT @@test_component.enum_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:49
SELECT @@test_component.str_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:64
SELECT @@test_component.uint_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:72
SELECT @@test_component.long_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:79
SELECT @@test_component.ulong_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:86
SELECT @@test_component.longlong_session_var;
--#
-- source: suite/service_sys_var_registration/t/session_var_service.test:93
SELECT @@test_component.ulonglong_session_var;
--#
-- source: suite/service_sys_var_registration/t/sys_var_service.test:47
SELECT @@test_component.str_sys_var_default;
--#
-- source: suite/service_sys_var_registration/t/sys_var_service_3_comp.test:60
SELECT @@test_component_int.uint_sys_var;
--#
-- source: suite/service_sys_var_registration/t/sys_var_service_hidden_variable.test:10
SELECT @@test_component.hidden_int_sys_var;
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:21
SELECT myfunc_double();
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:22
SELECT myfunc_double(1);
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:23
SELECT myfunc_double(78654);
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:24
SELECT myfunc_int();
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:25
SELECT myfunc_int(5);
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:26
SELECT myfunc_int('MySQL V8.0');
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:29
INSERT INTO t1 values (1,1),(2,2);
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:33
CREATE TABLE t1(sum int, price float(24));
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:34
INSERT INTO t1 VALUES(100, 50.00), (100, 100.00);
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:35
SELECT avgcost(sum, price) from t1;
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:37
INSERT INTO t1 VALUES(100, 54.33), (200, 199.99);
--#
-- source: suite/service_udf_registration/t/udf_log_reg_3_func.test:78
select command_type,argument from mysql.general_log WHERE argument LIKE '%myfunc%';
--#
-- source: suite/service_udf_registration/t/udf_mix_old_new.test:21
select myfunc_int(5);
--#
-- source: suite/service_udf_registration/t/udf_mix_old_new.test:22
select myfunc_int('MySQL V8.0');
--#
-- source: suite/service_udf_registration/t/udf_old.test:61
SELECT myfunc_int(1);
--#
-- source: suite/service_udf_registration/t/udf_reg_same_func.test:7
select myfunc_int(5,6,9);
--#
-- source: suite/service_udf_registration/t/udf_reg_same_func.test:10
SELECT * FROM performance_schema.user_defined_functions
  WHERE udf_name IN('myfunc_int')
  ORDER BY udf_name;
--#
-- source: suite/service_udf_registration/t/udf_reg_unreg_3_func.test:7
SELECT * FROM performance_schema.user_defined_functions
  WHERE (udf_name LIKE 'myfunc%') or (udf_name LIKE 'avgcost%')
  ORDER BY udf_name;
--#
-- source: suite/service_udf_registration/t/udf_reg_unreg_permissions.test:17
SELECT component_urn from mysql.component;
--#
-- source: suite/service_udf_registration/t/udf_reg_unreg_permissions.test:67
SELECT udf_name,udf_return_type,udf_type,udf_library,udf_usage_count>0
       FROM performance_schema.user_defined_functions
       WHERE (udf_name LIKE 'myfunc%') or (udf_name LIKE 'avgcost%')
       ORDER BY udf_name;
--#
-- source: suite/service_udf_registration/t/udf_reg_unreg_single_func.test:26
SELECT udf_name,udf_usage_count FROM performance_schema.user_defined_functions
  WHERE udf_name= 'myfunc_int'
  ORDER BY udf_name;
--#
-- source: suite/service_udf_registration/t/udf_reg_unreg_single_func.test:39
select avgcost(price) from t1;
--#
-- source: suite/service_udf_registration/t/udf_reg_unreg_single_func.test:65
SELECT * FROM mysql.func;
--#
-- source: suite/service_udf_registration/t/udf_registration.test:10
SELECT * FROM performance_schema.user_defined_functions
  WHERE UDF_NAME IN('dynamic_udf', 'dynamic_agg')
  ORDER BY UDF_NAME;
--#
-- source: suite/service_udf_registration/t/udf_registration.test:15
SELECT dynamic_udf();
--#
-- source: suite/service_udf_registration/t/udf_registration.test:19
INSERT INTO t1 VALUES (1,1),(2,1),(3,2),(4,4);
--#
-- source: suite/service_udf_registration/t/udf_registration.test:22
SELECT dynamic_agg(a) FROM t1;
--#
-- source: suite/service_udf_registration/t/udf_registration.test:25
SELECT dynamic_agg(a) FROM t1 GROUP BY b;
--#
-- source: suite/service_udf_registration/t/udf_registration.test:48
SELECT UDF_NAME, UDF_USAGE_COUNT FROM performance_schema.user_defined_functions
  WHERE UDF_NAME IN('dynamic_udf', 'dynamic_agg')
  ORDER BY UDF_NAME;
--#
-- source: suite/service_udf_registration/t/udf_registration.test:72
SELECT dynamic_agg(a);
--#
-- source: suite/special/t/innodb_dedicated_server.test:95
SELECT VARIABLE_VALUE AS INNODB_DEDICATED_SERVER
  FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_dedicated_server';
--#
-- source: suite/special/t/innodb_dedicated_server.test:99
SELECT VARIABLE_VALUE/(1024*1024) AS BUFFER_POOL_SIZE_IN_MB
  FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_buffer_pool_size';
--#
-- source: suite/special/t/innodb_dedicated_server.test:103
SELECT VARIABLE_VALUE/(1024*1024) AS LOG_CAPACITY_IN_MB
  FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_redo_log_capacity';
--#
-- source: suite/special/t/innodb_dedicated_server.test:107
SELECT VARIABLE_VALUE AS INNODB_FLUSH_METHOD
  FROM performance_schema.global_variables
  WHERE VARIABLE_NAME='innodb_flush_method';
--#
-- source: suite/special/t/innodb_dedicated_server.test:167
select @final_pool_size_result;
--#
-- source: suite/special/t/innodb_dedicated_server.test:174
select @final_log_capacity_result;
--#
-- source: suite/special/t/innodb_dedicated_server.test:391
SELECT @@innodb_dedicated_server;
--#
-- source: suite/special/t/innodb_dedicated_server.test:394
SELECT local.innodb_dedicated_server;
--#
-- source: suite/special/t/innodb_dedicated_server.test:398
SELECT @@global.innodb_dedicated_server;
--#
-- source: suite/special/t/innodb_dedicated_server.test:413
select * from performance_schema.global_variables where variable_name='innodb_dedicated_server';
--#
-- source: suite/special/t/innodb_dedicated_server.test:414
select * from performance_schema.session_variables where variable_name='innodb_dedicated_server';
--#
-- source: suite/special/t/innodb_dedicated_server_no_o_direct_no_fsync.test:254
select VARIABLE_VALUE as INNODB_DEDICATED_SERVER from performance_schema.global_variables where VARIABLE_NAME='innodb_dedicated_server';
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_basic.test:8
SELECT @@GLOBAL.activate_mandatory_roles;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_basic.test:16
SELECT @@activate_mandatory_roles = @@GLOBAL.activate_mandatory_roles;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_basic.test:20
SELECT @@local.activate_mandatory_roles;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_basic.test:24
SELECT @@SESSION.activate_mandatory_roles;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:19
CREATE TABLE wl16597_db.mandatory_role(a INT);
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:20
CREATE TABLE wl16597_db.default_role(a INT);
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:21
CREATE TABLE wl16597_db.ordinary_role(a INT);
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:38
SELECT * FROM wl16597_db.mandatory_role;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:58
SELECT * FROM wl16597_db.default_role;
--#
-- source: suite/sys_vars/t/activate_mandatory_roles_func.test:62
SELECT * FROM wl16597_db.ordinary_role;
--#
-- source: suite/sys_vars/t/admin_address_basic.test:9
select @@global.admin_address;
--#
-- source: suite/sys_vars/t/admin_address_basic.test:11
select @@session.admin_address;
--#
-- source: suite/sys_vars/t/admin_address_basic.test:15
select * from performance_schema.global_variables where variable_name='admin_address';
--#
-- source: suite/sys_vars/t/admin_address_basic.test:16
select * from performance_schema.session_variables where variable_name='admin_address';
--#
-- source: suite/sys_vars/t/admin_address_basic.test:17
select * from performance_schema.variables_info where variable_name='admin_address';
--#
-- source: suite/sys_vars/t/admin_port_basic.test:10
select @@global.admin_port;
--#
-- source: suite/sys_vars/t/admin_port_basic.test:12
select @@session.admin_port;
--#
-- source: suite/sys_vars/t/admin_port_basic.test:19
select * from performance_schema.global_variables where variable_name='admin_port';
--#
-- source: suite/sys_vars/t/admin_port_basic.test:21
select * from performance_schema.session_variables where variable_name='admin_port';
--#
-- source: suite/sys_vars/t/admin_port_basic.test:23
select variable_name, min_value, max_value from performance_schema.variables_info where variable_name='admin_port';
--#
-- source: suite/sys_vars/t/admin_port_basic.test:54
SELECT @@admin_port;
--#
-- source: suite/sys_vars/t/admin_ssl_ca_basic.test:5
SELECT COUNT(@@GLOBAL.admin_ssl_ca);
--#
-- source: suite/sys_vars/t/admin_ssl_ca_basic.test:29
SELECT VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_ssl_ca';
--#
-- source: suite/sys_vars/t/admin_ssl_ca_basic.test:37
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='admin_ssl_ca';
--#
-- source: suite/sys_vars/t/admin_ssl_ca_basic.test:48
SELECT @@admin_ssl_ca = @@GLOBAL.admin_ssl_ca;
--#
-- source: suite/sys_vars/t/admin_ssl_ca_basic.test:58
SELECT COUNT(@@admin_ssl_ca);
--#
-- source: suite/sys_vars/t/admin_ssl_ca_basic.test:62
SELECT COUNT(@@local.admin_ssl_ca);
--#
-- source: suite/sys_vars/t/admin_ssl_ca_basic.test:66
SELECT COUNT(@@SESSION.admin_ssl_ca);
--#
-- source: suite/sys_vars/t/admin_ssl_capath_basic.test:5
SELECT COUNT(@@GLOBAL.admin_ssl_capath);
--#
-- source: suite/sys_vars/t/admin_ssl_capath_basic.test:29
SELECT VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_ssl_capath';
--#
-- source: suite/sys_vars/t/admin_ssl_capath_basic.test:37
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='admin_ssl_capath';
--#
-- source: suite/sys_vars/t/admin_ssl_capath_basic.test:48
SELECT @@admin_ssl_capath = @@GLOBAL.admin_ssl_capath;
--#
-- source: suite/sys_vars/t/admin_ssl_capath_basic.test:58
SELECT COUNT(@@admin_ssl_capath);
--#
-- source: suite/sys_vars/t/admin_ssl_capath_basic.test:62
SELECT COUNT(@@local.admin_ssl_capath);
--#
-- source: suite/sys_vars/t/admin_ssl_capath_basic.test:66
SELECT COUNT(@@SESSION.admin_ssl_capath);
--#
-- source: suite/sys_vars/t/admin_ssl_cert_basic.test:5
SELECT COUNT(@@GLOBAL.admin_ssl_cert);
--#
-- source: suite/sys_vars/t/admin_ssl_cert_basic.test:29
SELECT VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_ssl_cert';
--#
-- source: suite/sys_vars/t/admin_ssl_cert_basic.test:37
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='admin_ssl_cert';
--#
-- source: suite/sys_vars/t/admin_ssl_cert_basic.test:48
SELECT @@admin_ssl_cert = @@GLOBAL.admin_ssl_cert;
--#
-- source: suite/sys_vars/t/admin_ssl_cert_basic.test:58
SELECT COUNT(@@admin_ssl_cert);
--#
-- source: suite/sys_vars/t/admin_ssl_cert_basic.test:62
SELECT COUNT(@@local.admin_ssl_cert);
--#
-- source: suite/sys_vars/t/admin_ssl_cert_basic.test:66
SELECT COUNT(@@SESSION.admin_ssl_cert);
--#
-- source: suite/sys_vars/t/admin_ssl_cipher_basic.test:5
SELECT COUNT(@@GLOBAL.admin_ssl_cipher);
--#
-- source: suite/sys_vars/t/admin_ssl_cipher_basic.test:30
SELECT @@GLOBAL.admin_ssl_cipher = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_ssl_cipher';
--#
-- source: suite/sys_vars/t/admin_ssl_cipher_basic.test:40
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_ssl_cipher';
--#
-- source: suite/sys_vars/t/admin_ssl_cipher_basic.test:52
SELECT @@admin_ssl_cipher = @@GLOBAL.admin_ssl_cipher;
--#
-- source: suite/sys_vars/t/admin_ssl_cipher_basic.test:62
SELECT COUNT(@@admin_ssl_cipher);
--#
-- source: suite/sys_vars/t/admin_ssl_cipher_basic.test:66
SELECT COUNT(@@local.admin_ssl_cipher);
--#
-- source: suite/sys_vars/t/admin_ssl_cipher_basic.test:70
SELECT COUNT(@@SESSION.admin_ssl_cipher);
--#
-- source: suite/sys_vars/t/admin_ssl_cipher_basic.test:77
SELECT admin_ssl_cipher;
--#
-- source: suite/sys_vars/t/admin_ssl_crl_basic.test:5
SELECT COUNT(@@GLOBAL.admin_ssl_crl);
--#
-- source: suite/sys_vars/t/admin_ssl_crl_basic.test:29
SELECT VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_ssl_crl';
--#
-- source: suite/sys_vars/t/admin_ssl_crl_basic.test:37
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='admin_ssl_crl';
--#
-- source: suite/sys_vars/t/admin_ssl_crl_basic.test:48
SELECT @@admin_ssl_crl = @@GLOBAL.admin_ssl_crl;
--#
-- source: suite/sys_vars/t/admin_ssl_crl_basic.test:58
SELECT COUNT(@@admin_ssl_crl);
--#
-- source: suite/sys_vars/t/admin_ssl_crl_basic.test:62
SELECT COUNT(@@local.admin_ssl_crl);
--#
-- source: suite/sys_vars/t/admin_ssl_crl_basic.test:66
SELECT COUNT(@@SESSION.admin_ssl_crl);
--#
-- source: suite/sys_vars/t/admin_ssl_crlpath_basic.test:5
SELECT COUNT(@@GLOBAL.admin_ssl_crlpath);
--#
-- source: suite/sys_vars/t/admin_ssl_crlpath_basic.test:29
SELECT VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_ssl_crlpath';
--#
-- source: suite/sys_vars/t/admin_ssl_crlpath_basic.test:37
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='admin_ssl_crlpath';
--#
-- source: suite/sys_vars/t/admin_ssl_crlpath_basic.test:48
SELECT @@admin_ssl_crlpath = @@GLOBAL.admin_ssl_crlpath;
--#
-- source: suite/sys_vars/t/admin_ssl_crlpath_basic.test:58
SELECT COUNT(@@admin_ssl_crlpath);
--#
-- source: suite/sys_vars/t/admin_ssl_crlpath_basic.test:62
SELECT COUNT(@@local.admin_ssl_crlpath);
--#
-- source: suite/sys_vars/t/admin_ssl_crlpath_basic.test:66
SELECT COUNT(@@SESSION.admin_ssl_crlpath);
--#
-- source: suite/sys_vars/t/admin_ssl_key_basic.test:5
SELECT COUNT(@@GLOBAL.admin_ssl_key);
--#
-- source: suite/sys_vars/t/admin_ssl_key_basic.test:29
SELECT VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_ssl_key';
--#
-- source: suite/sys_vars/t/admin_ssl_key_basic.test:37
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='admin_ssl_key';
--#
-- source: suite/sys_vars/t/admin_ssl_key_basic.test:48
SELECT @@admin_ssl_key = @@GLOBAL.admin_ssl_key;
--#
-- source: suite/sys_vars/t/admin_ssl_key_basic.test:58
SELECT COUNT(@@admin_ssl_key);
--#
-- source: suite/sys_vars/t/admin_ssl_key_basic.test:62
SELECT COUNT(@@local.admin_ssl_key);
--#
-- source: suite/sys_vars/t/admin_ssl_key_basic.test:66
SELECT COUNT(@@SESSION.admin_ssl_key);
--#
-- source: suite/sys_vars/t/admin_tls_ciphersuites_basic.test:5
SELECT COUNT(@@GLOBAL.admin_tls_ciphersuites);
--#
-- source: suite/sys_vars/t/admin_tls_ciphersuites_basic.test:29
SELECT VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_tls_ciphersuites';
--#
-- source: suite/sys_vars/t/admin_tls_ciphersuites_basic.test:37
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='admin_tls_ciphersuites';
--#
-- source: suite/sys_vars/t/admin_tls_ciphersuites_basic.test:48
SELECT @@admin_tls_ciphersuites = @@GLOBAL.admin_tls_ciphersuites;
--#
-- source: suite/sys_vars/t/admin_tls_ciphersuites_basic.test:58
SELECT COUNT(@@admin_tls_ciphersuites);
--#
-- source: suite/sys_vars/t/admin_tls_ciphersuites_basic.test:62
SELECT COUNT(@@local.admin_tls_ciphersuites);
--#
-- source: suite/sys_vars/t/admin_tls_ciphersuites_basic.test:66
SELECT COUNT(@@SESSION.admin_tls_ciphersuites);
--#
-- source: suite/sys_vars/t/admin_tls_version_basic.test:5
SELECT COUNT(@@GLOBAL.admin_tls_version);
--#
-- source: suite/sys_vars/t/admin_tls_version_basic.test:29
SELECT @@GLOBAL.admin_tls_version = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='admin_tls_version';
--#
-- source: suite/sys_vars/t/admin_tls_version_basic.test:37
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='admin_tls_version';
--#
-- source: suite/sys_vars/t/admin_tls_version_basic.test:48
SELECT @@admin_tls_version = @@GLOBAL.admin_tls_version;
--#
-- source: suite/sys_vars/t/admin_tls_version_basic.test:58
SELECT COUNT(@@admin_tls_version);
--#
-- source: suite/sys_vars/t/admin_tls_version_basic.test:62
SELECT COUNT(@@local.admin_tls_version);
--#
-- source: suite/sys_vars/t/admin_tls_version_basic.test:66
SELECT COUNT(@@SESSION.admin_tls_version);
--#
-- source: suite/sys_vars/t/all_vars.test:47
create table t2 (variable_name text);
--#
-- source: suite/sys_vars/t/all_vars.test:52
insert into t2 select variable_name from performance_schema.global_variables;
--#
-- source: suite/sys_vars/t/all_vars.test:53
insert into t2 select variable_name from performance_schema.session_variables;
--#
-- source: suite/sys_vars/t/all_vars.test:62
update t2 set variable_name= replace(variable_name, "performance_schema_", "pfs_");
--#
-- source: suite/sys_vars/t/all_vars.test:63
update t2 set variable_name= replace(variable_name, "_history_long_", "_hl_");
--#
-- source: suite/sys_vars/t/all_vars.test:64
update t2 set variable_name= replace(variable_name, "_history_", "_h_");
--#
-- source: suite/sys_vars/t/all_vars.test:65
update t2 set variable_name= replace(variable_name, "_throttle_queries_not_using_indexes", "_throttle_qni");
--#
-- source: suite/sys_vars/t/all_vars.test:66
update t2 set variable_name= replace(variable_name, "lock_order_", "lo_");
--#
-- source: suite/sys_vars/t/all_vars.test:69
select variable_name as `There should be *no* long test name listed below:` from t2
  where length(variable_name) > 50;
--#
-- source: suite/sys_vars/t/all_vars.test:73
select variable_name as `There should be *no* variables listed below:` from t2
  left join t1 on variable_name=test_name where test_name is null ORDER BY variable_name;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:54
SELECT @@session.auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:63
SELECT @@global.auto_increment_increment = 1;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:66
SELECT @@session.auto_increment_increment = 1;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:138
SELECT @@global.auto_increment_increment = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='auto_increment_increment';
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:150
SELECT @@session.auto_increment_increment = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='auto_increment_increment';
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:174
SELECT @@auto_increment_increment = @@global.auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:184
SELECT @@auto_increment_increment = @@local.auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:185
SELECT @@local.auto_increment_increment = @@session.auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:194
SELECT @@auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:196
SELECT local.auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:198
SELECT session.auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_basic.test:200
SELECT auto_increment_increment = @@session.auto_increment_increment;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:40
CREATE TABLE t1
(
id INT NOT NULL auto_increment,
PRIMARY KEY (id),
name VARCHAR(30)
);
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:63
INSERT into t1(name) values('Record_1');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:70
INSERT into t1(name) values('Record_2');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:77
INSERT into t1(name) values('Record_5');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:91
SELECT @@global.auto_increment_increment = 10;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:92
SELECT @@session.auto_increment_increment = 10;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:97
INSERT into t1(name) values('Record_6');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:103
INSERT into t1(name) values('Record_8');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:104
INSERT into t1(name) values('Record_9');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:119
SELECT @@global.auto_increment_increment = 20;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:120
SELECT @@session.auto_increment_increment = 20;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:124
INSERT into t1(name) values('Record_10');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:146
SELECT @@session.auto_increment_increment = 2;
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:148
INSERT into t1(name) values('Record_11');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:149
INSERT into t1(name) values('Record_12');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:160
INSERT into t1(name) values('Record_13');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:161
INSERT into t1(name) values('Record_14');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:166
INSERT into t1(name) values('Record_15');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:167
INSERT into t1(name) values('Record_16');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:177
INSERT into t1(name) values('Record_17');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:178
INSERT into t1(name) values('Record_18');
--#
-- source: suite/sys_vars/t/auto_increment_increment_func.test:189
DROP table if exists t1;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:49
SELECT @@global.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:53
SELECT @@session.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:62
SELECT @@global.auto_increment_offset = 1;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:64
SELECT @@session.auto_increment_offset = 1;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:148
SELECT @@global.auto_increment_offset = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='auto_increment_offset';
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:160
SELECT @@session.auto_increment_offset = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='auto_increment_offset';
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:184
SELECT @@auto_increment_offset = @@global.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:194
SELECT @@auto_increment_offset = @@local.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:195
SELECT @@local.auto_increment_offset = @@session.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:204
SELECT @@auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:206
SELECT local.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:208
SELECT session.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_basic.test:210
SELECT auto_increment_offset = @@session.auto_increment_offset;
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:73
INSERT into t1(name) values('Record_3');
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:75
INSERT into t1(name) values('Record_4');
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:94
SELECT @@global.auto_increment_offset = 36;
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:95
SELECT @@session.auto_increment_offset = 36;
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:104
INSERT into t1(name) values('Record_7');
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:163
SELECT @@auto_increment_offset = -10;
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:173
INSERT into t1(name) values('Record_19');
--#
-- source: suite/sys_vars/t/auto_increment_offset_func.test:174
INSERT into t1(name) values('Record_20');
--#
-- source: suite/sys_vars/t/autocommit_basic.test:37
SELECT @start_value;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:55
SELECT @@autocommit = 1;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:115
SELECT IF(@@session.autocommit, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='autocommit';
--#
-- source: suite/sys_vars/t/autocommit_basic.test:127
SELECT IF(@@autocommit, "ON", "OFF") = VARIABLE_VALUE
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='autocommit';
--#
-- source: suite/sys_vars/t/autocommit_basic.test:160
SELECT @@autocommit = @@local.autocommit;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:161
SELECT @@local.autocommit = @@session.autocommit;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:164
SELECT @@session.autocommit = @@autocommit;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:175
SELECT local.autocommit;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:177
SELECT session.autocommit;
--#
-- source: suite/sys_vars/t/autocommit_basic.test:179
SELECT autocommit = @@session.autocommit;
--#
-- source: suite/sys_vars/t/autocommit_func.test:31
CREATE TABLE t1
(
id INT NOT NULL auto_increment,
PRIMARY KEY (id),
name varchar(30)
) ENGINE = INNODB;
--#
-- source: suite/sys_vars/t/autocommit_func.test:107
UPDATE t1 set name = 'Record_12' where name = 'Record_1';
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:47
SELECT @@global.automatic_sp_privileges;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:56
SELECT @@global.automatic_sp_privileges = TRUE;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:108
SELECT @@session.automatic_sp_privileges;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:117
SELECT IF(@@global.automatic_sp_privileges, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='automatic_sp_privileges';
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:149
SELECT @@automatic_sp_privileges = @@global.automatic_sp_privileges;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:158
SET local.automatic_sp_privileges = 1;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:160
SELECT local.automatic_sp_privileges;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:162
SET global.automatic_sp_privileges = 1;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:164
SELECT global.automatic_sp_privileges;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_basic.test:166
SELECT automatic_sp_privileges;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_func.test:30
CREATE TABLE t1 (a varchar(200));
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_func.test:32
INSERT INTO t1 VALUES('Procedure Executed.');
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_func.test:55
CREATE PROCEDURE testProc ()
BEGIN
SELECT * FROM t1;
END;|

delimiter ;|

CALL testProc();
--echo Expecting SELECT executed




--echo ** Connection default**
connection default;
SET GLOBAL automatic_sp_privileges = FALSE;

--echo ** Connecting using userTest1 **
connect (conUser1,localhost,userTest1,,);
--echo ** Connection conUser1 **
connection conUser1;

delimiter;
--#
-- source: suite/sys_vars/t/automatic_sp_privileges_func.test:79
CREATE PROCEDURE testProc1 ()
BEGIN
SELECT * FROM t1;
END;|

delimiter ;|

--echo
--echo Expected error access denied
--error ER_PROCACCESS_DENIED_ERROR
CALL testProc1();

--echo
--echo Expected error access denied
--error ER_PROCACCESS_DENIED_ERROR
ALTER PROCEDURE testProc1 COMMENT 'My Comment';

--echo
--echo Expected error access denied
--error ER_PROCACCESS_DENIED_ERROR
DROP PROCEDURE testProc1;

--echo ** Connection default **
connection default;

GRANT EXECUTE, ALTER ROUTINE ON PROCEDURE testProc1 TO 'userTest1'@'localhost';

--echo ** Connection conUser1 **
connection conUser1;

CALL testProc1();
--echo Expecting seelect executed

ALTER PROCEDURE testProc1 COMMENT 'My Comment';

--echo



--echo ** Cleanup **
--echo ** Connection default **
connection default;

--echo disconnecting connections
disconnect conUser;
disconnect conUser1;

SET GLOBAL automatic_sp_privileges = @global_automatic_sp_privileges;





--error 0,ER_NONEXISTING_PROC_GRANT
REVOKE EXECUTE, ALTER ROUTINE ON PROCEDURE testProc FROM 'userTest'@'localhost';

--error 0,ER_NONEXISTING_PROC_GRANT
REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'userTest'@'localhost';

REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'userTest1'@'localhost';

--disable_warnings
DROP PROCEDURE testProc;
--enable_warnings
DROP PROCEDURE testProc1;

DROP USER 'userTest'@'localhost';
DROP USER 'userTest1'@'localhost';

DROP TABLE t1;
--#
-- source: suite/sys_vars/t/back_log_basic.test:4
select @@global.back_log;
--#
-- source: suite/sys_vars/t/back_log_basic.test:6
select @@session.back_log;
--#
-- source: suite/sys_vars/t/back_log_basic.test:10
select * from performance_schema.global_variables where variable_name='back_log';
--#
-- source: suite/sys_vars/t/back_log_basic.test:11
select * from performance_schema.session_variables where variable_name='back_log';
--#
-- source: suite/sys_vars/t/basedir_basic.test:28
SELECT COUNT(@@GLOBAL.basedir);
--#
-- source: suite/sys_vars/t/basedir_basic.test:53
SELECT @@GLOBAL.basedir = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='basedir';
--#
-- source: suite/sys_vars/t/basedir_basic.test:63
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='basedir';
--#
-- source: suite/sys_vars/t/basedir_basic.test:75
SELECT @@basedir = @@GLOBAL.basedir;
--#
-- source: suite/sys_vars/t/basedir_basic.test:85
SELECT COUNT(@@basedir);
--#
-- source: suite/sys_vars/t/basedir_basic.test:89
SELECT COUNT(@@local.basedir);
--#
-- source: suite/sys_vars/t/basedir_basic.test:93
SELECT COUNT(@@SESSION.basedir);
--#
-- source: suite/sys_vars/t/basedir_basic.test:100
SELECT basedir;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:47
SELECT @@big_tables;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:99
SELECT @@global.big_tables;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:108
SELECT IF(@@big_tables, "ON", "OFF") = VARIABLE_VALUE 
FROM performance_schema.session_variables 
WHERE VARIABLE_NAME='big_tables';
--#
-- source: suite/sys_vars/t/big_tables_basic.test:142
SELECT @@big_tables = @@session.big_tables;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:144
SELECT @@big_tables = @@local.big_tables and @@local.big_tables = @@session.big_tables;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:154
SET local.big_tables = 1;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:156
SELECT local.big_tables;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:158
SET session.big_tables = 1;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:160
SELECT session.big_tables;
--#
-- source: suite/sys_vars/t/big_tables_basic.test:162
select big_tables;
--#
-- source: suite/sys_vars/t/bind_address_basic.test:15
SELECT COUNT(@@GLOBAL.bind_address);
--#
-- source: suite/sys_vars/t/bind_address_basic.test:40
SELECT VARIABLE_VALUE = ''
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='bind_address';
--#
-- source: suite/sys_vars/t/bind_address_basic.test:50
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='bind_address';
--#
-- source: suite/sys_vars/t/bind_address_basic.test:62
SELECT @@bind_address is NULL AND @@GLOBAL.bind_address is NULL;
--#
-- source: suite/sys_vars/t/bind_address_basic.test:65
SELECT @@bind_address is NOT NULL AND @@GLOBAL.bind_address is NOT NULL;
--#
-- source: suite/sys_vars/t/bind_address_basic.test:75
SELECT COUNT(@@bind_address);
--#
-- source: suite/sys_vars/t/bind_address_basic.test:79
SELECT COUNT(@@local.bind_address);
--#
-- source: suite/sys_vars/t/bind_address_basic.test:83
SELECT COUNT(@@SESSION.bind_address);
--#
-- source: suite/sys_vars/t/bind_address_basic.test:90
SELECT bind_address;
--#
-- source: suite/sys_vars/t/binlog_cache_size_basic.test:57
SELECT @@global.binlog_cache_size = 32768;
--#
-- source: suite/sys_vars/t/binlog_cache_size_basic.test:153
SELECT @@global.binlog_cache_size = VARIABLE_VALUE FROM performance_schema.global_variables WHERE VARIABLE_NAME='binlog_cache_size';
--#
-- source: suite/sys_vars/t/binlog_cache_size_basic.test:173
SELECT @@binlog_cache_size = @@global.binlog_cache_size;
--#
-- source: suite/sys_vars/t/binlog_cache_size_basic.test:183
SET global.binlog_cache_size = 1;
--#
-- source: suite/sys_vars/t/binlog_cache_size_basic.test:185
SELECT global.binlog_cache_size;
--#
-- source: suite/sys_vars/t/binlog_cache_size_basic.test:187
SELECT binlog_cache_size;
--#
-- source: suite/sys_vars/t/binlog_cache_size_basic.test:189
SELECT @@session.binlog_cache_size;
--#
-- source: suite/sys_vars/t/binlog_checksum_basic.test:8
select @@global.binlog_checksum as 'must be CRC32 by default';
--#
-- source: suite/sys_vars/t/binlog_direct_non_transactional_updates_basic.test:19
SELECT @@GLOBAL.binlog_direct_non_transactional_updates;
--#
-- source: suite/sys_vars/t/binlog_direct_non_transactional_updates_basic.test:27
SELECT COUNT(@@GLOBAL.binlog_direct_non_transactional_updates);
--#
-- source: suite/sys_vars/t/binlog_direct_non_transactional_updates_basic.test:30
SELECT COUNT(@@SESSION.binlog_direct_non_transactional_updates);
--#
-- source: suite/sys_vars/t/binlog_direct_non_transactional_updates_basic.test:41
SELECT @@SESSION.binlog_direct_non_transactional_updates;
--#
-- source: suite/sys_vars/t/binlog_direct_non_transactional_updates_basic.test:49
SELECT
IF(@@GLOBAL.binlog_direct_non_transactional_updates, "ON", "OFF") = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='binlog_direct_non_transactional_updates';
--#
-- source: suite/sys_vars/t/binlog_direct_non_transactional_updates_basic.test:60
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='binlog_direct_non_transactional_updates';
