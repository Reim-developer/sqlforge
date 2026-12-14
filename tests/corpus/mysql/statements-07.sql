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
-- source: t/func_group.test:169
insert into t1 values (2,null);
--#
-- source: t/func_group.test:171
select SQL_BIG_RESULT a,count(b), sum(b), avg(b), std(b), min(b), max(b), bit_and(b), bit_or(b) from t1 group by a;
--#
-- source: t/func_group.test:172
insert into t1 values (2,1);
--#
-- source: t/func_group.test:175
insert into t1 values (3,1);
--#
-- source: t/func_group.test:177
select SQL_BIG_RESULT a,count(b), sum(b), avg(b), std(b), min(b), max(b), bit_and(b), bit_or(b), bit_xor(b) from t1 group by a;
--#
-- source: t/func_group.test:179
explain select SQL_BIG_RESULT a,count(b), sum(b), avg(b), std(b), min(b), max(b), bit_and(b), bit_or(b), bit_xor(b) from t1 group by a;
--#
-- source: t/func_group.test:185
create table t1 (col int);
--#
-- source: t/func_group.test:186
insert into t1 values (-1), (-2), (-3);
--#
-- source: t/func_group.test:187
select bit_and(col), bit_or(col) from t1;
--#
-- source: t/func_group.test:188
select SQL_BIG_RESULT bit_and(col), bit_or(col) from t1 group by col;
--#
-- source: t/func_group.test:196
select avg(2) from t1;
--#
-- source: t/func_group.test:204
create table t1(
  a1 char(3) primary key,
  a2 smallint,
  a3 char(3),
  a4 real,
  a5 date,
  key k1(a2,a3),
  key k2(a4,a1),
  key k3(a5,a1)
);
--#
-- source: t/func_group.test:214
create table t2(
  a1 char(3) primary key,
  a2 char(17),
  a3 char(2),
  a4 char(3),
  key k1(a3, a2),
  key k2(a4)
);
--#
-- source: t/func_group.test:236
insert into t1 values('KKK',3,'ATL',null,null);
--#
-- source: t/func_group.test:237
insert into t1 values('XXX',null,'MIN',null,null);
--#
-- source: t/func_group.test:238
insert into t1 values('WWW',1,'LED',null,null);
--#
-- source: t/func_group.test:241
insert into t2 values('TKF','Seattle','WA','AME');
--#
-- source: t/func_group.test:242
insert into t2 values('LCC','Los Angeles','CA','TWU');
--#
-- source: t/func_group.test:243
insert into t2 values('DEN','Denver','CO','BDL');
--#
-- source: t/func_group.test:244
insert into t2 values('SDC','San Diego','CA','TWU');
--#
-- source: t/func_group.test:245
insert into t2 values('NOL','New Orleans','LA','GTM');
--#
-- source: t/func_group.test:246
insert into t2 values('LAK','Los Angeles','CA','TWU');
--#
-- source: t/func_group.test:247
insert into t2 values('AAA','AAA','AA','AME');
--#
-- source: t/func_group.test:260
explain 
select min(a1) from t1;
--#
-- source: t/func_group.test:262
select min(a1) from t1;
--#
-- source: t/func_group.test:263
explain 
select max(a4) from t1;
--#
-- source: t/func_group.test:265
select max(a4) from t1;
--#
-- source: t/func_group.test:266
explain 
select min(a5), max(a5) from t1;
--#
-- source: t/func_group.test:268
select min(a5), max(a5) from t1;
--#
-- source: t/func_group.test:269
explain 
select min(a3) from t1 where a2 = 2;
--#
-- source: t/func_group.test:271
select min(a3) from t1 where a2 = 2;
--#
-- source: t/func_group.test:272
explain 
select min(a1), max(a1) from t1 where a4 = 0.080;
--#
-- source: t/func_group.test:274
select min(a1), max(a1) from t1 where a4 = 0.080;
--#
-- source: t/func_group.test:276
explain 
select min(t1.a5), max(t2.a3) from t1, t2;
--#
-- source: t/func_group.test:278
select min(t1.a5), max(t2.a3) from t1, t2;
--#
-- source: t/func_group.test:279
explain 
select min(t1.a3), max(t2.a2) from t1, t2 where t1.a2 = 0 and t2.a3 = 'CA';
--#
-- source: t/func_group.test:281
select min(t1.a3), max(t2.a2) from t1, t2 where t1.a2 = 0 and t2.a3 = 'CA';
--#
-- source: t/func_group.test:286
explain 
select min(a1) from t1 where a1 > 'KKK';
--#
-- source: t/func_group.test:288
select min(a1) from t1 where a1 > 'KKK';
--#
-- source: t/func_group.test:289
explain 
select min(a1) from t1 where a1 >= 'KKK';
--#
-- source: t/func_group.test:291
select min(a1) from t1 where a1 >= 'KKK';
--#
-- source: t/func_group.test:292
explain 
select max(a3) from t1 where a2 = 2 and a3 < 'SEA';
--#
-- source: t/func_group.test:294
select max(a3) from t1 where a2 = 2 and a3 < 'SEA';
--#
-- source: t/func_group.test:298
explain 
select max(a3) from t1 where a2 is null;
--#
-- source: t/func_group.test:300
select max(a3) from t1 where a2 is null;
--#
-- source: t/func_group.test:301
explain 
select max(a3) from t1 where a2 = 0 and a3 between 'K' and 'Q';
--#
-- source: t/func_group.test:303
select max(a3) from t1 where a2 = 0 and a3 between 'K' and 'Q';
--#
-- source: t/func_group.test:304
explain
select min(a1), max(a1) from t1 where a1 between 'A' and 'P';
--#
-- source: t/func_group.test:306
select min(a1), max(a1) from t1 where a1 between 'A' and 'P';
--#
-- source: t/func_group.test:307
explain 
select max(a3) from t1 where a3 < 'SEA' and a2 = 2 and a3 <= 'MIN';
--#
-- source: t/func_group.test:309
select max(a3) from t1 where a3 < 'SEA' and a2 = 2 and a3 <= 'MIN';
--#
-- source: t/func_group.test:310
explain 
select max(a3) from t1 where a3 = 'MIN' and a2 = 2;
--#
-- source: t/func_group.test:312
select max(a3) from t1 where a3 = 'MIN' and a2 = 2;
--#
-- source: t/func_group.test:313
explain 
select max(a3) from t1 where a3 = 'DEN' and a2 = 2;
--#
-- source: t/func_group.test:315
select max(a3) from t1 where a3 = 'DEN' and a2 = 2;
--#
-- source: t/func_group.test:317
explain
select max(t1.a3), min(t2.a2) from t1, t2 where t1.a2 = 2 and t1.a3 < 'MIN' and t2.a3 = 'CA';
--#
-- source: t/func_group.test:319
select max(t1.a3), min(t2.a2) from t1, t2 where t1.a2 = 2 and t1.a3 < 'MIN' and t2.a3 = 'CA';
--#
-- source: t/func_group.test:321
explain
select max(a3) from t1 where a2 is null and a2 = 2;
--#
-- source: t/func_group.test:323
select max(a3) from t1 where a2 is null and a2 = 2;
--#
-- source: t/func_group.test:325
explain
select max(a2) from t1 where a2 >= 1;
--#
-- source: t/func_group.test:327
select max(a2) from t1 where a2 >= 1;
--#
-- source: t/func_group.test:328
explain
select min(a3) from t1 where a2 = 2 and a3 < 'SEA';
--#
-- source: t/func_group.test:330
select min(a3) from t1 where a2 = 2 and a3 < 'SEA';
--#
-- source: t/func_group.test:332
explain
select min(a3) from t1 where a2 = 4;
--#
-- source: t/func_group.test:334
select min(a3) from t1 where a2 = 4;
--#
-- source: t/func_group.test:335
explain
select min(a3) from t1 where a2 = 2 and a3 > 'SEA';
--#
-- source: t/func_group.test:337
select min(a3) from t1 where a2 = 2 and a3 > 'SEA';
--#
-- source: t/func_group.test:338
explain
select (min(a4)+max(a4))/2 from t1;
--#
-- source: t/func_group.test:340
select (min(a4)+max(a4))/2 from t1;
--#
-- source: t/func_group.test:341
explain
select min(a3) from t1 where 2 = a2;
--#
-- source: t/func_group.test:343
select min(a3) from t1 where 2 = a2;
--#
-- source: t/func_group.test:344
explain
select max(a3) from t1 where a2 = 2 and 'SEA' > a3;
--#
-- source: t/func_group.test:346
select max(a3) from t1 where a2 = 2 and 'SEA' > a3;
--#
-- source: t/func_group.test:347
explain
select max(a3) from t1 where a2 = 2 and 'SEA' < a3;
--#
-- source: t/func_group.test:349
select max(a3) from t1 where a2 = 2 and 'SEA' < a3;
--#
-- source: t/func_group.test:350
explain
select min(a3) from t1 where a2 = 2 and a3 >= 'CHI';
--#
-- source: t/func_group.test:352
select min(a3) from t1 where a2 = 2 and a3 >= 'CHI';
--#
-- source: t/func_group.test:353
explain
select min(a3) from t1 where a2 = 2 and a3 >= 'CHI' and a3 < 'SEA';
--#
-- source: t/func_group.test:355
select min(a3) from t1 where a2 = 2 and a3 >= 'CHI' and a3 < 'SEA';
--#
-- source: t/func_group.test:356
explain
select min(a3) from t1 where a2 = 2 and a3 >= 'CHI' and a3 = 'MIN';
--#
-- source: t/func_group.test:358
select min(a3) from t1 where a2 = 2 and a3 >= 'CHI' and a3 = 'MIN';
--#
-- source: t/func_group.test:359
explain
select min(a3) from t1 where a2 = 2 and a3 >= 'SEA' and a3 = 'MIN';
--#
-- source: t/func_group.test:361
select min(a3) from t1 where a2 = 2 and a3 >= 'SEA' and a3 = 'MIN';
--#
-- source: t/func_group.test:363
explain
select min(t1.a1), min(t2.a4) from t1,t2 where t1.a1 < 'KKK' and t2.a4 < 'KKK';
--#
-- source: t/func_group.test:365
select min(t1.a1), min(t2.a4) from t1,t2 where t1.a1 < 'KKK' and t2.a4 < 'KKK';
--#
-- source: t/func_group.test:369
explain 
select min(a1) from t1 where a1 > 'KKK' or a1 < 'XXX';
--#
-- source: t/func_group.test:371
explain 
select min(a1) from t1 where a1 != 'KKK';
--#
-- source: t/func_group.test:373
explain
select max(a3) from t1 where a2 < 2 and a3 < 'SEA';
--#
-- source: t/func_group.test:375
explain
select max(t1.a3), min(t2.a2) from t1, t2 where t1.a2 = 2 and t1.a3 < 'MIN' and t2.a3 > 'CA';
--#
-- source: t/func_group.test:378
explain
select min(a4 - 0.01) from t1;
--#
-- source: t/func_group.test:380
explain
select max(a4 + 0.01) from t1;
--#
-- source: t/func_group.test:382
explain
select min(a3) from t1 where (a2 +1 ) is null;
--#
-- source: t/func_group.test:384
explain
select min(a3) from t1 where (a2 + 1) = 2;
--#
-- source: t/func_group.test:386
explain
select min(a3) from t1 where 2 = (a2 + 1);
--#
-- source: t/func_group.test:388
explain
select min(a2) from t1 where a2 < 2 * a2 - 8;
--#
-- source: t/func_group.test:390
explain
select min(a1) from t1  where a1 between a3 and 'KKK';
--#
-- source: t/func_group.test:392
explain
select min(a4) from t1  where (a4 + 0.01) between 0.07 and 0.08;
--#
-- source: t/func_group.test:394
explain
select concat(min(t1.a1),min(t2.a4)) from t1, t2 where t2.a4 <> 'AME';
--#
-- source: t/func_group.test:408
create table t1 (a char(10));
--#
-- source: t/func_group.test:410
select coercibility(max(a)) from t1;
--#
-- source: t/func_group.test:416
create table t1 (a char character set latin2);
--#
-- source: t/func_group.test:417
insert into t1 values ('a'),('b');
--#
-- source: t/func_group.test:418
select charset(max(a)), coercibility(max(a)),
       charset(min(a)), coercibility(min(a)) from t1;
--#
-- source: t/func_group.test:421
create table t2 select max(a),min(a) from t1;
--#
-- source: t/func_group.test:424
create table t2 select concat(a) from t1;
--#
-- source: t/func_group.test:426
drop table t2,t1;
--#
-- source: t/func_group.test:433
select max(a) as b from t1 having b=1;
--#
-- source: t/func_group.test:434
select a from t1 having a=1;
--#
-- source: t/func_group.test:442
select variance(2) from t1;
--#
-- source: t/func_group.test:443
select stddev(2) from t1;
--#
-- source: t/func_group.test:459
create table t1 (a int, primary key(a));
--#
-- source: t/func_group.test:472
CREATE TABLE t1 (a int primary key);
--#
-- source: t/func_group.test:475
SELECT MAX(a) FROM t1 WHERE a > 5;
--#
-- source: t/func_group.test:476
SELECT MIN(a) FROM t1 WHERE a < 0;
--#
-- source: t/func_group.test:484
CREATE TABLE t1 (
  id int(10) unsigned NOT NULL auto_increment,
  val enum('one','two','three') NOT NULL default 'one',
  PRIMARY KEY  (id)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;
--#
-- source: t/func_group.test:490
INSERT INTO t1 VALUES
(1,'one'),(2,'two'),(3,'three'),(4,'one'),(5,'two');
--#
-- source: t/func_group.test:493
select val, count(*) from t1 group by val;
--#
-- source: t/func_group.test:496
CREATE TABLE t1 (
  id int(10) unsigned NOT NULL auto_increment,
  val set('one','two','three') NOT NULL default 'one',
  PRIMARY KEY  (id)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;
--#
-- source: t/func_group.test:512
create table t1(a int, b datetime);
--#
-- source: t/func_group.test:513
insert into t1 values (1, NOW()), (2, NOW());
--#
-- source: t/func_group.test:514
create table t2 select MAX(b) from t1 group by a;
--#
-- source: t/func_group.test:522
create table t1(f1 datetime);
--#
-- source: t/func_group.test:523
insert into t1 values (now());
--#
-- source: t/func_group.test:524
create table t2 select f2 from (select max(now()) f2 from t1) a;
--#
-- source: t/func_group.test:527
create table t2 select f2 from (select now() f2 from t1) a;
--#
-- source: t/func_group.test:529
drop table t2, t1;
--#
-- source: t/func_group.test:535
CREATE TABLE t1(
  id int PRIMARY KEY,
  a  int,
  b  int,
  INDEX i_b_id(a,b,id),
  INDEX i_id(a,id)
);
--#
-- source: t/func_group.test:542
INSERT INTO t1 VALUES 
  (1,1,4), (2,2,1), (3,1,3), (4,2,1), (5,1,1);
--#
-- source: t/func_group.test:544
SELECT MAX(id) FROM t1 WHERE id < 3 AND a=2 AND b=6;
--#
-- source: t/func_group.test:549
CREATE TABLE t1(
  id int PRIMARY KEY,
  a  int,
  b  int,
  INDEX i_id(a,id),
  INDEX i_b_id(a,b,id)
);
--#
-- source: t/func_group.test:570
CREATE TABLE t1 (id int PRIMARY KEY, b char(3), INDEX(b));
--#
-- source: t/func_group.test:571
INSERT INTO t1 VALUES (1,'xx'), (2,'aa');
--#
-- source: t/func_group.test:575
SELECT MAX(b) FROM t1 WHERE b < 'ppppp';
--#
-- source: t/func_group.test:577
SELECT MAX(b) FROM t1 WHERE b < 'pp';
--#
-- source: t/func_group.test:580
CREATE TABLE t1 (id int PRIMARY KEY, b char(16), INDEX(b(4)));
--#
-- source: t/func_group.test:581
INSERT INTO t1 VALUES (1, 'xxxxbbbb'), (2, 'xxxxaaaa');
--#
-- source: t/func_group.test:583
SELECT MAX(b) FROM t1;
--#
-- source: t/func_group.test:584
EXPLAIN SELECT MAX(b) FROM t1;
--#
-- source: t/func_group.test:587
CREATE TABLE t1 (id int , b varchar(512), INDEX(b(250))) COLLATE latin1_bin;
--#
-- source: t/func_group.test:588
INSERT INTO t1 VALUES
  (1,CONCAT(REPEAT('_', 250), "qq")), (1,CONCAT(REPEAT('_', 250), "zz")),
  (1,CONCAT(REPEAT('_', 250), "aa")), (1,CONCAT(REPEAT('_', 250), "ff"));
--#
-- source: t/func_group.test:600
INSERT INTO t1 VALUES (1,1),(1,2),(2,3);
--#
-- source: t/func_group.test:602
SELECT (SELECT COUNT(DISTINCT t1.b)) FROM t1 GROUP BY t1.a;
--#
-- source: t/func_group.test:603
SELECT (SELECT COUNT(DISTINCT 12)) FROM t1 GROUP BY t1.a;
--#
-- source: t/func_group.test:605
SELECT AVG(2), BIT_AND(2), BIT_OR(2), BIT_XOR(2), COUNT(*), COUNT(12),
       COUNT(DISTINCT 12), MIN(2),MAX(2),STD(2), VARIANCE(2),SUM(2),
       GROUP_CONCAT(2),GROUP_CONCAT(DISTINCT 2);
--#
-- source: t/func_group.test:615
create table t2 (ff double);
--#
-- source: t/func_group.test:616
insert into t2 values (2.2);
--#
-- source: t/func_group.test:617
select cast(sum(distinct ff) as decimal(5,2)) from t2;
--#
-- source: t/func_group.test:618
select cast(sum(distinct ff) as signed) from t2;
--#
-- source: t/func_group.test:619
select cast(variance(ff) as decimal(10,3)) from t2;
--#
-- source: t/func_group.test:620
select cast(min(ff) as decimal(5,2)) from t2;
--#
-- source: t/func_group.test:622
create table t1 (df decimal(5,1));
--#
-- source: t/func_group.test:623
insert into t1 values(1.1);
--#
-- source: t/func_group.test:624
insert into t1 values(2.2);
--#
-- source: t/func_group.test:625
select cast(sum(distinct df) as signed) from t1;
--#
-- source: t/func_group.test:626
select cast(min(df) as signed) from t1;
--#
-- source: t/func_group.test:627
select 1e8 * sum(distinct df) from t1;
--#
-- source: t/func_group.test:628
select 1e8 * min(df) from t1;
--#
-- source: t/func_group.test:630
create table t3 (ifl int);
--#
-- source: t/func_group.test:631
insert into t3 values(1), (2);
--#
-- source: t/func_group.test:632
select cast(min(ifl) as decimal(5,2)) from t3;
--#
-- source: t/func_group.test:642
INSERT INTO t1 VALUES (1,0.00),(1,1.00), (1,2.00), (2,10.00), (2,11.00), (2,12.00), (2,13.00);
--#
-- source: t/func_group.test:643
select id, stddev_pop(value1), var_pop(value1), stddev_samp(value1), var_samp(value1) from t1 group by id;
--#
-- source: t/func_group.test:650
CREATE TABLE t1 (col1 decimal(16,12));
--#
-- source: t/func_group.test:651
INSERT INTO t1 VALUES (-5.00000000001),(-5.00000000002),(-5.00000000003),(-5.00000000000),(-5.00000000001),(-5.00000000002);
--#
-- source: t/func_group.test:654
select col1,count(col1),sum(col1),avg(col1) from t1 group by col1;
--#
-- source: t/func_group.test:661
create table t1 (col1 decimal(16,12));
--#
-- source: t/func_group.test:662
insert into t1 values (-5.00000000001);
--#
-- source: t/func_group.test:665
select col1,sum(col1),max(col1),min(col1) from t1 group by col1;
--#
-- source: t/func_group.test:667
insert into t1 values (5.00000000001);
--#
-- source: t/func_group.test:677
CREATE TABLE t1 (a VARCHAR(400)) charset latin1;
--#
-- source: t/func_group.test:678
INSERT INTO t1 (a) VALUES ("A"), ("a"), ("a "), ("a   "),
                          ("B"), ("b"), ("b "), ("b   ");
--#
-- source: t/func_group.test:687
CREATE TABLE t1 (a int, b int, c int);
--#
-- source: t/func_group.test:688
INSERT INTO t1 (a, b, c) VALUES
  (1,1,1), (1,1,2), (1,1,3),
  (1,2,1), (1,2,2), (1,2,3),
  (1,3,1), (1,3,2), (1,3,3),
  (2,1,1), (2,1,2), (2,1,3),
  (2,2,1), (2,2,2), (2,2,3),
  (2,3,1), (2,3,2), (2,3,3),
  (3,1,1), (3,1,2), (3,1,3),
  (3,2,1), (3,2,2), (3,2,3),
  (3,3,1), (3,3,2), (3,3,3);
--#
-- source: t/func_group.test:699
SELECT b/c as v, a FROM t1 ORDER BY v, a;
--#
-- source: t/func_group.test:701
SELECT b/c as v, SUM(a) FROM t1 GROUP BY v;
--#
-- source: t/func_group.test:703
SELECT SUM(a) FROM t1 GROUP BY b/c;
--#
-- source: t/func_group.test:714
CREATE TABLE t2 (a INT PRIMARY KEY, b INT);
--#
-- source: t/func_group.test:715
INSERT INTO t2 VALUES (1,1), (3,3);
--#
-- source: t/func_group.test:721
SELECT
  (SELECT SUM(c.a) FROM t1 ttt, t2 ccc 
   WHERE ttt.a = ccc.b AND ttt.a = t.a GROUP BY ttt.a) AS minid   
FROM t1 t, t2 c WHERE t.a = c.b;
--#
-- source: t/func_group.test:733
create table t1 select variance(0);
--#
-- source: t/func_group.test:736
create table t1 select stddev(0);
--#
-- source: t/func_group.test:745
create table bug22555 (i smallint primary key auto_increment, s1 smallint, s2 smallint, e decimal(30,10), o double);
--#
-- source: t/func_group.test:746
insert into bug22555 (s1, s2, e, o) values (53, 78, 11.4276528, 6.828112), (17, 78, 5.916793, 1.8502951), (18, 76, 2.679231, 9.17975591), (31, 62, 6.07831, 0.1), (19, 41, 5.37463, 15.1), (83, 73, 14.567426, 7.959222), (92, 53, 6.10151, 13.1856852), (7, 12, 13.92272, 3.442007), (92, 35, 11.95358909, 6.01376678), (38, 84, 2.572, 7.904571);
--#
-- source: t/func_group.test:747
select std(s1/s2) from bug22555 group by i;
--#
-- source: t/func_group.test:748
select std(e) from bug22555 group by i;
--#
-- source: t/func_group.test:749
select std(o) from bug22555 group by i;
--#
-- source: t/func_group.test:750
drop table bug22555;
--#
-- source: t/func_group.test:752
create table bug22555 (i smallint, s1 smallint, s2 smallint, o1 double, o2 double, e1 decimal, e2 decimal);
--#
-- source: t/func_group.test:753
insert into bug22555 values (1,53,78,53,78,53,78),(2,17,78,17,78,17,78),(3,18,76,18,76,18,76);
--#
-- source: t/func_group.test:754
select i, count(*) from bug22555 group by i;
--#
-- source: t/func_group.test:755
select std(s1/s2) from bug22555 where i=1;
--#
-- source: t/func_group.test:756
select std(s1/s2) from bug22555 where i=2;
--#
-- source: t/func_group.test:757
select std(s1/s2) from bug22555 where i=3;
--#
-- source: t/func_group.test:758
select std(s1/s2) from bug22555 where i=1 group by i;
--#
-- source: t/func_group.test:759
select std(s1/s2) from bug22555 where i=2 group by i;
--#
-- source: t/func_group.test:760
select std(s1/s2) from bug22555 where i=3 group by i;
--#
-- source: t/func_group.test:761
select std(s1/s2) from bug22555 group by i order by i;
--#
-- source: t/func_group.test:762
select i, count(*), std(o1/o2) from bug22555 group by i order by i;
--#
-- source: t/func_group.test:763
select i, count(*), std(e1/e2) from bug22555 group by i order by i;
--#
-- source: t/func_group.test:766
select i, count(*), variance(s1/s2) from bug22555 group by i order by i;
--#
-- source: t/func_group.test:767
select i, count(*), variance(o1/o2) from bug22555 group by i order by i;
--#
-- source: t/func_group.test:768
select i, count(*), variance(e1/e2) from bug22555 group by i order by i;
--#
-- source: t/func_group.test:769
select i, count(*), std(s1/s2) from bug22555 group by i order by i;
--#
-- source: t/func_group.test:785
select i, count(*), round(std(o1/o2), 16) from bug22555 group by i order by i;
--#
-- source: t/func_group.test:787
select std(s1/s2) from bug22555;
--#
-- source: t/func_group.test:788
select std(o1/o2) from bug22555;
--#
-- source: t/func_group.test:789
select std(e1/e2) from bug22555;
--#
-- source: t/func_group.test:795
select round(std(s1/s2), 17) from bug22555;
--#
-- source: t/func_group.test:797
select round(std(e1/e2), 17) from bug22555;
--#
-- source: t/func_group.test:808
create table bug22555 (s smallint, o double, e decimal);
--#
-- source: t/func_group.test:809
insert into bug22555 values (1,1,1),(2,2,2),(3,3,3),(6,6,6),(7,7,7);
--#
-- source: t/func_group.test:810
select var_samp(s), var_pop(s) from bug22555;
--#
-- source: t/func_group.test:811
select var_samp(o), var_pop(o) from bug22555;
--#
-- source: t/func_group.test:812
select var_samp(e), var_pop(e) from bug22555;
--#
-- source: t/func_group.test:816
insert into bug22555 values (null,null,null),(null,null,null);
--#
-- source: t/func_group.test:817
select var_samp(s) as 'null', var_pop(s) as 'null' from bug22555;
--#
-- source: t/func_group.test:818
select var_samp(o) as 'null', var_pop(o) as 'null' from bug22555;
--#
-- source: t/func_group.test:819
select var_samp(e) as 'null', var_pop(e) as 'null' from bug22555;
--#
-- source: t/func_group.test:820
insert into bug22555 values (1,1,1);
--#
-- source: t/func_group.test:821
select var_samp(s) as 'null', var_pop(s) as '0' from bug22555;
--#
-- source: t/func_group.test:822
select var_samp(o) as 'null', var_pop(o) as '0' from bug22555;
--#
-- source: t/func_group.test:823
select var_samp(e) as 'null', var_pop(e) as '0' from bug22555;
--#
-- source: t/func_group.test:824
insert into bug22555 values (2,2,2);
--#
-- source: t/func_group.test:825
select var_samp(s) as '0.5', var_pop(s) as '0.25' from bug22555;
--#
-- source: t/func_group.test:826
select var_samp(o) as '0.5', var_pop(o) as '0.25' from bug22555;
--#
-- source: t/func_group.test:827
select var_samp(e) as '0.5', var_pop(e) as '0.25' from bug22555;
--#
-- source: t/func_group.test:835
create table t1 (a decimal(20));
--#
-- source: t/func_group.test:836
insert into t1 values (12345678901234567890);
--#
-- source: t/func_group.test:837
select count(a) from t1;
--#
-- source: t/func_group.test:838
select count(distinct a) from t1;
--#
-- source: t/func_group.test:845
INSERT INTO t1 VALUES (1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8);
--#
-- source: t/func_group.test:846
INSERT INTO t1 SELECT a, b+8       FROM t1;
--#
-- source: t/func_group.test:847
INSERT INTO t1 SELECT a, b+16      FROM t1;
--#
-- source: t/func_group.test:848
INSERT INTO t1 SELECT a, b+32      FROM t1;
--#
-- source: t/func_group.test:849
INSERT INTO t1 SELECT a, b+64      FROM t1;
--#
-- source: t/func_group.test:850
INSERT INTO t1 SELECT a, b+128     FROM t1;
--#
-- source: t/func_group.test:851
INSERT INTO t1 SELECT a, b+256     FROM t1;
--#
-- source: t/func_group.test:852
INSERT INTO t1 SELECT a, b+512     FROM t1;
--#
-- source: t/func_group.test:853
INSERT INTO t1 SELECT a, b+1024    FROM t1;
--#
-- source: t/func_group.test:854
INSERT INTO t1 SELECT a, b+2048    FROM t1;
--#
-- source: t/func_group.test:855
INSERT INTO t1 SELECT a, b+4096    FROM t1;
--#
-- source: t/func_group.test:856
INSERT INTO t1 SELECT a, b+8192    FROM t1;
--#
-- source: t/func_group.test:857
INSERT INTO t1 SELECT a, b+16384   FROM t1;
--#
-- source: t/func_group.test:858
INSERT INTO t1 SELECT a, b+32768   FROM t1;
--#
-- source: t/func_group.test:859
SELECT a,COUNT(DISTINCT b) AS cnt FROM t1 GROUP BY a HAVING cnt > 50;
--#
-- source: t/func_group.test:860
SELECT a,SUM(DISTINCT b) AS sumation FROM t1 GROUP BY a HAVING sumation > 50;
--#
-- source: t/func_group.test:861
SELECT a,AVG(DISTINCT b) AS average FROM t1 GROUP BY a HAVING average > 50;
--#
-- source: t/func_group.test:869
CREATE TABLE t1 ( a INT, b INT, KEY(a) );
--#
-- source: t/func_group.test:870
INSERT INTO t1 VALUES (NULL, 1), (NULL, 2);
--#
-- source: t/func_group.test:872
EXPLAIN SELECT MIN(a), MIN(b) FROM t1;
--#
-- source: t/func_group.test:873
SELECT MIN(a), MIN(b) FROM t1;
--#
-- source: t/func_group.test:875
CREATE TABLE t2( a INT, b INT, c INT, KEY(a, b) );
--#
-- source: t/func_group.test:876
INSERT INTO t2 ( a, b, c ) VALUES ( 1, NULL, 2 ), ( 1, 3, 4 ), ( 1, 4, 4 );
--#
-- source: t/func_group.test:878
EXPLAIN SELECT MIN(b), MIN(c) FROM t2 WHERE a = 1;
--#
-- source: t/func_group.test:879
SELECT MIN(b), MIN(c) FROM t2 WHERE a = 1;
--#
-- source: t/func_group.test:881
CREATE TABLE t3 (a INT, b INT, c int, KEY(a, b));
--#
-- source: t/func_group.test:882
INSERT INTO t3 VALUES (1, NULL, 1), (2, NULL, 2),  (2, NULL, 2),  (3, NULL, 3);
--#
-- source: t/func_group.test:884
EXPLAIN SELECT MIN(a), MIN(b) FROM t3 where a = 2;
--#
-- source: t/func_group.test:885
SELECT MIN(a), MIN(b) FROM t3 where a = 2;
--#
-- source: t/func_group.test:887
CREATE TABLE t4 (a INT, b INT, c int, KEY(a, b));
--#
-- source: t/func_group.test:888
INSERT INTO t4 VALUES (1, 1, 1), (2, NULL, 2),  (2, NULL, 2),  (3, 1, 3);
--#
-- source: t/func_group.test:890
EXPLAIN SELECT MIN(a), MIN(b) FROM t4 where a = 2;
--#
-- source: t/func_group.test:891
SELECT MIN(a), MIN(b) FROM t4 where a = 2;
--#
-- source: t/func_group.test:892
SELECT MIN(b), min(c) FROM t4 where a = 2;
--#
-- source: t/func_group.test:894
CREATE TABLE t5( a INT, b INT, KEY( a, b) );
--#
-- source: t/func_group.test:895
INSERT INTO t5 VALUES( 1, 1 ), ( 1, 2 );
--#
-- source: t/func_group.test:897
EXPLAIN SELECT MIN(a), MIN(b) FROM t5 WHERE a = 1;
--#
-- source: t/func_group.test:898
SELECT MIN(a), MIN(b) FROM t5 WHERE a = 1;
--#
-- source: t/func_group.test:899
SELECT MIN(a), MIN(b) FROM t5 WHERE a = 1 and b > 1;
--#
-- source: t/func_group.test:923
CREATE TABLE t1 (a int, b date NOT NULL, KEY k1 (a,b));
--#
-- source: t/func_group.test:924
SELECT MIN(b) FROM t1 WHERE a=1 AND b>'2007-08-01';
--#
-- source: t/func_group.test:935
SELECT a FROM t1 HAVING COUNT(*)>2;
--#
-- source: t/func_group.test:937
SELECT COUNT(*), a FROM t1;
--#
-- source: t/func_group.test:956
CREATE VIEW v1 AS SELECT a,(a + 1) AS y FROM t1;
--#
-- source: t/func_group.test:958
EXPLAIN SELECT y FROM v1 GROUP BY v1.y;
--#
-- source: t/func_group.test:968
CREATE TABLE t1(a DOUBLE);
--#
-- source: t/func_group.test:969
INSERT INTO t1 VALUES (10), (20);
--#
-- source: t/func_group.test:970
SELECT AVG(a), CAST(AVG(a) AS DECIMAL) FROM t1;
--#
-- source: t/func_group.test:978
CREATE TABLE derived1 (a bigint(21));
--#
-- source: t/func_group.test:979
INSERT INTO derived1 VALUES (2);
--#
-- source: t/func_group.test:982
CREATE TABLE D (
  pk int(11) NOT NULL AUTO_INCREMENT,
  int_nokey int(11) DEFAULT NULL,
  int_key int(11) DEFAULT NULL,
  filler blob,
  PRIMARY KEY (pk),
  KEY int_key (int_key)
);
--#
-- source: t/func_group.test:991
INSERT INTO D VALUES 
  (39,40,4,repeat('  X', 42)),
  (43,56,4,repeat('  X', 42)),
  (47,12,4,repeat('  X', 42)),
  (71,28,4,repeat('  X', 42)),
  (76,54,4,repeat('  X', 42)),
  (83,45,4,repeat('  X', 42)),
  (105,53,12,NULL);
--#
-- source: t/func_group.test:1003
SELECT 
  (SELECT COUNT( int_nokey ) 
   FROM derived1 AS X 
   WHERE 
     X.int_nokey < 61 
   GROUP BY pk 
   LIMIT 1) 
FROM D AS X 
WHERE X.int_key < 13  
GROUP BY int_nokey LIMIT 1;
--#
-- source: t/func_group.test:1014
DROP TABLE derived1;
--#
-- source: t/func_group.test:1015
DROP TABLE D;
--#
-- source: t/func_group.test:1023
INSERT INTO t1 VALUES (1,1), (1,2), (1,3);
--#
-- source: t/func_group.test:1028
SELECT COUNT(*) FROM t1 where a=1;
--#
-- source: t/func_group.test:1031
SELECT COUNT(*),a FROM t1;
--#
-- source: t/func_group.test:1033
SELECT COUNT(*) FROM t1 a JOIN t1 b ON a.a= b.a;
--#
-- source: t/func_group.test:1036
SELECT COUNT(*), (SELECT count(*) FROM t1 inr WHERE inr.a = outr.a) 
  FROM t1 outr;
--#
-- source: t/func_group.test:1039
SELECT COUNT(*) FROM t1 a JOIN t1 outr 
  ON a.a= (SELECT count(*) FROM t1 inr WHERE inr.a = outr.a);
--#
-- source: t/func_group.test:1058
CREATE TABLE t1 (
  pk INT NOT NULL,
  i INT,
  PRIMARY KEY (pk)
);
--#
-- source: t/func_group.test:1063
INSERT INTO t1 VALUES (1,11),(2,12),(3,13);
--#
-- source: t/func_group.test:1074
SELECT MAX(pk) as max, i
FROM t1
ORDER BY max;
--#
-- source: t/func_group.test:1080
EXPLAIN
SELECT MAX(pk) as max, i
FROM t1
ORDER BY max;
--#
-- source: t/func_group.test:1087
SELECT MAX(pk) as max, i
FROM t1
WHERE pk<2
ORDER BY max;
--#
-- source: t/func_group.test:1102
create table t1 (f1 year, f2 year, f3 date, f4 datetime);
--#
-- source: t/func_group.test:1103
insert into t1 values
  (98,1998,19980101,"1998-01-01 00:00:00"),
  ('00',2000,20000101,"2000-01-01 00:00:01"),
  (02,2002,20020101,"2002-01-01 23:59:59"),
  (60,2060,20600101,"2060-01-01 11:11:11"),
  (70,1970,19700101,"1970-11-11 22:22:22"),
  (NULL,NULL,NULL,NULL);
--#
-- source: t/func_group.test:1110
select min(f1),max(f1) from t1;
--#
-- source: t/func_group.test:1111
select min(f2),max(f2) from t1;
--#
-- source: t/func_group.test:1112
select min(f3),max(f3) from t1;
--#
-- source: t/func_group.test:1113
select min(f4),max(f4) from t1;
--#
-- source: t/func_group.test:1115
select a.f1 as a, b.f1 as b, a.f1 > b.f1 as gt,
       a.f1 < b.f1 as lt, a.f1<=>b.f1 as eq
from t1 a, t1 b;
--#
-- source: t/func_group.test:1119
select a.f1 as a, b.f2 as b, a.f1 > b.f2 as gt,
       a.f1 < b.f2 as lt, a.f1<=>b.f2 as eq
from t1 a, t1 b;
--#
-- source: t/func_group.test:1123
select a.f1 as a, b.f3 as b, a.f1 > b.f3 as gt,
       a.f1 < b.f3 as lt, a.f1<=>b.f3 as eq
from t1 a, t1 b;
--#
-- source: t/func_group.test:1127
select a.f1 as a, b.f4 as b, a.f1 > b.f4 as gt,
       a.f1 < b.f4 as lt, a.f1<=>b.f4 as eq
from t1 a, t1 b;
--#
-- source: t/func_group.test:1130
select *, f1 = f2 from t1;
--#
-- source: t/func_group.test:1142
SELECT MAX((SELECT 1 FROM t1 ORDER BY @var LIMIT 1)) m FROM t1 t2, t1 
       ORDER BY t1.a;
--#
-- source: t/func_group.test:1154
SELECT MAX(TIMESTAMP(RAND(0)));
--#
-- source: t/func_group.test:1155
SELECT MIN(TIMESTAMP(RAND(0)));
--#
-- source: t/func_group.test:1165
SELECT RELEASE_LOCK('aaaaaaaaaaaaaaaaa');
--#
-- source: t/func_group.test:1175
INSERT INTO t1 VALUES (18446668621106209655);
--#
-- source: t/func_group.test:1176
SELECT MAX(LENGTH(a)), LENGTH(MAX(a)), MIN(a), MAX(a), CONCAT(MIN(a)), CONCAT(MAX(a)) FROM t1;
--#
-- source: t/func_group.test:1183
CREATE TABLE t1(f1 YEAR);
--#
-- source: t/func_group.test:1184
INSERT INTO t1 VALUES (0000),(2001);
--#
-- source: t/func_group.test:1186
(SELECT MAX(f1) FROM t1) UNION (SELECT MAX(f1) FROM t1);
--#
-- source: t/func_group.test:1200
CREATE TABLE t1(a int, KEY(a));
--#
-- source: t/func_group.test:1203
SELECT 1 FROM t1 ORDER BY AVG(DISTINCT a);
--#
-- source: t/func_group.test:1209
CREATE TABLE t1(c1 TIME NOT NULL);
--#
-- source: t/func_group.test:1210
INSERT INTO t1 VALUES('837:59:59');
--#
-- source: t/func_group.test:1211
INSERT INTO t1 VALUES('838:59:59');
--#
-- source: t/func_group.test:1212
SELECT MAX(c1) FROM t1;
--#
-- source: t/func_group.test:1220
INSERT INTO t1 VALUES('-00:00:01');
--#
-- source: t/func_group.test:1221
SELECT MAX(c1),MIN(c1) FROM t1;
--#
-- source: t/func_group.test:1229
CREATE TABLE t1 (col_int_nokey int(11));
--#
-- source: t/func_group.test:1230
INSERT INTO t1 VALUES (7),(8),(NULL);
--#
-- source: t/func_group.test:1231
SELECT AVG(DISTINCT col_int_nokey) FROM t1;
--#
-- source: t/func_group.test:1232
SELECT AVG(DISTINCT outr.col_int_nokey) FROM t1 AS outr LEFT JOIN t1 AS outr2 ON
outr.col_int_nokey = outr2.col_int_nokey;
--#
-- source: t/func_group.test:1240
CREATE TABLE t1 (a int, KEY (a));
--#
-- source: t/func_group.test:1242
SELECT MAX(a) FROM t1 WHERE a NOT BETWEEN 3 AND 9;
--#
-- source: t/func_group.test:1251
CREATE TABLE t1 (
  a BLOB,
  b INT)
engine=innodb;
--#
-- source: t/func_group.test:1258
SELECT 0 FROM t1
WHERE 0 = (SELECT group_concat(b)
           FROM t1 t GROUP BY t1.a)
;
--#
-- source: t/func_group.test:1269
CREATE TABLE e1(pk INT, col_date DATE);
--#
-- source: t/func_group.test:1270
CREATE TABLE b1(i INT);
--#
-- source: t/func_group.test:1271
CREATE TABLE bb4(col_int_key INT, KEY(col_int_key)) ENGINE=MYISAM;
--#
-- source: t/func_group.test:1272
INSERT INTO bb4 VALUES(4);
--#
-- source: t/func_group.test:1280
DROP TABLE e1, b1, bb4;
--#
-- source: t/func_group.test:1283
CREATE TABLE t1(pk INT, KEY(pk)) ENGINE=MYISAM;
--#
-- source: t/func_group.test:1285
SELECT MIN(i2.pk) FROM t1 i1 LEFT JOIN t1 i2 ON (i1.pk != i2.pk)
WHERE i2.pk = 1;
--#
-- source: t/func_group.test:1296
CREATE TABLE t1 (
  col_int_key int(11) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
) ENGINE=MyISAM;
--#
-- source: t/func_group.test:1304
CREATE TABLE t2 (
  col_int_key int(11) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
) ENGINE=MyISAM;
--#
-- source: t/func_group.test:1312
INSERT INTO t2 VALUES (4,1,2);
--#
-- source: t/func_group.test:1314
CREATE TABLE t3 (
  col_int int(11) DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
) ENGINE=MyISAM;
--#
-- source: t/func_group.test:1322
INSERT INTO t3 VALUES (3,9,1);
--#
-- source: t/func_group.test:1324
CREATE TABLE t4 (
  col_int_key int(11) DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
) ENGINE=MyISAM;
--#
-- source: t/func_group.test:1352
CREATE TABLE t1 (
  id BIGINT NOT NULL AUTO_INCREMENT,
  f1 BIGINT,
  PRIMARY KEY(id),
  INDEX ix_fd2 (f1)
);
--#
-- source: t/func_group.test:1358
INSERT INTO t1 VALUES (NULL, 1), (NULL, 2), (NULL, 3);
--#
-- source: t/func_group.test:1361
CREATE FUNCTION f1 (par INT) RETURNS INT
    DETERMINISTIC
    SQL SECURITY INVOKER
BEGIN
   RETURN par + 1;
END|
DELIMITER ;|

ANALYZE TABLE t1;
EXPLAIN SELECT f1(MAX(f1)) FROM t1;
SELECT f1(MAX(f1)) FROM t1;

DROP TABLE t1;
DROP FUNCTION f1;

--echo 
--echo 
--echo 

CREATE TABLE t1 (f1 INTEGER,f2 INTEGER);
INSERT INTO t1 VALUES (1,10),(1,20),(2,NULL),(2,NULL),(3,50);
SELECT f1, STD(f2) FROM t1 GROUP BY f1 WITH ROLLUP HAVING STD(f2) IS NULL;
SELECT f1, STD(f2) FROM t1 GROUP BY f1 WITH ROLLUP HAVING STD(f2) IS NOT NULL;
DROP TABLE t1;

--echo 

CREATE TABLE t1 (
  i8 BIGINT UNIQUE,
  dc DECIMAL(10,4) UNIQUE,
  f8 DOUBLE UNIQUE,
  vc VARCHAR(10) UNIQUE
);
INSERT INTO t1 VALUES(123456, 123456.7890, 123456, '123456');

SET @i8=123456;
SET @dc='123456.7890';
SET @f8=123456.0E0;
SET @vc='123456';

PREPARE si8 FROM 'SELECT MAX(i8) FROM t1 WHERE i8 > ?';
PREPARE ei8 FROM 'EXPLAIN SELECT MAX(i8) FROM t1 WHERE i8 > ?';
PREPARE sdc FROM 'SELECT MAX(dc) FROM t1 WHERE dc > ?';
PREPARE edc FROM 'EXPLAIN SELECT MAX(dc) FROM t1 WHERE dc > ?';
PREPARE sf8 FROM 'SELECT MAX(f8) FROM t1 WHERE f8 > ?';
PREPARE ef8 FROM 'EXPLAIN SELECT MAX(f8) FROM t1 WHERE f8 > ?';
PREPARE svc FROM 'SELECT MAX(vc) FROM t1 WHERE vc > ?';
PREPARE evc FROM 'EXPLAIN SELECT MAX(vc) FROM t1 WHERE vc > ?';

SELECT MAX(i8) FROM t1 WHERE i8 > 123456;
EXECUTE si8 USING @i8;
EXPLAIN SELECT MAX(i8) FROM t1 WHERE i8 > 123456;
EXECUTE ei8 USING @i8;
SELECT MAX(dc) FROM t1 WHERE dc > 123456.7890;
EXECUTE sdc USING @dc;
EXPLAIN SELECT MAX(dc) FROM t1 WHERE dc > 123456.7890;
EXECUTE edc USING @dc;
SELECT MAX(f8) FROM t1 WHERE f8 > 123456e0;
EXECUTE sf8 USING @f8;
EXPLAIN SELECT MAX(f8) FROM t1 WHERE f8 > 123456e0;
EXECUTE ef8 USING @f8;
SELECT MAX(vc) FROM t1 WHERE vc > '123456';
EXECUTE svc USING @vc;
EXPLAIN SELECT MAX(vc) FROM t1 WHERE vc > '123456';
EXECUTE evc USING @vc;

DROP TABLE t1;

--echo 
--echo 
--echo 

CREATE TABLE tr (c1 INT);
INSERT INTO tr VALUES (1);


DELIMITER;
--#
-- source: t/func_group.test:1438
CREATE FUNCTION seq_1_to_2() RETURNS INT
BEGIN
  DECLARE limit_value, return_value INT;
  SET limit_value = 2;
  SELECT c1 INTO return_value FROM tr;
  IF (return_value < limit_value) THEN
     UPDATE tr SET c1 = c1 + 1;
  ELSE
     UPDATE tr SET c1 = 1;
  END IF;
  RETURN (return_value);
END|
DELIMITER ;|

CREATE TABLE t1 (c1 INT);
INSERT INTO t1 VALUES (10);
INSERT INTO t1 VALUES (11);

SELECT seq_1_to_2() as seq, COUNT(*) FROM t1 GROUP BY seq;
SELECT FLOOR(seq_1_to_2() * 2) AS val, COUNT(*) FROM t1 GROUP BY val;
SELECT val, COUNT(*) FROM (SELECT FLOOR(seq_1_to_2())+1 val FROM t1) x
  GROUP BY x.val;

DROP TABLE t1, tr;
DROP FUNCTION seq_1_to_2;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1(value double);

INSERT INTO t1 VALUES
(9.33174e+07),
(4.5e+95),
(7.31463e+09),
(1.79769e+308),
(-2.59078e+12),
(2.34165e+21),
(-1.79769e+308),
(0.0);

--error ER_DATA_OUT_OF_RANGE
SELECT STDDEV(value) from t1;

DROP TABLE t1;

CREATE TABLE t2(grp int, value double);

INSERT INTO t2 VALUES
(0, 9.33174e+07),
(1, 4.5e+95),
(0, 7.31463e+09),
(1, 1.79769e+308),
(0, -2.59078e+12),
(1, 2.34165e+21),
(0, -1.79769e+308),
(1, 0.0);

--error ER_DATA_OUT_OF_RANGE
SELECT VARIANCE(value) FROM t2 GROUP BY grp;

DROP TABLE t2;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE t(x INT, KEY (x));
INSERT INTO t VALUES (0), (1), (2), (3), (4), (5), (6);

SELECT MAX(x) FROM t WHERE x <= 1 AND x BETWEEN 3 AND 5;
SELECT MAX(x) FROM t WHERE x BETWEEN 3 AND 5 AND x <= 1;
SELECT MAX(x) FROM t WHERE x < 5 AND x BETWEEN 3 AND 5;
SELECT MAX(x) FROM t WHERE x < 5 AND x BETWEEN 2 AND 4;

SELECT MIN(x) FROM t WHERE x >= 5 AND x BETWEEN 1 AND 3;
SELECT MIN(x) FROM t WHERE x BETWEEN 1 AND 3 AND x >= 5;
SELECT MIN(x) FROM t WHERE x > 1 AND x BETWEEN 1 AND 3;
SELECT MIN(x) FROM t WHERE x > 1 AND x BETWEEN 2 AND 4;

DROP TABLE t;

--echo 
--echo 
--echo 

CREATE TABLE t(x VARCHAR(2), KEY(x));
INSERT INTO t VALUES
  ('01'), ('1'), ('3'), ('5'), ('7'), ('9'), ('11'), ('13');
SELECT MAX(x) FROM t WHERE x < 2;
SELECT MIN(x) FROM t WHERE x > 20;
SELECT MAX(x) FROM t WHERE x BETWEEN 0 AND 2;
SELECT MIN(x) FROM t WHERE x BETWEEN 9 AND 20;
SELECT MIN(x) FROM t WHERE x = 1;
DROP TABLE t;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1(pk INTEGER PRIMARY KEY);
INSERT INTO t1 VALUES(1);

DELIMITER //;

CREATE PROCEDURE p1()
BEGIN
  DECLARE dbl DOUBLE;
  DECLARE deci DECIMAL(10, 2);
  DECLARE intv INTEGER;
  DECLARE str VARBINARY(16);

  SELECT DISTINCT VAR_POP(1) FROM t1 GROUP BY pk INTO dbl;
  SELECT DISTINCT STDDEV_POP(1) FROM t1 GROUP BY pk INTO dbl;
  SELECT DISTINCT STDDEV_SAMP(1) FROM t1 GROUP BY pk INTO dbl;
  SELECT DISTINCT AVG(3.14159) FROM t1 GROUP BY pk INTO deci;
  SELECT DISTINCT AVG(3.14159E0) FROM t1 GROUP BY pk INTO dbl;
  SELECT DISTINCT BIT_OR(x'0000') FROM t1 GROUP BY pk INTO str;
  SELECT DISTINCT BIT_OR(9) FROM t1 GROUP BY pk INTO intv;
END
//
DELIMITER ;//

CALL p1();
CALL p1();

DROP PROCEDURE p1;
DROP TABLE t1;
--#
-- source: t/func_group_innodb.test:7
create table t1 (USR_ID integer not null, MAX_REQ integer not null, constraint PK_SEA_USER primary key (USR_ID)) engine=InnoDB;
--#
-- source: t/func_group_innodb.test:9
insert into t1 values (1, 3);
--#
-- source: t/func_group_innodb.test:10
select count(*) + MAX_REQ - MAX_REQ + MAX_REQ - MAX_REQ + MAX_REQ - MAX_REQ + MAX_REQ - MAX_REQ + MAX_REQ - MAX_REQ from t1 group by MAX_REQ;
--#
-- source: t/func_group_innodb.test:11
select Case When Count(*) < MAX_REQ Then 1 Else 0 End from t1 where t1.USR_ID = 1 group by MAX_REQ;
--#
-- source: t/func_group_innodb.test:20
create table t1m (a int) engine=innodb;
--#
-- source: t/func_group_innodb.test:21
create table t1i (a int) engine=innodb;
--#
-- source: t/func_group_innodb.test:22
create table t2m (a int) engine=innodb;
--#
-- source: t/func_group_innodb.test:23
create table t2i (a int) engine=innodb;
--#
-- source: t/func_group_innodb.test:25
insert into t2m values (5);
--#
-- source: t/func_group_innodb.test:26
insert into t2i values (5);
--#
-- source: t/func_group_innodb.test:29
select min(a) from t1m;
--#
-- source: t/func_group_innodb.test:30
select min(7) from t1m;
--#
-- source: t/func_group_innodb.test:31
select min(7) from DUAL;
--#
-- source: t/func_group_innodb.test:32
explain select min(7) from t2m join t1m;
--#
-- source: t/func_group_innodb.test:33
select min(7) from t2m join t1m;
--#
-- source: t/func_group_innodb.test:35
select max(a) from t1m;
--#
-- source: t/func_group_innodb.test:36
select max(7) from t1m;
--#
-- source: t/func_group_innodb.test:37
select max(7) from DUAL;
--#
-- source: t/func_group_innodb.test:38
explain select max(7) from t2m join t1m;
--#
-- source: t/func_group_innodb.test:39
select max(7) from t2m join t1m;
--#
-- source: t/func_group_innodb.test:41
select 1, min(a) from t1m where a=99;
--#
-- source: t/func_group_innodb.test:42
select 1, min(a) from t1m where 1=99;
--#
-- source: t/func_group_innodb.test:43
select 1, min(1) from t1m where a=99;
--#
-- source: t/func_group_innodb.test:44
select 1, min(1) from t1m where 1=99;
--#
-- source: t/func_group_innodb.test:46
select 1, max(a) from t1m where a=99;
--#
-- source: t/func_group_innodb.test:47
select 1, max(a) from t1m where 1=99;
--#
-- source: t/func_group_innodb.test:48
select 1, max(1) from t1m where a=99;
--#
-- source: t/func_group_innodb.test:49
select 1, max(1) from t1m where 1=99;
--#
-- source: t/func_group_innodb.test:52
select min(a) from t1i;
--#
-- source: t/func_group_innodb.test:53
select min(7) from t1i;
--#
-- source: t/func_group_innodb.test:55
explain select min(7) from t2i join t1i;
--#
-- source: t/func_group_innodb.test:56
select min(7) from t2i join t1i;
--#
-- source: t/func_group_innodb.test:58
select max(a) from t1i;
--#
-- source: t/func_group_innodb.test:59
select max(7) from t1i;
--#
-- source: t/func_group_innodb.test:61
explain select max(7) from t2i join t1i;
--#
-- source: t/func_group_innodb.test:62
select max(7) from t2i join t1i;
--#
-- source: t/func_group_innodb.test:64
select 1, min(a) from t1i where a=99;
--#
-- source: t/func_group_innodb.test:65
select 1, min(a) from t1i where 1=99;
--#
-- source: t/func_group_innodb.test:66
select 1, min(1) from t1i where a=99;
--#
-- source: t/func_group_innodb.test:67
select 1, min(1) from t1i where 1=99;
--#
-- source: t/func_group_innodb.test:69
select 1, max(a) from t1i where a=99;
--#
-- source: t/func_group_innodb.test:70
select 1, max(a) from t1i where 1=99;
--#
-- source: t/func_group_innodb.test:71
select 1, max(1) from t1i where a=99;
--#
-- source: t/func_group_innodb.test:72
select 1, max(1) from t1i where 1=99;
--#
-- source: t/func_group_innodb.test:75
explain select count(*), min(7), max(7) from t1m, t1i;
--#
-- source: t/func_group_innodb.test:76
select count(*), min(7), max(7) from t1m, t1i;
--#
-- source: t/func_group_innodb.test:78
explain select count(*), min(7), max(7) from t1m, t2i;
--#
-- source: t/func_group_innodb.test:79
select count(*), min(7), max(7) from t1m, t2i;
--#
-- source: t/func_group_innodb.test:81
explain select count(*), min(7), max(7) from t2m, t1i;
--#
-- source: t/func_group_innodb.test:82
select count(*), min(7), max(7) from t2m, t1i;
--#
-- source: t/func_group_innodb.test:84
drop table t1m, t1i, t2m, t2i;
--#
-- source: t/func_group_innodb.test:91
CREATE TABLE c (
  pk INT,
  col_varchar_key VARCHAR(1),
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=InnoDB;
--#
-- source: t/func_group_innodb.test:97
INSERT INTO c VALUES (11,NULL);
--#
-- source: t/func_group_innodb.test:98
INSERT INTO c VALUES (16,'c');
--#
-- source: t/func_group_innodb.test:99
CREATE TABLE bb (
  pk INT,
  col_varchar_key VARCHAR(1),
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=InnoDB;
--#
-- source: t/func_group_innodb.test:105
INSERT INTO bb VALUES (10,NULL);
--#
-- source: t/func_group_innodb.test:107
SELECT straight_join BIT_AND(c.pk)
FROM
  bb, c
  WHERE c.col_varchar_key='ABC'
ORDER BY c.pk;
--#
-- source: t/func_group_innodb.test:113
DROP TABLE c,bb;
--#
-- source: t/func_group_innodb.test:120
CREATE TABLE t1 (pk INT PRIMARY KEY, b INT, c INT) ENGINE=InnoDB;
--#
-- source: t/func_group_innodb.test:121
INSERT INTO t1 VALUES(1, 1, 1);
--#
-- source: t/func_group_innodb.test:123
CREATE TABLE t2 (pk INT PRIMARY KEY, b INT, c INT) ENGINE=InnoDB;
--#
-- source: t/func_group_innodb.test:124
INSERT INTO t2 VALUES (1, 1, NULL);
--#
-- source: t/func_group_innodb.test:126
SELECT t1.* FROM t1  JOIN t2 ON t1.c=t2.c WHERE t1.pk=1;
--#
-- source: t/func_group_innodb.test:127
SELECT BIT_OR(t1.b)  FROM t1 JOIN t2 ON t1.c=t2.c WHERE t1.pk=1;
--#
-- source: t/func_group_innodb.test:128
SELECT BIT_AND(t1.b) FROM t1 JOIN t2 ON t1.c=t2.c WHERE t1.pk=1;
--#
-- source: t/func_group_innodb.test:129
SELECT BIT_XOR(t1.b) FROM t1 JOIN t2 ON t1.c=t2.c WHERE t1.pk=1;
--#
-- source: t/func_group_innodb_16k.test:7
INSERT INTO t1(a, b, c) VALUES ('', 'a', 0), ('', 'a', null), ('', 'a', 0),
                               ('', 'a', null), ('', 'a', 0);
--#
-- source: t/func_group_innodb_16k.test:14
SELECT MIN(c) FROM t1 GROUP BY b;
--#
-- source: t/func_group_innodb_16k.test:15
EXPLAIN SELECT MIN(c) FROM t1 GROUP BY b;
--#
-- source: t/func_if.test:13
select IF(0,"ERROR","this"),IF(1,"is","ERROR"),IF(NULL,"ERROR","a"),IF(1,2,3)|0,IF(1,2.0,3.0)+0 ;
--#
-- source: t/func_if.test:18
CREATE TABLE t1 (st varchar(255) NOT NULL, u int(11) NOT NULL);
--#
-- source: t/func_if.test:19
INSERT INTO t1 VALUES ('a',1),('A',1),('aa',1),('AA',1),('a',1),('aaa',0),('BBB',0);
--#
-- source: t/func_if.test:20
select if(1,st,st) s from t1 order by s;
--#
-- source: t/func_if.test:21
select if(u=1,st,st) s from t1 order by s;
--#
-- source: t/func_if.test:30
select nullif(u, 1) from t1;
--#
-- source: t/func_if.test:31
explain select nullif(u, 1) from t1;
--#
-- source: t/func_if.test:33
select nullif(1,'test');
--#
-- source: t/func_if.test:38
select NULLIF(NULL,NULL), NULLIF(NULL,1), NULLIF(NULL,1.0), NULLIF(NULL,"test");
--#
-- source: t/func_if.test:39
select NULLIF(1,NULL), NULLIF(1.0, NULL), NULLIF("test", NULL);
--#
-- source: t/func_if.test:45
create table t1 (num  double(12,2));
--#
-- source: t/func_if.test:46
insert into t1 values (144.54);
--#
-- source: t/func_if.test:47
select sum(if(num is null,0.00,num)) from t1;
--#
-- source: t/func_if.test:49
create table t1 (x int, y int);
--#
-- source: t/func_if.test:50
insert into t1 values (0,6),(10,16),(20,26),(30,10),(40,46),(50,56);
--#
-- source: t/func_if.test:51
select min(if(y -x > 5,y,NULL)), max(if(y - x > 5,y,NULL)) from t1;
--#
-- source: t/func_if.test:60
select if(1>2,a,avg(a)) from t1;
--#
-- source: t/func_if.test:67
SELECT NULLIF(5,5) IS NULL, NULLIF(5,5) IS NOT NULL;
--#
-- source: t/func_if.test:72
CREATE TABLE `t1` (
  `id` int(11) NOT NULL ,
  `date` int(10) default NULL,
  `text` varchar(32) NOT NULL
);
--#
-- source: t/func_if.test:77
INSERT INTO t1 VALUES (1,1110000000,'Day 1'),(2,1111000000,'Day 2'),(3,1112000000,'Day 3');
--#
-- source: t/func_if.test:78
SELECT id, IF(date IS NULL, '-', FROM_UNIXTIME(date, '%d-%m-%Y')) AS date_ord, text FROM t1 ORDER BY date_ord ASC;
--#
-- source: t/func_if.test:79
SELECT id, IF(date IS NULL, '-', FROM_UNIXTIME(date, '%d-%m-%Y')) AS date_ord, text FROM t1 ORDER BY date_ord DESC;
--#
-- source: t/func_if.test:87
CREATE TABLE t1 (a CHAR(10));
--#
-- source: t/func_if.test:88
INSERT INTO t1 VALUES ('aaa'), (NULL), (''), ('bbb');
--#
-- source: t/func_if.test:90
SELECT a, NULLIF(a,'') FROM t1;
--#
-- source: t/func_if.test:91
SELECT a, NULLIF(a,'') FROM t1 WHERE NULLIF(a,'') IS NULL;
--#
-- source: t/func_if.test:101
insert into t1 values(1,1),(0,0);
--#
-- source: t/func_if.test:106
select f1, f2, if(f1, 40.0, 5.00) from t1 group by f1 order by f2;
--#
-- source: t/func_if.test:117
select if(0, 18446744073709551610, 18446744073709551610);
--#
-- source: t/func_if.test:124
CREATE TABLE t1(a DECIMAL(10,3));
--#
-- source: t/func_if.test:127
SELECT t1.a,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,
 IF((ROUND(t1.a,2)=1), 2,0)))))))))))))))))))))))))))))) + 1
FROM t1;
--#
-- source: t/func_if.test:167
CREATE TABLE t1 (c LONGTEXT);
--#
-- source: t/func_if.test:168
INSERT INTO t1 VALUES(1), (2), (3), (4), ('12345678901234567890');
--#
-- source: t/func_if.test:170
SELECT * FROM (SELECT MAX(IF(1, CAST(c AS UNSIGNED), 0)) FROM t1) AS te;
--#
-- source: t/func_if.test:171
SELECT * FROM (SELECT MAX(IFNULL(CAST(c AS UNSIGNED), 0)) FROM t1) AS te;
--#
-- source: t/func_if.test:183
CREATE TABLE t1 (a LONGBLOB, b DOUBLE);
--#
-- source: t/func_if.test:184
INSERT INTO t1 VALUES (NULL, 0), (NULL, 1);
--#
-- source: t/func_if.test:187
SELECT IF(b, (SELECT a FROM t1 LIMIT 1), b) c FROM t1 GROUP BY c;
--#
-- source: t/func_if.test:196
SELECT if(0, (SELECT min('hello')), NULL);
--#
-- source: t/func_if.test:197
SELECT if(1, (SELECT min('hello')), NULL);
--#
-- source: t/func_if.test:198
SELECT if(0, NULL, (SELECT min('hello')));
--#
-- source: t/func_if.test:199
SELECT if(1, NULL, (SELECT min('hello')));
--#
-- source: t/func_if.test:220
UPDATE t1 SET c1 = 2 WHERE IF(true, '2015-01-01', '2015-01-01') IS NOT NULL;
--#
-- source: t/func_if.test:228
CREATE TABLE test_grids_1 (
  unq_id int(11) NOT NULL DEFAULT '0',
  var_fld int(11) DEFAULT '0'
);
--#
-- source: t/func_if.test:233
INSERT INTO test_grids_1 VALUES
  (1,4500),
  (2,6000);
--#
-- source: t/func_if.test:237
CREATE TABLE test_grid_dtl_1 (
  dtl_id int(11) NOT NULL DEFAULT '0',
  unq_id int(11) DEFAULT '0'
);
--#
-- source: t/func_if.test:242
INSERT INTO test_grid_dtl_1 VALUES
  (1,1),
  (2,1),
  (3,2);
--#
-- source: t/func_if.test:248
SELECT g.calc_var, g.if_var, g.case_var
FROM
  (
  SELECT unq_id,
    IF ( var_fld  > 5000, (     1 / var_fld ) , 5000 ) calc_var,
    IF ( var_fld  > 5000, ( 00001 / var_fld ) , 5000 ) if_var,
    CASE  var_fld  > 5000 WHEN TRUE THEN ( 1 / var_fld ) ELSE 5000 END case_var
  FROM
    test_grids_1
  ) g
  JOIN
    test_grid_dtl_1 d USING (unq_id)
ORDER BY 1
;
--#
-- source: t/func_if.test:263
DROP TABLE test_grids_1, test_grid_dtl_1;
--#
-- source: t/func_if.test:275
SELECT NULLIF(1,2);
--#
-- source: t/func_if.test:276
SELECT JSON_ARRAYAGG(NULLIF(1,2));
--#
-- source: t/func_if.test:277
SELECT JSON_ARRAYAGG(CASE WHEN 1 = 2 THEN NULL ELSE 1 END);
--#
-- source: t/func_if.test:278
SELECT NULLIF(true,false);
--#
-- source: t/func_if.test:279
SELECT JSON_ARRAYAGG(NULLIF(true,false));
--#
-- source: t/func_if.test:280
SELECT JSON_ARRAYAGG(CASE WHEN true = false THEN NULL ELSE true END);
--#
-- source: t/func_if.test:288
CREATE TABLE t (t_date DATETIME NULL);
--#
-- source: t/func_if.test:306
SELECT AVG(NULLIF(YEAR('2001-01-01'),10));
--#
-- source: t/func_if.test:308
CREATE TABLE t1(y YEAR);
--#
-- source: t/func_if.test:309
INSERT INTO t1 VALUES(2001);
--#
-- source: t/func_if.test:311
SELECT AVG(NULLIF(y, 10)) FROM t1;
--#
-- source: t/func_if.test:319
CREATE TABLE t (x ENUM('l', 'm', 'n'));
--#
-- source: t/func_if.test:320
SELECT NULLIF(COALESCE(x, NULL), 0) FROM t EXCEPT SELECT 1;
--#
-- source: t/func_if.test:321
SELECT COALESCE(IF(x, NULL, NULL), x) FROM t EXCEPT SELECT 1;
--#
-- source: t/func_if.test:322
SELECT COALESCE(CASE WHEN x THEN NULL ELSE NULL END, x) FROM t EXCEPT SELECT 1;
--#
-- source: t/func_if.test:323
SELECT COALESCE(COALESCE(NULL, NULL), x) FROM t EXCEPT SELECT 1;
--#
-- source: t/func_if.test:330
SELECT CAST(NULLIF('1996-11-21 19:40:27', '') AS DATE) AS d;
--#
-- source: t/func_if.test:331
SELECT CAST(NULLIF('1996-11-21 19:40:27', '') AS DATETIME) AS dt;
--#
-- source: t/func_if.test:332
SELECT CAST(NULLIF('1996-11-21 19:40:27.123456', '') AS DATETIME(6)) AS dt;
--#
-- source: t/func_if.test:333
SELECT CAST(NULLIF(19961121194027, 0) AS DATETIME) AS dt;
--#
-- source: t/func_if.test:334
SELECT CAST(NULLIF(19961121194027.123456, 0) AS DATETIME(6)) AS dt;
--#
-- source: t/func_if.test:335
SELECT CAST(NULLIF('19:40:27', '') AS TIME) AS t;
--#
-- source: t/func_if.test:336
SELECT CAST(NULLIF('19:40:27.123456', '') AS TIME(6)) AS t;
--#
-- source: t/func_if.test:337
SELECT CAST(NULLIF(194027, 0) AS TIME) AS t;
--#
-- source: t/func_if.test:338
SELECT CAST(NULLIF(194027.123456, 0) AS TIME(6)) AS t;
--#
-- source: t/func_if.test:339
SELECT CAST(NULLIF('1996-11-21', '1996-11-21') AS DATE) AS d;
--#
-- source: t/func_if.test:340
SELECT CAST(NULLIF(19961121, 0) AS DATE) AS d;
--#
-- source: t/func_in_none.test:31
CREATE TABLE t1
 (i8 BIGINT,
  dc DECIMAL(20, 4),
  r8 DOUBLE,
  fc CHAR(64),
  vc VARCHAR(64),
  d  DATE,
  t  TIME,
  dt DATETIME,
  j  JSON,
  ji JSON,
  js JSON);
--#
-- source: t/func_in_none.test:86
SELECT i8 FROM t1 WHERE i8 IN (1, 2, 5);
--#
-- source: t/func_in_none.test:87
SELECT i8 FROM t1 WHERE i8 IN (@int_one, @int_two, @int_five);
--#
-- source: t/func_in_none.test:96
SELECT i8 FROM t1 WHERE dc IN (1.1, 2.2, 5.5);
--#
-- source: t/func_in_none.test:97
SELECT i8 FROM t1 WHERE dc IN (@dec_one, @dec_two, @dec_five);
--#
-- source: t/func_in_none.test:105
SELECT i8 FROM t1 WHERE r8 IN (1.1e100, 2.2e100, 5.5e100);
--#
-- source: t/func_in_none.test:106
SELECT i8 FROM t1 WHERE r8 IN (@dbl_one, @dbl_two, @dbl_five);
--#
-- source: t/func_in_none.test:114
SELECT i8 FROM t1 WHERE vc IN ('1', '2', '5');
--#
-- source: t/func_in_none.test:115
SELECT i8 FROM t1 WHERE vc IN (@str_one, @str_two, @str_five);
--#
-- source: t/func_in_none.test:126
SELECT i8 FROM t1 WHERE d IN (@date_one, @date_two, @date_five);
--#
-- source: t/func_in_none.test:137
SELECT i8 FROM t1 WHERE t IN (@time_one, @time_two, @time_five);
--#
-- source: t/func_in_none.test:150
SELECT i8 FROM t1 WHERE dt IN (@dt_one, @dt_two, @dt_five);
--#
-- source: t/func_in_none.test:158
SELECT i8 FROM t1
WHERE j IN (CAST('{"i":1, "s":"1"}' AS JSON),
            CAST('{"i":2, "s":"2"}' AS JSON),
            CAST('{"i":5, "s":"5"}' AS JSON));
--#
-- source: t/func_in_none.test:162
SELECT i8 FROM t1
WHERE j IN (CAST(@json_one AS JSON),
            CAST(@json_two AS JSON),
            CAST(@json_five AS JSON));
--#
-- source: t/func_in_none.test:174
SELECT i8 FROM t1 WHERE ji IN (1, 2, 5);
--#
-- source: t/func_in_none.test:175
SELECT i8 FROM t1 WHERE ji IN (@int_one, @int_two, @int_five);
--#
-- source: t/func_in_none.test:184
SELECT i8 FROM t1 WHERE js IN ('1', '2', '5');
--#
-- source: t/func_in_none.test:185
SELECT i8 FROM t1 WHERE js IN (@str_one, @str_two, @str_five);
--#
-- source: t/func_in_none.test:193
SELECT i8
FROM t1
WHERE (i8, dc, vc) IN ((1, 1.1, '1'), (2, 2.2, '2'), (5, 5.5, '5'));
--#
-- source: t/func_in_none.test:196
SELECT i8
FROM t1
WHERE (i8, dc, vc) IN ((@int_one, @dec_one, @str_one),
                       (@int_two, @dec_two, @str_two),
                       (@int_five, @dec_five, @str_five));
--#
-- source: t/func_in_none.test:232
SELECT ST_ISSIMPLE((SELECT CURRENT_TIME) IN (21 ,'-1-11-30 00:00:00'));
--#
-- source: t/func_in_none.test:234
SELECT GREATEST(-29858, 0x667adb23, 'zzzz',
                UTC_TIME() IN (0xebe4032e, '{"ac":0,"cacbb":false}', 31),
                15720) AS greatest;
--#
-- source: t/func_isnull.test:10
create table t1 (id int auto_increment primary key not null, mydate date not null);
--#
-- source: t/func_isnull.test:11
insert into t1 values (0,"2002-05-01"),(0,"2002-05-01"),(0,"2002-05-01");
--#
-- source: t/func_isnull.test:13
select * from t1 where isnull(to_days(mydate));
--#
-- source: t/func_isnull.test:23
INSERT INTO t1 VALUES (0),(0);
--#
-- source: t/func_isnull.test:27
SELECT RELEASE_LOCK('Bug#53933');
--#
-- source: t/func_isnull.test:37
CREATE TABLE t1 (id INTEGER UNSIGNED NOT NULL AUTO_INCREMENT, PRIMARY KEY(id));
--#
-- source: t/func_isnull.test:38
INSERT INTO t1( id ) VALUES ( NULL );
--#
-- source: t/func_isnull.test:39
SELECT t1.id  FROM t1  WHERE (id  is not null and id is null );
--#
-- source: t/func_isnull.test:51
CREATE TABLE t1 (
pk int NOT NULL,
col_int_key INT NOT NULL,
col_date_key date NOT NULL,
PRIMARY KEY (pk),
KEY col_int_key (col_int_key),
KEY col_date_key (col_date_key)
) ENGINE=MyISAM;
--#
-- source: t/func_isnull.test:59
INSERT IGNORE INTO t1 VALUES (14,4,'0000-00-00'), (15,2,'2003-01-13'),
(16,5,'2006-07-07'), (17,3,'0000-00-00');
--#
-- source: t/func_isnull.test:61
CREATE TABLE t2 (
pk INT NOT NULL,
PRIMARY KEY (pk)
) ENGINE=MyISAM;
--#
-- source: t/func_isnull.test:67
CREATE TABLE t3(pk INT NOT NULL);
--#
-- source: t/func_isnull.test:69
INSERT INTO t3 VALUES(3),(3);
--#
-- source: t/func_isnull.test:71
select * from t3 left join
(t2 outr2 join t2 outr join t1)
on (outr.pk = t3.pk) and (t1.col_int_key = t3.pk) and isnull(t1.col_date_key)
and (outr2.pk <> t3.pk) ;
--#
-- source: t/func_isnull.test:76
select * from t3 join
(t2 outr2 join t2 outr join t1)
on (outr.pk = t3.pk) and (t1.col_int_key = t3.pk) and isnull(t1.col_date_key)
and (outr2.pk <> t3.pk) ;
--#
-- source: t/func_isnull.test:81
delete from t3;
--#
-- source: t/func_isnull.test:82
INSERT INTO t3 VALUES(3);
--#
-- source: t/func_isnull.test:88
select * from t3, t1 where t1.col_date_key is null;
--#
-- source: t/func_isnull.test:96
select * from t3 join t1 on t1.col_date_key is null;
--#
-- source: t/func_isnull.test:103
select * from t3 left join t1 on t1.col_date_key is null;
--#
-- source: t/func_isnull.test:111
select * from t3 left join t1 on t1.col_date_key is null
where t1.col_date_key is null;
--#
-- source: t/func_isnull.test:120
select * from t3, t1 where t1.col_date_key is not null;
--#
-- source: t/func_isnull.test:128
select * from t3, t1 where not (t1.col_date_key is null);
--#
-- source: t/func_isnull.test:136
select * from t3, t1 where (t1.col_date_key is null) is true;
--#
-- source: t/func_isnull.test:151
SELECT 1 FROM t1 WHERE (a IS NULL) XOR (RAND() > 2.0);
--#
-- source: t/func_isnull.test:167
CREATE TABLE t(x INT NOT NULL);
--#
-- source: t/func_isnull.test:168
INSERT INTO t VALUES (0), (1);
--#
-- source: t/func_isnull.test:169
SELECT t1.x IS NULL = t2.x AS col FROM t AS t1, t AS t2 ORDER BY col;
--#
-- source: t/func_like.test:9
create table t1 (a varchar(10), key(a)) charset utf8mb4;
--#
-- source: t/func_like.test:12
explain select * from t1 where a like 'abc%';
--#
-- source: t/func_like.test:13
explain select * from t1 where a like concat('abc','%');
--#
-- source: t/func_like.test:29
create table t1 (a varchar(10), key(a));
--#
-- source: t/func_like.test:34
insert into t1 values ('a'), ('a\\b');
--#
-- source: t/func_like.test:35
select * from t1 where a like 'a\\%' escape '#';
--#
-- source: t/func_like.test:36
select * from t1 where a like 'a\\%' escape '#' and a like 'a\\\\b';
--#
-- source: t/func_like.test:52
create table t1 (a datetime);
--#
-- source: t/func_like.test:53
insert into t1 values ('2004-03-11 12:00:21');
--#
-- source: t/func_like.test:54
select * from t1 where a like '2004-03-11 12:00:21';
--#
-- source: t/func_like.test:61
CREATE TABLE t1 (a VARCHAR(10) CHARACTER SET koi8r);
--#
-- source: t/func_like.test:78
CREATE TABLE t1 (a varchar(250) NOT NULL) DEFAULT CHARACTER SET=cp1250;
--#
-- source: t/func_like.test:79
INSERT INTO t1 VALUES
('Techni Tapes Sp. z o.o.'),
('Pojazdy Szynowe PESA Bydgoszcz SA Holding'),
('AKAPESTER 1 P.P.H.U.'),
('Pojazdy Szynowe PESA Bydgoszcz S A Holding'),
('PPUH PESKA-I Maria Struniarska');
--#
-- source: t/func_like.test:86
select * from t1 where a like '%PESA%';
--#
-- source: t/func_like.test:87
select * from t1 where a like '%PESA %';
--#
-- source: t/func_like.test:88
select * from t1 where a like '%PES%';
--#
-- source: t/func_like.test:89
select * from t1 where a like '%PESKA%';
--#
-- source: t/func_like.test:90
select * from t1 where a like '%ESKA%';
--#
-- source: t/func_like.test:96
select _cp866'aaaaaaaaa' like _cp866'%aaaa%' collate cp866_bin;
--#
-- source: t/func_like.test:119
CREATE TABLE t1(a SET('a') NOT NULL, UNIQUE KEY(a));
--#
-- source: t/func_like.test:120
CREATE TABLE t2(b INT PRIMARY KEY);
--#
-- source: t/func_like.test:123
SELECT 1 FROM t2 JOIN t1 ON 1 LIKE a GROUP BY a;
--#
-- source: t/func_like.test:130
SELECT '' LIKE '1' ESCAPE COUNT(1);
--#
-- source: t/func_like.test:138
select 0x0000000001020003F03F40408484040ADDE40 like 0x256F3B38312A7725;
--#
-- source: t/func_like.test:139
select 0x003c8793403032 like '%-112%';
--#
-- source: t/func_like.test:140
select 0x903f645a8c507dd79178 like '%-128%';
--#
-- source: t/func_like.test:141
select 0xac14aa84f000d276d66ed9 like '%-107%';
--#
-- source: t/func_like.test:142
select 0xf0be117400d02a20b8e049da3e74 like '%-123%';
--#
-- source: t/func_like.test:143
select 0x961838f6fc3c7f9ec17b5d900410d8aa like '%-113%';
--#
-- source: t/func_like.test:144
select 0x6a8473fc1c64ce4f2684c05a400c5e7ca4a01a like '%emailin%';
--#
-- source: t/func_like.test:145
select 0x00b25278956e0044683dfc180cd886aeff2f5bc3fc18 like '%-122%';
--#
-- source: t/func_like.test:146
select 0xbc24421ce6194ab5c260e80af647ae58fdbfca18a19dc8411424 like '%-106%';
--#
-- source: t/func_like.test:153
CREATE TABLE t1(x CHAR(1)) ENGINE=InnoDB;
--#
-- source: t/func_like.test:156
SELECT ('a%b' LIKE 'a\%b' ESCAPE (SELECT x FROM t1));
--#
-- source: t/func_like.test:157
SELECT ('a%b' LIKE 'ax%b' ESCAPE (SELECT x FROM t1));
--#
-- source: t/func_like.test:166
SELECT ('a%b' LIKE 'ax%b' ESCAPE (SELECT 'xy' FROM t1));
--#
-- source: t/func_like.test:172
DELETE FROM t1 WHERE x = 'y';
--#
-- source: t/func_like.test:176
SELECT ('a%b' LIKE 'ax%b' ESCAPE (SELECT x, x FROM t1));
--#
-- source: t/func_like.test:178
SELECT ('a%b' LIKE 'ax%b' ESCAPE ('x', 'y'));
--#
-- source: t/func_like.test:182
SELECT ('a%b' LIKE 'ax%b' ESCAPE x) FROM t1;
--#
-- source: t/func_like.test:188
CREATE TABLE t2(x int, y varchar(100)) ENGINE=InnoDB;
--#
-- source: t/func_like.test:189
CREATE INDEX idx ON t2(y);
--#
-- source: t/func_like.test:190
INSERT INTO t2 VALUES (1, 'abcd'), (2, 'ab%cde');
--#
-- source: t/func_like.test:193
SELECT * FROM t2 WHERE y LIKE 'abc%%' ESCAPE (SELECT 'c' FROM t1) ORDER BY y;
--#
-- source: t/func_like.test:201
CREATE TABLE t1(a INTEGER) engine=innodb;
--#
-- source: t/func_like.test:204
SELECT 1 FROM t1 HAVING (SELECT 1 FROM t1) LIKE EXP(NOW());
--#
-- source: t/func_like.test:211
CREATE TABLE t1(wildstr VARCHAR(10), str VARCHAR(10), like_result INTEGER)
COLLATE utf8mb4_0900_ai_ci;
--#
-- source: t/func_like.test:219
SELECT wildstr, str, like_result FROM t1 WHERE (str LIKE wildstr) <>
like_result;
--#
-- source: t/func_like.test:240
SELECT 'aa' LIKE '%a' COLLATE gb2312_bin;
--#
-- source: t/func_like.test:250
select 1 where 'b%a' like '%%a' escape '%';
--#
-- source: t/func_like.test:251
select 1 where 'b_a' like '__a' escape '_';
--#
-- source: t/func_like.test:252
select 1 where 'b%a' like '#%a' escape '#';
--#
-- source: t/func_like.test:253
select 1 where 'b_a' like '#_a' escape '#';
--#
-- source: t/func_like.test:297
SELECT 'a' LIKE '%' ESCAPE CAST('' AS JSON);
--#
-- source: t/func_like.test:305
INSERT INTO t1 VALUES (42);
--#
-- source: t/func_like.test:308
DELETE FROM t1 WHERE
( EXISTS
   (SELECT * WHERE '520:33:32.77' < (c1 - INTERVAL(1) MONTH))
) LIKE (c1);
--#
-- source: t/func_like.test:317
CREATE TABLE t(col1 DATE);
--#
-- source: t/func_like.test:318
INSERT INTO t(col1) VALUES('2019-06-13'), ('2019-07-13');
--#
-- source: t/func_like.test:319
SELECT * FROM t WHERE col1 LIKE '2019%';
--#
-- source: t/func_like.test:320
SELECT * FROM t WHERE col1 LIKE '2019-06-1%';
--#
-- source: t/func_like.test:333
select 1 from t1 where a like @pattern;
--#
-- source: t/func_like.test:348
EXPLAIN SELECT 'abba' LIKE 'abba' ESCAPE 'b';
--#
-- source: t/func_like.test:350
CREATE TABLE t(x VARCHAR(10),
               gc INTEGER GENERATED ALWAYS AS (x LIKE 'abba' ESCAPE 'b'));
--#
-- source: t/func_like.test:352
INSERT INTO t(x) VALUES ('abba'), ('aba'), ('abbbba');
--#
-- source: t/func_like.test:358
SELECT x FROM t WHERE gc <> 0;
--#
-- source: t/func_like.test:360
CREATE VIEW v AS SELECT x, 'abba' LIKE x ESCAPE 'b' AS y FROM t;
--#
-- source: t/func_like.test:366
SELECT x FROM v WHERE y <> 0;
--#
-- source: t/func_like.test:376
SELECT _latin1'abc' LIKE _latin1'a\\bc' ESCAPE _latin1'' AS col1,
       _utf8mb4'abc' LIKE _utf8mb4'a\\bc' ESCAPE _utf8mb4'' AS col2,
       _latin1'abc' LIKE _latin1'a\\bc' ESCAPE _ascii'' AS col3;
--#
-- source: t/func_like.test:382
SELECT _latin1'a\bc' LIKE _latin1'a\%' AS col1,
       _utf8mb4'a\bc' LIKE _utf8mb4'a\%' AS col2;
--#
-- source: t/func_like.test:388
CREATE TABLE t1(c1 VARCHAR(20) NOT NULL);
--#
-- source: t/func_like.test:389
INSERT INTO t1 VALUES ('100'), ('abc\\d');
--#
-- source: t/func_like.test:390
SELECT * FROM t1 WHERE c1 LIKE c1;
--#
-- source: t/func_like.test:391
SELECT c1 LIKE c1 AS l FROM t1;
--#
-- source: t/func_like.test:392
SELECT * FROM t1 WHERE c1 LIKE c1 ESCAPE '1';
--#
-- source: t/func_like.test:393
SELECT c1 LIKE c1 ESCAPE '1' AS l FROM t1;
--#
-- source: t/func_like.test:394
SELECT * FROM t1 WHERE c1 LIKE c1 ESCAPE 1;
--#
-- source: t/func_like.test:395
SELECT c1 LIKE c1 ESCAPE 1 AS l FROM t1;
--#
-- source: t/func_math.test:9
select floor(5.5),floor(-5.5);
--#
-- source: t/func_math.test:10
explain select floor(5.5),floor(-5.5);
--#
-- source: t/func_math.test:11
select ceiling(5.5),ceiling(-5.5);
--#
-- source: t/func_math.test:12
explain select ceiling(5.5),ceiling(-5.5);
--#
-- source: t/func_math.test:13
select truncate(52.64,1),truncate(52.64,2),truncate(52.64,-1),truncate(52.64,-2), truncate(-52.64,1),truncate(-52.64,-1);
--#
-- source: t/func_math.test:14
explain select truncate(52.64,1),truncate(52.64,2),truncate(52.64,-1),truncate(52.64,-2), truncate(-52.64,1),truncate(-52.64,-1);
--#
-- source: t/func_math.test:15
select round(5.5),round(-5.5);
--#
-- source: t/func_math.test:16
explain select round(5.5),round(-5.5);
--#
-- source: t/func_math.test:17
select round(5.64,1),round(5.64,2),round(5.64,-1),round(5.64,-2);
--#
-- source: t/func_math.test:18
select abs(-10), sign(-5), sign(5), sign(0);
--#
-- source: t/func_math.test:19
explain select abs(-10), sign(-5), sign(5), sign(0);
--#
-- source: t/func_math.test:21
select log(exp(10)),exp(log(sqrt(10))*2),log(-1),log(NULL),log(1,1),log(3,9),log(-1,2),log(NULL,2);
--#
-- source: t/func_math.test:22
explain select log(exp(10)),exp(log(sqrt(10))*2),log(-1),log(NULL),log(1,1),log(3,9),log(-1,2),log(NULL,2);
--#
-- source: t/func_math.test:23
select ln(exp(10)),exp(ln(sqrt(10))*2),ln(-1),ln(0),ln(NULL);
--#
-- source: t/func_math.test:24
explain select ln(exp(10)),exp(ln(sqrt(10))*2),ln(-1),ln(0),ln(NULL);
--#
-- source: t/func_math.test:25
select log2(8),log2(15),log2(-2),log2(0),log2(NULL);
--#
-- source: t/func_math.test:26
explain select log2(8),log2(15),log2(-2),log2(0),log2(NULL);
--#
-- source: t/func_math.test:27
select log10(100),log10(18),log10(-4),log10(0),log10(NULL);
--#
-- source: t/func_math.test:28
explain select log10(100),log10(18),log10(-4),log10(0),log10(NULL);
--#
-- source: t/func_math.test:29
select pow(10,log10(10)),power(2,4);
--#
-- source: t/func_math.test:30
explain select pow(10,log10(10)),power(2,4);
--#
-- source: t/func_math.test:32
select rand(999999),rand();
--#
-- source: t/func_math.test:33
explain select rand(999999),rand();
--#
-- source: t/func_math.test:34
select pi(),format(sin(pi()/2),6),format(cos(pi()/2),6),format(abs(tan(pi())),6),format(cot(1),6),format(asin(1),6),format(acos(0),6),format(atan(1),6);
--#
-- source: t/func_math.test:35
explain select pi(),format(sin(pi()/2),6),format(cos(pi()/2),6),format(abs(tan(pi())),6),format(cot(1),6),format(asin(1),6),format(acos(0),6),format(atan(1),6);
--#
-- source: t/func_math.test:36
select degrees(pi()),radians(360);
--#
-- source: t/func_math.test:38
select format(atan(-2, 2), 6);
--#
-- source: t/func_math.test:39
select format(atan(pi(), 0), 6);
--#
-- source: t/func_math.test:40
select format(atan2(-2, 2), 6);
--#
-- source: t/func_math.test:41
select format(atan2(pi(), 0), 6);
--#
-- source: t/func_math.test:47
SELECT ACOS(1.0);
--#
-- source: t/func_math.test:48
SELECT ASIN(1.0);
--#
-- source: t/func_math.test:49
SELECT ACOS(0.2*5.0);
--#
-- source: t/func_math.test:50
SELECT ACOS(0.5*2.0);
--#
-- source: t/func_math.test:51
SELECT ASIN(0.8+0.2);
--#
-- source: t/func_math.test:52
SELECT ASIN(1.2-0.2);
--#
-- source: t/func_math.test:66
select format(4.55, 1), format(4.551, 1);
--#
-- source: t/func_math.test:68
explain select degrees(pi()),radians(360);
--#
-- source: t/func_math.test:75
select rand(rand);
--#
-- source: t/func_math.test:82
create table t1 (col1 int, col2 decimal(60,30));
--#
-- source: t/func_math.test:83
insert into t1 values(1,1234567890.12345);
--#
-- source: t/func_math.test:84
select format(col2,7) from t1;
--#
-- source: t/func_math.test:85
select format(col2,8) from t1;
--#
-- source: t/func_math.test:86
insert into t1 values(7,1234567890123456.12345);
--#
-- source: t/func_math.test:87
select format(col2,6) from t1 where col1=7;
--#
-- source: t/func_math.test:94
select ceil(0.09);
--#
-- source: t/func_math.test:95
select ceil(0.000000000000000009);
--#
-- source: t/func_math.test:101
create table t1 select round(1, 6);
--#
-- source: t/func_math.test:109
select abs(-2) * -2;
--#
-- source: t/func_math.test:116
INSERT INTO t1 VALUES (1),(1),(1),(2);
--#
-- source: t/func_math.test:117
SELECT CAST(RAND(2) * 1000 AS UNSIGNED), CAST(RAND(a) * 1000 AS UNSIGNED) 
  FROM t1;
--#
-- source: t/func_math.test:119
SELECT CAST(RAND(2) * 1000 AS UNSIGNED), CAST(RAND(a) * 1000 AS UNSIGNED) 
  FROM t1 WHERE a = 1;
--#
-- source: t/func_math.test:141
create table t1 (a varchar(90), ts datetime not null, index (a)) engine=innodb default charset=utf8mb3;
--#
-- source: t/func_math.test:143
insert into t1 values ('http://www.foo.com/', now());
--#
-- source: t/func_math.test:144
select a from t1 where a='http://www.foo.com/' order by abs(timediff(ts, 0));
--#
-- source: t/func_math.test:154
select ln(-1);
--#
-- source: t/func_math.test:155
select log10(-1);
--#
-- source: t/func_math.test:156
select log2(-1);
--#
-- source: t/func_math.test:157
select log(2,-1);
--#
-- source: t/func_math.test:158
select log(-2,1);
--#
-- source: t/func_math.test:165
select round(111,-10);
--#
-- source: t/func_math.test:167
select round(-5000111000111000155,-1);
--#
-- source: t/func_math.test:169
select round(15000111000111000155,-1);
--#
-- source: t/func_math.test:171
select truncate(-5000111000111000155,-1);
--#
-- source: t/func_math.test:173
select truncate(15000111000111000155,-1);
--#
-- source: t/func_math.test:179
create table t1
(f1 varchar(32) not null,
 f2 smallint(5) unsigned not null,
 f3 int(10) unsigned not null default '0')
default charset=utf8mb3;
--#
-- source: t/func_math.test:184
insert into t1 values ('zombie',0,0),('gold',1,10000),('silver',2,10000);
--#
-- source: t/func_math.test:186
create table t2
(f1 int(10) unsigned not null,
 f2 int(10) unsigned not null,
 f3 smallint(5) unsigned not null)
default charset=utf8mb3;
--#
-- source: t/func_math.test:191
insert into t2 values (16777216,16787215,1),(33554432,33564431,2);
--#
-- source: t/func_math.test:193
select format(t2.f2-t2.f1+1,0) from t1,t2
where t1.f2 = t2.f3 order by t1.f1;
--#
-- source: t/func_math.test:200
select cast(-2 as unsigned), 18446744073709551614, -2;
--#
-- source: t/func_math.test:201
select abs(cast(-2 as unsigned)), abs(18446744073709551614), abs(-2);
--#
-- source: t/func_math.test:202
select ceiling(cast(-2 as unsigned)), ceiling(18446744073709551614), ceiling(-2);
--#
-- source: t/func_math.test:203
select floor(cast(-2 as unsigned)), floor(18446744073709551614), floor(-2);
--#
-- source: t/func_math.test:204
select format(cast(-2 as unsigned), 2), format(18446744073709551614, 2), format(-2, 2);
--#
-- source: t/func_math.test:205
select sqrt(cast(-2 as unsigned)), sqrt(18446744073709551614), sqrt(-2);
--#
-- source: t/func_math.test:206
select round(cast(-2 as unsigned), 1), round(18446744073709551614, 1), round(-2, 1);
--#
-- source: t/func_math.test:207
select round(4, cast(-2 as unsigned)), round(4, 18446744073709551614), round(4, -2);
--#
-- source: t/func_math.test:208
select truncate(cast(-2 as unsigned), 1), truncate(18446744073709551614, 1), truncate(-2, 1);
--#
-- source: t/func_math.test:209
select truncate(4, cast(-2 as unsigned)), truncate(4, 18446744073709551614), truncate(4, -2);
--#
-- source: t/func_math.test:210
select round(10000000000000000000, -19), truncate(10000000000000000000, -19);
--#
-- source: t/func_math.test:211
select round(1e0, -309), truncate(1e0, -309);
--#
-- source: t/func_math.test:212
select round(1e1,308), truncate(1e1, 308);
--#
-- source: t/func_math.test:213
select round(1e1, 2147483648), truncate(1e1, 2147483648);
--#
-- source: t/func_math.test:214
select round(1.1e1, 4294967295), truncate(1.1e1, 4294967295);
--#
-- source: t/func_math.test:215
select round(1.12e1, 4294967296), truncate(1.12e1, 4294967296);
--#
-- source: t/func_math.test:216
select round(1.5, 2147483640), truncate(1.5, 2147483640);
--#
-- source: t/func_math.test:217
select round(1.5, -2147483649), round(1.5, 2147483648);
--#
-- source: t/func_math.test:218
select truncate(1.5, -2147483649), truncate(1.5, 2147483648);
--#
-- source: t/func_math.test:219
select round(1.5, -4294967296), round(1.5, 4294967296);
--#
-- source: t/func_math.test:220
select truncate(1.5, -4294967296), truncate(1.5, 4294967296);
--#
-- source: t/func_math.test:221
select round(1.5, -9223372036854775808), round(1.5, 9223372036854775808);
--#
-- source: t/func_math.test:222
select truncate(1.5, -9223372036854775808), truncate(1.5, 9223372036854775808);
--#
-- source: t/func_math.test:223
select round(1.5, 18446744073709551615), truncate(1.5, 18446744073709551615);
--#
-- source: t/func_math.test:224
select round(18446744073709551614, -1), truncate(18446744073709551614, -1);
--#
-- source: t/func_math.test:225
select round(4, -4294967200), truncate(4, -4294967200);
--#
-- source: t/func_math.test:226
select mod(cast(-2 as unsigned), 3), mod(18446744073709551614, 3), mod(-2, 3);
--#
-- source: t/func_math.test:227
select mod(5, cast(-2 as unsigned)), mod(5, 18446744073709551614), mod(5, -2);
--#
-- source: t/func_math.test:228
select pow(cast(-2 as unsigned), 5), pow(18446744073709551614, 5), pow(-2, 5);
--#
-- source: t/func_math.test:234
CREATE TABLE t1 (a timestamp, b varchar(20), c bit(1));
--#
-- source: t/func_math.test:235
INSERT INTO t1 VALUES('1998-09-23', 'str1', 1), ('2003-03-25', 'str2', 0);
--#
-- source: t/func_math.test:236
SELECT a DIV 900 y FROM t1 GROUP BY y;
--#
-- source: t/func_math.test:237
SELECT DISTINCT a DIV 900 y FROM t1;
--#
-- source: t/func_math.test:239
SELECT b DIV 900 y FROM t1 GROUP BY y;
--#
-- source: t/func_math.test:240
SELECT c DIV 900 y FROM t1 GROUP BY y;
--#
-- source: t/func_math.test:243
CREATE TABLE t1(a LONGBLOB);
--#
-- source: t/func_math.test:244
INSERT INTO t1 VALUES('1'),('2'),('3');
--#
-- source: t/func_math.test:245
SELECT DISTINCT (a DIV 254576881) FROM t1;
--#
-- source: t/func_math.test:246
SELECT (a DIV 254576881) FROM t1 UNION ALL 
  SELECT (a DIV 254576881) FROM t1;
--#
-- source: t/func_math.test:250
CREATE TABLE t1(a SET('a','b','c'));
--#
-- source: t/func_math.test:252
SELECT a DIV 2 FROM t1 UNION SELECT a DIV 2 FROM t1;
--#
-- source: t/func_math.test:259
CREATE TABLE t1 (a DOUBLE);
--#
-- source: t/func_math.test:261
INSERT INTO t1 VALUES (-1.1), (1.1),
                      (-1.5), (1.5),
                      (-1.9), (1.9),
                      (-2.1), (2.1),
                      (-2.5), (2.5),
                      (-2.9), (2.9),


                      (-1e16 - 0.5), (1e16 + 0.5),
                      (-1e16 - 1.5), (1e16 + 1.5);
--#
-- source: t/func_math.test:272
SELECT a, ROUND(a) FROM t1;
--#
-- source: t/func_math.test:281
SELECT 1 FROM (SELECT ROUND(f1) AS a FROM t1) AS s WHERE a LIKE 'a';
--#
-- source: t/func_math.test:282
SELECT 1 FROM (SELECT ROUND(f1, f1) AS a FROM t1) AS s WHERE a LIKE 'a';
--#
-- source: t/func_math.test:294
SELECT 1e308 + 1e308;
--#
-- source: t/func_math.test:296
SELECT -1e308 - 1e308;
--#
-- source: t/func_math.test:298
SELECT 1e300 * 1e300;
--#
-- source: t/func_math.test:300
SELECT 1e300 / 1e-300;
--#
-- source: t/func_math.test:302
SELECT EXP(750);
--#
-- source: t/func_math.test:304
SELECT POW(10, 309);
--#
-- source: t/func_math.test:311
CREATE OR REPLACE VIEW v1 AS SELECT NULL AS a;
--#
-- source: t/func_math.test:312
SELECT RAND(a) FROM v1;
--#
-- source: t/func_math.test:315
SELECT RAND(a) FROM (SELECT NULL AS a) b;
--#
-- source: t/func_math.test:319
SELECT RAND(i) FROM t1;
--#
-- source: t/func_math.test:326
SELECT -9999999999999999991 DIV -1;
--#
-- source: t/func_math.test:328
SELECT -9223372036854775808 DIV -1;
--#
-- source: t/func_math.test:329
SELECT -9223372036854775808 MOD -1;
--#
-- source: t/func_math.test:330
SELECT -9223372036854775808999 MOD -1;
--#
-- source: t/func_math.test:338
select 123456789012345678901234567890.123456789012345678901234567890 div 1 as x;
--#
-- source: t/func_math.test:340
select "123456789012345678901234567890.123456789012345678901234567890" div 1 as x;
--#
-- source: t/func_math.test:347
SELECT CASE(('')) WHEN (CONVERT(1, CHAR(1))) THEN (('' / 1)) END;
--#
-- source: t/func_math.test:348
CREATE TABLE t1 SELECT CAST((CASE(('')) WHEN (CONVERT(1, CHAR(1))) THEN (('' / 1)) END) AS CHAR) as C;
--#
-- source: t/func_math.test:357
CREATE TABLE t1 SELECT CEIL(ST_LINESTRINGFROMWKB(1) DIV NULL);
--#
-- source: t/func_math.test:359
CREATE TABLE t1 SELECT FLOOR(ST_LINESTRINGFROMWKB(1) DIV NULL);
--#
-- source: t/func_math.test:365
CREATE TABLE t1(f1 DECIMAL(22,1));
--#
-- source: t/func_math.test:367
SELECT ROUND(f1, f1) FROM t1;
--#
-- source: t/func_math.test:368
SELECT ROUND(f1, f1) FROM t1 GROUP BY 1;
--#
-- source: t/func_math.test:375
SELECT ROUND(LEAST(15, -4939092, 0.2704), STDDEV('a'));
--#
-- source: t/func_math.test:381
SELECT SUM(DISTINCT (TRUNCATE((.1), NULL)));
--#
-- source: t/func_math.test:404
SELECT COT(0);
--#
-- source: t/func_math.test:406
SELECT DEGREES(1e307);
--#
-- source: t/func_math.test:412
SELECT 9223372036854775808 + 9223372036854775808;
--#
-- source: t/func_math.test:414
SELECT 18446744073709551615 + 1;
--#
-- source: t/func_math.test:416
SELECT 1 + 18446744073709551615;
--#
-- source: t/func_math.test:418
SELECT -2 + CAST(1 AS UNSIGNED);
--#
-- source: t/func_math.test:420
SELECT CAST(1 AS UNSIGNED) + -2;
--#
-- source: t/func_math.test:422
SELECT -9223372036854775808 + -9223372036854775808;
--#
-- source: t/func_math.test:424
SELECT 9223372036854775807 + 9223372036854775807;
--#
-- source: t/func_math.test:427
SELECT CAST(0 AS UNSIGNED) - 9223372036854775809;
--#
-- source: t/func_math.test:429
SELECT 9223372036854775808 - 9223372036854775809;
--#
-- source: t/func_math.test:431
SELECT CAST(1 AS UNSIGNED) - 2;
--#
-- source: t/func_math.test:433
SELECT 18446744073709551615 - (-1);
--#
-- source: t/func_math.test:435
SELECT -1 - 9223372036854775808;
--#
-- source: t/func_math.test:437
SELECT -1 - CAST(1 AS UNSIGNED);
--#
-- source: t/func_math.test:439
SELECT -9223372036854775808 - 1;
--#
-- source: t/func_math.test:441
SELECT 9223372036854775807 - -9223372036854775808;
--#
-- source: t/func_math.test:446
SELECT 18446744073709551615 - 1;
--#
-- source: t/func_math.test:448
SELECT 18446744073709551615 - CAST(1 AS UNSIGNED);
--#
-- source: t/func_math.test:450
SELECT 18446744073709551614 - (-1);
--#
-- source: t/func_math.test:452
SELECT 9223372036854775807 - -1;
--#
-- source: t/func_math.test:456
SELECT 4294967296 * 4294967296;
--#
-- source: t/func_math.test:458
SELECT 9223372036854775808 * 2;
--#
-- source: t/func_math.test:464
SELECT 7158278827 * 3221225472;
--#
-- source: t/func_math.test:466
SELECT 9223372036854775807 * (-2);
--#
-- source: t/func_math.test:468
SELECT CAST(1 as UNSIGNED) * (-1);
--#
-- source: t/func_math.test:470
SELECT 9223372036854775807 * 2;
--#
-- source: t/func_math.test:473
SELECT ABS(-9223372036854775808);
--#
-- source: t/func_math.test:478
SELECT 18446744073709551615 DIV -1;
--#
-- source: t/func_math.test:482
CREATE TABLE t1(a BIGINT, b BIGINT UNSIGNED);
--#
-- source: t/func_math.test:483
INSERT INTO t1 VALUES(-9223372036854775808, 9223372036854775809);
--#
-- source: t/func_math.test:486
SELECT -a FROM t1;
--#
-- source: t/func_math.test:488
SELECT -b FROM t1;
--#
-- source: t/func_math.test:497
SELECT @a + @a;
--#
-- source: t/func_math.test:499
SELECT @a * @a;
--#
-- source: t/func_math.test:501
SELECT -@a - @a;
--#
-- source: t/func_math.test:503
SELECT @a / 0.5;
--#
-- source: t/func_math.test:507
SELECT COT(1/0);
--#
-- source: t/func_math.test:508
SELECT -1 + 9223372036854775808;
--#
-- source: t/func_math.test:509
SELECT 2 DIV -2;
--#
-- source: t/func_math.test:510
SELECT -(1 DIV 0);
--#
-- source: t/func_math.test:517
SELECT floor(log10(format(concat_ws(5445796E25, 5306463, 30837), -358821)))
as foo;
--#
-- source: t/func_math.test:524
CREATE TABLE t1(a char(0));
--#
-- source: t/func_math.test:533
SELECT ((@a:=@b:=1.0) div (@b:=@a:=get_format(datetime, 'usa')));
--#
-- source: t/func_math.test:539
SELECT 1 div null;
--#
-- source: t/func_math.test:544
select (1.175494351E-37 div 1.7976931348623157E+308);
--#
-- source: t/func_math.test:550
select round(999999999, -9);
--#
-- source: t/func_math.test:551
select round(999999999.0, -9);
--#
-- source: t/func_math.test:552
select round(999999999999999999, -18);
--#
-- source: t/func_math.test:553
select round(999999999999999999.0, -18);
--#
-- source: t/func_math.test:562
999999999999999999999999999999999999999999999999999999999999999999999999999999999;
--#
-- source: t/func_math.test:572
select 5 div 2;
--#
-- source: t/func_math.test:573
select 5.0 div 2.0;
--#
-- source: t/func_math.test:574
select 5.0 div 2;
--#
-- source: t/func_math.test:575
select 5 div 2.0;
--#
-- source: t/func_math.test:576
select 5.9 div 2, 1.23456789e3 DIV 2, 1.23456789e9 DIV 2, 1.23456789e19 DIV 2;
--#
-- source: t/func_math.test:587
INSERT INTO t1 VALUES (ln(1));
--#
-- source: t/func_math.test:588
INSERT INTO t1 VALUES (ln(0));
--#
-- source: t/func_math.test:589
INSERT INTO t1 VALUES (ln(-1));
--#
-- source: t/func_math.test:590
INSERT INTO t1 VALUES (log(0));
--#
-- source: t/func_math.test:591
INSERT INTO t1 VALUES (log(1,0));
--#
-- source: t/func_math.test:592
INSERT INTO t1 VALUES (log2(0));
--#
-- source: t/func_math.test:593
INSERT INTO t1 VALUES (log10(0));
--#
-- source: t/func_math.test:613
UPDATE t1 SET a = ln(0);
--#
-- source: t/func_math.test:622
DELETE FROM t1 WHERE a <=> ln(0);
--#
-- source: t/func_math.test:917
CREATE FUNCTION crc32_func(inputvar CHAR)
RETURNS BIGINT
BEGIN
  DECLARE crcval BIGINT;
  SELECT CRC32(inputvar) INTO crcval;
  RETURN crcval;
END|
DELIMITER ;|
SELECT crc32_func('a');
DROP FUNCTION crc32_func;


PREPARE stmt1 FROM 'SELECT CRC32(?)';
SET @val = 'a';
EXECUTE stmt1 USING @val;
DEALLOCATE PREPARE stmt;


SET NAMES utf8mb3;
CREATE TABLE t1 (a TEXT) CHARACTER SET = utf8mb3;
LOAD DATA INFILE '../../std_data/loaddata_utf8.dat' INTO TABLE t1 CHARACTER SET utf8mb3;
SELECT HEX(a), CRC32(a) from t1;
DROP TABLE t1;
SET NAMES default;

--echo 
--echo 
--echo 

SELECT truncate(
  0x123,
  -9223372036854775808
);

--echo 
--echo 
--echo 

--error ER_DATA_OUT_OF_RANGE
select cast(pow(2,63) as signed) as pp;
select cast(pow(2,63)-1024 as signed) as pp;
select cast(1-pow(2,63) as signed) as qq;

--echo 
--echo 
--echo 

--error ER_DATA_OUT_OF_RANGE
SELECT 9223372036854775809 * -1;
--error ER_DATA_OUT_OF_RANGE
SELECT -1 * 9223372036854775809;

--echo 
--echo 
--echo 

CREATE TABLE t(a int);
--error ER_WARN_DATA_OUT_OF_RANGE
INSERT INTO t VALUES(hex(rtrim(1.040739e+308)));
DROP TABLE t;

--echo 
--echo 
--echo 
--error ER_DATA_OUT_OF_RANGE
SELECT 1-CAST(POW(2,100) AS SIGNED);
--error ER_DATA_OUT_OF_RANGE
SELECT 1-CAST(POW(2,1000) AS SIGNED);

--echo 
--echo 
--echo 

--error ER_DATA_OUT_OF_RANGE
do ((3273059463432352943 )* (-9223372036854775808 )) ;
--error ER_DATA_OUT_OF_RANGE
do ((-9223372036854775808)* ( 3273059463432352943)) ;

select -9223372036854775808 * 0 as result;
select 0 * -9223372036854775808 as result;

select -9223372036854775808 * 1 as result;
select 1 * -9223372036854775808 as result;

--error ER_DATA_OUT_OF_RANGE
select -9223372036854775808 * -1 as result;
--error ER_DATA_OUT_OF_RANGE
select -1 * -9223372036854775808 as result;

--error ER_DATA_OUT_OF_RANGE
select -9223372036854775808 * 2 as result;
--error ER_DATA_OUT_OF_RANGE
select 2 * -9223372036854775808 as result;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1(a BIGINT UNSIGNED);
SHOW CREATE TABLE t1;
INSERT INTO t1 VALUES(18446744073709551615);
CREATE TABLE t2 AS
SELECT CEILING(a) AS c, FLOOR(a) AS f FROM t1;
DESCRIBE t2;
SELECT * FROM t2;
DROP TABLE t1, t2;

--echo 
CREATE TABLE t AS
SELECT CEILING(18446744073709551615) AS c,
       FLOOR(18446744073709551615) AS f;
DESCRIBE t;
DROP TABLE t;

--echo 
CREATE TABLE t AS
SELECT CEILING(18446744073709551616) AS c,
       FLOOR(18446744073709551616) AS f;
DESCRIBE t;
DROP TABLE t;

--echo 
--echo 
CREATE TABLE t AS
SELECT CEILING(CAST(1844674407370955161 AS DECIMAL(19, 0))) AS c,
       FLOOR(CAST(1844674407370955161 AS DECIMAL(19, 0))) AS f;
DESCRIBE t;
SELECT * FROM t;
DROP TABLE t;

CREATE TABLE t AS
SELECT CEILING(CAST(-9223372036854775808 AS DECIMAL(19, 0))) AS c,
       FLOOR(CAST(-9223372036854775808 AS DECIMAL(19, 0))) AS f;
DESCRIBE t;
SELECT * FROM t;
DROP TABLE t;

--echo 
CREATE TABLE t AS
SELECT CEILING(CAST(184467440737095516 AS DECIMAL(18, 0))) AS c,
       FLOOR(CAST(184467440737095516 AS DECIMAL(18, 0))) AS f;
DESCRIBE t;
SELECT * FROM t;
DROP TABLE t;

CREATE TABLE t AS
SELECT CEILING(CAST(-922337203685477580 AS DECIMAL(18, 0))) AS c,
       FLOOR(CAST(-922337203685477580 AS DECIMAL(18, 0))) AS f;
DESCRIBE t;
SELECT * FROM t;
DROP TABLE t;

--echo 
CREATE TABLE t AS
SELECT CEILING(CAST(99999999999999999.9 AS DECIMAL(18, 1))) AS c,
       FLOOR(CAST(-99999999999999999.9 AS DECIMAL(18, 1))) AS f;
DESCRIBE t;
SELECT * FROM t;
DROP TABLE t;

CREATE TABLE t AS
SELECT CEILING(CAST(999999999999999999.9 AS DECIMAL(19, 1))) AS c,
       FLOOR(CAST(-999999999999999999.9 AS DECIMAL(19, 1))) AS f;
DESCRIBE t;
SELECT * FROM t;
DROP TABLE t;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE t0(c0 BIGINT UNSIGNED);
INSERT INTO t0(c0) VALUES(NULL);
SELECT * FROM t0 WHERE CAST(COALESCE(t0.c0, -1) AS UNSIGNED);
SELECT * FROM t0 WHERE CAST(IFNULL(t0.c0, -1) AS UNSIGNED);
SELECT CAST(COALESCE(t0.c0, -1) AS UNSIGNED) IS TRUE FROM t0;
SELECT CAST(COALESCE(t0.c0, -1) AS UNSIGNED) FROM t0;

DROP TABLE t0;

SELECT CAST(-1.1 AS UNSIGNED);

--echo 
--echo 
--echo 
--echo 
--echo 

--error ER_DATA_OUT_OF_RANGE
select (round(-9223372036854775808, -4));

delimiter //;
CREATE PROCEDURE test_round(in arg bigint)
BEGIN
  DECLARE i int;
  SET i = 0;
  WHILE (i >= -20) DO
    BEGIN
      
      DECLARE CONTINUE HANDLER FOR SQLSTATE '22003' SHOW ERRORS;
      SELECT arg, i, round(arg, i);
    END;
    SET i = i - 1;
  END WHILE;
END//
delimiter ;//

delimiter //;
CREATE PROCEDURE test_round_unsigned(in arg bigint unsigned)
BEGIN
  DECLARE i int;
  SET i = 0;
  WHILE (i >= -20) DO
    BEGIN
      
      DECLARE CONTINUE HANDLER FOR SQLSTATE '22003' SHOW ERRORS;
      SELECT arg, i, round(arg, i);
    END;
    SET i = i - 1;
  END WHILE;
END//
delimiter ;//

CALL test_round(-123456);
CALL test_round(-9223372036854775807);
CALL test_round(-9223372036854775808);
CALL test_round(9223372036854775807);
--error ER_WARN_DATA_OUT_OF_RANGE
CALL test_round(9223372036854775808);

CALL test_round_unsigned(9223372036854775807);
CALL test_round_unsigned(9223372036854775808);
CALL test_round_unsigned(18446744073709551614);

DROP PROCEDURE test_round;
DROP PROCEDURE test_round_unsigned;

--echo 

CREATE TABLE t1(a INTEGER, b INTEGER);
INSERT INTO t1 VALUES(11, -1);
CREATE TABLE t2 AS SELECT a, ROUND(a, b) AS c FROM t1;
DESCRIBE t2;
DROP TABLE t1, t2;

--echo 
--echo 

CREATE TABLE t (a INTEGER);
--error ER_TRUNCATED_WRONG_VALUE
INSERT INTO t VALUES (1.0E+01+'a');

PREPARE st1 FROM "INSERT INTO t VALUES (? + ?)";
SET @a=1.0E+01;
SET @b='a';
--error ER_TRUNCATED_WRONG_VALUE
EXECUTE st1 USING @a,@b;

DROP TABLE t;

--echo 
--echo 
--echo 

SET sql_mode = '';
CREATE TABLE t1 (i INT, iu INT UNSIGNED,
                 b BIGINT, bu BIGINT UNSIGNED);

DELETE FROM t1;
INSERT INTO t1 (i,iu,b,bu)

VALUES ('1.2.3.4', '1.2.3.4', '1.2.3.4', '1.2.3.4');
SELECT i,iu,b,bu FROM t1;

DELETE FROM t1;
INSERT INTO t1 (b,bu) VALUES ('92233720368547758000e+', '92233720368547758000e+');
SELECT b,bu FROM t1;

DELETE FROM t1;
INSERT INTO t1 (b,bu) VALUES ('92233720368547758000', '92233720368547758000');
SELECT b,bu FROM t1;

DELETE FROM t1;
INSERT INTO t1 (i,b) VALUES ('0.9223372036854775807', '0.9223372036854775807');
INSERT INTO t1 (i,b) VALUES ('0.9223372036854775808', '0.9223372036854775808');
SELECT i,b FROM t1;

DELETE FROM t1;
INSERT INTO t1 (iu,bu) VALUES ('-1e19', '-1e19');
INSERT INTO t1 (iu,bu) VALUES ('-2e19', '-2e19');
INSERT INTO t1 (iu,bu) VALUES ('-18446744073709551615','-18446744073709551615');
INSERT INTO t1 (iu,bu) VALUES ('-18446744073709551616','-18446744073709551616');
SELECT iu,bu FROM t1;

DROP TABLE t1;
SET sql_mode = DEFAULT;

--echo 
--echo 
--echo 
--echo 

SELECT 5.0 + 96 DIV 1;
CREATE TABLE t1 SELECT
  5.0 + 96 DIV 1,                     
  5.0 + 96.1234 DIV 1,                
  5.0 + '96' DIV 1,                   
  5.0 + CAST('96' AS SIGNED) DIV 1,   
  5.0 + CAST('96' AS UNSIGNED) DIV 1;
SHOW CREATE TABLE t1;
DROP TABLE t1;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1(a BIGINT);
INSERT INTO t1 VALUES (-9223372036854775808);

--error ER_DATA_OUT_OF_RANGE
SELECT a, 0-a FROM t1;

DELETE FROM t1;
INSERT INTO t1 VALUES (-9223372036854775807);

--error ER_DATA_OUT_OF_RANGE
SELECT a, 1-a FROM t1;

DROP TABLE t1;

--echo 

CREATE TABLE t1(c1 INTEGER, c2 INTEGER);
INSERT INTO t1 VALUES(97, 1);
SET SQL_MODE='';
SELECT 27 DIV (c2/c1) / 17 AS c1 FROM t1 GROUP BY c1;
SELECT 27 DIV CAST(c2/c1 AS CHAR) / 17 AS c1 FROM t1 GROUP BY c1;
SELECT 27 DIV CAST(c2/c1 AS DOUBLE) / 17 AS c1 FROM t1 GROUP BY c1;
SET SQL_MODE=DEFAULT;
DROP TABLE t1;

--echo 
--echo 

SELECT * FROM (SELECT -TRUE AS a, --TRUE AS b) AS dt;

--echo 

CREATE VIEW v AS SELECT -(1 NOT IN (0)) AS c;
SHOW CREATE TABLE v;
SELECT * FROM v;
DROP VIEW v;

--echo 
--echo 
--echo 

SELECT POW(2, NULL);
SELECT POW(2, NULL) IS NULL;
SELECT 1 WHERE POW(2, NULL);
SELECT COALESCE(POW(2, NULL), -99);
--#
-- source: t/func_misc.test:12
select format(1.5555,0),format(123.5555,1),format(1234.5555,2),format(12345.55555,3),format(123456.5555,4),format(1234567.5555,5),format("12345.2399",2);
--#
-- source: t/func_misc.test:14
select inet_ntoa(inet_aton("255.255.255.255.255.255.255.255"));
--#
-- source: t/func_misc.test:15
select inet_aton("255.255.255.255.255"),inet_aton("255.255.1.255"),inet_aton("0.1.255");
--#
-- source: t/func_misc.test:16
select inet_ntoa(1099511627775),inet_ntoa(4294902271),inet_ntoa(511);
--#
-- source: t/func_misc.test:18
select hex(inet_aton('127'));
--#
-- source: t/func_misc.test:19
select hex(inet_aton('127.1'));
--#
-- source: t/func_misc.test:20
select hex(inet_aton('127.1.1'));
--#
-- source: t/func_misc.test:22
select inet_aton("122.256");
--#
-- source: t/func_misc.test:23
select inet_aton("122.226.");
--#
-- source: t/func_misc.test:24
select inet_aton("");
--#
-- source: t/func_misc.test:25
explain select inet_aton("122.256"),inet_aton("122.226."),inet_aton("");
--#
-- source: t/func_misc.test:27
select length(uuid()), charset(uuid()), length(unhex(replace(uuid(),_utf8mb3'-',_utf8mb3'')));
--#
-- source: t/func_misc.test:33
select @b - @a;
--#
-- source: t/func_misc.test:38
select length(format('nan', 2)) > 0;
--#
-- source: t/func_misc.test:43
select concat("$",format(2500,2));
--#
-- source: t/func_misc.test:47
insert into t1 values ( '2004-01-06 12:34' );
--#
-- source: t/func_misc.test:48
select a from t1 where left(a+0,6) in ( left(20040106,6) );
--#
-- source: t/func_misc.test:49
select a from t1 where left(a+0,6) = ( left(20040106,6) );
--#
-- source: t/func_misc.test:51
select a from t1 where right(a+0,6) in ( right(20040106123400,6) );
--#
-- source: t/func_misc.test:52
select a from t1 where right(a+0,6) = ( right(20040106123400,6) );
--#
-- source: t/func_misc.test:54
select a from t1 where mid(a+0,6,3) in ( mid(20040106123400,6,3) );
--#
-- source: t/func_misc.test:55
select a from t1 where mid(a+0,6,3) = ( mid(20040106123400,6,3) );
--#
-- source: t/func_misc.test:63
select export_set(3, _latin1'foo', _utf8mb3'bar', ',', 4);
--#
-- source: t/func_misc.test:72
create table t1 as select uuid(), length(uuid());
--#
-- source: t/func_misc.test:919
SELECT *
FROM t
WHERE c0 NOT IN (FROM_UNIXTIME(71) ,"2026-02-19 00:00:00");
--#
-- source: t/func_misc.test:923
SELECT *
FROM t
WHERE c0 NOT IN (FROM_UNIXTIME(71) ,"2026-02-19 01:02:03");
--#
-- source: t/func_misc.test:927
SELECT *
FROM t
WHERE c0 IN (FROM_UNIXTIME(71) ,"2026-02-19 00:00:00");
--#
-- source: t/func_misc.test:931
SELECT *
FROM t
WHERE c0 IN (FROM_UNIXTIME(71) ,"2026-02-19 01:02:03");
--#
-- source: t/func_misc.test:937
CREATE TABLE t(c0 TIME, KEY(c0));
--#
-- source: t/func_misc.test:943
SELECT *
FROM t
WHERE c0 NOT IN (FROM_UNIXTIME(71) ,"2026-02-19 11:12:13");
--#
-- source: t/func_misc.test:947
SELECT *
FROM t
WHERE c0 NOT IN (FROM_UNIXTIME(71) ,"2026-02-19 11:12:12");
--#
-- source: t/func_misc.test:951
SELECT *
FROM t
WHERE c0 IN (FROM_UNIXTIME(71) ,"2026-02-19 11:12:13");
--#
-- source: t/func_misc.test:955
SELECT *
FROM t
WHERE c0 IN (FROM_UNIXTIME(71) ,"2026-02-19 11:12:12");
--#
-- source: t/func_misc.test:967
CREATE TABLE t0(c0 DECIMAL(1, 0));
--#
-- source: t/func_misc.test:968
INSERT INTO t0(c0) VALUES(0);
--#
-- source: t/func_misc.test:970
SELECT (NOT IFNULL(c0, c0)) AND 0.1 IN (c0) FROM t0;
--#
-- source: t/func_misc.test:972
SELECT * FROM t0 WHERE (NOT IFNULL(c0, c0)) AND 0.1 IN (c0);
--#
-- source: t/func_misc.test:974
SELECT * FROM t0 WHERE (NOT IFNULL(c0, c0)) AND 0. IN (c0);
--#
-- source: t/func_misc.test:976
SELECT * FROM t0 WHERE (NOT IFNULL(c0, c0)) AND 10. IN (c0);
--#
-- source: t/func_misc.test:985
CREATE TABLE t2(c0 INT);
--#
-- source: t/func_misc.test:987
INSERT INTO t0(c0) VALUES (NULL), (1);
--#
-- source: t/func_misc.test:988
INSERT INTO t2(c0) VALUES (0);
--#
-- source: t/func_misc.test:990
SELECT IFNULL(t0.c0, 1) IN (t0.c0)
FROM t0 RIGHT JOIN t2 ON 0.5 = t0.c0;
--#
-- source: t/func_misc.test:993
SELECT *
FROM t0 RIGHT JOIN t2 ON 0.5 = t0.c0
WHERE IFNULL(t0.c0, 1) IN (t0.c0);
--#
-- source: t/func_misc.test:997
DROP TABLE t0, t2;
--#
-- source: t/func_misc.test:1003
CREATE TABLE t (
  c0 datetime,
  my_id bigint
);
--#
-- source: t/func_misc.test:1011
SELECT * FROM t WHERE my_id NOT IN ('3544-04-19', c0);
--#
-- source: t/func_op.test:6
select 1+1,1-1,1+1*2,8/5,8%5,mod(8,5),mod(8,5)|0,-(1+1)*-2;
--#
-- source: t/func_op.test:7
explain select 1+1,1-1,1+1*2,8/5,8%5,mod(8,5),mod(8,5)|0,-(1+1)*-2;
--#
-- source: t/func_op.test:8
select 1 | (1+1),5 & 3,bit_count(7) ;
--#
-- source: t/func_op.test:9
explain select 1 | (1+1),5 & 3,bit_count(7) ;
--#
-- source: t/func_op.test:10
select 1 << 32,1 << 63, 1 << 64, 4 >> 2, 4 >> 63, 1<< 63 >> 60;
--#
-- source: t/func_op.test:14
select -1 | 0, -1 ^ 0, -1 & 0;
--#
-- source: t/func_op.test:15
select -1 | 1, -1 ^ 1, -1 & 1;
--#
-- source: t/func_op.test:16
select  1 | -1,  1 ^ -1,  1 & -1;
--#
-- source: t/func_op.test:17
select  0 | -1,  0 ^ -1,  0 & -1;
--#
-- source: t/func_op.test:18
select -1 >> 0, -1 << 0;
--#
-- source: t/func_op.test:19
select -1 >> 1, -1 << 1;
--#
-- source: t/func_op.test:29
create table t2(a int, b int);
--#
-- source: t/func_op.test:30
insert into t1 values (1), (2), (3);
--#
-- source: t/func_op.test:31
insert into t2 values (1, 7), (3, 7);
--#
-- source: t/func_op.test:33
select t1.a, t2.a, t2.b, bit_count(t2.b) from t1 left join t2 on t1.a=t2.a;
--#
-- source: t/func_prefix_key.test:1
CREATE TABLE t1(a int, b VARCHAR(5), PRIMARY KEY(a))ENGINE=INNODB;
--#
-- source: t/func_prefix_key.test:2
INSERT INTO t1 VALUES (1, 'a'), (2, 'ab'), (3, 'abc'), (4, 'abcd'), (5, 'abcde');
--#
-- source: t/func_prefix_key.test:10
CREATE TABLE t1(a int, b VARCHAR(5), PRIMARY KEY(a))ENGINE=INNODB  DEFAULT CHARSET=latin1;
--#
-- source: t/func_prefix_key.test:19
CREATE TABLE t1(a int, b VARCHAR(5), PRIMARY KEY(a))ENGINE=INNODB  DEFAULT CHARSET=utf32;
--#
-- source: t/func_prefix_key.test:30
CREATE TABLE t1(a int, b TEXT, PRIMARY KEY(a))ENGINE=INNODB;
--#
-- source: t/func_prefix_key.test:42
INSERT INTO t1 VALUES (1, 'a'), (2, 'ab'), (3, 'abc'), (4, 'abcd'), (5, 'abcde'), (6, 'abcdf');
--#
-- source: t/func_prefix_key.test:49
EXPLAIN SELECT COUNT(*) FROM t1 WHERE b like 'abc%';
--#
-- source: t/func_prefix_key.test:50
SELECT COUNT(*) FROM t1 WHERE b like 'abc%';
--#
-- source: t/func_prefix_key.test:55
EXPLAIN SELECT   COUNT(*) FROM t1 WHERE a > 4 AND b like 'abc%';
--#
-- source: t/func_prefix_key.test:56
SELECT   COUNT(*) FROM t1 WHERE a > 4 AND b like 'abc%';
--#
-- source: t/func_prefix_key.test:59
EXPLAIN SELECT COUNT(*) FROM t1 WHERE b like 'ab%';
--#
-- source: t/func_prefix_key.test:60
SELECT COUNT(*) FROM t1 WHERE b like 'ab%';
--#
-- source: t/func_prefix_key.test:63
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a > 4 AND b like 'abcde%';
--#
-- source: t/func_prefix_key.test:64
SELECT COUNT(*) FROM t1 WHERE a > 4 AND b like 'abcde%';
--#
-- source: t/func_prefix_key.test:67
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a > 4 AND b like 'abcd%';
--#
-- source: t/func_prefix_key.test:68
SELECT COUNT(*) FROM t1 WHERE a > 4 AND b like 'abcd%';
--#
-- source: t/func_prefix_key.test:71
EXPLAIN SELECT b like 'abcdf%'  FROM t1 WHERE a > 4 AND b like 'abcd%';
--#
-- source: t/func_prefix_key.test:72
SELECT b like 'abcdf%'  FROM t1 WHERE a > 4 AND b like 'abcd%';
--#
-- source: t/func_prefix_key.test:75
EXPLAIN SELECT b like 'ab%'  FROM t1 WHERE a > 4 AND b like 'a%';
--#
-- source: t/func_prefix_key.test:76
SELECT b like 'ab%'  FROM t1 WHERE a > 4 AND b like 'a%';
--#
-- source: t/func_prefix_key.test:79
EXPLAIN SELECT b like 'ab%'  FROM t1 FORCE INDEX(k3) WHERE a > 4 AND b like 'a%';
--#
-- source: t/func_prefix_key.test:80
SELECT b like 'ab%'  FROM t1 FORCE INDEX(k3) WHERE a > 4 AND b like 'a%';
--#
-- source: t/func_prefix_key.test:83
EXPLAIN SELECT COUNT(*) FROM t1 WHERE b like a;
--#
-- source: t/func_prefix_key.test:84
SELECT COUNT(*) FROM t1 WHERE b like a;
--#
-- source: t/func_prefix_key.test:88
CREATE TABLE t1(a int, b TEXT, c TEXT, PRIMARY KEY(a))ENGINE=INNODB;
--#
-- source: t/func_prefix_key.test:89
INSERT INTO t1 VALUES (1, 'a', 'a'), (2, 'ab', 'ab'), (3, 'abc', 'abc'), (4, 'abcd', 'abcd'), (5, 'abcde', 'abcde');
--#
-- source: t/func_prefix_key.test:93
EXPLAIN SELECT COUNT(*) FROM t1 WHERE b like 'aaaa';
--#
-- source: t/func_prefix_key.test:100
CREATE TABLE t1(f1 BLOB, KEY(f1(1))) ENGINE=INNODB;
--#
-- source: t/func_prefix_key.test:101
INSERT INTO t1 VALUES ('ccc'), ('aa');
--#
-- source: t/func_prefix_key.test:104
SELECT (f1 LIKE null) from t1;
--#
-- source: t/func_prefix_key.test:106
SELECT 1 FROM t1 WHERE f1 NOT LIKE json_merge('' ,'+' );
--#
-- source: t/func_prefix_key.test:108
SELECT 1 FROM t1 WHERE f1 LIKE json_contains('key2' ,'key4' );
--#
-- source: t/func_prefix_key.test:109
SELECT 1 FROM t1 WHERE f1 LIKE json_depth(null);
--#
-- source: t/func_prefix_key.test:112
EXPLAIN SELECT (f1 LIKE null) from t1;
--#
-- source: t/func_prefix_key.test:113
EXPLAIN SELECT (f1 LIKE null) from t1 WHERE f1 LIKE 'a%';
--#
-- source: t/func_prefix_key.test:121
CREATE TABLE t1 (
  id INT(11) NOT NULL AUTO_INCREMENT,
  example VARCHAR(100) NOT NULL DEFAULT '',
  PRIMARY KEY (id),
  KEY example_key (example(9))
) ENGINE=InnoDB;
--#
-- source: t/func_prefix_key.test:128
CREATE TABLE t2 (
  id INT(11) NOT NULL AUTO_INCREMENT,
  example VARCHAR(100) NOT NULL DEFAULT '',
  PRIMARY KEY (id)
) ENGINE=InnoDB;
--#
-- source: t/func_prefix_key.test:134
INSERT INTO t1 (example) VALUES ('1234567890');
--#
-- source: t/func_prefix_key.test:135
INSERT INTO t2 (example) VALUES ('1234567890');
--#
-- source: t/func_prefix_key.test:137
EXPLAIN SELECT t2.example, t2.id FROM t2, t1 WHERE t1.example = LOWER(t2.example);
--#
-- source: t/func_prefix_key.test:138
SELECT t2.example, t2.id FROM t2, t1 WHERE t1.example = LOWER(t2.example);
--#
-- source: t/func_rand.test:14
CREATE TABLE t ( i1 INT, i2 INT);
--#
-- source: t/func_rand.test:23
INSERT INTO t VALUES (1,1),(2,2),(3,3);
--#
-- source: t/func_rand.test:33
+ EXTRACT(YEAR FROM NOW()) DIV 1000 FROM t;
--#
-- source: t/func_rand.test:49
+ EXTRACT(YEAR FROM NOW()) DIV 1000 FROM t GROUP BY i2;
--#
-- source: t/func_rand.test:56
SELECT i1 FROM t;
--#
-- source: t/func_rand.test:58
SELECT i2 FROM t;
--#
-- source: t/func_rand.test:73
SELECT r FROM t LEFT JOIN (SELECT RAND(0) AS r) AS dt ON TRUE;
--#
-- source: t/func_rand.test:88
INSERT INTO t VALUES (0), (1), (2), (0), (1), (2), (0), (1), (2),
                     (0), (1), (2), (0), (1), (2), (0), (1), (2),
                     (0), (1), (2), (0), (1), (2), (0), (1), (2),
                     (0), (1), (2), (0), (1), (2), (0), (1), (2);
--#
-- source: t/func_rand.test:93
SELECT * FROM t WHERE a IN (SELECT FLOOR(RAND(0) * 2) FROM t);
--#
-- source: t/func_regexp.test:17
create table t1 (xxx char(128));
--#
-- source: t/func_regexp.test:18
insert into t1 (xxx) values('this is a test of some long text to see what happens');
--#
-- source: t/func_regexp.test:20
select * from t1 where xxx regexp('is a test of some long text to');
--#
-- source: t/func_regexp.test:21
explain select * from t1 where xxx regexp('is a test of some long text to');
--#
-- source: t/func_regexp.test:22
select * from t1 where xxx regexp('is a test of some long text to ');
--#
-- source: t/func_regexp.test:23
select * from t1 where xxx regexp('is a test of some long text to s');
--#
-- source: t/func_regexp.test:24
select * from t1 where xxx regexp('is a test of some long text to se');
--#
-- source: t/func_regexp.test:28
insert into t1 (xxx) values('this is some text: to test - out.reg exp (22/45)');
--#
-- source: t/func_regexp.test:30
select * from t1 where xxx REGEXP '^this is some text: to test - out\\.reg exp [[(][0-9]+[/\\][0-9]+[])][ ]*$';
--#
-- source: t/func_regexp.test:48
select _latin1'a' regexp _latin1'A' collate latin1_general_ci;
--#
-- source: t/func_regexp.test:49
select _latin1'a' regexp _latin1'A' collate latin1_bin;
--#
-- source: t/func_regexp.test:54
create table t1 (a varchar(40));
--#
-- source: t/func_regexp.test:55
insert into t1 values ('C1'),('C2'),('R1'),('C3'),('R2'),('R3');
--#
-- source: t/func_regexp.test:71
SELECT 1 REGEXP NULL;
--#
-- source: t/func_regexp.test:92
CREATE TABLE t1(a INT, b CHAR(4));
--#
-- source: t/func_regexp.test:93
INSERT INTO t1 VALUES (1, '6.1'), (1, '7.0'), (1, '8.0');
--#
-- source: t/func_regexp.test:113
SELECT ' '  REGEXP '[[:blank:]]';
--#
-- source: t/func_regexp.test:114
SELECT '\t' REGEXP '[[:blank:]]';
--#
-- source: t/func_regexp.test:116
SELECT ' '  REGEXP '[[:space:]]';
--#
-- source: t/func_regexp.test:117
SELECT '\t' REGEXP '[[:space:]]';
--#
-- source: t/func_regexp.test:133
SELECT '1' RLIKE RPAD('1', 10000, '(');
--#
-- source: t/func_regexp.test:153
SELECT r_instr('Find pattern');
--#
-- source: t/func_regexp.test:154
SELECT r_instr(NULL);
--#
-- source: t/func_regexp.test:160
SELECT r_like('Find pattern');
--#
-- source: t/func_regexp.test:161
SELECT r_like(NULL);
--#
-- source: t/func_regexp.test:168
SELECT r_replace('Find pattern');
--#
-- source: t/func_regexp.test:169
SELECT r_replace(NULL);
--#
-- source: t/func_regexp.test:176
SELECT r_substr('Find pattern');
--#
-- source: t/func_regexp.test:177
SELECT r_substr(NULL);
--#
-- source: t/func_regexp.test:186
CREATE TABLE t1(f1 INT, f2 VARCHAR(512), PRIMARY KEY (f1));
--#
-- source: t/func_regexp.test:187
INSERT INTO t1 (f1, f2) VALUES (1, 'abcdef'), (2, 'abcdefghi'), (3, 'pqrstuv'), (4, 4), (5, 5), (6, 'pqrstuvwx');
--#
-- source: t/func_regexp.test:202
SELECT REGEXP_LIKE(f1, f2) FROM t1;
--#
-- source: t/func_rollback.test:49
DROP TABLE IF EXISTS t1_select;
--#
-- source: t/func_rollback.test:50
DROP TABLE IF EXISTS t1_aux;
--#
-- source: t/func_rollback.test:51
DROP TABLE IF EXISTS t1_not_null;
--#
-- source: t/func_rollback.test:52
DROP VIEW IF EXISTS v1_not_null;
--#
-- source: t/func_rollback.test:53
DROP VIEW IF EXISTS v1_func;
--#
-- source: t/func_rollback.test:54
DROP TABLE IF EXISTS t1_fail;
--#
-- source: t/func_rollback.test:63
CREATE TABLE t1_select (f1 BIGINT, f2 BIGINT) ENGINE = MEMORY;
--#
-- source: t/func_rollback.test:64
INSERT INTO t1_select(f1,f2) VALUES (1,-1),(2,NULL),(3,0),(4,1),(5,2);
--#
-- source: t/func_rollback.test:65
SELECT * FROM t1_select;
--#
-- source: t/func_rollback.test:71
SELECT * FROM t1_not_null;
--#
-- source: t/func_rollback.test:77
SELECT * FROM t1_aux;
--#
-- source: t/func_rollback.test:244
CREATE FUNCTION f1_two_inserts() RETURNS INTEGER
BEGIN
   INSERT INTO t1_not_null SET f1 = 10, f2 = NULL;
   INSERT INTO t1_not_null SET f1 = 10, f2 = 10;
   RETURN 1;
END//
delimiter ;//
--error ER_BAD_NULL_ERROR
SELECT f1_two_inserts();
SELECT * FROM t1_not_null ORDER BY f1,f2;
ROLLBACK;
SELECT * FROM t1_not_null ORDER BY f1,f2;
DROP FUNCTION f1_two_inserts;

--echo
--echo 
--echo 
--echo 
delimiter;
--#
-- source: t/func_rollback.test:263
CREATE FUNCTION f1_two_inserts() RETURNS INTEGER
BEGIN
   INSERT INTO t1_not_null SET f1 = 10, f2 = 10;
   INSERT INTO t1_not_null SET f1 = 10, f2 = NULL;
   RETURN 1;
END//
delimiter ;//
--error ER_BAD_NULL_ERROR
SELECT f1_two_inserts();
SELECT * FROM t1_not_null ORDER BY f1,f2;
ROLLBACK;
SELECT * FROM t1_not_null ORDER BY f1,f2;

--echo
--echo 
--echo 
--echo 
--echo 
--echo 
delimiter;
--#
-- source: t/func_rollback.test:470
CREATE FUNCTION f1_two_inserts() RETURNS INTEGER
BEGIN
   INSERT INTO t1_child SET f1 = 1, f2 = 1;
   INSERT INTO t1_child SET f1 = 2, f2 = 2;
   RETURN 1;
END//
delimiter ;//
--error ER_NO_REFERENCED_ROW_2
SELECT f1_two_inserts();
SELECT * FROM t1_child;
DROP TABLE t1_child;
DROP TABLE t1_parent;
DROP FUNCTION f1_two_inserts;


DROP TABLE t1_select;
DROP TABLE t1_aux;
DROP TABLE t1_not_null;
--#
-- source: t/func_sapdb.test:3
drop table if exists t1, test;
--#
-- source: t/func_sapdb.test:10
select extract(DAY_MICROSECOND FROM "1999-01-02 10:11:12.000123");
--#
-- source: t/func_sapdb.test:11
select extract(HOUR_MICROSECOND FROM "1999-01-02 10:11:12.000123");
--#
-- source: t/func_sapdb.test:12
select extract(MINUTE_MICROSECOND FROM "1999-01-02 10:11:12.000123");
--#
-- source: t/func_sapdb.test:13
select extract(SECOND_MICROSECOND FROM "1999-01-02 10:11:12.000123");
--#
-- source: t/func_sapdb.test:14
select extract(MICROSECOND FROM "1999-01-02 10:11:12.000123");
--#
-- source: t/func_sapdb.test:15
select date_format("1997-12-31 23:59:59.000002", "%f");
--#
-- source: t/func_sapdb.test:17
select date_add("1997-12-31 23:59:59.000002",INTERVAL "10000 99:99:99.999999" DAY_MICROSECOND);
--#
-- source: t/func_sapdb.test:18
select date_add("1997-12-31 23:59:59.000002",INTERVAL "10000:99:99.999999" HOUR_MICROSECOND);
--#
-- source: t/func_sapdb.test:19
select date_add("1997-12-31 23:59:59.000002",INTERVAL "10000:99.999999" MINUTE_MICROSECOND);
--#
-- source: t/func_sapdb.test:20
select date_add("1997-12-31 23:59:59.000002",INTERVAL "10000.999999" SECOND_MICROSECOND);
--#
-- source: t/func_sapdb.test:21
select date_add("1997-12-31 23:59:59.000002",INTERVAL "999999" MICROSECOND);
--#
-- source: t/func_sapdb.test:23
select date_sub("1998-01-01 00:00:00.000001",INTERVAL "1 1:1:1.000002" DAY_MICROSECOND);
--#
-- source: t/func_sapdb.test:24
select date_sub("1998-01-01 00:00:00.000001",INTERVAL "1:1:1.000002" HOUR_MICROSECOND);
--#
-- source: t/func_sapdb.test:25
select date_sub("1998-01-01 00:00:00.000001",INTERVAL "1:1.000002" MINUTE_MICROSECOND);
--#
-- source: t/func_sapdb.test:26
select date_sub("1998-01-01 00:00:00.000001",INTERVAL "1.000002" SECOND_MICROSECOND);
--#
-- source: t/func_sapdb.test:27
select date_sub("1998-01-01 00:00:00.000001",INTERVAL "000002" MICROSECOND);
--#
-- source: t/func_sapdb.test:30
select adddate("1997-12-31 23:59:59.000001", 10);
--#
-- source: t/func_sapdb.test:31
select subdate("1997-12-31 23:59:59.000001", 10);
--#
-- source: t/func_sapdb.test:33
select datediff("1997-12-31 23:59:59.000001","1997-12-30");
--#
-- source: t/func_sapdb.test:34
select datediff("1997-11-30 23:59:59.000001","1997-12-31");
--#
-- source: t/func_sapdb.test:36
select datediff("1997-11-31 23:59:59.000001","1997-12-31");
--#
-- source: t/func_sapdb.test:41
select datediff("1997-11-30 23:59:59.000001",null);
--#
-- source: t/func_sapdb.test:43
select weekofyear("1997-11-30 23:59:59.000001");
--#
-- source: t/func_sapdb.test:45
select makedate(03,1);
--#
-- source: t/func_sapdb.test:46
select makedate('0003',1);
--#
-- source: t/func_sapdb.test:47
select makedate(1997,1);
--#
-- source: t/func_sapdb.test:48
select makedate(1997,0);
--#
-- source: t/func_sapdb.test:49
select makedate(9999,365);
--#
-- source: t/func_sapdb.test:50
select makedate(9999,366);
--#
-- source: t/func_sapdb.test:51
select makedate(100,1);
--#
-- source: t/func_sapdb.test:55
select addtime("1997-12-31 23:59:59.999999", "1 1:1:1.000002");
--#
-- source: t/func_sapdb.test:56
select subtime("1997-12-31 23:59:59.000001", "1 1:1:1.000002");
--#
-- source: t/func_sapdb.test:57
select addtime("1997-12-31 23:59:59.999999", "1998-01-01 01:01:01.999999");
--#
-- source: t/func_sapdb.test:58
select subtime("1997-12-31 23:59:59.999999", "1998-01-01 01:01:01.999999");
--#
-- source: t/func_sapdb.test:59
select subtime("01:00:00.999999", "02:00:00.999998");
--#
-- source: t/func_sapdb.test:60
select subtime("02:01:01.999999", "01:01:01.999999");
--#
-- source: t/func_sapdb.test:62
select timediff("1997-01-01 23:59:59.000001","1995-12-31 23:59:59.000002");
--#
-- source: t/func_sapdb.test:63
select timediff("1997-12-31 23:59:59.000001","1997-12-30 01:01:01.000002");
--#
-- source: t/func_sapdb.test:64
select timediff("1997-12-30 23:59:59.000001","1997-12-31 23:59:59.000002");
--#
-- source: t/func_sapdb.test:65
select timediff("1997-12-31 23:59:59.000001","23:59:59.000001");
--#
-- source: t/func_sapdb.test:66
select timediff("2000:01:01 00:00:00", "2000:01:01 00:00:00.000001");
--#
-- source: t/func_sapdb.test:67
select timediff("2005-01-11 15:48:49.999999", "2005-01-11 15:48:50");
--#
-- source: t/func_sapdb.test:69
select maketime(10,11,12);
--#
-- source: t/func_sapdb.test:70
select maketime(25,11,12);
--#
-- source: t/func_sapdb.test:71
select maketime(-25,11,12);
--#
-- source: t/func_sapdb.test:75
select timestamp("2001-12-01", "01:01:01.999999");
--#
-- source: t/func_sapdb.test:76
select timestamp("2001-13-01", "01:01:01.000001");
--#
-- source: t/func_sapdb.test:77
select timestamp("2001-12-01", "25:01:01");
--#
-- source: t/func_sapdb.test:78
select timestamp("2001-12-01 01:01:01.000100");
--#
-- source: t/func_sapdb.test:79
select timestamp("2001-12-01");
--#
-- source: t/func_sapdb.test:80
select day("1997-12-31 23:59:59.000001");
--#
-- source: t/func_sapdb.test:81
select date("1997-12-31 23:59:59.000001");
--#
-- source: t/func_sapdb.test:82
select date("1997-13-31 23:59:59.000001");
--#
-- source: t/func_sapdb.test:83
select time("1997-12-31 23:59:59.000001");
--#
-- source: t/func_sapdb.test:84
select time("1997-12-31 25:59:59.000001");
--#
-- source: t/func_sapdb.test:85
select microsecond("1997-12-31 23:59:59.000001");
--#
-- source: t/func_sapdb.test:87
create table t1 
select makedate(1997,1) as f1,
   addtime(cast("1997-12-31 23:59:59.000001" as datetime), "1 1:1:1.000002") as f2,
   addtime(cast("23:59:59.999999" as time) , "1 1:1:1.000002") as f3,
   timediff("1997-12-31 23:59:59.000001","1997-12-30 01:01:01.000002") as f4,
   timediff("1997-12-30 23:59:59.000001","1997-12-31 23:59:59.000002") as f5,
   maketime(10,11,12) as f6,
   timestamp(cast("2001-12-01" as date), "01:01:01") as f7,
   date("1997-12-31 23:59:59.000001") as f8,
   time("1997-12-31 23:59:59.000001") as f9;
--#
-- source: t/func_sapdb.test:100
create table test(t1 datetime, t2 time, t3 time, t4 datetime);
--#
-- source: t/func_sapdb.test:101
insert into test values 
('2001-01-01 01:01:01', '01:01:01', null, '2001-02-01 01:01:01'),
('2001-01-01 01:01:01', '-01:01:01', '-23:59:59', "1997-12-31 23:59:59.000001"),
('1997-12-31 23:59:59.000001', '-23:59:59', '-01:01:01', '2001-01-01 01:01:01'),
('2001-01-01 01:01:01', '01:01:01', '-1 01:01:01', null),
('2001-01-01 01:01:01', '-01:01:01', '1 01:01:01', '2001-01-01 01:01:01'),
('2001-01-01 01:01:01', null, '-1 01:01:01', null),
(null, null, null, null),
('2001-01-01 01:01:01', '01:01:01', '1 01:01:01', '2001-01-01 01:01:01');
--#
-- source: t/func_sapdb.test:111
SELECT ADDTIME(t1,t2) As ttt, ADDTIME(t2, t3) As qqq from test;
--#
-- source: t/func_sapdb.test:112
SELECT TIMEDIFF(t1, t4) As ttt, TIMEDIFF(t2, t3) As qqq,
       TIMEDIFF(t3, t2) As eee, TIMEDIFF(t2, t4) As rrr from test;
--#
-- source: t/func_sapdb.test:115
drop table t1, test;
--#
-- source: t/func_sapdb.test:117
select addtime("-01:01:01.01", "-23:59:59.1") as a;
--#
-- source: t/func_sapdb.test:118
select microsecond("1997-12-31 23:59:59.01") as a;
--#
-- source: t/func_sapdb.test:119
select microsecond(19971231235959.01) as a;
--#
-- source: t/func_sapdb.test:120
select date_add("1997-12-31",INTERVAL "10.09" SECOND_MICROSECOND) as a;
--#
-- source: t/func_sapdb.test:121
select str_to_date("2003-01-02 10:11:12.0012", "%Y-%m-%d %H:%i:%S.%f");
--#
-- source: t/func_sapdb.test:132
select timediff('2008-09-29 20:10:10','2008-09-30 20:10:10'),time('00:00:00');
--#
-- source: t/func_sapdb.test:133
select timediff('2008-09-29 20:10:10','2008-09-30 20:10:10')>time('00:00:00');
--#
-- source: t/func_sapdb.test:134
select timediff('2008-09-29 20:10:10','2008-09-30 20:10:10')<time('00:00:00');
--#
-- source: t/func_sapdb.test:137
SELECT CAST(time('-73:42:12') AS DECIMAL);
--#
-- source: t/func_sapdb.test:145
SELECT TIMEDIFF(TIME('17:00:00'),TIME('17:00:00'))=TIME('00:00:00') AS 1Eq,
       TIMEDIFF(TIME('17:59:00'),TIME('17:00:00'))=TIME('00:00:00') AS 1NEq1,
       TIMEDIFF(TIME('18:00:00'),TIME('17:00:00'))=TIME('00:00:00') AS 1NEq2,
       TIMEDIFF(TIME('17:00:00'),TIME('17:00:00'))=     '00:00:00'  AS 2Eq,
       TIMEDIFF(TIME('17:59:00'),TIME('17:00:00'))=     '00:00:00'  AS 2NEq1,
       TIMEDIFF(TIME('18:00:00'),TIME('17:00:00'))=     '00:00:00'  AS 2NEq2,
       TIMEDIFF(TIME('17:00:00'),TIME('17:00:00'))=TIME(0)          AS 3Eq,
       TIMEDIFF(TIME('17:59:00'),TIME('17:00:00'))=TIME(0)          AS 3NEq1,
       TIMEDIFF(TIME('18:00:00'),TIME('17:00:00'))=TIME(0)          AS 3NEq2,
       TIME(0) AS Time0, TIME('00:00:00') AS Time00, '00:00:00' AS Literal0000,
       TIMEDIFF(TIME('17:59:00'),TIME('17:00:00')),
       TIMEDIFF(TIME('17:00:00'),TIME('17:59:00'));
--#
-- source: t/func_sapdb.test:162
SELECT sec_to_time(3020399)=TIME('838:59:59');
--#
-- source: t/func_sapdb.test:163
SELECT sec_to_time(-3020399)=TIME('-838:59:59');
--#
-- source: t/func_sapdb.test:164
SELECT sec_to_time(-3020399)='-838:59:59';
--#
-- source: t/func_sapdb.test:165
SELECT time(sec_to_time(-3020399))=TIME('-838:59:59');
--#
-- source: t/func_sapdb.test:166
SELECT time(sec_to_time(-3020399))=TIME('-838:59:58');
--#
-- source: t/func_sapdb.test:174
SELECT maketime(-1,0,1)='-01:00:01';
--#
-- source: t/func_sapdb.test:175
SELECT TIME(maketime(-1,0,1))=CAST('-01:00:01' AS TIME);
--#
-- source: t/func_sapdb.test:176
SELECT maketime(-1,0,1)=CAST('-01:00:01' AS TIME);
--#
-- source: t/func_sapdb.test:177
SELECT maketime(1,0,1)=CAST('01:00:01' AS TIME);
--#
-- source: t/func_sapdb.test:178
SELECT maketime(1,0,1)=CAST('01:00:02' AS TIME);
--#
-- source: t/func_set.test:6
select interval(55,10,20,30,40,50,60,70,80,90,100),interval(3,1,1+1,1+1+1+1),field("IBM","NCA","ICL","SUN","IBM","DIGITAL"),field("A","B","C"),elt(2,"ONE","TWO","THREE"),interval(0,1,2,3,4),elt(1,1,2,3)|0,elt(1,1.1,1.2,1.3)+0;
--#
-- source: t/func_set.test:7
explain select INTERVAL(55,10,20,30,40,50,60,70,80,90,100),interval(3,1,1+1,1+1+1+1),field("IBM","NCA","ICL","SUN","IBM","DIGITAL"),field("A","B","C"),elt(2,"ONE","TWO","THREE"),interval(0,1,2,3,4),elt(1,1,2,3)|0,elt(1,1.1,1.2,1.3)+0;
--#
-- source: t/func_set.test:9
SELECT INTERVAL(13, 7, 14, 21, 28, 35, 42, 49, 56);
--#
-- source: t/func_set.test:10
SELECT INTERVAL(13, 7, 14, 21, 28, 35, 42, 49, 56, 77);
--#
-- source: t/func_set.test:12
select find_in_set("b","a,b,c"),find_in_set("c","a,b,c"),find_in_set("dd","a,bbb,dd"),find_in_set("bbb","a,bbb,dd");
--#
-- source: t/func_set.test:13
select find_in_set("d","a,b,c"),find_in_set("dd","a,bbb,d"),find_in_set("bb","a,bbb,dd");
--#
-- source: t/func_set.test:14
select make_set(0,'a','b','c'),make_set(-1,'a','b','c'),make_set(1,'a','b','c'),make_set(2,'a','b','c'),make_set(1+2,concat('a','b'),'c');
--#
-- source: t/func_set.test:15
select make_set(NULL,'a','b','c'),make_set(1|4,'a',NULL,'c'),make_set(1+2,'a',NULL,'c');
--#
-- source: t/func_set.test:16
select export_set(9,"Y","N","-",5),export_set(9,"Y","N"),export_set(9,"Y","N","");
--#
-- source: t/func_set.test:21
select elt(2,1),field(NULL,"a","b","c");
--#
-- source: t/func_set.test:22
select field("b","a",NULL),field(1,0,NULL)+0,field(1.0,0.0,NULL)+0.0,field(1.0e1,0.0e1,NULL)+0.0e1;
--#
-- source: t/func_set.test:23
select field(NULL,"a",NULL),field(NULL,0,NULL)+0,field(NULL,0.0,NULL)+0.0,field(NULL,0.0e1,NULL)+0.0e1;
--#
-- source: t/func_set.test:24
select find_in_set("","a,b,c"),find_in_set("","a,b,c,"),find_in_set("",",a,b,c");
--#
-- source: t/func_set.test:25
select find_in_set("abc","abc"),find_in_set("ab","abc"),find_in_set("abcd","abc");
--#
-- source: t/func_set.test:26
select interval(null, 1, 10, 100);
--#
-- source: t/func_set.test:36
create  table t1 (id int(10) not null unique);
--#
-- source: t/func_set.test:37
create  table t2 (id int(10) not null primary key, val int(10) not null);
--#
-- source: t/func_set.test:38
insert into t1 values (1),(2),(4);
--#
-- source: t/func_set.test:39
insert into t2 values (1,1),(2,1),(3,1),(4,2);
--#
-- source: t/func_set.test:41
select one.id, elt(two.val,'one','two') from t1 one, t2 two where two.id=one.id;
--#
-- source: t/func_set.test:42
select one.id, elt(two.val,'one','two') from t1 one, t2 two where two.id=one.id order by one.id;
--#
-- source: t/func_set.test:56
select find_in_set('1','3,1,');
--#
-- source: t/func_set.test:63
SELECT INTERVAL(0.0, NULL);
--#
-- source: t/func_set.test:64
SELECT INTERVAL(0.0, CAST(NULL AS DECIMAL));
--#
-- source: t/func_set.test:65
SELECT INTERVAL(0.0, CAST(DATE(NULL) AS DECIMAL));
--#
-- source: t/func_set.test:66
SELECT INTERVAL(0.0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
--#
-- source: t/func_set.test:67
SELECT INTERVAL(0.0, CAST(NULL AS DECIMAL), CAST(NULL AS DECIMAL), 
  CAST(NULL AS DECIMAL), CAST(NULL AS DECIMAL), CAST(NULL AS DECIMAL), 
  CAST(NULL AS DECIMAL), CAST(NULL AS DECIMAL), CAST(NULL AS DECIMAL));
--#
-- source: t/func_set.test:70
SELECT INTERVAL(0.0, CAST(DATE(NULL) AS DECIMAL), CAST(DATE(NULL) AS DECIMAL),
  CAST(DATE(NULL) AS DECIMAL), CAST(DATE(NULL) AS DECIMAL),
  CAST(DATE(NULL) AS DECIMAL), CAST(DATE(NULL) AS DECIMAL),
  CAST(DATE(NULL) AS DECIMAL), CAST(DATE(NULL) AS DECIMAL));
--#
-- source: t/func_set.test:83
create table t1 (f1 set('test1','test2','test3') character set utf8mb3 default null)
default charset=latin1;
--#
-- source: t/func_set.test:85
insert into t1 values (''),(null),(null),(''),(''),('');
--#
-- source: t/func_set.test:87
select find_in_set(f1,f1) as a from t1,(select find_in_set(f1,f1) as b from t1) a;
--#
-- source: t/func_set.test:92
CREATE TABLE t1( a SET('a', 'b', 'c') );
--#
-- source: t/func_set.test:93
CREATE TABLE t2( a SET('a', 'b', 'c') );
--#
-- source: t/func_set.test:95
INSERT IGNORE INTO t1 VALUES ('d');
--#
-- source: t/func_set.test:96
INSERT INTO t2 VALUES ('');
--#
-- source: t/func_set.test:107
CREATE TABLE t1(days set('1','2','3','4','5','6','7'));
--#
-- source: t/func_set.test:108
INSERT INTO t1 VALUES('1,2,3,4,5,6,7'), (NULL), ('1,2,3,4,5,6,7');
--#
-- source: t/func_set.test:115
SELECT * FROM t1 WHERE FIND_IN_SET(7, days);
--#
-- source: t/func_set.test:116
SELECT * FROM t1 WHERE FIND_IN_SET(8, days);
--#
-- source: t/func_set.test:117
SELECT * FROM t1 WHERE FIND_IN_SET(NULL, days);
--#
-- source: t/func_set.test:118
SELECT * FROM t1 WHERE FIND_IN_SET(NULL, days) IS UNKNOWN;
--#
-- source: t/func_set.test:119
SELECT * FROM t1 WHERE FIND_IN_SET(NULL, NULL);
--#
-- source: t/func_set.test:120
SELECT * FROM t1 WHERE FIND_IN_SET(NULL, NULL) IS UNKNOWN;
--#
-- source: t/func_set.test:129
CREATE TABLE t1 (a INT, b CHAR NOT NULL);
--#
-- source: t/func_set.test:130
INSERT INTO t1 VALUES (NULL,'1'),(NULL,'1');
--#
-- source: t/func_set.test:131
SELECT COUNT(*) FROM t1 GROUP BY MAKE_SET(a,b);
--#
-- source: t/func_set.test:170
SELECT 1 IN (SELECT MAKE_SET(-1, 1, (SELECT 1 FROM t)) FROM t);
--#
-- source: t/func_set.test:178
select find_in_set(json_unquote(json_set('{}','$','')),1);
--#
-- source: t/func_set.test:182
CREATE TABLE t1 (
    c varchar(40),
    z varchar(40),
    s set('alpha','bravo','charlie','delta','echo','foxtrot','golf')
);
--#
-- source: t/func_set.test:187
INSERT INTO t1 VALUES
  ('foxtrot', 'zulu', 'bravo,delta,foxtrot'),
  ('foxtrot', 'zulu', 'foxtrot'),
  ('foxtrot', 'zulu', 'alpha');
--#
-- source: t/func_set.test:195
SELECT 'using string   ' as param, FIND_IN_SET('foxtrot', s) as f, s FROM t1
UNION
SELECT 'using variable', FIND_IN_SET(@a, s), s FROM t1
UNION
SELECT 'using column  ', FIND_IN_SET(c, s), s FROM t1;
--#
-- source: t/func_set.test:201
SELECT 'invalid string   ' as param, FIND_IN_SET('zulu', s) as f, s FROM t1
UNION
SELECT 'invalid variable', FIND_IN_SET(@z, s), s FROM t1
UNION
SELECT 'invalid column  ', FIND_IN_SET(z, s), s FROM t1;
--#
-- source: t/func_str.test:14
select 'hello',"'hello'",'""hello""','''h''e''l''l''o''',"hel""lo",'hel\'lo';
--#
-- source: t/func_str.test:15
select 'hello' 'monty';
--#
-- source: t/func_str.test:16
select length('\n\t\r\b\0\_\%\\');
--#
-- source: t/func_str.test:17
select bit_length('\n\t\r\b\0\_\%\\');
--#
-- source: t/func_str.test:18
select char_length('\n\t\r\b\0\_\%\\');
--#
-- source: t/func_str.test:19
select length(_latin1'\n\t\n\b\0\\_\\%\\');
--#
-- source: t/func_str.test:20
select concat('monty',' was here ','again'),length('hello'),char(ascii('h')),ord('h');
--#
-- source: t/func_str.test:21
select hex(char(256));
--#
-- source: t/func_str.test:22
select locate('he','hello'),locate('he','hello',2),locate('lo','hello',2) ;
--#
-- source: t/func_str.test:27
SELECT LOCATE('d', _utf8mb4'abcdef');
--#
-- source: t/func_str.test:28
SELECT LOCATE(x'44', _utf8mb4'abcdef');
--#
-- source: t/func_str.test:30
SELECT POSITION('d' IN _utf8mb4'abcdef');
--#
-- source: t/func_str.test:31
SELECT POSITION(x'44' IN _utf8mb4'abcdef');
--#
-- source: t/func_str.test:33
SELECT INSTR(_utf8mb4'abcdef', 'd');
--#
-- source: t/func_str.test:34
SELECT INSTR(_utf8mb4'abcdef', x'44');
--#
-- source: t/func_str.test:37
SELECT LOCATE(x'64', _utf8mb4'abcdef');
--#
-- source: t/func_str.test:39
SELECT POSITION(x'64' IN _utf8mb4'abcdef');
--#
-- source: t/func_str.test:41
SELECT INSTR(_utf8mb4'abcdef', x'64');
--#
-- source: t/func_str.test:45
SELECT LOCATE(x'ff', _utf8mb4'abcdef');
--#
-- source: t/func_str.test:48
SELECT POSITION(x'ff' IN _utf8mb4'abcdef');
--#
-- source: t/func_str.test:51
SELECT INSTR(_utf8mb4'abcdef', x'ff');
--#
-- source: t/func_str.test:57
select left('hello',null), right('hello',null);
--#
-- source: t/func_str.test:58
select left('hello',2),right('hello',2),substring('hello',2,2),mid('hello',1,5) ;
--#
-- source: t/func_str.test:59
select concat('',left(right(concat('what ',concat('is ','happening')),9),4),'',substring('monty',5,1)) ;
--#
-- source: t/func_str.test:60
select substring_index('www.tcx.se','.',-2),substring_index('www.tcx.se','.',1);
--#
-- source: t/func_str.test:61
select substring_index('www.tcx.se','tcx',1),substring_index('www.tcx.se','tcx',-1);
--#
-- source: t/func_str.test:62
select substring_index('.tcx.se','.',-2),substring_index('.tcx.se','.tcx',-1);
--#
-- source: t/func_str.test:63
select substring_index('aaaaaaaaa1','a',1);
--#
-- source: t/func_str.test:64
select substring_index('aaaaaaaaa1','aa',1);
--#
-- source: t/func_str.test:65
select substring_index('aaaaaaaaa1','aa',2);
--#
-- source: t/func_str.test:66
select substring_index('aaaaaaaaa1','aa',3);
--#
-- source: t/func_str.test:67
select substring_index('aaaaaaaaa1','aa',4);
--#
-- source: t/func_str.test:68
select substring_index('aaaaaaaaa1','aa',5);
--#
-- source: t/func_str.test:69
select substring_index('aaaaaaaaa1','aaa',1);
--#
-- source: t/func_str.test:70
select substring_index('aaaaaaaaa1','aaa',2);
--#
-- source: t/func_str.test:71
select substring_index('aaaaaaaaa1','aaa',3);
--#
-- source: t/func_str.test:72
select substring_index('aaaaaaaaa1','aaa',4);
--#
-- source: t/func_str.test:73
select substring_index('aaaaaaaaa1','aaaa',1);
--#
-- source: t/func_str.test:74
select substring_index('aaaaaaaaa1','aaaa',2);
--#
-- source: t/func_str.test:75
select substring_index('aaaaaaaaa1','1',1);
--#
-- source: t/func_str.test:76
select substring_index('aaaaaaaaa1','a',-1);
--#
-- source: t/func_str.test:77
select substring_index('aaaaaaaaa1','aa',-1);
--#
-- source: t/func_str.test:78
select substring_index('aaaaaaaaa1','aa',-2);
--#
-- source: t/func_str.test:79
select substring_index('aaaaaaaaa1','aa',-3);
--#
-- source: t/func_str.test:80
select substring_index('aaaaaaaaa1','aa',-4);
--#
-- source: t/func_str.test:81
select substring_index('aaaaaaaaa1','aa',-5);
--#
-- source: t/func_str.test:82
select substring_index('aaaaaaaaa1','aaa',-1);
--#
-- source: t/func_str.test:83
select substring_index('aaaaaaaaa1','aaa',-2);
--#
-- source: t/func_str.test:84
select substring_index('aaaaaaaaa1','aaa',-3);
--#
-- source: t/func_str.test:85
select substring_index('aaaaaaaaa1','aaa',-4);
--#
-- source: t/func_str.test:86
select substring_index('the king of thethe hill','the',-2);
--#
-- source: t/func_str.test:87
select substring_index('the king of the the hill','the',-2);
--#
-- source: t/func_str.test:89
select substring_index('the king of the  the hill',' the ',-1);
--#
-- source: t/func_str.test:90
select substring_index('the king of the  the hill',' the ',-2);
--#
-- source: t/func_str.test:91
select substring_index('the king of the  the hill',' ',-1);
--#
-- source: t/func_str.test:92
select substring_index('the king of the  the hill',' ',-2);
--#
-- source: t/func_str.test:93
select substring_index('the king of the  the hill',' ',-3);
--#
-- source: t/func_str.test:94
select substring_index('the king of the  the hill',' ',-4);
--#
-- source: t/func_str.test:95
select substring_index('the king of the  the hill',' ',-5);
--#
-- source: t/func_str.test:96
select substring_index('the king of the.the hill','the',-2);
--#
-- source: t/func_str.test:97
select substring_index('the king of thethethe.the hill','the',-3);
--#
-- source: t/func_str.test:98
select substring_index('the king of thethethe.the hill','the',-1);
--#
-- source: t/func_str.test:99
select substring_index('the king of the the hill','the',1);
--#
-- source: t/func_str.test:100
select substring_index('the king of the the hill','the',2);
--#
-- source: t/func_str.test:101
select substring_index('the king of the the hill','the',3);
--#
-- source: t/func_str.test:103
select concat(':',ltrim('  left  '),':',rtrim('  right  '),':');
--#
-- source: t/func_str.test:104
select concat(':',trim(leading from '  left  '),':',trim(trailing from '  right  '),':');
--#
-- source: t/func_str.test:105
select concat(':',trim(LEADING FROM ' left'),':',trim(TRAILING FROM ' right '),':');
--#
-- source: t/func_str.test:106
select concat(':',trim(' m '),':',trim(BOTH FROM ' y '),':',trim('*' FROM '*s*'),':');
--#
-- source: t/func_str.test:107
select concat(':',trim(BOTH 'ab' FROM 'ababmyabab'),':',trim(BOTH '*' FROM '***sql'),':');
--#
-- source: t/func_str.test:108
select concat(':',trim(LEADING '.*' FROM '.*my'),':',trim(TRAILING '.*' FROM 'sql.*.*'),':');
--#
-- source: t/func_str.test:109
select TRIM("foo" FROM "foo"), TRIM("foo" FROM "foook"), TRIM("foo" FROM "okfoo");
--#
-- source: t/func_str.test:111
select concat_ws(', ','monty','was here','again');
--#
-- source: t/func_str.test:112
select concat_ws(NULL,'a'),concat_ws(',',NULL,'');
--#
-- source: t/func_str.test:113
select concat_ws(',','',NULL,'a');
--#
-- source: t/func_str.test:114
SELECT CONCAT('"',CONCAT_WS('";"',repeat('a',60),repeat('b',60),repeat('c',60),repeat('d',100)), '"');
--#
-- source: t/func_str.test:117
select replace('aaaa','a','b'),replace('aaaa','aa','b'),replace('aaaa','a','bb'),replace('aaaa','','b'),replace('bbbb','a','c');
--#
-- source: t/func_str.test:118
select replace(concat(lcase(concat('THIS',' ','IS',' ','A',' ')),ucase('false'),' ','test'),'FALSE','REAL') ;
--#
-- source: t/func_str.test:121
select 'Glazgo' sounds like 'Liverpool';
--#
-- source: t/func_str.test:122
select null sounds like 'null';
--#
-- source: t/func_str.test:123
select 'null' sounds like null;
--#
-- source: t/func_str.test:124
select null sounds like null;
--#
-- source: t/func_str.test:125
select crc32("123");
--#
-- source: t/func_str.test:126
select aes_decrypt(aes_encrypt('abc','1'),'1');
--#
-- source: t/func_str.test:127
select aes_decrypt(aes_encrypt('abc','1'),1);
--#
-- source: t/func_str.test:128
select aes_encrypt(NULL,"a");
--#
-- source: t/func_str.test:129
select aes_encrypt("a",NULL);
--#
-- source: t/func_str.test:130
select aes_decrypt(NULL,"a");
--#
-- source: t/func_str.test:131
select aes_decrypt("a",NULL);
--#
-- source: t/func_str.test:132
select aes_decrypt("a","a");
--#
-- source: t/func_str.test:133
select aes_decrypt(aes_encrypt("","a"),"a");
--#
-- source: t/func_str.test:134
select repeat('monty',5),concat('*',space(5),'*');
--#
-- source: t/func_str.test:135
select reverse('abc'),reverse('abcd');
--#
-- source: t/func_str.test:136
select rpad('a',4,'1'),rpad('a',4,'12'),rpad('abcd',3,'12'), rpad(11, 10 , 22), rpad("ab", 10, 22);
--#
-- source: t/func_str.test:137
select lpad('a',4,'1'),lpad('a',4,'12'),lpad('abcd',3,'12'), lpad(11, 10 , 22);
--#
-- source: t/func_str.test:138
select rpad(741653838,17,'0'),lpad(741653838,17,'0');
--#
-- source: t/func_str.test:139
select rpad('abcd',7,'ab'),lpad('abcd',7,'ab');
--#
-- source: t/func_str.test:140
select rpad('abcd',1,'ab'),lpad('abcd',1,'ab');
--#
-- source: t/func_str.test:141
select rpad('STRING', 20, CONCAT('p','a','d') );
--#
-- source: t/func_str.test:142
select lpad('STRING', 20, CONCAT('p','a','d') );
--#
-- source: t/func_str.test:144
select LEAST(NULL,'HARRY','HARRIOT',NULL,'HAROLD'),GREATEST(NULL,'HARRY','HARRIOT',NULL,'HAROLD');
--#
-- source: t/func_str.test:145
select least(1,2,3) | greatest(16,32,8), least(5,4)*1,greatest(-1.0,1.0)*1,least(3,2,1)*1.0,greatest(1,1.1,1.0),least("10",9),greatest("A","B","0");
--#
-- source: t/func_str.test:147
select quote('\'\"\\test');
--#
-- source: t/func_str.test:148
select quote(concat('abc\'', '\\cba'));
--#
-- source: t/func_str.test:149
select quote(1/0), quote('\0\Z');
--#
-- source: t/func_str.test:150
select length(quote(concat(char(0),"test")));
--#
-- source: t/func_str.test:151
select hex(quote(concat(char(224),char(227),char(230),char(231),char(232),char(234),char(235))));
--#
-- source: t/func_str.test:152
select unhex(hex("foobar")), hex(unhex("1234567890ABCDEF")), unhex("345678"), unhex(NULL);
--#
-- source: t/func_str.test:153
select hex(unhex("1")), hex(unhex("12")), hex(unhex("123")), hex(unhex("1234")), hex(unhex("12345")), hex(unhex("123456"));
--#
-- source: t/func_str.test:159
select concat('a', quote(NULL));
--#
-- source: t/func_str.test:165
select reverse("");
--#
-- source: t/func_str.test:166
select insert("aa",100,1,"b"),insert("aa",1,3,"b"),left("aa",-1),substring("a",1,2);
--#
-- source: t/func_str.test:167
select elt(2,1),field(NULL,"a","b","c"),reverse("");
--#
-- source: t/func_str.test:168
select locate("a","b",2),locate("","a",1);
--#
-- source: t/func_str.test:169
select ltrim("a"),rtrim("a"),trim(BOTH "" from "a"),trim(BOTH " " from "a");
--#
-- source: t/func_str.test:170
select concat("1","2")|0,concat("1",".5")+0.0;
--#
-- source: t/func_str.test:171
select substring_index("www.tcx.se","",3);
--#
-- source: t/func_str.test:172
select length(repeat("a",100000000)),length(repeat("a",1000*64));
--#
-- source: t/func_str.test:173
select position("0" in "baaa" in (1)),position("0" in "1" in (1,2,3)),position("sql" in ("mysql"));
--#
-- source: t/func_str.test:175
select length(repeat("a",65500)),length(concat(repeat("a",32000),repeat("a",32000))),length(replace("aaaaa","a",concat(repeat("a",10000)))),length(insert(repeat("a",40000),1,30000,repeat("b",50000)));
--#
-- source: t/func_str.test:176
select length(repeat("a",1000000)),length(concat(repeat("a",32000),repeat("a",32000),repeat("a",32000))),length(replace("aaaaa","a",concat(repeat("a",32000)))),length(insert(repeat("a",48000),1,1000,repeat("a",48000)));
--#
-- source: t/func_str.test:182
create table t1 ( domain char(50) );
--#
-- source: t/func_str.test:183
insert into t1 VALUES ("hello.de" ), ("test.de" );
--#
-- source: t/func_str.test:184
select domain from t1 where concat('@', trim(leading '.' from concat('.', domain))) = '@hello.de';
--#
-- source: t/func_str.test:185
select domain from t1 where concat('@', trim(leading '.' from concat('.', domain))) = '@test.de';
--#
-- source: t/func_str.test:192
CREATE TABLE t1 (i int, j int);
--#
-- source: t/func_str.test:193
INSERT INTO t1 VALUES (1,1),(2,2);
--#
-- source: t/func_str.test:194
SELECT DISTINCT i, ELT(j, '345', '34') FROM t1;
--#
-- source: t/func_str.test:201
create table t1(a char(4));
--#
-- source: t/func_str.test:202
insert into t1 values ('one'),(NULL),('two'),('four');
--#
-- source: t/func_str.test:203
select a, quote(a), isnull(quote(a)), quote(a) is null, ifnull(quote(a), 'n') from t1;
--#
-- source: t/func_str.test:210
select trim(trailing 'foo' from 'foo');
--#
-- source: t/func_str.test:211
select trim(leading 'foo' from 'foo');
--#
-- source: t/func_str.test:218
select quote(ltrim(concat('    ', 'a')));
--#
-- source: t/func_str.test:219
select quote(trim(concat('    ', 'a')));
--#
-- source: t/func_str.test:222
CREATE TABLE t1 SELECT 1 UNION SELECT 2 UNION SELECT 3;
--#
-- source: t/func_str.test:223
SELECT QUOTE('A') FROM t1;
--#
-- source: t/func_str.test:232
SELECT '1' COLLATE latin1_swedish_ci = '1' COLLATE latin1_swedish_ci;
--#
-- source: t/func_str.test:233
SELECT CONCAT('1' COLLATE latin1_swedish_ci, '2' COLLATE latin1_swedish_ci);
--#
-- source: t/func_str.test:238
SELECT '1' COLLATE latin1_swedish_ci = '1' COLLATE latin1_general_ci;
--#
-- source: t/func_str.test:240
SELECT CONCAT('1' COLLATE latin1_swedish_ci, '2' COLLATE latin1_general_ci);
--#
-- source: t/func_str.test:244
SELECT '1' COLLATE latin1_swedish_ci = '1';
--#
-- source: t/func_str.test:245
SELECT CONCAT('1' COLLATE latin1_swedish_ci, '2');
--#
-- source: t/func_str.test:249
CREATE TABLE t1(
  b0 VARBINARY(10),
  c0 VARCHAR(10) COLLATE utf8mb4_bin,
  c1 VARCHAR(10) COLLATE utf8mb4_0900_ai_ci,
  c2 VARCHAR(10) COLLATE utf8mb4_0900_as_cs,
  c3 VARCHAR(10) COLLATE utf8mb3_general_ci,
  c4 VARCHAR(10) COLLATE utf16_general_ci,
  c5 VARCHAR(10) COLLATE utf32_unicode_ci,
  c6 VARCHAR(10) COLLATE ascii_general_ci,
  c7 VARCHAR(10) COLLATE latin1_swedish_ci,
  c8 VARCHAR(10) COLLATE latin2_general_ci
);
--#
-- source: t/func_str.test:267
SELECT c1 = b0 FROM t1;
--#
-- source: t/func_str.test:268
SELECT CONCAT(c1, b0) FROM t1;
--#
-- source: t/func_str.test:272
SELECT c1 = c0 FROM t1;
--#
-- source: t/func_str.test:273
SELECT CONCAT(c1, c0) FROM t1;
--#
-- source: t/func_str.test:278
SELECT c1 = c2 FROM t1;
--#
-- source: t/func_str.test:279
SELECT CONCAT(c1, c2) FROM t1;
--#
-- source: t/func_str.test:283
SELECT c1 = c3 FROM t1;
--#
-- source: t/func_str.test:284
SELECT CONCAT(c1, c3) FROM t1;
--#
-- source: t/func_str.test:286
SELECT c1 = c4 FROM t1;
--#
-- source: t/func_str.test:287
SELECT CONCAT(c1, c4) FROM t1;
--#
-- source: t/func_str.test:289
SELECT c1 = c5 FROM t1;
--#
-- source: t/func_str.test:290
SELECT CONCAT(c1, c5) FROM t1;
--#
-- source: t/func_str.test:294
SELECT c1 = c6 FROM t1;
--#
-- source: t/func_str.test:295
SELECT CONCAT(c1, c6) FROM t1;
--#
-- source: t/func_str.test:297
SELECT c1 = c7 FROM t1;
--#
-- source: t/func_str.test:298
SELECT CONCAT(c1, c7) FROM t1;
--#
-- source: t/func_str.test:300
SELECT c1 = c8 FROM t1;
--#
-- source: t/func_str.test:301
SELECT CONCAT(c1, c8) FROM t1;
--#
-- source: t/func_str.test:306
SELECT c7 = c8 FROM t1;
--#
-- source: t/func_str.test:308
SELECT CONCAT(c7, c8) FROM t1;
--#
-- source: t/func_str.test:324
select 1=_latin1'1';
--#
-- source: t/func_str.test:325
select _latin1'1'=1;
--#
-- source: t/func_str.test:326
select _latin2'1'=1;
--#
-- source: t/func_str.test:327
select 1=_latin2'1';
--#
-- source: t/func_str.test:329
select _latin1'1'=_latin2'1';
--#
-- source: t/func_str.test:330
select row('a','b','c') = row('a','b','c');
--#
-- source: t/func_str.test:331
select row('A','b','c') = row('a','b','c');
--#
-- source: t/func_str.test:332
select row('A' COLLATE latin1_bin,'b','c') = row('a','b','c');
--#
-- source: t/func_str.test:333
select row('A','b','c') = row('a' COLLATE latin1_bin,'b','c');
--#
-- source: t/func_str.test:335
select row('A' COLLATE latin1_general_ci,'b','c') = row('a' COLLATE latin1_bin,'b','c');
--#
-- source: t/func_str.test:338
select concat(_latin1'a',_latin2'a');
--#
-- source: t/func_str.test:340
select concat(_latin1'a',_latin2'a',_latin5'a');
--#
-- source: t/func_str.test:342
select concat(_latin1'a',_latin2'a',_latin5'a',_latin7'a');
--#
-- source: t/func_str.test:344
select concat_ws(_latin1'a',_latin2'a');
--#
-- source: t/func_str.test:370
SELECT c3 = CONCAT(c1, c2) FROM t1;
--#
-- source: t/func_str.test:371
SELECT GREATEST(c3, CONCAT(c1, c2)) FROM t1;
--#
-- source: t/func_str.test:373
SELECT COERCIBILITY(CONCAT(c1, c2)) FROM t1;
--#
-- source: t/func_str.test:379
SELECT CONCAT(c1, c2) = CONCAT(c1, c2) FROM t1;
--#
-- source: t/func_str.test:380
SELECT CONCAT(CONCAT(c1, c2), CONCAT(c1, c2)) FROM t1;
--#
-- source: t/func_str.test:387
select FIELD('b','A','B');
--#
-- source: t/func_str.test:388
select FIELD('B','A','B');
--#
-- source: t/func_str.test:389
select FIELD('b' COLLATE latin1_bin,'A','B');
--#
-- source: t/func_str.test:390
select FIELD('b','A' COLLATE latin1_bin,'B');
--#
-- source: t/func_str.test:391
select FIELD(_latin2'b','A','B');
--#
-- source: t/func_str.test:392
select FIELD('b',_latin2'A','B');
--#
-- source: t/func_str.test:393
select FIELD('1',_latin2'3','2',1);
--#
-- source: t/func_str.test:396
SELECT FIELD(_utf8mb4'abc', x'ff');
--#
-- source: t/func_str.test:398
select POSITION(_latin1'B' IN _latin1'abcd');
--#
-- source: t/func_str.test:399
select POSITION(_latin1'B' IN _latin1'abcd' COLLATE latin1_bin);
--#
-- source: t/func_str.test:400
select POSITION(_latin1'B' COLLATE latin1_bin IN _latin1'abcd');
--#
-- source: t/func_str.test:401
select POSITION(_latin1'B' COLLATE latin1_general_ci IN _latin1'abcd' COLLATE latin1_bin);
--#
-- source: t/func_str.test:402
select POSITION(_latin1'B' IN _latin2'abcd');
--#
-- source: t/func_str.test:404
select FIND_IN_SET(_latin1'B',_latin1'a,b,c,d');
--#
-- source: t/func_str.test:408
select FIND_IN_SET(_latin1'B',_latin1'a,b,c,d' COLLATE latin1_bin);
--#
-- source: t/func_str.test:409
select FIND_IN_SET(_latin1'B' COLLATE latin1_bin,_latin1'a,b,c,d');
--#
-- source: t/func_str.test:413
select FIND_IN_SET(_latin1'B' COLLATE latin1_general_ci,_latin1'a,b,c,d' COLLATE latin1_bin);
--#
-- source: t/func_str.test:415
select FIND_IN_SET(_latin1'B',_latin2'a,b,c,d');
--#
-- source: t/func_str.test:417
select SUBSTRING_INDEX(_latin1'abcdabcdabcd',_latin1'd',2);
--#
-- source: t/func_str.test:419
select SUBSTRING_INDEX(_latin1'abcdabcdabcd' COLLATE latin1_bin,_latin1'd',2);
--#
-- source: t/func_str.test:420
select SUBSTRING_INDEX(_latin1'abcdabcdabcd',_latin1'd' COLLATE latin1_bin,2);
--#
-- source: t/func_str.test:423
select SUBSTRING_INDEX(_latin1'abcdabcdabcd',_latin2'd',2);
--#
-- source: t/func_str.test:426
select SUBSTRING_INDEX(_latin1'abcdabcdabcd' COLLATE latin1_general_ci,_latin1'd' COLLATE latin1_bin,2);
--#
-- source: t/func_str.test:428
select _latin1'B' between _latin1'a' and _latin1'c';
--#
-- source: t/func_str.test:429
select _latin1'B' collate latin1_bin between _latin1'a' and _latin1'c';
--#
-- source: t/func_str.test:430
select _latin1'B' between _latin1'a' collate latin1_bin and _latin1'c';
--#
-- source: t/func_str.test:431
select _latin1'B' between _latin1'a' and _latin1'c' collate latin1_bin;
--#
-- source: t/func_str.test:433
select _latin2'B' between _latin1'a' and _latin1'b';
--#
-- source: t/func_str.test:435
select _latin1'B' between _latin2'a' and _latin1'b';
--#
-- source: t/func_str.test:437
select _latin1'B' between _latin1'a' and _latin2'b';
--#
-- source: t/func_str.test:439
select _latin1'B' collate latin1_general_ci between _latin1'a' collate latin1_bin and _latin1'b';
--#
-- source: t/func_str.test:441
select _latin1'B' in (_latin1'a',_latin1'b');
--#
-- source: t/func_str.test:442
select _latin1'B' collate latin1_bin in (_latin1'a',_latin1'b');
--#
-- source: t/func_str.test:443
select _latin1'B' in (_latin1'a' collate latin1_bin,_latin1'b');
--#
-- source: t/func_str.test:444
select _latin1'B' in (_latin1'a',_latin1'b' collate latin1_bin);
--#
-- source: t/func_str.test:446
select _latin2'B' in (_latin1'a',_latin1'b');
--#
-- source: t/func_str.test:448
select _latin1'B' in (_latin2'a',_latin1'b');
--#
-- source: t/func_str.test:450
select _latin1'B' in (_latin1'a',_latin2'b');
--#
-- source: t/func_str.test:452
select _latin1'B' COLLATE latin1_general_ci in (_latin1'a' COLLATE latin1_bin,_latin1'b');
--#
-- source: t/func_str.test:454
select _latin1'B' COLLATE latin1_general_ci in (_latin1'a',_latin1'b' COLLATE latin1_bin);
--#
-- source: t/func_str.test:456
select collation(bin(130)), coercibility(bin(130));
--#
-- source: t/func_str.test:457
select collation(oct(130)), coercibility(oct(130));
--#
-- source: t/func_str.test:458
select collation(conv(130,16,10)), coercibility(conv(130,16,10));
--#
-- source: t/func_str.test:459
select collation(hex(130)), coercibility(hex(130));
--#
-- source: t/func_str.test:460
select collation(char(130)), coercibility(hex(130));
--#
-- source: t/func_str.test:461
select collation(format(130,10)), coercibility(format(130,10));
--#
-- source: t/func_str.test:462
select collation(lcase(_latin2'a')), coercibility(lcase(_latin2'a'));
--#
-- source: t/func_str.test:463
select collation(ucase(_latin2'a')), coercibility(ucase(_latin2'a'));
--#
-- source: t/func_str.test:464
select collation(left(_latin2'a',1)), coercibility(left(_latin2'a',1));
--#
-- source: t/func_str.test:465
select collation(right(_latin2'a',1)), coercibility(right(_latin2'a',1));
--#
-- source: t/func_str.test:466
select collation(substring(_latin2'a',1,1)), coercibility(substring(_latin2'a',1,1));
--#
-- source: t/func_str.test:467
select collation(concat(_latin2'a',_latin2'b')), coercibility(concat(_latin2'a',_latin2'b'));
--#
-- source: t/func_str.test:468
select collation(lpad(_latin2'a',4,_latin2'b')), coercibility(lpad(_latin2'a',4,_latin2'b'));
--#
-- source: t/func_str.test:469
select collation(rpad(_latin2'a',4,_latin2'b')), coercibility(rpad(_latin2'a',4,_latin2'b'));
--#
-- source: t/func_str.test:470
select collation(concat_ws(_latin2'a',_latin2'b')), coercibility(concat_ws(_latin2'a',_latin2'b'));
--#
-- source: t/func_str.test:471
select collation(make_set(255,_latin2'a',_latin2'b',_latin2'c')), coercibility(make_set(255,_latin2'a',_latin2'b',_latin2'c'));
--#
-- source: t/func_str.test:472
select collation(export_set(255,_latin2'y',_latin2'n',_latin2' ')), coercibility(export_set(255,_latin2'y',_latin2'n',_latin2' '));
--#
-- source: t/func_str.test:473
select collation(trim(_latin2' a ')), coercibility(trim(_latin2' a '));
--#
-- source: t/func_str.test:474
select collation(ltrim(_latin2' a ')), coercibility(ltrim(_latin2' a '));
--#
-- source: t/func_str.test:475
select collation(rtrim(_latin2' a ')), coercibility(rtrim(_latin2' a '));
--#
-- source: t/func_str.test:476
select collation(trim(LEADING _latin2' ' FROM _latin2'a')), coercibility(trim(LEADING _latin2'a' FROM _latin2'a'));
--#
-- source: t/func_str.test:477
select collation(trim(TRAILING _latin2' ' FROM _latin2'a')), coercibility(trim(TRAILING _latin2'a' FROM _latin2'a'));
--#
-- source: t/func_str.test:478
select collation(trim(BOTH _latin2' ' FROM _latin2'a')), coercibility(trim(BOTH _latin2'a' FROM _latin2'a'));
--#
-- source: t/func_str.test:479
select collation(repeat(_latin2'a',10)), coercibility(repeat(_latin2'a',10));
--#
-- source: t/func_str.test:480
select collation(reverse(_latin2'ab')), coercibility(reverse(_latin2'ab'));
--#
-- source: t/func_str.test:481
select collation(quote(_latin2'ab')), coercibility(quote(_latin2'ab'));
--#
-- source: t/func_str.test:482
select collation(soundex(_latin2'ab')), coercibility(soundex(_latin2'ab'));
--#
-- source: t/func_str.test:483
select collation(substring(_latin2'ab',1)), coercibility(substring(_latin2'ab',1));
--#
-- source: t/func_str.test:484
select collation(insert(_latin2'abcd',2,3,_latin2'ef')), coercibility(insert(_latin2'abcd',2,3,_latin2'ef'));
--#
-- source: t/func_str.test:485
select collation(replace(_latin2'abcd',_latin2'b',_latin2'B')), coercibility(replace(_latin2'abcd',_latin2'b',_latin2'B'));
--#
-- source: t/func_str.test:490
create table t1 charset latin1
select
  bin(130),
  oct(130),
  conv(130,16,10),
  hex(130),
  char(130),
  format(130,10),
  left(_latin2'a',1),
  right(_latin2'a',1), 
  lcase(_latin2'a'), 
  ucase(_latin2'a'),
  substring(_latin2'a',1,1),
  concat(_latin2'a',_latin2'b'),
  lpad(_latin2'a',4,_latin2'b'),
  rpad(_latin2'a',4,_latin2'b'),
  concat_ws(_latin2'a',_latin2'b'),
  make_set(255,_latin2'a',_latin2'b',_latin2'c'),
  export_set(255,_latin2'y',_latin2'n',_latin2' '),
  trim(_latin2' a '),
  ltrim(_latin2' a '),
  rtrim(_latin2' a '),
  trim(LEADING _latin2' ' FROM _latin2' a '),
  trim(TRAILING _latin2' ' FROM _latin2' a '),
  trim(BOTH _latin2' ' FROM _latin2' a '),
  repeat(_latin2'a',10),
  reverse(_latin2'ab'),
  quote(_latin2'ab'),
  soundex(_latin2'ab'),
  substring(_latin2'ab',1),
  insert(_latin2'abcd',2,3,_latin2'ef'),
  replace(_latin2'abcd',_latin2'b',_latin2'B')
;
--#
-- source: t/func_str.test:531
select charset(a), collation(a), coercibility(a) from t1;
--#
-- source: t/func_str.test:533
select charset(null), collation(null), coercibility(null);
--#
-- source: t/func_str.test:540
INSERT INTO t2 VALUES (2,2),(3,3);
--#
-- source: t/func_str.test:541
select t1.*,t2.* from t1 left join t2 on (t1.b=t2.b)
where collation(t2.a) = _utf8mb3'binary' order by t1.a,t2.a;
--#
-- source: t/func_str.test:543
select t1.*,t2.* from t1 left join t2 on (t1.b=t2.b)
where charset(t2.a) = _utf8mb3'binary' order by t1.a,t2.a;
--#
-- source: t/func_str.test:545
select t1.*,t2.* from t1 left join t2 on (t1.b=t2.b)
where coercibility(t2.a) = 5 order by t1.a,t2.a;
--#
-- source: t/func_str.test:552
select SUBSTR('abcdefg',3,2);
--#
-- source: t/func_str.test:553
select SUBSTRING('abcdefg',3,2);
--#
-- source: t/func_str.test:554
select SUBSTR('abcdefg',-3,2) FROM DUAL;
--#
-- source: t/func_str.test:555
select SUBSTR('abcdefg',-1,5) FROM DUAL;
--#
-- source: t/func_str.test:556
select SUBSTR('abcdefg',0,0) FROM DUAL;
--#
-- source: t/func_str.test:557
select SUBSTR('abcdefg',-1,-1) FROM DUAL;
--#
-- source: t/func_str.test:558
select SUBSTR('abcdefg',1,-1) FROM DUAL;
--#
-- source: t/func_str.test:564
create table t7 (s1 char) charset latin1;
--#
-- source: t/func_str.test:566
select * from t7
where concat(s1 collate latin1_general_ci,s1 collate latin1_swedish_ci) = 'AA';
--#
-- source: t/func_str.test:568
drop table t7;
--#
-- source: t/func_str.test:570
select substring_index("1abcd;2abcd;3abcd;4abcd", ';', 2),substring_index("1abcd;2abcd;3abcd;4abcd", ';', -2);
--#
-- source: t/func_str.test:572
explain select soundex('');
--#
-- source: t/func_str.test:573
explain select 'mood' sounds like 'mud';
--#
-- source: t/func_str.test:574
explain select aes_decrypt(aes_encrypt('abc','1'),'1');
--#
-- source: t/func_str.test:575
explain select concat('*',space(5),'*');
--#
-- source: t/func_str.test:576
explain select reverse('abc');
--#
-- source: t/func_str.test:577
explain select rpad('a',4,'1');
--#
-- source: t/func_str.test:578
explain select lpad('a',4,'1');
--#
-- source: t/func_str.test:579
explain select concat_ws(',','',NULL,'a');
--#
-- source: t/func_str.test:580
explain select make_set(255,_latin2'a', _latin2'b', _latin2'c');
--#
-- source: t/func_str.test:581
explain select elt(2,1);
--#
-- source: t/func_str.test:582
explain select locate("a","b",2);
--#
-- source: t/func_str.test:583
explain select format(130,10);
--#
-- source: t/func_str.test:584
explain select char(0);
--#
-- source: t/func_str.test:585
explain select conv(130,16,10);
--#
-- source: t/func_str.test:586
explain select hex(130);
--#
-- source: t/func_str.test:588
explain select export_set(255,_latin2'y', _latin2'n', _latin2' ');
--#
-- source: t/func_str.test:589
explain select FIELD('b' COLLATE latin1_bin,'A','B');
--#
-- source: t/func_str.test:590
explain select FIND_IN_SET(_latin1'B', _latin1'a,b,c,d');
--#
-- source: t/func_str.test:591
explain select collation(conv(130,16,10));
--#
-- source: t/func_str.test:592
explain select coercibility(conv(130,16,10));
--#
-- source: t/func_str.test:593
explain select length('\n\t\r\b\0\_\%\\');
--#
-- source: t/func_str.test:594
explain select bit_length('\n\t\r\b\0\_\%\\');
--#
-- source: t/func_str.test:596
explain select concat('monty',' was here ','again');
--#
-- source: t/func_str.test:597
explain select length('hello');
--#
-- source: t/func_str.test:598
explain select char(ascii('h'));
--#
-- source: t/func_str.test:599
explain select ord('h');
--#
-- source: t/func_str.test:600
explain select quote(1/0);
--#
-- source: t/func_str.test:601
explain select crc32("123");
--#
-- source: t/func_str.test:602
explain select replace('aaaa','a','b');
--#
-- source: t/func_str.test:603
explain select insert('txs',2,1,'hi');
--#
-- source: t/func_str.test:604
explain select left(_latin2'a',1);
--#
-- source: t/func_str.test:605
explain select right(_latin2'a',1);
--#
-- source: t/func_str.test:606
explain select lcase(_latin2'a');
--#
-- source: t/func_str.test:607
explain select ucase(_latin2'a');
--#
-- source: t/func_str.test:608
explain select SUBSTR('abcdefg',3,2);
--#
-- source: t/func_str.test:609
explain select substring_index("1abcd;2abcd;3abcd;4abcd", ';', 2);
--#
-- source: t/func_str.test:610
explain select trim(_latin2' a ');
--#
-- source: t/func_str.test:611
explain select ltrim(_latin2' a ');
--#
-- source: t/func_str.test:612
explain select rtrim(_latin2' a ');
--#
-- source: t/func_str.test:618
SELECT lpad(12345, 5, "#");
--#
-- source: t/func_str.test:624
SELECT conv(71, 10, 36), conv('1Z', 36, 10);
--#
-- source: t/func_str.test:625
SELECT conv(71, 10, 37), conv('1Z', 37, 10), conv(0,1,10),conv(0,0,10), conv(0,-1,10);
--#
-- source: t/func_str.test:631
create table t1 (id int(1), str varchar(10)) DEFAULT CHARSET=utf8mb3;
--#
-- source: t/func_str.test:632
insert into t1 values (1,'aaaaaaaaaa'), (2,'bbbbbbbbbb');
--#
-- source: t/func_str.test:633
create table t2 (id int(1), str varchar(10)) DEFAULT CHARSET=utf8mb3;
--#
-- source: t/func_str.test:634
insert into t2 values (1,'cccccccccc'), (2,'dddddddddd');
--#
-- source: t/func_str.test:635
select substring(concat(t1.str, t2.str), 1, 15) "name" from t1, t2 
where t2.id=t1.id order by name;
--#
-- source: t/func_str.test:643
create table t1 (c1 INT, c2 INT UNSIGNED);
--#
-- source: t/func_str.test:644
insert ignore into t1 values ('21474836461','21474836461');
--#
-- source: t/func_str.test:645
insert ignore into t1 values ('-21474836461','-21474836461');
--#
-- source: t/func_str.test:654
select left(1234, 3) + 0;
--#
-- source: t/func_str.test:659
create table t1 (a int not null primary key, b varchar(40), c datetime);
--#
-- source: t/func_str.test:660
insert into t1 (a,b,c) values (1,'Tom','2004-12-10 12:13:14'),(2,'ball games','2004-12-10 12:13:14'), (3,'Basil','2004-12-10 12:13:14'), (4,'Dean','2004-12-10 12:13:14'),(5,'Ellis','2004-12-10 12:13:14'), (6,'Serg','2004-12-10 12:13:14'), (7,'Sergei','2004-12-10 12:13:14'),(8,'Georg','2004-12-10 12:13:14'),(9,'Salle','2004-12-10 12:13:14'),(10,'Sinisa','2004-12-10 12:13:14');
--#
-- source: t/func_str.test:661
select count(*) as total, left(c,10) as reg from t1 group by reg order by reg desc limit 0,12;
--#
-- source: t/func_str.test:669
select trim(null from 'kate') as "must_be_null";
--#
-- source: t/func_str.test:670
select trim('xyz' from null) as "must_be_null";
--#
-- source: t/func_str.test:671
select trim(leading NULL from 'kate') as "must_be_null";
--#
-- source: t/func_str.test:672
select trim(trailing NULL from 'xyz') as "must_be_null";
--#
-- source: t/func_str.test:677
SELECT CHAR(NULL,121,83,81,'76') as my_column;
--#
-- source: t/func_str.test:678
SELECT CHAR_LENGTH(CHAR(NULL,121,83,81,'76')) as my_column;
--#
-- source: t/func_str.test:683
CREATE TABLE t1 (id int PRIMARY KEY, str char(255) NOT NULL) charset latin1;
--#
-- source: t/func_str.test:684
CREATE TABLE t2 (id int NOT NULL UNIQUE);
--#
-- source: t/func_str.test:686
INSERT INTO t1 VALUES (1, aes_encrypt('foo', 'bar'));
--#
-- source: t/func_str.test:687
INSERT INTO t1 VALUES (2, 'not valid');
--#
-- source: t/func_str.test:689
SELECT t1.id, aes_decrypt(str, 'bar') FROM t1, t2 WHERE t1.id = t2.id;
--#
-- source: t/func_str.test:690
SELECT t1.id, aes_decrypt(str, 'bar') FROM t1, t2 WHERE t1.id = t2.id
 ORDER BY t1.id;
--#
-- source: t/func_str.test:698
select field(0,NULL,1,0), field("",NULL,"bar",""), field(0.0,NULL,1.0,0.0);
--#
-- source: t/func_str.test:699
select field(NULL,1,2,NULL), field(NULL,1,2,0);
--#
-- source: t/func_str.test:705
CREATE TABLE t1 (str varchar(20) PRIMARY KEY);
--#
-- source: t/func_str.test:706
CREATE TABLE t2 (num int primary key);
--#
-- source: t/func_str.test:707
INSERT INTO t1 VALUES ('notnumber');
--#
-- source: t/func_str.test:708
INSERT INTO t2 VALUES (0), (1);
--#
-- source: t/func_str.test:710
SELECT * FROM t1, t2 WHERE num=str;
--#
-- source: t/func_str.test:711
SELECT * FROM t1, t2 WHERE num=substring(str from 1 for 6);
--#
-- source: t/func_str.test:719
CREATE TABLE t1(
  id int(11) NOT NULL auto_increment,
  pc int(11) NOT NULL default '0',
  title varchar(20) default NULL,
  PRIMARY KEY (id)
);
--#
-- source: t/func_str.test:726
INSERT INTO t1 VALUES
  (1, 0, 'Main'),
  (2, 1, 'Toys'),
  (3, 1, 'Games');
--#
-- source: t/func_str.test:731
SELECT t1.id, CONCAT_WS('->', t3.title, t2.title, t1.title) as col1
  FROM t1 LEFT JOIN t1 AS t2 ON t1.pc=t2.id
          LEFT JOIN t1 AS t3 ON t2.pc=t3.id;
--#
-- source: t/func_str.test:734
SELECT t1.id, CONCAT_WS('->', t3.title, t2.title, t1.title) as col1
  FROM t1 LEFT JOIN t1 AS t2 ON t1.pc=t2.id
          LEFT JOIN t1 AS t3 ON t2.pc=t3.id
    WHERE CONCAT_WS('->', t3.title, t2.title, t1.title) LIKE '%Toys%';
--#
-- source: t/func_str.test:742
CREATE TABLE t1(
  trackid     int(10) unsigned NOT NULL auto_increment,
  trackname   varchar(100) NOT NULL default '',
  PRIMARY KEY (trackid)
);
--#
-- source: t/func_str.test:748
CREATE TABLE t2(
  artistid    int(10) unsigned NOT NULL auto_increment,
  artistname  varchar(100) NOT NULL default '',
  PRIMARY KEY (artistid)
);
--#
-- source: t/func_str.test:754
CREATE TABLE t3(
  trackid     int(10) unsigned NOT NULL,
  artistid    int(10) unsigned NOT NULL,
  PRIMARY KEY (trackid,artistid)
);
--#
-- source: t/func_str.test:760
INSERT INTO t1 VALUES (1, 'April In Paris'), (2, 'Autumn In New York');
--#
-- source: t/func_str.test:761
INSERT INTO t2 VALUES (1, 'Vernon Duke');
--#
-- source: t/func_str.test:762
INSERT INTO t3 VALUES (1,1);
--#
-- source: t/func_str.test:764
SELECT CONCAT_WS(' ', trackname, artistname) trackname, artistname
  FROM t1 LEFT JOIN t3 ON t1.trackid=t3.trackid
          LEFT JOIN t2 ON t2.artistid=t3.artistid
    WHERE CONCAT_WS(' ', trackname, artistname) LIKE '%In%';
--#
-- source: t/func_str.test:774
create table t1 (b varchar(5));
--#
-- source: t/func_str.test:775
insert t1 values ('ab'), ('abc'), ('abcd'), ('abcde');
--#
-- source: t/func_str.test:776
select *,substring(b,1),substring(b,-1),substring(b,-2),substring(b,-3),substring(b,-4),substring(b,-5) from t1;
--#
-- source: t/func_str.test:777
select * from (select *,substring(b,1),substring(b,-1),substring(b,-2),substring(b,-3),substring(b,-4),substring(b,-5) from t1) t;
--#
-- source: t/func_str.test:783
select hex(29223372036854775809) as hex_signed,
       hex(cast(29223372036854775809 as unsigned)) as hex_unsigned;
--#
-- source: t/func_str.test:785
select conv(29223372036854775809, -10, 16) as conv_signed,
       conv(29223372036854775809, 10, 16) as conv_unsigned;
--#
-- source: t/func_str.test:788
select hex(-29223372036854775809) as hex_signed,
       hex(cast(-29223372036854775809 as unsigned)) as hex_unsigned;
--#
-- source: t/func_str.test:790
select conv(-29223372036854775809, -10, 16) as conv_signed,
       conv(-29223372036854775809, 10, 16) as conv_unsigned;
--#
-- source: t/func_str.test:797
insert into t1 values (1000000000),(1);
--#
-- source: t/func_str.test:799
select lpad(i, 7, ' ') as t from t1;
--#
-- source: t/func_str.test:800
select rpad(i, 7, ' ') as t from t1;
--#
-- source: t/func_str.test:808
select load_file("lkjlkj");
--#
-- source: t/func_str.test:809
select ifnull(load_file("lkjlkj"),"it is null");
--#
-- source: t/func_str.test:815
CREATE TABLE t1 (a varchar(10));
--#
-- source: t/func_str.test:816
INSERT INTO t1 VALUES ('abc'), ('xyz');
--#
-- source: t/func_str.test:818
SELECT a, CONCAT(a,' ',a) AS c FROM t1
  HAVING LEFT(c,LENGTH(c)-INSTR(REVERSE(c)," ")) = a;
--#
-- source: t/func_str.test:821
SELECT a, CONCAT(a,' ',a) AS c FROM t1
  HAVING LEFT(CONCAT(a,' ',a),
              LENGTH(CONCAT(a,' ',a))-
                     INSTR(REVERSE(CONCAT(a,' ',a))," ")) = a;
--#
-- source: t/func_str.test:832
CREATE TABLE t1 (s varchar(10));
--#
-- source: t/func_str.test:833
INSERT INTO t1 VALUES ('yadda'), ('yaddy');
--#
-- source: t/func_str.test:835
EXPLAIN SELECT s FROM t1 WHERE TRIM(s) > 'ab';
--#
-- source: t/func_str.test:836
EXPLAIN SELECT s FROM t1 WHERE TRIM('y' FROM s) > 'ab';
--#
-- source: t/func_str.test:837
EXPLAIN SELECT s FROM t1 WHERE TRIM(LEADING 'y' FROM s) > 'ab';
--#
-- source: t/func_str.test:838
EXPLAIN SELECT s FROM t1 WHERE TRIM(TRAILING 'y' FROM s) > 'ab';
--#
-- source: t/func_str.test:839
EXPLAIN SELECT s FROM t1 WHERE TRIM(BOTH 'y' FROM s) > 'ab';
--#
-- source: t/func_str.test:845
create table t1 (d decimal default null);
--#
-- source: t/func_str.test:847
select format(d, 2) from t1;
--#
-- source: t/func_str.test:853
create table t1 (c varchar(40));
--#
-- source: t/func_str.test:854
insert into t1 values ('y,abc'),('y,abc');
--#
-- source: t/func_str.test:855
select c, substring_index(lcase(c), @q:=',', -1) as res from t1;
--#
-- source: t/func_str.test:861
select cast(rtrim('  20.06 ') as decimal(19,2));
--#
-- source: t/func_str.test:862
select cast(ltrim('  20.06 ') as decimal(19,2));
--#
-- source: t/func_str.test:863
select cast(rtrim(ltrim('  20.06 ')) as decimal(19,2));
--#
-- source: t/func_str.test:868
select conv("18383815659218730760",10,10) + 0;
--#
-- source: t/func_str.test:869
select "18383815659218730760" + 0;
--#
-- source: t/func_str.test:875
CREATE TABLE t1 (code varchar(10)) charset utf8mb4;
--#
-- source: t/func_str.test:876
INSERT INTO t1 VALUES ('a12'), ('A12'), ('a13');
--#
-- source: t/func_str.test:878
SELECT ASCII(code), code FROM t1 WHERE code='A12';
--#
-- source: t/func_str.test:879
SELECT ASCII(code), code FROM t1 WHERE code='A12' AND ASCII(code)=65;
--#
-- source: t/func_str.test:884
SELECT LENGTH(code), code FROM t1 WHERE code='A12';
--#
-- source: t/func_str.test:885
SELECT LENGTH(code), code FROM t1 WHERE code='A12' AND LENGTH(code)=5;
--#
-- source: t/func_str.test:888
CREATE TABLE t2 (id varchar(10) PRIMARY KEY) charset utf8mb4;
--#
-- source: t/func_str.test:889
INSERT INTO t2 VALUES ('a11'), ('a12'), ('a13'), ('a14');
--#
-- source: t/func_str.test:891
SELECT * FROM t1 INNER JOIN t2 ON t1.code=t2.id 
  WHERE t2.id='a12' AND (LENGTH(code)=5 OR code < 'a00');
--#
-- source: t/func_str.test:893
EXPLAIN 
SELECT * FROM t1 INNER JOIN t2 ON code=id 
  WHERE id='a12' AND (LENGTH(code)=5 OR code < 'a00');
--#
-- source: t/func_str.test:903
select format(NULL, NULL);
--#
-- source: t/func_str.test:904
select format(pi(), NULL);
--#
-- source: t/func_str.test:905
select format(NULL, 2);
--#
-- source: t/func_str.test:927
select format(pi(), (1+1));
--#
-- source: t/func_str.test:928
select format(pi(), (select 3 from dual));
--#
-- source: t/func_str.test:942
select locate('he','hello',-2);
--#
-- source: t/func_str.test:943
select locate('lo','hello',-4294967295);
--#
-- source: t/func_str.test:944
select locate('lo','hello',4294967295);
--#
-- source: t/func_str.test:945
select locate('lo','hello',-4294967296);
--#
-- source: t/func_str.test:946
select locate('lo','hello',4294967296);
--#
-- source: t/func_str.test:947
select locate('lo','hello',-4294967297);
--#
-- source: t/func_str.test:948
select locate('lo','hello',4294967297);
--#
-- source: t/func_str.test:949
select locate('lo','hello',-18446744073709551615);
--#
-- source: t/func_str.test:950
select locate('lo','hello',18446744073709551615);
--#
-- source: t/func_str.test:951
select locate('lo','hello',-18446744073709551616);
--#
-- source: t/func_str.test:952
select locate('lo','hello',18446744073709551616);
--#
-- source: t/func_str.test:953
select locate('lo','hello',-18446744073709551617);
--#
-- source: t/func_str.test:954
select locate('lo','hello',18446744073709551617);
--#
-- source: t/func_str.test:956
select left('hello', 10);
--#
-- source: t/func_str.test:957
select left('hello', 0);
--#
-- source: t/func_str.test:958
select left('hello', -1);
--#
-- source: t/func_str.test:959
select left('hello', -4294967295);
--#
-- source: t/func_str.test:960
select left('hello', 4294967295);
--#
-- source: t/func_str.test:961
select left('hello', -4294967296);
--#
-- source: t/func_str.test:962
select left('hello', 4294967296);
--#
-- source: t/func_str.test:963
select left('hello', -4294967297);
--#
-- source: t/func_str.test:964
select left('hello', 4294967297);
--#
-- source: t/func_str.test:965
select left('hello', -18446744073709551615);
--#
-- source: t/func_str.test:966
select left('hello', 18446744073709551615);
--#
-- source: t/func_str.test:967
select left('hello', -18446744073709551616);
--#
-- source: t/func_str.test:968
select left('hello', 18446744073709551616);
--#
-- source: t/func_str.test:969
select left('hello', -18446744073709551617);
--#
-- source: t/func_str.test:970
select left('hello', 18446744073709551617);
--#
-- source: t/func_str.test:972
select right('hello', 10);
--#
-- source: t/func_str.test:973
select right('hello', 0);
--#
-- source: t/func_str.test:974
select right('hello', -1);
--#
-- source: t/func_str.test:975
select right('hello', -4294967295);
--#
-- source: t/func_str.test:976
select right('hello', 4294967295);
--#
-- source: t/func_str.test:977
select right('hello', -4294967296);
--#
-- source: t/func_str.test:978
select right('hello', 4294967296);
--#
-- source: t/func_str.test:979
select right('hello', -4294967297);
--#
-- source: t/func_str.test:980
select right('hello', 4294967297);
--#
-- source: t/func_str.test:981
select right('hello', -18446744073709551615);
--#
-- source: t/func_str.test:982
select right('hello', 18446744073709551615);
--#
-- source: t/func_str.test:983
select right('hello', -18446744073709551616);
--#
-- source: t/func_str.test:984
select right('hello', 18446744073709551616);
--#
-- source: t/func_str.test:985
select right('hello', -18446744073709551617);
--#
-- source: t/func_str.test:986
select right('hello', 18446744073709551617);
--#
-- source: t/func_str.test:988
select substring('hello', 2, -1);
--#
-- source: t/func_str.test:990
select substring('hello', -1, 1);
--#
-- source: t/func_str.test:991
select substring('hello', -2, 1);
--#
-- source: t/func_str.test:992
select substring('hello', -4294967295, 1);
--#
-- source: t/func_str.test:993
select substring('hello', 4294967295, 1);
--#
-- source: t/func_str.test:994
select substring('hello', -4294967296, 1);
--#
-- source: t/func_str.test:995
select substring('hello', 4294967296, 1);
--#
-- source: t/func_str.test:996
select substring('hello', -4294967297, 1);
--#
-- source: t/func_str.test:997
select substring('hello', 4294967297, 1);
--#
-- source: t/func_str.test:998
select substring('hello', -18446744073709551615, 1);
--#
-- source: t/func_str.test:999
select substring('hello', 18446744073709551615, 1);
--#
-- source: t/func_str.test:1000
select substring('hello', -18446744073709551616, 1);
--#
-- source: t/func_str.test:1001
select substring('hello', 18446744073709551616, 1);
--#
-- source: t/func_str.test:1002
select substring('hello', -18446744073709551617, 1);
--#
-- source: t/func_str.test:1003
select substring('hello', 18446744073709551617, 1);
--#
-- source: t/func_str.test:1004
select substring('hello', 1, -1);
--#
-- source: t/func_str.test:1005
select substring('hello', 1, -4294967295);
--#
-- source: t/func_str.test:1006
select substring('hello', 1, 4294967295);
--#
-- source: t/func_str.test:1007
select substring('hello', 1, -4294967296);
--#
-- source: t/func_str.test:1008
select substring('hello', 1, 4294967296);
--#
-- source: t/func_str.test:1009
select substring('hello', 1, -4294967297);
--#
-- source: t/func_str.test:1010
select substring('hello', 1, 4294967297);
--#
-- source: t/func_str.test:1011
select substring('hello', 1, -18446744073709551615);
--#
-- source: t/func_str.test:1012
select substring('hello', 1, 18446744073709551615);
--#
-- source: t/func_str.test:1013
select substring('hello', 1, -18446744073709551616);
--#
-- source: t/func_str.test:1014
select substring('hello', 1, 18446744073709551616);
--#
-- source: t/func_str.test:1015
select substring('hello', 1, -18446744073709551617);
--#
-- source: t/func_str.test:1016
select substring('hello', 1, 18446744073709551617);
--#
-- source: t/func_str.test:1017
select substring('hello', -1, -1);
--#
-- source: t/func_str.test:1018
select substring('hello', -4294967295, -4294967295);
--#
-- source: t/func_str.test:1019
select substring('hello', 4294967295, 4294967295);
--#
-- source: t/func_str.test:1020
select substring('hello', -4294967296, -4294967296);
--#
-- source: t/func_str.test:1021
select substring('hello', 4294967296, 4294967296);
--#
-- source: t/func_str.test:1022
select substring('hello', -4294967297, -4294967297);
--#
-- source: t/func_str.test:1023
select substring('hello', 4294967297, 4294967297);
--#
-- source: t/func_str.test:1024
select substring('hello', -18446744073709551615, -18446744073709551615);
--#
-- source: t/func_str.test:1025
select substring('hello', 18446744073709551615, 18446744073709551615);
--#
-- source: t/func_str.test:1026
select substring('hello', -18446744073709551616, -18446744073709551616);
--#
-- source: t/func_str.test:1027
select substring('hello', 18446744073709551616, 18446744073709551616);
--#
-- source: t/func_str.test:1028
select substring('hello', -18446744073709551617, -18446744073709551617);
--#
-- source: t/func_str.test:1029
select substring('hello', 18446744073709551617, 18446744073709551617);
--#
-- source: t/func_str.test:1031
select insert('hello', -1, 1, 'hi');
--#
-- source: t/func_str.test:1032
select insert('hello', -4294967295, 1, 'hi');
--#
-- source: t/func_str.test:1033
select insert('hello', 4294967295, 1, 'hi');
--#
-- source: t/func_str.test:1034
select insert('hello', -4294967296, 1, 'hi');
--#
-- source: t/func_str.test:1035
select insert('hello', 4294967296, 1, 'hi');
--#
-- source: t/func_str.test:1036
select insert('hello', -4294967297, 1, 'hi');
--#
-- source: t/func_str.test:1037
select insert('hello', 4294967297, 1, 'hi');
--#
-- source: t/func_str.test:1038
select insert('hello', -18446744073709551615, 1, 'hi');
--#
-- source: t/func_str.test:1039
select insert('hello', 18446744073709551615, 1, 'hi');
--#
-- source: t/func_str.test:1040
select insert('hello', -18446744073709551616, 1, 'hi');
--#
-- source: t/func_str.test:1041
select insert('hello', 18446744073709551616, 1, 'hi');
--#
-- source: t/func_str.test:1042
select insert('hello', -18446744073709551617, 1, 'hi');
--#
-- source: t/func_str.test:1043
select insert('hello', 18446744073709551617, 1, 'hi');
--#
-- source: t/func_str.test:1044
select insert('hello', 1, -1, 'hi');
--#
-- source: t/func_str.test:1045
select insert('hello', 1, -4294967295, 'hi');
--#
-- source: t/func_str.test:1046
select insert('hello', 1, 4294967295, 'hi');
--#
-- source: t/func_str.test:1047
select insert('hello', 1, -4294967296, 'hi');
--#
-- source: t/func_str.test:1048
select insert('hello', 1, 4294967296, 'hi');
--#
-- source: t/func_str.test:1049
select insert('hello', 1, -4294967297, 'hi');
--#
-- source: t/func_str.test:1050
select insert('hello', 1, 4294967297, 'hi');
--#
-- source: t/func_str.test:1051
select insert('hello', 1, -18446744073709551615, 'hi');
--#
-- source: t/func_str.test:1052
select insert('hello', 1, 18446744073709551615, 'hi');
--#
-- source: t/func_str.test:1053
select insert('hello', 1, -18446744073709551616, 'hi');
--#
-- source: t/func_str.test:1054
select insert('hello', 1, 18446744073709551616, 'hi');
--#
-- source: t/func_str.test:1055
select insert('hello', 1, -18446744073709551617, 'hi');
--#
-- source: t/func_str.test:1056
select insert('hello', 1, 18446744073709551617, 'hi');
--#
-- source: t/func_str.test:1057
select insert('hello', -1, -1, 'hi');
--#
-- source: t/func_str.test:1058
select insert('hello', -4294967295, -4294967295, 'hi');
--#
-- source: t/func_str.test:1059
select insert('hello', 4294967295, 4294967295, 'hi');
--#
-- source: t/func_str.test:1060
select insert('hello', -4294967296, -4294967296, 'hi');
--#
-- source: t/func_str.test:1061
select insert('hello', 4294967296, 4294967296, 'hi');
--#
-- source: t/func_str.test:1062
select insert('hello', -4294967297, -4294967297, 'hi');
--#
-- source: t/func_str.test:1063
select insert('hello', 4294967297, 4294967297, 'hi');
--#
-- source: t/func_str.test:1064
select insert('hello', -18446744073709551615, -18446744073709551615, 'hi');
--#
-- source: t/func_str.test:1065
select insert('hello', 18446744073709551615, 18446744073709551615, 'hi');
--#
-- source: t/func_str.test:1066
select insert('hello', -18446744073709551616, -18446744073709551616, 'hi');
--#
-- source: t/func_str.test:1067
select insert('hello', 18446744073709551616, 18446744073709551616, 'hi');
--#
-- source: t/func_str.test:1068
select insert('hello', -18446744073709551617, -18446744073709551617, 'hi');
--#
-- source: t/func_str.test:1069
select insert('hello', 18446744073709551617, 18446744073709551617, 'hi');
--#
-- source: t/func_str.test:1071
select repeat('hello', -1);
--#
-- source: t/func_str.test:1072
select repeat('hello', -4294967295);
--#
-- source: t/func_str.test:1073
select repeat('hello', 4294967295);
--#
-- source: t/func_str.test:1074
select repeat('hello', -4294967296);
--#
-- source: t/func_str.test:1075
select repeat('hello', 4294967296);
--#
-- source: t/func_str.test:1076
select repeat('hello', -4294967297);
--#
-- source: t/func_str.test:1077
select repeat('hello', 4294967297);
--#
-- source: t/func_str.test:1078
select repeat('hello', -18446744073709551615);
--#
-- source: t/func_str.test:1079
select repeat('hello', 18446744073709551615);
--#
-- source: t/func_str.test:1080
select repeat('hello', -18446744073709551616);
--#
-- source: t/func_str.test:1081
select repeat('hello', 18446744073709551616);
--#
-- source: t/func_str.test:1082
select repeat('hello', -18446744073709551617);
--#
-- source: t/func_str.test:1083
select repeat('hello', 18446744073709551617);
--#
-- source: t/func_str.test:1085
select space(-1);
--#
-- source: t/func_str.test:1086
select space(-4294967295);
--#
-- source: t/func_str.test:1087
select space(4294967295);
--#
-- source: t/func_str.test:1088
select space(-4294967296);
--#
-- source: t/func_str.test:1089
select space(4294967296);
--#
-- source: t/func_str.test:1090
select space(-4294967297);
--#
-- source: t/func_str.test:1091
select space(4294967297);
--#
-- source: t/func_str.test:1092
select space(-18446744073709551615);
--#
-- source: t/func_str.test:1093
select space(18446744073709551615);
--#
-- source: t/func_str.test:1094
select space(-18446744073709551616);
--#
-- source: t/func_str.test:1095
select space(18446744073709551616);
--#
-- source: t/func_str.test:1096
select space(-18446744073709551617);
--#
-- source: t/func_str.test:1097
select space(18446744073709551617);
--#
-- source: t/func_str.test:1099
select rpad('hello', -1, '1');
--#
-- source: t/func_str.test:1100
select rpad('hello', -4294967295, '1');
--#
-- source: t/func_str.test:1101
select rpad('hello', 4294967295, '1');
--#
-- source: t/func_str.test:1102
select rpad('hello', -4294967296, '1');
--#
-- source: t/func_str.test:1103
select rpad('hello', 4294967296, '1');
--#
-- source: t/func_str.test:1104
select rpad('hello', -4294967297, '1');
--#
-- source: t/func_str.test:1105
select rpad('hello', 4294967297, '1');
--#
-- source: t/func_str.test:1106
select rpad('hello', -18446744073709551615, '1');
--#
-- source: t/func_str.test:1107
select rpad('hello', 18446744073709551615, '1');
--#
-- source: t/func_str.test:1108
select rpad('hello', -18446744073709551616, '1');
--#
-- source: t/func_str.test:1109
select rpad('hello', 18446744073709551616, '1');
--#
-- source: t/func_str.test:1110
select rpad('hello', -18446744073709551617, '1');
--#
-- source: t/func_str.test:1111
select rpad('hello', 18446744073709551617, '1');
--#
-- source: t/func_str.test:1113
select lpad('hello', -1, '1');
--#
-- source: t/func_str.test:1114
select lpad('hello', -4294967295, '1');
--#
-- source: t/func_str.test:1115
select lpad('hello', 4294967295, '1');
--#
-- source: t/func_str.test:1116
select lpad('hello', -4294967296, '1');
--#
-- source: t/func_str.test:1117
select lpad('hello', 4294967296, '1');
--#
-- source: t/func_str.test:1118
select lpad('hello', -4294967297, '1');
--#
-- source: t/func_str.test:1119
select lpad('hello', 4294967297, '1');
--#
-- source: t/func_str.test:1120
select lpad('hello', -18446744073709551615, '1');
--#
-- source: t/func_str.test:1121
select lpad('hello', 18446744073709551615, '1');
--#
-- source: t/func_str.test:1122
select lpad('hello', -18446744073709551616, '1');
--#
-- source: t/func_str.test:1123
select lpad('hello', 18446744073709551616, '1');
--#
-- source: t/func_str.test:1124
select lpad('hello', -18446744073709551617, '1');
--#
-- source: t/func_str.test:1125
select lpad('hello', 18446744073709551617, '1');
--#
-- source: t/func_str.test:1144
select substring('abc', cast(2 as unsigned int));
--#
-- source: t/func_str.test:1145
select repeat('a', cast(2 as unsigned int));
--#
-- source: t/func_str.test:1146
select rpad('abc', cast(5 as unsigned integer), 'x');
--#
-- source: t/func_str.test:1147
select lpad('abc', cast(5 as unsigned integer), 'x');
--#
-- source: t/func_str.test:1152
create table t1(f1 longtext);
--#
-- source: t/func_str.test:1153
insert into t1 values ("123"),("456");
--#
-- source: t/func_str.test:1154
select substring(f1,1,1) from t1 group by 1;
--#
-- source: t/func_str.test:1155
create table t2(f1 varchar(3));
--#
-- source: t/func_str.test:1157
select substring(f1,4,1), substring(f1,-4,1) from t2;
--#
-- source: t/func_str.test:1168
CREATE TABLE `t1` (
  `id` varchar(20) NOT NULL,
  `tire` tinyint(3) unsigned NOT NULL,
  PRIMARY KEY (`id`)
);
--#
-- source: t/func_str.test:1174
INSERT INTO `t1` (`id`, `tire`) VALUES ('A', 0), ('B', 1),('C', 2);
--#
-- source: t/func_str.test:1176
SELECT REPEAT( '#', tire ) AS A,
       REPEAT( '#', tire % 999 ) AS B, tire FROM `t1`;
--#
-- source: t/func_str.test:1179
SELECT REPEAT('0', CAST(0 AS UNSIGNED));
--#
-- source: t/func_str.test:1180
SELECT REPEAT('0', -2);
--#
-- source: t/func_str.test:1181
SELECT REPEAT('0', 2);
--#
-- source: t/func_str.test:1188
SELECT UNHEX('G');
--#
-- source: t/func_str.test:1189
SELECT UNHEX('G') IS NULL;
--#
-- source: t/func_str.test:1204
select unhex('5078-04-25');
--#
-- source: t/func_str.test:1209
SELECT INSERT('abc', 3, 3, '1234');
--#
-- source: t/func_str.test:1210
SELECT INSERT('abc', 4, 3, '1234');
--#
-- source: t/func_str.test:1211
SELECT INSERT('abc', 5, 3, '1234');
--#
-- source: t/func_str.test:1212
SELECT INSERT('abc', 6, 3, '1234');
--#
-- source: t/func_str.test:1218
CREATE VIEW v1 AS SELECT CRC32(a) AS C FROM t1;
--#
-- source: t/func_str.test:1222
SELECT CRC32(a), COUNT(*) FROM t1 GROUP BY 1;
--#
-- source: t/func_str.test:1223
SELECT CRC32(a), COUNT(*) FROM t1 GROUP BY 1 ORDER BY 1;
--#
-- source: t/func_str.test:1225
SELECT * FROM (SELECT CRC32(a) FROM t1) t2;
--#
-- source: t/func_str.test:1226
CREATE TABLE t2 SELECT CRC32(a) FROM t1;
--#
-- source: t/func_str.test:1231
SELECT * FROM (SELECT * FROM v1) x;
--#
-- source: t/func_str.test:1240
SELECT LOCATE('foo', NULL) FROM DUAL;
--#
-- source: t/func_str.test:1241
SELECT LOCATE(NULL, 'o') FROM DUAL;
--#
-- source: t/func_str.test:1242
SELECT LOCATE(NULL, NULL) FROM DUAL;
--#
-- source: t/func_str.test:1243
SELECT LOCATE('foo', NULL) IS NULL FROM DUAL;
--#
-- source: t/func_str.test:1244
SELECT LOCATE(NULL, 'o') IS NULL FROM DUAL;
--#
-- source: t/func_str.test:1245
SELECT LOCATE(NULL, NULL) IS NULL FROM DUAL;
--#
-- source: t/func_str.test:1246
SELECT ISNULL(LOCATE('foo', NULL)) FROM DUAL;
--#
-- source: t/func_str.test:1247
SELECT ISNULL(LOCATE(NULL, 'o')) FROM DUAL;
--#
-- source: t/func_str.test:1248
SELECT ISNULL(LOCATE(NULL, NULL)) FROM DUAL;
--#
-- source: t/func_str.test:1249
SELECT LOCATE('foo', NULL) <=> NULL FROM DUAL;
--#
-- source: t/func_str.test:1250
SELECT LOCATE(NULL, 'o') <=> NULL FROM DUAL;
--#
-- source: t/func_str.test:1251
SELECT LOCATE(NULL, NULL) <=> NULL FROM DUAL;
--#
-- source: t/func_str.test:1253
CREATE TABLE t1 (id int NOT NULL PRIMARY KEY, a varchar(10), p varchar(10));
--#
-- source: t/func_str.test:1255
INSERT INTO t1 VALUES (1, 'foo', 'o');
--#
-- source: t/func_str.test:1256
INSERT INTO t1 VALUES (2, 'foo', NULL);
--#
-- source: t/func_str.test:1257
INSERT INTO t1 VALUES (3, NULL, 'o');
--#
-- source: t/func_str.test:1258
INSERT INTO t1 VALUES (4, NULL, NULL);
--#
-- source: t/func_str.test:1260
SELECT id, LOCATE(a,p) FROM t1;
--#
-- source: t/func_str.test:1261
SELECT id, LOCATE(a,p) IS NULL FROM t1;
--#
-- source: t/func_str.test:1262
SELECT id, ISNULL(LOCATE(a,p)) FROM t1;
--#
-- source: t/func_str.test:1263
SELECT id, LOCATE(a,p) <=> NULL FROM t1;
--#
-- source: t/func_str.test:1264
SELECT id FROM t1 WHERE LOCATE(a,p) IS NULL;
--#
-- source: t/func_str.test:1265
SELECT id FROM t1 WHERE LOCATE(a,p) <=> NULL;
--#
-- source: t/func_str.test:1273
SELECT SUBSTR('foo',1,0) FROM DUAL;
--#
-- source: t/func_str.test:1274
SELECT SUBSTR('foo',1,CAST(0 AS SIGNED)) FROM DUAL;
--#
-- source: t/func_str.test:1275
SELECT SUBSTR('foo',1,CAST(0 AS UNSIGNED)) FROM DUAL;
--#
-- source: t/func_str.test:1277
CREATE TABLE t1 (a varchar(10), len int unsigned);
--#
-- source: t/func_str.test:1278
INSERT INTO t1 VALUES ('bar', 2), ('foo', 0);
--#
-- source: t/func_str.test:1280
SELECT SUBSTR(a,1,len) FROM t1;
--#
-- source: t/func_str.test:1288
CREATE TABLE t1 AS SELECT CHAR(0x414243) as c1;
--#
-- source: t/func_str.test:1289
SELECT HEX(c1) from t1;
--#
-- source: t/func_str.test:1292
CREATE VIEW v1 AS SELECT CHAR(0x414243) as c1;
--#
-- source: t/func_str.test:1293
SELECT HEX(c1) from v1;
--#
-- source: t/func_str.test:1299
create table t1(a float);
--#
-- source: t/func_str.test:1300
insert into t1 values (1.33);
--#
-- source: t/func_str.test:1302
select format(a, 2) from t1;
--#
-- source: t/func_str.test:1310
CREATE TABLE t1 (c DATE, aa VARCHAR(30));
--#
-- source: t/func_str.test:1311
INSERT INTO t1 VALUES ('2008-12-31','aaaaaa');
--#
-- source: t/func_str.test:1312
SELECT DATE_FORMAT(c, GET_FORMAT(DATE, 'eur')) h, CONCAT(UPPER(aa),', ', aa) i FROM t1;
--#
-- source: t/func_str.test:1319
CREATE TABLE t1 (a TINYBLOB);
--#
-- source: t/func_str.test:1320
INSERT INTO t1 VALUES ('aaaaaaaa');
--#
-- source: t/func_str.test:1321
SELECT LOAD_FILE(a) FROM t1;
--#
-- source: t/func_str.test:1327
CREATE TABLE t1 (f2 VARCHAR(20));
--#
-- source: t/func_str.test:1328
CREATE TABLE t2 (f2 VARCHAR(20));
--#
-- source: t/func_str.test:1330
INSERT INTO t1 VALUES ('MIN'),('MAX');
--#
-- source: t/func_str.test:1331
INSERT INTO t2 VALUES ('LOAD');
--#
-- source: t/func_str.test:1333
SELECT CONCAT_WS('_', (SELECT t2.f2 FROM t2), t1.f2) AS concat_name FROM t1;
--#
-- source: t/func_str.test:1343
CREATE TABLE t1 (a LONGBLOB NOT NULL);
--#
-- source: t/func_str.test:1344
INSERT INTO t1 VALUES (''),('');
--#
-- source: t/func_str.test:1345
SELECT 1 FROM t1, t1 t2
ORDER BY QUOTE(t1.a);
--#
-- source: t/func_str.test:1353
SELECT '1' IN ('1', SUBSTRING(-9223372036854775809, 1));
--#
-- source: t/func_str.test:1354
SELECT CONVERT(('' IN (REVERSE(CAST(('') AS DECIMAL)), '')), CHAR(3));
--#
-- source: t/func_str.test:1360
CREATE TABLE t1 ( a TEXT );
--#
-- source: t/func_str.test:1363
SELECT insert( substring_index( 'a', 'a', 'b' ), 1, 0, 'x' );
--#
-- source: t/func_str.test:1374
SELECT SUBSTRING('1', DAY(FROM_UNIXTIME(-1)));
--#
-- source: t/func_str.test:1375
SELECT LEFT('1', DAY(FROM_UNIXTIME(-1)));
--#
-- source: t/func_str.test:1376
SELECT RIGHT('1', DAY(FROM_UNIXTIME(-1)));
--#
-- source: t/func_str.test:1377
SELECT REPEAT('1', DAY(FROM_UNIXTIME(-1)));
--#
-- source: t/func_str.test:1378
SELECT RPAD('hi', DAY(FROM_UNIXTIME(-1)),'?');
--#
-- source: t/func_str.test:1379
SELECT LPAD('hi', DAY(FROM_UNIXTIME(-1)),'?');
--#
-- source: t/func_str.test:1381
CREATE TABLE t1 charset utf8mb4
SELECT SUBSTRING('1', DAY(FROM_UNIXTIME(-1))) AS f1,
       LEFT('1', DAY(FROM_UNIXTIME(-1))) AS f2,
       RIGHT('1', DAY(FROM_UNIXTIME(-1))) AS f3,
       REPEAT('1', DAY(FROM_UNIXTIME(-1))) AS f4,
       RPAD('hi', DAY(FROM_UNIXTIME(-1)),'?') AS f5,
       LPAD('hi', DAY(FROM_UNIXTIME(-1)),'?') AS f6;
--#
-- source: t/func_str.test:1395
CREATE TABLE t2(a INT, KEY(a));
--#
-- source: t/func_str.test:1397
CREATE TABLE t1(b INT, PRIMARY KEY(b));
--#
-- source: t/func_str.test:1398
INSERT INTO t1 VALUES (0),(254);
--#
-- source: t/func_str.test:1399
SELECT 1 FROM t2 WHERE a LIKE
(SELECT  EXPORT_SET(1, b, b, b, b) FROM t1 LIMIT 1);
--#
-- source: t/func_str.test:1409
SELECT format(12345678901234567890.123, 3);
--#
-- source: t/func_str.test:1410
SELECT format(12345678901234567890.123, 3, NULL);
--#
-- source: t/func_str.test:1411
SELECT format(12345678901234567890.123, 3, 'ar_AE');
--#
-- source: t/func_str.test:1412
SELECT format(12345678901234567890.123, 3, 'ar_SA');
--#
-- source: t/func_str.test:1413
SELECT format(12345678901234567890.123, 3, 'be_BY');
--#
-- source: t/func_str.test:1414
SELECT format(12345678901234567890.123, 3, 'de_DE');
--#
-- source: t/func_str.test:1415
SELECT format(12345678901234567890.123, 3, 'en_IN');
--#
-- source: t/func_str.test:1416
SELECT format(12345678901234567890.123, 3, 'en_US');
--#
-- source: t/func_str.test:1417
SELECT format(12345678901234567890.123, 3, 'it_CH');
--#
-- source: t/func_str.test:1418
SELECT format(12345678901234567890.123, 3, 'ru_RU');
--#
-- source: t/func_str.test:1419
SELECT format(12345678901234567890.123, 3, 'ta_IN');
--#
-- source: t/func_str.test:1421
CREATE TABLE t1 (fmt CHAR(5) NOT NULL);
--#
-- source: t/func_str.test:1422
INSERT INTO t1 VALUES ('ar_AE');
--#
-- source: t/func_str.test:1423
INSERT INTO t1 VALUES ('ar_SA');
--#
-- source: t/func_str.test:1424
INSERT INTO t1 VALUES ('be_BY');
--#
-- source: t/func_str.test:1425
INSERT INTO t1 VALUES ('de_DE');
--#
-- source: t/func_str.test:1426
INSERT INTO t1 VALUES ('en_IN');
--#
-- source: t/func_str.test:1427
INSERT INTO t1 VALUES ('en_US');
--#
-- source: t/func_str.test:1428
INSERT INTO t1 VALUES ('it_CH');
--#
-- source: t/func_str.test:1429
INSERT INTO t1 VALUES ('ru_RU');
--#
-- source: t/func_str.test:1430
INSERT INTO t1 VALUES ('ta_IN');
--#
-- source: t/func_str.test:1431
SELECT fmt, format(12345678901234567890.123, 3, fmt) FROM t1 ORDER BY fmt;
--#
-- source: t/func_str.test:1432
SELECT fmt, format(12345678901234567890.123, 0, fmt) FROM t1 ORDER BY fmt;
--#
-- source: t/func_str.test:1433
SELECT fmt, format(12345678901234567890,     3, fmt) FROM t1 ORDER BY fmt;
--#
-- source: t/func_str.test:1434
SELECT fmt, format(-12345678901234567890,    3, fmt) FROM t1 ORDER BY fmt;
--#
-- source: t/func_str.test:1435
SELECT fmt, format(-02345678901234567890,    3, fmt) FROM t1 ORDER BY fmt;
--#
-- source: t/func_str.test:1436
SELECT fmt, format(-00345678901234567890,    3, fmt) FROM t1 ORDER BY fmt;
--#
-- source: t/func_str.test:1437
SELECT fmt, format(-00045678901234567890,    3, fmt) FROM t1 ORDER BY fmt;
--#
-- source: t/func_str.test:1440
SELECT format(123, 1, 'Non-existent-locale');
--#
-- source: t/func_str.test:1451
SELECT FORMAT(123.33, 2, 'no_NO'), FORMAT(1123.33, 2, 'no_NO');
--#
-- source: t/func_str.test:1452
SELECT FORMAT(12333e-2, 2, 'no_NO'), FORMAT(112333e-2, 2, 'no_NO');
--#
-- source: t/func_str.test:1453
CREATE TABLE t1 charset utf8mb4 AS SELECT format(123,2,'no_NO');
--#
-- source: t/func_str.test:1461
SELECT CONV(1,-2147483648,-2147483648);
--#
-- source: t/func_str.test:1467
SELECT (rpad(1.0,2048,1)) IS NOT FALSE;
--#
-- source: t/func_str.test:1468
SELECT ((+0) IN
((0b111111111111111111111111111111111111111111111111111),(rpad(1.0,2048,1)),
(32767.1)));
--#
-- source: t/func_str.test:1471
SELECT ((rpad(1.0,2048,1)) = ('4(') ^ (0.1));
--#
-- source: t/func_str.test:1474
SELECT
pow((rpad(10.0,2048,1)),(b'1111111111111111111111111111111111111111111'));
--#
-- source: t/func_str.test:1476
SELECT ((rpad(1.0,2048,1)) + (0) ^ ('../'));
--#
-- source: t/func_str.test:1477
SELECT stddev_samp(rpad(1.0,2048,1));
--#
-- source: t/func_str.test:1478
SELECT ((127.1) not in ((rpad(1.0,2048,1)),(''),(-1.1)));
--#
-- source: t/func_str.test:1479
SELECT ((0xf3) * (rpad(1.0,2048,1)) << (0xcc));
--#
-- source: t/func_str.test:1487
SELECT @tmp_max:= @@global.max_allowed_packet;
--#
-- source: t/func_str.test:1492
SELECT @@global.max_allowed_packet;
--#
-- source: t/func_str.test:1540
SELECT to_base64, LENGTH(to_base64) FROM t1;
--#
-- source: t/func_str.test:1541
CREATE TABLE t2 charset utf8mb4 AS SELECT from_base64(to_base64) AS from_base64 FROM t1;
--#
-- source: t/func_str.test:1543
SELECT from_base64, LENGTH(from_base64) FROM t2;
--#
-- source: t/func_str.test:1548
CREATE TABLE t1 (a VARBINARY(64));
--#
-- source: t/func_str.test:1549
INSERT INTO t1 VALUES (0x00), (0x0000), (0x000000), (0x00000000);
--#
-- source: t/func_str.test:1550
INSERT INTO t1 VALUES (0x00010203040506070809);
--#
-- source: t/func_str.test:1551
SELECT TO_BASE64(a), hex(a) FROM t1 ORDER BY a;
--#
-- source: t/func_str.test:1557
SELECT TO_BASE64(NULL);
--#
-- source: t/func_str.test:1558
SELECT FROM_BASE64(NULL);
--#
-- source: t/func_str.test:1563
SELECT @b:= TO_BASE64(''), FROM_BASE64(@b);
--#
-- source: t/func_str.test:1564
SELECT @b:= TO_BASE64('f'), FROM_BASE64(@b);
--#
-- source: t/func_str.test:1565
SELECT @b:= TO_BASE64('fo'), FROM_BASE64(@b);
--#
-- source: t/func_str.test:1566
SELECT @b:= TO_BASE64('foo'), FROM_BASE64(@b);
--#
-- source: t/func_str.test:1567
SELECT @b:= TO_BASE64('foob'), FROM_BASE64(@b);
--#
-- source: t/func_str.test:1568
SELECT @b:= TO_BASE64('fooba'), FROM_BASE64(@b);
--#
-- source: t/func_str.test:1569
SELECT @b:= TO_BASE64('foobar'), FROM_BASE64(@b);
--#
-- source: t/func_str.test:1575
SELECT hex(FROM_BASE64('#'));
--#
-- source: t/func_str.test:1576
SELECT hex(FROM_BASE64('A#'));
--#
-- source: t/func_str.test:1577
SELECT hex(FROM_BASE64('AB#'));
--#
-- source: t/func_str.test:1578
SELECT hex(FROM_BASE64('ABC#'));
--#
-- source: t/func_str.test:1579
SELECT hex(FROM_BASE64('ABCD#'));
--#
-- source: t/func_str.test:1584
SELECT hex(FROM_BASE64('='));
--#
-- source: t/func_str.test:1585
SELECT hex(FROM_BASE64('A='));
--#
-- source: t/func_str.test:1586
SELECT hex(FROM_BASE64('ABCD='));
--#
-- source: t/func_str.test:1587
SELECT hex(FROM_BASE64('ABCDE='));
--#
-- source: t/func_str.test:1592
SELECT hex(FROM_BASE64('A'));
--#
-- source: t/func_str.test:1593
SELECT hex(FROM_BASE64('AB'));
--#
-- source: t/func_str.test:1594
SELECT hex(FROM_BASE64('ABC'));
--#
-- source: t/func_str.test:1599
SELECT hex(FROM_BASE64('AAA=x'));
--#
-- source: t/func_str.test:1600
SELECT hex(FROM_BASE64('AA==x'));
--#
-- source: t/func_str.test:1606
SELECT hex(FROM_BASE64('  A B C D  '));
--#
-- source: t/func_str.test:1607
SELECT hex(FROM_BASE64('  A A = = '));
--#
-- source: t/func_str.test:1608
SELECT hex(FROM_BASE64('  A A A = '));
--#
-- source: t/func_str.test:1609
SELECT hex(FROM_BASE64('  A  \n  B  \r  C  \t D  '));
--#
-- source: t/func_str.test:1614
SELECT LENGTH(TO_BASE64(REPEAT('a', @@max_allowed_packet-10)));
--#
-- source: t/func_str.test:1619
CREATE TABLE t1 (
  i1 INT, 
  f1 FLOAT,
  dc1 DECIMAL(10,5),
  e1 ENUM('enum11','enum12','enum13'),
  s1 SET('set1','set2','set3'),
  t1 TIME,
  d1 DATE,
  dt1 DATETIME
);
--#
-- source: t/func_str.test:1629
INSERT INTO t1 VALUES
(-12345, -456.789, 123.45, 'enum13', 'set1,set3',
'01:02:03', '2010-01-01', '2011-01-01 02:03:04');
--#
-- source: t/func_str.test:1632
SELECT FROM_BASE64(TO_BASE64(i1)) FROM t1;
--#
-- source: t/func_str.test:1633
SELECT FROM_BASE64(TO_BASE64(f1)) FROM t1;
--#
-- source: t/func_str.test:1634
SELECT FROM_BASE64(TO_BASE64(dc1)) FROM t1;
--#
-- source: t/func_str.test:1635
SELECT FROM_BASE64(TO_BASE64(e1)) FROM t1;
--#
-- source: t/func_str.test:1636
SELECT FROM_BASE64(TO_BASE64(s1)) FROM t1;
--#
-- source: t/func_str.test:1637
SELECT FROM_BASE64(TO_BASE64(t1)) FROM t1;
--#
-- source: t/func_str.test:1638
SELECT FROM_BASE64(TO_BASE64(d1)) FROM t1;
--#
-- source: t/func_str.test:1639
SELECT FROM_BASE64(TO_BASE64(dt1)) FROM t1;
--#
-- source: t/func_str.test:1653
SELECT CHAR_LENGTH(EXPORT_SET(1,1,1,REPEAT(1,100000000)));
--#
-- source: t/func_str.test:1664
SELECT SPACE(@@global.max_allowed_packet*2);
--#
-- source: t/func_str.test:1683
SELECT LOWER(SUBSTRING_INDEX(@user_at_host, '@', -1));
--#
-- source: t/func_str.test:1691
CREATE TABLE t (i INT NOT NULL, c CHAR(255) NOT NULL);
--#
-- source: t/func_str.test:1692
INSERT INTO t VALUES (0,'.www.mysql.com'),(1,'.wwwmysqlcom');
--#
-- source: t/func_str.test:1693
SELECT i, SUBSTRING_INDEX(c, '.', -2) FROM t WHERE i = 1;
--#
-- source: t/func_str.test:1694
SELECT i, SUBSTRING_INDEX(c, '.', -2) FROM t;
--#
-- source: t/func_str.test:1704
CREATE TABLE t1 (a varchar(1));
--#
-- source: t/func_str.test:1705
SELECT * FROM t1 WHERE a=hex('a');
--#
-- source: t/func_str.test:1706
SELECT * FROM t1 WHERE a=to_base64('a');
--#
-- source: t/func_str.test:1712
create table t1(a varchar(20));
--#
-- source: t/func_str.test:1713
insert into t1 values(''), (' '), ('xxxxxxxxxxxxxxx');
--#
-- source: t/func_str.test:1715
insert into t2 values(0),(0),(1),(0),(10),(-2),(30),(NULL);
--#
-- source: t/func_str.test:1718
select t1.a as str, length(t1.a) as str_length, t2.a as pos, t2.a + 10 as length, insert(t1.a, t2.a, t2.a + 10, '1234567') as 'insert' from t1, t2;
--#
-- source: t/func_str.test:1724
CREATE TABLE t1(a TIMESTAMP(5)) ENGINE=INNODB;
--#
-- source: t/func_str.test:1725
INSERT INTO t1 VALUES('1978-01-03 00:00:00'),('2000-001-02 00:00:00');
--#
-- source: t/func_str.test:1726
SELECT 1 FROM t1 GROUP BY insert(a,'1','11','1');
--#
-- source: t/func_str.test:1727
SELECT insert(a,1,1,1) FROM t1;
--#
-- source: t/func_str.test:1754
select length(repeat("",1)) as a;
--#
-- source: t/func_str.test:1755
select length(repeat("",1024*1024*1024)) as a;
--#
-- source: t/func_str.test:1756
select length(repeat("1",1024*1024)) as a;
--#
-- source: t/func_str.test:1757
select length(repeat("1",1024*1024*1024)) as a;
--#
-- source: t/func_str.test:1776
CREATE TABLE t1(a TIME);
--#
-- source: t/func_str.test:1778
SELECT (SELECT (SELECT 1 FROM t1 a WHERE t1.a <_ucs2'a')) AS d5 FROM t1 GROUP BY 1;
--#
-- source: t/func_str.test:1816
CREATE TABLE t1 (COUNTRY char(100));
--#
-- source: t/func_str.test:1817
INSERT INTO t1 VALUES ("Norway"), ("Australia");
--#
-- source: t/func_str.test:1819
SELECT COUNTRY FROM t1 
WHERE trim(leading 'A' FROM  COUNTRY) = 'ustralia';
--#
-- source: t/func_str.test:1822
SELECT  COUNTRY  FROM t1 
WHERE  trim(trailing 'a' FROM COUNTRY)= 'Australi';
--#
-- source: t/func_str.test:1825
SELECT COUNTRY FROM t1 
WHERE trim(leading  'A' FROM COUNTRY) = 'ustralia'  
  AND trim(trailing 'a' FROM COUNTRY) = 'Australi';
--#
-- source: t/func_str.test:1839
CREATE TABLE t1(c1 CHAR(20));
--#
-- source: t/func_str.test:1840
INSERT INTO t1 VALUES('11');
--#
-- source: t/func_str.test:1841
SELECT c1 <=  REPEAT( SUBSTR( UPPER('Rdlpikti') , 1 , 2 ), 8 ) FROM t1;
--#
-- source: t/func_str.test:1842
SELECT * FROM t1 WHERE c1 <=  REPEAT( SUBSTR( UPPER('Rdlpikti') , 1 , 2 ), 8);
--#
-- source: t/func_str.test:1855
select hex(cast(9007199254740992 as decimal(30,0)));
--#
-- source: t/func_str.test:1856
select hex(cast(9007199254740993 as decimal(30,0)));
--#
-- source: t/func_str.test:1857
select hex(cast(9007199254740994 as decimal(30,0)));
--#
-- source: t/func_str.test:1859
select hex(cast(0x20000000000000 as unsigned) + 1);
--#
-- source: t/func_str.test:1860
select hex(cast(0x20000000000000 as decimal(30,0)) + 1);
--#
-- source: t/func_str.test:1861
select hex(cast(0x20000000000000 as decimal(30,0)) + 2);
--#
-- source: t/func_str.test:1871
SELECT REPLACE( 'a', 'b', NULL ) as xxx;
--#
-- source: t/func_str.test:1872
SELECT REPLACE( 'a', '', NULL ) as xxx;
--#
-- source: t/func_str.test:1874
SELECT REPLACE( NULL, 'b', 'bravo' ) as xxx;
--#
-- source: t/func_str.test:1875
SELECT REPLACE( NULL, '', 'bravo' ) as xxx;
--#
-- source: t/func_str.test:1877
SELECT REPLACE( 'a', NULL, 'bravo' ) as xxx;
--#
-- source: t/func_str.test:1885
CREATE TABLE t1(c1 CHAR(30));
--#
-- source: t/func_str.test:1886
INSERT INTO t1 VALUES('111'),('222');
--#
-- source: t/func_str.test:1888
SELECT DISTINCT substr(c1, 1, 2147483647) FROM t1;
--#
-- source: t/func_str.test:1889
SELECT DISTINCT substr(c1, 1, 2147483648) FROM t1;
--#
-- source: t/func_str.test:1890
SELECT DISTINCT substr(c1, -1, 2147483648) FROM t1;
--#
-- source: t/func_str.test:1891
SELECT DISTINCT substr(c1, -2147483647, 2147483648) FROM t1;
--#
-- source: t/func_str.test:1892
SELECT DISTINCT substr(c1, 9223372036854775807, 23) FROM t1;
--#
-- source: t/func_str.test:1894
SELECT DISTINCT left(c1, 3) FROM t1;
--#
-- source: t/func_str.test:1895
SELECT DISTINCT left(c1, 2147483647) FROM t1;
--#
-- source: t/func_str.test:1896
SELECT DISTINCT left(c1, 2147483648) FROM t1;
--#
-- source: t/func_str.test:1898
SELECT DISTINCT right(c1, 3) FROM t1;
--#
-- source: t/func_str.test:1899
SELECT DISTINCT right(c1, 2147483647) FROM t1;
--#
-- source: t/func_str.test:1900
SELECT DISTINCT right(c1, 2147483648) FROM t1;
--#
-- source: t/func_str.test:1909
SELECT SUBSTRING_INDEX( 'xyz', 'abc', 9223372036854775807 );
--#
-- source: t/func_str.test:1910
SELECT SUBSTRING_INDEX( 'xyz', 'abc', 9223372036854775808 );
--#
-- source: t/func_str.test:1911
SELECT SUBSTRING_INDEX( 'xyz', 'abc', 18446744073709551615 );
--#
-- source: t/func_str.test:1918
SELECT SUBSTRING_INDEX('www.mysql.com', '.', 1);
--#
-- source: t/func_str.test:1919
SELECT SUBSTRING_INDEX('www.mysql.com', '.', -1);
--#
-- source: t/func_str.test:1920
SELECT SUBSTRING_INDEX('www.mysql.com', '.', 100);
--#
-- source: t/func_str.test:1921
SELECT SUBSTRING_INDEX('www.mysql.com', '.', -100);
--#
-- source: t/func_str.test:1922
SELECT SUBSTRING_INDEX('www.mysql.com', '.', 2147483647);
--#
-- source: t/func_str.test:1923
SELECT SUBSTRING_INDEX('www.mysql.com', '.', -2147483647);
--#
-- source: t/func_str.test:1924
SELECT SUBSTRING_INDEX('www.mysql.com', '.', 2147483648);
--#
-- source: t/func_str.test:1925
SELECT SUBSTRING_INDEX('www.mysql.com', '.', -2147483648);
--#
-- source: t/func_str.test:1926
SELECT SUBSTRING_INDEX('www.mysql.com', '.', 2147483649);
--#
-- source: t/func_str.test:1927
SELECT SUBSTRING_INDEX('www.mysql.com', '.', -2147483649);
--#
-- source: t/func_str.test:1934
SELECT BIN(MID(REPEAT('b',64),21,229));
--#
-- source: t/func_str.test:1935
SELECT BIN(MID(1.051098E+308,9,99));
--#
-- source: t/func_str.test:1936
SELECT BIN(RIGHT(REPEAT('b',64),30));
--#
-- source: t/func_str.test:1937
SELECT BIN(SUBSTRING(REPEAT('b',64),9));
--#
-- source: t/func_str.test:1938
SELECT OCT(LEFT(REPEAT('b',64),15));
--#
-- source: t/func_str.test:1966
CREATE TABLE t(a INT) engine=innodb;
--#
-- source: t/func_str.test:1968
SELECT 1 FROM t WHERE WEIGHT_STRING(CONCAT_WS('1',''));
--#
-- source: t/func_str.test:1969
SELECT 1 FROM t WHERE WEIGHT_STRING(CONCAT('',''));
--#
-- source: t/func_str.test:1976
CREATE TABLE dd_table (name VARCHAR(64) COLLATE utf8mb3_tolower_ci, UNIQUE KEY(name));
--#
-- source: t/func_str.test:1977
INSERT INTO dd_table VALUES('t1'), ('t2');
--#
-- source: t/func_str.test:1978
CREATE VIEW view1 AS SELECT name AS table_name FROM dd_table;
--#
-- source: t/func_str.test:1979
CREATE VIEW view2 AS SELECT name COLLATE utf8mb3_tolower_ci AS table_name FROM dd_table;
--#
-- source: t/func_str.test:1981
CREATE PROCEDURE sub1(id CHAR(10) CHARACTER SET utf8mb3)
BEGIN
SELECT * FROM view1 WHERE table_name=id COLLATE utf8mb3_tolower_ci;
EXPLAIN SELECT * FROM view1 WHERE table_name=id COLLATE utf8mb3_tolower_ci;
SELECT * FROM view2 WHERE table_name=id;
EXPLAIN SELECT * FROM view2 WHERE table_name=id;
SELECT * FROM dd_table WHERE name COLLATE utf8mb3_tolower_ci = id;
EXPLAIN SELECT * FROM dd_table WHERE name COLLATE utf8mb3_tolower_ci = id;
SELECT * FROM view1 WHERE id COLLATE utf8mb3_tolower_ci=table_name;
EXPLAIN SELECT * FROM view1 WHERE id COLLATE utf8mb3_tolower_ci=table_name;
SELECT * FROM view2 WHERE id=table_name;
EXPLAIN SELECT * FROM view2 WHERE id=table_name;
SELECT * FROM dd_table WHERE id = name COLLATE utf8mb3_tolower_ci;
EXPLAIN SELECT * FROM dd_table WHERE id = name COLLATE utf8mb3_tolower_ci;
SELECT * FROM view1 WHERE table_name COLLATE utf8mb3_tolower_ci = id;
EXPLAIN SELECT * FROM view1 WHERE table_name COLLATE utf8mb3_tolower_ci = id;
END |
DELIMITER ;|
CALL sub1('t1');
DROP PROCEDURE sub1;
DROP VIEW view1;
DROP VIEW view2;
DROP TABLE dd_table;

--echo 
--echo 
--echo 
select locate('he','hello',null),locate('he',null,2),locate(null,'hello',2);
select locate(null,'hello',null),locate('he',null,null);
select left('hello',null),left(null,1),left(null,null);
select right('hello',null),right(null,1),right(null,null);
select mid('hello',1,null),mid('hello',null,1),mid(null,1,1);
select substr('hello',null,2),substr('hello',2,null),substr(null,1,2);
select substr(null,null,null),mid(null,null,null);
select substring_index('the king of the the null','the',null);
select substring_index('the king of the the null',null,3);
select substring_index(null,'the',3);
select substring_index(null,null,3);
select substring_index(null,null,null);
select insert(null,2,1,'hi'),insert('txs',null,1,'hi');
select insert('txs',2,null,'hi'),insert('txs',2,1,null);
select insert('txs',null,null,'hi'),insert(null,null,null,null);

--echo 
--echo 
--echo 
SET @orig_sql_mode = @@SQL_MODE;
SET SQL_MODE='';
SELECT REPEAT(0x1111, 40000000) >> 1;
SELECT (~(REPEAT(0xb822, 0x5C9C380)));
SET SQL_MODE=@orig_sql_mode;

--echo 
--echo 
--echo 

set @max_allowed_packet=@@global.max_allowed_packet;
set global max_allowed_packet=2048;

--enable_connect_log
connect (con1,localhost,root,,);

set sql_mode="";
do concat(export_set(1,1,repeat('a',31),' $',213));

disconnect con1;
--source include/wait_until_disconnected.inc
connection default;
set global max_allowed_packet=@max_allowed_packet;
--disable_connect_log

--echo 
--echo 
--echo 
CREATE TABLE t(x VARCHAR(10) NOT NULL);

--source include/turn_off_only_full_group_by.inc


--source include/turn_off_strict_mode.inc
SELECT COUNT(*), CONCAT(x, 'x') FROM (SELECT * FROM t) AS tt;
--source include/restore_strict_mode.inc
--source include/restore_sql_mode_after_turn_off_only_full_group_by.inc
DROP TABLE t;


--echo 

SET NAMES latin1;
CREATE TABLE t1 AS SELECT quote('a');
SHOW CREATE TABLE t1;
SET NAMES utf8mb3;
CREATE TABLE t2 AS SELECT quote('a');
SHOW CREATE TABLE t2;
SET NAMES utf8mb4;
CREATE TABLE t3 AS SELECT quote('a');
SHOW CREATE TABLE t3;
SET NAMES DEFAULT;
DROP TABLE t1, t2, t3;

--echo 
--echo 
--echo 
--echo 
DELIMITER;
--#
-- source: t/func_str_myisam.test:19
CREATE TABLE t1 (
  id int(10) unsigned NOT NULL,
  title varchar(255) default NULL,
  prio int(10) unsigned default NULL,
  category int(10) unsigned default NULL,
  program int(10) unsigned default NULL,
  bugdesc text,
  created datetime default NULL,
  modified timestamp NOT NULL,
  bugstatus int(10) unsigned default NULL,
  submitter int(10) unsigned default NULL
) ENGINE=MyISAM;
--#
-- source: t/func_str_myisam.test:32
INSERT INTO t1 VALUES (1,'Link',1,1,1,'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','2001-02-28 08:40:16',20010228084016,0,4);
--#
-- source: t/func_str_myisam.test:33
SELECT CONCAT('"',CONCAT_WS('";"',title,prio,category,program,bugdesc,created,modified+0,bugstatus,submitter), '"') FROM t1;
--#
-- source: t/func_str_myisam.test:34
SELECT CONCAT('"',CONCAT_WS('";"',title,prio,category,program,bugstatus,submitter), '"') FROM t1;
--#
-- source: t/func_str_myisam.test:35
SELECT CONCAT_WS('";"',title,prio,category,program,bugdesc,created,modified+0,bugstatus,submitter) FROM t1;
--#
-- source: t/func_str_myisam.test:36
SELECT bugdesc, REPLACE(bugdesc, 'xxxxxxxxxxxxxxxxxxxx', 'bbbbbbbbbbbbbbbbbbbb') from t1 group by bugdesc;
--#
-- source: t/func_str_myisam.test:43
CREATE TABLE t1 (id int(11) NOT NULL auto_increment, tmp text NOT NULL, KEY id (id)) ENGINE=MyISAM;
--#
-- source: t/func_str_myisam.test:44
INSERT INTO t1 VALUES (1, 'a545f661efdd1fb66fdee3aab79945bf');
--#
-- source: t/func_str_myisam.test:45
SELECT 1 FROM t1 WHERE tmp=AES_DECRYPT(tmp,"password");
--#
-- source: t/func_str_myisam.test:48
CREATE TABLE t1 (
  wid int(10) unsigned NOT NULL auto_increment,
  data_podp date default NULL,
  status_wnio enum('nowy','podp','real','arch') NOT NULL default 'nowy',
  PRIMARY KEY(wid)
);
--#
-- source: t/func_str_myisam.test:55
INSERT INTO t1 VALUES (8,NULL,'real');
--#
-- source: t/func_str_myisam.test:56
INSERT INTO t1 VALUES (9,NULL,'nowy');
--#
-- source: t/func_str_myisam.test:57
SELECT elt(status_wnio,data_podp) FROM t1 GROUP BY wid;
--#
-- source: t/func_str_myisam.test:63
CREATE TABLE t1 (title text) ENGINE=MyISAM;
--#
-- source: t/func_str_myisam.test:64
INSERT INTO t1 VALUES ('Congress reconvenes in September to debate welfare and adult education');
--#
-- source: t/func_str_myisam.test:65
INSERT INTO t1 VALUES ('House passes the CAREERS bill');
--#
-- source: t/func_str_myisam.test:66
SELECT CONCAT("</a>",RPAD("",(55 - LENGTH(title)),".")) from t1;
--#
-- source: t/func_str_myisam.test:73
CREATE TABLE t1 (
  id int(11) NOT NULL auto_increment,
  a bigint(20) unsigned default NULL,
  PRIMARY KEY  (id)
) ENGINE=MyISAM;
--#
-- source: t/func_str_myisam.test:79
INSERT INTO t1 VALUES
('0','16307858876001849059');
--#
-- source: t/func_str_myisam.test:82
SELECT CONV('e251273eb74a8ee3', 16, 10);
--#
-- source: t/func_str_myisam.test:84
EXPLAIN
SELECT id
  FROM t1
  WHERE a = 16307858876001849059;
--#
-- source: t/func_str_myisam.test:89
EXPLAIN
  SELECT id
  FROM t1
  WHERE a = CONV('e251273eb74a8ee3', 16, 10);
--#
-- source: t/func_str_myisam.test:99
create table t1 (a bigint not null)engine=myisam;
--#
-- source: t/func_str_myisam.test:100
insert into t1 set a = 1024*1024*1024*4;
--#
-- source: t/func_str_myisam.test:103
delete from t1 order by (inet_ntoa(a)) desc limit 10;
--#
-- source: t/func_str_myisam.test:106
create table t1 (a char(36) not null)engine=myisam;
--#
-- source: t/func_str_myisam.test:107
insert ignore into t1 set a = ' ';
--#
-- source: t/func_str_myisam.test:109
select * from t1 order by (oct(a));
--#
-- source: t/func_system.test:9
select charset(database());
--#
-- source: t/func_system.test:10
select database() = "test";
--#
-- source: t/func_system.test:11
select database() = _utf8mb3"test";
--#
-- source: t/func_system.test:12
select database() = _latin1"test";
--#
-- source: t/func_system.test:14
select user() like "%@%";
--#
-- source: t/func_system.test:15
select user() like _utf8mb3"%@%";
--#
-- source: t/func_system.test:16
select user() like _latin1"%@%";
