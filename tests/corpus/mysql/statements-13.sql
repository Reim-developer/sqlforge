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
-- source: t/hostname_length_ipv6.test:62
DROP USER 'morty'@'2001:db8::6:6';
--#
-- source: t/hypergraph_bugs.test:15
INSERT INTO t1 VALUES (1),(2),(5);
--#
-- source: t/hypergraph_bugs.test:22
SET optimizer_trace='enabled=on';
--#
-- source: t/hypergraph_bugs.test:30
SELECT
IF(TRACE LIKE '%Left join [companion set %] (extra join condition = (t1.a = 5) AND (t2.a = 5))%',
   'OK', TRACE)
FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: t/hypergraph_bugs.test:39
CREATE TABLE t0 (a0 INTEGER);
--#
-- source: t/hypergraph_bugs.test:40
CREATE TABLE t1 (a1 INTEGER);
--#
-- source: t/hypergraph_bugs.test:41
CREATE TABLE t2 (a2 INTEGER);
--#
-- source: t/hypergraph_bugs.test:42
CREATE TABLE t3 (a3 INTEGER);
--#
-- source: t/hypergraph_bugs.test:43
INSERT INTO t0 VALUES (0),(1);
--#
-- source: t/hypergraph_bugs.test:47
ANALYZE TABLE t0, t1, t2, t3;
--#
-- source: t/hypergraph_bugs.test:51
EXPLAIN FORMAT=tree SELECT * FROM t0, t1 LEFT JOIN (t2,t3) ON a1=5 WHERE a0=a1 AND a0=1;
--#
-- source: t/hypergraph_bugs.test:52
SELECT * FROM t0, t1 LEFT JOIN (t2,t3) ON a1=5 WHERE a0=a1 AND a0=1;
--#
-- source: t/hypergraph_bugs.test:53
DROP TABLE t0,t1,t2,t3;
--#
-- source: t/hypergraph_bugs.test:59
CREATE TABLE t1 (f1 INTEGER);
--#
-- source: t/hypergraph_bugs.test:62
EXPLAIN FORMAT=tree
SELECT f1 FROM t1 GROUP BY f1 HAVING f1 = 10 AND f1 <> 11;
--#
-- source: t/hypergraph_bugs.test:77
CREATE TABLE t1 (f1 YEAR);
--#
-- source: t/hypergraph_bugs.test:80
EXPLAIN FORMAT=tree SELECT * FROM t1 WHERE f1 = 1 AND f1 <> 11;
--#
-- source: t/hypergraph_bugs.test:90
SELECT 1
FROM t1 LEFT JOIN (SELECT t2.*
                   FROM (t1 AS t2 INNER JOIN t1 AS t3 ON (t3.f1 = t2.f1))
                   WHERE (t3.f1 <> 1 OR t2.f1 > t2.f1)) AS dt
ON (t1.f1 = dt.f1);
--#
-- source: t/hypergraph_bugs.test:109
SELECT * FROM t1
WHERE t1.f1 NOT IN (SELECT t2.f1
                    FROM (t1 AS t2 JOIN t1 AS t3 ON (t3.f1 = t2.f1))
                    WHERE (t3.f1 <> t2.f1 OR t3.f1 < t2.f1));
--#
-- source: t/hypergraph_bugs.test:124
PREPARE ps FROM
"SELECT * FROM (WITH RECURSIVE qn AS (SELECT 1 FROM t1 UNION ALL
                                      SELECT 1 FROM t1 STRAIGHT_JOIN qn)
                                     SELECT * FROM qn) AS dt1,
                                     (SELECT COUNT(*) FROM t1) AS dt2";
--#
-- source: t/hypergraph_bugs.test:139
INSERT INTO t VALUES (1, 10), (2, 20), (3, 30);
--#
-- source: t/hypergraph_bugs.test:146
SELECT * FROM
  t RIGHT JOIN
  (SELECT MAX(y) AS m FROM t WHERE FALSE GROUP BY x) AS dt
  ON t.x = dt.m;
--#
-- source: t/hypergraph_bugs.test:159
SELECT * FROM
  t LEFT JOIN
  (SELECT MAX(y) AS m FROM t WHERE FALSE GROUP BY x) AS dt
  ON t.x = dt.m;
--#
-- source: t/hypergraph_bugs.test:171
SELECT * FROM
  t AS t1 LEFT JOIN
  (t AS t2
   INNER JOIN (SELECT MAX(y) AS m FROM t WHERE FALSE GROUP BY x) AS dt
   ON t2.x = dt.m)
  ON t1.x = t2.y;
--#
-- source: t/hypergraph_bugs.test:193
EXPLAIN FORMAT=tree
 SELECT 1
 FROM t1 LEFT JOIN (SELECT * FROM t1 AS t2
                    WHERE f1 IN (SELECT f1+1 FROM t1 AS t3)) AS dt
 ON t1.f1=dt.f1;
--#
-- source: t/hypergraph_bugs.test:207
CREATE TABLE t1 (a INT, ah INT, ai INT, KEY ix1(ai));
--#
-- source: t/hypergraph_bugs.test:209
INSERT INTO t1 SELECT k%25, k%25, K%25 FROM
  (SELECT num1.n+num2.n*10 k FROM num num1, num num2) d1;
--#
-- source: t/hypergraph_bugs.test:212
CREATE TABLE t2 (b INT, bh INT, bi INT, KEY ix2(bi));
--#
-- source: t/hypergraph_bugs.test:214
INSERT INTO t2 SELECT k%25, k%25, k%25 FROM
  (SELECT num1.n+num2.n*10 k FROM num num1, num num2, num num3) d1;
--#
-- source: t/hypergraph_bugs.test:217
ANALYZE TABLE t1 UPDATE HISTOGRAM ON ah;
--#
-- source: t/hypergraph_bugs.test:218
ANALYZE TABLE t2 UPDATE HISTOGRAM ON bh;
--#
-- source: t/hypergraph_bugs.test:223
EXPLAIN ANALYZE SELECT 1 FROM t1,t2 WHERE a=b;
--#
-- source: t/hypergraph_bugs.test:226
EXPLAIN ANALYZE SELECT 1 FROM t1 x1, t1 x2 WHERE x1.a=x2.a;
--#
-- source: t/hypergraph_bugs.test:229
EXPLAIN ANALYZE SELECT 1 FROM t2 x1, t2 x2 WHERE x1.b=x2.b;
--#
-- source: t/hypergraph_bugs.test:234
EXPLAIN ANALYZE SELECT 1 FROM t1,t2 WHERE ai=b;
--#
-- source: t/hypergraph_bugs.test:237
EXPLAIN ANALYZE SELECT 1 FROM t1 x1, t1 x2 WHERE x1.ai=x2.ai;
--#
-- source: t/hypergraph_bugs.test:242
EXPLAIN ANALYZE SELECT 1 FROM t1,t2 WHERE ai=bi;
--#
-- source: t/hypergraph_bugs.test:247
EXPLAIN ANALYZE SELECT 1 FROM t1,t2 WHERE a=bi;
--#
-- source: t/hypergraph_bugs.test:250
EXPLAIN ANALYZE SELECT 1 FROM t2 x1, t2 x2 WHERE x1.bi=x2.bi;
--#
-- source: t/hypergraph_bugs.test:255
EXPLAIN ANALYZE SELECT 1 FROM t1,t2 WHERE ah=b;
--#
-- source: t/hypergraph_bugs.test:258
EXPLAIN ANALYZE SELECT 1 FROM t1 x1, t1 x2 WHERE x1.ah=x2.ah;
--#
-- source: t/hypergraph_bugs.test:263
EXPLAIN ANALYZE SELECT 1 FROM t1,t2 WHERE ah=bh;
--#
-- source: t/hypergraph_bugs.test:268
EXPLAIN ANALYZE SELECT 1 FROM t1,t2 WHERE a=bh;
--#
-- source: t/hypergraph_bugs.test:271
EXPLAIN ANALYZE SELECT 1 FROM t2 x1, t2 x2 WHERE x1.bh=x2.bh;
--#
-- source: t/hypergraph_bugs.test:273
DROP TABLE num, t1, t2;
--#
-- source: t/hypergraph_bugs.test:280
CREATE TABLE t1 (f1 INTEGER, f2 INTEGER);
--#
-- source: t/hypergraph_bugs.test:283
SELECT f1 FROM t1
WHERE EXISTS (SELECT t2.f1
              FROM (t1 AS t2 JOIN t1 AS t3 ON (t3.f1 = t2.f2))
              LEFT JOIN t1 AS t4 ON TRUE
              WHERE t4.f1 = t3.f1 OR t3.f2 >= t2.f2)
GROUP BY f1;
--#
-- source: t/hypergraph_bugs.test:301
CREATE TABLE t1 (pk INT PRIMARY KEY AUTO_INCREMENT, x INT);
--#
-- source: t/hypergraph_bugs.test:310
WITH subq AS (
  SELECT * FROM t2
  WHERE x IN (SELECT t1.pk FROM t1, t2 AS t3 WHERE t1.x = t3.x)
)
SELECT 1 FROM subq LEFT JOIN t2 AS t4 ON TRUE WHERE subq.x = t4.x;
--#
-- source: t/hypergraph_bugs.test:332
SELECT 1
FROM (SELECT * FROM t1
      WHERE f1 IN (SELECT t1.f1 FROM (t1 AS t2 JOIN t1 AS t3 ON t3.f1 = t2.f2)
                   LEFT JOIN t1 AS t4 ON TRUE
                   WHERE (t3.f2 <> t3.f2 OR t4.f2 = t2.f2))) AS t5 JOIN t1 AS t6
ON TRUE;
--#
-- source: t/hypergraph_bugs.test:350
CREATE TABLE t1 (x INTEGER NOT NULL);
--#
-- source: t/hypergraph_bugs.test:351
CREATE TABLE t2 (y INTEGER, z INTEGER);
--#
-- source: t/hypergraph_bugs.test:353
SELECT 1 IN (
  SELECT COUNT(*) FROM t1 WHERE x NOT IN (
    SELECT 1 FROM t2 WHERE y <> y OR z <> z));
--#
-- source: t/hypergraph_bugs.test:366
CREATE TABLE t (table_id BIGINT UNSIGNED);
--#
-- source: t/hypergraph_bugs.test:367
SELECT   1
FROM t AS t1 JOIN t AS t2 USING (table_id)
     JOIN INFORMATION_SCHEMA.INNODB_TABLES AS t3 USING (table_id)
     JOIN INFORMATION_SCHEMA.INNODB_TABLES AS t4 USING (table_id)
     JOIN INFORMATION_SCHEMA.INNODB_TABLES AS t5 USING (table_id)
     JOIN INFORMATION_SCHEMA.INNODB_TABLES AS t6 USING (table_id)
     JOIN INFORMATION_SCHEMA.INNODB_TABLES AS t7 USING (table_id)
     JOIN INFORMATION_SCHEMA.INNODB_TABLES AS t8 USING (table_id);
--#
-- source: t/hypergraph_bugs.test:381
CREATE TABLE t0 (x INT) ENGINE = MyISAM;
--#
-- source: t/hypergraph_bugs.test:382
CREATE TABLE t1 (x INT) ENGINE = InnoDB;
--#
-- source: t/hypergraph_bugs.test:383
SELECT   1
FROM t0 AS a NATURAL JOIN
     t0 AS b NATURAL JOIN
     t0 AS c NATURAL JOIN
     t0 AS d NATURAL JOIN
     t0 AS e NATURAL JOIN
     t0 AS f NATURAL JOIN
     t1 AS g NATURAL JOIN
     t1 AS h;
--#
-- source: t/hypergraph_bugs.test:405
INSERT INTO t1 SELECT n,n FROM num UNION SELECT n+10,n+10 FROM num;
--#
-- source: t/hypergraph_bugs.test:407
CREATE TABLE t2 (a INT, b INT);
--#
-- source: t/hypergraph_bugs.test:416
EXPLAIN FORMAT=TREE SELECT SQL_BIG_RESULT x1.a+0 k, COUNT(x1.b) FROM t1 x1
  LEFT JOIN t2 x2 ON x1.b=x2.a
  LEFT JOIN t1 x3 ON x2.b=x3.a GROUP BY k;
--#
-- source: t/hypergraph_bugs.test:420
DROP TABLE t1,t2,num;
--#
-- source: t/hypergraph_bugs.test:430
CREATE TABLE t1(a INT, b INT, c INT);
--#
-- source: t/hypergraph_bugs.test:432
ANALYZE TABLE t1 UPDATE HISTOGRAM ON a, b, c;
--#
-- source: t/hypergraph_bugs.test:434
INSERT INTO t1 SELECT NULL, x1.n+x2.n*10, NULL FROM num10 x1, num10 x2;
--#
-- source: t/hypergraph_bugs.test:435
INSERT INTO t1 VALUES (NULL, 0, 0);
--#
-- source: t/hypergraph_bugs.test:441
EXPLAIN ANALYZE SELECT b FROM t1 GROUP BY b;
--#
-- source: t/hypergraph_bugs.test:445
EXPLAIN ANALYZE SELECT b FROM t1 WHERE b=c;
--#
-- source: t/hypergraph_bugs.test:452
EXPLAIN FORMAT=TREE SELECT a,b FROM t1 GROUP BY a,b;
--#
-- source: t/hypergraph_bugs.test:461
EXPLAIN ANALYZE SELECT c FROM t1 GROUP BY c;
--#
-- source: t/hypergraph_bugs.test:463
DROP TABLE num10, t1;
--#
-- source: t/hypergraph_bugs.test:467
INSERT INTO t2 VALUES (0, 0), (0, 1), (1, 2), (NULL, 3), (NULL, 4), (NULL, 5);
--#
-- source: t/hypergraph_bugs.test:469
ANALYZE TABLE t2 UPDATE HISTOGRAM ON a, b;
--#
-- source: t/hypergraph_bugs.test:475
EXPLAIN ANALYZE SELECT 1 FROM t2 WHERE a=b;
--#
-- source: t/hypergraph_bugs.test:484
CREATE TABLE num10 (n INT PRIMARY KEY);
--#
-- source: t/hypergraph_bugs.test:486
ANALYZE TABLE num10;
--#
-- source: t/hypergraph_bugs.test:488
CREATE TABLE t1(
  a INT,
  b INT,
  c INT,
  d INT,
  e INT,
  f INT,
  g INT,
  h INT,
  v VARCHAR(5),
  PRIMARY KEY(a,b,c),
  KEY k1 (e,f,g),
  UNIQUE KEY k2(h)
);
--#
-- source: t/hypergraph_bugs.test:503
INSERT INTO t1
  SELECT k%25, k%50, k, k, k%25, k%50, k, k, CAST( k%25 AS CHAR(5))
  FROM (select x1.n*10+x2.n k from num10 x1, num10 x2) d1;
--#
-- source: t/hypergraph_bugs.test:507
ANALYZE TABLE t1 UPDATE HISTOGRAM ON a, b,c,d,e,f,g,v;
--#
-- source: t/hypergraph_bugs.test:513
EXPLAIN ANALYZE SELECT * FROM t1 x1, t1 x2 WHERE x1.a=x2.a AND x1.b=x2.b;
--#
-- source: t/hypergraph_bugs.test:517
EXPLAIN ANALYZE SELECT * FROM t1 x1, t1 x2, t1 x3
  WHERE x1.a=x2.a AND x1.b=x2.b AND x2.c=x3.c AND x2.d=x3.d;
--#
-- source: t/hypergraph_bugs.test:522
EXPLAIN ANALYZE SELECT * FROM t1 x1, t1 x2 WHERE x1.e=x2.e AND x1.f=x2.f;
--#
-- source: t/hypergraph_bugs.test:526
EXPLAIN ANALYZE SELECT * FROM t1 x1, t1 x2 WHERE x1.e=x2.e AND x1.f=x2.f AND x1.g=x2.g;
--#
-- source: t/hypergraph_bugs.test:530
EXPLAIN ANALYZE SELECT * FROM t1 x1, t1 x2 WHERE x1.a=x2.a AND x1.e=x2.e;
--#
-- source: t/hypergraph_bugs.test:534
EXPLAIN ANALYZE SELECT * FROM t1 x1, t1 x2 WHERE x1.a=x2.a AND x1.b=x2.b
   AND x1.e=x2.e AND x1.f=x2.f;
--#
-- source: t/hypergraph_bugs.test:542
EXPLAIN ANALYZE SELECT * FROM t1 x1, t1 x2, t1 x3 WHERE x1.a=x2.a AND x2.b=x3.b;
--#
-- source: t/hypergraph_bugs.test:546
EXPLAIN ANALYZE SELECT * FROM t1 x1, t1 x2 WHERE x1.a=x2.a AND x1.b=8;
--#
-- source: t/hypergraph_bugs.test:549
EXPLAIN ANALYZE SELECT * FROM t1 x1, t1 x2 WHERE x1.a=x2.a AND x1.b=x2.b
   AND x1.c=8;
--#
-- source: t/hypergraph_bugs.test:553
EXPLAIN ANALYZE SELECT * FROM t1 x1, t1 x2 WHERE x1.a=x2.a AND x1.b=7
   AND x1.c=8;
--#
-- source: t/hypergraph_bugs.test:558
EXPLAIN ANALYZE SELECT * FROM t1 x1, t1 x2 WHERE x1.a=x2.a AND x1.b=x2.b
   AND x1.c=x2.c;
--#
-- source: t/hypergraph_bugs.test:563
EXPLAIN ANALYZE SELECT * FROM t1 WHERE a=b;
--#
-- source: t/hypergraph_bugs.test:566
EXPLAIN ANALYZE SELECT * FROM t1 WHERE a=b AND c=d;
--#
-- source: t/hypergraph_bugs.test:575
EXPLAIN ANALYZE SELECT * FROM t1 JOIN num10 ON h=n;
--#
-- source: t/hypergraph_bugs.test:579
EXPLAIN ANALYZE SELECT * FROM t1 x1, t1 x2, t1 x3 WHERE
  x1.a=x2.a AND x1.b=x2.b AND x1.b=x3.h;
--#
-- source: t/hypergraph_bugs.test:583
EXPLAIN ANALYZE SELECT * FROM t1 x1, t1 x2, t1 x3
  WHERE x1.a=x2.c AND x1.b=x2.b AND x2.b=x3.b;
--#
-- source: t/hypergraph_bugs.test:590
EXPLAIN ANALYZE SELECT * FROM t1 x1 LEFT JOIN
  (t1 x2 JOIN t1 x3 ON x2.a=x3.a AND x2.b=x3.b) ON x3.b=x1.d;
--#
-- source: t/hypergraph_bugs.test:594
EXPLAIN ANALYZE SELECT 1 FROM  t1 x1
WHERE 3 IN (SELECT x2.b FROM t1 x2 LEFT JOIN t1 x3 ON x2.c=x3.a AND x2.d=x3.b);
--#
-- source: t/hypergraph_bugs.test:599
EXPLAIN ANALYZE SELECT 1 FROM t1 x1 JOIN t1 x2 ON x1.a=x2.v AND x1.b=x2.b;
--#
-- source: t/hypergraph_bugs.test:602
EXPLAIN ANALYZE SELECT 1 FROM t1 x1, t1 x2, t1 x3
WHERE x1.a=x2.c AND x1.a=x3.v AND x1.b=x3.f;
--#
-- source: t/hypergraph_bugs.test:605
CREATE TABLE t2(x INT, y INT, z INT, KEY (x, y), KEY(y, x));
--#
-- source: t/hypergraph_bugs.test:607
INSERT INTO t2(x, y) VALUES (1, 1), (2, 2), (3, 3), (4, 4);
--#
-- source: t/hypergraph_bugs.test:609
CREATE TABLE t3 AS SELECT * FROM t2;
--#
-- source: t/hypergraph_bugs.test:611
ANALYZE TABLE t2, t3;
--#
-- source: t/hypergraph_bugs.test:614
EXPLAIN ANALYZE SELECT 1 FROM t2 JOIN t3 USING (x, y);
--#
-- source: t/hypergraph_bugs.test:616
DROP TABLE t1, t2, t3, num10;
--#
-- source: t/hypergraph_bugs.test:623
CREATE TABLE t1(
       a INT PRIMARY KEY,
       b INT,
       KEY(b),
       c INT
);
--#
-- source: t/hypergraph_bugs.test:630
INSERT INTO t1
WITH RECURSIVE qn(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM qn WHERE n<100)
SELECT n,  n%5, n%7 FROM qn;
--#
-- source: t/hypergraph_bugs.test:634
ANALYZE TABLE t1 UPDATE HISTOGRAM ON c;
--#
-- source: t/hypergraph_bugs.test:638
EXPLAIN ANALYZE SELECT DISTINCT b FROM t1;
--#
-- source: t/hypergraph_bugs.test:641
EXPLAIN ANALYZE SELECT DISTINCT c FROM t1;
--#
-- source: t/hypergraph_bugs.test:644
EXPLAIN ANALYZE SELECT DISTINCT b,c FROM t1;
--#
-- source: t/hypergraph_bugs.test:655
CREATE TABLE t1(
  a INT PRIMARY KEY,
  b VARCHAR(128),
  c INT
);
--#
-- source: t/hypergraph_bugs.test:661
INSERT INTO t1 SELECT k, CAST(100+k AS CHAR(10)), k
FROM (SELECT x1.n+x2.n*10 AS k FROM num x1, num x2) d1;
--#
-- source: t/hypergraph_bugs.test:664
ANALYZE TABLE t1 UPDATE HISTOGRAM ON b, c;
--#
-- source: t/hypergraph_bugs.test:669
EXPLAIN FORMAT=TREE SELECT 1 FROM t1 x1 WHERE x1.c IN
(SELECT c FROM t1 x2 WHERE  b<"150" AND c<70);
--#
-- source: t/hypergraph_bugs.test:673
EXPLAIN  FORMAT=TREE SELECT 1 FROM t1 WHERE b<"150" AND c<70;
--#
-- source: t/hypergraph_bugs.test:678
EXPLAIN  FORMAT=TREE SELECT 1 FROM t1 WHERE b<"150" AND c<80;
--#
-- source: t/hypergraph_bugs.test:685
EXPLAIN FORMAT=TREE SELECT 1 FROM t1
WHERE  b<"150" AND RAND(0)>-1 AND c< 70;
--#
-- source: t/hypergraph_bugs_debug.test:9
INSERT INTO t VALUES (0), (1), (2), (3), (4), (5), (6), (7), (8), (9);
--#
-- source: t/hypergraph_bugs_debug.test:13
CREATE TABLE t3 (x INT);
--#
-- source: t/hypergraph_bugs_debug.test:15
INSERT INTO t1 SELECT 10*tens.x + ones.x FROM t AS ones, t AS tens;
--#
-- source: t/hypergraph_bugs_debug.test:16
INSERT INTO t2 SELECT 10*tens.x + ones.x FROM t AS ones, t AS tens;
--#
-- source: t/hypergraph_bugs_debug.test:17
INSERT INTO t3 SELECT 10*tens.x + ones.x FROM t AS ones, t AS tens;
--#
-- source: t/hypergraph_bugs_debug.test:19
SET optimizer_switch = 'hypergraph_optimizer=on';
--#
-- source: t/hypergraph_bugs_debug.test:25
SET DEBUG='+d,subplan_tokens,force_subplan_0xe22c12cb96055ddc,force_subplan_0x8ab90bde1dd6f68c,force_subplan_0x4851cb7a4071c70b';
--#
-- source: t/hypergraph_bugs_debug.test:26
SET @old_join_buffer_size = @@join_buffer_size;
--#
-- source: t/hypergraph_bugs_debug.test:28
SET SESSION join_buffer_size = 128;
--#
-- source: t/hypergraph_bugs_debug.test:29
EXPLAIN FORMAT=TREE SELECT * FROM t1 JOIN t2 ON t1.x = t2.x JOIN t3 ON t2.x = t3.x;
--#
-- source: t/hypergraph_bugs_debug.test:31
SET SESSION join_buffer_size = 1024;
--#
-- source: t/hypergraph_bugs_debug.test:34
SET SESSION join_buffer_size = 8192;
--#
-- source: t/hypergraph_bugs_debug.test:37
SET DEBUG='-d,subplan_tokens,force_subplan_0xe22c12cb96055ddc,force_subplan_0x8ab90bde1dd6f68c,force_subplan_0x4851cb7a4071c70b';
--#
-- source: t/hypergraph_bugs_debug.test:39
SET join_buffer_size = @old_join_buffer_size;
--#
-- source: t/hypergraph_bugs_debug.test:40
DROP TABLE t, t1, t2, t3;
--#
-- source: t/hypergraph_compiled_out.test:8
SET SESSION optimizer_switch='hypergraph_optimizer=on';
--#
-- source: t/hypergraph_compiled_out.test:22
CREATE TABLE t2 (a INT PRIMARY KEY, c INT);
--#
-- source: t/hypergraph_compiled_out.test:23
INSERT INTO t1 VALUES (1,10),(2,20),(3,30);
--#
-- source: t/hypergraph_compiled_out.test:24
INSERT INTO t2 VALUES (1,100),(2,200),(4,400);
--#
-- source: t/hypergraph_compiled_out.test:27
SELECT   t1.a
  FROM t1 JOIN t2 ON t1.a=t2.a
  WHERE t1.b >= 20;
--#
-- source: t/hypergraph_compiled_out.test:35
SET SESSION optimizer_trace='enabled=on';
--#
-- source: t/hypergraph_compiled_out.test:36
SET SESSION optimizer_trace_max_mem_size=1048576;
--#
-- source: t/hypergraph_compiled_out.test:45
SELECT COUNT(*)
  FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE
  WHERE TRACE LIKE '%Constructed hypergraph%';
--#
-- source: t/hypergraph_cost_constants.test:27
INSERT INTO t VALUES (0), (1), (2);
--#
-- source: t/hypergraph_cost_constants.test:34
SET optimizer_switch='hypergraph_optimizer=off';
--#
-- source: t/hypergraph_cost_constants.test:35
EXPLAIN FORMAT=TREE SELECT * FROM t;
--#
-- source: t/hypergraph_cost_constants.test:37
SET optimizer_switch='hypergraph_optimizer=on';
--#
-- source: t/hypergraph_cost_constants.test:44
UPDATE mysql.engine_cost SET cost_value = 2*default_value;
--#
-- source: t/hypergraph_cost_constants.test:53
UPDATE mysql.engine_cost SET cost_value = DEFAULT;
--#
-- source: t/hypergraph_cost_constants.test:61
CREATE TABLE t(x INT PRIMARY KEY);
--#
-- source: t/hypergraph_cost_constants.test:70
EXPLAIN FORMAT=TREE SELECT * FROM t WHERE x < 5;
--#
-- source: t/hypergraph_cost_constants.test:79
UPDATE mysql.server_cost SET cost_value = 2*default_value;
--#
-- source: t/hypergraph_cost_constants.test:88
UPDATE mysql.server_cost SET cost_value = DEFAULT;
--#
-- source: t/hypergraph_cost_model.test:16
CREATE TABLE thousand (x INT);
--#
-- source: t/hypergraph_cost_model.test:17
INSERT INTO thousand SELECT 100*hundreds.x + 10*tens.x + ones.x FROM ten AS hundreds, ten AS tens, ten AS ones;
--#
-- source: t/hypergraph_cost_model.test:30
EXPLAIN FORMAT=TREE SELECT * FROM t1;
--#
-- source: t/hypergraph_cost_model.test:46
CREATE TABLE t2 (c1 INT, c2 INT, c3 INT, c4 INT, c5 INT, c6 INT, c7 INT, c8 INT, c9 INT, c10 INT);
--#
-- source: t/hypergraph_cost_model.test:47
INSERT INTO t2 VALUES (1, 1, 1, 1, 1, 1, 1, 1, 1, 1), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
(1, 1, 1, 1, 1, 1, 1, 1, 1, 1), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1);
--#
-- source: t/hypergraph_cost_model.test:52
EXPLAIN FORMAT=TREE SELECT c1 FROM t2;
--#
-- source: t/hypergraph_cost_model.test:53
EXPLAIN FORMAT=TREE SELECT c1,c2 FROM t2;
--#
-- source: t/hypergraph_cost_model.test:54
EXPLAIN FORMAT=TREE SELECT c1,c2,c3 FROM t2;
--#
-- source: t/hypergraph_cost_model.test:58
EXPLAIN FORMAT=TREE SELECT c1 FROM t1;
--#
-- source: t/hypergraph_cost_model.test:71
CREATE TABLE t1 (p INT PRIMARY KEY, s0 INT, s1 INT, s2 INT, c INT, KEY(s0), KEY(s1,s2));
--#
-- source: t/hypergraph_cost_model.test:72
INSERT INTO t1 SELECT x, x, x, x, x FROM thousand;
--#
-- source: t/hypergraph_cost_model.test:79
EXPLAIN FORMAT=TREE SELECT * FROM t1 ORDER BY p;
--#
-- source: t/hypergraph_cost_model.test:83
SET DEBUG='+d,subplan_tokens,force_subplan_0xdc7daf6ba4947458';
--#
-- source: t/hypergraph_cost_model.test:84
EXPLAIN FORMAT=TREE SELECT * FROM t1 ORDER BY s0;
--#
-- source: t/hypergraph_cost_model.test:85
SET DEBUG='-d,subplan_tokens,force_subplan_0xdc7daf6ba4947458';
--#
-- source: t/hypergraph_cost_model.test:88
EXPLAIN FORMAT=TREE SELECT s0 FROM t1 ORDER BY s0;
--#
-- source: t/hypergraph_cost_model.test:91
EXPLAIN FORMAT=TREE SELECT s1 FROM t1 ORDER BY s1;
--#
-- source: t/hypergraph_cost_model.test:94
EXPLAIN FORMAT=TREE SELECT s1, s2 FROM t1 ORDER BY s1;
--#
-- source: t/hypergraph_cost_model.test:103
EXPLAIN FORMAT=TREE SELECT p FROM t1 WHERE p < 10;
--#
-- source: t/hypergraph_cost_model.test:104
EXPLAIN FORMAT=TREE SELECT p, c FROM t1 WHERE p < 10;
--#
-- source: t/hypergraph_cost_model.test:107
EXPLAIN FORMAT=TREE SELECT p FROM t1 WHERE p < 1;
--#
-- source: t/hypergraph_cost_model.test:108
EXPLAIN FORMAT=TREE SELECT p FROM t1 WHERE p < 2;
--#
-- source: t/hypergraph_cost_model.test:109
EXPLAIN FORMAT=TREE SELECT p FROM t1 WHERE p < 3;
--#
-- source: t/hypergraph_cost_model.test:113
EXPLAIN FORMAT=TREE SELECT p FROM t1 WHERE p < 20;
--#
-- source: t/hypergraph_cost_model.test:116
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE p < 10;
--#
-- source: t/hypergraph_cost_model.test:117
EXPLAIN FORMAT=TREE SELECT s0 FROM t1 WHERE s0 < 10;
--#
-- source: t/hypergraph_cost_model.test:121
EXPLAIN FORMAT=TREE SELECT s1 FROM t1 WHERE s1 < 10;
--#
-- source: t/hypergraph_cost_model.test:125
EXPLAIN FORMAT=TREE SELECT s1, s2 FROM t1 WHERE s1 < 10;
--#
-- source: t/hypergraph_cost_model.test:136
CREATE TABLE t1 (c1 INT, c2 INT, c3 INT, c4 INT, c5 INT);
--#
-- source: t/hypergraph_cost_model.test:142
EXPLAIN FORMAT=TREE SELECT * FROM t1 ORDER BY c1 LIMIT 1;
--#
-- source: t/hypergraph_cost_model.test:143
EXPLAIN FORMAT=TREE SELECT * FROM t1 ORDER BY c1 LIMIT 2;
--#
-- source: t/hypergraph_cost_model.test:144
EXPLAIN FORMAT=TREE SELECT * FROM t1 ORDER BY c1 LIMIT 100;
--#
-- source: t/hypergraph_cost_model.test:145
EXPLAIN FORMAT=TREE SELECT * FROM t1 ORDER BY c1 LIMIT 200;
--#
-- source: t/hypergraph_cost_model.test:146
EXPLAIN FORMAT=TREE SELECT * FROM t1 ORDER BY c1 LIMIT 400;
--#
-- source: t/hypergraph_cost_model.test:153
ANALYZE TABLE t1 UPDATE HISTOGRAM ON c1, c2, c3, c4, c5;
--#
-- source: t/hypergraph_cost_model.test:156
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE c1 < 100;
--#
-- source: t/hypergraph_cost_model.test:160
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE c1 < 100 AND c2 < 100;
--#
-- source: t/hypergraph_cost_model.test:161
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE c1 < 100 AND c2 < 100 AND c3 < 100;
--#
-- source: t/hypergraph_cost_model.test:162
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE c1 < 100 AND c2 < 100 AND c3 < 100 AND c4 < 100;
--#
-- source: t/hypergraph_cost_model.test:163
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE c1 < 100 AND c2 < 100 AND c3 < 100 AND c4 < 100 AND c5 < 100;
--#
-- source: t/hypergraph_cost_model.test:165
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE c1 < 900;
--#
-- source: t/hypergraph_cost_model.test:166
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE c1 < 900 AND c2 < 900;
--#
-- source: t/hypergraph_cost_model.test:167
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE c1 < 900 AND c2 < 900 AND c3 < 900;
--#
-- source: t/hypergraph_cost_model.test:168
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE c1 < 900 AND c2 < 900 AND c3 < 900 AND c4 < 900;
--#
-- source: t/hypergraph_cost_model.test:169
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE c1 < 900 AND c2 < 900 AND c3 < 900 AND c4 < 900 AND c5 < 900;
--#
-- source: t/hypergraph_cost_model.test:175
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE c1 < 100 OR c2 < 100;
--#
-- source: t/hypergraph_cost_model.test:176
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE c1 < 100 OR c2 < 100 OR c3 < 100;
--#
-- source: t/hypergraph_cost_model.test:177
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE c1 < 100 OR c2 < 100 OR c3 < 100 OR c4 < 100;
--#
-- source: t/hypergraph_cost_model.test:178
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE c1 < 100 OR c2 < 100 OR c3 < 100 OR c4 < 100 OR c5 < 100;
--#
-- source: t/hypergraph_cost_model.test:181
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE c1 < 900 OR c2 < 900;
--#
-- source: t/hypergraph_cost_model.test:182
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE c1 < 900 OR c2 < 900 OR c3 < 900;
--#
-- source: t/hypergraph_cost_model.test:183
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE c1 < 900 OR c2 < 900 OR c3 < 900 OR c4 < 900;
--#
-- source: t/hypergraph_cost_model.test:184
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE c1 < 900 OR c2 < 900 OR c3 < 900 OR c4 < 900 OR c5 < 900;
--#
-- source: t/hypergraph_cost_model.test:200
CREATE TABLE t1(c1 INT, c2 INT, c5 INT, c10 INT);
--#
-- source: t/hypergraph_cost_model.test:201
CREATE TABLE t2(c1 INT, c2 INT, c5 INT, c10 INT);
--#
-- source: t/hypergraph_cost_model.test:202
CREATE TABLE t3(c1 INT, c2 INT, c5 INT, c10 INT);
--#
-- source: t/hypergraph_cost_model.test:203
INSERT INTO t1 SELECT x, x DIV 2, x DIV 5, x DIV 10 FROM thousand;
--#
-- source: t/hypergraph_cost_model.test:204
INSERT INTO t2 SELECT c1, c2, c5, c10 FROM t1 WHERE c1 < 200;
--#
-- source: t/hypergraph_cost_model.test:205
INSERT INTO t3 SELECT c1, c2, c5, c10 FROM t1 WHERE c1 < 100;
--#
-- source: t/hypergraph_cost_model.test:207
ANALYZE TABLE t1 UPDATE HISTOGRAM ON c1, c2, c5, c10;
--#
-- source: t/hypergraph_cost_model.test:208
ANALYZE TABLE t2 UPDATE HISTOGRAM ON c1, c2, c5, c10;
--#
-- source: t/hypergraph_cost_model.test:209
ANALYZE TABLE t3 UPDATE HISTOGRAM ON c1, c2, c5, c10;
--#
-- source: t/hypergraph_cost_model.test:215
EXPLAIN FORMAT=TREE SELECT * FROM t3 AS a JOIN t3 AS b ON a.c1 = b.c1;
--#
-- source: t/hypergraph_cost_model.test:216
EXPLAIN FORMAT=TREE SELECT * FROM t2 AS a JOIN t3 AS b ON a.c1 = b.c1;
--#
-- source: t/hypergraph_cost_model.test:219
EXPLAIN FORMAT=TREE SELECT * FROM t2 AS a JOIN t2 AS b ON a.c1 = b.c1;
--#
-- source: t/hypergraph_cost_model.test:222
EXPLAIN FORMAT=TREE SELECT * FROM t1 JOIN t2 ON t1.c1 = t2.c1;
--#
-- source: t/hypergraph_cost_model.test:223
EXPLAIN FORMAT=TREE SELECT * FROM t1 JOIN t2 ON t1.c1 = t2.c5;
--#
-- source: t/hypergraph_cost_model.test:224
EXPLAIN FORMAT=TREE SELECT * FROM t1 JOIN t2 ON t1.c1 = t2.c10;
--#
-- source: t/hypergraph_cost_model.test:229
DROP TABLE thousand;
--#
-- source: t/hypergraph_cost_model_sanity.test:9
CREATE TABLE hundred(x INT);
--#
-- source: t/hypergraph_cost_model_sanity.test:10
INSERT INTO hundred SELECT 10*a.x + b.x FROM ten AS a, ten AS b;
--#
-- source: t/hypergraph_cost_model_sanity.test:12
CREATE TABLE thousand(x INT);
--#
-- source: t/hypergraph_cost_model_sanity.test:13
INSERT INTO thousand SELECT 10*a.x + b.x FROM hundred AS a, ten AS b;
--#
-- source: t/hypergraph_cost_model_sanity.test:15
CREATE TABLE t0(p INT PRIMARY KEY, s INT, c INT, KEY(s));
--#
-- source: t/hypergraph_cost_model_sanity.test:16
INSERT INTO t0 VALUES (0, 0, 0);
--#
-- source: t/hypergraph_cost_model_sanity.test:17
ANALYZE TABLE t0;
--#
-- source: t/hypergraph_cost_model_sanity.test:19
CREATE TABLE t1(p INT PRIMARY KEY, s INT, c INT, KEY(s));
--#
-- source: t/hypergraph_cost_model_sanity.test:20
INSERT INTO t1 SELECT a.x, a.x, a.x FROM ten AS a;
--#
-- source: t/hypergraph_cost_model_sanity.test:23
CREATE TABLE t2(p INT PRIMARY KEY, s INT, c INT, KEY(s));
--#
-- source: t/hypergraph_cost_model_sanity.test:24
INSERT INTO t2 SELECT a.x, a.x, a.x FROM hundred AS a;
--#
-- source: t/hypergraph_cost_model_sanity.test:27
CREATE TABLE t3(p INT PRIMARY KEY, s INT, c INT, KEY(s));
--#
-- source: t/hypergraph_cost_model_sanity.test:28
INSERT INTO t3 SELECT a.x, a.x, a.x FROM thousand AS a;
--#
-- source: t/hypergraph_cost_model_sanity.test:33
EXPLAIN FORMAT=TREE SELECT * FROM t0;
--#
-- source: t/hypergraph_cost_model_sanity.test:37
EXPLAIN FORMAT=TREE SELECT * FROM t2;
--#
-- source: t/hypergraph_cost_model_sanity.test:39
EXPLAIN FORMAT=TREE SELECT * FROM t3;
--#
-- source: t/hypergraph_cost_model_sanity.test:43
EXPLAIN FORMAT=TREE SELECT s FROM t3;
--#
-- source: t/hypergraph_cost_model_sanity.test:49
EXPLAIN FORMAT=TREE SELECT * FROM t3 WHERE s < 10;
--#
-- source: t/hypergraph_cost_model_sanity.test:54
EXPLAIN FORMAT=TREE SELECT * FROM t3 WHERE s < 500;
--#
-- source: t/hypergraph_cost_model_sanity.test:58
EXPLAIN FORMAT=TREE SELECT s FROM t3 ORDER BY s;
--#
-- source: t/hypergraph_cost_model_sanity.test:63
EXPLAIN FORMAT=TREE SELECT * FROM t3 ORDER BY s;
--#
-- source: t/hypergraph_cost_model_sanity.test:67
EXPLAIN FORMAT=TREE SELECT * FROM t3 ORDER BY s LIMIT 10;
--#
-- source: t/hypergraph_cost_model_sanity.test:71
EXPLAIN FORMAT=TREE SELECT * FROM t3 WHERE p = 0;
--#
-- source: t/hypergraph_cost_model_sanity.test:75
EXPLAIN FORMAT=TREE SELECT * FROM t3, t2 WHERE t3.c = t2.c;
--#
-- source: t/hypergraph_cost_model_sanity.test:83
EXPLAIN FORMAT=TREE SELECT * FROM t3, t0 WHERE t3.c = t0.c;
--#
-- source: t/hypergraph_cost_model_sanity.test:87
EXPLAIN FORMAT=TREE SELECT * FROM t3, t1 WHERE t3.p = t1.p;
--#
-- source: t/hypergraph_cost_model_sanity.test:89
EXPLAIN FORMAT=TREE SELECT * FROM t3, t1 WHERE t3.s = t1.c;
--#
-- source: t/hypergraph_cost_model_sanity.test:92
CREATE TABLE t_wide(p INT PRIMARY KEY, s INT,
c0 INT, c1 INT, c2 INT, c3 INT, c4 INT, c5 INT, c6 INT, c7 INT,
c8 INT, c9 INT, c10 INT, c11 INT, c12 INT, c13 INT, c14 INT, c15 INT,
KEY(s));
--#
-- source: t/hypergraph_cost_model_sanity.test:97
INSERT INTO t_wide SELECT a.x, a.x,
a.x, a.x, a.x, a.x, a.x, a.x, a.x, a.x,
a.x, a.x, a.x, a.x, a.x, a.x, a.x, a.x
FROM hundred AS a;
--#
-- source: t/hypergraph_cost_model_sanity.test:101
ANALYZE TABLE t_wide;
--#
-- source: t/hypergraph_cost_model_sanity.test:111
EXPLAIN FORMAT=TREE SELECT * FROM t2 AS t WHERE t.s < 33;
--#
-- source: t/hypergraph_cost_model_sanity.test:115
EXPLAIN FORMAT=TREE SELECT * FROM t_wide AS t WHERE t.s < 33;
--#
-- source: t/hypergraph_cost_model_sanity.test:117
DROP TABLE t_wide;
--#
-- source: t/hypergraph_cost_model_sanity.test:121
CREATE TABLE t(s0 INT, s1 INT, s2 INT, s3 INT, KEY(s0), KEY(s1), KEY(s2), KEY(s3));
--#
-- source: t/hypergraph_cost_model_sanity.test:122
INSERT INTO t SELECT a.x, a.x DIV 10, a.x DIV 100, a.x DIV 1000 FROM thousand AS a;
--#
-- source: t/hypergraph_cost_model_sanity.test:127
EXPLAIN FORMAT=TREE SELECT * FROM t WHERE s0 = 0;
--#
-- source: t/hypergraph_cost_model_sanity.test:129
EXPLAIN FORMAT=TREE SELECT * FROM t WHERE s1 = 0;
--#
-- source: t/hypergraph_cost_model_sanity.test:134
EXPLAIN FORMAT=TREE SELECT * FROM t WHERE s3 = 0;
--#
-- source: t/hypergraph_cost_model_sanity.test:137
DROP TABLE ten, hundred, thousand, t0, t1, t2, t3;
--#
-- source: t/hypergraph_hash_join_cost.test:6
SET @old_histogram_generation_max_mem_size=@@histogram_generation_max_mem_size;
--#
-- source: t/hypergraph_hash_join_cost.test:7
SET @old_join_buffer_size=@@join_buffer_size;
--#
-- source: t/hypergraph_hash_join_cost.test:8
SET @old_cte_max_recursion_depth=@@cte_max_recursion_depth;
--#
-- source: t/hypergraph_index_on_derived.test:15
(SELECT 1 UNION ALL SELECT n+1 FROM qn WHERE n<25)
SELECT n,REGEXP_SUBSTR(trace,
'"(.*considered during planning| - <auto_key[0-9]+> : ).*',1,n) AS line
FROM qn, INFORMATION_SCHEMA.OPTIMIZER_TRACE ORDER BY n) dt
WHERE line IS NOT NULL;
--#
-- source: t/hypergraph_index_on_derived.test:23
CREATE TABLE t1 (a INT primary key, b INT, c INT, d INT);
--#
-- source: t/hypergraph_index_on_derived.test:25
INSERT INTO t1
WITH RECURSIVE qn(n) AS
(SELECT 0 UNION ALL SELECT n+1 FROM qn WHERE n<100)
SELECT n, n%11, n%13, n%17 FROM qn;
--#
-- source: t/hypergraph_index_on_derived.test:30
ANALYZE TABLE t1 UPDATE HISTOGRAM ON b, c, d;
--#
-- source: t/hypergraph_index_on_derived.test:34
EXPLAIN FORMAT=TREE WITH cte1 AS
(SELECT sum(x1.b + x2.b) v1, x1.d v2 FROM t1 x1, t1 x2 WHERE x1.c=x2.c
 GROUP BY x1.d)
SELECT 1 FROM t1 y1, t1 y2 WHERE y1.b=y2.b and y2.c >
  (SELECT AVG(v1) FROM cte1 WHERE y2.d=v2);
--#
-- source: t/hypergraph_index_on_derived.test:43
EXPLAIN FORMAT=TREE WITH cte1 AS
(SELECT SUM(x1.b + x2.b) v1, x1.d v2, MAX(x1.b + x2.b) v3 FROM t1 x1, t1 x2
  WHERE x1.c=x2.c GROUP BY x1.d)
SELECT 1 FROM t1 y1, t1 y2 WHERE y1.b=y2.b AND y2.c >
(SELECT AVG(v1) FROM cte1 d1 WHERE y2.d=v2 AND v1 >
  (SELECT AVG(d2.v2) FROM cte1 d2 WHERE d1.v3=d2.v1));
--#
-- source: t/hypergraph_index_on_derived.test:53
EXPLAIN FORMAT=TREE WITH cte1 AS
(SELECT SUM(x1.b + x2.b) v1, x1.d v2, MAX(x1.b + x2.b) v3 FROM t1 x1, t1 x2
  WHERE x1.c=x2.c GROUP BY x1.d)
SELECT 1 FROM cte1 d1 where v1=2 UNION SELECT 1 FROM cte1 d2 where v2=3;
--#
-- source: t/hypergraph_index_on_derived.test:63
INSERT INTO t1 VALUES (0,0), (1,2), (2,2);
--#
-- source: t/hypergraph_index_on_derived.test:65
ANALYZE TABLE t1 UPDATE HISTOGRAM ON a,b;
--#
-- source: t/hypergraph_index_on_derived.test:68
CREATE VIEW v1 AS SELECT MAX(a) m, b FROM t1 GROUP BY b;
--#
-- source: t/hypergraph_index_on_derived.test:71
EXPLAIN FORMAT=tree WITH cte1 AS (SELECT MAX(a) m, b FROM t1 GROUP BY b)
SELECT * FROM cte1 x1 NATURAL JOIN cte1 x2 NATURAL JOIN cte1 x3;
--#
-- source: t/hypergraph_index_on_derived.test:77
EXPLAIN FORMAT=tree SELECT * FROM v1 x1 NATURAL JOIN v1 x2 NATURAL JOIN v1 x3;
--#
-- source: t/hypergraph_index_on_derived.test:81
EXPLAIN FORMAT=TREE WITH u AS (SELECT * FROM t1 UNION ALL SELECT * FROM t1)
SELECT * FROM  u AS u1 NATURAL JOIN u AS u2;
--#
-- source: t/hypergraph_index_on_derived.test:87
EXPLAIN FORMAT=tree WITH cte1 AS (SELECT MAX(a) m, b FROM t1 GROUP BY b)
SELECT * FROM cte1 x1, cte1 x2, cte1 x3 WHERE x1.m=x2.m AND x2.b=x3.b;
--#
-- source: t/hypergraph_index_on_derived.test:103
SET optimizer_switch="subquery_to_derived=on";
--#
-- source: t/hypergraph_index_on_derived.test:108
SELECT MAX(t1.f1), (SELECT COUNT(f1) FROM t1) FROM
  (t1 JOIN (SELECT * FROM (SELECT DISTINCT * FROM t1) AS dt) AS t2 ON 1)
  WHERE ((SELECT f1 FROM t1) IS NULL);
--#
-- source: t/hypergraph_index_on_derived.test:119
CREATE TABLE t (f1 INT PRIMARY KEY, f2 INT);
--#
-- source: t/hypergraph_index_on_derived.test:120
INSERT INTO t VALUES (1, 1), (2, 3), (3, 2), (4, 4);
--#
-- source: t/hypergraph_index_on_derived.test:122
SELECT   *
FROM t AS t1,
     t AS t2,
     (SELECT * FROM t) AS t3
WHERE t3.f1 = t1.f1 + 1 AND t3.f1 = t2.f2;
--#
-- source: t/hypergraph_io_cost.test:11
SET SESSION cte_max_recursion_depth=110000;
--#
-- source: t/hypergraph_io_cost.test:13
CREATE VIEW num_1e5 AS
WITH RECURSIVE qn(n) AS (SELECT 0 UNION ALL SELECT n+1 FROM qn WHERE n<1e5)
SELECT n FROM qn;
--#
-- source: t/hypergraph_io_cost.test:17
CREATE TABLE t1(
  pk INT NOT NULL PRIMARY KEY,
  a INT NOT NULL,
  b INT NOT NULL,
  fill VARCHAR(500) NOT NULL,
  KEY k1(a)
) ENGINE=InnoDB, CHARSET=latin1;
--#
-- source: t/hypergraph_io_cost.test:25
INSERT INTO t1
SELECT n, FLOOR(RAND(0)*1e5), FLOOR(RAND(1)*1e5), REPEAT('A',500) FROM num_1e5;
--#
-- source: t/hypergraph_io_cost.test:28
SET SESSION cte_max_recursion_depth= @old_cte_max_recursion_depth;
--#
-- source: t/hypergraph_io_cost.test:29
DROP VIEW num_1e5;
--#
-- source: t/hypergraph_io_cost.test:35
SELECT @@innodb_buffer_pool_size=24*1024*1024;
--#
-- source: t/hypergraph_io_cost.test:39
EXPLAIN FORMAT=TREE SELECT b FROM t1 WHERE a<10;
--#
-- source: t/hypergraph_io_cost.test:43
EXPLAIN FORMAT=TREE SELECT b FROM t1 WHERE a<1000;
--#
-- source: t/hypergraph_io_cost.test:47
EXPLAIN FORMAT=TREE SELECT b FROM t1 WHERE a<3000;
--#
-- source: t/hypergraph_io_cost.test:51
EXPLAIN FORMAT=TREE SELECT * FROM t1 x1, t1 x2 WHERE x1.pk<10 AND x1.b=x2.a;
--#
-- source: t/hypergraph_io_cost.test:55
EXPLAIN FORMAT=TREE SELECT * FROM t1 x1, t1 x2 WHERE x1.pk<1000 AND x1.b=x2.a;
--#
-- source: t/hypergraph_io_cost.test:59
EXPLAIN FORMAT=TREE SELECT * FROM t1 x1, t1 x2 WHERE x1.pk<3000 AND x1.b=x2.a;
--#
-- source: t/hypergraph_io_cost_debug.test:12
CREATE FUNCTION check_cost_ratio(plan1 JSON, plan2 JSON, ratio DOUBLE,
  tolerance DOUBLE)
  RETURNS BOOLEAN DETERMINISTIC
  RETURN ABS(JSON_EXTRACT(plan1, "$.query_plan.estimated_total_cost")
         / JSON_EXTRACT(plan2, "$.query_plan.estimated_total_cost") - ratio)
         < ratio * tolerance;
--#
-- source: t/hypergraph_io_cost_debug.test:20
SET SESSION cte_max_recursion_depth=1100;
--#
-- source: t/hypergraph_io_cost_debug.test:22
CREATE VIEW num_1e3 AS
WITH RECURSIVE qn(n) AS (SELECT 0 UNION ALL SELECT n+1 FROM qn WHERE n<1e3)
SELECT n FROM qn;
--#
-- source: t/hypergraph_io_cost_debug.test:34
INSERT INTO t1
SELECT n, FLOOR(RAND(0)*1e3), FLOOR(RAND(1)*1e3), REPEAT('A',500) FROM num_1e3;
--#
-- source: t/hypergraph_io_cost_debug.test:42
SELECT check_cost_ratio(@explain50, @explain0, 0.5, 0.05);
--#
-- source: t/hypergraph_io_cost_debug.test:48
SET DEBUG="d,in_memory_0";
--#
-- source: t/hypergraph_io_cost_debug.test:51
SET DEBUG="d,in_memory_50";
--#
-- source: t/hypergraph_io_cost_debug.test:61
EXPLAIN FORMAT=TREE SELECT pk FROM t1 WHERE a=0;
--#
-- source: t/hypergraph_io_cost_debug.test:73
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE a<10;
--#
-- source: t/hypergraph_io_cost_debug.test:85
EXPLAIN FORMAT=TREE SELECT pk FROM t1 WHERE a<10;
--#
-- source: t/hypergraph_io_cost_debug.test:101
SELECT check_cost_ratio(@explain_1_row, @explain_2_rows, 1.0, 0.01);
--#
-- source: t/hypergraph_io_cost_debug.test:105
EXPLAIN FORMAT=TREE SELECT b FROM t1 WHERE a<100;
--#
-- source: t/hypergraph_io_cost_debug.test:108
SET DEBUG="d,in_memory_100";
--#
-- source: t/hypergraph_io_cost_debug.test:125
SELECT check_cost_ratio(@explain_non_covering, @explain_covering, 13.0, 0.05);
--#
-- source: t/hypergraph_io_cost_debug.test:130
CREATE TABLE t2(
  pk INT NOT NULL PRIMARY KEY,
  t1 LONGTEXT
);
--#
-- source: t/hypergraph_io_cost_debug.test:136
INSERT INTO t2
SELECT n, REPEAT('A',12*1024) FROM num_1e3 WHERE n<10;
--#
-- source: t/hypergraph_io_cost_debug.test:145
SELECT check_cost_ratio(@lob, @no_lob, 16.0, 0.05);
--#
-- source: t/hypergraph_io_cost_debug.test:149
DROP FUNCTION  check_cost_ratio;
--#
-- source: t/hypergraph_io_cost_debug.test:152
DROP VIEW num_1e3;
--#
-- source: t/hypergraph_oom.test:15
set optimizer_max_subgraph_pairs=10000;
--#
-- source: t/hypergraph_oom.test:17
CREATE TABLE t1 ( c INTEGER, b INTEGER, a INTEGER, KEY (b), KEY (a) );
--#
-- source: t/hypergraph_oom.test:18
CREATE TABLE t2 ( pk INTEGER, b INTEGER, KEY (pk), KEY (b) );
--#
-- source: t/hypergraph_oom.test:19
CREATE TABLE t3 ( a INTEGER, KEY (a) );
--#
-- source: t/hypergraph_oom.test:20
CREATE TABLE t4 ( b INTEGER, c INTEGER, a INTEGER, pk INTEGER, KEY (b), KEY (a) );
--#
-- source: t/hypergraph_oom.test:21
CREATE TABLE t5 ( b INTEGER, a INTEGER, KEY (b), KEY (a) );
--#
-- source: t/hypergraph_oom.test:22
CREATE TABLE t7 ( pk INTEGER, a INTEGER, KEY (pk), KEY (a) );
--#
-- source: t/hypergraph_oom.test:23
CREATE TABLE t8 ( pk INTEGER, c INTEGER, a INTEGER, b INTEGER, KEY (pk), KEY (b), KEY (a) );
--#
-- source: t/hypergraph_oom.test:24
CREATE TABLE t12 ( b INTEGER, pk INTEGER, c INTEGER, a INTEGER, KEY (pk), KEY (b), KEY (a) );
--#
-- source: t/hypergraph_oom.test:25
CREATE TABLE t13 ( pk INTEGER, a INTEGER, KEY (pk), KEY (a) );
--#
-- source: t/hypergraph_oom.test:27
INSERT INTO t1 VALUES (1,56,1), (0,4,3), (2,79,0), (2,29,1), (0,80,2), (NULL,30,0), (3,2,3), (0,21,2), (2,61,0), (0,37,0), (NULL,85,2), (3,1,2), (2,19,2), (1,72,3), (0,6,3), (2,28,0), (0,84,3), (1,12,2), (3,0,2), (1,96,1), (2,86,3), (2,18,3), (NULL,78,1), (1,47,2), (1,65,2), (1,3,0);
--#
-- source: t/hypergraph_oom.test:28
INSERT INTO t2 VALUES (1,37), (2,42), (3,2), (4,15), (5,53), (6,0), (7,62), (8,14), (9,1), (10,52), (11,10), (12,82), (13,47), (14,63), (15,NULL), (16,23), (17,4), (18,24), (19,35), (20,56), (21,31);
--#
-- source: t/hypergraph_oom.test:29
INSERT INTO t3 VALUES (3), (3), (3), (2), (2), (0), (0), (2), (3), (0), (2), (0), (1), (1), (0), (2), (1), (1), (2), (0);
--#
-- source: t/hypergraph_oom.test:30
INSERT INTO t4 VALUES (15,1,0,1), (49,2,2,2), (7,0,2,3), (24,2,2,4), (21,2,2,5), (58,3,2,6), (59,1,0,7), (14,1,0,8), (23,0,0,9), (80,NULL,NULL,10), (31,3,3,11), (71,1,3,12), (38,1,0,13), (66,0,2,14), (9,1,2,15), (16,2,0,16), (NULL,0,3,17), (99,1,2,18), (NULL,2,3,19), (44,0,1,20), (17,3,0,21), (3,0,1,22), (62,0,1,23), (37,0,3,24), (64,0,0,25), (65,3,2,26), (39,2,0,27), (28,1,3,28), (82,1,1,29), (8,1,3,30), (92,0,2,31), (0,1,3,32), (4,3,1,33), (87,0,2,34), (97,0,3,51), (NULL,0,1,52), (20,2,0,53), (NULL,0,3,54), (1,0,3,55), (NULL,NULL,1,56), (77,1,3,57), (27,2,0,58), (18,NULL,3,59), (47,1,2,60), (2,1,3,61), (NULL,1,1,62), (84,0,1,63), (41,2,2,64), (98,0,1,65), (NULL,3,1,66), (53,3,0,67), (42,3,0,68), (94,2,2,69), (52,0,3,70), (NULL,2,1,71);
--#
-- source: t/hypergraph_oom.test:31
INSERT INTO t5 VALUES (86,0), (37,2), (31,2), (6,3), (2,0), (15,0), (41,1), (78,1), (55,1), (4,1), (5,1), (80,3), (32,1), (NULL,2), (9,2), (38,0), (83,2), (85,1), (44,2), (8,3), (10,2), (96,3);
--#
-- source: t/hypergraph_oom.test:32
INSERT INTO t7 VALUES (1,3), (2,3), (3,3), (4,0), (5,1), (6,2), (7,2), (8,3), (9,2), (10,2), (11,3), (12,1), (13,0), (14,0), (15,2), (16,3), (17,3), (18,3), (19,1), (20,0), (21,2), (22,2), (23,0), (24,2);
--#
-- source: t/hypergraph_oom.test:33
INSERT INTO t8 VALUES (1,0,1,11), (2,0,0,77), (3,3,1,90), (4,3,3,5), (5,2,2,73), (6,1,1,13), (7,2,1,14), (8,0,1,55), (9,2,3,29), (10,0,2,63), (11,1,NULL,76), (12,2,1,10), (13,0,2,41), (14,0,3,50), (15,3,1,0), (16,0,2,18), (17,0,0,61), (18,0,1,80), (19,0,0,9), (20,3,3,NULL), (21,1,1,62), (22,0,NULL,92), (23,2,2,1), (24,0,0,17), (25,1,0,43), (26,2,1,53), (27,1,2,31), (28,1,0,79), (29,2,2,30);
--#
-- source: t/hypergraph_oom.test:34
INSERT INTO t12 VALUES (15,1,3,3), (49,2,1,2), (8,3,1,2), (32,4,0,3), (NULL,5,1,2), (73,6,0,NULL), (3,7,2,1), (25,8,1,2), (5,9,3,2), (71,10,1,0), (85,11,2,0), (89,12,2,3), (39,13,3,0), (18,14,NULL,3), (84,15,3,2), (11,16,0,1), (7,17,2,1), (87,18,3,2), (86,19,1,3), (95,20,1,3), (72,21,1,1), (23,22,0,1), (1,23,2,0), (43,24,1,3), (22,25,3,0), (6,26,1,1), (92,27,3,2), (14,28,3,1), (62,29,0,2), (19,30,3,3);
--#
-- source: t/hypergraph_oom.test:35
INSERT INTO t13 VALUES (1,0), (2,1), (3,0), (4,0), (5,2), (6,0), (7,NULL), (8,1), (9,0), (10,3), (11,2), (12,NULL), (13,0), (14,0), (15,1), (16,1), (17,1), (18,0);
--#
-- source: t/hypergraph_oom.test:37
ANALYZE TABLE t1,t2,t3,t4,t5,t7,t8,t12,t13;
--#
-- source: t/hypergraph_oom.test:39
SELECT DISTINCT
  1
FROM
  t7
  JOIN t8 ON t7.pk = t8.pk
  JOIN t4 AS t6 ON t6.c = t7.pk
  JOIN (
    t4 AS t9
    JOIN t1 AS t10 ON t9.a = t10.a AND t9.b = t10.b
  ) ON t8.a = t10.a AND t6.b = t10.b
  JOIN t8 AS t11 ON t8.b = t11.c
  JOIN t12 ON t8.c = t12.c AND t10.a = t12.a AND t8.b = t12.b
  JOIN t5 ON t5.a = t10.c AND t5.b = t12.pk
  JOIN t13 ON t6.b = t13.pk
  JOIN t4 ON t4.a = t11.a
  JOIN t3 ON t3.a = t10.b
  JOIN t2 ON t2.pk = t7.a
  JOIN t1 ON t1.a = t12.b
WHERE
  t10.c < 8
  AND t6.pk = 6
  AND t2.b <> 3;
--#
-- source: t/hypergraph_oom.test:62
DROP TABLE t1,t2,t3,t4,t5,t7,t8,t12,t13;
--#
-- source: t/ignore_strict.test:35
CREATE TABLE t1 (a int) ENGINE = InnoDB PARTITION BY HASH (a) PARTITIONS 2;
--#
-- source: t/ignore_strict.test:36
INSERT INTO t1 VALUES (0), (1), (2), (3);
--#
-- source: t/ignore_strict.test:37
CREATE VIEW v1 AS SELECT a FROM t1 PARTITION (p0);
--#
-- source: t/ignore_strict.test:41
INSERT INTO v1 VALUES (10),(11);
--#
-- source: t/ignore_strict.test:42
INSERT IGNORE INTO v1 VALUES (10),(11);
--#
-- source: t/ignore_strict.test:43
UPDATE IGNORE v1 SET a=11 WHERE a=2;
--#
-- source: t/ignore_strict.test:55
INSERT INTO t1 VALUES (2), (3), (5);
--#
-- source: t/ignore_strict.test:57
INSERT INTO t1 VALUES (2),(4);
--#
-- source: t/ignore_strict.test:58
INSERT IGNORE INTO t1 VALUES (2),(4);
--#
-- source: t/ignore_strict.test:61
UPDATE t1 SET a=a+1;
--#
-- source: t/ignore_strict.test:62
UPDATE IGNORE t1 SET a=a+1;
--#
-- source: t/ignore_strict.test:69
CREATE TABLE t1 (a INT PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: t/ignore_strict.test:70
CREATE TABLE t2 (b INT, FOREIGN KEY(b) REFERENCES t1(a)) ENGINE = InnoDB;
--#
-- source: t/ignore_strict.test:71
CREATE TABLE t3 (c INT PRIMARY KEY, FOREIGN KEY(c) REFERENCES t2(b)) ENGINE = InnoDB;
--#
-- source: t/ignore_strict.test:72
INSERT INTO t1 VALUES (1), (2), (5);
--#
-- source: t/ignore_strict.test:76
INSERT IGNORE INTO t3 VALUES (1), (2);
--#
-- source: t/ignore_strict.test:78
UPDATE t3 SET c=2 where c=1;
--#
-- source: t/ignore_strict.test:79
UPDATE IGNORE t3 SET c=2 where c=1;
--#
-- source: t/ignore_strict.test:83
DELETE IGNORE FROM t1;
--#
-- source: t/ignore_strict.test:86
UPDATE t2 SET b=b+5;
--#
-- source: t/ignore_strict.test:87
UPDATE IGNORE t2 SET b=b+5;
--#
-- source: t/ignore_strict.test:90
DROP TABLE t3,t2,t1;
--#
-- source: t/ignore_strict.test:94
CREATE TABLE t1 (a INT) ENGINE = InnoDB;
--#
-- source: t/ignore_strict.test:95
INSERT INTO t1 VALUES (1),(NULL),(2);
--#
-- source: t/ignore_strict.test:100
UPDATE IGNORE t1 SET a=NULL WHERE a=0;
--#
-- source: t/ignore_strict.test:105
INSERT IGNORE INTO t1 VALUES (NULL);
--#
-- source: t/ignore_strict.test:107
INSERT IGNORE INTO t1 VALUES (NULL),(3);
--#
-- source: t/ignore_strict.test:110
CREATE TABLE t1(a INT, b INT) ENGINE = InnoDB;
--#
-- source: t/ignore_strict.test:111
CREATE TABLE t2(a INT, b INT NOT NULL) ENGINE = InnoDB;
--#
-- source: t/ignore_strict.test:112
INSERT INTO t1 VALUES(1, NULL),(2,NULL);
--#
-- source: t/ignore_strict.test:113
INSERT INTO t2 VALUES (1,3), (2,4);
--#
-- source: t/ignore_strict.test:116
UPDATE IGNORE t1,t2 SET t2.b=NULL;
--#
-- source: t/ignore_strict.test:127
CREATE TABLE t2 (b INT PRIMARY KEY, FOREIGN KEY(b) REFERENCES t1(a)) ENGINE = InnoDB;
--#
-- source: t/ignore_strict.test:128
CREATE TABLE t3 (c INT PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: t/ignore_strict.test:131
INSERT INTO t3 VALUES (1),(2),(3),(4),(5);
--#
-- source: t/ignore_strict.test:133
CREATE TRIGGER post_insert_t1 AFTER INSERT ON t1
FOR EACH ROW BEGIN
  INSERT INTO t3 VALUES(5);
END|
CREATE TRIGGER post_update_t1 AFTER UPDATE ON t1
FOR EACH ROW BEGIN
  INSERT INTO t3 VALUES(4);
END|
DELIMITER ;|
--error ER_DUP_ENTRY
INSERT IGNORE INTO t1 VALUES(3);
SELECT * FROM t1;
--error ER_DUP_ENTRY
UPDATE IGNORE t1 SET a=3 WHERE a=2;
SELECT * FROM t1;

DROP TRIGGER post_insert_t1;
DROP TRIGGER post_update_t1;

DELIMITER;
--#
-- source: t/ignore_strict.test:657
CREATE PROCEDURE p1()
BEGIN
  
  DECLARE too_few_records CONDITION FOR SQLSTATE '01000';
  SIGNAL too_few_records SET MYSQL_ERRNO = 1261;
END |

DELIMITER ;|

--echo 
CALL p1();

--echo 
DROP PROCEDURE p1;
--echo 
SET sql_mode= @org_mode;

--echo 
--echo 
--echo 
--echo 
CREATE TABLE t1(a INT);
SET @org_safe_updates= @@sql_safe_updates;
SET SESSION sql_safe_updates=ON;

--error ER_UPDATE_WITHOUT_KEY_IN_SAFE_MODE
DELETE IGNORE FROM t1 WHERE a=1;
DROP TABLE t1;
SET sql_safe_updates= @org_safe_updates;

--echo 
--echo 
--echo 
CREATE TABLE t1(c0 INT);
INSERT INTO t1 VALUES (1), (2);
SET @@SESSION.OPTIMIZER_SWITCH = 'subquery_to_derived=on';
--error ER_SUBQUERY_NO_1_ROW
INSERT IGNORE INTO t1 (SELECT (SELECT t1.c0 FROM t1) FROM t1);
SET @@SESSION.OPTIMIZER_SWITCH = 'subquery_to_derived=default';
DROP TABLE t1;
--#
-- source: t/implicit_char_to_num_conversion.test:17
DROP TABLE IF EXISTS t5;
--#
-- source: t/implicit_char_to_num_conversion.test:26
INSERT INTO t5 VALUES (0), (1), (2);
--#
-- source: t/implicit_char_to_num_conversion.test:27
SELECT HEX(c1) FROM t5 ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:31
SELECT HEX(c1) FROM t5 WHERE c1 = b'1' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:32
SELECT HEX(c1) FROM t5 WHERE c1 <=> b'1' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:33
SELECT HEX(c1) FROM t5 WHERE c1 != b'1' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:36
SELECT HEX(c1) FROM t5 WHERE c1 >= '1' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:37
SELECT HEX(c1) FROM t5 WHERE c1 <= '1' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:38
SELECT HEX(c1) FROM t5 WHERE c1 < '1' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:39
SELECT HEX(c1) FROM t5 WHERE c1 > '0' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:45
INSERT INTO t5 VALUES (95.95), (-10.10), (1), (0);
--#
-- source: t/implicit_char_to_num_conversion.test:46
SELECT c1 FROM t5 ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:52
SELECT c1 FROM t5 WHERE c1 >= '95' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:53
SELECT c1 FROM t5 WHERE c1 <= '10.10' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:54
SELECT c1 FROM t5 WHERE c1 != '1' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:55
SELECT c1 FROM t5 WHERE c1 < '1' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:56
SELECT c1 FROM t5 WHERE c1 > '0' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:62
INSERT INTO t5 VALUES (95), (10),(11),(-8);
--#
-- source: t/implicit_char_to_num_conversion.test:65
SELECT c1 FROM t5 WHERE c1 = '10' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:66
SELECT c1 FROM t5 WHERE c1 <=> '10' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:68
SELECT c1 FROM t5 WHERE c1 <= '11' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:69
SELECT c1 FROM t5 WHERE c1 != '-8' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:70
SELECT c1 FROM t5 WHERE c1 < '11' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:71
SELECT c1 FROM t5 WHERE c1 > '10' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:77
INSERT INTO t5 VALUES (395), (-200), (100), (111);
--#
-- source: t/implicit_char_to_num_conversion.test:80
SELECT c1 FROM t5 WHERE c1 = '100' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:81
SELECT c1 FROM t5 WHERE c1 <=> '100' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:82
SELECT c1 FROM t5 WHERE c1 >= '395' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:83
SELECT c1 FROM t5 WHERE c1 <= '-200' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:84
SELECT c1 FROM t5 WHERE c1 != '100' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:85
SELECT c1 FROM t5 WHERE c1 < '111' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:86
SELECT c1 FROM t5 WHERE c1 > '111' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:92
INSERT INTO t5 VALUES (-8388607), (311),(215),(88608);
--#
-- source: t/implicit_char_to_num_conversion.test:95
SELECT c1 FROM t5 WHERE c1 = '311' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:96
SELECT c1 FROM t5 WHERE c1 <=> '311' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:97
SELECT c1 FROM t5 WHERE c1 >= '215' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:98
SELECT c1 FROM t5 WHERE c1 <= '88608' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:99
SELECT c1 FROM t5 WHERE c1 != '-8388607' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:100
SELECT c1 FROM t5 WHERE c1 < '215' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:101
SELECT c1 FROM t5 WHERE c1 > '215' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:107
INSERT INTO t5 VALUES (-2147483647), (1011),(15),(9388607);
--#
-- source: t/implicit_char_to_num_conversion.test:110
SELECT c1 FROM t5 WHERE c1 = '9388607' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:111
SELECT c1 FROM t5 WHERE c1 <=> '9388607' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:112
SELECT c1 FROM t5 WHERE c1 >= '15' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:113
SELECT c1 FROM t5 WHERE c1 <= '1011' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:114
SELECT c1 FROM t5 WHERE c1 != '-2147483647' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:115
SELECT c1 FROM t5 WHERE c1 < '15' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:116
SELECT c1 FROM t5 WHERE c1 > '15' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:122
INSERT INTO t5 VALUES (-9223372036854775807), (12011),(500),(3372036854775808);
--#
-- source: t/implicit_char_to_num_conversion.test:125
SELECT c1 FROM t5 WHERE c1 = '-9223372036854775807' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:126
SELECT c1 FROM t5 WHERE c1 <=> '-9223372036854775807' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:127
SELECT c1 FROM t5 WHERE c1 >= '12011' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:128
SELECT c1 FROM t5 WHERE c1 <= '500' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:129
SELECT c1 FROM t5 WHERE c1 != '3372036854775808' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:130
SELECT c1 FROM t5 WHERE c1 < '12011' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:131
SELECT c1 FROM t5 WHERE c1 > '12011' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:137
INSERT INTO t5 VALUES (95.95), (11.11),(5),(-908.92);
--#
-- source: t/implicit_char_to_num_conversion.test:140
SELECT c1 FROM t5 WHERE c1 = '11.11' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:141
SELECT c1 FROM t5 WHERE c1 <=> '11.11' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:142
SELECT c1 FROM t5 WHERE c1 >= '5' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:143
SELECT c1 FROM t5 WHERE c1 <= '95.95' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:144
SELECT c1 FROM t5 WHERE c1 != '-908.92' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:145
SELECT c1 FROM t5 WHERE c1 < '95.95' ORDER BY c1;
--#
-- source: t/implicit_char_to_num_conversion.test:146
SELECT c1 FROM t5 WHERE c1 > '-908.92' ORDER BY c1;
--#
-- source: t/implicit_commit.test:9
CREATE TABLE t1 (a INT, KEY a(a)) ENGINE=INNODB;
--#
-- source: t/implicit_commit.test:11
CREATE TABLE t3 (a INT) ENGINE=InnoDB;
--#
-- source: t/implicit_commit.test:13
CREATE TABLE trans (a INT) ENGINE=INNODB;
--#
-- source: t/import.test:22
CREATE TABLE s1.t1(i VARCHAR(32)) ENGINE MYISAM;
--#
-- source: t/import.test:23
INSERT INTO s1.t1 VALUES ('abc'), ('DEF'), ('Ghi'), ('ghI');
--#
-- source: t/import.test:24
SELECT I FROM s1.t1 ORDER BY i;
--#
-- source: t/import.test:42
DROP SCHEMA s2;
--#
-- source: t/import.test:65
CREATE TABLE t1(i VARCHAR(32)) ENGINE MYISAM;
--#
-- source: t/import.test:66
INSERT INTO t1 VALUES ('abc'), ('DEF'), ('Ghi'), ('ghI');
--#
-- source: t/import.test:67
SELECT i FROM t1 ORDER BY i;
--#
-- source: t/import.test:91
CREATE TABLE t1 (i int) ENGINE MYISAM;
--#
-- source: t/import.test:107
CREATE TABLE t1(i INT) ENGINE MYISAM;
--#
-- source: t/import.test:113
INSERT INTO t1 VALUES ('AAA'), ('BBB'), ('CCC');
--#
-- source: t/import.test:167
CREATE TABLE t1(i INT) ENGINE=MYISAM;
--#
-- source: t/import.test:213
CREATE TABLE s1.t1(i INT) ENGINE MYISAM;
--#
-- source: t/import.test:215
CREATE USER noimportforyou@localhost;
--#
-- source: t/import.test:216
REVOKE ALL ON *.* FROM noimportforyou@localhost;
--#
-- source: t/import.test:228
GRANT FILE ON *.* TO noimportforyou@localhost;
--#
-- source: t/import.test:240
GRANT CREATE ON *.* TO noimportforyou@localhost;
--#
-- source: t/import.test:254
REVOKE CREATE ON *.* FROM noimportforyou@localhost;
--#
-- source: t/import.test:256
GRANT CREATE ON s1.* TO noimportforyou@localhost;
--#
-- source: t/import.test:269
REVOKE CREATE ON s1.* FROM noimportforyou@localhost;
--#
-- source: t/import.test:271
GRANT CREATE ON s1.t1 TO noimportforyou@localhost;
--#
-- source: t/import.test:285
REVOKE FILE ON *.* FROM noimportforyou@localhost;
--#
-- source: t/import.test:299
DROP USER noimportforyou@localhost;
--#
-- source: t/import.test:307
CREATE TABLE t1 (i INT) ENGINE=MYISAM;
--#
-- source: t/import.test:308
INSERT INTO t1 VALUES (1), (3), (5);
--#
-- source: t/import.test:310
CREATE TABLE t2 (i INT) ENGINE=MYISAM;
--#
-- source: t/import.test:311
INSERT INTO t2 VALUES (2), (4), (6);
--#
-- source: t/import.test:323
CHECK TABLE v2;
--#
-- source: t/import.test:344
CREATE TABLE t1 (i INT) ENGINE MYISAM;
--#
-- source: t/import.test:346
SELECT * FROM t1 ORDER BY i;
--#
-- source: t/import.test:378
SELECT * FROM t1 ORDER BY k;
--#
-- source: t/import.test:401
ALTER SCHEMA s1 DEFAULT COLLATE latin1_bin;
--#
-- source: t/import.test:410
SELECT i FROM s1.t1 ORDER BY i;
--#
-- source: t/import.test:411
SHOW CREATE TABLE s1.t1;
--#
-- source: t/import.test:414
CREATE TABLE s1.t2(i VARCHAR(32));
--#
-- source: t/import.test:415
INSERT INTO s1.t2 VALUES ('abc'), ('DEF'), ('Ghi'), ('ghI');
--#
-- source: t/import.test:417
SELECT I FROM s1.t2 ORDER BY i;
--#
-- source: t/import.test:418
SHOW CREATE TABLE s1.t2;
--#
-- source: t/import.test:449
CALL mtr.add_suppression("Problem while dropping database. Can't remove database directory .* Please remove it manually.");
--#
-- source: t/import.test:474
CREATE TABLE T_CASE(i INT) ENGINE MYISAM;
--#
-- source: t/import.test:475
INSERT INTO T_CASE VALUES (1), (3), (5);
--#
-- source: t/import.test:476
SELECT * FROM T_CASE ORDER BY i;
--#
-- source: t/import.test:481
DROP TABLE T_CASE;
--#
-- source: t/import.test:524
SELECT i FROM t_case ORDER BY i;
--#
-- source: t/import.test:525
DROP TABLE t_case;
--#
-- source: t/import.test:593
CREATE TABLE t1 (i INT DEFAULT 42, dt DATETIME(3) DEFAULT CURRENT_TIMESTAMP(3),
                 de DECIMAL(10,2), j INT GENERATED ALWAYS AS (42+i)) ENGINE=MYISAM;
--#
-- source: t/import.test:596
INSERT INTO t1(dt,de) VALUES ('2017-03-28 18:48:01', 1.1),
                             ('2017-03-28 18:48:02', 1.2),
                             ('2017-03-28 18:48:03', 1.5);
--#
-- source: t/import.test:644
SET SESSION sql_require_primary_key= ON;
--#
-- source: t/import.test:649
SET SESSION sql_require_primary_key= OFF;
--#
-- source: t/import.test:656
CREATE TABLE t1 (i INT UNIQUE KEY NOT NULL);
--#
-- source: t/import.test:680
CREATE TABLE t1 (f1 INT CHECK (f1 < 10)) ENGINE=MyISAM;
--#
-- source: t/import_debug.test:35
SET SESSION debug= '+d,sdi_import_commit_fail';
--#
-- source: t/import_debug.test:38
SET SESSION debug= '-d,sdi_import_commit_fail';
--#
-- source: t/import_empty_secure_file_priv.test:31
CREATE TABLE t1 (i int) ENGINE=MYISAM;
--#
-- source: t/import_empty_secure_file_priv.test:34
CREATE TABLE t2 (i int) ENGINE=MYISAM;
--#
-- source: t/import_schema_mismatch.test:9
CREATE TABLE t1 (a INT PRIMARY KEY) ENGINE=InnoDB ROW_FORMAT=COMPACT;
--#
-- source: t/import_schema_mismatch.test:17
CREATE TABLE t1 (a INT PRIMARY KEY) ENGINE=InnoDB ROW_FORMAT=DYNAMIC;
--#
-- source: t/import_symlink.test:26
INSERT INTO t1 VALUES (0), (2), (4);
--#
-- source: t/inconsistent_scan.test:1
create table bureau (
 id int(11) default null,
 c2 int(11) default null,
 c3 varchar(20),
 c4 varchar(20),
 c5 int(11) default null,
 c6 int(11) default null,
 c7 varchar(20),
 c8 varchar(20),
 c9 varchar(20),
 c10 int(11) default null,
 c11 double default null,
 c12 varchar(20),
 c13 varchar(20),
 c14 double default null,
 c15 varchar(20),
 c16 int(11) default null,
 amt_annuity varchar(20),
 key bureau (id,c2),
 key bureau_i2 (c2)
 ) engine=innodb default charset=utf8mb4 collate=utf8mb4_0900_ai_ci;
--#
-- source: t/inconsistent_scan.test:26
set big_tables=0;
--#
-- source: t/inconsistent_scan.test:27
create table t1 as
select id, c2, count(*) over w cnt,
       c3,
       c4, c5,
       c6, c7, c8,
       c9, c10, c11,
       c12, c13,
       c14, c15, c16
from bureau window w as (partition by id);
--#
-- source: t/inconsistent_scan.test:38
create table t2 as
select id, c2, count(*) over w cnt,
       c3,
       c4, c5,
       c6, c7, c8,
       c9, c10, c11,
       c12, c13,
       c14, c15, c16
from bureau window w as (partition by id);
--#
-- source: t/inconsistent_scan.test:48
create table t3 as
select * from t1 union select * from t2;
--#
-- source: t/inconsistent_scan.test:56
select count(*) from t2;
--#
-- source: t/inconsistent_scan.test:57
select count(*) from t3;
--#
-- source: t/inconsistent_scan.test:59
checksum table t1, t2, t3;
--#
-- source: t/inconsistent_scan.test:61
drop table bureau;
--#
-- source: t/index_merge_bug29952775.test:10
SET SESSION sort_buffer_size = 18446744073709551615;
--#
-- source: t/index_merge_bug29952775.test:11
CREATE TABLE t0(c0 INT UNIQUE, c1 INT UNIQUE);
--#
-- source: t/index_merge_bug29952775.test:12
INSERT INTO t0(c0) VALUES(1), (2), (3);
--#
-- source: t/index_merge_bug29952775.test:13
SELECT * FROM t0 WHERE NOT((t0.c1 IS NULL) AND ((t0.c0) != (1)));
--#
-- source: t/index_merge_bug29952775.test:15
SET SESSION sort_buffer_size = default;
--#
-- source: t/index_merge_bugs.test:7
CREATE TABLE t1 (
  id int auto_increment NOT NULL,
  c1 int NOT NULL ,
  c2 int NOT NULL,
  c3 int NOT NULL,
  PRIMARY KEY(id),
  KEY c1 (c1),
  KEY c2 (c2)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/index_merge_bugs.test:16
INSERT INTO t1(c1, c2, c3) VALUES (1, 1, 1);
--#
-- source: t/index_merge_bugs.test:17
INSERT INTO t1 (c1, c2, c3) SELECT c1+1, c2+1, c3+1 FROM t1;
--#
-- source: t/index_merge_bugs.test:18
INSERT INTO t1 (c1, c2, c3) SELECT c1+8, c2+8, c3+8 FROM t1;
--#
-- source: t/index_merge_bugs.test:19
INSERT INTO t1 (c1, c2, c3) VALUES (1, 2, 888);
--#
-- source: t/index_merge_bugs.test:24
EXPLAIN SELECT * FROM t1 WHERE c1 = 1 AND c2 = 2 FOR UPDATE;
--#
-- source: t/index_merge_bugs.test:25
SELECT * FROM t1 WHERE c1 = 1 AND c2 = 2 FOR UPDATE;
--#
-- source: t/index_merge_bugs.test:33
CREATE TABLE t1 (f1 INTEGER, f2 INTEGER, INDEX i1(f1), INDEX i2(f2));
--#
-- source: t/index_merge_bugs.test:36
INSERT INTO t1 SELECT f1+2, f2+2 FROM t1;
--#
-- source: t/index_merge_bugs.test:42
EXPLAIN FORMAT=tree SELECT * FROM t1 WHERE f1 < 3 or f2 > 1020;
--#
-- source: t/index_merge_bugs.test:43
SELECT * FROM t1 WHERE f1 < 3 or f2 > 1020;
--#
-- source: t/index_merge_bugs.test:51
CREATE TABLE t1 (f1 INT, f2 INT, f3 INT, key(f1), key(f2, f3), key(f2));
--#
-- source: t/index_merge_bugs.test:53
INSERT INTO t1 VALUES (0,1,2);
--#
-- source: t/index_merge_bugs.test:54
INSERT INTO t1 VALUES (1,2,3);
--#
-- source: t/index_merge_bugs.test:55
INSERT INTO t1 VALUES (2,3,4);
--#
-- source: t/index_merge_bugs.test:58
EXPLAIN SELECT * FROM t1 WHERE f1 = 0 OR f2 = 2;
--#
-- source: t/index_merge_bugs_no_ps.test:10
INSERT INTO t1 VALUES (0,1,2),(1,2,3),(2,3,4);
--#
-- source: t/index_merge_bugs_no_ps.test:11
INSERT INTO t1 SELECT f1,f2+1,f3+2 FROM t1;
--#
-- source: t/index_merge_bugs_no_ps.test:17
SET explain_json_format_version = 2;
--#
-- source: t/index_merge_bugs_no_ps.test:30
SELECT SUM_ROWS_EXAMINED, SUM_ROWS_SENT
FROM performance_schema.events_statements_summary_by_digest
WHERE schema_name = 'test' AND NOT DIGEST_TEXT LIKE '%TRUNCATE%';
--#
-- source: t/index_merge_bugs_no_ps.test:36
CALL extract_range_scans(@plan);
--#
-- source: t/index_merge_bugs_no_ps.test:37
TRUNCATE TABLE performance_schema.events_statements_summary_by_digest;
--#
-- source: t/index_merge_bugs_no_ps.test:42
SELECT   * FROM t1 WHERE f1 > 1 OR f2 < 0;
--#
-- source: t/index_merge_bugs_no_ps.test:58
DROP PROCEDURE extract_range_scans;
--#
-- source: t/index_merge_innodb_hypergraph.test:9
CREATE TABLE t1 (f1 INT, f2 INT, f3 INT, PRIMARY KEY(f1), KEY(f2), KEY(f3));
--#
-- source: t/index_merge_innodb_hypergraph.test:10
SELECT 1
FROM t1 WHERE (f3 IN (SELECT f3 FROM t1)) AND f1 IN (75, 70) OR (f2 IS NULL);
--#
-- source: t/index_merge_innodb_hypergraph.test:19
CREATE TABLE t1 (f1 INT AUTO_INCREMENT, f2 INT, f3 INT,
PRIMARY KEY(f1), KEY(f2), KEY(f3));
--#
-- source: t/index_merge_innodb_hypergraph.test:22
INSERT INTO t1 (f2,f3)
WITH RECURSIVE qn(n) AS
(SELECT 0 UNION ALL SELECT n+1 FROM qn WHERE n<20)
SELECT 2,3 FROM qn;
--#
-- source: t/index_merge_innodb_hypergraph.test:31
EXPLAIN FORMAT=tree SELECT COUNT(f2)
 FROM t1 WHERE (f3 = 10 OR f2 BETWEEN 5 AND 10) AND f1 = f2;
--#
-- source: t/index_merge_innodb_hypergraph.test:33
SELECT COUNT(f2) FROM t1 WHERE (f3 = 10 OR f2 BETWEEN 5 AND 10) AND f1 = f2;
--#
-- source: t/index_merge_innodb_hypergraph.test:41
CREATE TABLE t1 (
  a INT PRIMARY KEY,
  b INT,
  c INT,
  KEY k_b(b),
  KEY k_c(c)
);
--#
-- source: t/index_merge_innodb_hypergraph.test:49
INSERT INTO t1 VALUES (1,0,0),(2,1,1),(3,0,0),(4,1,1),(5,0,0),
  (6,1,1),(7,0,0),(8,1,1),(9,0,0),(10,1,1);
--#
-- source: t/index_merge_innodb_hypergraph.test:55
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE b=0 AND c=0;
--#
-- source: t/index_merge_innodb_hypergraph.test:63
CREATE TABLE t1 (f1 INT, f2 INT, f3 INT, PRIMARY KEY (f1,f2), KEY(f1));
--#
-- source: t/index_merge_innodb_hypergraph.test:64
INSERT INTO t1 VALUES (1,1,1),(2,2,2),(3,3,3),(4,4,4),(5,5,5),(6,6,6),
(7,7,7),(8,8,8),(9,9,9),(10,10,10);
--#
-- source: t/index_merge_innodb_hypergraph.test:70
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE f1=10;
--#
-- source: t/index_skip_scan_end_range.test:7
CREATE TABLE `demo` (
  `id` varchar(40) NOT NULL,
  `col_1` varchar(40) NOT NULL,
  `col_2` varchar(40) DEFAULT NULL,
  `col_3` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_sec` (`col_2`,`col_3`,`col_1`)
) ENGINE=InnoDB;
--#
-- source: t/index_skip_scan_end_range.test:16
INSERT INTO demo (id, col_1, col_2, col_3) VALUES (1, 'same_value_col1', 'same_value_col2', 'different_value');
--#
-- source: t/index_skip_scan_end_range.test:19
CREATE PROCEDURE insert_demo_data()
BEGIN
    DECLARE i INT DEFAULT 2;
    DECLARE col_1 VARCHAR(40);
    DECLARE col_2 VARCHAR(40);
    DECLARE col_3 VARCHAR(45);
    WHILE i <= 500 DO
        IF i % 7 = 0 THEN
            SET col_1 = 'another_value_col1';
            SET col_2 = 'another_value_col1';
            SET col_3 = 'another_value_col1';
        ELSE
            SET col_1 = 'same_value_col1';
            SET col_2 = 'same_value_col2';
            SET col_3 = 'same_value_col3';
        END IF;
        INSERT INTO demo (id, col_1, col_2, col_3) VALUES
            (i, col_1, col_2, col_3);
        SET i = i + 1;
    END WHILE;
END |
DELIMITER ;|
CALL insert_demo_data();

connect (conn1, localhost, root,'', );
connect (conn2, localhost, root,'', );

connection conn1;
SET @@autocommit=0;
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;

connection conn2;
SET @@autocommit=0;
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;

--echo 
connection conn1;
SELECT COUNT(*) FROM demo WHERE col_1='same_value_col1' AND col_3 IS NOT NULL;


--echo 
connection conn2;
BEGIN;
UPDATE demo SET col_3 = NULL WHERE col_1='same_value_col1' AND col_3='same_value_col3';

--echo 
connection conn1;
SELECT COUNT(*) FROM demo WHERE col_1='same_value_col1' AND col_3 IS NOT NULL;

connection conn2;
ROLLBACK;

connection conn1;
ROLLBACK;

--echo 
DROP PROCEDURE IF EXISTS insert_demo_data;
DROP TABLE demo;
--#
-- source: t/information_schema_cs.test:17
set @orig_sql_mode= @@sql_mode;
--#
-- source: t/information_schema_cs.test:23
DROP TABLE IF EXISTS t0,t1,t2,t3,t4,t5;
--#
-- source: t/information_schema_cs.test:33
select table_name, data_type, column_type from information_schema.columns  where column_name = 'numeric_precision' and table_schema = 'information_schema';
--#
-- source: t/information_schema_cs.test:36
show variables where variable_name like "skip_show_database";
--#
-- source: t/information_schema_cs.test:38
create user mysqltest_1@localhost, mysqltest_2@localhost;
--#
-- source: t/information_schema_cs.test:39
grant select, update, execute on test.* to mysqltest_2@localhost;
--#
-- source: t/information_schema_cs.test:40
grant select, update on test.* to mysqltest_1@localhost;
--#
-- source: t/information_schema_cs.test:42
create user mysqltest_3;
--#
-- source: t/information_schema_cs.test:45
select * from information_schema.SCHEMATA where schema_name > 'm' ORDER BY SCHEMA_NAME;
--#
-- source: t/information_schema_cs.test:46
select schema_name from information_schema.schemata ORDER BY schema_name;
--#
-- source: t/information_schema_cs.test:47
show databases like 't%';
--#
-- source: t/information_schema_cs.test:49
show databases where `database` = 't%';
--#
-- source: t/information_schema_cs.test:55
create table mysqltest.t1(a int, b VARCHAR(30), KEY string_data (b));
--#
-- source: t/information_schema_cs.test:56
create table test.t2(a int);
--#
-- source: t/information_schema_cs.test:57
create table t3(a int, KEY a_data (a));
--#
-- source: t/information_schema_cs.test:58
create table mysqltest.t4(a int);
--#
-- source: t/information_schema_cs.test:59
create table t5 (id int auto_increment primary key);
--#
-- source: t/information_schema_cs.test:60
insert into t5 values (10);
--#
-- source: t/information_schema_cs.test:61
create view v1 (c) as
 SELECT table_name FROM information_schema.TABLES
  WHERE table_schema IN ('mysql', 'information_schema', 'test', 'mysqltest') AND
        table_name COLLATE utf8mb3_general_ci not like 'ndb_%' AND
        table_name COLLATE utf8mb3_general_ci not like 'innodb_%';
--#
-- source: t/information_schema_cs.test:69
select c,table_name from v1
inner join information_schema.TABLES v2 on (v1.c=v2.table_name)
where v1.c rlike "t[1-5]{1}$" order by c;
--#
-- source: t/information_schema_cs.test:73
select c,table_name from v1
left join information_schema.TABLES v2 on (v1.c=v2.table_name)
where v1.c rlike "t[1-5]{1}$" order by c;
--#
-- source: t/information_schema_cs.test:77
select c, v2.table_name from v1
right join information_schema.TABLES v2 on (v1.c=v2.table_name)
where v1.c rlike "t[1-5]{1}$" order by c;
--#
-- source: t/information_schema_cs.test:81
select table_name from information_schema.TABLES
where table_schema = "mysqltest" and
table_name rlike "t[1-5]{1}$" order by table_name;
--#
-- source: t/information_schema_cs.test:84
select * from information_schema.STATISTICS where TABLE_SCHEMA = "mysqltest" order by table_name, index_name;
--#
-- source: t/information_schema_cs.test:85
show keys from t3 where Key_name = "a_data";
--#
-- source: t/information_schema_cs.test:88
show tables like 't%';
--#
-- source: t/information_schema_cs.test:89
analyze table t2, t3, t5;
--#
-- source: t/information_schema_cs.test:91
show table status;
--#
-- source: t/information_schema_cs.test:92
show full columns from t3 like "a%";
--#
-- source: t/information_schema_cs.test:93
show full columns from mysql.db like "Insert%";
--#
-- source: t/information_schema_cs.test:95
show full columns from v1;
--#
-- source: t/information_schema_cs.test:96
select * from information_schema.COLUMNS where table_name="t1"
and column_name= "a" order by table_name;
--#
-- source: t/information_schema_cs.test:98
show columns from mysqltest.t1 where field like "%a%";
--#
-- source: t/information_schema_cs.test:100
create view mysqltest.v1 (c) as select a from mysqltest.t1;
--#
-- source: t/information_schema_cs.test:101
grant select (a) on mysqltest.t1 to mysqltest_2@localhost;
--#
-- source: t/information_schema_cs.test:102
grant select on mysqltest.v1 to mysqltest_3;
--#
-- source: t/information_schema_cs.test:105
select table_name, column_name, privileges from information_schema.columns
where table_schema = 'mysqltest' and table_name = 't1' order by table_name, column_name;
--#
-- source: t/information_schema_cs.test:107
show columns from mysqltest.t1;
--#
-- source: t/information_schema_cs.test:110
select table_name, column_name, privileges from information_schema.columns
where table_schema = 'mysqltest' and table_name = 'v1' order by table_name, column_name;
--#
-- source: t/information_schema_cs.test:113
explain select * from v1;
--#
-- source: t/information_schema_cs.test:117
drop view v1, mysqltest.v1;
--#
-- source: t/information_schema_cs.test:124
select * from information_schema.CHARACTER_SETS
where CHARACTER_SET_NAME like 'latin1%' order by character_set_name;
--#
-- source: t/information_schema_cs.test:126
SHOW CHARACTER SET LIKE 'latin1%';
--#
-- source: t/information_schema_cs.test:127
SHOW CHARACTER SET WHERE charset like 'latin1%';
--#
-- source: t/information_schema_cs.test:133
select * from information_schema.COLLATIONS
where COLLATION_NAME like 'latin1%' order by collation_name;
--#
-- source: t/information_schema_cs.test:136
SHOW COLLATION LIKE 'latin1%';
--#
-- source: t/information_schema_cs.test:138
SHOW COLLATION WHERE collation like 'latin1%';
--#
-- source: t/information_schema_cs.test:140
select * from information_schema.COLLATION_CHARACTER_SET_APPLICABILITY
where COLLATION_NAME like 'latin1%' ORDER BY COLLATION_NAME;
--#
-- source: t/information_schema_cs.test:147
drop procedure if exists sel2;
--#
-- source: t/information_schema_cs.test:148
drop function if exists sub1;
--#
-- source: t/information_schema_cs.test:149
drop function if exists sub2;
--#
-- source: t/information_schema_cs.test:152
create function sub1(i int) returns int
  return i+1;
--#
-- source: t/information_schema_cs.test:592
create trigger trg1 before insert on t1 for each row
begin
  if new.j > 10 then
    set new.j := 10;
  end if;
end|
create trigger trg2 before update on t1 for each row
begin
  if old.i % 2 = 0 then
    set new.j := -1;
  end if;
end|
create trigger trg3 after update on t1 for each row
begin
  if new.j = -1 then
    set @fired:= "Yes";
  end if;
end|
delimiter ;|

--replace_column 6 
show triggers;
--replace_column 17 
select * from information_schema.triggers where trigger_schema in ('mysql', 'information_schema', 'test', 'mysqltest')
order by trigger_name;

drop trigger trg1;
drop trigger trg2;
drop trigger trg3;
drop table t1;






create database mysqltest;
create table mysqltest.t1 (f1 int, f2 int);
create table mysqltest.t2 (f1 int);
create user user1@localhost, user2@localhost, user3@localhost, user4@localhost;
grant select (f1) on mysqltest.t1 to user1@localhost;
grant select on mysqltest.t2 to user2@localhost;
grant select on mysqltest.* to user3@localhost;
grant select on *.* to user4@localhost;

connect (con1,localhost,user1,,mysqltest);
connect (con2,localhost,user2,,mysqltest);
connect (con3,localhost,user3,,mysqltest);
connect (con4,localhost,user4,,);
connection con1;
select * from information_schema.column_privileges order by grantee;
select * from information_schema.table_privileges order by grantee;
select * from information_schema.schema_privileges order by grantee;
select * from information_schema.user_privileges order by grantee;
show grants;
connection con2;
select * from information_schema.column_privileges order by grantee;
select * from information_schema.table_privileges order by grantee;
select * from information_schema.schema_privileges order by grantee;
select * from information_schema.user_privileges order by grantee;
show grants;
connection con3;
select * from information_schema.column_privileges order by grantee;
select * from information_schema.table_privileges order by grantee;
select * from information_schema.schema_privileges order by grantee;
select * from information_schema.user_privileges order by grantee;
show grants;
connection con4;
select * from information_schema.column_privileges where grantee like '%user%'
order by grantee;
select * from information_schema.table_privileges where grantee like '%user%'
and table_schema !='mysql' order by grantee;
select * from information_schema.schema_privileges where grantee like '%user%'
and table_schema !='performance_schema' order by grantee;
select * from information_schema.user_privileges where grantee like '%user%' and grantee not like '%session%'
order by grantee;
show grants;
connection default;
disconnect con1;
disconnect con2;
disconnect con3;
disconnect con4;
drop user user1@localhost, user2@localhost, user3@localhost, user4@localhost;
use test;
drop database mysqltest;




--disable_warnings
drop procedure if exists p1;
drop procedure if exists p2;
--enable_warnings

create procedure p1 () modifies sql data set @a = 5;
create procedure p2 () set @a = 5;
--sorted_result
select sql_data_access from information_schema.routines
where specific_name like 'p%' and ROUTINE_SCHEMA != 'sys';
drop procedure p1;
drop procedure p2;




show create database information_schema;





create table t1(f1 LONGBLOB, f2 LONGTEXT);
select column_name,data_type,CHARACTER_OCTET_LENGTH,
       CHARACTER_MAXIMUM_LENGTH
from information_schema.columns
where table_name='t1' order by column_name;
drop table t1;
create table t1(f1 tinyint, f2 SMALLINT, f3 mediumint, f4 int,
                f5 BIGINT, f6 BIT, f7 bit(64));
select column_name, NUMERIC_PRECISION, NUMERIC_SCALE
from information_schema.columns
where table_name='t1' order by column_name;
drop table t1;




create table t1 (f1 integer);
create trigger tr1 after insert on t1 for each row set @test_var=42;
use information_schema;
select trigger_schema, trigger_name from triggers where
trigger_name='tr1';
use test;
drop table t1;




create table t1 (a int not null, b int);
use information_schema;
--sorted_result
select column_name, column_default from columns
  where table_schema='test' and table_name='t1';
use test;
show columns from t1;
drop table t1;






CREATE TABLE t1 (a int);
CREATE TABLE t2 (b int);

analyze table t1, t2;
--replace_column 7 
SHOW TABLE STATUS FROM test
  WHERE name IN ( SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES
                    WHERE TABLE_SCHEMA='test' AND TABLE_TYPE='BASE TABLE');

DROP TABLE t1,t2;




create table t1(f1 int);
create view v1 (c) as select f1 from t1;
connect (con5,localhost,root,,*NO-ONE*);
select database();
show fields from test.v1;
connection default;
disconnect con5;
drop view v1;
drop table t1;




--error ER_PARSE_ERROR
alter database information_schema;
--error ER_DBACCESS_DENIED_ERROR
drop database information_schema;
--error ER_DBACCESS_DENIED_ERROR
drop table information_schema.tables;
--error ER_DBACCESS_DENIED_ERROR
alter table information_schema.tables;



use information_schema;
--error ER_DBACCESS_DENIED_ERROR
create temporary table schemata(f1 char(10));



delimiter;
--#
-- source: t/information_schema_cs.test:790
CREATE PROCEDURE p1 ()
BEGIN
  SELECT 'foo' FROM DUAL;
END |
delimiter ;|
select ROUTINE_NAME from routines where ROUTINE_SCHEMA='information_schema';



--error ER_DBACCESS_DENIED_ERROR
grant all on information_schema.* to 'user1'@'localhost';
--error ER_DBACCESS_DENIED_ERROR
grant select on information_schema.* to 'user1'@'localhost';




use test;
create table t1(id int);
insert into t1(id) values (1);
select 1 from (select 1 from test.t1) a;
use information_schema;
select 1 from (select 1 from test.t1) a;
use test;
drop table t1;




create table t1 (f1 int(11));
create view v1 as select * from t1;
drop table t1;
select table_type from information_schema.tables
where table_name="v1";
drop view v1;






create temporary table t1(f1 int, index(f1));
show columns from t1;
describe t1;
show indexes from t1;
drop table t1;




create table t1(f1 binary(32), f2 varbinary(64));
--sorted_result
select character_maximum_length, character_octet_length
from information_schema.columns where table_name='t1';
drop table t1;




CREATE TABLE t1 (f1 BIGINT, f2 VARCHAR(20), f3 BIGINT);
INSERT INTO t1 SET f1 = 1, f2 = 'Schoenenbourg', f3 = 1;

CREATE FUNCTION func2() RETURNS BIGINT RETURN 1;

delimiter //;
CREATE FUNCTION func1() RETURNS BIGINT
BEGIN
  RETURN ( SELECT COUNT(*) FROM information_schema.views WHERE TABLE_SCHEMA != 'sys' AND
           TABLE_SCHEMA != 'information_schema');
END//
delimiter ;//

CREATE VIEW v1 AS SELECT 1 FROM t1
                    WHERE f3 = (SELECT func2 ());
SELECT func1();
DROP TABLE t1;
DROP VIEW v1;
DROP FUNCTION func1;
DROP FUNCTION func2;





SELECT column_type, GROUP_CONCAT(table_schema, '.', table_name ORDER BY table_name), COUNT(*) AS num
FROM information_schema.columns WHERE
table_schema='information_schema' AND
(column_type = 'varchar(7)' OR column_type = 'varchar(20)'
 OR column_type = 'varchar(30)')
GROUP BY column_type ORDER BY num, column_type;




create table t1(f1 char(1) not null, f2 char(9) not null)
default character set utf8mb3;
--sorted_result
select CHARACTER_MAXIMUM_LENGTH, CHARACTER_OCTET_LENGTH from
information_schema.columns where table_schema='test' and table_name = 't1';
drop table t1;




create user mysqltest_1@localhost;
grant select on test.* to mysqltest_1@localhost;
create table t1 (id int);
create view v1 as select * from t1;
create definer = mysqltest_1@localhost
sql security definer view v2 as select 1;

connect (con16681,localhost,mysqltest_1,,test);
connection con16681;

--sorted_result
select * from information_schema.views
where table_name='v1' or table_name='v2';
connection default;
disconnect con16681;
drop view v1, v2;
drop table t1;
drop user mysqltest_1@localhost;




set @a:= '.';
create table t1(f1 char(5));
create table t2(f1 char(5));
select concat(@a, table_name), @a, table_name
from information_schema.tables where table_schema = 'test' order by table_name;
drop table t1,t2;





--disable_warnings
DROP PROCEDURE IF EXISTS p1;
DROP FUNCTION IF EXISTS f1;
--enable_warnings

CREATE PROCEDURE p1() SET @a= 1;
CREATE FUNCTION f1() RETURNS INT RETURN @a + 1;
CREATE USER mysql_bug20230@localhost;
GRANT EXECUTE ON PROCEDURE p1 TO mysql_bug20230@localhost;
GRANT EXECUTE ON FUNCTION f1 TO mysql_bug20230@localhost;

SELECT ROUTINE_NAME, ROUTINE_DEFINITION FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA='test' ORDER BY ROUTINE_NAME;
SHOW CREATE PROCEDURE p1;
SHOW CREATE FUNCTION f1;

connect (conn1, localhost, mysql_bug20230,,);

SELECT ROUTINE_NAME, ROUTINE_DEFINITION FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA='test' ORDER BY ROUTINE_NAME;
SHOW CREATE PROCEDURE p1;
SHOW CREATE FUNCTION f1;
CALL p1();
SELECT f1();

disconnect conn1;
connection default;

DROP FUNCTION f1;
DROP PROCEDURE p1;
DROP USER mysql_bug20230@localhost;






SELECT MAX(table_name)
  FROM information_schema.tables
  WHERE table_schema IN ('mysql', 'information_schema', 'test');
SELECT table_name FROM information_schema.tables
  WHERE table_name=(SELECT MAX(table_name)
                      FROM information_schema.tables WHERE
                      table_schema IN ('mysql',
                                       'information_schema',
                                       'test')) order by table_name;






--disable_warnings
DROP TABLE IF EXISTS bug23037;
DROP FUNCTION IF EXISTS get_value;
--enable_warnings
--disable_query_log
DELIMITER;
--#
-- source: t/information_schema_cs_myisam.test:32
CREATE TABLE mysql.procs_priv_copy ENGINE=MyISAM AS SELECT * FROM mysql.procs_priv;
--#
-- source: t/information_schema_cs_myisam.test:35
select * from
information_schema . innodb_cmp as table1
left outer join mysql . procs_priv_copy as table2
on ( table2 . routine_name = table1 . compress_time )
where not table1 . compress_time <> '2006-09-03 10:11:37.046313'
having  table2 . grantor <> '2008-02-28 22:17:05.025739' limit 9;
--#
-- source: t/information_schema_cs_myisam.test:44
DROP TABLE mysql.procs_priv_copy;
--#
-- source: t/information_schema_inno.test:11
CREATE TABLE t1 (id INT NOT NULL, PRIMARY KEY (id)) ENGINE=INNODB;
--#
-- source: t/information_schema_inno.test:12
CREATE TABLE t2 (id INT PRIMARY KEY, t1_id INT, INDEX par_ind (t1_id, id),
FOREIGN KEY (t1_id) REFERENCES t1(id)  ON DELETE CASCADE,
FOREIGN KEY (t1_id) REFERENCES t1(id)  ON UPDATE CASCADE) ENGINE=INNODB;
--#
-- source: t/information_schema_inno.test:16
CREATE TABLE t3 (id INT PRIMARY KEY, t2_id INT, INDEX par_ind (t2_id),
FOREIGN KEY (id, t2_id) REFERENCES t2(t1_id, id)  ON DELETE CASCADE) ENGINE=INNODB;
--#
-- source: t/information_schema_inno.test:19
select * from information_schema.TABLE_CONSTRAINTS where
TABLE_SCHEMA= "test" order by TABLE_SCHEMA, TABLE_NAME, CONSTRAINT_NAME;
--#
-- source: t/information_schema_inno.test:21
select * from information_schema.KEY_COLUMN_USAGE where
TABLE_SCHEMA= "test" order by TABLE_SCHEMA, TABLE_NAME, CONSTRAINT_NAME, COLUMN_NAME;
--#
-- source: t/information_schema_inno.test:24
drop table t3, t2, t1;
--#
-- source: t/information_schema_inno.test:30
CREATE TABLE t1(a1 INT NOT NULL, a2 INT NOT NULL,
                PRIMARY KEY(a1, a2)) ENGINE=INNODB;
--#
-- source: t/information_schema_inno.test:32
CREATE TABLE t2(b1 INT, b2 INT, INDEX (b1, b2),
                CONSTRAINT A1
                FOREIGN KEY (b1, b2) REFERENCES t1(a1, a2)
                ON UPDATE CASCADE ON DELETE NO ACTION) ENGINE=INNODB;
--#
-- source: t/information_schema_inno.test:36
CREATE TABLE t3(b1 INT, b2 INT, INDEX t3_indx (b1, b2),
		CONSTRAINT A2
		FOREIGN KEY (b1, b2) REFERENCES t2(b1, b2)
		ON UPDATE SET NULL ON DELETE RESTRICT) ENGINE=INNODB;
--#
-- source: t/information_schema_inno.test:40
CREATE TABLE t4(b1 INT, b2 INT, UNIQUE KEY t4_ukey (b1, b2),
                CONSTRAINT A3
                FOREIGN KEY (b1, b2) REFERENCES t3(b1, b2)
                ON UPDATE NO ACTION ON DELETE SET NULL) ENGINE=INNODB;
--#
-- source: t/information_schema_inno.test:44
CREATE TABLE t5(b1 INT, b2 INT, INDEX (b1, b2),
                CONSTRAINT A4
                FOREIGN KEY (b1, b2) REFERENCES t4(b1, b2)
                ON UPDATE RESTRICT ON DELETE CASCADE) ENGINE=INNODB;
--#
-- source: t/information_schema_inno.test:50
select a.CONSTRAINT_SCHEMA, b.TABLE_NAME, CONSTRAINT_TYPE,
       b.CONSTRAINT_NAME, UNIQUE_CONSTRAINT_SCHEMA, UNIQUE_CONSTRAINT_NAME,
       MATCH_OPTION, UPDATE_RULE, DELETE_RULE, b.REFERENCED_TABLE_NAME
from information_schema.TABLE_CONSTRAINTS a,
     information_schema.REFERENTIAL_CONSTRAINTS b
where a.CONSTRAINT_SCHEMA COLLATE utf8mb3_GENERAL_CI = 'test' and
      a.CONSTRAINT_SCHEMA COLLATE utf8mb3_GENERAL_CI = b.CONSTRAINT_SCHEMA and
      a.CONSTRAINT_NAME = b.CONSTRAINT_NAME;
--#
-- source: t/information_schema_inno.test:66
create database `db-1`;
--#
-- source: t/information_schema_inno.test:67
use `db-1`;
--#
-- source: t/information_schema_inno.test:68
create table `t-2` (
  id int(10) unsigned not null auto_increment,
  primary key (id)
) engine=innodb;
--#
-- source: t/information_schema_inno.test:73
create table `t-1` (
  id int(10) unsigned not null auto_increment,
  idtype int(10) unsigned not null,
  primary key (id),
  key fk_t1_1 (idtype),
  constraint fk_t1_1 foreign key (idtype) references `t-2` (id)
) engine=innodb;
--#
-- source: t/information_schema_inno.test:81
select referenced_table_schema, referenced_table_name 
from information_schema.key_column_usage
where constraint_schema = 'db-1' and table_schema != 'PERFORMANCE_SCHEMA' order by referenced_table_schema, referenced_table_name;
--#
-- source: t/information_schema_inno.test:84
drop database `db-1`;
--#
-- source: t/information_schema_inno.test:89
create table t1(id int primary key) engine = Innodb;
--#
-- source: t/information_schema_inno.test:90
create table t2(pid int, foreign key (pid) references t1(id)) engine = Innodb;
--#
-- source: t/information_schema_inno.test:91
set foreign_key_checks = 0;
--#
-- source: t/information_schema_inno.test:93
select UNIQUE_CONSTRAINT_NAME
from information_schema.referential_constraints
where constraint_schema = schema();
--#
-- source: t/information_schema_inno.test:97
set foreign_key_checks = 1;
--#
-- source: t/information_schema_inno.test:112
CREATE TABLE t1 engine = InnoDB AS
  SELECT * FROM information_schema.partitions
  WHERE table_schema= 'test' AND table_name= 'v1';
--#
-- source: t/information_schema_libraries.test:33
USE INFORMATION_SCHEMA;
--#
-- source: t/information_schema_libraries.test:34
SHOW CREATE VIEW INFORMATION_SCHEMA.LIBRARIES;
--#
-- source: t/information_schema_libraries.test:36
SELECT * FROM information_schema.columns
WHERE table_schema = 'information_schema'
  AND table_name   = 'LIBRARIES'
ORDER BY ordinal_position;
--#
-- source: t/information_schema_libraries.test:41
DESCRIBE INFORMATION_SCHEMA.LIBRARIES;
--#
-- source: t/information_schema_libraries.test:48
CREATE DATABASE i_s_libraries_test;
--#
-- source: t/information_schema_libraries.test:49
USE i_s_libraries_test;
--#
-- source: t/information_schema_libraries.test:53
CREATE FUNCTION test_2_func (s char(20)) RETURNS CHAR(50)
RETURN CONCAT('Hello, ',s,'!');
--#
-- source: t/information_schema_libraries.test:56
CREATE PROCEDURE test_2_proc (OUT param1 INT)
  BEGIN
   SELECT 2+2 as param1;
  END;
//
delimiter ;//

--replace_column 6 <created> 7 <modified>
SELECT * FROM INFORMATION_SCHEMA.LIBRARIES
WHERE LIBRARY_SCHEMA = 'i_s_libraries_test';

--replace_column 24 <created> 25 <modified>
SELECT ROUTINE_NAME, ROUTINE_TYPE FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_libraries_test' ORDER BY ROUTINE_TYPE, ROUTINE_NAME;
DROP FUNCTION test_2_func;
DROP PROCEDURE test_2_proc;


CREATE FUNCTION test_2 (s char(20)) RETURNS CHAR(50)
RETURN CONCAT('Hello, ',s,'!');
delimiter;
--#
-- source: t/information_schema_libraries.test:77
CREATE PROCEDURE test_2 (OUT param1 INT)
  BEGIN
   SELECT 2+2 as param1;
  END;
//
delimiter ;//

--replace_column 6 <created> 7 <modified>
SELECT * FROM INFORMATION_SCHEMA.LIBRARIES
WHERE LIBRARY_SCHEMA = 'i_s_libraries_test';

--replace_column 24 <created> 25 <modified>
SELECT ROUTINE_NAME, ROUTINE_TYPE FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_libraries_test' ORDER BY ROUTINE_TYPE, ROUTINE_NAME;


DROP FUNCTION test_2;
DROP PROCEDURE test_2;
--replace_column 6 <created> 7 <modified>
SELECT * FROM INFORMATION_SCHEMA.LIBRARIES
WHERE LIBRARY_SCHEMA = 'i_s_libraries_test';

--replace_column 24 <created> 25 <modified>
SELECT ROUTINE_NAME, ROUTINE_TYPE FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_libraries_test' ORDER BY ROUTINE_TYPE, ROUTINE_NAME;

DROP DATABASE i_s_libraries_test;





CREATE DATABASE i_s_libraries_test;
USE i_s_libraries_test;


--error ER_PARSE_ERROR
CREATE LIBRARY test_library_3 LANGUAGE JAVASCRIPT (AS $$
export function f(n) {
  return n
}
$$;
--replace_column 6 <created> 7 <modified>
SELECT * FROM INFORMATION_SCHEMA.LIBRARIES
WHERE LIBRARY_SCHEMA = 'i_s_libraries_test';







DROP DATABASE IF EXISTS i_s_libraries_test;

CREATE DATABASE i_s_libraries_test;
USE i_s_libraries_test;

CREATE LIBRARY test_library_4 LANGUAGE JAVASCRIPT AS $$
export function f(n) {  return n } $$;
--replace_column 6 <created> 7 <modified>
SELECT * FROM INFORMATION_SCHEMA.LIBRARIES
WHERE LIBRARY_SCHEMA = 'i_s_libraries_test';
DROP LIBRARY test_library_4;
--replace_column 6 <created> 7 <modified>
SELECT * FROM INFORMATION_SCHEMA.LIBRARIES
WHERE LIBRARY_SCHEMA = 'i_s_libraries_test';


DROP DATABASE i_s_libraries_test;
USE test;

SELECT * FROM INFORMATION_SCHEMA.LIBRARIES;
--echo
--#
-- source: t/information_schema_parameters.test:39
SHOW CREATE TABLE INFORMATION_SCHEMA.PARAMETERS;
--#
-- source: t/information_schema_parameters.test:51
DESCRIBE INFORMATION_SCHEMA.PARAMETERS;
--#
-- source: t/information_schema_parameters.test:58
CREATE DATABASE i_s_parameters_test;
--#
-- source: t/information_schema_parameters.test:59
USE i_s_parameters_test;
--#
-- source: t/information_schema_parameters.test:63
CREATE FUNCTION test_func1 (s char(20) RETURNS CHAR(50)
RETURN CONCAT('Hello', ,s,'!');
--#
-- source: t/information_schema_parameters.test:66
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_func1';
--#
-- source: t/information_schema_parameters.test:75
DROP DATABASE IF EXISTS i_s_parameters_test;
--#
-- source: t/information_schema_parameters.test:80
CREATE FUNCTION test_func1 (s char(20)) RETURNS CHAR(50)
RETURN CONCAT('Hello, ',s,'!');
--#
-- source: t/information_schema_parameters.test:85
DROP FUNCTION test_func1;
--#
-- source: t/information_schema_parameters.test:100
CREATE PROCEDURE testproc (OUT param1 INT)
  BEGIN
   SELECT 2+2 as param1;
  END;
//
delimiter ;//
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'testproc';






DROP DATABASE IF EXISTS i_s_parameters_test;

CREATE DATABASE i_s_parameters_test;
USE i_s_parameters_test;

CREATE PROCEDURE test_proc(INOUT P INT) SET @x=P*2;
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_proc';





DROP DATABASE IF EXISTS i_s_parameters_test;

CREATE DATABASE i_s_parameters_test;
USE i_s_parameters_test;

CREATE PROCEDURE test_proc(OUT p VARCHAR(10)) SET P='test';
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_proc';











DROP DATABASE IF EXISTS i_s_parameters_test;

CREATE DATABASE i_s_parameters_test;
USE i_s_parameters_test;

CREATE FUNCTION test_func1 (s char(20), t char(20)) RETURNS CHAR(40)
RETURN CONCAT(s,t);
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_func1';







DROP DATABASE IF EXISTS i_s_parameters_test;

CREATE DATABASE i_s_parameters_test;
USE i_s_parameters_test;

CREATE FUNCTION test_func1 (s char(20)) RETURNS CHAR(50)
RETURN CONCAT('Hello, ',s,'!');
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_func1';







DROP DATABASE IF EXISTS i_s_parameters_test;

CREATE DATABASE i_s_parameters_test;
USE i_s_parameters_test;

CREATE FUNCTION test_func2 (s int) RETURNS INT RETURN s*2;
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_func2';






DROP DATABASE IF EXISTS i_s_parameters_test;

CREATE DATABASE i_s_parameters_test;
USE i_s_parameters_test;

CREATE FUNCTION test_func5 (s date) RETURNS TIMESTAMP
RETURN CURRENT_TIMESTAMP;
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_func5';








DROP DATABASE IF EXISTS i_s_parameters_test;

CREATE DATABASE i_s_parameters_test;
USE i_s_parameters_test;

CREATE FUNCTION test_func5 (s date) RETURNS TIMESTAMP
RETURN CURRENT_TIMESTAMP;
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_func5';
ALTER FUNCTION test_func5 COMMENT 'new comment added';
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_func5';








DROP DATABASE IF EXISTS i_s_parameters_test;

CREATE DATABASE i_s_parameters_test CHARACTER SET  utf8mb3;
USE i_s_parameters_test;

CREATE FUNCTION test_func5 (s CHAR(20)) RETURNS VARCHAR(30)
RETURN CONCAT('XYZ, ' ,s);
--sorted_result
SELECT * FROM INFORMATION_SCHEMA.PARAMETERS
WHERE SPECIFIC_SCHEMA = 'i_s_parameters_test' AND SPECIFIC_NAME = 'test_func5';






--disable_warnings
DROP DATABASE IF EXISTS i_s_parameters_test;
--enable_warnings

CREATE DATABASE i_s_parameters_test;
USE i_s_parameters_test;

delimiter \\;
CREATE PROCEDURE test_proc (OUT p_p1 datetime,OUT p_p2 time,OUT p_p3 timestamp) BEGIN SELECT 1 ; END; \\
CREATE PROCEDURE test_proc0 (OUT p_p1 datetime(0),OUT p_p2 time(0),OUT p_p3 timestamp(0)) BEGIN SELECT 1 ; END; \\
CREATE PROCEDURE test_proc1 (OUT p_p1 datetime(1),OUT p_p2 time(1),OUT p_p3 timestamp(1)) BEGIN SELECT 1 ; END; \\
CREATE PROCEDURE test_proc2 (OUT p_p1 datetime(2),OUT p_p2 time(2),OUT p_p3 timestamp(2)) BEGIN SELECT 1 ; END; \\
CREATE PROCEDURE test_proc3 (OUT p_p1 datetime(3),OUT p_p2 time(3),OUT p_p3 timestamp(3)) BEGIN SELECT 1 ; END; \\
CREATE PROCEDURE test_proc4 (OUT p_p1 datetime(4),OUT p_p2 time(4),OUT p_p3 timestamp(4)) BEGIN SELECT 1 ; END; \\
CREATE PROCEDURE test_proc5 (OUT p_p1 datetime(5),OUT p_p2 time(5),OUT p_p3 timestamp(5)) BEGIN SELECT 1 ; END; \\
CREATE PROCEDURE test_proc6 (OUT p_p1 datetime(6),OUT p_p2 time(6),OUT p_p3 timestamp(6)) BEGIN SELECT 1 ; END; \\
delimiter ;\\

CREATE FUNCTION test_func (f_p1 DATETIME, f_p2 TIMESTAMP) RETURNS TIME RETURN NULL;
CREATE FUNCTION test_func0 (f_p1 DATETIME(0), f_p2 TIMESTAMP(0)) RETURNS TIME(0) RETURN NULL;
CREATE FUNCTION test_func1 (f_p1 DATETIME(1), f_p2 TIMESTAMP(1)) RETURNS TIME(1) RETURN NULL;
CREATE FUNCTION test_func2 (f_p1 DATETIME(2), f_p2 TIMESTAMP(2)) RETURNS TIME(2) RETURN NULL;
CREATE FUNCTION test_func3 (f_p1 DATETIME(3), f_p2 TIMESTAMP(3)) RETURNS TIME(3) RETURN NULL;
CREATE FUNCTION test_func4 (f_p1 DATETIME(4), f_p2 TIMESTAMP(4)) RETURNS TIME(4) RETURN NULL;
CREATE FUNCTION test_func5 (f_p1 DATETIME(5), f_p2 TIMESTAMP(5)) RETURNS TIME(5) RETURN NULL;
CREATE FUNCTION test_func6 (f_p1 DATETIME(6), f_p2 TIMESTAMP(6)) RETURNS TIME(6) RETURN NULL;

SELECT SPECIFIC_SCHEMA, SPECIFIC_NAME, PARAMETER_NAME, DATA_TYPE, 
DATETIME_PRECISION from INFORMATION_SCHEMA.PARAMETERS WHERE 
SPECIFIC_SCHEMA='i_s_parameters_test' ORDER BY SPECIFIC_NAME,PARAMETER_NAME;



DROP DATABASE i_s_parameters_test;
--#
-- source: t/information_schema_part.test:14
select * from information_schema.partitions where table_schema="test"
and table_name="t1";
--#
-- source: t/information_schema_part.test:26
select * from information_schema.partitions where table_schema="test"
and table_name="t2";
--#
-- source: t/information_schema_part.test:29
create table t3 (f1 date)
partition by hash(month(f1))
partitions 3;
--#
-- source: t/information_schema_part.test:34
select * from information_schema.partitions where table_schema="test"
and table_name="t3";
--#
-- source: t/information_schema_part.test:37
create table t4 (f1 date, f2 int)
partition by key(f1,f2)
partitions 3;
--#
-- source: t/information_schema_part.test:42
select * from information_schema.partitions where table_schema="test"
and table_name="t4";
--#
-- source: t/information_schema_part.test:71
select * from information_schema.partitions where table_schema="test";
--#
-- source: t/information_schema_part.test:105
create table t1 (f1 date)
partition by linear hash(month(f1))
partitions 3;
--#
-- source: t/information_schema_part.test:123
select SUBPARTITION_METHOD FROM information_schema.partitions WHERE
table_schema="test" AND table_name="t1";
--#
-- source: t/information_schema_part.test:133
SELECT PARTITION_DESCRIPTION FROM information_schema.partitions WHERE
table_schema = "test" AND table_name = "t1";
--#
-- source: t/information_schema_part.test:143
create table t1 (f1 int key) partition by key(f1) partitions 2;
--#
-- source: t/information_schema_part.test:145
select create_options from information_schema.tables where table_schema="test";
--#
-- source: t/information_schema_part.test:164
INSERT INTO t1 VALUES (NULL, 1);
--#
-- source: t/information_schema_part.test:166
INSERT INTO t1 SELECT NULL, 3
                FROM t1 a, t1 b, t1 c, t1 d, t1 e, t1 f, t1 g;
--#
-- source: t/information_schema_part.test:173
SELECT TABLE_NAME, NON_UNIQUE, INDEX_SCHEMA INDEX_NAME, SEQ_IN_INDEX,
       COLUMN_NAME, COLLATION, IF(CARDINALITY > 0, "non-zero", "zero"),
       SUB_PART PACKED, NULLABLE, INDEX_TYPE, COMMENT, INDEX_COMMENT,
       IS_VISIBLE, EXPRESSION
  FROM INFORMATION_SCHEMA.STATISTICS
  WHERE TABLE_SCHEMA='test' AND TABLE_NAME='t1';
--#
-- source: t/information_schema_part.test:185
INSERT INTO t1 SELECT NULL, 4 FROM t1;
--#
-- source: t/information_schema_part.test:196
SHOW INDEXES IN t1;
--#
-- source: t/information_schema_part.test:200
SET session information_schema_stats_expiry = 0;
--#
-- source: t/information_schema_routine_libraries.test:34
SHOW CREATE VIEW INFORMATION_SCHEMA.ROUTINE_LIBRARIES;
--#
-- source: t/information_schema_routine_libraries.test:36
SELECT * FROM information_schema.columns
WHERE table_schema = 'information_schema'
  AND table_name   = 'ROUTINE_LIBRARIES'
ORDER BY ordinal_position;
--#
-- source: t/information_schema_routine_libraries.test:41
DESCRIBE INFORMATION_SCHEMA.ROUTINE_LIBRARIES;
--#
-- source: t/information_schema_routine_libraries.test:48
CREATE DATABASE i_s_routine_libraries_test;
--#
-- source: t/information_schema_routine_libraries.test:49
USE i_s_routine_libraries_test;
--#
-- source: t/information_schema_routine_libraries.test:55
CREATE FUNCTION test_function_2(n INTEGER RETURNS INTEGER LANGUAGE JAVASCRIPT
USING (test_library_2)
AS $$ return test_library_2.f(n) $$;
--#
-- source: t/information_schema_routine_libraries.test:58
SELECT * FROM INFORMATION_SCHEMA.ROUTINE_LIBRARIES
WHERE ROUTINE_SCHEMA = 'i_s_routine_libraries_test'
ORDER BY ROUTINE_SCHEMA, ROUTINE_NAME, ROUTINE_TYPE, LIBRARY_CATALOG, LIBRARY_SCHEMA, LIBRARY_NAME, LIBRARY_VERSION;
--#
-- source: t/information_schema_routine_libraries.test:68
DROP DATABASE IF EXISTS i_s_routine_libraries_test;
--#
-- source: t/information_schema_routine_libraries.test:86
DROP FUNCTION test_function_3;
--#
-- source: t/information_schema_routine_libraries.test:108
ALTER FUNCTION test_function_4 COMMENT 'new comment added';
--#
-- source: t/information_schema_routine_libraries.test:119
CREATE DATABASE schema_1_0123456789212345678931234567894123456789512345678961234;
--#
-- source: t/information_schema_routine_libraries.test:120
USE schema_1_0123456789212345678931234567894123456789512345678961234;
--#
-- source: t/information_schema_routine_libraries.test:156
DROP DATABASE i_s_routine_libraries_test;
--#
-- source: t/information_schema_routine_libraries.test:157
DROP DATABASE schema_1_0123456789212345678931234567894123456789512345678961234;
--#
-- source: t/information_schema_routine_libraries.test:160
SELECT * FROM INFORMATION_SCHEMA.ROUTINE_LIBRARIES;
--#
-- source: t/information_schema_routines.test:67
SHOW CREATE TABLE INFORMATION_SCHEMA.ROUTINES;
--#
-- source: t/information_schema_routines.test:79
DESCRIBE INFORMATION_SCHEMA.ROUTINES;
--#
-- source: t/information_schema_routines.test:86
CREATE DATABASE i_s_routines_test;
--#
-- source: t/information_schema_routines.test:87
USE i_s_routines_test;
--#
-- source: t/information_schema_routines.test:94
SELECT * FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_routines_test' AND ROUTINE_NAME = 'test_func1';
--#
-- source: t/information_schema_routines.test:103
DROP DATABASE IF EXISTS i_s_routines_test;
--#
-- source: t/information_schema_routines.test:130
CREATE PROCEDURE testproc (OUT param1 INT)
  BEGIN
   SELECT 2+2 as param1;
  END;
//
delimiter ;//
--replace_column 24 <created> 25 <modified>
SELECT * FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_routines_test' AND ROUTINE_NAME = 'testproc';










DROP DATABASE IF EXISTS i_s_routines_test;

CREATE DATABASE i_s_routines_test;
USE i_s_routines_test;

CREATE FUNCTION test_func1 (s char(20)) RETURNS CHAR(50)
RETURN CONCAT('Hello, ',s,'!');
--replace_column 24 <created> 25 <modified>
SELECT * FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_routines_test' AND ROUTINE_NAME = 'test_func1';











DROP DATABASE IF EXISTS i_s_routines_test;

CREATE DATABASE i_s_routines_test;
USE i_s_routines_test;

CREATE FUNCTION test_func2 (s int) RETURNS INT RETURN s*2;
--replace_column 24 <created> 25 <modified>
SELECT * FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_routines_test' AND ROUTINE_NAME = 'test_func2';








DROP DATABASE IF EXISTS i_s_routines_test;

CREATE DATABASE i_s_routines_test;
USE i_s_routines_test;

CREATE FUNCTION test_func5 (s date) RETURNS TIMESTAMP
RETURN CURRENT_TIMESTAMP;
--replace_column 24 <created> 25 <modified>
SELECT * FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_routines_test' AND ROUTINE_NAME = 'test_func5';







DROP DATABASE IF EXISTS i_s_routines_test;

CREATE DATABASE i_s_routines_test;
USE i_s_routines_test;

CREATE FUNCTION test_func5 (s date) RETURNS TIMESTAMP
RETURN CURRENT_TIMESTAMP;
--replace_column 24 <created> 25 <modified>
SELECT * FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_routines_test' AND ROUTINE_NAME = 'test_func5';
ALTER FUNCTION test_func5 COMMENT 'new comment added';
--replace_column 24 <created> 25 <modified>
SELECT * FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_routines_test' AND ROUTINE_NAME = 'test_func5';








DROP DATABASE IF EXISTS i_s_routines_test;


CREATE DATABASE i_s_routines_test CHARACTER SET  utf8mb3;
USE i_s_routines_test;

CREATE FUNCTION test_func5 (s CHAR(20)) RETURNS VARCHAR(30)
RETURN CONCAT('XYZ, ' ,s);
--replace_column 24 <created> 25 <modified>
SELECT * FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'i_s_routines_test' AND ROUTINE_NAME = 'test_func5';






--disable_warnings
DROP DATABASE IF EXISTS i_s_routines_test;
--enable_warnings

CREATE DATABASE i_s_routines_test;
USE i_s_routines_test;

delimiter \\;
CREATE PROCEDURE test_proc1 (OUT p_p1 timestamp) BEGIN SELECT 1 ; END; \\
delimiter ;\\

CREATE FUNCTION test_func_t (f_p1 DATETIME) RETURNS TIME RETURN NULL;
CREATE FUNCTION test_func_dt (f_p1 DATETIME) RETURNS DATETIME RETURN NULL;
CREATE FUNCTION test_func_ts (f_p1 DATETIME) RETURNS TIMESTAMP RETURN NULL;

CREATE FUNCTION test_func_t0 (f_p1 DATETIME) RETURNS TIME(0) RETURN NULL;
CREATE FUNCTION test_func_dt0 (f_p1 DATETIME) RETURNS DATETIME(0) RETURN NULL;
CREATE FUNCTION test_func_ts0 (f_p1 DATETIME) RETURNS TIMESTAMP(0) RETURN NULL;

CREATE FUNCTION test_func_t1 (f_p1 DATETIME) RETURNS TIME(1) RETURN NULL;
CREATE FUNCTION test_func_dt1 (f_p1 DATETIME) RETURNS DATETIME(1) RETURN NULL;
CREATE FUNCTION test_func_ts1 (f_p1 DATETIME) RETURNS TIMESTAMP(1) RETURN NULL;

CREATE FUNCTION test_func_t2 (f_p1 DATETIME) RETURNS TIME(2) RETURN NULL;
CREATE FUNCTION test_func_dt2 (f_p1 DATETIME) RETURNS DATETIME(2) RETURN NULL;
CREATE FUNCTION test_func_ts2 (f_p1 DATETIME) RETURNS TIMESTAMP(2) RETURN NULL;

CREATE FUNCTION test_func_t3 (f_p1 DATETIME) RETURNS TIME(3) RETURN NULL;
CREATE FUNCTION test_func_dt3 (f_p1 DATETIME) RETURNS DATETIME(3) RETURN NULL;
CREATE FUNCTION test_func_ts3 (f_p1 DATETIME) RETURNS TIMESTAMP(3) RETURN NULL;

CREATE FUNCTION test_func_t4 (f_p1 DATETIME) RETURNS TIME(4) RETURN NULL;
CREATE FUNCTION test_func_dt4 (f_p1 DATETIME) RETURNS DATETIME(4) RETURN NULL;
CREATE FUNCTION test_func_ts4 (f_p1 DATETIME) RETURNS TIMESTAMP(4) RETURN NULL;

CREATE FUNCTION test_func_t5 (f_p1 DATETIME) RETURNS TIME(5) RETURN NULL;
CREATE FUNCTION test_func_dt5 (f_p1 DATETIME) RETURNS DATETIME(5) RETURN NULL;
CREATE FUNCTION test_func_ts5 (f_p1 DATETIME) RETURNS TIMESTAMP(5) RETURN NULL;

CREATE FUNCTION test_func_t6 (f_p1 DATETIME) RETURNS TIME(6) RETURN NULL;
CREATE FUNCTION test_func_dt6 (f_p1 DATETIME) RETURNS DATETIME(6) RETURN NULL;
CREATE FUNCTION test_func_ts6 (f_p1 DATETIME) RETURNS TIMESTAMP(6) RETURN NULL;




--sorted_result
SELECT ROUTINE_NAME, ROUTINE_TYPE, DATA_TYPE, DATETIME_PRECISION from 
INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_SCHEMA='i_s_routines_test';



DROP DATABASE i_s_routines_test;
USE test;


--echo 
--echo 
--echo 
--echo 

SELECT @@sql_mode INTO @old_sql_mode;
SET sql_mode = 'pad_char_to_full_length';
CREATE FUNCTION f() RETURNS INT RETURN 1;
--echo 
--disable_result_log
SHOW FUNCTION STATUS;
--enable_result_log
DROP FUNCTION IF EXISTS f;
SET sql_mode = @old_sql_mode;


--echo
--#
-- source: t/information_schema_statistics.test:10
CREATE TEMPORARY TABLE t1 (f1 int, f2 int primary key, UNIQUE KEY (f1));
--#
-- source: t/information_schema_statistics.test:14
SELECT * FROM information_schema.tmp_tables_columns;
--#
-- source: t/information_schema_statistics.test:16
SELECT * FROM information_schema.tmp_tables_keys;
--#
-- source: t/information_schema_statistics.test:27
SELECT TABLE_SCHEMA, TABLE_NAME, TABLE_TYPE
  FROM information_schema.tables WHERE table_name='t1';
--#
-- source: t/information_schema_statistics.test:33
PREPARE st2 FROM
  "SELECT TABLE_SCHEMA, TABLE_NAME, TABLE_TYPE FROM
   information_schema.tables WHERE table_name='t1'";
--#
-- source: t/information_schema_statistics.test:36
EXECUTE st2;
--#
-- source: t/information_schema_statistics.test:37
DEALLOCATE PREPARE st2;
--#
-- source: t/information_schema_statistics.test:47
CREATE DATABASE abc;
--#
-- source: t/information_schema_statistics.test:48
CREATE TABLE abc.memorytable (id INT NOT NULL) ENGINE=MEMORY;
--#
-- source: t/information_schema_statistics.test:52
SELECT * FROM information_schema.TABLES WHERE TABLE_SCHEMA = 'abc';
--#
-- source: t/information_schema_statistics.test:54
DROP DATABASE abc;
--#
-- source: t/information_schema_statistics.test:74
CREATE TABLE t0 (c0 INT);
--#
-- source: t/information_schema_statistics.test:75
INSERT INTO t0 VALUES (1),(2),(3),(4),(5);
--#
-- source: t/information_schema_statistics.test:76
INSERT INTO t0 SELECT * FROM t0;
--#
-- source: t/information_schema_statistics.test:83
SET DEBUG_SYNC='before_insert_into_dd SIGNAL parked WAIT_FOR cont1';
--#
-- source: t/information_schema_statistics.test:85
INTO @v1, @v2, @v3
       FROM INFORMATION_SCHEMA.TABLES WHERE table_name='t0';
--#
-- source: t/information_schema_statistics.test:91
SET DEBUG_SYNC= 'now WAIT_FOR parked';
--#
-- source: t/information_schema_statistics.test:92
SELECT TABLE_NAME, ENGINE, TABLE_ROWS
  INTO @v1, @v2, @v3
  FROM INFORMATION_SCHEMA.TABLES WHERE table_name='t0';
--#
-- source: t/information_schema_statistics.test:96
SET DEBUG_SYNC= 'now SIGNAL cont1';
--#
-- source: t/information_schema_statistics.test:118
CREATE TABLE t0 (c0 INT) ENGINE=MyISAM;
--#
-- source: t/information_schema_statistics.test:209
CREATE TABLE t1 (
org_id INT NOT NULL AUTO_INCREMENT,
org_code VARCHAR(16) NOT NULL,
PRIMARY KEY (org_id));
--#
-- source: t/information_schema_statistics.test:214
INSERT INTO t1 VALUES (NULL, '1');
--#
-- source: t/information_schema_statistics.test:215
INSERT INTO t1 VALUES (NULL, '2');
--#
-- source: t/information_schema_statistics.test:217
SET SESSION information_schema_stats_expiry = 0;
--#
-- source: t/information_schema_statistics.test:221
CREATE FUNCTION f1(table_name VARCHAR(64)) RETURNS INT
BEGIN
DECLARE dbname VARCHAR(32) DEFAULT 'test';
DECLARE nextid INT;
SELECT DATABASE() INTO dbname;
SELECT MAX(AUTO_INCREMENT) INTO nextid FROM information_schema.tables t WHERE
table_schema = dbname AND t.table_name = table_name;
RETURN nextid;
END;
/

DELIMITER ;/

PREPARE ps1 FROM 'SELECT MAX(AUTO_INCREMENT) = ? FROM information_schema.tables WHERE
table_schema = ? AND table_name = ?';

--echo 
SELECT MAX(AUTO_INCREMENT) FROM information_schema.tables t WHERE
table_schema = 'test' AND t.table_name = 't1';

SELECT f1('t1') = 3;

SET @expected = 3;
SET @db = 'test';
SET @table = 't1';
EXECUTE ps1 USING @expected, @db, @table;

INSERT INTO t1 VALUES (NULL, '1');

--echo 
SELECT MAX(AUTO_INCREMENT) FROM information_schema.tables t WHERE
table_schema = 'test' AND t.table_name = 't1';

--echo 
SELECT f1('t1') = 4;

--echo 
SET @expected = 4;
EXECUTE ps1 USING @expected, @db, @table;

--echo 
CREATE TABLE t2 (b CHAR(250), c CHAR(250));

--echo 
DELIMITER;
--#
-- source: t/information_schema_statistics.test:266
CREATE PROCEDURE p2(tablespace VARCHAR(64))
BEGIN
SELECT DATA_FREE, FREE_EXTENTS, TOTAL_EXTENTS FROM information_schema.files WHERE
TABLESPACE_NAME = tablespace;
END;
/

--echo 
--echo 
CREATE PROCEDURE populate_t2()
BEGIN
DECLARE i INT DEFAULT 1;
WHILE (i <= 6000) DO
  INSERT INTO t2 (b,c) VALUES (repeat('b', 250), repeat('c', 250));
  SET i = i + 1;
END WHILE;
END; /
DELIMITER ;/

PREPARE ps2 FROM 'SELECT DATA_FREE, FREE_EXTENTS, TOTAL_EXTENTS FROM information_schema.files WHERE
TABLESPACE_NAME = ?';

--echo 
CALL p2('test/t2');
SET @tablespace = 'test/t2';
EXECUTE ps2 USING @tablepspace;

CALL populate_t2();

--echo 
CALL p2('test/t2');
EXECUTE ps2 USING @tablespace;
SELECT DATA_FREE, FREE_EXTENTS, TOTAL_EXTENTS FROM information_schema.files WHERE
TABLESPACE_NAME = 'test/t2';

--echo 
DROP PROCEDURE populate_t2;
DROP PROCEDURE p2;
DROP TABLE t2;
DEALLOCATE PREPARE ps1;
DROP FUNCTION f1;
DROP TABLE t1;
SET SESSION information_schema_stats_expiry = default;
--#
-- source: t/information_schema_statistics_myisam.test:21
CREATE TABLE t1 (f0 INT KEY AUTO_INCREMENT, f1 INT, f2 INT);
--#
-- source: t/information_schema_statistics_myisam.test:22
CREATE TABLE t2 (f0 INT KEY AUTO_INCREMENT, f1 INT, f2 INT) ENGINE=MYISAM;
--#
-- source: t/information_schema_statistics_myisam.test:23
CREATE TABLE t3 (f0 INT KEY AUTO_INCREMENT, f1 INT, f2 INT, KEY (f0), KEY (f1), KEY (f1, f2));
--#
-- source: t/information_schema_statistics_myisam.test:25
INSERT INTO t1 (f1, f2) VALUES (1,1 ),(2,2),(3,3),(4,4);
--#
-- source: t/information_schema_statistics_myisam.test:26
INSERT INTO t1 (f1, f2) SELECT f1, f2 FROM t1;
--#
-- source: t/information_schema_statistics_myisam.test:30
INSERT INTO t2 (f1, f2) SELECT f1, f2 FROM t1;
--#
-- source: t/information_schema_statistics_myisam.test:31
INSERT INTO t3 (f1, f2) SELECT f1, f2 FROM t1;
--#
-- source: t/information_schema_statistics_myisam.test:34
DELETE FROM t2 WHERE f1=1;
--#
-- source: t/information_schema_statistics_myisam.test:42
SELECT COUNT(*) FROM t3;
--#
-- source: t/information_schema_statistics_myisam.test:48
SELECT table_rows, avg_row_length, data_length, max_data_length, index_length,
       data_free, auto_increment, checksum, update_time, check_time
FROM information_schema.tables WHERE table_name in ('t1', 't2');
--#
-- source: t/information_schema_statistics_myisam.test:52
SELECT * FROM information_schema.statistics WHERE table_name='t3'
ORDER BY index_name, seq_in_index;
--#
-- source: t/information_schema_stats_expiry_debug.test:6
CREATE TABLE t1(a int,KEY(a));
--#
-- source: t/information_schema_stats_expiry_debug.test:9
SELECT TABLE_NAME, ENGINE, ROW_FORMAT, TABLE_ROWS, AVG_ROW_LENGTH, DATA_LENGTH,
  MAX_DATA_LENGTH, INDEX_LENGTH, DATA_FREE, AUTO_INCREMENT from
  information_schema.tables WHERE table_name='t1';
--#
-- source: t/information_schema_stats_expiry_debug.test:12
SELECT table_name, table_rows, avg_row_length, data_length, max_data_length,
  index_length, data_free, auto_increment from mysql.table_stats where table_name='t1';
--#
-- source: t/information_schema_stats_expiry_debug.test:17
SELECT TABLE_NAME,COLUMN_NAME, INDEX_NAME, CARDINALITY from
  information_schema.statistics where table_name='t1' ORDER BY COLUMN_NAME;
--#
-- source: t/information_schema_stats_expiry_debug.test:19
SELECT table_name, column_name, index_name, cardinality from mysql.index_stats
  where table_name='t1' ORDER bY column_name;
--#
-- source: t/information_schema_stats_expiry_debug.test:22
SET SESSION information_schema_stats_expiry=1;
--#
-- source: t/information_schema_stats_expiry_debug.test:23
INSERT INTO t1 VALUES(3);
--#
-- source: t/information_schema_stats_expiry_debug.test:36
SELECT table_name, column_name, index_name, cardinality from mysql.index_stats
  where table_name='t1' ORDER BY column_name;
--#
-- source: t/information_schema_stats_expiry_debug.test:39
DELETE FROM mysql.table_stats;
--#
-- source: t/information_schema_stats_expiry_debug.test:40
DELETE FROM mysql.index_stats;
--#
-- source: t/information_schema_stats_expiry_debug.test:43
CREATE TABLE t2(a int,KEY(a));
--#
-- source: t/information_schema_stats_expiry_debug.test:44
CREATE TABLE t3(b int, KEY(b));
--#
-- source: t/information_schema_stats_expiry_debug.test:49
SELECT TABLE_NAME, ENGINE, ROW_FORMAT, TABLE_ROWS, AVG_ROW_LENGTH, DATA_LENGTH,
  MAX_DATA_LENGTH, INDEX_LENGTH, DATA_FREE, AUTO_INCREMENT from
  information_schema.tables WHERE table_name='t2';
--#
-- source: t/information_schema_stats_expiry_debug.test:53
SELECT table_name, table_rows, avg_row_length, data_length, max_data_length,
  index_length, data_free, auto_increment from mysql.table_stats where table_name='t2';
--#
-- source: t/information_schema_stats_expiry_debug.test:66
ROLLBACK;
--#
-- source: t/information_schema_stats_expiry_debug.test:83
SELECT TABLE_NAME, ENGINE, ROW_FORMAT, TABLE_ROWS, AVG_ROW_LENGTH, DATA_LENGTH,
  MAX_DATA_LENGTH, INDEX_LENGTH, DATA_FREE, AUTO_INCREMENT from
  information_schema.tables WHERE table_name='t3';
--#
-- source: t/information_schema_stats_expiry_debug.test:89
DROP TABLE t2,t3;
--#
-- source: t/information_schema_stats_expiry_debug.test:90
SET SESSION information_schema_stats_expiry= default;
--#
-- source: t/information_schema_stats_expiry_debug.test:104
INSERT INTO t1 VALUES
  (0),(1),(2),(3),(4),(5),(6),(7),(8),(9),
  (10),(11),(12),(13),(14),(15),(16),(17),(18),(19);
--#
-- source: t/information_schema_stats_expiry_debug.test:109
SELECT table_rows FROM information_schema.tables WHERE table_name = "t1";
--#
-- source: t/information_schema_stats_expiry_debug.test:114
SELECT schema_name, table_name, table_rows
  FROM mysql.table_stats WHERE table_name="t1";
--#
-- source: t/init_connect.test:12
select hex(@a);
--#
-- source: t/init_connect.test:20
select @a, @b;
--#
-- source: t/init_connect.test:61
create table t1 (x int);
--#
-- source: t/init_connect.test:62
insert into t1 values (3), (5), (7);
--#
-- source: t/init_connect.test:63
create table t2 (y int);
--#
-- source: t/init_connect.test:65
create user mysqltest1@localhost;
--#
-- source: t/init_connect.test:66
grant all privileges on test.* to mysqltest1@localhost;
--#
-- source: t/init_connect.test:73
call p1();
--#
-- source: t/init_connect.test:74
drop procedure p1;
--#
-- source: t/init_connect.test:85
call p1(42);
--#
-- source: t/init_connect.test:86
select @x;
--#
-- source: t/init_connect.test:115
create procedure p1(out sum int)
begin
  declare n int default 0;
  declare c cursor for select * from t1;
  declare exit handler for not found
    begin
      close c;
      set sum = n;
    end;

  open c;
  loop
    begin
      declare x int;

      fetch c into x;
      if x > 3 then
        set n = n + x;
      end if;
    end;
  end loop;
end|
delimiter ;|

set global init_connect="call p1(@sum)";
connect (con1,localhost,mysqltest1,,);
connection con1;
select @sum;

connection con0;
disconnect con1;
drop procedure p1;



delimiter;
--#
-- source: t/init_connect.test:151
create procedure p1(tbl char(10), v int)
begin
  set @s = concat('insert into ', tbl, ' values (?)');
  set @v = v;
  prepare stmt1 from @s;
  execute stmt1 using @v;
  deallocate prepare stmt1;
end|
delimiter ;|

set global init_connect="call p1('t1', 11)";
connect (con1,localhost,mysqltest1,,);
connection con1;
select * from t1;

connection con0;
disconnect con1;
drop procedure p1;



delimiter;
--#
-- source: t/init_file.test:13
INSERT INTO init_file.startup VALUES ( NOW() );
--#
-- source: t/init_file.test:14
SELECT * INTO @X FROM init_file.startup limit 0,1;
--#
-- source: t/init_file.test:15
SELECT * INTO @Y FROM init_file.startup limit 1,1;
--#
-- source: t/init_file.test:16
SELECT YEAR(@X)-YEAR(@Y);
--#
-- source: t/init_file.test:18
DROP DATABASE init_file;
--#
-- source: t/init_file_one_line_multiple_statements.test:19
CREATE USER 'test'@'localhost';
--#
-- source: t/init_file_one_line_multiple_statements.test:44
DROP DATABASE foo;
--#
-- source: t/init_file_one_line_multiple_statements.test:45
DROP USER 'test'@'localhost';
--#
-- source: t/initialize-bug20350099.test:4
call mtr.add_suppression("Plugin validate_password reported: .Dictionary file not specified.");
--#
-- source: t/initialize-bug20350099.test:77
SELECT TABLE_NAME,COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA='mysql' ORDER BY TABLE_NAME,ORDINAL_POSITION;
--#
-- source: t/initialize-bug20350099.test:83
SELECT user, host, plugin, LENGTH(authentication_string)
  FROM mysql.user ORDER BY user;
--#
-- source: t/initialize-bug21335821.test:55
SELECT PLUGIN_STATUS FROM mysql.t1
  WHERE PLUGIN_NAME = 'validate_password';
--#
-- source: t/initialize-bug21335821.test:59
SELECT PLUGIN_STATUS FROM INFORMATION_SCHEMA.plugins
  WHERE PLUGIN_NAME = 'validate_password';
--#
-- source: t/initialize-bug35254025.test:36
SHOW DATABASES LIKE 'sys';
--#
-- source: t/initialize-errors.test:62
CREATE DATABASE test;
--#
-- source: t/initialize-init-acls.test:79
SHOW GRANTS FOR u3@localhost;
--#
-- source: t/initialize-sha256.test:79
SELECT user, host, plugin, LENGTH(authentication_string) > 0
  FROM mysql.user ORDER BY user;
--#
-- source: t/initialize.test:100
SELECT user, host, plugin, LENGTH(authentication_string)
  FROM mysql.user ORDER by user;
--#
-- source: t/initialize.test:106
SELECT COUNT(*) FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_SCHEMA = 'sys' AND ROUTINE_TYPE = 'PROCEDURE';
--#
-- source: t/initialize.test:108
SELECT COUNT(*) FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_SCHEMA = 'sys' AND ROUTINE_TYPE = 'FUNCTION';
--#
-- source: t/initialize.test:110
SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'sys' AND TABLE_TYPE = 'BASE TABLE';
--#
-- source: t/initialize.test:112
SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'sys' AND TABLE_TYPE = 'VIEW';
--#
-- source: t/initialize.test:114
SELECT COUNT(*) FROM INFORMATION_SCHEMA.TRIGGERS WHERE TRIGGER_SCHEMA = 'sys';
--#
-- source: t/initialize.test:202
SELECT a FROM t1 ORDER BY a;
--#
-- source: t/initialize.test:325
SELECT * FROM information_schema.schemata;
--#
-- source: t/innodb_deadlock.test:8
create table t2(b int)engine=innodb;
--#
-- source: t/innodb_deadlock.test:11
create procedure p1()
begin
  declare counter integer default 0;
  declare continue handler for sqlexception begin set counter = counter + 10;end;
  repeat
    if rand()>0.5 then start transaction; end if;
    if rand()>0.5 then 
      select var_samp(1), exists(select 1 from t1 lock in share mode) 
      from t1 into @a,@b; 
    end if;
    if rand()>0.5 then 
      select var_samp(1), exists(select 1 from t1 for update)
      from t1 into @a,@b; 
    end if;
    if rand()>0.5 then insert ignore into t1 values (); end if;
    if rand()>0.5 then insert ignore into t2 values (); end if;
    if rand()>0.5 then delete from t1; end if;
    if rand()>0.5 then delete from t2; end if;
    if rand()>0.5 then commit; end if;
    set counter = counter + 1;
  until counter >= 100 end repeat;
end $
delimiter ;$

--enable_connect_log
--connect(con1, localhost, root)
--disable_result_log
--send call p1();   
--connection default
call p1();
--connection con1
--echo reap
--reap
--echo reap done
--disconnect con1
--source include/wait_until_disconnected.inc 
--enable_result_log
--connection default
--disable_connect_log

drop procedure p1;
drop table t1,t2;

set sql_mode=default;
--#
-- source: t/innodb_explain_json_non_select_all.test:21
set @save_storage_engine= @@session.default_storage_engine;
--#
-- source: t/innodb_explain_json_non_select_all.test:22
set session default_storage_engine = InnoDB;
--#
-- source: t/innodb_explain_json_non_select_all.test:31
set default_storage_engine= @save_storage_engine;
--#
-- source: t/innodb_icp.test:19
set @save_storage_engine= @@default_storage_engine;
--#
-- source: t/innodb_icp.test:20
set default_storage_engine=InnoDB;
--#
-- source: t/innodb_mrr_cost_all.test:8
set optimizer_switch='semijoin=on,materialization=on,firstmatch=on,loosescan=on,index_condition_pushdown=on,mrr=on,mrr_cost_based=on';
--#
-- source: t/innodb_mrr_cost_icp.test:8
set optimizer_switch='index_condition_pushdown=on,mrr=on,mrr_cost_based=on';
--#
-- source: t/innodb_mysql_lock.test:20
CREATE TABLE t1(s1 INT UNIQUE) ENGINE=innodb;
--#
-- source: t/innodb_mysql_lock.test:38
SELECT COUNT(*) = 1 FROM information_schema.innodb_trx
  WHERE trx_query = 'INSERT INTO t1 VALUES (1)' AND
  trx_operation_state = 'inserting' AND
  trx_state = 'LOCK WAIT';
--#
-- source: t/innodb_mysql_lock.test:44
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE info = "DROP TABLE t1" and 
  state = "Waiting for table metadata lock";
--#
-- source: t/innodb_mysql_lock.test:58
set @@autocommit=1;
--#
-- source: t/innodb_mysql_lock.test:79
create table t1 (c1 int primary key, c2 int, c3 int) engine=InnoDB;
--#
-- source: t/innodb_mysql_lock.test:80
insert into t1 values (1,1,0),(2,2,0),(3,3,0),(4,4,0),(5,5,0);
--#
-- source: t/innodb_mysql_lock.test:83
update t1 set c3=c3+1 where c2=3;
--#
-- source: t/innodb_mysql_lock.test:101
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "alter table t1 add column c4 int";
--#
-- source: t/innodb_mysql_lock.test:108
update t1 set c3=c3+1 where c2=4;
--#
-- source: t/innodb_mysql_lock.test:134
CREATE TABLE t1 (a INT) engine=innodb;
--#
-- source: t/innodb_mysql_lock.test:170
DROP VIEW IF EXISTS v2;
--#
-- source: t/innodb_mysql_lock.test:173
CREATE TABLE t1 ( f1 INTEGER ) ENGINE = innodb;
--#
-- source: t/innodb_mysql_lock.test:174
CREATE TABLE t2 ( f1 INTEGER );
--#
-- source: t/innodb_mysql_lock.test:175
CREATE VIEW v1 AS SELECT 1 FROM t1;
--#
-- source: t/innodb_mysql_lock.test:195
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND info = "SELECT * FROM v1";
--#
-- source: t/innodb_mysql_lock.test:206
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info = "ALTER VIEW v1 AS SELECT 2 FROM t2";
--#
-- source: t/innodb_mysql_lock.test:246
CREATE TABLE t1 (id INT PRIMARY KEY, value INT) ENGINE = InnoDB;
--#
-- source: t/innodb_mysql_lock.test:247
INSERT INTO t1 VALUES (1, 12345);
--#
-- source: t/innodb_mysql_lock.test:253
SET lock_wait_timeout=1;
--#
-- source: t/innodb_mysql_lock.test:257
ALTER TABLE t1 ADD INDEX idx(value);
--#
-- source: t/innodb_mysql_lock.test:278
CREATE TABLE t1(a INT, b VARCHAR(250), PRIMARY KEY(a,b))
  engine=innodb default charset=utf8mb3;
--#
-- source: t/innodb_mysql_lock.test:280
INSERT INTO t1 VALUES (1, 'a'), (2, 'b');
--#
-- source: t/innodb_mysql_lock.test:284
CREATE INDEX t1ba ON t1(b,a);
--#
-- source: t/innodb_mysql_lock2.test:32
select @@session.transaction_isolation;
--#
-- source: t/innodb_mysql_lock2.test:39
drop table if exists t0, t1, t2, t3, t4, t5;
--#
-- source: t/innodb_mysql_lock2.test:45
drop function if exists f3;
--#
-- source: t/innodb_mysql_lock2.test:46
drop function if exists f4;
--#
-- source: t/innodb_mysql_lock2.test:47
drop function if exists f5;
--#
-- source: t/innodb_mysql_lock2.test:48
drop function if exists f6;
--#
-- source: t/innodb_mysql_lock2.test:49
drop function if exists f7;
--#
-- source: t/innodb_mysql_lock2.test:50
drop function if exists f8;
--#
-- source: t/innodb_mysql_lock2.test:51
drop function if exists f9;
--#
-- source: t/innodb_mysql_lock2.test:52
drop function if exists f10;
--#
-- source: t/innodb_mysql_lock2.test:53
drop function if exists f11;
--#
-- source: t/innodb_mysql_lock2.test:54
drop function if exists f12;
--#
-- source: t/innodb_mysql_lock2.test:55
drop function if exists f13;
--#
-- source: t/innodb_mysql_lock2.test:56
drop function if exists f14;
--#
-- source: t/innodb_mysql_lock2.test:57
drop function if exists f15;
--#
-- source: t/innodb_mysql_lock2.test:59
create table t1 (i int primary key) engine=innodb;
--#
-- source: t/innodb_mysql_lock2.test:61
create table t2 (j int primary key) engine=innodb;
--#
-- source: t/innodb_mysql_lock2.test:62
insert into t2 values (1), (2), (3), (4), (5);
--#
-- source: t/innodb_mysql_lock2.test:63
create table t3 (k int primary key) engine=innodb;
--#
-- source: t/innodb_mysql_lock2.test:64
insert into t3 values (1), (2), (3);
--#
-- source: t/innodb_mysql_lock2.test:65
create table t4 (l int primary key) engine=innodb;
--#
-- source: t/innodb_mysql_lock2.test:66
insert into t4 values (1);
--#
-- source: t/innodb_mysql_lock2.test:67
create table t5 (l int primary key) engine=innodb;
--#
-- source: t/innodb_mysql_lock2.test:68
insert into t5 values (1);
--#
-- source: t/innodb_mysql_lock2.test:69
create view v1 as select i from t1;
--#
-- source: t/innodb_mysql_lock2.test:70
create view v2 as select j from t2 where j in (select i from t1);
--#
-- source: t/innodb_mysql_lock2.test:71
create procedure p1(k int) insert into t2 values (k);
--#
-- source: t/innodb_mysql_sync.test:20
CREATE TABLE t1 (id INT) engine=innodb;
--#
-- source: t/innodb_mysql_sync.test:26
SET DEBUG_SYNC='ha_admin_try_alter SIGNAL optimize_started WAIT_FOR table_altered';
--#
-- source: t/innodb_mysql_sync.test:32
SET DEBUG_SYNC='now WAIT_FOR optimize_started';
--#
-- source: t/innodb_mysql_sync.test:33
ALTER TABLE t1 engine=memory;
--#
-- source: t/innodb_mysql_sync.test:34
SET DEBUG_SYNC='now SIGNAL table_altered';
--#
-- source: t/innodb_mysql_sync.test:59
CREATE TABLE t1(a INT) ENGINE= InnoDB;
--#
-- source: t/innodb_mysql_sync.test:63
SET DEBUG_SYNC= "ha_admin_open_ltable SIGNAL opening WAIT_FOR dropped";
--#
-- source: t/innodb_mysql_sync.test:69
SET DEBUG_SYNC= "now WAIT_FOR opening";
--#
-- source: t/innodb_mysql_sync.test:71
SET DEBUG_SYNC= "now SIGNAL dropped";
--#
-- source: t/innodb_mysql_sync.test:93
CREATE TABLE t2(id INT);
--#
-- source: t/innodb_mysql_sync.test:97
INSERT INTO t2 VALUES(connection_id());
--#
-- source: t/innodb_mysql_sync.test:98
SET DEBUG_SYNC= "open_and_process_table SIGNAL opening WAIT_FOR killed";
--#
-- source: t/innodb_mysql_sync.test:104
SELECT ((@id := id) - id) FROM t2;
--#
-- source: t/innodb_mysql_sync.test:128
SET DEBUG_SYNC= 'ha_admin_open_ltable SIGNAL waiting WAIT_FOR killed';
--#
-- source: t/innodb_mysql_sync.test:134
SET DEBUG_SYNC= 'now WAIT_FOR waiting';
--#
-- source: t/innodb_mysql_sync.test:137
SET DEBUG_SYNC= 'now SIGNAL killed';
--#
-- source: t/innodb_mysql_sync.test:169
CREATE TABLE db1.t1(id INT NOT NULL AUTO_INCREMENT PRIMARY KEY, value INT) engine=innodb;
--#
-- source: t/innodb_mysql_sync.test:170
INSERT INTO db1.t1(value) VALUES (1), (2);
--#
-- source: t/innodb_mysql_sync.test:171
SET DEBUG_SYNC= "alter_table_inplace_after_lock_downgrade SIGNAL manage WAIT_FOR query";
--#
-- source: t/innodb_mysql_sync.test:177
SET DEBUG_SYNC= "now WAIT_FOR manage";
--#
-- source: t/innodb_mysql_sync.test:181
SET DEBUG_SYNC= "now SIGNAL query";
--#
-- source: t/innodb_mysql_sync.test:191
CREATE TABLE t1(a INT NOT NULL, b INT NOT NULL) engine=innodb;
--#
-- source: t/innodb_mysql_sync.test:293
INSERT INTO t1 VALUES (1, 12345), (2, 23456);
--#
-- source: t/innodb_mysql_sync.test:297
SET SESSION debug= "+d,alter_table_rollback_new_index";
--#
-- source: t/innodb_mysql_sync.test:299
ALTER TABLE t1 ADD PRIMARY KEY(a);
--#
-- source: t/innodb_mysql_sync.test:318
CREATE TABLE t1(a int) engine=InnoDB;
--#
-- source: t/innodb_mysql_sync.test:326
SET DEBUG_SYNC= 'after_innobase_rename_table SIGNAL locked WAIT_FOR continue';
--#
-- source: t/innodb_mysql_sync.test:341
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for schema metadata lock" and
        info = "DROP DATABASE db1";
--#
-- source: t/innodb_mysql_sync.test:346
SET DEBUG_SYNC= 'now SIGNAL continue';
--#
-- source: t/innodb_mysql_sync.test:380
SET SESSION lock_wait_timeout= 1;
--#
-- source: t/innodb_mysql_sync.test:388
SET DEBUG_SYNC= 'alter_opened_table SIGNAL opened WAIT_FOR continue1';
--#
-- source: t/innodb_mysql_sync.test:389
SET DEBUG_SYNC= 'alter_table_inplace_after_lock_upgrade SIGNAL upgraded WAIT_FOR continue2';
--#
-- source: t/innodb_mysql_sync.test:390
SET DEBUG_SYNC= 'alter_table_inplace_before_commit SIGNAL beforecommit WAIT_FOR continue3';
--#
-- source: t/innodb_mysql_sync.test:391
SET DEBUG_SYNC= 'alter_table_before_main_binlog SIGNAL binlog WAIT_FOR continue4';
--#
-- source: t/innodb_mysql_sync.test:402
SET DEBUG_SYNC= 'now SIGNAL continue1';
--#
-- source: t/innodb_mysql_sync.test:403
SET DEBUG_SYNC= 'now WAIT_FOR upgraded';
--#
-- source: t/innodb_mysql_sync.test:408
INSERT INTO t1 VALUES (4,4);
--#
-- source: t/innodb_mysql_sync.test:410
SET DEBUG_SYNC= 'now SIGNAL continue2';
--#
-- source: t/innodb_mysql_sync.test:411
SET DEBUG_SYNC= 'now WAIT_FOR beforecommit';
--#
-- source: t/innodb_mysql_sync.test:416
INSERT INTO t1 VALUES (5,5);
--#
-- source: t/innodb_mysql_sync.test:418
SET DEBUG_SYNC= 'now SIGNAL continue3';
--#
-- source: t/innodb_mysql_sync.test:419
SET DEBUG_SYNC= 'now WAIT_FOR binlog';
--#
-- source: t/innodb_mysql_sync.test:424
INSERT INTO t1 VALUES (6,6);
--#
-- source: t/innodb_mysql_sync.test:426
SET DEBUG_SYNC= 'now SIGNAL continue4';
--#
-- source: t/innodb_mysql_sync.test:432
DELETE FROM t1 WHERE a= 3;
--#
-- source: t/innodb_mysql_sync.test:439
SET DEBUG_SYNC= 'alter_table_copy_after_lock_upgrade SIGNAL upgraded WAIT_FOR continue2';
--#
-- source: t/innodb_mysql_sync.test:440
SET DEBUG_SYNC= 'alter_table_before_main_binlog SIGNAL binlog WAIT_FOR continue3';
--#
-- source: t/innodb_mysql_sync.test:462
SELECT * FROM t1 limit 1;
--#
-- source: t/innodb_mysql_sync.test:485
SET DEBUG_SYNC= 'alter_table_inplace_after_lock_downgrade SIGNAL downgraded WAIT_FOR continue3';
--#
-- source: t/innodb_mysql_sync.test:486
SET DEBUG_SYNC= 'alter_table_inplace_before_commit SIGNAL beforecommit WAIT_FOR continue4';
--#
-- source: t/innodb_mysql_sync.test:487
SET DEBUG_SYNC= 'alter_table_before_main_binlog SIGNAL binlog WAIT_FOR continue5';
--#
-- source: t/innodb_mysql_sync.test:506
SET DEBUG_SYNC= 'now WAIT_FOR downgraded';
--#
-- source: t/innodb_mysql_sync.test:525
INSERT INTO t1 VALUES (7,7);
--#
-- source: t/innodb_mysql_sync.test:527
SET DEBUG_SYNC= 'now SIGNAL continue5';
--#
-- source: t/innodb_mysql_sync.test:533
DELETE FROM t1 WHERE a= 3 OR a= 4;
--#
-- source: t/innodb_mysql_sync.test:599
SET DEBUG_SYNC= 'alter_table_inplace_after_lock_downgrade SIGNAL downgraded WAIT_FOR continue';
--#
-- source: t/innodb_mysql_sync.test:603
CREATE TABLE t1(fld1 INT, fld2 INT, fld3 INT) ENGINE= INNODB;
--#
-- source: t/innodb_mysql_sync.test:604
INSERT INTO t1 VALUES (155, 45, 55);
--#
-- source: t/innodb_mysql_sync.test:616
INSERT INTO t1 VALUES (10, 11, 12);
--#
-- source: t/innodb_mysql_sync.test:617
UPDATE t1 SET fld1= 20 WHERE fld1= 155;
--#
-- source: t/innodb_mysql_sync.test:618
DELETE FROM t1 WHERE fld1= 20;
--#
-- source: t/innodb_mysql_sync.test:632
CREATE TABLE t1(fld1 INT) ENGINE= INNODB PARTITION BY HASH(fld1) PARTITIONS 4;
--#
-- source: t/innodb_mysql_sync.test:641
INSERT INTO t1 VALUES (30);
--#
-- source: t/innodb_mysql_sync.test:642
UPDATE t1 SET fld1= 20 WHERE fld1= 10;
--#
-- source: t/innodb_mysql_sync.test:655
CREATE TABLE t1(fld1 INT, fld2 INT);
--#
-- source: t/innodb_mysql_sync.test:656
INSERT INTO t1 VALUES(10, 20);
--#
-- source: t/innodb_mysql_sync.test:660
ALTER TABLE t1 ENGINE=INNODB;
--#
-- source: t/innodb_mysql_sync.test:664
SET SESSION old_alter_table= TRUE;
--#
-- source: t/innodb_mysql_sync.test:666
ALTER TABLE t1 ENGINE= INNODB;
--#
-- source: t/innodb_mysql_sync.test:668
SET DEBUG_SYNC= 'alter_table_copy_after_lock_upgrade SIGNAL upgraded';
--#
-- source: t/innodb_mysql_sync.test:679
SET SESSION old_alter_table= FALSE;
--#
-- source: t/innodb_mysql_sync.test:683
ALTER TABLE t1 FORCE, ALGORITHM= COPY;
--#
-- source: t/innodb_mysql_sync.test:684
ALTER TABLE t1 ENGINE= INNODB, ALGORITHM= COPY;
--#
-- source: t/innodb_mysql_sync.test:698
CREATE TABLE t1(fld1 CHAR(10), FULLTEXT(fld1)) ENGINE= INNODB;
--#
-- source: t/innodb_mysql_sync.test:699
INSERT INTO t1 VALUES("String1");
--#
-- source: t/innodb_mysql_sync.test:706
INSERT INTO t1 VALUES("String2");
--#
-- source: t/innodb_mysql_sync.test:763
SET DEBUG_SYNC = 'row_log_table_apply1_before SIGNAL rebuild';
--#
-- source: t/innodb_mysql_sync.test:769
SET DEBUG_SYNC= 'now WAIT_FOR rebuild';
--#
-- source: t/innodb_mysql_sync.test:802
CREATE TABLE t1(f1 INT NOT NULL, PRIMARY KEY(f1)) ENGINE=INNODB;
--#
-- source: t/innodb_mysql_sync.test:803
CREATE TABLE t2(f2 INT NOT NULL, foreign key(f2) REFERENCES t1(f1)
                ON DELETE CASCADE)ENGINE=INNODB;
--#
-- source: t/innodb_mysql_sync.test:809
SET DEBUG_SYNC= 'alter_after_copy_table SIGNAL delete_parent WAIT_FOR delete_child';
--#
-- source: t/innodb_mysql_sync.test:813
SET DEBUG_SYNC= 'now WAIT_FOR delete_parent';
--#
-- source: t/innodb_mysql_sync.test:823
SET DEBUG_SYNC= 'now SIGNAL delete_child';
--#
-- source: t/innodb_mysql_sync.test:844
CREATE TABLE t1(f1 INT NOT NULL, PRIMARY KEY(f1))ENGINE=INNODB;
--#
-- source: t/innodb_mysql_sync.test:845
CREATE TABLE t2(f2 INT NOT NULL, FOREIGN KEY(f2) REFERENCES t1(f1) ON DELETE CASCADE)ENGINE=INNODB;
--#
-- source: t/innodb_mysql_sync.test:849
SET DEBUG_SYNC='innodb_commit_inplace_alter_table_enter SIGNAL delete_parent WAIT_FOR alter_child';
--#
-- source: t/innodb_mysql_sync.test:853
SET DEBUG_SYNC='now WAIT_FOR delete_parent';
--#
-- source: t/innodb_mysql_sync.test:862
SET DEBUG_SYNC='now signal alter_child';
--#
-- source: t/innodb_mysql_sync.test:879
CREATE TABLE t2(f2 INT NOT NULL, f3 INT NOT NULL, FOREIGN KEY(f2)
                REFERENCES t1(f1) ON DELETE CASCADE,
                PRIMARY KEY(f3))ENGINE=INNODB;
--#
-- source: t/innodb_mysql_sync.test:882
CREATE TABLE t3(f4 INT NOT NULL, FOREIGN KEY(f4) REFERENCES t2(f3)
                ON DELETE CASCADE) ENGINE=INNODB;
--#
-- source: t/innodb_mysql_sync.test:885
INSERT INTO t2 VALUES(1, 2);
--#
-- source: t/innodb_mysql_sync.test:886
INSERT INTO t3 VALUES(2);
--#
-- source: t/innodb_mysql_sync.test:889
SET DEBUG_SYNC= 'alter_after_copy_table SIGNAL delete_parent_parent WAIT_FOR delete_child';
--#
-- source: t/innodb_mysql_sync.test:893
SET DEBUG_SYNC= 'now WAIT_FOR delete_parent_parent';
--#
-- source: t/innodb_mysql_sync.test:936
SET DEBUG_SYNC='innodb_commit_inplace_alter_table_enter SIGNAL delete_parent_parent WAIT_FOR alter_child';
--#
-- source: t/innodb_mysql_sync.test:940
SET DEBUG_SYNC='now WAIT_FOR delete_parent_parent';
--#
-- source: t/innodb_mysql_sync.test:1055
CREATE TABLE t1 (fld1 VARCHAR(300), fld2 INT, KEY idx1(fld2, fld1(200)))
ENGINE=InnoDB;
--#
-- source: t/innodb_mysql_sync.test:1057
SET debug="+d,innodb_index_drop_count_zero";
--#
-- source: t/innodb_mysql_sync.test:1064
SET debug="-d,innodb_index_drop_count_zero";
--#
-- source: t/innodb_mysql_sync.test:1068
CREATE TABLE t1 (fld1 CHAR(10), KEY idx1(fld1(5))) ENGINE=InnoDB;
--#
-- source: t/innodb_mysql_sync.test:1069
SET debug="+d,innodb_index_drop_count_one";
--#
-- source: t/innodb_mysql_sync.test:1072
ALTER TABLE t1 MODIFY fld1 CHAR(5);
--#
-- source: t/innodb_mysql_sync.test:1076
SET debug="-d,innodb_index_drop_count_one";
--#
-- source: t/innodb_mysql_sync.test:1082
CREATE TABLE t1 (fld1 CHAR(10), KEY idx1(fld1)) ENGINE=InnoDB;
--#
-- source: t/innodb_mysql_sync.test:1098
ALTER TABLE t1 MODIFY fld1 CHAR(20);
--#
-- source: t/innodb_mysql_sync.test:1109
CREATE TABLE t1(fld1 VARCHAR(5), KEY(fld1)) ENGINE= InnoDB;
--#
-- source: t/innodb_mysql_sync.test:1110
SET DEBUG="+d,innodb_index_drop_count_zero";
--#
-- source: t/innodb_mysql_sync.test:1113
ALTER TABLE t1 MODIFY fld1 VARCHAR(7), ALGORITHM= INPLACE;
--#
-- source: t/innodb_mysql_sync.test:1117
ALTER TABLE t1 MODIFY fld1 VARCHAR(9), ALGORITHM= INPLACE;
--#
-- source: t/innodb_mysql_sync.test:1119
SET DEBUG="-d,innodb_index_drop_count_zero";
--#
-- source: t/innodb_mysql_sync.test:1125
ALTER TABLE t1 MODIFY fld1 VARCHAR(3), ALGORITHM= INPLACE;
--#
-- source: t/innodb_mysql_sync.test:1129
ALTER TABLE t1 MODIFY fld1 VARCHAR(256), ALGORITHM= INPLACE;
--#
-- source: t/innodb_pk_extension_hypergraph.test:3
SET EXPLAIN_FORMAT=tree;
--#
-- source: t/innodb_pk_extension_hypergraph.test:9
set optimizer_switch= "use_index_extensions=off";
--#
-- source: t/innodb_pk_extension_hypergraph.test:12
set optimizer_switch="use_index_extensions=on";
--#
-- source: t/innodb_pk_extension_hypergraph.test:15
SET EXPLAIN_FORMAT=default;
--#
-- source: t/innodb_pk_extension_on.test:11
set optimizer_switch= "use_index_extensions=on";
--#
-- source: t/innodb_recovery_with_upper_case_names.test:10
create database MYDB;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:11
USE MYDB;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:12
CREATE TABLE mytable (id int primary key) ENGINE=innodb;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:17
INSERT INTO mytable VALUES (10),(20),(30),(40);
--#
-- source: t/innodb_recovery_with_upper_case_names.test:18
INSERT INTO FOO VALUES (20),(10);
--#
-- source: t/innodb_recovery_with_upper_case_names.test:19
INSERT INTO mytable_ref VALUES (20),(10);
--#
-- source: t/innodb_recovery_with_upper_case_names.test:21
SHOW VARIABLES LIKE 'innodb_fast_shutdown';
--#
-- source: t/innodb_recovery_with_upper_case_names.test:25
INSERT INTO mytable VALUES (50);
--#
-- source: t/innodb_recovery_with_upper_case_names.test:26
INSERT INTO FOO VALUES (50);
--#
-- source: t/innodb_recovery_with_upper_case_names.test:27
INSERT INTO mytable_ref VALUES (50);
--#
-- source: t/innodb_recovery_with_upper_case_names.test:39
SELECT * FROM mytable;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:41
SELECT * FROM FOO;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:43
SELECT * FROM mytable_ref;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:45
DELETE FROM mytable WHERE id =10;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:54
CREATE TABLE MYtable (id int) ENGINE=innodb;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:57
CREATE TABLE Foo (id int) ENGINE=innodb;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:59
DROP TABLE mytable_ref,FOO;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:60
DROP TABLE mytable;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:62
DROP DATABASE MYDB;
--#
-- source: t/innodb_recovery_with_upper_case_names.test:65
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Tablespace .*, name '.*', file '.*' is missing");
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:10
set @old_heap_size= @@max_heap_table_size;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:11
set max_heap_table_size = 16384;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:13
select * from information_schema.collations order by id limit 1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:23
set optimizer_switch='loosescan=off';
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:26
create table t1 (
  a int not null,
  b int not null,
  c datetime default null
);
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:32
insert into t1 values 
(406989,67,'2006-02-23 17:08:46'), (150078,67,'2005-10-26 11:17:45'),
(406993,67,'2006-02-27 11:20:57'), (245655,67,'2005-12-08 15:59:08'),
(406994,67,'2006-02-27 11:26:46'), (256,67,null),
(398341,67,'2006-02-20 04:48:44'), (254,67,null),(1120,67,null),
(406988,67,'2006-02-23 17:07:22'), (255,67,null),
(398340,67,'2006-02-20 04:38:53'),(406631,67,'2006-02-23 10:49:42'),
(245653,67,'2005-12-08 15:59:07'),(406992,67,'2006-02-24 16:47:18'),
(245654,67,'2005-12-08 15:59:08'),(406995,67,'2006-02-28 11:55:00'),
(127261,67,'2005-10-13 12:17:58'),(406991,67,'2006-02-24 16:42:32'),
(245652,67,'2005-12-08 15:58:27'),(398545,67,'2006-02-20 04:53:13'),
(154504,67,'2005-10-28 11:53:01'),(9199,67,null),(1,67,'2006-02-23 15:01:35'),
(223456,67,null),(4101,67,null),(1133,67,null),
(406990,67,'2006-02-23 18:01:45'),(148815,67,'2005-10-25 15:34:17'),
(148812,67,'2005-10-25 15:30:01'),(245651,67,'2005-12-08 15:58:27');
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:47
insert into t1 select a+10, b+10, c from t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:48
insert into t1 select a+20, b+20, c from t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:49
insert into t1 select a+30, b+30, c from t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:50
insert into t1 select a+40, b+40, c from t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:51
insert into t1 select a+50, b+50, c from t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:52
insert into t1 select a+60, b+60, c from t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:53
insert into t1 select a+70, b+70, c from t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:54
insert into t1 select a+80, b+80, c from t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:55
drop table if exists t11;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:56
create table t11 select * from t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:59
explain select * from t1 where a in (select a from t11) order by 1, 2, 3 limit 1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:60
select * from t1 where a in (select a from t11) order by 1, 2, 3 limit 1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:68
drop table t11;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:75
INSERT INTO t1 (id) VALUES (1), (1), (1),(1);
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:76
INSERT INTO t1 (id) SELECT id FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:81
INSERT INTO t1 SELECT id+1 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:82
INSERT INTO t1 SELECT id+2 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:83
INSERT INTO t1 SELECT id+4 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:84
INSERT INTO t1 SELECT id+8 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:85
INSERT INTO t1 SELECT id+16 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:86
INSERT INTO t1 SELECT id+32 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:87
INSERT INTO t1 SELECT id+64 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:88
INSERT INTO t1 SELECT id+128 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:89
INSERT INTO t1 SELECT id+256 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:90
INSERT INTO t1 SELECT id+512 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:91
INSERT INTO t1 SELECT id+1024 FROM t1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:93
INSERT INTO t2 SELECT id + 2000 FROM t1 limit 4000;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:96
explain select * from t1 union select * from t2 order by 1 limit 1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:97
select * from t1 union select * from t2 order by 1 limit 1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:100
explain SELECT SUM(id) sm FROM t1 group by id order by sm limit 1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:101
SELECT SUM(id) sm FROM t1 group by id order by sm limit 1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:104
explain SELECT SUM(DISTINCT t1.id) sm FROM t1 left join t2 on t1.id=t2.id GROUP BY t1.id order by sm limit 1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:105
SELECT SUM(DISTINCT t1.id) sm FROM t1 left join t2 on t1.id=t2.id GROUP BY t1.id order by sm limit 1;
--#
-- source: t/innodb_tmp_table_heap_to_disk.test:107
set max_heap_table_size = @old_heap_size;
--#
-- source: t/insert.test:16
SET SESSION binlog_format= MIXED;
--#
-- source: t/insert.test:28
insert into t1 values (a+2);
--#
-- source: t/insert.test:29
insert into t1 values (a+3),(a+4);
--#
-- source: t/insert.test:30
insert into t1 values (5),(a+6);
--#
-- source: t/insert.test:38
create table t1 (id int not null auto_increment primary key, username varchar(32) not null, unique (username));
--#
-- source: t/insert.test:39
insert into t1 values (0,"mysql");
--#
-- source: t/insert.test:40
insert into t1 values (0,"mysql ab");
--#
-- source: t/insert.test:41
insert into t1 values (0,"mysql a");
--#
-- source: t/insert.test:42
insert into t1 values (0,"r1manic");
--#
-- source: t/insert.test:43
insert into t1 values (0,"r1man");
--#
-- source: t/insert.test:50
create table t1 (a int not null auto_increment, primary key (a), t timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, c char(10) default "hello", i int);
--#
-- source: t/insert.test:52
select a,t>0,c,i from t1;
--#
-- source: t/insert.test:54
insert into t1 set a=default,t=default,c=default;
--#
-- source: t/insert.test:55
insert into t1 set a=default,t=default,c=default,i=default;
--#
-- source: t/insert.test:56
insert into t1 set a=4,t=0,c="a",i=5;
--#
-- source: t/insert.test:57
insert into t1 set a=5,t=0,c="a",i=null;
--#
-- source: t/insert.test:66
create table t1 (id int NOT NULL DEFAULT 8);
--#
-- source: t/insert.test:69
insert into t1 values (1), (NULL), (2);
--#
-- source: t/insert.test:77
create table t1 (email varchar(50));
--#
-- source: t/insert.test:78
insert into t1 values ('sasha@mysql.com'),('monty@mysql.com'),('foo@hotmail.com'),('foo@aol.com'),('bar@aol.com');
--#
-- source: t/insert.test:79
create table t2(id int not null auto_increment primary key, t2 varchar(50), unique(t2));
--#
-- source: t/insert.test:80
insert into t2 (t2) select distinct substring(email, locate('@', email)+1) from t1;
--#
-- source: t/insert.test:85
select id from t2;
--#
-- source: t/insert.test:87
select t2 from t2;
--#
-- source: t/insert.test:96
create table t1 (c int);
--#
-- source: t/insert.test:97
insert into mysqltest.t1 set mysqltest.t1.c = '1';
--#
-- source: t/insert.test:105
create table t1(number int auto_increment primary key, original_value varchar(50), f_double double, f_float float, f_double_7_2 double(7,2), f_float_4_3 float (4,3), f_double_u double unsigned, f_float_u float unsigned, f_double_15_1_u double(15,1) unsigned, f_float_3_1_u float (3,1) unsigned);
--#
-- source: t/insert.test:107
set @value= "aa";
--#
-- source: t/insert.test:108
insert into t1 values(null,@value,@value,@value,@value,@value,@value,@value,@value,@value);
--#
-- source: t/insert.test:111
set @value= "1aa";
--#
-- source: t/insert.test:115
set @value= "aa1";
--#
-- source: t/insert.test:119
set @value= "1e+1111111111a";
--#
-- source: t/insert.test:123
set @value= "-1e+1111111111a";
--#
-- source: t/insert.test:128
set @value= 1e+1111111111;
--#
-- source: t/insert.test:130
set @value= -1e+1111111111;
--#
-- source: t/insert.test:133
set @value= 1e+111;
--#
-- source: t/insert.test:137
set @value= -1e+111;
--#
-- source: t/insert.test:141
set @value= 1;
--#
-- source: t/insert.test:145
set @value= -1;
--#
-- source: t/insert.test:157
create table t1(id1 int not null auto_increment primary key, t char(12));
--#
-- source: t/insert.test:158
create table t2(id2 int not null, t char(12));
--#
-- source: t/insert.test:159
create table t3(id3 int not null, t char(12), index(id3));
--#
-- source: t/insert.test:181
insert into  t2 select t1.* from t1, t2 t, t3 where  t1.id1 = t.id2 and t.id2 = t3.id3;
--#
-- source: t/insert.test:195
INSERT INTO t1 VALUES(1, 1), (2);
--#
-- source: t/insert.test:199
INSERT INTO t1 VALUES(1, 1), (3, 3, 3);
--#
-- source: t/insert.test:201
INSERT INTO t1(a, b) VALUES(1);
--#
-- source: t/insert.test:203
INSERT INTO t1(a, b) VALUES(1, 1, 1);
--#
-- source: t/insert.test:205
INSERT INTO t1(a, b) VALUES(1, 1), (2);
--#
-- source: t/insert.test:209
INSERT INTO t1(a, b) VALUES(1, 1), (3, 3, 3);
--#
-- source: t/insert.test:217
insert into t1 (a,b) values (a,b);
--#
-- source: t/insert.test:218
insert into t1 SET a=1, b=a+1;
--#
-- source: t/insert.test:219
insert into t1 (a,b) select 1,2;
--#
-- source: t/insert.test:220
INSERT INTO t1 ( a ) SELECT 0 ON DUPLICATE KEY UPDATE a = a + VALUES (a);
--#
-- source: t/insert.test:222
prepare stmt1 from ' replace into t1 (a,a) select 100, ''hundred'' ';
--#
-- source: t/insert.test:224
insert into t1 (a,b) values (1,1,1);
--#
-- source: t/insert.test:226
insert into t1 (a,b,b) values (1,1,1);
--#
-- source: t/insert.test:228
insert into t1 (a,a) values (1,1,1);
--#
-- source: t/insert.test:230
insert into t1 (a,a) values (1,1);
--#
-- source: t/insert.test:232
insert into t1 SET a=1,b=2,a=1;
--#
-- source: t/insert.test:234
insert into t1 (b,b) select 1,2;
--#
-- source: t/insert.test:236
INSERT INTO t1 (b,b) SELECT 0,0 ON DUPLICATE KEY UPDATE a = a + VALUES (a);
--#
-- source: t/insert.test:244
create table t1 (id int primary key, data int);
--#
-- source: t/insert.test:245
insert into t1 values (1, 1), (2, 2), (3, 3);
--#
-- source: t/insert.test:246
select row_count();
--#
-- source: t/insert.test:247
insert ignore into t1 values (1, 1);
--#
-- source: t/insert.test:252
replace into t1 values (1, 11);
--#
-- source: t/insert.test:254
replace into t1 values (4, 4);
--#
-- source: t/insert.test:258
insert into t1 values (2, 2) on duplicate key update data= data + 10;
--#
-- source: t/insert.test:260
insert into t1 values (5, 5) on duplicate key update data= data + 10;
--#
-- source: t/insert.test:267
create table t1 (f1 int unique, f2 int);
--#
-- source: t/insert.test:268
create table t2 (f3 int, f4 int);
--#
-- source: t/insert.test:269
create view v1 as select * from t1, t2 where f1= f3;
--#
-- source: t/insert.test:270
insert into t1 values (1,11), (2,22);
--#
-- source: t/insert.test:271
insert into t2 values (1,12), (2,24);
--#
-- source: t/insert.test:273
insert into v1 (f1) values (3) on duplicate key update f3= f3 + 10;
--#
-- source: t/insert.test:275
insert into v1 (f1) values (3) on duplicate key update f1= f3 + 10;
--#
-- source: t/insert.test:288
CREATE TABLE t1 (
  a char(20) NOT NULL,
  b char(7) DEFAULT NULL,
  c char(4) DEFAULT NULL
);
--#
-- source: t/insert.test:294
INSERT INTO t1(a,b,c) VALUES (9.999999e+0, 9.999999e+0, 9.999e+0);
--#
-- source: t/insert.test:295
INSERT INTO t1(a,b,c) VALUES (1.225e-05, 1.225e-05, 1.225e-05);
--#
-- source: t/insert.test:296
INSERT INTO t1(a,b) VALUES (1.225e-04, 1.225e-04);
--#
-- source: t/insert.test:297
INSERT INTO t1(a,b) VALUES (1.225e-01, 1.225e-01);
--#
-- source: t/insert.test:298
INSERT INTO t1(a,b) VALUES (1.225877e-01, 1.225877e-01);
--#
-- source: t/insert.test:299
INSERT INTO t1(a,b) VALUES (1.225e+01, 1.225e+01);
--#
-- source: t/insert.test:300
INSERT INTO t1(a,b,c) VALUES (1.225e+01, 1.225e+01, 1.225e+01);
--#
-- source: t/insert.test:301
INSERT INTO t1(a,b) VALUES (1.225e+05, 1.225e+05);
--#
-- source: t/insert.test:302
INSERT INTO t1(a,b) VALUES (1.225e+10, 1.225e+10);
--#
-- source: t/insert.test:303
INSERT INTO t1(a,b) VALUES (1.225e+15, 1.225e+15);
--#
-- source: t/insert.test:304
INSERT INTO t1(a,b) VALUES (5000000e+0, 5000000e+0);
--#
-- source: t/insert.test:305
INSERT INTO t1(a,b) VALUES (1.25e+78, 1.25e+78);
--#
-- source: t/insert.test:306
INSERT INTO t1(a,b) VALUES (1.25e-94, 1.25e-94);
--#
-- source: t/insert.test:307
INSERT INTO t1(a,b) VALUES (1.25e+203, 1.25e+203);
--#
-- source: t/insert.test:308
INSERT INTO t1(a,b) VALUES (1.25e-175, 1.25e-175);
--#
-- source: t/insert.test:309
INSERT INTO t1(a,c) VALUES (1.225e+0, 1.225e+0);
--#
-- source: t/insert.test:310
INSERT INTO t1(a,c) VALUES (1.37e+0, 1.37e+0);
--#
-- source: t/insert.test:311
INSERT INTO t1(a,c) VALUES (-1.37e+0, -1.37e+0);
--#
-- source: t/insert.test:312
INSERT INTO t1(a,c) VALUES (1.87e-3, 1.87e-3);
--#
-- source: t/insert.test:313
INSERT INTO t1(a,c) VALUES (-1.87e-2, -1.87e-2);
--#
-- source: t/insert.test:314
INSERT INTO t1(a,c) VALUES (5000e+0, 5000e+0);
--#
-- source: t/insert.test:315
INSERT INTO t1(a,c) VALUES (-5000e+0, -5000e+0);
--#
-- source: t/insert.test:320
CREATE TABLE t1 (
  a char(20) NOT NULL,
  b char(7) DEFAULT NULL,
  c char(5)
);
--#
-- source: t/insert.test:358
CREATE TABLE t (a CHAR(10),b INT);
--#
-- source: t/insert.test:360
INSERT INTO t(a) SELECT rand() FROM t;
--#
-- source: t/insert.test:367
CREATE TABLE t1 (c1 INT NOT NULL);
--#
-- source: t/insert.test:368
INSERT INTO t1 VALUES(4188.32999999999992724042385816574096679687500),
('4188.32999999999992724042385816574096679687500'), (4188);
--#
-- source: t/insert.test:372
CREATE TABLE t2 (c1 BIGINT);
--#
-- source: t/insert.test:373
INSERT INTO t2 VALUES('15449237462.0000000000');
--#
-- source: t/insert.test:381
CREATE TABLE t1(f1 FLOAT);
--#
-- source: t/insert.test:382
INSERT INTO t1 VALUES (1.23);
--#
-- source: t/insert.test:383
CREATE TABLE t2(f1 CHAR(1));
--#
-- source: t/insert.test:384
INSERT INTO t2 SELECT f1 FROM t1;
--#
-- source: t/insert.test:396
create table t1 (data varchar(4) not null);
--#
-- source: t/insert.test:405
execute stmt;
--#
-- source: t/insert.test:430
INSERT INTO t1 (a, a) VALUES (1, 1);
--#
-- source: t/insert.test:433
INSERT IGNORE t1 (a, a) VALUES (1, 1);
--#
-- source: t/insert.test:436
INSERT IGNORE t1 (a, a) SELECT 1,1;
--#
-- source: t/insert.test:439
INSERT IGNORE t1 (a, a) SELECT 1,1 UNION SELECT 2,2;
--#
-- source: t/insert.test:448
INSERT DELAYED INTO t1 VALUES ( 1 );
--#
-- source: t/insert.test:449
REPLACE DELAYED INTO t1 VALUES ( 1 );
--#
-- source: t/insert.test:473
CREATE TABLE default_date(a DATE NOT NULL DEFAULT '0000-00-00');
--#
-- source: t/insert.test:487
INSERT INTO default_date VALUES('0000-00-00');
--#
-- source: t/insert.test:489
SELECT * FROM default_date;
--#
-- source: t/insert.test:491
DROP TABLE default_date;
--#
-- source: t/insert.test:498
CREATE TABLE t (a INT PRIMARY KEY);
--#
-- source: t/insert.test:499
INSERT IGNORE INTO t VALUES (1);
--#
-- source: t/insert.test:500
INSERT IGNORE INTO t VALUES (1),(1);
--#
-- source: t/insert.test:508
CREATE TABLE t1(pk INTEGER PRIMARY KEY, a INTEGER);
--#
-- source: t/insert.test:509
CREATE TABLE t2(pk INTEGER PRIMARY KEY, a INTEGER);
--#
-- source: t/insert.test:510
CREATE TABLE t3(a INTEGER);
--#
-- source: t/insert.test:511
CREATE TABLE t4(b INTEGER);
--#
-- source: t/insert.test:513
INSERT INTO t2 VALUES(1, 10), (2, 20), (3, 30), (4, 40);
--#
-- source: t/insert.test:514
INSERT INTO t3 VALUES(1), (3);
--#
-- source: t/insert.test:517
CREATE VIEW v1 AS
SELECT * FROM t1 WHERE pk IN (SELECT a FROM t3);
--#
-- source: t/insert.test:520
CREATE VIEW v2 AS
SELECT * FROM t2 WHERE pk IN (SELECT a FROM t3);
--#
-- source: t/insert.test:523
CREATE VIEW v3 AS
SELECT t1.pk,t1.a FROM t1 JOIN t4 ON pk IN (SELECT a FROM t3);
--#
-- source: t/insert.test:529
INSERT INTO v1
SELECT * FROM v2;
--#
-- source: t/insert.test:537
INSERT INTO v3(pk,a)
SELECT * FROM v2;
--#
-- source: t/insert.test:547
INSERT INTO v1
SELECT dt.pk, v2.a
FROM (SELECT * FROM v2) AS dt JOIN v2 ON dt.pk=v2.pk;
--#
-- source: t/insert.test:560
CREATE VIEW v AS SELECT * FROM t1 JOIN t2 ON TRUE;
--#
-- source: t/insert.test:563
INSERT INTO v(a) VALUES(1);
--#
-- source: t/insert.test:569
INSERT INTO v(b) VALUES(1);
--#
-- source: t/insert.test:575
INSERT INTO v(a) SELECT 2;
--#
-- source: t/insert.test:581
INSERT INTO v(b) SELECT 2;
--#
-- source: t/insert.test:594
CREATE TABLE t1(a1 INTEGER PRIMARY KEY, b1 INTEGER);
--#
-- source: t/insert.test:595
CREATE TABLE t2(a2 INTEGER PRIMARY KEY, b2 INTEGER);
--#
-- source: t/insert.test:598
INSERT INTO v(a1,b1) VALUES (11, 0) ON DUPLICATE KEY UPDATE b1=b1+1;
--#
-- source: t/insert.test:601
INSERT INTO v(a2,b2) VALUES (21, 0) ON DUPLICATE KEY UPDATE b2=b2+1;
--#
-- source: t/insert.test:604
SELECT * FROM v;
--#
-- source: t/insert.test:609
INSERT INTO v(a1,b1) SELECT 11, 0 ON DUPLICATE KEY UPDATE b1=b1+1;
--#
-- source: t/insert.test:612
INSERT INTO v(a2,b2) SELECT 21, 0 ON DUPLICATE KEY UPDATE b2=b2+1;
--#
-- source: t/insert.test:624
CREATE VIEW v1 AS SELECT a FROM t1 ORDER BY a;
--#
-- source: t/insert.test:626
INSERT INTO v1 SELECT 3;
--#
-- source: t/insert.test:627
REPLACE INTO v1 SELECT 3;
--#
-- source: t/insert.test:629
INSERT INTO v1 VALUES(3);
--#
-- source: t/insert.test:630
REPLACE INTO v1 VALUES(3);
--#
-- source: t/insert.test:639
CREATE TABLE t1 ( pk INT, PRIMARY KEY (pk));
--#
-- source: t/insert.test:645
CREATE VIEW v1 AS SELECT * FROM t2 AS a
                  WHERE a.pk IN ( SELECT pk FROM t1 AS b WHERE b.pk = a.pk );
--#
-- source: t/insert.test:648
CREATE VIEW v2 AS SELECT * FROM t1 AS a
                  WHERE a.pk IN ( SELECT pk FROM v1 AS b WHERE b.pk = a.pk );
--#
-- source: t/insert.test:651
PREPARE st1 FROM 'INSERT INTO v2 (pk) VALUES ( 1 )';
--#
-- source: t/insert.test:652
EXECUTE st1;
--#
-- source: t/insert.test:664
CREATE TABLE t1 (pk INT, PRIMARY KEY (pk));
--#
-- source: t/insert.test:667
CREATE ALGORITHM = TEMPTABLE VIEW v2 AS
   SELECT * FROM t1 AS a NATURAL JOIN t1 b WHERE pk BETWEEN 1 AND 2;
--#
-- source: t/insert.test:670
CREATE ALGORITHM = UNDEFINED VIEW v1 AS
   SELECT * FROM t1 AS a
   WHERE a.pk IN ( SELECT pk FROM v2 AS b WHERE b.pk = a.pk );
--#
-- source: t/insert.test:674
PREPARE st1 FROM "INSERT INTO v1 (pk) VALUES (2)";
--#
-- source: t/insert.test:687
CREATE TABLE t1 (fld1 INT PRIMARY KEY) ENGINE=INNODB;
--#
-- source: t/insert.test:688
CREATE TABLE t2 (fld2 INT, FOREIGN KEY (fld2) REFERENCES t1 (fld1))
ENGINE=INNODB;
--#
-- source: t/insert.test:694
INSERT IGNORE INTO t2 VALUES(1);
--#
-- source: t/insert.test:695
UPDATE IGNORE t2 SET fld2=20 WHERE fld2=0;
--#
-- source: t/insert.test:696
UPDATE IGNORE t1 SET fld1=20 WHERE fld1=0;
--#
-- source: t/insert.test:699
UPDATE IGNORE t1, t2 SET t2.fld2= t2.fld2 + 3;
--#
-- source: t/insert.test:700
UPDATE IGNORE t1, t2 SET t1.fld1= t1.fld1 + 3;
--#
-- source: t/insert.test:707
UPDATE t2 SET fld2=20 WHERE fld2=0;
--#
-- source: t/insert.test:710
UPDATE t1 SET fld1=20 WHERE fld1=0;
--#
-- source: t/insert.test:713
UPDATE t1, t2 SET t2.fld2= t2.fld2 + 3;
--#
-- source: t/insert.test:716
UPDATE t1, t2 SET t1.fld1= t1.fld1 + 3;
--#
-- source: t/insert.test:725
CREATE TABLE t1 (fld1 INT PRIMARY KEY) ENGINE= INNODB;
--#
-- source: t/insert.test:727
CREATE TABLE t2 (fld1 VARCHAR(10), fld2 INT NOT NULL,
CONSTRAINT fk FOREIGN KEY (fld2) REFERENCES t1(fld1)) ENGINE= INNODB;
--#
-- source: t/insert.test:732
INSERT INTO t2 VALUES('abc', 2) ON DUPLICATE KEY UPDATE fld1= 'def';
--#
-- source: t/insert.test:734
REPLACE INTO t2 VALUES('abc', 2);
--#
-- source: t/insert.test:736
INSERT IGNORE INTO t2 VALUES('abc', 2) ON DUPLICATE KEY UPDATE fld1= 'def';
--#
-- source: t/insert.test:749
CREATE DATABASE meow;
--#
-- source: t/insert.test:754
CREATE TABLE table_target   ( mexs_id CHAR(8), messzeit TIMESTAMP, PRIMARY KEY (mexs_id));
--#
-- source: t/insert.test:755
CREATE TABLE table_target2  ( mexs_id CHAR(8), messzeit TIMESTAMP, PRIMARY KEY (mexs_id));
--#
-- source: t/insert.test:756
CREATE TABLE table_target3  ( mexs_id CHAR(8), messzeit TIMESTAMP, PRIMARY KEY (mexs_id));
--#
-- source: t/insert.test:757
CREATE VIEW view_target2 AS SELECT mexs_id,messzeit FROM table_target2;
--#
-- source: t/insert.test:758
CREATE SQL SECURITY INVOKER VIEW view_target3 AS SELECT mexs_id,messzeit FROM table_target3;
--#
-- source: t/insert.test:761
CREATE TABLE table_countries ( country CHAR(2), iso_short_en VARCHAR(64), PRIMARY KEY (country));
--#
-- source: t/insert.test:762
INSERT INTO table_countries VALUES ('YY','Entenhausen');
--#
-- source: t/insert.test:764
CREATE TABLE table_stations ( mexs_id VARCHAR(8), icao VARCHAR(4), country CHAR(2), PRIMARY KEY (mexs_id), UNIQUE KEY icao (icao), KEY country (country), CONSTRAINT stations_ibfk_8 FOREIGN KEY (country) REFERENCES table_countries (country) ON UPDATE CASCADE);
--#
-- source: t/insert.test:765
INSERT INTO table_stations VALUES ('87654321','XXXX','YY');
--#
-- source: t/insert.test:767
CREATE ALGORITHM=MERGE SQL SECURITY INVOKER VIEW view_stations AS select table_stations.mexs_id AS mexs_id, table_stations.icao AS icao, table_stations.country AS landescode from (table_stations join table_countries on((table_stations.country = table_countries.country)));
--#
-- source: t/insert.test:769
CREATE TABLE table_source ( id varchar(4), datetime TIMESTAMP, PRIMARY KEY (id));
--#
-- source: t/insert.test:770
INSERT INTO  table_source VALUES ('XXXX','2006-07-12 07:50:00');
--#
-- source: t/insert.test:772
CREATE USER user20989@localhost;
--#
-- source: t/insert.test:773
GRANT  SELECT                ON table_source    TO   user20989@localhost;
--#
-- source: t/insert.test:774
GRANT  SELECT                ON table_countries TO   user20989@localhost;
--#
-- source: t/insert.test:775
GRANT  SELECT                ON table_stations  TO   user20989@localhost;
--#
-- source: t/insert.test:776
GRANT  SELECT                ON view_stations   TO   user20989@localhost;
--#
-- source: t/insert.test:777
GRANT  SELECT                ON table_target    TO   user20989@localhost;
--#
-- source: t/insert.test:778
GRANT  SELECT                ON table_target2   TO   user20989@localhost;
--#
-- source: t/insert.test:779
GRANT  INSERT,DELETE,SELECT  ON view_target3    TO   user20989@localhost;
--#
-- source: t/insert.test:785
REPLACE INTO    table_target
SELECT          stations.mexs_id AS mexs_id, datetime AS messzeit
FROM            table_source
INNER JOIN      view_stations AS stations
ON              table_source.id = stations.icao
LEFT JOIN       table_target AS old
USING           (mexs_id);
--#
-- source: t/insert.test:794
REPLACE INTO    view_target2
SELECT          stations.mexs_id AS mexs_id, datetime AS messzeit
FROM            table_source
INNER JOIN      view_stations AS stations
ON              table_source.id = stations.icao
LEFT JOIN       view_target2 AS old
USING           (mexs_id);
--#
-- source: t/insert.test:803
REPLACE INTO    view_target3
SELECT          stations.mexs_id AS mexs_id, datetime AS messzeit
FROM            table_source
INNER JOIN      view_stations AS stations
ON              table_source.id = stations.icao
LEFT JOIN       view_target3 AS old
USING           (mexs_id);
--#
-- source: t/insert.test:814
GRANT  INSERT,DELETE         ON table_target    TO   user20989@localhost;
--#
-- source: t/insert.test:815
GRANT  INSERT,DELETE,SELECT  ON view_target2    TO   user20989@localhost;
--#
-- source: t/insert.test:816
GRANT  INSERT,DELETE,SELECT  ON table_target3   TO   user20989@localhost;
--#
-- source: t/insert.test:830
REPLACE INTO    table_target2 VALUES ('00X45Y78','2006-07-12 07:50:00');
--#
-- source: t/insert.test:831
REPLACE INTO    view_target2  VALUES ('12X45Y78','2006-07-12 07:50:00');
--#
-- source: t/insert.test:833
SELECT          stations.mexs_id AS mexs_id, datetime AS messzeit
FROM            table_source
INNER JOIN      view_stations AS stations
ON              table_source.id = stations.icao
LEFT JOIN       view_target2 AS old
USING           (mexs_id);
--#
-- source: t/insert.test:859
SELECT * FROM table_target;
--#
-- source: t/insert.test:860
SELECT * FROM view_target2;
--#
-- source: t/insert.test:861
SELECT * FROM view_target3;
--#
-- source: t/insert.test:863
DROP VIEW  view_stations;
--#
-- source: t/insert.test:864
DROP TABLE table_source;
--#
-- source: t/insert.test:865
DROP TABLE table_stations;
--#
-- source: t/insert.test:866
DROP TABLE table_countries;
--#
-- source: t/insert.test:867
DROP TABLE table_target;
--#
-- source: t/insert.test:868
DROP TABLE table_target2;
--#
-- source: t/insert.test:869
DROP TABLE table_target3;
--#
-- source: t/insert.test:870
DROP VIEW  view_target2;
--#
-- source: t/insert.test:871
DROP VIEW  view_target3;
--#
-- source: t/insert.test:872
DROP USER  user20989@localhost;
--#
-- source: t/insert.test:878
DROP DATABASE meow;
--#
-- source: t/insert.test:895
INSERT INTO t1(a, a) VALUES (1, 1);
--#
-- source: t/insert.test:898
INSERT INTO t1(a, a, b, b) VALUES (1, 1, 2, 2);
--#
-- source: t/insert.test:902
INSERT INTO t1(a, a, a, a) VALUES (1, 1, 1, 1);
--#
-- source: t/insert.test:908
CREATE TABLE t1(a INT,
                b INT GENERATED ALWAYS AS (-a) VIRTUAL,
		        c INT GENERATED ALWAYS AS (-a) STORED);
--#
-- source: t/insert.test:912
INSERT INTO t1(a) VALUES (1);
--#
-- source: t/insert.test:914
INSERT INTO t1(a,a) VALUES (1,1);
--#
-- source: t/insert.test:926
CREATE TABLE t1 ( f1 INTEGER, INDEX ( f1 ) );
--#
-- source: t/insert.test:931
INSERT INTO t2
  SELECT STRAIGHT_JOIN *
  FROM t1 AS alias1
  WHERE EXISTS (
    SELECT * FROM (
      SELECT * FROM t1 JOIN t1 AS alias2 USING ( f1 )
    ) AS alias3
    WHERE alias1.f1 < 20
  );
--#
-- source: t/insert.test:950
CREATE TABLE t(id INT PRIMARY KEY, x INT);
--#
-- source: t/insert.test:951
INSERT INTO t VALUES (0, 0) ON DUPLICATE KEY UPDATE x = VALUES(x) + 1;
--#
-- source: t/insert.test:952
INSERT INTO t VALUES (0, 0)
       ON DUPLICATE KEY UPDATE x = (SELECT VALUES(x)+1 FROM t t1);
--#
-- source: t/insert.test:954
SELECT VALUES(x) FROM t;
--#
-- source: t/insert.test:955
INSERT INTO t VALUES (1, VALUES(x));
--#
-- source: t/insert.test:961
CREATE TABLE t1 (
  pk INTEGER NOT NULL,
  col_varchar VARCHAR(64) DEFAULT NULL,
  col_blob BLOB,
  PRIMARY KEY (pk)
);
--#
-- source: t/insert.test:968
CREATE VIEW v1 AS
SELECT col_blob, pk, col_varchar
FROM t1
WHERE pk between 4 and 5;
--#
-- source: t/insert.test:973
CREATE TABLE t2 (
  pk INTEGER NOT NULL,
  col_int INTEGER DEFAULT NULL,
  col_blob BLOB,
  PRIMARY KEY (pk)
);
--#
-- source: t/insert.test:980
INSERT INTO t2 VALUES (7,8, 0xEFBFBDEFBFBDEFBFBDEFBFBD004A);
--#
-- source: t/insert.test:982
PREPARE stmt FROM
"INSERT INTO v1 (col_blob, pk, col_varchar)
 SELECT col_blob, col_int, col_blob
 FROM t2
 WHERE pk BETWEEN 7 AND 8
 LIMIT 1";
--#
-- source: t/insert.test:1048
CREATE TABLE t1 (f1 INTEGER, KEY k1 ((1)));
--#
-- source: t/insert.test:1060
CREATE TABLE t1 (f1 INTEGER, b INTEGER AS ((1)) INVISIBLE, KEY k1(b));
--#
-- source: t/insert.test:1075
INSERT INTO t1 (*) VALUES (0, 1);
--#
-- source: t/insert_debug.test:13
CREATE TABLE t1(c1 VARCHAR(10) NOT NULL, c2 VARCHAR(10) NOT NULL, c3 VARCHAR(10) NOT NULL);
--#
-- source: t/insert_debug.test:14
INSERT INTO t1(c1, c2, c3) VALUES('A1','B1','IT1'), ('A2','B2','IT1'), ('A3','B3','IT1'), ('A4','B4','IT1'), ('A5','B5','IT1'), ('A6','B6','IT1'), ('A7','B7','IT1');
--#
-- source: t/insert_debug.test:16
CREATE TABLE t2(c1 VARCHAR(10) NOT NULL, c2 VARCHAR(10) NOT NULL, c3 VARCHAR(10) NOT NULL);
--#
-- source: t/insert_debug.test:17
INSERT INTO t2(c1, c2, c3) VALUES ('A3','B3','IT2'), ('A2','B2','IT2'), ('A4','B4','IT2'), ('A5','B5','II2');
--#
-- source: t/insert_debug.test:19
CREATE TABLE result(id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT, c1 VARCHAR(10) NOT NULL, c2 VARCHAR(10),
c3 VARCHAR(10), update_count INT DEFAULT 0, UNIQUE KEY uniq_idx (c1,c2), PRIMARY KEY (id)) ENGINE = innodb;
--#
-- source: t/insert_debug.test:31
SET DEBUG_SYNC = "ha_write_row_end WAIT_FOR flushed EXECUTE 1";
--#
-- source: t/insert_debug.test:42
INSERT INTO result(c1, c2, c3) SELECT * FROM t2 ON DUPLICATE KEY UPDATE c2=t2.c2, c3='UT2', update_count=update_count+1;
--#
-- source: t/insert_debug.test:45
SET DEBUG_SYNC = "now SIGNAL flushed";
--#
-- source: t/insert_debug.test:48
SELECT * FROM result;
--#
-- source: t/insert_debug.test:52
DROP TABLE result;
--#
-- source: t/insert_myisam.test:8
create table t1 (sid char(20), id int(2) NOT NULL auto_increment, key(sid, id)) engine=myisam;
--#
-- source: t/insert_myisam.test:9
insert into t1 values ('skr',NULL),('skr',NULL),('test',NULL);
--#
-- source: t/insert_myisam.test:12
insert into t1 values ('rts',NULL),('rts',NULL),('test',NULL);
--#
-- source: t/insert_myisam.test:18
create table t1 (id int primary key auto_increment, data int, unique(data)) engine=myisam;
--#
-- source: t/insert_myisam.test:19
insert ignore into t1 values(NULL,100),(NULL,110),(NULL,120);
--#
-- source: t/insert_myisam.test:20
insert ignore into t1 values(NULL,10),(NULL,20),(NULL,110),(NULL,120),(NULL,100),(NULL,90);
--#
-- source: t/insert_myisam.test:21
insert ignore into t1 values(NULL,130),(NULL,140),(500,110),(550,120),(450,100),(NULL,150);
--#
-- source: t/insert_myisam.test:31
CREATE TABLE t2(a INT) ENGINE=MyISAM;
--#
-- source: t/insert_myisam.test:32
CREATE TRIGGER trig1 BEFORE INSERT ON t1 FOR EACH ROW INSERT INTO t2 VALUES (1);
--#
-- source: t/insert_myisam.test:34
INSERT INTO t1(b) VALUES (1);
--#
-- source: t/insert_select.test:9
create table t1 (bandID MEDIUMINT UNSIGNED NOT NULL PRIMARY KEY, payoutID SMALLINT UNSIGNED NOT NULL);
--#
-- source: t/insert_select.test:11
create table t2 (payoutID SMALLINT UNSIGNED NOT NULL PRIMARY KEY);
--#
-- source: t/insert_select.test:12
insert into t2 (payoutID) SELECT DISTINCT payoutID FROM t1;
--#
-- source: t/insert_select.test:14
insert into t2 (payoutID) SELECT payoutID+10 FROM t1;
--#
-- source: t/insert_select.test:15
insert ignore into t2 (payoutID) SELECT payoutID+10 FROM t1;
--#
-- source: t/insert_select.test:30
create table t2 (a int not null);
--#
-- source: t/insert_select.test:33
insert into t1 values (a+3);
--#
-- source: t/insert_select.test:34
insert into t1 values (4),(a+5);
--#
-- source: t/insert_select.test:38
insert into t1 select * from t1 as t2;
--#
-- source: t/insert_select.test:41
insert into t2 select * from t1 as t2;
--#
-- source: t/insert_select.test:44
insert into t1 select t2.a from t1,t2;
--#
-- source: t/insert_select.test:48
insert into t1 select * from t1,t1;
--#
-- source: t/insert_select.test:55
create table t1 (a int not null primary key, b char(10));
--#
-- source: t/insert_select.test:56
create table t2 (a int not null, b char(10));
--#
-- source: t/insert_select.test:57
insert into t1 values (1,"t1:1"),(3,"t1:3");
--#
-- source: t/insert_select.test:58
insert into t2 values (2,"t2:2"), (3,"t2:3");
--#
-- source: t/insert_select.test:63
replace into t1 select * from t2;
--#
-- source: t/insert_select.test:71
CREATE TABLE t1 ( USID INTEGER UNSIGNED, ServerID TINYINT UNSIGNED, State ENUM ('unknown', 'Access-Granted', 'Session-Active', 'Session-Closed' ) NOT NULL DEFAULT 'unknown', SessionID CHAR(32), User CHAR(32) NOT NULL DEFAULT '<UNKNOWN>', NASAddr INTEGER UNSIGNED, NASPort INTEGER UNSIGNED, NASPortType INTEGER UNSIGNED, ConnectSpeed INTEGER UNSIGNED, CarrierType CHAR(32), CallingStationID CHAR(32), CalledStationID CHAR(32), AssignedAddr INTEGER UNSIGNED, SessionTime INTEGER UNSIGNED, PacketsIn INTEGER UNSIGNED, OctetsIn INTEGER UNSIGNED, PacketsOut INTEGER UNSIGNED, OctetsOut INTEGER UNSIGNED, TerminateCause INTEGER UNSIGNED, UnauthTime TINYINT UNSIGNED, AccessRequestTime DATETIME, AcctStartTime DATETIME, AcctLastTime DATETIME, LastModification TIMESTAMP NOT NULL);
--#
-- source: t/insert_select.test:72
CREATE TABLE t2 ( USID INTEGER UNSIGNED AUTO_INCREMENT, ServerID TINYINT UNSIGNED, State ENUM ('unknown', 'Access-Granted', 'Session-Active', 'Session-Closed' ) NOT NULL DEFAULT 'unknown', SessionID CHAR(32), User TEXT NOT NULL, NASAddr INTEGER UNSIGNED, NASPort INTEGER UNSIGNED, NASPortType INTEGER UNSIGNED, ConnectSpeed INTEGER UNSIGNED, CarrierType CHAR(32), CallingStationID CHAR(32), CalledStationID CHAR(32), AssignedAddr INTEGER UNSIGNED, SessionTime INTEGER UNSIGNED, PacketsIn INTEGER UNSIGNED, OctetsIn INTEGER UNSIGNED, PacketsOut INTEGER UNSIGNED, OctetsOut INTEGER UNSIGNED, TerminateCause INTEGER UNSIGNED, UnauthTime TINYINT UNSIGNED, AccessRequestTime DATETIME, AcctStartTime DATETIME, AcctLastTime DATETIME, LastModification TIMESTAMP NOT NULL, INDEX(USID,ServerID,NASAddr,SessionID), INDEX(AssignedAddr));
--#
-- source: t/insert_select.test:73
INSERT INTO t1 VALUES (39,42,'Access-Granted','46','491721000045',2130706433,17690,NULL,NULL,'Localnet','491721000045','49172200000',754974766,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2003-07-18 00:11:21',NULL,NULL,20030718001121);
--#
-- source: t/insert_select.test:74
INSERT INTO t2 SELECT USID, ServerID, State, SessionID, User, NASAddr, NASPort, NASPortType, ConnectSpeed, CarrierType, CallingStationID, CalledStationID, AssignedAddr, SessionTime, PacketsIn, OctetsIn, PacketsOut, OctetsOut, TerminateCause, UnauthTime, AccessRequestTime, AcctStartTime, AcctLastTime, LastModification from t1 LIMIT 1;
--#
-- source: t/insert_select.test:81
create table t2 (ff1 int unique, ff2 int default 1);
--#
-- source: t/insert_select.test:82
insert into t1 values (1),(1),(2);
--#
-- source: t/insert_select.test:83
insert into t2(ff1) select f1 from t1 on duplicate key update ff2=ff2+1;
--#
-- source: t/insert_select.test:93
create table t3 (c int, d int);
--#
-- source: t/insert_select.test:95
insert into t2 values (1,2);
--#
-- source: t/insert_select.test:96
insert into t3 values (1,6),(3,7);
--#
-- source: t/insert_select.test:98
insert into t1 select a from t2 on duplicate key update a= t1.a + t2.b;
--#
-- source: t/insert_select.test:101
insert into t1 select a+1 from t2 on duplicate key update t1.a= t1.a + t2.b+1;
--#
-- source: t/insert_select.test:104
insert into t1 select t3.c from t3 on duplicate key update a= a + t3.d;
--#
-- source: t/insert_select.test:107
insert into t1 select t2.a from t2 group by t2.a on duplicate key update a= a + 10;
--#
-- source: t/insert_select.test:111
insert into t1 select t2.a from t2 on duplicate key update a= a + t2.b;
--#
-- source: t/insert_select.test:113
insert into t1 select t2.a from t2 on duplicate key update t2.a= a + t2.b;
--#
-- source: t/insert_select.test:115
insert into t1 select t2.a from t2 group by t2.a on duplicate key update a= t1.a + t2.b;
--#
-- source: t/insert_select.test:122
insert into t1(f1) select if(max(f1) is null, '2000',max(f1)+1) from t1;
--#
-- source: t/insert_select.test:131
create table t1(x int, y int);
--#
-- source: t/insert_select.test:132
create table t2(x int, z int);
--#
-- source: t/insert_select.test:133
insert into t1(x,y) select x,z from t2 on duplicate key update x=values(x);
--#
-- source: t/insert_select.test:135
insert into t1(x,y) select x,z from t2 on duplicate key update x=values(z);
--#
-- source: t/insert_select.test:137
insert into t1(x,y) select x,z from t2 on duplicate key update x=values(t2.x);
--#
-- source: t/insert_select.test:150
INSERT INTO t1 SELECT a + 2 FROM t1 LIMIT 1;
--#
-- source: t/insert_select.test:160
CREATE TABLE t1 (
    f1 int(10) unsigned NOT NULL auto_increment PRIMARY KEY,
    f2 varchar(100) NOT NULL default ''
);
--#
-- source: t/insert_select.test:164
CREATE TABLE t2 (
    f1 varchar(10) NOT NULL default '',
    f2 char(3) NOT NULL default '',
    PRIMARY KEY  (`f1`),
    KEY `k1` (`f2`, `f1`)
);
--#
-- source: t/insert_select.test:175
SELECT min(t2.f1) FROM t1, t2 where t2.f2 = 'SIR' GROUP BY t1.f1;
--#
-- source: t/insert_select.test:177
INSERT INTO t1 (f2)
  SELECT min(t2.f1) FROM t1, t2 where t2.f2 = 'SIR' GROUP BY t1.f1;
--#
-- source: t/insert_select.test:189
CREATE TABLE t1 (x int, y int);
--#
-- source: t/insert_select.test:190
CREATE TABLE t2 (z int, y int);
--#
-- source: t/insert_select.test:198
CREATE DATABASE bug21774_1;
--#
-- source: t/insert_select.test:199
CREATE DATABASE bug21774_2;
--#
-- source: t/insert_select.test:201
CREATE TABLE bug21774_1.t1(id VARCHAR(10) NOT NULL,label VARCHAR(255));
--#
-- source: t/insert_select.test:202
CREATE TABLE bug21774_2.t1(id VARCHAR(10) NOT NULL,label VARCHAR(255));
--#
-- source: t/insert_select.test:203
CREATE TABLE bug21774_1.t2(id VARCHAR(10) NOT NULL,label VARCHAR(255));
--#
-- source: t/insert_select.test:205
INSERT INTO bug21774_2.t1 SELECT t1.* FROM bug21774_1.t1;
--#
-- source: t/insert_select.test:207
use bug21774_1;
--#
-- source: t/insert_select.test:208
INSERT INTO bug21774_2.t1 SELECT t1.* FROM t1;
--#
-- source: t/insert_select.test:210
DROP DATABASE bug21774_1;
--#
-- source: t/insert_select.test:211
DROP DATABASE bug21774_2;
--#
-- source: t/insert_select.test:218
create table t1(f1 int primary key, f2 int);
--#
-- source: t/insert_select.test:221
insert into t1 values (1,1) on duplicate key update f2=1;
--#
-- source: t/insert_select.test:222
insert into t1 values (1,1) on duplicate key update f2=2;
--#
-- source: t/insert_select.test:230
CREATE TABLE t1 (f1 INT, f2 INT );
--#
-- source: t/insert_select.test:231
CREATE TABLE t2  (f1 INT PRIMARY KEY, f2 INT);
--#
-- source: t/insert_select.test:232
INSERT INTO t1 VALUES (1,1),(2,2),(10,10);
--#
-- source: t/insert_select.test:234
INSERT INTO t2 (f1, f2)
  SELECT f1, f1 FROM t2 src WHERE f1 < 2
  ON DUPLICATE KEY UPDATE f1 = 100 + src.f1;
--#
-- source: t/insert_select.test:244
CREATE TABLE t1 ( a INT KEY, b INT );
--#
-- source: t/insert_select.test:245
INSERT INTO t1 VALUES ( 0, 1 );
--#
-- source: t/insert_select.test:247
INSERT INTO t1 ( b ) SELECT MAX( b ) FROM t1 WHERE b = 2;
--#
-- source: t/insert_select.test:255
CREATE TABLE t1 (c VARCHAR(30), INDEX ix_c (c(10))) charset utf8mb4;
--#
-- source: t/insert_select.test:256
CREATE TABLE t2 (d VARCHAR(10));
--#
-- source: t/insert_select.test:257
INSERT INTO t1 (c) VALUES ('7_chars'), ('13_characters');
--#
-- source: t/insert_select.test:259
EXPLAIN
  SELECT (SELECT SUM(LENGTH(c)) FROM t1 WHERE c='13_characters') FROM t1;
--#
-- source: t/insert_select.test:262
SELECT (SELECT SUM(LENGTH(c)) FROM t1 WHERE c='13_characters') FROM t1;
--#
-- source: t/insert_select.test:264
INSERT INTO t2 (d) 
  SELECT (SELECT SUM(LENGTH(c)) FROM t1 WHERE c='13_characters') FROM t1;
--#
-- source: t/insert_select.test:267
INSERT INTO t2 (d) 
  SELECT (SELECT SUM(LENGTH(c)) FROM t1 WHERE c='7_chars') FROM t1;
--#
-- source: t/insert_select.test:270
INSERT INTO t2 (d)
  SELECT (SELECT SUM(LENGTH(c)) FROM t1 WHERE c IN (SELECT t1.c FROM t1)) 
  FROM t1;
--#
-- source: t/insert_select.test:282
CREATE TABLE t1 (
  id INT AUTO_INCREMENT PRIMARY KEY,
  prev_id INT,
  join_id INT DEFAULT 0);
--#
-- source: t/insert_select.test:287
INSERT INTO t1 (prev_id) VALUES (NULL), (1), (2);
--#
-- source: t/insert_select.test:290
CREATE TABLE t2 (join_id INT);
--#
-- source: t/insert_select.test:291
INSERT INTO t2 (join_id) VALUES (0);
--#
-- source: t/insert_select.test:293
INSERT INTO t1 (prev_id) SELECT id
  FROM t2 LEFT JOIN t1 ON t1.join_id = t2.join_id
  ORDER BY id DESC LIMIT 1;
--#
-- source: t/insert_select.test:308
CREATE TABLE t1 (
  id INT AUTO_INCREMENT PRIMARY KEY,
  a VARCHAR(100) CHARACTER SET ARMSCII8
);
--#
-- source: t/insert_select.test:312
INSERT INTO t1 (a) VALUES('abc-def');
--#
-- source: t/insert_select.test:313
INSERT INTO t1 (a) VALUES(x'616263AC646566');
--#
-- source: t/insert_select.test:314
INSERT INTO t1 (a) VALUES('\'(),-.');
--#
-- source: t/insert_select.test:315
INSERT INTO t1 (a) VALUES(x'FFA5A4ABACA9');
--#
-- source: t/insert_select.test:317
SELECT *, HEX(a) FROM t1 WHERE a = 'abc-def';
--#
-- source: t/insert_select.test:318
SELECT *, HEX(a) FROM t1 WHERE a = x'616263AC646566';
--#
-- source: t/insert_select.test:319
SELECT *, HEX(a) FROM t1 WHERE a = '\'(),-.';
--#
-- source: t/insert_select.test:320
SELECT *, HEX(a) FROM t1 WHERE a = x'FFA5A4ABACA9';
--#
-- source: t/insert_select.test:326
CREATE TABLE t1(id INTEGER PRIMARY KEY);
--#
-- source: t/insert_select.test:327
CREATE TABLE t2(id INTEGER PRIMARY KEY);
--#
-- source: t/insert_select.test:329
INSERT INTO t2 VALUES (2), (3);
--#
-- source: t/insert_select.test:330
INSERT INTO t1
  SELECT MAX(id) FROM t2 GROUP BY id ORDER BY id
    ON DUPLICATE KEY UPDATE t1.id = id + 10;
--#
-- source: t/insert_select.test:340
CREATE TABLE t(id INTEGER PRIMARY KEY, x INTEGER);
--#
-- source: t/insert_select.test:341
INSERT INTO t VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: t/insert_select.test:343
PREPARE ps FROM
  'INSERT INTO t SELECT id+1, x FROM t a ON DUPLICATE KEY UPDATE x = a.x';
--#
-- source: t/insert_select.test:349
SELECT * FROM t ORDER BY id;
--#
-- source: t/insert_select_myisam.test:13
CREATE TABLE `t1` (
  `numeropost` bigint(20) unsigned NOT NULL default '0',
  `icone` tinyint(4) unsigned NOT NULL default '0',
  `numreponse` bigint(20) unsigned NOT NULL auto_increment,
  `contenu` text NOT NULL,
  `pseudo` varchar(50) NOT NULL default '',
  `date` datetime NOT NULL default '0000-00-00 00:00:00',
  `ip` bigint(11) NOT NULL default '0',
  `signature` tinyint(1) unsigned NOT NULL default '0',
  PRIMARY KEY  (`numeropost`,`numreponse`)
  ,KEY `ip` (`ip`),
  KEY `date` (`date`),
  KEY `pseudo` (`pseudo`),
  KEY `numreponse` (`numreponse`)
) ENGINE=MyISAM;
--#
-- source: t/insert_select_myisam.test:29
CREATE TABLE `t2` (
  `numeropost` bigint(20) unsigned NOT NULL default '0',
  `icone` tinyint(4) unsigned NOT NULL default '0',
  `numreponse` bigint(20) unsigned NOT NULL auto_increment,
  `contenu` text NOT NULL,
  `pseudo` varchar(50) NOT NULL default '',
  `date` datetime NOT NULL default '0000-00-00 00:00:00',
  `ip` bigint(11) NOT NULL default '0',
  `signature` tinyint(1) unsigned NOT NULL default '0',
  PRIMARY KEY  (`numeropost`,`numreponse`),
  KEY `ip` (`ip`),
  KEY `date` (`date`),
  KEY `pseudo` (`pseudo`),
  KEY `numreponse` (`numreponse`)
) ENGINE=MyISAM;
--#
-- source: t/insert_select_myisam.test:45
INSERT INTO t2
(numeropost,icone,numreponse,contenu,pseudo,date,ip,signature) VALUES
(9,1,56,'test','joce','2001-07-25 13:50:53'
,3649052399,0);
--#
-- source: t/insert_select_myisam.test:51
INSERT INTO t1 (numeropost,icone,contenu,pseudo,date,signature,ip)
SELECT 1618,icone,contenu,pseudo,date,signature,ip FROM t2
WHERE numeropost=9 ORDER BY numreponse ASC;
--#
-- source: t/insert_select_myisam.test:55
show variables like '%bulk%';
--#
-- source: t/insert_select_myisam.test:57
INSERT INTO t1 (numeropost,icone,contenu,pseudo,date,signature,ip)
SELECT 1718,icone,contenu,pseudo,date,signature,ip FROM t2
WHERE numeropost=9 ORDER BY numreponse ASC;
--#
-- source: t/insert_select_myisam.test:67
CREATE TABLE t1(
 Month date NOT NULL,
 Type tinyint(3) unsigned NOT NULL auto_increment,
 Field int(10) unsigned NOT NULL,
 Count int(10) unsigned NOT NULL,
 UNIQUE KEY Month (Month,Type,Field)
)engine=myisam;
--#
-- source: t/insert_select_myisam.test:75
insert into t1 Values
(20030901, 1, 1, 100),
(20030901, 1, 2, 100),
(20030901, 2, 1, 100),
(20030901, 2, 2, 100),
(20030901, 3, 1, 100);
--#
-- source: t/insert_select_myisam.test:84
Select null, Field, Count From t1 Where Month=20030901 and Type=2;
--#
-- source: t/insert_select_myisam.test:86
create table t2(No int not null, Field int not null, Count int not null);
--#
-- source: t/insert_select_myisam.test:88
insert into t2 Select null, Field, Count From t1 Where Month=20030901 and Type=2;
--#
-- source: t/insert_select_myisam.test:104
INSERT INTO t1 (SEQ, NO) SELECT "1" AS SEQ, IF(MAX(NO) IS NULL, 0, MAX(NO)) + 1 AS NO FROM t1 WHERE (SEQ = 1);
--#
-- source: t/insert_select_myisam.test:105
select SQL_BUFFER_RESULT * from t1 WHERE (SEQ = 1);
--#
-- source: t/insert_select_myisam.test:115
check table t2 extended;
--#
-- source: t/insert_update.test:6
CREATE TABLE t1 (a INT, b INT, c INT, UNIQUE (A), UNIQUE(B));
--#
-- source: t/insert_update.test:7
INSERT t1 VALUES (1,2,10), (3,4,20);
--#
-- source: t/insert_update.test:8
INSERT t1 VALUES (5,6,30) ON DUPLICATE KEY UPDATE c=c+100;
--#
-- source: t/insert_update.test:10
INSERT t1 VALUES (5,7,40) ON DUPLICATE KEY UPDATE c=c+100;
--#
-- source: t/insert_update.test:12
INSERT t1 VALUES (8,4,50) ON DUPLICATE KEY UPDATE c=c+1000;
--#
-- source: t/insert_update.test:14
INSERT t1 VALUES (1,4,60) ON DUPLICATE KEY UPDATE c=c+10000;
--#
-- source: t/insert_update.test:17
INSERT t1 VALUES (1,9,70) ON DUPLICATE KEY UPDATE c=c+100000, b=4;
--#
-- source: t/insert_update.test:21
INSERT t1 VALUES (5,6,30), (7,4,40), (8,9,60) ON DUPLICATE KEY UPDATE c=c+100;
--#
-- source: t/insert_update.test:23
INSERT t1 SET a=5 ON DUPLICATE KEY UPDATE b=0;
--#
-- source: t/insert_update.test:25
INSERT t1 VALUES (2,1,11), (7,4,40) ON DUPLICATE KEY UPDATE c=c+VALUES(a);
--#
-- source: t/insert_update.test:26
SELECT *, VALUES(a) FROM t1;
--#
-- source: t/insert_update.test:29
explain SELECT *, VALUES(a) FROM t1;
--#
-- source: t/insert_update.test:30
explain select * from t1 where values(a);
--#
-- source: t/insert_update.test:37
create table t1(a int primary key, b int);
--#
-- source: t/insert_update.test:38
insert into t1 values(1,1),(2,2),(3,3),(4,4),(5,5);
--#
-- source: t/insert_update.test:42
insert into t1 values(4,14),(5,15),(6,16),(7,17),(8,18)
 on duplicate key update b=b+10;
--#
-- source: t/insert_update.test:49
replace into t1 values(5,25),(6,26),(7,27),(8,28),(9,29);
--#
-- source: t/insert_update.test:61
INSERT t1 SELECT 5,6,30 FROM DUAL ON DUPLICATE KEY UPDATE c=c+100;
--#
-- source: t/insert_update.test:63
INSERT t1 SELECT 5,7,40 FROM DUAL ON DUPLICATE KEY UPDATE c=c+100;
--#
-- source: t/insert_update.test:65
INSERT t1 SELECT 8,4,50 FROM DUAL ON DUPLICATE KEY UPDATE c=c+1000;
--#
-- source: t/insert_update.test:67
INSERT t1 SELECT 1,4,60 FROM DUAL ON DUPLICATE KEY UPDATE c=c+10000;
--#
-- source: t/insert_update.test:70
INSERT t1 SELECT 1,9,70 FROM DUAL ON DUPLICATE KEY UPDATE c=c+100000, b=4;
--#
-- source: t/insert_update.test:76
INSERT t2 VALUES (5,6,30,1), (7,4,40,1), (8,9,60,1);
--#
-- source: t/insert_update.test:77
INSERT t2 VALUES (2,1,11,2), (7,4,40,2);
--#
-- source: t/insert_update.test:78
INSERT t1 SELECT a,b,c FROM t2 WHERE d=1 ON DUPLICATE KEY UPDATE c=t1.c+100;
--#
-- source: t/insert_update.test:83
INSERT t1 SELECT a,b,c FROM t2 WHERE d=2 ON DUPLICATE KEY UPDATE c=c+VALUES(a);
--#
-- source: t/insert_update.test:84
INSERT t1 SELECT a,b,c FROM t2 WHERE d=2 ON DUPLICATE KEY UPDATE c=t1.c+VALUES(t1.a);
--#
-- source: t/insert_update.test:95
CREATE TABLE t1
(
  a   BIGINT UNSIGNED,
  b   BIGINT UNSIGNED,
  PRIMARY KEY (a)
);
--#
-- source: t/insert_update.test:102
INSERT INTO t1 VALUES (45, 1) ON DUPLICATE KEY UPDATE b =
  IF(VALUES(b) > t1.b, VALUES(b), t1.b);
--#
-- source: t/insert_update.test:105
INSERT INTO t1 VALUES (45, 2) ON DUPLICATE KEY UPDATE b =
  IF(VALUES(b) > t1.b, VALUES(b), t1.b);
--#
-- source: t/insert_update.test:117
CREATE TABLE t1 (i INT PRIMARY KEY, j INT);
--#
-- source: t/insert_update.test:119
INSERT INTO t1 SELECT 1, j;
--#
-- source: t/insert_update.test:124
CREATE TABLE t3 (a INT, c INT);
--#
-- source: t/insert_update.test:132
INSERT INTO t2 VALUES (1), (3);
--#
-- source: t/insert_update.test:134
INSERT INTO t1 SELECT 1, COUNT(*) FROM t2 ON DUPLICATE KEY UPDATE j= a;
--#
-- source: t/insert_update.test:141
SET SQL_MODE = 'TRADITIONAL';
--#
-- source: t/insert_update.test:143
CREATE TABLE t1 (a INT PRIMARY KEY, b INT NOT NULL);
--#
-- source: t/insert_update.test:146
INSERT INTO t1 (a) VALUES (1);
--#
-- source: t/insert_update.test:149
INSERT INTO t1 (a) VALUES (1) ON DUPLICATE KEY UPDATE a = b;
--#
-- source: t/insert_update.test:152
INSERT INTO t1 (a) VALUES (1) ON DUPLICATE KEY UPDATE b = b;
--#
-- source: t/insert_update.test:162
CREATE TABLE t1 (f1 INT AUTO_INCREMENT PRIMARY KEY,
                 f2 VARCHAR(5) NOT NULL UNIQUE);
--#
-- source: t/insert_update.test:164
INSERT t1 (f2) VALUES ('test') ON DUPLICATE KEY UPDATE f1 = LAST_INSERT_ID(f1);
--#
-- source: t/insert_update.test:174
SET SQL_MODE='NO_AUTO_VALUE_ON_ZERO';
--#
-- source: t/insert_update.test:175
CREATE TABLE `t1` (
  `id` int(11) PRIMARY KEY auto_increment,
  `f1` varchar(10) NOT NULL UNIQUE,
  tim1 timestamp default '2003-01-01 00:00:00' on update current_timestamp
);
--#
-- source: t/insert_update.test:180
INSERT INTO t1 (f1) VALUES ("test1");
--#
-- source: t/insert_update.test:181
SELECT id, f1 FROM t1;
--#
-- source: t/insert_update.test:182
REPLACE INTO t1 VALUES (0,"test1",null);
--#
-- source: t/insert_update.test:192
CREATE TABLE t1 (
  id INT AUTO_INCREMENT PRIMARY KEY,
  c1 CHAR(1) UNIQUE KEY,
  cnt INT DEFAULT 1
);
--#
-- source: t/insert_update.test:197
INSERT INTO t1 (c1) VALUES ('A'), ('B'), ('C');
--#
-- source: t/insert_update.test:199
INSERT  INTO t1 (c1) VALUES ('A'), ('X'), ('Y'), ('Z')
  ON DUPLICATE KEY UPDATE cnt=cnt+1;
--#
-- source: t/insert_update.test:208
CREATE TABLE t1 (
  id INT AUTO_INCREMENT PRIMARY KEY,
  c1 INT NOT NULL,
  cnt INT DEFAULT 1
);
--#
-- source: t/insert_update.test:213
INSERT INTO t1 (id,c1) VALUES (1,10);
--#
-- source: t/insert_update.test:215
CREATE TABLE t2 (id INT, c1 INT);
--#
-- source: t/insert_update.test:216
INSERT INTO t2 VALUES (1,NULL), (2,2);
--#
-- source: t/insert_update.test:218
INSERT INTO t1 (id,c1) SELECT 1,NULL
  ON DUPLICATE KEY UPDATE c1=NULL;
--#
-- source: t/insert_update.test:221
INSERT IGNORE INTO t1 (id,c1) SELECT 1,NULL
  ON DUPLICATE KEY UPDATE c1=NULL, cnt=cnt+1;
--#
-- source: t/insert_update.test:224
INSERT IGNORE INTO t1 (id,c1) SELECT * FROM t2
  ON DUPLICATE KEY UPDATE c1=NULL, cnt=cnt+1;
--#
-- source: t/insert_update.test:235
create table t1(f1 int primary key,
 f2 timestamp NOT NULL default CURRENT_TIMESTAMP on update CURRENT_TIMESTAMP);
--#
-- source: t/insert_update.test:237
insert into t1(f1) values(1);
--#
-- source: t/insert_update.test:239
select @stamp1:=f2 from t1;
--#
-- source: t/insert_update.test:241
insert into t1(f1) values(1) on duplicate key update f1=1;
--#
-- source: t/insert_update.test:243
select @stamp2:=f2 from t1;
--#
-- source: t/insert_update.test:244
select if( @stamp1 = @stamp2, "correct", "wrong");
--#
-- source: t/insert_update.test:248
CREATE TABLE t1(
  a CHAR(20) CHARACTER SET ascii,
  b VARCHAR(20) CHARACTER SET ascii,
  c TEXT(20) CHARACTER SET ascii
);
--#
-- source: t/insert_update.test:253
CREATE TABLE t2(
  a CHAR(20) CHARACTER SET ascii COLLATE ascii_general_ci,
  b VARCHAR(20) CHARACTER SET ascii COLLATE ascii_general_ci,
  c TEXT(20) CHARACTER SET ascii COLLATE ascii_general_ci
);
--#
-- source: t/insert_update.test:258
CREATE TABLE t3(
  a CHAR(20) CHARACTER SET ascii COLLATE ascii_bin,
  b VARCHAR(20) CHARACTER SET ascii COLLATE ascii_bin,
  c TEXT(20) CHARACTER SET ascii COLLATE ascii_bin
);
--#
-- source: t/insert_update.test:264
SET SQL_MODE="STRICT_TRANS_TABLES";
--#
-- source: t/insert_update.test:266
INSERT INTO t1 values(x'8142', x'8142', x'8142');
--#
-- source: t/insert_update.test:267
INSERT INTO t1 values(x'6162', x'6162', x'6162');
--#
-- source: t/insert_update.test:269
UPDATE t1 SET a=x'8243' where a=x'6162';
--#
-- source: t/insert_update.test:271
INSERT INTO t2 values(x'8142', x'8142', x'8142');
--#
-- source: t/insert_update.test:272
INSERT INTO t2 values(x'6162', x'6162', x'6162');
--#
-- source: t/insert_update.test:274
UPDATE t2 SET a=x'8243' where a=x'6162';
--#
-- source: t/insert_update.test:276
INSERT INTO t3 values(x'8142', x'8142', x'8142');
--#
-- source: t/insert_update.test:277
INSERT INTO t3 values(x'6162', x'6162', x'6162');
--#
-- source: t/insert_update.test:279
UPDATE t3 SET a=x'8243' where a=x'6162';
--#
-- source: t/insert_update.test:280
SET SQL_MODE="";
--#
-- source: t/insert_update.test:299
CREATE VIEW v3 AS SELECT * FROM t3;
--#
-- source: t/insert_update.test:303
INSERT INTO v1 values(x'8142', x'8142', x'8142');
--#
-- source: t/insert_update.test:304
INSERT INTO v1 values(x'6162', x'6162', x'6162');
--#
-- source: t/insert_update.test:308
UPDATE v1 SET a=x'8243' where a=x'6162';
--#
-- source: t/insert_update.test:310
INSERT INTO v2 values(x'8142', x'8142', x'8142');
--#
-- source: t/insert_update.test:311
INSERT INTO v2 values(x'6162', x'6162', x'6162');
--#
-- source: t/insert_update.test:315
UPDATE v2 SET a=x'8243' where a=x'6162';
--#
-- source: t/insert_update.test:317
INSERT INTO v3 values(x'8142', x'8142', x'8142');
--#
-- source: t/insert_update.test:318
INSERT INTO v3 values(x'6162', x'6162', x'6162');
--#
-- source: t/insert_update.test:322
UPDATE v3 SET a=x'8243' where a=x'6162';
--#
-- source: t/insert_update.test:348
CREATE TABLE t_latin1(
  a CHAR(20) CHARACTER SET latin1,
  b VARCHAR(20) CHARACTER SET latin1,
  c TEXT(20) CHARACTER SET latin1
);
--#
-- source: t/insert_update.test:353
CREATE TABLE t_gb2312(
  a CHAR(20) CHARACTER SET gb2312,
  b VARCHAR(20) CHARACTER SET gb2312,
  c TEXT(20) CHARACTER SET gb2312
);
--#
-- source: t/insert_update.test:358
CREATE TABLE t_utf8(
  a CHAR(20) CHARACTER SET utf8mb3,
  b VARCHAR(20) CHARACTER SET utf8mb3,
  c TEXT(20) CHARACTER SET utf8mb3
);
--#
-- source: t/insert_update.test:364
INSERT INTO t_latin1 values(x'f242', x'f242', x'f242');
--#
-- source: t/insert_update.test:365
UPDATE t_latin1 SET a=x'f343' where a=x'f242';
--#
-- source: t/insert_update.test:366
INSERT INTO t_gb2312 values(x'e5ac', x'e5ac', x'e5ac');
--#
-- source: t/insert_update.test:367
UPDATE t_gb2312 SET a=x'e6af' where a=x'e5ac';
--#
-- source: t/insert_update.test:369
INSERT INTO t_utf8 values(x'e4b8ad', x'e4b8ad', x'e4b8ad');
--#
-- source: t/insert_update.test:371
INSERT INTO t_utf8 values(x'f4b8ad', x'f4b8ad', x'f4b8ad');
--#
-- source: t/insert_update.test:373
UPDATE t_utf8 SET a=x'e69687' where a=x'e4b8ad';
--#
-- source: t/insert_update.test:375
UPDATE t_utf8 SET a=x'f69687' where a=x'e69687';
--#
-- source: t/insert_update.test:392
CREATE VIEW v_latin1 AS SELECT * FROM t_latin1;
--#
-- source: t/insert_update.test:393
CREATE VIEW v_gb2312 AS SELECT * FROM t_gb2312;
--#
-- source: t/insert_update.test:394
CREATE VIEW v_utf8 AS SELECT * FROM t_utf8;
--#
-- source: t/insert_update.test:397
INSERT INTO v_latin1 values(x'f242', x'f242', x'f242');
--#
-- source: t/insert_update.test:398
UPDATE v_latin1 SET a=x'f343' where a=x'f242';
--#
-- source: t/insert_update.test:399
INSERT INTO v_gb2312 values(x'e5ac', x'e5ac', x'e5ac');
--#
-- source: t/insert_update.test:400
UPDATE v_gb2312 SET a=x'e6af' where a=x'e5ac';
--#
-- source: t/insert_update.test:402
INSERT INTO v_utf8 values(x'e4b8ad', x'e4b8ad', x'e4b8ad');
--#
-- source: t/insert_update.test:404
INSERT INTO v_utf8 values(x'f4b8ad', x'f4b8ad', x'f4b8ad');
--#
-- source: t/insert_update.test:406
UPDATE v_utf8 SET a=x'e69687' where a=x'e4b8ad';
--#
-- source: t/insert_update.test:410
UPDATE v_utf8 SET a=x'f69687' where a=x'e69687';
--#
-- source: t/insert_update.test:429
DROP VIEW v_latin1;
--#
-- source: t/insert_update.test:430
DROP VIEW v_gb2312;
--#
-- source: t/insert_update.test:431
DROP VIEW v_utf8;
--#
-- source: t/insert_update.test:433
DROP TABLE t_latin1;
--#
-- source: t/insert_update.test:434
DROP TABLE t_gb2312;
--#
-- source: t/insert_update.test:435
DROP TABLE t_utf8;
--#
-- source: t/insert_update.test:441
CREATE TABLE t0 (k INTEGER PRIMARY KEY);
--#
-- source: t/insert_update.test:446
INSERT INTO t0 SELECT a FROM t1 UNION SELECT a FROM t2;
--#
-- source: t/insert_update.test:449
INSERT INTO t0
SELECT a FROM t1
ON DUPLICATE KEY UPDATE k= a + t1.a + 10;
--#
-- source: t/insert_update.test:453
SELECT * FROM t0;
--#
-- source: t/insert_update.test:455
DELETE FROM t0;
--#
-- source: t/insert_update.test:486
INSERT INTO t0
SELECT DISTINCT a FROM t1
ON DUPLICATE KEY UPDATE k= a + 10;
--#
-- source: t/insert_update.test:497
INSERT INTO t0
SELECT a FROM (SELECT DISTINCT a FROM t1) AS dt
ON DUPLICATE KEY UPDATE k= a + 10;
--#
-- source: t/insert_update.test:509
INSERT INTO t0
SELECT a FROM t1 GROUP BY a
ON DUPLICATE KEY UPDATE k= a + 10;
--#
-- source: t/insert_update.test:516
INSERT INTO t0
SELECT SUM(a) FROM t1
ON DUPLICATE KEY UPDATE k= a + 10;
--#
-- source: t/insert_update.test:522
INSERT INTO t0
SELECT a FROM (SELECT a FROM t1 GROUP BY a) AS dt
ON DUPLICATE KEY UPDATE k= a + 10;
--#
-- source: t/insert_update.test:534
INSERT INTO t0
SELECT a FROM t1 UNION SELECT a FROM t2
ON DUPLICATE KEY UPDATE k= a + 10;
--#
-- source: t/insert_update.test:540
INSERT INTO t0
SELECT a
FROM (SELECT a, COUNT(*) AS c FROM t1 GROUP BY a
      UNION
      SELECT a, COUNT(*) AS c FROM t2 GROUP BY a) AS dt
ON DUPLICATE KEY UPDATE k= dt.a + dt.c + 10;
--#
-- source: t/insert_update.test:556
CREATE TABLE t1 (
  a INTEGER NOT NULL
);
--#
-- source: t/insert_update.test:561
CREATE TABLE t2 (
  d INTEGER
);
--#
-- source: t/insert_update.test:566
INSERT INTO t1(a) VALUES (1)
ON DUPLICATE KEY UPDATE a= (SELECT d FROM t2 GROUP BY 1);
--#
-- source: t/insert_update.test:572
INSERT INTO t1(a) SELECT 1
ON DUPLICATE KEY UPDATE a= (SELECT d FROM t2 GROUP BY 1);
--#
-- source: t/insert_update.test:578
INSERT INTO t1(a) SELECT 1 UNION SELECT 2
ON DUPLICATE KEY UPDATE a= (SELECT d FROM t2 GROUP BY 1);
--#
-- source: t/insert_update.test:591
INSERT INTO t1(a) VALUES (1)
ON DUPLICATE KEY UPDATE a= (SELECT b FROM (SELECT b FROM t2) AS w);
--#
-- source: t/insert_update.test:598
CREATE TABLE t1(a INTEGER, b INTEGER, PRIMARY KEY(a,b));
--#
-- source: t/insert_update.test:599
CREATE TABLE t2(c2 INTEGER NOT NULL PRIMARY KEY);
--#
-- source: t/insert_update.test:600
CREATE TABLE t3(c3 INTEGER NOT NULL PRIMARY KEY);
--#
-- source: t/insert_update.test:606
INSERT INTO t1 VALUES (1,1)
ON DUPLICATE KEY UPDATE a= (SELECT c2
                            FROM t2 JOIN t3 ON c3 = c2
                            WHERE c2 = 1);
--#
-- source: t/insert_update.test:613
INSERT INTO t1
SELECT 1, 1 FROM t2
ON DUPLICATE KEY UPDATE a= t2.c2 + 100, b= t2.c2 + 100;
--#
-- source: t/insert_update.test:625
CREATE TABLE t1 (pk VARCHAR(10) PRIMARY KEY, col VARCHAR(10));
--#
-- source: t/insert_update.test:626
INSERT INTO t1 VALUES (1 , "Carmen" ),(2 , "Martin" );
--#
-- source: t/insert_update.test:627
INSERT INTO t1 SELECT * FROM t1 AS source
  ON DUPLICATE KEY UPDATE t1.col = source.col;
--#
-- source: t/insert_update.test:629
SELECT * FROM t1 ;
--#
-- source: t/insert_update.test:634
CREATE TABLE t0(a INT PRIMARY KEY, b INT);
--#
-- source: t/insert_update.test:635
CREATE TABLE t1(x INT PRIMARY KEY, y INT);
--#
-- source: t/insert_update.test:651
INSERT INTO t0 VALUES (1, 5), (2, 7) AS n
ON DUPLICATE KEY UPDATE b= t0.b + n.b;
--#
-- source: t/insert_update.test:659
INSERT INTO t0 VALUES (1, 5), (2, 7) AS t0
ON DUPLICATE KEY UPDATE b= t0.a;
--#
-- source: t/insert_update.test:676
INSERT INTO t1 VALUES (1, 50), (2, 100);
--#
-- source: t/insert_update.test:678
INSERT INTO t0 VALUES (1, 10), (2, 20) AS n
ON DUPLICATE KEY UPDATE b= (SELECT y FROM t1 WHERE x = n.a);
--#
-- source: t/insert_update.test:692
CREATE TABLE n(a INT, b INT);
--#
-- source: t/insert_update.test:701
INSERT INTO n VALUES (1, 50);
--#
-- source: t/insert_update.test:710
CREATE TABLE t2(a INT, b INT PRIMARY KEY, c INT);
--#
-- source: t/insert_update.test:711
INSERT INTO t2 VALUES (1, 10, 100);
--#
-- source: t/insert_update.test:722
INSERT INTO t0 VALUES (1, 10);
--#
-- source: t/insert_update.test:724
INSERT INTO t0 SET a=1, b=20 AS n
ON DUPLICATE KEY UPDATE b= n.b;
--#
-- source: t/insert_update.test:732
CREATE TABLE t1(a BIGINT UNSIGNED PRIMARY KEY, b BIGINT UNSIGNED);
--#
-- source: t/insert_update.test:734
INSERT INTO t1 VALUES (45, 1) AS n
ON DUPLICATE KEY UPDATE b= IF(n.b > t1.b, n.b, t1.b);
--#
-- source: t/insert_update.test:739
INSERT INTO t1 VALUES (45, 2) AS n
ON DUPLICATE KEY UPDATE b= IF(n.b > t1.b, n.b, t1.b);
--#
-- source: t/insert_update.test:753
CREATE TABLE t1(a INT PRIMARY KEY DEFAULT 3, b INT);
--#
-- source: t/insert_update.test:754
CREATE VIEW v AS SELECT b FROM t1;
--#
-- source: t/insert_update.test:756
INSERT INTO t1 VALUES(3, 2);
--#
-- source: t/insert_update.test:758
INSERT INTO v VALUES(3) AS n
ON DUPLICATE KEY UPDATE b= n.b;
--#
-- source: t/insert_update.test:770
INSERT INTO t1 VALUES(1, 10) as n;
--#
-- source: t/insert_update.test:777
INSERT INTO t1 VALUES(n.a, 10) as n
ON DUPLICATE KEY UPDATE b= n.b;
--#
-- source: t/insert_update.test:783
DROP TABLE n;
--#
-- source: t/insert_update.test:784
CREATE TABLE n(x INT, y INT);
--#
-- source: t/insert_update.test:791
INSERT INTO t0 VALUES(1, 10);
--#
-- source: t/insert_update.test:792
INSERT INTO n VALUES(1, 11);
--#
-- source: t/insert_update.test:805
INSERT INTO t0 VALUES(2, 20);
--#
-- source: t/insert_update.test:807
INSERT INTO t0 VALUES(2, 29) as n
ON DUPLICATE KEY UPDATE b= t0.b+1;
--#
-- source: t/insert_update.test:823
CREATE TABLE insert_2_keys (a INT UNIQUE KEY, b INT UNIQUE KEY);
--#
-- source: t/insert_update.test:824
INSERT INTO insert_2_keys values (1, 1);
--#
-- source: t/insert_update.test:826
INSERT INTO insert_2_keys VALUES (1, 2)
ON DUPLICATE KEY UPDATE a= VALUES(a) + 10, b= VALUES(b) + 10;
--#
-- source: t/insert_update.test:829
SELECT * FROM insert_2_keys;
--#
-- source: t/insert_update.test:831
DROP TABLE insert_2_keys;
--#
-- source: t/insert_update.test:837
INSERT INTO insert_2_keys VALUES (1, 2) AS n
ON DUPLICATE KEY UPDATE a= n.a + 10, b= n.b + 10;
--#
-- source: t/insert_update.test:846
CREATE TABLE t(id INT PRIMARY KEY, j JSON);
--#
-- source: t/insert_update.test:847
INSERT INTO t VALUES (1, '[1]')
ON DUPLICATE KEY UPDATE j = JSON_OBJECT("a", VALUES(j));
--#
-- source: t/insert_update.test:850
INSERT INTO t VALUES (1, '[1,2]')
ON DUPLICATE KEY UPDATE j = JSON_OBJECT("ab", VALUES(j));
--#
-- source: t/insert_update.test:853
INSERT INTO t VALUES (1, '[1,2,3]')
ON DUPLICATE KEY UPDATE j = JSON_OBJECT("abc", VALUES(j));
--#
-- source: t/insert_update.test:860
INSERT INTO t VALUES (1, '[1]') AS n
ON DUPLICATE KEY UPDATE j = JSON_OBJECT("a", n.j);
--#
-- source: t/insert_update.test:863
INSERT INTO t VALUES (1, '[1,2]') AS n
ON DUPLICATE KEY UPDATE j = JSON_OBJECT("ab", n.j);
--#
-- source: t/insert_update.test:866
INSERT INTO t VALUES (1, '[1,2,3]') AS n
ON DUPLICATE KEY UPDATE j = JSON_OBJECT("abc", n.j);
--#
-- source: t/insert_update.test:878
INSERT INTO t2(a, b) VALUES (1, 0);
--#
-- source: t/insert_update.test:879
INSERT INTO t2(a, b) VALUES (1, 0)
ON DUPLICATE KEY UPDATE b= (SELECT VALUES(a) + 2 FROM t1);
--#
-- source: t/insert_update.test:894
INSERT INTO t2(a, b) VALUES (1, 0) AS n
ON DUPLICATE KEY UPDATE b= (SELECT n.a + 2 FROM t1);
--#
-- source: t/insert_update.test:906
INSERT INTO t1 VALUES (1, 2);
--#
-- source: t/insert_update.test:907
INSERT INTO t1 VALUES (1, 3)
ON DUPLICATE KEY UPDATE b= GREATEST(b, VALUES(b));
--#
-- source: t/insert_update.test:918
INSERT INTO t1 VALUES (1, 3) AS n
ON DUPLICATE KEY UPDATE b= GREATEST(t1.b, n.b);
--#
-- source: t/insert_update.test:927
CREATE TABLE t1 (a INT, b BLOB, UNIQUE KEY(a));
--#
-- source: t/insert_update.test:929
INSERT INTO t1 SET b='11', a=0
ON DUPLICATE KEY UPDATE b= VALUES(a), a= values(b);
--#
-- source: t/insert_update.test:942
INSERT INTO t1 SET b='11', a=0 AS n
ON DUPLICATE KEY UPDATE b= n.a, a= n.b;
--#
-- source: t/insert_update.test:954
CREATE TABLE t1(id INT NOT NULL, text1 TEXT, text2 TEXT, PRIMARY KEY (id));
--#
-- source: t/insert_update.test:955
INSERT INTO t1 VALUES (0, "x",  "x"), (1, "y",  "y");
--#
-- source: t/insert_update.test:957
INSERT INTO t1 (id, text1, text2) VALUES (0, "x", "y")
ON DUPLICATE KEY UPDATE text1 = VALUES(text1), text2 = VALUES(text2);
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
-- source: t/internal_tmp_disk_storage_engine.test:30
set @old_big_tables= @@big_tables;
--#
-- source: t/internal_tmp_disk_storage_engine.test:31
set big_tables= on;
--#
-- source: t/internal_tmp_disk_storage_engine.test:32
set @old_optimizer_switch= @@optimizer_switch;
--#
-- source: t/internal_tmp_disk_storage_engine.test:38
explain format=tree select SQL_BUFFER_RESULT * from t1;
--#
-- source: t/internal_tmp_disk_storage_engine.test:39
select SQL_BUFFER_RESULT * from t1 order by 1, 2;
--#
-- source: t/internal_tmp_disk_storage_engine.test:44
explain format=tree select * from t1 left join t2 on t1.b = t2.b order by t1.a;
--#
-- source: t/internal_tmp_disk_storage_engine.test:45
select * from t1 left join t2 on t1.b = t2.b order by t1.a;
--#
-- source: t/internal_tmp_disk_storage_engine.test:47
drop function if exists func1;
--#
-- source: t/invalid_collation.test:13
SHOW VARIABLES LIKE 'character_sets_dir%';
--#
-- source: t/invalid_collation.test:21
CREATE TABLE t1 (i INTEGER, a VARCHAR(10) COLLATE utf8mb3_phone_ci) COLLATE utf8mb3_phone_ci;
--#
-- source: t/invalid_collation.test:22
CREATE TABLE t2 (i INTEGER, a VARCHAR(10) COLLATE utf8mb3_phone_ci) COLLATE utf8mb3_phone_ci;
--#
-- source: t/invalid_collation.test:48
RENAME TABLE t1 TO t1_new;
--#
-- source: t/invalid_collation.test:49
RENAME TABLE t1_new TO t1;
--#
-- source: t/invalid_collation.test:87
CREATE TABLE t1 (a CHAR(1)) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
--#
-- source: t/invalid_collation.test:88
CREATE TABLE t2 (a CHAR(1)) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
--#
-- source: t/invalid_collation.test:89
CREATE FUNCTION f1 (a CHAR(1)) RETURNS CHAR(1) CHARSET utf8mb4 RETURN a;
--#
-- source: t/invalid_collation.test:90
CREATE VIEW v1 AS SELECT f1(a) AS a FROM t1;
--#
-- source: t/invalid_collation.test:91
CREATE VIEW v2 AS SELECT 1 FROM v1 JOIN t2 WHERE v1.a = t2.a;
--#
-- source: t/invalid_collation.test:95
SET @@session.default_collation_for_utf8mb4 = utf8mb4_general_ci;
--#
-- source: t/invalid_comment.test:91
CREATE VIEW v1 AS SELECT 0;
--#
-- source: t/invalid_comment.test:103
CREATE FUNCTION sf1() RETURNS INT DETERMINISTIC RETURN 0;
--#
-- source: t/invalid_comment.test:109
CREATE EVENT evt1 ON SCHEDULE AT CURRENT_TIMESTAMP + INTERVAL 1 HOUR DO SELECT 0;
--#
-- source: t/invalid_comment.test:112
DROP EVENT evt1;
--#
-- source: t/invalid_comment.test:126
CREATE FUNCTION f1() RETURNS INT DETERMINISTIC RETURN   0;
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
-- source: t/invisible_columns.test:15
SET SESSION DEFAULT_STORAGE_ENGINE= InnoDB;
--#
-- source: t/invisible_columns.test:20
CREATE TABLE t1(f1 INT INVISIBLE, f2 INT);
--#
-- source: t/invisible_columns.test:24
SHOW COLUMNS FROM t2;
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
-- source: t/invisible_columns.test:103
ALTER TABLE t2 DROP CONSTRAINT t2_ibfk_1;
--#
-- source: t/invisible_columns.test:112
ALTER TABLE t1 ALTER COLUMN f1 SET INVISIBLE, ALGORITHM = INPLACE;
--#
-- source: t/invisible_columns.test:114
ALTER TABLE t1 CHANGE f1 f1 INT VISIBLE, ALGORITHM = INPLACE;
--#
-- source: t/invisible_columns.test:116
ALTER TABLE t1 MODIFY f1 INT INVISIBLE, ALGORITHM = INPLACE;
--#
-- source: t/invisible_columns.test:125
ALTER TABLE t1 ALTER COLUMN f1 SET INVISIBLE, ALGORITHM = INSTANT;
--#
-- source: t/invisible_columns.test:127
ALTER TABLE t1 CHANGE f1 f1 INT VISIBLE, ALGORITHM = INSTANT;
--#
-- source: t/invisible_columns.test:129
ALTER TABLE t1 MODIFY f1 INT INVISIBLE, ALGORITHM = INSTANT;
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
-- source: t/invisible_columns.test:185
SET SESSION DEFAULT_STORAGE_ENGINE= DEFAULT;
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
-- source: t/invisible_indexes.test:44
ALTER TABLE t1 ALTER INDEX a VISIBLE;
--#
-- source: t/invisible_indexes.test:48
ALTER TABLE t1 ALTER INDEX b INVISIBLE;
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
-- source: t/invisible_indexes.test:67
ALTER TABLE t1c ALTER INDEX t1p_a INVISIBLE;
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
-- source: t/invisible_indexes.test:91
SET @@optimizer_switch='use_invisible_indexes=on';
--#
-- source: t/invisible_indexes.test:104
SET @@optimizer_switch='use_invisible_indexes=off';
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
-- source: t/invisible_indexes.test:127
SET optimizer_switch="use_invisible_indexes=on";
--#
-- source: t/invisible_indexes.test:128
EXPLAIN SELECT * FROM t1 FORCE INDEX (b) WHERE b = 3;
--#
-- source: t/invisible_indexes.test:129
SET optimizer_switch="use_invisible_indexes=default";
--#
-- source: t/invisible_indexes_hypergraph.test:46
EXPLAIN FORMAT=tree SELECT a FROM t1;
--#
-- source: t/invisible_indexes_hypergraph.test:48
EXPLAIN FORMAT=tree SELECT b FROM t1;
--#
-- source: t/invisible_indexes_hypergraph.test:50
EXPLAIN FORMAT=tree SELECT * FROM t1 WHERE a < '04';
--#
-- source: t/invisible_indexes_hypergraph.test:102
EXPLAIN FORMAT=tree SELECT a FROM t1 WHERE a < 7;
--#
-- source: t/invisible_indexes_hypergraph.test:146
EXPLAIN FORMAT=tree SELECT * FROM t1 FORCE INDEX (b) WHERE b = 3;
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
-- source: t/join.test:405
create algorithm=merge view v1a as
select * from t1 natural join t2;
--#
-- source: t/join.test:408
create algorithm=merge view v1b(a,b,c) as
select * from t1 natural join t2;
--#
-- source: t/join.test:411
create algorithm=merge view v1c as
select b as a, c as b, a as c from t1 natural join t2;
--#
-- source: t/join.test:415
create algorithm=merge view v1d(b, a, c) as
select a as c, c as b, b as a from t1 natural join t2;
--#
-- source: t/join.test:419
create algorithm=merge view v2a as
select t1.c, t1.b, t2.a from t1 join (t2 join t4 on b + 1 = y) on t1.c = t4.c;
--#
-- source: t/join.test:421
create algorithm=merge view v2b as
select t1.c as b, t1.b as a, t2.a as c
from t1 join (t2 join t4 on b + 1 = y) on t1.c = t4.c;
--#
-- source: t/join.test:426
create algorithm=merge view v3a as
select * from t1 natural join t2 natural join t3;
--#
-- source: t/join.test:428
create algorithm=merge view v3b as
select * from t1 natural join (t2 natural join t3);
--#
-- source: t/join.test:432
create algorithm=merge view v4 as
select * from v2a natural join v3a;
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
-- source: t/join.test:613
ANALYZE TABLE mysql.user;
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
-- source: t/join.test:676
prepare stmt1 from "select * from ((t3 natural join (t1 natural join t2))
natural join t4) natural join t5";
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
-- source: t/join.test:697
DESCRIBE tv1;
--#
-- source: t/join.test:698
CREATE TABLE tv2 SELECT Description AS Name FROM v1 JOIN t2
 ON v1.Test_ID = t2.Test_ID;
--#
-- source: t/join.test:700
DESCRIBE tv2;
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
-- source: t/join.test:757
show status like '%cost%';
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
