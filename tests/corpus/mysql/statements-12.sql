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
-- source: t/group_min_max_ext-debug.test:22
ALTER TABLE t ADD KEY k1(a, b DESC, c, d DESC);
--#
-- source: t/group_min_max_innodb.test:10
drop table if exists t1,t4;
--#
-- source: t/group_min_max_innodb.test:18
create table t4 (
  pk_col int auto_increment primary key, a1 char(64), a2 char(64), b char(16), c char(16) not null, d char(16), dummy char(64) default ' '
) engine=innodb;
--#
-- source: t/group_min_max_innodb.test:23
insert into t4 (a1, a2, b, c, d) values
('a','a','a','a111','xy1'),('a','a','a','b111','xy2'),('a','a','a','c111','xy3'),('a','a','a','d111','xy4'),
('a','a','b','e112','xy1'),('a','a','b','f112','xy2'),('a','a','b','g112','xy3'),('a','a','b','h112','xy4'),
('a','b','a','i121','xy1'),('a','b','a','j121','xy2'),('a','b','a','k121','xy3'),('a','b','a','l121','xy4'),
('a','b','b','m122','xy1'),('a','b','b','n122','xy2'),('a','b','b','o122','xy3'),('a','b','b','p122','xy4'),
('b','a','a','a211','xy1'),('b','a','a','b211','xy2'),('b','a','a','c211','xy3'),('b','a','a','d211','xy4'),
('b','a','b','e212','xy1'),('b','a','b','f212','xy2'),('b','a','b','g212','xy3'),('b','a','b','h212','xy4'),
('b','b','a','i221','xy1'),('b','b','a','j221','xy2'),('b','b','a','k221','xy3'),('b','b','a','l221','xy4'),
('b','b','b','m222','xy1'),('b','b','b','n222','xy2'),('b','b','b','o222','xy3'),('b','b','b','p222','xy4'),
('c','a','a','a311','xy1'),('c','a','a','b311','xy2'),('c','a','a','c311','xy3'),('c','a','a','d311','xy4'),
('c','a','b','e312','xy1'),('c','a','b','f312','xy2'),('c','a','b','g312','xy3'),('c','a','b','h312','xy4'),
('c','b','a','i321','xy1'),('c','b','a','j321','xy2'),('c','b','a','k321','xy3'),('c','b','a','l321','xy4'),
('c','b','b','m322','xy1'),('c','b','b','n322','xy2'),('c','b','b','o322','xy3'),('c','b','b','p322','xy4'),
('d','a','a','a411','xy1'),('d','a','a','b411','xy2'),('d','a','a','c411','xy3'),('d','a','a','d411','xy4'),
('d','a','b','e412','xy1'),('d','a','b','f412','xy2'),('d','a','b','g412','xy3'),('d','a','b','h412','xy4'),
('d','b','a','i421','xy1'),('d','b','a','j421','xy2'),('d','b','a','k421','xy3'),('d','b','a','l421','xy4'),
('d','b','b','m422','xy1'),('d','b','b','n422','xy2'),('d','b','b','o422','xy3'),('d','b','b','p422','xy4'),
('a','a','a','a111','xy1'),('a','a','a','b111','xy2'),('a','a','a','c111','xy3'),('a','a','a','d111','xy4'),
('a','a','b','e112','xy1'),('a','a','b','f112','xy2'),('a','a','b','g112','xy3'),('a','a','b','h112','xy4'),
('a','b','a','i121','xy1'),('a','b','a','j121','xy2'),('a','b','a','k121','xy3'),('a','b','a','l121','xy4'),
('a','b','b','m122','xy1'),('a','b','b','n122','xy2'),('a','b','b','o122','xy3'),('a','b','b','p122','xy4'),
('b','a','a','a211','xy1'),('b','a','a','b211','xy2'),('b','a','a','c211','xy3'),('b','a','a','d211','xy4'),
('b','a','b','e212','xy1'),('b','a','b','f212','xy2'),('b','a','b','g212','xy3'),('b','a','b','h212','xy4'),
('b','b','a','i221','xy1'),('b','b','a','j221','xy2'),('b','b','a','k221','xy3'),('b','b','a','l221','xy4'),
('b','b','b','m222','xy1'),('b','b','b','n222','xy2'),('b','b','b','o222','xy3'),('b','b','b','p222','xy4'),
('c','a','a','a311','xy1'),('c','a','a','b311','xy2'),('c','a','a','c311','xy3'),('c','a','a','d311','xy4'),
('c','a','b','e312','xy1'),('c','a','b','f312','xy2'),('c','a','b','g312','xy3'),('c','a','b','h312','xy4'),
('c','b','a','i321','xy1'),('c','b','a','j321','xy2'),('c','b','a','k321','xy3'),('c','b','a','l321','xy4'),
('c','b','b','m322','xy1'),('c','b','b','n322','xy2'),('c','b','b','o322','xy3'),('c','b','b','p322','xy4'),
('d','a','a','a411','xy1'),('d','a','a','b411','xy2'),('d','a','a','c411','xy3'),('d','a','a','d411','xy4'),
('d','a','b','e412','xy1'),('d','a','b','f412','xy2'),('d','a','b','g412','xy3'),('d','a','b','h412','xy4'),
('d','b','a','i421','xy1'),('d','b','a','j421','xy2'),('d','b','a','k421','xy3'),('d','b','a','l421','xy4'),
('d','b','b','m422','xy1'),('d','b','b','n422','xy2'),('d','b','b','o422','xy3'),('d','b','b','p422','xy4');
--#
-- source: t/group_min_max_innodb.test:57
create index idx12672_0 on t4 (a1);
--#
-- source: t/group_min_max_innodb.test:58
create index idx12672_1 on t4 (a1,a2,b,c);
--#
-- source: t/group_min_max_innodb.test:59
create index idx12672_2 on t4 (a1,a2,b);
--#
-- source: t/group_min_max_innodb.test:60
analyze table t4;
--#
-- source: t/group_min_max_innodb.test:62
select distinct a1 from t4 where pk_col not in (1,2,3,4);
--#
-- source: t/group_min_max_innodb.test:72
create table t1 (
  a varchar(30), b varchar(30), primary key(a), key(b)
) engine=innodb;
--#
-- source: t/group_min_max_innodb.test:84
create table t1(a int, key(a)) engine=innodb;
--#
-- source: t/group_min_max_innodb.test:87
select a, count(a) from t1 group by a with rollup;
--#
-- source: t/group_min_max_innodb.test:94
create table t1 (f1 int, f2 char(1), primary key(f1,f2)) charset utf8mb4 engine=innodb
stats_persistent=0;
--#
-- source: t/group_min_max_innodb.test:96
insert into t1 values ( 1,"e"),(2,"a"),( 3,"c"),(4,"d");
--#
-- source: t/group_min_max_innodb.test:97
alter table t1 drop primary key, add primary key (f2, f1);
--#
-- source: t/group_min_max_innodb.test:98
explain select distinct f1 a, f1 b from t1;
--#
-- source: t/group_min_max_innodb.test:99
explain select distinct f1, f2 from t1;
--#
-- source: t/group_min_max_innodb.test:107
create table t1(pk int primary key) engine=innodb;
--#
-- source: t/group_min_max_innodb.test:108
create view v1 as select pk from t1 where pk < 20;
--#
-- source: t/group_min_max_innodb.test:110
insert into t1 values (1), (2), (3), (4);
--#
-- source: t/group_min_max_innodb.test:111
select distinct pk from v1;
--#
-- source: t/group_min_max_innodb.test:113
insert into t1 values (5), (6), (7);
--#
-- source: t/group_min_max_innodb.test:126
CREATE TABLE t1 (a CHAR(1), b CHAR(1), PRIMARY KEY (a,b))
charset utf8mb4 ENGINE=InnoDB;
--#
-- source: t/group_min_max_innodb.test:128
INSERT INTO t1 VALUES ('a', 'b'), ('c', 'd');
--#
-- source: t/group_min_max_innodb.test:129
EXPLAIN SELECT COUNT(DISTINCT a) FROM t1 WHERE b = 'b';
--#
-- source: t/group_min_max_innodb.test:130
SELECT COUNT(DISTINCT a) FROM t1 WHERE b = 'b';
--#
-- source: t/group_min_max_innodb.test:133
CREATE TABLE t1 (a CHAR(1) NOT NULL, b CHAR(1) NOT NULL, UNIQUE KEY (a,b))
charset utf8mb4 ENGINE=InnoDB;
--#
-- source: t/group_min_max_innodb.test:146
CREATE TABLE t0 (
  i1 INTEGER NOT NULL
);
--#
-- source: t/group_min_max_innodb.test:150
INSERT INTO t0 VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
                      (11),(12),(13),(14),(15),(16),(17),(18),(19),(20),
                      (21),(22),(23),(24),(25),(26),(27),(28),(29),(30);
--#
-- source: t/group_min_max_innodb.test:154
CREATE TABLE t1 (
  c1 CHAR(1) NOT NULL,
  i1 INTEGER NOT NULL,
  i2 INTEGER NOT NULL,
  UNIQUE KEY k1 (c1,i2)
) charset utf8mb4 ENGINE=InnoDB;
--#
-- source: t/group_min_max_innodb.test:161
INSERT INTO t1 SELECT 'A',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:162
INSERT INTO t1 SELECT 'B',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:163
INSERT INTO t1 SELECT 'C',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:164
INSERT INTO t1 SELECT 'D',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:165
INSERT INTO t1 SELECT 'E',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:166
INSERT INTO t1 SELECT 'F',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:168
CREATE TABLE t2 (
  c1 CHAR(1) NOT NULL,
  i1 INTEGER NOT NULL,
  i2 INTEGER NOT NULL,
  UNIQUE KEY k2 (c1,i1,i2)
) charset utf8mb4 ENGINE=InnoDB;
--#
-- source: t/group_min_max_innodb.test:175
INSERT INTO t2 SELECT 'A',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:176
INSERT INTO t2 SELECT 'B',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:177
INSERT INTO t2 SELECT 'C',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:178
INSERT INTO t2 SELECT 'D',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:179
INSERT INTO t2 SELECT 'E',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:180
INSERT INTO t2 SELECT 'F',i1,i1 FROM t0;
--#
-- source: t/group_min_max_innodb.test:189
set @@session.optimizer_trace='enabled=on';
--#
-- source: t/group_min_max_innodb.test:190
set end_markers_in_json=on;
--#
-- source: t/group_min_max_innodb.test:192
SELECT TRACE RLIKE 'minmax_keypart_in_disjunctive_query'
AS OK FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: t/group_min_max_innodb.test:196
SELECT c1, max(i2) FROM t1 WHERE (c1 = 'C' AND i2 = 17) OR ( c1 = 'F')
GROUP BY c1;
--#
-- source: t/group_min_max_innodb.test:205
SELECT c1, max(i2) FROM t1 WHERE (c1 = 'C' OR ( c1 = 'F' AND i2 = 17))
GROUP BY c1;
--#
-- source: t/group_min_max_innodb.test:214
SELECT c1, max(i2) FROM t1 WHERE (c1 = 'C' OR c1 = 'F' ) AND ( i2 = 17 )
GROUP BY c1;
--#
-- source: t/group_min_max_innodb.test:223
SELECT c1, max(i2) FROM t1 
WHERE ((c1 = 'C' AND (i2 = 40 OR i2 = 30)) OR ( c1 = 'F' AND (i2 = 40 )))
GROUP BY c1;
--#
-- source: t/group_min_max_innodb.test:233
SELECT c1, i1, max(i2) FROM t2
WHERE (c1 = 'C' OR ( c1 = 'F' AND i1 < 35)) AND ( i2 = 17 )
GROUP BY c1,i1;
--#
-- source: t/group_min_max_innodb.test:243
SELECT c1, i1, max(i2) FROM t2 
WHERE (((c1 = 'C' AND i1 < 40) OR ( c1 = 'F' AND i1 < 35)) AND ( i2 = 17 ))
GROUP BY c1,i1;
--#
-- source: t/group_min_max_innodb.test:253
SELECT c1, i1, max(i2) FROM t2 
WHERE ((c1 = 'C' AND i1 < 40) OR ( c1 = 'F' AND i1 < 35) OR ( i2 = 17 ))
GROUP BY c1,i1;
--#
-- source: t/group_min_max_innodb.test:262
SET optimizer_trace_max_mem_size=DEFAULT;
--#
-- source: t/group_min_max_innodb.test:263
SET optimizer_trace=DEFAULT;
--#
-- source: t/group_min_max_innodb.test:264
SET end_markers_in_json=DEFAULT;
--#
-- source: t/group_min_max_innodb.test:266
DROP TABLE t0,t1,t2;
--#
-- source: t/group_min_max_innodb.test:273
CREATE TABLE t1 (
  pk_col INT AUTO_INCREMENT PRIMARY KEY,
  a1 CHAR(64),
  KEY a1_idx (a1)
) charset utf8mb4 ENGINE=INNODB;
--#
-- source: t/group_min_max_innodb.test:278
INSERT INTO t1 (a1) VALUES ('a'),('a'),('a'),('a'), ('a');
--#
-- source: t/group_min_max_innodb.test:280
CREATE TABLE t2 (
  pk_col1 INT NOT NULL,
  pk_col2 INT NOT NULL,
  a1 CHAR(64),
  a2 CHAR(64),
  PRIMARY KEY(pk_col1, pk_col2),
  KEY a1_idx (a1),
  KEY a1_a2_idx (a1, a2)
) charset utf8mb4 ENGINE=INNODB;
--#
-- source: t/group_min_max_innodb.test:289
INSERT INTO t2 (pk_col1, pk_col2, a1, a2) VALUES (1,1,'a','b'),(1,2,'a','b'),
                                                 (1,3,'a','c'),(1,4,'a','c'),
                                                 (2,1,'a','d');
--#
-- source: t/group_min_max_innodb.test:297
SELECT DISTINCT a1
FROM t1
WHERE (pk_col = 2 OR pk_col = 22) AND a1 = 'a';
--#
-- source: t/group_min_max_innodb.test:303
SELECT COUNT(DISTINCT a1)
FROM t1
GROUP BY a1,pk_col;
--#
-- source: t/group_min_max_innodb.test:309
SELECT COUNT(DISTINCT a1)
FROM t2
GROUP BY a1,pk_col1;
--#
-- source: t/group_min_max_innodb.test:315
SELECT COUNT(DISTINCT a1)
FROM t2
GROUP BY a1,a2;
--#
-- source: t/group_min_max_innodb.test:328
SET @optimizer_switch_save=@@optimizer_switch;
--#
-- source: t/group_min_max_innodb.test:329
SET @@optimizer_switch= "use_index_extensions=off";
--#
-- source: t/group_min_max_innodb.test:340
SET @@optimizer_switch= @optimizer_switch_save;
--#
-- source: t/group_min_max_innodb.test:348
CREATE TABLE t1 (
id int NOT NULL,
c1 int NOT NULL,
c2 int,
PRIMARY KEY(id),
INDEX c1_c2_idx(c1, c2));
--#
-- source: t/group_min_max_innodb.test:355
INSERT INTO t1 (id, c1, c2) VALUES (1,1,1), (2,2,2), (10,10,1), (11,10,8),
                                   (12,10,1), (13,10,2);
--#
-- source: t/group_min_max_innodb.test:362
SELECT DISTINCT c1
FROM t1
WHERE EXISTS (SELECT *
              FROM DUAL
              WHERE (c2 = 2));
--#
-- source: t/group_min_max_innodb.test:370
SELECT DISTINCT c1
FROM t1
WHERE 1 IN (2,
            (SELECT 1
            FROM DUAL
            WHERE (c2 = 2)),
            3);
--#
-- source: t/group_min_max_innodb.test:380
SELECT DISTINCT c1
FROM t1
WHERE c2 = 2;
--#
-- source: t/group_min_max_innodb.test:386
SELECT DISTINCT c1
FROM t1 IGNORE INDEX (c1_c2_idx)
WHERE EXISTS (SELECT *
              FROM DUAL
              WHERE (c2 = 2));
--#
-- source: t/group_min_max_innodb.test:394
SELECT DISTINCT c1
FROM t1 IGNORE INDEX (c1_c2_idx)
WHERE 1 IN (2,
            (SELECT 1
            FROM DUAL
            WHERE (c2 = 2)),
            3);
--#
-- source: t/group_min_max_innodb.test:412
SELECT TRACE INTO @trace FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: t/group_min_max_innodb.test:414
SELECT @trace RLIKE "keypart_reference_from_where_clause";
--#
-- source: t/group_min_max_innodb.test:430
CREATE TABLE t1(
  pk INT NOT NULL,
  c1 CHAR(2),
  c2 INT,
  PRIMARY KEY(pk),
  UNIQUE KEY ukey(c1, c2)
);
--#
-- source: t/group_min_max_innodb.test:438
INSERT INTO t1(pk, c1, c2) VALUES (1,1,1),(2,2,2),(3,3,3),(4,5,4);
--#
-- source: t/group_min_max_innodb.test:439
SET @a:=5;
--#
-- source: t/group_min_max_innodb.test:441
INSERT IGNORE INTo t1(pk, c1, c2)
  SELECT (@a:=@a+1),@a,@a FROM t1, t1 t2,t1 t3, t1 t4;
--#
-- source: t/group_min_max_innodb.test:446
SELECT * FROM t1 WHERE pk = 1 OR pk = 231;
--#
-- source: t/group_min_max_innodb.test:450
SELECT DISTINCT c1
FROM t1 FORCE INDEX(ukey)
WHERE pk IN (1,231) and c1 IS NOT NULL;
--#
-- source: t/group_min_max_innodb.test:455
SELECT DISTINCT c1
FROM t1 IGNORE INDEX(ukey)
WHERE pk IN (1,231) and c1 IS NOT NULL;
--#
-- source: t/group_min_max_innodb.test:471
CREATE TABLE t1 (
  pk INT NOT NULL AUTO_INCREMENT,
  c1 varchar(100) DEFAULT NULL,
  c2 INT NOT NULL,
  PRIMARY KEY (pk),
  UNIQUE KEY ukey (c2,c1)
);
--#
-- source: t/group_min_max_innodb.test:479
INSERT INTO t1(pk, c2) VALUES (100, 0), (101, 0), (102, 0), (103, 0);
--#
-- source: t/group_min_max_ps_protocol.test:13
CREATE TABLE t1 (a INT, b INT, INDEX (a,b));
--#
-- source: t/group_min_max_ps_protocol.test:14
INSERT INTO t1 (a, b) VALUES (1,1), (1,2), (1,3), (1,4), (1,5),
       (2,2), (2,3), (2,1), (3,1), (4,1), (4,2), (4,3), (4,4), (4,5), (4,6),
       (5,1), (5,2), (5,3), (5,4), (5,5);
--#
-- source: t/group_min_max_ps_protocol.test:19
EXPLAIN SELECT max(b), a FROM t1 GROUP BY a;
--#
-- source: t/group_min_max_ps_protocol.test:21
SELECT max(b), a FROM t1 GROUP BY a;
--#
-- source: t/group_min_max_ps_protocol.test:23
SHOW STATUS LIKE 'handler_read__e%';
--#
-- source: t/group_min_max_ps_protocol.test:27
CREATE TABLE t2 SELECT max(b), a FROM t1 GROUP BY a;
--#
-- source: t/group_min_max_ps_protocol.test:31
SELECT * FROM (SELECT max(b), a FROM t1 GROUP BY a) b;
--#
-- source: t/group_min_max_ps_protocol.test:35
(SELECT max(b), a FROM t1 GROUP BY a) UNION
 (SELECT max(b), a FROM t1 GROUP BY a);
--#
-- source: t/group_min_max_ps_protocol.test:40
EXPLAIN (SELECT max(b), a FROM t1 GROUP BY a) UNION
 (SELECT max(b), a FROM t1 GROUP BY a);
--#
-- source: t/group_min_max_ps_protocol.test:45
EXPLAIN SELECT (SELECT max(b) FROM t1 GROUP BY a HAVING a < 2) x
  FROM t1 AS t1_outer;
--#
-- source: t/group_min_max_ps_protocol.test:48
EXPLAIN SELECT 1 FROM t1 AS t1_outer WHERE EXISTS
  (SELECT max(b) FROM t1 GROUP BY a HAVING a < 2);
--#
-- source: t/group_min_max_ps_protocol.test:51
EXPLAIN SELECT 1 FROM t1 AS t1_outer WHERE
  (SELECT max(b) FROM t1 GROUP BY a HAVING a < 2) > 12;
--#
-- source: t/group_min_max_ps_protocol.test:54
EXPLAIN SELECT 1 FROM t1 AS t1_outer WHERE
  a IN (SELECT max(b) FROM t1 GROUP BY a HAVING a < 2);
--#
-- source: t/group_min_max_ps_protocol.test:57
EXPLAIN SELECT 1 FROM t1 AS t1_outer GROUP BY a HAVING
  a > (SELECT max(b) FROM t1 GROUP BY a HAVING a < 2);
--#
-- source: t/group_min_max_ps_protocol.test:60
EXPLAIN SELECT 1 FROM t1 AS t1_outer1 LEFT JOIN t1 AS t1_outer2
   ON t1_outer1.a = (SELECT max(b) FROM t1 GROUP BY a HAVING a < 2)
   AND t1_outer1.b = t1_outer2.b;
--#
-- source: t/group_min_max_ps_protocol.test:64
EXPLAIN SELECT (SELECT (SELECT max(b) FROM t1 GROUP BY a HAVING a < 2) x
  FROM t1 AS t1_outer) x2 FROM t1 AS t1_outer2;
--#
-- source: t/group_min_max_ps_protocol.test:75
INSERT INTO t3 SELECT a,MAX(b) FROM t1 GROUP BY a;
--#
-- source: t/group_min_max_ps_protocol.test:80
INSERT INTO t3 SELECT 1, (SELECT MAX(b) FROM t1 GROUP BY a HAVING a < 2) 
  FROM t1 LIMIT 1;
--#
-- source: t/group_min_max_ps_protocol.test:85
DELETE FROM t3 WHERE (SELECT MAX(b) FROM t1 GROUP BY a HAVING a < 2) > 10000;
--#
-- source: t/group_min_max_ps_protocol.test:90
DELETE FROM t3 WHERE (SELECT (SELECT MAX(b) FROM t1 GROUP BY a HAVING a < 2) x 
                      FROM t1) > 10000;
--#
-- source: t/group_skip_scan.test:20
CREATE TABLE t1 ( a INT, KEY (a) );
--#
-- source: t/group_skip_scan.test:23
INSERT INTO t1 VALUES (NULL), (NULL);
--#
-- source: t/group_skip_scan.test:28
CREATE TABLE t1 ( a INT NOT NULL PRIMARY KEY);
--#
-- source: t/group_skip_scan_ext.test:10
ALTER TABLE t ADD KEY k2(a DESC, b, c DESC, d);
--#
-- source: t/group_skip_scan_ext.test:13
SELECT a, b, MIN(d) FROM t
WHERE (a > 4) AND (c = 3 or c = 40) AND (d > 7)  GROUP BY a, b;
--#
-- source: t/group_skip_scan_ext.test:18
ALTER TABLE t DROP KEY k2;
--#
-- source: t/group_skip_scan_ext.test:23
EXPLAIN SELECT a, b FROM t  WHERE (a > 4) AND (c = 3 OR c > 6)  GROUP BY a, b;
--#
-- source: t/group_skip_scan_ext.test:24
EXPLAIN SELECT a, b FROM t  WHERE (a > 4) AND (c = 3 OR c = 40) AND
        (d = -1 OR d = -2 OR d > 7)  GROUP BY a, b;
--#
-- source: t/group_skip_scan_ext.test:29
ALTER TABLE t ADD KEY k1(a, b, c, d DESC);
--#
-- source: t/group_skip_scan_ext.test:31
EXPLAIN SELECT a, b, MIN(d) FROM t WHERE (a > 9) AND (c = 3) GROUP BY a, b;
--#
-- source: t/group_skip_scan_ext.test:32
SELECT a, b, MIN(d) FROM t WHERE (a > 9) AND (c = 3) GROUP BY a, b;
--#
-- source: t/group_skip_scan_ext.test:33
EXPLAIN SELECT a, b, MIN(d), MAX(d) FROM t WHERE (a > 9) AND (c = 3) GROUP BY a, b;
--#
-- source: t/group_skip_scan_ext.test:34
SELECT a, b, MIN(d), MAX(d) FROM t WHERE (a > 9) AND (c = 3) GROUP BY a, b;
--#
-- source: t/group_skip_scan_ext.test:38
ALTER TABLE t ADD KEY k1(a DESC, b, c DESC, d);
--#
-- source: t/group_skip_scan_ext_hypergraph.test:24
EXPLAIN FORMAT=TREE SELECT a, b FROM t  WHERE (a > 4) AND (c = 3 OR c > 6)  GROUP BY a, b;
--#
-- source: t/group_skip_scan_ext_hypergraph.test:26
EXPLAIN FORMAT=TREE SELECT a, b FROM t  WHERE (a > 4) AND (c = 3 OR c = 40) AND
        (d = -1 OR d = -2 OR d > 7)  GROUP BY a, b;
--#
-- source: t/group_skip_scan_ext_hypergraph.test:34
EXPLAIN FORMAT=TREE SELECT a, b, MIN(d) FROM t WHERE (a > 9) AND (c = 3) GROUP BY a, b;
--#
-- source: t/group_skip_scan_ext_hypergraph.test:37
EXPLAIN FORMAT=TREE SELECT a, b, MIN(d), MAX(d) FROM t WHERE (a > 9) AND (c = 3) GROUP BY a, b;
--#
-- source: t/group_skip_scan_hypergraph.test:15
CREATE TABLE t(a INT, b INT, c INT, KEY k1 (a,b));
--#
-- source: t/group_skip_scan_hypergraph.test:16
INSERT INTO t(a,b) VALUES (1,1),(1,2),(1,3),(2,1),(2,2),(2,2),(2,2),(2,3),(2,3),(2,4);
--#
-- source: t/group_skip_scan_hypergraph.test:20
EXPLAIN FORMAT=TREE SELECT a, COUNT(DISTINCT b) FROM t WHERE a=b GROUP BY a;
--#
-- source: t/group_skip_scan_hypergraph.test:28
CREATE TABLE t1 (pk INT AUTO_INCREMENT, int_val INT, int_key INT, PRIMARY KEY(pk));
--#
-- source: t/group_skip_scan_hypergraph.test:29
CREATE INDEX idx_t1_int_key ON t1(int_key);
--#
-- source: t/group_skip_scan_hypergraph.test:30
CREATE TABLE t2 (i1 BIGINT NOT NULL PRIMARY KEY);
--#
-- source: t/group_skip_scan_hypergraph.test:31
INSERT INTO t2 VALUES (8),(4),(6),(7);
--#
-- source: t/group_skip_scan_hypergraph.test:33
SELECT int_key AS field1 FROM t1 WHERE (int_key, NULL) IN
  (((SELECT i1 FROM t2 WHERE i1 = 7), 4), (ASCII('p'), 4) , (6 , 7))
GROUP BY field1;
--#
-- source: t/group_skip_scan_hypergraph.test:45
CREATE TABLE t (a INT, b INT, KEY k1 (a, b));
--#
-- source: t/group_skip_scan_hypergraph.test:46
INSERT INTO t VALUES (1,1), (1,2), (1,3), (2,1), (2,2),
                     (2,2), (2,2), (2,3), (2,3), (2,4);
--#
-- source: t/group_skip_scan_hypergraph.test:54
SELECT DISTINCT a, b FROM t WHERE b > 0 HAVING b < 10;
--#
-- source: t/gtids_anonymous_trxs_violations.test:27
set @@autocommit=0;
--#
-- source: t/gtids_anonymous_trxs_violations.test:28
CREATE TEMPORARY TABLE t1(a INT key);
--#
-- source: t/gtids_anonymous_trxs_violations.test:30
SET SESSION GTID_NEXT='AAAAAAAA-BBBB-CCCC-DDDD-EEEEEEEEEEEE:1';
--#
-- source: t/gtids_anonymous_trxs_violations.test:34
SET SESSION GTID_NEXT=AUTOMATIC;
--#
-- source: t/gtids_anonymous_trxs_violations.test:59
CREATE TABLE t1 SELECT 1 a;
--#
-- source: t/gtids_anonymous_trxs_violations.test:60
BINLOG '
MfmqTA8BAAAAZwAAAGsAAAABAAQANS41LjctbTMtZGVidWctbG9nAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAx+apMEzgNAAgAEgAEBAQEEgAAVAAEGggAAAAICAgCAA==
';
--#
-- source: t/gtids_anonymous_trxs_violations.test:66
DROP FUNCTION IF EXISTS inexistent_function;
--#
-- source: t/gtids_anonymous_trxs_violations.test:75
SET SESSION GTID_NEXT=DEFAULT;
--#
-- source: t/handler_debug.test:7
CREATE TABLE t(c1 INT, KEY k1(c1));
--#
-- source: t/handler_debug.test:8
INSERT INTO t VALUES (1),(2),(3),(5),(7);
--#
-- source: t/handler_debug.test:9
HANDLER t OPEN;
--#
-- source: t/handler_debug.test:10
SET DEBUG='+d,simulate_handler_read_failure';
--#
-- source: t/handler_debug.test:12
HANDLER t READ k1= (5);
--#
-- source: t/handler_debug.test:13
SET DEBUG='-d,simulate_handler_read_failure';
--#
-- source: t/handler_debug.test:14
HANDLER t CLOSE;
--#
-- source: t/handler_myisam.test:29
CREATE TABLE t1 AS SELECT 1 AS f1;
--#
-- source: t/handler_myisam.test:36
CREATE TEMPORARY TABLE t1 AS SELECT 1 AS f1;
--#
-- source: t/handler_myisam.test:58
CREATE TABLE t1(a INT, b INT, PRIMARY KEY(a), KEY b(b), KEY ab(a, b));
--#
-- source: t/handler_myisam.test:62
HANDLER t1 READ `PRIMARY` NEXT;
--#
-- source: t/handler_myisam.test:63
HANDLER t1 READ ab NEXT;
--#
-- source: t/handler_myisam.test:64
HANDLER t1 READ b NEXT;
--#
-- source: t/handler_myisam.test:65
HANDLER t1 READ NEXT;
--#
-- source: t/handler_myisam.test:68
INSERT INTO t1 VALUES (2, 20), (1, 10), (4, 40), (3, 30);
--#
-- source: t/handler_myisam.test:90
HANDLER t1 READ `PRIMARY` PREV;
--#
-- source: t/handler_myisam.test:92
HANDLER t1 READ b PREV;
--#
-- source: t/handler_myisam.test:98
HANDLER t1 READ `PRIMARY` PREV LIMIT 3;
--#
-- source: t/handler_myisam.test:99
HANDLER t1 READ b NEXT LIMIT 5;
--#
-- source: t/handler_myisam.test:117
CREATE TEMPORARY TABLE IF NOT EXISTS t1 SELECT 1 AS f1;
--#
-- source: t/handler_myisam.test:147
ALTER TABLE t1 ADD COLUMN b INT;
--#
-- source: t/handler_myisam.test:153
CREATE INDEX b ON t1 (b);
--#
-- source: t/handler_myisam.test:175
CREATE TEMPORARY TABLE t1(a INT, b INT, INDEX i(a));
--#
-- source: t/handler_myisam.test:183
CACHE INDEX t1 IN keycache1;
--#
-- source: t/handler_myisam.test:189
LOAD INDEX INTO CACHE t1;
--#
-- source: t/handler_non_debug.test:8
CREATE TABLE s1.t1(c1 INTEGER, c2 INTEGER, KEY k1(c1), KEY k2(c2));
--#
-- source: t/handler_non_debug.test:9
INSERT INTO s1.t1 VALUES (1,10), (2,20), (3,30);
--#
-- source: t/handler_non_debug.test:17
HANDLER s1.t1 OPEN;
--#
-- source: t/handler_non_debug.test:21
GRANT SELECT(c1) ON s1.t1 TO u1@localhost;
--#
-- source: t/handler_non_debug.test:25
HANDLER s1.t1 OPEN AS t1;
--#
-- source: t/handler_non_debug.test:28
HANDLER t1 READ k1 FIRST;
--#
-- source: t/handler_non_debug.test:31
HANDLER t1 READ k1=(1,10);
--#
-- source: t/handler_non_debug.test:64
DROP TABLE s1.t1;
--#
-- source: t/handler_read_last.test:5
CREATE TABLE t1 (a INT, INDEX (a));
--#
-- source: t/handler_read_last.test:9
SELECT a FROM t1 ORDER BY a LIMIT 1;
--#
-- source: t/handler_read_last.test:10
SHOW STATUS LIKE 'HANDLER_READ%';
--#
-- source: t/handler_read_last.test:13
SELECT a FROM t1 ORDER BY a DESC LIMIT 1;
--#
-- source: t/handler_read_last.test:17
SELECT a FROM t1 ORDER BY a LIMIT 3;
--#
-- source: t/handler_read_last.test:21
SELECT a FROM t1 ORDER BY a DESC LIMIT 3;
--#
-- source: t/hash_join_hypergraph.test:9
CREATE TABLE t1(
  a INT NOT NULL PRIMARY KEY,
  b INT NOT NULL,
  c INT NOT NULL
);
--#
-- source: t/hash_join_hypergraph.test:15
INSERT INTO t1
WITH RECURSIVE qn(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM qn WHERE n<20)
SELECT n, n%7, n%5 FROM qn;
--#
-- source: t/hash_join_hypergraph.test:19
ANALYZE TABLE t1 UPDATE HISTOGRAM ON b,c;
--#
-- source: t/hash_join_hypergraph.test:29
EXPLAIN ANALYZE SELECT 1 FROM t1 JOIN
  (SELECT SUM(x1.b) s FROM t1 x1, t1 x2 WHERE x1.b<x2.b GROUP BY x1.c) d1
  ON c=d1.s AND c*2<0;
--#
-- source: t/hash_join_hypergraph.test:35
EXPLAIN ANALYZE SELECT 1 FROM t1 x1 WHERE b IN
   (SELECT c FROM t1 x2 WHERE b>0) AND x1.c*2<0;
--#
-- source: t/hash_join_hypergraph.test:44
CREATE TABLE small_tab(x INT);
--#
-- source: t/hash_join_hypergraph.test:45
INSERT INTO small_tab VALUES (1), (2), (3), (4), (5), (6);
--#
-- source: t/hash_join_hypergraph.test:47
CREATE TABLE large_tab(x INT);
--#
-- source: t/hash_join_hypergraph.test:48
INSERT INTO large_tab SELECT x FROM small_tab;
--#
-- source: t/hash_join_hypergraph.test:49
INSERT INTO large_tab SELECT x FROM large_tab;
--#
-- source: t/hash_join_hypergraph.test:54
SELECT COUNT(*) FROM small_tab;
--#
-- source: t/hash_join_hypergraph.test:55
SELECT COUNT(*) FROM large_tab;
--#
-- source: t/hash_join_hypergraph.test:57
ANALYZE TABLE large_tab;
--#
-- source: t/hash_join_hypergraph.test:58
ANALYZE TABLE small_tab;
--#
-- source: t/hash_join_hypergraph.test:61
EXPLAIN FORMAT=TREE SELECT x FROM large_tab STRAIGHT_JOIN small_tab USING (x);
--#
-- source: t/hash_join_hypergraph.test:63
EXPLAIN FORMAT=TREE SELECT x FROM small_tab STRAIGHT_JOIN large_tab USING (x);
--#
-- source: t/hash_join_hypergraph.test:65
DROP TABLE large_tab;
--#
-- source: t/hash_join_hypergraph.test:66
DROP TABLE small_tab;
--#
-- source: t/hash_join_hypergraph.test:72
CREATE TABLE narrow (a INT);
--#
-- source: t/hash_join_hypergraph.test:73
CREATE TABLE wide (a INT, c VARCHAR(2048));
--#
-- source: t/hash_join_hypergraph.test:75
INSERT INTO narrow
  WITH RECURSIVE qn(n) AS (
    SELECT 1 UNION ALL SELECT n+1 FROM qn WHERE n < 256
  )
  SELECT n FROM qn;
--#
-- source: t/hash_join_hypergraph.test:81
INSERT INTO wide SELECT a, REPEAT('X', 2048) FROM narrow LIMIT 240;
--#
-- source: t/hash_join_hypergraph.test:83
ANALYZE TABLE narrow,wide;
--#
-- source: t/hash_join_hypergraph.test:87
EXPLAIN FORMAT=TREE SELECT wide.c FROM narrow,wide WHERE narrow.a=wide.a;
--#
-- source: t/hash_join_hypergraph.test:91
EXPLAIN FORMAT=TREE SELECT 1 FROM narrow,wide WHERE narrow.a=wide.a;
--#
-- source: t/hash_join_hypergraph.test:93
DROP TABLE narrow,wide;
--#
-- source: t/hash_join_hypergraph.test:97
SET @old_threshold = @@session.secondary_engine_cost_threshold;
--#
-- source: t/hash_join_hypergraph.test:98
SET secondary_engine_cost_threshold = 0;
--#
-- source: t/hash_join_hypergraph.test:102
ALTER TABLE t1 SECONDARY_LOAD;
--#
-- source: t/hash_join_hypergraph.test:105
SET SESSION OPTIMIZER_TRACE="enabled=on";
--#
-- source: t/hash_join_hypergraph.test:108
SELECT 1 FROM t1 x1 JOIN t1 x2 ON x1.x=x2.x;
--#
-- source: t/hash_join_hypergraph.test:111
SELECT REGEXP_SUBSTR(trace, "- [{]HASH_JOIN",1,1,'n') IS NULL first,
REGEXP_SUBSTR(trace, "- [{]HASH_JOIN",1,2,'n') IS NULL second
FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: t/hash_join_hypergraph.test:115
SET SESSION OPTIMIZER_TRACE="enabled=off";
--#
-- source: t/hash_join_hypergraph.test:121
SET @@session.secondary_engine_cost_threshold = @old_threshold;
--#
-- source: t/hash_join_hypergraph.test:127
CREATE TABLE t1 (col1 INT, pad CHAR(50) DEFAULT 'x');
--#
-- source: t/hash_join_hypergraph.test:128
INSERT INTO t1 (col1) VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10);
--#
-- source: t/hash_join_hypergraph.test:134
SET join_buffer_size = 128;
--#
-- source: t/hash_join_hypergraph.test:141
SET SESSION OPTIMIZER_TRACE='enabled=on';
--#
-- source: t/hash_join_hypergraph.test:146
SELECT * FROM t1, t2 WHERE t1.col1 = t2.col1 LIMIT 3;
--#
-- source: t/hash_join_hypergraph.test:148
SELECT trace LIKE '%allow_spill_to_disk=false%' AS no_spill_proposed
  FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: t/hash_join_hypergraph.test:154
SELECT * FROM t1, t2 WHERE t1.col1 = t2.col1;
--#
-- source: t/hash_join_hypergraph.test:162
SELECT * FROM t1 STRAIGHT_JOIN t2 ON t1.col1 = t2.col1 LIMIT 3;
--#
-- source: t/hash_join_hypergraph.test:171
SELECT * FROM t1 LEFT JOIN t2 ON t1.col1 = t2.col1 LIMIT 3;
--#
-- source: t/hash_join_hypergraph.test:180
(SELECT t1.col1 FROM t1 JOIN t2 ON t1.col1 = t2.col1)
UNION DISTINCT
(SELECT col1 FROM t2) LIMIT 3;
--#
-- source: t/hash_join_hypergraph.test:187
SET SESSION OPTIMIZER_TRACE='enabled=off';
--#
-- source: t/hash_join_hypergraph.test:189
SET join_buffer_size = DEFAULT;
--#
-- source: t/hash_join_hypergraph.test:197
CREATE TABLE t3 (col1 INT, pad CHAR(200) DEFAULT 'x');
--#
-- source: t/hash_join_hypergraph.test:198
INSERT INTO t3 (col1)
  WITH RECURSIVE seq(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM seq WHERE n<1000)
  SELECT n FROM seq;
--#
-- source: t/hash_join_hypergraph.test:201
CREATE TABLE t4 SELECT * FROM t3;
--#
-- source: t/hash_join_hypergraph.test:202
ANALYZE TABLE t3, t4;
--#
-- source: t/hash_join_hypergraph.test:204
SET join_buffer_size = 1024;
--#
-- source: t/hash_join_hypergraph.test:208
EXPLAIN FORMAT=TREE SELECT * FROM t3, t4 WHERE t3.col1 = t4.col1 LIMIT 3;
--#
-- source: t/hash_join_hypergraph.test:220
EXPLAIN FORMAT=TREE SELECT * FROM t3, t4 WHERE t3.col1 = t4.col1 LIMIT 900;
--#
-- source: t/hash_join_hypergraph.test:223
SET join_buffer_size = 65536;
--#
-- source: t/hash_join_hypergraph.test:230
SELECT * FROM t3, t4 WHERE t3.col1 = t4.col1 LIMIT 3;
--#
-- source: t/hash_join_hypergraph.test:236
SELECT * FROM t3, t4 WHERE t3.col1 = t4.col1;
--#
-- source: t/hash_join_hypergraph.test:249
DROP TABLE t3, t4;
--#
-- source: t/having.test:9
select count(a) as b from t1 where a=0 having b > 0;
--#
-- source: t/having.test:12
select count(a) as b from t1 where a=0 having b >=0;
--#
-- source: t/having.test:14
explain select count(a) as b from t1 where a=0 having b >=0;
--#
-- source: t/having.test:21
CREATE TABLE t1 (
  raw_id int(10) NOT NULL default '0',
  chr_start int(10) NOT NULL default '0',
  chr_end int(10) NOT NULL default '0',
  raw_start int(10) NOT NULL default '0',
  raw_end int(10) NOT NULL default '0',
  raw_ori int(2) NOT NULL default '0'
);
--#
-- source: t/having.test:30
INSERT INTO t1 VALUES (469713,1,164123,1,164123,1),(317330,164124,317193,101,153170,1),(469434,317194,375620,101,58527,1),(591816,375621,484273,1,108653,1),(591807,484274,534671,91,50488,1),(318885,534672,649362,101,114791,1),(318728,649363,775520,102,126259,1),(336829,775521,813997,101,38577,1),(317740,813998,953227,101,139330,1),(1,813998,953227,101,139330,1);
--#
-- source: t/having.test:32
CREATE TABLE t2 (
  id int(10) unsigned NOT NULL default '0',
  contig_id int(10) unsigned NOT NULL default '0',
  seq_start int(10) NOT NULL default '0',
  seq_end int(10) NOT NULL default '0',
  strand tinyint(2) NOT NULL default '0',
  KEY id (id)
);
--#
-- source: t/having.test:40
INSERT INTO t2 VALUES (133195,469713,61327,61384,1),(133196,469713,64113,64387,1),(133197,1,1,1,0),(133197,1,1,1,-2);
--#
-- source: t/having.test:41
SELECT e.id,
   MIN( IF(sgp.raw_ori=1,
          (e.seq_start+sgp.chr_start-sgp.raw_start),  
          (sgp.chr_start+sgp.raw_end-e.seq_end))) as start, 
   MAX( IF(sgp.raw_ori=1,
           (e.seq_end+sgp.chr_start-sgp.raw_start),  
           (sgp.chr_start+sgp.raw_end-e.seq_start))) as end, 
   AVG(IF (sgp.raw_ori=1,e.strand,(-e.strand))) as chr_strand 
FROM  t1 sgp,
      t2 e  
WHERE sgp.raw_id=e.contig_id 
GROUP BY e.id 
HAVING chr_strand= -1 and end >= 0 
  AND start <= 999660;
--#
-- source: t/having.test:61
CREATE TABLE t1 (Fld1 int(11) default NULL,Fld2 int(11) default NULL);
--#
-- source: t/having.test:62
INSERT INTO t1 VALUES (1,10),(1,20),(2,NULL),(2,NULL),(3,50);
--#
-- source: t/having.test:63
select Fld1, max(Fld2) as q from t1 group by Fld1 having q is not null;
--#
-- source: t/having.test:64
select Fld1, max(Fld2) from t1 group by Fld1 having max(Fld2) is not null;
--#
-- source: t/having.test:65
select Fld1, max(Fld2) from t1 group by Fld1 having avg(Fld2) is not null;
--#
-- source: t/having.test:66
select Fld1, max(Fld2) from t1 group by Fld1 having std(Fld2) is not null;
--#
-- source: t/having.test:67
select Fld1, max(Fld2) from t1 group by Fld1 having variance(Fld2) is not null;
--#
-- source: t/having.test:75
select id, sum(qty) as sqty from t1 group by id having sqty>2;
--#
-- source: t/having.test:76
select sum(qty) as sqty from t1 group by id having count(id) > 0;
--#
-- source: t/having.test:77
select sum(qty) as sqty from t1 group by id having count(distinct id) > 0;
--#
-- source: t/having.test:85
CREATE TABLE t1 (
  `id` bigint(20) NOT NULL default '0',
  `description` text
);
--#
-- source: t/having.test:90
CREATE TABLE t2 (
  `id` bigint(20) NOT NULL default '0',
  `description` varchar(20)
);
--#
-- source: t/having.test:95
INSERT INTO t1  VALUES (1, 'test');
--#
-- source: t/having.test:96
INSERT INTO t2 VALUES (1, 'test');
--#
-- source: t/having.test:98
CREATE TABLE t3 (
  `id`       bigint(20) NOT NULL default '0',
  `order_id` bigint(20) NOT NULL default '0'
);
--#
-- source: t/having.test:103
select
	a.id, a.description,
	count(b.id) as c 
from t1 a left join t3 b on a.id=b.order_id 
group by a.id, a.description 
having (a.description is not null) and (c=0);
--#
-- source: t/having.test:110
select
	a.*, 
	count(b.id) as c 
from t2 a left join t3 b on a.id=b.order_id 
group by a.id, a.description
having (a.description is not null) and (c=0);
--#
-- source: t/having.test:117
INSERT INTO t1  VALUES (2, 'test2');
--#
-- source: t/having.test:132
INSERT INTO t1 VALUES (3), (4), (1), (3), (1);
--#
-- source: t/having.test:135
SELECT SUM(a) FROM t1 GROUP BY a HAVING SUM(a)>0;
--#
-- source: t/having.test:137
SELECT SUM(a) FROM t1 GROUP BY a HAVING SUM(a);
--#
-- source: t/having.test:146
INSERT INTO t1 VALUES (1), (2), (1), (3), (2), (1);
--#
-- source: t/having.test:148
SELECT a FROM t1 GROUP BY a HAVING a > 1;
--#
-- source: t/having.test:149
SELECT a FROM t1 GROUP BY a HAVING 1 != 1 AND a > 1;
--#
-- source: t/having.test:150
SELECT 0 AS x, a FROM t1 GROUP BY x,a HAVING x=1 AND a > 1;
--#
-- source: t/having.test:153
EXPLAIN SELECT a FROM t1 GROUP BY a HAVING 1 != 1 AND a > 1;
--#
-- source: t/having.test:154
EXPLAIN SELECT 0 AS x, a FROM t1 GROUP BY x,a HAVING x=1 AND a > 1;
--#
-- source: t/having.test:156
DROP table t1;
--#
-- source: t/having.test:163
CREATE TABLE t2 (b int PRIMARY KEY, a int);
--#
-- source: t/having.test:164
CREATE TABLE t3 (b int, flag int);
--#
-- source: t/having.test:167
INSERT INTO t2 VALUES (1,1), (2,1), (3,1);
--#
-- source: t/having.test:168
INSERT INTO t3(b,flag) VALUES (2, 1);
--#
-- source: t/having.test:170
SELECT t1.a
  FROM t1 INNER JOIN t2 ON t1.a=t2.a LEFT JOIN t3 ON t2.b=t3.b
    GROUP BY t1.a, t2.b HAVING MAX(t3.flag)=0;
--#
-- source: t/having.test:174
SELECT DISTINCT t1.a, MAX(t3.flag)
  FROM t1 INNER JOIN t2 ON t1.a=t2.a LEFT JOIN t3 ON t2.b=t3.b
    GROUP BY t1.a, t2.b HAVING MAX(t3.flag)=0;
--#
-- source: t/having.test:178
SELECT DISTINCT t1.a
  FROM t1 INNER JOIN t2 ON t1.a=t2.a LEFT JOIN t3 ON t2.b=t3.b
    GROUP BY t1.a, t2.b HAVING MAX(t3.flag)=0;
--#
-- source: t/having.test:196
create table t1 (col1 int, col2 varchar(5), col_t1 int);
--#
-- source: t/having.test:197
create table t2 (col1 int, col2 varchar(5), col_t2 int);
--#
-- source: t/having.test:198
create table t3 (col1 int, col2 varchar(5), col_t3 int);
--#
-- source: t/having.test:200
insert into t1 values(10,'hello',10);
--#
-- source: t/having.test:201
insert into t1 values(20,'hello',20);
--#
-- source: t/having.test:202
insert into t1 values(30,'hello',30);
--#
-- source: t/having.test:203
insert into t1 values(10,'bye',10);
--#
-- source: t/having.test:204
insert into t1 values(10,'sam',10);
--#
-- source: t/having.test:205
insert into t1 values(10,'bob',10);
--#
-- source: t/having.test:208
insert into t3 select * from t1;
--#
-- source: t/having.test:210
select count(*) from t1 group by col1 having col1 = 10;
--#
-- source: t/having.test:211
select count(*) as count_col1 from t1 group by col1 having col1 = 10;
--#
-- source: t/having.test:212
select count(*) as count_col1 from t1 as tmp1 group by col1 having col1 = 10;
--#
-- source: t/having.test:213
select count(*) from t1 group by col2 having col2 = 'hello';
--#
-- source: t/having.test:215
select count(*) from t1 group by col2 having col1 = 10;
--#
-- source: t/having.test:217
select col1 as count_col1 from t1 as tmp1 group by col1 having col1 = 10;
--#
-- source: t/having.test:219
select col1 as count_col1 from t1 as tmp1 group by col1 having count_col1 = 10;
--#
-- source: t/having.test:221
select col1 as count_col1 from t1 as tmp1 group by count_col1 having col1 = 10;
--#
-- source: t/having.test:226
select col1 as count_col1 from t1 as tmp1 group by count_col1 having count_col1 = 10;
--#
-- source: t/having.test:230
select col1 as count_col1,col2 from t1 as tmp1 group by col1,col2 having col1 = 10;
--#
-- source: t/having.test:232
select col1 as count_col1,col2 from t1 as tmp1 group by col1,col2 having count_col1 = 10;
--#
-- source: t/having.test:234
select col1 as count_col1,col2 from t1 as tmp1 group by col1,col2 having col2 = 'hello';
--#
-- source: t/having.test:236
select col1 as count_col1,col2 as group_col2 from t1 as tmp1 group by col1,col2 having group_col2 = 'hello';
--#
-- source: t/having.test:238
select sum(col1) as co12 from t1 group by col2 having col2 10;
--#
-- source: t/having.test:240
select sum(col1) as co2, count(col2) as cc from t1 group by col1 having col1 =10;
--#
-- source: t/having.test:242
select t2.col2 from t2 group by t2.col1, t2.col2 having t1.col1 <= 10;
--#
-- source: t/having.test:250
select t1.col1 from t1
where t1.col2 in 
      (select t2.col2 from t2 
       group by t2.col1, t2.col2 having t2.col1 <= 10);
--#
-- source: t/having.test:255
select t1.col1 from t1
where t1.col2 in 
      (select t2.col2 from t2
       group by t2.col1, t2.col2
       having t2.col1 <=
              (select min(t3.col1) from t3));
--#
-- source: t/having.test:264
select t1.col1 from t1
where t1.col2 in
      (select t2.col2 from t2 
       group by t2.col1, t2.col2 having t1.col1 <= 10);
--#
-- source: t/having.test:271
select t1.col1 from t1
where t1.col2 in 
      (select t2.col2 from t2 
       group by t2.col1, t2.col2 having col_t1 <= 10);
--#
-- source: t/having.test:277
select sum(col1) from t1
group by col_t1
having (select col_t1 from t2 where col_t1 = col_t2 order by col_t2 limit 1);
--#
-- source: t/having.test:284
select t1.col1 from t1
where t1.col2 in 
      (select t2.col2 from t2 
       group by t2.col1, t2.col2 having col_t1 <= 10)
having col_t1 <= 20;
--#
-- source: t/having.test:292
select t1.col1 from t1
where t1.col2 in 
      (select t2.col2 from t2 
       group by t2.col1, t2.col2 having col_t1 <= 10)
group by col_t1
having col_t1 <= 20;
--#
-- source: t/having.test:305
select col_t1, sum(col1) from t1
group by col_t1
having col_t1 > 10 and
       exists (select sum(t2.col1) from t2
               group by t2.col2 having t2.col2 > 'b');
--#
-- source: t/having.test:315
select sum(col1) from t1
group by col_t1
having col_t1 in (select sum(t2.col1) from t2
                  group by t2.col2, t2.col1 having t2.col1 = t1.col1);
--#
-- source: t/having.test:322
select sum(col1) from t1
group by col_t1
having col_t1 in (select sum(t2.col1) from t2
                  group by t2.col2, t2.col1 having t2.col1 = col_t1);
--#
-- source: t/having.test:331
select t1.col1, t2.col1 from t1, t2 where t1.col1 = t2.col1
group by t1.col1, t2.col1 having col1 = 2;
--#
-- source: t/having.test:335
select t1.col1*10+t2.col1 from t1,t2 where t1.col1=t2.col1
group by t1.col1, t2.col1 having col1 = 2;
--#
-- source: t/having.test:344
select count(*) from t1 group by s1 having s1 is null;
--#
-- source: t/having.test:348
select s1*0 as s1 from t1 group by s1 having s1 <> 0;
--#
-- source: t/having.test:354
select s1*0 from t1 group by s1 having s1 = 0;
--#
-- source: t/having.test:356
select s1 from t1 group by 1 having 1 = 0;
--#
-- source: t/having.test:358
select count(s1) from t1 group by s1 having count(1+1)=2;
--#
-- source: t/having.test:362
select count(s1) from t1 group by s1 having s1*0=0;
--#
-- source: t/having.test:365
select * from t1 a, t1 b group by a.s1 having s1 is null;
--#
-- source: t/having.test:377
create table t1 (s1 char character set latin1 collate latin1_german1_ci);
--#
-- source: t/having.test:381
select s1,count(s1) from t1
group by s1 collate latin1_swedish_ci having s1 = 'y';
--#
-- source: t/having.test:397
DROP SCHEMA IF EXISTS HU;
--#
-- source: t/having.test:399
CREATE SCHEMA HU ;
--#
-- source: t/having.test:400
USE HU ;
--#
-- source: t/having.test:402
CREATE TABLE STAFF
 (EMPNUM   CHAR(3) NOT NULL UNIQUE,
  EMPNAME  CHAR(20),
  GRADE    DECIMAL(4),
  CITY     CHAR(15));
--#
-- source: t/having.test:408
CREATE TABLE PROJ
 (PNUM     CHAR(3) NOT NULL UNIQUE,
  PNAME    CHAR(20),
  PTYPE    CHAR(6),
  BUDGET   DECIMAL(9),
  CITY     CHAR(15));
--#
-- source: t/having.test:415
INSERT INTO STAFF VALUES ('E1','Alice',12,'Deale');
--#
-- source: t/having.test:416
INSERT INTO STAFF VALUES ('E2','Betty',10,'Vienna');
--#
-- source: t/having.test:417
INSERT INTO STAFF VALUES ('E3','Carmen',13,'Vienna');
--#
-- source: t/having.test:418
INSERT INTO STAFF VALUES ('E4','Don',12,'Deale');
--#
-- source: t/having.test:419
INSERT INTO STAFF VALUES ('E5','Ed',13,'Akron');
--#
-- source: t/having.test:421
INSERT INTO PROJ VALUES  ('P1','MXSS','Design',10000,'Deale');
--#
-- source: t/having.test:422
INSERT INTO PROJ VALUES  ('P2','CALM','Code',30000,'Vienna');
--#
-- source: t/having.test:423
INSERT INTO PROJ VALUES  ('P3','SDP','Test',30000,'Tampa');
--#
-- source: t/having.test:424
INSERT INTO PROJ VALUES  ('P4','SDP','Design',20000,'Deale');
--#
-- source: t/having.test:425
INSERT INTO PROJ VALUES  ('P5','IRM','Test',10000,'Vienna');
--#
-- source: t/having.test:426
INSERT INTO PROJ VALUES  ('P6','PAYR','Design',50000,'Deale');
--#
-- source: t/having.test:434
DROP SCHEMA HU;
--#
-- source: t/having.test:442
select f1 from t1 having max(f1)=f1;
--#
-- source: t/having.test:444
select f1 from t1 group by f1 having max(f1)=f1;
--#
-- source: t/having.test:445
set session sql_mode='ONLY_FULL_GROUP_BY';
--#
-- source: t/having.test:449
set session sql_mode='';
--#
-- source: t/having.test:456
CREATE TABLE t1 ( a INT, b INT);
--#
-- source: t/having.test:457
INSERT INTO t1 VALUES (1, 1), (2,2), (3, NULL);
--#
-- source: t/having.test:458
SELECT b, COUNT(DISTINCT a) FROM t1 GROUP BY b HAVING b is NULL;
--#
-- source: t/having.test:466
CREATE TABLE t1
(
 id1 INT,
 id2 INT NOT NULL,
 INDEX id1(id2)
);
--#
-- source: t/having.test:473
INSERT INTO t1 SET id1=1, id2=1;
--#
-- source: t/having.test:474
INSERT INTO t1 SET id1=2, id2=1;
--#
-- source: t/having.test:475
INSERT INTO t1 SET id1=3, id2=1;
--#
-- source: t/having.test:477
SELECT t1.id1,
(SELECT 0 FROM DUAL
 WHERE t1.id1=t1.id1) AS amount FROM t1
WHERE t1.id2 = 1
HAVING amount > 0
ORDER BY t1.id1;
--#
-- source: t/having.test:489
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 INT, f3 INT);
--#
-- source: t/having.test:490
INSERT INTO t1 VALUES (2,7,9), (4,7,9), (6,2,9), (17,0,9);
--#
-- source: t/having.test:492
SELECT table1.f1, table2.f2
FROM t1 AS table1
JOIN t1 AS table2 ON table1.f3 = table2.f3
WHERE table2.f1 = 2
GROUP BY table1.f1, table2.f2
HAVING (table2.f2 = 8 AND table1.f1 >= 6);
--#
-- source: t/having.test:499
EXPLAIN
SELECT table1.f1, table2.f2
FROM t1 AS table1
JOIN t1 AS table2 ON table1.f3 = table2.f3
WHERE table2.f1 = 2
GROUP BY table1.f1, table2.f2
HAVING (table2.f2 = 8 AND table1.f1 >= 6);
--#
-- source: t/having.test:507
EXPLAIN
SELECT table1.f1, table2.f2
FROM t1 AS table1
JOIN t1 AS table2 ON table1.f3 = table2.f3
WHERE table2.f1 = 2
GROUP BY table1.f1, table2.f2
HAVING (table2.f2 = 8);
--#
-- source: t/having.test:521
INSERT INTO t1 VALUES (10,8);
--#
-- source: t/having.test:523
INSERT INTO t2 VALUES (5);
--#
-- source: t/having.test:525
SELECT  COUNT(f1) FROM t2
HAVING (7, 9)  IN (SELECT f1, MIN(f2) FROM t1);
--#
-- source: t/having.test:530
CREATE TABLE t1 (f1 INT, f2 VARCHAR(1));
--#
-- source: t/having.test:531
INSERT INTO t1 VALUES (16,'f');
--#
-- source: t/having.test:533
CREATE TABLE t2 (f1 INT, f2 VARCHAR(1));
--#
-- source: t/having.test:534
INSERT INTO t2 VALUES (13,'f');
--#
-- source: t/having.test:535
INSERT INTO t2 VALUES (20,'f');
--#
-- source: t/having.test:536
CREATE TABLE t3 (f1 INT, f2 VARCHAR(1));
--#
-- source: t/having.test:537
INSERT INTO t3 VALUES (7,'f');
--#
-- source: t/having.test:539
SELECT t1.f2 FROM t1
STRAIGHT_JOIN (t2 JOIN t3 ON t3.f2  = t2.f2  ) ON t3 .f2  = t2 .f2
HAVING ('v', 'i') NOT IN (SELECT f2, MIN(f2) FROM t1)
ORDER BY f2;
--#
-- source: t/having.test:550
INSERT INTO t1 VALUES (16,'d');
--#
-- source: t/having.test:552
INSERT INTO t2 VALUES (13,'e');
--#
-- source: t/having.test:553
INSERT INTO t2 VALUES (20,'d');
--#
-- source: t/having.test:555
SELECT MAX(t2.f2) FROM t2 JOIN t1 ON t1.f2
HAVING ('e' , 'd') IN
(SELECT ts1.f2, ts2.f2 FROM t2 ts1 JOIN t2 ts2 ON ts1.f1)
ORDER BY t1.f2;
--#
-- source: t/having.test:568
CREATE TABLE t1 (f1 INT(11), f2 VARCHAR(1), PRIMARY KEY (f1));
--#
-- source: t/having.test:569
INSERT INTO t1 VALUES (1,'f');
--#
-- source: t/having.test:571
CREATE TABLE t2 (f1 INT(11), f2 VARCHAR(1));
--#
-- source: t/having.test:572
INSERT INTO t2 VALUES (2,'m');
--#
-- source: t/having.test:573
INSERT INTO t2 VALUES (3,'m');
--#
-- source: t/having.test:574
INSERT INTO t2 VALUES (11,NULL);
--#
-- source: t/having.test:575
INSERT INTO t2 VALUES (12,'k');
--#
-- source: t/having.test:577
SELECT MAX(t1.f1) field1
FROM t1 JOIN t2 ON t2.f2 LIKE 'x'
HAVING field1 < 7;
--#
-- source: t/having.test:588
INSERT INTO t1 VALUES (1, 0), (2, 1), (3, 2);
--#
-- source: t/having.test:591
SELECT t1.f1
FROM t1
HAVING (3, 2) IN (SELECT f1, f2 FROM t2) AND t1.f1  >= 0
ORDER BY t1.f1;
--#
-- source: t/having.test:596
SELECT t1.f1
FROM t1
HAVING (3, 2) IN (SELECT 4, 2) AND t1.f1  >= 0
ORDER BY t1.f1;
--#
-- source: t/having.test:601
SELECT t1.f1
FROM t1
HAVING 2 IN (SELECT f2 FROM t2) AND t1.f1  >= 0
ORDER BY t1.f1;
--#
-- source: t/having.test:616
CREATE TABLE t2 (
  f1 INT,
  PRIMARY KEY (f1)
);
--#
-- source: t/having.test:622
CREATE TABLE t1 (
  f1 INT,
  f2 VARCHAR(1),
  f3 VARCHAR(1),
  PRIMARY KEY (f1),
  KEY (f2, f1)
);
--#
-- source: t/having.test:629
INSERT INTO t1 VALUES (8, 'g', 'g'), (11, 'a', 'a');
--#
-- source: t/having.test:631
SELECT t1.f1 FROM t1 JOIN t2 ON t2.f1 = t1.f1
WHERE t1.f3 AND t1.f2 IN ('f')
HAVING (1 ,6) IN (SELECT 3, 6)
ORDER BY t1.f1;
--#
-- source: t/having.test:642
CREATE TABLE t1 (pk INT PRIMARY KEY, i4 INT);
--#
-- source: t/having.test:643
INSERT INTO t1 VALUES (2,7), (4,7), (6,2), (17,0);
--#
-- source: t/having.test:646
SELECT MIN(table1.i4), MIN(table2.pk) as min_pk
FROM t1 as table1, t1 as table2
WHERE table1.pk = 1;
--#
-- source: t/having.test:651
SELECT MIN(table1.i4), MIN(table2.pk) as min_pk
FROM t1 as table1, t1 as table2
WHERE table1.pk = 1
HAVING min_pk <= 10;
--#
-- source: t/having.test:666
insert into t1 values(1,10),(2,20),(3,30);
--#
-- source: t/having.test:667
select a from t1 having a=3;
--#
-- source: t/having.test:668
select a as x from t1 having x=3;
--#
-- source: t/having.test:669
select avg(a) as x from t1 having x=2;
--#
-- source: t/having.test:670
select a as foo, sum(b) as bar from t1 group by a having foo<10;
--#
-- source: t/having.test:671
select a as foo, sum(b) as bar from t1
 group by a
 having bar>10
 order by foo+10;
--#
-- source: t/having.test:675
select a as foo,
  (select t1_inner.b from t1 as t1_inner where
   t1_inner.a=t1_outer.a+1)
 as bar from t1 as t1_outer
 group by a
 having bar<30
 order by bar+5;
--#
-- source: t/having.test:682
select a as foo,
  (select t1_inner.b from t1 as t1_inner where
   t1_inner.a=t1_outer.a+1)
 as bar from t1 as t1_outer
 group by foo
 having bar<30
 order by bar+5;
--#
-- source: t/having.test:697
SELECT a FROM (SELECT 1 FROM t1 AS From1) AS From2 
  NATURAL RIGHT OUTER JOIN t1 AS Outjoin3 
GROUP BY 1 HAVING (
  SELECT 1 FROM t1 AS Grouphaving4 GROUP BY 1 HAVING a);
--#
-- source: t/having.test:701
SELECT a FROM (SELECT 1 FROM t1 AS From1) AS From2
  NATURAL RIGHT OUTER JOIN t1 AS Outjoin3
GROUP BY 1 HAVING
  sin((SELECT 1 FROM t1 AS Grouphaving4 GROUP BY 1 HAVING a));
--#
-- source: t/having.test:706
CREATE TABLE t2 (a INT) ENGINE=INNODB;
--#
-- source: t/having.test:707
SELECT Outjoin3.a FROM (SELECT 1 FROM t1 AS From1) AS From2 
NATURAL RIGHT OUTER JOIN t2 AS Outjoin3 
GROUP BY 1 HAVING (
SELECT 1 FROM t1 AS GroupHaving4 GROUP BY 1 HAVING a);
--#
-- source: t/having.test:722
CREATE TABLE series (
  val INT(10) UNSIGNED NOT NULL
);
--#
-- source: t/having.test:725
INSERT INTO series VALUES(1);
--#
-- source: t/having.test:726
CREATE TABLE seq_calls (
  c INT
);
--#
-- source: t/having.test:729
INSERT INTO seq_calls VALUES(0);
--#
-- source: t/having_myisam.test:9
CREATE TABLE `t1` (
  `pk` int(11) NOT NULL AUTO_INCREMENT,
  `int_key` int(11) NOT NULL,
  PRIMARY KEY (`pk`),
  KEY `int_key` (`int_key`)
) AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
--#
-- source: t/having_myisam.test:16
INSERT INTO `t1` VALUES (1,7),(2,9);
--#
-- source: t/having_myisam.test:18
SELECT `pk`, `int_key` field1
FROM t1 WHERE  `pk`  <  3
HAVING  field1  <  8
ORDER  BY field1;
--#
-- source: t/having_myisam.test:31
CREATE TABLE ot (i int) ENGINE=MyISAM;
--#
-- source: t/having_myisam.test:32
INSERT INTO ot VALUES (1);
--#
-- source: t/having_myisam.test:34
CREATE TABLE it (i int) ENGINE=MyISAM;
--#
-- source: t/having_myisam.test:35
INSERT INTO it VALUES (7), (8);
--#
-- source: t/having_myisam.test:37
SELECT COUNT(i) AS x
FROM ot
WHERE (i) IN (SELECT i FROM it WHERE it.i <= 4) OR i IS NULL
HAVING x > 1;
--#
-- source: t/having_myisam.test:42
CREATE FUNCTION f(a INTEGER) RETURNS INTEGER DETERMINISTIC RETURN a*a;
--#
-- source: t/having_myisam.test:43
SELECT BIT_AND(i) AS x
FROM ot
WHERE f(2) < 2
HAVING x < 2;
--#
-- source: t/having_myisam.test:53
CREATE TABLE t1 (
  col_int_key INT,
  pk INT NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
) ENGINE=MyISAM;
--#
-- source: t/having_myisam.test:60
INSERT INTO t1 VALUES (6, 1);
--#
-- source: t/having_myisam.test:67
INSERT INTO t2 VALUES (5), (6), (7), (8);
--#
-- source: t/having_myisam.test:70
SELECT col_int_key
FROM t1 AS alias1
HAVING (2, 7) NOT IN
 (SELECT pk, SUM(pk)
  FROM t1
  WHERE pk <> (SELECT t2_alias1 .pk
               FROM t2 AS t2_alias1 JOIN t2 AS t2_alias2
              )
  GROUP BY pk
 );
--#
-- source: t/heap.test:12
create table t1 (a int not null,b int not null, primary key (a)) engine=heap comment="testing heaps" avg_row_length=100 min_rows=1 max_rows=100;
--#
-- source: t/heap.test:13
insert into t1 values(1,1),(2,2),(3,3),(4,4);
--#
-- source: t/heap.test:14
delete from t1 where a=1 or a=0;
--#
-- source: t/heap.test:19
select * from t1 where a=4;
--#
-- source: t/heap.test:20
update t1 set b=5 where a=4;
--#
-- source: t/heap.test:21
update t1 set b=b+1 where a>=3;
--#
-- source: t/heap.test:22
replace t1 values (3,3);
--#
-- source: t/heap.test:24
alter table t1 add c int not null, add key (c,a);
--#
-- source: t/heap.test:27
create table t1 (a int not null,b int not null, primary key (a)) engine=memory comment="testing heaps";
--#
-- source: t/heap.test:29
delete from t1 where a > 0;
--#
-- source: t/heap.test:33
create table t1 (a int not null,b int not null, primary key (a)) engine=heap comment="testing heaps";
--#
-- source: t/heap.test:35
alter table t1 modify a int not null auto_increment, engine=innodb, comment="new innodb table";
--#
-- source: t/heap.test:40
create table t1 (a int not null) engine=heap;
--#
-- source: t/heap.test:41
insert into t1 values (869751),(736494),(226312),(802616),(728912);
--#
-- source: t/heap.test:42
select * from t1 where a > 736494;
--#
-- source: t/heap.test:43
alter table t1 add unique uniq_id(a);
--#
-- source: t/heap.test:45
select * from t1 where a = 736494;
--#
-- source: t/heap.test:47
select * from t1 where a=869751 or a=736494;
--#
-- source: t/heap.test:49
select * from t1 where a in (869751,736494,226312,802616);
--#
-- source: t/heap.test:52
explain select * from t1 where a in (869751,736494,226312,802616);
--#
-- source: t/heap.test:55
create table t1 (x int not null, y int not null, key x (x), unique y (y))
engine=heap;
--#
-- source: t/heap.test:57
insert into t1 values (1,1),(2,2),(1,3),(2,4),(2,5),(2,6);
--#
-- source: t/heap.test:59
select * from t1 where x=1;
--#
-- source: t/heap.test:61
select * from t1,t1 as t2 where t1.x=t2.y;
--#
-- source: t/heap.test:62
explain select * from t1,t1 as t2 where t1.x=t2.y;
--#
-- source: t/heap.test:65
create table t1 (a int) engine=heap;
--#
-- source: t/heap.test:67
select max(a) from t1;
--#
-- source: t/heap.test:70
CREATE TABLE t1 ( a int not null default 0, b int not null default 0,  key(a),  key(b)  ) ENGINE=HEAP;
--#
-- source: t/heap.test:71
insert into t1 values(1,1),(1,2),(2,3),(1,3),(1,4),(1,5),(1,6);
--#
-- source: t/heap.test:73
select * from t1 where a=1;
--#
-- source: t/heap.test:79
create table t1 (id int unsigned not null, primary key (id)) engine=HEAP;
--#
-- source: t/heap.test:81
select max(id) from t1;
--#
-- source: t/heap.test:84
replace into t1 values(1);
--#
-- source: t/heap.test:87
create table t1 (n int) engine=heap;
--#
-- source: t/heap.test:95
CREATE table t1(f1 int not null,f2 char(20) not 
null,index(f2)) engine=heap;
--#
-- source: t/heap.test:97
INSERT into t1 set f1=12,f2="bill";
--#
-- source: t/heap.test:98
INSERT into t1 set f1=13,f2="bill";
--#
-- source: t/heap.test:99
INSERT into t1 set f1=14,f2="bill";
--#
-- source: t/heap.test:100
INSERT into t1 set f1=15,f2="bill";
--#
-- source: t/heap.test:101
INSERT into t1 set f1=16,f2="ted";
--#
-- source: t/heap.test:102
INSERT into t1 set f1=12,f2="ted";
--#
-- source: t/heap.test:106
delete from t1 where f2="bill";
--#
-- source: t/heap.test:114
create table t1 (btn char(10) not null, key(btn)) charset utf8mb4 engine=heap;
--#
-- source: t/heap.test:115
insert into t1 values ("hello"),("hello"),("hello"),("hello"),("hello"),("a"),("b"),("c"),("d"),("e"),("f"),("g"),("h"),("i");
--#
-- source: t/heap.test:116
explain select * from t1 where btn like "q%";
--#
-- source: t/heap.test:117
select * from t1 where btn like "q%";
--#
-- source: t/heap.test:118
alter table t1 add column new_col char(1) not null, add key (btn,new_col), drop key btn;
--#
-- source: t/heap.test:119
update t1 set new_col=left(btn,1);
--#
-- source: t/heap.test:120
explain select * from t1 where btn="a";
--#
-- source: t/heap.test:121
explain select * from t1 where btn="a" and new_col="a";
--#
-- source: t/heap.test:128
CREATE TABLE t1 (
  a int default NULL,
  b int default NULL,
  KEY a (a),
  UNIQUE b (b)
) engine=heap;
--#
-- source: t/heap.test:134
INSERT INTO t1 VALUES (NULL,99),(99,NULL),(1,1),(2,2),(1,3);
--#
-- source: t/heap.test:135
SELECT * FROM t1 WHERE a=NULL;
--#
-- source: t/heap.test:136
explain SELECT * FROM t1 WHERE a IS NULL;
--#
-- source: t/heap.test:137
SELECT * FROM t1 WHERE a<=>NULL;
--#
-- source: t/heap.test:138
SELECT * FROM t1 WHERE b=NULL;
--#
-- source: t/heap.test:139
explain SELECT * FROM t1 WHERE b IS NULL;
--#
-- source: t/heap.test:140
SELECT * FROM t1 WHERE b<=>NULL;
--#
-- source: t/heap.test:146
CREATE TABLE t1 (
  a int default NULL,
  key a (a)
) ENGINE=HEAP;
--#
-- source: t/heap.test:150
INSERT INTO t1 VALUES (10), (10), (10);
--#
-- source: t/heap.test:151
EXPLAIN SELECT * FROM t1 WHERE a=10;
--#
-- source: t/heap.test:152
SELECT * FROM t1 WHERE a=10;
--#
-- source: t/heap.test:159
CREATE TABLE t1 (a int not null, primary key(a)) engine=heap;
--#
-- source: t/heap.test:160
INSERT into t1 values (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),(11);
--#
-- source: t/heap.test:161
DELETE from t1 where a < 100;
--#
-- source: t/heap.test:168
CREATE TABLE `job_titles` (
  `job_title_id` int(6) unsigned NOT NULL default '0',
  `job_title` char(18) NOT NULL default '',
  PRIMARY KEY  (`job_title_id`),
  UNIQUE KEY `job_title_id` (`job_title_id`,`job_title`)
) ENGINE=HEAP;
--#
-- source: t/heap.test:175
SELECT MAX(job_title_id) FROM job_titles;
--#
-- source: t/heap.test:177
DROP TABLE job_titles;
--#
-- source: t/heap.test:184
CREATE TABLE t1 (a INT NOT NULL, B INT, KEY(B)) ENGINE=HEAP;
--#
-- source: t/heap.test:185
INSERT INTO t1 VALUES(1,1), (1,NULL);
--#
-- source: t/heap.test:186
SELECT * FROM t1 WHERE B is not null;
--#
-- source: t/heap.test:193
CREATE TABLE t1 (pseudo char(35) PRIMARY KEY, date int(10) unsigned NOT NULL) ENGINE=HEAP;
--#
-- source: t/heap.test:194
INSERT INTO t1 VALUES ('massecot',1101106491),('altec',1101106492),('stitch+',1101106304),('Seb Corgan',1101106305),('beerfilou',1101106263),('flaker',1101106529),('joce8',5),('M4vrick',1101106418),('gabay008',1101106525),('Vamp irX',1101106291),('ZoomZip',1101106546),('rip666',1101106502),('CBP ',1101106397),('guezpard',1101106496);
--#
-- source: t/heap.test:195
DELETE FROM t1 WHERE date<1101106546;
--#
-- source: t/heap.test:203
create table t1(a char(2)) engine=memory;
--#
-- source: t/heap.test:204
insert into t1 values (NULL), (NULL);
--#
-- source: t/heap.test:206
insert into t1 values ('2'), ('3');
--#
-- source: t/heap.test:216
set default_storage_engine=HEAP;
--#
-- source: t/heap.test:222
create table t1 (v varchar(10), c char(10), t varchar(50)) charset utf8mb4;
--#
-- source: t/heap.test:223
insert into t1 values('+ ', '+ ', '+ ');
--#
-- source: t/heap.test:224
set @a=repeat(' ',20);
--#
-- source: t/heap.test:225
insert into t1 values (concat('+',@a),concat('+',@a),concat('+',@a));
--#
-- source: t/heap.test:226
select concat('*',v,'*',c,'*',t,'*') from t1;
--#
-- source: t/heap.test:232
create table t3 charset utf8mb4 select * from t1;
--#
-- source: t/heap.test:234
alter table t1 modify c varchar(10);
--#
-- source: t/heap.test:236
alter table t1 modify v char(10);
--#
-- source: t/heap.test:239
alter table t1 modify t varchar(10);
--#
-- source: t/heap.test:248
create table t1 (v varchar(10), c char(10), t varchar(50), key(v), key(c), key(t(10))) charset latin1;
--#
-- source: t/heap.test:266
insert into t1 values(concat('a','!'),concat('a','!'),concat('a','!'));
--#
-- source: t/heap.test:267
select count(*) from t1 where v='a';
--#
-- source: t/heap.test:268
select count(*) from t1 where c='a';
--#
-- source: t/heap.test:269
select count(*) from t1 where t='a';
--#
-- source: t/heap.test:270
select count(*) from t1 where v='a  ';
--#
-- source: t/heap.test:271
select count(*) from t1 where c='a  ';
--#
-- source: t/heap.test:272
select count(*) from t1 where t='a  ';
--#
-- source: t/heap.test:273
select count(*) from t1 where v between 'a' and 'a ';
--#
-- source: t/heap.test:274
select count(*) from t1 where v between 'a' and 'a ' and v between 'a  ' and 'b\n';
--#
-- source: t/heap.test:275
select count(*) from t1 where v like 'a%';
--#
-- source: t/heap.test:276
select count(*) from t1 where c like 'a%';
--#
-- source: t/heap.test:277
select count(*) from t1 where t like 'a%';
--#
-- source: t/heap.test:278
select count(*) from t1 where v like 'a %';
--#
-- source: t/heap.test:279
explain select count(*) from t1 where v='a  ';
--#
-- source: t/heap.test:280
explain select count(*) from t1 where c='a  ';
--#
-- source: t/heap.test:281
explain select count(*) from t1 where t='a  ';
--#
-- source: t/heap.test:282
explain select count(*) from t1 where v like 'a%';
--#
-- source: t/heap.test:283
explain select count(*) from t1 where v between 'a' and 'a ';
--#
-- source: t/heap.test:284
explain select count(*) from t1 where v between 'a' and 'a ' and v between 'a  ' and 'b\n';
--#
-- source: t/heap.test:287
alter table t1 add unique(v);
--#
-- source: t/heap.test:288
select concat('*',v,'*',c,'*',t,'*') as qq from t1 where v='a' order by length(concat('*',v,'*',c,'*',t,'*'));
--#
-- source: t/heap.test:289
explain select * from t1 where v='a';
--#
-- source: t/heap.test:293
select v,count(*) from t1 group by v order by v limit 9;
--#
-- source: t/heap.test:294
select v,count(t) from t1 group by v order by v limit 10;
--#
-- source: t/heap.test:295
select v,count(c) from t1 group by v order by v limit 10;
--#
-- source: t/heap.test:296
select sql_big_result trim(v),count(t) from t1 group by v order by v limit 10;
--#
-- source: t/heap.test:297
select sql_big_result trim(v),count(c) from t1 group by v order by v limit 10;
--#
-- source: t/heap.test:298
select c,count(*) from t1 group by c order by c limit 10;
--#
-- source: t/heap.test:299
select c,count(t) from t1 group by c order by c limit 10;
--#
-- source: t/heap.test:300
select sql_big_result c,count(t) from t1 group by c order by c limit 10;
--#
-- source: t/heap.test:301
select t,count(*) from t1 group by t order by t limit 10;
--#
-- source: t/heap.test:302
select t,count(t) from t1 group by t order by t limit 10;
--#
-- source: t/heap.test:303
select sql_big_result trim(t),count(t) from t1 group by t order by t limit 10;
--#
-- source: t/heap.test:310
create table t1 (a char(10), unique (a)) charset latin1;
--#
-- source: t/heap.test:317
insert into t1 values ('a '),('a  '),('a   '),('a         ');
--#
-- source: t/heap.test:324
update t1 set a='a      ' where a like 'a ';
--#
-- source: t/heap.test:332
create table t1 (v varchar(10), c char(10), t varchar(50), key using btree (v), key using btree (c), key using btree (t(10))) charset latin1;
--#
-- source: t/heap.test:350
insert into t1 values(concat('a',char(1)),concat('a',char(1)),concat('a',char(1)));
--#
-- source: t/heap.test:408
create table t1 (v varchar(10), c char(10), t varchar(50), key(v(5)), key(c(5)), key(t(5))) charset utf8mb4;
--#
-- source: t/heap.test:412
create table t1 (v varchar(65530), key(v(10))) charset latin1;
--#
-- source: t/heap.test:414
insert into t1 values(repeat('a',65530));
--#
-- source: t/heap.test:415
select length(v) from t1 where v=repeat('a',65530);
--#
-- source: t/heap.test:427
create table t1 (a bigint unsigned auto_increment primary key, b int,
  key (b, a)) engine=heap;
--#
-- source: t/heap.test:429
insert t1 (b) values (1),(1),(1),(1),(1),(1),(1),(1);
--#
-- source: t/heap.test:433
create table t1 (a int not null, b int not null auto_increment,
  primary key(a, b), key(b)) engine=heap;
--#
-- source: t/heap.test:435
insert t1 (a) values (1),(1),(1),(1),(1),(1),(1),(1);
--#
-- source: t/heap.test:440
create table t1 (a int not null, b int not null auto_increment,
  primary key(a, b)) engine=heap;
--#
-- source: t/heap.test:446
create table t1 (c char(255), primary key(c(90)));
--#
-- source: t/heap.test:447
insert into t1 values ("abcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz");
--#
-- source: t/heap.test:455
CREATE TABLE t1 (a int, key(a)) engine=heap;
--#
-- source: t/heap.test:460
select * from t1 where a = 0;
--#
-- source: t/heap.test:468
create table t1 (c char(10)) charset utf8mb4 engine=memory;
--#
-- source: t/heap.test:469
create table t2 (c varchar(10)) charset utf8mb4 engine=memory;
--#
-- source: t/heap.test:472
show table status like 't_';
--#
-- source: t/heap.test:479
CREATE TABLE t1(a VARCHAR(1), b VARCHAR(2), c VARCHAR(256),
                KEY(a), KEY(b), KEY(c)) ENGINE=MEMORY;
--#
-- source: t/heap.test:481
INSERT INTO t1 VALUES('a','aa',REPEAT('a', 256)),('a','aa',REPEAT('a',256));
--#
-- source: t/heap.test:482
SELECT COUNT(*) FROM t1 WHERE a='a';
--#
-- source: t/heap.test:483
SELECT COUNT(*) FROM t1 WHERE b='aa';
--#
-- source: t/heap.test:484
SELECT COUNT(*) FROM t1 WHERE c=REPEAT('a',256);
--#
-- source: t/heap.test:492
CREATE TABLE t1(c1 VARCHAR(100), c2 INT) ENGINE=MEMORY;
--#
-- source: t/heap.test:493
INSERT INTO t1 VALUES('', 0);
--#
-- source: t/heap.test:494
ALTER TABLE t1 MODIFY c1 VARCHAR(101);
--#
-- source: t/heap.test:495
SELECT c2 FROM t1;
--#
-- source: t/heap.test:503
CREATE TABLE h1 (f1 VARCHAR(1), f2 INT NOT NULL,
                 UNIQUE KEY h1i (f1,f2) USING BTREE ) ENGINE=HEAP;
--#
-- source: t/heap.test:505
INSERT INTO h1 VALUES(NULL,0),(NULL,1);
--#
-- source: t/heap.test:506
SELECT 'wrong' as 'result' FROM dual WHERE ('h', 0) NOT IN (SELECT * FROM h1);
--#
-- source: t/heap.test:508
CREATE TABLE t1 (  
  pk int NOT NULL,  
  col_int_nokey INT,  
  col_varchar_nokey VARCHAR(1),  
  PRIMARY KEY (pk)  
);
--#
-- source: t/heap.test:515
INSERT INTO t1 VALUES (19,5,'h'),(20,5,'h');
--#
-- source: t/heap.test:517
CREATE TABLE t2 (col_int_nokey INT);
--#
-- source: t/heap.test:521
CREATE VIEW v1 AS
  SELECT col_varchar_nokey, COUNT( col_varchar_nokey )
  FROM t1
  WHERE col_int_nokey <= 141 AND pk <= 4
;
--#
-- source: t/heap.test:527
SELECT col_int_nokey FROM t2
WHERE ('h', 0) NOT IN ( SELECT * FROM v1);
--#
-- source: t/heap.test:530
EXPLAIN SELECT col_int_nokey FROM t2
WHERE ('h', 0) NOT IN ( SELECT * FROM v1);
--#
-- source: t/heap.test:533
DROP TABLE t1,t2,h1;
--#
-- source: t/heap.test:540
CREATE TABLE t1 (
    c1 VARCHAR(10) NOT NULL,
    KEY i1 (c1(3))
) ENGINE=MEMORY DEFAULT CHARSET=latin1;
--#
-- source: t/heap.test:544
INSERT INTO t1 VALUES ('foo1'), ('bar2'), ('baz3');
--#
-- source: t/heap.test:546
SELECT * FROM t1 WHERE c1='bar2';
--#
-- source: t/heap.test:549
SELECT * FROM t1 IGNORE INDEX (i1) WHERE c1='bar2';
--#
-- source: t/heap_auto_increment.test:10
create table t1 (a int not null auto_increment,b int, primary key (a)) engine=heap auto_increment=3;
--#
-- source: t/heap_auto_increment.test:26
create table t1 (
  skey tinyint unsigned NOT NULL auto_increment PRIMARY KEY,
  sval char(20)
) engine=heap;
--#
-- source: t/heap_btree.test:20
alter table t1 add c int not null, add key using BTREE (c,a);
--#
-- source: t/heap_btree.test:24
insert into t1 values(-2,-2),(-1,-1),(0,0),(1,1),(2,2),(3,3),(4,4);
--#
-- source: t/heap_btree.test:25
delete from t1 where a > -3;
--#
-- source: t/heap_btree.test:29
create table t1 (x int not null, y int not null, key x  using BTREE (x,y), unique y  using BTREE (y))
engine=heap;
--#
-- source: t/heap_btree.test:32
explain select * from t1 where x=1;
--#
-- source: t/heap_btree.test:44
CREATE TABLE t1 ( a int not null default 0, b int not null default 0,  key  using BTREE (a,b),  key  using BTREE (b)  ) ENGINE=HEAP;
--#
-- source: t/heap_btree.test:52
explain select * from t1 where a=1 order by a,b;
--#
-- source: t/heap_btree.test:54
explain select * from t1 where a=1 order by b;
--#
-- source: t/heap_btree.test:55
select * from t1 where b=1;
--#
-- source: t/heap_btree.test:57
explain select * from t1 where b=1;
--#
-- source: t/heap_btree.test:95
create table t1 (btn char(10) not null, key using BTREE (btn)) charset utf8mb4 engine=heap;
--#
-- source: t/heap_btree.test:97
explain select * from t1 where btn like "i%";
--#
-- source: t/heap_btree.test:99
explain select * from t1 where btn like "h%";
--#
-- source: t/heap_btree.test:100
explain select * from t1 where btn like "a%";
--#
-- source: t/heap_btree.test:101
explain select * from t1 where btn like "b%";
--#
-- source: t/heap_btree.test:103
select * from t1 where btn like "ff%";
--#
-- source: t/heap_btree.test:104
select * from t1 where btn like " %";
--#
-- source: t/heap_btree.test:106
alter table t1 add column new_col char(1) not null, add key using BTREE (btn,new_col), drop key btn;
--#
-- source: t/heap_btree.test:116
CREATE TABLE t1 (
  a int default NULL,
  b int default NULL,
  KEY a using BTREE (a),
  UNIQUE b using BTREE (b)
) engine=heap;
--#
-- source: t/heap_btree.test:134
CREATE TABLE t1 (a int, b int, c int, key using BTREE (a, b, c)) engine=heap;
--#
-- source: t/heap_btree.test:135
INSERT INTO t1 VALUES (1, NULL, NULL), (1, 1, NULL), (1, NULL, 1);
--#
-- source: t/heap_btree.test:136
SELECT * FROM t1 WHERE a=1 and b IS NULL;
--#
-- source: t/heap_btree.test:137
SELECT * FROM t1 WHERE a=1 and c IS NULL;
--#
-- source: t/heap_btree.test:138
SELECT * FROM t1 WHERE a=1 and b IS NULL and c IS NULL;
--#
-- source: t/heap_btree.test:155
create table t1(a int not null, key using btree(a)) engine=heap;
--#
-- source: t/heap_btree.test:156
insert into t1 values (2), (2), (2), (1), (1), (3), (3), (3), (3);
--#
-- source: t/heap_btree.test:157
select a from t1 where a > 2 order by a;
--#
-- source: t/heap_btree.test:158
delete from t1 where a < 4;
--#
-- source: t/heap_btree.test:159
select a from t1 order by a;
--#
-- source: t/heap_btree.test:161
select a from t1 where a > 4 order by a;
--#
-- source: t/heap_btree.test:162
delete from t1 where a > 4;
--#
-- source: t/heap_btree.test:164
select a from t1 where a > 3 order by a;
--#
-- source: t/heap_btree.test:165
delete from t1 where a >= 2;
--#
-- source: t/heap_btree.test:172
CREATE TABLE t1 (
  c1 CHAR(3),
  c2 INTEGER,
  KEY USING BTREE(c1),
  KEY USING BTREE(c2)
) ENGINE= MEMORY;
--#
-- source: t/heap_btree.test:178
INSERT INTO t1 VALUES ('ABC',0), ('A',0), ('B',0), ('C',0);
--#
-- source: t/heap_btree.test:179
UPDATE t1 SET c2= c2 + 1 WHERE c1 = 'A';
--#
-- source: t/heap_btree.test:191
INSERT INTO t1 VALUES('1'), ('2');
--#
-- source: t/heap_btree.test:203
CREATE TABLE t1 (a INT, KEY USING BTREE(a)) ENGINE=MEMORY;
--#
-- source: t/heap_btree.test:204
INSERT INTO t1 VALUES(1),(2),(2);
--#
-- source: t/heap_btree.test:205
DELETE FROM t1 WHERE a=2;
--#
-- source: t/heap_btree.test:214
CREATE TABLE t1(val INT, KEY USING BTREE(val)) ENGINE=memory;
--#
-- source: t/heap_btree.test:215
INSERT INTO t1 VALUES(0);
--#
-- source: t/heap_btree.test:217
SELECT INDEX_LENGTH FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='t1';
--#
-- source: t/heap_btree.test:218
UPDATE t1 SET val=1;
--#
-- source: t/heap_btree.test:228
INSERT INTO t1 VALUES(NULL),(NULL);
--#
-- source: t/heap_btree.test:234
create table t1(a varchar(255), b varchar(255), 
                key using btree (a,b)) engine=memory;
--#
-- source: t/heap_btree.test:236
insert into t1 values (1, 1), (3, 3), (2, 2), (NULL, 1), (NULL, NULL), (0, 0);
--#
-- source: t/heap_btree.test:245
CREATE TABLE t1(a INT, KEY USING BTREE (a)) ENGINE=MEMORY;
--#
-- source: t/heap_btree.test:246
INSERT INTO t1 VALUES(1),(1);
--#
-- source: t/heap_btree.test:247
DELETE a1 FROM t1 AS a1, t1 AS a2 WHERE a1.a=a2.a;
--#
-- source: t/heap_btree.test:253
CREATE TABLE t1(
  id INT AUTO_INCREMENT PRIMARY KEY,
  c1 INT NOT NULL,
  c2 INT NOT NULL,
  UNIQUE KEY USING BTREE (c2,c1)) ENGINE = MEMORY;
--#
-- source: t/heap_btree.test:261
EXPLAIN SELECT c2, COUNT(c1) FROM t1 GROUP BY c2;
--#
-- source: t/heap_btree.test:262
SELECT c2, COUNT(c1) FROM t1 GROUP BY c2;
--#
-- source: t/heap_btree_myisam.test:10
alter table t1 modify a int not null auto_increment, engine=myisam, comment="new myisam table";
--#
-- source: t/heap_btree_myisam.test:19
alter table t1 add unique uniq_id using BTREE (a);
--#
-- source: t/heap_btree_myisam.test:28
alter table t1 engine=myisam;
--#
-- source: t/heap_hash.test:21
alter table t1 add c int not null, add key using HASH (c,a);
--#
-- source: t/heap_hash.test:30
create table t1 (x int not null, y int not null, key x  using HASH (x), unique y  using HASH (y))
engine=heap;
--#
-- source: t/heap_hash.test:45
CREATE TABLE t1 ( a int not null default 0, b int not null default 0,  key  using HASH (a),  key  using HASH (b)  ) ENGINE=HEAP;
--#
-- source: t/heap_hash.test:89
create table t1 (btn char(10) not null, key using HASH (btn)) charset utf8mb4 engine=heap;
--#
-- source: t/heap_hash.test:93
alter table t1 add column new_col char(1) not null, add key using HASH (btn,new_col), drop key btn;
--#
-- source: t/heap_hash.test:103
CREATE TABLE t1 (
  a int default NULL,
  b int default NULL,
  KEY a using HASH (a),
  UNIQUE b using HASH (b)
) engine=heap;
--#
-- source: t/heap_hash.test:135
create table t1
(
  a char(8) not null,
  b char(20) not null,
  c int not null,
  key (a)
) charset utf8mb4 engine=heap;
--#
-- source: t/heap_hash.test:143
insert into t1 values ('aaaa', 'prefill-hash=5',0);
--#
-- source: t/heap_hash.test:144
insert into t1 values ('aaab', 'prefill-hash=0',0);
--#
-- source: t/heap_hash.test:145
insert into t1 values ('aaac', 'prefill-hash=7',0);
--#
-- source: t/heap_hash.test:146
insert into t1 values ('aaad', 'prefill-hash=2',0);
--#
-- source: t/heap_hash.test:147
insert into t1 values ('aaae', 'prefill-hash=1',0);
--#
-- source: t/heap_hash.test:148
insert into t1 values ('aaaf', 'prefill-hash=4',0);
--#
-- source: t/heap_hash.test:149
insert into t1 values ('aaag', 'prefill-hash=3',0);
--#
-- source: t/heap_hash.test:150
insert into t1 values ('aaah', 'prefill-hash=6',0);
--#
-- source: t/heap_hash.test:152
explain select * from t1 where a='aaaa';
--#
-- source: t/heap_hash.test:153
explain select * from t1 where a='aaab';
--#
-- source: t/heap_hash.test:154
explain select * from t1 where a='aaac';
--#
-- source: t/heap_hash.test:155
explain select * from t1 where a='aaad';
--#
-- source: t/heap_hash.test:173
create table t2 as select * from t1;
--#
-- source: t/heap_hash.test:184
create table t1 (
  id int unsigned not null primary key auto_increment, 
  name varchar(20) not null,
  index heap_idx(name),
  index btree_idx using btree(name)
) charset latin1 engine=heap;
--#
-- source: t/heap_hash.test:191
create table t2 (
  id int unsigned not null primary key auto_increment, 
  name varchar(20) not null,
  index btree_idx using btree(name),
  index heap_idx(name)
) charset latin1 engine=heap;
--#
-- source: t/heap_hash.test:198
insert into t1 (name) values ('Matt'), ('Lilu'), ('Corbin'), ('Carly'), 
  ('Suzy'), ('Hoppy'), ('Burrito'), ('Mimi'), ('Sherry'), ('Ben'), ('Phil'), 
  ('Emily');
--#
-- source: t/heap_hash.test:202
explain select * from t1 where name='matt';
--#
-- source: t/heap_hash.test:203
explain select * from t2 where name='matt';
--#
-- source: t/heap_hash.test:205
explain select * from t1 where name='Lilu';
--#
-- source: t/heap_hash.test:206
explain select * from t2 where name='Lilu';
--#
-- source: t/heap_hash.test:208
explain select * from t1 where name='Phil';
--#
-- source: t/heap_hash.test:209
explain select * from t2 where name='Phil';
--#
-- source: t/heap_hash.test:214
insert into t1 (name) select name from t2;
--#
-- source: t/heap_hash.test:221
select count(*) from t1 where name='Matt';
--#
-- source: t/heap_hash.test:222
explain select * from t1 ignore index (btree_idx) where name='matt';
--#
-- source: t/heap_hash.test:228
create table t3
(
  a varchar(20) not null,
  b varchar(20) not null,
  key (a,b)
) charset latin1 engine=heap;
--#
-- source: t/heap_hash.test:234
insert into t3 select name, name from t1;
--#
-- source: t/heap_hash.test:235
show index from t3;
--#
-- source: t/heap_hash.test:239
explain select * from t1 ignore key(btree_idx), t3 where t1.name='matt' and t3.a = concat('',t1.name) and t3.b=t1.name;
--#
-- source: t/heap_hash.test:244
create temporary table t1 ( a int, index (a) ) engine=memory;
--#
-- source: t/heap_hash.test:245
insert into t1 values (1),(2),(3),(4),(5);
--#
-- source: t/heap_hash.test:246
select a from t1 where a in (1,3);
--#
-- source: t/heap_hash.test:247
explain select a from t1 where a in (1,3);
--#
-- source: t/heap_hash.test:258
CREATE TABLE t1(col1 VARCHAR(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL, 
                col2 VARCHAR(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL, 
                UNIQUE KEY key1 USING HASH (col1, col2)) ENGINE=MEMORY;
--#
-- source: t/heap_hash.test:261
INSERT INTO t1 VALUES('A', 'A');
--#
-- source: t/heap_hash.test:265
CREATE TABLE t1(col1 VARCHAR(32) CHARACTER SET latin1 COLLATE latin1_bin NOT NULL, 
                col2 VARCHAR(32) CHARACTER SET latin1 COLLATE latin1_bin NOT NULL, 
                UNIQUE KEY key1 USING HASH (col1, col2)) ENGINE=MEMORY;
--#
-- source: t/heap_hash.test:280
CREATE TABLE t1 (col_int_nokey INT,
                 col_int_key INT,
		 INDEX(col_int_key) USING HASH) ENGINE = HEAP;
--#
-- source: t/heap_hash.test:283
INSERT INTO t1 (col_int_nokey, col_int_key) VALUES (3, 0), (4, 0), (3, 1);
--#
-- source: t/heap_hash.test:285
DELETE FROM t1 WHERE col_int_nokey = 5 ORDER BY col_int_key LIMIT 2;
--#
-- source: t/heap_hash.test:294
CREATE TABLE t1
(
   pk INT PRIMARY KEY,
   val INT,
   UNIQUE KEY USING HASH(val)
) ENGINE=MEMORY;
--#
-- source: t/heap_hash.test:301
INSERT INTO t1 VALUES (1, NULL);
--#
-- source: t/heap_hash.test:302
INSERT INTO t1 VALUES (2, NULL);
--#
-- source: t/heap_hash.test:303
INSERT INTO t1 VALUES (3, NULL);
--#
-- source: t/heap_hash.test:304
INSERT INTO t1 VALUES (4, NULL);
--#
-- source: t/heap_hash.test:307
SELECT * FROM t1 WHERE val IS NULL;
--#
-- source: t/heap_hash.test:308
EXPLAIN SELECT * FROM t1 WHERE val IS NULL;
--#
-- source: t/heap_hash.test:316
CREATE TABLE t1(
  id INT AUTO_INCREMENT PRIMARY KEY,
  c1 INT NOT NULL,
  c2 INT NOT NULL,
  UNIQUE KEY USING HASH (c2,c1)) ENGINE = MEMORY;
--#
-- source: t/heap_hash.test:334
CREATE TABLE t1 (
  f1 int NOT NULL,
  f2 int NOT NULL,
  f3 date NOT NULL,
  KEY k1 (f2,f3) USING HASH
) ENGINE=MEMORY;
--#
-- source: t/heap_hash.test:341
INSERT INTO t1 VALUES
(1, 15409, '2019-02-25'), (2, 15911, '2019-02-25'), (3, 15929, '2019-02-25'), (4, 15936, '2019-02-25'),
(5, 16004, '2019-02-25'), (6, 16005, '2019-02-25'), (7, 16007, '2019-02-25'),(8, 16029, '2019-02-25'),
(9, 16031, '2019-02-25'), (10, 16052, '2019-02-25'), (11, 16054, '2019-02-25'), (12, 16040, '2019-02-25'),
(13, 12485, '2019-02-25'), (14, 15892, '2019-02-25'), (15, 16035, '2019-02-25'), (16, 16060, '2019-02-25'),
(17, 16066, '2019-02-25'), (18, 16093, '2019-02-25'), (19, 16057, '2019-02-25'), (20, 16027, '2019-02-25'),
(21, 15988, '2019-02-25');
--#
-- source: t/heap_hash.test:349
SET eq_range_index_dive_limit = 1;
--#
-- source: t/heap_hash.test:361
SET eq_range_index_dive_limit = DEFAULT;
--#
-- source: t/heap_hash_myisam.test:23
alter table t1 add unique uniq_id using HASH (a);
--#
-- source: t/help.test:17
insert into mysql.help_category(help_category_id,name)values(10001,'impossible_category_1');
--#
-- source: t/help.test:18
select @category1_id:= 10001;
--#
-- source: t/help.test:19
insert into mysql.help_category(help_category_id,name)values(10002,'impossible_category_2');
--#
-- source: t/help.test:20
select @category2_id:= 10002;
--#
-- source: t/help.test:21
insert into mysql.help_category(help_category_id,name,parent_category_id)values(10003,'impossible_category_3',@category2_id);
--#
-- source: t/help.test:22
select @category3_id:= 10003;
--#
-- source: t/help.test:24
insert into mysql.help_topic(help_topic_id,name,help_category_id,description,example)values(10101,'impossible_function_1',@category1_id,'description of \n impossible_function1\n','example of \n impossible_function1');
--#
-- source: t/help.test:25
select @topic1_id:= 10101;
--#
-- source: t/help.test:26
insert into mysql.help_topic(help_topic_id,name,help_category_id,description,example)values(10102,'impossible_function_2',@category1_id,'description of \n impossible_function2\n','example of \n impossible_function2');
--#
-- source: t/help.test:27
select @topic2_id:= 10102;
--#
-- source: t/help.test:28
insert into mysql.help_topic(help_topic_id,name,help_category_id,description,example)values(10103,'impossible_function_3',@category2_id,'description of \n impossible_function3\n','example of \n impossible_function3');
--#
-- source: t/help.test:29
select @topic3_id:= 10103;
--#
-- source: t/help.test:30
insert into mysql.help_topic(help_topic_id,name,help_category_id,description,example)values(10104,'impossible_function_4',@category2_id,'description of \n impossible_function4\n','example of \n impossible_function4');
--#
-- source: t/help.test:31
select @topic4_id:= 10104;
--#
-- source: t/help.test:32
insert into mysql.help_topic(help_topic_id,name,help_category_id,description,example)values(10105,'impossible_function_7',@category3_id,'description of \n impossible_function5\n','example of \n impossible_function7');
--#
-- source: t/help.test:33
select @topic5_id:= 10105;
--#
-- source: t/help.test:35
insert into mysql.help_keyword(help_keyword_id,name)values(10201,'impossible_function_1');
--#
-- source: t/help.test:36
select @keyword1_id:= 10201;
--#
-- source: t/help.test:37
insert into mysql.help_keyword(help_keyword_id,name)values(10202,'impossible_function_5');
--#
-- source: t/help.test:38
select @keyword2_id:= 10202;
--#
-- source: t/help.test:39
insert into mysql.help_keyword(help_keyword_id,name)values(10203,'impossible_function_6');
--#
-- source: t/help.test:40
select @keyword3_id:= 10203;
--#
-- source: t/help.test:42
insert into mysql.help_relation(help_keyword_id,help_topic_id)values(@keyword1_id,@topic2_id);
--#
-- source: t/help.test:43
insert into mysql.help_relation(help_keyword_id,help_topic_id)values(@keyword2_id,@topic1_id);
--#
-- source: t/help.test:44
insert into mysql.help_relation(help_keyword_id,help_topic_id)values(@keyword3_id,@topic3_id);
--#
-- source: t/help.test:45
insert into mysql.help_relation(help_keyword_id,help_topic_id)values(@keyword3_id,@topic4_id);
--#
-- source: t/help.test:48
help 'function_of_my_dream';
--#
-- source: t/help.test:49
help '%possible_f%';
--#
-- source: t/help.test:50
help 'impossible_func%';
--#
-- source: t/help.test:51
help 'impossible_category%';
--#
-- source: t/help.test:52
help 'impossible_%';
--#
-- source: t/help.test:54
help '%function_1';
--#
-- source: t/help.test:55
help '%function_2';
--#
-- source: t/help.test:56
help '%function_3';
--#
-- source: t/help.test:57
help '%function_4';
--#
-- source: t/help.test:58
help '%function_5';
--#
-- source: t/help.test:59
help '%function_6';
--#
-- source: t/help.test:60
help '%function_7';
--#
-- source: t/help.test:62
help '%category_2';
--#
-- source: t/help.test:63
help 'impossible_function_1';
--#
-- source: t/help.test:64
help 'impossible_category_1';
--#
-- source: t/help.test:67
delete from mysql.help_topic where help_topic_id=@topic1_id;
--#
-- source: t/help.test:68
delete from mysql.help_topic where help_topic_id=@topic2_id;
--#
-- source: t/help.test:69
delete from mysql.help_topic where help_topic_id=@topic3_id;
--#
-- source: t/help.test:70
delete from mysql.help_topic where help_topic_id=@topic4_id;
--#
-- source: t/help.test:71
delete from mysql.help_topic where help_topic_id=@topic5_id;
--#
-- source: t/help.test:73
delete from mysql.help_category where help_category_id=@category3_id;
--#
-- source: t/help.test:74
delete from mysql.help_category where help_category_id=@category2_id;
--#
-- source: t/help.test:75
delete from mysql.help_category where help_category_id=@category1_id;
--#
-- source: t/help.test:77
delete from mysql.help_keyword where help_keyword_id=@keyword1_id;
--#
-- source: t/help.test:78
delete from mysql.help_keyword where help_keyword_id=@keyword2_id;
--#
-- source: t/help.test:79
delete from mysql.help_keyword where help_keyword_id=@keyword3_id;
--#
-- source: t/help.test:81
delete from mysql.help_relation where help_keyword_id=@keyword1_id and help_topic_id=@topic2_id;
--#
-- source: t/help.test:82
delete from mysql.help_relation where help_keyword_id=@keyword2_id and help_topic_id=@topic1_id;
--#
-- source: t/help.test:83
delete from mysql.help_relation where help_keyword_id=@keyword3_id and help_topic_id=@topic3_id;
--#
-- source: t/help.test:84
delete from mysql.help_relation where help_keyword_id=@keyword3_id and help_topic_id=@topic4_id;
--#
-- source: t/help_verbose.test:105
SELECT PLUGIN_NAME, PLUGIN_STATUS, LOAD_OPTION FROM INFORMATION_SCHEMA.PLUGINS
  WHERE PLUGIN_NAME IN ('ARCHIVE', 'BLACKHOLE', 'FEDERATED')
  ORDER BY PLUGIN_NAME;
--#
-- source: t/histogram_auto_update.test:7
CREATE TABLE t1 (x INT);
--#
-- source: t/histogram_auto_update.test:10
ANALYZE TABLE t1 UPDATE HISTOGRAM ON x;
--#
-- source: t/histogram_auto_update.test:11
SELECT histogram->'$."auto-update"' AS should_be_false FROM INFORMATION_SCHEMA.COLUMN_STATISTICS;
--#
-- source: t/histogram_auto_update.test:19
SELECT histogram->'$."auto-update"' AS should_be_true FROM INFORMATION_SCHEMA.COLUMN_STATISTICS;
--#
-- source: t/histogram_auto_update.test:28
CREATE TABLE t1 (c1 INT, c2 INT, c3 INT, c4 INT) STATS_AUTO_RECALC=0;
--#
-- source: t/histogram_auto_update.test:33
SELECT COLUMN_NAME, histogram->'$."buckets"' FROM INFORMATION_SCHEMA.COLUMN_STATISTICS ORDER BY COLUMN_NAME;
--#
-- source: t/histogram_auto_update.test:35
INSERT INTO t1 VALUES (1, 1, 1, 1);
--#
-- source: t/histogram_auto_update.test:43
CREATE TABLE t1 (x INT) STATS_AUTO_RECALC=0;
--#
-- source: t/histogram_auto_update.test:47
SELECT histogram->'$."histogram-type"' AS should_be_singleton FROM INFORMATION_SCHEMA.COLUMN_STATISTICS;
--#
-- source: t/histogram_auto_update.test:48
SELECT histogram->'$."number-of-buckets-specified"' AS should_be_3 FROM INFORMATION_SCHEMA.COLUMN_STATISTICS;
--#
-- source: t/histogram_auto_update.test:52
INSERT INTO t1 VALUES (3), (4), (5);
--#
-- source: t/histogram_auto_update.test:54
SELECT histogram->'$."histogram-type"' AS should_be_equiheight FROM INFORMATION_SCHEMA.COLUMN_STATISTICS;
--#
-- source: t/histogram_auto_update.test:75
SELECT get_filter_percentage(@v) AS should_be_33;
--#
-- source: t/histogram_auto_update.test:84
SELECT get_filter_percentage(@v) AS should_be_100;
--#
-- source: t/histogram_auto_update.test:92
INSERT INTO t1 VALUES (1), (1), (1), (1), (1);
--#
-- source: t/histogram_auto_update.test:110
INSERT INTO t1 VALUES (2), (2), (2), (2), (2);
--#
-- source: t/histogram_auto_update.test:118
SELECT get_filter_percentage(@v) AS should_be_50;
--#
-- source: t/histogram_auto_update.test:121
DROP FUNCTION get_filter_percentage;
--#
-- source: t/histogram_auto_update.test:129
SELECT histogram->'$."buckets"' AS should_be_empty FROM INFORMATION_SCHEMA.COLUMN_STATISTICS ORDER BY COLUMN_NAME;
--#
-- source: t/histogram_auto_update.test:131
SET DEBUG = '+d,update_histograms_failure';
--#
-- source: t/histogram_auto_update.test:140
SET DEBUG = '-d,update_histograms_failure';
--#
-- source: t/histogram_auto_update.test:142
SELECT histogram->'$."buckets"' AS should_be_nonempty FROM INFORMATION_SCHEMA.COLUMN_STATISTICS ORDER BY COLUMN_NAME;
--#
-- source: t/histogram_auto_update.test:150
CREATE TABLE t2 (x INT) STATS_AUTO_RECALC=0;
--#
-- source: t/histogram_auto_update.test:156
SELECT TABLE_NAME, histogram->'$."buckets"' AS should_be_nonempty FROM INFORMATION_SCHEMA.COLUMN_STATISTICS ORDER BY COLUMN_NAME;
--#
-- source: t/histogram_background_error.test:14
SET SESSION DEBUG = '-d,update_histograms_failure';
--#
-- source: t/histogram_background_error.test:45
INSERT INTO t1 VALUES (4), (5), (6);
--#
-- source: t/histogram_background_error_throttling.test:21
CREATE TABLE t2 (x INT);
--#
-- source: t/histogram_background_error_throttling.test:36
FLUSH ERROR LOGS;
--#
-- source: t/histogram_background_error_throttling.test:41
SELECT COUNT(*) AS should_be_one FROM performance_schema.error_log WHERE ERROR_CODE = 'MY-015116';
--#
-- source: t/histogram_equi_height.test:4
CREATE TABLE tbl_int (col1 INT);
--#
-- source: t/histogram_equi_height.test:5
INSERT INTO tbl_int VALUES (1), (2), (3), (4), (5), (6), (7), (8), (NULL), (NULL);
--#
-- source: t/histogram_equi_height.test:6
ANALYZE TABLE tbl_int;
--#
-- source: t/histogram_equi_height.test:7
ANALYZE TABLE tbl_int UPDATE HISTOGRAM ON col1 WITH 2 BUCKETS;
--#
-- source: t/histogram_equi_height.test:10
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 0;
--#
-- source: t/histogram_equi_height.test:11
EXPLAIN SELECT * FROM tbl_int WHERE 0 < col1;
--#
-- source: t/histogram_equi_height.test:14
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 8;
--#
-- source: t/histogram_equi_height.test:15
EXPLAIN SELECT * FROM tbl_int WHERE 8 < col1;
--#
-- source: t/histogram_equi_height.test:18
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 10;
--#
-- source: t/histogram_equi_height.test:19
EXPLAIN SELECT * FROM tbl_int WHERE 10 > col1;
--#
-- source: t/histogram_equi_height.test:22
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 6;
--#
-- source: t/histogram_equi_height.test:23
EXPLAIN SELECT * FROM tbl_int WHERE 6 <= col1;
--#
-- source: t/histogram_equi_height.test:26
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= -100;
--#
-- source: t/histogram_equi_height.test:27
EXPLAIN SELECT * FROM tbl_int WHERE -100 <= col1;
--#
-- source: t/histogram_equi_height.test:30
EXPLAIN SELECT * FROM tbl_int WHERE col1 != 8;
--#
-- source: t/histogram_equi_height.test:31
EXPLAIN SELECT * FROM tbl_int WHERE 8 != col1;
--#
-- source: t/histogram_equi_height.test:32
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 8;
--#
-- source: t/histogram_equi_height.test:33
EXPLAIN SELECT * FROM tbl_int WHERE 8 <> col1;
--#
-- source: t/histogram_equi_height.test:37
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 100;
--#
-- source: t/histogram_equi_height.test:38
EXPLAIN SELECT * FROM tbl_int WHERE 100 = col1;
--#
-- source: t/histogram_equi_height.test:41
EXPLAIN SELECT * FROM tbl_int WHERE col1 IS NULL;
--#
-- source: t/histogram_equi_height.test:44
EXPLAIN SELECT * FROM tbl_int WHERE col1 IS NOT NULL;
--#
-- source: t/histogram_equi_height.test:47
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 1 AND 3;
--#
-- source: t/histogram_equi_height.test:50
EXPLAIN SELECT * FROM tbl_int WHERE col1 NOT BETWEEN 1 AND 3;
--#
-- source: t/histogram_equi_height.test:53
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (1, 3, 4, 5, 6, 7);
--#
-- source: t/histogram_equi_height.test:56
EXPLAIN SELECT * FROM tbl_int WHERE col1 NOT IN (1, 3, 4, 5, 6, 7);
--#
-- source: t/histogram_equi_height.test:58
DROP TABLE tbl_int;
--#
-- source: t/histogram_equi_height.test:63
CREATE TABLE tbl_varchar (col1 VARCHAR(255));
--#
-- source: t/histogram_equi_height.test:68
ANALYZE TABLE tbl_varchar UPDATE HISTOGRAM ON col1 WITH 2 BUCKETS;
--#
-- source: t/histogram_equi_height.test:69
ANALYZE TABLE tbl_varchar;
--#
-- source: t/histogram_equi_height.test:72
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 > "b";
--#
-- source: t/histogram_equi_height.test:73
EXPLAIN SELECT * FROM tbl_varchar WHERE "b" < col1;
--#
-- source: t/histogram_equi_height.test:76
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 > "lp";
--#
-- source: t/histogram_equi_height.test:77
EXPLAIN SELECT * FROM tbl_varchar WHERE "lp" < col1;
--#
-- source: t/histogram_equi_height.test:80
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 < "sierra";
--#
-- source: t/histogram_equi_height.test:81
EXPLAIN SELECT * FROM tbl_varchar WHERE "sierra" > col1;
--#
-- source: t/histogram_equi_height.test:84
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 >= "abcd";
--#
-- source: t/histogram_equi_height.test:85
EXPLAIN SELECT * FROM tbl_varchar WHERE "abcd" <= col1;
--#
-- source: t/histogram_equi_height.test:88
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 >= "";
--#
-- source: t/histogram_equi_height.test:89
EXPLAIN SELECT * FROM tbl_varchar WHERE "" <= col1;
--#
-- source: t/histogram_equi_height.test:92
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 != "lorem ipsum";
--#
-- source: t/histogram_equi_height.test:93
EXPLAIN SELECT * FROM tbl_varchar WHERE "lorem ipsum" != col1;
--#
-- source: t/histogram_equi_height.test:94
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 <> "lorem ipsum";
--#
-- source: t/histogram_equi_height.test:95
EXPLAIN SELECT * FROM tbl_varchar WHERE "lorem ipsum" <> col1;
--#
-- source: t/histogram_equi_height.test:99
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 = "sierra";
--#
-- source: t/histogram_equi_height.test:100
EXPLAIN SELECT * FROM tbl_varchar WHERE "sierra" = col1;
--#
-- source: t/histogram_equi_height.test:103
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 IS NULL;
--#
-- source: t/histogram_equi_height.test:106
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 IS NOT NULL;
--#
-- source: t/histogram_equi_height.test:109
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 BETWEEN "a" AND "b";
--#
-- source: t/histogram_equi_height.test:112
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 NOT BETWEEN "a" AND "b";
--#
-- source: t/histogram_equi_height.test:120
DROP TABLE tbl_varchar;
--#
-- source: t/histogram_equi_height.test:123
INSERT INTO tbl_varchar VALUES

  ("abcdefghijklmnopqrstuvwxyzabcdefghijklmnop"),
  ("abcdefghijklmnopqrstuvwxyzabcdefghijklmnoq"),
  ("abcdefghijklmnopqrstuvwxyzabcdefghijklmnor"),
  ("abcdefghijklmnopqrstuvwxyzabcdefghijklmnos"),
  ("abcdefghijklmnopqrstuvwxyzabcdefghijklmnopp"),
  ("abcdefghijklmnopqrstuvwxyzabcdefghijklmnopq"),
  ("abcdefghijklmnopqrstuvwxyzabcdefghijklmnoss"),
  ("abcdefghijklmnopqrstuvwxyzabcdefghijklmnost");
--#
-- source: t/histogram_equi_height.test:137
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 < "abcdefghijklmnopqrstuvwxyzabcdefghijklmnos";
--#
-- source: t/histogram_equi_height.test:140
EXPLAIN SELECT * FROM tbl_varchar WHERE col1 < "abcdefghijklmnopqrstuvwxyzabcdefghijklmnopr";
--#
-- source: t/histogram_equi_height.test:147
CREATE TABLE tbl_double (col1 DOUBLE);
--#
-- source: t/histogram_equi_height.test:148
INSERT INTO tbl_double VALUES (-1.1), (0.0), (1.1), (2.2), (3.3), (4.4), (5.5), (6.6), (NULL), (NULL);
--#
-- source: t/histogram_equi_height.test:149
ANALYZE TABLE tbl_double UPDATE HISTOGRAM ON col1 WITH 2 BUCKETS;
--#
-- source: t/histogram_equi_height.test:150
ANALYZE TABLE tbl_double;
--#
-- source: t/histogram_equi_height.test:153
EXPLAIN SELECT * FROM tbl_double WHERE col1 > 0.0e0;
--#
-- source: t/histogram_equi_height.test:154
EXPLAIN SELECT * FROM tbl_double WHERE 0.0e0 < col1;
--#
-- source: t/histogram_equi_height.test:157
EXPLAIN SELECT * FROM tbl_double WHERE col1 > 6.6e0;
--#
-- source: t/histogram_equi_height.test:158
EXPLAIN SELECT * FROM tbl_double WHERE 6.6e0 < col1;
--#
-- source: t/histogram_equi_height.test:161
EXPLAIN SELECT * FROM tbl_double WHERE col1 < 100.0;
--#
-- source: t/histogram_equi_height.test:162
EXPLAIN SELECT * FROM tbl_double WHERE 100.0 > col1;
--#
-- source: t/histogram_equi_height.test:165
EXPLAIN SELECT * FROM tbl_double WHERE col1 >= 3.3e0;
--#
-- source: t/histogram_equi_height.test:166
EXPLAIN SELECT * FROM tbl_double WHERE 3.3e0 <= col1;
--#
-- source: t/histogram_equi_height.test:169
EXPLAIN SELECT * FROM tbl_double WHERE col1 >= -2.0e0;
--#
-- source: t/histogram_equi_height.test:170
EXPLAIN SELECT * FROM tbl_double WHERE -2.0e0 <= col1;
--#
-- source: t/histogram_equi_height.test:173
EXPLAIN SELECT * FROM tbl_double WHERE col1 != 0.0e0;
--#
-- source: t/histogram_equi_height.test:174
EXPLAIN SELECT * FROM tbl_double WHERE 0.0e0 != col1;
--#
-- source: t/histogram_equi_height.test:175
EXPLAIN SELECT * FROM tbl_double WHERE col1 <> 0.0e0;
--#
-- source: t/histogram_equi_height.test:176
EXPLAIN SELECT * FROM tbl_double WHERE 0.0e0 <> col1;
--#
-- source: t/histogram_equi_height.test:180
EXPLAIN SELECT * FROM tbl_double WHERE col1 = 100.0;
--#
-- source: t/histogram_equi_height.test:181
EXPLAIN SELECT * FROM tbl_double WHERE 100.0 = col1;
--#
-- source: t/histogram_equi_height.test:184
EXPLAIN SELECT * FROM tbl_double WHERE col1 IS NULL;
--#
-- source: t/histogram_equi_height.test:187
EXPLAIN SELECT * FROM tbl_double WHERE col1 IS NOT NULL;
--#
-- source: t/histogram_equi_height.test:190
EXPLAIN SELECT * FROM tbl_double WHERE col1 BETWEEN 1.1e0 AND 3.3e0;
--#
-- source: t/histogram_equi_height.test:193
EXPLAIN SELECT * FROM tbl_double WHERE col1 NOT BETWEEN 1.1e0 AND 3.3e0;
--#
-- source: t/histogram_equi_height.test:196
EXPLAIN SELECT * FROM tbl_double WHERE col1 IN (-1.1e0, 0.0e0, 1.1e0, 2.2e0);
--#
-- source: t/histogram_equi_height.test:199
EXPLAIN SELECT * FROM tbl_double WHERE col1 NOT IN (-1.1e0, 0.0e0, 1.1e0, 2.2e0);
--#
-- source: t/histogram_equi_height.test:201
DROP TABLE tbl_double;
--#
-- source: t/histogram_equi_height.test:207
CREATE TABLE tbl_time (col1 TIME);
--#
-- source: t/histogram_equi_height.test:208
INSERT INTO tbl_time VALUES
  ("-01:00:00"), ("00:00:00"), ("00:00:01"), ("00:01:00"), ("01:00:00"),
  ("01:01:00"), ("02:00:00"), ("03:00:00"), (NULL), (NULL);
--#
-- source: t/histogram_equi_height.test:211
ANALYZE TABLE tbl_time UPDATE HISTOGRAM ON col1 WITH 2 BUCKETS;
--#
-- source: t/histogram_equi_height.test:212
ANALYZE TABLE tbl_time;
--#
-- source: t/histogram_equi_height.test:215
EXPLAIN SELECT * FROM tbl_time WHERE col1 > "00:00:00";
--#
-- source: t/histogram_equi_height.test:216
EXPLAIN SELECT * FROM tbl_time WHERE "00:00:00" < col1;
--#
-- source: t/histogram_equi_height.test:219
EXPLAIN SELECT * FROM tbl_time WHERE col1 > "03:00:00";
--#
-- source: t/histogram_equi_height.test:220
EXPLAIN SELECT * FROM tbl_time WHERE "03:00:00" < col1;
--#
-- source: t/histogram_equi_height.test:223
EXPLAIN SELECT * FROM tbl_time WHERE col1 < "10:00:00";
--#
-- source: t/histogram_equi_height.test:224
EXPLAIN SELECT * FROM tbl_time WHERE "10:00:00" > col1;
--#
-- source: t/histogram_equi_height.test:227
EXPLAIN SELECT * FROM tbl_time WHERE col1 >= "00:00:01";
--#
-- source: t/histogram_equi_height.test:228
EXPLAIN SELECT * FROM tbl_time WHERE "00:00:01" <= col1;
--#
-- source: t/histogram_equi_height.test:231
EXPLAIN SELECT * FROM tbl_time WHERE col1 >= "-01:00:00";
--#
-- source: t/histogram_equi_height.test:232
EXPLAIN SELECT * FROM tbl_time WHERE "-01:00:00" <= col1;
--#
-- source: t/histogram_equi_height.test:235
EXPLAIN SELECT * FROM tbl_time WHERE col1 != "01:01:00";
--#
-- source: t/histogram_equi_height.test:236
EXPLAIN SELECT * FROM tbl_time WHERE "01:01:00" != col1;
--#
-- source: t/histogram_equi_height.test:237
EXPLAIN SELECT * FROM tbl_time WHERE col1 <> "01:01:00";
--#
-- source: t/histogram_equi_height.test:238
EXPLAIN SELECT * FROM tbl_time WHERE "01:01:00" <> col1;
--#
-- source: t/histogram_equi_height.test:242
EXPLAIN SELECT * FROM tbl_time WHERE col1 = "10:00:00";
--#
-- source: t/histogram_equi_height.test:243
EXPLAIN SELECT * FROM tbl_time WHERE "10:00:00" = col1;
--#
-- source: t/histogram_equi_height.test:246
EXPLAIN SELECT * FROM tbl_time WHERE col1 IS NULL;
--#
-- source: t/histogram_equi_height.test:249
EXPLAIN SELECT * FROM tbl_time WHERE col1 IS NOT NULL;
--#
-- source: t/histogram_equi_height.test:254
EXPLAIN SELECT * FROM tbl_time WHERE col1 BETWEEN "00:00:01" AND "02:00:00";
--#
-- source: t/histogram_equi_height.test:259
EXPLAIN SELECT * FROM tbl_time WHERE col1 NOT BETWEEN "00:00:01" AND "02:00:00";
--#
-- source: t/histogram_equi_height.test:262
EXPLAIN SELECT * FROM tbl_time WHERE col1 IN ("-01:00:00", "00:00:00", "03:00:00");
--#
-- source: t/histogram_equi_height.test:265
EXPLAIN SELECT * FROM tbl_time WHERE col1 NOT IN ("-01:00:00", "00:00:00", "03:00:00");
--#
-- source: t/histogram_equi_height.test:267
DROP TABLE tbl_time;
--#
-- source: t/histogram_equi_height.test:269
CREATE TABLE tbl_time (col1 TIME(6));
--#
-- source: t/histogram_equi_height.test:270
INSERT INTO tbl_time VALUES
  ("00:00:00.000000"), ("00:00:00.000001"), ("00:00:00.000002"),
  ("00:00:00.000003"), ("00:00:00.000004"), ("00:00:00.000005");
--#
-- source: t/histogram_equi_height.test:276
EXPLAIN SELECT * FROM tbl_time WHERE col1 < "00:00:00.000004";
--#
-- source: t/histogram_equi_height.test:283
CREATE TABLE tbl_date (col1 DATE);
--#
-- source: t/histogram_equi_height.test:284
INSERT INTO tbl_date VALUES
  ("1000-01-01"), ("9999-12-30"), ("2017-01-01"), ("2017-01-02"), ("2017-02-01"),
  ("2018-01-01"), ("2019-01-01"), ("3019-01-01"), (NULL), (NULL);
--#
-- source: t/histogram_equi_height.test:287
ANALYZE TABLE tbl_date UPDATE HISTOGRAM ON col1 WITH 2 BUCKETS;
--#
-- source: t/histogram_equi_height.test:288
ANALYZE TABLE tbl_date;
--#
-- source: t/histogram_equi_height.test:291
EXPLAIN SELECT * FROM tbl_date WHERE col1 > "2017-01-02";
--#
-- source: t/histogram_equi_height.test:292
EXPLAIN SELECT * FROM tbl_date WHERE "2017-01-02" < col1;
--#
-- source: t/histogram_equi_height.test:295
EXPLAIN SELECT * FROM tbl_date WHERE col1 > "9999-12-31";
--#
-- source: t/histogram_equi_height.test:296
EXPLAIN SELECT * FROM tbl_date WHERE "9999-12-31" < col1;
--#
-- source: t/histogram_equi_height.test:299
EXPLAIN SELECT * FROM tbl_date WHERE col1 < "9999-12-31";
--#
-- source: t/histogram_equi_height.test:300
EXPLAIN SELECT * FROM tbl_date WHERE "9999-12-31" > col1;
--#
-- source: t/histogram_equi_height.test:303
EXPLAIN SELECT * FROM tbl_date WHERE col1 >= "2018-01-01";
--#
-- source: t/histogram_equi_height.test:304
EXPLAIN SELECT * FROM tbl_date WHERE "2018-01-01" <= col1;
--#
-- source: t/histogram_equi_height.test:307
EXPLAIN SELECT * FROM tbl_date WHERE col1 >= "1000-01-01";
--#
-- source: t/histogram_equi_height.test:308
EXPLAIN SELECT * FROM tbl_date WHERE "1000-01-01" <= col1;
--#
-- source: t/histogram_equi_height.test:311
EXPLAIN SELECT * FROM tbl_date WHERE col1 != "2017-01-02";
--#
-- source: t/histogram_equi_height.test:312
EXPLAIN SELECT * FROM tbl_date WHERE "2017-01-02" != col1;
--#
-- source: t/histogram_equi_height.test:313
EXPLAIN SELECT * FROM tbl_date WHERE col1 <> "2017-01-02";
--#
-- source: t/histogram_equi_height.test:314
EXPLAIN SELECT * FROM tbl_date WHERE "2017-01-02" <> col1;
--#
-- source: t/histogram_equi_height.test:318
EXPLAIN SELECT * FROM tbl_date WHERE col1 = "9999-12-31";
--#
-- source: t/histogram_equi_height.test:319
EXPLAIN SELECT * FROM tbl_date WHERE "9999-12-31" = col1;
--#
-- source: t/histogram_equi_height.test:322
EXPLAIN SELECT * FROM tbl_date WHERE col1 IS NULL;
--#
-- source: t/histogram_equi_height.test:325
EXPLAIN SELECT * FROM tbl_date WHERE col1 IS NOT NULL;
--#
-- source: t/histogram_equi_height.test:330
EXPLAIN SELECT * FROM tbl_date WHERE col1 BETWEEN "2017-01-01" AND "3019-01-01";
--#
-- source: t/histogram_equi_height.test:335
EXPLAIN SELECT * FROM tbl_date WHERE col1 NOT BETWEEN "2017-01-01" AND "3019-01-01";
--#
-- source: t/histogram_equi_height.test:338
EXPLAIN SELECT * FROM tbl_date WHERE col1 IN ("1000-01-01", "2017-01-02", "2018-01-01");
--#
-- source: t/histogram_equi_height.test:341
EXPLAIN SELECT * FROM tbl_date WHERE col1 NOT IN ("1000-01-01", "2017-01-02", "2018-01-01");
--#
-- source: t/histogram_equi_height.test:343
DROP TABLE tbl_date;
--#
-- source: t/histogram_equi_height.test:349
CREATE TABLE tbl_datetime (col1 DATETIME(6));
--#
-- source: t/histogram_equi_height.test:350
INSERT INTO tbl_datetime VALUES
  ("1000-01-01 00:00:00"), ("9999-12-31 23:59:59.999998"),
  ("2017-01-01 00:00:00"), ("2017-01-01 00:00:00.000001"),
  ("2017-02-01 00:00:00"), ("2018-01-01 00:00:00.999999"),
  ("2018-01-01 00:00:01"), ("3019-01-01 10:10:10.101010"), (NULL), (NULL);
--#
-- source: t/histogram_equi_height.test:355
ANALYZE TABLE tbl_datetime UPDATE HISTOGRAM ON col1 WITH 2 BUCKETS;
--#
-- source: t/histogram_equi_height.test:356
ANALYZE TABLE tbl_datetime;
--#
-- source: t/histogram_equi_height.test:359
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 > "2018-01-01 00:00:00";
--#
-- source: t/histogram_equi_height.test:360
EXPLAIN SELECT * FROM tbl_datetime WHERE "2018-01-01 00:00:00" < col1;
--#
-- source: t/histogram_equi_height.test:363
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 > "9999-12-31 23:59:59.999999";
--#
-- source: t/histogram_equi_height.test:364
EXPLAIN SELECT * FROM tbl_datetime WHERE "9999-12-31 23:59:59.999999" < col1;
--#
-- source: t/histogram_equi_height.test:367
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 < "9999-12-31 23:59:59.999999";
--#
-- source: t/histogram_equi_height.test:368
EXPLAIN SELECT * FROM tbl_datetime WHERE "9999-12-31 23:59:59.999999" > col1;
--#
-- source: t/histogram_equi_height.test:371
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 >= "2018-01-01 00:00:00.999999";
--#
-- source: t/histogram_equi_height.test:372
EXPLAIN SELECT * FROM tbl_datetime WHERE "2018-01-01 00:00:00.999999" <= col1;
--#
-- source: t/histogram_equi_height.test:375
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 >= "1000-01-01 00:00:00.000000";
--#
-- source: t/histogram_equi_height.test:376
EXPLAIN SELECT * FROM tbl_datetime WHERE "1000-01-01 00:00:00.000000" <= col1;
--#
-- source: t/histogram_equi_height.test:379
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 != "3019-01-01 10:10:10.101010";
--#
-- source: t/histogram_equi_height.test:380
EXPLAIN SELECT * FROM tbl_datetime WHERE "3019-01-01 10:10:10.101010" != col1;
--#
-- source: t/histogram_equi_height.test:381
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 <> "3019-01-01 10:10:10.101010";
--#
-- source: t/histogram_equi_height.test:382
EXPLAIN SELECT * FROM tbl_datetime WHERE "3019-01-01 10:10:10.101010" <> col1;
--#
-- source: t/histogram_equi_height.test:386
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 = "9999-12-31 23:59:59.999999";
--#
-- source: t/histogram_equi_height.test:387
EXPLAIN SELECT * FROM tbl_datetime WHERE "9999-12-31 23:59:59.999999" = col1;
--#
-- source: t/histogram_equi_height.test:390
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 IS NULL;
--#
-- source: t/histogram_equi_height.test:393
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 IS NOT NULL;
--#
-- source: t/histogram_equi_height.test:398
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 BETWEEN "2017-01-01 00:00:00.000001" AND "3019-01-01 10:10:10.101010";
--#
-- source: t/histogram_equi_height.test:403
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 NOT BETWEEN "2017-01-01 00:00:00.000001" AND "3019-01-01 10:10:10.101010";
--#
-- source: t/histogram_equi_height.test:406
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 IN ("1000-01-01 00:00:00.000000", "2018-01-01 00:00:00.999999", "9999-12-31 23:59:59.999998");
--#
-- source: t/histogram_equi_height.test:409
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 NOT IN ("1000-01-01 00:00:00.000000", "2018-01-01 00:00:00.999999", "9999-12-31 23:59:59.999998");
--#
-- source: t/histogram_equi_height.test:411
DROP TABLE tbl_datetime;
--#
-- source: t/histogram_equi_height.test:417
CREATE TABLE tbl_decimal (col1 DECIMAL(65, 30));
--#
-- source: t/histogram_equi_height.test:418
INSERT INTO tbl_decimal VALUES
  (00000000000000000000000000000000000.000000000000000000000000000000),
  (99999999999999999999999999999999999.999999999999999999999999999998),
  (-99999999999999999999999999999999999.999999999999999999999999999999),
  (1), (2), (3), (4), (-1), (NULL), (NULL);
--#
-- source: t/histogram_equi_height.test:423
ANALYZE TABLE tbl_decimal UPDATE HISTOGRAM ON col1 WITH 2 BUCKETS;
--#
-- source: t/histogram_equi_height.test:424
ANALYZE TABLE tbl_decimal;
--#
-- source: t/histogram_equi_height.test:427
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 > 1;
--#
-- source: t/histogram_equi_height.test:428
EXPLAIN SELECT * FROM tbl_decimal WHERE 1 < col1;
--#
-- source: t/histogram_equi_height.test:431
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 > 100000000000000000000000000000000000;
--#
-- source: t/histogram_equi_height.test:432
EXPLAIN SELECT * FROM tbl_decimal WHERE 100000000000000000000000000000000000 < col1;
--#
-- source: t/histogram_equi_height.test:435
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 < 99999999999999999999999999999999999.999999999999999999999999999999;
--#
-- source: t/histogram_equi_height.test:436
EXPLAIN SELECT * FROM tbl_decimal WHERE 99999999999999999999999999999999999.999999999999999999999999999999 > col1;
--#
-- source: t/histogram_equi_height.test:439
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 >= 4;
--#
-- source: t/histogram_equi_height.test:440
EXPLAIN SELECT * FROM tbl_decimal WHERE 4 <= col1;
--#
-- source: t/histogram_equi_height.test:443
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 >= -1;
--#
-- source: t/histogram_equi_height.test:444
EXPLAIN SELECT * FROM tbl_decimal WHERE -1 <= col1;
--#
-- source: t/histogram_equi_height.test:447
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 != 2.0;
--#
-- source: t/histogram_equi_height.test:448
EXPLAIN SELECT * FROM tbl_decimal WHERE 2.0 != col1;
--#
-- source: t/histogram_equi_height.test:449
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 <> 2.0;
--#
-- source: t/histogram_equi_height.test:450
EXPLAIN SELECT * FROM tbl_decimal WHERE 2.0 <> col1;
--#
-- source: t/histogram_equi_height.test:454
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 = "99999999999999999999999999999999999.999999999999999999999999999999";
--#
-- source: t/histogram_equi_height.test:455
EXPLAIN SELECT * FROM tbl_decimal WHERE "99999999999999999999999999999999999.999999999999999999999999999999" = col1;
--#
-- source: t/histogram_equi_height.test:458
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 IS NULL;
--#
-- source: t/histogram_equi_height.test:461
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 IS NOT NULL;
--#
-- source: t/histogram_equi_height.test:466
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 BETWEEN -1.0 AND 4.0;
--#
-- source: t/histogram_equi_height.test:471
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 NOT BETWEEN -1.0 AND 4.0;
--#
-- source: t/histogram_equi_height.test:474
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 IN
  (-99999999999999999999999999999999999.999999999999999999999999999999, 1.0, 2.0);
--#
-- source: t/histogram_equi_height.test:478
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 NOT IN
  (-99999999999999999999999999999999999.999999999999999999999999999999, 1.0, 2.0);
--#
-- source: t/histogram_equi_height.test:481
DROP TABLE tbl_decimal;
--#
-- source: t/histogram_equi_height.test:488
CREATE TABLE tbl_enum (col1 ENUM('red', 'black', 'blue', 'green'));
--#
-- source: t/histogram_equi_height.test:489
INSERT INTO tbl_enum VALUES ('red'), ('red'), ('black'), ('blue'), ('green'),
                            ('green'), (NULL), (NULL), (NULL);
--#
-- source: t/histogram_equi_height.test:491
ANALYZE TABLE tbl_enum UPDATE HISTOGRAM ON col1 WITH 2 BUCKETS;
--#
-- source: t/histogram_equi_height.test:492
ANALYZE TABLE tbl_enum;
--#
-- source: t/histogram_equi_height.test:495
EXPLAIN SELECT * FROM tbl_enum WHERE col1 = 'red';
--#
-- source: t/histogram_equi_height.test:496
EXPLAIN SELECT * FROM tbl_enum WHERE 'red' = col1;
--#
-- source: t/histogram_equi_height.test:499
EXPLAIN SELECT * FROM tbl_enum WHERE col1 != 'black';
--#
-- source: t/histogram_equi_height.test:500
EXPLAIN SELECT * FROM tbl_enum WHERE 'black' != col1;
--#
-- source: t/histogram_equi_height.test:501
EXPLAIN SELECT * FROM tbl_enum WHERE col1 <> 'black';
--#
-- source: t/histogram_equi_height.test:502
EXPLAIN SELECT * FROM tbl_enum WHERE 'black' <> col1;
--#
-- source: t/histogram_equi_height.test:505
EXPLAIN SELECT * FROM tbl_enum WHERE col1 != '';
--#
-- source: t/histogram_equi_height.test:506
EXPLAIN SELECT * FROM tbl_enum WHERE col1 != 0;
--#
-- source: t/histogram_equi_height.test:507
EXPLAIN SELECT * FROM tbl_enum WHERE col1 <> '';
--#
-- source: t/histogram_equi_height.test:508
EXPLAIN SELECT * FROM tbl_enum WHERE col1 <> 0;
--#
-- source: t/histogram_equi_height.test:511
EXPLAIN SELECT * FROM tbl_enum WHERE col1 IN ('black', 'blue', 'green');
--#
-- source: t/histogram_equi_height.test:514
EXPLAIN SELECT * FROM tbl_enum WHERE col1 NOT IN ('green', 'blue');
--#
-- source: t/histogram_equi_height.test:517
EXPLAIN SELECT * FROM tbl_enum WHERE col1 IS NULL;
--#
-- source: t/histogram_equi_height.test:520
EXPLAIN SELECT * FROM tbl_enum WHERE col1 IS NOT NULL;
--#
-- source: t/histogram_equi_height.test:527
EXPLAIN SELECT * FROM tbl_enum WHERE col1 = 1;
--#
-- source: t/histogram_equi_height.test:528
EXPLAIN SELECT * FROM tbl_enum WHERE 1 = col1;
--#
-- source: t/histogram_equi_height.test:531
EXPLAIN SELECT * FROM tbl_enum WHERE col1 != 2;
--#
-- source: t/histogram_equi_height.test:532
EXPLAIN SELECT * FROM tbl_enum WHERE 2 != col1;
--#
-- source: t/histogram_equi_height.test:533
EXPLAIN SELECT * FROM tbl_enum WHERE col1 <> 2;
--#
-- source: t/histogram_equi_height.test:534
EXPLAIN SELECT * FROM tbl_enum WHERE 2 <> col1;
--#
-- source: t/histogram_equi_height.test:538
EXPLAIN SELECT * FROM tbl_enum WHERE col1 = 100;
--#
-- source: t/histogram_equi_height.test:539
EXPLAIN SELECT * FROM tbl_enum WHERE 100 = col1;
--#
-- source: t/histogram_equi_height.test:542
EXPLAIN SELECT * FROM tbl_enum WHERE col1 IN (2, 3, 4);
--#
-- source: t/histogram_equi_height.test:545
EXPLAIN SELECT * FROM tbl_enum WHERE col1 NOT IN (4, 3);
--#
-- source: t/histogram_equi_height.test:547
DROP TABLE tbl_enum;
--#
-- source: t/histogram_equi_height.test:555
CREATE TABLE tbl_set (col1 SET('red', 'black', 'blue', 'green'));
--#
-- source: t/histogram_equi_height.test:556
INSERT INTO tbl_set VALUES ('red'), ('red,black'), ('black,green,blue'),
                           ('black,green,blue'), ('black,green,blue'),
                           ('green'), ('green,red'), ('red,green'), (NULL),
                           (NULL), (NULL);
--#
-- source: t/histogram_equi_height.test:560
ANALYZE TABLE tbl_set UPDATE HISTOGRAM ON col1 WITH 2 BUCKETS;
--#
-- source: t/histogram_equi_height.test:561
ANALYZE TABLE tbl_set;
--#
-- source: t/histogram_equi_height.test:564
EXPLAIN SELECT * FROM tbl_set WHERE col1 = 'red,green';
--#
-- source: t/histogram_equi_height.test:565
EXPLAIN SELECT * FROM tbl_set WHERE 'red,green' = col1;
--#
-- source: t/histogram_equi_height.test:568
EXPLAIN SELECT * FROM tbl_set WHERE col1 != 'red';
--#
-- source: t/histogram_equi_height.test:569
EXPLAIN SELECT * FROM tbl_set WHERE 'red' != col1;
--#
-- source: t/histogram_equi_height.test:570
EXPLAIN SELECT * FROM tbl_set WHERE col1 <> 'red';
--#
-- source: t/histogram_equi_height.test:571
EXPLAIN SELECT * FROM tbl_set WHERE 'red' <> col1;
--#
-- source: t/histogram_equi_height.test:574
EXPLAIN SELECT * FROM tbl_set WHERE col1 != '';
--#
-- source: t/histogram_equi_height.test:575
EXPLAIN SELECT * FROM tbl_set WHERE col1 != 0;
--#
-- source: t/histogram_equi_height.test:576
EXPLAIN SELECT * FROM tbl_set WHERE col1 <> '';
--#
-- source: t/histogram_equi_height.test:577
EXPLAIN SELECT * FROM tbl_set WHERE col1 <> 0;
--#
-- source: t/histogram_equi_height.test:580
EXPLAIN SELECT * FROM tbl_set WHERE col1 IN ('green', 'black,blue,green');
--#
-- source: t/histogram_equi_height.test:583
EXPLAIN SELECT * FROM tbl_set WHERE col1 NOT IN ('green', 'black,blue,green');
--#
-- source: t/histogram_equi_height.test:586
EXPLAIN SELECT * FROM tbl_set WHERE col1 IS NULL;
--#
-- source: t/histogram_equi_height.test:589
EXPLAIN SELECT * FROM tbl_set WHERE col1 IS NOT NULL;
--#
-- source: t/histogram_equi_height.test:596
EXPLAIN SELECT * FROM tbl_set WHERE col1 = 9;
--#
-- source: t/histogram_equi_height.test:597
EXPLAIN SELECT * FROM tbl_set WHERE 9 = col1;
--#
-- source: t/histogram_equi_height.test:600
EXPLAIN SELECT * FROM tbl_set WHERE col1 != 1;
--#
-- source: t/histogram_equi_height.test:601
EXPLAIN SELECT * FROM tbl_set WHERE 1 != col1;
--#
-- source: t/histogram_equi_height.test:602
EXPLAIN SELECT * FROM tbl_set WHERE col1 <> 1;
--#
-- source: t/histogram_equi_height.test:603
EXPLAIN SELECT * FROM tbl_set WHERE 1 <> col1;
--#
-- source: t/histogram_equi_height.test:613
EXPLAIN SELECT * FROM tbl_set WHERE col1 = 100;
--#
-- source: t/histogram_equi_height.test:614
EXPLAIN SELECT * FROM tbl_set WHERE 100 = col1;
--#
-- source: t/histogram_equi_height.test:617
EXPLAIN SELECT * FROM tbl_set WHERE col1 IN (8, 14);
--#
-- source: t/histogram_equi_height.test:620
EXPLAIN SELECT * FROM tbl_set WHERE col1 NOT IN (8, 14);
--#
-- source: t/histogram_equi_height.test:622
DROP TABLE tbl_set;
--#
-- source: t/histogram_equi_height.test:628
CREATE TABLE t1 (col1 VARCHAR(255));
--#
-- source: t/histogram_equi_height.test:629
INSERT INTO t1 VALUES ("a"), ("a"), ("a"), ("a"), ("a"), ("a"), ("a"), ("b"),
                      ("c"), ("d");
--#
-- source: t/histogram_equi_height.test:631
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1 WITH 2 BUCKETS;
--#
-- source: t/histogram_equi_height.test:633
EXPLAIN SELECT * FROM t1 WHERE col1 < "a";
--#
-- source: t/histogram_equi_height.test:636
CREATE TABLE t1 (col1 DECIMAL);
--#
-- source: t/histogram_equi_height.test:637
INSERT INTO t1 VALUES (1.0), (1.0), (1.0), (1.0), (1.0), (1.0), (1.0), (2.0),
                      (3.0), (4.0);
--#
-- source: t/histogram_equi_height.test:641
EXPLAIN SELECT * FROM t1 WHERE col1 < 0.0;
--#
-- source: t/histogram_equi_height.test:642
EXPLAIN SELECT * FROM t1 WHERE col1 < 1.0;
--#
-- source: t/histogram_equi_height.test:645
CREATE TABLE t1 (col1 BIGINT UNSIGNED);
--#
-- source: t/histogram_equi_height.test:646
INSERT INTO t1 VALUES (100), (100), (100), (100), (100), (100), (100), (200),
                      (300), (400);
--#
-- source: t/histogram_equi_height.test:650
EXPLAIN SELECT * FROM t1 WHERE col1 <= 100;
--#
-- source: t/histogram_equi_height.test:651
EXPLAIN SELECT * FROM t1 WHERE col1 <= 150;
--#
-- source: t/histogram_equi_height.test:652
EXPLAIN SELECT * FROM t1 WHERE 150 >= col1;
--#
-- source: t/histogram_equi_height.test:653
EXPLAIN SELECT * FROM t1 WHERE col1 BETWEEN 0 AND RAND();
--#
-- source: t/histogram_equi_height.test:654
EXPLAIN SELECT * FROM t1 WHERE col1 BETWEEN 1 AND NULL;
--#
-- source: t/histogram_equi_height.test:655
EXPLAIN SELECT * FROM t1 WHERE col1 IN (1, RAND());
--#
-- source: t/histogram_equi_height.test:656
EXPLAIN SELECT * FROM t1 WHERE col1 IN (1, NULL);
--#
-- source: t/histogram_equi_height.test:657
EXPLAIN SELECT * FROM t1 WHERE col1 IN (100, 100, 100, 100, 100, 100);
--#
-- source: t/histogram_equi_height.test:658
EXPLAIN SELECT * FROM t1 WHERE col1 NOT IN (1, NULL);
--#
-- source: t/histogram_equi_height.test:659
EXPLAIN SELECT * FROM t1 WHERE col1 NOT IN (100, 100, 100, 100, 100, 100);
--#
-- source: t/histogram_equi_height.test:660
EXPLAIN SELECT * FROM t1 WHERE col1 <= NULL;
--#
-- source: t/histogram_equi_height.test:661
EXPLAIN SELECT * FROM t1 WHERE col1 >= NULL;
--#
-- source: t/histogram_equi_height.test:662
EXPLAIN SELECT * FROM t1 WHERE col1 != NULL;
--#
-- source: t/histogram_equi_height.test:666
CREATE TABLE t1 (col1 TIME);
--#
-- source: t/histogram_equi_height.test:667
INSERT INTO t1 VALUES ("00:00:00"), ("00:00:00"), ("00:00:00"), ("00:00:00"),
                      ("00:00:00"), ("00:00:00"), ("00:00:00"), ("00:01:00"),
                      ("00:02:00"), ("00:03:00");
--#
-- source: t/histogram_equi_height.test:672
EXPLAIN SELECT * FROM t1 WHERE col1 < "00:00:00";
--#
-- source: t/histogram_equi_height.test:673
EXPLAIN SELECT * FROM t1 WHERE col1 NOT BETWEEN "00:00:00" AND "";
--#
-- source: t/histogram_equi_height.test:698
CREATE PROCEDURE insert_repeat(IN value INT, IN num_insertions INT)
BEGIN
  DECLARE i INT DEFAULT 0;
  SET i = 1;
  WHILE i <= num_insertions DO
    INSERT INTO t1 VALUES (value);
    SET i = i + 1;
  END WHILE;
END//

CREATE PROCEDURE insert_range(IN first INT, IN last INT)
BEGIN
  DECLARE i INT DEFAULT 0;
  SET i = first;
  WHILE i <= last DO
    INSERT INTO t1 VALUES (i);
    SET i = i + 1;
  END WHILE;
END//

delimiter ;//

CREATE TABLE t1(x INT);
CALL insert_range(1, 10);
CALL insert_repeat(11, 10);
CALL insert_repeat(12, 20);



ANALYZE TABLE t1 UPDATE HISTOGRAM ON x WITH 10 BUCKETS;



ANALYZE TABLE t1;


EXPLAIN SELECT * FROM t1 WHERE x = 11;
EXPLAIN SELECT * FROM t1 WHERE x = 12;

TRUNCATE TABLE t1;






CALL insert_range(1, 100);
ANALYZE TABLE t1 UPDATE HISTOGRAM ON x WITH 10 BUCKETS;
SELECT JSON_PRETTY(JSON_REMOVE(histogram, '$."last-updated"'))
FROM INFORMATION_SCHEMA.column_statistics
WHERE table_name = 't1' AND column_name = 'x';
TRUNCATE TABLE t1;





CALL insert_range(1, 100);
CALL insert_repeat(101, 100);
CALL insert_repeat(102, 100);
CALL insert_repeat(103, 100);
ANALYZE TABLE t1 UPDATE HISTOGRAM ON x WITH 10 BUCKETS;
SELECT JSON_PRETTY(JSON_REMOVE(histogram, '$."last-updated"'))
FROM INFORMATION_SCHEMA.column_statistics
WHERE table_name = 't1' AND column_name = 'x';
TRUNCATE TABLE t1;





CALL insert_range(1, 100);
CALL insert_repeat(2, 100);
CALL insert_repeat(5, 100);
CALL insert_repeat(10, 100);
ANALYZE TABLE t1 UPDATE HISTOGRAM ON x WITH 10 BUCKETS;
SELECT JSON_PRETTY(JSON_REMOVE(histogram, '$."last-updated"'))
FROM INFORMATION_SCHEMA.column_statistics
WHERE table_name = 't1' AND column_name = 'x';
TRUNCATE TABLE t1;

DROP TABLE t1;
DROP PROCEDURE insert_repeat;
DROP PROCEDURE insert_range;
--#
-- source: t/histogram_singleton.test:7
ANALYZE TABLE tbl_int UPDATE HISTOGRAM ON col1 WITH 10 BUCKETS;
--#
-- source: t/histogram_singleton.test:18
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 0;
--#
-- source: t/histogram_singleton.test:19
EXPLAIN SELECT * FROM tbl_int WHERE 0 > col1;
--#
-- source: t/histogram_singleton.test:41
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 10;
--#
-- source: t/histogram_singleton.test:42
EXPLAIN SELECT * FROM tbl_int WHERE 10 = col1;
--#
-- source: t/histogram_singleton.test:72
ANALYZE TABLE tbl_varchar UPDATE HISTOGRAM ON col1 WITH 10 BUCKETS;
--#
-- source: t/histogram_singleton.test:136
ANALYZE TABLE tbl_double UPDATE HISTOGRAM ON col1 WITH 10 BUCKETS;
--#
-- source: t/histogram_singleton.test:148
EXPLAIN SELECT * FROM tbl_double WHERE col1 < -2.2;
--#
-- source: t/histogram_singleton.test:149
EXPLAIN SELECT * FROM tbl_double WHERE -2.2 > col1;
--#
-- source: t/histogram_singleton.test:152
EXPLAIN SELECT * FROM tbl_double WHERE col1 < 10.0;
--#
-- source: t/histogram_singleton.test:153
EXPLAIN SELECT * FROM tbl_double WHERE 10.0 > col1;
--#
-- source: t/histogram_singleton.test:202
ANALYZE TABLE tbl_time UPDATE HISTOGRAM ON col1 WITH 10 BUCKETS;
--#
-- source: t/histogram_singleton.test:214
EXPLAIN SELECT * FROM tbl_time WHERE col1 < "-02:00:00";
--#
-- source: t/histogram_singleton.test:215
EXPLAIN SELECT * FROM tbl_time WHERE "-02:00:00" > col1;
--#
-- source: t/histogram_singleton.test:265
INSERT INTO tbl_date VALUES
  ("1000-01-02"), ("9999-12-30"), ("2017-01-01"), ("2017-01-02"), ("2017-02-01"),
  ("2018-01-01"), ("2019-01-01"), ("3019-01-01"), (NULL), (NULL);
--#
-- source: t/histogram_singleton.test:268
ANALYZE TABLE tbl_date UPDATE HISTOGRAM ON col1 WITH 10 BUCKETS;
--#
-- source: t/histogram_singleton.test:280
EXPLAIN SELECT * FROM tbl_date WHERE col1 < "1000-01-01";
--#
-- source: t/histogram_singleton.test:281
EXPLAIN SELECT * FROM tbl_date WHERE "1000-01-01" > col1;
--#
-- source: t/histogram_singleton.test:292
EXPLAIN SELECT * FROM tbl_date WHERE col1 >= "1000-01-02";
--#
-- source: t/histogram_singleton.test:293
EXPLAIN SELECT * FROM tbl_date WHERE "1000-01-02" <= col1;
--#
-- source: t/histogram_singleton.test:319
EXPLAIN SELECT * FROM tbl_date WHERE col1 IN ("1000-01-02", "2017-01-02", "2018-01-01");
--#
-- source: t/histogram_singleton.test:322
EXPLAIN SELECT * FROM tbl_date WHERE col1 NOT IN ("1000-01-02", "2017-01-02", "2018-01-01");
--#
-- source: t/histogram_singleton.test:331
INSERT INTO tbl_datetime VALUES
  ("1000-01-01 00:00:01"), ("9999-12-31 23:59:59.999998"),
  ("2017-01-01 00:00:00"), ("2017-01-01 00:00:00.000001"),
  ("2017-02-01 00:00:00"), ("2018-01-01 00:00:00.999999"),
  ("2018-01-01 00:00:01"), ("3019-01-01 10:10:10.101010"), (NULL), (NULL);
--#
-- source: t/histogram_singleton.test:336
ANALYZE TABLE tbl_datetime UPDATE HISTOGRAM ON col1 WITH 10 BUCKETS;
--#
-- source: t/histogram_singleton.test:344
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 > "9999-12-31 23:59:59.999998";
--#
-- source: t/histogram_singleton.test:345
EXPLAIN SELECT * FROM tbl_datetime WHERE "9999-12-31 23:59:59.999998" < col1;
--#
-- source: t/histogram_singleton.test:348
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 < "1000-01-01 00:00:00";
--#
-- source: t/histogram_singleton.test:349
EXPLAIN SELECT * FROM tbl_datetime WHERE "1000-01-01 00:00:00" > col1;
--#
-- source: t/histogram_singleton.test:360
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 >= "1000-01-01 00:00:01.000000";
--#
-- source: t/histogram_singleton.test:361
EXPLAIN SELECT * FROM tbl_datetime WHERE "1000-01-01 00:00:01.000000" <= col1;
--#
-- source: t/histogram_singleton.test:387
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 IN ("1000-01-01 00:00:01.000000", "2018-01-01 00:00:00.999999", "9999-12-31 23:59:59.999998");
--#
-- source: t/histogram_singleton.test:390
EXPLAIN SELECT * FROM tbl_datetime WHERE col1 NOT IN ("1000-01-01 00:00:01.000000", "2018-01-01 00:00:00.999999", "9999-12-31 23:59:59.999998");
--#
-- source: t/histogram_singleton.test:399
INSERT INTO tbl_decimal VALUES
  (00000000000000000000000000000000000.000000000000000000000000000000),
  (99999999999999999999999999999999999.999999999999999999999999999998),
  (-99999999999999999999999999999999999.999999999999999999999999999998),
  (1), (2), (3), (4), (-1), (NULL), (NULL);
--#
-- source: t/histogram_singleton.test:404
ANALYZE TABLE tbl_decimal UPDATE HISTOGRAM ON col1 WITH 10 BUCKETS;
--#
-- source: t/histogram_singleton.test:416
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 < -99999999999999999999999999999999999.999999999999999999999999999999;
--#
-- source: t/histogram_singleton.test:417
EXPLAIN SELECT * FROM tbl_decimal WHERE -99999999999999999999999999999999999.999999999999999999999999999999 > col1;
--#
-- source: t/histogram_singleton.test:455
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 IN
  (-99999999999999999999999999999999999.999999999999999999999999999998, 1.0, 2.0);
--#
-- source: t/histogram_singleton.test:459
EXPLAIN SELECT * FROM tbl_decimal WHERE col1 NOT IN
  (-99999999999999999999999999999999999.999999999999999999999999999998, 1.0, 2.0);
--#
-- source: t/histogram_singleton.test:472
ANALYZE TABLE tbl_enum UPDATE HISTOGRAM ON col1 WITH 10 BUCKETS;
--#
-- source: t/histogram_singleton.test:541
ANALYZE TABLE tbl_set UPDATE HISTOGRAM ON col1 WITH 10 BUCKETS;
--#
-- source: t/histogram_update_using_data.test:11
CREATE TABLE tbl_int(col1 INT);
--#
-- source: t/histogram_update_using_data.test:12
INSERT INTO tbl_int VALUES (4), (52), (12), (12), (4), (23), (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:170
INSERT INTO tbl_int VALUES (4), (52), (12), (12), (4), (23);
--#
-- source: t/histogram_update_using_data.test:257
CREATE TABLE tbl_uint(col1 BIGINT UNSIGNED);
--#
-- source: t/histogram_update_using_data.test:258
INSERT INTO tbl_uint VALUES (4), (52), (12), (12), (4), (23), (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:269
DROP TABLE tbl_uint;
--#
-- source: t/histogram_update_using_data.test:304
CREATE TABLE tbl_double(col1 DOUBLE);
--#
-- source: t/histogram_update_using_data.test:305
INSERT INTO tbl_double VALUES (4.0), (52.0), (12.0), (12.0), (4.0), (23.0), (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:350
CREATE TABLE tbl_string(col1 VARCHAR(8));
--#
-- source: t/histogram_update_using_data.test:351
INSERT INTO tbl_string VALUES ("Charles"), ("Mark"), ("Bill"), ("Bill"), ("Charles"), ("Vincent"), (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:363
DROP TABLE tbl_string;
--#
-- source: t/histogram_update_using_data.test:402
CREATE TABLE tbl_date(col1 DATE);
--#
-- source: t/histogram_update_using_data.test:403
INSERT INTO tbl_date VALUES ("2018-03-21"), ("2017-02-06"), ("2017-02-10"), ("2017-02-10"), ("2018-03-21"), ("2018-02-12"), (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:455
CREATE TABLE tbl_time(col1 TIME);
--#
-- source: t/histogram_update_using_data.test:456
INSERT INTO tbl_time VALUES ("21:12:42"), ("16:22:23"), ("08:15:18"), ("08:15:18"), ("21:12:42"), ("07:04:18"), (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:509
CREATE TABLE tbl_datetime(col1 DATETIME);
--#
-- source: t/histogram_update_using_data.test:510
INSERT INTO tbl_datetime VALUES ("2018-03-21 21:12:42"), ("2017-02-06 16:22:23"), ("2017-02-10 08:15:18"), ("2017-02-10 08:15:18"), ("2018-03-21 21:12:42"), ("2018-02-12 07:04:18"), (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:563
CREATE TABLE tbl_decimal(col1 DECIMAL(5,2));
--#
-- source: t/histogram_update_using_data.test:564
INSERT INTO tbl_decimal VALUES (4.12), (52.12), (12.12), (12.12), (4.12), (23.12), (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:617
INSERT INTO tbl_enum VALUES ('red'), ('red'), ('black'), ('blue'), ('green'),
                            ('green'), (NULL), (NULL), (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:644
INSERT INTO tbl_set VALUES ('red'), ('red,black'), ('black,green,blue'),
                           ('black,green,blue'), ('black,green,blue'),
                           ('green'), ('green,red'), ('red,green'),
                           (NULL), (NULL);
--#
-- source: t/histogram_update_using_data.test:696
CREATE TABLE tbl_bigint(col1 BIGINT);
--#
-- source: t/histogram_update_using_data.test:697
INSERT INTO tbl_bigint VALUES (100000000000);
--#
-- source: t/histogram_update_using_data.test:701
DROP TABLE tbl_bigint;
--#
-- source: t/histograms.test:9
CREATE TABLE all_types (
  col_bool BOOLEAN,
  col_bit BIT(64),
  col_tinyint TINYINT,
  col_smallint SMALLINT,
  col_mediumint MEDIUMINT,
  col_integer INTEGER,
  col_bigint BIGINT,
  col_tinyint_unsigned TINYINT UNSIGNED,
  col_smallint_unsigned SMALLINT UNSIGNED,
  col_mediumint_unsigned MEDIUMINT UNSIGNED,
  col_integer_unsigned INTEGER UNSIGNED,
  col_bigint_unsigned BIGINT UNSIGNED,
  col_float FLOAT,
  col_double DOUBLE,
  col_decimal DECIMAL(65, 2),
  col_date DATE,
  col_time TIME,
  col_year YEAR,
  col_datetime DATETIME,
  col_timestamp TIMESTAMP NULL,
  col_char CHAR(255),
  col_varchar VARCHAR(255),
  col_tinytext TINYTEXT,
  col_text TEXT,
  col_mediumtext MEDIUMTEXT,
  col_longtext LONGTEXT,
  col_binary BINARY(255),
  col_varbinary VARBINARY(255),
  col_tinyblob TINYBLOB,
  col_blob BLOB,
  col_mediumblob MEDIUMBLOB,
  col_longblob LONGBLOB,
  col_enum ENUM('red', 'black', 'pink', 'white', 'purple'),
  col_set SET('one', 'two', 'three'));
--#
-- source: t/histograms.test:44
INSERT INTO all_types VALUES (
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL,     
  NULL);
--#
-- source: t/histograms.test:80
INSERT INTO all_types VALUES (
  FALSE,                                                               
  b'0000000000000000000000000000000000000000000000000000000000000000', 
  -128,                                                                
  -32768,                                                              
  -8388608,                                                            
  -2147483648,                                                         
  -9223372036854775808,                                                
  0,                                                                   
  0,                                                                   
  0,                                                                   
  0,                                                                   
  0,                                                                   
  -3.402823466E+38,                                                    
  -1.7976931348623157E+308,                                            
  -999999999999999999999999999999999999999999999999999999999999999.99, 
  '1000-01-01',                                                        
  '-838:59:59.000000',                                                 
  1901,                                                                
  '1000-01-01 00:00:00',                                               
  '1970-01-02 00:00:01',                                               
  '',                                                                  
  '',                                                                  
  '',                                                                  
  '',                                                                  
  '',                                                                  
  '',                                                                  
  '',                                                                  
  '',                                                                  
  '',                                                                  
  '',                                                                  
  '',                                                                  
  '',                                                                  
  'red',                                                               
  '');
--#
-- source: t/histograms.test:116
INSERT INTO all_types VALUES (
  TRUE,                                                                
  b'1111111111111111111111111111111111111111111111111111111111111111', 
  127,                                                                 
  32767,                                                               
  8388607,                                                             
  2147483647,                                                          
  9223372036854775807,                                                 
  255,                                                                 
  65535,                                                               
  16777215,                                                            
  4294967295,                                                          
  18446744073709551615,                                                
  3.402823466E+38,                                                     
  1.7976931348623157E+308,                                             
  999999999999999999999999999999999999999999999999999999999999999.99,  
  '9999-12-31',                                                        
  '838:59:59.000000',                                                  
  2155,                                                                
  '9999-12-31 23:59:59',                                               
  '2038-01-19 03:14:07',                                               
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',                     
  'purple',                                                            
  'three');
--#
-- source: t/histograms.test:153
SELECT COUNT(*) AS should_be_0 FROM information_schema.COLUMN_STATISTICS;
--#
-- source: t/histograms.test:157
ANALYZE TABLE all_types;
--#
-- source: t/histograms.test:161
ANALYZE TABLE all_types UPDATE HISTOGRAM ON col_bool,
                                            col_bit,
                                            col_tinyint,
                                            col_smallint,
                                            col_mediumint,
                                            col_integer,
                                            col_bigint,
                                            col_tinyint_unsigned,
                                            col_smallint_unsigned,
                                            col_mediumint_unsigned,
                                            col_integer_unsigned,
                                            col_bigint_unsigned,
                                            col_float,
                                            col_double,
                                            col_decimal,
                                            col_date,
                                            col_time,
                                            col_year,
                                            col_datetime,
                                            col_timestamp,
                                            col_char,
                                            col_varchar,
                                            col_tinytext,
                                            col_text,
                                            col_mediumtext,
                                            col_longtext,
                                            col_binary,
                                            col_varbinary,
                                            col_tinyblob,
                                            col_blob,
                                            col_mediumblob,
                                            col_longblob,
                                            col_enum,
                                            col_set WITH 1024 BUCKETS;
--#
-- source: t/histograms.test:205
DROP TABLE all_types;
--#
-- source: t/histograms.test:214
CREATE TABLE unsupported_types (col_geometry GEOMETRY,
                                col_point POINT,
                                col_linestring LINESTRING,
                                col_polygon POLYGON,
                                col_multipoint MULTIPOINT,
                                col_multilinestring MULTILINESTRING,
                                col_multipolygon MULTIPOLYGON,
                                col_geometrycollection GEOMETRYCOLLECTION,
                                col_json JSON);
--#
-- source: t/histograms.test:224
ANALYZE TABLE unsupported_types UPDATE HISTOGRAM ON col_geometry,
                                                    col_point,
                                                    col_linestring,
                                                    col_polygon,
                                                    col_multipoint,
                                                    col_multilinestring,
                                                    col_multipolygon,
                                                    col_geometrycollection,
                                                    col_json WITH 100 BUCKETS;
--#
-- source: t/histograms.test:236
DROP TABLE unsupported_types;
--#
-- source: t/histograms.test:238
CREATE TABLE t1 (col_integer INT);
--#
-- source: t/histograms.test:244
ANALYZE TABLE t1 UPDATE HISTOGRAM ON foobar WITH 100 BUCKETS;
--#
-- source: t/histograms.test:251
ANALYZE TABLE foobar UPDATE HISTOGRAM ON foobar WITH 100 BUCKETS;
--#
-- source: t/histograms.test:258
CREATE TEMPORARY TABLE temp_table (col1 INT);
--#
-- source: t/histograms.test:259
ANALYZE TABLE temp_table UPDATE HISTOGRAM ON col1 WITH 100 BUCKETS;
--#
-- source: t/histograms.test:261
DROP TABLE temp_table;
--#
-- source: t/histograms.test:267
CREATE VIEW my_view AS SELECT * FROM t1;
--#
-- source: t/histograms.test:268
ANALYZE TABLE my_view UPDATE HISTOGRAM ON col_integer WITH 100 BUCKETS;
--#
-- source: t/histograms.test:270
DROP VIEW my_view;
--#
-- source: t/histograms.test:276
ALTER TABLE t1 ADD COLUMN virtual_generated INT AS (col_integer + 10) VIRTUAL,
               ADD COLUMN stored_generated INT AS (col_integer + 20) STORED;
--#
-- source: t/histograms.test:278
INSERT INTO t1 (col_integer) VALUES (10), (20), (30);
--#
-- source: t/histograms.test:280
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col_integer,
                                     virtual_generated,
                                     stored_generated
                 WITH 100 BUCKETS;
--#
-- source: t/histograms.test:290
ALTER TABLE t1 DROP COLUMN virtual_generated, DROP COLUMN stored_generated;
--#
-- source: t/histograms.test:295
SELECT schema_name, table_name, column_name
FROM information_schema.COLUMN_STATISTICS;
--#
-- source: t/histograms.test:306
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col_integer WITH 10 BUCKETS;
--#
-- source: t/histograms.test:309
SELECT schema_name, table_name, column_name,
       JSON_EXTRACT(histogram, '$."histogram-type"') AS should_be_singleton
FROM information_schema.COLUMN_STATISTICS;
--#
-- source: t/histograms.test:313
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col_integer WITH 9 BUCKETS;
--#
-- source: t/histograms.test:316
SELECT schema_name, table_name, column_name,
       JSON_EXTRACT(histogram, '$."histogram-type"') AS should_be_equiheight
FROM information_schema.COLUMN_STATISTICS;
--#
-- source: t/histograms.test:328
ANALYZE TABLE foo UPDATE HISTOGRAM ON foo WITH 0 BUCKETS;
--#
-- source: t/histograms.test:331
ANALYZE TABLE foo UPDATE HISTOGRAM ON foo WITH 1025 BUCKETS;
--#
-- source: t/histograms.test:341
ANALYZE TABLE foo UPDATE HISTOGRAM ON tbl.col WITH 100 BUCKETS;
--#
-- source: t/histograms.test:344
ANALYZE TABLE foo UPDATE HISTOGRAM ON db.tbl.col WITH 100 BUCKETS;
--#
-- source: t/histograms.test:350
ANALYZE TABLE foo, foo2 UPDATE HISTOGRAM ON bar WITH 100 BUCKETS;
--#
-- source: t/histograms.test:357
CREATE TABLE t1 (col1 INT PRIMARY KEY,
                 col2 INT,
                 col3 INT,
                 UNIQUE INDEX index_1 (col2),
                 UNIQUE INDEX index_2 (col3, col2));
--#
-- source: t/histograms.test:362
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1, col2, col3 WITH 100 BUCKETS;
--#
-- source: t/histograms.test:371
ALTER TABLE t1 ALTER INDEX index_1 INVISIBLE;
--#
-- source: t/histograms.test:372
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col2 WITH 100 BUCKETS;
--#
-- source: t/histograms.test:383
CREATE TABLE t1 (col1 INT);
--#
-- source: t/histograms.test:384
INSERT INTO t1 SELECT 1;
--#
-- source: t/histograms.test:385
INSERT INTO t1 SELECT col1 + 1 FROM t1;
--#
-- source: t/histograms.test:386
INSERT INTO t1 SELECT col1 + 2 FROM t1;
--#
-- source: t/histograms.test:387
INSERT INTO t1 SELECT col1 + 4 FROM t1;
--#
-- source: t/histograms.test:388
INSERT INTO t1 SELECT col1 + 8 FROM t1;
--#
-- source: t/histograms.test:389
INSERT INTO t1 SELECT col1 + 16 FROM t1;
--#
-- source: t/histograms.test:390
INSERT INTO t1 SELECT col1 + 32 FROM t1;
--#
-- source: t/histograms.test:391
INSERT INTO t1 SELECT col1 + 64 FROM t1;
--#
-- source: t/histograms.test:392
INSERT INTO t1 SELECT col1 + 128 FROM t1;
--#
-- source: t/histograms.test:395
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1 WITH 10 BUCKETS;
--#
-- source: t/histograms.test:396
SELECT JSON_LENGTH(histogram->'$.buckets') <= 10
FROM information_schema.COLUMN_STATISTICS
WHERE schema_name = 'test' AND table_name = 't1' AND column_name = 'col1';
--#
-- source: t/histograms.test:400
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1 WITH 57 BUCKETS;
--#
-- source: t/histograms.test:401
SELECT JSON_LENGTH(histogram->'$.buckets') <= 57
FROM information_schema.COLUMN_STATISTICS
WHERE schema_name = 'test' AND table_name = 't1' AND column_name = 'col1';
--#
-- source: t/histograms.test:405
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1 WITH 255 BUCKETS;
--#
-- source: t/histograms.test:406
SELECT JSON_LENGTH(histogram->'$.buckets') <= 255
FROM information_schema.COLUMN_STATISTICS
WHERE schema_name = 'test' AND table_name = 't1' AND column_name = 'col1';
--#
-- source: t/histograms.test:416
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1, col2, col1 WITH 10 BUCKETS;
--#
-- source: t/histograms.test:425
INSERT INTO t1 (c1) VALUES (10), (20), (30);
--#
-- source: t/histograms.test:426
CREATE TABLE t2 (c2 INT);
--#
-- source: t/histograms.test:427
INSERT INTO t2 (c2) VALUES (10), (20), (30);
--#
-- source: t/histograms.test:433
LOCK TABLES t2 READ;
--#
-- source: t/histograms.test:435
ANALYZE TABLE t1 UPDATE HISTOGRAM ON c1 WITH 10 BUCKETS;
--#
-- source: t/histograms.test:440
ANALYZE TABLE t2 UPDATE HISTOGRAM ON c2 WITH 10 BUCKETS;
--#
-- source: t/histograms.test:456
CREATE TABLE t1 (col1 INT, col2 VARCHAR(255));
--#
-- source: t/histograms.test:457
INSERT INTO t1 VALUES (1, "1"), (2, "2"), (3, "3"), (4, "4"), (5, "5"),
                      (6, "6"), (7, "7"), (8, "8"), (9, "9"), (10, "10");
--#
-- source: t/histograms.test:460
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1, col2 WITH 10 BUCKETS;
--#
-- source: t/histograms.test:465
ANALYZE TABLE t1 DROP HISTOGRAM ON col2;
--#
-- source: t/histograms.test:470
ANALYZE TABLE t1 DROP HISTOGRAM ON col1;
--#
-- source: t/histograms.test:481
ANALYZE TABLE t1 DROP HISTOGRAM ON col2, col1;
--#
-- source: t/histograms.test:491
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col2 WITH 10 BUCKETS;
--#
-- source: t/histograms.test:493
ANALYZE TABLE t1 DROP HISTOGRAM ON col1, col2;
--#
-- source: t/histograms.test:499
ANALYZE TABLE t1 DROP HISTOGRAM ON foobar;
--#
-- source: t/histograms.test:505
ANALYZE TABLE foo DROP HISTOGRAM ON foobar;
--#
-- source: t/histograms.test:512
ANALYZE TABLE temp_table DROP HISTOGRAM ON col1;
--#
-- source: t/histograms.test:519
ANALYZE TABLE foo DROP HISTOGRAM ON foobar, foobar;
--#
-- source: t/histograms.test:525
CREATE TABLE t2 (col1 INT);
--#
-- source: t/histograms.test:526
ANALYZE TABLE t1, t2 DROP HISTOGRAM ON col1;
--#
-- source: t/histograms.test:553
ANALYZE TABLE t2 DROP HISTOGRAM ON c2;
--#
-- source: t/histograms.test:590
ALTER TABLE t1 CHANGE COLUMN col1 col1_renamed INT;
--#
-- source: t/histograms.test:598
ALTER TABLE t1 CHANGE COLUMN col2 col2 VARCHAR(255);
--#
-- source: t/histograms.test:609
ALTER TABLE t1 DROP COLUMN col2;
--#
-- source: t/histograms.test:618
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1_renamed WITH 10 BUCKETS;
--#
-- source: t/histograms.test:622
RENAME TABLE t1 TO t1_renamed;
--#
-- source: t/histograms.test:626
ALTER TABLE t1_renamed RENAME TO t1;
--#
-- source: t/histograms.test:630
ALTER TABLE t1 RENAME TO t1_renamed, ALGORITHM = INPLACE;
--#
-- source: t/histograms.test:634
ALTER TABLE t1_renamed RENAME TO t1, ALGORITHM = COPY;
--#
-- source: t/histograms.test:644
CREATE TABLE t1 (col1 VARCHAR(255), col2 VARCHAR(255));
--#
-- source: t/histograms.test:645
INSERT INTO t1 VALUES ('foo', 'foo'), ('bar', 'bar'), ('fo', 'fo'),
                      ('yay', 'yay');
--#
-- source: t/histograms.test:648
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col2 WITH 2 BUCKETS;
--#
-- source: t/histograms.test:656
DROP TABLE t1_renamed;
--#
-- source: t/histograms.test:661
CREATE DATABASE histogram_db;
--#
-- source: t/histograms.test:662
CREATE TABLE histogram_db.t1 (col1 INT);
--#
-- source: t/histograms.test:663
ANALYZE TABLE histogram_db.t1 UPDATE HISTOGRAM ON col1 WITH 10 BUCKETS;
--#
-- source: t/histograms.test:666
DROP DATABASE histogram_db;
--#
-- source: t/histograms.test:674
CREATE TABLE t1 (col1 VARCHAR(255), col2 CHAR(10), col3 TEXT, col4 INT,
                 col5 BLOB) CHARACTER SET latin1;
--#
-- source: t/histograms.test:676
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1, col2, col3, col4, col5
                 WITH 10 BUCKETS;
--#
-- source: t/histograms.test:680
ALTER TABLE t1 CONVERT TO CHARACTER SET utf8mb4;
--#
-- source: t/histograms.test:687
ALTER TABLE t1 MODIFY COLUMN col1 VARCHAR(255) CHARACTER SET latin1;
--#
-- source: t/histograms.test:724
ANALYZE TABLE t1 UPDATE HISTOGRAM ON COL1, col2 WITH 10 BUCKETS;
--#
-- source: t/histograms.test:728
ALTER TABLE t1 DROP COLUMN COL1;
--#
-- source: t/histograms.test:738
PREPARE ps FROM 'ANALYZE TABLE t UPDATE HISTOGRAM ON x WITH 10 BUCKETS';
--#
-- source: t/histograms.test:747
CREATE TABLE t1 (col1 INT, col2 INT, col3 INT, col4 INT, col5 INT, col6 INT);
--#
-- source: t/histograms.test:748
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1, col2, col3, col4, col5, col6
                 WITH 4 BUCKETS;
--#
-- source: t/histograms.test:753
ALTER TABLE t1 ADD UNIQUE INDEX (col1);
--#
-- source: t/histograms.test:757
ALTER TABLE t1 ADD UNIQUE INDEX (col2), ALGORITHM = INPLACE;
--#
-- source: t/histograms.test:761
ALTER TABLE t1 ADD UNIQUE INDEX (col3), ALGORITHM = COPY;
--#
-- source: t/histograms.test:765
ALTER TABLE t1 ADD PRIMARY KEY (col4);
--#
-- source: t/histograms.test:770
ALTER TABLE t1 ADD UNIQUE INDEX (col5, col6);
--#
-- source: t/histograms.test:774
CREATE UNIQUE INDEX index_col5 ON t1 (col5);
--#
-- source: t/histograms.test:779
CREATE INDEX index_col6 ON t1 (col6);
--#
-- source: t/histograms.test:783
ALTER TABLE t1 MODIFY COLUMN col6 INT UNIQUE;
--#
-- source: t/histograms.test:790
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1 WITH 1024 BUCKETS;
--#
-- source: t/histograms.test:799
CREATE TABLE t1 (
c1 int(11) DEFAULT NULL,
c2 int(11) GENERATED ALWAYS AS ((c1 * 2)) VIRTUAL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:804
ANALYZE TABLE t1 UPDATE HISTOGRAM ON c2 WITH 2 BUCKETS;
--#
-- source: t/histograms.test:805
INSERT into t1(c1) VALUES (1);
--#
-- source: t/histograms.test:806
ALTER TABLE t1 ADD UNIQUE INDEX i (c2);
--#
-- source: t/histograms.test:808
ALTER TABLE t1 DROP KEY i;
--#
-- source: t/histograms.test:819
ALTER TABLE t1 DROP COLUMN foobar, CHANGE COLUMN col1 col2 INT;
--#
-- source: t/histograms.test:828
CREATE TABLE foo (col1 INT,
                  col2 INT AS (col1 + 1) VIRTUAL,
                  col3 INT AS (col2 + 1) VIRTUAL);
--#
-- source: t/histograms.test:831
INSERT INTO foo (col1) VALUES (1);
--#
-- source: t/histograms.test:832
ANALYZE TABLE foo UPDATE HISTOGRAM ON col3 WITH 10 BUCKETS;
--#
-- source: t/histograms.test:852
INSERT INTO t1 SELECT col1 + 256 FROM t1 LIMIT 38;
--#
-- source: t/histograms.test:853
INSERT INTO t1 SELECT NULL;
--#
-- source: t/histograms.test:860
CREATE TABLE p (col1 INT PRIMARY KEY, col2 INT, col3 INT)
               PARTITION BY KEY (col1) PARTITIONS 4;
--#
-- source: t/histograms.test:862
INSERT INTO p VALUES (1, 1, 1), (2, 2, 2), (3, 3, 3);
--#
-- source: t/histograms.test:863
ANALYZE TABLE p UPDATE HISTOGRAM ON col2, col3 WITH 10 BUCKETS;
--#
-- source: t/histograms.test:867
ALTER TABLE p PARTITION BY HASH (col1) PARTITIONS 2;
--#
-- source: t/histograms.test:879
DROP TABLE p;
--#
-- source: t/histograms.test:885
CREATE SCHEMA foo;
--#
-- source: t/histograms.test:886
CREATE SCHEMA bar;
--#
-- source: t/histograms.test:887
CREATE TABLE foo.tbl (col1 INT);
--#
-- source: t/histograms.test:888
ANALYZE TABLE foo.tbl UPDATE HISTOGRAM ON col1 WITH 10 BUCKETS;
--#
-- source: t/histograms.test:891
RENAME TABLE foo.tbl TO bar.tbl2;
--#
-- source: t/histograms.test:894
DROP SCHEMA foo;
--#
-- source: t/histograms.test:895
DROP SCHEMA bar;
--#
-- source: t/histograms.test:905
CREATE TABLE not_encrypted1 (col1 INT) ENCRYPTION='n';
--#
-- source: t/histograms.test:906
CREATE TABLE not_encrypted2 (col1 INT) ENCRYPTION='N';
--#
-- source: t/histograms.test:907
CREATE TABLE encrypted1 (col1 INT) ENCRYPTION='y';
--#
-- source: t/histograms.test:908
CREATE TABLE encrypted2 (col1 INT) ENCRYPTION='Y';
--#
-- source: t/histograms.test:910
INSERT INTO not_encrypted1 VALUES (1);
--#
-- source: t/histograms.test:911
INSERT INTO not_encrypted2 VALUES (1);
--#
-- source: t/histograms.test:912
INSERT INTO encrypted1 VALUES (1);
--#
-- source: t/histograms.test:913
INSERT INTO encrypted2 VALUES (1);
--#
-- source: t/histograms.test:915
ANALYZE TABLE not_encrypted1 UPDATE HISTOGRAM ON col1 WITH 2 BUCKETS;
--#
-- source: t/histograms.test:916
ANALYZE TABLE not_encrypted2 UPDATE HISTOGRAM ON col1 WITH 2 BUCKETS;
--#
-- source: t/histograms.test:917
ANALYZE TABLE encrypted1 UPDATE HISTOGRAM ON col1 WITH 2 BUCKETS;
--#
-- source: t/histograms.test:918
ANALYZE TABLE encrypted2 UPDATE HISTOGRAM ON col1 WITH 2 BUCKETS;
--#
-- source: t/histograms.test:924
ALTER TABLE not_encrypted1 ENCRYPTION='y';
--#
-- source: t/histograms.test:925
ALTER TABLE not_encrypted2 ENCRYPTION='Y';
--#
-- source: t/histograms.test:930
DROP TABLE encrypted1;
--#
-- source: t/histograms.test:931
DROP TABLE not_encrypted1;
--#
-- source: t/histograms.test:932
DROP TABLE encrypted2;
--#
-- source: t/histograms.test:933
DROP TABLE not_encrypted2;
--#
-- source: t/histograms.test:940
CREATE TABLE t1 (i INT, at INT, k INT) ENGINE=InnoDB;
--#
-- source: t/histograms.test:941
CREATE TRIGGER ai AFTER INSERT ON t1 FOR EACH ROW SET @a:= NEW.at;
--#
-- source: t/histograms.test:942
ALTER TABLE t1 ADD PRIMARY KEY (i);
--#
-- source: t/histograms.test:948
CREATE TABLE ftidx_encrypted (a VARCHAR(255), FULLTEXT ftidx(a))
             ENGINE=InnoDB ENCRYPTION='N';
--#
-- source: t/histograms.test:950
ALTER TABLE ftidx_encrypted RENAME TO ftidx_encrypted_renamed, KEY_BLOCK_SIZE=0;
--#
-- source: t/histograms.test:951
DROP TABLE ftidx_encrypted_renamed;
--#
-- source: t/histograms.test:957
CREATE TABLE t1 (
  ten int(11) DEFAULT NULL,
  twenty int(11) DEFAULT NULL,
  forty int(11) DEFAULT NULL,
  eighty int(11) DEFAULT NULL,
  KEY idx3 (twenty,ten),
  KEY idx (ten)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:965
INSERT INTO t1 VALUES
(6,16,36,76), (5,15,35,35), (9,19,39,79), (1,1,1,41), (7,17,17,17),
(3,13,33,73), (7,17,37,37), (1,1,1,1), (9,9,9,9), (0,0,20,60), (5,15,35,75),
(0,10,10,10), (3,3,3,3), (8,8,8,48), (8,18,38,38), (8,8,28,28), (3,13,33,33),
(7,7,7,7), (2,2,22,62), (0,0,0,40), (0,0,0,0), (2,12,12,52), (6,6,6,6),
(9,19,19,19), (5,15,15,15), (5,5,5,5), (5,5,25,65), (4,14,14,14), (3,3,23,23),
(4,4,4,44), (4,14,34,74), (6,6,26,26), (7,17,17,57), (7,17,17,17), (8,18,18,18),
(1,11,11,11), (4,4,4,4), (4,4,24,24), (8,18,18,18), (1,11,11,51), (7,7,27,27),
(8,8,8,8), (9,9,29,29), (7,7,7,47), (1,1,1,1), (5,5,25,25), (4,4,24,64),
(9,9,29,69), (0,10,10,10), (9,9,9,49);
--#
-- source: t/histograms.test:977
ANALYZE TABLE t1 UPDATE HISTOGRAM ON eighty WITH 40 BUCKETS;
--#
-- source: t/histograms.test:978
EXPLAIN SELECT a.forty, b.twenty FROM t1 AS a, t1 AS b
        WHERE a.twenty = b.ten AND b.eighty >= (3 + 20);
--#
-- source: t/histograms.test:987
CREATE TABLE `t1` (
  `two` blob,
  `ten` blob,
  `sixty` text,
  `eighty` blob,
  `tenPercent` text
) DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:994
INSERT INTO `t1` VALUES
('0','6','16','76','6'), ('1','5','35','35','5'), ('1','9','19','79','9'),
('1','1','41','41','1'), ('1','7','37','17','7'), ('1','3','13','73','3'),
('1','7','37','37','7'), ('1','1','1','1','1'), ('1','9','29','9','9'),
('0','0','0','60','0'), ('1','5','15','75','5'), ('0','0','10','10','0'),
('1','3','3','3','3'), ('0','8','48','48','8'), ('0','8','38','38','8'),
('0','8','28','28','8'), ('1','3','33','33','3'), ('1','7','7','7','7'),
('0','2','2','62','2'), ('0','0','40','40','0'), ('0','0','20','0','0'),
('0','2','52','52','2'), ('0','6','26','6','6'), ('1','9','19','19','9'),
('1','5','15','15','5'), ('1','5','25','5','5'), ('1','5','5','65','5'),
('0','4','14','14','4'), ('1','3','23','23','3'), ('0','4','44','44','4'),
('0','4','14','74','4'), ('0','6','26','26','6'), ('1','7','57','57','7'),
('1','7','17','17','7'), ('0','8','18','18','8'), ('1','1','11','11','1'),
('0','4','24','4','4'), ('0','4','24','24','4'), ('0','8','38','18','8'),
('1','1','51','51','1'), ('1','7','27','27','7'), ('0','8','8','8','8'),
('1','9','29','29','9'), ('1','7','47','47','7'), ('1','1','21','1','1'),
('1','5','25','25','5'), ('0','4','4','64','4'), ('1','9','9','69','9'),
('0','0','30','10','0'), ('1','9','49','49','9'), ('0','6','36','36','6'),
('0','0','20','20','0'), ('0','2','2','2','2'), ('1','1','1','61','1'),
('0','8','28','8','8'), ('0','2','42','42','2'), ('0','2','12','72','2'),
('0','6','6','66','6'), ('1','7','7','67','7'), ('0','8','8','68','8'),
('0','4','34','14','4'), ('0','4','4','4','4'), ('0','6','6','6','6'),
('0','6','16','16','6'), ('1','7','17','77','7'), ('0','8','18','78','8'),
('0','2','22','22','2'), ('0','0','0','0','0'), ('1','9','9','9','9'),
('1','9','39','39','9'), ('1','7','27','7','7'), ('0','2','32','32','2'),
('1','1','31','11','1'), ('0','2','12','12','2'), ('0','4','54','54','4'),
('0','4','34','34','4'), ('1','1','21','21','1'), ('1','3','33','13','3'),
('0','6','56','56','6'), ('1','1','11','71','1'), ('1','3','53','53','3'),
('0','0','10','70','0'), ('0','6','36','16','6'), ('1','5','55','55','5'),
('0','2','22','2','2'), ('1','5','45','45','5'), ('1','3','43','43','3'),
('0','2','32','12','2'), ('1','1','31','31','1'), ('0','0','50','50','0'),
('1','3','13','13','3'), ('1','5','35','15','5'), ('1','9','59','59','9'),
('1','5','5','5','5'), ('0','6','46','46','6'), ('0','0','30','30','0'),
('0','8','58','58','8'), ('1','3','23','3','3'), ('1','3','3','63','3'),
('1','9','39','19','9'), ('1','3','44',NULL,'5'), ('1','7','38',NULL,'6'),
('1','1','52','64','6'), ('1','6','39',NULL,'0'), ('1','7','44','48','6'),
('0','8','42',NULL,'6'), ('0','0','7',NULL,'9'), ('1','0','45',NULL,'1'),
('1','5','40','32','0'), ('0','3','52',NULL,'3'), ('1','1','8','48','2'),
('0','3','20','16','2'), ('0','2','15',NULL,'6'), ('1','6','48','48','8'),
('0','5','31',NULL,'7'), ('0','6','20','0','4'), ('0','2','12','16','6'),
('0','4','20','64','4'), ('0','6','56','48','8'), ('0','2','40','16','4'),
('0','2','52','48','6'), ('1','9','25',NULL,'0'), ('0','0','12',NULL,'1'),
('0','1','0','64','8'), ('1','4','48','32','6'), ('1','2','0','0','4'),
('0','5','52','64','8'), ('0','8','44','48','2'), ('0','8','40','0','2'),
('0','6','8',NULL,'6'), ('1','1','24','16','6'), ('0','6','44','0','4'),
('1','1','36','0','2'), ('1','0','39',NULL,'7'), ('0','0','8','32','8'),
('0','2','16','32','0'), ('0','5','8','64','4'), ('0','9','38',NULL,'9'),
('1','7','32','48','4'), ('0','3','8','48','4'), ('1','8','32',NULL,'5'),
('1','3','12','32','0'), ('0','3','24','16','6'), ('0','3','53',NULL,'3'),
('1','6','44','32','8'), ('1','0','4','32','2'), ('1','4','4','48','8'),
('1','8','8',NULL,'5'), ('1','6','16',NULL,'2'), ('0','7','20','64','8'),
('0','2','55',NULL,'6'), ('0','8','5',NULL,'1'), ('1','9','36','48','8'),
('1','3','20','32','2'), ('0','0','56','0','6'), ('1','4','25',NULL,'2'),
('0','3','0',NULL,'9'), ('1','1','32',NULL,'5'), ('0','4','32',NULL,'0'),
('0','9','4','0','2'), ('1','9','36','64','8'), ('0','3','48','16','4'),
('0','9','12','0','0'), ('1','4','39',NULL,'6'), ('0','5','16','16','6'),
('0','2','17',NULL,'3'), ('1','9','52','0','8'), ('1','2','28',NULL,'3'),
('1','5','28','32','8'), ('1','4','0','48','8'), ('1','4','39',NULL,'7'),
('1','3','16',NULL,'6'), ('0','3','17',NULL,'4'), ('1','2','18',NULL,'9'),
('0','6','52','16','2'), ('1','1','15',NULL,'7'), ('0','5','4','64','6'),
('0','6','48','64','8'), ('0','7','56',NULL,'0'), ('1','0','28',NULL,'9'),
('0','4','40','32','8'), ('1','9','52','0','6'), ('1','4','30',NULL,'3'),
('0','8','8',NULL,'0'), ('0','6','0','64','8'), ('0','6','38',NULL,'9'),
('0','0','52','64','0'), ('0','5','39',NULL,'3'), ('0','0','52','16','0'),
('0','5','8','64','0'), ('1','1','44','16','0'), ('0','4','52',NULL,'2'),
('0','9','0',NULL,'3'), ('0','3','36','64','2'), ('0','3','52','16','8'),
('1','5','4','16','2'), ('0','9','58',NULL,'9');
--#
-- source: t/histograms.test:1063
ANALYZE TABLE t1 UPDATE HISTOGRAM ON tenPercent WITH 4 BUCKETS;
--#
-- source: t/histograms.test:1064
EXPLAIN SELECT a.two, b.eighty FROM t1 AS a,t1 AS b
        WHERE a.ten = b.sixty AND b.tenPercent < (9 + (5*10));
--#
-- source: t/histograms.test:1073
CREATE TABLE t1 (
  tenPercent int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1076
INSERT INTO t1 VALUES (6),(5),(9),(1),(7);
--#
-- source: t/histograms.test:1079
ANALYZE TABLE t1 UPDATE HISTOGRAM ON tenPercent WITH 2 BUCKETS;
--#
-- source: t/histograms.test:1080
EXPLAIN SELECT b.tenPercent FROM t1 AS b WHERE  b.tenPercent NOT BETWEEN 3 AND 0;
--#
-- source: t/histograms.test:1081
EXPLAIN SELECT b.tenPercent FROM t1 AS b WHERE  b.tenPercent BETWEEN 3 AND 0;
--#
-- source: t/histograms.test:1090
CREATE TABLE k (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_varchar_255_utf8 varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_varchar_10_utf8_key varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_varchar_10_latin1 varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  col_varchar_255_utf8_key varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_varchar_255_latin1 varchar(255) CHARACTER SET latin1 DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_varchar_255_latin1_key varchar(255) CHARACTER SET latin1 DEFAULT NULL,
  col_varchar_10_latin1_key varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  col_date date DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_varchar_10_utf8 varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_10_utf8_key (col_varchar_10_utf8_key),
  KEY col_varchar_255_utf8_key (col_varchar_255_utf8_key),
  KEY col_int_key (col_int_key),
  KEY col_datetime_key (col_datetime_key),
  KEY col_date_key (col_date_key),
  KEY col_varchar_255_latin1_key (col_varchar_255_latin1_key),
  KEY col_varchar_10_latin1_key (col_varchar_10_latin1_key)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1115
INSERT INTO k VALUES (1,
                      'wrhhsy',
                      'rhgpwcrafs',
                      'hgpwcrafsb',
                      'i',
                      NULL,
                      'gpwcrafsbt',
                      '1000-01-01 00:00:00',
                      '1000-01-01',
                      'n',
                      'LUWOS',
                      '1000-01-01',
                      NULL,
                      'pwcrafsbtn',
                      '2002-08-22 03:35:28');
--#
-- source: t/histograms.test:1131
CREATE TABLE a (
  col_datetime_key datetime DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  col_varchar_10_utf8_key varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_varchar_255_latin1 varchar(255) CHARACTER SET latin1 DEFAULT NULL,
  col_varchar_10_latin1_key varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  col_varchar_10_latin1 varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  col_varchar_10_utf8 varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_varchar_255_utf8_key varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_date date DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_varchar_255_utf8 varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_varchar_255_latin1_key varchar(255) CHARACTER SET latin1 DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_datetime_key (col_datetime_key),
  KEY col_varchar_10_utf8_key (col_varchar_10_utf8_key),
  KEY col_varchar_10_latin1_key (col_varchar_10_latin1_key),
  KEY col_varchar_255_utf8_key (col_varchar_255_utf8_key),
  KEY col_int_key (col_int_key),
  KEY col_date_key (col_date_key),
  KEY col_varchar_255_latin1_key (col_varchar_255_latin1_key)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1156
INSERT INTO a VALUES (NULL,
                      '2008-10-25 07:07:49',
                      'BXLIC',
                      'GSDDY',
                      'w',
                      'crbhsozfbh',
                      's',
                      1,
                      'the',
                      '2005-04-01',
                      104529920,
                      '1000-01-01',
                      NULL,
                      'like',
                      'CGLFP');
--#
-- source: t/histograms.test:1172
CREATE TABLE g (
  col_varchar_10_latin1 varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  col_varchar_255_latin1_key varchar(255) CHARACTER SET latin1 DEFAULT NULL,
  col_varchar_10_utf8 varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_varchar_255_latin1 varchar(255) CHARACTER SET latin1 DEFAULT NULL,
  col_varchar_255_utf8 varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_date date DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_varchar_10_utf8_key varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_varchar_10_latin1_key varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_varchar_255_utf8_key varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_255_latin1_key (col_varchar_255_latin1_key),
  KEY col_date_key (col_date_key),
  KEY col_int_key (col_int_key),
  KEY col_varchar_10_utf8_key (col_varchar_10_utf8_key),
  KEY col_varchar_10_latin1_key (col_varchar_10_latin1_key),
  KEY col_varchar_255_utf8_key (col_varchar_255_utf8_key),
  KEY col_datetime_key (col_datetime_key)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1197
INSERT INTO g VALUES ('o',
                      '2009-05-15 00:00:00',
                      'PFJGE',
                      'ASUNU',
                      'yj',
                      'if',
                      '1000-01-01',
                      '2001-04-06',
                      4,
                      -1442512896,
                      'm',
                      'his',
                      1,
                      'I',
                      '2007-05-11 00:00:00');
--#
-- source: t/histograms.test:1213
ANALYZE TABLE g UPDATE HISTOGRAM ON col_varchar_10_utf8 WITH 250 BUCKETS;
--#
-- source: t/histograms.test:1221
DROP TABLE a, k, g;
--#
-- source: t/histograms.test:1228
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1 WITH 1 BUCKETS;
--#
-- source: t/histograms.test:1230
EXPLAIN SELECT * FROM t1 WHERE col1 <= 3;
--#
-- source: t/histograms.test:1237
CREATE TABLE table1 (
  col_datetime_key datetime DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_date date DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_blob_key blob,
  col_time_key time DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_blob blob,
  PRIMARY KEY (pk),
  KEY col_datetime_key (col_datetime_key),
  KEY col_int_key (col_int_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_time_key (col_time_key),
  KEY col_varchar_key (col_varchar_key),
  KEY col_date_key (col_date_key),
  KEY test_idx (col_int_key,col_int)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1260
INSERT INTO table1 VALUES ('2000-09-05 00:00:00',
                      '2003-11-25 11:17:04',
                      1,
                      '2006-02-27',
                      '00:20:06',
                      'l',
                      1,
                      'uajnlnsnzyo',
                      '23:18:41',
                      7,
                      'a',
                      '2001-02-18',
                      'jn');
--#
-- source: t/histograms.test:1273
ANALYZE TABLE table1 UPDATE HISTOGRAM ON col_varchar WITH 1 BUCKETS;
--#
-- source: t/histograms.test:1274
ANALYZE TABLE table1 UPDATE HISTOGRAM ON col_datetime WITH 20 BUCKETS;
--#
-- source: t/histograms.test:1275
ANALYZE TABLE table1 UPDATE HISTOGRAM ON col_time WITH 2 BUCKETS;
--#
-- source: t/histograms.test:1276
ANALYZE TABLE table1 UPDATE HISTOGRAM ON col_datetime_key WITH 20 BUCKETS;
--#
-- source: t/histograms.test:1277
ANALYZE TABLE table1 UPDATE HISTOGRAM ON col_date_key WITH 60 BUCKETS;
--#
-- source: t/histograms.test:1278
ANALYZE TABLE table1 UPDATE HISTOGRAM ON col_blob WITH 1023 BUCKETS;
--#
-- source: t/histograms.test:1279
ANALYZE TABLE table1 UPDATE HISTOGRAM ON col_int_key WITH 1023 BUCKETS;
--#
-- source: t/histograms.test:1280
ANALYZE TABLE table1 UPDATE HISTOGRAM ON col_date WITH 2 BUCKETS;
--#
-- source: t/histograms.test:1281
ANALYZE TABLE table1 UPDATE HISTOGRAM ON col_int WITH 1000 BUCKETS;
--#
-- source: t/histograms.test:1282
ANALYZE TABLE table1 UPDATE HISTOGRAM ON col_blob_key WITH 60 BUCKETS;
--#
-- source: t/histograms.test:1284
CREATE TABLE table2 (
  col_time_key time DEFAULT NULL,
  col_blob_key blob,
  col_int int(11) DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_date date DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_blob blob,
  col_date_key date DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_time_key (col_time_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_datetime_key (col_datetime_key),
  KEY col_date_key (col_date_key),
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key),
  KEY test_idx (col_int_key,pk)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1307
INSERT INTO table2 VALUES ('10:39:59',
                       'tymjpskqjjap',
                       9,
                       '2006-07-17 08:29:28',
                       'y',
                       '2002-10-02',
                       '00:20:00',
                       'mjpskqjjapldefot',
                       '2008-11-12',
                       3,
                       1,
                       NULL,
                       '2009-03-19 00:00:00');
--#
-- source: t/histograms.test:1320
ANALYZE TABLE table2 UPDATE HISTOGRAM ON col_blob_key WITH 4 BUCKETS;
--#
-- source: t/histograms.test:1321
ANALYZE TABLE table2 UPDATE HISTOGRAM ON col_date WITH 40 BUCKETS;
--#
-- source: t/histograms.test:1322
ANALYZE TABLE table2 UPDATE HISTOGRAM ON col_blob WITH 20 BUCKETS;
--#
-- source: t/histograms.test:1323
ANALYZE TABLE table2 UPDATE HISTOGRAM ON col_int WITH 1 BUCKETS;
--#
-- source: t/histograms.test:1324
ANALYZE TABLE table2 UPDATE HISTOGRAM ON col_datetime_key WITH 20 BUCKETS;
--#
-- source: t/histograms.test:1325
ANALYZE TABLE table2 UPDATE HISTOGRAM ON col_int_key WITH 2 BUCKETS;
--#
-- source: t/histograms.test:1326
ANALYZE TABLE table2 UPDATE HISTOGRAM ON col_time WITH 60 BUCKETS;
--#
-- source: t/histograms.test:1327
ANALYZE TABLE table2 UPDATE HISTOGRAM ON col_varchar WITH 60 BUCKETS;
--#
-- source: t/histograms.test:1329
CREATE TABLE table3 (
  col_int_key int(11) DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_datetime_key datetime DEFAULT NULL,
  col_blob blob,
  col_blob_key blob,
  col_int int(11) DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_time_key time DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_date date DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_datetime_key (col_datetime_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_varchar_key (col_varchar_key),
  KEY col_time_key (col_time_key),
  KEY col_date_key (col_date_key)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1351
INSERT INTO table3 VALUES (6,
                      '2003-08-27 00:00:00',
                      1,
                      '2002-07-10 12:41:35',
                      NULL,
                      'xgtmzjkhjqplanraxafy',
                      5,
                      '05:20:53',
                      'q',
                      'g',
                      '00:30:27',
                      '2008-11-18',
                      '2008-05-26');
--#
-- source: t/histograms.test:1364
ANALYZE TABLE table3 UPDATE HISTOGRAM ON col_date_key WITH 2 BUCKETS;
--#
-- source: t/histograms.test:1365
ANALYZE TABLE table3 UPDATE HISTOGRAM ON col_time_key WITH 1024 BUCKETS;
--#
-- source: t/histograms.test:1366
ANALYZE TABLE table3 UPDATE HISTOGRAM ON col_date WITH 10 BUCKETS;
--#
-- source: t/histograms.test:1367
ANALYZE TABLE table3 UPDATE HISTOGRAM ON col_datetime_key WITH 1024 BUCKETS;
--#
-- source: t/histograms.test:1368
ANALYZE TABLE table3 UPDATE HISTOGRAM ON col_blob_key WITH 20 BUCKETS;
--#
-- source: t/histograms.test:1369
ANALYZE TABLE table3 UPDATE HISTOGRAM ON col_blob WITH 10 BUCKETS;
--#
-- source: t/histograms.test:1370
ANALYZE TABLE table3 UPDATE HISTOGRAM ON col_time WITH 10 BUCKETS;
--#
-- source: t/histograms.test:1371
ANALYZE TABLE table3 UPDATE HISTOGRAM ON col_int WITH 1000 BUCKETS;
--#
-- source: t/histograms.test:1372
ANALYZE TABLE table3 UPDATE HISTOGRAM ON col_varchar WITH 2 BUCKETS;
--#
-- source: t/histograms.test:1373
ANALYZE TABLE table3 UPDATE HISTOGRAM ON col_varchar_key WITH 4 BUCKETS;
--#
-- source: t/histograms.test:1374
ANALYZE TABLE table3 UPDATE HISTOGRAM ON col_datetime WITH 2 BUCKETS;
--#
-- source: t/histograms.test:1376
CREATE TABLE table4 (
  col_datetime datetime DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_time_key time DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_date date DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_blob blob,
  col_blob_key blob,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_datetime_key datetime DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_time_key (col_time_key),
  KEY col_int_key (col_int_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_varchar_key (col_varchar_key),
  KEY col_date_key (col_date_key),
  KEY col_datetime_key (col_datetime_key),
  KEY test_idx (pk,col_int_key)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1399
INSERT INTO table4 VALUES ('2009-05-17 00:00:00',
                      '00:20:03',
                      '00:20:04',
                      'u',
                      6,
                      '2008-02-12',
                      0,
                      'orecqsomotqciisj',
                      'recqsomotqciisjzx',
                      'e',
                      '2005-03-21',
                      1,
                      '2009-11-16 02:30:22');
--#
-- source: t/histograms.test:1412
ANALYZE TABLE table4 UPDATE HISTOGRAM ON col_time_key WITH 100 BUCKETS;
--#
-- source: t/histograms.test:1413
ANALYZE TABLE table4 UPDATE HISTOGRAM ON col_date WITH 4 BUCKETS;
--#
-- source: t/histograms.test:1414
ANALYZE TABLE table4 UPDATE HISTOGRAM ON col_datetime_key WITH 4 BUCKETS;
--#
-- source: t/histograms.test:1415
ANALYZE TABLE table4 UPDATE HISTOGRAM ON col_int_key WITH 1024 BUCKETS;
--#
-- source: t/histograms.test:1416
ANALYZE TABLE table4 UPDATE HISTOGRAM ON col_blob WITH 60 BUCKETS;
--#
-- source: t/histograms.test:1417
ANALYZE TABLE table4 UPDATE HISTOGRAM ON col_time WITH 100 BUCKETS;
--#
-- source: t/histograms.test:1418
ANALYZE TABLE table4 UPDATE HISTOGRAM ON col_varchar_key WITH 1024 BUCKETS;
--#
-- source: t/histograms.test:1419
ANALYZE TABLE table4 UPDATE HISTOGRAM ON col_int WITH 4 BUCKETS;
--#
-- source: t/histograms.test:1420
ANALYZE TABLE table4 UPDATE HISTOGRAM ON col_blob_key WITH 80 BUCKETS;
--#
-- source: t/histograms.test:1421
ANALYZE TABLE table4 UPDATE HISTOGRAM ON col_varchar WITH 1024 BUCKETS;
--#
-- source: t/histograms.test:1422
ANALYZE TABLE table4 UPDATE HISTOGRAM ON col_date_key WITH 4 BUCKETS;
--#
-- source: t/histograms.test:1424
CREATE VIEW view_BB AS SELECT * FROM table2;
--#
-- source: t/histograms.test:1425
CREATE VIEW view_A AS SELECT * FROM table1;
--#
-- source: t/histograms.test:1426
WITH cte AS (
SELECT alias2 . col_time AS field1
FROM  view_BB AS alias1  LEFT  JOIN view_A AS alias2
ON  alias1 . col_varchar =  alias2 . col_varchar_key
WHERE  alias2 . col_int_key > 2 AND alias2 . col_int_key < ( 5 + 1 )
ORDER BY field1
LIMIT 1000 OFFSET 35)
UPDATE table3 AS OUTR1, table4 AS OUTR2, cte AS OUTRcte, cte AS OUTRcte1
SET OUTR1.col_varchar_key = 'hey'
WHERE OUTRcte . field1 <> 3;
--#
-- source: t/histograms.test:1437
DROP VIEW view_BB, view_A;
--#
-- source: t/histograms.test:1438
DROP TABLE table1, table2, table3, table4;
--#
-- source: t/histograms.test:1445
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1 WITH 64 BUCKETS;
--#
-- source: t/histograms.test:1447
EXPLAIN SELECT * FROM t1 WHERE col1 BETWEEN 4 AND 2;
--#
-- source: t/histograms.test:1448
EXPLAIN SELECT * FROM t1 WHERE col1 NOT BETWEEN 4 AND 2;
--#
-- source: t/histograms.test:1455
CREATE TABLE t1 (col1 BIGINT);
--#
-- source: t/histograms.test:1456
INSERT INTO t1 VALUES (-8454100925504552960), (-3300857051885862912), (0), (0),
(0), (0), (0), (2), (2), (2), (6), (16), (56), (86), (142), (191), (7294),
(16729), (22243), (23035), (23731), (23807), (39158), (51338),
(762515711909167104), (1976517286462226432), (5793317970658721792),
(6453095316068499456), (7648519542158655488), (8601593813300936704);
--#
-- source: t/histograms.test:1463
EXPLAIN SELECT * FROM t1 WHERE col1 <= 0;
--#
-- source: t/histograms.test:1472
INSERT INTO t1 VALUES ("c"), ("f"), ("get"), ("going"), ("look"), ("MOZVN"),
("n"), ("NJAOC"), ("o"), ("on"), ("qnqzklkafp"), ("say"), ("sckaeiqnqz"),
("the"), ("there"), ("VXPRU"), ("w"), ("WBQDQ"), ("your"), ("ZHZXW");
--#
-- source: t/histograms.test:1476
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1 WITH 4 BUCKETS;
--#
-- source: t/histograms.test:1477
EXPLAIN SELECT * FROM t1 WHERE col1 BETWEEN 'b' AND 'z';
--#
-- source: t/histograms.test:1486
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1 WITH 128 BUCKETS;
--#
-- source: t/histograms.test:1492
EXPLAIN SELECT * FROM t1 WHERE col1 > 3;
--#
-- source: t/histograms.test:1519
SET @@SESSION.sql_mode='';
--#
-- source: t/histograms.test:1520
CREATE TABLE t1 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) NOT NULL,
  col_int_key int(11) GENERATED ALWAYS AS ((col_int + col_int)) VIRTUAL,
  col_date date NOT NULL,
  col_date_key date GENERATED ALWAYS AS ((col_date + interval 30 day))
VIRTUAL,
  col_datetime datetime NOT NULL,
  col_time time NOT NULL,
  col_datetime_key datetime GENERATED ALWAYS AS
(addtime(col_datetime,col_time)) VIRTUAL,
  col_time_key time GENERATED ALWAYS AS (addtime(col_datetime,col_time))
VIRTUAL,
  col_varchar varchar(1) NOT NULL,
  col_varchar_key varchar(2) GENERATED ALWAYS AS
(concat(col_varchar,col_varchar)) VIRTUAL,
  PRIMARY KEY (pk),
  KEY col_date_key (col_date_key)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1539
INSERT INTO t1 (pk, col_int, col_date, col_datetime, col_time, col_varchar)
VALUES (10,8,'2006-08-19','2001-07-04
14:30:59','23:33:39','v'),(11,8,'2006-08-13','2006-12-15
06:22:01','11:50:10','j'),(12,9,'2008-05-12','2002-06-19
14:43:00','07:14:03','h'),(13,0,'2003-07-05','2005-08-19
04:46:53','18:13:22','q'),(14,1,'2003-10-21','2007-05-14
06:19:04','00:00:00','g'),(29,1,'2008-12-24','2004-04-02
07:16:01','16:30:10','e');
--#
-- source: t/histograms.test:1547
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col_time WITH 4 BUCKETS;
--#
-- source: t/histograms.test:1548
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col_time_key WITH 1024 BUCKETS;
--#
-- source: t/histograms.test:1549
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col_varchar_key WITH 1023 BUCKETS;
--#
-- source: t/histograms.test:1550
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col_datetime_key WITH 2 BUCKETS;
--#
-- source: t/histograms.test:1551
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col_int WITH 40 BUCKETS;
--#
-- source: t/histograms.test:1552
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col_date_key WITH 80 BUCKETS;
--#
-- source: t/histograms.test:1553
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col_datetime WITH 40 BUCKETS;
--#
-- source: t/histograms.test:1555
CREATE TABLE t2 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) NOT NULL,
  col_int_key int(11) GENERATED ALWAYS AS ((col_int + col_int)) VIRTUAL,
  col_date date NOT NULL,
  col_date_key date GENERATED ALWAYS AS ((col_date + interval 30 day))
VIRTUAL,
  col_datetime datetime NOT NULL,
  col_time time NOT NULL,
  col_datetime_key datetime GENERATED ALWAYS AS
(addtime(col_datetime,col_time)) VIRTUAL,
  col_time_key time GENERATED ALWAYS AS (addtime(col_datetime,col_time))
VIRTUAL,
  col_varchar varchar(1) NOT NULL,
  col_varchar_key varchar(2) GENERATED ALWAYS AS
(concat(col_varchar,col_varchar)) VIRTUAL,
  PRIMARY KEY (pk),
  KEY col_date_key (col_date_key)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1574
INSERT INTO t2 (pk, col_int, col_date, col_datetime, col_time, col_varchar)
VALUES (1,2,'2002-10-13','1900-01-01
00:00:00','00:00:00','s'),(2,4,'1900-01-01','2005-08-15
00:00:00','15:57:25','r'),(3,8,'0000-00-00','1900-01-01
00:00:00','07:05:51','m'),(4,4,'2006-03-09','2008-05-16
08:09:06','19:22:21','b'),(5,4,'2001-06-05','2001-01-20
12:47:23','03:53:16','x'),(6,7,'2006-05-28','2008-07-02
00:00:00','09:16:38','g'),(7,4,'2001-04-19','1900-01-01
00:00:00','15:37:26','p'),(8,1,'1900-01-01','2002-12-08
11:34:58','00:00:00','q'),(9,9,'2004-08-20','1900-01-01
00:00:00','05:03:03','w'),(10,4,'2004-10-10','1900-01-01
00:00:00','02:59:24','d'),(11,8,'2000-04-02','2002-08-25
20:35:06','00:01:58','e'),(12,4,'2006-11-02','2001-10-22
11:13:24','00:00:00','b'),(13,8,'2009-01-28','2003-03-12
02:00:34','02:20:16','y'),(14,0,'2005-04-19','2007-04-10
12:16:04','04:59:50','p'),(15,0,'2006-08-12','2009-11-07
00:00:00','21:14:04','f'),(16,0,'2005-03-12','2003-12-04
11:14:26','00:00:00','p'),(17,7,'1900-01-01','2006-09-11
18:25:21','12:59:27','d'),(18,7,'1900-01-01','1900-01-01
00:00:00','16:39:36','f'),(19,5,'0000-00-00','2001-07-25
08:40:24','00:00:00','j'),(20,3,'2007-09-09','2009-06-07
13:48:58','00:00:00','e');
--#
-- source: t/histograms.test:1596
ANALYZE TABLE t2 UPDATE HISTOGRAM ON col_int WITH 4 BUCKETS;
--#
-- source: t/histograms.test:1597
ANALYZE TABLE t2 UPDATE HISTOGRAM ON col_time_key WITH 1 BUCKETS;
--#
-- source: t/histograms.test:1598
ANALYZE TABLE t2 UPDATE HISTOGRAM ON col_datetime_key WITH 10 BUCKETS;
--#
-- source: t/histograms.test:1599
ANALYZE TABLE t2 UPDATE HISTOGRAM ON col_datetime WITH 100 BUCKETS;
--#
-- source: t/histograms.test:1600
ANALYZE TABLE t2 UPDATE HISTOGRAM ON col_date_key WITH 2 BUCKETS;
--#
-- source: t/histograms.test:1601
ANALYZE TABLE t2 UPDATE HISTOGRAM ON col_varchar WITH 1023 BUCKETS;
--#
-- source: t/histograms.test:1602
ANALYZE TABLE t2 UPDATE HISTOGRAM ON col_int_key WITH 4 BUCKETS;
--#
-- source: t/histograms.test:1603
ANALYZE TABLE t2 UPDATE HISTOGRAM ON col_time WITH 4 BUCKETS;
--#
-- source: t/histograms.test:1605
SELECT  STD( OUTR . pk ) AS x
FROM t2 AS OUTR2 LEFT JOIN t2 AS OUTR
ON ( OUTR2 . col_datetime_key >= OUTR . col_datetime_key )
WHERE OUTR . col_int IN (
SELECT DISTINCT INNR . col_int_key AS y
FROM t1 AS INNR2 LEFT JOIN t1 AS INNR
ON ( INNR2 . col_varchar_key > INNR . col_varchar_key )
WHERE INNR . col_varchar_key IS NOT NULL
AND NOT OUTR . pk <> 7  )
AND OUTR . col_varchar_key IS NULL
HAVING x <= 3
ORDER BY OUTR . pk , OUTR . pk;
--#
-- source: t/histograms.test:1624
SELECT schema_name, table_name, column_name,
       JSON_REMOVE(histogram, '$."last-updated"')
FROM information_schema.COLUMN_STATISTICS WHERE table_name = 't2' and column_name = 'col_datetime';
--#
-- source: t/histograms.test:1629
SET @@SESSION.sql_mode=DEFAULT;
--#
-- source: t/histograms.test:1634
CREATE TABLE t1 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) DEFAULT NULL,
  col_int_key int(11) GENERATED ALWAYS AS ((col_int + col_int)) VIRTUAL,
  col_date date DEFAULT NULL,
  col_date_key date GENERATED ALWAYS AS ((col_date + interval 30 day)) VIRTUAL,
  col_datetime datetime DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_datetime_key datetime GENERATED ALWAYS AS (addtime(col_datetime,col_time)) VIRTUAL,
  col_time_key time GENERATED ALWAYS AS (addtime(col_datetime,col_time)) VIRTUAL,
  col_varchar varchar(1) DEFAULT NULL,
  col_varchar_key varchar(2) GENERATED ALWAYS AS (concat(col_varchar,col_varchar)) VIRTUAL,
  PRIMARY KEY (pk),
  KEY col_date_key (col_date_key) /*!80000 INVISIBLE */
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1649
INSERT INTO t1 (pk, col_int, col_date, col_datetime, col_time, col_varchar) VALUES
(10,3,'2007-02-04','2006-02-10 18:41:38',NULL,'t'),
(11,48,'1900-01-01','2009-02-16 14:58:58',NULL,'d'),
(12,8,'2001-03-14','2007-08-14 00:00:00','23:28:51','h'),
(13,9,NULL,'1900-01-01 00:00:00',NULL,NULL),
(14,2,'2008-10-05',NULL,'20:31:20','f'),
(15,0,'2001-11-25','2008-12-03 06:59:23','21:39:14','l'),
(16,205,'2003-01-27','2008-10-04 00:00:00','02:10:00','g'),
(17,NULL,'2008-08-08','2009-07-07 07:00:21','02:03:54','v'),
(18,3,'2006-07-03','2001-04-15 00:00:00','22:37:33',NULL),
(19,3,'2002-11-21','2007-07-08 04:01:58','12:17:48','m');
--#
-- source: t/histograms.test:1660
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col_datetime_key WITH 1023 BUCKETS;
--#
-- source: t/histograms.test:1661
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col_int WITH 1000 BUCKETS;
--#
-- source: t/histograms.test:1662
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col_time_key WITH 2 BUCKETS;
--#
-- source: t/histograms.test:1663
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col_datetime WITH 1023 BUCKETS;
--#
-- source: t/histograms.test:1664
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col_time WITH 80 BUCKETS;
--#
-- source: t/histograms.test:1665
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col_int_key WITH 80 BUCKETS;
--#
-- source: t/histograms.test:1667
CREATE TABLE t2 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) DEFAULT NULL,
  col_int_key int(11) GENERATED ALWAYS AS ((col_int + col_int)) VIRTUAL,
  col_date date DEFAULT NULL,
  col_date_key date GENERATED ALWAYS AS ((col_date + interval 30 day)) VIRTUAL,
  col_datetime datetime DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_datetime_key datetime GENERATED ALWAYS AS (addtime(col_datetime,col_time)) VIRTUAL,
  col_time_key time GENERATED ALWAYS AS (addtime(col_datetime,col_time)) VIRTUAL,
  col_varchar varchar(1) DEFAULT NULL,
  col_varchar_key varchar(2) GENERATED ALWAYS AS (concat(col_varchar,col_varchar)) VIRTUAL,
  PRIMARY KEY (pk),
  KEY col_date_key (col_date_key)
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/histograms.test:1682
INSERT INTO t2 (pk, col_int, col_date, col_datetime, col_time, col_varchar) VALUES
(10,7,'2006-03-07','2008-03-04 06:14:13','13:08:22','b'),
(11,8,'2001-10-15','2001-03-17 00:00:00','12:54:48','m'),
(12,NULL,'1900-01-01','2009-02-21 11:35:50','00:00:00','i'),
(13,0,NULL,'1900-01-01 00:00:00','20:56:23','w'),
(14,1,'2009-04-05','1900-01-01 00:00:00','04:25:03','m'),
(15,NULL,'2001-03-19','2001-04-12 00:00:00','00:00:00','q'),
(16,9,'2009-12-08','2001-12-04 20:21:01','00:00:00','k'),
(17,9,'2005-02-09','2001-05-27 08:41:01','00:58:58','l'),
(18,1,'2004-05-25','2004-09-18 00:00:00','18:39:28','c'),
(19,1,'2005-01-17','2002-09-12 11:18:48','19:47:45','d'),
(20,3,'2003-08-28','1900-01-01 00:00:00','05:20:00','k'),
(21,7,'2006-10-11','2003-10-28 03:31:02','11:43:03','a'),
(22,4,'1900-01-01','2001-08-22 10:20:09','02:38:39','p'),
(23,NULL,'1900-01-01','2008-04-24 00:00:00','05:34:27','o'),
(24,4,'2005-08-18','2006-11-10 10:08:49','11:13:16','e'),
(25,1,'2007-03-12','2007-10-16 00:00:00','00:00:00','n'),
(26,6,'2000-11-18','2009-05-27 12:25:07','08:56:42','t'),
(27,5,'2001-03-03',NULL,'03:20:29','u'),
(28,4,'2003-09-11','2001-09-10 18:10:10',NULL,'f'),
(29,1,'2007-06-17','1900-01-01 00:00:00',NULL,'t'),
(30,5,'2008-09-11','2004-06-07 23:17:09','10:39:48','k'),
(31,NULL,'2008-05-03','2007-06-09 02:05:46','00:00:00','m'),
(32,4,'2009-09-07','2000-07-03 00:00:00','10:52:33','y'),
(33,4,'2005-12-15','2001-04-15 14:12:38','21:41:45','m'),
(34,203,'2005-05-10','2007-04-12 13:29:59',NULL,'x'),
(35,9,'2008-01-22','2002-03-24 01:35:46','08:33:38',NULL),
(36,7,'2005-10-23','2001-12-27 07:56:29','19:27:01','q'),
(37,NULL,'2005-11-01','2002-06-08 09:04:13','09:31:22','f'),
(38,NULL,NULL,'2002-02-05 12:54:23','17:16:58','t'),
(39,0,'2005-06-25','2009-09-19 00:00:00','16:44:24','x'),
(40,1,'2005-12-09','2006-12-18 02:43:37','05:22:56','s'),
(41,5,'2006-06-28','2002-10-18 00:00:00','13:32:21','i'),
(42,NULL,'2002-03-16','2004-08-03 22:46:02','15:59:32','l'),
(43,6,'2006-07-20','1900-01-01 00:00:00','07:19:58','t'),
(44,7,'1900-01-01','2006-11-15 05:00:37','12:50:41','b'),
(45,NULL,'2002-09-13','2005-01-21 07:18:44','04:38:11','h'),
(46,6,'2002-08-17','1900-01-01 00:00:00','20:25:46',NULL),
(47,9,NULL,'2002-09-22 01:36:27','00:00:00',NULL),
(48,5,'2007-12-08','2003-04-22 16:42:22','10:53:24',NULL),
(49,1,'2008-07-05','2000-10-18 08:28:55','06:16:28','x');
--#
-- source: t/histograms.test:1724
ANALYZE TABLE t2 UPDATE HISTOGRAM ON col_datetime_key WITH 100 BUCKETS;
--#
-- source: t/histograms.test:1725
ANALYZE TABLE t2 UPDATE HISTOGRAM ON col_varchar WITH 60 BUCKETS;
--#
-- source: t/histograms.test:1727
ANALYZE TABLE t2 UPDATE HISTOGRAM ON col_datetime WITH 4 BUCKETS;
--#
-- source: t/histograms.test:1728
ANALYZE TABLE t2 UPDATE HISTOGRAM ON col_varchar_key WITH 2 BUCKETS;
--#
-- source: t/histograms.test:1730
ANALYZE TABLE t2 UPDATE HISTOGRAM ON col_time WITH 10 BUCKETS;
--#
-- source: t/histograms.test:1731
ANALYZE TABLE t2 UPDATE HISTOGRAM ON col_date WITH 2 BUCKETS;
--#
-- source: t/histograms.test:1732
ANALYZE TABLE t2 UPDATE HISTOGRAM ON col_time_key WITH 10 BUCKETS;
--#
-- source: t/histograms.test:1733
CREATE OR REPLACE VIEW view_AA AS SELECT * FROM t1;
--#
-- source: t/histograms.test:1734
CREATE OR REPLACE VIEW view_CC AS SELECT * FROM t2;
--#
-- source: t/histograms.test:1736
SELECT LEFT(col_varchar_key, 1) AS field1 FROM view_AA WHERE ( pk, NULL ) IN
(  SELECT col_int AS subfield11, pk AS subfield12 FROM view_CC WHERE ( col_datetime, col_date_key, col_varchar_key ) IN
 (  SELECT col_time_key AS subfield21, pk AS subfield22, col_time_key AS subfield23 FROM t1 WHERE col_varchar != col_varchar_key    )
 ORDER BY subfield12   ) OR col_int IS NOT NULL  ORDER BY field1 LIMIT 10 OFFSET 25;
--#
-- source: t/histograms.test:1741
DROP VIEW view_AA, view_CC;
--#
-- source: t/histograms.test:1747
CREATE TABLE t1 (col1 TIME, col2 DATE);
--#
-- source: t/histograms.test:1748
INSERT INTO t1 VALUES ("00:00:00", "2017-01-01");
--#
-- source: t/histograms.test:1749
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1, col2 WITH 8 BUCKETS;
--#
-- source: t/histograms.test:1751
EXPLAIN SELECT * FROM t1 WHERE col1 < "";
--#
-- source: t/histograms.test:1753
EXPLAIN SELECT * FROM t1 WHERE col2 < "";
--#
-- source: t/histograms.test:1757
INSERT INTO tbl_int VALUES (1), (2), (2), (2), (3), (6), (8), (8), (NULL), (NULL);
--#
-- source: t/histograms.test:1765
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 0;
--#
-- source: t/histograms.test:1767
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 1;
--#
-- source: t/histograms.test:1768
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 1;
--#
-- source: t/histograms.test:1769
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 2;
--#
-- source: t/histograms.test:1770
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 2;
--#
-- source: t/histograms.test:1771
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 3;
--#
-- source: t/histograms.test:1772
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 3;
--#
-- source: t/histograms.test:1773
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 4;
--#
-- source: t/histograms.test:1774
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 4;
--#
-- source: t/histograms.test:1775
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 5;
--#
-- source: t/histograms.test:1776
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 5;
--#
-- source: t/histograms.test:1777
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 6;
--#
-- source: t/histograms.test:1778
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 6;
--#
-- source: t/histograms.test:1779
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 7;
--#
-- source: t/histograms.test:1780
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 7;
--#
-- source: t/histograms.test:1781
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 8;
--#
-- source: t/histograms.test:1783
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 > 9;
--#
-- source: t/histograms.test:1784
EXPLAIN SELECT * FROM tbl_int WHERE col1 > 9;
--#
-- source: t/histograms.test:1785
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 0;
--#
-- source: t/histograms.test:1786
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 0;
--#
-- source: t/histograms.test:1787
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 1;
--#
-- source: t/histograms.test:1788
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 1;
--#
-- source: t/histograms.test:1789
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 2;
--#
-- source: t/histograms.test:1790
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 2;
--#
-- source: t/histograms.test:1791
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 3;
--#
-- source: t/histograms.test:1792
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 3;
--#
-- source: t/histograms.test:1793
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 4;
--#
-- source: t/histograms.test:1794
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 4;
--#
-- source: t/histograms.test:1795
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 5;
--#
-- source: t/histograms.test:1796
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 5;
--#
-- source: t/histograms.test:1797
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 6;
--#
-- source: t/histograms.test:1799
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 7;
--#
-- source: t/histograms.test:1800
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 7;
--#
-- source: t/histograms.test:1801
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 8;
--#
-- source: t/histograms.test:1802
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 8;
--#
-- source: t/histograms.test:1803
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 >= 9;
--#
-- source: t/histograms.test:1804
EXPLAIN SELECT * FROM tbl_int WHERE col1 >= 9;
--#
-- source: t/histograms.test:1805
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 0;
--#
-- source: t/histograms.test:1806
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 0;
--#
-- source: t/histograms.test:1807
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 1;
--#
-- source: t/histograms.test:1808
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 1;
--#
-- source: t/histograms.test:1809
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 2;
--#
-- source: t/histograms.test:1810
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 2;
--#
-- source: t/histograms.test:1811
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 3;
--#
-- source: t/histograms.test:1812
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 3;
--#
-- source: t/histograms.test:1813
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 4;
--#
-- source: t/histograms.test:1814
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 4;
--#
-- source: t/histograms.test:1815
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 5;
--#
-- source: t/histograms.test:1816
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 5;
--#
-- source: t/histograms.test:1817
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 6;
--#
-- source: t/histograms.test:1818
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 6;
--#
-- source: t/histograms.test:1819
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 7;
--#
-- source: t/histograms.test:1820
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 7;
--#
-- source: t/histograms.test:1821
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 8;
--#
-- source: t/histograms.test:1822
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 8;
--#
-- source: t/histograms.test:1823
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 = 9;
--#
-- source: t/histograms.test:1824
EXPLAIN SELECT * FROM tbl_int WHERE col1 = 9;
--#
-- source: t/histograms.test:1825
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 0;
--#
-- source: t/histograms.test:1826
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 0;
--#
-- source: t/histograms.test:1827
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 1;
--#
-- source: t/histograms.test:1828
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 1;
--#
-- source: t/histograms.test:1829
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 2;
--#
-- source: t/histograms.test:1830
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 2;
--#
-- source: t/histograms.test:1831
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 3;
--#
-- source: t/histograms.test:1832
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 3;
--#
-- source: t/histograms.test:1833
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 4;
--#
-- source: t/histograms.test:1834
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 4;
--#
-- source: t/histograms.test:1835
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 5;
--#
-- source: t/histograms.test:1836
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 5;
--#
-- source: t/histograms.test:1837
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 6;
--#
-- source: t/histograms.test:1838
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 6;
--#
-- source: t/histograms.test:1839
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 7;
--#
-- source: t/histograms.test:1840
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 7;
--#
-- source: t/histograms.test:1841
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 8;
--#
-- source: t/histograms.test:1842
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 8;
--#
-- source: t/histograms.test:1843
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <= 9;
--#
-- source: t/histograms.test:1844
EXPLAIN SELECT * FROM tbl_int WHERE col1 <= 9;
--#
-- source: t/histograms.test:1845
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 0;
--#
-- source: t/histograms.test:1847
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 1;
--#
-- source: t/histograms.test:1848
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 1;
--#
-- source: t/histograms.test:1849
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 2;
--#
-- source: t/histograms.test:1850
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 2;
--#
-- source: t/histograms.test:1851
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 3;
--#
-- source: t/histograms.test:1852
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 3;
--#
-- source: t/histograms.test:1853
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 4;
--#
-- source: t/histograms.test:1854
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 4;
--#
-- source: t/histograms.test:1855
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 5;
--#
-- source: t/histograms.test:1856
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 5;
--#
-- source: t/histograms.test:1857
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 6;
--#
-- source: t/histograms.test:1858
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 6;
--#
-- source: t/histograms.test:1859
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 7;
--#
-- source: t/histograms.test:1860
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 7;
--#
-- source: t/histograms.test:1861
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 8;
--#
-- source: t/histograms.test:1862
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 8;
--#
-- source: t/histograms.test:1863
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 < 9;
--#
-- source: t/histograms.test:1864
EXPLAIN SELECT * FROM tbl_int WHERE col1 < 9;
--#
-- source: t/histograms.test:1865
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 0;
--#
-- source: t/histograms.test:1866
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 0;
--#
-- source: t/histograms.test:1867
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 1;
--#
-- source: t/histograms.test:1868
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 1;
--#
-- source: t/histograms.test:1869
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 2;
--#
-- source: t/histograms.test:1870
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 2;
--#
-- source: t/histograms.test:1871
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 3;
--#
-- source: t/histograms.test:1872
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 3;
--#
-- source: t/histograms.test:1873
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 4;
--#
-- source: t/histograms.test:1874
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 4;
--#
-- source: t/histograms.test:1875
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 5;
--#
-- source: t/histograms.test:1876
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 5;
--#
-- source: t/histograms.test:1877
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 6;
--#
-- source: t/histograms.test:1878
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 6;
--#
-- source: t/histograms.test:1879
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 7;
--#
-- source: t/histograms.test:1880
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 7;
--#
-- source: t/histograms.test:1881
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 8;
--#
-- source: t/histograms.test:1883
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 <> 9;
--#
-- source: t/histograms.test:1884
EXPLAIN SELECT * FROM tbl_int WHERE col1 <> 9;
--#
-- source: t/histograms.test:1885
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 0;
--#
-- source: t/histograms.test:1887
SET @const = 0;
--#
-- source: t/histograms.test:1888
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN @const AND @const;
--#
-- source: t/histograms.test:1889
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 1;
--#
-- source: t/histograms.test:1890
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 0 AND 1;
--#
-- source: t/histograms.test:1891
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 2;
--#
-- source: t/histograms.test:1892
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 0 AND 2;
--#
-- source: t/histograms.test:1893
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 3;
--#
-- source: t/histograms.test:1894
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 0 AND 3;
--#
-- source: t/histograms.test:1895
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 4;
--#
-- source: t/histograms.test:1896
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 0 AND 4;
--#
-- source: t/histograms.test:1897
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 5;
--#
-- source: t/histograms.test:1898
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 0 AND 5;
--#
-- source: t/histograms.test:1899
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 6;
--#
-- source: t/histograms.test:1900
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 0 AND 6;
--#
-- source: t/histograms.test:1901
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 7;
--#
-- source: t/histograms.test:1902
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 0 AND 7;
--#
-- source: t/histograms.test:1903
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 8;
--#
-- source: t/histograms.test:1904
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 0 AND 8;
--#
-- source: t/histograms.test:1905
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 0 AND 9;
--#
-- source: t/histograms.test:1906
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 0 AND 9;
--#
-- source: t/histograms.test:1909
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 1 AND 9;
--#
-- source: t/histograms.test:1910
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 1 AND 9;
--#
-- source: t/histograms.test:1911
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 2 AND 9;
--#
-- source: t/histograms.test:1912
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 2 AND 9;
--#
-- source: t/histograms.test:1913
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 3 AND 9;
--#
-- source: t/histograms.test:1914
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 3 AND 9;
--#
-- source: t/histograms.test:1915
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 4 AND 9;
--#
-- source: t/histograms.test:1916
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 4 AND 9;
--#
-- source: t/histograms.test:1917
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 5 AND 9;
--#
-- source: t/histograms.test:1918
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 5 AND 9;
--#
-- source: t/histograms.test:1919
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 6 AND 9;
--#
-- source: t/histograms.test:1920
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 6 AND 9;
--#
-- source: t/histograms.test:1921
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 7 AND 9;
--#
-- source: t/histograms.test:1922
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 7 AND 9;
--#
-- source: t/histograms.test:1923
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 8 AND 9;
--#
-- source: t/histograms.test:1924
EXPLAIN SELECT * FROM tbl_int WHERE col1 BETWEEN 8 AND 9;
--#
-- source: t/histograms.test:1925
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 BETWEEN 9 AND 9;
--#
-- source: t/histograms.test:1927
SET @const = 9;
--#
-- source: t/histograms.test:1929
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (0,1,2,3,4,5,6,7,8,9);
--#
-- source: t/histograms.test:1930
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (0,1,2,3,4,5,6,7,8,9);
--#
-- source: t/histograms.test:1931
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (2,3,4,5,6,7,8,9);
--#
-- source: t/histograms.test:1932
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (2,3,4,5,6,7,8,9);
--#
-- source: t/histograms.test:1933
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (3,4,5,6,7,8,9);
--#
-- source: t/histograms.test:1934
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (3,4,5,6,7,8,9);
--#
-- source: t/histograms.test:1935
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (4,5,6,7,8,9);
--#
-- source: t/histograms.test:1936
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (4,5,6,7,8,9);
--#
-- source: t/histograms.test:1937
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (5,6,7,8,9);
--#
-- source: t/histograms.test:1938
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (5,6,7,8,9);
--#
-- source: t/histograms.test:1939
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (6,7,8,9);
--#
-- source: t/histograms.test:1940
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (6,7,8,9);
--#
-- source: t/histograms.test:1941
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (7,8,9);
--#
-- source: t/histograms.test:1942
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (7,8,9);
--#
-- source: t/histograms.test:1943
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (8,9);
--#
-- source: t/histograms.test:1944
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (8,9);
--#
-- source: t/histograms.test:1945
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (9);
--#
-- source: t/histograms.test:1946
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (9);
--#
-- source: t/histograms.test:1947
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (1,3,5,7);
--#
-- source: t/histograms.test:1948
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (1,3,5,7);
--#
-- source: t/histograms.test:1949
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (2,4,6,8);
--#
-- source: t/histograms.test:1950
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (2,4,6,8);
--#
-- source: t/histograms.test:1951
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (2,5,6);
--#
-- source: t/histograms.test:1952
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (2,5,6);
--#
-- source: t/histograms.test:1953
SELECT COUNT(*)/10.0 FROM tbl_int WHERE col1 IN (9,10,11,12,13);
--#
-- source: t/histograms.test:1954
EXPLAIN SELECT * FROM tbl_int WHERE col1 IN (9,10,11,12,13);
--#
-- source: t/histograms.test:1958
CREATE TABLE tbl_float (col double);
--#
-- source: t/histograms.test:1959
INSERT INTO tbl_float VALUES (0.1), (0.2), (0.3), (0.3), (0.4), (0.5), (0.5),
                             (0.8), (NULL), (NULL);
--#
-- source: t/histograms.test:1961
ANALYZE TABLE tbl_float;
--#
-- source: t/histograms.test:1962
ANALYZE TABLE tbl_float UPDATE HISTOGRAM ON col WITH 4 BUCKETS;
--#
-- source: t/histograms.test:1968
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.0;
--#
-- source: t/histograms.test:1969
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.0;
--#
-- source: t/histograms.test:1970
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.1;
--#
-- source: t/histograms.test:1971
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.1;
--#
-- source: t/histograms.test:1972
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.2;
--#
-- source: t/histograms.test:1973
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.2;
--#
-- source: t/histograms.test:1974
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.3;
--#
-- source: t/histograms.test:1975
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.3;
--#
-- source: t/histograms.test:1976
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.4;
--#
-- source: t/histograms.test:1977
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.4;
--#
-- source: t/histograms.test:1978
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.5;
--#
-- source: t/histograms.test:1979
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.5;
--#
-- source: t/histograms.test:1980
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.6;
--#
-- source: t/histograms.test:1981
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.6;
--#
-- source: t/histograms.test:1982
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.7;
--#
-- source: t/histograms.test:1983
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.7;
--#
-- source: t/histograms.test:1984
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.8;
--#
-- source: t/histograms.test:1985
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.8;
--#
-- source: t/histograms.test:1986
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col > 0.9;
--#
-- source: t/histograms.test:1987
EXPLAIN SELECT * FROM tbl_float WHERE col > 0.9;
--#
-- source: t/histograms.test:1988
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.0;
--#
-- source: t/histograms.test:1989
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.0;
--#
-- source: t/histograms.test:1990
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.1;
--#
-- source: t/histograms.test:1991
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.1;
--#
-- source: t/histograms.test:1992
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.2;
--#
-- source: t/histograms.test:1993
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.2;
--#
-- source: t/histograms.test:1994
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.3;
--#
-- source: t/histograms.test:1995
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.3;
--#
-- source: t/histograms.test:1996
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.4;
--#
-- source: t/histograms.test:1997
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.4;
--#
-- source: t/histograms.test:1998
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.5;
--#
-- source: t/histograms.test:1999
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.5;
--#
-- source: t/histograms.test:2000
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.6;
--#
-- source: t/histograms.test:2001
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.6;
--#
-- source: t/histograms.test:2002
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.7;
--#
-- source: t/histograms.test:2003
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.7;
--#
-- source: t/histograms.test:2004
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.8;
--#
-- source: t/histograms.test:2005
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.8;
--#
-- source: t/histograms.test:2006
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col >= 0.9;
--#
-- source: t/histograms.test:2007
EXPLAIN SELECT * FROM tbl_float WHERE col >= 0.9;
--#
-- source: t/histograms.test:2008
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.0;
--#
-- source: t/histograms.test:2009
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.0;
--#
-- source: t/histograms.test:2010
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.1;
--#
-- source: t/histograms.test:2011
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.1;
--#
-- source: t/histograms.test:2012
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.2;
--#
-- source: t/histograms.test:2013
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.2;
--#
-- source: t/histograms.test:2014
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.3;
--#
-- source: t/histograms.test:2015
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.3;
--#
-- source: t/histograms.test:2016
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.4;
--#
-- source: t/histograms.test:2017
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.4;
--#
-- source: t/histograms.test:2018
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.5;
--#
-- source: t/histograms.test:2019
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.5;
--#
-- source: t/histograms.test:2020
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.6;
--#
-- source: t/histograms.test:2021
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.6;
--#
-- source: t/histograms.test:2022
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.7;
--#
-- source: t/histograms.test:2023
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.7;
--#
-- source: t/histograms.test:2024
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.8;
--#
-- source: t/histograms.test:2025
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.8;
--#
-- source: t/histograms.test:2026
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col = 0.9;
--#
-- source: t/histograms.test:2027
EXPLAIN SELECT * FROM tbl_float WHERE col = 0.9;
--#
-- source: t/histograms.test:2028
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.0;
--#
-- source: t/histograms.test:2029
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.0;
--#
-- source: t/histograms.test:2030
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.1;
--#
-- source: t/histograms.test:2031
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.1;
--#
-- source: t/histograms.test:2032
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.2;
--#
-- source: t/histograms.test:2033
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.2;
--#
-- source: t/histograms.test:2034
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.3;
--#
-- source: t/histograms.test:2035
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.3;
--#
-- source: t/histograms.test:2036
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.4;
--#
-- source: t/histograms.test:2037
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.4;
--#
-- source: t/histograms.test:2038
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.5;
--#
-- source: t/histograms.test:2039
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.5;
--#
-- source: t/histograms.test:2040
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.6;
--#
-- source: t/histograms.test:2041
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.6;
--#
-- source: t/histograms.test:2042
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.7;
--#
-- source: t/histograms.test:2043
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.7;
--#
-- source: t/histograms.test:2044
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.8;
--#
-- source: t/histograms.test:2045
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.8;
--#
-- source: t/histograms.test:2046
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <= 0.9;
--#
-- source: t/histograms.test:2047
EXPLAIN SELECT * FROM tbl_float WHERE col <= 0.9;
--#
-- source: t/histograms.test:2048
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.0;
--#
-- source: t/histograms.test:2049
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.0;
--#
-- source: t/histograms.test:2050
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.1;
--#
-- source: t/histograms.test:2051
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.1;
--#
-- source: t/histograms.test:2052
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.2;
--#
-- source: t/histograms.test:2053
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.2;
--#
-- source: t/histograms.test:2054
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.3;
--#
-- source: t/histograms.test:2055
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.3;
--#
-- source: t/histograms.test:2056
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.4;
--#
-- source: t/histograms.test:2057
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.4;
--#
-- source: t/histograms.test:2058
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.5;
--#
-- source: t/histograms.test:2059
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.5;
--#
-- source: t/histograms.test:2060
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.6;
--#
-- source: t/histograms.test:2061
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.6;
--#
-- source: t/histograms.test:2062
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.7;
--#
-- source: t/histograms.test:2063
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.7;
--#
-- source: t/histograms.test:2064
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.8;
--#
-- source: t/histograms.test:2065
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.8;
--#
-- source: t/histograms.test:2066
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col < 0.9;
--#
-- source: t/histograms.test:2067
EXPLAIN SELECT * FROM tbl_float WHERE col < 0.9;
--#
-- source: t/histograms.test:2068
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.0;
--#
-- source: t/histograms.test:2069
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.0;
--#
-- source: t/histograms.test:2070
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.1;
--#
-- source: t/histograms.test:2071
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.1;
--#
-- source: t/histograms.test:2072
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.2;
--#
-- source: t/histograms.test:2073
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.2;
--#
-- source: t/histograms.test:2074
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.3;
--#
-- source: t/histograms.test:2075
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.3;
--#
-- source: t/histograms.test:2076
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.4;
--#
-- source: t/histograms.test:2077
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.4;
--#
-- source: t/histograms.test:2078
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.5;
--#
-- source: t/histograms.test:2079
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.5;
--#
-- source: t/histograms.test:2080
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.6;
--#
-- source: t/histograms.test:2081
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.6;
--#
-- source: t/histograms.test:2082
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.7;
--#
-- source: t/histograms.test:2083
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.7;
--#
-- source: t/histograms.test:2084
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.8;
--#
-- source: t/histograms.test:2085
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.8;
--#
-- source: t/histograms.test:2086
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col <> 0.9;
--#
-- source: t/histograms.test:2087
EXPLAIN SELECT * FROM tbl_float WHERE col <> 0.9;
--#
-- source: t/histograms.test:2088
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.0;
--#
-- source: t/histograms.test:2090
SET @const = 0.0e0;
--#
-- source: t/histograms.test:2091
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN @const AND @const;
--#
-- source: t/histograms.test:2092
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.1;
--#
-- source: t/histograms.test:2093
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.0 AND 0.1;
--#
-- source: t/histograms.test:2094
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.2;
--#
-- source: t/histograms.test:2095
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.0 AND 0.2;
--#
-- source: t/histograms.test:2096
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.3;
--#
-- source: t/histograms.test:2097
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.0 AND 0.3;
--#
-- source: t/histograms.test:2098
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.4;
--#
-- source: t/histograms.test:2099
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.0 AND 0.4;
--#
-- source: t/histograms.test:2100
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.5;
--#
-- source: t/histograms.test:2101
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.0 AND 0.5;
--#
-- source: t/histograms.test:2102
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.6;
--#
-- source: t/histograms.test:2103
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.0 AND 0.6;
--#
-- source: t/histograms.test:2104
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.7;
--#
-- source: t/histograms.test:2105
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.0 AND 0.7;
--#
-- source: t/histograms.test:2106
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.8;
--#
-- source: t/histograms.test:2107
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.0 AND 0.8;
--#
-- source: t/histograms.test:2108
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.0 AND 0.9;
--#
-- source: t/histograms.test:2109
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.0 AND 0.9;
--#
-- source: t/histograms.test:2112
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.1 AND 0.9;
--#
-- source: t/histograms.test:2113
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.1 AND 0.9;
--#
-- source: t/histograms.test:2114
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.2 AND 0.9;
--#
-- source: t/histograms.test:2115
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.2 AND 0.9;
--#
-- source: t/histograms.test:2116
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.3 AND 0.9;
--#
-- source: t/histograms.test:2117
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.3 AND 0.9;
--#
-- source: t/histograms.test:2118
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.4 AND 0.9;
--#
-- source: t/histograms.test:2119
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.4 AND 0.9;
--#
-- source: t/histograms.test:2120
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.5 AND 0.9;
--#
-- source: t/histograms.test:2121
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.5 AND 0.9;
--#
-- source: t/histograms.test:2122
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.6 AND 0.9;
--#
-- source: t/histograms.test:2123
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.6 AND 0.9;
--#
-- source: t/histograms.test:2124
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.7 AND 0.9;
--#
-- source: t/histograms.test:2125
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.7 AND 0.9;
--#
-- source: t/histograms.test:2126
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.8 AND 0.9;
--#
-- source: t/histograms.test:2127
EXPLAIN SELECT * FROM tbl_float WHERE col BETWEEN 0.8 AND 0.9;
--#
-- source: t/histograms.test:2128
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col BETWEEN 0.9 AND 0.9;
--#
-- source: t/histograms.test:2130
SET @const = 0.9;
--#
-- source: t/histograms.test:2132
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2133
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2134
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2135
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2136
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.3,0.4,0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2137
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.3,0.4,0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2138
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.4,0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2139
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.4,0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2140
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2141
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.5,0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2142
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2143
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.6,0.7,0.8,0.9);
--#
-- source: t/histograms.test:2144
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.7,0.8,0.9);
--#
-- source: t/histograms.test:2145
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.7,0.8,0.9);
--#
-- source: t/histograms.test:2146
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.8,0.9);
--#
-- source: t/histograms.test:2147
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.8,0.9);
--#
-- source: t/histograms.test:2148
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.9);
--#
-- source: t/histograms.test:2149
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.9);
--#
-- source: t/histograms.test:2150
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.1,0.3,0.5,0.7);
--#
-- source: t/histograms.test:2151
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.1,0.3,0.5,0.7);
--#
-- source: t/histograms.test:2152
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.2,0.4,0.6,0.8);
--#
-- source: t/histograms.test:2153
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.2,0.4,0.6,0.8);
--#
-- source: t/histograms.test:2154
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.2,0.5,0.6);
--#
-- source: t/histograms.test:2155
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.2,0.5,0.6);
--#
-- source: t/histograms.test:2156
SELECT COUNT(*)/10.0 FROM tbl_float WHERE col IN (0.9,1.0,1.1,1.2,1.3);
--#
-- source: t/histograms.test:2157
EXPLAIN SELECT * FROM tbl_float WHERE col IN (0.9,1.0,1.1,1.2,1.3);
--#
-- source: t/histograms.test:2159
DROP TABLE tbl_float;
--#
-- source: t/histograms.test:2161
CREATE TABLE t1 (col1 BIGINT, col2 BIGINT UNSIGNED, col3 DOUBLE);
--#
-- source: t/histograms.test:2162
INSERT INTO t1 VALUES
  (-9223372036854775808, 0, -1.7976931348623157E+308),
  (9223372036854775806, 18446744073709551614, 1.7976931348623155e+308),
  (9223372036854775807, 18446744073709551615, 1.7976931348623157e+308);
--#
-- source: t/histograms.test:2167
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1, col2, col3 WITH 2 BUCKETS;
--#
-- source: t/histograms.test:2169
EXPLAIN SELECT * FROM t1 WHERE col1 < 100;
--#
-- source: t/histograms.test:2170
EXPLAIN SELECT * FROM t1 WHERE col2 < 100;
--#
-- source: t/histograms.test:2171
EXPLAIN SELECT * FROM t1 WHERE col3 < 100;
--#
-- source: t/histograms.test:2181
SET cte_max_recursion_depth = 10000;
--#
-- source: t/histograms.test:2182
INSERT INTO t1 (col1)
WITH RECURSIVE cte (n, val) AS
(
  SELECT 1, CONCAT(SHA2(RAND(),0), SHA2(RAND(),0))
  UNION ALL
  SELECT n + 1, CONCAT(SHA2(RAND(),0), SHA2(RAND(),0)) FROM cte WHERE n < 10000
)
SELECT val FROM cte;
--#
-- source: t/histograms.test:2193
SET histogram_generation_max_mem_size = 1000000;
--#
-- source: t/histograms.test:2196
SELECT
  histogram->>'$."sampling-rate"' < 1.0 AS should_be_true
FROM
  INFORMATION_SCHEMA.COLUMN_STATISTICS;
--#
-- source: t/histograms.test:2201
SET cte_max_recursion_depth = DEFAULT;
--#
-- source: t/histograms.test:2202
SET histogram_generation_max_mem_size = DEFAULT;
--#
-- source: t/histograms.test:2212
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1;
--#
-- source: t/histograms.test:2214
SELECT JSON_EXTRACT(histogram, '$."number-of-buckets-specified"')
FROM INFORMATION_SCHEMA.column_statistics
WHERE table_name = "t1" AND column_name = "col1";
--#
-- source: t/histograms.test:2234
ANALYZE TABLE t1 UPDATE HISTOGRAM ON a WITH 5 BUCKETS;
--#
-- source: t/histograms.test:2247
CREATE TABLE ten (x INT);
--#
-- source: t/histograms.test:2248
INSERT INTO ten VALUES (0), (1), (2), (3), (4), (5), (6), (7), (8), (9);
--#
-- source: t/histograms.test:2250
CREATE TABLE hundred (x INT);
--#
-- source: t/histograms.test:2251
INSERT INTO hundred SELECT 10*ten1.x + ten0.x AS v
FROM ten AS ten1, ten AS ten0 ORDER BY v;
--#
-- source: t/histograms.test:2254
CREATE TABLE ten_thousand (x INT);
--#
-- source: t/histograms.test:2255
INSERT INTO ten_thousand SELECT 100*h1.x + h0.x AS v
FROM hundred AS h1, hundred AS h0 ORDER BY v;
--#
-- source: t/histograms.test:2258
ANALYZE TABLE ten;
--#
-- source: t/histograms.test:2259
ANALYZE TABLE hundred;
--#
-- source: t/histograms.test:2260
ANALYZE TABLE ten_thousand;
--#
-- source: t/histograms.test:2263
EXPLAIN SELECT * FROM ten WHERE x = -1;
--#
-- source: t/histograms.test:2264
EXPLAIN SELECT * FROM hundred WHERE x = -1;
--#
-- source: t/histograms.test:2265
EXPLAIN SELECT * FROM ten_thousand WHERE x = -1;
--#
-- source: t/histograms.test:2268
ANALYZE TABLE ten UPDATE HISTOGRAM ON x;
--#
-- source: t/histograms.test:2270
ANALYZE TABLE hundred UPDATE HISTOGRAM ON x;
--#
-- source: t/histograms.test:2272
ANALYZE TABLE ten_thousand UPDATE HISTOGRAM ON x;
--#
-- source: t/histograms.test:2283
EXPLAIN SELECT * FROM ten_thousand WHERE x < -1;
--#
-- source: t/histograms.test:2284
EXPLAIN SELECT * FROM ten_thousand WHERE x BETWEEN -100 AND -1;
--#
-- source: t/histograms.test:2285
EXPLAIN SELECT * FROM ten_thousand WHERE x IN (-2, -1);
--#
-- source: t/histograms.test:2286
EXPLAIN SELECT * FROM ten_thousand WHERE x IN (1, 2, 3);
--#
-- source: t/histograms.test:2288
DROP TABLE ten;
--#
-- source: t/histograms.test:2289
DROP TABLE hundred;
--#
-- source: t/histograms.test:2290
DROP TABLE ten_thousand;
--#
-- source: t/histograms.test:2298
INSERT INTO t1 VALUES (1),(1),(2),(2),(3),(3),(NULL),(NULL);
--#
-- source: t/histograms.test:2303
EXPLAIN SELECT * FROM t1 WHERE col1 = FLOOR(RAND(0));
--#
-- source: t/histograms.test:2307
EXPLAIN SELECT * FROM t1 WHERE col1 <> FLOOR(RAND(0));
--#
-- source: t/histograms.test:2323
ANALYZE TABLE mysql.t1 UPDATE HISTOGRAM ON x;
--#
-- source: t/histograms.test:2324
DROP TABLE mysql.t1;
--#
-- source: t/histograms.test:2327
CREATE TABLE column_statistics(x INT);
--#
-- source: t/histograms.test:2328
INSERT INTO column_statistics VALUES (1), (2), (3), (4), (5);
--#
-- source: t/histograms.test:2329
ANALYZE TABLE column_statistics;
--#
-- source: t/histograms.test:2330
EXPLAIN SELECT x AS should_filter_33 FROM column_statistics WHERE x > 0;
--#
-- source: t/histograms.test:2333
ANALYZE TABLE column_statistics UPDATE HISTOGRAM ON x;
--#
-- source: t/histograms.test:2334
SELECT COUNT(*) FROM information_schema.column_statistics;
--#
-- source: t/histograms.test:2337
EXPLAIN SELECT x AS should_filter_100 FROM column_statistics WHERE x > 0;
--#
-- source: t/histograms.test:2339
ANALYZE TABLE column_statistics DROP HISTOGRAM on x;
--#
-- source: t/histograms.test:2341
DROP TABLE column_statistics;
--#
-- source: t/histograms_debug.test:16
SELECT COUNT(*) FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'test' AND TABLE_NAME = 't1';
--#
-- source: t/histograms_debug.test:19
SET DEBUG='+d,fail_after_drop_histograms';
--#
-- source: t/histograms_debug.test:28
SET DEBUG='-d,fail_after_drop_histograms';
--#
-- source: t/histograms_debug.test:36
SELECT COUNT(*) FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'test' AND TABLE_NAME = 't1' AND COLUMN_NAME = 'col2';
--#
-- source: t/histograms_debug.test:58
SET DEBUG='+d,fail_after_rename_histograms';
--#
-- source: t/histograms_debug.test:65
SET DEBUG='-d,fail_after_rename_histograms';
--#
-- source: t/histograms_debug.test:74
SET DEBUG='+d,histogram_force_sampling';
--#
-- source: t/histograms_debug.test:76
CREATE TABLE t1 (col1 DOUBLE);
--#
-- source: t/histograms_debug.test:77
INSERT INTO t1 SELECT RAND(1);
--#
-- source: t/histograms_debug.test:78
INSERT INTO t1 SELECT RAND(2) FROM t1;
--#
-- source: t/histograms_debug.test:79
INSERT INTO t1 SELECT RAND(3) FROM t1;
--#
-- source: t/histograms_debug.test:80
INSERT INTO t1 SELECT RAND(4) FROM t1;
--#
-- source: t/histograms_debug.test:81
INSERT INTO t1 SELECT RAND(5) FROM t1;
--#
-- source: t/histograms_debug.test:82
INSERT INTO t1 SELECT RAND(6) FROM t1;
--#
-- source: t/histograms_debug.test:83
INSERT INTO t1 SELECT RAND(7) FROM t1;
--#
-- source: t/histograms_debug.test:84
INSERT INTO t1 SELECT RAND(8) FROM t1;
--#
-- source: t/histograms_debug.test:85
INSERT INTO t1 SELECT RAND(9) FROM t1;
--#
-- source: t/histograms_debug.test:86
INSERT INTO t1 SELECT RAND(10) FROM t1;
--#
-- source: t/histograms_debug.test:93
SET DEBUG='-d,histogram_force_sampling';
--#
-- source: t/histograms_debug.test:104
SET DEBUG='+d,histogram_fail_after_open_table';
--#
-- source: t/histograms_debug.test:108
SET DEBUG='-d,histogram_fail_after_open_table';
--#
-- source: t/histograms_debug.test:117
SET DEBUG='+d,histogram_fail_during_lock_for_write';
--#
-- source: t/histograms_debug.test:124
SET DEBUG='-d,histogram_fail_during_lock_for_write';
--#
-- source: t/histograms_debug.test:139
SET DEBUG_SYNC='store_histogram_after_write_lock SIGNAL histogram_1_waiting WAIT_FOR continue_store_histogram';
--#
-- source: t/histograms_debug.test:148
SET DEBUG_SYNC='now WAIT_FOR histogram_1_waiting';
--#
-- source: t/histograms_debug.test:149
SELECT OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, COLUMN_NAME
  FROM performance_schema.metadata_locks
  WHERE LOCK_TYPE = "EXCLUSIVE"
    AND OBJECT_TYPE = "COLUMN STATISTICS"
  ORDER BY OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, COLUMN_NAME;
--#
-- source: t/histograms_debug.test:160
SET DEBUG_SYNC='mdl_acquire_lock_wait SIGNAL histogram_2_lock_waiting';
--#
-- source: t/histograms_debug.test:167
SET DEBUG_SYNC='now WAIT_FOR histogram_2_lock_waiting';
--#
-- source: t/histograms_debug.test:168
SELECT OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, INDEX_NAME
  FROM performance_schema.events_waits_current
  WHERE OBJECT_TYPE = "COLUMN STATISTICS"
  ORDER BY OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, INDEX_NAME;
--#
-- source: t/histograms_debug.test:175
SET DEBUG_SYNC='now SIGNAL continue_store_histogram';
--#
-- source: t/histograms_debug.test:193
CREATE TABLE t1(col1 INT);
--#
-- source: t/histograms_debug.test:196
INSERT INTO t1 (col1) VALUES (1);
--#
-- source: t/histograms_debug.test:197
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1 WITH 16 BUCKETS;
--#
-- source: t/histograms_debug.test:212
CREATE TABLE mysqltest.t1 (i INT);
--#
-- source: t/histograms_debug.test:213
INSERT INTO mysqltest.t1 VALUES (1), (2), (3);
--#
-- source: t/histograms_debug.test:214
ANALYZE TABLE mysqltest.t1 UPDATE HISTOGRAM ON i WITH 10 BUCKETS;
--#
-- source: t/histograms_debug.test:215
CREATE TABLE mysqltest.t2 (j INT);
--#
-- source: t/histograms_debug.test:217
SET DEBUG_SYNC = 'rm_table_no_locks_before_binlog SIGNAL drop_waiting WAIT_FOR drop_resume';
--#
-- source: t/histograms_debug.test:224
SET DEBUG_SYNC = 'now WAIT_FOR drop_waiting';
--#
-- source: t/histograms_debug.test:225
SELECT object_type, object_schema, object_name, column_name, lock_type
  FROM performance_schema.metadata_locks
  WHERE object_schema = "mysqltest"
  ORDER BY object_type, object_schema, object_name, column_name, lock_type;
--#
-- source: t/histograms_debug.test:238
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" and
        info = "ANALYZE TABLE mysqltest.t1 DROP HISTOGRAM ON i";
--#
-- source: t/histograms_debug.test:244
SET DEBUG_SYNC = 'now SIGNAL drop_resume';
--#
-- source: t/histograms_debug.test:262
SET DEBUG_SYNC = 'RESET';
--#
-- source: t/histograms_debug.test:274
CREATE TABLE all_types (
  col_bool BOOLEAN,
  col_bit BIT(4),
  col_tinyint TINYINT,
  col_smallint SMALLINT,
  col_mediumint MEDIUMINT,
  col_integer INTEGER,
  col_bigint BIGINT,
  col_tinyint_unsigned TINYINT UNSIGNED,
  col_smallint_unsigned SMALLINT UNSIGNED,
  col_mediumint_unsigned MEDIUMINT UNSIGNED,
  col_integer_unsigned INTEGER UNSIGNED,
  col_bigint_unsigned BIGINT UNSIGNED,
  col_float FLOAT,
  col_double DOUBLE,
  col_decimal DECIMAL(2, 2),
  col_date DATE,
  col_time TIME,
  col_year YEAR,
  col_datetime DATETIME,
  col_timestamp TIMESTAMP NULL,
  col_char CHAR(255),
  col_varchar VARCHAR(255),
  col_tinytext TINYTEXT,
  col_text TEXT,
  col_mediumtext MEDIUMTEXT,
  col_longtext LONGTEXT,
  col_binary BINARY(255),
  col_varbinary VARBINARY(255),
  col_tinyblob TINYBLOB,
  col_blob BLOB,
  col_mediumblob MEDIUMBLOB,
  col_longblob LONGBLOB,
  col_enum ENUM('zero', 'one', 'two'),
  col_set SET('zero', 'one', 'two')
);
--#
-- source: t/histograms_debug.test:315
INSERT INTO all_types VALUES (
  FALSE,                 
  b'0000',               
  0,                     
  0,                     
  0,                     
  0,                     
  0,                     
  0,                     
  0,                     
  0,                     
  0,                     
  0,                     
  0,                     
  0,                     
  00.00,                 
  '1000-01-01',          
  '00:00:00.000000',     
  1901,                  
  '1000-01-01 00:00:00', 
  '1971-01-01 00:00:00', 
  '0',                   
  '0',                   
  '0',                   
  '0',                   
  '0',                   
  '0',                   
  '0',                   
  '0',                   
  '0',                   
  '0',                   
  '0',                   
  '0',                   
  'zero',                 
  'zero'                  
);
--#
-- source: t/histograms_debug.test:352
INSERT INTO all_types VALUES (
  TRUE,                  
  b'0001',               
  1,                     
  1,                     
  1,                     
  1,                     
  1,                     
  1,                     
  1,                     
  1,                     
  1,                     
  1,                     
  1,                     
  1,                     
  00.01,                 
  '1001-01-01',          
  '00:00:00.000001',     
  1902,                  
  '1001-01-01 00:00:00', 
  '1971-01-01 00:00:01', 
  '1',                   
  '1',                   
  '1',                   
  '1',                   
  '1',                   
  '1',                   
  '1',                   
  '1',                   
  '1',                   
  '1',                   
  '1',                   
  '1',                   
  'one',                 
  'one'                  
);
--#
-- source: t/histograms_debug.test:389
INSERT INTO all_types VALUES (
  TRUE,                  
  b'0010',               
  2,                     
  2,                     
  2,                     
  2,                     
  2,                     
  2,                     
  2,                     
  2,                     
  2,                     
  2,                     
  2,                     
  2,                     
  00.02,                 
  '1002-01-01',          
  '00:00:00.000002',     
  1903,                  
  '1002-01-01 00:00:00', 
  '1971-01-01 00:00:02', 
  '2',                   
  '2',                   
  '2',                   
  '2',                   
  '2',                   
  '2',                   
  '2',                   
  '2',                   
  '2',                   
  '2',                   
  '2',                   
  '2',                   
  'two',                 
  'two'                  
);
--#
-- source: t/histograms_debug.test:429
ANALYZE TABLE all_types UPDATE HISTOGRAM ON
col_bool,
col_bit,
col_tinyint,
col_smallint,
col_mediumint,
col_integer,
col_bigint,
col_tinyint_unsigned,
col_smallint_unsigned,
col_mediumint_unsigned,
col_integer_unsigned,
col_bigint_unsigned,
col_float,
col_double,
col_decimal,
col_date,
col_time,
col_year,
col_datetime,
col_timestamp,
col_char,
col_varchar,
col_tinytext,
col_text,
col_mediumtext,
col_longtext,
col_binary,
col_varbinary,
col_tinyblob,
col_blob,
col_mediumblob,
col_longblob,
col_enum,
col_set
WITH 4 BUCKETS;
--#
-- source: t/histograms_debug.test:504
SELECT schema_name, table_name, column_name,
JSON_EXTRACT(histogram, '$."histogram-type"') AS should_be_singleton
FROM information_schema.column_statistics;
--#
-- source: t/histograms_debug.test:508
ANALYZE TABLE all_types DROP HISTOGRAM ON
col_bool,
col_bit,
col_tinyint,
col_smallint,
col_mediumint,
col_integer,
col_bigint,
col_tinyint_unsigned,
col_smallint_unsigned,
col_mediumint_unsigned,
col_integer_unsigned,
col_bigint_unsigned,
col_float,
col_double,
col_decimal,
col_date,
col_time,
col_year,
col_datetime,
col_timestamp,
col_char,
col_varchar,
col_tinytext,
col_text,
col_mediumtext,
col_longtext,
col_binary,
col_varbinary,
col_tinyblob,
col_blob,
col_mediumblob,
col_longblob,
col_enum,
col_set;
--#
-- source: t/histograms_debug.test:547
ANALYZE TABLE all_types UPDATE HISTOGRAM ON
col_bool,
col_bit,
col_tinyint,
col_smallint,
col_mediumint,
col_integer,
col_bigint,
col_tinyint_unsigned,
col_smallint_unsigned,
col_mediumint_unsigned,
col_integer_unsigned,
col_bigint_unsigned,
col_float,
col_double,
col_decimal,
col_date,
col_time,
col_year,
col_datetime,
col_timestamp,
col_char,
col_varchar,
col_tinytext,
col_text,
col_mediumtext,
col_longtext,
col_binary,
col_varbinary,
col_tinyblob,
col_blob,
col_mediumblob,
col_longblob,
col_enum,
col_set
WITH 2 BUCKETS;
--#
-- source: t/histograms_debug.test:622
SELECT schema_name, table_name, column_name,
JSON_EXTRACT(histogram, '$."histogram-type"') AS should_be_equiheight
FROM information_schema.column_statistics;
--#
-- source: t/histograms_debug.test:632
CREATE TABLE t(x VARCHAR(8));
--#
-- source: t/histograms_debug.test:638
ANALYZE TABLE t DROP HISTOGRAM ON x;
--#
-- source: t/histograms_debug.test:662
CREATE TABLE t1(x TEXT);
--#
-- source: t/histograms_debug.test:663
INSERT INTO t1 VALUES ("1");
--#
-- source: t/histograms_debug.test:665
SELECT * FROM t1 AS a JOIN t1 AS b ON a.x = REVERSE(1);
--#
-- source: t/histograms_debug.test:672
ANALYZE TABLE t1 UPDATE HISTOGRAM ON i;
--#
-- source: t/host_cache_size_functionality.test:30
SELECT COUNT(@@GLOBAL.Host_Cache_Size);
--#
-- source: t/host_cache_size_functionality.test:33
set @Default_host_cache_size=(select if(if(@@global.max_connections<500,128+@@global.max_connections,128+@@global.max_connections+floor((@@global.max_connections-500)/20))>2000,2000,if(@@global.max_connections<500,128+@@global.max_connections,128+@@global.max_connections+floor((@@global.max_connections-500)/20))));
--#
-- source: t/host_cache_size_functionality.test:35
select @@global.Host_Cache_Size=@Default_host_cache_size;
--#
-- source: t/host_cache_size_functionality.test:52
SELECT @@GLOBAL.Host_Cache_Size;
--#
-- source: t/host_cache_size_functionality.test:66
SET @@local.Host_Cache_Size=1;
--#
-- source: t/host_cache_size_functionality.test:70
SET @@session.Host_Cache_Size=1;
--#
-- source: t/host_cache_size_functionality.test:86
SELECT @@GLOBAL.Host_Cache_Size = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='Host_Cache_Size';
--#
-- source: t/host_cache_size_functionality.test:94
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='Host_Cache_Size';
--#
-- source: t/host_cache_size_functionality.test:103
SELECT @@Host_Cache_Size = @@GLOBAL.Host_Cache_Size;
--#
-- source: t/host_cache_size_functionality.test:107
SELECT COUNT(@@local.Host_Cache_Size);
--#
-- source: t/host_cache_size_functionality.test:111
SELECT COUNT(@@SESSION.Host_Cache_Size);
--#
-- source: t/host_cache_size_functionality.test:118
SELECT Host_Cache_Size;
--#
-- source: t/hostname_length.test:12
CREATE USER some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890X;
--#
-- source: t/hostname_length.test:15
SHOW CREATE USER some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890X;
--#
-- source: t/hostname_length.test:18
SHOW GRANTS FOR some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890X;
--#
-- source: t/hostname_length.test:20
CREATE USER some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: t/hostname_length.test:22
SHOW CREATE USER some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: t/hostname_length.test:24
SHOW GRANTS FOR some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: t/hostname_length.test:31
CREATE DEFINER=some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890X EVENT e1 ON SCHEDULE EVERY 1 DAY DO SELECT 1;
--#
-- source: t/hostname_length.test:33
CREATE DEFINER=some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890 EVENT e1 ON SCHEDULE EVERY 1 DAY DO SELECT 1;
--#
-- source: t/hostname_length.test:36
SHOW EVENTS LIKE 'e1';
--#
-- source: t/hostname_length.test:38
SELECT DEFINER FROM INFORMATION_SCHEMA.EVENTS WHERE EVENT_NAME='e1';
--#
-- source: t/hostname_length.test:48
CREATE DEFINER=some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890X PROCEDURE p1() SELECT 1;
--#
-- source: t/hostname_length.test:50
CREATE DEFINER=some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890 PROCEDURE p1() SELECT 1;
--#
-- source: t/hostname_length.test:52
SHOW CREATE PROCEDURE p1;
--#
-- source: t/hostname_length.test:54
SELECT ROUTINE_NAME, DEFINER
  FROM INFORMATION_SCHEMA.ROUTINES
  WHERE ROUTINE_NAME LIKE 'p1';
--#
-- source: t/hostname_length.test:65
CREATE DEFINER=some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890X FUNCTION f1() RETURNS INT RETURN 1;
--#
-- source: t/hostname_length.test:67
CREATE DEFINER=some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890 FUNCTION f1() RETURNS INT RETURN 1;
--#
-- source: t/hostname_length.test:69
SHOW CREATE FUNCTION f1;
--#
-- source: t/hostname_length.test:71
SELECT ROUTINE_NAME, DEFINER
  FROM INFORMATION_SCHEMA.ROUTINES
  WHERE ROUTINE_NAME LIKE 'f1';
--#
-- source: t/hostname_length.test:82
CREATE DEFINER=some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890X VIEW v1 AS SELECT 1;
--#
-- source: t/hostname_length.test:84
CREATE DEFINER=some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890 VIEW v1 AS SELECT 1;
--#
-- source: t/hostname_length.test:88
SELECT TABLE_NAME, DEFINER FROM INFORMATION_SCHEMA.VIEWS
  WHERE TABLE_NAME LIKE 'v1';
--#
-- source: t/hostname_length.test:100
CREATE DEFINER=some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890X TRIGGER trg1 BEFORE UPDATE ON t1 FOR EACH ROW SET @f1=1;
--#
-- source: t/hostname_length.test:102
CREATE DEFINER=some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890 TRIGGER trg1 BEFORE UPDATE ON t1 FOR EACH ROW SET @f1=1;
--#
-- source: t/hostname_length.test:105
SHOW CREATE TRIGGER trg1;
--#
-- source: t/hostname_length.test:107
SELECT TRIGGER_NAME, DEFINER FROM INFORMATION_SCHEMA.TRIGGERS
  WHERE TRIGGER_NAME LIKE 'trg1';
--#
-- source: t/hostname_length.test:121
GRANT INSERT ON test.* TO some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890X;
--#
-- source: t/hostname_length.test:124
GRANT UPDATE ON test.t1 TO some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890X;
--#
-- source: t/hostname_length.test:127
GRANT UPDATE (f1) ON test.t2 TO some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890X;
--#
-- source: t/hostname_length.test:129
GRANT INSERT ON test.* TO some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: t/hostname_length.test:131
GRANT UPDATE ON test.t1 TO some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: t/hostname_length.test:133
GRANT UPDATE (f1) ON test.t2 TO some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: t/hostname_length.test:140
SELECT host,user,length(authentication_string) FROM mysql.user
  WHERE user LIKE 'some_user_name%' ORDER BY host,user,authentication_string;
--#
-- source: t/hostname_length.test:147
SELECT host,db,user FROM mysql.db
  WHERE user LIKE 'some_user_name%' ORDER BY host,db,user;
--#
-- source: t/hostname_length.test:154
SELECT host,db,user,table_name FROM mysql.tables_priv
  WHERE user LIKE 'some_user_name%' ORDER BY host,db,user,table_name;
--#
-- source: t/hostname_length.test:161
SELECT host,db,user,table_name,column_name FROM mysql.columns_priv
  WHERE user LIKE 'some_user_name%'
  ORDER BY host,db,user,table_name,column_name;
--#
-- source: t/hostname_length.test:169
SELECT GRANTEE FROM INFORMATION_SCHEMA.USER_PRIVILEGES
 WHERE GRANTEE LIKE "\'some_user_name%";
--#
-- source: t/hostname_length.test:171
SELECT GRANTEE FROM INFORMATION_SCHEMA.SCHEMA_PRIVILEGES
 WHERE GRANTEE LIKE "\'some_user_name%";
--#
-- source: t/hostname_length.test:173
SELECT GRANTEE FROM INFORMATION_SCHEMA.TABLE_PRIVILEGES
 WHERE GRANTEE LIKE "\'some_user_name%";
--#
-- source: t/hostname_length.test:175
SELECT GRANTEE FROM INFORMATION_SCHEMA.COLUMN_PRIVILEGES
 WHERE GRANTEE LIKE "\'some_user_name%";
--#
-- source: t/hostname_length.test:180
REVOKE ALL PRIVILEGES, GRANT OPTION FROM some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: t/hostname_length.test:191
GRANT some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890 TO root@localhost;
--#
-- source: t/hostname_length.test:193
GRANT u1@localhost TO some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: t/hostname_length.test:201
SET DEFAULT ROLE u1@localhost TO some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: t/hostname_length.test:203
SET DEFAULT ROLE some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890 TO root@localhost;
--#
-- source: t/hostname_length.test:212
GRANT ALL ON *.* TO some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: t/hostname_length.test:213
SELECT USER, HOST, COUNT(*) > 0  FROM mysql.global_grants
  WHERE USER LIKE 'some_user_name%' AND HOST LIKE 'host_%' GROUP BY USER, HOST;
--#
-- source: t/hostname_length.test:215
REVOKE ALL ON *.* FROM some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: t/hostname_length.test:216
SELECT * FROM mysql.global_grants WHERE USER LIKE 'some_user_name%';
--#
-- source: t/hostname_length.test:222
CREATE USER pass_hist_user@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890 IDENTIFIED BY 'haha' PASSWORD HISTORY 1;
--#
-- source: t/hostname_length.test:224
SELECT User, Host FROM mysql.password_history WHERE User='pass_hist_user';
--#
-- source: t/hostname_length.test:226
DROP USER pass_hist_user@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: t/hostname_length.test:241
SELECT * FROM mysql.servers ORDER BY SERVER_NAME;
--#
-- source: t/hostname_length.test:249
CREATE PROCEDURE p1() SELECT 1;
--#
-- source: t/hostname_length.test:251
GRANT EXECUTE ON PROCEDURE p1 TO some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: t/hostname_length.test:253
SELECT User, Host FROM mysql.procs_priv WHERE User LIKE 'some_user_name%';
--#
-- source: t/hostname_length.test:261
GRANT PROXY ON root@localhost TO some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: t/hostname_length.test:262
GRANT PROXY ON some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890 TO root@localhost;
--#
-- source: t/hostname_length.test:265
SELECT * FROM mysql.proxies_priv WHERE user ='some_user_name';
--#
-- source: t/hostname_length.test:267
SELECT * FROM mysql.proxies_priv WHERE Proxied_user ='some_user_name';
--#
-- source: t/hostname_length.test:268
REVOKE PROXY ON root@localhost FROM some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: t/hostname_length.test:269
REVOKE PROXY ON some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890 FROM root@localhost;
--#
-- source: t/hostname_length.test:275
CREATE USER u1@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: t/hostname_length.test:276
CREATE USER u2@localhost;
--#
-- source: t/hostname_length.test:277
GRANT ALL ON *.* TO u1@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890 WITH GRANT OPTION;
--#
-- source: t/hostname_length.test:287
DROP USER u1@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: t/hostname_length.test:290
DROP USER some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890;
--#
-- source: t/hostname_length_ipv4.test:8
call mtr.add_suppression("192.0.2.4");
--#
-- source: t/hostname_length_ipv4.test:14
TRUNCATE TABLE performance_schema.accounts;
--#
-- source: t/hostname_length_ipv4.test:26
CREATE USER 'rick'@'192.0.2.4';
--#
-- source: t/hostname_length_ipv4.test:51
SHOW VARIABLES LIKE 'performance_schema';
--#
-- source: t/hostname_length_ipv4.test:52
SELECT host FROM performance_schema.hosts WHERE host LIKE 'aaaa%';
--#
-- source: t/hostname_length_ipv4.test:53
SELECT user, host FROM performance_schema.accounts WHERE user='rick';
--#
-- source: t/hostname_length_ipv4.test:54
SELECT ip, host FROM performance_schema.host_cache WHERE host LIKE 'aaaa%';
--#
-- source: t/hostname_length_ipv4.test:61
DROP USER 'rick'@'192.0.2.4';
--#
-- source: t/hostname_length_ipv6.test:9
call mtr.add_suppression("2001:db8::6:6");
--#
-- source: t/hostname_length_ipv6.test:27
CREATE USER 'morty'@'2001:db8::6:6';
--#
-- source: t/hostname_length_ipv6.test:54
SELECT user, host FROM performance_schema.accounts WHERE user='morty';
