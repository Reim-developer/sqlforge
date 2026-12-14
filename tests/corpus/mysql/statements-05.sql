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
-- source: t/distinct.test:756
INSERT INTO t1 VALUES (2),(3);
--#
-- source: t/distinct.test:760
CREATE TABLE t3 (
  a INT,
  b INT,
  PRIMARY KEY (b)
);
--#
-- source: t/distinct.test:765
INSERT INTO t3 VALUES (2001,1), (2007,2);
--#
-- source: t/distinct.test:768
SELECT DISTINCT t3.a AS t3_date
FROM t1
     LEFT JOIN t2 ON false
     LEFT JOIN t3 ON t2.b = t3.b
LIMIT 1;
--#
-- source: t/distinct.test:785
INSERT INTO t1 VALUES (1,3), (2,4), (1,5),
(1,3), (2,1), (1,5), (1,7), (3,1),
(3,2), (3,1), (2,4);
--#
-- source: t/distinct.test:790
SELECT DISTINCT (COUNT(DISTINCT b) + 1) AS c FROM t1 GROUP BY a;
--#
-- source: t/distinct.test:805
CREATE TABLE t1(c1 int, c2 VARCHAR(1) COLLATE utf8mb4_0900_as_cs);
--#
-- source: t/distinct.test:806
INSERT INTO t1 VALUES (1, 'a');
--#
-- source: t/distinct.test:807
INSERT INTO t1 VALUES (2, 'A');
--#
-- source: t/distinct.test:808
SELECT DISTINCT c2 FROM t1 GROUP BY c1;
--#
-- source: t/distinct.test:817
CREATE TABLE t(a INT, b INT);
--#
-- source: t/distinct.test:818
INSERT INTO t VALUES(1,2);
--#
-- source: t/distinct.test:819
INSERT INTO t VALUES(2,4);
--#
-- source: t/distinct.test:820
SELECT  LEAST(1,COUNT(DISTINCT a)) FROM t GROUP BY a;
--#
-- source: t/distinct.test:821
SELECT DISTINCT LEAST(1,COUNT(DISTINCT a)) FROM t GROUP BY a;
--#
-- source: t/distinct.test:831
CREATE TABLE t1 (
  pk integer NOT NULL,
  f1 integer,
  f2 varchar(10),
  f3 varchar(255)
);
--#
-- source: t/distinct.test:838
INSERT INTO t1 VALUES (14,7,'G','W');
--#
-- source: t/distinct.test:839
INSERT INTO t1 VALUES (16,8,'W','p');
--#
-- source: t/distinct.test:840
INSERT INTO t1 VALUES (23,NULL,'q','w');
--#
-- source: t/distinct.test:845
SELECT DISTINCT table1.pk FROM t1 AS table1 LEFT JOIN t1 AS table2 ON table1.f2=table2.f3 WHERE table2.f1 IS NULL;
--#
-- source: t/distinct.test:857
CREATE TABLE t1 (
  pk integer
);
--#
-- source: t/distinct.test:861
INSERT INTO t1 VALUES (3);
--#
-- source: t/distinct.test:863
CREATE TABLE t2 (
  pk integer,
  f1 integer
);
--#
-- source: t/distinct.test:868
INSERT INTO t2 VALUES (12,4);
--#
-- source: t/distinct.test:870
CREATE TABLE t3 (
  pk integer,
  f2 integer,
  f3 integer
);
--#
-- source: t/distinct.test:876
INSERT INTO t3 VALUES (56,0,4);
--#
-- source: t/distinct.test:877
INSERT INTO t3 VALUES (97,3,4);
--#
-- source: t/distinct.test:896
CREATE TABLE t1 ( f FLOAT );
--#
-- source: t/distinct.test:897
INSERT INTO t1 VALUES (0.0);
--#
-- source: t/distinct.test:898
INSERT INTO t1 SELECT RAND() FROM t1 AS t1, t1 AS t2;
--#
-- source: t/distinct.test:902
INSERT INTO t1 SELECT RAND() FROM t1;
--#
-- source: t/distinct.test:909
SELECT DISTINCT COUNT(*) AS num FROM t1 GROUP BY f HAVING num=1;
--#
-- source: t/distinct.test:918
CREATE TABLE t1 (
  a INTEGER NOT NULL,
  b BIT(62) NOT NULL
);
--#
-- source: t/distinct.test:922
SELECT DISTINCT b FROM t1 GROUP BY a, b;
--#
-- source: t/distinct.test:930
INSERT INTO t1 VALUES(1, 1), (2, 2), (3, 3);
--#
-- source: t/distinct.test:943
CREATE TABLE t1 (f1 INTEGER, f2 VARCHAR(10));
--#
-- source: t/distinct.test:944
INSERT INTO t1 VALUES (1,"aaa"), (1,"bbb"),(1,"aaaa"),(1,"bbbb");
--#
-- source: t/distinct.test:946
SELECT DISTINCT f1, LENGTH(F2) FROM t1 GROUP BY f1,LENGTH(F2) ORDER BY 1,2;
--#
-- source: t/distinct.test:955
CREATE TABLE t2 ( a INTEGER );
--#
-- source: t/distinct.test:956
CREATE TABLE t3 ( a INTEGER );
--#
-- source: t/distinct.test:958
SELECT DISTINCT t1.a
  FROM t1, t2, t3
  WHERE t1.a = t2.a AND t2.a IS NULL
  HAVING t1.a = 8
  ORDER BY t1.a;
--#
-- source: t/distinct.test:970
CREATE TABLE t1(f1 INTEGER);
--#
-- source: t/distinct.test:971
INSERT INTO t1 VALUES (1),(NULL);
--#
-- source: t/distinct.test:972
SELECT DISTINCT f1 FROM t1 GROUP BY f1 WITH ROLLUP ORDER BY f1, ANY_VALUE(GROUPING(f1));
--#
-- source: t/distinct.test:977
CREATE TABLE t1(f1 integer,f2 integer);
--#
-- source: t/distinct.test:978
INSERT INTO t1 VALUES (1,100000), (2,100000);
--#
-- source: t/distinct.test:980
SELECT SQL_SMALL_RESULT DISTINCT t1.f1/t1.f2 FROM t1;
--#
-- source: t/distinct.test:982
SELECT SQL_BIG_RESULT DISTINCT t1.f1/t1.f2 FROM t1;
--#
-- source: t/distinct.test:988
CREATE TABLE t1(v INTEGER);
--#
-- source: t/distinct.test:990
INSERT INTO t1 VALUES
 (-2007568257), (-2007568260), (-2007570000), (-2007567234), (-2007567230),
 (2007568257), (2007568260), (2007570000), (2007567234), (2007567230);
--#
-- source: t/distinct.test:994
SELECT SQL_SMALL_RESULT DISTINCT CAST(v AS FLOAT) FROM t1;
--#
-- source: t/distinct.test:995
SELECT SQL_BIG_RESULT DISTINCT CAST(v AS FLOAT) FROM t1;
--#
-- source: t/distinct.test:1002
CREATE TABLE tt (
  id BIGINT UNSIGNED NOT NULL,
  name VARCHAR(20),
  time VARCHAR(20),
  PRIMARY KEY (id)
);
--#
-- source: t/distinct.test:1009
INSERT INTO tt VALUES (0, 'kk', '20230312'),
                      (1, 'kk', '20230309'),
                      (2, 'kk', '20230314'),
                      (3, 'kk', '20230320'),
                      (4, 'ss', '20230305'),
                      (5, 'ss', '20230304'),
                      (6, 'ss', '20230320');
--#
-- source: t/distinct.test:1017
SELECT DISTINCT t0.name, STR_TO_DATE(t0.time,'%Y%m%d')
FROM (SELECT * FROM tt) AS t0
ORDER BY t0.name, STR_TO_DATE(t0.time,'%Y%m%d');
--#
-- source: t/distinct_group_by_hypergraph.test:11
SELECT SQL_SMALL_RESULT;
--#
-- source: t/distinct_group_by_hypergraph.test:13
CREATE TABLE tb1(id int , id2 int, v varchar(200));
--#
-- source: t/distinct_group_by_hypergraph.test:14
INSERT INTO tb1(id, id2) VALUES (7, 10), (8, 11), (9, 12), (10, 10), (11, 11),
  (12, 12), (1, 10), (2, 11), (3, 12), (4, 10), (5, 11), (6, 12),
  (7, 100), (8, 101), (9, 102), (10, 150), (11, 150), (12, 102), (1, 10),
  (3, 11), (7, 12), (9, 10), (5, 101), (1, 12);
--#
-- source: t/distinct_group_by_hypergraph.test:18
UPDATE tb1 SET v = concat('abcd', id2%21);
--#
-- source: t/distinct_group_by_hypergraph.test:34
CREATE TABLE tb2(id int , id2 int, PRIMARY KEY (id));
--#
-- source: t/distinct_group_by_hypergraph.test:35
INSERT INTO tb2 VALUES (1, 10), (2, 11), (3, 12), (4, 10), (5, 11), (6, 12), (7, 10), (8, 11), (9, 12), (10, 10), (11, 11), (12, 12);
--#
-- source: t/distinct_group_by_hypergraph.test:52
DISTINCT 2 - sum(id*2) s, id2 DIV (2 - sum(id*2)) DIV 2
    FROM tb1 GROUP BY id2  HAVING s < -17 ORDER BY (-sum(id-2));
--#
-- source: t/distinct_group_by_hypergraph.test:57
DISTINCT sum(id*2) OVER(),  id FROM tb1 GROUP BY id2 ORDER BY (-sum(id-2));
--#
-- source: t/distinct_group_by_hypergraph.test:62
DISTINCT any_value(v) , id2 FROM tb1 GROUP BY id, id2 ORDER BY (select -id2);
--#
-- source: t/distinct_group_by_hypergraph.test:66
DISTINCT sum(id*2) OVER(PARTITION BY id2), id FROM tb1 GROUP BY id2 ORDER BY (-(id-2));
--#
-- source: t/distinct_group_by_hypergraph.test:75
(select t.id2 FROM tb1 t2 WHERE t.id2 = t2.id2 limit 1) > 50 ORDER BY id2;
--#
-- source: t/distinct_group_by_hypergraph.test:83
t1.id2 i9 , (t2.id) i FROM tb1 t1 INNER JOIN tb1 t2 ON t1.id2 = t2.id2
  GROUP BY t1.id2, i HAVING (select avg(id) FROM tb1 t3 WHERE i9 < t3.id)
  ORDER BY i9, i;
--#
-- source: t/distinct_group_by_hypergraph.test:89
DISTINCT t1.id2, t1.id2 + 1 i,  (select abs(50-i))
    FROM tb1 t1 INNER JOIN tb1 t2 ON t1.id = t2.id GROUP BY t2.id, t1.id2
    ORDER BY (select DISTINCT abs(50-t_inner.id2) FROM tb1 t_inner
              WHERE t_inner.id2 = t1.id2);
--#
-- source: t/distinct_group_by_hypergraph.test:96
t1.id2, t1.id2 + 1 i,  (select abs(50-i))
    FROM tb1 t1 INNER JOIN tb1 t2 ON t1.id = t2.id GROUP BY t2.id, t1.id2
    HAVING EXISTS (SELECT * FROM tb1 t_h WHERE i =  t_h.id2 + 1
                   AND v IN ('abcd16', 'abcd17', 'abcd18', 'abcd10'))
    ORDER BY (SELECT DISTINCT abs(50-t_inner.id2) FROM tb1 t_inner
              WHERE t_inner.id2 = t1.id2);
--#
-- source: t/distinct_group_by_hypergraph.test:111
DISTINCT COUNT(DISTINCT id) FROM tb1 GROUP BY id2;
--#
-- source: t/distinct_group_by_hypergraph.test:113
DISTINCT COUNT(DISTINCT id) FROM tb1 GROUP BY id2 WITH ROLLUP;
--#
-- source: t/distinct_group_by_hypergraph.test:115
DISTINCT SUM(id), COUNT(DISTINCT id) FROM tb1 GROUP BY id2 ;
--#
-- source: t/distinct_group_by_hypergraph.test:117
DISTINCT SUM(id), COUNT(DISTINCT id) FROM tb1 GROUP BY id2 WITH ROLLUP;
--#
-- source: t/distinct_group_by_hypergraph.test:121
DISTINCT id  FROM tb1 GROUP BY id2, id INTERSECT SELECT id2 FROM tb1;
--#
-- source: t/distinct_group_by_hypergraph.test:136
DISTINCT avg(id), JSON_ARRAYAGG(id) FROM tb1 t1
    GROUP BY id2, id WITH ROLLUP ORDER BY 1, 2;
--#
-- source: t/distinct_group_by_hypergraph.test:150
CREATE TABLE t1(b BIT(5));
--#
-- source: t/distinct_group_by_hypergraph.test:151
INSERT INTO t1 values (3), (1), (1), (3);
--#
-- source: t/distinct_group_by_hypergraph.test:166
DROP TABLE tb1, tb2;
--#
-- source: t/distinct_innodb.test:11
CREATE TABLE t1 (
  col_int_key int(11) NOT NULL,
  col_time_key time NOT NULL,
  col_datetime_key datetime NOT NULL,
  KEY col_int_key (col_int_key),
  KEY col_time_key (col_time_key),
  KEY col_datetime_key (col_datetime_key)
) ENGINE=InnoDB;
--#
-- source: t/distinct_innodb.test:20
INSERT INTO t1 VALUES (7,'06:17:39','2003-08-21 00:00:00');
--#
-- source: t/distinct_innodb.test:23
SELECT DISTINCT col_int_key
FROM t1
WHERE col_int_key IN  ( 18, 6, 84, 4, 0, 2, 8, 3, 7, 9, 1 )
  AND col_datetime_key BETWEEN '2001-08-04' AND '2003-06-13'
ORDER BY col_time_key
LIMIT 3;
--#
-- source: t/distinct_innodb.test:38
create table t1(a int, b int, c int) engine=InnoDB;
--#
-- source: t/distinct_innodb.test:39
create table t2(a int, b int, c int) engine=InnoDB;
--#
-- source: t/distinct_innodb.test:49
create view v1 as select t1.* from t1 left join t2 on 1;
--#
-- source: t/distinct_innodb.test:56
create view v1 as select t1.a*2 as a, t1.b*2 as b, t1.c*2 as c from t1;
--#
-- source: t/distinct_innodb.test:68
select distinct t1_outer.a from t1 t1_outer
order by t1_outer.b;
--#
-- source: t/distinct_innodb.test:71
select distinct t1_outer.a from t1 t1_outer
order by (select max(t1_outer.b+t1_inner.b) from t1 t1_inner);
--#
-- source: t/distinct_innodb.test:73
select
 (select distinct 1 from t1 t1_inner
  group by t1_inner.a order by max(t1_outer.b))
 from t1 t1_outer;
--#
-- source: t/dollar_identifier.test:12
select `$1`, `$$$`,`$$id`, '$someli$teral' from t where t.`$id` = 0;
--#
-- source: t/dollar_identifier.test:14
select "$id2", "$$$" from t where t."$id" = 0;
--#
-- source: t/dollar_identifier.test:28
drop view `$view`;
--#
-- source: t/dollar_identifier.test:33
create table tpart (
    firstname varchar(25) NOT NULL,
    lastname varchar(25) NOT NULL,
    username varchar(16) NOT NULL,
    email varchar(35),
    `$joined` date not null
)
partition by key(`$joined`) partitions 6;
--#
-- source: t/dollar_identifier.test:41
drop table tpart;
--#
-- source: t/dollar_identifier.test:57
drop table `$s`.`$t`;
--#
-- source: t/drop.test:12
create table t1(n int);
--#
-- source: t/drop.test:13
insert into t1 values(1);
--#
-- source: t/drop.test:14
create temporary table t1( n int);
--#
-- source: t/drop.test:15
insert into t1 values(2);
--#
-- source: t/drop.test:27
create table mysqltest.mysqltest (n int);
--#
-- source: t/drop.test:28
insert into mysqltest.mysqltest values (4);
--#
-- source: t/drop.test:29
select * from mysqltest.mysqltest;
--#
-- source: t/drop.test:42
drop table table1, table2, table3, table4, table5, table6,
table7, table8, table9, table10, table11, table12, table13,
table14, table15, table16, table17, table18, table19, table20,
table21, table22, table23, table24, table25, table26, table27,
table28;
--#
-- source: t/drop.test:49
drop table table1, table2, table3, table4, table5, table6,
table7, table8, table9, table10, table11, table12, table13,
table14, table15, table16, table17, table18, table19, table20,
table21, table22, table23, table24, table25, table26, table27,
table28, table29, table30;
--#
-- source: t/drop.test:115
select 1;
--#
-- source: t/drop.test:147
create table t2 (i int);
--#
-- source: t/drop.test:172
create table `#mysql50#abc``def` ( id int );
--#
-- source: t/drop.test:174
create table `aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa` (a int);
--#
-- source: t/drop.test:175
create table `aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa` (a int);
--#
-- source: t/drop.test:176
create table `#mysql50#aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa` (a int);
--#
-- source: t/drop.test:178
create table `#mysql50#aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa` (a int);
--#
-- source: t/drop.test:217
DROP TABLE t1, t1;
--#
-- source: t/drop.test:230
DROP TABLE table1;
--#
-- source: t/drop.test:232
DROP TABLE table1,table2;
--#
-- source: t/drop.test:234
DROP VIEW view1,view2,view3,view4;
--#
-- source: t/drop.test:236
DROP TABLE IF EXISTS table1;
--#
-- source: t/drop.test:237
DROP TABLE IF EXISTS table1,table2;
--#
-- source: t/drop.test:238
DROP VIEW IF EXISTS view1,view2,view3,view4;
--#
-- source: t/drop.test:243
CREATE TABLE table1(a int);
--#
-- source: t/drop.test:244
CREATE TABLE table2(b int);
--#
-- source: t/drop.test:253
INSERT INTO table1 VALUES (1);
--#
-- source: t/drop.test:277
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for schema metadata lock" AND
        info = "DROP DATABASE bug19573998";
--#
-- source: t/drop_debug.test:24
CREATE TABLE t1 (i INT) ENGINE=MyISAM;
--#
-- source: t/drop_debug.test:58
CREATE TABLE t_m (t_m INT) ENGINE=MyISAM;
--#
-- source: t/drop_debug.test:59
CREATE TABLE t_i (t_i INT) ENGINE=InnoDB;
--#
-- source: t/drop_debug.test:60
CREATE TEMPORARY TABLE tt_m (tt_m INT) ENGINE=MyISAM;
--#
-- source: t/drop_debug.test:61
CREATE TEMPORARY TABLE tt_i (tt_i INT) ENGINE=InnoDB;
--#
-- source: t/drop_debug.test:66
SELECT * FROM t_m, t_i, tt_m, tt_i;
--#
-- source: t/drop_debug.test:71
SELECT * FROM tt_m, tt_i;
--#
-- source: t/drop_debug.test:81
SELECT * FROM t_m;
--#
-- source: t/drop_debug.test:83
SELECT * FROM t_i;
--#
-- source: t/drop_debug.test:90
SELECT * FROM tt_m;
--#
-- source: t/drop_debug.test:92
SELECT * FROM tt_i;
--#
-- source: t/drop_debug.test:98
CREATE TABLE t_i_1 (t_i_1 INT) ENGINE=InnoDB;
--#
-- source: t/drop_debug.test:99
CREATE TABLE t_i_2 (t_i_2 INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: t/drop_debug.test:100
CREATE TABLE t_i_3 (t_i_3 INT, FOREIGN KEY(t_i_3) REFERENCES t_i_2(t_i_2)) ENGINE=InnoDB;
--#
-- source: t/drop_debug.test:105
SELECT * FROM t_i_1;
--#
-- source: t/drop_debug.test:106
SELECT * FROM t_i_2;
--#
-- source: t/drop_debug.test:130
SELECT * FROM t_i_3;
--#
-- source: t/drop_debug.test:179
CREATE TABLE mysqltest.t_m (t_m INT) ENGINE=MyISAM;
--#
-- source: t/drop_debug.test:180
CREATE TABLE mysqltest.t_i_1 (t_i_1 INT) ENGINE= InnoDB;
--#
-- source: t/drop_debug.test:181
CREATE TABLE mysqltest.t_i_2 (t_i_2 INT PRIMARY KEY) ENGINE= InnoDB;
--#
-- source: t/drop_debug.test:183
CREATE TABLE t1 (fk INT,
                 FOREIGN KEY (fk) REFERENCES mysqltest.t_i_2(t_i_2))
                 ENGINE=InnoDB;
--#
-- source: t/drop_debug.test:189
SELECT * FROM mysqltest.t_m;
--#
-- source: t/drop_debug.test:190
SELECT * FROM mysqltest.t_i_1;
--#
-- source: t/drop_debug.test:191
SELECT * FROM mysqltest.t_i_2;
--#
-- source: t/drop_debug.test:265
CREATE TABLE mysqltest.t1 (i INT) ENGINE=MYISAM;
--#
-- source: t/drop_debug.test:269
ALTER TABLE mysqltest.t1 ADD COLUMN j INT;
--#
-- source: t/ds_mrr-big.test:22
CREATE TABLE ten (a INTEGER);
--#
-- source: t/ds_mrr-big.test:23
INSERT INTO ten VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/ds_mrr-big.test:25
CREATE TABLE hundred (a INTEGER);
--#
-- source: t/ds_mrr-big.test:26
INSERT INTO hundred
SELECT a1.a + 10 * a2.a FROM ten a1, ten a2;
--#
-- source: t/ds_mrr-big.test:29
CREATE TABLE thousand (a INTEGER);
--#
-- source: t/ds_mrr-big.test:30
INSERT INTO thousand
SELECT a1.a + 10 * a2.a + 100 * a3.a FROM ten a1, ten a2, ten a3;
--#
-- source: t/ds_mrr-big.test:33
CREATE TABLE t1 (
  pk INTEGER NOT NULL,
  i1 INTEGER NOT NULL,
  c1 VARCHAR(10) NOT NULL,
  PRIMARY KEY (pk)
) charset latin1;
--#
-- source: t/ds_mrr-big.test:40
INSERT INTO t1
  SELECT a, 1, 'MySQL' FROM thousand;
--#
-- source: t/ds_mrr-big.test:43
CREATE TABLE t2 (
  pk INTEGER NOT NULL,
  c1 VARCHAR(10) NOT NULL,
  c2 varchar(10) NOT NULL,
  PRIMARY KEY (pk)
) charset latin1;
--#
-- source: t/ds_mrr-big.test:50
INSERT INTO t2
  SELECT a, 'MySQL', 'MySQL' FROM ten;
--#
-- source: t/ds_mrr-big.test:53
CREATE TABLE t3 (
  pk INTEGER NOT NULL,
  c1 VARCHAR(10) NOT NULL,
  PRIMARY KEY (pk)
) charset latin1;
--#
-- source: t/ds_mrr-big.test:59
INSERT INTO t3
  SELECT a, 'MySQL' FROM hundred;
--#
-- source: t/ds_mrr-big.test:62
CREATE TABLE t4 (
  pk int(11) NOT NULL,
  c1_key varchar(10) CHARACTER SET utf8mb3 NOT NULL,
  c2 varchar(10) NOT NULL,
  c3 varchar(10) NOT NULL,
  PRIMARY KEY (pk),
  KEY k1 (c1_key)
) charset latin1;
--#
-- source: t/ds_mrr-big.test:73
CREATE TABLE t5 (
  pk INTEGER NOT NULL,
  c1 VARCHAR(10) NOT NULL,
  PRIMARY KEY (pk)
) charset latin1;
--#
-- source: t/ds_mrr-big.test:79
INSERT INTO t5
  SELECT a, 'MySQL' FROM ten;
--#
-- source: t/ds_mrr-big.test:86
SELECT STRAIGHT_JOIN *
FROM 
  (t1 LEFT JOIN 
     (t2 LEFT JOIN
       (t3 LEFT OUTER JOIN t4 ON t3.c1 <= t4.c1_key)
      ON t2.c1 = t4.c3) 
   ON t1.c1 = t4.c2)
  RIGHT OUTER JOIN t5 ON t2.c2 <= t5.c1
WHERE t1.i1 = 1;
--#
-- source: t/ds_mrr-big.test:99
DROP TABLE ten, hundred, thousand;
--#
-- source: t/ds_mrr-big.test:100
DROP TABLE t1, t2, t3, t4, t5;
--#
-- source: t/dynamic_loader_guard.test:15
SELECT COUNT(component_urn) FROM mysql.component WHERE component_urn='file://component_test_component_init_fail';
--#
-- source: t/empty_table.test:10
create table t1 (nr int(5) not null auto_increment,b blob,str char(10), primary key (nr));
--#
-- source: t/empty_table.test:13
select * from t1 limit 0;
--#
-- source: t/endspace.test:18
create table t1 (text1 varchar(32) not NULL, KEY key1 (text1)) charset latin1;
--#
-- source: t/endspace.test:19
insert into t1 values ('teststring'), ('nothing'), ('teststring\t');
--#
-- source: t/endspace.test:24
select * from t1 ignore key (key1) where text1='teststring' or 
  text1 like 'teststring_%' ORDER BY text1;
--#
-- source: t/endspace.test:27
select * from t1 where text1='teststring' or text1 like 'teststring_%';
--#
-- source: t/endspace.test:29
select * from t1 where text1='teststring' or text1 > 'teststring\t';
--#
-- source: t/endspace.test:30
select * from t1 order by text1;
--#
-- source: t/endspace.test:31
explain select * from t1 order by text1;
--#
-- source: t/endspace.test:37
select concat('|', text1, '|') as c from t1 where text1='teststring' or text1 like 'teststring_%' order by c;
--#
-- source: t/endspace.test:39
select concat('|', text1, '|') from t1 where text1='teststring' or text1 > 'teststring\t';
--#
-- source: t/endspace.test:40
select text1, length(text1) from t1 order by text1;
--#
-- source: t/endspace.test:44
insert into t1 values ('teststring ');
--#
-- source: t/endspace.test:45
select concat('|', text1, '|') from t1 order by text1;
--#
-- source: t/endspace.test:49
select concat('|', text1, '|') from t1 where text1='teststring';
--#
-- source: t/endspace.test:51
select concat('|', text1, '|') from t1 where text1='teststring ';
--#
-- source: t/endspace.test:61
explain select concat('|', text1, '|') from t1 where text1='teststring ';
--#
-- source: t/endspace.test:63
select concat('|', text1, '|') from t1 where text1 like 'teststring_%';
--#
-- source: t/endspace.test:70
create table t1 (text1 varchar(32) not NULL, KEY key1 (text1)) charset latin1 pack_keys=0;
--#
-- source: t/endspace.test:74
select concat('|', text1, '|') from t1 where text1='teststring' or text1 >= 'teststring\t';
--#
-- source: t/endspace.test:79
create table t1 (text1 varchar(32) not NULL, KEY key1 using BTREE (text1))
charset latin1 engine=heap;
--#
-- source: t/endspace.test:87
select * from t1 where text1='teststring' or text1 >= 'teststring\t';
--#
-- source: t/endspace.test:99
create table t1 (text1 varchar(32) not NULL, KEY key1 (text1))
charset latin1 engine=innodb;
--#
-- source: t/endspace.test:122
select * from t1 where text1 like 'teststring_%';
--#
-- source: t/endspace.test:126
select text1, length(text1) from t1 where text1='teststring' or text1 like 'teststring_%';
--#
-- source: t/endspace.test:128
select text1, length(text1) from t1 where text1='teststring' or text1 >= 'teststring\t';
--#
-- source: t/eq_range_idx_stat.test:14
SELECT @@eq_range_index_dive_limit;
--#
-- source: t/eq_range_idx_stat.test:16
CREATE TABLE t1
(
   
  st_a int,
  swt1a int,
  swt2a int,

  st_b int,
  swt1b int,
  swt2b int,

  key sta_swt12a(st_a,swt1a,swt2a),
  key sta_swt1a(st_a,swt1a),
  key sta_swt2a(st_a,swt2a),
  key sta_swt21a(st_a,swt2a,swt1a),

  key st_a(st_a),
  key stb_swt1a_2b(st_b,swt1b,swt2a),
  key stb_swt1b(st_b,swt1b),
  key st_b(st_b)
) ;
--#
-- source: t/eq_range_idx_stat.test:79
explain 
  select * from t1 
  where st_a=1 and swt1a=1 and swt2a=1 and st_b=1 and swt1b=1 and swt2b=1 limit 5;
--#
-- source: t/eq_range_idx_stat.test:83
select * from t1 
  where st_a=1 and swt1a=1 and swt2a=1 and st_b=1 and swt1b=1 and swt2b=1 limit 5;
--#
-- source: t/eq_range_idx_stat.test:87
explain 
  select * from t1
  where st_a=1 and swt1a=1 and swt2a=1 and st_b=1 and swt1b=1 limit 5;
--#
-- source: t/eq_range_idx_stat.test:91
select * from t1
  where st_a=1 and swt1a=1 and swt2a=1 and st_b=1 and swt1b=1 limit 5;
--#
-- source: t/eq_range_idx_stat.test:95
explain 
  select * from t1
  where st_a=1 and swt1a=1 and st_b=1 and swt1b=1 and swt1b=1 limit 5;
--#
-- source: t/eq_range_idx_stat.test:99
select st_a, swt1a, st_b, swt1b from t1
  where st_a=1 and swt1a=1 and st_b=1 and swt1b=1 and swt1b=1 limit 5;
--#
-- source: t/error_logging_verbosity.test:34
SELECT @@global.log_error_verbosity;
--#
-- source: t/error_logging_verbosity.test:169
SELECT      @@global.log_timestamps;
--#
-- source: t/error_simulation.test:9
CREATE TABLE t1 (
  a varchar(32) character set utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  b varchar(32) character set utf8mb3 COLLATE utf8mb3_bin NOT NULL )
DEFAULT CHARSET=utf8mb3;
--#
-- source: t/error_simulation.test:14
INSERT INTO t1 VALUES
  ('AAAAAAAAAA','AAAAAAAAAA'), ('AAAAAAAAAB','AAAAAAAAAB '),
  ('AAAAAAAAAB','AAAAAAAAAB'), ('AAAAAAAAAC','AAAAAAAAAC'),
  ('AAAAAAAAAD','AAAAAAAAAD'), ('AAAAAAAAAE','AAAAAAAAAE'),
  ('AAAAAAAAAF','AAAAAAAAAF'), ('AAAAAAAAAG','AAAAAAAAAG'),
  ('AAAAAAAAAH','AAAAAAAAAH'), ('AAAAAAAAAI','AAAAAAAAAI'),
  ('AAAAAAAAAJ','AAAAAAAAAJ'), ('AAAAAAAAAK','AAAAAAAAAK');
--#
-- source: t/error_simulation.test:32
SELECT MAX(a) FROM t1 GROUP BY a,b;
--#
-- source: t/error_simulation.test:39
WITH qn (z) AS
(
  SELECT 1 FROM t1, t1 t2, t1 t3, t1 t4 LIMIT 100000000
)
SELECT * FROM qn qn0 WHERE z = (SELECT z FROM qn qn1 LIMIT 1);
--#
-- source: t/error_simulation.test:53
CREATE TABLE t1 (a INT(100) NOT NULL);
--#
-- source: t/error_simulation.test:54
INSERT INTO t1 VALUES (1), (0), (2);
--#
-- source: t/error_simulation.test:67
CREATE TABLE t1(a BLOB);
--#
-- source: t/error_simulation.test:73
INSERT INTO t1 VALUES("");
--#
-- source: t/error_simulation.test:84
INSERT INTO t1 VALUES (0), (1), (2), (3), (4), (5), (6), (7), (8), (9);
--#
-- source: t/error_simulation.test:86
CREATE TABLE t2 (a INT, b INT, filler CHAR(100), KEY(a), KEY(b));
--#
-- source: t/error_simulation.test:87
INSERT INTO t2 SELECT 1000, 1000, 'filler' FROM t1 A, t1 B, t1 C;
--#
-- source: t/error_simulation.test:88
INSERT INTO t2 VALUES (1, 1, 'data');
--#
-- source: t/error_simulation.test:100
EXPLAIN
SELECT * FROM t1 LEFT JOIN t2 ON ( t2.a < 10 OR t2.b < 10 );
--#
-- source: t/error_simulation.test:102
SELECT * FROM t1 LEFT JOIN t2 ON ( t2.a < 10 OR t2.b < 10 );
--#
-- source: t/error_simulation.test:119
create table t1(a int) ;
--#
-- source: t/error_simulation.test:120
insert into t1 values(1),(2),(3);
--#
-- source: t/errors.test:13
update t1 set a=1;
--#
-- source: t/errors.test:16
select count(test.t1.b) from t1;
--#
-- source: t/errors.test:18
select count(not_existing_database.t1) from t1;
--#
-- source: t/errors.test:20
select count(not_existing_database.t1.a) from t1;
--#
-- source: t/errors.test:22
select count(not_existing_database.t1.a) from not_existing_database.t1;
--#
-- source: t/errors.test:24
select 1 from t1 order by 2;
--#
-- source: t/errors.test:26
select 1 from t1 group by 2;
--#
-- source: t/errors.test:28
select 1 from t1 order by t1.b;
--#
-- source: t/errors.test:30
select count(*),b from t1;
--#
-- source: t/errors.test:39
create table t1 (a int(256));
--#
-- source: t/errors.test:42
create table t1 (a varchar(66000));
--#
-- source: t/errors.test:50
SELECT a FROM t1 WHERE a IN(1, (SELECT IF(1=0,1,2/0)));
--#
-- source: t/errors.test:53
INSERT INTO t1 VALUES(2),(3);
--#
-- source: t/errors.test:60
CREATE TABLE t1( a INT );
--#
-- source: t/errors.test:62
SELECT b FROM t1;
--#
-- source: t/errors.test:65
CREATE TABLE t2 SELECT b FROM t1;
--#
-- source: t/errors.test:68
INSERT INTO t1 SELECT b FROM t1;
--#
-- source: t/etag.test:29
INSERT INTO t1 (name, age, height, weight, gender, birthday, email, phone, address, bio, image, secret, password, verified, login_time, graduation_year, info, rand)
VALUES
('Alice', 18446744073709551615, 999.99, 1.7976931348623157E+308, 'female', '1998-01-01', 'alice@example.com', '1234567890', '123 Main Street', NULL, NULL, 0x616C69636570, b'00000001', TRUE, '09:00:00', 2020, '{"x": 17, "x": "red", "x": [3, 5, 7]}', 99999999999999999999999999999.9999999999999999999999999999),
('Bob', 2, 180.3, 75.4, 'male', '1993-02-02', 'bob@example.com', '0987654321', '456 Second Avenue', NULL, NULL,  0x626F6270, b'00000010', FALSE, '10:00:00', 2019, '{"oracle": "oracle is a database company"}', 1000.3000),
('Charlie', 3, 175.6, 70.3, 'male', '1988-03-03', 'charlie@example.com', '1357924680', '789 Third Boulevard',  NULL, NULL, 0x636861726C70 , b'00000100', TRUE,'11:00:00', 2018, '{"key": "value", "key2": "value2"}', 1000.3000),
('Diana', 4 ,170.4 ,65.1 ,'female' ,'1983-04-04' ,'diana@example.com' ,'2468013579' ,'101 Fourth Lane' ,NULL ,NULL, 0x6469616E70 , b'00001000' ,FALSE ,'12:00:00' ,2017, '{"key2": "value2", "key": "value"}', 1000.3000),
('Evan', 5 ,185.7 ,80.5 ,'male' ,'1978-05-05' ,'evan@example.com' ,'9753186420' ,'202 Fifth Street' , NULL ,NULL, 0x6576616E70 , b'00010000' ,TRUE ,'13:00:00' ,2016, '{"id": 14, "name": "Aztalan"}', 1000.3000),

('Alice', 25, 165.5, 55.2, 'female', '1998-01-01', 'alice1@example.com', '1234567890', '123 Main Street', NULL, NULL, 0x616C69636570, b'00000001', TRUE, '09:00:00', 2020, '{"a": 1, "b": 2, "c": [3, 4, 5]}', 1000.3000),
('Bob', 30, 180.3, 75.4, 'male', '1993-02-02', 'bob2@example.com', '0987654321', '456 Second Avenue', NULL, NULL,  0x626F6270, b'00000010', FALSE, '10:00:00', 2019, '{"a": {"b": 1}, "c": {"b": 2}}', 1000.3000),
('Charlie', 35, 175.6, 70.3, 'male', '1988-03-03', 'charlie2@example.com', '1357924680', '789 Third Boulevard',  NULL, NULL, 0x636861726C70 , b'00000100', TRUE,'11:00:00', 2018, '[1, 2, 3, 4, 5]', 1000.3000),
('Diana', 40 ,170.4 ,65.1 ,'female' ,'1983-04-04' ,'diana2@example.com' ,'2468013579' ,'101 Fourth Lane' ,NULL ,NULL, 0x6469616E70 , b'00001000' ,FALSE ,'12:00:00' ,2017, '[1, 2, 3, 4, 5]', 1000.3000),
('Evan', 45 ,185.7 ,80.5 ,'male' ,'1978-05-05' ,'evan2@example.com' ,'9753186420' ,'202 Fifth Street' , NULL ,NULL, 0x6576616E70 , b'00010000' ,TRUE ,'13:00:00' ,2016, '["a", {"b": [true, false]}, [10, 20]]', 1000.3000),
('Alice1', 18446744073709551614, 165.5, 155.2, 'female', '1998-01-02', 'ald2ice@example.com', '1234567891', '122 Main Street', NULL, NULL, 0x616C69636570, b'00000001', TRUE, '09:00:00', 2020, '18446744073709551614', 1000.3000),
('Bob1', 18446744073709551614, 180.3, 175.4, 'male', '1993-02-01', 'bo2db@example.com', '0987654322', '451 Second Avenue', NULL, NULL,  0x626F6270, b'00000010', FALSE, '10:00:00', 2019, '18446744073709551615', 1000.3000),
('Charlie1', 18446744073709551614, 175.6, 70.3, 'male', '1988-03-02', 'chad2rlie@example.com', '1357924683', '781 Third Boulevard',  NULL, NULL, 0x636861726C70 , b'00000100', TRUE,'11:00:00', 2018, '18446744073709551613', 1000.3000),
('Diana1', 18446744073709551614, 110.4 ,65.1 ,'female' ,'1983-04-01' ,'ddid2ana@example.com' ,'2468013574' ,'111 Fourth Lane' ,NULL ,NULL, 0x6469616E70 , b'00001000' ,FALSE ,'12:00:00' ,2017, 'null', 1000.3000),
('Evan1', 145 ,115.7 ,80.5 ,'male' ,'1978-05-23' ,'evda2n@example.com' ,'9753186422' ,'212 Fifth Street' , NULL ,NULL, 0x6576616E70 , b'00010000' ,TRUE ,'13:00:00' ,2016, '{"x": 17, "x": "red", "x": [3, 5, 7]}', 1000.3000),
('Alice2', 225, 165.5, 155.2, 'female', '1998-01-02', 'al2dice@example.com', '1234567891', '122 Main Street', NULL, NULL, 0x616C69636570, b'00000001', TRUE, '09:00:00', 2020, '[3,10,5,17,[22,44,66]]', 1000.3000),
('Bob2', 230, 180.3, 175.4, 'male', '1993-02-01', 'bod2b@example.com', '0987654322', '451 Second Avenue', NULL, NULL,  0x626F6270, b'00000010', FALSE, '10:00:00', 2019, '{"MySQL":"DB"}', 1000.3000),
('Charlie2', 235, 175.6, 70.3, 'male', '1988-03-02', 'chad2drlie@example.com', '1357924683', '781 Third Boulevard',  NULL, NULL, 0x636861726C70 , b'00000100', TRUE,'11:00:00', 2018, '{"x": 17, "x": "red", "x": [3, 5, 7]}', 1000.3000);
--#
-- source: t/etag.test:51
SELECT ETAG(id), ETAG(name), ETAG(age), ETAG(height), ETAG(rand), ETAG(weight), ETAG(gender), ETAG(birthday), ETAG(email) from t1;
--#
-- source: t/etag.test:52
SELECT ETAG(phone), ETAG(address), ETAG(bio), ETAG(image), ETAG(created_at), ETAG(updated_at), HEX(ETAG(password)) from t1;
--#
-- source: t/etag.test:53
SELECT ETAG(verified), ETAG(login_time), ETAG(graduation_year), ETAG(info), ETAG(jsontext) from t1;
--#
-- source: t/etag.test:55
SELECT ETAG() from t1;
--#
-- source: t/etag.test:56
SELECT ETAG(1) from t1;
--#
-- source: t/etag.test:57
SELECT ETAG("constant") from t1;
--#
-- source: t/etag.test:58
SELECT id, name, age, height from t1 where ETAG(id,age) >'13647057490375175604';
--#
-- source: t/etag.test:59
SELECT ETAG(concat(id, name)) from t1;
--#
-- source: t/etag.test:60
SELECT ETAG(id, name) from t1;
--#
-- source: t/etag.test:61
SELECT ETAG(info, jsontext) from t1;
--#
-- source: t/etag.test:62
SELECT ETAG(id, name, info, jsontext) from t1;
--#
-- source: t/etag.test:63
SELECT ETAG(id, name, info) from t1;
--#
-- source: t/etag.test:70
CREATE TABLE Z (f1 INTEGER DEFAULT NULL, f2 integer DEFAULT NULL, f3 varchar(100) DEFAULT NULL);
--#
-- source: t/etag.test:71
INSERT INTO Z(f1) VALUES (1);
--#
-- source: t/etag.test:72
INSERT INTO Z(f2) VALUES (100);
--#
-- source: t/etag.test:73
INSERT INTO Z(f3) VALUES ('database');
--#
-- source: t/etag.test:74
SELECT * from Z;
--#
-- source: t/etag.test:75
SELECT ETAG(f2), ETAG(f2,f3), ETAG(f3,f2), ETAG(f2,f2) from Z;
--#
-- source: t/etag.test:76
DROP TABLE Z;
--#
-- source: t/etag.test:78
CREATE TABLE example_table (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    data JSON
);
--#
-- source: t/etag.test:84
INSERT INTO example_table (data) VALUES ('{"name": "John", "email":
"john.doe@example.com", "age": 30}');
--#
-- source: t/etag.test:85
INSERT INTO example_table (data) VALUES
('{"_metadata": "example", "name": "Jane", "email": "jane.doe@example.com",
"age": 25}');
--#
-- source: t/etag.test:87
INSERT INTO example_table (data) VALUES ('{"name": "Jane",
"email": "jane.doe@example.com", "age": 25}');
--#
-- source: t/etag.test:89
SELECT data, ETAG(data) FROM example_table;
--#
-- source: t/etag.test:90
DROP TABLE example_table;
--#
-- source: t/etag.test:92
CREATE TABLE t1 (
    
    tinyint_col TINYINT,
    smallint_col SMALLINT,
    mediumint_col MEDIUMINT,
    int_col INT,
    bigint_col BIGINT,
    decimal_col DECIMAL(10, 2),
    float_col FLOAT,
    double_col DOUBLE,
    bit_col BIT(1),

    
    char_col CHAR(10),
    varchar_col VARCHAR(255),
    binary_col BINARY(16),
    tinyblob_col TINYBLOB,
    blob_col BLOB,
    mediumblob_col MEDIUMBLOB,
    longblob_col LONGBLOB,
    tinytext_col TINYTEXT,
    text_col TEXT,
    mediumtext_col MEDIUMTEXT,
    longtext_col LONGTEXT,
    enum_col ENUM('value1', 'value2', 'value3'),
    set_col SET('value1', 'value2', 'value3'),

    
    date_col DATE,
    datetime_col DATETIME,
    timestamp_col TIMESTAMP,
    time_col TIME,
    year_col YEAR,

    
    json_col JSON,

    
    geometry_col GEOMETRY,
    point_col POINT,
    linestring_col LINESTRING,
    polygon_col POLYGON,
    multipoint_col MULTIPOINT,
    multilinestring_col MULTILINESTRING,
    multipolygon_col MULTIPOLYGON,
    geometrycollection_col GEOMETRYCOLLECTION
);
--#
-- source: t/etag.test:140
INSERT INTO t1 (
    tinyint_col, smallint_col, mediumint_col, int_col, bigint_col,
    decimal_col, float_col, double_col, bit_col, char_col, varchar_col,
    binary_col, tinyblob_col, blob_col, mediumblob_col,
    longblob_col, tinytext_col, text_col, mediumtext_col, longtext_col,
    enum_col, set_col, date_col, datetime_col, timestamp_col, time_col, year_col,
    json_col, geometry_col, point_col, linestring_col, polygon_col,
    multipoint_col, multilinestring_col, multipolygon_col, geometrycollection_col
) VALUES (
    1, 123, 12345, 123456, 1234567890123,
    1234.56, 12.34, 12345.6789, b'1', 'A', 'Hello, world!',
    BINARY('binary_data'), 'tiny_blob', 'blob_data', 'medium_blob_data',
    'long_blob_data', 'tiny_text', 'text_data', 'medium_text_data', 'long_text_data',
    'value1', 'value1,value2', '2024-01-01', '2024-01-01 12:34:56', CURRENT_TIMESTAMP, '12:34:56', 2024,
    '{"key": "value"}',
    ST_GeomFromText('POINT(1 1)'),
    ST_GeomFromText('POINT(1 1)'),
    ST_GeomFromText('LINESTRING(0 0, 1 1, 2 2)'),
    ST_GeomFromText('POLYGON((0 0, 1 1, 1 0, 0 0))'),
    ST_GeomFromText('MULTIPOINT((0 0), (1 1))'),
    ST_GeomFromText('MULTILINESTRING((0 0, 1 1), (2 2, 3 3))'),
    ST_GeomFromText('MULTIPOLYGON(((0 0, 1 1, 1 0, 0 0)), ((2 2, 3 3, 3 2, 2 2)))'),
    ST_GeomFromText('GEOMETRYCOLLECTION(POINT(1 1), LINESTRING(0 0, 1 1))')
);
--#
-- source: t/etag.test:165
INSERT INTO t1 (
    tinyint_col, smallint_col, mediumint_col, int_col, bigint_col,
    decimal_col, float_col, double_col, bit_col, char_col, varchar_col,
    binary_col, tinyblob_col, blob_col, mediumblob_col,
    longblob_col, tinytext_col, text_col, mediumtext_col, longtext_col,
    enum_col, set_col, date_col, datetime_col, timestamp_col, time_col, year_col,
    json_col, geometry_col, point_col, linestring_col, polygon_col,
    multipoint_col, multilinestring_col, multipolygon_col, geometrycollection_col
) VALUES (
    2, 123, 12345, 123456, 1234567890123,
    1234.56, 1234.567777777777777777, 1234.567777777777777777, b'1', 'A', 'Hello, world!',
    BINARY('binary_data'), 'tiny_blob', 'blob_data', 'medium_blob_data',
    'long_blob_data', 'tiny_text', 'text_data', 'medium_text_data', 'long_text_data',
    'value1', 'value1,value2', '2024-01-01', '2024-01-01 12:34:56', CURRENT_TIMESTAMP, '12:34:56', 2024,
    '{"key": "value"}', ST_GeomFromText('POINT(1 1)'), ST_GeomFromText('POINT(1 1)'), ST_GeomFromText('LINESTRING(0 0, 1 1, 2 2)'),
    ST_GeomFromText('POLYGON((0 0, 1 1, 1 0, 0 0))'), ST_GeomFromText('MULTIPOINT((0 0), (1 1))'),
    ST_GeomFromText('MULTILINESTRING((0 0, 1 1), (2 2, 3 3))'),
    ST_GeomFromText('MULTIPOLYGON(((0 0, 1 1, 1 0, 0 0)), ((2 2, 3 3, 3 2, 2 2)))'),
    ST_GeomFromText('GEOMETRYCOLLECTION(POINT(1 1), LINESTRING(0 0, 1 1))')
);
--#
-- source: t/etag.test:186
SELECT 
    ETAG(tinyint_col),
    ETAG(smallint_col),
    ETAG(mediumint_col),
    ETAG(int_col),
    ETAG(bigint_col),
    ETAG(decimal_col),
    ETAG(float_col),
    ETAG(double_col),
    ETAG(bit_col),
    ETAG(char_col),
    ETAG(varchar_col),
    ETAG(binary_col),
    ETAG(tinyblob_col),
    ETAG(blob_col),
    ETAG(mediumblob_col),
    ETAG(longblob_col),
    ETAG(tinytext_col),
    ETAG(text_col),
    ETAG(mediumtext_col),
    ETAG(longtext_col),
    ETAG(enum_col),
    ETAG(set_col),
    ETAG(date_col),
    ETAG(datetime_col),
    ETAG(time_col),
    ETAG(year_col),
    ETAG(json_col)
FROM t1;
--#
-- source: t/etag.test:216
SELECT float_col, ETAG(float_col), double_col, ETAG(double_col) FROM t1;
--#
-- source: t/etag.test:217
SELECT ETAG(CONCAT(float_col, double_col, multipolygon_col)) FROM t1;
--#
-- source: t/etag.test:218
SELECT ETAG(CONCAT(float_col, double_col,longtext_col)) FROM t1;
--#
-- source: t/etag.test:219
SELECT ETAG(float_col) FROM t1 GROUP BY ETAG(float_col) order by 1 limit 5;
--#
-- source: t/etag.test:220
SELECT ETAG(character_length(tinytext_col)) FROM t1 GROUP BY ETAG(character_length(tinytext_col)) order by 1 limit 5;
--#
-- source: t/etag.test:221
SELECT ETAG(float_col) FROM t1 WHERE ETAG(character_length(tinytext_col)) > 1 order by 1 limit 5;
--#
-- source: t/etag.test:222
SELECT ETAG(float_col) FROM t1 WHERE ETAG(character_length(tinytext_col)) > ETAG(longtext_col);
--#
-- source: t/etag.test:223
SELECT ETAG(float_col) FROM t1 WHERE ETAG(character_length(tinytext_col)) > json_col;
--#
-- source: t/etag.test:224
SELECT ETAG(tinytext_col) FROM t1 WHERE ETAG(character_length(tinytext_col)) > date_col order by 1 limit 5;
--#
-- source: t/etag.test:226
SELECT ETAG(multipolygon_col) FROM t1;
--#
-- source: t/etag.test:228
CREATE TABLE CTAS_t1 as SELECT ETAG(tinyint_col),
    ETAG(smallint_col),
    ETAG(mediumint_col),
    ETAG(int_col),
    ETAG(bigint_col),
    ETAG(decimal_col),
    ETAG(float_col),
    ETAG(double_col),
    ETAG(bit_col),
    ETAG(char_col),
    ETAG(varchar_col),
    ETAG(binary_col),
    ETAG(tinyblob_col),
    ETAG(blob_col),
    ETAG(mediumblob_col),
    ETAG(longblob_col),
    ETAG(tinytext_col),
    ETAG(text_col),
    ETAG(mediumtext_col),
    ETAG(longtext_col),
    ETAG(enum_col),
    ETAG(set_col),
    ETAG(date_col),
    ETAG(datetime_col),
    ETAG(time_col),
    ETAG(year_col),
    ETAG(json_col) from t1;
--#
-- source: t/etag.test:256
SELECT * from CTAS_t1;
--#
-- source: t/etag.test:257
DROP TABLE CTAS_t1;
--#
-- source: t/etag.test:261
CREATE TABLE tn1 (a datetime, b varchar(33) DEFAULT (ETAG(a)));
--#
-- source: t/etag.test:262
INSERT INTO tn1(a) VALUES ('2014-10-10 01:01:01');
--#
-- source: t/etag.test:263
SELECT ETAG(b) FROM tn1;
--#
-- source: t/etag.test:264
DROP TABLE tn1;
--#
-- source: t/etag.test:266
CREATE TABLE spatial_data (id INT AUTO_INCREMENT PRIMARY KEY, location GEOMETRY NOT NULL);
--#
-- source: t/etag.test:267
INSERT INTO spatial_data (location)  VALUES (ST_GeomFromText('LINESTRING(10 10, 30 40, 20 20)'));
--#
-- source: t/etag.test:268
INSERT INTO spatial_data (location)  VALUES (ST_GeomFromText('LINESTRING(10 10, 20 20, 30 40)'));
--#
-- source: t/etag.test:272
SELECT ETAG(location) FROM spatial_data;
--#
-- source: t/etag.test:275
SELECT ETAG(CAST(location as JSON)) FROM spatial_data;
--#
-- source: t/etag.test:277
DROP TABLE spatial_data;
--#
-- source: t/etag.test:279
CREATE TABLE departments (
  department_code VARCHAR(30),
  department_name VARCHAR(50),
  region          VARCHAR(50)
);
--#
-- source: t/etag.test:285
CREATE TABLE employees (
  emp_id      INT PRIMARY KEY,
  first_name  VARCHAR(50),
  last_name   VARCHAR(50),
  salary      DECIMAL(10,2),
  department  VARCHAR(30),
  hire_date   DATE
);
--#
-- source: t/etag.test:294
INSERT INTO departments (department_code, department_name, region) VALUES
('SALES', 'Sales Department', 'North America'),
('ENG', 'Engineering', 'North America'),
('HR', 'Human Resources', 'Europe'),
('MKT', 'Marketing', 'Asia'),
('FIN', 'Finance', 'Europe');
--#
-- source: t/etag.test:301
INSERT INTO employees (emp_id, first_name, last_name, salary, department, hire_date) VALUES
(1001, 'Alice', 'Johnson', 95000, 'SALES', '2021-03-15'),
(1002, 'Bob', 'Smith', 120000, 'ENG', '2022-07-10'),
(1003, 'Carol', 'Taylor', 75000, 'HR', '2019-11-25'),
(1004, 'David', 'Brown', 68000, 'MKT', '2023-01-20'),
(1005, 'Eva', 'Green', 105000, 'ENG', '2020-09-01'),
(1006, 'Frank', 'White', 45000, 'SALES', '2024-02-14'),
(1007, 'Grace', 'Lee', 56000, 'HR', '2023-10-05'),
(1008, 'Henry', 'Kim', 66000, 'MKT', '2022-04-30'),
(1009, 'Isla', 'Nguyen', 89000, 'FIN', '2021-12-17'),
(1010, 'Jack', 'Patel', 51000, 'ENG', '2023-08-25'),
(1011, 'Tom', 'Exact', 50000.000, 'FIN', '2022-01-01'),
(1012, 'grace', 'lee', 56000, 'HR', '2023-10-05'),
(1013, 'GRACE', 'LEE', 56000, 'HR', '2023-10-05'),
(1014, ' Alice ', 'Johnson', 95000, 'SALES', '2021-03-15'),
(1015, 'Alice', '  Johnson  ', 95000, 'SALES', '2021-03-15'),
(1016, 'Zane', 'DateEdge', 70000, 'ENG', '2023-08-25 14:32:55'),
(1017, 'Floaty', 'Numbers', 51000.0001, 'ENG', '2023-08-25');
--#
-- source: t/etag.test:320
SELECT
  emp_id, first_name, last_name, salary,
  ETAG(CONCAT(first_name, last_name, salary)) AS etag,
  ETAG(LOWER(first_name)) AS etag_lower,
  ETAG(UPPER(first_name)) AS etag_upper,
  ETAG(CONCAT(first_name, ' ', last_name)) AS e1
FROM employees
WHERE department = 'SALES';
--#
-- source: t/etag.test:329
SELECT
  emp_id, COALESCE(first_name, 'Unknown') AS fname,
  CASE
    WHEN salary >= 100000 THEN 'High'
    WHEN salary BETWEEN 50000 AND 99999 THEN 'Medium'
    ELSE 'Low'
  END AS salary_grade,
  ETAG(COALESCE(first_name, 'Unknown'), salary) AS etag
FROM employees
WHERE department IN (
  SELECT DISTINCT department
  FROM employees
  WHERE hire_date >= STR_TO_DATE('2022-01-01', '%Y-%m-%d')
);
--#
-- source: t/etag.test:344
SELECT
  department, COUNT(*) AS total_employees, AVG(salary) AS avg_salary,
  ETAG(department, FORMAT(AVG(salary), 2)) AS dept_etag
FROM employees
GROUP BY department
HAVING AVG(salary) > 50000 ORDER BY department;
--#
-- source: t/etag.test:351
SELECT
  emp_id,
  CONCAT(UCASE(LEFT(first_name, 1)), LCASE(SUBSTRING(first_name, 2)), ' ',
         UCASE(LEFT(last_name, 1)), LCASE(SUBSTRING(last_name, 2))) AS full_name,
  salary,
  DATE_FORMAT(hire_date, '%Y-%m') AS hire_month,
  ETAG(
    UPPER(department),
    ROUND(salary, -3),
    DATE_FORMAT(hire_date, '%Y-%m')
  ) AS custom_etag
FROM employees
WHERE salary > (
  SELECT AVG(salary)
  FROM employees
  WHERE department = 'Engineering'
);
--#
-- source: t/etag.test:369
SELECT
  e.emp_id, e.first_name, e.last_name, d.department_name,
  ETAG(e.first_name, e.last_name, d.department_name) AS row_etag
FROM employees e
JOIN departments d ON e.department = d.department_code
WHERE d.region = 'North America';
--#
-- source: t/etag.test:376
SELECT
  emp_id, salary,
  ETAG(FORMAT(salary, 2)) AS etag1,
  ETAG(ROUND(salary, 2)) AS etag2,
  ETAG(DATE_FORMAT(hire_date, '%Y-%m-%d')) AS etag3,
  ETAG(salary * 1.0) AS etag_float,
  ETAG(salary) AS etag_int
FROM employees;
--#
-- source: t/etag.test:385
DROP TABLE employees, departments;
--#
-- source: t/etag.test:388
SELECT ETAG(json_array()), ETAG(json_array('')), ETAG(json_array('', '', '', ''));
--#
-- source: t/etag.test:389
SELECT ETAG(json_array('a', 'b')), ETAG(json_array('a', '', 'b', ''));
--#
-- source: t/etag.test:390
SELeCT ETAG(cast('null' as json)), ETAG(null);
--#
-- source: t/etag.test:393
SELECT ETAG(null), ETAG('\0');
--#
-- source: t/etag.test:396
CREATE TABLE t1(x JSON);
--#
-- source: t/etag.test:397
INSERT INTO t1 VALUES (NULL);
--#
-- source: t/etag.test:398
SELECT ETAG(NULL), ETAG(x) FROM t1;
--#
-- source: t/etag.test:402
CREATE TABLE t1(x varchar(100));
--#
-- source: t/etag.test:403
INSERT INTO t1 VALUES ("x");
--#
-- source: t/etag.test:404
SELECT ETAG("x"), ETAG(x) FROM t1;
--#
-- source: t/events_1.test:22
CREATE TABLE x_table(a int);
--#
-- source: t/events_2.test:16
select  event_definition, definer, convert_tz(execute_at, 'UTC', 'SYSTEM'), on_completion from information_schema.events;
--#
-- source: t/events_2.test:31
select definer, event_name from information_schema.events;
--#
-- source: t/events_2.test:38
select   user, host, db, command, state, info
  from information_schema.processlist
  where (user='event_scheduler')
  order by info;
--#
-- source: t/events_2.test:42
select release_lock("test_lock1");
--#
-- source: t/events_2.test:45
select count(*) from information_schema.events;
--#
-- source: t/events_2.test:64
select   user, host, db, command, state, info
  from information_schema.processlist
  where (info like "select get_lock%" OR user='event_scheduler')
  order by info;
--#
-- source: t/events_2.test:69
select release_lock("test_lock2");
--#
-- source: t/events_2.test:114
select release_lock("test_lock2_1");
--#
-- source: t/events_2.test:117
select count(*) = 0 from information_schema.processlist
  where db='events_test' and command = 'Connect' and user=current_user();
--#
-- source: t/events_2.test:127
create table t_16 (s1 int);
--#
-- source: t/events_2.test:130
drop table t_16;
--#
-- source: t/events_2.test:143
select event_schema, event_name, definer, event_definition from information_schema.events where event_name='white_space';
--#
-- source: t/events_2.test:161
create table t1 (s1 int);
--#
-- source: t/events_2.test:219
select event_name from information_schema.events;
--#
-- source: t/events_bugs.test:151
select * from performance_schema.global_variables where variable_name like 'event_scheduler';
--#
-- source: t/events_bugs.test:219
create event e_55 on schedule at 20380101000000 starts 10000101000000 do drop table t;
--#
-- source: t/events_bugs.test:221
create event e_55 on schedule at 20380101000000 ends 10000101000000 do drop table t;
--#
-- source: t/events_bugs.test:223
create event e_55 on schedule at 20380101000000 starts 10000101000000 ends 10000101000000 do drop table t;
--#
-- source: t/events_bugs_debug.test:102
SELECT @@event_scheduler='DISABLED';
--#
-- source: t/events_grant.test:10
SELECT EVENT_CATALOG, EVENT_SCHEMA, EVENT_NAME, DEFINER, EVENT_BODY, EVENT_DEFINITION, EVENT_TYPE, EXECUTE_AT, INTERVAL_VALUE, INTERVAL_FIELD, STATUS,ON_COMPLETION, EVENT_COMMENT FROM INFORMATION_SCHEMA.EVENTS ORDER BY EVENT_SCHEMA, EVENT_NAME;
--#
-- source: t/events_grant.test:19
select "NEW CONNECTION";
--#
-- source: t/events_grant.test:31
SELECT CONCAT("Let's create some new events from the name of ", USER());
--#
-- source: t/events_grant.test:80
SELECT EVENT_CATALOG, EVENT_SCHEMA, EVENT_NAME, DEFINER, EVENT_BODY, EVENT_DEFINITION, EVENT_TYPE, EXECUTE_AT, INTERVAL_VALUE, INTERVAL_FIELD, STATUS,ON_COMPLETION, EVENT_COMMENT FROM INFORMATION_SCHEMA.EVENTS WHERE EVENT_NAME='one_event';
--#
-- source: t/events_read_only.test:17
SELECT FROM_UNIXTIME(VARIABLE_VALUE/1000000)
  INTO @pfs_errlog_latest
  FROM performance_schema.global_status
 WHERE VARIABLE_NAME LIKE "Error_log_latest_write";
--#
-- source: t/events_read_only.test:27
SELECT COUNT(thread_id)
  FROM performance_schema.threads
 WHERE name='thread/sql/event_scheduler';
--#
-- source: t/events_read_only.test:43
SELECT definer,event_name
  FROM information_schema.events
 WHERE event_schema='mysql'
   AND event_name='event31633859';
--#
-- source: t/events_read_only.test:50
SELECT COUNT(thread_id)=0 FROM performance_schema.threads WHERE name='thread/sql/event_scheduler';
--#
-- source: t/events_read_only.test:54
SELECT @@global.offline_mode;
--#
-- source: t/events_read_only.test:55
SELECT @@global.super_read_only;
--#
-- source: t/events_read_only.test:58
SELECT error_code,data
  FROM performance_schema.error_log
 WHERE error_code='MY-010045' AND logged>@pfs_errlog_latest;
--#
-- source: t/events_read_only.test:69
SELECT @@global.event_scheduler;
--#
-- source: t/events_read_only.test:79
SELECT COUNT(thread_id)>0 FROM performance_schema.threads WHERE name='thread/sql/event_scheduler';
--#
-- source: t/events_read_only.test:112
SELECT @@global.read_only;
--#
-- source: t/events_read_only.test:180
CREATE table t1 (f1 INTEGER NOT NULL AUTO_INCREMENT PRIMARY KEY, f2 TIMESTAMP);
--#
-- source: t/events_read_only.test:204
SELECT PROCESSLIST_STATE
  FROM performance_schema.threads
 WHERE name='thread/sql/event_scheduler';
--#
-- source: t/events_read_only.test:215
SELECT COUNT(*) FROM t1 INTO @rows_before;
--#
-- source: t/events_read_only.test:217
SELECT @rows_before > 0;
--#
-- source: t/events_read_only.test:226
SELECT COUNT(*) FROM t1 INTO @rows_after;
--#
-- source: t/events_read_only.test:230
SELECT @rows_after - @rows_before;
--#
-- source: t/events_read_only.test:234
SELECT error_code,data
  FROM performance_schema.error_log
 WHERE error_code='MY-010045' AND logged>@pfs_errlog_latest LIMIT 1;
--#
-- source: t/events_restart.test:9
create table execution_log(name char(10));
--#
-- source: t/events_restart.test:23
select @@event_scheduler;
--#
-- source: t/events_restart.test:26
drop table execution_log;
--#
-- source: t/events_restart.test:39
SELECT @@event_scheduler;
--#
-- source: t/events_scheduling.test:31
CREATE TABLE table_1(a int);
--#
-- source: t/events_scheduling.test:32
CREATE TABLE table_2(a int);
--#
-- source: t/events_scheduling.test:33
CREATE TABLE table_3(a int);
--#
-- source: t/events_scheduling.test:34
CREATE TABLE table_4(a int);
--#
-- source: t/events_scheduling.test:92
SELECT IF(TIME_TO_SEC(TIMEDIFF(ENDS,STARTS))=6, 'OK', 'ERROR')
FROM INFORMATION_SCHEMA.EVENTS
WHERE EVENT_SCHEMA=DATABASE() AND EVENT_NAME='event_2';
--#
-- source: t/events_scheduling.test:102
SELECT EVENT_NAME, STATUS FROM INFORMATION_SCHEMA.EVENTS ORDER BY EVENT_NAME;
--#
-- source: t/events_scheduling.test:105
DROP TABLE table_1;
--#
-- source: t/events_scheduling.test:106
DROP TABLE table_2;
--#
-- source: t/events_scheduling.test:107
DROP TABLE table_3;
--#
-- source: t/events_scheduling.test:108
DROP TABLE table_4;
--#
-- source: t/events_sql_mode.test:86
CREATE TABLE s.modes (time TIMESTAMP, sess VARCHAR(256), glob VARCHAR (256));
--#
-- source: t/events_sql_mode.test:98
SELECT COUNT(*)>0 FROM s.modes;
--#
-- source: t/events_sql_mode.test:106
SELECT data
  FROM performance_schema.error_log
 WHERE error_code=@err_code
   AND logged>@pfs_errlog_latest
 ORDER BY logged ASC LIMIT 1;
--#
-- source: t/events_sql_mode.test:114
SELECT prio,error_code,data
  FROM performance_schema.error_log
 WHERE data LIKE "Event Scheduler: %"
   AND logged>@pfs_errlog_latest
 LIMIT 3;
--#
-- source: t/events_sql_mode.test:188
SELECT data
  FROM performance_schema.error_log
 WHERE error_code=@err_code
 ORDER BY logged DESC LIMIT 1;
--#
-- source: t/events_stress.test:10
CREATE TABLE events_test.fill_it1(test_name varchar(20), occur datetime);
--#
-- source: t/events_stress.test:11
CREATE TABLE events_test.fill_it2(test_name varchar(20), occur datetime);
--#
-- source: t/events_stress.test:12
CREATE TABLE events_test.fill_it3(test_name varchar(20), occur datetime);
--#
-- source: t/events_stress.test:45
SELECT COUNT(*) FROM INFORMATION_SCHEMA.EVENTS;
--#
-- source: t/events_stress.test:46
SELECT COUNT(*) FROM INFORMATION_SCHEMA.EVENTS WHERE EVENT_SCHEMA='events_conn1_test2';
--#
-- source: t/events_stress.test:83
SELECT COUNT(*) FROM INFORMATION_SCHEMA.EVENTS WHERE EVENT_SCHEMA='events_conn1_test3';
--#
-- source: t/events_stress.test:130
DROP TABLE fill_it1;
--#
-- source: t/events_stress.test:131
DROP TABLE fill_it2;
--#
-- source: t/events_stress.test:132
DROP TABLE fill_it3;
--#
-- source: t/events_time_zone.test:75
CREATE TABLE t_step (step INT);
--#
-- source: t/events_time_zone.test:76
INSERT INTO t_step VALUES (@step);
--#
-- source: t/events_trans.test:18
select @@autocommit;
--#
-- source: t/events_trans.test:19
create table t1 (a varchar(255)) engine=innodb;
--#
-- source: t/events_trans.test:21
begin work;
--#
-- source: t/events_trans.test:22
insert into t1 (a) values ("OK: create event");
--#
-- source: t/events_trans.test:24
rollback work;
--#
-- source: t/events_trans.test:27
commit work;
--#
-- source: t/events_trans.test:30
insert into t1 (a) values ("OK: alter event");
--#
-- source: t/events_trans.test:38
insert into t1 (a) values ("OK: alter event rename");
--#
-- source: t/events_trans.test:46
insert into t1 (a) values ("OK: drop event");
--#
-- source: t/events_trans.test:54
insert into t1 (a) values ("OK: drop event if exists");
--#
-- source: t/events_trans.test:63
insert into t1 (a) values ("OK: create event if not exists");
--#
-- source: t/events_trans.test:75
insert into t1 (a) values ("OK: create event: event already exists");
--#
-- source: t/events_trans.test:84
insert into t1 (a) values ("OK: alter event rename: rename to same name");
--#
-- source: t/events_trans.test:94
insert into t1 (a) values ("OK: alter event rename: destination exists");
--#
-- source: t/events_trans.test:103
insert into t1 (a) values ("OK: create event: database does not exist");
--#
-- source: t/events_trans.test:139
SAVEPOINT A;
--#
-- source: t/events_trans.test:143
ROLLBACK WORK TO SAVEPOINT A;
--#
-- source: t/events_trans.test:168
insert into t1 (a) values ("OK: create event: insufficient privileges");
--#
-- source: t/events_trans.test:177
insert into t1 (a) values ("OK: alter event: insufficient privileges");
--#
-- source: t/events_trans.test:186
insert into t1 (a) values ("OK: drop event: insufficient privileges");
--#
-- source: t/examined_rows.test:13
CREATE TABLE t17059925 (a INT, KEY a(a));
--#
-- source: t/examined_rows.test:16
INSERT INTO t17059925 VALUES (1);
--#
-- source: t/examined_rows.test:17
INSERT INTO t2 VALUES (4), (5), (6);
--#
-- source: t/examined_rows.test:18
INSERT INTO t3 VALUES (7), (8), (9);
--#
-- source: t/examined_rows.test:38
EXPLAIN SELECT t17059925_func1(1);
--#
-- source: t/examined_rows.test:40
EXPLAIN SELECT * FROM t17059925 UNION SELECT t17059925_func1(1);
--#
-- source: t/examined_rows.test:51
EXPLAIN SELECT * FROM t17059925 WHERE a= 10 AND a= 20;
--#
-- source: t/examined_rows.test:53
EXPLAIN SELECT * FROM t17059925 UNION SELECT * FROM t17059925 WHERE a= 10 AND a= 20;
--#
-- source: t/examined_rows.test:57
SELECT sql_text, rows_examined FROM mysql.slow_log WHERE (sql_text LIKE '%SELECT%t17059925%'
       AND sql_text NOT LIKE '%EXPLAIN%') OR sql_text LIKE '%dual%';
--#
-- source: t/examined_rows.test:61
DROP TABLE t17059925, t2, t3;
--#
-- source: t/examined_rows.test:73
CREATE TABLE tbl_18335504(a INT, b INT, KEY i1(a));
--#
-- source: t/examined_rows.test:74
INSERT INTO tbl_18335504 VALUES( 30, 1);
--#
-- source: t/examined_rows.test:75
INSERT INTO tbl_18335504 VALUES( 20, 2);
--#
-- source: t/examined_rows.test:76
INSERT INTO tbl_18335504 VALUES( 10, 3);
--#
-- source: t/examined_rows.test:95
SELECT sql_text, rows_sent, rows_examined FROM mysql.slow_log WHERE sql_text LIKE '%tbl_18335504%';
--#
-- source: t/examined_rows.test:100
DROP TABLE tbl_18335504;
--#
-- source: t/execution_constants.test:12
CREATE TABLE `t_bug21476` (
  `ID_BOARD` smallint(5) unsigned NOT NULL default '0',
  `ID_MEMBER` mediumint(8) unsigned NOT NULL default '0',
  `logTime` int(10) unsigned NOT NULL default '0',
  `ID_MSG` mediumint(8) unsigned NOT NULL default '0',
  PRIMARY KEY  (`ID_MEMBER`,`ID_BOARD`),
  KEY `logTime` (`logTime`)
) DEFAULT CHARSET=cp1251 COLLATE=cp1251_bulgarian_ci;
--#
-- source: t/execution_constants.test:21
INSERT INTO `t_bug21476` VALUES (2,2,1154870939,0),(1,2,1154870957,0),(2,183,1154941362,0),(2,84,1154904301,0),(1,84,1154905867,0),(2,13,1154947484,10271),(3,84,1154880549,0),(1,6,1154892183,0),(2,25,1154947581,10271),(3,25,1154904760,0),(1,25,1154947373,10271),(1,179,1154899992,0),(2,179,1154899410,0),(5,25,1154901666,0),(2,329,1154902026,0),(3,329,1154902040,0),(1,329,1154902058,0),(1,13,1154930841,0),(3,85,1154904987,0),(1,183,1154929665,0),(3,13,1154931268,0),(1,85,1154936888,0),(1,169,1154937959,0),(2,169,1154941717,0),(3,183,1154939810,0),(3,169,1154941734,0);
--#
-- source: t/explain.test:13
create table t1 (id int not null, str char(10), unique(str)) charset utf8mb4;
--#
-- source: t/explain.test:14
explain select * from t1;
--#
-- source: t/explain.test:15
insert into t1 values (1, null),(2, null),(3, "foo"),(4, "bar");
--#
-- source: t/explain.test:16
select * from t1 where str is null;
--#
-- source: t/explain.test:17
select * from t1 where str="foo";
--#
-- source: t/explain.test:18
explain select * from t1 where str is null;
--#
-- source: t/explain.test:22
explain select * from t1 where str="foo";
--#
-- source: t/explain.test:23
explain select * from t1 ignore key (str) where str="foo";
--#
-- source: t/explain.test:24
explain select * from t1 use key (str,str) where str="foo";
--#
-- source: t/explain.test:28
explain select * from t1 use key (str,str,foo) where str="foo";
--#
-- source: t/explain.test:30
explain select * from t1 ignore key (str,str,foo) where str="foo";
--#
-- source: t/explain.test:33
explain select 1;
--#
-- source: t/explain.test:36
explain select count(*) from t1;
--#
-- source: t/explain.test:62
select 3 into @v1;
--#
-- source: t/explain.test:63
explain select 3 into @v1;
--#
-- source: t/explain.test:69
create table t1(f1 int, f2 int);
--#
-- source: t/explain.test:71
create view v1 as select * from t1 where f1=1;
--#
-- source: t/explain.test:72
explain select * from v1 where f2=1;
--#
-- source: t/explain.test:73
explain select * from t1 where 0;
--#
-- source: t/explain.test:74
explain select * from t1 where 1;
--#
-- source: t/explain.test:75
explain select * from t1 having 0;
--#
-- source: t/explain.test:76
explain select * from t1 having 1;
--#
-- source: t/explain.test:85
CREATE TABLE t1(c INT);
--#
-- source: t/explain.test:88
CREATE TABLE t2 (b INT,
KEY(b),KEY(b),KEY(b),KEY(b),KEY(b),
KEY(b),KEY(b),KEY(b),KEY(b),KEY(b),
KEY(b),KEY(b),KEY(b),KEY(b),KEY(b),
KEY(b),KEY(b),KEY(b),KEY(b),KEY(b),
KEY(b),KEY(b),KEY(b),KEY(b),KEY(b),
KEY(b),KEY(b),KEY(b),KEY(b),KEY(b),
KEY(b),KEY(b),KEY(b),KEY(b),KEY(b),
KEY(b),KEY(b),KEY(b),KEY(b),KEY(b));
--#
-- source: t/explain.test:103
EXPLAIN SELECT 1 FROM
  (SELECT 1 FROM t2,t1 WHERE b < c GROUP BY 1 LIMIT 1) AS d2;
--#
-- source: t/explain.test:118
EXPLAIN SELECT 1
 FROM (SELECT COUNT(DISTINCT t1.a) FROM t1,t2 GROUP BY t1.a) AS s1;
--#
-- source: t/explain.test:151
EXPLAIN SELECT COUNT(a) FROM t1 USE KEY(a);
--#
-- source: t/explain.test:159
INSERT INTO t1 VALUES (repeat('a',@@global.max_allowed_packet));
--#
-- source: t/explain.test:160
INSERT INTO t1 VALUES (repeat('b',@@global.max_allowed_packet));
--#
-- source: t/explain.test:162
EXPLAIN SELECT DISTINCT 1 FROM t1,
        (SELECT a AS away FROM t1 GROUP BY a WITH ROLLUP) as d1
         WHERE t1.a = d1.a;
--#
-- source: t/explain.test:166
EXPLAIN SELECT DISTINCT 1 FROM t1,
        (SELECT DISTINCTROW a AS away FROM t1 GROUP BY a WITH ROLLUP) as d1
         WHERE t1.a = d1.a;
--#
-- source: t/explain.test:178
SELECT @@session.sql_mode INTO @old_sql_mode;
--#
-- source: t/explain.test:205
create table t1 (dt datetime not null, t time not null);
--#
-- source: t/explain.test:206
create table t2 (dt datetime not null);
--#
-- source: t/explain.test:207
insert into t1 values ('2001-01-01 1:1:1', '1:1:1'),
('2001-01-01 1:1:1', '1:1:1');
--#
-- source: t/explain.test:209
insert into t2 values ('2001-01-01 1:1:1'), ('2001-01-01 1:1:1');
--#
-- source: t/explain.test:211
EXPLAIN SELECT outr.dt FROM t1 AS outr WHERE outr.dt IN (SELECT innr.dt FROM t2 AS innr WHERE outr.dt IS NULL );
--#
-- source: t/explain.test:213
SELECT outr.dt FROM t1 AS outr WHERE outr.dt IN (SELECT innr.dt FROM t2 AS innr WHERE outr.dt IS NULL );
--#
-- source: t/explain.test:215
EXPLAIN SELECT outr.dt FROM t1 AS outr WHERE outr.dt IN ( SELECT innr.dt FROM t2 AS innr WHERE outr.t < '2005-11-13 7:41:31' );
--#
-- source: t/explain.test:217
SELECT outr.dt FROM t1 AS outr WHERE outr.dt IN ( SELECT innr.dt FROM t2 AS innr WHERE outr.t < '2005-11-13 7:41:31' );
--#
-- source: t/explain.test:225
CREATE TABLE t1 (c int);
--#
-- source: t/explain.test:227
CREATE TABLE t2 (d int);
--#
-- source: t/explain.test:228
INSERT INTO t2 VALUES (NULL), (0);
--#
-- source: t/explain.test:229
EXPLAIN SELECT (SELECT 1 FROM t2 WHERE d = c) FROM t1;
--#
-- source: t/explain.test:236
create table t1(f1 int);
--#
-- source: t/explain.test:237
create table t2(f2 int);
--#
-- source: t/explain.test:239
insert into t2 values(1),(2);
--#
-- source: t/explain.test:240
explain select * from t1 where f1=1;
--#
-- source: t/explain.test:241
explain select * from t1 join t2 on f1=f2 where f1=1;
--#
-- source: t/explain.test:248
CREATE TABLE t2 (b BLOB, KEY b(b(100)));
--#
-- source: t/explain.test:249
INSERT INTO t2 VALUES ('1'), ('2'), ('3');
--#
-- source: t/explain.test:253
EXPLAIN SELECT 1 FROM t1 WHERE a = (SELECT 1 FROM t1 t JOIN t2 WHERE b <= 1 AND t.a);
--#
-- source: t/explain.test:262
CREATE TABLE t1(c1 INT, c2 INT, c4 INT, c5 INT, KEY(c2, c5), KEY(c2, c4, c5));
--#
-- source: t/explain.test:263
INSERT INTO t1 VALUES(4, 1, 1, 1);
--#
-- source: t/explain.test:264
INSERT INTO t1 VALUES(3, 1, 1, 1);
--#
-- source: t/explain.test:265
INSERT INTO t1 VALUES(2, 1, 1, 1);
--#
-- source: t/explain.test:266
INSERT INTO t1 VALUES(1, 1, 1, 1);
--#
-- source: t/explain.test:268
EXPLAIN SELECT c1 FROM t1 WHERE c2 = 1 AND c4 = 1 AND c5 = 1;
--#
-- source: t/explain.test:276
CREATE TABLE t1(f1 VARCHAR(6) NOT NULL,
FULLTEXT KEY(f1),UNIQUE(f1));
--#
-- source: t/explain.test:317
create table `t1` (`a` int);
--#
-- source: t/explain.test:328
EXPLAIN
 SELECT 1
 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1
 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1
 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1
 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1
 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1
 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1
 ;
--#
-- source: t/explain.test:345
CREATE TABLE t1 (url char(1) PRIMARY KEY) charset latin1;
--#
-- source: t/explain.test:346
INSERT INTO t1 VALUES ('1'),('2'),('3'),('4'),('5');
--#
-- source: t/explain.test:350
EXPLAIN SELECT * FROM t1 WHERE url='1';
--#
-- source: t/explain.test:354
SELECT * FROM t1 WHERE url=1;
--#
-- source: t/explain.test:355
EXPLAIN SELECT * FROM t1 WHERE url=1;
--#
-- source: t/explain.test:358
SELECT * FROM t1 WHERE url='1' collate latin1_german2_ci;
--#
-- source: t/explain.test:359
EXPLAIN SELECT * FROM t1 WHERE url='1' collate latin1_german2_ci;
--#
-- source: t/explain.test:363
EXPLAIN SELECT * FROM t1 WHERE url>'3';
--#
-- source: t/explain.test:367
SELECT * FROM t1 WHERE url>3;
--#
-- source: t/explain.test:368
EXPLAIN SELECT * FROM t1 WHERE url>3;
--#
-- source: t/explain.test:371
SELECT * FROM t1 WHERE url>'3' collate latin1_german2_ci;
--#
-- source: t/explain.test:372
EXPLAIN SELECT * FROM t1 WHERE url>'3' collate latin1_german2_ci;
--#
-- source: t/explain.test:385
INSERT INTO t1 VALUES (0), (0);
--#
-- source: t/explain.test:408
INSERT INTO t2 VALUES (3),(4),(5);
--#
-- source: t/explain.test:412
EXPLAIN SELECT SQL_CALC_FOUND_ROWS * FROM t1 UNION SELECT * FROM t2 LIMIT 2,2;
--#
-- source: t/explain.test:414
EXPLAIN REPLACE INTO t1 VALUES (10);
--#
-- source: t/explain.test:415
EXPLAIN REPLACE INTO t1 SELECT * FROM t2;
--#
-- source: t/explain.test:437
CREATE TABLE t1(c1 INT PRIMARY KEY) ENGINE=INNODB;
--#
-- source: t/explain.test:443
EXPLAIN SELECT * FROM t1 WHERE c1 = 1 FOR UPDATE;
--#
-- source: t/explain.test:459
CREATE TABLE t1 (a INT, b INT) ENGINE=INNODB PARTITION BY KEY (b) PARTITIONS 2;
--#
-- source: t/explain.test:460
CREATE TABLE t2 (c INT) ENGINE=INNODB;
--#
-- source: t/explain.test:463
UPDATE t1 SET a=(SELECT c from t2) WHERE 0;
--#
-- source: t/explain.test:464
EXPLAIN UPDATE t1 SET a=(SELECT c from t2) WHERE 0;
--#
-- source: t/explain.test:467
DELETE FROM t1 WHERE 0 AND a IN (SELECT c from t2);
--#
-- source: t/explain.test:468
EXPLAIN DELETE FROM t1 WHERE 0 AND a IN (SELECT c from t2);
--#
-- source: t/explain.test:485
EXPLAIN SELECT * FROM t1 WHERE a<>a;
--#
-- source: t/explain.test:486
SELECT COUNT(*) FROM t1 WHERE a<>a;
--#
-- source: t/explain.test:487
SELECT a<>a FROM t1;
--#
-- source: t/explain.test:488
EXPLAIN SELECT * FROM t1 WHERE a>a;
--#
-- source: t/explain.test:489
SELECT COUNT(*) FROM t1 WHERE a>a;
--#
-- source: t/explain.test:490
SELECT a>a FROM t1;
--#
-- source: t/explain.test:491
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a<a;
--#
-- source: t/explain.test:492
SELECT COUNT(*) FROM t1 WHERE a<a;
--#
-- source: t/explain.test:493
SELECT a<a FROM t1;
--#
-- source: t/explain.test:495
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a<=>a;
--#
-- source: t/explain.test:496
SELECT COUNT(*) FROM t1 WHERE a<=>a;
--#
-- source: t/explain.test:497
SELECT a<=>a FROM t1;
--#
-- source: t/explain.test:500
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a<=a;
--#
-- source: t/explain.test:501
SELECT COUNT(*) FROM t1 WHERE a<=a;
--#
-- source: t/explain.test:502
SELECT a<=a FROM t1;
--#
-- source: t/explain.test:503
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a>=a;
--#
-- source: t/explain.test:504
SELECT COUNT(*) FROM t1 WHERE a>=a;
--#
-- source: t/explain.test:505
SELECT a>=a FROM t1;
--#
-- source: t/explain.test:506
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a=a;
--#
-- source: t/explain.test:507
SELECT COUNT(*) FROM t1 WHERE a=a;
--#
-- source: t/explain.test:508
SELECT a=a FROM t1;
--#
-- source: t/explain.test:511
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a<>a IS NOT FALSE;
--#
-- source: t/explain.test:512
SELECT COUNT(*) FROM t1 WHERE a<>a IS NOT FALSE;
--#
-- source: t/explain.test:515
EXPLAIN SELECT COUNT(*) FROM t1 WHERE (a=1 and a<>a IS NOT FALSE);
--#
-- source: t/explain.test:516
SELECT COUNT(*) FROM t1 WHERE (a=1 AND a<>a IS NOT FALSE);
--#
-- source: t/explain.test:518
EXPLAIN SELECT * FROM t1 WHERE (a=1 OR a<>a);
--#
-- source: t/explain.test:519
SELECT * FROM t1 WHERE (a= 1 OR a<>a);
--#
-- source: t/explain.test:521
EXPLAIN SELECT * FROM t1 WHERE (a=1 AND a<>a);
--#
-- source: t/explain.test:522
SELECT * FROM t1 WHERE (a=1 AND a<>a);
--#
-- source: t/explain.test:524
UPDATE t1 SET a = 2 WHERE a IS NULL;
--#
-- source: t/explain.test:530
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a!=a;
--#
-- source: t/explain.test:532
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a>a;
--#
-- source: t/explain.test:550
EXPLAIN SELECT COUNT(*) FROM t1 WHERE (a =1 and a<>a IS NOT FALSE);
--#
-- source: t/explain.test:554
SELECT * FROM t1 WHERE (a=1 OR a<>a);
--#
-- source: t/explain.test:567
CREATE TABLE r(a INT);
--#
-- source: t/explain.test:568
INSERT INTO r VALUES (1), (2), (-1), (-2);
--#
-- source: t/explain.test:569
CREATE TABLE s(a INT);
--#
-- source: t/explain.test:570
INSERT INTO s VALUES (1), (10), (20), (-10), (-20);
--#
-- source: t/explain.test:572
INSERT INTO t VALUES (10), (100), (200), (-100), (-200);
--#
-- source: t/explain.test:577
( ( SELECT * FROM r UNION
             (SELECT * FROM s ORDER BY a LIMIT 1)) UNION
           ( SELECT * FROM s UNION SELECT 2 LIMIT 3)
            ORDER BY 1 LIMIT 3)
         ORDER BY 1;
--#
-- source: t/explain.test:590
EXPLAIN SELECT 1 UNION ALL SELECT 2;
--#
-- source: t/explain.test:593
EXPLAIN (SELECT a FROM r LIMIT 2) ORDER BY 1;
--#
-- source: t/explain.test:595
EXPLAIN ((SELECT a FROM t ORDER BY 1 LIMIT 3) ORDER BY -a LIMIT 2) ORDER BY a;
--#
-- source: t/explain.test:599
(SELECT * FROM r
      UNION SELECT * FROM s);
--#
-- source: t/explain.test:649
DROP TABLE r, s, t;
--#
-- source: t/explain_dml.test:19
CREATE TABLE t2 (c1 int);
--#
-- source: t/explain_dml.test:20
CREATE TABLE t3 LIKE t2;
--#
-- source: t/explain_dml.test:21
INSERT INTO t1 VALUES (1, 'a'), (2, 'b'), (3, 'c');
--#
-- source: t/explain_dml.test:22
INSERT INTO t2 SELECT c1 FROM t1;
--#
-- source: t/explain_dml.test:23
INSERT INTO t3 SELECT c1 FROM t2;
--#
-- source: t/explain_dml.test:26
CREATE VIEW v1 AS SELECT * FROM t1 WHERE c1 > 20;
--#
-- source: t/explain_dml.test:27
CREATE VIEW v2 AS SELECT t1.* FROM t1 JOIN t2 ON t1.c2=t2.c1;
--#
-- source: t/explain_dml.test:30
EXPLAIN
DELETE LOW_PRIORITY QUICK IGNORE
FROM t1 PARTITION (p1)
WHERE c1 > 0
ORDER BY c2
LIMIT 10;
--#
-- source: t/explain_dml.test:38
EXPLAIN
DELETE LOW_PRIORITY QUICK IGNORE t1 , t2
FROM t1, t2, t3
WHERE t1.c1 > 0;
--#
-- source: t/explain_dml.test:44
EXPLAIN
UPDATE LOW_PRIORITY IGNORE t1
SET c1 = 20
WHERE c1 > 100;
--#
-- source: t/explain_dml.test:50
EXPLAIN
UPDATE LOW_PRIORITY IGNORE t1 LEFT JOIN t2 ON t1.c1 = t2.c1
SET t1.c1 = 20
WHERE t1.c1 > 0;
--#
-- source: t/explain_dml.test:56
EXPLAIN UPDATE v1 SET c2=c1;
--#
-- source: t/explain_dml.test:61
EXPLAIN UPDATE v2 SET c2=c1;
--#
-- source: t/explain_dml.test:120
UPDATE LOW_PRIORITY IGNORE t1 LEFT JOIN t2 ON t1.c1 = t2.c1
SET t1.c1 = 20
WHERE t1.c1 > 0;
--#
-- source: t/explain_for_connection_crash.test:43
create table t1 (a int, c int) ;
--#
-- source: t/explain_for_connection_crash.test:44
insert into t1 values (1, 2), (2, 3), (2, 4), (3, 5) ;
--#
-- source: t/explain_for_connection_crash.test:45
create table t2 (a int, c int) ;
--#
-- source: t/explain_for_connection_crash.test:46
insert into t2 values (1, 5), (2, 4), (3, 3), (3,3) ;
--#
-- source: t/explain_for_connection_crash.test:52
CREATE TABLE t1 (a VARCHAR(10), FULLTEXT KEY a (a)) ;
--#
-- source: t/explain_for_connection_crash.test:53
INSERT INTO t1 VALUES (1),(2) ;
--#
-- source: t/explain_for_connection_crash.test:54
CREATE TABLE t2 (b INT) ;
--#
-- source: t/explain_for_connection_crash.test:55
INSERT INTO t2 VALUES (1),(2) ;
--#
-- source: t/explain_for_connection_crash.test:58
DROP TABLE t1,t2 ;
--#
-- source: t/explain_json_hypergraph.test:11
CREATE TABLE t1 ( f1 INT PRIMARY KEY );
--#
-- source: t/explain_json_hypergraph.test:12
INSERT INTO t1 VALUES ( 1 );
--#
-- source: t/explain_json_hypergraph.test:13
INSERT INTO t1 VALUES ( 2 );
--#
-- source: t/explain_json_hypergraph.test:14
INSERT INTO t1 VALUES ( 3 );
--#
-- source: t/explain_json_hypergraph.test:30
create table t1 ( a int, b int, c int, d int, primary key(a,b));
--#
-- source: t/explain_json_hypergraph.test:31
insert into t1 values
(1,1,1,1), (2,2,2,2), (3,3,3,3), (4,4,4,4),
(1,2,5,1), (1,3,1,2), (1,4,2,3),
(2,1,3,4), (2,3,4,5), (2,4,5,1),
(3,1,1,2), (3,2,2,3), (3,4,3,4),
(4,1,4,5), (4,2,5,1), (4,3,1,2);
--#
-- source: t/explain_json_hypergraph.test:47
CREATE TABLE t1 ( i INTEGER, PRIMARY KEY (i) );
--#
-- source: t/explain_json_hypergraph.test:48
CREATE TABLE t2 ( i INTEGER, INDEX i1 (i) );
--#
-- source: t/explain_json_hypergraph.test:49
INSERT INTO t1 VALUES (2), (3), (4), (5), (6), (7), (8), (9);
--#
-- source: t/explain_json_hypergraph.test:50
INSERT INTO t2 VALUES (1), (2), (3), (4), (5), (6), (7), (8);
--#
-- source: t/explain_json_hypergraph.test:61
CREATE TABLE t1 (col_int INT, pk INT) ENGINE=InnoDB STATS_PERSISTENT=0;
--#
-- source: t/explain_json_hypergraph.test:62
INSERT INTO t1 VALUES (-100,1),(1,6);
--#
-- source: t/explain_json_hypergraph.test:64
CREATE TABLE t2 (
col_int_key INT,
col_varchar VARCHAR(100) NOT NULL DEFAULT "DEFAULT",
pk INT NOT NULL,
PRIMARY KEY (pk),
KEY (col_int_key)
) ENGINE=InnoDB STATS_PERSISTENT=0;
--#
-- source: t/explain_json_hypergraph.test:72
INSERT INTO t2
WITH RECURSIVE qn(n) AS
(SELECT 0 UNION ALL SELECT n+1 FROM qn WHERE n<99)
SELECT n, "XXX", n FROM qn;
--#
-- source: t/explain_json_hypergraph.test:88
CREATE TABLE t1 (
pk int NOT NULL AUTO_INCREMENT,
col_varchar varchar(1),
col_varchar_key varchar(1),
PRIMARY KEY (pk),
KEY idx_CC_col_varchar_key (col_varchar_key)
);
--#
-- source: t/explain_json_hypergraph.test:95
INSERT INTO t1 VALUES (1,'n','X'),(2,'Y','8'),(3,'R','l');
--#
-- source: t/explain_json_hypergraph.test:119
CREATE TABLE t0 (i0 INTEGER);
--#
-- source: t/explain_json_hypergraph.test:120
INSERT INTO t0 VALUES (0),(1),(2),(3),(4);
--#
-- source: t/explain_json_hypergraph.test:121
CREATE TABLE t1 (f1 INTEGER, f2 INTEGER, f3 INTEGER,
KEY(f1), KEY(f1,f2), KEY(f3));
--#
-- source: t/explain_json_hypergraph.test:123
INSERT INTO t1
SELECT i0, i0 + 10*i0,
i0 + 10*i0 + 100*i0
FROM t0 AS a0;
--#
-- source: t/explain_json_hypergraph.test:131
INSERT INTO t1 VALUES (NULL, 1, 2);
--#
-- source: t/explain_json_hypergraph.test:132
INSERT INTO t1 VALUES (NULL, 1, 3);
--#
-- source: t/explain_json_hypergraph.test:156
drop table t0, t1;
--#
-- source: t/explain_json_hypergraph.test:159
CREATE TABLE t1 (a INT NOT NULL, b CHAR(3) NOT NULL, PRIMARY KEY (a));
--#
-- source: t/explain_json_hypergraph.test:160
INSERT INTO t1 VALUES (1,'ABC'), (2,'EFG'), (3,'HIJ');
--#
-- source: t/explain_json_hypergraph.test:161
CREATE TABLE t2 (a INT NOT NULL,b CHAR(3) NOT NULL,PRIMARY KEY (a, b));
--#
-- source: t/explain_json_hypergraph.test:162
INSERT INTO t2 VALUES (1,'a'),(1,'b'),(3,'F');
--#
-- source: t/explain_json_hypergraph.test:174
CREATE TABLE t1 (a INTEGER NOT NULL);
--#
-- source: t/explain_json_hypergraph.test:190
CREATE TABLE t (a INT);
--#
-- source: t/explain_json_hypergraph.test:196
SELECT JSON_UNQUOTE(JSON_EXTRACT(@var, '$.query')) AS query;
--#
-- source: t/explain_json_hypergraph.test:207
SELECT * FROM t1 x1 JOIN t1 x2 ON x2.a=
  (SELECT MIN(x3.a) FROM t1 x3 WHERE x1.a=x3.a);
--#
-- source: t/explain_json_hypergraph.test:217
SELECT * FROM t1 x1 JOIN t1 x2 ON x2.a<
  (SELECT MIN(x3.a) FROM t1 x3 WHERE x1.a=x3.a);
--#
-- source: t/explain_json_hypergraph.test:232
CREATE TABLE t1 (a INT PRIMARY KEY, b INT);
--#
-- source: t/explain_json_hypergraph.test:237
SELECT LAST_VALUE((SELECT x1.a FROM t1))
OVER (PARTITION BY b) FROM t1 x1;
--#
-- source: t/explain_json_hypergraph.test:253
CREATE TABLE t (i INT);
--#
-- source: t/explain_json_hypergraph.test:254
INSERT INTO t VALUES (1), (2), (3);
--#
-- source: t/explain_json_hypergraph.test:269
CREATE TABLE t1 (i1 INT PRIMARY KEY, i2 INT);
--#
-- source: t/explain_json_hypergraph.test:270
CREATE TABLE t2 (i3 INT, i4 INT);
--#
-- source: t/explain_json_hypergraph.test:271
INSERT INTO t1 VALUES (1,2), (2,3), (3,4);
--#
-- source: t/explain_json_hypergraph.test:272
INSERT INTO t2 SELECT i2, i1 FROM t1;
--#
-- source: t/explain_json_hypergraph.test:276
SELECT JSON_EXTRACT(@v1, '$.query_type') = 'select';
--#
-- source: t/explain_json_hypergraph.test:286
SELECT JSON_EXTRACT(@v1, '$.query_type') = 'insert';
--#
-- source: t/explain_json_hypergraph.test:296
SELECT JSON_EXTRACT(@v1, '$.query_type') = 'update';
--#
-- source: t/explain_json_hypergraph.test:301
SELECT JSON_EXTRACT(@v1, '$.query_type') = 'replace';
--#
-- source: t/explain_json_hypergraph.test:306
SELECT JSON_EXTRACT(@v1, '$.query_type') = 'delete';
--#
-- source: t/explain_json_hypergraph.test:332
SELECT JSON_CONTAINS_PATH(@v1, 'one', '$.query_type') AS using_hypergraph;
--#
-- source: t/explain_json_hypergraph.test:355
CREATE TABLE t(pk1 INT NOT NULL,
               pk2 INT NOT NULL,
               f1 INT,
               f2 INT,
               PRIMARY KEY (pk1, pk2),
               KEY k(f1));
--#
-- source: t/explain_json_hypergraph.test:362
INSERT INTO t(pk1, pk2, f1) VALUES (1, 1, 1), (1, 2, 2), (1, 3, 3), (1, 4, 4),
  (1, 5, 5), (1, 6, 6), (1, 7, 7), (1, 8, 8), (1, 9, 9), (1, 10, 10);
--#
-- source: t/explain_json_hypergraph.test:364
INSERT INTO t(pk1, pk2, f1) SELECT 2, pk2, f1 FROM t;
--#
-- source: t/explain_json_hypergraph.test:383
CREATE TABLE t (pk INT PRIMARY KEY AUTO_INCREMENT, i INT DEFAULT NULL, INDEX idx(i));
--#
-- source: t/explain_json_hypergraph.test:384
INSERT INTO t(i)
WITH RECURSIVE qn(n) AS
(SELECT 0 UNION ALL SELECT n+1 FROM qn WHERE n<19)
SELECT 19 - n FROM qn;
--#
-- source: t/explain_json_hypergraph.test:388
INSERT INTO t(i) VALUES (NULL);
--#
-- source: t/explain_json_hypergraph.test:407
SELECT JSON_EXTRACT(@v1,
  CONCAT(
    SUBSTRING_INDEX(index_access_type_path, '.',
      CHAR_LENGTH(index_access_type_path)
        -
      CHAR_LENGTH(REPLACE(index_access_type_path, '.', ''))),
    '.lookup_references[0]'))
  = "const"
  AS index_lookup_references_const
FROM (SELECT JSON_UNQUOTE(JSON_SEARCH(@v1, 'one', 'index_lookup')) AS index_access_type_path) AS t;
--#
-- source: t/explain_json_hypergraph.test:423
SELECT JSON_EXTRACT(@v1,
  CONCAT(
    SUBSTRING_INDEX(index_access_type_path, '.',
      CHAR_LENGTH(index_access_type_path)
        -
      CHAR_LENGTH(REPLACE(index_access_type_path, '.', ''))),
    '.lookup_references[0]'))
  = "func"
  AS index_lookup_references_func
FROM (SELECT JSON_UNQUOTE(JSON_SEARCH(@v1, 'one', 'index_lookup')) AS index_access_type_path) AS t;
--#
-- source: t/explain_json_hypergraph.test:441
SELECT JSON_EXTRACT(@v1,
  CONCAT(
    SUBSTRING_INDEX(index_access_type_path, '.',
      CHAR_LENGTH(index_access_type_path)
        -
      CHAR_LENGTH(REPLACE(index_access_type_path, '.', ''))),
    '.lookup_references[0]'))
  IN ("test.t1.pk", "test.t2.pk")
  AS index_lookup_references_column
FROM (SELECT JSON_UNQUOTE(JSON_SEARCH(@v1, 'one', 'index_lookup')) AS index_access_type_path) AS t;
--#
-- source: t/explain_json_hypergraph.test:457
CREATE TABLE t (a VARCHAR(200), b TEXT, FULLTEXT (a,b)) ENGINE = InnoDB charset utf8mb4;
--#
-- source: t/explain_json_hypergraph.test:458
INSERT INTO t VALUES  ('This is a sample text', 'I made up for this test.'),
                      ('We want to show that fulltext', 'search references a constant in the "lookup_condition".'),
                      ('In this test the EXPLAIN output', 'should contain a field called "lookup_references".'),
                      ('"lookup_references" should be an array.', 'That array should contain an element that is "const".'),
                      ('Function MATCH ... AGAINST()','is used to do a fulltext search.'),
                      ('Fulltext search in MySQL', 'are confusing.');
--#
-- source: t/explain_json_hypergraph.test:468
SELECT JSON_EXTRACT(@v1,
  CONCAT(
    SUBSTRING_INDEX(index_access_type_path, '.',
      CHAR_LENGTH(index_access_type_path)
        -
      CHAR_LENGTH(REPLACE(index_access_type_path, '.', ''))),
    '.lookup_references[0]'))
  = "const"
  AS fulltext_search_references_const
FROM (SELECT JSON_UNQUOTE(JSON_SEARCH(@v1, 'one', 'full_text_search')) AS index_access_type_path) AS t;
--#
-- source: t/explain_other.test:205
CREATE TABLE t2 (f2 int);
--#
-- source: t/explain_other.test:213
CREATE VIEW v1 AS SELECT t1.f1 FROM t1 JOIN t1 tt on t1.f1=tt.f1;
--#
-- source: t/explain_other.test:253
(SELECT * FROM t1 LIMIT 1);
--#
-- source: t/explain_other.test:300
ROW(f1,f1) >= ROW('1', (SELECT 1 FROM t1 WHERE f1 > 1234));
--#
-- source: t/explain_other.test:304
CREATE TABLE t3 (pk INT PRIMARY KEY);
--#
-- source: t/explain_other.test:305
INSERT INTO t3 SELECT DISTINCT * FROM t1;
--#
-- source: t/explain_other.test:330
SELECT f2 FROM v2;
--#
-- source: t/explain_other.test:341
UPDATE v2 SET f2=1;
--#
-- source: t/explain_other.test:347
INSERT INTO v2 VALUES(1);
--#
-- source: t/explain_other.test:353
INSERT INTO v2 SELECT 3 FROM t2;
--#
-- source: t/explain_other.test:361
EXPLAIN SELECT f2 FROM v2;
--#
-- source: t/explain_other.test:379
CREATE TABLE h2 (
pk int(11) NOT NULL AUTO_INCREMENT,
PRIMARY KEY (pk)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;
--#
-- source: t/explain_other.test:384
insert into h2 values (1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/explain_other.test:388
CREATE TABLE aa3 (
  col_int_key int(11) DEFAULT NULL,
  KEY col_int_key (col_int_key)
 ) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/explain_other.test:400
DROP TABLE h2, aa3;
--#
-- source: t/explain_other.test:406
CREATE TABLE t1 (
  pk int(11),
  col_int_key int(11) DEFAULT NULL,
  KEY col_int_key (col_int_key)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/explain_other.test:413
INSERT INTO t1 VALUES (6,NULL);
--#
-- source: t/explain_other.test:414
INSERT INTO t1 VALUES (8,-1131610112);
--#
-- source: t/explain_other.test:415
INSERT INTO t1 VALUES (2,-1009057792);
--#
-- source: t/explain_other.test:416
INSERT INTO t1 VALUES (-1220345856,1);
--#
-- source: t/explain_other.test:417
INSERT INTO t1 VALUES (NULL,-185204736);
--#
-- source: t/explain_other.test:427
CREATE TABLE tbl1 (
  login int(11) NOT NULL,
  numb decimal(15,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (login),
  KEY numb (numb)
)  ;
--#
-- source: t/explain_other.test:434
CREATE TABLE tbl2 (
  login int(11) NOT NULL,
  cmd tinyint(4) NOT NULL,
  nump decimal(15,2) NOT NULL DEFAULT '0.00',
  KEY cmd (cmd),
  KEY login (login)
) ;
--#
-- source: t/explain_other.test:442
insert into tbl1 (login) values(1),(2);
--#
-- source: t/explain_other.test:443
insert ignore into tbl2 (login) values(1),(2);
--#
-- source: t/explain_other.test:453
SELECT 
  t1.login AS tlogin, 
  numb - 
  IFNULL((SELECT sum(nump) FROM tbl2 WHERE login=t1.login), 0) -
  IFNULL((SELECT sum(nump) FROM tbl2 WHERE login=t1.login), 0) as sp
FROM tbl1 t1, tbl2 t2 
WHERE t1.login=t2.login 
GROUP BY t1.login 
ORDER BY numb - IFNULL((SELECT sum(nump) FROM tbl2 WHERE login=t1.login), 0)
              - IFNULL((SELECT sum(nump) FROM tbl2 WHERE login=t1.login), 0)
;
--#
-- source: t/explain_other.test:483
create table t2(a binary(10), key(a)) engine=innodb;
--#
-- source: t/explain_other.test:485
insert into t1 values('1'),('2'),('3'),('4');
--#
-- source: t/explain_other.test:486
insert into t2 values('1'),('2'),('s');
--#
-- source: t/explain_other.test:565
insert into t1 values(1),(2);
--#
-- source: t/explain_tree.test:15
CREATE TABLE t1 ( f1 INT );
--#
-- source: t/explain_tree.test:26
CREATE TABLE t2 ( f1 INT );
--#
-- source: t/explain_tree.test:33
CREATE TABLE t2 ( f2 INT );
--#
-- source: t/explain_tree.test:66
CREATE TABLE t1 ( f1 INT, INDEX ( f1 ) );
--#
-- source: t/explain_tree.test:96
CREATE TABLE t2 ( f1 INT PRIMARY KEY );
--#
-- source: t/explain_tree.test:118
CREATE TABLE t3 ( a INT, b INT );
--#
-- source: t/explain_tree.test:120
INSERT INTO t2 VALUES ( 3 );
--#
-- source: t/explain_tree.test:121
INSERT INTO t3 VALUES ( 2, 0 );
--#
-- source: t/explain_tree.test:140
CREATE TABLE t2 (a INT, c INT, KEY(a));
--#
-- source: t/explain_tree.test:142
INSERT INTO t2 VALUES (1, 1), (1, 2), (1, 3), (1, 4), (1, 5),
(2, 1), (2, 2), (2, 3), (2, 4), (2, 5),
(3, 1), (3, 2), (3, 3), (3, 4), (3, 5),
(4, 1), (4, 2), (4, 3), (4, 4), (4, 5);
--#
-- source: t/explain_tree.test:164
CREATE TABLE t1 ( a LONGBLOB, b INT );
--#
-- source: t/explain_tree.test:165
INSERT INTO t1 VALUES ('a', 0);
--#
-- source: t/explain_tree.test:173
CREATE TABLE t1 (a text, b varchar(10));
--#
-- source: t/explain_tree.test:174
INSERT INTO t1 VALUES (repeat('1', 1300),'one'), (repeat('1', 1300),'two');
--#
-- source: t/explain_tree.test:181
CREATE TABLE t1 ( f1 VARCHAR(100) );
--#
-- source: t/explain_tree.test:182
INSERT INTO t1 VALUES ('abc');
--#
-- source: t/explain_tree.test:184
INSERT INTO t1 VALUES ('def');
--#
-- source: t/explain_tree.test:186
INSERT INTO t1 VALUES ('ghi');
--#
-- source: t/explain_tree.test:193
CREATE TABLE t1 (a int PRIMARY KEY);
--#
-- source: t/explain_tree.test:194
INSERT INTO t1 values (1), (2);
--#
-- source: t/explain_tree.test:266
EXPLAIN INSERT INTO t1 VALUES (10);
--#
-- source: t/explain_tree.test:300
CREATE TABLE t4 ( a INTEGER );
--#
-- source: t/explain_tree.test:325
CREATE TABLE t1 (i INTEGER);
--#
-- source: t/explain_tree.test:326
CREATE TABLE t2 (i INTEGER);
--#
-- source: t/explain_tree.test:332
CREATE TABLE t1 (pk INTEGER PRIMARY KEY, i INTEGER);
--#
-- source: t/explain_tree.test:333
CREATE TABLE t2 (pk INTEGER PRIMARY KEY, i INTEGER);
--#
-- source: t/explain_tree.test:334
CREATE TABLE t3 (i INTEGER);
--#
-- source: t/explain_tree.test:335
CREATE TABLE t4 (i INTEGER);
--#
-- source: t/explain_tree.test:336
INSERT INTO t1 VALUES (2, 3);
--#
-- source: t/explain_tree.test:337
INSERT INTO t2 VALUES (4, 5);
--#
-- source: t/explain_tree.test:346
CREATE TABLE t3 (i INTEGER, j INTEGER);
--#
-- source: t/explain_tree.test:355
CREATE TABLE t1 ( a INTEGER, b INTEGER );
--#
-- source: t/explain_tree.test:356
INSERT INTO t1 VALUES (1,1), (2,2), (3,3);
--#
-- source: t/explain_tree.test:366
CREATE TABLE t1 ( a INTEGER NOT NULL, b INTEGER NOT NULL );
--#
-- source: t/explain_tree.test:390
CREATE TABLE t1 ( i INTEGER );
--#
-- source: t/explain_tree.test:391
CREATE TABLE t2 ( i INTEGER );
--#
-- source: t/explain_tree.test:412
INSERT INTO t2 VALUES (1), (2), (3), (4);
--#
-- source: t/explain_tree.test:425
INSERT INTO t1 VALUES (2), (3), (4), (5);
--#
-- source: t/explain_tree.test:444
CREATE TABLE t2 (col_int INTEGER);
--#
-- source: t/explain_tree.test:455
CREATE TABLE t1 (a INTEGER, b INTEGER, PRIMARY KEY ( a ));
--#
-- source: t/explain_tree.test:456
INSERT INTO t1 VALUES (1,3), (2,4), (3,5);
--#
-- source: t/explain_tree.test:502
INSERT INTO t1 VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/explain_tree.test:512
CREATE TABLE t1(a INT, b INT);
--#
-- source: t/explain_tree.test:513
CREATE TABLE t2(a INT, b INT);
--#
-- source: t/explain_tree.test:552
INSERT INTO t1 VALUES (1), (2), (3), (4), (5);
--#
-- source: t/explain_tree.test:589
CREATE TABLE t1 (pk INTEGER NOT NULL, a INTEGER, b INTEGER, KEY (a), KEY (b), PRIMARY KEY (pk));
--#
-- source: t/explain_tree.test:616
CREATE TABLE t1 (a INTEGER, b INTEGER, c INTEGER, d INTEGER, e INTEGER, KEY idx1 (a,b,c,d,e));
--#
-- source: t/explain_tree.test:633
CREATE TABLE t(a VARCHAR(10) COLLATE utf8mb4_0900_bin, KEY (a));
--#
-- source: t/explain_tree.test:634
INSERT INTO t VALUES ('abc'), ('def'), ('ghi');
--#
-- source: t/explain_tree.test:650
CREATE TABLE t(x INTEGER);
--#
-- source: t/explain_tree.test:671
CREATE TABLE t(x INTEGER, y INTEGER);
--#
-- source: t/explain_tree.test:672
INSERT INTO t VALUES (1, 2), (2, 3), (3, 4);
--#
-- source: t/explain_tree.test:754
CREATE TABLE t1(i INT, j INT);
--#
-- source: t/explain_tree.test:755
INSERT INTO t1 VALUES (0,0),(0,1),(0,2),(1,0),(1,1),(1,2),(2,0),(2,1),(2,2);
--#
-- source: t/explain_tree.test:776
CREATE TABLE t(
  x INT,
  y INT DEFAULT (x),
  z VARCHAR(128) DEFAULT (REPEAT('z', 128)), KEY (x));
--#
-- source: t/explain_tree.test:780
INSERT INTO t(x) VALUES (1), (2), (3), (4), (5), (6), (7), (8), (9), (10);
--#
-- source: t/explain_tree.test:781
INSERT INTO t SELECT * FROM t;
--#
-- source: t/explain_tree.test:854
CREATE TABLE t(a INTEGER,b INTEGER);
--#
-- source: t/explain_tree.test:855
INSERT INTO t VALUES(1,2),(2,3);
--#
-- source: t/explain_tree.test:864
SELECT
JSON_EXTRACT(@var, '$**.semijoin_strategy') AS first_match,
JSON_SEARCH(@var, 'one', '%FirstMatch%', NULL, '$**.operation') IS NOT NULL
AS operation_contains_firstmatch;
--#
-- source: t/explain_tree.test:898
SELECT
JSON_EXTRACT(@var, '$**.semijoin_strategy') AS loosescan,
JSON_SEARCH(@var, 'one', '%LooseScan%', NULL, '$**.operation') IS NOT NULL
AS operation_contains_loosescan;
--#
-- source: t/explain_tree.test:910
SELECT
JSON_EXTRACT(@var, '$**.semijoin_strategy') AS first_match_with_loosescan,
JSON_SEARCH(@var, 'one', '%LooseScan%', NULL, '$**.operation') IS NOT NULL
AS operation_contains_loosescan;
--#
-- source: t/explain_tree.test:922
SELECT
JSON_EXTRACT(@var, '$**.semijoin_strategy') AS weedout,
JSON_SEARCH(@var, 'one', '%weedout%', NULL, '$**.operation') IS NOT NULL
AS operation_contains_weedout;
--#
-- source: t/explain_tree.test:934
SELECT
JSON_CONTAINS_PATH(@var, 'one', '$**.deduplication') AS materialization,
JSON_SEARCH(@var, 'one', '%Materialize with deduplication%', NULL,
            '$**.operation') IS NOT NULL AS operation_contains_materialzation;
--#
-- source: t/explain_tree_hypergraph.test:11
CREATE TABLE num (n INT);
--#
-- source: t/explain_tree_hypergraph.test:12
INSERT INTO num VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/explain_tree_hypergraph.test:15
INSERT INTO t1 SELECT n,n FROM num;
--#
-- source: t/explain_tree_hypergraph.test:58
DROP TABLE num,t1;
--#
-- source: t/explain_tree_hypergraph.test:65
CREATE TABLE num10 (n INT);
--#
-- source: t/explain_tree_hypergraph.test:66
INSERT INTO num10 VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/explain_tree_hypergraph.test:68
CREATE TABLE t1(
  a INT,
  b INT,
  c INT,
  d INT,
  e INT,
  f INT,
  g INT,
  h INT,
  KEY(d)
);
--#
-- source: t/explain_tree_hypergraph.test:80
INSERT INTO t1
  SELECT n%17, n% 19, n, n, n, n, n, n
  FROM (SELECT d1.n+d2.n*10+d3.n*100 n FROM num10 d1, num10 d2, num10 d3) num1000;
--#
-- source: t/explain_tree_hypergraph.test:133
DROP TABLE num10,t1;
--#
-- source: t/explain_tree_hypergraph.test:194
CREATE TABLE t(x INT, y INT);
--#
-- source: t/explain_tree_hypergraph.test:209
CREATE TABLE t(x INT, y INT, z INT, KEY(x));
--#
-- source: t/explain_tree_hypergraph.test:210
INSERT INTO t WITH RECURSIVE qn(n) AS
(SELECT 0 UNION ALL SELECT n+1 FROM qn WHERE n<99)
SELECT n, NULL, NULL FROM qn;
--#
-- source: t/explain_tree_hypergraph.test:229
INSERT INTO t
WITH RECURSIVE qn(n) AS
(SELECT 0 UNION ALL SELECT n+1 FROM qn WHERE n<19)
SELECT n,n+1 FROM qn;
--#
-- source: t/explain_tree_hypergraph.test:259
(SELECT  t1.b FROM t AS t1) LIMIT 1;
--#
-- source: t/explain_tree_hypergraph.test:269
(SELECT   t1.a FROM t AS t1 JOIN t AS t2 ON t1.a=t2.b);
--#
-- source: t/external_table.test:40
CREATE TEMPORARY EXTERNAL TABLE t1 (id INT);
--#
-- source: t/external_table.test:43
CREATE TABLE t_src (id INT, name VARCHAR(50));
--#
-- source: t/external_table.test:46
DROP TABLE t_src;
--#
-- source: t/external_table.test:78
SELECT @@session.external_table_storage_engine, @@session.external_table_secondary_storage_engine;
--#
-- source: t/external_table.test:86
SELECT @@session.external_table_secondary_storage_engine;
--#
-- source: t/external_table.test:97
SELECT @@global.external_table_storage_engine, @@global.external_table_secondary_storage_engine;
--#
-- source: t/external_table.test:100
SELECT @@global.external_table_storage_engine, @@session.external_table_storage_engine, 
       @@global.external_table_secondary_storage_engine, @@session.external_table_secondary_storage_engine;
--#
-- source: t/filesort.test:7
CREATE TABLE t1(
  c VARCHAR(10) CHARACTER SET utf8mb3 DEFAULT NULL
);
--#
-- source: t/filesort.test:10
CREATE TABLE t2(
  c1 VARCHAR(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  c2 VARCHAR(10) CHARACTER SET utf8mb3 DEFAULT NULL
);
--#
-- source: t/filesort.test:15
INSERT INTO t1 VALUES('x');
--#
-- source: t/filesort.test:16
INSERT INTO t2 VALUES('g','if'), ('not','ojgygqcgqi');
--#
-- source: t/filesort.test:18
SELECT * FROM t2 WHERE (c2) <> (SELECT MAX(c) FROM t1 GROUP BY c1);
--#
-- source: t/filesort.test:28
CREATE TABLE t1 (
  f1 varchar(255),
  f2 varchar(255)
);
--#
-- source: t/filesort.test:33
INSERT INTO t1 VALUES (NULL,'A');
--#
-- source: t/filesort.test:34
INSERT INTO t1 VALUES ('A',NULL);
--#
-- source: t/filesort.test:36
SELECT * FROM t1 AS alias1 JOIN t1 AS alias2 ON alias1.f1=alias2.f2 ORDER BY alias2.f1 LIMIT 50;
--#
-- source: t/filesort.test:46
CREATE TABLE t1 (
  f1 INTEGER,
  f2 LONGBLOB
);
--#
-- source: t/filesort.test:51
INSERT INTO t1 VALUES ( 2, REPEAT('-', 1048576) );
--#
-- source: t/filesort.test:52
INSERT INTO t1 VALUES ( 1, REPEAT('x', 1048576) );
--#
-- source: t/filesort.test:55
SELECT * FROM t1 ORDER BY f1;
--#
-- source: t/filesort.test:65
INSERT INTO t1 VALUES (''), (NULL), (''), (NULL);
--#
-- source: t/filesort.test:66
SELECT CONCAT(f1, '') AS dummy FROM t1 ORDER BY dummy;
--#
-- source: t/filesort.test:74
INSERT INTO t1 VALUES (0), (1), (101);
--#
-- source: t/filesort.test:75
SELECT * FROM t1 ORDER BY UNIX_TIMESTAMP(f1);
--#
-- source: t/filesort.test:83
CREATE TABLE t1
  (
     id            INT PRIMARY KEY,
     char_field    CHAR(10)
  );
--#
-- source: t/filesort.test:88
INSERT INTO t1 VALUES (580801, '580801');
--#
-- source: t/filesort.test:89
INSERT INTO t1 VALUES (580901, '580901');
--#
-- source: t/filesort.test:90
INSERT INTO t1 VALUES (581001, '581001');
--#
-- source: t/filesort.test:91
INSERT INTO t1 VALUES (581101, '581101');
--#
-- source: t/filesort.test:108
CREATE TABLE t1 (pk INTEGER, f2 INTEGER, PRIMARY KEY (pk));
--#
-- source: t/filesort.test:109
CREATE TABLE t2 (pk INTEGER, f2 INTEGER, PRIMARY KEY (pk));
--#
-- source: t/filesort.test:140
SELECT 1 AS a FROM t1 LEFT JOIN t2 ON FALSE GROUP BY a;
--#
-- source: t/filesort.test:147
CREATE TABLE t1 (
  a LONGBLOB,
  b INTEGER,
  c INTEGER
);
--#
-- source: t/filesort.test:153
INSERT INTO t1 VALUES (NULL,1,3);
--#
-- source: t/filesort.test:154
INSERT INTO t1 VALUES (NULL,1,NULL);
--#
-- source: t/filesort.test:160
SELECT *
FROM t1
LEFT JOIN (
  t1 AS t2 JOIN t1 AS t3 ON t2.c = t3.b
  JOIN ( SELECT DISTINCT b FROM t1 ) AS d1
) ON TRUE
ORDER BY t1.c;
--#
-- source: t/filesort.test:175
INSERT INTO t1 VALUES ('8');
--#
-- source: t/filesort.test:176
SELECT 'a' AS f1 FROM t1 WHERE a='8' GROUP BY f1 ORDER BY CONCAT(f1);
--#
-- source: t/filesort.test:183
CREATE TABLE t(a DECIMAL(55,19) NOT NULL);
--#
-- source: t/filesort.test:184
INSERT INTO t VALUES(0),(1),(2),(3),(4),(5);
--#
-- source: t/filesort.test:186
SELECT
(
  SELECT 1 FROM t
  ORDER BY ST_HAUSDORFFDISTANCE(a, ST_ASTEXT(1,'axis-order=lat-long')), a
  LIMIT 1
);
--#
-- source: t/filesort.test:198
CREATE TABLE t1 ( a INTEGER, b TEXT );
--#
-- source: t/filesort.test:199
INSERT INTO t1 VALUES (1, REPEAT('x', 40001));
--#
-- source: t/filesort.test:200
INSERT INTO t1 VALUES (2, REPEAT('x', 40002));
--#
-- source: t/filesort.test:201
INSERT INTO t1 VALUES (3, REPEAT('x', 40003));
--#
-- source: t/filesort.test:202
INSERT INTO t1 VALUES (4, REPEAT('x', 40005));
--#
-- source: t/filesort.test:203
INSERT INTO t1 VALUES (5, REPEAT('x', 40008));
--#
-- source: t/filesort.test:204
INSERT INTO t1 VALUES (6, REPEAT('x', 40013));
--#
-- source: t/filesort.test:210
SELECT a, LENGTH(b) FROM t1 ORDER BY a DESC;
--#
-- source: t/filesort.test:224
CREATE TABLE t2 (
  pk INT PRIMARY KEY,
  vc VARCHAR(1) NOT NULL,
  gc INT GENERATED ALWAYS AS (1));
--#
-- source: t/filesort.test:235
SELECT gc FROM t2;
--#
-- source: t/filesort.test:238
SELECT 1
FROM t1,
     t2 RIGHT OUTER JOIN t1 AS t3 ON t2.pk = t3.i
WHERE (SELECT 1 FROM t1 WHERE t2.vc = 'x')
ORDER BY t2.vc;
--#
-- source: t/filesort_debug.test:13
CREATE TABLE t1(f0 int auto_increment primary key, f1 int, f2 varchar(200));
--#
-- source: t/filesort_debug.test:14
INSERT INTO t1(f1, f2) VALUES 
(0,"0"),(1,"1"),(2,"2"),(3,"3"),(4,"4"),(5,"5"),
(6,"6"),(7,"7"),(8,"8"),(9,"9"),(10,"10");
--#
-- source: t/filesort_debug.test:21
SELECT * FROM t1 ORDER BY f1 ASC, f0 LIMIT 1;
--#
-- source: t/filesort_debug.test:30
CREATE TABLE t1(f0 int auto_increment primary key, f1 int);
--#
-- source: t/filesort_debug.test:31
INSERT INTO t1(f1) VALUES (0),(1),(2),(3),(4),(5);
--#
-- source: t/filesort_debug.test:36
SELECT * FROM t1 ORDER BY f1 ASC, f0;
--#
-- source: t/filesort_debug.test:85
CREATE TABLE t1 (
  c1 BLOB,
  c2 TEXT,
  c3 TEXT,
  c4 TEXT,
  c5 TEXT,
  c6 TEXT,
  c7 TEXT,
  c8 BLOB,
  c9 TEXT,
  c19 TEXT,
  pk INT,
  c20 TEXT,
  c21 BLOB,
  c22 TEXT,
  c23 TEXT,
  c24 TEXT,
  c25 TEXT,
  c26 BLOB,
  c27 TEXT,
  c28 TEXT,
  primary key (pk)
) ENGINE=InnoDB
;
--#
-- source: t/filesort_debug.test:110
INSERT INTO t1 VALUES (REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), 1, REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096));
--#
-- source: t/filesort_debug.test:115
INSERT INTO t1 VALUES (REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), 2, REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096));
--#
-- source: t/filesort_debug.test:120
INSERT INTO t1 VALUES (REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), 3, REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096));
--#
-- source: t/filesort_debug.test:131
DELETE IGNORE FROM t1 ORDER BY c26,c7,c23,c4,c25,c5,c20,
c19,c21,c8,c1,c27,c28,c3,c9,c22,c24,c6,c2,pk LIMIT 2;
--#
-- source: t/filesort_debug.test:136
DELETE FROM t1 ORDER BY c26,c7,c23,c4,c25,c5,c20,
c19,c21,c8,c1,c27,c28,c3,c9,c22,c24,c6,c2,pk LIMIT 2;
--#
-- source: t/filesort_debug.test:148
CREATE TABLE g(b INT NOT NULL, UNIQUE(b)) ENGINE=INNODB;
--#
-- source: t/filesort_debug.test:149
CREATE TABLE t(a int, c int) ENGINE=INNODB;
--#
-- source: t/filesort_debug.test:150
INSERT INTO t VALUES(1,1);
--#
-- source: t/filesort_debug.test:152
SELECT 1
FROM t
GROUP BY a
HAVING (SELECT a
      FROM g
      GROUP BY b, a);
--#
-- source: t/filesort_debug.test:159
DROP TABLE t, g;
--#
-- source: t/filesort_debug.test:168
CREATE TABLE t1(a_t1 INT, c INT, d INT) ENGINE=INNODB;
--#
-- source: t/filesort_debug.test:169
CREATE TABLE t2(a_t2 INT NOT NULL, UNIQUE KEY (a_t2)) ENGINE=INNODB;
--#
-- source: t/filesort_debug.test:171
SELECT (SELECT 1 FROM t2 GROUP BY d, a_t2 HAVING c) FROM t1 GROUP BY (1=2);
--#
-- source: t/filesort_debug.test:179
CREATE TABLE t1(a DATE);
--#
-- source: t/filesort_debug.test:180
INSERT INTO t1 VALUES('1000-01-01'), ('2017-10-31');
--#
-- source: t/filesort_debug.test:182
SELECT HEX(WEIGHT_STRING(a)) FROM t1;
--#
-- source: t/filesort_debug.test:185
SELECT HEX(WEIGHT_STRING(a COLLATE utf8mb4_0900_ai_ci, 3, 3, 0xC0)) FROM t1;
--#
-- source: t/filesort_debug.test:188
SELECT HEX(WEIGHT_STRING(a COLLATE utf8mb4_0900_ai_ci, 4, 3, 0xC0)) FROM t1;
--#
-- source: t/filesort_debug.test:196
SELECT 1 FROM t1 ORDER BY @x:=makedate(a,a);
--#
-- source: t/filesort_debug.test:199
CREATE TABLE t1 AS SELECT 1 AS a WHERE false;
--#
-- source: t/filesort_debug.test:200
CREATE TABLE t2 AS SELECT @x:=makedate(a,a) FROM t1;
--#
-- source: t/filesort_debug.test:203
CREATE TABLE t2 AS SELECT @a:=@b:=@x:=makedate(a,a) FROM t1;
--#
-- source: t/filesort_json.test:6
CREATE TABLE `F` (
  `col_int_key` int(11) DEFAULT NULL,
  `col_date_key` date DEFAULT NULL,
  `pk` int(11) NOT NULL AUTO_INCREMENT,
  `col_varchar_10_utf8` varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_int` int(11) DEFAULT NULL,
  `col_varchar_255_latin1` varchar(255) DEFAULT NULL,
  `col_varchar_255_latin1_key` varchar(255) DEFAULT NULL,
  `col_datetime` datetime DEFAULT NULL,
  `col_varchar_255_utf8_key` varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  PRIMARY KEY (`pk`),
  KEY `col_int_key` (`col_int_key`),
  KEY `col_date_key` (`col_date_key`),
  KEY `col_varchar_255_latin1_key` (`col_varchar_255_latin1_key`),
  KEY `col_varchar_255_utf8_key` (`col_varchar_255_utf8_key`)
);
--#
-- source: t/filesort_json.test:24
INSERT INTO `F` (`col_int_key`, `col_date_key`, `pk`, `col_varchar_10_utf8`, `col_int`, `col_varchar_255_latin1`, `col_varchar_255_latin1_key`, `col_datetime`, `col_varchar_255_utf8_key`)
VALUES (-249954304,'2004-03-26',1,'y',-26214400,'s','s','2007-01-07 07:51:07','jyzcdrxgpqcseravocjjhqvpxnvxqvapilzrfmaafmpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlm'),
(-1537146880,'0000-00-00',2,'yzcdrxgpqc',985006080,'got','zcdrxgpqcseravocjjhqvpxnvxqvapilzrfmaafmpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlr','0000-00-00 00:00:00','rxgpqcseravocjjhqvpxnvxqvapilzrfmaafmpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralr'),
(1037959168,'2000-01-01',3,'xgpqcserav',1894580224,'gpqcseravocjjhqvpxnvxqvapilzrfmaafmpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgo','UHHMT','2007-06-17 00:00:00','UGRDE'),
(8,'2000-07-08',4,'pqcseravoc',5,'she','qcseravocjjhqvpxnvxqvapilzrfmaafmpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogn','2009-04-02 00:00:00','now'),
(7,'2002-07-05',5,'CDFDD',404684800,'o','TOSPB','0000-00-00 00:00:00','to'),
(3,'2001-01-16',6,'q',7,'all','q','0000-00-00 00:00:00','get'),
(-92864512,'2006-07-13',7,'i',-2058813440,'in','not','0000-00-00 00:00:00','going'),
(1,'0000-00-00',8,'KDKWB',-1295253504,'in','AOVOK','0000-00-00 00:00:00','v'),
(9,'2005-06-04',9,'jhqvpxnvxq',-72286208,'and','tell','2000-09-28 02:36:56','are'),
(7,'2004-08-28',10,'u',265486336,'EQGOJ','j','2005-06-03 14:30:51','i'),
(-1898643456,'0000-00-00',11,'do',1971322880,'vpxnvxqvapilzrfmaafmpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejl','CCACG','2002-11-01 01:04:05','on'),
(-1296105472,'2009-01-26',12,'xnvxqvapil',-1863647232,'NTIIH','EUHAD','0000-00-00 00:00:00','BLJRH'),
(1447362560,'2000-05-09',13,'a',160235520,'nvxqvapilzrfmaafmpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluaz','see','2000-06-08 05:49:25','right'),
(2,'0000-00-00',14,'up',8,'XJJSQ','ETQLI','2002-12-20 00:00:00','LDSDF'),
(-1044905984,'2003-02-24',15,'apilzrfmaa',3,'not','w','2009-06-19 07:08:18','ilzrfmaafmpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmh'),
(1186594816,'2004-03-17',16,'VICVZ',4,'zrfmaafmpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxr','back','0000-00-00 00:00:00','NARLK'),
(-1870397440,'2004-03-16',17,'w',3,'RBXRV','go','2009-11-11 00:00:00','it'),
(-956760064,'2001-09-20',18,'HERHT',1135017984,'like','KIEKD','2008-09-19 10:38:16','mpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokus'),
(629080064,'2003-01-02',19,'h',9,'OEPHU','RVQGK','2008-05-22 00:38:28','some'),
(-2127626240,'0000-00-00',20,'qxyqlwlcsj',7,'y','j','0000-00-00 00:00:00','xyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvny'),
(2068381696,'0000-00-00',21,'qlwlcsjqsl',1678180352,'you''re','can','2000-06-23 00:00:00','something'),
(7,'2002-04-11',22,'UJWYO',4,'wlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmw','YNLBL','0000-00-00 00:00:00','csjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcp'),
(982319104,'0000-00-00',23,'VABLP',7,'s','QTSDS','0000-00-00 00:00:00','is'),
(-1500381184,'0000-00-00',24,'I''m',0,'qslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxht','m','2004-08-20 00:00:00','z'),
(-1040908288,'2001-12-09',25,'slcqeitway',6,'n','what','0000-00-00 00:00:00','MQQCN'),
(1,'0000-00-00',26,'SKDGV',58785792,'cqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovz','JPGWD','2004-01-03 14:04:39','right'),
(4,'2003-04-14',27,'qeitwaymbl',770703360,'eitwaymblfvnmnzxjwesqgczkydqadbimgufj','itwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslv','2003-02-17 00:00:00','b'),
(9,'2009-02-14',28,'NVRWC',5,'waymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzw','t','2005-11-10 00:00:00','on'),
(1,'2009-02-12',29,'at',-795213824,'y','HFSIZ','2006-10-05 00:00:00','at'),
(99090432,'2006-10-04',30,'KFUSS',86376448,'u','QCPRY','0000-00-00 00:00:00','XCWYN'),
(747044864,'2001-12-09',31,'TYCGQ',1314783232,'blfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaurs','d','2005-07-21 00:00:00','at'),
(278396928,'2003-04-22',32,'r',-533200896,'h','fvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursra','2009-02-25 00:00:00','it'),
(6,'2009-10-13',33,'nmnzxjwesq',1870397440,'x','mnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwq','0000-00-00 00:00:00','up'),
(2,'0000-00-00',34,'nzxjwesqgc',-166920192,'zxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwqyr','xjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqt','2001-11-27 06:07:47','FMILB'),
(-1851588608,'2002-07-16',35,'wesqgczkyd',-1594556416,'ok','j','2006-04-15 14:15:55','p'),
(7,'2007-05-16',36,'p',0,'OMDMD','sqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwqyrydjaw','2007-08-28 05:26:38','go'),
(9,'2006-09-25',37,'you''re',-538116096,'don''t','ZPLLG','0000-00-00 00:00:00','no'),
(7,'0000-00-00',38,'gczkydqadb',4,'czkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwqyrydjawfmh','YNDJJ','0000-00-00 00:00:00','ydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqae'),
(2,'0000-00-00',39,'his',4,'on','g','2009-09-13 10:47:14','can'),
(3,'0000-00-00',40,'l',-1166999552,'KKHLO','dqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwqyrydjawfmhsaia','2001-02-14 00:00:00','when'),
(7,'2009-03-28',41,'back',1,'SJECM','CXIJP','0000-00-00 00:00:00','s'),
(-1837760512,'2009-05-14',42,'IVYEU',1126105088,'VFSQX','out','0000-00-00 00:00:00','WVXHO'),
(9,'2000-10-02',43,'CGMKV',-966197248,'LGKUP','bimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwqyrydjawfmhsaiaoetp','2005-01-25 00:00:00','SYFWG'),
(993918976,'2008-11-05',44,'not',4,'we','DDDJN','0000-00-00 00:00:00','ABSRU'),
(-1699545088,'2008-12-01',45,'his',0,'ufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwqyrydjawfmhsaiaoetpunck','was','2006-06-16 06:50:41','her'),
(-1450442752,'2009-12-13',46,'DAUGN',3,'j','p','2009-08-13 00:00:00','c'),
(-460259328,'0000-00-00',47,'LQPHD',6,'jtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwqyrydjawfmhsaiaoetpunckia','was','0000-00-00 00:00:00','LFEJT'),
(6,'2002-12-07',48,'LCMWA',0,'tuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwqyrydjawfmhsaiaoetpunckiav','RFKCT','0000-00-00 00:00:00','GRVPY'),
(1884160000,'0000-00-00',49,'JUTUT',-1671495680,'g','xjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwqyrydjawfmhsaiaoetpunckiavne','0000-00-00 00:00:00','x'),
(1,'0000-00-00',50,'q',1,'BEFTQ','but','2007-08-19 00:00:00','what');
--#
-- source: t/filesort_json.test:83
CREATE TABLE `H` (
  `col_date_key` date DEFAULT NULL,
  `col_int` int(11) DEFAULT NULL,
  `col_int_key` int(11) DEFAULT NULL,
  `col_varchar_255_latin1` varchar(255) DEFAULT NULL,
  `col_varchar_255_utf8_key` varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_varchar_10_utf8` varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  `pk` int(11) NOT NULL AUTO_INCREMENT,
  `col_datetime` datetime DEFAULT NULL,
  `col_varchar_255_latin1_key` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`pk`),
  KEY `col_date_key` (`col_date_key`),
  KEY `col_int_key` (`col_int_key`),
  KEY `col_varchar_255_utf8_key` (`col_varchar_255_utf8_key`),
  KEY `col_varchar_255_latin1_key` (`col_varchar_255_latin1_key`)
);
--#
-- source: t/filesort_json.test:228
DROP TABLE F, H;
--#
-- source: t/filesort_json.test:232
CREATE TABLE t1 (
  pk INTEGER,
  j JSON
);
--#
-- source: t/filesort_merge.test:4
CREATE TABLE t1 (
  id int NOT NULL auto_increment PRIMARY KEY,
  b int NOT NULL,
  c datetime NOT NULL,
  INDEX idx_b(b),
  INDEX idx_c(c)
) ENGINE=InnoDB;
--#
-- source: t/filesort_merge.test:12
CREATE TABLE t2 (
  b int NOT NULL auto_increment PRIMARY KEY,
  c datetime NOT NULL
) ENGINE= InnoDB;
--#
-- source: t/filesort_merge.test:17
INSERT INTO t2(c) VALUES ('2007-01-01');
--#
-- source: t/filesort_merge.test:18
INSERT INTO t2(c) SELECT c FROM t2;
--#
-- source: t/filesort_merge.test:29
INSERT INTO t1(b,c) SELECT b,c FROM t2;
--#
-- source: t/filesort_merge.test:30
UPDATE t2 SET c='2007-01-02';
--#
-- source: t/filesort_merge.test:32
UPDATE t2 SET c='2007-01-03';
--#
-- source: t/filesort_merge.test:47
EXPLAIN
SELECT COUNT(*) FROM t1 FORCE INDEX(idx_b, idx_c)
  WHERE (c >= '2007-01-02' AND c <= '2007-01-03') OR b >= 1;
--#
-- source: t/filesort_merge.test:50
SELECT COUNT(*) FROM t1 FORCE INDEX(idx_b, idx_c)
  WHERE (c >= '2007-01-02' AND c <= '2007-01-03') OR b >= 1;
--#
-- source: t/filesort_merge.test:63
CREATE TABLE t1 (topic BIGINT NOT NULL DEFAULT 0);
--#
-- source: t/filesort_merge.test:76
SELECT * from t1 WHERE topic IN
(SELECT topic FROM t1 GROUP BY topic HAVING topic < 2000)
LIMIT 2
;
--#
-- source: t/filesort_pack.test:1
CREATE TABLE t1 (
 id int(10) unsigned NOT NULL auto_increment,
 k int(10) unsigned NOT NULL default '0',
 c char(120) NOT NULL default '',
 pad char(60) NOT NULL default '',
 PRIMARY KEY (id),
 KEY k (k)
) charset latin1 engine=innodb;
--#
-- source: t/filesort_pack.test:29
SELECT c FROM t1 WHERE id between 2 and 1002 ORDER BY c;
--#
-- source: t/filter_single_col_idx_big.test:8
create table t10 (pk int primary key, i int);
--#
-- source: t/filter_single_col_idx_big.test:9
insert into t10 values (1,1);
--#
-- source: t/filter_single_col_idx_big.test:10
insert into t10 select pk+1, i from t10;
--#
-- source: t/filter_single_col_idx_big.test:11
insert into t10 select pk+2, i from t10;
--#
-- source: t/filter_single_col_idx_big.test:12
insert into t10 select pk+4, i from t10;
--#
-- source: t/filter_single_col_idx_big.test:13
insert into t10 select pk+8, i from t10 limit 2;
--#
-- source: t/filter_single_col_idx_big.test:16
create table t19 (pk int primary key, i int);
--#
-- source: t/filter_single_col_idx_big.test:17
insert into t19 values (1,1);
--#
-- source: t/filter_single_col_idx_big.test:18
insert into t19 select pk+1, i from t19;
--#
-- source: t/filter_single_col_idx_big.test:19
insert into t19 select pk+2, i from t19;
--#
-- source: t/filter_single_col_idx_big.test:20
insert into t19 select pk+4, i from t19;
--#
-- source: t/filter_single_col_idx_big.test:21
insert into t19 select pk+8, i from t19;
--#
-- source: t/filter_single_col_idx_big.test:22
insert into t19 select pk+16, i from t19 limit 3;
--#
-- source: t/filter_single_col_idx_big.test:25
create table t25 (pk int primary key, i int);
--#
-- source: t/filter_single_col_idx_big.test:26
insert into t25 values (1,1);
--#
-- source: t/filter_single_col_idx_big.test:27
insert into t25 select pk+1, i from t25;
--#
-- source: t/filter_single_col_idx_big.test:28
insert into t25 select pk+2, i from t25;
--#
-- source: t/filter_single_col_idx_big.test:29
insert into t25 select pk+4, i from t25;
--#
-- source: t/filter_single_col_idx_big.test:30
insert into t25 select pk+8, i from t25;
--#
-- source: t/filter_single_col_idx_big.test:31
insert into t25 select pk+16, i from t25 limit 9;
--#
-- source: t/filter_single_col_idx_big.test:41
EXPLAIN SELECT * FROM (
SELECT t10_1.*
FROM t10 AS t10_1,
     t10 AS t10_2,
     t10 AS t10_3,
     t10 AS t10_4,
     t10 AS t10_5,
     t10 AS t10_6,
     t25 AS t25_1, 
     t25 AS t25_2,
     t19
) AS d;
--#
-- source: t/filter_single_col_idx_big.test:56
DROP TABLE t10;
--#
-- source: t/filter_single_col_idx_big.test:57
DROP TABLE t19;
--#
-- source: t/filter_single_col_idx_big.test:58
DROP TABLE t25;
--#
-- source: t/filter_single_col_idx_big_myisam.test:4
CREATE TABLE t1(
  col1_idx INT DEFAULT NULL,
  col2_idx INT DEFAULT NULL,
  col3 INT DEFAULT NULL,
  col4 INT NOT NULL,
  vc VARCHAR(20),
  vc_ft VARCHAR(20),
  KEY(col1_idx),
  KEY(col2_idx),
  FULLTEXT(vc_ft)
);
--#
-- source: t/filter_single_col_idx_big_myisam.test:16
CREATE TABLE t2(
  col1_idx INT DEFAULT NULL,
  col2_idx INT DEFAULT NULL,
  col3 INT DEFAULT NULL,
  KEY(col1_idx),
  KEY(col2_idx)
);
--#
-- source: t/filter_single_col_idx_big_myisam.test:24
insert into t1 values (1,1,1,1,'america', 'america'),(2,2,2,2,'england','england');
--#
-- source: t/filter_single_col_idx_big_myisam.test:35
insert into t1 select col1_idx, col2_idx, col3, col4, 'america', 'america' from t1;
--#
-- source: t/filter_single_col_idx_big_myisam.test:36
insert into t1 select col1_idx, col2_idx, col3, col4, 'england america', 'england america' from t1;
--#
-- source: t/filter_single_col_idx_big_myisam.test:37
insert ignore into t1 select col1_idx, col2_idx, col3, col4, 'germany england america', 'germany england america' from t1;
--#
-- source: t/filter_single_col_idx_big_myisam.test:39
insert into t1 select col1_idx, col2_idx, col3, col4, 'norway sweden', 'norway sweden' from t1 limit 5;
--#
-- source: t/filter_single_col_idx_big_myisam.test:41
insert into t2 select col1_idx,col2_idx,col3 from t1;
--#
-- source: t/filter_single_col_idx_small.test:6
CREATE TABLE t1(
  col1_pk INTEGER PRIMARY KEY,
  col2 INTEGER
);
--#
-- source: t/filter_single_col_idx_small.test:11
INSERT INTO t1 VALUES (0,0),(1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7);
--#
-- source: t/filter_single_col_idx_small.test:21
EXPLAIN SELECT * FROM t1 WHERE col2 = 2;
--#
-- source: t/filter_single_col_idx_small.test:25
EXPLAIN SELECT * FROM t1 WHERE col2 <> 2;
--#
-- source: t/filter_single_col_idx_small.test:29
EXPLAIN SELECT * FROM t1 WHERE col2 BETWEEN 2 AND 4;
--#
-- source: t/filter_single_col_idx_small.test:33
EXPLAIN SELECT * FROM t1 WHERE col2 NOT BETWEEN 2 AND 4;
--#
-- source: t/filter_single_col_idx_small.test:37
INSERT INTO t1 VALUES (0,0),(1,1);
--#
-- source: t/filter_single_col_idx_small.test:47
EXPLAIN SELECT * FROM t1 WHERE col2 > 1;
--#
-- source: t/filter_single_col_idx_small.test:56
CREATE TABLE t1(
  day_of_week enum('0','1','2','3','4','5','6'),
  bit1 bit(1),
  bit3 bit(3)
);
--#
-- source: t/filter_single_col_idx_small.test:62
INSERT INTO t1 VALUES (1+RAND()*7, RAND()*2, RAND()*8),
                      (1+RAND()*7, RAND()*2, RAND()*8);
--#
-- source: t/filter_single_col_idx_small.test:74
EXPLAIN SELECT * FROM t1 WHERE bit1 =  b'1';
--#
-- source: t/filter_single_col_idx_small.test:75
EXPLAIN SELECT * FROM t1 WHERE bit1 <=>b'1';
--#
-- source: t/filter_single_col_idx_small.test:76
EXPLAIN SELECT * FROM t1 WHERE bit1 >  b'0';
--#
-- source: t/filter_single_col_idx_small.test:77
EXPLAIN SELECT * FROM t1 WHERE bit1 >= b'0';
--#
-- source: t/filter_single_col_idx_small.test:78
EXPLAIN SELECT * FROM t1 WHERE bit1 <  b'0';
--#
-- source: t/filter_single_col_idx_small.test:79
EXPLAIN SELECT * FROM t1 WHERE bit1 <= b'0';
--#
-- source: t/filter_single_col_idx_small.test:80
EXPLAIN SELECT * FROM t1 WHERE bit3 =  b'1';
--#
-- source: t/filter_single_col_idx_small.test:81
EXPLAIN SELECT * FROM t1 WHERE day_of_week;
--#
-- source: t/filter_single_col_idx_small.test:82
EXPLAIN SELECT * FROM t1 WHERE day_of_week =  1;
--#
-- source: t/filter_single_col_idx_small.test:83
EXPLAIN SELECT * FROM t1 WHERE day_of_week IN (1);
--#
-- source: t/filter_single_col_idx_small.test:84
EXPLAIN SELECT * FROM t1 WHERE day_of_week IN (1,2);
--#
-- source: t/filter_single_col_idx_small.test:85
EXPLAIN SELECT * FROM t1 WHERE day_of_week LIKE 'foo';
--#
-- source: t/filter_single_col_idx_small.test:86
EXPLAIN SELECT * FROM t1 WHERE NOT day_of_week = 1;
--#
-- source: t/filter_single_col_idx_small_myisam.test:6
CREATE TABLE t1(
  col1_idx INT DEFAULT NULL,
  col2_idx INT DEFAULT NULL,
  col3 INT DEFAULT NULL,
  col4 INT NOT NULL,
  vc VARCHAR(20),
  vc_ft VARCHAR(20),
  KEY(col1_idx),
  KEY(col2_idx),
  FULLTEXT(vc_ft)
) ENGINE=myisam;
--#
-- source: t/filter_single_col_idx_small_myisam.test:18
CREATE TABLE t2(
  col1_idx INT DEFAULT NULL,
  col2_idx INT DEFAULT NULL,
  col3 INT DEFAULT NULL,
  KEY(col1_idx),
  KEY(col2_idx)
) ENGINE=myisam;
--#
-- source: t/fix_priv_tables.test:20
drop table if exists t1,t1aa,t2aa;
--#
-- source: t/fix_priv_tables.test:32
CREATE TABLE testdb.t1 (
  c1 INT,
  c3 INT NOT NULL AUTO_INCREMENT PRIMARY KEY);
--#
-- source: t/fix_priv_tables.test:36
CREATE VIEW testdb.v1 AS
        SELECT * FROM testdb.t1;
--#
-- source: t/fix_priv_tables.test:73
DROP VIEW testdb.v1;
--#
-- source: t/fix_priv_tables.test:74
DROP TABLE testdb.t1;
--#
-- source: t/fk_datatypes.test:10
CREATE TABLE pt_bigint (
  id INT PRIMARY KEY,
  p BIGINT NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:15
CREATE TABLE ct_bigint (
  id INT PRIMARY KEY,
  c BIGINT NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_bigint(p)
);
--#
-- source: t/fk_datatypes.test:21
CREATE TABLE ct_bigint_uc (
  id INT PRIMARY KEY,
  c BIGINT,
  FOREIGN KEY (c) REFERENCES pt_bigint(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:27
CREATE TABLE ct_bigint_un (
  id INT PRIMARY KEY,
  c BIGINT,
  FOREIGN KEY (c) REFERENCES pt_bigint(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:33
CREATE TABLE ct_bigint_dc (
  id INT PRIMARY KEY,
  c BIGINT,
  FOREIGN KEY (c) REFERENCES pt_bigint(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:39
CREATE TABLE ct_bigint_dn (
  id INT PRIMARY KEY,
  c BIGINT,
  FOREIGN KEY (c) REFERENCES pt_bigint(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:45
INSERT INTO pt_bigint (id, p) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:49
INSERT INTO ct_bigint (id, c) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:53
DELETE FROM ct_bigint WHERE id < 9;
--#
-- source: t/fk_datatypes.test:55
INSERT INTO ct_bigint_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:56
INSERT INTO ct_bigint_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:57
INSERT INTO ct_bigint_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:58
INSERT INTO ct_bigint_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:60
UPDATE pt_bigint SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:61
SELECT * FROM ct_bigint_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:63
DELETE FROM pt_bigint WHERE id = 3;
--#
-- source: t/fk_datatypes.test:64
SELECT * FROM ct_bigint_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:66
UPDATE pt_bigint SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:67
SELECT * FROM ct_bigint_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:69
DELETE FROM pt_bigint WHERE id = 7;
--#
-- source: t/fk_datatypes.test:70
SELECT * FROM ct_bigint_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:73
UPDATE pt_bigint SET p = 56 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:76
DELETE FROM pt_bigint WHERE id = 10;
--#
-- source: t/fk_datatypes.test:78
DROP TABLE ct_bigint;
--#
-- source: t/fk_datatypes.test:79
DROP TABLE ct_bigint_uc;
--#
-- source: t/fk_datatypes.test:80
DROP TABLE ct_bigint_dc;
--#
-- source: t/fk_datatypes.test:81
DROP TABLE ct_bigint_un;
--#
-- source: t/fk_datatypes.test:82
DROP TABLE ct_bigint_dn;
--#
-- source: t/fk_datatypes.test:83
DROP TABLE pt_bigint;
--#
-- source: t/fk_datatypes.test:87
CREATE TABLE pt_binary (
  id INT PRIMARY KEY,
  p BINARY(3) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:92
CREATE TABLE ct_binary (
  id INT PRIMARY KEY,
  c BINARY(3) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_binary(p)
);
--#
-- source: t/fk_datatypes.test:98
CREATE TABLE ct_binary_uc (
  id INT PRIMARY KEY,
  c BINARY(3),
  FOREIGN KEY (c) REFERENCES pt_binary(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:104
CREATE TABLE ct_binary_un (
  id INT PRIMARY KEY,
  c BINARY(3),
  FOREIGN KEY (c) REFERENCES pt_binary(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:110
CREATE TABLE ct_binary_dc (
  id INT PRIMARY KEY,
  c BINARY(3),
  FOREIGN KEY (c) REFERENCES pt_binary(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:116
CREATE TABLE ct_binary_dn (
  id INT PRIMARY KEY,
  c BINARY(3),
  FOREIGN KEY (c) REFERENCES pt_binary(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:122
INSERT INTO pt_binary (id, p) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:126
INSERT INTO ct_binary (id, c) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:130
DELETE FROM ct_binary WHERE id < 9;
--#
-- source: t/fk_datatypes.test:132
INSERT INTO ct_binary_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:133
INSERT INTO ct_binary_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:134
INSERT INTO ct_binary_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:135
INSERT INTO ct_binary_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:137
UPDATE pt_binary SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:138
SELECT id, HEX(c) FROM ct_binary_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:140
DELETE FROM pt_binary WHERE id = 3;
--#
-- source: t/fk_datatypes.test:141
SELECT id, HEX(c) FROM ct_binary_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:143
UPDATE pt_binary SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:144
SELECT id, HEX(c) FROM ct_binary_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:146
DELETE FROM pt_binary WHERE id = 7;
--#
-- source: t/fk_datatypes.test:147
SELECT id, HEX(c) FROM ct_binary_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:150
UPDATE pt_binary SET p = 56 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:153
DELETE FROM pt_binary WHERE id = 10;
--#
-- source: t/fk_datatypes.test:155
DROP TABLE ct_binary;
--#
-- source: t/fk_datatypes.test:156
DROP TABLE ct_binary_uc;
--#
-- source: t/fk_datatypes.test:157
DROP TABLE ct_binary_dc;
--#
-- source: t/fk_datatypes.test:158
DROP TABLE ct_binary_un;
--#
-- source: t/fk_datatypes.test:159
DROP TABLE ct_binary_dn;
--#
-- source: t/fk_datatypes.test:160
DROP TABLE pt_binary;
--#
-- source: t/fk_datatypes.test:164
CREATE TABLE pt_bit (
  id INT PRIMARY KEY,
  p BIT(6) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:169
CREATE TABLE ct_bit (
  id INT PRIMARY KEY,
  c BIT(6) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_bit(p)
);
--#
-- source: t/fk_datatypes.test:175
CREATE TABLE ct_bit_uc (
  id INT PRIMARY KEY,
  c BIT(6),
  FOREIGN KEY (c) REFERENCES pt_bit(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:181
CREATE TABLE ct_bit_un (
  id INT PRIMARY KEY,
  c BIT(6),
  FOREIGN KEY (c) REFERENCES pt_bit(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:187
CREATE TABLE ct_bit_dc (
  id INT PRIMARY KEY,
  c BIT(6),
  FOREIGN KEY (c) REFERENCES pt_bit(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:193
CREATE TABLE ct_bit_dn (
  id INT PRIMARY KEY,
  c BIT(6),
  FOREIGN KEY (c) REFERENCES pt_bit(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:199
INSERT INTO pt_bit (id, p) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:203
INSERT INTO ct_bit (id, c) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:207
DELETE FROM ct_bit WHERE id < 9;
--#
-- source: t/fk_datatypes.test:209
INSERT INTO ct_bit_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:210
INSERT INTO ct_bit_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:211
INSERT INTO ct_bit_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:212
INSERT INTO ct_bit_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:214
UPDATE pt_bit SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:215
SELECT * FROM ct_bit_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:217
DELETE FROM pt_bit WHERE id = 3;
--#
-- source: t/fk_datatypes.test:218
SELECT * FROM ct_bit_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:220
UPDATE pt_bit SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:221
SELECT * FROM ct_bit_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:223
DELETE FROM pt_bit WHERE id = 7;
--#
-- source: t/fk_datatypes.test:224
SELECT * FROM ct_bit_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:227
UPDATE pt_bit SET p = 56 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:230
DELETE FROM pt_bit WHERE id = 10;
--#
-- source: t/fk_datatypes.test:232
DROP TABLE ct_bit;
--#
-- source: t/fk_datatypes.test:233
DROP TABLE ct_bit_uc;
--#
-- source: t/fk_datatypes.test:234
DROP TABLE ct_bit_dc;
--#
-- source: t/fk_datatypes.test:235
DROP TABLE ct_bit_un;
--#
-- source: t/fk_datatypes.test:236
DROP TABLE ct_bit_dn;
--#
-- source: t/fk_datatypes.test:237
DROP TABLE pt_bit;
--#
-- source: t/fk_datatypes.test:241
CREATE TABLE pt_char (
  id INT PRIMARY KEY,
  p CHAR(20) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:246
CREATE TABLE ct_char (
  id INT PRIMARY KEY,
  c CHAR(20) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_char(p)
);
--#
-- source: t/fk_datatypes.test:252
CREATE TABLE ct_char_uc (
  id INT PRIMARY KEY,
  c CHAR(20),
  FOREIGN KEY (c) REFERENCES pt_char(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:258
CREATE TABLE ct_char_un (
  id INT PRIMARY KEY,
  c CHAR(20),
  FOREIGN KEY (c) REFERENCES pt_char(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:264
CREATE TABLE ct_char_dc (
  id INT PRIMARY KEY,
  c CHAR(20),
  FOREIGN KEY (c) REFERENCES pt_char(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:270
CREATE TABLE ct_char_dn (
  id INT PRIMARY KEY,
  c CHAR(20),
  FOREIGN KEY (c) REFERENCES pt_char(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:276
INSERT INTO pt_char (id, p) VALUES
  (1, X'61'),
  (2, X'61C3A1'),
  (3, X'61C3A162'),
  (4, X'61C3A16263'),
  (5, X'61C3A16263C3A7'),
  (6, X'61C3A16263C3A765'),
  (7, X'61C3A16263C3A765C3AA'),
  (8, X'61C3A16263C3A765C3AAC3AB'),
  (9, X'61C3A16263C3A765C3AAC3ABE282AC'),
  (10, X'61C3A16263C3A765C3AAC3ABE282ACC4B0');
--#
-- source: t/fk_datatypes.test:288
INSERT INTO ct_char (id, c) VALUES
  (7, X'61C3A16263C3A765C3AAC3ABE282AC'),
  (8, X'61C3A16263C3A765C3AAC3ABE282ACC4B0');
--#
-- source: t/fk_datatypes.test:292
INSERT INTO ct_char_uc (id, c) VALUES (1, 'a'), (2, X'61C3A1');
--#
-- source: t/fk_datatypes.test:293
INSERT INTO ct_char_dc (id, c) VALUES (3, X'61C3A162'), (4, X'61C3A16263');
--#
-- source: t/fk_datatypes.test:294
INSERT INTO ct_char_un (id, c) VALUES (5, X'61C3A16263C3A7'), (6, X'61C3A16263C3A765');
--#
-- source: t/fk_datatypes.test:295
INSERT INTO ct_char_dn (id, c) VALUES (7, X'61C3A16263C3A765C3AA'), (8, X'61C3A16263C3A765C3AAC3AB');
--#
-- source: t/fk_datatypes.test:297
UPDATE pt_char SET p = 'updated' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:298
SELECT * FROM ct_char_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:300
DELETE FROM pt_char WHERE id = 3;
--#
-- source: t/fk_datatypes.test:301
SELECT * FROM ct_char_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:303
UPDATE pt_char SET p = 'upd to null' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:304
SELECT * FROM ct_char_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:306
DELETE FROM pt_char WHERE id = 7;
--#
-- source: t/fk_datatypes.test:307
SELECT * FROM ct_char_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:311
UPDATE pt_char SET p = 'can''t' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:314
DELETE FROM pt_char WHERE id = 10;
--#
-- source: t/fk_datatypes.test:316
SELECT id, p, HEX(p) FROM pt_char ORDER BY id;
--#
-- source: t/fk_datatypes.test:318
DROP TABLE ct_char;
--#
-- source: t/fk_datatypes.test:319
DROP TABLE ct_char_uc;
--#
-- source: t/fk_datatypes.test:320
DROP TABLE ct_char_dc;
--#
-- source: t/fk_datatypes.test:321
DROP TABLE ct_char_un;
--#
-- source: t/fk_datatypes.test:322
DROP TABLE ct_char_dn;
--#
-- source: t/fk_datatypes.test:323
DROP TABLE pt_char;
--#
-- source: t/fk_datatypes.test:327
CREATE TABLE pt_date (
  id INT PRIMARY KEY,
  p DATE NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:332
CREATE TABLE ct_date (
  id INT PRIMARY KEY,
  c DATE NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_date(p)
);
--#
-- source: t/fk_datatypes.test:338
CREATE TABLE ct_date_uc (
  id INT PRIMARY KEY,
  c DATE,
  FOREIGN KEY (c) REFERENCES pt_date(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:344
CREATE TABLE ct_date_un (
  id INT PRIMARY KEY,
  c DATE,
  FOREIGN KEY (c) REFERENCES pt_date(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:350
CREATE TABLE ct_date_dc (
  id INT PRIMARY KEY,
  c DATE,
  FOREIGN KEY (c) REFERENCES pt_date(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:356
CREATE TABLE ct_date_dn (
  id INT PRIMARY KEY,
  c DATE,
  FOREIGN KEY (c) REFERENCES pt_date(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:362
INSERT INTO pt_date (id, p) VALUES
  (1, '1972-01-01'), (2, '1972-01-02'), (3, '1972-01-03'), (4, '1972-01-04'), (5, '1972-01-05'),
  (6, '1972-01-06'), (7, '1972-01-07'), (8, '1972-01-08'), (9, '1972-01-09'), (10, '1972-01-10');
--#
-- source: t/fk_datatypes.test:366
INSERT INTO ct_date (id, c) VALUES (1, '1972-01-09'), (2, '1972-01-10');
--#
-- source: t/fk_datatypes.test:367
INSERT INTO ct_date_uc (id, c) VALUES (1, '1972-01-01'), (2, '1972-01-02');
--#
-- source: t/fk_datatypes.test:368
INSERT INTO ct_date_dc (id, c) VALUES (3, '1972-01-03'), (4, '1972-01-04');
--#
-- source: t/fk_datatypes.test:369
INSERT INTO ct_date_un (id, c) VALUES (5, '1972-01-05'), (6, '1972-01-06');
--#
-- source: t/fk_datatypes.test:370
INSERT INTO ct_date_dn (id, c) VALUES (7, '1972-01-07'), (8, '1972-01-08');
--#
-- source: t/fk_datatypes.test:372
UPDATE pt_date SET p = '1972-01-20' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:373
SELECT * FROM ct_date_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:375
DELETE FROM pt_date WHERE id = 3;
--#
-- source: t/fk_datatypes.test:376
SELECT * FROM ct_date_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:378
UPDATE pt_date SET p = '1972-01-21' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:379
SELECT * FROM ct_date_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:381
DELETE FROM pt_date WHERE id = 7;
--#
-- source: t/fk_datatypes.test:382
SELECT * FROM ct_date_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:385
UPDATE pt_date SET p = '1972-01-22' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:388
DELETE FROM pt_date WHERE id = 10;
--#
-- source: t/fk_datatypes.test:390
DROP TABLE ct_date;
--#
-- source: t/fk_datatypes.test:391
DROP TABLE ct_date_uc;
--#
-- source: t/fk_datatypes.test:392
DROP TABLE ct_date_dc;
--#
-- source: t/fk_datatypes.test:393
DROP TABLE ct_date_un;
--#
-- source: t/fk_datatypes.test:394
DROP TABLE ct_date_dn;
--#
-- source: t/fk_datatypes.test:395
DROP TABLE pt_date;
--#
-- source: t/fk_datatypes.test:399
CREATE TABLE pt_datetime (
  id INT PRIMARY KEY,
  p DATETIME NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:404
CREATE TABLE ct_datetime (
  id INT PRIMARY KEY,
  c DATETIME NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_datetime(p)
);
--#
-- source: t/fk_datatypes.test:410
CREATE TABLE ct_datetime_uc (
  id INT PRIMARY KEY,
  c DATETIME,
  FOREIGN KEY (c) REFERENCES pt_datetime(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:416
CREATE TABLE ct_datetime_un (
  id INT PRIMARY KEY,
  c DATETIME,
  FOREIGN KEY (c) REFERENCES pt_datetime(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:422
CREATE TABLE ct_datetime_dc (
  id INT PRIMARY KEY,
  c DATETIME,
  FOREIGN KEY (c) REFERENCES pt_datetime(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:428
CREATE TABLE ct_datetime_dn (
  id INT PRIMARY KEY,
  c DATETIME,
  FOREIGN KEY (c) REFERENCES pt_datetime(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:434
INSERT INTO pt_datetime (id, p) VALUES
  (1, '2025-04-01 13:14:15'), (2, '2025-04-02 13:14:15'), (3, '2025-04-03 13:14:15'), (4, '2025-04-04 13:14:15'), (5, '2025-04-05 13:14:15'),
  (6, '2025-04-06 13:14:15'), (7, '2025-04-07 13:14:15'), (8, '2025-04-08 13:14:15'), (9, '2025-04-09 13:14:15'), (10, '2025-04-10 13:14:15');
--#
-- source: t/fk_datatypes.test:438
INSERT INTO ct_datetime (id, c) VALUES (1, '2025-04-09 13:14:15'), (2, '2025-04-10 13:14:15');
--#
-- source: t/fk_datatypes.test:439
INSERT INTO ct_datetime_uc (id, c) VALUES (1, '2025-04-01 13:14:15'), (2, '2025-04-02 13:14:15');
--#
-- source: t/fk_datatypes.test:440
INSERT INTO ct_datetime_dc (id, c) VALUES (3, '2025-04-03 13:14:15'), (4, '2025-04-04 13:14:15');
--#
-- source: t/fk_datatypes.test:441
INSERT INTO ct_datetime_un (id, c) VALUES (5, '2025-04-05 13:14:15'), (6, '2025-04-06 13:14:15');
--#
-- source: t/fk_datatypes.test:442
INSERT INTO ct_datetime_dn (id, c) VALUES (7, '2025-04-07 13:14:15'), (8, '2025-04-08 13:14:15');
--#
-- source: t/fk_datatypes.test:444
UPDATE pt_datetime SET p = '1972-01-20 16:17:18' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:445
SELECT * FROM ct_datetime_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:447
DELETE FROM pt_datetime WHERE id = 3;
--#
-- source: t/fk_datatypes.test:448
SELECT * FROM ct_datetime_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:450
UPDATE pt_datetime SET p = '1972-01-21 18:19:20' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:451
SELECT * FROM ct_datetime_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:453
DELETE FROM pt_datetime WHERE id = 7;
--#
-- source: t/fk_datatypes.test:454
SELECT * FROM ct_datetime_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:457
UPDATE pt_datetime SET p = '1972-01-22 19:20:21' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:460
DELETE FROM pt_datetime WHERE id = 10;
--#
-- source: t/fk_datatypes.test:462
DROP TABLE ct_datetime;
--#
-- source: t/fk_datatypes.test:463
DROP TABLE ct_datetime_uc;
--#
-- source: t/fk_datatypes.test:464
DROP TABLE ct_datetime_dc;
--#
-- source: t/fk_datatypes.test:465
DROP TABLE ct_datetime_un;
--#
-- source: t/fk_datatypes.test:466
DROP TABLE ct_datetime_dn;
--#
-- source: t/fk_datatypes.test:467
DROP TABLE pt_datetime;
--#
-- source: t/fk_datatypes.test:471
CREATE TABLE pt_decimal (
  id INT PRIMARY KEY,
  p DECIMAL(12, 4) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:476
CREATE TABLE ct_decimal (
  id INT PRIMARY KEY,
  c DECIMAL(12, 4) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_decimal(p)
);
--#
-- source: t/fk_datatypes.test:482
CREATE TABLE ct_decimal_uc (
  id INT PRIMARY KEY,
  c DECIMAL(12, 4),
  FOREIGN KEY (c) REFERENCES pt_decimal(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:488
CREATE TABLE ct_decimal_un (
  id INT PRIMARY KEY,
  c DECIMAL(12, 4),
  FOREIGN KEY (c) REFERENCES pt_decimal(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:494
CREATE TABLE ct_decimal_dc (
  id INT PRIMARY KEY,
  c DECIMAL(12, 4),
  FOREIGN KEY (c) REFERENCES pt_decimal(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:500
CREATE TABLE ct_decimal_dn (
  id INT PRIMARY KEY,
  c DECIMAL(12, 4),
  FOREIGN KEY (c) REFERENCES pt_decimal(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:506
INSERT INTO pt_decimal (id, p) VALUES
  (1, 1.0), (2, 2.0), (3, 3.0), (4, 4.0), (5, 5.0),
  (6, 6.0), (7, 7.0), (8, 8.0), (9, 9.0), (10, 10.0);
--#
-- source: t/fk_datatypes.test:510
INSERT INTO ct_decimal (id, c) VALUES
  (1, 1.0), (2, 2.0), (3, 3.0), (4, 4.0), (5, 5.0),
  (6, 6.0), (7, 7.0), (8, 8.0), (9, 9.0), (10, 10.0);
--#
-- source: t/fk_datatypes.test:514
DELETE FROM ct_decimal WHERE id < 9;
--#
-- source: t/fk_datatypes.test:516
INSERT INTO ct_decimal_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:517
INSERT INTO ct_decimal_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:518
INSERT INTO ct_decimal_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:519
INSERT INTO ct_decimal_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:521
UPDATE pt_decimal SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:522
SELECT * FROM ct_decimal_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:524
DELETE FROM pt_decimal WHERE id = 3;
--#
-- source: t/fk_datatypes.test:525
SELECT * FROM ct_decimal_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:527
UPDATE pt_decimal SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:528
SELECT * FROM ct_decimal_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:530
DELETE FROM pt_decimal WHERE id = 7;
--#
-- source: t/fk_datatypes.test:531
SELECT * FROM ct_decimal_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:534
UPDATE pt_decimal SET p = 99 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:537
DELETE FROM pt_decimal WHERE id = 10;
--#
-- source: t/fk_datatypes.test:539
DROP TABLE ct_decimal;
--#
-- source: t/fk_datatypes.test:540
DROP TABLE ct_decimal_uc;
--#
-- source: t/fk_datatypes.test:541
DROP TABLE ct_decimal_dc;
--#
-- source: t/fk_datatypes.test:542
DROP TABLE ct_decimal_un;
--#
-- source: t/fk_datatypes.test:543
DROP TABLE ct_decimal_dn;
--#
-- source: t/fk_datatypes.test:544
DROP TABLE pt_decimal;
--#
-- source: t/fk_datatypes.test:548
CREATE TABLE pt_double (
  id INT PRIMARY KEY,
  p DOUBLE(12, 4) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:553
CREATE TABLE ct_double (
  id INT PRIMARY KEY,
  c DOUBLE(12, 4) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_double(p)
);
--#
-- source: t/fk_datatypes.test:559
CREATE TABLE ct_double_uc (
  id INT PRIMARY KEY,
  c DOUBLE(12, 4),
  FOREIGN KEY (c) REFERENCES pt_double(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:565
CREATE TABLE ct_double_un (
  id INT PRIMARY KEY,
  c DOUBLE(12, 4),
  FOREIGN KEY (c) REFERENCES pt_double(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:571
CREATE TABLE ct_double_dc (
  id INT PRIMARY KEY,
  c DOUBLE(12, 4),
  FOREIGN KEY (c) REFERENCES pt_double(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:577
CREATE TABLE ct_double_dn (
  id INT PRIMARY KEY,
  c DOUBLE(12, 4),
  FOREIGN KEY (c) REFERENCES pt_double(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:583
INSERT INTO pt_double (id, p) VALUES
  (1, 1.0), (2, 2.0), (3, 3.0), (4, 4.0), (5, 5.0),
  (6, 6.0), (7, 7.0), (8, 8.0), (9, 9.0), (10, 10.0);
--#
-- source: t/fk_datatypes.test:587
INSERT INTO ct_double (id, c) VALUES
  (1, 1.0), (2, 2.0), (3, 3.0), (4, 4.0), (5, 5.0),
  (6, 6.0), (7, 7.0), (8, 8.0), (9, 9.0), (10, 10.0);
--#
-- source: t/fk_datatypes.test:591
DELETE FROM ct_double WHERE id < 9;
--#
-- source: t/fk_datatypes.test:593
INSERT INTO ct_double_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:594
INSERT INTO ct_double_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:595
INSERT INTO ct_double_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:596
INSERT INTO ct_double_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:598
UPDATE pt_double SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:599
SELECT * FROM ct_double_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:601
DELETE FROM pt_double WHERE id = 3;
--#
-- source: t/fk_datatypes.test:602
SELECT * FROM ct_double_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:604
UPDATE pt_double SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:605
SELECT * FROM ct_double_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:607
DELETE FROM pt_double WHERE id = 7;
--#
-- source: t/fk_datatypes.test:608
SELECT * FROM ct_double_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:611
UPDATE pt_double SET p = 99 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:614
DELETE FROM pt_double WHERE id = 10;
--#
-- source: t/fk_datatypes.test:616
DROP TABLE ct_double;
--#
-- source: t/fk_datatypes.test:617
DROP TABLE ct_double_uc;
--#
-- source: t/fk_datatypes.test:618
DROP TABLE ct_double_dc;
--#
-- source: t/fk_datatypes.test:619
DROP TABLE ct_double_un;
--#
-- source: t/fk_datatypes.test:620
DROP TABLE ct_double_dn;
--#
-- source: t/fk_datatypes.test:621
DROP TABLE pt_double;
--#
-- source: t/fk_datatypes.test:625
CREATE TABLE pt_enum (
  id INT PRIMARY KEY,
  p ENUM('a','b','c','d','e','f','g','h','i','j','k','l','m') NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:630
CREATE TABLE ct_enum (
  id INT PRIMARY KEY,
  c ENUM('a','b','c','d','e','f','g','h','i','j','k','l','m') NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_enum(p)
);
--#
-- source: t/fk_datatypes.test:636
CREATE TABLE ct_enum_uc (
  id INT PRIMARY KEY,
  c ENUM('a','b','c','d','e','f','g','h','i','j','k','l','m'),
  FOREIGN KEY (c) REFERENCES pt_enum(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:642
CREATE TABLE ct_enum_un (
  id INT PRIMARY KEY,
  c ENUM('a','b','c','d','e','f','g','h','i','j','k','l','m'),
  FOREIGN KEY (c) REFERENCES pt_enum(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:648
CREATE TABLE ct_enum_dc (
  id INT PRIMARY KEY,
  c ENUM('a','b','c','d','e','f','g','h','i','j','k','l','m'),
  FOREIGN KEY (c) REFERENCES pt_enum(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:654
CREATE TABLE ct_enum_dn (
  id INT PRIMARY KEY,
  c ENUM('a','b','c','d','e','f','g','h','i','j','k','l','m'),
  FOREIGN KEY (c) REFERENCES pt_enum(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:660
INSERT INTO pt_enum (id, p) VALUES
  (1,'a'), (2,'b'), (3,'c'), (4,'d'), (5,'e'),
  (6,'f'), (7,'g'), (8,'h'), (9,'i'), (10,'j');
--#
-- source: t/fk_datatypes.test:664
INSERT INTO ct_enum (id, c) VALUES (1,'i'), (2,'j');
--#
-- source: t/fk_datatypes.test:665
INSERT INTO ct_enum_uc (id, c) VALUES (1,'a'), (2,'b');
--#
-- source: t/fk_datatypes.test:666
INSERT INTO ct_enum_dc (id, c) VALUES (1,'c'), (2,'d');
--#
-- source: t/fk_datatypes.test:667
INSERT INTO ct_enum_un (id, c) VALUES (1,'e'), (2,'f');
--#
-- source: t/fk_datatypes.test:668
INSERT INTO ct_enum_dn (id, c) VALUES (1,'g'), (2,'h');
--#
-- source: t/fk_datatypes.test:670
UPDATE pt_enum SET p = 'k' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:671
SELECT * FROM ct_enum_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:673
DELETE FROM pt_enum WHERE id = 3;
--#
-- source: t/fk_datatypes.test:674
SELECT * FROM ct_enum_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:676
UPDATE pt_enum SET p = 'l' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:677
SELECT * FROM ct_enum_un;
--#
-- source: t/fk_datatypes.test:679
DELETE FROM pt_enum WHERE id = 7;
--#
-- source: t/fk_datatypes.test:680
SELECT * FROM ct_enum_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:683
UPDATE pt_enum SET p = 'm' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:686
DELETE FROM pt_enum WHERE id = 10;
--#
-- source: t/fk_datatypes.test:688
DROP TABLE ct_enum;
--#
-- source: t/fk_datatypes.test:689
DROP TABLE ct_enum_uc;
--#
-- source: t/fk_datatypes.test:690
DROP TABLE ct_enum_dc;
--#
-- source: t/fk_datatypes.test:691
DROP TABLE ct_enum_un;
--#
-- source: t/fk_datatypes.test:692
DROP TABLE ct_enum_dn;
--#
-- source: t/fk_datatypes.test:693
DROP TABLE pt_enum;
--#
-- source: t/fk_datatypes.test:732
INSERT INTO pt_fixed (id, p) VALUES
  (1, 1.0), (2, 2.0), (3, 3.0), (4, 4.0), (5, 5.0),
  (6, 6.0), (7, 7.0), (8, 8.0), (9, 9.0), (10, 10.0);
--#
-- source: t/fk_datatypes.test:736
INSERT INTO ct_fixed (id, c) VALUES
  (1, 1.0), (2, 2.0), (3, 3.0), (4, 4.0), (5, 5.0),
  (6, 6.0), (7, 7.0), (8, 8.0), (9, 9.0), (10, 10.0);
--#
-- source: t/fk_datatypes.test:740
DELETE FROM ct_fixed WHERE id < 9;
--#
-- source: t/fk_datatypes.test:742
INSERT INTO ct_fixed_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:743
INSERT INTO ct_fixed_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:744
INSERT INTO ct_fixed_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:745
INSERT INTO ct_fixed_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:747
UPDATE pt_fixed SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:748
SELECT * FROM ct_fixed_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:750
DELETE FROM pt_fixed WHERE id = 3;
--#
-- source: t/fk_datatypes.test:751
SELECT * FROM ct_fixed_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:753
UPDATE pt_fixed SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:754
SELECT * FROM ct_fixed_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:756
DELETE FROM pt_fixed WHERE id = 7;
--#
-- source: t/fk_datatypes.test:757
SELECT * FROM ct_fixed_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:760
UPDATE pt_fixed SET p = 99 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:763
DELETE FROM pt_fixed WHERE id = 10;
--#
-- source: t/fk_datatypes.test:765
DROP TABLE ct_fixed;
--#
-- source: t/fk_datatypes.test:766
DROP TABLE ct_fixed_uc;
--#
-- source: t/fk_datatypes.test:767
DROP TABLE ct_fixed_dc;
--#
-- source: t/fk_datatypes.test:768
DROP TABLE ct_fixed_un;
--#
-- source: t/fk_datatypes.test:769
DROP TABLE ct_fixed_dn;
--#
-- source: t/fk_datatypes.test:770
DROP TABLE pt_fixed;
--#
-- source: t/fk_datatypes.test:774
CREATE TABLE pt_float (
  id INT PRIMARY KEY,
  p FLOAT(8, 6) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:779
CREATE TABLE ct_float (
  id INT PRIMARY KEY,
  c FLOAT(8, 6) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_float(p)
);
--#
-- source: t/fk_datatypes.test:785
CREATE TABLE ct_float_uc (
  id INT PRIMARY KEY,
  c FLOAT(8, 6),
  FOREIGN KEY (c) REFERENCES pt_float(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:791
CREATE TABLE ct_float_un (
  id INT PRIMARY KEY,
  c FLOAT(8, 6),
  FOREIGN KEY (c) REFERENCES pt_float(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:797
CREATE TABLE ct_float_dc (
  id INT PRIMARY KEY,
  c FLOAT(8, 6),
  FOREIGN KEY (c) REFERENCES pt_float(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:803
CREATE TABLE ct_float_dn (
  id INT PRIMARY KEY,
  c FLOAT(8, 6),
  FOREIGN KEY (c) REFERENCES pt_float(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:809
INSERT INTO pt_float (id, p) VALUES
  (1, 1.0), (2, 2.0), (3, 3.0), (4, 4.0), (5, 5.0),
  (6, 6.0), (7, 7.0), (8, 8.0), (9, 9.0), (10, 10.0);
--#
-- source: t/fk_datatypes.test:813
INSERT INTO ct_float (id, c) VALUES
  (1, 1.0), (2, 2.0), (3, 3.0), (4, 4.0), (5, 5.0),
  (6, 6.0), (7, 7.0), (8, 8.0), (9, 9.0), (10, 10.0);
--#
-- source: t/fk_datatypes.test:817
DELETE FROM ct_float WHERE id < 9;
--#
-- source: t/fk_datatypes.test:819
INSERT INTO ct_float_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:820
INSERT INTO ct_float_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:821
INSERT INTO ct_float_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:822
INSERT INTO ct_float_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:824
UPDATE pt_float SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:825
SELECT * FROM ct_float_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:827
DELETE FROM pt_float WHERE id = 3;
--#
-- source: t/fk_datatypes.test:828
SELECT * FROM ct_float_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:830
UPDATE pt_float SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:831
SELECT * FROM ct_float_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:833
DELETE FROM pt_float WHERE id = 7;
--#
-- source: t/fk_datatypes.test:834
SELECT * FROM ct_float_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:837
UPDATE pt_float SET p = 99 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:840
DELETE FROM pt_float WHERE id = 10;
--#
-- source: t/fk_datatypes.test:842
DROP TABLE ct_float;
--#
-- source: t/fk_datatypes.test:843
DROP TABLE ct_float_uc;
--#
-- source: t/fk_datatypes.test:844
DROP TABLE ct_float_dc;
--#
-- source: t/fk_datatypes.test:845
DROP TABLE ct_float_un;
--#
-- source: t/fk_datatypes.test:846
DROP TABLE ct_float_dn;
--#
-- source: t/fk_datatypes.test:847
DROP TABLE pt_float;
--#
-- source: t/fk_datatypes.test:851
CREATE TABLE pt_int (
  id INT PRIMARY KEY,
  p INT NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:856
CREATE TABLE ct_int (
  id INT PRIMARY KEY,
  c INT NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_int(p)
);
--#
-- source: t/fk_datatypes.test:862
CREATE TABLE ct_int_uc (
  id INT PRIMARY KEY,
  c INT,
  FOREIGN KEY (c) REFERENCES pt_int(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:868
CREATE TABLE ct_int_un (
  id INT PRIMARY KEY,
  c INT,
  FOREIGN KEY (c) REFERENCES pt_int(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:874
CREATE TABLE ct_int_dc (
  id INT PRIMARY KEY,
  c INT,
  FOREIGN KEY (c) REFERENCES pt_int(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:880
CREATE TABLE ct_int_dn (
  id INT PRIMARY KEY,
  c INT,
  FOREIGN KEY (c) REFERENCES pt_int(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:886
INSERT INTO pt_int (id, p) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:890
INSERT INTO ct_int (id, c) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:894
DELETE FROM ct_int WHERE id < 9;
--#
-- source: t/fk_datatypes.test:896
INSERT INTO ct_int_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:897
INSERT INTO ct_int_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:898
INSERT INTO ct_int_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:899
INSERT INTO ct_int_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:901
UPDATE pt_int SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:902
SELECT * FROM ct_int_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:904
DELETE FROM pt_int WHERE id = 3;
--#
-- source: t/fk_datatypes.test:905
SELECT * FROM ct_int_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:907
UPDATE pt_int SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:908
SELECT * FROM ct_int_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:910
DELETE FROM pt_int WHERE id = 7;
--#
-- source: t/fk_datatypes.test:911
SELECT * FROM ct_int_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:914
UPDATE pt_int SET p = 56 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:917
DELETE FROM pt_int WHERE id = 10;
--#
-- source: t/fk_datatypes.test:919
DROP TABLE ct_int;
--#
-- source: t/fk_datatypes.test:920
DROP TABLE ct_int_uc;
--#
-- source: t/fk_datatypes.test:921
DROP TABLE ct_int_dc;
--#
-- source: t/fk_datatypes.test:922
DROP TABLE ct_int_un;
--#
-- source: t/fk_datatypes.test:923
DROP TABLE ct_int_dn;
--#
-- source: t/fk_datatypes.test:924
DROP TABLE pt_int;
--#
-- source: t/fk_datatypes.test:928
CREATE TABLE pt_mediumint (
  id INT PRIMARY KEY,
  p MEDIUMINT NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:933
CREATE TABLE ct_mediumint (
  id INT PRIMARY KEY,
  c MEDIUMINT NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_mediumint(p)
);
--#
-- source: t/fk_datatypes.test:939
CREATE TABLE ct_mediumint_uc (
  id INT PRIMARY KEY,
  c MEDIUMINT,
  FOREIGN KEY (c) REFERENCES pt_mediumint(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:945
CREATE TABLE ct_mediumint_un (
  id INT PRIMARY KEY,
  c MEDIUMINT,
  FOREIGN KEY (c) REFERENCES pt_mediumint(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:951
CREATE TABLE ct_mediumint_dc (
  id INT PRIMARY KEY,
  c MEDIUMINT,
  FOREIGN KEY (c) REFERENCES pt_mediumint(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:957
CREATE TABLE ct_mediumint_dn (
  id INT PRIMARY KEY,
  c MEDIUMINT,
  FOREIGN KEY (c) REFERENCES pt_mediumint(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:963
INSERT INTO pt_mediumint (id, p) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:967
INSERT INTO ct_mediumint (id, c) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:971
DELETE FROM ct_mediumint WHERE id < 9;
--#
-- source: t/fk_datatypes.test:973
INSERT INTO ct_mediumint_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:974
INSERT INTO ct_mediumint_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:975
INSERT INTO ct_mediumint_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:976
INSERT INTO ct_mediumint_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:978
UPDATE pt_mediumint SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:979
SELECT * FROM ct_mediumint_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:981
DELETE FROM pt_mediumint WHERE id = 3;
--#
-- source: t/fk_datatypes.test:982
SELECT * FROM ct_mediumint_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:984
UPDATE pt_mediumint SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:985
SELECT * FROM ct_mediumint_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:987
DELETE FROM pt_mediumint WHERE id = 7;
--#
-- source: t/fk_datatypes.test:988
SELECT * FROM ct_mediumint_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:991
UPDATE pt_mediumint SET p = 56 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:994
DELETE FROM pt_mediumint WHERE id = 10;
--#
-- source: t/fk_datatypes.test:996
DROP TABLE ct_mediumint;
--#
-- source: t/fk_datatypes.test:997
DROP TABLE ct_mediumint_uc;
--#
-- source: t/fk_datatypes.test:998
DROP TABLE ct_mediumint_dc;
--#
-- source: t/fk_datatypes.test:999
DROP TABLE ct_mediumint_un;
--#
-- source: t/fk_datatypes.test:1000
DROP TABLE ct_mediumint_dn;
--#
-- source: t/fk_datatypes.test:1001
DROP TABLE pt_mediumint;
--#
-- source: t/fk_datatypes.test:1005
CREATE TABLE pt_nchar (
  id INT PRIMARY KEY,
  p NCHAR(20) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:1010
CREATE TABLE ct_nchar (
  id INT PRIMARY KEY,
  c NCHAR(20) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_nchar(p)
);
--#
-- source: t/fk_datatypes.test:1016
CREATE TABLE ct_nchar_uc (
  id INT PRIMARY KEY,
  c NCHAR(20),
  FOREIGN KEY (c) REFERENCES pt_nchar(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1022
CREATE TABLE ct_nchar_un (
  id INT PRIMARY KEY,
  c NCHAR(20),
  FOREIGN KEY (c) REFERENCES pt_nchar(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:1028
CREATE TABLE ct_nchar_dc (
  id INT PRIMARY KEY,
  c NCHAR(20),
  FOREIGN KEY (c) REFERENCES pt_nchar(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:1034
CREATE TABLE ct_nchar_dn (
  id INT PRIMARY KEY,
  c NCHAR(20),
  FOREIGN KEY (c) REFERENCES pt_nchar(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:1040
INSERT INTO pt_nchar (id, p) VALUES
  (1, X'61'),
  (2, X'61C3A1'),
  (3, X'61C3A162'),
  (4, X'61C3A16263'),
  (5, X'61C3A16263C3A7'),
  (6, X'61C3A16263C3A765'),
  (7, X'61C3A16263C3A765C3AA'),
  (8, X'61C3A16263C3A765C3AAC3AB'),
  (9, X'61C3A16263C3A765C3AAC3ABE282AC'),
  (10, X'61C3A16263C3A765C3AAC3ABE282ACC4B0');
--#
-- source: t/fk_datatypes.test:1052
INSERT INTO ct_nchar (id, c) VALUES
  (7, X'61C3A16263C3A765C3AAC3ABE282AC'),
  (8, X'61C3A16263C3A765C3AAC3ABE282ACC4B0');
--#
-- source: t/fk_datatypes.test:1056
INSERT INTO ct_nchar_uc (id, c) VALUES (1, 'a'), (2, X'61C3A1');
--#
-- source: t/fk_datatypes.test:1057
INSERT INTO ct_nchar_dc (id, c) VALUES (3, X'61C3A162'), (4, X'61C3A16263');
--#
-- source: t/fk_datatypes.test:1058
INSERT INTO ct_nchar_un (id, c) VALUES (5, X'61C3A16263C3A7'), (6, X'61C3A16263C3A765');
--#
-- source: t/fk_datatypes.test:1059
INSERT INTO ct_nchar_dn (id, c) VALUES (7, X'61C3A16263C3A765C3AA'), (8, X'61C3A16263C3A765C3AAC3AB');
--#
-- source: t/fk_datatypes.test:1062
UPDATE pt_nchar SET p = 'updated' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1063
SELECT * FROM ct_nchar_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1065
DELETE FROM pt_nchar WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1066
SELECT * FROM ct_nchar_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1068
UPDATE pt_nchar SET p = 'upd to null' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1069
SELECT * FROM ct_nchar_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1071
DELETE FROM pt_nchar WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1072
SELECT * FROM ct_nchar_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1076
UPDATE pt_nchar SET p = 'can''t' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1079
DELETE FROM pt_nchar WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1081
SELECT id, p, HEX(p) FROM pt_nchar ORDER BY id;
--#
-- source: t/fk_datatypes.test:1083
DROP TABLE ct_nchar;
--#
-- source: t/fk_datatypes.test:1084
DROP TABLE ct_nchar_uc;
--#
-- source: t/fk_datatypes.test:1085
DROP TABLE ct_nchar_dc;
--#
-- source: t/fk_datatypes.test:1086
DROP TABLE ct_nchar_un;
--#
-- source: t/fk_datatypes.test:1087
DROP TABLE ct_nchar_dn;
--#
-- source: t/fk_datatypes.test:1088
DROP TABLE pt_nchar;
--#
-- source: t/fk_datatypes.test:1127
INSERT INTO pt_nvarchar (id, p) VALUES
  (1, X'61'),
  (2, X'61C3A1'),
  (3, X'61C3A162'),
  (4, X'61C3A16263'),
  (5, X'61C3A16263C3A7'),
  (6, X'61C3A16263C3A765'),
  (7, X'61C3A16263C3A765C3AA'),
  (8, X'61C3A16263C3A765C3AAC3AB'),
  (9, X'61C3A16263C3A765C3AAC3ABE282AC'),
  (10, X'61C3A16263C3A765C3AAC3ABE282ACC4B0');
--#
-- source: t/fk_datatypes.test:1139
INSERT INTO ct_nvarchar (id, c) VALUES
  (7, X'61C3A16263C3A765C3AAC3ABE282AC'),
  (8, X'61C3A16263C3A765C3AAC3ABE282ACC4B0');
--#
-- source: t/fk_datatypes.test:1143
INSERT INTO ct_nvarchar_uc (id, c) VALUES (1, 'a'), (2, X'61C3A1');
--#
-- source: t/fk_datatypes.test:1144
INSERT INTO ct_nvarchar_dc (id, c) VALUES (3, X'61C3A162'), (4, X'61C3A16263');
--#
-- source: t/fk_datatypes.test:1145
INSERT INTO ct_nvarchar_un (id, c) VALUES (5, X'61C3A16263C3A7'), (6, X'61C3A16263C3A765');
--#
-- source: t/fk_datatypes.test:1146
INSERT INTO ct_nvarchar_dn (id, c) VALUES (7, X'61C3A16263C3A765C3AA'), (8, X'61C3A16263C3A765C3AAC3AB');
--#
-- source: t/fk_datatypes.test:1149
UPDATE pt_nvarchar SET p = 'updated' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1150
SELECT * FROM ct_nvarchar_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1152
DELETE FROM pt_nvarchar WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1153
SELECT * FROM ct_nvarchar_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1155
UPDATE pt_nvarchar SET p = 'upd to null' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1156
SELECT * FROM ct_nvarchar_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1158
DELETE FROM pt_nvarchar WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1159
SELECT * FROM ct_nvarchar_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1163
UPDATE pt_nvarchar SET p = 'can''t' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1166
DELETE FROM pt_nvarchar WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1168
SELECT id, p, HEX(p) FROM pt_nvarchar ORDER BY id;
--#
-- source: t/fk_datatypes.test:1170
DROP TABLE ct_nvarchar;
--#
-- source: t/fk_datatypes.test:1171
DROP TABLE ct_nvarchar_uc;
--#
-- source: t/fk_datatypes.test:1172
DROP TABLE ct_nvarchar_dc;
--#
-- source: t/fk_datatypes.test:1173
DROP TABLE ct_nvarchar_un;
--#
-- source: t/fk_datatypes.test:1174
DROP TABLE ct_nvarchar_dn;
--#
-- source: t/fk_datatypes.test:1175
DROP TABLE pt_nvarchar;
--#
-- source: t/fk_datatypes.test:1179
CREATE TABLE pt_set (
  id INT PRIMARY KEY,
  p SET('a','b','c','d','e','f','g','h','i','j','k','l','m') NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:1184
CREATE TABLE ct_set (
  id INT PRIMARY KEY,
  c SET('a','b','c','d','e','f','g','h','i','j','k','l','m') NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_set(p)
);
--#
-- source: t/fk_datatypes.test:1190
CREATE TABLE ct_set_uc (
  id INT PRIMARY KEY,
  c SET('a','b','c','d','e','f','g','h','i','j','k','l','m'),
  FOREIGN KEY (c) REFERENCES pt_set(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1196
CREATE TABLE ct_set_un (
  id INT PRIMARY KEY,
  c SET('a','b','c','d','e','f','g','h','i','j','k','l','m'),
  FOREIGN KEY (c) REFERENCES pt_set(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:1202
CREATE TABLE ct_set_dc (
  id INT PRIMARY KEY,
  c SET('a','b','c','d','e','f','g','h','i','j','k','l','m'),
  FOREIGN KEY (c) REFERENCES pt_set(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:1208
CREATE TABLE ct_set_dn (
  id INT PRIMARY KEY,
  c SET('a','b','c','d','e','f','g','h','i','j','k','l','m'),
  FOREIGN KEY (c) REFERENCES pt_set(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:1214
INSERT INTO pt_set (id, p) VALUES
  (1,'a'), (2,'b'), (3,'c'), (4,'d'), (5,'e'),
  (6,'f'), (7,'g'), (8,'h'), (9,'i'), (10,'j'),
  (11,'b,c'), (12,'d,e'), (13,'h,i,g'), (14,'c,a,b');
--#
-- source: t/fk_datatypes.test:1219
INSERT INTO ct_set (id, c) VALUES (1,'i'), (2,'j');
--#
-- source: t/fk_datatypes.test:1220
INSERT INTO ct_set_uc (id, c) VALUES (1,'a'), (2,'b'), (3,'e,d');
--#
-- source: t/fk_datatypes.test:1221
INSERT INTO ct_set_dc (id, c) VALUES (1,'c'), (2,'d'), (3,'g,i,h');
--#
-- source: t/fk_datatypes.test:1222
INSERT INTO ct_set_un (id, c) VALUES (1,'e'), (2,'f'), (3,'c,b');
--#
-- source: t/fk_datatypes.test:1223
INSERT INTO ct_set_dn (id, c) VALUES (1,'g'), (2,'h'), (3,'b,c,a');
--#
-- source: t/fk_datatypes.test:1225
UPDATE pt_set SET p = 'k' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1226
SELECT * FROM ct_set_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1228
UPDATE pt_set SET p = 'g,f' WHERE id = 12;
--#
-- source: t/fk_datatypes.test:1231
DELETE FROM pt_set WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1232
SELECT * FROM ct_set_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1234
DELETE FROM pt_set WHERE id = 13;
--#
-- source: t/fk_datatypes.test:1237
UPDATE pt_set SET p = 'l' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1238
SELECT * FROM ct_set_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1240
UPDATE pt_set SET p = 'l,b' WHERE id = 11;
--#
-- source: t/fk_datatypes.test:1243
DELETE FROM pt_set WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1244
SELECT * FROM ct_set_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1246
DELETE FROM pt_set WHERE id = 14;
--#
-- source: t/fk_datatypes.test:1250
UPDATE pt_set SET p = 'm' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1253
DELETE FROM pt_set WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1255
DROP TABLE ct_set;
--#
-- source: t/fk_datatypes.test:1256
DROP TABLE ct_set_uc;
--#
-- source: t/fk_datatypes.test:1257
DROP TABLE ct_set_dc;
--#
-- source: t/fk_datatypes.test:1258
DROP TABLE ct_set_un;
--#
-- source: t/fk_datatypes.test:1259
DROP TABLE ct_set_dn;
--#
-- source: t/fk_datatypes.test:1260
DROP TABLE pt_set;
--#
-- source: t/fk_datatypes.test:1264
CREATE TABLE pt_smallint (
  id INT PRIMARY KEY,
  p SMALLINT NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:1269
CREATE TABLE ct_smallint (
  id INT PRIMARY KEY,
  c SMALLINT NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_smallint(p)
);
--#
-- source: t/fk_datatypes.test:1275
CREATE TABLE ct_smallint_uc (
  id INT PRIMARY KEY,
  c SMALLINT,
  FOREIGN KEY (c) REFERENCES pt_smallint(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1281
CREATE TABLE ct_smallint_un (
  id INT PRIMARY KEY,
  c SMALLINT,
  FOREIGN KEY (c) REFERENCES pt_smallint(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:1287
CREATE TABLE ct_smallint_dc (
  id INT PRIMARY KEY,
  c SMALLINT,
  FOREIGN KEY (c) REFERENCES pt_smallint(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:1293
CREATE TABLE ct_smallint_dn (
  id INT PRIMARY KEY,
  c SMALLINT,
  FOREIGN KEY (c) REFERENCES pt_smallint(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:1299
INSERT INTO pt_smallint (id, p) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:1303
INSERT INTO ct_smallint (id, c) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:1307
DELETE FROM ct_smallint WHERE id < 9;
--#
-- source: t/fk_datatypes.test:1309
INSERT INTO ct_smallint_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:1310
INSERT INTO ct_smallint_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:1311
INSERT INTO ct_smallint_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:1312
INSERT INTO ct_smallint_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:1314
UPDATE pt_smallint SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1315
SELECT * FROM ct_smallint_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1317
DELETE FROM pt_smallint WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1318
SELECT * FROM ct_smallint_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1320
UPDATE pt_smallint SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1321
SELECT * FROM ct_smallint_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1323
DELETE FROM pt_smallint WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1324
SELECT * FROM ct_smallint_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1327
UPDATE pt_smallint SET p = 56 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1330
DELETE FROM pt_smallint WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1332
DROP TABLE ct_smallint;
--#
-- source: t/fk_datatypes.test:1333
DROP TABLE ct_smallint_uc;
--#
-- source: t/fk_datatypes.test:1334
DROP TABLE ct_smallint_dc;
--#
-- source: t/fk_datatypes.test:1335
DROP TABLE ct_smallint_un;
--#
-- source: t/fk_datatypes.test:1336
DROP TABLE ct_smallint_dn;
--#
-- source: t/fk_datatypes.test:1337
DROP TABLE pt_smallint;
--#
-- source: t/fk_datatypes.test:1341
CREATE TABLE pt_time (
  id INT PRIMARY KEY,
  p TIME(6) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:1346
CREATE TABLE ct_time (
  id INT PRIMARY KEY,
  c TIME(6) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_time(p)
);
--#
-- source: t/fk_datatypes.test:1352
CREATE TABLE ct_time_uc (
  id INT PRIMARY KEY,
  c TIME(6),
  FOREIGN KEY (c) REFERENCES pt_time(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1358
CREATE TABLE ct_time_un (
  id INT PRIMARY KEY,
  c TIME(6),
  FOREIGN KEY (c) REFERENCES pt_time(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:1364
CREATE TABLE ct_time_dc (
  id INT PRIMARY KEY,
  c TIME(6),
  FOREIGN KEY (c) REFERENCES pt_time(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:1370
CREATE TABLE ct_time_dn (
  id INT PRIMARY KEY,
  c TIME(6),
  FOREIGN KEY (c) REFERENCES pt_time(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:1376
INSERT INTO pt_time (id, p) VALUES
  (1, '13:14:15.123401'),
  (2, '13:14:15.123402'),
  (3, '13:14:15.123403'),
  (4, '13:14:15.123404'),
  (5, '13:14:15.123405'),
  (6, '13:14:15.123406'),
  (7, '13:14:15.123407'),
  (8, '13:14:15.123408'),
  (9, '13:14:15.123409'),
  (10, '13:14:15.123410');
--#
-- source: t/fk_datatypes.test:1388
INSERT INTO ct_time (id, c) VALUES
  (1, '13:14:15.123409'),
  (2, '13:14:15.123410');
--#
-- source: t/fk_datatypes.test:1392
INSERT INTO ct_time_uc (id, c) VALUES (1, '13:14:15.123401'), (2, '13:14:15.123402');
--#
-- source: t/fk_datatypes.test:1393
INSERT INTO ct_time_dc (id, c) VALUES (3, '13:14:15.123403'), (4, '13:14:15.123404');
--#
-- source: t/fk_datatypes.test:1394
INSERT INTO ct_time_un (id, c) VALUES (5, '13:14:15.123405'), (6, '13:14:15.123406');
--#
-- source: t/fk_datatypes.test:1395
INSERT INTO ct_time_dn (id, c) VALUES (7, '13:14:15.123407'), (8, '13:14:15.123408');
--#
-- source: t/fk_datatypes.test:1397
UPDATE pt_time SET p = '16:17:18' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1398
SELECT * FROM ct_time_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1400
DELETE FROM pt_time WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1401
SELECT * FROM ct_time_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1403
UPDATE pt_time SET p = '18:19:20' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1404
SELECT * FROM ct_time_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1406
DELETE FROM pt_time WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1407
SELECT * FROM ct_time_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1410
UPDATE pt_time SET p = '19:20:21' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1413
DELETE FROM pt_time WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1415
DROP TABLE ct_time;
--#
-- source: t/fk_datatypes.test:1416
DROP TABLE ct_time_uc;
--#
-- source: t/fk_datatypes.test:1417
DROP TABLE ct_time_dc;
--#
-- source: t/fk_datatypes.test:1418
DROP TABLE ct_time_un;
--#
-- source: t/fk_datatypes.test:1419
DROP TABLE ct_time_dn;
--#
-- source: t/fk_datatypes.test:1420
DROP TABLE pt_time;
--#
-- source: t/fk_datatypes.test:1424
CREATE TABLE pt_timestamp (
  id INT PRIMARY KEY,
  p TIMESTAMP NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:1429
CREATE TABLE ct_timestamp (
  id INT PRIMARY KEY,
  c TIMESTAMP NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_timestamp(p)
);
--#
-- source: t/fk_datatypes.test:1435
CREATE TABLE ct_timestamp_uc (
  id INT PRIMARY KEY,
  c TIMESTAMP,
  FOREIGN KEY (c) REFERENCES pt_timestamp(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1441
CREATE TABLE ct_timestamp_un (
  id INT PRIMARY KEY,
  c TIMESTAMP,
  FOREIGN KEY (c) REFERENCES pt_timestamp(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:1447
CREATE TABLE ct_timestamp_dc (
  id INT PRIMARY KEY,
  c TIMESTAMP,
  FOREIGN KEY (c) REFERENCES pt_timestamp(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:1453
CREATE TABLE ct_timestamp_dn (
  id INT PRIMARY KEY,
  c TIMESTAMP,
  FOREIGN KEY (c) REFERENCES pt_timestamp(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:1459
INSERT INTO pt_timestamp (id, p) VALUES
  (1, '2025-04-01 13:14:15'), (2, '2025-04-02 13:14:15'), (3, '2025-04-03 13:14:15'), (4, '2025-04-04 13:14:15'), (5, '2025-04-05 13:14:15'),
  (6, '2025-04-06 13:14:15'), (7, '2025-04-07 13:14:15'), (8, '2025-04-08 13:14:15'), (9, '2025-04-09 13:14:15'), (10, '2025-04-10 13:14:15');
--#
-- source: t/fk_datatypes.test:1463
INSERT INTO ct_timestamp (id, c) VALUES
  (1, '2025-04-09 13:14:15'),
  (2, '2025-04-10 13:14:15');
--#
-- source: t/fk_datatypes.test:1467
INSERT INTO ct_timestamp_uc (id, c) VALUES (1, '2025-04-01 13:14:15'), (2, '2025-04-02 13:14:15');
--#
-- source: t/fk_datatypes.test:1468
INSERT INTO ct_timestamp_dc (id, c) VALUES (3, '2025-04-03 13:14:15'), (4, '2025-04-04 13:14:15');
--#
-- source: t/fk_datatypes.test:1469
INSERT INTO ct_timestamp_un (id, c) VALUES (5, '2025-04-05 13:14:15'), (6, '2025-04-06 13:14:15');
--#
-- source: t/fk_datatypes.test:1470
INSERT INTO ct_timestamp_dn (id, c) VALUES (7, '2025-04-07 13:14:15'), (8, '2025-04-08 13:14:15');
--#
-- source: t/fk_datatypes.test:1472
UPDATE pt_timestamp SET p = '1972-01-20 16:17:18' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1473
SELECT * FROM ct_timestamp_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1475
DELETE FROM pt_timestamp WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1476
SELECT * FROM ct_timestamp_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1478
UPDATE pt_timestamp SET p = '1972-01-21 18:19:20' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1479
SELECT * FROM ct_timestamp_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1481
DELETE FROM pt_timestamp WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1482
SELECT * FROM ct_timestamp_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1485
UPDATE pt_timestamp SET p = '1972-01-22 19:20:21' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1488
DELETE FROM pt_timestamp WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1490
DROP TABLE ct_timestamp;
--#
-- source: t/fk_datatypes.test:1491
DROP TABLE ct_timestamp_uc;
--#
-- source: t/fk_datatypes.test:1492
DROP TABLE ct_timestamp_dc;
--#
-- source: t/fk_datatypes.test:1493
DROP TABLE ct_timestamp_un;
--#
-- source: t/fk_datatypes.test:1494
DROP TABLE ct_timestamp_dn;
--#
-- source: t/fk_datatypes.test:1495
DROP TABLE pt_timestamp;
--#
-- source: t/fk_datatypes.test:1499
CREATE TABLE pt_tinyint (
  id INT PRIMARY KEY,
  p TINYINT NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:1504
CREATE TABLE ct_tinyint (
  id INT PRIMARY KEY,
  c TINYINT NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_tinyint(p)
);
--#
-- source: t/fk_datatypes.test:1510
CREATE TABLE ct_tinyint_uc (
  id INT PRIMARY KEY,
  c TINYINT,
  FOREIGN KEY (c) REFERENCES pt_tinyint(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1516
CREATE TABLE ct_tinyint_un (
  id INT PRIMARY KEY,
  c TINYINT,
  FOREIGN KEY (c) REFERENCES pt_tinyint(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:1522
CREATE TABLE ct_tinyint_dc (
  id INT PRIMARY KEY,
  c TINYINT,
  FOREIGN KEY (c) REFERENCES pt_tinyint(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:1528
CREATE TABLE ct_tinyint_dn (
  id INT PRIMARY KEY,
  c TINYINT,
  FOREIGN KEY (c) REFERENCES pt_tinyint(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:1534
INSERT INTO pt_tinyint (id, p) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:1538
INSERT INTO ct_tinyint (id, c) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:1542
DELETE FROM ct_tinyint WHERE id < 9;
--#
-- source: t/fk_datatypes.test:1544
INSERT INTO ct_tinyint_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:1545
INSERT INTO ct_tinyint_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:1546
INSERT INTO ct_tinyint_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:1547
INSERT INTO ct_tinyint_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:1549
UPDATE pt_tinyint SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1550
SELECT * FROM ct_tinyint_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1552
DELETE FROM pt_tinyint WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1553
SELECT * FROM ct_tinyint_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1555
UPDATE pt_tinyint SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1556
SELECT * FROM ct_tinyint_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1558
DELETE FROM pt_tinyint WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1559
SELECT * FROM ct_tinyint_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1562
UPDATE pt_tinyint SET p = 56 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1565
DELETE FROM pt_tinyint WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1567
DROP TABLE ct_tinyint;
--#
-- source: t/fk_datatypes.test:1568
DROP TABLE ct_tinyint_uc;
--#
-- source: t/fk_datatypes.test:1569
DROP TABLE ct_tinyint_dc;
--#
-- source: t/fk_datatypes.test:1570
DROP TABLE ct_tinyint_un;
--#
-- source: t/fk_datatypes.test:1571
DROP TABLE ct_tinyint_dn;
--#
-- source: t/fk_datatypes.test:1572
DROP TABLE pt_tinyint;
--#
-- source: t/fk_datatypes.test:1576
CREATE TABLE pt_varbinary (
  id INT PRIMARY KEY,
  p VARBINARY(20) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:1581
CREATE TABLE ct_varbinary (
  id INT PRIMARY KEY,
  c VARBINARY(20) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_varbinary(p)
);
--#
-- source: t/fk_datatypes.test:1587
CREATE TABLE ct_varbinary_uc (
  id INT PRIMARY KEY,
  c VARBINARY(20),
  FOREIGN KEY (c) REFERENCES pt_varbinary(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1593
CREATE TABLE ct_varbinary_un (
  id INT PRIMARY KEY,
  c VARBINARY(20),
  FOREIGN KEY (c) REFERENCES pt_varbinary(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:1599
CREATE TABLE ct_varbinary_dc (
  id INT PRIMARY KEY,
  c VARBINARY(20),
  FOREIGN KEY (c) REFERENCES pt_varbinary(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:1605
CREATE TABLE ct_varbinary_dn (
  id INT PRIMARY KEY,
  c VARBINARY(20),
  FOREIGN KEY (c) REFERENCES pt_varbinary(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:1611
INSERT INTO pt_varbinary (id, p) VALUES
  (1, 0x1), (2, 0x21), (3, 0x321), (4, 0x4321), (5, 0x54321),
  (6, 0x654321), (7, 0x7654321), (8, 0x87654321), (9, 0x987654321), (10, 0xA987654321);
--#
-- source: t/fk_datatypes.test:1615
INSERT INTO ct_varbinary (id, c) VALUES (7, 0x987654321), (8, 0xa987654321);
--#
-- source: t/fk_datatypes.test:1616
INSERT INTO ct_varbinary_uc (id, c) VALUES (1, 0x1), (2, 0x21);
--#
-- source: t/fk_datatypes.test:1617
INSERT INTO ct_varbinary_dc (id, c) VALUES (1, 0x321), (2, 0x4321);
--#
-- source: t/fk_datatypes.test:1618
INSERT INTO ct_varbinary_un (id, c) VALUES (3, 0x54321), (4, 0x654321);
--#
-- source: t/fk_datatypes.test:1619
INSERT INTO ct_varbinary_dn (id, c) VALUES (5, 0x7654321), (6, 0x87654321);
--#
-- source: t/fk_datatypes.test:1621
UPDATE pt_varbinary SET p = 0xb WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1622
SELECT id, HEX(c) FROM ct_varbinary_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1624
DELETE FROM pt_varbinary WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1625
SELECT id, HEX(c) FROM ct_varbinary_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1627
UPDATE pt_varbinary SET p = 0xc WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1628
SELECT id, HEX(c) FROM ct_varbinary_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1630
DELETE FROM pt_varbinary WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1631
SELECT id, HEX(c) FROM ct_varbinary_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1634
UPDATE pt_varbinary SET p = 0xe WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1637
DELETE FROM pt_varbinary WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1639
DROP TABLE ct_varbinary;
--#
-- source: t/fk_datatypes.test:1640
DROP TABLE ct_varbinary_uc;
--#
-- source: t/fk_datatypes.test:1641
DROP TABLE ct_varbinary_dc;
--#
-- source: t/fk_datatypes.test:1642
DROP TABLE ct_varbinary_un;
--#
-- source: t/fk_datatypes.test:1643
DROP TABLE ct_varbinary_dn;
--#
-- source: t/fk_datatypes.test:1644
DROP TABLE pt_varbinary;
--#
-- source: t/fk_datatypes.test:1648
CREATE TABLE pt_varchar (
  id INT PRIMARY KEY,
  p VARCHAR(20) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:1653
CREATE TABLE ct_varchar (
  id INT PRIMARY KEY,
  c VARCHAR(20) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_varchar(p)
);
--#
-- source: t/fk_datatypes.test:1659
CREATE TABLE ct_varchar_uc (
  id INT PRIMARY KEY,
  c VARCHAR(20),
  FOREIGN KEY (c) REFERENCES pt_varchar(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1665
CREATE TABLE ct_varchar_un (
  id INT PRIMARY KEY,
  c VARCHAR(20),
  FOREIGN KEY (c) REFERENCES pt_varchar(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:1671
CREATE TABLE ct_varchar_dc (
  id INT PRIMARY KEY,
  c VARCHAR(20),
  FOREIGN KEY (c) REFERENCES pt_varchar(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:1677
CREATE TABLE ct_varchar_dn (
  id INT PRIMARY KEY,
  c VARCHAR(20),
  FOREIGN KEY (c) REFERENCES pt_varchar(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:1683
INSERT INTO pt_varchar (id, p) VALUES
  (1, X'61'),
  (2, X'61C3A1'),
  (3, X'61C3A162'),
  (4, X'61C3A16263'),
  (5, X'61C3A16263C3A7'),
  (6, X'61C3A16263C3A765'),
  (7, X'61C3A16263C3A765C3AA'),
  (8, X'61C3A16263C3A765C3AAC3AB'),
  (9, X'61C3A16263C3A765C3AAC3ABE282AC'),
  (10, X'61C3A16263C3A765C3AAC3ABE282ACC4B0');
--#
-- source: t/fk_datatypes.test:1695
INSERT INTO ct_varchar (id, c) VALUES
  (7, X'61C3A16263C3A765C3AAC3ABE282AC'),
  (8, X'61C3A16263C3A765C3AAC3ABE282ACC4B0');
--#
-- source: t/fk_datatypes.test:1699
INSERT INTO ct_varchar_uc (id, c) VALUES (1, 'a'), (2, X'61C3A1');
--#
-- source: t/fk_datatypes.test:1700
INSERT INTO ct_varchar_dc (id, c) VALUES (3, X'61C3A162'), (4, X'61C3A16263');
--#
-- source: t/fk_datatypes.test:1701
INSERT INTO ct_varchar_un (id, c) VALUES (5, X'61C3A16263C3A7'), (6, X'61C3A16263C3A765');
--#
-- source: t/fk_datatypes.test:1702
INSERT INTO ct_varchar_dn (id, c) VALUES (7, X'61C3A16263C3A765C3AA'), (8, X'61C3A16263C3A765C3AAC3AB');
--#
-- source: t/fk_datatypes.test:1705
UPDATE pt_varchar SET p = 'updated' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1706
SELECT * FROM ct_varchar_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1708
DELETE FROM pt_varchar WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1709
SELECT * FROM ct_varchar_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1711
UPDATE pt_varchar SET p = 'upd to null' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1712
SELECT * FROM ct_varchar_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1714
DELETE FROM pt_varchar WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1715
SELECT * FROM ct_varchar_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1719
UPDATE pt_varchar SET p = 'can''t' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1722
DELETE FROM pt_varchar WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1724
SELECT id, p, HEX(p) FROM pt_varchar ORDER BY id;
--#
-- source: t/fk_datatypes.test:1726
DROP TABLE ct_varchar;
--#
-- source: t/fk_datatypes.test:1727
DROP TABLE ct_varchar_uc;
--#
-- source: t/fk_datatypes.test:1728
DROP TABLE ct_varchar_dc;
--#
-- source: t/fk_datatypes.test:1729
DROP TABLE ct_varchar_un;
--#
-- source: t/fk_datatypes.test:1730
DROP TABLE ct_varchar_dn;
--#
-- source: t/fk_datatypes.test:1731
DROP TABLE pt_varchar;
--#
-- source: t/fk_datatypes.test:1735
CREATE TABLE pt_year (
  id INT PRIMARY KEY,
  p YEAR NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:1740
CREATE TABLE ct_year (
  id INT PRIMARY KEY,
  c YEAR NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_year(p)
);
--#
-- source: t/fk_datatypes.test:1746
CREATE TABLE ct_year_uc (
  id INT PRIMARY KEY,
  c YEAR,
  FOREIGN KEY (c) REFERENCES pt_year(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1752
CREATE TABLE ct_year_un (
  id INT PRIMARY KEY,
  c YEAR,
  FOREIGN KEY (c) REFERENCES pt_year(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:1758
CREATE TABLE ct_year_dc (
  id INT PRIMARY KEY,
  c YEAR,
  FOREIGN KEY (c) REFERENCES pt_year(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:1764
CREATE TABLE ct_year_dn (
  id INT PRIMARY KEY,
  c YEAR,
  FOREIGN KEY (c) REFERENCES pt_year(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:1770
INSERT INTO pt_year (id, p) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:1774
INSERT INTO ct_year (id, c) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:1778
DELETE FROM ct_year WHERE id < 9;
--#
-- source: t/fk_datatypes.test:1780
INSERT INTO ct_year_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:1781
INSERT INTO ct_year_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:1782
INSERT INTO ct_year_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:1783
INSERT INTO ct_year_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:1785
UPDATE pt_year SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1786
SELECT * FROM ct_year_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1788
DELETE FROM pt_year WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1789
SELECT * FROM ct_year_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1791
UPDATE pt_year SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1792
SELECT * FROM ct_year_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1794
DELETE FROM pt_year WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1795
SELECT * FROM ct_year_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1798
UPDATE pt_year SET p = 56 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1801
DELETE FROM pt_year WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1803
DROP TABLE ct_year;
--#
-- source: t/fk_datatypes.test:1804
DROP TABLE ct_year_uc;
--#
-- source: t/fk_datatypes.test:1805
DROP TABLE ct_year_dc;
--#
-- source: t/fk_datatypes.test:1806
DROP TABLE ct_year_un;
--#
-- source: t/fk_datatypes.test:1807
DROP TABLE ct_year_dn;
--#
-- source: t/fk_datatypes.test:1808
DROP TABLE pt_year;
--#
-- source: t/fk_datatypes.test:1812
CREATE TABLE parent (
  f1 CHAR(12),
  f2 INT,
  PRIMARY KEY (f1, f2)
);
--#
-- source: t/fk_datatypes.test:1818
CREATE TABLE child (
  f1 CHAR(12),
  f2 INT,
  UNIQUE KEY (f1, f2),
  FOREIGN KEY (f1, f2) REFERENCES parent(f1, f2) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1825
CREATE TABLE grandchild (
  f1 CHAR(12),
  f2 INT,
  UNIQUE KEY (f1, f2),
  FOREIGN KEY (f1, f2) REFERENCES child(f1, f2) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1832
INSERT INTO parent (f1, f2) VALUES ('One', 1), ('Two', 2);
--#
-- source: t/fk_datatypes.test:1833
INSERT INTO child (f1, f2) VALUES ('One', 1), ('Two', 2);
--#
-- source: t/fk_datatypes.test:1834
INSERT INTO grandchild (f1, f2) VALUES ('One', 1), ('Two', 2);
--#
-- source: t/fk_datatypes.test:1836
UPDATE parent SET f1 = 'Three', f2 = 3 WHERE f1 = 'One';
--#
-- source: t/fk_datatypes.test:1840
SELECT * FROM grandchild;
--#
-- source: t/fk_datatypes.test:1842
DROP TABLE parent, child, grandchild;
--#
-- source: t/fk_datatypes.test:1846
CREATE TABLE parent (
  f1 VARCHAR(12),
  f2 INT,
  PRIMARY KEY (f1, f2)
);
--#
-- source: t/fk_datatypes.test:1852
CREATE TABLE child (
  f1 VARCHAR(12),
  f2 INT,
  UNIQUE KEY (f1, f2),
  FOREIGN KEY (f1, f2) REFERENCES parent(f1, f2) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1859
CREATE TABLE grandchild (
  f1 VARCHAR(12),
  f2 INT,
  UNIQUE KEY (f1, f2),
  FOREIGN KEY (f1, f2) REFERENCES child(f1, f2) ON UPDATE CASCADE
);
--#
-- source: t/fk_var_fixed_col_widths.test:6
CREATE TABLE t1 (vc1 VARCHAR(10) PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: t/fk_var_fixed_col_widths.test:7
CREATE TABLE t2 (c1 CHAR(4), FOREIGN KEY (c1) REFERENCES t1 (vc1) ON UPDATE CASCADE ON DELETE CASCADE);
--#
-- source: t/fk_var_fixed_col_widths.test:8
INSERT INTO t1 VALUES ('this'), ('that'),('the other');
--#
-- source: t/fk_var_fixed_col_widths.test:9
INSERT INTO t2 VALUES ('this'), ('that'),('this'), ('that');
--#
-- source: t/fk_var_fixed_col_widths.test:11
SELECT * FROM t2 order by c1;
--#
-- source: t/fk_var_fixed_col_widths.test:14
UPDATE t1 SET vc1='what' WHERE vc1='that';
--#
-- source: t/fk_var_fixed_col_widths.test:19
DELETE FROM t1 WHERE vc1 = 'this';
--#
-- source: t/fk_var_fixed_col_widths.test:25
INSERT INTO t1 VALUES ('hi'), ('hi  ');
--#
-- source: t/fk_var_fixed_col_widths.test:26
INSERT INTO t2 VALUES ('hi'), ('hi  ');
--#
-- source: t/fk_var_fixed_col_widths.test:27
SELECT CONCAT('"',vc1,'"') FROM t1;
--#
-- source: t/fk_var_fixed_col_widths.test:28
SELECT CONCAT('"',c1,'"') FROM t2 order by c1;
--#
-- source: t/fk_var_fixed_col_widths.test:32
DELETE FROM t1 WHERE vc1='hi  ';
--#
-- source: t/fk_var_fixed_col_widths.test:35
DELETE FROM t1 WHERE vc1='hi';
--#
-- source: t/fk_var_fixed_col_widths.test:38
DROP TABLE t2,t1;
--#
-- source: t/fk_var_fixed_col_widths.test:43
CREATE TABLE t2 (c1 CHAR(10), FOREIGN KEY (c1) REFERENCES t1 (vc1) ON UPDATE CASCADE ON DELETE CASCADE);
--#
-- source: t/fk_var_fixed_col_widths.test:76
CREATE TABLE t1 (a INT PRIMARY KEY,s1 VARCHAR(2) BINARY NOT NULL UNIQUE) engine=innodb;
--#
-- source: t/fk_var_fixed_col_widths.test:77
CREATE TABLE t2 (s1 CHAR(2) BINARY NOT NULL, CONSTRAINT c FOREIGN KEY(s1) REFERENCES t1(s1) ON UPDATE CASCADE) engine=innodb;
--#
-- source: t/fk_var_fixed_col_widths.test:79
INSERT INTO t1 VALUES(1,0x4100),(2,0x41);
--#
-- source: t/fk_var_fixed_col_widths.test:80
INSERT INTO t2 VALUES(0x41);
--#
-- source: t/fk_var_fixed_col_widths.test:81
SELECT HEX(s1) FROM t2 order by s1;
--#
-- source: t/fk_var_fixed_col_widths.test:82
UPDATE t1 SET s1=0x1234 where a=1;
--#
-- source: t/fk_var_fixed_col_widths.test:84
UPDATE t1 SET s1=0x12 where a=2;
--#
-- source: t/fk_var_fixed_col_widths.test:86
DELETE FROM t1 where a=1;
--#
-- source: t/fk_var_fixed_col_widths.test:90
DELETE FROM t1 where a=2;
--#
-- source: t/fk_var_fixed_col_widths.test:91
SELECT a,HEX(s1) FROM t1;
--#
-- source: t/fk_var_fixed_col_widths.test:97
CREATE TABLE t1 (c1 CHAR(10) PRIMARY KEY);
--#
-- source: t/fk_var_fixed_col_widths.test:98
CREATE TABLE t2 (vc1 VARCHAR(20), FOREIGN KEY (vc1) REFERENCES t1 (c1) ON UPDATE CASCADE ON DELETE CASCADE) ENGINE=InnoDB;
--#
-- source: t/fk_var_fixed_col_widths.test:99
INSERT INTO t1 VALUES ('this'), ('that'), ('the other'), ('0123456789');
--#
-- source: t/fk_var_fixed_col_widths.test:101
INSERT INTO t2 VALUES ('this');
--#
-- source: t/fk_var_fixed_col_widths.test:106
INSERT INTO t2 VALUES ('this ');
--#
-- source: t/fk_var_fixed_col_widths.test:110
INSERT INTO t2 VALUES ('that'), ('the other'), ('0123456789');
--#
-- source: t/fk_var_fixed_col_widths.test:111
INSERT INTO t2 VALUES ('0123456789');
--#
-- source: t/fk_var_fixed_col_widths.test:113
INSERT INTO t2 VALUES ('that      ');
--#
-- source: t/fk_var_fixed_col_widths.test:116
UPDATE t1 SET c1 = 'otherwise' where c1 = 'this';
--#
-- source: t/fk_var_fixed_col_widths.test:118
SELECT * FROM t2 order by vc1;
--#
-- source: t/fk_var_fixed_col_widths.test:121
DELETE FROM t1 WHERE c1 = 'that';
--#
-- source: t/fk_var_fixed_col_widths.test:130
CREATE TABLE t1 (a INT PRIMARY KEY,s1 VARCHAR(10) NOT NULL UNIQUE) engine=innodb;
--#
-- source: t/fk_var_fixed_col_widths.test:131
CREATE TABLE t2 (s1 VARCHAR(5) NOT NULL, CONSTRAINT c FOREIGN KEY(s1) REFERENCES t1(s1) ON UPDATE CASCADE) engine=innodb;
--#
-- source: t/fk_var_fixed_col_widths.test:132
INSERT INTO t1 VALUES(1, 'one');
--#
-- source: t/fk_var_fixed_col_widths.test:133
INSERT INTO t2 VALUES('one');
--#
-- source: t/fk_var_fixed_col_widths.test:137
UPDATE t1 SET s1 = 'too long' WHERE a = 1;
--#
-- source: t/fk_var_fixed_col_widths.test:138
SELECT a,s1 FROM t1;
--#
-- source: t/fk_var_fixed_col_widths.test:139
SELECT s1 FROM t2 order by s1;
--#
-- source: t/fk_var_fixed_col_widths.test:141
INSERT INTO t1 VALUES (2, 'two');
--#
-- source: t/fk_var_fixed_col_widths.test:143
UPDATE t1 SET s1 = 'too long' WHERE s1='two';
--#
-- source: t/fk_var_fixed_col_widths.test:146
UPDATE t1 SET s1='fives' WHERE s1='one';
--#
-- source: t/fk_var_fixed_col_widths.test:154
CREATE TABLE t1 (a INT PRIMARY KEY,s1 CHAR(10) NOT NULL UNIQUE) engine=innodb;
--#
-- source: t/fk_var_fixed_col_widths.test:155
CREATE TABLE t2 (s1 CHAR(5)  NOT NULL, CONSTRAINT c FOREIGN KEY(s1) REFERENCES t1(s1) ON UPDATE CASCADE) engine=innodb;
--#
-- source: t/fk_var_fixed_col_widths.test:156
INSERT INTO t1 VALUES (1, 'one');
--#
-- source: t/fk_var_fixed_col_widths.test:157
INSERT INTO t2 VALUES ('one');
--#
-- source: t/fk_var_fixed_col_widths.test:159
UPDATE t1 SET s1='too long' WHERE a=1;
--#
-- source: t/fk_var_fixed_col_widths.test:177
CREATE TABLE p(id INT PRIMARY KEY, p1 CHAR(5) UNIQUE NOT NULL) COLLATE utf8mb4_0900_ai_ci;
--#
-- source: t/fk_var_fixed_col_widths.test:178
CREATE TABLE c(id INT PRIMARY KEY, c1 VARCHAR(5), FOREIGN KEY (c1) REFERENCES p(p1) ON UPDATE CASCADE) COLLATE utf8mb4_0900_ai_ci;
--#
-- source: t/fk_var_fixed_col_widths.test:179
INSERT INTO p (id, p1) VALUES (1,'12345'),(2,'67890');
--#
-- source: t/fk_var_fixed_col_widths.test:180
INSERT INTO p (id, p1) VALUES (3,'1234'),(4,'678'), (5,'789');
--#
-- source: t/fk_var_fixed_col_widths.test:181
INSERT INTO c (id, c1) VALUES (1,'12345'),(2,'67890');
--#
-- source: t/fk_var_fixed_col_widths.test:183
INSERT INTO c (id, c1) VALUES (3,'1234');
--#
-- source: t/fk_var_fixed_col_widths.test:186
INSERT INTO c (id, c1) VALUES (4,'1234 ');
--#
-- source: t/fk_var_fixed_col_widths.test:187
INSERT INTO c (id, c1) VALUES (5,'678  ');
--#
-- source: t/fk_var_fixed_col_widths.test:188
UPDATE c SET c1 = '789  ' WHERE  c1 = '678  ';
--#
-- source: t/fk_var_fixed_col_widths.test:189
SELECT p1, c1 FROM p INNER JOIN c ON p.p1 = c.c1 ORDER BY p.id, c.id;
--#
-- source: t/fk_var_fixed_col_widths.test:190
SELECT id, CONCAT('"', c1, '"') FROM c ORDER BY id;
--#
-- source: t/fk_var_fixed_col_widths.test:194
SELECT p.id AS 'p.id', CONCAT('"', p1, '"'), CONCAT('"', c1, '"'), c.id AS 'c.id' FROM p INNER JOIN c ON p.p1 = c.c1 ORDER BY p.id, c.id;
--#
-- source: t/fk_var_fixed_col_widths.test:197
UPDATE p set p1='910' WHERE id=3;
--#
-- source: t/fk_var_fixed_col_widths.test:198
SELECT id, CONCAT('"', p1, '"') FROM p ORDER BY id;
--#
-- source: t/fk_var_fixed_col_widths.test:200
DROP TABLE c,p;
--#
-- source: t/fk_var_fixed_col_widths.test:205
CREATE TABLE p(id INT PRIMARY KEY, p1 CHAR(5) UNIQUE NOT NULL) COLLATE utf8mb4_general_ci;
--#
-- source: t/fk_var_fixed_col_widths.test:206
CREATE TABLE c(id INT PRIMARY KEY, c1 VARCHAR(5), FOREIGN KEY (c1) REFERENCES p(p1) ON UPDATE CASCADE) COLLATE utf8mb4_general_ci;
--#
-- source: t/fk_var_fixed_col_widths.test:209
INSERT INTO p (id, p1) VALUES (3,'1234'),(4,'678');
--#
-- source: t/fk_var_fixed_col_widths.test:230
CREATE TABLE c_long(id INT PRIMARY KEY, c1 VARCHAR(10), FOREIGN KEY (c1) REFERENCES p(p1) ON UPDATE CASCADE) COLLATE utf8mb4_general_ci;
--#
-- source: t/fk_var_fixed_col_widths.test:232
INSERT INTO c_long (id, c1) VALUES (1, '910');
--#
-- source: t/fk_var_fixed_col_widths.test:233
INSERT INTO c_long (id, c1) VALUES (2, '910 ');
--#
-- source: t/fk_var_fixed_col_widths.test:234
INSERT INTO c_long (id, c1) VALUES (3, '910  ');
--#
-- source: t/fk_var_fixed_col_widths.test:235
INSERT INTO c_long (id, c1) VALUES (4, '910   ');
--#
-- source: t/fk_var_fixed_col_widths.test:238
SELECT p.id AS 'p.id', CONCAT('"', p1, '"'), CONCAT('"', c1, '"'), c_long.id AS 'c_long.id' FROM p INNER JOIN c_long ON p.p1 = c_long.c1 ORDER BY p.id, c_long.id;
--#
-- source: t/fk_var_fixed_col_widths.test:240
UPDATE p set p1='456' WHERE id = 3;
--#
-- source: t/fk_var_fixed_col_widths.test:241
SELECT id, CONCAT('"',c1,'"') FROM c_long ORDER BY id;
--#
-- source: t/fk_var_fixed_col_widths.test:243
DROP TABLE c_long,c,p;
--#
-- source: t/fk_var_fixed_col_widths.test:248
CREATE TABLE t2 (vc1 VARCHAR(300), FOREIGN KEY (vc1) REFERENCES t1 (c1) ON UPDATE CASCADE);
--#
-- source: t/fk_var_fixed_col_widths.test:249
INSERT INTO t1 VALUES ('this');
--#
-- source: t/fk_var_fixed_col_widths.test:254
UPDATE t1 SET c1 = 'that';
--#
-- source: t/flush.test:15
create temporary table t1(n int not null primary key);
--#
-- source: t/flush.test:16
create table t2(n int);
--#
-- source: t/flush.test:17
insert into t2 values(3);
--#
-- source: t/flush.test:49
create table mysqltest.t1(n int);
--#
-- source: t/flush.test:50
insert into mysqltest.t1 values (23);
--#
-- source: t/flush.test:66
insert into t1 values (345);
--#
-- source: t/flush.test:91
create table t2 (c1 int);
--#
-- source: t/flush.test:92
create table t3 (c1 int);
--#
-- source: t/flush.test:155
create table t2 (b int);
--#
-- source: t/flush.test:231
flush tables with read lock, hosts;
--#
-- source: t/flush.test:233
flush privileges, tables;
--#
-- source: t/flush.test:235
flush privileges, tables with read lock;
--#
-- source: t/flush.test:239
flush tables with read lock, tables;
--#
-- source: t/flush.test:267
insert into t2 (a) values (1);
--#
-- source: t/flush.test:269
insert into t3 (a) values (1);
--#
-- source: t/flush.test:287
insert into t1 (a) values (2);
--#
-- source: t/flush.test:289
insert into t2 (a) values (2);
--#
-- source: t/flush.test:291
insert into t3 (a) values (2);
--#
-- source: t/flush.test:312
insert into t2 (a) values (3);
--#
-- source: t/flush.test:379
drop view if exists v1, v2, v3;
--#
-- source: t/flush.test:380
drop table if exists t1, v1;
--#
-- source: t/flush.test:383
create view v1 as select 1;
--#
-- source: t/flush.test:384
create view v2 as select * from t1;
--#
-- source: t/flush.test:385
create view v3 as select * from v2;
--#
-- source: t/flush.test:395
create temporary table v1 (a int);
--#
-- source: t/flush.test:399
create table v1 (a int);
--#
-- source: t/flush.test:403
drop view v2, v3;
--#
-- source: t/flush.test:404
drop table t1, v1;
--#
-- source: t/flush.test:413
create table t1 (a int, key a (a));
--#
-- source: t/flush.test:414
insert into t1 (a) values (1), (2), (3);
--#
-- source: t/flush.test:442
begin;
--#
-- source: t/flush.test:462
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table flush"
  and info = "flush table t1";
--#
-- source: t/flush.test:470
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table flush"
  and info = "select * from t1";
--#
-- source: t/flush.test:507
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table flush"
  and info = "flush tables";
--#
-- source: t/flush.test:567
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table flush"
  and info = "flush tables with read lock";
--#
-- source: t/flush.test:582
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for global read lock"
  and info = "insert into t2 values (1)";
--#
-- source: t/flush.test:647
CREATE TABLE t1 (id INT PRIMARY KEY, value INT);
--#
-- source: t/flush.test:650
BEGIN;
--#
-- source: t/flush.test:651
UPDATE t1 SET value= value + 1 WHERE id = 1;
--#
-- source: t/flush2.test:12
select @@GLOBAL.binlog_expire_logs_seconds into @save_binlog_expire_logs_seconds;
--#
-- source: t/flush_block_commit.test:40
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for commit lock" and info = "COMMIT";
--#
-- source: t/flush_block_commit_have_log_bin.test:43
create table t1 (a int) engine=innodb;
--#
-- source: t/flush_block_commit_have_log_bin.test:51
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for global read lock" and
        info = "insert into t1 values (1)";
--#
-- source: t/flush_myisam.test:9
drop table if exists t1, t2, tm;
--#
-- source: t/flush_myisam.test:11
create table t1 (i int) engine = myisam;
--#
-- source: t/flush_myisam.test:12
create table t2 (i int) engine = myisam;
--#
-- source: t/flush_myisam.test:15
insert into t2 values (3), (4);
--#
-- source: t/flush_myisam.test:20
select * from tm;
--#
-- source: t/flush_privileges_sql_mode.test:14
CREATE TABLE t1(i1 INT NOT NULL PRIMARY KEY, v2 VARCHAR(20));
--#
-- source: t/flush_privileges_sql_mode.test:17
CREATE PROCEDURE p35380295(v_max INT)
BEGIN
  DECLARE v_id INT DEFAULT 0;
  REPEAT
    SET v_id = v_id + 1;
    INSERT IGNORE INTO t1 VALUES(FLOOR(RAND()*100000000), v_id);
    IF (MOD(v_id,10000) = 0) THEN COMMIT;
    END IF;
  UNTIL v_id >= v_max
  END REPEAT;
END$
DELIMITER ;$

connection default;
disconnect conu1;
GRANT EXECUTE ON PROCEDURE db35380295.p35380295 TO u2b35380295;
--echo 
--sorted_result
SHOW GRANTS FOR u2b35380295;
FLUSH PRIVILEGES;
--echo 
--sorted_result
SHOW GRANTS FOR u2b35380295;

connect(conu2,localhost,u2b35380295);
--echo 
CALL db35380295.p35380295(10);
connection default;
disconnect conu2;

--echo 
--source include/wait_until_count_sessions.inc
REVOKE EXECUTE ON PROCEDURE db35380295.p35380295 FROM u2b35380295;
DROP PROCEDURE db35380295.p35380295;
DROP TABLE db35380295.t1;
REVOKE ALL PRIVILEGES ON db35380295.* FROM u1b35380295;
DROP USER u1b35380295, u2b35380295;
DROP DATABASE db35380295;


--echo
--#
-- source: t/flush_read_lock.test:85
create table t1_base(i int) engine=myisam;
--#
-- source: t/flush_read_lock.test:86
create table t2_base(j int) engine=myisam;
--#
-- source: t/flush_read_lock.test:87
create table t3_trans(i int) engine=innodb;
--#
-- source: t/flush_read_lock.test:88
create temporary table t1_temp(i int) engine=myisam;
--#
-- source: t/flush_read_lock.test:89
create temporary table t2_temp(j int) engine=myisam;
--#
-- source: t/flush_read_lock.test:90
create temporary table t3_temp_trans(i int) engine=innodb;
--#
-- source: t/flush_read_lock.test:95
create view v1 as select 1 as i;
--#
-- source: t/flush_read_lock_kill.test:22
CREATE TABLE t1 (kill_id INT) engine = InnoDB;
--#
-- source: t/flush_read_lock_kill.test:23
INSERT INTO t1 VALUES(connection_id());
--#
-- source: t/flush_read_lock_kill.test:47
SELECT ((@id := kill_id) - kill_id) FROM t1 LIMIT 1;
--#
-- source: t/flush_read_lock_kill.test:52
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for commit lock"
  and info = "flush tables with read lock";
--#
-- source: t/flush_read_lock_on_function_update_temp_table_row.test:36
create temporary table t1_temp(i int);
--#
-- source: t/flush_table.test:71
create table t1(table_id char(20) primary key);
--#
-- source: t/flush_table.test:72
create table t2(table_id char(20) primary key);
--#
-- source: t/flush_table.test:73
insert into t1 values ('test.t1');
--#
-- source: t/flush_table.test:74
insert into t1 values ('');
--#
-- source: t/flush_table.test:75
insert into t2 values ('test.t2');
--#
-- source: t/flush_table.test:76
insert into t2 values ('');
--#
-- source: t/flush_table.test:110
insert into t1 values ('Record-01');
--#
-- source: t/flush_table.test:111
insert into t1 values ('Record-02');
--#
-- source: t/flush_table.test:112
insert into t1 values ('Record-03');
--#
-- source: t/flush_table.test:113
insert into t1 values ('Record-04');
--#
-- source: t/flush_table.test:114
insert into t1 values ('Record-05');
--#
-- source: t/flush_table_myisam.test:7
CREATE TABLE t1(a INT) engine= MyISAM;
--#
-- source: t/foreign_key.test:17
drop table if exists t_34455;
--#
-- source: t/foreign_key.test:52
create table t_34455 (a int not null);
--#
-- source: t/foreign_key.test:56
alter table t_34455
  add foreign key (a) references t3 (a) match full match partial);
--#
-- source: t/foreign_key.test:61
alter table t_34455
  add foreign key (a) references t3 (a) on delete set default match full);
--#
-- source: t/foreign_key.test:66
alter table t_34455
  add foreign key (a) references t3 (a) on update set default match full);
--#
-- source: t/foreign_key.test:71
alter table t_34455
  add foreign key (a) references t3 (a)
  on delete set default on delete set default);
--#
-- source: t/foreign_key.test:77
alter table t_34455
  add foreign key (a) references t3 (a)
  on update set default on update set default);
--#
-- source: t/foreign_key.test:81
drop table t_34455;
--#
-- source: t/foreign_key.test:91
CREATE TABLE t1(a INT PRIMARY KEY, b INT, FOREIGN KEY (b) REFERENCES non(a));
--#
-- source: t/foreign_key.test:96
CREATE TABLE t2(a INT PRIMARY KEY, b INT, FOREIGN KEY (b) REFERENCES t1(a));
--#
-- source: t/foreign_key.test:104
CREATE TABLE t1(a INT PRIMARY KEY, b INT REFERENCES non(a));
--#
-- source: t/foreign_key.test:124
CREATE TABLE t2(a INT PRIMARY KEY, b INT);
--#
-- source: t/foreign_key.test:131
SELECT CONSTRAINT_NAME FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE WHERE REFERENCED_TABLE_NAME = 't1';
--#
-- source: t/foreign_key.test:147
CREATE TABLE t2(a INT PRIMARY KEY, b INT UNIQUE);
--#
-- source: t/foreign_key.test:161
CREATE TABLE t1(a INT PRIMARY KEY, b INT,
FOREIGN KEY(b) REFERENCES name5678901234567890123456789012345678901234567890123456789012345.t2(a));
--#
-- source: t/foreign_key.test:164
CREATE TABLE t1(a INT PRIMARY KEY, b INT,
FOREIGN KEY(b) REFERENCES name5678901234567890123456789012345678901234567890123456789012345(a));
--#
-- source: t/foreign_key.test:167
CREATE TABLE t1(a INT PRIMARY KEY, b INT,
FOREIGN KEY(b) REFERENCES t2(name5678901234567890123456789012345678901234567890123456789012345));
--#
-- source: t/foreign_key.test:194
CREATE TABLE t1(c1 INT PRIMARY KEY);
--#
-- source: t/foreign_key.test:195
CREATE TABLE t2(c1 INT, FOREIGN KEY (c1) REFERENCES t1(c1));
--#
-- source: t/foreign_key.test:200
INSERT INTO t3 VALUES(1);
--#
-- source: t/foreign_key.test:205
INSERT INTO t4 VALUES(1);
--#
-- source: t/foreign_key.test:208
ALTER TABLE t4 RENAME TO t5;
--#
-- source: t/foreign_key.test:211
INSERT INTO t5 VALUES(1);
--#
-- source: t/foreign_key.test:216
INSERT INTO t6 VALUES(1);
--#
-- source: t/foreign_key.test:218
DROP TABLE t6, t1;
--#
-- source: t/foreign_key.test:224
CREATE TABLE t2(a INT, b INT, FOREIGN KEY(a) REFERENCES t1(a));
--#
-- source: t/foreign_key.test:225
SELECT constraint_name FROM information_schema.referential_constraints
  WHERE table_name = 't2' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:227
SELECT constraint_name FROM information_schema.table_constraints
  WHERE table_name = 't2' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:247
SELECT constraint_name FROM information_schema.referential_constraints
  WHERE table_name = 't3' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:249
SELECT constraint_name FROM information_schema.table_constraints
  WHERE table_name = 't3' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:252
SELECT constraint_name FROM information_schema.referential_constraints
  WHERE table_name = 't4' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:254
SELECT constraint_name FROM information_schema.table_constraints
  WHERE table_name = 't4' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:258
SELECT constraint_name FROM information_schema.referential_constraints
  WHERE table_name = 't5' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:260
SELECT constraint_name FROM information_schema.table_constraints
  WHERE table_name = 't5' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:263
SELECT constraint_name FROM information_schema.referential_constraints
  WHERE table_name = 't6' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:265
SELECT constraint_name FROM information_schema.table_constraints
  WHERE table_name = 't6' ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:270
CREATE TABLE `t6` (
  `a` int(11) DEFAULT NULL,
  `b` int(11) DEFAULT NULL,
  KEY `b` (`b`),
  KEY `a` (`a`),
  CONSTRAINT `t6_ibfk_2` FOREIGN KEY (`b`) REFERENCES `t1` (`a`),
  CONSTRAINT `t6_ibfk_3` FOREIGN KEY (`a`) REFERENCES `t1` (`a`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/foreign_key.test:349
CREATE TABLE t2 (a INT, FOREIGN KEY (a) REFERENCES t1(a));
--#
-- source: t/foreign_key.test:353
SELECT constraint_name FROM information_schema.referential_constraints
  WHERE table_name = 't12345678901234567890123456789012345678901234567890123456'
  ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:356
SELECT constraint_name FROM information_schema.table_constraints
  WHERE table_name = 't12345678901234567890123456789012345678901234567890123456'
  ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:359
DROP TABLE t12345678901234567890123456789012345678901234567890123456;
--#
-- source: t/foreign_key.test:361
CREATE TABLE t123456789012345678901234567890123456789012345678901234567(
  a INT, FOREIGN KEY (a) REFERENCES t1(a));
--#
-- source: t/foreign_key.test:363
CREATE TABLE t123456789012345678901234567890123456789012345678901234567890123(
  a INT, CONSTRAINT fk FOREIGN KEY (a) REFERENCES t1(a));
--#
-- source: t/foreign_key.test:365
DROP TABLE t123456789012345678901234567890123456789012345678901234567890123;
--#
-- source: t/foreign_key.test:370
CREATE TABLE t1(a INT PRIMARY KEY,
                b INT GENERATED ALWAYS AS (a+1) VIRTUAL UNIQUE);
--#
-- source: t/foreign_key.test:373
CREATE TABLE t2(a INT, FOREIGN KEY (a) REFERENCES t1(b));
--#
-- source: t/foreign_key.test:381
CREATE TABLE t2(a INT, b INT GENERATED ALWAYS AS (a+1) STORED UNIQUE);
--#
-- source: t/foreign_key.test:383
CREATE TABLE t3(a INT, b INT GENERATED ALWAYS AS (a+1) STORED UNIQUE,
                FOREIGN KEY (b) REFERENCES t1(a));
--#
-- source: t/foreign_key.test:390
CREATE TABLE t3(a INT, b INT GENERATED ALWAYS AS (a+1) STORED UNIQUE,
                FOREIGN KEY (b) REFERENCES t1(a) ON UPDATE CASCADE);
--#
-- source: t/foreign_key.test:396
CREATE TABLE t3(a INT, b INT GENERATED ALWAYS AS (a+1) STORED UNIQUE,
                FOREIGN KEY (b) REFERENCES t1(a) ON DELETE SET NULL);
--#
-- source: t/foreign_key.test:402
CREATE TABLE t3(a INT, b INT GENERATED ALWAYS AS (a+1) STORED UNIQUE,
                FOREIGN KEY (b) REFERENCES t1(a) ON UPDATE SET NULL);
--#
-- source: t/foreign_key.test:408
CREATE TABLE t3(a INT, b INT GENERATED ALWAYS AS (a+1) STORED UNIQUE,
                FOREIGN KEY (a) REFERENCES t1(a));
--#
-- source: t/foreign_key.test:415
CREATE TABLE t3(a INT, b INT GENERATED ALWAYS AS (a+1) STORED UNIQUE,
                FOREIGN KEY (a) REFERENCES t1(a) ON UPDATE CASCADE);
--#
-- source: t/foreign_key.test:421
CREATE TABLE t3(a INT, b INT GENERATED ALWAYS AS (a+1) STORED UNIQUE,
                FOREIGN KEY (a) REFERENCES t1(a) ON DELETE SET NULL);
--#
-- source: t/foreign_key.test:427
CREATE TABLE t3(a INT, b INT GENERATED ALWAYS AS (a+1) STORED UNIQUE,
                FOREIGN KEY (a) REFERENCES t1(a) ON UPDATE SET NULL);
--#
-- source: t/foreign_key.test:438
CREATE TABLE t2(a INT, b INT GENERATED ALWAYS AS (a+1) VIRTUAL UNIQUE,
                FOREIGN KEY(b) REFERENCES t1(a));
--#
-- source: t/foreign_key.test:441
CREATE TABLE t2(a INT, b INT GENERATED ALWAYS AS (a+1) VIRTUAL UNIQUE);
--#
-- source: t/foreign_key.test:446
CREATE TABLE t2(a INT, b INT, FOREIGN KEY(b) REFERENCES t1(a));
--#
-- source: t/foreign_key.test:454
CREATE TABLE t1(a INT PRIMARY KEY, b INT, INDEX(a, b));
--#
-- source: t/foreign_key.test:456
CREATE TABLE t2(a INT, b INT, FOREIGN KEY(a, b) REFERENCES t1(a, b));
--#
-- source: t/foreign_key.test:458
ALTER TABLE t2 DROP COLUMN a;
--#
-- source: t/foreign_key.test:460
ALTER TABLE t2 DROP COLUMN b;
--#
-- source: t/foreign_key.test:464
CREATE TABLE t2(a INT, b INT, INDEX idx(a, b),
                FOREIGN KEY(a, b) REFERENCES t1(a, b));
--#
-- source: t/foreign_key.test:474
CREATE TABLE t1 (PK VARCHAR(100) PRIMARY KEY);
--#
-- source: t/foreign_key.test:475
CREATE TABLE t2 (FK VARCHAR(100), FOREIGN KEY(FK) REFERENCES t1 (PK), KEY(FK));
--#
-- source: t/foreign_key.test:484
CREATE TABLE t1(fld1 INT NOT NULL PRIMARY KEY);
--#
-- source: t/foreign_key.test:486
CREATE TABLE t2(fld1 INT NOT NULL, fld2 INT AS (fld1) VIRTUAL, KEY(fld2),
		FOREIGN KEY(fld1) REFERENCES t1(fld1) ON UPDATE CASCADE);
--#
-- source: t/foreign_key.test:492
UPDATE t1 SET fld1= 2;
--#
-- source: t/foreign_key.test:505
UPDATE t1 SET fld1= 3;
--#
-- source: t/foreign_key.test:519
CREATE TABLE t1 (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100) UNIQUE);
--#
-- source: t/foreign_key.test:521
CREATE TABLE t2 (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100), fname VARCHAR(100), FOREIGN KEY (fname) REFERENCES t1 (name) ON UPDATE CASCADE ON DELETE CASCADE);
--#
-- source: t/foreign_key.test:537
INSERT INTO t1(name) VALUES ('test1');
--#
-- source: t/foreign_key.test:538
INSERT INTO t2(name, fname) VALUES ('test1', 'test1');
--#
-- source: t/foreign_key.test:540
UPDATE t1 SET name=CONCAT('St', UNHEX('C3A5') ,'le') WHERE name = 'test1';
--#
-- source: t/foreign_key.test:542
SELECT id, HEX(name), LENGTH(name), CHAR_LENGTH(name) FROM t1;
--#
-- source: t/foreign_key.test:543
SELECT id, HEX(fname), LENGTH(fname), CHAR_LENGTH(fname) FROM t2;
--#
-- source: t/foreign_key.test:546
SELECT t1.name, t2.fname FROM t1, t2 WHERE t1.name <> t2.fname;
--#
-- source: t/foreign_key.test:549
UPDATE t1 SET name=CONCAT('Wroc', UNHEX('C582') ,'aw') WHERE id = 1;
--#
-- source: t/foreign_key.test:551
INSERT INTO t1(name) VALUES ('test2');
--#
-- source: t/foreign_key.test:552
INSERT INTO t2(name, fname) VALUES ('test2', 'test2');
--#
-- source: t/foreign_key.test:555
DELETE FROM t1 WHERE id=2;
--#
-- source: t/foreign_key.test:559
INSERT INTO t1(name) VALUES ('unrelated');
--#
-- source: t/foreign_key.test:564
UPDATE t1 SET name=CONCAT('Wroc', UNHEX('C582') ,'aw') WHERE name='unrelated';
--#
-- source: t/foreign_key.test:579
CREATE TABLE grandparent (gpf1 INT PRIMARY KEY, gpf2 INT);
--#
-- source: t/foreign_key.test:581
INSERT INTO grandparent VALUES (1,10), (2,20);
--#
-- source: t/foreign_key.test:583
CREATE TABLE parent (
  pf1 INT PRIMARY KEY, pf2 INT, sleep_dummy INT,
  CONSTRAINT pc1 FOREIGN KEY (pf2) REFERENCES grandparent (gpf1)
  ON DELETE NO ACTION ON UPDATE NO ACTION);
--#
-- source: t/foreign_key.test:588
INSERT INTO parent VALUES (1,1,0), (2,2,0);
--#
-- source: t/foreign_key.test:590
CREATE TABLE child (
  cf1 INT PRIMARY KEY, cf2 INT,
  CONSTRAINT cc1 FOREIGN KEY (cf2) REFERENCES parent (pf1)
  ON DELETE NO ACTION ON UPDATE NO ACTION);
--#
-- source: t/foreign_key.test:595
INSERT INTO child VALUES (1,1), (2,2);
--#
-- source: t/foreign_key.test:606
SELECT COUNT(*) = 1
    FROM information_schema.processlist
    WHERE id = @conA_id AND state LIKE 'user sleep';
--#
-- source: t/foreign_key.test:615
UPDATE grandparent SET gpf2= 4;
--#
-- source: t/foreign_key.test:616
UPDATE grandparent SET gpf2= 100 * gpf1;
--#
-- source: t/foreign_key.test:633
DROP TABLE grandparent;
--#
-- source: t/foreign_key.test:656
CREATE TABLE parent (pk INT PRIMARY KEY);
--#
-- source: t/foreign_key.test:668
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "CREATE TABLE child%";
--#
-- source: t/foreign_key.test:685
CREATE TABLE IF NOT EXISTS child (fk INT, FOREIGN KEY (fk) REFERENCES parent(pk));
--#
-- source: t/foreign_key.test:702
CREATE TABLE child (fk INT, FOREIGN KEY (fk) REFERENCES parent(pk));
--#
-- source: t/foreign_key.test:728
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "CREATE TABLE parent%";
--#
-- source: t/foreign_key.test:745
CREATE TABLE IF NOT EXISTS parent (pk INT PRIMARY KEY);
--#
-- source: t/foreign_key.test:779
CREATE TABLE child (fk INT, FOREIGN KEY (fk) REFERENCES parent(pk) ON DELETE CASCADE);
--#
-- source: t/foreign_key.test:792
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "SELECT * FROM child";
--#
-- source: t/foreign_key.test:819
CREATE TABLE child2 LIKE child;
--#
-- source: t/foreign_key.test:831
CREATE TABLE parent_source (pk INT PRIMARY KEY);
--#
-- source: t/foreign_key.test:860
CREATE TABLE IF NOT EXISTS parent LIKE parent_source;
--#
-- source: t/foreign_key.test:886
DROP TABLE child, parent_source;
--#
-- source: t/foreign_key.test:896
CREATE TABLE source (fk INT);
--#
-- source: t/foreign_key.test:897
INSERT INTO source VALUES (NULL);
--#
-- source: t/foreign_key.test:901
SELECT * FROM source FOR UPDATE;
--#
-- source: t/foreign_key.test:911
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "System lock" AND
        info LIKE "CREATE TABLE child%";
--#
-- source: t/foreign_key.test:918
INSERT INTO parent VALUES (1);
--#
-- source: t/foreign_key.test:923
ALTER TABLE parent ADD COLUMN a INT;
--#
-- source: t/foreign_key.test:964
CREATE TABLE parent2 (pk INT PRIMARY KEY);
--#
-- source: t/foreign_key.test:977
DROP TABLE parent2;
--#
-- source: t/foreign_key.test:1133
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "DROP TABLES child";
--#
-- source: t/foreign_key.test:1173
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "DROP TABLES parent";
--#
-- source: t/foreign_key.test:1242
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "RENAME TABLES child%";
--#
-- source: t/foreign_key.test:1282
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "RENAME TABLES parent%";
--#
-- source: t/foreign_key.test:1314
CREATE TABLE child (fk INT, FOREIGN KEY (fk) REFERENCES parent1(pk));
--#
-- source: t/foreign_key.test:1381
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "SELECT * FROM child1";
--#
-- source: t/foreign_key.test:1414
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "ALTER TABLE child%";
--#
-- source: t/foreign_key.test:1435
ALTER TABLE child RENAME TO child1;
--#
-- source: t/foreign_key.test:1454
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "ALTER TABLE parent%";
--#
-- source: t/foreign_key.test:1475
ALTER TABLE parent RENAME TO parent1;
--#
-- source: t/foreign_key.test:1582
CREATE TABLE child (fk INT);
--#
-- source: t/foreign_key.test:1730
CREATE TABLE parent (pk INT NOT NULL, UNIQUE u(pk));
--#
-- source: t/foreign_key.test:1995
DELETE FROM parent;
--#
-- source: t/foreign_key.test:2329
CREATE TABLE t (pk INTEGER PRIMARY KEY, fk_i INTEGER,
  CONSTRAINT xxxxxxxxx1xxxxxxxxx2xxxxxxxxx3xxxxxxxxx4xxxxxxxxx5xxxxxxxxx6xxxxx
  FOREIGN KEY (fk_i) REFERENCES x(x));
--#
-- source: t/foreign_key.test:2335
CREATE TABLE t (pk INTEGER PRIMARY KEY, fk_i INTEGER,
  FOREIGN KEY (fk_i) REFERENCES x(xxxxxxxxx1xxxxxxxxx2xxxxxxxxx3xxxxxxxxx4xxxxxxxxx5xxxxxxxxx6xxxxx));
--#
-- source: t/foreign_key.test:2340
CREATE TABLE t (pk INTEGER PRIMARY KEY, fk_i INTEGER,
  FOREIGN KEY (fk_i) REFERENCES x(`x `));
--#
-- source: t/foreign_key.test:2347
CREATE TABLE parent(pk INTEGER PRIMARY KEY, i INTEGER, fk_i INTEGER,
  UNIQUE KEY parent_i_key(i),
  FOREIGN KEY (fk_i) REFERENCES parent(i));
--#
-- source: t/foreign_key.test:2351
CREATE TABLE child(pk INTEGER PRIMARY KEY, fk_i INTEGER,
  FOREIGN KEY (fk_i) REFERENCES parent(i));
--#
-- source: t/foreign_key.test:2368
CREATE TABLE parent(pk INTEGER PRIMARY KEY, i INTEGER,
  UNIQUE KEY parent_i_key(i));
--#
-- source: t/foreign_key.test:2409
ALTER TABLE child1 RENAME TO child;
--#
-- source: t/foreign_key.test:2410
INSERT INTO child VALUES (NULL);
--#
-- source: t/foreign_key.test:2411
DELETE FROM parent1;
--#
-- source: t/foreign_key.test:2414
ALTER TABLE parent1 RENAME TO parent;
--#
-- source: t/foreign_key.test:2423
INSERT INTO child1 VALUES (NULL);
--#
-- source: t/foreign_key.test:2426
DROP TABLE child1;
--#
-- source: t/foreign_key.test:2431
CREATE TABLE child (fk INT, FOREIGN KEY(fk) REFERENCES parent1(pk) ON DELETE CASCADE);
--#
-- source: t/foreign_key.test:2456
CREATE TABLE t1 (pk INT PRIMARY KEY, fk INT,
                 FOREIGN KEY (fk) REFERENCES t1 (pk));
--#
-- source: t/foreign_key.test:2458
SELECT constraint_name, table_name, column_name, referenced_column_name
  FROM information_schema.key_column_usage
  WHERE table_schema='test' AND table_name='t1'
  ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:2479
ALTER TABLE t1 RENAME COLUMN pk TO id;
--#
-- source: t/foreign_key.test:2499
CREATE TABLE t2 (fk INT, FOREIGN KEY (fk) REFERENCES t1 (pk));
--#
-- source: t/foreign_key.test:2500
SELECT constraint_name, table_name, column_name, referenced_column_name
  FROM information_schema.key_column_usage
  WHERE table_schema='test' AND table_name='t2'
  ORDER BY constraint_name;
--#
-- source: t/foreign_key.test:2541
CREATE TABLE t1 (pk INT PRIMARY KEY, u1 INT, u2 INT, fk1 INT, fk2 INT,
                 UNIQUE (u1), UNIQUE (u2),
                 FOREIGN KEY (fk1) REFERENCES t1 (u1),
                 FOREIGN KEY (fk2) REFERENCES t1 (u2));
--#
-- source: t/foreign_key.test:2549
ALTER TABLE t1 RENAME COLUMN u1 TO u3;
--#
-- source: t/foreign_key.test:2554
ALTER TABLE t1 RENAME COLUMN u3 TO u4, RENAME COLUMN u2 TO u5;
--#
-- source: t/foreign_key.test:2560
CREATE TABLE t1 (pk INT PRIMARY KEY, u1 INT, u2 INT, UNIQUE (u1), UNIQUE (u2));
--#
-- source: t/foreign_key.test:2561
CREATE TABLE t2 (fk1 INT, fk2 INT,
                FOREIGN KEY (fk1) REFERENCES t1 (u1),
                FOREIGN KEY (fk2) REFERENCES t1 (u2));
--#
-- source: t/foreign_key.test:2585
CREATE TABLE t1 (u INT NOT NULL, UNIQUE u(u));
--#
-- source: t/foreign_key.test:2589
CREATE TABLE t2 (fk INT, FOREIGN KEY (fk) REFERENCES t1 (u));
--#
-- source: t/foreign_key.test:2593
CREATE TABLE t3 (fk INT, FOREIGN KEY (fk) REFERENCES t1 (u));
--#
-- source: t/foreign_key.test:2609
ALTER TABLE t1 RENAME TO t4;
--#
-- source: t/foreign_key.test:2628
CREATE TABLE t1 (i INT PRIMARY KEY);
--#
-- source: t/foreign_key.test:2629
CREATE TABLE t2 (j INT, FOREIGN KEY (j) REFERENCES t1 (i) ON DELETE CASCADE);
--#
-- source: t/foreign_key.test:2630
CREATE TABLE t3 (k INT);
--#
-- source: t/foreign_key.test:4053
CREATE FUNCTION f1() RETURNS INT SQL SECURITY INVOKER
BEGIN
  INSERT INTO t2 (fld1, fld2) VALUES (1, 2);
  RETURN 0;
END|

CREATE FUNCTION f2() RETURNS INT SQL SECURITY DEFINER
BEGIN
  INSERT INTO t2 (fld1, fld2) VALUES (1, 2);
  RETURN 0;
END|

DELIMITER ;|

--echo 
CREATE SQL SECURITY INVOKER VIEW v1 AS SELECT * FROM t2;
CREATE SQL SECURITY DEFINER VIEW v2 AS SELECT * FROM t2;

--echo 
CREATE USER user1@localhost;
CREATE USER user2@localhost;
CREATE USER user3@localhost;
CREATE USER user4@localhost;
CREATE USER user5@localhost;
CREATE USER user6@localhost;
CREATE USER user7@localhost;
GRANT INSERT (fld1, fld2) ON t2 TO user1@localhost;
GRANT INSERT ON v1 TO user2@localhost;
GRANT INSERT ON v2 TO user2@localhost;
GRANT SYSTEM_USER ON *.* TO user2@localhost;
GRANT SET_ANY_DEFINER ON *.* TO user2@localhost;
GRANT EXECUTE ON PROCEDURE p1 TO user2@localhost;
GRANT EXECUTE ON PROCEDURE p2 TO user2@localhost;
GRANT EXECUTE ON FUNCTION f1 TO user2@localhost;
GRANT EXECUTE ON FUNCTION f2 TO user2@localhost;
GRANT SELECT, DELETE, INSERT, UPDATE on wl8910db.* to user4@localhost;
GRANT SELECT, DELETE, INSERT, UPDATE on wl8910db.parent to user5@localhost;
GRANT SELECT, DELETE, INSERT, UPDATE on wl8910db.parent to user6@localhost;
GRANT SELECT, DELETE, INSERT, UPDATE on wl8910db.child to user6@localhost;
GRANT SELECT ON wl8910db.* TO user7@localhost;
GRANT DELETE ON wl8910db.parent TO user7@localhost;

--enable_connect_log

connect (con1, localhost, user1,,wl8910db);
--echo 
--error ER_NO_REFERENCED_ROW_2
INSERT INTO t2 (fld1, fld2) VALUES (1, 2);

--echo 
INSERT IGNORE INTO t2 (fld1, fld2) VALUES (1, 2);
SHOW WARNINGS;

connection default;
GRANT SELECT ON t1 TO user1@localhost;

connection con1;
--error ER_NO_REFERENCED_ROW_2
INSERT INTO t2 (fld1, fld2) VALUES (1, 2);

connection default;
ALTER TABLE t2 ADD CONSTRAINT fk3 FOREIGN KEY (fld2) REFERENCES t3(fld1);

connection con1;
--echo 
--error ER_NO_REFERENCED_ROW_2
INSERT INTO t2 (fld1, fld2) VALUES (1, 2);

--echo 
INSERT IGNORE INTO t2 (fld1, fld2) VALUES (1, 2);
SHOW WARNINGS;

connection default;
GRANT SELECT ON t3 TO user1@localhost;

connection con1;
--error ER_NO_REFERENCED_ROW_2
INSERT INTO t2 (fld1, fld2) VALUES (1, 2);

connection default;
GRANT INSERT (fld1, fld2) ON t2 TO user2@localhost;
GRANT CREATE ROUTINE ON wl8910db.* TO user2@localhost;

--echo 
connect (con2, localhost, user2,,wl8910db);

--echo 
--echo 
--error ER_NO_REFERENCED_ROW_2
CALL p1();

--echo 
--echo 
--error ER_NO_REFERENCED_ROW_2
CALL p2();

--echo 
--echo 
--error ER_NO_REFERENCED_ROW_2
SELECT f1();

--echo 
--echo 
--error ER_NO_REFERENCED_ROW_2
SELECT f2();

--echo 

--echo 
--echo 
--error ER_NO_REFERENCED_ROW_2
INSERT INTO v1 VALUES (1, 2);

--echo 
--echo 
--echo 
--error ER_NO_REFERENCED_ROW_2
INSERT INTO v2 VALUES (1, 2);

connection default;
GRANT SELECT ON t1 TO user2@localhost;
GRANT SELECT ON t3 TO user2@localhost;
GRANT CREATE VIEW ON wl8910db.* TO user2@localhost;

disconnect con2;
connect (con2, localhost, user2,,wl8910db);

--echo 
--echo 
--echo 
--error ER_NO_REFERENCED_ROW_2
INSERT INTO v2 VALUES (1, 2);

--echo 

--echo 
--echo 

CREATE DEFINER=root@localhost PROCEDURE p3() SQL SECURITY DEFINER
INSERT INTO t2 (fld1, fld2) VALUES (1, 2);

DELIMITER;
--#
-- source: t/foreign_key_binlog.test:19
CREATE TABLE t1 (f1 INT PRIMARY KEY);
--#
-- source: t/foreign_key_binlog.test:20
CREATE TABLE t2 (f1 INT PRIMARY KEY, f2 INT, UNIQUE KEY(f2), FOREIGN KEY (f2) REFERENCES t1(f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_binlog.test:21
CREATE TABLE t22 (f1 INT PRIMARY KEY, f2 INT, FOREIGN KEY (f2) REFERENCES t1(f1) ON DELETE SET NULL ON UPDATE SET NULL);
--#
-- source: t/foreign_key_binlog.test:22
CREATE TABLE t3 (f1 INT PRIMARY KEY, f2 INT, UNIQUE KEY(f2), FOREIGN KEY (f2) REFERENCES t2(f2) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_binlog.test:23
CREATE TABLE t4 (f1 INT PRIMARY KEY, f2 INT, FOREIGN KEY (f2) REFERENCES t3(f2) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_binlog.test:25
INSERT INTO t2 VALUES (1, 1),(2, 2),(3, 3);
--#
-- source: t/foreign_key_binlog.test:26
INSERT INTO t22 VALUES (1, 1),(2, 2),(3, 3);
--#
-- source: t/foreign_key_binlog.test:27
INSERT INTO t3 VALUES (1, 1),(2, 2),(3, 3);
--#
-- source: t/foreign_key_binlog.test:28
INSERT INTO t4 VALUES (1, 1),(2, 2),(3, 3);
--#
-- source: t/foreign_key_binlog.test:29
DELETE FROM t1 WHERE f1=2;
--#
-- source: t/foreign_key_binlog.test:30
UPDATE t1 SET f1=5 WHERE f1=3;
--#
-- source: t/foreign_key_binlog.test:36
DELETE FROM t22;
--#
-- source: t/foreign_key_binlog.test:37
DELETE FROM t3;
--#
-- source: t/foreign_key_binlog.test:38
DELETE FROM t4;
--#
-- source: t/foreign_key_binlog.test:39
DROP TABLE t4, t3, t22, t2, t1;
--#
-- source: t/foreign_key_binlog.test:54
SELECT * FROM t2 ORDER BY f1;
--#
-- source: t/foreign_key_binlog.test:55
SELECT * FROM t22 ORDER BY f1;
--#
-- source: t/foreign_key_binlog.test:56
SELECT * FROM t3 ORDER BY f1;
--#
-- source: t/foreign_key_binlog.test:57
SELECT * FROM t4 ORDER BY f1;
--#
-- source: t/foreign_key_binlog.test:78
CREATE TABLE t2 (f1 INT PRIMARY KEY, f2 INT, FOREIGN KEY (f2) REFERENCES t1(f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_binlog.test:79
CREATE TABLE t3 (f1 INT PRIMARY KEY, f2 INT, FOREIGN KEY (f2) REFERENCES t1(f1) ON DELETE SET NULL ON UPDATE SET NULL);
--#
-- source: t/foreign_key_binlog.test:81
INSERT INTO t2 VALUES (1, 1),(2, 2),(3, 3), (4, 4), (5, 5);
--#
-- source: t/foreign_key_binlog.test:82
INSERT INTO t3 VALUES (1, 1),(2, 2),(3, 3), (4, 4), (5, 5);
--#
-- source: t/foreign_key_binlog.test:85
UPDATE t1 SET f1=9 WHERE f1=3;
--#
-- source: t/foreign_key_binlog.test:87
DELETE FROM t1 WHERE f1=4;
--#
-- source: t/foreign_key_binlog.test:89
UPDATE t1 SET f1=10 WHERE f1=5;
--#
-- source: t/foreign_key_binlog.test:98
DROP TABLE t3, t2, t1;
--#
-- source: t/foreign_key_binlog.test:124
CREATE TABLE logtable (action VARCHAR(128), oldval INT, newval INT);
--#
-- source: t/foreign_key_cascade.test:13
CREATE TABLE t2 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t1 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:16
CREATE TABLE t3 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t2 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:18
INSERT INTO t3 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:19
CREATE TABLE t4 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t3 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:21
INSERT INTO t4 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:22
CREATE TABLE t5 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t4 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:24
INSERT INTO t5 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:25
CREATE TABLE t6 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t5 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:27
INSERT INTO t6 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:28
CREATE TABLE t7 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t6 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:30
INSERT INTO t7 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:31
CREATE TABLE t8 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t7 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:33
INSERT INTO t8 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:34
CREATE TABLE t9 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t8 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:36
INSERT INTO t9 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:37
CREATE TABLE t10 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t9 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:39
INSERT INTO t10 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:40
CREATE TABLE t11 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t10 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:42
INSERT INTO t11 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:43
CREATE TABLE t12 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t11 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:45
INSERT INTO t12 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:46
CREATE TABLE t13 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t12 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:48
INSERT INTO t13 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:49
CREATE TABLE t14 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t13 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:51
INSERT INTO t14 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:52
CREATE TABLE t15 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t14 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:54
INSERT INTO t15 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:55
CREATE TABLE t16 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t15 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:57
INSERT INTO t16 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:58
CREATE TABLE t17 (f1 INT UNIQUE KEY,
  FOREIGN KEY (f1) REFERENCES t16 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: t/foreign_key_cascade.test:60
INSERT INTO t17 VALUES (1), (2);
--#
-- source: t/foreign_key_cascade.test:62
UPDATE t1 SET f1=5 where f1=2;
--#
-- source: t/foreign_key_cascade.test:64
DELETE FROM t1 where f1=1;
--#
-- source: t/foreign_key_cascade.test:65
SELECT * from t1 ORDER BY f1;
--#
-- source: t/foreign_key_cascade.test:66
DELETE FROM t16;
--#
-- source: t/foreign_key_cascade.test:70
DROP TABLE t17, t16, t15, t14, t13, t12, t11, t10, t9, t8, t7, t6, t5, t4, t3, t2, t1;
--#
-- source: t/foreign_key_cascade.test:85
CREATE TABLE p1 ( c1_p1 INT PRIMARY KEY ) ENGINE = InnoDB;
--#
-- source: t/foreign_key_cascade.test:86
CREATE TABLE q1 ( c1 INT , c2 VARCHAR(10), c3 NUMERIC(4,1) , c4 DATETIME,c5 VARCHAR(20), PRIMARY KEY (c1,c2,c3)) ENGINE = InnoDB;
--#
-- source: t/foreign_key_cascade.test:91
CREATE PROCEDURE create_table(IN i INT,IN max_table_num INT)
BEGIN
  WHILE (i <= max_table_num) DO
    SET @GetName1 = CONCAT('CREATE TABLE p',i, '(c1_p',i,' INT,',' CONSTRAINT FOREIGN KEY (`c1_p',i,'`) REFERENCES p',i-1,'(`c1_p',i-1,'`)', ' ON DELETE SET NULL ON UPDATE SET NULL ) ENGINE = InnoDB;' );
    SET @GetName2 = CONCAT('CREATE TABLE q',i,'(c1 INT , c2 VARCHAR(10), c3 numeric(4,1) , c4 DATETIME,c5 VARCHAR(20),CONSTRAINT FOREIGN  KEY (c1,c2,c3) REFERENCES q',i-1,'(c1,c2,c3) ON DELETE SET NULL ON UPDATE SET NULL , index(c1,c2) ) ENGINE = InnoDB;');
    PREPARE stmt_1 FROM @GetName1;
    EXECUTE stmt_1;
    PREPARE stmt_2 FROM @GetName2;
    EXECUTE stmt_2;
    SET i = i + 1;
  END WHILE;
END|
DELIMITER ;|
SET restrict_fk_on_non_standard_key=OFF;
CALL create_table(2,15);
SET restrict_fk_on_non_standard_key=ON;

DELIMITER;
--#
-- source: t/foreign_key_cascade.test:109
CREATE PROCEDURE insert_table_rows(IN tablename CHAR(10), IN i INT,IN j INT,IN table_type INT)
BEGIN
  WHILE (i <= j) DO
    IF(table_type < 2) THEN
       SET @GetName1 = CONCAT('INSERT INTO ', tableName, ' VALUES (',i,');');
    ELSE
       SET @GetName1 = CONCAT('INSERT INTO ', tableName, ' VALUES (',i,',REPEAT("a",10),',i+0.5,',now(),REPEAT("b",10));');
    END IF;
    PREPARE stmt_3 FROM @GetName1;
    EXECUTE stmt_3;
    SET i = i + 1;
  END WHILE;
END|
DELIMITER ;|

DELIMITER;
--#
-- source: t/foreign_key_cascade.test:125
CREATE PROCEDURE populate_tables(IN i INT,IN max_table_num INT,IN start_row INT , IN end_row INT)
BEGIN
  WHILE (i <= max_table_num) DO
    SET @GetName1 = CONCAT("CALL insert_table_rows ('p", i,"'",",",start_row,",",end_row,",1);");
    SET @GetName2 = CONCAT("CALL insert_table_rows ('q", i,"'",",",start_row,",",end_row,",2);");
    PREPARE stmt5 FROM @GetName1;
    EXECUTE stmt5;
    PREPARE stmt6 FROM @GetName2;
    EXECUTE stmt6;
    SET i = i + 1;
  END WHILE;
END|
DELIMITER ;|
CALL populate_tables(1,15,1,10);

DELIMITER;
--#
-- source: t/foreign_key_cascade.test:141
CREATE PROCEDURE count_nulls_in_p(IN i INT,IN max_table_num INT)
BEGIN
  WHILE (i <= max_table_num) DO
    SET @GetName1 = CONCAT("SELECT COUNT(*) AS 'p",i," NULL count' FROM p",i," WHERE c1_p",i," IS NULL;");
    PREPARE stmt7 FROM @GetName1;
    EXECUTE stmt7;
    SET i = i + 1;
  END WHILE;
END|
DELIMITER ;|

DELIMITER;
--#
-- source: t/foreign_key_cascade.test:153
CREATE PROCEDURE count_nulls_in_q(IN i INT,IN max_table_num INT)
BEGIN
  WHILE (i <= max_table_num) DO
    SET @GetName1 = CONCAT("SELECT COUNT(*) AS 'q",i," NULL count' FROM q",i," WHERE c1 IS NULL OR c2 IS NULL OR c3 IS NULL;");
    PREPARE stmt8 FROM @GetName1;
    EXECUTE stmt8;
    SET i = i + 1;
  END WHILE;
END|
DELIMITER ;|

DELIMITER;
--#
-- source: t/foreign_key_cascade.test:165
CREATE PROCEDURE delete_from_tables(IN i INT,IN min_table_num INT)
BEGIN
  WHILE (i >= min_table_num) DO
    SET @GetName1 = CONCAT("DELETE FROM p",i,";");
    SET @GetName2 = CONCAT("DELETE FROM q",i,";");
    PREPARE stmt9 FROM @GetName1;
    EXECUTE stmt9;
    PREPARE stmt10 FROM @GetName2;
    EXECUTE stmt10;
    SET i = i - 1;
  END WHILE;
END|
DELIMITER ;|

--enable_query_log


SELECT * FROM p1;
SELECT * FROM p15;
CALL count_nulls_in_p(2,14);

UPDATE p1 SET c1_p1 = 55 where c1_p1 = 5;
SELECT * FROM p1;
SELECT * FROM p15 order by c1_p15;
CALL count_nulls_in_p(2,14);

SELECT c1,c2,c3,c5 FROM q1;
SELECT c1,c2,c3,c5 FROM q15;
CALL count_nulls_in_q(2,14);

UPDATE q1 SET c2 = 'bb' where c1 = 7;

SELECT c1,c2,c3,c5 FROM q1;
SELECT c1,c2,c3,c5 FROM q15;
CALL count_nulls_in_q(2,14);


DELETE FROM p1 where c1_p1 = 2;
SELECT * FROM p1;
SELECT * FROM p15 order by c1_p15;
CALL count_nulls_in_p(2,14);

DELETE FROM q1 WHERE c1=3;
SELECT c1,c2,c3,c5 FROM q1;
SELECT c1,c2,c3,c5 FROM q15;
CALL count_nulls_in_q(2,14);

--echo 
--echo 
--echo 
CALL mtr.add_suppression("Cannot delete/update rows with cascading foreign key constraints that exceed max depth of 15. Please drop excessive foreign constraints and try again");

CALL delete_from_tables(15,1);
SET restrict_fk_on_non_standard_key=OFF;
CALL create_table(16,16);
SET restrict_fk_on_non_standard_key=ON;

CALL populate_tables(1,16,1,10);

--error ER_FK_DEPTH_EXCEEDED
UPDATE p1 SET c1_p1 = 55 WHERE c1_p1 = 5;
SELECT * FROM p1;
SELECT * FROM p16;
CALL count_nulls_in_p(2,15);

--error ER_FK_DEPTH_EXCEEDED
UPDATE q1 SET c2 = 'bb' WHERE c1 = 7;
SELECT c1,c2,c3,c5 FROM q1;
SELECT c1,c2,c3,c5 FROM q16;
CALL count_nulls_in_q(2,15);



--error ER_FK_DEPTH_EXCEEDED
DELETE FROM p1 WHERE c1_p1 = 2;
SELECT * FROM p1;
SELECT * FROM p16;
CALL count_nulls_in_p(2,15);

--error ER_FK_DEPTH_EXCEEDED
DELETE FROM q1 WHERE c1 = 9;
SELECT c1,c2,c3,c5 FROM q1;
SELECT c1,c2,c3,c5 FROM q16;
CALL count_nulls_in_q(2,15);


DROP DATABASE test1;
use test;

--echo 
--echo 
--echo 
--echo 
--echo 
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 INT);
INSERT INTO t1 VALUES (1,1), (2,2), (3,3);
CREATE TABLE t2 (f1 INT PRIMARY KEY, f2 INT);
INSERT INTO t2 VALUES (1,1), (2,2), (3,3);
CREATE TABLE t3 (f1 INT, f2 INT, f3 INT, f4 INT,
  FOREIGN KEY (f1) REFERENCES t1 (f1) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (f2) REFERENCES t2 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
INSERT INTO t3 VALUES (1,1,1,1);
INSERT INTO t3 VALUES (2,2,2,2);
INSERT INTO t3 VALUES (3,3,3,3);
DELETE FROM t1 WHERE f1=1;
UPDATE t2 set f1=5 where f1=2;
SELECT * FROM t1;
SELECT * FROM t2;
SELECT * FROM t3;
DROP TABLE t1, t2, t3;

--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 INT);
INSERT INTO t1 VALUES (1,1), (2,2);
CREATE TABLE t2 (f1 INT PRIMARY KEY, f2 INT,
  FOREIGN KEY (f1) REFERENCES t1 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
INSERT INTO t2 VALUES (1,1), (2,2);
CREATE TABLE t3 (f1 INT PRIMARY KEY, f2 INT,
  FOREIGN KEY (f1) REFERENCES t2 (f1) ON DELETE CASCADE ON UPDATE CASCADE);
INSERT INTO t3 VALUES (1,1), (2,2);
CREATE TABLE t4 (f1 INT PRIMARY KEY, f2 INT,
  FOREIGN KEY (f1) REFERENCES t3 (f1) ON DELETE RESTRICT ON UPDATE RESTRICT);
INSERT INTO t4 VALUES (1,1), (2,2);

--error ER_ROW_IS_REFERENCED_2
DELETE FROM t1 WHERE f1=1;

--error ER_ROW_IS_REFERENCED_2
UPDATE t1 set f1=3 where f1=2;

SELECT * FROM t1;
SELECT * FROM t4;
DROP TABLE t4, t3, t2, t1;

--echo 
--echo 
--echo 
--echo 
--echo 
CREATE TABLE t1(s1 INT PRIMARY KEY);
CREATE TABLE t2(s1 INT, FOREIGN KEY (s1) REFERENCES t1(s1) ON DELETE CASCADE);
SET restrict_fk_on_non_standard_key=OFF;
CREATE TABLE t3(s1 INT, FOREIGN KEY (s1) REFERENCES t2(s1) ON DELETE SET NULL);
SET restrict_fk_on_non_standard_key=ON;

INSERT INTO t1 VALUES (1),(2),(3);
INSERT INTO t2 VALUES (1),(2),(3);
INSERT INTO t3 VALUES (1),(2),(3);
SELECT * FROM t1;
SELECT * FROM t2;
SELECT * FROM t3;

DELETE FROM t1 WHERE s1=2;
SELECT * FROM t1 ORDER BY s1;
SELECT * FROM t2 ORDER BY s1;
SELECT * FROM t3 ORDER BY s1;

DROP TABLE t3, t2, t1;

--echo 
--echo 
--echo 
--echo 
CREATE TABLE country(countryid INT PRIMARY KEY);
CREATE TABLE state(stateid INT, countryid INT, PRIMARY KEY(stateid),
  FOREIGN KEY (countryid) REFERENCES country(countryid) ON UPDATE CASCADE ON DELETE CASCADE);
CREATE TABLE city(cityid INT, stateid INT, PRIMARY KEY(cityid),
  FOREIGN KEY (stateid) REFERENCES state(stateid) ON UPDATE CASCADE ON DELETE CASCADE);
INSERT INTO country VALUES (1);
INSERT INTO country VALUES (2);
INSERT INTO state VALUES (10, 1);
INSERT INTO state VALUES (20, 2);
INSERT INTO city VALUES (100, 10);
INSERT INTO city VALUES (200, 20);

DELETE FROM country where countryid=2;
SELECT * FROM city;

DROP TABLE city, state, country;

--echo 
--echo 
--echo 
--echo 
CREATE TABLE parent(f1 INT PRIMARY KEY);
CREATE TABLE child (f1 INT, UNIQUE KEY(f1),
FOREIGN KEY(f1) REFERENCES parent(f1) ON UPDATE CASCADE);
CREATE TABLE grandchild (f1 INT, UNIQUE KEY(f1),
FOREIGN KEY(f1) REFERENCES parent(f1) ON UPDATE CASCADE);
INSERT INTO parent (f1) VALUES (1),(2);
INSERT INTO child (f1) VALUES (1),(2);
INSERT INTO grandchild (f1) VALUES (1),(2);
UPDATE parent SET f1=f1+100 WHERE f1=1;
SELECT * FROM parent;
SELECT * FROM child;
SELECT * FROM grandchild;
DROP TABLE parent, child, grandchild;

--echo 
--echo 
--echo 
--echo 
CREATE TABLE parent (idp INT NOT NULL PRIMARY KEY, namep CHAR(20) UNIQUE);

CREATE TABLE child (idc INT NOT NULL PRIMARY KEY, namec CHAR(20),
FOREIGN KEY (namec) REFERENCES parent(namep) ON UPDATE CASCADE);

INSERT INTO parent (idp, namep) VALUE (1,'one'), (2,'two'), (3,'three');
INSERT INTO child (idc, namec) VALUE (1,'one'), (11,'one'), (2,'two'),
  (22,'two'), (3,'three'), (33,'three');

UPDATE parent SET idp = 4,namep = 'four' WHERE idp = 3;

SELECT * FROM parent ORDER BY idp;
SELECT * FROM child ORDER BY idc;

UPDATE parent SET namep = NULL WHERE idp = 4;

SELECT idp, namep, ISNULL(namep) FROM parent ORDER BY idp;
SELECT idc, namec, ISNULL(namec) FROM child ORDER BY idc;

DROP TABLE child;
DROP TABLE parent;

--echo 
--echo 
--echo 
--echo 
--echo 
CREATE TABLE parent(
  id INT AUTO_INCREMENT PRIMARY KEY,
  f1 INT, UNIQUE INDEX (f1));
CREATE TABLE child(
  id INT AUTO_INCREMENT PRIMARY KEY,
  f2 INT NOT NULL,
  FOREIGN KEY (f2) REFERENCES parent(f1) ON UPDATE CASCADE
);

INSERT INTO parent (f1) VALUE (2),(4),(8);
INSERT INTO child (f2) VALUE (2),(4),(8);

--error ER_ROW_IS_REFERENCED_2
UPDATE parent SET f1=NULL WHERE id=1;

DROP TABLE child;
DROP TABLE parent;

--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
CREATE TABLE parent(
  id INT AUTO_INCREMENT PRIMARY KEY,
  p1 INT, p2 INT, p3 INT,
  UNIQUE INDEX (p1,p2,p3));
CREATE TABLE child(
  id INT AUTO_INCREMENT PRIMARY KEY,
  c1 INT, c2 INT NOT NULL, c3 INT,
  FOREIGN KEY (c1,c2,c3) REFERENCES parent(p1,p2,p3) ON UPDATE CASCADE
);

INSERT INTO parent (p1,p2,p3) VALUE (1,2,3),(4,5,6),(7,8,9);
INSERT INTO child  (c1,c2,c3) VALUE (1,2,3),(4,5,6),(7,8,9);
SELECT * FROM parent;
SELECT * FROM child;
UPDATE parent SET p2=42 WHERE id=2;
SELECT * FROM parent;
SELECT * FROM child;
UPDATE parent SET p1=NULL WHERE id=1;
SELECT * FROM parent;
SELECT * FROM child;
--error ER_ROW_IS_REFERENCED_2
UPDATE parent SET p2=NULL WHERE id=3;

DROP TABLE child;
DROP TABLE parent;

--echo 
--echo 
--echo 
--echo 
CREATE TABLE parent (
  idp INT NOT NULL PRIMARY KEY,
  tsp TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP UNIQUE
);

CREATE TABLE child (
  idc INT NOT NULL PRIMARY KEY,
  tsc TIMESTAMP,
  FOREIGN KEY (tsc) REFERENCES parent(tsp) ON UPDATE CASCADE
);

INSERT INTO parent (idp) VALUE (1);
INSERT INTO child (idc, tsc) SELECT * FROM parent;



--error ER_ROW_IS_REFERENCED_2
DELETE FROM parent WHERE idp = 1;

UPDATE parent SET tsp = NULL WHERE idp = 1;

SELECT * FROM parent;
SELECT * FROM child;



UPDATE parent SET tsp = '2025-02-11 11:26:49' WHERE idp = 1;
SELECT * FROM parent;
SELECT * FROM child;

--error ER_NO_REFERENCED_ROW_2
UPDATE child SET tsc = '2025-02-11 11:00:00' WHERE idc = 1;

UPDATE child SET tsc = '2025-02-11 11:26:49' WHERE idc = 1;

DROP TABLE child;
DROP TABLE parent;
--#
-- source: t/foreign_key_debug.test:23
CREATE TABLE t2(a INT PRIMARY KEY);
--#
-- source: t/foreign_key_debug.test:24
CREATE TABLE t3(a INT PRIMARY KEY, b INT, c INT);
--#
-- source: t/foreign_key_debug.test:31
SELECT fk.name FROM mysql.foreign_keys AS fk, mysql.tables AS t
WHERE fk.table_id = t.id AND t.name = 't3';
--#
-- source: t/foreign_key_debug.test:69
CREATE TABLE name567890123456789012345678901234567890123456789012345678901234(a INT PRIMARY KEY, b INT);
--#
-- source: t/foreign_key_debug.test:75
DROP TABLE name567890123456789012345678901234567890123456789012345678901234, t1;
--#
-- source: t/foreign_key_debug.test:86
CREATE TABLE parent(pk INTEGER PRIMARY KEY, j INTEGER,
  UNIQUE KEY my_key (j));
--#
-- source: t/foreign_key_debug.test:88
CREATE TABLE child(pk INTEGER PRIMARY KEY, fk INTEGER,
  FOREIGN KEY (fk) REFERENCES parent(j));
--#
-- source: t/foreign_key_debug.test:90
SELECT unique_constraint_name FROM mysql.foreign_keys
  WHERE referenced_table_name LIKE 'parent';
--#
-- source: t/foreign_key_debug.test:105
SELECT name FROM mysql.indexes
  WHERE table_id = (SELECT id from mysql.tables WHERE name LIKE 'child');
--#
-- source: t/foreign_key_debug.test:131
CREATE TABLE child_copy LIKE child;
--#
-- source: t/foreign_key_debug.test:138
SELECT name FROM mysql.indexes
  WHERE table_id = (SELECT id from mysql.tables WHERE name LIKE 'child_copy');
--#
-- source: t/foreign_key_debug.test:157
SELECT name FROM mysql.indexes
  WHERE table_id = (SELECT id from mysql.tables WHERE name LIKE 'parent');
--#
-- source: t/foreign_key_debug.test:162
CREATE TABLE parent_base(pk INTEGER PRIMARY KEY, j INTEGER,
  UNIQUE KEY my_key (j));
--#
-- source: t/foreign_key_debug.test:164
CREATE TABLE parent LIKE parent_base;
--#
-- source: t/foreign_key_debug.test:171
DROP TABLE child, parent_base, parent;
--#
-- source: t/foreign_key_debug.test:177
CREATE TABLE source(pk INTEGER PRIMARY KEY, j INTEGER);
--#
-- source: t/foreign_key_debug.test:178
INSERT INTO source VALUES (1, 1);
--#
-- source: t/foreign_key_debug.test:180
CREATE TABLE parent(pk INTEGER PRIMARY KEY, j INTEGER,
  UNIQUE KEY my_key(j));
--#
-- source: t/foreign_key_debug.test:182
INSERT INTO parent VALUES (2, 1);
--#
-- source: t/foreign_key_debug.test:234
CREATE TABLE parent(pk INTEGER PRIMARY KEY, j INTEGER,
  UNIQUE KEY parent_key(j));
--#
-- source: t/foreign_key_debug.test:237
CREATE TABLE child(pk INTEGER PRIMARY KEY, k INTEGER, fk INTEGER,
  FOREIGN KEY (fk) REFERENCES parent(j), UNIQUE KEY child_key(k));
--#
-- source: t/foreign_key_debug.test:241
INSERT INTO child VALUES (1, 2, 3);
--#
-- source: t/foreign_key_debug.test:243
CREATE TABLE grandchild(pk INTEGER PRIMARY KEY, fk INTEGER,
  FOREIGN KEY (fk) REFERENCES child(k));
--#
-- source: t/foreign_key_debug.test:247
INSERT INTO grandchild VALUES (1, 2);
--#
-- source: t/foreign_key_debug.test:250
CREATE TABLE orphan_grandchild(pk INTEGER PRIMARY KEY, fk INTEGER,
  FOREIGN KEY (fk) REFERENCES siebling(k));
--#
-- source: t/foreign_key_debug.test:257
SELECT name, unique_constraint_name, referenced_table_schema, referenced_table_name
  FROM mysql.foreign_keys
  WHERE referenced_table_schema LIKE 'test';
--#
-- source: t/foreign_key_debug.test:274
INSERT INTO siebling VALUES (1, 2, 3);
--#
-- source: t/foreign_key_debug.test:282
INSERT INTO orphan_grandchild VALUES (1, 2);
--#
-- source: t/foreign_key_debug.test:284
DROP TABLE grandchild;
--#
-- source: t/foreign_key_debug.test:285
DROP TABLE orphan_grandchild;
--#
-- source: t/foreign_key_debug.test:286
DROP TABLE siebling;
--#
-- source: t/foreign_key_debug.test:296
CREATE TABLE child(pk INTEGER PRIMARY KEY, fk INTEGER,
  FOREIGN KEY (fk) REFERENCES parent(j) ON DELETE CASCADE);
--#
-- source: t/foreign_key_debug.test:305
SELECT OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, COLUMN_NAME,
  LOCK_TYPE FROM performance_schema.metadata_locks
  WHERE OBJECT_NAME LIKE 'child'
  ORDER BY OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, COLUMN_NAME, LOCK_TYPE;
--#
-- source: t/foreign_key_debug.test:314
INSERT INTO child VALUES (1, 1);
--#
-- source: t/foreign_key_debug.test:322
SELECT LOCK_TYPE FROM performance_schema.metadata_locks
  WHERE OBJECT_NAME LIKE 'child';
--#
-- source: t/foreign_key_debug.test:341
SELECT COUNT_REPREPARE, COUNT_EXECUTE
  FROM performance_schema.prepared_statements_instances
  WHERE STATEMENT_NAME LIKE 'stmt';
--#
-- source: t/foreign_key_debug.test:380
CREATE TABLE parent(pk INTEGER PRIMARY KEY, i INTEGER, j INTEGER,
  UNIQUE KEY parent_i_key(i), UNIQUE KEY parent_j_key(j));
--#
-- source: t/foreign_key_debug.test:383
CREATE TABLE child(pk INTEGER PRIMARY KEY, fk_i INTEGER, fk_j INTEGER,
  FOREIGN KEY (fk_i) REFERENCES parent(i),
  FOREIGN KEY (fk_j) REFERENCES parent(j));
--#
-- source: t/foreign_key_debug.test:387
ALTER TABLE child RENAME TO siebling;
--#
-- source: t/foreign_key_debug.test:395
CREATE TABLE parent(pk INTEGER PRIMARY KEY, i INTEGER,
  UNIQUE KEY parent_key(i));
--#
-- source: t/foreign_key_debug.test:430
CREATE TABLE child(pk INTEGER PRIMARY KEY, fk_i INTEGER,
  FOREIGN KEY (fk_i) REFERENCES mother(i));
--#
-- source: t/foreign_key_debug.test:482
CREATE TABLE self (pk INT PRIMARY KEY, fk INT, FOREIGN KEY(fk) REFERENCES self(pk));
--#
-- source: t/foreign_key_debug.test:487
ALTER TABLE self RENAME TO self2;
--#
-- source: t/foreign_key_debug.test:492
ALTER TABLE self2 RENAME TO self3, ADD COLUMN i INT;
--#
-- source: t/foreign_key_debug.test:497
DROP TABLE self3;
--#
-- source: t/foreign_key_debug.test:508
CREATE TABLE grandchild(pk INTEGER PRIMARY KEY, fk_i INTEGER,
  FOREIGN KEY (fk_i) REFERENCES s1.child(i));
--#
-- source: t/foreign_key_debug.test:513
SELECT name, unique_constraint_name, referenced_table_schema, referenced_table_name
  FROM mysql.foreign_keys
  WHERE referenced_table_schema LIKE 's1';
--#
-- source: t/foreign_key_debug.test:518
CREATE TABLE s1.child(pk INTEGER PRIMARY KEY, i INTEGER, fk_i INTEGER,
  UNIQUE KEY child_i_key(i),
  FOREIGN KEY (fk_i) REFERENCES test.parent(i));
--#
-- source: t/foreign_key_debug.test:551
CREATE TABLE s1.child(pk INTEGER PRIMARY KEY, i INTEGER,
  UNIQUE KEY child_i_key(i));
--#
-- source: t/foreign_key_debug.test:575
CREATE TABLE s1.child(pk INTEGER PRIMARY KEY, fk_i INTEGER);
--#
-- source: t/foreign_key_debug.test:619
DROP TABLE siebling, parent;
--#
-- source: t/foreign_key_debug.test:625
CREATE TABLE parent (i INT, j INT, PRIMARY KEY (i), UNIQUE u(i,j));
