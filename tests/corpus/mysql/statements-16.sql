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
-- source: t/multi_update.test:211
UPDATE t1,t2 SET 1=2 WHERE t1.n=t2.n;
--#
-- source: t/multi_update.test:213
set timestamp=0;
--#
-- source: t/multi_update.test:217
insert into t1 values(1,1), (3,3);
--#
-- source: t/multi_update.test:219
UPDATE t2 left outer join t1 on t1.n=t2.n  SET t1.d=t2.d;
--#
-- source: t/multi_update.test:225
insert into t1 values(1,1),(1,2);
--#
-- source: t/multi_update.test:235
insert into t1 values(1,1),(3,2);
--#
-- source: t/multi_update.test:236
insert into t2 values(1,10),(1,20);
--#
-- source: t/multi_update.test:246
UPDATE t1 a ,t2 b SET a.d=b.d,b.d=30 WHERE a.n=b.n;
--#
-- source: t/multi_update.test:251
DELETE a, b  FROM t1 a,t2 b where a.n=b.n;
--#
-- source: t/multi_update.test:258
CREATE TABLE t1 ( broj int(4) unsigned NOT NULL default '0',  naziv char(25) NOT NULL default 'NEPOZNAT',  PRIMARY KEY  (broj));
--#
-- source: t/multi_update.test:259
INSERT INTO t1 VALUES (1,'jedan'),(2,'dva'),(3,'tri'),(4,'xxxxxxxxxx'),(5,'a'),(10,''),(11,''),(12,''),(13,'');
--#
-- source: t/multi_update.test:260
CREATE TABLE t2 ( broj int(4) unsigned NOT NULL default '0',  naziv char(25) NOT NULL default 'NEPOZNAT',  PRIMARY KEY  (broj));
--#
-- source: t/multi_update.test:261
INSERT INTO t2 VALUES (1,'jedan'),(2,'dva'),(3,'tri'),(4,'xxxxxxxxxx'),(5,'a');
--#
-- source: t/multi_update.test:262
CREATE TABLE t3 ( broj int(4) unsigned NOT NULL default '0',  naziv char(25) NOT NULL default 'NEPOZNAT',  PRIMARY KEY  (broj));
--#
-- source: t/multi_update.test:263
INSERT INTO t3 VALUES (1,'jedan'),(2,'dva');
--#
-- source: t/multi_update.test:264
update t1,t2 set t1.naziv="aaaa" where t1.broj=t2.broj;
--#
-- source: t/multi_update.test:265
update t1,t2,t3 set t1.naziv="bbbb", t2.naziv="aaaa" where t1.broj=t2.broj and t2.broj=t3.broj;
--#
-- source: t/multi_update.test:272
CREATE TABLE t1 (a int not null primary key, b int not null, key (b));
--#
-- source: t/multi_update.test:273
CREATE TABLE t2 (a int not null primary key, b int not null, key (b));
--#
-- source: t/multi_update.test:274
INSERT INTO t1 values (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9);
--#
-- source: t/multi_update.test:275
INSERT INTO t2 values (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9);
--#
-- source: t/multi_update.test:278
update t1,t2 set t1.a=t1.a+100;
--#
-- source: t/multi_update.test:283
update t1,t2 set t1.a=t1.a+100 where t1.a=101;
--#
-- source: t/multi_update.test:288
update t1,t2 set t1.b=t1.b+10 where t1.b=2;
--#
-- source: t/multi_update.test:293
update t1,t2 set t1.b=t1.b+2,t2.b=t1.b+10 where t1.b between 3 and 5 and t2.a=t1.a-100;
--#
-- source: t/multi_update.test:307
update t1,t2 set t1.b=t2.b, t1.a=t2.a where t1.a=t2.a and not exists (select * from t2 where t2.a > 10);
--#
-- source: t/multi_update.test:310
CREATE TABLE t3 (  KEY1 varchar(50) NOT NULL default '',  PARAM_CORR_DISTANCE_RUSH double default NULL,  PARAM_CORR_DISTANCE_GEM double default NULL,  PARAM_AVG_TARE double default NULL,  PARAM_AVG_NB_DAYS double default NULL,  PARAM_DEFAULT_PROP_GEM_SRVC varchar(50) default NULL,  PARAM_DEFAULT_PROP_GEM_NO_ETIK varchar(50) default NULL,  PARAM_SCENARIO_COSTS varchar(50) default NULL,  PARAM_DEFAULT_WAGON_COST double default NULL,  tmp int(11) default NULL,  PRIMARY KEY  (KEY1));
--#
-- source: t/multi_update.test:311
INSERT INTO t3 VALUES ('A',1,1,22,3.2,'R','R','BASE2',0.24,NULL);
--#
-- source: t/multi_update.test:312
create table t1 (A varchar(1));
--#
-- source: t/multi_update.test:313
insert into t1 values  ("A") ,("B"),("C"),("D");
--#
-- source: t/multi_update.test:314
create table t2(Z varchar(15));
--#
-- source: t/multi_update.test:315
insert into t2(Z)  select concat(a.a,b.a,c.a,d.a) from t1 as a, t1 as b, t1 as c, t1 as d;
--#
-- source: t/multi_update.test:316
update t2,t3 set Z =param_scenario_costs;
--#
-- source: t/multi_update.test:321
insert into t2 values (1,1), (3,1);
--#
-- source: t/multi_update.test:322
update t1 left join t2  on t1.a=t2.a set t1.b=2, t2.b=2 where t1.b=1 and t2.b=1 or t2.a is NULL;
--#
-- source: t/multi_update.test:323
select t1.a, t1.b,t2.a, t2.b from t1 left join t2  on t1.a=t2.a where t1.b=1 and t2.b=1 or t2.a is NULL;
--#
-- source: t/multi_update.test:330
create table t1 (a int not null auto_increment primary key, b int not null);
--#
-- source: t/multi_update.test:331
insert into t1 (b) values (1),(2),(3),(4);
--#
-- source: t/multi_update.test:332
update t1, t1 as t2 set t1.b=t2.b+1 where t1.a=t2.a;
--#
-- source: t/multi_update.test:338
create table t1(id1 smallint(5), field char(5));
--#
-- source: t/multi_update.test:339
create table t2(id2 smallint(5), field char(5));
--#
-- source: t/multi_update.test:341
insert into t1 values (1, 'a'), (2, 'aa');
--#
-- source: t/multi_update.test:342
insert into t2 values (1, 'b'), (2, 'bb');
--#
-- source: t/multi_update.test:347
update t2 inner join t1 on t1.id1=t2.id2
  set t2.field=t1.field
  where 0=1;
--#
-- source: t/multi_update.test:350
update t2, t1 set t2.field=t1.field
  where t1.id1=t2.id2 and 0=1;
--#
-- source: t/multi_update.test:353
delete t1, t2 from t2 inner join t1 on t1.id1=t2.id2
  where 0=1;
--#
-- source: t/multi_update.test:355
delete t1, t2 from t2,t1
  where t1.id1=t2.id2 and 0=1;
--#
-- source: t/multi_update.test:366
DELETE t1 FROM t1, t2 AS t3;
--#
-- source: t/multi_update.test:367
DELETE t4 FROM t1, t1 AS t4;
--#
-- source: t/multi_update.test:368
DELETE t3 FROM t1 AS t3, t1 AS t4;
--#
-- source: t/multi_update.test:370
DELETE t1 FROM t1 AS t3, t2 AS t4;
--#
-- source: t/multi_update.test:371
INSERT INTO t1 values (1),(2);
--#
-- source: t/multi_update.test:372
INSERT INTO t2 values (1),(2);
--#
-- source: t/multi_update.test:373
DELETE t1 FROM t1 AS t2, t2 AS t1 where t1.a=t2.a and t1.a=1;
--#
-- source: t/multi_update.test:376
DELETE t2 FROM t1 AS t2, t2 AS t1 where t1.a=t2.a and t1.a=2;
--#
-- source: t/multi_update.test:384
create table `t1` (`p_id` int(10) unsigned NOT NULL auto_increment, `p_code` varchar(20) NOT NULL default '', `p_active` tinyint(1) unsigned NOT NULL default '1', PRIMARY KEY (`p_id`) );
--#
-- source: t/multi_update.test:385
create table `t2` (`c2_id` int(10) unsigned NOT NULL auto_increment, `c2_p_id` int(10) unsigned NOT NULL default '0', `c2_note` text NOT NULL, `c2_active` tinyint(1) unsigned NOT NULL default '1', PRIMARY KEY (`c2_id`), KEY `c2_p_id` (`c2_p_id`) );
--#
-- source: t/multi_update.test:386
insert into t1 values (0,'A01-Comp',1);
--#
-- source: t/multi_update.test:387
insert into t1 values (0,'B01-Comp',1);
--#
-- source: t/multi_update.test:388
insert into t2 values (0,1,'A Note',1);
--#
-- source: t/multi_update.test:389
update t1 left join t2 on p_id = c2_p_id set c2_note = 'asdf-1' where p_id = 2;
--#
-- source: t/multi_update.test:403
create table mysqltest.t1 (a int, b int, primary key (a));
--#
-- source: t/multi_update.test:404
create table mysqltest.t2 (a int, b int, primary key (a));
--#
-- source: t/multi_update.test:405
create table mysqltest.t3 (a int, b int, primary key (a));
--#
-- source: t/multi_update.test:407
grant select on mysqltest.* to mysqltest_1@localhost;
--#
-- source: t/multi_update.test:408
grant update on mysqltest.t1 to mysqltest_1@localhost;
--#
-- source: t/multi_update.test:411
update t1, t2 set t1.b=1 where t1.a=t2.a;
--#
-- source: t/multi_update.test:412
update t1, t2 set t1.b=(select t3.b from t3 where t1.a=t3.a) where t1.a=t2.a;
--#
-- source: t/multi_update.test:425
create table t1 (a int, primary key (a));
--#
-- source: t/multi_update.test:426
create table t2 (a int, primary key (a));
--#
-- source: t/multi_update.test:427
create table t3 (a int, primary key (a));
--#
-- source: t/multi_update.test:429
delete t1,t3 from t1,t2 where t1.a=t2.a and t2.a=(select t3.a from t3 where t1.a=t3.a);
--#
-- source: t/multi_update.test:435
create table t1 (col1 int);
--#
-- source: t/multi_update.test:436
create table t2 (col1 int);
--#
-- source: t/multi_update.test:438
update t1,t2 set t1.col1 = (select max(col1) from t1) where t1.col1 = t2.col1;
--#
-- source: t/multi_update.test:440
delete t1 from t1,t2 where t1.col1 < (select max(col1) from t1) and t1.col1 = t2.col1;
--#
-- source: t/multi_update.test:445
create table t1 (
  aclid bigint not null primary key,
  status tinyint(1) not null
) engine = innodb;
--#
-- source: t/multi_update.test:450
create table t2 (
  refid bigint not null primary key,
  aclid bigint, index idx_acl(aclid)
) engine = innodb;
--#
-- source: t/multi_update.test:455
insert into t2 values(1,null);
--#
-- source: t/multi_update.test:456
delete t2, t1 from t2 left join t1 on (t2.aclid=t1.aclid) where t2.refid='1';
--#
-- source: t/multi_update.test:465
delete from t1,t2 using t1,t2 where t1.a=(select a from t1);
--#
-- source: t/multi_update.test:473
create table t1 ( c char(8) not null ) engine=innodb;
--#
-- source: t/multi_update.test:476
insert into t1 values ('0'),('1'),('2'),('3'),('4'),('5'),('6'),('7'),('8'),('9');
--#
-- source: t/multi_update.test:477
insert into t1 values ('A'),('B'),('C'),('D'),('E'),('F');
--#
-- source: t/multi_update.test:479
alter table t1 add b char(8) not null;
--#
-- source: t/multi_update.test:480
alter table t1 add a char(8) not null;
--#
-- source: t/multi_update.test:481
alter table t1 add primary key (a,b,c);
--#
-- source: t/multi_update.test:482
update t1 set a=c, b=c;
--#
-- source: t/multi_update.test:487
delete t1,t2 from t2,t1 where t1.a<'B' and t2.b=t1.b;
--#
-- source: t/multi_update.test:517
insert into t1 values (1, 2), (2, 3), (3, 4);
--#
-- source: t/multi_update.test:519
insert into t2 values (10), (20), (30);
--#
-- source: t/multi_update.test:520
create view v1 as select a as b, a/10 as a from t2;
--#
-- source: t/multi_update.test:568
create table t1 (i1 int, i2 int, i3 int);
--#
-- source: t/multi_update.test:569
create table t2 (id int, c1 varchar(20), c2 varchar(20));
--#
-- source: t/multi_update.test:570
insert into t1 values (1,5,10),(3,7,12),(4,5,2),(9,10,15),(2,2,2);
--#
-- source: t/multi_update.test:571
insert into t2 values (9,"abc","def"),(5,"opq","lmn"),(2,"test t","t test");
--#
-- source: t/multi_update.test:572
select * from t1 order by i1;
--#
-- source: t/multi_update.test:574
update t1,t2 set t1.i2=15, t2.c2="ppc" where t1.i1=t2.id;
--#
-- source: t/multi_update.test:576
select * from t2 order by id;
--#
-- source: t/multi_update.test:581
create table t1 (i1 int auto_increment not null, i2 int, i3 int, primary key (i1));
--#
-- source: t/multi_update.test:582
create table t2 (id int auto_increment not null, c1 varchar(20), c2 varchar(20), primary key(id));
--#
-- source: t/multi_update.test:603
CREATE TABLE t1 (a int, PRIMARY KEY (a));
--#
-- source: t/multi_update.test:604
CREATE TABLE t2 (a int, PRIMARY KEY (a));
--#
-- source: t/multi_update.test:605
CREATE TABLE t3 (a int, PRIMARY KEY (a));
--#
-- source: t/multi_update.test:606
create trigger trg_del_t3 before  delete on t3 for each row insert into t1 values (1);
--#
-- source: t/multi_update.test:608
insert into t2 values (1),(2);
--#
-- source: t/multi_update.test:609
insert into t3 values (1),(2);
--#
-- source: t/multi_update.test:620
select count(*) from t1  ;
--#
-- source: t/multi_update.test:621
select count(*) from t3  ;
--#
-- source: t/multi_update.test:634
CREATE TABLE t1( a INT, KEY( a ) );
--#
-- source: t/multi_update.test:636
SET SESSION sql_safe_updates = 1;
--#
-- source: t/multi_update.test:639
UPDATE IGNORE t1, t1 t1a SET t1.a = 1 WHERE t1a.a = 1;
--#
-- source: t/multi_update.test:648
SET SESSION sql_safe_updates = 0;
--#
-- source: t/multi_update.test:655
CREATE TABLE t3 ( a INT );
--#
-- source: t/multi_update.test:666
SET SESSION sql_safe_updates = DEFAULT;
--#
-- source: t/multi_update.test:667
set @@optimizer_switch=@optimizer_switch_saved;
--#
-- source: t/multi_update.test:679
CREATE FUNCTION f1 () RETURNS BLOB RETURN '2011-01-01';
--#
-- source: t/multi_update.test:681
INSERT INTO t1 VALUES('2001-01-01');
--#
-- source: t/multi_update.test:686
CREATE TABLE t1(a TEXT, FULLTEXT(a)) engine = blackhole;
--#
-- source: t/multi_update.test:696
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 INT) ENGINE=InnoDB;
--#
-- source: t/multi_update.test:697
CREATE TABLE t2 (f1 INT PRIMARY KEY, f2 INT) ENGINE=InnoDB;
--#
-- source: t/multi_update.test:698
INSERT INTO t1 VALUES (5, 7);
--#
-- source: t/multi_update.test:699
INSERT INTO t2 VALUES (6, 97);
--#
-- source: t/multi_update.test:701
CREATE ALGORITHM = MERGE VIEW v1 AS 
SELECT a2.f1 AS f1, a2.f2 AS f2
FROM t1 AS a1 JOIN t2 AS a2 ON a1.f2 > a2.f1 
WITH LOCAL CHECK OPTION;
--#
-- source: t/multi_update.test:707
UPDATE v1 SET f1 = 1;
--#
-- source: t/multi_update.test:721
CREATE TABLE t1 (id INT PRIMARY KEY);
--#
-- source: t/multi_update.test:725
UPDATE IGNORE t1, (SELECT 1 AS duplicate_id) AS t2 SET t1.id=t2.duplicate_id;
--#
-- source: t/multi_update.test:737
CREATE VIEW v AS SELECT t1.a FROM t1,t1 q;
--#
-- source: t/multi_update.test:740
UPDATE v SET a=1 ORDER BY a;
--#
-- source: t/multi_update.test:742
UPDATE v SET a=1 LIMIT 3;
--#
-- source: t/multi_update.test:750
CREATE TABLE t1 (f1 INTEGER PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: t/multi_update.test:751
CREATE TABLE t2 (f1 INTEGER PRIMARY KEY, f2 INTEGER) ENGINE=InnoDB;
--#
-- source: t/multi_update.test:752
CREATE TABLE t3 (f1 INTEGER) ENGINE=INNODB;
--#
-- source: t/multi_update.test:755
INSERT INTO t2 VALUES (1, 1), (2, 2);
--#
-- source: t/multi_update.test:758
CREATE VIEW v2 AS 
SELECT * FROM t2 WHERE f2 IN (SELECT f1 FROM t3)
WITH CHECK OPTION;
--#
-- source: t/multi_update.test:762
SELECT * FROM t1 JOIN v2 ON t1.f1=v2.f1;
--#
-- source: t/multi_update.test:764
UPDATE t1 JOIN v2 ON t1.f1=v2.f1
SET f2 = f2 + 1
WHERE t1.f1=1;
--#
-- source: t/multi_update.test:769
UPDATE t1 JOIN v2 ON t1.f1=v2.f1
SET f2 = f2 + 1
WHERE t1.f1=2;
--#
-- source: t/multi_update.test:782
CREATE TABLE t1 (c1 INTEGER, c2 INTEGER, KEY(c1));
--#
-- source: t/multi_update.test:783
CREATE TABLE t2 (c1 INTEGER, c2 INTEGER);
--#
-- source: t/multi_update.test:784
CREATE TABLE t3 (c1 INTEGER, c2 INTEGER);
--#
-- source: t/multi_update.test:785
INSERT INTO t1 VALUES(1,1),(2,2),(3,3),(4,4),(5,5);
--#
-- source: t/multi_update.test:786
INSERT INTO t2 VALUES(11,1),(12,1),(13,1),(14,2),(15,6);
--#
-- source: t/multi_update.test:787
INSERT INTO t3 VALUES(21,11),(22,11),(23,13),(24,14),(25,15);
--#
-- source: t/multi_update.test:801
SELECT enabled FROM performance_schema.setup_instruments
    WHERE name = 'wait/lock/metadata/sql/mdl';
--#
-- source: t/multi_update.test:805
UPDATE performance_schema.setup_instruments, (SELECT 1) AS dt
    SET enabled = 'NO' WHERE name = 'wait/lock/metadata/sql/mdl';
--#
-- source: t/multi_update.test:825
UPDATE t1 STRAIGHT_JOIN performance_schema.setup_instruments
    SET t1.b = 2 WHERE t1.a = 1 AND name = 'wait/lock/metadata/sql/mdl';
--#
-- source: t/multi_update.test:832
UPDATE performance_schema.setup_instruments STRAIGHT_JOIN t1
    SET t1.b = 3 WHERE t1.a = 1 AND name = 'wait/lock/metadata/sql/mdl';
--#
-- source: t/multi_update.test:845
PREPARE s FROM 'UPDATE t1, (SELECT 1 FROM DUAL) AS dt SET a=a+1';
--#
-- source: t/multi_update.test:847
SELECT ROW_COUNT();
--#
-- source: t/multi_update2.test:21
SET @aux = @@session.debug;
--#
-- source: t/multi_update2.test:40
CREATE TABLE t1 ( a INT NOT NULL, b INT NOT NULL) ;
--#
-- source: t/multi_update2.test:43
INSERT INTO t1 VALUES (1,1),(2,2),(3,3),(4,4);
--#
-- source: t/multi_update2.test:45
set @d=4;
--#
-- source: t/multi_update2.test:54
ALTER TABLE t1 ADD INDEX i1(a);
--#
-- source: t/multi_update2.test:55
DELETE FROM t1 WHERE a > 2000000;
--#
-- source: t/multi_update2.test:59
SELECT 't2 rows before small delete', COUNT(*) FROM t1;
--#
-- source: t/multi_update2.test:60
DELETE t1,t2 FROM t1,t2 WHERE t1.b=t2.a AND t1.a < 2;
--#
-- source: t/multi_update2.test:61
SELECT 't2 rows after small delete', COUNT(*) FROM t2;
--#
-- source: t/multi_update2.test:62
SELECT 't1 rows after small delete', COUNT(*) FROM t1;
--#
-- source: t/multi_update2.test:66
DELETE t1,t2 FROM t1,t2 WHERE t1.b=t2.a AND t1.a < 100*1000;
--#
-- source: t/multi_update2.test:67
SELECT 't2 rows after big delete', COUNT(*) FROM t2;
--#
-- source: t/multi_update2.test:68
SELECT 't1 rows after big delete', COUNT(*) FROM t1;
--#
-- source: t/multi_update_innodb.test:9
CREATE TABLE t1(
  pk INT,
  a INT,
  b INT,
  PRIMARY KEY (pk)
) ENGINE=InnoDB;
--#
-- source: t/multi_update_innodb.test:16
INSERT INTO t1 VALUES (0,0,0);
--#
-- source: t/multi_update_innodb.test:18
UPDATE t1 AS A, t1 AS B SET A.pk = 1, B.a = 2;
--#
-- source: t/multi_update_innodb.test:23
UPDATE v1 AS A, t1 AS B SET A.pk = 1, B.a = 2;
--#
-- source: t/multi_update_innodb.test:26
UPDATE t1 AS A, t1 AS B SET A.a = 1, B.b = 2;
--#
-- source: t/multi_update_innodb.test:40
CREATE TABLE t1 ( 
  col_int_key int, 
  pk int, 
  col_int int, 
  key(col_int_key), 
  primary key (pk)
) ENGINE=InnoDB;
--#
-- source: t/multi_update_innodb.test:50
CREATE TABLE t2 ( 
  col_int_key int, 
  pk_1 int, 
  pk_2 int, 
  col_int int, 
  key(col_int_key), 
  primary key (pk_1,pk_2)
) ENGINE=InnoDB;
--#
-- source: t/multi_update_innodb.test:58
INSERT INTO t2 VALUES (1,2,3,4);
--#
-- source: t/multi_update_innodb.test:62
UPDATE t1 AS A NATURAL JOIN t1 B SET A.pk=5,B.pk=7;
--#
-- source: t/multi_update_innodb.test:68
UPDATE t2 AS A NATURAL JOIN t2 B SET A.pk_1=5,B.pk_1=7;
--#
-- source: t/multi_update_innodb.test:71
UPDATE t2 AS A NATURAL JOIN t2 B SET A.pk_2=10,B.pk_2=11;
--#
-- source: t/multi_update_innodb.test:83
CREATE TABLE table_11757486 (field1 tinyint) ENGINE=INNODB;
--#
-- source: t/multi_update_innodb.test:84
INSERT INTO table_11757486 VALUES (0),(0);
--#
-- source: t/multi_update_innodb.test:85
SET SESSION SQL_MODE=default;
--#
-- source: t/multi_update_innodb.test:92
DROP TABLE table_11757486;
--#
-- source: t/multi_update_innodb.test:98
CREATE TABLE t1(c1 INT) ENGINE=INNODB;
--#
-- source: t/multi_update_innodb.test:99
INSERT INTO t1 VALUES (0),(0),(1);
--#
-- source: t/multi_update_innodb.test:100
CREATE TABLE t2(b INT) ENGINE=INNODB;
--#
-- source: t/multi_update_innodb.test:101
INSERT INTO t2 VALUES(0),(0);
--#
-- source: t/multi_update_innodb.test:109
SET @old_buf_result=@@sql_buffer_result;
--#
-- source: t/multi_update_innodb.test:110
SET sql_buffer_result=ON;
--#
-- source: t/multi_update_innodb.test:114
SET sql_buffer_result=@old_buf_result;
--#
-- source: t/multi_update_innodb.test:126
CREATE TABLE t1 (c1 CHAR(255) NOT NULL);
--#
-- source: t/multi_update_innodb.test:127
CREATE TABLE t2 (c1 CHAR(255) NOT NULL, c2 CHAR(255) NOT NULL,
                 c3 CHAR(255) NOT NULL,  PRIMARY KEY (c1, c2, c3));
--#
-- source: t/multi_update_innodb.test:129
INSERT INTO t1 VALUES ('x'), ('x');
--#
-- source: t/multi_update_innodb.test:130
INSERT INTO t2 VALUES ('x', '', '');
--#
-- source: t/multi_update_innodb.test:131
UPDATE t1, t2 SET t2.c2 = 'y', t2.c3 = 'y' WHERE t2.c1 = t1.c1;
--#
-- source: t/multi_update_innodb.test:141
CREATE TABLE t1(c1 VARCHAR(350), c2 VARCHAR(350),
                c3 INT, PRIMARY KEY(c1,c2)) charset=utf8mb4;
--#
-- source: t/multi_update_innodb.test:148
INSERT INTO t1 VALUES ('a','a',1);
--#
-- source: t/multi_update_innodb.test:149
INSERT INTO t1 VALUES ('a','b',2);
--#
-- source: t/multi_update_innodb.test:150
INSERT INTO t1 VALUES ('a','c',3);
--#
-- source: t/multi_update_innodb.test:151
INSERT INTO t1 VALUES ('a','d',4);
--#
-- source: t/multi_update_innodb.test:152
INSERT INTO t1 VALUES ('a','e',5);
--#
-- source: t/multi_update_innodb.test:153
INSERT INTO t1 VALUES ('a','f',6);
--#
-- source: t/multi_update_innodb.test:154
INSERT INTO t1 VALUES ('a','g',7);
--#
-- source: t/multi_update_innodb.test:155
INSERT INTO t1 VALUES ('a','h',8);
--#
-- source: t/multi_update_innodb.test:156
INSERT INTO t1 VALUES ('a','i',9);
--#
-- source: t/multi_update_innodb.test:157
INSERT INTO t1 VALUES ('a','j',10);
--#
-- source: t/multi_update_innodb.test:158
INSERT INTO t1 VALUES ('a','k',11);
--#
-- source: t/multi_update_innodb.test:161
SET @@SESSION.tmp_table_size=1024;
--#
-- source: t/multi_update_innodb.test:162
SET @@SESSION.internal_tmp_mem_storage_engine=MEMORY;
--#
-- source: t/multi_update_innodb.test:163
UPDATE t1 a, t1 b SET a.c3=22 WHERE a.c1 = b.c1;
--#
-- source: t/multi_update_innodb.test:164
SELECT COUNT(*) FROM t1 WHERE c3=22;
--#
-- source: t/multi_update_innodb.test:166
SET @@SESSION.tmp_table_size=DEFAULT;
--#
-- source: t/multi_update_innodb.test:167
SET @@SESSION.internal_tmp_mem_storage_engine=DEFAULT;
--#
-- source: t/multi_update_myisam.test:14
CREATE TABLE t1(
  pk INT,
  a INT,
  PRIMARY KEY (pk)
) ENGINE=MyISAM;
--#
-- source: t/multi_update_myisam.test:20
INSERT INTO t1 VALUES (0,0);
--#
-- source: t/multi_update_myisam.test:35
CREATE TABLE t1 (
  col_int_key int,
  pk int,
  col_int int,
  key(col_int_key),
  primary key (pk)
) ENGINE=MyISAM;
--#
-- source: t/multi_update_myisam.test:45
CREATE TABLE t2 (
  col_int_key int,
  pk_1 int,
  pk_2 int,
  col_int int,
  key(col_int_key),
  primary key (pk_1,pk_2)
) ENGINE=MyISAM;
--#
-- source: t/multi_update_myisam.test:76
CREATE TABLE table_11757486 (field1 tinyint) ENGINE=MYISAM;
--#
-- source: t/multi_update_myisam.test:92
CREATE TABLE `t1` (
  `a` int(11) NOT NULL auto_increment,
  `b` int(11) default NULL,
  PRIMARY KEY  (`a`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 ;
--#
-- source: t/multi_update_myisam.test:98
CREATE TABLE `t2` (
  `a` int(11) NOT NULL auto_increment,
  `b` int(11) default NULL,
  PRIMARY KEY  (`a`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 ;
--#
-- source: t/multi_update_myisam.test:105
set @sav_binlog_format=  @@session.binlog_format;
--#
-- source: t/multi_update_myisam.test:106
set @@session.binlog_format= mixed;
--#
-- source: t/multi_update_myisam.test:110
insert into t1 values (1,1),(2,2);
--#
-- source: t/multi_update_myisam.test:111
insert into t2 values (1,1),(4,4);
--#
-- source: t/multi_update_myisam.test:114
UPDATE t2,t1 SET t2.a=t1.a+2;
--#
-- source: t/multi_update_myisam.test:116
select * from t2  ;
--#
-- source: t/multi_update_myisam.test:122
delete from t2;
--#
-- source: t/multi_update_myisam.test:123
insert into t1 values (1,2),(3,4),(4,4);
--#
-- source: t/multi_update_myisam.test:124
insert into t2 values (1,2),(3,4),(4,4);
--#
-- source: t/multi_update_myisam.test:127
UPDATE t2,t1  SET t2.a=t2.b where t2.a=t1.a;
--#
-- source: t/multi_update_myisam.test:132
set @@session.binlog_format= @sav_binlog_format;
--#
-- source: t/multi_update_myisam.test:136
CREATE TABLE t1 (
  pk int NOT NULL,
  col_int int DEFAULT NULL,
  PRIMARY KEY (pk)
) ENGINE=MyISAM;
--#
-- source: t/multi_update_myisam.test:142
INSERT INTO t1 VALUES (2,9), (6,NULL), (0,7);
--#
-- source: t/multi_update_myisam.test:144
PREPARE s FROM
'UPDATE t1 AS a NATURAL JOIN t1 AS b SET a.col_int = 9, b.col_int = 9';
--#
-- source: t/multi_update_tiny_hash.test:23
CREATE TABLE t1 (ID INT);
--#
-- source: t/multi_update_tiny_hash.test:24
CREATE TABLE t2 (ID INT,
  s1 TEXT, s2 TEXT, s3 VARCHAR(10), s4 TEXT, s5 VARCHAR(10));
--#
-- source: t/multi_update_tiny_hash.test:28
INSERT INTO t2 VALUES (1,'test', 'test', 'test', 'test', 'test'),
                      (2,'test', 'test', 'test', 'test', 'test');
--#
-- source: t/multi_update_tiny_hash.test:31
SELECT * FROM t1 LEFT JOIN t2 USING(ID);
--#
-- source: t/multi_update_tiny_hash.test:32
UPDATE t1 LEFT JOIN t2 USING(ID) SET s1 = 'changed';
--#
-- source: t/multi_update_tiny_hash.test:33
UPDATE t1 JOIN t2 USING(ID) SET s2 = 'changed';
--#
-- source: t/multi_update_tiny_hash.test:34
UPDATE t1 LEFT JOIN t2 USING(ID) SET s3 = 'changed';
--#
-- source: t/multi_update_tiny_hash.test:35
UPDATE t1 LEFT JOIN t2 USING(ID) SET s4 = 'changed', s5 = 'changed';
--#
-- source: t/multi_update_tiny_hash.test:44
CREATE TABLE t1 (id INT NOT NULL AUTO_INCREMENT PRIMARY KEY);
--#
-- source: t/multi_update_tiny_hash.test:45
CREATE TABLE t2 (id INT, s1 CHAR(255));
--#
-- source: t/multi_update_tiny_hash.test:48
INSERT INTO t1 VALUES (0), (0), (0), (0), (0), (0), (0), (0);
--#
-- source: t/multi_update_tiny_hash.test:55
UPDATE t1 LEFT JOIN t2 USING(id) SET s1 = 'b';
--#
-- source: t/multi_update_tiny_hash.test:57
SELECT DISTINCT s1 FROM t1 LEFT JOIN t2 USING(id);
--#
-- source: t/multiaddress_bind.test:37
SELECT @@global.bind_address;
--#
-- source: t/myisam-blob.test:20
CREATE TABLE t1 (data LONGBLOB) ENGINE=myisam;
--#
-- source: t/myisam-blob.test:21
INSERT INTO t1 (data) VALUES (NULL);
--#
-- source: t/myisam-blob.test:22
UPDATE t1 set data=repeat('a',18*1024*1024);
--#
-- source: t/myisam-blob.test:23
select length(data) from t1;
--#
-- source: t/myisam-blob.test:24
delete from t1 where left(data,1)='a';
--#
-- source: t/myisam-blob.test:27
INSERT INTO t1 (data) VALUES (repeat('a',1*1024*1024));
--#
-- source: t/myisam-blob.test:28
INSERT INTO t1 (data) VALUES (repeat('b',16*1024*1024-1024));
--#
-- source: t/myisam-blob.test:29
delete from t1 where left(data,1)='b';
--#
-- source: t/myisam-blob.test:35
UPDATE t1 set data=repeat('c',17*1024*1024);
--#
-- source: t/myisam-blob.test:37
delete from t1 where left(data,1)='c';
--#
-- source: t/myisam-blob.test:40
INSERT INTO t1 set data=repeat('a',18*1024*1024);
--#
-- source: t/myisam-blob.test:42
alter table t1 modify data blob;
--#
-- source: t/myisam-blob.test:46
CREATE TABLE t1 (data BLOB) ENGINE=myisam;
--#
-- source: t/myisam-blob.test:48
UPDATE IGNORE t1 set data=repeat('a',18*1024*1024);
--#
-- source: t/myisam.test:11
CALL mtr.add_suppression("Enabling keys got errno");
--#
-- source: t/myisam.test:22
SET @default_table_open_cache = @@table_open_cache;
--#
-- source: t/myisam.test:27
CREATE TABLE t1 (
  STRING_DATA char(255) default NULL,
  KEY string_data (STRING_DATA)
) charset latin1 ENGINE=MyISAM;
--#
-- source: t/myisam.test:32
INSERT INTO t1 VALUES ('AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA');
--#
-- source: t/myisam.test:33
INSERT INTO t1 VALUES ('DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD');
--#
-- source: t/myisam.test:34
INSERT INTO t1 VALUES ('FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF');
--#
-- source: t/myisam.test:35
INSERT INTO t1 VALUES ('FGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGG');
--#
-- source: t/myisam.test:36
INSERT INTO t1 VALUES ('HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH');
--#
-- source: t/myisam.test:37
INSERT INTO t1 VALUES ('WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW');
--#
-- source: t/myisam.test:45
create table t1 (a tinyint not null auto_increment, b blob not null, primary key (a));
--#
-- source: t/myisam.test:50
SET SQL_WARNINGS=0;
--#
-- source: t/myisam.test:61
delete from t1 where (a & 1);
--#
-- source: t/myisam.test:71
create table t1 (a int not null auto_increment, b int not null, primary key (a), index(b));
--#
-- source: t/myisam.test:72
insert into t1 (b) values (1),(2),(2),(2),(2);
--#
-- source: t/myisam.test:85
create table t1 (a int not null, b int not null, c int not null, primary key (a),key(b)) engine=myisam;
--#
-- source: t/myisam.test:86
insert into t1 values (3,3,3),(1,1,1),(2,2,2),(4,4,4);
--#
-- source: t/myisam.test:87
explain select * from t1 order by a;
--#
-- source: t/myisam.test:88
explain select * from t1 order by b;
--#
-- source: t/myisam.test:89
explain select * from t1 order by c;
--#
-- source: t/myisam.test:90
explain select a from t1 order by a;
--#
-- source: t/myisam.test:91
explain select b from t1 order by b;
--#
-- source: t/myisam.test:92
explain select a,b from t1 order by b;
--#
-- source: t/myisam.test:93
explain select a,b from t1;
--#
-- source: t/myisam.test:94
explain select a,b,c from t1;
--#
-- source: t/myisam.test:112
create table t1 ( t1 char(255), key(t1(250)));
--#
-- source: t/myisam.test:113
insert t1 values ('137513751375137513751375137513751375137569516951695169516951695169516951695169');
--#
-- source: t/myisam.test:114
insert t1 values ('178417841784178417841784178417841784178403420342034203420342034203420342034203');
--#
-- source: t/myisam.test:115
insert t1 values ('213872387238723872387238723872387238723867376737673767376737673767376737673767');
--#
-- source: t/myisam.test:116
insert t1 values ('242624262426242624262426242624262426242607890789078907890789078907890789078907');
--#
-- source: t/myisam.test:117
insert t1 values ('256025602560256025602560256025602560256011701170117011701170117011701170117011');
--#
-- source: t/myisam.test:118
insert t1 values ('276027602760276027602760276027602760276001610161016101610161016101610161016101');
--#
-- source: t/myisam.test:119
insert t1 values ('281528152815281528152815281528152815281564956495649564956495649564956495649564');
--#
-- source: t/myisam.test:120
insert t1 values ('292129212921292129212921292129212921292102100210021002100210021002100210021002');
--#
-- source: t/myisam.test:121
insert t1 values ('380638063806380638063806380638063806380634483448344834483448344834483448344834');
--#
-- source: t/myisam.test:122
insert t1 values ('411641164116411641164116411641164116411616301630163016301630163016301630163016');
--#
-- source: t/myisam.test:123
insert t1 values ('420842084208420842084208420842084208420899889988998899889988998899889988998899');
--#
-- source: t/myisam.test:124
insert t1 values ('438443844384438443844384438443844384438482448244824482448244824482448244824482');
--#
-- source: t/myisam.test:125
insert t1 values ('443244324432443244324432443244324432443239613961396139613961396139613961396139');
--#
-- source: t/myisam.test:126
insert t1 values ('485448544854485448544854485448544854485477847784778477847784778477847784778477');
--#
-- source: t/myisam.test:127
insert t1 values ('494549454945494549454945494549454945494555275527552755275527552755275527552755');
--#
-- source: t/myisam.test:128
insert t1 values ('538647864786478647864786478647864786478688918891889188918891889188918891889188');
--#
-- source: t/myisam.test:129
insert t1 values ('565556555655565556555655565556555655565554845484548454845484548454845484548454');
--#
-- source: t/myisam.test:130
insert t1 values ('607860786078607860786078607860786078607856665666566656665666566656665666566656');
--#
-- source: t/myisam.test:131
insert t1 values ('640164016401640164016401640164016401640141274127412741274127412741274127412741');
--#
-- source: t/myisam.test:132
insert t1 values ('719471947194719471947194719471947194719478717871787178717871787178717871787178');
--#
-- source: t/myisam.test:133
insert t1 values ('742574257425742574257425742574257425742549604960496049604960496049604960496049');
--#
-- source: t/myisam.test:134
insert t1 values ('887088708870887088708870887088708870887035963596359635963596359635963596359635');
--#
-- source: t/myisam.test:135
insert t1 values ('917791779177917791779177917791779177917773857385738573857385738573857385738573');
--#
-- source: t/myisam.test:136
insert t1 values ('933293329332933293329332933293329332933278987898789878987898789878987898789878');
--#
-- source: t/myisam.test:137
insert t1 values ('963896389638963896389638963896389638963877807780778077807780778077807780778077');
--#
-- source: t/myisam.test:138
delete from t1 where t1>'2';
--#
-- source: t/myisam.test:139
insert t1 values ('70'), ('84'), ('60'), ('20'), ('76'), ('89'), ('49'), ('50'),
('88'), ('61'), ('42'), ('98'), ('39'), ('30'), ('25'), ('66'), ('61'), ('48'),
('80'), ('84'), ('98'), ('19'), ('91'), ('42'), ('47');
--#
-- source: t/myisam.test:150
create table t1 (i1 int, i2 int, i3 int, i4 int, i5 int, i6 int, i7 int, i8
int, i9 int, i10 int, i11 int, i12 int, i13 int, i14 int, i15 int, i16 int, i17
int, i18 int, i19 int, i20 int, i21 int, i22 int, i23 int, i24 int, i25 int,
i26 int, i27 int, i28 int, i29 int, i30 int, i31 int, i32 int, i33 int, i34
int, i35 int, i36 int, i37 int, i38 int, i39 int, i40 int, i41 int, i42 int,
i43 int, i44 int, i45 int, i46 int, i47 int, i48 int, i49 int, i50 int, i51
int, i52 int, i53 int, i54 int, i55 int, i56 int, i57 int, i58 int, i59 int,
i60 int, i61 int, i62 int, i63 int, i64 int, i65 int, i66 int, i67 int, i68
int, i69 int, i70 int, i71 int, i72 int, i73 int, i74 int, i75 int, i76 int,
i77 int, i78 int, i79 int, i80 int, i81 int, i82 int, i83 int, i84 int, i85
int, i86 int, i87 int, i88 int, i89 int, i90 int, i91 int, i92 int, i93 int,
i94 int, i95 int, i96 int, i97 int, i98 int, i99 int, i100 int, i101 int, i102
int, i103 int, i104 int, i105 int, i106 int, i107 int, i108 int, i109 int, i110
int, i111 int, i112 int, i113 int, i114 int, i115 int, i116 int, i117 int, i118
int, i119 int, i120 int, i121 int, i122 int, i123 int, i124 int, i125 int, i126
int, i127 int, i128 int, i129 int, i130 int, i131 int, i132 int, i133 int, i134
int, i135 int, i136 int, i137 int, i138 int, i139 int, i140 int, i141 int, i142
int, i143 int, i144 int, i145 int, i146 int, i147 int, i148 int, i149 int, i150
int, i151 int, i152 int, i153 int, i154 int, i155 int, i156 int, i157 int, i158
int, i159 int, i160 int, i161 int, i162 int, i163 int, i164 int, i165 int, i166
int, i167 int, i168 int, i169 int, i170 int, i171 int, i172 int, i173 int, i174
int, i175 int, i176 int, i177 int, i178 int, i179 int, i180 int, i181 int, i182
int, i183 int, i184 int, i185 int, i186 int, i187 int, i188 int, i189 int, i190
int, i191 int, i192 int, i193 int, i194 int, i195 int, i196 int, i197 int, i198
int, i199 int, i200 int, i201 int, i202 int, i203 int, i204 int, i205 int, i206
int, i207 int, i208 int, i209 int, i210 int, i211 int, i212 int, i213 int, i214
int, i215 int, i216 int, i217 int, i218 int, i219 int, i220 int, i221 int, i222
int, i223 int, i224 int, i225 int, i226 int, i227 int, i228 int, i229 int, i230
int, i231 int, i232 int, i233 int, i234 int, i235 int, i236 int, i237 int, i238
int, i239 int, i240 int, i241 int, i242 int, i243 int, i244 int, i245 int, i246
int, i247 int, i248 int, i249 int, i250 int, i251 int, i252 int, i253 int, i254
int, i255 int, i256 int, i257 int, i258 int, i259 int, i260 int, i261 int, i262
int, i263 int, i264 int, i265 int, i266 int, i267 int, i268 int, i269 int, i270
int, i271 int, i272 int, i273 int, i274 int, i275 int, i276 int, i277 int, i278
int, i279 int, i280 int, i281 int, i282 int, i283 int, i284 int, i285 int, i286
int, i287 int, i288 int, i289 int, i290 int, i291 int, i292 int, i293 int, i294
int, i295 int, i296 int, i297 int, i298 int, i299 int, i300 int, i301 int, i302
int, i303 int, i304 int, i305 int, i306 int, i307 int, i308 int, i309 int, i310
int, i311 int, i312 int, i313 int, i314 int, i315 int, i316 int, i317 int, i318
int, i319 int, i320 int, i321 int, i322 int, i323 int, i324 int, i325 int, i326
int, i327 int, i328 int, i329 int, i330 int, i331 int, i332 int, i333 int, i334
int, i335 int, i336 int, i337 int, i338 int, i339 int, i340 int, i341 int, i342
int, i343 int, i344 int, i345 int, i346 int, i347 int, i348 int, i349 int, i350
int, i351 int, i352 int, i353 int, i354 int, i355 int, i356 int, i357 int, i358
int, i359 int, i360 int, i361 int, i362 int, i363 int, i364 int, i365 int, i366
int, i367 int, i368 int, i369 int, i370 int, i371 int, i372 int, i373 int, i374
int, i375 int, i376 int, i377 int, i378 int, i379 int, i380 int, i381 int, i382
int, i383 int, i384 int, i385 int, i386 int, i387 int, i388 int, i389 int, i390
int, i391 int, i392 int, i393 int, i394 int, i395 int, i396 int, i397 int, i398
int, i399 int, i400 int, i401 int, i402 int, i403 int, i404 int, i405 int, i406
int, i407 int, i408 int, i409 int, i410 int, i411 int, i412 int, i413 int, i414
int, i415 int, i416 int, i417 int, i418 int, i419 int, i420 int, i421 int, i422
int, i423 int, i424 int, i425 int, i426 int, i427 int, i428 int, i429 int, i430
int, i431 int, i432 int, i433 int, i434 int, i435 int, i436 int, i437 int, i438
int, i439 int, i440 int, i441 int, i442 int, i443 int, i444 int, i445 int, i446
int, i447 int, i448 int, i449 int, i450 int, i451 int, i452 int, i453 int, i454
int, i455 int, i456 int, i457 int, i458 int, i459 int, i460 int, i461 int, i462
int, i463 int, i464 int, i465 int, i466 int, i467 int, i468 int, i469 int, i470
int, i471 int, i472 int, i473 int, i474 int, i475 int, i476 int, i477 int, i478
int, i479 int, i480 int, i481 int, i482 int, i483 int, i484 int, i485 int, i486
int, i487 int, i488 int, i489 int, i490 int, i491 int, i492 int, i493 int, i494
int, i495 int, i496 int, i497 int, i498 int, i499 int, i500 int, i501 int, i502
int, i503 int, i504 int, i505 int, i506 int, i507 int, i508 int, i509 int, i510
int, i511 int, i512 int, i513 int, i514 int, i515 int, i516 int, i517 int, i518
int, i519 int, i520 int, i521 int, i522 int, i523 int, i524 int, i525 int, i526
int, i527 int, i528 int, i529 int, i530 int, i531 int, i532 int, i533 int, i534
int, i535 int, i536 int, i537 int, i538 int, i539 int, i540 int, i541 int, i542
int, i543 int, i544 int, i545 int, i546 int, i547 int, i548 int, i549 int, i550
int, i551 int, i552 int, i553 int, i554 int, i555 int, i556 int, i557 int, i558
int, i559 int, i560 int, i561 int, i562 int, i563 int, i564 int, i565 int, i566
int, i567 int, i568 int, i569 int, i570 int, i571 int, i572 int, i573 int, i574
int, i575 int, i576 int, i577 int, i578 int, i579 int, i580 int, i581 int, i582
int, i583 int, i584 int, i585 int, i586 int, i587 int, i588 int, i589 int, i590
int, i591 int, i592 int, i593 int, i594 int, i595 int, i596 int, i597 int, i598
int, i599 int, i600 int, i601 int, i602 int, i603 int, i604 int, i605 int, i606
int, i607 int, i608 int, i609 int, i610 int, i611 int, i612 int, i613 int, i614
int, i615 int, i616 int, i617 int, i618 int, i619 int, i620 int, i621 int, i622
int, i623 int, i624 int, i625 int, i626 int, i627 int, i628 int, i629 int, i630
int, i631 int, i632 int, i633 int, i634 int, i635 int, i636 int, i637 int, i638
int, i639 int, i640 int, i641 int, i642 int, i643 int, i644 int, i645 int, i646
int, i647 int, i648 int, i649 int, i650 int, i651 int, i652 int, i653 int, i654
int, i655 int, i656 int, i657 int, i658 int, i659 int, i660 int, i661 int, i662
int, i663 int, i664 int, i665 int, i666 int, i667 int, i668 int, i669 int, i670
int, i671 int, i672 int, i673 int, i674 int, i675 int, i676 int, i677 int, i678
int, i679 int, i680 int, i681 int, i682 int, i683 int, i684 int, i685 int, i686
int, i687 int, i688 int, i689 int, i690 int, i691 int, i692 int, i693 int, i694
int, i695 int, i696 int, i697 int, i698 int, i699 int, i700 int, i701 int, i702
int, i703 int, i704 int, i705 int, i706 int, i707 int, i708 int, i709 int, i710
int, i711 int, i712 int, i713 int, i714 int, i715 int, i716 int, i717 int, i718
int, i719 int, i720 int, i721 int, i722 int, i723 int, i724 int, i725 int, i726
int, i727 int, i728 int, i729 int, i730 int, i731 int, i732 int, i733 int, i734
int, i735 int, i736 int, i737 int, i738 int, i739 int, i740 int, i741 int, i742
int, i743 int, i744 int, i745 int, i746 int, i747 int, i748 int, i749 int, i750
int, i751 int, i752 int, i753 int, i754 int, i755 int, i756 int, i757 int, i758
int, i759 int, i760 int, i761 int, i762 int, i763 int, i764 int, i765 int, i766
int, i767 int, i768 int, i769 int, i770 int, i771 int, i772 int, i773 int, i774
int, i775 int, i776 int, i777 int, i778 int, i779 int, i780 int, i781 int, i782
int, i783 int, i784 int, i785 int, i786 int, i787 int, i788 int, i789 int, i790
int, i791 int, i792 int, i793 int, i794 int, i795 int, i796 int, i797 int, i798
int, i799 int, i800 int, i801 int, i802 int, i803 int, i804 int, i805 int, i806
int, i807 int, i808 int, i809 int, i810 int, i811 int, i812 int, i813 int, i814
int, i815 int, i816 int, i817 int, i818 int, i819 int, i820 int, i821 int, i822
int, i823 int, i824 int, i825 int, i826 int, i827 int, i828 int, i829 int, i830
int, i831 int, i832 int, i833 int, i834 int, i835 int, i836 int, i837 int, i838
int, i839 int, i840 int, i841 int, i842 int, i843 int, i844 int, i845 int, i846
int, i847 int, i848 int, i849 int, i850 int, i851 int, i852 int, i853 int, i854
int, i855 int, i856 int, i857 int, i858 int, i859 int, i860 int, i861 int, i862
int, i863 int, i864 int, i865 int, i866 int, i867 int, i868 int, i869 int, i870
int, i871 int, i872 int, i873 int, i874 int, i875 int, i876 int, i877 int, i878
int, i879 int, i880 int, i881 int, i882 int, i883 int, i884 int, i885 int, i886
int, i887 int, i888 int, i889 int, i890 int, i891 int, i892 int, i893 int, i894
int, i895 int, i896 int, i897 int, i898 int, i899 int, i900 int, i901 int, i902
int, i903 int, i904 int, i905 int, i906 int, i907 int, i908 int, i909 int, i910
int, i911 int, i912 int, i913 int, i914 int, i915 int, i916 int, i917 int, i918
int, i919 int, i920 int, i921 int, i922 int, i923 int, i924 int, i925 int, i926
int, i927 int, i928 int, i929 int, i930 int, i931 int, i932 int, i933 int, i934
int, i935 int, i936 int, i937 int, i938 int, i939 int, i940 int, i941 int, i942
int, i943 int, i944 int, i945 int, i946 int, i947 int, i948 int, i949 int, i950
int, i951 int, i952 int, i953 int, i954 int, i955 int, i956 int, i957 int, i958
int, i959 int, i960 int, i961 int, i962 int, i963 int, i964 int, i965 int, i966
int, i967 int, i968 int, i969 int, i970 int, i971 int, i972 int, i973 int, i974
int, i975 int, i976 int, i977 int, i978 int, i979 int, i980 int, i981 int, i982
int, i983 int, i984 int, i985 int, i986 int, i987 int, i988 int, i989 int, i990
int, i991 int, i992 int, i993 int, i994 int, i995 int, i996 int, i997 int, i998
int, i999 int, i1000 int, b blob) row_format=dynamic;
--#
-- source: t/myisam.test:275
insert into t1 values (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, "Sergei");
--#
-- source: t/myisam.test:314
update t1 set b=repeat('a',256);
--#
-- source: t/myisam.test:315
update t1 set i1=0, i2=0, i3=0, i4=0, i5=0, i6=0, i7=0;
--#
-- source: t/myisam.test:317
delete from t1 where i8=1;
--#
-- source: t/myisam.test:318
select i1,i2 from t1;
--#
-- source: t/myisam.test:325
CREATE TABLE `t1` (
  `post_id` mediumint(8) unsigned NOT NULL auto_increment,
  `topic_id` mediumint(8) unsigned NOT NULL default '0',
  `post_time` datetime NOT NULL default '0000-00-00 00:00:00',
  `post_text` text NOT NULL,
  `icon_url` varchar(10) NOT NULL default '',
  `sign` tinyint(1) unsigned NOT NULL default '0',
  `post_edit` varchar(150) NOT NULL default '',
  `poster_login` varchar(35) NOT NULL default '',
  `ip` varchar(15) NOT NULL default '',
  PRIMARY KEY  (`post_id`),
  KEY `post_time` (`post_time`),
  KEY `ip` (`ip`),
  KEY `poster_login` (`poster_login`),
  KEY `topic_id` (`topic_id`),
  FULLTEXT KEY `post_text` (`post_text`)
) ENGINE=MyISAM;
--#
-- source: t/myisam.test:343
INSERT INTO t1 (post_text) VALUES ('ceci est un test'),('ceci est un test'),('ceci est un test'),('ceci est un test'),('ceci est un test');
--#
-- source: t/myisam.test:354
CREATE TABLE t1 (a varchar(255), b varchar(255), c varchar(255), d varchar(255), e varchar(255), KEY t1 (a, b, c, d, e));
--#
-- source: t/myisam.test:355
CREATE TABLE t1 (a varchar(255), b varchar(255), c varchar(255), d varchar(255), e varchar(255));
--#
-- source: t/myisam.test:357
ALTER TABLE t1 ADD INDEX t1 (a, b, c, d, e);
--#
-- source: t/myisam.test:364
CREATE TABLE t1 (a int not null, b int, c int, key(b), key(c), key(a,b), key(c,a));
--#
-- source: t/myisam.test:365
INSERT into t1 values (0, null, 0), (0, null, 1), (0, null, 2), (0, null,3), (1,1,4);
--#
-- source: t/myisam.test:366
create table t2 (a int not null, b int, c int, key(b), key(c), key(a));
--#
-- source: t/myisam.test:367
INSERT into t2 values (1,1,1), (2,2,2);
--#
-- source: t/myisam.test:371
explain select * from t1,t2 where t1.a=t2.a;
--#
-- source: t/myisam.test:372
explain select * from t1,t2 force index(a) where t1.a=t2.a;
--#
-- source: t/myisam.test:373
explain select * from t1 force index(a),t2 force index(a) where t1.a=t2.a;
--#
-- source: t/myisam.test:374
explain select * from t1,t2 where t1.b=t2.b;
--#
-- source: t/myisam.test:375
explain select * from t1,t2 force index(c) where t1.a=t2.a;
--#
-- source: t/myisam.test:376
explain select * from t1 where a=0 or a=2;
--#
-- source: t/myisam.test:377
explain select * from t1 force index (a) where a=0 or a=2;
--#
-- source: t/myisam.test:378
explain select * from t1 where c=1;
--#
-- source: t/myisam.test:379
explain select * from t1 use index() where c=1;
--#
-- source: t/myisam.test:386
create table t1 (a int not null auto_increment primary key, b varchar(255));
--#
-- source: t/myisam.test:387
insert into t1 (b) values (repeat('a',100)),(repeat('b',100)),(repeat('c',100));
--#
-- source: t/myisam.test:388
update t1 set b=repeat(left(b,1),200) where a=1;
--#
-- source: t/myisam.test:389
delete from t1 where (a & 1)= 0;
--#
-- source: t/myisam.test:390
update t1 set b=repeat('e',200) where a=1;
--#
-- source: t/myisam.test:406
update t1 set b=repeat(left(b,1),255) where a between 1 and 5;
--#
-- source: t/myisam.test:407
update t1 set b=repeat(left(b,1),10) where a between 32 and 43;
--#
-- source: t/myisam.test:408
update t1 set b=repeat(left(b,1),2) where a between 64 and 66;
--#
-- source: t/myisam.test:409
update t1 set b=repeat(left(b,1),65) where a between 67 and 70;
--#
-- source: t/myisam.test:411
insert into t1 (b) values (repeat('z',100));
--#
-- source: t/myisam.test:412
update t1 set b="test" where left(b,1) > 'n';
--#
-- source: t/myisam.test:419
create table t1 ( a text collate latin1_swedish_ci not null, key a (a(20)));
--#
-- source: t/myisam.test:420
insert into t1 values ('aaa   '),('aaa'),('aa');
--#
-- source: t/myisam.test:423
select concat(a,'.') from t1 where a='aaa';
--#
-- source: t/myisam.test:425
update t1 set a='bbb' where a='aaa';
--#
-- source: t/myisam.test:426
select concat(a,'.') from t1;
--#
-- source: t/myisam.test:433
create table t1(a text not null, b text not null, c text not null, index (a(10),b(10),c(10)));
--#
-- source: t/myisam.test:434
insert into t1 values('807780', '477', '165');
--#
-- source: t/myisam.test:435
insert into t1 values('807780', '477', '162');
--#
-- source: t/myisam.test:436
insert into t1 values('807780', '472', '162');
--#
-- source: t/myisam.test:437
select * from t1 where a='807780' and b='477' and c='165';
--#
-- source: t/myisam.test:443
CREATE TABLE t1 (a varchar(150) NOT NULL, KEY (a)) charset latin1;
--#
-- source: t/myisam.test:444
INSERT t1 VALUES ("can \tcan");
--#
-- source: t/myisam.test:445
INSERT t1 VALUES ("can   can");
--#
-- source: t/myisam.test:446
INSERT t1 VALUES ("can");
--#
-- source: t/myisam.test:456
insert into t1 values('a '),('a');
--#
-- source: t/myisam.test:457
select concat(a,'.') from t1 where a='a';
--#
-- source: t/myisam.test:458
select concat(a,'.') from t1 where a='a ';
--#
-- source: t/myisam.test:459
alter table t1 add key(a(2));
--#
-- source: t/myisam.test:467
create table t1 (a int not null auto_increment primary key, b text not null, unique b (b(20)));
--#
-- source: t/myisam.test:468
insert into t1 (b) values ('a'),('b'),('c');
--#
-- source: t/myisam.test:469
select concat(b,'.') from t1;
--#
-- source: t/myisam.test:470
update t1 set b='b\b' where a=2;
--#
-- source: t/myisam.test:472
update t1 set b='B' where a > 1;
--#
-- source: t/myisam.test:474
insert into t1 (b) values ('b');
--#
-- source: t/myisam.test:476
delete from t1 where b='b';
--#
-- source: t/myisam.test:477
select a,concat(b,'.') from t1;
--#
-- source: t/myisam.test:484
create table t2 (a int not null, primary key (a));
--#
-- source: t/myisam.test:489
select sql_big_result distinct t1.a from t1,t2 order by t2.a;
--#
-- source: t/myisam.test:491
select distinct t1.a from t1,t2 order by t2.a;
--#
-- source: t/myisam.test:494
select sql_big_result distinct t1.a from t1,t2;
--#
-- source: t/myisam.test:495
explain select sql_big_result distinct t1.a from t1,t2 order by t2.a;
--#
-- source: t/myisam.test:496
explain select distinct t1.a from t1,t2 order by t2.a;
--#
-- source: t/myisam.test:504
create table t1 (
  c1 varchar(32),
  key (c1)
) engine=myisam;
--#
-- source: t/myisam.test:509
insert into t1 values ('a'), ('b');
--#
-- source: t/myisam.test:510
select c1 from t1 order by c1 limit 1;
--#
-- source: t/myisam.test:517
create table t1 (a int not null, primary key(a));
--#
-- source: t/myisam.test:518
create table t2 (a int not null, b int not null, primary key(a,b));
--#
-- source: t/myisam.test:519
insert into t1 values (1),(2),(3),(4),(5),(6);
--#
-- source: t/myisam.test:520
insert into t2 values (1,1),(2,1);
--#
-- source: t/myisam.test:521
lock tables t1 read local, t2 read local;
--#
-- source: t/myisam.test:522
select straight_join * from t1,t2 force index (primary) where t1.a=t2.a;
--#
-- source: t/myisam.test:524
insert into t2 values(2,0);
--#
-- source: t/myisam.test:532
CREATE TABLE t1 (c1 varchar(250) NOT NULL);
--#
-- source: t/myisam.test:533
CREATE TABLE t2 (c1 varchar(250) NOT NULL, PRIMARY KEY (c1));
--#
-- source: t/myisam.test:534
INSERT INTO t1 VALUES ('test000001'), ('test000002'), ('test000003');
--#
-- source: t/myisam.test:535
INSERT INTO t2 VALUES ('test000002'), ('test000003'), ('test000004');
--#
-- source: t/myisam.test:536
LOCK TABLES t1 READ LOCAL, t2 READ LOCAL;
--#
-- source: t/myisam.test:537
SELECT t1.c1 AS t1c1, t2.c1 AS t2c1 FROM t1, t2
  WHERE t1.c1 = t2.c1 HAVING t1c1 != t2c1;
--#
-- source: t/myisam.test:541
INSERT INTO t2 VALUES ('test000001'), ('test000005');
--#
-- source: t/myisam.test:555
CREATE TABLE t1 (`a` int(11) NOT NULL default '0', `b` int(11) NOT NULL default '0', UNIQUE KEY `a` USING RTREE (`a`,`b`)) ENGINE=MyISAM;
--#
-- source: t/myisam.test:560
create table t1 (a int, b varchar(200), c text not null) checksum=1;
--#
-- source: t/myisam.test:561
create table t2 (a int, b varchar(200), c text not null) checksum=0;
--#
-- source: t/myisam.test:562
insert t1 values (1, "aaa", "bbb"), (NULL, "", "ccccc"), (0, NULL, "");
--#
-- source: t/myisam.test:563
insert t2 select * from t1;
--#
-- source: t/myisam.test:564
checksum table t1, t2, t3 quick;
--#
-- source: t/myisam.test:566
checksum table t1, t2, t3 extended;
--#
-- source: t/myisam.test:570
create table t1 (a int, key (a));
--#
-- source: t/myisam.test:578
set @@rand_seed1=31415926,@@rand_seed2=2718281828;
--#
-- source: t/myisam.test:583
insert t2 values (rand()*100000);
--#
-- source: t/myisam.test:592
alter table t1 engine=heap;
--#
-- source: t/myisam.test:601
create table t1 ( a tinytext, b char(1), index idx (a(1),b) );
--#
-- source: t/myisam.test:602
insert into t1 values (null,''), (null,'');
--#
-- source: t/myisam.test:603
explain select count(*) from t1 where a is null;
--#
-- source: t/myisam.test:604
select count(*) from t1 where a is null;
--#
-- source: t/myisam.test:610
create table t1 (c1 int, c2 varchar(4) not null default '',
                 key(c2(3))) default charset=utf8mb3;
--#
-- source: t/myisam.test:612
insert into t1 values (1,'A'), (2, 'B'), (3, 'A');
--#
-- source: t/myisam.test:613
update t1 set c2='A  B' where c1=2;
--#
-- source: t/myisam.test:623
insert into t1 values (1),(2),(3),(4);
--#
-- source: t/myisam.test:624
checksum table t1;
--#
-- source: t/myisam.test:625
delete from t1 where c1 = 1;
--#
-- source: t/myisam.test:630
checksum table t2;
--#
-- source: t/myisam.test:637
show variables like 'myisam_stats_method';
--#
-- source: t/myisam.test:640
insert into t1 values (0),(1),(2),(3),(4);
--#
-- source: t/myisam.test:641
insert into t1 select NULL from t1;
--#
-- source: t/myisam.test:646
insert into t1 values (11);
--#
-- source: t/myisam.test:647
delete from t1 where a=11;
--#
-- source: t/myisam.test:653
set myisam_stats_method=nulls_equal;
--#
-- source: t/myisam.test:669
set myisam_stats_method=DEFAULT;
--#
-- source: t/myisam.test:687
set myisam_stats_method=nulls_ignored;
--#
-- source: t/myisam.test:690
create table t1 (
  a char(3), b char(4), c char(5), d char(6),
  key(a,b,c,d)
);
--#
-- source: t/myisam.test:694
insert into t1 values ('bcd','def1', NULL, 'zz');
--#
-- source: t/myisam.test:695
insert into t1 values ('bcd','def2', NULL, 'zz');
--#
-- source: t/myisam.test:696
insert into t1 values ('bce','def1', 'yuu', NULL);
--#
-- source: t/myisam.test:697
insert into t1 values ('bce','def2', NULL, 'quux');
--#
-- source: t/myisam.test:709
create table t1(
  cip INT NOT NULL,
  time TIME NOT NULL,
  score INT NOT NULL DEFAULT 0,
  bob TINYBLOB
);
--#
-- source: t/myisam.test:716
insert into t1 (cip, time) VALUES (1, '00:01'), (2, '00:02'), (3,'00:03');
--#
-- source: t/myisam.test:717
insert into t1 (cip, bob, time) VALUES (4, 'a', '00:04'), (5, 'b', '00:05'), 
                                       (6, 'c', '00:06');
--#
-- source: t/myisam.test:719
select * from t1 where bob is null and cip=1;
--#
-- source: t/myisam.test:720
create index bug on t1 (bob(22), cip, time);
--#
-- source: t/myisam.test:727
create table t1 (
  id1 int not null auto_increment,
  id2 int not null default '0',
  t text not null,
  primary key  (id1),
  key x (id2, t(32))
) engine=myisam;
--#
-- source: t/myisam.test:734
insert into t1 (id2, t) values
(10, 'abc'), (10, 'abc'), (10, 'abc'),
(20, 'abc'), (20, 'abc'), (20, 'def'),
(10, 'abc'), (10, 'abc');
--#
-- source: t/myisam.test:738
select count(*)   from t1 where id2 = 10;
--#
-- source: t/myisam.test:739
select count(id1) from t1 where id2 = 10;
--#
-- source: t/myisam.test:746
CREATE TABLE t1(a TINYINT, KEY(a)) ENGINE=MyISAM;
--#
-- source: t/myisam.test:748
SELECT MAX(a) FROM t1 IGNORE INDEX(a);
--#
-- source: t/myisam.test:757
CREATE TABLE t1(a CHAR(9), b VARCHAR(7)) ENGINE=MyISAM;
--#
-- source: t/myisam.test:758
INSERT INTO t1(a) VALUES('xxxxxxxxx'),('xxxxxxxxx');
--#
-- source: t/myisam.test:759
UPDATE t1 AS ta1,t1 AS ta2 SET ta1.b='aaaaaa',ta2.b='bbbbbb';
--#
-- source: t/myisam.test:768
CREATE TABLE t1 (
  `_id` int(11) NOT NULL default '0',
  `url` text,
  `email` text,
  `description` text,
  `loverlap` int(11) default NULL,
  `roverlap` int(11) default NULL,
  `lneighbor_id` int(11) default NULL,
  `rneighbor_id` int(11) default NULL,
  `length_` int(11) default NULL,
  `sequence` mediumtext,
  `name` text,
  `_obj_class` text NOT NULL,
  PRIMARY KEY  (`_id`),
  UNIQUE KEY `sequence_name_index` (`name`(50)),
  KEY (`length_`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/myisam.test:786
INSERT INTO t1 VALUES
  (1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sample1',''),
  (2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sample2',''),
  (3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sample3',''),
  (4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sample4',''),
  (5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sample5',''),
  (6,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sample6',''),
  (7,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sample7',''),
  (8,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sample8',''),
  (9,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sample9','');
--#
-- source: t/myisam.test:797
SELECT _id FROM t1;
--#
-- source: t/myisam.test:798
DELETE FROM t1 WHERE _id < 8;
--#
-- source: t/myisam.test:801
SHOW TABLE STATUS LIKE 't1';
--#
-- source: t/myisam.test:847
REPAIR TABLE t1 QUICK;
--#
-- source: t/myisam.test:862
CREATE TABLE t1(a VARCHAR(16));
--#
-- source: t/myisam.test:863
INSERT INTO t1 VALUES('aaaaaaaa'),(NULL);
--#
-- source: t/myisam.test:864
UPDATE t1 AS ta1, t1 AS ta2 SET ta1.a='aaaaaaaaaaaaaaaa';
--#
-- source: t/myisam.test:871
UPDATE t1,t1 AS t2 SET t1.a=t1.a+2 WHERE t1.a=t2.a-1;
--#
-- source: t/myisam.test:878
CREATE TABLE t1 (c1 TEXT) AVG_ROW_LENGTH=70100 MAX_ROWS=4100100100;
--#
-- source: t/myisam.test:888
CREATE TABLE t1 (c1 TEXT NOT NULL, KEY c1 (c1(10))) charset latin1 ENGINE=MyISAM;
--#
-- source: t/myisam.test:890
INSERT INTO t1 VALUES
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (''), (''), (''), (''),
  (' B'), (' B'), (' B'), (' B');
--#
-- source: t/myisam.test:1021
SELECT DISTINCT COUNT(*) FROM t1 WHERE c1 = '';
--#
-- source: t/myisam.test:1022
SELECT DISTINCT length(c1), c1 FROM t1 WHERE c1 = '';
--#
-- source: t/myisam.test:1023
SELECT DISTINCT COUNT(*) FROM t1 IGNORE INDEX (c1) WHERE c1 = '';
--#
-- source: t/myisam.test:1024
SELECT DISTINCT length(c1), c1 FROM t1 IGNORE INDEX (c1) WHERE c1 = '';
--#
-- source: t/myisam.test:1025
SELECT DISTINCT length(c1), c1 FROM t1 ORDER BY c1;
--#
-- source: t/myisam.test:1035
set default_storage_engine=MyISAM;
--#
-- source: t/myisam.test:1042
create table t1 (v varchar(65530), key(v)) charset latin1;
--#
-- source: t/myisam.test:1044
create table t1 (v varchar(65536));
--#
-- source: t/myisam.test:1047
create table t1 (v varchar(65530) character set utf8mb3);
--#
-- source: t/myisam.test:1053
create table t1 (v varchar(65535)) charset latin1;
--#
-- source: t/myisam.test:1061
set @save_concurrent_insert=@@concurrent_insert;
--#
-- source: t/myisam.test:1069
insert into t1 values(6),(7);
--#
-- source: t/myisam.test:1072
delete from t1 where a>=3 and a<=4;
--#
-- source: t/myisam.test:1077
insert into t1 values (8),(9);
--#
-- source: t/myisam.test:1081
insert into t1 values (10),(11),(12);
--#
-- source: t/myisam.test:1088
create table t1 (a int, b varchar(30) default "hello");
--#
-- source: t/myisam.test:1089
insert into t1 (a) values (1),(2),(3),(4),(5);
--#
-- source: t/myisam.test:1094
insert into t1 (a) values(6),(7);
--#
-- source: t/myisam.test:1102
insert into t1 (a) values (8),(9);
--#
-- source: t/myisam.test:1106
insert into t1 (a) values (10),(11),(12);
--#
-- source: t/myisam.test:1107
select a from t1;
--#
-- source: t/myisam.test:1118
insert into t1 values (1),(2),(3),(4),(NULL),(NULL),(NULL),(NULL);
--#
-- source: t/myisam.test:1133
create table t1 (c1 int) engine=myisam pack_keys=0;
--#
-- source: t/myisam.test:1134
create table t2 (c1 int) engine=myisam pack_keys=1;
--#
-- source: t/myisam.test:1135
create table t3 (c1 int) engine=myisam pack_keys=default;
--#
-- source: t/myisam.test:1144
CREATE TABLE t1(a INT, b INT, KEY inx (a), UNIQUE KEY uinx (b)) ENGINE=MyISAM;
--#
-- source: t/myisam.test:1145
INSERT INTO t1(a,b) VALUES (1,1),(2,2),(3,3),(4,4),(5,5);
--#
-- source: t/myisam.test:1146
SELECT a FROM t1 FORCE INDEX (inx) WHERE a=1;
--#
-- source: t/myisam.test:1149
SELECT a FROM t1 USE INDEX (inx) WHERE a=1;
--#
-- source: t/myisam.test:1150
SELECT b FROM t1 FORCE INDEX (uinx) WHERE b=1;
--#
-- source: t/myisam.test:1151
SELECT b FROM t1 USE INDEX (uinx) WHERE b=1;
--#
-- source: t/myisam.test:1152
SELECT a FROM t1 FORCE INDEX (inx,uinx) WHERE a=1;
--#
-- source: t/myisam.test:1160
CREATE TABLE t1 (c1 INT, c2 INT, UNIQUE INDEX (c1), INDEX (c2)) ENGINE=MYISAM;
--#
-- source: t/myisam.test:1197
CREATE TABLE t1 (id int NOT NULL, ref int NOT NULL, INDEX (id)) ENGINE=MyISAM;
--#
-- source: t/myisam.test:1203
SELECT * FROM t1 AS a INNER JOIN t1 AS b USING (id) WHERE a.ref < b.ref;
--#
-- source: t/myisam.test:1205
DELETE FROM a USING t1 AS a INNER JOIN t1 AS b USING (id) WHERE a.ref < b.ref;
--#
-- source: t/myisam.test:1214
CREATE TABLE t1 (a INT) ENGINE=MyISAM CHECKSUM=1 ROW_FORMAT=DYNAMIC;
--#
-- source: t/myisam.test:1216
UPDATE t1 SET a=1;
--#
-- source: t/myisam.test:1219
INSERT INTO t1 VALUES (0), (5), (4), (2);
--#
-- source: t/myisam.test:1220
UPDATE t1 SET a=2;
--#
-- source: t/myisam.test:1229
CREATE TABLE t1(
a VARCHAR(1), b VARCHAR(1), c VARCHAR(1),
f VARCHAR(1), g VARCHAR(1), h VARCHAR(1),
i VARCHAR(1), j VARCHAR(1), k VARCHAR(1)) CHECKSUM=1;
--#
-- source: t/myisam.test:1233
INSERT INTO t1 VALUES('', '', '', '', '', '', '', '', '');
--#
-- source: t/myisam.test:1234
CHECKSUM TABLE t1 QUICK;
--#
-- source: t/myisam.test:1244
SELECT 1 FROM t1 AS a1, t1 AS a2, t1 AS a3, t1 AS a4 FOR UPDATE;
--#
-- source: t/myisam.test:1246
SELECT TABLE_ROWS, DATA_LENGTH FROM INFORMATION_SCHEMA.TABLES
  WHERE TABLE_SCHEMA='test' AND TABLE_NAME='t1';
--#
-- source: t/myisam.test:1258
create table t1 (a int not null, key `a` (a) key_block_size=1024);
--#
-- source: t/myisam.test:1262
create table t1 (a int not null, key `a` (a) key_block_size=2048);
--#
-- source: t/myisam.test:1266
create table t1 (a varchar(2048), key `a` (a));
--#
-- source: t/myisam.test:1270
create table t1 (a varchar(2048), key `a` (a) key_block_size=1024);
--#
-- source: t/myisam.test:1274
create table t1 (a int not null, b varchar(2048), key (a), key(b)) key_block_size=1024;
--#
-- source: t/myisam.test:1276
alter table t1 key_block_size=2048;
--#
-- source: t/myisam.test:1278
alter table t1 add c int, add key (c);
--#
-- source: t/myisam.test:1280
alter table t1 key_block_size=0;
--#
-- source: t/myisam.test:1281
alter table t1 add d int, add key (d);
--#
-- source: t/myisam.test:1285
create table t1 (a int not null, b varchar(2048), key (a), key(b)) key_block_size=8192;
--#
-- source: t/myisam.test:1289
create table t1 (a int not null, b varchar(2048), key (a) key_block_size=1024, key(b)) key_block_size=8192;
--#
-- source: t/myisam.test:1293
create table t1 (a int not null, b int, key (a) key_block_size=1024, key(b) key_block_size=8192) key_block_size=16384;
--#
-- source: t/myisam.test:1300
create table t1 (a int not null, key `a` (a) key_block_size=512);
--#
-- source: t/myisam.test:1304
create table t1 (a varchar(2048), key `a` (a) key_block_size=1000000000000000000);
--#
-- source: t/myisam.test:1308
create table t1 (a int not null, key `a` (a) key_block_size=1025);
--#
-- source: t/myisam.test:1313
create table t1 (a int not null, key key_block_size=1024 (a));
--#
-- source: t/myisam.test:1315
create table t1 (a int not null, key `a` key_block_size=1024 (a));
--#
-- source: t/myisam.test:1320
CREATE TABLE t1 (
  c1 INT,
  c2 VARCHAR(300),
  KEY (c1) KEY_BLOCK_SIZE 1024,
  KEY (c2) KEY_BLOCK_SIZE 8192
  ) charset latin1;
--#
-- source: t/myisam.test:1326
INSERT INTO t1 VALUES (10, REPEAT('a', CEIL(RAND(10) * 300))),
  (11, REPEAT('b', CEIL(RAND() * 300))),
  (12, REPEAT('c', CEIL(RAND() * 300))),
  (13, REPEAT('d', CEIL(RAND() * 300))),
  (14, REPEAT('e', CEIL(RAND() * 300))),
  (15, REPEAT('f', CEIL(RAND() * 300))),
  (16, REPEAT('g', CEIL(RAND() * 300))),
  (17, REPEAT('h', CEIL(RAND() * 300))),
  (18, REPEAT('i', CEIL(RAND() * 300))),
  (19, REPEAT('j', CEIL(RAND() * 300))),
  (20, REPEAT('k', CEIL(RAND() * 300))),
  (21, REPEAT('l', CEIL(RAND() * 300))),
  (22, REPEAT('m', CEIL(RAND() * 300))),
  (23, REPEAT('n', CEIL(RAND() * 300))),
  (24, REPEAT('o', CEIL(RAND() * 300))),
  (25, REPEAT('p', CEIL(RAND() * 300))),
  (26, REPEAT('q', CEIL(RAND() * 300))),
  (27, REPEAT('r', CEIL(RAND() * 300))),
  (28, REPEAT('s', CEIL(RAND() * 300))),
  (29, REPEAT('t', CEIL(RAND() * 300))),
  (30, REPEAT('u', CEIL(RAND() * 300))),
  (31, REPEAT('v', CEIL(RAND() * 300))),
  (32, REPEAT('w', CEIL(RAND() * 300))),
  (33, REPEAT('x', CEIL(RAND() * 300))),
  (34, REPEAT('y', CEIL(RAND() * 300))),
  (35, REPEAT('z', CEIL(RAND() * 300)));
--#
-- source: t/myisam.test:1356
DELETE FROM t1 WHERE c1 >= 10;
--#
-- source: t/myisam.test:1367
CREATE TABLE t1 (
  c1 CHAR(130),
  c2 VARCHAR(1)
) ENGINE=MyISAM;
--#
-- source: t/myisam.test:1371
INSERT INTO t1 VALUES(REPEAT("a",128), 'b');
--#
-- source: t/myisam.test:1403
INSERT INTO t1 VALUES('b', 'b');
--#
-- source: t/myisam.test:1404
INSERT INTO t1 VALUES('c', 'b');
--#
-- source: t/myisam.test:1405
DELETE FROM t1 WHERE c1='b';
--#
-- source: t/myisam.test:1415
CREATE TABLE t1 (
  c1 CHAR(130),
  c2 VARCHAR(1),
  KEY (c1)
) ENGINE=MyISAM;
--#
-- source: t/myisam.test:1429
INSERT INTO t1 VALUES ('a', 'b');
--#
-- source: t/myisam.test:1435
UPDATE t1 SET c1=REPEAT("a",128) LIMIT 90;
--#
-- source: t/myisam.test:1437
ALTER TABLE t1 ENGINE=MyISAM;
--#
-- source: t/myisam.test:1448
CREATE TABLE t1 (
  c1 CHAR(50),
  c2 VARCHAR(1)
) ENGINE=MyISAM DEFAULT CHARSET utf8mb3;
--#
-- source: t/myisam.test:1499
CREATE TABLE t1 (
  c1 CHAR(50),
  c2 VARCHAR(1),
  KEY (c1)
) ENGINE=MyISAM DEFAULT CHARSET utf8mb3;
--#
-- source: t/myisam.test:1533
CREATE TABLE t1 (
  c1 VARCHAR(10) NOT NULL,
  c2 CHAR(10) DEFAULT NULL,
  c3 VARCHAR(10) NOT NULL,
  KEY (c1),
  KEY (c2)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 PACK_KEYS=0;
--#
-- source: t/myisam.test:1548
CREATE TABLE t1 (
  c INT,
  d bit(1),
  e INT,
  f VARCHAR(1),
  g BIT(1),
  h BIT(1),
  KEY (h, d, e, g)
);
--#
-- source: t/myisam.test:1557
INSERT INTO t1 VALUES
  (  3, 1, 1, 'a', 0, 0 ),
  (  3, 1, 5, 'a', 0, 0 ),
  ( 10, 1, 2, 'a', 0, 1 ),
  ( 10, 1, 3, 'a', 0, 1 ),
  ( 10, 1, 4, 'a', 0, 1 );
--#
-- source: t/myisam.test:1564
SELECT f FROM t1 WHERE d = 1 AND e = 2 AND g = 0 AND h = 1;
--#
-- source: t/myisam.test:1566
SELECT h+0, d + 0, e, g + 0 FROM t1;
--#
-- source: t/myisam.test:1575
CREATE TABLE t1 (line LINESTRING NOT NULL) engine=myisam;
--#
-- source: t/myisam.test:1577
INSERT INTO t1 VALUES (ST_GeomFromText("POINT(0 0)"));
--#
-- source: t/myisam.test:1579
CREATE TABLE t2 (line LINESTRING NOT NULL) engine=myisam;
--#
-- source: t/myisam.test:1581
INSERT INTO t2 VALUES (ST_GeomFromText("POINT(0 0)"));
--#
-- source: t/myisam.test:1583
CREATE TABLE t3 select * from t1;
--#
-- source: t/myisam.test:1584
checksum table t3;
--#
-- source: t/myisam.test:1592
CREATE TABLE t1(a INT, b CHAR(10), KEY(a), KEY(b)) charset latin1;
--#
-- source: t/myisam.test:1593
INSERT INTO t1 VALUES(1,'0'),(2,'0'),(3,'0'),(4,'0'),(5,'0'),
                     (6,'0'),(7,'0');
--#
-- source: t/myisam.test:1595
INSERT INTO t1 SELECT a+10,b FROM t1;
--#
-- source: t/myisam.test:1596
INSERT INTO t1 SELECT a+20,b FROM t1;
--#
-- source: t/myisam.test:1597
INSERT INTO t1 SELECT a+40,b FROM t1;
--#
-- source: t/myisam.test:1598
INSERT INTO t1 SELECT a+80,b FROM t1;
--#
-- source: t/myisam.test:1599
INSERT INTO t1 SELECT a+160,b FROM t1;
--#
-- source: t/myisam.test:1600
INSERT INTO t1 SELECT a+320,b FROM t1;
--#
-- source: t/myisam.test:1601
INSERT INTO t1 SELECT a+640,b FROM t1;
--#
-- source: t/myisam.test:1602
INSERT INTO t1 SELECT a+1280,b FROM t1;
--#
-- source: t/myisam.test:1603
INSERT INTO t1 SELECT a+2560,b FROM t1;
--#
-- source: t/myisam.test:1604
INSERT INTO t1 SELECT a+5120,b FROM t1;
--#
-- source: t/myisam.test:1620
CREATE TABLE t1(a INT, b LONGTEXT, UNIQUE(a));
--#
-- source: t/myisam.test:1621
REPLACE INTO t1 VALUES
(1, REPEAT('a', 129015)),(1, NULL),
(2, NULL),(3, NULL),(4, NULL),(5, NULL),(6, NULL),(7, NULL),
(1, REPEAT('b', 129016)),(1, NULL),
(1, REPEAT('c', 129015)),(1, REPEAT('d', 129015));
--#
-- source: t/myisam.test:1634
CREATE TABLE t1(a INT, b BIT(1));
--#
-- source: t/myisam.test:1635
INSERT INTO t1 VALUES(1, 0), (2, 1);
--#
-- source: t/myisam.test:1638
CHECKSUM TABLE t2 EXTENDED;
--#
-- source: t/myisam.test:1645
CREATE TABLE t1(a CHAR(255), KEY(a)) charset latin1;
--#
-- source: t/myisam.test:1646
SELECT * FROM t1, t1 AS a1;
--#
-- source: t/myisam.test:1648
INSERT INTO t1 VALUES
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0');
--#
-- source: t/myisam.test:1666
INSERT INTO t1 VALUES('1');
--#
-- source: t/myisam.test:1667
SELECT * FROM t1, t1 AS a1 WHERE t1.a=1 AND a1.a=1;
--#
-- source: t/myisam.test:1677
DELETE FROM t1 WHERE a=1;
--#
-- source: t/myisam.test:1696
SET @before:= (SELECT MAX_DATA_LENGTH FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME='t1' AND TABLE_SCHEMA='test');
--#
-- source: t/myisam.test:1700
SET @after:= (SELECT MAX_DATA_LENGTH FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME='t1' AND TABLE_SCHEMA='test');
--#
-- source: t/myisam.test:1708
CREATE TABLE t1 (
  a int NOT NULL
) engine= myisam;
--#
-- source: t/myisam.test:1712
CREATE TABLE t2 (
  a int NOT NULL,
  b int NOT NULL,
  filler char(100) DEFAULT NULL,
  KEY a (a,b)
) engine= myisam;
--#
-- source: t/myisam.test:1720
insert into t2 select A.a + 10 *B.a, 1, 'filler' from t1 A, t1 B;
--#
-- source: t/myisam.test:1722
explain select * from t1, t2 where t2.a=t1.a and t2.b + 1;
--#
-- source: t/myisam.test:1724
select * from t1, t2 where t2.a=t1.a and t2.b + 1;
--#
-- source: t/myisam.test:1735
call mtr.add_suppression("MySQL thread id .*, query id .* localhost.*root Checking table");
--#
-- source: t/myisam.test:1736
call mtr.add_suppression(" '\..test.t1'");
--#
-- source: t/myisam.test:1740
SELECT @@global.myisam_recover_options;
--#
-- source: t/myisam.test:1741
CREATE TABLE t1 (a INT, KEY (a)) ENGINE=MyISAM;
--#
-- source: t/myisam.test:1755
ALTER TABLE t1 ENGINE = MyISAM;
--#
-- source: t/myisam.test:1764
CREATE TABLE t1 (f1 year, key k1(f1)) ENGINE=MYISAM;
--#
-- source: t/myisam.test:1765
INSERT INTO t1 VALUES(0000),(0000);
--#
-- source: t/myisam.test:1766
SELECT * FROM t1 FORCE INDEX(k1) WHERE f1 = 'lhsi';
--#
-- source: t/myisam.test:1774
CREATE TABLE t1 (
  col1 VARCHAR(255) DEFAULT NULL,
  col1_id INT(11) DEFAULT NULL,
  KEY col1 (col1),
  KEY col1_id (col1_id)
) charset latin1 ENGINE=MyISAM;
--#
-- source: t/myisam.test:1781
INSERT INTO t1 (col1, col1_id) VALUES
  ('5cm', 10000), ('people', 10000), ('king', 10000), ('queen', 10000),
  ('minister', 10000), ('servent', 13000);
--#
-- source: t/myisam.test:1784
INSERT INTO t1 (col1, col1_id)
  SELECT col1, col1_id FROM t1 WHERE col1 <> '5cm';
--#
-- source: t/myisam.test:1790
INSERT INTO t1 (col1, col1_id) VALUES
  ('5cm ', 10000), ('5cm ', 10000);
--#
-- source: t/myisam.test:1792
SELECT col1, hex(col1), col1_id, count(*) from t1
  WHERE col1= '5cm' GROUP BY hex(col1), col1_id;
--#
-- source: t/myisam.test:1794
UPDATE t1 SET col1_id= 1414 WHERE col1= '5cm';
--#
-- source: t/myisam.test:1795
SELECT count(*) FROM t1 WHERE col1= '5cm';
--#
-- source: t/myisam.test:1796
SELECT count(*) FROM t1 WHERE col1_id= 1414;
--#
-- source: t/myisam.test:1797
DELETE FROM t1 WHERE col1= '5cm';
--#
-- source: t/myisam.test:1804
CREATE TABLE t1 (
  col1 VARCHAR(255) DEFAULT NULL,
  col1_dummy VARCHAR(25) DEFAULT NULL,
  col1_id INT(11) DEFAULT NULL,
  col1_id_dummy INT(10) DEFAULT NULL,

  KEY col1 (col1, col1_dummy),
  KEY col1_id (col1, col1_id_dummy)
) charset latin1 ENGINE=MyISAM;
--#
-- source: t/myisam.test:1814
INSERT INTO t1 (col1, col1_dummy, col1_id, col1_id_dummy) VALUES
  ('5cm', '5cm' , 10000, 100), ('people', 'people', 10000, 100),
  ('king', 'king' , 10000, 100), ('queen', 'queen', 10000, 100),
  ('minister', 'minister', 10000, 100), ('servent', 'servent', 13000, 100);
--#
-- source: t/myisam.test:1818
INSERT INTO t1 (col1, col1_dummy, col1_id, col1_id_dummy)
  SELECT col1, col1_dummy, col1_id, col1_id_dummy FROM t1
    WHERE col1 <> '5cm';
--#
-- source: t/myisam.test:1827
INSERT INTO t1 (col1, col1_dummy, col1_id, col1_id_dummy) VALUES
  ('5cm ', '5cm ',  10000, 100), ('5cm ', '5cm ', 10000, 100);
--#
-- source: t/myisam.test:1831
UPDATE t1 SET col1_id= 1414 WHERE col1= '5cm' AND col1_dummy= '5cm';
--#
-- source: t/myisam.test:1834
DELETE FROM t1 WHERE col1= '5cm' AND col1_dummy= '5cm';
--#
-- source: t/myisam_crash_before_flush_keys.test:20
CREATE TABLE t1(a INT, 
                b INT, 
                PRIMARY KEY(a , b), 
                KEY(b)) ENGINE=MyISAM DELAY_KEY_WRITE = 1;
--#
-- source: t/myisam_crash_before_flush_keys.test:24
INSERT INTO t1 VALUES (1,2),(2,3),(3,4),(4,5),(5,6);
--#
-- source: t/myisam_crash_before_flush_keys.test:27
SET SESSION debug="d,crash_before_flush_keys";
--#
-- source: t/myisam_debug.test:13
CREATE TABLE `t1` (
`id` BIGINT(20) ,
`id1` BIGINT(20) AUTO_INCREMENT,
 KEY(id1), KEY(id)
) ENGINE=MyISAM;
--#
-- source: t/myisam_debug.test:19
CREATE TABLE `t2` (
`id` BIGINT(20) ,
`id1` BIGINT(20) AUTO_INCREMENT,
 KEY (id1), KEY(id)
) ENGINE=MyISAM;
--#
-- source: t/myisam_debug.test:25
INSERT INTO t2 (id) VALUES (123);
--#
-- source: t/myisam_debug.test:30
INSERT INTO t2 (id) SELECT id  FROM t2;
--#
-- source: t/myisam_debug.test:36
SET SESSION debug='+d,wait_in_enable_indexes';
--#
-- source: t/myisam_debug.test:45
SELECT COUNT(*) = 1 FROM INFORMATION_SCHEMA.PROCESSLIST
  WHERE STATE = "wait_in_enable_indexes" AND 
  INFO = "INSERT INTO t1(id) SELECT id  FROM t2";
--#
-- source: t/myisam_debug.test:50
SELECT ID FROM INFORMATION_SCHEMA.PROCESSLIST
WHERE STATE = 'wait_in_enable_indexes' AND 
INFO = "INSERT INTO t1(id) SELECT id  FROM t2" 
INTO @thread_id;
--#
-- source: t/myisam_explain_json_non_select_all.test:20
set session default_storage_engine = MyISAM;
--#
-- source: t/myisam_mrr.test:30
set @read_rnd_buffer_size_save= @@read_rnd_buffer_size;
--#
-- source: t/myisam_mrr.test:31
set read_rnd_buffer_size=79;
--#
-- source: t/myisam_mrr.test:32
select @@read_rnd_buffer_size;
--#
-- source: t/myisam_mrr.test:36
set @@read_rnd_buffer_size= @read_rnd_buffer_size_save;
--#
-- source: t/myisam_optimize_table.test:9
DROP DATABASE IF EXISTS test_bug30869674;
--#
-- source: t/myisam_optimize_table.test:13
CREATE DATABASE test_bug30869674;
--#
-- source: t/myisam_optimize_table.test:14
USE test_bug30869674;
--#
-- source: t/myisam_optimize_table.test:15
CREATE TABLE t1(id int, name varchar(255), description varchar(255), count int, primary key(id)) ENGINE=myisam;
--#
-- source: t/myisam_optimize_table.test:16
INSERT INTO t1 VALUES (1, "test1", "description1", 1), (2, "test2", "description2", 2), (3, "test3", "description3", 3);
--#
-- source: t/myisam_optimize_table.test:19
SELECT * FROM test_bug30869674.t1;
--#
-- source: t/myisam_optimize_table.test:21
UPDATE t1 SET name="testing test2" WHERE id=2;
--#
-- source: t/myisam_optimize_table.test:37
DROP DATABASE test_bug30869674;
--#
-- source: t/myisam_recover.test:31
set @start_table_open_cache=@@global.table_open_cache;
--#
-- source: t/myisam_recover.test:32
set @start_table_definition_cache=@@global.table_definition_cache;
--#
-- source: t/myisam_recover.test:36
drop procedure if exists p_create;
--#
-- source: t/myisam_row_rpl.test:20
CREATE TABLE tmp (a VARCHAR(10), b INT) ENGINE=Memory;
--#
-- source: t/myisam_row_rpl.test:21
INSERT INTO tmp VALUES ('aZa', 1), ('zAz', 2), ('M', 3);
--#
-- source: t/myisam_row_rpl.test:23
INSERT INTO tmp SELECT * FROM tmp;
--#
-- source: t/myisam_row_rpl.test:35
CREATE TABLE t
(a VARCHAR(10),
 b INT,
 KEY a (a))
ENGINE = MyISAM;
--#
-- source: t/myisam_row_rpl.test:43
INSERT INTO t SELECT * FROM tmp;
--#
-- source: t/myisam_row_rpl.test:48
SELECT COUNT(*) FROM t WHERE b > -1;
--#
-- source: t/myisam_row_rpl.test:53
RENAME TABLE t to t_2;
--#
-- source: t/myisam_row_rpl.test:54
RENAME TABLE t_2 to t;
--#
-- source: t/myisam_row_rpl.test:60
CHECK TABLE t;
--#
-- source: t/myisam_row_rpl.test:61
REPAIR TABLE t;
--#
-- source: t/myisam_skip_lock_nowait.test:19
CREATE TABLE t1 ( a INT, b INT) ENGINE=MyISAM;
--#
-- source: t/myisam_skip_lock_nowait.test:34
SELECT * FROM t2 WHERE a=20 FOR UPDATE ;
--#
-- source: t/myisam_skip_lock_nowait.test:68
ALTER TABLE t2 ADD PRIMARY KEY (a);
--#
-- source: t/myisampack.test:15
CREATE TABLE t1(c1 DOUBLE, c2 DOUBLE, c3 DOUBLE, c4 DOUBLE, c5 DOUBLE,
  c6 DOUBLE, c7 DOUBLE, c8 DOUBLE, c9 DOUBLE, a INT PRIMARY KEY);
--#
-- source: t/myisampack.test:17
INSERT INTO t1 VALUES
(-3.31168791059336e-06,-3.19054655887874e-06,-1.06528081684847e-05,-1.227278240089e-06,-1.66718069164799e-06,-2.59038972510885e-06,-2.83145227805303e-06,-4.09678491270648e-07,-2.22610091291797e-06,6),
(0.0030743000272545,2.53222044316438e-05,2.78674650061845e-05,1.95914465544536e-05,1.7347572525984e-05,1.87513810069614e-05,1.69882826885005e-05,2.44449336987598e-05,1.89914629921774e-05,9),
(2.85229319423495e-05,3.05970988282259e-05,3.77161100113133e-05,2.3055238978766e-05,2.08241267364615e-05,2.28009504270553e-05,2.12070165658947e-05,2.84350091565409e-05,2.3366822910704e-05,3),
(0,0,0,0,0,0,0,0,0,12),
(3.24544577570754e-05,3.44619021870993e-05,4.37561613201124e-05,2.57556808726748e-05,2.3195354640561e-05,2.58532400758869e-05,2.34934241667179e-05,3.1621640063232e-05,2.58229982746189e-05,19),
(2.53222044316438e-05,0.00445071933455582,2.97447268116016e-05,2.12379514059868e-05,1.86777776502663e-05,2.0170058676712e-05,1.8946030385445e-05,2.66040037173511e-05,2.09161899668946e-05,20),
(3.03462382611645e-05,3.26517930083994e-05,3.5242025468662e-05,2.53219745106391e-05,2.24384532945004e-05,2.4052346047657e-05,2.23865572957053e-05,3.1634313969082e-05,2.48285463481801e-05,21),
(1.95914465544536e-05,2.12379514059868e-05,2.27808649037128e-05,0.000341724375366877,1.4512761275113e-05,1.56475828693953e-05,1.44372366441415e-05,2.07952121981765e-05,1.61488256935919e-05,28),
(1.7347572525984e-05,1.86777776502663e-05,2.04116907052727e-05,1.4512761275113e-05,0.000432162526082388,1.38116514014465e-05,1.2712914948904e-05,1.82503165178506e-05,1.43043075345922e-05,30),
(1.68339762136661e-05,1.77836497166611e-05,2.36328309295222e-05,1.30183423732016e-05,1.18674654241553e-05,1.32467273128652e-05,1.24581739117775e-05,1.55624190959406e-05,1.33010638508213e-05,31),
(1.89643062824415e-05,2.06997140070717e-05,2.29045490159364e-05,1.57918175731019e-05,1.39864987449492e-05,1.50580274578455e-05,1.45908734129609e-05,1.95329296993327e-05,1.5814709481221e-05,32),
(1.69882826885005e-05,1.8946030385445e-05,2.00820439721439e-05,1.44372366441415e-05,1.2712914948904e-05,1.35209686474184e-05,0.00261563314789896,1.78285095864627e-05,1.46699314500019e-05,34),
(2.0278186540684e-05,2.18923409729654e-05,2.39981539939738e-05,1.71774589459438e-05,1.54654355357383e-05,1.62731485707636e-05,1.49253140625051e-05,2.18229800160297e-05,1.71923561673718e-05,35),
(2.44449336987598e-05,2.66040037173511e-05,2.84860148925308e-05,2.07952121981765e-05,1.82503165178506e-05,1.97667730441441e-05,1.78285095864627e-05,0.00166478601822712,2.0299952103232e-05,36),
(1.89914629921774e-05,2.09161899668946e-05,2.26026841007872e-05,1.61488256935919e-05,1.43043075345922e-05,1.52609063290127e-05,1.46699314500019e-05,2.0299952103232e-05,0.00306670170971682,39),
(0,0,0,0,0,0,0,0,0,41),
(0,0,0,0,0,0,0,0,0,17),
(0,0,0,0,0,0,0,0,0,18),
(2.51880677333017e-05,2.63051795435778e-05,2.79874748974906e-05,2.02888886670845e-05,1.8178636318197e-05,1.91308527003585e-05,1.83260023644133e-05,2.4422300558171e-05,1.96411467520551e-05,44),
(2.22402118719591e-05,2.37546284320705e-05,2.58463051055541e-05,1.83391609130854e-05,1.6300720519646e-05,1.74559091886791e-05,1.63733785575587e-05,2.26616253279828e-05,1.79541237435621e-05,45),
(3.01092775359837e-05,3.23865212934412e-05,4.09444584045994e-05,0,2.15470966302776e-05,2.39082636344032e-05,2.28296706429177e-05,2.9007671511595e-05,2.44201138973326e-05,46);
--#
-- source: t/myisampack.test:55
create table t1(f1 int, f2 char(255));
--#
-- source: t/myisampack.test:56
insert into t1 values(1, 'foo'), (2, 'bar');
--#
-- source: t/myisampack.test:79
CREATE TABLE  t1(f1 VARCHAR(200), f2 TEXT);
--#
-- source: t/myisampack.test:80
INSERT INTO  t1 VALUES ('foo', 'foo1'), ('bar', 'bar1');
--#
-- source: t/myisampack.test:99
CREATE DATABASE mysql_db1;
--#
-- source: t/myisampack.test:100
CREATE TABLE mysql_db1.t1 (c1 VARCHAR(5), c2 int);
--#
-- source: t/myisampack.test:101
CREATE INDEX i1 ON mysql_db1.t1 (c1, c2);
--#
-- source: t/myisampack.test:102
INSERT INTO mysql_db1.t1 VALUES ('A',1);
--#
-- source: t/myisampack.test:103
INSERT INTO mysql_db1.t1 SELECT * FROM mysql_db1.t1;
--#
-- source: t/myisampack.test:117
SELECT COUNT(*) FROM mysql_db1.t1 WHERE c2 < 5;
--#
-- source: t/myisampack.test:118
DROP DATABASE mysql_db1;
--#
-- source: t/myisampack.test:124
INSERT INTO t1 VALUES('aaaa'),('bbbb'),('cccc');
--#
-- source: t/myisampack.test:134
CREATE TABLE t1(a CHAR(30), FULLTEXT(a));
--#
-- source: t/myisampack.test:170
CREATE TABLE db1.t1(c1 INT) ENGINE=MyISAM;
--#
-- source: t/myisampack.test:203
CREATE TABLE t1(a CHAR(4)) ENGINE=MYISAM;
--#
-- source: t/myisampack.test:204
SELECT table_rows, row_format, table_comment FROM information_schema.tables
  WHERE TABLE_SCHEMA='test' AND TABLE_NAME='t1';
--#
-- source: t/mysql-bug41486.test:30
CREATE TABLE t1(data LONGBLOB);
--#
-- source: t/mysql-bug41486.test:31
INSERT INTO t1 SELECT REPEAT('1', 2*1024*1024);
--#
-- source: t/mysql-bug41486.test:37
SET @old_general_log = @@global.general_log;
--#
-- source: t/mysql-bug41486.test:43
SELECT LENGTH(data) FROM t1;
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
-- source: t/mysql.test:408
DROP DATABASE init_command_db_2;
--#
-- source: t/mysql.test:424
create table t1 (a char(5));
--#
-- source: t/mysql.test:425
insert into t1 values ('\0b\0');
--#
-- source: t/mysql.test:459
CREATE DATABASE connected_db;
--#
-- source: t/mysql.test:461
USE connected_db;
--#
-- source: t/mysql.test:463
DROP DATABASE connected_db;
--#
-- source: t/mysql.test:482
SHOW TABLES IN connected_db;
--#
-- source: t/mysql.test:483
SHOW TABLES IN test;
--#
-- source: t/mysql.test:500
SHOW TABLES IN test1;
--#
-- source: t/mysql.test:653
CREATE USER bug21464621 IDENTIFIED BY 'password' PASSWORD EXPIRE;
--#
-- source: t/mysql.test:661
DROP USER bug21464621;
--#
-- source: t/mysql_80_inplace_upgrade.test:118
TRUNCATE TABLE mysql.help_topic;
--#
-- source: t/mysql_80_inplace_upgrade.test:119
SELECT COUNT(*) = 0 FROM mysql.help_topic;
--#
-- source: t/mysql_80_inplace_upgrade.test:127
SELECT COUNT(*) != 0 FROM mysql.help_topic;
--#
-- source: t/mysql_client_test.test:11
SET @old_general_log_file = @@global.general_log_file;
--#
-- source: t/mysql_comments.test:19
drop function if exists foofct;
--#
-- source: t/mysql_comments.test:20
drop procedure if exists `empty`;
--#
-- source: t/mysql_comments.test:21
drop procedure if exists foosp;
--#
-- source: t/mysql_comments.test:22
drop procedure if exists nicesp;
--#
-- source: t/mysql_comments.test:23
drop trigger if exists t1_empty;
--#
-- source: t/mysql_comments.test:24
drop trigger if exists t1_bi;
--#
-- source: t/mysql_config_editor.test:118
CREATE USER test_user1;
--#
-- source: t/mysql_config_editor.test:120
CREATE USER test_user2;
--#
-- source: t/mysql_config_editor.test:169
DROP USER test_user1, test_user2;
--#
-- source: t/mysql_config_editor.test:214
CREATE USER user_name_len_25_01234567@localhost;
--#
-- source: t/mysql_config_editor.test:215
CREATE USER user_name_len_26_012345678@localhost;
--#
-- source: t/mysql_config_editor.test:230
DROP USER user_name_len_25_01234567@localhost,user_name_len_26_012345678@localhost;
--#
-- source: t/mysql_config_editor.test:260
CREATE USER 'test#user1'@'localhost';
--#
-- source: t/mysql_config_editor.test:266
DROP USER 'test#user1'@'localhost';
--#
-- source: t/mysql_config_editor.test:276
CREATE USER 'test1 test1'@'localhost';
--#
-- source: t/mysql_config_editor.test:286
DROP USER 'test1 test1'@'localhost';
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
-- source: t/mysql_locale_posix.test:22
SET @file=REPLACE(LOAD_FILE('../../tmp/locale_a.output'), '-', '');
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
-- source: t/mysql_native_password_removed.test:6
CREATE USER native_password_user IDENTIFIED WITH mysql_native_password BY 'abcd';
--#
-- source: t/mysql_native_password_removed.test:8
CREATE USER regular_user;
--#
-- source: t/mysql_native_password_removed.test:11
ALTER USER regular_user IDENTIFIED WITH mysql_native_password BY 'abcd';
--#
-- source: t/mysql_native_password_removed.test:13
DROP USER regular_user;
--#
-- source: t/mysql_os_user.test:6
SELECT COUNT(*) AS must_be_zero_for_test FROM performance_schema.session_connect_attrs WHERE attr_name IN ('os_user', 'os_sudouser') AND PROCESSLIST_ID=CONNECTION_ID();
--#
-- source: t/mysql_ssl_default.test:27
CREATE USER u1@localhost IDENTIFIED BY 'secret' REQUIRE SSL;
--#
-- source: t/mysql_tzinfo_to_sql.test:21
CREATE DATABASE test_zone;
--#
-- source: t/mysql_tzinfo_to_sql.test:22
USE test_zone;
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
-- source: t/mysql_tzinfo_to_sql.test:46
DROP DATABASE test_zone;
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
-- source: t/mysql_upgrade.test:53
SHOW GRANTS FOR "mysql.session"@localhost;
--#
-- source: t/mysql_upgrade.test:54
REVOKE SESSION_VARIABLES_ADMIN ON *.* FROM "mysql.session"@localhost;
--#
-- source: t/mysql_upgrade.test:77
CREATE USER u1,u2;
--#
-- source: t/mysql_upgrade.test:78
GRANT CREATE USER ON *.* TO u1;
--#
-- source: t/mysql_upgrade.test:79
GRANT SYSTEM_VARIABLES_ADMIN ON *.* TO u2;
--#
-- source: t/mysql_upgrade.test:86
REVOKE PASSWORDLESS_USER_ADMIN, AUTHENTICATION_POLICY_ADMIN ON *.* FROM root@localhost;
--#
-- source: t/mysql_upgrade.test:100
DROP USER u1,u2;
--#
-- source: t/mysql_upgrade.test:106
CREATE USER u34068378;
--#
-- source: t/mysql_upgrade.test:107
GRANT SYSTEM_VARIABLES_ADMIN ON *.* TO u34068378;
--#
-- source: t/mysql_upgrade.test:109
SHOW GRANTS for u34068378;
--#
-- source: t/mysql_upgrade.test:112
REVOKE SENSITIVE_VARIABLES_OBSERVER ON *.* FROM root@localhost;
--#
-- source: t/mysql_upgrade.test:124
DROP USER u34068378;
--#
-- source: t/mysql_upgrade.test:130
CREATE USER wl16525create, wl16525drop;
--#
-- source: t/mysql_upgrade.test:131
GRANT CREATE ON *.* TO wl16525create;
--#
-- source: t/mysql_upgrade.test:132
GRANT DROP ON *.* TO wl16525drop;
--#
-- source: t/mysql_upgrade.test:134
SHOW GRANTS FOR wl16525create;
--#
-- source: t/mysql_upgrade.test:136
SHOW GRANTS FOR wl16525drop;
--#
-- source: t/mysql_upgrade.test:139
REVOKE MANAGE_DATA_MASKING_POLICY ON *.* FROM root@localhost;
--#
-- source: t/mysql_upgrade.test:152
DROP USER wl16525create, wl16525drop;
--#
-- source: t/mysql_upgrade_grant.test:14
CREATE USER 'user3'@'%';
--#
-- source: t/mysql_upgrade_grant.test:15
GRANT ALL PRIVILEGES ON `roelt`.`test2` TO 'user3'@'%';
--#
-- source: t/mysql_upgrade_grant.test:23
SHOW GRANTS FOR 'user3'@'%';
--#
-- source: t/mysql_upgrade_grant.test:25
DROP USER 'user3'@'%';
--#
-- source: t/mysql_upgrade_grant.test:39
GRANT SUPER ON *.* TO u1;
--#
-- source: t/mysql_upgrade_grant.test:44
REVOKE XA_RECOVER_ADMIN ON *.* FROM root@localhost;
--#
-- source: t/mysql_upgrade_grant.test:45
REVOKE XA_RECOVER_ADMIN ON *.* FROM `mysql.session`@localhost;
--#
-- source: t/mysql_upgrade_grant.test:77
REVOKE XA_RECOVER_ADMIN ON *.* FROM u1;
--#
-- source: t/mysql_upgrade_grant.test:107
REVOKE BACKUP_ADMIN ON *.* FROM root@localhost;
--#
-- source: t/mysql_upgrade_grant.test:109
REVOKE BACKUP_ADMIN ON *.* FROM `mysql.session`@localhost;
--#
-- source: t/mysql_upgrade_grant.test:114
GRANT RELOAD ON *.* TO u1;
--#
-- source: t/mysql_upgrade_grant.test:115
GRANT RELOAD ON *.* TO u2 WITH GRANT OPTION;
--#
-- source: t/mysql_upgrade_grant.test:118
GRANT SUPER ON *.* TO u2 WITH GRANT OPTION;
--#
-- source: t/mysql_upgrade_grant.test:146
REVOKE RESOURCE_GROUP_ADMIN ON *.* FROM root@localhost;
--#
-- source: t/mysql_upgrade_grant.test:147
REVOKE RESOURCE_GROUP_ADMIN ON *.* FROM `mysql.session`@localhost;
--#
-- source: t/mysql_upgrade_grant.test:152
GRANT SUPER ON *.* TO user1;
--#
-- source: t/mysql_upgrade_grant.test:156
SHOW GRANTS FOR user1;
--#
-- source: t/mysql_upgrade_grant.test:170
DROP USER user1;
--#
-- source: t/mysql_upgrade_grant.test:193
REVOKE SERVICE_CONNECTION_ADMIN ON *.* FROM root@localhost;
--#
-- source: t/mysql_upgrade_grant.test:194
REVOKE SERVICE_CONNECTION_ADMIN ON *.* FROM `mysql.session`@localhost;
--#
-- source: t/mysql_upgrade_grant.test:224
REVOKE SERVICE_CONNECTION_ADMIN ON *.* FROM u1;
--#
-- source: t/mysql_upgrade_grant.test:322
REVOKE SHOW_ROUTINE ON *.* FROM root@localhost;
--#
-- source: t/mysql_upgrade_grant.test:325
CREATE USER sheldon;
--#
-- source: t/mysql_upgrade_grant.test:328
GRANT SELECT ON *.* TO sheldon;
--#
-- source: t/mysql_upgrade_grant.test:333
SHOW GRANTS FOR sheldon;
--#
-- source: t/mysql_upgrade_grant.test:349
DROP USER sheldon;
--#
-- source: t/mysql_upgrade_grant.test:362
REVOKE OPTIMIZE_LOCAL_TABLE ON *.* FROM root@localhost;
--#
-- source: t/mysql_upgrade_grant.test:368
GRANT SYSTEM_USER ON *.* TO user1;
--#
-- source: t/mysql_upgrade_grant.test:371
SHOW GRANTS FOR root@localhost;
--#
-- source: t/mysql_upgrade_grant.test:392
REVOKE OPTIMIZE_LOCAL_TABLE ON *.* FROM user1;
--#
-- source: t/mysql_upgrade_slave_master_info.test:22
ALTER TABLE mysql.slave_master_info TABLESPACE innodb_file_per_table;
--#
-- source: t/mysql_upgrade_slave_master_info.test:23
CREATE TABLE test.slave_master_info_backup LIKE mysql.slave_master_info;
--#
-- source: t/mysql_upgrade_slave_master_info.test:24
ALTER TABLE mysql.slave_master_info TABLESPACE mysql;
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
-- source: t/mysql_upgrade_slave_master_info.test:55
ALTER TABLE mysql.slave_master_info
  MODIFY COLUMN Channel_name char(64) NOT NULL COMMENT
  'The channel on which the slave is connected to a source. Used in Multisource Replication'
  AFTER Tls_version;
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
-- source: t/mysql_upgrade_slave_master_info.test:127
TRUNCATE TABLE mysql.slave_master_info;
--#
-- source: t/mysql_upgrade_slave_master_info.test:128
INSERT INTO mysql.slave_master_info SELECT * FROM test.slave_master_info_backup;
--#
-- source: t/mysql_upgrade_slave_master_info.test:130
ALTER TABLE mysql.slave_master_info
  MODIFY Host VARCHAR(255) CHARACTER SET ASCII NULL COMMENT 'The host name of the source.',
  ALTER COLUMN Channel_name DROP DEFAULT;
--#
-- source: t/mysql_upgrade_slave_master_info.test:134
DROP TABLE test.slave_master_info_backup;
--#
-- source: t/mysql_upgrade_slave_master_info.test:135
DROP TABLE test.original;
--#
-- source: t/mysql_upgrade_ssl.test:7
call mtr.add_suppression("Column count of mysql.* is wrong. "
                         "Expected .*, found .*. "
                         "The table is probably corrupted");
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
-- source: t/mysql_upgrade_ssl.test:43
DROP USER 'user_sha_pass_wp'@'%';
--#
-- source: t/mysql_upgrade_ssl.test:46
TRUNCATE TABLE mysql.user;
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
-- source: t/mysqladmin.test:103
CREATE USER testadmin_user1;
--#
-- source: t/mysqladmin.test:107
DROP USER testadmin_user1;
--#
-- source: t/mysqladmin.test:111
CREATE USER tester@localhost IDENTIFIED WITH caching_sha2_password BY 'abcd';
--#
-- source: t/mysqladmin.test:114
DROP USER tester@localhost;
--#
-- source: t/mysqlbinlog.test:15
set timestamp=1000000000;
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
-- source: t/mysqlbinlog_base64_flag.test:43
BINLOG '
RaNlZRMBAAAAMAAAAG0DAAAAAG8AAAAAAAEABHRlc3QAAnQxAAEDAAEBAQAg5VHP
RaNlZR4BAAAAKAAAAJUDAAAAAG8AAAAAAAEAAgAB/wACAAAAczmjEA==
';
--#
-- source: t/mysqlbinlog_base64_flag.test:58
BINLOG '
YKFlZQ8BAAAAegAAAH4AAAABAAQAOC4zLjAtZGVidWcAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAABgoWVlEwANAAgAAAAABAAEAAAAYgAEGggAAAAICAgCAAAACgoKKioAEjQA
CigAAcmi5+o=
';
--#
-- source: t/mysqlbinlog_base64_flag.test:66
BINLOG '
YKNlZRMBAAAAMAAAAKsEAAAAAG8AAAAAAAEABHRlc3QAAnQxAAEDAAEBAQDVsdOK
YKNlZR4BAAAAKAAAANMEAAAAAG8AAAAAAAEAAgAB/wADAAAA50UVkQ==
';
--#
-- source: t/mysqlbinlog_base64_flag.test:93
BINLOG '
4CdYRw8BAAAAYgAAAGYAAAAAAAQANS4xLjE1LW5kYi02LjEuMjQtZGVidWctbG9nAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAADgJ1hHEzgNAAgAEgAEBAQEEgAATwAEGggICAg=
';
--#
-- source: t/mysqlbinlog_base64_flag.test:103
BINLOG '
jKNlZRMBAAAAMAAAAOkFAAAAAG8AAAAAAAEABHRlc3QAAnQxAAEDAAEBAQCwxzWH
jKNlZR4BAAAAKAAAABEGAAAAAG8AAAAAAAEAAgAB/wAFAAAAVI7NfA==
';
--#
-- source: t/mysqlbinlog_base64_flag.test:117
BINLOG '';
--#
-- source: t/mysqlbinlog_base64_flag.test:119
BINLOG '123';
--#
-- source: t/mysqlbinlog_base64_flag.test:121
BINLOG '-2079193929';
--#
-- source: t/mysqlbinlog_compressed_files.test:11
CREATE TABLE t1(s INT);
--#
-- source: t/mysqlbinlog_debug.test:36
CREATE TABLE T1(s INT);
--#
-- source: t/mysqlbinlog_debug.test:37
SET @a= 10;
--#
-- source: t/mysqlbinlog_debug.test:38
INSERT INTO T1 VALUES(@a);
--#
-- source: t/mysqlbinlog_mixed_or_statment.test:15
SET @org_concurrent_insert= @@global.concurrent_insert;
--#
-- source: t/mysqlbinlog_mixed_or_statment.test:19
CREATE FUNCTION f1() RETURNS INT RETURN (SELECT MIN(a) FROM t1);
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
-- source: t/mysqlbinlog_row_big.test:37
SET timestamp=1000000000;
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
-- source: t/mysqlbinlog_start_stop_streaming_input.test:34
SET TIMESTAMP= UNIX_TIMESTAMP("2034-01-01 12:00:00");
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
-- source: t/mysqlcheck.test:17
SET @have_ndb= (select count(engine) from information_schema.engines where engine='ndbcluster');
--#
-- source: t/mysqlcheck.test:18
SET @create_cmd="CREATE TABLE mysql.ndb_binlog_index (i INTEGER PRIMARY KEY)
  ENGINE=INNODB STATS_PERSISTENT=0";
--#
-- source: t/mysqlcheck.test:20
SET @drop_cmd="DROP TABLE mysql.ndb_binlog_index";
--#
-- source: t/mysqlcheck.test:22
SET @create = IF(@have_ndb = 0, @create_cmd, 'SET @dummy = 0');
--#
-- source: t/mysqlcheck.test:23
SET @drop = IF(@have_ndb = 0, @drop_cmd, 'SET @dummy = 0');
--#
-- source: t/mysqlcheck.test:27
EXECUTE create_stmt;
--#
-- source: t/mysqlcheck.test:28
DROP PREPARE create_stmt;
--#
-- source: t/mysqlcheck.test:57
EXECUTE drop_stmt;
--#
-- source: t/mysqlcheck.test:58
DROP PREPARE drop_stmt;
--#
-- source: t/mysqlcheck.test:64
create view v1 as select * from information_schema.routines;
--#
-- source: t/mysqlcheck.test:65
check table v1, information_schema.routines;
--#
-- source: t/mysqlcheck.test:93
DROP DATABASE IF EXISTS b12688860_db;
--#
-- source: t/mysqlcheck.test:96
CREATE DATABASE b12688860_db;
--#
-- source: t/mysqlcheck.test:98
DROP DATABASE b12688860_db;
--#
-- source: t/mysqlcheck.test:104
CREATE USER 'user_with_length_32_abcdefghijkl'@'localhost';
--#
-- source: t/mysqlcheck.test:105
GRANT ALL ON *.* TO 'user_with_length_32_abcdefghijkl'@'localhost';
--#
-- source: t/mysqlcheck.test:109
DROP USER 'user_with_length_32_abcdefghijkl'@'localhost';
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
-- source: t/mysqlcheck_myisam.test:30
create database d_bug25347;
--#
-- source: t/mysqlcheck_myisam.test:31
use d_bug25347;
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
-- source: t/mysqlcheck_myisam.test:50
drop database d_bug25347;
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
-- source: t/mysqldump-compat.test:11
CREATE DATABASE mysqldump_30126;
--#
-- source: t/mysqldump-compat.test:12
USE mysqldump_30126;
--#
-- source: t/mysqldump-compat.test:16
DROP DATABASE mysqldump_30126;
--#
-- source: t/mysqldump-library-debug.test:5
create database mysqldump_test_db;
--#
-- source: t/mysqldump-library-debug.test:7
create procedure mysqldump_test_db.sp1() select 'hello';
--#
-- source: t/mysqldump-library-debug.test:21
SELECT * FROM INFORMATION_SCHEMA.ROUTINE_LIBRARIES
WHERE ROUTINE_SCHEMA = 'mysqldump_test_db'
ORDER BY ROUTINE_SCHEMA, ROUTINE_NAME, ROUTINE_TYPE, LIBRARY_CATALOG, LIBRARY_SCHEMA, LIBRARY_NAME, LIBRARY_VERSION;
--#
-- source: t/mysqldump-library-debug.test:72
drop database mysqldump_test_db;
--#
-- source: t/mysqldump-library.test:48
drop procedure mysqldump_test_db.sp1;
--#
-- source: t/mysqldump-library.test:49
drop function mysqldump_test_db.sp1;
--#
-- source: t/mysqldump-library.test:50
drop function mysqldump_test_db.`ansi"_"quoted"`;
--#
-- source: t/mysqldump-library.test:60
show create function mysqldump_test_db.sp1;
--#
-- source: t/mysqldump-library.test:62
show create function mysqldump_test_db.`ansi"_"quoted"`;
--#
-- source: t/mysqldump-library.test:81
SHOW CREATE FUNCTION using_special_characters_function;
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
-- source: t/mysqldump-library.test:95
SHOW CREATE FUNCTION function_in_ansi_mode;
--#
-- source: t/mysqldump-library.test:96
CREATE FUNCTION function_using_both(n INTEGER) RETURNS INTEGER LANGUAGE JAVASCRIPT
USING ("library_in_ansi_quotes_!@#$%^&*(){}[];<>/?'`_end", `library_with_special_characters_!@#$%^&*(){}[];<>/?'"_end`) AS $$ return 42 $$;
--#
-- source: t/mysqldump-library.test:98
SHOW CREATE FUNCTION function_using_both;
--#
-- source: t/mysqldump-library.test:99
SHOW CREATE LIBRARY "library_in_ansi_quotes_!@#$%^&*(){}[];<>/?'`_end";
--#
-- source: t/mysqldump-library.test:111
DROP FUNCTION function_using_both;
--#
-- source: t/mysqldump-library.test:112
DROP FUNCTION function_in_ansi_mode;
--#
-- source: t/mysqldump-library.test:113
DROP FUNCTION using_special_characters_function;
--#
-- source: t/mysqldump-long-query-time.test:5
SET @my_slow_query_log_file = @@GLOBAL.slow_query_log_file;
--#
-- source: t/mysqldump-long-query-time.test:6
SET @my_slow_query_log = @@GLOBAL.slow_query_log;
--#
-- source: t/mysqldump-long-query-time.test:10
CREATE DATABASE mysqldump_long_query_time;
--#
-- source: t/mysqldump-long-query-time.test:11
USE mysqldump_long_query_time;
--#
-- source: t/mysqldump-long-query-time.test:34
SET @my_long_query_time = @@GLOBAL.long_query_time;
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
-- source: t/mysqldump-long-query-time.test:87
DROP DATABASE mysqldump_long_query_time;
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
-- source: t/mysqldump-sp-missing-import.test:13
CREATE DATABASE mysqldump_test_db;
--#
-- source: t/mysqldump-sp-missing-import.test:14
USE mysqldump_test_db;
--#
-- source: t/mysqldump-sp-missing-import.test:21
SHOW CREATE FUNCTION orphaned_function;
--#
-- source: t/mysqldump-sp-missing-import.test:34
DROP DATABASE mysqldump_test_db;
--#
-- source: t/mysqldump-tablespace-escape.test:10
CREATE DATABASE bug36816986;
--#
-- source: t/mysqldump-tablespace-escape.test:11
USE bug36816986;
--#
-- source: t/mysqldump-tablespace-escape.test:25
DROP DATABASE bug36816986;
--#
-- source: t/mysqldump-tablespace-escape.test:35
CREATE DATABASE bug37607195;
--#
-- source: t/mysqldump-tablespace-escape.test:36
USE bug37607195;
--#
-- source: t/mysqldump-tablespace-escape.test:43
SET @@sql_mode='ANSI_QUOTES,ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';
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
-- source: t/mysqldump-tablespace-escape.test:121
SET @@sql_mode='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';
--#
-- source: t/mysqldump-tablespace-escape.test:125
DROP DATABASE bug37607195;
--#
-- source: t/mysqldump.test:21
SET @OLD_CONCURRENT_INSERT = @@GLOBAL.CONCURRENT_INSERT;
--#
-- source: t/mysqldump.test:26
DROP TABLE IF EXISTS t1, `"t"1`, t1aa, t2, t2aa, t3;
--#
-- source: t/mysqldump.test:27
drop database if exists mysqldump_test_db;
--#
-- source: t/mysqldump.test:28
drop database if exists db1;
--#
-- source: t/mysqldump.test:29
drop database if exists db2;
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
-- source: t/mysqldump.test:74
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ANSI_QUOTES';
--#
-- source: t/mysqldump.test:79
SET SQL_MODE=@OLD_SQL_MODE;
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
-- source: t/mysqldump.test:155
create database mysqldump_test_db character set latin2 collate latin2_bin;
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
-- source: t/mysqldump.test:575
use mysqldump_test_db;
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
-- source: t/mysqldump.test:684
show create table `t1`;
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
-- source: t/mysqldump.test:760
create view v2 as select * from t2 where a like 'a%' with check option;
--#
-- source: t/mysqldump.test:763
drop view v2;
--#
-- source: t/mysqldump.test:764
drop database db1;
--#
-- source: t/mysqldump.test:773
create database db2;
--#
-- source: t/mysqldump.test:774
use db2;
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
-- source: t/mysqldump.test:788
drop database db2;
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
-- source: t/mysqldump_bug29998457.test:6
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE = '';
--#
-- source: t/mysqldump_bug29998457.test:8
CREATE DATABASE test_bug29998457;
--#
-- source: t/mysqldump_bug29998457.test:9
USE test_bug29998457;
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
-- source: t/mysqldump_bug29998457.test:46
DROP DATABASE test_bug29998457;
--#
-- source: t/mysqldump_bug29998457.test:47
SET SQL_MODE = @OLD_SQL_MODE;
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
-- source: t/mysqldump_bugs.test:53
CREATE DATABASE IF NOT EXISTS db1;
--#
-- source: t/mysqldump_bugs.test:54
CREATE DATABASE IF NOT EXISTS db2;
--#
-- source: t/mysqldump_bugs.test:55
CREATE DATABASE IF NOT EXISTS db3;
--#
-- source: t/mysqldump_bugs.test:56
CREATE DATABASE IF NOT EXISTS db4;
--#
-- source: t/mysqldump_bugs.test:57
CREATE DATABASE IF NOT EXISTS mysqj;
--#
-- source: t/mysqldump_bugs.test:58
CREATE DATABASE IF NOT EXISTS mysqk;
--#
-- source: t/mysqldump_bugs.test:59
CREATE DATABASE IF NOT EXISTS mysqll;
--#
-- source: t/mysqldump_bugs.test:61
CREATE USER IF NOT EXISTS view_u1;
--#
-- source: t/mysqldump_bugs.test:64
CREATE USER IF NOT EXISTS event_u1;
--#
-- source: t/mysqldump_bugs.test:67
CREATE USER IF NOT EXISTS trig_u1;
--#
-- source: t/mysqldump_bugs.test:70
CREATE USER IF NOT EXISTS proc_u1;
--#
-- source: t/mysqldump_bugs.test:71
CREATE USER IF NOT EXISTS proc_u2@localhost;
--#
-- source: t/mysqldump_bugs.test:73
CREATE USER IF NOT EXISTS func_u1;
--#
-- source: t/mysqldump_bugs.test:74
CREATE USER IF NOT EXISTS func_u2;
--#
-- source: t/mysqldump_bugs.test:76
CREATE USER IF NOT EXISTS user_not_referenced_as_definer;
--#
-- source: t/mysqldump_bugs.test:79
CREATE TABLE t1 (i int not null, j int);
--#
-- source: t/mysqldump_bugs.test:81
CREATE DEFINER=view_u1 VIEW v1 AS SELECT * FROM t1;
--#
-- source: t/mysqldump_bugs.test:82
CREATE DEFINER=view_u1 VIEW v2 AS SELECT * FROM t1;
--#
-- source: t/mysqldump_bugs.test:86
CREATE DEFINER=event_u1 EVENT e1 ON SCHEDULE AT '2037-01-01 00:00:00' DISABLE DO SET @a = 5;
--#
-- source: t/mysqldump_bugs.test:87
CREATE DEFINER=event_u1 EVENT e2 ON SCHEDULE AT '2037-01-01 00:00:00' DISABLE DO SET @a = 5;
--#
-- source: t/mysqldump_bugs.test:91
CREATE DEFINER=trig_u1 TRIGGER trig1 BEFORE INSERT ON t1 FOR EACH ROW SET @sum = 1;
--#
-- source: t/mysqldump_bugs.test:92
CREATE DEFINER=trig_u1 TRIGGER trig2 BEFORE INSERT ON t1 FOR EACH ROW SET @sum = 1;
--#
-- source: t/mysqldump_bugs.test:96
CREATE DEFINER=proc_u1 PROCEDURE p1() INSERT INTO t1 VALUES(10);
--#
-- source: t/mysqldump_bugs.test:97
CREATE DEFINER=proc_u1 PROCEDURE p2() INSERT INTO t1 VALUES(10);
--#
-- source: t/mysqldump_bugs.test:98
CREATE DEFINER=proc_u2@localhost PROCEDURE p3() INSERT INTO t1 VALUES(10);
--#
-- source: t/mysqldump_bugs.test:99
CREATE DEFINER=proc_u2@localhost PROCEDURE p4() INSERT INTO t1 VALUES(10);
--#
-- source: t/mysqldump_bugs.test:101
CREATE DEFINER=func_u1 FUNCTION f1 (s CHAR(20)) RETURNS CHAR(50) DETERMINISTIC RETURN CONCAT('Hello, ',s,'!');
--#
-- source: t/mysqldump_bugs.test:102
CREATE DEFINER=func_u1 FUNCTION f2 (s CHAR(20)) RETURNS CHAR(50) DETERMINISTIC RETURN CONCAT('Hello, ',s,'!');
--#
-- source: t/mysqldump_bugs.test:103
CREATE DEFINER=func_u2 FUNCTION f3 (s CHAR(20)) RETURNS CHAR(50) DETERMINISTIC RETURN CONCAT('Hello, ',s,'!');
--#
-- source: t/mysqldump_bugs.test:104
CREATE DEFINER=func_u2 FUNCTION f4 (s CHAR(20)) RETURNS CHAR(50) DETERMINISTIC RETURN CONCAT('Hello, ',s,'!');
--#
-- source: t/mysqldump_bugs.test:117
DROP DATABASE IF EXISTS mysqj;
--#
-- source: t/mysqldump_bugs.test:118
DROP DATABASE IF EXISTS mysqk;
--#
-- source: t/mysqldump_bugs.test:119
DROP DATABASE IF EXISTS mysqll;
--#
-- source: t/mysqldump_bugs.test:129
CREATE TABLE wl13292(a INT PRIMARY KEY);
--#
-- source: t/mysqldump_bugs.test:136
DROP TABLE wl13292;
--#
-- source: t/mysqldump_bugs.test:142
CREATE DATABASE b35208605;
--#
-- source: t/mysqldump_bugs.test:143
USE b35208605;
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
-- source: t/mysqldump_bugs.test:169
DROP DATABASE b35208605;
--#
-- source: t/mysqldump_bugs.test:176
CREATE SCHEMA B35205310;
--#
-- source: t/mysqldump_bugs.test:177
USE B35205310;
--#
-- source: t/mysqldump_bugs.test:178
CREATE TABLE t1 (c0 CHAR);
--#
-- source: t/mysqldump_bugs.test:185
DROP TABLE B35205310.t1;
--#
-- source: t/mysqldump_bugs.test:186
DROP DATABASE B35205310;
--#
-- source: t/mysqldump_bugs.test:195
CREATE DATABASE B38284832;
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
-- source: t/mysqldump_bugs.test:212
DROP DATABASE B38284832;
--#
-- source: t/mysqldump_bugs.test:226
CREATE DATABASE B37353658;
--#
-- source: t/mysqldump_bugs.test:227
CREATE TABLE B37353658.t1 (a INT);
--#
-- source: t/mysqldump_bugs.test:228
INSERT INTO B37353658.t1 VALUES (1),(2),(3),(4);
--#
-- source: t/mysqldump_bugs.test:233
DROP DATABASE B37353658;
--#
-- source: t/mysqldump_bugs.test:241
CREATE DATABASE `B\\22240504`;
--#
-- source: t/mysqldump_bugs.test:242
CREATE EVENT `B\\22240504`.inner_b22240404 ON SCHEDULE EVERY 1 DAY DO SELECT 1;
--#
-- source: t/mysqldump_bugs.test:243
CREATE EVENT outer_b22240404 ON SCHEDULE EVERY 1 DAY DO SELECT 1;
--#
-- source: t/mysqldump_bugs.test:266
DROP EVENT `B\\22240504`.inner_b22240404;
--#
-- source: t/mysqldump_bugs.test:267
DROP EVENT outer_b22240404;
--#
-- source: t/mysqldump_bugs.test:268
DROP DATABASE `B\\22240504`;
--#
-- source: t/mysqldump_debug_bugs.test:10
CREATE DATABASE test_bug36248967;
--#
-- source: t/mysqldump_debug_bugs.test:30
DROP DATABASE test_bug36248967;
--#
-- source: t/mysqldump_event_terminology.test:28
DROP DATABASE IF EXISTS mysqldump_test_db;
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
-- source: t/mysqldump_restore.test:31
SET @old_concurrent_insert = @@global.concurrent_insert;
--#
-- source: t/mysqldump_restore.test:47
CREATE TABLE t1 (a DECIMAL(64, 20));
--#
-- source: t/mysqldump_secondary_engine.test:10
SET SESSION show_create_table_skip_secondary_engine=on;
--#
-- source: t/mysqldump_secondary_engine.test:12
SET SESSION show_create_table_skip_secondary_engine=default;
--#
-- source: t/mysqldump_single_trans_min_privs.test:7
CREATE DATABASE bug_test;
--#
-- source: t/mysqldump_single_trans_min_privs.test:8
USE bug_test;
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
-- source: t/mysqldump_single_trans_min_privs.test:22
GRANT SELECT ON bug_test.* TO test@localhost;
--#
-- source: t/mysqldump_single_trans_min_privs.test:23
SHOW GRANTS FOR test@localhost;
--#
-- source: t/mysqldump_single_trans_min_privs.test:56
DROP DATABASE bug_test;
--#
-- source: t/mysqldump_users.test:13
CREATE USER wl15658_user@localhost;
--#
-- source: t/mysqldump_users.test:14
CREATE ROLE wl15658_role@localhost;
--#
-- source: t/mysqldump_users.test:15
CREATE USER wl15658_another@localhost;
--#
-- source: t/mysqldump_users.test:17
GRANT SELECT ON *.* TO wl15658_user@localhost;
--#
-- source: t/mysqldump_users.test:18
GRANT UPDATE ON mysql.* TO wl15658_user@localhost;
--#
-- source: t/mysqldump_users.test:19
GRANT FLUSH_STATUS ON *.* TO wl15658_user@localhost;
--#
-- source: t/mysqldump_users.test:20
GRANT wl15658_role@localhost TO wl15658_user@localhost;
--#
-- source: t/mysqldump_users.test:21
CREATE TABLE wl15658_table(a INT);
--#
-- source: t/mysqldump_users.test:277
DROP USER wl15658_another@localhost;
--#
-- source: t/mysqldump_users.test:278
DROP USER wl15658_user@localhost;
--#
-- source: t/mysqldump_users.test:279
DROP ROLE wl15658_role@localhost;
--#
-- source: t/mysqldump_users.test:280
DROP TABLE wl15658_table;
--#
-- source: t/mysqldump_users.test:284
CREATE USER 'wl15658 space'@localhost;
--#
-- source: t/mysqldump_users.test:293
CREATE USER 'wl15658-minus'@localhost;
--#
-- source: t/mysqldump_users.test:302
CREATE USER 'wl15658%percent'@localhost;
--#
-- source: t/mysqldump_users.test:311
CREATE USER 'wl15658\\backslash'@localhost;
--#
-- source: t/mysqldump_users.test:320
CREATE USER 'wl15658\'quote'@localhost;
--#
-- source: t/mysqldump_users.test:329
CREATE USER 'wl15658_hst'@'space localhost';
--#
-- source: t/mysqldump_users.test:338
CREATE USER 'wl15658_hst'@'minus-localhost';
--#
-- source: t/mysqldump_users.test:347
CREATE USER 'wl15658_hst'@'percent%localhost';
--#
-- source: t/mysqldump_users.test:356
CREATE USER 'wl15658_hst'@'backslash\\localhost';
--#
-- source: t/mysqldump_users.test:365
CREATE USER 'wl15658_hst'@'quote\'localhost';
--#
-- source: t/mysqldump_users.test:382
DROP USER 'wl15658 space'@localhost;
--#
-- source: t/mysqldump_users.test:383
DROP USER 'wl15658-minus'@localhost;
--#
-- source: t/mysqldump_users.test:384
DROP USER 'wl15658%percent'@localhost;
--#
-- source: t/mysqldump_users.test:385
DROP USER 'wl15658\\backslash'@localhost;
--#
-- source: t/mysqldump_users.test:386
DROP USER 'wl15658\'quote'@localhost;
--#
-- source: t/mysqldump_users.test:387
DROP USER 'wl15658_hst'@'space localhost';
--#
-- source: t/mysqldump_users.test:388
DROP USER 'wl15658_hst'@'minus-localhost';
--#
-- source: t/mysqldump_users.test:389
DROP USER 'wl15658_hst'@'percent%localhost';
--#
-- source: t/mysqldump_users.test:390
DROP USER 'wl15658_hst'@'backslash\\localhost';
--#
-- source: t/mysqldump_users.test:391
DROP USER 'wl15658_hst'@'quote\'localhost';
--#
-- source: t/mysqldump_users_all_dbs_restore.test:15
CREATE USER wl15658_anoter@localhost;
--#
-- source: t/mysqldump_users_all_dbs_restore.test:30
DROP USER wl15658_anoter@localhost;
--#
-- source: t/mysqldumpslow.test:36
SHOW VARIABLES LIKE "%long_query_time%";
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
-- source: t/mysqlimport.test:61
CREATE DATABASE b34999015_db;
--#
-- source: t/mysqlimport.test:62
CREATE TABLE b34999015_db.`KEY` (`ID` INT NOT NULL, PRIMARY KEY (`ID`));
--#
-- source: t/mysqlimport.test:75
DROP TABLE b34999015_db.`KEY`;
--#
-- source: t/mysqlimport.test:76
DROP DATABASE b34999015_db;
--#
-- source: t/mysqlslap.test:68
DROP DATABASE bug58090;
--#
-- source: t/mysqlslap.test:124
DROP DATABASE bug36048754;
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
-- source: t/mysqltest.test:165
set @my_var= 'abc' ;
--#
-- source: t/mysqltest.test:185
drop table if exists t1 ;
--#
-- source: t/mysqltest.test:202
select 3 from t1 ;
--#
-- source: t/mysqltest.test:232
prepare stmt from "select 3 from t1" ;
--#
-- source: t/mysqltest.test:235
create table t1 ( f1 char(10));
--#
-- source: t/mysqltest.test:270
execute __stmt_;
--#
-- source: t/mysqltest.test:288
deallocate prepare __stmt_;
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
-- source: t/mysqltest.test:4321
SET @@sql_mode = 'ERROR_FOR_DIVISION_BY_ZERO';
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
-- source: t/no-threads.test:8
SHOW GLOBAL VARIABLES LIKE 'thread_handling';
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
-- source: t/no_binlog_gtid_empty_statement.test:26
/*!99999 SET @@SESSION.non_supported_session_variable = 1*/;
--#
-- source: t/no_binlog_gtid_empty_statement.test:42
SET GTID_NEXT='AUTOMATIC';
--#
-- source: t/no_binlog_gtid_empty_transaction.test:21
SET @@SESSION.GTID_NEXT = 'AUTOMATIC';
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
-- source: t/no_binlog_gtid_mode_on.test:225
ALTER USER user1 IDENTIFIED BY 'passwd';
--#
-- source: t/no_binlog_gtid_mode_on.test:237
GRANT ALL ON *.* TO user1;
--#
-- source: t/no_binlog_gtid_mode_on.test:249
REVOKE ALL PRIVILEGES ON *.* FROM user1;
--#
-- source: t/no_binlog_gtid_mode_on.test:285
ALTER DATABASE db1 DEFAULT CHARACTER SET utf8mb3;
--#
-- source: t/no_binlog_gtid_mode_on.test:309
CREATE TABLE t1(dt DATETIME) engine=INNODB;
--#
-- source: t/no_binlog_gtid_mode_on.test:313
INSERT INTO t1 VALUES (CONVERT_TZ('2015-07-01 01:00:00', 'UTC', 'No-such-time-zone'));
--#
-- source: t/no_binlog_gtid_mode_on.test:314
SET SESSION GTID_NEXT='AUTOMATIC';
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:48
CREATE TABLE t1 (a int) ENGINE=MyISAM;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:51
CREATE TABLE t5 (a int) ENGINE=InnoDB;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:87
SET @@debug="+d,rm_table_no_locks_abort_before_atomic_tables";
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:91
DROP TABLE t1, t5;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:92
SET @@debug="-d,rm_table_no_locks_abort_before_atomic_tables";
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:117
CREATE TEMPORARY TABLE tmp1 (a int);
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:150
CREATE USER u1@h;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:154
SELECT user FROM mysql.user where user='u1';
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:160
GRANT SELECT(a), SELECT(c) ON t1 TO u1@h;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:167
SELECT user, column_name, column_priv FROM mysql.columns_priv;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:187
GRANT SELECT(a) ON t1 TO u1@h, u2@h;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:214
REVOKE SELECT(a), SELECT(b) ON t1 FROM u1@h;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:240
DROP USER u1@h, u2@h;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:265
RENAME TABLE t1 TO t2, t3 TO t4;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:294
OPTIMIZE TABLE t1, t_non_existent;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:318
ANALYZE TABLE t1, t_non_existent;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:342
REPAIR TABLE t1, t_non_existent;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:366
CHECKSUM TABLE t1, t_non_existent;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:387
RENAME USER u1@h TO u11@h, u3@h TO u33@h;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:413
ALTER USER u1@h, u3@h PASSWORD EXPIRE;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts.test:444
DROP USER u1@h;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts_anonymous.test:38
SET GTID_NEXT = 'ANONYMOUS';
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts_anonymous.test:41
CREATE TABLE t2 (a int) ENGINE=InnoDB;
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts_error.test:54
SET SESSION debug="+d,simulate_err_on_write_gtid_into_table";
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts_error.test:55
SET SESSION debug="+d,rm_table_no_locks_abort_before_atomic_tables";
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts_error.test:58
SET SESSION debug="-d,rm_table_no_locks_abort_before_atomic_tables";
--#
-- source: t/no_binlog_gtid_next_partially_failed_stmts_error.test:59
SET SESSION debug="-d,simulate_err_on_write_gtid_into_table";
--#
-- source: t/no_binlog_gtid_next_temporary_table.test:53
SET SESSION autocommit = 0;
--#
-- source: t/no_binlog_gtid_next_temporary_table.test:54
CREATE TEMPORARY TABLE Temp1 SELECT RAND();
--#
-- source: t/no_binlog_gtid_next_temporary_table.test:56
SET SESSION GTID_NEXT = '11111111-AAAA-2222-BBBB-000000000000:1';
--#
-- source: t/no_binlog_gtid_next_temporary_table.test:59
CREATE TEMPORARY TABLE Temp2(c1 INT);
--#
-- source: t/no_binlog_gtid_next_temporary_table.test:61
SET SESSION GTID_NEXT = '11111111-AAAA-2222-BBBB-000000000000:2';
--#
-- source: t/no_binlog_gtid_next_temporary_table.test:64
CREATE TEMPORARY TABLE Temp3 LIKE Temp2;
--#
-- source: t/no_binlog_gtid_next_temporary_table.test:66
SET SESSION GTID_NEXT = '11111111-AAAA-2222-BBBB-000000000000:3';
--#
-- source: t/no_binlog_gtid_next_temporary_table.test:71
SET SESSION GTID_NEXT = '11111111-AAAA-2222-BBBB-000000000000:4';
--#
-- source: t/no_binlog_gtid_next_temporary_table.test:74
SET SESSION GTID_NEXT = 'automatic';
--#
-- source: t/no_binlog_gtid_next_temporary_table.test:77
SET SESSION GTID_NEXT='11111111-AAAA-2222-BBBB-000000000000:5';
--#
-- source: t/no_binlog_gtid_next_temporary_table.test:81
SET SESSION autocommit = 1;
--#
-- source: t/no_binlog_related_options.test:7
call mtr.add_suppression("You need to use --log-bin to make --log-replica-updates work.");
--#
-- source: t/no_engine_substitution.test:9
SELECT @@disabled_storage_engines;
--#
-- source: t/no_engine_substitution.test:10
SET DEFAULT_STORAGE_ENGINE= MyISAM;
--#
-- source: t/no_engine_substitution.test:16
SET SQL_MODE= 'NO_ENGINE_SUBSTITUTION';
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
-- source: t/no_engine_substitution.test:30
ALTER TABLE t1 ENGINE= InnoDB;
--#
-- source: t/no_engine_substitution.test:33
CREATE TABLE t2 (c1 INT) ENGINE=MYISAM;
--#
-- source: t/no_engine_substitution.test:44
SET @old_default_engine= @@default_storage_engine;
--#
-- source: t/no_engine_substitution.test:47
SET DEFAULT_STORAGE_ENGINE= InnoDB;
--#
-- source: t/no_engine_substitution.test:51
CREATE TABLE t2(c1 INT) ENGINE= MyISAM;
--#
-- source: t/no_engine_substitution.test:56
ALTER TABLE t2 ENGINE=example;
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
-- source: t/no_engine_substitution.test:100
ALTER TABLE t5 ENGINE= MyISAM;
--#
-- source: t/non_table_atomic_ddl.test:28
SET SESSION DEBUG="+d,simulate_create_routine_failure";
--#
-- source: t/non_table_atomic_ddl.test:30
CREATE PROCEDURE p() SELECT 1;
--#
-- source: t/non_table_atomic_ddl.test:32
CREATE FUNCTION f() RETURNS INT return 1;
--#
-- source: t/non_table_atomic_ddl.test:33
SET SESSION DEBUG="-d,simulate_create_routine_failure";
--#
-- source: t/non_table_atomic_ddl.test:40
SHOW CREATE FUNCTION f;
--#
-- source: t/non_table_atomic_ddl.test:56
SET SESSION DEBUG="+d,simulate_alter_routine_failure";
--#
-- source: t/non_table_atomic_ddl.test:58
ALTER FUNCTION f comment "atomic DDL on routine";
--#
-- source: t/non_table_atomic_ddl.test:60
ALTER PROCEDURE p comment "atomic DDL on routine";
--#
-- source: t/non_table_atomic_ddl.test:61
SET SESSION DEBUG="-d,simulate_alter_routine_failure";
--#
-- source: t/non_table_atomic_ddl.test:63
SET SESSION DEBUG="+d,simulate_alter_routine_xcommit_failure";
--#
-- source: t/non_table_atomic_ddl.test:68
SET SESSION DEBUG="-d,simulate_alter_routine_xcommit_failure";
--#
-- source: t/non_table_atomic_ddl.test:88
SET SESSION DEBUG="+d,simulate_drop_routine_failure";
--#
-- source: t/non_table_atomic_ddl.test:93
SET SESSION DEBUG="-d,simulate_drop_routine_failure";
--#
-- source: t/non_table_atomic_ddl.test:120
CREATE TRIGGER trig1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN END;
--#
-- source: t/non_table_atomic_ddl.test:122
SHOW TRIGGERS;
--#
-- source: t/non_table_atomic_ddl.test:129
SET SESSION DEBUG="+d,simulate_create_trigger_failure";
--#
-- source: t/non_table_atomic_ddl.test:131
CREATE TRIGGER trig2 AFTER INSERT ON t1 FOR EACH ROW BEGIN END;
--#
-- source: t/non_table_atomic_ddl.test:132
SET SESSION DEBUG="-d,simulate_create_trigger_failure";
--#
-- source: t/non_table_atomic_ddl.test:150
SET SESSION DEBUG="+d,simulate_drop_trigger_failure";
--#
-- source: t/non_table_atomic_ddl.test:152
DROP TRIGGER trig2;
--#
-- source: t/non_table_atomic_ddl.test:153
SET SESSION DEBUG="-d,simulate_drop_trigger_failure";
--#
-- source: t/non_table_atomic_ddl.test:183
SET SESSION DEBUG="+d,simulate_create_event_failure";
--#
-- source: t/non_table_atomic_ddl.test:186
SET SESSION DEBUG="-d,simulate_create_event_failure";
--#
-- source: t/non_table_atomic_ddl.test:203
CREATE EVENT IF NOT EXISTS event1 ON SCHEDULE EVERY 1 YEAR DO SELECT 1;
--#
-- source: t/non_table_atomic_ddl.test:210
SET SESSION DEBUG="+d,simulate_alter_event_failure";
--#
-- source: t/non_table_atomic_ddl.test:212
ALTER EVENT event1 COMMENT "Atomic Event's DDL";
--#
-- source: t/non_table_atomic_ddl.test:213
SET SESSION DEBUG="-d,simulate_alter_event_failure";
--#
-- source: t/non_table_atomic_ddl.test:230
SET SESSION DEBUG="+d,simulate_drop_event_failure";
--#
-- source: t/non_table_atomic_ddl.test:234
DROP EVENT IF EXISTS event1;
--#
-- source: t/non_table_atomic_ddl.test:235
SET SESSION DEBUG="-d,simulate_drop_event_failure";
--#
-- source: t/non_table_atomic_ddl.test:260
CREATE VIEW v2 AS SELECT * FROM v1;
--#
-- source: t/non_table_atomic_ddl.test:269
SET SESSION DEBUG="+d,simulate_create_view_failure";
--#
-- source: t/non_table_atomic_ddl.test:272
SET SESSION DEBUG="-d,simulate_create_view_failure";
--#
-- source: t/non_table_atomic_ddl.test:301
ALTER VIEW v1 AS SELECT 1 as a1, 2 AS a2;
--#
-- source: t/non_table_atomic_ddl.test:324
SET SESSION DEBUG="+d,simulate_drop_view_failure";
--#
-- source: t/non_table_atomic_ddl.test:327
SET SESSION DEBUG="-d,simulate_drop_view_failure";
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
-- source: t/non_table_atomic_ddl.test:378
SET @orig_lock_wait_timeout= @@global.lock_wait_timeout;
--#
-- source: t/non_table_atomic_ddl.test:389
CREATE VIEW v1 AS SELECT 2 as f2;
--#
-- source: t/non_table_atomic_ddl.test:390
CREATE VIEW v2 AS SELECT f() as f1, v1.f2 FROM v1;
--#
-- source: t/non_table_atomic_ddl.test:394
SET DEBUG_SYNC="rm_table_no_locks_before_delete_table SIGNAL drop_func WAIT_FOR go";
--#
-- source: t/non_table_atomic_ddl.test:398
SET DEBUG_SYNC="now WAIT_FOR drop_func";
--#
-- source: t/non_table_atomic_ddl.test:418
SET DEBUG_SYNC='after_acquiring_mdl_lock_on_routine SIGNAL drop_view WAIT_FOR go';
--#
-- source: t/non_table_atomic_ddl.test:422
SET DEBUG_SYNC='now WAIT_FOR drop_view';
--#
-- source: t/non_table_atomic_ddl.test:435
LOCK TABLES v1 WRITE;
--#
-- source: t/non_table_atomic_ddl.test:460
SET SESSION DEBUG='+d,fail_while_acquiring_dd_object';
--#
-- source: t/non_table_atomic_ddl.test:464
ALTER FUNCTION f1 COMMENT "wl9173";
--#
-- source: t/non_table_atomic_ddl.test:469
SET SESSION DEBUG='-d,fail_while_acquiring_dd_object';
--#
-- source: t/non_table_atomic_ddl.test:472
SET SESSION DEBUG='+d,fail_while_acquiring_routine_schema_obj';
--#
-- source: t/non_table_atomic_ddl.test:475
SET SESSION DEBUG='-d,fail_while_acquiring_routine_schema_obj';
--#
-- source: t/non_table_atomic_ddl.test:478
SET SESSION DEBUG='+d,fail_while_acquiring_view_obj';
--#
-- source: t/non_table_atomic_ddl.test:481
SET SESSION DEBUG='-d,fail_while_acquiring_view_obj';
--#
-- source: t/non_table_atomic_ddl.test:491
SET DEBUG='+d,fail_while_dropping_dd_object';
--#
-- source: t/non_table_atomic_ddl.test:494
SET DEBUG='-d,fail_while_dropping_dd_object';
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
-- source: t/nth.test:41
PREPARE p FROM "SELECT id, sex, NTH_VALUE(id, ?) OVER () FROM t1";
--#
-- source: t/nth.test:46
SET @p1= NULL;
--#
-- source: t/nth.test:49
SET @p1= '1';
--#
-- source: t/nth.test:53
SET @p1= 1.2;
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
-- source: t/nth_explain.test:25
EXPLAIN FORMAT=JSON SELECT id, sex, NTH_VALUE(id, 1) OVER () FROM t1;
--#
-- source: t/nth_explain.test:26
EXPLAIN FORMAT=JSON SELECT id, sex, NTH_VALUE(id, 3) OVER () FROM t1;
--#
-- source: t/nth_explain.test:28
EXPLAIN FORMAT=JSON SELECT id, sex, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (PARTITION BY sex);
--#
-- source: t/nth_explain.test:29
EXPLAIN FORMAT=JSON SELECT id, sex, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (PARTITION BY id);
--#
-- source: t/nth_explain.test:32
EXPLAIN FORMAT=JSON SELECT id, sex, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY ID ROWS UNBOUNDED PRECEDING);
--#
-- source: t/nth_explain.test:33
EXPLAIN FORMAT=JSON SELECT id, sex, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY ID RANGE UNBOUNDED PRECEDING);
--#
-- source: t/nth_explain.test:37
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, sex, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY D ROWS 2 PRECEDING);
--#
-- source: t/nth_explain.test:38
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, sex, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY D RANGE 2 PRECEDING);
--#
-- source: t/nth_explain.test:40
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D ROWS 2 PRECEDING);
--#
-- source: t/nth_explain.test:41
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D ASC ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/nth_explain.test:42
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D ASC ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/nth_explain.test:44
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D RANGE 2 PRECEDING);
--#
-- source: t/nth_explain.test:45
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/nth_explain.test:46
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/nth_explain.test:49
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, sex, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY D DESC ROWS 2 PRECEDING);
--#
-- source: t/nth_explain.test:50
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, sex, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY D DESC RANGE 2 PRECEDING);
--#
-- source: t/nth_explain.test:52
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D DESC ROWS 2 PRECEDING);
--#
-- source: t/nth_explain.test:53
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D DESC ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/nth_explain.test:54
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D DESC ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/nth_explain.test:56
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D DESC RANGE 2 PRECEDING);
--#
-- source: t/nth_explain.test:57
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D DESC RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/nth_explain.test:58
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, COUNT(*) OVER w, NTH_VALUE(d, 2) OVER w FROM t1 WINDOW w as (ORDER BY D DESC RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/nth_explain.test:62
EXPLAIN FORMAT=JSON SELECT id, sex, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY id);
--#
-- source: t/nth_explain.test:67
EXPLAIN FORMAT=JSON SELECT id, sex, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY ID ROWS 2 PRECEDING);
--#
-- source: t/nth_explain.test:68
EXPLAIN FORMAT=JSON SELECT id, sex, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY ID RANGE 2 PRECEDING);
--#
-- source: t/nth_explain.test:70
EXPLAIN FORMAT=JSON SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID ROWS 2 PRECEDING);
--#
-- source: t/nth_explain.test:71
EXPLAIN FORMAT=JSON SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID ASC ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/nth_explain.test:72
EXPLAIN FORMAT=JSON SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID ASC ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/nth_explain.test:74
EXPLAIN FORMAT=JSON SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID RANGE 2 PRECEDING);
--#
-- source: t/nth_explain.test:75
EXPLAIN FORMAT=JSON SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/nth_explain.test:76
EXPLAIN FORMAT=JSON SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/nth_explain.test:79
EXPLAIN FORMAT=JSON SELECT id, sex, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY ID DESC ROWS 2 PRECEDING);
--#
-- source: t/nth_explain.test:80
EXPLAIN FORMAT=JSON SELECT id, sex, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (PARTITION BY SEX ORDER BY ID DESC RANGE 2 PRECEDING);
--#
-- source: t/nth_explain.test:82
EXPLAIN FORMAT=JSON SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID DESC ROWS 2 PRECEDING);
--#
-- source: t/nth_explain.test:83
EXPLAIN FORMAT=JSON SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID DESC ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/nth_explain.test:84
EXPLAIN FORMAT=JSON SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID DESC ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/nth_explain.test:86
EXPLAIN FORMAT=JSON SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID DESC RANGE 2 PRECEDING);
--#
-- source: t/nth_explain.test:87
EXPLAIN FORMAT=JSON SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID DESC RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/nth_explain.test:88
EXPLAIN FORMAT=JSON SELECT id, COUNT(*) OVER w, NTH_VALUE(id, 2) OVER w FROM t1 WINDOW w as (ORDER BY ID DESC RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/nth_explain.test:92
EXPLAIN FORMAT=TREE SELECT id, COUNT(*) OVER w,
       NTH_VALUE(id, 3) OVER w,
       FIRST_VALUE(id) OVER w,
       NTH_VALUE(id, 1) OVER w,
       NTH_VALUE(id, 2) OVER w FROM t1
  WINDOW w AS (ORDER BY id ASC ROWS BETWEEN 2 PRECEDING AND CURRENT ROW);
--#
-- source: t/nth_explain.test:101
EXPLAIN FORMAT=TREE SELECT id, SUM(d) OVER w, COUNT(*) OVER w,
       NTH_VALUE(id, 3) OVER w,
       FIRST_VALUE(id) OVER w,
       NTH_VALUE(id, 1) OVER w,
       NTH_VALUE(id, 2) OVER w FROM t1
  WINDOW w AS (ORDER BY id ASC ROWS BETWEEN 2 PRECEDING AND CURRENT ROW);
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
-- source: t/null.test:126
alter table t1 change i i int not null;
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
-- source: t/null.test:216
alter table bug19145a alter column e set default null;
--#
-- source: t/null.test:217
alter table bug19145a alter column s set default null;
--#
-- source: t/null.test:220
alter table bug19145b alter column e set default null;
--#
-- source: t/null.test:221
alter table bug19145b alter column s set default null;
--#
-- source: t/null.test:226
alter table bug19145c alter column e set default null;
--#
-- source: t/null.test:230
alter table bug19145c alter column s set default null;
--#
-- source: t/null.test:233
show create table bug19145a;
--#
-- source: t/null.test:234
show create table bug19145b;
--#
-- source: t/null.test:235
show create table bug19145c;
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
-- source: t/null.test:316
show status like 'handler_read_key';
--#
-- source: t/null.test:322
SELECT NULL <=> (0 <=> NULL);
--#
-- source: t/odbc.test:7
set @@session.sql_auto_is_null=1;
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
-- source: t/odbc.test:75
set @@session.sql_auto_is_null=default;
--#
-- source: t/offline_mode_kill.test:14
SET @original_offline_mode = @@global.offline_mode;
--#
-- source: t/offline_mode_kill.test:21
create user regular@localhost identified by 'regular';
--#
-- source: t/offline_mode_kill.test:22
grant SYSTEM_VARIABLES_ADMIN on *.* to regular@localhost;
--#
-- source: t/offline_mode_kill.test:26
create user power@localhost identified by 'power';
--#
-- source: t/offline_mode_kill.test:27
grant SYSTEM_USER, SYSTEM_VARIABLES_ADMIN on *.* to power@localhost;
--#
-- source: t/offline_mode_kill.test:31
create user super@localhost identified by 'super';
--#
-- source: t/offline_mode_kill.test:32
grant SYSTEM_VARIABLES_ADMIN, CONNECTION_ADMIN on *.* to super@localhost;
--#
-- source: t/offline_mode_kill.test:36
create user sysadmin@localhost identified by 'sysadmin';
--#
-- source: t/offline_mode_kill.test:37
grant SYSTEM_VARIABLES_ADMIN, CONNECTION_ADMIN, SYSTEM_USER on *.* to sysadmin@localhost;
--#
-- source: t/offline_mode_kill.test:135
DROP USER regular@localhost;
--#
-- source: t/offline_mode_kill.test:136
DROP USER power@localhost;
--#
-- source: t/offline_mode_kill.test:137
DROP USER super@localhost;
--#
-- source: t/offline_mode_kill.test:138
DROP USER sysadmin@localhost;
--#
-- source: t/offline_mode_privileges.test:23
CREATE USER base@localhost IDENTIFIED BY 'base';
--#
-- source: t/offline_mode_privileges.test:27
CREATE USER regular@localhost IDENTIFIED BY 'regular';
--#
-- source: t/offline_mode_privileges.test:28
GRANT SYSTEM_VARIABLES_ADMIN ON *.* TO regular@localhost;
--#
-- source: t/offline_mode_privileges.test:32
CREATE USER power@localhost IDENTIFIED BY 'power';
--#
-- source: t/offline_mode_privileges.test:33
GRANT SYSTEM_USER, SYSTEM_VARIABLES_ADMIN ON *.* TO power@localhost;
--#
-- source: t/offline_mode_privileges.test:37
CREATE USER super@localhost IDENTIFIED BY 'super';
--#
-- source: t/offline_mode_privileges.test:38
GRANT SUPER ON *.* TO super@localhost;
--#
-- source: t/offline_mode_privileges.test:42
CREATE USER admin@localhost IDENTIFIED BY 'admin';
--#
-- source: t/offline_mode_privileges.test:43
GRANT SYSTEM_VARIABLES_ADMIN, CONNECTION_ADMIN ON *.* TO admin@localhost;
--#
-- source: t/offline_mode_privileges.test:47
CREATE USER superadmin@localhost IDENTIFIED BY 'superadmin';
--#
-- source: t/offline_mode_privileges.test:48
GRANT SYSTEM_VARIABLES_ADMIN, CONNECTION_ADMIN, SUPER ON *.* TO superadmin@localhost;
--#
-- source: t/offline_mode_privileges.test:52
CREATE USER sysadmin@localhost IDENTIFIED BY 'sysadmin';
--#
-- source: t/offline_mode_privileges.test:53
GRANT SYSTEM_VARIABLES_ADMIN, CONNECTION_ADMIN, SYSTEM_USER ON *.* TO sysadmin@localhost;
--#
-- source: t/offline_mode_privileges.test:119
DROP USER base@localhost;
--#
-- source: t/offline_mode_privileges.test:123
DROP USER admin@localhost;
--#
-- source: t/offline_mode_privileges.test:124
DROP USER superadmin@localhost;
--#
-- source: t/olap.test:6
SET @sav_dpi= @@div_precision_increment;
--#
-- source: t/olap.test:7
SET div_precision_increment= 5;
--#
-- source: t/olap.test:8
SHOW VARIABLES LIKE 'div_precision_increment';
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
-- source: t/olap.test:443
analyze table v1,t1;
--#
-- source: t/olap.test:444
EXPLAIN SELECT type FROM v1 GROUP BY type WITH ROLLUP;
--#
-- source: t/olap.test:457
CREATE VIEW v1 AS
  SELECT a, LENGTH(a), COUNT(*) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:460
DESC v1;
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
-- source: t/olap.test:507
EXPLAIN FORMAT=tree
SELECT a, b FROM t1, t2 GROUP BY a, b WITH ROLLUP;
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
-- source: t/olap.test:713
PREPARE ps FROM "SELECT a FROM t1 GROUP BY a WITH ROLLUP HAVING GROUPING(a)=0";
--#
-- source: t/olap.test:715
PREPARE ps FROM
"SELECT a FROM t1 GROUP BY a WITH ROLLUP HAVING GROUPING(a)=1";
--#
-- source: t/olap.test:721
PREPARE ps FROM "SELECT GROUPING(a) FROM v GROUP BY a WITH ROLLUP";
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
-- source: t/olap.test:807
PREPARE ps FROM
  "SELECT COALESCE(a,'rollup_null') FROM v GROUP BY a WITH ROLLUP";
--#
-- source: t/olap.test:811
DROP PREPARE ps;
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
-- source: t/olap.test:887
EXPLAIN FORMAT=tree SELECT i, j, i+j, AVG(j) over () from t1 GROUP BY i,j
WITH ROLLUP HAVING i+j is NULL ORDER BY i;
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
