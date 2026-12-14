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
-- source: t/create.test:774
create table t2 select * from t1;
--#
-- source: t/create.test:776
create table if not exists t2 select * from t1;
--#
-- source: t/create.test:804
create temporary table t2 select * from t1;
--#
-- source: t/create.test:805
create temporary table if not exists t2 select * from t1;
--#
-- source: t/create.test:814
create table t1 (upgrade int);
--#
-- source: t/create.test:832
create table t1(a int not null, b int not null, primary key (a, b));
--#
-- source: t/create.test:834
create table t2(a int not null, b int not null, c int not null, primary key (a),
                constraint fk_bug26104 foreign key (b,c) references t1(a));
--#
-- source: t/create.test:845
create table t1(f1 int,f2 int);
--#
-- source: t/create.test:848
create table t2 select sql_big_result f1,count(f2) from t1 group by f1;
--#
-- source: t/create.test:858
CREATE TABLE t1(c1 VARCHAR(33), KEY USING BTREE (c1));
--#
-- source: t/create.test:862
CREATE TABLE t1(c1 VARCHAR(33), KEY (c1) USING BTREE);
--#
-- source: t/create.test:868
CREATE TABLE t1(c1 VARCHAR(33), KEY USING BTREE (c1) USING HASH) ENGINE=MEMORY;
--#
-- source: t/create.test:872
CREATE TABLE t1(c1 VARCHAR(33), KEY USING HASH (c1) USING BTREE) ENGINE=MEMORY;
--#
-- source: t/create.test:885
CREATE TABLE t1 (a INTEGER AUTO_INCREMENT PRIMARY KEY, b INTEGER NOT NULL);
--#
-- source: t/create.test:886
INSERT IGNORE INTO t1 (b) VALUES (5);
--#
-- source: t/create.test:903
CREATE TABLE t2 (a INT);
--#
-- source: t/create.test:905
INSERT INTO t1 VALUES (1),(2),(3);
--#
-- source: t/create.test:906
INSERT INTO t2 VALUES (1),(2),(3);
--#
-- source: t/create.test:908
CREATE VIEW v1 AS SELECT t1.a FROM t1, t2;
--#
-- source: t/create.test:910
CREATE TABLE v1 AS SELECT * FROM t1;
--#
-- source: t/create.test:921
CREATE TABLE t1 (a int, b int);
--#
-- source: t/create.test:922
insert into t1 values (1,1),(1,2);
--#
-- source: t/create.test:931
CREATE TABLE t2 (a int, b int, primary key (a));
--#
-- source: t/create.test:933
INSERT INTO t2 select * from t1;
--#
-- source: t/create.test:941
CREATE TEMPORARY TABLE t2 (a int, b int, primary key (a)) ENGINE=InnoDB;
--#
-- source: t/create.test:998
select TABLE_NAME from information_schema.tables where
table_schema='test' order by TABLE_NAME;
--#
-- source: t/create.test:1001
select COLUMN_NAME from information_schema.columns where
table_schema='test' order by COLUMN_NAME;
--#
-- source: t/create.test:1004
select INDEX_NAME from information_schema.statistics where
table_schema='test' order by INDEX_NAME;
--#
-- source: t/create.test:1007
select TABLE_NAME from information_schema.views where
table_schema='test' order by TABLE_NAME;
--#
-- source: t/create.test:1015
select TRIGGER_NAME from information_schema.triggers where
trigger_schema='test';
--#
-- source: t/create.test:1028
select ROUTINE_NAME from information_schema.routines where
routine_schema='test';
--#
-- source: t/create.test:1070
create table t1 as select 1;
--#
-- source: t/create.test:1071
create table t2 as select f1() from t1;
--#
-- source: t/create.test:1078
create table t1 like information_schema.processlist;
--#
-- source: t/create.test:1082
create temporary table t1 like information_schema.processlist;
--#
-- source: t/create.test:1088
create table t1 as select * from information_schema.character_sets;
--#
-- source: t/create.test:1109
CREATE TABLE t1(
  c1 INT DEFAULT 12 COMMENT 'column1',
  c2 INT NULL COMMENT 'column2',
  c3 INT NOT NULL COMMENT 'column3',
  c4 VARCHAR(255) CHARACTER SET utf8mb3 NOT NULL DEFAULT 'a',
  c5 VARCHAR(255) COLLATE utf8mb3_unicode_ci NULL DEFAULT 'b',
  c6 VARCHAR(255))
  COLLATE latin1_bin;
--#
-- source: t/create.test:1124
CREATE TABLE t2 AS SELECT * FROM t1;
--#
-- source: t/create.test:1149
DROP TABLE IF EXISTS t3;
--#
-- source: t/create.test:1154
CREATE TABLE t1(c1 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, c2 TIMESTAMP NOT NULL DEFAULT '0000-00-00 00:00:00');
--#
-- source: t/create.test:1161
CREATE TABLE t2(c1 TIMESTAMP, c2 TIMESTAMP DEFAULT 0);
--#
-- source: t/create.test:1167
CREATE TABLE t2(c1 TIMESTAMP NULL);
--#
-- source: t/create.test:1200
CREATE TABLE t1(c1 YEAR DEFAULT 2008, c2 YEAR DEFAULT 0);
--#
-- source: t/create.test:1234
create table `me:i`(id int);
--#
-- source: t/create.test:1235
drop table `me:i`;
--#
-- source: t/create.test:1253
create table t1 (a int) transactional=0;
--#
-- source: t/create.test:1255
create table t2 (a int) page_checksum=1;
--#
-- source: t/create.test:1275
CREATE TABLE B (
  pk INTEGER AUTO_INCREMENT,
  int_key INTEGER NOT NULL,
  PRIMARY KEY (pk),
  KEY (int_key)
);
--#
-- source: t/create.test:1282
INSERT IGNORE INTO B VALUES ('9', '9');
--#
-- source: t/create.test:1299
INSERT INTO t1 (pk, int_key) SELECT `pk` , `int_key` FROM B ;
--#
-- source: t/create.test:1311
DROP TABLE B;
--#
-- source: t/create.test:1322
CREATE TABLE t1(f1 integer);
--#
-- source: t/create.test:1328
CREATE TABLE t1 SELECT 1 AS f2;
--#
-- source: t/create.test:1334
CREATE TABLE t2(f1 integer);
--#
-- source: t/create.test:1337
CREATE TABLE t1 LIKE t2;
--#
-- source: t/create.test:1347
CREATE TEMPORARY TABLE t1 (a INT);
--#
-- source: t/create.test:1350
CREATE TEMPORARY TABLE t2 (a INT);
--#
-- source: t/create.test:1351
CREATE VIEW t2 AS SELECT 1;
--#
-- source: t/create.test:1353
CREATE TABLE t3 (a INT);
--#
-- source: t/create.test:1354
CREATE TEMPORARY TABLE t3 SELECT 1;
--#
-- source: t/create.test:1356
CREATE TEMPORARY TABLE t4 (a INT);
--#
-- source: t/create.test:1357
CREATE TABLE t4 AS SELECT 1;
--#
-- source: t/create.test:1360
DROP TABLE t1, t3, t4;
--#
-- source: t/create.test:1361
DROP VIEW t2;
--#
-- source: t/create.test:1368
CREATE TEMPORARY TABLE t2 (ID INT);
--#
-- source: t/create.test:1372
CREATE TEMPORARY TABLE t1 (ID INT);
--#
-- source: t/create.test:1373
CREATE TABLE IF NOT EXISTS t1 (ID INT);
--#
-- source: t/create.test:1385
CREATE TABLE IF NOT EXISTS t1 SELECT * FROM t2;
--#
-- source: t/create.test:1395
CREATE TABLE t1 SELECT * FROM t2;
--#
-- source: t/create.test:1417
create table t1 (dt datetime default '2008-02-31 00:00:00');
--#
-- source: t/create.test:1426
create table t2 like t1;
--#
-- source: t/create.test:1441
CREATE TABLE t2 (id int);
--#
-- source: t/create.test:1443
INSERT INTO t2 VALUES (2), (2);
--#
-- source: t/create.test:1445
CREATE VIEW v1 AS SELECT id FROM t2;
--#
-- source: t/create.test:1452
CREATE TEMPORARY TABLE tt1 AS SELECT id FROM t2;
--#
-- source: t/create.test:1455
SELECT * FROM tt1;
--#
-- source: t/create.test:1502
create view v1 as select a from t1;
--#
-- source: t/create.test:1507
select * from v1;
--#
-- source: t/create.test:1522
create temporary table if not exists t1 select 2 as a;
--#
-- source: t/create.test:1525
create temporary table if not exists t1 select 3 as a;
--#
-- source: t/create.test:1534
create table t2 (a int unique);
--#
-- source: t/create.test:1535
create view t1 as select a from t2;
--#
-- source: t/create.test:1536
insert into t1 (a) values (1);
--#
-- source: t/create.test:1560
drop view t1;
--#
-- source: t/create.test:1561
create view t1 as select a + 5 as a from t2;
--#
-- source: t/create.test:1565
update t1 set a=3 where a=2;
--#
-- source: t/create.test:1592
create view t1 as select 1 as a;
--#
-- source: t/create_if_not_exists.test:93
CREATE VIEW IF NOT EXISTS v1 (v1_a) AS SELECT a FROM t1;
--#
-- source: t/create_if_not_exists.test:98
CREATE VIEW v1 (v1_a) AS SELECT a FROM t1;
--#
-- source: t/create_if_not_exists.test:101
CREATE VIEW IF NOT EXISTS t1 (t2_b) AS SELECT b FROM t2;
--#
-- source: t/create_if_not_exists.test:109
ALTER VIEW IF NOT EXISTS v1 (t2_b) AS SELECT b FROM t2;
--#
-- source: t/create_if_not_exists.test:113
CREATE VIEW t1 AS SELECT b from t2;
--#
-- source: t/create_if_not_exists.test:117
CREATE TABLE v1 (c INT);
--#
-- source: t/create_if_not_exists.test:121
CREATE VIEW v1 AS SELECT * FROM invalid_table_name;
--#
-- source: t/create_if_not_exists.test:123
CREATE VIEW v1 AS SELECT invalid_column_name FROM t1;
--#
-- source: t/create_myisam.test:13
create table t1 (i int) engine=myisam max_rows=100000000000;
--#
-- source: t/create_myisam.test:27
CREATE TABLE t3(c1 DATETIME NOT NULL) ENGINE=MYISAM;
--#
-- source: t/create_myisam.test:28
INSERT INTO t3 VALUES (0);
--#
-- source: t/create_not_windows.test:13
drop table if exists `about:text`;
--#
-- source: t/create_not_windows.test:15
create table `about:text` ( 
_id int not null auto_increment,
`about:text` varchar(255) not null default '',
primary key (_id)
);
--#
-- source: t/create_not_windows.test:25
drop table `about:text`;
--#
-- source: t/create_ps_protocol.test:15
CREATE TABLE t2 SELECT SQL_BIG_RESULT f1, COUNT(f2) FROM t1 GROUP BY f1;
--#
-- source: t/create_select_atomic.test:99
CREATE TABLE t0 (f1 INT PRIMARY KEY);
--#
-- source: t/create_select_atomic.test:100
INSERT INTO t0 VALUES (1),(2),(3),(4);
--#
-- source: t/create_select_atomic.test:111
CREATE TABLE t1 AS SELECT * FROM t0;
--#
-- source: t/create_select_foreign_key.test:89
DROP TABLE myisam_table1;
--#
-- source: t/create_select_foreign_key.test:90
DROP TABLE myisam_table2;
--#
-- source: t/create_select_foreign_key.test:102
CREATE TABLE innodb_table2 as SELECT m, 4 FROM innodb_table1;
--#
-- source: t/create_select_foreign_key.test:105
DROP TABLE innodb_table1;
--#
-- source: t/create_select_foreign_key.test:106
DROP TABLE innodb_table2;
--#
-- source: t/create_select_foreign_key.test:158
CREATE TABLE parent (f1 INT PRIMARY KEY);
--#
-- source: t/create_select_foreign_key.test:159
CREATE TABLE child (f1 INT PRIMARY KEY, f2 INT,
                    FOREIGN KEY (f2) REFERENCES parent(f1));
--#
-- source: t/create_select_foreign_key.test:161
INSERT INTO parent VALUES (1), (2);
--#
-- source: t/create_select_foreign_key.test:162
INSERT Into child VALUES (1,1);
--#
-- source: t/create_select_foreign_key.test:164
INSERT Into child VALUES (3,3);
--#
-- source: t/create_select_foreign_key.test:179
DELETE FROM t0 WHERE f1 = 1;
--#
-- source: t/create_select_foreign_key.test:187
INSERT INTO self_referencing_table VALUES (2,1), (3, NULL), (4,3);
--#
-- source: t/create_select_foreign_key.test:190
DELETE FROM self_referencing_table WHERE pk=1;
--#
-- source: t/create_select_foreign_key.test:191
SELECT pk, fk FROM self_referencing_table ORDER BY pk;
--#
-- source: t/create_select_foreign_key.test:193
DELETE FROM self_referencing_table WHERE pk=3;
--#
-- source: t/create_select_foreign_key.test:194
DELETE FROM self_referencing_table WHERE pk=4;
--#
-- source: t/create_select_foreign_key.test:199
DROP TABLE self_referencing_table;
--#
-- source: t/create_select_tmp.test:15
CREATE TABLE t1 ( a int );
--#
-- source: t/create_select_tmp.test:16
INSERT INTO t1 VALUES (1),(2),(1);
--#
-- source: t/create_w_max_indexes_64.test:12
create table t1 (
  c1 int, c2 int, c3 int, c4 int, c5 int, c6 int, c7 int, c8 int,
  c9 int, c10 int, c11 int, c12 int, c13 int, c14 int, c15 int, c16 int,

 key a001_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a002_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a003_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a004_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a005_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a006_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a007_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a008_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a009_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),

 key a010_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a011_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a012_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a013_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a014_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a015_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a016_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a017_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a018_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a019_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),

 key a020_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a021_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a022_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a023_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a024_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a025_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a026_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a027_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a028_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a029_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),

 key a030_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a031_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a032_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a033_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a034_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a035_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a036_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a037_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a038_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a039_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),

 key a040_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a041_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a042_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a043_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a044_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a045_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a046_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a047_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a048_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a049_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),

 key a050_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a051_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a052_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a053_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a054_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a055_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a056_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a057_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a058_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a059_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),

 key a060_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a061_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a062_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a063_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16),
 key a064_long_123456789_123456789_123456789_123456789_123456789_1234 (
  c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16)
);
--#
-- source: t/create_w_max_indexes_64.test:160
create table t1 (c1 int, c2 int, c3 int, c4 int, c5 int, c6 int, c7 int, 
c8 int, c9 int, c10 int, c11 int, c12 int, c13 int, c14 int, c15 int, c16 int);
--#
-- source: t/create_w_max_indexes_64.test:317
create table t1 (c1 int, c2 int, c3 int, c4 int, c5 int, c6 int, c7 int, 
c8 int, c9 int, c10 int, c11 int, c12 int, c13 int, c14 int, c15 int, 
c16 int, c17 int);
--#
-- source: t/csv.test:11
drop table if exists t1,t2,t3,t4;
--#
-- source: t/csv.test:14
CREATE TABLE t1 (
  Period smallint(4) unsigned zerofill DEFAULT '0000' NOT NULL,
  Varor_period smallint(4) unsigned DEFAULT '0' NOT NULL
) ENGINE = CSV;
--#
-- source: t/csv.test:21
select period from t1;
--#
-- source: t/csv.test:29
CREATE TABLE t2 (
  auto int not null,
  fld1 int(6) unsigned zerofill DEFAULT '000000' NOT NULL,
  companynr tinyint(2) unsigned zerofill DEFAULT '00' NOT NULL,
  fld3 char(30) DEFAULT '' NOT NULL,
  fld4 char(35) DEFAULT '' NOT NULL,
  fld5 char(35) DEFAULT '' NOT NULL,
  fld6 char(4) DEFAULT '' NOT NULL
) ENGINE = CSV;
--#
-- source: t/csv.test:1249
select t2.fld3 from t2 where companynr = 58 and fld3 like "%imaginable%";
--#
-- source: t/csv.test:1250
select fld3 from t2 where fld3 like "%cultivation" ;
--#
-- source: t/csv.test:1256
select t2.fld3,companynr from t2 where companynr = 57+1 order by fld3;
--#
-- source: t/csv.test:1257
select fld3,companynr from t2 where companynr = 58 order by fld3;
--#
-- source: t/csv.test:1259
select fld3 from t2 order by fld3 desc limit 10;
--#
-- source: t/csv.test:1260
select fld3 from t2 order by fld3 desc limit 5;
--#
-- source: t/csv.test:1261
select fld3 from t2 order by fld3 desc limit 5,5;
--#
-- source: t/csv.test:1267
UPDATE t2 SET fld3="foo" WHERE fld3="b%";
--#
-- source: t/csv.test:1268
select fld3 from t2;
--#
-- source: t/csv.test:1275
UPDATE t2 SET fld3="bar" WHERE fld3="s%";
--#
-- source: t/csv.test:1282
DELETE FROM t2 WHERE fld3="r%";
--#
-- source: t/csv.test:1283
SELECT fld3 FROM t2;
--#
-- source: t/csv.test:1289
DELETE FROM t2 WHERE fld3="d%" ORDER BY RAND();
--#
-- source: t/csv.test:1321
DROP TABLE IF EXISTS bug13894;
--#
-- source: t/csv.test:1324
CREATE TABLE bug13894 ( val integer not null ) ENGINE = CSV;
--#
-- source: t/csv.test:1325
INSERT INTO bug13894 VALUES (5);
--#
-- source: t/csv.test:1326
INSERT INTO bug13894 VALUES (10);
--#
-- source: t/csv.test:1327
INSERT INTO bug13894 VALUES (11);
--#
-- source: t/csv.test:1329
SELECT * FROM bug13894;
--#
-- source: t/csv.test:1330
UPDATE  bug13894 SET val=6 WHERE val=10;
--#
-- source: t/csv.test:1332
DROP TABLE bug13894;
--#
-- source: t/csv.test:1339
DROP TABLE IF EXISTS bug14672;
--#
-- source: t/csv.test:1342
CREATE TABLE bug14672 (c1 integer not null) engine = CSV;
--#
-- source: t/csv.test:1343
INSERT INTO bug14672 VALUES (1), (2), (3);
--#
-- source: t/csv.test:1344
SELECT * FROM bug14672;
--#
-- source: t/csv.test:1345
DELETE FROM bug14672 WHERE c1 = 2;
--#
-- source: t/csv.test:1347
INSERT INTO bug14672 VALUES (4);
--#
-- source: t/csv.test:1349
INSERT INTO bug14672 VALUES (5);
--#
-- source: t/csv.test:1351
DROP TABLE bug14672;
--#
-- source: t/csv.test:1359
CREATE TABLE test_concurrent_insert ( val integer not null ) ENGINE = CSV;
--#
-- source: t/csv.test:1370
INSERT INTO test_concurrent_insert VALUES (1);
--#
-- source: t/csv.test:1371
SELECT * FROM test_concurrent_insert;
--#
-- source: t/csv.test:1382
INSERT INTO test_concurrent_insert VALUES (2);
--#
-- source: t/csv.test:1387
DROP TABLE test_concurrent_insert;
--#
-- source: t/csv.test:1398
CREATE TABLE test_repair_table ( val integer not null ) ENGINE = CSV;
--#
-- source: t/csv.test:1403
DROP TABLE test_repair_table;
--#
-- source: t/csv.test:1410
CREATE TABLE test_repair_table2 ( val integer not null ) ENGINE = CSV;
--#
-- source: t/csv.test:1418
SELECT * from test_repair_table2;
--#
-- source: t/csv.test:1425
DROP TABLE test_repair_table2;
--#
-- source: t/csv.test:1429
CREATE TABLE test_repair_table3 ( val integer not null ) ENGINE = CSV;
--#
-- source: t/csv.test:1438
SELECT * FROM test_repair_table3;
--#
-- source: t/csv.test:1439
DROP TABLE test_repair_table3;
--#
-- source: t/csv.test:1443
CREATE TABLE test_repair_table4 (
  num int not null,
  magic_no int(4) unsigned zerofill DEFAULT '0000' NOT NULL,
  company_name char(30) DEFAULT '' NOT NULL,
  founded char(4) DEFAULT '' NOT NULL
) ENGINE = CSV;
--#
-- source: t/csv.test:1452
SELECT * FROM test_repair_table4;
--#
-- source: t/csv.test:1457
INSERT INTO test_repair_table4 VALUES (2,101,'SAP','1972');
--#
-- source: t/csv.test:1458
INSERT INTO test_repair_table4 VALUES (1,101,'Microsoft','1978');
--#
-- source: t/csv.test:1459
INSERT INTO test_repair_table4 VALUES (2,101,'MySQL','1995');
--#
-- source: t/csv.test:1471
DROP TABLE test_repair_table4;
--#
-- source: t/csv.test:1475
CREATE TABLE test_repair_table5 (
  num int not null,
  magic_no int(4) unsigned zerofill DEFAULT '0000' NOT NULL,
  company_name char(30) DEFAULT '' NOT NULL,
  founded char(4) DEFAULT '' NOT NULL
) ENGINE = CSV;
--#
-- source: t/csv.test:1490
SELECT * FROM test_repair_table5;
--#
-- source: t/csv.test:1491
INSERT INTO test_repair_table5 VALUES (1, 102, "CORRECT", 1876);
--#
-- source: t/csv.test:1504
INSERT INTO test_repair_table5 VALUES (1, 102, "CORRECT2", 1876);
--#
-- source: t/csv.test:1517
DROP TABLE test_repair_table5;
--#
-- source: t/csv.test:1523
create table t1 (a int not null) engine=csv;
--#
-- source: t/csv.test:1524
insert t1 values (1);
--#
-- source: t/csv.test:1529
insert t1 values (1),(2);
--#
-- source: t/csv.test:1532
insert t1 values (1),(2),(3);
--#
-- source: t/csv.test:1536
insert t1 values (1),(2),(3),(4);
--#
-- source: t/csv.test:1538
select count(*) from t1;
--#
-- source: t/csv.test:1541
insert t1 values (1),(2),(3),(4),(5);
--#
-- source: t/csv.test:1551
create table t1 (v varchar(32) not null) engine=csv;
--#
-- source: t/csv.test:1565
update t1 set i=3 where v = 'abc';
--#
-- source: t/csv.test:1569
select * from t1 where i between 2 and 4 and v in ('def','3r4f','abc');
--#
-- source: t/csv.test:1584
create table bug15205 (val int(11) not null) engine=csv;
--#
-- source: t/csv.test:1585
create table bug15205_2 (val int(11) not null) engine=csv;
--#
-- source: t/csv.test:1590
select * from bug15205;
--#
-- source: t/csv.test:1591
select * from bug15205_2;
--#
-- source: t/csv.test:1596
drop table bug15205;
--#
-- source: t/csv.test:1597
drop table bug15205_2;
--#
-- source: t/csv.test:1604
create table t1 (
  c varchar(1) not null,
  name varchar(64) not null
) character set latin1 engine=csv;
--#
-- source: t/csv.test:1608
insert into t1 values (0xC0,'LATIN CAPITAL LETTER A WITH GRAVE');
--#
-- source: t/csv.test:1609
insert into t1 values (0xE0,'LATIN SMALL LETTER A WITH GRAVE');
--#
-- source: t/csv.test:1610
insert into t1 values (0xEE,'LATIN SMALL LETTER I WITH CIRCUMFLEX');
--#
-- source: t/csv.test:1611
insert into t1 values (0xFE,'LATIN SMALL LETTER THORN');
--#
-- source: t/csv.test:1612
insert into t1 values (0xF7,'DIVISION SIGN');
--#
-- source: t/csv.test:1613
insert into t1 values (0xFF,'LATIN SMALL LETTER Y WITH DIAERESIS');
--#
-- source: t/csv.test:1614
select hex(c), c, name from t1 order by 1;
--#
-- source: t/csv.test:1624
create table bug22080_1 (id int not null,string varchar(64) not null) Engine=CSV;
--#
-- source: t/csv.test:1625
create table bug22080_2 (id int not null,string varchar(64) not null) Engine=CSV;
--#
-- source: t/csv.test:1626
create table bug22080_3 (id int not null,string varchar(64) not null) Engine=CSV;
--#
-- source: t/csv.test:1627
insert into bug22080_1 values(1,'string');
--#
-- source: t/csv.test:1628
insert into bug22080_1 values(2,'string');
--#
-- source: t/csv.test:1629
insert into bug22080_1 values(3,'string');
--#
-- source: t/csv.test:1656
create table float_test (id float not null,string varchar(64) not null) Engine=CSV;
--#
-- source: t/csv.test:1657
insert into float_test values(1.0,'string');
--#
-- source: t/csv.test:1658
insert into float_test values(2.23,'serg.g');
--#
-- source: t/csv.test:1659
insert into float_test values(0.03,'string');
--#
-- source: t/csv.test:1660
insert into float_test values(0.19,'string');
--#
-- source: t/csv.test:1661
insert into float_test values(.67,'string');
--#
-- source: t/csv.test:1662
insert into float_test values(9.67,'string');
--#
-- source: t/csv.test:1663
select * from float_test;
--#
-- source: t/csv.test:1665
drop table float_test;
--#
-- source: t/csv.test:1670
create table t1(a blob not null, b int not null) engine=csv;
--#
-- source: t/csv.test:1671
insert into t1 values('a', 1);
--#
-- source: t/csv.test:1673
update t1 set b=2;
--#
-- source: t/csv.test:1680
create table t1(a int not null) engine=csv;
--#
-- source: t/csv.test:1681
insert into t1 values(-1), (-123.34), (2), (-23);
--#
-- source: t/csv.test:1686
create table t1(a int not null, b int not null) engine=csv;
--#
-- source: t/csv.test:1705
insert into t1 values (0), (1), (2);
--#
-- source: t/csv.test:1706
delete from t1 limit 2;
--#
-- source: t/csv.test:1718
create table t1(a datetime not null) engine=csv;
--#
-- source: t/csv.test:1722
create table t1(a set('foo','bar') not null) engine=csv;
--#
-- source: t/csv.test:1726
create table t1(a varchar(32) not null) engine=csv;
--#
-- source: t/csv.test:1734
create table t1(a blob not null) engine=csv;
--#
-- source: t/csv.test:1738
create table t1(a bit(1) not null) engine=csv;
--#
-- source: t/csv.test:1740
select BIN(a) from t1;
--#
-- source: t/csv.test:1744
create table t1(a enum('foo','bar') default null) engine=csv;
--#
-- source: t/csv.test:1746
create table t1(a enum('foo','bar') default 'foo') engine=csv;
--#
-- source: t/csv.test:1748
create table t1(a enum('foo','bar') default 'foo' not null) engine=csv;
--#
-- source: t/csv.test:1758
CREATE TABLE t1(a INT) ENGINE=CSV;
--#
-- source: t/csv.test:1764
create table t1 (c1 tinyblob not null) engine=csv;
--#
-- source: t/csv.test:1765
insert into t1 values("This");
--#
-- source: t/csv.test:1767
update t1 set c1="That" where c1="This";
--#
-- source: t/csv.test:1793
CREATE TABLE t1 (e enum('foo','bar') NOT NULL) ENGINE = CSV;
--#
-- source: t/csv.test:1796
INSERT IGNORE INTO t1 VALUES(0);
--#
-- source: t/csv.test:1797
INSERT IGNORE INTO t1 VALUES(3);
--#
-- source: t/csv.test:1798
INSERT IGNORE INTO t1 VALUES(-1);
--#
-- source: t/csv.test:1815
CREATE TABLE t1(c1 INT NOT NULL, c2 VARCHAR(50) NOT NULL) ENGINE=csv;
--#
-- source: t/csv.test:1888
CREATE TABLE t(j JSON NOT NULL) ENGINE = CSV;
--#
-- source: t/csv.test:1889
INSERT INTO t VALUES ('{"a": 1, "b": 2}');
--#
-- source: t/csv_alter_table.test:22
CREATE TABLE t1 (a int NOT NULL) ENGINE = CSV;
--#
-- source: t/csv_alter_table.test:23
ALTER TABLE t1 ADD COLUMN b CHAR(5) NOT NULL;
--#
-- source: t/csv_alter_table.test:25
ALTER TABLE t1 DROP COLUMN b;
--#
-- source: t/csv_alter_table.test:45
ALTER TABLE t1 ADD COLUMN b CHAR(5);
--#
-- source: t/csv_myisam.test:14
CREATE TABLE `bug21328` (
  `col1` int(11) NOT NULL,
  `col2` int(11) NOT NULL,
  `col3` int(11) NOT NULL
) ENGINE=CSV;
--#
-- source: t/csv_myisam.test:19
insert into bug21328 values (1,0,0);
--#
-- source: t/csv_myisam.test:21
drop table bug21328;
--#
-- source: t/csv_not_null.test:25
CREATE TABLE t1 (a int) ENGINE = CSV;
--#
-- source: t/csv_not_null.test:32
CREATE TABLE t2 (a int NOT NULL, b char(20)) ENGINE = CSV;
--#
-- source: t/csv_not_null.test:46
CREATE TABLE t1 (a int NOT NULL, b blob NOT NULL, c CHAR(20) NOT NULL, 
d VARCHAR(20) NOT NULL, e enum('foo','bar') NOT NULL,f DATE NOT NULL) 
ENGINE = CSV;
--#
-- source: t/csv_not_null.test:61
INSERT INTO t1 VALUES(0,'abc','def','ghi','bar','1999-12-31');
--#
-- source: t/csv_not_null.test:65
INSERT INTO t1 VALUES(NULL,'ab','a','b','foo','2007-01-01');
--#
-- source: t/csv_not_null.test:83
CREATE TABLE t1 (a int NOT NULL, b char(10) NOT NULL) ENGINE = CSV;
--#
-- source: t/csv_not_null.test:89
UPDATE t1 set b = 'new_value' where a = 0;
--#
-- source: t/csv_not_null.test:92
UPDATE t1 set b = NULL where b = 'new_value';
--#
-- source: t/ctype_ascii.test:6
select 'e'='`';
--#
-- source: t/ctype_ascii.test:7
select 'y'='~';
--#
-- source: t/ctype_ascii.test:8
create table t1 (a char(1) character set ascii);
--#
-- source: t/ctype_ascii.test:9
insert into t1 (a) values (' '), ('a'), ('b'), ('c'), ('d'), ('e'), ('f'), ('g'), ('h'), ('i'), ('j'), ('k'), ('l'), ('m'), ('n'), ('o'), ('p'), ('q'), ('r'), ('s'), ('t'), ('u'), ('v'), ('w'), ('x'), ('y'), ('z'), ('A'), ('B'), ('C'), ('D'), ('E'), ('F'), ('G'), ('H'), ('I'), ('J'), ('K'), ('L'), ('M'), ('N'), ('O'), ('P'), ('Q'), ('R'), ('S'), ('T'), ('U'), ('V'), ('W'), ('X'), ('Y'), ('Z'), ('!'), ('@'), ('#'), ('$'), ('%'), ('^'), ('&'), ('*'), ('('), (')'), ('_'), ('+'), ('`'), ('~'), ('1'), ('2'), ('3'), ('4'), ('5'), ('6'), ('7'), ('8'), ('9'), ('0'), ('['), (']'), ('\\'), ('|'), ('}'), ('{'), ('"'), (':'), (''''), (';'), ('/'), ('.'), (','), ('?'), ('>'), ('<'), ('\n'), ('\t'), ('\a'), ('\f'), ('\v');
--#
-- source: t/ctype_ascii.test:29
CREATE TABLE t1 (v VARCHAR(10) CHARACTER SET ASCII);
--#
-- source: t/ctype_ascii.test:32
INSERT INTO t1 VALUES(0xe5);
--#
-- source: t/ctype_ascii.test:33
SELECT HEX(v) FROM t1;
--#
-- source: t/ctype_big5.test:36
CREATE TABLE t1 (a text) character set big5;
--#
-- source: t/ctype_big5.test:44
CREATE TABLE t1 (a CHAR(50) CHARACTER SET big5 NOT NULL, FULLTEXT(a));
--#
-- source: t/ctype_big5.test:45
INSERT INTO t1 VALUES(0xA741ADCCA66EB6DC20A7DAADCCABDCA66E);
--#
-- source: t/ctype_big5.test:53
create table t1 (a char character set big5);
--#
-- source: t/ctype_big5.test:54
insert into t1 values (0xF9D6),(0xF9D7),(0xF9D8),(0xF9D9);
--#
-- source: t/ctype_big5.test:55
insert into t1 values (0xF9DA),(0xF9DB),(0xF9DC);
--#
-- source: t/ctype_big5.test:81
create table t1 (a blob);
--#
-- source: t/ctype_big5.test:82
insert into t1 values (0xEE00);
--#
-- source: t/ctype_big5.test:110
CREATE TABLE t1 (b VARCHAR(2));
--#
-- source: t/ctype_big5.test:111
INSERT INTO t1 VALUES ('0'),('1'),('2'),('3'),('4'),('5'),('6'),('7');
--#
-- source: t/ctype_big5.test:112
INSERT INTO t1 VALUES ('8'),('9'),('A'),('B'),('C'),('D'),('E'),('F');
--#
-- source: t/ctype_big5.test:116
CREATE TEMPORARY TABLE head AS SELECT concat(b1.b, b2.b) AS head FROM t1 b1, t1 b2;
--#
-- source: t/ctype_big5.test:117
CREATE TEMPORARY TABLE tail AS SELECT concat(b1.b, b2.b) AS tail FROM t1 b1, t1 b2;
--#
-- source: t/ctype_big5.test:123
CREATE TABLE t1 AS
SELECT concat(head, tail) AS code, ' ' AS a
FROM head, tail
WHERE (head BETWEEN '80' AND 'FF') AND (tail BETWEEN '20' AND 'FF')
ORDER BY head, tail;
--#
-- source: t/ctype_big5.test:137
UPDATE IGNORE t1 SET a=unhex(code) ORDER BY code;
--#
-- source: t/ctype_big5.test:139
SELECT COUNT(*) FROM t1 WHERE a<>'';
--#
-- source: t/ctype_big5.test:143
SELECT code, hex(a), hex(upper(a)), hex(lower(a))
FROM t1
WHERE hex(a)<>hex(upper(a)) OR hex(a)<>hex(lower(a));
--#
-- source: t/ctype_big5.test:151
SELECT code, HEX(a) FROM t1
WHERE HEX(CAST(LOWER(a) AS CHAR CHARACTER SET utf8mb3)) <>
      HEX(LOWER(CAST(a AS CHAR CHARACTER SET utf8mb3))) ORDER BY code;
--#
-- source: t/ctype_big5.test:158
SELECT code, HEX(a) FROM t1
WHERE HEX(CAST(UPPER(a) AS CHAR CHARACTER SET utf8mb3)) <>
      HEX(UPPER(CAST(a AS CHAR CHARACTER SET utf8mb3))) ORDER BY code;
--#
-- source: t/ctype_binary_myisam.test:16
SELECT @@collation_connection;
--#
-- source: t/ctype_binary_myisam.test:19
CREATE TABLE t1 (a MEDIUMINT NULL) ENGINE=MYISAM;
--#
-- source: t/ctype_binary_myisam.test:20
INSERT INTO t1 VALUES (1234567);
--#
-- source: t/ctype_binary_myisam.test:21
SELECT GROUP_CONCAT(IFNULL(a,'')) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:22
SELECT GROUP_CONCAT(IF(a,a,'')) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:23
SELECT GROUP_CONCAT(CASE WHEN a THEN a ELSE '' END) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:25
SELECT COALESCE(a,'') FROM t1 GROUP BY 1;
--#
-- source: t/ctype_binary_myisam.test:29
CREATE TABLE t2 AS
SELECT
  CONCAT(a),
  IFNULL(a,''),
  IF(a,a,''),
  CASE WHEN a THEN a ELSE '' END,
  COALESCE(a,'')
FROM t1;
--#
-- source: t/ctype_binary_myisam.test:43
CREATE TABLE t2 AS SELECT CONCAT_WS(1,2,3) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:47
CREATE TABLE t2 AS SELECT INSERT(1133,3,0,22) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:51
CREATE TABLE t2 AS SELECT LCASE(a) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:55
CREATE TABLE t2 AS SELECT UCASE(a) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:59
CREATE TABLE t2 AS SELECT REPEAT(1,2) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:63
CREATE TABLE t2 AS SELECT LEFT(123,2) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:67
CREATE TABLE t2 AS SELECT RIGHT(123,2) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:71
CREATE TABLE t2 AS SELECT LTRIM(123) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:75
CREATE TABLE t2 AS SELECT RTRIM(123) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:79
CREATE TABLE t2 AS SELECT ELT(1,111,222,333) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:83
CREATE TABLE t2 AS SELECT REPLACE(111,2,3) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:87
CREATE TABLE t2 AS SELECT SUBSTRING_INDEX(111,111,1) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:91
CREATE TABLE t2 AS SELECT MAKE_SET(111,222,3) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:95
CREATE TABLE t2 AS SELECT SOUNDEX(1) FROM t1;
--#
-- source: t/ctype_binary_myisam.test:99
CREATE TABLE t2 AS SELECT EXPORT_SET(1,'ST_Y','N','',8);
--#
-- source: t/ctype_collate.test:10
CREATE TABLE t1 (
  latin1_f CHAR(32) NOT NULL
) charset latin1;
--#
-- source: t/ctype_collate.test:15
CREATE TABLE t2 (
  latin1_f CHAR(32) CHARACTER SET latin1 COLLATE koi8r_general_ci NOT NULL
);
--#
-- source: t/ctype_collate.test:20
CREATE TABLE t2 (
  latin1_f CHAR(32) CHARACTER SET latin1 COLLATE some_non_existing_col NOT NULL
);
--#
-- source: t/ctype_collate.test:25
INSERT INTO t1 (latin1_f) VALUES (_latin1'A');
--#
-- source: t/ctype_collate.test:26
INSERT INTO t1 (latin1_f) VALUES (_latin1'a');
--#
-- source: t/ctype_collate.test:28
INSERT INTO t1 (latin1_f) VALUES (_latin1'AD');
--#
-- source: t/ctype_collate.test:29
INSERT INTO t1 (latin1_f) VALUES (_latin1'ad');
--#
-- source: t/ctype_collate.test:31
INSERT INTO t1 (latin1_f) VALUES (_latin1'AE');
--#
-- source: t/ctype_collate.test:32
INSERT INTO t1 (latin1_f) VALUES (_latin1'ae');
--#
-- source: t/ctype_collate.test:34
INSERT INTO t1 (latin1_f) VALUES (_latin1'AF');
--#
-- source: t/ctype_collate.test:35
INSERT INTO t1 (latin1_f) VALUES (_latin1'af');
--#
-- source: t/ctype_collate.test:43
INSERT INTO t1 (latin1_f) VALUES (_latin1'B');
--#
-- source: t/ctype_collate.test:44
INSERT INTO t1 (latin1_f) VALUES (_latin1'b');
--#
-- source: t/ctype_collate.test:46
INSERT INTO t1 (latin1_f) VALUES (_latin1'U');
--#
-- source: t/ctype_collate.test:47
INSERT INTO t1 (latin1_f) VALUES (_latin1'u');
--#
-- source: t/ctype_collate.test:49
INSERT INTO t1 (latin1_f) VALUES (_latin1'UE');
--#
-- source: t/ctype_collate.test:50
INSERT INTO t1 (latin1_f) VALUES (_latin1'ue');
--#
-- source: t/ctype_collate.test:55
INSERT INTO t1 (latin1_f) VALUES (_latin1'SS');
--#
-- source: t/ctype_collate.test:56
INSERT INTO t1 (latin1_f) VALUES (_latin1'ss');
--#
-- source: t/ctype_collate.test:59
INSERT INTO t1 (latin1_f) VALUES (_latin1'Y');
--#
-- source: t/ctype_collate.test:60
INSERT INTO t1 (latin1_f) VALUES (_latin1'y');
--#
-- source: t/ctype_collate.test:62
INSERT INTO t1 (latin1_f) VALUES (_latin1'Z');
--#
-- source: t/ctype_collate.test:63
INSERT INTO t1 (latin1_f) VALUES (_latin1'z');
--#
-- source: t/ctype_collate.test:68
SELECT latin1_f FROM t1 ORDER BY latin1_f, hex(latin1_f);
--#
-- source: t/ctype_collate.test:69
SELECT latin1_f FROM t1 ORDER BY latin1_f COLLATE latin1_swedish_ci, hex(latin1_f);
--#
-- source: t/ctype_collate.test:70
SELECT latin1_f FROM t1 ORDER BY latin1_f COLLATE latin1_german2_ci, hex(latin1_f);
--#
-- source: t/ctype_collate.test:71
SELECT latin1_f FROM t1 ORDER BY latin1_f COLLATE latin1_general_ci, hex(latin1_f);
--#
-- source: t/ctype_collate.test:72
SELECT latin1_f FROM t1 ORDER BY latin1_f COLLATE latin1_bin;
--#
-- source: t/ctype_collate.test:74
SELECT latin1_f FROM t1 ORDER BY latin1_f COLLATE koi8r_general_ci;
--#
-- source: t/ctype_collate.test:79
SELECT latin1_f COLLATE latin1_swedish_ci AS latin1_f_as FROM t1 ORDER BY latin1_f_as, hex(latin1_f_as);
--#
-- source: t/ctype_collate.test:80
SELECT latin1_f COLLATE latin1_german2_ci AS latin1_f_as FROM t1 ORDER BY latin1_f_as, hex(latin1_f_as);
--#
-- source: t/ctype_collate.test:81
SELECT latin1_f COLLATE latin1_general_ci AS latin1_f_as FROM t1 ORDER BY latin1_f_as, hex(latin1_f_as);
--#
-- source: t/ctype_collate.test:82
SELECT latin1_f COLLATE latin1_bin        AS latin1_f_as FROM t1 ORDER BY latin1_f_as;
--#
-- source: t/ctype_collate.test:84
SELECT latin1_f COLLATE koi8r_general_ci  AS latin1_f_as FROM t1 ORDER BY latin1_f_as;
--#
-- source: t/ctype_collate.test:90
SELECT latin1_f,count(*) FROM t1 GROUP BY latin1_f ORDER BY latin1_f;
--#
-- source: t/ctype_collate.test:93
SELECT latin1_f,count(*) FROM t1 GROUP BY latin1_f COLLATE latin1_swedish_ci ORDER BY latin1_f COLLATE latin1_swedish_ci;
--#
-- source: t/ctype_collate.test:95
SELECT latin1_f,count(*) FROM t1 GROUP BY latin1_f COLLATE latin1_german2_ci ORDER BY latin1_f COLLATE latin1_german2_ci;
--#
-- source: t/ctype_collate.test:97
SELECT latin1_f,count(*) FROM t1 GROUP BY latin1_f COLLATE latin1_general_ci ORDER BY latin1_f COLLATE latin1_general_ci;
--#
-- source: t/ctype_collate.test:98
SELECT latin1_f,count(*) FROM t1 GROUP BY latin1_f COLLATE latin1_bin ORDER BY latin1_f COLLATE latin1_bin;
--#
-- source: t/ctype_collate.test:100
SELECT latin1_f,count(*) FROM t1 GROUP BY latin1_f COLLATE koi8r_general_ci;
--#
-- source: t/ctype_collate.test:107
SELECT DISTINCT latin1_f                           FROM t1;
--#
-- source: t/ctype_collate.test:110
SELECT DISTINCT latin1_f COLLATE latin1_swedish_ci FROM t1;
--#
-- source: t/ctype_collate.test:113
SELECT DISTINCT latin1_f COLLATE latin1_german2_ci FROM t1;
--#
-- source: t/ctype_collate.test:116
SELECT DISTINCT latin1_f COLLATE latin1_general_ci FROM t1;
--#
-- source: t/ctype_collate.test:119
SELECT DISTINCT latin1_f COLLATE latin1_bin        FROM t1;
--#
-- source: t/ctype_collate.test:121
SELECT DISTINCT latin1_f COLLATE koi8r             FROM t1;
--#
-- source: t/ctype_collate.test:127
SELECT MAX(k COLLATE latin1_german2_ci)
FROM t1
WHERE
SELECT *
FROM t1 
WHERE (_latin1'Mu"ller' COLLATE latin1_german2_ci) = k 
HAVING
SELECT *
FROM t1 
HAVING (_latin1'Mu"ller' COLLATE latin1_german2_ci) = k;
--#
-- source: t/ctype_collate.test:168
SELECT charset(_latin1 'a'),collation(_latin1 'a'),coercibility('a'),'a'='A';
--#
-- source: t/ctype_collate.test:169
explain SELECT charset('a'),collation('a'),coercibility('a'),'a'='A';
--#
-- source: t/ctype_collate.test:180
CREATE TABLE t1 
(s1 CHAR(5) COLLATE latin1_german1_ci,
 s2 CHAR(5) COLLATE latin1_swedish_ci);
--#
-- source: t/ctype_collate.test:184
SELECT * FROM t1 WHERE s1 = s2;
--#
-- source: t/ctype_collate.test:188
CREATE TABLE t1
(s1 CHAR(5) COLLATE latin1_german1_ci,
 s2 CHAR(5) COLLATE latin1_swedish_ci,
 s3 CHAR(5) COLLATE latin1_bin);
--#
-- source: t/ctype_collate.test:192
INSERT INTO t1 VALUES ('a','A','A');
--#
-- source: t/ctype_collate.test:195
SELECT * FROM t1 WHERE s1 = s3;
--#
-- source: t/ctype_collate.test:196
SELECT * FROM t1 WHERE s2 = s3;
--#
-- source: t/ctype_collate.test:206
create table t1 (a varchar(1) character set latin1 collate latin1_general_ci);
--#
-- source: t/ctype_collate.test:207
insert into t1 values ('A'),('a'),('B'),('b'),('C'),('c');
--#
-- source: t/ctype_collate.test:208
select * from t1 where a > _latin1 'B' collate latin1_bin;
--#
-- source: t/ctype_collate.test:209
select * from t1 where a <> _latin1 'B' collate latin1_bin;
--#
-- source: t/ctype_collate.test:210
create index i on t1 (a);
--#
-- source: t/ctype_collate.test:216
CREATE TABLE t1 
(s1 char(10) COLLATE latin1_german1_ci,
 s2 char(10) COLLATE latin1_swedish_ci,
 KEY(s1),
 KEY(s2));
--#
-- source: t/ctype_collate.test:222
INSERT INTO t1 VALUES ('a','a');
--#
-- source: t/ctype_collate.test:223
INSERT INTO t1 VALUES ('b','b');
--#
-- source: t/ctype_collate.test:224
INSERT INTO t1 VALUES ('c','c');
--#
-- source: t/ctype_collate.test:225
INSERT INTO t1 VALUES ('d','d');
--#
-- source: t/ctype_collate.test:226
INSERT INTO t1 VALUES ('e','e');
--#
-- source: t/ctype_collate.test:227
INSERT INTO t1 VALUES ('f','f');
--#
-- source: t/ctype_collate.test:228
INSERT INTO t1 VALUES ('g','g');
--#
-- source: t/ctype_collate.test:229
INSERT INTO t1 VALUES ('h','h');
--#
-- source: t/ctype_collate.test:230
INSERT INTO t1 VALUES ('i','i');
--#
-- source: t/ctype_collate.test:231
INSERT INTO t1 VALUES ('j','j');
--#
-- source: t/ctype_collate.test:234
EXPLAIN SELECT * FROM t1 WHERE s1='a';
--#
-- source: t/ctype_collate.test:235
EXPLAIN SELECT * FROM t1 WHERE s2='a';
--#
-- source: t/ctype_collate.test:236
EXPLAIN SELECT * FROM t1 WHERE s1='a' COLLATE latin1_german1_ci;
--#
-- source: t/ctype_collate.test:238
EXPLAIN SELECT * FROM t1 WHERE s2='a' COLLATE latin1_german1_ci;
--#
-- source: t/ctype_collate.test:240
EXPLAIN SELECT * FROM t1 WHERE s1 BETWEEN 'a' AND 'b' COLLATE latin1_german1_ci;
--#
-- source: t/ctype_collate.test:242
EXPLAIN SELECT * FROM t1 WHERE s2 BETWEEN 'a' AND 'b' COLLATE latin1_german1_ci;
--#
-- source: t/ctype_collate.test:244
EXPLAIN SELECT * FROM t1 WHERE s1 IN  ('a','b' COLLATE latin1_german1_ci);
--#
-- source: t/ctype_collate.test:246
EXPLAIN SELECT * FROM t1 WHERE s2 IN  ('a','b' COLLATE latin1_german1_ci);
--#
-- source: t/ctype_collate.test:248
EXPLAIN SELECT * FROM t1 WHERE s1 LIKE 'a' COLLATE latin1_german1_ci;
--#
-- source: t/ctype_collate.test:250
EXPLAIN SELECT * FROM t1 WHERE s2 LIKE 'a' COLLATE latin1_german1_ci;
--#
-- source: t/ctype_collate.test:260
create table t1(f1 varchar(10) character set latin2 collate latin2_hungarian_ci, key(f1));
--#
-- source: t/ctype_collate.test:261
insert into t1 set f1=0x3F3F9DC73F;
--#
-- source: t/ctype_collate.test:262
insert into t1 set f1=0x3F3F1E563F;
--#
-- source: t/ctype_collate.test:263
insert into t1 set f1=0x3F3F;
--#
-- source: t/ctype_collate.test:271
create table t1 (a varchar(2) character set latin7 collate latin7_general_ci,key(a));
--#
-- source: t/ctype_collate.test:272
insert into t1 set a=0x4c20;
--#
-- source: t/ctype_collate.test:273
insert into t1 set a=0x6c;
--#
-- source: t/ctype_collate.test:274
insert into t1 set a=0x4c98;
--#
-- source: t/ctype_collate.test:282
select least(_latin1'a',_latin2'b',_latin5'c' collate latin5_turkish_ci);
--#
-- source: t/ctype_collate.test:283
create table t1 charset latin1
select least(_latin1'a',_latin2'b',_latin5'c' collate latin5_turkish_ci) as f1;
--#
-- source: t/ctype_collate.test:291
select case _latin1'a' when _latin2'b' then 1 when _latin5'c' collate
latin5_turkish_ci then 2 else 3 end;
--#
-- source: t/ctype_collate.test:294
select concat(_latin1'a',_latin2'b',_latin5'c' collate latin5_turkish_ci);
--#
-- source: t/ctype_collate.test:308
CREATE FUNCTION `getText`() RETURNS varchar(20) CHARSET latin1
BEGIN
  RETURN "Testtext";
END;//
DELIMITER ;//
SELECT getText(), CHARSET(getText()), COLLATION(getText()), COERCIBILITY(getText());
--error ER_CANT_AGGREGATE_NCOLLATIONS
CREATE TABLE t1 AS SELECT ' - ' AS a UNION SELECT getText();
DROP FUNCTION getText;
--echo 
--echo 
--echo 
DELIMITER;
--#
-- source: t/ctype_cp1250_ch.test:26
CREATE TABLE t1 (a char(16)) character set cp1250 collate cp1250_czech_cs;
--#
-- source: t/ctype_cp1250_ch.test:27
INSERT INTO t1 VALUES ('');
--#
-- source: t/ctype_cp1250_ch.test:28
SELECT a, length(a), a='', a=' ', a='  ' FROM t1;
--#
-- source: t/ctype_cp1250_ch.test:34
CREATE TABLE t1 (
  popisek varchar(30) collate cp1250_general_ci NOT NULL default '',
 PRIMARY KEY  (`popisek`)
);
--#
-- source: t/ctype_cp1250_ch.test:38
INSERT INTO t1 VALUES ('2005-01-1');
--#
-- source: t/ctype_cp1250_ch.test:39
SELECT * FROM t1 WHERE popisek = '2005-01-1';
--#
-- source: t/ctype_cp1250_ch.test:40
SELECT * FROM t1 WHERE popisek LIKE '2005-01-1';
--#
-- source: t/ctype_cp1250_ch.test:47
CREATE TABLE t1
(
 id  INT AUTO_INCREMENT PRIMARY KEY,
 str VARCHAR(32)  CHARACTER SET cp1250 COLLATE cp1250_czech_cs NOT NULL default '',
 UNIQUE KEY (str)
);
--#
-- source: t/ctype_cp1250_ch.test:54
INSERT INTO t1 VALUES (NULL, 'a');
--#
-- source: t/ctype_cp1250_ch.test:55
INSERT INTO t1 VALUES (NULL, 'aa');
--#
-- source: t/ctype_cp1250_ch.test:56
INSERT INTO t1 VALUES (NULL, 'aaa');
--#
-- source: t/ctype_cp1250_ch.test:57
INSERT INTO t1 VALUES (NULL, 'aaaa');
--#
-- source: t/ctype_cp1250_ch.test:58
INSERT INTO t1 VALUES (NULL, 'aaaaa');
--#
-- source: t/ctype_cp1250_ch.test:59
INSERT INTO t1 VALUES (NULL, 'aaaaaa');
--#
-- source: t/ctype_cp1250_ch.test:60
INSERT INTO t1 VALUES (NULL, 'aaaaaaa');
--#
-- source: t/ctype_cp1250_ch.test:61
select * from t1 where str like 'aa%';
--#
-- source: t/ctype_cp1250_ch.test:68
create table t1 (a varchar(15) collate cp1250_czech_cs NOT NULL, primary key(a));
--#
-- source: t/ctype_cp1251.test:16
create table t1 (a varchar(10) not null) character set cp1251;
--#
-- source: t/ctype_cp1251.test:17
insert into t1 values ("a"),("ab"),("abc");
--#
-- source: t/ctype_cp1251.test:19
select a, left(a,1) as b from t1;
--#
-- source: t/ctype_cp1251.test:20
select a, left(a,1) as b from t1 group by a;
--#
-- source: t/ctype_cp1251.test:21
SELECT DISTINCT RIGHT(a,1) from t1;
--#
-- source: t/ctype_cp1251.test:27
create table t1 (a char(3) binary, b binary(3)) character set cp1251;
--#
-- source: t/ctype_cp1251.test:40
create table t1 (
 a varchar(16) character set cp1251 collate cp1251_bin not null,
 b int(10) default null,
 primary key(a)
) charset=cp1251;
--#
-- source: t/ctype_cp1251.test:45
insert into t1 (a) values ('air'),
  ('we'),('g'),('we_toshko'), ('s0urce'),('we_ivo'),('we_iliyan'),
  ('we_martin'),('vw_grado'),('vw_vasko'),('tn_vili'),('tn_kalina'),
  ('tn_fakira'),('vw_silvia'),('vw_starshi'),('vw_geo'),('vw_b0x1');
--#
-- source: t/ctype_cp1251.test:50
SELECT * FROM t1 WHERE a LIKE 'we_%' ORDER BY a;
--#
-- source: t/ctype_cp1251.test:82
CREATE TABLE t1 (test1 INT, test2 VARCHAR(255));
--#
-- source: t/ctype_cp1251.test:84
SELECT COALESCE(IF(test1=1, 1, NULL), test2) FROM t1;
--#
-- source: t/ctype_cp1251.test:85
SELECT COALESCE(IF(test1=1, NULL, 1), test2) FROM t1;
--#
-- source: t/ctype_cp932.test:13
CREATE TABLE t1 (a VARCHAR(10) COLLATE cp932_bin);
--#
-- source: t/ctype_cp932_binlog_stm.test:18
CREATE TABLE t4 (s1 CHAR(50) CHARACTER SET latin1,
                 s2 CHAR(50) CHARACTER SET cp932,
                 d DECIMAL(10,2));
--#
-- source: t/ctype_cp932_binlog_stm.test:29
SELECT HEX(s1),HEX(s2),d FROM t4;
--#
-- source: t/ctype_cp932_binlog_stm.test:37
CREATE TABLE t1 (a varchar(16)) character set cp932;
--#
-- source: t/ctype_cp932_binlog_stm.test:38
INSERT INTO t1 VALUES (0x8372835E),(0x8352835E);
--#
-- source: t/ctype_cp932_binlog_stm.test:39
SELECT hex(a), hex(lower(a)), hex(upper(a)) FROM t1 ORDER BY binary(a);
--#
-- source: t/ctype_cp932_binlog_stm.test:74
CREATE TABLE t1 AS
SELECT concat(head, tail) AS code, ' ' AS a
FROM head, tail
WHERE (head BETWEEN '80' AND 'FF') AND (head NOT BETWEEN 'A1' AND 'DF')
AND (tail BETWEEN '20' AND 'FF')
ORDER BY head, tail;
--#
-- source: t/ctype_cp932_binlog_stm.test:84
INSERT t1 (code) SELECT head FROM head
WHERE (head BETWEEN 'A1' AND 'DF')
ORDER BY head;
--#
-- source: t/ctype_cp932_binlog_stm.test:96
SELECT COUNT(*) FROM t1 WHERE a<>'' AND OCTET_LENGTH(a)=1;
--#
-- source: t/ctype_cp932_binlog_stm.test:97
SELECT COUNT(*) FROM t1 WHERE a<>'' AND OCTET_LENGTH(a)=2;
--#
-- source: t/ctype_cp932_binlog_stm.test:101
SELECT code, hex(upper(a)), hex(lower(a)),a, upper(a), lower(a) FROM t1
WHERE hex(a)<>hex(upper(a)) OR hex(a)<>hex(lower(a))
ORDER BY code;
--#
-- source: t/ctype_cp932_binlog_stm.test:109
SELECT * FROM t1
WHERE HEX(CAST(LOWER(a) AS CHAR CHARACTER SET utf8mb3)) <>
      HEX(LOWER(CAST(a AS CHAR CHARACTER SET utf8mb3))) ORDER BY code;
--#
-- source: t/ctype_cp932_binlog_stm.test:115
SELECT * FROM t1
WHERE HEX(CAST(UPPER(a) AS CHAR CHARACTER SET utf8mb3)) <>
      HEX(UPPER(CAST(a AS CHAR CHARACTER SET utf8mb3))) ORDER BY code;
--#
-- source: t/ctype_create.test:36
CREATE TABLE mysqltest2.t1 (a char(10));
--#
-- source: t/ctype_create.test:41
DROP TABLE mysqltest2.t1;
--#
-- source: t/ctype_create.test:71
CREATE TABLE t1 (a char(10));
--#
-- source: t/ctype_create.test:81
CREATE TABLE t1 (a char(10)) DEFAULT CHARACTER SET latin1;
--#
-- source: t/ctype_create.test:87
CREATE TABLE t1 (a char(10)) 
DEFAULT CHARACTER SET latin1 COLLATE latin1_german1_ci;
--#
-- source: t/ctype_create.test:100
create table t1 (a char) character set latin1 character set latin2;
--#
-- source: t/ctype_create.test:102
create table t1 (a char) character set latin1 collate latin2_bin;
--#
-- source: t/ctype_errors.test:7
CREATE TABLE t1(f1 INT);
--#
-- source: t/ctype_eucjpms.test:10
drop table if exists t3;
--#
-- source: t/ctype_eucjpms.test:11
drop table if exists t4;
--#
-- source: t/ctype_eucjpms.test:17
CREATE TABLE t1(c1 CHAR(1)) DEFAULT CHARACTER SET = eucjpms;
--#
-- source: t/ctype_eucjpms.test:20
INSERT INTO t1 VALUES
(0x5C),(0x7E),(0xA1B1),(0xA1BD),(0xA1C0),(0xA1C1),(0xA1C2),(0xA1DD),(0xA1F1),(0xA1F2),(0xA1EF),(0xA2CC),(0x8FA2B7),(0x8FA2C3);
--#
-- source: t/ctype_eucjpms.test:24
INSERT INTO t1 VALUES
(0xADA1),(0xADA2),(0xADA3),(0xADA4),(0xADA5),(0xADA6),(0xADA7),(0xADA8),
(0xADA9),(0xADAA),(0xADAB),(0xADAC),(0xADAD),(0xADAE),(0xADAF),(0xADB0),
(0xADB1),(0xADB2),(0xADB3),(0xADB4),(0xADB5),(0xADB6),(0xADB7),(0xADB8),
(0xADB9),(0xADBA),(0xADBB),(0xADBC),(0xADBD),(0xADBE),(0xADC0),(0xADC1),
(0xADC2),(0xADC3),(0xADC4),(0xADC5),(0xADC6),(0xADC7),(0xADC8),(0xADC9),
(0xADCA),(0xADCB),(0xADCC),(0xADCD),(0xADCE),(0xADCF),(0xADD0),(0xADD1),
(0xADD2),(0xADD3),(0xADD4),(0xADD5),(0xADD6),(0xADDF),(0xADE0),(0xADE1),
(0xADE2),(0xADE3),(0xADE4),(0xADE5),(0xADE6),(0xADE7),(0xADE8),(0xADE9),
(0xADEA),(0xADEB),(0xADEC),(0xADED),(0xADEE),(0xADEF),(0xADF0),(0xADF1),
(0xADF2),(0xADF3),(0xADF4),(0xADF5),(0xADF6),(0xADF7),(0xADF8),(0xADF9),
(0xADFA),(0xADFB),(0xADFC);
--#
-- source: t/ctype_eucjpms.test:38
INSERT INTO t1 VALUES
(0x8FF3F3),(0x8FF3F4),(0x8FF3F5),(0x8FF3F6),(0x8FF3F7),(0x8FF3F8),(0x8FF3F9),(0x8FF3FA),
(0x8FF3FB),(0x8FF3FC),(0x8FF3FD),(0x8FF3FE),(0x8FF4A1),(0x8FF4A2),(0x8FF4A3),(0x8FF4A4),
(0x8FF4A5),(0x8FF4A6),(0x8FF4A7),(0x8FF4A8),(0xA2CC),(0x8FA2C3),(0x8FF4A9),(0x8FF4AA),
(0x8FF4AB),(0x8FF4AC),(0x8FF4AD),(0xA2E8),(0x8FD4E3),(0x8FDCDF),(0x8FE4E9),(0x8FE3F8),
(0x8FD9A1),(0x8FB1BB),(0x8FF4AE),(0x8FC2AD),(0x8FC3FC),(0x8FE4D0),(0x8FC2BF),(0x8FBCF4),
(0x8FB0A9),(0x8FB0C8),(0x8FF4AF),(0x8FB0D2),(0x8FB0D4),(0x8FB0E3),(0x8FB0EE),(0x8FB1A7),
(0x8FB1A3),(0x8FB1AC),(0x8FB1A9),(0x8FB1BE),(0x8FB1DF),(0x8FB1D8),(0x8FB1C8),(0x8FB1D7),
(0x8FB1E3),(0x8FB1F4),(0x8FB1E1),(0x8FB2A3),(0x8FF4B0),(0x8FB2BB),(0x8FB2E6),(0x8FB2ED),
(0x8FB2F5),(0x8FB2FC),(0x8FF4B1),(0x8FB3B5),(0x8FB3D8),(0x8FB3DB),(0x8FB3E5),(0x8FB3EE),
(0x8FB3FB),(0x8FF4B2),(0x8FF4B3),(0x8FB4C0),(0x8FB4C7),(0x8FB4D0),(0x8FB4DE),(0x8FF4B4),
(0x8FB5AA),(0x8FF4B5),(0x8FB5AF),(0x8FB5C4),(0x8FB5E8),(0x8FF4B6),(0x8FB7C2),(0x8FB7E4),
(0x8FB7E8),(0x8FB7E7),(0x8FF4B7),(0x8FF4B8),(0x8FF4B9),(0x8FB8CE),(0x8FB8E1),(0x8FB8F5),
(0x8FB8F7),(0x8FB8F8),(0x8FB8FC),(0x8FB9AF),(0x8FB9B7),(0x8FBABE),(0x8FBADB),(0x8FCDAA),
(0x8FBAE1),(0x8FF4BA),(0x8FBAEB),(0x8FBBB3),(0x8FBBB8),(0x8FF4BB),(0x8FBBCA),(0x8FF4BC),
(0x8FF4BD),(0x8FBBD0),(0x8FBBDE),(0x8FBBF4),(0x8FBBF5),(0x8FBBF9),(0x8FBCE4),(0x8FBCED),
(0x8FBCFE),(0x8FF4BE),(0x8FBDC2),(0x8FBDE7),(0x8FF4BF),(0x8FBDF0),(0x8FBEB0),(0x8FBEAC),
(0x8FF4C0),(0x8FBEB3),(0x8FBEBD),(0x8FBECD),(0x8FBEC9),(0x8FBEE4),(0x8FBFA8),(0x8FBFC9),
(0x8FC0C4),(0x8FC0E4),(0x8FC0F4),(0x8FC1A6),(0x8FF4C1),(0x8FC1F5),(0x8FC1FC),(0x8FF4C2),
(0x8FC1F8),(0x8FC2AB),(0x8FC2A1),(0x8FC2A5),(0x8FF4C3),(0x8FC2B8),(0x8FC2BA),(0x8FF4C4),
(0x8FC2C4),(0x8FC2D2),(0x8FC2D7),(0x8FC2DB),(0x8FC2DE),(0x8FC2ED),(0x8FC2F0),(0x8FF4C5),
(0x8FC3A1),(0x8FC3B5),(0x8FC3C9),(0x8FC3B9),(0x8FF4C6),(0x8FC3D8),(0x8FC3FE),(0x8FF4C7),
(0x8FC4CC),(0x8FF4C8),(0x8FC4D9),(0x8FC4EA),(0x8FC4FD),(0x8FF4C9),(0x8FC5A7),(0x8FC5B5),
(0x8FC5B6),(0x8FF4CA),(0x8FC5D5),(0x8FC6B8),(0x8FC6D7),(0x8FC6E0),(0x8FC6EA),(0x8FC6E3),
(0x8FC7A1),(0x8FC7AB),(0x8FC7C7),(0x8FC7C3),(0x8FC7CB),(0x8FC7CF),(0x8FC7D9),(0x8FF4CB),
(0x8FF4CC),(0x8FC7E6),(0x8FC7EE),(0x8FC7FC),(0x8FC7EB),(0x8FC7F0),(0x8FC8B1),(0x8FC8E5),
(0x8FC8F8),(0x8FC9A6),(0x8FC9AB),(0x8FC9AD),(0x8FF4CD),(0x8FC9CA),(0x8FC9D3),(0x8FC9E9),
(0x8FC9E3),(0x8FC9FC),(0x8FC9F4),(0x8FC9F5),(0x8FF4CE),(0x8FCAB3),(0x8FCABD),(0x8FCAEF),
(0x8FCAF1),(0x8FCBAE),(0x8FF4CF),(0x8FCBCA),(0x8FCBE6),(0x8FCBEA),(0x8FCBF0),(0x8FCBF4),
(0x8FCBEE),(0x8FCCA5),(0x8FCBF9),(0x8FCCAB),(0x8FCCAE),(0x8FCCAD),(0x8FCCB2),(0x8FCCC2),
(0x8FCCD0),(0x8FCCD9),(0x8FF4D0),(0x8FCDBB),(0x8FF4D1),(0x8FCEBB),(0x8FF4D2),(0x8FCEBA),
(0x8FCEC3),(0x8FF4D3),(0x8FCEF2),(0x8FB3DD),(0x8FCFD5),(0x8FCFE2),(0x8FCFE9),(0x8FCFED),
(0x8FF4D4),(0x8FF4D5),(0x8FF4D6),(0x8FF4D7),(0x8FD0E5),(0x8FF4D8),(0x8FD0E9),(0x8FD1E8),
(0x8FF4D9),(0x8FF4DA),(0x8FD1EC),(0x8FD2BB),(0x8FF4DB),(0x8FD3E1),(0x8FD3E8),(0x8FD4A7),
(0x8FF4DC),(0x8FF4DD),(0x8FD4D4),(0x8FD4F2),(0x8FD5AE),(0x8FF4DE),(0x8FD7DE),(0x8FF4DF),
(0x8FD8A2),(0x8FD8B7),(0x8FD8C1),(0x8FD8D1),(0x8FD8F4),(0x8FD9C6),(0x8FD9C8),(0x8FD9D1),
(0x8FF4E0),(0x8FF4E1),(0x8FF4E2),(0x8FF4E3),(0x8FF4E4),(0x8FDCD3),(0x8FDDC8),(0x8FDDD4),
(0x8FDDEA),(0x8FDDFA),(0x8FDEA4),(0x8FDEB0),(0x8FF4E5),(0x8FDEB5),(0x8FDECB),(0x8FF4E6),
(0x8FDFB9),(0x8FF4E7),(0x8FDFC3),(0x8FF4E8),(0x8FF4E9),(0x8FE0D9),(0x8FF4EA),(0x8FF4EB),
(0x8FE1E2),(0x8FF4EC),(0x8FF4ED),(0x8FF4EE),(0x8FE2C7),(0x8FE3A8),(0x8FE3A6),(0x8FE3A9),
(0x8FE3AF),(0x8FE3B0),(0x8FE3AA),(0x8FE3AB),(0x8FE3BC),(0x8FE3C1),(0x8FE3BF),(0x8FE3D5),
(0x8FE3D8),(0x8FE3D6),(0x8FE3DF),(0x8FE3E3),(0x8FE3E1),(0x8FE3D4),(0x8FE3E9),(0x8FE4A6),
(0x8FE3F1),(0x8FE3F2),(0x8FE4CB),(0x8FE4C1),(0x8FE4C3),(0x8FE4BE),(0x8FF4EF),(0x8FE4C0),
(0x8FE4C7),(0x8FE4BF),(0x8FE4E0),(0x8FE4DE),(0x8FE4D1),(0x8FF4F0),(0x8FE4DC),(0x8FE4D2),
(0x8FE4DB),(0x8FE4D4),(0x8FE4FA),(0x8FE4EF),(0x8FE5B3),(0x8FE5BF),(0x8FE5C9),(0x8FE5D0),
(0x8FE5E2),(0x8FE5EA),(0x8FE5EB),(0x8FF4F1),(0x8FF4F2),(0x8FF4F3),(0x8FE6E8),(0x8FE6EF),
(0x8FE7AC),(0x8FF4F4),(0x8FE7AE),(0x8FF4F5),(0x8FE7B1),(0x8FF4F6),(0x8FE7B2),(0x8FE8B1),
(0x8FE8B6),(0x8FF4F7),(0x8FF4F8),(0x8FE8DD),(0x8FF4F9),(0x8FF4FA),(0x8FE9D1),(0x8FF4FB),
(0x8FE9ED),(0x8FEACD),(0x8FF4FC),(0x8FEADB),(0x8FEAE6),(0x8FEAEA),(0x8FEBA5),(0x8FEBFB),
(0x8FEBFA),(0x8FF4FD),(0x8FECD6),(0x8FF4FE);
--#
-- source: t/ctype_eucjpms.test:333
SELECT HEX(c1) FROM t1;
--#
-- source: t/ctype_eucjpms.test:337
SELECT HEX(c1) FROM t2;
--#
-- source: t/ctype_eucjpms.test:341
SELECT HEX(c1) FROM t3;
--#
-- source: t/ctype_eucjpms.test:345
SELECT HEX(c1) FROM t4;
--#
-- source: t/ctype_eucjpms.test:353
CREATE TABLE t1(c1 varchar(10)) default character set = eucjpms;
--#
-- source: t/ctype_eucjpms.test:422
CREATE TABLE t1 AS SELECT 'XXXXXX' AS code, ' ' AS a LIMIT 0;
--#
-- source: t/ctype_eucjpms.test:427
INSERT INTO t1 (code) SELECT concat('8E', head) FROM head
WHERE (head BETWEEN 'A1' AND 'DF') ORDER BY head;
--#
-- source: t/ctype_eucjpms.test:433
INSERT INTO t1 (code) SELECT concat(head, tail)
FROM head, tail
WHERE (head BETWEEN '80' AND 'FF') AND (head NOT BETWEEN '8E' AND '8F')
AND (tail BETWEEN '20' AND 'FF')
ORDER BY head, tail;
--#
-- source: t/ctype_eucjpms.test:442
INSERT INTO t1 (code) SELECT concat('8F', head, tail)
FROM head, tail
WHERE (head BETWEEN '80' AND 'FF') AND (tail BETWEEN '20' AND 'FF')
ORDER BY head, tail;
--#
-- source: t/ctype_eucjpms.test:459
SELECT * FROM t1 WHERE CHAR_LENGTH(a)=2;
--#
-- source: t/ctype_eucjpms.test:460
SELECT COUNT(*) FROM t1 WHERE a<>'' AND OCTET_LENGTH(a)=3;
--#
-- source: t/ctype_euckr.test:30
CREATE TABLE t1 (a text) character set euckr;
--#
-- source: t/ctype_euckr.test:31
INSERT INTO t1 VALUES (0xA2E6),(0xFEF7);
--#
-- source: t/ctype_euckr.test:32
SELECT hex(a) FROM t1 ORDER BY a;
--#
-- source: t/ctype_euckr.test:41
create table t1 (s1 varchar(5) character set euckr);
--#
-- source: t/ctype_euckr.test:43
insert into t1 values (0xA141);
--#
-- source: t/ctype_euckr.test:44
insert into t1 values (0xA15A);
--#
-- source: t/ctype_euckr.test:45
insert into t1 values (0xA161);
--#
-- source: t/ctype_euckr.test:46
insert into t1 values (0xA17A);
--#
-- source: t/ctype_euckr.test:47
insert into t1 values (0xA181);
--#
-- source: t/ctype_euckr.test:48
insert into t1 values (0xA1FE);
--#
-- source: t/ctype_euckr.test:50
insert into t1 values (0xA140);
--#
-- source: t/ctype_euckr.test:51
insert into t1 values (0xA15B);
--#
-- source: t/ctype_euckr.test:52
insert into t1 values (0xA160);
--#
-- source: t/ctype_euckr.test:53
insert into t1 values (0xA17B);
--#
-- source: t/ctype_euckr.test:54
insert into t1 values (0xA180);
--#
-- source: t/ctype_euckr.test:55
insert into t1 values (0xA1FF);
--#
-- source: t/ctype_euckr.test:68
CREATE TABLE t1 (a varchar(10) character set euckr);
--#
-- source: t/ctype_euckr.test:69
INSERT INTO t1 VALUES (0xA2E6), (0xA2E7);
--#
-- source: t/ctype_euckr.test:78
CREATE TABLE t1 (a binary(1), key(a));
--#
-- source: t/ctype_euckr.test:88
CREATE TABLE t2 (s VARCHAR(4), a VARCHAR(1) CHARACTER SET euckr);
--#
-- source: t/ctype_euckr.test:90
INSERT INTO t2
SELECT hex(concat(t11.a, t12.a)), concat(t11.a, t12.a)
FROM t1 t11, t1 t12
WHERE t11.a >= 0x81 AND t11.a <= 0xFE
AND   t12.a >= 0x41 AND t12.a <= 0xFE
ORDER BY t11.a, t12.a;
--#
-- source: t/ctype_euckr.test:97
SELECT s as bad_code FROM t2 WHERE a='' ORDER BY s;
--#
-- source: t/ctype_euckr.test:98
DELETE FROM t2 WHERE a='';
--#
-- source: t/ctype_euckr.test:99
ALTER TABLE t2 ADD u VARCHAR(1) CHARACTER SET utf8mb3, ADD a2 VARCHAR(1) CHARACTER SET euckr;
--#
-- source: t/ctype_euckr.test:101
UPDATE t2 SET u=a, a2=u;
--#
-- source: t/ctype_euckr.test:103
SELECT s as unassigned_code FROM t2 WHERE u='?';
--#
-- source: t/ctype_euckr.test:104
DELETE FROM t2 WHERE u='?';
--#
-- source: t/ctype_euckr.test:106
SELECT count(*) as roundtrip_problem_chars FROM t2 WHERE hex(a) <> hex(a2);
--#
-- source: t/ctype_euckr.test:107
SELECT s, hex(a), hex(u), hex(a2) FROM t2 ORDER BY s;
--#
-- source: t/ctype_euckr.test:149
UPDATE t1 SET a=unhex(code) ORDER BY code;
--#
-- source: t/ctype_euckr.test:155
SELECT code, hex(upper(a)), hex(lower(a)),a, upper(a), lower(a) FROM t1 WHERE hex(a)<>hex(upper(a)) OR hex(a)<>hex(lower(a));
--#
-- source: t/ctype_filename.test:3
drop table if exists con, aux, nul, lpt1, com1, `clock$`;
--#
-- source: t/ctype_filename.test:6
create table con (a int);
--#
-- source: t/ctype_filename.test:7
drop table con;
--#
-- source: t/ctype_filename.test:9
create table aux (a int);
--#
-- source: t/ctype_filename.test:10
drop table aux;
--#
-- source: t/ctype_filename.test:12
create table nul (a int);
--#
-- source: t/ctype_filename.test:13
drop table nul;
--#
-- source: t/ctype_filename.test:15
create table lpt1 (a int);
--#
-- source: t/ctype_filename.test:16
drop table lpt1;
--#
-- source: t/ctype_filename.test:18
create table com1 (a int);
--#
-- source: t/ctype_filename.test:19
drop table com1;
--#
-- source: t/ctype_filename.test:21
create table `clock$` (a int);
--#
-- source: t/ctype_filename.test:22
drop table `clock$`;
--#
-- source: t/ctype_gb18030.test:55
CREATE TABLE t1 (c1 TEXT not null, c2 TEXT not null) CHARACTER SET gb18030;
--#
-- source: t/ctype_gb18030.test:66
CREATE TABLE t1(a MEDIUMTEXT CHARACTER SET gb18030,
                b MEDIUMTEXT CHARACTER SET big5);
--#
-- source: t/ctype_gb18030.test:68
INSERT INTO t1 VALUES
  (REPEAT(0x1125,200000), REPEAT(0x1125,200000)), ('', ''), ('', '');
--#
-- source: t/ctype_gb18030.test:71
SELECT a FROM t1 GROUP BY 1 LIMIT 1 INTO @nullll;
--#
-- source: t/ctype_gb18030.test:72
SELECT b FROM t1 GROUP BY 1 LIMIT 1 INTO @nullll;
--#
-- source: t/ctype_gb18030.test:107
SELECT 1 gb18030_unicode_520_ci;
--#
-- source: t/ctype_gb18030.test:116
CREATE TABLE t1(C VARCHAR(100) CHARACTER SET gb18030, KEY(c(20)));
--#
-- source: t/ctype_gb18030.test:119
INSERT INTO t1 VALUES(0xC4EEC5ABBDBFA1A4B3E0B1DABBB3B9C520A1A4CBD5B6ABC6C2);
--#
-- source: t/ctype_gb18030.test:120
INSERT INTO t1 VALUES(0xB4F3BDADB6ABC8A5A3ACC0CBCCD4BEA1A1A2C7A7B9C5B7E7C1F7C8CBCEEFA1A3);
--#
-- source: t/ctype_gb18030.test:121
INSERT INTO t1 VALUES(0xB9CAC0DDCEF7B1DFA3ACC8CBB5C0CAC7A1A2C8FDB9FAD6DCC0C9B3E0B1DAA1A3);
--#
-- source: t/ctype_gb18030.test:122
INSERT INTO t1 VALUES(0xC2D2CAAFB1C0D4C6A3ACBEAACCCEC1D1B0B6A3ACBEEDC6F0C7A7B6D1D1A9A1A3);
--#
-- source: t/ctype_gb18030.test:123
INSERT INTO t1 VALUES(0xBDADC9BDC8E7BBADA3ACD2BBCAB1B6E0C9D9BAC0BDDCA3A1);
--#
-- source: t/ctype_gb18030.test:124
INSERT INTO t1 VALUES(0xD2A3CFEBB9ABE8AAB5B1C4EAA3ACD0A1C7C7B3F5BCDEC1CBA3ACD0DBD7CBD3A2B7A2A1A3);
--#
-- source: t/ctype_gb18030.test:125
INSERT INTO t1 VALUES(0xD3F0C9C8C2DABDEDA3ACCCB8D0A6BCE4A1A2E9C9E9D6BBD2B7C9D1CCC3F0A1A3);
--#
-- source: t/ctype_gb18030.test:126
INSERT INTO t1 VALUES(0xB9CAB9FAC9F1D3CEA3ACB6E0C7E9D3A6D0A6CED2A1A2D4E7C9FABBAAB7A2A1A3);
--#
-- source: t/ctype_gb18030.test:127
INSERT INTO t1 VALUES(0xC8CBBCE4C8E7C3CEA3ACD2BBE9D7BBB9F5AABDADD4C2A1A3);
--#
-- source: t/ctype_gb18030.test:137
INSERT INTO t1 VALUES(0x5373547483329330);
--#
-- source: t/ctype_gb18030.test:138
INSERT INTO t1 VALUES(0x8239AB318239AB358239AF3583308132833087348335EB39);
--#
-- source: t/ctype_gb18030.test:139
INSERT INTO t1 VALUES(0x97339631973396339733A6359831C0359831C536);
--#
-- source: t/ctype_gb18030.test:140
INSERT INTO t1 VALUES(0x9835CF329835CE359835F336);
--#
-- source: t/ctype_gb18030.test:141
INSERT INTO t1 VALUES(0x833988318339883283398539);
--#
-- source: t/ctype_gb18030.test:142
INSERT INTO t1 VALUES(0x823398318233973582339A3882348A32);
--#
-- source: t/ctype_gb18030.test:143
INSERT INTO t1 VALUES(0x8134D5318134D6328134D832);
--#
-- source: t/ctype_gb18030.test:144
INSERT INTO t1 VALUES(0x4A7320204B82339A35646566);
--#
-- source: t/ctype_gb18030.test:145
INSERT INTO t1 VALUES(0x8130883281308833);
--#
-- source: t/ctype_gb18030.test:146
INSERT INTO t1 VALUES(0xE05FE06A777682339230);
--#
-- source: t/ctype_gb18030.test:147
INSERT INTO t1 VALUES(0x814081418139FE30);
--#
-- source: t/ctype_gb18030.test:148
INSERT INTO t1 VALUES(0x81308130FEFE);
--#
-- source: t/ctype_gb18030.test:149
INSERT INTO t1 VALUES(0xE3329A35E3329A34);
--#
-- source: t/ctype_gb18030.test:150
INSERT INTO t1 VALUES(0xFE39FE39FE38FE38);
--#
-- source: t/ctype_gb18030.test:151
INSERT INTO t1 VALUES(0xFE39FE38A976);
--#
-- source: t/ctype_gb18030.test:160
INSERT INTO t1 VALUES(0x8139818F);
--#
-- source: t/ctype_gb18030.test:161
INSERT INTO t1 VALUES(0x8431A530);
--#
-- source: t/ctype_gb18030.test:162
INSERT INTO t1 VALUES(0x9030813089398130);
--#
-- source: t/ctype_gb18030.test:163
INSERT INTO t1 VALUES(0xE3329A36);
--#
-- source: t/ctype_gb18030.test:164
INSERT INTO t1 VALUES(0xA6A78586E3329A38);
--#
-- source: t/ctype_gb18030.test:165
INSERT INTO t1 VALUES(0xA69C8041);
--#
-- source: t/ctype_gb18030.test:166
INSERT INTO t1 VALUES(0xA9C6FEFF);
--#
-- source: t/ctype_gb18030.test:167
INSERT INTO t1 VALUES(0xFFFF);
--#
-- source: t/ctype_gb18030.test:168
INSERT INTO t1 VALUES(0x81408139);
--#
-- source: t/ctype_gb18030.test:169
INSERT INTO t1 VALUES(0x962B);
--#
-- source: t/ctype_gb18030.test:170
INSERT INTO t1 VALUES(0x9F37823881308156);
--#
-- source: t/ctype_gb18030.test:171
INSERT INTO t1 VALUES(0xFE35FF30);
--#
-- source: t/ctype_gb18030.test:172
INSERT INTO t1 VALUES(0x814281309CA4);
--#
-- source: t/ctype_gb18030.test:174
INSERT INTO t1 VALUES(0xFE39FE39FE39FE38);
--#
-- source: t/ctype_gb18030.test:177
UPDATE t1 SET c=0x81308130;
--#
-- source: t/ctype_gb18030.test:178
SELECT COUNT(*) FROM t1 WHERE c <> 0x81308130;
--#
-- source: t/ctype_gb18030.test:193
SELECT c, HEX(c) FROM t1 ORDER BY c;
--#
-- source: t/ctype_gb18030.test:194
SELECT c, HEX(c) FROM t1 WHERE c >= 0x8483 and c < 0xE2C4 ORDER BY c;
--#
-- source: t/ctype_gb18030.test:195
SELECT c, HEX(c) FROM t1 WHERE c LIKE 0xB0FE;
--#
-- source: t/ctype_gb18030.test:200
INSERT INTO t1 VALUES('A'), ('a'), ('1'), ('2');
--#
-- source: t/ctype_gb18030.test:211
CREATE TABLE t1 (c CHAR(1) CHARACTER SET gb18030, v VARCHAR(100) CHARACTER SET gb18030);
--#
-- source: t/ctype_gb18030.test:213
INSERT INTO t1 VALUES(0x8140, 0x81308132A6C9A6A985328338);
--#
-- source: t/ctype_gb18030.test:214
SELECT HEX(c), c, HEX(v), v FROM t1;
--#
-- source: t/ctype_gb18030.test:215
ALTER TABLE t1 ADD COLUMN t TEXT CHARACTER SET gb18030;
--#
-- source: t/ctype_gb18030.test:216
INSERT INTO t1 VALUES(0xBC81, 0x82358132FE39FE3940414281308135, 0x84678578);
--#
-- source: t/ctype_gb18030.test:217
SELECT HEX(c), c, HEX(v), v, HEX(t), t FROM t1;
--#
-- source: t/ctype_gb18030.test:222
CREATE TABLE t1 (c VARCHAR(10) CHARACTER SET gb18030);
--#
-- source: t/ctype_gb18030.test:224
INSERT INTO t1 VALUES(0x81308A3181308A3181308A3181308A3181308732);
--#
-- source: t/ctype_gb18030.test:225
INSERT INTO t1 VALUES(0x81308A3181308A318130873281308A31);
--#
-- source: t/ctype_gb18030.test:226
INSERT INTO t1 VALUES(0x81308A318130873281309636);
--#
-- source: t/ctype_gb18030.test:227
INSERT INTO t1 VALUES(0x81308A318130873281309637);
--#
-- source: t/ctype_gb18030.test:228
INSERT INTO t1 VALUES(0x81308A31813087328130963781309636);
--#
-- source: t/ctype_gb18030.test:229
INSERT INTO t1 VALUES(0x8130963681308A31);
--#
-- source: t/ctype_gb18030.test:230
INSERT INTO t1 VALUES(0xA8A581308D35);
--#
-- source: t/ctype_gb18030.test:231
INSERT INTO t1 VALUES(0x81308D35A8A5);
--#
-- source: t/ctype_gb18030.test:232
INSERT INTO t1 VALUES(0x81308D35A8A5A8A5);
--#
-- source: t/ctype_gb18030.test:234
SELECT HEX(c) FROM t1;
--#
-- source: t/ctype_gb18030.test:256
SELECT ANY_VALUE(HEX(c)), COUNT(c) FROM t1 GROUP BY c COLLATE gb18030_chinese_ci;
--#
-- source: t/ctype_gb18030.test:260
CREATE TABLE t1 (a int) ENGINE=InnoDB;
--#
-- source: t/ctype_gb18030_binlog.test:10
CREATE TABLE t1 (
  f1 BLOB
) DEFAULT CHARSET=gb18030;
--#
-- source: t/ctype_gb18030_conversion.test:15
INSERT INTO t1 VALUES ('0'), ('1'), ('2'), ('3'), ('4'), ('5'), ('6'), ('7');
--#
-- source: t/ctype_gb18030_conversion.test:16
INSERT INTO t1 VALUES ('8'), ('9'), ('A'), ('B'), ('C'), ('D'), ('E'), ('F');
--#
-- source: t/ctype_gb18030_conversion.test:22
CREATE TABLE t1 (code char(1)) CHARACTER SET UCS2 ENGINE=INNODB;
--#
-- source: t/ctype_gb18030_conversion.test:23
INSERT INTO t1 SELECT UNHEX(CONCAT(head, tail)) FROM head, tail ORDER BY
head, tail;
--#
-- source: t/ctype_gb18030_conversion.test:31
CREATE TABLE t2 (b VARCHAR(2));
--#
-- source: t/ctype_gb18030_conversion.test:32
INSERT INTO t2 VALUES ('0'), ('1'), ('2'), ('3'), ('4'), ('5'), ('6'), ('7');
--#
-- source: t/ctype_gb18030_conversion.test:33
INSERT INTO t2 VALUES ('8'), ('9'), ('A'), ('B'), ('C'), ('D'), ('E'), ('F');
--#
-- source: t/ctype_gb18030_conversion.test:34
CREATE TEMPORARY TABLE ch1 AS SELECT concat(b1.b, b2.b) AS ch FROM t2 b1, t2 b2;
--#
-- source: t/ctype_gb18030_conversion.test:35
CREATE TEMPORARY TABLE ch2 AS SELECT concat(b1.b, b2.b) AS ch FROM t2 b1, t2 b2;
--#
-- source: t/ctype_gb18030_conversion.test:36
CREATE TEMPORARY TABLE ch3 AS SELECT concat(b1.b, b2.b) AS ch FROM t2 b1, t2 b2;
--#
-- source: t/ctype_gb18030_conversion.test:39
CREATE TABLE t2 (code char(1)) CHARACTER SET UTF32 ENGINE=INNODB;
--#
-- source: t/ctype_gb18030_conversion.test:40
INSERT INTO t2 SELECT UNHEX(CONCAT(ch1.ch, ch2.ch, ch3.ch)) FROM ch1, ch2, ch3
WHERE (ch1.ch BETWEEN '01' AND '02') AND (ch2.ch BETWEEN '00' AND 'FF')
AND (ch3.ch BETWEEN '00' AND 'FF')
ORDER BY ch1.ch, ch2.ch, ch3.ch;
--#
-- source: t/ctype_gb18030_conversion.test:108
SELECT COUNT(*) FROM t2;
--#
-- source: t/ctype_gb18030_conversion.test:129
CREATE TABLE t3(c CHAR(1) CHARACTER SET gb18030);
--#
-- source: t/ctype_gb18030_conversion.test:130
INSERT INTO t3 SELECT CAST(code AS CHAR CHARACTER SET gb18030) FROM t1 WHERE
code >= 0x2E80 AND code <= 0x9FC3;
--#
-- source: t/ctype_gb18030_conversion.test:132
INSERT INTO t3 SELECT CAST(code AS CHAR CHARACTER SET gb18030) FROM t2 WHERE
code >=0x20000  AND code <= 0x2B6F8;
--#
-- source: t/ctype_gb18030_conversion.test:137
SELECT COUNT(*) FROM t3 WHERE c <= 0xC981 AND c >= 0xB0A2 ORDER BY c;
--#
-- source: t/ctype_gb18030_encoding_cn.test:15
SELECT schema_name, HEX(schema_name)
  FROM information_schema.schemata
  WHERE schema_name NOT IN ('mtr', 'sys')
  ORDER BY schema_name;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:220
CREATE TABLE t1a (c CHAR(1) PRIMARY KEY) DEFAULT CHARSET = utf8mb4;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:221
CREATE TABLE t1b (c CHAR(1) PRIMARY KEY) DEFAULT CHARSET = utf8mb4;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:223
CREATE TABLE t2a (c CHAR(1) PRIMARY KEY) DEFAULT CHARSET = utf8mb4;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:224
CREATE TABLE t2b (c CHAR(1) PRIMARY KEY) DEFAULT CHARSET = utf8mb4;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:232
SELECT c FROM t1a WHERE c IN (SELECT c FROM t1b);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:233
SELECT c FROM t1a WHERE EXISTS (SELECT c FROM t1b WHERE t1a.c = t1b.c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:234
SELECT c FROM t1a WHERE NOT EXISTS (SELECT c FROM t1b WHERE t1a.c = t1b.c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:236
SELECT c FROM t2a WHERE c IN (SELECT c FROM t2b);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:237
SELECT c FROM t2a WHERE EXISTS (SELECT c FROM t2b WHERE t2a.c = t2b.c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:238
SELECT c FROM t2a WHERE NOT EXISTS (SELECT c FROM t2b WHERE t2a.c = t2b.c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:242
SELECT * FROM t1a JOIN t1b;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:244
SELECT * FROM t1a INNER JOIN t1b;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:246
SELECT * FROM t1a JOIN t1b USING (c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:248
SELECT * FROM t1a INNER JOIN t1b USING (c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:250
SELECT * FROM t1a CROSS JOIN t1b;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:252
SELECT * FROM t1a LEFT JOIN t1b USING (c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:254
SELECT * FROM t1a LEFT JOIN t1b ON (t1a.c = t1b.c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:256
SELECT * FROM t1b RIGHT JOIN t1a USING (c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:258
SELECT * FROM t1b RIGHT JOIN t1a ON (t1a.c = t1b.c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:261
SELECT * FROM t2a JOIN t2b;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:263
SELECT * FROM t2a INNER JOIN t2b;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:265
SELECT * FROM t2a JOIN t2b USING (c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:267
SELECT * FROM t2a INNER JOIN t2b USING (c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:269
SELECT * FROM t2a CROSS JOIN t2b;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:271
SELECT * FROM t2a LEFT JOIN t2b USING (c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:273
SELECT * FROM t2a LEFT JOIN t2b ON (t2a.c = t2b.c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:275
SELECT * FROM t2b RIGHT JOIN t2a USING (c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:277
SELECT * FROM t2b RIGHT JOIN t2a ON (t2a.c = t2b.c);
--#
-- source: t/ctype_gb18030_encoding_utf8.test:279
DROP TABLE t1a, t1b, t2a, t2b;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:358
CREATE TABLE t1 (c VARCHAR(10)) DEFAULT CHARSET = utf8mb4;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:361
SELECT c, COUNT(c) FROM t1 GROUP BY c;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:366
CREATE TABLE t1 (c1 CHAR(3)) DEFAULT CHARSET = utf8mb4;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:367
CREATE TABLE t2 (c1 CHAR(3)) DEFAULT CHARSET = utf8mb4;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:369
CREATE TABLE t4 (c1 CHAR(3)) DEFAULT CHARSET = utf8mb4;
--#
-- source: t/ctype_gb18030_encoding_utf8.test:371
INSERT INTO t1 VALUES ('xxx');
--#
-- source: t/ctype_gb18030_encoding_utf8.test:373
INSERT INTO t3 VALUES ('x', 'x', 'x'), ('x', 'x', 'x'), ('y', 'y', 'y'), ('y', 'y', 'y'), ('z', 'z', 'z'), ('z', 'z', 'z');
--#
-- source: t/ctype_gb18030_ligatures.test:5
CREATE TABLE t1(C CHAR(10) CHARACTER SET gb18030 COLLATE gb18030_unicode_520_ci, UNIQUE KEY(c));
--#
-- source: t/ctype_gb18030_ligatures.test:352
CREATE TABLE t1 (c1 CHAR(20), c2 CHAR(20)) CHARACTER SET gb18030 COLLATE gb18030_unicode_520_ci;
--#
-- source: t/ctype_gb18030_ligatures.test:355
SELECT * FROM t1 WHERE c1 = c2;
--#
-- source: t/ctype_gb18030_ligatures.test:360
CREATE TABLE t1 (c CHAR(10), KEY(c)) CHARACTER SET gb18030 COLLATE gb18030_unicode_520_ci;
--#
-- source: t/ctype_gb18030_ligatures.test:383
SELECT c, hex(c) FROM t1 ORDER BY c, hex(c) ASC;
--#
-- source: t/ctype_gb18030_ligatures.test:384
SELECT c, hex(c) FROM t1 ORDER BY c, hex(c) DESC;
--#
-- source: t/ctype_gb18030_ligatures.test:387
SELECT c, hex(c) FROM t1 WHERE c = 'FFI';
--#
-- source: t/ctype_gb18030_ligatures.test:389
SELECT c, hex(c) FROM t1 WHERE c > 'FFI';
--#
-- source: t/ctype_gb18030_ligatures.test:391
SELECT c, hex(c) FROM t1 WHERE c > 'FF';
--#
-- source: t/ctype_gb18030_ligatures.test:393
SELECT c, hex(c) FROM t1 WHERE c <= 'FFL' AND c > 'FF';
--#
-- source: t/ctype_gb18030_ligatures.test:395
SELECT c, hex(c) FROM t1 WHERE c LIKE 'FF%';
--#
-- source: t/ctype_gb18030_ligatures.test:397
SELECT c, hex(c) FROM t1 WHERE c LIKE '%L';
--#
-- source: t/ctype_gb2312.test:31
CREATE TABLE t1 (a text) character set gb2312;
--#
-- source: t/ctype_gb2312.test:32
INSERT INTO t1 VALUES (0xA2A1),(0xD7FE);
--#
-- source: t/ctype_gbk.test:35
CREATE TABLE t1 (a text) character set gbk;
--#
-- source: t/ctype_gbk.test:36
INSERT INTO t1 VALUES (0xA3A0),(0xA1A1);
--#
-- source: t/ctype_gbk.test:55
create table t1 (c1 text not null, c2 text not null) character set gbk;
--#
-- source: t/ctype_gbk.test:68
CREATE TABLE t1(a MEDIUMTEXT CHARACTER SET gbk,
                b MEDIUMTEXT CHARACTER SET big5);
--#
-- source: t/ctype_gbk_binlog.test:8
CREATE TABLE t1 (
  f1 BLOB
) DEFAULT CHARSET=gbk;
--#
-- source: t/ctype_hebrew.test:11
CREATE TABLE t1 (a char(1)) DEFAULT CHARSET=hebrew;
--#
-- source: t/ctype_hebrew.test:12
INSERT INTO t1 VALUES (0xFD),(0xFE);
--#
-- source: t/ctype_hebrew.test:14
SELECT HEX(a) FROM t1;
--#
-- source: t/ctype_latin1.test:18
CREATE TABLE t1 (a char(1) character set latin1);
--#
-- source: t/ctype_latin1.test:19
INSERT INTO t1 VALUES (0x00),(0x01),(0x02),(0x03),(0x04),(0x05),(0x06),(0x07);
--#
-- source: t/ctype_latin1.test:20
INSERT INTO t1 VALUES (0x08),(0x09),(0x0A),(0x0B),(0x0C),(0x0D),(0x0E),(0x0F);
--#
-- source: t/ctype_latin1.test:21
INSERT INTO t1 VALUES (0x10),(0x11),(0x12),(0x13),(0x14),(0x15),(0x16),(0x17);
--#
-- source: t/ctype_latin1.test:22
INSERT INTO t1 VALUES (0x18),(0x19),(0x1A),(0x1B),(0x1C),(0x1D),(0x1E),(0x1F);
--#
-- source: t/ctype_latin1.test:23
INSERT INTO t1 VALUES (0x20),(0x21),(0x22),(0x23),(0x24),(0x25),(0x26),(0x27);
--#
-- source: t/ctype_latin1.test:24
INSERT INTO t1 VALUES (0x28),(0x29),(0x2A),(0x2B),(0x2C),(0x2D),(0x2E),(0x2F);
--#
-- source: t/ctype_latin1.test:25
INSERT INTO t1 VALUES (0x30),(0x31),(0x32),(0x33),(0x34),(0x35),(0x36),(0x37);
--#
-- source: t/ctype_latin1.test:26
INSERT INTO t1 VALUES (0x38),(0x39),(0x3A),(0x3B),(0x3C),(0x3D),(0x3E),(0x3F);
--#
-- source: t/ctype_latin1.test:27
INSERT INTO t1 VALUES (0x40),(0x41),(0x42),(0x43),(0x44),(0x45),(0x46),(0x47);
--#
-- source: t/ctype_latin1.test:28
INSERT INTO t1 VALUES (0x48),(0x49),(0x4A),(0x4B),(0x4C),(0x4D),(0x4E),(0x4F);
--#
-- source: t/ctype_latin1.test:29
INSERT INTO t1 VALUES (0x50),(0x51),(0x52),(0x53),(0x54),(0x55),(0x56),(0x57);
--#
-- source: t/ctype_latin1.test:30
INSERT INTO t1 VALUES (0x58),(0x59),(0x5A),(0x5B),(0x5C),(0x5D),(0x5E),(0x5F);
--#
-- source: t/ctype_latin1.test:31
INSERT INTO t1 VALUES (0x60),(0x61),(0x62),(0x63),(0x64),(0x65),(0x66),(0x67);
--#
-- source: t/ctype_latin1.test:32
INSERT INTO t1 VALUES (0x68),(0x69),(0x6A),(0x6B),(0x6C),(0x6D),(0x6E),(0x6F);
--#
-- source: t/ctype_latin1.test:33
INSERT INTO t1 VALUES (0x70),(0x71),(0x72),(0x73),(0x74),(0x75),(0x76),(0x77);
--#
-- source: t/ctype_latin1.test:34
INSERT INTO t1 VALUES (0x78),(0x79),(0x7A),(0x7B),(0x7C),(0x7D),(0x7E),(0x7F);
--#
-- source: t/ctype_latin1.test:35
INSERT INTO t1 VALUES (0x80),(0x81),(0x82),(0x83),(0x84),(0x85),(0x86),(0x87);
--#
-- source: t/ctype_latin1.test:36
INSERT INTO t1 VALUES (0x88),(0x89),(0x8A),(0x8B),(0x8C),(0x8D),(0x8E),(0x8F);
--#
-- source: t/ctype_latin1.test:37
INSERT INTO t1 VALUES (0x90),(0x91),(0x92),(0x93),(0x94),(0x95),(0x96),(0x97);
--#
-- source: t/ctype_latin1.test:38
INSERT INTO t1 VALUES (0x98),(0x99),(0x9A),(0x9B),(0x9C),(0x9D),(0x9E),(0x9F);
--#
-- source: t/ctype_latin1.test:39
INSERT INTO t1 VALUES (0xA0),(0xA1),(0xA2),(0xA3),(0xA4),(0xA5),(0xA6),(0xA7);
--#
-- source: t/ctype_latin1.test:40
INSERT INTO t1 VALUES (0xA8),(0xA9),(0xAA),(0xAB),(0xAC),(0xAD),(0xAE),(0xAF);
--#
-- source: t/ctype_latin1.test:41
INSERT INTO t1 VALUES (0xB0),(0xB1),(0xB2),(0xB3),(0xB4),(0xB5),(0xB6),(0xB7);
--#
-- source: t/ctype_latin1.test:42
INSERT INTO t1 VALUES (0xB8),(0xB9),(0xBA),(0xBB),(0xBC),(0xBD),(0xBE),(0xBF);
--#
-- source: t/ctype_latin1.test:43
INSERT INTO t1 VALUES (0xC0),(0xC1),(0xC2),(0xC3),(0xC4),(0xC5),(0xC6),(0xC7);
--#
-- source: t/ctype_latin1.test:44
INSERT INTO t1 VALUES (0xC8),(0xC9),(0xCA),(0xCB),(0xCC),(0xCD),(0xCE),(0xCF);
--#
-- source: t/ctype_latin1.test:45
INSERT INTO t1 VALUES (0xD0),(0xD1),(0xD2),(0xD3),(0xD4),(0xD5),(0xD6),(0xD7);
--#
-- source: t/ctype_latin1.test:46
INSERT INTO t1 VALUES (0xD8),(0xD9),(0xDA),(0xDB),(0xDC),(0xDD),(0xDE),(0xDF);
--#
-- source: t/ctype_latin1.test:47
INSERT INTO t1 VALUES (0xE0),(0xE1),(0xE2),(0xE3),(0xE4),(0xE5),(0xE6),(0xE7);
--#
-- source: t/ctype_latin1.test:48
INSERT INTO t1 VALUES (0xE8),(0xE9),(0xEA),(0xEB),(0xEC),(0xED),(0xEE),(0xEF);
--#
-- source: t/ctype_latin1.test:49
INSERT INTO t1 VALUES (0xF0),(0xF1),(0xF2),(0xF3),(0xF4),(0xF5),(0xF6),(0xF7);
--#
-- source: t/ctype_latin1.test:50
INSERT INTO t1 VALUES (0xF8),(0xF9),(0xFA),(0xFB),(0xFC),(0xFD),(0xFE),(0xFF);
--#
-- source: t/ctype_latin1.test:82
select 'a' regexp 'A' collate latin1_general_ci;
--#
-- source: t/ctype_latin1.test:83
select 'a' regexp 'A' collate latin1_general_cs;
--#
-- source: t/ctype_latin1.test:84
select 'a' regexp 'A' collate latin1_bin;
--#
-- source: t/ctype_latin1.test:139
SELECT '' LIKE '' ESCAPE EXPORT_SET(1, 1, 1, 1, '');
--#
-- source: t/ctype_latin1_de.test:14
select @@collation_connection;
--#
-- source: t/ctype_latin1_de.test:20
create table t1 (a char (20) not null, b int not null primary key auto_increment, index (a,b));
--#
-- source: t/ctype_latin1_de.test:27
select a,b from t1 order by a,b;
--#
-- source: t/ctype_latin1_de.test:28
select a,b from t1 order by upper(a),b;
--#
-- source: t/ctype_latin1_de.test:29
select a from t1 order by a desc,b;
--#
-- source: t/ctype_latin1_de.test:38
select * from t1 where a like "%U%";
--#
-- source: t/ctype_latin1_de.test:40
select * from t1 where a like "%ss%";
--#
-- source: t/ctype_latin1_de.test:69
create table t1 (word varchar(255) not null, word2 varchar(255) not null default '', index(word));
--#
-- source: t/ctype_latin1_de.test:71
insert into t1 (word) values ('ss'),(0xDF),(0xE4),('ae');
--#
-- source: t/ctype_latin1_de.test:72
update t1 set word2=word;
--#
-- source: t/ctype_latin1_de.test:74
select word, word=cast(0xdf AS CHAR) as t from t1 having t > 0;
--#
-- source: t/ctype_latin1_de.test:76
select * from t1 where word=CAST(0xDF as CHAR);
--#
-- source: t/ctype_latin1_de.test:78
select * from t1 where word2=CAST(0xDF as CHAR);
--#
-- source: t/ctype_latin1_de.test:79
select * from t1 where word='ae';
--#
-- source: t/ctype_latin1_de.test:80
select * from t1 where word= 0xe4 or word=CAST(0xe4 as CHAR);
--#
-- source: t/ctype_latin1_de.test:82
select * from t1 where word between CAST(0xDF AS CHAR) and CAST(0xDF AS CHAR);
--#
-- source: t/ctype_latin1_de.test:83
select * from t1 where word like 'ae';
--#
-- source: t/ctype_latin1_de.test:84
select * from t1 where word like 'AE';
--#
-- source: t/ctype_latin1_de.test:86
select * from t1 where word like CAST(0xDF as CHAR);
--#
-- source: t/ctype_latin1_de.test:92
CREATE TABLE t1 (
  autor varchar(80) NOT NULL default '',
  PRIMARY KEY  (autor)
);
--#
-- source: t/ctype_latin1_de.test:96
INSERT INTO t1 VALUES ('Powell, B.'),('Powell, Bud.'),('Powell, L. H.'),('Power, H.'),
('Poynter, M. A. L. Lane'),('Poynting, J. H. und J. J. Thomson.'),('Pozzi, S(amuel-Jean).'),
('Pozzi, Samuel-Jean.'),('Pozzo, A.'),('Pozzoli, Serge.');
--#
-- source: t/ctype_latin1_de.test:99
SELECT * FROM t1 WHERE autor LIKE 'Poz%' ORDER BY autor;
--#
-- source: t/ctype_latin1_de.test:106
CREATE TABLE t1 (
s1 CHAR(5) CHARACTER SET latin1 COLLATE latin1_german2_ci
);
--#
-- source: t/ctype_latin1_de.test:111
INSERT INTO t1 VALUES ('ue');
--#
-- source: t/ctype_latin1_de.test:112
SELECT DISTINCT s1 FROM t1;
--#
-- source: t/ctype_latin1_de.test:113
SELECT s1,COUNT(*) FROM t1 GROUP BY s1;
--#
-- source: t/ctype_latin1_de.test:114
SELECT COUNT(DISTINCT s1) FROM t1;
--#
-- source: t/ctype_latin1_de.test:126
create table t1 (s1 char(5) character set latin1 collate latin1_german2_ci);
--#
-- source: t/ctype_latin1_de.test:127
insert into t1 values (0xf6)  ;
--#
-- source: t/ctype_latin1_de.test:128
select * from t1 where length(s1)=1 and s1='oe';
--#
-- source: t/ctype_latin1_de.test:151
select hex(weight_string('S'));
--#
-- source: t/ctype_latin1_de.test:152
select hex(weight_string('s'));
--#
-- source: t/ctype_latin1_de_myisam.test:26
create table t1 (a varchar(10), key(a), fulltext (a)) engine=myisam;
--#
-- source: t/ctype_latin1_de_myisam.test:27
insert into t1 values ("a"),("abc"),("abcd"),("hello"),("test");
--#
-- source: t/ctype_latin1_de_myisam.test:28
select * from t1 where a like "abc%";
--#
-- source: t/ctype_latin1_de_myisam.test:29
select * from t1 where a like "test%";
--#
-- source: t/ctype_latin1_de_myisam.test:30
select * from t1 where a like "te_t";
--#
-- source: t/ctype_latin1_de_myisam.test:42
CREATE TABLE t1 (
  col1 varchar(255) NOT NULL default ''
) ENGINE=MyISAM DEFAULT CHARSET=latin1 collate latin1_german2_ci;
--#
-- source: t/ctype_latin2.test:10
CREATE TABLE t1 (a char(1) character set latin2);
--#
-- source: t/ctype_latin2.test:43
SELECT hex(a) ha, hex(lower(a)) hl, hex(upper(a)) hu
from t1 order by ha;
--#
-- source: t/ctype_latin2_ch.test:14
select 'A' = 'a' collate latin2_czech_cs;
--#
-- source: t/ctype_latin2_ch.test:15
create table t1 (
    id  int(5) not null,    
    tt  char(255) not null
) character set latin2 collate latin2_czech_cs;
--#
-- source: t/ctype_latin2_ch.test:19
insert into t1 values (1,'Aa');
--#
-- source: t/ctype_latin2_ch.test:20
insert into t1 values (2,'Aas');
--#
-- source: t/ctype_latin2_ch.test:22
select * from t1 where tt like 'Aa%';
--#
-- source: t/ctype_latin2_ch.test:23
select * from t1 ignore index (primary) where tt like 'Aa%';
--#
-- source: t/ctype_latin2_ch.test:24
select * from t1 where tt like '%Aa%';
--#
-- source: t/ctype_latin2_ch.test:25
select * from t1 where tt like 'AA%';
--#
-- source: t/ctype_latin2_ch.test:26
select * from t1 ignore index (primary) where tt like 'AA%';
--#
-- source: t/ctype_latin2_ch.test:27
select * from t1 where tt like '%AA%';
--#
-- source: t/ctype_latin2_ch.test:44
create table t1 (
  a varchar(2) character set latin2 collate latin2_czech_cs,
  primary key(a)
);
--#
-- source: t/ctype_latin2_ch.test:48
insert into t1 set a=0x5ff;
--#
-- source: t/ctype_latin2_ch.test:49
insert into t1 set a=0xff;
--#
-- source: t/ctype_latin2_ch.test:57
create table t1 (
  ch varchar(1),
  name varchar(64)
) character set latin2 collate latin2_czech_cs;
--#
-- source: t/ctype_latin2_ch.test:62
insert into t1 values (0x6F,'LATIN SMALL LETTER O');
--#
-- source: t/ctype_latin2_ch.test:63
insert into t1 values (0xF3,'LATIN SMALL LETTER O WITH ACUTE');
--#
-- source: t/ctype_latin2_ch.test:64
insert into t1 values (0xF4,'LATIN SMALL LETTER O WITH CIRCUMFLEX');
--#
-- source: t/ctype_latin2_ch.test:65
insert into t1 values (0xF6,'LATIN SMALL LETTER O WITH DIAERESIS');
--#
-- source: t/ctype_latin2_ch.test:66
insert into t1 values (0xF5,'LATIN SMALL LETTER O WITH DOUBLE ACUTE');
--#
-- source: t/ctype_latin2_ch.test:67
insert into t1 values (0x4F,'LATIN CAPITAL LETTER O');
--#
-- source: t/ctype_latin2_ch.test:68
insert into t1 values (0xD3,'LATIN CAPITAL LETTER O WITH ACUTE');
--#
-- source: t/ctype_latin2_ch.test:69
insert into t1 values (0xD4,'LATIN CAPITAL LETTER O WITH CURCUMFLEX');
--#
-- source: t/ctype_latin2_ch.test:70
insert into t1 values (0xD6,'LATIN CAPITAL LETTER O WITH DIAERESIS');
--#
-- source: t/ctype_latin2_ch.test:71
insert into t1 values (0xD5,'LATIN CAPITAL LETTER O WITH DOUBLE ACUTE');
--#
-- source: t/ctype_latin2_ch.test:73
insert into t1 values (0x75,'LATIN SMALL LETTER U');
--#
-- source: t/ctype_latin2_ch.test:74
insert into t1 values (0xFA,'LATIN SMALL LETTER U WITH ACUTE');
--#
-- source: t/ctype_latin2_ch.test:75
insert into t1 values (0xF9,'LATIN SMALL LETTER U WITH RING ABOVE');
--#
-- source: t/ctype_latin2_ch.test:76
insert into t1 values (0xFC,'LATIN SMALL LETTER U WITH DIAERESIS');
--#
-- source: t/ctype_latin2_ch.test:77
insert into t1 values (0xFB,'LATIN SMALL LETTER U WITH DOUBLE ACUTE');
--#
-- source: t/ctype_latin2_ch.test:78
insert into t1 values (0x55,'LATIN CAPITAL LETTER U');
--#
-- source: t/ctype_latin2_ch.test:79
insert into t1 values (0xDA,'LATIN CAPITAL LETTER U WITH ACUTE');
--#
-- source: t/ctype_latin2_ch.test:80
insert into t1 values (0xD9,'LATIN CAPITAL LETTER U WITH RING ABOVE');
--#
-- source: t/ctype_latin2_ch.test:81
insert into t1 values (0xDC,'LATIN CAPITAL LETTER U WITH DIAERESIS');
--#
-- source: t/ctype_latin2_ch.test:82
insert into t1 values (0xDB,'LATIN CAPITAL LETTER U WITH DOUBLE ACUTE');
--#
-- source: t/ctype_latin2_ch.test:83
select hex(weight_string(ch)) w, name from t1 order by ch;
--#
-- source: t/ctype_latin2_ch.test:99
insert into t1 values (0x75,'LATIN _SMALL_ LETTER U');
--#
-- source: t/ctype_latin2_ch.test:100
insert into t1 values (0xFA,'LATIN _SMALL_ LETTER U WITH ACUTE');
--#
-- source: t/ctype_latin2_ch.test:101
insert into t1 values (0xF9,'LATIN _SMALL_ LETTER U WITH RING ABOVE');
--#
-- source: t/ctype_latin2_ch.test:102
insert into t1 values (0xFC,'LATIN _SMALL_ LETTER U WITH DIAERESIS');
--#
-- source: t/ctype_latin2_ch.test:103
insert into t1 values (0xFB,'LATIN _SMALL_ LETTER U WITH DOUBLE ACUTE');
--#
-- source: t/ctype_latin2_ch.test:110
select hex(weight_string(ch)) w, name from t1 order by concat(ch);
--#
-- source: t/ctype_latin2_ch.test:114
CREATE TABLE t1 ENGINE=INNODB AS SELECT repeat('a', 5) AS s1 LIMIT 0;
--#
-- source: t/ctype_latin2_ch.test:116
INSERT INTO t1 VALUES ('x'),('y'),('z'),('X'),('Y'),('Z');
--#
-- source: t/ctype_latin2_ch.test:117
SELECT * FROM t1 GROUP BY s1;
--#
-- source: t/ctype_latin2_ch.test:118
SELECT * FROM t1 ORDER BY s1;
--#
-- source: t/ctype_latin2_ch.test:119
CREATE INDEX i1 ON t1 (s1);
--#
-- source: t/ctype_latin2_ch.test:126
CREATE TABLE t1 ENGINE=FALCON AS SELECT repeat('a', 5) AS s1 LIMIT 0;
--#
-- source: t/ctype_latin2_ch.test:139
CREATE TABLE t1 ENGINE=MARIA AS SELECT repeat('a', 5) AS s1 LIMIT 0;
--#
-- source: t/ctype_latin2_ch.test:155
CREATE TABLE t2(colours SET('red','blue','yellow'))CHARACTER SET latin2 COLLATE
latin2_czech_cs;
--#
-- source: t/ctype_latin2_ch.test:157
CREATE TABLE t1(continent ENUM('Asia', 'Europe','Africa','Antartica'))CHARACTER SET latin2
COLLATE latin2_czech_cs;
--#
-- source: t/ctype_latin2_ch.test:159
INSERT INTO t1 VALUES('Asia');
--#
-- source: t/ctype_latin2_ch.test:160
INSERT INTO t2 VALUES('blue');
--#
-- source: t/ctype_latin2_ch_myisam.test:10
CREATE TABLE t1 ENGINE=MYISAM AS SELECT repeat('a', 5) AS s1 LIMIT 0;
--#
-- source: t/ctype_latin2_ch_myisam.test:25
CREATE TABLE `t1` (
  `ID` smallint(5) unsigned zerofill NOT NULL AUTO_INCREMENT,
  `Post` enum('','B','O','Z','U') COLLATE latin2_czech_cs DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=MyISAM AUTO_INCREMENT=135 DEFAULT CHARSET=latin2;
--#
-- source: t/ctype_latin2_ch_myisam.test:31
INSERT INTO t1 (ID,Post) VALUES (00041,'');
--#
-- source: t/ctype_latin2_ch_myisam.test:32
SELECT ID, Post, HEX(WEIGHT_STRING(Post)) FROM t1;
--#
-- source: t/ctype_ldml.test:14
CREATE TABLE t1 (
 name VARCHAR(64),
 phone VARCHAR(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_phone_ci
);
--#
-- source: t/ctype_ldml.test:18
INSERT INTO t1 VALUES ('Svoj','+7 912 800 80 02');
--#
-- source: t/ctype_ldml.test:19
INSERT INTO t1 VALUES ('Hf','+7 (912) 800 80 04');
--#
-- source: t/ctype_ldml.test:20
INSERT INTO t1 VALUES ('Bar','+7-912-800-80-01');
--#
-- source: t/ctype_ldml.test:21
INSERT INTO t1 VALUES ('Ramil','(7912) 800 80 03');
--#
-- source: t/ctype_ldml.test:22
INSERT INTO t1 VALUES ('Sanja','+380 (912) 8008005');
--#
-- source: t/ctype_ldml.test:23
SELECT * FROM t1 ORDER BY phone;
--#
-- source: t/ctype_ldml.test:24
SELECT * FROM t1 WHERE phone='+7(912)800-80-01';
--#
-- source: t/ctype_ldml.test:25
SELECT * FROM t1 WHERE phone='79128008001';
--#
-- source: t/ctype_ldml.test:26
SELECT * FROM t1 WHERE phone='7 9 1 2 8 0 0 8 0 0 1';
--#
-- source: t/ctype_ldml.test:30
create table t1 (c1 char(1) character set utf8mb3 COLLATE utf8mb3_test_ci);
--#
-- source: t/ctype_ldml.test:31
insert into t1 values ('a');
--#
-- source: t/ctype_ldml.test:32
select * from t1 where c1='b';
--#
-- source: t/ctype_ldml.test:36
create table t1 (c1 char(1) character set ucs2 collate ucs2_test_ci);
--#
-- source: t/ctype_ldml.test:42
create table t1 (c1 char(1) character set utf8mb4 collate utf8mb4_test_ci);
--#
-- source: t/ctype_ldml.test:48
create table t1 (c1 char(1) character set utf16 collate utf16_test_ci);
--#
-- source: t/ctype_ldml.test:54
create table t1 (c1 char(1) character set utf32 collate utf32_test_ci);
--#
-- source: t/ctype_ldml.test:60
SELECT hex(weight_string(_utf8mb4'a' collate utf8mb4_test_ci));
--#
-- source: t/ctype_ldml.test:84
CREATE TABLE t1 (
  col1 varchar(100) character set utf8mb3 COLLATE utf8mb3_test_ci
);
--#
-- source: t/ctype_ldml.test:87
INSERT INTO t1 (col1) VALUES ('abcd'),('efgh'),('ijkl');
--#
-- source: t/ctype_ldml.test:92
UPDATE t1 SET col2=col1;
--#
-- source: t/ctype_ldml.test:93
SELECT * FROM t1 WHERE col1=col2 ORDER BY col1;
--#
-- source: t/ctype_ldml.test:99
CREATE TABLE t1 (a VARCHAR(10)) CHARACTER SET utf8mb3 COLLATE utf8mb3_test_ci;
--#
-- source: t/ctype_ldml.test:100
INSERT INTO t1 (a) VALUES ('hello!');
--#
-- source: t/ctype_ldml.test:101
SELECT * FROM t1 WHERE LOWER(a)=LOWER('N');
--#
-- source: t/ctype_ldml.test:107
CREATE TABLE t1 (a VARCHAR(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_test_ci);
--#
-- source: t/ctype_ldml.test:108
INSERT INTO t1 (a) VALUES ('Hello');
--#
-- source: t/ctype_ldml.test:109
SELECT a, UPPER(a), LOWER(a) FROM t1;
--#
-- source: t/ctype_ldml.test:117
CREATE TABLE t1 (c1 VARCHAR(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_test_ci);
--#
-- source: t/ctype_ldml.test:118
INSERT IGNORE INTO t1 SELECT REPEAT('a',11);
--#
-- source: t/ctype_ldml.test:127
create table t1 (c1 char(1) character set ucs2 collate ucs2_vn_ci);
--#
-- source: t/ctype_ldml.test:128
insert into t1 values (0x0061),(0x0041),(0x00E0),(0x00C0),(0x1EA3),(0x1EA2),
                      (0x00E3),(0x00C3),(0x00E1),(0x00C1),(0x1EA1),(0x1EA0);
--#
-- source: t/ctype_ldml.test:130
insert into t1 values (0x0103),(0x0102),(0x1EB1),(0x1EB0),(0x1EB3),(0x1EB2),
                      (0x1EB5),(0x1EB4),(0x1EAF),(0x1EAE),(0x1EB7),(0x1EB6);
--#
-- source: t/ctype_ldml.test:132
insert into t1 values (0x00E2),(0x00C2),(0x1EA7),(0x1EA6),(0x1EA9),(0x1EA8),
                      (0x1EAB),(0x1EAA),(0x1EA5),(0x1EA4),(0x1EAD),(0x1EAC);
--#
-- source: t/ctype_ldml.test:134
insert into t1 values ('b'),('B'),('c'),('C');
--#
-- source: t/ctype_ldml.test:135
insert into t1 values ('d'),('D'),(0x0111),(0x0110);
--#
-- source: t/ctype_ldml.test:136
insert into t1 values (0x0065),(0x0045),(0x00E8),(0x00C8),(0x1EBB),(0x1EBA),
                      (0x1EBD),(0x1EBC),(0x00E9),(0x00C9),(0x1EB9),(0x1EB8);
--#
-- source: t/ctype_ldml.test:138
insert into t1 values (0x00EA),(0x00CA),(0x1EC1),(0x1EC0),(0x1EC3),(0x1EC2),
                      (0x1EC5),(0x1EC4),(0x1EBF),(0x1EBE),(0x1EC7),(0x1EC6);
--#
-- source: t/ctype_ldml.test:140
insert into t1 values ('g'),('G'),('h'),('H');
--#
-- source: t/ctype_ldml.test:141
insert into t1 values (0x0069),(0x0049),(0x00EC),(0x00CC),(0x1EC9),(0x1EC8),
                      (0x0129),(0x0128),(0x00ED),(0x00CD),(0x1ECB),(0x1ECA);
--#
-- source: t/ctype_ldml.test:143
insert into t1 values ('k'),('K'),('l'),('L'),('m'),('M');
--#
-- source: t/ctype_ldml.test:144
insert into t1 values (0x006F),(0x004F),(0x00F2),(0x00D2),(0x1ECF),(0x1ECE),
                      (0x00F5),(0x00D5),(0x00F3),(0x00D3),(0x1ECD),(0x1ECC);
--#
-- source: t/ctype_ldml.test:146
insert into t1 values (0x00F4),(0x00D4),(0x1ED3),(0x1ED2),(0x1ED5),(0x1ED4),
                      (0x1ED7),(0x1ED6),(0x1ED1),(0x1ED0),(0x1ED9),(0x1ED8);
--#
-- source: t/ctype_ldml.test:148
insert into t1 values (0x01A1),(0x01A0),(0x1EDD),(0x1EDC),(0x1EDF),(0x1EDE),
                      (0x1EE1),(0x1EE0),(0x1EDB),(0x1EDA),(0x1EE3),(0x1EE2);
--#
-- source: t/ctype_ldml.test:150
insert into t1 values ('p'),('P'),('q'),('Q'),('r'),('R'),('s'),('S'),('t'),('T');
--#
-- source: t/ctype_ldml.test:151
insert into t1 values (0x0075),(0x0055),(0x00F9),(0x00D9),(0x1EE7),(0x1EE6),
                      (0x0169),(0x0168),(0x00FA),(0x00DA),(0x1EE5),(0x1EE4);
--#
-- source: t/ctype_ldml.test:153
insert into t1 values (0x01B0),(0x01AF),(0x1EEB),(0x1EEA),(0x1EED),(0x1EEC),
                      (0x1EEF),(0x1EEE),(0x1EE9),(0x1EE8),(0x1EF1),(0x1EF0);
--#
-- source: t/ctype_ldml.test:155
insert into t1 values ('v'),('V'),('x'),('X');
--#
-- source: t/ctype_ldml.test:156
insert into t1 values (0x0079),(0x0059),(0x1EF3),(0x1EF2),(0x1EF7),(0x1EF6),
                      (0x1EF9),(0x1EF8),(0x00FD),(0x00DD),(0x1EF5),(0x1EF4);
--#
-- source: t/ctype_ldml.test:158
select hex(c1) as h, c1 from t1 order by c1, h;
--#
-- source: t/ctype_ldml.test:159
select group_concat(hex(c1) order by hex(c1)) from t1 group by c1;
--#
-- source: t/ctype_ldml.test:160
select group_concat(c1 order by hex(c1) SEPARATOR '') from t1 group by c1;
--#
-- source: t/ctype_ldml.test:166
select "foo" = "foo " collate latin1_test;
--#
-- source: t/ctype_ldml.test:172
select collation_name, character_set_name, id from information_schema.collations where id>256 order by id;
--#
-- source: t/ctype_ldml.test:187
CREATE TABLE t1 (s1 char(10) character set utf8mb3 COLLATE utf8mb3_maxuserid_ci);
--#
-- source: t/ctype_ldml.test:188
INSERT INTO t1 VALUES ('a'),('b');
--#
-- source: t/ctype_ldml.test:201
SELECT hex(weight_string(_utf8mb4'a' collate utf8mb4_test_400_ci));
--#
-- source: t/ctype_ldml.test:212
CREATE TABLE t1 AS SELECT REPEAT(' ', 16) AS a LIMIT 0;
--#
-- source: t/ctype_ldml.test:215
INSERT INTO t1 VALUES ('012345'),('001234'),('000123'),('000012'),('000001');
--#
-- source: t/ctype_ldml.test:216
INSERT INTO t1 VALUES ('12345'),('01234'),('00123'),('00012'),('00001');
--#
-- source: t/ctype_ldml.test:217
INSERT INTO t1 VALUES ('1234'),('0123'),('0012'),('0001');
--#
-- source: t/ctype_ldml.test:218
INSERT INTO t1 VALUES ('123'),('012'),('001');
--#
-- source: t/ctype_ldml.test:219
INSERT INTO t1 VALUES ('12'),('01');
--#
-- source: t/ctype_ldml.test:220
INSERT INTO t1 VALUES ('1'),('9');
--#
-- source: t/ctype_ldml.test:224
INSERT INTO t1 VALUES ('a'),('b'),('c'),('d'),('e');
--#
-- source: t/ctype_ldml.test:233
INSERT INTO t1 VALUES ('a'),('~'),('!'),('@'),('#'),('$'),('%'),('^');
--#
-- source: t/ctype_ldml.test:234
INSERT INTO t1 VALUES ('('),(')'),('-'),('+'),('|'),('='),(':'),(';');
--#
-- source: t/ctype_ldml.test:235
INSERT INTO t1 VALUES ('"'),('\''),('?');
--#
-- source: t/ctype_ldml.test:237
INSERT INTO t1 VALUES ('ch'),('k'),('cs'),('ccs'),('cscs');
--#
-- source: t/ctype_ldml.test:239
INSERT INTO t1 VALUES ('aa-'),('ab-'),('ac-'),('ad-'),('ae-'),('af-'),('az-');
--#
-- source: t/ctype_ldml.test:241
INSERT INTO t1 VALUES ('lp-fni'),('lp-lni');
--#
-- source: t/ctype_ldml.test:242
INSERT INTO t1 VALUES ('lp-fpi'),('lp-lpi');
--#
-- source: t/ctype_ldml.test:243
INSERT INTO t1 VALUES ('lp-fsi'),('lp-lsi');
--#
-- source: t/ctype_ldml.test:244
INSERT INTO t1 VALUES ('lp-fti'),('lp-lti');
--#
-- source: t/ctype_ldml.test:245
INSERT INTO t1 VALUES ('lp-ft'),('lp-lt');
--#
-- source: t/ctype_ldml.test:246
INSERT INTO t1 VALUES ('lp-fv'),('lp-lv');
--#
-- source: t/ctype_ldml.test:248
INSERT INTO t1 VALUES ('lb-fni'),('lb-lni');
--#
-- source: t/ctype_ldml.test:249
INSERT INTO t1 VALUES ('lb-fv'),('lb-lv');
--#
-- source: t/ctype_ldml.test:259
SELECT a, HEX(WEIGHT_STRING(a)) FROM t1 ORDER BY a, LENGTH(a), BINARY(a);
--#
-- source: t/ctype_ldml.test:281
CREATE TABLE t1 AS SELECT REPEAT(' ', 10) AS a LIMIT 0;
--#
-- source: t/ctype_ldml.test:282
INSERT INTO t1 VALUES ('\\'),('u'),('x'),('X');
--#
-- source: t/ctype_ldml.test:290
CREATE TABLE t1 AS SELECT REPEAT (' ', 10) AS a LIMIT 0;
--#
-- source: t/ctype_ldml.test:349
INSERT INTO t1 VALUES ('a'),('b'),('c'),('d'),('e'),('f'),('g'),('h'),('i');
--#
-- source: t/ctype_ldml.test:350
INSERT INTO t1 VALUES ('j'),('k'),('l'),('m'),('n'),('o'),('p'),('q'),('r');
--#
-- source: t/ctype_ldml.test:351
INSERT INTO t1 VALUES ('s'),('t'),('u'),('v'),('w'),('x'),('y'),('z');
--#
-- source: t/ctype_ldml.test:352
INSERT INTO t1 VALUES ('aa'),('aaa');
--#
-- source: t/ctype_ldml.test:353
INSERT INTO t1 VALUES ('A'),('B'),('C'),('D'),('E'),('F'),('G'),('H'),('I');
--#
-- source: t/ctype_ldml.test:354
INSERT INTO t1 VALUES ('J'),('K'),('L'),('M'),('N'),('O'),('P'),('Q'),('R');
--#
-- source: t/ctype_ldml.test:355
INSERT INTO t1 VALUES ('S'),('T'),('U'),('V'),('W'),('X'),('Y'),('Z');
--#
-- source: t/ctype_ldml.test:356
INSERT INTO t1 VALUES ('AA'),('AAA');
--#
-- source: t/ctype_like_range.test:5
DROP VIEW IF EXISTS v1;
--#
-- source: t/ctype_like_range.test:8
CREATE TABLE t1 (id INT NOT NULL AUTO_INCREMENT PRIMARY KEY, a VARBINARY(32));
--#
-- source: t/ctype_like_range.test:9
INSERT INTO t1 (a) VALUES (''),('_'),('%'),('\_'),('\%'),('\\');
--#
-- source: t/ctype_like_range.test:10
INSERT INTO t1 (a) VALUES ('a'),('c');
--#
-- source: t/ctype_like_range.test:11
INSERT INTO t1 (a) VALUES ('a_'),('c_');
--#
-- source: t/ctype_like_range.test:12
INSERT INTO t1 (a) VALUES ('a%'),('c%');
--#
-- source: t/ctype_like_range.test:13
INSERT INTO t1 (a) VALUES ('aa'),('cc'),('ch');
--#
-- source: t/ctype_like_range.test:14
INSERT INTO t1 (a) VALUES ('aa_'),('cc_'),('ch_');
--#
-- source: t/ctype_like_range.test:15
INSERT INTO t1 (a) VALUES ('aa%'),('cc%'),('ch%');
--#
-- source: t/ctype_like_range.test:16
INSERT INTO t1 (a) VALUES ('aaa'),('ccc'),('cch');
--#
-- source: t/ctype_like_range.test:17
INSERT INTO t1 (a) VALUES ('aaa_'),('ccc_'),('cch_');
--#
-- source: t/ctype_like_range.test:18
INSERT INTO t1 (a) VALUES ('aaa%'),('ccc%'),('cch%');
--#
-- source: t/ctype_like_range.test:19
INSERT INTO t1 (a) VALUES ('aaaaaaaaaaaaaaaaaaaa');
--#
-- source: t/ctype_like_range.test:20
INSERT INTO t1 (a) VALUES ('caaaaaaaaaaaaaaaaaaa');
--#
-- source: t/ctype_like_range.test:22
CREATE VIEW v1 AS
  SELECT id, 'a' AS name, a AS val FROM t1
UNION
  SELECT id, 'mn', HEX(LIKE_RANGE_MIN(a, 16)) AS min FROM t1
UNION
  SELECT id, 'mx', HEX(LIKE_RANGE_MAX(a, 16)) AS max FROM t1
UNION
  SELECT id, 'sp', REPEAT('-', 32) AS sep FROM t1
ORDER BY id, name;
--#
-- source: t/ctype_many.test:27
ALTER TABLE t1 ADD latin5_f CHAR(32) NOT NULL;
--#
-- source: t/ctype_many.test:33
ALTER TABLE t1 ADD latin2_f CHAR(32) NOT NULL;
--#
-- source: t/ctype_many.test:38
ALTER TABLE t1 DROP latin2_f, DROP latin5_f;
--#
-- source: t/ctype_many.test:44
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('a','LAT SMALL A');
--#
-- source: t/ctype_many.test:45
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('b','LAT SMALL B');
--#
-- source: t/ctype_many.test:46
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('c','LAT SMALL C');
--#
-- source: t/ctype_many.test:47
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('d','LAT SMALL D');
--#
-- source: t/ctype_many.test:48
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('e','LAT SMALL E');
--#
-- source: t/ctype_many.test:49
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('f','LAT SMALL F');
--#
-- source: t/ctype_many.test:50
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('g','LAT SMALL G');
--#
-- source: t/ctype_many.test:51
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('h','LAT SMALL H');
--#
-- source: t/ctype_many.test:52
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('i','LAT SMALL I');
--#
-- source: t/ctype_many.test:53
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('j','LAT SMALL J');
--#
-- source: t/ctype_many.test:54
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('k','LAT SMALL K');
--#
-- source: t/ctype_many.test:55
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('l','LAT SMALL L');
--#
-- source: t/ctype_many.test:56
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('m','LAT SMALL M');
--#
-- source: t/ctype_many.test:57
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('n','LAT SMALL N');
--#
-- source: t/ctype_many.test:58
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('o','LAT SMALL O');
--#
-- source: t/ctype_many.test:59
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('p','LAT SMALL P');
--#
-- source: t/ctype_many.test:60
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('q','LAT SMALL Q');
--#
-- source: t/ctype_many.test:61
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('r','LAT SMALL R');
--#
-- source: t/ctype_many.test:62
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('s','LAT SMALL S');
--#
-- source: t/ctype_many.test:63
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('t','LAT SMALL T');
--#
-- source: t/ctype_many.test:64
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('u','LAT SMALL U');
--#
-- source: t/ctype_many.test:65
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('v','LAT SMALL V');
--#
-- source: t/ctype_many.test:66
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('w','LAT SMALL W');
--#
-- source: t/ctype_many.test:67
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('x','LAT SMALL X');
--#
-- source: t/ctype_many.test:68
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('y','LAT SMALL Y');
--#
-- source: t/ctype_many.test:69
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('z','LAT SMALL Z');
--#
-- source: t/ctype_many.test:70
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('A','LAT CAPIT A');
--#
-- source: t/ctype_many.test:71
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('B','LAT CAPIT B');
--#
-- source: t/ctype_many.test:72
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('C','LAT CAPIT C');
--#
-- source: t/ctype_many.test:73
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('D','LAT CAPIT D');
--#
-- source: t/ctype_many.test:74
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('E','LAT CAPIT E');
--#
-- source: t/ctype_many.test:75
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('F','LAT CAPIT F');
--#
-- source: t/ctype_many.test:76
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('G','LAT CAPIT G');
--#
-- source: t/ctype_many.test:77
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('H','LAT CAPIT H');
--#
-- source: t/ctype_many.test:78
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('I','LAT CAPIT I');
--#
-- source: t/ctype_many.test:79
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('J','LAT CAPIT J');
--#
-- source: t/ctype_many.test:80
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('K','LAT CAPIT K');
--#
-- source: t/ctype_many.test:81
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('L','LAT CAPIT L');
--#
-- source: t/ctype_many.test:82
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('M','LAT CAPIT M');
--#
-- source: t/ctype_many.test:83
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('N','LAT CAPIT N');
--#
-- source: t/ctype_many.test:84
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('O','LAT CAPIT O');
--#
-- source: t/ctype_many.test:85
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('P','LAT CAPIT P');
--#
-- source: t/ctype_many.test:86
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('Q','LAT CAPIT Q');
--#
-- source: t/ctype_many.test:87
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('R','LAT CAPIT R');
--#
-- source: t/ctype_many.test:88
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('S','LAT CAPIT S');
--#
-- source: t/ctype_many.test:89
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('T','LAT CAPIT T');
--#
-- source: t/ctype_many.test:90
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('U','LAT CAPIT U');
--#
-- source: t/ctype_many.test:91
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('V','LAT CAPIT V');
--#
-- source: t/ctype_many.test:92
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('W','LAT CAPIT W');
--#
-- source: t/ctype_many.test:93
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('X','LAT CAPIT X');
--#
-- source: t/ctype_many.test:94
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('Y','LAT CAPIT Y');
--#
-- source: t/ctype_many.test:95
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('Z','LAT CAPIT Z');
--#
-- source: t/ctype_many.test:162
SELECT koi8_ru_f,MIN(comment),COUNT(*) FROM t1 GROUP BY 1;
--#
-- source: t/ctype_many.test:164
ALTER TABLE t1 ADD utf8_f CHAR(32) CHARACTER SET utf8mb3 NOT NULL default '';
--#
-- source: t/ctype_many.test:171
UPDATE t1 SET bin_f=koi8_ru_f;
--#
-- source: t/ctype_many.test:172
SELECT COUNT(DISTINCT bin_f),COUNT(DISTINCT koi8_ru_f),COUNT(DISTINCT utf8_f) FROM t1;
--#
-- source: t/ctype_many.test:174
SELECT koi8_ru_f,MIN(comment) FROM t1 GROUP BY 1;
--#
-- source: t/ctype_many.test:175
SELECT utf8_f,MIN(comment) FROM t1 GROUP BY 1;
--#
-- source: t/ctype_many.test:176
SELECT DISTINCT koi8_ru_f FROM t1;
--#
-- source: t/ctype_many.test:177
SELECT DISTINCT utf8_f FROM t1;
--#
-- source: t/ctype_many.test:178
SELECT lower(koi8_ru_f) FROM t1 ORDER BY 1 DESC;
--#
-- source: t/ctype_many.test:179
SELECT lower(utf8_f) FROM t1 ORDER BY 1 DESC;
--#
-- source: t/ctype_many.test:191
ALTER TABLE t1 ADD ucs2_f CHAR(32) CHARACTER SET ucs2;
--#
-- source: t/ctype_many.test:197
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0391,'GREEK CAPIT ALPHA');
--#
-- source: t/ctype_many.test:198
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0392,'GREEK CAPIT BETA');
--#
-- source: t/ctype_many.test:199
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0393,'GREEK CAPIT GAMMA');
--#
-- source: t/ctype_many.test:200
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0394,'GREEK CAPIT DELTA');
--#
-- source: t/ctype_many.test:201
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0395,'GREEK CAPIT EPSILON');
--#
-- source: t/ctype_many.test:202
INSERT INTO t1 (ucs2_f,comment) VALUES (0x03B1,'GREEK SMALL ALPHA');
--#
-- source: t/ctype_many.test:203
INSERT INTO t1 (ucs2_f,comment) VALUES (0x03B2,'GREEK SMALL BETA');
--#
-- source: t/ctype_many.test:204
INSERT INTO t1 (ucs2_f,comment) VALUES (0x03B3,'GREEK SMALL GAMMA');
--#
-- source: t/ctype_many.test:205
INSERT INTO t1 (ucs2_f,comment) VALUES (0x03B4,'GREEK SMALL DELTA');
--#
-- source: t/ctype_many.test:206
INSERT INTO t1 (ucs2_f,comment) VALUES (0x03B5,'GREEK SMALL EPSILON');
--#
-- source: t/ctype_many.test:207
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0531,'ARMENIAN CAPIT AYB');
--#
-- source: t/ctype_many.test:208
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0532,'ARMENIAN CAPIT BEN');
--#
-- source: t/ctype_many.test:209
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0533,'ARMENIAN CAPIT GIM');
--#
-- source: t/ctype_many.test:210
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0534,'ARMENIAN CAPIT DA');
--#
-- source: t/ctype_many.test:211
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0535,'ARMENIAN CAPIT ECH');
--#
-- source: t/ctype_many.test:212
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0536,'ARMENIAN CAPIT ZA');
--#
-- source: t/ctype_many.test:213
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0561,'ARMENIAN SMALL YAB');
--#
-- source: t/ctype_many.test:214
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0562,'ARMENIAN SMALL BEN');
--#
-- source: t/ctype_many.test:215
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0563,'ARMENIAN SMALL GIM');
--#
-- source: t/ctype_many.test:216
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0564,'ARMENIAN SMALL DA');
--#
-- source: t/ctype_many.test:217
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0565,'ARMENIAN SMALL ECH');
--#
-- source: t/ctype_many.test:218
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0566,'ARMENIAN SMALL ZA');
--#
-- source: t/ctype_many.test:220
ALTER TABLE t1 ADD armscii8_f CHAR(32) CHARACTER SET armscii8 NOT NULL;
--#
-- source: t/ctype_many.test:221
ALTER TABLE t1 ADD greek_f CHAR(32) CHARACTER SET greek NOT NULL;
--#
-- source: t/ctype_many.test:226
SELECT comment, koi8_ru_f, utf8_f, hex(bin_f), ucs2_f, armscii8_f, greek_f FROM t1;
--#
-- source: t/ctype_many.test:231
SELECT min(comment),count(*) FROM t1 GROUP BY ucs2_f;
--#
-- source: t/ctype_many.test:262
CREATE TABLE t1 (
  utf8mb3 CHAR CHARACTER SET utf8mb3,
  utf8mb4 CHAR CHARACTER SET utf8mb4,
  ucs2 CHAR CHARACTER SET ucs2,
  utf16 CHAR CHARACTER SET utf16,
  utf32 CHAR CHARACTER SET utf32
);
--#
-- source: t/ctype_many.test:269
INSERT INTO t1 VALUES ('','','','','');
--#
-- source: t/ctype_many.test:272
SELECT CHARSET(CONCAT(utf8mb3, utf8mb4)) FROM t1;
--#
-- source: t/ctype_many.test:274
SELECT CHARSET(CONCAT(utf8mb3, ucs2)) FROM t1;
--#
-- source: t/ctype_many.test:276
SELECT CHARSET(CONCAT(utf8mb3, utf16)) FROM t1;
--#
-- source: t/ctype_many.test:277
SELECT CHARSET(CONCAT(utf8mb3, utf32)) FROM t1;
--#
-- source: t/ctype_many.test:281
SELECT CHARSET(CONCAT(utf8mb4, utf8mb3)) FROM t1;
--#
-- source: t/ctype_many.test:282
SELECT CHARSET(CONCAT(utf8mb4, ucs2)) FROM t1;
--#
-- source: t/ctype_many.test:283
SELECT CHARSET(CONCAT(utf8mb4, utf16)) FROM t1;
--#
-- source: t/ctype_many.test:284
SELECT CHARSET(CONCAT(utf8mb4, utf32)) FROM t1;
--#
-- source: t/ctype_many.test:289
SELECT CHARSET(CONCAT(ucs2, utf8mb3)) FROM t1;
--#
-- source: t/ctype_many.test:290
SELECT CHARSET(CONCAT(ucs2, utf8mb4)) FROM t1;
--#
-- source: t/ctype_many.test:292
SELECT CHARSET(CONCAT(ucs2, utf16)) FROM t1;
--#
-- source: t/ctype_many.test:293
SELECT CHARSET(CONCAT(ucs2, utf32)) FROM t1;
--#
-- source: t/ctype_many.test:298
SELECT CHARSET(CONCAT(utf16, utf8mb3)) FROM t1;
--#
-- source: t/ctype_many.test:300
SELECT CHARSET(CONCAT(utf16, ucs2)) FROM t1;
--#
-- source: t/ctype_many.test:301
SELECT CHARSET(CONCAT(utf16, utf8mb4)) FROM t1;
--#
-- source: t/ctype_many.test:302
SELECT CHARSET(CONCAT(utf16, utf32)) FROM t1;
--#
-- source: t/ctype_many.test:306
SELECT CHARSET(CONCAT(utf32, utf8mb3)) FROM t1;
--#
-- source: t/ctype_many.test:307
SELECT CHARSET(CONCAT(utf32, ucs2)) FROM t1;
--#
-- source: t/ctype_many.test:308
SELECT CHARSET(CONCAT(utf32, utf8mb4)) FROM t1;
--#
-- source: t/ctype_many.test:309
SELECT CHARSET(CONCAT(utf32, utf16)) FROM t1;
--#
-- source: t/ctype_many.test:316
CREATE TABLE t1 (a VARCHAR(10) CHARACTER SET utf32);
--#
-- source: t/ctype_many.test:317
CREATE TABLE t2 (a VARCHAR(10) CHARACTER SET ucs2);
--#
-- source: t/ctype_many.test:318
INSERT INTO t1 VALUES (0x10082), (0x12345);
--#
-- source: t/ctype_many.test:320
SELECT HEX(a) FROM t2;
--#
-- source: t/ctype_many.test:334
INSERT INTO t1 VALUES ('a'), ('b');
--#
-- source: t/ctype_many.test:335
CREATE TABLE t2 (a BINARY(1));
--#
-- source: t/ctype_many.test:336
INSERT INTO t2 VALUES ('x'),('z');
--#
-- source: t/ctype_many.test:338
SELECT * FROM t2 WHERE a=(SELECT a FROM t1) AND a=_LATIN1'x';
--#
-- source: t/ctype_mb.test:11
ALTER TABLE t1 ADD c3 CHAR(4) CHARACTER SET utf8mb3;
--#
-- source: t/ctype_mb.test:13
INSERT IGNORE INTO t1 VALUES ('aaaabbbbccccdddd','aaaabbbbccccdddd','aaaabbbbccccdddd');
--#
-- source: t/ctype_mb.test:17
CREATE TABLE t1 (a CHAR(4) CHARACTER SET utf8mb3, KEY key_a(a(3)));
--#
-- source: t/ctype_recoding.test:13
CREATE TABLE t2 (a CHAR(10) CHARACTER SET utf8mb3);
--#
-- source: t/ctype_recoding.test:20
INSERT t2 SELECT * FROM t1;
--#
-- source: t/ctype_recoding.test:28
CREATE TABLE t1 (description text character set cp1250 NOT NULL);
--#
-- source: t/ctype_recoding.test:29
INSERT INTO t1 (description) VALUES (_latin2'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaasssssssssssaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddde');
--#
-- source: t/ctype_recoding.test:30
SELECT description FROM t1;
--#
-- source: t/ctype_recoding.test:35
CREATE TABLE t2 (a TEXT CHARACTER SET utf8mb3);
--#
-- source: t/ctype_recoding.test:83
CREATE TABLE t1 (t text) DEFAULT CHARSET utf8mb3;
--#
-- source: t/ctype_recoding.test:84
INSERT INTO t1 (t) VALUES ('x');
--#
-- source: t/ctype_recoding.test:85
SELECT 1 FROM t1 WHERE CONCAT(_latin1'x') = t;
--#
-- source: t/ctype_recoding.test:171
create table t1 (a char(10) character set koi8r, b text character set koi8r);
--#
-- source: t/ctype_recoding.test:172
insert into t1 values ('test','test');
--#
-- source: t/ctype_recoding.test:184
create table t1 (a char(10) character set cp1251);
--#
-- source: t/ctype_recoding.test:200
create table t1 (a char(1) character set latin1);
--#
-- source: t/ctype_recoding.test:202
select * from t1 where a='a';
--#
-- source: t/ctype_recoding.test:209
create table t1 (a char(10) character set utf8mb3 COLLATE utf8mb3_bin);
--#
-- source: t/ctype_recoding.test:210
insert into t1 values ('       xxx');
--#
-- source: t/ctype_recoding.test:211
select * from t1 where a=lpad('xxx',10,' ');
--#
-- source: t/ctype_recoding.test:218
create table t1 (c1 char(10) character set cp1251);
--#
-- source: t/ctype_sjis.test:8
select 'a' like 'a';
--#
-- source: t/ctype_sjis.test:9
select 'A' like 'a';
--#
-- source: t/ctype_sjis.test:10
select 'A' like 'a' collate sjis_bin;
--#
-- source: t/ctype_sjis.test:22
select hex(@utf81);
--#
-- source: t/ctype_sjis.test:23
select hex(@utf82);
--#
-- source: t/ctype_sjis.test:24
select hex(@utf83);
--#
-- source: t/ctype_sjis.test:25
select hex(@utf84);
--#
-- source: t/ctype_sjis.test:36
create table t1 (a char(10) character set sjis);
--#
-- source: t/ctype_sjis.test:37
insert into t1 values (0x878A);
--#
-- source: t/ctype_sjis.test:47
insert into t1 values (0x9353);
--#
-- source: t/ctype_sjis.test:48
insert into t1 values (0x9373);
--#
-- source: t/ctype_sjis.test:49
select hex(c) from t1;
--#
-- source: t/ctype_sjis.test:56
CREATE TABLE t1 (
 c char(16) default NULL
) DEFAULT CHARSET=sjis;
--#
-- source: t/ctype_sjis.test:59
insert into t1 values(0xb1),(0xb2),(0xb3);
--#
-- source: t/ctype_tis620.test:79
CREATE TABLE t1 (a char(10) not null) CHARACTER SET tis620;
--#
-- source: t/ctype_tis620.test:88
CREATE TABLE t1 (
  `id` int(11) NOT NULL auto_increment,
  `url` varchar(200) NOT NULL default '',
  `name` varchar(250) NOT NULL default '',
  `type` int(11) NOT NULL default '0',
  `website` varchar(250) NOT NULL default '',
  `adddate` date NOT NULL default '0000-00-00',
  `size` varchar(20) NOT NULL default '',
  `movieid` int(11) NOT NULL default '0',
  `musicid` int(11) NOT NULL default '0',
  `star` varchar(20) NOT NULL default '',
  `download` int(11) NOT NULL default '0',
  `lastweek` int(11) NOT NULL default '0',
  `thisweek` int(11) NOT NULL default '0',
  `page` varchar(250) NOT NULL default '',
  PRIMARY KEY  (`id`),
  UNIQUE KEY `url` (`url`)
) CHARACTER SET tis620;
--#
-- source: t/ctype_tis620.test:107
INSERT INTO t1 VALUES
(1,'http://www.siamzone.com/download/download/000001-frodo_1024.jpg','The Lord
of the Rings
Wallpapers',1,'http://www.lordoftherings.net','2002-01-22','',448,0,'',3805,0,0,
'');
--#
-- source: t/ctype_tis620.test:112
INSERT INTO t1 VALUES (2,'http://www.othemovie.com/OScreenSaver1.EXE','O
Screensaver',2,'','2002-01-22','',491,0,'',519,0,0,'');
--#
-- source: t/ctype_tis620.test:114
INSERT INTO t1 VALUES
(3,'http://www.siamzone.com/download/download/000003-jasonx2(800x600).jpg','Jaso
n X Wallpapers',1,'','2002-05-31','',579,0,'',1091,0,0,'');
--#
-- source: t/ctype_tis620.test:117
select * from t1 order by id;
--#
-- source: t/ctype_tis620.test:143
select hex(weight_string(cast(0xE0A1 as char)));
--#
-- source: t/ctype_tis620_myisam.test:11
CREATE TABLE t1 (
  recid int(11) NOT NULL auto_increment,
  dyninfo text,
  PRIMARY KEY  (recid)
) ENGINE=MyISAM CHARACTER SET tis620;
--#
-- source: t/ctype_tis620_myisam.test:19
INSERT INTO t1 VALUES (1,'color=\"STB,NPG\"\r\nengine=\"J30A13\"\r\nframe=\"MRHCG1640YP4\"\r\ngrade=\"V6\"\r\nmodel=\"ACCORD\"\r\nmodelcode=\"CG164YEN\"\r\ntype=\"VT6\"\r\n');
--#
-- source: t/ctype_tis620_myisam.test:20
INSERT INTO t1 VALUES (2,'color=\"HTM,NPG,DEG,RGS\"\r\nengine=\"F23A5YP1\"\r\nframe=\"MRHCF8640YP3\"\r\ngrade=\"EXi AT\"\r\nmodel=\"ACCORD\"\r\nmodelcode=\"CF864YE\"\r\ntype=\"EXA\"\r\n');
--#
-- source: t/ctype_tis620_myisam.test:22
SELECT DISTINCT 
 (IF( LOCATE( 'year=\"', dyninfo ) = 1, 
  SUBSTRING( dyninfo, 6+1, LOCATE('\"\r',dyninfo) - 6 -1), 
  IF( LOCATE( '\nyear=\"', dyninfo ), 
  SUBSTRING( dyninfo, LOCATE( '\nyear=\"', dyninfo ) + 7, 
  LOCATE( '\"\r', SUBSTRING( dyninfo, LOCATE( '\nyear=\"', dyninfo ) +7 )) - 1), '' ))) AS year 
FROM t1
HAVING year != '' ORDER BY year;
--#
-- source: t/ctype_tis620_myisam.test:33
CREATE TABLE t1
(
  name varchar(50) NOT NULL default '',
  excelorder int(11) NOT NULL default '0',
  neworder int(11) NOT NULL default '0'
) ENGINE=MyISAM DEFAULT CHARSET=tis620;
--#
-- source: t/ctype_tis620_myisam.test:41
SELECT name FROM t1 ORDER BY name;
--#
-- source: t/ctype_uca.test:20
select 'a' = 'a', 'a' = 'a ', 'a ' = 'a';
--#
-- source: t/ctype_uca.test:22
select 'a\t' = 'a' , 'a\t' < 'a' , 'a\t' > 'a';
--#
-- source: t/ctype_uca.test:23
select 'a\t' = 'a ', 'a\t' < 'a ', 'a\t' > 'a ';
--#
-- source: t/ctype_uca.test:25
select 'a' = 'a\t', 'a' < 'a\t', 'a' > 'a\t';
--#
-- source: t/ctype_uca.test:26
select 'a ' = 'a\t', 'a ' < 'a\t', 'a ' > 'a\t';
--#
-- source: t/ctype_uca.test:28
select 'a  a' > 'a', 'a  \t' < 'a';
--#
-- source: t/ctype_uca.test:33
select 'c' like '\_' as want0;
--#
-- source: t/ctype_uca.test:36
create table t1 (c1 char(10) character set utf8mb3 COLLATE utf8mb3_bin);
--#
-- source: t/ctype_uca.test:40
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_unicode_ci;
--#
-- source: t/ctype_uca.test:41
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_icelandic_ci;
--#
-- source: t/ctype_uca.test:42
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_latvian_ci;
--#
-- source: t/ctype_uca.test:43
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_romanian_ci;
--#
-- source: t/ctype_uca.test:44
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_slovenian_ci;
--#
-- source: t/ctype_uca.test:45
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_polish_ci;
--#
-- source: t/ctype_uca.test:46
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_estonian_ci;
--#
-- source: t/ctype_uca.test:47
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_spanish_ci;
--#
-- source: t/ctype_uca.test:48
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_swedish_ci;
--#
-- source: t/ctype_uca.test:49
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_turkish_ci;
--#
-- source: t/ctype_uca.test:51
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_czech_ci;
--#
-- source: t/ctype_uca.test:52
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_danish_ci;
--#
-- source: t/ctype_uca.test:53
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_lithuanian_ci;
--#
-- source: t/ctype_uca.test:54
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_slovak_ci;
--#
-- source: t/ctype_uca.test:55
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_spanish2_ci;
--#
-- source: t/ctype_uca.test:56
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_roman_ci;
--#
-- source: t/ctype_uca.test:57
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_esperanto_ci;
--#
-- source: t/ctype_uca.test:58
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_hungarian_ci;
--#
-- source: t/ctype_uca.test:59
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_croatian_ci;
--#
-- source: t/ctype_uca.test:60
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_german2_ci;
--#
-- source: t/ctype_uca.test:61
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_unicode_520_ci;
--#
-- source: t/ctype_uca.test:62
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_vietnamese_ci;
--#
-- source: t/ctype_uca.test:65
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_unicode_ci;
--#
-- source: t/ctype_uca.test:66
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_icelandic_ci;
--#
-- source: t/ctype_uca.test:67
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_latvian_ci;
--#
-- source: t/ctype_uca.test:68
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_romanian_ci;
--#
-- source: t/ctype_uca.test:69
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_slovenian_ci;
--#
-- source: t/ctype_uca.test:70
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_polish_ci;
--#
-- source: t/ctype_uca.test:71
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_estonian_ci;
--#
-- source: t/ctype_uca.test:72
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_spanish_ci;
--#
-- source: t/ctype_uca.test:73
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_swedish_ci;
--#
-- source: t/ctype_uca.test:74
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_turkish_ci;
--#
-- source: t/ctype_uca.test:75
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_czech_ci;
--#
-- source: t/ctype_uca.test:76
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_danish_ci;
--#
-- source: t/ctype_uca.test:77
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_lithuanian_ci;
--#
-- source: t/ctype_uca.test:78
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_slovak_ci;
--#
-- source: t/ctype_uca.test:79
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_spanish2_ci;
--#
-- source: t/ctype_uca.test:80
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_roman_ci;
--#
-- source: t/ctype_uca.test:81
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_esperanto_ci;
--#
-- source: t/ctype_uca.test:82
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_hungarian_ci;
--#
-- source: t/ctype_uca.test:83
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_croatian_ci;
--#
-- source: t/ctype_uca.test:84
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_german2_ci;
--#
-- source: t/ctype_uca.test:85
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_unicode_520_ci;
--#
-- source: t/ctype_uca.test:86
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_vietnamese_ci;
--#
-- source: t/ctype_uca.test:95
CREATE TABLE t1 (c varchar(255) NOT NULL COLLATE utf8mb3_general_ci, INDEX (c));
--#
-- source: t/ctype_uca.test:106
CREATE TABLE t1 (c varchar(255) NOT NULL COLLATE ucs2_unicode_ci, INDEX (c));
--#
-- source: t/ctype_uca.test:116
CREATE TABLE t1 (c varchar(255) NOT NULL COLLATE utf8mb3_unicode_ci, INDEX (c));
--#
-- source: t/ctype_uca.test:126
CREATE TABLE t1 (
  col1 CHAR(32) CHARACTER SET utf8mb3 NOT NULL
);
--#
-- source: t/ctype_uca.test:320
CREATE TABLE t1 (
  a VARCHAR(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_persian_ci,
  offs INT NOT NULL
);
--#
-- source: t/ctype_uca.test:373
create table t1 (a varchar(1)) character set utf8mb3 COLLATE utf8mb3_estonian_ci;
--#
-- source: t/ctype_uca.test:374
insert into t1 values ('A'),('B'),('C'),('a'),('b'),('c');
--#
-- source: t/ctype_uca.test:389
CREATE TABLE t1 (id int, a varchar(30) character set utf8mb3);
--#
-- source: t/ctype_uca.test:393
SELECT a, length(a) la, @l:=lower(a) l, length(@l) ll, @u:=upper(a) u, length(@u) lu
FROM t1 ORDER BY id;
--#
-- source: t/ctype_uca.test:404
create table t1 (
  a varchar(255),
  key a(a)
) character set utf8mb3 COLLATE utf8mb3_danish_ci;
--#
-- source: t/ctype_uca.test:409
select a as like_a from t1 where a like 'a%';
--#
-- source: t/ctype_uca.test:410
select a as like_aa from t1 where a like 'aa%';
--#
-- source: t/ctype_uca.test:411
select a as like_aaa from t1 where a like 'aaa%';
--#
-- source: t/ctype_uca.test:412
select a as like_aaaa from t1 where a like 'aaaa%';
--#
-- source: t/ctype_uca.test:413
select a as like_aaaaa from t1 where a like 'aaaaa%';
--#
-- source: t/ctype_uca.test:422
create table t1 (
  a varchar(255),
  key(a)
) character set utf8mb3 COLLATE utf8mb3_spanish2_ci;
--#
-- source: t/ctype_uca.test:426
insert into t1 values ('aaaaa'),('lllll'),('zzzzz');
--#
-- source: t/ctype_uca.test:427
select a as like_l from t1 where a like 'l%';
--#
-- source: t/ctype_uca.test:428
select a as like_ll from t1 where a like 'll%';
--#
-- source: t/ctype_uca.test:429
select a as like_lll from t1 where a like 'lll%';
--#
-- source: t/ctype_uca.test:430
select a as like_llll from t1 where a like 'llll%';
--#
-- source: t/ctype_uca.test:431
select a as like_lllll from t1 where a like 'lllll%';
--#
-- source: t/ctype_uca.test:440
create table t1 (
  a varchar(255),
  key a(a)
) character set utf8mb3 COLLATE utf8mb3_czech_ci;
--#
-- source: t/ctype_uca.test:445
insert into t1 values
('b'),('c'),('d'),('e'),('f'),('g'),('h'),('ch'),('i'),('j');
--#
-- source: t/ctype_uca.test:447
select * from t1 where a like 'c%';
--#
-- source: t/ctype_uca.test:507
CREATE TABLE t1 (s1 VARCHAR(10) COLLATE utf8mb3_german2_ci);
--#
-- source: t/ctype_uca.test:508
INSERT INTO t1 VALUES ('a'),('ae'),('af');
--#
-- source: t/ctype_uca.test:509
SELECT s1,hex(s1),hex(weight_string(s1)) FROM t1 ORDER BY s1;
--#
-- source: t/ctype_uca.test:540
CREATE TABLE t1(id INT PRIMARY KEY, c CHAR(1) COLLATE utf8mb3_test);
--#
-- source: t/ctype_uca.test:567
CREATE TABLE t1 (
        f1 CHAR(4) NOT NULL
);
--#
-- source: t/ctype_uca.test:574
SELECT DISTINCT f1 FROM t1;
--#
-- source: t/ctype_uca.test:575
SELECT SQL_BIG_RESULT DISTINCT f1 FROM t1;
--#
-- source: t/ctype_uca.test:584
CREATE TABLE t1 (
    f1 CHAR(20) COLLATE utf8mb4_0900_ai_ci  
);
--#
-- source: t/ctype_uca.test:587
INSERT INTO t1 VALUES ('ABC  ');
--#
-- source: t/ctype_uca.test:588
INSERT INTO t1 VALUES ('XYZ');
--#
-- source: t/ctype_uca.test:589
INSERT INTO t1 VALUES ('XYZ ');
--#
-- source: t/ctype_uca.test:597
SELECT CONCAT(f1, '|') FROM t1 WHERE f1 = 'XYZ';
--#
-- source: t/ctype_uca.test:598
SELECT CONCAT(f1, '|') FROM t1 WHERE f1 = 'XYZ ';
--#
-- source: t/ctype_uca.test:599
CREATE INDEX f1_index ON t1 ( f1 );
--#
-- source: t/ctype_uca.test:609
CREATE TABLE t1(c1 float);
--#
-- source: t/ctype_uca.test:610
INSERT INTO t1 VALUES
(-9999999999999),
(-99999999999999),
(-999999999999999),
(-9999999999999999);
--#
-- source: t/ctype_uca.test:615
SELECT GROUP_CONCAT(c1) FROM t1 GROUP BY c1 COLLATE utf8mb3_icelandic_ci;
--#
-- source: t/ctype_uca.test:619
CREATE TABLE t1double(c1 double);
--#
-- source: t/ctype_uca.test:620
INSERT INTO t1double values(0.00000000000002123456789123456789);
--#
-- source: t/ctype_uca.test:622
SELECT c1 FROM t1double;
--#
-- source: t/ctype_uca.test:623
SELECT CONCAT(c1) FROM t1double;
--#
-- source: t/ctype_uca.test:624
SELECT CAST(CONCAT(c1) AS DOUBLE) FROM t1double;
--#
-- source: t/ctype_uca.test:625
SELECT GROUP_CONCAT(c1) FROM t1double GROUP BY c1 COLLATE utf8mb3_icelandic_ci;
--#
-- source: t/ctype_uca.test:627
DROP TABLE t1double;
--#
-- source: t/ctype_uca.test:634
CREATE TABLE t1 (
  col_real_key double DEFAULT NULL,
  col_bigint_key bigint DEFAULT NULL
);
--#
-- source: t/ctype_uca.test:638
INSERT INTO t1 VALUES (-20162.341,8262411111801246601);
--#
-- source: t/ctype_uca.test:640
SELECT alias1.col_real_key / alias1.col_bigint_key AS field1,
       alias1.col_bigint_key AS field2
       FROM t1 AS alias1
       ORDER BY LEAST(field2, field1 COLLATE utf8mb4_croatian_ci);
--#
-- source: t/ctype_uca_myisam.test:8
CREATE TABLE t (
  c char(20) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
--#
-- source: t/ctype_uca_myisam.test:11
INSERT INTO t VALUES ('a'),('ab'),('aba');
--#
-- source: t/ctype_uca_myisam.test:13
SELECT c FROM t WHERE c LIKE 'a%';
--#
-- source: t/ctype_uca_myisam.test:20
CREATE TABLE t1 (
 c1 text character set ucs2 collate ucs2_polish_ci NOT NULL
) ENGINE=MyISAM;
--#
-- source: t/ctype_uca_myisam.test:23
insert into t1 values (''),('a');
--#
-- source: t/ctype_uca_myisam.test:24
SELECT COUNT(*), c1 FROM t1 GROUP BY c1;
--#
-- source: t/ctype_ucs.test:25
create table t1 (a varchar(2) character set ucs2 collate ucs2_bin, key(a));
--#
-- source: t/ctype_ucs.test:26
insert into t1 values ('A'),('A'),('B'),('C'),('D'),('A\t');
--#
-- source: t/ctype_ucs.test:27
insert into t1 values ('A\0'),('A\0'),('A\0'),('A\0'),('AZ');
--#
-- source: t/ctype_ucs.test:28
select hex(a) from t1 where a like 'A_' order by a;
--#
-- source: t/ctype_ucs.test:29
select hex(a) from t1 ignore key(a) where a like 'A_' order by a;
--#
-- source: t/ctype_ucs.test:42
CREATE TABLE t1 (word VARCHAR(64) CHARACTER SET ucs2, word2 CHAR(64) CHARACTER SET ucs2);
--#
-- source: t/ctype_ucs.test:44
SELECT hex(word) FROM t1 ORDER BY word;
--#
-- source: t/ctype_ucs.test:45
SELECT hex(word2) FROM t1 ORDER BY word2;
--#
-- source: t/ctype_ucs.test:52
INSERT INTO t1 VALUES (X'042000200020',X'042000200020'), (X'200400200020', X'200400200020');
--#
-- source: t/ctype_ucs.test:112
create table t2(f1 Char(30));
--#
-- source: t/ctype_ucs.test:113
insert into t2 values ("103000"), ("22720000"), ("3401200"), ("78000");
--#
-- source: t/ctype_ucs.test:114
select lpad(f1, 12, "-o-/") from t2;
--#
-- source: t/ctype_ucs.test:126
CREATE TABLE t1 (a VARCHAR(10) CHARACTER SET ucs2);
--#
-- source: t/ctype_ucs.test:169
SELECT hex(cast(0xAA as char character set ucs2));
--#
-- source: t/ctype_ucs.test:175
CREATE TABLE t1 (a char(10) character set ucs2);
--#
-- source: t/ctype_ucs.test:176
INSERT INTO t1 VALUES (0xA),(0xAA),(0xAAA),(0xAAAA),(0xAAAAA);
--#
-- source: t/ctype_ucs.test:180
CREATE TABLE t1 (a varchar(10) character set ucs2);
--#
-- source: t/ctype_ucs.test:185
CREATE TABLE t1 (a text character set ucs2);
--#
-- source: t/ctype_ucs.test:190
CREATE TABLE t1 (a mediumtext character set ucs2);
--#
-- source: t/ctype_ucs.test:195
CREATE TABLE t1 (a longtext character set ucs2);
--#
-- source: t/ctype_ucs.test:208
create table t1 (s1 char character set `ucs2` collate `ucs2_czech_ci`);
--#
-- source: t/ctype_ucs.test:209
insert into t1 values ('0'),('1'),('2'),('a'),('b'),('c');
--#
-- source: t/ctype_ucs.test:210
select s1 from t1 where s1 > 'a' order by s1;
--#
-- source: t/ctype_ucs.test:217
create table t1(a char(1)) default charset = ucs2;
--#
-- source: t/ctype_ucs.test:218
insert into t1 values ('a'),('b'),('c');
--#
-- source: t/ctype_ucs.test:220
select a, hex(a) from t1;
--#
-- source: t/ctype_ucs.test:238
create table t1 (a enum('x','y','z') character set ucs2);
--#
-- source: t/ctype_ucs.test:240
insert into t1 values ('x');
--#
-- source: t/ctype_ucs.test:241
insert into t1 values ('y');
--#
-- source: t/ctype_ucs.test:242
insert into t1 values ('z');
--#
-- source: t/ctype_ucs.test:243
select a, hex(a) from t1 order by a;
--#
-- source: t/ctype_ucs.test:246
insert into t1 values ('D');
--#
-- source: t/ctype_ucs.test:247
insert into t1 values ('E ');
--#
-- source: t/ctype_ucs.test:259
insert into t1 values ('x,y');
--#
-- source: t/ctype_ucs.test:268
create table t1(a enum('a','b','c')) default character set ucs2;
--#
-- source: t/ctype_ucs.test:269
insert into t1 values('a'),('b'),('c');
--#
-- source: t/ctype_ucs.test:270
alter table t1 add b char(1);
--#
-- source: t/ctype_ucs.test:272
select * from t1 order by a;
--#
-- source: t/ctype_ucs.test:306
CREATE TABLE t1 (Field1 int(10) default '0');
--#
-- source: t/ctype_ucs.test:308
INSERT INTO t1 VALUES ('-1');
--#
-- source: t/ctype_ucs.test:311
CREATE TABLE t1 (Field1 int(10) unsigned default '0');
--#
-- source: t/ctype_ucs.test:313
INSERT IGNORE INTO t1 VALUES ('-1');
--#
-- source: t/ctype_ucs.test:329
create table t1(f1 varchar(5) CHARACTER SET ucs2 COLLATE ucs2_bin NOT NULL) engine=InnoDB;
--#
-- source: t/ctype_ucs.test:331
insert into t1 values('a');
--#
-- source: t/ctype_ucs.test:332
create index t1f1 on t1(f1);
--#
-- source: t/ctype_ucs.test:333
select f1 from t1 where f1 like 'a%';
--#
-- source: t/ctype_ucs.test:339
create table t1 (utext varchar(20) character set ucs2);
--#
-- source: t/ctype_ucs.test:340
insert into t1 values ("lily");
--#
-- source: t/ctype_ucs.test:341
insert into t1 values ("river");
--#
-- source: t/ctype_ucs.test:346
select utext from t1 where utext like '%%';
--#
-- source: t/ctype_ucs.test:355
CREATE TABLE t1 (id int, s char(5) CHARACTER SET ucs2 COLLATE ucs2_unicode_ci);
--#
-- source: t/ctype_ucs.test:356
INSERT INTO t1 VALUES (1, 'ZZZZZ'), (1, 'ZZZ'), (2, 'ZZZ'), (2, 'ZZZZZ');
--#
-- source: t/ctype_ucs.test:358
SELECT id, MIN(s) FROM t1 GROUP BY id;
--#
-- source: t/ctype_ucs.test:367
drop table if exists bug20536;
--#
-- source: t/ctype_ucs.test:371
create table bug20536 (id bigint not null auto_increment primary key, name
varchar(255) character set ucs2 not null);
--#
-- source: t/ctype_ucs.test:374
select sha2(name,256) from bug20536;
--#
-- source: t/ctype_ucs.test:375
select make_set(3, name, upper(name)) from bug20536;
--#
-- source: t/ctype_ucs.test:376
select export_set(5, name, upper(name)) from bug20536;
--#
-- source: t/ctype_ucs.test:377
select export_set(5, name, upper(name), ",", 5) from bug20536;
--#
-- source: t/ctype_ucs.test:383
CREATE TABLE t1 (
  status enum('active','passive') collate latin1_general_ci 
    NOT NULL default 'passive'
);
--#
-- source: t/ctype_ucs.test:390
CREATE TABLE t2 (
  status enum('active','passive') collate ucs2_turkish_ci 
    NOT NULL default 'passive'
);
--#
-- source: t/ctype_ucs.test:413
select quote(name) from bug20536;
--#
-- source: t/ctype_ucs.test:415
drop table bug20536;
--#
-- source: t/ctype_ucs.test:434
CREATE TABLE t1 (a varchar(64) character set ucs2, b decimal(10,3));
--#
-- source: t/ctype_ucs.test:435
INSERT INTO t1 VALUES ("1.1", 0), ("2.1", 0);
--#
-- source: t/ctype_ucs.test:436
update t1 set b=a;
--#
-- source: t/ctype_ucs.test:459
select soundex(''),soundex('he'),soundex('hello all folks'),soundex('#3556 in bugdb');
--#
-- source: t/ctype_ucs.test:460
select hex(soundex('')),hex(soundex('he')),hex(soundex('hello all folks')),hex(soundex('#3556 in bugdb'));
--#
-- source: t/ctype_ucs.test:461
select 'mood' sounds like 'mud';
--#
-- source: t/ctype_ucs.test:473
select data_type, character_octet_length, character_maximum_length
  from information_schema.columns where table_name='t1';
--#
-- source: t/ctype_ucs.test:480
create table t1 (a char(1) character set ucs2);
--#
-- source: t/ctype_ucs.test:482
select hex(group_concat(a)) from t1;
--#
-- source: t/ctype_ucs.test:483
select collation(group_concat(a)) from t1;
--#
-- source: t/ctype_ucs.test:490
select hex(group_concat(a separator ',')) from t1;
--#
-- source: t/ctype_ucs.test:491
select collation(group_concat(a separator ',')) from t1;
--#
-- source: t/ctype_ucs.test:498
create table t1 (s1 char(1) character set ascii, s2 char(1) character set ucs2);
--#
-- source: t/ctype_ucs.test:499
insert into t1 (s1) values (0x7f);
--#
-- source: t/ctype_ucs.test:500
update t1 set s2 = s1;
--#
-- source: t/ctype_ucs.test:501
select hex(s2) from t1;
--#
-- source: t/ctype_ucs.test:509
create table t1 (a varchar(15) character set ascii not null, b int);
--#
-- source: t/ctype_ucs.test:510
insert into t1 values ('a',1);
--#
-- source: t/ctype_ucs.test:534
CREATE TABLE t1 (s1 CHAR(5) CHARACTER SET UCS2);
--#
-- source: t/ctype_ucs.test:537
SELECT HEX(s1) FROM t1;
--#
-- source: t/ctype_ucs.test:554
SELECT CHARSET(DAYNAME(19700101));
--#
-- source: t/ctype_ucs.test:555
SELECT CHARSET(MONTHNAME(19700101));
--#
-- source: t/ctype_ucs.test:556
SELECT LOWER(DAYNAME(19700101));
--#
-- source: t/ctype_ucs.test:557
SELECT LOWER(MONTHNAME(19700101));
--#
-- source: t/ctype_ucs.test:558
SELECT UPPER(DAYNAME(19700101));
--#
-- source: t/ctype_ucs.test:559
SELECT UPPER(MONTHNAME(19700101));
--#
-- source: t/ctype_ucs.test:560
SELECT HEX(MONTHNAME(19700101));
--#
-- source: t/ctype_ucs.test:561
SELECT HEX(DAYNAME(19700101));
--#
-- source: t/ctype_ucs.test:606
CREATE TABLE t1 (c1 SET('','') CHARACTER SET ucs2);
--#
-- source: t/ctype_ucs.test:608
SELECT COALESCE(c1) FROM t1 ORDER BY 1;
--#
-- source: t/ctype_ucs.test:645
INSERT INTO t1 values ('abc'),('bcd'),('abc');
--#
-- source: t/ctype_ucs.test:675
CREATE TABLE t1 (a DECIMAL(2,0));
--#
-- source: t/ctype_ucs2_def.test:32
CREATE TABLE t1(col1 VARCHAR(32) CHARACTER SET ucs2 COLLATE ucs2_bin NOT NULL, 
                col2 VARCHAR(32) CHARACTER SET ucs2 COLLATE ucs2_bin NOT NULL, 
                UNIQUE KEY key1 USING HASH (col1, col2)) ENGINE=MEMORY;
--#
-- source: t/ctype_ucs2_def.test:35
INSERT INTO t1 VALUES('A', 'A'), ('B', 'B'), ('C', 'C');
--#
-- source: t/ctype_ucs2_def.test:37
INSERT INTO t1 VALUES('A ', 'A ');
--#
-- source: t/ctype_ucs2_def_myisam.test:8
CREATE TABLE t1 (
  c1 CHAR(255) CHARACTER SET UCS2 COLLATE UCS2_BIN NOT NULL,
  KEY(c1)
  ) ENGINE=MyISAM;
--#
-- source: t/ctype_ucs2_def_myisam.test:12
INSERT INTO t1 VALUES ('marshall\'s');
--#
-- source: t/ctype_ucs2_def_myisam.test:13
INSERT INTO t1 VALUES ('marsh');
--#
-- source: t/ctype_ucs_myisam.test:10
CREATE TABLE t1 (word varchar(64) NOT NULL, PRIMARY KEY (word))
ENGINE=MyISAM CHARACTER SET ucs2 COLLATE ucs2_general_ci;
--#
-- source: t/ctype_ucs_myisam.test:12
INSERT INTO t1 (word) VALUES ("cat");
--#
-- source: t/ctype_ucs_myisam.test:13
SELECT * FROM t1 WHERE word LIKE "c%";
--#
-- source: t/ctype_ucs_myisam.test:14
SELECT * FROM t1 WHERE word LIKE "ca_";
--#
-- source: t/ctype_ucs_myisam.test:15
SELECT * FROM t1 WHERE word LIKE "cat";
--#
-- source: t/ctype_ucs_myisam.test:49
CREATE TABLE t1 (
   word VARCHAR(64),
   bar INT(11) default 0,
   PRIMARY KEY (word))
   ENGINE=MyISAM
   CHARSET ucs2
   COLLATE ucs2_general_ci ;
--#
-- source: t/ctype_ucs_myisam.test:57
INSERT INTO t1 (word) VALUES ("aar");
--#
-- source: t/ctype_ucs_myisam.test:58
INSERT INTO t1 (word) VALUES ("a");
--#
-- source: t/ctype_ucs_myisam.test:59
INSERT INTO t1 (word) VALUES ("aardvar");
--#
-- source: t/ctype_ucs_myisam.test:60
INSERT INTO t1 (word) VALUES ("aardvark");
--#
-- source: t/ctype_ucs_myisam.test:61
INSERT INTO t1 (word) VALUES ("aardvara");
--#
-- source: t/ctype_ucs_myisam.test:62
INSERT INTO t1 (word) VALUES ("aardvarz");
--#
-- source: t/ctype_ucs_myisam.test:63
EXPLAIN SELECT * FROM t1 ORDER BY word;
--#
-- source: t/ctype_ucs_myisam.test:64
SELECT * FROM t1 ORDER BY word;
--#
-- source: t/ctype_ucs_myisam.test:65
EXPLAIN SELECT word FROM t1 ORDER BY word;
--#
-- source: t/ctype_ucs_myisam.test:66
SELECT word FROM t1 ORDER by word;
--#
-- source: t/ctype_ucs_myisam.test:73
CREATE TABLE t1 (
   word VARCHAR(64) ,
   PRIMARY KEY (word))
   ENGINE=MyISAM
   CHARSET ucs2
   COLLATE ucs2_general_ci;
--#
-- source: t/ctype_ucs_myisam.test:86
EXPLAIN SELECT * FROM t1 ORDER BY WORD;
--#
-- source: t/ctype_ucs_myisam.test:94
CREATE TABLE t1 (
   word TEXT,
   bar INT(11) AUTO_INCREMENT,
   PRIMARY KEY (bar))
   ENGINE=MyISAM
   CHARSET ucs2
   COLLATE ucs2_general_ci ;
--#
-- source: t/ctype_ucs_myisam.test:102
INSERT INTO t1 (word) VALUES ("a" );
--#
-- source: t/ctype_ucs_myisam.test:110
SELECT word FROM t1 ORDER BY word;
--#
-- source: t/ctype_ucs_myisam.test:121
CREATE TABLE t1 (
  a varchar(255) NOT NULL default '',
  KEY a (a)
) ENGINE=MyISAM DEFAULT CHARSET=ucs2 COLLATE ucs2_general_ci;
--#
-- source: t/ctype_ucs_myisam.test:125
insert into t1 values (0x803d);
--#
-- source: t/ctype_ucs_myisam.test:126
insert into t1 values (0x005b);
--#
-- source: t/ctype_ucs_myisam.test:235
insert into t1 values (repeat(0x201f, 10));
--#
-- source: t/ctype_ucs_myisam.test:236
insert into t1 values (repeat(0x2020, 10));
--#
-- source: t/ctype_ucs_myisam.test:237
insert into t1 values (repeat(0x2021, 10));
--#
-- source: t/ctype_ucs_myisam.test:239
explain select hex(a) from t1 order by a;
--#
-- source: t/ctype_ucs_myisam.test:240
select hex(a) from t1 order by a;
--#
-- source: t/ctype_ucs_myisam.test:250
INSERT INTO t1 VALUES('abcd');
--#
-- source: t/ctype_ujis.test:17
create table t1 (c text character set ujis);
--#
-- source: t/ctype_ujis.test:18
insert into t1 values (0xa4a2),(0xa4a3);
--#
-- source: t/ctype_ujis.test:19
select hex(left(c,1)) from t1 group by c;
--#
-- source: t/ctype_ujis.test:25
select locate(0xa2a1,0xa1a2a1a3);
--#
-- source: t/ctype_ujis.test:28
select locate('he','hello');
--#
-- source: t/ctype_ujis.test:29
select locate('he','hello',2);
--#
-- source: t/ctype_ujis.test:30
select locate('lo','hello',2);
--#
-- source: t/ctype_ujis.test:31
select locate('HE','hello');
--#
-- source: t/ctype_ujis.test:32
select locate('HE','hello',2);
--#
-- source: t/ctype_ujis.test:33
select locate('LO','hello',2);
--#
-- source: t/ctype_ujis.test:34
select locate('HE','hello' collate ujis_bin);
--#
-- source: t/ctype_ujis.test:35
select locate('HE','hello' collate ujis_bin,2);
--#
-- source: t/ctype_ujis.test:36
select locate('LO','hello' collate ujis_bin,2);
--#
-- source: t/ctype_ujis.test:39
select 0xa1a2a1a3 like concat(_binary'%',0xa2a1,_binary'%');
--#
-- source: t/ctype_ujis.test:44
select 'A' like 'a' collate ujis_bin;
--#
-- source: t/ctype_ujis.test:71
insert into t1 values (0xA4A2),(0xA2A2),(0xA4A2);
--#
-- source: t/ctype_ujis.test:72
select c1 as 'no index' from t1 where c1 like cast(concat(0xA4A2, '%') as char character set ujis);
--#
-- source: t/ctype_ujis.test:73
create index idx_c1 on t1(c1);
--#
-- source: t/ctype_ujis.test:74
select c1 as 'using index' from t1 where c1 like cast(concat(0xA4A2, '%') as char character set ujis);
--#
-- source: t/ctype_ujis.test:75
select c1 as 'no index' from t1 where c1 like cast(concat('%',0xA4A2, '%') as char character set ujis);
--#
-- source: t/ctype_ujis.test:104
INSERT INTO t1 (a, b) VALUES (0, 'aaabbbcccddd');
--#
-- source: t/ctype_ujis.test:105
INSERT INTO t1 (a, b) VALUES (1, 'eeefffggghhh');
--#
-- source: t/ctype_ujis.test:106
INSERT INTO t1 (a, b) VALUES (2, 'iiijjjkkkl');
--#
-- source: t/ctype_ujis.test:107
SELECT t1.* FROM t1 WHERE b='aaabbbcccddd' ORDER BY a;
--#
-- source: t/ctype_ujis.test:108
SELECT t1.* FROM t1 WHERE b='eeefffggghhh' ORDER BY a;
--#
-- source: t/ctype_ujis.test:109
SELECT t1.* FROM t1 WHERE b='iiijjjkkkl'   ORDER BY a;
--#
-- source: t/ctype_ujis.test:112
CREATE TABLE t1(c char(1)) character set ujis;
--#
-- source: t/ctype_ujis.test:113
INSERT INTO t1 VALUES(0xA2AF);
--#
-- source: t/ctype_ujis.test:114
INSERT INTO t1 VALUES(0xA2B0);
--#
-- source: t/ctype_ujis.test:115
INSERT INTO t1 VALUES(0xA2B1);
--#
-- source: t/ctype_ujis.test:116
INSERT INTO t1 VALUES(0xA2B2);
--#
-- source: t/ctype_ujis.test:117
INSERT INTO t1 VALUES(0xA2B3);
--#
-- source: t/ctype_ujis.test:118
INSERT INTO t1 VALUES(0xA2B4);
--#
-- source: t/ctype_ujis.test:119
INSERT INTO t1 VALUES(0xA2B5);
--#
-- source: t/ctype_ujis.test:120
INSERT INTO t1 VALUES(0xA2B6);
--#
-- source: t/ctype_ujis.test:121
INSERT INTO t1 VALUES(0xA2B7);
--#
-- source: t/ctype_ujis.test:122
INSERT INTO t1 VALUES(0xA2B8);
--#
-- source: t/ctype_ujis.test:123
INSERT INTO t1 VALUES(0xA2B9);
--#
-- source: t/ctype_ujis.test:124
INSERT INTO t1 VALUES(0xA2C2);
--#
-- source: t/ctype_ujis.test:125
INSERT INTO t1 VALUES(0xA2C3);
--#
-- source: t/ctype_ujis.test:126
INSERT INTO t1 VALUES(0xA2C4);
--#
-- source: t/ctype_ujis.test:127
INSERT INTO t1 VALUES(0xA2C5);
--#
-- source: t/ctype_ujis.test:128
INSERT INTO t1 VALUES(0xA2C6);
--#
-- source: t/ctype_ujis.test:129
INSERT INTO t1 VALUES(0xA2C7);
--#
-- source: t/ctype_ujis.test:130
INSERT INTO t1 VALUES(0xA2C8);
--#
-- source: t/ctype_ujis.test:131
INSERT INTO t1 VALUES(0xA2C9);
--#
-- source: t/ctype_ujis.test:132
INSERT INTO t1 VALUES(0xA2D1);
--#
-- source: t/ctype_ujis.test:133
INSERT INTO t1 VALUES(0xA2D2);
--#
-- source: t/ctype_ujis.test:134
INSERT INTO t1 VALUES(0xA2D3);
--#
-- source: t/ctype_ujis.test:135
INSERT INTO t1 VALUES(0xA2D4);
--#
-- source: t/ctype_ujis.test:136
INSERT INTO t1 VALUES(0xA2D5);
--#
-- source: t/ctype_ujis.test:137
INSERT INTO t1 VALUES(0xA2D6);
--#
-- source: t/ctype_ujis.test:138
INSERT INTO t1 VALUES(0xA2D7);
--#
-- source: t/ctype_ujis.test:139
INSERT INTO t1 VALUES(0xA2D8);
--#
-- source: t/ctype_ujis.test:140
INSERT INTO t1 VALUES(0xA2D9);
--#
-- source: t/ctype_ujis.test:141
INSERT INTO t1 VALUES(0xA2DA);
--#
-- source: t/ctype_ujis.test:142
INSERT INTO t1 VALUES(0xA2DB);
--#
-- source: t/ctype_ujis.test:143
INSERT INTO t1 VALUES(0xA2EB);
--#
-- source: t/ctype_ujis.test:144
INSERT INTO t1 VALUES(0xA2EC);
--#
-- source: t/ctype_ujis.test:145
INSERT INTO t1 VALUES(0xA2ED);
--#
-- source: t/ctype_ujis.test:146
INSERT INTO t1 VALUES(0xA2EE);
--#
-- source: t/ctype_ujis.test:147
INSERT INTO t1 VALUES(0xA2EF);
--#
-- source: t/ctype_ujis.test:148
INSERT INTO t1 VALUES(0xA2F0);
--#
-- source: t/ctype_ujis.test:149
INSERT INTO t1 VALUES(0xA2F1);
--#
-- source: t/ctype_ujis.test:150
INSERT INTO t1 VALUES(0xA2FA);
--#
-- source: t/ctype_ujis.test:151
INSERT INTO t1 VALUES(0xA2FB);
--#
-- source: t/ctype_ujis.test:152
INSERT INTO t1 VALUES(0xA2FC);
--#
-- source: t/ctype_ujis.test:153
INSERT INTO t1 VALUES(0xA2FD);
--#
-- source: t/ctype_ujis.test:154
INSERT INTO t1 VALUES(0xA3A1);
--#
-- source: t/ctype_ujis.test:155
INSERT INTO t1 VALUES(0xA3A2);
--#
-- source: t/ctype_ujis.test:156
INSERT INTO t1 VALUES(0xA3A3);
--#
-- source: t/ctype_ujis.test:157
INSERT INTO t1 VALUES(0xA3A4);
--#
-- source: t/ctype_ujis.test:158
INSERT INTO t1 VALUES(0xA3A5);
--#
-- source: t/ctype_ujis.test:159
INSERT INTO t1 VALUES(0xA3A6);
--#
-- source: t/ctype_ujis.test:160
INSERT INTO t1 VALUES(0xA3A7);
--#
-- source: t/ctype_ujis.test:161
INSERT INTO t1 VALUES(0xA3A8);
--#
-- source: t/ctype_ujis.test:162
INSERT INTO t1 VALUES(0xA3A9);
--#
-- source: t/ctype_ujis.test:163
INSERT INTO t1 VALUES(0xA3AA);
--#
-- source: t/ctype_ujis.test:164
INSERT INTO t1 VALUES(0xA3AB);
--#
-- source: t/ctype_ujis.test:165
INSERT INTO t1 VALUES(0xA3AC);
--#
-- source: t/ctype_ujis.test:166
INSERT INTO t1 VALUES(0xA3AD);
--#
-- source: t/ctype_ujis.test:167
INSERT INTO t1 VALUES(0xA3AE);
--#
-- source: t/ctype_ujis.test:168
INSERT INTO t1 VALUES(0xA3AF);
--#
-- source: t/ctype_ujis.test:169
INSERT INTO t1 VALUES(0xA3BA);
--#
-- source: t/ctype_ujis.test:170
INSERT INTO t1 VALUES(0xA3BB);
--#
-- source: t/ctype_ujis.test:171
INSERT INTO t1 VALUES(0xA3BC);
--#
-- source: t/ctype_ujis.test:172
INSERT INTO t1 VALUES(0xA3BD);
--#
-- source: t/ctype_ujis.test:173
INSERT INTO t1 VALUES(0xA3BE);
--#
-- source: t/ctype_ujis.test:174
INSERT INTO t1 VALUES(0xA3BF);
--#
-- source: t/ctype_ujis.test:175
INSERT INTO t1 VALUES(0xA3C0);
--#
-- source: t/ctype_ujis.test:176
INSERT INTO t1 VALUES(0xA3DB);
--#
-- source: t/ctype_ujis.test:177
INSERT INTO t1 VALUES(0xA3DC);
--#
-- source: t/ctype_ujis.test:178
INSERT INTO t1 VALUES(0xA3DD);
--#
-- source: t/ctype_ujis.test:179
INSERT INTO t1 VALUES(0xA3DE);
--#
-- source: t/ctype_ujis.test:180
INSERT INTO t1 VALUES(0xA3DF);
--#
-- source: t/ctype_ujis.test:181
INSERT INTO t1 VALUES(0xA3E0);
--#
-- source: t/ctype_ujis.test:182
INSERT INTO t1 VALUES(0xA3FB);
--#
-- source: t/ctype_ujis.test:183
INSERT INTO t1 VALUES(0xA3FC);
--#
-- source: t/ctype_ujis.test:184
INSERT INTO t1 VALUES(0xA3FD);
--#
-- source: t/ctype_ujis.test:185
INSERT INTO t1 VALUES(0xA3FE);
--#
-- source: t/ctype_ujis.test:186
INSERT INTO t1 VALUES(0xA4F4);
--#
-- source: t/ctype_ujis.test:187
INSERT INTO t1 VALUES(0xA4F5);
--#
-- source: t/ctype_ujis.test:188
INSERT INTO t1 VALUES(0xA4F6);
--#
-- source: t/ctype_ujis.test:189
INSERT INTO t1 VALUES(0xA4F7);
--#
-- source: t/ctype_ujis.test:190
INSERT INTO t1 VALUES(0xA4F8);
--#
-- source: t/ctype_ujis.test:191
INSERT INTO t1 VALUES(0xA4F9);
--#
-- source: t/ctype_ujis.test:192
INSERT INTO t1 VALUES(0xA4FA);
--#
-- source: t/ctype_ujis.test:193
INSERT INTO t1 VALUES(0xA4FB);
--#
-- source: t/ctype_ujis.test:194
INSERT INTO t1 VALUES(0xA4FC);
--#
-- source: t/ctype_ujis.test:195
INSERT INTO t1 VALUES(0xA4FD);
--#
-- source: t/ctype_ujis.test:196
INSERT INTO t1 VALUES(0xA4FE);
--#
-- source: t/ctype_ujis.test:197
INSERT INTO t1 VALUES(0xA5F7);
--#
-- source: t/ctype_ujis.test:198
INSERT INTO t1 VALUES(0xA5F8);
--#
-- source: t/ctype_ujis.test:199
INSERT INTO t1 VALUES(0xA5F9);
--#
-- source: t/ctype_ujis.test:200
INSERT INTO t1 VALUES(0xA5FA);
--#
-- source: t/ctype_ujis.test:201
INSERT INTO t1 VALUES(0xA5FB);
--#
-- source: t/ctype_ujis.test:202
INSERT INTO t1 VALUES(0xA5FC);
--#
-- source: t/ctype_ujis.test:203
INSERT INTO t1 VALUES(0xA5FD);
--#
-- source: t/ctype_ujis.test:204
INSERT INTO t1 VALUES(0xA5FE);
--#
-- source: t/ctype_ujis.test:205
INSERT INTO t1 VALUES(0xA6B9);
--#
-- source: t/ctype_ujis.test:206
INSERT INTO t1 VALUES(0xA6BA);
--#
-- source: t/ctype_ujis.test:207
INSERT INTO t1 VALUES(0xA6BB);
--#
-- source: t/ctype_ujis.test:208
INSERT INTO t1 VALUES(0xA6BC);
--#
-- source: t/ctype_ujis.test:209
INSERT INTO t1 VALUES(0xA6BD);
--#
-- source: t/ctype_ujis.test:210
INSERT INTO t1 VALUES(0xA6BE);
--#
-- source: t/ctype_ujis.test:211
INSERT INTO t1 VALUES(0xA6BF);
--#
-- source: t/ctype_ujis.test:212
INSERT INTO t1 VALUES(0xA6C0);
--#
-- source: t/ctype_ujis.test:213
INSERT INTO t1 VALUES(0xA6D9);
--#
-- source: t/ctype_ujis.test:214
INSERT INTO t1 VALUES(0xA6DA);
--#
-- source: t/ctype_ujis.test:215
INSERT INTO t1 VALUES(0xA6DB);
--#
-- source: t/ctype_ujis.test:216
INSERT INTO t1 VALUES(0xA6DC);
--#
-- source: t/ctype_ujis.test:217
INSERT INTO t1 VALUES(0xA6DD);
--#
-- source: t/ctype_ujis.test:218
INSERT INTO t1 VALUES(0xA6DE);
--#
-- source: t/ctype_ujis.test:219
INSERT INTO t1 VALUES(0xA6DF);
--#
-- source: t/ctype_ujis.test:220
INSERT INTO t1 VALUES(0xA6E0);
--#
-- source: t/ctype_ujis.test:221
INSERT INTO t1 VALUES(0xA6E1);
--#
-- source: t/ctype_ujis.test:222
INSERT INTO t1 VALUES(0xA6E2);
--#
-- source: t/ctype_ujis.test:223
INSERT INTO t1 VALUES(0xA6E3);
--#
-- source: t/ctype_ujis.test:224
INSERT INTO t1 VALUES(0xA6E4);
--#
-- source: t/ctype_ujis.test:225
INSERT INTO t1 VALUES(0xA6E5);
--#
-- source: t/ctype_ujis.test:226
INSERT INTO t1 VALUES(0xA6E6);
--#
-- source: t/ctype_ujis.test:227
INSERT INTO t1 VALUES(0xA6E7);
--#
-- source: t/ctype_ujis.test:228
INSERT INTO t1 VALUES(0xA6E8);
--#
-- source: t/ctype_ujis.test:229
INSERT INTO t1 VALUES(0xA6E9);
--#
-- source: t/ctype_ujis.test:230
INSERT INTO t1 VALUES(0xA6EA);
--#
-- source: t/ctype_ujis.test:231
INSERT INTO t1 VALUES(0xA6EB);
--#
-- source: t/ctype_ujis.test:232
INSERT INTO t1 VALUES(0xA6EC);
--#
-- source: t/ctype_ujis.test:233
INSERT INTO t1 VALUES(0xA6ED);
--#
-- source: t/ctype_ujis.test:234
INSERT INTO t1 VALUES(0xA6EE);
--#
-- source: t/ctype_ujis.test:235
INSERT INTO t1 VALUES(0xA6EF);
--#
-- source: t/ctype_ujis.test:236
INSERT INTO t1 VALUES(0xA6F0);
--#
-- source: t/ctype_ujis.test:237
INSERT INTO t1 VALUES(0xA6F1);
--#
-- source: t/ctype_ujis.test:238
INSERT INTO t1 VALUES(0xA6F2);
--#
-- source: t/ctype_ujis.test:239
INSERT INTO t1 VALUES(0xA6F3);
--#
-- source: t/ctype_ujis.test:240
INSERT INTO t1 VALUES(0xA6F4);
--#
-- source: t/ctype_ujis.test:241
INSERT INTO t1 VALUES(0xA6F5);
--#
-- source: t/ctype_ujis.test:242
INSERT INTO t1 VALUES(0xA6F6);
--#
-- source: t/ctype_ujis.test:243
INSERT INTO t1 VALUES(0xA6F7);
--#
-- source: t/ctype_ujis.test:244
INSERT INTO t1 VALUES(0xA6F8);
--#
-- source: t/ctype_ujis.test:245
INSERT INTO t1 VALUES(0xA6F9);
--#
-- source: t/ctype_ujis.test:246
INSERT INTO t1 VALUES(0xA6FA);
--#
-- source: t/ctype_ujis.test:247
INSERT INTO t1 VALUES(0xA6FB);
--#
-- source: t/ctype_ujis.test:248
INSERT INTO t1 VALUES(0xA6FC);
--#
-- source: t/ctype_ujis.test:249
INSERT INTO t1 VALUES(0xA6FD);
--#
-- source: t/ctype_ujis.test:250
INSERT INTO t1 VALUES(0xA6FE);
--#
-- source: t/ctype_ujis.test:251
INSERT INTO t1 VALUES(0xA7C2);
--#
-- source: t/ctype_ujis.test:252
INSERT INTO t1 VALUES(0xA7C3);
--#
-- source: t/ctype_ujis.test:253
INSERT INTO t1 VALUES(0xA7C4);
--#
-- source: t/ctype_ujis.test:254
INSERT INTO t1 VALUES(0xA7C5);
--#
-- source: t/ctype_ujis.test:255
INSERT INTO t1 VALUES(0xA7C6);
--#
-- source: t/ctype_ujis.test:256
INSERT INTO t1 VALUES(0xA7C7);
--#
-- source: t/ctype_ujis.test:257
INSERT INTO t1 VALUES(0xA7C8);
--#
-- source: t/ctype_ujis.test:258
INSERT INTO t1 VALUES(0xA7C9);
--#
-- source: t/ctype_ujis.test:259
INSERT INTO t1 VALUES(0xA7CA);
--#
-- source: t/ctype_ujis.test:260
INSERT INTO t1 VALUES(0xA7CB);
--#
-- source: t/ctype_ujis.test:261
INSERT INTO t1 VALUES(0xA7CC);
--#
-- source: t/ctype_ujis.test:262
INSERT INTO t1 VALUES(0xA7CD);
--#
-- source: t/ctype_ujis.test:263
INSERT INTO t1 VALUES(0xA7CE);
--#
-- source: t/ctype_ujis.test:264
INSERT INTO t1 VALUES(0xA7CF);
--#
-- source: t/ctype_ujis.test:265
INSERT INTO t1 VALUES(0xA7D0);
--#
-- source: t/ctype_ujis.test:266
INSERT INTO t1 VALUES(0xA7F2);
--#
-- source: t/ctype_ujis.test:267
INSERT INTO t1 VALUES(0xA7F3);
--#
-- source: t/ctype_ujis.test:268
INSERT INTO t1 VALUES(0xA7F4);
--#
-- source: t/ctype_ujis.test:269
INSERT INTO t1 VALUES(0xA7F5);
--#
-- source: t/ctype_ujis.test:270
INSERT INTO t1 VALUES(0xA7F6);
--#
-- source: t/ctype_ujis.test:271
INSERT INTO t1 VALUES(0xA7F7);
--#
-- source: t/ctype_ujis.test:272
INSERT INTO t1 VALUES(0xA7F8);
--#
-- source: t/ctype_ujis.test:273
INSERT INTO t1 VALUES(0xA7F9);
--#
-- source: t/ctype_ujis.test:274
INSERT INTO t1 VALUES(0xA7FA);
--#
-- source: t/ctype_ujis.test:275
INSERT INTO t1 VALUES(0xA7FB);
--#
-- source: t/ctype_ujis.test:276
INSERT INTO t1 VALUES(0xA7FC);
--#
-- source: t/ctype_ujis.test:277
INSERT INTO t1 VALUES(0xA7FD);
--#
-- source: t/ctype_ujis.test:278
INSERT INTO t1 VALUES(0xA7FE);
--#
-- source: t/ctype_ujis.test:279
INSERT INTO t1 VALUES(0xA8C1);
--#
-- source: t/ctype_ujis.test:280
INSERT INTO t1 VALUES(0xA8C2);
--#
-- source: t/ctype_ujis.test:281
INSERT INTO t1 VALUES(0xA8C3);
--#
-- source: t/ctype_ujis.test:282
INSERT INTO t1 VALUES(0xA8C4);
--#
-- source: t/ctype_ujis.test:283
INSERT INTO t1 VALUES(0xA8C5);
--#
-- source: t/ctype_ujis.test:284
INSERT INTO t1 VALUES(0xA8C6);
--#
-- source: t/ctype_ujis.test:285
INSERT INTO t1 VALUES(0xA8C7);
--#
-- source: t/ctype_ujis.test:286
INSERT INTO t1 VALUES(0xA8C8);
--#
-- source: t/ctype_ujis.test:287
INSERT INTO t1 VALUES(0xA8C9);
--#
-- source: t/ctype_ujis.test:288
INSERT INTO t1 VALUES(0xA8CA);
--#
-- source: t/ctype_ujis.test:289
INSERT INTO t1 VALUES(0xA8CB);
--#
-- source: t/ctype_ujis.test:290
INSERT INTO t1 VALUES(0xA8CC);
--#
-- source: t/ctype_ujis.test:291
INSERT INTO t1 VALUES(0xA8CD);
--#
-- source: t/ctype_ujis.test:292
INSERT INTO t1 VALUES(0xA8CE);
--#
-- source: t/ctype_ujis.test:293
INSERT INTO t1 VALUES(0xA8CF);
--#
-- source: t/ctype_ujis.test:294
INSERT INTO t1 VALUES(0xA8D0);
--#
-- source: t/ctype_ujis.test:295
INSERT INTO t1 VALUES(0xA8D1);
--#
-- source: t/ctype_ujis.test:296
INSERT INTO t1 VALUES(0xA8D2);
--#
-- source: t/ctype_ujis.test:297
INSERT INTO t1 VALUES(0xA8D3);
--#
-- source: t/ctype_ujis.test:298
INSERT INTO t1 VALUES(0xA8D4);
--#
-- source: t/ctype_ujis.test:299
INSERT INTO t1 VALUES(0xA8D5);
--#
-- source: t/ctype_ujis.test:300
INSERT INTO t1 VALUES(0xA8D6);
--#
-- source: t/ctype_ujis.test:301
INSERT INTO t1 VALUES(0xA8D7);
--#
-- source: t/ctype_ujis.test:302
INSERT INTO t1 VALUES(0xA8D8);
--#
-- source: t/ctype_ujis.test:303
INSERT INTO t1 VALUES(0xA8D9);
--#
-- source: t/ctype_ujis.test:304
INSERT INTO t1 VALUES(0xA8DA);
--#
-- source: t/ctype_ujis.test:305
INSERT INTO t1 VALUES(0xA8DB);
--#
-- source: t/ctype_ujis.test:306
INSERT INTO t1 VALUES(0xA8DC);
--#
-- source: t/ctype_ujis.test:307
INSERT INTO t1 VALUES(0xA8DD);
--#
-- source: t/ctype_ujis.test:308
INSERT INTO t1 VALUES(0xA8DE);
--#
-- source: t/ctype_ujis.test:309
INSERT INTO t1 VALUES(0xA8DF);
--#
-- source: t/ctype_ujis.test:310
INSERT INTO t1 VALUES(0xA8E0);
--#
-- source: t/ctype_ujis.test:311
INSERT INTO t1 VALUES(0xA8E1);
--#
-- source: t/ctype_ujis.test:312
INSERT INTO t1 VALUES(0xA8E2);
--#
-- source: t/ctype_ujis.test:313
INSERT INTO t1 VALUES(0xA8E3);
--#
-- source: t/ctype_ujis.test:314
INSERT INTO t1 VALUES(0xA8E4);
--#
-- source: t/ctype_ujis.test:315
INSERT INTO t1 VALUES(0xA8E5);
--#
-- source: t/ctype_ujis.test:316
INSERT INTO t1 VALUES(0xA8E6);
--#
-- source: t/ctype_ujis.test:317
INSERT INTO t1 VALUES(0xA8E7);
--#
-- source: t/ctype_ujis.test:318
INSERT INTO t1 VALUES(0xA8E8);
--#
-- source: t/ctype_ujis.test:319
INSERT INTO t1 VALUES(0xA8E9);
--#
-- source: t/ctype_ujis.test:320
INSERT INTO t1 VALUES(0xA8EA);
--#
-- source: t/ctype_ujis.test:321
INSERT INTO t1 VALUES(0xA8EB);
--#
-- source: t/ctype_ujis.test:322
INSERT INTO t1 VALUES(0xA8EC);
--#
-- source: t/ctype_ujis.test:323
INSERT INTO t1 VALUES(0xA8ED);
--#
-- source: t/ctype_ujis.test:324
INSERT INTO t1 VALUES(0xA8EE);
--#
-- source: t/ctype_ujis.test:325
INSERT INTO t1 VALUES(0xA8EF);
--#
-- source: t/ctype_ujis.test:326
INSERT INTO t1 VALUES(0xA8F0);
--#
-- source: t/ctype_ujis.test:327
INSERT INTO t1 VALUES(0xA8F1);
--#
-- source: t/ctype_ujis.test:328
INSERT INTO t1 VALUES(0xA8F2);
--#
-- source: t/ctype_ujis.test:329
INSERT INTO t1 VALUES(0xA8F3);
--#
-- source: t/ctype_ujis.test:330
INSERT INTO t1 VALUES(0xA8F4);
--#
-- source: t/ctype_ujis.test:331
INSERT INTO t1 VALUES(0xA8F5);
--#
-- source: t/ctype_ujis.test:332
INSERT INTO t1 VALUES(0xA8F6);
--#
-- source: t/ctype_ujis.test:333
INSERT INTO t1 VALUES(0xA8F7);
--#
-- source: t/ctype_ujis.test:334
INSERT INTO t1 VALUES(0xA8F8);
--#
-- source: t/ctype_ujis.test:335
INSERT INTO t1 VALUES(0xA8F9);
--#
-- source: t/ctype_ujis.test:336
INSERT INTO t1 VALUES(0xA8FA);
--#
-- source: t/ctype_ujis.test:337
INSERT INTO t1 VALUES(0xA8FB);
--#
-- source: t/ctype_ujis.test:338
INSERT INTO t1 VALUES(0xA8FC);
--#
-- source: t/ctype_ujis.test:339
INSERT INTO t1 VALUES(0xA8FD);
--#
-- source: t/ctype_ujis.test:340
INSERT INTO t1 VALUES(0xA8FE);
--#
-- source: t/ctype_ujis.test:341
INSERT INTO t1 VALUES(0xA9A1);
--#
-- source: t/ctype_ujis.test:342
INSERT INTO t1 VALUES(0xA9A2);
--#
-- source: t/ctype_ujis.test:343
INSERT INTO t1 VALUES(0xA9A3);
--#
-- source: t/ctype_ujis.test:344
INSERT INTO t1 VALUES(0xA9A4);
--#
-- source: t/ctype_ujis.test:345
INSERT INTO t1 VALUES(0xA9A5);
--#
-- source: t/ctype_ujis.test:346
INSERT INTO t1 VALUES(0xA9A6);
--#
-- source: t/ctype_ujis.test:347
INSERT INTO t1 VALUES(0xA9A7);
--#
-- source: t/ctype_ujis.test:348
INSERT INTO t1 VALUES(0xA9A8);
--#
-- source: t/ctype_ujis.test:349
INSERT INTO t1 VALUES(0xA9A9);
--#
-- source: t/ctype_ujis.test:350
INSERT INTO t1 VALUES(0xA9AA);
--#
-- source: t/ctype_ujis.test:351
INSERT INTO t1 VALUES(0xA9AB);
--#
-- source: t/ctype_ujis.test:352
INSERT INTO t1 VALUES(0xA9AC);
--#
-- source: t/ctype_ujis.test:353
INSERT INTO t1 VALUES(0xA9AD);
--#
-- source: t/ctype_ujis.test:354
INSERT INTO t1 VALUES(0xA9AE);
--#
-- source: t/ctype_ujis.test:355
INSERT INTO t1 VALUES(0xA9AF);
--#
-- source: t/ctype_ujis.test:356
INSERT INTO t1 VALUES(0xA9B0);
--#
-- source: t/ctype_ujis.test:357
INSERT INTO t1 VALUES(0xA9B1);
--#
-- source: t/ctype_ujis.test:358
INSERT INTO t1 VALUES(0xA9B2);
--#
-- source: t/ctype_ujis.test:359
INSERT INTO t1 VALUES(0xA9B3);
--#
-- source: t/ctype_ujis.test:360
INSERT INTO t1 VALUES(0xA9B4);
--#
-- source: t/ctype_ujis.test:361
INSERT INTO t1 VALUES(0xA9B5);
--#
-- source: t/ctype_ujis.test:362
INSERT INTO t1 VALUES(0xA9B6);
--#
-- source: t/ctype_ujis.test:363
INSERT INTO t1 VALUES(0xA9B7);
--#
-- source: t/ctype_ujis.test:364
INSERT INTO t1 VALUES(0xA9B8);
--#
-- source: t/ctype_ujis.test:365
INSERT INTO t1 VALUES(0xA9B9);
--#
-- source: t/ctype_ujis.test:366
INSERT INTO t1 VALUES(0xA9BA);
--#
-- source: t/ctype_ujis.test:367
INSERT INTO t1 VALUES(0xA9BB);
--#
-- source: t/ctype_ujis.test:368
INSERT INTO t1 VALUES(0xA9BC);
--#
-- source: t/ctype_ujis.test:369
INSERT INTO t1 VALUES(0xA9BD);
--#
-- source: t/ctype_ujis.test:370
INSERT INTO t1 VALUES(0xA9BE);
--#
-- source: t/ctype_ujis.test:371
INSERT INTO t1 VALUES(0xA9BF);
--#
-- source: t/ctype_ujis.test:372
INSERT INTO t1 VALUES(0xA9C0);
--#
-- source: t/ctype_ujis.test:373
INSERT INTO t1 VALUES(0xA9C1);
--#
-- source: t/ctype_ujis.test:374
INSERT INTO t1 VALUES(0xA9C2);
--#
-- source: t/ctype_ujis.test:375
INSERT INTO t1 VALUES(0xA9C3);
--#
-- source: t/ctype_ujis.test:376
INSERT INTO t1 VALUES(0xA9C4);
--#
-- source: t/ctype_ujis.test:377
INSERT INTO t1 VALUES(0xA9C5);
--#
-- source: t/ctype_ujis.test:378
INSERT INTO t1 VALUES(0xA9C6);
--#
-- source: t/ctype_ujis.test:379
INSERT INTO t1 VALUES(0xA9C7);
--#
-- source: t/ctype_ujis.test:380
INSERT INTO t1 VALUES(0xA9C8);
--#
-- source: t/ctype_ujis.test:381
INSERT INTO t1 VALUES(0xA9C9);
--#
-- source: t/ctype_ujis.test:382
INSERT INTO t1 VALUES(0xA9CA);
--#
-- source: t/ctype_ujis.test:383
INSERT INTO t1 VALUES(0xA9CB);
--#
-- source: t/ctype_ujis.test:384
INSERT INTO t1 VALUES(0xA9CC);
--#
-- source: t/ctype_ujis.test:385
INSERT INTO t1 VALUES(0xA9CD);
--#
-- source: t/ctype_ujis.test:386
INSERT INTO t1 VALUES(0xA9CE);
--#
-- source: t/ctype_ujis.test:387
INSERT INTO t1 VALUES(0xA9CF);
--#
-- source: t/ctype_ujis.test:388
INSERT INTO t1 VALUES(0xA9D0);
--#
-- source: t/ctype_ujis.test:389
INSERT INTO t1 VALUES(0xA9D1);
--#
-- source: t/ctype_ujis.test:390
INSERT INTO t1 VALUES(0xA9D2);
--#
-- source: t/ctype_ujis.test:391
INSERT INTO t1 VALUES(0xA9D3);
--#
-- source: t/ctype_ujis.test:392
INSERT INTO t1 VALUES(0xA9D4);
--#
-- source: t/ctype_ujis.test:393
INSERT INTO t1 VALUES(0xA9D5);
--#
-- source: t/ctype_ujis.test:394
INSERT INTO t1 VALUES(0xA9D6);
--#
-- source: t/ctype_ujis.test:395
INSERT INTO t1 VALUES(0xA9D7);
--#
-- source: t/ctype_ujis.test:396
INSERT INTO t1 VALUES(0xA9D8);
--#
-- source: t/ctype_ujis.test:397
INSERT INTO t1 VALUES(0xA9D9);
--#
-- source: t/ctype_ujis.test:398
INSERT INTO t1 VALUES(0xA9DA);
--#
-- source: t/ctype_ujis.test:399
INSERT INTO t1 VALUES(0xA9DB);
--#
-- source: t/ctype_ujis.test:400
INSERT INTO t1 VALUES(0xA9DC);
--#
-- source: t/ctype_ujis.test:401
INSERT INTO t1 VALUES(0xA9DD);
--#
-- source: t/ctype_ujis.test:402
INSERT INTO t1 VALUES(0xA9DE);
--#
-- source: t/ctype_ujis.test:403
INSERT INTO t1 VALUES(0xA9DF);
--#
-- source: t/ctype_ujis.test:404
INSERT INTO t1 VALUES(0xA9E0);
--#
-- source: t/ctype_ujis.test:405
INSERT INTO t1 VALUES(0xA9E1);
--#
-- source: t/ctype_ujis.test:406
INSERT INTO t1 VALUES(0xA9E2);
--#
-- source: t/ctype_ujis.test:407
INSERT INTO t1 VALUES(0xA9E3);
--#
-- source: t/ctype_ujis.test:408
INSERT INTO t1 VALUES(0xA9E4);
--#
-- source: t/ctype_ujis.test:409
INSERT INTO t1 VALUES(0xA9E5);
--#
-- source: t/ctype_ujis.test:410
INSERT INTO t1 VALUES(0xA9E6);
--#
-- source: t/ctype_ujis.test:411
INSERT INTO t1 VALUES(0xA9E7);
--#
-- source: t/ctype_ujis.test:412
INSERT INTO t1 VALUES(0xA9E8);
--#
-- source: t/ctype_ujis.test:413
INSERT INTO t1 VALUES(0xA9E9);
--#
-- source: t/ctype_ujis.test:414
INSERT INTO t1 VALUES(0xA9EA);
--#
-- source: t/ctype_ujis.test:415
INSERT INTO t1 VALUES(0xA9EB);
--#
-- source: t/ctype_ujis.test:416
INSERT INTO t1 VALUES(0xA9EC);
--#
-- source: t/ctype_ujis.test:417
INSERT INTO t1 VALUES(0xA9ED);
--#
-- source: t/ctype_ujis.test:418
INSERT INTO t1 VALUES(0xA9EE);
--#
-- source: t/ctype_ujis.test:419
INSERT INTO t1 VALUES(0xA9EF);
--#
-- source: t/ctype_ujis.test:420
INSERT INTO t1 VALUES(0xA9F0);
--#
-- source: t/ctype_ujis.test:421
INSERT INTO t1 VALUES(0xA9F1);
--#
-- source: t/ctype_ujis.test:422
INSERT INTO t1 VALUES(0xA9F2);
--#
-- source: t/ctype_ujis.test:423
INSERT INTO t1 VALUES(0xA9F3);
--#
-- source: t/ctype_ujis.test:424
INSERT INTO t1 VALUES(0xA9F4);
--#
-- source: t/ctype_ujis.test:425
INSERT INTO t1 VALUES(0xA9F5);
--#
-- source: t/ctype_ujis.test:426
INSERT INTO t1 VALUES(0xA9F6);
--#
-- source: t/ctype_ujis.test:427
INSERT INTO t1 VALUES(0xA9F7);
--#
-- source: t/ctype_ujis.test:428
INSERT INTO t1 VALUES(0xA9F8);
--#
-- source: t/ctype_ujis.test:429
INSERT INTO t1 VALUES(0xA9F9);
--#
-- source: t/ctype_ujis.test:430
INSERT INTO t1 VALUES(0xA9FA);
--#
-- source: t/ctype_ujis.test:431
INSERT INTO t1 VALUES(0xA9FB);
--#
-- source: t/ctype_ujis.test:432
INSERT INTO t1 VALUES(0xA9FC);
--#
-- source: t/ctype_ujis.test:433
INSERT INTO t1 VALUES(0xA9FD);
--#
-- source: t/ctype_ujis.test:434
INSERT INTO t1 VALUES(0xA9FE);
--#
-- source: t/ctype_ujis.test:435
INSERT INTO t1 VALUES(0xAAA1);
--#
-- source: t/ctype_ujis.test:436
INSERT INTO t1 VALUES(0xAAA2);
--#
-- source: t/ctype_ujis.test:437
INSERT INTO t1 VALUES(0xAAA3);
--#
-- source: t/ctype_ujis.test:438
INSERT INTO t1 VALUES(0xAAA4);
--#
-- source: t/ctype_ujis.test:439
INSERT INTO t1 VALUES(0xAAA5);
--#
-- source: t/ctype_ujis.test:440
INSERT INTO t1 VALUES(0xAAA6);
--#
-- source: t/ctype_ujis.test:441
INSERT INTO t1 VALUES(0xAAA7);
--#
-- source: t/ctype_ujis.test:442
INSERT INTO t1 VALUES(0xAAA8);
--#
-- source: t/ctype_ujis.test:443
INSERT INTO t1 VALUES(0xAAA9);
--#
-- source: t/ctype_ujis.test:444
INSERT INTO t1 VALUES(0xAAAA);
--#
-- source: t/ctype_ujis.test:445
INSERT INTO t1 VALUES(0xAAAB);
--#
-- source: t/ctype_ujis.test:446
INSERT INTO t1 VALUES(0xAAAC);
--#
-- source: t/ctype_ujis.test:447
INSERT INTO t1 VALUES(0xAAAD);
--#
-- source: t/ctype_ujis.test:448
INSERT INTO t1 VALUES(0xAAAE);
--#
-- source: t/ctype_ujis.test:449
INSERT INTO t1 VALUES(0xAAAF);
--#
-- source: t/ctype_ujis.test:450
INSERT INTO t1 VALUES(0xAAB0);
--#
-- source: t/ctype_ujis.test:451
INSERT INTO t1 VALUES(0xAAB1);
--#
-- source: t/ctype_ujis.test:452
INSERT INTO t1 VALUES(0xAAB2);
--#
-- source: t/ctype_ujis.test:453
INSERT INTO t1 VALUES(0xAAB3);
--#
-- source: t/ctype_ujis.test:454
INSERT INTO t1 VALUES(0xAAB4);
--#
-- source: t/ctype_ujis.test:455
INSERT INTO t1 VALUES(0xAAB5);
--#
-- source: t/ctype_ujis.test:456
INSERT INTO t1 VALUES(0xAAB6);
--#
-- source: t/ctype_ujis.test:457
INSERT INTO t1 VALUES(0xAAB7);
--#
-- source: t/ctype_ujis.test:458
INSERT INTO t1 VALUES(0xAAB8);
--#
-- source: t/ctype_ujis.test:459
INSERT INTO t1 VALUES(0xAAB9);
--#
-- source: t/ctype_ujis.test:460
INSERT INTO t1 VALUES(0xAABA);
--#
-- source: t/ctype_ujis.test:461
INSERT INTO t1 VALUES(0xAABB);
--#
-- source: t/ctype_ujis.test:462
INSERT INTO t1 VALUES(0xAABC);
--#
-- source: t/ctype_ujis.test:463
INSERT INTO t1 VALUES(0xAABD);
--#
-- source: t/ctype_ujis.test:464
INSERT INTO t1 VALUES(0xAABE);
--#
-- source: t/ctype_ujis.test:465
INSERT INTO t1 VALUES(0xAABF);
--#
-- source: t/ctype_ujis.test:466
INSERT INTO t1 VALUES(0xAAC0);
--#
-- source: t/ctype_ujis.test:467
INSERT INTO t1 VALUES(0xAAC1);
--#
-- source: t/ctype_ujis.test:468
INSERT INTO t1 VALUES(0xAAC2);
--#
-- source: t/ctype_ujis.test:469
INSERT INTO t1 VALUES(0xAAC3);
--#
-- source: t/ctype_ujis.test:470
INSERT INTO t1 VALUES(0xAAC4);
--#
-- source: t/ctype_ujis.test:471
INSERT INTO t1 VALUES(0xAAC5);
--#
-- source: t/ctype_ujis.test:472
INSERT INTO t1 VALUES(0xAAC6);
--#
-- source: t/ctype_ujis.test:473
INSERT INTO t1 VALUES(0xAAC7);
--#
-- source: t/ctype_ujis.test:474
INSERT INTO t1 VALUES(0xAAC8);
--#
-- source: t/ctype_ujis.test:475
INSERT INTO t1 VALUES(0xAAC9);
--#
-- source: t/ctype_ujis.test:476
INSERT INTO t1 VALUES(0xAACA);
--#
-- source: t/ctype_ujis.test:477
INSERT INTO t1 VALUES(0xAACB);
--#
-- source: t/ctype_ujis.test:478
INSERT INTO t1 VALUES(0xAACC);
--#
-- source: t/ctype_ujis.test:479
INSERT INTO t1 VALUES(0xAACD);
--#
-- source: t/ctype_ujis.test:480
INSERT INTO t1 VALUES(0xAACE);
--#
-- source: t/ctype_ujis.test:481
INSERT INTO t1 VALUES(0xAACF);
--#
-- source: t/ctype_ujis.test:482
INSERT INTO t1 VALUES(0xAAD0);
--#
-- source: t/ctype_ujis.test:483
INSERT INTO t1 VALUES(0xAAD1);
--#
-- source: t/ctype_ujis.test:484
INSERT INTO t1 VALUES(0xAAD2);
--#
-- source: t/ctype_ujis.test:485
INSERT INTO t1 VALUES(0xAAD3);
--#
-- source: t/ctype_ujis.test:486
INSERT INTO t1 VALUES(0xAAD4);
--#
-- source: t/ctype_ujis.test:487
INSERT INTO t1 VALUES(0xAAD5);
--#
-- source: t/ctype_ujis.test:488
INSERT INTO t1 VALUES(0xAAD6);
--#
-- source: t/ctype_ujis.test:489
INSERT INTO t1 VALUES(0xAAD7);
--#
-- source: t/ctype_ujis.test:490
INSERT INTO t1 VALUES(0xAAD8);
--#
-- source: t/ctype_ujis.test:491
INSERT INTO t1 VALUES(0xAAD9);
--#
-- source: t/ctype_ujis.test:492
INSERT INTO t1 VALUES(0xAADA);
--#
-- source: t/ctype_ujis.test:493
INSERT INTO t1 VALUES(0xAADB);
--#
-- source: t/ctype_ujis.test:494
INSERT INTO t1 VALUES(0xAADC);
--#
-- source: t/ctype_ujis.test:495
INSERT INTO t1 VALUES(0xAADD);
--#
-- source: t/ctype_ujis.test:496
INSERT INTO t1 VALUES(0xAADE);
--#
-- source: t/ctype_ujis.test:497
INSERT INTO t1 VALUES(0xAADF);
--#
-- source: t/ctype_ujis.test:498
INSERT INTO t1 VALUES(0xAAE0);
--#
-- source: t/ctype_ujis.test:499
INSERT INTO t1 VALUES(0xAAE1);
--#
-- source: t/ctype_ujis.test:500
INSERT INTO t1 VALUES(0xAAE2);
--#
-- source: t/ctype_ujis.test:501
INSERT INTO t1 VALUES(0xAAE3);
--#
-- source: t/ctype_ujis.test:502
INSERT INTO t1 VALUES(0xAAE4);
--#
-- source: t/ctype_ujis.test:503
INSERT INTO t1 VALUES(0xAAE5);
--#
-- source: t/ctype_ujis.test:504
INSERT INTO t1 VALUES(0xAAE6);
--#
-- source: t/ctype_ujis.test:505
INSERT INTO t1 VALUES(0xAAE7);
--#
-- source: t/ctype_ujis.test:506
INSERT INTO t1 VALUES(0xAAE8);
--#
-- source: t/ctype_ujis.test:507
INSERT INTO t1 VALUES(0xAAE9);
--#
-- source: t/ctype_ujis.test:508
INSERT INTO t1 VALUES(0xAAEA);
--#
-- source: t/ctype_ujis.test:509
INSERT INTO t1 VALUES(0xAAEB);
--#
-- source: t/ctype_ujis.test:510
INSERT INTO t1 VALUES(0xAAEC);
--#
-- source: t/ctype_ujis.test:511
INSERT INTO t1 VALUES(0xAAED);
--#
-- source: t/ctype_ujis.test:512
INSERT INTO t1 VALUES(0xAAEE);
--#
-- source: t/ctype_ujis.test:513
INSERT INTO t1 VALUES(0xAAEF);
--#
-- source: t/ctype_ujis.test:514
INSERT INTO t1 VALUES(0xAAF0);
--#
-- source: t/ctype_ujis.test:515
INSERT INTO t1 VALUES(0xAAF1);
--#
-- source: t/ctype_ujis.test:516
INSERT INTO t1 VALUES(0xAAF2);
--#
-- source: t/ctype_ujis.test:517
INSERT INTO t1 VALUES(0xAAF3);
--#
-- source: t/ctype_ujis.test:518
INSERT INTO t1 VALUES(0xAAF4);
--#
-- source: t/ctype_ujis.test:519
INSERT INTO t1 VALUES(0xAAF5);
--#
-- source: t/ctype_ujis.test:520
INSERT INTO t1 VALUES(0xAAF6);
--#
-- source: t/ctype_ujis.test:521
INSERT INTO t1 VALUES(0xAAF7);
--#
-- source: t/ctype_ujis.test:522
INSERT INTO t1 VALUES(0xAAF8);
--#
-- source: t/ctype_ujis.test:523
INSERT INTO t1 VALUES(0xAAF9);
--#
-- source: t/ctype_ujis.test:524
INSERT INTO t1 VALUES(0xAAFA);
--#
-- source: t/ctype_ujis.test:525
INSERT INTO t1 VALUES(0xAAFB);
--#
-- source: t/ctype_ujis.test:526
INSERT INTO t1 VALUES(0xAAFC);
--#
-- source: t/ctype_ujis.test:527
INSERT INTO t1 VALUES(0xAAFD);
--#
-- source: t/ctype_ujis.test:528
INSERT INTO t1 VALUES(0xAAFE);
--#
-- source: t/ctype_ujis.test:529
INSERT INTO t1 VALUES(0xABA1);
--#
-- source: t/ctype_ujis.test:530
INSERT INTO t1 VALUES(0xABA2);
--#
-- source: t/ctype_ujis.test:531
INSERT INTO t1 VALUES(0xABA3);
--#
-- source: t/ctype_ujis.test:532
INSERT INTO t1 VALUES(0xABA4);
--#
-- source: t/ctype_ujis.test:533
INSERT INTO t1 VALUES(0xABA5);
--#
-- source: t/ctype_ujis.test:534
INSERT INTO t1 VALUES(0xABA6);
--#
-- source: t/ctype_ujis.test:535
INSERT INTO t1 VALUES(0xABA7);
--#
-- source: t/ctype_ujis.test:536
INSERT INTO t1 VALUES(0xABA8);
--#
-- source: t/ctype_ujis.test:537
INSERT INTO t1 VALUES(0xABA9);
--#
-- source: t/ctype_ujis.test:538
INSERT INTO t1 VALUES(0xABAA);
--#
-- source: t/ctype_ujis.test:539
INSERT INTO t1 VALUES(0xABAB);
--#
-- source: t/ctype_ujis.test:540
INSERT INTO t1 VALUES(0xABAC);
--#
-- source: t/ctype_ujis.test:541
INSERT INTO t1 VALUES(0xABAD);
--#
-- source: t/ctype_ujis.test:542
INSERT INTO t1 VALUES(0xABAE);
--#
-- source: t/ctype_ujis.test:543
INSERT INTO t1 VALUES(0xABAF);
--#
-- source: t/ctype_ujis.test:544
INSERT INTO t1 VALUES(0xABB0);
--#
-- source: t/ctype_ujis.test:545
INSERT INTO t1 VALUES(0xABB1);
--#
-- source: t/ctype_ujis.test:546
INSERT INTO t1 VALUES(0xABB2);
--#
-- source: t/ctype_ujis.test:547
INSERT INTO t1 VALUES(0xABB3);
--#
-- source: t/ctype_ujis.test:548
INSERT INTO t1 VALUES(0xABB4);
--#
-- source: t/ctype_ujis.test:549
INSERT INTO t1 VALUES(0xABB5);
--#
-- source: t/ctype_ujis.test:550
INSERT INTO t1 VALUES(0xABB6);
--#
-- source: t/ctype_ujis.test:551
INSERT INTO t1 VALUES(0xABB7);
--#
-- source: t/ctype_ujis.test:552
INSERT INTO t1 VALUES(0xABB8);
--#
-- source: t/ctype_ujis.test:553
INSERT INTO t1 VALUES(0xABB9);
--#
-- source: t/ctype_ujis.test:554
INSERT INTO t1 VALUES(0xABBA);
--#
-- source: t/ctype_ujis.test:555
INSERT INTO t1 VALUES(0xABBB);
--#
-- source: t/ctype_ujis.test:556
INSERT INTO t1 VALUES(0xABBC);
--#
-- source: t/ctype_ujis.test:557
INSERT INTO t1 VALUES(0xABBD);
--#
-- source: t/ctype_ujis.test:558
INSERT INTO t1 VALUES(0xABBE);
--#
-- source: t/ctype_ujis.test:559
INSERT INTO t1 VALUES(0xABBF);
--#
-- source: t/ctype_ujis.test:560
INSERT INTO t1 VALUES(0xABC0);
--#
-- source: t/ctype_ujis.test:561
INSERT INTO t1 VALUES(0xABC1);
--#
-- source: t/ctype_ujis.test:562
INSERT INTO t1 VALUES(0xABC2);
--#
-- source: t/ctype_ujis.test:563
INSERT INTO t1 VALUES(0xABC3);
--#
-- source: t/ctype_ujis.test:564
INSERT INTO t1 VALUES(0xABC4);
--#
-- source: t/ctype_ujis.test:565
INSERT INTO t1 VALUES(0xABC5);
--#
-- source: t/ctype_ujis.test:566
INSERT INTO t1 VALUES(0xABC6);
--#
-- source: t/ctype_ujis.test:567
INSERT INTO t1 VALUES(0xABC7);
--#
-- source: t/ctype_ujis.test:568
INSERT INTO t1 VALUES(0xABC8);
--#
-- source: t/ctype_ujis.test:569
INSERT INTO t1 VALUES(0xABC9);
--#
-- source: t/ctype_ujis.test:570
INSERT INTO t1 VALUES(0xABCA);
--#
-- source: t/ctype_ujis.test:571
INSERT INTO t1 VALUES(0xABCB);
--#
-- source: t/ctype_ujis.test:572
INSERT INTO t1 VALUES(0xABCC);
--#
-- source: t/ctype_ujis.test:573
INSERT INTO t1 VALUES(0xABCD);
--#
-- source: t/ctype_ujis.test:574
INSERT INTO t1 VALUES(0xABCE);
--#
-- source: t/ctype_ujis.test:575
INSERT INTO t1 VALUES(0xABCF);
--#
-- source: t/ctype_ujis.test:576
INSERT INTO t1 VALUES(0xABD0);
--#
-- source: t/ctype_ujis.test:577
INSERT INTO t1 VALUES(0xABD1);
--#
-- source: t/ctype_ujis.test:578
INSERT INTO t1 VALUES(0xABD2);
--#
-- source: t/ctype_ujis.test:579
INSERT INTO t1 VALUES(0xABD3);
--#
-- source: t/ctype_ujis.test:580
INSERT INTO t1 VALUES(0xABD4);
--#
-- source: t/ctype_ujis.test:581
INSERT INTO t1 VALUES(0xABD5);
--#
-- source: t/ctype_ujis.test:582
INSERT INTO t1 VALUES(0xABD6);
--#
-- source: t/ctype_ujis.test:583
INSERT INTO t1 VALUES(0xABD7);
--#
-- source: t/ctype_ujis.test:584
INSERT INTO t1 VALUES(0xABD8);
--#
-- source: t/ctype_ujis.test:585
INSERT INTO t1 VALUES(0xABD9);
--#
-- source: t/ctype_ujis.test:586
INSERT INTO t1 VALUES(0xABDA);
--#
-- source: t/ctype_ujis.test:587
INSERT INTO t1 VALUES(0xABDB);
--#
-- source: t/ctype_ujis.test:588
INSERT INTO t1 VALUES(0xABDC);
--#
-- source: t/ctype_ujis.test:589
INSERT INTO t1 VALUES(0xABDD);
--#
-- source: t/ctype_ujis.test:590
INSERT INTO t1 VALUES(0xABDE);
--#
-- source: t/ctype_ujis.test:591
INSERT INTO t1 VALUES(0xABDF);
--#
-- source: t/ctype_ujis.test:592
INSERT INTO t1 VALUES(0xABE0);
--#
-- source: t/ctype_ujis.test:593
INSERT INTO t1 VALUES(0xABE1);
--#
-- source: t/ctype_ujis.test:594
INSERT INTO t1 VALUES(0xABE2);
--#
-- source: t/ctype_ujis.test:595
INSERT INTO t1 VALUES(0xABE3);
--#
-- source: t/ctype_ujis.test:596
INSERT INTO t1 VALUES(0xABE4);
--#
-- source: t/ctype_ujis.test:597
INSERT INTO t1 VALUES(0xABE5);
--#
-- source: t/ctype_ujis.test:598
INSERT INTO t1 VALUES(0xABE6);
--#
-- source: t/ctype_ujis.test:599
INSERT INTO t1 VALUES(0xABE7);
--#
-- source: t/ctype_ujis.test:600
INSERT INTO t1 VALUES(0xABE8);
--#
-- source: t/ctype_ujis.test:601
INSERT INTO t1 VALUES(0xABE9);
--#
-- source: t/ctype_ujis.test:602
INSERT INTO t1 VALUES(0xABEA);
--#
-- source: t/ctype_ujis.test:603
INSERT INTO t1 VALUES(0xABEB);
--#
-- source: t/ctype_ujis.test:604
INSERT INTO t1 VALUES(0xABEC);
--#
-- source: t/ctype_ujis.test:605
INSERT INTO t1 VALUES(0xABED);
--#
-- source: t/ctype_ujis.test:606
INSERT INTO t1 VALUES(0xABEE);
--#
-- source: t/ctype_ujis.test:607
INSERT INTO t1 VALUES(0xABEF);
--#
-- source: t/ctype_ujis.test:608
INSERT INTO t1 VALUES(0xABF0);
--#
-- source: t/ctype_ujis.test:609
INSERT INTO t1 VALUES(0xABF1);
--#
-- source: t/ctype_ujis.test:610
INSERT INTO t1 VALUES(0xABF2);
--#
-- source: t/ctype_ujis.test:611
INSERT INTO t1 VALUES(0xABF3);
--#
-- source: t/ctype_ujis.test:612
INSERT INTO t1 VALUES(0xABF4);
--#
-- source: t/ctype_ujis.test:613
INSERT INTO t1 VALUES(0xABF5);
--#
-- source: t/ctype_ujis.test:614
INSERT INTO t1 VALUES(0xABF6);
--#
-- source: t/ctype_ujis.test:615
INSERT INTO t1 VALUES(0xABF7);
--#
-- source: t/ctype_ujis.test:616
INSERT INTO t1 VALUES(0xABF8);
--#
-- source: t/ctype_ujis.test:617
INSERT INTO t1 VALUES(0xABF9);
--#
-- source: t/ctype_ujis.test:618
INSERT INTO t1 VALUES(0xABFA);
--#
-- source: t/ctype_ujis.test:619
INSERT INTO t1 VALUES(0xABFB);
--#
-- source: t/ctype_ujis.test:620
INSERT INTO t1 VALUES(0xABFC);
--#
-- source: t/ctype_ujis.test:621
INSERT INTO t1 VALUES(0xABFD);
--#
-- source: t/ctype_ujis.test:622
INSERT INTO t1 VALUES(0xABFE);
--#
-- source: t/ctype_ujis.test:623
INSERT INTO t1 VALUES(0xACA1);
--#
-- source: t/ctype_ujis.test:624
INSERT INTO t1 VALUES(0xACA2);
--#
-- source: t/ctype_ujis.test:625
INSERT INTO t1 VALUES(0xACA3);
--#
-- source: t/ctype_ujis.test:626
INSERT INTO t1 VALUES(0xACA4);
--#
-- source: t/ctype_ujis.test:627
INSERT INTO t1 VALUES(0xACA5);
--#
-- source: t/ctype_ujis.test:628
INSERT INTO t1 VALUES(0xACA6);
--#
-- source: t/ctype_ujis.test:629
INSERT INTO t1 VALUES(0xACA7);
--#
-- source: t/ctype_ujis.test:630
INSERT INTO t1 VALUES(0xACA8);
--#
-- source: t/ctype_ujis.test:631
INSERT INTO t1 VALUES(0xACA9);
--#
-- source: t/ctype_ujis.test:632
INSERT INTO t1 VALUES(0xACAA);
--#
-- source: t/ctype_ujis.test:633
INSERT INTO t1 VALUES(0xACAB);
--#
-- source: t/ctype_ujis.test:634
INSERT INTO t1 VALUES(0xACAC);
--#
-- source: t/ctype_ujis.test:635
INSERT INTO t1 VALUES(0xACAD);
--#
-- source: t/ctype_ujis.test:636
INSERT INTO t1 VALUES(0xACAE);
--#
-- source: t/ctype_ujis.test:637
INSERT INTO t1 VALUES(0xACAF);
--#
-- source: t/ctype_ujis.test:638
INSERT INTO t1 VALUES(0xACB0);
--#
-- source: t/ctype_ujis.test:639
INSERT INTO t1 VALUES(0xACB1);
--#
-- source: t/ctype_ujis.test:640
INSERT INTO t1 VALUES(0xACB2);
--#
-- source: t/ctype_ujis.test:641
INSERT INTO t1 VALUES(0xACB3);
--#
-- source: t/ctype_ujis.test:642
INSERT INTO t1 VALUES(0xACB4);
--#
-- source: t/ctype_ujis.test:643
INSERT INTO t1 VALUES(0xACB5);
--#
-- source: t/ctype_ujis.test:644
INSERT INTO t1 VALUES(0xACB6);
--#
-- source: t/ctype_ujis.test:645
INSERT INTO t1 VALUES(0xACB7);
--#
-- source: t/ctype_ujis.test:646
INSERT INTO t1 VALUES(0xACB8);
--#
-- source: t/ctype_ujis.test:647
INSERT INTO t1 VALUES(0xACB9);
--#
-- source: t/ctype_ujis.test:648
INSERT INTO t1 VALUES(0xACBA);
--#
-- source: t/ctype_ujis.test:649
INSERT INTO t1 VALUES(0xACBB);
--#
-- source: t/ctype_ujis.test:650
INSERT INTO t1 VALUES(0xACBC);
--#
-- source: t/ctype_ujis.test:651
INSERT INTO t1 VALUES(0xACBD);
--#
-- source: t/ctype_ujis.test:652
INSERT INTO t1 VALUES(0xACBE);
--#
-- source: t/ctype_ujis.test:653
INSERT INTO t1 VALUES(0xACBF);
--#
-- source: t/ctype_ujis.test:654
INSERT INTO t1 VALUES(0xACC0);
--#
-- source: t/ctype_ujis.test:655
INSERT INTO t1 VALUES(0xACC1);
--#
-- source: t/ctype_ujis.test:656
INSERT INTO t1 VALUES(0xACC2);
--#
-- source: t/ctype_ujis.test:657
INSERT INTO t1 VALUES(0xACC3);
--#
-- source: t/ctype_ujis.test:658
INSERT INTO t1 VALUES(0xACC4);
--#
-- source: t/ctype_ujis.test:659
INSERT INTO t1 VALUES(0xACC5);
--#
-- source: t/ctype_ujis.test:660
INSERT INTO t1 VALUES(0xACC6);
--#
-- source: t/ctype_ujis.test:661
INSERT INTO t1 VALUES(0xACC7);
--#
-- source: t/ctype_ujis.test:662
INSERT INTO t1 VALUES(0xACC8);
--#
-- source: t/ctype_ujis.test:663
INSERT INTO t1 VALUES(0xACC9);
--#
-- source: t/ctype_ujis.test:664
INSERT INTO t1 VALUES(0xACCA);
--#
-- source: t/ctype_ujis.test:665
INSERT INTO t1 VALUES(0xACCB);
--#
-- source: t/ctype_ujis.test:666
INSERT INTO t1 VALUES(0xACCC);
--#
-- source: t/ctype_ujis.test:667
INSERT INTO t1 VALUES(0xACCD);
--#
-- source: t/ctype_ujis.test:668
INSERT INTO t1 VALUES(0xACCE);
--#
-- source: t/ctype_ujis.test:669
INSERT INTO t1 VALUES(0xACCF);
--#
-- source: t/ctype_ujis.test:670
INSERT INTO t1 VALUES(0xACD0);
--#
-- source: t/ctype_ujis.test:671
INSERT INTO t1 VALUES(0xACD1);
--#
-- source: t/ctype_ujis.test:672
INSERT INTO t1 VALUES(0xACD2);
--#
-- source: t/ctype_ujis.test:673
INSERT INTO t1 VALUES(0xACD3);
--#
-- source: t/ctype_ujis.test:674
INSERT INTO t1 VALUES(0xACD4);
--#
-- source: t/ctype_ujis.test:675
INSERT INTO t1 VALUES(0xACD5);
--#
-- source: t/ctype_ujis.test:676
INSERT INTO t1 VALUES(0xACD6);
--#
-- source: t/ctype_ujis.test:677
INSERT INTO t1 VALUES(0xACD7);
--#
-- source: t/ctype_ujis.test:678
INSERT INTO t1 VALUES(0xACD8);
--#
-- source: t/ctype_ujis.test:679
INSERT INTO t1 VALUES(0xACD9);
--#
-- source: t/ctype_ujis.test:680
INSERT INTO t1 VALUES(0xACDA);
--#
-- source: t/ctype_ujis.test:681
INSERT INTO t1 VALUES(0xACDB);
--#
-- source: t/ctype_ujis.test:682
INSERT INTO t1 VALUES(0xACDC);
--#
-- source: t/ctype_ujis.test:683
INSERT INTO t1 VALUES(0xACDD);
--#
-- source: t/ctype_ujis.test:684
INSERT INTO t1 VALUES(0xACDE);
--#
-- source: t/ctype_ujis.test:685
INSERT INTO t1 VALUES(0xACDF);
--#
-- source: t/ctype_ujis.test:686
INSERT INTO t1 VALUES(0xACE0);
--#
-- source: t/ctype_ujis.test:687
INSERT INTO t1 VALUES(0xACE1);
--#
-- source: t/ctype_ujis.test:688
INSERT INTO t1 VALUES(0xACE2);
--#
-- source: t/ctype_ujis.test:689
INSERT INTO t1 VALUES(0xACE3);
--#
-- source: t/ctype_ujis.test:690
INSERT INTO t1 VALUES(0xACE4);
--#
-- source: t/ctype_ujis.test:691
INSERT INTO t1 VALUES(0xACE5);
--#
-- source: t/ctype_ujis.test:692
INSERT INTO t1 VALUES(0xACE6);
--#
-- source: t/ctype_ujis.test:693
INSERT INTO t1 VALUES(0xACE7);
--#
-- source: t/ctype_ujis.test:694
INSERT INTO t1 VALUES(0xACE8);
--#
-- source: t/ctype_ujis.test:695
INSERT INTO t1 VALUES(0xACE9);
--#
-- source: t/ctype_ujis.test:696
INSERT INTO t1 VALUES(0xACEA);
--#
-- source: t/ctype_ujis.test:697
INSERT INTO t1 VALUES(0xACEB);
--#
-- source: t/ctype_ujis.test:698
INSERT INTO t1 VALUES(0xACEC);
--#
-- source: t/ctype_ujis.test:699
INSERT INTO t1 VALUES(0xACED);
--#
-- source: t/ctype_ujis.test:700
INSERT INTO t1 VALUES(0xACEE);
--#
-- source: t/ctype_ujis.test:701
INSERT INTO t1 VALUES(0xACEF);
--#
-- source: t/ctype_ujis.test:702
INSERT INTO t1 VALUES(0xACF0);
--#
-- source: t/ctype_ujis.test:703
INSERT INTO t1 VALUES(0xACF1);
--#
-- source: t/ctype_ujis.test:704
INSERT INTO t1 VALUES(0xACF2);
--#
-- source: t/ctype_ujis.test:705
INSERT INTO t1 VALUES(0xACF3);
--#
-- source: t/ctype_ujis.test:706
INSERT INTO t1 VALUES(0xACF4);
--#
-- source: t/ctype_ujis.test:707
INSERT INTO t1 VALUES(0xACF5);
--#
-- source: t/ctype_ujis.test:708
INSERT INTO t1 VALUES(0xACF6);
--#
-- source: t/ctype_ujis.test:709
INSERT INTO t1 VALUES(0xACF7);
--#
-- source: t/ctype_ujis.test:710
INSERT INTO t1 VALUES(0xACF8);
--#
-- source: t/ctype_ujis.test:711
INSERT INTO t1 VALUES(0xACF9);
--#
-- source: t/ctype_ujis.test:712
INSERT INTO t1 VALUES(0xACFA);
--#
-- source: t/ctype_ujis.test:713
INSERT INTO t1 VALUES(0xACFB);
--#
-- source: t/ctype_ujis.test:714
INSERT INTO t1 VALUES(0xACFC);
--#
-- source: t/ctype_ujis.test:715
INSERT INTO t1 VALUES(0xACFD);
--#
-- source: t/ctype_ujis.test:716
INSERT INTO t1 VALUES(0xACFE);
--#
-- source: t/ctype_ujis.test:717
INSERT INTO t1 VALUES(0xADA1);
--#
-- source: t/ctype_ujis.test:718
INSERT INTO t1 VALUES(0xADA2);
--#
-- source: t/ctype_ujis.test:719
INSERT INTO t1 VALUES(0xADA3);
--#
-- source: t/ctype_ujis.test:720
INSERT INTO t1 VALUES(0xADA4);
--#
-- source: t/ctype_ujis.test:721
INSERT INTO t1 VALUES(0xADA5);
--#
-- source: t/ctype_ujis.test:722
INSERT INTO t1 VALUES(0xADA6);
--#
-- source: t/ctype_ujis.test:723
INSERT INTO t1 VALUES(0xADA7);
--#
-- source: t/ctype_ujis.test:724
INSERT INTO t1 VALUES(0xADA8);
--#
-- source: t/ctype_ujis.test:725
INSERT INTO t1 VALUES(0xADA9);
--#
-- source: t/ctype_ujis.test:726
INSERT INTO t1 VALUES(0xADAA);
--#
-- source: t/ctype_ujis.test:727
INSERT INTO t1 VALUES(0xADAB);
--#
-- source: t/ctype_ujis.test:728
INSERT INTO t1 VALUES(0xADAC);
--#
-- source: t/ctype_ujis.test:729
INSERT INTO t1 VALUES(0xADAD);
--#
-- source: t/ctype_ujis.test:730
INSERT INTO t1 VALUES(0xADAE);
--#
-- source: t/ctype_ujis.test:731
INSERT INTO t1 VALUES(0xADAF);
--#
-- source: t/ctype_ujis.test:732
INSERT INTO t1 VALUES(0xADB0);
--#
-- source: t/ctype_ujis.test:733
INSERT INTO t1 VALUES(0xADB1);
--#
-- source: t/ctype_ujis.test:734
INSERT INTO t1 VALUES(0xADB2);
--#
-- source: t/ctype_ujis.test:735
INSERT INTO t1 VALUES(0xADB3);
--#
-- source: t/ctype_ujis.test:736
INSERT INTO t1 VALUES(0xADB4);
--#
-- source: t/ctype_ujis.test:737
INSERT INTO t1 VALUES(0xADB5);
--#
-- source: t/ctype_ujis.test:738
INSERT INTO t1 VALUES(0xADB6);
--#
-- source: t/ctype_ujis.test:739
INSERT INTO t1 VALUES(0xADB7);
--#
-- source: t/ctype_ujis.test:740
INSERT INTO t1 VALUES(0xADB8);
--#
-- source: t/ctype_ujis.test:741
INSERT INTO t1 VALUES(0xADB9);
--#
-- source: t/ctype_ujis.test:742
INSERT INTO t1 VALUES(0xADBA);
--#
-- source: t/ctype_ujis.test:743
INSERT INTO t1 VALUES(0xADBB);
--#
-- source: t/ctype_ujis.test:744
INSERT INTO t1 VALUES(0xADBC);
--#
-- source: t/ctype_ujis.test:745
INSERT INTO t1 VALUES(0xADBD);
--#
-- source: t/ctype_ujis.test:746
INSERT INTO t1 VALUES(0xADBE);
--#
-- source: t/ctype_ujis.test:747
INSERT INTO t1 VALUES(0xADBF);
--#
-- source: t/ctype_ujis.test:748
INSERT INTO t1 VALUES(0xADC0);
--#
-- source: t/ctype_ujis.test:749
INSERT INTO t1 VALUES(0xADC1);
--#
-- source: t/ctype_ujis.test:750
INSERT INTO t1 VALUES(0xADC2);
--#
-- source: t/ctype_ujis.test:751
INSERT INTO t1 VALUES(0xADC3);
--#
-- source: t/ctype_ujis.test:752
INSERT INTO t1 VALUES(0xADC4);
--#
-- source: t/ctype_ujis.test:753
INSERT INTO t1 VALUES(0xADC5);
--#
-- source: t/ctype_ujis.test:754
INSERT INTO t1 VALUES(0xADC6);
--#
-- source: t/ctype_ujis.test:755
INSERT INTO t1 VALUES(0xADC7);
--#
-- source: t/ctype_ujis.test:756
INSERT INTO t1 VALUES(0xADC8);
--#
-- source: t/ctype_ujis.test:757
INSERT INTO t1 VALUES(0xADC9);
--#
-- source: t/ctype_ujis.test:758
INSERT INTO t1 VALUES(0xADCA);
--#
-- source: t/ctype_ujis.test:759
INSERT INTO t1 VALUES(0xADCB);
--#
-- source: t/ctype_ujis.test:760
INSERT INTO t1 VALUES(0xADCC);
--#
-- source: t/ctype_ujis.test:761
INSERT INTO t1 VALUES(0xADCD);
--#
-- source: t/ctype_ujis.test:762
INSERT INTO t1 VALUES(0xADCE);
--#
-- source: t/ctype_ujis.test:763
INSERT INTO t1 VALUES(0xADCF);
--#
-- source: t/ctype_ujis.test:764
INSERT INTO t1 VALUES(0xADD0);
--#
-- source: t/ctype_ujis.test:765
INSERT INTO t1 VALUES(0xADD1);
--#
-- source: t/ctype_ujis.test:766
INSERT INTO t1 VALUES(0xADD2);
--#
-- source: t/ctype_ujis.test:767
INSERT INTO t1 VALUES(0xADD3);
--#
-- source: t/ctype_ujis.test:768
INSERT INTO t1 VALUES(0xADD4);
--#
-- source: t/ctype_ujis.test:769
INSERT INTO t1 VALUES(0xADD5);
