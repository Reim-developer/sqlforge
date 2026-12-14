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
-- source: t/type_blob.test:343
alter table t1 drop index txt_index, add index txt_index (txt(20));
--#
-- source: t/type_blob.test:344
insert into t1 (txt) values ('Chevy ');
--#
-- source: t/type_blob.test:345
select * from t1 where txt='Chevy';
--#
-- source: t/type_blob.test:346
select * from t1 where txt='Chevy ';
--#
-- source: t/type_blob.test:347
select * from t1 where txt='Chevy ' or txt='Chevy';
--#
-- source: t/type_blob.test:348
select * from t1 where txt='Chevy' or txt='Chevy ';
--#
-- source: t/type_blob.test:349
select * from t1 where id='1' or id='2';
--#
-- source: t/type_blob.test:350
insert into t1 (txt) values('Ford');
--#
-- source: t/type_blob.test:351
select * from t1 where txt='Chevy' or txt='Chevy ' or txt='Ford';
--#
-- source: t/type_blob.test:353
select * from t1 where txt='Chevy' or txt='Chevy ' or txt=' Chevy';
--#
-- source: t/type_blob.test:354
select * from t1 where txt in ('Chevy ','Chevy');
--#
-- source: t/type_blob.test:355
select * from t1 where txt in ('Chevy');
--#
-- source: t/type_blob.test:356
select * from t1 where txt between 'Chevy' and 'Chevy';
--#
-- source: t/type_blob.test:357
select * from t1 where txt between 'Chevy' and 'Chevy' or txt='Chevy ';
--#
-- source: t/type_blob.test:358
select * from t1 where txt between 'Chevy' and 'Chevy ';
--#
-- source: t/type_blob.test:359
select * from t1 where txt < 'Chevy ';
--#
-- source: t/type_blob.test:360
select * from t1 where txt <= 'Chevy';
--#
-- source: t/type_blob.test:361
select * from t1 where txt > 'Chevy';
--#
-- source: t/type_blob.test:362
select * from t1 where txt >= 'Chevy';
--#
-- source: t/type_blob.test:365
create table t1 (id integer primary key auto_increment, txt text, index txt_index (txt (20))) charset latin1;
--#
-- source: t/type_blob.test:366
insert into t1 (txt) values ('Chevy'), ('Chevy '), (NULL);
--#
-- source: t/type_blob.test:368
select * from t1 where txt='Chevy' or txt is NULL;
--#
-- source: t/type_blob.test:370
explain select * from t1 where txt='Chevy' or txt is NULL;
--#
-- source: t/type_blob.test:385
select * from t1 where txt < 'Chevy ' or txt is NULL;
--#
-- source: t/type_blob.test:389
alter table t1 modify column txt blob;
--#
-- source: t/type_blob.test:394
explain select * from t1 where txt='Chevy' or txt is NULL order by txt;
--#
-- source: t/type_blob.test:395
select * from t1 where txt='Chevy' or txt is NULL order by txt;
--#
-- source: t/type_blob.test:398
CREATE TABLE t1 ( i int(11) NOT NULL default '0',    c text NOT NULL, d varchar(1) NOT NULL DEFAULT ' ', PRIMARY KEY  (i), KEY (c(1),d));
--#
-- source: t/type_blob.test:399
INSERT t1 (i, c) VALUES (1,''),(2,''),(3,'asdfh'),(4,'');
--#
-- source: t/type_blob.test:400
select max(i) from t1 where c = '';
--#
-- source: t/type_blob.test:408
create table t1 (a int, b int, c tinyblob, d int, e int);
--#
-- source: t/type_blob.test:409
alter table t1 add primary key (a,b,c(255),d);
--#
-- source: t/type_blob.test:410
alter table t1 add key (a,b,d,e);
--#
-- source: t/type_blob.test:418
CREATE table t1 (a blob);
--#
-- source: t/type_blob.test:419
insert into t1 values ('b'),('a\0'),('a'),('a '),('aa'),(NULL);
--#
-- source: t/type_blob.test:421
select hex(concat(a,'\0')) as b from t1 order by concat(a,'\0');
--#
-- source: t/type_blob.test:422
alter table t1 modify a varbinary(5);
--#
-- source: t/type_blob.test:428
alter table t1 modify a binary(5);
--#
-- source: t/type_blob.test:436
create table t1 (a text default '');
--#
-- source: t/type_blob.test:441
set @@sql_mode='TRADITIONAL';
--#
-- source: t/type_blob.test:451
INSERT INTO t (c) VALUES (REPEAT('1',65537));
--#
-- source: t/type_blob.test:452
INSERT INTO t (c) VALUES (REPEAT('2',65536));
--#
-- source: t/type_blob.test:453
INSERT INTO t (c) VALUES (REPEAT('3',65535));
--#
-- source: t/type_blob.test:454
SELECT LENGTH(c), CHAR_LENGTH(c) FROM t;
--#
-- source: t/type_blob.test:469
drop table if exists b15776;
--#
-- source: t/type_blob.test:471
create table b15776 (data blob(2147483647));
--#
-- source: t/type_blob.test:472
drop table b15776;
--#
-- source: t/type_blob.test:475
create table b15776 (data blob(2147483648));
--#
-- source: t/type_blob.test:477
create table b15776 (data blob(4294967294));
--#
-- source: t/type_blob.test:479
create table b15776 (data blob(4294967295));
--#
-- source: t/type_blob.test:482
create table b15776 (data blob(4294967296));
--#
-- source: t/type_blob.test:484
CREATE TABLE b15776 (a blob(2147483647), b blob(2147483648), c blob(4294967295), a1 text(2147483647), b1 text(2147483648), c1 text(4294967295) );
--#
-- source: t/type_blob.test:485
show columns from b15776;
--#
-- source: t/type_blob.test:489
CREATE TABLE b15776 (a blob(4294967296));
--#
-- source: t/type_blob.test:491
CREATE TABLE b15776 (a text(4294967296));
--#
-- source: t/type_blob.test:503
CREATE TABLE b15776 (a int(0));
--#
-- source: t/type_blob.test:504
INSERT INTO b15776 values (NULL), (1), (42), (654);
--#
-- source: t/type_blob.test:505
SELECT * from b15776 ORDER BY a;
--#
-- source: t/type_blob.test:506
DROP TABLE b15776;
--#
-- source: t/type_blob.test:509
CREATE TABLE b15776 (a int(255));
--#
-- source: t/type_blob.test:512
CREATE TABLE b15776 (a int(256));
--#
-- source: t/type_blob.test:519
CREATE TABLE b15776 (a char(2147483647));
--#
-- source: t/type_blob.test:521
CREATE TABLE b15776 (a char(2147483648));
--#
-- source: t/type_blob.test:523
CREATE TABLE b15776 (a char(4294967295));
--#
-- source: t/type_blob.test:526
CREATE TABLE b15776 (a char(4294967296));
--#
-- source: t/type_blob.test:532
CREATE TABLE b15776 (a year(4294967295));
--#
-- source: t/type_blob.test:533
CREATE TABLE b15776 (a year(4));
--#
-- source: t/type_blob.test:534
INSERT INTO b15776 VALUES (42);
--#
-- source: t/type_blob.test:535
SELECT * FROM b15776;
--#
-- source: t/type_blob.test:538
CREATE TABLE b15776 (a year(4294967296));
--#
-- source: t/type_blob.test:540
CREATE TABLE b15776 (a year(0));
--#
-- source: t/type_blob.test:556
CREATE TABLE b15776 select cast(null as char(4294967295));
--#
-- source: t/type_blob.test:559
CREATE TABLE b15776 select cast(null as nchar(4294967295));
--#
-- source: t/type_blob.test:561
CREATE TABLE b15776 select cast(null as binary(4294967295));
--#
-- source: t/type_blob.test:566
explain select cast(1 as char(4294967295));
--#
-- source: t/type_blob.test:568
explain select cast(1 as nchar(4294967295));
--#
-- source: t/type_blob.test:569
explain select cast(1 as binary(4294967295));
--#
-- source: t/type_blob.test:572
explain select cast(1 as char(4294967296));
--#
-- source: t/type_blob.test:574
explain select cast(1 as nchar(4294967296));
--#
-- source: t/type_blob.test:576
explain select cast(1 as binary(4294967296));
--#
-- source: t/type_blob.test:580
explain select cast(1 as decimal(64, 30));
--#
-- source: t/type_blob.test:587
explain select cast(1 as decimal(64, 999999999999999999999999999999));
--#
-- source: t/type_blob.test:589
explain select cast(1 as decimal(4294967296));
--#
-- source: t/type_blob.test:594
explain select convert(1, char(4294967295));
--#
-- source: t/type_blob.test:596
explain select convert(1, char(4294967296));
--#
-- source: t/type_blob.test:600
explain select convert(1, nchar(4294967295));
--#
-- source: t/type_blob.test:602
explain select convert(1, nchar(4294967296));
--#
-- source: t/type_blob.test:605
explain select convert(1, binary(4294967295));
--#
-- source: t/type_blob.test:607
explain select convert(1, binary(4294967296));
--#
-- source: t/type_blob.test:617
CREATE TABLE t1(id INT NOT NULL);
--#
-- source: t/type_blob.test:618
CREATE TABLE t2(id INT NOT NULL, c TEXT NOT NULL);
--#
-- source: t/type_blob.test:621
INSERT INTO t2 VALUES (1, '');
--#
-- source: t/type_blob.test:623
UPDATE t2 SET c = REPEAT('1', 70000);
--#
-- source: t/type_blob.test:624
SELECT LENGTH(c) FROM t2;
--#
-- source: t/type_blob.test:626
UPDATE t1 LEFT JOIN t2 USING(id) SET t2.c = REPEAT('1', 70000) WHERE t1.id = 1;
--#
-- source: t/type_blob.test:634
CREATE FUNCTION f1() RETURNS TINYBLOB RETURN 1;
--#
-- source: t/type_blob.test:636
CREATE TABLE t1(a CHAR(1));
--#
-- source: t/type_blob.test:637
INSERT INTO t1 VALUES ('0'), ('0');
--#
-- source: t/type_blob.test:639
SELECT COUNT(*) FROM t1 GROUP BY f1(), a;
--#
-- source: t/type_blob.test:650
CREATE TABLE tab(c1 int NOT NULL PRIMARY KEY,c2 POINT NOT NULL,
                 c3 LINESTRING NOT NULL,c4 POLYGON NOT NULL,
                 c5 GEOMETRY NOT NULL);
--#
-- source: t/type_blob.test:654
INSERT INTO tab(c1,c2,c3,c4,c5)
VALUES(1,ST_GeomFromText('POINT(10 10)'),
       ST_GeomFromText('LINESTRING(5 5,20 20,30 30)'),
       ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))'),
       ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))'));
--#
-- source: t/type_blob.test:660
INSERT INTO tab(c1,c2,c3,c4,c5)
VALUES(2,ST_GeomFromText('POINT(20 20)'),
       ST_GeomFromText('LINESTRING(20 20,30 30,40 40)'),
       ST_GeomFromText('POLYGON((40 50,40 70,50 100,70 100,80 80,70 50,40 50))'),
       ST_GeomFromText('POLYGON((40 50,40 70,50 100,70 100,80 80,70 50,40 50))'));
--#
-- source: t/type_blob.test:666
SET @g1 = ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:670
SELECT c1,ST_Astext(c4) FROM tab WHERE c4<@g1;
--#
-- source: t/type_blob.test:671
SELECT c1,ST_Astext(c4) FROM tab WHERE
  c4=ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:675
SELECT c1,ST_Astext(c4) FROM tab WHERE c4>@g1+3;
--#
-- source: t/type_blob.test:679
SELECT * FROM tab WHERE c2+4 > 5;
--#
-- source: t/type_blob.test:681
SELECT * FROM tab WHERE c3-4 > 5;
--#
-- source: t/type_blob.test:683
SELECT * FROM tab WHERE c4*4 > 5;
--#
-- source: t/type_blob.test:685
SELECT * FROM tab WHERE c5/4 > 5;
--#
-- source: t/type_blob.test:687
SELECT * FROM tab WHERE c3%4 > 5;
--#
-- source: t/type_blob.test:689
SELECT * FROM tab WHERE c3 DIV 4 > 5;
--#
-- source: t/type_blob.test:692
select count(*) from tab;
--#
-- source: t/type_blob.test:693
select count(distinct c2) from tab;
--#
-- source: t/type_blob.test:695
select sum(c2) from tab;
--#
-- source: t/type_blob.test:697
select sum(distinct c2) from tab;
--#
-- source: t/type_blob.test:699
select avg(c2) from tab;
--#
-- source: t/type_blob.test:701
select avg(distinct c2) from tab;
--#
-- source: t/type_blob.test:703
select min(c2) from tab;
--#
-- source: t/type_blob.test:705
select max(c2) from tab;
--#
-- source: t/type_blob.test:707
select std(c2) from tab;
--#
-- source: t/type_blob.test:710
drop table tab;
--#
-- source: t/type_blob.test:712
set @g1 = 1;
--#
-- source: t/type_blob.test:713
set @g2 = 2;
--#
-- source: t/type_blob.test:714
select @g1 < @g2;
--#
-- source: t/type_blob.test:715
select @g1 = @g2;
--#
-- source: t/type_blob.test:716
select @g1 > @g2;
--#
-- source: t/type_blob.test:717
select @g1 + @g2;
--#
-- source: t/type_blob.test:720
SET @g2 = ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:721
select @g1=ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:725
select @g1+ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:727
select @g1-ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:729
select @g1*ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:731
select @g1/ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:733
select @g1%ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:735
select 42 / ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)');
--#
-- source: t/type_blob.test:737
select 42 + ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)');
--#
-- source: t/type_blob.test:739
select -(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:742
select @g1 > ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:744
select @g1 >= ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:746
select @g1 < ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:748
select @g1 <= ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:749
select @g1 = ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:750
select @g1 != ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:752
select @g1 between @g1 and ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:754
select least(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'),
             ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:757
select greatest(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'),
                ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:763
select abs(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:765
select acos(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:767
select asin(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:769
select atan(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:771
select atan2(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:773
select ceil(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:775
select ceiling(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:777
select conv(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'), 2, 10);
--#
-- source: t/type_blob.test:779
select cos(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:781
select cot(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:783
select crc32(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:785
select degrees(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:787
select exp(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:789
select floor(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:791
select format(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'), 5);
--#
-- source: t/type_blob.test:793
select hex(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:795
select ln(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:797
select log(2, ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:799
select log2(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:801
select log10(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:803
select mod(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'), 7);
--#
-- source: t/type_blob.test:805
select pow(2, ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:807
select power(2, ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:809
select radians(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:811
select rand(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:813
select round(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:815
select sign(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:817
select sin(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:819
select sqrt(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:821
select tan(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/type_blob.test:823
select truncate(ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'),0);
--#
-- source: t/type_blob.test:828
select @g1=@g2;
--#
-- source: t/type_blob.test:830
set @g1 = 'abc';
--#
-- source: t/type_blob.test:831
set @g2 = 'def';
--#
-- source: t/type_blob.test:836
SET @g3 = ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');
--#
-- source: t/type_blob.test:839
select @g1 > @g3;
--#
-- source: t/type_blob.test:847
CREATE TABLE t1(a LONGBLOB NOT NULL) engine=innodb default charset=latin1;
--#
-- source: t/type_blob.test:848
INSERT INTO t1 VALUES (''),(''),(''),('');
--#
-- source: t/type_blob.test:849
CREATE TABLE t2 (b LONGTEXT) engine=innodb default charset=latin1;
--#
-- source: t/type_blob.test:850
INSERT INTO t2 VALUES ('a');
--#
-- source: t/type_blob.test:861
CREATE TABLE t1 (c1 INTEGER PRIMARY KEY, c2 TEXT, c3 INTEGER);
--#
-- source: t/type_blob.test:863
INSERT INTO t1(c1) VALUES(0);
--#
-- source: t/type_blob.test:865
INSERT INTO t1(c1) VALUES(0) ON DUPLICATE KEY
UPDATE c2 = VALUES(c2), c3 = NULL;
--#
-- source: t/type_blob_myisam.test:17
create table t1 (a text, unique (a(2100))) engine=myisam;
--#
-- source: t/type_blob_myisam.test:18
create table t1 (a text, key (a(2100))) engine=myisam;
--#
-- source: t/type_date.test:8
create table t1 (a char(16), b date, c datetime);
--#
-- source: t/type_date.test:9
insert into t1 SET a='test 2000-01-01', b='2000-01-01', c='2000-01-01';
--#
-- source: t/type_date.test:10
select * from t1 where c = '2000-01-01';
--#
-- source: t/type_date.test:11
select * from t1 where b = '2000-01-01';
--#
-- source: t/type_date.test:18
CREATE TABLE t1 (name char(6),cdate date);
--#
-- source: t/type_date.test:19
INSERT INTO t1 VALUES ('name1','1998-01-01');
--#
-- source: t/type_date.test:20
INSERT INTO t1 VALUES ('name2','1998-01-01');
--#
-- source: t/type_date.test:21
INSERT INTO t1 VALUES ('name1','1998-01-02');
--#
-- source: t/type_date.test:22
INSERT INTO t1 VALUES ('name2','1998-01-02');
--#
-- source: t/type_date.test:23
CREATE TABLE t2 (cdate date, note char(6));
--#
-- source: t/type_date.test:24
INSERT INTO t2 VALUES ('1998-01-01','note01');
--#
-- source: t/type_date.test:25
INSERT INTO t2 VALUES ('1998-01-02','note02');
--#
-- source: t/type_date.test:27
select name,t1.cdate,note from t1,t2 where t1.cdate=t2.cdate and t1.cdate='1998-01-01';
--#
-- source: t/type_date.test:34
CREATE TABLE t1 ( datum DATE );
--#
-- source: t/type_date.test:35
INSERT INTO t1 VALUES ( "2000-1-1" );
--#
-- source: t/type_date.test:36
INSERT INTO t1 VALUES ( "2000-1-2" );
--#
-- source: t/type_date.test:37
INSERT INTO t1 VALUES ( "2000-1-3" );
--#
-- source: t/type_date.test:38
INSERT INTO t1 VALUES ( "2000-1-4" );
--#
-- source: t/type_date.test:39
INSERT INTO t1 VALUES ( "2000-1-5" );
--#
-- source: t/type_date.test:40
SELECT * FROM t1 WHERE datum BETWEEN cast("2000-1-2" as date) AND cast("2000-1-4" as date);
--#
-- source: t/type_date.test:41
SELECT * FROM t1 WHERE datum BETWEEN cast("2000-1-2" as date) AND datum - INTERVAL 100 DAY;
--#
-- source: t/type_date.test:48
CREATE TABLE t1 (
  user_id char(10),
  summa int(11),
  rdate date
);
--#
-- source: t/type_date.test:53
INSERT INTO t1 VALUES ('aaa',100,'1998-01-01');
--#
-- source: t/type_date.test:54
INSERT INTO t1 VALUES ('aaa',200,'1998-01-03');
--#
-- source: t/type_date.test:55
INSERT INTO t1 VALUES ('bbb',50,'1998-01-02');
--#
-- source: t/type_date.test:56
INSERT INTO t1 VALUES ('bbb',200,'1998-01-04');
--#
-- source: t/type_date.test:57
select max(rdate) as s from t1 where rdate < '1998-01-03' having s> "1998-01-01";
--#
-- source: t/type_date.test:58
select max(rdate) as s from t1 having s="1998-01-04";
--#
-- source: t/type_date.test:59
select max(rdate+0) as s from t1 having s="19980104";
--#
-- source: t/type_date.test:66
create table t1 (date date);
--#
-- source: t/type_date.test:67
insert into t1 values ("2000-08-10"),("2000-08-11");
--#
-- source: t/type_date.test:68
select date_add(date,INTERVAL 1 DAY),date_add(date,INTERVAL 1 SECOND) from t1;
--#
-- source: t/type_date.test:75
CREATE TABLE t1(AFIELD INT);
--#
-- source: t/type_date.test:77
CREATE TABLE t2(GMT  VARCHAR(32));
--#
-- source: t/type_date.test:78
INSERT INTO t2 VALUES('GMT-0800');
--#
-- source: t/type_date.test:80
SELECT DATE_FORMAT("2002-03-06 10:11:12", CONCAT('%a, %d %M %Y %H:%i:%s ', t2.GMT))
FROM t1, t2 GROUP BY t1.AFIELD;
--#
-- source: t/type_date.test:83
SELECT DATE_FORMAT("2002-03-06 10:11:12", CONCAT('%a, %d %M %Y %H:%i:%s ', t2.GMT)),
       DATE_FORMAT("2002-03-06 10:11:12", CONCAT('%a, %d %M %Y %H:%i:%s ', t2.GMT))
FROM t1,t2 GROUP BY t1.AFIELD;
--#
-- source: t/type_date.test:93
CREATE TABLE t1 (f1 time default NULL, f2 time default NULL);
--#
-- source: t/type_date.test:94
INSERT INTO t1 (f1, f2) VALUES ('09:00', '12:00');
--#
-- source: t/type_date.test:95
SELECT DATE_FORMAT(f1, "%l.%i %p") , DATE_FORMAT(f2, "%l.%i %p") FROM t1;
--#
-- source: t/type_date.test:104
CREATE TABLE t2 (f2 VARCHAR(8));
--#
-- source: t/type_date.test:105
CREATE TABLE t3 (f2 CHAR(8));
--#
-- source: t/type_date.test:107
INSERT INTO t1 VALUES ('1978-11-26');
--#
-- source: t/type_date.test:108
INSERT INTO t2 SELECT f1+0 FROM t1;
--#
-- source: t/type_date.test:109
INSERT INTO t2 SELECT f1+0 FROM t1 UNION SELECT f1+0 FROM t1;
--#
-- source: t/type_date.test:110
INSERT INTO t3 SELECT f1+0 FROM t1;
--#
-- source: t/type_date.test:111
INSERT INTO t3 SELECT f1+0 FROM t1 UNION SELECT f1+0 FROM t1;
--#
-- source: t/type_date.test:119
CREATE TABLE t1 (y YEAR);
--#
-- source: t/type_date.test:120
INSERT IGNORE INTO t1 VALUES ('abc');
--#
-- source: t/type_date.test:127
create table t1(start_date date, end_date date);
--#
-- source: t/type_date.test:128
insert into t1 values ('2000-01-01','2000-01-02');
--#
-- source: t/type_date.test:129
select 1 from t1 where cast('2000-01-01 12:01:01' as datetime) between start_date and end_date;
--#
-- source: t/type_date.test:137
select @d:=1111;
--#
-- source: t/type_date.test:138
select year(@d), month(@d), day(@d), cast(@d as date);
--#
-- source: t/type_date.test:139
select @d:=011111;
--#
-- source: t/type_date.test:141
select @d:=1311;
--#
-- source: t/type_date.test:143
create table t1 (d  date , dt datetime , ts timestamp);
--#
-- source: t/type_date.test:144
insert ignore into t1 values (9912101,9912101,9912101);
--#
-- source: t/type_date.test:145
insert into t1 values (11111,11111,11111);
--#
-- source: t/type_date.test:152
SET sql_mode='STRICT_TRANS_TABLES';
--#
-- source: t/type_date.test:160
SELECT str_to_date( '', a ) FROM t1;
--#
-- source: t/type_date.test:168
CREATE TABLE t1 (a DATE, b INT, PRIMARY KEY (a,b));
--#
-- source: t/type_date.test:181
INSERT INTO t1 VALUES (DATE(NOW()), 1);
--#
-- source: t/type_date.test:182
SELECT COUNT(*) FROM t1 WHERE a = NOW();
--#
-- source: t/type_date.test:184
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a = NOW();
--#
-- source: t/type_date.test:185
INSERT INTO t1 VALUES (DATE(NOW()), 2);
--#
-- source: t/type_date.test:190
SELECT COUNT(*) FROM t1 WHERE a = NOW() AND b = 1;
--#
-- source: t/type_date.test:191
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a = NOW() AND b = 1;
--#
-- source: t/type_date.test:205
CREATE TABLE t2 (a DATE);
--#
-- source: t/type_date.test:206
CREATE INDEX i ON t1 (a);
--#
-- source: t/type_date.test:207
INSERT IGNORE INTO t1 VALUES ('0000-00-00'),('0000-00-00');
--#
-- source: t/type_date.test:208
INSERT IGNORE INTO t2 VALUES ('0000-00-00'),('0000-00-00');
--#
-- source: t/type_date.test:210
SELECT * FROM t1 WHERE a = '0000-00-00';
--#
-- source: t/type_date.test:211
SELECT * FROM t2 WHERE a = '0000-00-00';
--#
-- source: t/type_date.test:212
SET SQL_MODE=TRADITIONAL;
--#
-- source: t/type_date.test:214
EXPLAIN SELECT * FROM t1 WHERE a = '0000-00-00';
--#
-- source: t/type_date.test:220
INSERT INTO t1 VALUES ('0000-00-00');
--#
-- source: t/type_date.test:232
INSERT IGNORE INTO t1 VALUES ('1000-00-00'),('1000-00-00');
--#
-- source: t/type_date.test:233
INSERT IGNORE INTO t2 VALUES ('1000-00-00'),('1000-00-00');
--#
-- source: t/type_date.test:234
SELECT * FROM t1 WHERE a = '1000-00-00';
--#
-- source: t/type_date.test:235
SELECT * FROM t2 WHERE a = '1000-00-00';
--#
-- source: t/type_date.test:238
EXPLAIN SELECT * FROM t1 WHERE a = '1000-00-00';
--#
-- source: t/type_date.test:244
INSERT INTO t1 VALUES ('1000-00-00');
--#
-- source: t/type_date.test:252
CREATE TABLE t1 SELECT curdate() AS f1;
--#
-- source: t/type_date.test:253
SELECT hour(f1), minute(f1), second(f1) FROM t1;
--#
-- source: t/type_date.test:261
create table t1 (a date, primary key (a))engine=memory;
--#
-- source: t/type_date.test:262
insert into t1 values ('0000-01-01'), ('0000-00-01'), ('0001-01-01');
--#
-- source: t/type_date.test:263
select * from t1 where a between '0000-00-01' and '0000-00-02';
--#
-- source: t/type_date.test:270
CREATE TABLE t1 ( the_date DATE, the_time TIME );
--#
-- source: t/type_date.test:271
INSERT INTO t1 VALUES ( '2010-01-01', '01:01:01' );
--#
-- source: t/type_date.test:273
SELECT * FROM t1 t11 JOIN t1 t12 ON addtime( t11.the_date, t11.the_time ) = 
                                    addtime( t12.the_date, t12.the_time );
--#
-- source: t/type_date.test:277
SELECT * FROM t1 JOIN v1 ON addtime( t1.the_date, t1.the_time ) = 
                            addtime( v1.the_date, v1.the_time );
--#
-- source: t/type_date.test:280
SELECT * FROM t1 JOIN v1 ON addtime( t1.the_date, t1.the_time ) = 
                            addtime( cast(v1.the_date AS DATETIME), v1.the_time );
--#
-- source: t/type_date.test:290
CREATE TABLE t1(a DATE, b YEAR, KEY(a));
--#
-- source: t/type_date.test:291
INSERT INTO t1 VALUES ('2011-01-01',2011);
--#
-- source: t/type_date.test:293
SELECT b = CONVERT(a, DATE) FROM t1;
--#
-- source: t/type_date.test:294
SELECT b = (SELECT CONVERT(a, DATE) FROM t1 GROUP BY a) FROM t1;
--#
-- source: t/type_date.test:295
SELECT b = CONVERT((SELECT CONVERT(a, DATE) FROM t1 GROUP BY a), DATE) FROM t1;
--#
-- source: t/type_date.test:306
SELECT 1 FROM (SELECT LAST_DAY('0')) a;
--#
-- source: t/type_date.test:307
SELECT 1 FROM (SELECT MAKEDATE(2011,0)) a;
--#
-- source: t/type_date.test:309
CREATE TABLE t1 AS
  SELECT LAST_DAY('1970-01-01') AS f1,
         MAKEDATE(1970, 1)      AS f2;
--#
-- source: t/type_date.test:320
set @a=(select min(makedate('111','1'))) ;
--#
-- source: t/type_date.test:329
INSERT INTO t1 VALUES ('2001-01-01 23:59:59.4');
--#
-- source: t/type_date.test:331
INSERT INTO t1 VALUES (20010101235959.4);
--#
-- source: t/type_date.test:342
INSERT INTO t1 VALUES ('2001-01-01 23:59:59.9');
--#
-- source: t/type_date.test:344
INSERT INTO t1 VALUES (20010101235959.9);
--#
-- source: t/type_date.test:357
CREATE TABLE t1 (a DECIMAL(23,4));
--#
-- source: t/type_date.test:358
INSERT INTO t1 VALUES (NULL),(101010.9999),(-101010.9999);
--#
-- source: t/type_date.test:359
SELECT a, CAST(a AS DATE) FROM t1;
--#
-- source: t/type_date.test:365
SELECT CAST(CASE WHEN 0 THEN '2001-01-01' END AS DATE);
--#
-- source: t/type_date.test:379
SELECT COALESCE(DATE(NULL));
--#
-- source: t/type_date.test:384
SELECT CAST(LEAST(DATE(NULL), DATE(NULL)) AS CHAR);
--#
-- source: t/type_date.test:389
SELECT CAST(LEAST(20010101,20020202) AS DATE);
--#
-- source: t/type_date.test:394
SELECT CAST(SUM(0) AS DATETIME);
--#
-- source: t/type_date.test:395
SELECT CAST(SUM(0 + 0e0) AS DATETIME);
--#
-- source: t/type_date.test:396
SET timestamp=1322115004;
--#
-- source: t/type_date.test:397
SELECT CAST(UNIX_TIMESTAMP() AS DATE);
--#
-- source: t/type_date.test:403
SELECT DATE(20110512154559.6 + 0e0);
--#
-- source: t/type_date.test:408
SELECT DATE(NAME_CONST('a', 0));
--#
-- source: t/type_date.test:413
SET timestamp=UNIX_TIMESTAMP('2011-11-24');
--#
-- source: t/type_date.test:416
SELECT DATE(MIN(a)) FROM t1;
--#
-- source: t/type_date.test:425
CREATE TABLE t1(a INT) ENGINE=InnoDB;
--#
-- source: t/type_date.test:426
CREATE TABLE t2(b CHAR(19));
--#
-- source: t/type_date.test:428
INSERT INTO t2 VALUES('0000-00-00 00:00:00');
--#
-- source: t/type_date.test:429
SELECT * FROM t1 WHERE LAST_DAY('0000-00-00 00:00:00') IS NULL;
--#
-- source: t/type_date.test:430
SELECT * FROM t1 WHERE
LAST_DAY((SELECT b FROM t2 WHERE b = '0000-00-00 00:00:00')) IS NULL;
--#
-- source: t/type_date.test:444
SET @@sql_mode='NO_ZERO_DATE,STRICT_ALL_TABLES';
--#
-- source: t/type_date.test:446
CREATE TABLE t1 (c1 DATE DEFAULT 0);
--#
-- source: t/type_date.test:448
CREATE TABLE t1 (c1 DATE DEFAULT '0000-00-00');
--#
-- source: t/type_date.test:449
SET @@sql_mode='NO_ZERO_IN_DATE,STRICT_ALL_TABLES';
--#
-- source: t/type_date.test:451
CREATE TABLE t1 (c1 DATE DEFAULT '2012-02-00');
--#
-- source: t/type_date.test:454
SET @@sql_mode='NO_ZERO_DATE';
--#
-- source: t/type_date.test:456
CREATE TABLE t2 (c1 DATE DEFAULT '0000-00-00');
--#
-- source: t/type_date.test:457
SET @@sql_mode='NO_ZERO_IN_DATE';
--#
-- source: t/type_date.test:458
CREATE TABLE t3 (c1 DATE DEFAULT '2012-02-00');
--#
-- source: t/type_date.test:472
ALTER TABLE t1 ADD c2 DATE DEFAULT 0;
--#
-- source: t/type_date.test:474
ALTER TABLE t1 ADD c2 DATE DEFAULT '0000-00-00';
--#
-- source: t/type_date.test:477
ALTER TABLE t1 ADD c2 DATE DEFAULT '2012-02-00';
--#
-- source: t/type_date.test:482
ALTER TABLE t1 ADD c3 DATE DEFAULT '0000-00-00';
--#
-- source: t/type_date.test:484
ALTER TABLE t1 ADD c4 DATE DEFAULT '2012-02-00';
--#
-- source: t/type_date.test:509
set @d_str = '2020-01-01';
--#
-- source: t/type_date.test:510
set @t_str = '01:01:01';
--#
-- source: t/type_date.test:511
set @dt_str = '2020-01-01 01:01:01';
--#
-- source: t/type_date.test:512
set @dt_tz = '2020-01-01 01:01:01+03:00';
--#
-- source: t/type_date.test:513
set @d_int = 20200101;
--#
-- source: t/type_date.test:514
set @t_int = 010101;
--#
-- source: t/type_date.test:515
set @dt_int = 20200101010101;
--#
-- source: t/type_date.test:516
set @d_dec = 20200101.0;
--#
-- source: t/type_date.test:517
set @t_dec = 010101.0;
--#
-- source: t/type_date.test:518
set @dt_dec = 20200101010101.0;
--#
-- source: t/type_date.test:519
set @d_flt = 20200101E0;
--#
-- source: t/type_date.test:520
set @t_flt = 010101E0;
--#
-- source: t/type_date.test:521
set @dt_flt = 20200101010101E0;
--#
-- source: t/type_date.test:532
prepare stmt from "SELECT DATE'2020-01-01' = ?";
--#
-- source: t/type_date.test:533
execute stmt using @d_str;
--#
-- source: t/type_date.test:535
execute stmt using @t_str;
--#
-- source: t/type_date.test:537
execute stmt using @dt_str;
--#
-- source: t/type_date.test:539
execute stmt using @dt_tz;
--#
-- source: t/type_date.test:541
execute stmt using @d_int;
--#
-- source: t/type_date.test:543
execute stmt using @t_int;
--#
-- source: t/type_date.test:545
execute stmt using @dt_int;
--#
-- source: t/type_date.test:547
execute stmt using @d_dec;
--#
-- source: t/type_date.test:549
execute stmt using @t_dec;
--#
-- source: t/type_date.test:551
execute stmt using @dt_dec;
--#
-- source: t/type_date.test:553
execute stmt using @d_flt;
--#
-- source: t/type_date.test:555
execute stmt using @t_flt;
--#
-- source: t/type_date.test:557
execute stmt using @dt_flt;
--#
-- source: t/type_date.test:562
CREATE TABLE dt(dt DATETIME);
--#
-- source: t/type_date.test:563
INSERT INTO dt VALUES('2021-10-10 23:00:00.123456+01:00');
--#
-- source: t/type_date.test:565
CREATE TABLE d(d DATE);
--#
-- source: t/type_date.test:567
INSERT INTO d VALUES('2021-10-10 23:00:00.123456+01:00');
--#
-- source: t/type_date.test:568
INSERT INTO d SELECT * FROM dt;
--#
-- source: t/type_date.test:570
prepare s from "INSERT INTO d VALUES(?)";
--#
-- source: t/type_date.test:571
set @t='2021-10-10 23:00:00.123456+01:00';
--#
-- source: t/type_date.test:574
SELECT * FROM d;
--#
-- source: t/type_date.test:576
DROP TABLE d, dt;
--#
-- source: t/type_date.test:584
INSERT INTO t VALUES ('2023-1-1'), ('2023-01-01');
--#
-- source: t/type_date.test:596
INSERT INTO t VALUES
  ('2023-01-01', '2023-01-01'),
  ('2023-01-01', '2023-1-1'),
  ('2023-1-1',   '2023-01-01'),
  ('2023-1-1',   '2023-1-1');
--#
-- source: t/type_date.test:615
CREATE TABLE t(a DATE, KEY(a));
--#
-- source: t/type_date.test:616
INSERT INTO t VALUES ('2023-03-15');
--#
-- source: t/type_date.test:617
SET timestamp = UNIX_TIMESTAMP('2023-03-15 01:02:03');
--#
-- source: t/type_date.test:618
SELECT * FROM t WHERE a = CURRENT_TIME;
--#
-- source: t/type_date.test:619
SELECT * FROM t WHERE a = CURRENT_TIMESTAMP;
--#
-- source: t/type_date.test:620
SELECT * FROM t WHERE a = CURRENT_DATE;
--#
-- source: t/type_date.test:630
SELECT IFNULL(LAST_DAY('201:34:36.298754'), FROM_DAYS(0)) AS c;
--#
-- source: t/type_date.test:636
CREATE TABLE t1(d DATE, vc VARCHAR(10));
--#
-- source: t/type_date.test:640
SELECT d
FROM t1 AS ot
WHERE EXISTS (SELECT it.d
              FROM t1 AS it
              WHERE LEAST(it.d, it.vc) <= ot.vc
             );
--#
-- source: t/type_date.test:654
CREATE TABLE dates (d DATE);
--#
-- source: t/type_date.test:655
CREATE TABLE times (t TIME);
--#
-- source: t/type_date.test:657
SELECT * FROM dates WHERE d >= d AND d = '1994-02-15';
--#
-- source: t/type_date.test:659
SELECT * FROM times WHERE t >= t AND t = '11:12:13';
--#
-- source: t/type_date.test:661
DROP TABLE dates, times;
--#
-- source: t/type_date.test:667
SELECT TO_DAYS(FROM_DAYS(6) + INTERVAL 1933116476 SECOND_MICROSECOND);
--#
-- source: t/type_date.test:676
CREATE TABLE t2(i BIGINT);
--#
-- source: t/type_date.test:677
INSERT INTO t2(i) SELECT d FROM t1;
--#
-- source: t/type_date.test:680
ALTER TABLE t1 ADD gcv BIGINT AS (d), ADD gcs BIGINT AS (d) STORED;
--#
-- source: t/type_date.test:703
CREATE TABLE t1(a DATE, b BIGINT, c BIGINT);
--#
-- source: t/type_date.test:706
UPDATE t1 SET b = a, c = CAST(a AS SIGNED);
--#
-- source: t/type_date.test:708
SELECT a, b, c, a + 1 FROM t1;
--#
-- source: t/type_date.test:717
set sql_mode = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,ALLOW_INVALID_DATES';
--#
-- source: t/type_date.test:719
SELECT DATE '2014-02-31';
--#
-- source: t/type_date.test:721
SELECT DATE '2014-01-31';
--#
-- source: t/type_date.test:733
set sql_mode = DEFAULT;
--#
-- source: t/type_date.test:740
SELECT STR_TO_DATE(EXP(11463), '%S  %S   ');
--#
-- source: t/type_date.test:742
SELECT STR_TO_DATE(COT(IS_IPV6(UUID_TO_BIN(UUID()))), COMPRESS('_&?_[$'));
--#
-- source: t/type_date.test:743
SET @a = NULL;
--#
-- source: t/type_date.test:744
SELECT STR_TO_DATE(COT(IS_UUID(@a)), 0x85);
--#
-- source: t/type_date.test:748
SELECT STR_TO_DATE(EXP(9223372036854775808), 1);
--#
-- source: t/type_date.test:758
SELECT CAST((FROM_DAYS(-9223372036854775807)) AS SIGNED INTEGER);
--#
-- source: t/type_date.test:760
SELECT INET6_NTOA((SELECT CONVERT(FROM_DAYS(-15050), SIGNED)));
--#
-- source: t/type_date.test:761
SELECT STD(CONVERT(FROM_DAYS("-479:27:44.090745"), SIGNED INTEGER));
--#
-- source: t/type_datetime.test:9
create table t1 (t datetime) ENGINE=InnoDB;
--#
-- source: t/type_datetime.test:10
insert ignore into t1 values (101),(691231),(700101),(991231),(10000101),(99991231),(101000000),(691231000000),(700101000000),(991231235959),(10000101000000),(99991231235959),(20030100000000),(20030000000000);
--#
-- source: t/type_datetime.test:12
delete from t1 where t > 0;
--#
-- source: t/type_datetime.test:16
insert ignore into t1 values("000101"),("691231"),("700101"),("991231"),("00000101"),("00010101"),("99991231"),("00101000000"),("691231000000"),("700101000000"),("991231235959"),("10000101000000"),("99991231235959"),("20030100000000"),("20030000000000");
--#
-- source: t/type_datetime.test:19
insert into t1 values ("2003-003-03");
--#
-- source: t/type_datetime.test:22
insert into t1 values ("20030102T131415"),("2001-01-01T01:01:01"), ("2001-1-1T1:01:01");
--#
-- source: t/type_datetime.test:27
insert ignore into t1 values("2003-0303 12:13:14");
--#
-- source: t/type_datetime.test:35
CREATE TABLE t1 (a timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, b date, c time, d datetime);
--#
-- source: t/type_datetime.test:36
insert into t1 (b,c,d) values(now(),curtime(),now());
--#
-- source: t/type_datetime.test:37
select date_format(a,"%Y-%m-%d")=b,right(a+0,6)=c+0,a=d+0 from t1;
--#
-- source: t/type_datetime.test:44
CREATE TABLE t1 (a datetime not null);
--#
-- source: t/type_datetime.test:53
create table t1 (id int, dt datetime);
--#
-- source: t/type_datetime.test:54
insert into t1 values (1,"2001-08-14 00:00:00"),(2,"2001-08-15 00:00:00"),(3,"2001-08-16 00:00:00"),(4,"2003-09-15 01:20:30");
--#
-- source: t/type_datetime.test:55
select * from t1 where dt='2001-08-14 00:00:00' and dt =  if(id=1,'2001-08-14 00:00:00','1999-08-15');
--#
-- source: t/type_datetime.test:56
create index dt on t1 (dt);
--#
-- source: t/type_datetime.test:57
select * from t1 where dt > 20021020;
--#
-- source: t/type_datetime.test:58
select * from t1 ignore index (dt) where dt > 20021020;
--#
-- source: t/type_datetime.test:66
create table t1 (t datetime);
--#
-- source: t/type_datetime.test:67
insert into t1 values (20030102030460),(20030102036301),(20030102240401),
                      (20030132030401),(20031302030401),(100001202030401);
--#
-- source: t/type_datetime.test:71
insert into t1 values
  ("2003-01-02 03:04:60"),("2003-01-02 03:63:01"),("2003-01-02 24:04:01"),
  ("2003-01-32 03:04:01"),("2003-13-02 03:04:01"), ("10000-12-02 03:04:00");
--#
-- source: t/type_datetime.test:76
insert into t1 values ("0000-00-00 00:00:00 some trailer"),("2003-01-01 00:00:00 some trailer");
--#
-- source: t/type_datetime.test:77
select * from t1 order by t;
--#
-- source: t/type_datetime.test:84
create table t1 (dt datetime);
--#
-- source: t/type_datetime.test:86
insert into t1 values ("12-00-00"), ("00-00-00 01:00:00");
--#
-- source: t/type_datetime.test:88
insert into t1 values ("00-00-00"), ("00-00-00 00:00:00");
--#
-- source: t/type_datetime.test:95
select cast('2006-12-05 22:10:10' as datetime) + 0;
--#
-- source: t/type_datetime.test:103
CREATE TABLE t1(a DATETIME NOT NULL);
--#
-- source: t/type_datetime.test:104
INSERT INTO t1 VALUES ('20060606155555');
--#
-- source: t/type_datetime.test:105
SELECT a FROM t1 WHERE a=(SELECT MAX(a) FROM t1) AND (a="20060606155555");
--#
-- source: t/type_datetime.test:106
PREPARE s FROM 'SELECT a FROM t1 WHERE a=(SELECT MAX(a) FROM t1) AND (a="20060606155555")';
--#
-- source: t/type_datetime.test:108
DROP PREPARE s;
--#
-- source: t/type_datetime.test:115
SELECT CAST(CAST('2006-08-10' AS DATE) AS DECIMAL(20,6));
--#
-- source: t/type_datetime.test:116
SELECT CAST(CAST('2006-08-10 10:11:12' AS DATETIME) AS DECIMAL(20,6));
--#
-- source: t/type_datetime.test:117
SELECT CAST(CAST('2006-08-10 10:11:12' AS DATETIME) + INTERVAL 14 MICROSECOND AS DECIMAL(20,6));
--#
-- source: t/type_datetime.test:118
SELECT CAST(CAST('10:11:12.098700' AS TIME) AS DECIMAL(20,6));
--#
-- source: t/type_datetime.test:126
create table t1 (da date default '1962-03-03 23:33:34', dt datetime default '1962-03-03');
--#
-- source: t/type_datetime.test:129
insert into t1 values ('2007-03-23 13:49:38','2007-03-23 13:49:38');
--#
-- source: t/type_datetime.test:132
insert into t1 set dt='2007-03-23 13:49:38',da=dt;
--#
-- source: t/type_datetime.test:135
insert into t1 values ('2007-03-32','2007-03-23 13:49:38');
--#
-- source: t/type_datetime.test:139
create table t1 (da date default '1962-03-32 23:33:34', dt datetime default '1962-03-03');
--#
-- source: t/type_datetime.test:141
create table t1 (t time default '916:00:00 a');
--#
-- source: t/type_datetime.test:142
set @@sql_mode= @org_mode;
--#
-- source: t/type_datetime.test:161
create table t1 (f1 date, f2 datetime, f3 timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP);
--#
-- source: t/type_datetime.test:162
insert into t1(f1) values(curdate());
--#
-- source: t/type_datetime.test:163
select curdate() < now(), f1 < now(), cast(f1 as date) < now() from t1;
--#
-- source: t/type_datetime.test:165
insert into t1 values('2001-01-01','2001-01-01 01:01:01','2001-01-01 01:01:01');
--#
-- source: t/type_datetime.test:166
insert into t1 values('2001-02-05','2001-02-05 00:00:00','2001-02-05 01:01:01');
--#
-- source: t/type_datetime.test:167
insert into t1 values('2001-03-10','2001-03-09 01:01:01','2001-03-10 01:01:01');
--#
-- source: t/type_datetime.test:168
insert into t1 values('2001-04-15','2001-04-15 00:00:00','2001-04-15 00:00:00');
--#
-- source: t/type_datetime.test:169
insert into t1 values('2001-05-20','2001-05-20 01:01:01','2001-05-20 01:01:01');
--#
-- source: t/type_datetime.test:170
select f1, f3 from t1 where f1 >= '2001-02-05 00:00:00' and f3 <= '2001-04-15';
--#
-- source: t/type_datetime.test:171
select f1, f3 from t1 where f1 >= '2001-2-5 0:0:0' and f2 <= '2001-4-15';
--#
-- source: t/type_datetime.test:172
select f1, f2 from t1 where if(1, f1, 0) >= f2;
--#
-- source: t/type_datetime.test:173
select 1 from dual where cast('2001-1-1 2:3:4' as date) = cast('2001-01-01' as datetime);
--#
-- source: t/type_datetime.test:174
select f1, f2, f1 > f2, f1 = f2, f1 < f2 from t1;
--#
-- source: t/type_datetime.test:186
select f2 from t1 where f2 between '2001-2-5' and '01-04-14';
--#
-- source: t/type_datetime.test:187
select f1, f2, f3 from t1 where f1 between f2 and f3;
--#
-- source: t/type_datetime.test:188
select f1, f2, f3 from t1 where cast(f1 as datetime) between f2 and
  cast(f3 as date);
--#
-- source: t/type_datetime.test:190
select f2 from t1 where '2001-04-10 12:34:56' between f2 and '01-05-01';
--#
-- source: t/type_datetime.test:191
select f2, f3 from t1 where '01-03-10' between f2 and f3;
--#
-- source: t/type_datetime.test:192
select f2 from t1 where DATE(f2) between "2001-4-15" AND "01-4-15";
--#
-- source: t/type_datetime.test:200
insert into t1 values('01-01-01'),('01-01-02'),('01-01-03');
--#
-- source: t/type_datetime.test:202
select * from t1 where f1 in ('01-01-01','2001-01-02','2001-01-03 00:00:00');
--#
-- source: t/type_datetime.test:203
create table t2(f2 datetime);
--#
-- source: t/type_datetime.test:204
insert into t2 values('01-01-01 00:00:00'),('01-02-03 12:34:56'),('02-04-06 11:22:33');
--#
-- source: t/type_datetime.test:206
select * from t2 where f2 in ('01-01-01','01-02-03 12:34:56','01-02-03');
--#
-- source: t/type_datetime.test:208
select * from t1,t2 where '01-01-02' in (f1, cast(f2 as date));
--#
-- source: t/type_datetime.test:210
select * from t1,t2 where '01-01-01' in (f1, '01-02-03');
--#
-- source: t/type_datetime.test:212
select * from t1,t2 where if(1,'01-02-03 12:34:56','') in (f1, f2);
--#
-- source: t/type_datetime.test:213
create table t3(f3 varchar(20));
--#
-- source: t/type_datetime.test:216
select * from t2,t3 where f2 in (f3,'03-04-05');
--#
-- source: t/type_datetime.test:218
select f1,f2,f3 from t1,t2,t3 where (f1,'1') in ((f2,'1'),(f3,'1')) order by f1,f2,f3;
--#
-- source: t/type_datetime.test:220
select f1 from t1 where ('1',f1) in (('1','01-01-01'),('1','2001-1-1 0:0:0'),('1','02-02-02'));
--#
-- source: t/type_datetime.test:226
select least(cast('01-01-01' as date), '01-01-02');
--#
-- source: t/type_datetime.test:227
select greatest(cast('01-01-01' as date), '01-01-02');
--#
-- source: t/type_datetime.test:228
select least(cast('01-01-01' as date), '01-01-02') + 0;
--#
-- source: t/type_datetime.test:229
select greatest(cast('01-01-01' as date), '01-01-02') + 0;
--#
-- source: t/type_datetime.test:230
select least(cast('01-01-01' as datetime), '01-01-02') + 0;
--#
-- source: t/type_datetime.test:231
select cast(least(cast('01-01-01' as datetime), '01-01-02') as signed);
--#
-- source: t/type_datetime.test:232
select cast(least(cast('01-01-01' as datetime), '01-01-02') as decimal(16,2));
--#
-- source: t/type_datetime.test:234
DROP PROCEDURE IF EXISTS test27759 ;
--#
-- source: t/type_datetime_myisam.test:7
CREATE TABLE `t1` (
  `date` datetime NOT NULL default '0000-00-00 00:00:00',
  `numfacture` int(6) unsigned NOT NULL default '0',
  `expedition` datetime NOT NULL default '0000-00-00 00:00:00',
  PRIMARY KEY  (`numfacture`),
  KEY `date` (`date`),
  KEY `expedition` (`expedition`)
) ENGINE=MyISAM;
--#
-- source: t/type_datetime_myisam.test:15
INSERT INTO t1 (expedition) VALUES ('0001-00-00 00:00:00');
--#
-- source: t/type_datetime_myisam.test:16
SELECT * FROM t1 WHERE expedition='0001-00-00 00:00:00';
--#
-- source: t/type_datetime_myisam.test:17
INSERT INTO t1 (numfacture,expedition) VALUES ('1212','0001-00-00 00:00:00');
--#
-- source: t/type_datetime_myisam.test:19
EXPLAIN SELECT * FROM t1 WHERE expedition='0001-00-00 00:00:00';
--#
-- source: t/type_datetime_myisam.test:21
create table t1 (a datetime not null, b datetime not null);
--#
-- source: t/type_datetime_myisam.test:22
insert into t1 values (now(), now());
--#
-- source: t/type_datetime_myisam.test:24
select * from t1 where a is null or b is null;
--#
-- source: t/type_decimal.test:11
CREATE TABLE t1 (
   id int(11) NOT NULL auto_increment,
   datatype_id int(11) DEFAULT '0' NOT NULL,
   min_value decimal(20,10) DEFAULT '0.0000000000' NOT NULL,
   max_value decimal(20,10) DEFAULT '0.0000000000' NOT NULL,
   valuename varchar(20),
   forecolor int(11),
   backcolor int(11),
   PRIMARY KEY (id),
   UNIQUE datatype_id (datatype_id, min_value, max_value)
);
--#
-- source: t/type_decimal.test:25
INSERT INTO t1 VALUES ( '1', '4', '0.0000000000', '0.0000000000', 'Ei saja', '0', '16776960');
--#
-- source: t/type_decimal.test:26
INSERT INTO t1 VALUES ( '2', '4', '1.0000000000', '1.0000000000', 'Sajab', '16777215', '255');
--#
-- source: t/type_decimal.test:27
INSERT INTO t1 VALUES ( '3', '1', '2.0000000000', '49.0000000000', '', '0', '16777215');
--#
-- source: t/type_decimal.test:28
INSERT INTO t1 VALUES ( '60', '11', '0.0000000000', '0.0000000000', 'Rikkis', '16777215', '16711680');
--#
-- source: t/type_decimal.test:29
INSERT INTO t1 VALUES ( '4', '12', '1.0000000000', '1.0000000000', 'nork sadu', '65280', '14474460');
--#
-- source: t/type_decimal.test:30
INSERT INTO t1 VALUES ( '5', '12', '2.0000000000', '2.0000000000', 'keskmine sadu', '255', '14474460');
--#
-- source: t/type_decimal.test:31
INSERT INTO t1 VALUES ( '6', '12', '3.0000000000', '3.0000000000', 'tugev sadu', '127', '14474460');
--#
-- source: t/type_decimal.test:32
INSERT INTO t1 VALUES ( '43', '39', '6.0000000000', '6.0000000000', 'lobjakas', '13107327', '16763080');
--#
-- source: t/type_decimal.test:33
INSERT INTO t1 VALUES ( '40', '39', '2.0000000000', '2.0000000000', 'vihm', '8355839', '16777215');
--#
-- source: t/type_decimal.test:34
INSERT INTO t1 VALUES ( '53', '1', '-35.0000000000', '-5.0000000000', '', '0', '16777215');
--#
-- source: t/type_decimal.test:36
INSERT INTO t1 VALUES ( '12', '21', '21.0000000000', '21.0000000000', 'Kuiv', '13158600', '16777215');
--#
-- source: t/type_decimal.test:38
INSERT INTO t1 VALUES ( '14', '21', '22.0000000000', '22.0000000000', 'Niiske', '9869055', '16777215');
--#
-- source: t/type_decimal.test:41
INSERT INTO t1 VALUES ( '16', '21', '31.0000000000', '31.0000000000', 'Kuiv', '13158600', '16777215');
--#
-- source: t/type_decimal.test:42
INSERT INTO t1 VALUES ( '17', '21', '12.0000000000', '12.0000000000', 'Niiske', '9869055', '16777215');
--#
-- source: t/type_decimal.test:43
INSERT INTO t1 VALUES ( '18', '21', '32.0000000000', '32.0000000000', 'Niiske', '9869055', '16777215');
--#
-- source: t/type_decimal.test:45
INSERT INTO t1 VALUES ( '21', '21', '11.0000000000', '11.0000000000', 'Kuiv', '13158600', '16777215');
--#
-- source: t/type_decimal.test:46
INSERT INTO t1 VALUES ( '22', '33', '21.0000000000', '21.0000000000', 'Pilves, kuiv', '8355711', '12632256');
--#
-- source: t/type_decimal.test:48
INSERT INTO t1 VALUES ( '24', '33', '22.0000000000', '22.0000000000', 'Pilves, niiske', '8355711', '12632319');
--#
-- source: t/type_decimal.test:51
INSERT INTO t1 VALUES ( '26', '33', '31.0000000000', '31.0000000000', 'Selge, kuiv', '16777215', '12632256');
--#
-- source: t/type_decimal.test:52
INSERT INTO t1 VALUES ( '27', '33', '12.0000000000', '12.0000000000', 'Sajab, niiske', '0', '12632319');
--#
-- source: t/type_decimal.test:53
INSERT INTO t1 VALUES ( '28', '33', '32.0000000000', '32.0000000000', 'Selge, niiske', '16777215', '12632319');
--#
-- source: t/type_decimal.test:55
INSERT INTO t1 VALUES ( '31', '33', '11.0000000000', '11.0000000000', 'Sajab, kuiv', '0', '12632256');
--#
-- source: t/type_decimal.test:56
INSERT INTO t1 VALUES ( '32', '11', '1.0000000000', '1.0000000000', 'Korras', '16777215', '49152');
--#
-- source: t/type_decimal.test:58
INSERT INTO t1 VALUES ( '34', '21', '134.0000000000', '134.0000000000', 'Hoiatus, M+S!', '255', '13158600');
--#
-- source: t/type_decimal.test:62
INSERT INTO t1 VALUES ( '38', '21', '132.0000000000', '132.0000000000', 'Hoiatus, niiske!', '9869055', '13158600');
--#
-- source: t/type_decimal.test:63
INSERT INTO t1 VALUES ( '39', '39', '1.0000000000', '1.0000000000', 'ei saja', '11206570', '16777215');
--#
-- source: t/type_decimal.test:64
INSERT INTO t1 VALUES ( '44', '39', '4.0000000000', '5.0000000000', 'lumi', '16711680', '16763080');
--#
-- source: t/type_decimal.test:65
INSERT INTO t1 VALUES ( '45', '12', '0.0000000000', '0.0000000000', '', '16777215', '14474460');
--#
-- source: t/type_decimal.test:66
INSERT INTO t1 VALUES ( '46', '39', '8.0000000000', '8.0000000000', 'rahe', '9830400', '16763080');
--#
-- source: t/type_decimal.test:68
INSERT INTO t1 VALUES ( '48', '39', '7.0000000000', '7.0000000000', 'lumetuisk', '7209070', '16763080');
--#
-- source: t/type_decimal.test:69
INSERT INTO t1 VALUES ( '142', '15', '2.0000000000', '49.0000000000', '', '0', '16777215');
--#
-- source: t/type_decimal.test:70
INSERT INTO t1 VALUES ( '52', '1', '-4.9000000000', '-0.1000000000', '', '0', '15774720');
--#
-- source: t/type_decimal.test:71
INSERT INTO t1 VALUES ( '141', '15', '-4.9000000000', '-0.1000000000', '', '0', '15774720');
--#
-- source: t/type_decimal.test:72
INSERT INTO t1 VALUES ( '55', '8', '0.0000000000', '0.0000000000', '', '0', '16777215');
--#
-- source: t/type_decimal.test:73
INSERT INTO t1 VALUES ( '56', '8', '0.0100000000', '0.1000000000', '', '0', '16770560');
--#
-- source: t/type_decimal.test:74
INSERT INTO t1 VALUES ( '57', '8', '0.1100000000', '25.0000000000', '', '0', '15774720');
--#
-- source: t/type_decimal.test:75
INSERT INTO t1 VALUES ( '58', '2', '90.0000000000', '94.9000000000', '', NULL, '16770560');
--#
-- source: t/type_decimal.test:76
INSERT INTO t1 VALUES ( '59', '6', '0.0000000000', '360.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:77
INSERT INTO t1 VALUES ( '61', '21', '38.0000000000', '38.0000000000', 'Niiske', '9869055', '16777215');
--#
-- source: t/type_decimal.test:78
INSERT INTO t1 VALUES ( '62', '38', '500.0000000000', '999.0000000000', '', '0', '16770560');
--#
-- source: t/type_decimal.test:79
INSERT INTO t1 VALUES ( '63', '38', '1000.0000000000', '2000.0000000000', '', '0', '16777215');
--#
-- source: t/type_decimal.test:80
INSERT INTO t1 VALUES ( '64', '17', '0.0000000000', '0.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:81
INSERT INTO t1 VALUES ( '65', '17', '0.1000000000', '10.0000000000', '', NULL, '16770560');
--#
-- source: t/type_decimal.test:82
INSERT INTO t1 VALUES ( '67', '21', '412.0000000000', '412.0000000000', 'Niiske', '9869055', '16777215');
--#
-- source: t/type_decimal.test:85
INSERT INTO t1 VALUES ( '70', '21', '416.0000000000', '416.0000000000', 'Lumine!', '16711680', '11842740');
--#
-- source: t/type_decimal.test:86
INSERT INTO t1 VALUES ( '71', '38', '0.0000000000', '499.0000000000', '', NULL, '16711680');
--#
-- source: t/type_decimal.test:87
INSERT INTO t1 VALUES ( '72', '22', '-49.0000000000', '49.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:88
INSERT INTO t1 VALUES ( '73', '13', '0.0000000000', '9.9000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:89
INSERT INTO t1 VALUES ( '74', '13', '10.0000000000', '14.9000000000', '', NULL, '16770560');
--#
-- source: t/type_decimal.test:90
INSERT INTO t1 VALUES ( '75', '7', '0.0000000000', '50.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:91
INSERT INTO t1 VALUES ( '76', '18', '0.0000000000', '0.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:92
INSERT INTO t1 VALUES ( '77', '18', '0.1000000000', '10.0000000000', '', NULL, '16770560');
--#
-- source: t/type_decimal.test:93
INSERT INTO t1 VALUES ( '78', '19', '300.0000000000', '400.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:94
INSERT INTO t1 VALUES ( '79', '19', '0.0000000000', '299.0000000000', '', NULL, '16770560');
--#
-- source: t/type_decimal.test:95
INSERT INTO t1 VALUES ( '80', '23', '0.0000000000', '100.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:96
INSERT INTO t1 VALUES ( '81', '24', '0.0000000000', '200.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:97
INSERT INTO t1 VALUES ( '82', '26', '0.0000000000', '0.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:98
INSERT INTO t1 VALUES ( '83', '26', '0.1000000000', '5.0000000000', '', NULL, '16776960');
--#
-- source: t/type_decimal.test:99
INSERT INTO t1 VALUES ( '84', '21', '422.0000000000', '422.0000000000', 'Niiske', '9869055', '16777215');
--#
-- source: t/type_decimal.test:100
INSERT INTO t1 VALUES ( '85', '21', '411.0000000000', '411.0000000000', 'Saju hoiat.,kuiv!', '16777215', '13158600');
--#
-- source: t/type_decimal.test:102
INSERT INTO t1 VALUES ( '144', '16', '-49.0000000000', '-5.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:103
INSERT INTO t1 VALUES ( '88', '16', '2.0000000000', '49.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:106
INSERT INTO t1 VALUES ( '91', '21', '114.0000000000', '114.0000000000', 'Hoiatus, M+S!', '255', '13158600');
--#
-- source: t/type_decimal.test:108
INSERT INTO t1 VALUES ( '93', '21', '116.0000000000', '116.0000000000', 'Lumine!', '16711680', '11842740');
--#
-- source: t/type_decimal.test:109
INSERT INTO t1 VALUES ( '94', '21', '414.0000000000', '414.0000000000', 'Hoiatus, M+S!', '255', '13158600');
--#
-- source: t/type_decimal.test:113
INSERT INTO t1 VALUES ( '98', '21', '28.0000000000', '28.0000000000', 'Niiske ja sool', '9869055', '16777215');
--#
-- source: t/type_decimal.test:114
INSERT INTO t1 VALUES ( '99', '21', '118.0000000000', '118.0000000000', 'Hoiatus, N+S!', '9869055', '13158600');
--#
-- source: t/type_decimal.test:115
INSERT INTO t1 VALUES ( '100', '21', '418.0000000000', '418.0000000000', 'Hoiatus, N+S!', '9869055', '13158600');
--#
-- source: t/type_decimal.test:117
INSERT INTO t1 VALUES ( '102', '21', '428.0000000000', '428.0000000000', 'Hoiatus, N+S!', '9869055', '13158600');
--#
-- source: t/type_decimal.test:118
INSERT INTO t1 VALUES ( '103', '21', '432.0000000000', '432.0000000000', 'Hoiatus, niiske!', '7895240', '13158600');
--#
-- source: t/type_decimal.test:119
INSERT INTO t1 VALUES ( '104', '21', '421.0000000000', '421.0000000000', 'Saju hoiat.,kuiv!', '16777215', '13158600');
--#
-- source: t/type_decimal.test:121
INSERT INTO t1 VALUES ( '106', '21', '438.0000000000', '438.0000000000', 'Hoiatus, N+S!', '9869055', '13158600');
--#
-- source: t/type_decimal.test:122
INSERT INTO t1 VALUES ( '107', '21', '112.0000000000', '112.0000000000', 'Hoiatus, niiske!', '9869055', '13158600');
--#
-- source: t/type_decimal.test:124
INSERT INTO t1 VALUES ( '109', '21', '434.0000000000', '434.0000000000', 'Hoiatus, M+S!', '255', '13158600');
--#
-- source: t/type_decimal.test:125
INSERT INTO t1 VALUES ( '110', '21', '124.0000000000', '124.0000000000', 'Hoiatus, M+S!', '255', '13158600');
--#
-- source: t/type_decimal.test:126
INSERT INTO t1 VALUES ( '111', '21', '424.0000000000', '424.0000000000', 'Hoiatus, M+S!', '255', '13158600');
--#
-- source: t/type_decimal.test:128
INSERT INTO t1 VALUES ( '140', '15', '-49.0000000000', '-5.0000000000', '', '0', '16777215');
--#
-- source: t/type_decimal.test:129
INSERT INTO t1 VALUES ( '114', '21', '18.0000000000', '18.0000000000', 'Niiske ja sool', '9869055', '16777215');
--#
-- source: t/type_decimal.test:130
INSERT INTO t1 VALUES ( '115', '21', '122.0000000000', '122.0000000000', 'Hoiatus, niiske!', '9869055', '13158600');
--#
-- source: t/type_decimal.test:133
INSERT INTO t1 VALUES ( '121', '2', '95.0000000000', '100.0000000000', '', NULL, '15774720');
--#
-- source: t/type_decimal.test:134
INSERT INTO t1 VALUES ( '118', '2', '0.0000000000', '89.9000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:135
INSERT INTO t1 VALUES ( '119', '21', '16.0000000000', '16.0000000000', 'Lumine!', '16711680', '11842740');
--#
-- source: t/type_decimal.test:136
INSERT INTO t1 VALUES ( '120', '21', '26.0000000000', '26.0000000000', 'Lumine!', '16711680', '11842740');
--#
-- source: t/type_decimal.test:137
INSERT INTO t1 VALUES ( '122', '13', '15.0000000000', '50.0000000000', '', NULL, '15774720');
--#
-- source: t/type_decimal.test:138
INSERT INTO t1 VALUES ( '123', '5', '0.0000000000', '9.9000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:139
INSERT INTO t1 VALUES ( '124', '5', '10.0000000000', '14.9000000000', '', NULL, '16770560');
--#
-- source: t/type_decimal.test:140
INSERT INTO t1 VALUES ( '125', '5', '15.0000000000', '50.0000000000', '', NULL, '15774720');
--#
-- source: t/type_decimal.test:141
INSERT INTO t1 VALUES ( '126', '21', '128.0000000000', '128.0000000000', 'Hoiatus, N+S!', '9869055', '13158600');
--#
-- source: t/type_decimal.test:144
INSERT INTO t1 VALUES ( '129', '21', '126.0000000000', '126.0000000000', 'Lumine!', '16711680', '11842740');
--#
-- source: t/type_decimal.test:146
INSERT INTO t1 VALUES ( '131', '21', '316.0000000000', '316.0000000000', 'Lumine!', '16711680', '11842740');
--#
-- source: t/type_decimal.test:147
INSERT INTO t1 VALUES ( '132', '1', '0.0000000000', '1.9000000000', '', NULL, '16769024');
--#
-- source: t/type_decimal.test:148
INSERT INTO t1 VALUES ( '134', '3', '-50.0000000000', '50.0000000000', '', NULL, '16777215');
--#
-- source: t/type_decimal.test:149
INSERT INTO t1 VALUES ( '135', '8', '26.0000000000', '2000.0000000000', '', '9868950', '15774720');
--#
-- source: t/type_decimal.test:150
INSERT INTO t1 VALUES ( '136', '21', '426.0000000000', '426.0000000000', 'Lumine!', '16711680', '11842740');
--#
-- source: t/type_decimal.test:152
INSERT INTO t1 VALUES ( '138', '21', '121.0000000000', '121.0000000000', 'Kuiv', '13158600', '16777215');
--#
-- source: t/type_decimal.test:153
INSERT INTO t1 VALUES ( '139', '21', '326.0000000000', '326.0000000000', 'Lumine!', '16711680', '11842740');
--#
-- source: t/type_decimal.test:154
INSERT INTO t1 VALUES ( '143', '16', '-4.9000000000', '-0.1000000000', '', NULL, '15774720');
--#
-- source: t/type_decimal.test:155
INSERT INTO t1 VALUES ( '145', '15', '0.0000000000', '1.9000000000', '', '0', '16769024');
--#
-- source: t/type_decimal.test:156
INSERT INTO t1 VALUES ( '146', '16', '0.0000000000', '1.9000000000', '', '0', '16769024');
--#
-- source: t/type_decimal.test:157
select * from t1 where min_value<=1 and max_value>=-1 and datatype_id=16;
--#
-- source: t/type_decimal.test:158
select * from t1 where min_value<=-1 and max_value>=-1 and datatype_id=16;
--#
-- source: t/type_decimal.test:170
create table t1 (a decimal(10,2));
--#
-- source: t/type_decimal.test:171
insert into t1 values ("0.0"),("-0.0"),("+0.0"),("01.0"),("+01.0"),("-01.0");
--#
-- source: t/type_decimal.test:172
insert into t1 values ("-.1"),("+.1"),(".1");
--#
-- source: t/type_decimal.test:173
insert into t1 values ("00000000000001"),("+0000000000001"),("-0000000000001");
--#
-- source: t/type_decimal.test:174
insert into t1 values ("+111111111.11"),("111111111.11"),("-11111111.11");
--#
-- source: t/type_decimal.test:175
insert into t1 values ("-111111111.11"),("+1111111111.11"),("1111111111.11");
--#
-- source: t/type_decimal.test:176
insert into t1 values ("1e+1000"),("1e-1000"),("-1e+1000");
--#
-- source: t/type_decimal.test:177
insert into t1 values ("1e+4294967296"),("1e-4294967296");
--#
-- source: t/type_decimal.test:178
insert into t1 values ("1e+18446744073709551615"),("1e+18446744073709551616"),("1e-9223372036854775807"),("1e-9223372036854775809");
--#
-- source: t/type_decimal.test:179
insert into t1 values ("123.4e"),("123.4e+2"),("123.4e-2"),("123e1"),("123e+0");
--#
-- source: t/type_decimal.test:183
create table t1 (a decimal(10,2) unsigned);
--#
-- source: t/type_decimal.test:194
create table t1 (a decimal(10,2) zerofill);
--#
-- source: t/type_decimal.test:208
insert into t1 values (0.0),("-0.0"),(+0.0),(01.0),(+01.0),(-01.0);
--#
-- source: t/type_decimal.test:209
insert into t1 values (-.1),(+.1),(.1);
--#
-- source: t/type_decimal.test:210
insert into t1 values (00000000000001),(+0000000000001),(-0000000000001);
--#
-- source: t/type_decimal.test:211
insert into t1 values (+111111111.11),(111111111.11),(-11111111.11);
--#
-- source: t/type_decimal.test:212
insert into t1 values (-111111111.11),(+1111111111.11),(1111111111.11);
--#
-- source: t/type_decimal.test:213
insert into t1 values (1e+100),(1e-100),(-1e+100);
--#
-- source: t/type_decimal.test:214
insert into t1 values (123.4e0),(123.4e+2),(123.4e-2),(123e1),(123e+0);
--#
-- source: t/type_decimal.test:215
insert into t1 values (MID("987",1,2)),("987 "),("987.6e+2 ");
--#
-- source: t/type_decimal.test:223
create table t1 (a decimal);
--#
-- source: t/type_decimal.test:224
insert into t1 values (-99999999999999),(-1),('+1'),('01'),('+00000000000001'),('+12345678901'),(99999999999999);
--#
-- source: t/type_decimal.test:227
create table t1 (a decimal unsigned);
--#
-- source: t/type_decimal.test:228
insert into t1 values (-99999999999999),(-1),('+1'),('01'),('+00000000000001'),('+1234567890'),(99999999999999);
--#
-- source: t/type_decimal.test:231
create table t1 (a decimal zerofill);
--#
-- source: t/type_decimal.test:235
create table t1 (a decimal unsigned zerofill);
--#
-- source: t/type_decimal.test:241
create table t1(a decimal(10,0));
--#
-- source: t/type_decimal.test:242
insert into t1 values ("1e4294967295");
--#
-- source: t/type_decimal.test:245
insert into t1 values("1e4294967297");
--#
-- source: t/type_decimal.test:260
CREATE TABLE t1 (a_dec DECIMAL(0,11));
--#
-- source: t/type_decimal.test:266
create table t1(a decimal(7,3));
--#
-- source: t/type_decimal.test:267
insert into t1 values ('1'),('+1'),('-1'),('0000000001'),('+0000000001'),('-0000000001'),('10'),('+10'),('-10'),('0000000010'),('+0000000010'),('-0000000010'),('100'),('+100'),('-100'),('0000000100'),('+0000000100'),('-0000000100'),('1000'),('+1000'),('-1000'),('0000001000'),('+0000001000'),('-0000001000'),('10000'),('+10000'),('-10000'),('0000010000'),('+0000010000'),('-0000010000'),('100000'),('+100000'),('-100000'),('0000100000'),('+0000100000'),('-0000100000'),('1000000'),('+1000000'),('-1000000'),('0001000000'),('+0001000000'),('-0001000000'),('10000000'),('+10000000'),('-10000000'),('0010000000'),('+0010000000'),('-0010000000'),('100000000'),('+100000000'),('-100000000'),('0100000000'),('+0100000000'),('-0100000000'),('1000000000'),('+1000000000'),('-1000000000'),('1000000000'),('+1000000000'),('-1000000000');
--#
-- source: t/type_decimal.test:270
create table t1(a decimal(7,3) unsigned);
--#
-- source: t/type_decimal.test:274
create table t1(a decimal(7,3) zerofill);
--#
-- source: t/type_decimal.test:284
create table t1(a decimal(10,5), b decimal(10,1));
--#
-- source: t/type_decimal.test:285
insert into t1 values(123.12345, 123.12345);
--#
-- source: t/type_decimal.test:295
CREATE TABLE t1
(EMPNUM   CHAR(3) NOT NULL,
HOURS    DECIMAL(5));
--#
-- source: t/type_decimal.test:298
CREATE TABLE t2
(EMPNUM   CHAR(3) NOT NULL,
HOURS    BIGINT);
--#
-- source: t/type_decimal.test:302
INSERT INTO t1 VALUES ('E1',40);
--#
-- source: t/type_decimal.test:303
INSERT INTO t1 VALUES ('E8',NULL);
--#
-- source: t/type_decimal.test:304
INSERT INTO t2 VALUES ('E1',40);
--#
-- source: t/type_decimal.test:306
SELECT EMPNUM FROM t1 WHERE HOURS IN (SELECT HOURS FROM t2);
--#
-- source: t/type_decimal.test:307
SELECT EMPNUM FROM t1 WHERE HOURS IN (SELECT HOURS FROM t1);
--#
-- source: t/type_decimal.test:314
create table t1 (d decimal(64,0));
--#
-- source: t/type_decimal.test:318
create table t1 (d decimal(5));
--#
-- source: t/type_decimal.test:324
create table t1 (d decimal);
--#
-- source: t/type_decimal.test:331
create table t1 (d decimal(66,0));
--#
-- source: t/type_decimal.test:337
CREATE TABLE t1 (i INT, d1 DECIMAL(9,2), d2 DECIMAL(9,2));
--#
-- source: t/type_decimal.test:338
INSERT INTO t1 VALUES (1, 101.40, 21.40), (1, -80.00, 0.00),
(2, 0.00, 0.00), (2, -13.20, 0.00), (2, 59.60, 46.40),
(2, 30.40, 30.40), (3, 37.00, 7.40), (3, -29.60, 0.00),
(4, 60.00, 15.40), (4, -10.60, 0.00), (4, -34.00, 0.00),
(5, 33.00, 0.00), (5, -25.80, 0.00), (5, 0.00, 7.20),
(6, 0.00, 0.00), (6, -51.40, 0.00);
--#
-- source: t/type_decimal.test:345
SELECT i, SUM(d1) AS a, SUM(d2) AS b FROM t1 GROUP BY i HAVING a <> b;
--#
-- source: t/type_decimal.test:346
SELECT i, ROUND(SUM(d1), 2) AS a, ROUND(SUM(d2), 2) AS b FROM t1 GROUP BY i
HAVING a <> b;
--#
-- source: t/type_decimal.test:355
create table t1 (c1 varchar(100), c2 longtext);
--#
-- source: t/type_decimal.test:356
insert into t1 set c1= 'non PS, 1.0 as constant', c2=1.0;
--#
-- source: t/type_decimal.test:357
prepare stmt from "insert into t1 set c1='PS, 1.0 as constant    ', c2=1.0";
--#
-- source: t/type_decimal.test:360
insert into t1 set c1='non PS, 1.0 in parameter', c2=@a;
--#
-- source: t/type_decimal.test:361
prepare stmt from "insert into t1 set c1='PS, 1.0 in parameter    ', c2=?";
--#
-- source: t/type_decimal.test:374
create table t1 (
  strippedproductid char(15) not null default '',
  zlevelprice decimal(10,2) default null,
  primary key (strippedproductid)
);
--#
-- source: t/type_decimal.test:380
create table t2 (
  productid char(15) not null default '',
  zlevelprice char(21) default null,
  primary key (productid)
);
--#
-- source: t/type_decimal.test:386
insert into t1 values ('002trans','49.99');
--#
-- source: t/type_decimal.test:387
insert into t1 values ('003trans','39.98');
--#
-- source: t/type_decimal.test:388
insert into t1 values ('004trans','31.18');
--#
-- source: t/type_decimal.test:390
insert INTO t2 SELECT * FROM t1;
--#
-- source: t/type_decimal.test:398
create table t1 (f1 decimal(5));
--#
-- source: t/type_decimal.test:399
insert into t1 values (40);
--#
-- source: t/type_decimal.test:401
select f1 from t1 where f1 in (select f1 from t1);
--#
-- source: t/type_decimal.test:407
create table t1 as
 select from_days(s) as date,t
 from (select 1 as s,'t' as t union select null, null ) as sub1;
--#
-- source: t/type_decimal.test:410
select group_concat(t) from t1 group by week(date)/10;
--#
-- source: t/type_decimal.test:417
CREATE TABLE t1 (
  qty decimal(16,6) default NULL, 
  dps tinyint(3) unsigned default NULL 
);
--#
-- source: t/type_decimal.test:421
INSERT INTO t1 VALUES (1.1325,3);
--#
-- source: t/type_decimal.test:423
SELECT ROUND(qty,3), dps, ROUND(qty,dps) FROM t1;
--#
-- source: t/type_decimal.test:431
create table t1 (c1 decimal(10,6));
--#
-- source: t/type_decimal.test:432
insert into t1 (c1) values (9.99e-4);
--#
-- source: t/type_decimal.test:433
insert into t1 (c1) values (9.98e-4);
--#
-- source: t/type_decimal.test:434
insert into t1 (c1) values (0.000999);
--#
-- source: t/type_decimal.test:435
insert into t1 (c1) values (cast(9.99e-4 as decimal(10,6)));
--#
-- source: t/type_decimal.test:444
SELECT 1 % .123456789123456789123456789123456789123456789123456789123456789123456789123456789 AS '%';
--#
-- source: t/type_decimal.test:445
SELECT MOD(1, .123456789123456789123456789123456789123456789123456789123456789123456789123456789) AS 'MOD()';
--#
-- source: t/type_decimal.test:450
create table t1 (f1 decimal(6,6),f2 decimal(6,6) zerofill);
--#
-- source: t/type_decimal.test:451
insert into t1 values (-0.123456,0.123456);
--#
-- source: t/type_decimal.test:452
select group_concat(f1),group_concat(f2) from t1;
--#
-- source: t/type_decimal.test:458
create table t1 (
  ua_id decimal(22,0) not null,
  ua_invited_by_id decimal(22,0) default NULL,
  primary key(ua_id)
);
--#
-- source: t/type_decimal.test:463
insert into t1 values (123, NULL), (456, NULL);
--#
-- source: t/type_decimal.test:466
select * from t1 where ua_invited_by_id not in (select ua_id from t1);
--#
-- source: t/type_decimal.test:477
CREATE TABLE t1( a NUMERIC, b INT );
--#
-- source: t/type_decimal.test:478
INSERT INTO t1 VALUES (123456, 40), (123456, 40);
--#
-- source: t/type_decimal.test:479
SELECT TRUNCATE( a, b ) AS c FROM t1 ORDER BY c;
--#
-- source: t/type_decimal.test:480
SELECT ROUND( a, b ) AS c FROM t1 ORDER BY c;
--#
-- source: t/type_decimal.test:481
SELECT ROUND( a, 100 ) AS c FROM t1 ORDER BY c;
--#
-- source: t/type_decimal.test:483
CREATE TABLE t2( a NUMERIC, b INT );
--#
-- source: t/type_decimal.test:484
INSERT INTO t2 VALUES (123456, 100);
--#
-- source: t/type_decimal.test:485
SELECT TRUNCATE( a, b ) AS c FROM t2 ORDER BY c;
--#
-- source: t/type_decimal.test:486
SELECT ROUND( a, b ) AS c FROM t2 ORDER BY c;
--#
-- source: t/type_decimal.test:488
CREATE TABLE t3( a DECIMAL, b INT );
--#
-- source: t/type_decimal.test:489
INSERT INTO t3 VALUES (123456, 40), (123456, 40);
--#
-- source: t/type_decimal.test:490
SELECT TRUNCATE( a, b ) AS c FROM t3 ORDER BY c;
--#
-- source: t/type_decimal.test:491
SELECT ROUND( a, b ) AS c FROM t3 ORDER BY c;
--#
-- source: t/type_decimal.test:492
SELECT ROUND( a, 100 ) AS c FROM t3 ORDER BY c;
--#
-- source: t/type_decimal.test:494
CREATE TABLE t4( a DECIMAL, b INT );
--#
-- source: t/type_decimal.test:495
INSERT INTO t4 VALUES (123456, 40), (123456, 40);
--#
-- source: t/type_decimal.test:496
SELECT TRUNCATE( a, b ) AS c FROM t4 ORDER BY c;
--#
-- source: t/type_decimal.test:497
SELECT ROUND( a, b ) AS c FROM t4 ORDER BY c;
--#
-- source: t/type_decimal.test:498
SELECT ROUND( a, 100 ) AS c FROM t4 ORDER BY c;
--#
-- source: t/type_decimal.test:501
INSERT INTO t1 VALUES (1234567890, 20), (999.99, 5);
--#
-- source: t/type_decimal.test:507
select round(a,b) as c from t1 order by c;
--#
-- source: t/type_decimal.test:515
CREATE TABLE t1( a DECIMAL(4, 3), b INT );
--#
-- source: t/type_decimal.test:516
INSERT INTO t1 VALUES ( 1, 5 ), ( 2, 4 ), ( 3, 3 ), ( 4, 2 ), ( 5, 1 );
--#
-- source: t/type_decimal.test:517
SELECT a, b, ROUND( a, b ) AS c FROM t1 ORDER BY c;
--#
-- source: t/type_decimal.test:518
SELECT a, b, ROUND( a, b ) AS c FROM t1 ORDER BY c DESC;
--#
-- source: t/type_decimal.test:520
CREATE TABLE t2 ( a INT, b INT, c DECIMAL(5, 4) );
--#
-- source: t/type_decimal.test:522
INSERT INTO t2 VALUES ( 0, 1, 1.2345 ), ( 1, 2, 1.2345 ),
                      ( 3, 3, 1.2345 ), ( 2, 4, 1.2345 );
--#
-- source: t/type_decimal.test:525
SELECT a, b, MAX(ROUND(c, a)) 
FROM t2 
GROUP BY a, b 
ORDER BY b;
--#
-- source: t/type_decimal.test:530
SELECT a, b, ROUND(c, a) 
FROM t2;
--#
-- source: t/type_decimal.test:533
CREATE TABLE t3( a INT, b DECIMAL(6, 3) );
--#
-- source: t/type_decimal.test:534
INSERT INTO t3 VALUES( 0, 1.5 );
--#
-- source: t/type_decimal.test:535
SELECT ROUND( b, a ) FROM t3;
--#
-- source: t/type_decimal.test:537
CREATE TABLE t4( a INT, b DECIMAL( 12, 0) );
--#
-- source: t/type_decimal.test:538
INSERT INTO t4 VALUES( -9, 1.5e9 );
--#
-- source: t/type_decimal.test:539
SELECT ROUND( b, a ) FROM t4;
--#
-- source: t/type_decimal.test:541
CREATE TABLE t5( a INT, b DECIMAL( 13, 12 ) );
--#
-- source: t/type_decimal.test:542
INSERT INTO t5 VALUES( 0, 1.5 );
--#
-- source: t/type_decimal.test:543
INSERT INTO t5 VALUES( 9, 1.5e-9 );
--#
-- source: t/type_decimal.test:544
SELECT ROUND( b, a ) FROM t5;
--#
-- source: t/type_decimal.test:546
CREATE TABLE t6( a INT );
--#
-- source: t/type_decimal.test:547
INSERT INTO t6 VALUES( 6 / 8 );
--#
-- source: t/type_decimal.test:550
SELECT ROUND(20061108085411.000002);
--#
-- source: t/type_decimal.test:557
create table t1(`c` decimal(9,2));
--#
-- source: t/type_decimal.test:558
insert into t1 values (300),(201.11);
--#
-- source: t/type_decimal.test:560
select max(case 1 when 1 then c else null end) from t1 group by c;
--#
-- source: t/type_decimal.test:575
SELECT b FROM t1 JOIN t2 WHERE CONVERT(a, DECIMAL)|CONVERT(b, DECIMAL);
--#
-- source: t/type_decimal.test:581
CREATE TABLE t1 (col0 INTEGER, col1 REAL);
--#
-- source: t/type_decimal.test:582
CREATE TABLE t2 (col0 INTEGER);
--#
-- source: t/type_decimal.test:583
INSERT INTO t1 VALUES (0, 0.0), (NULL, NULL);
--#
-- source: t/type_decimal.test:587
SELECT 1 FROM t1 
JOIN
( 
  SELECT t2.col0 FROM t2 RIGHT JOIN t1 USING(col0) 
  GROUP BY t2.col0
) AS subq  
WHERE t1.col1 + CAST(subq.col0 AS DECIMAL);
--#
-- source: t/type_decimal.test:596
SELECT 1 FROM t1 
JOIN
( 
  SELECT t2.col0 FROM t2 RIGHT JOIN t1 USING(col0) 
  GROUP BY t2.col0
) AS subq  
WHERE CONCAT(t1.col1, CAST(subq.col0 AS DECIMAL));
--#
-- source: t/type_decimal.test:610
SELECT CAST(9.9 AS SIGNED INTEGER) AS f;
--#
-- source: t/type_decimal.test:625
SELECT 1/3, 1/3 = 0.3333, 1/3 = 0.333333333;
--#
-- source: t/type_decimal.test:626
SELECT 2/3, 2/3 = 0.6667, 2/3 = 0.666666666;
--#
-- source: t/type_decimal.test:647
CREATE TABLE t1(c0 DECIMAL);
--#
-- source: t/type_decimal.test:648
INSERT INTO t1(c0) VALUES(123);
--#
-- source: t/type_decimal.test:649
SELECT c0 IN (1, - (NULL > CAST(-1147964344 AS DECIMAL))) FROM t1;
--#
-- source: t/type_decimal.test:650
SELECT c0 IN (1, - (NULL > -1147964344)) FROM t1;
--#
-- source: t/type_decimal.test:651
SELECT c0 IN (1, - (NULL > 1.0E0)) FROM t1;
--#
-- source: t/type_decimal.test:660
CREATE TABLE t2(c0 DECIMAL(10,0) UNIQUE);
--#
-- source: t/type_decimal.test:661
INSERT INTO t2(c0) VALUES(0.010117779858519138), (NULL);
--#
-- source: t/type_decimal.test:663
SELECT c0
FROM t2
WHERE NOT ((c0 BETWEEN c0 AND c0) IS TRUE) AND
      c0 <> IFNULL(-2022419930, c0)
ORDER BY c0 IS NULL, c0;
--#
-- source: t/type_enum.test:9
DROP TABLE if exists t1;
--#
-- source: t/type_enum.test:17
select field from t1 group by field;
--#
-- source: t/type_enum.test:24
create table t1 (a enum (' ','a','b') not null);
--#
-- source: t/type_enum.test:30
create table t1 (a enum (' ','a','b ') not null default 'b ');
--#
-- source: t/type_enum.test:41
create table t1 (a enum ('0','1'));
--#
-- source: t/type_enum.test:42
insert into t1 set a='foobar';
--#
-- source: t/type_enum.test:44
update t1 set a = replace(a,'x','y');
--#
-- source: t/type_enum.test:83
CREATE TABLE t1 (c enum('a', 'A') BINARY);
--#
-- source: t/type_enum.test:84
INSERT INTO t1 VALUES ('a'),('A');
--#
-- source: t/type_enum.test:88
CREATE TABLE t1 (c enum('ae','oe','ue','ss') collate latin1_german2_ci);
--#
-- source: t/type_enum.test:133
create table t1 (a enum ('Y','N') CHARACTER SET utf8mb3 COLLATE utf8mb3_bin);
--#
-- source: t/type_enum.test:134
insert into t1 values ('Y');
--#
-- source: t/type_enum.test:135
alter table t1 add b set ('Y','N') CHARACTER SET utf8mb3 COLLATE utf8mb3_bin;
--#
-- source: t/type_enum.test:136
alter table t1 add c enum ('Y','N') CHARACTER SET utf8mb3 COLLATE utf8mb3_bin;
--#
-- source: t/type_enum.test:145
create table t1 (a enum('x','y') default 'x');
--#
-- source: t/type_enum.test:147
alter table t1 alter a set default 'z';
--#
-- source: t/type_enum.test:150
create table t1 (a set('x','y') default 'x');
--#
-- source: t/type_enum.test:177
create table t1(denormal enum('E','F','E,F','F,E') NOT NULL DEFAULT'E');
--#
-- source: t/type_enum.test:196
CREATE TABLE t1 (
  id INT AUTO_INCREMENT PRIMARY KEY,
  c1 ENUM('a', '', 'b')
);
--#
-- source: t/type_enum.test:200
INSERT INTO t1 (c1) VALUES (0), ('a'), (''), ('b');
--#
-- source: t/type_enum.test:202
SELECT id, c1 + 0, c1 FROM t1;
--#
-- source: t/type_enum.test:204
ALTER TABLE t1 CHANGE c1 c1 ENUM('a', '') NOT NULL;
--#
-- source: t/type_enum.test:215
create table t1(f1 set('a','b'), index(f1));
--#
-- source: t/type_enum.test:216
insert into t1 values(''),(''),('a'),('b');
--#
-- source: t/type_enum.test:217
select * from t1 where f1='';
--#
-- source: t/type_enum.test:225
CREATE TABLE t1 (c1 ENUM('a', '', 'b'));
--#
-- source: t/type_enum.test:226
INSERT INTO t1 (c1) VALUES ('b');
--#
-- source: t/type_enum.test:227
INSERT INTO t1 (c1) VALUES ('');
--#
-- source: t/type_enum.test:228
INSERT INTO t1 (c1) VALUES (0);
--#
-- source: t/type_enum.test:233
SELECT c1 + 0, COUNT(c1) FROM t1 GROUP BY c1;
--#
-- source: t/type_enum.test:237
SELECT c1 + 0 FROM t2;
--#
-- source: t/type_enum.test:245
CREATE TABLE t1(a enum('a','b','c','d'));
--#
-- source: t/type_enum.test:246
INSERT INTO t1 VALUES (4),(1),(0),(3);
--#
-- source: t/type_enum.test:254
EXPLAIN SELECT a FROM t1 WHERE a=0;
--#
-- source: t/type_enum.test:304
set session optimizer_switch="derived_merge=off";
--#
-- source: t/type_enum.test:305
set session internal_tmp_mem_storage_engine=temptable;
--#
-- source: t/type_enum.test:309
show function status;
--#
-- source: t/type_enum.test:312
select ROUTINE_SCHEMA, ROUTINE_NAME, ROUTINE_TYPE
  from INFORMATION_SCHEMA.ROUTINES
  where ROUTINE_TYPE = 'FUNCTION'
  order by  ROUTINE_SCHEMA, ROUTINE_NAME;
--#
-- source: t/type_enum.test:319
set session optimizer_switch="derived_merge=default";
--#
-- source: t/type_enum.test:324
CREATE TABLE grants (
  USER char(32),
  HOST char(60),
  PRIV char(32),
  WITH_GRANT_OPTION enum('N','Y'),
  PRIMARY KEY (WITH_GRANT_OPTION,`USER`,`HOST`, `PRIV`)
) engine innodb;
--#
-- source: t/type_enum.test:332
insert into grants values ('mysql.session','localhost','PERSIST_RO_VARIABLES_ADMIN','N');
--#
-- source: t/type_enum.test:333
insert into grants values ('mysql.session','localhost','SESSION_VARIABLES_ADMIN','N');
--#
-- source: t/type_enum.test:334
insert into grants values ('mysql.session','localhost','SYSTEM_VARIABLES_ADMIN','N');
--#
-- source: t/type_enum.test:335
insert into grants values ('root','localhost','AXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:336
insert into grants values ('root','localhost','BXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:337
insert into grants values ('root','localhost','CXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:338
insert into grants values ('root','localhost','DXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:339
insert into grants values ('root','localhost','EXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:340
insert into grants values ('root','localhost','FXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:341
insert into grants values ('root','localhost','GXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:342
insert into grants values ('root','localhost','HXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:343
insert into grants values ('root','localhost','IXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:344
insert into grants values ('root','localhost','JXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:345
insert into grants values ('root','localhost','KXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:346
insert into grants values ('root','localhost','LXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:347
insert into grants values ('root','localhost','MXA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:348
insert into grants values ('root','localhost','XA_RECOVER_ADMIN','Y');
--#
-- source: t/type_enum.test:349
analyze table grants;
--#
-- source: t/type_enum.test:358
EXPLAIN SELECT COUNT(*) FROM grants WHERE priv = 'XA_RECOVER_ADMIN';
--#
-- source: t/type_enum.test:360
SELECT COUNT(*) FROM grants WHERE priv = 'XA_RECOVER_ADMIN';
--#
-- source: t/type_enum.test:362
drop table grants;
--#
-- source: t/type_enum.test:373
CREATE TABLE t_enum (
  b enum('N','Y')
);
--#
-- source: t/type_enum.test:376
INSERT IGNORE INTO t_enum (b) SELECT a from t_double;
--#
-- source: t/type_enum.test:377
SELECT b FROM t_enum;
--#
-- source: t/type_enum.test:379
DROP TABLE t_double, t_enum;
--#
-- source: t/type_enum.test:385
CREATE TABLE t(e ENUM('a', 'b'));
--#
-- source: t/type_enum.test:386
SELECT LEAD(e) OVER () FROM t GROUP BY ROLLUP(e) EXCEPT SELECT 1;
--#
-- source: t/type_enum.test:387
SELECT LAG(e) OVER () FROM t GROUP BY ROLLUP(e) EXCEPT SELECT 1;
--#
-- source: t/type_enum.test:388
SELECT LEAST(e, NULL) FROM t GROUP BY ROLLUP(e) EXCEPT SELECT 1;
--#
-- source: t/type_enum.test:389
SELECT GREATEST(e, NULL) FROM t GROUP BY ROLLUP(e) EXCEPT SELECT 1;
--#
-- source: t/type_enum.test:390
SELECT IF(e='a', e, NULL) FROM t GROUP BY ROLLUP(e) EXCEPT SELECT 1;
--#
-- source: t/type_enum.test:391
SELECT COALESCE(e, NULL) FROM t GROUP BY ROLLUP(e) EXCEPT SELECT 1;
--#
-- source: t/type_float.test:9
SELECT 10,10.0,10.,.1e+2,100.0e-1;
--#
-- source: t/type_float.test:10
SELECT 6e-16, -6e-16, --6e-16, -6e-16+1.000000;
--#
-- source: t/type_float.test:11
SELECT 1e1,1.e1,1.0e1,1e+1,1.e+1,1.0e+1,1e-1,1.e-1,1.0e-1;
--#
-- source: t/type_float.test:12
SELECT 0.001e+1,0.001e-1, -0.001e+01,-0.001e-01;
--#
-- source: t/type_float.test:13
SELECT 123.23E+02,-123.23E-02,"123.23E+02"+0.0,"-123.23E-02"+0.0;
--#
-- source: t/type_float.test:14
SELECT 2147483647E+02,21474836.47E+06;
--#
-- source: t/type_float.test:16
create table t1 (f1 float(24),f2 float(52));
--#
-- source: t/type_float.test:18
insert into t1 values(10,10),(1e+5,1e+5),(1234567890,1234567890),(1e+10,1e+10),(1e+15,1e+15),(1e+20,1e+20),(1e+50,1e+50),(1e+150,1e+150);
--#
-- source: t/type_float.test:19
insert into t1 values(-10,-10),(1e-5,1e-5),(1e-10,1e-10),(1e-15,1e-15),(1e-20,1e-20),(1e-50,1e-50),(1e-150,1e-150);
--#
-- source: t/type_float.test:23
create table t1 (datum double);
--#
-- source: t/type_float.test:24
insert into t1 values (0.5),(1.0),(1.5),(2.0),(2.5);
--#
-- source: t/type_float.test:26
select * from t1 where datum < 1.5;
--#
-- source: t/type_float.test:27
select * from t1 where datum > 1.5;
--#
-- source: t/type_float.test:28
select * from t1 where datum = 1.5;
--#
-- source: t/type_float.test:31
create table t1 (a  decimal(7,3) not null, key (a));
--#
-- source: t/type_float.test:32
insert into t1 values ("0"),("-0.00"),("-0.01"),("-0.002"),("1");
--#
-- source: t/type_float.test:34
select min(a) from t1;
--#
-- source: t/type_float.test:41
create table t1 (c1 double, c2 varchar(20));
--#
-- source: t/type_float.test:42
insert t1 values (121,"16");
--#
-- source: t/type_float.test:43
select c1 + c1 * (c2 / 100) as col from t1;
--#
-- source: t/type_float.test:44
create table t2 select c1 + c1 * (c2 / 100) as col1, round(c1, 5) as col2, round(c1, 35) as col3, sqrt(c1*1e-15) col4 from t1;
--#
-- source: t/type_float.test:56
create table t1 (a float);
--#
-- source: t/type_float.test:58
select max(a),min(a),avg(a) from t1;
--#
-- source: t/type_float.test:65
create table t1 (f float, f2 float(24), f3 float(6,2), d double, d2 float(53), d3 double(10,3), de decimal, de2 decimal(6), de3 decimal(5,2), n numeric, n2 numeric(8), n3 numeric(7,6));
--#
-- source: t/type_float.test:76
create table t1 (a float(200,100), b double(200,100));
--#
-- source: t/type_float.test:81
create table t1 (c20 char);
--#
-- source: t/type_float.test:82
insert into t1 values (5000.0);
--#
-- source: t/type_float.test:83
insert into t1 values (0.5e4);
--#
-- source: t/type_float.test:89
create table t1 (f float(54));
--#
-- source: t/type_float.test:95
create table t1 (d1 double, d2 double unsigned);
--#
-- source: t/type_float.test:96
insert into t1 set d1 = -1.0;
--#
-- source: t/type_float.test:97
update t1 set d2 = d1;
--#
-- source: t/type_float.test:103
create table t1 (f float(4,3));
--#
-- source: t/type_float.test:104
insert into t1 values (-11.0),(-11),("-11"),(11.0),(11),("11");
--#
-- source: t/type_float.test:107
create table t1 (f double(4,3));
--#
-- source: t/type_float.test:113
create table t1 (c char(20));
--#
-- source: t/type_float.test:114
insert into t1 values (5e-28);
--#
-- source: t/type_float.test:117
create table t1 (c char(6));
--#
-- source: t/type_float.test:118
insert into t1 values (2e5),(2e6),(2e-4),(2e-5);
--#
-- source: t/type_float.test:125
create table t1 (d double(10,1));
--#
-- source: t/type_float.test:126
create table t2 (d double(10,9));
--#
-- source: t/type_float.test:127
insert into t1 values ("100000000.0");
--#
-- source: t/type_float.test:128
insert into t2 values ("1.23456780");
--#
-- source: t/type_float.test:129
create table t3 select * from t2 union select * from t1;
--#
-- source: t/type_float.test:141
create table t1 select  105213674794682365.00 + 0.0 x;
--#
-- source: t/type_float.test:146
create table t1 select 0.0 x;
--#
-- source: t/type_float.test:148
create table t2 select 105213674794682365.00 y;
--#
-- source: t/type_float.test:150
create table t3 select x+y a from t1,t2;
--#
-- source: t/type_float.test:152
desc t3;
--#
-- source: t/type_float.test:159
select 1e-308, 1.00000001e-300, 100000000e-300;
--#
-- source: t/type_float.test:162
select 10e307;
--#
-- source: t/type_float.test:167
create table t1(a int, b double(8, 2));
--#
-- source: t/type_float.test:168
insert into t1 values
(1, 28.50), (1, 121.85), (1, 157.23), (1, 1351.00), (1, -1965.35), (1, 81.75), 
(1, 217.08), (1, 7.94), (4, 96.07), (4, 6404.65), (4, -6500.72), (2, 100.00),
(5, 5.00), (5, -2104.80), (5, 2033.80), (5, 0.07), (5, 65.93),
(3, -4986.24), (3, 5.00), (3, 4857.34), (3, 123.74), (3,  0.16),
(6, -1695.31), (6, 1003.77), (6, 499.72), (6, 191.82);
--#
-- source: t/type_float.test:175
explain select sum(b) s from t1 group by a;
--#
-- source: t/type_float.test:177
select sum(b) s from t1 group by a;
--#
-- source: t/type_float.test:179
select sum(b) s from t1 group by a having s <> 0;
--#
-- source: t/type_float.test:181
select sum(b) s from t1 group by a having s <> 0 order by s;
--#
-- source: t/type_float.test:183
select sum(b) s from t1 group by a having s <=> 0;
--#
-- source: t/type_float.test:185
select sum(b) s from t1 group by a having s <=> 0 order by s;
--#
-- source: t/type_float.test:186
alter table t1 add key (a, b);
--#
-- source: t/type_float.test:208
create table t1 (s1 float(0,2));
--#
-- source: t/type_float.test:210
create table t1 (s1 float(1,2));
--#
-- source: t/type_float.test:216
CREATE TABLE t1 (
  f1 real zerofill,
  f2 double zerofill,
  f3 float zerofill);
--#
-- source: t/type_float.test:220
INSERT INTO t1 VALUES ( 0.314152e+1, 0.314152e+1, 0.314152e+1);
--#
-- source: t/type_float.test:224
select f1, f2, f3 FROM t1;
--#
-- source: t/type_float.test:232
create table t1 (f1 double(200, 0));
--#
-- source: t/type_float.test:233
insert into t1 values (1e199), (-1e199);
--#
-- source: t/type_float.test:234
insert into t1 values (1e200), (-1e200);
--#
-- source: t/type_float.test:235
insert into t1 values (2e200), (-2e200);
--#
-- source: t/type_float.test:236
select f1 + 0e0 from t1;
--#
-- source: t/type_float.test:239
create table t1 (f1 float(30, 0));
--#
-- source: t/type_float.test:240
insert into t1 values (1e29), (-1e29);
--#
-- source: t/type_float.test:241
insert into t1 values (1e30), (-1e30);
--#
-- source: t/type_float.test:242
insert into t1 values (2e30), (-2e30);
--#
-- source: t/type_float.test:251
insert into t1 values (2e6),(2e-5);
--#
-- source: t/type_float.test:259
CREATE TABLE d1 (d DOUBLE);
--#
-- source: t/type_float.test:260
INSERT INTO d1 VALUES (1.7976931348623157E+308);
--#
-- source: t/type_float.test:261
SELECT * FROM d1;
--#
-- source: t/type_float.test:263
INSERT INTO d1 VALUES (1.79769313486232e+308);
--#
-- source: t/type_float.test:265
DROP TABLE d1;
--#
-- source: t/type_float.test:272
create table t1 (a char(20));
--#
-- source: t/type_float.test:273
insert into t1 values (1.225e-05);
--#
-- source: t/type_float.test:282
create table t1(d double, u bigint unsigned);
--#
-- source: t/type_float.test:284
insert into t1(d) values (9.22337203685479e18),
                         (1.84e19);
--#
-- source: t/type_float.test:287
update t1 set u = d;
--#
-- source: t/type_float.test:288
select u from t1;
--#
-- source: t/type_float.test:296
CREATE TABLE t1 (f1 DOUBLE);
--#
-- source: t/type_float.test:297
INSERT INTO t1 VALUES(-1.79769313486231e+308);
--#
-- source: t/type_float.test:311
select format(-1.7976931348623157E+307,256) as foo;
--#
-- source: t/type_float.test:312
select least(-1.1111111111111111111111111,
             - group_concat(1.7976931348623157E+308)) as foo;
--#
-- source: t/type_float.test:324
select format(truncate('1.7976931348623157E+308',-12),1,'fr_BE') as foo;
--#
-- source: t/type_float.test:331
CREATE TABLE t1 (f FLOAT);
--#
-- source: t/type_float.test:332
INSERT INTO t1 VALUES ('1.');
--#
-- source: t/type_float.test:333
INSERT INTO t1 VALUES ('2.0.');
--#
-- source: t/type_float.test:334
INSERT INTO t1 VALUES ('.');
--#
-- source: t/type_float.test:335
SELECT * FROM t1 ORDER BY f;
--#
-- source: t/type_float.test:344
CREATE TABLE t5u(c1 FLOAT(58,0) UNSIGNED NOT NULL);
--#
-- source: t/type_float.test:348
INSERT INTO t5u VALUES('1e+52');
--#
-- source: t/type_float.test:350
INSERT INTO t5s VALUES('-1e+52');
--#
-- source: t/type_float.test:352
SELECT * from t5u;
--#
-- source: t/type_float.test:353
SELECT * from t5s;
--#
-- source: t/type_float.test:355
DROP TABLE t5u, t5s;
--#
-- source: t/type_float.test:365
CREATE TABLE t1(a FLOAT PRIMARY KEY AUTO_INCREMENT);
--#
-- source: t/type_float.test:367
CREATE TABLE t2(a FLOAT);
--#
-- source: t/type_float.test:370
ALTER TABLE t2 MODIFY COLUMN a FLOAT PRIMARY KEY AUTO_INCREMENT;
--#
-- source: t/type_float.test:372
CREATE TABLE t3(a INT PRIMARY KEY);
--#
-- source: t/type_float.test:375
ALTER TABLE t3 DROP PRIMARY KEY, ADD COLUMN b FLOAT PRIMARY KEY AUTO_INCREMENT;
--#
-- source: t/type_float.test:378
DROP TABLE t2, t3;
--#
-- source: t/type_float.test:384
CREATE TABLE t1(a DOUBLE PRIMARY KEY AUTO_INCREMENT);
--#
-- source: t/type_float.test:387
CREATE TABLE t2(a DOUBLE);
--#
-- source: t/type_float.test:389
ALTER TABLE t2 MODIFY COLUMN a DOUBLE PRIMARY KEY AUTO_INCREMENT;
--#
-- source: t/type_float.test:394
ALTER TABLE t3 DROP PRIMARY KEY, ADD COLUMN b DOUBLE PRIMARY KEY AUTO_INCREMENT;
--#
-- source: t/type_float.test:404
CREATE TABLE t1(a FLOAT(255,0));
--#
-- source: t/type_float.test:409
CREATE TABLE t4(a FLOAT);
--#
-- source: t/type_float.test:410
ALTER TABLE t4 MODIFY COLUMN a FLOAT(255,0);
--#
-- source: t/type_float.test:411
CREATE TABLE t5(a INT PRIMARY KEY);
--#
-- source: t/type_float.test:412
ALTER TABLE t5 ADD COLUMN b FLOAT(255,0);
--#
-- source: t/type_float.test:414
CREATE TABLE t6(a FLOAT(12));
--#
-- source: t/type_float.test:415
DROP TABLE t6, t5, t4, t3, t2, t1;
--#
-- source: t/type_float.test:417
CREATE TABLE t1(a DOUBLE(42,12));
--#
-- source: t/type_float.test:422
CREATE TABLE t4(a DOUBLE);
--#
-- source: t/type_float.test:423
ALTER TABLE t4 MODIFY COLUMN a DOUBLE(42,12);
--#
-- source: t/type_float.test:425
ALTER TABLE t5 ADD COLUMN b DOUBLE(42,12);
--#
-- source: t/type_float.test:426
DROP TABLE t5, t4, t3, t2, t1;
--#
-- source: t/type_float.test:428
CREATE TABLE t1(a DOUBLE PRECISION(42,12));
--#
-- source: t/type_float.test:434
ALTER TABLE t4 MODIFY COLUMN a DOUBLE PRECISION(42,12);
--#
-- source: t/type_float.test:436
ALTER TABLE t5 ADD COLUMN b DOUBLE PRECISION(42,12);
--#
-- source: t/type_float.test:439
CREATE TABLE t1(a REAL(42,12));
--#
-- source: t/type_float.test:444
CREATE TABLE t4(a REAL);
--#
-- source: t/type_float.test:445
ALTER TABLE t4 MODIFY COLUMN a REAL(42,12);
--#
-- source: t/type_float.test:447
ALTER TABLE t5 ADD COLUMN b REAL(42,12);
--#
-- source: t/type_float.test:450
CREATE FUNCTION f1(a FLOAT(255,0)) RETURNS DOUBLE(12,3) RETURN 1;
--#
-- source: t/type_float.test:453
CREATE PROCEDURE p1(IN a FLOAT(255,0), OUT b DOUBLE(12,3))
BEGIN
  SELECT 1 INTO b;
END||
delimiter ;||
DROP PROCEDURE p1;

--echo 
--echo 
--echo 

CREATE TABLE t1(a FLOAT UNSIGNED);

ALTER TABLE t1 ADD COLUMN b INT;
CREATE TABLE t2 LIKE t1;
CREATE TABLE t3 AS SELECT * FROM t1;
CREATE TABLE t4(a FLOAT);
ALTER TABLE t4 MODIFY COLUMN a FLOAT UNSIGNED;
CREATE TABLE t5(a INT PRIMARY KEY);
ALTER TABLE t5 ADD COLUMN b FLOAT UNSIGNED;
DROP TABLE t5, t4, t3, t2, t1;

CREATE TABLE t1(a DOUBLE UNSIGNED);

ALTER TABLE t1 ADD COLUMN b INT;
CREATE TABLE t2 LIKE t1;
CREATE TABLE t3 AS SELECT * FROM t1;
CREATE TABLE t4(a DOUBLE);
ALTER TABLE t4 MODIFY COLUMN a DOUBLE UNSIGNED;
CREATE TABLE t5(a INT PRIMARY KEY);
ALTER TABLE t5 ADD COLUMN b DOUBLE UNSIGNED;
DROP TABLE t5, t4, t3, t2, t1;

CREATE TABLE t1(a REAL UNSIGNED);

ALTER TABLE t1 ADD COLUMN b INT;
CREATE TABLE t2 LIKE t1;
CREATE TABLE t3 AS SELECT * FROM t1;
CREATE TABLE t4(a REAL);
ALTER TABLE t4 MODIFY COLUMN a REAL UNSIGNED;
CREATE TABLE t5(a INT PRIMARY KEY);
ALTER TABLE t5 ADD COLUMN b REAL UNSIGNED;
DROP TABLE t5, t4, t3, t2, t1;

CREATE TABLE t1(a DECIMAL(4,2) UNSIGNED);

ALTER TABLE t1 ADD COLUMN b INT;
CREATE TABLE t2 LIKE t1;
CREATE TABLE t3 AS SELECT * FROM t1;
CREATE TABLE t4(a DECIMAL(4,2));
ALTER TABLE t4 MODIFY COLUMN a DECIMAL(4,2) UNSIGNED;
CREATE TABLE t5(a INT PRIMARY KEY);
ALTER TABLE t5 ADD COLUMN b DECIMAL(4,2) UNSIGNED;
DROP TABLE t5, t4, t3, t2, t1;

CREATE FUNCTION f1(a FLOAT UNSIGNED) RETURNS DOUBLE UNSIGNED RETURN 1;
DROP FUNCTION f1;
delimiter;
--#
-- source: t/type_float.test:511
CREATE PROCEDURE p1(IN a FLOAT UNSIGNED, OUT b DOUBLE UNSIGNED)
BEGIN
  SELECT 1 INTO b;
END||
delimiter ;||
DROP PROCEDURE p1;
--#
-- source: t/type_float_myisam.test:17
CREATE TABLE t1 (
  reckey int unsigned NOT NULL,
  recdesc varchar(50) NOT NULL,
  PRIMARY KEY  (reckey)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/type_float_myisam.test:22
INSERT INTO t1 VALUES (108, 'Has 108 as key');
--#
-- source: t/type_float_myisam.test:23
INSERT INTO t1 VALUES (109, 'Has 109 as key');
--#
-- source: t/type_float_myisam.test:24
select * from t1 where reckey=108;
--#
-- source: t/type_float_myisam.test:25
select * from t1 where reckey=1.08E2;
--#
-- source: t/type_float_myisam.test:26
select * from t1 where reckey=109;
--#
-- source: t/type_float_myisam.test:27
select * from t1 where reckey=1.09E2;
--#
-- source: t/type_nchar.test:11
create table t1 (c nchar(10));
--#
-- source: t/type_nchar.test:18
create table t1 (c national char(10));
--#
-- source: t/type_nchar.test:25
create table t1 (c national varchar(10));
--#
-- source: t/type_nchar.test:39
create table t1 (c nchar varchar(10));
--#
-- source: t/type_nchar.test:46
create table t1 (c national character varying(10));
--#
-- source: t/type_nchar.test:53
create table t1 (c nchar varying(10));
--#
-- source: t/type_newdecimal-big.test:15
CREATE PROCEDURE sp1()
BEGIN 
  DECLARE v1, v2, v3, v4 DECIMAL(28,12);
  DECLARE v3_2, v4_2 DECIMAL(28, 12);
  DECLARE counter INT;

  SET v1 = 1;
  SET v2 = 2;
  SET v3 = 1000000000000;
  SET v4 = 2000000000000;
  SET counter = 0;
  
  WHILE counter < 100000 DO
   SET v1 = v1 + 0.000000000001;
   SET v2 = v2 - 0.000000000001;
   SET v3 = v3 + 1;
   SET v4 = v4 - 1;
   SET counter = counter + 1; 
  END WHILE;

  SET v3_2 = v3 * 0.000000000001;
  SET v4_2 = v4 * 0.000000000001;

  SELECT v1, v2, v3, v3_2, v4, v4_2;
END//

call sp1()//






delimiter ;//

drop procedure sp1;
--#
-- source: t/type_newdecimal.test:11
select 1.1 IN (1.0, 1.2);
--#
-- source: t/type_newdecimal.test:12
select 1.1 IN (1.0, 1.2, 1.1, 1.4, 0.5);
--#
-- source: t/type_newdecimal.test:13
select 1.1 IN (1.0, 1.2, NULL, 1.4, 0.5);
--#
-- source: t/type_newdecimal.test:14
select 0.5 IN (1.0, 1.2, NULL, 1.4, 0.5);
--#
-- source: t/type_newdecimal.test:15
select 1 IN (1.11, 1.2, 1.1, 1.4, 1, 0.5);
--#
-- source: t/type_newdecimal.test:16
select 1 IN (1.11, 1.2, 1.1, 1.4, NULL, 0.5);
--#
-- source: t/type_newdecimal.test:21
select case 1.0 when 0.1 then "a" when 1.0 then "b" else "c" END;
--#
-- source: t/type_newdecimal.test:22
select case 0.1 when 0.1 then "a" when 1.0 then "b" else "c" END;
--#
-- source: t/type_newdecimal.test:23
select case 1 when 0.1 then "a" when 1.0 then "b" else "c" END;
--#
-- source: t/type_newdecimal.test:24
select case 1.0 when 0.1 then "a" when 1 then "b" else "c" END;
--#
-- source: t/type_newdecimal.test:25
select case 1.001 when 0.1 then "a" when 1 then "b" else "c" END;
--#
-- source: t/type_newdecimal.test:30
create table t1 (a decimal(6,3));
--#
-- source: t/type_newdecimal.test:31
insert into t1 values (1.0), (NULL), (0.1);
--#
-- source: t/type_newdecimal.test:33
select 0.1 in (1.0, 1.2, 1.1, a, 1.4, 0.5) from t1;
--#
-- source: t/type_newdecimal.test:39
create table t1 select if(1, 1.1, 1.2), if(0, 1.1, 1.2), if(0.1, 1.1, 1.2), if(0, 1, 1.1), if(0, NULL, 1.2), if(1, 0.22e1, 1.1), if(1E0, 1.1, 1.2);
--#
-- source: t/type_newdecimal.test:50
create table t1 select nullif(1.1, 1.1), nullif(1.1, 1.2), nullif(1.1, 0.11e1), nullif(1.0, 1), nullif(1, 1.0), nullif(1, 1.1);
--#
-- source: t/type_newdecimal.test:62
create table t1 (a decimal(4,2));
--#
-- source: t/type_newdecimal.test:67
create table t1 (a decimal(4,2) unsigned);
--#
-- source: t/type_newdecimal.test:78
insert into t1 values (18446744073709551615.0);
--#
-- source: t/type_newdecimal.test:79
insert into t1 values (9223372036854775808.0);
--#
-- source: t/type_newdecimal.test:80
insert into t1 values (-18446744073709551615.0);
--#
-- source: t/type_newdecimal.test:86
insert into t1 values (9999999999999999999999999.000);
--#
-- source: t/type_newdecimal.test:87
insert into t1 values (-1.0);
--#
-- source: t/type_newdecimal.test:99
create table t1 select round(15.4,-1), truncate(-5678.123451,-3), abs(-1.1), -(-1.1);
--#
-- source: t/type_newdecimal.test:109
set session sql_mode='traditional';
--#
-- source: t/type_newdecimal.test:110
select 1e10/0e0;
--#
-- source: t/type_newdecimal.test:111
create table wl1612 (col1 int, col2 decimal(38,10), col3 numeric(38,10));
--#
-- source: t/type_newdecimal.test:112
insert into wl1612 values(1,12345678901234567890.1234567890,12345678901234567890.1234567890);
--#
-- source: t/type_newdecimal.test:113
select * from wl1612;
--#
-- source: t/type_newdecimal.test:114
insert into wl1612 values(2,01234567890123456789.0123456789,01234567890123456789.0123456789);
--#
-- source: t/type_newdecimal.test:115
select * from wl1612 where col1=2;
--#
-- source: t/type_newdecimal.test:116
insert into wl1612 values(3,1234567890123456789012345678.0123456789,1234567890123456789012345678.0123456789);
--#
-- source: t/type_newdecimal.test:117
select * from wl1612 where col1=3;
--#
-- source: t/type_newdecimal.test:119
select col1/0 from wl1612;
--#
-- source: t/type_newdecimal.test:120
select col2/0 from wl1612;
--#
-- source: t/type_newdecimal.test:121
select col3/0 from wl1612;
--#
-- source: t/type_newdecimal.test:123
insert into wl1612 values(5,5000.0005,5000.0005);
--#
-- source: t/type_newdecimal.test:124
insert into wl1612 values(6,5000.0005,5000.0005);
--#
-- source: t/type_newdecimal.test:125
select sum(col2),sum(col3) from wl1612;
--#
-- source: t/type_newdecimal.test:128
insert into wl1612 values(7,500000.000005,500000.000005);
--#
-- source: t/type_newdecimal.test:129
insert into wl1612 values(8,500000.000005,500000.000005);
--#
-- source: t/type_newdecimal.test:130
select sum(col2),sum(col3) from wl1612 where col1>4;
--#
-- source: t/type_newdecimal.test:136
insert into wl1612 (col1, col2) values(9,1.01234567891);
--#
-- source: t/type_newdecimal.test:137
insert into wl1612 (col1, col2) values(10,1.01234567894);
--#
-- source: t/type_newdecimal.test:138
insert into wl1612 (col1, col2) values(11,1.01234567895);
--#
-- source: t/type_newdecimal.test:139
insert into wl1612 (col1, col2) values(12,1.01234567896);
--#
-- source: t/type_newdecimal.test:140
select col1,col2 from wl1612 where col1>8;
--#
-- source: t/type_newdecimal.test:142
insert into wl1612 (col1, col3) values(13,1.01234567891);
--#
-- source: t/type_newdecimal.test:143
insert into wl1612 (col1, col3) values(14,1.01234567894);
--#
-- source: t/type_newdecimal.test:144
insert into wl1612 (col1, col3) values(15,1.01234567895);
--#
-- source: t/type_newdecimal.test:145
insert into wl1612 (col1, col3) values(16,1.01234567896);
--#
-- source: t/type_newdecimal.test:146
select col1,col3 from wl1612 where col1>12;
--#
-- source: t/type_newdecimal.test:148
select col1 from wl1612 where col1>4 and col2=1.01234567891;
--#
-- source: t/type_newdecimal.test:151
select col1 from wl1612 where col1>4 and col2=1.0123456789;
--#
-- source: t/type_newdecimal.test:154
select col1 from wl1612 where col1>4 and col2<>1.0123456789;
--#
-- source: t/type_newdecimal.test:157
select col1 from wl1612 where col1>4 and col2<1.0123456789;
--#
-- source: t/type_newdecimal.test:160
select col1 from wl1612 where col1>4 and col2<=1.0123456789;
--#
-- source: t/type_newdecimal.test:163
select col1 from wl1612 where col1>4 and col2>1.0123456789;
--#
-- source: t/type_newdecimal.test:166
select col1 from wl1612 where col1>4 and col2>=1.0123456789;
--#
-- source: t/type_newdecimal.test:170
select col1 from wl1612 where col1>4 and col2=1.012345679;
--#
-- source: t/type_newdecimal.test:173
select col1 from wl1612 where col1>4 and col2<>1.012345679;
--#
-- source: t/type_newdecimal.test:176
select col1 from wl1612 where col1>4 and col3=1.01234567891;
--#
-- source: t/type_newdecimal.test:179
select col1 from wl1612 where col1>4 and col3=1.0123456789;
--#
-- source: t/type_newdecimal.test:182
select col1 from wl1612 where col1>4 and col3<>1.0123456789;
--#
-- source: t/type_newdecimal.test:185
select col1 from wl1612 where col1>4 and col3<1.0123456789;
--#
-- source: t/type_newdecimal.test:188
select col1 from wl1612 where col1>4 and col3<=1.0123456789;
--#
-- source: t/type_newdecimal.test:191
select col1 from wl1612 where col1>4 and col3>1.0123456789;
--#
-- source: t/type_newdecimal.test:194
select col1 from wl1612 where col1>4 and col3>=1.0123456789;
--#
-- source: t/type_newdecimal.test:197
select col1 from wl1612 where col1>4 and col3=1.012345679;
--#
-- source: t/type_newdecimal.test:200
select col1 from wl1612 where col1>4 and col3<>1.012345679;
--#
-- source: t/type_newdecimal.test:203
drop table wl1612;
--#
-- source: t/type_newdecimal.test:205
select 1/3;
--#
-- source: t/type_newdecimal.test:207
select 0.8=0.7+0.1;
--#
-- source: t/type_newdecimal.test:210
select 0.7+0.1;
--#
-- source: t/type_newdecimal.test:212
create table wl1612_1 (col1 int);
--#
-- source: t/type_newdecimal.test:213
insert into wl1612_1 values(10);
--#
-- source: t/type_newdecimal.test:215
select * from wl1612_1 where 0.8=0.7+0.1;
--#
-- source: t/type_newdecimal.test:218
select 0.07+0.07 from wl1612_1;
--#
-- source: t/type_newdecimal.test:220
select 0.07-0.07 from wl1612_1;
--#
-- source: t/type_newdecimal.test:222
select 0.07*0.07 from wl1612_1;
--#
-- source: t/type_newdecimal.test:224
select 0.07/0.07 from wl1612_1;
--#
-- source: t/type_newdecimal.test:226
drop table wl1612_1;
--#
-- source: t/type_newdecimal.test:228
create table wl1612_2 (col1 decimal(10,2), col2 numeric(10,2));
--#
-- source: t/type_newdecimal.test:229
insert into wl1612_2 values(1,1);
--#
-- source: t/type_newdecimal.test:230
insert into wl1612_2 values(+1,+1);
--#
-- source: t/type_newdecimal.test:231
insert into wl1612_2 values(+01,+01);
--#
-- source: t/type_newdecimal.test:232
insert into wl1612_2 values(+001,+001);
--#
-- source: t/type_newdecimal.test:234
select col1,count(*) from wl1612_2 group by col1;
--#
-- source: t/type_newdecimal.test:236
select col2,count(*) from wl1612_2 group by col2;
--#
-- source: t/type_newdecimal.test:238
drop table wl1612_2;
--#
-- source: t/type_newdecimal.test:240
create table wl1612_3 (col1 decimal(10,2), col2 numeric(10,2));
--#
-- source: t/type_newdecimal.test:241
insert into wl1612_3 values('1','1');
--#
-- source: t/type_newdecimal.test:242
insert into wl1612_3 values('+1','+1');
--#
-- source: t/type_newdecimal.test:244
insert into wl1612_3 values('+01','+01');
--#
-- source: t/type_newdecimal.test:245
insert into wl1612_3 values('+001','+001');
--#
-- source: t/type_newdecimal.test:247
select col1,count(*) from wl1612_3 group by col1;
--#
-- source: t/type_newdecimal.test:249
select col2,count(*) from wl1612_3 group by col2;
--#
-- source: t/type_newdecimal.test:251
drop table wl1612_3;
--#
-- source: t/type_newdecimal.test:253
select mod(234,10) ;
--#
-- source: t/type_newdecimal.test:256
select mod(234.567,10.555);
--#
-- source: t/type_newdecimal.test:259
select mod(-234.567,10.555);
--#
-- source: t/type_newdecimal.test:262
select mod(234.567,-10.555);
--#
-- source: t/type_newdecimal.test:265
select round(15.1);
--#
-- source: t/type_newdecimal.test:268
select round(15.4);
--#
-- source: t/type_newdecimal.test:271
select round(15.5);
--#
-- source: t/type_newdecimal.test:274
select round(15.6);
--#
-- source: t/type_newdecimal.test:277
select round(15.9);
--#
-- source: t/type_newdecimal.test:280
select round(-15.1);
--#
-- source: t/type_newdecimal.test:283
select round(-15.4);
--#
-- source: t/type_newdecimal.test:286
select round(-15.5);
--#
-- source: t/type_newdecimal.test:289
select round(-15.6);
--#
-- source: t/type_newdecimal.test:292
select round(-15.9);
--#
-- source: t/type_newdecimal.test:295
select round(15.1,1);
--#
-- source: t/type_newdecimal.test:298
select round(15.4,1);
--#
-- source: t/type_newdecimal.test:301
select round(15.5,1);
--#
-- source: t/type_newdecimal.test:304
select round(15.6,1);
--#
-- source: t/type_newdecimal.test:307
select round(15.9,1);
--#
-- source: t/type_newdecimal.test:310
select round(-15.1,1);
--#
-- source: t/type_newdecimal.test:313
select round(-15.4,1);
--#
-- source: t/type_newdecimal.test:316
select round(-15.5,1);
--#
-- source: t/type_newdecimal.test:319
select round(-15.6,1);
--#
-- source: t/type_newdecimal.test:322
select round(-15.9,1);
--#
-- source: t/type_newdecimal.test:325
select round(15.1,0);
--#
-- source: t/type_newdecimal.test:328
select round(15.4,0);
--#
-- source: t/type_newdecimal.test:331
select round(15.5,0);
--#
-- source: t/type_newdecimal.test:334
select round(15.6,0);
--#
-- source: t/type_newdecimal.test:337
select round(15.9,0);
--#
-- source: t/type_newdecimal.test:340
select round(-15.1,0);
--#
-- source: t/type_newdecimal.test:343
select round(-15.4,0);
--#
-- source: t/type_newdecimal.test:346
select round(-15.5,0);
--#
-- source: t/type_newdecimal.test:349
select round(-15.6,0);
--#
-- source: t/type_newdecimal.test:352
select round(-15.9,0);
--#
-- source: t/type_newdecimal.test:355
select round(15.1,-1);
--#
-- source: t/type_newdecimal.test:358
select round(15.4,-1);
--#
-- source: t/type_newdecimal.test:361
select round(15.5,-1);
--#
-- source: t/type_newdecimal.test:364
select round(15.6,-1);
--#
-- source: t/type_newdecimal.test:367
select round(15.9,-1);
--#
-- source: t/type_newdecimal.test:370
select round(-15.1,-1);
--#
-- source: t/type_newdecimal.test:373
select round(-15.4,-1);
--#
-- source: t/type_newdecimal.test:376
select round(-15.5,-1);
--#
-- source: t/type_newdecimal.test:379
select round(-15.6,-1);
--#
-- source: t/type_newdecimal.test:382
select round(-15.91,-1);
--#
-- source: t/type_newdecimal.test:385
select truncate(5678.123451,0);
--#
-- source: t/type_newdecimal.test:388
select truncate(5678.123451,1);
--#
-- source: t/type_newdecimal.test:391
select truncate(5678.123451,2);
--#
-- source: t/type_newdecimal.test:394
select truncate(5678.123451,3);
--#
-- source: t/type_newdecimal.test:397
select truncate(5678.123451,4);
--#
-- source: t/type_newdecimal.test:400
select truncate(5678.123451,5);
--#
-- source: t/type_newdecimal.test:403
select truncate(5678.123451,6);
--#
-- source: t/type_newdecimal.test:406
select truncate(5678.123451,-1);
--#
-- source: t/type_newdecimal.test:409
select truncate(5678.123451,-2);
--#
-- source: t/type_newdecimal.test:412
select truncate(5678.123451,-3);
--#
-- source: t/type_newdecimal.test:415
select truncate(5678.123451,-4);
--#
-- source: t/type_newdecimal.test:418
select truncate(-5678.123451,0);
--#
-- source: t/type_newdecimal.test:421
select truncate(-5678.123451,1);
--#
-- source: t/type_newdecimal.test:424
select truncate(-5678.123451,2);
--#
-- source: t/type_newdecimal.test:427
select truncate(-5678.123451,3);
--#
-- source: t/type_newdecimal.test:430
select truncate(-5678.123451,4);
--#
-- source: t/type_newdecimal.test:433
select truncate(-5678.123451,5);
--#
-- source: t/type_newdecimal.test:436
select truncate(-5678.123451,6);
--#
-- source: t/type_newdecimal.test:439
select truncate(-5678.123451,-1);
--#
-- source: t/type_newdecimal.test:442
select truncate(-5678.123451,-2);
--#
-- source: t/type_newdecimal.test:445
select truncate(-5678.123451,-3);
--#
-- source: t/type_newdecimal.test:448
select truncate(-5678.123451,-4);
--#
-- source: t/type_newdecimal.test:452
create table wl1612_4 (col1 int, col2 decimal(30,25), col3 numeric(30,25));
--#
-- source: t/type_newdecimal.test:454
insert into wl1612_4 values(1,0.0123456789012345678912345,0.0123456789012345678912345);
--#
-- source: t/type_newdecimal.test:456
select col2/9999999999 from wl1612_4 where col1=1;
--#
-- source: t/type_newdecimal.test:458
select col3/9999999999 from wl1612_4 where col1=1;
--#
-- source: t/type_newdecimal.test:460
select 9999999999/col2 from wl1612_4 where col1=1;
--#
-- source: t/type_newdecimal.test:462
select 9999999999/col3 from wl1612_4 where col1=1;
--#
-- source: t/type_newdecimal.test:464
select col2*9999999999 from wl1612_4 where col1=1;
--#
-- source: t/type_newdecimal.test:466
select col3*9999999999 from wl1612_4 where col1=1;
--#
-- source: t/type_newdecimal.test:468
insert into wl1612_4 values(2,55555.0123456789012345678912345,55555.0123456789012345678912345);
--#
-- source: t/type_newdecimal.test:470
select col2/9999999999 from wl1612_4 where col1=2;
--#
-- source: t/type_newdecimal.test:472
select col3/9999999999 from wl1612_4 where col1=2;
--#
-- source: t/type_newdecimal.test:474
select 9999999999/col2 from wl1612_4 where col1=2;
--#
-- source: t/type_newdecimal.test:476
select 9999999999/col3 from wl1612_4 where col1=2;
--#
-- source: t/type_newdecimal.test:478
select col2*9999999999 from wl1612_4 where col1=2;
--#
-- source: t/type_newdecimal.test:480
select col3*9999999999 from wl1612_4 where col1=2;
--#
-- source: t/type_newdecimal.test:482
drop table wl1612_4;
--#
-- source: t/type_newdecimal.test:494
select 23.4 + (-41.7), 23.4 - (41.7) = -18.3;
--#
-- source: t/type_newdecimal.test:496
select -18.3=-18.3;
--#
-- source: t/type_newdecimal.test:498
select 18.3=18.3;
--#
-- source: t/type_newdecimal.test:500
select -18.3=18.3;
--#
-- source: t/type_newdecimal.test:502
select 0.8 = 0.7 + 0.1;
--#
-- source: t/type_newdecimal.test:514
create table t1 (col1 decimal(38));
--#
-- source: t/type_newdecimal.test:516
insert into t1 values (12345678901234567890123456789012345678);
--#
-- source: t/type_newdecimal.test:542
create table t1 (col1 decimal(31,30));
--#
-- source: t/type_newdecimal.test:544
insert into t1 values (0.00000000001);
--#
-- source: t/type_newdecimal.test:561
select 7777777777777777777777777777777777777 * 10;
--#
-- source: t/type_newdecimal.test:564
select .7777777777777777777777777777777777777 *
       1000000000000000000;
--#
-- source: t/type_newdecimal.test:568
select .7777777777777777777777777777777777777 - 0.1;
--#
-- source: t/type_newdecimal.test:571
select .343434343434343434 + .343434343434343434;
--#
-- source: t/type_newdecimal.test:577
select abs(9999999999999999999999);
--#
-- source: t/type_newdecimal.test:580
select abs(-9999999999999999999999);
--#
-- source: t/type_newdecimal.test:583
select ceiling(999999999999999999);
--#
-- source: t/type_newdecimal.test:584
select ceiling(99999999999999999999);
--#
-- source: t/type_newdecimal.test:587
select ceiling(9.9999999999999999999);
--#
-- source: t/type_newdecimal.test:590
select ceiling(-9.9999999999999999999);
--#
-- source: t/type_newdecimal.test:593
select floor(999999999999999999);
--#
-- source: t/type_newdecimal.test:594
select floor(9999999999999999999999);
--#
-- source: t/type_newdecimal.test:597
select floor(9.999999999999999999999);
--#
-- source: t/type_newdecimal.test:600
select floor(-9.999999999999999999999);
--#
-- source: t/type_newdecimal.test:603
select floor(-999999999999999999999.999);
--#
-- source: t/type_newdecimal.test:604
select ceiling(999999999999999999999.999);
--#
-- source: t/type_newdecimal.test:607
select 99999999999999999999999999999999999999 mod 3;
--#
-- source: t/type_newdecimal.test:610
select round(99999999999999999.999);
--#
-- source: t/type_newdecimal.test:613
select round(-99999999999999999.999);
--#
-- source: t/type_newdecimal.test:616
select round(99999999999999999.999,3);
--#
-- source: t/type_newdecimal.test:619
select round(-99999999999999999.999,3);
--#
-- source: t/type_newdecimal.test:622
select truncate(99999999999999999999999999999999999999,31);
--#
-- source: t/type_newdecimal.test:625
select truncate(99.999999999999999999999999999999999999,31);
--#
-- source: t/type_newdecimal.test:628
select truncate(99999999999999999999999999999999999999,-31);
--#
-- source: t/type_newdecimal.test:696
create table t1 as select 0.5;
--#
-- source: t/type_newdecimal.test:715
select round(1.5),round(2.5);
--#
-- source: t/type_newdecimal.test:726
select 0.07 * 0.07;
--#
-- source: t/type_newdecimal.test:733
select 1E-500 = 0;
--#
-- source: t/type_newdecimal.test:736
select 1 / 1E-500;
--#
-- source: t/type_newdecimal.test:740
select 1 / 0;
--#
-- source: t/type_newdecimal.test:840
set sql_mode='ansi,traditional';
--#
-- source: t/type_newdecimal.test:842
CREATE TABLE Sow6_2f (col1 NUMERIC(4,2));
--#
-- source: t/type_newdecimal.test:844
INSERT INTO Sow6_2f VALUES (10.55);
--#
-- source: t/type_newdecimal.test:846
INSERT INTO Sow6_2f VALUES (10.5555);
--#
-- source: t/type_newdecimal.test:848
INSERT INTO Sow6_2f VALUES (-10.55);
--#
-- source: t/type_newdecimal.test:850
INSERT INTO Sow6_2f VALUES (-10.5555);
--#
-- source: t/type_newdecimal.test:852
INSERT INTO Sow6_2f VALUES (11);
--#
-- source: t/type_newdecimal.test:855
INSERT INTO Sow6_2f VALUES (101.55);
--#
-- source: t/type_newdecimal.test:860
UPDATE Sow6_2f SET col1 = col1 * 50 WHERE col1 = 11;
--#
-- source: t/type_newdecimal.test:863
UPDATE Sow6_2f SET col1 = col1 / 0 WHERE col1 > 0;
--#
-- source: t/type_newdecimal.test:865
SELECT MOD(col1,0) FROM Sow6_2f;
--#
-- source: t/type_newdecimal.test:868
INSERT INTO Sow6_2f VALUES ('a59b');
--#
-- source: t/type_newdecimal.test:870
drop table Sow6_2f;
--#
-- source: t/type_newdecimal.test:875
select 10.3330000000000/12.34500000;
--#
-- source: t/type_newdecimal.test:882
select 0/0;
--#
-- source: t/type_newdecimal.test:887
select 9999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999 as x;
--#
-- source: t/type_newdecimal.test:888
select 9999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999 + 1 as x;
--#
-- source: t/type_newdecimal.test:892
select 0.190287977636363637 + 0.040372670 * 0 -  0;
--#
-- source: t/type_newdecimal.test:896
select -0.123 * 0;
--#
-- source: t/type_newdecimal.test:902
CREATE TABLE t1 (f1 DECIMAL (12,9), f2 DECIMAL(2,2));
--#
-- source: t/type_newdecimal.test:903
INSERT INTO t1 VALUES (10.5, 0);
--#
-- source: t/type_newdecimal.test:904
UPDATE t1 SET f1 = 4.5;
--#
-- source: t/type_newdecimal.test:907
CREATE TABLE t1 (f1 DECIMAL (64,20), f2 DECIMAL(2,2));
--#
-- source: t/type_newdecimal.test:908
INSERT INTO t1 VALUES (9999999999999999999999999999999999, 0);
--#
-- source: t/type_newdecimal.test:916
select abs(10/0);
--#
-- source: t/type_newdecimal.test:917
select abs(NULL);
--#
-- source: t/type_newdecimal.test:922
set @@sql_mode='traditional';
--#
-- source: t/type_newdecimal.test:923
create table t1( d1 decimal(18) unsigned, d2 decimal(20) unsigned, d3 decimal (22) unsigned);
--#
-- source: t/type_newdecimal.test:925
insert into t1 values(1,-1,-1);
--#
-- source: t/type_newdecimal.test:927
create table t1 (col1 decimal(5,2), col2 numeric(5,2));
--#
-- source: t/type_newdecimal.test:929
insert into t1 values (999.999,999.999);
--#
-- source: t/type_newdecimal.test:931
insert into t1 values (-999.999,-999.999);
--#
-- source: t/type_newdecimal.test:940
set @@div_precision_increment=15;
--#
-- source: t/type_newdecimal.test:941
create table t1 (col1 int, col2 decimal(30,25), col3 numeric(30,25));
--#
-- source: t/type_newdecimal.test:942
insert into t1 values (1,0.0123456789012345678912345,0.0123456789012345678912345);
--#
-- source: t/type_newdecimal.test:943
select col2/9999999999 from t1 where col1=1;
--#
-- source: t/type_newdecimal.test:944
select 9999999999/col2 from t1 where col1=1;
--#
-- source: t/type_newdecimal.test:945
select 77777777/7777777;
--#
-- source: t/type_newdecimal.test:953
insert into t1 values (0.00);
--#
-- source: t/type_newdecimal.test:954
select * from t1 where a > -0.00;
--#
-- source: t/type_newdecimal.test:955
select * from t1 where a = -0.00;
--#
-- source: t/type_newdecimal.test:962
create table t1 (col1 bigint default -9223372036854775808);
--#
-- source: t/type_newdecimal.test:970
select cast('1.00000001335143196001808973960578441619873046875E-10' as decimal(30,15));
--#
-- source: t/type_newdecimal.test:975
select ln(14000) c1, convert(ln(14000),decimal(5,3)) c2, cast(ln(14000) as decimal(5,3)) c3;
--#
-- source: t/type_newdecimal.test:977
select convert(ln(14000),decimal(2,3)) c1;
--#
-- source: t/type_newdecimal.test:979
select cast(ln(14000) as decimal(2,3)) c1;
--#
-- source: t/type_newdecimal.test:985
create table t1 (sl decimal(70,30));
--#
-- source: t/type_newdecimal.test:987
create table t1 (sl decimal(32,31));
--#
-- source: t/type_newdecimal.test:989
create table t1 (sl decimal(0,38));
--#
-- source: t/type_newdecimal.test:991
create table t1 (sl decimal(0,30));
--#
-- source: t/type_newdecimal.test:992
create table t1 (sl decimal(5, 5));
--#
-- source: t/type_newdecimal.test:999
create table t1 (sl decimal(65, 30));
--#
-- source: t/type_newdecimal.test:1009
create table t1 (
       f1 decimal unsigned not null default 17.49, 
       f2 decimal unsigned not null default 17.68, 
       f3 decimal unsigned not null default 99.2, 
       f4 decimal unsigned not null default 99.7, 
       f5 decimal unsigned not null default 104.49, 
       f6 decimal unsigned not null default 199.91, 
       f7 decimal unsigned not null default 999.9, 
       f8 decimal unsigned not null default 9999.99);
--#
-- source: t/type_newdecimal.test:1018
insert into t1 (f1) values (1);
--#
-- source: t/type_newdecimal.test:1028
create table t1 (
        f0 decimal (30,30) zerofill not null DEFAULT 0,
        f1 decimal (0,0) zerofill not null default 0);
--#
-- source: t/type_newdecimal.test:1041
drop procedure if exists wg2;
--#
-- source: t/type_newdecimal_myisam.test:12
CREATE TABLE t1(f1 DECIMAL(44,24)) ENGINE=MYISAM;
--#
-- source: t/type_newdecimal_myisam.test:13
INSERT INTO t1 SET f1 = -64878E-85;
--#
-- source: t/type_ranges.test:10
CREATE TABLE t1 (
  auto int(5) unsigned NOT NULL auto_increment,
  string char(10) default "hello",
  tiny tinyint(4) DEFAULT '0' NOT NULL ,
  short smallint(6) DEFAULT '1' NOT NULL ,
  medium mediumint(8) DEFAULT '0' NOT NULL,
  long_int int(11) DEFAULT '0' NOT NULL,
  longlong bigint(13) DEFAULT '0' NOT NULL,
  real_float float(13,1) DEFAULT 0.0 NOT NULL,
  real_double double(16,4),
  utiny tinyint(3) unsigned DEFAULT '0' NOT NULL,
  ushort smallint(5) unsigned zerofill DEFAULT '00000' NOT NULL,
  umedium mediumint(8) unsigned DEFAULT '0' NOT NULL,
  ulong int(11) unsigned DEFAULT '0' NOT NULL,
  ulonglong bigint(13) unsigned DEFAULT '0' NOT NULL,
  time_stamp timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  date_field date,	
  time_field time,	
  date_time datetime,
  blob_col blob,
  tinyblob_col tinyblob,
  mediumblob_col mediumblob  not null default '',
  longblob_col longblob  not null default '',
  options enum('one','two','tree') not null ,
  flags set('one','two','tree') not null default '',
  PRIMARY KEY (auto),
  KEY (utiny),
  KEY (tiny),
  KEY (short),
  KEY any_name (medium),
  KEY (longlong),
  KEY (real_float),
  KEY (ushort),
  KEY (umedium),
  KEY (ulong),
  KEY (ulonglong,ulong),
  KEY (options,flags)
);
--#
-- source: t/type_ranges.test:53
CREATE UNIQUE INDEX test on t1 ( auto ) ;
--#
-- source: t/type_ranges.test:54
CREATE INDEX test2 on t1 ( ulonglong,ulong) ;
--#
-- source: t/type_ranges.test:55
CREATE INDEX test3 on t1 ( medium ) ;
--#
-- source: t/type_ranges.test:56
DROP INDEX test ON t1;
--#
-- source: t/type_ranges.test:58
insert into t1 values (10, 1,1,1,1,1,1,1,1,1,1,1,1,1,CURRENT_TIMESTAMP,0,0,0,1,1,1,1,'one','one');
--#
-- source: t/type_ranges.test:59
insert into t1 values (NULL,2,2,2,2,2,2,2,2,2,2,2,2,2,CURRENT_TIMESTAMP,NULL,NULL,NULL,NULL,NULL,2,2,'two','two,one');
--#
-- source: t/type_ranges.test:60
insert into t1 values (0,1/3,3,3,3,3,3,3,3,3,3,3,3,3,CURRENT_TIMESTAMP,'19970303','10:10:10','19970303101010','','','','3',3,3);
--#
-- source: t/type_ranges.test:61
insert into t1 values (0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,CURRENT_TIMESTAMP,19970807,080706,19970403090807,-1,-1,-1,'-1',-1,-1);
--#
-- source: t/type_ranges.test:62
insert into t1 values (0,-4294967295,-4294967295,-4294967295,-4294967295,-4294967295,-4294967295,-4294967295,-4294967295,-4294967295,-4294967295,-4294967295,-4294967295,-4294967295,CURRENT_TIMESTAMP,0,0,0,-4294967295,-4294967295,-4294967295,'-4294967295',0,"one,two,tree");
--#
-- source: t/type_ranges.test:63
insert into t1 values (0,4294967295,4294967295,4294967295,4294967295,4294967295,4294967295,4294967295,4294967295,4294967295,4294967295,4294967295,4294967295,4294967295,CURRENT_TIMESTAMP,0,0,0,4294967295,4294967295,4294967295,'4294967295',0,0);
--#
-- source: t/type_ranges.test:64
insert into t1 (tiny) values (1);
--#
-- source: t/type_ranges.test:66
select auto,string,tiny,short,medium,long_int,longlong,real_float,real_double,utiny,ushort,umedium,ulong,ulonglong,mod(floor(time_stamp/1000000),1000000)-mod(curdate(),1000000),date_field,time_field,date_time,blob_col,tinyblob_col,mediumblob_col,longblob_col from t1;
--#
-- source: t/type_ranges.test:69
ALTER TABLE t1
add new_field char(10) default "new" not null,
change blob_col new_blob_col varchar(20),
change date_field date_field char(10),
alter column string set default "newdefault",
alter short drop default,
DROP INDEX utiny,
DROP INDEX ushort,
DROP PRIMARY KEY,
DROP KEY any_name,
ADD INDEX (auto);
--#
-- source: t/type_ranges.test:82
ALTER TABLE t1 
RENAME as t2,
DROP longblob_col;
--#
-- source: t/type_ranges.test:87
ALTER TABLE t2 rename as t3;
--#
-- source: t/type_ranges.test:88
LOCK TABLES t3 WRITE ;
--#
-- source: t/type_ranges.test:89
ALTER TABLE t3 rename as t1;
--#
-- source: t/type_ranges.test:92
select auto,new_field,new_blob_col,date_field from t1 ;
--#
-- source: t/type_ranges.test:97
CREATE TABLE t2 (
  auto int(5) unsigned NOT NULL auto_increment,
  string char(20),
  mediumblob_col mediumblob not null,
  new_field char(2),
  PRIMARY KEY (auto)
);
--#
-- source: t/type_ranges.test:105
INSERT INTO t2 (string,mediumblob_col,new_field) SELECT string,mediumblob_col,new_field from t1 where auto > 10;
--#
-- source: t/type_ranges.test:111
select distinct flags from t1;
--#
-- source: t/type_ranges.test:113
select flags from t1 where find_in_set("two",flags)>0;
--#
-- source: t/type_ranges.test:115
select flags from t1 where find_in_set("unknown",flags)>0;
--#
-- source: t/type_ranges.test:117
select options,flags from t1 where options="ONE" and flags="ONE";
--#
-- source: t/type_ranges.test:119
select options,flags from t1 where options="one" and flags="one";
--#
-- source: t/type_ranges.test:128
update t2 set string="changed" where auto=16;
--#
-- source: t/type_ranges.test:130
show full columns from t2;
--#
-- source: t/type_ranges.test:131
select t1.auto,t2.auto from t1,t2 where t1.auto=t2.auto and ((t1.string<>t2.string and (t1.string is not null or t2.string is not null)) or (t1.tiny<>t2.tiny and (t1.tiny is not null or t2.tiny is not null)) or (t1.short<>t2.short and (t1.short is not null or t2.short is not null)) or (t1.medium<>t2.medium and (t1.medium is not null or t2.medium is not null)) or (t1.long_int<>t2.long_int and (t1.long_int is not null or t2.long_int is not null)) or (t1.longlong<>t2.longlong and (t1.longlong is not null or t2.longlong is not null)) or (t1.real_float<>t2.real_float and (t1.real_float is not null or t2.real_float is not null)) or (t1.real_double<>t2.real_double and (t1.real_double is not null or t2.real_double is not null)) or (t1.utiny<>t2.utiny and (t1.utiny is not null or t2.utiny is not null)) or (t1.ushort<>t2.ushort and (t1.ushort is not null or t2.ushort is not null)) or (t1.umedium<>t2.umedium and (t1.umedium is not null or t2.umedium is not null)) or (t1.ulong<>t2.ulong and (t1.ulong is not null or t2.ulong is not null)) or (t1.ulonglong<>t2.ulonglong and (t1.ulonglong is not null or t2.ulonglong is not null)) or (t1.time_stamp<>t2.time_stamp and (t1.time_stamp is not null or t2.time_stamp is not null)) or (t1.date_field<>t2.date_field and (t1.date_field is not null or t2.date_field is not null)) or (t1.time_field<>t2.time_field and (t1.time_field is not null or t2.time_field is not null)) or (t1.date_time<>t2.date_time and (t1.date_time is not null or t2.date_time is not null)) or (t1.new_blob_col<>t2.new_blob_col and (t1.new_blob_col is not null or t2.new_blob_col is not null)) or (t1.tinyblob_col<>t2.tinyblob_col and (t1.tinyblob_col is not null or t2.tinyblob_col is not null)) or (t1.mediumblob_col<>t2.mediumblob_col and (t1.mediumblob_col is not null or t2.mediumblob_col is not null)) or (t1.options<>t2.options and (t1.options is not null or t2.options is not null)) or (t1.flags<>t2.flags and (t1.flags is not null or t2.flags is not null)) or (t1.new_field<>t2.new_field and (t1.new_field is not null or t2.new_field is not null)));
--#
-- source: t/type_ranges.test:132
select t1.auto,t2.auto from t1,t2 where t1.auto=t2.auto and not (t1.string<=>t2.string and t1.tiny<=>t2.tiny and t1.short<=>t2.short and t1.medium<=>t2.medium and t1.long_int<=>t2.long_int and t1.longlong<=>t2.longlong and t1.real_float<=>t2.real_float and t1.real_double<=>t2.real_double and t1.utiny<=>t2.utiny and t1.ushort<=>t2.ushort and t1.umedium<=>t2.umedium and t1.ulong<=>t2.ulong and t1.ulonglong<=>t2.ulonglong and t1.time_stamp<=>t2.time_stamp and t1.date_field<=>t2.date_field and t1.time_field<=>t2.time_field and t1.date_time<=>t2.date_time and t1.new_blob_col<=>t2.new_blob_col and t1.tinyblob_col<=>t2.tinyblob_col and t1.mediumblob_col<=>t2.mediumblob_col and t1.options<=>t2.options and t1.flags<=>t2.flags and t1.new_field<=>t2.new_field);
--#
-- source: t/type_ranges.test:138
select t1,t2,length(t3),length(t4),length(t5),length(t6),t7,t8 from t2;
--#
-- source: t/type_ranges.test:145
create table t3 select * from t1, t2;
--#
-- source: t/type_ranges.test:146
create table t3 select t1.c AS c1, t2.c AS c2,1 as "const" from t1, t2;
--#
-- source: t/type_ranges.test:147
show full columns from t3;
--#
-- source: t/type_ranges.test:150
create table t1 ( myfield INT NOT NULL, UNIQUE INDEX (myfield), unique (myfield), index(myfield));
--#
-- source: t/type_ranges.test:153
create table t1 ( id integer unsigned not null primary key );
--#
-- source: t/type_ranges.test:154
create table t2 ( id integer unsigned not null primary key );
--#
-- source: t/type_ranges.test:157
select  t1.id as id_A,  t2.id as id_B from t1 left join t2 using ( id );
--#
-- source: t/type_ranges.test:158
select  t1.id as id_A,  t2.id as id_B from t1 left join t2 on (t1.id = t2.id);
--#
-- source: t/type_ranges.test:159
create table t3 (id_A integer unsigned not null, id_B integer unsigned null  );
--#
-- source: t/type_ranges.test:160
insert into t3 select t1.id as id_A,  t2.id as id_B from t1 left join t2 using ( id );
--#
-- source: t/type_ranges.test:163
insert into t3 select t1.id as id_A,  t2.id as id_B from t1 left join t2 on (t1.id = t2.id);
--#
-- source: t/type_ranges.test:166
create table t3 select t1.id as id_A,  t2.id as id_B from t1 left join t2 using ( id );
--#
-- source: t/type_ranges.test:169
create table t3 select t1.id as id_A,  t2.id as id_B from t1 left join t2 on (t1.id = t2.id);
--#
-- source: t/type_set.test:8
create table t1 (a set (' ','a','b') not null);
--#
-- source: t/type_set.test:14
create table t1 (a set (' ','a','b ') not null default 'b ');
--#
-- source: t/type_set.test:22
create table t1 (s set ('a','A') character set latin1 collate latin1_bin);
--#
-- source: t/type_set.test:27
insert into t1 values ('a'),('a,A'),('A,a'),('A');
--#
-- source: t/type_set.test:28
select s from t1 order by s;
--#
-- source: t/type_set.test:29
select s from t1 order by concat(s);
--#
-- source: t/type_set.test:35
CREATE TABLE t1 (c set('ae','oe','ue','ss') collate latin1_german2_ci);
--#
-- source: t/type_set.test:37
INSERT INTO t1 VALUES ('ae'),('oe'),('ue'),('ss');
--#
-- source: t/type_set.test:39
INSERT INTO t1 VALUES ('ae,oe,ue,ss');
--#
-- source: t/type_set.test:40
SELECT c FROM t1 ORDER BY c;
--#
-- source: t/type_set.test:41
SELECT c FROM t1 ORDER BY concat(c);
--#
-- source: t/type_set.test:51
create table t1(f1
set('1','2','3','4','5','6','7','8','9','10','11','12','13','14','15','16','17',
'18','19','20','21','22','23','24','25','26','27','28','29','30','31','32','33',
'34','35','36','37','38','39','40','41','42','43','44','45','46','47','48','49',
'50','51','52','53','54','55','56','57','58','59','60','61','62','63','64','128'));
--#
-- source: t/type_set.test:56
create table t1(f1
set('1','2','3','4','5','6','7','8','9','10','11','12','13','14','15','16','17',
'18','19','20','21','22','23','24','25','26','27','28','29','30','31','32','33',
'34','35','36','37','38','39','40','41','42','43','44','45','46','47','48','49',
'50','51','52','53','54','55','56','57','58','59','60','61','62','63','64','1'));
--#
-- source: t/type_set.test:81
INSERT INTO t1 VALUES(9223372036854775808);
--#
-- source: t/type_set.test:90
CREATE TABLE t1 (
        set_unique_utf8 set ('a','b','c','d','e','f','g','h','i','j','k','l',
                             'm','n','o','p','q','r','s','t','u','v','w','x',
                             'y','z') CHARACTER SET utf8mb3,
        unique (set_unique_utf8)
);
--#
-- source: t/type_set.test:97
INSERT INTO t1 ( set_unique_utf8 ) VALUES ( '' );
--#
-- source: t/type_set.test:109
CREATE TABLE bar(id
set('1','2','3','4','5','6','7','8','9','10','11','12','13','14','15','16',
'17','18','19','20','21','22','23','24','25','26','27','28','29','30','31',
'32','33','34','35','36','37','38','39','40','41','42','43','44','45','46',
'47','48','49','50','51','52','53','54','55','56','57','58','59','60','61',
'62','63','64'));
--#
-- source: t/type_set.test:115
INSERT INTO bar VALUES ("100");
--#
-- source: t/type_set.test:116
SELECT * FROM bar;
--#
-- source: t/type_set.test:117
DROP TABLE bar;
--#
-- source: t/type_set.test:128
CREATE TABLE t_set (
  b set('up', 'down')
);
--#
-- source: t/type_set.test:131
INSERT IGNORE INTO t_set (b) SELECT a from t_double;
--#
-- source: t/type_set.test:132
SELECT b FROM t_set;
--#
-- source: t/type_set.test:134
DROP TABLE t_double, t_set;
--#
-- source: t/type_set_myisam.test:7
CREATE TABLE t1 (   user varchar(64) NOT NULL default '',   path varchar(255) NOT NULL default '',   privilege   set('select','RESERVED30','RESERVED29','RESERVED28','RESERVED27','RESERVED26',   'RESERVED25','RESERVED24','data.delete','RESERVED22','RESERVED21',   'RESERVED20','data.insert.none','data.insert.approve',   'data.insert.delete','data.insert.move','data.insert.propose',   'data.insert.reject','RESERVED13','RESERVED12','RESERVED11','RESERVED10',   'RESERVED09','data.update','RESERVED07','RESERVED06','RESERVED05',   'RESERVED04','metadata.delete','metadata.put','RESERVED01','RESERVED00')   NOT NULL default '',   KEY user (user)   ) ENGINE=MyISAM CHARSET=utf8mb3;
--#
-- source: t/type_string.test:13
DROP DATABASE client_test_db;
--#
-- source: t/type_temporal_fractional.test:15
SELECT CURRENT_TIME(6) RLIKE '^[0-9]{2}:[0-9]{2}:[0-9]{2}.[0-9]{6}$';
--#
-- source: t/type_temporal_fractional.test:16
SELECT CURRENT_TIMESTAMP(6) RLIKE '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}.[0-9]{6}$';
--#
-- source: t/type_temporal_fractional.test:17
SELECT LEFT(CURRENT_TIME(6), 8) = CONCAT(CURRENT_TIME);
--#
-- source: t/type_temporal_fractional.test:18
SELECT LEFT(CURRENT_TIMESTAMP(6), 8) = CONCAT(CURRENT_TIMESTAMP);
--#
-- source: t/type_temporal_fractional.test:19
SELECT RIGHT(CURRENT_TIME(6), 7) = RIGHT(CURRENT_TIMESTAMP(6), 7);
--#
-- source: t/type_temporal_fractional.test:20
SELECT CURRENT_TIMESTAMP(6)=TIMESTAMP(CURRENT_DATE, CURRENT_TIME(6));
--#
-- source: t/type_temporal_fractional.test:21
SELECT CURRENT_TIMESTAMP(6)=NOW(6);
--#
-- source: t/type_temporal_fractional.test:22
SELECT CURRENT_TIMESTAMP(6)=LOCALTIME(6);
--#
-- source: t/type_temporal_fractional.test:23
SELECT CURRENT_TIMESTAMP(6)=LOCALTIMESTAMP(6);
--#
-- source: t/type_temporal_fractional.test:24
SELECT CURRENT_TIMESTAMP(6)<=SYSDATE(6);
--#
-- source: t/type_temporal_fractional.test:25
SELECT CURRENT_TIMESTAMP(6)<=SYSDATE(6) + 0;
--#
-- source: t/type_temporal_fractional.test:26
SELECT MICROSECOND(CURRENT_TIME(6))=MICROSECOND(UTC_TIME(6));
--#
-- source: t/type_temporal_fractional.test:27
SELECT MICROSECOND(CURRENT_TIMESTAMP(6))=MICROSECOND(UTC_TIMESTAMP(6));
--#
-- source: t/type_temporal_fractional.test:40
CREATE TABLE t1 AS SELECT
  NOW(0), NOW(1), NOW(2), NOW(3), NOW(4), NOW(5), NOW(6);
--#
-- source: t/type_temporal_fractional.test:45
CREATE TABLE t1 AS SELECT
  SYSDATE(0),
  SYSDATE(1), SYSDATE(2), SYSDATE(3),
  SYSDATE(4), SYSDATE(5), SYSDATE(6);
--#
-- source: t/type_temporal_fractional.test:52
CREATE TABLE t1 AS SELECT
  FROM_UNIXTIME(1),
  FROM_UNIXTIME(1.1), FROM_UNIXTIME(1.12), FROM_UNIXTIME(1.123),
  FROM_UNIXTIME(1.1234), FROM_UNIXTIME(1.12345), FROM_UNIXTIME(1.123456),
  FROM_UNIXTIME(1.1234567);
--#
-- source: t/type_temporal_fractional.test:68
INSERT INTO t1 (a) VALUES ('10:10:10.999994');
--#
-- source: t/type_temporal_fractional.test:69
INSERT INTO t1 (a) VALUES ('10:10:10.999949');
--#
-- source: t/type_temporal_fractional.test:70
INSERT INTO t1 (a) VALUES ('10:10:10.999499');
--#
-- source: t/type_temporal_fractional.test:71
INSERT INTO t1 (a) VALUES ('10:10:10.994999');
--#
-- source: t/type_temporal_fractional.test:72
INSERT INTO t1 (a) VALUES ('10:10:10.949999');
--#
-- source: t/type_temporal_fractional.test:73
INSERT INTO t1 (a) VALUES ('10:10:10.499999');
--#
-- source: t/type_temporal_fractional.test:84
CREATE TABLE t1 (a INT, b TIME(6));
--#
-- source: t/type_temporal_fractional.test:88
INSERT INTO t1 (b) VALUES ('-10:10:59.500000');
--#
-- source: t/type_temporal_fractional.test:89
INSERT INTO t1 (b) VALUES ('-10:10:10.500000');
--#
-- source: t/type_temporal_fractional.test:90
INSERT INTO t1 (b) VALUES ('-10:10:10.499999');
--#
-- source: t/type_temporal_fractional.test:103
CREATE TABLE t1 (a REAL);
--#
-- source: t/type_temporal_fractional.test:131
INSERT INTO t1 (a) VALUES ('2001-01-01 10:10:10.999994');
--#
-- source: t/type_temporal_fractional.test:132
INSERT INTO t1 (a) VALUES ('2001-01-01 10:10:10.999949');
--#
-- source: t/type_temporal_fractional.test:133
INSERT INTO t1 (a) VALUES ('2001-01-01 10:10:10.999499');
--#
-- source: t/type_temporal_fractional.test:134
INSERT INTO t1 (a) VALUES ('2001-01-01 10:10:10.994999');
--#
-- source: t/type_temporal_fractional.test:135
INSERT INTO t1 (a) VALUES ('2001-01-01 10:10:10.949999');
--#
-- source: t/type_temporal_fractional.test:136
INSERT INTO t1 (a) VALUES ('2001-01-01 10:10:10.499999');
--#
-- source: t/type_temporal_fractional.test:144
CREATE TABLE t1 (a DECIMAL(30,6),
  t6 TIME(6), t5 TIME(5), t4 TIME(4),
  t3 TIME(3), t2 TIME(2), t1 TIME(1),
  t0 TIME);
--#
-- source: t/type_temporal_fractional.test:148
INSERT INTO t1 (a) VALUES (101010.999999);
--#
-- source: t/type_temporal_fractional.test:149
INSERT INTO t1 (a) VALUES (101010.999994);
--#
-- source: t/type_temporal_fractional.test:150
INSERT INTO t1 (a) VALUES (101010.999949);
--#
-- source: t/type_temporal_fractional.test:151
INSERT INTO t1 (a) VALUES (101010.999499);
--#
-- source: t/type_temporal_fractional.test:152
INSERT INTO t1 (a) VALUES (101010.994999);
--#
-- source: t/type_temporal_fractional.test:153
INSERT INTO t1 (a) VALUES (101010.949999);
--#
-- source: t/type_temporal_fractional.test:154
INSERT INTO t1 (a) VALUES (101010.499999);
--#
-- source: t/type_temporal_fractional.test:167
INSERT IGNORE INTO t1 VALUES (9999999999999999999999.1), (999999.1);
--#
-- source: t/type_temporal_fractional.test:168
SELECT a, CAST(a AS TIME(3)) FROM t1;
--#
-- source: t/type_temporal_fractional.test:175
SELECT CAST('1 00:00:00' as TIME), EXTRACT(HOUR FROM '1 00:00:00'), HOUR('1 00:00:00');
--#
-- source: t/type_temporal_fractional.test:176
CREATE TABLE t1 (a VARCHAR(30));
--#
-- source: t/type_temporal_fractional.test:177
INSERT INTO t1 VALUES ('1 00:00:00');
--#
-- source: t/type_temporal_fractional.test:178
SELECT CAST(a AS TIME), EXTRACT(HOUR FROM a), HOUR(a) FROM t1;
--#
-- source: t/type_temporal_fractional.test:186
INSERT INTO t1 VALUES ('10:10:10.999998');
--#
-- source: t/type_temporal_fractional.test:187
INSERT INTO t1 VALUES ('10:10:10.999997');
--#
-- source: t/type_temporal_fractional.test:188
INSERT INTO t1 VALUES ('10:10:10.999996');
--#
-- source: t/type_temporal_fractional.test:189
INSERT INTO t1 VALUES ('10:10:10.999995');
--#
-- source: t/type_temporal_fractional.test:190
INSERT INTO t1 VALUES ('10:10:10.999994');
--#
-- source: t/type_temporal_fractional.test:191
INSERT INTO t1 VALUES ('10:10:10.999993');
--#
-- source: t/type_temporal_fractional.test:192
INSERT INTO t1 VALUES ('10:10:10.999992');
--#
-- source: t/type_temporal_fractional.test:193
INSERT INTO t1 VALUES ('10:10:10.999991');
--#
-- source: t/type_temporal_fractional.test:194
INSERT INTO t1 VALUES ('10:10:10.999990');
--#
-- source: t/type_temporal_fractional.test:195
SELECT a, CAST(a AS TIME(5)) FROM t1;
--#
-- source: t/type_temporal_fractional.test:196
UPDATE t1 SET a=-a;
--#
-- source: t/type_temporal_fractional.test:200
CREATE TABLE t1 (a TIME(5));
--#
-- source: t/type_temporal_fractional.test:201
INSERT INTO t1 VALUES ('10:10:10.99999');
--#
-- source: t/type_temporal_fractional.test:202
INSERT INTO t1 VALUES ('10:10:10.99998');
--#
-- source: t/type_temporal_fractional.test:203
INSERT INTO t1 VALUES ('10:10:10.99997');
--#
-- source: t/type_temporal_fractional.test:204
INSERT INTO t1 VALUES ('10:10:10.99996');
--#
-- source: t/type_temporal_fractional.test:205
INSERT INTO t1 VALUES ('10:10:10.99995');
--#
-- source: t/type_temporal_fractional.test:206
INSERT INTO t1 VALUES ('10:10:10.99994');
--#
-- source: t/type_temporal_fractional.test:207
INSERT INTO t1 VALUES ('10:10:10.99993');
--#
-- source: t/type_temporal_fractional.test:208
INSERT INTO t1 VALUES ('10:10:10.99992');
--#
-- source: t/type_temporal_fractional.test:209
INSERT INTO t1 VALUES ('10:10:10.99991');
--#
-- source: t/type_temporal_fractional.test:210
INSERT INTO t1 VALUES ('10:10:10.99990');
--#
-- source: t/type_temporal_fractional.test:211
SELECT a, CAST(a AS TIME(4)) FROM t1;
--#
-- source: t/type_temporal_fractional.test:216
CREATE TABLE t1 (a TIME(4));
--#
-- source: t/type_temporal_fractional.test:217
INSERT INTO t1 VALUES ('10:10:10.9999');
--#
-- source: t/type_temporal_fractional.test:218
INSERT INTO t1 VALUES ('10:10:10.9998');
--#
-- source: t/type_temporal_fractional.test:219
INSERT INTO t1 VALUES ('10:10:10.9997');
--#
-- source: t/type_temporal_fractional.test:220
INSERT INTO t1 VALUES ('10:10:10.9996');
--#
-- source: t/type_temporal_fractional.test:221
INSERT INTO t1 VALUES ('10:10:10.9995');
--#
-- source: t/type_temporal_fractional.test:222
INSERT INTO t1 VALUES ('10:10:10.9994');
--#
-- source: t/type_temporal_fractional.test:223
INSERT INTO t1 VALUES ('10:10:10.9993');
--#
-- source: t/type_temporal_fractional.test:224
INSERT INTO t1 VALUES ('10:10:10.9992');
--#
-- source: t/type_temporal_fractional.test:225
INSERT INTO t1 VALUES ('10:10:10.9991');
--#
-- source: t/type_temporal_fractional.test:226
INSERT INTO t1 VALUES ('10:10:10.9990');
--#
-- source: t/type_temporal_fractional.test:232
CREATE TABLE t1 (a TIME(3));
--#
-- source: t/type_temporal_fractional.test:233
INSERT INTO t1 VALUES ('10:10:10.999');
--#
-- source: t/type_temporal_fractional.test:234
INSERT INTO t1 VALUES ('10:10:10.998');
--#
-- source: t/type_temporal_fractional.test:235
INSERT INTO t1 VALUES ('10:10:10.997');
--#
-- source: t/type_temporal_fractional.test:236
INSERT INTO t1 VALUES ('10:10:10.996');
--#
-- source: t/type_temporal_fractional.test:237
INSERT INTO t1 VALUES ('10:10:10.995');
--#
-- source: t/type_temporal_fractional.test:238
INSERT INTO t1 VALUES ('10:10:10.994');
--#
-- source: t/type_temporal_fractional.test:239
INSERT INTO t1 VALUES ('10:10:10.993');
--#
-- source: t/type_temporal_fractional.test:240
INSERT INTO t1 VALUES ('10:10:10.992');
--#
-- source: t/type_temporal_fractional.test:241
INSERT INTO t1 VALUES ('10:10:10.991');
--#
-- source: t/type_temporal_fractional.test:242
INSERT INTO t1 VALUES ('10:10:10.990');
--#
-- source: t/type_temporal_fractional.test:243
SELECT a, CAST(a AS TIME(2)) FROM t1;
--#
-- source: t/type_temporal_fractional.test:248
CREATE TABLE t1 (a TIME(2));
--#
-- source: t/type_temporal_fractional.test:249
INSERT INTO t1 VALUES ('10:10:10.99');
--#
-- source: t/type_temporal_fractional.test:250
INSERT INTO t1 VALUES ('10:10:10.98');
--#
-- source: t/type_temporal_fractional.test:251
INSERT INTO t1 VALUES ('10:10:10.97');
--#
-- source: t/type_temporal_fractional.test:252
INSERT INTO t1 VALUES ('10:10:10.96');
--#
-- source: t/type_temporal_fractional.test:253
INSERT INTO t1 VALUES ('10:10:10.95');
--#
-- source: t/type_temporal_fractional.test:254
INSERT INTO t1 VALUES ('10:10:10.94');
--#
-- source: t/type_temporal_fractional.test:255
INSERT INTO t1 VALUES ('10:10:10.93');
--#
-- source: t/type_temporal_fractional.test:256
INSERT INTO t1 VALUES ('10:10:10.92');
--#
-- source: t/type_temporal_fractional.test:257
INSERT INTO t1 VALUES ('10:10:10.91');
--#
-- source: t/type_temporal_fractional.test:258
INSERT INTO t1 VALUES ('10:10:10.90');
--#
-- source: t/type_temporal_fractional.test:259
SELECT a, CAST(a AS TIME(1)) FROM t1;
--#
-- source: t/type_temporal_fractional.test:264
CREATE TABLE t1 (a TIME(1));
--#
-- source: t/type_temporal_fractional.test:265
INSERT INTO t1 VALUES ('10:10:10.9');
--#
-- source: t/type_temporal_fractional.test:266
INSERT INTO t1 VALUES ('10:10:10.8');
--#
-- source: t/type_temporal_fractional.test:267
INSERT INTO t1 VALUES ('10:10:10.7');
--#
-- source: t/type_temporal_fractional.test:268
INSERT INTO t1 VALUES ('10:10:10.6');
--#
-- source: t/type_temporal_fractional.test:269
INSERT INTO t1 VALUES ('10:10:10.5');
--#
-- source: t/type_temporal_fractional.test:270
INSERT INTO t1 VALUES ('10:10:10.4');
--#
-- source: t/type_temporal_fractional.test:271
INSERT INTO t1 VALUES ('10:10:10.3');
--#
-- source: t/type_temporal_fractional.test:272
INSERT INTO t1 VALUES ('10:10:10.2');
--#
-- source: t/type_temporal_fractional.test:273
INSERT INTO t1 VALUES ('10:10:10.1');
--#
-- source: t/type_temporal_fractional.test:274
INSERT INTO t1 VALUES ('10:10:10.0');
--#
-- source: t/type_temporal_fractional.test:275
SELECT a, CAST(a AS TIME) FROM t1;
--#
-- source: t/type_temporal_fractional.test:283
CREATE TABLE t1 (a6 VARCHAR(32));
--#
-- source: t/type_temporal_fractional.test:284
INSERT INTO t1 VALUES ('00:00:00.000000');
--#
-- source: t/type_temporal_fractional.test:285
INSERT INTO t1 VALUES ('00:00:00.000001');
--#
-- source: t/type_temporal_fractional.test:286
INSERT INTO t1 VALUES ('00:00:00.000002');
--#
-- source: t/type_temporal_fractional.test:287
INSERT INTO t1 VALUES ('00:00:00.000003');
--#
-- source: t/type_temporal_fractional.test:288
INSERT INTO t1 VALUES ('00:00:00.000004');
--#
-- source: t/type_temporal_fractional.test:289
INSERT INTO t1 VALUES ('00:00:00.000005');
--#
-- source: t/type_temporal_fractional.test:290
INSERT INTO t1 VALUES ('00:00:00.000006');
--#
-- source: t/type_temporal_fractional.test:291
INSERT INTO t1 VALUES ('00:00:00.000007');
--#
-- source: t/type_temporal_fractional.test:292
INSERT INTO t1 VALUES ('00:00:00.000008');
--#
-- source: t/type_temporal_fractional.test:293
INSERT INTO t1 VALUES ('00:00:00.000009');
--#
-- source: t/type_temporal_fractional.test:294
INSERT INTO t1 VALUES ('00:00:00.000010');
--#
-- source: t/type_temporal_fractional.test:295
INSERT INTO t1 VALUES ('00:00:00.000011');
--#
-- source: t/type_temporal_fractional.test:296
INSERT INTO t1 VALUES ('00:00:00.000012');
--#
-- source: t/type_temporal_fractional.test:297
INSERT INTO t1 VALUES ('00:00:00.000013');
--#
-- source: t/type_temporal_fractional.test:298
INSERT INTO t1 VALUES ('00:00:00.000014');
--#
-- source: t/type_temporal_fractional.test:299
INSERT INTO t1 VALUES ('00:00:00.000015');
--#
-- source: t/type_temporal_fractional.test:300
INSERT INTO t1 VALUES ('00:00:00.000016');
--#
-- source: t/type_temporal_fractional.test:301
INSERT INTO t1 VALUES ('00:00:00.000099');
--#
-- source: t/type_temporal_fractional.test:302
INSERT INTO t1 VALUES ('00:00:00.000999');
--#
-- source: t/type_temporal_fractional.test:303
INSERT INTO t1 VALUES ('00:00:00.009999');
--#
-- source: t/type_temporal_fractional.test:304
INSERT INTO t1 VALUES ('00:00:00.099999');
--#
-- source: t/type_temporal_fractional.test:305
INSERT INTO t1 VALUES ('00:00:00.100000');
--#
-- source: t/type_temporal_fractional.test:306
INSERT INTO t1 VALUES ('00:00:00.900000');
--#
-- source: t/type_temporal_fractional.test:307
INSERT INTO t1 VALUES ('00:00:00.990000');
--#
-- source: t/type_temporal_fractional.test:308
INSERT INTO t1 VALUES ('00:00:00.999000');
--#
-- source: t/type_temporal_fractional.test:309
INSERT INTO t1 VALUES ('00:00:00.999900');
--#
-- source: t/type_temporal_fractional.test:310
INSERT INTO t1 VALUES ('00:00:00.999990');
--#
-- source: t/type_temporal_fractional.test:311
INSERT INTO t1 VALUES ('00:00:00.999999');
--#
-- source: t/type_temporal_fractional.test:313
INSERT INTO t1 VALUES ('00:00:01.000000');
--#
-- source: t/type_temporal_fractional.test:314
INSERT INTO t1 VALUES ('00:00:01.000001');
--#
-- source: t/type_temporal_fractional.test:315
INSERT INTO t1 VALUES ('00:00:01.000002');
--#
-- source: t/type_temporal_fractional.test:316
INSERT INTO t1 VALUES ('00:00:01.000003');
--#
-- source: t/type_temporal_fractional.test:317
INSERT INTO t1 VALUES ('00:00:01.000004');
--#
-- source: t/type_temporal_fractional.test:318
INSERT INTO t1 VALUES ('00:00:01.000005');
--#
-- source: t/type_temporal_fractional.test:319
INSERT INTO t1 VALUES ('00:00:01.000006');
--#
-- source: t/type_temporal_fractional.test:320
INSERT INTO t1 VALUES ('00:00:01.000007');
--#
-- source: t/type_temporal_fractional.test:321
INSERT INTO t1 VALUES ('00:00:01.000008');
--#
-- source: t/type_temporal_fractional.test:322
INSERT INTO t1 VALUES ('00:00:01.000009');
--#
-- source: t/type_temporal_fractional.test:323
INSERT INTO t1 VALUES ('00:00:01.000010');
--#
-- source: t/type_temporal_fractional.test:324
INSERT INTO t1 VALUES ('00:00:01.000011');
--#
-- source: t/type_temporal_fractional.test:325
INSERT INTO t1 VALUES ('00:00:01.000012');
--#
-- source: t/type_temporal_fractional.test:326
INSERT INTO t1 VALUES ('00:00:01.000013');
--#
-- source: t/type_temporal_fractional.test:327
INSERT INTO t1 VALUES ('00:00:01.000014');
--#
-- source: t/type_temporal_fractional.test:328
INSERT INTO t1 VALUES ('00:00:01.000015');
--#
-- source: t/type_temporal_fractional.test:329
INSERT INTO t1 VALUES ('00:00:01.000016');
--#
-- source: t/type_temporal_fractional.test:330
INSERT INTO t1 VALUES ('00:00:01.000099');
--#
-- source: t/type_temporal_fractional.test:331
INSERT INTO t1 VALUES ('00:00:01.000999');
--#
-- source: t/type_temporal_fractional.test:332
INSERT INTO t1 VALUES ('00:00:01.009999');
--#
-- source: t/type_temporal_fractional.test:333
INSERT INTO t1 VALUES ('00:00:01.090000');
--#
-- source: t/type_temporal_fractional.test:334
INSERT INTO t1 VALUES ('00:00:01.099999');
--#
-- source: t/type_temporal_fractional.test:335
INSERT INTO t1 VALUES ('00:00:01.100000');
--#
-- source: t/type_temporal_fractional.test:336
INSERT INTO t1 VALUES ('00:00:01.900000');
--#
-- source: t/type_temporal_fractional.test:337
INSERT INTO t1 VALUES ('00:00:01.990000');
--#
-- source: t/type_temporal_fractional.test:338
INSERT INTO t1 VALUES ('00:00:01.999000');
--#
-- source: t/type_temporal_fractional.test:339
INSERT INTO t1 VALUES ('00:00:01.999900');
--#
-- source: t/type_temporal_fractional.test:340
INSERT INTO t1 VALUES ('00:00:01.999990');
--#
-- source: t/type_temporal_fractional.test:341
INSERT INTO t1 VALUES ('00:00:01.999999');
--#
-- source: t/type_temporal_fractional.test:343
INSERT INTO t1 VALUES ('00:01:00.000001');
--#
-- source: t/type_temporal_fractional.test:344
INSERT INTO t1 VALUES ('00:01:00.000008');
--#
-- source: t/type_temporal_fractional.test:345
INSERT INTO t1 VALUES ('00:01:00.000015');
--#
-- source: t/type_temporal_fractional.test:346
INSERT INTO t1 VALUES ('00:01:00.000016');
--#
-- source: t/type_temporal_fractional.test:347
INSERT INTO t1 VALUES ('00:01:00.000099');
--#
-- source: t/type_temporal_fractional.test:348
INSERT INTO t1 VALUES ('00:01:00.000999');
--#
-- source: t/type_temporal_fractional.test:349
INSERT INTO t1 VALUES ('00:01:00.009999');
--#
-- source: t/type_temporal_fractional.test:350
INSERT INTO t1 VALUES ('00:01:00.099999');
--#
-- source: t/type_temporal_fractional.test:351
INSERT INTO t1 VALUES ('00:01:00.100000');
--#
-- source: t/type_temporal_fractional.test:352
INSERT INTO t1 VALUES ('00:01:00.900000');
--#
-- source: t/type_temporal_fractional.test:353
INSERT INTO t1 VALUES ('00:01:00.999999');
--#
-- source: t/type_temporal_fractional.test:355
INSERT INTO t1 VALUES ('01:00:00.000001');
--#
-- source: t/type_temporal_fractional.test:356
INSERT INTO t1 VALUES ('01:00:00.000008');
--#
-- source: t/type_temporal_fractional.test:357
INSERT INTO t1 VALUES ('01:00:00.000015');
--#
-- source: t/type_temporal_fractional.test:358
INSERT INTO t1 VALUES ('01:00:00.000016');
--#
-- source: t/type_temporal_fractional.test:359
INSERT INTO t1 VALUES ('01:00:00.000099');
--#
-- source: t/type_temporal_fractional.test:360
INSERT INTO t1 VALUES ('01:00:00.000999');
--#
-- source: t/type_temporal_fractional.test:361
INSERT INTO t1 VALUES ('01:00:00.009999');
--#
-- source: t/type_temporal_fractional.test:362
INSERT INTO t1 VALUES ('01:00:00.099999');
--#
-- source: t/type_temporal_fractional.test:363
INSERT INTO t1 VALUES ('01:00:00.100000');
--#
-- source: t/type_temporal_fractional.test:364
INSERT INTO t1 VALUES ('01:00:00.900000');
--#
-- source: t/type_temporal_fractional.test:365
INSERT INTO t1 VALUES ('01:00:00.990000');
--#
-- source: t/type_temporal_fractional.test:366
INSERT INTO t1 VALUES ('01:00:00.999000');
--#
-- source: t/type_temporal_fractional.test:367
INSERT INTO t1 VALUES ('01:00:00.999900');
--#
-- source: t/type_temporal_fractional.test:368
INSERT INTO t1 VALUES ('01:00:00.999990');
--#
-- source: t/type_temporal_fractional.test:369
INSERT INTO t1 VALUES ('01:00:00.999999');
--#
-- source: t/type_temporal_fractional.test:371
INSERT INTO t1 VALUES ('838:59:58.000001');
--#
-- source: t/type_temporal_fractional.test:372
INSERT INTO t1 VALUES ('838:59:58.000008');
--#
-- source: t/type_temporal_fractional.test:373
INSERT INTO t1 VALUES ('838:59:58.000015');
--#
-- source: t/type_temporal_fractional.test:374
INSERT INTO t1 VALUES ('838:59:58.000016');
--#
-- source: t/type_temporal_fractional.test:375
INSERT INTO t1 VALUES ('838:59:58.000099');
--#
-- source: t/type_temporal_fractional.test:376
INSERT INTO t1 VALUES ('838:59:58.000999');
--#
-- source: t/type_temporal_fractional.test:377
INSERT INTO t1 VALUES ('838:59:58.009999');
--#
-- source: t/type_temporal_fractional.test:378
INSERT INTO t1 VALUES ('838:59:58.099999');
--#
-- source: t/type_temporal_fractional.test:379
INSERT INTO t1 VALUES ('838:59:58.100000');
--#
-- source: t/type_temporal_fractional.test:380
INSERT INTO t1 VALUES ('838:59:58.900000');
--#
-- source: t/type_temporal_fractional.test:381
INSERT INTO t1 VALUES ('838:59:58.990000');
--#
-- source: t/type_temporal_fractional.test:382
INSERT INTO t1 VALUES ('838:59:58.999000');
--#
-- source: t/type_temporal_fractional.test:383
INSERT INTO t1 VALUES ('838:59:58.999900');
--#
-- source: t/type_temporal_fractional.test:384
INSERT INTO t1 VALUES ('838:59:58.999990');
--#
-- source: t/type_temporal_fractional.test:385
INSERT INTO t1 VALUES ('838:59:58.999999');
--#
-- source: t/type_temporal_fractional.test:386
INSERT INTO t1 VALUES ('838:59:59.000000');
--#
-- source: t/type_temporal_fractional.test:387
INSERT INTO t1 SELECT CONCAT('-', a6) FROM t1;
--#
-- source: t/type_temporal_fractional.test:388
ALTER TABLE t1
  ADD a0 VARCHAR(32),
  ADD a1 VARCHAR(32), ADD a2 VARCHAR(32), ADD a3 VARCHAR(32),
  ADD a4 VARCHAR(32), ADD a5 VARCHAR(32),
  ADD t0 TIME(0),
  ADD t1 TIME(1), ADD t2 TIME(2), ADD t3 TIME(3),
  ADD t4 TIME(4), ADD t5 TIME(5), ADD t6 TIME(6);
--#
-- source: t/type_temporal_fractional.test:395
UPDATE t1 SET
  a0=LEFT(a6, LENGTH(a6) - 6),
  a1=LEFT(a6, LENGTH(a6) - 5),
  a2=LEFT(a6, LENGTH(a6) - 4),
  a3=LEFT(a6, LENGTH(a6) - 3),
  a4=LEFT(a6, LENGTH(a6) - 2),
  a5=LEFT(a6, LENGTH(a6) - 1);
--#
-- source: t/type_temporal_fractional.test:402
UPDATE t1 SET t0=a0, t1=a1, t2=a2, t3=a3, t4=a4, t5=a5, t6= a6;
--#
-- source: t/type_temporal_fractional.test:403
SELECT a6, t6, HEX(WEIGHT_STRING(t6)) FROM t1 ORDER BY t6;
--#
-- source: t/type_temporal_fractional.test:404
SELECT a5, t5, HEX(WEIGHT_STRING(t5)) FROM t1 ORDER BY t5, a6;
--#
-- source: t/type_temporal_fractional.test:405
SELECT a4, t4, HEX(WEIGHT_STRING(t4)) FROM t1 ORDER BY t4, a6;
--#
-- source: t/type_temporal_fractional.test:406
SELECT a3, t3, HEX(WEIGHT_STRING(t3)) FROM t1 ORDER BY t3, a6;
--#
-- source: t/type_temporal_fractional.test:407
SELECT a2, t2, HEX(WEIGHT_STRING(t2)) FROM t1 ORDER BY t2, a6;
--#
-- source: t/type_temporal_fractional.test:408
SELECT a1, t1, HEX(WEIGHT_STRING(t1)) FROM t1 ORDER BY t1, a6;
--#
-- source: t/type_temporal_fractional.test:409
CREATE VIEW v1 AS
SELECT a6, t0, t1, t2, t3, t4, t5, t6,
HEX(WEIGHT_STRING(t0)) as wst0,
HEX(WEIGHT_STRING(t1)) as wst1,
HEX(WEIGHT_STRING(t2)) as wst2,
HEX(WEIGHT_STRING(t3)) as wst3,
HEX(WEIGHT_STRING(t4)) as wst4,
HEX(WEIGHT_STRING(t5)) as wst5,
HEX(WEIGHT_STRING(t6)) as wst6
FROM t1;
--#
-- source: t/type_temporal_fractional.test:430
CREATE TABLE t1 (a TIME(0) NOT NULL);
--#
-- source: t/type_temporal_fractional.test:440
CREATE TABLE t1 (a TIME(7));
--#
-- source: t/type_temporal_fractional.test:442
CREATE TABLE t1 (a TIME(31));
--#
-- source: t/type_temporal_fractional.test:450
SELECT CURTIME(7);
--#
-- source: t/type_temporal_fractional.test:452
SELECT CURTIME(31);
--#
-- source: t/type_temporal_fractional.test:457
CREATE TABLE t1 (a TIME(6) NOT NULL);
--#
-- source: t/type_temporal_fractional.test:458
INSERT INTO t1 VALUES ('-838:59:59.000000');
--#
-- source: t/type_temporal_fractional.test:459
INSERT INTO t1 VALUES ('-01:00:00.999999');
--#
-- source: t/type_temporal_fractional.test:460
INSERT INTO t1 VALUES ('-01:00:00.000001');
--#
-- source: t/type_temporal_fractional.test:461
INSERT INTO t1 VALUES ('-01:00:00.000000');
--#
-- source: t/type_temporal_fractional.test:462
INSERT INTO t1 VALUES ('-00:00:00.000001');
--#
-- source: t/type_temporal_fractional.test:464
INSERT INTO t1 VALUES ('23:59:59.999999');
--#
-- source: t/type_temporal_fractional.test:465
INSERT INTO t1 VALUES ('01:02:03');
--#
-- source: t/type_temporal_fractional.test:466
INSERT INTO t1 VALUES ('01:02:03.4');
--#
-- source: t/type_temporal_fractional.test:467
INSERT INTO t1 VALUES ('01:02:03.45');
--#
-- source: t/type_temporal_fractional.test:468
INSERT INTO t1 VALUES ('01:02:03.456');
--#
-- source: t/type_temporal_fractional.test:469
INSERT INTO t1 VALUES ('01:02:03.4567');
--#
-- source: t/type_temporal_fractional.test:470
INSERT INTO t1 VALUES ('01:02:03.45678');
--#
-- source: t/type_temporal_fractional.test:471
INSERT INTO t1 VALUES ('01:02:03.4567891');
--#
-- source: t/type_temporal_fractional.test:474
SELECT * FROM t1 ORDER BY a DESC;
--#
-- source: t/type_temporal_fractional.test:475
SELECT * FROM t1 WHERE a='01:02:03.45';
--#
-- source: t/type_temporal_fractional.test:476
SELECT * FROM t1 WHERE a='01:02:03.4567';
--#
-- source: t/type_temporal_fractional.test:477
SELECT * FROM t1 WHERE a='01:02:03.45670';
--#
-- source: t/type_temporal_fractional.test:478
SELECT * FROM t1 WHERE a='01:02:03.456700';
--#
-- source: t/type_temporal_fractional.test:479
SELECT * FROM t1 WHERE a BETWEEN '01:02:00' AND '01:03:00';
--#
-- source: t/type_temporal_fractional.test:481
ALTER TABLE t1 ADD KEY(a);
--#
-- source: t/type_temporal_fractional.test:487
EXPLAIN SELECT * FROM t1 WHERE a='01:02:03.456700';
--#
-- source: t/type_temporal_fractional.test:498
INSERT INTO t1 VALUES ('-24:00:00'), ('24:00:00');
--#
-- source: t/type_temporal_fractional.test:499
INSERT INTO t1 VALUES ('-1 00:00:00'), ('1 00:00:00');
--#
-- source: t/type_temporal_fractional.test:500
INSERT INTO t1 VALUES ('-10 00:00:00'), ('10 00:00:00');
--#
-- source: t/type_temporal_fractional.test:508
INSERT INTO t1 VALUES (1122), ('1:2:3'), ('112233'),('-00:00:00'),('-00:00:00.000000');
--#
-- source: t/type_temporal_fractional.test:517
INSERT INTO t1 VALUES (106060);
--#
-- source: t/type_temporal_fractional.test:518
INSERT INTO t1 VALUES (106060.0);
--#
-- source: t/type_temporal_fractional.test:519
INSERT INTO t1 VALUES (106060e0);
--#
-- source: t/type_temporal_fractional.test:520
INSERT INTO t1 VALUES ('106060');
--#
-- source: t/type_temporal_fractional.test:527
SET sql_mode=traditional;
--#
-- source: t/type_temporal_fractional.test:530
INSERT INTO t1 VALUES ('00:00:00.111111 xxx');
--#
-- source: t/type_temporal_fractional.test:540
INSERT INTO t1 VALUES ('838:59:59.0000009');
--#
-- source: t/type_temporal_fractional.test:542
INSERT INTO t1 VALUES ('-838:59:59.0000009');
--#
-- source: t/type_temporal_fractional.test:544
INSERT INTO t1 VALUES (CAST(0xFFFFFFFF00000000 AS SIGNED));
--#
-- source: t/type_temporal_fractional.test:546
INSERT INTO t1 VALUES (CAST(0xFFFFFFFF00000000 AS UNSIGNED));
--#
-- source: t/type_temporal_fractional.test:555
INSERT INTO t1 VALUES (105959.1234567);
--#
-- source: t/type_temporal_fractional.test:556
INSERT INTO t1 VALUES ('00:00:00.1111110');
--#
-- source: t/type_temporal_fractional.test:557
INSERT INTO t1 VALUES ('00:00:00.1111111');
--#
-- source: t/type_temporal_fractional.test:558
INSERT INTO t1 VALUES ('00:00:00.1111114');
--#
-- source: t/type_temporal_fractional.test:559
INSERT INTO t1 VALUES ('00:00:00.1111115');
--#
-- source: t/type_temporal_fractional.test:560
INSERT INTO t1 VALUES ('00:00:00.1111119');
--#
-- source: t/type_temporal_fractional.test:563
INSERT INTO t1 VALUES (0.1111110);
--#
-- source: t/type_temporal_fractional.test:564
INSERT INTO t1 VALUES (0.1111111);
--#
-- source: t/type_temporal_fractional.test:565
INSERT INTO t1 VALUES (0.1111114);
--#
-- source: t/type_temporal_fractional.test:566
INSERT INTO t1 VALUES (0.1111115);
--#
-- source: t/type_temporal_fractional.test:567
INSERT INTO t1 VALUES (0.1111119);
--#
-- source: t/type_temporal_fractional.test:570
INSERT INTO t1 VALUES (0.1111110e0);
--#
-- source: t/type_temporal_fractional.test:571
INSERT INTO t1 VALUES (0.1111111e0);
--#
-- source: t/type_temporal_fractional.test:572
INSERT INTO t1 VALUES (0.1111114e0);
--#
-- source: t/type_temporal_fractional.test:573
INSERT INTO t1 VALUES (0.1111115e0);
--#
-- source: t/type_temporal_fractional.test:574
INSERT INTO t1 VALUES (0.1111119e0);
--#
-- source: t/type_temporal_fractional.test:585
INSERT INTO t1 VALUES ( 100000000000000000.1);
--#
-- source: t/type_temporal_fractional.test:586
INSERT INTO t1 VALUES ( 100000000000000000.1e0);
--#
-- source: t/type_temporal_fractional.test:587
INSERT INTO t1 VALUES (-100000000000000000.1);
--#
-- source: t/type_temporal_fractional.test:588
INSERT INTO t1 VALUES (-100000000000000000.1e0);
--#
-- source: t/type_temporal_fractional.test:589
INSERT INTO t1 VALUES (1000000000.0 * 1000000000);
--#
-- source: t/type_temporal_fractional.test:590
INSERT INTO t1 VALUES (-1000000000.0 * 1000000000);
--#
-- source: t/type_temporal_fractional.test:607
INSERT INTO t1 VALUES ('-99:00:00.000000');
--#
-- source: t/type_temporal_fractional.test:608
INSERT INTO t1 VALUES ('-99:00:00.000001');
--#
-- source: t/type_temporal_fractional.test:609
INSERT INTO t1 VALUES ('-99:00:00.000002');
--#
-- source: t/type_temporal_fractional.test:611
INSERT INTO t1 VALUES ('-00:00:00.000002');
--#
-- source: t/type_temporal_fractional.test:615
INSERT INTO t1 VALUES ('10:00:00.000000');
--#
-- source: t/type_temporal_fractional.test:616
INSERT INTO t1 VALUES ('10:00:00.000001');
--#
-- source: t/type_temporal_fractional.test:617
INSERT INTO t1 VALUES ('10:00:00.000002');
--#
-- source: t/type_temporal_fractional.test:618
INSERT INTO t1 VALUES ('99:00:00.000000');
--#
-- source: t/type_temporal_fractional.test:619
INSERT INTO t1 VALUES ('99:00:00.000001');
--#
-- source: t/type_temporal_fractional.test:620
INSERT INTO t1 VALUES ('99:00:00.000002');
--#
-- source: t/type_temporal_fractional.test:621
SELECT * FROM t1 WHERE a IN ('00:00:00', '-99:00:00.000001', '99:00:00.000002');
--#
-- source: t/type_temporal_fractional.test:622
SELECT * FROM t1 WHERE a IN (0, -990000, 990000);
--#
-- source: t/type_temporal_fractional.test:623
SELECT * FROM t1 WHERE a IN (0.000001, -990000.000001, 990000.000001);
--#
-- source: t/type_temporal_fractional.test:628
EXPLAIN SELECT * FROM t1 WHERE a IN (990000,0);
--#
-- source: t/type_temporal_fractional.test:659
INSERT INTO t1 VALUES ('00:01:03.1');
--#
-- source: t/type_temporal_fractional.test:660
INSERT INTO t1 VALUES ('00:01:03.12');
--#
-- source: t/type_temporal_fractional.test:661
INSERT INTO t1 VALUES ('00:01:03.123');
--#
-- source: t/type_temporal_fractional.test:662
INSERT INTO t1 VALUES ('00:01:03.1234');
--#
-- source: t/type_temporal_fractional.test:663
INSERT INTO t1 VALUES ('00:01:03.12345');
--#
-- source: t/type_temporal_fractional.test:664
INSERT INTO t1 VALUES ('00:01:03.123456');
--#
-- source: t/type_temporal_fractional.test:665
CREATE TABLE t2 (a TIME(6));
--#
-- source: t/type_temporal_fractional.test:667
SELECT * FROM t1, t2 WHERE t1.a=t2.a ORDER BY t1.a, t2.a;
--#
-- source: t/type_temporal_fractional.test:670
ALTER TABLE t2 ADD KEY(a);
--#
-- source: t/type_temporal_fractional.test:681
INSERT INTO t1 VALUES ('-836:59:59.000000');
--#
-- source: t/type_temporal_fractional.test:682
INSERT INTO t1 VALUES ('10:11:12.000000');
--#
-- source: t/type_temporal_fractional.test:683
INSERT INTO t1 VALUES ('10:11:12.000001');
--#
-- source: t/type_temporal_fractional.test:684
INSERT INTO t1 VALUES ('10:11:12.000002');
--#
-- source: t/type_temporal_fractional.test:685
INSERT INTO t1 VALUES ('10:11:13.000000');
--#
-- source: t/type_temporal_fractional.test:686
INSERT INTO t1 VALUES ('10:11:13.000001');
--#
-- source: t/type_temporal_fractional.test:687
INSERT INTO t1 VALUES ('10:11:13.000002');
--#
-- source: t/type_temporal_fractional.test:688
INSERT INTO t1 VALUES ('835:59:59.999999');
--#
-- source: t/type_temporal_fractional.test:689
INSERT INTO t1 VALUES ('836:59:59.000000');
--#
-- source: t/type_temporal_fractional.test:690
CREATE TABLE t2 (a TIME);
--#
-- source: t/type_temporal_fractional.test:691
INSERT INTO t2 VALUES ('10:11:12');
--#
-- source: t/type_temporal_fractional.test:692
INSERT INTO t2 VALUES ('10:11:13');
--#
-- source: t/type_temporal_fractional.test:693
INSERT INTO t2 VALUES ('-836:59:59');
--#
-- source: t/type_temporal_fractional.test:694
INSERT INTO t2 VALUES ('836:59:59');
--#
-- source: t/type_temporal_fractional.test:704
CREATE TABLE t1 (a TIME(6), UNIQUE(a));
--#
-- source: t/type_temporal_fractional.test:705
INSERT INTO t1 VALUES ('00:01:02');
--#
-- source: t/type_temporal_fractional.test:706
INSERT INTO t1 VALUES ('00:01:02.1');
--#
-- source: t/type_temporal_fractional.test:707
INSERT INTO t1 VALUES ('00:01:02.12');
--#
-- source: t/type_temporal_fractional.test:708
INSERT INTO t1 VALUES ('00:01:02.123');
--#
-- source: t/type_temporal_fractional.test:709
INSERT INTO t1 VALUES ('00:01:02.1234');
--#
-- source: t/type_temporal_fractional.test:710
INSERT INTO t1 VALUES ('00:01:02.12345');
--#
-- source: t/type_temporal_fractional.test:720
INSERT INTO t1 VALUES ('00:01:02.0');
--#
-- source: t/type_temporal_fractional.test:721
INSERT INTO t1 VALUES ('00:01:02.01');
--#
-- source: t/type_temporal_fractional.test:722
INSERT INTO t1 VALUES ('00:01:02.010');
--#
-- source: t/type_temporal_fractional.test:723
INSERT INTO t1 VALUES ('00:01:02.02');
--#
-- source: t/type_temporal_fractional.test:724
INSERT INTO t1 VALUES ('00:01:02.020');
--#
-- source: t/type_temporal_fractional.test:732
INSERT INTO t1 VALUES (1, '00:01:02.000001');
--#
-- source: t/type_temporal_fractional.test:733
INSERT INTO t1 VALUES (1, '00:01:02');
--#
-- source: t/type_temporal_fractional.test:734
INSERT INTO t1 VALUES (2, '10:01:02');
--#
-- source: t/type_temporal_fractional.test:735
INSERT INTO t1 VALUES (2, '10:01:02.000001');
--#
-- source: t/type_temporal_fractional.test:736
INSERT INTO t1 VALUES (3, '10:11:02');
--#
-- source: t/type_temporal_fractional.test:737
INSERT INTO t1 VALUES (3, '10:11:02.000001');
--#
-- source: t/type_temporal_fractional.test:738
SELECT MIN(b), MAX(b) FROM t1;
--#
-- source: t/type_temporal_fractional.test:739
SELECT a, MIN(b), MAX(b) FROM t1 GROUP BY a;
--#
-- source: t/type_temporal_fractional.test:740
UPDATE t1 SET b=-b;
--#
-- source: t/type_temporal_fractional.test:749
CREATE TABLE t1
(
  t0 TIME,
  t1 TIME(1), t2 TIME(2), t3 TIME(3),
  t4 TIME(4), t5 TIME(5), t6 TIME(6)
);
--#
-- source: t/type_temporal_fractional.test:755
INSERT INTO t1 VALUES
(
  '10:10:10',
  '10:10:10.9', '10:10:10.99', '10:10:10.999',
  '10:10:10.9999', '10:10:10.99999', '10:10:10.999999'
);
--#
-- source: t/type_temporal_fractional.test:761
CREATE TABLE t2 AS
SELECT
  MAX(t0) + 1,
  MAX(t1) + 1, MAX(t2) + 1, MAX(t3) + 1,
  MAX(t4) + 1, MAX(t5) + 1, MAX(t6) + 1
FROM t1;
--#
-- source: t/type_temporal_fractional.test:770
CREATE TABLE t2 AS
SELECT
  MAX(t0) + 1.1,
  MAX(t1) + 1.1, MAX(t2) + 1.1, MAX(t3) + 1.1,
  MAX(t4) + 1.1, MAX(t5) + 1.1, MAX(t6) + 1.1
FROM t1;
--#
-- source: t/type_temporal_fractional.test:779
CREATE TABLE t2 AS
SELECT
  MAX(t0) + 1.0e0,
  MAX(t1) + 1.0e0, MAX(t2) + 1.0e0, MAX(t3) + 1.0e0,
  MAX(t4) + 1.0e0, MAX(t5) + 1.0e0, MAX(t6) + 1.0e0
FROM t1;
--#
-- source: t/type_temporal_fractional.test:788
SELECT
  MAX(t0) + 1,
  MAX(t1) + 1, MAX(t2) + 1, MAX(t3) + 1,
  MAX(t4) + 1, MAX(t5) + 1, MAX(t6) + 1
FROM t1;
--#
-- source: t/type_temporal_fractional.test:793
SELECT
  CAST(MAX(t0) AS SIGNED),
  CAST(MAX(t1) AS SIGNED), CAST(MAX(t2) AS SIGNED), CAST(MAX(t3) AS SIGNED),
  CAST(MAX(t4) AS SIGNED), CAST(MAX(t5) AS SIGNED), CAST(MAX(t6) AS SIGNED)
FROM t1;
--#
-- source: t/type_temporal_fractional.test:803
SELECT LEAST(CAST('00:00:00.1' as TIME(6)), '00:00:01.1') AS a;
--#
-- source: t/type_temporal_fractional.test:805
SELECT GREATEST(CAST('00:00:00.1' as TIME(6)), '00:00:01.1') AS a;
--#
-- source: t/type_temporal_fractional.test:818
INSERT INTO t1 VALUES ('838:59:59.999999');
--#
-- source: t/type_temporal_fractional.test:819
INSERT INTO t1 VALUES ('838:59:59');
--#
-- source: t/type_temporal_fractional.test:820
INSERT INTO t1 VALUES ('838:59:59.0000001');
--#
-- source: t/type_temporal_fractional.test:821
INSERT INTO t1 VALUES ('838:59:59.0000002');
--#
-- source: t/type_temporal_fractional.test:822
INSERT INTO t1 VALUES ('838:59:59.0000003');
--#
-- source: t/type_temporal_fractional.test:823
INSERT INTO t1 VALUES ('838:59:59.0000004');
--#
-- source: t/type_temporal_fractional.test:824
INSERT INTO t1 VALUES ('838:59:59.0000005');
--#
-- source: t/type_temporal_fractional.test:825
INSERT INTO t1 VALUES ('838:59:59.0000006');
--#
-- source: t/type_temporal_fractional.test:826
INSERT INTO t1 VALUES ('838:59:59.0000007');
--#
-- source: t/type_temporal_fractional.test:827
INSERT INTO t1 VALUES ('838:59:59.0000008');
--#
-- source: t/type_temporal_fractional.test:829
INSERT INTO t1 VALUES ('838:59:59.1');
--#
-- source: t/type_temporal_fractional.test:830
INSERT INTO t1 VALUES ('839:00:00');
--#
-- source: t/type_temporal_fractional.test:831
INSERT INTO t1 VALUES ('-838:59:59');
--#
-- source: t/type_temporal_fractional.test:832
INSERT INTO t1 VALUES ('-838:59:59.0000001');
--#
-- source: t/type_temporal_fractional.test:833
INSERT INTO t1 VALUES ('-838:59:59.0000002');
--#
-- source: t/type_temporal_fractional.test:834
INSERT INTO t1 VALUES ('-838:59:59.0000003');
--#
-- source: t/type_temporal_fractional.test:835
INSERT INTO t1 VALUES ('-838:59:59.0000004');
--#
-- source: t/type_temporal_fractional.test:836
INSERT INTO t1 VALUES ('-838:59:59.0000005');
--#
-- source: t/type_temporal_fractional.test:837
INSERT INTO t1 VALUES ('-838:59:59.0000006');
--#
-- source: t/type_temporal_fractional.test:838
INSERT INTO t1 VALUES ('-838:59:59.0000007');
--#
-- source: t/type_temporal_fractional.test:839
INSERT INTO t1 VALUES ('-838:59:59.0000008');
--#
-- source: t/type_temporal_fractional.test:841
INSERT INTO t1 VALUES ('-838:59:59.000001');
--#
-- source: t/type_temporal_fractional.test:842
INSERT INTO t1 VALUES ('-838:59:59.999999');
--#
-- source: t/type_temporal_fractional.test:843
INSERT INTO t1 VALUES ('-839:00:00');
--#
-- source: t/type_temporal_fractional.test:844
INSERT INTO t1 VALUES ('-839:00:00.1');
--#
-- source: t/type_temporal_fractional.test:853
INSERT INTO t1 VALUES (20203);
--#
-- source: t/type_temporal_fractional.test:854
INSERT INTO t1 VALUES (8385959);
--#
-- source: t/type_temporal_fractional.test:855
INSERT INTO t1 VALUES (8390000);
--#
-- source: t/type_temporal_fractional.test:856
INSERT INTO t1 VALUES (-8385959);
--#
-- source: t/type_temporal_fractional.test:857
INSERT INTO t1 VALUES (-8390000);
--#
-- source: t/type_temporal_fractional.test:865
INSERT INTO t1 VALUES (20203.4);
--#
-- source: t/type_temporal_fractional.test:866
INSERT INTO t1 VALUES (20203.45);
--#
-- source: t/type_temporal_fractional.test:867
INSERT INTO t1 VALUES (20203.456);
--#
-- source: t/type_temporal_fractional.test:868
INSERT INTO t1 VALUES (20203.4567);
--#
-- source: t/type_temporal_fractional.test:869
INSERT INTO t1 VALUES (20203.45678);
--#
-- source: t/type_temporal_fractional.test:870
INSERT INTO t1 VALUES (20203.456789);
--#
-- source: t/type_temporal_fractional.test:871
INSERT INTO t1 VALUES (20203.4567894);
--#
-- source: t/type_temporal_fractional.test:872
INSERT INTO t1 VALUES (20203.4567895);
--#
-- source: t/type_temporal_fractional.test:873
INSERT INTO t1 VALUES (20203.4567896);
--#
-- source: t/type_temporal_fractional.test:874
INSERT INTO t1 VALUES (20203.456789678);
--#
-- source: t/type_temporal_fractional.test:875
INSERT INTO t1 VALUES (8385959.999999);
--#
-- source: t/type_temporal_fractional.test:876
INSERT INTO t1 VALUES (8385959.000000);
--#
-- source: t/type_temporal_fractional.test:877
INSERT INTO t1 VALUES (8385959.0000001);
--#
-- source: t/type_temporal_fractional.test:878
INSERT INTO t1 VALUES (8385959.0000002);
--#
-- source: t/type_temporal_fractional.test:879
INSERT INTO t1 VALUES (8385959.0000003);
--#
-- source: t/type_temporal_fractional.test:880
INSERT INTO t1 VALUES (8385959.0000004);
--#
-- source: t/type_temporal_fractional.test:881
INSERT INTO t1 VALUES (8385959.0000005);
--#
-- source: t/type_temporal_fractional.test:882
INSERT INTO t1 VALUES (8385959.0000006);
--#
-- source: t/type_temporal_fractional.test:883
INSERT INTO t1 VALUES (8385959.0000007);
--#
-- source: t/type_temporal_fractional.test:884
INSERT INTO t1 VALUES (8385959.0000008);
--#
-- source: t/type_temporal_fractional.test:885
INSERT INTO t1 VALUES (8385959.0000009);
--#
-- source: t/type_temporal_fractional.test:886
INSERT INTO t1 VALUES (8385959.000001);
--#
-- source: t/type_temporal_fractional.test:887
INSERT INTO t1 VALUES (8390000.000000);
--#
-- source: t/type_temporal_fractional.test:888
INSERT INTO t1 VALUES (-8385959.000000);
--#
-- source: t/type_temporal_fractional.test:889
INSERT INTO t1 VALUES (-8385959.0000001);
--#
-- source: t/type_temporal_fractional.test:890
INSERT INTO t1 VALUES (-8385959.0000002);
--#
-- source: t/type_temporal_fractional.test:891
INSERT INTO t1 VALUES (-8385959.0000003);
--#
-- source: t/type_temporal_fractional.test:892
INSERT INTO t1 VALUES (-8385959.0000004);
--#
-- source: t/type_temporal_fractional.test:893
INSERT INTO t1 VALUES (-8385959.0000005);
--#
-- source: t/type_temporal_fractional.test:894
INSERT INTO t1 VALUES (-8385959.0000006);
--#
-- source: t/type_temporal_fractional.test:895
INSERT INTO t1 VALUES (-8385959.0000007);
--#
-- source: t/type_temporal_fractional.test:896
INSERT INTO t1 VALUES (-8385959.0000008);
--#
-- source: t/type_temporal_fractional.test:897
INSERT INTO t1 VALUES (-8385959.0000009);
--#
-- source: t/type_temporal_fractional.test:898
INSERT INTO t1 VALUES (-8385959.000001);
--#
-- source: t/type_temporal_fractional.test:899
INSERT INTO t1 VALUES (-8390000.000000);
--#
-- source: t/type_temporal_fractional.test:900
INSERT INTO t1 VALUES (-8385959.999999);
--#
-- source: t/type_temporal_fractional.test:908
INSERT INTO t1 VALUES (123.4567e-3);
--#
-- source: t/type_temporal_fractional.test:909
INSERT INTO t1 VALUES (123.4567e-2);
--#
-- source: t/type_temporal_fractional.test:910
INSERT INTO t1 VALUES (123.4567e-1);
--#
-- source: t/type_temporal_fractional.test:911
INSERT INTO t1 VALUES (123.4567e0);
--#
-- source: t/type_temporal_fractional.test:912
INSERT INTO t1 VALUES (123.4567e1);
--#
-- source: t/type_temporal_fractional.test:913
INSERT INTO t1 VALUES (123.4567e2);
--#
-- source: t/type_temporal_fractional.test:914
INSERT INTO t1 VALUES (123.4567e3);
--#
-- source: t/type_temporal_fractional.test:915
INSERT INTO t1 VALUES (8385959.999999e0);
--#
-- source: t/type_temporal_fractional.test:916
INSERT INTO t1 VALUES (8385959e0);
--#
-- source: t/type_temporal_fractional.test:917
INSERT INTO t1 VALUES (8385959.1e0);
--#
-- source: t/type_temporal_fractional.test:918
INSERT INTO t1 VALUES (8390000.0e0);
--#
-- source: t/type_temporal_fractional.test:919
INSERT INTO t1 VALUES (-8385959.0e0);
--#
-- source: t/type_temporal_fractional.test:920
INSERT INTO t1 VALUES (-8385959.1e0);
--#
-- source: t/type_temporal_fractional.test:921
INSERT INTO t1 VALUES (-8385959.999999e0);
--#
-- source: t/type_temporal_fractional.test:922
INSERT INTO t1 VALUES (-8390000.0e0);
--#
-- source: t/type_temporal_fractional.test:929
CREATE TABLE t1 (t0 TIME, t6 TIME(6), i INT, d DECIMAL(20,6), f DOUBLE);
--#
-- source: t/type_temporal_fractional.test:930
INSERT INTO t1 (t0) VALUES ('11:22:33');
--#
-- source: t/type_temporal_fractional.test:931
UPDATE t1 SET t6=t0, i=t0, d=t0, f=t0;
--#
-- source: t/type_temporal_fractional.test:933
UPDATE t1 SET t6='11:22:33.123';
--#
-- source: t/type_temporal_fractional.test:934
UPDATE t1 SET t0=t6, i=t6, d=t6, f=t6;
--#
-- source: t/type_temporal_fractional.test:936
UPDATE t1 SET i=112233, d=112233.123, f=112233.123;
--#
-- source: t/type_temporal_fractional.test:937
UPDATE t1 SET t6=i;
--#
-- source: t/type_temporal_fractional.test:938
SELECT t6 FROM t1;
--#
-- source: t/type_temporal_fractional.test:939
UPDATE t1 SET t6=d;
--#
-- source: t/type_temporal_fractional.test:941
UPDATE t1 SET t6=f;
--#
-- source: t/type_temporal_fractional.test:952
INSERT INTO t1 VALUES ('-11:22:33.123456');
--#
-- source: t/type_temporal_fractional.test:954
INSERT INTO t2 VALUES (112233);
--#
-- source: t/type_temporal_fractional.test:955
INSERT INTO t2 VALUES (-112233);
--#
-- source: t/type_temporal_fractional.test:969
INSERT INTO t2 VALUES (-112233.123456);
--#
-- source: t/type_temporal_fractional.test:981
CREATE TABLE t2 (b DECIMAL(20,3));
--#
-- source: t/type_temporal_fractional.test:995
CREATE TABLE t2 (b DOUBLE);
--#
-- source: t/type_temporal_fractional.test:1024
SELECT a, a + 0, a + 1, a + 1.0, a + 1e0 FROM t1;
--#
-- source: t/type_temporal_fractional.test:1025
CREATE TABLE t2 AS SELECT a + 1 AS i, a + 1.0 AS d, a + 1e0 AS f FROM t1;
--#
-- source: t/type_temporal_fractional.test:1032
CREATE TABLE t1 (t0 TIME, t3 TIME(3), t6 TIME(6));
--#
-- source: t/type_temporal_fractional.test:1058
SET @t='800:11:12.123456';
--#
-- source: t/type_temporal_fractional.test:1060
INSERT INTO t1 VALUES (@t, @t, @t);
--#
-- source: t/type_temporal_fractional.test:1064
SET @t='800:11:12.000000';
--#
-- source: t/type_temporal_fractional.test:1069
CREATE TABLE t2 AS SELECT
  MIN(t0), MAX(t0), AVG(t0), SUM(t0),
  MIN(t3), MAX(t3), AVG(t3), SUM(t3),
  MIN(t6), MAX(t6), AVG(t6), SUM(t6)
FROM t1;
--#
-- source: t/type_temporal_fractional.test:1087
INSERT INTO t1 VALUES ('01:00:00.000000');
--#
-- source: t/type_temporal_fractional.test:1089
SELECT ADDTIME(a, '00:00:00.000001') FROM t1;
--#
-- source: t/type_temporal_fractional.test:1090
SELECT ADDTIME(a, '10:00:00.000001') FROM t1;
--#
-- source: t/type_temporal_fractional.test:1091
SELECT ADDTIME(a, a) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1092
SELECT SUBTIME(a, '00:00:00.000001') FROM t1;
--#
-- source: t/type_temporal_fractional.test:1093
SELECT SUBTIME(a, '10:00:00.000001') FROM t1;
--#
-- source: t/type_temporal_fractional.test:1094
SELECT SUBTIME(a, a) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1095
SELECT TIMEDIFF(a, '00:00:00.000001') FROM t1;
--#
-- source: t/type_temporal_fractional.test:1096
SELECT TIMEDIFF('00:00:00.000001', a) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1097
SELECT TIMEDIFF(a, a) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1098
SELECT TIMEDIFF(CAST(a AS TIME(0)), CAST('10:10:10' AS TIME(0))) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1099
CREATE TABLE t2 AS SELECT
  ADDTIME(a, '00:00:00.000001'),
  ADDTIME(a,a),
  SUBTIME(a, '00:00:00.000001'),
  SUBTIME(a,a),
  TIMEDIFF(a,'00:00:00.000001'),
  TIMEDIFF(a,a),
  TIMEDIFF(CAST(a AS TIME(0)), CAST('10:10:10' AS TIME(0)))
FROM t1;
--#
-- source: t/type_temporal_fractional.test:1110
CREATE TABLE t2 AS SELECT MAX(ADDTIME(a, '00:00:00.1')) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1179
SELECT CAST('00:00:00' AS TIME) + INTERVAL 2000 HOUR;
--#
-- source: t/type_temporal_fractional.test:1180
SELECT TIME(CAST('00:00:00' AS TIME) + INTERVAL 34 DAY);
--#
-- source: t/type_temporal_fractional.test:1181
SELECT TIME(CAST('00:00:00' AS TIME) + INTERVAL 35 DAY);
--#
-- source: t/type_temporal_fractional.test:1182
SELECT TIME(CAST('00:00:00' AS TIME) + INTERVAL 1 MONTH);
--#
-- source: t/type_temporal_fractional.test:1183
SELECT TIME(CAST('00:00:00' AS TIME) + INTERVAL 1 YEAR);
--#
-- source: t/type_temporal_fractional.test:1184
SET @@timestamp=UNIX_TIMESTAMP('2001-01-01 00:00:00');
--#
-- source: t/type_temporal_fractional.test:1185
SELECT CAST(CAST('00:00:00.123456' AS TIME(6)) + INTERVAL 1 DAY AS DATETIME(6));
--#
-- source: t/type_temporal_fractional.test:1186
SET @@timestamp=default;
--#
-- source: t/type_temporal_fractional.test:1187
SELECT CAST(CAST('2001-01-01 00:00:00.123456' AS DATETIME(6)) + INTERVAL 30 HOUR AS TIME(6));
--#
-- source: t/type_temporal_fractional.test:1189
INSERT INTO t1 VALUES ('-10:00:00.1'), ('00:00:00.1'), ('10:00:00.1');
--#
-- source: t/type_temporal_fractional.test:1190
SELECT a, a + INTERVAL 1 HOUR, a - INTERVAL 1 HOUR FROM t1;
--#
-- source: t/type_temporal_fractional.test:1191
SELECT a, a + INTERVAL 1 SECOND, a - INTERVAL 1 SECOND FROM t1;
--#
-- source: t/type_temporal_fractional.test:1192
SELECT a, a + INTERVAL 1.1 SECOND, a - INTERVAL 1.1 SECOND FROM t1;
--#
-- source: t/type_temporal_fractional.test:1193
CREATE TABLE t2 AS SELECT
a + INTERVAL 1 HOUR,
a - INTERVAL 1 HOUR,
a + INTERVAL 1 SECOND,
a - INTERVAL 1 SECOND,
a + INTERVAL 1.1 SECOND,
a - INTERVAL 1.1 SECOND
FROM t1;
--#
-- source: t/type_temporal_fractional.test:1226
CREATE TABLE t1 AS SELECT
  SEC_TO_TIME(3661.1),
  SEC_TO_TIME(3661.11),
  SEC_TO_TIME(3661.111),
  SEC_TO_TIME(3661.1111),
  SEC_TO_TIME(3661.11111),
  SEC_TO_TIME(3661.111111),
  SEC_TO_TIME(3661.1111111);
--#
-- source: t/type_temporal_fractional.test:1241
CREATE TABLE t1 (a TIME(6), b TIME);
--#
-- source: t/type_temporal_fractional.test:1242
INSERT INTO t1 VALUES ('01:02:03.123456', '00:00:00');
--#
-- source: t/type_temporal_fractional.test:1243
UPDATE t1 SET b=a;
--#
-- source: t/type_temporal_fractional.test:1245
UPDATE t1 SET b='10:11:12';
--#
-- source: t/type_temporal_fractional.test:1257
UPDATE t1 SET a='01:03:03.456';
--#
-- source: t/type_temporal_fractional.test:1266
CREATE TABLE t1 (a TIME, b TIME(6));
--#
-- source: t/type_temporal_fractional.test:1267
INSERT INTO t1 VALUES ('11:22:33', '11:22:33');
--#
-- source: t/type_temporal_fractional.test:1268
ALTER TABLE t1 MODIFY a INT, MODIFY b INT;
--#
-- source: t/type_temporal_fractional.test:1270
UPDATE t1 SET a=112233, b=112233;
--#
-- source: t/type_temporal_fractional.test:1271
ALTER TABLE t1 MODIFY a TIME, MODIFY b TIME(6);
--#
-- source: t/type_temporal_fractional.test:1279
INSERT INTO t1 VALUES ('11:22:33', '11:22:33.1234');
--#
-- source: t/type_temporal_fractional.test:1280
ALTER TABLE t1 MODIFY a DOUBLE, MODIFY b DOUBLE;
--#
-- source: t/type_temporal_fractional.test:1282
UPDATE t1 SET a=112233, b=112233.1234;
--#
-- source: t/type_temporal_fractional.test:1292
ALTER TABLE t1 MODIFY a DECIMAL(20,6), MODIFY b DECIMAL(20,6);
--#
-- source: t/type_temporal_fractional.test:1303
CREATE TABLE t1 (a TIME(6), b TIME(6), c TIME(6));
--#
-- source: t/type_temporal_fractional.test:1304
INSERT INTO t1 VALUES ('10:10:10.1', '10:10:10.1', '10:10:10.1');
--#
-- source: t/type_temporal_fractional.test:1305
INSERT INTO t1 VALUES ('34:10:10.1', '34:10:10.1', '34:10:10.1');
--#
-- source: t/type_temporal_fractional.test:1306
ALTER TABLE t1 MODIFY a DATETIME(6), MODIFY b TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6), MODIFY c DATE;
--#
-- source: t/type_temporal_fractional.test:1315
CREATE TABLE t1 (t6 TIME(6), d DATE, ts6 TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6), dt6 DATETIME(6));
--#
-- source: t/type_temporal_fractional.test:1316
INSERT INTO t1 (t6) VALUES ('10:10:10.1'), ('34:10:10.1');
--#
-- source: t/type_temporal_fractional.test:1317
UPDATE t1 SET d=t6, ts6=t6, dt6=t6;
--#
-- source: t/type_temporal_fractional.test:1326
EXPLAIN SELECT CAST('10:10:10' AS TIME);
--#
-- source: t/type_temporal_fractional.test:1327
EXPLAIN SELECT CAST('10:10:10' AS TIME(0));
--#
-- source: t/type_temporal_fractional.test:1328
EXPLAIN SELECT CAST('10:10:10' AS TIME(1));
--#
-- source: t/type_temporal_fractional.test:1329
EXPLAIN SELECT CAST('10:10:10' AS TIME(2));
--#
-- source: t/type_temporal_fractional.test:1330
EXPLAIN SELECT CAST('10:10:10' AS TIME(3));
--#
-- source: t/type_temporal_fractional.test:1331
EXPLAIN SELECT CAST('10:10:10' AS TIME(4));
--#
-- source: t/type_temporal_fractional.test:1332
EXPLAIN SELECT CAST('10:10:10' AS TIME(5));
--#
-- source: t/type_temporal_fractional.test:1333
EXPLAIN SELECT CAST('10:10:10' AS TIME(6));
--#
-- source: t/type_temporal_fractional.test:1342
SELECT CAST(1 AS TIME(7));
--#
-- source: t/type_temporal_fractional.test:1344
SELECT CAST(1 AS TIME(31));
--#
-- source: t/type_temporal_fractional.test:1350
INSERT INTO t1 VALUES ('10:10:58.499');
--#
-- source: t/type_temporal_fractional.test:1351
INSERT INTO t1 VALUES ('10:10:58.999');
--#
-- source: t/type_temporal_fractional.test:1352
INSERT INTO t1 VALUES ('10:10:59.499');
--#
-- source: t/type_temporal_fractional.test:1353
INSERT INTO t1 VALUES ('10:10:59.999');
--#
-- source: t/type_temporal_fractional.test:1354
INSERT INTO t1 VALUES ('-10:10:58.499');
--#
-- source: t/type_temporal_fractional.test:1355
INSERT INTO t1 VALUES ('-10:10:58.999');
--#
-- source: t/type_temporal_fractional.test:1356
INSERT INTO t1 VALUES ('-10:10:59.499');
--#
-- source: t/type_temporal_fractional.test:1357
INSERT INTO t1 VALUES ('-10:10:59.999');
--#
-- source: t/type_temporal_fractional.test:1358
ALTER TABLE t1 ADD b BIGINT, ADD c TIME(6);
--#
-- source: t/type_temporal_fractional.test:1359
UPDATE t1 SET b=a, c=a;
--#
-- source: t/type_temporal_fractional.test:1360
ALTER TABLE t1 MODIFY c BIGINT;
--#
-- source: t/type_temporal_fractional.test:1361
SELECT a, CAST(a AS SIGNED), b, c FROM t1;
--#
-- source: t/type_temporal_fractional.test:1369
INSERT INTO t1 VALUES ('11:22:33.999');
--#
-- source: t/type_temporal_fractional.test:1370
INSERT INTO t1 VALUES ('-11:22:33.123');
--#
-- source: t/type_temporal_fractional.test:1371
INSERT INTO t1 VALUES ('-11:22:33.999');
--#
-- source: t/type_temporal_fractional.test:1372
INSERT INTO t1 VALUES ('-836:56:56.999999');
--#
-- source: t/type_temporal_fractional.test:1373
SELECT a << 0 FROM t1;
--#
-- source: t/type_temporal_fractional.test:1374
SELECT CAST(a AS SIGNED) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1375
SELECT CAST(a AS UNSIGNED) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1376
SELECT CAST(a AS DECIMAL(20,6)) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1377
SELECT CAST(a AS DECIMAL(20,3)) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1378
SELECT CAST(a AS CHAR) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1379
SELECT CAST(a AS CHAR(6)) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1380
CREATE TABLE t2 AS SELECT CAST(a AS CHAR) AS a FROM t1;
--#
-- source: t/type_temporal_fractional.test:1382
SELECT a, LENGTH(a) FROM t2;
--#
-- source: t/type_temporal_fractional.test:1389
CREATE TABLE t1 (a TIME(6) NOT NULL DEFAULT '11:22:33.123456');
--#
-- source: t/type_temporal_fractional.test:1396
CREATE TABLE t1 (a TIME(6), b TIME(6));
--#
-- source: t/type_temporal_fractional.test:1397
CREATE TABLE t2 AS SELECT IF(1, a, b) AS a FROM t1;
--#
-- source: t/type_temporal_fractional.test:1405
CREATE TABLE t1 (a TIME(1), b TIME(2));
--#
-- source: t/type_temporal_fractional.test:1414
CREATE TABLE t1 (t0 TIME, t1 TIME(1), t3 TIME(3), t4 TIME(4), t6 TIME(6));
--#
-- source: t/type_temporal_fractional.test:1415
CREATE TABLE t2 AS SELECT
  CASE WHEN 1 THEN t0 ELSE t1 END,
  CASE WHEN 1 THEN t0 ELSE t3 END,
  CASE WHEN 1 THEN t0 ELSE t4 END,
  CASE WHEN 1 THEN t0 ELSE t6 END,
  CASE WHEN 1 THEN t1 ELSE t0 END,
  CASE WHEN 1 THEN t1 ELSE t3 END,
  CASE WHEN 1 THEN t1 ELSE t4 END,
  CASE WHEN 1 THEN t1 ELSE t6 END,
  CASE WHEN 1 THEN t3 ELSE t0 END,
  CASE WHEN 1 THEN t3 ELSE t1 END,
  CASE WHEN 1 THEN t3 ELSE t4 END,
  CASE WHEN 1 THEN t3 ELSE t6 END,
  CASE WHEN 1 THEN t4 ELSE t0 END,
  CASE WHEN 1 THEN t4 ELSE t1 END,
  CASE WHEN 1 THEN t4 ELSE t3 END,
  CASE WHEN 1 THEN t4 ELSE t6 END,
  CASE WHEN 1 THEN t6 ELSE t0 END,
  CASE WHEN 1 THEN t6 ELSE t1 END,
  CASE WHEN 1 THEN t6 ELSE t3 END,
  CASE WHEN 1 THEN t6 ELSE t4 END
FROM t1;
--#
-- source: t/type_temporal_fractional.test:1445
CREATE TABLE t1 (a TIME(6), b TIME(6), c TIME, d TIME, e TIME(3), f TIME(4));
--#
-- source: t/type_temporal_fractional.test:1446
CREATE TABLE t2 AS SELECT
  COALESCE(a,b), COALESCE(c,b),
  COALESCE(c,d), COALESCE(e,f),
  COALESCE(c,e), COALESCE(c,f)
FROM t1;
--#
-- source: t/type_temporal_fractional.test:1453
CREATE TABLE t2 AS SELECT
  CONCAT(COALESCE(a, b)), CONCAT(COALESCE(c, b)),
  CONCAT(COALESCE(c, d)), CONCAT(COALESCE(e, f)),
  CONCAT(COALESCE(c, e)), CONCAT(COALESCE(c, f))
FROM t1;
--#
-- source: t/type_temporal_fractional.test:1465
CREATE TABLE t1 (a TIME(6) NOT NULL, b TIME(6) NOT NULL);
--#
-- source: t/type_temporal_fractional.test:1475
INSERT INTO t1 VALUES ('11:22:33.123456', '00:11:22.123456');
--#
-- source: t/type_temporal_fractional.test:1476
CREATE TABLE t2 AS SELECT a FROM t1 UNION SELECT b FROM t1;
--#
-- source: t/type_temporal_fractional.test:1485
CREATE TABLE t1 (t0 TIME NOT NULL, t6 TIME(6) NOT NULL, t3 TIME(3), t4 TIME(4));
--#
-- source: t/type_temporal_fractional.test:1486
INSERT INTO t1 VALUES
  ('11:22:33.123456', '00:11:22.123456', '00:11:23.123', '00:11:24.123');
--#
-- source: t/type_temporal_fractional.test:1488
CREATE TABLE t2 AS SELECT t0 FROM t1 UNION SELECT t6 FROM t1;
--#
-- source: t/type_temporal_fractional.test:1490
SELECT * FROM t2 ORDER BY t0;
--#
-- source: t/type_temporal_fractional.test:1492
CREATE TABLE t2 AS SELECT t6 FROM t1 UNION SELECT t0 FROM t1;
--#
-- source: t/type_temporal_fractional.test:1494
SELECT * FROM t2 ORDER BY t6;
--#
-- source: t/type_temporal_fractional.test:1496
CREATE TABLE t2 AS SELECT t3 FROM t1 UNION SELECT t4 FROM t1;
--#
-- source: t/type_temporal_fractional.test:1498
SELECT * FROM t2 ORDER BY t3;
--#
-- source: t/type_temporal_fractional.test:1505
CREATE TABLE t1 (a TIME(6), b INT, c DOUBLE, d DECIMAL(20,6), e VARCHAR(20));
--#
-- source: t/type_temporal_fractional.test:1509
CREATE TABLE t2 AS SELECT a FROM t1 UNION SELECT c FROM t1;
--#
-- source: t/type_temporal_fractional.test:1512
CREATE TABLE t2 AS SELECT a FROM t1 UNION SELECT d FROM t1;
--#
-- source: t/type_temporal_fractional.test:1515
CREATE TABLE t2 AS SELECT a FROM t1 UNION SELECT e FROM t1;
--#
-- source: t/type_temporal_fractional.test:1524
INSERT INTO t1 VALUES ('10:00:00.123456', '00:00:00.123456');
--#
-- source: t/type_temporal_fractional.test:1525
INSERT INTO t1 VALUES ('10:00:00', '00:00:00');
--#
-- source: t/type_temporal_fractional.test:1526
SELECT * FROM t1 WHERE a=ADDTIME(b, '10:00:00');
--#
-- source: t/type_temporal_fractional.test:1527
SELECT * FROM t1 WHERE b=TIMEDIFF(a, '10:00:00');
--#
-- source: t/type_temporal_fractional.test:1528
SELECT a FROM t1 WHERE a=MAKETIME(10,0,0);
--#
-- source: t/type_temporal_fractional.test:1529
SELECT a FROM t1 WHERE a=SEC_TO_TIME(36000);
--#
-- source: t/type_temporal_fractional.test:1531
INSERT INTO t1 VALUES (CURTIME(), CURTIME());
--#
-- source: t/type_temporal_fractional.test:1532
SELECT COUNT(*) FROM t1 WHERE a <= CURTIME();
--#
-- source: t/type_temporal_fractional.test:1538
CREATE TABLE t1(a TIME(6));
--#
-- source: t/type_temporal_fractional.test:1539
INSERT INTO t1 (a) VALUES ('835:00:00.000002');
--#
-- source: t/type_temporal_fractional.test:1540
INSERT INTO t1 (a) VALUES ('835:00:00.000000');
--#
-- source: t/type_temporal_fractional.test:1541
INSERT INTO t1 (a) VALUES ('835:00:00.000001');
--#
-- source: t/type_temporal_fractional.test:1542
INSERT INTO t1 (a) VALUES ('00:00:00.000003');
--#
-- source: t/type_temporal_fractional.test:1543
INSERT INTO t1 (a) VALUES ('00:00:00.000000');
--#
-- source: t/type_temporal_fractional.test:1544
INSERT INTO t1 (a) VALUES ('00:00:00.000001');
--#
-- source: t/type_temporal_fractional.test:1545
INSERT INTO t1 (a) VALUES ('-836:00:00.000000');
--#
-- source: t/type_temporal_fractional.test:1546
INSERT INTO t1 (a) VALUES ('-836:00:00.000001');
--#
-- source: t/type_temporal_fractional.test:1547
INSERT INTO t1 (a) VALUES ('-836:00:00.000002');
--#
-- source: t/type_temporal_fractional.test:1548
SELECT * FROM t1 ORDER BY ADDTIME(a, '00:00:00');
--#
-- source: t/type_temporal_fractional.test:1549
SELECT * FROM t1 ORDER BY TIMEDIFF(a, '00:00:00');
--#
-- source: t/type_temporal_fractional.test:1550
SELECT * FROM t1 ORDER BY ADDTIME(a, '00:00:00') DESC;
--#
-- source: t/type_temporal_fractional.test:1551
SELECT * FROM t1 ORDER BY TIMEDIFF(a, '00:00:00') DESC;
--#
-- source: t/type_temporal_fractional.test:1558
CREATE TABLE t1 (a TIME(6)) PARTITION BY KEY(a) PARTITIONS 4;
--#
-- source: t/type_temporal_fractional.test:1573
INSERT INTO t1 VALUES ('00:00:00.000110');
--#
-- source: t/type_temporal_fractional.test:1574
INSERT INTO t1 VALUES ('00:00:00.000111');
--#
-- source: t/type_temporal_fractional.test:1575
INSERT INTO t1 VALUES ('00:00:00.000112');
--#
-- source: t/type_temporal_fractional.test:1576
INSERT INTO t1 VALUES ('00:00:00.000113');
--#
-- source: t/type_temporal_fractional.test:1577
INSERT INTO t1 VALUES ('00:00:00.000114');
--#
-- source: t/type_temporal_fractional.test:1578
INSERT INTO t1 VALUES ('00:00:00.000115');
--#
-- source: t/type_temporal_fractional.test:1579
INSERT INTO t1 VALUES ('00:00:00.000116');
--#
-- source: t/type_temporal_fractional.test:1580
INSERT INTO t1 VALUES ('00:00:00.000210');
--#
-- source: t/type_temporal_fractional.test:1581
INSERT INTO t1 VALUES ('00:00:00.000211');
--#
-- source: t/type_temporal_fractional.test:1582
INSERT INTO t1 VALUES ('00:00:00.000212');
--#
-- source: t/type_temporal_fractional.test:1583
INSERT INTO t1 VALUES ('00:00:00.000213');
--#
-- source: t/type_temporal_fractional.test:1584
INSERT INTO t1 VALUES ('00:00:00.000214');
--#
-- source: t/type_temporal_fractional.test:1585
INSERT INTO t1 VALUES ('00:00:00.000215');
--#
-- source: t/type_temporal_fractional.test:1586
INSERT INTO t1 VALUES ('00:00:00.000216');
--#
-- source: t/type_temporal_fractional.test:1594
INSERT INTO t1 VALUES ('00:00:02.000000');
--#
-- source: t/type_temporal_fractional.test:1595
INSERT INTO t1 VALUES ('00:00:02.000001');
--#
-- source: t/type_temporal_fractional.test:1596
INSERT INTO t1 VALUES ('00:00:02.000002');
--#
-- source: t/type_temporal_fractional.test:1597
INSERT INTO t1 VALUES ('00:00:02.000003');
--#
-- source: t/type_temporal_fractional.test:1598
INSERT INTO t1 VALUES ('00:00:02.000004');
--#
-- source: t/type_temporal_fractional.test:1599
INSERT INTO t1 VALUES ('00:00:02.000005');
--#
-- source: t/type_temporal_fractional.test:1600
INSERT INTO t1 VALUES ('00:00:02.000006');
--#
-- source: t/type_temporal_fractional.test:1601
SELECT * FROM t1 PARTITION(p0);
--#
-- source: t/type_temporal_fractional.test:1604
SELECT * FROM t1 PARTITION(p3);
--#
-- source: t/type_temporal_fractional.test:1630
CREATE TABLE t1 AS
SELECT
  CAST(MAKETIME(1, 1, 1) AS TIME) as a,
  CAST(MAKETIME(1, 1, 1) AS CHAR) as b;
--#
-- source: t/type_temporal_fractional.test:1634
SELECT MAKETIME(1, 1, 1);
--#
-- source: t/type_temporal_fractional.test:1635
SELECT MAKETIME(1, 1, 1.0);
--#
-- source: t/type_temporal_fractional.test:1636
SELECT MAKETIME(1, 1, 1.00);
--#
-- source: t/type_temporal_fractional.test:1637
SELECT MAKETIME(1, 1, 1.000);
--#
-- source: t/type_temporal_fractional.test:1638
SELECT MAKETIME(1, 1, 1.0000);
--#
-- source: t/type_temporal_fractional.test:1639
SELECT MAKETIME(1, 1, 1.00000);
--#
-- source: t/type_temporal_fractional.test:1640
SELECT MAKETIME(1, 1, 1.000000);
--#
-- source: t/type_temporal_fractional.test:1641
SELECT MAKETIME(0, 0, -0.123);
--#
-- source: t/type_temporal_fractional.test:1644
CREATE TABLE t1 AS SELECT
  MAKETIME(1, 1, 1),
  MAKETIME(1, 1, 1.0),
  MAKETIME(1, 1, 1.00),
  MAKETIME(1, 1, 1.000),
  MAKETIME(1, 1, 1.0000),
  MAKETIME(1, 1, 1.00000),
  MAKETIME(1, 1, 1.000000);
--#
-- source: t/type_temporal_fractional.test:1670
SELECT hour, minute, second, MAKETIME(hour, minute, second) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1671
SELECT hour + 1, minute, second, MAKETIME(hour + 1, minute, second) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1672
SELECT -hour, minute, second, MAKETIME(-hour, minute, second) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1673
SELECT -hour - 1, minute, second, MAKETIME(-hour - 1, minute, second) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1675
SELECT MAKETIME(838, 59, 59.0000005);
--#
-- source: t/type_temporal_fractional.test:1676
SELECT MAKETIME(838, 59, 59.00000056);
--#
-- source: t/type_temporal_fractional.test:1677
SELECT MAKETIME(838, 59, 59.000000567);
--#
-- source: t/type_temporal_fractional.test:1678
SELECT MAKETIME(838, 59, 59.0000005678);
--#
-- source: t/type_temporal_fractional.test:1679
SELECT MAKETIME(838, 59, 59.00000056789);
--#
-- source: t/type_temporal_fractional.test:1685
CREATE TABLE t1 AS SELECT
CAST(1 AS TIME),
CAST(100000000 AS TIME),
CAST(1.1 AS TIME),
CAST('1' AS TIME),
CAST(1e0 AS TIME),
CAST(1 AS TIME(0)),
CAST(100000000 AS TIME(0)),
CAST(1.1 AS TIME(0)),
CAST('1' AS TIME(0)),
CAST(1e0 AS TIME(0)),
CAST(1 AS TIME(6)),
CAST(100000000 AS TIME(6)),
CAST(1.1 AS TIME(6)),
CAST('1' AS TIME(6)),
CAST(1e0 AS TIME(6));
--#
-- source: t/type_temporal_fractional.test:1705
INSERT INTO t1 VALUES ('11:22:33', '11:22:33.123456');
--#
-- source: t/type_temporal_fractional.test:1706
CREATE TABLE t2 AS SELECT CAST(a AS TIME), CAST(b AS TIME) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1709
CREATE TABLE t2 AS SELECT CAST(a AS TIME(0)), CAST(b AS TIME(0)) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1712
CREATE TABLE t2 AS SELECT CAST(a AS TIME(6)), CAST(b AS TIME(6)) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1719
SELECT CONCAT(CAST(a AS TIME(0))), CONCAT(CAST(b AS TIME(0))) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1720
SELECT CONCAT(CAST(a AS TIME(6))), CONCAT(CAST(b AS TIME(6))) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1721
SELECT CONCAT(CAST(a AS TIME)), CONCAT(CAST(b AS TIME)) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1726
SELECT CAST(a AS TIME(0)), CAST(b AS TIME(0)) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1727
SELECT CAST(a AS TIME(6)), CAST(b AS TIME(6)) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1728
SELECT CAST(a AS TIME), CAST(b AS TIME) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1734
SELECT CAST('10:11:12' AS TIME(0)) + 1;
--#
-- source: t/type_temporal_fractional.test:1739
SELECT CAST('10:11:12' AS TIME(6)) + 1;
--#
-- source: t/type_temporal_fractional.test:1790
INSERT INTO t1 VALUES ('10:11:12.000003');
--#
-- source: t/type_temporal_fractional.test:1791
SELECT * FROM t1 WHERE a=CAST('10:11:12.000003' AS TIME(6));
--#
-- source: t/type_temporal_fractional.test:1792
SELECT * FROM t1 WHERE a=CAST('10:11:12.000003' AS TIME(0));
--#
-- source: t/type_temporal_fractional.test:1798
SELECT CAST('10:11:12.123' AS TIME(0)) = 101112;
--#
-- source: t/type_temporal_fractional.test:1799
SELECT CAST(101112.123 AS TIME(0)) = 101112;
--#
-- source: t/type_temporal_fractional.test:1800
SELECT CAST(101112.123e0 AS TIME(0)) = 101112;
--#
-- source: t/type_temporal_fractional.test:1806
INSERT INTO t1 VALUES ('24:00:00', '24:00:00.123456');
--#
-- source: t/type_temporal_fractional.test:1807
SELECT CAST('24:00:00' AS TIME) = (SELECT a FROM t1);
--#
-- source: t/type_temporal_fractional.test:1808
SELECT CAST('24:00:00' AS TIME(6)) = (SELECT a FROM t1);
--#
-- source: t/type_temporal_fractional.test:1809
SELECT CAST('24:00:00.123456' AS TIME(0)) = (SELECT a FROM t1);
--#
-- source: t/type_temporal_fractional.test:1810
SELECT CAST('24:00:00.123456' AS TIME(6)) = (SELECT b FROM t1);
--#
-- source: t/type_temporal_fractional.test:1817
INSERT INTO t1 VALUES ('-11:12:13.000001');
--#
-- source: t/type_temporal_fractional.test:1818
INSERT INTO t1 VALUES ('11:12:13.000001');
--#
-- source: t/type_temporal_fractional.test:1819
INSERT INTO t1 VALUES ('11:12:13.100001');
--#
-- source: t/type_temporal_fractional.test:1820
INSERT INTO t1 VALUES ('11:12:13.999999');
--#
-- source: t/type_temporal_fractional.test:1822
SELECT a, EXTRACT(MICROSECOND FROM a) FROM t1;
--#
-- source: t/type_temporal_fractional.test:1824
SELECT MICROSECOND(CAST(123.456 AS TIME(6)));
--#
-- source: t/type_temporal_fractional.test:1825
SELECT EXTRACT(MICROSECOND FROM CAST(123.456 AS TIME(6)));
--#
-- source: t/type_temporal_fractional.test:1831
PREPARE stmt FROM 'INSERT INTO t1 VALUES (?)';
--#
-- source: t/type_temporal_fractional.test:1832
SET @a='11:22:33.123456';
--#
-- source: t/type_temporal_fractional.test:1833
SET @b=112233.123456;
--#
-- source: t/type_temporal_fractional.test:1834
SET @c=112233.123456e0;
--#
-- source: t/type_temporal_fractional.test:1838
PREPARE stmt FROM 'SELECT * FROM t1 WHERE a=?';
--#
-- source: t/type_temporal_fractional.test:1840
EXECUTE stmt USING @b;
--#
-- source: t/type_temporal_fractional.test:1841
EXECUTE stmt USING @c;
--#
-- source: t/type_temporal_fractional.test:1849
INSERT INTO t1 VALUES ('11:22:33.123456');
--#
-- source: t/type_temporal_fractional.test:1851
SELECT * FROM t1 WHERE a=@a;
--#
-- source: t/type_temporal_fractional.test:1852
SET @a=112233.123456;
--#
-- source: t/type_temporal_fractional.test:1854
SET @a=112233.123456e0;
--#
-- source: t/type_temporal_fractional.test:1857
SELECT a INTO @a FROM t1 LIMIT 1;
--#
-- source: t/type_temporal_fractional.test:1864
CREATE TABLE t1 AS SELECT @a AS a;
--#
-- source: t/type_time.test:10
create table t1 (t time);
--#
-- source: t/type_time.test:11
insert into t1 values("10:22:33"),("12:34:56.78"),(10),(1234),(123456.78),(1234559.99),("1"),("1:23"),("1:23:45"), ("10.22"), ("-10  1:22:33.45"),("20 10:22:33"),("1999-02-03 20:33:34");
--#
-- source: t/type_time.test:12
insert t1 values (30),(1230),("1230"),("12:30"),("12:30:35"),("1 12:30:31.32");
--#
-- source: t/type_time.test:15
insert into t1 values("10.22.22"),(1234567),(123456789),(123456789.10),("10 22:22"),("12.45a");
--#
-- source: t/type_time.test:20
insert into t1 values ('09:00:00'),('13:00:00'),('19:38:34'), ('13:00:00'),('09:00:00'),('09:00:00'),('13:00:00'),('13:00:00'),('13:00:00'),('09:00:00');
--#
-- source: t/type_time.test:21
select t, time_to_sec(t),sec_to_time(time_to_sec(t)) from t1;
--#
-- source: t/type_time.test:22
select sec_to_time(time_to_sec(t)) from t1;
--#
-- source: t/type_time.test:25
CREATE TABLE t1 (t TIME);
--#
-- source: t/type_time.test:26
INSERT INTO t1 VALUES (+10), (+10.0), (+10e0);
--#
-- source: t/type_time.test:27
INSERT INTO t1 VALUES (-10), (-10.0), (-10e0);
--#
-- source: t/type_time.test:35
SELECT CAST(235959.123456 AS TIME);
--#
-- source: t/type_time.test:36
SELECT CAST(0.235959123456e+6 AS TIME);
--#
-- source: t/type_time.test:37
SELECT CAST(235959123456e-6 AS TIME);
--#
-- source: t/type_time.test:40
SELECT CAST(235959.1234567 AS TIME);
--#
-- source: t/type_time.test:41
SELECT CAST(0.2359591234567e6 AS TIME);
