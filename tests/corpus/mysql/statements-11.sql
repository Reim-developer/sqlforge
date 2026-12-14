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
-- source: t/insert_update.test:968
INSERT INTO t1 (id, text1, text2) VALUES (0, "x", "y") AS n
ON DUPLICATE KEY UPDATE text1 = n.text1, text2 = n.text2;
--#
-- source: t/insert_update.test:978
CREATE TABLE t0(a INT PRIMARY KEY, b INT, c INT);
--#
-- source: t/insert_update.test:979
CREATE VIEW v AS SELECT t0.a AS va, t0.b AS vb, t0.c AS vc FROM t0;
--#
-- source: t/insert_update.test:981
INSERT INTO v(va, vb, vc) VALUES(1, 10, 100) AS n
ON DUPLICATE KEY UPDATE vc= 199;
--#
-- source: t/insert_update_myisam.test:8
create table t1 (a int not null unique) engine=myisam;
--#
-- source: t/insert_update_myisam.test:10
insert ignore into t1 select 1 on duplicate key update a=2;
--#
-- source: t/insert_update_myisam.test:12
insert ignore into t1 select a from t1 as t2 on duplicate key update a=t1.a+1 ;
--#
-- source: t/insert_update_myisam.test:14
insert into t1 select 1 on duplicate key update a=2;
--#
-- source: t/insert_update_myisam.test:17
insert into t1 select a from t1 on duplicate key update a=a+1 ;
--#
-- source: t/insert_update_myisam.test:19
insert ignore into t1 select a from t1 on duplicate key update a=t1.a+1 ;
--#
-- source: t/insert_update_myisam.test:27
CREATE TABLE t1 (
  a BIGINT(20) NOT NULL DEFAULT 0,
  PRIMARY KEY  (a)
) ENGINE=MyISAM;
--#
-- source: t/insert_update_myisam.test:32
INSERT INTO t1 ( a ) SELECT 0 ON DUPLICATE KEY UPDATE a = a + VALUES (a) ;
--#
-- source: t/insert_update_myisam.test:41
CREATE TABLE `t1` (
  `id` int(11) PRIMARY KEY auto_increment,
  `f1` varchar(10) NOT NULL UNIQUE
)engine=myisam;
--#
-- source: t/insert_update_myisam.test:45
INSERT IGNORE INTO t1 (f1) VALUES ("test1")
        ON DUPLICATE KEY UPDATE id=LAST_INSERT_ID(id);
--#
-- source: t/insert_update_myisam.test:51
INSERT IGNORE INTO t1 (f1) VALUES ("test2")
        ON DUPLICATE KEY UPDATE id=LAST_INSERT_ID(id);
--#
-- source: t/insert_update_myisam.test:58
INSERT IGNORE INTO t1 (f1) VALUES ("test3")
        ON DUPLICATE KEY UPDATE id=LAST_INSERT_ID(id);
--#
-- source: t/insert_update_myisam.test:63
CREATE TABLE `t1` (
  `id` int(11) PRIMARY KEY auto_increment,
  `f1` varchar(10) NOT NULL UNIQUE
);
--#
-- source: t/insert_update_myisam.test:71
INSERT IGNORE INTO t1 (f1) VALUES ("test1"),("test4")
        ON DUPLICATE KEY UPDATE id=LAST_INSERT_ID(id);
--#
-- source: t/internal_tmp_disk_storage_engine.test:19
create table t1(a int, b varchar(20));
--#
-- source: t/internal_tmp_disk_storage_engine.test:20
create table t2(a int, b varchar(20));
--#
-- source: t/internal_tmp_disk_storage_engine.test:21
insert into t1 values(1, 'a'), (2, 'b'), (3, 'c'), (3, 'c'), (4, 'c');
--#
-- source: t/internal_tmp_disk_storage_engine.test:22
insert into t2 values(2, 'd'), (3, 'e'), (4, 'f'), (4, 'f'), (5, 'e'),
                      (6, 'g'), (7, 'h');
--#
-- source: t/internal_tmp_disk_storage_engine.test:39
select SQL_BUFFER_RESULT * from t1 order by 1, 2;
--#
-- source: t/internal_tmp_disk_storage_engine.test:45
select * from t1 left join t2 on t1.b = t2.b order by t1.a;
--#
-- source: t/invalid_collation.test:21
CREATE TABLE t1 (i INTEGER, a VARCHAR(10) COLLATE utf8mb3_phone_ci) COLLATE utf8mb3_phone_ci;
--#
-- source: t/invalid_collation.test:22
CREATE TABLE t2 (i INTEGER, a VARCHAR(10) COLLATE utf8mb3_phone_ci) COLLATE utf8mb3_phone_ci;
--#
-- source: t/invalid_collation.test:87
CREATE TABLE t1 (a CHAR(1)) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
--#
-- source: t/invalid_collation.test:88
CREATE TABLE t2 (a CHAR(1)) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
--#
-- source: t/invalid_collation.test:90
CREATE VIEW v1 AS SELECT f1(a) AS a FROM t1;
--#
-- source: t/invalid_collation.test:91
CREATE VIEW v2 AS SELECT 1 FROM v1 JOIN t2 WHERE v1.a = t2.a;
--#
-- source: t/invalid_comment.test:91
CREATE VIEW v1 AS SELECT 0;
--#
-- source: t/invalid_text_sort.test:8
CREATE TABLE t1 (
    tx TEXT CHARACTER SET utf8mb3 NULL,
    pk INTEGER AUTO_INCREMENT,
    PRIMARY KEY (pk)
) ENGINE=myisam;
--#
-- source: t/invalid_text_sort.test:14
INSERT INTO t1 VALUES
(
    'valid-string',
    NULL
)
,
(
    UNHEX('FF'),
    NULL
)
;
--#
-- source: t/invalid_text_sort.test:26
SELECT pk,OCTET_LENGTH(tx),LENGTH(tx) FROM t1;
--#
-- source: t/invalid_text_sort.test:28
SELECT tx FROM t1 ORDER BY tx DESC;
--#
-- source: t/invisible_columns.test:20
CREATE TABLE t1(f1 INT INVISIBLE, f2 INT);
--#
-- source: t/invisible_columns.test:32
CREATE TABLE t1 (f1 INT, f2 INT PRIMARY KEY INVISIBLE);
--#
-- source: t/invisible_columns.test:38
INSERT INTO t1(f1, f2) VALUES(1, 1);
--#
-- source: t/invisible_columns.test:39
INSERT INTO t2 VALUES (1, 2);
--#
-- source: t/invisible_columns.test:41
INSERT INTO t2 VALUES (2, 3);
--#
-- source: t/invisible_columns.test:65
CREATE TABLE t1 (f1 INT, f2 INT PRIMARY KEY);
--#
-- source: t/invisible_columns.test:72
INSERT INTO t2(f1, f2) VALUES (1, 2);
--#
-- source: t/invisible_columns.test:74
INSERT INTO t2(f1, f2) VALUES (2, 3);
--#
-- source: t/invisible_columns.test:86
INSERT INTO t1(f1, f2) VALUES (1, 1);
--#
-- source: t/invisible_columns.test:90
INSERT INTO t2 VALUES (1, 3);
--#
-- source: t/invisible_columns.test:148
INSERT INTO t1(a, b) VALUES(1, '1960-01-01');
--#
-- source: t/invisible_columns.test:161
INSERT INTO t1(id, name) VALUES(30,'aaa');
--#
-- source: t/invisible_columns.test:162
SELECT id, name FROM t1;
--#
-- source: t/invisible_columns.test:166
CREATE TABLE t1(id INT NOT NULL INVISIBLE, name VARCHAR(40))
        PARTITION BY HASH(id)
        PARTITIONS 4;
--#
-- source: t/invisible_columns.test:171
INSERT INTO t1(id, name) VALUES(60,'aaa');
--#
-- source: t/invisible_columns.test:193
CREATE TABLE t1 (f1 INT PRIMARY KEY INVISIBLE, f2 INT UNIQUE INVISIBLE,
                 f3 INT, FOREIGN KEY (f2) REFERENCES t1(f1));
--#
-- source: t/invisible_columns.test:198
SELECT TABLE_NAME, COLUMN_NAME, EXTRA FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='t1';
--#
-- source: t/invisible_columns.test:202
SELECT TABLE_NAME, CONSTRAINT_NAME, COLUMN_NAME, REFERENCED_COLUMN_NAME
       FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE WHERE TABLE_NAME='t1';
--#
-- source: t/invisible_indexes.test:12
CREATE TABLE t1 (
  a CHAR(2) NOT NULL,
  b CHAR(2) NOT NULL,
  c INT(10) UNSIGNED NOT NULL,
  d VARCHAR(255) DEFAULT NULL,
  e VARCHAR(1000) DEFAULT NULL,
  KEY (a) INVISIBLE,
  KEY (b)
) PARTITION BY KEY (a) PARTITIONS 20;
--#
-- source: t/invisible_indexes.test:22
INSERT INTO t1 (a, b, c, d, e) VALUES
('07', '03', 343, '1', '07_03_343'),
('01', '04', 343, '2', '01_04_343'),
('01', '06', 343, '3', '01_06_343'),
('01', '07', 343, '4', '01_07_343'),
('01', '08', 343, '5', '01_08_343'),
('01', '09', 343, '6', '01_09_343'),
('03', '03', 343, '7', '03_03_343'),
('03', '06', 343, '8', '03_06_343'),
('03', '07', 343, '9', '03_07_343'),
('04', '03', 343, '10', '04_03_343'),
('04', '06', 343, '11', '04_06_343'),
('05', '03', 343, '12', '05_03_343'),
('11', '03', 343, '13', '11_03_343'),
('11', '04', 343, '14', '11_04_343');
--#
-- source: t/invisible_indexes.test:40
EXPLAIN SELECT a FROM t1;
--#
-- source: t/invisible_indexes.test:41
EXPLAIN SELECT b FROM t1;
--#
-- source: t/invisible_indexes.test:42
EXPLAIN SELECT * FROM t1 WHERE a = '04';
--#
-- source: t/invisible_indexes.test:53
CREATE TABLE t1 ( a INT GENERATED ALWAYS AS (1), KEY (a) INVISIBLE );
--#
-- source: t/invisible_indexes.test:64
CREATE TABLE t1p ( a INT KEY );
--#
-- source: t/invisible_indexes.test:65
CREATE TABLE t1c ( t1p_a INT );
--#
-- source: t/invisible_indexes.test:70
INSERT INTO t1c VALUES ( 1 );
--#
-- source: t/invisible_indexes.test:71
SELECT * FROM t1c;
--#
-- source: t/invisible_indexes.test:73
DROP TABLE t1c, t1p;
--#
-- source: t/invisible_indexes.test:79
CREATE TABLE t1 ( a INT, KEY( a ) INVISIBLE );
--#
-- source: t/invisible_indexes.test:88
SELECT @@optimizer_switch;
--#
-- source: t/invisible_indexes.test:119
CREATE TABLE t1 (
 id INT NOT NULL PRIMARY KEY,
 b INT NOT NULL,
 INDEX (b) INVISIBLE
);
--#
-- source: t/invisible_indexes.test:124
INSERT INTO t1 VALUES (1, 1), (2,2),(3,3),(4,4),(5,5);
--#
-- source: t/invisible_indexes.test:128
EXPLAIN SELECT * FROM t1 FORCE INDEX (b) WHERE b = 3;
--#
-- source: t/ipv6_debug.test:14
SELECT @@global.debug, @@global.bind_address;
--#
-- source: t/is_lock_table.test:12
CREATE TABLE t3 AS SELECT * FROM t1;
--#
-- source: t/is_lock_table.test:13
CREATE VIEW v1 AS SELECT * FROM t3;
--#
-- source: t/is_lock_table.test:19
SELECT COUNT(*) FROM information_schema.columns
                WHERE table_name='db';
--#
-- source: t/is_lock_table.test:28
SELECT COUNT(*) FROM v1;
--#
-- source: t/is_lock_table.test:34
SELECT COUNT(*) FROM information_schema.tables m
                     JOIN information_schema.columns n
                     ON m.table_name = n.table_name
                WHERE m.table_name='db';
--#
-- source: t/is_lock_table.test:40
SELECT COUNT(*) FROM information_schema.columns, t1
                WHERE table_name='db';
--#
-- source: t/is_lock_table.test:42
SELECT COUNT(*) FROM information_schema.columns, v1
                WHERE table_name='db';
--#
-- source: t/is_lock_table.test:48
SELECT COUNT(*) FROM information_schema.columns, t2
                WHERE table_name='db';
--#
-- source: t/is_lock_table.test:57
CREATE FUNCTION func1()
RETURNS INT DETERMINISTIC
BEGIN
  DECLARE a int;
  SELECT COUNT(*) INTO a
    FROM information_schema.columns
    WHERE table_name='db';
  RETURN a;
END $

CREATE PROCEDURE proc1()
BEGIN
  DECLARE i INT;
  SELECT (func1() + COUNT(*)) INTO i
    FROM information_schema.tables m
         JOIN information_schema.columns n
         ON m.table_name = n.table_name
    WHERE m.table_name='db';
  INSERT INTO t1 VALUES (i);
END $
DELIMITER ;$

--echo Testing IS view inside SP + SF, not in LOCK TABLE.
CALL proc1();
SELECT * FROM t1;

--echo Enter LOCK TABLE mode.
LOCK TABLE t1 WRITE, t1 as X READ, t3 READ;

--echo Testing IS view inside SF.
SELECT func1() as COUNT_FROM_SP FROM t3;

--echo Testing IS view in outer query and also inside a SF.
SELECT func1() as COUNT_FROM_SP, COUNT(*) FROM information_schema.tables m
                     JOIN information_schema.columns n
                     ON m.table_name = n.table_name
                     WHERE m.table_name='db';

--echo Testing IS view inside SP + SF, in LOCK TABLE mode.
CALL proc1();
SELECT * FROM t1 as X;

UNLOCK TABLES;

--echo Case 3: IS query inside SP + Trigger + LOCK TABLE combination.

CREATE TRIGGER trig1 AFTER INSERT ON t1 FOR EACH ROW
  INSERT INTO t2 SELECT COUNT(*)>1 FROM information_schema.columns;

--echo Invoking trigger with IS not in LOCK TABLE mode.
INSERT INTO t1 VALUES(1);
SELECT * FROM t2;

LOCK TABLE t1 WRITE, t2 WRITE;

--echo Invoking trigger with IS in LOCK TABLE mode.
INSERT INTO t1 VALUES(1);
SELECT * FROM t2;

UNLOCK TABLES;

--echo Case 4: IS query under SERIALIZABLE ISOLATION + AUTO_COMMIT OFF
--echo         + LOCK TABLE + I_S query + DROP TABLE.
--echo
--echo   DROP TABLE should success. If I_S query doesn't do non-locking read,
--echo   then the DROP TABLE would block, waiting for innodb lock to be release
--echo   until transaction is committed.
SET TRANSACTION_ISOLATION='SERIALIZABLE';
SET AUTOCOMMIT=0;
LOCK TABLES t1 READ;
SELECT COUNT(*) > 0 FROM information_schema.tables;
connect (con1, localhost, root,,);
DROP TABLE t2;
connection default;
UNLOCK TABLES;
disconnect con1;
SET TRANSACTION_ISOLATION=default;
SET AUTOCOMMIT=default;

# Cleanup
DROP TABLE t1, t3;
DROP VIEW v1;
DROP FUNCTION func1;
DROP PROCEDURE proc1;
--#
-- source: t/join.test:13
CREATE TABLE t1 (S1 INT);
--#
-- source: t/join.test:14
CREATE TABLE t2 (S1 INT);
--#
-- source: t/join.test:17
SELECT * FROM t1 JOIN t2;
--#
-- source: t/join.test:18
SELECT * FROM t1 INNER JOIN t2;
--#
-- source: t/join.test:19
SELECT * from t1 JOIN t2 USING (S1);
--#
-- source: t/join.test:20
SELECT * FROM t1 INNER JOIN t2 USING (S1);
--#
-- source: t/join.test:21
SELECT * from t1 CROSS JOIN t2;
--#
-- source: t/join.test:22
SELECT * from t1 LEFT JOIN t2 USING(S1);
--#
-- source: t/join.test:23
SELECT * from t1 LEFT JOIN t2 ON(t2.S1=2);
--#
-- source: t/join.test:24
SELECT * from t1 RIGHT JOIN t2 USING(S1);
--#
-- source: t/join.test:25
SELECT * from t1 RIGHT JOIN t2 ON(t1.S1=1);
--#
-- source: t/join.test:32
create table t1 (id int primary key);
--#
-- source: t/join.test:33
create table t2 (id int);
--#
-- source: t/join.test:34
insert into t1 values (75);
--#
-- source: t/join.test:35
insert into t1 values (79);
--#
-- source: t/join.test:36
insert into t1 values (78);
--#
-- source: t/join.test:37
insert into t1 values (77);
--#
-- source: t/join.test:38
replace into t1 values (76);
--#
-- source: t/join.test:40
insert into t1 values (104);
--#
-- source: t/join.test:41
insert into t1 values (103);
--#
-- source: t/join.test:42
insert into t1 values (102);
--#
-- source: t/join.test:43
insert into t1 values (101);
--#
-- source: t/join.test:44
insert into t1 values (105);
--#
-- source: t/join.test:45
insert into t1 values (106);
--#
-- source: t/join.test:46
insert into t1 values (107);
--#
-- source: t/join.test:48
insert into t2 values (107),(75),(1000);
--#
-- source: t/join.test:51
select t1.id, t2.id from t1, t2 where t2.id = t1.id;
--#
-- source: t/join.test:53
select t1.id, count(t2.id) from t1,t2 where t2.id = t1.id group by t1.id;
--#
-- source: t/join.test:56
select t1.id, count(t2.id) from t1,t2 where t2.id = t1.id group by t2.id;
--#
-- source: t/join.test:62
select t1.id,t2.id from t2 left join t1 on t1.id>=74 and t1.id<=0 where t2.id=75 and t1.id is null;
--#
-- source: t/join.test:63
explain select t1.id,t2.id from t2 left join t1 on t1.id>=74 and t1.id<=0 where t2.id=75 and t1.id is null;
--#
-- source: t/join.test:64
explain select t1.id, t2.id from t1, t2 where t2.id = t1.id and t1.id <0 and t1.id > 0;
--#
-- source: t/join.test:71
CREATE TABLE t1 (
  id int(11) NOT NULL auto_increment,
  token varchar(100) DEFAULT '' NOT NULL,
  count int(11) DEFAULT '0' NOT NULL,
  qty int(11),
  phone char(1) DEFAULT '' NOT NULL,
  timestamp datetime DEFAULT '0000-00-00 00:00:00' NOT NULL,
  PRIMARY KEY (id),
  KEY token (token(15)),
  KEY timestamp (timestamp),
  UNIQUE token_2 (token(75),count,phone)
);
--#
-- source: t/join.test:84
INSERT INTO t1 VALUES (21,'e45703b64de71482360de8fec94c3ade',3,7800,'n','1999-12-23 17:22:21');
--#
-- source: t/join.test:85
INSERT INTO t1 VALUES (22,'e45703b64de71482360de8fec94c3ade',4,5000,'y','1999-12-23 17:22:21');
--#
-- source: t/join.test:86
INSERT INTO t1 VALUES (18,'346d1cb63c89285b2351f0ca4de40eda',3,13200,'b','1999-12-23 11:58:04');
--#
-- source: t/join.test:87
INSERT INTO t1 VALUES (17,'ca6ddeb689e1b48a04146b1b5b6f936a',4,15000,'b','1999-12-23 11:36:53');
--#
-- source: t/join.test:88
INSERT INTO t1 VALUES (16,'ca6ddeb689e1b48a04146b1b5b6f936a',3,13200,'b','1999-12-23 11:36:53');
--#
-- source: t/join.test:89
INSERT INTO t1 VALUES (26,'a71250b7ed780f6ef3185bfffe027983',5,1500,'b','1999-12-27 09:44:24');
--#
-- source: t/join.test:90
INSERT INTO t1 VALUES (24,'4d75906f3c37ecff478a1eb56637aa09',3,5400,'y','1999-12-23 17:29:12');
--#
-- source: t/join.test:91
INSERT INTO t1 VALUES (25,'4d75906f3c37ecff478a1eb56637aa09',4,6500,'y','1999-12-23 17:29:12');
--#
-- source: t/join.test:92
INSERT INTO t1 VALUES (27,'a71250b7ed780f6ef3185bfffe027983',3,6200,'b','1999-12-27 09:44:24');
--#
-- source: t/join.test:93
INSERT INTO t1 VALUES (28,'a71250b7ed780f6ef3185bfffe027983',3,5400,'y','1999-12-27 09:44:36');
--#
-- source: t/join.test:94
INSERT INTO t1 VALUES (29,'a71250b7ed780f6ef3185bfffe027983',4,17700,'b','1999-12-27 09:45:05');
--#
-- source: t/join.test:96
CREATE TABLE t2 (
  id int(11) NOT NULL auto_increment,
  category int(11) DEFAULT '0' NOT NULL,
  county int(11) DEFAULT '0' NOT NULL,
  state int(11) DEFAULT '0' NOT NULL,
  phones int(11) DEFAULT '0' NOT NULL,
  nophones int(11) DEFAULT '0' NOT NULL,
  PRIMARY KEY (id),
  KEY category (category,county,state)
);
--#
-- source: t/join.test:106
INSERT INTO t2 VALUES (3,2,11,12,5400,7800);
--#
-- source: t/join.test:107
INSERT INTO t2 VALUES (4,2,25,12,6500,11200);
--#
-- source: t/join.test:108
INSERT INTO t2 VALUES (5,1,37,6,10000,12000);
--#
-- source: t/join.test:110
select a.id, b.category as catid, b.state as stateid, b.county as countyid from t1 a, t2 b ignore index (primary) where (a.token ='a71250b7ed780f6ef3185bfffe027983') and (a.count = b.id);
--#
-- source: t/join.test:111
select a.id, b.category as catid, b.state as stateid, b.county as
countyid from t1 a, t2 b where (a.token =
'a71250b7ed780f6ef3185bfffe027983') and (a.count = b.id) order by a.id;
--#
-- source: t/join.test:120
create table t1 (a int primary key);
--#
-- source: t/join.test:122
select t1.a from t1 as t1 left join t1 as t2 using (a) left join t1 as t3 using (a) left join t1 as t4 using (a) left join t1 as t5 using (a) left join t1 as t6 using (a) left join t1 as t7 using (a) left join t1 as t8 using (a) left join t1 as t9 using (a) left join t1 as t10 using (a) left join t1 as t11 using (a) left join t1 as t12 using (a) left join t1 as t13 using (a) left join t1 as t14 using (a) left join t1 as t15 using (a) left join t1 as t16 using (a) left join t1 as t17 using (a) left join t1 as t18 using (a) left join t1 as t19 using (a) left join t1 as t20 using (a) left join t1 as t21 using (a) left join t1 as t22 using (a) left join t1 as t23 using (a) left join t1 as t24 using (a) left join t1 as t25 using (a) left join t1 as t26 using (a) left join t1 as t27 using (a) left join t1 as t28 using (a) left join t1 as t29 using (a) left join t1 as t30 using (a) left join t1 as t31 using (a);
--#
-- source: t/join.test:125
select t1.a from t1 as t1 left join t1 as t2 using (a) left join t1 as t3 using (a) left join t1 as t4 using (a) left join t1 as t5 using (a) left join t1 as t6 using (a) left join t1 as t7 using (a) left join t1 as t8 using (a) left join t1 as t9 using (a) left join t1 as t10 using (a) left join t1 as t11 using (a) left join t1 as t12 using (a) left join t1 as t13 using (a) left join t1 as t14 using (a) left join t1 as t15 using (a) left join t1 as t16 using (a) left join t1 as t17 using (a) left join t1 as t18 using (a) left join t1 as t19 using (a) left join t1 as t20 using (a) left join t1 as t21 using (a) left join t1 as t22 using (a) left join t1 as t23 using (a) left join t1 as t24 using (a) left join t1 as t25 using (a) left join t1 as t26 using (a) left join t1 as t27 using (a) left join t1 as t28 using (a) left join t1 as t29 using (a) left join t1 as t30 using (a) left join t1 as t31 using (a) left join t1 as t32 using (a) left join t1 as t33 using (a) left join t1 as t34 using (a) left join t1 as t35 using (a) left join t1 as t36 using (a) left join t1 as t37 using (a) left join t1 as t38 using (a) left join t1 as t39 using (a) left join t1 as t40 using (a) left join t1 as t41 using (a) left join t1 as t42 using (a) left join t1 as t43 using (a) left join t1 as t44 using (a) left join t1 as t45 using (a) left join t1 as t46 using (a) left join t1 as t47 using (a) left join t1 as t48 using (a) left join t1 as t49 using (a) left join t1 as t50 using (a) left join t1 as t51 using (a) left join t1 as t52 using (a) left join t1 as t53 using (a) left join t1 as t54 using (a) left join t1 as t55 using (a) left join t1 as t56 using (a) left join t1 as t57 using (a) left join t1 as t58 using (a) left join t1 as t59 using (a) left join t1 as t60 using (a) left join t1 as t61 using (a) left join t1 as t62 using (a) left join t1 as t63 using (a) left join t1 as t64 using (a) left join t1 as t65 using (a);
--#
-- source: t/join.test:126
select a from t1 as t1 left join t1 as t2 using (a) left join t1 as t3 using (a) left join t1 as t4 using (a) left join t1 as t5 using (a) left join t1 as t6 using (a) left join t1 as t7 using (a) left join t1 as t8 using (a) left join t1 as t9 using (a) left join t1 as t10 using (a) left join t1 as t11 using (a) left join t1 as t12 using (a) left join t1 as t13 using (a) left join t1 as t14 using (a) left join t1 as t15 using (a) left join t1 as t16 using (a) left join t1 as t17 using (a) left join t1 as t18 using (a) left join t1 as t19 using (a) left join t1 as t20 using (a) left join t1 as t21 using (a) left join t1 as t22 using (a) left join t1 as t23 using (a) left join t1 as t24 using (a) left join t1 as t25 using (a) left join t1 as t26 using (a) left join t1 as t27 using (a) left join t1 as t28 using (a) left join t1 as t29 using (a) left join t1 as t30 using (a) left join t1 as t31 using (a);
--#
-- source: t/join.test:129
select a from t1 as t1 left join t1 as t2 using (a) left join t1 as t3 using (a) left join t1 as t4 using (a) left join t1 as t5 using (a) left join t1 as t6 using (a) left join t1 as t7 using (a) left join t1 as t8 using (a) left join t1 as t9 using (a) left join t1 as t10 using (a) left join t1 as t11 using (a) left join t1 as t12 using (a) left join t1 as t13 using (a) left join t1 as t14 using (a) left join t1 as t15 using (a) left join t1 as t16 using (a) left join t1 as t17 using (a) left join t1 as t18 using (a) left join t1 as t19 using (a) left join t1 as t20 using (a) left join t1 as t21 using (a) left join t1 as t22 using (a) left join t1 as t23 using (a) left join t1 as t24 using (a) left join t1 as t25 using (a) left join t1 as t26 using (a) left join t1 as t27 using (a) left join t1 as t28 using (a) left join t1 as t29 using (a) left join t1 as t30 using (a) left join t1 as t31 using (a) left join t1 as t32 using (a) left join t1 as t33 using (a) left join t1 as t34 using (a) left join t1 as t35 using (a) left join t1 as t36 using (a) left join t1 as t37 using (a) left join t1 as t38 using (a) left join t1 as t39 using (a) left join t1 as t40 using (a) left join t1 as t41 using (a) left join t1 as t42 using (a) left join t1 as t43 using (a) left join t1 as t44 using (a) left join t1 as t45 using (a) left join t1 as t46 using (a) left join t1 as t47 using (a) left join t1 as t48 using (a) left join t1 as t49 using (a) left join t1 as t50 using (a) left join t1 as t51 using (a) left join t1 as t52 using (a) left join t1 as t53 using (a) left join t1 as t54 using (a) left join t1 as t55 using (a) left join t1 as t56 using (a) left join t1 as t57 using (a) left join t1 as t58 using (a) left join t1 as t59 using (a) left join t1 as t60 using (a) left join t1 as t61 using (a) left join t1 as t62 using (a) left join t1 as t63 using (a) left join t1 as t64 using (a) left join t1 as t65 using (a);
--#
-- source: t/join.test:137
CREATE TABLE t1 (
  a int(11) NOT NULL,
  b int(11) NOT NULL,
  PRIMARY KEY  (a,b)
) ENGINE=MyISAM;
--#
-- source: t/join.test:143
INSERT INTO t1 VALUES (1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(2,3);
--#
-- source: t/join.test:145
CREATE TABLE t2 (
  a int(11) default NULL
) ENGINE=MyISAM;
--#
-- source: t/join.test:148
INSERT INTO t2 VALUES (2),(3);
--#
-- source: t/join.test:149
SELECT t1.a,t2.a,b FROM t1,t2 WHERE t1.a=t2.a AND (t1.a=1 OR t1.a=2) AND b>=1 AND b<=3;
--#
-- source: t/join.test:156
CREATE TABLE t1 (d DATE NOT NULL);
--#
-- source: t/join.test:157
CREATE TABLE t2 (d DATE NOT NULL);
--#
-- source: t/join.test:158
INSERT INTO t1 (d) VALUES ('2001-08-01'),('1000-01-01');
--#
-- source: t/join.test:159
SELECT * FROM t1 LEFT JOIN t2 USING (d) WHERE t2.d IS NULL;
--#
-- source: t/join.test:160
SELECT * FROM t1 LEFT JOIN t2 USING (d) WHERE d IS NULL;
--#
-- source: t/join.test:161
SELECT * from t1 WHERE t1.d IS NULL;
--#
-- source: t/join.test:162
SELECT * FROM t1 WHERE 1/0 IS NULL;
--#
-- source: t/join.test:168
CREATE TABLE t1 (
  Document_ID varchar(50) NOT NULL default '',
  Contractor_ID varchar(6) NOT NULL default '',
  Language_ID char(3) NOT NULL default '',
  Expiration_Date datetime default NULL,
  Publishing_Date datetime default NULL,
  Title text,
  Column_ID varchar(50) NOT NULL default '',
  PRIMARY KEY  (Language_ID,Document_ID,Contractor_ID)
);
--#
-- source: t/join.test:179
INSERT INTO t1 VALUES ('xep80','1','ger','2001-12-31 20:00:00','2001-11-12 10:58:00','Kartenbestellung - jetzt auch online','anle'),('','999998','',NULL,NULL,NULL,'');
--#
-- source: t/join.test:181
CREATE TABLE t2 (
  Contractor_ID char(6) NOT NULL default '',
  Language_ID char(3) NOT NULL default '',
  Document_ID char(50) NOT NULL default '',
  CanRead char(1) default NULL,
  Customer_ID int(11) NOT NULL default '0',
  PRIMARY KEY  (Contractor_ID,Language_ID,Document_ID,Customer_ID)
);
--#
-- source: t/join.test:190
INSERT INTO t2 VALUES ('5','ger','xep80','1',999999),('1','ger','xep80','1',999999);
--#
-- source: t/join.test:191
CREATE TABLE t3 (
  Language_ID char(3) NOT NULL default '',
  Column_ID char(50) NOT NULL default '',
  Contractor_ID char(6) NOT NULL default '',
  CanRead char(1) default NULL,
  Active char(1) default NULL,
  PRIMARY KEY  (Language_ID,Column_ID,Contractor_ID)
);
--#
-- source: t/join.test:199
INSERT INTO t3 VALUES ('ger','home','1','1','1'),('ger','Test','1','0','0'),('ger','derclu','1','0','0'),('ger','clubne','1','0','0'),('ger','philos','1','0','0'),('ger','clubko','1','0','0'),('ger','clubim','1','1','1'),('ger','progra','1','0','0'),('ger','progvo','1','0','0'),('ger','progsp','1','0','0'),('ger','progau','1','0','0'),('ger','progku','1','0','0'),('ger','progss','1','0','0'),('ger','nachl','1','0','0'),('ger','mitgli','1','0','0'),('ger','mitsu','1','0','0'),('ger','mitbus','1','0','0'),('ger','ergmar','1','1','1'),('ger','home','4','1','1'),('ger','derclu','4','1','1'),('ger','clubne','4','0','0'),('ger','philos','4','1','1'),('ger','clubko','4','1','1'),('ger','clubim','4','1','1'),('ger','progra','4','1','1'),('ger','progvo','4','1','1'),('ger','progsp','4','1','1'),('ger','progau','4','0','0'),('ger','progku','4','1','1'),('ger','progss','4','1','1'),('ger','nachl','4','1','1'),('ger','mitgli','4','0','0'),('ger','mitsu','4','0','0'),('ger','mitbus','4','0','0'),('ger','ergmar','4','1','1'),('ger','progra2','1','0','0'),('ger','archiv','4','1','1'),('ger','anmeld','4','1','1'),('ger','thema','4','1','1'),('ger','edito','4','1','1'),('ger','madis','4','1','1'),('ger','enma','4','1','1'),('ger','madis','1','1','1'),('ger','enma','1','1','1'),('ger','vorsch','4','0','0'),('ger','veranst','4','0','0'),('ger','anle','4','1','1'),('ger','redak','4','1','1'),('ger','nele','4','1','1'),('ger','aukt','4','1','1'),('ger','callcenter','4','1','1'),('ger','anle','1','0','0');
--#
-- source: t/join.test:200
delete from t1 where Contractor_ID='999998';
--#
-- source: t/join.test:201
insert into t1 (Contractor_ID) Values ('999998');
--#
-- source: t/join.test:202
SELECT DISTINCT COUNT(t1.Title) FROM t1,
t2, t3 WHERE 
t1.Document_ID='xep80' AND t1.Contractor_ID='1' AND 
t1.Language_ID='ger' AND '2001-12-21 23:14:24' >= 
Publishing_Date AND '2001-12-21 23:14:24' <= Expiration_Date AND 
t1.Document_ID = t2.Document_ID AND 
t1.Language_ID = t2.Language_ID AND 
t1.Contractor_ID = t2.Contractor_ID AND ( 
t2.Customer_ID = '4'  OR 
t2.Customer_ID = '999999'  OR 
t2.Customer_ID = '1' )AND t2.CanRead 
= '1'  AND t1.Column_ID=t3.Column_ID AND 
t1.Language_ID=t3.Language_ID AND ( 
t3.Contractor_ID = '4'  OR 
t3.Contractor_ID = '999999'  OR 
t3.Contractor_ID = '1') AND 
t3.CanRead='1' AND t3.Active='1';
--#
-- source: t/join.test:242
CREATE TABLE t1 (
  t1_id int(11) default NULL,
  t2_id int(11) default NULL,
  type enum('Cost','Percent') default NULL,
  cost_unit enum('Cost','Unit') default NULL,
  min_value double default NULL,
  max_value double default NULL,
  t3_id int(11) default NULL,
  item_id int(11) default NULL
) ENGINE=MyISAM;
--#
-- source: t/join.test:252
INSERT INTO t1 VALUES (12,5,'Percent','Cost',-1,0,-1,-1),(14,4,'Percent','Cost',-1,0,-1,-1),(18,5,'Percent','Cost',-1,0,-1,-1),(19,4,'Percent','Cost',-1,0,-1,-1),(20,5,'Percent','Cost',100,-1,22,291),(21,5,'Percent','Cost',100,-1,18,291),(22,1,'Percent','Cost',100,-1,6,291),(23,1,'Percent','Cost',100,-1,21,291),(24,1,'Percent','Cost',100,-1,9,291),(25,1,'Percent','Cost',100,-1,4,291),(26,1,'Percent','Cost',100,-1,20,291),(27,4,'Percent','Cost',100,-1,7,202),(28,1,'Percent','Cost',50,-1,-1,137),(29,2,'Percent','Cost',100,-1,4,354),(30,2,'Percent','Cost',100,-1,9,137),(93,2,'Cost','Cost',-1,10000000,-1,-1);
--#
-- source: t/join.test:253
CREATE TABLE t2 (
  id int(10) unsigned NOT NULL auto_increment,
  name varchar(255) default NULL,
  PRIMARY KEY  (id)
) ENGINE=MyISAM;
--#
-- source: t/join.test:258
INSERT INTO t2 VALUES (1,'s1'),(2,'s2'),(3,'s3'),(4,'s4'),(5,'s5');
--#
-- source: t/join.test:260
select t1.*, t2.*  from t1, t2 where t2.id=t1.t2_id limit 2;
--#
-- source: t/join.test:267
CREATE TABLE t1 (
  siteid varchar(25) NOT NULL default '',
  emp_id varchar(30) NOT NULL default '',
  rate_code varchar(10) default NULL,
  UNIQUE KEY site_emp (siteid,emp_id),
  KEY siteid (siteid)
) ENGINE=MyISAM;
--#
-- source: t/join.test:274
INSERT INTO t1 VALUES ('rivercats','psmith','cust'), ('rivercats','KWalker','cust');
--#
-- source: t/join.test:275
CREATE TABLE t2 (
  siteid varchar(25) NOT NULL default '',
  rate_code varchar(10) NOT NULL default '',
  base_rate float NOT NULL default '0',
  PRIMARY KEY  (siteid,rate_code),
  FULLTEXT KEY rate_code (rate_code)
) ENGINE=MyISAM;
--#
-- source: t/join.test:282
INSERT INTO t2 VALUES ('rivercats','cust',20);
--#
-- source: t/join.test:283
SELECT emp.rate_code, lr.base_rate FROM t1 AS emp LEFT JOIN t2 AS lr USING (siteid, rate_code) WHERE emp.emp_id = 'psmith' AND lr.siteid = 'rivercats';
--#
-- source: t/join.test:284
SELECT emp.rate_code, lr.base_rate FROM t1 AS emp LEFT JOIN t2 AS lr USING (siteid, rate_code) WHERE lr.siteid = 'rivercats' AND emp.emp_id = 'psmith';
--#
-- source: t/join.test:285
SELECT rate_code, lr.base_rate FROM t1 AS emp LEFT JOIN t2 AS lr USING (siteid, rate_code) WHERE emp.emp_id = 'psmith' AND siteid = 'rivercats';
--#
-- source: t/join.test:286
SELECT rate_code, lr.base_rate FROM t1 AS emp LEFT JOIN t2 AS lr USING (siteid, rate_code) WHERE siteid = 'rivercats' AND emp.emp_id = 'psmith';
--#
-- source: t/join.test:293
CREATE TABLE t1 (ID INTEGER NOT NULL PRIMARY KEY, Value1 VARCHAR(255));
--#
-- source: t/join.test:294
CREATE TABLE t2 (ID INTEGER NOT NULL PRIMARY KEY, Value2 VARCHAR(255));
--#
-- source: t/join.test:295
INSERT INTO t1 VALUES (1, 'A');
--#
-- source: t/join.test:296
INSERT INTO t2 VALUES (1, 'B');
--#
-- source: t/join.test:298
SELECT * FROM t1 NATURAL JOIN t2 WHERE 1 AND (Value1 = 'A' AND Value2 <> 'B');
--#
-- source: t/join.test:299
SELECT * FROM t1 NATURAL JOIN t2 WHERE 1 AND Value1 = 'A' AND Value2 <> 'B';
--#
-- source: t/join.test:300
SELECT * FROM t1 NATURAL JOIN t2 WHERE (Value1 = 'A' AND Value2 <> 'B') AND 1;
--#
-- source: t/join.test:308
CREATE TABLE t2 (b int);
--#
-- source: t/join.test:309
CREATE TABLE t3 (c int);
--#
-- source: t/join.test:310
SELECT * FROM t1 NATURAL JOIN t2 NATURAL JOIN t3;
--#
-- source: t/join.test:319
create table t3 (i int);
--#
-- source: t/join.test:321
insert into t2 values(2),(3);
--#
-- source: t/join.test:322
insert into t3 values (2),(4);
--#
-- source: t/join.test:325
select * from t1 natural left join t2;
--#
-- source: t/join.test:327
select * from t1 left join t2 on (t1.i=t2.i);
--#
-- source: t/join.test:329
select * from t1 natural left join t2 natural left join t3;
--#
-- source: t/join.test:331
select * from t1 left join t2 on (t1.i=t2.i) left join t3 on (t2.i=t3.i);
--#
-- source: t/join.test:333
select * from t3 natural right join t2;
--#
-- source: t/join.test:334
select * from t3 right join t2 on (t3.i=t2.i);
--#
-- source: t/join.test:336
select * from t3 natural right join t2 natural right join t1;
--#
-- source: t/join.test:338
select * from t3 right join t2 on (t3.i=t2.i) right join t1 on (t2.i=t1.i);
--#
-- source: t/join.test:340
select * from t1,t2 natural left join t3 order by t1.i,t2.i,t3.i;
--#
-- source: t/join.test:341
select * from t1,t2 left join t3 on (t2.i=t3.i) order by t1.i,t2.i,t3.i;
--#
-- source: t/join.test:342
select t1.i,t2.i,t3.i from t2 natural left join t3,t1 order by t1.i,t2.i,t3.i;
--#
-- source: t/join.test:343
select t1.i,t2.i,t3.i from t2 left join t3 on (t2.i=t3.i),t1 order by t1.i,t2.i,t3.i;
--#
-- source: t/join.test:345
select * from t1,t2 natural right join t3 order by t1.i,t2.i,t3.i;
--#
-- source: t/join.test:346
select * from t1,t2 right join t3 on (t2.i=t3.i) order by t1.i,t2.i,t3.i;
--#
-- source: t/join.test:347
select t1.i,t2.i,t3.i from t2 natural right join t3,t1 order by t1.i,t2.i,t3.i;
--#
-- source: t/join.test:348
select t1.i,t2.i,t3.i from t2 right join t3 on (t2.i=t3.i),t1 order by t1.i,t2.i,t3.i;
--#
-- source: t/join.test:354
CREATE TABLE t1 (a int, b int default 0, c int default 1);
--#
-- source: t/join.test:356
INSERT INTO t1 (a) VALUES (1),(2),(3),(4),(5),(6),(7),(8);
--#
-- source: t/join.test:357
INSERT INTO t1 (a) SELECT a + 8 FROM t1;
--#
-- source: t/join.test:358
INSERT INTO t1 (a) SELECT a + 16 FROM t1;
--#
-- source: t/join.test:360
CREATE TABLE t2 (a int, d int, e int default 0);
--#
-- source: t/join.test:362
INSERT INTO t2 (a, d) VALUES (1,1),(2,2),(3,3),(4,4);
--#
-- source: t/join.test:363
INSERT INTO t2 (a, d) SELECT a+4, a+4 FROM t2;
--#
-- source: t/join.test:364
INSERT INTO t2 (a, d) SELECT a+8, a+8 FROM t2;
--#
-- source: t/join.test:367
EXPLAIN
SELECT STRAIGHT_JOIN t2.e FROM t1,t2 WHERE t2.d=1 AND t1.b=t2.e
  ORDER BY t1.b, t1.c;
--#
-- source: t/join.test:370
SELECT STRAIGHT_JOIN t2.e FROM t1,t2 WHERE t2.d=1 AND t1.b=t2.e
  ORDER BY t1.b, t1.c;
--#
-- source: t/join.test:386
create table t1 (c int, b int);
--#
-- source: t/join.test:388
create table t3 (b int, c int);
--#
-- source: t/join.test:389
create table t4 (y int, c int);
--#
-- source: t/join.test:390
create table t5 (y int, z int);
--#
-- source: t/join.test:391
create table t6 (a int, c int);
--#
-- source: t/join.test:393
insert into t1 values (10,1);
--#
-- source: t/join.test:394
insert into t1 values (3 ,1);
--#
-- source: t/join.test:395
insert into t1 values (3 ,2);
--#
-- source: t/join.test:396
insert into t2 values (2, 1);
--#
-- source: t/join.test:397
insert into t3 values (1, 3);
--#
-- source: t/join.test:398
insert into t3 values (1,10);
--#
-- source: t/join.test:399
insert into t4 values (11,3);
--#
-- source: t/join.test:400
insert into t4 values (2, 3);
--#
-- source: t/join.test:401
insert into t5 values (11,4);
--#
-- source: t/join.test:402
insert into t6 values (2, 3);
--#
-- source: t/join.test:437
select * from (t1 natural join t2) natural join (t3 natural join t4);
--#
-- source: t/join.test:439
select * from (t1 natural join t2) natural left join (t3 natural join t4);
--#
-- source: t/join.test:441
select * from (t3 natural join t4) natural right join (t1 natural join t2);
--#
-- source: t/join.test:443
select * from (t1 natural left join t2) natural left join (t3 natural left join t4);
--#
-- source: t/join.test:445
select * from (t4 natural right join t3) natural right join (t2 natural right join t1);
--#
-- source: t/join.test:447
select * from t1 natural join t2 natural join t3 natural join t4;
--#
-- source: t/join.test:449
select * from ((t1 natural join t2) natural join t3) natural join t4;
--#
-- source: t/join.test:451
select * from t1 natural join (t2 natural join (t3 natural join t4));
--#
-- source: t/join.test:456
select * from t5 natural right join (t4 natural right join ((t2 natural right join t1) natural right join t3));
--#
-- source: t/join.test:458
select * from (t1 natural join t2), (t3 natural join t4);
--#
-- source: t/join.test:461
select * from t5 natural join ((t1 natural join t2), (t3 natural join t4));
--#
-- source: t/join.test:463
select * from  ((t1 natural join t2),  (t3 natural join t4)) natural join t5;
--#
-- source: t/join.test:465
select * from t5 natural join ((t1 natural join t2) cross join (t3 natural join t4));
--#
-- source: t/join.test:467
select * from  ((t1 natural join t2) cross join (t3 natural join t4)) natural join t5;
--#
-- source: t/join.test:470
select * from (t1 join t2 using (b)) join (t3 join t4 using (c)) using (c);
--#
-- source: t/join.test:472
select * from (t1 join t2 using (b)) natural join (t3 join t4 using (c));
--#
-- source: t/join.test:476
select a,b,c from (t1 natural join t2) natural join (t3 natural join t4)
where b + 1 = y or b + 10 = y group by b,c,a having min(b) < max(y) order by a;
--#
-- source: t/join.test:478
select * from (t1 natural join t2) natural left join (t3 natural join t4)
where b + 1 = y or b + 10 = y group by b,c,a,y having min(b) < max(y) order by a, y;
--#
-- source: t/join.test:480
select * from (t3 natural join t4) natural right join (t1 natural join t2)
where b + 1 = y or b + 10 = y group by b,c,a,y having min(b) < max(y) order by a, y;
--#
-- source: t/join.test:484
select * from t1 natural join t2 where t1.c > t2.a;
--#
-- source: t/join.test:485
select * from t1 natural join t2 where t1.b > t2.b;
--#
-- source: t/join.test:487
select * from t1 natural left join (t4 natural join t5) where t5.z is not NULL;
--#
-- source: t/join.test:491
select * from t1 join (t2 join t4 on b + 1 = y) on t1.c = t4.c;
--#
-- source: t/join.test:493
select * from (t2 join t4 on b + 1 = y) join t1 on t1.c = t4.c;
--#
-- source: t/join.test:495
select * from t1 natural join (t2 join t4 on b + 1 = y);
--#
-- source: t/join.test:497
select * from (t1 cross join t2) join (t3 cross join t4) on (a < y and t2.b < t3.c);
--#
-- source: t/join.test:501
select * from (t1, t2) join (t3, t4) on (a < y and t2.b < t3.c);
--#
-- source: t/join.test:503
select * from (t1 natural join t2) join (t3 natural join t4) on a = y;
--#
-- source: t/join.test:505
select * from ((t3 join (t1 join t2 on c > a) on t3.b < t2.a) join t4 on y > t1.c) join t5 on z = t1.b + 3;
--#
-- source: t/join.test:509
select * from t1 natural join t2 where t1.b > 0;
--#
-- source: t/join.test:511
select * from t1 natural join (t4 natural join t5) where t4.y > 7;
--#
-- source: t/join.test:513
select * from (t4 natural join t5) natural join t1 where t4.y > 7;
--#
-- source: t/join.test:515
select * from t1 natural left join (t4 natural join t5) where t4.y > 7;
--#
-- source: t/join.test:517
select * from (t4 natural join t5) natural right join t1 where t4.y > 7;
--#
-- source: t/join.test:519
select * from (t1 natural join t2) join (t3 natural join t4) on t1.b = t3.b;
--#
-- source: t/join.test:522
select t1.*, t2.* from t1 natural join t2;
--#
-- source: t/join.test:524
select t1.*, t2.*, t3.*, t4.* from (t1 natural join t2) natural join (t3 natural join t4);
--#
-- source: t/join.test:528
select * from (select * from t1 natural join t2) as t12
              natural join
              (select * from t3 natural join t4) as t34;
--#
-- source: t/join.test:532
select * from (select * from t1 natural join t2) as t12
              natural left join
              (select * from t3 natural join t4) as t34;
--#
-- source: t/join.test:536
select * from (select * from t3 natural join t4) as t34
              natural right join
              (select * from t1 natural join t2) as t12;
--#
-- source: t/join.test:542
select * from v1a;
--#
-- source: t/join.test:544
select * from v1b;
--#
-- source: t/join.test:546
select * from v1c;
--#
-- source: t/join.test:548
select * from v1d;
--#
-- source: t/join.test:550
select * from v2a;
--#
-- source: t/join.test:552
select * from v2b;
--#
-- source: t/join.test:554
select * from v3a;
--#
-- source: t/join.test:556
select * from v3b;
--#
-- source: t/join.test:558
select * from v4;
--#
-- source: t/join.test:560
select * from v1a natural join v2a;
--#
-- source: t/join.test:561
select v2a.* from v1a natural join v2a;
--#
-- source: t/join.test:563
select * from v1b join v2a on v1b.b = v2a.c;
--#
-- source: t/join.test:565
select * from v1c join v2a on v1c.b = v2a.c;
--#
-- source: t/join.test:567
select * from v1d join v2a on v1d.a = v2a.c;
--#
-- source: t/join.test:569
select * from v1a join (t3 natural join t4) on a = y;
--#
-- source: t/join.test:580
select * from t1 natural join (t3 cross join t4);
--#
-- source: t/join.test:583
select * from (t3 cross join t4) natural join t1;
--#
-- source: t/join.test:585
select * from t1 join (t2, t3) using (b);
--#
-- source: t/join.test:587
select * from ((t1 natural join t2), (t3 natural join t4)) natural join t6;
--#
-- source: t/join.test:591
select * from t6 natural join ((t1 natural join t2),  (t3 natural join t4));
--#
-- source: t/join.test:593
select * from (t1 join t2 on t1.b=t2.b) natural join (t3 natural join t4);
--#
-- source: t/join.test:595
select * from  (t3 natural join t4) natural join (t1 join t2 on t1.b=t2.b);
--#
-- source: t/join.test:598
select * from (t3 join (t4 natural join t5) on (b < z))
              natural join
              (t1 natural join t2);
--#
-- source: t/join.test:602
select * from (t1 natural join t2) natural join (t3 join (t4 natural join t5) on (b < z));
--#
-- source: t/join.test:605
select t1.b from v1a;
--#
-- source: t/join.test:607
select * from v1a join v1b on t1.b = t2.b;
--#
-- source: t/join.test:615
select 
 statistics.TABLE_NAME, statistics.COLUMN_NAME, statistics.TABLE_CATALOG, statistics.TABLE_SCHEMA, statistics.NON_UNIQUE, statistics.INDEX_SCHEMA, statistics.INDEX_NAME, statistics.SEQ_IN_INDEX, statistics.COLLATION, statistics.SUB_PART, statistics.PACKED, statistics.NULLABLE, statistics.INDEX_TYPE, statistics.COMMENT, 
 columns.TABLE_CATALOG, columns.TABLE_SCHEMA, columns.COLUMN_DEFAULT, columns.IS_NULLABLE, columns.DATA_TYPE, columns.CHARACTER_MAXIMUM_LENGTH, columns.CHARACTER_OCTET_LENGTH, columns.NUMERIC_PRECISION, columns.NUMERIC_SCALE, columns.CHARACTER_SET_NAME, columns.COLLATION_NAME, columns.COLUMN_TYPE, columns.COLUMN_KEY, columns.EXTRA, columns.PRIVILEGES, columns.COLUMN_COMMENT
 from information_schema.statistics join information_schema.columns using(table_name,column_name) where table_name='user';
--#
-- source: t/join.test:624
drop table t5;
--#
-- source: t/join.test:625
drop table t6;
--#
-- source: t/join.test:627
drop view v1a;
--#
-- source: t/join.test:628
drop view v1b;
--#
-- source: t/join.test:629
drop view v1c;
--#
-- source: t/join.test:630
drop view v1d;
--#
-- source: t/join.test:631
drop view v2a;
--#
-- source: t/join.test:632
drop view v2b;
--#
-- source: t/join.test:633
drop view v3a;
--#
-- source: t/join.test:634
drop view v3b;
--#
-- source: t/join.test:635
drop view v4;
--#
-- source: t/join.test:641
create table t1 (a1 int, a2 int);
--#
-- source: t/join.test:642
create table t2 (a1 int, b int);
--#
-- source: t/join.test:643
create table t3 (c1 int, c2 int);
--#
-- source: t/join.test:644
create table t4 (c2 int);
--#
-- source: t/join.test:651
select * from t1 join t2 using (a1) join t3 on b=c1 join t4 using (c2);
--#
-- source: t/join.test:652
select * from t3 join (t1 join t2 using (a1)) on b=c1 join t4 using (c2);
--#
-- source: t/join.test:653
select a2 from t1 join t2 using (a1) join t3 on b=c1 join t4 using (c2);
--#
-- source: t/join.test:654
select a2 from t3 join (t1 join t2 using (a1)) on b=c1 join t4 using (c2);
--#
-- source: t/join.test:655
select a2 from ((t1 join t2 using (a1)) join t3 on b=c1) join t4 using (c2);
--#
-- source: t/join.test:656
select a2 from ((t1 natural join t2) join t3 on b=c1) natural join t4;
--#
-- source: t/join.test:669
insert into t1 values (3,2);
--#
-- source: t/join.test:671
insert into t3 values (2,3);
--#
-- source: t/join.test:672
insert into t4 values (1,3);
--#
-- source: t/join.test:673
insert into t5 values (1,4);
--#
-- source: t/join.test:681
select * from ((t3 natural join (t1 natural join t2)) natural join t4)
  natural join t5;
--#
-- source: t/join.test:691
CREATE TABLE t1 (ID INTEGER, Name VARCHAR(50));
--#
-- source: t/join.test:692
CREATE TABLE t2 (Test_ID INTEGER);
--#
-- source: t/join.test:693
CREATE VIEW v1 (Test_ID, Description) AS SELECT ID, Name FROM t1;
--#
-- source: t/join.test:695
CREATE TABLE tv1 SELECT Description AS Name FROM v1 JOIN t2
 USING (Test_ID);
--#
-- source: t/join.test:698
CREATE TABLE tv2 SELECT Description AS Name FROM v1 JOIN t2
 ON v1.Test_ID = t2.Test_ID;
--#
-- source: t/join.test:703
DROP TABLE t1,t2,tv1,tv2;
--#
-- source: t/join.test:708
insert into t1 values 
  (NULL, 1),
  (NULL, 2),
  (NULL, 3),
  (NULL, 4);
--#
-- source: t/join.test:714
create table t2 (a int not null, primary key(a));
--#
-- source: t/join.test:715
insert into t2 values (0),(1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/join.test:717
create table t3 (a int not null, primary key(a));
--#
-- source: t/join.test:718
insert into t3 values (0),(1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/join.test:721
select * from t1, t2, t3 where t3.a=t1.a and t2.a=t1.b;
--#
-- source: t/join.test:722
explain select * from t1, t2, t3 where t3.a=t1.a and t2.a=t1.b;
--#
-- source: t/join.test:732
insert into t1 values (0),(1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/join.test:734
create table t2 (a int, b int, filler char(100), key(a), key(b));
--#
-- source: t/join.test:735
create table t3 (a int, b int, filler char(100), key(a), key(b));
--#
-- source: t/join.test:737
insert into t2 
  select @a:= A.a + 10*(B.a + 10*C.a), @a, 'filler' from t1 A, t1 B, t1 C;
--#
-- source: t/join.test:739
insert into t3 select * from t2 where a < 800;
--#
-- source: t/join.test:742
explain select * from t2,t3 where t2.a < 400 and t2.b=t3.b;
--#
-- source: t/join.test:751
create table t2 (a int, b int, primary key(a));
--#
-- source: t/join.test:752
insert into t2 select @v:=A.a+10*B.a, @v  from t1 A, t1 B;
--#
-- source: t/join.test:758
select 'The cost of accessing t1 (dont care if it changes' '^';
--#
-- source: t/join.test:760
select 'vv: Following query must use ALL(t1), eq_ref(A), eq_ref(B): vv' Z;
--#
-- source: t/join.test:762
explain select * from t1, t2 a, t2 b where a.a = t1.a and b.a=a.b;
--#
-- source: t/join.test:765
select '^^: The above should be ~= 8 + cost(select * from t1). Value less than 8 is an error' Z;
--#
-- source: t/join.test:777
CREATE TABLE t2 (c INT PRIMARY KEY, d INT);
--#
-- source: t/join.test:779
INSERT INTO t1 VALUES(1,NULL),(2,NULL),(3,NULL),(4,NULL);
--#
-- source: t/join.test:780
INSERT INTO t1 SELECT a + 4, b FROM t1;
--#
-- source: t/join.test:781
INSERT INTO t1 SELECT a + 8, b FROM t1;
--#
-- source: t/join.test:782
INSERT INTO t1 SELECT a + 16, b FROM t1;
--#
-- source: t/join.test:783
INSERT INTO t1 SELECT a + 32, b FROM t1;
--#
-- source: t/join.test:784
INSERT INTO t1 SELECT a + 64, b FROM t1;
--#
-- source: t/join.test:785
INSERT INTO t2 SELECT a, b FROM t1;
--#
-- source: t/join.test:788
EXPLAIN SELECT * FROM t1 JOIN t2 ON b=c ORDER BY a LIMIT 2;
--#
-- source: t/join.test:789
EXPLAIN SELECT * FROM t1 JOIN t2 ON a=c ORDER BY a LIMIT 2;
--#
-- source: t/join.test:790
SELECT * FROM t1 JOIN t2 ON b=c ORDER BY a LIMIT 2;
--#
-- source: t/join.test:791
SELECT * FROM t1 JOIN t2 ON a=c ORDER BY a LIMIT 2;
--#
-- source: t/join.test:794
EXPLAIN SELECT * FROM t1 JOIN t2 ON b=c ORDER BY a;
--#
-- source: t/join.test:795
EXPLAIN SELECT * FROM t1 JOIN t2 ON a=c ORDER BY a;
--#
-- source: t/join.test:796
SELECT * FROM t1 JOIN t2 ON b=c ORDER BY a;
--#
-- source: t/join.test:797
SELECT * FROM t1 JOIN t2 ON a=c ORDER BY a;
--#
-- source: t/join.test:799
DROP TABLE IF EXISTS t1,t2;
--#
-- source: t/join.test:807
CREATE TABLE t3 (a INT, INDEX (a));
--#
-- source: t/join.test:808
CREATE TABLE t4 (a INT);
--#
-- source: t/join.test:809
CREATE TABLE t5 (a INT);
--#
-- source: t/join.test:810
CREATE TABLE t6 (a INT);
--#
-- source: t/join.test:812
INSERT INTO t1 VALUES (1), (1), (1);
--#
-- source: t/join.test:814
INSERT INTO t2 VALUES
(2), (2), (2), (2), (2), (2), (2), (2), (2), (2);
--#
-- source: t/join.test:817
INSERT INTO t3 VALUES
(3), (3), (3), (3), (3), (3), (3), (3), (3), (3);
--#
-- source: t/join.test:820
EXPLAIN
SELECT * 
FROM 
  t1 JOIN t2 ON t1.a = t2.a 
  LEFT JOIN 
  (
   (
    t3 LEFT JOIN t4 ON t3.a = t4.a
   ) 
   LEFT JOIN 
   (
     t5 LEFT JOIN t6 ON t5.a = t6.a
   ) 
   ON t4.a = t5.a
  ) 
  ON t1.a = t3.a;
--#
-- source: t/join.test:837
SELECT * 
FROM 
  t1 JOIN t2 ON t1.a = t2.a 
  LEFT JOIN 
  (
   (
    t3 LEFT JOIN t4 ON t3.a = t4.a
   ) 
   LEFT JOIN 
   (
     t5 LEFT JOIN t6 ON t5.a = t6.a
   ) 
   ON t4.a = t5.a
  ) 
  ON t1.a = t3.a;
--#
-- source: t/join.test:853
DROP TABLE t1,t2,t3,t4,t5,t6;
--#
-- source: t/join.test:861
CREATE VIEW v1 AS SELECT 1 FROM t1 LEFT JOIN t1 AS t2 on 1=1;
--#
-- source: t/join.test:862
EXPLAIN
SELECT 1 FROM v1 right join v1 AS v2 ON RAND();
--#
-- source: t/join.test:870
CREATE TABLE t1 (a TINYINT, b TEXT, KEY (a));
--#
-- source: t/join.test:871
INSERT INTO t1 VALUES (0,''),(0,'');
--#
-- source: t/join.test:873
EXPLAIN SELECT 1 FROM t1 LEFT JOIN t1 a ON 1
WHERE ROW(t1.a, 1111.11) = ROW(1111.11, 1111.11) AND
ROW(t1.b, 1111.11) <=> ROW('','');
--#
-- source: t/join.test:882
CREATE TABLE t1 (a INT NOT NULL, b INT NOT NULL, PRIMARY KEY (a,b));
--#
-- source: t/join.test:883
INSERT INTO t1 VALUES (0,0), (1,1);
--#
-- source: t/join.test:885
SELECT * FROM t1 STRAIGHT_JOIN t1 t2 ON t1.a=t2.a AND t1.a=t2.b ORDER BY t2.a, t1.a;
--#
-- source: t/join.test:897
CREATE TABLE t2 (f1 int);
--#
-- source: t/join.test:899
CREATE VIEW v1 AS SELECT * FROM t2;
--#
-- source: t/join.test:913
CREATE TABLE t1(a CHAR(9),b INT,KEY(b),KEY(a)) ENGINE=MYISAM;
--#
-- source: t/join.test:914
CREATE TABLE t2(a CHAR(9),b INT,KEY(b),KEY(a)) ENGINE=MYISAM;
--#
-- source: t/join.test:915
INSERT INTO t1 VALUES ('1',null),(null,null);
--#
-- source: t/join.test:916
INSERT INTO t2 VALUES ('1',null),(null,null);
--#
-- source: t/join.test:920
SELECT t1.a FROM mm1,t1;
--#
-- source: t/join.test:921
DROP TABLE t1, t2, mm1;
--#
-- source: t/join.test:963
SELECT 1 FROM t1
GROUP BY
GREATEST(t1.a,
         (SELECT 1 FROM
          (SELECT t1.b FROM t1,t1 t2
           ORDER BY t1.a, t1.a LIMIT 1) AS d)
        );
--#
-- source: t/join.test:1000
CREATE TABLE t1 (
  c1 INTEGER NOT NULL
);
--#
-- source: t/join.test:1006
CREATE TABLE t2 (
  pk INTEGER NOT NULL,
  c1 INTEGER NOT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/join.test:1012
INSERT INTO t2 VALUES (1,4),(3,5),(2,6);
--#
-- source: t/join.test:1015
SELECT t2.pk, t2.c1 FROM t2, t1 
WHERE t2.pk = t1.c1 AND t2.pk >= 2;
--#
-- source: t/join.test:1024
CREATE VIEW v_t2 AS SELECT * FROM t2;
--#
-- source: t/join.test:1027
SELECT v_t2.pk, v_t2.c1 FROM v_t2, t1 
WHERE v_t2.pk = t1.c1 AND v_t2.pk >= 2;
--#
-- source: t/join.test:1034
DROP VIEW v_t2;
--#
-- source: t/join.test:1042
CREATE TABLE t1 (  
  pk INTEGER NOT NULL,
  i1 INTEGER NOT NULL,
  i2 INTEGER NOT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/join.test:1049
INSERT INTO t1 VALUES (7,8,1), (8,2,2);
--#
-- source: t/join.test:1054
SELECT t1.pk
FROM v1, t1
WHERE v1.i2 = 211
  AND v1.i2 > 7
  OR t1.i1 < 3
GROUP BY t1.pk
ORDER BY v1.i2;
--#
-- source: t/join.test:1068
SELECT t1.pk
FROM v1, t1
WHERE (v1.i2 = 211 AND v1.i2 > 7)
   OR (t1.i1 < 3 AND v1.i2 < 10);
--#
-- source: t/join.test:1082
create table t1(c1 int primary key, c2 char(10)) engine=myisam;
--#
-- source: t/join.test:1083
create table t2(c1 int primary key, c2 char(10), ref_t1 int) engine=myisam;
--#
-- source: t/join.test:1084
create table t3(c1 int primary key, c2 char(10), ref_t1 int) engine=myisam;
--#
-- source: t/join.test:1085
create table t4(c1 int primary key, c2 char(10), ref_t1 int) engine=myisam;
--#
-- source: t/join.test:1086
insert into t1 values(1,'a');
--#
-- source: t/join.test:1087
insert into t2 values(1,'a', 1);
--#
-- source: t/join.test:1088
insert into t3 values(1,'a', 1);
--#
-- source: t/join.test:1089
insert into t3 values(2,'b',2);
--#
-- source: t/join.test:1090
insert into t4 values(1,'a', 1);
--#
-- source: t/join.test:1091
insert into t4 values(2,'a', 2);
--#
-- source: t/join.test:1092
insert into t4 values(3,'a', 3);
--#
-- source: t/join.test:1093
insert into t4 values(4,'a', 4);
--#
-- source: t/join.test:1094
insert into t1 values(2,'b');
--#
-- source: t/join.test:1095
insert into t1 values(3,'c');
--#
-- source: t/join.test:1098
t1.c1 join t2 on t2.ref_t1 = t1.c1) on t4.ref_t1 = t1.c1;
--#
-- source: t/join.test:1111
SELECT 1
FROM (SELECT 1 FROM t1 WHERE a) AS q
     NATURAL LEFT JOIN t1
     NATURAL LEFT JOIN t1 AS t2;
--#
-- source: t/join.test:1120
SELECT 1
FROM t1
     NATURAL RIGHT JOIN t1 AS t2
     NATURAL RIGHT JOIN (SELECT 1 FROM t1 WHERE a) AS q;
--#
-- source: t/join.test:1132
CREATE TABLE t1
(pk INTEGER,
 dummy VARCHAR(64),
 col_check TINYINT,
 PRIMARY KEY(pk)
) engine=innodb;
--#
-- source: t/join.test:1139
INSERT INTO t1 VALUES (13, '13', 13);
--#
-- source: t/join.test:1141
CREATE VIEW v1 AS
SELECT *
FROM t1
WHERE pk BETWEEN 13 AND 14;
--#
-- source: t/join.test:1159
CREATE TABLE t1
(pk INT,
 col_int_key INT DEFAULT NULL,
 col_varchar_10_latin1_key VARCHAR(10) DEFAULT NULL,
 col_varchar_255_utf8 VARCHAR(255) CHARACTER SET utf8mb3 DEFAULT NULL,
 col_int INT DEFAULT NULL,
 col_datetime_key datetime DEFAULT NULL,
 col_varchar_255_latin1_key VARCHAR(255) DEFAULT NULL,
 col_date_key date DEFAULT NULL,
 col_datetime datetime DEFAULT NULL,
 PRIMARY KEY (pk),
 KEY col_date_key (col_date_key)
) charset latin1 ENGINE=MyISAM;
--#
-- source: t/join.test:1173
INSERT INTO t1 VALUES
(8,9,'h','FDUMQ',-1356726272,'2007-09-02 05:48:23','she','2002-04-02','2002-12-20 17:54:07');
--#
-- source: t/join.test:1176
CREATE TABLE t2
(pk INT,
 col_int INT DEFAULT NULL,
 col_int_key INT DEFAULT NULL,
 PRIMARY KEY (pk)
) charset latin1 ENGINE=MyISAM;
--#
-- source: t/join.test:1183
CREATE TABLE t3
(col_int INT DEFAULT NULL,
 col_int_key INT DEFAULT NULL,
 pk INT,
 PRIMARY KEY (pk),
 KEY test_idx (col_int_key,pk,col_int)
) charset latin1 ENGINE=InnoDB;
--#
-- source: t/join.test:1191
INSERT INTO t3 VALUES
 (NULL,9, 41), (NULL,-1596719104, 48), (-1068105728,9, 49);
--#
-- source: t/join.test:1194
CREATE TABLE t4
(col_varchar_255_latin1_key VARCHAR(255) DEFAULT NULL,
 pk INT,
 PRIMARY KEY (pk)
) charset latin1 ENGINE=MyISAM;
--#
-- source: t/join.test:1200
INSERT INTO t4 VALUES ('RUXDY',8);
--#
-- source: t/join.test:1234
create table parent(a int primary key, b int, c int, d int) engine=innodb;
--#
-- source: t/join.test:1235
create table eq_child(a int, b int, c int, d int, primary key(a,b)) engine=innodb;
--#
-- source: t/join.test:1237
insert into parent values (1,1,1,1);
--#
-- source: t/join.test:1238
insert into eq_child select * from parent;
--#
-- source: t/join.test:1251
drop table parent, eq_child;
--#
-- source: t/join.test:1257
CREATE TABLE t (i INTEGER PRIMARY KEY AUTO_INCREMENT, j INTEGER, KEY(j)) ENGINE=InnoDB;
--#
-- source: t/join.test:1258
INSERT INTO t VALUES (NULL, NULL);
--#
-- source: t/join.test:1259
INSERT INTO t SELECT NULL, NULL FROM t;
--#
-- source: t/join.test:1279
SELECT t1.i AS a, (SELECT t2.i FROM t t2 WHERE t1.j = t2.j ORDER BY j DESC, i DESC LIMIT 1) AS b FROM t t1;
--#
-- source: t/join.test:1298
create table t(a int, b int);
--#
-- source: t/join.test:1299
insert into t values(1,10),(2,20);
--#
-- source: t/join.test:1306
select t1.*, (select count(*)
               from t t2
               left join t t3 on t3.a>t2.a-t1.a)
 from t t1;
--#
-- source: t/join.test:1317
select t1.a, (select count(*)
               from t t2
               left join t t3 on t3.a>t2.a-t1.a)
 from t t1
 group by t1.a;
--#
-- source: t/join.test:1328
create view v1 as select * from t;
--#
-- source: t/join.test:1330
select v1.*, (select count(*)
               from t t2
               left join t t3 on t3.a>t2.a-v1.a)
 from v1;
--#
-- source: t/join.test:1343
select t1.*, (select * from
                (select count(*)
                 from t t2
                 left join t t3 on t3.a>t2.a-t1.a) as dt)
 from t t1;
--#
-- source: t/join.test:1356
select t1.*, dt.c
 from t t1,
 (select count(*) as c
  from t t2
  left join t t3 on t3.a>t2.a-t1.a) as dt;
--#
-- source: t/join.test:1412
select t1.* from t t0 cross join (t t1 join t t2 on 100=t0.a);
--#
-- source: t/join.test:1414
select t1.* from t t0 cross join (t t1 join t t2
                                       on 100=(select count(*)
                                               from t t3
                                                    left join t t4
                                                    on t4.a>t3.a-t0.a));
--#
-- source: t/join.test:1422
select t1.* from t t0 cross join t t1 join t t2
                                      on 100=(select count(*)
                                              from t t3
                                                   left join t t4
                                                   on t4.a>t3.a-t0.a);
--#
-- source: t/join.test:1439
create table t(a int);
--#
-- source: t/join.test:1440
insert into t values(1),(2);
--#
-- source: t/join.test:1444
select * from t t1
 where t1.a in (select dt.a
                from t t2
                left join (select * from t t3 where t3.a>t1.a) dt
                on true);
--#
-- source: t/join.test:1466
CREATE TABLE t2 (
  pk INTEGER NOT NULL,
  a INTEGER
);
--#
-- source: t/join.test:1473
SELECT * FROM
  (
    t2 LEFT JOIN t2 AS t3 ON t2.pk IS NULL
  ) LEFT JOIN t1 ON t1.a = t3.a;
--#
-- source: t/join.test:1484
CREATE TABLE t1 ( pk INTEGER );
--#
-- source: t/join.test:1487
CREATE TABLE t2 ( pk INTEGER );
--#
-- source: t/join.test:1492
SELECT * FROM t1 LEFT JOIN t2 ON TRUE WHERE t2.pk <=> 3;
--#
-- source: t/join.test:1500
CREATE TABLE A ( pk INTEGER );
--#
-- source: t/join.test:1501
SELECT t1.pk FROM A t1, A t2, A t3, A t4, A t5 GROUP BY t1.pk;
--#
-- source: t/join.test:1502
DROP TABLE A;
--#
-- source: t/join.test:1508
CREATE TABLE t (
  a BIT(50),
  b VARCHAR(22772) character set ucs2,
  c INTEGER,
  d TINYBLOB,
  PRIMARY KEY (a),
  KEY i0001 (c,d(163))
);
--#
-- source: t/join.test:1517
INSERT INTO t VALUES (1,'',1,'1');
--#
-- source: t/join.test:1518
INSERT INTO t VALUES (0x03ffffffffffff,'2',0,'2');
--#
-- source: t/join.test:1522
SELECT t2.b FROM t AS t1
LEFT JOIN t AS t2 ON t2.c < 70
WHERE t2.a - from_unixtime(0) > 0;
--#
-- source: t/join.test:1532
CREATE TABLE t1 (
 ts datetime,
 x integer,
 y integer
);
--#
-- source: t/join.test:1537
INSERT INTO t1 VALUES ('2020-11-20 10:38:31',1,2);
--#
-- source: t/join.test:1539
CREATE TABLE t2 (
 x integer,
 ts datetime,
 KEY i1 (x)
);
--#
-- source: t/join.test:1544
INSERT INTO t2 VALUES (1,'2020-11-16 14:18:55');
--#
-- source: t/join.test:1546
CREATE TABLE t3 (
 ts datetime,
 y integer,
 z INTEGER,
 KEY i2 (y,ts)
);
--#
-- source: t/join.test:1552
INSERT INTO t3 VALUES ('2020-12-29 18:23:02',2,100);
--#
-- source: t/join.test:1554
CREATE TABLE t4 (
  z INTEGER
);
--#
-- source: t/join.test:1560
SELECT COUNT(*)
FROM
    t1
    LEFT JOIN t2 ON t1.x = t2.x AND t2.ts <= t1.ts
    JOIN t3 ON t1.y = t3.y AND t3.ts <= t1.ts
    LEFT JOIN t4 ON t3.z = t4.z;
--#
-- source: t/join.test:1576
INSERT INTO t1 VALUES (0), (0), (0), (1), (1), (0), (1), (0);
--#
-- source: t/join.test:1580
SELECT * FROM
  t1, t1 AS t2, t1 AS t3
  WHERE ((t1.a = 5 AND t3.a < t1.a) OR t1.a > 0) AND t3.a <= t2.a;
--#
-- source: t/join.test:1590
CREATE TABLE t1 ( a VARCHAR(10) );
--#
-- source: t/join.test:1591
CREATE TABLE t2 ( a VARCHAR(10) );
--#
-- source: t/join.test:1595
SELECT *
  FROM t1
  LEFT JOIN t2 ON TRUE
  LEFT JOIN ( t1 AS t1i JOIN t2 AS t2i ON t1i.a = t2i.a ) ON t2.a = t2i.a
  WHERE t1i.a = '' OR t2i.a = '';
--#
-- source: t/join.test:1607
CREATE TABLE t1 (
  a INTEGER NOT NULL,
  KEY (a)
);
--#
-- source: t/join.test:1621
SELECT *
FROM t1 LEFT JOIN t1 AS t2 ON TRUE
WHERE t1.a IS NULL OR t1.a = t2.a
ORDER BY t2.a;
--#
-- source: t/join.test:1626
SELECT t1.a
FROM t1 LEFT JOIN t1 AS t2 ON t1.a = t2.a
WHERE t1.a IS NULL OR t1.a = t2.a
GROUP BY t1.a;
--#
-- source: t/join.test:1640
CREATE TABLE t1 (c1 INTEGER, c2 INTEGER, c3 INTEGER, c4 INTEGER, c5 INTEGER, c6 INTEGER, c7 INTEGER, c8 INTEGER, c9 INTEGER, c10 INTEGER, c11 INTEGER, c12 INTEGER, c13 INTEGER, c14 INTEGER, c15 INTEGER, c16 INTEGER, c17 INTEGER, c18 INTEGER, c19 INTEGER, c20 INTEGER, c21 INTEGER, c22 INTEGER, c23 INTEGER, c24 INTEGER, c25 INTEGER, c26 INTEGER, c27 INTEGER, c28 INTEGER, c29 INTEGER, c30 INTEGER, c31 INTEGER, c32 INTEGER, c33 INTEGER, c34 INTEGER, c35 INTEGER, c36 INTEGER, c37 INTEGER, c38 INTEGER, c39 INTEGER, c40 INTEGER, c41 INTEGER, c42 INTEGER, c43 INTEGER, c44 INTEGER, c45 INTEGER, c46 INTEGER, c47 INTEGER, c48 INTEGER, c49 INTEGER, c50 INTEGER, c51 INTEGER, c52 INTEGER, c53 INTEGER, c54 INTEGER, c55 INTEGER, c56 INTEGER, c57 INTEGER, c58 INTEGER, c59 INTEGER, c60 INTEGER, c61 INTEGER);
--#
-- source: t/join.test:1658
SELECT *
FROM t1 AS outer_t1
WHERE EXISTS (
  SELECT t2.a
  FROM t1
  LEFT JOIN t1 AS t2 ON t2.a = outer_t1.a
);
--#
-- source: t/join.test:1676
SELECT *
FROM (t1 STRAIGHT_JOIN t1 AS t2) JOIN t1 AS t3 ON t1.a = t3.a
WHERE t2.a = t3.a
ORDER BY t1.a;
--#
-- source: t/join.test:1686
SELECT *
FROM (t1 STRAIGHT_JOIN t1 AS t2 ON t1.b = t2.b) JOIN t1 AS t3 ON t1.a = t3.b
WHERE t1.a < t2.b AND t2.a < t3.b
ORDER BY t1.b;
--#
-- source: t/join.test:1702
SELECT *
FROM t1
LEFT JOIN t1 AS t2 ON t1.a = t2.a
LEFT JOIN t1 AS t3 ON t2.a = t3.a
WHERE t2.a = t3.a OR t2.a <> t2.a;
--#
-- source: t/join.test:1720
SELECT * FROM t1, t1 AS t2, t1 AS t3 WHERE t1.a = t2.a AND t1.a = t3.b AND t1.a = t3.a;
--#
-- source: t/join.test:1729
SELECT * FROM
  t1
  JOIN t1 AS t2 ON t1.pk = t2.pk
  JOIN t1 AS t3
  LEFT JOIN t1 AS t4 ON t2.pk = t3.pk AND t4.pk = 135;
--#
-- source: t/join.test:1742
SELECT *
  FROM
    t1
    JOIN t1 AS t2 ON t1.a = t2.b
    LEFT JOIN t1 AS t3 ON t2.b = t3.b
    LEFT JOIN (
      t1 AS t4
      JOIN t1 AS t5 ON t4.b = t5.b
    ) ON t2.b = t4.a
  WHERE t1.b >= 6 OR t3.b <> t4.b;
--#
-- source: t/join.test:1759
CREATE TABLE t1(a INT NOT NULL, b INT, PRIMARY KEY(a));
--#
-- source: t/join.test:1774
CREATE TABLE t1 (
  a VARCHAR(1),
  b INTEGER
);
--#
-- source: t/join.test:1779
SELECT *
FROM
  t1
  JOIN t1 AS t2 ON t1.b = t2.b
  JOIN t1 AS t3
  JOIN (
    t1 AS t4 STRAIGHT_JOIN t1 AS t5 ON t4.a = t5.b
  ) ON t1.b = t4.b
WHERE t1.a = t5.b;
--#
-- source: t/join.test:1796
INSERT INTO t1 VALUES (1), (2), (3), (4);
--#
-- source: t/join.test:1797
SELECT *
  FROM
    t1
    LEFT JOIN (
      t1 AS t2
      LEFT JOIN t1 AS t3 ON FALSE
    ) ON t1.a <=> t3.a
  WHERE t1.a <=> t3.a;
--#
-- source: t/join.test:1814
CREATE TABLE t2(x INT);
--#
-- source: t/join.test:1815
INSERT INTO t2 VALUES(2),(3);
--#
-- source: t/join.test:1817
EXPLAIN SELECT 6 FROM t1 WHERE EXISTS
  (SELECT 7 FROM (SELECT a) d1 WHERE EXISTS (SELECT 8 FROM t2));
--#
-- source: t/join.test:1824
CREATE TABLE t1(
 k INTEGER PRIMARY KEY,
 t2ref INTEGER
);
--#
-- source: t/join.test:1829
INSERT INTO t1 VALUES(1,1), (2,NULL), (3,3);
--#
-- source: t/join.test:1831
CREATE TABLE t2(
 k INTEGER PRIMARY KEY,
 d INTEGER,
 t3ref INTEGER NOT NULL
);
--#
-- source: t/join.test:1837
INSERT INTO t2 VALUES(1,11,1), (3,33,3);
--#
-- source: t/join.test:1839
CREATE TABLE t3(
 k INTEGER UNIQUE,
 e INTEGER
);
--#
-- source: t/join.test:1844
INSERT INTO t3 VALUES(1,111), (3,333);
--#
-- source: t/join.test:1849
SELECT t1.k, dt.d, t3.e
FROM t1
     LEFT JOIN (SELECT t2.*
                FROM t2
               ) AS dt
     ON t1.t2ref = dt.k
     LEFT JOIN t3
     ON dt.t3ref = t3.k
;
--#
-- source: t/join.test:1870
SELECT *
FROM t1, t1 AS t2, t1 AS t3
WHERE rand() > 0.5 OR (t1.a = 1 AND t2.a = 1);
--#
-- source: t/join.test:1882
SELECT * FROM
  t1
  STRAIGHT_JOIN t1 AS t2 ON t1.b = t2.b
  JOIN (t1 AS t3 JOIN t1 AS t4 ON t3.a = t4.a AND t3.b = t4.b) ON t2.b = t3.b AND t2.a < t3.a
ORDER BY t2.b;
--#
-- source: t/join.test:1898
SELECT * FROM
  t1 LEFT JOIN (SELECT i FROM t1 WHERE FALSE) AS d1 ON t1.i = d1.i
WHERE NOT EXISTS (SELECT 1 FROM t1 AS inner_t1 WHERE i = d1.i);
--#
-- source: t/join.test:1907
CREATE TABLE t1 ( a INTEGER, b INTEGER, c INTEGER, d INTEGER, e INTEGER, f INTEGER, g INTEGER, h INTEGER, i INTEGER, j INTEGER, k INTEGER, l INTEGER, m INTEGER, n INTEGER, o INTEGER, p INTEGER, q INTEGER, r INTEGER, s INTEGER, t INTEGER, u INTEGER, v INTEGER, w INTEGER, KEY (a) );
--#
-- source: t/join.test:1909
SELECT 1
FROM t1 NATURAL JOIN t1 AS t2 NATURAL JOIN t1 AS t3
WHERE
  t1.a <> ( SELECT SUM(a) FROM t1 );
--#
-- source: t/join.test:1925
CREATE TABLE t2 (
  pk INTEGER,
  blobfield LONGTEXT
);
--#
-- source: t/join.test:1929
INSERT INTO t2 VALUES (4, '');
--#
-- source: t/join.test:1945
CREATE TABLE t ( a INTEGER, b INTEGER );
--#
-- source: t/join.test:1947
SELECT *
FROM
  t AS t1
  JOIN (
    t AS t2
    LEFT JOIN t AS t3 ON t2.a = t3.a AND t2.b = t3.b
    JOIN t AS t4 ON t2.b = t4.a AND t2.b = t4.b
  ) ON t1.b = t2.b;
--#
-- source: t/join.test:1963
INSERT INTO t1 VALUES (3, 2);
--#
-- source: t/join.test:1965
CREATE TABLE t2 ( a INTEGER, b INTEGER, KEY (a) );
--#
-- source: t/join.test:1966
INSERT INTO t2 VALUES (3, 0);
--#
-- source: t/join.test:1969
INSERT INTO t2 VALUES (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0), (4, 0);
--#
-- source: t/join.test:1971
CREATE TABLE t3 ( a INTEGER, b INTEGER, c INTEGER );
--#
-- source: t/join.test:1972
INSERT INTO t3 VALUES (1, 0, 2);
--#
-- source: t/join.test:1983
SELECT
  t2.b, t3.a, t3.b
FROM t1
  JOIN t2 ON t1.a = t2.a
  JOIN t3 ON t1.b = t3.c AND t2.b = t3.a
WHERE t2.b = t3.b;
--#
-- source: t/join.test:1998
SELECT
  1
  FROM
    t1
    JOIN t1 AS t2
    LEFT JOIN (
      t1 AS t3
      JOIN ( SELECT * FROM t1 WHERE FALSE ) AS empty_subq
    ) ON empty_subq.a = t3.a
  WHERE NOT EXISTS (SELECT 9) OR empty_subq.a = t2.a;
--#
-- source: t/join.test:2015
CREATE TABLE t1 ( a INTEGER, b INTEGER, KEY (b) );
--#
-- source: t/join.test:2019
SELECT 1
FROM
  t1
  JOIN (t1 AS t2 LEFT JOIN t1 AS t3 ON t2.b = t3.b) ON (t2.b = t3.b OR t1.a = 125)
WHERE
  t1.a = 143;
--#
-- source: t/join.test:2032
CREATE TABLE t1 (i SMALLINT, INDEX a (i));
--#
-- source: t/join.test:2033
CREATE TABLE t2 (i SMALLINT UNSIGNED);
--#
-- source: t/join.test:2035
INSERT INTO t1 VALUES (-32768), (32767);
--#
-- source: t/join.test:2036
INSERT INTO t2 VALUES (65535);
--#
-- source: t/join.test:2037
SELECT * FROM t1 JOIN t2 ON t2.i > t1.i;
--#
-- source: t/join.test:2046
CREATE TABLE t2 ( a INTEGER, b INTEGER, c INTEGER );
--#
-- source: t/join.test:2048
CREATE TABLE t4 ( a INTEGER, b INTEGER, c INTEGER );
--#
-- source: t/join.test:2050
SELECT
  1
FROM
  t1
  JOIN t2 ON t1.a = t2.a
  JOIN t3 ON t2.a = t3.a
  JOIN t4 ON t3.a = t4.a AND t2.b = t4.b AND t2.c = t4.c;
--#
-- source: t/join.test:2058
DROP TABLE t1,t2,t3,t4;
--#
-- source: t/join.test:2064
CREATE TABLE t1 (
  pk INTEGER NOT NULL,
  a INTEGER,
  INDEX (pk)
);
--#
-- source: t/join.test:2070
SELECT
  1
FROM
  t1
  LEFT JOIN t1 AS t2 ON t1.a = t2.a
  JOIN t1 AS t3 ON t2.a = t3.a
WHERE
  t2.a < t2.a OR t2.pk IS NULL
GROUP BY t2.a;
--#
-- source: t/join.test:2087
INSERT INTO t1 VALUES (5);
--#
-- source: t/join.test:2089
CREATE TABLE t2 ( a INTEGER, b INTEGER );
--#
-- source: t/join.test:2090
INSERT INTO t2 VALUES (6, 1);
--#
-- source: t/join.test:2092
CREATE TABLE t3 ( a INTEGER, b INTEGER );
--#
-- source: t/join.test:2093
INSERT INTO t3 VALUES (2, 1);
--#
-- source: t/join.test:2098
SELECT t1.a AS field1, t2.a AS field2
FROM
  t1
  JOIN t2 ON t1.a = t2.a
  WHERE t2.b IN (
    SELECT inner_a1.b
    FROM t3 AS inner_a1 JOIN t3 AS inner_a2 ON inner_a1.b = inner_a2.b
    WHERE inner_a1.a = t2.a
  );
--#
-- source: t/join.test:2116
CREATE TABLE t2 (a INTEGER);
--#
-- source: t/join.test:2118
CREATE TABLE t3 (a INTEGER);
--#
-- source: t/join.test:2120
CREATE TABLE t4 (a INTEGER);
--#
-- source: t/join.test:2123
SELECT * FROM t1 LEFT JOIN (t2 LEFT JOIN (t3 JOIN t4 ON t3.a = t4.a)
ON t4.a = t2.a) ON t1.a = t2.a;
--#
-- source: t/join.test:2130
CREATE TABLE t1 (k INT, KEY(k)) ENGINE=MyISAM;
--#
-- source: t/join.test:2149
CREATE TABLE t1 (pk INTEGER AUTO_INCREMENT, col_int INT, col_date DATE,
                 PRIMARY KEY (pk));
--#
-- source: t/join.test:2151
INSERT INTO t1 (pk, col_int, col_date) VALUES (1, NULL, '1997-04-21');
--#
-- source: t/join.test:2153
CREATE TABLE t2(pk INTEGER AUTO_INCREMENT, PRIMARY KEY (pk));
--#
-- source: t/join.test:2154
INSERT INTO t2 (pk) VALUES (1);
--#
-- source: t/join.test:2157
SELECT DISTINCT t1.col_int
FROM t2 LEFT OUTER JOIN t1 ON t2.pk = t1.col_int
WHERE CAST(t2.pk AS SIGNED INTEGER) <> t1.col_date;
--#
-- source: t/join.test:2162
SELECT DISTINCT t1.col_int
FROM t2 LEFT OUTER JOIN t1 ON t1.col_int = t2.pk
WHERE CAST(t2.pk AS SIGNED INTEGER) <> t1.col_date;
--#
-- source: t/join_crash.test:7
DROP TABLE IF EXISTS t1,t2,t3,t4;
--#
-- source: t/join_crash.test:10
CREATE TABLE t1 (
  project_id int(11) NOT NULL auto_increment,
  project_row_lock int(11) NOT NULL default '0',
  project_name varchar(80) NOT NULL default '',
  client_ptr int(11) NOT NULL default '0',
  project_contact_ptr int(11) default NULL,
  client_contact_ptr int(11) default NULL,
  billing_contact_ptr int(11) default NULL,
  comments mediumtext,
  PRIMARY KEY  (project_id),
  UNIQUE KEY project (client_ptr,project_name)
) PACK_KEYS=1;
--#
-- source: t/join_crash.test:23
INSERT INTO t1 VALUES (1,0,'Rejected Time',1,NULL,NULL,NULL,NULL);
--#
-- source: t/join_crash.test:24
INSERT INTO t1 VALUES (209,0,'MDGRAD Proposal/Investigation',97,NULL,NULL,NULL,'');
--#
-- source: t/join_crash.test:25
INSERT INTO t1 VALUES (208,0,'Font 9 Design',84,NULL,NULL,NULL,'');
--#
-- source: t/join_crash.test:26
INSERT INTO t1 VALUES (207,0,'Web Based Order Processing',95,NULL,NULL,NULL,'');
--#
-- source: t/join_crash.test:27
INSERT INTO t1 VALUES (205,0,'Mac Screen Saver',95,NULL,NULL,NULL,'');
--#
-- source: t/join_crash.test:28
INSERT INTO t1 VALUES (206,0,'Web Site',96,NULL,NULL,NULL,'');
--#
-- source: t/join_crash.test:29
INSERT INTO t1 VALUES (204,0,'Magnafire Glue',94,NULL,NULL,NULL,'');
--#
-- source: t/join_crash.test:30
INSERT INTO t1 VALUES (203,0,'Print Bid',93,NULL,NULL,NULL,'');
--#
-- source: t/join_crash.test:31
INSERT INTO t1 VALUES (202,0,'EPOC Port',92,NULL,NULL,NULL,'');
--#
-- source: t/join_crash.test:32
INSERT INTO t1 VALUES (201,0,'TravelMate',88,NULL,NULL,NULL,'');
--#
-- source: t/join_crash.test:34
CREATE TABLE t2 (
  period_id int(11) NOT NULL auto_increment,
  period_type enum('user_table','client_table','role_table','member_table','project_table') default NULL,
  period_key int(11) default NULL,
  start_date datetime default NULL,
  end_date datetime default NULL,
  work_load int(11) default NULL,
  PRIMARY KEY  (period_id),
  KEY period_index (period_type,period_key),
  KEY date_index (start_date,end_date)
) PACK_KEYS=1;
--#
-- source: t/join_crash.test:46
INSERT INTO t2 VALUES (1,'user_table',98,'2000-01-01 00:00:00',NULL,NULL);
--#
-- source: t/join_crash.test:47
INSERT INTO t2 VALUES (2,'user_table',99,'2000-01-01 00:00:00',NULL,NULL);
--#
-- source: t/join_crash.test:48
INSERT INTO t2 VALUES (3,'user_table',100,'2000-01-01 00:00:00',NULL,NULL);
--#
-- source: t/join_crash.test:49
INSERT INTO t2 VALUES (49,'project_table',148,'2000-01-01 00:00:00',NULL,NULL);
--#
-- source: t/join_crash.test:50
INSERT INTO t2 VALUES (50,'client_table',68,'2000-01-01 00:00:00',NULL,NULL);
--#
-- source: t/join_crash.test:51
INSERT INTO t2 VALUES (51,'project_table',149,'2000-01-01 00:00:00',NULL,NULL);
--#
-- source: t/join_crash.test:52
INSERT INTO t2 VALUES (52,'project_table',150,'2000-01-01 00:00:00',NULL,NULL);
--#
-- source: t/join_crash.test:53
INSERT INTO t2 VALUES (53,'client_table',69,'2000-01-01 00:00:00',NULL,NULL);
--#
-- source: t/join_crash.test:54
INSERT INTO t2 VALUES (54,'project_table',151,'2000-01-01 00:00:00',NULL,NULL);
--#
-- source: t/join_crash.test:55
INSERT INTO t2 VALUES (55,'client_table',70,'2000-01-01 00:00:00',NULL,NULL);
--#
-- source: t/join_crash.test:56
INSERT INTO t2 VALUES (155,'role_table',1,'2000-01-01 00:00:00',NULL,NULL);
--#
-- source: t/join_crash.test:57
INSERT INTO t2 VALUES (156,'role_table',2,'2000-01-01 00:00:00',NULL,NULL);
--#
-- source: t/join_crash.test:58
INSERT INTO t2 VALUES (160,'member_table',1,'2000-01-01 00:00:00',NULL,1);
--#
-- source: t/join_crash.test:59
INSERT INTO t2 VALUES (161,'member_table',2,'2000-01-01 00:00:00',NULL,1);
--#
-- source: t/join_crash.test:60
INSERT INTO t2 VALUES (162,'member_table',3,'2000-01-01 00:00:00',NULL,1);
--#
-- source: t/join_crash.test:62
CREATE TABLE t3 (
  budget_id int(11) NOT NULL auto_increment,
  project_ptr int(11) NOT NULL default '0',
  po_number varchar(20) NOT NULL default '',
  status enum('open','closed') default NULL,
  date_received datetime default NULL,
  amount_received float(10,2) default NULL,
  adjustment float(10,2) default NULL,
  PRIMARY KEY  (budget_id),
  UNIQUE KEY po (project_ptr,po_number)
) PACK_KEYS=1;
--#
-- source: t/join_crash.test:74
CREATE TABLE t4 (
  client_id int(11) NOT NULL auto_increment,
  client_row_lock int(11) NOT NULL default '0',
  client_name varchar(80) NOT NULL default '',
  contact_ptr int(11) default NULL,
  comments mediumtext,
  PRIMARY KEY  (client_id),
  UNIQUE KEY client_name (client_name)
) PACK_KEYS=1;
--#
-- source: t/join_crash.test:84
INSERT INTO t4 VALUES (1,0,'CPS',NULL,NULL);
--#
-- source: t/join_crash.test:91
select distinct
    t1.project_id as project_id,
    t1.project_name as project_name,
    t1.client_ptr as client_ptr,
    t1.comments as comments,
    sum( t3.amount_received ) + sum( t3.adjustment ) as total_budget
from
    t2 as client_period ,
    t2 as project_period,
    t3 left join t1 on (t3.project_ptr = t1.project_id and
                        t3.date_received <= '2001-03-22 14:15:09')
       left join t4 on t4.client_id = t1.client_ptr
   where
        1
        and ( client_period.period_type = 'client_table'
            and client_period.period_key = t4.client_id
            and ( client_period.start_date <= '2001-03-22 14:15:09' or isnull( client_period.start_date ))
            and ( client_period.end_date > '2001-03-21 14:15:09' or isnull( client_period.end_date ))
            )
        and ( project_period.period_type = 'project_table'
        and project_period.period_key = t1.project_id
        and ( project_period.start_date <= '2001-03-22 14:15:09' or isnull( project_period.start_date ))
        and ( project_period.end_date > '2001-03-21 14:15:09' or isnull( project_period.end_date )) )
    group by
        client_id,
        project_id ,
        client_period.period_id ,
        project_period.period_id
    order by
        client_name asc,
        project_name asc;
--#
-- source: t/join_debug.test:7
CREATE TABLE t1(f1 INTEGER, f2 INTEGER, KEY(f1), KEY(f2));
--#
-- source: t/join_debug.test:13
SELECT * FROM t1 WHERE t1.f1 < 1;
--#
-- source: t/join_debug.test:31
INSERT INTO t VALUES (1), (2), (3), (4), (5), (6);
--#
-- source: t/join_debug.test:35
SELECT COUNT(*) WHERE (
  SELECT 1 FROM (SELECT COUNT(*) FROM t AS t1, t AS t2 WHERE t1.x=t2.x) AS dt
);
--#
-- source: t/join_nested.test:2
DROP TABLE IF EXISTS t0,t1,t2,t3,t4,t5,t6,t7,t8,t9;
--#
-- source: t/join_nested.test:5
CREATE TABLE t0 (a int, b int, c int);
--#
-- source: t/join_nested.test:7
CREATE TABLE t2 (a int, b int, c int);
--#
-- source: t/join_nested.test:8
CREATE TABLE t3 (a int, b int, c int);
--#
-- source: t/join_nested.test:9
CREATE TABLE t4 (a int, b int, c int);
--#
-- source: t/join_nested.test:10
CREATE TABLE t5 (a int, b int, c int);
--#
-- source: t/join_nested.test:11
CREATE TABLE t6 (a int, b int, c int);
--#
-- source: t/join_nested.test:12
CREATE TABLE t7 (a int, b int, c int);
--#
-- source: t/join_nested.test:13
CREATE TABLE t8 (a int, b int, c int);
--#
-- source: t/join_nested.test:14
CREATE TABLE t9 (a int, b int, c int);
--#
-- source: t/join_nested.test:16
INSERT INTO t0 VALUES (1,1,0), (1,2,0), (2,2,0);
--#
-- source: t/join_nested.test:17
INSERT INTO t1 VALUES (1,3,0), (2,2,0), (3,2,0);
--#
-- source: t/join_nested.test:18
INSERT INTO t2 VALUES (3,3,0), (4,2,0), (5,3,0);
--#
-- source: t/join_nested.test:19
INSERT INTO t3 VALUES (1,2,0), (2,2,0);
--#
-- source: t/join_nested.test:20
INSERT INTO t4 VALUES (3,2,0), (4,2,0);
--#
-- source: t/join_nested.test:21
INSERT INTO t5 VALUES (3,1,0), (2,2,0), (3,3,0);
--#
-- source: t/join_nested.test:22
INSERT INTO t6 VALUES (3,2,0), (6,2,0), (6,1,0);
--#
-- source: t/join_nested.test:23
INSERT INTO t7 VALUES (1,1,0), (2,2,0);
--#
-- source: t/join_nested.test:24
INSERT INTO t8 VALUES (0,2,0), (1,2,0);
--#
-- source: t/join_nested.test:25
INSERT INTO t9 VALUES (1,1,0), (1,2,0), (3,3,0);
--#
-- source: t/join_nested.test:27
CREATE TABLE t34 (a3 int, b3 int, c3 int, a4 int, b4 int, c4 int);
--#
-- source: t/join_nested.test:28
INSERT INTO t34
SELECT t3.*, t4.*
FROM t3 CROSS JOIN t4;
--#
-- source: t/join_nested.test:32
CREATE TABLE t345 (a3 int, b3 int, c3 int, a4 int, b4 int, c4 int,
                   a5 int, b5 int, c5 int);
--#
-- source: t/join_nested.test:34
INSERT INTO t345
SELECT t3.*, t4.*, t5.*
FROM t3 CROSS JOIN t4 CROSS JOIN t5;
--#
-- source: t/join_nested.test:38
CREATE TABLE t67 (a6 int, b6 int, c6 int, a7 int, b7 int, c7 int);
--#
-- source: t/join_nested.test:39
INSERT INTO t67
SELECT t6.*, t7.*
FROM t6 CROSS JOIN t7;
--#
-- source: t/join_nested.test:43
SELECT t2.a,t2.b
  FROM t2;
--#
-- source: t/join_nested.test:46
SELECT t3.a,t3.b
  FROM t3;
--#
-- source: t/join_nested.test:49
SELECT t4.a,t4.b
  FROM t4;
--#
-- source: t/join_nested.test:53
SELECT t3.a,t3.b,t4.a,t4.b
  FROM t3,t4;
--#
-- source: t/join_nested.test:57
SELECT t2.a,t2.b,t3.a,t3.b,t4.a,t4.b
  FROM t2
       LEFT JOIN              
       (t3, t4)
       ON t2.b=t4.b;
--#
-- source: t/join_nested.test:65
SELECT t2.a,t2.b,t34.a3,t34.b3,t34.a4,t34.b4
  FROM t2
       LEFT JOIN t34
       ON t2.b=t34.b4;
--#
-- source: t/join_nested.test:71
SELECT t2.a,t2.b,t3.a,t3.b,t4.a,t4.b
  FROM t2
       LEFT JOIN              
       (t3, t4)
       ON t3.a=1 AND t2.b=t4.b;
--#
-- source: t/join_nested.test:79
SELECT t2.a,t2.b,t34.a3,t34.b3,t34.a4,t34.b4
  FROM t2
       LEFT JOIN t34
       ON t34.a3=1 AND t2.b=t34.b4;
--#
-- source: t/join_nested.test:84
EXPLAIN
SELECT t2.a,t2.b,t3.a,t3.b,t4.a,t4.b
  FROM t2
       LEFT JOIN              
       (t3, t4)
       ON t2.b=t4.b
    WHERE t3.a=1 OR t3.c IS NULL;
--#
-- source: t/join_nested.test:93
SELECT t2.a,t2.b,t3.a,t3.b,t4.a,t4.b
  FROM t2
       LEFT JOIN              
       (t3, t4)
       ON t2.b=t4.b
    WHERE t3.a=1 OR t3.c IS NULL;
--#
-- source: t/join_nested.test:102
SELECT t2.a,t2.b,t34.a3,t34.b3,t34.a4,t34.b4
  FROM t2
       LEFT JOIN t34
       ON t2.b=t34.b4
    WHERE t34.a3=1 OR t34.c3 IS NULL;
--#
-- source: t/join_nested.test:109
SELECT t2.a,t2.b,t3.a,t3.b,t4.a,t4.b
  FROM t2
       LEFT JOIN              
       (t3, t4)
       ON t2.b=t4.b
    WHERE t3.a>1 OR t3.c IS NULL;
--#
-- source: t/join_nested.test:118
SELECT t2.a,t2.b,t34.a3,t34.b3,t34.a4,t34.b4
  FROM t2
       LEFT JOIN t34
       ON t2.b=t34.b4
    WHERE t34.a3>1 OR t34.c3 IS NULL;
--#
-- source: t/join_nested.test:124
SELECT t5.a,t5.b
  FROM t5;
--#
-- source: t/join_nested.test:128
SELECT t3.a,t3.b,t4.a,t4.b,t5.a,t5.b
  FROM t3,t4,t5;
--#
-- source: t/join_nested.test:132
SELECT t2.a,t2.b,t3.a,t3.b,t4.a,t4.b,t5.a,t5.b
  FROM t2
       LEFT JOIN              
       (t3, t4, t5)
       ON t2.b=t4.b;
--#
-- source: t/join_nested.test:140
SELECT t2.a,t2.b,t345.a3,t345.b3,t345.a4,t345.b4,t345.a5,t345.b5
  FROM t2
       LEFT JOIN t345
       ON t2.b=t345.b4;
--#
-- source: t/join_nested.test:145
EXPLAIN
SELECT t2.a,t2.b,t3.a,t3.b,t4.a,t4.b,t5.a,t5.b
  FROM t2
       LEFT JOIN              
       (t3, t4, t5)
       ON t2.b=t4.b
    WHERE t3.a>1 OR t3.c IS NULL;
--#
-- source: t/join_nested.test:154
SELECT t2.a,t2.b,t3.a,t3.b,t4.a,t4.b,t5.a,t5.b
  FROM t2
       LEFT JOIN              
       (t3, t4, t5)
       ON t2.b=t4.b
    WHERE t3.a>1 OR t3.c IS NULL;
--#
-- source: t/join_nested.test:163
SELECT t2.a,t2.b,t345.a3,t345.b3,t345.a4,t345.b4,t345.a5,t345.b5
  FROM t2
       LEFT JOIN t345
       ON t2.b=t345.b4
    WHERE t345.a3>1 OR t345.c3 IS NULL;
--#
-- source: t/join_nested.test:169
EXPLAIN
SELECT t2.a,t2.b,t3.a,t3.b,t4.a,t4.b,t5.a,t5.b
  FROM t2
       LEFT JOIN              
       (t3, t4, t5)
       ON t2.b=t4.b
    WHERE (t3.a>1 OR t3.c IS NULL) AND 
          (t5.a<3 OR t5.c IS NULL);
--#
-- source: t/join_nested.test:179
SELECT t2.a,t2.b,t3.a,t3.b,t4.a,t4.b,t5.a,t5.b
  FROM t2
       LEFT JOIN              
       (t3, t4, t5)
       ON t2.b=t4.b
    WHERE (t3.a>1 OR t3.c IS NULL) AND 
          (t5.a<3 OR t5.c IS NULL);
--#
-- source: t/join_nested.test:189
SELECT t2.a,t2.b,t345.a3,t345.b3,t345.a4,t345.b4,t345.a5,t345.b5
  FROM t2
       LEFT JOIN t345
       ON t2.b=t345.b4
    WHERE (t345.a3>1 OR t345.c3 IS NULL) AND 
          (t345.a5<3 OR t345.c5 IS NULL);
--#
-- source: t/join_nested.test:196
SELECT t6.a,t6.b
  FROM t6;
--#
-- source: t/join_nested.test:199
SELECT t7.a,t7.b
  FROM t7;
--#
-- source: t/join_nested.test:203
SELECT t6.a,t6.b,t7.a,t7.b
  FROM t6,t7;
--#
-- source: t/join_nested.test:206
SELECT t8.a,t8.b
  FROM t8;
--#
-- source: t/join_nested.test:209
EXPLAIN
SELECT t6.a,t6.b,t7.a,t7.b,t8.a,t8.b
  FROM (t6, t7)
       LEFT JOIN 
       t8
       ON t7.b=t8.b AND t6.b < 10;
--#
-- source: t/join_nested.test:217
SELECT t6.a,t6.b,t7.a,t7.b,t8.a,t8.b
  FROM (t6, t7)
       LEFT JOIN 
       t8
       ON t7.b=t8.b AND t6.b < 10;
--#
-- source: t/join_nested.test:225
SELECT t67.a6,t67.b6,t67.a7,t67.b7,t8.a,t8.b
  FROM t67
       LEFT JOIN 
       t8
       ON t67.b7=t8.b AND t67.b6 < 10;
--#
-- source: t/join_nested.test:235
SELECT t5.a,t5.b,t6.a,t6.b,t7.a,t7.b,t8.a,t8.b
  FROM t5 
       LEFT JOIN 
       ( 
         (t6, t7)
         LEFT JOIN 
         t8
         ON t7.b=t8.b AND t6.b < 10
       )
       ON t6.b >= 2 AND t5.b=t7.b;
--#
-- source: t/join_nested.test:248
SELECT t5.a,t5.b,t67.a6,t67.b6,t67.a7,t67.b7,t8.a,t8.b
  FROM t5 
       LEFT JOIN 
       ( 
         t67
         LEFT JOIN 
         t8
         ON t67.b7=t8.b AND t67.b6 < 10
       )
       ON t67.b6 >= 2 AND t5.b=t67.b7;
--#
-- source: t/join_nested.test:260
SELECT t5.a,t5.b,t6.a,t6.b,t7.a,t7.b,t8.a,t8.b
  FROM t5 
       LEFT JOIN 
       ( 
         (t6, t7)
         LEFT JOIN 
         t8
         ON t7.b=t8.b AND t6.b < 10
       )
       ON t6.b >= 2 AND t5.b=t7.b AND
          (t8.a < 1 OR t8.c IS NULL);
--#
-- source: t/join_nested.test:274
SELECT t5.a,t5.b,t67.a6,t67.b6,t67.a7,t67.b7,t8.a,t8.b
  FROM t5 
       LEFT JOIN 
       ( 
         t67
         LEFT JOIN 
         t8
         ON t67.b7=t8.b AND t67.b6 < 10
       )
       ON t67.b6 >= 2 AND t5.b=t67.b7 AND
          (t8.a < 1 OR t8.c IS NULL);
--#
-- source: t/join_nested.test:301
SELECT t2.a,t2.b,t3.a,t3.b,t4.a,t4.b,
       t5.a,t5.b,t6.a,t6.b,t7.a,t7.b,t8.a,t8.b
  FROM t2
       LEFT JOIN              
       (t3, t4)
       ON t3.a=1 AND t2.b=t4.b,
       t5 
       LEFT JOIN 
       ( 
         (t6, t7)
         LEFT JOIN 
         t8
         ON t7.b=t8.b AND t6.b < 10
       )
       ON t6.b >= 2 AND t5.b=t7.b;
--#
-- source: t/join_nested.test:319
SELECT t2.a,t2.b,t34.a3,t34.b3,t34.a4,t34.b4,
       t5.a,t5.b,t67.a6,t67.b6,t67.a7,t67.b7,t8.a,t8.b
  FROM t2
       LEFT JOIN t34
       ON t34.a3=1 AND t2.b=t34.b4
       CROSS JOIN t5 
       LEFT JOIN 
       ( 
         t67
         LEFT JOIN 
         t8
         ON t67.b7=t8.b AND t67.b6 < 10
       )
       ON t67.b6 >= 2 AND t5.b=t67.b7;
--#
-- source: t/join_nested.test:335
SELECT t2.a,t2.b,t3.a,t3.b,t4.a,t4.b,
       t5.a,t5.b,t6.a,t6.b,t7.a,t7.b,t8.a,t8.b
  FROM t2
       LEFT JOIN              
       (t3, t4)
       ON t3.a=1 AND t2.b=t4.b,
       t5 
       LEFT JOIN 
       ( 
         (t6, t7)
         LEFT JOIN 
         t8
         ON t7.b=t8.b AND t6.b < 10
       )
       ON t6.b >= 2 AND t5.b=t7.b
    WHERE t2.a > 3 AND
          (t6.a < 6 OR t6.c IS NULL);
--#
-- source: t/join_nested.test:355
SELECT t2.a,t2.b,t34.a3,t34.b3,t34.a4,t34.b4,
       t5.a,t5.b,t67.a6,t67.b6,t67.a7,t67.b7,t8.a,t8.b
  FROM t2
       LEFT JOIN t34
       ON t34.a3=1 AND t2.b=t34.b4
       CROSS JOIN t5 
       LEFT JOIN 
       ( 
         t67
         LEFT JOIN 
         t8
         ON t67.b7=t8.b AND t67.b6 < 10
       )
       ON t67.b6 >= 2 AND t5.b=t67.b7
    WHERE t2.a > 3 AND
          (t67.a6 < 6 OR t67.c6 IS NULL);
--#
-- source: t/join_nested.test:372
SELECT t1.a,t1.b
  FROM t1;
--#
-- source: t/join_nested.test:376
SELECT t1.a,t1.b,t2.a,t2.b,t3.a,t3.b,t4.a,t4.b,
       t5.a,t5.b,t6.a,t6.b,t7.a,t7.b,t8.a,t8.b
  FROM t1
       LEFT JOIN                
       ( 
         t2
         LEFT JOIN              
         (t3, t4)
         ON t3.a=1 AND t2.b=t4.b,
         t5 
         LEFT JOIN 
         ( 
           (t6, t7)
           LEFT JOIN 
           t8
           ON t7.b=t8.b AND t6.b < 10
         )
         ON t6.b >= 2 AND t5.b=t7.b 
       )
       ON (t3.b=2 OR t3.c IS NULL) AND (t6.b=2 OR t6.c IS NULL) AND
          (t1.b=t5.b OR t3.c IS NULL OR t6.c IS NULL or t8.c IS NULL) AND
          (t1.a != 2);
--#
-- source: t/join_nested.test:401
SELECT t1.a,t1.b,t2.a,t2.b,t34.a3,t34.b3,t34.a4,t34.b4,
       t5.a,t5.b,t67.a6,t67.b6,t67.a7,t67.b7,t8.a,t8.b
  FROM t1
       LEFT JOIN                
       ( 
         t2
         LEFT JOIN t34
         ON t34.a3=1 AND t2.b=t34.b4
         CROSS JOIN t5 
         LEFT JOIN 
         ( 
           t67
           LEFT JOIN 
           t8
           ON t67.b7=t8.b AND t67.b6 < 10
         )
         ON t67.b6 >= 2 AND t5.b=t67.b7 
       )
       ON (t34.b3=2 OR t34.c3 IS NULL) AND (t67.b6=2 OR t67.c6 IS NULL) AND
          (t1.b=t5.b OR t34.c3 IS NULL OR t67.c6 IS NULL or t8.c IS NULL) AND
          (t1.a <> 2);
--#
-- source: t/join_nested.test:424
SELECT t1.a,t1.b,t2.a,t2.b,t3.a,t3.b,t4.a,t4.b,
       t5.a,t5.b,t6.a,t6.b,t7.a,t7.b,t8.a,t8.b
  FROM t1
       LEFT JOIN                
       ( 
         t2
         LEFT JOIN              
         (t3, t4)
         ON t3.a=1 AND t2.b=t4.b,
         t5 
         LEFT JOIN 
         ( 
           (t6, t7)
           LEFT JOIN 
           t8
           ON t7.b=t8.b AND t6.b < 10
         )
         ON t6.b >= 2 AND t5.b=t7.b 
       )
       ON (t3.b=2 OR t3.c IS NULL) AND (t6.b=2 OR t6.c IS NULL) AND
          (t1.b=t5.b OR t3.c IS NULL OR t6.c IS NULL or t8.c IS NULL) AND
          (t1.a != 2)
    WHERE (t2.a >= 4 OR t2.c IS NULL);
--#
-- source: t/join_nested.test:450
SELECT t1.a,t1.b,t2.a,t2.b,t34.a3,t34.b3,t34.a4,t34.b4,
       t5.a,t5.b,t67.a6,t67.b6,t67.a7,t67.b7,t8.a,t8.b
  FROM t1
       LEFT JOIN                
       ( 
         t2
         LEFT JOIN t34
         ON t34.a3=1 AND t2.b=t34.b4
         CROSS JOIN t5 
         LEFT JOIN 
         ( 
           t67
           LEFT JOIN 
           t8
           ON t67.b7=t8.b AND t67.b6 < 10
         )
         ON t67.b6 >= 2 AND t5.b=t67.b7 
       )
       ON (t34.b3=2 OR t34.c3 IS NULL) AND (t67.b6=2 OR t67.c6 IS NULL) AND
          (t1.b=t5.b OR t34.c3 IS NULL OR t67.c6 IS NULL or t8.c IS NULL) AND
          (t1.a <> 2)
    WHERE (t2.a >= 4 OR t2.c IS NULL);
--#
-- source: t/join_nested.test:473
SELECT t0.a,t0.b
  FROM t0;
--#
-- source: t/join_nested.test:476
EXPLAIN
SELECT t0.a,t0.b,t1.a,t1.b,t2.a,t2.b,t3.a,t3.b,t4.a,t4.b,
       t5.a,t5.b,t6.a,t6.b,t7.a,t7.b,t8.a,t8.b
  FROM t0,t1
       LEFT JOIN                
       ( 
         t2
         LEFT JOIN              
         (t3, t4)
         ON t3.a=1 AND t2.b=t4.b,
         t5 
         LEFT JOIN 
         ( 
           (t6, t7)
           LEFT JOIN 
           t8
           ON t7.b=t8.b AND t6.b < 10
         )
         ON t6.b >= 2 AND t5.b=t7.b 
       )
       ON (t3.b=2 OR t3.c IS NULL) AND (t6.b=2 OR t6.c IS NULL) AND
          (t1.b=t5.b OR t3.c IS NULL OR t6.c IS NULL or t8.c IS NULL) AND
          (t1.a != 2)
    WHERE t0.a=1 AND
          t0.b=t1.b AND          
          (t2.a >= 4 OR t2.c IS NULL);
--#
-- source: t/join_nested.test:504
SELECT t0.a,t0.b,t1.a,t1.b,t2.a,t2.b,t3.a,t3.b,t4.a,t4.b,
       t5.a,t5.b,t6.a,t6.b,t7.a,t7.b,t8.a,t8.b
  FROM t0,t1
       LEFT JOIN                
       ( 
         t2
         LEFT JOIN              
         (t3, t4)
         ON t3.a=1 AND t2.b=t4.b,
         t5 
         LEFT JOIN 
         ( 
           (t6, t7)
           LEFT JOIN 
           t8
           ON t7.b=t8.b AND t6.b < 10
         )
         ON t6.b >= 2 AND t5.b=t7.b 
       )
       ON (t3.b=2 OR t3.c IS NULL) AND (t6.b=2 OR t6.c IS NULL) AND
          (t1.b=t5.b OR t3.c IS NULL OR t6.c IS NULL or t8.c IS NULL) AND
          (t1.a != 2)
    WHERE t0.a=1 AND
          t0.b=t1.b AND          
          (t2.a >= 4 OR t2.c IS NULL);
--#
-- source: t/join_nested.test:532
SELECT t0.a,t0.b,t1.a,t1.b,t2.a,t2.b,t34.a3,t34.b3,t34.a4,t34.b4,
       t5.a,t5.b,t67.a6,t67.b6,t67.a7,t67.b7,t8.a,t8.b
  FROM t0
       CROSS JOIN t1
       LEFT JOIN                
       ( 
         t2
         LEFT JOIN t34
         ON t34.a3=1 AND t2.b=t34.b4
         CROSS JOIN t5 
         LEFT JOIN 
         ( 
           t67
           LEFT JOIN 
           t8
           ON t67.b7=t8.b AND t67.b6 < 10
         )
         ON t67.b6 >= 2 AND t5.b=t67.b7 
       )
       ON (t34.b3=2 OR t34.c3 IS NULL) AND (t67.b6=2 OR t67.c6 IS NULL) AND
          (t1.b=t5.b OR t34.c3 IS NULL OR t67.c6 IS NULL or t8.c IS NULL) AND
          (t1.a <> 2)
    WHERE t0.a=1 AND
          t0.b=t1.b AND          
          (t2.a >= 4 OR t2.c IS NULL);
--#
-- source: t/join_nested.test:558
EXPLAIN
SELECT t0.a,t0.b,t1.a,t1.b,t2.a,t2.b,t3.a,t3.b,t4.a,t4.b,
       t5.a,t5.b,t6.a,t6.b,t7.a,t7.b,t8.a,t8.b,t9.a,t9.b
  FROM t0,t1
       LEFT JOIN                
       ( 
         t2
         LEFT JOIN              
         (t3, t4)
         ON t3.a=1 AND t2.b=t4.b,
         t5 
         LEFT JOIN 
         ( 
           (t6, t7)
           LEFT JOIN 
           t8
           ON t7.b=t8.b AND t6.b < 10
         )
         ON t6.b >= 2 AND t5.b=t7.b 
       )
       ON (t3.b=2 OR t3.c IS NULL) AND (t6.b=2 OR t6.c IS NULL) AND
          (t1.b=t5.b OR t3.c IS NULL OR t6.c IS NULL or t8.c IS NULL) AND
          (t1.a != 2),
       t9
     WHERE t0.a=1 AND
           t0.b=t1.b AND          
           (t2.a >= 4 OR t2.c IS NULL) AND
           (t3.a < 5 OR t3.c IS NULL) AND
           (t3.b=t4.b OR t3.c IS NULL OR t4.c IS NULL) AND
           (t5.a >=2 OR t5.c IS NULL) AND
           (t6.a >=4 OR t6.c IS NULL) AND
           (t7.a <= 2 OR t7.c IS NULL) AND
           (t8.a < 1 OR t8.c IS NULL) AND
           (t8.b=t9.b OR t8.c IS NULL) AND
           (t9.a=1);
--#
-- source: t/join_nested.test:594
SELECT t9.a,t9.b
  FROM t9;
--#
-- source: t/join_nested.test:598
SELECT t0.a,t0.b,t1.a,t1.b,t2.a,t2.b,t3.a,t3.b,t4.a,t4.b,
       t5.a,t5.b,t6.a,t6.b,t7.a,t7.b,t8.a,t8.b,t9.a,t9.b
  FROM t0,t1
       LEFT JOIN                
       ( 
         t2
         LEFT JOIN              
         (t3, t4)
         ON t3.a=1 AND t2.b=t4.b,
         t5 
         LEFT JOIN 
         ( 
           (t6, t7)
           LEFT JOIN 
           t8
           ON t7.b=t8.b AND t6.b < 10
         )
         ON t6.b >= 2 AND t5.b=t7.b 
       )
       ON (t3.b=2 OR t3.c IS NULL) AND (t6.b=2 OR t6.c IS NULL) AND
          (t1.b=t5.b OR t3.c IS NULL OR t6.c IS NULL or t8.c IS NULL) AND
          (t1.a != 2),
       t9
     WHERE t0.a=1 AND
           t0.b=t1.b AND          
           (t2.a >= 4 OR t2.c IS NULL) AND
           (t3.a < 5 OR t3.c IS NULL) AND
           (t3.b=t4.b OR t3.c IS NULL OR t4.c IS NULL) AND
           (t5.a >=2 OR t5.c IS NULL) AND
           (t6.a >=4 OR t6.c IS NULL) AND
           (t7.a <= 2 OR t7.c IS NULL) AND
           (t8.a < 1 OR t8.c IS NULL) AND
           (t8.b=t9.b OR t8.c IS NULL) AND
           (t9.a=1);
--#
-- source: t/join_nested.test:635
SELECT t0.a,t0.b,t1.a,t1.b,t2.a,t2.b,t34.a3,t34.b3,t34.a4,t34.b4,
       t5.a,t5.b,t67.a6,t67.b6,t67.a7,t67.b7,t8.a,t8.b,t9.a,t9.b
  FROM t0
       CROSS JOIN t1
       LEFT JOIN                
       ( 
         t2
         LEFT JOIN t34
         ON t34.a3=1 AND t2.b=t34.b4
         CROSS JOIN t5 
         LEFT JOIN 
         ( 
           t67
           LEFT JOIN 
           t8
           ON t67.b7=t8.b AND t67.b6 < 10
         )
         ON t67.b6 >= 2 AND t5.b=t67.b7 
       )
       ON (t34.b3=2 OR t34.c3 IS NULL) AND (t67.b6=2 OR t67.c6 IS NULL) AND
          (t1.b=t5.b OR t34.c3 IS NULL OR t67.c6 IS NULL or t8.c IS NULL) AND
          (t1.a <> 2),
       t9
     WHERE t0.a=1 AND
           t0.b=t1.b AND          
           (t2.a >= 4 OR t2.c IS NULL) AND
           (t34.a3 < 5 OR t34.c3 IS NULL) AND
           (t34.b3=t34.b4 OR t34.c3 IS NULL OR t34.c4 IS NULL) AND
           (t5.a >=2 OR t5.c IS NULL) AND
           (t67.a6 >=4 OR t67.c6 IS NULL) AND
           (t67.a7 <= 2 OR t67.c7 IS NULL) AND
           (t8.a < 1 OR t8.c IS NULL) AND
           (t8.b=t9.b OR t8.c IS NULL) AND
           (t9.a=1);
--#
-- source: t/join_nested.test:680
SELECT t2.a,t2.b,t3.a,t3.b
  FROM t2 
       LEFT JOIN              
       t3
       ON t2.b=t3.b;
--#
-- source: t/join_nested.test:687
SELECT t1.a,t1.b,t2.a,t2.b,t3.a,t3.b
  FROM t1, t2 
       LEFT JOIN              
       t3
       ON t2.b=t3.b
    WHERE t1.a <= 2;
--#
-- source: t/join_nested.test:696
SELECT t1.a,t1.b,t2.a,t2.b,t3.a,t3.b
  FROM t1
       CROSS JOIN t2
       LEFT JOIN              
       t3
       ON t2.b=t3.b
    WHERE t1.a <= 2;
--#
-- source: t/join_nested.test:705
SELECT t1.a,t1.b,t2.a,t2.b,t3.a,t3.b
  FROM t1, t3 
       RIGHT JOIN              
       t2
       ON t2.b=t3.b
    WHERE t1.a <= 2;
--#
-- source: t/join_nested.test:714
SELECT t1.a,t1.b,t2.a,t2.b,t3.a,t3.b
  FROM t1 CROSS JOIN
       (
         t3
         RIGHT JOIN              
         t2
         ON t2.b=t3.b
       )
    WHERE t1.a <= 2;
--#
-- source: t/join_nested.test:737
SELECT t2.a,t2.b,t3.a,t3.b,t4.a,t4.b
  FROM t2
       LEFT JOIN              
       (t3 CROSS JOIN t4)
       ON t3.a=1 AND t2.b=t4.b;
--#
-- source: t/join_nested.test:744
SELECT t1.a,t1.b,t2.a,t2.b,t3.a,t3.b,t4.a,t4.b
  FROM t1 CROSS JOIN
       (
         t2 
         LEFT JOIN              
         (t3, t4)
         ON t3.a=1 AND t2.b=t4.b
       )
    WHERE t1.a <= 2;
--#
-- source: t/join_nested.test:756
SELECT t1.a,t1.b,t2.a,t2.b,t3.a,t3.b,t4.a,t4.b
  FROM t1 CROSS JOIN
       (
         t2
         LEFT JOIN              
         (t3 CROSS JOIN t4)
         ON t3.a=1 AND t2.b=t4.b
       )
    WHERE t1.a <= 2;
--#
-- source: t/join_nested.test:767
SELECT t1.a,t1.b,t2.a,t2.b,t3.a,t3.b,t4.a,t4.b
  FROM t1, (t3, t4) 
       RIGHT JOIN              
       t2
       ON t3.a=1 AND t2.b=t4.b
    WHERE t1.a <= 2;
--#
-- source: t/join_nested.test:776
SELECT t1.a,t1.b,t2.a,t2.b,t3.a,t3.b,t4.a,t4.b
  FROM t1 CROSS JOIN
       (
         (t3 CROSS JOIN t4)
         RIGHT JOIN              
         t2
         ON t3.a=1 AND t2.b=t4.b
       )
    WHERE t1.a <= 2;
--#
-- source: t/join_nested.test:806
EXPLAIN
SELECT t1.a,t1.b,t2.a,t2.b,t3.a,t3.b,t4.a,t4.b
  FROM t1, (t3, t4)
       RIGHT JOIN
       t2
       ON t3.a=1 AND t2.b=t4.b
    WHERE t1.a <= 2;
--#
-- source: t/join_nested.test:814
CREATE INDEX idx_b ON t2(b);
--#
-- source: t/join_nested.test:816
EXPLAIN
SELECT t2.a,t2.b,t3.a,t3.b,t4.a,t4.b
  FROM (t3,t4)
       LEFT JOIN              
       (t1,t2)
       ON t3.a=1 AND t3.b=t2.b AND t2.b=t4.b;
--#
-- source: t/join_nested.test:824
SELECT t2.a,t2.b,t3.a,t3.b,t4.a,t4.b
  FROM (t3,t4)
       LEFT JOIN              
       (t1,t2)
       ON t3.a=1 AND t3.b=t2.b AND t2.b=t4.b;
--#
-- source: t/join_nested.test:832
SELECT t2.a,t2.b,t3.a,t3.b,t4.a,t4.b
  FROM (t3 CROSS JOIN t4)
       LEFT JOIN              
       (t1 CROSS JOIN t2)
       ON t3.a=1 AND t3.b=t2.b AND t2.b=t4.b;
--#
-- source: t/join_nested.test:874
CREATE INDEX idx_b ON t4(b);
--#
-- source: t/join_nested.test:875
CREATE INDEX idx_b ON t5(b);
--#
-- source: t/join_nested.test:913
CREATE INDEX idx_b ON t8(b);
--#
-- source: t/join_nested.test:951
CREATE INDEX idx_b ON t1(b);
--#
-- source: t/join_nested.test:952
CREATE INDEX idx_a ON t0(a);
--#
-- source: t/join_nested.test:1028
SELECT t0.a,t0.b,t1.a,t1.b,t2.a,t2.b,t34.a3,t34.b3,t34.a4,t34.b4,
       t5.a,t5.b,t67.a6,t67.b6,t67.a7,t67.b7,t8.a,t8.b,t9.a,t9.b
  FROM t0
       CROSS JOIN t1
       LEFT JOIN                
       ( 
         t2
         LEFT JOIN              
         t34
         ON t34.a3=1 AND t2.b=t34.b4
         CROSS JOIN t5 
         LEFT JOIN 
         ( 
           t67
           LEFT JOIN 
           t8
           ON t67.b7=t8.b AND t67.b6 < 10
         )
         ON t67.b6 >= 2 AND t5.b=t67.b7 
       )
       ON (t34.b3=2 OR t34.c3 IS NULL) AND (t67.b6=2 OR t67.c6 IS NULL) AND
          (t1.b=t5.b OR t34.c3 IS NULL OR t67.c6 IS NULL or t8.c IS NULL) AND
          (t1.a <> 2)
       CROSS JOIN t9
     WHERE t0.a=1 AND
           t0.b=t1.b AND          
           (t2.a >= 4 OR t2.c IS NULL) AND
           (t34.a3 < 5 OR t34.c3 IS NULL) AND
           (t34.b3=t34.b4 OR t34.c3 IS NULL OR t34.c4 IS NULL) AND
           (t5.a >=2 OR t5.c IS NULL) AND
           (t67.a6 >=4 OR t67.c6 IS NULL) AND
           (t67.a7 <= 2 OR t67.c7 IS NULL) AND
           (t8.a < 1 OR t8.c IS NULL) AND
           (t8.b=t9.b OR t8.c IS NULL) AND
           (t9.a=1);
--#
-- source: t/join_nested.test:1071
SELECT t2.a,t2.b,t3.a,t3.b
  FROM t2 LEFT JOIN t3 ON t2.b=t3.b
    WHERE t2.a = 4 OR (t2.a > 4 AND t3.a IS NULL);
--#
-- source: t/join_nested.test:1076
SELECT t2.a,t2.b,t3.a,t3.b
  FROM t2 LEFT JOIN (t3) ON t2.b=t3.b
    WHERE t2.a = 4 OR (t2.a > 4 AND t3.a IS NULL);
--#
-- source: t/join_nested.test:1085
SELECT t2.a,t2.b,t3.a1,t3.b
  FROM t2 LEFT JOIN t3 ON t2.b=t3.b
    WHERE t2.a = 4 OR (t2.a > 4 AND t3.a1 IS NULL);
--#
-- source: t/join_nested.test:1090
SELECT t2.a,t2.b,t3.a1,t3.b
  FROM t2 NATURAL LEFT JOIN t3
    WHERE t2.a = 4 OR (t2.a > 4 AND t3.a1 IS NULL);
--#
-- source: t/join_nested.test:1094
DROP TABLE t0,t1,t2,t3,t4,t5,t6,t7,t8,t9;
--#
-- source: t/join_nested.test:1095
DROP TABLE t34, t345, t67;
--#
-- source: t/join_nested.test:1099
CREATE TABLE t3 (a int);
--#
-- source: t/join_nested.test:1109
SELECT * FROM t1 LEFT JOIN (t2 LEFT JOIN t3 ON t2.a=t3.a) ON t1.a=t3.a;
--#
-- source: t/join_nested.test:1129
CREATE TABLE t1(a int, key (a));
--#
-- source: t/join_nested.test:1130
CREATE TABLE t2(b int, key (b));
--#
-- source: t/join_nested.test:1131
CREATE TABLE t3(c int, key (c));
--#
-- source: t/join_nested.test:1133
INSERT INTO t1 VALUES (NULL), (0), (1), (2), (3), (4), (5), (6), (7), (8), (9),
(10), (11), (12), (13), (14), (15), (16), (17), (18), (19);
--#
-- source: t/join_nested.test:1136
INSERT INTO t2 VALUES (NULL), (0), (1), (2), (3), (4), (5), (6), (7), (8), (9),
(10), (11), (12), (13), (14), (15), (16), (17), (18), (19);
--#
-- source: t/join_nested.test:1139
INSERT INTO t3 VALUES (0), (1), (2), (3), (4), (5);
--#
-- source: t/join_nested.test:1142
EXPLAIN SELECT a, b, c FROM t1 LEFT JOIN (t2, t3) ON c < 3 and b = c;
--#
-- source: t/join_nested.test:1143
EXPLAIN SELECT a, b, c FROM t1 LEFT JOIN (t2, t3) ON b < 3 and b = c;
--#
-- source: t/join_nested.test:1145
SELECT a, b, c FROM t1 LEFT JOIN (t2, t3) ON b < 3 and b = c;
--#
-- source: t/join_nested.test:1160
CREATE TABLE t2 (c21 int);
--#
-- source: t/join_nested.test:1161
CREATE TABLE t3 (c31 int);
--#
-- source: t/join_nested.test:1163
INSERT INTO t1 VALUES (4), (5);
--#
-- source: t/join_nested.test:1166
SELECT * FROM t1 LEFT JOIN t2 ON c11=c21;
--#
-- source: t/join_nested.test:1167
EXPLAIN SELECT * FROM t1 LEFT JOIN t2 ON c11=c21;
--#
-- source: t/join_nested.test:1169
SELECT * FROM t1 LEFT JOIN (t2 LEFT JOIN t3 ON c21=c31) ON c11=c21;
--#
-- source: t/join_nested.test:1170
EXPLAIN SELECT * FROM t1 LEFT JOIN (t2 LEFT JOIN t3 ON c21=c31) ON c11=c21;
--#
-- source: t/join_nested.test:1178
CREATE TABLE t1 (goods int(12) NOT NULL, price varchar(128) NOT NULL);
--#
-- source: t/join_nested.test:1179
INSERT INTO t1 VALUES (23, 2340), (26, 9900);
--#
-- source: t/join_nested.test:1181
CREATE TABLE t2 (goods int(12), name varchar(50), shop char(2));
--#
-- source: t/join_nested.test:1182
INSERT INTO t2 VALUES (23, 'as300', 'fr'), (26, 'as600', 'fr');
--#
-- source: t/join_nested.test:1184
create table t3 (groupid int(12) NOT NULL, goodsid int(12) NOT NULL);
--#
-- source: t/join_nested.test:1185
INSERT INTO t3 VALUES (3,23), (6,26);
--#
-- source: t/join_nested.test:1187
CREATE TABLE t4 (groupid int(12));
--#
-- source: t/join_nested.test:1188
INSERT INTO t4 VALUES (1), (2), (3), (4), (5), (6);
--#
-- source: t/join_nested.test:1191
SELECT * FROM
(SELECT DISTINCT gl.groupid, gp.price
  FROM t4 gl 
       LEFT JOIN
       (t3 g INNER JOIN t2 p ON g.goodsid = p.goods 
             INNER JOIN t1 gp ON p.goods = gp.goods)
       ON gl.groupid = g.groupid and p.shop = 'fr') t;
--#
-- source: t/join_nested.test:1199
CREATE VIEW v1 AS
SELECT g.groupid groupid, p.goods goods,  
       p.name name, p.shop shop, 
       gp.price price
  FROM t3 g INNER JOIN t2 p ON g.goodsid = p.goods
            INNER JOIN t1 gp on p.goods = gp.goods;
--#
-- source: t/join_nested.test:1206
CREATE VIEW v2 AS
SELECT DISTINCT g.groupid, fr.price
  FROM t4 g
       LEFT JOIN
       v1 fr on g.groupid = fr.groupid and fr.shop = 'fr';
--#
-- source: t/join_nested.test:1216
SELECT * FROM 
(SELECT DISTINCT g.groupid, fr.price
  FROM t4 g
       LEFT JOIN
       v1 fr on g.groupid = fr.groupid and fr.shop = 'fr') t;
--#
-- source: t/join_nested.test:1230
CREATE TABLE t2(b int);
--#
-- source: t/join_nested.test:1231
CREATE TABLE t3(c int, d int);
--#
-- source: t/join_nested.test:1232
CREATE TABLE t4(d int);
--#
-- source: t/join_nested.test:1233
CREATE TABLE t5(e int, f int);
--#
-- source: t/join_nested.test:1234
CREATE TABLE t6(f int);
--#
-- source: t/join_nested.test:1235
CREATE VIEW v1 AS 
  SELECT e FROM t5 JOIN t6 ON t5.e=t6.f;
--#
-- source: t/join_nested.test:1237
CREATE VIEW v2 AS 
  SELECT e FROM t5 NATURAL JOIN t6;
--#
-- source: t/join_nested.test:1240
SELECT t1.a FROM t1 JOIN t2 ON a=b JOIN t3 ON a=c JOIN t4 USING(d);
--#
-- source: t/join_nested.test:1242
SELECT t1.x FROM t1 JOIN t2 ON a=b JOIN t3 ON a=c JOIN t4 USING(d);
--#
-- source: t/join_nested.test:1243
SELECT t1.a FROM t1 JOIN t2 ON a=b JOIN t3 ON a=c NATURAL JOIN t4;
--#
-- source: t/join_nested.test:1245
SELECT t1.x FROM t1 JOIN t2 ON a=b JOIN t3 ON a=c NATURAL JOIN t4;
--#
-- source: t/join_nested.test:1246
SELECT v1.e FROM v1 JOIN t2 ON e=b JOIN t3 ON e=c JOIN t4 USING(d);
--#
-- source: t/join_nested.test:1248
SELECT v1.x FROM v1 JOIN t2 ON e=b JOIN t3 ON e=c JOIN t4 USING(d);
--#
-- source: t/join_nested.test:1249
SELECT v2.e FROM v2 JOIN t2 ON e=b JOIN t3 ON e=c JOIN t4 USING(d);
--#
-- source: t/join_nested.test:1251
SELECT v2.x FROM v2 JOIN t2 ON e=b JOIN t3 ON e=c JOIN t4 USING(d);
--#
-- source: t/join_nested.test:1254
DROP TABLE t1, t2, t3, t4, t5, t6;
--#
-- source: t/join_nested.test:1259
create table t1 (id1 int(11) not null);
--#
-- source: t/join_nested.test:1262
create table t2 (id2 int(11) not null);
--#
-- source: t/join_nested.test:1263
insert into t2 values (1),(2),(3),(4);
--#
-- source: t/join_nested.test:1265
create table t3 (id3 char(16) not null);
--#
-- source: t/join_nested.test:1266
insert into t3 values ('100');
--#
-- source: t/join_nested.test:1268
create table t4 (id2 int(11) not null, id3 char(16));
--#
-- source: t/join_nested.test:1270
create table t5 (id1 int(11) not null, key (id1));
--#
-- source: t/join_nested.test:1271
insert into t5 values (1),(2),(1);
--#
-- source: t/join_nested.test:1273
create view v1 as
  select t4.id3 from t4 join t2 on t4.id2 = t2.id2;
--#
-- source: t/join_nested.test:1276
select t1.id1 from t1 inner join (t3 left join v1 on t3.id3 = v1.id3);
--#
-- source: t/join_nested.test:1281
create table t0 (a int);
--#
-- source: t/join_nested.test:1282
insert into t0 values (0),(1),(2),(3);
--#
-- source: t/join_nested.test:1284
insert into t1 select A.a + 10*(B.a) from t0 A, t0 B;
--#
-- source: t/join_nested.test:1287
insert into t2 values (1,1), (2,2), (3,3);
--#
-- source: t/join_nested.test:1289
create table t3(a int, b int, filler char(200), key(a));
--#
-- source: t/join_nested.test:1290
insert into t3 select a,a,'filler' from t1;
--#
-- source: t/join_nested.test:1293
create table t4 like t3;
--#
-- source: t/join_nested.test:1297
create table t5 like t4;
--#
-- source: t/join_nested.test:1298
insert into t5 select * from t4;
--#
-- source: t/join_nested.test:1301
create table t6 like t5;
--#
-- source: t/join_nested.test:1302
insert into t6 select * from t5;
--#
-- source: t/join_nested.test:1305
create table t7 like t6;
--#
-- source: t/join_nested.test:1306
insert into t7 select * from t6;
--#
-- source: t/join_nested.test:1310
explain select * from t4 join 
  t2 left join (t3 join t5 on t5.a=t3.b) on t3.a=t2.b where t4.a<=>t3.b;
--#
-- source: t/join_nested.test:1314
explain select * from (t4 join t6 on t6.a=t4.b) right join t3 on t4.a=t3.b
  join t2 left join (t5 join t7 on t7.a=t5.b) on t5.a=t2.b where t3.a<=>t2.b;
--#
-- source: t/join_nested.test:1318
explain select * from t2 left join
  (t3 left join (t4 join t6 on t6.a=t4.b) on t4.a=t3.b 
   join t5 on t5.a=t3.b) on t3.a=t2.b;
--#
-- source: t/join_nested.test:1322
drop table t0, t1, t2, t3, t4, t5, t6, t7;
--#
-- source: t/join_nested.test:1327
create table t2 (a int, filler char(100), key(a));
--#
-- source: t/join_nested.test:1328
insert into t2 select A.a + 10*B.a, '' from t1 A, t1 B;
--#
-- source: t/join_nested.test:1329
create table t3 like t2;
--#
-- source: t/join_nested.test:1330
insert into t3 select * from t2;
--#
-- source: t/join_nested.test:1332
explain select * from t1 left join 
  (t2 left join t3 on (t2.a = t3.a)) 
  on (t1.a = t2.a);
--#
-- source: t/join_nested.test:1341
CREATE TABLE t1 (id int NOT NULL PRIMARY KEY, type varchar(10));
--#
-- source: t/join_nested.test:1342
CREATE TABLE t2 (pid int NOT NULL PRIMARY KEY, type varchar(10));
--#
-- source: t/join_nested.test:1343
CREATE TABLE t3 (cid int NOT NULL PRIMARY KEY,
                 id int NOT NULL,
                 pid int NOT NULL);
--#
-- source: t/join_nested.test:1347
INSERT INTO t1 VALUES (1, 'A'), (3, 'C');
--#
-- source: t/join_nested.test:1348
INSERT INTO t2 VALUES (1, 'A'), (3, 'C');
--#
-- source: t/join_nested.test:1349
INSERT INTO t3 VALUES (1, 1, 1), (3, 3, 3);
--#
-- source: t/join_nested.test:1351
SELECT * FROM t1 p LEFT JOIN (t3 JOIN t1)
                     ON (t1.id=t3.id AND t1.type='B' AND p.id=t3.id)
                   LEFT JOIN t2 ON (t3.pid=t2.pid)
  WHERE p.id=1;
--#
-- source: t/join_nested.test:1356
CREATE VIEW v1 AS
  SELECT t3.* FROM t3 JOIN t1 ON t1.id=t3.id AND t1.type='B';
--#
-- source: t/join_nested.test:1359
SELECT * FROM t1 p LEFT JOIN v1 ON p.id=v1.id
                   LEFT JOIN t2 ON v1.pid=t2.pid
  WHERE p.id=1;
--#
-- source: t/join_nested.test:1371
CREATE TABLE t1 (id1 int PRIMARY KEY, id2 int);
--#
-- source: t/join_nested.test:1372
CREATE TABLE t2 (id1 int PRIMARY KEY, id2 int);
--#
-- source: t/join_nested.test:1373
CREATE TABLE t3 (id1 int PRIMARY KEY, id2 int);
--#
-- source: t/join_nested.test:1374
CREATE TABLE t4 (id1 int PRIMARY KEY, id2 int);
--#
-- source: t/join_nested.test:1375
CREATE TABLE t5 (id1 int PRIMARY KEY, id2 int);
--#
-- source: t/join_nested.test:1377
SELECT t1.id1 AS id, t5.id1 AS ngroupbynsa
  FROM t1 INNER JOIN t2 ON t2.id2 = t1.id1
       LEFT OUTER JOIN
       (t3 INNER JOIN t4 ON t4.id1 = t3.id2 INNER JOIN t5 ON t4.id2 = t5.id1)
       ON t3.id2 IS NOT NULL
    WHERE t1.id1=2;
--#
-- source: t/join_nested.test:1397
INSERT INTO t1 VALUES (1,1), (2,1), (3,2);
--#
-- source: t/join_nested.test:1398
INSERT INTO t2 VALUES (2,1), (3,2), (4,3);
--#
-- source: t/join_nested.test:1399
INSERT INTO t3 VALUES (1,1), (3,2), (2,NULL);
--#
-- source: t/join_nested.test:1400
INSERT INTO t4 VALUES (1,1), (2,1), (3,3);
--#
-- source: t/join_nested.test:1401
INSERT INTO t5 VALUES (1,1), (2,2), (3,3), (4,3);
--#
-- source: t/join_nested.test:1415
DROP TABLE t1,t2,t3,t4,t5;
--#
-- source: t/join_nested.test:1422
CREATE TABLE t1 (
  id int NOT NULL PRIMARY KEY,
  ct int DEFAULT NULL,
  pc int DEFAULT NULL,
  INDEX idx_ct (ct),
  INDEX idx_pc (pc)
);
--#
-- source: t/join_nested.test:1429
INSERT INTO t1 VALUES  
 (1,NULL,NULL),(2,NULL,NULL),(3,NULL,NULL),(4,NULL,NULL),(5,NULL,NULL);
--#
-- source: t/join_nested.test:1432
CREATE TABLE t2 (
  id int NOT NULL PRIMARY KEY,
  sr int NOT NULL,
  nm varchar(255) NOT NULL,
  INDEX idx_sr (sr)
);
--#
-- source: t/join_nested.test:1438
INSERT INTO t2 VALUES
  (2441905,4308,'LesAbymes'),(2441906,4308,'Anse-Bertrand');
--#
-- source: t/join_nested.test:1441
CREATE TABLE t3 (
  id int NOT NULL PRIMARY KEY,
  ct int NOT NULL,
  ln int NOT NULL,
  INDEX idx_ct (ct),
  INDEX idx_ln (ln)
);
--#
-- source: t/join_nested.test:1449
CREATE TABLE t4 (
  id int NOT NULL PRIMARY KEY,
  nm varchar(255) NOT NULL
);
--#
-- source: t/join_nested.test:1454
INSERT INTO t4 VALUES (4308,'Guadeloupe'),(4309,'Martinique');
--#
-- source: t/join_nested.test:1456
SELECT t1.*
  FROM t1 LEFT JOIN
       (t2 LEFT JOIN t3 ON t3.ct=t2.id AND t3.ln='5') ON t1.ct=t2.id
    WHERE t1.id='5';
--#
-- source: t/join_nested.test:1461
SELECT t1.*, t4.nm
  FROM t1 LEFT JOIN
      (t2 LEFT JOIN t3 ON t3.ct=t2.id AND t3.ln='5') ON t1.ct=t2.id
          LEFT JOIN t4 ON t2.sr=t4.id
    WHERE t1.id='5';
--#
-- source: t/join_nested.test:1475
CREATE TABLE t4 (a INT, c INT);
--#
-- source: t/join_nested.test:1476
CREATE TABLE t5 (a INT, c INT);
--#
-- source: t/join_nested.test:1478
SELECT b FROM t1 JOIN (t2 LEFT JOIN t3 USING (a) LEFT JOIN t4 USING (a)
LEFT JOIN t5 USING (a)) USING (a);
--#
-- source: t/join_nested.test:1482
SELECT c FROM t1 JOIN (t2 LEFT JOIN t3 USING (a) LEFT JOIN t4 USING (a)
LEFT JOIN t5 USING (a)) USING (a);
--#
-- source: t/join_nested.test:1485
SELECT b FROM t1 JOIN (t2 JOIN t3 USING (a) JOIN t4 USING (a)
JOIN t5 USING (a)) USING (a);
--#
-- source: t/join_nested.test:1489
SELECT c FROM t1 JOIN (t2 JOIN t3 USING (a) JOIN t4 USING (a)
JOIN t5 USING (a)) USING (a);
--#
-- source: t/join_nested.test:1495
CREATE TABLE t3 (a INT, b INT);
--#
-- source: t/join_nested.test:1498
INSERT INTO t2 VALUES (1,1);
--#
-- source: t/join_nested.test:1502
SELECT * FROM t1 JOIN (t2 JOIN t3 USING (b)) USING (a);
--#
-- source: t/join_nested.test:1510
CREATE TABLE t1 (
  carrier char(2) default NULL,
  id int NOT NULL auto_increment PRIMARY KEY
) CHARSET utf8mb4;
--#
-- source: t/join_nested.test:1514
INSERT INTO t1 VALUES
  ('CO',235371754),('CO',235376554),('CO',235376884),('CO',235377874),
  ('CO',231060394),('CO',231059224),('CO',231059314),('CO',231060484),
  ('CO',231060274),('CO',231060124),('CO',231060244),('CO',231058594),
  ('CO',231058924),('CO',231058504),('CO',231059344),('CO',231060424),
  ('CO',231059554),('CO',231060304),('CO',231059644),('CO',231059464),
  ('CO',231059764),('CO',231058294),('CO',231058624),('CO',231058864),
  ('CO',231059374),('CO',231059584),('CO',231059734),('CO',231059014),
  ('CO',231059854),('CO',231059494),('CO',231059794),('CO',231058534),
  ('CO',231058324),('CO',231058684),('CO',231059524),('CO',231059974);
--#
-- source: t/join_nested.test:1525
CREATE TABLE t2 (
  scan_date date default NULL,
  package_id int default NULL,
  INDEX scan_date(scan_date),
  INDEX package_id(package_id)
);
--#
-- source: t/join_nested.test:1531
INSERT INTO t2 VALUES
  ('2008-12-29',231062944),('2008-12-29',231065764),('2008-12-29',231066124),
  ('2008-12-29',231060094),('2008-12-29',231061054),('2008-12-29',231065644),
  ('2008-12-29',231064384),('2008-12-29',231064444),('2008-12-29',231073774),
  ('2008-12-29',231058594),('2008-12-29',231059374),('2008-12-29',231066004),
  ('2008-12-29',231068494),('2008-12-29',231070174),('2008-12-29',231071884),
  ('2008-12-29',231063274),('2008-12-29',231063754),('2008-12-29',231064144),
  ('2008-12-29',231069424),('2008-12-29',231073714),('2008-12-29',231058414),
  ('2008-12-29',231060994),('2008-12-29',231069154),('2008-12-29',231068614),
  ('2008-12-29',231071464),('2008-12-29',231074014),('2008-12-29',231059614),
  ('2008-12-29',231059074),('2008-12-29',231059464),('2008-12-29',231069094),
  ('2008-12-29',231067294),('2008-12-29',231070144),('2008-12-29',231073804),
  ('2008-12-29',231072634),('2008-12-29',231058294),('2008-12-29',231065344),
  ('2008-12-29',231066094),('2008-12-29',231069034),('2008-12-29',231058594),
  ('2008-12-29',231059854),('2008-12-29',231059884),('2008-12-29',231059914),
  ('2008-12-29',231063664),('2008-12-29',231063814),('2008-12-29',231063904);
--#
-- source: t/join_nested.test:1548
CREATE TABLE t3 (
  package_id int default NULL,
  INDEX package_id(package_id)
);
--#
-- source: t/join_nested.test:1552
INSERT INTO t3 VALUES
  (231058294),(231058324),(231058354),(231058384),(231058414),(231058444),
  (231058474),(231058504),(231058534),(231058564),(231058594),(231058624),
  (231058684),(231058744),(231058804),(231058864),(231058924),(231058954),
  (231059014),(231059074),(231059104),(231059134),(231059164),(231059194),
  (231059224),(231059254),(231059284),(231059314),(231059344),(231059374),
  (231059404),(231059434),(231059464),(231059494),(231059524),(231059554),
  (231059584),(231059614),(231059644),(231059674),(231059704),(231059734),
  (231059764),(231059794),(231059824),(231059854),(231059884),(231059914),
  (231059944),(231059974),(231060004),(231060034),(231060064),(231060094),
  (231060124),(231060154),(231060184),(231060214),(231060244),(231060274),
  (231060304),(231060334),(231060364),(231060394),(231060424),(231060454),
  (231060484),(231060514),(231060544),(231060574),(231060604),(231060634),
  (231060664),(231060694),(231060724),(231060754),(231060784),(231060814),
  (231060844),(231060874),(231060904),(231060934),(231060964),(231060994),
  (231061024),(231061054),(231061084),(231061144),(231061174),(231061204),
  (231061234),(231061294),(231061354),(231061384),(231061414),(231061474),
  (231061564),(231061594),(231061624),(231061684),(231061714),(231061774),
  (231061804),(231061894),(231061984),(231062074),(231062134),(231062224),
  (231062254),(231062314),(231062374),(231062434),(231062494),(231062554),
  (231062584),(231062614),(231062644),(231062704),(231062734),(231062794),
  (231062854),(231062884),(231062944),(231063004),(231063034),(231063064),
  (231063124),(231063154),(231063184),(231063214),(231063274),(231063334),
  (231063394),(231063424),(231063454),(231063514),(231063574),(231063664);
--#
-- source: t/join_nested.test:1577
CREATE TABLE t4 (
  carrier char(2) NOT NULL default '' PRIMARY KEY,
  id int(11) default NULL,
  INDEX id(id)
) CHARSET utf8mb4;
--#
-- source: t/join_nested.test:1582
INSERT INTO t4 VALUES
  ('99',6),('SK',456),('UA',486),('AI',1081),('OS',1111),('VS',1510);
--#
-- source: t/join_nested.test:1585
CREATE TABLE t5 (
  carrier_id int default NULL,
  INDEX carrier_id(carrier_id)
);
--#
-- source: t/join_nested.test:1589
INSERT INTO t5 VALUES
  (6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),
  (6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),
  (6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),
  (6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),
  (6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),
  (6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(6),(456),(456),(456),
  (456),(456),(456),(456),(456),(456),(456),(456),(456),(456),(456),(456),
  (456),(486),(1081),(1111),(1111),(1111),(1111),(1510);
--#
-- source: t/join_nested.test:1599
SELECT COUNT(*) 
  FROM((t2 JOIN t1 ON t2.package_id = t1.id) 
        JOIN t3 ON t3.package_id = t1.id);
--#
-- source: t/join_nested.test:1603
EXPLAIN
SELECT COUNT(*) 
  FROM ((t2 JOIN t1 ON t2.package_id = t1.id) 
         JOIN t3 ON t3.package_id = t1.id)
       LEFT JOIN 
       (t5 JOIN t4 ON t5.carrier_id = t4.id)
       ON t4.carrier = t1.carrier;
--#
-- source: t/join_nested.test:1610
SELECT COUNT(*) 
  FROM ((t2 JOIN t1 ON t2.package_id = t1.id) 
        JOIN t3 ON t3.package_id = t1.id)
       LEFT JOIN 
       (t5 JOIN t4 ON t5.carrier_id = t4.id)
       ON t4.carrier = t1.carrier;
--#
-- source: t/join_nested.test:1625
CREATE TABLE t (
  a INT,
  b CHAR(255),
  c CHAR(255),
  d INT,
  e INT,
  PRIMARY KEY (e),
  KEY (d)
) ENGINE=InnoDB;
--#
-- source: t/join_nested.test:1635
INSERT INTO t VALUES
(1, '14effca2', 'cffa3819', 98927, 8767),
(1, '2f7cbd33', '421aff88', 87613, 70956),
(1, '5c44507d', '05fd27d3', 36002, 5146),
(1, '6542ee43', 'c09ee30f', 3673, 91467),
(1, '786737dd', '6ac95ccb', 46890, 62953),
(1, '8929d195', '64102e63', 50531, 9712),
(1, '8cc0c106', '17283316', 16399, 26119),
(1, '8f3063de', 'ce5d0f35', 21769, 76667),
(1, 'c32c9202', 'c9525fe8', 12704, 43998),
(1, 'c5567e1c', 'bc2e97e6', 85805, 84174),
(1, 'c7acb4d4', '6d67fea7', 58347, 51235),
(1, 'dbd66341', '03b59a03', 46577, 52495),
(1, 'f8e0354e', '41a6e523', 36055, 32646),
(1, 'fb66b513', '10f3de43', 41297, 74334),
(1, 'ffec6d1b', '2fca4073', 12896, 95807),
(1, 'aa3fcff8', 'f4981ed8', 99211, 18778);
--#
-- source: t/join_nested.test:1656
SELECT a.c AS c FROM (
  SELECT a.c AS c FROM (
    SELECT a.a AS c FROM t AS a
    INNER JOIN t AS b ON a.b > b.b
  ) AS a
  INNER JOIN t AS b ON a.c >= b.a
) AS a
INNER JOIN t AS b ON a.c >= b.d;
--#
-- source: t/join_nested.test:1676
SELECT * FROM performance_schema.memory_summary_by_thread_by_event_name
WHERE event_name = 'memory/sql/thd::main_mem_root'
AND thread_id = ps_thread_id(connection_id())
AND sum_number_of_bytes_alloc > 1000000;
--#
-- source: t/join_nested.test:1689
CREATE TABLE t0(a0 INT);
--#
-- source: t/join_nested.test:1690
INSERT INTO t0 VALUES (1), (2);
--#
-- source: t/join_nested.test:1692
CREATE TABLE t1 (a1 INT);
--#
-- source: t/join_nested.test:1693
INSERT INTO t1 VALUES (1), (2), (1);
--#
-- source: t/join_nested.test:1695
CREATE TABLE t2 (pk2 INT PRIMARY KEY);
--#
-- source: t/join_nested.test:1698
CREATE TABLE t3 (a3 INT, b3 INT, KEY (b3));
--#
-- source: t/join_nested.test:1699
INSERT INTO t3(b3) VALUES (1), (2), (3), (4);
--#
-- source: t/join_nested.test:1712
DROP TABLE t0, t1, t2, t3;
--#
-- source: t/join_nested_bka.test:12
CREATE TABLE t5 (a int, b int, c int, PRIMARY KEY(a), KEY b_i (b));
--#
-- source: t/join_nested_bka.test:13
CREATE TABLE t6 (a int, b int, c int, PRIMARY KEY(a), KEY b_i (b));
--#
-- source: t/join_nested_bka.test:14
CREATE TABLE t7 (a int, b int, c int, PRIMARY KEY(a), KEY b_i (b));
--#
-- source: t/join_nested_bka.test:15
CREATE TABLE t8 (a int, b int, c int, PRIMARY KEY(a), KEY b_i (b));
--#
-- source: t/join_nested_bka.test:17
INSERT INTO t5 VALUES (1,1,0), (2,2,0), (3,3,0);
--#
-- source: t/join_nested_bka.test:18
INSERT INTO t6 VALUES (1,2,0), (3,2,0), (6,1,0);
--#
-- source: t/join_nested_bka.test:22
EXPLAIN
SELECT t5.a,t5.b,t6.a,t6.b,t7.a,t7.b,t8.a,t8.b
  FROM t5 
       LEFT JOIN 
       ( 
         (t6, t7)
         LEFT JOIN 
         t8
         ON t7.b=t8.b AND t6.b < 10
       )
       ON t6.b >= 2 AND t5.b=t7.b AND
          (t8.a > 0 OR t8.c IS NULL);
--#
-- source: t/join_nested_bka.test:36
SELECT t5.a,t5.b,t6.a,t6.b,t7.a,t7.b,t8.a,t8.b
  FROM t5 
       LEFT JOIN 
       ( 
         (t6, t7)
         LEFT JOIN 
         t8
         ON t7.b=t8.b AND t6.b < 10
       )
       ON t6.b >= 2 AND t5.b=t7.b AND
          (t8.a > 0 OR t8.c IS NULL);
--#
-- source: t/join_nested_bka.test:48
DROP TABLE t5, t6, t7, t8;
--#
-- source: t/join_nested_bka.test:54
INSERT INTO t5 VALUES (1,3,0), (3,2,0);
--#
-- source: t/join_nested_bka.test:55
INSERT INTO t6 VALUES (3,3,0);
--#
-- source: t/join_nested_bka.test:56
INSERT INTO t7 VALUES (1,2,0);
--#
-- source: t/join_nested_bka.test:57
INSERT INTO t8 VALUES (1,1,0);
--#
-- source: t/join_nested_bka.test:59
EXPLAIN
SELECT t5.a,t5.b,t6.a,t6.b,t7.a,t7.b,t8.a,t8.b
  FROM t5 LEFT JOIN                
       (t6 LEFT JOIN t7 ON t7.a=1, t8)
       ON (t5.b=t8.b);
--#
-- source: t/join_nested_bka.test:66
SELECT t5.a,t5.b,t6.a,t6.b,t7.a,t7.b,t8.a,t8.b
  FROM t5 LEFT JOIN                
       (t6 LEFT JOIN t7 ON t7.a=1, t8)
       ON (t5.b=t8.b);
--#
-- source: t/join_nested_bka.test:71
EXPLAIN
SELECT t5.a,t5.b,t6.a,t6.b,t7.a,t7.b,t8.a,t8.b
  FROM t5 LEFT JOIN                
       (t6 LEFT JOIN t7 ON t7.b=2, t8)
       ON (t5.b=t8.b);
--#
-- source: t/join_nested_bka.test:78
SELECT t5.a,t5.b,t6.a,t6.b,t7.a,t7.b,t8.a,t8.b
  FROM t5 LEFT JOIN                
       (t6 LEFT JOIN t7 ON t7.b=2, t8)
       ON (t5.b=t8.b);
--#
-- source: t/join_nested_bka.test:83
EXPLAIN
SELECT t5.a,t5.b,t6.a,t6.b,t7.a,t7.b,t8.a,t8.b
  FROM t5 LEFT JOIN                
       (t8, t6 LEFT JOIN t7 ON t7.a=1)
       ON (t5.b=t8.b);
--#
-- source: t/join_nested_bka.test:90
SELECT t5.a,t5.b,t6.a,t6.b,t7.a,t7.b,t8.a,t8.b
  FROM t5 LEFT JOIN                
       (t8, t6 LEFT JOIN t7 ON t7.a=1)
       ON (t5.b=t8.b);
--#
-- source: t/join_nested_bka.test:95
DROP TABLE t5,t6,t7,t8;
--#
-- source: t/join_outer.test:6
drop table if exists t0,t1,t2,t3,t4,t5;
--#
-- source: t/join_outer.test:9
CREATE TABLE t1 (
  grp int(11) default NULL,
  a bigint(20) unsigned default NULL,
  c char(10) NOT NULL default ''
) ENGINE=MyISAM;
--#
-- source: t/join_outer.test:14
INSERT INTO t1 VALUES (1,1,'a'),(2,2,'b'),(2,3,'c'),(3,4,'E'),(3,5,'C'),(3,6,'D'),(NULL,NULL,'');
--#
-- source: t/join_outer.test:15
create table t2 (id int, a bigint unsigned not null, c char(10), d int, primary key (a));
--#
-- source: t/join_outer.test:16
insert into t2 values (1,1,"a",1),(3,4,"A",4),(3,5,"B",5),(3,6,"C",6),(4,7,"D",7);
--#
-- source: t/join_outer.test:20
select t1.*,t2.* from t1 JOIN t2 where t1.a=t2.a;
--#
-- source: t/join_outer.test:24
select t1.*,t2.* from t1 left join t2 on (t1.a=t2.a) order by t1.grp,t1.a,t2.c;
--#
-- source: t/join_outer.test:30
select t1.*,t2.* from t1 left join t2 using (a);
--#
-- source: t/join_outer.test:32
select t1.*,t2.* from t1 left join t2 using (a) where t1.a=t2.a;
--#
-- source: t/join_outer.test:34
select t1.*,t2.* from t1 left join t2 using (a,c);
--#
-- source: t/join_outer.test:36
select t1.*,t2.* from t1 left join t2 using (c);
--#
-- source: t/join_outer.test:38
select t1.*,t2.* from t1 natural left outer join t2;
--#
-- source: t/join_outer.test:41
select t1.*,t2.* from t1 left join t2 on (t1.a=t2.a) where t2.id=3;
--#
-- source: t/join_outer.test:43
select t1.*,t2.* from t1 left join t2 on (t1.a=t2.a) where t2.id is null;
--#
-- source: t/join_outer.test:45
explain select t1.*,t2.* from t1,t2 where t1.a=t2.a and isnull(t2.a)=1;
--#
-- source: t/join_outer.test:46
explain select t1.*,t2.* from t1 left join t2 on t1.a=t2.a where isnull(t2.a)=1;
--#
-- source: t/join_outer.test:49
select t1.*,t2.*,t3.a from t1 left join t2 on (t1.a=t2.a) left join t1 as t3 on (t2.a=t3.a);
--#
-- source: t/join_outer.test:53
explain select t1.*,t2.*,t3.a from t1 left join t2 on (t3.a=t2.a) left join t1 as t3 on (t1.a=t3.a);
--#
-- source: t/join_outer.test:55
select t1.*,t2.*,t3.a from t1 left join t2 on (t3.a=t2.a) left join t1 as t3 on (t1.a=t3.a);
--#
-- source: t/join_outer.test:59
select t1.*,t2.*,t3.a from t1 left join t2 on (t3.a=t2.a) left join t1 as t3 on (t2.a=t3.a);
--#
-- source: t/join_outer.test:62
select t1.*,t2.* from t1 inner join t2 using (a);
--#
-- source: t/join_outer.test:63
select t1.*,t2.* from t1 inner join t2 on (t1.a=t2.a);
--#
-- source: t/join_outer.test:64
select t1.*,t2.* from t1 natural join t2;
--#
-- source: t/join_outer.test:72
CREATE TABLE t1 (
 usr_id INT unsigned NOT NULL,
 uniq_id INT unsigned NOT NULL AUTO_INCREMENT,
        start_num INT unsigned NOT NULL DEFAULT 1,
        increment INT unsigned NOT NULL DEFAULT 1,
 PRIMARY KEY (uniq_id),
 INDEX usr_uniq_idx (usr_id, uniq_id),
 INDEX uniq_usr_idx (uniq_id, usr_id)
);
--#
-- source: t/join_outer.test:81
CREATE TABLE t2 (
 id INT unsigned NOT NULL DEFAULT 0,
 usr2_id INT unsigned NOT NULL DEFAULT 0,
 max INT unsigned NOT NULL DEFAULT 0,
 c_amount INT unsigned NOT NULL DEFAULT 0,
 d_max INT unsigned NOT NULL DEFAULT 0,
 d_num INT unsigned NOT NULL DEFAULT 0,
 orig_time INT unsigned NOT NULL DEFAULT 0,
 c_time INT unsigned NOT NULL DEFAULT 0,
 active ENUM ("no","yes") NOT NULL,
 PRIMARY KEY (id,usr2_id),
 INDEX id_idx (id),
 INDEX usr2_idx (usr2_id)
);
--#
-- source: t/join_outer.test:95
INSERT INTO t1 VALUES (3,NULL,0,50),(3,NULL,0,200),(3,NULL,0,25),(3,NULL,0,84676),(3,NULL,0,235),(3,NULL,0,10),(3,NULL,0,3098),(3,NULL,0,2947),(3,NULL,0,8987),(3,NULL,0,8347654),(3,NULL,0,20398),(3,NULL,0,8976),(3,NULL,0,500),(3,NULL,0,198);
--#
-- source: t/join_outer.test:99
SELECT t1.usr_id,t1.uniq_id,t1.increment,
t2.usr2_id,t2.c_amount,t2.max
FROM t1
LEFT JOIN t2 ON t2.id = t1.uniq_id
WHERE t1.uniq_id = 4
ORDER BY t2.c_amount;
--#
-- source: t/join_outer.test:107
SELECT t1.usr_id,t1.uniq_id,t1.increment,
t2.usr2_id,t2.c_amount,t2.max
FROM t2
RIGHT JOIN t1 ON t2.id = t1.uniq_id
WHERE t1.uniq_id = 4
ORDER BY t2.c_amount;
--#
-- source: t/join_outer.test:114
INSERT INTO t2 VALUES (2,3,3000,6000,0,0,746584,837484,'yes');
--#
-- source: t/join_outer.test:117
INSERT INTO t2 VALUES (7,3,1000,2000,0,0,746294,937484,'yes');
--#
-- source: t/join_outer.test:122
SELECT t1.usr_id,t1.uniq_id,t1.increment,t2.usr2_id,t2.c_amount,t2.max FROM t1 LEFT JOIN t2 ON t2.id = t1.uniq_id WHERE t1.uniq_id = 4 ORDER BY t2.c_amount;
--#
-- source: t/join_outer.test:124
SELECT t1.usr_id,t1.uniq_id,t1.increment,t2.usr2_id,t2.c_amount,t2.max FROM t1 LEFT JOIN t2 ON t2.id = t1.uniq_id WHERE t1.uniq_id = 4 GROUP BY t2.c_amount;
--#
-- source: t/join_outer.test:127
SELECT t1.usr_id,t1.uniq_id,t1.increment,t2.usr2_id,t2.c_amount,t2.max FROM t1 LEFT JOIN t2 ON t2.id = t1.uniq_id WHERE t1.uniq_id = 4;
--#
-- source: t/join_outer.test:135
CREATE TABLE t1 (
  cod_asig int(11) DEFAULT '0' NOT NULL,
  desc_larga_cat varchar(80) DEFAULT '' NOT NULL,
  desc_larga_cas varchar(80) DEFAULT '' NOT NULL,
  desc_corta_cat varchar(40) DEFAULT '' NOT NULL,
  desc_corta_cas varchar(40) DEFAULT '' NOT NULL,
  cred_total double(3,1) DEFAULT '0.0' NOT NULL,
  pre_requisit int(11),
  co_requisit int(11),
  preco_requisit int(11),
  PRIMARY KEY (cod_asig)
);
--#
-- source: t/join_outer.test:148
INSERT INTO t1 VALUES (10360,'asdfggfg','Introduccion a los  Ordenadores I','asdfggfg','Introduccio Ordinadors I',6.0,NULL,NULL,NULL);
--#
-- source: t/join_outer.test:149
INSERT INTO t1 VALUES (10361,'Components i Circuits Electronics I','Componentes y Circuitos Electronicos I','Components i Circuits Electronics I','Comp. i Circ. Electr. I',6.0,NULL,NULL,NULL);
--#
-- source: t/join_outer.test:150
INSERT INTO t1 VALUES (10362,'Laboratori d`Ordinadors','Laboratorio de Ordenadores','Laboratori d`Ordinadors','Laboratori Ordinadors',4.5,NULL,NULL,NULL);
--#
-- source: t/join_outer.test:151
INSERT INTO t1 VALUES (10363,'Tecniques de Comunicacio Oral i Escrita','Tecnicas de Comunicacion Oral y Escrita','Tecniques de Comunicacio Oral i Escrita','Tec. Com. Oral i Escrita',4.5,NULL,NULL,NULL);
--#
-- source: t/join_outer.test:152
INSERT INTO t1 VALUES (11403,'Projecte Fi de Carrera','Proyecto Fin de Carrera','Projecte Fi de Carrera','PFC',9.0,NULL,NULL,NULL);
--#
-- source: t/join_outer.test:153
INSERT INTO t1 VALUES (11404,'+lgebra lineal','Algebra lineal','+lgebra lineal','+lgebra lineal',15.0,NULL,NULL,NULL);
--#
-- source: t/join_outer.test:154
INSERT INTO t1 VALUES (11405,'+lgebra lineal','Algebra lineal','+lgebra lineal','+lgebra lineal',18.0,NULL,NULL,NULL);
--#
-- source: t/join_outer.test:157
CREATE TABLE t2 (
  idAssignatura int(11) DEFAULT '0' NOT NULL,
  Grup int(11) DEFAULT '0' NOT NULL,
  Places smallint(6) DEFAULT '0' NOT NULL,
  PlacesOcupades int(11) DEFAULT '0',
  PRIMARY KEY (idAssignatura,Grup)
);
--#
-- source: t/join_outer.test:166
INSERT INTO t2 VALUES (10360,12,333,0);
--#
-- source: t/join_outer.test:167
INSERT INTO t2 VALUES (10361,30,2,0);
--#
-- source: t/join_outer.test:168
INSERT INTO t2 VALUES (10361,40,3,0);
--#
-- source: t/join_outer.test:169
INSERT INTO t2 VALUES (10360,45,10,0);
--#
-- source: t/join_outer.test:170
INSERT INTO t2 VALUES (10362,10,12,0);
--#
-- source: t/join_outer.test:171
INSERT INTO t2 VALUES (10360,55,2,0);
--#
-- source: t/join_outer.test:172
INSERT INTO t2 VALUES (10360,70,0,0);
--#
-- source: t/join_outer.test:173
INSERT INTO t2 VALUES (10360,565656,0,0);
--#
-- source: t/join_outer.test:174
INSERT INTO t2 VALUES (10360,32767,7,0);
--#
-- source: t/join_outer.test:175
INSERT INTO t2 VALUES (10360,33,8,0);
--#
-- source: t/join_outer.test:176
INSERT INTO t2 VALUES (10360,7887,85,0);
--#
-- source: t/join_outer.test:177
INSERT INTO t2 VALUES (11405,88,8,0);
--#
-- source: t/join_outer.test:178
INSERT INTO t2 VALUES (10360,0,55,0);
--#
-- source: t/join_outer.test:179
INSERT INTO t2 VALUES (10360,99,0,0);
--#
-- source: t/join_outer.test:180
INSERT INTO t2 VALUES (11411,30,10,0);
--#
-- source: t/join_outer.test:181
INSERT INTO t2 VALUES (11404,0,0,0);
--#
-- source: t/join_outer.test:182
INSERT INTO t2 VALUES (10362,11,111,0);
--#
-- source: t/join_outer.test:183
INSERT INTO t2 VALUES (10363,33,333,0);
--#
-- source: t/join_outer.test:184
INSERT INTO t2 VALUES (11412,55,0,0);
--#
-- source: t/join_outer.test:185
INSERT INTO t2 VALUES (50003,66,6,0);
--#
-- source: t/join_outer.test:186
INSERT INTO t2 VALUES (11403,5,0,0);
--#
-- source: t/join_outer.test:187
INSERT INTO t2 VALUES (11406,11,11,0);
--#
-- source: t/join_outer.test:188
INSERT INTO t2 VALUES (11410,11410,131,0);
--#
-- source: t/join_outer.test:189
INSERT INTO t2 VALUES (11416,11416,32767,0);
--#
-- source: t/join_outer.test:190
INSERT INTO t2 VALUES (11409,0,0,0);
--#
-- source: t/join_outer.test:192
CREATE TABLE t3 (
  id int(11) NOT NULL auto_increment,
  dni_pasaporte char(16) DEFAULT '' NOT NULL,
  idPla int(11) DEFAULT '0' NOT NULL,
  cod_asig int(11) DEFAULT '0' NOT NULL,
  any smallint(6) DEFAULT '0' NOT NULL,
  quatrimestre smallint(6) DEFAULT '0' NOT NULL,
  estat char(1) DEFAULT 'M' NOT NULL,
  PRIMARY KEY (id),
  UNIQUE dni_pasaporte (dni_pasaporte,idPla),
  UNIQUE dni_pasaporte_2 (dni_pasaporte,idPla,cod_asig,any,quatrimestre)
);
--#
-- source: t/join_outer.test:205
INSERT INTO t3 VALUES (1,'11111111',1,10362,98,1,'M');
--#
-- source: t/join_outer.test:207
CREATE TABLE t4 (
  id int(11) NOT NULL auto_increment,
  papa int(11) DEFAULT '0' NOT NULL,
  fill int(11) DEFAULT '0' NOT NULL,
  idPla int(11) DEFAULT '0' NOT NULL,
  PRIMARY KEY (id),
  KEY papa (idPla,papa),
  UNIQUE papa_2 (idPla,papa,fill)
);
--#
-- source: t/join_outer.test:217
INSERT INTO t4 VALUES (1,-1,10360,1);
--#
-- source: t/join_outer.test:218
INSERT INTO t4 VALUES (2,-1,10361,1);
--#
-- source: t/join_outer.test:219
INSERT INTO t4 VALUES (3,-1,10362,1);
--#
-- source: t/join_outer.test:221
SELECT DISTINCT fill,desc_larga_cat,cred_total,Grup,Places,PlacesOcupades FROM t4 LEFT JOIN t3 ON t3.cod_asig=fill AND estat='S'   AND dni_pasaporte='11111111'   AND t3.idPla=1 , t2,t1 WHERE fill=t1.cod_asig   AND Places>PlacesOcupades   AND fill=idAssignatura   AND t4.idPla=1   AND papa=-1;
--#
-- source: t/join_outer.test:223
SELECT DISTINCT fill,t3.idPla FROM t4 LEFT JOIN t3 ON t3.cod_asig=t4.fill AND t3.estat='S' AND t3.dni_pasaporte='1234' AND t3.idPla=1 ;
--#
-- source: t/join_outer.test:225
INSERT INTO t3 VALUES (3,'1234',1,10360,98,1,'S');
--#
-- source: t/join_outer.test:228
drop table t1,t2,t3,test.t4;
--#
-- source: t/join_outer.test:234
CREATE TABLE t1 (
  id smallint(5) unsigned NOT NULL auto_increment,
  name char(60) DEFAULT '' NOT NULL,
  PRIMARY KEY (id)
);
--#
-- source: t/join_outer.test:239
INSERT INTO t1 VALUES (1,'Antonio Paz');
--#
-- source: t/join_outer.test:240
INSERT INTO t1 VALUES (2,'Lilliana Angelovska');
--#
-- source: t/join_outer.test:241
INSERT INTO t1 VALUES (3,'Thimble Smith');
--#
-- source: t/join_outer.test:243
CREATE TABLE t2 (
  id smallint(5) unsigned NOT NULL auto_increment,
  owner smallint(5) unsigned DEFAULT '0' NOT NULL,
  name char(60),
  PRIMARY KEY (id)
);
--#
-- source: t/join_outer.test:249
INSERT INTO t2 VALUES (1,1,'El Gato');
--#
-- source: t/join_outer.test:250
INSERT INTO t2 VALUES (2,1,'Perrito');
--#
-- source: t/join_outer.test:251
INSERT INTO t2 VALUES (3,3,'Happy');
--#
-- source: t/join_outer.test:256
select t1.name, t2.name, t2.id from t1 left join t2 on (t1.id = t2.owner);
--#
-- source: t/join_outer.test:257
select t1.name, t2.name, t2.id from t1 left join t2 on (t1.id = t2.owner) where t2.id is null;
--#
-- source: t/join_outer.test:258
explain select t1.name, t2.name, t2.id from t1 left join t2 on (t1.id = t2.owner) where t2.id is null;
--#
-- source: t/join_outer.test:259
explain select t1.name, t2.name, t2.id from t1 left join t2 on (t1.id = t2.owner) where t2.name is null;
--#
-- source: t/join_outer.test:260
select count(*) from t1 left join t2 on (t1.id = t2.owner);
--#
-- source: t/join_outer.test:263
select t1.name, t2.name, t2.id from t2 right join t1 on (t1.id = t2.owner);
--#
-- source: t/join_outer.test:264
select t1.name, t2.name, t2.id from t2 right join t1 on (t1.id = t2.owner) where t2.id is null;
--#
-- source: t/join_outer.test:265
explain select t1.name, t2.name, t2.id from t2 right join t1 on (t1.id = t2.owner) where t2.id is null;
--#
-- source: t/join_outer.test:266
explain select t1.name, t2.name, t2.id from t2 right join t1 on (t1.id = t2.owner) where t2.name is null;
--#
-- source: t/join_outer.test:267
select count(*) from t2 right join t1 on (t1.id = t2.owner);
--#
-- source: t/join_outer.test:270
select t1.name, t2.name, t2.id,t3.id from t2 right join t1 on (t1.id = t2.owner) left join t1 as t3 on t3.id=t2.owner;
--#
-- source: t/join_outer.test:272
select t1.name, t2.name, t2.id,t3.id from t1 right join t2 on (t1.id = t2.owner) right join t1 as t3 on t3.id=t2.owner;
--#
-- source: t/join_outer.test:278
select t1.name, t2.name, t2.id, t2.owner, t3.id from t1 left join t2 on (t1.id = t2.owner) right join t1 as t3 on t3.id=t2.owner;
--#
-- source: t/join_outer.test:282
create table t1 (id int not null, str char(10), index(str));
--#
-- source: t/join_outer.test:283
insert into t1 values (1, null), (2, null), (3, "foo"), (4, "bar");
--#
-- source: t/join_outer.test:285
select * from t1 where str is not null order by id;
--#
-- source: t/join_outer.test:296
CREATE TABLE t1 (
  t1_id bigint(21) NOT NULL auto_increment,
  PRIMARY KEY (t1_id)
);
--#
-- source: t/join_outer.test:300
CREATE TABLE t2 (
  t2_id bigint(21) NOT NULL auto_increment,
  PRIMARY KEY (t2_id)
);
--#
-- source: t/join_outer.test:304
CREATE TABLE t3 (
  t3_id bigint(21) NOT NULL auto_increment,
  PRIMARY KEY (t3_id)
);
--#
-- source: t/join_outer.test:308
CREATE TABLE t4 (
  seq_0_id bigint(21) DEFAULT '0' NOT NULL,
  seq_1_id bigint(21) DEFAULT '0' NOT NULL,
  KEY seq_0_id (seq_0_id),
  KEY seq_1_id (seq_1_id)
);
--#
-- source: t/join_outer.test:314
CREATE TABLE t5 (
  seq_0_id bigint(21) DEFAULT '0' NOT NULL,
  seq_1_id bigint(21) DEFAULT '0' NOT NULL,
  KEY seq_1_id (seq_1_id),
  KEY seq_0_id (seq_0_id)
);
--#
-- source: t/join_outer.test:323
insert into t3 values (1);
--#
-- source: t/join_outer.test:324
insert into t4 values (1,1);
--#
-- source: t/join_outer.test:325
insert into t5 values (1,1);
--#
-- source: t/join_outer.test:328
explain select * from t3 left join t4 on t4.seq_1_id = t2.t2_id left join t1 on t1.t1_id = t4.seq_0_id left join t5 on t5.seq_0_id = t1.t1_id left join t2 on t2.t2_id = t5.seq_1_id where t3.t3_id = 23;
--#
-- source: t/join_outer.test:330
drop table t1,t2,t3,t4,t5;
--#
-- source: t/join_outer.test:337
create table t1 (n int, m int, o int, key(n));
--#
-- source: t/join_outer.test:338
create table t2 (n int not null, m int, o int, primary key(n));
--#
-- source: t/join_outer.test:339
insert into t1 values (1, 2, 11), (1, 2, 7), (2, 2, 8), (1,2,9),(1,3,9);
--#
-- source: t/join_outer.test:340
insert into t2 values (1, 2, 3),(2, 2, 8), (4,3,9),(3,2,10);
--#
-- source: t/join_outer.test:341
select t1.*, t2.* from t1 left join t2 on t1.n = t2.n and
t1.m = t2.m where t1.n = 1;
--#
-- source: t/join_outer.test:343
select t1.*, t2.* from t1 left join t2 on t1.n = t2.n and
t1.m = t2.m where t1.n = 1 order by t1.o,t1.m;
--#
-- source: t/join_outer.test:349
CREATE TABLE t1 (id1 INT NOT NULL PRIMARY KEY, dat1 CHAR(1), id2 INT);
--#
-- source: t/join_outer.test:350
INSERT INTO t1 VALUES (1,'a',1);
--#
-- source: t/join_outer.test:351
INSERT INTO t1 VALUES (2,'b',1);
--#
-- source: t/join_outer.test:352
INSERT INTO t1 VALUES (3,'c',2);
--#
-- source: t/join_outer.test:354
CREATE TABLE t2 (id2 INT NOT NULL PRIMARY KEY, dat2 CHAR(1));
--#
-- source: t/join_outer.test:355
INSERT INTO t2 VALUES (1,'x');
--#
-- source: t/join_outer.test:356
INSERT INTO t2 VALUES (2,'y');
--#
-- source: t/join_outer.test:357
INSERT INTO t2 VALUES (3,'z');
--#
-- source: t/join_outer.test:359
SELECT t2.id2 FROM t2 LEFT OUTER JOIN t1 ON t1.id2 = t2.id2 WHERE id1 IS NULL;
--#
-- source: t/join_outer.test:360
SELECT t2.id2 FROM t2 NATURAL LEFT OUTER JOIN t1 WHERE id1 IS NULL;
--#
-- source: t/join_outer.test:364
create table t1 ( color varchar(20), name varchar(20) );
--#
-- source: t/join_outer.test:365
insert into t1 values ( 'red', 'apple' );
--#
-- source: t/join_outer.test:366
insert into t1 values ( 'yellow', 'banana' );
--#
-- source: t/join_outer.test:367
insert into t1 values ( 'green', 'lime' );
--#
-- source: t/join_outer.test:368
insert into t1 values ( 'black', 'grape' );
--#
-- source: t/join_outer.test:369
insert into t1 values ( 'blue', 'blueberry' );
--#
-- source: t/join_outer.test:370
create table t2 ( count int, color varchar(20) );
--#
-- source: t/join_outer.test:371
insert into t2 values (10, 'green');
--#
-- source: t/join_outer.test:372
insert into t2 values (5, 'black');
--#
-- source: t/join_outer.test:373
insert into t2 values (15, 'white');
--#
-- source: t/join_outer.test:374
insert into t2 values (7, 'green');
--#
-- source: t/join_outer.test:378
select * from t2 natural join t1;
--#
-- source: t/join_outer.test:380
select t2.count, t1.name from t2 natural join t1;
--#
-- source: t/join_outer.test:382
select t2.count, t1.name from t2 inner join t1 using (color);
--#
-- source: t/join_outer.test:390
CREATE TABLE t1 (
  pcode varchar(8) DEFAULT '' NOT NULL
);
--#
-- source: t/join_outer.test:393
INSERT INTO t1 VALUES ('kvw2000'),('kvw2001'),('kvw3000'),('kvw3001'),('kvw3002'),('kvw3500'),('kvw3501'),('kvw3502'),('kvw3800'),('kvw3801'),('kvw3802'),('kvw3900'),('kvw3901'),('kvw3902'),('kvw4000'),('kvw4001'),('kvw4002'),('kvw4200'),('kvw4500'),('kvw5000'),('kvw5001'),('kvw5500'),('kvw5510'),('kvw5600'),('kvw5601'),('kvw6000'),('klw1000'),('klw1020'),('klw1500'),('klw2000'),('klw2001'),('klw2002'),('kld2000'),('klw2500'),('kmw1000'),('kmw1500'),('kmw2000'),('kmw2001'),('kmw2100'),('kmw3000'),('kmw3200');
--#
-- source: t/join_outer.test:394
CREATE TABLE t2 (
  pcode varchar(8) DEFAULT '' NOT NULL,
  KEY pcode (pcode)
);
--#
-- source: t/join_outer.test:398
INSERT INTO t2 VALUES ('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw2000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3000'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw3500'),('kvw6000'),('kvw6000'),('kld2000');
--#
-- source: t/join_outer.test:402
SELECT t1.pcode, IF(ISNULL(t2.pcode), 0, COUNT(*)) AS count FROM t1
LEFT JOIN t2 ON t1.pcode = t2.pcode GROUP BY t1.pcode;
--#
-- source: t/join_outer.test:405
SELECT SQL_BIG_RESULT t1.pcode, IF(ISNULL(t2.pcode), 0, COUNT(*)) AS count FROM t1 LEFT JOIN t2 ON t1.pcode = t2.pcode GROUP BY t1.pcode;
--#
-- source: t/join_outer.test:414
CREATE TABLE t1 (
  id int(11),
  pid int(11),
  rep_del tinyint(4),
  KEY id (id),
  KEY pid (pid)
);
--#
-- source: t/join_outer.test:421
INSERT INTO t1 VALUES (1,NULL,NULL);
--#
-- source: t/join_outer.test:422
INSERT INTO t1 VALUES (2,1,NULL);
--#
-- source: t/join_outer.test:423
select * from t1 LEFT JOIN t1 t2 ON (t1.id=t2.pid) AND t2.rep_del IS NULL;
--#
-- source: t/join_outer.test:424
create index rep_del ON t1(rep_del);
--#
-- source: t/join_outer.test:428
CREATE TABLE t1 (
  id int(11) DEFAULT '0' NOT NULL,
  name tinytext DEFAULT '' NOT NULL,
  UNIQUE id (id)
);
--#
-- source: t/join_outer.test:433
INSERT INTO t1 VALUES (1,'yes'),(2,'no');
--#
-- source: t/join_outer.test:434
CREATE TABLE t2 (
  id int(11) DEFAULT '0' NOT NULL,
  idx int(11) DEFAULT '0' NOT NULL,
  UNIQUE id (id,idx)
);
--#
-- source: t/join_outer.test:441
explain SELECT * from t1 left join t2 on t1.id=t2.id where t2.id IS NULL;
--#
-- source: t/join_outer.test:442
SELECT * from t1 left join t2 on t1.id=t2.id where t2.id IS NULL;
--#
-- source: t/join_outer.test:448
create table t1 (bug_id mediumint, reporter mediumint);
--#
-- source: t/join_outer.test:449
create table t2 (bug_id mediumint, who mediumint, index(who));
--#
-- source: t/join_outer.test:450
insert into t2 values (1,1),(1,2);
--#
-- source: t/join_outer.test:451
insert into t1 values (1,1),(2,1);
--#
-- source: t/join_outer.test:452
SELECT * FROM t1 LEFT JOIN t2 ON (t1.bug_id =  t2.bug_id AND  t2.who = 2) WHERE  (t1.reporter = 2 OR t2.who = 2);
--#
-- source: t/join_outer.test:458
create table t1 (fooID smallint unsigned auto_increment, primary key (fooID));
--#
-- source: t/join_outer.test:459
create table t2 (fooID smallint unsigned not null, barID smallint unsigned not null, primary key (fooID,barID));
--#
-- source: t/join_outer.test:460
insert into t1 (fooID) values (10),(20),(30);
--#
-- source: t/join_outer.test:461
insert into t2 values (10,1),(20,2),(30,3);
--#
-- source: t/join_outer.test:463
explain select * from t2 left join t1 on t1.fooID = t2.fooID and t1.fooID = 30;
--#
-- source: t/join_outer.test:464
select * from t2 left join t1 on t1.fooID = t2.fooID and t1.fooID = 30;
--#
-- source: t/join_outer.test:466
select * from t2 left join t1 ignore index(primary) on t1.fooID = t2.fooID and t1.fooID = 30;
--#
-- source: t/join_outer.test:474
insert into t3 values(2),(4);
--#
-- source: t/join_outer.test:477
select * from t1 natural left join t2 where (t2.i is not null)=0;
--#
-- source: t/join_outer.test:479
select * from t1 natural left join t2 where (t2.i is not null) is not null;
--#
-- source: t/join_outer.test:480
select * from t1 natural left join t2 where (i is not null)=0;
--#
-- source: t/join_outer.test:482
select * from t1 natural left join t2 where (i is not null) is not null;
--#
-- source: t/join_outer.test:488
create table t1 (f1 integer,f2 integer,f3 integer);
--#
-- source: t/join_outer.test:489
create table t2 (f2 integer,f4 integer);
--#
-- source: t/join_outer.test:490
create table t3 (f3 integer,f5 integer);
--#
-- source: t/join_outer.test:491
select * from t1
         left outer join t2 using (f2)
         left outer join t3 using (f3);
--#
-- source: t/join_outer.test:497
create table t2 (b1 int not null, b2 int);
--#
-- source: t/join_outer.test:500
insert into t1 values (1,2), (2,2), (3,2);
--#
-- source: t/join_outer.test:501
insert into t2 values (1,3), (2,3);
--#
-- source: t/join_outer.test:502
insert into t3 values (2,4),        (3,4);
--#
-- source: t/join_outer.test:505
select * from t1 left join t2  on  b1 = a1 left join t3  on  c1 = a1  and  b1 is null;
--#
-- source: t/join_outer.test:506
explain select * from t1 left join t2  on  b1 = a1 left join t3  on  c1 = a1  and  b1 is null;
--#
-- source: t/join_outer.test:511
create table t1 (
  a int(11),
  b char(10),
  key (a)
);
--#
-- source: t/join_outer.test:516
insert into t1 (a) values (1),(2),(3),(4);
--#
-- source: t/join_outer.test:519
select * from t1 left join t2 on t1.a=t2.a where not (t2.a <=> t1.a);
--#
-- source: t/join_outer.test:520
select * from t1 left join t2 on t1.a=t2.a having not (t2.a <=> t1.a);
--#
-- source: t/join_outer.test:525
create table t1 (
  match_id tinyint(3) unsigned not null auto_increment,
  home tinyint(3) unsigned default '0',
  unique key match_id (match_id),
  key match_id_2 (match_id)
);
--#
-- source: t/join_outer.test:532
insert into t1 values("1", "2");
--#
-- source: t/join_outer.test:534
create table t2 (
  player_id tinyint(3) unsigned default '0',
  match_1_h tinyint(3) unsigned default '0',
  key player_id (player_id)
);
--#
-- source: t/join_outer.test:540
insert into t2 values("1", "5");
--#
-- source: t/join_outer.test:541
insert into t2 values("2", "9");
--#
-- source: t/join_outer.test:542
insert into t2 values("3", "3");
--#
-- source: t/join_outer.test:543
insert into t2 values("4", "7");
--#
-- source: t/join_outer.test:544
insert into t2 values("5", "6");
--#
-- source: t/join_outer.test:545
insert into t2 values("6", "8");
--#
-- source: t/join_outer.test:546
insert into t2 values("7", "4");
--#
-- source: t/join_outer.test:547
insert into t2 values("8", "12");
--#
-- source: t/join_outer.test:548
insert into t2 values("9", "11");
--#
-- source: t/join_outer.test:549
insert into t2 values("10", "10");
--#
-- source: t/join_outer.test:551
explain select s.*, '*', m.*, (s.match_1_h - m.home) UUX from 
  (t2 s left join t1 m on m.match_id = 1) 
  order by m.match_id desc;
--#
-- source: t/join_outer.test:555
explain select s.*, '*', m.*, (s.match_1_h - m.home) UUX from 
  (t2 s left join t1 m on m.match_id = 1) 
  order by UUX desc;
--#
-- source: t/join_outer.test:559
select s.*, '*', m.*, (s.match_1_h - m.home) UUX from 
  (t2 s left join t1 m on m.match_id = 1) 
  order by UUX desc;
--#
-- source: t/join_outer.test:563
explain select s.*, '*', m.*, (s.match_1_h - m.home) UUX from 
  t2 s straight_join t1 m where m.match_id = 1 
  order by UUX desc;
--#
-- source: t/join_outer.test:567
select s.*, '*', m.*, (s.match_1_h - m.home) UUX from 
  t2 s straight_join t1 m where m.match_id = 1 
  order by UUX desc;
--#
-- source: t/join_outer.test:575
create table t1 (a int, b int, unique index idx (a, b));
--#
-- source: t/join_outer.test:576
create table t2 (a int, b int, c int, unique index idx (a, b));
--#
-- source: t/join_outer.test:578
insert into t1 values (1, 10), (1,11), (2,10), (2,11);
--#
-- source: t/join_outer.test:579
insert into t2 values (1,10,3);
--#
-- source: t/join_outer.test:581
select t1.a, t1.b, t2.c from t1 left join t2
                                on t1.a=t2.a and t1.b=t2.b and t2.c=3
   where t1.a=1 and t2.c is null;
--#
-- source: t/join_outer.test:587
CREATE TABLE t1 (
  ts_id bigint(20) default NULL,
  inst_id tinyint(4) default NULL,
  flag_name varchar(64) default NULL,
  flag_value text,
  UNIQUE KEY ts_id (ts_id,inst_id,flag_name)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;
--#
-- source: t/join_outer.test:595
CREATE TABLE t2 (
  ts_id bigint(20) default NULL,
  inst_id tinyint(4) default NULL,
  flag_name varchar(64) default NULL,
  flag_value text,
  UNIQUE KEY ts_id (ts_id,inst_id,flag_name)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;
--#
-- source: t/join_outer.test:603
INSERT INTO t1 VALUES
  (111056548820001, 0, 'flag1', NULL),
  (111056548820001, 0, 'flag2', NULL),
  (2, 0, 'other_flag', NULL);
--#
-- source: t/join_outer.test:608
INSERT INTO t2 VALUES
  (111056548820001, 3, 'flag1', 'sss');
--#
-- source: t/join_outer.test:611
SELECT t1.flag_name,t2.flag_value 
  FROM t1 LEFT JOIN t2 
          ON (t1.ts_id = t2.ts_id AND t1.flag_name = t2.flag_name AND
              t2.inst_id = 3) 
  WHERE t1.inst_id = 0 AND t1.ts_id=111056548820001 AND
        t2.flag_value IS  NULL;
--#
-- source: t/join_outer.test:620
CREATE TABLE t1 (
  id int(11) unsigned NOT NULL auto_increment,
  text_id int(10) unsigned default NULL,
  PRIMARY KEY  (id)
);
--#
-- source: t/join_outer.test:626
INSERT INTO t1 VALUES("1", "0");
--#
-- source: t/join_outer.test:627
INSERT INTO t1 VALUES("2", "10");
--#
-- source: t/join_outer.test:629
CREATE TABLE t2 (
  text_id char(3) NOT NULL default '',
  language_id char(3) NOT NULL default '',
  text_data text,
  PRIMARY KEY  (text_id,language_id)
);
--#
-- source: t/join_outer.test:636
INSERT INTO t2 VALUES("0", "EN", "0-EN");
--#
-- source: t/join_outer.test:637
INSERT INTO t2 VALUES("0", "SV", "0-SV");
--#
-- source: t/join_outer.test:638
INSERT INTO t2 VALUES("10", "EN", "10-EN");
--#
-- source: t/join_outer.test:639
INSERT INTO t2 VALUES("10", "SV", "10-SV");
--#
-- source: t/join_outer.test:640
SELECT t1.id, t1.text_id, t2.text_data
  FROM t1 LEFT JOIN t2
               ON t1.text_id = t2.text_id
                  AND t2.language_id = 'SV'
  WHERE (t1.id LIKE '%' OR t2.text_data LIKE '%');
--#
-- source: t/join_outer.test:650
CREATE TABLE t0 (a0 int PRIMARY KEY);
--#
-- source: t/join_outer.test:651
CREATE TABLE t1 (a1 int PRIMARY KEY);
--#
-- source: t/join_outer.test:652
CREATE TABLE t2 (a2 int);
--#
-- source: t/join_outer.test:653
CREATE TABLE t3 (a3 int);
--#
-- source: t/join_outer.test:660
SELECT * FROM t1 LEFT JOIN t2 ON a1=0;
--#
-- source: t/join_outer.test:661
EXPLAIN SELECT * FROM t1 LEFT JOIN t2 ON a1=0;
--#
-- source: t/join_outer.test:662
SELECT * FROM t1 LEFT JOIN (t2,t3) ON a1=0;
--#
-- source: t/join_outer.test:663
EXPLAIN SELECT * FROM t1 LEFT JOIN (t2,t3) ON a1=0;
--#
-- source: t/join_outer.test:664
SELECT * FROM t0, t1 LEFT JOIN (t2,t3) ON a1=0 WHERE a0=a1;
--#
-- source: t/join_outer.test:665
EXPLAIN SELECT * FROM t0, t1 LEFT JOIN (t2,t3) ON a1=0 WHERE a0=a1;
--#
-- source: t/join_outer.test:671
EXPLAIN SELECT * FROM t0, t1 LEFT JOIN (t2,t3) ON a1=5 WHERE a0=a1 AND a0=1;
--#
-- source: t/join_outer.test:676
insert into t1 values (1,1),(2,2),(3,3);
--#
-- source: t/join_outer.test:680
select * from t2 right join t1 on t2.a=t1.a;
--#
-- source: t/join_outer.test:681
select straight_join * from t2 right join t1 on t2.a=t1.a;
--#
-- source: t/join_outer.test:689
CREATE TABLE t1 (a int PRIMARY KEY, b int);
--#
-- source: t/join_outer.test:690
CREATE TABLE t2 (a int PRIMARY KEY, b int);
--#
-- source: t/join_outer.test:692
INSERT INTO t1 VALUES (1,1), (2,1), (3,1), (4,2);
--#
-- source: t/join_outer.test:693
INSERT INTO t2 VALUES (1,2), (2,2);
--#
-- source: t/join_outer.test:696
SELECT * FROM t1 LEFT JOIN t2 ON t1.a=t2.a;
--#
-- source: t/join_outer.test:698
SELECT * FROM t1 LEFT JOIN t2 ON t1.a=t2.a WHERE t1.b=1;
--#
-- source: t/join_outer.test:700
SELECT * FROM t1 LEFT JOIN t2 ON t1.a=t2.a
  WHERE t1.b=1 XOR (NOT ISNULL(t2.a) AND t2.b=1);
--#
-- source: t/join_outer.test:703
SELECT * FROM t1 LEFT JOIN t2 ON t1.a=t2.a WHERE not(0+(t1.a=30 and t2.b=1));
--#
-- source: t/join_outer.test:709
create table t1 (a int, b varchar(20));
--#
-- source: t/join_outer.test:710
create table t2 (a int, c varchar(20));
--#
-- source: t/join_outer.test:711
insert into t1 values (1,"aaaaaaaaaa"),(2,"bbbbbbbbbb");
--#
-- source: t/join_outer.test:712
insert into t2 values (1,"cccccccccc"),(2,"dddddddddd");
--#
-- source: t/join_outer.test:713
select group_concat(t1.b,t2.c) from t1 left join t2 using(a) group by t1.a;
--#
-- source: t/join_outer.test:714
select group_concat(t1.b,t2.c) from t1 inner join t2 using(a) group by t1.a;
--#
-- source: t/join_outer.test:715
select group_concat(t1.b,t2.c) from t1 left join t2 using(a) group by a;
--#
-- source: t/join_outer.test:716
select group_concat(t1.b,t2.c) from t1 inner join t2 using(a) group by a;
--#
-- source: t/join_outer.test:725
create table t1 (gid smallint(5) unsigned not null, x int(11) not null, y int(11) not null, art int(11) not null, primary key  (gid,x,y));
--#
-- source: t/join_outer.test:726
insert t1 values (1, -5, -8, 2), (1, 2, 2, 1), (1, 1, 1, 1);
--#
-- source: t/join_outer.test:727
create table t2 (gid smallint(5) unsigned not null, x int(11) not null, y int(11) not null, id int(11) not null, primary key  (gid,id,x,y), key id (id));
--#
-- source: t/join_outer.test:728
insert t2 values (1, -5, -8, 1), (1, 1, 1, 1), (1, 2, 2, 1);
--#
-- source: t/join_outer.test:729
create table t3 ( set_id smallint(5) unsigned not null, id tinyint(4) unsigned not null, name char(12) not null, primary key  (id,set_id));
--#
-- source: t/join_outer.test:730
insert t3 values (0, 1, 'a'), (1, 1, 'b'), (0, 2, 'c'), (1, 2, 'd'), (1, 3, 'e'), (1, 4, 'f'), (1, 5, 'g'), (1, 6, 'h');
--#
-- source: t/join_outer.test:732
explain select name from t1 left join t2 on t1.x = t2.x and t1.y = t2.y
left join t3 on t1.art = t3.id where t2.id =1 and t2.x = -5 and t2.y =-8
and t1.gid =1 and t2.gid =1 and t3.set_id =1;
--#
-- source: t/join_outer.test:742
CREATE TABLE t1 (EMPNUM INT, GRP INT);
--#
-- source: t/join_outer.test:743
INSERT INTO t1 VALUES (0, 10);
--#
-- source: t/join_outer.test:744
INSERT INTO t1 VALUES (2, 30);
--#
-- source: t/join_outer.test:746
CREATE TABLE t2 (EMPNUM INT, NAME CHAR(5));
--#
-- source: t/join_outer.test:747
INSERT INTO t2 VALUES (0, 'KERI');
--#
-- source: t/join_outer.test:748
INSERT INTO t2 VALUES (9, 'BARRY');
--#
-- source: t/join_outer.test:750
CREATE VIEW v1 AS
SELECT COALESCE(t2.EMPNUM,t1.EMPNUM) AS EMPNUM, NAME, GRP
  FROM t2 LEFT OUTER JOIN t1 ON t2.EMPNUM=t1.EMPNUM;
--#
-- source: t/join_outer.test:755
SELECT * FROM v1 WHERE EMPNUM < 10;
--#
-- source: t/join_outer.test:766
INSERT INTO t1 VALUES (30), (40), (50);
--#
-- source: t/join_outer.test:767
INSERT INTO t2 VALUES (300), (400), (500);
--#
-- source: t/join_outer.test:768
SELECT * FROM t1 LEFT JOIN t2 ON (c11=c21 AND c21=30) WHERE c11=40;
--#
-- source: t/join_outer.test:779
INSERT INTO t1 VALUES (1,2), (2,1), (3,2), (4,3), (5,6), (6,5), (7,8), (8,7), (9,10);
--#
-- source: t/join_outer.test:780
INSERT INTO t2 VALUES (3,0), (4,1), (6,4), (7,5);
--#
-- source: t/join_outer.test:784
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE t2.b <= t1.a AND t1.a <= t1.b;
--#
-- source: t/join_outer.test:786
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE t1.a BETWEEN t2.b AND t1.b;
--#
-- source: t/join_outer.test:788
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE NOT(t1.a NOT BETWEEN t2.b AND t1.b);
--#
-- source: t/join_outer.test:791
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE t2.b > t1.a OR t1.a > t1.b;
--#
-- source: t/join_outer.test:793
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE t1.a NOT BETWEEN t2.b AND t1.b;
--#
-- source: t/join_outer.test:795
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE NOT(t1.a BETWEEN t2.b AND t1.b);
--#
-- source: t/join_outer.test:798
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE t1.a = t2.a OR t2.b > t1.a OR t1.a > t1.b;
--#
-- source: t/join_outer.test:800
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE NOT(t1.a != t2.a AND t1.a BETWEEN t2.b AND t1.b);
--#
-- source: t/join_outer.test:803
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE t1.a = t2.a AND (t2.b > t1.a OR t1.a > t1.b);
--#
-- source: t/join_outer.test:805
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE NOT(t1.a != t2.a OR t1.a BETWEEN t2.b AND t1.b);
--#
-- source: t/join_outer.test:808
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE t1.a = t2.a OR t1.a = t2.b;
--#
-- source: t/join_outer.test:810
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE t1.a IN(t2.a, t2.b);
--#
-- source: t/join_outer.test:812
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE NOT(t1.a NOT IN(t2.a, t2.b));
--#
-- source: t/join_outer.test:815
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE t1.a != t1.b AND t1.a != t2.b;
--#
-- source: t/join_outer.test:817
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE t1.a NOT IN(t1.b, t2.b);
--#
-- source: t/join_outer.test:819
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE NOT(t1.a IN(t1.b, t2.b));
--#
-- source: t/join_outer.test:822
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE t2.a != t2.b OR (t1.a != t2.a AND t1.a != t2.b);
--#
-- source: t/join_outer.test:824
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE NOT(t2.a = t2.b AND t1.a IN(t2.a, t2.b));
--#
-- source: t/join_outer.test:827
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE t2.a != t2.b AND t1.a != t1.b AND t1.a != t2.b;
--#
-- source: t/join_outer.test:829
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE NOT(t2.a = t2.b OR t1.a IN(t1.b, t2.b));
--#
-- source: t/join_outer.test:831
EXPLAIN SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE t1.a = t2.a OR t1.a = t2.b;
--#
-- source: t/join_outer.test:832
EXPLAIN SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE t1.a IN(t2.a, t2.b);
--#
-- source: t/join_outer.test:833
EXPLAIN SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a WHERE t1.a > IF(t1.a = t2.b-2, t2.b, t2.b-1);
--#
-- source: t/join_outer.test:847
DROP VIEW IF EXISTS v1,v2;
--#
-- source: t/join_outer.test:852
CREATE table t2 (b int);
--#
-- source: t/join_outer.test:853
INSERT INTO t1 VALUES (1), (2), (3), (4), (1), (1), (3);
--#
-- source: t/join_outer.test:856
CREATE VIEW v1 AS SELECT a FROM t1 JOIN t2 ON t1.a=t2.b;
--#
-- source: t/join_outer.test:857
CREATE VIEW v2 AS SELECT b FROM t2 JOIN t1 ON t2.b=t1.a;
--#
-- source: t/join_outer.test:862
SELECT v1.a, v2. b 
  FROM v1 LEFT OUTER JOIN v2 ON (v1.a=v2.b) AND (v1.a >= 3)
    GROUP BY v1.a;
--#
-- source: t/join_outer.test:883
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.b WHERE (1=1);
--#
-- source: t/join_outer.test:886
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.b WHERE (1 OR 1);
--#
-- source: t/join_outer.test:888
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.b WHERE (0 OR 1);
--#
-- source: t/join_outer.test:890
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.b WHERE (1=1 OR 2=2);
--#
-- source: t/join_outer.test:892
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.b WHERE (1=1 OR 1=0);
--#
-- source: t/join_outer.test:901
CREATE TABLE t1 (
  f1 varchar(16) collate latin1_swedish_ci PRIMARY KEY,
  f2 varchar(16) collate latin1_swedish_ci
);
--#
-- source: t/join_outer.test:905
CREATE TABLE t2 (
  f1 varchar(16) collate latin1_swedish_ci PRIMARY KEY,
  f3 varchar(16) collate latin1_swedish_ci
);
--#
-- source: t/join_outer.test:910
INSERT INTO t1 VALUES ('bla','blah');
--#
-- source: t/join_outer.test:911
INSERT INTO t2 VALUES ('bla','sheep');
--#
-- source: t/join_outer.test:913
SELECT * FROM t1 JOIN t2 USING(f1) WHERE f1='Bla';
--#
-- source: t/join_outer.test:914
SELECT * FROM t1 LEFT JOIN t2 USING(f1) WHERE f1='bla';
--#
-- source: t/join_outer.test:915
SELECT * FROM t1 LEFT JOIN t2 USING(f1) WHERE f1='Bla';
--#
-- source: t/join_outer.test:923
CREATE TABLE t1 (id int PRIMARY KEY, a varchar(8));
--#
-- source: t/join_outer.test:924
CREATE TABLE t2 (id int NOT NULL, b int NOT NULL, INDEX idx(id));
--#
-- source: t/join_outer.test:925
INSERT INTO t1 VALUES
  (1,'aaaaaaa'), (5,'eeeeeee'), (4,'ddddddd'), (2,'bbbbbbb'), (3,'ccccccc');
--#
-- source: t/join_outer.test:927
INSERT INTO t2 VALUES
  (3,10), (2,20), (5,30), (3,20), (5,10), (3,40), (3,30), (2,10), (2,40);
--#
-- source: t/join_outer.test:930
EXPLAIN
SELECT t1.id, a FROM t1 LEFT JOIN t2 ON t1.id=t2.id WHERE t2.b IS NULL;
--#
-- source: t/join_outer.test:935
SELECT t1.id, a FROM t1 LEFT JOIN t2 ON t1.id=t2.id WHERE t2.b IS NULL;
--#
-- source: t/join_outer.test:945
CREATE TABLE t1 (c int  PRIMARY KEY, e int NOT NULL);
--#
-- source: t/join_outer.test:946
INSERT INTO t1 VALUES (1,0), (2,1);
--#
-- source: t/join_outer.test:947
CREATE TABLE t2 (d int PRIMARY KEY);
--#
-- source: t/join_outer.test:950
EXPLAIN SELECT * FROM t1 LEFT JOIN t2 ON e<>0 WHERE c=1 AND d IS NULL;
--#
-- source: t/join_outer.test:951
SELECT * FROM t1 LEFT JOIN t2 ON e<>0 WHERE c=1 AND d IS NULL;
--#
-- source: t/join_outer.test:952
SELECT * FROM t1 LEFT JOIN t2 ON e<>0 WHERE c=1 AND d<=>NULL;
--#
-- source: t/join_outer.test:963
CREATE TABLE t2 ( a INT, b INT );
--#
-- source: t/join_outer.test:964
INSERT INTO t2 VALUES (1, 1),(1, 2),(1, 3),(2, 4),(2, 5);
--#
-- source: t/join_outer.test:967
EXPLAIN
SELECT t1.a, COUNT( t2.b ), SUM( t2.b ), MAX( t2.b )
FROM t1 LEFT JOIN t2 USING( a )
GROUP BY t1.a WITH ROLLUP;
--#
-- source: t/join_outer.test:972
SELECT t1.a, COUNT( t2.b ), SUM( t2.b ), MAX( t2.b )
FROM t1 LEFT JOIN t2 USING( a )
GROUP BY t1.a WITH ROLLUP;
--#
-- source: t/join_outer.test:976
EXPLAIN
SELECT t1.a, COUNT( t2.b ), SUM( t2.b ), MAX( t2.b )
FROM t1 JOIN t2 USING( a )
GROUP BY t1.a WITH ROLLUP;
--#
-- source: t/join_outer.test:981
SELECT t1.a, COUNT( t2.b ), SUM( t2.b ), MAX( t2.b )
FROM t1 JOIN t2 USING( a )
GROUP BY t1.a WITH ROLLUP;
--#
-- source: t/join_outer.test:990
CREATE TABLE t1(f1 INT, f2 INT, f3 INT);
--#
-- source: t/join_outer.test:991
INSERT INTO t1 VALUES (1, NULL, 3);
--#
-- source: t/join_outer.test:993
INSERT INTO t2 VALUES (2, 1);
--#
-- source: t/join_outer.test:996
EXPLAIN SELECT * FROM t1 LEFT JOIN t2 ON t1.f2 = t2.f2
WHERE (COALESCE(t1.f1, t2.f1), f3) IN ((1, 3), (2, 2));
--#
-- source: t/join_outer.test:999
SELECT * FROM t1 LEFT JOIN t2 ON t1.f2 = t2.f2
WHERE (COALESCE(t1.f1, t2.f1), f3) IN ((1, 3), (2, 2));
--#
-- source: t/join_outer.test:1016
EXPLAIN
SELECT 1
FROM t1 tt3 LEFT  OUTER JOIN t1 tt4 ON 1
            LEFT  OUTER JOIN t1 tt5 ON 1
            LEFT  OUTER JOIN t1 tt6 ON 1
            LEFT  OUTER JOIN t1 tt7 ON 1
            LEFT  OUTER JOIN t1 tt8 ON 1
            RIGHT OUTER JOIN t1 tt2 ON 1
            RIGHT OUTER JOIN t1 tt1 ON 1
            STRAIGHT_JOIN    t1 tt9 ON 1;
--#
-- source: t/join_outer.test:1033
CREATE TABLE t1 (f1 INT NOT NULL);
--#
-- source: t/join_outer.test:1034
INSERT INTO t1 VALUES (9),(0);
--#
-- source: t/join_outer.test:1036
CREATE TABLE t2 (f1 INT NOT NULL);
--#
-- source: t/join_outer.test:1037
INSERT INTO t2 VALUES
(5),(3),(0),(3),(1),(0),(1),(7),(1),(0),(0),(8),(4),(9),(0),(2),(0),(8),(5),(1);
--#
-- source: t/join_outer.test:1052
CREATE TABLE t1(f1 INT, PRIMARY KEY (f1));
--#
-- source: t/join_outer.test:1080
CREATE TABLE t1 (f1 INT NOT NULL, PRIMARY KEY (f1));
--#
-- source: t/join_outer.test:1081
CREATE TABLE t2 (f1 INT NOT NULL, f2 INT NOT NULL, PRIMARY KEY (f1, f2));
--#
-- source: t/join_outer.test:1083
INSERT INTO t1 VALUES (4);
--#
-- source: t/join_outer.test:1084
INSERT INTO t2 VALUES (3, 3);
--#
-- source: t/join_outer.test:1085
INSERT INTO t2 VALUES (7, 7);
--#
-- source: t/join_outer.test:1089
EXPLAIN SELECT * FROM t1 LEFT JOIN t2 ON t2.f1 = t1.f1
WHERE t1.f1 = 4
GROUP BY t2.f1, t2.f2;
--#
-- source: t/join_outer.test:1093
SELECT * FROM t1 LEFT JOIN t2 ON t2.f1 = t1.f1
WHERE t1.f1 = 4
GROUP BY t2.f1, t2.f2;
--#
-- source: t/join_outer.test:1097
EXPLAIN SELECT * FROM t1 LEFT JOIN t2 ON t2.f1 = t1.f1
WHERE t1.f1 = 4 AND t2.f1 IS NOT NULL AND t2.f2 IS NOT NULL
GROUP BY t2.f1, t2.f2;
--#
-- source: t/join_outer.test:1101
SELECT * FROM t1 LEFT JOIN t2 ON t2.f1 = t1.f1
WHERE t1.f1 = 4 AND t2.f1 IS NOT NULL AND t2.f2 IS NOT NULL
GROUP BY t2.f1, t2.f2;
--#
-- source: t/join_outer.test:1111
CREATE TABLE t1 (pk INT PRIMARY KEY, 
                 col_int INT, 
                 col_int_unique INT UNIQUE KEY);
--#
-- source: t/join_outer.test:1114
INSERT INTO t1 VALUES (1,NULL,2), (2,0,0);
--#
-- source: t/join_outer.test:1116
CREATE TABLE t2 (pk INT PRIMARY KEY,
                 col_int INT,
                 col_int_unique INT UNIQUE KEY);
--#
-- source: t/join_outer.test:1119
INSERT INTO t2 VALUES (1,0,1), (2,0,2);
--#
-- source: t/join_outer.test:1123
EXPLAIN
SELECT * FROM t1 LEFT JOIN t2
  ON t1.col_int_unique = t2.col_int_unique AND t1.col_int = t2.col_int 
  WHERE t1.pk=1;
--#
-- source: t/join_outer.test:1128
SELECT * FROM t1 LEFT JOIN t2
  ON t1.col_int_unique = t2.col_int_unique AND t1.col_int = t2.col_int 
  WHERE t1.pk=1;
--#
-- source: t/join_outer.test:1140
CREATE TABLE `BB` (
  `pk` int(11) NOT NULL AUTO_INCREMENT,
  `time_key` time DEFAULT NULL,
  `varchar_key` varchar(1) DEFAULT NULL,
  `varchar_nokey` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`pk`),
  KEY `time_key` (`time_key`),
  KEY `varchar_key` (`varchar_key`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
--#
-- source: t/join_outer.test:1150
INSERT INTO `BB` VALUES (10,'18:27:58',NULL,NULL);
--#
-- source: t/join_outer.test:1152
SELECT table1.time_key AS field1, table2.pk 
FROM BB table1  LEFT JOIN BB table2 
 ON table2.varchar_nokey = table1.varchar_key
 HAVING field1;
--#
-- source: t/join_outer.test:1157
DROP TABLE BB;
--#
-- source: t/join_outer.test:1166
CREATE TABLE `BB` (
  `col_datetime_key` datetime DEFAULT NULL,
  `col_varchar_key` varchar(1) DEFAULT NULL,
  `col_varchar_nokey` varchar(1) DEFAULT NULL,
  KEY `col_datetime_key` (`col_datetime_key`),
  KEY `col_varchar_key` (`col_varchar_key`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/join_outer.test:1174
INSERT INTO `BB` VALUES ('1900-01-01 00:00:00',NULL,NULL);
--#
-- source: t/join_outer.test:1176
SELECT table1.col_datetime_key  
FROM BB table1 RIGHT JOIN BB table2 
 ON table2 .col_varchar_nokey = table1.col_varchar_key
 WHERE 7;
--#
-- source: t/join_outer.test:1197
CREATE TABLE t1 (i INT NOT NULL);
--#
-- source: t/join_outer.test:1198
INSERT INTO t1 VALUES (0),    (2),(3),(4);
--#
-- source: t/join_outer.test:1199
CREATE TABLE t2 (i INT NOT NULL);
--#
-- source: t/join_outer.test:1200
INSERT INTO t2 VALUES (0),(1),    (3),(4);
--#
-- source: t/join_outer.test:1201
CREATE TABLE t3 (i INT NOT NULL);
--#
-- source: t/join_outer.test:1202
INSERT INTO t3 VALUES (0),(1),(2),    (4);
--#
-- source: t/join_outer.test:1203
CREATE TABLE t4 (i INT NOT NULL);
--#
-- source: t/join_outer.test:1204
INSERT INTO t4 VALUES (0),(1),(2),(3)   ;
--#
-- source: t/join_outer.test:1207
SELECT * FROM
 t1 LEFT JOIN
 ( t2 LEFT JOIN
   ( t3 LEFT JOIN
     t4
     ON t4.i = t3.i
   )
   ON t3.i = t2.i
 )
 ON t2.i = t1.i
 ;
--#
-- source: t/join_outer.test:1220
SELECT * FROM
 t1 LEFT JOIN
 ( t2 LEFT JOIN
   ( t3 LEFT JOIN
     t4
     ON t4.i = t3.i
   )
   ON t3.i = t2.i
 )
 ON t2.i = t1.i
 WHERE t4.i IS NULL;
--#
-- source: t/join_outer.test:1236
SELECT * FROM
 t1 LEFT JOIN
 ( ( t2 LEFT JOIN
     t3
     ON t3.i = t2.i
   )
 )
 ON t2.i = t1.i
 WHERE t3.i IS NULL;
--#
-- source: t/join_outer.test:1252
SELECT * FROM
 t1 LEFT JOIN
 ( ( t2 LEFT JOIN
     t3
     ON t3.i = t2.i
   )
   JOIN t4
   ON t4.i=t2.i
 )
 ON t2.i = t1.i
 WHERE t3.i IS NULL;
--#
-- source: t/join_outer.test:1265
SELECT * FROM
 t1 LEFT JOIN
 ( ( t2 LEFT JOIN
     t3
     ON t3.i = t2.i
   )
   JOIN (t4 AS t4a JOIN t4 AS t4b ON t4a.i=t4b.i)
   ON t4a.i=t2.i
 )
 ON t2.i = t1.i
 WHERE t3.i IS NULL;
--#
-- source: t/join_outer.test:1278
SELECT * FROM
 t1 LEFT JOIN
 ( ( t2 LEFT JOIN
     t3
     ON t3.i = t2.i
   )
   JOIN (t4 AS t4a, t4 AS t4b)
   ON t4a.i=t2.i
 )
 ON t2.i = t1.i
 WHERE t3.i IS NULL;
--#
-- source: t/join_outer.test:1300
CREATE TABLE h (pk INT NOT NULL, col_int_key INT);
--#
-- source: t/join_outer.test:1301
INSERT INTO h VALUES (1,NULL),(4,2),(5,2),(3,4),(2,8);
--#
-- source: t/join_outer.test:1303
CREATE TABLE m (pk INT NOT NULL, col_int_key INT);
--#
-- source: t/join_outer.test:1304
INSERT INTO m VALUES (1,2),(2,7),(3,5),(4,7),(5,5),(6,NULL),(7,NULL),(8,9);
--#
-- source: t/join_outer.test:1305
CREATE TABLE k (pk INT NOT NULL, col_int_key INT);
--#
-- source: t/join_outer.test:1306
INSERT INTO k VALUES (1,9),(2,2),(3,5),(4,2),(5,7),(6,0),(7,5);
--#
-- source: t/join_outer.test:1310
SELECT TABLE1.pk FROM k TABLE1
RIGHT JOIN h TABLE2 ON TABLE1.col_int_key=TABLE2.col_int_key
RIGHT JOIN m TABLE4 ON TABLE2.col_int_key=TABLE4.col_int_key;
--#
-- source: t/join_outer.test:1316
SELECT TABLE1.pk FROM k TABLE1
RIGHT JOIN h TABLE2 ON TABLE1.col_int_key=TABLE2.col_int_key
RIGHT JOIN m TABLE4 ON TABLE2.col_int_key=TABLE4.col_int_key
WHERE TABLE1.pk IS NULL;
--#
-- source: t/join_outer.test:1321
DROP TABLE h,m,k;
--#
-- source: t/join_outer.test:1327
CREATE TABLE t1 ( a INT ) ENGINE = MYISAM;
--#
-- source: t/join_outer.test:1353
CREATE TABLE t4 (a int);
--#
-- source: t/join_outer.test:1355
INSERT INTO t1 VALUES (null),(null);
--#
-- source: t/join_outer.test:1367
(t2 LEFT JOIN (t3 LEFT JOIN t4 ON 1) ON t2.a)
ON 0 WHERE t1.a OR t4.a;
--#
-- source: t/join_outer.test:1381
CREATE TABLE t1 (
  pk INT NOT NULL,
  col_int_key INT,
  col_int INT,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
);
--#
-- source: t/join_outer.test:1389
INSERT INTO t1 VALUES (6, -448724992, NULL);
--#
-- source: t/join_outer.test:1391
CREATE TABLE t2 (
  col_int INT,
  col_varchar_10 VARCHAR(10)
);
--#
-- source: t/join_outer.test:1396
INSERT INTO t2 VALUES (6,'afasdkiyum');
--#
-- source: t/join_outer.test:1398
CREATE TABLE t3 (
  col_varchar_10 VARCHAR(10),
  col_int INT
);
--#
-- source: t/join_outer.test:1403
CREATE TABLE t4 (
  pk INT NOT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/join_outer.test:1408
INSERT INTO t4 VALUES (1);
--#
-- source: t/join_outer.test:1443
CREATE TABLE t1 (pk int(11));
--#
-- source: t/join_outer.test:1469
CREATE TABLE t1 (
  col_varchar_10 VARCHAR(10),
  col_int_key INTEGER,
  col_varchar_10_key VARCHAR(10),
  pk INTEGER NOT NULL,
  PRIMARY KEY (pk),
  KEY (col_int_key),
  KEY (col_varchar_10_key)
);
--#
-- source: t/join_outer.test:1478
INSERT INTO t1 VALUES ('q',NULL,'o',1);
--#
-- source: t/join_outer.test:1480
CREATE TABLE t2 (
  pk INTEGER NOT NULL AUTO_INCREMENT,
  col_varchar_10_key VARCHAR(10),
  col_int_key INTEGER,
  col_varchar_10 VARCHAR(10),
  PRIMARY KEY (pk),
  KEY (col_varchar_10_key),
  KEY col_int_key (col_int_key)
);
--#
-- source: t/join_outer.test:1489
INSERT INTO t2 VALUES
(1,'r',NULL,'would'),(2,'tell',-655032320,'t'),
(3,'d',9,'a'),(4,'gvafasdkiy',6,'ugvafasdki'),
(5,'that\'s',NULL,'she'),(6,'bwftwugvaf',7,'cbwftwugva'),
(7,'f',-700055552,'mkacbwftwu'),(8,'a',9,'be'),
(9,'d',NULL,'u'),(10,'ckiixcsxmk',NULL,'o');
--#
-- source: t/join_outer.test:1496
SELECT DISTINCT t2.col_int_key 
FROM
t1
LEFT JOIN t2
ON t1.col_varchar_10 = t2.col_varchar_10_key 
WHERE t2.pk
ORDER BY t2.col_int_key;
--#
-- source: t/join_outer.test:1509
CREATE TABLE t1 (i1 int);
--#
-- source: t/join_outer.test:1510
INSERT INTO t1 VALUES (100), (101);
--#
-- source: t/join_outer.test:1512
CREATE TABLE t2 (i2 int, i3 int);
--#
-- source: t/join_outer.test:1513
INSERT INTO t2 VALUES (20,1),(10,2);
--#
-- source: t/join_outer.test:1515
CREATE TABLE t3 (i4 int(11));
--#
-- source: t/join_outer.test:1516
INSERT INTO t3 VALUES (1),(2);
--#
-- source: t/join_outer.test:1519
SELECT MAX( t2.i2 )
  FROM t3 RIGHT JOIN t2 ON ( t2.i3 = 2 )
  WHERE t2.i3 <> t1.i1
) AS field1
FROM t1;
--#
-- source: t/join_outer.test:1535
CREATE TABLE t1 (
  pk int(11) NOT NULL,
  col_varchar_10_latin1_key varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/join_outer.test:1539
INSERT INTO t1 VALUES (1,'1');
--#
-- source: t/join_outer.test:1540
CREATE TABLE t2 (
  pk int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/join_outer.test:1544
CREATE TABLE t3 (
  pk int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/join_outer.test:1548
CREATE TABLE t4 (
  pk int(11) NOT NULL,
  col_int int(11) DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_varchar_10_latin1_key varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/join_outer.test:1554
INSERT INTO t4 VALUES (1,1,1,'1');
--#
-- source: t/join_outer.test:1555
CREATE TABLE t5 (
  col_int int(11) DEFAULT NULL,
  col_varchar_10_utf8_key varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/join_outer.test:1559
INSERT INTO t5 VALUES (1,'1');
--#
-- source: t/join_outer.test:1560
CREATE TABLE t6 (
  col_int_key int(11) DEFAULT NULL,
  col_varchar_10_latin1_key varchar(10) DEFAULT NULL,
  pk int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/join_outer.test:1565
INSERT INTO t6 VALUES (1,'1',1);
--#
-- source: t/join_outer.test:1616
SELECT * FROM t5 LEFT JOIN t6 ON t5.col_int=1000
WHERE t6.col_int_key IS TRUE;
--#
-- source: t/join_outer.test:1621
SELECT * FROM t5 LEFT JOIN t6 ON t5.col_int=1000
WHERE t6.col_int_key IS NOT TRUE;
--#
-- source: t/join_outer.test:1624
drop table t1,t2,t3,t4,t5,t6;
--#
-- source: t/join_outer.test:1630
CREATE TABLE t2(a INT NOT NULL);
--#
-- source: t/join_outer.test:1631
INSERT INTO t1 VALUES(1),(2);
--#
-- source: t/join_outer.test:1632
INSERT INTO t2 VALUES(1),(2);
--#
-- source: t/join_outer.test:1647
CREATE TABLE t1 (p1 INT PRIMARY KEY, a CHAR(1));
--#
-- source: t/join_outer.test:1648
CREATE TABLE t2 (p2 INT PRIMARY KEY, b CHAR(1));
--#
-- source: t/join_outer.test:1649
INSERT INTO t1 VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: t/join_outer.test:1650
INSERT INTO t2 VALUES (1,'h'),(2,'i'),(3,'j'),(4,'k');
--#
-- source: t/join_outer.test:1653
(SELECT p1 FROM v2 LEFT JOIN v1 ON b = a WHERE p2 = 1 GROUP BY p1 ORDER BY p1)
UNION (SELECT NULL LIMIT 0);
--#
-- source: t/join_outer.test:1662
CREATE TABLE t1 (ik INT, vc varchar(1)) charset utf8mb4 ENGINE=Innodb;
--#
-- source: t/join_outer.test:1666
SELECT straight_join t1.vc, t1.ik
FROM t1 JOIN t1 AS t2 ON t1.vc=t2.vc LEFT JOIN t1 AS t3 ON t1.vc=t3.vc;
--#
-- source: t/join_outer.test:1681
CREATE TABLE t1(a INT) ENGINE=INNODB;
--#
-- source: t/join_outer.test:1690
create table t1(a int, unique key(a)) engine=innodb;
--#
-- source: t/join_outer.test:1694
select * from t1 left join t1 as t2
              on t2.a=12
         where t1.a=1;
--#
-- source: t/join_outer.test:1705
CREATE TABLE t1 (
  pk INT,
  col_int_key INT,
  col_varchar_key VARCHAR(1),
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key, col_int_key)
) ENGINE=MyISAM;
--#
-- source: t/join_outer.test:1713
INSERT INTO t1 VALUES (23,4,'d');
--#
-- source: t/join_outer.test:1714
INSERT INTO t1 VALUES (24,8,'g');
--#
-- source: t/join_outer.test:1715
INSERT INTO t1 VALUES (25,NULL,'x');
--#
-- source: t/join_outer.test:1716
INSERT INTO t1 VALUES (26,NULL,'f');
--#
-- source: t/join_outer.test:1717
INSERT INTO t1 VALUES (27,0,'p');
--#
-- source: t/join_outer.test:1718
INSERT INTO t1 VALUES (28,NULL,'j');
--#
-- source: t/join_outer.test:1719
INSERT INTO t1 VALUES (29,8,'c');
--#
-- source: t/join_outer.test:1721
CREATE TABLE t2 (
  pk INT,
  col_int_key INT,
  col_varchar_key VARCHAR(1),
  PRIMARY KEY (pk)
) ENGINE=MyISAM;
--#
-- source: t/join_outer.test:1729
SELECT 9
  FROM t1 AS table1
    RIGHT JOIN t1 AS table2
    ON table2.col_int_key = table1.col_int_key
      AND table1.col_varchar_key = (
        SELECT subquery2_t2.col_varchar_key
        FROM t2
          STRAIGHT_JOIN ( t2 AS subquery2_t2
            JOIN t1 AS subquery2_t3
          ) ON ( subquery2_t3.col_int_key = subquery2_t2.pk )
      );
--#
-- source: t/join_outer.test:1757
DROP TABLE t1, t2, where_subselect_table;
--#
-- source: t/join_outer.test:1761
CREATE TABLE a (id INTEGER);
--#
-- source: t/join_outer.test:1762
CREATE TABLE b (id INTEGER);
--#
-- source: t/join_outer.test:1767
INSERT INTO a(id) VALUES (1);
--#
-- source: t/join_outer.test:1769
SELECT *
FROM a LEFT JOIN vmerge AS v ON a.id = v.id;
--#
-- source: t/join_outer.test:1772
SELECT *
FROM a LEFT JOIN vmat AS v ON a.id = v.id;
--#
-- source: t/join_outer.test:1775
SELECT *
FROM a LEFT JOIN (SELECT 1 AS one, id FROM b) AS v ON a.id = v.id;
--#
-- source: t/join_outer.test:1778
SELECT *
FROM a LEFT JOIN (SELECT DISTINCT 1 AS one, id FROM b) AS v ON a.id = v.id;
--#
-- source: t/join_outer.test:1781
SELECT *
FROM a LEFT JOIN vmerge AS v ON a.id = v.id
UNION DISTINCT
SELECT *
FROM a LEFT JOIN vmerge AS v ON a.id = v.id;
--#
-- source: t/join_outer.test:1787
SELECT *
FROM a LEFT JOIN vmerge AS v ON a.id = v.id
UNION ALL
SELECT *
FROM a LEFT JOIN vmerge AS v ON a.id = v.id;
--#
-- source: t/join_outer.test:1793
DROP VIEW vmerge, vmat;
--#
-- source: t/join_outer.test:1794
DROP TABLE a, b;
--#
-- source: t/join_outer.test:1799
CREATE TABLE small (
  id INTEGER not null,
  PRIMARY KEY (id)
);
--#
-- source: t/join_outer.test:1804
CREATE TABLE big (
  id INTEGER not null,
  PRIMARY KEY (id)
);
--#
-- source: t/join_outer.test:1809
INSERT INTO small VALUES (1), (2);
--#
-- source: t/join_outer.test:1810
INSERT INTO big VALUES (1), (2), (3), (4);
--#
-- source: t/join_outer.test:1812
CREATE VIEW small_view AS
SELECT *, IF (id % 2 = 1, 1, 0) AS is_odd
FROM small;
--#
-- source: t/join_outer.test:1816
CREATE VIEW big_view AS
SELECT big.*, small_view.id AS small_id, small_view.is_odd
FROM big LEFT JOIN small_view ON small_view.id = big.id;
--#
-- source: t/join_outer.test:1820
SELECT * FROM big_view;
--#
-- source: t/join_outer.test:1822
SELECT big.*, small.id AS small_id, small.is_odd
FROM big LEFT JOIN
     (SELECT id, IF (id % 2 = 1, 1, 0) AS is_odd FROM small) AS small
     ON big.id = small.id;
--#
-- source: t/join_outer.test:1829
SELECT big.*, dt.*
FROM big LEFT JOIN (SELECT id as dt_id,
                           id IS NULL AS nul,
                           id IS NOT NULL AS nnul,
                           id IS TRUE AS t,
                           id IS NOT TRUE AS nt,
                           id IS FALSE AS f,
                           id IS NOT FALSE AS nf,
                           id IS UNKNOWN AS u,
                           id IS NOT UNKNOWN AS nu
                    FROM small) AS dt
     ON big.id=dt.dt_id;
--#
-- source: t/join_outer.test:1844
SELECT big.*, dt.*
FROM big LEFT JOIN (SELECT id as dt_id,
                           id = 1 AS eq,
                           id <> 1 AS ne,
                           id > 1 AS gt,
                           id >= 1 AS ge,
                           id < 1 AS lt,
                           id <= 1 AS le,
                           id <=> 1 AS equal
                    FROM small) AS dt
     ON big.id=dt.dt_id;
--#
-- source: t/join_outer.test:1858
SELECT big.*, dt.*
FROM big LEFT JOIN (SELECT id as dt_id,
                           CASE id WHEN 0 THEN 0 ELSE 1 END AS simple,
                           CASE WHEN id=0 THEN NULL ELSE 1 END AS cond,
                           NULLIF(1, NULL) AS nullif,
                           IFNULL(1, NULL) AS ifnull,
                           COALESCE(id) AS coal,
                           INTERVAL(NULL, 1, 2, 3) as intv,
                           IF (id % 2 = 1, NULL, 1) AS iff
                    FROM small) AS dt
     ON big.id=dt.dt_id;
--#
-- source: t/join_outer.test:1870
DROP VIEW small_view, big_view;
--#
-- source: t/join_outer.test:1871
DROP TABLE small, big;
--#
-- source: t/join_outer.test:1879
CREATE TABLE t1 (
   id int(11) NOT NULL PRIMARY KEY,
   name varchar(20),
   INDEX (name)
 ) ENGINE=InnoDB;
--#
-- source: t/join_outer.test:1885
CREATE TABLE t2 (
   id int(11) NOT NULL PRIMARY KEY,
   f_id int(11),
   FOREIGN KEY (f_id) REFERENCES t2(id)
 ) ENGINE=InnoDB;
--#
-- source: t/join_outer.test:1891
INSERT INTO t1 VALUES (1,'A1'),(2,'A2'),(3,'B');
--#
-- source: t/join_outer.test:1892
INSERT INTO t2 VALUES (1,1),(2,2),(3,2),(4,3),(5,3);
--#
-- source: t/join_outer.test:1996
CREATE TABLE t1(c1 INT,	c2 INT,	c3 CHAR(1), KEY(c3))ENGINE=InnoDB;
--#
-- source: t/join_outer.test:1997
CREATE TABLE t2(c1 INT,	c2 INT,	c3 CHAR(1), KEY(c3))ENGINE=InnoDB;
--#
-- source: t/join_outer.test:1999
SELECT b.c2 AS f1 FROM (t2 AS a JOIN
                        ((t2 AS b JOIN t2 AS c ON (c.c3=b.c3)))
                        ON (c.c1=b.c2))
     WHERE (c.c3 IN (SELECT subquery1_b.c3 AS subquery1_f1
                     FROM (t1 AS subquery1_a JOIN t2 AS subquery1_b ON
                           (subquery1_b.c1=subquery1_a.c1)))) AND
           (a.c1=a.c1 AND (SELECT''FROM DUAL) IS NULL);
--#
-- source: t/join_outer.test:2014
CREATE TABLE t1 (
  col_int INT,
  pk INT NOT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/join_outer.test:2020
INSERT INTO t1 VALUES
 (2,1), (2,2), (6,3), (4,4), (7,5),
 (188,6), (0,7), (6,8), (0,9), (9,10);
--#
-- source: t/join_outer.test:2024
CREATE TABLE t2 (
  pk INT NOT NULL,
  col_int INT,
  PRIMARY KEY (pk)
);
--#
-- source: t/join_outer.test:2030
INSERT INTO t2 VALUES
 (1,0), (2,0), (3,2), (4,NULL), (5,2),
 (6,3), (7,3), (8,100), (9,3), (10,6);
--#
-- source: t/join_outer.test:2037
SELECT table2.pk, table1.col_int
FROM t2 AS table1
     LEFT JOIN t1 AS table2
     ON table2.pk < table1.col_int AND
        table2.pk = table1.col_int;
--#
-- source: t/join_outer.test:2047
SELECT table2.pk, table1.col_int
FROM t2 AS table1
     LEFT JOIN (SELECT * FROM t1) AS table2
     ON table2.pk < table1.col_int AND
        table2.pk = table1.col_int;
--#
-- source: t/join_outer.test:2060
CREATE TABLE t1 (
  col_int INT DEFAULT NULL,
  col_int_key INT DEFAULT NULL,
  pk INT NOT NULL,
  PRIMARY KEY (pk),
  KEY test_idx (col_int_key,col_int)
);
--#
-- source: t/join_outer.test:2068
INSERT INTO t1 VALUES (0, -7, 1), (9, NULL, 15), (182, NULL, 25);
--#
-- source: t/join_outer.test:2070
CREATE TABLE t2 (
  col_int INT DEFAULT NULL,
  pk INT NOT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/join_outer.test:2076
INSERT INTO t2 VALUES (NULL, 4), (-208, 5), (5, 6), (NULL, 75);
--#
-- source: t/join_outer.test:2078
CREATE TABLE t3 (
  col_datetime_key DATETIME DEFAULT NULL,
  pk INT NOT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/join_outer.test:2084
INSERT INTO t3 VALUES ('1970-01-01 00:00:00', 5);
--#
-- source: t/join_outer.test:2086
CREATE TABLE t4 (
  col_int INT DEFAULT NULL,
  pk INT NOT NULL,
  col_int_key INT DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
);
--#
-- source: t/join_outer.test:2094
INSERT INTO t4 VALUES (0, 15, 6), (9, 16, 6);
--#
-- source: t/join_outer.test:2112
CREATE TABLE ta (
  a1 varchar(1024) NOT NULL,
  a2 int NOT NULL,
  KEY user_id(a2)
);
--#
-- source: t/join_outer.test:2118
INSERT INTO ta (a1, a2) VALUES ('row1', 4), ('row2', 4);
--#
-- source: t/join_outer.test:2120
CREATE TABLE tb (
  b1 int NOT NULL,
  b2 varchar(1024) NOT NULL,
  b3 int NOT NULL,
  PRIMARY KEY (b1)
);
--#
-- source: t/join_outer.test:2127
INSERT INTO tb (b1, b2, b3) VALUES
 (1, 'text1', 0), (2, 'text2', 0), (3, 'text3', 1), (4, 'text4', 1);
--#
-- source: t/join_outer.test:2133
SELECT ta.a1, tb.b1, tb.b2
FROM ta LEFT OUTER JOIN tb
     ON ta.a2 = tb.b1 AND tb.b3 = 0;
--#
-- source: t/join_outer.test:2144
CREATE TABLE m (
  machineid VARCHAR(32) NOT NULL,
  orderid bigint unsigned DEFAULT NULL,
  extra bigint unsigned DEFAULT NULL,
  PRIMARY KEY (machineid)
);
--#
-- source: t/join_outer.test:2151
INSERT INTO m (machineid, orderid)
VALUES ('m1', NULL), ('m2', 2), ('m3', NULL), ('m4', NULL);
--#
-- source: t/join_outer.test:2154
CREATE TABLE o (
  orderid bigint unsigned NOT NULL,
  machineid VARCHAR(32) DEFAULT NULL,
  PRIMARY KEY (orderid)
);
--#
-- source: t/join_outer.test:2160
INSERT INTO o (orderid, machineid)
VALUES (1, 'm2'), (2, 'm2');
--#
-- source: t/join_outer.test:2164
SELECT o.*,'|' as sep, m.*
FROM o LEFT JOIN m
     ON m.machineid = o.machineid AND
        m.orderid = o.orderid;
--#
-- source: t/join_outer.test:2169
DROP TABLE m, o;
--#
-- source: t/join_outer.test:2173
CREATE TABLE t1 (
  adslot varchar(5) NOT NULL
);
--#
-- source: t/join_outer.test:2177
INSERT INTO t1(adslot) VALUES ('1'), ('2'), ('3');
--#
-- source: t/join_outer.test:2179
CREATE TABLE t2 (
  ionumber varchar(20) NOT NULL,
  adslot varchar(5) NOT NULL
);
--#
-- source: t/join_outer.test:2184
INSERT INTO t2 (ionumber, adslot) VALUES ('01602', 1), ('01602', 3);
--#
-- source: t/join_outer.test:2186
CREATE TABLE t3 (
  ionumber varchar(20) NOT NULL,
  ioattribute varchar(5) NOT NULL,
  PRIMARY KEY (ionumber)
);
--#
-- source: t/join_outer.test:2191
INSERT INTO t3 VALUES ('01602', 'BOB'), ('01603', 'SALLY');
--#
-- source: t/join_outer.test:2194
SELECT s.adslot, lid.ionumber1, lid.ionumber2, lid.ioattribute
FROM t1 s LEFT JOIN
     (SELECT lid.adslot,
             i.ionumber as ionumber1,
             lid.ionumber as ionumber2,
             i.ioattribute
      FROM t2 lid JOIN t3 i
           USING (ionumber)
     ) AS lid
    USING (adslot);
--#
-- source: t/join_outer.test:2213
INSERT t1 values (1),(2),(15),(24),(5);
--#
-- source: t/join_outer.test:2214
CREATE TABLE t2 (t1_a INT, b VARCHAR(10));
--#
-- source: t/join_outer.test:2218
SELECT t1.a, subq.st_value
FROM t1
LEFT JOIN (SELECT t2.t1_a, 'red' AS st_value
           FROM t2) AS subq
  ON subq.t1_a = t1.a;
--#
-- source: t/join_outer.test:2226
SELECT t1.a, subq.st_value
FROM t1
LEFT JOIN (SELECT t2.t1_a, 'red' AS st_value
           FROM t2) AS subq
  ON subq.t1_a = t1.a
ORDER BY t1.a;
--#
-- source: t/join_outer.test:2235
SELECT t1.a, subq.st_value
FROM (SELECT t2.t1_a, 'red' AS st_value
      FROM t2) AS subq
LEFT JOIN t1
  ON subq.t1_a = t1.a
ORDER BY t1.a;
--#
-- source: t/join_outer.test:2258
INSERT INTO t1 VALUES (0),(2),(3),(4);
--#
-- source: t/join_outer.test:2260
INSERT INTO t2 VALUES (0),(1),(3),(4);
--#
-- source: t/join_outer.test:2262
INSERT INTO t3 VALUES (0),(1),(2),(4);
--#
-- source: t/join_outer.test:2264
INSERT INTO t4 VALUES (0),(1),(2),(3);
--#
-- source: t/join_outer.test:2266
SELECT *
FROM t1 LEFT JOIN
     (
       (t2 LEFT JOIN t3 ON t3.i= t2.i)
       LEFT JOIN t4 ON t3.i= t4.i
     )ON t2.i= t1.i;
--#
-- source: t/join_outer.test:2274
SELECT *
FROM t1 LEFT JOIN
     (
       (t2 INNER JOIN t3 ON t3.i= t2.i)
       LEFT JOIN t4 ON t3.i= t4.i
     )ON t2.i= t1.i;
--#
-- source: t/join_outer.test:2282
SELECT *
FROM t1 LEFT JOIN t2 ON t2.i= t1.i
        LEFT JOIN t3 ON t3.i= t2.i
        LEFT JOIN t4 ON t3.i= t4.i;
--#
-- source: t/join_outer.test:2313
CREATE TABLE t1 (id INT);
--#
-- source: t/join_outer.test:2314
CREATE TABLE t2 (id INT);
--#
-- source: t/join_outer.test:2320
SELECT *
FROM (SELECT id
      FROM t1) AS a
    LEFT JOIN
    (SELECT id, 2 AS tall
     FROM t2) AS b
    ON a.id = b.id
WHERE b.tall IS NOT NULL;
--#
-- source: t/join_outer.test:2338
CREATE TABLE t1(doc text);
--#
-- source: t/join_outer.test:2339
CREATE TABLE t2(a INTEGER DEFAULT NULL);
--#
-- source: t/join_outer.test:2345
SELECT je
FROM t2 LEFT JOIN (SELECT 1 AS je FROM t1 LIMIT 1) AS dt ON FALSE;
--#
-- source: t/join_outer.test:2348
SELECT je
FROM t2 LEFT JOIN (SELECT 1 AS je FROM t1 LIMIT 1) AS dt ON FALSE
GROUP BY je;
--#
-- source: t/join_outer.test:2354
SELECT je
FROM t2 LEFT JOIN (SELECT 1 AS je FROM t1) AS dt ON FALSE;
--#
-- source: t/join_outer.test:2357
SELECT je
FROM t2 LEFT JOIN (SELECT 1 AS je FROM t1) AS dt ON FALSE
GROUP BY je;
--#
-- source: t/join_outer.test:2366
SELECT (SELECT * FROM (SELECT 'a') t) AS f1 HAVING (f1 = 'a' OR TRUE);
--#
-- source: t/join_outer.test:2367
SELECT (SELECT * FROM (SELECT 'a') t) + 1 AS f1 HAVING (f1 = 'a' OR TRUE);
--#
-- source: t/join_outer.test:2368
SELECT 1 + (SELECT * FROM (SELECT 'a') t) AS f1 HAVING (f1 = 'a' OR TRUE);
--#
-- source: t/join_outer.test:2374
CREATE TABLE t1 (pk INTEGER, f1 INTEGER, primary key(pk));
--#
-- source: t/join_outer.test:2375
CREATE TABLE t2 (pk INTEGER, f1 INTEGER, primary key(pk));
--#
-- source: t/join_outer.test:2376
CREATE TABLE t3 (pk INTEGER);
--#
-- source: t/join_outer.test:2378
INSERT INTO t1 VALUES (1,1),(2,1),(3,1);
--#
-- source: t/join_outer.test:2379
INSERT INTO t2 VALUES (1,1),(2,1),(3,1);
--#
-- source: t/join_outer.test:2382
SELECT  * FROM (t1 RIGHT JOIN
                (SELECT * FROM t3 WHERE (DAYNAME('1995')))  AS table2 ON
                (( t1.f1 ,t1.pk) IN (SELECT 7,4 UNION SELECT 9,2))) WHERE
(NOT EXISTS (SELECT t1.f1 FROM (t1 INNER JOIN t2 ON (t1.pk=t2.f1))
             WHERE 0 IS NOT NULL)) AND t1.f1 >  50;
--#
-- source: t/join_outer.test:2394
CREATE TABLE t1 (col_varchar varchar(1) DEFAULT NULL);
--#
-- source: t/join_outer.test:2395
INSERT INTO t1 VALUES ('Z') ;
--#
-- source: t/join_outer.test:2396
CREATE TABLE t2 (col_varchar varchar(1) DEFAULT NULL);
--#
-- source: t/join_outer.test:2397
INSERT INTO t2 VALUES ('Z') ;
--#
-- source: t/join_outer.test:2413
CREATE TABLE t2(c2 INT);
--#
-- source: t/join_outer.test:2416
SELECT * FROM t1 LEFT JOIN t2 ON c1=c2;
--#
-- source: t/join_outer.test:2418
SELECT * FROM t1 LEFT JOIN t2 ON c1=c2 WHERE c2 IS NULL;
--#
-- source: t/join_outer.test:2420
SELECT * FROM t1 LEFT JOIN t2 ON c1=c2 WHERE c2 IS NOT NULL;
--#
-- source: t/join_outer.test:2422
SELECT * FROM t1 LEFT JOIN t2 ON c1=c2 WHERE (c2 IS NOT NULL) = 1;
--#
-- source: t/join_outer.test:2424
SELECT * FROM t1 LEFT JOIN t2 ON c1=c2 WHERE (c2 IS NOT NULL) IS TRUE;
--#
-- source: t/join_outer.test:2426
SELECT * FROM t1 LEFT JOIN t2 ON c1=c2 WHERE (c2 IS NOT NULL) = 0;
--#
-- source: t/join_outer.test:2428
SELECT * FROM t1 LEFT JOIN t2 ON c1=c2 WHERE (c2 IS NOT NULL) IS FALSE;
--#
-- source: t/join_outer.test:2436
CREATE TABLE t1 (
  pk int primary key auto_increment,
  col_int_unique int unique
) ENGINE=InnoDB;
--#
-- source: t/join_outer.test:2441
INSERT INTO t1(col_int_unique) values (6),(7);
--#
-- source: t/join_outer.test:2443
CREATE TABLE t2 (
  pk int primary key auto_increment,
  col_int_key int(11) DEFAULT NULL,
  col_int_unique int(11) DEFAULT NULL,
  UNIQUE KEY `ix2` (col_int_key,col_int_unique),
  KEY col_int_key (col_int_key)
) ENGINE=InnoDB;
--#
-- source: t/join_outer.test:2454
CREATE TABLE t3 (
  pk int NOT NULL
) ENGINE=InnoDB;
--#
-- source: t/join_outer.test:2458
INSERT INTO t3(pk) values (6),(7);
--#
-- source: t/join_outer.test:2467
SELECT STRAIGHT_JOIN t1.col_int_unique, t2.col_int_key, t3.pk
  FROM
    (t1 LEFT JOIN t2 ON t1.col_int_unique = t2.col_int_key)
        LEFT JOIN t3 ON t3.pk = t1.col_int_unique AND
	                t1.col_int_unique = t2.col_int_key;
--#
-- source: t/join_outer.test:2481
CREATE TABLE t1 (
  col_int_unique INT DEFAULT NULL,
  col_int_key INT DEFAULT NULL,
  UNIQUE KEY col_int_unique (col_int_unique)
) ENGINE=InnoDB;
--#
-- source: t/join_outer.test:2487
INSERT INTO t1 VALUES (5,0);
--#
-- source: t/join_outer.test:2489
CREATE TABLE t2 (
  col_char_16_unique char(16) DEFAULT NULL,
  col_int_key INT DEFAULT NULL,
  col_int_unique INT DEFAULT NULL,
  UNIQUE KEY col_int_unique (col_int_unique)
) ENGINE=InnoDB;
--#
-- source: t/join_outer.test:2496
INSERT INTO t2 VALUES ("just",21,5);
--#
-- source: t/join_outer.test:2498
CREATE TABLE t3 (
  col_int INT DEFAULT NULL,
  col_char_16_unique CHAR(16) DEFAULT NULL,
  UNIQUE KEY col_char_16_unique (col_char_16_unique)
) ENGINE=InnoDB;
--#
-- source: t/join_outer.test:2504
INSERT INTO t3 VALUES (9,"foo");
--#
-- source: t/join_outer.test:2506
CREATE TABLE t4 (
  col_int INT DEFAULT NULL,
  col_int_unique INT DEFAULT NULL,
  UNIQUE KEY col_int_unique (col_int_unique)
) ENGINE=InnoDB;
--#
-- source: t/join_outer.test:2512
INSERT INTO t4 VALUES (9,5);
--#
-- source: t/join_outer.test:2523
t3.col_int, t4.col_int,
  t3.col_int = t4.col_int or t4.col_int IS NULL
  FROM (t1
    LEFT JOIN t2
    ON t1.col_int_key = t2.col_int_key AND
       t1.col_int_unique = t2.col_int_unique
    LEFT JOIN t3
    ON t3.col_char_16_unique = t2.col_char_16_unique
    LEFT JOIN t4
    ON t4.col_int = t3.col_int AND    
       t4.col_int_unique = t1.col_int_unique
 ) WHERE t1.col_int_unique = 5;
--#
-- source: t/join_outer.test:2545
CREATE TABLE t1 (
  pk INTEGER NOT NULL
);
--#
-- source: t/join_outer.test:2552
CREATE TABLE t2 (
  pk INTEGER NOT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/join_outer.test:2561
CREATE TABLE t3 (
  f1 INTEGER,
  f2 INTEGER,
  KEY k2 (f2)
);
--#
-- source: t/join_outer.test:2567
INSERT INTO t3 VALUES (NULL,NULL);
--#
-- source: t/join_outer.test:2568
INSERT INTO t3 VALUES (NULL,295010100);
--#
-- source: t/join_outer.test:2570
INSERT INTO t3 VALUES (NULL,-1762438755);
--#
-- source: t/join_outer.test:2571
INSERT INTO t3 VALUES (NULL,4);
--#
-- source: t/join_outer.test:2579
SELECT * FROM t1 LEFT JOIN t2 ON t1.pk = t2.pk LEFT JOIN t3 ON t2.pk = t3.f2 WHERE t2.pk < 5;
--#
-- source: t/join_outer.test:2591
CREATE TABLE t1 (
  col_int INTEGER,
  a INTEGER,
  b varchar(10),
  KEY key_a (a)
);
--#
-- source: t/join_outer.test:2598
INSERT INTO t1 VALUES (5,NULL,'p');
--#
-- source: t/join_outer.test:2599
INSERT INTO t1 VALUES (6,NULL,'');
--#
-- source: t/join_outer.test:2600
INSERT INTO t1 VALUES (7,NULL,'');
--#
-- source: t/join_outer.test:2601
INSERT INTO t1 VALUES (8,NULL,'Z');
--#
-- source: t/join_outer.test:2602
INSERT INTO t1 VALUES (9,4,'g');
--#
-- source: t/join_outer.test:2603
INSERT INTO t1 VALUES (10,NULL,'if');
--#
-- source: t/join_outer.test:2604
INSERT INTO t1 VALUES (11,NULL,'j');
--#
-- source: t/join_outer.test:2605
INSERT INTO t1 VALUES (12,9,'');
--#
-- source: t/join_outer.test:2607
CREATE TABLE t2 (
  a INTEGER,
  b varchar(10),
  KEY key_b (b)
);
--#
-- source: t/join_outer.test:2613
INSERT INTO t2 VALUES (1,'j');
--#
-- source: t/join_outer.test:2614
INSERT INTO t2 VALUES (2,'o');
--#
-- source: t/join_outer.test:2616
INSERT INTO t2 VALUES (4,'really');
--#
-- source: t/join_outer.test:2621
SELECT t1.col_int as t1_ci, t1.a as t1_a, t1.b as t1_b, t2.a as t2_a, t2.b as t2_b, t3.col_int as t3_ci, t3.a as t3_a, t3.b as t3_b
  FROM t1
  LEFT JOIN ( t2 LEFT JOIN t1 AS t3 ON t2.a=t3.a )
    ON t1.b = t2.b;
--#
-- source: t/join_outer.test:2661
CREATE TABLE t1 (
  id INTEGER NOT NULL,
  b INTEGER,
  PRIMARY KEY (id)
);
--#
-- source: t/join_outer.test:2666
INSERT INTO t1 VALUES (17,NULL);
--#
-- source: t/join_outer.test:2667
INSERT INTO t1 VALUES (136,564);
--#
-- source: t/join_outer.test:2668
INSERT INTO t1 VALUES (137,NULL);
--#
-- source: t/join_outer.test:2670
CREATE TABLE t2 (
  id INTEGER NOT NULL,
  PRIMARY KEY (id)
);
--#
-- source: t/join_outer.test:2674
INSERT INTO t2 VALUES (564);
--#
-- source: t/join_outer.test:2677
SELECT * FROM t1 LEFT JOIN t2 ON t1.b = t2.id GROUP BY t1.id;
--#
-- source: t/join_outer.test:2683
CREATE TABLE t1 (x INTEGER);
--#
-- source: t/join_outer.test:2685
CREATE TABLE t2 (x INTEGER);
--#
-- source: t/join_outer.test:2687
WITH subq(x) AS (SELECT 1 AS x FROM t1 AS t1a, t1 AS t1b, t2 WHERE FALSE)
SELECT 1 FROM t1 LEFT JOIN subq ON t1.x = subq.x ORDER BY subq.x;
--#
-- source: t/join_outer.test:2696
CREATE TABLE t3 (f1 INT, f2 INT);
--#
-- source: t/join_outer.test:2697
INSERT INTO t1 VALUES(1, 10), (2, 20), (3, 30), (4, 40);
--#
-- source: t/join_outer.test:2698
INSERT INTO t2 VALUES(1, 10), (2, 20), (5, 30), (6, 40);
--#
-- source: t/join_outer.test:2699
INSERT INTO t3 VALUES(1, 20), (3, 30), (7, 40), (8, 50);
--#
-- source: t/join_outer.test:2704
EXPLAIN
SELECT t1.f1
FROM t1 JOIN t2 ON t1.f1 = t2.f2 AND 1=2;
--#
-- source: t/join_outer.test:2707
EXPLAIN
SELECT t1.f1
FROM t1 JOIN t2 ON t1.f1 = t2.f2
WHERE 1=2;
--#
-- source: t/join_outer.test:2711
EXPLAIN
SELECT t1.f1
FROM t1 JOIN t2 ON t1.f1 = t2.f2 AND 1=2 JOIN t3 ON t2.f1=t3.f1 AND 1=2;
--#
-- source: t/join_outer.test:2714
EXPLAIN
SELECT t1.f1
FROM t1 JOIN t2 ON t1.f1 = t2.f2 JOIN t3 ON t2.f1=t3.f1
WHERE 1=2;
--#
-- source: t/join_outer.test:2720
EXPLAIN
SELECT t1.f1,t2.f1
FROM t1 LEFT JOIN t2 ON t1.f1=t2.f1 AND t1.f2=t2.f2 AND 1=2;
--#
-- source: t/join_outer.test:2723
EXPLAIN
SELECT t1.f1,t2.f1
FROM t1 LEFT JOIN t2 ON t1.f1=t2.f1 AND t1.f2=t2.f2
WHERE 1=2;
--#
-- source: t/join_outer.test:2727
EXPLAIN
SELECT t1.f1,t2.f1
FROM t1 LEFT JOIN t2 ON t1.f1=t2.f1 AND 1=2 LEFT JOIN t3 ON t2.f1=t3.f1 AND 1=2;
--#
-- source: t/join_outer.test:2730
EXPLAIN
SELECT t1.f1,t2.f1
FROM t1 LEFT JOIN t2 ON t1.f1=t2.f1 AND 1=2 LEFT JOIN t3 ON t2.f1=t3.f1
WHERE 1=2;
--#
-- source: t/join_outer.test:2736
EXPLAIN
SELECT f1,f2
FROM t1 WHERE EXISTS (SELECT t2.f1,t2.f2 FROM t2 WHERE 1=2);
--#
-- source: t/join_outer.test:2739
EXPLAIN
SELECT f1,f2
FROM t1 WHERE NOT EXISTS (SELECT t2.f1,t2.f2 FROM t2 WHERE 1=2);
--#
-- source: t/join_outer.test:2744
EXPLAIN
SELECT t2.f1,t2.f2
FROM t1 RIGHT JOIN t2 ON t1.f1=t2.f1 AND 1=2;
--#
-- source: t/join_outer.test:2747
EXPLAIN
SELECT t2.f1,t2.f2
FROM t1 RIGHT JOIN t2 ON t1.f1=t2.f1 AND 1=2
WHERE t1.f1>NULL;
--#
-- source: t/join_outer.test:2752
EXPLAIN
SELECT t3.f1
FROM t1 JOIN t2 ON t1.f1=t2.f1 AND 1=2 LEFT JOIN t3 ON t1.f1=t3.f1 AND 1=2
WHERE 1=2;
--#
-- source: t/join_outer.test:2756
EXPLAIN
SELECT t3.f1
FROM t1 JOIN t2 ON t1.f1=t2.f1 LEFT JOIN t3 ON t1.f1=t3.f1 AND 1=2;
--#
-- source: t/join_outer.test:2759
EXPLAIN
SELECT t2.f1
FROM t1 RIGHT JOIN t2 ON t1.f1=t2.f1 AND 1=2 LEFT JOIN t3 ON t1.f1=t3.f1 AND 1=2;
--#
-- source: t/join_outer.test:2770
CREATE TABLE t1(c0 INT);
--#
-- source: t/join_outer.test:2776
SELECT *
FROM t0 LEFT JOIN t1 ON FALSE
     RIGHT JOIN t2 ON (t1.c0 IS NOT NULL) = (t2.c0 = 1000);
--#
-- source: t/join_outer.test:2786
CREATE TABLE t1 (
  id int NOT NULL,
  f1 int NOT NULL,
  f2 int NOT NULL,
  f3 int NOT NULL,
  f4 int NOT NULL,
  f5 int NOT NULL,
  PRIMARY KEY (id),
  KEY idx1 (f2,f3,f4,f5)
);
--#
-- source: t/join_outer.test:2797
INSERT INTO t1 VALUES (16, 25, 35, 45, 55, 65);
--#
-- source: t/join_outer.test:2798
INSERT INTO t1 VALUES (17, 29, 39, 49, 59, 69);
--#
-- source: t/join_outer.test:2799
INSERT INTO t1 VALUES (18, 23, 33, 43, 53, 63);
--#
-- source: t/join_outer.test:2800
INSERT INTO t1 VALUES (19, 27, 37, 47, 57, 67);
--#
-- source: t/join_outer.test:2802
CREATE TABLE t2 (
  id int NOT NULL,
  f1 int NOT NULL,
  f2 int NOT NULL,
  PRIMARY KEY (id),
  KEY idx2 (f1,f2)
);
--#
-- source: t/join_outer.test:2810
INSERT INTO t2 VALUES (36, 55, 65);
--#
-- source: t/join_outer.test:2811
INSERT INTO t2 VALUES (37, 59, 69);
--#
-- source: t/join_outer.test:2812
INSERT INTO t2 VALUES (38, 53, 63);
--#
-- source: t/join_outer.test:2813
INSERT INTO t2 VALUES (39, 57, 67);
--#
-- source: t/join_outer.test:2817
EXPLAIN
SELECT * FROM t2 USE INDEX(idx2) LEFT JOIN t1 USE INDEX(idx1) ON t1.f2=t2.f2 AND t1.f3 = 20 and t1.f4 > 10 and t1.f5>20;
--#
-- source: t/join_outer.test:2827
CREATE TABLE t1(a INT, b INT, c VARCHAR(100));
--#
-- source: t/join_outer.test:2828
CREATE TABLE t2(a INT, b INT, c VARCHAR(100));
--#
-- source: t/join_outer.test:2829
INSERT INTO t1 VALUES (1,1,'x'),(-1,-1,'y'),(NULL,0,'z');
--#
-- source: t/join_outer.test:2830
INSERT INTO t2 VALUES (1,10,'p'),(-5,20,'q'),(2,30,'r');
--#
-- source: t/join_outer.test:2841
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a AND t2.a > 0;
--#
-- source: t/join_outer.test:2853
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a AND t2.a;
--#
-- source: t/join_outer.test:2868
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a AND t1.a > 0;
--#
-- source: t/join_outer.test:2873
CREATE TABLE t3(a INT, b INT);
--#
-- source: t/join_outer.test:2874
INSERT INTO t3 VALUES (1,100),(-1,200);
--#
-- source: t/join_outer.test:2895
SELECT * FROM t1 LEFT JOIN t2
  ON t1.a = t2.a AND (t1.b = t2.b OR t2.c IS NULL);
--#
-- source: t/join_outer_bugs.test:16
CREATE TABLE digits (d TINYINT PRIMARY KEY);
--#
-- source: t/join_outer_bugs.test:17
INSERT INTO digits VALUES
  (0), (1), (2), (3), (4), (5), (6), (7), (8), (9);
--#
-- source: t/join_outer_bugs.test:20
CREATE TABLE seq_0_to_999 AS
SELECT ones.d + 10 * tens.d + 100 * hundreds.d AS n
FROM digits AS ones
CROSS JOIN digits AS tens
CROSS JOIN digits AS hundreds;
--#
-- source: t/join_outer_bugs.test:26
CREATE TABLE t2 (
  id INT NOT NULL,
  value VARCHAR(32) NOT NULL,
  PRIMARY KEY (id),
  KEY idx_value (value)
);
--#
-- source: t/join_outer_bugs.test:33
INSERT INTO t2
SELECT n + 1, CONCAT('name', LPAD(n + 1, 5, '0'))
FROM seq_0_to_999
WHERE n < 923
ORDER BY n;
--#
-- source: t/join_outer_bugs.test:39
CREATE TABLE t1 (
  id INT NOT NULL,
  status CHAR(2) NOT NULL,
  name VARCHAR(32) NOT NULL,
  sequence INT NOT NULL,
  PRIMARY KEY (id),
  KEY idx_name (name)
);
--#
-- source: t/join_outer_bugs.test:48
INSERT INTO t1
SELECT n + 1,
       CASE MOD(n, 4)
         WHEN 0 THEN 'NG'
         WHEN 1 THEN 'FA'
         WHEN 2 THEN 'IT'
         ELSE 'OK'
       END,
       CONCAT('name', LPAD(MOD(n, 923) + 1, 5, '0')),
       MOD(n * 7, 923) + 1
FROM (
  SELECT n FROM seq_0_to_999
  UNION ALL
  SELECT n + 1000 FROM seq_0_to_999 WHERE n < 285
) AS generated_rows
ORDER BY n;
--#
-- source: t/join_outer_bugs.test:65
INSERT INTO t1 VALUES (2000, 'NG', 'not-in-t2', 2000);
--#
-- source: t/join_outer_bugs.test:70
SELECT COUNT(0)
FROM t1
JOIN t2
  ON t2.value = t1.name
  OR t2.id = t1.sequence
WHERE t1.status IN ('NG', 'FA', 'IT');
--#
-- source: t/join_outer_bugs.test:83
SELECT COUNT(0)
FROM t1
LEFT JOIN t2
  ON t2.value = t1.name
  OR t2.id = t1.sequence
WHERE t1.status IN ('NG', 'FA', 'IT');
--#
-- source: t/join_outer_bugs.test:94
SELECT SUM(t2.id IS NULL) AS unmatched_rows
FROM t1
LEFT JOIN t2
  ON t2.value = t1.name
  OR t2.id = t1.sequence
WHERE t1.status IN ('NG', 'FA', 'IT');
--#
-- source: t/join_outer_bugs.test:114
DROP TABLE t1, t2, seq_0_to_999, digits;
--#
-- source: t/join_outer_innodb.test:10
CREATE TABLE t1 (id int(11) NOT NULL PRIMARY KEY, name varchar(20),
                 INDEX (name)) charset utf8mb4 ENGINE=InnoDB;
--#
-- source: t/join_outer_innodb.test:12
CREATE TABLE t2 (id int(11) NOT NULL PRIMARY KEY, fkey int(11),
                 FOREIGN KEY (fkey) REFERENCES t2(id)) ENGINE=InnoDB;
--#
-- source: t/join_outer_innodb.test:22
EXPLAIN
SELECT COUNT(*) FROM t2 LEFT JOIN t1 ON t2.fkey = t1.id 
  WHERE t1.name LIKE 'A%';
--#
-- source: t/join_outer_innodb.test:26
EXPLAIN
SELECT COUNT(*) FROM t2 LEFT JOIN t1 ON t2.fkey = t1.id 
  WHERE t1.name LIKE 'A%' OR FALSE;
--#
-- source: t/join_outer_innodb.test:37
CREATE TABLE t1 (
  col_int INT,
  col_int_key INT,
  pk INT NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
) ENGINE=InnoDB;
--#
-- source: t/join_outer_innodb.test:45
INSERT INTO t1 VALUES (NULL,1,1), (6,2,2), (5,3,3), (NULL,4,4);
--#
-- source: t/join_outer_innodb.test:46
INSERT INTO t1 VALUES (1,NULL,6), (8,5,7), (NULL,8,8), (8,NULL,5);
--#
-- source: t/join_outer_innodb.test:52
CREATE TABLE t2 (
  pk INT PRIMARY KEY
) ENGINE=InnoDB;
--#
-- source: t/join_outer_innodb.test:57
SELECT t1.pk
FROM t2 LEFT JOIN t1 ON t2.pk = t1.col_int
WHERE t1.col_int_key BETWEEN 5 AND 6 
      AND t1.pk IS NULL OR t1.pk IN (5)
ORDER BY pk;
--#
-- source: t/join_outer_innodb.test:77
CREATE  TABLE t1 (c1 INT, c2 INT, c3 INT, PRIMARY KEY (c1,c2) );
--#
-- source: t/join_outer_innodb.test:78
CREATE  TABLE t2 (c1 INT, c2 INT, c3 INT, PRIMARY KEY (c1), KEY (c2));
--#
-- source: t/join_outer_innodb.test:79
INSERT INTO t1 VALUES (1,2,3),(2,3,4),(3,4,5);
--#
-- source: t/join_outer_innodb.test:84
SELECT * FROM t1 LEFT JOIN t2 ON t1.c2=t2.c2 AND t2.c1=1 FOR UPDATE;
--#
-- source: t/join_outer_innodb.test:85
UPDATE t1 LEFT JOIN t2 ON t1.c1 = t2.c2 AND t2.c1 = 3 SET t1.c3 = RAND()*10;
--#
-- source: t/key.test:14
CREATE TABLE t1 (
  ID CHAR(32) NOT NULL,
  name CHAR(32) NOT NULL,
  value CHAR(255),
  INDEX indexIDname (ID(8),name(8))
) ;
--#
-- source: t/key.test:21
INSERT INTO t1 VALUES
('keyword','indexdir','/export/home/local/www/database/indexes/keyword');
--#
-- source: t/key.test:23
INSERT INTO t1 VALUES ('keyword','urlprefix','text/ /text');
--#
-- source: t/key.test:24
INSERT INTO t1 VALUES ('keyword','urlmap','/text/ /');
--#
-- source: t/key.test:25
INSERT INTO t1 VALUES ('keyword','attr','personal employee company');
--#
-- source: t/key.test:26
INSERT INTO t1 VALUES
('emailgids','indexdir','/export/home/local/www/database/indexes/emailgids');
--#
-- source: t/key.test:28
INSERT INTO t1 VALUES ('emailgids','urlprefix','text/ /text');
--#
-- source: t/key.test:29
INSERT INTO t1 VALUES ('emailgids','urlmap','/text/ /');
--#
-- source: t/key.test:30
INSERT INTO t1 VALUES ('emailgids','attr','personal employee company');
--#
-- source: t/key.test:32
SELECT value FROM t1 WHERE ID='emailgids' AND name='attr';
--#
-- source: t/key.test:40
CREATE TABLE t1 (
  price int(5) DEFAULT '0' NOT NULL,
  area varchar(40) DEFAULT '' NOT NULL,
  type varchar(40) DEFAULT '' NOT NULL,
  transityes enum('Y','N') DEFAULT 'Y' NOT NULL,
  shopsyes enum('Y','N') DEFAULT 'Y' NOT NULL,
  schoolsyes enum('Y','N') DEFAULT 'Y' NOT NULL,
  petsyes enum('Y','N') DEFAULT 'Y' NOT NULL,
  KEY price (price,area,type,transityes,shopsyes,schoolsyes,petsyes)
);
--#
-- source: t/key.test:51
INSERT INTO t1 VALUES (900,'Vancouver','Shared/Roomate','N','N','N','N');
--#
-- source: t/key.test:53
INSERT IGNORE INTO t1 VALUES (900,'Vancouver','Shared/Roomate','','','','');
--#
-- source: t/key.test:54
INSERT INTO t1 VALUES (900,'Vancouver','Shared/Roomate','Y','Y','Y','Y');
--#
-- source: t/key.test:60
SELECT * FROM t1 WHERE area='Vancouver' and transityes='y' and schoolsyes='y' and ( ((type='1 Bedroom' or type='Studio/Bach') and (price<=500)) or ((type='2 Bedroom') and (price<=550)) or ((type='Shared/Roomate') and (price<=300)) or ((type='Room and Board') and (price<=500)) ) and price <= 400;
--#
-- source: t/key.test:68
CREATE TABLE t1 (program enum('signup','unique','sliding') not null,  type enum('basic','sliding','signup'),  sites set('mt'),  PRIMARY KEY (program));
--#
-- source: t/key.test:77
CREATE TABLE t1 (
  name varchar(50) DEFAULT '' NOT NULL,
  author varchar(50) DEFAULT '' NOT NULL,
  category decimal(10,0) DEFAULT '0' NOT NULL,
  email varchar(50),
  password varchar(50),
  proxy varchar(50),
  bitmap varchar(20),
  msg varchar(255),
  urlscol varchar(127),
  urlhttp varchar(127),
  timeout decimal(10,0),
  nbcnx decimal(10,0),
  creation decimal(10,0),
  livinguntil decimal(10,0),
  lang decimal(10,0),
  type decimal(10,0),
  subcat decimal(10,0),
  subtype decimal(10,0),
  reg char(1),
  scs varchar(255),
  capacity decimal(10,0),
  userISP varchar(50),
  CCident varchar(50) DEFAULT '' NOT NULL,
  PRIMARY KEY (name,author,category)
);
--#
-- source: t/key.test:103
INSERT INTO t1 VALUES
('patnom','patauteur',0,'p.favre@cryo-networks.fr',NULL,NULL,'#p2sndnq6ae5g1u6t','essai salut','scol://195.242.78.119:patauteur.patnom',NULL,NULL,NULL,950036174,-882087474,NULL,3,0,3,'1','Pub/patnom/futur_divers.scs',NULL,'pat','CC1');
--#
-- source: t/key.test:105
INSERT INTO t1 VALUES
('LeNomDeMonSite','Marc',0,'m.barilley@cryo-networks.fr',NULL,NULL,NULL,NULL,'scol://195.242.78.119:Marc.LeNomDeMonSite',NULL,NULL,NULL,950560434,-881563214,NULL,3,0,3,'1','Pub/LeNomDeMonSite/domus_hibere.scs',NULL,'Marq','CC1');
--#
-- source: t/key.test:107
select * from t1 where name='patnom' and author='patauteur' and category=0;
--#
-- source: t/key.test:114
create table t1
(
  name_id int not null auto_increment,
  name blob,
  INDEX name_idx (name(5)),
  primary key (name_id)
);
--#
-- source: t/key.test:122
INSERT t1 VALUES(NULL,'/');
--#
-- source: t/key.test:123
INSERT t1 VALUES(NULL,'[T,U]_axpby');
--#
-- source: t/key.test:124
SELECT * FROM t1 WHERE name='[T,U]_axpy';
--#
-- source: t/key.test:125
SELECT * FROM t1 WHERE name='[T,U]_axpby';
--#
-- source: t/key.test:126
create table t2
(
  name_id int not null auto_increment,
  name char(255) binary,
  INDEX name_idx (name(5)),
  primary key (name_id)
);
--#
-- source: t/key.test:133
INSERT t2 select * from t1;
--#
-- source: t/key.test:134
SELECT * FROM t2 WHERE name='[T,U]_axpy';
--#
-- source: t/key.test:135
SELECT * FROM t2 WHERE name='[T,U]_axpby';
--#
-- source: t/key.test:137
CREATE TABLE t3 SELECT * FROM t2 WHERE name='[T,U]_axpby';
--#
-- source: t/key.test:146
create table t1
(
   SEQNO                         numeric(12 ) not null,
   MOTYPEID                 numeric(12 ) not null,
   MOINSTANCEID     numeric(12 ) not null,
   ATTRID                       numeric(12 ) not null,
   VALUE                         varchar(120) not null,
   primary key (SEQNO, MOTYPEID, MOINSTANCEID, ATTRID, VALUE )
);
--#
-- source: t/key.test:155
INSERT INTO t1 VALUES (1, 1, 1, 1, 'a');
--#
-- source: t/key.test:156
INSERT INTO t1 VALUES (1, 1, 1, 1, 'b');
--#
-- source: t/key.test:165
create table t1 (a int not null unique, b int unique, c int, d int not null primary key, key(c), e int not null unique);
--#
-- source: t/key.test:174
create table t1 (i int, a char(200), b text, unique (a), unique (b(300))) charset utf8mb3 row_format=dynamic engine=innodb;
--#
-- source: t/key.test:175
insert ignore t1 values (1, repeat('a',210), repeat('b', 310));
--#
-- source: t/key.test:176
insert ignore t1 values (2, repeat(0xD0B1,215), repeat(0xD0B1, 310));
--#
-- source: t/key.test:177
select i, length(a), length(b), char_length(a), char_length(b) from t1;
--#
-- source: t/key.test:178
select i from t1 where a=repeat(_utf8mb3 'a',200);
--#
-- source: t/key.test:180
select i from t1 where b=repeat(_utf8mb3 'b',310);
--#
-- source: t/key.test:187
CREATE TABLE t1 (numeropost mediumint(8) unsigned NOT NULL default '0', numreponse int(10) unsigned NOT NULL auto_increment, PRIMARY KEY (numeropost,numreponse), UNIQUE KEY numreponse (numreponse));
--#
-- source: t/key.test:188
INSERT INTO t1 (numeropost,numreponse) VALUES ('1','1'),('1','2'),('2','3'),('2','4');
--#
-- source: t/key.test:189
SELECT numeropost FROM t1 WHERE numreponse='1';
--#
-- source: t/key.test:190
EXPLAIN SELECT numeropost FROM t1 WHERE numreponse='1';
--#
-- source: t/key.test:205
create table t1 (c char(10), index (c(0)));
--#
-- source: t/key.test:212
create table t1 (c char(10), index (c,c));
--#
-- source: t/key.test:214
create table t1 (c1 char(10), c2 char(10), index (c1,c2,c1));
--#
-- source: t/key.test:216
create table t1 (c1 char(10), c2 char(10), index (c1,c1,c2));
--#
-- source: t/key.test:218
create table t1 (c1 char(10), c2 char(10), index (c2,c1,c1));
--#
-- source: t/key.test:219
create table t1 (c1 char(10), c2 char(10));
--#
-- source: t/key.test:233
create table t1 (
 i1 INT NOT NULL,
 i2 INT NOT NULL,
 UNIQUE i1idx (i1),
 UNIQUE i2idx (i2)) charset utf8mb4;
--#
-- source: t/key.test:247
create table t1 (a varchar(10), b varchar(10), key(a(10),b(10))) charset utf8mb4;
--#
-- source: t/key.test:258
create table t1 (a int not null primary key, b varchar(20) not null unique);
--#
-- source: t/key.test:261
create table t1 (a int not null primary key, b int not null unique);
--#
-- source: t/key.test:264
create table t1 (a int not null primary key, b varchar(20) not null, unique (b(10)));
--#
-- source: t/key.test:267
create table t1 (a int not null primary key, b varchar(20) not null, c varchar(20) not null, unique(b(10),c(10)));
--#
-- source: t/key.test:279
create table t1 (
    c1 int,
    c2 char(12),
    c3 varchar(123),
    c4 timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    index (c1),
    index i1 (c1),
    index i2 (c2),
    index i3 (c3),
    unique i4 (c4),
    index i5 (c1, c2, c3, c4),
    primary key (c2, c3),
    index (c2, c4)) charset utf8mb4;
--#
-- source: t/key.test:321
insert into t1 values(1, 'a', 'a', NOW()), (1, 'b', 'b', NOW());
--#
-- source: t/key.test:332
CREATE TABLE t1 (
  a INTEGER auto_increment PRIMARY KEY,
  b INTEGER NOT NULL,
  c INTEGER NOT NULL,
  d CHAR(64)
);
--#
-- source: t/key.test:339
CREATE TABLE t2 (
  a INTEGER auto_increment PRIMARY KEY,
  b INTEGER NOT NULL,
  c SMALLINT NOT NULL,
  d DATETIME NOT NULL,
  e SMALLINT NOT NULL,
  f INTEGER NOT NULL,
  g INTEGER NOT NULL,  
  h SMALLINT NOT NULL,
  i INTEGER NOT NULL,
  j INTEGER NOT NULL,
  UNIQUE INDEX (b),
  INDEX (b, d, e, f, g, h, i, j, c),
  INDEX (c)
);
--#
-- source: t/key.test:355
INSERT INTO t2 VALUES 
  (NULL, 1, 254, '1000-01-01 00:00:00', 257, 0, 0, 0, 0, 0),
  (NULL, 2, 1, '2004-11-30 12:00:00', 1, 0, 0, 0, 0, 0),
  (NULL, 3, 1, '2004-11-30 12:00:00', 1, 0, 0, 2, -21600, 0),
  (NULL, 4, 1, '2004-11-30 12:00:00', 1, 0, 0, 2, -10800, 0),
  (NULL, 5, 1, '2004-11-30 12:00:00', 1, 0, 0, 5, -10800, 0),
  (NULL, 6, 1, '2004-11-30 12:00:00', 102, 0, 0, 0, 0, 0),
  (NULL, 7, 1, '2004-11-30 12:00:00', 105, 2, 0, 0, 0, 0),
  (NULL, 8, 1, '2004-11-30 12:00:00', 105, 10, 0, 0, 0, 0);
--#
-- source: t/key.test:365
INSERT INTO t1 (b, c, d) VALUES
  (3388000, -553000, NULL),
  (3388000, -553000, NULL);
--#
-- source: t/key.test:382
create table t1(a int not null, key aa(a), 
                b char(10) not null, unique key bb(b(1)), 
                c char(4) not null, unique key cc(c)) charset utf8mb4;
--#
-- source: t/key.test:388
create table t1(a int not null, key aa(a), 
                b char(10) not null, unique key bb(b(1)),
                c char(4) not null) charset utf8mb4;
--#
-- source: t/key.test:408
CREATE TABLE t1 (a INT PRIMARY KEY AUTO_INCREMENT);
--#
-- source: t/key.test:412
SELECT 1 AS c1
FROM t1
ORDER BY (
  SELECT 1 AS c2
  FROM t1
  GROUP BY GREATEST(LAST_INSERT_ID(), t1.a)
  ORDER BY GREATEST(LAST_INSERT_ID(), t1.a)
  LIMIT 1);
--#
-- source: t/key.test:432
create table ti (k int, index (k)) charset utf8mb4 engine=innodb;
--#
-- source: t/key.test:433
create table th (k int, index (k)) charset utf8mb4 engine=heap;
--#
-- source: t/key.test:442
select table_name, index_type from information_schema.statistics
  where table_schema = 'test' and table_name like 't%' order by table_name;
--#
-- source: t/key.test:451
select table_name, index_type from information_schema.statistics
  where table_schema = 'test' and table_name like 't%' and index_name = 'l'
  order by table_name;
--#
-- source: t/key.test:460
create table ti (pk int primary key, p point not null SRID 0, spatial index (p))
charset utf8mb4 engine=innodb;
--#
-- source: t/key.test:463
create table th (pk int primary key, p point not null, spatial index (p))
charset utf8mb4 engine=heap;
--#
-- source: t/key.test:473
select table_name, index_type from information_schema.statistics
  where table_schema = 'test' and table_name like 't%' and index_name = 'p'
  order by table_name;
--#
-- source: t/key.test:481
select table_name, index_type from information_schema.statistics
  where table_schema = 'test' and table_name like 't%' and index_name = 'q'
  order by table_name;
--#
-- source: t/key.test:488
create table ti (pk int primary key, v varchar(255), fulltext index (v))
charset utf8mb4 engine=innodb;
--#
-- source: t/key.test:491
create table th (pk int primary key, v varchar(255), fulltext index (v))
charset utf8mb4 engine=heap;
--#
-- source: t/key.test:494
select table_name, index_type from information_schema.statistics
  where table_schema = 'test' and table_name like 't%' and index_name = 'v'
  order by table_name;
--#
-- source: t/key.test:502
select table_name, index_type from information_schema.statistics
  where table_schema = 'test' and table_name like 't%' and index_name = 'w'
  order by table_name;
--#
-- source: t/key.test:511
create table ti (k int, index using btree (k)) charset utf8mb4 engine=innodb;
--#
-- source: t/key.test:512
create table th (k int, index using btree (k)) charset utf8mb4 engine=heap;
--#
-- source: t/key.test:544
create table ti (k int, index using hash (k)) charset utf8mb4 engine=innodb;
--#
-- source: t/key.test:569
create table t1 (k int, index (k)) charset utf8mb4 engine=innodb;
--#
-- source: t/key.test:571
select table_name, index_type from information_schema.statistics
  where table_schema = 'test' and table_name like 't%' and index_name = 'k'
  order by table_name;
--#
-- source: t/key.test:587
create table t1 (k int, index using btree (k)) charset utf8mb4 engine=innodb;
--#
-- source: t/key.test:606
create table t1 (k int, index using hash (k)) charset utf8mb4 engine=heap;
--#
-- source: t/key.test:627
create table t1 (k int, index using btree (k), index using hash (k)) engine=heap;
--#
-- source: t/key.test:629
create table t1 (k int, index (k), index using hash (k)) engine=heap;
--#
-- source: t/key.test:631
create table t1 (k int, index using btree (k), index (k)) engine=innodb;
--#
-- source: t/key.test:633
create table t1 (k int, index using btree (k), index using hash (k)) engine=innodb;
--#
-- source: t/key.test:640
CREATE TABLE `mytable` (   `id` INT(10) UNSIGNED NOT NULL DEFAULT '0',   `somefield` VARCHAR(1000) NOT NULL DEFAULT '',
PRIMARY KEY (`id`,`somefield`) )
DEFAULT CHARSET=UTF8MB3;
--#
-- source: t/key.test:652
create table t1 (b text not null, unique key(b(8)));
--#
-- source: t/key.test:664
CREATE TABLE t2 (
  a INTEGER,
  KEY idx (a)
);
--#
-- source: t/key.test:673
SELECT * FROM t1 LEFT JOIN t2 ON t1.a = t2.a
  WHERE ( SELECT 1 FROM t1 ) IS NULL OR t2.a = 2;
--#
-- source: t/key.test:685
CREATE TABLE t (x VARCHAR(1), KEY (x));
--#
-- source: t/key.test:687
INSERT INTO t SELECT 'x' FROM t;
--#
-- source: t/key_cache.test:17
SELECT @@key_buffer_size, @@small.key_buffer_size;
--#
-- source: t/key_cache.test:33
SELECT @@key_buffer_size;
--#
-- source: t/key_cache.test:34
SELECT @@global.key_buffer_size;
--#
-- source: t/key_cache.test:35
SELECT @@global.default.key_buffer_size;
--#
-- source: t/key_cache.test:36
SELECT @@global.default.`key_buffer_size`;
--#
-- source: t/key_cache.test:37
SELECT @@global.`default`.`key_buffer_size`;
--#
-- source: t/key_cache.test:38
SELECT @@`default`.key_buffer_size;
--#
-- source: t/key_cache.test:40
SELECT @@small.key_buffer_size;
--#
-- source: t/key_cache.test:41
SELECT @@medium.key_buffer_size;
--#
-- source: t/key_cache.test:52
SELECT @@skr.default_storage_engine="test";
--#
-- source: t/key_cache.test:54
select @@keycache1.key_cache_block_size;
--#
-- source: t/key_cache.test:55
select @@keycache1.key_buffer_size;
--#
-- source: t/key_cache.test:63
select @@keycache2.key_buffer_size;
--#
-- source: t/key_cache.test:64
select @@keycache2.key_cache_block_size;
--#
-- source: t/key_cache.test:68
select @@key_buffer_size;
--#
-- source: t/key_cache.test:69
select @@key_cache_block_size;
--#
-- source: t/key_cache.test:73
create table t1 (p int primary key, a char(10)) delay_key_write=1;
--#
-- source: t/key_cache.test:74
create table t2 (p int primary key, i int, a char(10), key k1(i), key k2(a));
--#
-- source: t/key_cache.test:84
insert into t1 values (1, 'qqqq'), (11, 'yyyy');
--#
-- source: t/key_cache.test:85
insert into t2 values (1, 1, 'qqqq'), (2, 1, 'pppp'),
                      (3, 1, 'yyyy'), (4, 3, 'zzzz');
--#
-- source: t/key_cache.test:90
update t1 set p=2 where p=1;
--#
-- source: t/key_cache.test:91
update t2 set i=2 where i=1;
--#
-- source: t/key_cache.test:99
explain select p from t1;
--#
-- source: t/key_cache.test:100
select p from t1;
--#
-- source: t/key_cache.test:101
explain select i from t2;
--#
-- source: t/key_cache.test:102
select i from t2;
--#
-- source: t/key_cache.test:103
explain select count(*) from t1, t2 where t1.p = t2.i;
--#
-- source: t/key_cache.test:104
select count(*) from t1, t2 where t1.p = t2.i;
--#
-- source: t/key_cache.test:107
update t2 set p=p+1000, i=2 where a='qqqq';
--#
-- source: t/key_cache.test:109
insert into t2 values (2000, 3, 'yyyy');
--#
-- source: t/key_cache.test:111
update t2 set p=3000 where a='zzzz';
--#
-- source: t/key_cache.test:114
explain select p from t2;
--#
-- source: t/key_cache.test:116
select p from t2;
--#
-- source: t/key_cache.test:122
explain select a from t2;
--#
-- source: t/key_cache.test:124
select a from t2;
--#
-- source: t/key_cache.test:139
update t2 set p=4000 where a='zzzz';
--#
-- source: t/key_cache.test:140
update t1 set p=p+1;
--#
-- source: t/key_cache.test:175
insert t1 values (1),(2),(3),(4),(5),(6),(7),(8);
--#
-- source: t/key_cache.test:187
create table t1 (mytext text, FULLTEXT (mytext));
--#
-- source: t/key_cache.test:188
insert t1 values ('aaabbb');
--#
-- source: t/key_cache.test:202
CREATE TABLE t1(a int NOT NULL AUTO_INCREMENT PRIMARY KEY);
--#
-- source: t/key_cache.test:206
SELECT @@key_cache_block_size;
--#
-- source: t/key_cache.test:210
CREATE TABLE t1(a int NOT NULL AUTO_INCREMENT PRIMARY KEY, b int);
--#
-- source: t/key_cache.test:211
CREATE TABLE t2(a int NOT NULL AUTO_INCREMENT PRIMARY KEY, b int);
--#
-- source: t/key_cache.test:213
INSERT INTO t1 VALUES (1,0);
--#
-- source: t/key_cache.test:214
INSERT INTO t2(b) SELECT b FROM t1;
--#
-- source: t/key_cache.test:215
INSERT INTO t1(b) SELECT b FROM t2;
--#
-- source: t/key_cache.test:245
select @@global.key_buffer_size;
--#
-- source: t/key_cache.test:252
CREATE TABLE t1 (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  c1 CHAR(83),
  c2 CHAR(83),
  c3 CHAR(83),
  KEY(c1, c2, c3)
  ) ENGINE= MyISAM DEFAULT CHARSET utf8mb4;
--#
-- source: t/key_cache.test:259
INSERT INTO t1 (c1, c2, c3) VALUES
  ('a', 'b', 'c'), ('b', 'c', 'd'), ('c', 'd', 'e'), ('d', 'e', 'f'),
  ('e', 'f', 'g'), ('f', 'g', 'h'), ('g', 'h', 'i'), ('h', 'i', 'j'),
  ('i', 'j', 'k'), ('j', 'k', 'l'), ('k', 'l', 'm'), ('l', 'm', 'n'),
  ('m', 'n', 'o'), ('n', 'o', 'p'), ('o', 'p', 'q'), ('p', 'q', 'r'),
  ('q', 'r', 's'), ('r', 's', 't'), ('s', 't', 'u'), ('t', 'u', 'v'),
  ('u', 'v', 'w'), ('v', 'w', 'x'), ('w', 'x', 'y'), ('x', 'y', 'z');
--#
-- source: t/key_cache.test:266
INSERT INTO t1 (c1, c2, c3) SELECT c1, c2, c3 from t1;
--#
-- source: t/key_cache.test:282
CREATE TABLE t1 (a INT, b INTEGER NOT NULL, KEY (b) ) ENGINE = MYISAM;
--#
-- source: t/key_diff.test:8
CREATE TABLE t1 (
  a char(5) NOT NULL,
  b char(4) NOT NULL,
  KEY (a),
  KEY (b)
) charset utf8mb4;
--#
-- source: t/key_diff.test:15
INSERT INTO t1 VALUES ('A','B'),('b','A'),('C','c'),('D','E'),('a','a');
--#
-- source: t/key_diff.test:18
select * from t1,t1 as t2;
--#
-- source: t/key_diff.test:20
explain select t1.*,t2.* from t1,t1 as t2 where t1.A=t2.B;
--#
-- source: t/key_myisam.test:11
CREATE TABLE t1 (
  a tinytext NOT NULL,
  b tinyint(3) unsigned NOT NULL default '0',
  PRIMARY KEY (a(32),b)
) ENGINE=MyISAM;
--#
-- source: t/key_myisam.test:16
INSERT INTO t1 VALUES ('a',1),('a',2);
--#
-- source: t/key_myisam.test:17
SELECT * FROM t1 WHERE a='a' AND b=2;
--#
-- source: t/key_myisam.test:18
SELECT * FROM t1 WHERE a='a' AND b in (2);
--#
-- source: t/key_myisam.test:19
SELECT * FROM t1 WHERE a='a' AND b in (1,2);
--#
-- source: t/key_myisam.test:26
CREATE TABLE t1 (c CHAR(10) NOT NULL,i INT NOT NULL AUTO_INCREMENT,
UNIQUE (c,i)) ENGINE=MYISAM;
--#
-- source: t/key_myisam.test:28
INSERT IGNORE INTO t1 (c) VALUES (NULL),(NULL);
--#
-- source: t/key_myisam.test:30
INSERT INTO t1 (c) VALUES ('a'),('a');
--#
-- source: t/key_myisam.test:33
CREATE TABLE t1 (c CHAR(10) NULL, i INT NOT NULL AUTO_INCREMENT,
UNIQUE (c,i)) ENGINE=MYISAM;
--#
-- source: t/key_myisam.test:35
INSERT INTO t1 (c) VALUES (NULL),(NULL);
--#
-- source: t/key_myisam.test:45
CREATE TABLE t1 (id int unsigned auto_increment, name char(50), primary key (id)) engine=myisam;
--#
-- source: t/key_myisam.test:46
insert into t1 (name) values ('a'), ('b'),('c'),('d'),('e'),('f'),('g');
--#
-- source: t/key_myisam.test:47
explain select 1 from t1 where id =2;
--#
-- source: t/key_myisam.test:48
explain select 1 from t1 where id =2 or id=3;
--#
-- source: t/key_myisam.test:49
explain select name from t1 where id =2;
--#
-- source: t/key_myisam.test:58
create table t1 (c varchar(30), t text, unique (c(2)), unique (t(3))) charset utf8mb3 engine=myisam;
--#
-- source: t/key_myisam.test:60
insert t1 values ('cccc', 'tttt'),
  (0xD0B1212223D0B1D0B1D0B1D0B1D0B1, 0xD0B1D0B1212223D0B1D0B1D0B1D0B1),
  (0xD0B1222123D0B1D0B1D0B1D0B1D0B1, 0xD0B1D0B1222123D0B1D0B1D0B1D0B1);
--#
-- source: t/key_myisam.test:64
insert t1 (c) values ('cc22');
--#
-- source: t/key_myisam.test:66
insert t1 (t) values ('ttt22');
--#
-- source: t/key_myisam.test:68
insert t1 (c) values (0xD0B1212322D0B1D0B1D0B1D0B1D0B1);
--#
-- source: t/key_myisam.test:70
insert t1 (t) values (0xD0B1D0B1212322D0B1D0B1D0B1D0B1);
--#
-- source: t/key_myisam.test:71
select c from t1 where c='cccc';
--#
-- source: t/key_myisam.test:72
select t from t1 where t='tttt';
--#
-- source: t/key_myisam.test:73
select c from t1 where c=0xD0B1212223D0B1D0B1D0B1D0B1D0B1;
--#
-- source: t/key_myisam.test:74
select t from t1 where t=0xD0B1D0B1212223D0B1D0B1D0B1D0B1;
--#
-- source: t/key_myisam.test:81
CREATE TABLE t1 (
  c1 int,
  c2 varbinary(240),
  UNIQUE KEY (c1),
  KEY (c2)
) ENGINE=MyISAM;
--#
-- source: t/key_myisam.test:87
INSERT INTO t1 VALUES (1,'\Z\Z\Z\Z');
--#
-- source: t/key_myisam.test:88
INSERT INTO t1 VALUES (2,'\Z\Z\Z\Z\Z\Z');
--#
-- source: t/key_myisam.test:89
INSERT INTO t1 VALUES (3,'\Z\Z\Z\Z');
--#
-- source: t/key_myisam.test:90
select c1 from t1 where c2='\Z\Z\Z\Z';
--#
-- source: t/key_myisam.test:91
DELETE FROM t1 WHERE (c1 = 1);
--#
-- source: t/key_myisam.test:94
DELETE FROM t1 WHERE (c1 = 3);
--#
-- source: t/key_myisam.test:102
insert into t1 values(1,"aaaa"),(2,"aaab"),(3,"aaac"),(4,"aaccc");
--#
-- source: t/key_myisam.test:103
delete from t1 where c1=3;
--#
-- source: t/key_myisam.test:104
delete from t1 where c1=1;
--#
-- source: t/key_myisam.test:105
delete from t1 where c1=4;
--#
-- source: t/key_myisam.test:114
create table t1 (
  c1 int,
  c2 varchar(20) not null,
  primary key (c1),
  key (c2(10))
) engine=myisam;
--#
-- source: t/key_myisam.test:120
insert into t1 values (1,'');
--#
-- source: t/key_myisam.test:121
insert into t1 values (2,' \t\tTest String');
--#
-- source: t/key_myisam.test:122
insert into t1 values (3,' \n\tTest String');
--#
-- source: t/key_myisam.test:123
update t1 set c2 = 'New Test String' where c1 = 1;
--#
-- source: t/key_myisam.test:131
CREATE TABLE t1( a TINYINT, KEY(a) ) ENGINE=MyISAM;
--#
-- source: t/key_myisam.test:132
INSERT INTO t1 VALUES( 1 );
--#
-- source: t/key_myisam.test:134
EXPLAIN SELECT MAX(a) FROM t1 FORCE INDEX(a);
--#
-- source: t/key_myisam.test:142
CREATE TABLE t1 (a INT, b INT, INDEX (a,b)) engine=myisam;
--#
-- source: t/key_myisam.test:150
SELECT 1 as RES FROM t1 AS t1_outer WHERE
  (SELECT max(b) FROM t1 GROUP BY a HAVING a < 2) > 12;
--#
-- source: t/key_myisam.test:161
CREATE TABLE t1( a INT, b INT, KEY( a ) ) engine=myisam;
--#
-- source: t/key_myisam.test:162
INSERT INTO t1 values (1, 2), (1, 3), (2, 3), (2, 4), (3, 4), (3, 5);
--#
-- source: t/key_myisam.test:164
EXPLAIN SELECT a, SUM( b ) FROM t1 GROUP BY a;
--#
-- source: t/key_myisam.test:168
EXPLAIN SELECT a, SUM( b ) FROM t1 USE INDEX( a ) GROUP BY a;
--#
-- source: t/key_myisam.test:172
EXPLAIN SELECT a, SUM( b ) FROM t1 FORCE INDEX( a ) GROUP BY a;
--#
-- source: t/key_myisam.test:187
create table tm (k int, index (k)) charset utf8mb4 engine=myisam;
--#
-- source: t/key_myisam.test:195
select table_name, index_type from information_schema.statistics
  where table_schema = 'test' and table_name ='tm' order by table_name;
--#
-- source: t/key_myisam.test:202
select table_name, index_type from information_schema.statistics
  where table_schema = 'test' and table_name = 'tm' and index_name = 'l'
  order by table_name;
--#
-- source: t/key_myisam.test:211
create table tm (pk int primary key, p point not null SRID 0, spatial index (p))
charset utf8mb4 engine=myisam;
--#
-- source: t/key_myisam.test:221
select table_name, index_type from information_schema.statistics
  where table_schema = 'test' and table_name = 'tm' and index_name = 'p'
  order by table_name;
--#
-- source: t/key_myisam.test:228
select table_name, index_type from information_schema.statistics
  where table_schema = 'test' and table_name = 'tm' and index_name = 'q'
  order by table_name;
--#
-- source: t/key_myisam.test:235
create table tm (pk int primary key, v varchar(255), fulltext index (v))
charset utf8mb4 engine=myisam;
--#
-- source: t/key_myisam.test:238
select table_name, index_type from information_schema.statistics
  where table_schema = 'test' and table_name = 'tm' and index_name = 'v'
  order by table_name;
--#
-- source: t/key_myisam.test:246
select table_name, index_type from information_schema.statistics
  where table_schema = 'test' and table_name = 'tm' and index_name = 'w'
  order by table_name;
--#
-- source: t/key_myisam.test:255
create table tm (k int, index using btree (k)) charset utf8mb4 engine=myisam;
--#
-- source: t/key_myisam.test:263
select table_name, index_type from information_schema.statistics
  where table_schema = 'test' and table_name = 'tm' order by table_name;
--#
-- source: t/key_myisam.test:282
create table t1 (k int, index (k)) charset utf8mb4 engine=myisam;
--#
-- source: t/key_myisam.test:292
create table t1 (k int, index (k)) charset utf8mb4 engine=heap;
--#
-- source: t/key_primary.test:9
create table t1 (t1 char(3) primary key) charset utf8mb4;
--#
-- source: t/key_primary.test:10
insert into t1 values("ABC");
--#
-- source: t/key_primary.test:11
insert into t1 values("ABA");
--#
-- source: t/key_primary.test:12
insert into t1 values("AB%");
--#
-- source: t/key_primary.test:13
select * from t1 where t1="ABC";
--#
-- source: t/key_primary.test:14
select * from t1 where t1="ABCD";
--#
-- source: t/key_primary.test:15
select * from t1 where t1 like "a_\%";
--#
-- source: t/keywords.test:10
create table t1 (time time, date date, timestamp timestamp,
quarter int, week int, year int, timestampadd int, timestampdiff int);
--#
-- source: t/keywords.test:12
insert into t1 values ("12:22:22","97:02:03","1997-01-02",1,2,3,4,5);
--#
-- source: t/keywords.test:14
select t1.time+0,t1.date+0,t1.timestamp+0,concat(date," ",time),
       t1.quarter+t1.week, t1.year+timestampadd,  timestampdiff from t1;
--#
-- source: t/keywords.test:17
create table events(binlog int);
--#
-- source: t/keywords.test:18
insert into events values(1);
--#
-- source: t/keywords.test:19
select events.binlog from events;
--#
-- source: t/keywords.test:20
drop table events;
--#
-- source: t/keywords.test:28
create procedure p1()
begin
   declare n int default 2;
   authors: while n > 0 do
     set n = n -1;
   end while authors;
end|
create procedure p2()
begin
   declare n int default 2;
   contributors: while n > 0 do
     set n = n -1;
   end while contributors;
end|
delimiter ;|
drop procedure p1;
drop procedure p2;







create table t1 (connection int, b int);
delimiter;
--#
-- source: t/keywords.test:54
create procedure p1()
begin
  declare connection int;
  select max(t1.connection) into connection from t1;
  select concat("max=",connection) 'p1';
end|
delimiter ;|
insert into t1 (connection) values (1);
call p1();
drop procedure p1;
drop table t1;












CREATE TABLE slow (slow INT, general INT, source_heartbeat_period INT, ignore_server_ids INT);
INSERT INTO slow(slow, general, source_heartbeat_period, ignore_server_ids) VALUES (1,2,3,4), (5,6,7,8);
INSERT INTO slow(slow, general, source_heartbeat_period) VALUES (1,2,3), (5,6,7);
INSERT INTO slow(slow, general) VALUES (1,2), (5,6);
INSERT INTO slow(slow) VALUES (1), (5);
SELECT slow, general, source_heartbeat_period, ignore_server_ids FROM slow ORDER BY slow;
SELECT slow, general, source_heartbeat_period FROM slow ORDER BY slow;
SELECT slow, source_heartbeat_period FROM slow ORDER BY slow;
SELECT slow FROM slow ORDER BY slow;
DROP TABLE slow;
CREATE TABLE general (slow INT, general INT, source_heartbeat_period INT, ignore_server_ids INT);
INSERT INTO general(slow, general, source_heartbeat_period, ignore_server_ids) VALUES (1,2,3,4), (5,6,7,8);
INSERT INTO general(slow, general, source_heartbeat_period) VALUES (1,2,3), (5,6,7);
INSERT INTO general(slow, general) VALUES (1,2), (5,6);
INSERT INTO general(slow) VALUES (1), (5);
SELECT slow, general, source_heartbeat_period, ignore_server_ids FROM general ORDER BY slow;
SELECT slow, general, source_heartbeat_period FROM general ORDER BY slow;
SELECT slow, source_heartbeat_period FROM general ORDER BY slow;
SELECT slow FROM general ORDER BY slow;
DROP TABLE general;
CREATE TABLE source_heartbeat_period (slow INT, general INT, source_heartbeat_period INT, ignore_server_ids INT);
INSERT INTO source_heartbeat_period(slow, general, source_heartbeat_period, ignore_server_ids) VALUES (1,2,3,4), (5,6,7,8);
INSERT INTO source_heartbeat_period(slow, general, source_heartbeat_period) VALUES (1,2,3), (5,6,7);
INSERT INTO source_heartbeat_period(slow, general) VALUES (1,2), (5,6);
INSERT INTO source_heartbeat_period(slow) VALUES (1), (5);
SELECT slow, general, source_heartbeat_period, ignore_server_ids FROM source_heartbeat_period ORDER BY slow;
SELECT slow, general, source_heartbeat_period FROM source_heartbeat_period ORDER BY slow;
SELECT slow, source_heartbeat_period FROM source_heartbeat_period ORDER BY slow;
SELECT slow FROM source_heartbeat_period ORDER BY slow;
DROP TABLE source_heartbeat_period;
CREATE TABLE ignore_server_ids (slow INT, general INT, source_heartbeat_period INT, ignore_server_ids INT);
INSERT INTO ignore_server_ids(slow, general, source_heartbeat_period, ignore_server_ids) VALUES (1,2,3,4), (5,6,7,8);
INSERT INTO ignore_server_ids(slow, general, source_heartbeat_period) VALUES (1,2,3), (5,6,7);
INSERT INTO ignore_server_ids(slow, general) VALUES (1,2), (5,6);
INSERT INTO ignore_server_ids(slow) VALUES (1), (5);
SELECT slow, general, source_heartbeat_period, ignore_server_ids FROM ignore_server_ids ORDER BY slow;
SELECT slow, general, source_heartbeat_period FROM ignore_server_ids ORDER BY slow;
SELECT slow, source_heartbeat_period FROM ignore_server_ids ORDER BY slow;
SELECT slow FROM ignore_server_ids ORDER BY slow;
DROP TABLE ignore_server_ids;

CREATE TABLE t1 (slow INT, general INT, ignore_server_ids INT, source_heartbeat_period INT);
INSERT INTO t1 VALUES (1,2,3,4);
DELIMITER;
--#
-- source: t/keywords.test:121
CREATE PROCEDURE p1()
BEGIN
  DECLARE slow INT;
  DECLARE general INT;
  DECLARE ignore_server_ids INT;
  DECLARE source_heartbeat_period INT;

  SELECT max(t1.slow) INTO slow FROM t1;
  SELECT max(t1.general) INTO general FROM t1;
  SELECT max(t1.ignore_server_ids) INTO ignore_server_ids FROM t1;
  SELECT max(t1.source_heartbeat_period) INTO source_heartbeat_period FROM t1;

  SELECT slow, general, ignore_server_ids, source_heartbeat_period;
END|

CREATE PROCEDURE p2()
BEGIN

   DECLARE n INT DEFAULT 2;
   general: WHILE n > 0 DO 
     SET n = n -1;
   END WHILE general;

   SET n = 2;
   slow: WHILE n > 0 DO 
     SET n = n -1;
   END WHILE slow;

   SET n = 2;
   ignore_server_ids: WHILE n > 0 DO 
     SET n = n -1;
   END WHILE ignore_server_ids;

   SET n = 2;
   source_heartbeat_period: WHILE n > 0 DO 
     SET n = n -1;
   END WHILE source_heartbeat_period;

END|
DELIMITER ;|
CALL p1();
call p2();
DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP TABLE t1;

--echo 
--echo 
--echo 

SELECT * FROM information_schema.keywords where word IN ('SETS');

CREATE TABLE sets (col1 INT);
CREATE TABLE t1 (sets INT);
SELECT 1 AS sets;

CREATE TABLE t2 (sets INT, data VARCHAR(50));
INSERT INTO t2 VALUES (1, 'test');
SELECT * FROM t2 WHERE sets = 1;

DROP TABLE sets, t1, t2;

--echo 
--echo 
--echo 

CREATE TABLE manual(col1 INTEGER);
CREATE TABLE parallel(col1 INTEGER);

DROP TABLE manual, parallel;

--error ER_PARSE_ERROR
CREATE TABLE CUBE(col1 INTEGER);
--error ER_PARSE_ERROR
CREATE TABLE external(col1 INTEGER);
--error ER_PARSE_ERROR
CREATE TABLE QUALIFY(col1 INTEGER);
--error ER_PARSE_ERROR
CREATE TABLE TABLESAMPLE(col1 INTEGER);
--#
-- source: t/kill.test:9
DROP TABLE IF EXISTS t1, t2, t3;
--#
-- source: t/kill_bomb.test:8
CREATE TABLE t3 (a INT PRIMARY KEY);
--#
-- source: t/kill_bomb.test:38
INSERT INTO t3 VALUES (1), (4) ,(5);
--#
-- source: t/kill_bomb.test:43
SELECT * FROM INFORMATION_SCHEMA.FILES;
--#
-- source: t/kill_bomb.test:44
SELECT * FROM INFORMATION_SCHEMA.INNODB_TABLESPACES;
--#
-- source: t/kill_debug.test:11
CREATE TABLE g9(a INT) ENGINE=INNODB;
--#
-- source: t/kill_debug.test:14
RIGHT JOIN (SELECT 1 FROM g9) AS d1 ON 1 LEFT JOIN
(SELECT 1 FROM g9) AS d2 ON 1;
--#
-- source: t/kill_debug.test:29
DROP TABLE g9;
--#
-- source: t/kill_debug.test:34
CREATE TABLE g1(a INT PRIMARY KEY, b INT) ENGINE=INNODB;
--#
-- source: t/kill_debug.test:35
INSERT INTO g1 VALUES (1,2),(2,3),(4,5);
--#
-- source: t/kill_debug.test:36
CREATE TABLE g2(a INT PRIMARY KEY, b INT) ENGINE=INNODB;
--#
-- source: t/kill_debug.test:37
INSERT INTO g2 VALUES (1,2),(2,3),(4,5);
--#
-- source: t/kill_debug.test:61
DROP TABLE g1,g2;
--#
-- source: t/kill_debug.test:69
CREATE TABLE t_innodb(c1 INT NOT NULL PRIMARY KEY,
                      c2 INT NOT NULL,
                      c3 char(20),
                      KEY c3_idx(c3))ENGINE=INNODB;
--#
-- source: t/kill_debug.test:74
INSERT INTO t_innodb VALUES (1, 1, 'a'), (2,2,'a'), (3,3,'a');
--#
-- source: t/kill_debug.test:80
SELECT COUNT(*) FROM t_innodb;
--#
-- source: t/kill_debug.test:83
SELECT COUNT(*) FROM performance_schema.table_handles;
--#
-- source: t/kill_debug.test:86
DROP TABLE t_innodb;
--#
-- source: t/lead_lag.test:6
SELECT LEAD(6, 0)    OVER ();
--#
-- source: t/lead_lag.test:7
SELECT LEAD(NULL, 0) OVER ();
--#
-- source: t/lead_lag.test:8
SELECT LEAD(6, 0)    OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/lead_lag.test:9
SELECT LEAD(NULL, 0) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/lead_lag.test:10
SELECT LEAD(6, 1)    OVER ();
--#
-- source: t/lead_lag.test:11
SELECT LEAD(NULL, 1) OVER ();
--#
-- source: t/lead_lag.test:12
SELECT LEAD(6, 1)    OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/lead_lag.test:13
SELECT LEAD(NULL, 1) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/lead_lag.test:14
SELECT LEAD(6, 1, 7)    OVER ();
--#
-- source: t/lead_lag.test:15
SELECT LEAD(NULL, 1, 7) OVER ();
--#
-- source: t/lead_lag.test:16
SELECT LEAD(6, 1, 7)    OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/lead_lag.test:17
SELECT LEAD(NULL, 1, 7) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/lead_lag.test:19
SELECT LAG(6, 0)    OVER ();
--#
-- source: t/lead_lag.test:20
SELECT LAG(NULL, 0) OVER ();
--#
-- source: t/lead_lag.test:21
SELECT LAG(6, 0)    OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/lead_lag.test:22
SELECT LAG(NULL, 0) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/lead_lag.test:23
SELECT LAG(6, 1)    OVER ();
--#
-- source: t/lead_lag.test:24
SELECT LAG(NULL, 1) OVER ();
--#
-- source: t/lead_lag.test:25
SELECT LAG(6, 1)    OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/lead_lag.test:26
SELECT LAG(NULL, 1) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/lead_lag.test:27
SELECT LAG(6, 1, 7)    OVER ();
--#
-- source: t/lead_lag.test:28
SELECT LAG(NULL, 1, 7) OVER ();
--#
-- source: t/lead_lag.test:29
SELECT LAG(6, 1, 7)    OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/lead_lag.test:30
SELECT LAG(NULL, 1, 7) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/lead_lag.test:34
CREATE TABLE t1 (d DOUBLE, id INT, sex CHAR(1), n INT NOT NULL AUTO_INCREMENT, PRIMARY KEY(n));
--#
-- source: t/lead_lag.test:35
INSERT INTO t1(d, id, sex) VALUES (1.0, 1, 'M'),
                      (2.0, 2, 'F'),
                      (3.0, 3, 'F'),
                      (4.0, 4, 'F'),
                      (5.0, 5, 'M'),
                      (NULL, NULL, 'M'),
                      (10.0, 10, NULL),
                      (10.0, 10, NULL),
                      (11.0, 11, NULL);
--#
-- source: t/lead_lag.test:46
SELECT id, sex, LEAD(id, -1) RESPECT NULLS OVER () FROM t1;
--#
-- source: t/lead_lag.test:48
SELECT id, sex, LEAD(id, 1.2) RESPECT NULLS OVER () FROM t1;
--#
-- source: t/lead_lag.test:50
SELECT id, sex, LEAD(id, 'a') RESPECT NULLS OVER () FROM t1;
--#
-- source: t/lead_lag.test:52
SELECT id, sex, LEAD(id, NULL) RESPECT NULLS OVER () FROM t1;
--#
-- source: t/lead_lag.test:86
SELECT n, id, LEAD(id, 1, 3) OVER
    (ORDER BY id DESC, n ASC ROWS BETWEEN  CURRENT ROW AND 2 FOLLOWING) L FROM t1;
--#
-- source: t/lead_lag.test:88
SELECT n, id,  LAG(id, 0, n*n) OVER
    (ORDER BY id DESC, n ASC ROWS BETWEEN  CURRENT ROW AND 2 FOLLOWING) L FROM t1;
--#
-- source: t/lead_lag.test:90
SELECT n, id,  LAG(id, 1, n*n) OVER
    (ORDER BY id DESC, n ASC ROWS BETWEEN  CURRENT ROW AND 2 FOLLOWING) L FROM t1;
--#
-- source: t/lead_lag.test:92
SELECT n, id,  LEAD(id, 1, n*n) OVER
    (ORDER BY id DESC, n ASC ROWS BETWEEN  CURRENT ROW AND 2 FOLLOWING) L FROM t1;
--#
-- source: t/lead_lag.test:97
CREATE TABLE t (c1 CHAR(10) CHARACTER SET big5,
                i INT,
                c2 VARCHAR(10) CHARACTER SET euckr);
--#
-- source: t/lead_lag.test:101
SELECT c1, c2, LEAD(c1, 0, c2) OVER () l0 FROM t;
--#
-- source: t/lead_lag.test:106
CREATE TABLE t (c1 CHAR(10) CHARACTER SET utf8mb4,
                i INT,
                c2 VARCHAR(10) CHARACTER SET latin1);
--#
-- source: t/lead_lag.test:110
INSERT INTO t VALUES('A', 1, '1');
--#
-- source: t/lead_lag.test:111
INSERT INTO t VALUES('A', 3, '3');
--#
-- source: t/lead_lag.test:112
INSERT INTO t VALUES(x'F09F90AC'  , 5, null);
--#
-- source: t/lead_lag.test:113
INSERT INTO t VALUES('A', 5, null);
--#
-- source: t/lead_lag.test:114
INSERT INTO t VALUES(null, 10, '0');
--#
-- source: t/lead_lag.test:117
SELECT c1, c2, LEAD(c1, 1, c2) OVER () l1 FROM t;
--#
-- source: t/lead_lag.test:118
SELECT c1, c2, LEAD(c2, 1, c1) OVER () l1 FROM t;
--#
-- source: t/lead_lag.test:120
CREATE TABLE tt AS SELECT LEAD(c1, 0, c2) OVER () c FROM t;
--#
-- source: t/lead_lag.test:121
CREATE TABLE ts AS SELECT LEAD(c2, 1, c1) OVER () c FROM t;
--#
-- source: t/lead_lag.test:126
DROP TABLE t, tt, ts;
--#
-- source: t/lead_lag.test:132
CREATE TABLE t (c1 VARCHAR(10),
                j1 JSON,
                g1 POINT,
                i1 INT,
                b1 BLOB,
                d1 DOUBLE,
                e1 DECIMAL(5,4),
                e2 DECIMAL(5,2));
--#
-- source: t/lead_lag.test:141
INSERT INTO t VALUES (null, '[6]', ST_POINTFROMTEXT('POINT(6 6)'), 6, '6', 6.0, 10.0/3, 20.0/3),
                     ('7', null ,   ST_POINTFROMTEXT('POINT(7 7)'), 7, '7', 7.0, 10.0/3, 20.0/3),
                     ('8', '[8]' ,  null,                           7, '8', 8.0, 10.0/3, 20.0/3),
                     ('9', '[9]' , ST_POINTFROMTEXT('POINT(9 9)'), null, '9', 9.0, 10.0/3, 20.0/3),
                     ('0', '[0]' , ST_POINTFROMTEXT('POINT(0 0)'), 0, null, 0.0, 10.0/3, 20.0/3),
                     ('1', '[1]' , ST_POINTFROMTEXT('POINT(1 1)'), 1, '1', null, 10.0/3, 20.0/3),
                     ('2', '[2]' , ST_POINTFROMTEXT('POINT(2 2)'), 2, '2', 2.0, null, 20.0/3),
                     ('3', '[3]' , ST_POINTFROMTEXT('POINT(3 3)'), 3, '3', 3.0, 10.0/3, null);
--#
-- source: t/lead_lag.test:150
SELECT LEAD(c1, 100, j1) OVER () lcj, IFNULL(c1, j1) ifn_cj FROM t;
--#
-- source: t/lead_lag.test:151
SELECT LEAD(j1, 100, j1) OVER () lcj, IFNULL(c1, j1) ifn_cj FROM t;
--#
-- source: t/lead_lag.test:152
SELECT HEX(LEAD(c1, 100, g1) OVER ()) lcg, HEX(IFNULL(c1, g1)) ifn_cg FROM t;
--#
-- source: t/lead_lag.test:153
SELECT LEAD(c1, 100, i1) OVER () lci, IFNULL(c1, i1) ifn_ci FROM t;
--#
-- source: t/lead_lag.test:154
SELECT LEAD(c1, 100, b1) OVER () lcb, IFNULL(c1, b1) ifn_cb FROM t;
--#
-- source: t/lead_lag.test:155
SELECT LEAD(c1, 100, d1) OVER () lcd, IFNULL(c1, d1) ifn_cd FROM t;
--#
-- source: t/lead_lag.test:156
SELECT LEAD(c1, 100, e1) OVER () lce1, IFNULL(c1, e1) ifn_ce1 FROM t;
--#
-- source: t/lead_lag.test:157
SELECT LEAD(c1, 100, e2) OVER () lce2, IFNULL(c1, e2) ifn_ce2 FROM t;
--#
-- source: t/lead_lag.test:159
SELECT LEAD(j1, 100, c1) OVER () ljc, IFNULL(j1, c1) ifn_jc FROM t;
--#
-- source: t/lead_lag.test:160
SELECT HEX(LEAD(j1, 100, g1) OVER ()) ljg, HEX(IFNULL(j1, g1)) ifn_jg FROM t;
--#
-- source: t/lead_lag.test:161
SELECT LEAD(j1, 100, i1) OVER () lji, IFNULL(j1, i1) ifn_ji FROM t;
--#
-- source: t/lead_lag.test:162
SELECT LEAD(j1, 100, b1) OVER () ljb, IFNULL(j1, b1) ifn_jb FROM t;
--#
-- source: t/lead_lag.test:163
SELECT LEAD(j1, 100, d1) OVER () ljd, IFNULL(j1, d1) ifn_jd FROM t;
--#
-- source: t/lead_lag.test:164
SELECT LEAD(j1, 100, e1) OVER () lje1, IFNULL(j1, e1) ifn_je1 FROM t;
--#
-- source: t/lead_lag.test:165
SELECT LEAD(j1, 100, e2) OVER () lje2, IFNULL(j1, e2) ifn_je2 FROM t;
--#
-- source: t/lead_lag.test:167
SELECT HEX(LEAD(g1, 100, c1) OVER ()) lgc, HEX(IFNULL(g1, c1)) ifn_gc FROM t;
--#
-- source: t/lead_lag.test:168
SELECT HEX(LEAD(g1, 100, j1) OVER ()) lgj, HEX(IFNULL(g1, j1)) ifn_gj FROM t;
--#
-- source: t/lead_lag.test:169
SELECT HEX(LEAD(g1, 100, i1) OVER ()) lgi, HEX(IFNULL(g1, i1)) ifn_gi FROM t;
--#
-- source: t/lead_lag.test:170
SELECT HEX(LEAD(g1, 100, b1) OVER ()) lgb, HEX(IFNULL(g1, b1)) ifn_gb FROM t;
--#
-- source: t/lead_lag.test:171
SELECT HEX(LEAD(g1, 100, d1) OVER ()) lgd, HEX(IFNULL(g1, d1)) ifn_gd FROM t;
--#
-- source: t/lead_lag.test:172
SELECT HEX(LEAD(g1, 100, e1) OVER ()) lge1, HEX(IFNULL(g1, e1)) ifn_ge1 FROM t;
--#
-- source: t/lead_lag.test:173
SELECT HEX(LEAD(g1, 100, e2) OVER ()) lge2, HEX(IFNULL(g1, e2)) ifn_ge2 FROM t;
--#
-- source: t/lead_lag.test:175
SELECT LEAD(i1, 100, c1) OVER () lic, IFNULL(i1, c1) ifn_ic FROM t;
--#
-- source: t/lead_lag.test:176
SELECT LEAD(i1, 100, j1) OVER () lij, IFNULL(i1, j1) ifn_ij FROM t;
--#
-- source: t/lead_lag.test:177
SELECT HEX(LEAD(i1, 100, g1) OVER ()) lig, HEX(IFNULL(i1, g1)) ifn_ig FROM t;
--#
-- source: t/lead_lag.test:178
SELECT LEAD(i1, 100, b1) OVER () lib, IFNULL(i1, b1) ifn_ib FROM t;
--#
-- source: t/lead_lag.test:179
SELECT LEAD(i1, 100, d1) OVER () lid, IFNULL(i1, d1) ifn_id FROM t;
--#
-- source: t/lead_lag.test:180
SELECT LEAD(i1, 100, e1) OVER () lie1, IFNULL(i1, e1) ifn_ie1 FROM t;
--#
-- source: t/lead_lag.test:181
SELECT LEAD(i1, 100, e2) OVER () lie2, IFNULL(i1, e2) ifn_ie2 FROM t;
--#
-- source: t/lead_lag.test:183
SELECT LEAD(b1, 100, c1) OVER () lbc, IFNULL(b1, c1) ifn_bc FROM t;
--#
-- source: t/lead_lag.test:184
SELECT LEAD(b1, 100, j1) OVER () lbj, IFNULL(b1, j1) ifn_bj FROM t;
--#
-- source: t/lead_lag.test:185
SELECT HEX(LEAD(b1, 100, g1) OVER ()) lbg, HEX(IFNULL(b1, g1)) ifn_bg FROM t;
--#
-- source: t/lead_lag.test:186
SELECT LEAD(b1, 100, i1) OVER () lbi, IFNULL(b1, i1) ifn_bi FROM t;
--#
-- source: t/lead_lag.test:187
SELECT LEAD(b1, 100, d1) OVER () lbd, IFNULL(b1, d1) ifn_bd FROM t;
--#
-- source: t/lead_lag.test:188
SELECT LEAD(b1, 100, e1) OVER () lbe1, IFNULL(b1, e1) ifn_be1 FROM t;
--#
-- source: t/lead_lag.test:189
SELECT LEAD(b1, 100, e2) OVER () lbe2, IFNULL(b1, e2) ifn_be2 FROM t;
--#
-- source: t/lead_lag.test:191
SELECT LEAD(d1, 100, c1) OVER () ldc, IFNULL(d1, c1) ifn_dc FROM t;
--#
-- source: t/lead_lag.test:192
SELECT LEAD(d1, 100, j1) OVER () ldj, IFNULL(d1, j1) ifn_dj FROM t;
--#
-- source: t/lead_lag.test:193
SELECT HEX(LEAD(d1, 100, g1) OVER ()) ldg, HEX(IFNULL(d1, g1)) ifn_dg FROM t;
--#
-- source: t/lead_lag.test:194
SELECT LEAD(d1, 100, i1) OVER () ldi, IFNULL(d1, i1) ifn_di FROM t;
--#
-- source: t/lead_lag.test:195
SELECT LEAD(d1, 100, b1) OVER () ldd, IFNULL(d1, b1) ifn_db FROM t;
--#
-- source: t/lead_lag.test:196
SELECT LEAD(d1, 100, e1) OVER () lde1, IFNULL(d1, e1) ifn_de1 FROM t;
--#
-- source: t/lead_lag.test:197
SELECT LEAD(d1, 100, e2) OVER () lde2, IFNULL(d1, e2) ifn_de2 FROM t;
--#
-- source: t/lead_lag.test:199
SELECT LEAD(e1, 100, c1) OVER () le1c, IFNULL(e1, c1) ifn_e1c FROM t;
--#
-- source: t/lead_lag.test:200
SELECT LEAD(e1, 100, j1) OVER () le1j, IFNULL(e1, j1) ifn_e1j FROM t;
--#
-- source: t/lead_lag.test:201
SELECT HEX(LEAD(e1, 100, g1) OVER ()) le1g, HEX(IFNULL(e1, g1)) ifn_e1g FROM t;
--#
-- source: t/lead_lag.test:202
SELECT LEAD(e1, 100, i1) OVER () le1i, IFNULL(e1, i1) ifn_e1i FROM t;
--#
-- source: t/lead_lag.test:203
SELECT LEAD(e1, 100, b1) OVER () le1d, IFNULL(e1, b1) ifn_e1d FROM t;
--#
-- source: t/lead_lag.test:204
SELECT LEAD(e1, 100, d1) OVER () le1d, IFNULL(e1, d1) ifn_e1d FROM t;
--#
-- source: t/lead_lag.test:205
SELECT LEAD(e1, 100, e2) OVER () le1e2, IFNULL(e1, e2) ifn_e1e2 FROM t;
--#
-- source: t/lead_lag.test:207
SELECT LEAD(e2, 100, c1) OVER () le2c, IFNULL(e2, c1) ifn_e2c FROM t;
--#
-- source: t/lead_lag.test:208
SELECT LEAD(e2, 100, j1) OVER () le2j, IFNULL(e2, j1) ifn_e2j FROM t;
--#
-- source: t/lead_lag.test:209
SELECT HEX(LEAD(e2, 100, g1) OVER ()) le2g, HEX(IFNULL(e2, g1)) ifn_e2g FROM t;
--#
-- source: t/lead_lag.test:210
SELECT LEAD(e2, 100, i1) OVER () le2i, IFNULL(e2, i1) ifn_e2i FROM t;
--#
-- source: t/lead_lag.test:211
SELECT LEAD(e2, 100, b1) OVER () le2d, IFNULL(e2, b1) ifn_e2d FROM t;
--#
-- source: t/lead_lag.test:212
SELECT LEAD(e2, 100, d1) OVER () le2d, IFNULL(e2, d1) ifn_e2d FROM t;
--#
-- source: t/lead_lag.test:213
SELECT LEAD(e2, 100, e1) OVER () le2e1, IFNULL(e2, e1) ifn_e2e1 FROM t;
--#
-- source: t/lead_lag.test:218
SELECT id, sex, COUNT(*) OVER w cnt, NTILE(3) OVER w `ntile`,
       LEAD(id, 1) OVER w le1,
       LAG(id, 1) OVER w la1,
       LEAD(id, 100) OVER w le100,
       LAG(id, 2, 777) OVER w la2 FROM t1
       WINDOW w AS (ORDER BY id);
--#
-- source: t/lead_lag.test:226
SELECT id, sex, COUNT(*) OVER w cnt, NTH_VALUE(id, 2) OVER w nth,
       LEAD(id, 1) OVER w le1,
       LAG(id, 1) OVER w la1,
       LEAD(id, 100) OVER w le100,
       LAG(id, 2, 777) OVER w la2 FROM t1
       WINDOW w as (PARTITION BY sex ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING);
--#
-- source: t/lead_lag.test:233
SELECT id, sex, COUNT(*) OVER w cnt, NTH_VALUE(id, 2) OVER w nth,
       LEAD(id, 1) OVER w le1,
       LAG(id, 1) OVER w la1,
       LEAD(id, 100) OVER w le100,
       LAG(id, 2, 777) OVER w la2 FROM t1
       WINDOW w as (PARTITION BY id ORDER BY sex ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING);
--#
-- source: t/lead_lag.test:241
SELECT id, sex, COUNT(*) OVER w cnt,
       LEAD(id, 1) OVER w le1,
       LAG(id, 1) OVER w la1,
       LEAD(id, 100) OVER w le100,
       LAG(id, 2, 777) OVER w la2 FROM t1
       WINDOW w as (PARTITION BY SEX ORDER BY ID ROWS UNBOUNDED PRECEDING);
--#
-- source: t/lead_lag.test:248
SELECT id, sex, COUNT(*) OVER w cnt, NTH_VALUE(id, 2) OVER w nth,
       LEAD(id, 2) OVER w le2,
       LAG(id, 2) OVER w la2 FROM t1
       WINDOW w as (PARTITION BY SEX ORDER BY ID RANGE UNBOUNDED PRECEDING);
--#
-- source: t/lead_lag.test:255
SELECT d, SUM(d) OVER w `sum`, sex,
       LEAD(d, 2) OVER w le2,
       LAG(d, 2) OVER w la2 FROM t1
       WINDOW w as (PARTITION BY SEX ORDER BY d ROWS 2 PRECEDING);
--#
-- source: t/lead_lag.test:260
SELECT d, SUM(d) OVER w `sum`, sex,
       LEAD(d, 2) OVER w le2,
       LAG(d, 2) OVER w la2 FROM t1
       WINDOW w as (PARTITION BY SEX ORDER BY d RANGE 2 PRECEDING);
--#
-- source: t/lead_lag.test:265
SELECT d, SUM(d) OVER w `sum`, COUNT(*) OVER w cnt,
       LEAD(d, 2) OVER w le2,
       LAG(d, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY d ROWS 2 PRECEDING);
--#
-- source: t/lead_lag.test:270
SELECT d, SUM(d) OVER w `sum`, COUNT(*) OVER w cnt,
       LEAD(d, 2) OVER w le2,
       LAG(d, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY d ASC ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/lead_lag.test:275
SELECT d, SUM(d) OVER w `sum`, COUNT(*) OVER w cnt,
       LEAD(d, 2) OVER w le2,
       LAG(d, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY d ASC ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/lead_lag.test:280
SELECT d, SUM(d) OVER w `sum`, COUNT(*) OVER w cnt,
       LEAD(d, 2) OVER w le2,
       LAG(d, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY d RANGE 2 PRECEDING);
--#
-- source: t/lead_lag.test:285
SELECT d, SUM(d) OVER w `sum`, COUNT(*) OVER w cnt,
       LEAD(d, 2) OVER w le2,
       LAG(d, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY d RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/lead_lag.test:290
SELECT d, SUM(d) OVER w `sum`, COUNT(*) OVER w cnt,
       LEAD(d, 2) OVER w le2,
       LAG(d, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY d RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/lead_lag.test:296
SELECT d, SUM(d) OVER w `sum`, COUNT(*) OVER w cnt, sex,
       LEAD(d, 2) OVER w le2,
       LAG(d, 2) OVER w la2 FROM t1
       WINDOW w as (PARTITION BY SEX ORDER BY d DESC ROWS 2 PRECEDING);
--#
-- source: t/lead_lag.test:301
SELECT d, SUM(d) OVER w `sum`, COUNT(*) OVER w cnt, sex,
       LEAD(d, 2) OVER w le2,
       LAG(d, 2) OVER w la2 FROM t1
       WINDOW w as (PARTITION BY SEX ORDER BY d DESC RANGE 2 PRECEDING);
--#
-- source: t/lead_lag.test:306
SELECT d, SUM(d) OVER w `sum`, COUNT(*) OVER w cnt, sex,
       LEAD(d, 2) OVER w le2,
       LAG(d, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY d DESC ROWS 2 PRECEDING);
--#
-- source: t/lead_lag.test:311
SELECT d, SUM(d) OVER w `sum`, COUNT(*) OVER w cnt, sex,
       LEAD(d, 2) OVER w le2,
       LAG(d, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY d DESC ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/lead_lag.test:316
SELECT d, SUM(d) OVER w `sum`, COUNT(*) OVER w cnt, sex,
       LEAD(d, 2) OVER w le2,
       LAG(d, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY d DESC ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/lead_lag.test:321
SELECT d, SUM(d) OVER w `sum`, COUNT(*) OVER w cnt, sex,
       LEAD(d, 2) OVER w le2,
       LAG(d, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY d DESC RANGE 2 PRECEDING);
--#
-- source: t/lead_lag.test:326
SELECT d, SUM(d) OVER w `sum`, COUNT(*) OVER w cnt, sex,
       LEAD(d, 2) OVER w le2,
       LAG(d, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY d DESC RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/lead_lag.test:331
SELECT d, SUM(d) OVER w `sum`, COUNT(*) OVER w cnt, sex,
       LEAD(d, 2) OVER w le2,
       LAG(d, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY d DESC RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/lead_lag.test:337
SELECT id, sex, COUNT(*) OVER w cnt, NTILE(3) OVER w `ntile`,
       LEAD(id, 2) OVER w le2,
       LAG(id, 2) OVER w la2 FROM t1 WINDOW w as (ORDER BY id);
--#
-- source: t/lead_lag.test:344
SELECT id, SUM(id) OVER w `sum`, sex,
       LEAD(id, 2) OVER w le2,
       LAG(id, 2) OVER w la2 FROM t1
       WINDOW w as (PARTITION BY SEX ORDER BY id ROWS 2 PRECEDING);
--#
-- source: t/lead_lag.test:349
SELECT id, SUM(id) OVER w `sum`, sex,
       LEAD(id, 2) OVER w le2,
       LAG(id, 2) OVER w la2 FROM t1
       WINDOW w as (PARTITION BY SEX ORDER BY id RANGE 2 PRECEDING);
--#
-- source: t/lead_lag.test:354
SELECT id, SUM(id) OVER w `sum`, COUNT(*) OVER w cnt,
       LEAD(id, 2) OVER w le2,
       LAG(id, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY id ROWS 2 PRECEDING);
--#
-- source: t/lead_lag.test:359
SELECT id, SUM(id) OVER w `sum`, COUNT(*) OVER w cnt,
       LEAD(id, 2) OVER w le2,
       LAG(id, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY id ASC ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/lead_lag.test:364
SELECT id, SUM(id) OVER w `sum`, COUNT(*) OVER w cnt,
       LEAD(id, 2) OVER w le2,
       LAG(id, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY id ASC ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/lead_lag.test:369
SELECT id, SUM(id) OVER w `sum`, COUNT(*) OVER w cnt,
       LEAD(id, 2) OVER w le2,
       LAG(id, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY id RANGE 2 PRECEDING);
--#
-- source: t/lead_lag.test:374
SELECT id, SUM(id) OVER w `sum`, COUNT(*) OVER w cnt,
       LEAD(id, 2) OVER w le2,
       LAG(id, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY id RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/lead_lag.test:379
SELECT id, SUM(id) OVER w `sum`, COUNT(*) OVER w cnt,
       LEAD(id, 2) OVER w le2,
       LAG(id, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY id RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/lead_lag.test:385
SELECT id, SUM(id) OVER w `sum`, COUNT(*) OVER w cnt, sex,
       LEAD(id, 2) OVER w le2,
       LAG(id, 2) OVER w la2 FROM t1
       WINDOW w as (PARTITION BY SEX ORDER BY id DESC ROWS 2 PRECEDING);
--#
-- source: t/lead_lag.test:390
SELECT id, SUM(id) OVER w `sum`, COUNT(*) OVER w cnt, sex,
       LEAD(id, 2) OVER w le2,
       LAG(id, 2) OVER w la2 FROM t1
       WINDOW w as (PARTITION BY SEX ORDER BY id DESC RANGE 2 PRECEDING);
--#
-- source: t/lead_lag.test:395
SELECT id, SUM(id) OVER w `sum`, COUNT(*) OVER w cnt, sex,
       LEAD(id, 2) OVER w le2,
       LAG(id, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY id DESC ROWS 2 PRECEDING);
--#
-- source: t/lead_lag.test:400
SELECT id, SUM(id) OVER w `sum`, COUNT(*) OVER w cnt, sex,
       LEAD(id, 2) OVER w le2,
       LAG(id, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY id DESC ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/lead_lag.test:405
SELECT id, SUM(id) OVER w `sum`, COUNT(*) OVER w cnt, sex,
       LEAD(id, 2) OVER w le2,
       LAG(id, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY id DESC ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/lead_lag.test:410
SELECT id, SUM(id) OVER w `sum`, COUNT(*) OVER w cnt, sex,
       LEAD(id, 2) OVER w le2,
       LAG(id, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY id DESC RANGE 2 PRECEDING);
--#
-- source: t/lead_lag.test:415
SELECT id, SUM(id) OVER w `sum`, COUNT(*) OVER w cnt, sex,
       LEAD(id, 2) OVER w le2,
       LAG(id, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY id DESC RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/lead_lag.test:420
SELECT id, SUM(id) OVER w `sum`, COUNT(*) OVER w cnt, sex,
       LEAD(id, 2) OVER w le2,
       LAG(id, 2) OVER w la2 FROM t1
       WINDOW w as (ORDER BY id DESC RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/lead_lag.test:426
SELECT d, SUM(d) OVER w `sum`, COUNT(*) OVER w cnt,
       LEAD(d, 3) OVER w le3,
       FIRST_VALUE(d) OVER w fv,
       LEAD(d, 1) OVER w le1,
       LEAD(d, 2) OVER w le2,
       LAG(d, 2) OVER w la2 FROM t1
       WINDOW w AS (ORDER BY d ASC ROWS BETWEEN 2 PRECEDING AND CURRENT ROW);
--#
-- source: t/lead_lag.test:435
SELECT id, SUM(d) OVER w `sum`, COUNT(*) OVER w cnt,
       LEAD(id, 3) OVER w le3,
       FIRST_VALUE(id) OVER w fv,
       LEAD(id, 1) OVER w le1,
       LEAD(id, 2) OVER w le2,
       LAG(id, 2) OVER w la2 FROM t1
       WINDOW w AS (ORDER BY id ASC ROWS BETWEEN 2 PRECEDING AND CURRENT ROW);
--#
-- source: t/lead_lag.test:448
INSERT INTO t VALUES (NULL), (1), (2), (3), (3), (4), (5), (6), (6), (7), (8), (9), (10);
--#
-- source: t/lead_lag.test:450
SELECT i, PERCENT_RANK() OVER w cd
       FROM t WINDOW w AS (ORDER BY i);
--#
-- source: t/lead_lag.test:452
SELECT i, PERCENT_RANK() OVER w cd FROM t
       WINDOW w AS (ORDER BY i ROWS BETWEEN 1 PRECEDING AND 2 FOLLOWING);
--#
-- source: t/lead_lag.test:454
SELECT i, PERCENT_RANK() OVER w cd, NTILE(3) OVER w `ntile`, COUNT(*) OVER w cnt, SUM(i) OVER W `sum` FROM t
       WINDOW w AS (ORDER BY i ROWS BETWEEN 1 PRECEDING AND 2 FOLLOWING);
--#
-- source: t/lead_lag.test:456
SELECT i, PERCENT_RANK() OVER w cd, NTILE(3) OVER w `ntile`, COUNT(*) OVER w cnt, SUM(i) OVER W `sum`,
       LEAD(i,2) OVER w le2,
       LAG(i) OVER w la FROM t
       WINDOW w AS (ORDER BY i ROWS BETWEEN 1 PRECEDING AND 2 FOLLOWING);
--#
-- source: t/lead_lag.test:465
INSERT INTO t VALUES (1), (2), (3), (3), (4), (5), (6);
--#
-- source: t/lead_lag.test:466
SELECT LEAD(i, 3) OVER () FROM t;
--#
-- source: t/lead_lag.test:467
SELECT LAG(i, 3) OVER () FROM t;
--#
-- source: t/lead_lag.test:475
CREATE TABLE `test`(
  `pk` INT(11) NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `dt` DATETIME DEFAULT NULL,
  `ge` GEOMETRY DEFAULT NULL
);
--#
-- source: t/lead_lag.test:481
INSERT INTO `test` VALUES
    (1, '2007-05-08 12:10:55', ST_GeomFromText('POINT(1 1)')),
    (2, NULL, NULL), (3, NULL, NULL),
    (4, '2001-01-18 00:00:00', ST_GeomFromText('POINT(4 4)')),
    (5, '2009-11-24 00:00:00', ST_GeomFromText('POINT(5 5)')),
    (6, '2001-11-22 21:41:15', ST_GeomFromText('POINT(6 6)')),
    (7, NULL, NULL),
    (8, '0000-00-00 00:00:00', ST_GeomFromText('POINT(8 8)')),
    (9, '2003-05-13 18:03:04', ST_GeomFromText('POINT(9 9)')),
    (10, '2008-04-15 09:44:20', ST_GeomFromText('POINT(10 10)')),
    (11, '2009-07-15 00:00:00', ST_GeomFromText('POINT(11 11)')),
    (12, '2007-04-27 13:53:37', ST_GeomFromText('POINT(12 12)')),
    (13, '0000-00-00 00:00:00', ST_GeomFromText('POINT(13 13)')),
    (14, '2000-02-02 02:15:28', ST_GeomFromText('POINT(14 14)')),
    (15, '2004-06-06 00:00:00', ST_GeomFromText('POINT(15 15)')),
    (16, NULL, NULL),
    (17, '2002-06-21 00:00:00', ST_GeomFromText('POINT(17 17)')),
    (18, '2007-03-23 00:00:00', ST_GeomFromText('POINT(18 18)')),
    (19, '2006-10-06 00:00:00', ST_GeomFromText('POINT(19 19)')),
    (20, '2008-07-07 00:00:00', ST_GeomFromText('POINT(20 20)'));
--#
-- source: t/lead_lag.test:502
SELECT dt, LEAD(dt, 1) OVER w1 `lead`,
       CAST(LEAD(ge, 1) OVER w1 AS JSON) geo
   FROM test WHERE `pk` = 2 WINDOW w1 AS ();
--#
-- source: t/lead_lag.test:506
SELECT dt, LAG(dt) OVER w1 `lag`,
       CAST(LAG(ge) OVER w1 AS JSON) geo
   FROM test WHERE `pk` > 3 WINDOW w1 AS ();
--#
-- source: t/lead_lag.test:510
SELECT dt, LEAD(CAST(dt AS TIME), 1) OVER w1
   FROM test WHERE `pk` > 3 WINDOW w1 AS ();
--#
-- source: t/lead_lag.test:514
DROP TABLE `test`;
--#
-- source: t/lead_lag.test:520
CREATE TABLE t(a INT, b INT, c INT, d INT);
--#
-- source: t/lead_lag.test:521
INSERT INTO t VALUES (1,1,1,1), (2,2,4,2), (3,3,9,3);
--#
-- source: t/lead_lag.test:522
SELECT SUM(c/d), LEAD(SUM(c/d), 1) OVER (ORDER BY a)  FROM t GROUP BY a,b;
--#
-- source: t/lead_lag.test:523
SELECT SUM(c/d), LEAD(SUM(c/d), 1, SUM(c/d)) OVER (ORDER BY a)  FROM t GROUP BY a,b;
--#
-- source: t/lead_lag.test:524
SELECT SUM(c/d), LAG(SUM(c/d), 1) OVER (ORDER BY a)  FROM t GROUP BY a,b;
--#
-- source: t/lead_lag.test:525
SELECT SUM(c/d), LAG(SUM(c/d), 1, SUM(c/d)) OVER (ORDER BY a)  FROM t GROUP BY a,b;
--#
-- source: t/lead_lag.test:526
SELECT LEAD(SUM(c/d), 2) OVER (ORDER BY a)  FROM t GROUP BY a,b;
--#
-- source: t/lead_lag.test:527
SELECT 1+LEAD(SUM(c/d), 1) OVER (ORDER BY a)  FROM t GROUP BY a,b;
--#
-- source: t/lead_lag.test:528
SELECT ROW_NUMBER() OVER () rn,
       1 + LEAD(SUM(c/d), 1) OVER (ORDER BY a) le1,
       1 + LAG(SUM(c/d), 1) OVER (ORDER BY a) la1,
       1 + LEAD(SUM(c/d), 2) OVER (ORDER BY a) le2,
       1 + LAG(SUM(c/d), 2) OVER (ORDER BY a) la2,
       1 + LEAD(SUM(c/d), 1, SUM(c/d)) OVER (ORDER BY a) le1d,
       1 + LAG(SUM(c/d), 1, SUM(c/d)) OVER (ORDER BY a) la1d,
       1 + LEAD(SUM(c/d), 2, SUM(c/d)) OVER (ORDER BY a) le2d,
       1 + LAG(SUM(c/d), 2, SUM(c/d)) OVER (ORDER BY a) la2d,
       1 + LEAD(SUM(c/d), 1, 1 + SUM(c/d)) OVER (ORDER BY a) le1dp,
       1 + LAG(SUM(c/d), 1, 1 + SUM(c/d)) OVER (ORDER BY a) la1dp,
       1 + LEAD(SUM(c/d), 2, 1 + SUM(c/d)) OVER (ORDER BY a) le2dp,
       1 + LAG(SUM(c/d), 2, 1 + SUM(c/d)) OVER (ORDER BY a) la2dp
       FROM t GROUP BY a,b;
--#
-- source: t/lead_lag.test:549
CREATE TABLE t1 (a int, b char(1), c varchar(1));
--#
-- source: t/lead_lag.test:550
INSERT INTO t1 VALUES (1,'s','k'),(NULL,'e','t'),(NULL,'w','i'),(2,'i','k');
--#
-- source: t/lead_lag.test:552
SELECT  LEAD(a, 7,'abc') OVER w1, LAG(a) OVER w1 FROM t1 WINDOW w1 AS (PARTITION BY a);
--#
-- source: t/lead_lag.test:554
SELECT  a, LEAD(a, 7, 'abc') over w1,
           LEAD(a, 2, 'abc') over w1
    FROM t1 WINDOW w1 AS (ORDER BY a ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING);
--#
-- source: t/lead_lag.test:558
SELECT  a, LEAD(a, 1, 'abc') OVER w1,
           LEAD(a, 2, 'abc') over w1
    FROM t1 WINDOW w1 AS (ORDER BY a ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING);
--#
-- source: t/lead_lag.test:575
CREATE VIEW v AS
SELECT LEAD(d, 2) OVER () FROM
 (SELECT 1 AS d UNION SELECT 2 UNION SELECT 3) dt;
--#
-- source: t/lead_lag.test:584
CREATE TABLE t1e(a int);
--#
-- source: t/lead_lag.test:585
INSERT INTO t1e VALUES(1),(2),(3),(3),(NULL);
--#
-- source: t/lead_lag.test:587
SELECT LEAD(a,2) over w1, LEAD(a,1) OVER w1 FROM t1e WINDOW w1 as ();
--#
-- source: t/lead_lag.test:589
SELECT LEAD(a,2) over w1, LEAD(a,0) OVER w1, LEAD(a,1) OVER w1 FROM t1e WINDOW w1 as ();
--#
-- source: t/lead_lag.test:590
DROP TABLE t1e;
--#
-- source: t/lead_lag.test:667
SELECT ((MAKETIME(((QUARTER('| !*c>*{/'))<=>
               (LAG(JSON_OBJECTAGG('key4',0x067c13d0d0d7d8c8d768aef7)
                    ,7)OVER())),'9236-05-27',0xe2a7d4))^(0x1109));
--#
-- source: t/lead_lag.test:670
SELECT ((LAG(JSON_MERGE_PATCH(1.755913e+308,'{ }'),246)OVER())<=(1));
--#
-- source: t/lead_lag.test:672
SELECT ((LAG(JSON_MERGE_PATCH(1.755913e+308,'{ }'),0)OVER())<=(1));
--#
-- source: t/lead_lag.test:673
SELECT ((QUOTE(JSON_KEYS(LEAD(JSON_KEYS(EXP(-15676),ABS('d0')),
                          162)OVER())))>=(CONNECTION_ID()));
--#
-- source: t/lead_lag.test:676
SELECT ((QUOTE(JSON_KEYS(LEAD(JSON_KEYS(EXP(-15676),ABS('d0')),
                          0)OVER())))>=(CONNECTION_ID()));
--#
-- source: t/lead_lag.test:678
SELECT JSON_LENGTH(LEAD(JSON_OBJECTAGG('key2','*B'),172)OVER());
--#
-- source: t/lead_lag.test:679
SELECT JSON_LENGTH(LEAD(JSON_OBJECTAGG('key2','*B'),0)OVER());
--#
-- source: t/lead_lag.test:693
SELECT LEAD(set_col) OVER w AS col1,
       LEAD(set_col, 1, set_col) OVER w AS col2,
       LEAD(set_col, 1, enum_col) OVER w AS col3,
       LEAD(set_col, 1, NULL) OVER w AS col4,
       LEAD(set_col, 1, '') OVER w AS col5,
       LEAD(NULL, 1, set_col) OVER w AS col6
FROM t WINDOW w AS (ORDER BY id) UNION SELECT 1, 2, 3, 4, 5, 6;
--#
-- source: t/lead_lag.test:702
SELECT LAG(set_col) OVER w AS col1,
       LAG(set_col, 1, set_col) OVER w AS col2,
       LAG(set_col, 1, enum_col) OVER w AS col3,
       LAG(set_col, 1, NULL) OVER w AS col4,
       LAG(set_col, 1, '') OVER w AS col5,
       LAG(NULL, 1, set_col) OVER w AS col6
FROM t WINDOW w AS (ORDER BY id) UNION SELECT 1, 2, 3, 4, 5, 6;
--#
-- source: t/lead_lag.test:711
SELECT LEAD(enum_col) OVER w AS col1,
       LEAD(enum_col, 1, enum_col) OVER w AS col2,
       LEAD(enum_col, 1, set_col) OVER w AS col3,
       LEAD(enum_col, 1, NULL) OVER w AS col4,
       LEAD(enum_col, 1, '') OVER w AS col5,
       LEAD(NULL, 1, enum_col) OVER w AS col6
FROM t WINDOW w AS (ORDER BY id) UNION SELECT 1, 2, 3, 4, 5, 6;
--#
-- source: t/lead_lag.test:720
SELECT LAG(enum_col) OVER w AS col1,
       LAG(enum_col, 1, enum_col) OVER w AS col2,
       LAG(enum_col, 1, set_col) OVER w AS col3,
       LAG(enum_col, 1, NULL) OVER w AS col4,
       LAG(enum_col, 1, '') OVER w AS col5,
       LAG(NULL, 1, enum_col) OVER w AS col6
FROM t WINDOW w AS (ORDER BY id) UNION SELECT 1, 2, 3, 4, 5, 6;
--#
-- source: t/library_privileges.test:70
CREATE TABLE t (col_a VARCHAR(2));
--#
-- source: t/library_privileges.test:71
INSERT INTO t (col_a) VALUES ('a1');
--#
-- source: t/library_privileges.test:72
INSERT INTO t (col_a) VALUES ('a2');
--#
-- source: t/library_privileges.test:111
CREATE FUNCTION lib_uses_both() RETURNS INT LANGUAGE JAVASCRIPT
AS $$
  return 42;
--#
-- source: t/library_privileges.test:114
$$;
--#
-- source: t/library_privileges.test:204
SELECT USER, PRIV, WITH_GRANT_OPTION FROM mysql.global_grants WHERE USER NOT LIKE 'mysql.%' AND USER NOT LIKE 'root';
--#
-- source: t/library_privileges.test:206
SELECT user, db, Routine_name, Routine_type, Proc_priv FROM mysql.procs_priv;
--#
-- source: t/library_privileges.test:208
SELECT * FROM mysql.db WHERE USER NOT LIKE 'mysql.%' AND USER NOT LIKE 'root';
--#
-- source: t/library_privileges.test:209
SELECT User, Select_priv, Insert_priv, Update_priv, Delete_priv, Create_priv, Drop_priv, Reload_priv, Shutdown_priv, Process_priv, File_priv,Grant_priv, References_priv, Index_priv, Alter_priv, Show_db_priv, Super_priv, Create_tmp_table_priv, Lock_tables_priv, Execute_priv, Repl_slave_priv, Repl_client_priv, Create_view_priv, Show_view_priv, Create_routine_priv, Alter_routine_priv, Create_user_priv, Event_priv, Trigger_priv, Create_tablespace_priv FROM mysql.user WHERE USER NOT LIKE 'mysql.%' AND USER NOT LIKE 'root';
--#
-- source: t/library_privileges.test:216
SELECT LIBRARY_SCHEMA, LIBRARY_NAME, LIBRARY_COMMENT FROM information_schema.libraries ORDER BY LIBRARY_SCHEMA, LIBRARY_NAME;
--#
-- source: t/library_privileges.test:220
SHOW LIBRARY CODE WHERE Db='db1' and Name='lib_foo';
--#
-- source: t/library_privileges.test:262
SELECT ROUTINE_SCHEMA, ROUTINE_NAME FROM information_schema.routines WHERE ROUTINE_SCHEMA = "db1" ORDER BY ROUTINE_SCHEMA, ROUTINE_NAME;
--#
-- source: t/library_privileges.test:268
SELECT LIBRARY_COMMENT FROM information_schema.libraries WHERE LIBRARY_SCHEMA='db1' AND LIBRARY_NAME='lib_uses_both';
--#
-- source: t/library_privileges.test:308
SELECT LIBRARY_COMMENT FROM information_schema.libraries WHERE LIBRARY_SCHEMA='db2' AND LIBRARY_NAME='lib_foo';
--#
-- source: t/library_privileges.test:318
SELECT ROUTINE_SCHEMA, ROUTINE_NAME, LIBRARY_SCHEMA, LIBRARY_NAME FROM INFORMATION_SCHEMA.ROUTINE_LIBRARIES WHERE ROUTINE_SCHEMA='db1' AND ROUTINE_NAME='lib_uses_both';
--#
-- source: t/library_privileges.test:514
SELECT user, db, Routine_name, Routine_type, Proc_priv FROM mysql.procs_priv WHERE Routine_name LIKE 'l_userCreates%';
--#
-- source: t/library_privileges.test:524
SELECT LIBRARY_SCHEMA, LIBRARY_NAME, LIBRARY_COMMENT FROM INFORMATION_SCHEMA.LIBRARIES ORDER BY LIBRARY_SCHEMA, LIBRARY_NAME;
--#
-- source: t/library_privileges.test:925
SELECT ROUTINE_NAME, LIBRARY_NAME FROM information_schema.routine_libraries WHERE ROUTINE_SCHEMA = 'db3' ORDER BY LIBRARY_SCHEMA, LIBRARY_NAME;
--#
-- source: t/library_privileges.test:984
SELECT * FROM information_schema.routine_libraries ORDER BY ROUTINE_SCHEMA, ROUTINE_NAME, LIBRARY_SCHEMA, LIBRARY_NAME;
--#
-- source: t/limit.test:6
INSERT INTO t1 VALUES(11),(12),(13),(14),(15),(16),(17),(18),(19);
--#
-- source: t/limit.test:10
INSERT INTO t2 VALUES(21),(22),(23),(24),(25),(26),(27);
--#
-- source: t/limit.test:12
SELECT * FROM t1 LIMIT 6;
--#
-- source: t/limit.test:14
SELECT * FROM t1 LIMIT 5 OFFSET 1;
--#
-- source: t/limit.test:19
(SELECT * FROM t1 LIMIT 7) ORDER BY a DESC LIMIT 4;
--#
-- source: t/limit.test:21
(SELECT * FROM t1 LIMIT 7 OFFSET 1) ORDER BY a DESC LIMIT 4 OFFSET 2;
--#
-- source: t/limit.test:23
(SELECT * FROM t1 ORDER BY a DESC LIMIT 7) ORDER BY a LIMIT 4;
--#
-- source: t/limit.test:25
(SELECT * FROM t1 ORDER BY a DESC LIMIT 7 OFFSET 1) ORDER BY a LIMIT 4 OFFSET 2;
--#
-- source: t/limit.test:27
SELECT * FROM t1 UNION SELECT * FROM t2 LIMIT 5;
--#
-- source: t/limit.test:29
SELECT * FROM t1 UNION SELECT * FROM t2 LIMIT 5 OFFSET 6;
--#
-- source: t/limit.test:31
SELECT * FROM t1 UNION SELECT * FROM t2 ORDER BY a LIMIT 5;
--#
-- source: t/limit.test:33
SELECT * FROM t1 UNION SELECT * FROM t2 ORDER BY a LIMIT 5 OFFSET 6;
--#
-- source: t/limit.test:35
SELECT * FROM t1 UNION ALL SELECT * FROM t2 LIMIT 5;
--#
-- source: t/limit.test:37
SELECT * FROM t1 UNION ALL SELECT * FROM t2 LIMIT 5 OFFSET 6;
--#
-- source: t/limit.test:39
SELECT * FROM t1 UNION ALL SELECT * FROM t2 ORDER BY a LIMIT 5;
--#
-- source: t/limit.test:41
SELECT * FROM t1 UNION ALL SELECT * FROM t2 ORDER BY a LIMIT 5 OFFSET 6;
--#
-- source: t/limit.test:43
(SELECT * FROM t1 LIMIT 5) UNION
SELECT * FROM t2
LIMIT 8;
--#
-- source: t/limit.test:47
(SELECT * FROM t1 LIMIT 5 OFFSET 4) UNION
SELECT * FROM t2
LIMIT 8 OFFSET 1;
--#
-- source: t/limit.test:51
(SELECT * FROM t1 ORDER BY a DESC LIMIT 5) UNION
SELECT * FROM t2
LIMIT 8;
--#
-- source: t/limit.test:55
(SELECT * FROM t1 ORDER BY a DESC LIMIT 5 OFFSET 4) UNION
SELECT * FROM t2
LIMIT 8 OFFSET 1;
--#
-- source: t/limit.test:59
(SELECT * FROM t1 LIMIT 5) UNION
SELECT * FROM t2
ORDER BY a LIMIT 8;
--#
-- source: t/limit.test:63
(SELECT * FROM t1 LIMIT 5 OFFSET 4) UNION
SELECT * FROM t2
ORDER BY a LIMIT 8 OFFSET 1;
--#
-- source: t/limit.test:67
(SELECT * FROM t1 ORDER BY a DESC LIMIT 5) UNION
SELECT * FROM t2
ORDER BY a LIMIT 8;
--#
-- source: t/limit.test:71
(SELECT * FROM t1 ORDER BY a DESC LIMIT 5 OFFSET 4) UNION
SELECT * FROM t2
ORDER BY a LIMIT 8 OFFSET 1;
