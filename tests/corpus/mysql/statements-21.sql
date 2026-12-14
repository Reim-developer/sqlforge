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
-- source: t/show_check_cs.test:243
insert into t3 values (5,5);
--#
-- source: t/show_check_cs.test:247
delete from t1 where a=3;
--#
-- source: t/show_check_cs.test:248
delete from t2 where b=3;
--#
-- source: t/show_check_cs.test:254
truncate table t2;
--#
-- source: t/show_check_cs.test:255
truncate table t3;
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
-- source: t/show_check_cs.test:282
create user mysqltest_1@localhost, mysqltest_2@localhost, mysqltest_3@localhost;
--#
-- source: t/show_check_cs.test:283
grant select on `mysqltest`.* to mysqltest_1@localhost;
--#
-- source: t/show_check_cs.test:284
grant usage  on `mysqltest`.* to mysqltest_2@localhost;
--#
-- source: t/show_check_cs.test:285
grant drop   on `mysqltest`.* to mysqltest_3@localhost;
--#
-- source: t/show_check_cs.test:330
CREATE TABLE t1(
  field1 text NOT NULL,
  PRIMARY KEY(field1(750))
);
--#
-- source: t/show_check_cs.test:366
DROP DATABASE IF EXISTS mysqltest1;
--#
-- source: t/show_check_cs.test:384
SELECT 1 FROM t1;
--#
-- source: t/show_check_cs.test:385
SELECT 1 FROM t2;
--#
-- source: t/show_check_cs.test:390
SHOW OPEN TABLES FROM mysqltest1;
--#
-- source: t/show_check_cs.test:394
SHOW OPEN TABLES FROM mysqltest1 LIKE 'z%';
--#
-- source: t/show_check_cs.test:398
SHOW OPEN TABLES FROM mysqltest1 LIKE 't1%';
--#
-- source: t/show_check_cs.test:402
SHOW OPEN TABLES FROM mysqltest1 LIKE '%1%';
--#
-- source: t/show_check_cs.test:420
SHOW TABLES FROM non_existing_database;
--#
-- source: t/show_check_cs.test:429
SHOW TABLES FROM no_such_database;
--#
-- source: t/show_check_cs.test:431
SHOW COLUMNS FROM no_such_table;
--#
-- source: t/show_check_cs.test:442
show status like 'slow_queries';
--#
-- source: t/show_check_cs.test:447
select 1 from t1 limit 1;
--#
-- source: t/show_check_cs.test:452
create trigger tr1 before insert on t1 for each row
begin
end;
--#
-- source: t/show_check_cs.test:462
create event e1 on schedule every 1 year starts now()
  ends date_add(now(), interval 5 hour) do
begin
end;
--#
-- source: t/show_check_cs.test:475
show plugins;
--#
-- source: t/show_check_cs.test:476
show columns in t1;
--#
-- source: t/show_check_cs.test:478
show keys in t1;
--#
-- source: t/show_check_cs.test:479
show storage engines;
--#
-- source: t/show_check_cs.test:480
show privileges;
--#
-- source: t/show_check_cs.test:481
show count(*) warnings;
--#
-- source: t/show_check_cs.test:482
show count(*) errors;
--#
-- source: t/show_check_cs.test:484
show status;
--#
-- source: t/show_check_cs.test:485
show processlist;
--#
-- source: t/show_check_cs.test:486
show variables;
--#
-- source: t/show_check_cs.test:488
show collation;
--#
-- source: t/show_check_cs.test:490
show create database test;
--#
-- source: t/show_check_cs.test:493
show binary log status;
--#
-- source: t/show_check_cs.test:495
show create procedure p1;
--#
-- source: t/show_check_cs.test:496
show create function f1;
--#
-- source: t/show_check_cs.test:497
show create trigger tr1;
--#
-- source: t/show_check_cs.test:498
show procedure status;
--#
-- source: t/show_check_cs.test:528
DROP FUNCTION IF EXISTS f1;
--#
-- source: t/show_check_cs.test:535
CREATE TABLE t1(c INT NOT NULL PRIMARY KEY);
--#
-- source: t/show_check_cs.test:537
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW SET @a = 1;
--#
-- source: t/show_check_cs.test:558
SHOW CHARACTER SET LIKE 'utf8mb3';
--#
-- source: t/show_check_cs.test:562
SHOW COLLATION LIKE 'latin1_bin';
--#
-- source: t/show_check_cs.test:572
SHOW DATABASES LIKE 'mysqltest1';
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
-- source: t/show_check_cs.test:627
SHOW TABLES LIKE 't1';
--#
-- source: t/show_check_cs.test:638
SHOW TRIGGERS LIKE 't1';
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
-- source: t/show_check_cs.test:797
SHOW CREATE TABLE mysqltest1.t1;
--#
-- source: t/show_check_cs.test:812
create user mysqltest_4@localhost;
--#
-- source: t/show_check_cs.test:813
grant select on `mysqltest`.`t1` to mysqltest_4@localhost;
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
-- source: t/show_check_cs.test:838
create database `mysqlttest\1`;
--#
-- source: t/show_check_cs.test:839
create table `mysqlttest\1`.`a\b` (a int);
--#
-- source: t/show_check_cs.test:840
show tables from `mysqlttest\1`;
--#
-- source: t/show_check_cs.test:841
show fields from `mysqlttest\1`.`a\b`;
--#
-- source: t/show_check_cs.test:842
show columns from `a\b` from `mysqlttest\1`;
--#
-- source: t/show_check_cs.test:843
show keys from `mysqlttest\1`.`a\b`;
--#
-- source: t/show_check_cs.test:844
drop table `mysqlttest\1`.`a\b`;
--#
-- source: t/show_check_cs.test:845
drop database `mysqlttest\1`;
--#
-- source: t/show_check_cs.test:852
show engine foobar status;
--#
-- source: t/show_check_cs.test:856
show engine foobar mutex;
--#
-- source: t/show_check_cs.test:859
show engine mutex status;
--#
-- source: t/show_check_cs.test:861
show engine csv status;
--#
-- source: t/show_check_cs.test:863
show engine csv mutex;
--#
-- source: t/show_check_cs.test:872
show full tables;
--#
-- source: t/show_check_cs.test:892
show columns from `#mysql50#????????`;
--#
-- source: t/show_check_cs.test:893
call mtr.add_suppression("Can.t find file: '.\\\\test\\\\\\?{8}.frm'");
--#
-- source: t/show_check_cs.test:913
SHOW CREATE TRIGGER t1_bi;
--#
-- source: t/show_check_cs.test:915
CREATE PROCEDURE p1() SHOW CREATE TRIGGER t1_bi;
--#
-- source: t/show_check_cs.test:938
PREPARE stmt1 FROM 'SHOW CREATE TRIGGER t1_bi';
--#
-- source: t/show_check_cs.test:993
DROP EVENT IF EXISTS ev1;
--#
-- source: t/show_check_cs.test:1002
CREATE TABLE t1(c1 CHAR(10));
--#
-- source: t/show_check_cs.test:1023
SHOW CREATE EVENT ev1;
--#
-- source: t/show_check_cs.test:1037
SHOW STORAGE ENGINES;
--#
-- source: t/show_check_cs.test:1045
CREATE USER test_u@localhost;
--#
-- source: t/show_check_cs.test:1046
GRANT PROCESS ON *.* TO test_u@localhost;
--#
-- source: t/show_check_cs.test:1051
SHOW ENGINE MYISAM MUTEX;
--#
-- source: t/show_check_cs.test:1052
SHOW ENGINE MYISAM STATUS;
--#
-- source: t/show_check_cs.test:1058
DROP USER test_u@localhost;
--#
-- source: t/show_check_cs.test:1078
SELECT COUNT(*)=0 FROM INFORMATION_SCHEMA.PROCESSLIST WHERE
  INFO= "KILL QUERY $ID";
--#
-- source: t/show_check_cs.test:1082
SHOW CREATE TABLE non_existent;
--#
-- source: t/show_check_cs.test:1142
ALTER TABLE t1 CHARACTER SET = utf8mb3;
--#
-- source: t/show_check_cs.test:1161
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW SET new.a = 1;
--#
-- source: t/show_check_cs.test:1198
DROP TRIGGER t1_bi;
--#
-- source: t/show_check_cs.test:1219
SHOW PROCESSLIST;
--#
-- source: t/show_check_cs.test:1224
SELECT RELEASE_LOCK('t');
--#
-- source: t/show_check_cs.test:1243
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW BEGIN END;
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
-- source: t/show_check_cs.test:1293
CREATE DATABASE unknown;
--#
-- source: t/show_check_cs.test:1299
SHOW TABLES FROM UNKNOWN;
--#
-- source: t/show_check_cs.test:1309
DROP DATABASE unknown;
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
-- source: t/show_check_cs.test:1368
DESCRIBE t1 f1;
--#
-- source: t/show_check_cs.test:1369
DESCRIBE t1 f2;
--#
-- source: t/show_check_cs.test:1370
SHOW COLUMNS FROM t1 LIKE 'f1';
--#
-- source: t/show_check_cs.test:1371
SHOW COLUMNS FROM t1 LIKE 'f2';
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
-- source: t/show_check_cs_myisam.test:35
alter table t1 MAX_ROWS=200 ROW_FORMAT=dynamic PACK_KEYS=0;
--#
-- source: t/show_check_cs_myisam.test:37
ALTER TABLE t1 AVG_ROW_LENGTH=0 CHECKSUM=0 COMMENT="" MIN_ROWS=0 MAX_ROWS=0 PACK_KEYS=DEFAULT DELAY_KEY_WRITE=0 ROW_FORMAT=default;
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
-- source: t/show_check_cs_myisam.test:100
ALTER TABLE t1 ENGINE=MEMORY;
--#
-- source: t/show_check_cs_myisam.test:113
show variables like "log_queries_not_using_indexes";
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
-- source: t/show_check_cs_myisam.test:141
show variables like 'myisam_recover_options';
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
-- source: t/show_profile.test:10
SET profiling = 1;
--#
-- source: t/show_profile.test:15
SHOW PROFILE FOR QUERY 1;
--#
-- source: t/show_profile.test:16
SHOW PROFILE CPU FOR QUERY 1;
--#
-- source: t/show_profile.test:18
SET profiling = 0;
--#
-- source: t/show_variables.test:3
SHOW GLOBAL VARIABLES WHERE Variable_name LIKE "abc";
--#
-- source: t/show_variables.test:6
SHOW GLOBAL VARIABLES LIKE "abc";
--#
-- source: t/show_variables.test:9
SHOW SESSION VARIABLES WHERE Variable_name LIKE "abc";
--#
-- source: t/show_variables.test:12
SHOW SESSION VARIABLES LIKE "abc";
--#
-- source: t/show_variables.test:15
SHOW VARIABLES WHERE Variable_name LIKE "abc";
--#
-- source: t/show_variables.test:18
SHOW VARIABLES LIKE "abc";
--#
-- source: t/show_variables.test:26
SHOW DATABASES WHERE 0;
--#
-- source: t/show_variables.test:27
SHOW TABLES WHERE 0;
--#
-- source: t/show_variables.test:28
SHOW TRIGGERS WHERE 0;
--#
-- source: t/show_variables.test:29
SHOW EVENTS WHERE 0;
--#
-- source: t/show_variables.test:30
SHOW TABLE STATUS WHERE 0;
--#
-- source: t/show_variables.test:31
SHOW OPEN TABLES WHERE 0;
--#
-- source: t/show_variables.test:32
SHOW COLUMNS FROM t1 WHERE 0;
--#
-- source: t/show_variables.test:33
SHOW KEYS FROM t1 WHERE 0;
--#
-- source: t/show_variables.test:34
SHOW STATUS WHERE 0;
--#
-- source: t/show_variables.test:35
SHOW VARIABLES WHERE 0;
--#
-- source: t/show_variables.test:36
SHOW CHARACTER SET WHERE 0;
--#
-- source: t/show_variables.test:37
SHOW COLLATION WHERE 0;
--#
-- source: t/show_variables.test:38
SHOW PROCEDURE STATUS WHERE 0;
--#
-- source: t/show_variables.test:39
SHOW FUNCTION STATUS WHERE 0;
--#
-- source: t/show_variables.test:46
CREATE TABLE t1(a INTEGER, b INTEGER, c INTEGER, d INTEGER);
--#
-- source: t/show_variables.test:48
PREPARE stmt FROM "SHOW COLUMNS FROM t1";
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
-- source: t/signal.test:110
drop procedure if exists test_invalid;
--#
-- source: t/signal.test:111
drop procedure if exists test_signal_syntax;
--#
-- source: t/signal.test:112
drop function if exists test_signal_func;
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
-- source: t/signal_code.test:8
drop procedure if exists signal_proc;
--#
-- source: t/signal_code.test:9
drop function if exists signal_func;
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
-- source: t/signal_demo1.test:28
drop database if exists demo;
--#
-- source: t/signal_demo1.test:31
create database demo;
--#
-- source: t/signal_demo1.test:33
use demo;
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
-- source: t/signal_demo3.test:8
SET @start_global_value = @@global.max_error_count;
--#
-- source: t/signal_demo3.test:9
SELECT @start_global_value;
--#
-- source: t/signal_demo3.test:10
SET @start_session_value = @@session.max_error_count;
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
-- source: t/signal_sqlmode.test:9
drop procedure if exists p;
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
-- source: t/skip_grants.test:26
DROP PROCEDURE IF EXISTS p2;
--#
-- source: t/skip_grants.test:27
DROP PROCEDURE IF EXISTS p3;
--#
-- source: t/skip_grants.test:31
DROP FUNCTION IF EXISTS f3;
--#
-- source: t/skip_grants.test:55
CREATE DEFINER=a@b TRIGGER ti_ai AFTER INSERT ON t1
  FOR EACH ROW
    SET @b = 1;
--#
-- source: t/skip_grants.test:59
CREATE DEFINER=a@b VIEW v2 AS SELECT * FROM t1;
--#
-- source: t/skip_grants.test:61
CREATE DEFINER=a@b PROCEDURE p2()
  SELECT 2;
--#
-- source: t/skip_grants.test:64
CREATE DEFINER=a@b FUNCTION f2() RETURNS INT
  RETURN 2;
--#
-- source: t/skip_grants.test:69
CREATE DEFINER=a@'' TRIGGER ti_bu BEFORE UPDATE ON t1
  FOR EACH ROW
    SET @c = 1;
--#
-- source: t/skip_grants.test:73
CREATE DEFINER=a@'' VIEW v3 AS SELECT * FROM t1;
--#
-- source: t/skip_grants.test:75
CREATE DEFINER=a@'' PROCEDURE p3()
  SELECT 3;
--#
-- source: t/skip_grants.test:78
CREATE DEFINER=a@'' FUNCTION f3() RETURNS INT
  RETURN 3;
--#
-- source: t/skip_grants.test:85
SHOW CREATE PROCEDURE p3;
--#
-- source: t/skip_grants.test:87
SHOW CREATE FUNCTION f3;
--#
-- source: t/skip_grants.test:92
DROP TRIGGER ti_ai;
--#
-- source: t/skip_grants.test:93
DROP TRIGGER ti_bu;
--#
-- source: t/skip_grants.test:102
DROP PROCEDURE p2;
--#
-- source: t/skip_grants.test:103
DROP PROCEDURE p3;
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
-- source: t/skip_grants_flush.test:14
ALTER USER u1@localhost IDENTIFIED BY 'pass1';
--#
-- source: t/skip_log_bin.test:24
set @@session.binlog_format='row';
--#
-- source: t/skip_name_resolve.test:7
CREATE USER mysqltest_1@'127.0.0.1/255.255.255.255';
--#
-- source: t/skip_name_resolve.test:8
GRANT ALL ON test.* TO mysqltest_1@'127.0.0.1/255.255.255.255';
--#
-- source: t/skip_name_resolve.test:9
SHOW GRANTS FOR mysqltest_1@'127.0.0.1/255.255.255.255';
--#
-- source: t/skip_name_resolve.test:10
REVOKE ALL ON test.* FROM mysqltest_1@'127.0.0.1/255.255.255.255';
--#
-- source: t/skip_name_resolve.test:11
DROP USER mysqltest_1@'127.0.0.1/255.255.255.255';
--#
-- source: t/skip_name_resolve.test:42
SHOW VARIABLES LIKE 'skip_name_resolve';
--#
-- source: t/skip_name_resolve.test:43
SHOW GLOBAL VARIABLES LIKE 'skip_name_resolve';
--#
-- source: t/skip_name_resolve.test:44
SHOW SESSION VARIABLES LIKE 'skip_name_resolve';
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
-- source: t/skip_name_resolve.test:52
SET @@skip_name_resolve=0;
--#
-- source: t/skip_name_resolve.test:54
SET @@LOCAL.skip_name_resolve=0;
--#
-- source: t/skip_name_resolve.test:65
CREATE USER b20438524@'%' IDENTIFIED BY 'pwd';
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
-- source: t/skip_records_in_range.test:109
SET SESSION explain_json_format_version = DEFAULT;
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
-- source: t/skip_records_in_range.test:138
SET SESSION DEBUG="-d,crash_records_in_range";
--#
-- source: t/skip_records_in_range.test:147
CREATE TABLE t1 (c1 INT, UNIQUE KEY (c1));
--#
-- source: t/skip_records_in_range.test:151
set debug='+d,crash_records_in_range';
--#
-- source: t/skip_records_in_range.test:153
EXPLAIN SELECT * FROM t1 FORCE INDEX(c1) WHERE c1 IS NULL;
--#
-- source: t/skip_records_in_range.test:155
set debug='-d,crash_records_in_range';
--#
-- source: t/skip_records_in_range.test:163
SET @save_eq_range_index_dive_limit=@@SESSION.eq_range_index_dive_limit;
--#
-- source: t/skip_records_in_range.test:164
SET SESSION eq_range_index_dive_limit=3;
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
-- source: t/skip_records_in_range.test:188
ALTER TABLE t1 DROP INDEX c1, ADD UNIQUE INDEX c1u(c1);
--#
-- source: t/skip_records_in_range.test:191
EXPLAIN SELECT * FROM t1 WHERE c1 IS NULL OR c1 IN (1, 2, 3, 4);
--#
-- source: t/skip_records_in_range.test:194
SET SESSION eq_range_index_dive_limit=@save_eq_range_index_dive_limit;
--#
-- source: t/skip_records_in_range.test:201
SET SESSION eq_range_index_dive_limit=2;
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
-- source: t/skip_records_in_range.test:228
SET SESSION eq_range_index_dive_limit=1;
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
-- source: t/skip_records_in_range.test:243
ALTER TABLE t1 DROP INDEX i1, ADD INDEX i2 USING BTREE (c1);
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
-- source: t/skip_scan_hypergraph.test:49
SET OPTIMIZER_SWITCH = default;
--#
-- source: t/slow_log.test:38
SET @save_sqlf=@@global.slow_query_log_file;
--#
-- source: t/slow_log.test:43
SET timestamp=10;
--#
-- source: t/slow_log.test:88
SET @main_thd_id=CONNECTION_ID();
--#
-- source: t/slow_log.test:109
SELECT @@log_output,@@slow_query_log,@@long_query_time;
--#
-- source: t/slow_log.test:176
SELECT "con1 is still here.";
--#
-- source: t/slow_log.test:215
SET @save_sql=@@global.slow_query_log;
--#
-- source: t/slow_log.test:216
SET @save_lo=@@global.log_output;
--#
-- source: t/slow_log.test:217
SET @save_lqt=@@session.long_query_time;
--#
-- source: t/slow_log.test:223
SET @@session.long_query_time=0;
--#
-- source: t/slow_log.test:227
SET @my_start=CURRENT_TIMESTAMP(6);
--#
-- source: t/slow_log.test:231
CREATE USER 'duplicate_user'@'%' IDENTIFIED BY 'mypassword';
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
-- source: t/slow_log.test:277
SET @@session.long_query_time=@save_lqt;
--#
-- source: t/slow_log.test:279
DROP USER 'duplicate_user'@'%';
--#
-- source: t/slow_log_extra-big.test:17
SET @my_slow_logname = @@global.slow_query_log_file;
--#
-- source: t/slow_log_extra-big.test:18
SET @my_lqt = @@global.long_query_time;
--#
-- source: t/slow_log_extra-big.test:27
SET SESSION long_query_time = 20;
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
-- source: t/slow_log_extra.test:123
SET long_query_time=0;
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
-- source: t/sort_buffer_size_functionality.test:60
SET @@local.sort_buffer_size=9999999;
--#
-- source: t/sort_buffer_size_functionality.test:62
SET @@session.sort_buffer_size=9999999;
--#
-- source: t/sort_buffer_size_functionality.test:66
SET @@local.sort_buffer_size=DEFAULT;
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
-- source: t/sort_buffer_size_functionality.test:124
SET @@session.sort_buffer_size=32767;
--#
-- source: t/sort_buffer_size_functionality.test:128
select @@session.sort_buffer_size;
--#
-- source: t/sort_buffer_size_functionality.test:132
SET @@session.sort_buffer_size=-1;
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
-- source: t/sort_buffer_size_functionality.test:174
set @Sort_merge_passes = (select variable_value from performance_schema.session_status where variable_name ='Sort_merge_passes');
--#
-- source: t/sort_buffer_size_functionality.test:175
set @Sort_rows = (select variable_value from performance_schema.session_status where variable_name ='Sort_rows');
--#
-- source: t/sort_buffer_size_functionality.test:176
set @Sort_scan = (select variable_value from performance_schema.session_status where variable_name ='Sort_scan');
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
-- source: t/sp-big.test:6
drop procedure if exists test.longprocedure;
--#
-- source: t/sp-bugs.test:9
USE testdb;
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
--#
-- source: t/sp-bugs.test:362
CREATE FUNCTION fn1() RETURNS TINYINT
BEGIN
SET  @x=floor('1a');
RETURN 1;
END|
delimiter ;|
SELECT fn1();
DROP FUNCTION fn1;
SET sql_mode= default;

--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

CREATE FUNCTION crc(_text TEXT) RETURNS BIGINT(20) UNSIGNED DETERMINISTIC
  RETURN CONV(LEFT(SHA2(_text, 0),16),16,10);

CREATE TABLE t1 (
  id bigint(20) UNSIGNED NOT NULL
);

INSERT INTO t1 (id) VALUES (crc('photos'));
INSERT INTO t1 (id) VALUES (crc('photos1'));

ALTER TABLE t1 ADD INDEX idx (id);

SELECT * FROM t1 FORCE INDEX (idx) WHERE (id = crc('photos')) AND TRUE;
SELECT * FROM t1 IGNORE INDEX (idx) WHERE (id = crc('photos')) AND TRUE;

DROP FUNCTION crc;
DROP TABLE t1;

--echo 

CREATE TABLE t1(a INTEGER, b INTEGER);

DELIMITER;
--#
-- source: t/sp-bugs.test:521
CREATE FUNCTION func1() RETURNS INT
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION RETURN NULL;
  SELECT * INTO @a FROM fake_table;
RETURN 1;
END|

CREATE FUNCTION func2() RETURNS INT
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION RETURN NULL;
  SELECT * INTO @a FROM fake_db.fake_table;
RETURN 1;
END|
DELIMITER ;|

SELECT func1();
--echo 
--echo 
SELECT func2();

DROP FUNCTION func1;
DROP FUNCTION func2;


--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
DELIMITER $;
CREATE PROCEDURE p()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION BEGIN END;

  SET @x = 0;
  WHILE @x < 2 DO
    CASE((SELECT q > 1)) WHEN 1 THEN SELECT 1; END CASE;
    SET @x = @x + 1;
  END WHILE;
END$
DELIMITER ;$

--echo 
--echo 
CALL p();
DROP PROCEDURE p;
--#
-- source: t/sp-code.test:9
drop procedure if exists code_sample;
--#
-- source: t/sp-code.test:12
create procedure `empty`()
begin
end;
--#
-- source: t/sp-code.test:15
show procedure code `empty`;
--#
-- source: t/sp-code.test:16
drop procedure `empty`;
--#
-- source: t/sp-code.test:18
create function almost_empty()
    returns int
  return 0;
--#
-- source: t/sp-code.test:21
show function code almost_empty;
--#
-- source: t/sp-code.test:22
drop function almost_empty;
--#
-- source: t/sp-code.test:25
create procedure code_sample(x int, out err int, out nulls int)
begin
  declare count int default 0;

  set nulls = 0;
  begin
    declare c cursor for select name from t1;
    declare exit handler for not found close c;

    open c;
    loop
      begin
        declare n varchar(20);
        declare continue handler for sqlexception set err=1;

        fetch c into n;
        if isnull(n) then
          set nulls = nulls + 1;
	else
          set count = count + 1;
          update t2 set idx = count where name=n;
        end if;
      end;
    end loop;
  end;
  select t.name, t.idx from t2 t order by idx asc;
end//
delimiter ;//
show procedure code code_sample;
drop procedure code_sample;













--disable_warnings
drop procedure if exists sudoku_solve;
--enable_warnings

delimiter;
--#
-- source: t/sp-code.test:73
create procedure sudoku_solve(p_naive boolean, p_all boolean)
  deterministic
  modifies sql data
begin
  drop temporary table if exists sudoku_work, sudoku_schedule;

  create temporary table sudoku_work
  (
    `row` smallint not null,
    col smallint not null,
    dig smallint not null,
    cnt smallint,
    key using btree (cnt),
    key using btree (`row`),
    key using btree (col),
    unique key using hash (`row`,col)
  );

  create temporary table sudoku_schedule
  (
    idx int not null auto_increment primary key,
    `row` smallint not null,
    col smallint not null
  );

  call sudoku_init();

  if p_naive then
    update sudoku_work set cnt = 0 where dig = 0;
  else
    call sudoku_count();
  end if;
  insert into sudoku_schedule (`row`,col)
    select `row`,col from sudoku_work where cnt is not null order by cnt desc;

  begin
    declare v_scounter bigint default 0;
    declare v_i smallint default 1;
    declare v_dig smallint;
    declare v_schedmax smallint;

    select count(*) into v_schedmax from sudoku_schedule;

   more: 
    loop
    begin
      declare v_tcounter bigint default 0;

     sched:
      while v_i <= v_schedmax do
      begin
        declare v_row, v_col smallint;

        select `row`,col into v_row,v_col from sudoku_schedule where v_i = idx;

        select dig into v_dig from sudoku_work
          where v_row = `row` and v_col = col;

        case v_dig
        when 0 then
          set v_dig = 1;
          update sudoku_work set dig = 1
            where v_row = `row` and v_col = col;
        when 9 then
          if v_i > 0 then
            update sudoku_work set dig = 0
              where v_row = `row` and v_col = col;
            set v_i = v_i - 1;
            iterate sched;
          else
            select v_scounter as 'Solutions';
            leave more;
          end if;
        else
          set v_dig = v_dig + 1;
          update sudoku_work set dig = v_dig
            where v_row = `row` and v_col = col;
        end case;

        set v_tcounter = v_tcounter + 1;
        if not sudoku_digit_ok(v_row, v_col, v_dig) then
          iterate sched;
        end if;
        set v_i = v_i + 1;
      end;
      end while sched;

      select dig from sudoku_work;
      select v_tcounter as 'Tests';
      set v_scounter = v_scounter + 1;

      if p_all and v_i > 0 then
        set v_i = v_i - 1;
      else
        leave more;
      end if;
    end;
    end loop more;
  end;

  drop temporary table sudoku_work, sudoku_schedule;
end//
delimiter ;//














show procedure code sudoku_solve;

drop procedure sudoku_solve;








--disable_warnings
DROP PROCEDURE IF EXISTS proc_19194_simple;
DROP PROCEDURE IF EXISTS proc_19194_searched;
DROP PROCEDURE IF EXISTS proc_19194_nested_1;
DROP PROCEDURE IF EXISTS proc_19194_nested_2;
DROP PROCEDURE IF EXISTS proc_19194_nested_3;
DROP PROCEDURE IF EXISTS proc_19194_nested_4;
--enable_warnings

delimiter |;

CREATE PROCEDURE proc_19194_simple(i int)
BEGIN
  DECLARE str CHAR(10);

  CASE i
    WHEN 1 THEN SET str="1";
    WHEN 2 THEN SET str="2";
    WHEN 3 THEN SET str="3";
    ELSE SET str="unknown";
  END CASE;

  SELECT str;
END|

CREATE PROCEDURE proc_19194_searched(i int)
BEGIN
  DECLARE str CHAR(10);

  CASE
    WHEN i=1 THEN SET str="1";
    WHEN i=2 THEN SET str="2";
    WHEN i=3 THEN SET str="3";
    ELSE SET str="unknown";
  END CASE;

  SELECT str;
END|


CREATE PROCEDURE proc_19194_nested_1(i int, j int)
BEGIN
  DECLARE str_i CHAR(10);
  DECLARE str_j CHAR(10);

  CASE i
    WHEN 10 THEN SET str_i="10";
    WHEN 20 THEN
    BEGIN
      set str_i="20";
      CASE
        WHEN j=1 THEN SET str_j="1";
        WHEN j=2 THEN SET str_j="2";
        WHEN j=3 THEN SET str_j="3";
      ELSE SET str_j="unknown";
      END CASE;
      select "i was 20";
    END;
    WHEN 30 THEN SET str_i="30";
    WHEN 40 THEN SET str_i="40";
    ELSE SET str_i="unknown";
  END CASE;

  SELECT str_i, str_j;
END|


CREATE PROCEDURE proc_19194_nested_2(i int, j int)
BEGIN
  DECLARE str_i CHAR(10);
  DECLARE str_j CHAR(10);

  CASE
    WHEN i=10 THEN SET str_i="10";
    WHEN i=20 THEN
    BEGIN
      set str_i="20";
      CASE j
        WHEN 1 THEN SET str_j="1";
        WHEN 2 THEN SET str_j="2";
        WHEN 3 THEN SET str_j="3";
      ELSE SET str_j="unknown";
      END CASE;
      select "i was 20";
    END;
    WHEN i=30 THEN SET str_i="30";
    WHEN i=40 THEN SET str_i="40";
    ELSE SET str_i="unknown";
  END CASE;

  SELECT str_i, str_j;
END|


CREATE PROCEDURE proc_19194_nested_3(i int, j int)
BEGIN
  DECLARE str_i CHAR(10);
  DECLARE str_j CHAR(10);

  CASE i
    WHEN 10 THEN SET str_i="10";
    WHEN 20 THEN
    BEGIN
      set str_i="20";
      CASE j
        WHEN 1 THEN SET str_j="1";
        WHEN 2 THEN SET str_j="2";
        WHEN 3 THEN SET str_j="3";
      ELSE SET str_j="unknown";
      END CASE;
      select "i was 20";
    END;
    WHEN 30 THEN SET str_i="30";
    WHEN 40 THEN SET str_i="40";
    ELSE SET str_i="unknown";
  END CASE;

  SELECT str_i, str_j;
END|


CREATE PROCEDURE proc_19194_nested_4(i int, j int)
BEGIN
  DECLARE str_i CHAR(10);
  DECLARE str_j CHAR(10);

  CASE
    WHEN i=10 THEN SET str_i="10";
    WHEN i=20 THEN
    BEGIN
      set str_i="20";
      CASE
        WHEN j=1 THEN SET str_j="1";
        WHEN j=2 THEN SET str_j="2";
        WHEN j=3 THEN SET str_j="3";
      ELSE SET str_j="unknown";
      END CASE;
      select "i was 20";
    END;
    WHEN i=30 THEN SET str_i="30";
    WHEN i=40 THEN SET str_i="40";
    ELSE SET str_i="unknown";
  END CASE;

  SELECT str_i, str_j;
END|

delimiter ;|

SHOW PROCEDURE CODE proc_19194_simple;
SHOW PROCEDURE CODE proc_19194_searched;
SHOW PROCEDURE CODE proc_19194_nested_1;
SHOW PROCEDURE CODE proc_19194_nested_2;
SHOW PROCEDURE CODE proc_19194_nested_3;
SHOW PROCEDURE CODE proc_19194_nested_4;

CALL proc_19194_nested_1(10, 1);













CALL proc_19194_nested_1(25, 1);

CALL proc_19194_nested_1(20, 1);
CALL proc_19194_nested_1(20, 2);
CALL proc_19194_nested_1(20, 3);
CALL proc_19194_nested_1(20, 4);
CALL proc_19194_nested_1(30, 1);
CALL proc_19194_nested_1(40, 1);
CALL proc_19194_nested_1(0, 0);

CALL proc_19194_nested_2(10, 1);











CALL proc_19194_nested_2(25, 1);

CALL proc_19194_nested_2(20, 1);
CALL proc_19194_nested_2(20, 2);
CALL proc_19194_nested_2(20, 3);
CALL proc_19194_nested_2(20, 4);
CALL proc_19194_nested_2(30, 1);
CALL proc_19194_nested_2(40, 1);
CALL proc_19194_nested_2(0, 0);

CALL proc_19194_nested_3(10, 1);
CALL proc_19194_nested_3(25, 1);
CALL proc_19194_nested_3(20, 1);
CALL proc_19194_nested_3(20, 2);
CALL proc_19194_nested_3(20, 3);
CALL proc_19194_nested_3(20, 4);
CALL proc_19194_nested_3(30, 1);
CALL proc_19194_nested_3(40, 1);
CALL proc_19194_nested_3(0, 0);

CALL proc_19194_nested_4(10, 1);
CALL proc_19194_nested_4(25, 1);
CALL proc_19194_nested_4(20, 1);
CALL proc_19194_nested_4(20, 2);
CALL proc_19194_nested_4(20, 3);
CALL proc_19194_nested_4(20, 4);
CALL proc_19194_nested_4(30, 1);
CALL proc_19194_nested_4(40, 1);
CALL proc_19194_nested_4(0, 0);

DROP PROCEDURE proc_19194_simple;
DROP PROCEDURE proc_19194_searched;
DROP PROCEDURE proc_19194_nested_1;
DROP PROCEDURE proc_19194_nested_2;
DROP PROCEDURE proc_19194_nested_3;
DROP PROCEDURE proc_19194_nested_4;










--disable_warnings
DROP PROCEDURE IF EXISTS p1;
--enable_warnings

CREATE PROCEDURE p1() CREATE INDEX idx ON t1 (c1);
SHOW PROCEDURE CODE p1;

DROP PROCEDURE p1;





--disable_warnings
drop table if exists t1;
drop procedure if exists proc_26977_broken;
drop procedure if exists proc_26977_works;
--enable_warnings

create table t1(a int unique);

delimiter;
--#
-- source: t/sp-code.test:462
create procedure proc_26977_broken(v int)
begin
  declare i int default 5;

  declare continue handler for sqlexception
  begin
    select 'caught something';
    retry:
    while i > 0 do
      begin
        set i = i - 1;
        select 'looping', i;
      end;
    end while retry;
  end;

  select 'do something';
  insert into t1 values (v);
  select 'do something again';
  insert into t1 values (v);
end//

create procedure proc_26977_works(v int)
begin
  declare i int default 5;

  declare continue handler for sqlexception
  begin
    select 'caught something';
    retry:
    while i > 0 do
      begin
        set i = i - 1;
        select 'looping', i;
      end;
    end while retry;
    select 'optimizer: keep hreturn';
  end;

  select 'do something';
  insert into t1 values (v);
  select 'do something again';
  insert into t1 values (v);
end//
delimiter ;//

show procedure code proc_26977_broken;

show procedure code proc_26977_works;



call proc_26977_broken(1);


call proc_26977_works(2);

drop table t1;
drop procedure proc_26977_broken;
drop procedure proc_26977_works;





--disable_warnings
drop procedure if exists proc_33618_h;
drop procedure if exists proc_33618_c;
--enable_warnings

delimiter;
--#
-- source: t/sp-code.test:534
create procedure proc_33618_h(num int)
begin
  declare count1 int default '0';
  declare vb varchar(30);
  declare last_row int;
        
  while(num>=1) do
    set num=num-1;
    begin
      declare cur1 cursor for select `a` from t_33618;
      declare continue handler for not found set last_row = 1;
      set last_row:=0;
      open cur1;
      rep1:
      repeat
        begin
          declare exit handler for 1062 begin end;
          fetch cur1 into vb;
          if (last_row = 1) then
            
            leave rep1;
          end if;
        end;
        until last_row=1
      end repeat;
      close cur1;
    end;
  end while;
end//

create procedure proc_33618_c(num int)
begin
  declare count1 int default '0';
  declare vb varchar(30);
  declare last_row int;
        
  while(num>=1) do
    set num=num-1;
    begin
      declare cur1 cursor for select `a` from t_33618;
      declare continue handler for not found set last_row = 1;
      set last_row:=0;
      open cur1;
      rep1:
      repeat
        begin
          declare cur2 cursor for select `b` from t_33618;
          fetch cur1 into vb;
          if (last_row = 1) then
            
            leave rep1;
          end if;
        end;
        until last_row=1
      end repeat;
      close cur1;
    end;
  end while;
end//
delimiter ;//

show procedure code proc_33618_h;
show procedure code proc_33618_c;

drop procedure proc_33618_h;
drop procedure proc_33618_c;






--disable_warnings
drop procedure if exists p_20906_a;
drop procedure if exists p_20906_b;
--enable_warnings

create procedure p_20906_a() SET @a=@a+1, @b=@b+1;
show procedure code p_20906_a;

set @a=1;
set @b=1;

call p_20906_a();
select @a, @b;

create procedure p_20906_b() SET @a=@a+1, @b=@b+1, @c=@c+1;
show procedure code p_20906_b;

set @a=1;
set @b=1;
set @c=1;

call p_20906_b();
select @a, @b, @c;

drop procedure p_20906_a;
drop procedure p_20906_b;

--echo End of 5.0 tests.





DELIMITER;
--#
-- source: t/sp-code.test:640
CREATE PROCEDURE p1() 
BEGIN 
  DECLARE dummy int default 0;

  CASE 12 
    WHEN 12 
    THEN SET dummy = 0;
  END CASE;
END//
DELIMITER ;//
SHOW PROCEDURE CODE p1;
DROP PROCEDURE p1;

--echo 
--echo 
--echo 

--echo
--echo 
--echo

CREATE TABLE t1(a INT);
INSERT INTO t1 VALUES (1), (2), (3);

delimiter |;

CREATE PROCEDURE p1()
BEGIN
  DECLARE c CURSOR FOR SELECT a FROM t1;

  OPEN c;
  
  BEGIN
    DECLARE v INT;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
      GET DIAGNOSTICS @n = NUMBER;
      GET DIAGNOSTICS CONDITION @n @err_no = MYSQL_ERRNO, @err_txt = MESSAGE_TEXT;
      SELECT "Warning found!";
      SELECT @err_no, @err_txt;
    END;

    DECLARE EXIT HANDLER FOR NOT FOUND
    BEGIN
      GET DIAGNOSTICS @n = NUMBER;
      GET DIAGNOSTICS CONDITION @n @err_no = MYSQL_ERRNO, @err_txt = MESSAGE_TEXT;
      SELECT "End of Result Set found!";
      SELECT @err_no, @err_txt;
    END;

    WHILE TRUE DO
      FETCH c INTO v;
    END WHILE;
  END;

  CLOSE c;

  SELECT a INTO @foo FROM t1 LIMIT 1; 
END|

delimiter ;|

SET SESSION debug="+d,bug23032_emit_warning";
CALL p1();
SET SESSION debug="-d,bug23032_emit_warning";

DROP PROCEDURE p1;
DROP TABLE t1;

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


SHOW FUNCTION CODE testf_bug11763507;
SHOW FUNCTION CODE TESTF_bug11763507;


SHOW PROCEDURE CODE testp_bug11763507;
SHOW PROCEDURE CODE TESTP_bug11763507;

DROP PROCEDURE testp_bug11763507;
DROP FUNCTION testf_bug11763507;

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

CREATE TABLE t1(a INT);
INSERT INTO t1 VALUES (10);

CREATE TEMPORARY TABLE t2(a INT);
INSERT INTO t2 VALUES (20);

CREATE VIEW t3 AS SELECT 30;

delimiter |;

CREATE FUNCTION f() RETURNS INT
  RETURN 1|

CREATE PROCEDURE p1()
BEGIN

  

  DECLARE x1 INT DEFAULT (SELECT 1 + 2);
  DECLARE x2 INT DEFAULT (SELECT * FROM (SELECT 1 + 2) t1);
  DECLARE x3 INT DEFAULT (SELECT * FROM t1);
  DECLARE x4 INT DEFAULT (SELECT * FROM t2);
  DECLARE x5 INT DEFAULT (SELECT * FROM t3);
  DECLARE x6 INT DEFAULT (SELECT f());

  

  DECLARE c1 CURSOR FOR SELECT (1 + 2) FROM dual;
  DECLARE c2 CURSOR FOR SELECT * FROM (SELECT 1 + 2) t1;
  DECLARE c3 CURSOR FOR SELECT * FROM t1;
  DECLARE c4 CURSOR FOR SELECT * FROM t2;
  DECLARE c5 CURSOR FOR SELECT * FROM t3;
  DECLARE c6 CURSOR FOR SELECT f();

  

  IF (SELECT 1 + 2) THEN
    SET @dummy = 1;
  END IF;

  IF (SELECT * FROM (SELECT 1 + 2) t1) THEN
    SET @dummy = 1;
  END IF;

  IF (SELECT * FROM t1) THEN
    SET @dummy = 1;
  END IF;

  IF (SELECT * FROM t2) THEN
    SET @dummy = 1;
  END IF;

  IF (SELECT * FROM t3) THEN
    SET @dummy = 1;
  END IF;

  IF (SELECT f()) THEN
    SET @dummy = 1;
  END IF;

  

  SET x1 = (SELECT 1 + 2);
  SET x1 = (SELECT * FROM (SELECT 1 + 2) t1);
  SET x1 = (SELECT * FROM t1);
  SET x1 = (SELECT * FROM t2);
  SET x1 = (SELECT * FROM t3);
  SET x1 = (SELECT f());

  

  CASE
    WHEN (SELECT 1 + 2) = 1                     THEN SET @dummy = 1;
    WHEN (SELECT * FROM (SELECT 1 + 2) t1) = 2  THEN SET @dummy = 1;
    WHEN (SELECT * FROM t1) = 3                 THEN SET @dummy = 1;
    WHEN (SELECT * FROM t2) = 3                 THEN SET @dummy = 1;
    WHEN (SELECT * FROM t3) = 3                 THEN SET @dummy = 1;
    WHEN (SELECT f()) = 3                       THEN SET @dummy = 1;
  END CASE;

  CASE (SELECT 1 + 2)
    WHEN 1 THEN SET @dummy = 1;
    ELSE SET @dummy = 1;
  END CASE;

  CASE (SELECT * FROM (SELECT 1 + 2) t1)
    WHEN 1 THEN SET @dummy = 1;
    ELSE SET @dummy = 1;
  END CASE;

  CASE (SELECT * FROM t1)
    WHEN 1 THEN SET @dummy = 1;
    ELSE SET @dummy = 1;
  END CASE;

  CASE (SELECT * FROM t2)
    WHEN 1 THEN SET @dummy = 1;
    ELSE SET @dummy = 1;
  END CASE;

  CASE (SELECT * FROM t3)
    WHEN 1 THEN SET @dummy = 1;
    ELSE SET @dummy = 1;
  END CASE;

  CASE (SELECT f())
    WHEN 1 THEN SET @dummy = 1;
    ELSE SET @dummy = 1;
  END CASE;

  

  WHILE (SELECT 1 - 1) DO
    SET @dummy = 1;
  END WHILE;

  WHILE (SELECT * FROM (SELECT 1 - 1) t1) DO
    SET @dummy = 1;
  END WHILE;

  WHILE (SELECT * FROM t1) - 10 DO
    SET @dummy = 1;
  END WHILE;

  WHILE (SELECT * FROM t2) - 10 DO
    SET @dummy = 1;
  END WHILE;

  WHILE (SELECT * FROM t3) - 10 DO
    SET @dummy = 1;
  END WHILE;

  WHILE (SELECT f()) - 1 DO
    SET @dummy = 1;
  END WHILE;

  

  REPEAT
    SET @dummy = 1;
  UNTIL (SELECT 1 - 1) END REPEAT;

  REPEAT
    SET @dummy = 1;
  UNTIL (SELECT * FROM (SELECT 1 - 1) t1) END REPEAT;

  REPEAT
    SET @dummy = 1;
  UNTIL (SELECT * FROM t1) - 10 END REPEAT;

  REPEAT
    SET @dummy = 1;
  UNTIL (SELECT * FROM t2) - 10 END REPEAT;

  REPEAT
    SET @dummy = 1;
  UNTIL (SELECT * FROM t3) - 10 END REPEAT;
  
  REPEAT
    SET @dummy = 1;
  UNTIL (SELECT f()) - 1 END REPEAT;
END|

CREATE FUNCTION f1() RETURNS INT
  RETURN (SELECT 1 + 2)|

CREATE FUNCTION f2() RETURNS INT
  RETURN (SELECT * FROM (SELECT 1 + 2) t1)|

CREATE FUNCTION f3() RETURNS INT
  RETURN (SELECT * FROM t1)|

CREATE FUNCTION f4() RETURNS INT
  RETURN (SELECT * FROM t2)|

CREATE FUNCTION f5() RETURNS INT
  RETURN (SELECT * FROM t3)|

CREATE FUNCTION f6() RETURNS INT
  RETURN f()|

delimiter ;|

--echo
SHOW PROCEDURE CODE p1;
--echo
SHOW FUNCTION CODE f1;
SHOW FUNCTION CODE f2;
SHOW FUNCTION CODE f3;
SHOW FUNCTION CODE f4;
SHOW FUNCTION CODE f5;
SHOW FUNCTION CODE f6;
--echo

DROP FUNCTION f;

DROP PROCEDURE p1;
DROP FUNCTION f1;
DROP FUNCTION f2;
DROP FUNCTION f3;
DROP FUNCTION f4;
DROP FUNCTION f5;
DROP FUNCTION f6;

DROP TABLE t1;
DROP TEMPORARY TABLE t2;
DROP VIEW t3;

--echo
--echo 
--echo 

DELIMITER |;

CREATE PROCEDURE p11_many_handlers ()
BEGIN
  DECLARE CONTINUE HANDLER FOR 1050             SELECT "1050 for 401a, please";
  DECLARE EXIT     HANDLER FOR NOT FOUND        SELECT "a place not found";
  DECLARE CONTINUE HANDLER FOR SQLWARNING       SELECT "a warn place";
  DECLARE EXIT     HANDLER FOR SQLEXCEPTION     SELECT "an exceptional place";
  DECLARE CONTINUE HANDLER FOR SQLSTATE '01000' SELECT "state of the nation";
  BEGIN
    DECLARE EXIT   HANDLER FOR NOT FOUND, 1,2   SELECT "multi multi";
  END;
END|

DELIMITER ;|

SHOW PROCEDURE CODE p11_many_handlers;
DROP PROCEDURE p11_many_handlers;
--#
-- source: t/sp-destruct.test:16
RENAME TABLE mysql.procs_priv TO mysql.procs_priv_backup;
--#
-- source: t/sp-destruct.test:25
RENAME TABLE mysql.procs_priv_backup TO mysql.procs_priv;
--#
-- source: t/sp-dynamic.test:4
drop procedure if exists p1|
drop procedure if exists p2|
--enable_warnings







create procedure p1()
begin
  prepare stmt from "select 1";
  execute stmt;
  execute stmt;
  execute stmt;
  deallocate prepare stmt;
end|
call p1()|
call p1()|
call p1()|
drop procedure p1|




create procedure p1()
begin
  execute stmt;
end|
prepare stmt from "call p1()"|

set @SAVE_SP_RECURSION_LEVELS=@@max_sp_recursion_depth|
set @@max_sp_recursion_depth=100|
--error ER_PS_NO_RECURSION
execute stmt|
--error ER_PS_NO_RECURSION
execute stmt|
--error ER_PS_NO_RECURSION
execute stmt|
--error ER_PS_NO_RECURSION 
call p1()|
--error ER_PS_NO_RECURSION 
call p1()|
--error ER_PS_NO_RECURSION
call p1()|
set @@max_sp_recursion_depth=@SAVE_SP_RECURSION_LEVELS|
--error ER_SP_RECURSION_LIMIT 
call p1()|
--error ER_SP_RECURSION_LIMIT
call p1()|
--error ER_SP_RECURSION_LIMIT
call p1()|

drop procedure p1|






create procedure p1()
begin
  prepare stmt from "create procedure p2() begin select 1; end";
  execute stmt;
  deallocate prepare stmt;
end|
--error ER_UNSUPPORTED_PS
call p1()|
--error ER_UNSUPPORTED_PS
call p1()|
drop procedure p1|
create procedure p1()
begin
  prepare stmt from "drop procedure p2";
  execute stmt;
  deallocate prepare stmt;
end|
--error ER_UNSUPPORTED_PS
call p1()|
--error ER_UNSUPPORTED_PS
call p1()|
drop procedure p1|




create procedure p1()
begin
  prepare stmt_drop from "drop table if exists t1";
  execute stmt_drop;
  prepare stmt from "create table t1 (a int)";
  execute stmt;
  insert into t1 (a) values (1);
  select * from t1;
  prepare stmt_alter from "alter table t1 add (b int)";
  execute stmt_alter;
  insert into t1 (a,b) values (2,1);
  deallocate prepare stmt_alter;
  deallocate prepare stmt;
  deallocate prepare stmt_drop;
end|
call p1()|
call p1()|
drop procedure p1|



create procedure p1()
begin
  set @tab_name=concat("tab_", replace(curdate(), '-', '_'));
  set @drop_sql=concat("drop table if exists ", @tab_name);
  set @create_sql=concat("create table ", @tab_name, " (a int)");
  set @insert_sql=concat("insert into ", @tab_name, " values (1), (2), (3)");
  set @select_sql=concat("select * from ", @tab_name); 
  select @tab_name;
  select @drop_sql;
  select @create_sql;
  select @insert_sql;
  select @select_sql;
  prepare stmt_drop from @drop_sql;
  execute stmt_drop;
  prepare stmt from @create_sql;
  execute stmt;
  prepare stmt from @insert_sql;
  execute stmt;
  prepare stmt from @select_sql;
  execute stmt;
  execute stmt_drop;
  deallocate prepare stmt;
  deallocate prepare stmt_drop;
end|
--disable_result_log
call p1()|
call p1()|
--enable_result_log
drop procedure p1|




create procedure p1()
begin
  prepare stmt_drop from "drop table if exists t1";
  execute stmt_drop;
  prepare stmt from "create table t1 (a int)";
  execute stmt;
  deallocate prepare stmt;
  deallocate prepare stmt_drop;
end|
--disable_warnings
drop function if exists f1|
--enable_warnings
create function f1(a int) returns int
begin
  call p1();
  return 1;
end|






--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG 
select f1(0)|
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG 
select f1(f1(0))|
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG 
select f1(f1(f1(0)))|
drop function f1|
drop procedure p1|



create procedure p1()
begin
  drop table if exists t1;
  create table t1 (id integer not null primary key,
                   name varchar(20) not null);
  insert into t1 (id, name) values (1, 'aaa'), (2, 'bbb'), (3, 'ccc');
  prepare stmt from "select name from t1";
  execute stmt;
  select name from t1;
  execute stmt;
  prepare stmt from
    "select name from t1 where name=(select name from t1 where id=2)";
  execute stmt;
  select name from t1 where name=(select name from t1 where id=2);
  execute stmt;
end|
call p1()|
call p1()|
drop procedure p1|



prepare stmt from "select * from t1"|
create procedure p1()
begin
  execute stmt;
  deallocate prepare stmt;
end|
call p1()|
--error ER_UNKNOWN_STMT_HANDLER
call p1()|
drop procedure p1|






SET sql_mode = 'NO_ENGINE_SUBSTITUTION'|
create procedure p1()
begin
  declare a char(10);
  set a="sp-variable";
  set @a="mysql-variable";
  prepare stmt from "select 'dynamic sql:', @a, a";
  execute stmt;
end|
--error ER_BAD_FIELD_ERROR 
call p1()|
--error ER_BAD_FIELD_ERROR
call p1()|
drop procedure p1|
SET sql_mode = default|



create procedure p1()
begin
  prepare stmt from 'select ? as a';
  execute stmt using @a;
end|
set @a=1|
call p1()|
call p1()|
drop procedure p1|



drop table if exists t1|
drop table if exists t2|
create table t1 (id integer primary key auto_increment,
                 stmt_text char(35), status varchar(20))|
insert into t1 (stmt_text) values
  ("select 1"), ("flush tables"), ("handler t1 open as ha"), 
  ("analyze table t1"), ("check table t1"), ("checksum table t1"),
  ("check table t1"), ("optimize table t1"), ("repair table t1"),
  ("describe extended select * from t1"),
  ("help help"), ("show databases"), ("show tables"),
  ("show table status"), ("show open tables"), ("show storage engines"),
  ("insert into t1 (id) values (1)"), ("update t1 set status=''"),
  ("delete from t1"), ("truncate t1"), ("call p1()"), ("foo bar"),
  ("create view v1 as select 1"), ("alter view v1 as select 2"),
  ("drop view v1"),("create table t2 (a int)"),("alter table t2 add (b int)"),
  ("drop table t2")|
create procedure p1()
begin
  declare v_stmt_text varchar(255);
  declare v_id integer;
  declare done int default 0;
  declare c cursor for select id, stmt_text from t1;
  declare continue handler for 1295 
    set @status='not supported';
  declare continue handler for 1064 
    set @status='syntax error';
  declare continue handler for sqlstate '02000' set done = 1;

  prepare update_stmt from "update t1 set status=? where id=?";
  open c;
  repeat
    if not done then
      fetch c into v_id, v_stmt_text;
      set @id=v_id, @stmt_text=v_stmt_text;
      set @status="supported";
      prepare stmt from @stmt_text;
      execute update_stmt using @status, @id;
    end if;
  until done end repeat;
  deallocate prepare update_stmt;
end|
call p1()|
select * from t1|
drop procedure p1|
drop table t1|




prepare stmt from 'select 1'| 
create procedure p1() execute stmt|
call p1()|
call p1()|
drop procedure p1|











--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG 
create function f1() returns int
begin
  deallocate prepare stmt;
  return 1;
end|


create procedure p1()
begin
  prepare stmt from 'select 1 A';
  execute stmt;
end|
prepare stmt from 'call p1()'|
--error ER_PS_NO_RECURSION 
execute stmt|
--error ER_PS_NO_RECURSION 
execute stmt|
drop procedure p1|





--disable_warnings
drop table if exists t1, t2|
--enable_warnings
create procedure p1 (a int) language sql deterministic
begin
  declare rsql varchar(100);
  drop table if exists t1, t2;
  set @rsql= "create table t1 (a int)";
  select @rsql;
  prepare pst from @rsql;
  execute pst;
  set @rsql= null;
  set @rsql= "create table t2 (a int)";
  select @rsql;
  prepare pst from @rsql;
  execute pst;
  drop table if exists t1, t2;
end|
set @a:=0|
call p1(@a)|
select @a|
call p1(@a)|
select @a|
drop procedure if exists p1|


delimiter ;|
--#
-- source: t/sp-error.test:14
create procedure syntaxerror(t int)|
--error 1064
create procedure syntaxerror(t int)|
--error 1064
create procedure syntaxerror(t int)|










create table t3 ( x int )|
insert into t3 values (2), (3)|

create procedure bad_into(out param int)
  select x from t3 into param|

--error 1172
call bad_into(@x)|

drop procedure bad_into|
drop table t3|


create procedure proc1()
  set @x = 42|

create function func1() returns int
  return 42|


--error 1303
create procedure foo()
  create procedure bar() set @x=3|
--error 1303
create procedure foo()
  create function bar() returns double return 2.3|


--error 1304
create procedure proc1()
  set @x = 42|
--error 1304
create function func1() returns int
  return 42|

drop procedure proc1|
drop function func1|


--error 1305
alter procedure foo|
--error 1305
alter function foo|
--error 1305
drop procedure foo|
--error 1305
drop function foo|
--error 1305
call foo()|
drop procedure if exists foo|
--error 1305
show create procedure foo|
--error 1305
show create function foo|


--error 1308
create procedure foo()
foo: loop
  leave bar;
end loop|
--error 1308
create procedure foo()
foo: loop
  iterate bar;
end loop|
--error 1308
create procedure foo()
foo: begin
  iterate foo;
end|


--error 1309
create procedure foo()
foo: loop
  foo: loop
    set @x=2;
  end loop foo;
end loop foo|


--error 1310
create procedure foo()
foo: loop
  set @x=2;
end loop bar|


--error 1313
create procedure foo()
  return 42|


create procedure p(x int)
  set @x = x|
create function f(x int) returns int
  return x+42|

--error 1318
call p()|
--error 1318
call p(1, 2)|
--error 1318
select f()|
--error 1318
select f(1, 2)|

drop procedure p|
drop function f|

--error 1319 
create procedure p(val int, out res int)
begin
  declare x int default 0;
  declare continue handler for foo set x = 1;

  insert into test.t1 values (val);
  if (x) then
    set res = 0;
  else
    set res = 1;
  end if;
end|

--error 1319 
create procedure p(val int, out res int)
begin
  declare x int default 0;
  declare foo condition for 1146;
  declare continue handler for bar set x = 1;

  insert into test.t1 values (val);
  if (x) then
    set res = 0;
  else
    set res = 1;
  end if;
end|

--error 1320
create function f(val int) returns int
begin
  declare x int;

  set x = val+3;
end|

create function f(val int) returns int
begin
  declare x int;

  set x = val+3;
  if x < 4 then
    return x;
  end if;
end|

--error 1321
select f(10)|

drop function f|

--error ER_PARSE_ERROR
create procedure p()
begin
  declare c cursor for insert into test.t1 values ("foo", 42);

  open c;
  close c;
end|

--error 1323
create procedure p()
begin
  declare x int;
  declare c cursor for select * into x from test.t limit 1;

  open c;
  close c;
end|

--error 1324
create procedure p()
begin
  declare c cursor for select * from test.t;

  open cc;
  close c;
end|

create table t1 (val int)|

create procedure p()
begin
  declare c cursor for select * from test.t1;

  open c;
  open c;
  close c;
end|
--error 1325
call p()|
drop procedure p|

create procedure p()
begin
  declare c cursor for select * from test.t1;

  open c;
  close c;
  close c;
end|
--error 1326
call p()|
drop procedure p|

--error 1305
alter procedure bar3 sql security invoker|

drop table t1|

create table t1 (val int, x float)|
insert into t1 values (42, 3.1), (19, 1.2)|

--error 1327
create procedure p()
begin
  declare x int;
  declare c cursor for select * from t1;

  open c;
  fetch c into x, y;
  close c;
end|

create procedure p()
begin
  declare x int;
  declare c cursor for select * from t1;

  open c;
  fetch c into x;
  close c;
end|
--error 1328
call p()|
drop procedure p|

create procedure p()
begin
  declare x int;
  declare y float;
  declare z int;
  declare c cursor for select * from t1;

  open c;
  fetch c into x, y, z;
  close c;
end|
--error 1328
call p()|
drop procedure p|

--error 1330
create procedure p(in x int, x char(10))
begin
end|
--error 1330
create function p(x int, x char(10))
begin
end|

--error 1331
create procedure p()
begin
  declare x float;
  declare x int;
end|

--error 1332
create procedure p()
begin
  declare c condition for 1064;
  declare c condition for 1065;
end|

--error 1333
create procedure p()
begin
  declare c cursor for select * from t1;
  declare c cursor for select field from t1;
end|


--error ER_SP_BADSTATEMENT 
create procedure u()
  use sptmp|


--error 1337
create procedure p()
begin
  declare c cursor for select * from t1;
  declare x int;
end|
--error 1337
create procedure p()
begin
  declare x int;
  declare continue handler for sqlstate '42S99' set x = 1;
  declare foo condition for sqlstate '42S99';
end|

--error 1338
create procedure p()
begin
  declare x int;
  declare continue handler for sqlstate '42S99' set x = 1;
  declare c cursor for select * from t1;
end|


create procedure p(in x int, inout y int, out z int)
begin
  set y = x+y;
  set z = x+y;
end|

set @tmp_x = 42|
set @tmp_y = 3|
set @tmp_z = 0|

call p(@tmp_x, @tmp_y, @tmp_z)|
select @tmp_x, @tmp_y, @tmp_z|

--error ER_SP_NOT_VAR_ARG
call p(42, 43, @tmp_z)|
--error ER_SP_NOT_VAR_ARG
call p(42, @tmp_y, 43)|

drop procedure p|





create procedure p() begin end|
lock table t1 read|

call p()|
unlock tables|
drop procedure p|






create function f1(i int) returns int
begin
  insert into t1 (val) values (i);
  return 0;
end|
--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
select val, f1(val) from t1|

--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
select val, f1(val) from t1 as tab|
select * from t1|
--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
update t1 set val= f1(val)|
select * from t1|

select f1(17)|
select * from t1|

delete from t1 where val= 17|
drop function f1|





create procedure bug1965()
begin
  declare c cursor for select val from t1 order by valname;
  open c;
  close c;
end|

--error 1054
call bug1965()|
drop procedure bug1965|




--error 1327
select 1 into a|




create table t3 (column_1_0 int)|

create procedure bug1653()
  update t3 set column_1 = 0|

--error 1054
call bug1653()|
drop table t3|
create table t3 (column_1 int)|
call bug1653()|

drop procedure bug1653|
drop table t3|






create procedure bug2259()
begin
  declare v1 int;
  declare c1 cursor for select s1 from t1;

  fetch c1 into v1;
end|

--error 1326
call bug2259()|
drop procedure bug2259|




create procedure bug2272()
begin
  declare v int;

  update t1 set v = 42;
end|

insert into t1 values (666, 51.3)|
--error 1054
call bug2272()|
truncate table t1|
drop procedure bug2272|




create procedure bug2329_1()
begin
  declare v int;

  insert into t1 (v) values (5);
end|

create procedure bug2329_2()
begin
  declare v int;

  replace t1 set v = 5;
end|

--error 1054
call bug2329_1()|
--error 1054
call bug2329_2()|
drop procedure bug2329_1|
drop procedure bug2329_2|




create function bug3287() returns int
begin
  declare v int default null;

  case
    when v is not null then return 1;
  end case;
  return 2;
end|
--error 1339
select bug3287()|
drop function bug3287|

create procedure bug3287(x int)
case x
when 0 then
  insert into test.t1 values (x, 0.1);
when 1 then
  insert into test.t1 values (x, 1.1);
end case|
--error 1339
call bug3287(2)|
drop procedure bug3287|




create table t3 (s1 int, primary key (s1))|
insert into t3 values (5),(6)|

create procedure bug3279(out y int) 
begin
  declare x int default 0;
  begin
    declare exit handler for sqlexception set x = x+1;
    insert into t3 values (5);
  end;
  if x < 2 then
    set x = x+1;
    insert into t3 values (6);
  end if;
  set y = x;
end|

set @x = 0|
--error ER_DUP_ENTRY
call bug3279(@x)|
select @x|
drop procedure bug3279|
drop table t3|




--error 1049
create procedure nodb.bug3339() begin end|




create procedure bug2653_1(a int, out b int)
  set b = aa|

create procedure bug2653_2(a int, out b int)
begin
  if aa < 0 then
    set b = - a;
  else
    set b = a;
  end if;
end|

--error 1054
call bug2653_1(1, @b)|
--error 1054
call bug2653_2(2, @b)|

drop procedure bug2653_1|
drop procedure bug2653_2|




--error 1357
create procedure bug4344() drop procedure bug4344|
--error 1357
create procedure bug4344() drop function bug4344|




create procedure bug3294()
begin
  declare continue handler for sqlexception drop table t5;
  drop table t5;
  drop table t5;
end|

create table t5 (x int)|
--error 1051
call bug3294()|
drop procedure bug3294|





--disable_warnings
drop procedure if exists bug8776_1|
drop procedure if exists bug8776_2|
drop procedure if exists bug8776_3|
drop procedure if exists bug8776_4|
--enable_warnings
--error ER_SP_BAD_SQLSTATE
create procedure bug8776_1()
begin
  declare continue handler for sqlstate '42S0200test' begin end;
  begin end;
end|

--error ER_SP_BAD_SQLSTATE
create procedure bug8776_2()
begin
  declare continue handler for sqlstate '4200' begin end;
  begin end;
end|

--error ER_SP_BAD_SQLSTATE
create procedure bug8776_3()
begin
  declare continue handler for sqlstate '420000' begin end;
  begin end;
end|

--error ER_SP_BAD_SQLSTATE
create procedure bug8776_4()
begin
  declare continue handler for sqlstate '42x00' begin end;
  begin end;
end|





--error ER_SP_BADSTATEMENT
create procedure bug6600()
  check table t1|



--error ER_SP_BADSTATEMENT
create procedure bug6600()
  lock table t1 read|
--error ER_SP_BADSTATEMENT
create procedure bug6600()
  unlock table t1|





create procedure bug7299()
begin
  declare v int;
  declare c cursor for select val from t1;
  declare exit handler for sqlexception select 'Error!'; 

  open c;
  fetch c into v;
end|

truncate table t1|
--error ER_SP_FETCH_NO_DATA
call bug7299()|
drop procedure bug7299|





--error ER_SP_DUP_HANDLER
create procedure bug9073()
begin
  declare continue handler for sqlexception select 1;
  declare continue handler for sqlexception select 2;
end|
--error ER_SP_DUP_HANDLER
create procedure bug9073()
begin
  declare condname1 condition for 1234;
  declare continue handler for condname1 select 1;
  declare exit handler for condname1 select 2;
end|
--error ER_SP_DUP_HANDLER
create procedure bug9073()
begin
  declare condname1 condition for sqlstate '42000';
  declare condname2 condition for sqlstate '42000';
  declare exit handler for condname1 select 1;
  declare continue handler for condname2 select 2;
end|
--error ER_SP_DUP_HANDLER
create procedure bug9073()
begin
  declare condname1 condition for sqlstate '42000';
  declare exit handler for condname1 select 1;
  declare exit handler for sqlstate '42000' select 2;
end|


create procedure bug9073()
begin
  declare condname1 condition for sqlstate '42000';
  declare continue handler for condname1 select 1;
  begin
    declare exit handler for sqlstate '42000' select 2;
    begin
      declare continue handler for sqlstate '42000' select 3;
    end;
  end;
end|
drop procedure bug9073|





--error ER_SP_NO_DROP_SP
create procedure bug7047()
  alter procedure bug7047|
--error ER_SP_NO_DROP_SP
create function bug7047() returns int
begin
  alter function bug7047;
  return 0;
end|








--error ER_SP_NO_RETSET
create function bug8408() returns int
begin
  select * from t1;
  return 0;
end|
--error ER_SP_NO_RETSET
create function bug8408() returns int
begin
  show warnings;
  return 0;
end|
--error ER_SP_NO_RETSET
create function bug8408(a int) returns int
begin
  declare b int;
  select b;
  return b;
end|

--disable_warnings
drop function if exists bug8408_f|
drop procedure if exists bug8408_p|
--enable_warnings


create function bug8408_f() returns int
begin
  call bug8408_p();
  return 0;
end|
create procedure bug8408_p()
  select * from t1|

call bug8408_p()|
--error ER_SP_NO_RETSET
select bug8408_f()|

drop procedure bug8408_p|
drop function bug8408_f|


create function bug8408() returns int
begin
  declare n int default 0;
  select count(*) into n from t1;
  return n;
end|

insert into t1 value (2, 2.7), (3, 3.14), (7, 7.0)|
select *,bug8408() from t1|

drop function bug8408|
truncate table t1|






--error ER_SP_BADSTATEMENT
create procedure bug10537()
  load data local infile '/tmp/somefile' into table t1|





--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create function bug8409()
  returns int
begin
  flush tables;
  return 5;
end|
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create function bug8409() returns int begin reset binary logs and gtids;
return 1; end|
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create function bug8409() returns int begin RESET REPLICA;
return 1; end|
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create function bug8409() returns int begin flush privileges;
return 1; end|
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create function bug8409() returns int begin flush tables with read lock;
return 1; end|
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create function bug8409() returns int begin flush tables;
return 1; end|
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create function bug8409() returns int begin flush logs;
return 1; end|
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create function bug8409() returns int begin flush status;
return 1; end|
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create function bug8409() returns int begin flush user_resources;
return 1; end|








--error ER_TOO_LONG_IDENT
create procedure bug9529_901234567890123456789012345678901234567890123456789012345()
begin
end|


create procedure bug17015_0123456789012345678901234567890123456789012345678901234()
begin
end|

--replace_column 6 '0000-00-00 00:00:00' 7 '0000-00-00 00:00:00'
show procedure status like 'bug17015%'|
drop procedure bug17015_0123456789012345678901234567890123456789012345678901234|





--error ER_WRONG_COLUMN_NAME
create procedure bug10969()
begin
  declare s1 int default 0;
  select default(s1) from t30;
end|


create procedure bug10969()
begin
  declare s1 int default 0;
  select default(t30.s1) from t30;
end|

drop procedure bug10969|


drop table t1|

delimiter ;|


create table t1(f1 int);
create table t2(f1 int);
 
delimiter;
--#
-- source: t/sp-error.test:903
CREATE PROCEDURE SP001()
P1: BEGIN
  DECLARE ENDTABLE INT DEFAULT 0;
  DECLARE TEMP_NUM INT;
  DECLARE TEMP_SUM INT;
  DECLARE C1 CURSOR FOR SELECT F1 FROM t1;
  DECLARE C2 CURSOR FOR SELECT F1 FROM t2;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET ENDTABLE = 1;

  SET ENDTABLE=0;
  SET TEMP_SUM=0;
  SET TEMP_NUM=0;
  
  OPEN C1;

  FETCH C1 INTO TEMP_NUM;
  WHILE ENDTABLE = 0 DO
          SET TEMP_SUM=TEMP_NUM+TEMP_SUM;
          FETCH C1 INTO TEMP_NUM;
  END WHILE;
  SELECT TEMP_SUM;
  CLOSE C1;
  CLOSE C1;
  SELECT 'end of proc';
END P1|
delimiter ;|
--error 1326
call SP001();
drop procedure SP001;
drop table t1, t2;





delimiter;
--#
-- source: t/sp-error.test:940
drop function if exists bug11394|
drop function if exists bug11394_1|
drop function if exists bug11394_2|
drop procedure if exists bug11394|
--enable_warnings
create function bug11394(i int) returns int
begin
  if i <= 0 then
    return 0;
  else
    return (i in (100, 200, bug11394(i-1), 400));
  end if;
end|


--error 1424
select bug11394(2)|
drop function bug11394|
create function bug11394_1(i int) returns int
begin
  if i <= 0 then
    return 0;
  else
    return (select bug11394_1(i-1));
  end if;
end|


--error 1424
select bug11394_1(2)|
drop function bug11394_1|


create function bug11394_2(i int) returns int return i|
select bug11394_2(bug11394_2(10))|
drop function bug11394_2|
create procedure bug11394(i int, j int)
begin
  if i > 0 then
    call bug11394(i - 1,(select 1));
  end if;
end|
--error ER_SP_RECURSION_LIMIT
call bug11394(2, 1)|
set @@max_sp_recursion_depth=10|
call bug11394(2, 1)|
set @@max_sp_recursion_depth=default|
drop procedure bug11394|
delimiter ;|





--error ER_SP_BADSTATEMENT
CREATE PROCEDURE BUG_12490() HELP CONTENTS;
--error ER_SP_BADSTATEMENT
CREATE FUNCTION BUG_12490() RETURNS INT HELP CONTENTS;
CREATE TABLE t_bug_12490(a int);
--error ER_SP_BADSTATEMENT
CREATE TRIGGER BUG_12490 BEFORE UPDATE ON t_bug_12490 FOR EACH ROW HELP CONTENTS;
DROP TABLE t_bug_12490;






--disable_warnings
drop function if exists bug11834_1;
drop function if exists bug11834_2;
--enable_warnings
create function bug11834_1() returns int return 10;
create function bug11834_2() returns int return bug11834_1();
prepare stmt from "select bug11834_2()";
execute stmt;

execute stmt;
drop function bug11834_1;






--error ER_SP_DOES_NOT_EXIST
execute stmt;
deallocate prepare stmt;
drop function bug11834_2;




delimiter;
--#
-- source: t/sp-error.test:1087
create function bug12712()
  returns int
begin
  call bug12712();
  return 0;
end|


--error ER_SP_CANT_SET_AUTOCOMMIT
set @x = bug12712()|
drop procedure bug12712|
drop function bug12712|
--error ER_SP_CANT_SET_AUTOCOMMIT
create function bug12712()
    returns int
begin
  set session autocommit = 0;
  return 0;
end|
--error ER_SP_CANT_SET_AUTOCOMMIT
create function bug12712()
    returns int
begin
  set @@autocommit = 0;
  return 0;
end|
--error ER_SP_CANT_SET_AUTOCOMMIT
create function bug12712()
    returns int
begin
  set local autocommit = 0;
  return 0;
end|
delimiter ;|
--error ER_SP_CANT_SET_AUTOCOMMIT
create trigger bug12712
  before insert on t1 for each row set session autocommit = 0;




--disable_testcase BUG
create table t1 (s1 int);
select s1 from t1;
delimiter;
--#
-- source: t/sp-error.test:1132
create procedure bug9367()
begin
  declare v int;
  declare c cursor for select s1 from t1;
  open c;
  show warnings;
  fetch c into v;
  select v;
end|
delimiter ;|
call bug9367();
drop procedure bug9367;
drop table t1;
--enable_testcase




delimiter;
--#
-- source: t/sp-error.test:1152
drop procedure if exists bug13510_1|
drop procedure if exists bug13510_2|
drop procedure if exists bug13510_3|
drop procedure if exists bug13510_4|
--enable_warnings

--error ER_SP_BAD_VAR_SHADOW
create procedure bug13510_1()
begin
  declare password varchar(10);

  set password = 'foo1';
  select password;
end|


--error ER_PARSE_ERROR
set names='foo2'|

--error ER_SP_BAD_VAR_SHADOW
create procedure bug13510_2()
begin
  declare names varchar(10);

  set names = 'foo2';
  select names;
end|

create procedure bug13510_3()
begin
  declare password varchar(10);

  set `password` = 'foo3';
  select password;
end|

create procedure bug13510_4()
begin
  declare names varchar(10);

  set `names` = 'foo4';
  select names;
end|

call bug13510_3()|
call bug13510_4()|

drop procedure bug13510_3|
drop procedure bug13510_4|









CREATE TABLE t1 (a int)|

CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN DROP TRIGGER test1; END |

CREATE FUNCTION bug_13627_f() returns int BEGIN DROP TRIGGER test1; return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN create table t2 (a int); END |

CREATE FUNCTION bug_13627_f() returns int BEGIN create table t2 (a int); return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN create index t1_i on t1 (a); END |

CREATE FUNCTION bug_13627_f() returns int BEGIN create index t1_i on t1 (a); return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN alter table t1 add column  b int; END |

CREATE FUNCTION bug_13627_f() returns int BEGIN alter table t1 add column  b int; return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN rename table t1 to t2; END |

CREATE FUNCTION bug_13627_f() returns int BEGIN rename table t1 to t2; return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN truncate table t1; END |

CREATE FUNCTION bug_13627_f() returns int BEGIN truncate table t1; return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN drop table t1; END |

CREATE FUNCTION bug_13627_f() returns int BEGIN drop table t1; return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN drop index t1_i on t1; END |

CREATE FUNCTION bug_13627_f() returns int BEGIN drop index t1_i on t1; return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN unlock tables; END |

CREATE FUNCTION bug_13627_f() returns int BEGIN unlock tables; return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN LOCK TABLE t1 READ; END |

CREATE FUNCTION bug_13627_f() returns int BEGIN LOCK TABLE t1 READ; return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN create database mysqltest; END |

CREATE FUNCTION bug_13627_f() returns int BEGIN create database mysqltest; return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN drop database mysqltest; END |

CREATE FUNCTION bug_13627_f() returns int BEGIN drop database mysqltest; return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN create user 'mysqltest_1'; END |

CREATE FUNCTION bug_13627_f() returns int BEGIN create user 'mysqltest_1'; return 1; END |


CREATE TRIGGER bug21975 BEFORE INSERT ON t1 FOR EACH ROW BEGIN grant select on t1 to 'mysqltest_1'; END |

CREATE FUNCTION bug21975() returns int BEGIN grant select on t1 to 'mysqltest_1'; return 1; END |


CREATE TRIGGER bug21975 BEFORE INSERT ON t1 FOR EACH ROW BEGIN revoke select on t1 from 'mysqltest_1'; END |

CREATE FUNCTION bug21975() returns int BEGIN revoke select on t1 from 'mysqltest_1'; return 1; END |


CREATE TRIGGER bug21975 BEFORE INSERT ON t1 FOR EACH ROW BEGIN revoke all privileges on *.* from 'mysqltest_1'; END |

CREATE FUNCTION bug21975() returns int BEGIN revoke all privileges on *.* from 'mysqltest_1'; return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN drop user 'mysqltest_1'; END |

CREATE FUNCTION bug_13627_f() returns int BEGIN drop user 'mysqltest_1'; return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN rename user 'mysqltest_2' to 'mysqltest_1'; END |

CREATE FUNCTION bug_13627_f() returns int BEGIN rename user 'mysqltest_2' to 'mysqltest_1'; return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN create view v1 as select 1; END |

CREATE FUNCTION bug_13627_f() returns int BEGIN create view v1 as select 1; return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN alter view v1 as select 1; END |

CREATE FUNCTION bug_13627_f() returns int BEGIN alter view v1 as select 1; return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN drop view v1; END |

CREATE FUNCTION bug_13627_f() returns int BEGIN drop view v1; return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN create trigger tr2 before insert on t1 for each row do select 1; END |

CREATE FUNCTION bug_13627_f() returns int BEGIN create trigger tr2 before insert on t1 for each row do select 1; return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN drop function bug_13627_f; END |

CREATE FUNCTION bug_13627_f() returns int BEGIN drop function bug_13627_f; return 1; END |


CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN create function f2 () returns int return 1; END |

CREATE FUNCTION bug_13627_f() returns int BEGIN create function f2 () returns int return 1; return 1; END |

CREATE TRIGGER tr1 BEFORE INSERT ON t1 FOR EACH ROW
  BEGIN
    CREATE TEMPORARY TABLE t2 (a int);
    DROP TEMPORARY TABLE t2;
  END |
CREATE FUNCTION bug_13627_f() returns int
  BEGIN
    CREATE TEMPORARY TABLE t2 (a int);
    DROP TEMPORARY TABLE t2;
    return 1;
  END |

drop table t1|
drop function bug_13627_f|

delimiter ;|



drop function if exists bug12329;
create table t1 as select 1 a;
create table t2 as select 1 a;
create function bug12329() returns int return (select a from t1);
prepare stmt1 from 'select bug12329()';
execute stmt1;
drop function bug12329;
create function bug12329() returns int return (select a+100 from t2);
select bug12329();
execute stmt1;
deallocate prepare stmt1;
drop function bug12329; 
drop table t1, t2;







create database mysqltest1;
use mysqltest1;
drop database mysqltest1;
--error ER_NO_DB_ERROR 
create function f1() returns int return 1;
delimiter;
--#
-- source: t/sp-error.test:1377
create procedure p1(out param1 int)
begin
  select count(*) into param1 from t3;
end|
delimiter ;|
use test;






--disable_warnings
DROP PROCEDURE IF EXISTS bug13037_p1;
DROP PROCEDURE IF EXISTS bug13037_p2;
DROP PROCEDURE IF EXISTS bug13037_p3;
--enable_warnings

delimiter;
--#
-- source: t/sp-error.test:1397
CREATE PROCEDURE bug13037_p1()
BEGIN
  IF bug13037_foo THEN
    SELECT 1;
  END IF;
END|

CREATE PROCEDURE bug13037_p2()
BEGIN
  SET @bug13037_foo = bug13037_bar;
END|

CREATE PROCEDURE bug13037_p3()
BEGIN
  SELECT bug13037_foo;
END|

delimiter ;|

--echo

--error 1054
CALL bug13037_p1();
--error 1054
CALL bug13037_p2();
--error 1054
CALL bug13037_p3();

--error 1054
CALL bug13037_p1();
--error 1054
CALL bug13037_p2();
--error 1054
CALL bug13037_p3();

DROP PROCEDURE bug13037_p1;
DROP PROCEDURE bug13037_p2;
DROP PROCEDURE bug13037_p3;




create database mysqltest1;
create database mysqltest2;
use mysqltest1;
drop database mysqltest1;
create procedure mysqltest2.p1() select version();
--error ER_NO_DB_ERROR 
create procedure p2() select version();
use mysqltest2;
--replace_column 6 '0000-00-00 00:00:00' 7 '0000-00-00 00:00:00'
show procedure status like 'p1';
drop database mysqltest2;
use test;




delimiter;
--#
-- source: t/sp-error.test:1730
CREATE FUNCTION bug18914_f1() RETURNS INT
BEGIN
  CALL bug18914_p1();
  RETURN 1;
END |

CREATE FUNCTION bug18914_f2() RETURNS INT
BEGIN
  CALL bug18914_p2();
  RETURN 1;
END |
delimiter ;|

CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
  CALL bug18914_p1();

--error ER_COMMIT_NOT_ALLOWED_IN_SF_OR_TRG
INSERT INTO t1 VALUES (1);

--error ER_COMMIT_NOT_ALLOWED_IN_SF_OR_TRG
SELECT bug18914_f1();

--error ER_COMMIT_NOT_ALLOWED_IN_SF_OR_TRG
SELECT bug18914_f2();

--error ER_NO_SUCH_TABLE
SELECT * FROM t2;

DROP FUNCTION bug18914_f1;
DROP FUNCTION bug18914_f2;
DROP PROCEDURE bug18914_p1;
DROP PROCEDURE bug18914_p2;
DROP TABLE t1;





--disable_warnings
drop table if exists bogus_table_20713;
drop function if exists func_20713_a;
drop function if exists func_20713_b;
--enable_warnings

create table bogus_table_20713( id int(10) not null primary key);
insert into bogus_table_20713 values (1), (2), (3);

delimiter //;

create function func_20713_a() returns int(11)
begin
  declare id int;

  declare continue handler for sqlexception set id=null;

  set @in_func := 1;
  set id = (select id from bogus_table_20713 where id = 3);
  set @in_func := 2;

  return id;
end//

create function func_20713_b() returns int(11)
begin
  declare id int;

  declare continue handler for sqlstate value '42S02' set id=null;

  set @in_func := 1;
  set id = (select id from bogus_table_20713 where id = 3);
  set @in_func := 2;

  return id;
end//

delimiter ;//

set @in_func := 0;
select func_20713_a();
select @in_func;

set @in_func := 0;
select func_20713_b();
select @in_func;

drop table bogus_table_20713;

set @in_func := 0;
select func_20713_a();
select @in_func;

set @in_func := 0;
select func_20713_b();
select @in_func;

drop function if exists func_20713_a;
drop function if exists func_20713_b;





--disable_warnings
drop table if exists table_25345_a;
drop table if exists table_25345_b;
drop procedure if exists proc_25345;
drop function if exists func_25345;
drop function if exists func_25345_b;
--enable_warnings

create table table_25345_a (a int);
create table table_25345_b (b int);

delimiter |;
--#
-- source: t/sp-error.test:1845
create procedure proc_25345()
begin
  declare c1 cursor for select a from table_25345_a;
  declare c2 cursor for select b from table_25345_b;

  select 1 as result;
end ||

create function func_25345() returns int(11)
begin
  call proc_25345();
  return 1;
end ||

create function func_25345_b() returns int(11)
begin
  declare c1 cursor for select a from table_25345_a;
  declare c2 cursor for select b from table_25345_b;

  return 1;
end ||

delimiter ;||

call proc_25345();
--error ER_SP_NO_RETSET
select func_25345();
select func_25345_b();

drop table table_25345_a;

call proc_25345();
--error ER_SP_NO_RETSET
select func_25345();
select func_25345_b();

drop table table_25345_b;
drop procedure proc_25345;
drop function func_25345;
drop function func_25345_b;




--echo End of 5.0 tests









--error ER_NOT_SUPPORTED_YET
create function bug20701() returns varchar(25) binary return "test";
create function bug20701() returns varchar(25) return "test";
drop function bug20701;





delimiter //;

--error ER_SP_LILABEL_MISMATCH
create procedure proc_26503_error_1()
begin
retry:
  repeat
    begin
      declare continue handler for sqlexception
      begin
        iterate retry;
      end

      select "do something";
    end
  until true end repeat retry;
end//

--error ER_SP_LILABEL_MISMATCH
create procedure proc_26503_error_2()
begin
retry:
  repeat
    begin
      declare continue handler for sqlexception
        iterate retry;

      select "do something";
    end
  until true end repeat retry;
end//

--error ER_SP_LILABEL_MISMATCH
create procedure proc_26503_error_3()
begin
retry:
  repeat
    begin
      declare continue handler for sqlexception
      begin
        leave retry;
      end

      select "do something";
    end
  until true end repeat retry;
end//

--error ER_SP_LILABEL_MISMATCH
create procedure proc_26503_error_4()
begin
retry:
  repeat
    begin
      declare continue handler for sqlexception
        leave retry;

      select "do something";
    end
  until true end repeat retry;
end//

delimiter ;//






--delimiter |
--error ER_PARSE_ERROR
CREATE PROCEDURE p1()
BEGIN
  DECLARE c char(100);
  DECLARE cur1 CURSOR FOR SHOW TABLES;

  OPEN cur1;
  FETCH cur1 INTO c;
  select c;
  CLOSE cur1;
END|
--delimiter ;





CREATE DATABASE mysqltest;
USE mysqltest;
DROP DATABASE mysqltest;




--error ER_PARSE_ERROR
SELECT inexistent(), 1 + ,;
--error ER_NO_DB_ERROR
SELECT inexistent();
--error ER_PARSE_ERROR
SELECT .inexistent();
--error ER_PARSE_ERROR
SELECT ..inexistent();
USE test;





delimiter;
--#
-- source: t/sp-error.test:2042
create function f1() returns int
begin
 drop temporary table t1;
 return 1;
end|
delimiter ;|
--error ER_CANT_REOPEN_TABLE
create temporary table t1 as select f1();

delimiter;
--#
-- source: t/sp-error.test:2052
create function f2() returns int
begin
 create temporary table t2 as select f1();
 return 1;
end|
delimiter ;|
--error ER_CANT_REOPEN_TABLE
create temporary table t1 as select f2();

drop function f1;
drop function f2;

delimiter;
--#
-- source: t/sp-error.test:2065
create function f1() returns int
begin
 drop temporary table t2,t1;
 return 1;
end|
create function f2() returns int
begin
 create temporary table t2 as select f1();
 return 1;
end|
delimiter ;|
--error ER_CANT_REOPEN_TABLE
create temporary table t1 as select f2();

drop function f1;
drop function f2;

create temporary table t2(a int);
select * from t2;
delimiter;
--#
-- source: t/sp-error.test:2085
create function f2() returns int
begin
 drop temporary table t2;
 return 1;
end|
delimiter ;|
select f2();

drop function f2;
--error ER_BAD_TABLE_ERROR
drop table t2;

--echo End of 5.1 tests





--disable_warnings
drop procedure if exists proc_33983_a;
drop procedure if exists proc_33983_b;
drop procedure if exists proc_33983_c;
drop procedure if exists proc_33983_d;
--enable_warnings

delimiter;
--#
-- source: t/sp-error.test:2175
create procedure p1()
begin
  create table t1 (a int);
  drop table t1;
end|
delimiter ;|
call p1();
call p1();
drop procedure p1;





delimiter $$;

--error ER_SP_BAD_SQLSTATE
create procedure proc_8759()
begin
  declare should_be_illegal condition for sqlstate '00000';
  declare continue handler for should_be_illegal set @x=0;
end$$

--error ER_SP_BAD_SQLSTATE
create procedure proc_8759()
begin
  declare continue handler for sqlstate '00000' set @x=0;
end$$

delimiter ;$$





delimiter $$;

--error ER_SP_BAD_SQLSTATE
create procedure proc_36510()
begin
  declare should_be_illegal condition for sqlstate '00123';
  declare continue handler for should_be_illegal set @x=0;
end$$

--error ER_SP_BAD_SQLSTATE
create procedure proc_36510()
begin
  declare continue handler for sqlstate '00123' set @x=0;
end$$

--error ER_WRONG_VALUE
create procedure proc_36510()
begin
  declare should_be_illegal condition for 0;
  declare continue handler for should_be_illegal set @x=0;
end$$

--error ER_WRONG_VALUE
create procedure proc_36510()
begin
  declare continue handler for 0 set @x=0;
end$$
delimiter ;$$





set @old_recursion_depth = @@max_sp_recursion_depth;
set @@max_sp_recursion_depth = 255;
delimiter;
--#
-- source: t/sp-error.test:2246
create procedure p1(a int)
begin
  declare continue handler for 1436 
    select 'exception';
  call p1(a+1);
end|
delimiter ;|
--error 0,ER_STACK_OVERRUN_NEED_MORE,ER_SP_RECURSION_LIMIT
call p1(1);
set @@max_sp_recursion_depth = @old_recursion_depth;
drop procedure p1;
















CREATE TABLE t1 (a INT, b INT);
INSERT INTO t1 VALUES (1,1), (2,2);
--error ER_FUNC_INEXISTENT_NAME_COLLISION
SELECT MAX (a) FROM t1 WHERE b = 999999;
SELECT AVG (a) FROM t1 WHERE b = 999999;
--error ER_SP_DOES_NOT_EXIST
SELECT non_existent (a) FROM t1 WHERE b = 999999;
DROP TABLE t1;





CREATE TABLE t1 ( f2 INTEGER, f3 INTEGER );
INSERT INTO t1 VALUES  ( 1, 1 );

delimiter;
--#
-- source: t/sp-error.test:2291
CREATE FUNCTION func_1 () RETURNS INTEGER
BEGIN
  INSERT INTO t1 SELECT * FROM t1 ;
  RETURN 1 ;
END|

delimiter ;|




--error 1442
INSERT INTO t1 SELECT * FROM (SELECT 2 AS f1, 2 AS f2) AS A WHERE func_1() = 5;


DROP FUNCTION func_1;
DROP TABLE t1;



--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1 (pk INT, b INT, KEY (b));
CREATE ALGORITHM = TEMPTABLE VIEW v1 AS SELECT * FROM t1;

CREATE PROCEDURE p1 (a int) UPDATE IGNORE v1 SET b = a; 

--error ER_NON_UPDATABLE_TABLE
CALL p1(5);

ALTER TABLE t1 CHANGE COLUMN b b2 INT;

--error ER_VIEW_INVALID
CALL p1(7);

DROP PROCEDURE p1;
DROP VIEW v1;
DROP TABLE t1;

--echo 
--echo 
--echo 
--echo 

--error ER_TOO_LONG_IDENT
SELECT very_long_fn_name_1111111111111111111111111111111111111111111111111111111111111111111111111222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222225555555555555555555555555577777777777777777777777777777777777777777777777777777777777777777777777788888888999999999999999999999();

--error ER_TOO_LONG_IDENT
CALL very_long_pr_name_1111111111111111111111111111111111111111111111111111111111111111111111111222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222225555555555555555555555555577777777777777777777777777777777777777777777777777777777777777777777777788888888999999999999999999999();

--error ER_WRONG_DB_NAME
SELECT very_long_db_name_1111111111111111111111111111111111111111111111111111111111111111111111111222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222225555555555555555555555555577777777777777777777777777777777777777777777777777777777777777777777777788888888999999999999999999999.simple_func();

--error ER_WRONG_DB_NAME
CALL very_long_db_name_1111111111111111111111111111111111111111111111111111111111111111111111111222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222225555555555555555555555555577777777777777777777777777777777777777777777777777777777777777777777777788888888999999999999999999999.simple_proc();

--error ER_TOO_LONG_IDENT
SELECT db_name.very_long_fn_name_111111111111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222999999999999999999999();

--error ER_TOO_LONG_IDENT
CALL db_name.very_long_pr_name_111111111111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222999999999999999999999();
--echo End of 5.1 tests

--echo 
--echo 
--echo 

--echo
--echo 
--echo

--disable_warnings
DROP PROCEDURE IF EXISTS p1;
DROP PROCEDURE IF EXISTS p2;
DROP PROCEDURE IF EXISTS p3;
DROP PROCEDURE IF EXISTS p4;
DROP PROCEDURE IF EXISTS p5;
DROP PROCEDURE IF EXISTS p6;
--enable_warnings
SET sql_mode = 'NO_ENGINE_SUBSTITUTION';
delimiter;
--#
-- source: t/sp-error.test:2376
CREATE PROCEDURE p1()
  BEGIN
    SELECT CAST('10x' as unsigned integer);
    SELECT 1;
    CALL p2();
  END|

CREATE PROCEDURE p2()
  BEGIN
    SELECT CAST('10x' as unsigned integer);
  END|

delimiter ;|

CALL p1();

DROP PROCEDURE p1;
DROP PROCEDURE p2;

--echo
--echo 
--echo

CREATE TABLE t1(a INT);

delimiter;
--#
-- source: t/sp-error.test:2403
CREATE PROCEDURE p1()
  BEGIN
    DECLARE c INT DEFAULT 0;
    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
      SET c = c + 1;
      SELECT 'Warning caught!' AS Msg;
    END;
    CALL p2(); 
    CALL p3(); 
    CALL p4(); 
    CALL p5(); 
    SELECT c;
    SELECT @@warning_count;
    SHOW WARNINGS;
  END|

CREATE PROCEDURE p2()
  BEGIN
    SELECT CAST('2x' as unsigned integer);
  END| 

CREATE PROCEDURE p3()
  BEGIN
    SELECT CAST('3x' as unsigned integer);
    GET DIAGNOSTICS @n = NUMBER; 
  END| 

CREATE PROCEDURE p4()
  BEGIN
    SELECT CAST('4x' as unsigned integer);
    INSERT INTO t1 VALUES(1); 
  END| 

CREATE PROCEDURE p5()
  BEGIN
    SELECT CAST('5x' as unsigned integer);
    CALL p2();
  END|

CREATE PROCEDURE p6()
  BEGIN
    SELECT CAST('6x' as unsigned integer);
    SHOW WARNINGS;
  END|

CREATE PROCEDURE p7()
  BEGIN
    DECLARE c INT DEFAULT 0;
    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
      SET c = c + 1;
      SELECT 'Warning caught!' AS Msg;
    END;
    CALL p6();
    SELECT c;
  END|

delimiter ;|

--echo
CALL p1();

--echo
CALL p7();

--echo

DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP PROCEDURE p3;
DROP PROCEDURE p4;
DROP PROCEDURE p5;
DROP PROCEDURE p6;
DROP PROCEDURE p7;

DROP TABLE t1;
SET sql_mode = default;
--echo
--echo 
--echo

CREATE TABLE t1(a INT);
INSERT INTO t1 VALUES (1), (2), (3);

delimiter;
--#
-- source: t/sp-error.test:2490
CREATE PROCEDURE p1()
BEGIN
  DECLARE c CURSOR FOR SELECT a FROM t1;

  OPEN c;
  
  BEGIN
    DECLARE v1 INT;
    DECLARE v2 INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
      SELECT "Error caught (expected)";

    DECLARE EXIT HANDLER FOR NOT FOUND
      SELECT "End of Result Set found!";

    WHILE TRUE DO
      FETCH c INTO v1, v2;
    END WHILE;
  END;

  CLOSE c;

  SELECT a INTO @foo FROM t1 LIMIT 1; 
END|

delimiter ;|

CALL p1();

DROP PROCEDURE p1;
DROP TABLE t1;

--echo 
--echo 
--echo 

--disable_warnings
DROP TABLE IF EXISTS t1;
DROP PROCEDURE IF EXISTS p1;
--enable_warnings

CREATE TABLE t1 (a INT, b INT NOT NULL);

delimiter;
--#
-- source: t/sp-error.test:2536
CREATE PROCEDURE p1()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLWARNING SELECT 'warning';
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION SELECT 'exception';
  INSERT INTO t1 VALUES (CAST('10 ' AS SIGNED), NULL);
END|

delimiter ;|

CALL p1();

DROP TABLE t1;
DROP PROCEDURE p1;

--echo 
--echo 
--echo 
SET sql_mode = 'NO_ENGINE_SUBSTITUTION';
CREATE TABLE t1(a INT, b INT);
INSERT INTO t1 VALUES (1, 2);

delimiter;
--#
-- source: t/sp-error.test:2559
CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW
BEGIN
  DECLARE EXIT HANDLER FOR SQLWARNING
    SET NEW.a = 10;

  SET NEW.a = 99999999999;
END|

delimiter ;|

UPDATE t1 SET b = 20;

SHOW WARNINGS;

SELECT * FROM t1;

DROP TRIGGER t1_bu;
DROP TABLE t1;
SET sql_mode = default;
--echo 
--echo 
--echo 

CREATE TABLE t1(a INT PRIMARY KEY);
INSERT INTO t1 VALUES(1);
SET @sql_mode_saved = @@sql_mode;
SET sql_mode = traditional;

delimiter;
--#
-- source: t/sp-error.test:2589
CREATE PROCEDURE p1()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLWARNING
    SELECT 'warning caught (expected)';
  
  INSERT IGNORE INTO t1 VALUES (1);
END|

CREATE PROCEDURE p2()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    SELECT 'error caught (unexpected)';
  
  INSERT IGNORE INTO t1 VALUES (1);
END|

delimiter ;|

CALL p1();
SHOW WARNINGS;

CALL p2();
SHOW WARNINGS;

DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP TABLE t1;
SET sql_mode = @sql_mode_saved;

--echo 
--echo 
--echo 
SET sql_mode = 'NO_ENGINE_SUBSTITUTION';
--disable_warnings
DROP TABLE IF EXISTS t1;
DROP TABLE IF EXISTS t2;
DROP PROCEDURE IF EXISTS p1;
--enable_warnings

CREATE TABLE t1(x SMALLINT, y SMALLINT, z SMALLINT);
CREATE TABLE t2(a SMALLINT, b SMALLINT, c SMALLINT,
                d SMALLINT, e SMALLINT, f SMALLINT);

CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
  INSERT INTO t2(a, b, c) VALUES(99999, 99999, 99999);

CREATE TRIGGER t1_ai AFTER INSERT ON t1 FOR EACH ROW
  INSERT INTO t2(d, e, f) VALUES(99999, 99999, 99999);

CREATE PROCEDURE p1()
  INSERT INTO t1 VALUES(99999, 99999, 99999);















--echo
CALL p1();

--echo
SHOW WARNINGS;

--echo
DROP TABLE t1;
DROP TABLE t2;
DROP PROCEDURE p1;

--echo 

CREATE TABLE t1(x SMALLINT, y SMALLINT, z SMALLINT);
CREATE TABLE t2(a SMALLINT, b SMALLINT, c SMALLINT NOT NULL);

delimiter;
--#
-- source: t/sp-error.test:2673
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  INSERT INTO t2 VALUES(
    CAST('111111X' AS SIGNED),
    CAST('222222X' AS SIGNED),
    NULL);
END|

delimiter ;|

CREATE PROCEDURE p1()
  INSERT INTO t1 VALUES(99999, 99999, 99999);

--echo
--error ER_BAD_NULL_ERROR
CALL p1();

--echo
SHOW WARNINGS;

--echo
DROP TABLE t1;
DROP TABLE t2;
DROP PROCEDURE p1;
SET sql_mode = default;
--echo
--echo 
--echo 
--echo 
--echo 
--echo 
--echo

















delimiter;
--#
-- source: t/sp-error.test:2729
CREATE PROCEDURE p1()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    SELECT 'H1' AS HandlerId;

  DECLARE CONTINUE HANDLER FOR SQLWARNING
    SELECT 'H2' AS HandlerId;

  SIGNAL SQLSTATE '01000'; 
END|

--echo
CALL p1()|

--echo
--echo 
--echo 
--echo 
--echo

CREATE PROCEDURE p2()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    SELECT 'H1' AS HandlerId;

  DECLARE CONTINUE HANDLER FOR SQLWARNING
    SELECT 'H2' AS HandlerId;

  BEGIN

    SELECT 'B1' AS BlockId;
    BEGIN

      SELECT 'B2' AS BlockId;
      BEGIN
        SELECT 'B3' AS BlockId;
        SIGNAL SQLSTATE '01000'; 
      END;

    END;

  END;

END|

--echo
CALL p2()|

--echo
--echo 
--echo

CREATE PROCEDURE p3()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    SELECT 'H1' AS HandlerId;

  DECLARE CONTINUE HANDLER FOR SQLWARNING
    SELECT 'H2' AS HandlerId;

  DECLARE CONTINUE HANDLER FOR SQLSTATE '01000'
    SELECT 'H3' AS HandlerId;

  SIGNAL SQLSTATE '01000'; 
END|

--echo
CALL p3()|
--echo

CREATE PROCEDURE p4()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    SELECT 'H1' AS HandlerId;

  DECLARE CONTINUE HANDLER FOR SQLSTATE '01000'
    SELECT 'H2' AS HandlerId;

  DECLARE CONTINUE HANDLER FOR SQLWARNING
    SELECT 'H3' AS HandlerId;

  SIGNAL SQLSTATE '01000'; 
END|

--echo
CALL p4()|
--echo

CREATE PROCEDURE p5()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    SELECT 'H1' AS HandlerId;

  DECLARE CONTINUE HANDLER FOR SQLSTATE '01000'
    SELECT 'H2' AS HandlerId;

  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLWARNING
      SELECT 'H3' AS HandlerId;

    SIGNAL SQLSTATE '01000'; 
  END;
END|

--echo
CALL p5()|

--echo
--echo 
--echo

CREATE PROCEDURE p6()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
  BEGIN
    SELECT 'H1' AS HandlerId;
    SIGNAL SQLSTATE 'HY000'; 
  END;

  SELECT 'S1' AS SignalId;
  SIGNAL SQLSTATE 'HY000'; 
END|

--echo
--error ER_SIGNAL_EXCEPTION
CALL p6()|

--echo
--echo 
--echo

CREATE PROCEDURE p7()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLWARNING
  BEGIN
    SELECT 'H1' AS HandlerId;
    SIGNAL SQLSTATE '01000'; 
  END;

  SELECT 'S1' AS SignalId;
  SIGNAL SQLSTATE '01000'; 
END|

--echo
CALL p7()|

--echo
--echo 
--echo 
--echo

CREATE PROCEDURE p8()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLWARNING
    SELECT 'H1' AS HandlerId;

  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
  BEGIN
    SELECT 'H2' AS HandlerId;
    SIGNAL SQLSTATE '01000'; 
  END;

  SELECT 'S1' AS SignalId;
  SIGNAL SQLSTATE 'HY000'; 
END|

--echo
CALL p8()|

--echo
--echo 
--echo 
--echo

CREATE PROCEDURE p9()
BEGIN

  DECLARE CONTINUE HANDLER FOR SQLSTATE '01000'
    SELECT 'Wrong:H1:1' AS HandlerId;

  DECLARE CONTINUE HANDLER FOR SQLWARNING
    SELECT 'Wrong:H1:2' AS HandlerId;

  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
  BEGIN

    DECLARE CONTINUE HANDLER FOR SQLSTATE '01000'
      SELECT 'Wrong:H2:1' AS HandlerId;

    DECLARE CONTINUE HANDLER FOR SQLWARNING
      SELECT 'Wrong:H2:2' AS HandlerId;

    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    BEGIN

      DECLARE CONTINUE HANDLER FOR SQLSTATE '01000'
        SELECT 'Wrong:H3:1' AS HandlerId;

      DECLARE CONTINUE HANDLER FOR SQLWARNING
        SELECT 'Wrong:H3:2' AS HandlerId;

      DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
      BEGIN

        DECLARE CONTINUE HANDLER FOR SQLSTATE '01000'
          SELECT 'Wrong:H4:1' AS HandlerId;

        DECLARE CONTINUE HANDLER FOR SQLWARNING
          SELECT 'Wrong:H4:2' AS HandlerId;

        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
        BEGIN

          DECLARE CONTINUE HANDLER FOR SQLSTATE '01000'
            SELECT 'Wrong:H5:1' AS HandlerId;

          DECLARE CONTINUE HANDLER FOR SQLWARNING
            SELECT 'Wrong:H5:2' AS HandlerId;

          DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
          BEGIN

            DECLARE CONTINUE HANDLER FOR SQLSTATE '01000'
              SELECT 'Wrong:H6:1' AS HandlerId;

            DECLARE CONTINUE HANDLER FOR SQLWARNING
              SELECT 'Wrong:H6:2' AS HandlerId;

            DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
            BEGIN
              SELECT 'H2' AS HandlerId;
              SIGNAL SQLSTATE '01000'; 
            END;

            SELECT 'S6' AS SignalId;
            SIGNAL SQLSTATE 'HY000';
          END;

          SELECT 'S5' AS SignalId;
          SIGNAL SQLSTATE 'HY000';

        END;

        SELECT 'S4' AS SignalId;
        SIGNAL SQLSTATE 'HY000';

      END;

      SELECT 'S3' AS SignalId;
      SIGNAL SQLSTATE 'HY000';

    END;

    SELECT 'S2' AS SignalId;
    SIGNAL SQLSTATE 'HY000';

  END;

  SELECT 'S1' AS SignalId;
  SIGNAL SQLSTATE 'HY000'; 

END|

--echo
CALL p9()|

--echo
--echo 
--echo 
--echo

CREATE PROCEDURE p10()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLSTATE '01000'
    SELECT 'H1' AS HandlerId;

  DECLARE CONTINUE HANDLER FOR SQLWARNING
    SELECT 'H2' AS HandlerId;

  BEGIN
    BEGIN
      BEGIN

        DECLARE CONTINUE HANDLER FOR SQLSTATE '01000'
          SELECT 'Wrong:H1:1' AS HandlerId;

        DECLARE CONTINUE HANDLER FOR SQLWARNING
          SELECT 'Wrong:H1:2' AS HandlerId;

        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
        BEGIN

          DECLARE CONTINUE HANDLER FOR SQLSTATE '01000'
            SELECT 'Wrong:H2:1' AS HandlerId;

          DECLARE CONTINUE HANDLER FOR SQLWARNING
            SELECT 'Wrong:H2:2' AS HandlerId;

          DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
          BEGIN

            DECLARE CONTINUE HANDLER FOR SQLSTATE '01000'
              SELECT 'Wrong:H3:1' AS HandlerId;

            DECLARE CONTINUE HANDLER FOR SQLWARNING
              SELECT 'Wrong:H3:2' AS HandlerId;

            DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
            BEGIN

              DECLARE CONTINUE HANDLER FOR SQLSTATE '01000'
                SELECT 'Wrong:H4:1' AS HandlerId;

              DECLARE CONTINUE HANDLER FOR SQLWARNING
                SELECT 'Wrong:H4:2' AS HandlerId;

              DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
              BEGIN

                DECLARE CONTINUE HANDLER FOR SQLSTATE '01000'
                  SELECT 'Wrong:H5:1' AS HandlerId;

                DECLARE CONTINUE HANDLER FOR SQLWARNING
                  SELECT 'Wrong:H5:2' AS HandlerId;

                DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
                BEGIN

                  DECLARE CONTINUE HANDLER FOR SQLSTATE '01000'
                    SELECT 'Wrong:H6:1' AS HandlerId;

                  DECLARE CONTINUE HANDLER FOR SQLWARNING
                    SELECT 'Wrong:H6:2' AS HandlerId;

                  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
                  BEGIN
                    SELECT 'H2' AS HandlerId;
                    SIGNAL SQLSTATE '01000'; 
                  END;

                  SELECT 'S6' AS SignalId;
                  SIGNAL SQLSTATE 'HY000';
                END;

                SELECT 'S5' AS SignalId;
                SIGNAL SQLSTATE 'HY000';

              END;

              SELECT 'S4' AS SignalId;
              SIGNAL SQLSTATE 'HY000';

            END;

            SELECT 'S3' AS SignalId;
            SIGNAL SQLSTATE 'HY000';

          END;

          SELECT 'S2' AS SignalId;
          SIGNAL SQLSTATE 'HY000';

        END;

        SELECT 'S1' AS SignalId;
        SIGNAL SQLSTATE 'HY000'; 

      END;
    END;
  END;
END|

--echo
CALL p10()|

--echo
--echo 
--echo

CREATE PROCEDURE p11()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    SELECT 'H1' AS HandlerId;

  DECLARE CONTINUE HANDLER FOR SQLWARNING
    SELECT 'H2' AS HandlerId;

  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLSTATE '01000', 1249
    BEGIN
      DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
        SELECT 'H3' AS HandlerId;

      DECLARE CONTINUE HANDLER FOR SQLWARNING
        SELECT 'H4' AS HandlerId;

      BEGIN
        SELECT 'H5' AS HandlerId;

        SELECT 'S3' AS SignalId;
        SIGNAL SQLSTATE 'HY000'; 

        SELECT 'S4' AS SignalId;
        SIGNAL SQLSTATE '22003'; 

        SELECT 'S5' AS SignalId;
        SIGNAL SQLSTATE '01000' SET MYSQL_ERRNO = 1249; 
      END;
    END;

    SELECT 'S6' AS SignalId;
    SIGNAL SQLSTATE 'HY000'; 

    SELECT 'S7' AS SignalId;
    SIGNAL SQLSTATE '22003'; 

    SELECT 'S8' AS SignalId;
    SIGNAL SQLSTATE '01000' SET MYSQL_ERRNO = 1249; 
  END;

  SELECT 'S1' AS SignalId;
  SIGNAL SQLSTATE 'HY000'; 

  SELECT 'S2' AS SignalId;
  SIGNAL SQLSTATE '01000' SET MYSQL_ERRNO = 1249; 
END|

--echo
CALL p11()|

--echo
--echo 
--echo

CREATE PROCEDURE p12()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLSTATE '01001'
  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLSTATE '01001'
    BEGIN
      DECLARE CONTINUE HANDLER FOR SQLSTATE '01001'
      BEGIN
        DECLARE CONTINUE HANDLER FOR SQLSTATE '01001'
        BEGIN
          DECLARE CONTINUE HANDLER FOR SQLSTATE '01001'
          BEGIN
            SELECT 'H1:5' AS HandlerId;
            SIGNAL SQLSTATE '01002';
          END;
          SELECT 'H1:4' AS HandlerId;
          SIGNAL SQLSTATE '01001';
        END;
        SELECT 'H1:3' AS HandlerId;
        SIGNAL SQLSTATE '01001';
      END;
      SELECT 'H1:2' AS HandlerId;
      SIGNAL SQLSTATE '01001';
    END;
    SELECT 'H1:1' AS HandlerId;
    SIGNAL SQLSTATE '01001';
  END;

  

  DECLARE CONTINUE HANDLER FOR SQLSTATE '01002'
    SELECT 'OK' AS Msg;

  

  BEGIN

    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
      DECLARE CONTINUE HANDLER FOR SQLWARNING
      BEGIN
        DECLARE CONTINUE HANDLER FOR SQLWARNING
        BEGIN
          DECLARE CONTINUE HANDLER FOR SQLWARNING
          BEGIN
            DECLARE CONTINUE HANDLER FOR SQLWARNING
            BEGIN
              SELECT 'H2:5' AS HandlerId;
              SIGNAL SQLSTATE '01001';
            END;
            SELECT 'H2:4' AS HandlerId;
            SIGNAL SQLSTATE '01000';
          END;
          SELECT 'H2:3' AS HandlerId;
          SIGNAL SQLSTATE '01000';
        END;
        SELECT 'H2:2' AS HandlerId;
        SIGNAL SQLSTATE '01000';
      END;
      SELECT 'H2:1' AS HandlerId;
      SIGNAL SQLSTATE '01000';
    END;

    

    SELECT 'Throw 01000' AS Msg;
    SIGNAL SQLSTATE '01000';
  END;

END|

--echo
CALL p12()|

--echo
--echo 
--echo 
--echo

CREATE PROCEDURE p13()
BEGIN
  
  DECLARE CONTINUE HANDLER FOR SQLWARNING
  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
      DECLARE EXIT HANDLER FOR SQLWARNING
      BEGIN
        SELECT 'EXIT handler 3' AS Msg;
      END;

      SELECT 'CONTINUE handler 2: 1' AS Msg;
      SIGNAL SQLSTATE '01000';
      SELECT 'CONTINUE handler 2: 2' AS Msg;
    END;

    SELECT 'CONTINUE handler 1: 1' AS Msg;
    SIGNAL SQLSTATE '01000';
    SELECT 'CONTINUE handler 1: 2' AS Msg;
  END;

  SELECT 'Throw 01000' AS Msg;
  SIGNAL SQLSTATE '01000';
END|

--echo
CALL p13()|

delimiter ;|

--echo
--echo 
--echo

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
DROP PROCEDURE p13;

--echo
--echo 
--echo
SET sql_mode = 'NO_ENGINE_SUBSTITUTION';
--disable_warnings
DROP FUNCTION IF EXISTS f1;
DROP TABLE IF EXISTS t1;
--enable_warnings

CREATE TABLE t1(msg VARCHAR(255));

delimiter;
--#
-- source: t/sp-error.test:3303
CREATE FUNCTION f1() RETURNS INT
BEGIN

  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION               
  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION             
    BEGIN
      INSERT INTO t1 VALUE('WRONG: Inside H2');
      RETURN 2;
    END;

    INSERT INTO t1 VALUE('CORRECT: Inside H1');
    RETURN 1;
  END;

  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLWARNING               
    BEGIN
      INSERT INTO t1 VALUE('WRONG: Inside H3');
      RETURN 3;
    END;

    INSERT INTO t1 VALUE('CORRECT: Calling f1()');
    RETURN f1(); 
  END;

  INSERT INTO t1 VALUE('WRONG: Returning 10');
  RETURN 10;

END|

delimiter ;|

--echo
SELECT f1();
--echo
SELECT * FROM t1;
--echo

DROP FUNCTION f1;
DROP TABLE t1;


--echo
--echo 
--echo

--disable_warnings
DROP TABLE IF EXISTS t1;
DROP TABLE IF EXISTS t2;
DROP PROCEDURE IF EXISTS p1;
DROP PROCEDURE IF EXISTS p2;
DROP PROCEDURE IF EXISTS p3;
DROP PROCEDURE IF EXISTS p4;
DROP PROCEDURE IF EXISTS p5;
--enable_warnings

CREATE TABLE t1(a CHAR, b CHAR, c CHAR);
CREATE TABLE t2(a SMALLINT, b SMALLINT, c SMALLINT);

delimiter;
--#
-- source: t/sp-error.test:3371
CREATE PROCEDURE p1()
BEGIN
  DECLARE EXIT HANDLER FOR SQLWARNING
    SELECT 'Warning caught' AS msg;

  
  
  

  INSERT INTO t1 VALUES('qqqq', 'ww', 'eee');

  

  INSERT INTO t1 VALUES('zzz', 'xx', 'yyyy');
END|

--echo
CALL p1()|
--echo
SELECT * FROM t1|

--echo
--echo 
--echo 
--echo

CREATE PROCEDURE p2()
BEGIN
  DECLARE CONTINUE HANDLER FOR 1292
    SELECT 'Warning 1292 caught' AS msg;

  
  
  
  

  INSERT INTO t2
  SELECT
    CAST(CONCAT(CAST('1X' AS UNSIGNED INTEGER), '999999XX') AS SIGNED INTEGER),
    CAST(CONCAT(CAST('2X' AS UNSIGNED INTEGER), '999999XX') AS SIGNED INTEGER),
    CAST(CONCAT(CAST('3X' AS UNSIGNED INTEGER), '999999XX') AS SIGNED INTEGER);
END|

--echo
CALL p2()|

--echo
--echo 
--echo 
--echo

CREATE PROCEDURE p3()
BEGIN
  DECLARE CONTINUE HANDLER FOR 1292
    SELECT 'Warning 1292 caught' AS msg;

  DECLARE CONTINUE HANDLER FOR 1264
    SELECT 'Warning 1264 caught' AS msg;

  
  
  
  

  INSERT INTO t2
  SELECT
    CAST(CONCAT(CAST('1X' AS UNSIGNED INTEGER), '999999XX') AS SIGNED INTEGER),
    CAST(CONCAT(CAST('2X' AS UNSIGNED INTEGER), '999999XX') AS SIGNED INTEGER),
    CAST(CONCAT(CAST('3X' AS UNSIGNED INTEGER), '999999XX') AS SIGNED INTEGER);
END|

--echo
CALL p3()|

--echo
--echo 
--echo

CREATE PROCEDURE p4()
BEGIN
  DECLARE CONTINUE HANDLER FOR 1292
    SELECT 'Warning 1292 caught' AS msg;

  DECLARE CONTINUE HANDLER FOR 1264
    SELECT 'Warning 1264 caught' AS msg;

  
  
  
  

  INSERT INTO t2
  SELECT
    CAST(999999 AS SIGNED INTEGER),
    CAST(CONCAT(CAST('2X' AS UNSIGNED INTEGER), '999999XX') AS SIGNED INTEGER),
    CAST(CONCAT(CAST('3X' AS UNSIGNED INTEGER), '999999XX') AS SIGNED INTEGER);
END|

--echo
CALL p4()|

--echo
--echo 
--echo 
--echo

CREATE PROCEDURE p5()
BEGIN
  DECLARE EXIT HANDLER FOR 1292
  BEGIN
    SELECT 'Handler for 1292' AS Msg;
    SIGNAL SQLSTATE '01000' SET MYSQL_ERRNO = 1234;
    SHOW WARNINGS;
  END;

  INSERT INTO t2
  SELECT
    CAST(999999 AS SIGNED INTEGER),
    CAST(CONCAT(CAST('2X' AS UNSIGNED INTEGER), '999999XX') AS SIGNED INTEGER),
    CAST(CONCAT(CAST('3X' AS UNSIGNED INTEGER), '999999XX') AS SIGNED INTEGER);
END|

--echo
CALL p5()|

--echo
--echo 
--echo 
--echo

CREATE PROCEDURE p6()
BEGIN
  DECLARE CONTINUE HANDLER FOR 1292
  BEGIN
    SHOW WARNINGS;
    SELECT 'Handler for 1292' Msg;
  END;

  INSERT INTO t2
  SELECT
    CAST(CONCAT(CAST('1X' AS UNSIGNED INTEGER), '999999XX') AS SIGNED INTEGER),
    CAST(CONCAT(CAST('2X' AS UNSIGNED INTEGER), '999999XX') AS SIGNED INTEGER),
    CAST(CONCAT(CAST('3X' AS UNSIGNED INTEGER), '999999XX') AS SIGNED INTEGER);
END|

--echo
CALL p6()|

delimiter ;|

--echo
DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP PROCEDURE p3;
DROP PROCEDURE p4;
DROP PROCEDURE p5;
DROP PROCEDURE p6;
DROP TABLE t1;
DROP TABLE t2;
SET sql_mode = default;
--echo
--echo 
--echo 
--echo 
--echo
SET sql_mode = 'NO_ENGINE_SUBSTITUTION';
--disable_warnings
DROP PROCEDURE IF EXISTS p1;
DROP PROCEDURE IF EXISTS p2;
--enable_warnings

delimiter;
--#
-- source: t/sp-error.test:3544
CREATE PROCEDURE p1()
BEGIN
  DECLARE var1 INTEGER DEFAULT 'string';
  DECLARE EXIT HANDLER FOR SQLWARNING SELECT 'H1';
END|

--echo
CALL p1()|
--echo

CREATE PROCEDURE p2()
BEGIN
  DECLARE EXIT HANDLER FOR SQLWARNING SELECT 'H2';
  CALL p1();
END|

--echo
CALL p2()|

delimiter ;|

--echo
DROP PROCEDURE p1;
DROP PROCEDURE p2;
SET sql_mode = default;

--echo 
--echo 
--echo 

--disable_warnings
DROP PROCEDURE IF EXISTS p1;
DROP PROCEDURE IF EXISTS p2;
--enable_warnings

delimiter;
--#
-- source: t/sp-error.test:3580
CREATE PROCEDURE p1()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION SELECT 'triggered p1';
  
  SIGNAL SQLSTATE 'HY000';
END|

CREATE PROCEDURE p2()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLWARNING SELECT 'triggered p2';
  
  SIGNAL SQLSTATE '01000';
END|
delimiter ;|

SET @old_max_error_count=  @@session.max_error_count;
SET SESSION max_error_count= 0;
CALL p1();
CALL p2();
SET SESSION max_error_count= @old_max_error_count;

DROP PROCEDURE p1;
DROP PROCEDURE p2;

--echo
--echo 
--echo 
--echo

--disable_warnings
DROP FUNCTION IF EXISTS f1;
DROP FUNCTION IF EXISTS f2;
DROP TABLE IF EXISTS t1;
--enable_warnings

--echo

CREATE TABLE t1 (a INT, b INT);
INSERT INTO t1 VALUES (1, 2);

delimiter;
--#
-- source: t/sp-external-binary.test:8
CREATE FUNCTION foo(x INTEGER) RETURNS INTEGER
DETERMINISTIC LANGUAGE JAVASCRIPT
AS $ $
  return x-1;
$ $ //

--error ER_PARSE_ERROR
CREATE PROCEDURE bar(a INTEGER)
DETERMINISTIC LANGUAGE JAVASCRIPT
AS $ $
  let b = a;
$ $ //

DELIMITER ;//
--#
-- source: t/sp-external.test:3134
CREATE PROCEDURE p1(in comment_text varchar(25)) LANGUAGE SQL
BEGIN
  PREPARE stmt FROM 'ALTER LIBRARY lib COMMENT ?';
  EXECUTE stmt USING comment_text;
END //
DELIMITER ;//

CREATE PROCEDURE p2() LANGUAGE SQL
ALTER LIBRARY lib COMMENT 'Comment from p2()';
CALL p2();
CREATE PROCEDURE p3() LANGUAGE SQL
SHOW CREATE LIBRARY lib;
--replace_column 5 <modified> 6 <created>
SHOW LIBRARY STATUS WHERE name = 'lib';
CALL p3();
CREATE PROCEDURE p4() LANGUAGE SQL
DROP LIBRARY lib;
CALL p4();
DROP PROCEDURE p2;
DROP PROCEDURE p3;
DROP PROCEDURE p4;

PREPARE stmt1 FROM 'CREATE LIBRARY lib LANGUAGE JAVASCRIPT AS $$ export function f(n) {return n} $$';
EXECUTE stmt1;
DROP LIBRARY lib;
EXECUTE stmt1;
--error ER_SP_ALREADY_EXISTS
EXECUTE stmt1;
PREPARE stmt2 FROM 'ALTER LIBRARY lib COMMENT "Comment from stmt2"';
EXECUTE stmt2;
PREPARE stmt3 FROM 'SHOW CREATE LIBRARY lib';
EXECUTE stmt3;
PREPARE stmt4 FROM 'DROP LIBRARY lib';
EXECUTE stmt4;
DROP PREPARE stmt1;
DROP PREPARE stmt2;
DROP PREPARE stmt3;
DROP PREPARE stmt4;

DELIMITER;
--#
-- source: t/sp-external.test:3174
CREATE PROCEDURE p1() LANGUAGE SQL
BEGIN
  PREPARE stmt1 FROM 'CREATE LIBRARY lib LANGUAGE JAVASCRIPT AS $$ export function f(n) {return n} $$';
  PREPARE stmt2 FROM 'ALTER LIBRARY lib COMMENT "Comment from p1.stmt2()"';
  PREPARE stmt3 FROM 'SHOW CREATE LIBRARY lib';
  PREPARE stmt4 FROM 'DROP LIBRARY lib';
  EXECUTE stmt1;
  EXECUTE stmt2;
  EXECUTE stmt3;
  EXECUTE stmt4;
END //

CALL p1()//

DROP PREPARE stmt1//
DROP PREPARE stmt2//
DROP PREPARE stmt3//
DROP PREPARE stmt4//
DROP PROCEDURE p1//

CREATE PROCEDURE p1() LANGUAGE SQL
BEGIN
  PREPARE stmt1 FROM 'CREATE LIBRARY lib LANGUAGE JAVASCRIPT AS $$ export function f(n) {return n} $$';
  PREPARE stmt2 FROM 'ALTER LIBRARY lib COMMENT "p1.stmt2 again"';
  PREPARE stmt3 FROM 'SHOW CREATE LIBRARY lib';
  PREPARE stmt4 FROM 'DROP LIBRARY lib';
  EXECUTE stmt1;
  EXECUTE stmt2;
  EXECUTE stmt3;
END//

CALL p1()//
EXECUTE stmt4//

DROP PREPARE stmt1//
DROP PREPARE stmt2//
DROP PREPARE stmt3//
DROP PREPARE stmt4//
DROP PROCEDURE p1//

CREATE PROCEDURE p1() LANGUAGE SQL
BEGIN
  PREPARE stmt1 FROM 'CREATE LIBRARY lib LANGUAGE JAVASCRIPT COMMENT "Created Comment" AS $$ export function f(n) {return n} $$';
  PREPARE stmt2 FROM 'ALTER LIBRARY lib COMMENT "Comment Changed"';
  PREPARE stmt3 FROM 'SHOW CREATE LIBRARY lib';
  PREPARE stmt4 FROM 'DROP LIBRARY lib';
  EXECUTE stmt1;
  EXECUTE stmt2;
  EXECUTE stmt3;
END//

CALL p1()//
EXECUTE stmt4//

DROP PREPARE stmt1//
DROP PREPARE stmt2//
DROP PREPARE stmt3//
DROP PREPARE stmt4//
DROP PROCEDURE p1//

CREATE PROCEDURE p1() LANGUAGE SQL
BEGIN
  PREPARE stmt1 FROM 'CREATE LIBRARY lib LANGUAGE JAVASCRIPT AS $$ export function f(n) {return n} $$';
  PREPARE stmt2 FROM 'DROP LIBRARY lib';
  EXECUTE stmt1;
  EXECUTE stmt2;
  DROP PREPARE stmt1;
  DROP PREPARE stmt2;
END//

CALL p1()//
--echo 
CALL p1()//
CALL p1()//
DROP PROCEDURE p1//

CREATE PROCEDURE p1()
BEGIN
  PREPARE create_stmt FROM 'CREATE LIBRARY js_lib LANGUAGE JAVASCRIPT AS $$ export function foo() {return -1} $$;';
  EXECUTE create_stmt;
  DEALLOCATE PREPARE create_stmt;
  PREPARE alter_stmt FROM 'ALTER LIBRARY js_lib COMMENT "DEALLOCATED comment";';
  EXECUTE alter_stmt;
  DEALLOCATE PREPARE alter_stmt;
END//
CALL p1()//
--echo 
DROP LIBRARY js_lib//
CALL p1()//
--error ER_SP_ALREADY_EXISTS
CALL p1()//
DROP PROCEDURE p1//
SHOW CREATE LIBRARY js_lib//

CREATE PROCEDURE p1()
BEGIN
  PREPARE drop_stmt FROM 'DROP LIBRARY js_lib;';
  EXECUTE drop_stmt;
  DEALLOCATE PREPARE drop_stmt;
END//
CALL p1()//
DROP PROCEDURE p1//

DELIMITER ;//

--echo 
CREATE PROCEDURE db2.p1() LANGUAGE SQL
CREATE LIBRARY lib LANGUAGE JAVASCRIPT
AS $$ export function f(n) {return n} $$;
CALL db2.p1();
CREATE PROCEDURE db2.p2() LANGUAGE SQL
ALTER LIBRARY lib COMMENT 'another DB';
CALL db2.p2();
CREATE PROCEDURE db2.p3() LANGUAGE SQL
SHOW CREATE LIBRARY lib;
CALL db2.p3();
CREATE PROCEDURE p3() LANGUAGE SQL
DROP LIBRARY db2.lib;
CALL p3();
DROP PROCEDURE db2.p1;
DROP PROCEDURE p3;

DROP DATABASE db2;

--echo 
CREATE DATABASE schema_891123456789212345678931234567894123456789512345678961234;
USE schema_891123456789212345678931234567894123456789512345678961234;
CREATE LIBRARY library_91123456789212345678931234567894123456789512345678961234 LANGUAGE JAVASCRIPT
AS 'export function f(n) {return n}';

USE test;

CREATE FUNCTION
function_1123456789212345678931234567894123456789512345678961234()
RETURNS INT LANGUAGE JAVASCRIPT
USING (schema_891123456789212345678931234567894123456789512345678961234.library_91123456789212345678931234567894123456789512345678961234 AS alias_7891123456789212345678931234567894123456789512345678961234)
AS $$ return 42 $$;
SHOW CREATE FUNCTION function_1123456789212345678931234567894123456789512345678961234;
DROP FUNCTION function_1123456789212345678931234567894123456789512345678961234;
DROP DATABASE schema_891123456789212345678931234567894123456789512345678961234;

CREATE DATABASE schema_1_1123456789212345678931234567894123456789512345678961234;
CREATE DATABASE schema_2_1123456789212345678931234567894123456789512345678961234;
CREATE DATABASE schema_3_1123456789212345678931234567894123456789512345678961234;
CREATE DATABASE schema_4_1123456789212345678931234567894123456789512345678961234;
CREATE DATABASE schema_5_1123456789212345678931234567894123456789512345678961234;
CREATE DATABASE schema_6_1123456789212345678931234567894123456789512345678961234;
CREATE DATABASE schema_7_1123456789212345678931234567894123456789512345678961234;
CREATE DATABASE schema_8_1123456789212345678931234567894123456789512345678961234;
CREATE DATABASE schema_9_1123456789212345678931234567894123456789512345678961234;
CREATE DATABASE schema_0_1123456789212345678931234567894123456789512345678961234;
CREATE LIBRARY schema_1_1123456789212345678931234567894123456789512345678961234.library_1_123456789212345678931234567894123456789512345678961234
LANGUAGE JAVASCRIPT
AS 'export function f(n) {return n}';
CREATE LIBRARY schema_2_1123456789212345678931234567894123456789512345678961234.library_2_123456789212345678931234567894123456789512345678961234
LANGUAGE JAVASCRIPT
AS 'export function f(n) {return n}';
CREATE LIBRARY schema_3_1123456789212345678931234567894123456789512345678961234.library_3_123456789212345678931234567894123456789512345678961234
LANGUAGE JAVASCRIPT
AS 'export function f(n) {return n}';
CREATE LIBRARY schema_4_1123456789212345678931234567894123456789512345678961234.library_4_123456789212345678931234567894123456789512345678961234
LANGUAGE JAVASCRIPT
AS 'export function f(n) {return n}';
CREATE LIBRARY schema_5_1123456789212345678931234567894123456789512345678961234.library_5_123456789212345678931234567894123456789512345678961234
LANGUAGE JAVASCRIPT
AS 'export function f(n) {return n}';
CREATE LIBRARY schema_6_1123456789212345678931234567894123456789512345678961234.library_6_123456789212345678931234567894123456789512345678961234
LANGUAGE JAVASCRIPT
AS 'export function f(n) {return n}';
CREATE LIBRARY schema_7_1123456789212345678931234567894123456789512345678961234.library_7_123456789212345678931234567894123456789512345678961234
LANGUAGE JAVASCRIPT
AS 'export function f(n) {return n}';
CREATE LIBRARY schema_8_1123456789212345678931234567894123456789512345678961234.library_8_123456789212345678931234567894123456789512345678961234
LANGUAGE JAVASCRIPT
AS 'export function f(n) {return n}';
CREATE LIBRARY schema_9_1123456789212345678931234567894123456789512345678961234.library_9_123456789212345678931234567894123456789512345678961234
LANGUAGE JAVASCRIPT
AS 'export function f(n) {return n}';
CREATE LIBRARY schema_0_1123456789212345678931234567894123456789512345678961234.library_0_123456789212345678931234567894123456789512345678961234
LANGUAGE JAVASCRIPT
AS 'export function f(n) {return n}';

--echo 
CREATE FUNCTION
function_2123456789212345678931234567894123456789512345678961234()
RETURNS INT LANGUAGE JAVASCRIPT
USING (
  schema_1_1123456789212345678931234567894123456789512345678961234.library_1_123456789212345678931234567894123456789512345678961234 AS alias_1_91123456789212345678931234567894123456789512345678961234,
  schema_2_1123456789212345678931234567894123456789512345678961234.library_2_123456789212345678931234567894123456789512345678961234 AS alias_2_91123456789212345678931234567894123456789512345678961234,
  schema_3_1123456789212345678931234567894123456789512345678961234.library_3_123456789212345678931234567894123456789512345678961234 AS alias_3_91123456789212345678931234567894123456789512345678961234,
  schema_4_1123456789212345678931234567894123456789512345678961234.library_4_123456789212345678931234567894123456789512345678961234 AS alias_4_91123456789212345678931234567894123456789512345678961234,
  schema_5_1123456789212345678931234567894123456789512345678961234.library_5_123456789212345678931234567894123456789512345678961234 AS alias_5_91123456789212345678931234567894123456789512345678961234,
  schema_6_1123456789212345678931234567894123456789512345678961234.library_6_123456789212345678931234567894123456789512345678961234 AS alias_6_91123456789212345678931234567894123456789512345678961234,
  schema_7_1123456789212345678931234567894123456789512345678961234.library_7_123456789212345678931234567894123456789512345678961234 AS alias_7_91123456789212345678931234567894123456789512345678961234,
  schema_8_1123456789212345678931234567894123456789512345678961234.library_8_123456789212345678931234567894123456789512345678961234 AS alias_8_91123456789212345678931234567894123456789512345678961234,
  schema_9_1123456789212345678931234567894123456789512345678961234.library_9_123456789212345678931234567894123456789512345678961234 AS alias_9_91123456789212345678931234567894123456789512345678961234,
  schema_0_1123456789212345678931234567894123456789512345678961234.library_0_123456789212345678931234567894123456789512345678961234 AS alias_0_91123456789212345678931234567894123456789512345678961234
) AS $$ return 42 $$;
SHOW CREATE FUNCTION function_2123456789212345678931234567894123456789512345678961234;
SELECT * FROM INFORMATION_SCHEMA.ROUTINE_LIBRARIES
ORDER BY ROUTINE_SCHEMA, ROUTINE_NAME, ROUTINE_TYPE, LIBRARY_CATALOG, LIBRARY_SCHEMA, LIBRARY_NAME, LIBRARY_VERSION;
DROP FUNCTION function_2123456789212345678931234567894123456789512345678961234;

--echo 
CREATE LIBRARY deleted_library LANGUAGE JAVASCRIPT
AS 'export function f(n) {return n}';
CREATE FUNCTION orphaned_function() RETURNS INT LANGUAGE JAVASCRIPT USING (deleted_library)
AS 'return deleted_library.f(42)';
DROP LIBRARY deleted_library;
SHOW CREATE FUNCTION orphaned_function;
SHOW WARNINGS;
DROP FUNCTION orphaned_function;

DROP DATABASE schema_1_1123456789212345678931234567894123456789512345678961234;
DROP DATABASE schema_2_1123456789212345678931234567894123456789512345678961234;
DROP DATABASE schema_3_1123456789212345678931234567894123456789512345678961234;
DROP DATABASE schema_4_1123456789212345678931234567894123456789512345678961234;
DROP DATABASE schema_5_1123456789212345678931234567894123456789512345678961234;
DROP DATABASE schema_6_1123456789212345678931234567894123456789512345678961234;
DROP DATABASE schema_7_1123456789212345678931234567894123456789512345678961234;
DROP DATABASE schema_8_1123456789212345678931234567894123456789512345678961234;
DROP DATABASE schema_9_1123456789212345678931234567894123456789512345678961234;
DROP DATABASE schema_0_1123456789212345678931234567894123456789512345678961234;

SHOW STATUS LIKE 'Com%library';
--#
-- source: t/sp-fib.test:7
create table t3 ( f bigint unsigned not null );
--#
-- source: t/sp-fib.test:13
drop procedure if exists fib;
--#
-- source: t/sp-fib.test:19
create procedure fib(n int unsigned)
begin
  if n > 1 then
    begin
      declare x, y bigint unsigned;
      declare c cursor for select f from t3 order by f desc limit 2;
      open c;
      fetch c into y;
      fetch c into x;
      insert into t3 values (x+y);
      call fib(n-1);
      
      
      close c;
    end;
  end if;
end|


set @@max_sp_recursion_depth= 20|

insert into t3 values (0), (1)|






call fib(4)|

select * from t3 order by f asc|

drop table t3|
drop procedure fib|
set @@max_sp_recursion_depth= 0|
--#
-- source: t/sp-library-binary.test:36
CREATE LIBRARY binary_library_binary_neg LANGUAGE WASM
AS _binary b'01210';
--#
-- source: t/sp-library-binary.test:39
CREATE LIBRARY binary_library_hex_neg LANGUAGE WASM
AS _binary X'ABCDEFGH';
--#
-- source: t/sp-library-binary.test:42
CREATE LIBRARY binary_library_null LANGUAGE WASM
AS _binary NULL;
--#
-- source: t/sp-library-binary.test:45
CREATE LIBRARY binary_library_null LANGUAGE WASM
AS NULL;
--#
-- source: t/sp-library-binary.test:48
CREATE LIBRARY binary_library_neg LANGUAGE WASM
AS 0xABCDEFGH;
--#
-- source: t/sp-library-binary.test:54
SELECT * FROM INFORMATION_SCHEMA.LIBRARIES
WHERE LIBRARY_SCHEMA = 'test'
ORDER BY LIBRARY_NAME;
--#
-- source: t/sp-library-binary.test:72
SELECT * FROM INFORMATION_SCHEMA.LIBRARIES
WHERE LIBRARY_SCHEMA = 'test';
--#
-- source: t/sp-library-count.test:5
CREATE DATABASE counting;
--#
-- source: t/sp-library-count.test:6
USE counting;
--#
-- source: t/sp-library-count.test:18
SHOW STATUS LIKE 'Com%library';
--#
-- source: t/sp-library-count.test:21
CREATE LIBRARY library_with_error
COMMENT 'my comment'
AS $$
  export function foo() {return 1}
$$;
--#
-- source: t/sp-library-count.test:51
ALTER LIBRARY lib1 LANGUAGE JAVASCRIPT;
--#
-- source: t/sp-library-count.test:77
SHOW CREATE FUNCTION f2;
--#
-- source: t/sp-library-count.test:79
SHOW STATUS LIKE 'Com%function';
--#
-- source: t/sp-library-count.test:82
CREATE FUNCTION function_with_error(n INTEGER) RETURNS INTEGER LANGUAGE JAVASCRIPT
USING (lib1 AS lib2)
USING (lib3)
AS $$ return lib2.f(n) $$;
--#
-- source: t/sp-library-count.test:87
SHOW CREATE FUNCTION function_with_error;
--#
-- source: t/sp-library-count.test:100
ALTER FUNCTION f1 COMMENT "Updated Function's Comment";
--#
-- source: t/sp-library-count.test:102
ALTER FUNCTION f2 COMMENT "Updated Function's Comment";
--#
-- source: t/sp-library-count.test:108
ALTER FUNCTION function_with_error COMMENT "Updated Function's Comment";
--#
-- source: t/sp-library-count.test:118
ALTER FUNCTION f1 COMMENT "Updated Function's Comment" UNKNOWN_ARGUMENT;
--#
-- source: t/sp-library-count.test:124
DROP DATABASE counting;
--#
-- source: t/sp-lock.test:32
drop procedure if exists p4;
--#
-- source: t/sp-lock.test:40
savepoint sv;
--#
-- source: t/sp-lock.test:43
rollback to savepoint sv;
--#
-- source: t/sp-lock.test:49
alter procedure p1 comment 'changed comment';
--#
-- source: t/sp-lock.test:65
create function f1() returns int return 1;
--#
-- source: t/sp-lock.test:73
alter function f1 comment 'new comment';
--#
-- source: t/sp-lock.test:95
create procedure p2() begin end;
--#
-- source: t/sp-lock.test:101
create function f2() returns int return 1;
--#
-- source: t/sp-lock.test:103
alter function f1 comment 'changed comment';
--#
-- source: t/sp-lock.test:811
create function f1() returns int
begin
  call p1();
  return 1;
end|
create procedure p1() 
begin
  create view v1 as select 1;
  drop view v1;
  select f1() into @var;
  set @exec_count=@exec_count+1;
end|
delimiter ;|
set @exec_count=0;
--error ER_SP_RECURSION_LIMIT
call p1();
select @exec_count;
set @@session.max_sp_recursion_depth=5;
set @exec_count=0;
--error ER_COMMIT_NOT_ALLOWED_IN_SF_OR_TRG
call p1();
select @exec_count;
drop procedure p1;
drop function f1;
set @@session.max_sp_recursion_depth=default;

--echo 
connection con1;
disconnect con1;
--source include/wait_until_disconnected.inc
--echo 
connection con2;
disconnect con2;
--source include/wait_until_disconnected.inc
--echo 
connection con3;
disconnect con3;
--source include/wait_until_disconnected.inc
--echo 
connection default;


--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

delimiter;
--#
-- source: t/sp-no-code.test:8
show procedure code foo;
--#
-- source: t/sp-no-code.test:11
show function code foo;
--#
-- source: t/sp-prelocking.test:12
drop procedure if exists sp1;
--#
-- source: t/sp-prelocking.test:13
drop procedure if exists sp2;
--#
-- source: t/sp-prelocking.test:14
drop procedure if exists sp3;
--#
-- source: t/sp-prelocking.test:15
drop procedure if exists sp4;
--#
-- source: t/sp-prelocking.test:25
use mysqltest//
create procedure sp1 () 
begin
  drop table if exists t1;
  select 1 as "my-col";
end;
//
delimiter ;//

select database();
call sp1();
select database();

use test;
select database();
call mysqltest.sp1();
select database();

drop procedure mysqltest.sp1;
drop database mysqltest;



delimiter;
--#
-- source: t/sp-prelocking.test:49
create procedure sp1() 
begin 
  create table t1 (a int); 
  insert into t1 values (10); 
end//

create procedure sp2()
begin
  create table t2(a int);
  insert into t2 values(1);
  call sp1();
end//

create function f1() returns int
begin 
  return (select max(a) from t1);
end//

create procedure sp3()
begin 
  call sp1();
  select 'func', f1();
end//

delimiter ;//

call sp1();
select 't1',a from t1;

drop table t1;
call sp2();
select 't1',a from t1;
select 't2',a from t2;
drop table t1, t2;

call sp3();
select 't1',a from t1;

drop table t1;

drop procedure sp1;
drop procedure sp2;
drop procedure sp3;
drop function f1;

delimiter;
--#
-- source: t/sp-prelocking.test:95
create procedure sp1()
begin
  create temporary table t2(a int);
  insert into t2 select * from t1;
end//

create procedure sp2()
begin
  create temporary table t1 (a int);
  insert into t1 values(1);
  call sp1();
  select 't1', a from t1;
  select 't2', a from t2;
  drop table t1;
  drop table t2;
end//

delimiter ;//
call sp2();

drop procedure sp1;
drop procedure sp2;


create table t1 (a int);
insert into t1 values(1),(2);
create table t2 as select * from t1;
create table t3 as select * from t1;
create table t4 as select * from t1;
delimiter;
--#
-- source: t/sp-prelocking.test:125
create procedure sp1(a int)
begin
  select a;
end //

create function f1() returns int
begin
  return (select max(a) from t1);
end //

delimiter ;//

CALL sp1(f1());


delimiter;
--#
-- source: t/sp-prelocking.test:141
create procedure sp2(a int)
begin
  select * from t3;
  select a;
end //

create procedure sp3()
begin 
  select * from t1;
  call sp2(5);
end //

create procedure sp4()
begin 
  select * from t2;
  call sp3();
end //

delimiter ;//
call sp4();

drop procedure sp1;
drop procedure sp2;
drop procedure sp3;
drop procedure sp4;
drop function f1;


--disable_warnings
drop view if exists v1;
--enable_warnings
delimiter;
--#
-- source: t/sp-prelocking.test:174
create function f1(ab int) returns int
begin
  declare i int;
  set i= (select max(a) from t1 where a < ab) ;
  return i;
end //

create function f2(ab int) returns int
begin
  declare i int;
  set i= (select max(a) from t2 where a < ab) ;
  return i;
end //

create view v1 as 
  select t3.a as x, t4.a as y, f2(3) as z
  from t3, t4 where t3.a = t4.a //

create procedure sp1()
begin
  declare a int;
  set a= (select f1(4) + count(*) A from t1, v1);
end //


create function f3() returns int
begin
  call sp1();
  return 1;
end //

call sp1() //

select f3() //
select f3() //

call sp1() //


drop procedure sp1//
drop function f3//

create procedure sp1() 
begin 
  declare x int;
  declare c cursor for select f1(3) + count(*) from v1;
  open c;
  fetch c into x;
end;//

create function f3() returns int
begin
  call sp1();
  return 1;
end //

call sp1() //
call sp1() //

select f3() //
call sp1() //

delimiter ;//
drop view v1;
drop table t1,t2,t3,t4;
drop function f1;
drop function f2;
drop function f3;
drop procedure sp1;






--disable_warnings
drop table if exists t1;
drop view if exists v1, v2, v3;
drop function if exists bug15683;
--enable_warnings
create table t1 (f1 bigint, f2 varchar(20), f3 bigint);
insert into t1 set f1 = 1, f2 = 'schoenenbourg', f3 = 1;
create view v1 as select 1 from t1 union all select 1;
create view v2 as select 1 from v1;
create view v3 as select 1 as f1 from v2;

delimiter |;
create function bug15683() returns bigint
begin
return (select count(*) from v3);
end|
delimiter ;|

prepare stmt from "select bug15683()";
execute stmt;
execute stmt;
deallocate prepare stmt;
drop table t1;
drop view v1, v2, v3;
drop function bug15683;






--disable_warnings
drop table if exists t1, t2, t3;
drop function if exists bug19634;
--enable_warnings
create table t1 (id int, data int);
create table t2 (id int);
create table t3 (data int);
create function bug19634() returns int return (select count(*) from t3);
prepare stmt from "delete t1 from t1, t2 where t1.id = t2.id and bug19634()";

execute stmt;
execute stmt;
deallocate prepare stmt;

create trigger t1_bi before delete on t1 for each row insert into t3 values (old.data);
prepare stmt from "delete t1 from t1, t2 where t1.id = t2.id";

execute stmt;
execute stmt;
deallocate prepare stmt;

drop function bug19634;
drop table t1, t2, t3;





--disable_warnings
drop table if exists bug_27907_logs;
drop table if exists bug_27907_t1;
--enable_warnings

create table bug_27907_logs (a int);
create table bug_27907_t1 (a int);

delimiter |;

create trigger bug_27907_t1_ai after insert on bug_27907_t1
for each row
begin
  insert into bug_27907_logs (a) values (1);
end|

delimiter ;|

drop table bug_27907_logs;




--error ER_NO_SUCH_TABLE
insert into bug_27907_t1(a) values (1);

drop table bug_27907_t1;

--echo
--echo Bug
--echo inconsistent behavior
--echo
--echo Add a test case, the bug itself was fixed by the patch for
--echo Bug
--echo
--disable_warnings
drop table if exists t1;
drop function if exists f_bug22427;
--enable_warnings
create table t1 (i int);
insert into t1 values (1);
create function f_bug22427() returns int return (select max(i) from t1);
select f_bug22427();


create table if not exists t1 select f_bug22427() as i;
--error ER_TABLE_EXISTS_ERROR
create table t1 select f_bug22427() as i;
drop table t1;
drop function f_bug22427;

--echo 
--echo 
--echo 
--disable_warnings
DROP table IF EXISTS t1,t2;
--enable_warnings
CREATE TABLE t1 (c1 INT);
CREATE TABLE t2 (c2 INT);
INSERT INTO t1 VALUES (1);
INSERT INTO t2 VALUES (2);
DELIMITER;
--#
-- source: t/sp-prelocking.test:370
CREATE TRIGGER t1_ai AFTER INSERT ON t1 FOR EACH ROW
BEGIN
UPDATE t2 SET c2= c2 + 1;
END//
DELIMITER ;//
--echo 
--echo 
LOCK TABLE t1 WRITE;
INSERT INTO t1 VALUES (3);
UNLOCK TABLES;
LOCK TABLE t1 READ;
--error ER_TABLE_NOT_LOCKED
INSERT INTO t2 values(4);
UNLOCK TABLES;
SELECT * FROM t1;
SELECT * FROM t2;
DROP TRIGGER t1_ai;
DROP TABLE t1, t2;

--echo End of 5.0 tests

--echo 
--echo 
--echo 

CREATE TABLE t1 SELECT 1 AS fld1, 'A' AS fld2;
CREATE TABLE t2 (fld3 INT, fld4 CHAR(1));

CREATE VIEW v1 AS SELECT * FROM t1;

CREATE TRIGGER t1_au AFTER UPDATE ON t1
FOR EACH ROW INSERT INTO t2 VALUES (new.fld1, new.fld2);

DELIMITER !;
CREATE FUNCTION f1() RETURNS INT
BEGIN
 UPDATE v1 SET fld2='B' WHERE fld1=1;
 RETURN row_count();
END !
DELIMITER ;!

--echo 
SELECT f1();

DROP FUNCTION f1;
DROP VIEW v1;
DROP TABLE t1,t2;

--echo 
--echo 
--echo 
CREATE FUNCTION f1() RETURNS INT RETURN 1;
CREATE TEMPORARY TABLE tmp1(a INT);
PREPARE stmt1 FROM "CREATE TEMPORARY TABLE tmp2 AS SELECT b FROM (SELECT f1() AS b FROM tmp1) AS t";
--echo 
EXECUTE stmt1;
DROP TEMPORARY TABLES tmp1, tmp2;
DEALLOCATE PREPARE stmt1;
DROP FUNCTION f1;
--#
-- source: t/sp-prelocking_cs.test:11
create database mysqltest_A;
--#
-- source: t/sp-prelocking_cs.test:12
use mysqltest_A;
--#
-- source: t/sp-prelocking_cs.test:14
create trigger trg before insert on t1 for each row
  insert into test.t1 values (1);
--#
-- source: t/sp-prelocking_cs.test:16
create database mysqltest_a;
--#
-- source: t/sp-prelocking_cs.test:17
use mysqltest_a;
--#
-- source: t/sp-prelocking_cs.test:19
create trigger trg before insert on t2 for each row
  insert into test.t2 values (1);
--#
-- source: t/sp-prelocking_cs.test:23
create function f1() returns int
begin
  insert into mysqltest_A.t1 values (1);
  insert into mysqltest_a.t2 values (1);
  return 0;
end|
delimiter ;|


select f1();
drop database mysqltest_A;
drop database mysqltest_a;
drop tables t1, t2;
drop function f1;
--#
-- source: t/sp-security.test:8
create table mysql.db_copy as select * from mysql.db;
--#
-- source: t/sp-security.test:9
delete from mysql.db where host='%';
--#
-- source: t/sp-security.test:24
create user user1@localhost;
--#
-- source: t/sp-security.test:25
create user ''@'%';
--#
-- source: t/sp-security.test:26
create user user1;
--#
-- source: t/sp-security.test:27
delete from mysql.db;
--#
-- source: t/sp-security.test:29
insert into mysql.db select * from mysql.db_copy;
--#
-- source: t/sp-security.test:34
drop database if exists db1_secret;
--#
-- source: t/sp-security.test:37
create database db1_secret;
--#
-- source: t/sp-security.test:40
create procedure db1_secret.dummy() begin end;
--#
-- source: t/sp-security.test:41
drop procedure db1_secret.dummy;
--#
-- source: t/sp-security.test:43
use db1_secret;
--#
-- source: t/sp-security.test:45
create table t1 ( u varchar(64), i int );
--#
-- source: t/sp-security.test:46
insert into t1 values('test', 0);
--#
-- source: t/sp-security.test:49
create procedure stamp(i int)
  insert into db1_secret.t1 values (user(), i);
--#
-- source: t/sp-security.test:52
show procedure status like 'stamp';
--#
-- source: t/sp-threads.test:19
create table t1 (s1 int, s2 int, s3 int);
--#
-- source: t/sp-threads.test:22
create procedure bug4934()
begin
   insert into t1 values (1,0,1);
end//
delimiter ;//


connection con2root;
use test;

call bug4934();
select * from t1;


connection con1root;

drop table t1;
create table t1 (s1 int, s2 int, s3 int);

drop procedure bug4934;
delimiter;
--#
-- source: t/sp-threads.test:43
create procedure bug4934()
begin
end//
delimiter ;//


connection con2root;

select * from t1;
call bug4934();
select * from t1;

connection con1root;

drop table t1;
drop procedure bug4934;





--disable_warnings
drop procedure if exists bug9486;
drop table if exists t1, t2;
--enable_warnings
create table t1 (id1 int, val int);
create table t2 (id2 int);

create procedure bug9486()
  update t1, t2 set val= 1 where id1=id2;
call bug9486();

connection con2root;
lock tables t2 write;
connection con1root;
send call bug9486();
connection con2root;
--sleep 2

--replace_column 1 
--replace_result "starting" STATE "init" STATE "cleaning up" STATE
--sorted_result
show processlist;
unlock tables;
connection con1root;
reap;

drop procedure bug9486;
drop table t1, t2;





--disable_warnings
drop procedure if exists bug11158;
--enable_warnings
create procedure bug11158() delete t1 from t1, t2 where t1.id = t2.id;
create table t1 (id int, j int);
insert into t1 values (1, 1), (2, 2);
create table t2 (id int);
insert into t2 values (1);

call bug11158();
select * from t1;


connection con2root;
lock tables t2 read;
connection con1root;
call bug11158();
connection con2root;
unlock tables;
connection con1root;

drop procedure bug11158;
drop table t1, t2;





--disable_warnings
drop function if exists bug11554;
drop view if exists v1;
--enable_warnings
create table t1 (i int);
create function bug11554 () returns int return 1;
create view v1 as select bug11554() as f;
connection con2root;

insert into t1 (select f from v1);

connection con1root;
drop function bug11554;
drop table t1;
drop view v1;



--disable_warnings
drop procedure if exists p1;
drop procedure if exists p2;
--enable_warnings

connection con1root;
delimiter |;
create table t1 (s1 int)|
create procedure p1() select * from t1|
create procedure p2()
begin
  insert into t1 values (1);
  call p1();
  select * from t1;
end|
delimiter ;|

connection con2root;
use test;
lock table t1 write;

connection con1root;
send call p2();

connection con3root;
use test;
drop procedure p1;
create procedure p1() select * from t1;

connection con2root;
unlock tables;

connection con1root;

reap;

drop procedure p1;
drop procedure p2;
drop table t1;










connection default;
disconnect con1root;
disconnect con2root;
disconnect con3root;


--source include/wait_until_count_sessions.inc
--#
-- source: t/sp-vars.test:12
DROP PROCEDURE IF EXISTS sp_vars_check_dflt;
--#
-- source: t/sp-vars.test:13
DROP PROCEDURE IF EXISTS sp_vars_check_assignment;
--#
-- source: t/sp-vars.test:14
DROP FUNCTION IF EXISTS sp_vars_check_ret1;
--#
-- source: t/sp-vars.test:15
DROP FUNCTION IF EXISTS sp_vars_check_ret2;
--#
-- source: t/sp-vars.test:16
DROP FUNCTION IF EXISTS sp_vars_check_ret3;
--#
-- source: t/sp-vars.test:17
DROP FUNCTION IF EXISTS sp_vars_check_ret4;
--#
-- source: t/sp-vars.test:18
DROP FUNCTION IF EXISTS sp_vars_div_zero;
--#
-- source: t/sp-vars.test:31
SET @@sql_mode = 'ansi';
--#
-- source: t/sp-vars.test:41
CALL sp_vars_check_dflt();
--#
-- source: t/sp-vars.test:43
CALL sp_vars_check_assignment();
--#
-- source: t/sp-vars.test:45
SELECT sp_vars_check_ret1();
--#
-- source: t/sp-vars.test:47
SELECT sp_vars_check_ret2();
--#
-- source: t/sp-vars.test:49
SELECT sp_vars_check_ret3();
--#
-- source: t/sp-vars.test:51
SELECT sp_vars_check_ret4();
--#
-- source: t/sp-vars.test:53
SELECT sp_vars_div_zero();
--#
-- source: t/sp-vars.test:58
SET @@sql_mode = 'traditional';
--#
-- source: t/sp-vars.test:83
DROP PROCEDURE sp_vars_check_dflt;
--#
-- source: t/sp-vars.test:84
DROP PROCEDURE sp_vars_check_assignment;
--#
-- source: t/sp-vars.test:85
DROP FUNCTION sp_vars_check_ret1;
--#
-- source: t/sp-vars.test:86
DROP FUNCTION sp_vars_check_ret2;
--#
-- source: t/sp-vars.test:87
DROP FUNCTION sp_vars_check_ret3;
--#
-- source: t/sp-vars.test:88
DROP FUNCTION sp_vars_check_ret4;
--#
-- source: t/sp-vars.test:89
DROP FUNCTION sp_vars_div_zero;
--#
-- source: t/sp-vars.test:158
CREATE PROCEDURE p1()
BEGIN
  DECLARE v1 BIT;
  DECLARE v2 BIT(1);
  DECLARE v3 BIT(3) DEFAULT b'101';
  DECLARE v4 BIT(64) DEFAULT 0x5555555555555555;
  DECLARE v5 BIT(3);
  DECLARE v6 BIT(64);
  DECLARE v7 BIT(8) DEFAULT 128;
  DECLARE v8 BIT(8) DEFAULT '128';
  DECLARE v9 BIT(8) DEFAULT ' 128';
  DECLARE v10 BIT(8) DEFAULT 'x 128';

  SET v1 = v4;
  SET v2 = 0;
  SET v5 = v4; 
  SHOW WARNINGS;
  SET v6 = v3; 

  SELECT HEX(v1);
  SELECT HEX(v2);
  SELECT HEX(v3);
  SELECT HEX(v4);
  SELECT HEX(v5);
  SELECT HEX(v6);
  SELECT HEX(v7);
  SELECT HEX(v8);
  SELECT HEX(v9);
  SELECT HEX(v10);
END|
delimiter ;|

CALL p1();





DROP PROCEDURE p1;










--echo
--echo -------------------------------------------------------------
--echo CASE expression tests.
--echo -------------------------------------------------------------
--echo





DROP PROCEDURE IF EXISTS p1;
DROP PROCEDURE IF EXISTS p2;
DROP TABLE IF EXISTS t1;





CREATE TABLE t1(log_msg VARCHAR(1024));

delimiter;
--#
-- source: t/sp-vars.test:229
CREATE PROCEDURE p1(arg VARCHAR(255))
BEGIN
  INSERT INTO t1 VALUES('p1: step1');

  CASE arg * 10
    WHEN 10 * 10 THEN
      INSERT INTO t1 VALUES('p1: case1: on 10');
    WHEN 10 * 10 + 10 * 10 THEN
      BEGIN
        CASE arg / 10
          WHEN 1 THEN
            INSERT INTO t1 VALUES('p1: case1: case2: on 1');
          WHEN 2 THEN
            BEGIN
              DECLARE i TINYINT DEFAULT 10;

              WHILE i > 0 DO
                INSERT INTO t1 VALUES(CONCAT('p1: case1: case2: loop: i: ', i));
                
                CASE MOD(i, 2)
                  WHEN 0 THEN
                    INSERT INTO t1 VALUES('p1: case1: case2: loop: i is even');
                  WHEN 1 THEN
                    INSERT INTO t1 VALUES('p1: case1: case2: loop: i is odd');
                  ELSE
                    INSERT INTO t1 VALUES('p1: case1: case2: loop: ERROR');
                END CASE;
                    
                SET i = i - 1;
              END WHILE;
            END;
          ELSE
            INSERT INTO t1 VALUES('p1: case1: case2: ERROR');
        END CASE;

        CASE arg
          WHEN 10 THEN
            INSERT INTO t1 VALUES('p1: case1: case3: on 10');
          WHEN 20 THEN
            INSERT INTO t1 VALUES('p1: case1: case3: on 20');
          ELSE
            INSERT INTO t1 VALUES('p1: case1: case3: ERROR');
        END CASE;
      END;
    ELSE
      INSERT INTO t1 VALUES('p1: case1: ERROR');
  END CASE;

  CASE arg * 10
    WHEN 10 * 10 THEN
      INSERT INTO t1 VALUES('p1: case4: on 10');
    WHEN 10 * 10 + 10 * 10 THEN
      BEGIN
        CASE arg / 10
          WHEN 1 THEN
            INSERT INTO t1 VALUES('p1: case4: case5: on 1');
          WHEN 2 THEN
            BEGIN
              DECLARE i TINYINT DEFAULT 10;

              WHILE i > 0 DO
                INSERT INTO t1 VALUES(CONCAT('p1: case4: case5: loop: i: ', i));
                
                CASE MOD(i, 2)
                  WHEN 0 THEN
                    INSERT INTO t1 VALUES('p1: case4: case5: loop: i is even');
                  WHEN 1 THEN
                    INSERT INTO t1 VALUES('p1: case4: case5: loop: i is odd');
                  ELSE
                    INSERT INTO t1 VALUES('p1: case4: case5: loop: ERROR');
                END CASE;
                    
                SET i = i - 1;
              END WHILE;
            END;
          ELSE
            INSERT INTO t1 VALUES('p1: case4: case5: ERROR');
        END CASE;

        CASE arg
          WHEN 10 THEN
            INSERT INTO t1 VALUES('p1: case4: case6: on 10');
          WHEN 20 THEN
            INSERT INTO t1 VALUES('p1: case4: case6: on 20');
          ELSE
            INSERT INTO t1 VALUES('p1: case4: case6: ERROR');
        END CASE;
      END;
    ELSE
      INSERT INTO t1 VALUES('p1: case4: ERROR');
  END CASE;
END|

CREATE PROCEDURE p2()
BEGIN
  DECLARE i TINYINT DEFAULT 3;

  WHILE i > 0 DO
    IF MOD(i, 2) = 0 THEN
      SET @_test_session_var = 10;
    ELSE
      SET @_test_session_var = 'test';
    END IF;

    CASE @_test_session_var
      WHEN 10 THEN
        INSERT INTO t1 VALUES('p2: case: numerical type');
      WHEN 'test' THEN
        INSERT INTO t1 VALUES('p2: case: string type');
      ELSE
        INSERT INTO t1 VALUES('p2: case: ERROR');
    END CASE;

    SET i = i - 1;
  END WHILE;
END|

delimiter ;|

CALL p1(10);
CALL p1(20);

CALL p2();

SELECT * FROM t1;





DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP TABLE t1;







--echo
--echo -------------------------------------------------------------
--echo BUG
--echo -------------------------------------------------------------
--echo





--disable_warnings
DROP TABLE IF EXISTS t1;
DROP PROCEDURE IF EXISTS p1;
--enable_warnings





CREATE TABLE t1(col BIGINT UNSIGNED);

INSERT INTO t1 VALUE(18446744073709551614);

delimiter;
--#
-- source: t/sp-vars.test:393
CREATE PROCEDURE p1(IN arg BIGINT UNSIGNED)
BEGIN
  SELECT arg;
  SELECT * FROM t1;
  SELECT * FROM t1 WHERE col = arg;
END|
delimiter ;|

CALL p1(18446744073709551614);





DROP TABLE t1;
DROP PROCEDURE p1;







--echo
--echo -------------------------------------------------------------
--echo BUG
--echo -------------------------------------------------------------
--echo





--disable_warnings
DROP PROCEDURE IF EXISTS p1;
--enable_warnings





delimiter;
--#
-- source: t/sp-vars.test:435
CREATE PROCEDURE p1(x VARCHAR(10), y CHAR(3)) READS SQL DATA
BEGIN
  SELECT x, y;
END|
delimiter ;|

CALL p1('alpha', 'abc');
CALL p1('alpha', 'abcdef');





DROP PROCEDURE p1;










--echo
--echo -------------------------------------------------------------
--echo BUG
--echo -------------------------------------------------------------
--echo





--disable_warnings
DROP PROCEDURE IF EXISTS p1;
DROP TABLE IF EXISTS t1;
--enable_warnings





delimiter;
--#
-- source: t/sp-vars.test:479
CREATE PROCEDURE p1(x DATETIME)
BEGIN
  CREATE TABLE t1 SELECT x;
  SHOW CREATE TABLE t1;
  DROP TABLE t1;
END|
delimiter ;|

CALL p1(NOW());

CALL p1('test');





DROP PROCEDURE p1;







--echo
--echo -------------------------------------------------------------
--echo BUG
--echo -------------------------------------------------------------
--echo





--disable_warnings
DROP TABLE IF EXISTS t1;
DROP PROCEDURE IF EXISTS p1;
DROP PROCEDURE IF EXISTS p2;
--enable_warnings





CREATE TABLE t1(b BIT(1));

INSERT INTO t1(b) VALUES(b'0'), (b'1');

delimiter;
--#
-- source: t/sp-vars.test:528
CREATE PROCEDURE p1()
BEGIN
  SELECT HEX(b),
    b = 0,
    b = FALSE,
    b IS FALSE,
    b = 1,
    b = TRUE,
    b IS TRUE
  FROM t1;
END|

CREATE PROCEDURE p2()
BEGIN
  DECLARE vb BIT(1);
  SELECT b INTO vb FROM t1 WHERE b = 0;

  SELECT HEX(vb),
    vb = 0,
    vb = FALSE,
    vb IS FALSE,
    vb = 1,
    vb = TRUE,
    vb IS TRUE;

  SELECT b INTO vb FROM t1 WHERE b = 1;

  SELECT HEX(vb),
    vb = 0,
    vb = FALSE,
    vb IS FALSE,
    vb = 1,
    vb = TRUE,
    vb IS TRUE;
END|
delimiter ;|

call p1();

call p2();





DROP TABLE t1;
DROP PROCEDURE p1;
DROP PROCEDURE p2;



--disable_warnings
DROP TABLE IF EXISTS table_12976_a;
DROP TABLE IF EXISTS table_12976_b;
DROP PROCEDURE IF EXISTS proc_12976_a;
DROP PROCEDURE IF EXISTS proc_12976_b;
--enable_warnings

CREATE TABLE table_12976_a (val bit(1));

CREATE TABLE table_12976_b(
  appname varchar(15),
  emailperm bit not null default 1,
  phoneperm bit not null default 0);

insert into table_12976_b values ('A', b'1', b'1'), ('B', b'0', b'0');

delimiter |;
--#
-- source: t/sp-vars.test:596
CREATE PROCEDURE proc_12976_a()
BEGIN
  declare localvar bit(1);
  SELECT val INTO localvar FROM table_12976_a;
  SELECT coalesce(localvar, 1)+1, coalesce(val, 1)+1 FROM table_12976_a;
END||

CREATE PROCEDURE proc_12976_b(
  name varchar(15),
  out ep bit,
  out msg varchar(10))
BEGIN
  SELECT emailperm into ep FROM table_12976_b where (appname = name);
  IF ep is true THEN
    SET msg = 'True';
  ELSE
    SET msg = 'False';
  END IF;
END||

delimiter ;||

INSERT table_12976_a VALUES (0);
call proc_12976_a();
UPDATE table_12976_a set val=1;
call proc_12976_a();

call proc_12976_b('A', @ep, @msg);
select @ep, @msg;

call proc_12976_b('B', @ep, @msg);
select @ep, @msg;

DROP TABLE table_12976_a;
DROP TABLE table_12976_b;
DROP PROCEDURE proc_12976_a;
DROP PROCEDURE proc_12976_b;









--echo
--echo -------------------------------------------------------------
--echo BUG
--echo -------------------------------------------------------------
--echo





--disable_warnings
DROP PROCEDURE IF EXISTS p1;
DROP PROCEDURE IF EXISTS p2;
DROP PROCEDURE IF EXISTS p3;

DROP PROCEDURE IF EXISTS p4;
DROP PROCEDURE IF EXISTS p5;
DROP PROCEDURE IF EXISTS p6;
--enable_warnings





SET @@sql_mode = 'traditional';

delimiter;
--#
-- source: t/sp-vars.test:670
CREATE PROCEDURE p1()
BEGIN
  DECLARE v TINYINT DEFAULT 1e200;
  SELECT v;
END|

CREATE PROCEDURE p2()
BEGIN
  DECLARE v DECIMAL(5) DEFAULT 1e200;
  SELECT v;
END|

CREATE PROCEDURE p3()
BEGIN
  DECLARE v CHAR(5) DEFAULT 'abcdef';
  SELECT v LIKE 'abc___';
END|

CREATE PROCEDURE p4(arg VARCHAR(2))
BEGIN
    DECLARE var VARCHAR(1);
    SET var := arg;
    SELECT arg, var;
END|

CREATE PROCEDURE p5(arg CHAR(2))
BEGIN
    DECLARE var CHAR(1);
    SET var := arg;
    SELECT arg, var;
END|

CREATE PROCEDURE p6(arg DECIMAL(2))
BEGIN
    DECLARE var DECIMAL(1);
    SET var := arg;
    SELECT arg, var;
END|

delimiter ;|

--error ER_WARN_DATA_OUT_OF_RANGE
CALL p1();
--error ER_WARN_DATA_OUT_OF_RANGE
CALL p2();
--error ER_DATA_TOO_LONG
CALL p3();

--error ER_DATA_TOO_LONG
CALL p4('aaa'); 
--error ER_DATA_TOO_LONG
CALL p5('aa');
--error ER_WARN_DATA_OUT_OF_RANGE
CALL p6(10);





SET @@sql_mode = 'ansi';

DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP PROCEDURE p3;

DROP PROCEDURE p4;
DROP PROCEDURE p5;
DROP PROCEDURE p6;








--echo
--echo -------------------------------------------------------------
--echo BUG
--echo -------------------------------------------------------------
--echo





--disable_warnings
DROP PROCEDURE IF EXISTS p1;
--enable_warnings





delimiter;
--#
-- source: t/sp-vars.test:765
CREATE PROCEDURE p1 (arg DECIMAL(64,2))
BEGIN
  DECLARE var DECIMAL(64,2);

  SET var = arg;
  SELECT var;
END|
delimiter ;|

CALL p1(1929);
CALL p1(1929.00);
CALL p1(1929.003);





DROP PROCEDURE p1;








--echo
--echo -------------------------------------------------------------
--echo BUG
--echo -------------------------------------------------------------
--echo





--disable_warnings
DROP FUNCTION IF EXISTS f1;
--enable_warnings







delimiter;
--#
-- source: t/sp-vars.test:812
CREATE FUNCTION f1(arg TINYINT UNSIGNED) RETURNS TINYINT
BEGIN
  RETURN arg;
END|
delimiter ;|

SELECT f1(-2500);



SET @@sql_mode = 'traditional';

--error ER_WARN_DATA_OUT_OF_RANGE
SELECT f1(-2500);



DROP FUNCTION f1;

delimiter;
--#
-- source: t/sp-vars.test:832
CREATE FUNCTION f1(arg TINYINT UNSIGNED) RETURNS TINYINT
BEGIN
  RETURN arg;
END|
delimiter ;|

--error ER_WARN_DATA_OUT_OF_RANGE
SELECT f1(-2500);





SET @@sql_mode = 'ansi';

DROP FUNCTION f1;








--echo
--echo -------------------------------------------------------------
--echo BUG
--echo -------------------------------------------------------------
--echo





--disable_warnings
DROP FUNCTION IF EXISTS f1;
--enable_warnings







delimiter;
--#
-- source: t/sp-vars.test:877
CREATE FUNCTION f1(arg MEDIUMINT) RETURNS MEDIUMINT
BEGIN
  RETURN arg;
END|
delimiter ;|

SELECT f1(8388699);



SET @@sql_mode = 'traditional';

--error ER_WARN_DATA_OUT_OF_RANGE
SELECT f1(8388699);



DROP FUNCTION f1;

delimiter;
--#
-- source: t/sp-vars.test:897
CREATE FUNCTION f1(arg MEDIUMINT) RETURNS MEDIUMINT
BEGIN
  RETURN arg;
END|
delimiter ;|

--error ER_WARN_DATA_OUT_OF_RANGE
SELECT f1(8388699);





SET @@sql_mode = 'ansi';

DROP FUNCTION f1;








--echo
--echo -------------------------------------------------------------
--echo BUG
--echo -------------------------------------------------------------
--echo





--disable_warnings
DROP PROCEDURE IF EXISTS p1;
DROP TABLE IF EXISTS t1;
--enable_warnings





CREATE TABLE t1(col VARCHAR(255));

INSERT INTO t1(col) VALUES('Hello, world!');

delimiter;
--#
-- source: t/sp-vars.test:945
CREATE PROCEDURE p1()
BEGIN
  DECLARE sp_var INTEGER;

  SELECT col INTO sp_var FROM t1 LIMIT 1;
  SHOW WARNINGS;
  SET @user_var = sp_var;

  SELECT sp_var;
  SELECT @user_var;
END|
delimiter ;|

CALL p1();





DROP PROCEDURE p1;
DROP TABLE t1;







--echo
--echo -------------------------------------------------------------
--echo BUG
--echo -------------------------------------------------------------
--echo





--disable_warnings
DROP FUNCTION IF EXISTS f1;
DROP TABLE IF EXISTS t1;
--enable_warnings





CREATE TABLE t1(txt VARCHAR(255));

delimiter;
--#
-- source: t/sp-vars.test:995
CREATE FUNCTION f1(arg VARCHAR(255)) RETURNS VARCHAR(255)
BEGIN
  DECLARE v1 VARCHAR(255);
  DECLARE v2 VARCHAR(255);

  SET v1 = CONCAT(LOWER(arg), UPPER(arg));
  SET v2 = CONCAT(LOWER(v1), UPPER(v1));

  INSERT INTO t1 VALUES(v1), (v2);

  RETURN CONCAT(LOWER(arg), UPPER(arg));
END|
delimiter ;|

SELECT f1('_aBcDe_');

SELECT * FROM t1;





DROP FUNCTION f1;
DROP TABLE t1;








--echo
--echo -------------------------------------------------------------
--echo BUG
--echo -------------------------------------------------------------
--echo





--disable_warnings
DROP PROCEDURE IF EXISTS p1;
DROP PROCEDURE IF EXISTS p2;
DROP FUNCTION IF EXISTS f1;
--enable_warnings





delimiter;
--#
-- source: t/sp-vars.test:1049
CREATE PROCEDURE p1(arg ENUM('a', 'b'))
BEGIN
  SELECT arg;
END|

CREATE PROCEDURE p2(arg ENUM('a', 'b'))
BEGIN
  DECLARE var ENUM('c', 'd') DEFAULT arg;
  SHOW WARNINGS;
  SELECT arg, var;
END|

CREATE FUNCTION f1(arg ENUM('a', 'b')) RETURNS ENUM('c', 'd')
BEGIN
  RETURN arg;
END|

delimiter ;|

CALL p1('c');

CALL p2('a');

SELECT f1('a');





DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP FUNCTION f1;








--echo
--echo -------------------------------------------------------------
--echo BUG
--echo -------------------------------------------------------------
--echo





--disable_warnings
DROP PROCEDURE IF EXISTS p1;
DROP PROCEDURE IF EXISTS p2;
--enable_warnings





delimiter;
--#
-- source: t/sp-vars.test:1110
CREATE PROCEDURE p1(arg VARCHAR(255))
BEGIN
  SELECT CHARSET(arg);
END|

CREATE PROCEDURE p2(arg VARCHAR(255) CHARACTER SET utf8mb3)
BEGIN
    SELECT CHARSET(arg);
END|

delimiter ;|

CALL p1('t');
CALL p1(_UTF8MB3 't');


CALL p2('t');
CALL p2(_LATIN1 't');





DROP PROCEDURE p1;
DROP PROCEDURE p2;







--echo
--echo -------------------------------------------------------------
--echo BUG
--echo -------------------------------------------------------------
--echo





--disable_warnings
DROP PROCEDURE IF EXISTS p1;
--enable_warnings





delimiter;
--#
-- source: t/sp-vars.test:1161
CREATE PROCEDURE p1(arg1 BINARY(2), arg2 VARBINARY(2))
BEGIN
  DECLARE var1 BINARY(2) DEFAULT 0x41;
  DECLARE var2 VARBINARY(2) DEFAULT 0x42;

  SELECT HEX(arg1), HEX(arg2);
  SELECT HEX(var1), HEX(var2);
END|
delimiter ;|

CALL p1(0x41, 0x42);





DROP PROCEDURE p1;







--echo
--echo -------------------------------------------------------------
--echo BUG
--echo -------------------------------------------------------------
--echo





--disable_warnings
DROP PROCEDURE IF EXISTS p1;
DROP TABLE IF EXISTS t1;
--enable_warnings





CREATE TABLE t1(col1 TINYINT, col2 TINYINT);

INSERT INTO t1 VALUES(1, 2), (11, 12);

delimiter;
--#
-- source: t/sp-vars.test:1209
CREATE PROCEDURE p1(arg TINYINT)
BEGIN
  SELECT arg;
END|
delimiter ;|

--error ER_OPERAND_COLUMNS
CALL p1((1, 2));

--error ER_OPERAND_COLUMNS
CALL p1((SELECT * FROM t1 LIMIT 1));

--error ER_OPERAND_COLUMNS
CALL p1((SELECT col1, col2 FROM t1 LIMIT 1));





DROP PROCEDURE p1;
DROP TABLE t1;







--echo
--echo -------------------------------------------------------------
--echo BUG
--echo -------------------------------------------------------------
--echo





--disable_warnings
DROP PROCEDURE IF EXISTS p1;
DROP FUNCTION IF EXISTS f1;
--enable_warnings





delimiter;
--#
-- source: t/sp-vars.test:1258
CREATE PROCEDURE p1(x VARCHAR(50))
BEGIN
  SET x = SUBSTRING(x, 1, 3);
  SELECT x;
END|

CREATE FUNCTION f1(x VARCHAR(50)) RETURNS VARCHAR(50)
BEGIN
  RETURN SUBSTRING(x, 1, 3);
END|

delimiter ;|

CALL p1('abcdef');

SELECT f1('ABCDEF');





DROP PROCEDURE p1;
DROP FUNCTION f1;







--echo
--echo -------------------------------------------------------------
--echo BUG
--echo -------------------------------------------------------------
--echo





--disable_warnings
DROP FUNCTION IF EXISTS f1;
--enable_warnings





delimiter;
--#
-- source: t/sp-vars.test:1307
CREATE FUNCTION f1() RETURNS VARCHAR(2000)
BEGIN
  DECLARE var VARCHAR(2000);

  SET var = '';
  SET var = CONCAT(var, 'abc');
  SET var = CONCAT(var, '');

  RETURN var;
END|
delimiter ;|

SELECT f1();





DROP FUNCTION f1;









--disable_warnings
DROP PROCEDURE IF EXISTS p1;
--enable_warnings

delimiter;
--#
-- source: t/sp-vars.test:1340
CREATE PROCEDURE p1()
BEGIN
  DECLARE v_char VARCHAR(255);
  DECLARE v_text TEXT DEFAULT '';

  SET v_char = 'abc';

  SET v_text = v_char;

  SET v_char = 'def';

  SET v_text = concat(v_text, '|', v_char);

  SELECT v_text;
END|
delimiter ;|

CALL p1();

DROP PROCEDURE p1;






DELIMITER;
--#
-- source: t/sp-vars.test:1369
DROP PROCEDURE IF EXISTS bug27415_text_test|
DROP PROCEDURE IF EXISTS bug27415_text_test2|
--enable_warnings

CREATE PROCEDURE bug27415_text_test(entity_id_str_in text)
BEGIN
    DECLARE str_remainder text;

    SET str_remainder = entity_id_str_in;

    select 'before substr', str_remainder;
    SET str_remainder = SUBSTRING(str_remainder, 3);
    select 'after substr', str_remainder;
END|

CREATE PROCEDURE bug27415_text_test2(entity_id_str_in text)
BEGIN
    DECLARE str_remainder text;
    DECLARE str_remainder2 text;
 
    SET str_remainder2 = entity_id_str_in;
    select 'before substr', str_remainder2;
    SET str_remainder = SUBSTRING(str_remainder2, 3);
    select 'after substr', str_remainder;
END|

CALL bug27415_text_test('a,b,c')|
CALL bug27415_text_test('a,b,c')|
CALL bug27415_text_test2('a,b,c')|
CALL bug27415_text_test('a,b,c')|

DROP PROCEDURE bug27415_text_test|
DROP PROCEDURE bug27415_text_test2|

DELIMITER ;|






--disable_warnings
drop function if exists f1;
drop table if exists t1;
--enable_warnings

delimiter;
--#
-- source: t/sp-vars.test:1416
create function f1() returns int 
begin
 if @a=1 then set @b='abc';
 else set @b=1;
 end if;
 set @a=1;
 return 0;
end|

create table t1 (a int)|
insert into t1 (a) values (1), (2)|

set @b=1|
set @a=0|
select f1(), @b from t1|

set @b:='test'|
set @a=0|
select f1(), @b from t1|

delimiter ;|

drop function f1;
drop table t1;










--echo
--echo -------------------------------------------------------------
--echo BUG
--echo -------------------------------------------------------------
--echo

DELIMITER;
--#
-- source: t/sp-vars.test:1457
CREATE PROCEDURE ctest()
BEGIN
  DECLARE i CHAR(16);
  DECLARE j INT;
  SET i= 'string';
  SET j= 1 + i;
END|
DELIMITER ;|

CALL ctest();
DROP PROCEDURE ctest;

DELIMITER;
--#
-- source: t/sp-vars.test:1470
CREATE PROCEDURE vctest()
BEGIN
  DECLARE i VARCHAR(16);
  DECLARE j INT;
  SET i= 'string';
  SET j= 1 + i;
END|
DELIMITER ;|

CALL vctest();
DROP PROCEDURE vctest;











--echo
--echo -------------------------------------------------------------
--echo BUG
--echo -------------------------------------------------------------
--echo

CREATE TABLE t (a INT PRIMARY KEY, b TEXT, FULLTEXT(b)) ENGINE=InnoDB; 
CREATE FUNCTION f() RETURNS TEXT RETURN @@GLOBAL.innodb_ft_aux_table;
SELECT @@GLOBAL.innodb_ft_aux_table, f();
SET GLOBAL innodb_ft_aux_table="test/t";
SELECT @@GLOBAL.innodb_ft_aux_table, f();
SET GLOBAL innodb_ft_aux_table= default;
DROP FUNCTION f;
DROP TABLE t;
--#
-- source: t/sp.test:41
create table t1 (
	id   char(16) not null default '',
        data int not null
) engine=myisam;
--#
-- source: t/sp.test:45
create table t2 (
	s   char(16),
        i   int,
	d   double
) engine=myisam;
--#
-- source: t/sp.test:54
drop procedure if exists foo42;
--#
-- source: t/sp.test:55
create procedure foo42()
  insert into test.t1 values ("foo", 42);
--#
-- source: t/sp.test:58
call foo42();
--#
-- source: t/sp.test:61
drop procedure foo42;
--#
-- source: t/sp.test:66
drop procedure if exists bar;
--#
-- source: t/sp.test:67
create procedure bar(x char(16), y int)
  insert into test.t1 values (x, y);
--#
-- source: t/sp.test:70
call bar("bar", 666);
--#
-- source: t/sp.test:4522
CREATE PROCEDURE bug13095(tbl_name varchar(32))
BEGIN
  SET @str =
    CONCAT("CREATE TABLE ", tbl_name, "(stuff char(15))");
  SELECT @str;
  PREPARE stmt FROM @str;
  EXECUTE stmt;

  SET @str =
    CONCAT("INSERT INTO ", tbl_name, " VALUES('row1'),('row2'),('row3')" );
  SELECT @str;
  PREPARE stmt FROM @str;
  EXECUTE stmt;

  SET @str =
    CONCAT("CREATE VIEW bug13095_v1(c1) AS SELECT stuff FROM ", tbl_name);
  SELECT @str;
  PREPARE stmt FROM @str;
  EXECUTE stmt;

  SELECT * FROM bug13095_v1;

  SET @str =
    "DROP VIEW bug13095_v1";
  SELECT @str;
  PREPARE stmt FROM @str;
  EXECUTE stmt;
END|

delimiter ;|

CALL bug13095('bug13095_t1');

--disable_warnings
DROP PROCEDURE IF EXISTS bug13095;
DROP VIEW IF EXISTS bug13095_v1;
DROP TABLE IF EXISTS bug13095_t1;
--enable_warnings

delimiter;
--#
-- source: t/sp.test:4568
drop function if exists bug14723|
drop procedure if exists bug14723|
--enable_warnings

delimiter ;;|
/*!50003 create function bug14723()
 returns bigint(20)
main_loop: begin
  return 42;
end */;;
show create function bug14723;;
select bug14723();;

/*!50003 create procedure bug14723()
main_loop: begin
  select 42;
end */;;
show create procedure bug14723;;
call bug14723();;

delimiter;
--#
-- source: t/sp.test:6480
DROP TABLE IF EXISTS bug23760|
DROP TABLE IF EXISTS bug23760_log|
DROP PROCEDURE IF EXISTS bug23760_update_log|
DROP PROCEDURE IF EXISTS bug23760_test_row_count|
DROP FUNCTION IF EXISTS bug23760_rc_test|
--enable_warnings
CREATE TABLE bug23760 (
  id INT NOT NULL AUTO_INCREMENT ,
  num INT NOT NULL ,
  PRIMARY KEY ( id ) 
)|

CREATE TABLE bug23760_log (
 id INT NOT NULL AUTO_INCREMENT ,
 reason VARCHAR(50)NULL ,
 ammount INT NOT NULL ,
  PRIMARY KEY ( id ) 
)|

CREATE PROCEDURE bug23760_update_log(r Varchar(50), a INT)
BEGIN
  INSERT INTO bug23760_log (reason, ammount) VALUES(r, a);
END|

CREATE PROCEDURE bug23760_test_row_count()
BEGIN
  UPDATE bug23760 SET num = num + 1;
  CALL bug23760_update_log('Test is working', ROW_COUNT());
  UPDATE bug23760 SET num = num - 1;
END|


CREATE PROCEDURE bug23760_test_row_count2(level INT)
BEGIN
  IF level THEN
    UPDATE bug23760 SET num = num + 1;
    CALL bug23760_update_log('Test2 is working', ROW_COUNT());
    CALL bug23760_test_row_count2(level - 1);
  END IF;
END|

CREATE FUNCTION bug23760_rc_test(in_var INT) RETURNS INT RETURN in_var|

INSERT INTO bug23760 (num) VALUES (0), (1), (1), (2), (3), (5), (8)|
SELECT ROW_COUNT()|

CALL bug23760_test_row_count()|
SELECT * FROM bug23760_log ORDER BY id|

SET @save_max_sp_recursion= @@max_sp_recursion_depth|
SELECT @save_max_sp_recursion|
SET max_sp_recursion_depth= 5|
SELECT @@max_sp_recursion_depth|
CALL bug23760_test_row_count2(2)|
SELECT ROW_COUNT()|
SELECT * FROM bug23760_log ORDER BY id|
SELECT * FROM bug23760 ORDER by ID|
SET max_sp_recursion_depth= @save_max_sp_recursion|

SELECT bug23760_rc_test(123)|
INSERT INTO bug23760 (num) VALUES (13), (21), (34), (55)|
SELECT bug23760_rc_test(ROW_COUNT())|

DROP TABLE bug23760, bug23760_log|
DROP PROCEDURE bug23760_update_log|
DROP PROCEDURE bug23760_test_row_count|
DROP PROCEDURE bug23760_test_row_count2|
DROP FUNCTION bug23760_rc_test|






--disable_warnings
DROP PROCEDURE IF EXISTS bug24117|
DROP TABLE IF EXISTS t3|
--enable_warnings
CREATE TABLE t3(c1 ENUM('abc'))|
INSERT INTO t3 VALUES('abc')|
CREATE PROCEDURE bug24117()
BEGIN
  DECLARE t3c1 ENUM('abc');
  DECLARE mycursor CURSOR FOR SELECT c1 FROM t3;
  OPEN mycursor;
  FLUSH TABLES;
  FETCH mycursor INTO t3c1;
  CLOSE mycursor;
END|
CALL bug24117()|
DROP PROCEDURE bug24117|
DROP TABLE t3|





--disable_warnings
drop function if exists func_8407_a|
drop function if exists func_8407_b|
--enable_warnings

create function func_8407_a() returns int
begin
  declare x int;

  declare continue handler for sqlexception
  begin
  end;

  select 1 from no_such_view limit 1 into x;

  return x;
end|

create function func_8407_b() returns int
begin
  declare x int default 0;

  declare continue handler for sqlstate '42S02'
  begin
    set x:= x+1000;
  end;

  case (select 1 from no_such_view limit 1)
    when 1 then set x:= x+1;
    when 2 then set x:= x+2;
    else set x:= x+100;
  end case;
  set x:=x + 500;
  
  return x;
end|

select func_8407_a()|
select func_8407_b()|

drop function func_8407_a|
drop function func_8407_b|





--disable_warnings
drop table if exists table_26503|
drop procedure if exists proc_26503_ok_1|
drop procedure if exists proc_26503_ok_2|
drop procedure if exists proc_26503_ok_3|
drop procedure if exists proc_26503_ok_4|
--enable_warnings

create table table_26503(a int unique)|

create procedure proc_26503_ok_1(v int)
begin
  declare i int default 5;

  declare continue handler for sqlexception
  begin
    select 'caught something';
    retry:
    while i > 0 do
      begin
        set i = i - 1;
        select 'looping', i;
        iterate retry;
        select 'dead code';
      end;
    end while retry;
    select 'leaving handler';
  end;

  select 'do something';
  insert into table_26503 values (v);
  select 'do something again';
  insert into table_26503 values (v);
end|

create procedure proc_26503_ok_2(v int)
begin
  declare i int default 5;

  declare continue handler for sqlexception
  begin
    select 'caught something';
    retry:
    while i > 0 do
      begin
        set i = i - 1;
        select 'looping', i;
        leave retry;
        select 'dead code';
      end;
    end while;
    select 'leaving handler';
  end;

  select 'do something';
  insert into table_26503 values (v);
  select 'do something again';
  insert into table_26503 values (v);
end|



create procedure proc_26503_ok_3(v int)
begin
  declare i int default 5;

retry:
  begin
    declare continue handler for sqlexception
    begin
      select 'caught something';
      retry:
      while i > 0 do
        begin
          set i = i - 1;
          select 'looping', i;
          iterate retry;
          select 'dead code';
        end;
      end while retry;
      select 'leaving handler';
    end;

    select 'do something';
    insert into table_26503 values (v);
    select 'do something again';
    insert into table_26503 values (v);
  end;
end|



create procedure proc_26503_ok_4(v int)
begin
  declare i int default 5;

retry:
  begin
    declare continue handler for sqlexception
    begin
      select 'caught something';
      retry:
      while i > 0 do
        begin
          set i = i - 1;
          select 'looping', i;
          leave retry;
          select 'dead code';
        end;
      end while;
      select 'leaving handler';
    end;

    select 'do something';
    insert into table_26503 values (v);
    select 'do something again';
    insert into table_26503 values (v);
  end;
end|

call proc_26503_ok_1(1)|
call proc_26503_ok_2(2)|
call proc_26503_ok_3(3)|
call proc_26503_ok_4(4)|

drop table table_26503|
drop procedure proc_26503_ok_1|
drop procedure proc_26503_ok_2|
drop procedure proc_26503_ok_3|
drop procedure proc_26503_ok_4|





--disable_warnings
DROP FUNCTION IF EXISTS bug25373|
CREATE FUNCTION bug25373(p1 INTEGER) RETURNS INTEGER
LANGUAGE SQL DETERMINISTIC
RETURN p1;|
CREATE TABLE t3 (f1 INT, f2 FLOAT)|
INSERT INTO t3 VALUES (1, 3.4), (1, 2), (1, 0.9), (2, 8), (2, 7)|
SELECT SUM(f2), bug25373(f1) FROM t3 GROUP BY bug25373(f1) WITH ROLLUP|
DROP FUNCTION bug25373|
DROP TABLE t3|















--disable_warnings
DROP DATABASE IF EXISTS mysqltest1|
DROP DATABASE IF EXISTS mysqltest2|
--enable_warnings

CREATE DATABASE mysqltest1|
CREATE DATABASE mysqltest2|



CREATE PROCEDURE mysqltest1.p1()
  DROP DATABASE mysqltest2|

use mysqltest2|

CALL mysqltest1.p1()|

SELECT DATABASE()|



DROP DATABASE mysqltest1|

use test|




--disable_warnings
drop function if exists bug20777|
drop table if exists examplebug20777|
--enable_warnings
create function bug20777(f1 bigint unsigned) returns bigint unsigned
begin
  set f1 = (f1 - 10); set f1 = (f1 + 10);
return f1;
end|
delimiter ;|
select bug20777(9223372036854775803) as '9223372036854775803   2**63-5';
select bug20777(9223372036854775804) as '9223372036854775804   2**63-4';
select bug20777(9223372036854775805) as '9223372036854775805   2**63-3';
select bug20777(9223372036854775806) as '9223372036854775806   2**63-2';
select bug20777(9223372036854775807) as '9223372036854775807   2**63-1';
select bug20777(9223372036854775808) as '9223372036854775808   2**63+0';
select bug20777(9223372036854775809) as '9223372036854775809   2**63+1';
select bug20777(9223372036854775810) as '9223372036854775810   2**63+2';
--error ER_DATA_OUT_OF_RANGE
select bug20777(-9223372036854775808) as 'lower bounds signed bigint';
select bug20777(9223372036854775807) as 'upper bounds signed bigint';
--error ER_DATA_OUT_OF_RANGE
select bug20777(0) as 'lower bounds unsigned bigint';
select bug20777(18446744073709551615) as 'upper bounds unsigned bigint';
select bug20777(18446744073709551616) as 'upper bounds unsigned bigint + 1';
--error ER_DATA_OUT_OF_RANGE
select bug20777(-1) as 'lower bounds unsigned bigint - 1';

create table examplebug20777 as select 
  0 as 'i',
  bug20777(9223372036854775806) as '2**63-2',
  bug20777(9223372036854775807) as '2**63-1',
  bug20777(9223372036854775808) as '2**63',
  bug20777(9223372036854775809) as '2**63+1',
  bug20777(18446744073709551614) as '2**64-2',
  bug20777(18446744073709551615) as '2**64-1', 
  bug20777(18446744073709551616) as '2**64';
insert into examplebug20777 values (1, 9223372036854775806, 9223372036854775807, 223372036854775808, 9223372036854775809, 18446744073709551614, 18446744073709551615, 8446744073709551616);
show create table examplebug20777;
select * from examplebug20777 order by i;

drop table examplebug20777;
select bug20777(18446744073709551613)+1;
drop function bug20777;
delimiter;
--#
-- source: t/sp.test:6866
DROP FUNCTION IF EXISTS bug5274_f1|
DROP FUNCTION IF EXISTS bug5274_f2|
--enable_warnings



CREATE FUNCTION bug5274_f1(p1 CHAR) RETURNS CHAR
  RETURN CONCAT(p1, p1)|

CREATE FUNCTION bug5274_f2() RETURNS CHAR
BEGIN
  DECLARE v1 INT DEFAULT 0;
  DECLARE v2 CHAR DEFAULT 'x';

  WHILE v1 < 30 DO
    SET v1 = v1 + 1;
    SET v2 = bug5274_f1(v2);
  END WHILE;

  RETURN v2;
END|
 
SELECT bug5274_f2()|



DROP FUNCTION bug5274_f1|
DROP FUNCTION bug5274_f2|




--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
drop procedure if exists proc_21513|

create procedure proc_21513()`my_label`:BEGIN END|
show create procedure proc_21513|

drop procedure proc_21513|


--echo End of 5.0 tests.














delimiter ;|
drop table t1,t2;


--disable_warnings
CREATE TABLE t1 (a int auto_increment primary key) engine=MyISAM;
CREATE TABLE t2 (a int auto_increment primary key, b int) engine=innodb;
--enable_warnings
set @a=0;

delimiter;
--#
-- source: t/sp.test:7214
create function f1()
    returns int(11)
not deterministic
contains sql
sql security definer
comment ''
begin
  declare x int(11);
  set x=-1;
   return x;
end|
                          
delimiter ;|
                  
create view v1 as select 1 as one, f1() as days;
                          
connect (bug29408, localhost, root,,*NO-ONE*);                     
connection bug29408;

show create view test.v1;      
select column_name from information_schema.columns
where table_name='v1' and table_schema='test' order by column_name;

disconnect bug29408;
--source include/wait_until_disconnected.inc
connection default;

drop view v1;
drop function f1;






--echo
--echo 
--echo

--disable_warnings
DROP PROCEDURE IF EXISTS p1;
DROP PROCEDURE IF EXISTS p2;

DROP TABLE IF EXISTS t1;
--enable_warnings

--echo

CREATE PROCEDURE p1(v DATETIME) CREATE TABLE t1 SELECT v;

CREATE PROCEDURE p2(v INT) CREATE TABLE t1 SELECT v;

--echo
CALL p1(NOW());
SHOW CREATE TABLE t1;

--echo
DROP TABLE t1;

--echo
CALL p1('text');
SHOW CREATE TABLE t1;

--echo
DROP TABLE t1;

--echo
CALL p2(10);
SHOW CREATE TABLE t1;

--echo
DROP TABLE t1;

--echo
CALL p2('text');
SHOW CREATE TABLE t1;

--echo
DROP TABLE t1;

--echo
DROP PROCEDURE p1;
DROP PROCEDURE p2;









--echo

--echo 
--echo 
--echo 

--echo

--echo 
--echo 
--echo 

--echo

--disable_warnings
DROP TABLE IF EXISTS t1;
DROP FUNCTION IF EXISTS f1;
DROP FUNCTION IF EXISTS f2;
DROP FUNCTION IF EXISTS f3;
DROP FUNCTION IF EXISTS f4;
--enable_warnings

--echo

--echo 
--echo 
--echo 

--echo

CREATE TABLE t1(c1 INT);

--echo

INSERT INTO t1 VALUES (1), (2), (3);

--echo

CREATE FUNCTION f1()
  RETURNS INT
  NOT DETERMINISTIC
    RETURN 1;

--echo

CREATE FUNCTION f2(p INT)
  RETURNS INT
  NOT DETERMINISTIC
    RETURN 1;

--echo

CREATE FUNCTION f3()
  RETURNS INT
  DETERMINISTIC
    RETURN 1;

--echo

CREATE FUNCTION f4(p INT)
  RETURNS INT
  DETERMINISTIC
    RETURN 1;

--echo

--echo 
--echo 
--echo 

--echo



SELECT f1() AS a FROM t1 GROUP BY a;

--echo



SELECT f2(@a) AS a FROM t1 GROUP BY a;

--echo



SELECT f3() AS a FROM t1 GROUP BY a;

--echo



SELECT f4(0) AS a FROM t1 GROUP BY a;

--echo



SELECT f4(@a) AS a FROM t1 GROUP BY a;

--echo

--echo 
--echo 
--echo 

--echo

DROP TABLE t1;
DROP FUNCTION f1;
DROP FUNCTION f2;
DROP FUNCTION f3;
DROP FUNCTION f4;

--echo









--echo 
--echo 
--echo 

--echo

--echo 
--echo 
--echo 

--echo

--disable_warnings
DROP TABLE IF EXISTS t1;
DROP TABLE IF EXISTS t2;
DROP FUNCTION IF EXISTS f1;
--enable_warnings

--echo

--echo 
--echo 
--echo 

--echo

CREATE TABLE t1 (
   id INT(10) UNSIGNED NOT NULL AUTO_INCREMENT,
   barcode INT(8) UNSIGNED ZEROFILL nOT NULL,
   PRIMARY KEY  (id),
   UNIQUE KEY barcode (barcode)
);

--echo

INSERT INTO t1 (id, barcode) VALUES (1, 12345678);
INSERT INTO t1 (id, barcode) VALUES (2, 12345679);

--echo

CREATE TABLE test.t2 (
   id INT(10) UNSIGNED NOT NULL AUTO_INCREMENT,
   barcode BIGINT(11) UNSIGNED ZEROFILL NOT NULL,
   PRIMARY KEY  (id)
);

--echo

INSERT INTO test.t2 (id, barcode) VALUES (1, 12345106708);
INSERT INTO test.t2 (id, barcode) VALUES (2, 12345106709);

--echo

CREATE FUNCTION f1(p INT(8))
  RETURNS BIGINT(11) UNSIGNED
  READS SQL DATA
    RETURN FLOOR(p/1000)*1000000 + 100000 + FLOOR((p MOD 1000)/10)*100 + (p MOD 10);

--echo

--echo 
--echo 
--echo 

--echo

SELECT DISTINCT t1.barcode, f1(t1.barcode)
FROM t1
INNER JOIN t2
ON f1(t1.barcode) = t2.barcode
WHERE t1.barcode=12345678;

--echo

--echo 
--echo 
--echo 

--echo

DROP TABLE t1;
DROP TABLE t2;
DROP FUNCTION f1;

--echo









--echo 
--echo 
--echo 

--echo

--echo 
--echo 
--echo 

--echo

--disable_warnings
DROP TABLE IF EXISTS t1;
DROP FUNCTION IF EXISTS f1;
--enable_warnings

--echo

--echo 
--echo 
--echo 

--echo

CREATE TABLE t1(id INT);

--echo

INSERT INTO t1 VALUES (1), (2), (3);

--echo

CREATE FUNCTION f1()
  RETURNS DATETIME
  NOT DETERMINISTIC NO SQL
    RETURN NOW();

--echo

--echo 
--echo 
--echo 

--echo

--replace_column 1 <timestamp>
SELECT f1() FROM t1 GROUP BY 1;

--echo

--echo 
--echo 
--echo 

--echo

DROP TABLE t1;
DROP FUNCTION f1;

--echo







--disable_warnings
DROP PROCEDURE IF EXISTS db28318_a.t1;
DROP PROCEDURE IF EXISTS db28318_b.t2;
DROP DATABASE IF EXISTS db28318_a;
DROP DATABASE IF EXISTS db28318_b;
--enable_warnings

CREATE DATABASE db28318_a;
CREATE DATABASE db28318_b;

CREATE PROCEDURE db28318_a.t1() SELECT "db28318_a.t1";
CREATE PROCEDURE db28318_b.t2() CALL t1();

use db28318_a;


--error ER_SP_DOES_NOT_EXIST
CALL db28318_b.t2();

DROP PROCEDURE db28318_a.t1;
DROP PROCEDURE db28318_b.t2;
DROP DATABASE db28318_a;
DROP DATABASE db28318_b;
use test;







--disable_warnings
DROP TABLE IF EXISTS t1;
DROP PROCEDURE IF EXISTS bug29770;
--enable_warnings

CREATE TABLE t1(a int);
delimiter;
--#
-- source: t/sp.test:7630
CREATE PROCEDURE bug29770()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLSTATE '42S22' SET @state:= 'run';
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION SET @exception:= 'run';
  SELECT x FROM t1;
END|
delimiter ;|
CALL bug29770();
SELECT @state, @exception;
DROP TABLE t1;
DROP PROCEDURE bug29770;





use test;

--disable_warnings
drop table if exists t_33618;
drop procedure if exists proc_33618;
--enable_warnings

create table t_33618 (`a` int, unique(`a`), `b` varchar(30)) engine=myisam;
insert into t_33618 (`a`,`b`) values (1,'1'),(2,'2');

delimiter //;

create procedure proc_33618(num int)
begin
  declare count1 int default '0';
  declare vb varchar(30);
  declare last_row int;

  while(num>=1) do
    set num=num-1;
    begin
      declare cur1 cursor for select `a` from t_33618;
      declare continue handler for not found set last_row = 1;
      set last_row:=0;
      open cur1;
      rep1:
      repeat
        begin
          declare exit handler for 1062 begin end;
          fetch cur1 into vb;
          if (last_row = 1) then
            leave rep1;
          end if;
        end;
        until last_row=1
      end repeat;
      close cur1;
    end;
  end while;
end//

delimiter ;//

call proc_33618(20);

drop table t_33618;
drop procedure proc_33618;

--echo 
--echo 
--echo 
use test;
--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
drop function if exists func30787;
create table t1(f1 int);
insert into t1 values(1),(2);
delimiter;
--#
-- source: t/sp.test:7703
create function func30787(p1 int) returns int
begin
  return p1;
end |
delimiter ;|
select (select func30787(f1)) as ttt from t1;
drop function func30787;
drop table t1;





CREATE TABLE t1 (id INT);
INSERT INTO t1 VALUES (1),(2),(3),(4);

CREATE PROCEDURE test_sp()
  SELECT t1.* FROM t1 RIGHT JOIN t1 t2 ON t1.id=t2.id;

CALL test_sp();
CALL test_sp();

DROP PROCEDURE test_sp;
DROP TABLE t1;







create table t1(c1 INT);
create function f1(p1 int) returns varchar(32)
  return 'aaa';
create view v1 as select f1(c1) as parent_control_name from t1;

delimiter //;
create procedure p1()
begin
    select parent_control_name as c1 from v1;
end //
delimiter ;//

call p1();
call p1();

drop procedure p1;
drop function f1;
drop view v1;
drop table t1;




delimiter $;
--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
drop procedure if exists `p2` $
create procedure `p2`(in `a` text charset utf8mb3)
begin
        declare `pos` int default 1;
        declare `str` text charset utf8mb3;
        set `str` := `a`;
        select substr(`str`, `pos`+ 1 ) into `str`;
end $
delimiter ;$
call `p2`('s s s s s s');
drop procedure `p2`;





--disable_warnings
drop table if exists t1;
drop procedure if exists p1;
--enable_warnings

delimiter $;
create procedure p1() begin select * from t1; end$
--error ER_NO_SUCH_TABLE
call p1$
create table t1 (a integer)$
call p1$
alter table t1 add b integer;
call p1$
delimiter ;$

drop table t1;
drop procedure p1;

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

--echo

--disable_warnings
DROP VIEW IF EXISTS v1;
DROP VIEW IF EXISTS v2;
DROP FUNCTION IF EXISTS f1;
DROP FUNCTION IF EXISTS f2;
--enable_warnings

--echo

--echo 
--echo 
--echo 

--echo

CREATE FUNCTION f1() RETURNS VARCHAR(65525) RETURN 'Hello';

--echo

CREATE FUNCTION f2() RETURNS TINYINT RETURN 1;

--echo

CREATE VIEW v1 AS SELECT f1();

--echo

CREATE VIEW v2 AS SELECT f2();

--echo

--echo 
--echo 
--echo 

--echo

SELECT DATA_TYPE FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'v1';

--echo

SELECT DATA_TYPE FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'v2';

--echo

--echo 
--echo 
--echo 

--echo

DROP FUNCTION f1;
DROP FUNCTION f2;
DROP VIEW v1;
DROP VIEW v2;

--echo









--echo 
--echo 
--echo 

--echo

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP FUNCTION IF EXISTS f1;

--echo

--echo 
--echo 
--echo 

--echo

delimiter;
--#
-- source: t/sp.test:8000
CREATE PROCEDURE p1 () BEGIN SELECT f1 FROM t3 AS A WHERE A.f1 IN ( SELECT f1 FROM t3 ) ;
END|
delimiter ;|
--error ER_CANT_REOPEN_TABLE
CALL p1;
CREATE VIEW t3 AS SELECT f1 FROM t2 A WHERE A.f1 IN ( SELECT f1 FROM t2 );
DROP TABLE t3;
CALL p1;
CALL p1;
DROP PROCEDURE p1;
DROP TABLE t1, t2;
DROP VIEW t3;

--echo 
--echo 
--echo 
--echo 
CREATE TABLE t1(a INT);
CREATE TABLE t2(a INT, b INT PRIMARY KEY);

DELIMITER;
--#
-- source: t/sp.test:8021
CREATE PROCEDURE p1 () 
BEGIN 
  SELECT a FROM t1 A WHERE A.b IN (SELECT b FROM t2 AS B);
END|
DELIMITER ;|
--error ER_BAD_FIELD_ERROR
CALL p1;
--error ER_BAD_FIELD_ERROR
CALL p1;
DROP PROCEDURE p1;
DROP TABLE t1, t2;

--echo 
--echo 
--echo 
--echo 

--disable_warnings
DROP PROCEDURE IF EXISTS p1;
DROP PROCEDURE IF EXISTS p2;
DROP PROCEDURE IF EXISTS p3;
--enable_warnings

delimiter //;

--error ER_UNKNOWN_SYSTEM_VARIABLE
CREATE PROCEDURE p1()
BEGIN
  DECLARE v INT DEFAULT 0;
  SET @@SESSION.v= 10;
END//

CREATE PROCEDURE p2()
BEGIN
  DECLARE v INT DEFAULT 0;
  SET v= 10;
END//
call p2()//

--error ER_UNKNOWN_SYSTEM_VARIABLE
CREATE PROCEDURE p3()
BEGIN
  DECLARE v INT DEFAULT 0;
  SELECT @@SESSION.v;
END//

--error ER_UNKNOWN_SYSTEM_VARIABLE
CREATE PROCEDURE p4()
BEGIN
  DECLARE v INT DEFAULT 0;
  SET @@GLOBAL.v= 10;
END//

CREATE PROCEDURE p5()
BEGIN
  DECLARE init_connect INT DEFAULT 0;
  SET init_connect= 10;
  SET @@GLOBAL.init_connect= 'SELECT 1';
  SET @@SESSION.IDENTITY= 1;
  SELECT @@SESSION.IDENTITY;
  SELECT @@GLOBAL.init_connect;
  SELECT init_connect;
END//

--error ER_UNKNOWN_SYSTEM_VARIABLE
CREATE PROCEDURE p6()
BEGIN
  DECLARE v INT DEFAULT 0;
  SET @@v= 0;
END//

delimiter ;//

SET @old_init_connect= @@GLOBAL.init_connect;
CALL p5();
SET @@GLOBAL.init_connect= @old_init_connect;

DROP PROCEDURE p2;
DROP PROCEDURE p5;


--echo 
--echo 
--echo 
--echo 
--echo 
CREATE DATABASE mixedCaseDbName;
DELIMITER;
--#
-- source: t/sp.test:8109
CREATE PROCEDURE mixedCaseDbName.tryMyProc() begin end|
CREATE FUNCTION mixedCaseDbName.tryMyFunc() returns text begin return 'IT WORKS'; end
|
DELIMITER ;|
call mixedCaseDbName.tryMyProc();
select mixedCaseDbName.tryMyFunc();
DROP DATABASE mixedCaseDbName;


--echo 
--echo 
--echo 

CREATE TABLE t1 (a INT, b INT, KEY(b));
CREATE TABLE t2 (c INT, d INT, KEY(c));
INSERT INTO t1 VALUES (1,1),(1,1),(1,2);
INSERT INTO t2 VALUES (1,1),(1,2);

DELIMITER $;

CREATE FUNCTION f1() RETURNS INT DETERMINISTIC
BEGIN
  DECLARE a int;
  
  SELECT 1 INTO a;
  RETURN a;
END $

DELIMITER ;$

SELECT COUNT(DISTINCT d) FROM t1, t2  WHERE a = c AND b = f1();

DROP FUNCTION f1;
DROP TABLE t1, t2;


--echo 
--echo 
--echo 





--disable_warnings
DROP FUNCTION IF EXISTS f1;
DROP TABLE IF EXISTS t_non_existing;
DROP TABLE IF EXISTS t1;
--enable_warnings

delimiter;
--#
-- source: t/sp.test:8160
CREATE FUNCTION f1() RETURNS INT
BEGIN
   DECLARE v INT;
   SELECT a INTO v FROM t_non_existing;
   RETURN 1;
END|
delimiter ;|

CREATE TABLE t1 (a INT) ENGINE = myisam;
INSERT INTO t1 VALUES (1);

--error ER_NO_SUCH_TABLE
SELECT * FROM t1 WHERE a = f1();

DROP FUNCTION f1;
DROP TABLE t1;





--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS p1;

delimiter;
--#
-- source: t/sp.test:8185
CREATE PROCEDURE p1(a INT, b CHAR)
BEGIN
  IF a > 0 THEN
    CALL p1(a-1, 'ab');
  ELSE
    SELECT 1;
  END IF;
END|
delimiter ;|

SET @save_max_sp_recursion= @@max_sp_recursion_depth;
SET @@max_sp_recursion_depth= 5;
CALL p1(4, 'a');
SET @@max_sp_recursion_depth= @save_max_sp_recursion;

DROP PROCEDURE p1;





--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS p1;

delimiter;
--#
-- source: t/sp.test:8210
CREATE PROCEDURE p1(a CHAR)
BEGIN
  SELECT 1;
  SELECT CAST('10x' as UNSIGNED INTEGER);
END|
delimiter ;|

CALL p1('data truncated parameter');

DROP PROCEDURE p1;





--disable_warnings
DROP PROCEDURE IF EXISTS p1;
DROP PROCEDURE IF EXISTS p2;
DROP PROCEDURE IF EXISTS p3;
DROP PROCEDURE IF EXISTS p4;
--enable_warnings

delimiter;
--#
-- source: t/sp.test:8233
CREATE PROCEDURE p1()
  CALL p2()|
CREATE PROCEDURE p2()
  CALL p3()|
CREATE PROCEDURE p3()
  CALL p4()|
CREATE PROCEDURE p4()
BEGIN
  SELECT 1;
  SELECT CAST('10x' as UNSIGNED INTEGER);
END|
delimiter ;|

CALL p1();

DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP PROCEDURE p3;
DROP PROCEDURE p4;

--disable_warnings
DROP FUNCTION IF EXISTS f1;
DROP FUNCTION IF EXISTS f2;
DROP FUNCTION IF EXISTS f3;
DROP FUNCTION IF EXISTS f4;
DROP TABLE IF EXISTS t1;
--enable_warnings

CREATE TABLE t1 (a CHAR(2));

INSERT INTO t1 VALUES ('aa');

delimiter;
--#
-- source: t/sp.test:8266
CREATE FUNCTION f1() RETURNS CHAR
  RETURN (SELECT f2())|
CREATE FUNCTION f2() RETURNS CHAR
  RETURN (SELECT f3())|
CREATE FUNCTION f3() RETURNS CHAR
  RETURN (SELECT f4())|
CREATE FUNCTION f4() RETURNS CHAR
BEGIN
  RETURN (SELECT a FROM t1);
END|
delimiter ;|

SELECT f1();

DROP FUNCTION f1;
DROP FUNCTION f2;
DROP FUNCTION f3;
DROP FUNCTION f4;
DROP TABLE t1;

--echo 
--echo 
--echo 
--echo 

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS p1;

CREATE PROCEDURE p1 ()
COMMENT
'12345678901234567890123456789012345678901234567890123456789012345678901234567890'
BEGIN
END;

SELECT routine_comment FROM information_schema.routines WHERE routine_name = "p1";

DROP PROCEDURE p1;


--echo 
--echo 
--echo 

--disable_warnings
DROP TABLE IF EXISTS t1;
DROP VIEW IF EXISTS t1, t2_unrelated;
DROP PROCEDURE IF EXISTS p1;
--enable_warnings

CREATE PROCEDURE p1(IN x INT) INSERT INTO t1 VALUES (x);
CREATE VIEW t1 AS SELECT 10 AS f1;

--echo 
--error ER_NON_INSERTABLE_TABLE
CALL p1(1);

CREATE TEMPORARY TABLE t1 (f1 INT);

--echo 
--echo 
CALL p1(2);

DROP VIEW t1;

--echo 
CALL p1(3);

--echo 
SELECT * FROM t1;

DROP TEMPORARY TABLE t1;
DROP PROCEDURE p1;

--echo 

CREATE PROCEDURE p1(IN x INT) INSERT INTO t1 VALUES (x);
CREATE VIEW t1 AS SELECT 10 AS f1;
CREATE VIEW v2_unrelated AS SELECT 1 AS r1;

--echo 
--error ER_NON_INSERTABLE_TABLE
CALL p1(4);

CREATE TEMPORARY TABLE t1 (f1 int);

ALTER VIEW v2_unrelated AS SELECT 2 AS r1;

--echo 
--echo 
CALL p1(5);

--echo 
SELECT * FROM t1;

DROP TEMPORARY TABLE t1;
DROP VIEW t1, v2_unrelated;
DROP PROCEDURE p1;

CREATE PROCEDURE p1(IN x INT) INSERT INTO t1 VALUES (x);
CREATE TEMPORARY TABLE t1 (f1 INT);

--echo 
CALL p1(6);

CREATE VIEW t1 AS SELECT 10 AS f1;

--echo 
--echo 
CALL p1(7);

DROP VIEW t1;

--echo 
SELECT * FROM t1;

DROP TEMPORARY TABLE t1;
DROP PROCEDURE p1;

--echo 
--echo 
--echo 
--disable_warnings
drop table if exists t1;
drop procedure if exists p1;
--enable_warnings
create table t1 (c1 int);
insert into t1 (c1) values (1), (2), (3), (4), (5);

delimiter;
--#
-- source: t/sp.test:8395
create procedure p1()
begin
  declare a integer;
  declare b integer;
  select * from t1 limit a, b;
end|
delimiter ;|
--echo 
call p1();
drop table t1;
create table t1 (a int);
insert into t1 (a) values (1), (2), (3), (4), (5);
--echo 
--echo 
--echo 
call p1();
drop table t1;
create table t1 (c1 int);
insert into t1 (c1) values (1), (2), (3), (4), (5);
drop procedure p1;
--echo 
--echo 
--error ER_SP_UNDECLARED_VAR
create procedure p1(p1 integer, p2 integer)
  select * from t1 limit a, b;
--echo 
--echo 
--echo 
--error ER_PARSE_ERROR
create procedure p1(p1 date, p2 date) select * from t1 limit p1, p2;
--error ER_PARSE_ERROR
create procedure p1(p1 integer, p2 float) select * from t1 limit p1, p2;
--error ER_PARSE_ERROR
create procedure p1(p1 integer, p2 char(1)) select * from t1 limit p1, p2;
--error ER_PARSE_ERROR
create procedure p1(p1 varchar(5), p2 char(1)) select * from t1 limit p1, p2;
--error ER_PARSE_ERROR
create procedure p1(p1 decimal, p2 decimal) select * from t1 limit p1, p2;
--error ER_PARSE_ERROR
create procedure p1(p1 double, p2 double) select * from t1 limit p1, p2;

--echo 
--echo 
--echo 
create procedure p1(p1 integer, p2 integer)
  select * from t1 limit p1, p2;

call p1(NULL, NULL);
call p1(0, 0);
call p1(0, -1);
call p1(-1, 0);
call p1(-1, -1);
call p1(0, 1);
call p1(1, 0);
call p1(1, 5);
call p1(3, 2);

delimiter;
--#
-- source: t/sp.test:8493
create function f1(p1 date, p2 date)
  returns int
begin
  declare a int;
  set a = (select count(*) from t1 limit p1, p2);
  return a;
end|

--error ER_PARSE_ERROR
create function f1(p1 integer, p2 float)
  returns int
begin
  declare a int;
  set a = (select count(*) from t1 limit p1, p2);
  return a;
end|

--error ER_PARSE_ERROR
create function f1(p1 integer, p2 char(1))
  returns int
begin
  declare a int;
  set a = (select count(*) from t1 limit p1, p2);
  return a;
end|

--error ER_PARSE_ERROR
create function f1(p1 varchar(5), p2 char(1))
  returns int
begin
  declare a int;
  set a = (select count(*) from t1 limit p1, p2);
  return a;
end|

--error ER_PARSE_ERROR
create function f1(p1 decimal, p2 decimal)
  returns int
begin
  declare a int;
  set a = (select count(*) from t1 limit p1, p2);
  return a;
end|

--error ER_PARSE_ERROR
create function f1(p1 double, p2 double)
  returns int
begin
  declare a int;
  set a = (select count(*) from t1 limit p1, p2);
  return a;
end|

--echo 
--echo 
--echo 

create function f1(p1 integer, p2 integer)
returns int
begin
  declare count int;
  set count= (select count(*) from (select * from t1 limit p1, p2) t_1);
  return count;
end|

delimiter ;|

select f1(0, 0);
select f1(0, -1);
select f1(-1, 0);
select f1(-1, -1);
select f1(0, 1);
select f1(1, 0);
select f1(1, 5);
select f1(3, 2);

--echo 
drop table t1;
drop procedure p1;
drop function f1;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1 (a INT);
CREATE TABLE t2 (a INT);
CREATE VIEW v1 AS SELECT a FROM t2;
CREATE PROCEDURE proc() SELECT * FROM t1 NATURAL JOIN v1;
ALTER TABLE t2 CHANGE COLUMN a b CHAR;

--echo
--error ER_VIEW_INVALID
CALL proc();
--error ER_VIEW_INVALID
CALL proc();

--echo
DROP TABLE t1,t2;
DROP VIEW v1;
DROP PROCEDURE proc;


--echo
--echo 
--echo 
--echo 
--echo 

--disable_warnings
DROP TABLE IF EXISTS t1;
DROP TABLE IF EXISTS t2;
DROP TABLE IF EXISTS t3;
DROP PROCEDURE IF EXISTS p1;
--enable_warnings

CREATE TABLE t1(a INT);
CREATE TABLE t2(a INT);
CREATE TABLE t3(a INT);

CREATE PROCEDURE p1()
  INSERT INTO t1(a) VALUES (1);

--echo
CREATE TRIGGER t1_ai AFTER INSERT ON t1
  FOR EACH ROW
    INSERT INTO t2(a) VALUES (new.a);

--echo
CALL p1();

--echo
CREATE TRIGGER t1_bi BEFORE INSERT ON t1
  FOR EACH ROW
    INSERT INTO t3(a) VALUES (new.a);

--echo
CALL p1();

--echo
DROP TABLE t1, t2, t3;
DROP PROCEDURE p1;
--echo


--echo
--echo 
--echo 
--echo 
--echo 

--disable_warnings
DROP TABLE IF EXISTS t1;
DROP PROCEDURE IF EXISTS p1;
--enable_warnings

CREATE TABLE t1 (s1 CHAR(5) CHARACTER SET utf8mb3);
INSERT INTO t1 VALUES ('a');

delimiter;
--#
-- source: t/sp.test:8655
CREATE PROCEDURE p1(dt DATETIME, i INT)
BEGIN
  SELECT
    CASE
      WHEN i = 1 THEN 2
      ELSE dt
    END AS x1;

  SELECT
    CASE _latin1'a'
      WHEN _utf8mb3'a' THEN 'A'
    END AS x2;

  SELECT
    CASE _utf8mb3'a'
      WHEN _latin1'a' THEN _utf8mb3'A'
    END AS x3;

  SELECT
    CASE s1
      WHEN _latin1'a' THEN _latin1'b'
      ELSE _latin1'c'
    END AS x4
  FROM t1;
END|

delimiter ;|

--echo
CALL p1('2011-04-03 05:14:10', 1);
CALL p1('2011-04-03 05:14:11', 2);
CALL p1('2011-04-03 05:14:12', 2);
CALL p1('2011-04-03 05:14:13', 2);

--echo
DROP TABLE t1;
DROP PROCEDURE p1;
--echo

--echo 
--echo 
--echo 
--echo 

--disable_warnings
DROP TABLE IF EXISTS t1;
DROP PROCEDURE IF EXISTS p1; 
DROP PROCEDURE IF EXISTS p2;
--enable_warnings

CREATE TABLE t1 (c1 INT); 
INSERT INTO t1 VALUES (1);

delimiter;
--#
-- source: t/sp.test:8710
CREATE PROCEDURE p1() 
BEGIN 
  DECLARE foo, cnt INT UNSIGNED DEFAULT 1; 
  SET foo = (SELECT MIN(c1) FROM t1 LIMIT cnt); 
END| 

CREATE PROCEDURE p2()
BEGIN

DECLARE iLimit INT;
DECLARE iVal INT;

DECLARE cur1 CURSOR FOR
  SELECT c1 FROM t1
  LIMIT iLimit;

SET iLimit=1;

OPEN cur1;
FETCH cur1 INTO iVal;

END|

delimiter ;|

CALL p1();
CALL p2();

DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP TABLE t1;

--echo
--echo 
--echo

delimiter;
--#
-- source: t/sp.test:8748
CREATE PROCEDURE p1(x INT UNSIGNED)
BEGIN
  SELECT c1, t2.c2, count(c3)
  FROM
    (
    SELECT 3 as c2 FROM dual WHERE x = 1
    UNION
    SELECT 2       FROM dual WHERE x = 1 OR x = 2
    ) AS t1,
    (
    SELECT '2012-03-01 01:00:00' AS c1, 3 as c2, 1 as c3 FROM dual
    UNION
    SELECT '2012-03-01 02:00:00',       3,       2       FROM dual
    UNION
    SELECT '2012-03-01 01:00:00',       2,       1       FROM dual
    ) AS t2
  WHERE t2.c2 = t1.c2
  GROUP BY c1 , c2
  ORDER BY c1 , c2
  ;
END|

delimiter ;|

--echo
CALL p1(1);
CALL p1(2);
CALL p1(1);

DROP PROCEDURE p1;

--echo 


--echo 
--echo 
--echo 

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP FUNCTION IF EXISTS f1;

delimiter $;
CREATE FUNCTION f1() RETURNS INT
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION BEGIN END;
  BEGIN
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION RETURN f1();
    BEGIN
     DECLARE CONTINUE HANDLER FOR SQLEXCEPTION RETURN f1();
     RETURN f1();
    END;
  END;
RETURN 1;
END $ 
delimiter ;$


SELECT f1();

DROP FUNCTION f1;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1 (a INT) ENGINE=myisam;
INSERT INTO t1 VALUES (1);
CREATE VIEW v1 AS SELECT a FROM t1;

CREATE PROCEDURE p1()
SELECT 1 FROM v1 JOIN t1 ON v1.a
WHERE (SELECT 1 FROM t1 WHERE v1.a)
;

CALL p1();
CALL p1();
DROP PROCEDURE p1;


prepare s from 'select 1 from `v1` join `t1` on `v1`.`a`
where (select 1 from `t1` where `v1`.`a`)';
execute s;
execute s;
prepare s from 'select 1 from `v1` join `t1` on `v1`.`a`';
execute s;
execute s;
prepare s from 'select 1 from `v1` join `t1` on `v1`.`a` join t1 as t2
on v1.a';
execute s;
execute s;
create view v2 as select 0 as a from t1;
prepare s from 'select 1 from `v2` join `t1` on `v2`.`a` join v1 on `v1`.`a`';
execute s;
execute s;
prepare s from 'select 1 from `v2` join `t1` on `v2`.`a`, v1 where `v1`.`a`';
execute s;
execute s;

DROP TABLE t1;
DROP VIEW v1,v2;

--echo 
--echo 
--echo 

--disable_warnings
DROP PROCEDURE IF EXISTS p1;
--enable_warnings

DELIMITER;
--#
-- source: t/sp.test:8860
CREATE PROCEDURE p1()
BEGIN
  DECLARE row_count INT DEFAULT 1;
  SELECT row_count;
  SELECT row_count();
  ROW_COUNT: WHILE row_count > 0 DO
    SET row_count = row_count - 1;
  END WHILE ROW_COUNT;
  SELECT ROW_COUNT;
END|

DELIMITER ;|

CALL p1();

DROP PROCEDURE p1;

--echo 
--echo 
--echo 

--disable_warnings
DROP FUNCTION if exists f1;
--enable_warnings
CREATE FUNCTION f1 (p_value INT) RETURNS INT DETERMINISTIC RETURN x;
--error ER_BAD_FIELD_ERROR
SELECT f1(1);
DROP FUNCTION f1;

--echo 
--echo 
--echo 

--disable_warnings
DROP FUNCTION IF EXISTS f1;
DROP FUNCTION IF EXISTS f2;
DROP FUNCTION IF EXISTS f3;
DROP FUNCTION IF EXISTS f4;
--enable_warnings

delimiter /;

CREATE FUNCTION f1() RETURNS VARCHAR(1)
BEGIN RETURN 'X'; END;/

CREATE FUNCTION f2() RETURNS CHAR(1)
BEGIN RETURN 'X'; END;/

CREATE FUNCTION f3() RETURNS VARCHAR(1)
BEGIN RETURN NULL; END;/

CREATE FUNCTION f4() RETURNS CHAR(1)
BEGIN RETURN NULL; END;/

delimiter ;/

SELECT f1() IS NULL;
SELECT f2() IS NULL;
SELECT f3() IS NULL;
SELECT f4() IS NULL;

DROP FUNCTION f1;
DROP FUNCTION f2;
DROP FUNCTION f3;
DROP FUNCTION f4;

--echo 

--echo 
--echo 
--echo 

CREATE TABLE t1(a INT);

delimiter;
--#
-- source: t/sp.test:8937
CREATE PROCEDURE p(p INT)
  SET p = DEFAULT|

--error ER_PARSE_ERROR
CREATE PROCEDURE p()
BEGIN
  DECLARE v INT;
  SET v = DEFAULT;
END|

--error ER_PARSE_ERROR
CREATE PROCEDURE p()
BEGIN
  DECLARE v INT DEFAULT 1;
  SET v = DEFAULT;
END|

--error ER_PARSE_ERROR
CREATE PROCEDURE p()
BEGIN
  DECLARE v INT DEFAULT (SELECT * FROM t1);
  SET v = DEFAULT;
END|

--error ER_PARSE_ERROR
CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW
BEGIN
  SET NEW.a = DEFAULT;
END|

delimiter ;|

--echo
--echo 
--echo

CREATE PROCEDURE p1()
  SET @@default_storage_engine = DEFAULT;

SET @default_storage_engine_saved = @@default_storage_engine;

SELECT @@default_storage_engine;
SET @@default_storage_engine = InnoDB;
SELECT @@default_storage_engine;

CALL p1();

SELECT @@default_storage_engine;

SET @@default_storage_engine = @default_storage_engine_saved;

DROP PROCEDURE p1;

DROP TABLE t1;

--echo 

--echo 
--echo 
--echo 
--echo 
SET @org_mode= @@sql_mode;
SET sql_mode= 'STRICT_TRANS_TABLES'; 

CREATE TABLE t1(a INT) ENGINE= InnoDB; 
INSERT INTO t1 VALUES (123456); 
DELIMITER $; 

CREATE PROCEDURE p1() 
BEGIN
 DECLARE `v` TINYINT; 
 DECLARE `c` CURSOR FOR SELECT a FROM t1; 
 BEGIN
  OPEN c; 
  FETCH c INTO v;   
  CLOSE c; 
 END; 
END $ 

DELIMITER ;$ 

--echo 
--echo 
--error ER_WARN_DATA_OUT_OF_RANGE
CALL p1(); 

--echo 
SET sql_mode= @org_mode;
DROP PROCEDURE p1;
DROP TABLE t1;

--echo 
--echo 
--echo 
SET sql_mode = 'only_full_group_by';
CREATE TABLE t1 ( a INT, b INT );
CREATE TABLE t2 ( a INT );

DELIMITER $$;

CREATE PROCEDURE p1 ()
BEGIN
  DECLARE output INT;
  SET output = ( SELECT b FROM t1 LEFT JOIN t2 USING ( a ) GROUP BY t1.a );
END $$

DELIMITER ;$$

--error ER_WRONG_FIELD_WITH_GROUP
CALL p1();
--error ER_WRONG_FIELD_WITH_GROUP
CALL p1();

DROP PROCEDURE p1;


--error ER_WRONG_FIELD_WITH_GROUP
PREPARE s FROM
 'SET @x = ( SELECT b FROM t1 LEFT JOIN t2 USING ( a ) GROUP BY t1.a )';

DROP TABLE t1, t2;
SET sql_mode = DEFAULT;

--echo 
--echo 
--echo 
CREATE TABLE t1 ( a INT );

SET @v = 1;

PREPARE stmt FROM 'SELECT 1 FROM ( SELECT ? FROM t1 GROUP BY a ) al;';
EXECUTE stmt USING @v;

PREPARE stmt FROM 'CREATE TABLE t2 AS SELECT ? FROM t1';
EXECUTE stmt USING @v;

DROP TABLE t1, t2;

--echo 
--echo 
--echo 
--echo 

CREATE DATABASE db1;
CREATE FUNCTION f1() RETURNS INT RETURN 1;
CREATE FUNCTION db1.f2() RETURNS INT RETURN test.f1();
CREATE USER myuser@'localhost';
GRANT ALL ON db1.* TO myuser@'localhost';
--disconnect default
--source include/wait_until_disconnected.inc
--connect(con1,localhost,myuser,,db1)
SELECT f2();
SELECT f2();
--disconnect con1
--source include/wait_until_disconnected.inc
--connect(default,localhost,root)
DROP DATABASE db1;
DROP USER myuser@localhost;
DROP FUNCTION f1;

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

CREATE FUNCTION f1(a INT) RETURNS INT return 1;
CREATE PROCEDURE p1(IN a INT, INOUT b INT, OUT c INT) select 1;

--echo 
--error ER_NO_SUCH_TABLE
SELECT * FROM mysql.proc;

--echo 
--sorted_result
--replace_column 24 <created> 25 <modified>
SELECT * FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'f1';
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS WHERE SPECIFIC_NAME = 'f1';

--echo 
--sorted_result
--replace_column 24 <created> 25 <modified>
SELECT * FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'p1';
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS WHERE SPECIFIC_NAME = 'p1';

--echo 
ALTER FUNCTION f1 READS SQL DATA;


DROP FUNCTION f1;
DROP PROCEDURE p1;

--echo 
--echo 
--echo 

--echo 
CREATE USER user_name_robert_golebiowski1234@oh_my_gosh_this_is_a_long_hostname_look_at_it_it_has_60_char;
--echo 
CREATE DEFINER=user_name_robert_golebiowski1234@oh_my_gosh_this_is_a_long_hostname_look_at_it_it_has_60_char PROCEDURE test.proc_test() SELECT CURRENT_USER();
--echo 
CREATE DEFINER=user_name_robert_golebiowski1234@oh_my_gosh_this_is_a_long_hostname_look_at_it_it_has_60_char FUNCTION test.f_test() RETURNS INT RETURN 1;

--replace_column 6 
SHOW PROCEDURE STATUS LIKE 'proc_test';
DROP PROCEDURE test.proc_test;

--replace_column 6 
SHOW FUNCTION STATUS LIKE 'f_test';
DROP FUNCTION test.f_test;

DROP USER user_name_robert_golebiowski1234@oh_my_gosh_this_is_a_long_hostname_look_at_it_it_has_60_char;


set @old_concurrent_insert= @@global.concurrent_insert;
set @@global.concurrent_insert= 0;


--source include/count_sessions.inc

--disable_warnings
drop table if exists t1,t3;
--enable_warnings
delimiter;
--#
-- source: t/sp_debug.test:10
CREATE PROCEDURE p1() SELECT 1 AS my_column;
--#
-- source: t/sp_debug.test:12
SET DEBUG='+d,fail_stored_routine_load';
--#
-- source: t/sp_debug.test:17
SET DEBUG='-d,fail_stored_routine_load';
--#
-- source: t/sp_debug.test:26
SET DEBUG='+d,simulate_routine_length_error';
--#
-- source: t/sp_debug.test:28
CREATE PROCEDURE p1() SELECT "simulate_routine_length_error";
--#
-- source: t/sp_debug.test:29
SET DEBUG='-d,simulate_routine_length_error';
--#
-- source: t/sp_debug.test:32
CREATE SCHEMA new_db;
--#
-- source: t/sp_debug.test:33
CREATE PROCEDURE new_db.proc() SELECT 1 AS my_column;
--#
-- source: t/sp_debug.test:35
SET DEBUG='+d,fail_drop_db_routines';
--#
-- source: t/sp_debug.test:37
DROP SCHEMA IF EXISTS new_db;
--#
-- source: t/sp_debug.test:38
SET DEBUG='-d,fail_drop_db_routines';
--#
-- source: t/sp_debug.test:48
DROP SCHEMA new_db;
--#
-- source: t/sp_gis.test:17
drop function if exists a;
--#
-- source: t/sp_gis.test:18
drop function if exists st_x;
--#
-- source: t/sp_gis.test:19
drop function if exists st_y;
--#
-- source: t/sp_gis.test:22
create function a() returns int
return 1;
--#
-- source: t/sp_gis.test:25
create function st_x() returns int
return 2;
--#
-- source: t/sp_gis.test:28
create function st_y() returns int
return 3;
--#
-- source: t/sp_gis.test:31
select a();
--#
-- source: t/sp_gis.test:33
select st_x();
--#
-- source: t/sp_gis.test:35
select st_y();
--#
-- source: t/sp_gis.test:36
select st_x(ST_PointFromText("POINT(10 20)")), st_y(ST_PointFromText("POINT(10 20)"));
--#
-- source: t/sp_gis.test:43
drop function a;
--#
-- source: t/sp_gis.test:44
drop function st_x;
--#
-- source: t/sp_gis.test:45
drop function st_y;
--#
-- source: t/sp_stress_case.test:7
DROP PROCEDURE IF EXISTS proc_19194_codegen;
--#
-- source: t/sp_stress_case.test:8
DROP PROCEDURE IF EXISTS bug_19194_simple;
--#
-- source: t/sp_stress_case.test:9
DROP PROCEDURE IF EXISTS bug_19194_searched;
--#
-- source: t/sp_sync.test:31
SET DEBUG_SYNC= 'before_execute_sql_command SIGNAL before WAIT_FOR changed';
--#
-- source: t/sp_sync.test:37
SET DEBUG_SYNC= 'now WAIT_FOR before';
--#
-- source: t/sp_sync.test:40
CREATE FUNCTION f1() RETURNS INT RETURN 2;
--#
-- source: t/sp_sync.test:41
SET DEBUG_SYNC= 'now SIGNAL changed';
--#
-- source: t/sp_sync.test:69
CREATE FUNCTION f1() RETURNS INT RETURN 0;
--#
-- source: t/sp_sync.test:73
SET DEBUG_SYNC= 'after_wait_locked_pname SIGNAL locked WAIT_FOR issued';
--#
-- source: t/sp_sync.test:92
SET DEBUG_SYNC= 'now SIGNAL issued';
--#
-- source: t/sp_sync.test:109
CREATE TABLE t0 (b INTEGER);
--#
-- source: t/sp_sync.test:111
CREATE FUNCTION f1(b INTEGER) RETURNS INTEGER RETURN 1;
--#
-- source: t/sp_sync.test:112
CREATE PROCEDURE p1() SELECT COUNT(f1(a)) FROM t1, t0;
--#
-- source: t/sp_sync.test:114
INSERT INTO t0 VALUES(1);
--#
-- source: t/sp_sync.test:115
INSERT INTO t1 VALUES(1), (2);
--#
-- source: t/sp_sync.test:121
SET DEBUG_SYNC= 'after_open_table_mdl_shared SIGNAL locked_t1 WAIT_FOR go_for_t0';
--#
-- source: t/sp_sync.test:131
SET DEBUG_SYNC= 'now WAIT_FOR locked_t1';
--#
-- source: t/sp_sync.test:135
SET DEBUG_SYNC= 'mdl_acquire_lock_wait SIGNAL go_for_t0';
--#
-- source: t/sp_sync.test:162
CREATE FUNCTION mIxEdCaSe() RETURNS INT RETURN 1;
--#
-- source: t/sp_sync.test:163
SET DEBUG_SYNC='after_shared_lock_pname SIGNAL locked WAIT_FOR continue';
--#
-- source: t/sp_sync.test:194
SET DEBUG_SYNC='after_acquiring_mdl_lock_on_routine SIGNAL locked WAIT_FOR continue';
--#
-- source: t/sp_sync.test:252
CREATE PROCEDURE mIxEdCaSe() BEGIN END;
--#
-- source: t/sp_trans.test:21
drop procedure if exists bug8850|
--enable_warnings
create table t1 (a int) engine=innodb|
create procedure bug8850()
begin
  truncate table t1; insert t1 values (1); rollback;
end|

set autocommit=0|
insert t1 values (2)|
call bug8850()|
commit|
select * from t1|

call bug8850()|
set autocommit=1|
select * from t1|
drop table t1|
drop procedure bug8850|






--disable_warnings
drop function if exists bug10015_1|
drop function if exists bug10015_2|
drop function if exists bug10015_3|
drop function if exists bug10015_4|
drop function if exists bug10015_5|
drop function if exists bug10015_6|
drop function if exists bug10015_7|
drop procedure if exists bug10015_8|
--enable_warnings
create table t1 (id int) engine=innodb|
create table t2 (id int primary key, j int) engine=innodb|
insert into t1 values (1),(2),(3)|
create function bug10015_1() returns int return (select count(*) from t1)|
select *, bug10015_1() from t1|
drop function bug10015_1|

create function bug10015_2() returns int 
  begin
    declare i, s int;
    set i:= (select min(id) from t1);
    set s:= (select max(id) from t1);
    return (s - i);
  end|
select *, bug10015_2() from t1|
drop function bug10015_2|
create function bug10015_3() returns int 
  return (select max(a.id - b.id) from t1 as a, t1 as b where a.id >= b.id)|
select *, bug10015_3() from t1|
drop function bug10015_3|
create function bug10015_4(i int) returns int 
  begin
    declare m int;
    set m:= (select max(id) from t2);
    insert into t2 values (i, m);
    return m;
  end|
select *, bug10015_4(id) from t1|
select * from t2|
drop function bug10015_4|



create function bug10015_5(i int) returns int
  begin
    if (i = 5) then
      insert into t2 values (1, 0);
    end if;
    return i;
  end|
--error ER_DUP_ENTRY
insert into t1 values (bug10015_5(4)), (bug10015_5(5))|
select * from t1|
drop function bug10015_5|





create function bug10015_6(i int) returns int
  begin
    declare continue handler for sqlexception set @error_in_func:= 1;
    if (i = 5) then
      insert into t2 values (4, 0), (1, 0);
    end if;
    return i;
  end|
set @error_in_func:= 0|
insert into t1 values (bug10015_6(5)), (bug10015_6(6))|
select @error_in_func|
select * from t1|
select * from t2|
drop function bug10015_6|



--error 1422
create function bug10015_7() returns int
  begin
    alter table t1 add k int;
    return 1;
  end|
--error 1422
create function bug10015_7() returns int
  begin
    start transaction;
    return 1;
  end|
--error 1422
create function bug10015_7() returns int
  begin
    drop table t1;
    return 1;
  end|

create function bug10015_7() returns int
  begin
    drop temporary table t1;
    return 1;
  end|
drop function bug10015_7|
--error 1422
create function bug10015_7() returns int
  begin
    commit;
    return 1;
  end|

create function bug10015_7() returns int
  begin
    call bug10015_8();
    return 1;
  end|
create procedure bug10015_8() alter table t1 add k int|
--error 1422
select *, bug10015_7() from t1|
drop procedure bug10015_8|
create procedure bug10015_8() start transaction|
--error 1422
select *, bug10015_7() from t1|
drop procedure bug10015_8|


create procedure bug10015_8() drop temporary table if exists t1_temp|
--disable_warnings
select *, bug10015_7() from t1|
--enable_warnings
drop procedure bug10015_8|
create procedure bug10015_8() commit|
--error 1422
select *, bug10015_7() from t1|
drop procedure bug10015_8|
drop function bug10015_7|
drop table t1, t2|














--disable_warnings
drop function if exists bug13825_0|
drop function if exists bug13825_1|
drop function if exists bug13825_2|
drop function if exists bug13825_3|
drop function if exists bug13825_4|
drop function if exists bug13825_5|
drop procedure if exists bug13825_0|
drop procedure if exists bug13825_1|
drop procedure if exists bug13825_2|
drop table if exists t1|
--enable_warnings
create table t1 (i int) engine=innodb|
create table t2 (i int) engine=innodb|
create function bug13825_0() returns int
begin
  rollback to savepoint x;
  return 1;
end|
create function bug13825_1() returns int
begin
  release savepoint x;
  return 1;
end|
create function bug13825_2() returns int
begin
  insert into t1 values (2);
  savepoint x;
  insert into t1 values (3);
  rollback to savepoint x;
  insert into t1 values (4);
  return 1;
end|
create procedure bug13825_0()
begin
  rollback to savepoint x;
end|
create procedure bug13825_1()
begin
  release savepoint x;
end|
create procedure bug13825_2()
begin
  savepoint x;
end|
insert into t2 values (1)|
create trigger t2_bi before insert on t2 for each row
  rollback to savepoint x|
create trigger t2_bu before update on t2 for each row
  release savepoint x|
create trigger t2_bd before delete on t2 for each row
begin
  insert into t1 values (2);
  savepoint x;
  insert into t1 values (3);
  rollback to savepoint x;
  insert into t1 values (4);
end|
create function bug13825_3(rb int) returns int
begin
  insert into t1 values(1);
  savepoint x;
  insert into t1 values(2);
  if rb then
    rollback to savepoint x;
  end if;
  insert into t1 values(3);
  return rb;
end|
create function bug13825_4() returns int
begin
  savepoint x;
  insert into t1 values(2);
  rollback to savepoint x;
  return 0;
end|
create function bug13825_5(p int) returns int
begin
  savepoint x;
  insert into t2 values(p);
  rollback to savepoint x;
  insert into t2 values(p+1);
  return p;
end|
set autocommit= 0|

begin |
insert into t1 values (1)|
savepoint x|
--error ER_SP_DOES_NOT_EXIST
set @a:= bug13825_0()|
--error ER_SP_DOES_NOT_EXIST
insert into t2 values (2)|
--error ER_SP_DOES_NOT_EXIST
set @a:= bug13825_1()|
--error ER_SP_DOES_NOT_EXIST
update t2 set i = 2|
set @a:= bug13825_2()|
select * from t1|
rollback to savepoint x|
select * from t1|
delete from t2|
select * from t1|
rollback to savepoint x|
select * from t1|

release savepoint x|
set @a:= bug13825_2()|
select * from t1|
--error ER_SP_DOES_NOT_EXIST
rollback to savepoint x|
delete from t1|
commit|

begin|
insert into t1 values (5)|
savepoint x|
insert into t1 values (6)|
call bug13825_0()|
select * from t1|
call bug13825_1()|
--error ER_SP_DOES_NOT_EXIST
rollback to savepoint x|
savepoint x|
insert into t1 values (7)|
call bug13825_2()|
rollback to savepoint x|
select * from t1|
delete from t1|
commit|
set autocommit= 1|


select bug13825_3(0)|
select * from t1|
delete from t1|
select bug13825_3(1)|
select * from t1|
delete from t1|


set autocommit= 0|
begin|
insert into t1 values (1)|
set @a:= bug13825_4()|
select * from t1|
delete from t1|
commit|
set autocommit= 1|

drop table t2|
create table t2 (i int) engine=innodb|
insert into t1 values (1), (bug13825_5(2)), (3)|
select * from t1|
select * from t2|

drop function bug13825_0|
drop function bug13825_1|
drop function bug13825_2|
drop function bug13825_3|
drop function bug13825_4|
drop function bug13825_5|
drop procedure bug13825_0|
drop procedure bug13825_1|
drop procedure bug13825_2|
drop table t1, t2|





--disable_warnings
drop table if exists t3|
drop procedure if exists bug14840_1|
drop procedure if exists bug14840_2|
--enable_warnings

create table t3
(
  x int,
  y int,
  primary key (x)
) engine=InnoDB|




create procedure bug14840_1()
begin
  declare err int default 0;
  declare continue handler for sqlexception
    set err = err + 1;

  start transaction;
  update t3 set x = 1, y = 42 where x = 2;
  insert into t3 values (3, 4711);
  if err > 0 then
    rollback;
  else
    commit;
  end if;
  select * from t3;
end|


create procedure bug14840_2()
begin
  declare err int default 0;
  declare continue handler for sqlexception
    begin
      set err = err + 1;
      select err as 'Ping';
    end;

  update t3 set x = 1, y = 42 where x = 2;
  update t3 set x = 1, y = 42 where x = 2;
  insert into t3 values (3, 4711);
  select * from t3;
end|

insert into t3 values (1, 3), (2, 5)|
call bug14840_1()|

delete from t3|
insert into t3 values (1, 3), (2, 5)|
call bug14840_2()|

drop procedure bug14840_1|
drop procedure bug14840_2|
drop table t3|





--disable_warnings
drop procedure if exists bug10656_create_index|
drop procedure if exists bug10656_myjoin|
drop procedure if exists bug10656_truncate_table|
--enable_warnings

CREATE TABLE t3 (
  `ID` int(11) default NULL,
  `txt` char(5) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1|

INSERT INTO t3 (`ID`,`txt`) VALUES
 (1,'a'), (2,'b'), (3,'c'), (4,'d')|

CREATE TABLE t4 (
  `ID` int(11) default NULL,
  `txt` char(5) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1|

INSERT INTO t4 (`ID`,`txt`) VALUES
 (1,'a'), (2,'b'), (3,'c'), (4,'d')|

create procedure bug10656_create_index()
begin
  create index bug10656_my_index on t3 (ID);
end|
call bug10656_create_index()|

create procedure bug10656_myjoin()
begin
  update t3, t4 set t3.txt = t4.txt where t3.id = t4.id;
end|
call bug10656_myjoin()|

create procedure bug10656_truncate_table()
begin
  truncate table t3;
end|
call bug10656_truncate_table()|


drop procedure bug10656_create_index|
drop procedure bug10656_myjoin|
drop procedure bug10656_truncate_table|
drop table t3, t4|




--disable_warnings
create table t3 (
  a int primary key,
  ach char(1)
) engine = innodb|

create table t4 (
  b int  primary key,
  bch char(1)
) engine = innodb|
--enable_warnings

insert ignore into t3 values (1 , 'aCh1' ) , ('2' , 'aCh2')|
insert ignore into t4 values (1 , 'bCh1' )|

--disable_warnings
drop procedure if exists bug3448|
--enable_warnings
create procedure bug3448()
  select * from t3 inner join t4 on t3.a = t4.b|

select * from t3 inner join t4 on t3.a = t4.b|
call bug3448()|
call bug3448()|

drop procedure bug3448|
drop table t3, t4|







--disable_warnings
drop procedure if exists bug14210|
--enable_warnings
set @@session.max_heap_table_size=16384|
select @@session.max_heap_table_size|

create table t3 (a char(255)) engine=InnoDB|
create procedure bug14210_fill_table()
begin
  declare table_size, max_table_size int default 0;
  select @@session.max_heap_table_size into max_table_size;
  delete from t3;
  insert into t3 (a) values (repeat('a', 255));
  repeat
    insert into t3 select a from t3;
    select count(*)*255 from t3 into table_size;
  until table_size > max_table_size*2 end repeat;
end|
--disable_warnings
call bug14210_fill_table()|
--enable_warnings
drop procedure bug14210_fill_table|
create table t4 like t3|

create procedure bug14210()
begin
  declare a char(255);
  declare done int default 0;
  declare c cursor for select * from t3;
  declare continue handler for sqlstate '02000' set done = 1;
  open c;
  repeat
    fetch c into a;
    if not done then
       insert into t4 values (upper(a));
    end if;
  until done end repeat;
  close c;
end|
call bug14210()|
select count(*) from t4|

drop table t3, t4|
drop procedure bug14210|
set @@session.max_heap_table_size=default|







CREATE DATABASE db_bug7787|
use db_bug7787|



CREATE PROCEDURE p1()
  SHOW ENGINE INNODB STATUS; |

CREATE USER user_bug7787@localhost|
GRANT EXECUTE ON PROCEDURE p1 TO user_bug7787@localhost|



DROP DATABASE db_bug7787|
drop user user_bug7787@localhost|
use test|





create table t3 (f1 int, f2 varchar(3), primary key(f1)) engine=innodb|
insert into t3 values (1,'aaa'),(2,'bbb'),(3,'ccc')|
CREATE FUNCTION bug13575 ( p1 integer ) 
returns varchar(3) 
BEGIN 
DECLARE v1 VARCHAR(10) DEFAULT null;
SELECT f2 INTO v1 FROM t3 WHERE f1 = p1; 
RETURN v1;
END|
select distinct f1, bug13575(f1) from t3 order by f1|
drop function bug13575|
drop table t3|

delimiter ;|
--#
-- source: t/sp_trans_log.test:16
drop function if exists bug23333;
--#
-- source: t/sp_trans_log.test:19
CREATE TABLE t1 (a int  NOT NULL auto_increment primary key) ENGINE=MyISAM;
--#
-- source: t/sp_trans_log.test:20
CREATE TABLE t2 (a int  NOT NULL auto_increment, b int, PRIMARY KEY (a)) ENGINE=InnoDB;
--#
-- source: t/sp_trans_log.test:25
create function bug23333() 
RETURNS int(11)
DETERMINISTIC
begin
  insert into t1 values (null);
  select count(*) from t1 into @a;
  return @a;
end;
--#
-- source: t/sp_trans_log.test:37
insert into t2 values (bug23333(),1);
--#
-- source: t/sp_trans_log.test:43
select count(*),@a from t1  ;
--#
-- source: t/sp_trans_myisam.test:9
SELECT @@GLOBAL.default_storage_engine INTO @old_engine|
SET @@GLOBAL.default_storage_engine=InnoDB|
SET @@SESSION.default_storage_engine=InnoDB|

SHOW GLOBAL VARIABLES LIKE 'default_storage_engine'|
SHOW SESSION VARIABLES LIKE 'default_storage_engine'|
CREATE PROCEDURE bug11758414()
BEGIN
 SET @@GLOBAL.default_storage_engine="MyISAM";
 SET @@SESSION.default_storage_engine="MyISAM";
 
 SHOW GLOBAL VARIABLES LIKE 'default_storage_engine';
 SHOW SESSION VARIABLES LIKE 'default_storage_engine';
 CREATE TABLE t1 (id int);
 CREATE TABLE t2 (id int) ENGINE=InnoDB;
 
 SHOW CREATE TABLE t1;
 
 SHOW CREATE TABLE t2;
END;
|
CALL bug11758414|

SHOW GLOBAL VARIABLES LIKE 'default_storage_engine'|
SHOW SESSION VARIABLES LIKE 'default_storage_engine'|
DROP PROCEDURE bug11758414|
DROP TABLE t1, t2|
SET @@GLOBAL.default_storage_engine=@old_engine|

--echo 
--echo 
--echo 


CREATE TABLE t1_not_null (f1 BIGINT, f2 BIGINT NOT NULL)|
CREATE TABLE t1_aux (f1 BIGINT, f2 BIGINT)|
INSERT INTO t1_aux VALUES (1,1)|

CREATE FUNCTION f1_two_inserts() returns INTEGER
BEGIN
   INSERT INTO t1_not_null SET f1 = 10, f2 = NULL;
   RETURN 1;
END|


UPDATE t1_aux SET f2 = 2 WHERE f1 = f1_two_inserts()|


ALTER TABLE t1_not_null ENGINE = InnoDB|
ALTER TABLE t1_aux ENGINE = InnoDB|


UPDATE t1_aux SET f2 = 2 WHERE f1 = f1_two_inserts()|

DROP TABLE t1_aux, t1_not_null|
DROP FUNCTION f1_two_inserts|

--echo 
--echo 
--echo 

--disable_warnings
DROP PROCEDURE IF EXISTS p1|
DROP TABLE IF EXISTS t1|
--enable_warnings

CREATE TABLE t1 (a INT) ENGINE=INNODB|

CREATE PROCEDURE p1()
BEGIN
  TRUNCATE TABLE t1;
END|

LOCK TABLES t1 WRITE|
CALL p1()|
FLUSH TABLES;
UNLOCK TABLES|
CALL p1()|

DROP PROCEDURE p1|
DROP TABLE t1|

delimiter ;|
--#
-- source: t/sp_validation.test:27
INSERT INTO t2 VALUES (11, 12), (21, 22);
--#
-- source: t/sp_validation.test:29
CREATE TRIGGER t3_ai AFTER INSERT ON t3 FOR EACH ROW
  INSERT INTO t1 SELECT * FROM t2;
--#
-- source: t/sp_validation.test:38
ALTER TABLE t2 ADD COLUMN c INT;
--#
-- source: t/sp_validation.test:39
INSERT INTO t2 VALUES (31, 32, 33);
--#
-- source: t/sp_validation.test:41
INSERT INTO t3 (a) VALUES (2);
--#
-- source: t/sp_validation.test:61
CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW
BEGIN
  SET @a = OLD.a;
  SET @b = NEW.a;
  SELECT OLD.a INTO @c;
  SELECT NEW.a INTO @d;

  SET NEW.a = NEW.a * 2;
END|

delimiter ;|

UPDATE t1 SET a = a * 10;

SELECT @a, @c, @b, @d;

SELECT a FROM t1;

DROP TABLE t1;



--echo

CREATE TABLE t1 (a INT);
INSERT INTO t1 VALUES (1), (2);

CREATE PROCEDURE p1()
  SELECT * FROM t1;

CALL p1();

--echo
--echo 
--echo 
ALTER TABLE t1 ADD COLUMN b INT DEFAULT 0;
CALL p1();

--echo
--echo 
--echo 
ALTER TABLE t1 DROP COLUMN a;
CALL p1();

--echo
--echo 
ALTER TABLE t1 CHANGE COLUMN b b VARCHAR(255) DEFAULT 'n/a';
DELETE FROM t1;
INSERT INTO t1 VALUES (b), ('hello');
CALL p1();

--echo
--echo 
--echo 

DROP TABLE t1;
DROP PROCEDURE p1;

CREATE TABLE t1 (a INT);
INSERT INTO t1 VALUES (1), (2);

CREATE PROCEDURE p1()
  SELECT * FROM t1;

CALL p1();

DROP TABLE t1;

--error ER_NO_SUCH_TABLE
CALL p1();

CREATE TABLE t1 (a INT);
INSERT INTO t1 VALUES (1), (2);

CALL p1();

--echo
--echo 
--echo 

DROP TABLE t1;
DROP PROCEDURE p1;

CREATE TABLE t1 (a INT);
INSERT INTO t1 VALUES (1), (2);

CREATE PROCEDURE p1()
  SELECT * FROM t1;

CALL p1();

DROP TABLE t1;

--error ER_NO_SUCH_TABLE
CALL p1();

CREATE TABLE t1 (b VARCHAR(10), c VARCHAR(10));
INSERT INTO t1 VALUES ('a', 'b'), ('c', 'd');

CALL p1();

DROP TABLE t1;
DROP PROCEDURE p1;



--echo
--echo 
--echo 
--echo 

CREATE VIEW v1 AS SELECT 1, 2, 3;

CREATE PROCEDURE p1()
  SELECT * FROM v1;

CALL p1();

ALTER VIEW v1 AS SELECT 1, 2, 3, 4, 5;

CALL p1();

--echo
--echo 
--echo 
--echo 

ALTER VIEW v1 AS SELECT 1, 5;

CALL p1();

--echo
--echo 
--echo 
--echo 

CREATE TABLE t1(a INT, b INT);
INSERT INTO t1 VALUES (1, 2);

DROP VIEW v1;
CREATE VIEW v1 AS SELECT * FROM t1;

DROP PROCEDURE p1;
CREATE PROCEDURE p1()
  SELECT * FROM v1;

CALL p1();

ALTER TABLE t1 ADD COLUMN c INT DEFAULT 3;






CALL p1();

--echo
--echo 
--echo 
--echo 

DROP TABLE t1;
CREATE TABLE t1(a INT, b INT, c INT);
INSERT INTO t1 VALUES (1, 2, 3);

DROP VIEW v1;
CREATE VIEW v1 AS SELECT b, c FROM t1;

DROP PROCEDURE p1;
CREATE PROCEDURE p1()
  SELECT * FROM v1;

CALL p1();

ALTER TABLE t1 DROP COLUMN a;

CALL p1();

ALTER TABLE t1 DROP COLUMN b;



--error ER_VIEW_INVALID
CALL p1();

--echo
--echo 
--echo 
--echo 

DROP TABLE t1;
CREATE TABLE t1(a INT, b INT, c INT);
INSERT INTO t1 VALUES (1, 2, 3);

DROP VIEW v1;
CREATE VIEW v1 AS SELECT b, c FROM t1;

DROP PROCEDURE p1;
CREATE PROCEDURE p1()
  SELECT * FROM v1;

CALL p1();

ALTER TABLE t1 CHANGE COLUMN b b VARCHAR(255) DEFAULT 'n/a';
DELETE FROM t1;
INSERT INTO t1(a, c) VALUES (10, 30);

CALL p1();

--echo
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

DROP VIEW v1;
DROP TABLE t1;
DROP PROCEDURE p1;

CREATE VIEW v1 AS SELECT 1, 2, 3;

CREATE PROCEDURE p1()
  SELECT * FROM v1;

CALL p1();

DROP VIEW v1;

--error ER_NO_SUCH_TABLE
CALL p1();

CREATE VIEW v1 AS SELECT 4, 5, 6;

CALL p1();

--echo
--echo 
--echo 
--echo 

DROP VIEW v1;
DROP PROCEDURE p1;

CREATE TABLE t1(a INT, b INT);
INSERT INTO t1 VALUES (1, 2);

CREATE VIEW v1 AS SELECT * FROM t1;

CREATE PROCEDURE p1()
  SELECT * FROM v1;

CALL p1();

DROP TABLE t1;

--error ER_VIEW_INVALID
CALL p1();

CREATE TABLE t1(a VARCHAR(255), b VARCHAR(255));
INSERT INTO t1 VALUES ('a', 'b'), ('c', 'd');

CALL p1();

DROP VIEW v1;
DROP TABLE t1;
DROP PROCEDURE p1;

--echo 
--echo 
--echo 
--echo 

CREATE TEMPORARY TABLE t1(a INT, b INT);
INSERT INTO t1 VALUES (1, 2);

CREATE PROCEDURE p1() SELECT * FROM t1;

CALL p1();

ALTER TABLE t1 ADD COLUMN c INT DEFAULT 3;

CALL p1();

--echo 
--echo 
--echo 
--echo 

ALTER TABLE t1 DROP COLUMN a;

CALL p1();

--echo 
--echo 
--echo 
--echo 

ALTER TABLE t1 CHANGE COLUMN b b VARCHAR(255) DEFAULT 'n/a';
INSERT INTO t1(c) VALUES (4);

CALL p1();

--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

DROP TEMPORARY TABLE t1;
CREATE TEMPORARY TABLE t1(a INT, b INT);
INSERT INTO t1 VALUES (1, 2);

CALL p1();

DROP TEMPORARY TABLE t1;
CREATE TEMPORARY TABLE t1(a VARCHAR(255), b VARCHAR(255), c VARCHAR(255));
INSERT INTO t1 VALUES ('aa', 'bb', 'cc');

CALL p1();

DROP TEMPORARY TABLE t1;
DROP PROCEDURE p1;



--echo
--echo 
--echo 

CREATE TABLE t1(a INT, b INT);
INSERT INTO t1 VALUES (1, 2);

CREATE PROCEDURE p1() SELECT a, b FROM t1;

CALL p1();

ALTER TABLE t1 DROP COLUMN b;

--error ER_BAD_FIELD_ERROR
CALL p1();

DROP PROCEDURE p1;
DROP TABLE t1;

--echo
--echo 
--echo 

CREATE TEMPORARY TABLE t1(a INT, b INT);
INSERT INTO t1 VALUES (1, 2);

CREATE PROCEDURE p1() SELECT a, b FROM t1;

CALL p1();

ALTER TABLE t1 DROP COLUMN b;

--error ER_BAD_FIELD_ERROR
CALL p1();

DROP PROCEDURE p1;
DROP TEMPORARY TABLE t1;

--echo
--echo 
--echo 

CREATE VIEW v1 AS SELECT 1 AS a, 2 AS b;

CREATE PROCEDURE p1() SELECT a, b FROM v1;

CALL p1();

ALTER VIEW v1 AS SELECT 1 AS a;

--error ER_BAD_FIELD_ERROR
CALL p1();

DROP PROCEDURE p1;
DROP VIEW v1;

--echo
--echo 
--echo 

CREATE TABLE t1(a INT, b INT);
INSERT INTO t1 VALUES (1, 2);

CREATE PROCEDURE p1() SELECT a, b FROM t1;

CALL p1();

DROP TABLE t1;

--error ER_NO_SUCH_TABLE
CALL p1();

DROP PROCEDURE p1;

--echo
--echo 
--echo 

CREATE VIEW v1 AS SELECT 1 AS a, 2 AS b;

CREATE PROCEDURE p1() SELECT a, b FROM v1;

CALL p1();

DROP VIEW v1;

--error ER_NO_SUCH_TABLE
CALL p1();

DROP PROCEDURE p1;

--echo
--echo 
--echo 

CREATE TEMPORARY TABLE t1(a INT, b INT);
INSERT INTO t1 VALUES (1, 2);

CREATE PROCEDURE p1() SELECT a, b FROM t1;

CALL p1();

DROP TABLE t1;

--error ER_NO_SUCH_TABLE
CALL p1();

DROP PROCEDURE p1;

--echo
--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1(a INT);
CREATE TABLE t2(a INT);

delimiter;
--#
-- source: t/sp_validation.test:695
CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW
BEGIN
  SET @x = OLD.a;
  SET @y = NEW.a;
END|

delimiter ;|

--echo
SET @x = 0, @y = 0;
UPDATE t1 SET a = 3, b = 4;
SELECT @x, @y;

--echo
ALTER TABLE t1 ADD COLUMN c INT DEFAULT -1;

--echo
SET @x = 0, @y = 0;
UPDATE t1 SET a = 5, b = 6;
SELECT @x, @y;

--echo
ALTER TABLE t1 CHANGE COLUMN a a VARCHAR(255);

--echo
SET @x = 0, @y = 0;
UPDATE t1 SET a = CONCAT('xxx_', a), b = 7;
SELECT @x, @y;

--echo
DROP TABLE t1;

--echo
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1(a INT, b INT);
INSERT INTO t1 VALUES (1, 2);

delimiter;
--#
-- source: t/sp_validation.test:741
CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW
BEGIN
  SET @x = OLD.a;
  SET @y = NEW.b;
END|

delimiter ;|

--echo
UPDATE t1 SET a = 3, b = 4;

--echo
ALTER TABLE t1 CHANGE COLUMN a a2 INT;

--echo
--error ER_BAD_FIELD_ERROR
UPDATE t1 SET a2 = 5, b = 6;

--echo
ALTER TABLE t1 CHANGE COLUMN a2 a INT;
ALTER TABLE t1 CHANGE COLUMN b b2 INT;

--echo
--error ER_BAD_FIELD_ERROR
UPDATE t1 SET a = 5, b2 = 6;

--echo
DROP TABLE t1;



--echo
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1(a INT, b INT);
INSERT INTO t1 VALUES (1, 2);

delimiter;
--#
-- source: t/sp_validation.test:785
CREATE PROCEDURE p1()
  ALTER TABLE t1 ADD COLUMN c INT DEFAULT 3|

CREATE PROCEDURE p2()
BEGIN
  SELECT a, b FROM t1;
  CALL p1();
  SELECT a, b FROM t1;
END|

delimiter ;|

--echo
CALL p2();
--echo

DROP PROCEDURE p1;
DROP PROCEDURE p2;

DROP TABLE t1;

--echo
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

CREATE TEMPORARY TABLE t1(a INT, b INT);
INSERT INTO t1 VALUES (1, 2);

delimiter;
--#
-- source: t/sp_validation.test:819
CREATE PROCEDURE p1()
  ALTER TABLE t1 ADD COLUMN c INT DEFAULT 3|

CREATE PROCEDURE p2()
BEGIN
  SELECT a, b FROM t1;
  CALL p1();
  SELECT a, b FROM t1;
END|

delimiter ;|

--echo
CALL p2();
--echo

DROP PROCEDURE p1;
DROP PROCEDURE p2;

DROP TEMPORARY TABLE t1;

--echo
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1(a INT, b INT);
INSERT INTO t1 VALUES (1, 2);

delimiter;
--#
-- source: t/sp_validation.test:853
CREATE PROCEDURE p1()
BEGIN
  DROP TABLE t1;
  CREATE TABLE t1(a INT, b INT, c INT);
  INSERT INTO t1 VALUES (1, 2, 3);
END|

CREATE PROCEDURE p2()
BEGIN
  SELECT a, b FROM t1;
  CALL p1();
  SELECT a, b FROM t1;
END|

delimiter ;|

--echo
CALL p2();
--echo

DROP PROCEDURE p1;
DROP PROCEDURE p2;

DROP TABLE t1;

--echo
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

CREATE TEMPORARY TABLE t1(a INT, b INT);
INSERT INTO t1 VALUES (1, 2);

delimiter;
--#
-- source: t/sp_validation.test:891
CREATE PROCEDURE p1()
BEGIN
  DROP TEMPORARY TABLE t1;
  CREATE TEMPORARY TABLE t1(a INT, b INT, c INT);
  INSERT INTO t1 VALUES (1, 2, 3);
END|

CREATE PROCEDURE p2()
BEGIN
  SELECT a, b FROM t1;
  CALL p1();
  SELECT a, b FROM t1;
END|

delimiter ;|

--echo
CALL p2();
--echo

DROP PROCEDURE p1;
DROP PROCEDURE p2;

DROP TEMPORARY TABLE t1;

--echo
--echo 
--echo 
--echo 
--echo 
--echo 

CREATE VIEW v1 AS SELECT 1 AS a, 2 AS b;

delimiter;
--#
-- source: t/sp_validation.test:927
CREATE PROCEDURE p1()
BEGIN
  DROP VIEW v1;
  CREATE VIEW v1 AS SELECT 1 AS a, 2 AS b, 3 AS c;
END|

CREATE PROCEDURE p2()
BEGIN
  SELECT a, b FROM v1;
  CALL p1();
  SELECT a, b FROM v1;
END|

delimiter ;|

--echo
CALL p2();
--echo

DROP PROCEDURE p1;
DROP PROCEDURE p2;

DROP VIEW v1;

--echo
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1(a INT, b INT);
INSERT INTO t1 VALUES (1, 2);

delimiter;
--#
-- source: t/sp_validation.test:965
CREATE PROCEDURE p1()
  ALTER TABLE t1 DROP COLUMN a|

CREATE PROCEDURE p2()
BEGIN
  SELECT a, b FROM t1;
  CALL p1();
  SELECT a, b FROM t1;
END|

delimiter ;|

--echo
--error ER_BAD_FIELD_ERROR
CALL p2();
--echo

DROP PROCEDURE p1;
DROP PROCEDURE p2;

DROP TABLE t1;

--echo
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

CREATE TEMPORARY TABLE t1(a INT, b INT);
INSERT INTO t1 VALUES (1, 2);

delimiter;
--#
-- source: t/sp_validation.test:1001
CREATE PROCEDURE p1()
  ALTER TABLE t1 DROP COLUMN a|

CREATE PROCEDURE p2()
BEGIN
  SELECT a, b FROM t1;
  CALL p1();
  SELECT a, b FROM t1;
END|

delimiter ;|

--echo
--error ER_BAD_FIELD_ERROR
CALL p2();
--echo

DROP PROCEDURE p1;
DROP PROCEDURE p2;

DROP TEMPORARY TABLE t1;

--echo
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1(a INT, b INT);
INSERT INTO t1 VALUES (1, 2);

delimiter;
--#
-- source: t/sp_validation.test:1037
CREATE PROCEDURE p1()
BEGIN
  DROP TABLE t1;
  CREATE TABLE t1(b INT, c INT);
  INSERT INTO t1 VALUES (2, 3);
END|

CREATE PROCEDURE p2()
BEGIN
  SELECT a, b FROM t1;
  CALL p1();
  SELECT a, b FROM t1;
END|

delimiter ;|

--echo
--error ER_BAD_FIELD_ERROR
CALL p2();
--echo

DROP PROCEDURE p1;
DROP PROCEDURE p2;

DROP TABLE t1;

--echo
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

CREATE TEMPORARY TABLE t1(a INT, b INT);
INSERT INTO t1 VALUES (1, 2);

delimiter;
--#
-- source: t/sp_validation.test:1077
CREATE PROCEDURE p1()
BEGIN
  DROP TEMPORARY TABLE t1;
  CREATE TEMPORARY TABLE t1(b INT, c INT);
  INSERT INTO t1 VALUES (2, 3);
END|

CREATE PROCEDURE p2()
BEGIN
  SELECT a, b FROM t1;
  CALL p1();
  SELECT a, b FROM t1;
END|

delimiter ;|

--echo
--error ER_BAD_FIELD_ERROR
CALL p2();
--echo

DROP PROCEDURE p1;
DROP PROCEDURE p2;

DROP TEMPORARY TABLE t1;

--echo
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

CREATE VIEW v1 AS SELECT 1 AS a, 2 AS b;

delimiter;
--#
-- source: t/sp_validation.test:1115
CREATE PROCEDURE p1()
BEGIN
  DROP VIEW v1;
  CREATE VIEW v1 AS SELECT 2 AS b, 3 AS c;
END|

CREATE PROCEDURE p2()
BEGIN
  SELECT a, b FROM v1;
  CALL p1();
  SELECT a, b FROM v1;
END|

delimiter ;|

--echo
--error ER_BAD_FIELD_ERROR
CALL p2();
--echo

DROP PROCEDURE p1;
DROP PROCEDURE p2;

DROP VIEW v1;



--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

delimiter;
--#
-- source: t/sp_validation.test:1154
CREATE PROCEDURE p1()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
  BEGIN
    SELECT 'SQLEXCEPTION caught' AS msg;
    CREATE TABLE t1(a INT, b INT);
    INSERT INTO t1 VALUES (1, 2);
  END;

  SELECT * FROM t1;
  SELECT * FROM t1;

  DROP TABLE t1;
END|

CREATE PROCEDURE p2()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
  BEGIN
    SELECT 'SQLEXCEPTION caught' AS msg;
    CREATE TEMPORARY TABLE t1(a INT, b INT);
    INSERT INTO t1 VALUES (1, 2);
  END;

  SELECT * FROM t1;
  SELECT * FROM t1;

  DROP TEMPORARY TABLE t1;
END|

CREATE PROCEDURE p3()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
  BEGIN
    SELECT 'SQLEXCEPTION caught' AS msg;
    CREATE VIEW v1 AS SELECT 1 AS a, 2 AS b;
  END;

  SELECT * FROM v1;
  SELECT * FROM v1;

  DROP VIEW v1;
END|

delimiter ;|

CALL p1();

CALL p2();

CALL p3();

DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP PROCEDURE p3;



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

delimiter;
--#
-- source: t/sp_validation.test:1253
CREATE PROCEDURE p1()
BEGIN
  IF(SELECT * FROM t1)THEN
    SELECT 1;
  ELSE
    SELECT 2;
  END IF;
END|

CREATE PROCEDURE p2()
BEGIN
  DECLARE v INT DEFAULT 1;

  IF v * (SELECT * FROM t1) THEN
    SELECT 1;
  ELSE
    SELECT 2;
  END IF;
END|

CREATE FUNCTION f1() RETURNS INT
BEGIN
  IF (SELECT * FROM t1) THEN
    RETURN 1;
  ELSE
    RETURN 2;
  END IF;

  RETURN 3;
END|

CREATE FUNCTION f2() RETURNS INT
BEGIN
  DECLARE v INT DEFAULT 1;

  IF v * (SELECT * FROM t1) THEN
    RETURN 1;
  ELSE
    RETURN 2;
  END IF;

  RETURN 3;
END|

delimiter ;|

CREATE TABLE t1(a INT);
INSERT INTO t1 VALUES (1);

--echo
CALL p1();
CALL p2();
SELECT f1();
SELECT f2();
--echo

UPDATE t1 SET a = 0;

--echo
CALL p1();
CALL p2();
SELECT f1();
SELECT f2();
--echo

ALTER TABLE t1 ADD COLUMN b INT DEFAULT 1;

--echo

--error ER_OPERAND_COLUMNS
CALL p1();

--error ER_OPERAND_COLUMNS
CALL p2();

--error ER_OPERAND_COLUMNS
SELECT f1();

--error ER_OPERAND_COLUMNS
SELECT f2();

--echo

ALTER TABLE t1 DROP COLUMN a;

--echo
CALL p1();
CALL p2();
SELECT f1();
SELECT f2();
--echo

DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP FUNCTION f1;
DROP FUNCTION f2;
DROP TABLE t1;



--echo
--echo 
--echo

delimiter;
--#
-- source: t/sp_validation.test:1361
CREATE PROCEDURE p1(x INT)
BEGIN
  WHILE(SELECT * FROM t1)DO
    SELECT x;
    UPDATE t1 SET a = x;
    SET x = x - 1;
  END WHILE;
END|

delimiter ;|

CREATE TABLE t1(a INT);
INSERT INTO t1 VALUES (0);

CALL p1(3);

UPDATE t1 SET a = 1;

CALL p1(3);

UPDATE t1 SET a = 1;

ALTER TABLE t1 ADD COLUMN b INT DEFAULT 1;

--error ER_OPERAND_COLUMNS
CALL p1(3);

ALTER TABLE t1 DROP COLUMN a;


--error ER_BAD_FIELD_ERROR
CALL p1(3);

DROP PROCEDURE p1;
DROP TABLE t1;



--echo
--echo 
--echo

delimiter;
--#
-- source: t/sp_validation.test:1407
CREATE PROCEDURE p1(x INT)
BEGIN
  REPEAT
    SELECT x;
    UPDATE t1 SET a = x;
    SET x = x - 1;
  UNTIL(NOT (SELECT * FROM t1))END REPEAT;
END|

delimiter ;|

CREATE TABLE t1(a INT);
INSERT INTO t1 VALUES (0);

CALL p1(3);

UPDATE t1 SET a = 1;

CALL p1(3);

UPDATE t1 SET a = 1;

ALTER TABLE t1 ADD COLUMN b INT DEFAULT 1;

--error ER_OPERAND_COLUMNS
CALL p1(3);

ALTER TABLE t1 DROP COLUMN a;


--error ER_BAD_FIELD_ERROR
CALL p1(3);

DROP PROCEDURE p1;
DROP TABLE t1;



--echo
--echo 
--echo

delimiter;
--#
-- source: t/sp_validation.test:1452
CREATE PROCEDURE p1()
BEGIN
  CASE
    WHEN (SELECT * FROM t1) = 1 THEN SELECT 'a1';
    WHEN (SELECT * FROM t1) = 2 THEN SELECT 'a2';
    WHEN (SELECT * FROM t1) = 3 THEN SELECT 'a3';
    ELSE SELECT 'a4';
  END CASE;
END|


CREATE PROCEDURE p2()
BEGIN
  CASE (SELECT * FROM t1)
    WHEN 1 THEN SELECT 'a1';
    WHEN 2 THEN SELECT 'a2';
    WHEN 3 THEN SELECT 'a3';
    ELSE SELECT 'a4';
  END CASE;
END|

delimiter ;|

CREATE TABLE t1(a INT);
INSERT INTO t1 VALUES (0);

--echo

CALL p1();
CALL p2();

--echo

UPDATE t1 SET a = 3;

--echo

CALL p1();
CALL p2();

--echo

ALTER TABLE t1 ADD COLUMN b INT DEFAULT 2;

--echo

--error ER_OPERAND_COLUMNS
CALL p1();

--error ER_OPERAND_COLUMNS
CALL p2();

--echo

ALTER TABLE t1 DROP COLUMN a;

--echo

CALL p1();
CALL p2();

--echo

DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP TABLE t1;



--echo
--echo 
--echo 
--echo 
--echo 
--echo

CREATE TABLE t1(a INT);
CREATE TABLE t2(a INT);

INSERT INTO t1 VALUES (1);
INSERT INTO t2 VALUES (1);

delimiter;
--#
-- source: t/sp_validation.test:1536
CREATE FUNCTION f1() RETURNS INT
BEGIN
  SET @x = @x + 1;
  RETURN (SELECT a FROM t1);
END|

CREATE PROCEDURE p1()
BEGIN
  CASE f1()
    WHEN 1 THEN SELECT 'a1';
    WHEN 2 THEN SELECT 'a2';
    WHEN (SELECT * FROM t2) THEN SELECT 'subselect';
    ELSE SELECT 'else';
  END CASE;
END|

delimiter ;|

--echo

SET @x = 0;
CALL p1();
SELECT @x;

--echo

UPDATE t1 SET a = 3;
ALTER TABLE t2 ADD COLUMN b INT DEFAULT 3;

--echo

SET @x = 0;
--error ER_OPERAND_COLUMNS
CALL p1();
SELECT @x;

--echo

ALTER TABLE t2 DROP COLUMN a;

--echo

SET @x = 0;
CALL p1();
SELECT @x;

--echo

DROP PROCEDURE p1;
DROP FUNCTION f1;
DROP TABLE t1;
DROP TABLE t2;



--echo
--echo 
--echo 
--echo

CREATE TABLE t1(a INT);
INSERT INTO t1 VALUES (1);

delimiter;
--#
-- source: t/sp_validation.test:1601
CREATE PROCEDURE p1()
BEGIN
  DECLARE v INT DEFAULT (SELECT * FROM t1);
  SELECT v;
END|

delimiter ;|

--echo
CALL p1();

--echo

ALTER TABLE t1 ADD COLUMN b INT DEFAULT 2;

--echo
--error ER_OPERAND_COLUMNS
CALL p1();

--echo
ALTER TABLE t1 DROP COLUMN a;

--echo
CALL p1();

--echo
DROP PROCEDURE p1;
DROP TABLE t1;



--echo
--echo 
--echo 
--echo

CREATE TABLE t1(a INT);
INSERT INTO t1 VALUES (1);

CREATE TABLE t2(a INT);
INSERT INTO t2 VALUES (1);

delimiter;
--#
-- source: t/sp_validation.test:1647
CREATE PROCEDURE p1()
BEGIN
  DECLARE x INT;
  SET x = (SELECT * FROM t1);
  SELECT x;
END|



CREATE PROCEDURE p2()
BEGIN
  SET @x = NULL;
  SET @x = (SELECT * FROM t1);
  SELECT @x;
END|



CREATE TRIGGER t2_bu BEFORE UPDATE ON t2 FOR EACH ROW
BEGIN
  SET NEW.a = (SELECT * FROM t1) * 2;
END|

delimiter ;|

--echo
CALL p1();
--echo
CALL p2();
--echo
UPDATE t2 SET a = 10;

--echo

ALTER TABLE t1 ADD COLUMN b INT DEFAULT 2;

--echo
--error ER_OPERAND_COLUMNS
CALL p1();
--echo
--error ER_OPERAND_COLUMNS
CALL p2();
--echo
--error ER_OPERAND_COLUMNS
UPDATE t2 SET a = 20;

--echo
ALTER TABLE t1 DROP COLUMN a;

--echo
CALL p1();
--echo
CALL p2();
--echo
UPDATE t2 SET a = 30;

--echo
DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP TABLE t1;
DROP TABLE t2;



--echo
--echo 
--echo 
--echo 
--echo 
--echo
--echo
--echo 
--echo

CREATE TABLE t1(a INT);
INSERT INTO t1 VALUES (1);

delimiter;
--#
-- source: t/sp_validation.test:1726
CREATE PROCEDURE p1()
BEGIN
  DECLARE v INT;
  DECLARE c CURSOR FOR SELECT * FROM t1;

  ALTER TABLE t1 ADD COLUMN b INT DEFAULT 2;
  ALTER TABLE t1 DROP COLUMN a;

  OPEN c;
  FETCH c INTO v;
  CLOSE c;

  SELECT v;
END|

delimiter ;|

--echo
CALL p1();

--echo
DROP TABLE t1;
DROP PROCEDURE p1;

--echo
--echo 
--echo

CREATE TEMPORARY TABLE t1(a INT);
INSERT INTO t1 VALUES (1);

delimiter;
--#
-- source: t/sp_validation.test:1759
CREATE PROCEDURE p1()
BEGIN
  DECLARE v INT;
  DECLARE c CURSOR FOR SELECT * FROM t1;

  ALTER TABLE t1 ADD COLUMN b INT DEFAULT 2;
  ALTER TABLE t1 DROP COLUMN a;

  OPEN c;
  FETCH c INTO v;
  CLOSE c;

  SELECT v;
END|

delimiter ;|

--echo
CALL p1();

--echo
DROP TEMPORARY TABLE t1;
DROP PROCEDURE p1;



--echo
--echo 
--echo 
--echo

CREATE TABLE t1(a INT);
INSERT INTO t1 VALUES (1);

delimiter;
--#
-- source: t/sp_validation.test:1795
CREATE PROCEDURE p1()
BEGIN
  DECLARE v INT;
  DECLARE c CURSOR FOR SELECT * FROM t1;

  OPEN c;

  ALTER TABLE t1 ADD COLUMN b INT DEFAULT 2;
  ALTER TABLE t1 DROP COLUMN a;

  FETCH c INTO v;
  CLOSE c;

  SELECT v;
END|

delimiter ;|

--echo
CALL p1();

--echo
DROP TABLE t1;
DROP PROCEDURE p1;

--echo
--echo 
--echo 
--echo 
--echo 
--echo

CREATE TABLE t1(a INT);
INSERT INTO t1 VALUES (1);

delimiter;
--#
-- source: t/sp_validation.test:1832
CREATE PROCEDURE p1()
BEGIN
  DECLARE f1 INT;
  DECLARE f2 INT;
  DECLARE f3 INT;

  DECLARE x INT DEFAULT 1;
  DECLARE y INT DEFAULT 2;

  DECLARE c CURSOR FOR SELECT x, y, t1.a FROM t1;

  ALTER TABLE t1 ADD COLUMN b INT;

  BEGIN
    DECLARE x INT DEFAULT 10;
    DECLARE y INT DEFAULT 20;

    OPEN c;

    FETCH c INTO f1, f2, f3;
    SELECT f1, f2, f3;

    CLOSE c;
  END;

END|

delimiter ;|

--echo
CALL p1();

--echo
DROP TABLE t1;
DROP PROCEDURE p1;





--echo
--echo 
CREATE TABLE t1 (a INT);
INSERT INTO t1 VALUES (1), (2);

CREATE VIEW v1 AS SELECT * FROM t1;

CREATE PROCEDURE p1()
  SELECT * FROM v1;

CALL p1();

--echo 
ALTER TABLE t1 ADD COLUMN (b INT);
ALTER VIEW v1 AS SELECT * FROM t1;

--echo 
CALL p1();

DROP VIEW v1;
DROP TABLE t1;
DROP PROCEDURE p1;

--echo 
--echo 
CREATE TEMPORARY TABLE t1 (a INT);
INSERT INTO t1 VALUES (1), (2);

CREATE PROCEDURE p1()
  SELECT * FROM t1;

CALL p1();

--echo 
--echo 
ALTER TABLE t1 ADD COLUMN (b INT);
CALL p1();

--echo 
--echo 
ALTER TABLE t1 DROP COLUMN a;
CALL p1();

DROP PROCEDURE p1;
DROP TABLE t1;

--echo 

CREATE TABLE t1 (a INT);
INSERT INTO t1 VALUES (1), (2);

delimiter;
--#
-- source: t/sp_validation.test:1925
CREATE FUNCTION f1() RETURNS INT
BEGIN
  CREATE TEMPORARY TABLE t1_result_set AS SELECT * FROM t1;

  RETURN 0;
END|

delimiter ;|

SELECT f1();
SELECT * FROM t1_result_set;
DROP TABLE t1_result_set;

--echo 
ALTER TABLE t1 ADD COLUMN (b INT);

SELECT f1();
SELECT * FROM t1_result_set;
DROP TABLE t1_result_set;

--echo 
ALTER TABLE t1 DROP COLUMN a;

SELECT f1();
SELECT * FROM t1_result_set;
DROP TABLE t1_result_set;

DROP TABLE t1;
DROP FUNCTION f1;

--echo 
--echo 

CREATE TABLE t1 (a INT);
INSERT INTO t1 VALUES (1), (2);

delimiter;
--#
-- source: t/sp_validation.test:1963
CREATE FUNCTION f1() RETURNS INT
BEGIN
  CREATE TEMPORARY TABLE t1_result_set AS SELECT * FROM t1;

  RETURN 0;
END|

delimiter ;|

SELECT f1();
SELECT * FROM t1_result_set;
DROP TABLE t1_result_set;

--echo 
--echo 
DROP TABLE t1;
CREATE TABLE t1 (a INT);
INSERT INTO t1 VALUES (1), (2);

SELECT f1();
SELECT * FROM t1_result_set;
DROP TABLE t1_result_set;

DROP FUNCTION f1;
DROP TABLE t1;

--echo 
--echo 
CREATE TABLE t1 (a INT);
INSERT INTO t1 VALUES (1), (2);
CREATE VIEW v1 AS SELECT * FROM t1;

delimiter;
--#
-- source: t/sp_validation.test:1997
CREATE FUNCTION f1() RETURNS INT
BEGIN
  CREATE TEMPORARY TABLE t1_result_set AS SELECT * FROM v1;
  RETURN 0;
END|

delimiter ;|

SELECT f1();
SELECT * FROM t1_result_set;
DROP TABLE t1_result_set;

ALTER TABLE t1 ADD COLUMN (b INT);
ALTER VIEW v1 AS SELECT * FROM t1;

SELECT f1();
SELECT * FROM t1_result_set;
DROP TABLE t1_result_set;
DROP TABLE t1;
DROP VIEW v1;

DROP FUNCTION f1;

--echo 
--echo 
--echo 
CREATE TABLE t1 (a INT);
INSERT INTO t1 VALUES (1), (2);

delimiter;
--#
-- source: t/sp_validation.test:2028
CREATE FUNCTION f1() RETURNS INT
BEGIN
  CREATE TEMPORARY TABLE t1_result_set AS SELECT * FROM t1;
  RETURN 0;
END|

CREATE PROCEDURE p1()
  SELECT * FROM t1|

delimiter ;|

CALL p1();
SELECT f1();
SELECT * FROM t1_result_set;
DROP TABLE t1_result_set;

DROP TABLE t1;
CREATE TEMPORARY TABLE t1 (a INT);
INSERT INTO t1 VALUES (1), (2);

CALL p1;
SELECT f1();
SELECT * FROM t1_result_set;
DROP TABLE t1_result_set;

DROP TABLE t1;
CREATE TABLE t2 (a INT);
INSERT INTO t2 VALUES (1), (2);
CREATE VIEW t1 AS SELECT * FROM t2;

CALL p1;
SELECT f1();
SELECT * FROM t1_result_set;
DROP TABLE t1_result_set;

DROP TABLE t2;
DROP VIEW t1;

DROP FUNCTION f1;
DROP PROCEDURE p1;

--echo 
 
CREATE TABLE t1 (a INT);

CREATE TRIGGER trg1 BEFORE INSERT ON t1 FOR EACH ROW
  SET new.a = new.a + 100;

INSERT INTO t1 VALUES (1), (2);
SELECT * FROM t1;

--echo 
ALTER TABLE t1 ADD COLUMN (b INT);
INSERT INTO t1 VALUES (3, 4);

SELECT * FROM t1;

DROP TRIGGER trg1;
DROP TABLE t1;

--echo 
CREATE TABLE t1 (a INT, b INT);

CREATE TRIGGER trg1 BEFORE INSERT ON t1 FOR EACH ROW
  SET new.a = new.a + 100;

INSERT INTO t1 VALUES (1, 2), (3, 4);
SELECT * FROM t1;

ALTER TABLE t1 DROP COLUMN b;

INSERT INTO t1 VALUES (5);
SELECT * FROM t1;

DROP TRIGGER trg1;
DROP TABLE t1;

--echo 
--echo 
CREATE TABLE t1 (a INT, b INT);

CREATE TRIGGER trg1 BEFORE INSERT ON t1 FOR EACH ROW
  SET new.a = new.a + 100;

INSERT INTO t1 VALUES (1, 2), (3, 4);
SELECT * FROM t1;

ALTER TABLE t1 DROP COLUMN a;

--error ER_BAD_FIELD_ERROR
INSERT INTO t1 VALUES (5);

DROP TRIGGER trg1;
DROP TABLE t1;

--echo
--echo 

CREATE TABLE t1(a INT);
INSERT INTO t1 VALUES (1);

CREATE TABLE t2(a INT);
INSERT INTO t2 VALUES (1);

CREATE VIEW v1 AS SELECT a FROM t1;

delimiter;
--#
-- source: t/sp_validation.test:2136
CREATE TRIGGER t2_bu BEFORE UPDATE ON t2 FOR EACH ROW
BEGIN
  INSERT INTO v1 VALUES (NEW.a);
  SET @x = (SELECT CHARSET(a) FROM v1 LIMIT 1);
END|

delimiter ;|

--echo
SET @x = NULL;

UPDATE t2 SET a = 10;

SELECT * FROM v1;
SELECT @x;

--echo
ALTER TABLE t1 CHANGE COLUMN a a CHAR(2);

--echo
SET @x = NULL;

UPDATE t2 SET a = 20;

SELECT * FROM v1;
SELECT @x;

--echo
DROP TABLE t1;
DROP TABLE t2;
DROP VIEW v1;
SET sql_mode = default;
--#
-- source: t/sql_mode.test:5
drop table if exists t1,t2,v1,v2;
--#
-- source: t/sql_mode.test:6
drop view if exists t1,t2,v1,v2;
--#
-- source: t/sql_mode.test:9
CREATE TABLE `t1` (
  a int not null auto_increment,
  `pseudo` varchar(35) character set latin2 NOT NULL default '',
  `email` varchar(60) character set latin2 NOT NULL default '',
  PRIMARY KEY  (a),
  UNIQUE KEY `email` USING BTREE (`email`)
) ENGINE=HEAP CHARSET=latin1 ROW_FORMAT DYNAMIC;
--#
-- source: t/sql_mode.test:16
set @@sql_mode="";
--#
-- source: t/sql_mode.test:17
show variables like 'sql_mode';
--#
-- source: t/sql_mode.test:22
set @@sql_mode="ansi_quotes";
--#
-- source: t/sql_mode.test:34
set session sql_mode = '';
--#
-- source: t/sql_mode.test:36
create table t1 ( min_num   dec(6,6)     default .000001);
--#
-- source: t/sql_mode.test:41
drop table t1 ;
--#
-- source: t/sql_mode.test:43
set session sql_mode = 'IGNORE_SPACE';
--#
-- source: t/sql_mode.test:45
create table t1 ( min_num   dec(6,6)     default 0.000001);
--#
-- source: t/sql_mode.test:63
set @@SQL_MODE=NULL;
--#
-- source: t/sql_mode.test:71
set session sql_mode=ansi;
--#
-- source: t/sql_mode.test:72
create table t1
(f1 integer auto_increment primary key,
 f2 timestamp not null default current_timestamp on update current_timestamp);
--#
-- source: t/sql_mode.test:92
SET @OLD_SQL_MODE=@@SQL_MODE, @@SQL_MODE='';
--#
-- source: t/sql_mode.test:93
show local variables like 'SQL_MODE';
--#
-- source: t/sql_mode.test:95
CREATE TABLE t1 (p int not null auto_increment, a varchar(20), primary key(p)) charset latin1;
--#
-- source: t/sql_mode.test:96
INSERT t1 (a) VALUES
('\\'),
('\n'),
('\b'),
('\r'),
('\t'),
('\x'),
('\a'),
('\aa'),
('\\a'),
('\\aa'),
('_'),
('\_'),
('\\_'),
('\\\_'),
('\\\\_'),
('%'),
('\%'),
('\\%'),
('\\\%'),
('\\\\%')
;
--#
-- source: t/sql_mode.test:119
SELECT p, hex(a) FROM t1;
--#
-- source: t/sql_mode.test:121
delete from t1 where a in ('\n','\r','\t', '\b');
--#
-- source: t/sql_mode.test:123
select
  masks.p,
  masks.a as mask,
  examples.a as example
from
            t1 as masks
  left join t1 as examples on examples.a LIKE masks.a
order by masks.p, example;
--#
-- source: t/sql_mode.test:134
SET @@SQL_MODE='NO_BACKSLASH_ESCAPES';
--#
-- source: t/sql_mode.test:179
SELECT 'a\\b', 'a\\\"b', 'a''\\b', 'a''\\\"b';
--#
-- source: t/sql_mode.test:180
SELECT "a\\b", "a\\\'b", "a""\\b", "a""\\\'b";
--#
-- source: t/sql_mode.test:182
SET @@SQL_MODE='';
--#
-- source: t/sql_mode.test:215
create function `foo` () returns int return 5;
--#
-- source: t/sql_mode.test:216
show create function `foo`;
--#
-- source: t/sql_mode.test:217
SET @@SQL_MODE='ANSI_QUOTES';
--#
-- source: t/sql_mode.test:219
drop function `foo`;
--#
-- source: t/sql_mode.test:239
create view v2 as select a from t2 where a in (select a from v1);
--#
-- source: t/sql_mode.test:240
drop view v2, v1;
--#
-- source: t/sql_mode.test:244
set sql_mode=2097152;
--#
-- source: t/sql_mode.test:247
set sql_mode=4194304;
--#
-- source: t/sql_mode.test:249
set sql_mode=32+(65536*4);
--#
-- source: t/sql_mode.test:252
set sql_mode=cast(power(2,34) as unsigned);
--#
-- source: t/sql_mode.test:258
set sql_mode=PAD_CHAR_TO_FULL_LENGTH;
--#
-- source: t/sql_mode.test:259
create table t1 (a int auto_increment primary key, b char(5));
--#
-- source: t/sql_mode.test:260
insert into t1 (b) values('a'),('b\t'),('c ');
--#
-- source: t/sql_mode.test:261
select concat('x',b,'x') from t1;
--#
-- source: t/sql_mode.test:262
set sql_mode=0;
--#
-- source: t/sql_mode.test:274
create user mysqltest_32753@localhost;
--#
-- source: t/sql_mode.test:278
set @OLD_SQL_MODE=@@SESSION.SQL_MODE;
--#
-- source: t/sql_mode.test:279
set session sql_mode='PAD_CHAR_TO_FULL_LENGTH';
--#
-- source: t/sql_mode.test:295
drop user mysqltest_32753@localhost;
--#
-- source: t/sql_mode.test:304
SET @@sql_mode='traditional';
--#
-- source: t/sql_mode.test:307
SELECT @@sql_mode LIKE '%NO_ENGINE_SUBSTITUTION%';
--#
-- source: t/sql_mode.test:309
SET sql_mode=@org_mode;
--#
-- source: t/sql_mode.test:321
CREATE USER 'user_PCTFL'@'localhost' identified by 'PWD';
--#
-- source: t/sql_mode.test:322
CREATE USER 'user_no_PCTFL'@'localhost' identified by 'PWD';
--#
-- source: t/sql_mode.test:324
CREATE TABLE t1 (f1 BIGINT);
--#
-- source: t/sql_mode.test:325
CREATE TABLE t2 (f1 CHAR(3) NOT NULL, f2 CHAR(20));
--#
-- source: t/sql_mode.test:328
GRANT ALL ON t1 TO 'user_PCTFL'@'localhost','user_no_PCTFL'@'localhost';
--#
-- source: t/sql_mode.test:330
GRANT SELECT(f1) ON t2 TO 'user_PCTFL'@'localhost','user_no_PCTFL'@'localhost';
--#
-- source: t/sql_mode.test:332
SET @OLD_SQL_MODE = @@SESSION.SQL_MODE;
--#
-- source: t/sql_mode.test:333
SET SESSION SQL_MODE = 'PAD_CHAR_TO_FULL_LENGTH';
--#
-- source: t/sql_mode.test:334
DROP USER 'user_PCTFL'@'localhost';
--#
-- source: t/sql_mode.test:335
SET SESSION SQL_MODE = @OLD_SQL_MODE;
--#
-- source: t/sql_mode.test:336
DROP USER 'user_no_PCTFL'@'localhost';
--#
-- source: t/sql_mode.test:340
SELECT * FROM mysql.db WHERE Host = 'localhost' AND User LIKE 'user_%PCTFL';
--#
-- source: t/sql_mode.test:341
SELECT * FROM mysql.tables_priv WHERE Host = 'localhost' AND User LIKE 'user_%PCTFL';
--#
-- source: t/sql_mode.test:342
SELECT * FROM mysql.columns_priv WHERE Host = 'localhost' AND User LIKE 'user_%PCTFL';
--#
-- source: t/sql_mode.test:356
DROP TABLE IF EXISTS test_table;
--#
-- source: t/sql_mode.test:357
DROP FUNCTION IF EXISTS test_function;
--#
-- source: t/sql_mode.test:360
CREATE TABLE test_table (c1 CHAR(50));
--#
-- source: t/sql_mode.test:366
PREPARE insert_stmt FROM 'INSERT INTO test_table VALUES (?)';
--#
-- source: t/sql_mode.test:367
PREPARE update_stmt FROM 'UPDATE test_table SET c1= ? WHERE c1= ?';
--#
-- source: t/sql_mode.test:369
CREATE FUNCTION test_function(var CHAR(50)) RETURNS CHAR(50)
BEGIN
  DECLARE char_val CHAR(50);
  SELECT c1 INTO char_val FROM test_table WHERE c1=var;
  RETURN char_val;
END
$
DELIMITER ;$

SET @var1='abcd\'ef';
SET @var2='abcd\"ef';
SET @var3='abcd\bef';
SET @var4='abcd\nef';
SET @var5='abcd\ref';
SET @var6='abcd\tef';
SET @var7='abcd\\ef';
SET @var8='abcd\%ef';
SET @var9='abcd\_ef';

SET @to_var1='wxyz\'ef';
SET @to_var2='wxyz\"ef';
SET @to_var3='wxyz\bef';
SET @to_var4='wxyz\nef';
SET @to_var5='wxyz\ref';
SET @to_var6='wxyz\tef';
SET @to_var7='wxyz\\ef';
SET @to_var8='wxyz\%ef';
SET @to_var9='wxyz\_ef';

--echo 
EXECUTE insert_stmt USING @var1;
EXECUTE insert_stmt USING @var2;
EXECUTE insert_stmt USING @var3;
EXECUTE insert_stmt USING @var4;
EXECUTE insert_stmt USING @var5;
EXECUTE insert_stmt USING @var6;
EXECUTE insert_stmt USING @var7;
EXECUTE insert_stmt USING @var8;
EXECUTE insert_stmt USING @var9;

SELECT * FROM test_table;

EXECUTE update_stmt USING @to_var1, @var1;
EXECUTE update_stmt USING @to_var2, @var2;
EXECUTE update_stmt USING @to_var3, @var3;
EXECUTE update_stmt USING @to_var4, @var4;
EXECUTE update_stmt USING @to_var5, @var5;
EXECUTE update_stmt USING @to_var6, @var6;
EXECUTE update_stmt USING @to_var7, @var7;
EXECUTE update_stmt USING @to_var8, @var8;
EXECUTE update_stmt USING @to_var9, @var9;

SELECT * FROM test_table;

--echo
--echo 

--echo 
select test_function(@to_var1);
SELECT test_function(@to_var2);
SELECT test_function(@to_var3);
SELECT test_function(@to_var4);
SELECT test_function(@to_var5);
SELECT test_function(@to_var6);
SELECT test_function(@to_var7);
SELECT test_function(@to_var8);
SELECT test_function(@to_var9);

--echo
--echo 
DELETE FROM test_table;
DROP FUNCTION test_function;

SET @@sql_mode='NO_BACKSLASH_ESCAPES';
DELIMITER;
--#
-- source: t/sql_mode.test:444
CREATE FUNCTION test_function(var CHAR(50)) RETURNS CHAR(50)
BEGIN
  DECLARE char_val CHAR(50);
  SELECT c1 INTO char_val FROM test_table WHERE c1=var;
  RETURN char_val;
END
$
DELIMITER ;$

--echo 
EXECUTE insert_stmt USING @var1;
EXECUTE insert_stmt USING @var2;
EXECUTE insert_stmt USING @var3;
EXECUTE insert_stmt USING @var4;
EXECUTE insert_stmt USING @var5;
EXECUTE insert_stmt USING @var6;
EXECUTE insert_stmt USING @var7;
EXECUTE insert_stmt USING @var8;
EXECUTE insert_stmt USING @var9;

SELECT * FROM test_table;

EXECUTE update_stmt USING @to_var1, @var1;
EXECUTE update_stmt USING @to_var2, @var2;
EXECUTE update_stmt USING @to_var3, @var3;
EXECUTE update_stmt USING @to_var4, @var4;
EXECUTE update_stmt USING @to_var5, @var5;
EXECUTE update_stmt USING @to_var6, @var6;
EXECUTE update_stmt USING @to_var7, @var7;
EXECUTE update_stmt USING @to_var8, @var8;
EXECUTE update_stmt USING @to_var9, @var9;

SELECT * FROM test_table;

--echo
--echo 

--echo 
select test_function(@to_var1);
SELECT test_function(@to_var2);
SELECT test_function(@to_var3);
SELECT test_function(@to_var4);
SELECT test_function(@to_var5);
SELECT test_function(@to_var6);
SELECT test_function(@to_var7);
SELECT test_function(@to_var8);
SELECT test_function(@to_var9);

--echo
--echo 

DROP TABLE test_table;
DROP FUNCTION test_function;
SET @@sql_mode= @org_mode;

--echo
--echo 

--echo 
--echo 
--echo 
--echo 
SET @org_mode= @@sql_mode;

--echo 
--echo 
--echo 

SET sql_mode= 'NO_ZERO_DATE';
SELECT @@sql_mode;

SET sql_mode= 'NO_ZERO_IN_DATE';
SELECT @@sql_mode;

SET sql_mode= 'ERROR_FOR_DIVISION_BY_ZERO';
SELECT @@sql_mode;

--echo 
--echo 
--echo 
SET sql_mode= @org_mode;
--echo 
--echo 
--echo 
--echo 

SET @org_mode=@@sql_mode;

SET @@sql_mode='';

--echo 
CREATE USER 'user\'s_12601974'@'localhost';
--error ER_CANNOT_USER
CREATE USER 'user\'s_12601974'@'localhost';
DROP USER 'user\'s_12601974'@'localhost';

CREATE USER 'user\"s_12601974'@'localhost';
--error ER_CANNOT_USER
CREATE USER 'user\"s_12601974'@'localhost';
DROP USER 'user\"s_12601974'@'localhost';

CREATE USER 'user\bs_12601974'@'localhost';
--error ER_CANNOT_USER
CREATE USER 'user\bs_12601974'@'localhost';
DROP USER 'user\bs_12601974'@'localhost';

CREATE USER 'user\ns_12601974'@'localhost';
--error ER_CANNOT_USER
CREATE USER 'user\ns_12601974'@'localhost';
DROP USER 'user\ns_12601974'@'localhost';

CREATE USER 'user\rs_12601974'@'localhost';
--error ER_CANNOT_USER
CREATE USER 'user\rs_12601974'@'localhost';
DROP USER 'user\rs_12601974'@'localhost';

CREATE USER 'user\ts_12601974'@'localhost';
--error ER_CANNOT_USER
CREATE USER 'user\ts_12601974'@'localhost';
DROP USER 'user\ts_12601974'@'localhost';

CREATE USER 'user\\s_12601974'@'localhost';
--error ER_CANNOT_USER
CREATE USER 'user\\s_12601974'@'localhost';
DROP USER 'user\\s_12601974'@'localhost';

CREATE USER 'user\%s_12601974'@'localhost';
--error ER_CANNOT_USER

CREATE USER 'user\%s_12601974'@'localhost';
DROP USER 'user\%s_12601974'@'localhost';

CREATE USER 'user\_s_12601974'@'localhost';
--error ER_CANNOT_USER
CREATE USER 'user\_s_12601974'@'localhost';
DROP USER 'user\_s_12601974'@'localhost';
--echo
--echo 

SET @@sql_mode='NO_BACKSLASH_ESCAPES';
--echo 
CREATE USER 'user\"s_12601974'@'localhost';
--error ER_CANNOT_USER
CREATE USER 'user\"s_12601974'@'localhost';
DROP USER 'user\"s_12601974'@'localhost';

CREATE USER 'user\bs_12601974'@'localhost';
--error ER_CANNOT_USER
CREATE USER 'user\bs_12601974'@'localhost';
DROP USER 'user\bs_12601974'@'localhost';

CREATE USER 'user\ns_12601974'@'localhost';
--error ER_CANNOT_USER
CREATE USER 'user\ns_12601974'@'localhost';
DROP USER 'user\ns_12601974'@'localhost';

CREATE USER 'user\rs_12601974'@'localhost';
--error ER_CANNOT_USER
CREATE USER 'user\rs_12601974'@'localhost';
DROP USER 'user\rs_12601974'@'localhost';

CREATE USER 'user\ts_12601974'@'localhost';
--error ER_CANNOT_USER
CREATE USER 'user\ts_12601974'@'localhost';
DROP USER 'user\ts_12601974'@'localhost';

CREATE USER 'user\\s_12601974'@'localhost';
--error ER_CANNOT_USER
CREATE USER 'user\\s_12601974'@'localhost';
DROP USER 'user\\s_12601974'@'localhost';

CREATE USER 'user\%s_12601974'@'localhost';
--error ER_CANNOT_USER
CREATE USER 'user\%s_12601974'@'localhost';
DROP USER 'user\%s_12601974'@'localhost';

CREATE USER 'user\%s_12601974'@'localhost';
--error ER_CANNOT_USER
CREATE USER 'user\%s_12601974'@'localhost';
DROP USER 'user\%s_12601974'@'localhost';

CREATE USER 'user\_s_12601974'@'localhost';
--error ER_CANNOT_USER
CREATE USER 'user\_s_12601974'@'localhost';
DROP USER 'user\_s_12601974'@'localhost';
--echo
--echo 
SET @@sql_mode= @org_mode;

--echo
--echo 

--echo
--echo Bug
--echo
SELECT '\''; 
SET SQL_MODE=DEFAULT;
CREATE TABLE test(id INT, count DOUBLE);
INSERT INTO test VALUES (1,0), (2,0);
--echo always worked
--error ER_TRUNCATED_WRONG_VALUE
UPDATE test SET count = count + 1 WHERE id = '1invalid';
PREPARE stmt FROM 'UPDATE test SET count = count + 1 WHERE id = ?';
SET @a = '1invalid';
--echo failed to give an error
--error ER_TRUNCATED_WRONG_VALUE
EXECUTE stmt USING @a;
SET SQL_MODE='';
--disable_warnings
EXECUTE stmt USING @a;
--enable_warnings
--skip_if_hypergraph  
SHOW WARNINGS;
SELECT * FROM test;
SET SQL_MODE=DEFAULT;
DROP TABLE test;

--echo 
--echo 
--echo 
--echo 

CREATE USER 'user1'@'localhost';
SET sql_mode= 'PAD_CHAR_TO_FULL_LENGTH';
SET PASSWORD FOR 'user1'@'localhost'= 'abc';
SELECT LENGTH(authentication_string) FROM mysql.user WHERE user= 'user1';


DROP USER 'user1'@'localhost';
SET sql_mode= DEFAULT;

--echo 
--echo 
--echo 

--echo
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* \\[Server\\] Incorrect information in file: '.frm'");

SET sql_mode='';          

CREATE TABLE t1 (
  id INT PRIMARY KEY,
  a TIMESTAMP NOT NULL,
  CONSTRAINT `t1_con`
  CHECK (GET_FORMAT(DATETIME, 'internal') <=> ('0000-00-00 00:00:00' <= a))
) ENGINE=InnoDB;

--echo
--echo 
--echo 
--echo 
--source include/restart_mysqld.inc

--echo
--echo 

--error ER_WRONG_VALUE
DROP DATABASE test;

--error ER_WRONG_VALUE
DROP TABLE t1;

--echo
--echo 
SET sql_mode='';
DROP TABLE t1;
--#
-- source: t/ssl-big.test:18
SET @start_max_connections = @@global.max_connections;
--#
-- source: t/ssl-sha512.test:2
GRANT SELECT ON test.* TO u1@localhost;
--#
-- source: t/ssl.test:19
SHOW STATUS LIKE 'Ssl_server_not_before';
--#
-- source: t/ssl.test:20
SHOW STATUS LIKE 'Ssl_server_not_after';
--#
-- source: t/ssl_charset_code.test:15
CREATE USER 'ssl_charset_code_user'@'%' REQUIRE SSL;
--#
-- source: t/ssl_charset_code.test:16
GRANT ALL ON *.* TO 'ssl_charset_code_user'@'%' ;
--#
-- source: t/ssl_charset_code.test:29
DROP USER 'ssl_charset_code_user'@'%';
--#
-- source: t/ssl_compress.test:18
SHOW STATUS LIKE 'Compression';
--#
-- source: t/ssl_dynamic.test:17
call mtr.add_suppression("Value for option 'ssl_cipher' contains cipher 'gizmo' that is blocked");
--#
-- source: t/ssl_dynamic.test:18
call mtr.add_suppression("Value for option 'tls_ciphersuites' contains cipher 'gizmo' that is blocked");
--#
-- source: t/ssl_dynamic.test:22
SELECT LENGTH(VARIABLE_VALUE) > 0 FROM performance_schema.session_status
  WHERE VARIABLE_NAME='Ssl_cipher';
--#
-- source: t/ssl_dynamic.test:36
SET @must_be_present= 'present';
--#
-- source: t/ssl_dynamic.test:45
SELECT @must_be_present;
--#
-- source: t/ssl_dynamic.test:59
SET @orig_ssl_cipher = @@global.ssl_cipher;
--#
-- source: t/ssl_dynamic.test:60
SET @orig_tls_version = @@global.tls_version;
--#
-- source: t/ssl_dynamic.test:146
CREATE USER test_connection_admin@localhost;
--#
-- source: t/ssl_dynamic.test:157
GRANT SUPER ON *.* TO test_connection_admin@localhost;
--#
-- source: t/ssl_dynamic.test:168
REVOKE SUPER ON *.* FROM test_connection_admin@localhost;
--#
-- source: t/ssl_dynamic.test:169
GRANT CONNECTION_ADMIN ON *.* TO test_connection_admin@localhost;
--#
-- source: t/ssl_dynamic.test:183
DROP USER test_connection_admin@localhost;
--#
-- source: t/ssl_dynamic.test:189
SET @orig_ssl_ca= @@global.ssl_ca;
--#
-- source: t/ssl_dynamic.test:199
SELECT COUNT(*) FROM performance_schema.session_status
WHERE VARIABLE_NAME = 'Current_tls_ca' AND VARIABLE_VALUE = @orig_ssl_ca;
--#
-- source: t/ssl_dynamic.test:203
SELECT @@global.ssl_ca;
--#
-- source: t/ssl_dynamic.test:212
SELECT COUNT(*) FROM performance_schema.session_status
WHERE VARIABLE_NAME = 'Current_tls_ca' AND VARIABLE_VALUE = 'gizmo';
--#
-- source: t/ssl_dynamic.test:229
SET @orig_ssl_cert= @@global.ssl_cert;
--#
-- source: t/ssl_dynamic.test:230
SET @orig_ssl_key= @@global.ssl_key;
--#
-- source: t/ssl_dynamic.test:231
SET @orig_ssl_capath= @@global.ssl_capath;
--#
-- source: t/ssl_dynamic.test:232
SET @orig_ssl_crl= @@global.ssl_crl;
--#
-- source: t/ssl_dynamic.test:233
SET @orig_ssl_crlpath= @@global.ssl_crlpath;
--#
-- source: t/ssl_dynamic.test:234
SET @orig_ssl_cipher= @@global.ssl_cipher;
--#
-- source: t/ssl_dynamic.test:235
SET @orig_tls_cipher= @@global.tls_ciphersuites;
--#
-- source: t/ssl_dynamic.test:236
SET @orig_tls_version= @@global.tls_version;
--#
-- source: t/ssl_dynamic.test:256
SET SESSION ssl_ca = 'gizmo';
--#
-- source: t/ssl_dynamic.test:258
SET SESSION ssl_cert = 'gizmo';
--#
-- source: t/ssl_dynamic.test:260
SET SESSION ssl_key = 'gizmo';
--#
-- source: t/ssl_dynamic.test:262
SET SESSION ssl_capath = 'gizmo';
--#
-- source: t/ssl_dynamic.test:264
SET SESSION ssl_crl = 'gizmo';
--#
-- source: t/ssl_dynamic.test:266
SET SESSION ssl_crlpath = 'gizmo';
--#
-- source: t/ssl_dynamic.test:268
SET SESSION ssl_cipher = 'gizmo';
--#
-- source: t/ssl_dynamic.test:270
SET SESSION tls_ciphersuites = 'gizmo';
--#
-- source: t/ssl_dynamic.test:272
SET SESSION tls_version = 'gizmo';
--#
-- source: t/ssl_dynamic.test:275
SELECT VARIABLE_NAME FROM performance_schema.session_status WHERE
  VARIABLE_NAME IN
  ('Current_tls_ca', 'Current_tls_capath', 'Current_tls_cert',
   'Current_tls_key', 'Current_tls_version', 'Current_tls_cipher',
   'Current_tls_ciphersuites', 'Current_tls_crl', 'Current_tls_crlpath') AND
  VARIABLE_VALUE != 'gizmo'
  ORDER BY VARIABLE_NAME;
--#
-- source: t/ssl_dynamic.test:301
SET @orig_mysqlx_ssl_ca= @@global.mysqlx_ssl_ca;
--#
-- source: t/ssl_dynamic.test:302
SET @orig_mysqlx_ssl_cert= @@global.mysqlx_ssl_cert;
--#
-- source: t/ssl_dynamic.test:303
SET @orig_mysqlx_ssl_key= @@global.mysqlx_ssl_key;
--#
-- source: t/ssl_dynamic.test:316
SELECT @@global.mysqlx_ssl_ca = @orig_mysqlx_ssl_ca,
       @@global.mysqlx_ssl_cert = @orig_mysqlx_ssl_cert,
       @@global.mysqlx_ssl_key = @orig_mysqlx_ssl_key;
--#
-- source: t/ssl_dynamic_persisted.test:14
CALL mtr.add_suppression('Failed to set up SSL because of the following SSL library error');
--#
-- source: t/ssl_dynamic_persisted.test:15
CALL mtr.add_suppression('Failed to initialize TLS for channel: mysql_main');
--#
-- source: t/ssl_dynamic_persisted.test:17
call mtr.add_suppression("Internal TLS error.*");
--#
-- source: t/ssl_dynamic_persisted.test:25
SHOW STATUS LIKE '%tls_ca';
--#
-- source: t/ssl_dynamic_persisted.test:27
SHOW STATUS LIKE 'ssl_cipher';
--#
-- source: t/status.test:31
show status like 'Table_lock%';
--#
-- source: t/status.test:33
select * from performance_schema.session_status where variable_name like 'Table_lock%';
--#
-- source: t/status.test:36
set sql_log_bin=0;
--#
-- source: t/status.test:37
set @old_general_log = @@global.general_log;
--#
-- source: t/status.test:69
select release_lock('mysqltest_lock');
--#
-- source: t/status.test:81
show status like 'Table_locks_waited';
--#
-- source: t/status.test:98
show status like 'last_query_cost';
--#
-- source: t/status.test:100
insert into t1 values (1),(2),(3),(4),(5),(6),(7),(8),(9),(10);
--#
-- source: t/status.test:106
select * from t1 where a=6;
--#
-- source: t/status.test:147
SET @wait_left = @wait_left - 1;
--#
-- source: t/status.test:158
SELECT * FROM performance_schema.session_status WHERE VARIABLE_NAME LIKE 'max_used_connections';
--#
-- source: t/status.test:162
SET @save_thread_cache_size=@@thread_cache_size;
--#
-- source: t/status.test:235
SELECT a FROM t1 LIMIT 1;
--#
-- source: t/status.test:237
SHOW SESSION STATUS LIKE 'Last_query_cost';
--#
-- source: t/status.test:243
SELECT a FROM t1 UNION SELECT a FROM t1 ORDER BY a;
--#
-- source: t/status.test:247
EXPLAIN SELECT a FROM t1 UNION SELECT a FROM t1 ORDER BY a;
--#
-- source: t/status.test:251
SELECT a IN (SELECT a FROM t1) FROM t1 LIMIT 1;
--#
-- source: t/status.test:255
SELECT (SELECT a FROM t1 LIMIT 1) x FROM t1 LIMIT 1;
--#
-- source: t/status.test:259
SELECT * FROM t1 a, t1 b ORDER BY a.a, b.a LIMIT 1;
--#
-- source: t/status.test:270
show status like 'Com%function';
--#
-- source: t/status2.test:6
CREATE FUNCTION testQuestion() RETURNS INTEGER
BEGIN
  DECLARE foo INTEGER;
  DECLARE bar INTEGER;
  SET foo=1;
  SET bar=2;
  RETURN foo;
END $$
CREATE PROCEDURE testQuestion2()
BEGIN
  SELECT 1;
END $$
DELIMITER ;$$
--disable_warnings
DROP TABLE IF EXISTS t1,t2;
--enable_warnings
CREATE TABLE t1 (c1 INT);
CREATE TABLE t2 (c1 INT);
CREATE EVENT ev1 ON SCHEDULE EVERY 1 SECOND
  DO INSERT INTO t1 VALUES(1);

--echo Assert Questions == 7
SHOW STATUS LIKE 'Questions';
SELECT testQuestion();
--echo Assert Questions == 9
SHOW STATUS LIKE 'Questions';
CALL testQuestion2();
--echo Assert Questions == 11
SHOW STATUS LIKE 'Questions';
SELECT 1;
--echo Assert Questions == 13
SHOW STATUS LIKE 'Questions';
connect (con1,localhost,root,,);
connection con1;
SELECT 1;
connection default;
disconnect con1;
--echo Assert Questions == 14
SHOW STATUS LIKE 'Questions';
DELIMITER;
--#
-- source: t/status_bug17954.test:31
CREATE VIEW v1 AS SELECT VARIABLE_NAME AS NAME, CONVERT(VARIABLE_VALUE, UNSIGNED) AS VALUE FROM performance_schema.global_status;
--#
-- source: t/status_bug17954.test:33
SELECT VALUE INTO @tc FROM v1 WHERE NAME = 'Threads_connected';
--#
-- source: t/status_bug17954.test:34
SELECT NAME FROM v1 WHERE NAME = 'Threads_created' AND VALUE < @tc;
--#
-- source: t/status_debug.test:17
CREATE TABLE t1 (id INT PRIMARY KEY AUTO_INCREMENT, name VARCHAR(64), val VARCHAR(1024));
--#
-- source: t/status_debug.test:20
INSERT INTO t1(name, val) VALUES ('dummy', 0);
--#
-- source: t/status_debug.test:24
SET DEBUG_SYNC='before_materialize_global_status_array SIGNAL change_user WAIT_FOR continue';
--#
-- source: t/status_debug.test:25
SET DEBUG_SYNC='after_materialize_global_status_array SIGNAL continue_change_user';
--#
-- source: t/status_debug.test:29
SET DEBUG_SYNC='now WAIT_FOR change_user';
--#
-- source: t/status_debug.test:30
SET DEBUG_SYNC='thd_cleanup_start SIGNAL continue WAIT_FOR continue_change_user';
--#
-- source: t/status_debug.test:38
INSERT INTO t1(name, val) SELECT * FROM performance_schema.global_status WHERE variable_name='Handler_commit';
--#
-- source: t/status_debug.test:42
SET @binlog_handler_commit= IF(@@global.log_bin, 1, 0);
--#
-- source: t/status_debug.test:43
SELECT (SELECT val FROM t1 WHERE id = 3) - (SELECT val FROM t1 WHERE id = 2) = 1 + @binlog_handler_commit;
--#
-- source: t/strict.test:9
set @org_mode=@@sql_mode;
--#
-- source: t/strict.test:10
set @@sql_mode='ansi,traditional';
--#
-- source: t/strict.test:19
CREATE TABLE t1 (col1 date);
--#
-- source: t/strict.test:20
INSERT INTO t1 VALUES('2004-01-01'),('2004-02-29');
--#
-- source: t/strict.test:21
INSERT INTO t1 VALUES('0000-10-31');
--#
-- source: t/strict.test:26
INSERT INTO t1 VALUES('2004-0-31');
--#
-- source: t/strict.test:28
INSERT INTO t1 VALUES('2004-01-02'),('2004-0-31');
--#
-- source: t/strict.test:30
INSERT INTO t1 VALUES('2004-10-0');
--#
-- source: t/strict.test:32
INSERT INTO t1 VALUES('2004-09-31');
--#
-- source: t/strict.test:34
INSERT INTO t1 VALUES('2004-10-32');
--#
-- source: t/strict.test:36
INSERT INTO t1 VALUES('2003-02-29');
--#
-- source: t/strict.test:38
INSERT INTO t1 VALUES('2004-13-15');
--#
-- source: t/strict.test:43
INSERT INTO t1 VALUES ('59');
--#
-- source: t/strict.test:46
set @@sql_mode='STRICT_ALL_TABLES';
--#
-- source: t/strict.test:47
INSERT INTO t1 VALUES('2004-01-03'),('2004-0-31');
--#
-- source: t/strict.test:48
set @@sql_mode='STRICT_ALL_TABLES,NO_ZERO_IN_DATE';
--#
-- source: t/strict.test:50
INSERT INTO t1 VALUES('2004-0-30');
--#
-- source: t/strict.test:52
INSERT INTO t1 VALUES('2004-01-04'),('2004-0-31'),('2004-01-05');
--#
-- source: t/strict.test:55
INSERT IGNORE INTO t1 VALUES('2004-0-29');
--#
-- source: t/strict.test:56
set @@sql_mode='STRICT_ALL_TABLES,NO_ZERO_DATE';
--#
-- source: t/strict.test:59
INSERT IGNORE INTO t1 VALUES('0000-00-00');
--#
-- source: t/strict.test:60
INSERT INTO t1 VALUES ('2004-0-30');
--#
-- source: t/strict.test:62
INSERT INTO t1 VALUES ('2004-2-30');
--#
-- source: t/strict.test:63
set @@sql_mode='STRICT_ALL_TABLES,ALLOW_INVALID_DATES';
--#
-- source: t/strict.test:66
INSERT IGNORE INTO t1 VALUES('2004-02-29'),('2004-13-15'),('0000-00-00');
--#
-- source: t/strict.test:73
set @@sql_mode='strict_trans_tables';
--#
-- source: t/strict.test:74
CREATE TABLE t1 (col1 date) engine=myisam;
--#
-- source: t/strict.test:76
INSERT INTO t1 VALUES('2004-13-31'),('2004-1-1');
--#
-- source: t/strict.test:77
INSERT INTO t1 VALUES ('2004-1-2'), ('2004-13-31'),('2004-1-3');
--#
-- source: t/strict.test:78
INSERT IGNORE INTO t1 VALUES('2004-13-31'),('2004-1-4');
--#
-- source: t/strict.test:80
INSERT INTO t1 VALUES ('2003-02-29');
--#
-- source: t/strict.test:81
INSERT ignore INTO t1 VALUES('2003-02-30');
--#
-- source: t/strict.test:83
INSERT ignore INTO t1 VALUES('2003-02-31');
--#
-- source: t/strict.test:88
CREATE TABLE t1 (col1 date) engine=innodb;
--#
-- source: t/strict.test:105
CREATE TABLE t1 (col1 datetime);
--#
-- source: t/strict.test:106
INSERT INTO t1 VALUES('2004-10-31 15:30:00'),('2004-02-29 15:30:00');
--#
-- source: t/strict.test:107
INSERT INTO t1 VALUES('0000-10-31 15:30:00');
--#
-- source: t/strict.test:112
INSERT INTO t1 VALUES('2004-0-31 15:30:00');
--#
-- source: t/strict.test:114
INSERT INTO t1 VALUES('2004-10-0 15:30:00');
--#
-- source: t/strict.test:116
INSERT INTO t1 VALUES('2004-09-31 15:30:00');
--#
-- source: t/strict.test:118
INSERT INTO t1 VALUES('2004-10-32 15:30:00');
--#
-- source: t/strict.test:120
INSERT INTO t1 VALUES('2003-02-29 15:30:00');
--#
-- source: t/strict.test:122
INSERT INTO t1 VALUES('2004-13-15 15:30:00');
--#
-- source: t/strict.test:124
INSERT INTO t1 VALUES('0000-00-00 15:30:00');
--#
-- source: t/strict.test:133
CREATE TABLE t1 (col1 timestamp);
--#
-- source: t/strict.test:154
INSERT INTO t1 VALUES('2004-02-29 25:30:00');
--#
-- source: t/strict.test:156
INSERT INTO t1 VALUES('2004-02-29 15:65:00');
--#
-- source: t/strict.test:158
INSERT INTO t1 VALUES('2004-02-29 15:31:61');
--#
-- source: t/strict.test:162
INSERT INTO t1 VALUES('0000-00-00 00:00:00');
--#
-- source: t/strict.test:163
INSERT IGNORE INTO t1 VALUES('0000-00-00 00:00:00');
--#
-- source: t/strict.test:176
INSERT INTO t1 VALUES('2004-02-30 15:30:04');
--#
-- source: t/strict.test:190
CREATE TABLE t1 (col1 date, col2 datetime, col3 timestamp);
--#
-- source: t/strict.test:192
INSERT INTO t1 (col1) VALUES (STR_TO_DATE('15.10.2004','%d.%m.%Y'));
--#
-- source: t/strict.test:193
INSERT INTO t1 (col2) VALUES (STR_TO_DATE('15.10.2004 10.15','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:194
INSERT INTO t1 (col3) VALUES (STR_TO_DATE('15.10.2004 10.15','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:201
INSERT INTO t1 (col1) VALUES(STR_TO_DATE('31.10.0000 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:203
INSERT INTO t1 (col1) VALUES(STR_TO_DATE('31.0.2004 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:205
INSERT INTO t1 (col1) VALUES(STR_TO_DATE('0.10.2004 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:207
INSERT INTO t1 (col1) VALUES(STR_TO_DATE('31.9.2004 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:209
INSERT INTO t1 (col1) VALUES(STR_TO_DATE('32.10.2004 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:211
INSERT INTO t1 (col1) VALUES(STR_TO_DATE('29.02.2003 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:213
INSERT INTO t1 (col1) VALUES(STR_TO_DATE('15.13.2004 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:215
INSERT INTO t1 (col1) VALUES(STR_TO_DATE('00.00.0000','%d.%m.%Y'));
--#
-- source: t/strict.test:222
INSERT INTO t1 (col2) VALUES(STR_TO_DATE('31.10.0000 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:224
INSERT INTO t1 (col2) VALUES(STR_TO_DATE('31.0.2004 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:226
INSERT INTO t1 (col2) VALUES(STR_TO_DATE('0.10.2004 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:228
INSERT INTO t1 (col2) VALUES(STR_TO_DATE('31.9.2004 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:230
INSERT INTO t1 (col2) VALUES(STR_TO_DATE('32.10.2004 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:232
INSERT INTO t1 (col2) VALUES(STR_TO_DATE('29.02.2003 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:234
INSERT INTO t1 (col2) VALUES(STR_TO_DATE('15.13.2004 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:236
INSERT INTO t1 (col2) VALUES(STR_TO_DATE('00.00.0000','%d.%m.%Y'));
--#
-- source: t/strict.test:243
INSERT INTO t1 (col3) VALUES(STR_TO_DATE('31.10.0000 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:245
INSERT INTO t1 (col3) VALUES(STR_TO_DATE('31.0.2004 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:247
INSERT INTO t1 (col3) VALUES(STR_TO_DATE('0.10.2004 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:249
INSERT INTO t1 (col3) VALUES(STR_TO_DATE('31.9.2004 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:251
INSERT INTO t1 (col3) VALUES(STR_TO_DATE('32.10.2004 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:253
INSERT INTO t1 (col3) VALUES(STR_TO_DATE('29.02.2003 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:255
INSERT INTO t1 (col3) VALUES(STR_TO_DATE('15.13.2004 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:257
INSERT INTO t1 (col3) VALUES(STR_TO_DATE('00.00.0000','%d.%m.%Y'));
--#
-- source: t/strict.test:266
INSERT INTO t1 (col1) VALUES (CAST('2004-10-15' AS DATE));
--#
-- source: t/strict.test:267
INSERT INTO t1 (col2) VALUES (CAST('2004-10-15 10:15' AS DATETIME));
--#
-- source: t/strict.test:268
INSERT INTO t1 (col3) VALUES (CAST('2004-10-15 10:15' AS DATETIME));
--#
-- source: t/strict.test:275
INSERT INTO t1 (col1) VALUES(CAST('0000-10-31' AS DATE));
--#
-- source: t/strict.test:278
INSERT INTO t1 (col1) VALUES(CAST('2004-10-0' AS DATE));
--#
-- source: t/strict.test:280
INSERT INTO t1 (col1) VALUES(CAST('2004-0-10' AS DATE));
--#
-- source: t/strict.test:296
INSERT INTO t1 (col1) VALUES(CAST('0000-00-00' AS DATE));
--#
-- source: t/strict.test:302
INSERT INTO t1 (col2) VALUES(CAST('0000-10-31 15:30' AS DATETIME));
--#
-- source: t/strict.test:305
INSERT INTO t1 (col2) VALUES(CAST('2004-10-0 15:30' AS DATETIME));
--#
-- source: t/strict.test:307
INSERT INTO t1 (col2) VALUES(CAST('2004-0-10 15:30' AS DATETIME));
--#
-- source: t/strict.test:322
INSERT INTO t1 (col2) VALUES(CAST('0000-00-00' AS DATETIME));
--#
-- source: t/strict.test:328
INSERT INTO t1 (col3) VALUES(CAST('0000-10-31 15:30' AS DATETIME));
--#
-- source: t/strict.test:333
INSERT INTO t1 (col3) VALUES(CAST('2004-10-0 15:30' AS DATETIME));
--#
-- source: t/strict.test:335
INSERT INTO t1 (col3) VALUES(CAST('2004-0-10 15:30' AS DATETIME));
--#
-- source: t/strict.test:351
INSERT INTO t1 (col3) VALUES(CAST('0000-00-00' AS DATETIME));
--#
-- source: t/strict.test:360
INSERT INTO t1 (col1) VALUES (CONVERT('2004-10-15',DATE));
--#
-- source: t/strict.test:361
INSERT INTO t1 (col2) VALUES (CONVERT('2004-10-15 10:15',DATETIME));
--#
-- source: t/strict.test:362
INSERT INTO t1 (col3) VALUES (CONVERT('2004-10-15 10:15',DATETIME));
--#
-- source: t/strict.test:369
INSERT INTO t1 (col1) VALUES(CONVERT('0000-10-31' , DATE));
--#
-- source: t/strict.test:372
INSERT INTO t1 (col1) VALUES(CONVERT('2004-10-0' , DATE));
--#
-- source: t/strict.test:374
INSERT INTO t1 (col1) VALUES(CONVERT('2004-0-10' , DATE));
--#
-- source: t/strict.test:389
INSERT INTO t1 (col1) VALUES(CONVERT('0000-00-00',DATE));
--#
-- source: t/strict.test:395
INSERT INTO t1 (col2) VALUES(CONVERT('0000-10-31 15:30',DATETIME));
--#
-- source: t/strict.test:398
INSERT INTO t1 (col2) VALUES(CONVERT('2004-10-0 15:30',DATETIME));
--#
-- source: t/strict.test:400
INSERT INTO t1 (col2) VALUES(CONVERT('2004-0-10 15:30',DATETIME));
--#
-- source: t/strict.test:415
INSERT INTO t1 (col2) VALUES(CONVERT('0000-00-00',DATETIME));
--#
-- source: t/strict.test:421
INSERT INTO t1 (col3) VALUES(CONVERT('0000-10-31 15:30',DATETIME));
--#
-- source: t/strict.test:426
INSERT INTO t1 (col3) VALUES(CONVERT('2004-10-0 15:30',DATETIME));
--#
-- source: t/strict.test:428
INSERT INTO t1 (col3) VALUES(CONVERT('2004-0-10 15:30',DATETIME));
--#
-- source: t/strict.test:443
INSERT INTO t1 (col3) VALUES(CONVERT('0000-00-00',DATETIME));
--#
-- source: t/strict.test:450
CREATE TABLE t1(col1 TINYINT, col2 TINYINT UNSIGNED);
--#
-- source: t/strict.test:451
INSERT INTO t1 VALUES(-128,0),(0,0),(127,255),('-128','0'),('0','0'),('127','255'),(-128.0,0.0),(0.0,0.0),(127.0,255.0);
--#
-- source: t/strict.test:453
SELECT MOD(col1,0) FROM t1 WHERE col1 > 0 LIMIT 2;
--#
-- source: t/strict.test:455
INSERT INTO t1 (col1) VALUES(-129);
--#
-- source: t/strict.test:457
INSERT INTO t1 (col1) VALUES(128);
--#
-- source: t/strict.test:459
INSERT INTO t1 (col2) VALUES(-1);
--#
-- source: t/strict.test:461
INSERT INTO t1 (col2) VALUES(256);
--#
-- source: t/strict.test:463
INSERT INTO t1 (col1) VALUES('-129');
--#
-- source: t/strict.test:465
INSERT INTO t1 (col1) VALUES('128');
--#
-- source: t/strict.test:467
INSERT INTO t1 (col2) VALUES('-1');
--#
-- source: t/strict.test:469
INSERT INTO t1 (col2) VALUES('256');
--#
-- source: t/strict.test:471
INSERT INTO t1 (col1) VALUES(128.0);
--#
-- source: t/strict.test:473
INSERT INTO t1 (col2) VALUES(-1.0);
--#
-- source: t/strict.test:475
INSERT INTO t1 (col2) VALUES(256.0);
--#
-- source: t/strict.test:476
SELECT MOD(col1,0) FROM t1 WHERE col1 > 0 LIMIT 1;
--#
-- source: t/strict.test:478
UPDATE t1 SET col1 = col1 - 50 WHERE col1 < 0;
--#
-- source: t/strict.test:482
UPDATE t1 SET col2=col2 + 50 WHERE col2 > 0;
--#
-- source: t/strict.test:484
UPDATE t1 SET col1=col1 / 0 WHERE col1 > 0;
--#
-- source: t/strict.test:485
set @@sql_mode='ERROR_FOR_DIVISION_BY_ZERO';
--#
-- source: t/strict.test:486
INSERT INTO t1 values (1/0,1/0);
--#
-- source: t/strict.test:491
INSERT INTO t1 (col1) VALUES ('');
--#
-- source: t/strict.test:493
INSERT INTO t1 (col1) VALUES ('a59b');
--#
-- source: t/strict.test:495
INSERT INTO t1 (col1) VALUES ('1a');
--#
-- source: t/strict.test:496
INSERT IGNORE INTO t1 (col1) VALUES ('2a');
--#
-- source: t/strict.test:497
INSERT IGNORE INTO t1 values (1/0,1/0);
--#
-- source: t/strict.test:498
set @@sql_mode='ansi';
--#
-- source: t/strict.test:501
INSERT IGNORE INTO t1 VALUES('-129','-1'),('128','256');
--#
-- source: t/strict.test:502
INSERT IGNORE INTO t1 VALUES(-129.0,-1.0),(128.0,256.0);
--#
-- source: t/strict.test:503
UPDATE IGNORE t1 SET col2=1/NULL where col1=0;
--#
-- source: t/strict.test:510
CREATE TABLE t1(col1 SMALLINT, col2 SMALLINT UNSIGNED);
--#
-- source: t/strict.test:511
INSERT INTO t1 VALUES(-32768,0),(0,0),(32767,65535),('-32768','0'),('32767','65535'),(-32768.0,0.0),(32767.0,65535.0);
--#
-- source: t/strict.test:514
INSERT INTO t1 (col1) VALUES(-32769);
--#
-- source: t/strict.test:516
INSERT INTO t1 (col1) VALUES(32768);
--#
-- source: t/strict.test:520
INSERT INTO t1 (col2) VALUES(65536);
--#
-- source: t/strict.test:522
INSERT INTO t1 (col1) VALUES('-32769');
--#
-- source: t/strict.test:524
INSERT INTO t1 (col1) VALUES('32768');
--#
-- source: t/strict.test:528
INSERT INTO t1 (col2) VALUES('65536');
--#
-- source: t/strict.test:530
INSERT INTO t1 (col1) VALUES(-32769.0);
--#
-- source: t/strict.test:532
INSERT INTO t1 (col1) VALUES(32768.0);
--#
-- source: t/strict.test:536
INSERT INTO t1 (col2) VALUES(65536.0);
--#
-- source: t/strict.test:542
UPDATE t1 SET col2 = col2 + 50 WHERE col2 > 0;
--#
-- source: t/strict.test:544
UPDATE t1 SET col1 = col1 / 0 WHERE col1 > 0;
--#
-- source: t/strict.test:546
UPDATE t1 SET col1= MOD(col1,0) WHERE col1 > 0;
--#
-- source: t/strict.test:555
INSERT IGNORE INTO t1 VALUES(-32769,-1),(32768,65536);
--#
-- source: t/strict.test:556
INSERT IGNORE INTO t1 VALUES('-32769','-1'),('32768','65536');
--#
-- source: t/strict.test:557
INSERT IGNORE INTO t1 VALUES(-32769,-1.0),(32768.0,65536.0);
--#
-- source: t/strict.test:565
CREATE TABLE t1 (col1 MEDIUMINT, col2 MEDIUMINT UNSIGNED);
--#
-- source: t/strict.test:566
INSERT INTO t1 VALUES(-8388608,0),(0,0),(8388607,16777215),('-8388608','0'),('8388607','16777215'),(-8388608.0,0.0),(8388607.0,16777215.0);
--#
-- source: t/strict.test:568
INSERT INTO t1 (col1) VALUES(-8388609);
--#
-- source: t/strict.test:570
INSERT INTO t1 (col1) VALUES(8388608);
--#
-- source: t/strict.test:574
INSERT INTO t1 (col2) VALUES(16777216);
--#
-- source: t/strict.test:576
INSERT INTO t1 (col1) VALUES('-8388609');
--#
-- source: t/strict.test:578
INSERT INTO t1 (col1) VALUES('8388608');
--#
-- source: t/strict.test:582
INSERT INTO t1 (col2) VALUES('16777216');
--#
-- source: t/strict.test:584
INSERT INTO t1 (col1) VALUES(-8388609.0);
--#
-- source: t/strict.test:586
INSERT INTO t1 (col1) VALUES(8388608.0);
--#
-- source: t/strict.test:590
INSERT INTO t1 (col2) VALUES(16777216.0);
--#
-- source: t/strict.test:599
UPDATE t1 SET col1 =col1 / 0 WHERE col1 > 0;
--#
-- source: t/strict.test:610
INSERT IGNORE INTO t1 VALUES(-8388609,-1),(8388608,16777216);
--#
-- source: t/strict.test:611
INSERT IGNORE INTO t1 VALUES('-8388609','-1'),('8388608','16777216');
--#
-- source: t/strict.test:612
INSERT IGNORE INTO t1 VALUES(-8388609.0,-1.0),(8388608.0,16777216.0);
--#
-- source: t/strict.test:620
CREATE TABLE t1 (col1 INT, col2 INT UNSIGNED);
--#
-- source: t/strict.test:621
INSERT INTO t1 VALUES(-2147483648,0),(0,0),(2147483647,4294967295),('-2147483648','0'),('2147483647','4294967295'),(-2147483648.0,0.0),(2147483647.0,4294967295.0);
--#
-- source: t/strict.test:623
INSERT INTO t1 (col1) VALUES(-2147483649);
--#
-- source: t/strict.test:625
INSERT INTO t1 (col1) VALUES(2147643648);
--#
-- source: t/strict.test:629
INSERT INTO t1 (col2) VALUES(4294967296);
--#
-- source: t/strict.test:631
INSERT INTO t1 (col1) VALUES('-2147483649');
--#
-- source: t/strict.test:633
INSERT INTO t1 (col1) VALUES('2147643648');
--#
-- source: t/strict.test:637
INSERT INTO t1 (col2) VALUES('4294967296');
--#
-- source: t/strict.test:639
INSERT INTO t1 (col1) VALUES(-2147483649.0);
--#
-- source: t/strict.test:641
INSERT INTO t1 (col1) VALUES(2147643648.0);
--#
-- source: t/strict.test:645
INSERT INTO t1 (col2) VALUES(4294967296.0);
--#
-- source: t/strict.test:652
UPDATE t1 SET col2 =col2 + 50 WHERE col2 > 0;
--#
-- source: t/strict.test:665
INSERT IGNORE INTO t1 values (-2147483649, -1),(2147643648,4294967296);
--#
-- source: t/strict.test:666
INSERT IGNORE INTO t1 values ('-2147483649', '-1'),('2147643648','4294967296');
--#
-- source: t/strict.test:667
INSERT IGNORE INTO t1 values (-2147483649.0, -1.0),(2147643648.0,4294967296.0);
--#
-- source: t/strict.test:676
CREATE TABLE t1 (col1 BIGINT, col2 BIGINT UNSIGNED);
--#
-- source: t/strict.test:677
INSERT INTO t1 VALUES(-9223372036854775808,0),(0,0),(9223372036854775807,18446744073709551615);
--#
-- source: t/strict.test:678
INSERT INTO t1 VALUES('-9223372036854775808','0'),('9223372036854775807','18446744073709551615');
--#
-- source: t/strict.test:679
INSERT INTO t1 VALUES(-9223372036854774000.0,0.0),(9223372036854775700.0,1844674407370954000.0);
--#
-- source: t/strict.test:682
INSERT INTO t1 (col1) VALUES(-9223372036854775809);
--#
-- source: t/strict.test:684
INSERT INTO t1 (col1) VALUES(9223372036854775808);
--#
-- source: t/strict.test:689
INSERT INTO t1 (col2) VALUES(18446744073709551616);
--#
-- source: t/strict.test:691
INSERT INTO t1 (col1) VALUES('-9223372036854775809');
--#
-- source: t/strict.test:693
INSERT INTO t1 (col1) VALUES('9223372036854775808');
--#
-- source: t/strict.test:697
INSERT INTO t1 (col2) VALUES('18446744073709551616');
--#
-- source: t/strict.test:702
INSERT INTO t1 (col1) VALUES(-9223372036854785809.0);
--#
-- source: t/strict.test:704
INSERT INTO t1 (col1) VALUES(9223372036854785808.0);
--#
-- source: t/strict.test:708
INSERT INTO t1 (col2) VALUES(18446744073709551616.0);
--#
-- source: t/strict.test:726
INSERT IGNORE INTO t1 VALUES(-9223372036854775809,-1),(9223372036854775808,18446744073709551616);
--#
-- source: t/strict.test:727
INSERT IGNORE INTO t1 VALUES('-9223372036854775809','-1'),('9223372036854775808','18446744073709551616');
--#
-- source: t/strict.test:728
INSERT IGNORE INTO t1 VALUES(-9223372036854785809.0,-1.0),(9223372036854785808.0,18446744073709551616.0);
--#
-- source: t/strict.test:735
CREATE TABLE t1 (col1 NUMERIC(4,2));
--#
-- source: t/strict.test:736
INSERT INTO t1 VALUES (10.55),(10.5555),(0),(-10.55),(-10.5555),(11),(1e+01);
--#
-- source: t/strict.test:738
INSERT INTO t1 VALUES ('10.55'),('10.5555'),('-10.55'),('-10.5555'),('11'),('1e+01');
--#
-- source: t/strict.test:743
INSERT INTO t1 VALUES (101.55);
--#
-- source: t/strict.test:745
INSERT INTO t1 VALUES (101);
--#
-- source: t/strict.test:747
INSERT INTO t1 VALUES (-101.55);
--#
-- source: t/strict.test:749
INSERT INTO t1 VALUES (1010.55);
--#
-- source: t/strict.test:751
INSERT INTO t1 VALUES (1010);
--#
-- source: t/strict.test:755
INSERT INTO t1 VALUES ('101.55');
--#
-- source: t/strict.test:757
INSERT INTO t1 VALUES ('101');
--#
-- source: t/strict.test:759
INSERT INTO t1 VALUES ('-101.55');
--#
-- source: t/strict.test:761
INSERT INTO t1 VALUES ('-1010.55');
--#
-- source: t/strict.test:763
INSERT INTO t1 VALUES ('-100E+1');
--#
-- source: t/strict.test:765
INSERT INTO t1 VALUES ('-100E');
--#
-- source: t/strict.test:769
UPDATE t1 SET col1 =col1 * 50000 WHERE col1 =11;
--#
-- source: t/strict.test:783
INSERT IGNORE INTO t1 values (1/0);
--#
-- source: t/strict.test:784
INSERT IGNORE INTO t1 VALUES(1000),(-1000);
--#
-- source: t/strict.test:785
INSERT IGNORE INTO t1 VALUES('1000'),('-1000');
--#
-- source: t/strict.test:786
INSERT IGNORE INTO t1 VALUES(1000.0),(-1000.0);
--#
-- source: t/strict.test:787
UPDATE IGNORE t1 SET col1=1/NULL where col1=0;
--#
-- source: t/strict.test:793
CREATE TABLE t1 (col1 FLOAT, col2 FLOAT UNSIGNED);
--#
-- source: t/strict.test:794
INSERT INTO t1 VALUES (-1.1E-37,0),(+3.4E+38,+3.4E+38);
--#
-- source: t/strict.test:795
INSERT INTO t1 VALUES ('-1.1E-37',0),('+3.4E+38','+3.4E+38');
--#
-- source: t/strict.test:797
INSERT INTO t1 (col1) VALUES (3E-46);
--#
-- source: t/strict.test:799
INSERT INTO t1 (col1) VALUES (+3.4E+39);
--#
-- source: t/strict.test:801
INSERT INTO t1 (col2) VALUES (-1.1E-3);
--#
-- source: t/strict.test:803
INSERT INTO t1 (col1) VALUES ('+3.4E+39');
--#
-- source: t/strict.test:805
INSERT INTO t1 (col2) VALUES ('-1.1E-3');
--#
-- source: t/strict.test:809
UPDATE t1 SET col1 =col1 * 5000 WHERE col1 > 0;
--#
-- source: t/strict.test:811
UPDATE t1 SET col2 =col2 / 0 WHERE col2 > 0;
--#
-- source: t/strict.test:813
UPDATE t1 SET col2= MOD(col2,0) WHERE col2 > 0;
--#
-- source: t/strict.test:821
INSERT IGNORE INTO t1 (col1) VALUES (1/0);
--#
-- source: t/strict.test:822
INSERT IGNORE INTO t1 VALUES (+3.4E+39,-3.4E+39);
--#
-- source: t/strict.test:823
INSERT IGNORE INTO t1 VALUES ('+3.4E+39','-3.4E+39');
--#
-- source: t/strict.test:829
CREATE TABLE t1 (col1 DOUBLE PRECISION, col2 DOUBLE PRECISION UNSIGNED);
--#
-- source: t/strict.test:830
INSERT INTO t1 VALUES (-2.2E-307,0),(2E-307,0),(+1.7E+308,+1.7E+308);
--#
-- source: t/strict.test:831
INSERT INTO t1 VALUES ('-2.2E-307',0),('-2E-307',0),('+1.7E+308','+1.7E+308');
--#
-- source: t/strict.test:833
INSERT INTO t1 (col1) VALUES (-2.2E-330);
--#
-- source: t/strict.test:835
INSERT INTO t1 (col1) VALUES (+1.7E+309);
--#
-- source: t/strict.test:839
INSERT INTO t1 (col1) VALUES ('+1.8E+309');
--#
-- source: t/strict.test:841
INSERT INTO t1 (col2) VALUES ('-1.2E-3');
--#
-- source: t/strict.test:855
INSERT IGNORE INTO t1 (col1) values (1/0);
--#
-- source: t/strict.test:857
INSERT IGNORE INTO t1 VALUES (+1.9E+309,-1.9E+309);
--#
-- source: t/strict.test:858
INSERT IGNORE INTO t1 VALUES ('+2.0E+309','-2.0E+309');
--#
-- source: t/strict.test:866
CREATE TABLE t1 (col1 CHAR(5), col2 VARCHAR(6));
--#
-- source: t/strict.test:867
INSERT INTO t1 VALUES ('hello', 'hello'),('he', 'he'),('hello   ', 'hello ');
--#
-- source: t/strict.test:869
INSERT INTO t1 (col1) VALUES ('hellobob');
--#
-- source: t/strict.test:871
INSERT INTO t1 (col2) VALUES ('hellobob');
--#
-- source: t/strict.test:872
INSERT INTO t1 (col2) VALUES ('hello  ');
--#
-- source: t/strict.test:876
UPDATE t1 SET col1 ='hellobob' WHERE col1 ='he';
--#
-- source: t/strict.test:880
UPDATE t1 SET col2 ='hellobob' WHERE col2 ='he';
--#
-- source: t/strict.test:881
INSERT IGNORE INTO t1 VALUES ('hellobob', 'hellobob');
--#
-- source: t/strict.test:884
UPDATE IGNORE t1 SET col2 ='hellotrudy' WHERE col2 ='he';
--#
-- source: t/strict.test:890
CREATE TABLE t1 (col1 enum('red','blue','green'));
--#
-- source: t/strict.test:891
INSERT INTO t1 VALUES ('red'),('blue'),('green');
--#
-- source: t/strict.test:893
INSERT INTO t1 (col1) VALUES ('yellow');
--#
-- source: t/strict.test:895
INSERT INTO t1 (col1) VALUES ('redd');
--#
-- source: t/strict.test:901
UPDATE t1 SET col1 ='yellow' WHERE col1 ='green';
--#
-- source: t/strict.test:902
INSERT IGNORE INTO t1 VALUES ('yellow');
--#
-- source: t/strict.test:905
UPDATE IGNORE t1 SET col1 ='yellow' WHERE col1 ='blue';
--#
-- source: t/strict.test:911
CREATE TABLE t1 (col1 INT NOT NULL, col2 CHAR(5) NOT NULL, col3 DATE NOT NULL);
--#
-- source: t/strict.test:912
INSERT INTO t1 VALUES (100, 'hello', '2004-08-20');
--#
-- source: t/strict.test:913
INSERT INTO t1 (col1,col2,col3) VALUES (101, 'hell2', '2004-08-21');
--#
-- source: t/strict.test:915
INSERT INTO t1 (col1,col2,col3) VALUES (NULL, '', '2004-01-01');
--#
-- source: t/strict.test:917
INSERT INTO t1 (col1,col2,col3) VALUES (102, NULL, '2004-01-01');
--#
-- source: t/strict.test:919
INSERT INTO t1 VALUES (103,'',NULL);
--#
-- source: t/strict.test:921
UPDATE t1 SET col1=NULL WHERE col1 =100;
--#
-- source: t/strict.test:923
UPDATE t1 SET col2 =NULL WHERE col2 ='hello';
--#
-- source: t/strict.test:925
UPDATE t1 SET col2 =NULL where col3 IS NOT NULL;
--#
-- source: t/strict.test:926
INSERT IGNORE INTO t1 values (NULL,NULL,NULL);
--#
-- source: t/strict.test:932
CREATE TABLE t1 (col1 INT NOT NULL default 99, col2 CHAR(6) NOT NULL);
--#
-- source: t/strict.test:934
INSERT INTO t1 VALUES (1, 'hello');
--#
-- source: t/strict.test:935
INSERT INTO t1 (col2) VALUES ('hello2');
--#
-- source: t/strict.test:937
INSERT INTO t1 (col2) VALUES (NULL);
--#
-- source: t/strict.test:939
INSERT INTO t1 (col1) VALUES (2);
--#
-- source: t/strict.test:943
INSERT INTO t1 (col1) SELECT 1;
--#
-- source: t/strict.test:945
INSERT INTO t1 SELECT 1,NULL;
--#
-- source: t/strict.test:946
INSERT IGNORE INTO t1 values (NULL,NULL);
--#
-- source: t/strict.test:947
INSERT IGNORE INTO t1 (col1) values (3);
--#
-- source: t/strict.test:957
create table t1 (charcol char(255), varcharcol varchar(255),
binarycol binary(255), varbinarycol varbinary(255), tinytextcol tinytext,
tinyblobcol tinyblob);
--#
-- source: t/strict.test:961
insert into t1 (charcol) values (repeat('x',256));
--#
-- source: t/strict.test:963
insert into t1 (varcharcol) values (repeat('x',256));
--#
-- source: t/strict.test:965
insert into t1 (binarycol) values (repeat('x',256));
--#
-- source: t/strict.test:967
insert into t1 (varbinarycol) values (repeat('x',256));
--#
-- source: t/strict.test:969
insert into t1 (tinytextcol) values (repeat('x',256));
--#
-- source: t/strict.test:971
insert into t1 (tinyblobcol) values (repeat('x',256));
--#
-- source: t/strict.test:980
create table t1 (col1 datetime);
--#
-- source: t/strict.test:982
insert into t1 values(STR_TO_DATE('31.10.2004 15.30 abc','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:984
insert into t1 values(STR_TO_DATE('32.10.2004 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:986
insert into t1 values(STR_TO_DATE('2004.12.12 22:22:33 AM','%Y.%m.%d %r'));
--#
-- source: t/strict.test:988
insert into t1 values(STR_TO_DATE('2004.12.12 abc','%Y.%m.%d %T'));
--#
-- source: t/strict.test:996
insert into t1 values(STR_TO_DATE('31.10.2004 15.30','%d.%m.%Y %H.%i'));
--#
-- source: t/strict.test:997
insert into t1 values(STR_TO_DATE('2004.12.12 11:22:33 AM','%Y.%m.%d %r'));
--#
-- source: t/strict.test:998
insert into t1 values(STR_TO_DATE('2004.12.12 10:22:59','%Y.%m.%d %T'));
--#
-- source: t/strict.test:1005
select count(*) from t1 where STR_TO_DATE('2004.12.12 10:22:61','%Y.%m.%d %T') IS NULL;
--#
-- source: t/strict.test:1013
create table t1 (col1 char(3), col2 integer);
--#
-- source: t/strict.test:1015
insert into t1 (col1) values (cast(1000 as char(3)));
--#
-- source: t/strict.test:1017
insert into t1 (col1) values (cast(1000E+0 as char(3)));
--#
-- source: t/strict.test:1019
insert into t1 (col1) values (cast(1000.0 as char(3)));
--#
-- source: t/strict.test:1021
insert into t1 (col2) values (cast('abc' as signed integer));
--#
-- source: t/strict.test:1023
insert into t1 (col2) values (10E+0 + 'a');
--#
-- source: t/strict.test:1025
insert into t1 (col2) values (cast('10a' as unsigned integer));
--#
-- source: t/strict.test:1026
insert into t1 (col2) values (cast('10' as unsigned integer));
--#
-- source: t/strict.test:1027
insert into t1 (col2) values (cast('10' as signed integer));
--#
-- source: t/strict.test:1028
insert into t1 (col2) values (10E+0 + '0 ');
--#
-- source: t/strict.test:1036
create table t1 (col1 date, col2 datetime, col3 timestamp);
--#
-- source: t/strict.test:1038
insert into t1 values (0,0,0);
--#
-- source: t/strict.test:1040
insert into t1 values (0.0,0.0,0.0);
--#
-- source: t/strict.test:1042
insert into t1 (col1) values (convert('0000-00-00',date));
--#
-- source: t/strict.test:1044
insert into t1 (col1) values (cast('0000-00-00' as date));
--#
-- source: t/strict.test:1046
set sql_mode='NO_ZERO_DATE';
--#
-- source: t/strict.test:1051
create table t1 (col1 date);
--#
-- source: t/strict.test:1052
insert ignore into t1 values ('0000-00-00');
--#
-- source: t/strict.test:1056
insert ignore into t1 (col1) values (cast('0000-00-00' as date));
--#
-- source: t/strict.test:1060
alter table t1 modify col1 datetime;
--#
-- source: t/strict.test:1064
insert ignore into t1 values ('0000-00-00 00:00:00'),
                             ('0000-00-00 00:00:00'),
                             (NULL);
--#
-- source: t/strict.test:1075
create table t1 (col1 tinyint);
--#
-- source: t/strict.test:1076
drop procedure if exists t1;
--#
-- source: t/subplan_tokens.test:5
CREATE TABLE t1 ( a INTEGER, KEY (a) );
--#
-- source: t/subplan_tokens.test:7
INSERT INTO t1 SELECT a FROM t1;
--#
-- source: t/subplan_tokens.test:14
SET DEBUG='+d,subplan_tokens';
--#
-- source: t/subplan_tokens.test:20
EXPLAIN FORMAT=tree SELECT * FROM t1 ORDER BY a;
--#
-- source: t/subplan_tokens.test:24
SET DEBUG='+d,subplan_tokens,force_subplan_0xeed2c0bd3e39ba93';
--#
-- source: t/subplan_tokens.test:31
SET DEBUG='+d,subplan_tokens,'
  'force_subplan_0x38d170e70c04e92c,'
  'force_subplan_0xeed2c0bd3e39ba93,'
  'force_subplan_0x079e429c703ec298';
--#
-- source: t/subplan_tokens.test:36
EXPLAIN FORMAT=tree SELECT * FROM t1 JOIN t1 AS t2 ON t1.a=t2.a ORDER BY t1.a;
--#
-- source: t/subplan_tokens.test:39
SET DEBUG='-d,subplan_tokens';
--#
-- source: t/subquery_antijoin.test:3
CREATE TABLE t1(
 pk INTEGER PRIMARY KEY,
 uk INTEGER UNIQUE,
 ukn INTEGER UNIQUE NOT NULL,
 ik INTEGER,
 d INTEGER,
 INDEX ik(ik));
--#
-- source: t/subquery_antijoin.test:11
INSERT INTO t1 VALUES
(0, NULL, 0, NULL, NULL),
(1, 10, 20, 30, 40),
(2, 20, 40, 60, 80);
--#
-- source: t/subquery_antijoin.test:16
CREATE TABLE t2(
 pk INTEGER PRIMARY KEY);
--#
-- source: t/subquery_antijoin.test:19
INSERT INTO t2 VALUES
 (1), (2), (3), (4), (5), (6), (7), (8), (9),(10),
(11),(12),(13),(14),(15),(16),(17),(18),(19),(20),
(21),(22),(23),(24),(25),(26),(27),(28),(29),(30),
(31),(32),(33),(34),(35),(36),(37),(38),(39),(40),
(41),(42),(43),(44),(45),(46),(47),(48),(49),(50),
(51),(52),(53),(54),(55),(56),(57),(58),(59),(60),
(61),(62),(63),(64),(65),(66),(67),(68),(69),(70),
(71),(72),(73),(74),(75),(76),(77),(78),(79),(80);
--#
-- source: t/subquery_antijoin.test:37
set optimizer_switch="firstmatch=on,materialization=off";
--#
-- source: t/subquery_antijoin.test:41
set optimizer_switch="firstmatch=off,materialization=on";
--#
-- source: t/subquery_antijoin.test:48
SELECT 1 as a FROM dual
WHERE NOT EXISTS (SELECT * FROM t1 AS it);
--#
-- source: t/subquery_antijoin.test:54
SELECT 1 as a FROM t2 as ot
WHERE NOT EXISTS (SELECT * FROM t1 AS it);
--#
-- source: t/subquery_antijoin.test:62
SELECT pk FROM t2 as ot
WHERE NOT EXISTS (SELECT * FROM t1 AS it WHERE it.uk=ot.pk)
AND ot.pk<25;
--#
-- source: t/subquery_antijoin.test:77
SELECT ot.pk, ot2.pk FROM t2 as ot
LEFT JOIN t2 as ot2
ON NOT EXISTS (SELECT * FROM t1 AS it WHERE it.uk=ot.pk+ot2.pk);
--#
-- source: t/subquery_antijoin.test:94
INSERT INTO t1 VALUES(1,1),(2,2),(3,3);
--#
-- source: t/subquery_antijoin.test:97
SELECT * FROM t1 LEFT JOIN t1 t2
ON (t1.a IN
(SELECT   a FROM
t1 t3 WHERE a > 2));
--#
-- source: t/subquery_antijoin.test:110
EXPLAIN SELECT * FROM t1 WHERE t1.a NOT IN
(SELECT a FROM t1 t2 WHERE a NOT IN (SELECT a FROM t1 t3));
--#
-- source: t/subquery_antijoin.test:112
EXPLAIN SELECT * FROM t1 WHERE t1.a IN
(SELECT a FROM t1 t2 WHERE a NOT IN (SELECT a FROM t1 t3));
--#
-- source: t/subquery_antijoin.test:118
EXPLAIN SELECT * FROM t1 JOIN t1 t2 ON t1.a>t2.a
 AND NOT EXISTS(SELECT * FROM t1 t3, t1 t4 WHERE t3.a=t1.a);
--#
-- source: t/subquery_antijoin.test:121
EXPLAIN SELECT * FROM t1 WHERE t1.a NOT IN (SELECT t3.a FROM t1 t3);
--#
-- source: t/subquery_antijoin.test:126
ALTER TABLE t1 MODIFY a INT NULL;
--#
-- source: t/subquery_antijoin.test:130
EXPLAIN SELECT * FROM t1 WHERE EXISTS(SELECT * FROM t1 t3);
--#
-- source: t/subquery_antijoin.test:131
EXPLAIN SELECT * FROM t1 WHERE NOT EXISTS(SELECT * FROM t1 t3);
--#
-- source: t/subquery_antijoin.test:133
EXPLAIN SELECT * FROM t1 WHERE EXISTS(SELECT * FROM t1 t3) IS TRUE;
--#
-- source: t/subquery_antijoin.test:134
EXPLAIN SELECT * FROM t1 WHERE EXISTS(SELECT * FROM t1 t3) IS FALSE;
--#
-- source: t/subquery_antijoin.test:136
EXPLAIN SELECT * FROM t1 WHERE EXISTS(SELECT * FROM t1 t3) IS UNKNOWN;
--#
-- source: t/subquery_antijoin.test:138
EXPLAIN SELECT * FROM t1 WHERE EXISTS(SELECT * FROM t1 t3) IS NOT TRUE;
--#
-- source: t/subquery_antijoin.test:139
EXPLAIN SELECT * FROM t1 WHERE EXISTS(SELECT * FROM t1 t3) IS NOT FALSE;
--#
-- source: t/subquery_antijoin.test:140
EXPLAIN SELECT * FROM t1 WHERE EXISTS(SELECT * FROM t1 t3) IS NOT UNKNOWN;
--#
-- source: t/subquery_antijoin.test:144
EXPLAIN SELECT * FROM t1 WHERE t1.a IN (SELECT t3.a FROM t1 t3);
--#
-- source: t/subquery_antijoin.test:149
EXPLAIN SELECT * FROM t1 WHERE NOT EXISTS (SELECT t3.a FROM t1 t3 WHERE t3.a=t1.a);
--#
-- source: t/subquery_antijoin.test:151
EXPLAIN SELECT * FROM t1 WHERE (t1.a IN (SELECT t3.a FROM t1 t3)) IS TRUE;
--#
-- source: t/subquery_antijoin.test:152
EXPLAIN SELECT * FROM t1 WHERE (t1.a IN (SELECT t3.a FROM t1 t3)) IS FALSE;
--#
-- source: t/subquery_antijoin.test:153
EXPLAIN SELECT * FROM t1 WHERE (t1.a IN (SELECT t3.a FROM t1 t3)) IS UNKNOWN;
--#
-- source: t/subquery_antijoin.test:155
EXPLAIN SELECT * FROM t1 WHERE ISNULL(t1.a IN (SELECT t3.a FROM t1 t3));
--#
-- source: t/subquery_antijoin.test:156
SELECT * FROM t1 WHERE ISNULL(t1.a IN (SELECT t3.a FROM t1 t3));
--#
-- source: t/subquery_antijoin.test:158
EXPLAIN SELECT * FROM t1 WHERE (t1.a IN (SELECT t3.a FROM t1 t3)) IS NOT TRUE;
--#
-- source: t/subquery_antijoin.test:159
EXPLAIN SELECT * FROM t1 WHERE (t1.a IN (SELECT t3.a FROM t1 t3)) IS NOT FALSE;
--#
-- source: t/subquery_antijoin.test:160
EXPLAIN SELECT * FROM t1 WHERE (t1.a IN (SELECT t3.a FROM t1 t3)) IS NOT UNKNOWN;
--#
-- source: t/subquery_antijoin.test:164
EXPLAIN SELECT * FROM t1 WHERE (NOT t1.a IN (SELECT t3.a FROM t1 t3)) IS TRUE;
--#
-- source: t/subquery_antijoin.test:165
EXPLAIN SELECT * FROM t1 WHERE (NOT t1.a IN (SELECT t3.a FROM t1 t3)) IS FALSE;
--#
-- source: t/subquery_antijoin.test:166
EXPLAIN SELECT * FROM t1 WHERE (NOT t1.a IN (SELECT t3.a FROM t1 t3)) IS UNKNOWN;
--#
-- source: t/subquery_antijoin.test:167
EXPLAIN SELECT * FROM t1 WHERE (NOT t1.a IN (SELECT t3.a FROM t1 t3)) IS NOT TRUE;
--#
-- source: t/subquery_antijoin.test:168
EXPLAIN SELECT * FROM t1 WHERE (NOT t1.a IN (SELECT t3.a FROM t1 t3)) IS NOT FALSE;
--#
-- source: t/subquery_antijoin.test:169
EXPLAIN SELECT * FROM t1 WHERE (NOT t1.a IN (SELECT t3.a FROM t1 t3)) IS NOT UNKNOWN;
--#
-- source: t/subquery_antijoin.test:178
EXPLAIN SELECT * FROM t1 WHERE NOT ((t1.a IN (SELECT   t3.a FROM t1 t3)) IS TRUE);
--#
-- source: t/subquery_antijoin.test:186
CREATE TABLE t1 (
  pk int NOT NULL,
  col_varchar_key varchar(1),
  PRIMARY KEY (pk),
  KEY idx_cc_col_varchar_key (col_varchar_key)
);
--#
-- source: t/subquery_antijoin.test:192
INSERT INTO t1 VALUES (2,"a");
--#
-- source: t/subquery_antijoin.test:217
CREATE TABLE t1 (
  pk int NOT NULL AUTO_INCREMENT,
  col_int_key int,
  PRIMARY KEY (pk),
  KEY idx_cc_col_int_key (col_int_key));
--#
-- source: t/subquery_antijoin.test:224
INSERT INTO t1 (col_int_key) SELECT col_int_key*2 from t1;
--#
-- source: t/subquery_antijoin.test:232
EXPLAIN SELECT t1.col_int_key
FROM t1 AS t1 LEFT JOIN t1 AS t2 ON t1.pk NOT IN (SELECT 1 FROM t1 AS subq);
--#
-- source: t/subquery_antijoin.test:240
CREATE TABLE t1 (
  pk INT NOT NULL,
  col_int INT NOT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/subquery_antijoin.test:247
SELECT alias1.pk
FROM t1 AS alias1 LEFT JOIN
     (SELECT alias2.*
      FROM t1 LEFT JOIN t1 AS alias2 ON TRUE
      WHERE NOT EXISTS (SELECT pk FROM t1 AS sj1)
     ) AS alias3
     ON alias3.pk = alias1.col_int AND
        NOT EXISTS (SELECT * FROM t1 AS sj2 WHERE (SELECT 1) IS NULL);
--#
-- source: t/subquery_antijoin.test:265
CREATE TABLE t1 (
  col_int INT NOT NULL,
  col_int2 INT NOT NULL
);
--#
-- source: t/subquery_antijoin.test:270
SELECT * FROM
t1 AS alias1 LEFT JOIN t1 AS alias2
ON NOT EXISTS
   ( SELECT *
     FROM
     ( SELECT * FROM t1
       WHERE col_int NOT IN
                     ( SELECT sq1_alias1 . col_int2
                       FROM t1 AS sq1_alias1 )
     ) AS alias3
   );
--#
-- source: t/subquery_antijoin.test:289
CREATE TABLE t1 (
  col_int INT,
  col_int2 INT,
  key(col_int)
);
--#
-- source: t/subquery_antijoin.test:294
INSERT INTO t1 VALUES(1,1),(2,2),(null,null);
--#
-- source: t/subquery_antijoin.test:296
SET OPTIMIZER_SWITCH="semijoin=off";
--#
-- source: t/subquery_antijoin.test:304
SET OPTIMIZER_SWITCH="materialization=off";
--#
-- source: t/subquery_antijoin.test:308
SET OPTIMIZER_SWITCH="materialization=on,subquery_materialization_cost_based=off";
--#
-- source: t/subquery_antijoin.test:313
SELECT * FROM t1 WHERE
t1.col_int+1 IN (SELECT col_int FROM t1 t2);
--#
-- source: t/subquery_antijoin.test:319
SELECT * FROM t1 WHERE
t1.col_int+1 IN (SELECT col_int FROM t1 t2) IS TRUE;
--#
-- source: t/subquery_antijoin.test:325
SELECT * FROM t1 WHERE
t1.col_int+1 IN (SELECT col_int FROM t1 t2) IS FALSE;
--#
-- source: t/subquery_antijoin.test:331
SELECT * FROM t1 WHERE
t1.col_int+1 NOT IN (SELECT col_int FROM t1 t2);
--#
-- source: t/subquery_antijoin.test:337
SELECT * FROM t1 WHERE
t1.col_int+1 IN (SELECT col_int FROM t1 t2) IS UNKNOWN;
--#
-- source: t/subquery_antijoin.test:351
CREATE TABLE t1 (
  pk INT NOT NULL,
  col_int INT NOT NULL,
  PRIMARY KEY (pk)
) ;
--#
-- source: t/subquery_antijoin.test:360
SET OPTIMIZER_SWITCH="block_nested_loop=off,firstmatch=off";
--#
-- source: t/subquery_antijoin.test:363
SELECT * FROM t1 LEFT JOIN t1 AS t2
ON 1 AND t1.col_int > ( SELECT @var FROM t1 as t3 ) AND
NOT EXISTS ( SELECT * FROM t1 as t4);
--#
-- source: t/subquery_antijoin.test:371
SELECT * FROM t1 LEFT JOIN (t1 AS t2 LEFT JOIN t1 AS sq ON 1=1)
ON 1 AND t1.col_int > ( SELECT @var FROM t1 AS t4 )
WHERE sq.pk IS NULL;
--#
-- source: t/subquery_antijoin.test:383
CREATE TABLE t1(id INT);
--#
-- source: t/subquery_antijoin.test:385
INSERT INTO t1 VALUES(1),(2),(3),(4),(5);
--#
-- source: t/subquery_antijoin.test:389
SELECT ID FROM t1 WHERE id IN ( SELECT 1 );
--#
-- source: t/subquery_antijoin.test:394
SELECT ID FROM t1 WHERE id NOT IN ( SELECT 1 );
--#
-- source: t/subquery_antijoin.test:399
SELECT id, id IN (SELECT NULL) IS TRUE AS test FROM t1;
--#
-- source: t/subquery_antijoin.test:409
CREATE TABLE t1 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) NOT NULL,
  col_int_key int(11) NOT NULL,
  col_date date NOT NULL,
  col_date_key date NOT NULL,
  col_time time NOT NULL,
  col_time_key time NOT NULL,
  col_datetime datetime NOT NULL,
  col_datetime_key datetime NOT NULL,
  col_varchar varchar(1) NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY idx_C_col_int_key (col_int_key),
  KEY idx_C_col_date_key (col_date_key),
  KEY idx_C_col_time_key (col_time_key),
  KEY idx_C_col_datetime_key (col_datetime_key),
  KEY idx_C_col_varchar_key (col_varchar_key)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
--#
-- source: t/subquery_antijoin.test:429
INSERT INTO t1 VALUES (1,1065483706,383929458,'1979-10-05','1976-08-21','22:00:27','23:05:58','1974-07-25 16:05:18','2015-12-02 10:01:50','k','9'),(2,-171723561,486531981,'1980-09-14','2027-01-15','00:57:31','00:12:08','2036-10-28 14:25:40','2010-09-04 08:25:26','M','Z');
--#
-- source: t/subquery_antijoin.test:434
SELECT alias1.col_int AS field1 , alias2.col_varchar_key AS field2 ,
       alias1.col_datetime_key AS field3
FROM t1 AS alias1 LEFT JOIN t1 AS alias2
  ON NOT EXISTS ( SELECT * FROM t1 AS alias3 WHERE ( SELECT 1 FROM DUAL ) IS NULL );
--#
-- source: t/subquery_antijoin.test:449
CREATE TABLE t1 (c1 INT, c2 INT);
--#
-- source: t/subquery_antijoin.test:451
EXPLAIN FORMAT=JSON
SELECT c1 FROM t1
 WHERE NOT EXISTS (SELECT   c2
                   FROM (SELECT c1 FROM t1) AS dt
                   WHERE FALSE);
--#
-- source: t/subquery_antijoin.test:462
CREATE TABLE t1(a INT NOT NULL, index (a));
--#
-- source: t/subquery_antijoin.test:466
explain SELECT MAX(t1.a) FROM t1 WHERE a NOT IN (SELECT a FROM t2);
--#
-- source: t/subquery_antijoin.test:467
SELECT MAX(t1.a) FROM t1 WHERE a NOT IN (SELECT a FROM t2);
--#
-- source: t/subquery_antijoin.test:475
insert into t values(1,1),(2,2),(3,3),(4,4),(5,5);
--#
-- source: t/subquery_antijoin.test:480
explain format=tree select a from t where (not exists (select b from t));
--#
-- source: t/subquery_antijoin.test:481
select a from t where (not exists (select b from t));
--#
-- source: t/subquery_antijoin.test:484
explain format=tree select a from t where 1 not in (select 1 from t);
--#
-- source: t/subquery_antijoin.test:485
select a from t where 1 not in (select 1 from t);
--#
-- source: t/subquery_antijoin.test:493
CREATE TABLE t (a TIME);
--#
-- source: t/subquery_antijoin.test:494
CREATE TABLE s (b INT);
--#
-- source: t/subquery_antijoin.test:495
INSERT INTO t VALUES('11:11:11.1111'),('22:22:22.2222');
--#
-- source: t/subquery_antijoin.test:498
INSERT INTO s VALUES(1),(2),(3),(4);
--#
-- source: t/subquery_antijoin.test:499
SELECT 1 FROM t WHERE NOT EXISTS
  (
    SELECT 1 FROM s
    WHERE a=FROM_UNIXTIME(1536999178)
  );
--#
-- source: t/subquery_antijoin.test:504
DROP TABLE t,s;
--#
-- source: t/subquery_bugs.test:9
CREATE TABLE t1 (
  pk int NOT NULL,
  col_int_key int DEFAULT NULL,
  col_int int DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
);
--#
-- source: t/subquery_bugs.test:18
INSERT INTO t1 VALUES (10,7,5,'l'), (12,7,4,'o');
--#
-- source: t/subquery_bugs.test:20
CREATE TABLE t2 (
  col_date_key date DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_time time DEFAULT NULL,
  pk int NOT NULL,
  col_date date DEFAULT NULL,
  col_time_key time DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  col_int int DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_date_key (col_date_key),
  KEY col_datetime_key (col_datetime_key),
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key),
  KEY col_time_key (col_time_key)
);
--#
-- source: t/subquery_bugs.test:40
INSERT INTO t2(col_int_key,col_varchar_key,col_varchar,pk,col_int)  VALUES
 (8,'a','w',1,5),
 (9,'y','f',7,0),
 (9,'z','i',11,9),
 (9,'r','s',12,3),
 (7,'n','i',13,6),
 (9,'j','v',17,9),
 (240,'u','k',20,6);
--#
-- source: t/subquery_bugs.test:49
CREATE TABLE t3 (
  col_int int DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  pk int NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
);
--#
-- source: t/subquery_bugs.test:57
INSERT INTO t3 VALUES (8,4,1);
--#
-- source: t/subquery_bugs.test:94
CREATE TABLE t1(k VARCHAR(10) PRIMARY KEY);
--#
-- source: t/subquery_bugs.test:95
CREATE TABLE t2(k VARCHAR(10) PRIMARY KEY);
--#
-- source: t/subquery_bugs.test:100
SELECT (SELECT 'X' FROM t2
        WHERE t2.k = CONCAT(t1.k, 'X')) = 'XXX'
FROM t1
WHERE k ='X';
--#
-- source: t/subquery_bugs.test:109
SELECT (SELECT 'X' FROM t2
        WHERE t2.k = CONCAT(t1.k, 'X')) = 'XXX',
       SUM(k)
FROM t1;
--#
-- source: t/subquery_bugs.test:118
SELECT SUM(k), k
FROM t1
HAVING (SELECT 'X' FROM t2
        WHERE t2.k = CONCAT(t1.k, 'X')) = 'XXX';
--#
-- source: t/subquery_bugs.test:127
SELECT (SELECT 'X' FROM t2
        WHERE t2.k = CONCAT(t1.k, 'X')
        AND SUM(t1.k)) = 'XXX'
FROM t1;
--#
-- source: t/subquery_bugs.test:135
SET SQL_MODE=ONLY_FULL_GROUP_BY;
--#
-- source: t/subquery_bugs.test:173
SET SQL_MODE=STRICT_TRANS_TABLES;
--#
-- source: t/subquery_bugs.test:256
CREATE TABLE a(d INT,e BIGINT, KEY(e));
--#
-- source: t/subquery_bugs.test:257
INSERT a VALUES (0,0);
--#
-- source: t/subquery_bugs.test:258
CREATE TABLE b(f TIME);
--#
-- source: t/subquery_bugs.test:259
INSERT b VALUES (null),(null),(null);
--#
-- source: t/subquery_bugs.test:260
CREATE TABLE c(g DATETIME(6) NOT NULL);
--#
-- source: t/subquery_bugs.test:261
INSERT c(g) VALUES (now()+interval 1 day);
--#
-- source: t/subquery_bugs.test:262
INSERT c(g) VALUES (now()-interval 1 day);
--#
-- source: t/subquery_bugs.test:265
SELECT 1 FROM a WHERE (SELECT f FROM b WHERE (SELECT 1 FROM c)) <=> e GROUP BY d;
--#
-- source: t/subquery_bugs.test:274
CREATE TABLE p (Id INT,PRIMARY KEY (Id));
--#
-- source: t/subquery_bugs.test:275
INSERT INTO p VALUES (1);
--#
-- source: t/subquery_bugs.test:278
CREATE TABLE s (Id INT, u INT, UNIQUE KEY o(Id, u) );
--#
-- source: t/subquery_bugs.test:279
INSERT INTO s VALUES (1, NULL),(1, NULL);
--#
-- source: t/subquery_bugs.test:280
ANALYZE TABLE s;
--#
-- source: t/subquery_bugs.test:283
SELECT s.Id FROM s WHERE Id=1 AND u IS NULL)ORDER BY Id DESC;
--#
-- source: t/subquery_bugs.test:285
SELECT s.Id FROM s WHERE Id=1 AND u IS NOT NULL) ORDER BY Id DESC;
--#
-- source: t/subquery_bugs.test:294
CREATE TABLE s1 (Id INT, u INT, UNIQUE KEY o(Id, u) );
--#
-- source: t/subquery_bugs.test:295
INSERT INTO s1 VALUES (1, 2),(1, 3);
--#
-- source: t/subquery_bugs.test:296
ANALYZE TABLE s1;
--#
-- source: t/subquery_bugs.test:299
SELECT s1.Id FROM s1 WHERE Id=1 AND u IS NOT NULL) ORDER BY Id DESC;
--#
-- source: t/subquery_bugs.test:301
SELECT s1.Id FROM s1 WHERE Id=1 AND u != 1) ORDER BY Id DESC;
--#
-- source: t/subquery_bugs.test:310
CREATE TABLE s2 (Id INT, u INT, KEY o(Id, u) );
--#
-- source: t/subquery_bugs.test:311
INSERT INTO s2 VALUES (1, NULL),(1, NULL);
--#
-- source: t/subquery_bugs.test:312
ANALYZE TABLE s2;
--#
-- source: t/subquery_bugs.test:315
SELECT s.Id FROM s2 s WHERE Id=1 AND u IS NULL) ORDER BY Id DESC;
--#
-- source: t/subquery_bugs.test:318
CREATE TABLE s3 (Id INT NOT NULL, u INT NOT NULL, UNIQUE KEY o(Id, u));
--#
-- source: t/subquery_bugs.test:319
INSERT INTO s3 VALUES (1, 2),(1, 3);
--#
-- source: t/subquery_bugs.test:320
ANALYZE TABLE s3;
--#
-- source: t/subquery_bugs.test:323
SELECT s.Id FROM s3 s WHERE Id=1 AND u IS NOT NULL)
            ORDER BY Id DESC;
--#
-- source: t/subquery_bugs.test:332
DROP TABLE p, s, s1, s2, s3;
--#
-- source: t/subquery_bugs.test:337
CREATE TABLE t1 (f1 varchar(1) DEFAULT NULL);
--#
-- source: t/subquery_bugs.test:339
INSERT INTO t1 VALUES ('5');
--#
-- source: t/subquery_bugs.test:341
CREATE TABLE t2 (f1 varchar(1) DEFAULT NULL);
--#
-- source: t/subquery_bugs.test:343
INSERT INTO t2 VALUES ('Y');
--#
-- source: t/subquery_bugs.test:345
PREPARE prep_stmt FROM "SELECT t2.f1 FROM (t2 LEFT JOIN t1
 ON (1 = ANY (SELECT f1 FROM t1 WHERE 1 IS NULL)))" ;
--#
-- source: t/subquery_bugs.test:357
PREPARE prep_stmt FROM "
SELECT t2.f1 FROM t2 LEFT OUTER JOIN
(SELECT  * FROM t2 WHERE ('y',1)
 IN (SELECT alias1.f1 , 0 FROM t1 AS alias1 LEFT JOIN t2 ON 0)) AS alias ON 0";
--#
-- source: t/subquery_bugs.test:364
PREPARE prep_stmt FROM "
SELECT t2.f1 FROM (t2 LEFT OUTER JOIN (SELECT  * FROM t2 WHERE ('y',1)
 IN (SELECT alias1.f1 , 0 FROM
     (t1 INNER JOIN  (t1 AS alias1 LEFT JOIN t2 ON 0) ON 0))) AS alias ON 0)";
--#
-- source: t/subquery_bugs.test:377
CREATE TABLE t1 (cv VARCHAR(1) DEFAULT NULL);
--#
-- source: t/subquery_bugs.test:379
INSERT INTO t1 VALUES ('h'), ('Q'), ('I'), ('q'), ('W');
--#
-- source: t/subquery_bugs.test:384
SELECT cv
FROM t1
WHERE EXISTS (SELECT alias1.cv AS field1
              FROM t1 AS alias1 RIGHT JOIN t1 AS alias2
                   ON alias1.cv = alias2.cv
             );
--#
-- source: t/subquery_bugs.test:399
CREATE TABLE t1 (col_varchar_key varchar(1) DEFAULT NULL);
--#
-- source: t/subquery_bugs.test:402
SELECT *
FROM t1
WHERE col_varchar_key IN
       (SELECT col_varchar_key
        FROM t1
        WHERE col_varchar_key =
              (SELECT col_varchar_key
               FROM t1
               WHERE col_varchar_key > @var1
              )
       );
--#
-- source: t/subquery_bugs.test:417
SELECT *
FROM t1
WHERE col_varchar_key IN
       (SELECT col_varchar_key
        FROM t1
        WHERE col_varchar_key =
              (SELECT col_varchar_key
               FROM t1
               WHERE col_varchar_key = RAND()
              )
       );
--#
-- source: t/subquery_bugs.test:444
CREATE TABLE t1 (
  pk integer NOT NULL PRIMARY KEY,
  f1 varchar(1),
  KEY k1 (f1)
);
--#
-- source: t/subquery_bugs.test:450
CREATE TABLE t2 ( pk integer NOT NULL PRIMARY KEY );
--#
-- source: t/subquery_bugs.test:451
CREATE VIEW v2 AS select * FROM t2;
--#
-- source: t/subquery_bugs.test:453
INSERT INTO t1 VALUES (1, 'G');
--#
-- source: t/subquery_bugs.test:454
INSERT INTO t1 VALUES (2, 'j');
--#
-- source: t/subquery_bugs.test:455
INSERT INTO t1 VALUES (3, 'K');
--#
-- source: t/subquery_bugs.test:456
INSERT INTO t1 VALUES (4, 'v');
--#
-- source: t/subquery_bugs.test:457
INSERT INTO t1 VALUES (5, 'E');
--#
-- source: t/subquery_bugs.test:462
EXPLAIN FORMAT=tree SELECT * FROM t1 WHERE pk IN ( SELECT pk FROM t1 LEFT JOIN v2 USING (pk) WHERE f1 >= 'o' );
--#
-- source: t/subquery_bugs.test:483
CREATE TABLE t1 (
  f1 varchar(1),
  KEY k1 (f1)
);
--#
-- source: t/subquery_bugs.test:488
INSERT INTO t1 VALUES ('6'),('6');
--#
-- source: t/subquery_bugs.test:494
EXPLAIN FORMAT=tree SELECT 1 WHERE (
  SELECT 1
  FROM t1 LEFT JOIN t1 AS t2 ON 'f' IN ( SELECT f1 FROM t1 )
  WHERE EXISTS ( SELECT * FROM t1 LEFT JOIN t1 AS t3 ON t3.f1='a' )
);
--#
-- source: t/subquery_bugs.test:512
CREATE TABLE t1 (
  pk integer PRIMARY KEY,
  f1 integer,
  f2 varchar(1)
);
--#
-- source: t/subquery_bugs.test:518
INSERT INTO t1 VALUES (1,100,'x'),(2,200,'y');
--#
-- source: t/subquery_bugs.test:520
CREATE TABLE t2 (
  f2 varchar(1)
);
--#
-- source: t/subquery_bugs.test:527
EXPLAIN FORMAT=tree SELECT * FROM t1 LEFT JOIN t1 AS t3 ON t1.pk = t3.pk AND t1.f2 IN ( SELECT f2 FROM t2 )
WHERE EXISTS ( SELECT * FROM t1 AS t4, t2 AS t5 ) AND t1.f1 = 80 AND t1.pk > t1.f1;
--#
-- source: t/subquery_bugs.test:536
CREATE TABLE t1 (f1 varchar(1));
--#
-- source: t/subquery_bugs.test:540
CREATE TABLE t2 (f1 varchar(1));
--#
-- source: t/subquery_bugs.test:544
PREPARE prep_stmt FROM "SELECT t2.f1 FROM (t2 LEFT JOIN t1
 ON 1 IN (SELECT f1 FROM t1 WHERE FALSE))" ;
--#
-- source: t/subquery_bugs.test:555
CREATE TABLE t1 (
 pk INTEGER,
 col_int_key INTEGER,
 col_datetime_gckey DATETIME,
 col_time_gckey TIME,
 col_varchar_key VARCHAR(15)
);
--#
-- source: t/subquery_bugs.test:563
CREATE TABLE t2 (
 pk INTEGER,
 col_int_key INTEGER,
 col_varchar_key VARCHAR(15)
);
--#
-- source: t/subquery_bugs.test:612
CREATE TABLE t3 (
  col_int_key INTEGER,
  pk INTEGER
);
--#
-- source: t/subquery_bugs.test:616
INSERT INTO t3 VALUES (31,4),(2,5),(17,3),(5,2),(17,1);
--#
-- source: t/subquery_bugs.test:618
CREATE TABLE t4 (
  col_int_key INTEGER,
  col_int_unique INTEGER,
  UNIQUE KEY ix2 (col_int_key,col_int_unique)
);
--#
-- source: t/subquery_bugs.test:623
INSERT INTO t4 VALUES (6,2),(34,3);
--#
-- source: t/subquery_bugs.test:632
SELECT t2.pk FROM
    t4
    RIGHT JOIN t3 ON t4.col_int_key = t3.pk
    RIGHT JOIN t2 ON t3.col_int_key <> t2.pk
);
--#
-- source: t/subquery_bugs.test:652
CREATE TABLE t1 ( pk integer, f1 varchar(1) );
--#
-- source: t/subquery_bugs.test:653
INSERT INTO t1 VALUES (1,'D'), (20,'G');
--#
-- source: t/subquery_bugs.test:657
EXPLAIN FORMAT=TREE SELECT d0.f1, d0.pk, t1.pk, t1.f1 FROM ( SELECT DISTINCT * FROM t1 ) AS d0 LEFT JOIN t1 ON d0.pk IN ( SELECT 1 FROM t1 ) ORDER BY d0.f1;
--#
-- source: t/subquery_bugs.test:659
SELECT d0.f1, d0.pk, t1.pk, t1.f1 FROM ( SELECT DISTINCT * FROM t1 ) AS d0 LEFT JOIN t1 ON d0.pk IN ( SELECT 1 FROM t1 ) ORDER BY d0.f1;
--#
-- source: t/subquery_bugs.test:666
CREATE TABLE t1(a TINYBLOB);
--#
-- source: t/subquery_bugs.test:667
INSERT INTO t1 VALUES('aaa'),('bbb'),(''),('ccc');
--#
-- source: t/subquery_bugs.test:671
SELECT DISTINCT * FROM t1
ORDER BY UUID_TO_BIN(
  ST_ISEMPTY(
    ST_POINTFROMTEXT(
      ST_ASWKT(
       NOT EXISTS(
         SELECT 1 FROM t1
         WHERE IS_UUID(CAST(SHA2(a>>0xA7FE1B22,256)AS JSON)) WINDOW w1 AS()
       ),'AXIS-ORDER=SRID-DEFINED'
      ),1,'AXIS-ORDER=LONG-LAT'
    )
 )
);
--#
-- source: t/subquery_bugs.test:691
CREATE TABLE t1(a DATETIME(2));
--#
-- source: t/subquery_bugs.test:692
INSERT INTO t1 VALUES(NOW(2)),(NOW(2));
--#
-- source: t/subquery_bugs.test:694
SELECT STD(IS_FREE_LOCK(0x2ADA5C38)),1 FROM t1 WHERE a+(EXISTS(SELECT 1));
--#
-- source: t/subquery_bugs.test:704
SELECT 1 FROM t1 WHERE
(EXISTS(SELECT 1 FROM t1 WHERE (SELECT 1 FROM t1 WINDOW w1 AS())))/1;
--#
-- source: t/subquery_bugs.test:710
CREATE TABLE t1 (vc varchar(1) NOT NULL);
--#
-- source: t/subquery_bugs.test:712
CREATE VIEW v1 AS SELECT * FROM t1 WHERE 5 IN (SELECT 1) IS UNKNOWN;
--#
-- source: t/subquery_bugs.test:723
CREATE TABLE t1 (
  field1 integer
);
--#
-- source: t/subquery_bugs.test:726
INSERT INTO t1 VALUES (13);
--#
-- source: t/subquery_bugs.test:728
CREATE TABLE t2 (
  field2 integer
);
--#
-- source: t/subquery_bugs.test:731
INSERT INTO t2 VALUES (18);
--#
-- source: t/subquery_bugs.test:733
CREATE TABLE t3 (
  field3 integer
);
--#
-- source: t/subquery_bugs.test:743
UPDATE t3 SET field3 = 9 WHERE field3 IN (
  SELECT 1
  FROM ( SELECT * FROM t2 ) AS alias1
  WHERE EXISTS ( SELECT * FROM t1 WHERE field1 <> alias1.field2 )
);
--#
-- source: t/subquery_bugs.test:756
CREATE TABLE t1 (
  f1 integer NOT NULL PRIMARY KEY,
  f2 varchar(1),
  KEY f2_idx (f2)
);
--#
-- source: t/subquery_bugs.test:762
INSERT INTO t1 VALUES (20,'2');
--#
-- source: t/subquery_bugs.test:771
SELECT t2.f2 FROM t1 JOIN (
                t1 AS t2 LEFT JOIN t1 AS t3 USING (f2)
        ) ON t3.f2 = t2.f2
        WHERE t2.f1 > table1.f2
) FROM t1 AS table1;
--#
-- source: t/subquery_bugs.test:785
CREATE TABLE t1 (
  pk int NOT NULL,
  col_int int,
  col_time_key time,
  col_varchar_key varchar(1),
  PRIMARY KEY (pk),
  KEY idx_CC_col_time_key (col_time_key),
  KEY idx_CC_col_varchar_key (col_varchar_key)
);
--#
-- source: t/subquery_bugs.test:795
INSERT INTO t1 VALUES
 (1,1244696008,'15:54:41','u'),
 (2,893471119,'16:03:34','e'),
 (3,462275345,'06:57:11','g'),
 (4,2067212400,'06:56:19','E'),
 (5,-270339471,'03:38:07','d'),
 (6,-734590502,'03:18:29','Q'),
 (7,-1230000720,'15:56:21','C'),
 (8,-1086526061,'19:08:49','B'),
 (9,-1620913518,'22:44:04','3'),
 (10,1210237478,'11:18:51','i'),
 (11,-886894023,'20:28:00','A'),
 (12,-1490912666,'17:51:14','H'),
 (13,149282252,'16:51:14','Z'),
 (14,1451237940,'09:13:29','L'),
 (15,1933327447,'11:14:05','2'),
 (16,-693463421,'05:29:04','V'),
 (17,333204980,'16:24:13','O'),
 (18,279626907,'09:45:54','t'),
 (19,-1372487638,'17:45:04','a'),
 (20,-150563684,'15:32:40','D');
--#
-- source: t/subquery_bugs.test:820
SELECT table2.col_time_key AS field1
FROM t1 AS table1 LEFT JOIN t1 AS table2
     ON table1.col_varchar_key = table2.col_varchar_key
WHERE 1 IN (SELECT 1 FROM t1 AS subq
            WHERE subq.pk <= (SELECT DISTINCT MIN(subq.col_int)
                              FROM t1 as alias1
                             )
           );
--#
-- source: t/subquery_bugs.test:837
CREATE TABLE t1 (
pk int NOT NULL,
col_int int DEFAULT NULL
);
--#
-- source: t/subquery_bugs.test:842
CREATE TABLE t2 (
pk int NOT NULL,
col_int int DEFAULT NULL
);
--#
-- source: t/subquery_bugs.test:849
PREPARE st FROM
"DELETE outr1.*
 FROM t1 AS outr1 RIGHT OUTER JOIN t2 AS outr2
      ON outr1.col_int = outr2.col_int
 WHERE (0, 3) NOT IN (SELECT innr1.pk AS x, innr1.col_int AS y
                      FROM t2 AS innr1
                      WHERE outr1.col_int = 25)";
--#
-- source: t/subquery_bugs.test:856
EXECUTE st;
--#
-- source: t/subquery_bugs.test:859
DEALLOCATE PREPARE st;
--#
-- source: t/subquery_bugs.test:877
CREATE TABLE t2 (
  f2 VARCHAR(10)
);
--#
-- source: t/subquery_bugs.test:881
CREATE TABLE t3 (
  f3 INTEGER UNIQUE NOT NULL
);
--#
-- source: t/subquery_bugs.test:885
CREATE TABLE t4 (
  f4 INTEGER
);
--#
-- source: t/subquery_bugs.test:889
INSERT INTO t4 VALUES (13), (14), (NULL);
--#
-- source: t/subquery_bugs.test:894
SELECT * FROM t1
  WHERE NOT EXISTS (
     SELECT *
     FROM t4 LEFT JOIN t3 ON t4.f4 = t3.f3
     WHERE 'abc' IN (
        SELECT t2.f2 FROM t2 WHERE t3.f3 = 1 HAVING t2.f2 = 'xyz'
     )
   );
--#
-- source: t/subquery_bugs.test:913
CREATE TABLE table_city (id int NOT NULL PRIMARY KEY);
--#
-- source: t/subquery_bugs.test:914
CREATE TABLE table_user (id int NOT NULL PRIMARY KEY);
--#
-- source: t/subquery_bugs.test:915
CREATE TABLE table_city_user (city int NOT NULL, user int NOT NULL, KEY city (city));
--#
-- source: t/subquery_bugs.test:917
INSERT INTO table_city (id) VALUES (1),(2),(3),(4),(5),(6);
--#
-- source: t/subquery_bugs.test:918
INSERT INTO table_user (id) VALUES (1),(2),(3),(4),(5),(6),(7),(8);
--#
-- source: t/subquery_bugs.test:919
INSERT INTO table_city_user (city, user) VALUES
  (1,1),(1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8),(2,1),(2,2),(2,3),(2,4),
  (2,5),(3,2),(3,5),(4,5),(4,2),(4,3),(4,8),(4,1);
--#
-- source: t/subquery_bugs.test:923
ANALYZE TABLE table_city, table_user, table_city_user;
--#
-- source: t/subquery_bugs.test:926
SELECT id, (
    SELECT GROUP_CONCAT(id) FROM (
      SELECT table_user.id FROM table_user WHERE id IN (
        SELECT user FROM table_city_user WHERE table_city_user.city = table_city.id
      )
      GROUP BY table_user.id
    ) AS d
  ) AS users FROM table_city;
--#
-- source: t/subquery_bugs.test:945
DROP TABLE table_city, table_user, table_city_user;
--#
-- source: t/subquery_bugs.test:951
CREATE TABLE b (c INTEGER, KEY idx_b (c));
--#
-- source: t/subquery_bugs.test:952
CREATE TABLE c (c INTEGER, KEY idx_c (c));
--#
-- source: t/subquery_bugs.test:953
CREATE TABLE d (c INTEGER, KEY idx_d (c));
--#
-- source: t/subquery_bugs.test:955
INSERT INTO b VALUES (1), (2);
--#
-- source: t/subquery_bugs.test:956
INSERT INTO c VALUES (1), (2);
--#
-- source: t/subquery_bugs.test:957
INSERT INTO d VALUES (1), (2);
--#
-- source: t/subquery_bugs.test:958
ANALYZE TABLE b, c, d;
--#
-- source: t/subquery_bugs.test:961
SELECT   d.c
FROM d JOIN c
WHERE d.c IN (
  SELECT
    b.c
  FROM
    b LEFT JOIN c AS c_inner ON c_inner.c = b.c
  WHERE
    EXISTS ( SELECT c FROM c AS c_inner_inner )
) ORDER BY d.c;
--#
-- source: t/subquery_bugs.test:980
DROP TABLE b, c, d;
--#
-- source: t/subquery_bugs.test:986
CREATE TABLE t1(pk INT PRIMARY KEY, col_int_nokey INT);
--#
-- source: t/subquery_bugs.test:987
INSERT INTO t1 VALUES(26, 12);
--#
-- source: t/subquery_bugs.test:993
SELECT   *
  FROM
  t1 WHERE 3 IN (SELECT t3.col_int_nokey FROM t1 AS t3);
--#
-- source: t/subquery_bugs.test:1007
SELECT   *
  FROM
  t1 LEFT JOIN t1 AS t2
  ON 3 IN (SELECT t3.col_int_nokey FROM t1 AS t3)
  WHERE t1.pk=26;
--#
-- source: t/subquery_bugs.test:1024
CREATE TABLE t1(f1 varchar(1)) ;
--#
-- source: t/subquery_bugs.test:1051
INSERT INTO t VALUES (1),(2),(3);
--#
-- source: t/subquery_bugs.test:1067
INSERT INTO t1 VALUES(1,10),(2,10),(3,30);
--#
-- source: t/subquery_bugs.test:1068
INSERT INTO t2 VALUES(2),(3),(2),(4);
--#
-- source: t/subquery_bugs.test:1071
set optimizer_switch='semijoin=on,materialization=on,loosescan=off,firstmatch=off,duplicateweedout=off';
--#
-- source: t/subquery_bugs.test:1074
SELECT * FROM t1 WHERE (t1.a,t1.b) IN (SELECT t2.a,10 FROM t2);
--#
-- source: t/subquery_bugs.test:1083
SELECT * FROM t1 WHERE t1.a IN (SELECT t2.a FROM t2 WHERE 10=t1.b);
--#
-- source: t/subquery_bugs.test:1089
SELECT * FROM t1 WHERE EXISTS (SELECT * FROM t2 WHERE 10=t1.b AND t1.a=t2.a);
--#
-- source: t/subquery_bugs.test:1101
CREATE TABLE t1 (
  col_int INTEGER,
  pk INTEGER
);
--#
-- source: t/subquery_bugs.test:1106
INSERT INTO t1 VALUES (6,24),(7,0),(8,2),(0,15);
--#
-- source: t/subquery_bugs.test:1108
CREATE TABLE t2 (
  pk INTEGER,
  UNIQUE ( pk )
);
--#
-- source: t/subquery_bugs.test:1113
INSERT INTO t2 VALUES (6),(27),(41);
--#
-- source: t/subquery_bugs.test:1115
CREATE TABLE t3 (
  pk INTEGER
);
--#
-- source: t/subquery_bugs.test:1119
INSERT INTO t3 VALUES (4),(40),(46);
--#
-- source: t/subquery_bugs.test:1121
CREATE TABLE t4 (
  col_int INTEGER
);
--#
-- source: t/subquery_bugs.test:1132
EXPLAIN FORMAT=tree
  SELECT * FROM
    t1
      JOIN t2 ON t1.pk = t2.pk
      JOIN t3 ON t2.pk = t3.pk
  WHERE (t1.col_int + t2.pk) IN ( SELECT col_int FROM t4 );
--#
-- source: t/subquery_bugs.test:1141
CREATE TABLE t1 (
  col1 CHAR(16),
  UNIQUE KEY col1_idx (col1)
);
--#
-- source: t/subquery_bugs.test:1146
CREATE TABLE t2 (
  col1 INTEGER,
  col2 INTEGER,
  UNIQUE KEY ix1 (col1)
);
--#
-- source: t/subquery_bugs.test:1152
CREATE TABLE t3 (
  col1 INTEGER,
  col2 INTEGER NOT NULL,
  UNIQUE KEY ix1 (col1)
);
--#
-- source: t/subquery_bugs.test:1178
CREATE TABLE t1 (col_int_key INT);
--#
-- source: t/subquery_bugs.test:1182
CREATE TABLE t2 (
  col_int_key INT, col_int_unique INT,
  UNIQUE KEY (col_int_unique), KEY (col_int_key)
);
--#
-- source: t/subquery_bugs.test:1187
INSERT INTO t2 VALUES (26,14),(3,46),(45,2),(18,30),(11,22),(19,8),(41,3),(1,5),
(1,9),(38,4),(13,38),(32,12),(11,7),(2,26),(5,10),(16,45);
--#
-- source: t/subquery_bugs.test:1190
CREATE TABLE t3 (pk INT NOT NULL PRIMARY KEY);
--#
-- source: t/subquery_bugs.test:1195
SELECT *
FROM t1
  LEFT JOIN t2 ON t1.col_int_key = t2.col_int_key
  JOIN t3 ON t1.col_int_key =  t3.pk
WHERE t3.pk+6 NOT IN (
  SELECT  
    table1s.col_int_unique AS field4 FROM t2 AS table1s);
--#
-- source: t/subquery_bugs.test:1212
CREATE TABLE t1 (
  col_datetime datetime DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_char char(1) DEFAULT NULL,
  col_char_key char(1) DEFAULT NULL,
  col_tinyint tinyint DEFAULT NULL,
  col_tinyint_key tinyint DEFAULT NULL
);
--#
-- source: t/subquery_bugs.test:1221
CREATE TABLE t2 (
  col_real_key double DEFAULT NULL,
  col_mediumint mediumint DEFAULT NULL
);
--#
-- source: t/subquery_bugs.test:1226
CREATE TABLE t3 (
  col_varchar varchar(1) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL
);
--#
-- source: t/subquery_bugs.test:1258
CREATE TABLE t1 (
  col_int_key bigint DEFAULT NULL,
  KEY(col_int_key)
) PARTITION BY KEY(col_int_key) PARTITIONS 10;
--#
-- source: t/subquery_bugs.test:1266
SELECT 42
WHERE 11 NOT IN
(SELECT col_int_key FROM t1);
--#
-- source: t/subquery_bugs.test:1276
SELECT 1=
(
  SELECT 1 FROM
  (
    SELECT 1 FROM t
    LEFT JOIN
    (
      SELECT 1 FROM t
      WHERE NOT EXISTS
            (
              SELECT 1 FROM t WINDOW w1 AS (PARTITION BY a)
            )
    ) AS x
    ON 1 > 2
  ) AS z
);
--#
-- source: t/subquery_bugs.test:1296
CREATE TABLE t1 (
 col_varchar varchar(1),
 col_varchar_key varchar (1),
 key (col_varchar_key)
);
--#
-- source: t/subquery_bugs.test:1302
CREATE TABLE t2 (
 col_varchar varchar(1),
 col_int_key int,
 key (col_int_key)
);
--#
-- source: t/subquery_bugs.test:1308
INSERT INTO t2 VALUES ('t', 2);
--#
-- source: t/subquery_bugs.test:1310
CREATE TABLE t3 (
 pk integer auto_increment,
 col_int int,
 col_varchar_key varchar(1),
 primary key (pk),
 key (col_varchar_key)
);
--#
-- source: t/subquery_bugs.test:1318
INSERT INTO t3 (col_int, col_varchar_key) VALUES
 (2, 'e'), (NULL, 'n'), (2, NULL), (0, 'a'), (NULL, 'd'), (1, 's'),
 (NULL, 'v'), (7, 'l'), (118, NULL), (NULL, 'l'), (8, 'c'), (4, 'a'),
 (8, 'r'), (1, 'q'), (3, 'o'), (NULL, 'q'), (2, 'j'), (6, 'f'),
 (5, 'e'), (7, 'p');
--#
-- source: t/subquery_bugs.test:1324
CREATE TABLE t4 (
 col_int_key int,
 col_varchar varchar(1),
 key (col_int_key)
);
--#
-- source: t/subquery_bugs.test:1330
INSERT INTO t4 VALUES
 (5, 'k'), (5, 'g'), (5, 'k'), (1, 'e'), (9, 'b'), (NULL, 'b'),
 (141, 'w'), (0, 'i'), (240, 'x'), (1, 'h'), (NULL, 'p'), (201, 'v'),
 (5, 'e'), (NULL, 'e'), (2, 'a'), (3, 'r'), (NULL, 'f'), (8, 's'),
 (7, 'k'), (6, 'k');
--#
-- source: t/subquery_bugs.test:1336
CREATE TABLE t5 (
 col_int int,
 col_varchar_key varchar(1),
 pk integer auto_increment,
 primary key(pk)
);
--#
-- source: t/subquery_bugs.test:1343
INSERT INTO t5 (col_int, col_varchar_key) VALUES
 (9, 'g'), (8, 'c'), (2, 'k'), (3, 'g'), (NULL, 'm'), (2, 'c'),
 (1, 'o'), (NULL, 'r'), (0, 'u'), (7, 'z'), (4, 'd'), (1, 'q'),
 (3, 't'), (NULL, 'x'), (1, 'g'), (8, 'e'), (2, 'f'), (9, NULL),
 (229, 't'), (2, 'i'), (127, 'x'), (75, 'u'), (4, 'r'), (4, 'y'),
 (NULL, 'y'), (7, 'n'), (8, 'h'), (0, 'e'), (9, 'h'), (4, 'v'),
 (4, 'o'), (0, 'w'), (9, NULL), (7, NULL), (7, 'd'), (74, 's'),
 (1, 'j'), (9, 'k'), (5, 'g'), (3, 'o'), (5, 'b'), (1, 'l'),
 (3, 'u'), (0, 'v'), (7, 'y'), (9, 'g'), (6, 'i'), (9, 'f'),
 (3, 'u'), (4, 'q'), (NULL, NULL), (0, 'k'), (NULL, 'l'), (2, 'q'),
 (7, 'r'), (5, 't'), (2, 'h'), (2, NULL), (NULL, 'z'), (7, 'c'),
 (NULL, 'd'), (242, 'h'), (7, 'e'), (5, 'e'), (7, 's'), (9, 'u'),
 (250, 'z'), (9, 'n'), (7, 'j'), (3, 's'), (8, 'e'), (6, NULL),
 (NULL, 'i'),  (1, 'n'), (3, 'k'), (7, 'n'), (1, 'w'), (8, 'x'),
 (1, 'b'), (9, NULL), (4, 'o'), (3, 'i'), (9, 'n'), (91, 'c'),
 (5, 'j'), (8, 'g'), (7, 'c'), (9, NULL), (8, 'd'), (NULL, 'h'),
 (4, 'k'), (1, 'r'), (33, 'k'), (8, 'n'), (4, 'h'), (2, 'q'),
 (9, 'p'), (1, NULL), (8, 'n'), (0, 'j');
--#
-- source: t/subquery_bugs.test:1362
SET @var1 = 'h', @var2 =  66 ;
--#
-- source: t/subquery_bugs.test:1364
PREPARE ps FROM '
SELECT (SELECT SUM(sq1_t1.col_int) AS sq1_field1
        FROM t3 AS sq1_t1 INNER JOIN t1 AS sq1_t2
             ON sq1_t2.col_varchar_key = sq1_t1.col_varchar_key
        WHERE sq1_t2.col_varchar < sq1_t2.col_varchar OR
              sq1_t2.col_varchar <>  ?
       ) AS field1
FROM t5 AS table1 LEFT OUTER JOIN t4 AS table2
     ON table2.col_int_key = table1.col_int
WHERE table1.pk > ANY
       (SELECT sq2_t1.pk AS sq2_field1
        FROM t3 AS sq2_t1 STRAIGHT_JOIN t2 AS sq2_t2
             ON sq2_t2.col_int_key = sq2_t1.pk
        WHERE sq2_t2.col_varchar >= table2.col_varchar AND
              sq2_t2.col_varchar <= table1.col_varchar_key
       ) AND
      table1.pk = ?';
--#
-- source: t/subquery_bugs.test:1382
EXECUTE ps USING @var1, @var2;
--#
-- source: t/subquery_bugs.test:1390
CREATE TABLE t1(
  pk INTEGER,
  col_int INTEGER,
  col_varchar VARCHAR(1),
  col_int_key INTEGER,
  col_datetime_key DATETIME,
  col_varchar_key VARCHAR(1)
) DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
--#
-- source: t/subquery_bugs.test:1399
CREATE PROCEDURE p1() LANGUAGE SQL
  SELECT DISTINCT MIN(outr.col_varchar) AS x
  FROM t1 AS outr2 LEFT JOIN t1 AS outr
       ON outr2.col_int_key <> outr.pk
  WHERE outr.col_int IN
     (SELECT innr.col_int_key AS y
      FROM t1 AS innr
      WHERE outr.col_varchar_key = 'z') AND
        outr.col_datetime_key = '2003-12-04'
ORDER BY outr.pk, outr.pk;
--#
-- source: t/subquery_bugs.test:1418
CREATE TABLE t (a DECIMAL(61,14),KEY(a));
--#
-- source: t/subquery_bugs.test:1419
INSERT INTO t VALUES(0),(-1);
--#
-- source: t/subquery_bugs.test:1420
SELECT
(
  SELECT 1 FROM
  (
    SELECT a FROM (SELECT 1) u
  ) z
)
FROM t GROUP BY 1;
--#
-- source: t/subquery_bugs.test:1434
CREATE TABLE t1 (
  pk INTEGER NOT NULL,
  a VARCHAR(1),
  PRIMARY KEY (pk)
);
--#
-- source: t/subquery_bugs.test:1440
INSERT INTO t1 VALUES (3,'N');
--#
-- source: t/subquery_bugs.test:1441
INSERT INTO t1 VALUES (4,'e');
--#
-- source: t/subquery_bugs.test:1442
INSERT INTO t1 VALUES (5,'7');
--#
-- source: t/subquery_bugs.test:1443
INSERT INTO t1 VALUES (6,'7');
--#
-- source: t/subquery_bugs.test:1447
SELECT * FROM t1 AS table1, t1 AS table2
  WHERE table1.pk = 6
  HAVING table1.a IN (SELECT a FROM t1);
--#
-- source: t/subquery_bugs.test:1455
SET optimizer_switch="semijoin=off";
--#
-- source: t/subquery_bugs.test:1460
SELECT b FROM t1 HAVING 1 IN
  (SELECT b FROM t2 WHERE c = 1);
--#
-- source: t/subquery_bugs.test:1474
SELECT 1 = (SELECT 1
            FROM (SELECT 1
                  FROM t LEFT JOIN
                         (SELECT 1
                          FROM t
                          WHERE NOT EXISTS (SELECT 1
                                            FROM t
                                            WINDOW w1 AS(PARTITION BY a)
                                           )
                         ) AS x
                         ON 1 > 2
                  ) AS z
           );
--#
-- source: t/subquery_bugs.test:1493
CREATE TABLE t1 (
  a INTEGER,
  d VARCHAR(255) NOT NULL,
  PRIMARY KEY (d)
);
--#
-- source: t/subquery_bugs.test:1499
INSERT INTO t1 VALUES (1,'1'), (2,'2');
--#
-- source: t/subquery_bugs.test:1503
EXPLAIN FORMAT=tree SELECT 1 FROM t1 WHERE d IN (SELECT a FROM t1);
--#
-- source: t/subquery_bugs.test:1504
SELECT 1 FROM t1 WHERE d IN (SELECT a FROM t1);
--#
-- source: t/subquery_bugs.test:1511
CREATE TABLE t1 (c1 int, c2 char(10));
--#
-- source: t/subquery_bugs.test:1512
INSERT INTO t1 VALUES (1, 'name1');
--#
-- source: t/subquery_bugs.test:1513
INSERT INTO t1 VALUES (2, 'name2');
--#
-- source: t/subquery_bugs.test:1514
SET optimizer_switch='semijoin=on';
--#
-- source: t/subquery_bugs.test:1518
EXISTS (SELECT 1 FROM  t1 AS b WHERE b.c2 = a.c2 LIMIT 1,1);
--#
-- source: t/subquery_bugs.test:1525
EXISTS (SELECT 1 FROM  t1 AS b WHERE b.c2 = a.c2 LIMIT 0,1);
--#
-- source: t/subquery_bugs.test:1531
SET @offset_value=0;
--#
-- source: t/subquery_bugs.test:1533
EXISTS (SELECT 1 FROM  t1 AS b WHERE b.c2 = a.c2 LIMIT ?,1);
--#
-- source: t/subquery_bugs.test:1537
EXECUTE explain_stmt USING @offset_value;
--#
-- source: t/subquery_bugs.test:1541
EXECUTE stmt USING @offset_value;
--#
-- source: t/subquery_bugs.test:1545
EXISTS (SELECT 1 FROM  t1 AS b WHERE b.c2 = a.c2 LIMIT 0,0);
--#
-- source: t/subquery_bugs.test:1559
SELECT ( SELECT b FROM t2 ORDER BY a, MIN(a) LIMIT 1 ) FROM t1 GROUP BY a;
--#
-- source: t/subquery_bugs.test:1566
CREATE TABLE t1 (a VARCHAR(1));
--#
-- source: t/subquery_bugs.test:1567
INSERT INTO t1 VALUES (NULL), ('r');
--#
-- source: t/subquery_bugs.test:1591
SELECT 1 FROM t1 WHERE
  ( SELECT a FROM ( SELECT 1 ) AS q )
   IN ( SELECT a FROM t1 WHERE a > 0 GROUP BY a );
--#
-- source: t/subquery_bugs.test:1601
CREATE TABLE t1 (a DATETIME);
--#
-- source: t/subquery_bugs.test:1602
INSERT INTO t1 VALUES ('2000-01-01 00:00:00');
--#
-- source: t/subquery_bugs.test:1605
SET @b := _latin1 'a';
--#
-- source: t/subquery_bugs.test:1609
SELECT 1 FROM t1 WHERE (@b IN ( SELECT a FROM t1 )) = a;
--#
-- source: t/subquery_bugs.test:1618
CREATE TABLE t(pk INT PRIMARY KEY);
--#
-- source: t/subquery_bugs.test:1619
SELECT 1 FROM t
WHERE CAST(pk AS UNSIGNED INTEGER) = 1
      AND pk = (SELECT 1 FROM t);
--#
-- source: t/subquery_bugs.test:1631
SELECT 1 FROM t1 GROUP BY (
  SELECT COALESCE(18446744073709551614, COUNT(ST_AREA(ST_ASWKT(a))))
) WITH ROLLUP;
--#
-- source: t/subquery_bugs.test:1640
CREATE TABLE t1 ( c INTEGER, KEY (c) );
--#
-- source: t/subquery_bugs.test:1643
INSERT INTO t2 VALUES (7);
--#
-- source: t/subquery_bugs.test:1645
CREATE TABLE t3 (
  a INTEGER,
  b INTEGER,
  c INTEGER,
  KEY (a)
);
--#
-- source: t/subquery_bugs.test:1651
INSERT INTO t3 VALUES (3,4,NULL);
--#
-- source: t/subquery_bugs.test:1655
UPDATE t1, t2
  SET t1.c = 0
  WHERE t1.c <> (
    SELECT
      t3.c
    FROM
      t3
      JOIN t3 AS t3_b ON t3_b.a > t3.a
    WHERE t3.b <= t3.b XOR t2.pk = 3
  );
--#
-- source: t/subquery_bugs.test:1672
CREATE TABLE t1 ( a BLOB );
--#
-- source: t/subquery_bugs.test:1693
SELECT * FROM (
  SELECT a, JSON_ARRAYAGG(a) OVER () AS b FROM t1
) AS d1
WHERE (a,b) IN (
  SELECT a, JSON_ARRAYAGG(a) OVER () AS b FROM t1
);
--#
-- source: t/subquery_bugs.test:1707
CREATE TABLE t1 ( a VARCHAR(1) );
--#
-- source: t/subquery_bugs.test:1708
INSERT INTO t1 VALUES ('0');
--#
-- source: t/subquery_bugs.test:1712
SELECT 1
FROM t1
WHERE a NOT IN (
  SELECT 1
  FROM
    t1 AS t2
    LEFT JOIN t1 AS t3 ON (t2.a = t3.a OR 0 IN ( SELECT REGEXP_LIKE(a, '') FROM t1 ))
);
--#
-- source: t/subquery_bugs.test:1725
CREATE TABLE t1(c0 int);
--#
-- source: t/subquery_bugs.test:1726
INSERT INTO t1 VALUES(NULL), (1), (NULL), (2), (NULL), (3);
--#
-- source: t/subquery_bugs.test:1730
SELECT t1.c0 AS ref0
FROM t1
WHERE t1.c0 IN (SELECT t2.c0 AS ref1
                FROM t1 as t2
                WHERE t2.c0 NOT IN (SELECT t3.c0 AS ref2
                                    FROM t1 as t3
                                    WHERE t3.c0
                                   )
                      = t2.c0
               );
--#
-- source: t/subquery_bugs.test:1748
CREATE TABLE t0 (
  c0 INTEGER
);
--#
-- source: t/subquery_bugs.test:1752
INSERT INTO t0 VALUES
 (321108437), (-64596961), (329053785), (1983), (NULL), (NULL),
 (1936), (-543970881), (NULL), (NULL), (-1945919442), (NULL), (1230052719);
--#
-- source: t/subquery_bugs.test:1759
SELECT t0.c0
FROM t0
WHERE t0.c0 NOT IN (SELECT t0.c0 AS ref1
                    FROM t0
                    WHERE t0.c0 IN (SELECT t0.c0
                                    FROM t0
                                    WHERE t0.c0 NOT IN (SELECT t0.c0 AS ref3
                                                        FROM t0
                                                       )
                                          = t0.c0
                                   )
                   );
--#
-- source: t/subquery_bugs.test:1780
INSERT INTO t1 VALUES(1, NULL);
--#
-- source: t/subquery_bugs.test:1782
CREATE TABLE t2(c INTEGER, d INTEGER);
--#
-- source: t/subquery_bugs.test:1783
INSERT INTO t2 VALUES(2, 2);
--#
-- source: t/subquery_bugs.test:1789
prepare ps FROM "
SELECT a FROM t1 WHERE b =ALL (SELECT d FROM t2 WHERE c = ?)";
--#
-- source: t/subquery_bugs.test:1791
SET @v = 1;
--#
-- source: t/subquery_bugs.test:1792
execute ps using @v;
--#
-- source: t/subquery_bugs.test:1796
deallocate prepare ps;
--#
-- source: t/subquery_bugs.test:1804
CREATE TABLE vt1 (c1 INT);
--#
-- source: t/subquery_bugs.test:1805
CREATE TABLE vt2 (c1 INT);
--#
-- source: t/subquery_bugs.test:1807
CREATE TABLE vt3 (c1 INT NOT NULL AUTO_INCREMENT, c2 INT,
                  c3 INT, c4 INT, c5 INT, PRIMARY KEY (c1));
--#
-- source: t/subquery_bugs.test:1809
INSERT INTO vt3 (c2,c3) VALUES (1,1);
--#
-- source: t/subquery_bugs.test:1811
CREATE TABLE vt4 (c1 INT);
--#
-- source: t/subquery_bugs.test:1812
INSERT INTO vt4 (c1) VALUES (1);
--#
-- source: t/subquery_bugs.test:1814
CREATE VIEW v1 AS
SELECT vt3.c2 AS vc1, vt3.c3 AS vc2, vt4.c1 AS vc3
 FROM (((vt3 LEFT JOIN vt1 ON vt1.c1 = vt3.c5)
         LEFT JOIN vt2 ON vt3.c4= vt2.c1) JOIN vt4);
--#
-- source: t/subquery_bugs.test:1819
CREATE TABLE t1 (c1 INT, c2 CHAR(2));
--#
-- source: t/subquery_bugs.test:1820
INSERT INTO t1 VALUES (1, '01');
--#
-- source: t/subquery_bugs.test:1822
CREATE TABLE t2 (c2 INT, c3 INT);
--#
-- source: t/subquery_bugs.test:1823
INSERT INTO t2 VALUES (1, null);
--#
-- source: t/subquery_bugs.test:1826
SELECT *
FROM v1
WHERE (v1.vc3 IN (SELECT c1 FROM t1 WHERE c2='01'))
       AND (null IS null OR v1.vc1 IN (SELECT c2 FROM t2 WHERE c3=null))
       AND (null IS null OR v1.vc2 IN (null));
--#
-- source: t/subquery_bugs.test:1836
SET optimizer_switch="derived_merge=on";
--#
-- source: t/subquery_bugs.test:1839
SELECT *
FROM v1
WHERE (vc3 IN (SELECT c1 FROM t1 WHERE c2='01'))
       AND (null IS null OR v1.vc1 IN (SELECT c2 FROM t2 WHERE c3=null));
--#
-- source: t/subquery_bugs.test:1845
DROP TABLE vt1, vt2, vt3, vt4, t1, t2;
--#
-- source: t/subquery_bugs.test:1851
CREATE TABLE ot (c0 BIGINT NOT NULL, c1 VARCHAR(5));
--#
-- source: t/subquery_bugs.test:1852
INSERT INTO ot VALUES (1, 'A'), (2, 'B'), (3, 'C'), (4, 'C');
--#
-- source: t/subquery_bugs.test:1854
CREATE TABLE it1 (c0 INT NOT NULL, c1 BIGINT NOT NULL);
--#
-- source: t/subquery_bugs.test:1855
INSERT INTO it1 VALUES (1, 3), (2, 2);
--#
-- source: t/subquery_bugs.test:1857
CREATE TABLE it2 (c0 BIGINT NOT NULL, c1 VARCHAR(5));
--#
-- source: t/subquery_bugs.test:1858
INSERT INTO it2 VALUES (1, 'A'), (2, 'B'), (3, 'C'), (4, 'C');
--#
-- source: t/subquery_bugs.test:1860
ANALYZE TABLE ot, it1, it2;
--#
-- source: t/subquery_bugs.test:1865
SET optimizer_switch = "derived_merge=off,firstmatch=off";
--#
-- source: t/subquery_bugs.test:1869
DROP TABLE ot, it1, it2;
--#
-- source: t/subquery_bugs.test:1873
CREATE TABLE t (c INTEGER);
--#
-- source: t/subquery_bugs.test:1875
SELECT c
FROM t
WHERE ((SELECT c FROM t), 0) IN (SELECT 1, 2 UNION SELECT 3, 4) AND FALSE;
--#
-- source: t/subquery_bugs.test:1892
CREATE TABLE t3 (a INT, KEY (a));
--#
-- source: t/subquery_bugs.test:1899
EXPLAIN FORMAT=TREE SELECT 1 FROM t1 WHERE a IN
(SELECT COUNT(*) FROM t2 LEFT JOIN t3
 ON t3.a IN (SELECT t2_a.a FROM t2 AS t2_a, t2 AS t2_b)
 WHERE t2.a = 0);
--#
-- source: t/subquery_bugs.test:1913
SELECT *
FROM (SELECT (SELECT SUM(t1.f1) FROM t1) AS subq
      FROM t1 AS t2
      WHERE t2.f1 IN (SELECT 1 FROM t1)
      ORDER BY t2.f2, subq) AS dt;
--#
-- source: t/subquery_bugs.test:1923
CREATE TABLE t (f integer);
--#
-- source: t/subquery_bugs.test:1927
SELECT 1
FROM t AS t1 JOIN
       (SELECT v.*
        FROM v
       ) AS t2
     ON t1.f = t2.f
WHERE FALSE AND (t2.f, t2.f) IN (SELECT 1, 2);
--#
-- source: t/subquery_bugs.test:1939
SELECT t2.f
FROM t AS t1 JOIN (SELECT *
                   FROM (SELECT (SELECT f = 1 AS f FROM t) AS f
                    FROM t
                   ) AS t2
             ) AS t2
     ON t1.f = t2.f
WHERE FALSE AND (t2.f,t2.f) IN (SELECT 4,3);
--#
-- source: t/subquery_bugs.test:1957
SELECT(SELECT SIN(a.c7)),c7;
--#
-- source: t/subquery_bugs.test:1970
SELECT 1 WHERE 7 IN
(SELECT COUNT(*) FROM t AS t1, t AS t2 WHERE t1.x = t2.x AND t1.x < t2.x);
--#
-- source: t/subquery_bugs.test:1980
SELECT NULL IN (SELECT (a IN (SELECT a FROM t)) FROM t);
--#
-- source: t/subquery_bugs.test:1987
SET @old_opt_switch=@@optimizer_switch;
--#
-- source: t/subquery_bugs.test:1989
SET optimizer_switch='batched_key_access=on,mrr_cost_based=off';
--#
-- source: t/subquery_bugs.test:1994
CREATE TABLE t1 (a INT, KEY(a), b INT, c INT);
--#
-- source: t/subquery_bugs.test:1995
INSERT INTO t1 SELECT k, k, k FROM (SELECT x1.n+x2.n*10 k FROM num x1, num x2) d1;
--#
-- source: t/subquery_bugs.test:2000
EXPLAIN FORMAT=TREE SELECT 1 FROM t1 x0 WHERE x0.c IN
  (SELECT MAX(x2.c) FROM t1 x1 JOIN t1 x2 ON x1.b=x2.a);
--#
-- source: t/subquery_bugs.test:2003
DROP TABLE num, t1;
--#
-- source: t/subquery_bugs.test:2005
SET @@optimizer_switch=@old_opt_switch;
--#
-- source: t/subquery_bugs.test:2011
CREATE TABLE t(id INT, id2 INT, PRIMARY KEY (id));
--#
-- source: t/subquery_bugs.test:2012
INSERT INTO t VALUES (1, 1), (2, 2), (3, 1), (4, 2);
--#
-- source: t/subquery_bugs.test:2015
SELECT * FROM t t1 WHERE EXISTS
  (SELECT t2.id FROM t t2 WHERE
    t1.id = (SELECT id2 FROM t t3 WHERE t2.id = t3.id));
--#
-- source: t/subquery_bugs.test:2026
CREATE TABLE t(i INT, KEY (i));
--#
-- source: t/subquery_bugs.test:2027
INSERT INTO t VALUES (1), (2), (3), (4), (5), (6), (7), (8), (9), (10);
--#
-- source: t/subquery_bugs.test:2037
CREATE TABLE t1 (
  a int DEFAULT NULL,
  b int DEFAULT NULL
);
--#
-- source: t/subquery_bugs.test:2041
CREATE TABLE t2 (
  id int DEFAULT NULL
);
--#
-- source: t/subquery_bugs.test:2044
CREATE TABLE t3 (
  a int DEFAULT NULL
);
--#
-- source: t/subquery_bugs.test:2049
SELECT ref_0.b AS c0
from t1 AS ref_0
WHERE EXISTS (SELECT ref_0.b AS c10
              FROM (SELECT (SELECT ref_2.a AS c0
                            FROM (SELECT ref_4.id AS c0, ref_0.a AS c1
                                  FROM t2 AS ref_4
                                 ) AS subq_0
                           ) AS c0,
                           ref_0.a AS c2
                    FROM t3 AS ref_2
                   ) AS subq_1
             );
--#
-- source: t/subquery_bugs.test:2083
CREATE TABLE t (c integer);
--#
-- source: t/subquery_bugs.test:2086
SELECT (SELECT t.c FROM t) AS f FROM t
UNION ALL
SELECT 1 FROM t;
--#
-- source: t/subquery_bugs.test:2091
SELECT c IN (SELECT t.c FROM t) AS f FROM t
UNION ALL
SELECT 1 FROM t;
--#
-- source: t/subquery_bugs.test:2101
SELECT EXISTS (SELECT t.c FROM t) AS f FROM t
UNION ALL
SELECT 1 FROM t;
--#
-- source: t/subquery_bugs.test:2123
CREATE VIEW v1 AS SELECT abs(t1.id) AS id FROM t1 LEFT JOIN t2 ON t1.id = t2.id;
--#
-- source: t/subquery_bugs.test:2126
SET optimizer_switch='loosescan=off,firstmatch=off,duplicateweedout=off';
--#
-- source: t/subquery_bugs.test:2129
EXPLAIN FORMAT=tree SELECT   * FROM v1 WHERE v1.id IN (SELECT id FROM v1);
--#
-- source: t/subquery_bugs.test:2132
SELECT   * FROM v1 WHERE v1.id IN (SELECT id FROM v1);
--#
-- source: t/subquery_bugs.test:2142
CREATE TABLE t1 (
  ts TIMESTAMP NULL DEFAULT NULL,
  d DATE DEFAULT NULL,
  ci INTEGER DEFAULT NULL
);
--#
-- source: t/subquery_bugs.test:2148
INSERT INTO t1 VALUES
 ('2035-08-01 19:12:49','2020-09-22',1905736480),
 (NULL,'1999-02-24',-1120406052),
 (NULL,NULL,-1862594690),
 ('2003-07-25 23:36:54','2020-08-30',49161172),
 ('1983-11-25 00:34:21','2016-07-17',-1532910952),
 ('1979-07-13 00:04:42','1987-07-06',513244056);
--#
-- source: t/subquery_bugs.test:2156
SELECT (SELECT MIN(innr.ts)
        FROM t1 AS innr
        WHERE innr.ci < outr.d) AS field1
FROM t1 AS outr
ORDER BY WEEK(field1, 3);
--#
-- source: t/subquery_exists.test:33
SELECT 1 FROM dual
WHERE EXISTS (SELECT * FROM t1 AS it);
--#
-- source: t/subquery_exists.test:39
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT 1 FROM dual);
--#
-- source: t/subquery_exists.test:45
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT 1 FROM dual WHERE FALSE);
--#
-- source: t/subquery_exists.test:51
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it);
--#
-- source: t/subquery_exists.test:58
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.pk = 1);
--#
-- source: t/subquery_exists.test:64
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.uk = 1);
--#
-- source: t/subquery_exists.test:70
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.ukn = 1);
--#
-- source: t/subquery_exists.test:76
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.ik = 1);
--#
-- source: t/subquery_exists.test:82
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.d = 1);
--#
-- source: t/subquery_exists.test:88
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.pk = ot.pk);
--#
-- source: t/subquery_exists.test:94
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.uk = ot.uk);
--#
-- source: t/subquery_exists.test:100
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.ukn = ot.ukn);
--#
-- source: t/subquery_exists.test:106
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.ik = ot.ik);
--#
-- source: t/subquery_exists.test:112
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.d = ot.d);
--#
-- source: t/subquery_exists.test:118
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.pk > ot.pk);
--#
-- source: t/subquery_exists.test:124
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.uk > ot.uk);
--#
-- source: t/subquery_exists.test:130
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.ukn > ot.ukn);
--#
-- source: t/subquery_exists.test:136
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.ik > ot.ik);
--#
-- source: t/subquery_exists.test:142
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.d > ot.d);
--#
-- source: t/subquery_exists.test:148
SELECT * FROM t2 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.ik = ot.pk);
--#
-- source: t/subquery_exists.test:154
SELECT * FROM t2 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.pk = ot.pk);
--#
-- source: t/subquery_exists.test:160
SELECT * FROM t2 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.uk = ot.pk);
--#
-- source: t/subquery_exists.test:166
SELECT * FROM t2 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.ukn = ot.pk);
--#
-- source: t/subquery_exists.test:172
SELECT * FROM t2 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it WHERE it.d = ot.pk);
--#
-- source: t/subquery_exists.test:178
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT * FROM t2 AS it WHERE ot.d = it.pk - 1);
--#
-- source: t/subquery_exists.test:186
SELECT * FROM t1 AS ot
WHERE EXISTS (SELECT * FROM t1 AS it1 JOIN t2 AS it2 ON it1.pk > it2.pk
              WHERE ot.d = it2.pk);
--#
-- source: t/subquery_exists.test:200
SELECT * FROM t1 WHERE EXISTS (SELECT * FROM t1 WHERE 127 = 55);
--#
-- source: t/subquery_exists.test:206
SELECT * FROM t1
WHERE EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1);
--#
-- source: t/subquery_exists.test:242
SELECT * FROM t1
WHERE EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1) AND
      EXISTS (SELECT * FROM t1);
--#
-- source: t/subquery_hypergraph.test:13
EXPLAIN FORMAT=TREE SELECT * FROM t WHERE (SELECT x FROM t);
--#
-- source: t/subquery_hypergraph.test:16
SELECT * FROM t WHERE (SELECT x FROM t);
--#
-- source: t/subquery_mat.test:5
set optimizer_switch='materialization=on';
--#
-- source: t/subquery_mat_mixed_types.test:6
CREATE TABLE t2 (c1 BIGINT, KEY(c1));
--#
-- source: t/subquery_mat_mixed_types.test:7
CREATE TABLE t3 (c1 DECIMAL(10,2), KEY(c1));
--#
-- source: t/subquery_mat_mixed_types.test:8
CREATE TABLE t4 (c1 FLOAT, KEY(c1));
--#
-- source: t/subquery_mat_mixed_types.test:9
CREATE TABLE t5 (c1 DOUBLE, KEY(c1));
--#
-- source: t/subquery_mat_mixed_types.test:10
CREATE TABLE t6 (c1 CHAR(60), KEY(c1));
--#
-- source: t/subquery_mat_mixed_types.test:11
CREATE TABLE t7 (c1 VARCHAR(60), KEY(c1));
--#
-- source: t/subquery_mat_mixed_types.test:12
CREATE TABLE t8 (c1 TIME, KEY(c1));
--#
-- source: t/subquery_mat_mixed_types.test:13
CREATE TABLE t9 (c1 TIMESTAMP, KEY(c1));
--#
-- source: t/subquery_mat_mixed_types.test:14
CREATE TABLE t10 (c1 DATE, KEY(c1));
--#
-- source: t/subquery_mat_mixed_types.test:15
CREATE TABLE t11 (c1 DATETIME, KEY(c1));
--#
-- source: t/subquery_mat_mixed_types.test:16
CREATE TABLE t12 (c1 CHAR(10) CHARACTER SET UTF16, KEY(c1));
--#
-- source: t/subquery_mat_mixed_types.test:17
CREATE TABLE t13 (c1 BIGINT UNSIGNED, KEY(c1));
--#
-- source: t/subquery_mat_mixed_types.test:19
INSERT INTO t1 VALUES (19910113), (20010514), (19930513), (19970416), (19960416),
                      (19950414);
--#
-- source: t/subquery_mat_mixed_types.test:21
INSERT INTO t2 VALUES (19930513), (19990419), (19950414), (-1), (-19950414);
--#
-- source: t/subquery_mat_mixed_types.test:22
INSERT INTO t3 VALUES (19930513.3), (19990519), (19950414.0), (19950414.1);
--#
-- source: t/subquery_mat_mixed_types.test:23
INSERT INTO t4 VALUES (19930513.3), (19990419.2), (19950414e0), (19950414.1e0);
--#
-- source: t/subquery_mat_mixed_types.test:24
INSERT INTO t5 VALUES (19930513.3), (19990419.2), (19950414e0), (19950414.1e0);
--#
-- source: t/subquery_mat_mixed_types.test:25
INSERT INTO t6 VALUES ('19910111'), ('20010513'), ('19930513'), ('19950414'),
                      ('19950414.1');
--#
-- source: t/subquery_mat_mixed_types.test:27
INSERT INTO t7 VALUES ('19910111'), ('20010513'), ('19930513'), ('19950414'),
                      ('19950414.1');
--#
-- source: t/subquery_mat_mixed_types.test:30
INSERT INTO t8 VALUES ('10:22:33'), ('12:34:56'), ('33:22:33');
--#
-- source: t/subquery_mat_mixed_types.test:31
INSERT INTO t9 VALUES (20150413102233), (19990102123456);
--#
-- source: t/subquery_mat_mixed_types.test:32
INSERT INTO t10 VALUES ('1998-01-01'), ('2015-04-13');
--#
-- source: t/subquery_mat_mixed_types.test:33
INSERT INTO t11 VALUES ('1999-08-14 01:00:00'), ('2015-04-13 10:22:33'),
('2015-04-14 09:22:33');
--#
-- source: t/subquery_mat_mixed_types.test:35
INSERT INTO t12 VALUES ('19910111'), ('19930513'), ('20010513'), ('19950414')
, ('19950414.1');
--#
-- source: t/subquery_mat_mixed_types.test:37
INSERT INTO t13 VALUES (19950414),(18446744073709551615);
--#
-- source: t/subquery_mat_mixed_types.test:39
ANALYZE TABLE t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13;
--#
-- source: t/subquery_mat_mixed_types.test:42
set optimizer_switch='semijoin=off,materialization=on,subquery_materialization_cost_based=off';
--#
-- source: t/subquery_mat_mixed_types.test:54
set optimizer_switch='semijoin=on,firstmatch=off,loosescan=off,duplicateweedout=off,materialization=on,subquery_materialization_cost_based=off';
--#
-- source: t/subquery_mat_mixed_types.test:60
SET TIMESTAMP=UNIX_TIMESTAMP(20150413000000);
--#
-- source: t/subquery_mat_mixed_types.test:111
DELETE FROM t11 WHERE c1='2015-04-14 09:22:33';
--#
-- source: t/subquery_mat_mixed_types.test:112
ANALYZE TABLE t11;
--#
-- source: t/subquery_mat_mixed_types.test:122
INSERT INTO t11 SET c1='2015-04-14 09:22:33';
--#
-- source: t/subquery_mat_mixed_types.test:134
SET TIMESTAMP=UNIX_TIMESTAMP(20140413000000);
--#
-- source: t/subquery_mat_mixed_types.test:166
DROP TABLE t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:6
SET optimizer_switch = 'subquery_to_derived=on';
--#
-- source: t/subquery_scalar_to_derived_correlated.test:9
INSERT INTO t1 VALUES(1), (2), (3), (4);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:10
INSERT INTO t2 VALUES(1), (2);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:11
CREATE TABLE t0 AS SELECT *FROM t1;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:13
INSERT INTO t3 VALUES(1, 3), (2, 3);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:15
ANALYZE TABLE t1, t2, t0, t3;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:23
SELECT * FROM t1 WHERE(SELECT a FROM t2 WHERE t2.a = t1.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:30
SELECT * FROM t1 WHERE(SELECT -a FROM t2 WHERE -t2.a = -t1.a) < 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:38
SELECT * FROM t1 WHERE(SELECT b FROM t3 WHERE t3.a = t1.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:44
SELECT * FROM t1 WHERE(SELECT ABS(a) FROM t2 WHERE t2.a = t1.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:51
SELECT * FROM t1 WHERE(SELECT a FROM t2 WHERE -t2.a = -t1.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:58
SELECT * FROM t1 WHERE(SELECT a FROM t2 WHERE -t2.a = -t1.a AND t2.a = t1.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:64
SELECT * FROM t1 WHERE(SELECT -t2.a FROM t2 WHERE -t2.a = -t1.a AND t2.a = t1.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:70
SELECT * FROM t1 WHERE(SELECT ABS(t2.a) FROM t2 WHERE -t2.a = -t1.a AND t2.a = t1.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:79
SELECT * FROM t1 WHERE(SELECT t1.a FROM t2 WHERE -t2.a = -t1.a AND t2.a = t1.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:86
SELECT * FROM t1 WHERE(SELECT t3.a FROM t3 WHERE t3.a + t3.b = t1.a ) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:92
SELECT * FROM t1 WHERE(SELECT ABS(t3.a) FROM t3 WHERE t3.a + t3.b = t1.a ) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:100
SELECT * FROM t1 WHERE(SELECT ABS(t3.a) FROM t3 WHERE t3.a + t3.b = t1.a AND t3.a = t1.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:107
SELECT * FROM t1 WHERE(SELECT ABS(t3.a) + ROUND(RAND()*10) FROM t3 WHERE t3.a + t3.b = t1.a AND t3.a = t1.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:113
SELECT * FROM t1 WHERE(SELECT v3.a FROM v3 WHERE v3.a = t1.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:119
SELECT * FROM t1 WHERE(SELECT v3.a FROM v3 WHERE v3.a + v3.b = t1.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:125
SELECT * FROM t1 WHERE(SELECT v3.a + v3.b FROM v3 WHERE v3.a + v3.b = t1.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:134
SELECT * FROM t2
WHERE(SELECT a FROM t3
      WHERE t3.a = t2.a AND
            t3.b = t2.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:145
SELECT * FROM t3
WHERE(SELECT a FROM t2
      WHERE t2.a > t3.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:152
SELECT * FROM t3
WHERE(SELECT a FROM t2
      WHERE t2.a != t3.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:161
INSERT INTO t2 VALUES(NULL),(NULL);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:162
INSERT INTO t3 VALUES(NULL, 3);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:164
SELECT * FROM t3
WHERE(SELECT a FROM t2
      WHERE t2.a <=> t3.a);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:170
DELETE FROM t2 WHERE a IS NULL;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:171
DELETE FROM t3 WHERE a IS NULL;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:177
SELECT a,
       (SELECT SUM(a) + t3.b FROM t2) FROM t3;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:187
SELECT a,
       (SELECT SUM(a) OVER w FROM t2 WINDOW w AS(ORDER BY t3.a) LIMIT 1)
FROM t3;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:195
SELECT a FROM t2
 WHERE(SELECT SUM(b) FROM t3 GROUP BY a, t2.a LIMIT 1) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:204
SELECT a FROM t2
WHERE (SELECT SUM(b) FROM t3 GROUP BY a HAVING SUM(b) > t2.a LIMIT 1) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:213
SELECT a,
       (SELECT t2.a FROM t2 ORDER BY t1.a LIMIT 1)
FROM t1;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:223
SELECT SUM(a),
       a, (SELECT MIN(a) FROM t2 WHERE a = COUNT(*))
FROM t1 GROUP BY a;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:233
SELECT SUM(a),
       a, (SELECT MIN(a) FROM t2 WHERE a = AVG(t1.a))
FROM t1 GROUP BY a;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:245
SELECT * FROM t1 WHERE (SELECT a FROM t2 WHERE t2.a = t1.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:247
SELECT * FROM t1 WHERE (SELECT a FROM t2 WHERE ABS(t2.a) = t1.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:255
SET optimizer_switch = 'subquery_to_derived=default';
--#
-- source: t/subquery_scalar_to_derived_correlated.test:269
SELECT * FROM t1 WHERE (SELECT COUNT(a) FROM t2 WHERE t2.a = t1.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:278
SELECT * FROM t1 WHERE (SELECT COUNT(a) FROM t3 WHERE t3.a = t1.a GROUP BY b) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:283
SELECT * FROM t1 WHERE (SELECT COUNT(a) FROM t3 WHERE ANY_VALUE(t3.a) = t1.a GROUP BY b) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:288
SELECT * FROM t1 WHERE (SELECT COUNT(a) FROM t3 WHERE ABS(t3.a) = t1.a GROUP BY b) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:293
SELECT * FROM t1 WHERE (SELECT COUNT(a) FROM t3 WHERE ABS(ANY_VALUE(t3.a)) = t1.a GROUP BY b) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:302
create table p(p_pkey int primary key);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:303
create table l(l_pkey int,
               l_quantity int);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:306
insert into p values (10), (20), (30), (40);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:307
insert into l values (10, 100),
                     (10, 10),
                     (20, 200),
                     (10, 1);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:315
select * from l, p
where p_pkey = l_pkey and
      l_quantity < (select 0.9 * avg(l_quantity)
                    from l where l_pkey = p_pkey);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:324
DROP TABLE p, l;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:336
INSERT INTO t2 VALUES (1, 3), (2, 3);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:340
SELECT * FROM t1 WHERE (SELECT a FROM t2
                        WHERE t2.a = t1.a
                        GROUP BY a, b HAVING t2.a > 10) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:353
CREATE TABLE t2(a INT, b INT, c INT);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:355
INSERT INTO t2 VALUES (1, 3, 3), (2, 3, 3);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:359
SELECT * FROM t1 WHERE (SELECT a FROM t2 WHERE t2.b = t1.a and t2.c = t1.a GROUP BY b) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:361
SELECT * FROM t1 WHERE (SELECT ABS(a) FROM t2 WHERE ABS(t2.b) = t1.a and ABS(t2.c) = t1.a GROUP BY b) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:372
DELETE FROM t2 WHERE a = 2;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:378
SELECT * FROM t1 WHERE (SELECT a FROM t2 WHERE t2.b = t1.a and t2.c = t1.a HAVING sum(c) > 0) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:384
SELECT * FROM t1 WHERE (SELECT b FROM t2 WHERE t2.b = t1.a AND t2.c = t1.a GROUP BY b) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:390
SELECT * FROM t1 WHERE (SELECT ABS(b) FROM t2 WHERE ABS(t2.b) = t1.a AND t2.c + 1 = t1.a + 1 GROUP BY b) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:395
SET optimizer_switch = 'subquery_to_derived=off';
--#
-- source: t/subquery_scalar_to_derived_correlated.test:401
SELECT * FROM t1 WHERE (SELECT ABS(b) FROM t2 WHERE ABS(t2.b) = t1.a AND ANY_VALUE(t2.c) + 1 = t1.a + 1 GROUP BY b) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:407
SELECT * FROM t1 WHERE (SELECT abs(a-b) FROM t2 WHERE ABS(a-b) = t1.a AND t2.c + 1 = t1.a + 1 GROUP BY a+b) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:424
INSERT INTO t3 VALUES (1, 3), (2, 3), (1, 4);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:425
ANALYZE TABLE t1, t3;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:433
SELECT * FROM t1 WHERE (SELECT a FROM t3 WHERE t3.a = t1.a GROUP BY a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:446
CREATE TABLE t4 (a INT NOT NULL, b INT NOT NULL);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:447
INSERT INTO t2 VALUES (1, 7), (2, 7), (2,10);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:448
INSERT INTO t4 VALUES (4, 8), (3, 8), (5, 9), (12, 7), (1, 7),
                      (10, 9), (9, 6), (7, 6), (3, 9), (1, 10);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:450
ANALYZE TABLE t2, t4;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:452
SELECT b, MAX(a) AS ma FROM t4
GROUP BY b HAVING ma < (SELECT MAX(t2.a) FROM t2 WHERE t2.b=t4.b);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:458
DROP TABLE t2, t4;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:468
INSERT INTO t1 (a) VALUES (1), (2);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:469
INSERT INTO t2 (a,b) VALUES (1,2), (2,3);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:470
INSERT INTO t3 (c) VALUES (1), (2);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:474
SELECT (SELECT t1.a FROM t1, t2 WHERE t1.a = t2.b AND t2.a = t3.c ORDER BY t1.a) FROM t3;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:485
CREATE TABLE t2 SELECT DISTINCT * FROM t1;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:492
SELECT t1.a, SUM(t1.b)
FROM t1
WHERE t1.a = (SELECT t2.a
              FROM t2
              WHERE t2.a > (SELECT t1.b FROM DUAL) AND t1.a=t2.a)
GROUP BY t1.a ORDER BY t1.a LIMIT 30;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:504
SELECT t1.a, SUM(t1.b)
FROM t1
WHERE t1.a = (SELECT t2.a
              FROM t2
              WHERE t2.a > (SELECT SUM(t1.b) FROM DUAL) AND t1.a=t2.a)
GROUP BY t1.a ORDER BY t1.a LIMIT 30;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:521
SELECT t1.a, SUM(t1.b)
FROM t1
WHERE t1.a = (SELECT SUM(t2.b)
              FROM t2
              WHERE t2.a > 4 ORDER BY t1.b)
GROUP BY t1.a ORDER BY t1.a LIMIT 30;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:535
CREATE TABLE t1 (
  id INTEGER NOT NULL ,
  contract_id INTEGER DEFAULT NULL,
  datestamp DATETIME DEFAULT NULL,
  PRIMARY KEY (id),
  KEY contract_id (contract_id),
  KEY idx_datestamp (datestamp)
);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:544
INSERT INTO t1 VALUES
       (1,2,'2006-09-18 09:07:53'), (2,3,'2006-09-18 09:07:53'),
       (3,4,'2006-09-18 09:07:53'), (4,10,'2006-09-18 09:07:53'),
       (5,7,'2006-09-18 09:07:53'), (6,5,'2006-09-18 09:07:53'),
       (7,9,'2006-09-18 09:07:53'), (8,10,'2006-09-18 09:07:53'),
       (9,10,'2006-09-18 09:07:53'), (10,6,'2014-09-18 09:07:53');
--#
-- source: t/subquery_scalar_to_derived_correlated.test:551
CREATE TABLE t2 (id INTEGER NOT NULL, PRIMARY KEY (id));
--#
-- source: t/subquery_scalar_to_derived_correlated.test:557
SELECT (SELECT datestamp
        FROM t1
        WHERE contract_id = t2.id
        ORDER BY datestamp ASC
        LIMIT 1)
FROM t2;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:571
SELECT (SELECT datestamp
        FROM t1
        WHERE contract_id = t2.id
        ORDER BY datestamp ASC
        LIMIT 1 OFFSET 1)
FROM t2;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:591
CREATE TABLE t1(a INT, b INT DEFAULT 0);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:592
INSERT INTO t1(a) VALUES (1), (2);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:596
EXPLAIN
SELECT (SELECT dt.a
        FROM   (SELECT 1 AS a, t2.a AS b
                FROM t2
                HAVING t1.a) dt     
        WHERE dt.b=t1.a) AS subq    
FROM t1;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:610
CREATE TABLE t_a (a INT, b INT);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:611
INSERT INTO t_a VALUES (4, 40), (1, 10), (2, 20), (2, 20), (3, 30);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:612
CREATE TABLE t_b SELECT DISTINCT a FROM t_a;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:613
ANALYZE TABLE t_a, t_b;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:615
EXPLAIN
SELECT (SELECT SUM(t_b.a) OVER ()
        FROM t_b
        WHERE t_b.a = t_a.a) aa,
       b
FROM t_a
GROUP BY aa, b;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:623
DROP TABLE t_a, t_b;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:636
SELECT t1.id, ( SELECT COUNT(t.id)
                FROM t2 AS t
                WHERE t.id = t1.id ) AS c FROM t1;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:645
SELECT t1.id, ( SELECT COUNT(t.id)+2
                FROM t2 AS t
                WHERE t.id = t1.id ) AS c FROM t1;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:658
EXPLAIN
SELECT COUNT(*)
FROM t1 a JOIN
     t1 outr
     ON a.a = (SELECT COUNT(*) FROM t1 inr WHERE inr.a = outr.a);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:678
SELECT (SELECT COUNT(t2.f1) FROM (t2) WHERE t2.f2 <> table1.f1
 AND t2.f2 != table1.f1) AS dt FROM (SELECT * FROM t1 ) AS table1;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:692
CREATE ALGORITHM=MERGE VIEW view_merge AS
SELECT (SELECT MAX(t1.f1) AS dt_f1 FROM (t1)
        WHERE t1.f2 > table1.f2 OR t1.f2 != 2)
  FROM (SELECT * FROM t1)  AS table1 ;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:697
SELECT * FROM view_merge;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:700
DROP VIEW view_merge;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:707
CREATE TABLE t1 (f1 INTEGER, f2 INTEGER, f3 INTEGER,
                 PRIMARY KEY(f1), KEY(f2));
--#
-- source: t/subquery_scalar_to_derived_correlated.test:710
SELECT f1, (SELECT SUM(t2.f2) FROM (t1 as t2)
            WHERE t2.f3 = t1.f3 AND t2.f1 < t1.f1) AS dt
  FROM t1 WHERE f2 =3 GROUP BY f1;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:721
CREATE TABLE t1 (f1 INTEGER, f2 VARCHAR(1), f3 VARCHAR(1), PRIMARY KEY(f1));
--#
-- source: t/subquery_scalar_to_derived_correlated.test:723
SELECT (SELECT MIN(t1.f1) FROM t1
        WHERE t1.f3 > t2.f3 OR t1.f3 = t2.f3)
FROM (( SELECT * FROM t1) AS t2 RIGHT JOIN t1 ON 1);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:736
INSERT INTO t2 VALUES(1, 3), (2, 3);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:737
SELECT * FROM v1 WHERE(SELECT b FROM v2 WHERE v2.a = v1.a) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:746
CREATE TABLE t1 (f1 INTEGER, f2 INTEGER, f3 INTEGER,
                 f4 VARCHAR(1), PRIMARY KEY(f1));
--#
-- source: t/subquery_scalar_to_derived_correlated.test:752
(SELECT COUNT(dt1.f2) FROM (t1 AS dt1) WHERE dt1.f3 = v1.f1 )
 FROM ( v1 RIGHT OUTER JOIN( t1 AS t2 STRAIGHT_JOIN t1 AS t3 ON 1) ON 1);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:771
CREATE TABLE t1 (f1 INTEGER , f2 INTEGER);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:775
SELECT   *
FROM t1 WHERE ( SELECT COUNT(dt.f1) FROM t1 AS dt WHERE dt.f2 > t1.f2);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:787
CREATE TABLE t1 (f1 INTEGER, f2 VARCHAR(1) , f3 VARCHAR(1), PRIMARY KEY(f1));
--#
-- source: t/subquery_scalar_to_derived_correlated.test:792
SELECT  
  (SELECT MAX(dt.f1) AS max FROM t1 AS dt
   WHERE dt.f2 = dt1.f2 AND dt.f3 > 'h' ) AS field1
 FROM (t1 AS dt1, t1 AS dt2) GROUP BY field1;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:810
CREATE TABLE t1 (f1 INTEGER, f2 INTEGER, f3 VARCHAR(1), PRIMARY KEY(f1));
--#
-- source: t/subquery_scalar_to_derived_correlated.test:815
(SELECT SUM(dt2.f2) FROM (t1 AS dt1 STRAIGHT_JOIN t1  AS dt2 ON 1)
 WHERE dt1.f3 = table1.f3) AS field1,
 MAX(table2.f2) AS field4
 FROM (view_t1 AS table1 RIGHT JOIN
 ((t1 AS table2 JOIN t1 AS table3 ON (table3 .f1 = table2.f2))) ON 1)
 WHERE table1 . f3 != 'x' ;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:831
DROP view view_t1;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:838
CREATE TABLE t1 ( f1 INTEGER, f2 INTEGER, f3 INTEGER, f4 INTEGER);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:841
SELECT f1 FROM t1 AS table1
 WHERE f2 <> (SELECT f1 FROM t1 WHERE table1.f3 = (SELECT f4 FROM t1));
--#
-- source: t/subquery_scalar_to_derived_correlated.test:849
INSERT INTO t1 VALUES (-1, 0, -1, -1);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:850
INSERT INTO t1 VALUES (1, 0, 1, 1);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:868
INSERT INTO t2 VALUES(1,4),(2,3);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:884
CREATE TABLE t1 (f1 INTEGER NOT NULL, f2 INTEGER);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:902
EXPLAIN SELECT 1 FROM t1 WHERE ( SELECT DISTINCT b FROM t2 WHERE t1.a = t1.a );
--#
-- source: t/subquery_scalar_to_derived_correlated.test:903
SELECT 1 FROM t1 WHERE ( SELECT DISTINCT b FROM t2 WHERE t1.a = t1.a );
--#
-- source: t/subquery_scalar_to_derived_correlated.test:914
INSERT INTO t1 VALUES (1,1), (1,2), (1,3), (1,3);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:919
SELECT a
FROM t2 WHERE 1 = (SELECT t1.a FROM t1 WHERE t1.b = t2.a);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:944
CREATE TABLE t1(b BOOL);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:947
SELECT *
  FROM t1 AS alias1
  WHERE ( SELECT COUNT(t1.b)
          FROM t1
          WHERE EXISTS ( SELECT SUM( t1.b )
                         FROM t1
                         WHERE alias1.b
                       )
                AND alias1.b
         );
--#
-- source: t/subquery_scalar_to_derived_correlated.test:973
SELECT * FROM t1 WHERE (SELECT t2.a FROM t2 WHERE t2.a = t1.a AND t2.a = t1.a);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:984
insert into t2 values (2,1),(2,-1);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:988
SELECT * FROM t1 WHERE ( SELECT a FROM t2 WHERE t2.a = t1.a + ABS(t2.b) ) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:995
SELECT * FROM t1 WHERE ( SELECT a FROM t2 WHERE t2.a = t1.a + t2.b ) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1001
SELECT * FROM t1 WHERE ( SELECT a FROM t2 WHERE t2.a = t1.a + 3 ) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1006
SELECT * FROM t1 WHERE ( SELECT a FROM t2 WHERE t2.a = t1.a + t1.b ) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1014
CREATE TABLE employees(employee_id INT,
                       name VARCHAR(255),
                       salary DECIMAL(8,2),
                       department VARCHAR(255));
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1018
INSERT INTO employees
       VALUES (1, 'Bob', 250000, 'English'),
              (2, 'Charles', 250000, 'English'),
              (3, 'Kari', 250000, 'English'),
              (4, 'Per', 250000, 'ENGLISH'),
              (6, 'Ole', 300000, 'English'),
              (7, 'Heinrich', 250000, 'English'),
              (8, 'James', 250000, 'Math'),
              (9, 'Dag', 300000, 'MATHEMATICS'),
              (10, 'Norvald', 250000, 'Math'),
              (11, 'Edward', 250000, 'Math'),
              (12, 'Rose', 250000, 'MATH'),
              (13, 'Sally', 250000, 'MATH');
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1034
SELECT employee_id, name
   FROM employees oemp
  WHERE salary > (
        SELECT AVG(salary)
          FROM employees
         WHERE department = oemp.department);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1043
SELECT employee_id, name
   FROM employees oemp
  WHERE salary > (
        SELECT AVG(salary)
          FROM employees
         WHERE SUBSTRING(department,1,4) = SUBSTRING(oemp.department,1,4));
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1050
DROP TABLE employees;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1057
CREATE TABLE t1(x INT, y INT);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1060
EXPLAIN SELECT * FROM t1 WHERE (SELECT b FROM t2 WHERE RAND() = t2.a ) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1062
EXPLAIN SELECT * FROM t1 WHERE (SELECT b FROM t2 WHERE UUID() = t2.a ) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1064
EXPLAIN SELECT * FROM t1 WHERE (SELECT b FROM t2 WHERE UUID() + t1.x = t2.a ) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1074
INSERT INTO t3 VALUES (5,5), (6,6);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1113
SELECT ( SELECT COUNT(1) AS cnt
         FROM t2
         WHERE t2.a = t1.a
         HAVING cnt > 0 ) FROM t1;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1122
SELECT ( SELECT COUNT(1) AS cnt
         FROM t2
         WHERE t2.a = t1.a
         HAVING COUNT(1) > 0 ) FROM t1;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1131
INSERT INTO t2 VALUES (1), (2), (1), (2), (1), (2), (3);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1133
SELECT ( SELECT COUNT(1) AS cnt
         FROM t2
         WHERE t2.a = t1.a
         HAVING SUM(t2.a) + cnt > 4) AS cnt
FROM t1;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1150
SELECT COUNT(*)+(SELECT COUNT(*) FROM t1 WHERE t1.f1 = t2.f1) FROM t1 AS t2 GROUP BY f2;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1163
CREATE TABLE orders(o_orderkey INT PRIMARY KEY);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1164
CREATE TABLE lineitem(l_orderkey INT PRIMARY KEY,
                      l_shipdate DATE);
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1167
SELECT o.o_orderkey,
           ( SELECT l_shipdate FROM lineitem li
             WHERE li.l_orderkey = o.o_orderkey
             ORDER BY l_shipdate DESC LIMIT 1) AS msdt
FROM orders o
ORDER BY 1;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1177
DROP TABLE orders;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1178
DROP TABLE lineitem;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1189
SELECT * FROM t1 WHERE (SELECT a FROM t3 WHERE t3.a = t1.a ORDER BY a LIMIT @one) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1194
PREPARE p FROM 'EXPLAIN SELECT * FROM t1 WHERE (SELECT a FROM t3 WHERE t3.a = t1.a ORDER BY a LIMIT ?) > 0';
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1195
set @one = 1;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1196
EXECUTE p USING @one;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1201
SELECT * FROM t1 WHERE (SELECT a FROM t3 WHERE t3.a = t1.a ORDER BY b LIMIT 1) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1206
SELECT * FROM t1 WHERE (SELECT a FROM t3 WHERE t3.a = t1.a ORDER BY b LIMIT 2) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1211
SELECT * FROM t1 WHERE (SELECT COUNT(a) FROM t3 WHERE t3.a = t1.a GROUP BY b ORDER BY b LIMIT 1) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1216
SELECT * FROM t1 WHERE (SELECT a FROM t3 WHERE t3.a = t1.a ORDER BY a LIMIT 1 OFFSET 1) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1225
SELECT * FROM t1 WHERE (SELECT a FROM t3 WHERE t3.a = t1.a ORDER BY b, a LIMIT 1) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1230
SELECT * FROM t1 WHERE (SELECT a FROM t3 WHERE t3.a = t1.a ORDER BY a, b LIMIT 1) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1235
SELECT * FROM t1 WHERE (SELECT a FROM t3 WHERE t3.a = t1.a ORDER BY a LIMIT 1) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1242
SELECT * FROM t1 WHERE (SELECT b FROM t3 WHERE t3.a = t1.a ORDER BY b LIMIT 1) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1248
SELECT * FROM t1 WHERE (SELECT b FROM t3 WHERE t3.a = t1.a LIMIT 1) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1254
SELECT * FROM t1 WHERE (SELECT a FROM t3 WHERE t3.a = t1.a LIMIT 1) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1260
SELECT * FROM t1 WHERE (SELECT ABS(a) FROM t3 WHERE ABS(t3.a) = t1.a ORDER BY ABS(a) LIMIT 1) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1266
SELECT * FROM t1 WHERE (SELECT ABS(b) FROM t3 WHERE ABS(t3.a) = t1.a ORDER BY ABS(b) LIMIT 1) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1272
SELECT * FROM t1 WHERE (SELECT COUNT(a) FROM t3 WHERE t3.a = t1.a ORDER BY b LIMIT 1) > 0;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1278
SELECT t1.*, (SELECT a FROM t3 WHERE t3.a = t1.a ORDER BY a LIMIT 1) AS subquery from t1;
--#
-- source: t/subquery_scalar_to_derived_correlated.test:1283
SELECT t1.*, (SELECT b FROM t3 WHERE t3.a = t1.a ORDER BY b LIMIT 1) AS subquery from t1;
--#
-- source: t/subquery_sj_firstmatch.test:6
set optimizer_switch='semijoin=on,firstmatch=on';
--#
-- source: t/subquery_sj_firstmatch.test:19
set optimizer_switch='duplicateweedout=off';
--#
-- source: t/subquery_sj_firstmatch.test:38
SET @@default_storage_engine='innodb';
--#
-- source: t/subquery_sj_firstmatch.test:39
SET @@optimizer_switch='semijoin=on,materialization=off,firstmatch=on,loosescan=off,block_nested_loop=off,batched_key_access=off';
--#
-- source: t/subquery_sj_firstmatch.test:41
CREATE TABLE t0(a INTEGER);
--#
-- source: t/subquery_sj_firstmatch.test:47
INSERT INTO t2 VALUES(5), (8);
--#
-- source: t/subquery_sj_firstmatch.test:49
CREATE TABLE t6(a INTEGER);
--#
-- source: t/subquery_sj_firstmatch.test:50
INSERT INTO t6 VALUES(7), (1), (0), (5), (1), (4);
--#
-- source: t/subquery_sj_firstmatch.test:52
CREATE TABLE t8(a INTEGER);
--#
-- source: t/subquery_sj_firstmatch.test:53
INSERT INTO t8 VALUES(1), (3), (5), (7), (9), (7), (3), (1);
--#
-- source: t/subquery_sj_firstmatch.test:65
EXPLAIN
SELECT *
FROM t2 AS nt2
WHERE 1 IN (SELECT it1.a
            FROM t1 AS it1 JOIN t6 AS it3 ON it1.a=it3.a);
--#
-- source: t/subquery_sj_firstmatch.test:72
SELECT *
FROM t2 AS nt2
WHERE 1 IN (SELECT it1.a
            FROM t1 AS it1 JOIN t6 AS it3 ON it1.a=it3.a);
--#
-- source: t/subquery_sj_firstmatch.test:77
EXPLAIN
SELECT *
FROM t2 AS nt2, t8 AS nt4
WHERE 1 IN (SELECT it1.a
            FROM t1 AS it1 JOIN t6 AS it3 ON it1.a=it3.a);
--#
-- source: t/subquery_sj_firstmatch.test:84
SELECT *
FROM t2 AS nt2, t8 AS nt4
WHERE 1 IN (SELECT it1.a
            FROM t1 AS it1 JOIN t6 AS it3 ON it1.a=it3.a);
--#
-- source: t/subquery_sj_firstmatch.test:89
EXPLAIN
SELECT *
FROM t0 AS ot1, t2 AS nt3
WHERE ot1.a IN (SELECT it2.a
                FROM t1 AS it2 JOIN t8 AS it4 ON it2.a=it4.a);
--#
-- source: t/subquery_sj_firstmatch.test:95
SELECT *
FROM t0 as ot1, t2 AS nt3
WHERE ot1.a IN (SELECT it2.a
                FROM t1 AS it2 JOIN t8 AS it4 ON it2.a=it4.a);
--#
-- source: t/subquery_sj_firstmatch.test:100
DROP TABLE t0, t1, t2, t6, t8;
--#
-- source: t/subquery_sj_firstmatch.test:102
SET @@default_storage_engine=default;
--#
-- source: t/subquery_sj_firstmatch.test:103
SET @@optimizer_switch=default;
--#
-- source: t/subquery_sj_loosescan.test:7
set optimizer_switch='semijoin=on,loosescan=on';
--#
-- source: t/subquery_sj_mat.test:10
set optimizer_switch='semijoin=on,materialization=on';
--#
-- source: t/subselect.test:9
CALL mtr.add_suppression("file *  was not purged because it is the active log file.");
--#
-- source: t/subselect.test:20
create table t1(a int,b int,key(a),key(b));
--#
-- source: t/subselect.test:21
insert into t1(a,b) values (1,2),(2,1),(2,3),(3,4),(5,4),(5,5),
  (6,7),(7,4),(5,3);
--#
-- source: t/subselect.test:72
CREATE VIEW v1 (a) AS SELECT f1 IN (SELECT f1 FROM t1) FROM t1;
--#
-- source: t/subselect.test:84
SELECT * FROM (SELECT ST_EXTERIORRING(1)) AS t1, (SELECT 1) AS t2;
--#
-- source: t/subselect_debug.test:10
INSERT INTO t1 SELECT a.id FROM t1 a,t1 b,t1 c,t1 d;
--#
-- source: t/subselect_debug.test:12
SET @orig_debug = @@debug;
--#
-- source: t/subselect_debug.test:13
SET SESSION debug="d,subselect_exec_fail";
--#
-- source: t/subselect_debug.test:14
SELECT SUM(EXISTS(SELECT RAND() FROM t1)) FROM t1;
--#
-- source: t/subselect_debug.test:15
SELECT REVERSE(EXISTS(SELECT RAND() FROM t1));
--#
-- source: t/subselect_debug.test:16
SET SESSION debug=@orig_debug;
--#
-- source: t/subselect_debug.test:26
SELECT ((SELECT 1 FROM t1) IN (SELECT 1 FROM t1)) - (11111111111111111111);
--#
-- source: t/subselect_debug.test:43
SET DEBUG='+d,hash_semijoin_fail_in_setup';
--#
-- source: t/subselect_debug.test:47
SET DEBUG='-d,hash_semijoin_fail_in_setup';
--#
-- source: t/subselect_debug.test:59
SET optimizer_switch = 'firstmatch=off,materialization=off';
--#
-- source: t/subselect_debug.test:65
SET DEBUG='+d,create_duplicate_weedout_tmp_table_error';
--#
-- source: t/subselect_debug.test:69
SET DEBUG='-d,create_duplicate_weedout_tmp_table_error';
--#
-- source: t/subselect_debug.test:78
CREATE TABLE t1(
  id INT,
  pad VARCHAR(60),
  pad1 VARCHAR(513)
);
--#
-- source: t/subselect_debug.test:84
INSERT INTO t1 VALUES (1, REPEAT('a',59), REPEAT('a',512));
--#
-- source: t/subselect_debug.test:85
INSERT INTO t1 VALUES (2, REPEAT('a',59), REPEAT('a',512));
--#
-- source: t/subselect_debug.test:87
SET SESSION debug = '+d, simulate_temp_storage_engine_full';
--#
-- source: t/subselect_debug.test:88
SELECT COUNT(*), pad FROM t1 GROUP BY pad;
--#
-- source: t/subselect_debug.test:91
SELECT COUNT(*), pad1 FROM t1 GROUP BY pad1;
--#
-- source: t/subselect_debug.test:92
SET SESSION debug = '-d, simulate_temp_storage_engine_full';
--#
-- source: t/subselect_gis.test:12
create table t1(City VARCHAR(30),Location geometry);
--#
-- source: t/subselect_gis.test:13
insert into t1 values("Paris",ST_GeomFromText('POINT(2.33 48.87)'));
--#
-- source: t/subselect_gis.test:14
select City from t1 where (select
MBRintersects(ST_GeomFromText(ST_AsText(Location)),ST_GeomFromText('Polygon((2 50, 2.5
50, 2.5 47, 2 47, 2 50))'))=0);
--#
-- source: t/subselect_innodb.test:8
CREATE TABLE t1
(
FOLDERID VARCHAR(32)BINARY NOT NULL
, FOLDERNAME VARCHAR(255)BINARY NOT NULL
, CREATOR VARCHAR(255)BINARY
, CREATED TIMESTAMP NOT NULL
, DESCRIPTION VARCHAR(255)BINARY
, FOLDERTYPE INTEGER NOT NULL
, MODIFIED TIMESTAMP
, MODIFIER VARCHAR(255)BINARY
, FOLDERSIZE INTEGER NOT NULL
, PARENTID VARCHAR(32)BINARY
, REPID VARCHAR(32)BINARY
, ORIGINATOR INTEGER

, PRIMARY KEY ( FOLDERID )
) ENGINE=InnoDB;
--#
-- source: t/subselect_innodb.test:25
CREATE INDEX FFOLDERID_IDX ON t1 (FOLDERID);
--#
-- source: t/subselect_innodb.test:26
CREATE INDEX CMFLDRPARNT_IDX ON t1 (PARENTID);
--#
-- source: t/subselect_innodb.test:27
INSERT INTO t1 VALUES("0c9aab05b15048c59bc35c8461507deb", "System", "System", "2003-06-05 16:30:00", "The system content repository folder.", "3", "2003-06-05 16:30:00", "System", "0", NULL, "9c9aab05b15048c59bc35c8461507deb", "1");
--#
-- source: t/subselect_innodb.test:28
INSERT INTO t1 VALUES("2f6161e879db43c1a5b82c21ddc49089", "Default", "System", "2003-06-09 10:52:02", "The default content repository folder.", "3", "2003-06-05 16:30:00", "System", "0", NULL, "03eea05112b845949f3fd03278b5fe43", "1");
--#
-- source: t/subselect_innodb.test:29
INSERT INTO t1 VALUES("c373e9f5ad0791724315444553544200", "AddDocumentTest", "admin", "2003-06-09 10:51:25", "Movie Reviews", "0", "2003-06-09 10:51:25", "admin", "0", "2f6161e879db43c1a5b82c21ddc49089", "03eea05112b845949f3fd03278b5fe43", NULL);
--#
-- source: t/subselect_innodb.test:30
SELECT 'c373e9f5ad0791a0dab5444553544200' IN(SELECT t1.FOLDERID FROM t1 WHERE t1.PARENTID='2f6161e879db43c1a5b82c21ddc49089' AND t1.FOLDERNAME = 'Level1');
--#
-- source: t/subselect_innodb.test:37
create table t2 (a int) engine=innodb;
--#
-- source: t/subselect_innodb.test:38
create table t3 (a int) engine=innodb;
--#
-- source: t/subselect_innodb.test:40
insert into t2 values (10),(20),(30),(40);
--#
-- source: t/subselect_innodb.test:41
insert into t3 values (1),(2),(10),(50);
--#
-- source: t/subselect_innodb.test:42
select a from t3 where t3.a in (select a from t1 where a <= 3 union select * from t2 where a <= 30);
--#
-- source: t/subselect_innodb.test:46
CREATE TABLE t1 (
   processor_id INTEGER NOT NULL,
   PRIMARY KEY (processor_id)
) ENGINE=InnoDB;
--#
-- source: t/subselect_innodb.test:50
CREATE TABLE t3 (
   yod_id BIGINT UNSIGNED AUTO_INCREMENT NOT NULL,
   login_processor INTEGER UNSIGNED ,
   PRIMARY KEY (yod_id)
) ENGINE=InnoDB;
--#
-- source: t/subselect_innodb.test:55
CREATE TABLE t2 (
   processor_id INTEGER NOT NULL,
   yod_id BIGINT UNSIGNED NOT NULL,
   PRIMARY KEY (processor_id, yod_id),
   INDEX (processor_id),
   INDEX (yod_id),
   FOREIGN KEY (processor_id) REFERENCES t1(processor_id),
   FOREIGN KEY (yod_id) REFERENCES t3(yod_id) 
) ENGINE=InnoDB;
--#
-- source: t/subselect_innodb.test:65
INSERT INTO t3 VALUES (1,1),(2,2),(3,3);
--#
-- source: t/subselect_innodb.test:66
INSERT INTO t2 VALUES (1,1),(2,2),(3,3);
--#
-- source: t/subselect_innodb.test:67
SELECT distinct p1.processor_id, (SELECT y.yod_id FROM t1 p2, t2 y WHERE p2.processor_id = p1.processor_id and p2.processor_id = y.processor_id) FROM t1 p1;
--#
-- source: t/subselect_innodb.test:68
drop table t2,t1,t3;
--#
-- source: t/subselect_innodb.test:73
CREATE TABLE t1 (
  id int(11) NOT NULL default '0',
  b int(11) default NULL,
  c char(3) default NULL,
  PRIMARY KEY  (id),
  KEY t2i1 (b)
) ENGINE=innodb DEFAULT CHARSET=latin1;
--#
-- source: t/subselect_innodb.test:80
INSERT INTO t1 VALUES (0,0,'GPL'),(1,0,'GPL'),(2,1,'GPL'),(3,2,'GPL');
--#
-- source: t/subselect_innodb.test:81
CREATE TABLE t2 (
  id int(11) NOT NULL default '0',
  b int(11) default NULL,
  c char(3) default NULL,
  PRIMARY KEY  (id),
  KEY t2i (b)
) ENGINE=innodb DEFAULT CHARSET=latin1;
--#
-- source: t/subselect_innodb.test:88
INSERT INTO t2 VALUES (0,0,'GPL'),(1,0,'GPL'),(2,1,'GPL'),(3,2,'GPL');
--#
-- source: t/subselect_innodb.test:89
select (select max(id) from t2 where b=1 group by b) as x,b from t1 where b=1;
--#
-- source: t/subselect_innodb.test:95
create table t1 (id int not null, value char(255), primary key(id)) engine=innodb;
--#
-- source: t/subselect_innodb.test:96
create table t2 (id int not null, value char(255)) engine=innodb;
--#
-- source: t/subselect_innodb.test:97
insert into t1 values (1,'a'),(2,'b');
--#
-- source: t/subselect_innodb.test:98
insert into t2 values (1,'z'),(2,'x');
--#
-- source: t/subselect_innodb.test:99
select t2.id,t2.value,(select t1.value from t1 where t1.id=t2.id) from t2;
--#
-- source: t/subselect_innodb.test:106
create table t1 (a int, b int) engine=innodb;
--#
-- source: t/subselect_innodb.test:107
insert into t1 values (1,2), (1,3), (2,3), (2,4), (2,5), (3,4), (4,5), (4,100);
--#
-- source: t/subselect_innodb.test:110
select a, sum(b) as b from t1 group by a having b > (select max(a) from t2);
--#
-- source: t/subselect_innodb.test:116
CREATE TABLE `t1` ( `unit` varchar(50) NOT NULL default '', `ingredient` varchar(50) NOT NULL default '') ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/subselect_innodb.test:118
CREATE TABLE `t2` ( `ingredient` varchar(50) NOT NULL default '', `unit` varchar(50) NOT NULL default '', PRIMARY KEY (ingredient, unit)) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/subselect_innodb.test:120
INSERT INTO `t1` VALUES ('xx','yy');
--#
-- source: t/subselect_innodb.test:121
INSERT INTO `t2` VALUES ('yy','xx');
--#
-- source: t/subselect_innodb.test:123
SELECT R.unit, R.ingredient FROM t1 R WHERE R.ingredient IN (SELECT N.ingredient FROM t2 N WHERE N.unit = R.unit);
--#
-- source: t/subselect_innodb.test:130
CREATE TABLE t1 (
  id INT NOT NULL auto_increment,
  date1 DATE, coworkerid INT,
  description VARCHAR(255),
  sum_used DOUBLE,
  sum_remaining DOUBLE,
  comments VARCHAR(255),
  PRIMARY KEY(id)
) engine=innodb;
--#
-- source: t/subselect_innodb.test:139
insert into t1 values (NULL, '1999-01-01', 1,'test', 22, 33, 'comment'), (NULL, '1999-01-01', 1,'test', 22, 33, 'comment'), (NULL, '1999-01-01', 1,'test', 22, 33, 'comment'), (NULL, '1998-01-01', 1,'test', 22, 33, 'comment'), (NULL, '1998-01-01', 1,'test', 22, 33, 'comment'), (NULL, '2004-01-01', 1,'test', 22, 33, 'comment'), (NULL, '2004-01-01', 1,'test', 22, 33, 'comment');
--#
-- source: t/subselect_innodb.test:140
SELECT DISTINCT
 (SELECT sum(sum_used) FROM t1 WHERE sum_used > 0 AND year(date1) <= '2004') as somallontvangsten,
 (SELECT sum(sum_used) FROM t1 WHERE sum_used < 0 AND year(date1) <= '2004') as somalluitgaven
 FROM t1;
--#
-- source: t/subselect_innodb.test:150
CREATE TABLE `t1` ( `a` char(3) NOT NULL default '', `b` char(3) NOT NULL default '', `c` char(3) NOT NULL default '', PRIMARY KEY  (`a`,`b`,`c`)) ENGINE=InnoDB;
--#
-- source: t/subselect_innodb.test:152
INSERT INTO t1 VALUES (1,1,1);
--#
-- source: t/subselect_innodb.test:154
PREPARE my_stmt FROM "SELECT t1.b, count(*) FROM t1 group by t1.b having
count(*) > ALL (SELECT COUNT(*) FROM t2 WHERE t2.a=1 GROUP By t2.b)";
--#
-- source: t/subselect_innodb.test:156
EXECUTE my_stmt;
--#
-- source: t/subselect_innodb.test:158
deallocate prepare my_stmt;
--#
-- source: t/subselect_innodb.test:164
CREATE TABLE t1
(
DOCID VARCHAR(32)BINARY NOT NULL
, UUID VARCHAR(32)BINARY NOT NULL
, MIMETYPE VARCHAR(80)BINARY
, CONTENTDATA LONGBLOB
, CONTENTSIZE INTEGER
, VERSIONID INTEGER
, REPID VARCHAR(32)BINARY
, MODIFIED TIMESTAMP
, MODIFIER VARCHAR(255)BINARY
, ORIGINATOR INTEGER

, PRIMARY KEY ( DOCID )
) charset utf8mb4 ENGINE=InnoDB
;
--#
-- source: t/subselect_innodb.test:181
INSERT INTO t1 (DOCID) VALUES ("1"), ("2");
--#
-- source: t/subselect_innodb.test:183
CREATE TABLE t2
(
DOCID VARCHAR(32)BINARY NOT NULL
, DOCNAME VARCHAR(255)BINARY NOT NULL
, DOCTYPEID VARCHAR(32)BINARY NOT NULL
, FOLDERID VARCHAR(32)BINARY NOT NULL
, AUTHOR VARCHAR(255)BINARY
, CREATED TIMESTAMP NOT NULL
, TITLE VARCHAR(255)BINARY
, SUBTITLE VARCHAR(255)BINARY
, DOCABSTRACT LONGBLOB
, PUBLISHDATE TIMESTAMP
, EXPIRATIONDATE TIMESTAMP
, LOCKEDBY VARCHAR(80)BINARY
, STATUS VARCHAR(80)BINARY
, PARENTDOCID VARCHAR(32)BINARY
, REPID VARCHAR(32)BINARY
, MODIFIED TIMESTAMP NOT NULL
, MODIFIER VARCHAR(255)BINARY NOT NULL
, PUBLISHSTATUS INTEGER
, ORIGINATOR INTEGER

, PRIMARY KEY ( DOCID )
) charset utf8mb4 ENGINE=InnoDB
;
--#
-- source: t/subselect_innodb.test:208
CREATE INDEX DDOCTYPEID_IDX ON t2 (DOCTYPEID);
--#
-- source: t/subselect_innodb.test:209
CREATE INDEX DFOLDERID_IDX ON t2 (FOLDERID);
--#
-- source: t/subselect_innodb.test:210
CREATE TABLE t3
(
FOLDERID VARCHAR(32)BINARY NOT NULL
, FOLDERNAME VARCHAR(255)BINARY NOT NULL
, CREATOR VARCHAR(255)BINARY
, CREATED TIMESTAMP NOT NULL
, DESCRIPTION VARCHAR(255)BINARY
, FOLDERTYPE INTEGER NOT NULL
, MODIFIED TIMESTAMP
, MODIFIER VARCHAR(255)BINARY
, FOLDERSIZE INTEGER NOT NULL
, PARENTID VARCHAR(32)BINARY
, REPID VARCHAR(32)BINARY
, ORIGINATOR INTEGER

, PRIMARY KEY ( FOLDERID )
) charset utf8mb4 ENGINE=InnoDB;
--#
-- source: t/subselect_innodb.test:228
CREATE INDEX FFOLDERID_IDX ON t3 (FOLDERID);
--#
-- source: t/subselect_innodb.test:229
CREATE INDEX CMFLDRPARNT_IDX ON t3 (PARENTID);
--#
-- source: t/subselect_innodb.test:231
CREATE TABLE t4
(
DOCTYPEID VARCHAR(32)BINARY NOT NULL
, DOCTYPENAME VARCHAR(80)BINARY NOT NULL
, DESCRIPTION VARCHAR(255)BINARY
, EXTNDATA LONGBLOB
, MODIFIED TIMESTAMP
, MODIFIER VARCHAR(255)BINARY
, ORIGINATOR INTEGER

, PRIMARY KEY ( DOCTYPEID )
) charset utf8mb4 ENGINE=InnoDB;
--#
-- source: t/subselect_innodb.test:244
INSERT INTO t2 VALUES("c373e9f59cf15a6c3e57444553544200", "c373e9f59cf15a6c3e57444553544200", "340d243d45f111d497b00010a4ef934d", "2f6161e879db43c1a5b82c21ddc49089", NULL, "2003-06-06 07:48:42", NULL, NULL, NULL, "2003-06-06 07:48:42", "2003-06-06 07:48:42", NULL, NULL, NULL, "03eea05112b845949f3fd03278b5fe43", "2003-06-06 07:48:42", "admin", "0", NULL);
--#
-- source: t/subselect_innodb.test:246
INSERT INTO t2 VALUES("c373e9f5a472f43ba45e444553544200", "c373e9f5a472f43ba45e444553544200", "340d243d45f111d497b00010a4ef934d", "2f6161e879db43c1a5b82c21ddc49089", NULL, "2003-06-07 18:50:12", NULL, NULL, NULL, "2003-06-07 18:50:12", "2003-06-07 18:50:12", NULL, NULL, NULL, "03eea05112b845949f3fd03278b5fe43", "2003-06-07 18:50:12", "admin", "0", NULL);
--#
-- source: t/subselect_innodb.test:249
INSERT INTO t2 VALUES("c373e9f5a4a0f56014eb444553544200", "c373e9f5a4a0f56014eb444553544200", "340d243d45f111d497b00010a4ef934d", "2f6161e879db43c1a5b82c21ddc49089", NULL, "2003-06-07 19:39:26", NULL, NULL, NULL, "2003-06-07 19:39:26", "2003-06-07 19:39:26", NULL, NULL, NULL, "03eea05112b845949f3fd03278b5fe43", "2003-06-07 19:39:26", "admin", "0", NULL);
--#
-- source: t/subselect_innodb.test:250
INSERT INTO t2 VALUES("c373e9f5a4a0f8fa4a86444553544200", "c373e9f5a4a0f8fa4a86444553544200", "340d243d45f111d497b00010a4ef934d", "2f6161e879db43c1a5b82c21ddc49089", NULL, "2003-06-07 19:43:05", NULL, NULL, NULL, "2003-06-07 19:43:05", "2003-06-07 19:43:05", NULL, NULL, NULL, "03eea05112b845949f3fd03278b5fe43", "2003-06-07 19:43:05", "admin", "0", NULL);
--#
-- source: t/subselect_innodb.test:251
INSERT INTO t2 VALUES("c373e9f5ac7b537205ce444553544200", "c373e9f5ac7b537205ce444553544200", "340d243d45f111d497b00010a4ef934d", "2f6161e879db43c1a5b82c21ddc49089", NULL, "2003-06-09 08:15:24", NULL, NULL, NULL, "2003-06-09 08:15:24", "2003-06-09 08:15:24", NULL, NULL, NULL, "03eea05112b845949f3fd03278b5fe43", "2003-06-09 08:15:24", "admin", "0", NULL);
--#
-- source: t/subselect_innodb.test:252
INSERT INTO t2 VALUES("c373e9f5ad0792012454444553544200", "c373e9f5ad0792012454444553544200", "340d243d45f111d497b00010a4ef934d", "2f6161e879db43c1a5b82c21ddc49089", NULL, "2003-06-09 10:51:44", NULL, NULL, NULL, "2003-06-09 10:51:44", "2003-06-09 10:51:44", NULL, NULL, NULL, "03eea05112b845949f3fd03278b5fe43", "2003-06-09 10:51:44", "admin", "0", NULL);
--#
-- source: t/subselect_innodb.test:253
INSERT INTO t2 VALUES("c373e9f5ad079821ef34444553544200", "First Discussion", "c373e9f5ad079174ff17444553544200", "c373e9f5ad0796c0eca4444553544200", "Goldilocks", "2003-06-09 11:16:50", "Title: First Discussion", NULL, NULL, "2003-06-09 10:51:26", "2003-06-09 10:51:26", NULL, NULL, NULL, "03eea05112b845949f3fd03278b5fe43", "2003-06-09 11:16:50", "admin", "0", NULL);
--#
-- source: t/subselect_innodb.test:254
INSERT INTO t2 VALUES("c373e9f5ad07993f3859444553544200", "Last Discussion", "c373e9f5ad079174ff17444553544200", "c373e9f5ad0796c0eca4444553544200", "Goldilocks", "2003-06-09 11:21:06", "Title: Last Discussion", NULL, "Setting new abstract and keeping doc checked out", "2003-06-09 10:51:26", "2003-06-09 10:51:26", NULL, NULL, NULL, "03eea05112b845949f3fd03278b5fe43", "2003-06-09 11:21:06", "admin", "0", NULL);
--#
-- source: t/subselect_innodb.test:255
INSERT INTO t2 VALUES("c373e9f5ad079a3219c4444553544200", "testdoclayout", "340d243c45f111d497b00010a4ef934d", "c373e9f5ad0796c0eca4444553544200", "Goldilocks", "2003-06-09 11:25:31", "Title: Test doc layout", "Subtitle: test doc layout", NULL, "2003-06-09 10:51:27", "2003-06-09 10:51:27", NULL, NULL, NULL, "03eea05112b845949f3fd03278b5fe43", "2003-06-09 11:25:31", "admin", "0", NULL);
--#
-- source: t/subselect_innodb.test:259
INSERT INTO t3 VALUES("0c9aab05b15048c59bc35c8461507deb", "System", "System", "2003-06-05 16:30:00", "The system content repository folder.", "3", "2003-06-05 16:30:00", "System", "0", NULL, "9c9aab05b15048c59bc35c8461507deb", "1");
--#
-- source: t/subselect_innodb.test:260
INSERT INTO t3 VALUES("2f6161e879db43c1a5b82c21ddc49089", "Default", "System", "2003-06-09 10:52:02", "The default content repository folder.", "3", "2003-06-05 16:30:00", "System", "0", NULL, "03eea05112b845949f3fd03278b5fe43", "1");
--#
-- source: t/subselect_innodb.test:261
INSERT INTO t3 VALUES("c373e9f5ad0791724315444553544200", "AddDocumentTest", "admin", "2003-06-09 10:51:25", "Movie Reviews", "0", "2003-06-09 10:51:25", "admin", "0", "2f6161e879db43c1a5b82c21ddc49089", "03eea05112b845949f3fd03278b5fe43", NULL);
--#
-- source: t/subselect_innodb.test:262
INSERT INTO t3 VALUES("c373e9f5ad07919e1963444553544200", "NewDestDirectory", "admin", "2003-06-09 10:51:28", "Adding new directory", "128", "2003-06-09 10:51:28", "admin", "0", "2f6161e879db43c1a5b82c21ddc49089", "03eea05112b845949f3fd03278b5fe43", NULL);
--#
-- source: t/subselect_innodb.test:263
INSERT INTO t3 VALUES("c373e9f5ad07919fe525444553544200", "SubDestDirectory", "admin", "2003-06-09 10:51:28", "Adding new directory", "128", "2003-06-09 10:51:28", "admin", "0", "c373e9f5ad07919e1963444553544200", "03eea05112b845949f3fd03278b5fe43", NULL);
--#
-- source: t/subselect_innodb.test:264
INSERT INTO t3 VALUES("c373e9f5ad0791a0dab5444553544200", "Level1", "admin", "2003-06-09 10:51:29", NULL, "0", "2003-06-09 10:51:29", "admin", "0", "2f6161e879db43c1a5b82c21ddc49089", "03eea05112b845949f3fd03278b5fe43", NULL);
--#
-- source: t/subselect_innodb.test:265
INSERT INTO t3 VALUES("c373e9f5ad0791a14669444553544200", "Level2", "admin", "2003-06-09 10:51:29", NULL, "0", "2003-06-09 10:51:29", "admin", "0", "c373e9f5ad0791a0dab5444553544200", "03eea05112b845949f3fd03278b5fe43", NULL);
--#
-- source: t/subselect_innodb.test:266
INSERT INTO t3 VALUES("c373e9f5ad0791a23c0e444553544200", "Level3", "admin", "2003-06-09 10:51:29", NULL, "0", "2003-06-09 10:51:29", "admin", "0", "c373e9f5ad0791a14669444553544200", "03eea05112b845949f3fd03278b5fe43", NULL);
--#
-- source: t/subselect_innodb.test:267
INSERT INTO t3 VALUES("c373e9f5ad0791a6b11f444553544200", "Dir1", "admin", "2003-06-09 10:51:30", NULL, "0", "2003-06-09 10:51:30", "admin", "0", "2f6161e879db43c1a5b82c21ddc49089", "03eea05112b845949f3fd03278b5fe43", NULL);
--#
-- source: t/subselect_innodb.test:268
INSERT INTO t3 VALUES("c373e9f5ad0791a897d6444553544200", "Dir2", "admin", "2003-06-09 10:51:30", NULL, "0", "2003-06-09 10:51:30", "admin", "0", "c373e9f5ad0791a6b11f444553544200", "03eea05112b845949f3fd03278b5fe43", NULL);
--#
-- source: t/subselect_innodb.test:269
INSERT INTO t3 VALUES("c373e9f5ad0791a9a063444553544200", "NewDestDirectory", "admin", "2003-06-09 10:51:31", NULL, "0", "2003-06-09 10:51:31", "admin", "0", "c373e9f5ad0791a897d6444553544200", "03eea05112b845949f3fd03278b5fe43", NULL);
--#
-- source: t/subselect_innodb.test:270
INSERT INTO t3 VALUES("c373e9f5ad0791aa73e3444553544200", "LevelA", "admin", "2003-06-09 10:51:31", NULL, "0", "2003-06-09 10:51:31", "admin", "0", "c373e9f5ad0791a0dab5444553544200", "03eea05112b845949f3fd03278b5fe43", NULL);
--#
-- source: t/subselect_innodb.test:271
INSERT INTO t3 VALUES("c373e9f5ad0791ab034b444553544200", "LevelB", "admin", "2003-06-09 10:51:31", NULL, "0", "2003-06-09 10:51:31", "admin", "0", "c373e9f5ad0791aa73e3444553544200", "03eea05112b845949f3fd03278b5fe43", NULL);
--#
-- source: t/subselect_innodb.test:272
INSERT INTO t3 VALUES("c373e9f5ad0791ac7311444553544200", "LevelC", "admin", "2003-06-09 10:51:32", NULL, "0", "2003-06-09 10:51:32", "admin", "0", "c373e9f5ad0791ab034b444553544200", "03eea05112b845949f3fd03278b5fe43", NULL);
--#
-- source: t/subselect_innodb.test:273
INSERT INTO t3 VALUES("c373e9f5ad0791ad66cf444553544200", "test2", "admin", "2003-06-09 10:51:32", NULL, "0", "2003-06-09 10:51:32", "admin", "0", "c373e9f5ad0791724315444553544200", "03eea05112b845949f3fd03278b5fe43", NULL);
--#
-- source: t/subselect_innodb.test:274
INSERT INTO t3 VALUES("c373e9f5ad0791aebd87444553544200", "test3", "admin", "2003-06-09 10:51:33", NULL, "0", "2003-06-09 10:51:33", "admin", "0", "c373e9f5ad0791ad66cf444553544200", "03eea05112b845949f3fd03278b5fe43", NULL);
--#
-- source: t/subselect_innodb.test:276
INSERT INTO t3 VALUES("c373e9f5ad0796bf913f444553544200", "CopiedFolder", "admin", "2003-06-09 11:09:05", "Movie Reviews", "0", "2003-06-09 11:09:05", "admin", "0", "c373e9f5ad0791a23c0e444553544200", "03eea05112b845949f3fd03278b5fe43", NULL);
--#
-- source: t/subselect_innodb.test:277
INSERT INTO t3 VALUES("c373e9f5ad0796c0eca4444553544200", "Movie Reviews", "admin", "2003-06-09 11:09:13", "Movie Reviews", "0", "2003-06-09 11:09:13", "admin", "33", "c373e9f5ad0796bf913f444553544200", "03eea05112b845949f3fd03278b5fe43", NULL);
--#
-- source: t/subselect_innodb.test:278
INSERT INTO t3 VALUES("c373e9f5ad0796d9b895444553544200", "NewBookFolder", "admin", "2003-06-09 11:12:41", "NewBooks - folder", "0", "2003-06-09 11:12:41", "admin", "0", "c373e9f5ad0796c0eca4444553544200", "03eea05112b845949f3fd03278b5fe43", NULL);
--#
-- source: t/subselect_innodb.test:279
INSERT INTO t3 VALUES("c373e9f5ad079b4c9355444553544200", "CopiedFolder", "admin", "2003-06-09 11:26:34", "Movie Reviews", "0", "2003-06-09 11:26:34", "admin", "0", "2f6161e879db43c1a5b82c21ddc49089", "03eea05112b845949f3fd03278b5fe43", NULL);
--#
-- source: t/subselect_innodb.test:282
INSERT INTO t4 VALUES("340d243c45f111d497b00010a4ef934d", "Document Layout", "The system Document Layouts Document Type", NULL, "2003-06-05 16:30:00", "System", "1");
--#
-- source: t/subselect_innodb.test:283
INSERT INTO t4 VALUES("340d243d45f111d497b00010a4ef934d", "Default", "The default system Document Type", NULL, "2003-06-05 16:30:00", "System", "1");
--#
-- source: t/subselect_innodb.test:284
INSERT INTO t4 VALUES("4d09dd60850711d4998a204c4f4f5020", "__SystemResourceType", "The type for all the uploaded resources", NULL, "2003-06-05 16:30:00", "System", "1");
