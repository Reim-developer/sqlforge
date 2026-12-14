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
-- source: t/olap.test:925
SELECT DISTINCT i, j, i+j, AVG(k) from t1 GROUP BY i,j WITH ROLLUP
HAVING i+j is NOT NULL ORDER BY i+j;
--#
-- source: t/olap.test:928
SELECT DISTINCT i, i+j, GROUPING(i+j), AVG(k) from t1 GROUP BY i,i+j WITH ROLLUP
HAVING i is NOT NULL ORDER BY i+j;
--#
-- source: t/olap.test:931
SELECT DISTINCT i, GROUPING(i+j), AVG(k) from t1 GROUP BY i,i+j WITH ROLLUP
HAVING AVG(k) > 10 ORDER BY i;
--#
-- source: t/olap.test:934
SELECT DISTINCT i, GROUPING(i+j), AVG(k) from t1 GROUP BY i,i+j WITH ROLLUP
HAVING AVG(k) + 20 < 35 ORDER BY i;
--#
-- source: t/olap.test:942
SELECT i, j, AVG(k) FROM t1 GROUP BY i,j WITH ROLLUP
ORDER BY GROUPING(i),i,GROUPING(j),j;
--#
-- source: t/olap.test:946
SELECT i, j, AVG(k) FROM t1 GROUP BY i,j WITH ROLLUP
ORDER BY GROUPING(i),i,GROUPING(j),j LIMIT 5;
--#
-- source: t/olap.test:950
SELECT i, j, SUM(k) FROM t1 GROUP BY i,j WITH ROLLUP
HAVING i > 10 and j < 1000 ORDER BY GROUPING(i),i,GROUPING(j),j;
--#
-- source: t/olap.test:954
SELECT CONCAT(i,':',j) as ij, CONCAT(j,':',i) as ji FROM t1
GROUP BY ij, ji WITH ROLLUP ORDER BY GROUPING(ij),ij,GROUPING(ji),ji;
--#
-- source: t/olap.test:958
SELECT i, 'sum' FROM (SELECT i, SUM(j) AS 'sum' FROM t1 GROUP BY i
                      WITH ROLLUP ORDER BY GROUPING(i),i) AS tmp WHERE i is NULL;
--#
-- source: t/olap.test:963
SELECT i FROM t1 WHERE EXISTS (SELECT i, j, SUM(k) FROM t1 AS t2
                               WHERE t1.i=t2.i GROUP BY i,j WITH ROLLUP
                               HAVING SUM(k) > 40 ORDER BY GROUPING(i),i,
                               GROUPING(j),j);
--#
-- source: t/olap.test:969
SELECT a, SUM(a), SUM(a)+1, CONCAT(SUM(a),'x'), SUM(a)+SUM(a), SUM(a)
  FROM (SELECT 1 a, 2 b UNION SELECT 2,3 UNION SELECT 5,6 ) d
      GROUP BY a WITH ROLLUP ORDER BY GROUPING(a),a;
--#
-- source: t/olap.test:974
SELECT i, j, i AS k, COUNT(*) AS count FROM t1 GROUP BY i, j, k WITH ROLLUP
ORDER BY GROUPING(i),i, GROUPING(j),j, GROUPING(k),k;
--#
-- source: t/olap.test:978
SELECT * FROM (SELECT i, j, SUM(k) FROM t1 GROUP BY i, j WITH ROLLUP
               ORDER BY GROUPING(i),i, GROUPING(j),j) as tmp;
--#
-- source: t/olap.test:982
SELECT i, j, i+j, AVG(j) over () from t1 GROUP BY i,j WITH ROLLUP
HAVING i+j is NULL ORDER BY GROUPING(i);
--#
-- source: t/olap.test:984
SELECT i, j, i+j, FIRST_VALUE(i) over () from t1 GROUP BY i,j WITH ROLLUP
HAVING i+j is NULL ORDER BY GROUPING(i);
--#
-- source: t/olap.test:986
SELECT i, j, i+j, FIRST_VALUE(i) over () from t1 GROUP BY i,j WITH ROLLUP
HAVING GROUPING(i) = 1 ORDER BY GROUPING(i);
--#
-- source: t/olap.test:988
SELECT i, j, i+j, FIRST_VALUE(i) over () from t1 GROUP BY i,j WITH ROLLUP
HAVING 1 + 2 - GROUPING(i) = 2 ORDER BY GROUPING(i);
--#
-- source: t/olap.test:990
SELECT i, j, i+j, AVG(j), AVG(j) over () from t1 GROUP BY i,j WITH ROLLUP
HAVING GROUPING(j)+AVG(j) > 11 ORDER BY GROUPING(i);
--#
-- source: t/olap.test:994
SELECT i,j, SUM(k), GROUPING(i), GROUPING(j) FROM t1 GROUP BY i,j
WITH ROLLUP HAVING GROUPING(i) = 1 OR GROUPING (j) = 1
ORDER BY GROUPING(i),i,GROUPING(j),j;
--#
-- source: t/olap.test:1000
SELECT DISTINCT GROUPING(i), GROUPING(j) FROM t1 GROUP BY i,j WITH ROLLUP;
--#
-- source: t/olap.test:1001
SELECT DISTINCT GROUPING(i), GROUPING(j) FROM t1 GROUP BY i,j WITH ROLLUP
ORDER BY GROUPING(i), GROUPING(j);
--#
-- source: t/olap.test:1004
SELECT DISTINCT j, GROUPING(j) FROM t1 GROUP BY i,j WITH ROLLUP;
--#
-- source: t/olap.test:1008
SELECT i, j, AVG(k) FROM t1 GROUP BY i,j+GROUPING(i) WITH ROLLUP;
--#
-- source: t/olap.test:1016
CREATE TABLE t1 (
  f1 INTEGER,
  pk INTEGER NOT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/olap.test:1022
INSERT INTO t1 VALUES(7,3);
--#
-- source: t/olap.test:1026
SELECT  alias1.f1 AS field1, alias1.f1 AS field2, (alias1.f1 +1) AS field3 FROM
  ( t1 AS alias1, t1 as alias2 ) WHERE alias1.pk = 3
  GROUP BY field1, field2, field3 WITH ROLLUP  ORDER BY field2;
--#
-- source: t/olap.test:1030
SELECT f1 FROM t1 WHERE pk = 3 GROUP BY f1 WITH ROLLUP ORDER BY f1;
--#
-- source: t/olap.test:1033
CREATE TABLE t1(
  pk INTEGER NOT NULL AUTO_INCREMENT,
  col_time time DEFAULT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/olap.test:1039
INSERT INTO t1 VALUES (1,'00:20:09'),(2,'00:20:01'),(3,'00:20:02');
--#
-- source: t/olap.test:1041
SELECT GROUPING(table2.col_time) AS field1 FROM t1 AS table1,t1 as table2
  WHERE table2.pk = 1 GROUP BY table2.col_time WITH ROLLUP
  ORDER BY GROUPING(table2.col_time);
--#
-- source: t/olap.test:1051
CREATE TABLE t(a INT,b BLOB);
--#
-- source: t/olap.test:1052
INSERT INTO t VALUES (1,'a'),(1,'b'),(2,'c'),(3,'d');
--#
-- source: t/olap.test:1062
SELECT a + COUNT(*) OVER () FROM t GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:1064
SELECT a, b, a + SUM(a) OVER () FROM t GROUP BY a,b WITH ROLLUP;
--#
-- source: t/olap.test:1079
SELECT (a+1) IS NULL, GROUPING(a+1) FROM t1 GROUP BY a+1 WITH ROLLUP;
--#
-- source: t/olap.test:1090
SELECT a AS f1, 'w' AS f2 FROM t GROUP BY f1, f2 WITH ROLLUP HAVING ISNULL(f2);
--#
-- source: t/olap.test:1091
SELECT a AS f1, 'w' AS f2 FROM t GROUP BY f1, f2 WITH ROLLUP HAVING ISNULL(f1);
--#
-- source: t/olap.test:1092
SELECT a AS f1, 'w' AS f2 FROM t GROUP BY f1, f2 WITH ROLLUP HAVING GROUPING(f2)=1;
--#
-- source: t/olap.test:1093
SELECT a AS f1, 'w' AS f2 FROM t GROUP BY f1, f2 WITH ROLLUP HAVING GROUPING(f2)=0;
--#
-- source: t/olap.test:1094
SELECT a AS f1, 'w' AS f2 FROM t GROUP BY f1, f2 WITH ROLLUP HAVING GROUPING(f1)=0;
--#
-- source: t/olap.test:1099
SELECT a = 3,          a AS f1 FROM t GROUP BY f1 WITH ROLLUP;
--#
-- source: t/olap.test:1100
SELECT a = 3 or a = 3, a AS f1 FROM t GROUP BY f1 WITH ROLLUP;
--#
-- source: t/olap.test:1109
INSERT INTO t1 VALUES (2, 10), (3, NULL);
--#
-- source: t/olap.test:1111
SELECT DISTINCT COUNT(*), f1+f2 FROM t1 GROUP BY f1+F2 WITH ROLLUP;
--#
-- source: t/olap.test:1112
SELECT COUNT(*), f1+f2 FROM t1 GROUP BY f1+F2 WITH ROLLUP;
--#
-- source: t/olap.test:1118
CREATE TABLE t1 ( f1 VARCHAR(10) COLLATE utf8mb4_da_0900_ai_ci );
--#
-- source: t/olap.test:1119
CREATE TABLE t2 AS SELECT f1, COUNT(*) FROM t1 GROUP BY f1 WITH ROLLUP;
--#
-- source: t/olap.test:1129
INSERT INTO t1 VALUES (1,1), (1,2), (2,3), (2,4);
--#
-- source: t/olap.test:1130
SELECT a, b, 2*a+b, SUM(a+b) OVER () FROM t1 GROUP BY a, b WITH ROLLUP;
--#
-- source: t/olap.test:1137
CREATE TABLE IF NOT EXISTS t1 (a DECIMAL(6,3));
--#
-- source: t/olap.test:1138
INSERT INTO t1 VALUES (1.1);
--#
-- source: t/olap.test:1139
SELECT a FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:1146
CREATE TABLE t1 (f1 INTEGER,f2 INTEGER);
--#
-- source: t/olap.test:1148
SELECT f1, SUM(f2) FROM t1 GROUP BY f1 WITH ROLLUP HAVING SUM(f2) IS NOT NULL;
--#
-- source: t/olap.test:1156
CREATE VIEW v1 AS SELECT f1 FROM t1 GROUP BY f1 WITH ROLLUP;
--#
-- source: t/olap.test:1167
SELECT ( SELECT 'a' ) AS f1
  FROM t1 AS alias1, t1 alias2
  GROUP BY f1 WITH ROLLUP
  HAVING f1 < 7;
--#
-- source: t/olap.test:1177
CREATE TABLE t1 ( i INTEGER NOT NULL PRIMARY KEY );
--#
-- source: t/olap.test:1179
SELECT DISTINCT i FROM t1 WHERE i = 1 GROUP BY i WITH ROLLUP;
--#
-- source: t/olap.test:1186
CREATE TABLE t1 ( a TIME );
--#
-- source: t/olap.test:1201
CREATE TABLE t1 (f1 INTEGER PRIMARY KEY);
--#
-- source: t/olap.test:1202
INSERT INTO t1 values (1);
--#
-- source: t/olap.test:1205
SELECT CONCAT(INSTR(f1,'w')) FROM t1 GROUP BY f1 WITH ROLLUP;
--#
-- source: t/olap.test:1214
PREPARE ps FROM "SELECT RANK() OVER (ORDER BY a) FROM t1 GROUP BY a WITH ROLLUP";
--#
-- source: t/olap.test:1221
CREATE TABLE t1 ( a VARCHAR(10), b TIMESTAMP );
--#
-- source: t/olap.test:1223
SELECT
  REPLACE( IF( t2.a = t2.b, _latin1 'a', 'e'), 'd', 'b' )
FROM
  t1, t1 AS t2
GROUP BY
  REPLACE( IF( t2.a = t2.b, _latin1 'a', 'e'), 'd', 'b' )
WITH ROLLUP;
--#
-- source: t/olap.test:1231
SELECT
  REPLACE( IF( t2.a = t2.b, _latin1 'a', 'e'), 'd', 'b' ) AS rep,
  GROUPING(REPLACE( IF( t2.a = t2.b, _latin1 'a', 'e'), 'd', 'b' )) AS grp
FROM
  t1, t1 AS t2
GROUP BY
  REPLACE( IF( t2.a = t2.b, _latin1 'a', 'e'), 'd', 'b' )
WITH ROLLUP;
--#
-- source: t/olap.test:1247
INSERT INTO t1 VALUES (2020, 2);
--#
-- source: t/olap.test:1252
SELECT a, GROUPING(a) AS ga
  FROM t1 JOIN t2 USING (b)
  GROUP BY a WITH ROLLUP
  HAVING ga = 0;
--#
-- source: t/olap.test:1264
INSERT INTO t VALUES (NULL), (0), (1), (2), (3);
--#
-- source: t/olap.test:1266
SELECT DISTINCT x AS a, x AS b FROM t GROUP BY a, b WITH ROLLUP;
--#
-- source: t/olap.test:1273
CREATE TABLE t (id BIGINT AUTO_INCREMENT PRIMARY KEY, i1 INT, i2 INT, i3 INT, s1 VARCHAR(20), s2 VARCHAR(20)) ENGINE=INNODB;
--#
-- source: t/olap.test:1284
SELECT DISTINCT t1.i1, t1.i2 FROM t AS t1 JOIN t AS t2 ON t1.i3 = t2.i2 GROUP BY t1.i1, t1.i2 WITH ROLLUP ORDER BY t1.i1, t1.i2;
--#
-- source: t/olap.test:1285
SELECT DISTINCT i1, i2, GROUPING(i1), GROUPING(i2), GROUPING(i1+i2), GROUPING(i1) + GROUPING(i2) FROM t GROUP BY i1, i2, i1 + i2 WITH ROLLUP ORDER BY i1, i2, i1+i2;
--#
-- source: t/olap.test:1287
SELECT DISTINCT i1, i2, GROUPING(i1), GROUPING(i2) FROM t GROUP BY i1, i2 WITH ROLLUP ORDER BY i1, i2, GROUPING(i1+i2);
--#
-- source: t/olap.test:1296
SELECT 1 FROM t AS t1, t AS t2,
(SELECT DISTINCT GROUPING(t3.x) FROM t AS t3, t AS t4
 GROUP BY ROLLUP(t3.x)) AS dt;
--#
-- source: t/olap.test:1305
CREATE TABLE t(x TEXT);
--#
-- source: t/olap.test:1306
INSERT INTO t VALUES ('a'), ('b'), ('b');
--#
-- source: t/olap.test:1307
PREPARE ps FROM
  'SELECT dt.x, COUNT(*) FROM t, LATERAL (SELECT x) AS dt
   GROUP BY ROLLUP(dt.x)';
--#
-- source: t/olap.test:1322
CREATE TABLE t(i INTEGER);
--#
-- source: t/olap.test:1323
PREPARE ps FROM 'SELECT 1+2 AS x FROM t GROUP BY ROLLUP(x) HAVING x <= 9';
--#
-- source: t/olap.test:1334
CREATE TABLE t1 (f1 JSON);
--#
-- source: t/olap.test:1351
SELECT a, COUNT(*) FROM t GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:1352
SELECT GROUPING(a), a, COUNT(*) FROM t GROUP BY a WITH ROLLUP;
--#
-- source: t/olap.test:1356
CREATE TABLE t1 (a INT NOT NULL,
                 b INT NOT NULL,
                 c INT NOT NULL);
--#
-- source: t/olap.test:1359
SELECT a, b, c, COUNT(*) AS count FROM t1 GROUP BY a, b, c WITH ROLLUP;
--#
-- source: t/olap.test:1367
SELECT SUM(TAN(0)) OVER() FROM t1 GROUP BY TAN(0) WITH ROLLUP;
--#
-- source: t/olap.test:1374
INSERT INTO t VALUES (NULL);
--#
-- source: t/olap.test:1375
SELECT a, GROUPING(a),
       COUNT(*),
       COUNT(*) OVER(),
       COUNT(a) OVER() 
FROM t GROUP BY a WITH ROLLUP
ORDER BY a;
--#
-- source: t/olap.test:1388
SET timestamp=UNIX_TIMESTAMP('2009-04-16 12:46:00');
--#
-- source: t/olap.test:1389
SELECT SUM(UTC_DATE()) OVER() FROM t1 GROUP BY UTC_DATE() WITH ROLLUP;
--#
-- source: t/olap.test:1390
SET timestamp=default;
--#
-- source: t/olap.test:1397
CREATE TABLE t1 (f1 INTEGER, f2 INTEGER, PRIMARY KEY (f1));
--#
-- source: t/olap.test:1411
SET @saved_sql_mode = @@sql_mode;
--#
-- source: t/olap.test:1412
SET @saved_opt_switch = @@optimizer_switch;
--#
-- source: t/olap.test:1428
SET optimizer_switch=@saved_opt_switch;
--#
-- source: t/olap.test:1448
SET sql_mode=@saved_sql_mode;
--#
-- source: t/olap.test:1457
INSERT INTO t1 VALUES (1,1), (1,2), (2,1);
--#
-- source: t/olap.test:1458
SELECT GROUPING(f1) FROM t1 GROUP BY f1;
--#
-- source: t/olap.test:1460
SELECT GROUPING(f2) FROM t1 GROUP BY f1;
--#
-- source: t/olap.test:1462
SELECT GROUPING(f3) FROM t1 GROUP BY f1;
--#
-- source: t/olap.test:1464
SELECT f1, f2, GROUPING(f3) FROM t1 GROUP BY f1;
--#
-- source: t/olap.test:1465
SELECT f1, f1+GROUPING(f1) FROM t1 GROUP BY f1;
--#
-- source: t/olap.test:1466
SELECT f1 FROM t1 GROUP BY f1 HAVING GROUPING(f1) = 0;
--#
-- source: t/olap.test:1468
SELECT f1 FROM t1 GROUP BY f1 HAVING GROUPING(f2) = 0;
--#
-- source: t/olap.test:1469
SELECT f1 FROM t1 GROUP BY f1 HAVING f1+GROUPING(f1) = 0;
--#
-- source: t/olap.test:1470
SELECT f1 FROM t1 GROUP BY f1 ORDER BY GROUPING(f1);
--#
-- source: t/olap.test:1471
SELECT SUM(f1) OVER(PARTITION BY GROUPING(f1)) FROM t1 GROUP BY f1;
--#
-- source: t/olap.test:1473
SELECT SUM(f1) OVER(PARTITION BY GROUPING(f2)) FROM t1 GROUP BY f1;
--#
-- source: t/olap.test:1475
SELECT f1 FROM t1 GROUP BY f1 ORDER BY GROUPING(f2);
--#
-- source: t/olap.test:1477
SELECT f1 FROM t1 GROUP BY f1 ORDER BY GROUPING(f1+f1);
--#
-- source: t/olap.test:1478
SELECT 1 FROM t1 GROUP BY (f1+f1) ORDER BY GROUPING(f1+f1);
--#
-- source: t/olap.test:1485
CREATE TABLE t1 (i int, j INT);
--#
-- source: t/olap.test:1492
INSERT INTO t1 VALUES (1, 2), (2,3),  (1, 2),  (1, 2),  (3, 4), (4,3);
--#
-- source: t/olap.test:1529
CREATE TABLE t1 (`col_date3` date DEFAULT NULL) ENGINE = InnoDB;
--#
-- source: t/olap.test:1531
CREATE TABLE t2 (`col_date3` date DEFAULT NULL) ENGINE = InnoDB;
--#
-- source: t/olap.test:1569
CREATE TABLE t1 (
  `pk` int NOT NULL AUTO_INCREMENT,
  `col_int` int DEFAULT NULL,
  `col_int_key` int DEFAULT NULL,
  `col_varchar_key` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`pk`),
  KEY `idx_CC_col_int_key` (`col_int_key`),
  KEY `idx_CC_col_varchar_key` (`col_varchar_key`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
--#
-- source: t/olap.test:1595
CREATE TABLE t (pk int PRIMARY KEY);
--#
-- source: t/olap.test:1597
INSERT INTO t VALUES
(1),(2),(3),(4),(5),(6),(7),(8),(9),(10),(11),
(12),(13),(14),(15),(16),(17),(18),(19),(20);
--#
-- source: t/olap.test:1614
INSERT INTO t VALUES (1), (2);
--#
-- source: t/olap_myisam.test:14
CREATE TABLE t1 (a INTEGER) ENGINE=InnoDB;
--#
-- source: t/olap_myisam.test:15
CREATE TABLE t2 (c INTEGER) ENGINE=MyISAM;
--#
-- source: t/olap_myisam.test:17
INSERT INTO t1 VALUES (7),(8);
--#
-- source: t/olap_myisam.test:18
INSERT INTO t2 VALUES (-3);
--#
-- source: t/olap_myisam.test:20
SELECT c, a, SUM(c) OVER () FROM t1,t2 GROUP BY c,a WITH ROLLUP;
--#
-- source: t/olap_myisam.test:28
CREATE TABLE t1 (pk INTEGER, PRIMARY KEY (pk))ENGINE= MYISAM;
--#
-- source: t/olap_myisam.test:29
CREATE TABLE t2 (pk INTEGER, PRIMARY KEY (pk))ENGINE= MYISAM;
--#
-- source: t/olap_myisam.test:33
SELECT GROUPING(alias2.pk) AS field2 FROM t2 AS alias1 LEFT JOIN t1 AS alias2
  ON 0 GROUP BY alias2.pk WITH ROLLUP ORDER BY GROUPING(alias2.pk);
--#
-- source: t/olap_myisam.test:38
CREATE TABLE t1 (
pk INTEGER NOT NULL AUTO_INCREMENT,
col_varchar_key varchar(1) DEFAULT NULL,
PRIMARY KEY (pk),
KEY col_varchar_key (col_varchar_key)
);
--#
-- source: t/olap_myisam.test:45
INSERT INTO t1 VALUES (12,'a'),(16,'c'),(3,'d'),(20,'g'),(6,'h'),(15,'h'),
(4,'i'),(19,'l'),(7,'p'),(9,'p'),(17,'q'),(13,'r'),(5,'t'),(14,'u'),(8,'v'),
(10,'w'),(2,'x'),(18,'x'),(1,'z'),(11,'z');
--#
-- source: t/olap_myisam.test:49
CREATE TABLE t2(
pk INTEGER NOT NULL AUTO_INCREMENT,
PRIMARY KEY (pk)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/olap_myisam.test:56
SELECT  CONCAT(alias1.col_varchar_key,1) AS field1 FROM t1 AS alias1
 RIGHT JOIN t2 ON (alias1.pk = 1) GROUP BY field1 WITH ROLLUP HAVING
 field1 >= 'n' ORDER BY field1;
--#
-- source: t/olap_myisam.test:62
CREATE TABLE t1 (
  pk INTEGER NOT NULL AUTO_INCREMENT,
  col_int INTEGER DEFAULT NULL,
  PRIMARY KEY (pk)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/olap_myisam.test:70
SELECT ((table1.col_int) * (table1.col_int)) AS field2 FROM (t1 AS table1)
  WHERE (table1.col_int != 1 OR table1.pk) GROUP BY field2 WITH ROLLUP
  HAVING (field2 <> 239 ) ORDER BY GROUPING(field2);
--#
-- source: t/openssl_1.test:8
A partial dump from a server that has GTIDs
A dump from a server that has GTIDs enabled
;
--#
-- source: t/openssl_1.test:20
insert into t1 values (5);
--#
-- source: t/openssl_1.test:29
create user ssl_user1@localhost, ssl_user2@localhost,
            ssl_user3@localhost, ssl_user4@localhost,
            ssl_user5@localhost;
--#
-- source: t/openssl_1.test:32
grant select on test.* to ssl_user1@localhost, ssl_user2@localhost,
                          ssl_user3@localhost, ssl_user4@localhost,
                          ssl_user5@localhost;
--#
-- source: t/openssl_1.test:56
SHOW STATUS LIKE 'Ssl_cipher';
--#
-- source: t/openssl_1.test:90
drop user ssl_user1@localhost, ssl_user2@localhost,
ssl_user3@localhost, ssl_user4@localhost, ssl_user5@localhost;
--#
-- source: t/openssl_1.test:167
DROP TABLE IF EXISTS thread_status;
--#
-- source: t/openssl_1.test:168
DROP EVENT IF EXISTS event_status;
--#
-- source: t/opt_costmodel.test:24
CREATE TABLE t1 (
  i1 INTEGER,
  i2 INTEGER,
  i3 INTEGER,
  KEY(i1,i2)
) ENGINE=InnoDB;
--#
-- source: t/opt_costmodel.test:31
INSERT INTO t1 VALUES (1, 1, 1), (1, 1, 1),(1, 1, 1),(1, 1, 1),
                      (2, 2, 1), (2, 2, 1),(2, 2, 1),(2, 2, 1),
                      (3, 3, 1), (3, 3, 1),(3, 3, 1),(3, 3, 1);
--#
-- source: t/opt_costmodel.test:104
UPDATE mysql.server_cost
SET cost_value = 2 * cost_value;
--#
-- source: t/opt_costmodel.test:107
UPDATE mysql.engine_cost
SET cost_value = 2 * cost_value;
--#
-- source: t/opt_costmodel.test:111
SELECT cost_name, cost_value FROM mysql.server_cost;
--#
-- source: t/opt_costmodel.test:112
SELECT cost_name, cost_value FROM mysql.engine_cost;
--#
-- source: t/opt_costmodel.test:133
UPDATE mysql.server_cost
SET cost_value=DEFAULT;
--#
-- source: t/opt_costmodel.test:136
UPDATE mysql.engine_cost
SET cost_value=DEFAULT;
--#
-- source: t/opt_costmodel.test:148
CREATE TABLE t1 (
  pk INTEGER PRIMARY KEY,
  a INTEGER,
  b INTEGER,
  c CHAR(255),
  UNIQUE KEY k1 (a)
);
--#
-- source: t/opt_costmodel.test:156
INSERT INTO t1 VALUES (1, 1, NULL, "Abc"), (2, 2, NULL, "Abc"),
                      (3, 3, NULL, "Abc"), (4, 4, NULL, "Abc");
--#
-- source: t/opt_costmodel.test:158
INSERT INTO t1 SELECT a + 4, a + 4, b, c FROM t1;
--#
-- source: t/opt_costmodel.test:159
INSERT INTO t1 SELECT a + 8, a + 8, b, c FROM t1;
--#
-- source: t/opt_costmodel.test:160
INSERT INTO t1 SELECT a + 16, a + 16, b, c FROM t1;
--#
-- source: t/opt_costmodel.test:161
INSERT INTO t1 SELECT a + 32, a + 32, b, c FROM t1;
--#
-- source: t/opt_costmodel.test:162
INSERT INTO t1 SELECT a + 64, a + 64, b, c FROM t1;
--#
-- source: t/opt_costmodel.test:163
INSERT INTO t1 SELECT a + 128, a + 128, b, c FROM t1;
--#
-- source: t/opt_costmodel.test:165
CREATE TABLE t2 (
  d INTEGER PRIMARY KEY,
  e INTEGER
);
--#
-- source: t/opt_costmodel.test:234
UPDATE mysql.server_cost
SET cost_value = 0.5 * cost_value;
--#
-- source: t/opt_costmodel.test:237
UPDATE mysql.engine_cost
SET cost_value = 0.5 * cost_value;
--#
-- source: t/opt_costmodel_flush.test:11
CREATE TABLE t0 (
  i1 INTEGER
);
--#
-- source: t/opt_costmodel_flush.test:18
CREATE TABLE t1 (
  pk INTEGER PRIMARY KEY,
  i1 INTEGER NOT NULL,
  c1 CHAR(250),
  c2 CHAR(250),
  c3 CHAR(250),
  c4 CHAR(250),
  INDEX i1_key (i1)
) ENGINE=InnoDB;
--#
-- source: t/opt_costmodel_flush.test:34
INSERT INTO t1
SELECT a0.i1 + 10 * a1.i1, a0.i1, 'abc', 'def', 'ghi', 'jkl'
FROM t0 AS a0, t0 AS a1 ORDER BY a0.i1, a1.i1;
--#
-- source: t/opt_costmodel_flush.test:59
UPDATE mysql.server_cost
SET cost_value=0.4
WHERE cost_name="row_evaluate_cost";
--#
-- source: t/opt_costmodel_flush.test:88
UPDATE mysql.server_cost
SET cost_value=0.2
WHERE cost_name="row_evaluate_cost";
--#
-- source: t/opt_costmodel_flush.test:123
UPDATE mysql.server_cost
SET cost_value=0.1
WHERE cost_name="key_compare_cost";
--#
-- source: t/opt_costmodel_flush.test:153
SELECT * FROM t1
WHERE i1 IN (SELECT i1 FROM t1);
--#
-- source: t/opt_costmodel_flush.test:161
UPDATE mysql.server_cost
SET cost_value=10.0
WHERE cost_name="memory_temptable_create_cost";
--#
-- source: t/opt_costmodel_flush.test:199
UPDATE mysql.server_cost
SET cost_value=0.2
WHERE cost_name="memory_temptable_row_cost";
--#
-- source: t/opt_costmodel_flush.test:229
set @max_heap_table_size_save= @@max_heap_table_size;
--#
-- source: t/opt_costmodel_flush.test:230
set max_heap_table_size= 16384;
--#
-- source: t/opt_costmodel_flush.test:239
SELECT * FROM t1
WHERE c1 IN (SELECT c1 FROM t1);
--#
-- source: t/opt_costmodel_flush.test:247
UPDATE mysql.server_cost
SET cost_value=40.0
WHERE cost_name="disk_temptable_create_cost";
--#
-- source: t/opt_costmodel_flush.test:287
UPDATE mysql.server_cost
SET cost_value=1.0
WHERE cost_name="disk_temptable_row_cost";
--#
-- source: t/opt_costmodel_flush.test:315
set max_heap_table_size= @max_heap_table_size_save;
--#
-- source: t/opt_costmodel_flush.test:329
UPDATE mysql.engine_cost
SET cost_value=0.5
WHERE cost_name="memory_block_read_cost";
--#
-- source: t/opt_costmodel_myisam.test:18
UPDATE mysql.engine_cost
SET cost_value=2
WHERE cost_name="io_block_read_cost";
--#
-- source: t/opt_costmodel_myisam.test:25
SELECT engine_name, device_type, cost_name, cost_value
FROM mysql.engine_cost
WHERE cost_name="memory_block_read_cost"
   OR cost_name="io_block_read_cost";
--#
-- source: t/opt_costmodel_myisam.test:32
CREATE TABLE t1 (
  i1 INTEGER,
  c1 CHAR(200),
  INDEX idx (i1)
) ENGINE=MyISAM;
--#
-- source: t/opt_costmodel_myisam.test:38
INSERT INTO t1 VALUES (1, "Ullensvang"), (2, "Odda"), (3, "Jondal");
--#
-- source: t/opt_costmodel_myisam.test:49
EXPLAIN FORMAT=JSON
SELECT i1 FROM t1 WHERE i1 > 1;
--#
-- source: t/opt_costmodel_pfs.test:11
SELECT * FROM performance_schema.setup_instruments
WHERE NAME LIKE 'Wait/Synch/Mutex/sql/Cost_constant_cache%';
--#
-- source: t/opt_costmodel_restart.test:13
SELECT cost_name,cost_value FROM mysql.server_cost;
--#
-- source: t/opt_costmodel_restart.test:14
SELECT engine_name,cost_name,cost_value FROM mysql.engine_cost;
--#
-- source: t/opt_costmodel_restart.test:26
CREATE TABLE t1_innodb (
  pk INTEGER PRIMARY KEY,
  i1 INTEGER NOT NULL,
  c1 CHAR(250),
  c2 CHAR(250),
  c3 CHAR(250),
  c4 CHAR(250),
  INDEX i1_key (i1)
) ENGINE=InnoDB;
--#
-- source: t/opt_costmodel_restart.test:42
INSERT INTO t1_innodb
SELECT a0.i1 + 10 * a1.i1, a0.i1, 'abc', 'def', 'ghi', 'jkl'
FROM t0 AS a0, t0 AS a1 ORDER BY a0.i1, a1.i1;
--#
-- source: t/opt_costmodel_restart.test:46
ANALYZE TABLE t1_innodb;
--#
-- source: t/opt_costmodel_restart.test:66
UPDATE mysql.engine_cost
SET cost_value=2.0
WHERE cost_name="memory_block_read_cost";
--#
-- source: t/opt_costmodel_restart.test:70
UPDATE mysql.engine_cost
SET cost_value=2.0
WHERE cost_name="io_block_read_cost";
--#
-- source: t/opt_costmodel_restart.test:79
SELECT engine_name, cost_name, cost_value FROM mysql.engine_cost;
--#
-- source: t/opt_costmodel_restart.test:121
DELETE FROM mysql.engine_cost
WHERE engine_name NOT LIKE "default";
--#
-- source: t/opt_costmodel_restart.test:127
DROP TABLE t0, t1_innodb;
--#
-- source: t/opt_costmodel_restart_myisam.test:29
CREATE TABLE t1_myisam (
  pk INTEGER PRIMARY KEY,
  i1 INTEGER NOT NULL,
  c1 CHAR(250),
  c2 CHAR(250),
  c3 CHAR(250),
  c4 CHAR(250),
  INDEX i1_key (i1)
) ENGINE=MyISAM;
--#
-- source: t/opt_costmodel_restart_myisam.test:45
INSERT INTO t1_myisam
SELECT a0.i1 + 10 * a1.i1, a0.i1, 'abc', 'def', 'ghi', 'jkl'
FROM t0 AS a0, t0 AS a1 ORDER BY a0.i1, a1.i1;
--#
-- source: t/opt_costmodel_restart_myisam.test:49
ANALYZE TABLE t1_myisam;
--#
-- source: t/opt_costmodel_restart_myisam.test:131
DROP TABLE t0, t1_myisam;
--#
-- source: t/opt_costmodel_tables.test:12
SELECT * FROM mysql.server_cost;
--#
-- source: t/opt_costmodel_tables.test:21
SHOW INDEX FROM mysql.server_cost;
--#
-- source: t/opt_costmodel_tables.test:28
SELECT * FROM mysql.engine_cost;
--#
-- source: t/opt_costmodel_tables.test:37
SHOW INDEX FROM mysql.engine_cost;
--#
-- source: t/opt_costmodel_tables.test:45
UPDATE mysql.server_cost
SET cost_value=0.1
WHERE cost_name="row_evaluate_cost";
--#
-- source: t/opt_costmodel_tables.test:50
SELECT *
FROM mysql.server_cost
WHERE cost_name="row_evaluate_cost";
--#
-- source: t/opt_costmodel_tables.test:55
UPDATE mysql.server_cost
SET cost_value=DEFAULT
WHERE cost_name="row_evaluate_cost";
--#
-- source: t/opt_costmodel_tables.test:73
DELETE FROM mysql.server_cost
WHERE cost_name="lunch_cost";
--#
-- source: t/opt_costmodel_tables.test:100
UPDATE mysql.engine_cost
SET cost_value=0.1
WHERE cost_name="io_block_read_cost";
--#
-- source: t/opt_costmodel_tables.test:105
SELECT *
FROM mysql.engine_cost
WHERE cost_name="io_block_read_cost";
--#
-- source: t/opt_costmodel_tables.test:110
UPDATE mysql.engine_cost
SET cost_value=DEFAULT
WHERE cost_name="io_block_read_cost";
--#
-- source: t/opt_costmodel_tables.test:129
DELETE FROM mysql.engine_cost
WHERE cost_name LIKE "lunch_cost%";
--#
-- source: t/opt_costmodel_tables.test:146
DELETE FROM mysql.engine_cost
WHERE cost_name="lunch_cost";
--#
-- source: t/opt_costmodel_tables.test:169
CREATE TABLE server_cost_tmp (
  cost_name VARCHAR(64) NOT NULL,
  last_update TIMESTAMP
);
--#
-- source: t/opt_costmodel_tables.test:174
CREATE TABLE engine_cost_tmp (
  cost_name VARCHAR(64) NOT NULL,
  last_update TIMESTAMP
);
--#
-- source: t/opt_costmodel_tables.test:180
INSERT INTO server_cost_tmp
SELECT cost_name, last_update FROM mysql.server_cost;
--#
-- source: t/opt_costmodel_tables.test:182
INSERT INTO engine_cost_tmp
SELECT cost_name, last_update FROM mysql.engine_cost;
--#
-- source: t/opt_costmodel_tables.test:198
SELECT mysql.server_cost.cost_name
FROM mysql.server_cost JOIN server_cost_tmp 
  ON mysql.server_cost.cost_name = server_cost_tmp.cost_name
WHERE mysql.server_cost.last_update > server_cost_tmp.last_update;
--#
-- source: t/opt_costmodel_tables.test:218
SELECT mysql.engine_cost.cost_name
FROM mysql.engine_cost JOIN engine_cost_tmp 
  ON mysql.engine_cost.cost_name = engine_cost_tmp.cost_name
WHERE mysql.engine_cost.last_update > engine_cost_tmp.last_update;
--#
-- source: t/opt_costmodel_tables.test:228
DROP TABLE server_cost_tmp, engine_cost_tmp;
--#
-- source: t/opt_costmodel_tables.test:235
SELECT COUNT(*) FROM mysql.server_cost WHERE default_value IS NULL;
--#
-- source: t/opt_costmodel_tables.test:236
SELECT COUNT(*) FROM mysql.engine_cost WHERE default_value IS NULL;
--#
-- source: t/opt_costmodel_tables.test:240
UPDATE mysql.server_cost SET default_value = 1.0;
--#
-- source: t/opt_costmodel_tables.test:242
UPDATE mysql.engine_cost SET default_value = 1.0;
--#
-- source: t/opt_costmodel_upgrade.test:16
ALTER TABLE mysql.server_cost DROP COLUMN default_value;
--#
-- source: t/opt_costmodel_upgrade.test:17
ALTER TABLE mysql.engine_cost DROP COLUMN default_value;
--#
-- source: t/opt_costmodel_warnings.test:31
call mtr.add_suppression('Failed to open optimizer cost constant tables');
--#
-- source: t/opt_costmodel_warnings.test:35
RENAME TABLE mysql.engine_cost TO mysql.engine_cost_renamed;
--#
-- source: t/opt_costmodel_warnings.test:46
RENAME TABLE mysql.engine_cost_renamed TO mysql.engine_cost;
--#
-- source: t/opt_costmodel_warnings.test:60
call mtr.add_suppression('Unknown cost constant "lunch_cost" in mysql.server_cost table');
--#
-- source: t/opt_costmodel_warnings.test:61
call mtr.add_suppression('Invalid value for cost constant "row_evaluate_cost" in mysql.server_cost table: -1.0');
--#
-- source: t/opt_costmodel_warnings.test:62
call mtr.add_suppression('Invalid value for cost constant "key_compare_cost" in mysql.server_cost table: 0.0');
--#
-- source: t/opt_costmodel_warnings.test:70
UPDATE mysql.server_cost
SET cost_value=-1.0
WHERE cost_name="row_evaluate_cost";
--#
-- source: t/opt_costmodel_warnings.test:75
UPDATE mysql.server_cost
SET cost_value=0.0
WHERE cost_name="key_compare_cost";
--#
-- source: t/opt_costmodel_warnings.test:88
DELETE FROM mysql.server_cost
WHERE cost_name LIKE "lunch_cost%";
--#
-- source: t/opt_costmodel_warnings.test:91
UPDATE mysql.server_cost
SET cost_value=NULL
WHERE cost_name="row_evaluate_cost";
--#
-- source: t/opt_costmodel_warnings.test:95
UPDATE mysql.server_cost
SET cost_value=NULL
WHERE cost_name="key_compare_cost";
--#
-- source: t/opt_costmodel_warnings.test:105
call mtr.add_suppression('Invalid value for cost constant "io_block_read_cost" for "default" storage engine and device type 0 in mysql.engine_cost table: 0.0');
--#
-- source: t/opt_costmodel_warnings.test:106
call mtr.add_suppression('Unknown storage engine "Falcon" in mysql.engine_cost table');
--#
-- source: t/opt_costmodel_warnings.test:107
call mtr.add_suppression('Invalid device type -1 for "InnoDB" storage engine for cost constant "io_block_read_cost" in mysql.engine_cost table');
--#
-- source: t/opt_costmodel_warnings.test:108
call mtr.add_suppression('Unknown cost constant "lunch_cost" in mysql.engine_cost table');
--#
-- source: t/opt_costmodel_warnings.test:116
UPDATE mysql.engine_cost
SET cost_value=0.0
WHERE cost_name="io_block_read_cost";
--#
-- source: t/opt_costmodel_warnings.test:141
UPDATE mysql.engine_cost
SET cost_value=NULL;
--#
-- source: t/opt_costmodel_warnings.test:144
DELETE FROM mysql.engine_cost
WHERE device_type = -1;
--#
-- source: t/opt_costmodel_warnings.test:147
DELETE FROM mysql.engine_cost
WHERE engine_name LIKE "Falcon";
--#
-- source: t/opt_hints_join_order.test:4
INSERT INTO t1 VALUES (9),(0), (7);
--#
-- source: t/opt_hints_join_order.test:10
CREATE TABLE t3 (f1 INT NOT NULL);
--#
-- source: t/opt_hints_join_order.test:11
INSERT INTO t3 VALUES (9),(0), (7), (4), (5);
--#
-- source: t/opt_hints_join_order.test:13
CREATE TABLE t4 (f1 INT NOT NULL);
--#
-- source: t/opt_hints_join_order.test:14
INSERT INTO t4 VALUES (0), (7);
--#
-- source: t/opt_hints_join_order.test:16
CREATE TABLE t5 (f1 INT NOT NULL, PRIMARY KEY(f1));
--#
-- source: t/opt_hints_join_order.test:17
INSERT INTO t5 VALUES (7);
--#
-- source: t/opt_hints_join_order.test:19
CREATE TABLE t6(f1 INT NOT NULL, PRIMARY KEY(f1));
--#
-- source: t/opt_hints_join_order.test:20
INSERT INTO t6 VALUES (7);
--#
-- source: t/opt_hints_join_order.test:213
DROP TABLE t1, t2, t3, t4 ,t5, t6;
--#
-- source: t/opt_hints_join_order.test:220
CREATE TABLE t4 (f1 INT);
--#
-- source: t/opt_hints_join_order.test:222
EXPLAIN SELECT   1  FROM t1
    JOIN t2 ON 1
      RIGHT JOIN t3 ON 1
    JOIN t4 ON  1;
--#
-- source: t/opt_hints_join_order.test:259
CREATE TABLE t1
(
  f1 INT(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (f1)
);
--#
-- source: t/opt_hints_join_order.test:265
CREATE TABLE t2
(
  f1 INT(11) DEFAULT NULL
);
--#
-- source: t/opt_hints_join_order.test:270
CREATE TABLE t3
(
  f1 INT(11) DEFAULT NULL
);
--#
-- source: t/opt_hints_join_order.test:315
CREATE TABLE t1(f1 INT) ENGINE=MyISAM;
--#
-- source: t/opt_hints_join_order.test:318
CREATE TABLE t2(f1 INT) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:321
EXPLAIN SELECT   1 FROM t1 JOIN t2 ON t1.f1 = t2.f1;
--#
-- source: t/opt_hints_join_order.test:331
CREATE TABLE t1 (
f1 int(11) NOT NULL AUTO_INCREMENT,
f2 varchar(255) DEFAULT NULL,
PRIMARY KEY (f1));
--#
-- source: t/opt_hints_join_order.test:336
CREATE TABLE t2 (
f1 int(11) NOT NULL AUTO_INCREMENT,
f2 varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
f3 varchar(10) DEFAULT NULL,
PRIMARY KEY (f1),
KEY f3(f3));
--#
-- source: t/opt_hints_join_order.test:343
EXPLAIN SELECT   t2.f3 FROM t2 LEFT JOIN t1
 ON t2.f1 = t1.f1 WHERE t1.f2 NOT LIKE ('FMGAU') OR t2.f2 > 't';
--#
-- source: t/opt_hints_join_order.test:349
CREATE TABLE t1
(
  f1 int(11) DEFAULT NULL,
  KEY f1 (f1)
);
--#
-- source: t/opt_hints_join_order.test:355
CREATE TABLE t2
(
  f1 int(11) DEFAULT NULL,
  f2 varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  KEY f2 (f2),
  KEY f1 (f1)
);
--#
-- source: t/opt_hints_join_order.test:363
CREATE TABLE t3 (
  f1 int(11) DEFAULT NULL,
  f2 varchar(255) CHARACTER SET cp932 DEFAULT NULL,
  KEY f1 (f1),
  KEY f2 (f2)
);
--#
-- source: t/opt_hints_join_order.test:370
EXPLAIN SELECT   t3.f1
  FROM ( t2 INNER JOIN t3 ON t3.f2 = t2.f2 LEFT JOIN t1 ON t1.f1 = t3.f1 )
   WHERE NOT (t2.f1 >= 7);
--#
-- source: t/opt_hints_join_order.test:380
CREATE TABLE t1 (
  f1 INT(11) NOT NULL AUTO_INCREMENT,
  f2 INT(11) DEFAULT NULL,
  PRIMARY KEY (f1)
);
--#
-- source: t/opt_hints_join_order.test:386
CREATE TABLE t2 (
  f1 INT(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (f1)
);
--#
-- source: t/opt_hints_join_order.test:391
EXPLAIN SELECT   t2.f1 FROM t1 JOIN t2 ON t1.f2 = t2.f1;
--#
-- source: t/opt_hints_join_order.test:395
CREATE TABLE t1
(
  f1 DATETIME,
  f2 DATE,
  f3 VARCHAR(1),
  KEY (f1)
) ENGINE=myisam;
--#
-- source: t/opt_hints_join_order.test:403
CREATE TABLE t2
(
  f1 VARCHAR(1),
  f2 INT,
  f3 VARCHAR(1),
  KEY (f1)
) ENGINE=innodb;
--#
-- source: t/opt_hints_join_order.test:411
CREATE TABLE t3
(
  f1 VARCHAR(1),
  f2 DATE,
  f3 DATETIME,
  f4 INT
) ENGINE=myisam;
--#
-- source: t/opt_hints_join_order.test:419
EXPLAIN
UPDATE   t3 AS als1
   JOIN t1 AS als2 ON (als1.f3 = als2 .f1)
     JOIN t1 AS als3 ON (als1.f1 = als3.f3)
       RIGHT OUTER JOIN t3 AS als4 ON (als1.f3 = als4.f2)
SET als1.f4 = 'eogqjvbhzodzimqahyzlktkbexkhdwxwgifikhcgblhgswxyutepc'
WHERE ('i','b') IN (SELECT f3, f1 FROM t2 WHERE f2 <> f2 AND als2.f2 IS NULL);
--#
-- source: t/opt_hints_join_order.test:430
CREATE TABLE t1(
f1 VARCHAR(1)) ENGINE=myisam;
--#
-- source: t/opt_hints_join_order.test:433
CREATE TABLE t2(
f1 VARCHAR(1),
f2 VARCHAR(1),
f3 DATETIME,
KEY(f2)) ENGINE=innodb;
--#
-- source: t/opt_hints_join_order.test:439
CREATE TABLE t3(
f1 INT,
f2 DATE,
f3 VARCHAR(1),
KEY(f3)) ENGINE=myisam;
--#
-- source: t/opt_hints_join_order.test:445
CREATE TABLE t4(
f1 VARCHAR(1),
KEY(f1)) ENGINE=innodb;
--#
-- source: t/opt_hints_join_order.test:449
INSERT INTO t4 VALUES ('x'), (NULL), ('d'), ('x'), ('u');
--#
-- source: t/opt_hints_join_order.test:452
CREATE TABLE t5(
f1 VARCHAR(1),
KEY(f1) ) ENGINE=myisam;
--#
-- source: t/opt_hints_join_order.test:455
INSERT INTO t5 VALUES  (NULL), ('s'), ('c'), ('x'), ('z');
--#
-- source: t/opt_hints_join_order.test:457
EXPLAIN UPDATE   t3 AS alias1
  JOIN t5 ON (alias1.f3 = t5.f1)
    JOIN t3 AS alias3 ON (alias1.f2 = alias3.f2 )
      RIGHT OUTER JOIN t1 ON (alias1.f3 = t1.f1)
SET alias1.f1 = -1
WHERE ( 'v', 'o' )  IN
(SELECT DISTINCT t2.f1, t2.f2 FROM t4 RIGHT OUTER JOIN t2 ON (t4.f1 = t2.f1)
 WHERE t2.f3 BETWEEN '2001-10-04' AND '2003-05-15');
--#
-- source: t/opt_hints_join_order.test:468
CREATE TABLE t1 (
  f1 INT(11) DEFAULT NULL,
  f3 VARCHAR(1) DEFAULT NULL,
  f2 INT(11) DEFAULT NULL,
  KEY (f1)
) ENGINE=MyISAM;
--#
-- source: t/opt_hints_join_order.test:475
CREATE TABLE t2(
  f1 INT(11) DEFAULT NULL
) ENGINE=MyISAM;
--#
-- source: t/opt_hints_join_order.test:479
CREATE TABLE t3 (
  f1 VARCHAR(1) DEFAULT NULL,
  f2 VARCHAR(1) DEFAULT NULL,
  KEY (f2)
) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:486
EXPLAIN UPDATE  
  t1 AS ta1 JOIN t1 AS ta2 ON ta1.f1 = ta2.f1 RIGHT JOIN t2 ON (ta1.f1 = t2.f1)
SET ta1.f2 = '', ta2.f3 = ''
WHERE ('n', 'r') IN (SELECT f2, f1 FROM t3 WHERE f1 <> f2 XOR ta2.f3 IS NULL);
--#
-- source: t/opt_hints_join_order.test:494
CREATE TABLE t2(f1 VARCHAR(255) DEFAULT NULL, f2 INT(11) DEFAULT NULL,
  KEY (f1), KEY (f2)) charset latin1 ENGINE=MyISAM;
--#
-- source: t/opt_hints_join_order.test:497
CREATE TABLE t4(f1 INT(11) DEFAULT NULL, f2 INT(11) DEFAULT NULL, KEY (f1))
charset latin1 ENGINE=MyISAM;
--#
-- source: t/opt_hints_join_order.test:499
CREATE TABLE t5(f1 INT(11) NOT NULL AUTO_INCREMENT, f2 INT(11) DEFAULT NULL, PRIMARY KEY (f1))
charset latin1 ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:501
CREATE TABLE t6(f1 INT(11) NOT NULL AUTO_INCREMENT, PRIMARY KEY (f1))
charset latin1 ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:503
CREATE TABLE t7 (f1 VARCHAR(255) DEFAULT NULL)
charset latin1 ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:506
CREATE TABLE t10(f1 INT(11) NOT NULL AUTO_INCREMENT,f2 INT(11) DEFAULT NULL,f3 VARCHAR(10) DEFAULT NULL,
  PRIMARY KEY (f1),KEY (f2),KEY (f3)) charset latin1 ENGINE=MyISAM;
--#
-- source: t/opt_hints_join_order.test:509
CREATE TABLE t11(f1 INT(11) DEFAULT NULL,f2 VARCHAR(10) DEFAULT NULL,
  KEY (f1),KEY (f2)) charset latin1 ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:532
CREATE TABLE t1 (f1 VARCHAR(255) DEFAULT NULL, f2 VARCHAR(255) DEFAULT NULL,
  KEY (f1), KEY (f2)) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:535
CREATE TABLE t2(f1 VARCHAR(255) DEFAULT NULL, f2 INT(11) DEFAULT NULL,
  KEY (f1), KEY (f2)) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:538
CREATE TABLE t3(
  f1 INT(11) NOT NULL AUTO_INCREMENT, f2 VARCHAR(255) DEFAULT NULL,
  PRIMARY KEY (f1), KEY (f2)) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:542
CREATE TABLE t4(f1 INT(11) DEFAULT NULL, f2 INT(11) DEFAULT NULL, KEY (f1)) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:543
CREATE TABLE t6(f1 INT(11) NOT NULL AUTO_INCREMENT, PRIMARY KEY (f1)) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:544
CREATE TABLE t7 (f1 VARCHAR(255) DEFAULT NULL) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:546
CREATE TABLE t10(f1 INT(11) NOT NULL AUTO_INCREMENT,f2 INT(11) DEFAULT NULL,f3 VARCHAR(10) DEFAULT NULL,
  PRIMARY KEY (f1),KEY (f2),KEY (f3)) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:569
CREATE TABLE t1 (
f1 int(11) NOT NULL AUTO_INCREMENT,
f2 int(11) DEFAULT NULL,
f3 int(11) DEFAULT NULL,
PRIMARY KEY (f1),
KEY f2 (f2))
ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
--#
-- source: t/opt_hints_join_order.test:577
CREATE TABLE t2 (
f1 int(11) NOT NULL AUTO_INCREMENT,
f2 int(11) DEFAULT NULL,
f3 int(11) DEFAULT NULL,
PRIMARY KEY (f1),
KEY f2 (f2))
ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
--#
-- source: t/opt_hints_join_order.test:585
EXPLAIN SELECT   alias2.f3 AS field1
  FROM ( SELECT * FROM t1 ) AS alias1 JOIN ( SELECT * FROM t2 ) AS alias2
    ON alias1.f2 = alias2.f3
WHERE alias2.f2 IS NULL HAVING (field1 != 3 AND field1 >= 8);
--#
-- source: t/opt_hints_join_order.test:595
CREATE TABLE t1
(
  f1 int(11) NOT NULL AUTO_INCREMENT,
  f2 INT(11) DEFAULT NULL,
  PRIMARY KEY (f1)
);
--#
-- source: t/opt_hints_join_order.test:602
CREATE TABLE t2
(
  f1 int(11) NOT NULL AUTO_INCREMENT,
  f2 INT(11) DEFAULT NULL,
  PRIMARY KEY (f1),
  KEY (f2)
);
--#
-- source: t/opt_hints_join_order.test:610
EXPLAIN SELECT   t2.f1 FROM t1 JOIN t2 ON t1.f1 = t2.f2
  WHERE (t1.f2 > 5 AND t1.f1 <= 5);
--#
-- source: t/opt_hints_join_order.test:629
CREATE TABLE t1
(
  f1 INT(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (f1)
) ENGINE=InnoDB;
--#
-- source: t/opt_hints_join_order.test:635
CREATE TABLE t2
(
  f1 VARCHAR(1) DEFAULT NULL
) ENGINE=MyISAM;
--#
-- source: t/opt_hints_join_order.test:640
CREATE TABLE t3
(
  f1 VARCHAR(1) DEFAULT NULL
) ENGINE=MyISAM;
--#
-- source: t/opt_hints_join_order.test:645
EXPLAIN SELECT   t1.f1 FROM t1, t2
WHERE t2.f1 IN (SELECT t3.f1 FROM t3) AND t1.f1 = 183;
--#
-- source: t/opt_hints_join_order.test:654
CREATE TABLE t1(f1 INT(11) NOT NULL);
--#
-- source: t/opt_hints_join_order.test:657
CREATE TABLE t2
(
  f1 INT(11) NOT NULL AUTO_INCREMENT,
  f2 INT(11) DEFAULT NULL,
  PRIMARY KEY (f1),
  KEY (f2)
);
--#
-- source: t/opt_hints_join_order.test:664
INSERT INTO t2 VALUES (1, 7), (2, 1), (4, 7);
--#
-- source: t/opt_hints_join_order.test:666
CREATE TABLE t4(f1 INT DEFAULT NULL);
--#
-- source: t/opt_hints_join_order.test:669
ANALYZE TABLE t1, t2, t4;
--#
-- source: t/opt_hints_join_order.test:672
SELECT
COUNT(*) FROM t1 JOIN t2 AS ta3 JOIN t2 AS ta4
WHERE ta4.f1 IN (SELECT   f1 FROM t4) AND
      ta3.f2 IN (SELECT   f2 FROM t2);
--#
-- source: t/opt_hints_join_order.test:710
DROP TABLE t1, t2, t4;
--#
-- source: t/opt_hints_lowercase.test:8
INSERT INTO t1 VALUES
(1,1),(2,2),(3,3);
--#
-- source: t/opt_hints_lowercase.test:11
CREATE TABLE T1 (f1 INT NOT NULL, f2 INT, f3 VARCHAR(32),
                PRIMARY KEY(f1), KEY f2_idx(f1), KEY f3_idx(f3));
--#
-- source: t/opt_hints_lowercase.test:13
INSERT INTO T1 VALUES
(1, 1, 'qwerty'), (2, 1, 'ytrewq'),
(3, 2, 'uiop'), (4, 2, 'poiu'), (5, 2, 'lkjh'),
(6, 2, 'uiop'), (7, 2, 'poiu'), (8, 2, 'lkjh'),
(9, 2, 'uiop'), (10, 2, 'poiu'), (11, 2, 'lkjh'),
(12, 2, 'uiop'), (13, 2, 'poiu'), (14, 2, 'lkjh');
--#
-- source: t/opt_hints_lowercase.test:19
INSERT INTO T1 SELECT f1 + 20, f2, f3 FROM T1;
--#
-- source: t/opt_hints_lowercase.test:20
INSERT INTO T1 SELECT f1 + 40, f2, f3 FROM T1;
--#
-- source: t/opt_hints_lowercase.test:23
ANALYZE TABLE T1;
--#
-- source: t/opt_hints_lowercase.test:25
EXPLAIN SELECT   * FROM t1 t1, T1 T1 WHERE T1.f1 between 1 and 3
AND t1.f2 = T1.f2;
--#
-- source: t/opt_hints_lowercase.test:30
DROP TABLE t1, T1;
--#
-- source: t/opt_hints_pfs.test:24
SELECT * FROM t1, t2;
--#
-- source: t/opt_hints_pfs.test:48
SELECT * FROM t2, t1;
--#
-- source: t/optimize_table.test:5
CREATE USER 'user01'@'localhost' IDENTIFIED BY '';
--#
-- source: t/optimize_table.test:6
CREATE DATABASE test01;
--#
-- source: t/optimize_table.test:7
CREATE TABLE test01.tbl01 (id int primary key, a varchar(100));
--#
-- source: t/optimize_table.test:8
INSERT INTO test01.tbl01 SET id = 1, a = "xyz";
--#
-- source: t/optimize_table.test:11
SELECT COUNT(*)=1 FROM mysql.global_grants WHERE USER='root' AND priv='OPTIMIZE_LOCAL_TABLE';
--#
-- source: t/optimize_table.test:14
OPTIMIZE LOCAL TABLE test01.tbl01;
--#
-- source: t/optimize_table.test:15
OPTIMIZE NO_WRITE_TO_BINLOG TABLE test01.tbl01;
--#
-- source: t/optimize_table.test:18
OPTIMIZE TABLE test01.tbl01;
--#
-- source: t/optimize_table.test:40
GRANT OPTIMIZE_LOCAL_TABLE on test01.tbl01 TO 'user01'@'localhost';
--#
-- source: t/optimize_table.test:42
GRANT OPTIMIZE_LOCAL_TABLE on test01.* TO 'user01'@'localhost';
--#
-- source: t/optimize_table.test:45
GRANT OPTIMIZE_LOCAL_TABLE on *.* TO 'user01'@'localhost';
--#
-- source: t/optimize_table.test:46
SELECT COUNT(*)=1 FROM mysql.global_grants WHERE USER='user01' AND priv='OPTIMIZE_LOCAL_TABLE';
--#
-- source: t/optimize_table.test:47
SELECT COUNT(*)=1 from INFORMATION_SCHEMA.USER_PRIVILEGES WHERE GRANTEE="'user01'@'localhost'" and PRIVILEGE_TYPE ="OPTIMIZE_LOCAL_TABLE";
--#
-- source: t/optimize_table.test:62
GRANT INSERT, SELECT on test01.tbl01 TO 'user01'@'localhost';
--#
-- source: t/optimize_table.test:69
CREATE USER 'user02'@'localhost' IDENTIFIED BY '';
--#
-- source: t/optimize_table.test:71
INSERT INTO mysql.global_grants VALUES('user02', 'localhost', 'OPTIMIZE_LOCAL_TABLE', 'Y');
--#
-- source: t/optimize_table.test:73
SHOW GRANTS FOR 'user02'@'localhost';
--#
-- source: t/optimize_table.test:77
DROP DATABASE test01;
--#
-- source: t/optimize_table.test:78
DROP USER 'user01'@'localhost';
--#
-- source: t/optimize_table.test:79
DROP USER 'user02'@'localhost';
--#
-- source: t/optimizer_bug12837084.test:11
CREATE TABLE t1 (
  col_varchar_1024_utf8_key varchar(1024),
  pk int,
  col_int_key int,
  col_int int,
  PRIMARY KEY (pk),
  KEY col_varchar_1024_utf8_key (col_varchar_1024_utf8_key(333)),
  KEY col_int_key (col_int_key)
) charset latin1;
--#
-- source: t/optimizer_bug12837084.test:21
INSERT INTO t1 VALUES
('pvg',1,5,773586944),('akl',2,NULL,NULL),('from',3,NULL,8),
('qmx',4,4,-693436416),('p',5,3,5),('want',6,-34930688,-1647247360),
('q',19,6,-805896192),('kov',20,7,NULL),('d',21,NULL,1752498176);
--#
-- source: t/optimizer_bug12837084.test:30
CREATE TABLE t2 (
  col_varchar_1024_utf8_key varchar(1024),
  col_int int,
  col_int_key int,
  pk int,
  PRIMARY KEY (pk),
  KEY col_varchar_1024_utf8_key (col_varchar_1024_utf8_key(255)),
  KEY col_int_key (col_int_key)
) charset latin1;
--#
-- source: t/optimizer_bug12837084.test:40
INSERT INTO t2 VALUES
('he',1,NULL,1),('y',551288832,NULL,2),('uac',NULL,166789120,3),
('jhu',-1002176512,NULL,4),('t',NULL,5,5),('z',1017970688,NULL,6),
('jnp',8,NULL,7),('up',-1243742208,-857014272,8),('q',8,NULL,9),
('hqn',NULL,0,10),('afk',5,NULL,11),('e',9,0,12),('noq',NULL,-239075328,13),
('they',7,NULL,14),('slb',NULL,NULL,15),('cxh',2,-599130112,16),
('it\'s',0,1571749888,17),('acx',8,-1055457280,18),('out',NULL,NULL,19),
('a',-1747648512,1182400512,20),('we',NULL,NULL,21),('I',NULL,1886846976,22),
('y',9,8,23),('something',8,NULL,24),('s',-738590720,NULL,25);
--#
-- source: t/optimizer_bug12837084.test:51
CREATE TABLE t3 (
  col_varchar_1024_utf8 varchar(1024),
  pk int,
  col_varchar_1024_latin1_key varchar(1024),
  col_varchar_1024_utf8_key varchar(1024),
  col_int int,
  PRIMARY KEY (pk),
  KEY col_varchar_1024_latin1_key (col_varchar_1024_latin1_key(1000)),
  KEY col_varchar_1024_utf8_key (col_varchar_1024_utf8_key(333))
) charset latin1;
--#
-- source: t/optimizer_bug12837084.test:63
INSERT INTO t3 VALUES
('nxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbrfmfnhqbgdorlshvmcbgmwjtvabjjujnpejevaahvattzdoyrcdhuopipfrnremgvkixcqhhyqbvwgfkedhkhjrjxdfzwywvlihysszxioksqoxhrnhleorevadbmkdkrcuaecfgwhjbltrmamphyfcrwgwrwcopcjzztsuacxcbmcjtkwdljofrqckbcqwgjrxqmmofrexhnjytqcakutgjwrfxaubfwnewarkbvecqyepiqbsbdapsjdsdvjgvbozrvbwdudngkxhaawixfsvgbevpmivovfajydafkbaahbozvylysfqpgtnaojrnrhfifbrlohyzqsigsnoqayhhwlstorvogfjznkssvkpsjtycgstwenmcsyuoavfraswnqjmdamsvghmzsvzxsjbaamjlmsaihmuckfniwlqadutvnqaskdgfviojrymdxncdfuka',1,'knxgvcphmpqaonbf','dknx',1108148224),
('ftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjiv',2,'lftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqg','was',1),
('u',3,'r','l',-1089929216),
('so',4,'qliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefel','see',8),
('could',5,'oh','had',5),
('i',6,'v','zpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbr',8),
('lnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbrfmfnhqbgdorlshvmcbgmwjtvabjjujnpejevaahvattzdoyrcdhuopipfrnremgvkixcqhhyqbvwgfkedhkhjrjxdfzwywvlihysszxioksqoxhrnhleorevadbmkdkrcuaecfgwhjbltrmamphyfcrwgwrwcopcjzztsuacxcbmcjtkwdljofrqckbcqwgjrxqmmofrexhnjytqcakutgjwrfxaubfwnewarkbvecqyepiqbsbda',7,'olnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbrfmfnhqbgdorlshvmcbgmwjtvabjjujnpejevaahvattzdoyrcdhuopipfrnremgvkixcqhhyqbvwgfkedhkhjrjxdfzwywvlihysszx','l',-813367296),
('jkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoow',8,'ok','tcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurw',3),
('m',9,'b','they',NULL),
('a',10,'up','z',NULL),
('ok',11,'yjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbrfmfnhqbgdorlshvmcbgmwjtvabjjujnpejevaahvattzdoyrcdhuopipfrnremgvkixcqhhyqbvwgfkedhkhjrjxdfzwywvlihysszxioksqoxhrnhleorevadbmkdkrcuaecfgwhjbltrmamphyfcrwgwrwcopcjzztsuacxcbmcjtkwdljofrqckbcqwgjrxqmmofrexhnjytqcakutgjwrfxaubfwnewarkbvecqyepiqbsbdapsjdsdvjgvbozrvbwdudngkxhaawixfsvgbevpmivovfajydafkbaahb','if',66322432),
('y',12,'okay','q',9),
('but',13,'hshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbrfmfnhqbgdorlshvmcbgmwjtvabjjujnpejevaahvattzdoyrcdhuopipfrnremgvkixcqhhyqbvwgfkedhkhjrjxdfzwywvlihysszxioksqoxhrnhleorevadbmkdkrcuaecfgwhjbltrmamphyfcrwgwrwcopcjzztsuacxcbmcjtkwdljofrqckbcqwgjrxqmmofrexhnjytqcakutgjwrfxaubfwnewarkbvecqyepi','ichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixat',NULL),
('had',14,'v','z',0),
('bvjichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvn',15,'time','why',-2018770944),
('a',16,'her','w',7),
('want',17,'v','some',-1528823808),
('about',18,'why','who',NULL),
('a',19,'psuoqenwelutabvjichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbrfmfnhqbgdorlshvmcbgmwjtvabjjujnpejevaahvattzdoyrcdhuopipfrnremgvkixcqhhyqbvwgfkedhkhjrjxdfzwywvlihysszxioksqoxhrnhleorevadbmkdkrcuaecfgwhjbltrmamphyfcrwgwrwcopcjzztsuacxcbmcjtkwdljofrqckbcqwgjrxqmmofrexhnjytqcakutgjwrfxaubfwnewarkbvecqyepiqbsbdapsjdsdvjgvbozrvbwdudngkxhaawixfsvgbevpmivovfajydafkbaahbozvylysfqpgtnaojrnrhfifbrlohyzqsigsnoqayhhwlstorvogfjznkssvkpsjtycgstwenmcsyuoavfraswnqjmdamsvghmzsvzxsjbaamjlmsaihmuckfniwlqadutvnqaskdgfviojrymdxncdfu','v',3),
('mpsuoqenwelutabvjichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbrfmfnhqbgdorlshvmcbgmwjtva',20,'and','l',3),
('l',21,'fijtmpsuoqenwelutabvjichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwa','cfijtmpsuoqenwelutabvjichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbrfmfnhqbgdorlshvmcbgmwjtvabjjujnpejevaahvattzdoyrcdhuopipfrnremgvkixcqhhyqbv',NULL),
('t',22,'v','vepbcfijtmpsuoqenwelutabvjichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmr',5),
('now',23,'g','pvepbcfijtmpsuoqenwelutabvjichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijakdamsoypzzxqbrfmfnhqbgdorlshvmcbgmwjtvabjjujnpejevaahvattzdoyrcdhuopipfrnremgvkixcqhhyqbvwgfkedhkhjrjxdfzwywvlihysszxioksqoxhrnhleorevadbmkdkrcuaecfgwhjbltrmamphyfcrwgwrwcopcj',9),
('but',24,'she','raipvepbcfijtmpsuoqenwelutabvjichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuefelliurrvammkoccwmvylaklfxgtixathpmbsskijak',183435264),
('f',25,'tell','jklraipvepbcfijtmpsuoqenwelutabvjichshabyjiwigxtcjkwolnpzpqqliiallftdknxgvcphmpqaonbfzieqxojejpeczjlegpbjslbjgddasliaxqggoqfrayeltrtcrqmzhtdajxoghfkaednrrxurwywioedopoaustgjlgyzxseruuacohiozwaftycyjssvankmscsfutyetviwdwtlklkdplnlqopuhhtlmrmgisrjcjhuxxgtrqwrxgvjxusjijbjxjrsikxkkbbaygadwuaxkrouxnaqtfgggajlrchukvngoowwcsjmnrrlnkqkafkbejqgkjvsgqhqnbxuelqjbiwbpcxghjfdlhisvvhwxjivbuzbwrvqcwakbkyccxhyonqacaqzsycfjgpnactzkdcxyocultkiongrlquublljcidfrtpxkwapsldhpmbpnlweejkvixatntevuggxutjtuylrlkrutpyxmggkrmhsiwgkvdwyqouuef',NULL);
--#
-- source: t/optimizer_bug12837084.test:89
OPTIMIZE TABLE t3;
--#
-- source: t/optimizer_bug12837084.test:91
CREATE TABLE t4 (
  pk int,
  PRIMARY KEY (pk)
);
--#
-- source: t/optimizer_bug12837084.test:96
SELECT a2.col_int AS f1,a1.pk AS f2,a1.col_int_key AS f3
FROM
( 
   t2 AS a2
   RIGHT JOIN
   (  
      t3 AS a3
      LEFT JOIN
      (
         t4 AS a4
         LEFT OUTER JOIN
         t2 AS a5
         ON a4.pk = a5.col_int_key
      )
      ON a3.pk = a4.pk
   )
   ON a2.pk = a3.pk
)
LEFT JOIN
t1 AS a1
ON a1.col_varchar_1024_utf8_key = a2.col_varchar_1024_utf8_key
WHERE (a3.col_int > 7 AND a1.col_int = 8)
ORDER BY f1,f2,f3 DESC;
--#
-- source: t/optimizer_debug_sync.test:13
CREATE TABLE t(i INT NOT NULL PRIMARY KEY, f INT) ENGINE = InnoDB;
--#
-- source: t/optimizer_debug_sync.test:14
INSERT INTO t VALUES (1,1),(2,2);
--#
-- source: t/optimizer_debug_sync.test:17
UPDATE t SET f=100 WHERE i=2;
--#
-- source: t/optimizer_debug_sync.test:21
set optimizer_switch='semijoin=off,subquery_materialization_cost_based=off';
--#
-- source: t/optimizer_debug_sync.test:23
SET DEBUG_SYNC='before_index_end_in_subselect WAIT_FOR callit';
--#
-- source: t/optimizer_debug_sync.test:41
SELECT COUNT(*) = 2 FROM information_schema.processlist 
  WHERE state = 'Optimizing' and info = 'SELECT MAX(i) FROM t FOR UPDATE';
--#
-- source: t/optimizer_debug_sync.test:45
SET DEBUG_SYNC='now SIGNAL callit';
--#
-- source: t/optimizer_switch.test:11
select @@optimizer_switch;
--#
-- source: t/optimizer_switch.test:13
set optimizer_switch='default';
--#
-- source: t/optimizer_switch.test:29
set optimizer_switch='semijoin=off,materialization=off';
--#
-- source: t/optimizer_switch.test:34
set optimizer_switch='materialization=off,semijoin=off';
--#
-- source: t/optimizer_switch.test:39
set optimizer_switch='semijoin=off,materialization=off,loosescan=off';
--#
-- source: t/optimizer_switch.test:44
set optimizer_switch='semijoin=off,loosescan=off';
--#
-- source: t/optimizer_switch.test:49
set optimizer_switch='materialization=off,loosescan=off';
--#
-- source: t/optimizer_switch.test:57
create table t1 (a1 char(8), a2 char(8));
--#
-- source: t/optimizer_switch.test:58
create table t2 (b1 char(8), b2 char(8));
--#
-- source: t/optimizer_switch.test:60
insert into t1 values ('1 - 00', '2 - 00');
--#
-- source: t/optimizer_switch.test:61
insert into t1 values ('1 - 01', '2 - 01');
--#
-- source: t/optimizer_switch.test:62
insert into t1 values ('1 - 02', '2 - 02');
--#
-- source: t/optimizer_switch.test:64
insert into t2 values ('1 - 01', '2 - 01');
--#
-- source: t/optimizer_switch.test:66
insert into t2 values ('1 - 02', '2 - 02');
--#
-- source: t/optimizer_switch.test:68
insert into t2 values ('1 - 03', '2 - 03');
--#
-- source: t/optimizer_switch.test:70
set @@optimizer_switch="semijoin=off";
--#
-- source: t/optimizer_switch.test:71
prepare st1 from
"select * from t1 where (a1, a2) in (select b1, min(b2) from t2 where b1 > '0' group by b1)";
--#
-- source: t/optimizer_switch.test:73
set @@optimizer_switch="semijoin=on,materialization=off";
--#
-- source: t/optimizer_switch.test:74
execute st1;
--#
-- source: t/optimizer_switch.test:75
set @@optimizer_switch="semijoin=off,materialization=on";
--#
-- source: t/optimizer_switch.test:79
set @@optimizer_switch="materialization=off";
--#
-- source: t/optimizer_switch.test:94
SET SESSION optimizer_switch = 'default,semijoin=off';
--#
-- source: t/optimizer_switch.test:98
CREATE PROCEDURE p1 () BEGIN SELECT f1 FROM t1 WHERE f1 IN (SELECT f1 FROM t2); END|
delimiter ;|
CALL p1;
ALTER TABLE t2 CHANGE COLUMN f1 my_column INT;
CALL p1;
DROP PROCEDURE p1;
--echo 
ALTER TABLE t2 CHANGE COLUMN my_column f1 INT;

SET SESSION optimizer_switch = 'semijoin=on';
delimiter;
--#
-- source: t/optimizer_switch.test:110
CREATE PROCEDURE p1 () BEGIN SELECT f1 FROM t1 WHERE f1 IN (SELECT f1 FROM t2); END|
delimiter ;|
CALL p1;
ALTER TABLE t2 CHANGE COLUMN f1 my_column INT;
CALL p1;
DROP PROCEDURE p1;
DROP TABLE t1, t2;
SET SESSION optimizer_switch = 'default';


--echo 
--echo 
--echo 
--echo 

--disable_warnings
DROP TABLE IF EXISTS t1, t2;
DROP VIEW IF EXISTS v1;
DROP PROCEDURE IF EXISTS p1;
--enable_warnings

CREATE TABLE t1 ( f1 int );
CREATE TABLE t2 ( f1 int );

insert into t2 values (5), (7);

CREATE OR REPLACE VIEW v1 AS SELECT * FROM t1 LIMIT 2;

create procedure p1() 
select COUNT(*) 
FROM v1 WHERE f1 IN 
(SELECT f1 FROM t2 WHERE f1 = ANY (SELECT f1 FROM v1));

SET SESSION optimizer_switch = 'semijoin=on';
CALL p1();
SET SESSION optimizer_switch = 'semijoin=off';
CALL p1();

drop table t1, t2;
drop view v1;
drop procedure p1;

set SESSION optimizer_switch='default';

--echo 

--echo 
--echo 
--echo 

CREATE TABLE it (
  id INT NOT NULL,
  expr_key INT NOT NULL,
  expr_nokey INT NOT NULL,
  expr_padder INT DEFAULT NULL,
  KEY expr_key(expr_key)
);
INSERT INTO it VALUES (135,218264606,218264606,100);
INSERT INTO it VALUES (201,810783319,810783319,200);
CREATE TABLE ot (
  id INT NOT NULL,
  expr_key INT NOT NULL,
  expr_nokey INT NOT NULL,
  KEY expr_key(expr_key)
);
delimiter;
--#
-- source: t/order_by_limit.test:10
CREATE TABLE t1 (
  pk INT PRIMARY KEY AUTO_INCREMENT,
  i INT,
  j INT,
  INDEX (i),
  INDEX (j)
);
--#
-- source: t/order_by_limit.test:18
INSERT INTO t1 (i,j) VALUES (1,1);
--#
-- source: t/order_by_limit.test:21
set @d=1;
--#
-- source: t/order_by_limit.test:44
CREATE TABLE t1 (
  pk INTEGER PRIMARY KEY,
  i1 INTEGER NOT NULL,
  i2 INTEGER NOT NULL,
  INDEX k1 (i1),
  INDEX k2 (i1,i2)
) ENGINE=InnoDB;
--#
-- source: t/order_by_limit.test:52
INSERT INTO t1
SELECT a0.i0 + 10*a1.i0 + 100*a0.i0 + 1000*a1.i0,
       (a0.i0 + 10*a1.i0 + 100*a0.i0 + 1000*a1.i0) % 1000,
       (a0.i0 + 10*a1.i0 + 100*a0.i0 + 1000*a1.i0) % 1000
FROM t0 AS a0, t0 AS a1;
--#
-- source: t/order_by_limit.test:58
CREATE TABLE t2 (
  pk INTEGER PRIMARY KEY,
  i1 INTEGER NOT NULL,
  INDEX k1 (i1)
) ENGINE=InnoDB;
--#
-- source: t/order_by_limit.test:64
INSERT INTO t2
SELECT a0.i0 + 10*a1.i0 + 100*a0.i0 + 1000*a1.i0,
              (a0.i0 + 10*a1.i0 + 100*a0.i0 + 1000*a1.i0) % 500
  FROM t0 AS a0, t0 AS a1;
--#
-- source: t/order_by_limit.test:74
SELECT * FROM t1 STRAIGHT_JOIN t2 ON t1.i1=t2.i1
WHERE t1.pk > 7000 and t1.i1 > 2
ORDER BY t1.i1 LIMIT 2;
--#
-- source: t/order_by_limit.test:84
SELECT * FROM t1 STRAIGHT_JOIN t2 ON t1.i1=t2.i1
WHERE t1.pk > 7000 and t1.i1 > 2
ORDER BY t1.i1 LIMIT 5;
--#
-- source: t/order_by_limit.test:96
SELECT * FROM t1 STRAIGHT_JOIN t2 ON t1.i1=t2.i1
WHERE t1.pk > 7000 and t1.i1 > 800
ORDER BY t1.i1 LIMIT 5;
--#
-- source: t/order_by_limit.test:109
SELECT * FROM t1 STRAIGHT_JOIN t2 ON t1.i1=t2.i1
WHERE t1.pk > 7000 ORDER BY t1.i1 LIMIT 5;
--#
-- source: t/order_by_limit.test:118
SELECT * FROM t1 STRAIGHT_JOIN t2 ON t1.i1=t2.i1
WHERE t1.pk > 1000 ORDER BY t1.i1 LIMIT 5;
--#
-- source: t/order_by_limit.test:128
SELECT t1.i1,t1.i2 FROM t1 STRAIGHT_JOIN t2 ON t1.i1=t2.i1 
WHERE t1.pk > 100 ORDER BY t1.i1 LIMIT 5;
--#
-- source: t/order_by_limit.test:138
SELECT * FROM t1 STRAIGHT_JOIN t2 ON t1.i1=t2.i1
WHERE t1.pk > 7000 and t2.pk = 100 ORDER BY t1.i1 LIMIT 5;
--#
-- source: t/order_by_limit.test:148
INSERT INTO t2
SELECT a0.i0 + 10*a1.i0 + 100*a0.i0 + 1000*a1.i0 + 1,
              (a0.i0 + 10*a1.i0 + 100*a0.i0 + 1000*a1.i0) % 500
  FROM t0 AS a0, t0 AS a1;
--#
-- source: t/order_by_limit.test:168
SELECT * FROM t1 FORCE INDEX FOR ORDER BY (k2) STRAIGHT_JOIN t2 ON
t1.i1=t2.i1 WHERE t1.pk > 7000 ORDER BY t1.i1 LIMIT 5;
--#
-- source: t/order_by_limit.test:183
CREATE TABLE t1 (
  pk int(11) NOT NULL,
  col_int int(11),
  col_varchar_key varchar(20),
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key),
  KEY col_varchar_key_2 (col_varchar_key(5))
);
--#
-- source: t/order_by_limit.test:194
INSERT INTO t1 VALUES (1,2,'t'), (2,5,'efqsdksj'),
       (3,NULL,'fqsdksjijcs'),(4,8,'qsdksjijc'),
       (5,40,NULL),(6,3,'dkz'),(7,2,NULL),
       (8,3,'dks'),(9,0,'ksjijcsz'),
       (10,84,'sjijcszxwbjj');
--#
-- source: t/order_by_limit.test:201
SELECT DISTINCT col_int
FROM t1
WHERE col_varchar_key <> 'c'
   OR col_varchar_key > 'w'
ORDER BY col_varchar_key
LIMIT 100;
--#
-- source: t/order_by_limit.test:209
SET @@SESSION.sql_mode='NO_ENGINE_SUBSTITUTION';
--#
-- source: t/order_by_limit.test:220
CREATE TABLE t1 (
  col_int_unique INT DEFAULT NULL,
  col_int_key INT DEFAULT NULL,
  UNIQUE KEY col_int_unique (col_int_unique),
  KEY col_int_key (col_int_key)
);
--#
-- source: t/order_by_limit.test:227
INSERT INTO t1 VALUES (49,49), (9,7), (0,1), (2,42);
--#
-- source: t/order_by_limit.test:229
CREATE TABLE t2 (
  col_int_unique INT DEFAULT NULL,
  pk INT NOT NULL,
  PRIMARY KEY (pk),
  UNIQUE KEY col_int_unique (col_int_unique)
);
--#
-- source: t/order_by_limit.test:236
INSERT INTO t2 VALUES (2,8), (5,2), (6,1);
--#
-- source: t/order_by_limit.test:239
EXPLAIN
SELECT STRAIGHT_JOIN t1.col_int_key AS field1
FROM t1 JOIN t2
  ON t2.pk = t1.col_int_unique OR
     t2.col_int_unique = t1.col_int_key
ORDER BY field1 LIMIT 2;
--#
-- source: t/order_by_limit.test:253
CREATE TABLE t (id BIGINT NOT NULL, other_id BIGINT NOT NULL,
 covered_column VARCHAR(50) NOT NULL, non_covered_column VARCHAR(50) NOT NULL,
 PRIMARY KEY (id),
 INDEX index_other_id_covered_column (other_id, covered_column));
--#
-- source: t/order_by_limit.test:266
SET
  optimizer_trace = "enabled=on",
  optimizer_trace_max_mem_size = 1000000,
  end_markers_in_json = ON;
--#
-- source: t/order_by_limit.test:274
SET optimizer_switch = "prefer_ordering_index=on";
--#
-- source: t/order_by_limit.test:276
EXPLAIN SELECT non_covered_column FROM t WHERE other_id > 3 ORDER BY id ASC LIMIT 2;
--#
-- source: t/order_by_limit.test:278
SELECT (trace LIKE '%"plan_changed": true%') AS should_be_1 FROM information_schema.optimizer_trace;
--#
-- source: t/order_by_limit.test:281
SET optimizer_switch = "prefer_ordering_index=off";
--#
-- source: t/order_by_limit.test:284
SELECT (trace LIKE '%"plan_changed": true%') AS should_be_0 FROM information_schema.optimizer_trace;
--#
-- source: t/order_by_limit.test:318
EXPLAIN SELECT non_covered_column FROM t WHERE id > 8 GROUP BY other_id LIMIT 1;
--#
-- source: t/order_by_limit.test:330
EXPLAIN SELECT non_covered_column FROM t WHERE id > 8 GROUP BY id LIMIT 1;
--#
-- source: t/order_by_limit.test:353
CREATE TABLE p (
  pid int unsigned NOT NULL AUTO_INCREMENT,
  cid int unsigned NOT NULL,
  pl char(255) DEFAULT '',
  PRIMARY KEY (pid),
  KEY cid (cid)
);
--#
-- source: t/order_by_limit.test:360
INSERT INTO p (cid) VALUES (1), (2), (3), (4), (5), (6), (7), (8);
--#
-- source: t/order_by_limit.test:361
INSERT INTO p (cid) SELECT 1 FROM p;
--#
-- source: t/order_by_limit.test:362
INSERT INTO p (cid) SELECT 2 FROM p;
--#
-- source: t/order_by_limit.test:363
INSERT INTO p (cid) SELECT 3 FROM p;
--#
-- source: t/order_by_limit.test:364
INSERT INTO p (cid) SELECT 4 FROM p;
--#
-- source: t/order_by_limit.test:365
INSERT INTO p (cid) SELECT 5 FROM p;
--#
-- source: t/order_by_limit.test:367
ANALYZE TABLE p;
--#
-- source: t/order_by_limit.test:376
SET @client_id = 4;
--#
-- source: t/order_by_limit.test:377
EXECUTE pse USING @client_id;
--#
-- source: t/order_by_limit.test:378
EXECUTE ps USING @client_id;
--#
-- source: t/order_by_limit.test:381
DEALLOCATE PREPARE pse;
--#
-- source: t/order_by_limit.test:383
SET @@optimizer_switch="prefer_ordering_index=off";
--#
-- source: t/order_by_limit.test:396
SET optimizer_switch = DEFAULT;
--#
-- source: t/order_by_limit.test:402
CREATE TABLE t (x INTEGER PRIMARY KEY, y INTEGER);
--#
-- source: t/order_by_limit.test:404
SELECT * FROM t ORDER BY x LIMIT 18446744073709551614;
--#
-- source: t/order_by_limit.test:411
CREATE TABLE test (
a bigint NOT NULL AUTO_INCREMENT,
b int not null,
c date NOT NULL,
d int NOT NULL,
PRIMARY KEY (a),
KEY ix_ordered_date (c,a)
);
--#
-- source: t/order_by_sortkey.test:9
CREATE TABLE t1(
  f0 int auto_increment PRIMARY KEY,
  f1 int,
  f2 varchar(200)
) charset latin1;
--#
-- source: t/order_by_sortkey.test:15
INSERT INTO t1(f1, f2) VALUES 
(0,"0"),(1,"1"),(2,"2"),(3,"3"),(4,"4"),(5,"5"),
(6,"6"),(7,"7"),(8,"8"),(9,"9"),(10,"10"),
(11,"11"),(12,"12"),(13,"13"),(14,"14"),(15,"15"),
(16,"16"),(17,"17"),(18,"18"),(19,"19"),(20,"20"),
(21,"21"),(22,"22"),(23,"23"),(24,"24"),(25,"25"),
(26,"26"),(27,"27"),(28,"28"),(29,"29"),(30,"30"),
(31,"31"),(32,"32"),(33,"33"),(34,"34"),(35,"35"),
(36,"36"),(37,"37"),(38,"38"),(39,"39"),(40,"40"),
(41,"41"),(42,"42"),(43,"43"),(44,"44"),(45,"45"),
(46,"46"),(47,"47"),(48,"48"),(49,"49"),(50,"50"),
(51,"51"),(52,"52"),(53,"53"),(54,"54"),(55,"55"),
(56,"56"),(57,"57"),(58,"58"),(59,"59"),(60,"60"),
(61,"61"),(62,"62"),(63,"63"),(64,"64"),(65,"65"),
(66,"66"),(67,"67"),(68,"68"),(69,"69"),(70,"70"),
(71,"71"),(72,"72"),(73,"73"),(74,"74"),(75,"75"),
(76,"76"),(77,"77"),(78,"78"),(79,"79"),(80,"80"),
(81,"81"),(82,"82"),(83,"83"),(84,"84"),(85,"85"),
(86,"86"),(87,"87"),(88,"88"),(89,"89"),(90,"90"),
(91,"91"),(92,"92"),(93,"93"),(94,"94"),(95,"95"),
(96,"96"),(97,"97"),(98,"98"),(99,"99");
--#
-- source: t/order_by_sortkey.test:37
CREATE TEMPORARY TABLE tmp (f1 int, f2 varchar(20)) charset latin1;
--#
-- source: t/order_by_sortkey.test:38
INSERT INTO tmp SELECT f1,f2 FROM t1;
--#
-- source: t/order_by_sortkey.test:39
INSERT INTO t1(f1,f2) SELECT * FROM tmp;
--#
-- source: t/order_by_sortkey.test:55
set sort_buffer_size= 32768;
--#
-- source: t/order_by_sortkey.test:60
SELECT * FROM t1 ORDER BY f2,f0 LIMIT 101;
--#
-- source: t/order_by_sortkey.test:68
INSERT INTO t2 VALUES (0), (0);
--#
-- source: t/order_by_sortkey.test:69
SELECT * FROM t2 where f1 =
(SELECT f2 from t1 where t1.f1 = t2.f1 ORDER BY f1 LIMIT 1);
--#
-- source: t/order_by_sortkey.test:74
DROP TABLE t1, t2, tmp;
--#
-- source: t/order_by_sortkey.test:79
CREATE TABLE t (
col1 INTEGER NOT NULL,
col2 BINARY(16) NOT NULL,
col3 VARCHAR(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
col4 INTEGER NOT NULL,
col5 TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
col6 BLOB,
PRIMARY KEY (col1),
UNIQUE KEY uc_key (col2, col3, col4)
);
--#
-- source: t/order_by_sortkey.test:94
SELECT t.col1, t.col2, t.col3, t.col4, t.col5, t.col6
FROM t
WHERE t.col2 IN (x'4142434445464748494a414243444546') AND
      t.col3 IN ('WRITEBACK')
ORDER BY t.col2 DESC, t.col3 DESC, t.col4 DESC
LIMIT 1;
--#
-- source: t/order_by_sortkey.test:108
CREATE TABLE t1(vc VARCHAR(20) CHARACTER SET latin1);
--#
-- source: t/order_by_sortkey.test:109
INSERT INTO t1 VALUES('2021-02-08'), ('21-02-08');
--#
-- source: t/order_by_sortkey.test:123
set @strvar = _latin1'2021-02-08';
--#
-- source: t/order_fill_sortbuf.test:13
CREATE TABLE `t1` (
  `id` int(11) NOT NULL default '0',
  `id2` int(11) NOT NULL default '0',
  `id3` int(11) NOT NULL default '0');
--#
-- source: t/order_fill_sortbuf.test:25
create table t2 select id2 from t1 order by id3;
--#
-- source: t/outfile.test:21
create table t1 (`a` blob);
--#
-- source: t/outfile.test:22
insert into t1 values("hello world"),("Hello mars"),(NULL);
--#
-- source: t/outfile.test:26
select load_file(concat(@tmpdir,"/outfile-test.1"));
--#
-- source: t/outfile.test:30
select load_file(concat(@tmpdir,"/outfile-test.2"));
--#
-- source: t/outfile.test:34
select length(load_file(concat(@tmpdir,"/outfile-test.3")));
--#
-- source: t/outfile.test:48
select load_file(concat(@tmpdir,"/outfile-test.not-exist"));
--#
-- source: t/outfile.test:58
select load_file(concat(@tmpdir,"/outfile-test.4"));
--#
-- source: t/outfile.test:85
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
FROM information_schema.schemata LIMIT 0, 5;
--#
-- source: t/outfile.test:90
use information_schema;
--#
-- source: t/outfile.test:93
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
FROM schemata LIMIT 0, 5;
--#
-- source: t/outfile.test:114
create user user_1@localhost;
--#
-- source: t/outfile.test:115
grant all on mysqltest.* to user_1@localhost;
--#
-- source: t/outfile.test:128
grant file on *.* to user_1@localhost;
--#
-- source: t/outfile.test:142
revoke all privileges on *.* from user_1@localhost;
--#
-- source: t/outfile.test:143
drop user user_1@localhost;
--#
-- source: t/outfile_fsync_debug.test:18
SET SESSION select_into_buffer_size=262144;
--#
-- source: t/outfile_fsync_debug.test:22
CREATE TABLE t1 (a TEXT, b TEXT) ENGINE=INNODB;
--#
-- source: t/outfile_fsync_debug.test:25
CREATE TABLE t2 (a TEXT, b TEXT) ENGINE=INNODB;
--#
-- source: t/outfile_fsync_debug.test:29
INSERT INTO t2 (a, b) VALUES (REPEAT('a', 512), REPEAT('b', 512));
--#
-- source: t/outfile_fsync_debug.test:30
INSERT INTO t2 (a, b) VALUES (REPEAT('A', 512), REPEAT('B', 512));
--#
-- source: t/outfile_fsync_debug.test:33
INSERT INTO t2 (a, b) SELECT a, b FROM t2;
--#
-- source: t/outfile_fsync_debug.test:55
INSERT INTO t2 (a, b) VALUES (REPEAT('a', 10000), REPEAT('b', 10000));
--#
-- source: t/outfile_fsync_debug.test:83
SELECT  
  @@select_into_disk_sync_delay, @@select_into_disk_sync, @@select_into_buffer_size;
--#
-- source: t/outfile_fsync_debug.test:88
SET SESSION select_into_buffer_size=default;
--#
-- source: t/outfile_loaddata.test:10
CREATE TABLE t1 (i1 int, i2 int, c1 VARCHAR(256), c2 VARCHAR(256));
--#
-- source: t/outfile_loaddata.test:11
INSERT INTO t1 VALUES (101, 202, '-r-', '=raker=');
--#
-- source: t/outfile_loaddata.test:95
INSERT INTO t1 VALUES (0xC3);
--#
-- source: t/outfile_loaddata.test:171
SELECT * FROM t1 UNION SELECT * FROM t2 ORDER BY a, b, c;
--#
-- source: t/outfile_loaddata.test:267
CREATE TABLE t1 (a BLOB) CHARSET latin1;
--#
-- source: t/outfile_loaddata.test:288
SELECT LENGTH(a) FROM t2;
--#
-- source: t/outfile_loaddata.test:301
CREATE TABLE t1(c1 VARCHAR(10), c2 VARCHAR(10));
--#
-- source: t/outfile_loaddata.test:302
INSERT INTO t1 VALUES('aaaaa', 'bbbbb');
--#
-- source: t/outfile_loaddata.test:308
CREATE TABLE t2(c1 VARCHAR(10));
--#
-- source: t/outfile_loaddata.test:309
SET sql_mode='STRICT_ALL_TABLES';
--#
-- source: t/outfile_loaddata.test:324
INSERT INTO t1 VALUES(-1.7976931348623157e308);
--#
-- source: t/outfile_loaddata.test:337
CREATE TABLE t1 (a FLOAT);
--#
-- source: t/outfile_loaddata.test:338
INSERT INTO t1 VALUES(-3.40282346638528859811704183484516925e+38);
--#
-- source: t/overflow.test:8
drop database AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA;
--#
-- source: t/packet.test:15
set @max_allowed_packet=@@global.max_allowed_packet;
--#
-- source: t/packet.test:16
set @net_buffer_length=@@global.net_buffer_length;
--#
-- source: t/packet.test:24
SELECT length("aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa") as len;
--#
-- source: t/packet.test:25
select repeat('a',2000);
--#
-- source: t/packet.test:32
select @@net_buffer_length, @@max_allowed_packet;
--#
-- source: t/packet.test:45
SELECT length("aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa") as len;
--#
-- source: t/packet.test:46
select length(repeat('a',2000));
--#
-- source: t/packet.test:60
CREATE TABLE t1 (c11 INT NOT NULL, c12 LONGTEXT,
                 PRIMARY KEY (c11)) charset latin1;
--#
-- source: t/packet.test:62
CREATE TABLE t2 (c21 INT NOT NULL, c22 LONGTEXT,
                 PRIMARY KEY (c21)) charset latin1;
--#
-- source: t/packet.test:64
INSERT INTO t1 VALUES(100,'abcd');
--#
-- source: t/packet.test:65
INSERT INTO t2 VALUES(100,'xyz');
--#
-- source: t/packet.test:68
UPDATE t1
SET c12= REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet.test:71
UPDATE IGNORE t1
SET c12= REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet.test:75
UPDATE t1, t2
SET c12= REPEAT('ab', @max_allowed_packet),
    c22= 'ab';
--#
-- source: t/packet.test:79
UPDATE IGNORE t1, t2
SET c12= REPEAT('ab', @max_allowed_packet),
    c22= 'ab';
--#
-- source: t/packet.test:84
INSERT INTO t1
VALUES (101, REPEAT('ab', @max_allowed_packet));
--#
-- source: t/packet.test:88
INSERT INTO t1
SELECT 101, REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet.test:91
INSERT IGNORE INTO t1
SELECT 101, REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet.test:95
REPLACE INTO t1
VALUES (102, REPEAT('ab', @max_allowed_packet));
--#
-- source: t/packet.test:99
REPLACE INTO t1
SET c11= 102,
    c12= REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet.test:104
REPLACE INTO t1
SELECT 102, REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet.test:109
DELETE FROM t1
WHERE c12 <=> REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet.test:113
DELETE FROM t1, t2
USING t1 INNER JOIN t2
WHERE t1.c11 = t2.c21 AND
      t2.c22 <=> REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet.test:119
DELETE IGNORE FROM t1, t2
USING t1 INNER JOIN t2
WHERE t1.c11 = t2.c21 AND
      t2.c22 <=> REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet.test:129
SET @@sql_mode= '';
--#
-- source: t/packet.test:135
SELECT c11, LENGTH(c12) FROM t1;
--#
-- source: t/packet.test:142
INSERT INTO t1
SELECT 102, REPEAT('ab', @max_allowed_packet);
--#
-- source: t/packet.test:152
SET @@sql_mode= default;
--#
-- source: t/packet_myisam.test:25
CREATE TABLE t3 (c31 INT NOT NULL, c32 LONGTEXT,
                 PRIMARY KEY (c31)) charset latin1 ENGINE=MYISAM;
--#
-- source: t/packet_myisam.test:27
CREATE TABLE t4 (c41 INT NOT NULL, c42 LONGTEXT,
                 PRIMARY KEY (c41)) charset latin1 ENGINE=MYISAM;
--#
-- source: t/packet_myisam.test:30
INSERT INTO t3 VALUES(100,'a');
--#
-- source: t/packet_myisam.test:31
INSERT INTO t3 VALUES(111,'abcd');
--#
-- source: t/packet_myisam.test:32
INSERT INTO t3 VALUES(122,'b');
--#
-- source: t/packet_myisam.test:34
INSERT INTO t4
SELECT c31, CONCAT(c32,
                   REPEAT('a', @max_allowed_packet-1))
FROM t3;
--#
-- source: t/packet_myisam.test:39
SELECT c41, LENGTH(c42) FROM t4;
--#
-- source: t/packet_myisam.test:43
UPDATE t3
SET c32= CONCAT(c32,
                REPEAT('a', @max_allowed_packet-1));
--#
-- source: t/packet_myisam.test:48
SELECT c31, LENGTH(c32) FROM t3;
--#
-- source: t/parser.test:23
set SQL_MODE='';
--#
-- source: t/parser.test:25
create table ADDDATE(a int);
--#
-- source: t/parser.test:26
drop table ADDDATE;
--#
-- source: t/parser.test:27
create table ADDDATE (a int);
--#
-- source: t/parser.test:32
create table BIT_AND (a int);
--#
-- source: t/parser.test:33
drop table BIT_AND;
--#
-- source: t/parser.test:37
create table BIT_OR (a int);
--#
-- source: t/parser.test:38
drop table BIT_OR;
--#
-- source: t/parser.test:42
create table BIT_XOR (a int);
--#
-- source: t/parser.test:43
drop table BIT_XOR;
--#
-- source: t/parser.test:47
create table CAST (a int);
--#
-- source: t/parser.test:48
drop table CAST;
--#
-- source: t/parser.test:52
create table COUNT (a int);
--#
-- source: t/parser.test:53
drop table COUNT;
--#
-- source: t/parser.test:57
create table CURDATE (a int);
--#
-- source: t/parser.test:58
drop table CURDATE;
--#
-- source: t/parser.test:62
create table CURTIME (a int);
--#
-- source: t/parser.test:63
drop table CURTIME;
--#
-- source: t/parser.test:67
create table DATE_ADD (a int);
--#
-- source: t/parser.test:68
drop table DATE_ADD;
--#
-- source: t/parser.test:72
create table DATE_SUB (a int);
--#
-- source: t/parser.test:73
drop table DATE_SUB;
--#
-- source: t/parser.test:77
create table EXTRACT (a int);
--#
-- source: t/parser.test:78
drop table EXTRACT;
--#
-- source: t/parser.test:82
create table GROUP_CONCAT (a int);
--#
-- source: t/parser.test:83
drop table GROUP_CONCAT;
--#
-- source: t/parser.test:86
create table GROUP_UNIQUE_USERS(a int);
--#
-- source: t/parser.test:87
drop table GROUP_UNIQUE_USERS;
--#
-- source: t/parser.test:88
create table GROUP_UNIQUE_USERS (a int);
--#
-- source: t/parser.test:93
create table MAX (a int);
--#
-- source: t/parser.test:94
drop table MAX;
--#
-- source: t/parser.test:98
create table MID (a int);
--#
-- source: t/parser.test:99
drop table MID;
--#
-- source: t/parser.test:103
create table MIN (a int);
--#
-- source: t/parser.test:104
drop table MIN;
--#
-- source: t/parser.test:108
create table NOW (a int);
--#
-- source: t/parser.test:109
drop table NOW;
--#
-- source: t/parser.test:113
create table POSITION (a int);
--#
-- source: t/parser.test:114
drop table POSITION;
--#
-- source: t/parser.test:116
create table SESSION_USER(a int);
--#
-- source: t/parser.test:117
drop table SESSION_USER;
--#
-- source: t/parser.test:118
create table SESSION_USER (a int);
--#
-- source: t/parser.test:123
create table STD (a int);
--#
-- source: t/parser.test:124
drop table STD;
--#
-- source: t/parser.test:128
create table STDDEV (a int);
--#
-- source: t/parser.test:129
drop table STDDEV;
--#
-- source: t/parser.test:133
create table STDDEV_POP (a int);
--#
-- source: t/parser.test:134
drop table STDDEV_POP;
--#
-- source: t/parser.test:138
create table STDDEV_SAMP (a int);
--#
-- source: t/parser.test:139
drop table STDDEV_SAMP;
--#
-- source: t/parser.test:141
create table SUBDATE(a int);
--#
-- source: t/parser.test:142
drop table SUBDATE;
--#
-- source: t/parser.test:143
create table SUBDATE (a int);
--#
-- source: t/parser.test:148
create table SUBSTR (a int);
--#
-- source: t/parser.test:149
drop table SUBSTR;
--#
-- source: t/parser.test:153
create table SUBSTRING (a int);
--#
-- source: t/parser.test:154
drop table SUBSTRING;
--#
-- source: t/parser.test:158
create table SUM (a int);
--#
-- source: t/parser.test:159
drop table SUM;
--#
-- source: t/parser.test:163
create table SYSDATE (a int);
--#
-- source: t/parser.test:164
drop table SYSDATE;
--#
-- source: t/parser.test:166
create table SYSTEM_USER(a int);
--#
-- source: t/parser.test:167
drop table SYSTEM_USER;
--#
-- source: t/parser.test:168
create table SYSTEM_USER (a int);
--#
-- source: t/parser.test:173
create table TRIM (a int);
--#
-- source: t/parser.test:174
drop table TRIM;
--#
-- source: t/parser.test:177
create table UNIQUE_USERS(a int);
--#
-- source: t/parser.test:178
drop table UNIQUE_USERS;
--#
-- source: t/parser.test:179
create table UNIQUE_USERS (a int);
--#
-- source: t/parser.test:184
create table VARIANCE (a int);
--#
-- source: t/parser.test:185
drop table VARIANCE;
--#
-- source: t/parser.test:189
create table VAR_POP (a int);
--#
-- source: t/parser.test:190
drop table VAR_POP;
--#
-- source: t/parser.test:194
create table VAR_SAMP (a int);
--#
-- source: t/parser.test:195
drop table VAR_SAMP;
--#
-- source: t/parser.test:197
set SQL_MODE='IGNORE_SPACE';
--#
-- source: t/parser.test:375
CREATE TABLE t1 (i INT KEY);
--#
-- source: t/parser.test:378
CREATE TABLE t2 (i INT UNIQUE);
--#
-- source: t/parser.test:381
CREATE TABLE t3 (i INT UNIQUE KEY);
--#
-- source: t/parser.test:395
DROP TABLE IF EXISTS table_25930_a;
--#
-- source: t/parser.test:396
DROP TABLE IF EXISTS table_25930_b;
--#
-- source: t/parser.test:399
SET SQL_MODE = 'ANSI_QUOTES';
--#
-- source: t/parser.test:400
CREATE TABLE table_25930_a ( "blah" INT );
--#
-- source: t/parser.test:401
CREATE TABLE table_25930_b SELECT "blah" - 1 FROM table_25930_a;
--#
-- source: t/parser.test:405
desc table_25930_b;
--#
-- source: t/parser.test:407
DROP TABLE table_25930_a;
--#
-- source: t/parser.test:408
DROP TABLE table_25930_b;
--#
-- source: t/parser.test:411
SET @@sql_mode=@save_sql_mode;
--#
-- source: t/parser.test:419
DROP PROCEDURE IF EXISTS p26030;
--#
-- source: t/parser_57.test:13
CREATE TABLE t1 (k SERIAL, i INT) ENGINE=InnoDB;
--#
-- source: t/parser_57.test:14
INSERT INTO t1 (i) VALUES (10), (2), (30), (4), (50);
--#
-- source: t/parser_57.test:17
(SELECT * FROM t1) LIMIT 4;
--#
-- source: t/parser_57.test:19
(SELECT * FROM t1) ORDER BY i;
--#
-- source: t/parser_57.test:21
(SELECT * FROM t1) ORDER BY i LIMIT 4;
--#
-- source: t/parser_57.test:24
(SELECT * FROM t1 LIMIT 3) LIMIT 4;
--#
-- source: t/parser_57.test:26
(SELECT * FROM t1 LIMIT 3) ORDER BY i DESC;
--#
-- source: t/parser_57.test:28
(SELECT * FROM t1 LIMIT 3) ORDER BY i DESC LIMIT 4;
--#
-- source: t/parser_57.test:31
(SELECT * FROM t1 ORDER BY i DESC LIMIT 3) LIMIT 4;
--#
-- source: t/parser_57.test:33
(SELECT * FROM t1 ORDER BY i DESC LIMIT 3) ORDER BY i;
--#
-- source: t/parser_57.test:35
(SELECT * FROM t1 ORDER BY i DESC LIMIT 3) ORDER BY i LIMIT 4;
--#
-- source: t/parser_57.test:37
((SELECT * FROM t1 ORDER BY i) ORDER BY i) ORDER BY i;
--#
-- source: t/parser_57.test:44
((SELECT * FROM t1 LIMIT 1) LIMIT 2) LIMIT 3;
--#
-- source: t/parser_precedence.test:4
drop table if exists t1_30237_bool;
--#
-- source: t/parser_precedence.test:7
create table t1_30237_bool(A boolean, B boolean, C boolean);
--#
-- source: t/parser_precedence.test:9
insert into t1_30237_bool values
(FALSE, FALSE, FALSE),
(FALSE, FALSE, NULL),
(FALSE, FALSE, TRUE),
(FALSE, NULL, FALSE),
(FALSE, NULL, NULL),
(FALSE, NULL, TRUE),
(FALSE, TRUE, FALSE),
(FALSE, TRUE, NULL),
(FALSE, TRUE, TRUE),
(NULL, FALSE, FALSE),
(NULL, FALSE, NULL),
(NULL, FALSE, TRUE),
(NULL, NULL, FALSE),
(NULL, NULL, NULL),
(NULL, NULL, TRUE),
(NULL, TRUE, FALSE),
(NULL, TRUE, NULL),
(NULL, TRUE, TRUE),
(TRUE, FALSE, FALSE),
(TRUE, FALSE, NULL),
(TRUE, FALSE, TRUE),
(TRUE, NULL, FALSE),
(TRUE, NULL, NULL),
(TRUE, NULL, TRUE),
(TRUE, TRUE, FALSE),
(TRUE, TRUE, NULL),
(TRUE, TRUE, TRUE) ;
--#
-- source: t/parser_precedence.test:39
select A, B, A OR B, A XOR B, A AND B
  from t1_30237_bool where C is null order by A, B;
--#
-- source: t/parser_precedence.test:43
select A, B, C, (A OR B) OR C, A OR (B OR C), A OR B OR C
 from t1_30237_bool order by A, B, C;
--#
-- source: t/parser_precedence.test:46
select count(*) from t1_30237_bool
  where ((A OR B) OR C) != (A OR (B OR C));
--#
-- source: t/parser_precedence.test:50
select A, B, C, (A XOR B) XOR C, A XOR (B XOR C), A XOR B XOR C
  from t1_30237_bool order by A, B, C;
--#
-- source: t/parser_precedence.test:53
select count(*) from t1_30237_bool
  where ((A XOR B) XOR C) != (A XOR (B XOR C));
--#
-- source: t/parser_precedence.test:57
select A, B, C, (A AND B) AND C, A AND (B AND C), A AND B AND C
  from t1_30237_bool order by A, B, C;
--#
-- source: t/parser_precedence.test:60
select count(*) from t1_30237_bool
  where ((A AND B) AND C) != (A AND (B AND C));
--#
-- source: t/parser_precedence.test:64
select A, B, C, (A OR B) AND C, A OR (B AND C), A OR B AND C
  from t1_30237_bool order by A, B, C;
--#
-- source: t/parser_precedence.test:66
select count(*) from t1_30237_bool
  where (A OR (B AND C)) != (A OR B AND C);
--#
-- source: t/parser_precedence.test:68
select A, B, C, (A AND B) OR C, A AND (B OR C), A AND B OR C
  from t1_30237_bool order by A, B, C;
--#
-- source: t/parser_precedence.test:70
select count(*) from t1_30237_bool
  where ((A AND B) OR C) != (A AND B OR C);
--#
-- source: t/parser_precedence.test:74
select A, B, C, (A XOR B) AND C, A XOR (B AND C), A XOR B AND C
  from t1_30237_bool order by A, B, C;
--#
-- source: t/parser_precedence.test:76
select count(*) from t1_30237_bool
  where (A XOR (B AND C)) != (A XOR B AND C);
--#
-- source: t/parser_precedence.test:78
select A, B, C, (A AND B) XOR C, A AND (B XOR C), A AND B XOR C
  from t1_30237_bool order by A, B, C;
--#
-- source: t/parser_precedence.test:80
select count(*) from t1_30237_bool
  where ((A AND B) XOR C) != (A AND B XOR C);
--#
-- source: t/parser_precedence.test:84
select A, B, C, (A XOR B) OR C, A XOR (B OR C), A XOR B OR C
  from t1_30237_bool order by A, B, C;
--#
-- source: t/parser_precedence.test:86
select count(*) from t1_30237_bool
  where ((A XOR B) OR C) != (A XOR B OR C);
--#
-- source: t/parser_precedence.test:88
select A, B, C, (A OR B) XOR C, A OR (B XOR C), A OR B XOR C
  from t1_30237_bool order by A, B, C;
--#
-- source: t/parser_precedence.test:90
select count(*) from t1_30237_bool
  where (A OR (B XOR C)) != (A OR B XOR C);
--#
-- source: t/parser_precedence.test:93
drop table t1_30237_bool;
--#
-- source: t/parser_precedence.test:96
select (NOT FALSE) OR TRUE, NOT (FALSE OR TRUE), NOT FALSE OR TRUE;
--#
-- source: t/parser_precedence.test:99
select (NOT FALSE) XOR FALSE, NOT (FALSE XOR FALSE), NOT FALSE XOR FALSE;
--#
-- source: t/parser_precedence.test:102
select (NOT FALSE) AND FALSE, NOT (FALSE AND FALSE), NOT FALSE AND FALSE;
--#
-- source: t/parser_precedence.test:105
select NOT NOT TRUE, NOT NOT NOT FALSE;
--#
-- source: t/parser_precedence.test:108
select (NOT NULL) IS TRUE, NOT (NULL IS TRUE), NOT NULL IS TRUE;
--#
-- source: t/parser_precedence.test:109
select (NOT NULL) IS NOT TRUE, NOT (NULL IS NOT TRUE), NOT NULL IS NOT TRUE;
--#
-- source: t/parser_precedence.test:110
select (NOT NULL) IS FALSE, NOT (NULL IS FALSE), NOT NULL IS FALSE;
--#
-- source: t/parser_precedence.test:111
select (NOT NULL) IS NOT FALSE, NOT (NULL IS NOT FALSE), NOT NULL IS NOT FALSE;
--#
-- source: t/parser_precedence.test:112
select (NOT TRUE) IS UNKNOWN, NOT (TRUE IS UNKNOWN), NOT TRUE IS UNKNOWN;
--#
-- source: t/parser_precedence.test:113
select (NOT TRUE) IS NOT UNKNOWN, NOT (TRUE IS NOT UNKNOWN), NOT TRUE IS NOT UNKNOWN;
--#
-- source: t/parser_precedence.test:114
select (NOT TRUE) IS NULL, NOT (TRUE IS NULL), NOT TRUE IS NULL;
--#
-- source: t/parser_precedence.test:115
select (NOT TRUE) IS NOT NULL, NOT (TRUE IS NOT NULL), NOT TRUE IS NOT NULL;
--#
-- source: t/parser_precedence.test:134
select FALSE IS NULL IS NULL IS NULL;
--#
-- source: t/parser_precedence.test:135
select TRUE IS NOT NULL IS NOT NULL IS NOT NULL;
--#
-- source: t/parser_precedence.test:138
select 1 <=> 2 <=> 2, (1 <=> 2) <=> 2, 1 <=> (2 <=> 2);
--#
-- source: t/parser_precedence.test:139
select 1 = 2 = 2, (1 = 2) = 2, 1 = (2 = 2);
--#
-- source: t/parser_precedence.test:140
select 1 != 2 != 3, (1 != 2) != 3, 1 != (2 != 3);
--#
-- source: t/parser_precedence.test:141
select 1 <> 2 <> 3, (1 <> 2) <> 3, 1 <> (2 <> 3);
--#
-- source: t/parser_precedence.test:142
select 1 < 2 < 3, (1 < 2) < 3, 1 < (2 < 3);
--#
-- source: t/parser_precedence.test:143
select 3 <= 2 <= 1, (3 <= 2) <= 1, 3 <= (2 <= 1);
--#
-- source: t/parser_precedence.test:144
select 1 > 2 > 3, (1 > 2) > 3, 1 > (2 > 3);
--#
-- source: t/parser_precedence.test:145
select 1 >= 2 >= 3, (1 >= 2) >= 3, 1 >= (2 >= 3);
--#
-- source: t/parser_precedence.test:148
select 0xF0 | 0x0F | 0x55, (0xF0 | 0x0F) | 0x55, 0xF0 | (0x0F | 0x55);
--#
-- source: t/parser_precedence.test:151
select 0xF5 & 0x5F & 0x55, (0xF5 & 0x5F) & 0x55, 0xF5 & (0x5F & 0x55);
--#
-- source: t/parser_precedence.test:154
select 4 << 3 << 2, (4 << 3) << 2, 4 << (3 << 2);
--#
-- source: t/parser_precedence.test:157
select 256 >> 3 >> 2, (256 >> 3) >> 2, 256 >> (3 >> 2);
--#
-- source: t/parser_precedence.test:160
select 0xF0 & 0x0F | 0x55, (0xF0 & 0x0F) | 0x55, 0xF0 & (0x0F | 0x55);
--#
-- source: t/parser_precedence.test:161
select 0x55 | 0xF0 & 0x0F, (0x55 | 0xF0) & 0x0F, 0x55 | (0xF0 & 0x0F);
--#
-- source: t/parser_precedence.test:164
select 0x0F << 4 | 0x0F, (0x0F << 4) | 0x0F, 0x0F << (4 | 0x0F);
--#
-- source: t/parser_precedence.test:165
select 0x0F | 0x0F << 4, (0x0F | 0x0F) << 4, 0x0F | (0x0F << 4);
--#
-- source: t/parser_precedence.test:168
select 0xF0 >> 4 | 0xFF, (0xF0 >> 4) | 0xFF, 0xF0 >> (4 | 0xFF);
--#
-- source: t/parser_precedence.test:169
select 0xFF | 0xF0 >> 4, (0xFF | 0xF0) >> 4, 0xFF | (0xF0 >> 4);
--#
-- source: t/parser_precedence.test:172
select 0x0F << 4 & 0xF0, (0x0F << 4) & 0xF0, 0x0F << (4 & 0xF0);
--#
-- source: t/parser_precedence.test:173
select 0xF0 & 0x0F << 4, (0xF0 & 0x0F) << 4, 0xF0 & (0x0F << 4);
--#
-- source: t/parser_precedence.test:176
select 0xF0 >> 4 & 0x55, (0xF0 >> 4) & 0x55, 0xF0 >> (4 & 0x55);
--#
-- source: t/parser_precedence.test:177
select 0x0F & 0xF0 >> 4, (0x0F & 0xF0) >> 4, 0x0F & (0xF0 >> 4);
--#
-- source: t/parser_precedence.test:180
select 0xFF >> 4 << 2, (0xFF >> 4) << 2, 0xFF >> (4 << 2);
--#
-- source: t/parser_precedence.test:181
select 0x0F << 4 >> 2, (0x0F << 4) >> 2, 0x0F << (4 >> 2);
--#
-- source: t/parser_precedence.test:184
select 1 + 2 + 3, (1 + 2) + 3, 1 + (2 + 3);
--#
-- source: t/parser_precedence.test:187
select 1 - 2 - 3, (1 - 2) - 3, 1 - (2 - 3);
--#
-- source: t/parser_precedence.test:191
select 1 + 2 - 3, (1 + 2) - 3, 1 + (2 - 3);
--#
-- source: t/parser_precedence.test:192
select 1 - 2 + 3, (1 - 2) + 3, 1 - (2 + 3);
--#
-- source: t/parser_precedence.test:195
select 0xF0 + 0x0F | 0x55, (0xF0 + 0x0F) | 0x55, 0xF0 + (0x0F | 0x55);
--#
-- source: t/parser_precedence.test:196
select 0x55 | 0xF0 + 0x0F, (0x55 | 0xF0) + 0x0F, 0x55 | (0xF0 + 0x0F);
--#
-- source: t/parser_precedence.test:199
select 0xF0 + 0x0F & 0x55, (0xF0 + 0x0F) & 0x55, 0xF0 + (0x0F & 0x55);
--#
-- source: t/parser_precedence.test:200
select 0x55 & 0xF0 + 0x0F, (0x55 & 0xF0) + 0x0F, 0x55 & (0xF0 + 0x0F);
--#
-- source: t/parser_precedence.test:203
select 2 + 3 << 4, (2 + 3) << 4, 2 + (3 << 4);
--#
-- source: t/parser_precedence.test:204
select 3 << 4 + 2, (3 << 4) + 2, 3 << (4 + 2);
--#
-- source: t/parser_precedence.test:207
select 4 + 3 >> 2, (4 + 3) >> 2, 4 + (3 >> 2);
--#
-- source: t/parser_precedence.test:208
select 3 >> 2 + 1, (3 >> 2) + 1, 3 >> (2 + 1);
--#
-- source: t/parser_precedence.test:211
select 0xFF - 0x0F | 0x55, (0xFF - 0x0F) | 0x55, 0xFF - (0x0F | 0x55);
--#
-- source: t/parser_precedence.test:212
select 0x55 | 0xFF - 0xF0, (0x55 | 0xFF) - 0xF0, 0x55 | (0xFF - 0xF0);
--#
-- source: t/parser_precedence.test:215
select 0xFF - 0xF0 & 0x55, (0xFF - 0xF0) & 0x55, 0xFF - (0xF0 & 0x55);
--#
-- source: t/parser_precedence.test:216
select 0x55 & 0xFF - 0x49, (0x55 & 0xFF) - 0x49, 0x55 & (0xFF - 0x49);
--#
-- source: t/parser_precedence.test:219
select 16 - 3 << 2, (16 - 3) << 2, 16 - (3 << 2);
--#
-- source: t/parser_precedence.test:220
select 4 << 3 - 2, (4 << 3) - 2, 4 << (3 - 2);
--#
-- source: t/parser_precedence.test:223
select 16 - 3 >> 2, (16 - 3) >> 2, 16 - (3 >> 2);
--#
-- source: t/parser_precedence.test:224
select 16 >> 3 - 2, (16 >> 3) - 2, 16 >> (3 - 2);
--#
-- source: t/parser_precedence.test:227
select 2 * 3 * 4, (2 * 3) * 4, 2 * (3 * 4);
--#
-- source: t/parser_precedence.test:230
select 2 * 0x40 | 0x0F, (2 * 0x40) | 0x0F, 2 * (0x40 | 0x0F);
--#
-- source: t/parser_precedence.test:231
select 0x0F | 2 * 0x40, (0x0F | 2) * 0x40, 0x0F | (2 * 0x40);
--#
-- source: t/parser_precedence.test:234
select 2 * 0x40 & 0x55, (2 * 0x40) & 0x55, 2 * (0x40 & 0x55);
--#
-- source: t/parser_precedence.test:235
select 0xF0 & 2 * 0x40, (0xF0 & 2) * 0x40, 0xF0 & (2 * 0x40);
--#
-- source: t/parser_precedence.test:241
select 5 * 3 << 4, (5 * 3) << 4, 5 * (3 << 4);
--#
-- source: t/parser_precedence.test:242
select 2 << 3 * 4, (2 << 3) * 4, 2 << (3 * 4);
--#
-- source: t/parser_precedence.test:247
select 3 * 4 >> 2, (3 * 4) >> 2, 3 * (4 >> 2);
--#
-- source: t/parser_precedence.test:248
select 4 >> 2 * 3, (4 >> 2) * 3, 4 >> (2 * 3);
--#
-- source: t/parser_precedence.test:251
select 2 * 3 + 4, (2 * 3) + 4, 2 * (3 + 4);
--#
-- source: t/parser_precedence.test:252
select 2 + 3 * 4, (2 + 3) * 4, 2 + (3 * 4);
--#
-- source: t/parser_precedence.test:255
select 4 * 3 - 2, (4 * 3) - 2, 4 * (3 - 2);
--#
-- source: t/parser_precedence.test:256
select 4 - 3 * 2, (4 - 3) * 2, 4 - (3 * 2);
--#
-- source: t/parser_precedence.test:259
select 15 / 5 / 3, (15 / 5) / 3, 15 / (5 / 3);
--#
-- source: t/parser_precedence.test:262
select 105 / 5 | 2, (105 / 5) | 2, 105 / (5 | 2);
--#
-- source: t/parser_precedence.test:263
select 105 | 2 / 5, (105 | 2) / 5, 105 | (2 / 5);
--#
-- source: t/parser_precedence.test:266
select 105 / 5 & 0x0F, (105 / 5) & 0x0F, 105 / (5 & 0x0F);
--#
-- source: t/parser_precedence.test:267
select 0x0F & 105 / 5, (0x0F & 105) / 5, 0x0F & (105 / 5);
--#
-- source: t/parser_precedence.test:270
select 0x80 / 4 << 2, (0x80 / 4) << 2, 0x80 / (4 << 2);
--#
-- source: t/parser_precedence.test:271
select 0x80 << 4 / 2, (0x80 << 4) / 2, 0x80 << (4 / 2);
--#
-- source: t/parser_precedence.test:274
select 0x80 / 4 >> 2, (0x80 / 4) >> 2, 0x80 / (4 >> 2);
--#
-- source: t/parser_precedence.test:275
select 0x80 >> 4 / 2, (0x80 >> 4) / 2, 0x80 >> (4 / 2);
--#
-- source: t/parser_precedence.test:278
select 0x80 / 2 + 2, (0x80 / 2) + 2, 0x80 / (2 + 2);
--#
-- source: t/parser_precedence.test:279
select 0x80 + 2 / 2, (0x80 + 2) / 2, 0x80 + (2 / 2);
--#
-- source: t/parser_precedence.test:282
select 0x80 / 4 - 2, (0x80 / 4) - 2, 0x80 / (4 - 2);
--#
-- source: t/parser_precedence.test:283
select 0x80 - 4 / 2, (0x80 - 4) / 2, 0x80 - (4 / 2);
--#
-- source: t/parser_precedence.test:288
select 0xFF ^ 0xF0 ^ 0x0F, (0xFF ^ 0xF0) ^ 0x0F, 0xFF ^ (0xF0 ^ 0x0F);
--#
-- source: t/parser_precedence.test:289
select 0xFF ^ 0xF0 ^ 0x55, (0xFF ^ 0xF0) ^ 0x55, 0xFF ^ (0xF0 ^ 0x55);
--#
-- source: t/parser_precedence.test:292
select 0xFF ^ 0xF0 | 0x0F, (0xFF ^ 0xF0) | 0x0F, 0xFF ^ (0xF0 | 0x0F);
--#
-- source: t/parser_precedence.test:293
select 0xF0 | 0xFF ^ 0xF0, (0xF0 | 0xFF) ^ 0xF0, 0xF0 | (0xFF ^ 0xF0);
--#
-- source: t/parser_precedence.test:296
select 0xFF ^ 0xF0 & 0x0F, (0xFF ^ 0xF0) & 0x0F, 0xFF ^ (0xF0 & 0x0F);
--#
-- source: t/parser_precedence.test:297
select 0x0F & 0xFF ^ 0xF0, (0x0F & 0xFF) ^ 0xF0, 0x0F & (0xFF ^ 0xF0);
--#
-- source: t/parser_precedence.test:300
select 0xFF ^ 0xF0 << 2, (0xFF ^ 0xF0) << 2, 0xFF ^ (0xF0 << 2);
--#
-- source: t/parser_precedence.test:301
select 0x0F << 2 ^ 0xFF, (0x0F << 2) ^ 0xFF, 0x0F << (2 ^ 0xFF);
--#
-- source: t/parser_precedence.test:304
select 0xFF ^ 0xF0 >> 2, (0xFF ^ 0xF0) >> 2, 0xFF ^ (0xF0 >> 2);
--#
-- source: t/parser_precedence.test:305
select 0xFF >> 2 ^ 0xF0, (0xFF >> 2) ^ 0xF0, 0xFF >> (2 ^ 0xF0);
--#
-- source: t/parser_precedence.test:308
select 0xFF ^ 0xF0 + 0x0F, (0xFF ^ 0xF0) + 0x0F, 0xFF ^ (0xF0 + 0x0F);
--#
-- source: t/parser_precedence.test:309
select 0x0F + 0xFF ^ 0xF0, (0x0F + 0xFF) ^ 0xF0, 0x0F + (0xFF ^ 0xF0);
--#
-- source: t/parser_precedence.test:312
select 0xFF ^ 0xF0 - 1, (0xFF ^ 0xF0) - 1, 0xFF ^ (0xF0 - 1);
--#
-- source: t/parser_precedence.test:313
select 0x65 - 0x0F ^ 0x55, (0x65 - 0x0F) ^ 0x55, 0x65 - (0x0F ^ 0x55);
--#
-- source: t/parser_precedence.test:316
select 0xFF ^ 0xF0 * 2, (0xFF ^ 0xF0) * 2, 0xFF ^ (0xF0 * 2);
--#
-- source: t/parser_precedence.test:317
select 2 * 0xFF ^ 0xF0, (2 * 0xFF) ^ 0xF0, 2 * (0xFF ^ 0xF0);
--#
-- source: t/parser_precedence.test:320
select 0xFF ^ 0xF0 / 2, (0xFF ^ 0xF0) / 2, 0xFF ^ (0xF0 / 2);
--#
-- source: t/parser_precedence.test:321
select 0xF2 / 2 ^ 0xF0, (0xF2 / 2) ^ 0xF0, 0xF2 / (2 ^ 0xF0);
--#
-- source: t/parser_precedence.test:324
select 0xFF ^ 0xF0 % 0x20, (0xFF ^ 0xF0) % 0x20, 0xFF ^ (0xF0 % 0x20);
--#
-- source: t/parser_precedence.test:325
select 0xFF % 0x20 ^ 0xF0, (0xFF % 0x20) ^ 0xF0, 0xFF % (0x20 ^ 0xF0);
--#
-- source: t/parser_precedence.test:328
select 0xFF ^ 0xF0 DIV 2, (0xFF ^ 0xF0) DIV 2, 0xFF ^ (0xF0 DIV 2);
--#
-- source: t/parser_precedence.test:329
select 0xF2 DIV 2 ^ 0xF0, (0xF2 DIV 2) ^ 0xF0, 0xF2 DIV (2 ^ 0xF0);
--#
-- source: t/parser_precedence.test:332
select 0xFF ^ 0xF0 MOD 0x20, (0xFF ^ 0xF0) MOD 0x20, 0xFF ^ (0xF0 MOD 0x20);
--#
-- source: t/parser_stack.test:9
SELECT
((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((
((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((
((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((
1
))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
;
--#
-- source: t/parser_stack.test:19
prepare stmt from
"
SELECT
((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((
((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((
((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((
1
))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
"
;
--#
-- source: t/parser_stack.test:35
drop view if exists view_overflow;
--#
-- source: t/parser_stack.test:38
CREATE VIEW view_overflow AS
SELECT
((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((
((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((
((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((
1
))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
;
--#
-- source: t/parser_stack.test:49
SELECT * from view_overflow;
--#
-- source: t/parser_stack.test:51
drop view view_overflow;
--#
-- source: t/parser_stack.test:54
drop procedure if exists proc_overflow;
--#
-- source: t/parser_stack.test:59
CREATE PROCEDURE proc_overflow()
BEGIN

  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN

  select 1;
  select 2;
  select 3;

  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;

END $$

delimiter ;$$

call proc_overflow();

drop procedure proc_overflow;

--disable_warnings
drop function if exists func_overflow;
--enable_warnings

delimiter;
--#
-- source: t/parser_stack.test:102
create function func_overflow() returns int
BEGIN
  DECLARE x int default 0;

  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN

  SET x=x+1;
  SET x=x+2;
  SET x=x+3;

  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;

  return x;
END $$

delimiter ;$$

select func_overflow();

drop function func_overflow;

--disable_warnings
drop table if exists table_overflow;
--enable_warnings

create table table_overflow(a int, b int);

delimiter;
--#
-- source: t/parser_stack.test:149
create trigger trigger_overflow before insert on table_overflow
for each row
BEGIN

  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN
  BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN BEGIN

  SET NEW.b := NEW.a;
  SET NEW.b := NEW.b + 1;
  SET NEW.b := NEW.b + 2;
  SET NEW.b := NEW.b + 3;

  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;
  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;  END;

END $$

delimiter ;$$

insert into table_overflow set a=10;
insert into table_overflow set a=20;
select * from table_overflow;

drop table table_overflow;

--disable_warnings
drop procedure if exists proc_35577;
--enable_warnings

delimiter;
--#
-- source: t/parser_stack.test:196
CREATE PROCEDURE proc_35577()
BEGIN
  DECLARE z_done INT DEFAULT 0;
  DECLARE t_done VARCHAR(5000);
  outer_loop: LOOP
    IF t_done=1  THEN
      LEAVE outer_loop;
    END IF;

    inner_block:BEGIN
      DECLARE z_done INT DEFAULT  0;
      SET z_done = 0;
      inner_loop: LOOP
        IF z_done=1  THEN
          LEAVE inner_loop;
        END IF;
        IF (t_done = 'a') THEN
          IF (t_done <> 0) THEN
            IF ( t_done > 0) THEN
              IF (t_done = 'a') THEN
                SET t_done = 'a';
              ELSEIF (t_done = 'a') THEN
                SET t_done = 'a';
              ELSEIF(t_done = 'a') THEN
                SET t_done = 'a';
              ELSEIF(t_done = 'a') THEN
                SET t_done = 'a';
              ELSEIF(t_done = 'a') THEN
                SET t_done = 'a';
              ELSEIF(t_done = 'a') THEN
                SET t_done = 'a';
              ELSEIF(t_done = 'a') THEN
                SET t_done = 'a';
              ELSEIF(t_done = 'a') THEN
                SET t_done = 'a';
              END IF;
            END IF;
          END IF;
        END IF;
      END LOOP inner_loop;
    END inner_block;
  END LOOP outer_loop;
END $$

delimiter ;$$

drop procedure proc_35577;





--disable_warnings
drop procedure if exists p_37269;
--enable_warnings

delimiter;
--#
-- source: t/parser_stack.test:254
create procedure p_37269()
begin
  declare done int default 0;
  declare varb int default 0;
  declare vara int default 0;

  repeat
    select now();
  until done end repeat;
  while varb do
    select now();
    begin
      select now();
      repeat
        select now();
      until done end repeat;
      if vara then 
        select now();
        repeat
          select now();
          loop
            select now();
          end loop;
          repeat
            select now();
            label1: while varb do
              select now();
            end while label1;
            if vara then 
              select now();
              repeat
                select now();
              until done end repeat;
              begin
                select now();
                while varb do
                  select now();
                  label1: while varb do
                    select now();
                  end while label1;
                  if vara then 
                    select now();
                    while varb do
                      select now();
                      loop
                        select now();
                      end loop;
                      repeat
                        select now();
                        loop
                          select now();
                          while varb do
                            select now();
                          end while;
                          repeat
                            select now();
                            label1: loop
                              select now();
                              if vara then 
                                select now();
                              end if;
                            end loop label1;
                          until done end repeat;
                        end loop;
                      until done end repeat;
                    end while;
                  end if;
                end while;
              end;
            end if;
          until done end repeat;
        until done end repeat;
      end if;
    end;
  end while;
end $$

delimiter ;$$

drop procedure p_37269;






--disable_warnings
drop procedure if exists p_37228;
--enable_warnings

delimiter;
--#
-- source: t/partition.test:25
CREATE TABLE t1 (
       id MEDIUMINT NOT NULL AUTO_INCREMENT,
       dt DATE, st VARCHAR(255), uid INT,
       id2nd LONGBLOB, filler VARCHAR(255), PRIMARY KEY(id, dt)
);
--#
-- source: t/partition.test:30
INSERT INTO t1 (dt, st, uid, id2nd, filler) VALUES
   ('1991-03-14', 'Initial Insert', 200, 1234567, 'No Data'),
   ('1991-02-26', 'Initial Insert', 201, 1234567, 'No Data'),
   ('1992-03-16', 'Initial Insert', 234, 1234567, 'No Data'),
   ('1992-07-02', 'Initial Insert', 287, 1234567, 'No Data'),
   ('1991-05-26', 'Initial Insert', 256, 1234567, 'No Data'),
   ('1991-04-25', 'Initial Insert', 222, 1234567, 'No Data'),
   ('1993-03-12', 'Initial Insert', 267, 1234567, 'No Data'),
   ('1993-03-14', 'Initial Insert', 291, 1234567, 'No Data'),
   ('1991-12-20', 'Initial Insert', 298, 1234567, 'No Data'),
   ('1994-10-31', 'Initial Insert', 220, 1234567, 'No Data');
--#
-- source: t/partition.test:46
INSERT INTO t1 (dt, st, uid, id2nd, filler) VALUES
   ('1991-07-14', 'After Partitioning Insert', 299, 1234567, 'Insert row');
--#
-- source: t/partition.test:48
UPDATE t1 SET filler='Updating the row' WHERE uid=298;
--#
-- source: t/partition.test:55
CREATE TABLE t1 (
a char(2) NOT NULL,
b char(2) NOT NULL,
c int(10) unsigned NOT NULL,
d varchar(255) DEFAULT NULL,
e varchar(1000) DEFAULT NULL,
PRIMARY KEY (a, b, c),
KEY (a),
KEY (a, b)
)
/*!50100 PARTITION BY KEY (a)
PARTITIONS 20 */;
--#
-- source: t/partition.test:85
UPDATE t1 AS A,
(SELECT '03' AS a, '06' AS b, 343 AS c, 'last' AS d) AS B
SET A.e = B.d  
WHERE A.a = '03'  
AND A.b = '06' 
AND A.c = 343;
--#
-- source: t/partition.test:97
CREATE TABLE t1 (a VARCHAR(51) CHARACTER SET latin1)
PARTITION BY KEY (a) PARTITIONS 1;
--#
-- source: t/partition.test:101
EXPLAIN SELECT 1 FROM t1 WHERE a > 1;
--#
-- source: t/partition.test:108
CREATE TABLE t1 (a INT NOT NULL, b INT NOT NULL)
PARTITION BY KEY (a) PARTITIONS 2;
--#
-- source: t/partition.test:110
INSERT INTO t1 VALUES (0,1), (0,2);
--#
-- source: t/partition.test:115
UPDATE t1 SET a = 1, b = 1 WHERE a = 0 AND b = 2;
--#
-- source: t/partition.test:125
CREATE TABLE t1
(id INT NOT NULL PRIMARY KEY,
 name VARCHAR(16) NOT NULL,
 year YEAR,
 INDEX name (name(8))
)
PARTITION BY HASH(id) PARTITIONS 2;
--#
-- source: t/partition.test:133
INSERT INTO t1 VALUES ( 1, 'FooBar', '1924' );
--#
-- source: t/partition.test:139
UPDATE t1, t2 SET t1.year = '1955' WHERE t1.name = 'FooBar';
--#
-- source: t/partition.test:147
CREATE TABLE t1 (
  `id` int NOT NULL,
  `user_num` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB CHARSET=latin1;
--#
-- source: t/partition.test:152
INSERT INTO t1 VALUES (1,8601);
--#
-- source: t/partition.test:153
INSERT INTO t1 VALUES (2,8601);
--#
-- source: t/partition.test:154
INSERT INTO t1 VALUES (3,8601);
--#
-- source: t/partition.test:155
INSERT INTO t1 VALUES (4,8601);
--#
-- source: t/partition.test:156
CREATE TABLE t2 (
  `id` int(11) NOT NULL,
  `user_num` int DEFAULT NULL,
  `name` varchar(64) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB CHARSET=latin1
PARTITION BY HASH (id)
PARTITIONS 2;
--#
-- source: t/partition.test:164
INSERT INTO t2 VALUES (1,8601,'John');
--#
-- source: t/partition.test:165
INSERT INTO t2 VALUES (2,8601,'JS');
--#
-- source: t/partition.test:166
INSERT INTO t2 VALUES (3,8601,'John S');
--#
-- source: t/partition.test:168
UPDATE t1, t2 SET t2.name = 'John Smith' WHERE t1.user_num = t2.user_num;
--#
-- source: t/partition.test:190
SELECT PARTITION_EXPRESSION, SUBPARTITION_EXPRESSION FROM INFORMATION_SCHEMA.PARTITIONS WHERE TABLE_NAME='t1';
--#
-- source: t/partition.test:206
CREATE TABLE t1 (
  a int NOT NULL,
  b int NOT NULL);
--#
-- source: t/partition.test:210
CREATE TABLE t2 (
  a int NOT NULL,
  b int NOT NULL,
  INDEX(b)
)
PARTITION BY HASH(a) PARTITIONS 2;
--#
-- source: t/partition.test:217
INSERT INTO t1 VALUES (399, 22);
--#
-- source: t/partition.test:218
INSERT INTO t2 VALUES (1, 22), (1, 42);
--#
-- source: t/partition.test:220
INSERT INTO t2 SELECT 1, 399 FROM t2, t1
WHERE t1.b = t2.b;
--#
-- source: t/partition.test:238
INSERT INTO t1 VALUES ('2007-07-30 17:35:48', 'p1');
--#
-- source: t/partition.test:239
INSERT INTO t1 VALUES ('2009-07-14 17:35:55', 'pmax');
--#
-- source: t/partition.test:240
INSERT INTO t1 VALUES ('2009-09-21 17:31:42', 'pmax');
--#
-- source: t/partition.test:243
SELECT * FROM t1 where a between '2007-01-01' and '2007-08-01';
--#
-- source: t/partition.test:245
EXPLAIN SELECT * FROM t1 where a between '2007-01-01' and '2007-08-01';
--#
-- source: t/partition.test:246
EXPLAIN SELECT * FROM t1 where a = '2007-07-30 17:35:48';
--#
-- source: t/partition.test:247
ALTER TABLE t1 REORGANIZE PARTITION pmax INTO (
 PARTITION p3 VALUES LESS THAN (1247688000),
 PARTITION pmax VALUES LESS THAN MAXVALUE);
--#
-- source: t/partition.test:276
insert into t1 values (1,1),(2,1),(2,2),(2,3);
--#
-- source: t/partition.test:286
create table t1 (a int)
partition by hash (a);
--#
-- source: t/partition.test:293
create index i2 on t1 (a);
--#
-- source: t/partition.test:299
CREATE TABLE t0 (a INT PRIMARY KEY);
--#
-- source: t/partition.test:301
CREATE TABLE t1 (a INT, FOREIGN KEY (a) REFERENCES t0 (a))
PARTITION BY HASH (a);
--#
-- source: t/partition.test:308
CREATE TABLE t1 (
  pk INT NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (pk)
)
/*!50100 PARTITION BY HASH (pk)
PARTITIONS 2 */;
--#
-- source: t/partition.test:317
SELECT * FROM t1 WHERE pk < 0 ORDER BY pk;
--#
-- source: t/partition.test:324
CREATE TABLE t1 (a INT)
ENGINE=NonExistentEngine;
--#
-- source: t/partition.test:327
CREATE TABLE t1 (a INT)
ENGINE=NonExistentEngine
PARTITION BY HASH (a);
--#
-- source: t/partition.test:333
ALTER TABLE t1 ENGINE=NonExistentEngine;
--#
-- source: t/partition.test:374
INSERT INTO t1 VALUES (2), (40), (40), (70), (60), (90), (199);
--#
-- source: t/partition.test:375
SELECT a FROM t1 WHERE a BETWEEN 60 AND 95 ORDER BY a ASC;
--#
-- source: t/partition.test:377
SELECT a FROM t1 WHERE a BETWEEN 60 AND 95;
--#
-- source: t/partition.test:378
INSERT INTO t1 VALUES (200), (250), (210);
--#
-- source: t/partition.test:379
SELECT a FROM t1 WHERE a BETWEEN 60 AND 220 ORDER BY a ASC;
--#
-- source: t/partition.test:380
SELECT a FROM t1 WHERE a BETWEEN 200 AND 220 ORDER BY a ASC;
--#
-- source: t/partition.test:381
SELECT a FROM t1 WHERE a BETWEEN 60 AND 95 ORDER BY a DESC;
--#
-- source: t/partition.test:382
SELECT a FROM t1 WHERE a BETWEEN 60 AND 220 ORDER BY a DESC;
--#
-- source: t/partition.test:383
SELECT a FROM t1 WHERE a BETWEEN 200 AND 220 ORDER BY a DESC;
--#
-- source: t/partition.test:385
SELECT a FROM t1 WHERE a BETWEEN 60 AND 220;
--#
-- source: t/partition.test:387
SELECT a FROM t1 WHERE a BETWEEN 200 AND 220;
--#
-- source: t/partition.test:408
INSERT INTO t1 VALUES (1,1,0), (1,1,1), (1,1,2), (1,1,53), (1,1,4), (1,1,5),
(1,1,6), (1,1,7), (1,1,8), (1,1,9), (1,1,10), (1,1,11), (1,1,12), (1,1,13),
(1,1,14), (1,1,15), (1,1,16), (1,1,67), (1,1,18), (1,1,19), (1,1,20), (1,1,21),
(1,1,22), (1,1,23), (1,1,24), (1,1,75), (1,1,26), (1,1,27), (1,1,128),
(1,1,79), (1,1,30), (1,1,31), (1,1,32), (1,1,33), (1,1,34), (1,1,85), (1,1,36),
(1,1,37), (1,1,38), (1,1,39), (1,1,40), (1,1,241), (1,1,42), (1,1,43),
(1,1,44), (1,1,45), (1,1,46), (1,1,147), (1,1,48), (1,1,49), (1,2,0), (1,2,1),
(1,2,2), (1,2,3), (1,2,4), (1,2,5), (1,2,6), (1,2,7), (1,2,8), (1,2,9),
(1,2,10), (1,2,11), (1,2,12), (1,2,13), (1,2,14), (1,2,15), (1,2,16), (1,2,17),
(1,2,18), (1,2,19), (1,2,20), (1,2,21), (1,2,22), (1,2,23), (1,2,24), (1,2,25),
(1,2,26), (1,2,27), (1,2,28), (1,2,29), (1,2,30), (1,2,31), (1,2,32), (1,2,33),
(1,2,34), (1,2,35), (1,2,36), (1,2,37), (1,2,38), (1,2,39), (1,2,40), (1,2,41),
(1,2,42), (1,2,43), (1,2,44), (1,2,45), (1,2,46), (1,2,47), (1,2,48), (1,2,49),
(1,6,0), (1,6,1), (1,6,2), (1,6,3), (1,6,4), (1,6,5), (1,6,6), (1,6,7),
(1,6,8), (1,6,9), (1,6,10), (1,6,11), (1,6,12), (1,6,13), (1,6,14), (1,6,15),
(1,6,16), (1,6,17), (1,6,18), (1,6,19), (1,6,20), (1,6,21), (1,6,22), (1,6,23),
(1,6,24), (1,6,25), (1,6,26), (1,6,27), (1,6,28), (1,6,29), (1,6,30), (1,6,31),
(1,6,32), (1,6,33), (1,6,34), (1,6,35), (1,6,36), (1,6,37), (1,6,38), (1,6,39),
(1,6,40), (1,6,41), (1,6,42), (1,6,43), (1,6,44), (1,6,45), (1,6,46), (1,6,47),
(1,6,48), (1,6,49), (1,7,0), (1,7,1), (1,7,2), (1,7,3), (1,7,4), (1,7,5),
(1,7,6), (1,7,7), (1,7,8), (1,7,9), (1,7,10), (1,7,11), (1,7,12), (1,7,13),
(1,7,14), (1,7,15), (1,7,16), (1,7,17), (1,7,18), (1,7,19), (1,7,20), (1,7,21),
(1,7,22), (1,7,23), (1,7,24), (1,7,25), (1,7,26), (1,7,27), (1,7,28), (1,7,29),
  (1,7,30), (1,7,31), (1,7,32), (1,7,33), (1,7,34), (1,7,35), (1,7,38), (1,7,39),
(1,7,90), (1,7,41), (1,7,43), (1,7,48), (1,7,49), (1,9,0), (1,9,1), (1,9,2),
(1,9,3), (1,9,4), (1,9,5), (1,9,6), (1,9,7), (1,9,8), (1,9,9), (1,9,10),
(1,9,11), (1,9,12), (1,9,13), (1,9,14), (1,9,15), (1,9,16), (1,9,17), (1,9,18),
(1,9,19), (1,9,20), (1,9,21), (1,9,22), (1,9,23), (1,9,24), (1,9,25), (1,9,26),
(1,9,29), (1,9,32), (1,9,35), (1,9,38), (1,10,0), (1,10,1), (1,10,2), (1,10,3),
(1,10,4), (1,10,5), (1,10,6), (1,10,7), (1,10,8), (1,10,9), (1,10,10),
(1,10,11), (1,10,13), (1,10,14), (1,10,15), (1,10,16), (1,10,17), (1,10,18),
(1,10,22), (1,10,24), (1,10,25), (1,10,26), (1,10,28), (1,10,131), (1,10,33),
(1,10,84), (1,10,35), (1,10,40), (1,10,42), (1,10,49), (1,11,0), (1,11,1),
(1,11,2), (1,11,3), (1,11,4), (1,11,5), (1,11,6), (1,11,7), (1,11,8), (1,11,9),
(1,11,10), (1,11,11), (1,11,12), (1,11,13), (1,11,14), (1,11,15), (1,11,16),
(1,11,17), (1,11,18), (1,11,19), (1,11,20), (1,11,21), (1,11,22), (1,11,23),
(1,11,24), (1,11,25), (1,11,26), (1,11,27), (1,11,28), (1,11,30), (1,11,31),
(1,11,32), (1,11,33), (1,11,34), (1,11,35), (1,11,37), (1,11,39), (1,11,40),
(1,11,42), (1,11,44), (1,11,45), (1,11,47), (1,11,48), (1,14,104), (1,14,58),
(1,14,12), (1,14,13), (1,14,15), (1,14,16), (1,14,17), (1,14,34), (1,15,0),
(1,15,1), (1,15,2), (1,15,3), (1,15,4), (1,15,5), (1,15,7), (1,15,9),
(1,15,15), (1,15,27), (1,15,49), (1,16,0), (1,16,1), (1,16,3), (1,17,4),
(1,19,1);
--#
-- source: t/partition.test:451
SELECT COUNT(*) FROM t1 WHERE b NOT IN ( 1,2,6,7,9,10,11 );
--#
-- source: t/partition.test:452
SELECT SUM(c) FROM t1 WHERE b NOT IN ( 1,2,6,7,9,10,11 );
--#
-- source: t/partition.test:453
ALTER TABLE t1 DROP INDEX b;
--#
-- source: t/partition.test:456
ALTER TABLE t1 ADD INDEX b USING HASH (b);
--#
-- source: t/partition.test:463
CREATE TABLE `t1` (
  `c1` int(11) DEFAULT NULL,
  KEY `c1` (`c1`)
) DEFAULT CHARSET=latin1;
--#
-- source: t/partition.test:473
INSERT INTO `t1` VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),(11),(12),(13),(14),(15),(16),(17),(18),(19),(20);
--#
-- source: t/partition.test:474
INSERT INTO `t2` VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),(11),(12),(13),(14),(15),(16),(17),(18),(19),(20);
--#
-- source: t/partition.test:477
EXPLAIN SELECT c1 FROM t1 WHERE (c1 > 10 AND c1 < 13) OR (c1 > 17 AND c1 < 20);
--#
-- source: t/partition.test:480
SELECT c1 FROM t1 WHERE (c1 > 10 AND c1 < 13) OR (c1 > 17 AND c1 < 20);
--#
-- source: t/partition.test:481
SHOW STATUS LIKE 'Handler_read_%';
--#
-- source: t/partition.test:483
EXPLAIN SELECT c1 FROM t2 WHERE (c1 > 10 AND c1 < 13) OR (c1 > 17 AND c1 < 20);
--#
-- source: t/partition.test:486
SELECT c1 FROM t2 WHERE (c1 > 10 AND c1 < 13) OR (c1 > 17 AND c1 < 20);
--#
-- source: t/partition.test:509
EXPLAIN SELECT c1 FROM t1 WHERE (c1 > 2 AND c1 < 5);
--#
-- source: t/partition.test:512
SELECT c1 FROM t1 WHERE (c1 > 2 AND c1 < 5);
--#
-- source: t/partition.test:515
EXPLAIN SELECT c1 FROM t2 WHERE (c1 > 2 AND c1 < 5);
--#
-- source: t/partition.test:518
SELECT c1 FROM t2 WHERE (c1 > 2 AND c1 < 5);
--#
-- source: t/partition.test:521
EXPLAIN SELECT c1 FROM t1 WHERE (c1 > 12 AND c1 < 15);
--#
-- source: t/partition.test:524
SELECT c1 FROM t1 WHERE (c1 > 12 AND c1 < 15);
--#
-- source: t/partition.test:527
EXPLAIN SELECT c1 FROM t2 WHERE (c1 > 12 AND c1 < 15);
--#
-- source: t/partition.test:530
SELECT c1 FROM t2 WHERE (c1 > 12 AND c1 < 15);
--#
-- source: t/partition.test:560
SELECT * FROM t1 LIMIT 1;
--#
-- source: t/partition.test:568
create table t1 (id int auto_increment, s1 int, primary key (id));
--#
-- source: t/partition.test:571
insert into t1 values (null,6);
--#
-- source: t/partition.test:587
create table t1 (a int)
partition by key(a)
partitions 0.2+e1;
--#
-- source: t/partition.test:591
create table t1 (a int)
partition by key(a)
partitions -1;
--#
-- source: t/partition.test:599
create table t1 (a int)
partition by key(a)
partitions 1e+300;
--#
-- source: t/partition.test:613
call pz();
--#
-- source: t/partition.test:615
drop procedure pz;
--#
-- source: t/partition.test:639
create table t1 (a bigint unsigned)
partition by hash (a);
--#
-- source: t/partition.test:641
insert into t1 values (0xFFFFFFFFFFFFFFFD);
--#
-- source: t/partition.test:642
insert into t1 values (0xFFFFFFFFFFFFFFFE);
--#
-- source: t/partition.test:643
select * from t1 where (a + 1) < 10;
--#
-- source: t/partition.test:644
select * from t1 where (a + 1) > 10;
--#
-- source: t/partition.test:654
alter table t1 add partition (partition p1 values less than (2));
--#
-- source: t/partition.test:656
alter table t1 reorganize partition p1 into (partition p1 values less than (3));
--#
-- source: t/partition.test:663
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key(a,b))
partition by key (a);
--#
-- source: t/partition.test:684
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key(a,b))
partition by key (a, b);
--#
-- source: t/partition.test:809
CREATE TABLE t1 (
a int not null)
partition by key(a);
--#
-- source: t/partition.test:816
insert into t1 values (3);
--#
-- source: t/partition.test:817
insert into t1 values (4);
--#
-- source: t/partition.test:831
INSERT INTO t1 VALUES
(1, 'desk organiser', '2003-10-15'),
(2, 'CD player', '1993-11-05'),
(3, 'TV set', '1996-03-10'),
(4, 'bookcase', '1982-01-10'),
(5, 'exercise bike', '2004-05-09'),
(6, 'sofa', '1987-06-05'),
(7, 'popcorn maker', '2001-11-22'),
(8, 'acquarium', '1992-08-04'),
(9, 'study desk', '1984-09-16'),
(10, 'lava lamp', '1998-12-25');
--#
-- source: t/partition.test:843
SELECT * from t1 ORDER BY a;
--#
-- source: t/partition.test:844
ALTER TABLE t1 DROP PARTITION p0;
--#
-- source: t/partition.test:859
truncate t1;
--#
-- source: t/partition.test:868
CREATE TABLE t1 (a int, b int, primary key(a,b))
PARTITION BY KEY(b,a) PARTITIONS 4;
--#
-- source: t/partition.test:871
insert into t1 values (0,0),(1,1),(2,2),(3,3),(4,4),(5,5),(6,6);
--#
-- source: t/partition.test:872
select * from t1 where a = 4;
--#
-- source: t/partition.test:882
INSERT INTO t1 VALUES (0,0),(1,1),(2,2),(3,3),(4,4),(5,5),(6,6);
--#
-- source: t/partition.test:883
SELECT * FROM t1 WHERE c1 = 4;
--#
-- source: t/partition.test:905
REPLACE t1 SET a = 4;
--#
-- source: t/partition.test:915
insert into t1 values (2), (3);
--#
-- source: t/partition.test:925
CREATE TABLE t1 (a int)
PARTITION BY HASH(a)
PARTITIONS 5;
--#
-- source: t/partition.test:942
update t1 set a = 5;
--#
-- source: t/partition.test:967
alter table t1 reorganize partition p2 into (partition p2 values less than (30));
--#
-- source: t/partition.test:984
ALTER TABLE t1 REORGANIZE PARTITION x0,x1,x2 INTO
(PARTITION x1 VALUES LESS THAN (6));
--#
-- source: t/partition.test:1009
insert into t1 values(10,10,'10');
--#
-- source: t/partition.test:1010
insert into t1 values(2,2,'2');
--#
-- source: t/partition.test:1011
select * from t1 where f1 = 2;
--#
-- source: t/partition.test:1023
insert into t1 values(10,1);
--#
-- source: t/partition.test:1024
select * from t1 where f1 = 10;
--#
-- source: t/partition.test:1032
set @old_default_engine= @@session.default_storage_engine;
--#
-- source: t/partition.test:1033
set session default_storage_engine= 'innodb';
--#
-- source: t/partition.test:1039
set session default_storage_engine= @old_default_engine;
--#
-- source: t/partition.test:1044
create table t1 (f_int1 integer, f_int2 integer, primary key (f_int1))
  partition by hash(f_int1) partitions 2;
--#
-- source: t/partition.test:1047
replace into t1 values (1,1),(2,2);
--#
-- source: t/partition.test:1054
alter table t1 add partition (partition x3 values in (30));
--#
-- source: t/partition.test:1075
alter table t1 remove partitioning;
--#
-- source: t/partition.test:1138
INSERT INTO t1 SET f_int1 = NULL , f_int2 = -20, f_char1 = CAST(-20 AS CHAR),
                   f_char2 = CAST(-20 AS CHAR), f_charbig = '#NULL#';
--#
-- source: t/partition.test:1140
SELECT * FROM t1 WHERE f_int1 IS NULL;
--#
-- source: t/partition.test:1157
INSERT INTO t1 SET f_int1 = 2, f_int2 = 2, f_char1 = '2', f_char2 = '2', f_charbig = '===2===';
--#
-- source: t/partition.test:1168
create procedure p ()
begin
create table t1 (s1 mediumint,s2 mediumint)
partition by list (s2)
(partition p1 values in (0),
 partition p2 values in (1));
end//

call p()//
drop procedure p//
drop table t1;

create procedure p ()
begin
create table t1 (a int not null,b int not null,c int not null,primary key (a,b))
partition by range (a)
subpartition by hash (a+b)
(partition x1 values less than (1)
 (subpartition x11,
  subpartition x12),
 partition x2 values less than (5)
 (subpartition x21,
  subpartition x22));
end//

call p()//
drop procedure p//
drop table t1//
delimiter ;//






create table t1 (a int,b int,c int,key(a,b))
partition by range (a)
partitions 3
(partition x1 values less than (0),
 partition x2 values less than (10),
 partition x3 values less than maxvalue);

insert into t1 values (NULL, 1, 1);
insert into t1 values (0, 1, 1);
insert into t1 values (12, 1, 1);

--sorted_result
select partition_name, partition_description, table_rows
from information_schema.partitions where table_schema ='test';
SHOW CREATE TABLE t1;
drop table t1;


--error ER_MULTIPLE_DEF_CONST_IN_LIST_PART_ERROR
create table t1 (a int,b int, c int)
partition by list(a)
partitions 2
(partition x123 values in (11,12),
 partition x234 values in (1 ,NULL, NULL));

--error ER_MULTIPLE_DEF_CONST_IN_LIST_PART_ERROR
create table t1 (a int,b int, c int)
partition by list(a)
partitions 2
(partition x123 values in (11, NULL),
 partition x234 values in (1 ,NULL));

create table t1 (a int,b int, c int)
partition by list(a)
partitions 2
(partition x123 values in (11, 12),
 partition x234 values in (5, 1));
--error ER_NO_PARTITION_FOR_GIVEN_VALUE
insert into t1 values (NULL,1,1);
drop table t1;

create table t1 (a int,b int, c int)
partition by list(a)
partitions 2
(partition x123 values in (11, 12),
 partition x234 values in (NULL, 1));

insert into t1 values (11,1,6);
insert into t1 values (NULL,1,1);

--sorted_result
select partition_name, partition_description, table_rows
from information_schema.partitions where table_schema ='test';
drop table t1;




create table t1 (a int)
partition by list (a)
(partition p0 values in (1));

--error ER_PARSE_ERROR
alter table t1 rebuild partition;

drop table t1;




create table t1 (a int)
partition by list (a)
(partition p0 values in (5));

--error ER_NO_PARTITION_FOR_GIVEN_VALUE
insert into t1 values (0);

drop table t1;




create table t1 (a int)
partition by range (a) subpartition by hash (a)
(partition p0 values less than (100));

show create table t1;
alter table t1 add partition (partition p1 values less than (200)
(subpartition subpart21));

show create table t1;

drop table t1;

create table t1 (a int)
partition by key (a);

show create table t1;
alter table t1 add partition (partition p1);
show create table t1;

drop table t1;




--error ER_PARSE_ERROR
create table t1 (a int, b int)
partition by range (a)
subpartition by hash(a)
(partition p0 values less than (0) (subpartition sp0),
 partition p1 values less than (1));

--error ER_PARSE_ERROR
create table t1 (a int, b int)
partition by range (a)
subpartition by hash(a)
(partition p0 values less than (0),
 partition p1 values less than (1) (subpartition sp0));




--error ER_PARSE_ERROR
create table t1 (a int, b int)
partition by list (a)
subpartition by hash(a)
(partition p0 values in (0),
 partition p1 values in (1) (subpartition sp0));





--error ER_SUBPARTITION_ERROR
create table t1 (a int)
partition by hash (a)
(partition p0 (subpartition sp0));




create table t1 (a int)
partition by range (a)
(partition p0 values less than (1));

--error ER_PARTITION_WRONG_VALUES_ERROR
alter table t1 add partition (partition p1 values in (2));
--error ER_PARTITION_REQUIRES_VALUES_ERROR
alter table t1 add partition (partition p1);

drop table t1;

create table t1 (a int)
partition by list (a)
(partition p0 values in (1));

--error ER_PARTITION_WRONG_VALUES_ERROR
alter table t1 add partition (partition p1 values less than (2));
--error ER_PARTITION_REQUIRES_VALUES_ERROR
alter table t1 add partition (partition p1);

drop table t1;

create table t1 (a int)
partition by hash (a)
(partition p0);

--error ER_PARTITION_WRONG_VALUES_ERROR
alter table t1 add partition (partition p1 values less than (2));
--error ER_PARTITION_WRONG_VALUES_ERROR
alter table t1 add partition (partition p1 values in (2));

drop table t1;




create table t1 (a int)
partition by list (a)
(partition p0 values in (1));

--error ER_PARSE_ERROR
alter table t1 rebuild partition;

drop table t1;




create table t2 (s1 int not null auto_increment, primary key (s1)) partition by list (s1) (partition p1 values in (1),partition p2 values in (2),partition p3 values in (3),partition p4 values in (4));
insert into t2 values (null),(null),(null);
select * from t2;
select * from t2 where s1 < 2;
update t2 set s1 = s1 + 1 order by s1 desc;
select * from t2 where s1 < 3;
select * from t2 where s1 = 2;
drop table t2;




--error ER_PARTITION_NO_TEMPORARY
create temporary table t1 (a int) partition by hash(a);





create table t1 (a int, b int) partition by list (a)
  (partition p1 values in (1), partition p2 values in (2));
--error ER_UNIQUE_KEY_NEED_ALL_FIELDS_IN_PF
alter table t1 add primary key (b);
show create table t1;
drop table t1;











create table t1 (a int unsigned not null auto_increment primary key)
partition by key(a);
alter table t1 rename t2, add c char(10), comment "no comment";
show create table t2;

drop table t2;




create table t1 (f1 int) partition by hash (f1) as select 1;
drop table t1;




prepare stmt1 from 'create table t1 (s1 int) partition by hash (s1)';
execute stmt1;
--error ER_TABLE_EXISTS_ERROR
execute stmt1;
drop table t1;




delimiter |;
eval CREATE PROCEDURE test.p1(IN i INT)
BEGIN
  DECLARE CONTINUE HANDLER FOR sqlexception BEGIN END;
  DROP TABLE IF EXISTS t1;
  CREATE TABLE t1 (num INT,PRIMARY KEY(num));
  START TRANSACTION;
    INSERT INTO t1 VALUES(i);
    savepoint t1_save;
    INSERT INTO t1 VALUES (14);
    ROLLBACK to savepoint t1_save;
    COMMIT;
END|
delimiter ;|
CALL test.p1(12);
CALL test.p1(13);
drop table t1;
drop procedure test.p1;




CREATE TABLE t1 (a int not null)
partition by key(a)
(partition p0 COMMENT='first partition');
drop table t1;




CREATE TABLE t1 (`a b` int not null)
partition by key(`a b`);
drop table t1;

CREATE TABLE t1 (`a b` int not null)
partition by hash(`a b`);
drop table t1;





create table t1 (f1 integer) partition by range(f1)
(partition p1 values less than (0), partition p2 values less than (10));
insert into t1 set f1 = null;
select * from t1 where f1 is null;
analyze table t1;
explain select * from t1 where f1 is null;
drop table t1;

create table t1 (f1 integer) partition by list(f1)
(partition p1 values in (1), partition p2 values in (null));
insert into t1 set f1 = null;
insert into t1 set f1 = 1;
select * from t1 where f1 is null or f1 = 1;
drop table t1;

create table t1 (f1 smallint)
partition by list (f1) (partition p0 values in (null));
insert into t1 values (null);
select * from t1 where f1 is null;
select * from t1 where f1 < 1;
select * from t1 where f1 <= NULL;
select * from t1 where f1 < NULL;
select * from t1 where f1 >= NULL;
select * from t1 where f1 > NULL;
select * from t1 where f1 > 1;
drop table t1;

create table t1 (f1 smallint)
partition by range (f1) (partition p0 values less than (0));
insert into t1 values (null);
select * from t1 where f1 is null;
drop table t1;

create table t1 (f1 integer) partition by list(f1)
(
 partition p1 values in (1),
 partition p2 values in (NULL),
 partition p3 values in (2),
 partition p4 values in (3),
 partition p5 values in (4)
);

insert into t1 values (1),(2),(3),(4),(null);
select * from t1 where f1 < 3;
analyze table t1;
explain select * from t1 where f1 < 3;
select * from t1 where f1 is null;
explain select * from t1 where f1 is null;
drop table t1;

create table t1 (f1 int) partition by list(f1 div 2)
(
 partition p1 values in (1),
 partition p2 values in (NULL),
 partition p3 values in (2),
 partition p4 values in (3),
 partition p5 values in (4)
);

insert into t1 values (2),(4),(6),(8),(null);
select * from t1 where f1 < 3;
analyze table t1;
explain select * from t1 where f1 < 3;
select * from t1 where f1 is null;
explain select * from t1 where f1 is null;
drop table t1;

create table t1 (a int) partition by LIST(a) (
  partition pn values in (NULL),
  partition p0 values in (0),
  partition p1 values in (1),
  partition p2 values in (2)
);
insert into t1 values (NULL),(0),(1),(2);
select * from t1 where a is null or a < 2;
analyze table t1;
explain select * from t1 where a is null or a < 2;
select * from t1 where a is null or a < 0 or a > 1;
explain select * from t1 where a is null or a < 0 or a > 1;
drop table t1;




CREATE TABLE t1 (id INT NOT NULL PRIMARY KEY, name VARCHAR(20)) 
DEFAULT CHARSET=latin1
PARTITION BY RANGE(id)
(PARTITION p0  VALUES LESS THAN (10),
PARTITION p1 VALUES LESS THAN (20),
PARTITION p2 VALUES LESS THAN (30));
analyze table t1;
--replace_column 6 0 7 0 8 0 9 0 12 NULL 13 NULL 14 NULL
SHOW TABLE STATUS;
DROP TABLE t1;




--error ER_PARTITION_CONST_DOMAIN_ERROR
create table t1 (a bigint unsigned)
partition by list (a)
(partition p0 values in (0-1));

create table t1 (a bigint unsigned)
partition by range (a)
(partition p0 values less than (10));

--error ER_NO_PARTITION_FOR_GIVEN_VALUE
insert into t1 values (0xFFFFFFFFFFFFFFFF);

drop table t1;




create table t1 (a int)
partition by list (a)
(partition `s1 s2` values in (0));
drop table t1;

create table t1 (a int)
partition by list (a)
(partition `7` values in (0));
drop table t1;

--error ER_WRONG_PARTITION_NAME
create table t1 (a int)
partition by list (a)
(partition `s1 s2 ` values in (0));

--error ER_WRONG_PARTITION_NAME
create table t1 (a int)
partition by list (a)
subpartition by hash (a)
(partition p1 values in (0) (subpartition `p1 p2 `));




CREATE TABLE t1 (a int)
PARTITION BY LIST (a)
(PARTITION p0 VALUES IN (NULL));
SHOW CREATE TABLE t1;
DROP TABLE t1;

--error ER_NULL_IN_VALUES_LESS_THAN
CREATE TABLE t1 (a int)
PARTITION BY RANGE(a)
(PARTITION p0 VALUES LESS THAN (NULL));




create table t1 (s1 int auto_increment primary key)
partition by list (s1)
(partition p1 values in (1),
 partition p2 values in (2),
 partition p3 values in (3));
insert into t1 values (null);
insert into t1 values (null);
insert into t1 values (null);
analyze table t1;
select auto_increment from information_schema.tables where table_name='t1';
select * from t1;
drop table t1;




create table t1 (a int)
partition by key(a);
insert into t1 values (1);
create index inx1 on t1(a);
drop table t1;




--error ER_PARTITION_MERGE_ERROR
create table t1 (a int)
partition by key (a)
(partition p0 engine = MERGE);




create table t1 (a varchar(1))
partition by key (a)
as select 'a';

show create table t1;
drop table t1;




CREATE TABLE t1 (a int) PARTITION BY KEY(a);
INSERT into t1 values (1), (2);
analyze table t1;
--replace_column 9 0 12 NULL 13 NULL 14 NULL
SHOW TABLE STATUS;
DELETE from t1 where a = 1;
analyze table t1;
--replace_column 9 0 12 NULL 13 NULL 14 NULL
SHOW TABLE STATUS;
ALTER TABLE t1 OPTIMIZE PARTITION p0;
analyze table t1;
--replace_column 12 NULL 13 NULL 14 NULL
SHOW TABLE STATUS;
DROP TABLE t1;




CREATE TABLE t1 (a int, index(a)) PARTITION BY KEY(a);
ALTER TABLE t1 DISABLE KEYS;
ALTER TABLE t1 ENABLE KEYS;
DROP TABLE t1;





create table t1 (a int)
partition by key (a);

REPAIR TABLE t1;
OPTIMIZE TABLE t1;
CHECK TABLE t1;
ANALYZE TABLE t1;

drop table t1;




--disable_warnings
drop procedure if exists mysqltest_1;
--enable_warnings

create table t1 (a int)
partition by list (a)
(partition p0 values in (0));

insert into t1 values (0);
delimiter;
--#
-- source: t/partition_binlog.test:17
INSERT INTO t1 VALUES (1), (10), (100), (1000);
--#
-- source: t/partition_binlog.test:25
ALTER TABLE t1 TRUNCATE PARTITION p1;
--#
-- source: t/partition_binlog.test:27
ALTER TABLE t1 DROP PARTITION p1;
--#
-- source: t/partition_binlog.test:30
ALTER TABLE t1 ANALYZE PARTITION p1;
--#
-- source: t/partition_binlog.test:31
ALTER TABLE t1 CHECK PARTITION p1;
--#
-- source: t/partition_binlog.test:32
ALTER TABLE t1 OPTIMIZE PARTITION p1;
--#
-- source: t/partition_binlog.test:33
ALTER TABLE t1 REPAIR PARTITION p1;
--#
-- source: t/partition_binlog.test:35
ALTER TABLE t1 ANALYZE PARTITION p0;
--#
-- source: t/partition_binlog.test:36
ALTER TABLE t1 CHECK PARTITION p0;
--#
-- source: t/partition_binlog.test:37
ALTER TABLE t1 OPTIMIZE PARTITION p0;
--#
-- source: t/partition_binlog.test:38
ALTER TABLE t1 REPAIR PARTITION p0;
--#
-- source: t/partition_binlog.test:39
ALTER TABLE t1 TRUNCATE PARTITION p0;
--#
-- source: t/partition_binlog_stmt.test:16
CREATE TABLE t1
(id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
 name TINYBLOB NOT NULL,
 modified TIMESTAMP DEFAULT '0000-00-00 00:00:00',
 INDEX namelocs (name(255))) ENGINE = InnoDB
PARTITION BY HASH(id) PARTITIONS 2;
--#
-- source: t/partition_binlog_stmt.test:25
INTO TABLE t1 (name);
--#
-- source: t/partition_charset.test:20
insert into t1 values (1),(3);
--#
-- source: t/partition_check_myisam.test:6
CREATE TABLE t1 (c1 INT, PRIMARY KEY (c1)) ENGINE=INNODB;
--#
-- source: t/partition_check_myisam.test:7
CREATE TABLE t2 (c1 INT, PRIMARY KEY (c1),
                 FOREIGN KEY (c1) REFERENCES t1 (c1)
                 ON DELETE CASCADE)
ENGINE=INNODB;
--#
-- source: t/partition_check_myisam.test:12
ALTER TABLE t1 PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_check_myisam.test:14
ALTER TABLE t2 PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_column.test:23
INSERT INTO t1 VALUES(1, 'Ann', 'dep1', 'Russia');
--#
-- source: t/partition_column.test:24
INSERT INTO t1 VALUES(2, 'Bob', 'dep1', 'Croatia');
--#
-- source: t/partition_column.test:25
INSERT INTO t1 VALUES(3, 'Cecil', 'dep2', 'Russia');
--#
-- source: t/partition_column.test:27
INSERT INTO t1 VALUES(3, 'Dan', 'dep2', 'Croatia');
--#
-- source: t/partition_column.test:29
SELECT PARTITION_NAME,TABLE_ROWS
FROM INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_NAME = 't1';
--#
-- source: t/partition_column.test:33
SELECT * FROM t1 WHERE department = 'dep2' and country = 'Croatia';
--#
-- source: t/partition_column.test:34
SELECT * FROM t1 WHERE department = 'dep1' and country = 'Croatia';
--#
-- source: t/partition_column.test:111
insert into t1 values (0x00410000);
--#
-- source: t/partition_column.test:112
select hex(a) from t1 where a like 'A_';
--#
-- source: t/partition_column.test:114
explain select hex(a) from t1 where a like 'A_';
--#
-- source: t/partition_column.test:119
insert into t1 values ('A_');
--#
-- source: t/partition_column.test:136
select * from t1 where a > 'B' collate latin1_bin;
--#
-- source: t/partition_column.test:137
select * from t1 where a <> 'B' collate latin1_bin;
--#
-- source: t/partition_column.test:148
insert into t1 values ('A','A');
--#
-- source: t/partition_column.test:149
select * from t1 where b <> 'a' collate latin1_bin AND
                       a = 'A' collate latin1_bin;
--#
-- source: t/partition_column.test:169
set @@sql_mode=allow_invalid_dates;
--#
-- source: t/partition_column.test:200
select partition_method, partition_expression, partition_description
  from information_schema.partitions where table_name = "t1";
--#
-- source: t/partition_column.test:211
create table t1 (a int, b int)
partition by list columns(a,b)
( partition p0 values in ((maxvalue, 0)));
--#
-- source: t/partition_column.test:219
alter table t1 add partition
(partition p1 values in (maxvalue, maxvalue));
--#
-- source: t/partition_column.test:226
create table t1 (a int, b int)
partition by key (a,a);
--#
-- source: t/partition_column.test:240
insert into t1 values (NULL),(0),(1),(2),(2),(4),(4),(4),(8),(8);
--#
-- source: t/partition_column.test:241
select * from t1 where NULL <= a;
--#
-- source: t/partition_column.test:244
explain select * from t1 where a is null;
--#
-- source: t/partition_column.test:245
select * from t1 where a <= 1;
--#
-- source: t/partition_column.test:253
select * from t1 where a <= NULL;
--#
-- source: t/partition_column.test:272
insert into t1 values (3, NULL);
--#
-- source: t/partition_column.test:273
insert into t1 values (NULL, 1);
--#
-- source: t/partition_column.test:275
insert into t1 values (1, NULL);
--#
-- source: t/partition_column.test:276
insert into t1 values (2, NULL);
--#
-- source: t/partition_column.test:278
insert into t1 values (2,2);
--#
-- source: t/partition_column.test:279
select * from t1 where a = 1;
--#
-- source: t/partition_column.test:280
select * from t1 where a = 2;
--#
-- source: t/partition_column.test:281
select * from t1 where a > 8;
--#
-- source: t/partition_column.test:282
select * from t1 where a not between 8 and 8;
--#
-- source: t/partition_column.test:346
insert into t1 values (1,'a','b',1),(2,'a','b',2),(3,'a','b',3);
--#
-- source: t/partition_column.test:347
insert into t1 values (1,'b','c',1),(2,'b','c',2),(3,'b','c',3);
--#
-- source: t/partition_column.test:348
insert into t1 values (1,'c','d',1),(2,'c','d',2),(3,'c','d',3);
--#
-- source: t/partition_column.test:349
insert into t1 values (1,'d','e',1),(2,'d','e',2),(3,'d','e',3);
--#
-- source: t/partition_column.test:350
select * from t1 where (a = 1 AND b < 'd' AND (c = 'b' OR (c = 'c' AND d = 1)) OR
                       (a = 1 AND b >= 'a' AND (c = 'c' OR (c = 'd' AND d = 2))));
--#
-- source: t/partition_column.test:362
insert into t1 values (1, 'A', 1);
--#
-- source: t/partition_column.test:364
explain select * from t1 where a = 1 AND b <= 'A' and c = 1;
--#
-- source: t/partition_column.test:365
select * from t1 where a = 1 AND b <= 'A' and c = 1;
--#
-- source: t/partition_column.test:371
insert into t1 (a) values ('a');
--#
-- source: t/partition_column.test:372
select * from t1 where a = 'a';
--#
-- source: t/partition_column.test:409
insert into t1 values (99,998);
--#
-- source: t/partition_column.test:410
select * from t1 where b = 998;
--#
-- source: t/partition_column.test:413
create table t1 as select to_seconds(null) as to_seconds;
--#
-- source: t/partition_column.test:414
select data_type from information_schema.columns
where column_name='to_seconds';
--#
-- source: t/partition_column.test:419
create table t1 (a int, b int)
partition by list columns(a,b)
(partition p0 values in ((maxvalue,maxvalue)));
--#
-- source: t/partition_column.test:431
select partition_method from information_schema.partitions where table_name='t1';
--#
-- source: t/partition_column.test:438
insert into t1 values ('F23456');
--#
-- source: t/partition_column.test:472
insert into t1 values (11,0);
--#
-- source: t/partition_column.test:473
insert into t1 values (0,1),(1,1),(2,1),(3,1),(3,4),(4,9),(9,1);
--#
-- source: t/partition_column.test:482
explain select * from t1 where b < 2;
--#
-- source: t/partition_column.test:483
select * from t1 where b < 2;
--#
-- source: t/partition_column.test:484
explain select * from t1 where b < 4;
--#
-- source: t/partition_column.test:485
select * from t1 where b < 4;
--#
-- source: t/partition_column.test:487
alter table t1 reorganize partition p1 into
(partition p11 values less than (2,2),
 partition p12 values less than (3,3));
--#
-- source: t/partition_column.test:492
alter table t1 reorganize partition p0 into
(partition p01 values less than (0,3),
 partition p02 values less than (1,1));
--#
-- source: t/partition_column.test:497
alter table t1 reorganize partition p2 into
(partition p2 values less than(9,6,1));
--#
-- source: t/partition_column.test:501
alter table t1 reorganize partition p2 into
(partition p2 values less than (10));
--#
-- source: t/partition_column.test:504
alter table t1 reorganize partition p2 into
(partition p21 values less than (4,7),
 partition p22 values less than (9,5));
--#
-- source: t/partition_column.test:518
insert into t1 values (1000,1000);
--#
-- source: t/partition_column.test:525
alter table t1 add partition
(partition p1 values less than ('b','c','d'));
--#
-- source: t/partition_column_prune.test:6
drop table if exists t1,t2,t3,t4,t5,t6,t7,t8,t9;
--#
-- source: t/partition_column_prune.test:12
insert into t1 values ('a', NULL, 'd');
--#
-- source: t/partition_column_prune.test:14
explain select * from t1 where a = 'a' AND c = 'd';
--#
-- source: t/partition_column_prune.test:15
select * from t1 where a = 'a' AND c = 'd';
--#
-- source: t/partition_column_prune.test:28
insert into t1 values (5),(15),(25),(35),(45),(55),(65);
--#
-- source: t/partition_column_prune.test:40
insert into t2 values (5),(15),(25),(35),(45),(55),(65);
--#
-- source: t/partition_column_prune.test:44
explain select * from t1 where a > 35 and a < 45;
--#
-- source: t/partition_column_prune.test:45
explain select * from t2 where a > 35 and a < 45;
--#
-- source: t/partition_column_prune.test:64
insert into t1 values (2,5), (2,15), (2,25),
  (4,5), (4,15), (4,25), (6,5), (6,15), (6,25);
--#
-- source: t/partition_column_prune.test:69
explain select * from t1 where a=2;
--#
-- source: t/partition_column_prune.test:70
explain select * from t1 where a=4;
--#
-- source: t/partition_column_prune.test:73
explain select * from t1 where a=2 and b < 22;
--#
-- source: t/partition_datatype.test:15
create table t1 (a bit not null) partition by key (a);
--#
-- source: t/partition_datatype.test:16
insert into t1 values (b'1');
--#
-- source: t/partition_datatype.test:17
select hex(a) from t1 where a = b'1';
--#
-- source: t/partition_datatype.test:19
create table t1 (a tinyint not null) partition by key (a);
--#
-- source: t/partition_datatype.test:23
create table t1 (a smallint not null) partition by key (a);
--#
-- source: t/partition_datatype.test:27
create table t1 (a mediumint not null) partition by key (a);
--#
-- source: t/partition_datatype.test:31
create table t1 (a int not null) partition by key (a);
--#
-- source: t/partition_datatype.test:35
create table t1 (a bigint not null) partition by key (a);
--#
-- source: t/partition_datatype.test:39
create table t1 (a float not null) partition by key (a);
--#
-- source: t/partition_datatype.test:40
insert into t1 values (0.5);
--#
-- source: t/partition_datatype.test:41
select * from t1 where a = 0.5;
--#
-- source: t/partition_datatype.test:43
create table t1 (a double not null) partition by key (a);
--#
-- source: t/partition_datatype.test:47
create table t1 (a decimal(4,2) not null) partition by key (a);
--#
-- source: t/partition_datatype.test:48
insert into t1 values (2.1);
--#
-- source: t/partition_datatype.test:49
select * from t1 where a = 2.1;
--#
-- source: t/partition_datatype.test:51
create table t1 (a date not null) partition by key (a);
--#
-- source: t/partition_datatype.test:52
insert into t1 values ('2001-01-01');
--#
-- source: t/partition_datatype.test:53
select * from t1 where a = '2001-01-01';
--#
-- source: t/partition_datatype.test:55
create table t1 (a datetime not null) partition by key (a);
--#
-- source: t/partition_datatype.test:56
insert into t1 values ('2001-01-01 01:02:03');
--#
-- source: t/partition_datatype.test:57
select * from t1 where a = '2001-01-01 01:02:03';
--#
-- source: t/partition_datatype.test:59
create table t1 (a timestamp not null) partition by key (a);
--#
-- source: t/partition_datatype.test:63
create table t1 (a time not null) partition by key (a);
--#
-- source: t/partition_datatype.test:64
insert into t1 values ('01:02:03');
--#
-- source: t/partition_datatype.test:65
select * from t1 where a = '01:02:03';
--#
-- source: t/partition_datatype.test:67
create table t1 (a year not null) partition by key (a);
--#
-- source: t/partition_datatype.test:68
insert into t1 values ('2001');
--#
-- source: t/partition_datatype.test:69
select * from t1 where a = '2001';
--#
-- source: t/partition_datatype.test:71
create table t1 (a varchar(10) character set utf8mb3 not null) partition by key (a);
--#
-- source: t/partition_datatype.test:72
insert into t1 values ('abc');
--#
-- source: t/partition_datatype.test:73
select * from t1 where a = 'abc';
--#
-- source: t/partition_datatype.test:75
create table t1 (a varchar(300) character set utf8mb3 not null) partition by key (a);
--#
-- source: t/partition_datatype.test:79
create table t1 (a varchar(10) character set latin1 not null) partition by key (a);
--#
-- source: t/partition_datatype.test:83
create table t1 (a varchar(300) character set latin1 not null) partition by key (a);
--#
-- source: t/partition_datatype.test:87
create table t1 (a char(10) character set utf8mb3 not null) partition by key (a);
--#
-- source: t/partition_datatype.test:91
create table t1 (a char(10) character set latin1 not null) partition by key (a);
--#
-- source: t/partition_datatype.test:95
create table t1 (a enum('y','n') not null) partition by key (a);
--#
-- source: t/partition_datatype.test:97
select * from t1 where a = 'y';
--#
-- source: t/partition_datatype.test:99
create table t1 (a set('y','n') not null) partition by key (a);
--#
-- source: t/partition_datatype.test:104
create table t1 (a bit) partition by key (a);
--#
-- source: t/partition_datatype.test:108
select hex(a) from t1 where a is NULL;
--#
-- source: t/partition_datatype.test:111
create table t1 (a tinyint) partition by key (a);
--#
-- source: t/partition_datatype.test:115
create table t1 (a smallint) partition by key (a);
--#
-- source: t/partition_datatype.test:119
create table t1 (a mediumint) partition by key (a);
--#
-- source: t/partition_datatype.test:123
create table t1 (a int) partition by key (a);
--#
-- source: t/partition_datatype.test:127
create table t1 (a bigint) partition by key (a);
--#
-- source: t/partition_datatype.test:131
create table t1 (a float) partition by key (a);
--#
-- source: t/partition_datatype.test:135
create table t1 (a double) partition by key (a);
--#
-- source: t/partition_datatype.test:139
create table t1 (a decimal(4,2)) partition by key (a);
--#
-- source: t/partition_datatype.test:143
create table t1 (a date) partition by key (a);
--#
-- source: t/partition_datatype.test:147
create table t1 (a datetime) partition by key (a);
--#
-- source: t/partition_datatype.test:151
create table t1 (a timestamp null) partition by key (a);
--#
-- source: t/partition_datatype.test:155
create table t1 (a time) partition by key (a);
--#
-- source: t/partition_datatype.test:159
create table t1 (a year) partition by key (a);
--#
-- source: t/partition_datatype.test:163
create table t1 (a varchar(10) character set utf8mb3) partition by key (a);
--#
-- source: t/partition_datatype.test:167
create table t1 (a varchar(300) character set utf8mb3) partition by key (a);
--#
-- source: t/partition_datatype.test:171
create table t1 (a varchar(10) character set latin1) partition by key (a);
--#
-- source: t/partition_datatype.test:175
create table t1 (a varchar(300) character set latin1) partition by key (a);
--#
-- source: t/partition_datatype.test:179
create table t1 (a char(10) character set utf8mb3) partition by key (a);
--#
-- source: t/partition_datatype.test:183
create table t1 (a char(10) character set latin1) partition by key (a);
--#
-- source: t/partition_datatype.test:187
create table t1 (a enum('y','n')) partition by key (a);
--#
-- source: t/partition_datatype.test:191
create table t1 (a set('y','n')) partition by key (a);
--#
-- source: t/partition_datatype.test:195
create table t1 (a varchar(3068)) charset latin1 partition by key (a);
--#
-- source: t/partition_datatype.test:196
insert into t1 values ('bbbb');
--#
-- source: t/partition_datatype.test:198
select * from t1 where a = 'aaaa';
--#
-- source: t/partition_datatype.test:199
select * from t1 where a like 'aaa%';
--#
-- source: t/partition_datatype.test:200
select * from t1 where a = 'bbbb';
--#
-- source: t/partition_datatype.test:202
create table t1 (a varchar(3069)) charset latin1 partition by key (a);
--#
-- source: t/partition_datatype.test:209
create table t1 (a varchar(3070) not null) charset latin1 partition by key (a);
--#
-- source: t/partition_datatype.test:217
create table t1 (a varchar(3070)) partition by key (a);
--#
-- source: t/partition_datatype.test:219
create table t1 (a varchar(65533)) charset latin1 partition by key (a);
--#
-- source: t/partition_datatype.test:221
create table t1 (a varchar(65534) not null) charset latin1 partition by key (a);
--#
-- source: t/partition_datatype.test:223
create table t1 (a varchar(65535)) charset latin1 partition by key (a);
--#
-- source: t/partition_datatype.test:232
insert into t1 values (1),(4),(7),(10),(13),(16),(19),(22),(25),(28),(31),(34);
--#
-- source: t/partition_datatype.test:233
select hex(a) from t1 where a = 7;
--#
-- source: t/partition_datatype.test:239
SET @old_time_zone= @@session.time_zone;
--#
-- source: t/partition_datatype.test:240
SET @@session.time_zone = 'UTC';
--#
-- source: t/partition_datatype.test:241
CREATE TABLE t1
(a TIMESTAMP NULL,
 tz varchar(16));
--#
-- source: t/partition_datatype.test:258
INSERT INTO t1 VALUES (NULL, 'UTC');
--#
-- source: t/partition_datatype.test:259
INSERT INTO t1 VALUES ('0000-00-00 00:00:00', 'UTC');
--#
-- source: t/partition_datatype.test:261
INSERT INTO t1 VALUES ('1901-01-01 00:00:00', 'UTCI');
--#
-- source: t/partition_datatype.test:262
INSERT INTO t1 VALUES ('1969-12-31 23:59:59', 'UTCI');
--#
-- source: t/partition_datatype.test:263
INSERT INTO t1 VALUES ('2038-01-19 03:14:08', 'UTCI');
--#
-- source: t/partition_datatype.test:264
INSERT INTO t1 VALUES ('1970-01-01 00:00:00', 'UTCI');
--#
-- source: t/partition_datatype.test:266
INSERT INTO t1 VALUES ('1970-01-01 00:00:01', 'UTC');
--#
-- source: t/partition_datatype.test:267
INSERT INTO t1 VALUES ('1974-02-05 21:28:16', 'UTC');
--#
-- source: t/partition_datatype.test:269
INSERT INTO t1 VALUES ('2038-01-19 03:14:06', 'UTC');
--#
-- source: t/partition_datatype.test:270
INSERT INTO t1 VALUES ('2038-01-19 03:14:07', 'UTC');
--#
-- source: t/partition_datatype.test:272
INSERT INTO t1 VALUES ('2011-03-26 22:59:59', 'UTC');
--#
-- source: t/partition_datatype.test:273
INSERT INTO t1 VALUES ('2011-03-26 23:00:00', 'UTC');
--#
-- source: t/partition_datatype.test:274
INSERT INTO t1 VALUES ('2011-03-26 23:00:01', 'UTC');
--#
-- source: t/partition_datatype.test:275
INSERT INTO t1 VALUES ('2011-10-29 21:59:59', 'UTC');
--#
-- source: t/partition_datatype.test:276
INSERT INTO t1 VALUES ('2011-10-29 22:00:00', 'UTC');
--#
-- source: t/partition_datatype.test:277
INSERT INTO t1 VALUES ('2011-10-29 22:00:01', 'UTC');
--#
-- source: t/partition_datatype.test:278
INSERT INTO t1 VALUES ('2011-10-29 22:59:59', 'UTC');
--#
-- source: t/partition_datatype.test:279
INSERT INTO t1 VALUES ('2011-10-29 23:00:00', 'UTC');
--#
-- source: t/partition_datatype.test:280
INSERT INTO t1 VALUES ('2011-10-29 23:00:01', 'UTC');
--#
-- source: t/partition_datatype.test:281
INSERT INTO t1 VALUES ('2011-10-29 23:59:59', 'UTC');
--#
-- source: t/partition_datatype.test:282
INSERT INTO t1 VALUES ('2011-10-30 00:00:00', 'UTC');
--#
-- source: t/partition_datatype.test:283
INSERT INTO t1 VALUES ('2011-10-30 00:00:01', 'UTC');
--#
-- source: t/partition_datatype.test:285
SET @@session.time_zone = 'Europe/Moscow';
--#
-- source: t/partition_datatype.test:288
INSERT INTO t1 VALUES (NULL, 'Moscow');
--#
-- source: t/partition_datatype.test:289
INSERT INTO t1 VALUES ('0000-00-00 00:00:00', 'Moscow');
--#
-- source: t/partition_datatype.test:291
INSERT INTO t1 VALUES ('0000-00-00 03:00:00', 'MoscowI');
--#
-- source: t/partition_datatype.test:292
INSERT INTO t1 VALUES ('1901-01-01 00:00:00', 'MoscowI');
--#
-- source: t/partition_datatype.test:293
INSERT INTO t1 VALUES ('1969-12-31 23:59:59', 'MoscowI');
--#
-- source: t/partition_datatype.test:294
INSERT INTO t1 VALUES ('1970-01-01 02:29:29', 'MoscowI');
--#
-- source: t/partition_datatype.test:295
INSERT INTO t1 VALUES ('2038-01-19 06:14:08', 'MoscowI');
--#
-- source: t/partition_datatype.test:296
INSERT INTO t1 VALUES ('1970-01-01 03:00:00', 'MoscowI');
--#
-- source: t/partition_datatype.test:298
INSERT INTO t1 VALUES ('2011-03-27 02:00:00', 'MoscowI');
--#
-- source: t/partition_datatype.test:299
INSERT INTO t1 VALUES ('2011-03-27 02:00:01', 'MoscowI');
--#
-- source: t/partition_datatype.test:300
INSERT INTO t1 VALUES ('2011-03-27 02:59:59', 'MoscowI');
--#
-- source: t/partition_datatype.test:302
INSERT INTO t1 VALUES ('1970-01-01 03:00:01', 'Moscow');
--#
-- source: t/partition_datatype.test:303
INSERT INTO t1 VALUES ('1974-02-05 21:28:16', 'Moscow');
--#
-- source: t/partition_datatype.test:305
INSERT INTO t1 VALUES ('2038-01-19 06:14:06', 'Moscow');
--#
-- source: t/partition_datatype.test:306
INSERT INTO t1 VALUES ('2038-01-19 06:14:07', 'Moscow');
--#
-- source: t/partition_datatype.test:308
INSERT INTO t1 VALUES ('2011-03-27 01:59:59', 'Moscow');
--#
-- source: t/partition_datatype.test:309
INSERT INTO t1 VALUES ('2011-03-27 03:00:00', 'Moscow');
--#
-- source: t/partition_datatype.test:310
INSERT INTO t1 VALUES ('2011-03-27 03:00:01', 'Moscow');
--#
-- source: t/partition_datatype.test:311
INSERT INTO t1 VALUES ('2011-10-30 01:59:59', 'Moscow');
--#
-- source: t/partition_datatype.test:313
INSERT INTO t1 VALUES ('2011-10-30 02:00:00', 'MoscowD');
--#
-- source: t/partition_datatype.test:314
INSERT INTO t1 VALUES ('2011-10-30 02:00:01', 'MoscowD');
--#
-- source: t/partition_datatype.test:315
INSERT INTO t1 VALUES ('2011-10-30 02:59:59', 'MoscowD');
--#
-- source: t/partition_datatype.test:316
INSERT INTO t1 VALUES ('2011-10-30 03:00:00', 'Moscow');
--#
-- source: t/partition_datatype.test:317
INSERT INTO t1 VALUES ('2011-10-30 03:00:01', 'Moscow');
--#
-- source: t/partition_datatype.test:332
SELECT PARTITION_NAME, TABLE_ROWS FROM INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_NAME = 't2' ORDER BY PARTITION_NAME;
--#
-- source: t/partition_datatype.test:335
SELECT * FROM t1 ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:336
SELECT * FROM t2 ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:338
SELECT * FROM t2
WHERE a BETWEEN '2011-03-01 00:00:00' and '2011-03-26 23:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:340
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-03-01 00:00:00' and '2011-03-26 23:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:344
SELECT * FROM t2
WHERE a BETWEEN '2011-03-01 00:00:00' and '2011-03-26 22:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:346
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-03-01 00:00:00' and '2011-03-26 22:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:351
SELECT * FROM t2
WHERE a BETWEEN '2011-03-26 22:59:59' and '2011-03-28 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:353
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-03-26 22:59:59' and '2011-03-28 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:357
SELECT * FROM t2
WHERE a BETWEEN '2011-03-26 23:00:00' and '2011-03-28 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:359
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-03-26 23:00:00' and '2011-03-28 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:365
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 23:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:367
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 23:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:371
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 22:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:373
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 22:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:378
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 22:59:59' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:380
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 22:59:59' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:384
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 23:00:00' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:386
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 23:00:00' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:392
DELETE FROM t2 WHERE a = 0;
--#
-- source: t/partition_datatype.test:395
INSERT INTO t2 VALUES ('1970-01-01 00:00:00', 'UTC');
--#
-- source: t/partition_datatype.test:398
SELECT COUNT(*) FROM t2 WHERE a = 0;
--#
-- source: t/partition_datatype.test:399
SELECT * FROM t2 ORDER BY a, tz LIMIT 3;
--#
-- source: t/partition_datatype.test:400
SELECT * FROM t2 ORDER BY a DESC, tz LIMIT 3;
--#
-- source: t/partition_datatype.test:403
UPDATE t2 SET a = TIMESTAMPADD(SECOND, 1, a);
--#
-- source: t/partition_datatype.test:404
SELECT MIN(a), MAX(a) FROM t2;
--#
-- source: t/partition_datatype.test:417
UPDATE t2 STRAIGHT_JOIN (SELECT 1) AS dt SET a = TIMESTAMPADD(SECOND, 1, a);
--#
-- source: t/partition_datatype.test:432
UPDATE t2 SET a = TIMESTAMPADD(SECOND, -1, a);
--#
-- source: t/partition_datatype.test:454
SELECT * FROM t2
WHERE a BETWEEN '2011-03-01 00:00:00' and '2011-03-27 03:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:456
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-03-01 00:00:00' and '2011-03-27 03:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:460
SELECT * FROM t2
WHERE a BETWEEN '2011-03-01 00:00:00' and '2011-03-27 01:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:462
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-03-01 00:00:00' and '2011-03-27 01:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:467
SELECT * FROM t2
WHERE a BETWEEN '2011-03-26 01:59:59' and '2011-03-28 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:469
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-03-26 01:59:59' and '2011-03-28 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:473
SELECT * FROM t2
WHERE a BETWEEN '2011-03-26 03:00:00' and '2011-03-28 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:475
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-03-26 03:00:00' and '2011-03-28 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:482
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 02:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:484
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 02:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:488
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 02:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:490
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 02:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:495
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 03:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:497
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 03:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:501
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 01:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:503
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-01 00:00:00' and '2011-10-29 01:59:59' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:509
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 02:00:00' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:511
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 02:00:00' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:515
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 02:59:59' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:517
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 02:59:59' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:522
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 03:00:00' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:524
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 03:00:00' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:528
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 01:59:59' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:530
EXPLAIN
SELECT * FROM t2
WHERE a BETWEEN '2011-10-29 01:59:59' and '2011-10-31 00:00:00' ORDER BY a, tz;
--#
-- source: t/partition_datatype.test:540
INSERT INTO t2 VALUES ('1970-01-01 00:00:00', 'Moscow');
--#
-- source: t/partition_datatype.test:575
SET @@session.time_zone= @old_time_zone;
--#
-- source: t/partition_debug.test:9
CREATE TABLE t1 (a INT, b VARCHAR(64), KEY(b,a))
PARTITION BY HASH (a) PARTITIONS 3;
--#
-- source: t/partition_debug.test:11
INSERT INTO t1 VALUES (1, "1"), (2, "2"), (3, "3"), (4, "Four"), (5, "Five"),
(6, "Six"), (7, "Seven"), (8, "Eight"), (9, "Nine");
--#
-- source: t/partition_debug.test:13
SET SESSION debug="+d,partition_fail_index_init";
--#
-- source: t/partition_debug.test:15
SELECT * FROM t1 WHERE b = "Seven";
--#
-- source: t/partition_debug.test:16
SET SESSION debug="-d,partition_fail_index_init";
--#
-- source: t/partition_debug.test:33
CREATE TABLE t1_normal_table ( f1 INT PRIMARY KEY,
			     f2 iNT , f3 INT,
			     KEY `IDX_F3` (f3),
			     KEY `IDX_F2` (f2)
			   ) ENGINE=INNODB;
--#
-- source: t/partition_debug.test:39
INSERT INTO t1_part_table VALUES (5,10,20),(6,30,40),(15,50,60),(17,70,80);
--#
-- source: t/partition_debug.test:40
INSERT INTO t1_normal_table VALUES (19,90,100),(18,110,120);
--#
-- source: t/partition_debug.test:42
SET SESSION debug='+d,skip_dd_table_access_check';
--#
-- source: t/partition_debug.test:44
SELECT t.NAME AS TABLE_NAME , i.NAME AS INDEX_NAME , i.ORDINAL_POSITION
 FROM mysql.indexes i JOIN mysql.tables t ON i.TABLE_ID = t.ID
 WHERE t.NAME='t1_normal_table' ORDER BY i.ORDINAL_POSITION;
--#
-- source: t/partition_debug.test:48
SHOW CREATE TABLE t1_normal_table;
--#
-- source: t/partition_debug.test:50
SELECT t.NAME AS TABLE_NAME, p.NAME AS PARTITION_NAME , i.NAME AS INDEX_NAME, i.ORDINAL_POSITION
  FROM  mysql.tables t JOIN mysql.table_partitions p ON t.ID = p.TABLE_ID
        JOIN mysql.index_partitions ip ON p.ID = ip.PARTITION_ID
        JOIN mysql.indexes i ON i.ID = ip.INDEX_ID
  WHERE t.NAME= 't1_part_table' ORDER BY i.ORDINAL_POSITION,p.NAME;
--#
-- source: t/partition_debug.test:56
SHOW CREATE TABLE t1_part_table;
--#
-- source: t/partition_debug.test:58
ALTER TABLE t1_part_table EXCHANGE PARTITION p1 WITH TABLE t1_normal_table;
--#
-- source: t/partition_debug.test:74
SET SESSION debug='-d,skip_dd_table_access_check';
--#
-- source: t/partition_debug.test:76
CHECK TABLE t1_part_table;
--#
-- source: t/partition_debug.test:77
CHECK TABLE t1_normal_table;
--#
-- source: t/partition_debug.test:78
SELECT * FROM t1_part_table;
--#
-- source: t/partition_debug.test:79
SELECT * FROM t1_normal_table;
--#
-- source: t/partition_debug.test:80
DROP TABLE t1_part_table;
--#
-- source: t/partition_debug.test:81
DROP TABLE t1_normal_table;
--#
-- source: t/partition_debug.test:92
SELECT COUNT(*)FROM t1;
--#
-- source: t/partition_debug.test:120
CREATE TABLE t2 (
    LogTime TIMESTAMP NOT NULL DEFAULT '2000-01-01 00:00:00',
    UserAgent VARCHAR(256) COLLATE utf8mb4_bin DEFAULT NULL,
    KEY IX_LogTime (LogTime)
) ENGINE=INNODB;
--#
-- source: t/partition_debug.test:127
INSERT INTO t2 VALUES('2014-08-02 00:00:00','useragent');
--#
-- source: t/partition_debug.test:132
ALTER TABLE t1 EXCHANGE PARTITION p201412 WITH TABLE t2;
--#
-- source: t/partition_debug_sync.test:40
SET SESSION debug= "+d,sleep_before_create_table_no_lock";
--#
-- source: t/partition_debug_sync.test:41
SET DEBUG_SYNC= 'alter_table_before_create_table_no_lock SIGNAL removing_partitioning WAIT_FOR waiting_for_alter';
--#
-- source: t/partition_debug_sync.test:42
SET DEBUG_SYNC= 'mdl_acquire_lock_wait SIGNAL waiting_for_upgrade';
--#
-- source: t/partition_debug_sync.test:46
SET DEBUG_SYNC= 'now WAIT_FOR removing_partitioning';
--#
-- source: t/partition_debug_sync.test:47
SET DEBUG_SYNC= 'mdl_acquire_lock_wait SIGNAL waiting_for_alter';
--#
-- source: t/partition_debug_sync.test:48
SET DEBUG_SYNC= 'rm_table_no_locks_before_delete_table WAIT_FOR waiting_for_upgrade';
--#
-- source: t/partition_debug_sync.test:54
SET SESSION debug= "-d,sleep_before_create_table_no_lock";
--#
-- source: t/partition_debug_sync.test:75
SET DEBUG_SYNC= 'alter_table_before_open_tables SIGNAL removing_partitions WAIT_FOR waiting_for_alter';
--#
-- source: t/partition_debug_sync.test:76
SET DEBUG_SYNC= 'alter_table_before_rename_result_table WAIT_FOR delete_done';
--#
-- source: t/partition_debug_sync.test:80
SET SESSION debug= "+d,sleep_before_no_locks_delete_table";
--#
-- source: t/partition_debug_sync.test:81
SET DEBUG_SYNC= 'now WAIT_FOR removing_partitions';
--#
-- source: t/partition_debug_sync.test:82
SET DEBUG_SYNC= 'rm_table_no_locks_before_delete_table SIGNAL waiting_for_alter';
--#
-- source: t/partition_debug_sync.test:83
SET DEBUG_SYNC= 'rm_table_no_locks_before_binlog SIGNAL delete_done';
--#
-- source: t/partition_debug_sync.test:85
SET SESSION debug= "-d,sleep_before_no_locks_delete_table";
--#
-- source: t/partition_debug_sync.test:105
SET DEBUG_SYNC="release_auto_increment SIGNAL auto_inc_held WAIT_FOR release";
--#
-- source: t/partition_debug_sync.test:110
SET DEBUG_SYNC="now WAIT_FOR auto_inc_held";
--#
-- source: t/partition_debug_sync.test:115
SELECT AUTO_INCREMENT FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 't1';
--#
-- source: t/partition_debug_sync.test:116
SET DEBUG_SYNC="now SIGNAL release";
--#
-- source: t/partition_debug_sync.test:154
INSERT INTO t2 VALUES (3), (NULL), (4);
--#
-- source: t/partition_debug_sync_stmt.test:8
call mtr.add_suppression("\\[Warning\\] \\[[^]]*\\] \\[[^]]*\\] Unsafe statement written .* = STATEMENT.");
--#
-- source: t/partition_debug_sync_stmt.test:61
SET DEBUG_SYNC="release_auto_increment SIGNAL auto_inc_held WAIT_FOR release TIMEOUT 2";
--#
-- source: t/partition_error.test:22
CREATE OR REPLACE VIEW v1 AS SELECT * FROM t1;
--#
-- source: t/partition_error.test:24
ALTER TABLE t1 EXCHANGE PARTITION p0 WITH TABLE v1;
--#
-- source: t/partition_error.test:33
CREATE TABLE t1 (a INT, b INT, PRIMARY KEY (a,b))
PARTITION BY KEY(a, b, a);
--#
-- source: t/partition_error.test:35
CREATE TABLE t1 (a INT, b INT, PRIMARY KEY (a,b))
PARTITION BY KEY(A, b);
--#
-- source: t/partition_error.test:39
CREATE TABLE t1 (a INT, b INT, PRIMARY KEY (a,b))
PARTITION BY KEY(a, b, A);
--#
-- source: t/partition_error.test:66
INSERT IGNORE INTO t1 VALUES ('test'),('a'),('5');
--#
-- source: t/partition_error.test:82
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (TO_DAYS(a));
--#
-- source: t/partition_error.test:84
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (TO_DAYS(a));
--#
-- source: t/partition_error.test:87
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (TO_DAYS(a));
--#
-- source: t/partition_error.test:91
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (TO_DAYS(a));
--#
-- source: t/partition_error.test:94
CREATE TABLE t1 (a INT)
PARTITION BY HASH (TO_DAYS(a));
--#
-- source: t/partition_error.test:98
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (DAYOFMONTH(a));
--#
-- source: t/partition_error.test:100
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (DAYOFMONTH(a));
--#
-- source: t/partition_error.test:103
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (DAYOFMONTH(a));
--#
-- source: t/partition_error.test:107
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (DAYOFMONTH(a));
--#
-- source: t/partition_error.test:110
CREATE TABLE t1 (a INT)
PARTITION BY HASH (DAYOFMONTH(a));
--#
-- source: t/partition_error.test:114
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (MONTH(a));
--#
-- source: t/partition_error.test:116
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (MONTH(a));
--#
-- source: t/partition_error.test:119
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (MONTH(a));
--#
-- source: t/partition_error.test:123
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (MONTH(a));
--#
-- source: t/partition_error.test:126
CREATE TABLE t1 (a INT)
PARTITION BY HASH (MONTH(a));
--#
-- source: t/partition_error.test:130
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (DAYOFYEAR(a));
--#
-- source: t/partition_error.test:132
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (DAYOFYEAR(a));
--#
-- source: t/partition_error.test:135
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (DAYOFYEAR(a));
--#
-- source: t/partition_error.test:139
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (DAYOFYEAR(a));
--#
-- source: t/partition_error.test:142
CREATE TABLE t1 (a INT)
PARTITION BY HASH (DAYOFYEAR(a));
--#
-- source: t/partition_error.test:145
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (HOUR(a));
--#
-- source: t/partition_error.test:149
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (HOUR(a));
--#
-- source: t/partition_error.test:151
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (HOUR(a));
--#
-- source: t/partition_error.test:155
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (HOUR(a));
--#
-- source: t/partition_error.test:158
CREATE TABLE t1 (a INT)
PARTITION BY HASH (HOUR(a));
--#
-- source: t/partition_error.test:161
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (MINUTE(a));
--#
-- source: t/partition_error.test:165
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (MINUTE(a));
--#
-- source: t/partition_error.test:167
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (MINUTE(a));
--#
-- source: t/partition_error.test:171
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (MINUTE(a));
--#
-- source: t/partition_error.test:174
CREATE TABLE t1 (a INT)
PARTITION BY HASH (MINUTE(a));
--#
-- source: t/partition_error.test:178
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (QUARTER(a));
--#
-- source: t/partition_error.test:180
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (QUARTER(a));
--#
-- source: t/partition_error.test:183
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (QUARTER(a));
--#
-- source: t/partition_error.test:187
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (QUARTER(a));
--#
-- source: t/partition_error.test:190
CREATE TABLE t1 (a INT)
PARTITION BY HASH (QUARTER(a));
--#
-- source: t/partition_error.test:193
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (SECOND(a));
--#
-- source: t/partition_error.test:197
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (SECOND(a));
--#
-- source: t/partition_error.test:199
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (SECOND(a));
--#
-- source: t/partition_error.test:203
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (SECOND(a));
--#
-- source: t/partition_error.test:206
CREATE TABLE t1 (a INT)
PARTITION BY HASH (SECOND(a));
--#
-- source: t/partition_error.test:210
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (YEARWEEK(a));
--#
-- source: t/partition_error.test:212
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (YEARWEEK(a));
--#
-- source: t/partition_error.test:215
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (YEARWEEK(a));
--#
-- source: t/partition_error.test:219
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (YEARWEEK(a));
--#
-- source: t/partition_error.test:222
CREATE TABLE t1 (a INT)
PARTITION BY HASH (YEARWEEK(a));
--#
-- source: t/partition_error.test:226
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (WEEKDAY(a));
--#
-- source: t/partition_error.test:228
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (WEEKDAY(a));
--#
-- source: t/partition_error.test:231
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (WEEKDAY(a));
--#
-- source: t/partition_error.test:235
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (WEEKDAY(a));
--#
-- source: t/partition_error.test:238
CREATE TABLE t1 (a INT)
PARTITION BY HASH (WEEKDAY(a));
--#
-- source: t/partition_error.test:243
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (TO_SECONDS(a));
--#
-- source: t/partition_error.test:245
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (TO_SECONDS(a));
--#
-- source: t/partition_error.test:248
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (TO_SECONDS(a));
--#
-- source: t/partition_error.test:252
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (TO_SECONDS(a));
--#
-- source: t/partition_error.test:255
CREATE TABLE t1 (a INT)
PARTITION BY HASH (TO_SECONDS(a));
--#
-- source: t/partition_error.test:258
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (TIME_TO_SEC(a));
--#
-- source: t/partition_error.test:262
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (TIME_TO_SEC(a));
--#
-- source: t/partition_error.test:264
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (TIME_TO_SEC(a));
--#
-- source: t/partition_error.test:268
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (TIME_TO_SEC(a));
--#
-- source: t/partition_error.test:271
CREATE TABLE t1 (a INT)
PARTITION BY HASH (TIME_TO_SEC(a));
--#
-- source: t/partition_error.test:275
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (FROM_DAYS(a));
--#
-- source: t/partition_error.test:278
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (FROM_DAYS(a));
--#
-- source: t/partition_error.test:281
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (FROM_DAYS(a));
--#
-- source: t/partition_error.test:284
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (TO_DAYS(FROM_DAYS(a)));
--#
-- source: t/partition_error.test:287
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (FROM_DAYS(a));
--#
-- source: t/partition_error.test:290
CREATE TABLE t1 (a INT)
PARTITION BY HASH (TO_DAYS(FROM_DAYS(a)));
--#
-- source: t/partition_error.test:293
CREATE TABLE t1 (a INT)
PARTITION BY HASH (FROM_DAYS(a));
--#
-- source: t/partition_error.test:296
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (MICROSECOND(a));
--#
-- source: t/partition_error.test:300
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (MICROSECOND(a));
--#
-- source: t/partition_error.test:302
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (MICROSECOND(a));
--#
-- source: t/partition_error.test:306
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (MICROSECOND(a));
--#
-- source: t/partition_error.test:309
CREATE TABLE t1 (a INT)
PARTITION BY HASH (MICROSECOND(a));
--#
-- source: t/partition_error.test:323
CREATE TABLE t1
(`date` date,
 `extracted_week` int,
 `yearweek` int,
 `week` int,
 `default_week_format` int);
--#
-- source: t/partition_error.test:329
SET @old_default_week_format := @@default_week_format;
--#
-- source: t/partition_error.test:330
SET default_week_format = 0;
--#
-- source: t/partition_error.test:331
INSERT INTO t1 VALUES ('2000-01-01', EXTRACT(WEEK FROM '2000-01-01'), YEARWEEK('2000-01-01'), WEEK('2000-01-01'), @@default_week_format);
--#
-- source: t/partition_error.test:332
SET default_week_format = 1;
--#
-- source: t/partition_error.test:334
SET default_week_format = 2;
--#
-- source: t/partition_error.test:336
SET default_week_format = 3;
--#
-- source: t/partition_error.test:338
SET default_week_format = 4;
--#
-- source: t/partition_error.test:340
SET default_week_format = 5;
--#
-- source: t/partition_error.test:342
SET default_week_format = 6;
--#
-- source: t/partition_error.test:344
SET default_week_format = 7;
--#
-- source: t/partition_error.test:347
SET default_week_format = @old_default_week_format;
--#
-- source: t/partition_error.test:351
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(YEAR FROM a));
--#
-- source: t/partition_error.test:353
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(YEAR FROM a));
--#
-- source: t/partition_error.test:356
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(YEAR FROM a));
--#
-- source: t/partition_error.test:360
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(YEAR FROM a));
--#
-- source: t/partition_error.test:363
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(YEAR FROM a));
--#
-- source: t/partition_error.test:367
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(YEAR_MONTH FROM a));
--#
-- source: t/partition_error.test:369
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(YEAR_MONTH FROM a));
--#
-- source: t/partition_error.test:372
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(YEAR_MONTH FROM a));
--#
-- source: t/partition_error.test:376
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(YEAR_MONTH FROM a));
--#
-- source: t/partition_error.test:379
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(YEAR_MONTH FROM a));
--#
-- source: t/partition_error.test:383
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(QUARTER FROM a));
--#
-- source: t/partition_error.test:385
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(QUARTER FROM a));
--#
-- source: t/partition_error.test:388
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(QUARTER FROM a));
--#
-- source: t/partition_error.test:392
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(QUARTER FROM a));
--#
-- source: t/partition_error.test:395
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(QUARTER FROM a));
--#
-- source: t/partition_error.test:399
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(MONTH FROM a));
--#
-- source: t/partition_error.test:401
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(MONTH FROM a));
--#
-- source: t/partition_error.test:404
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(MONTH FROM a));
--#
-- source: t/partition_error.test:408
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(MONTH FROM a));
--#
-- source: t/partition_error.test:411
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(MONTH FROM a));
--#
-- source: t/partition_error.test:416
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(WEEK FROM a));
--#
-- source: t/partition_error.test:419
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(WEEK FROM a));
--#
-- source: t/partition_error.test:422
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(WEEK FROM a));
--#
-- source: t/partition_error.test:425
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(WEEK FROM a));
--#
-- source: t/partition_error.test:428
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(WEEK FROM a));
--#
-- source: t/partition_error.test:432
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(DAY FROM a));
--#
-- source: t/partition_error.test:434
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(DAY FROM a));
--#
-- source: t/partition_error.test:437
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(DAY FROM a));
--#
-- source: t/partition_error.test:441
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(DAY FROM a));
--#
-- source: t/partition_error.test:444
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(DAY FROM a));
--#
-- source: t/partition_error.test:448
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(DAY_HOUR FROM a));
--#
-- source: t/partition_error.test:451
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(DAY_HOUR FROM a));
--#
-- source: t/partition_error.test:453
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(DAY_HOUR FROM a));
--#
-- source: t/partition_error.test:457
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(DAY_HOUR FROM a));
--#
-- source: t/partition_error.test:460
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(DAY_HOUR FROM a));
--#
-- source: t/partition_error.test:464
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(DAY_MINUTE FROM a));
--#
-- source: t/partition_error.test:467
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(DAY_MINUTE FROM a));
--#
-- source: t/partition_error.test:469
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(DAY_MINUTE FROM a));
--#
-- source: t/partition_error.test:473
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(DAY_MINUTE FROM a));
--#
-- source: t/partition_error.test:476
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(DAY_MINUTE FROM a));
--#
-- source: t/partition_error.test:480
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(DAY_SECOND FROM a));
--#
-- source: t/partition_error.test:483
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(DAY_SECOND FROM a));
--#
-- source: t/partition_error.test:485
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(DAY_SECOND FROM a));
--#
-- source: t/partition_error.test:489
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(DAY_SECOND FROM a));
--#
-- source: t/partition_error.test:492
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(DAY_SECOND FROM a));
--#
-- source: t/partition_error.test:495
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(HOUR FROM a));
--#
-- source: t/partition_error.test:499
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(HOUR FROM a));
--#
-- source: t/partition_error.test:501
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(HOUR FROM a));
--#
-- source: t/partition_error.test:505
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(HOUR FROM a));
--#
-- source: t/partition_error.test:508
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(HOUR FROM a));
--#
-- source: t/partition_error.test:511
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(HOUR_MINUTE FROM a));
--#
-- source: t/partition_error.test:515
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(HOUR_MINUTE FROM a));
--#
-- source: t/partition_error.test:517
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(HOUR_MINUTE FROM a));
--#
-- source: t/partition_error.test:521
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(HOUR_MINUTE FROM a));
--#
-- source: t/partition_error.test:524
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(HOUR_MINUTE FROM a));
--#
-- source: t/partition_error.test:527
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(HOUR_SECOND FROM a));
--#
-- source: t/partition_error.test:531
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(HOUR_SECOND FROM a));
--#
-- source: t/partition_error.test:533
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(HOUR_SECOND FROM a));
--#
-- source: t/partition_error.test:537
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(HOUR_SECOND FROM a));
--#
-- source: t/partition_error.test:540
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(HOUR_SECOND FROM a));
--#
-- source: t/partition_error.test:543
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(MINUTE FROM a));
--#
-- source: t/partition_error.test:547
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(MINUTE FROM a));
--#
-- source: t/partition_error.test:549
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(MINUTE FROM a));
--#
-- source: t/partition_error.test:553
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(MINUTE FROM a));
--#
-- source: t/partition_error.test:556
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(MINUTE FROM a));
--#
-- source: t/partition_error.test:559
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(MINUTE_SECOND FROM a));
--#
-- source: t/partition_error.test:563
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(MINUTE_SECOND FROM a));
--#
-- source: t/partition_error.test:565
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(MINUTE_SECOND FROM a));
--#
-- source: t/partition_error.test:569
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(MINUTE_SECOND FROM a));
--#
-- source: t/partition_error.test:572
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(MINUTE_SECOND FROM a));
--#
-- source: t/partition_error.test:575
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(SECOND FROM a));
--#
-- source: t/partition_error.test:579
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(SECOND FROM a));
--#
-- source: t/partition_error.test:581
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(SECOND FROM a));
--#
-- source: t/partition_error.test:585
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(SECOND FROM a));
--#
-- source: t/partition_error.test:588
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(SECOND FROM a));
--#
-- source: t/partition_error.test:591
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(MICROSECOND FROM a));
--#
-- source: t/partition_error.test:595
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(MICROSECOND FROM a));
--#
-- source: t/partition_error.test:597
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(MICROSECOND FROM a));
--#
-- source: t/partition_error.test:601
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(MICROSECOND FROM a));
--#
-- source: t/partition_error.test:604
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(MICROSECOND FROM a));
--#
-- source: t/partition_error.test:608
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(DAY_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:611
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(DAY_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:613
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(DAY_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:617
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(DAY_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:620
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(DAY_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:623
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(HOUR_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:627
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(HOUR_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:629
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(HOUR_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:633
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(HOUR_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:636
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(HOUR_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:639
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(MINUTE_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:643
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(MINUTE_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:645
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(MINUTE_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:649
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(MINUTE_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:652
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(MINUTE_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:655
CREATE TABLE t1 (a TIME)
PARTITION BY HASH (EXTRACT(SECOND_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:659
CREATE TABLE t1 (a DATE)
PARTITION BY HASH (EXTRACT(SECOND_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:661
CREATE TABLE t1 (a DATETIME)
PARTITION BY HASH (EXTRACT(SECOND_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:665
CREATE TABLE t1 (a VARCHAR(10))
PARTITION BY HASH (EXTRACT(SECOND_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:668
CREATE TABLE t1 (a INT)
PARTITION BY HASH (EXTRACT(SECOND_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:672
CREATE TABLE t1 (a TIME, b DATE)
PARTITION BY HASH (DATEDIFF(a, b));
--#
-- source: t/partition_error.test:674
CREATE TABLE t1 (a DATE, b DATETIME)
PARTITION BY HASH (DATEDIFF(a, b));
--#
-- source: t/partition_error.test:677
CREATE TABLE t1 (a DATETIME, b DATE)
PARTITION BY HASH (DATEDIFF(a, b));
--#
-- source: t/partition_error.test:681
CREATE TABLE t1 (a DATE, b VARCHAR(10))
PARTITION BY HASH (DATEDIFF(a, b));
--#
-- source: t/partition_error.test:684
CREATE TABLE t1 (a INT, b DATETIME)
PARTITION BY HASH (DATEDIFF(a, b));
--#
-- source: t/partition_error.test:714
CREATE TABLE t2 (c TIMESTAMP);
--#
-- source: t/partition_error.test:756
CREATE TABLE t1 (c TIMESTAMP)
PARTITION BY HASH (c) PARTITIONS 4;
--#
-- source: t/partition_error.test:766
CREATE TABLE t1 (a INT) PARTITION BY HASH(a);
--#
-- source: t/partition_error.test:768
CREATE TEMPORARY TABLE tmp_t1 LIKE t1;
--#
-- source: t/partition_error.test:804
SET @@sql_mode= @org_mode;
--#
-- source: t/partition_error.test:809
CREATE TABLE t1 (a INTEGER NOT NULL, PRIMARY KEY (a));
--#
-- source: t/partition_error.test:813
CREATE TABLE t1 (a INTEGER NOT NULL, PRIMARY KEY (a))
PARTITION BY KEY (a) PARTITIONS 2;
--#
-- source: t/partition_error.test:828
CREATE TABLE t1 (
  a int
)
PARTITION BY RANGE (a)
(
  PARTITION p0 VALUES LESS THAN (1),
  PARTITION p1 VALU ES LESS THAN (2)
);
--#
-- source: t/partition_error.test:841
partition by list (a)
partitions 3
(partition x1 values in (1,2,9,4) tablespace ts1,
 partition x2 values in (3, 11, 5, 7) tablespace ts2,
 partition x3 values in (16, 8, 5+19, 70-43) tablespace ts3);
--#
-- source: t/partition_error.test:851
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key(a,b))
partition by list (a)
partitions 2;
--#
-- source: t/partition_error.test:878
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key(a,b))
partition by key (a+2)
partitions 3
(partition x1 tablespace ts1,
 partition x2 tablespace ts2,
 partition x3 tablespace ts3);
--#
-- source: t/partition_error.test:893
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key(a,b))
partition by key (a)
partitions 3
(partition tablespace ts1,
 partition x2 tablespace ts2,
 partition x3 tablespace ts3);
--#
-- source: t/partition_error.test:919
select load_file('$MYSQLD_DATADIR/test/t1.par');
--#
-- source: t/partition_error.test:1068
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key (a,b))
partition by key (a)
subpartition by key (b);
--#
-- source: t/partition_error.test:1081
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key (a,b))
partition by key (a)
subpartition by key (a, b);
--#
-- source: t/partition_error.test:1094
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key (a,b))
partition by key (a)
subpartition by hash (a+b);
--#
-- source: t/partition_error.test:1202
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key (a,b))
partition by key (a)
subpartition by hash (3+4);
--#
-- source: t/partition_error.test:1228
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key(a,b))
partition by range (a);
--#
-- source: t/partition_error.test:1324
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key(a,b))
partition by list (a)
partitions 2
(partition x1 values less than 4,
 partition x2 values less than (5));
--#
-- source: t/partition_error.test:1408
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key (a,b))
partition by list (a)
subpartition by hash (a+b)
subpartitions 3
( partition x1 values in (1,2,4)
  ( subpartition x11 nodegroup 0,
    subpartition x12 nodegroup 1),
  partition x2 values in (3,5,6)
  ( subpartition x21 nodegroup 0,
    subpartition x22 nodegroup 1)
);
--#
-- source: t/partition_error.test:1428
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key (a,b))
partition by list (a)
subpartition by hash (a+b)
( partition x1 values in (1)
  ( subpartition x11 nodegroup 0,
    subpartition xextra,
    subpartition x12 nodegroup 1),
  partition x2 values in (2)
  ( subpartition x21 nodegroup 0,
    subpartition x22 nodegroup 1)
);
--#
-- source: t/partition_error.test:1467
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key (a,b))
partition by key (a)
subpartition by list (a+b)
( partition x1
  ( subpartition x11 values in (0),
    subpartition x12 values in (1)),
  partition x2
  ( subpartition x21 values in (0),
    subpartition x22 values in (1))
);
--#
-- source: t/partition_error.test:1486
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key(a,b))
partition by list (a);
--#
-- source: t/partition_error.test:1595
CREATE TABLE t1 (
a int not null,
b int not null,
c int not null,
primary key(a,b))
partition by list (a)
partitions 2
(partition x1 values in 4,
 partition x2 values in (5));
--#
-- source: t/partition_error.test:1623
insert into t1 values (10);
--#
-- source: t/partition_error.test:1649
create table t1 (a int)
partition by hash (extract(hour from convert_tz(a, '+00:00', '+00:00')));
--#
-- source: t/partition_error.test:1656
create table t1 (a char(10))
partition by hash (extractvalue(a,'a'));
--#
-- source: t/partition_error.test:1965
ALTER TABLE old ADD COLUMN b DATE;
--#
-- source: t/partition_error.test:2009
ALTER TABLE old MODIFY b TIMESTAMP;
--#
-- source: t/partition_error.test:2017
DROP TABLE old;
--#
-- source: t/partition_error.test:2023
CREATE TABLE t1 (a TIMESTAMP NOT NULL PRIMARY KEY);
--#
-- source: t/partition_error.test:2046
SELECT PARTITION_NAME, SUBPARTITION_NAME, PARTITION_COMMENT FROM INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_NAME = 't1' AND TABLE_SCHEMA = 'test';
--#
-- source: t/partition_error.test:2078
SELECT PARTITION_NAME, SUBPARTITION_NAME, PARTITION_COMMENT FROM INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_NAME = 't1' AND TABLE_SCHEMA = 'test' ORDER BY PARTITION_NAME, SUBPARTITION_NAME DESC;
--#
-- source: t/partition_error.test:2095
ALTER TABLE t2 REMOVE PARTITIONING;
--#
-- source: t/partition_error.test:2096
INSERT INTO t2 VALUES (2),(3),(4),(6);
--#
-- source: t/partition_error.test:2097
ALTER TABLE t1 EXCHANGE PARTITION p1 WITH TABLE t2 WITHOUT VALIDATION;
--#
-- source: t/partition_error.test:2100
CALL mtr.add_suppression(" corrupted: row in wrong partition: ");
--#
-- source: t/partition_error.test:2106
UPDATE t1 SET a = 3 WHERE (a % 3) != 0;
--#
-- source: t/partition_error.test:2108
UPDATE t1 PARTITION (p1) SET a = 3 WHERE (a % 3) != 0;
--#
-- source: t/partition_error.test:2110
UPDATE t1 PARTITION (p1) SET a = 5 WHERE (a % 3) = 0;
--#
-- source: t/partition_error.test:2112
UPDATE t1 PARTITION (p1) SET a = 3 WHERE (a % 5) > 3;
--#
-- source: t/partition_error.test:2114
UPDATE t1 PARTITION (p1,p6) SET a = 7 WHERE (a % 7) > 5;
--#
-- source: t/partition_error.test:2116
DELETE FROM t1 PARTITION (p1) WHERE (a % 7) > 2;
--#
-- source: t/partition_error.test:2118
DELETE FROM t1 PARTITION (p1,p6) WHERE (a % 7) > 5;
--#
-- source: t/partition_error.test:2120
DELETE FROM t1 WHERE a > 0;
--#
-- source: t/partition_error.test:2127
CREATE TABLE t1(a DATETIME)
PARTITION BY HASH (EXTRACT(HOUR_MICROSECOND FROM a));
--#
-- source: t/partition_error.test:2130
SELECT FROM_DAYS(3652499), FROM_DAYS(3652500), FROM_DAYS(3652501);
--#
-- source: t/partition_error.test:2131
SELECT FROM_DAYS(4294967660), FROM_DAYS(4294967661), FROM_DAYS(4294967663);
--#
-- source: t/partition_error.test:2132
INSERT t1 VALUES(ADDTIME(0,0)), (FROM_DAYS(3652499));
--#
-- source: t/partition_error.test:2138
CREATE TABLE t0(c1 INTEGER);
--#
-- source: t/partition_error.test:2145
CREATE TABLE t1(c3 INTEGER)
PARTITION BY HASH ((SELECT c1 FROM t0))
AS TABLE t0;
--#
-- source: t/partition_error.test:2154
CREATE TABLE t1(c3 INTEGER)
PARTITION BY RANGE ((SELECT c1 FROM t0)) (PARTITION a1 VALUES LESS THAN (1))
AS TABLE t0;
--#
-- source: t/partition_error.test:2163
CREATE TABLE t1(c3 INTEGER)
PARTITION BY LIST ((SELECT c1 FROM t0)) (PARTITION p0 VALUES IN (0))
AS TABLE t0;
--#
-- source: t/partition_exchange.test:14
CREATE TABLE t1 (
 id int(11) NOT NULL AUTO_INCREMENT,
 year year DEFAULT NULL,
 modified timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
 PRIMARY KEY (id)
) ENGINE=InnoDB ROW_FORMAT=COMPACT
PARTITION BY HASH (id)
PARTITIONS 2;
--#
-- source: t/partition_exchange.test:30
SELECT TABLE_NAME, TABLE_TYPE, ENGINE, ROW_FORMAT, CREATE_OPTIONS
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'test' AND TABLE_NAME IN ('t1', 't2');
--#
-- source: t/partition_exchange.test:34
ALTER TABLE t1 EXCHANGE PARTITION p1 WITH TABLE t2;
--#
-- source: t/partition_exchange.test:44
CREATE TABLE t2 (
 id int(11) NOT NULL AUTO_INCREMENT,
 year year DEFAULT NULL,
 modified timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
 PRIMARY KEY (id)
) ENGINE=InnoDB;
--#
-- source: t/partition_exchange.test:60
CREATE TABLE t1 (
 id int(11) NOT NULL AUTO_INCREMENT,
 year year DEFAULT NULL,
 modified timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
 PRIMARY KEY (id)
) ENGINE=InnoDB
PARTITION BY HASH (id)
PARTITIONS 2;
--#
-- source: t/partition_exchange.test:68
CREATE TABLE t2 (
 id int(11) NOT NULL AUTO_INCREMENT,
 year year DEFAULT NULL,
 modified timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
 PRIMARY KEY (id)
) ENGINE=InnoDB ROW_FORMAT = COMPACT;
--#
-- source: t/partition_exchange.test:108
CREATE TABLE t1 (
 id int(11) NOT NULL AUTO_INCREMENT,
 year year DEFAULT NULL,
 modified timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
 PRIMARY KEY (id)
) ENGINE=InnoDB ROW_FORMAT = REDUNDANT
PARTITION BY HASH (id)
PARTITIONS 2;
--#
-- source: t/partition_exchange.test:116
CREATE TABLE t2 (
 id int(11) NOT NULL AUTO_INCREMENT,
 year year DEFAULT NULL,
 modified timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
 PRIMARY KEY (id)
) ENGINE=InnoDB ROW_FORMAT = REDUNDANT;
--#
-- source: t/partition_exchange.test:157
CREATE TABLE t1 (
 id int(11) NOT NULL AUTO_INCREMENT,
 year year DEFAULT NULL,
 modified timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
 PRIMARY KEY (id)
) ENGINE=InnoDB ROW_FORMAT = COMPACT
PARTITION BY HASH (id)
PARTITIONS 2;
--#
-- source: t/partition_exchange.test:202
CREATE TABLE temp25058 AS SELECT * FROM t1_1 WHERE 1 <> 1;
--#
-- source: t/partition_exchange.test:204
SHOW CREATE TABLE temp25058;
--#
-- source: t/partition_exchange.test:207
SELECT * FROM temp25058;
--#
-- source: t/partition_exchange.test:212
ALTER TABLE t1_1 ALGORITHM DEFAULT , LOCK SHARED ,
EXCHANGE PARTITION p2 WITH TABLE temp25058;
--#
-- source: t/partition_exchange.test:221
DROP TABLE temp25058;
--#
-- source: t/partition_exchange.test:222
DROP TABLE t1_1;
--#
-- source: t/partition_exchange.test:230
CREATE TABLE t1 (a INT NOT NULL, b TIME NOT NULL DEFAULT '00:00:00')
ENGINE=InnoDB
PARTITION BY HASH (a) PARTITIONS 2;
--#
-- source: t/partition_exchange.test:234
CREATE TABLE t2 (a INT) ENGINE=InnoDB;
--#
-- source: t/partition_exchange.test:242
CREATE TABLE t1 (s1 INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: t/partition_exchange.test:244
CREATE TABLE t2 (s1 INT, FOREIGN KEY (s1) REFERENCES t1 (s1)) ENGINE=InnoDB;
--#
-- source: t/partition_exchange.test:256
ALTER TABLE t3 EXCHANGE PARTITION p1 WITH TABLE t1;
--#
-- source: t/partition_exchange.test:258
DROP TABLE t2, t1, t3;
--#
-- source: t/partition_exchange.test:261
CREATE TABLE t (a INT,
  b VARCHAR(55),
  PRIMARY KEY (a));
--#
-- source: t/partition_exchange.test:284
INSERT INTO t VALUES (1, "First value"), (3, "Three"), (5, "Five"), (99, "End of values");
--#
-- source: t/partition_exchange.test:285
INSERT INTO tp VALUES (2, "First value"), (10, "Ten"), (50, "Fifty"), (200, "Two hundred, end of values"), (61, "Sixty one"), (62, "Sixty two"), (63, "Sixty three"), (64, "Sixty four"), (161, "161"), (162, "162"), (163, "163"), (164, "164");
--#
-- source: t/partition_exchange.test:286
INSERT INTO tsp VALUES (2, "First value"), (10, "Ten"), (50, "Fifty"), (200, "Two hundred, end of values"), (61, "Sixty one"), (62, "Sixty two"), (63, "Sixty three"), (64, "Sixty four"), (161, "161"), (162, "162"), (163, "163"), (164, "164");
--#
-- source: t/partition_exchange.test:288
SHOW CREATE TABLE tp;
--#
-- source: t/partition_exchange.test:292
SELECT * FROM tp;
--#
-- source: t/partition_exchange.test:293
ALTER TABLE tp EXCHANGE PARTITION p0 WITH TABLE t;
--#
-- source: t/partition_exchange.test:306
ALTER TABLE tp EXCHANGE PARTITION p1 WITH TABLE t;
--#
-- source: t/partition_exchange.test:315
ALTER TABLE tp EXCHANGE PARTITION p1 WITH TABLE t IGNORE;
--#
-- source: t/partition_exchange.test:317
ALTER TABLE tp EXCHANGE PARTITION p0,p1 WITH TABLE t IGNORE;
--#
-- source: t/partition_exchange.test:321
ALTER TABLE tp EXCHANGE PARTITION (p0,p1) WITH TABLE t;
--#
-- source: t/partition_exchange.test:323
ALTER TABLE tp EXCHANGE PARTITION p0 WITH TABLE (t,t2);
--#
-- source: t/partition_exchange.test:325
ALTER TABLE tp EXCHANGE PARTITION p0 WITH TABLE t,t2;
--#
-- source: t/partition_exchange.test:327
ALTER TABLE tp EXCHANGE PARTITION non_existent WITH TABLE t;
--#
-- source: t/partition_exchange.test:329
ALTER TABLE tsp EXCHANGE PARTITION p0 WITH TABLE t;
--#
-- source: t/partition_exchange.test:331
ALTER TABLE tsp EXCHANGE PARTITION sp0 WITH TABLE tp;
--#
-- source: t/partition_exchange.test:334
SHOW CREATE TABLE tsp;
--#
-- source: t/partition_exchange.test:355
ALTER TABLE tsp EXCHANGE PARTITION sp1 WITH TABLE t;
--#
-- source: t/partition_exchange.test:361
SELECT * FROM tsp;
--#
-- source: t/partition_exchange.test:363
ALTER TABLE t ENGINE = InnoDB;
--#
-- source: t/partition_exchange.test:364
ALTER TABLE tp ENGINE = InnoDB;
--#
-- source: t/partition_exchange.test:381
CREATE TABLE tmp LIKE t;
--#
-- source: t/partition_exchange.test:382
INSERT INTO tmp SELECT * FROM t;
--#
-- source: t/partition_exchange.test:383
RENAME TABLE t TO tmp2, tmp TO t;
--#
-- source: t/partition_exchange.test:384
ALTER TABLE t CHARACTER SET = koi8r COLLATE koi8r_general_ci;
--#
-- source: t/partition_exchange.test:389
CREATE TABLE t (a INT,
  b VARCHAR(55),
  PRIMARY KEY (a))
MAX_ROWS = 100000 MIN_ROWS = 1000;
--#
-- source: t/partition_exchange.test:393
INSERT INTO t SELECT * FROM tmp2;
--#
-- source: t/partition_exchange.test:400
RENAME TABLE tmp2 TO t;
--#
-- source: t/partition_exchange.test:402
ALTER TABLE t ADD KEY ba_key (b, a);
--#
-- source: t/partition_exchange.test:403
ALTER TABLE tp ADD KEY ba_key (b, a);
--#
-- source: t/partition_exchange.test:404
ALTER TABLE tsp ADD KEY ba_key (b, a);
--#
-- source: t/partition_exchange.test:413
ALTER TABLE t DROP KEY ba_key;
--#
-- source: t/partition_exchange.test:416
ALTER TABLE t ADD KEY b_key (b);
--#
-- source: t/partition_exchange.test:420
ALTER TABLE t DROP KEY b_key;
--#
-- source: t/partition_exchange.test:423
ALTER TABLE t CHANGE a c INT;
--#
-- source: t/partition_exchange.test:426
ALTER TABLE t CHANGE c a INT;
--#
-- source: t/partition_exchange.test:432
CREATE TEMPORARY TABLE tmp LIKE t;
--#
-- source: t/partition_exchange.test:434
ALTER TABLE t RENAME TO tmp2;
--#
-- source: t/partition_exchange.test:435
ALTER TABLE tmp RENAME TO t;
--#
-- source: t/partition_exchange.test:443
ALTER TABLE tmp2 RENAME TO t;
--#
-- source: t/partition_exchange.test:445
ALTER TABLE tp REMOVE PARTITIONING;
--#
-- source: t/partition_exchange.test:459
DROP TABLE t, tp, tsp;
--#
-- source: t/partition_exchange.test:471
CREATE TABLE t LIKE tp;
--#
-- source: t/partition_exchange.test:472
ALTER TABLE t REMOVE PARTITIONING;
--#
-- source: t/partition_exchange.test:473
CREATE TABLE t2 LIKE t;
--#
-- source: t/partition_exchange.test:474
INSERT INTO tp VALUES ("First in tp", '2000-01-02 03:04:25'), ("Zebra in tp", '0000-00-00 00:00:00'), ("Second in tp", '2010-01-01 05:12:24');
--#
-- source: t/partition_exchange.test:475
INSERT INTO t VALUES ("First in t", '2000-01-02 03:04:25'), ("a test in t", '0000-00-00 00:00:00'), ("Echo in t", '2010-01-01 05:12:24');
--#
-- source: t/partition_exchange.test:524
ALTER TABLE tp EXCHANGE PARTITION p0 WITH TABLE t2;
--#
-- source: t/partition_exchange.test:529
DROP TABLE t, t2, tp;
--#
-- source: t/partition_exchange.test:557
INSERT INTO t VALUES (1, "First value"), (3, "Three"), (5, "Five"),
                     (6, "Six"), (8, "Eight"), (99, "End of values");
--#
-- source: t/partition_exchange.test:572
SELECT * FROM tp PARTITION (p0);
--#
-- source: t/partition_exchange.test:574
SELECT * FROM tp PARTITION (p1);
--#
-- source: t/partition_exchange.test:580
ALTER TABLE tp EXCHANGE PARTITION p1 WITH TABLE t WITH VALIDATION;
--#
-- source: t/partition_exchange.test:581
ALTER TABLE tp EXCHANGE PARTITION p1 WITH TABLE t WITHOUT VALIDATION;
--#
-- source: t/partition_exchange.test:605
SELECT * FROM tsp PARTITION (sp3);
--#
-- source: t/partition_exchange.test:606
ALTER TABLE tsp EXCHANGE PARTITION sp3 WITH TABLE t WITHOUT VALIDATION;
--#
-- source: t/partition_exchange.test:613
ALTER TABLE tsp EXCHANGE PARTITION sp3 WITH TABLE t;
--#
-- source: t/partition_exchange.test:622
call mtr.add_suppression("row in wrong partition:");
--#
-- source: t/partition_exchange.test:628
ALTER TABLE tp REBUILD PARTITION p1;
--#
-- source: t/partition_exchange.test:630
ALTER TABLE tp REORGANIZE PARTITION p1 INTO
(PARTITION p1 VALUES LESS THAN (162),
 PARTITION p2 VALUES LESS THAN MAXVALUE);
--#
-- source: t/partition_exchange.test:633
ALTER TABLE tp ANALYZE PARTITION p1;
--#
-- source: t/partition_exchange.test:634
ALTER TABLE tp OPTIMIZE PARTITION p1;
--#
-- source: t/partition_exchange.test:640
SELECT * FROM tsp PARTITION (sp2);
--#
-- source: t/partition_exchange.test:642
call mtr.add_suppression("Cannot find index .PRIMARY. in InnoDB index translation table.");
--#
-- source: t/partition_exchange.test:644
ALTER TABLE tsp REBUILD PARTITION p1;
--#
-- source: t/partition_exchange.test:646
ALTER TABLE tsp REORGANIZE PARTITION p1 INTO
(PARTITION p1 VALUES LESS THAN (162),
 PARTITION p2 VALUES LESS THAN MAXVALUE);
--#
-- source: t/partition_exchange.test:649
ALTER TABLE tsp ANALYZE PARTITION sp3;
--#
-- source: t/partition_exchange.test:650
ALTER TABLE tsp OPTIMIZE PARTITION sp3;
--#
-- source: t/partition_exchange.test:692
ENGINE = InnoDB
DATA DIRECTORY = '$MYSQL_TMP_DIR/t1_dir';
--#
-- source: t/partition_exchange.test:696
ENGINE = InnoDB
PARTITION BY LIST (a)
(PARTITION p1 VALUES IN (1,3,5,7,9) DATA DIRECTORY = '$MYSQL_TMP_DIR/p1_dir',
 PARTITION p2 VALUES IN (0,2,4,6,8) DATA DIRECTORY = '$MYSQL_TMP_DIR/p2_dir');
--#
-- source: t/partition_exchange.test:700
INSERT INTO t1 VALUES (1, "t1"), (5, "t1");
--#
-- source: t/partition_exchange.test:701
INSERT INTO t2 VALUES (3, "p1"), (4, "p2"), (7, "p1"), (8, "p2");
--#
-- source: t/partition_exchange.test:715
ALTER TABLE t2 EXCHANGE PARTITION p1 WITH TABLE t1;
--#
-- source: t/partition_exchange.test:731
FLUSH TABLES t1, t2;
--#
-- source: t/partition_exchange.test:758
ENGINE = InnoDB
PARTITION BY range (a)
(PARTITION p1 VALUES less than (10) DATA DIRECTORY = '$MYSQL_TMP_DIR/p1_dir',
 PARTITION p2 VALUES less than (20) DATA DIRECTORY = '$MYSQL_TMP_DIR/p2_dir');
--#
-- source: t/partition_exchange.test:763
INSERT INTO t2 VALUES (3, "p1"), (4, "p2"), (17, "p1"), (12, "p2");
--#
-- source: t/partition_exchange.test:812
DROP table t1,t2;
--#
-- source: t/partition_exchange.test:830
PARTITION BY RANGE( YEAR(purchased) )
SUBPARTITION BY HASH( TO_DAYS(purchased) ) (
PARTITION p0 VALUES LESS THAN (1990) (
SUBPARTITION s0 data directory='$MYSQL_TMP_DIR/sp0_dir',
SUBPARTITION s1),
PARTITION p1 VALUES LESS THAN (2000) (
SUBPARTITION s2,
SUBPARTITION s3 data directory='$MYSQL_TMP_DIR/sp3_dir'
));
--#
-- source: t/partition_exchange.test:839
insert into t2 values(1,'1987-05-12'),(2,'1987-05-14');
--#
-- source: t/partition_exchange.test:840
insert into t2 values(3,'1997-05-10'),(4,'1997-05-18');
--#
-- source: t/partition_exchange.test:841
insert into t1 values(1,'1987-05-10'),(2,'1987-05-08');
--#
-- source: t/partition_exchange.test:855
ALTER TABLE t2 EXCHANGE PARTITION s0 WITH TABLE t1;
--#
-- source: t/partition_exchange.test:886
insert into t1 values(3,'1997-05-8 '),(4,'1997-05-16');
--#
-- source: t/partition_exchange.test:887
ALTER TABLE t2 EXCHANGE PARTITION s3 WITH TABLE t1;
--#
-- source: t/partition_exchange.test:927
CREATE TABLE t1 (a INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, b VARCHAR(64)) ENGINE = INNODB ;
--#
-- source: t/partition_exchange.test:943
ALTER TABLE t2 ADD COLUMN j INT,ALGORITHM=INSTANT;
--#
-- source: t/partition_exchange.test:944
ALTER TABLE t2 ADD COLUMN k INT,ALGORITHM=COPY;
--#
-- source: t/partition_exchange.test:957
ALTER TABLE t2 EXCHANGE PARTITION p2 WITH TABLE t1;
--#
-- source: t/partition_exchange.test:975
SET @orig_default_row_format = @@global.innodb_default_row_format;
--#
-- source: t/partition_exchange.test:989
INSERT INTO t1 VALUES ('1','1958-02-17 06:25:34');
--#
-- source: t/partition_exchange.test:990
INSERT INTO t1 VALUES ('2','1962-11-23 11:06:06');
--#
-- source: t/partition_exchange.test:994
ALTER TABLE t1 ADD PARTITION (PARTITION p2 VALUES LESS THAN ('2000-01-01'));
--#
-- source: t/partition_exchange.test:996
INSERT INTO t1 VALUES ('3','1999-10-13 05:28:46'), ('4', '1996-09-26 20:00:00');
--#
-- source: t/partition_exchange.test:999
SELECT NAME,ROW_FORMAT  FROM INFORMATION_SCHEMA.INNODB_TABLES
WHERE NAME LIKE '%t1%' ORDER BY TABLE_ID;
--#
-- source: t/partition_exchange.test:1008
ALTER TABLE t1 EXCHANGE PARTITION p0 WITH TABLE t2;
--#
-- source: t/partition_exchange.test:1010
ALTER TABLE t1 EXCHANGE PARTITION p2 WITH TABLE t2;
--#
-- source: t/partition_exchange.test:1032
INSERT INTO t1(b,a) VALUES('first',40),('second',91),('third',140),
('forth',191);
--#
-- source: t/partition_exchange.test:1039
CREATE TABLE t2 like t1;
--#
-- source: t/partition_exchange.test:1043
ALTER TABLE t1 EXCHANGE PARTITION sp2 WITH TABLE t2;
--#
-- source: t/partition_exchange.test:1045
ALTER TABLE t1 EXCHANGE PARTITION sp4 WITH TABLE t2;
--#
-- source: t/partition_exchange_check_constraints.test:13
CREATE TABLE t_swap (
  a INT,
  CONSTRAINT t_swap_chk CHECK (a > 50)
);
--#
-- source: t/partition_exchange_check_constraints.test:20
ALTER TABLE t_part EXCHANGE PARTITION p0 WITH TABLE t_swap;
--#
-- source: t/partition_exchange_check_constraints.test:22
ALTER TABLE t_part EXCHANGE PARTITION p0 WITH TABLE t_swap WITHOUT VALIDATION;
--#
-- source: t/partition_exchange_check_constraints.test:24
SELECT * FROM t_part PARTITION (p0) ORDER BY a;
--#
-- source: t/partition_exchange_check_constraints.test:25
SELECT * FROM t_swap ORDER BY a;
--#
-- source: t/partition_exchange_check_constraints.test:26
DROP TABLE t_part, t_swap;
--#
-- source: t/partition_exchange_check_constraints.test:38
CREATE TABLE t_swap (
  a INT,
  b INT GENERATED ALWAYS AS (a + 1) VIRTUAL,
  INDEX idx_b (b)
);
--#
-- source: t/partition_exchange_check_constraints.test:44
INSERT INTO t_swap (a) VALUES (0);
--#
-- source: t/partition_exchange_check_constraints.test:61
CREATE TABLE t_swap (
  a INT,
  b INT GENERATED ALWAYS AS (a + 1) STORED
);
--#
-- source: t/partition_exchange_check_constraints.test:67
INSERT INTO t_swap (a) VALUES (5);
--#
-- source: t/partition_exchange_check_constraints.test:85
CREATE TABLE t_swap (
  a INT,
  b INT GENERATED ALWAYS AS (a + 1) VIRTUAL,
  c INT GENERATED ALWAYS AS (a + 2) STORED,
  CONSTRAINT t_swap_chk CHECK (c < 20)
);
--#
-- source: t/partition_exchange_check_constraints.test:93
INSERT INTO t_swap (a) VALUES (7);
--#
-- source: t/partition_exchange_check_constraints.test:115
INSERT INTO t_swap VALUES (70);
--#
-- source: t/partition_exchange_check_constraints.test:130
CREATE TABLE t_swap (
  a INT,
  CONSTRAINT t_swap_chk CHECK (a > 0)
);
--#
-- source: t/partition_exchange_check_constraints.test:135
INSERT INTO t_swap VALUES (10), (20);
--#
-- source: t/partition_exchange_check_constraints.test:150
CREATE TABLE t_swap (
  a INT,
  CONSTRAINT t_swap_chk CHECK (a < 100)
);
--#
-- source: t/partition_exchange_check_constraints.test:156
INSERT INTO t_swap VALUES (-1);
--#
-- source: t/partition_exchange_myisam.test:3
CREATE TABLE t (a INT,
  b VARCHAR(55),
  PRIMARY KEY (a)) engine=InnoDB;
--#
-- source: t/partition_exchange_myisam.test:19
ALTER TABLE t ENGINE = MyISAM;
--#
-- source: t/partition_exchange_myisam.test:26
DROP TABLE t,tp;
--#
-- source: t/partition_exchange_myisam.test:32
ALTER TABLE general_log ENGINE = MyISAM;
--#
-- source: t/partition_exchange_myisam.test:33
CREATE TABLE t LIKE general_log;
--#
-- source: t/partition_exchange_myisam.test:38
ALTER TABLE t EXCHANGE PARTITION p0 WITH TABLE general_log;
--#
-- source: t/partition_exchange_myisam.test:39
ALTER TABLE general_log ENGINE = CSV;
--#
-- source: t/partition_explicit_prune.test:9
create table thread_to_monitor(thread_id int);
--#
-- source: t/partition_explicit_prune.test:11
insert into thread_to_monitor(thread_id)
  SELECT THREAD_ID FROM performance_schema.threads
    WHERE PROCESSLIST_ID=CONNECTION_ID();
--#
-- source: t/partition_explicit_prune.test:46
SELECT a FROM t1 PARTITION (p0);
--#
-- source: t/partition_explicit_prune.test:61
INSERT INTO v1 VALUES (11);
--#
-- source: t/partition_explicit_prune.test:86
CREATE VIEW v1 AS SELECT a FROM t1 PARTITION (p0) WITH CHECK OPTION;
--#
-- source: t/partition_explicit_prune.test:90
INSERT INTO v1 VALUES (20);
--#
-- source: t/partition_explicit_prune.test:98
INSERT INTO v1 VALUES (21);
--#
-- source: t/partition_explicit_prune.test:109
CREATE VIEW v1 AS
SELECT a FROM t1 PARTITION (p0) WHERE a = 30 WITH CHECK OPTION;
--#
-- source: t/partition_explicit_prune.test:114
INSERT INTO v1 VALUES (30);
--#
-- source: t/partition_explicit_prune.test:122
INSERT INTO v1 VALUES (31);
--#
-- source: t/partition_explicit_prune.test:130
INSERT INTO v1 VALUES (32);
--#
-- source: t/partition_explicit_prune.test:147
SET @old_default_storage_engine = @@default_storage_engine;
--#
-- source: t/partition_explicit_prune.test:148
SET @@default_storage_engine = 'InnoDB';
--#
-- source: t/partition_explicit_prune.test:188
SHOW CREATE TABLE t1 PARTITION (subp0);
--#
-- source: t/partition_explicit_prune.test:191
INSERT INTO t1 PARTITION () VALUES (1, "error");
--#
-- source: t/partition_explicit_prune.test:257
INSERT INTO t1 VALUES (1000000, "error"), (9999999, "error");
--#
-- source: t/partition_explicit_prune.test:266
SET @save_innodb_stats_on_metadata=@@global.innodb_stats_on_metadata;
--#
-- source: t/partition_explicit_prune.test:268
SELECT PARTITION_NAME, SUBPARTITION_NAME, TABLE_ROWS
FROM INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_SCHEMA = 'test'
AND TABLE_NAME = 't1' ORDER BY SUBPARTITION_NAME;
--#
-- source: t/partition_explicit_prune.test:276
SELECT * FROM t1 PARTITION (pNonexistent);
--#
-- source: t/partition_explicit_prune.test:285
SELECT * FROM t1 PARTITION (subp2);
--#
-- source: t/partition_explicit_prune.test:334
SELECT COUNT(*) FROM t1 PARTITION (`p10-99`);
--#
-- source: t/partition_explicit_prune.test:347
SELECT * FROM t1 WHERE a = 1000000;
--#
-- source: t/partition_explicit_prune.test:355
SELECT * FROM t1 PARTITION (pNeg) WHERE a = 100;
--#
-- source: t/partition_explicit_prune.test:366
EXPLAIN SELECT * FROM t1 PARTITION (pNonexistent);
--#
-- source: t/partition_explicit_prune.test:367
EXPLAIN SELECT * FROM t1 PARTITION (subp2);
--#
-- source: t/partition_explicit_prune.test:376
EXPLAIN SELECT COUNT(*) FROM t1 PARTITION (`p10-99`);
--#
-- source: t/partition_explicit_prune.test:377
EXPLAIN SELECT * FROM t1 WHERE a = 1000000;
--#
-- source: t/partition_explicit_prune.test:378
EXPLAIN SELECT * FROM t1 PARTITION (pNeg) WHERE a = 100;
--#
-- source: t/partition_explicit_prune.test:382
SELECT * FROM t1 PARTITION;
--#
-- source: t/partition_explicit_prune.test:384
SELECT * FROM t1 `PARTITION`;
--#
-- source: t/partition_explicit_prune.test:386
SELECT * FROM t1 AS PARTITION;
--#
-- source: t/partition_explicit_prune.test:388
SELECT * FROM t1 AS `PARTITION`;
--#
-- source: t/partition_explicit_prune.test:415
SELECT * FROM t1 PARTITION (pNeg);
--#
-- source: t/partition_explicit_prune.test:440
DELETE FROM t1 PARTITION(subp1) WHERE b = "REPLACEd by REPLACE";
--#
-- source: t/partition_explicit_prune.test:485
SELECT * FROM t1 PARTITION (subp1);
--#
-- source: t/partition_explicit_prune.test:510
SELECT * FROM t1 PARTITION (pNeg, `p10-99`);
--#
-- source: t/partition_explicit_prune.test:524
ALTER TABLE t1 TRUNCATE PARTITION pNeg, `p10-99`;
--#
-- source: t/partition_explicit_prune.test:581
UPDATE t1 PARTITION(subp0) SET b = concat(b, ', Updated');
--#
-- source: t/partition_explicit_prune.test:593
EXPLAIN UPDATE t1 PARTITION(subp0) SET b = concat(b, ', Updated');
--#
-- source: t/partition_explicit_prune.test:594
SELECT * FROM t1 PARTITION (subp0) ORDER BY a;
--#
-- source: t/partition_explicit_prune.test:596
UPDATE t1 PARTITION(subp0) SET b = concat(b, ', Updated2') WHERE a = -2;
--#
-- source: t/partition_explicit_prune.test:606
EXPLAIN UPDATE t1 PARTITION(subp0) SET b = concat(b, ', Updated2') WHERE a = -2;
--#
-- source: t/partition_explicit_prune.test:608
UPDATE t1 PARTITION(subp0) SET a = -4, b = concat(b, ', Updated from a = -2')
WHERE a = -2;
--#
-- source: t/partition_explicit_prune.test:620
EXPLAIN UPDATE t1 PARTITION(subp0) SET a = -4, b = concat(b, ', Updated from a = -2');
--#
-- source: t/partition_explicit_prune.test:622
UPDATE t1 PARTITION(subp0) SET b = concat(b, ', Updated2') WHERE a = 100;
--#
-- source: t/partition_explicit_prune.test:629
EXPLAIN UPDATE t1 PARTITION(subp0) SET b = concat(b, ', Updated2') WHERE a = 100;
--#
-- source: t/partition_explicit_prune.test:631
UPDATE t1 PARTITION(subp0) SET a = -2, b = concat(b, ', Updated from a = 100')
WHERE a = 100;
--#
-- source: t/partition_explicit_prune.test:639
EXPLAIN UPDATE t1 PARTITION(subp0)
SET a = -2, b = concat(b, ', Updated from a = 100') WHERE a = 100;
--#
-- source: t/partition_explicit_prune.test:643
UPDATE t1 PARTITION(`p100-99999`) SET a = -2, b = concat(b, ', Updated from a = 100')
WHERE a = 100;
--#
-- source: t/partition_explicit_prune.test:656
UPDATE t1 PARTITION(`p100-99999`, pNeg) SET a = -4, b = concat(b, ', Updated from a = 100')
WHERE a = 100;
--#
-- source: t/partition_explicit_prune.test:668
UPDATE t1 PARTITION(`p100-99999`, pNeg) SET a = -222, b = concat(b, ', Updated from a = 100')
WHERE a = 100;
--#
-- source: t/partition_explicit_prune.test:684
UPDATE t1 SET b = concat(b, ', Updated2') WHERE a = 1000000;
--#
-- source: t/partition_explicit_prune.test:692
UPDATE t1 PARTITION (pNeg) SET b = concat(b, ', Updated2') WHERE a = 1000000;
--#
-- source: t/partition_explicit_prune.test:706
UPDATE t1 PARTITION (subp7) SET b = concat(b, ', Updated to 103'), a = 103 WHERE a = 101;
--#
-- source: t/partition_explicit_prune.test:715
UPDATE t1 PARTITION (`p100-99999`) SET b = concat(b, ', Updated to 110'), a = 110 WHERE a = 103;
--#
-- source: t/partition_explicit_prune.test:734
SELECT * FROM t1 ORDER BY b, a;
--#
-- source: t/partition_explicit_prune.test:736
DELETE FROM t1 PARTITION (pNeg) WHERE a = -1;
--#
-- source: t/partition_explicit_prune.test:745
DELETE FROM t1 PARTITION (subp1) WHERE b like '%subp1%';
--#
-- source: t/partition_explicit_prune.test:762
DELETE FROM t1 PARTITION (subp1) WHERE b = 'p0-9:subp3';
--#
-- source: t/partition_explicit_prune.test:770
DELETE FROM t1 PARTITION (`p0-9`) WHERE b = 'p0-9:subp3';
--#
-- source: t/partition_explicit_prune.test:797
ALTER TABLE t2 TRUNCATE PARTITION `p10-99`, `p0-9`, `p100-99999`;
--#
-- source: t/partition_explicit_prune.test:833
INSERT INTO t2 SELECT * FROM t1 PARTITION (subp3, `p10-99`, `p100-99999`);
--#
-- source: t/partition_explicit_prune.test:843
CREATE TABLE t3 SELECT * FROM t1 PARTITION (pNeg,subp3,`p100-99999`);
--#
-- source: t/partition_explicit_prune.test:847
SELECT VARIABLE_NAME, VARIABLE_VALUE
  FROM performance_schema.status_by_thread
  WHERE VARIABLE_NAME IN ('Handler_read_first', 'Handler_read_next', 'Handler_write')
    AND VARIABLE_VALUE > 0
    AND THREAD_ID IN (SELECT thread_id from test.thread_to_monitor);
--#
-- source: t/partition_explicit_prune.test:865
DELETE t1 PARTITION (pNeg), t3 FROM t1, t3
WHERE t1.a = t3.a AND t3.b = 'subp3';
--#
-- source: t/partition_explicit_prune.test:874
DELETE t1, t2 FROM t1 PARTITION (pNeg), t3, t2 PARTITION (subp3)
WHERE t1.a = t3.a AND t3.b = 'subp3' AND t3.a = t2.a;
--#
-- source: t/partition_explicit_prune.test:888
DELETE FROM t2, t3 USING t2, t3, t1 WHERE 0;
--#
-- source: t/partition_explicit_prune.test:891
DELETE FROM t2, t3 USING t2 PARTITION (`p0-9`), t3, t1 PARTITION (subp3)
WHERE t1.a = t3.a AND t3.b = 'subp3' AND t2.a = t1.a;
--#
-- source: t/partition_explicit_prune.test:911
SELECT * FROM t2 ORDER BY a;
--#
-- source: t/partition_explicit_prune.test:912
SELECT * FROM t3 ORDER BY a;
--#
-- source: t/partition_explicit_prune.test:918
TRUNCATE TABLE t1 PARTITION(`p10-99`);
--#
-- source: t/partition_explicit_prune.test:923
ALTER TABLE t1 TRUNCATE PARTITION pNeg;
--#
-- source: t/partition_explicit_prune.test:934
SELECT * FROM t3 PARTITION (pNeg);
--#
-- source: t/partition_explicit_prune.test:954
INSERT INTO `t1` VALUES (1), (2), (3), (4), (5), (6), (7), (8), (9), (10),
(11), (12), (13), (14), (15), (16), (17), (18), (19), (20);
--#
-- source: t/partition_explicit_prune.test:960
SELECT * FROM t1 PARTITION (p0);
--#
-- source: t/partition_explicit_prune.test:962
SELECT * FROM t1 PARTITION (p1);
--#
-- source: t/partition_explicit_prune.test:964
SELECT * FROM t1 PARTITION (p2);
--#
-- source: t/partition_explicit_prune.test:966
SELECT * FROM t1 PARTITION (p3);
--#
-- source: t/partition_explicit_prune.test:968
SELECT * FROM t1 PARTITION (p3) WHERE id = 2;
--#
-- source: t/partition_explicit_prune.test:970
SELECT * FROM t1 PARTITION (foo);
--#
-- source: t/partition_explicit_prune.test:983
INSERT INTO `t2` VALUES (1), (2), (3), (4), (5), (6), (7), (8), (9), (10),
(11), (12), (13), (14), (15), (16), (17), (18), (19), (20);
--#
-- source: t/partition_explicit_prune.test:989
SELECT * FROM t2 PARTITION (p0);
--#
-- source: t/partition_explicit_prune.test:991
SELECT * FROM t2 PARTITION (p1);
--#
-- source: t/partition_explicit_prune.test:993
SELECT * FROM t2 PARTITION (p2);
--#
-- source: t/partition_explicit_prune.test:995
SELECT * FROM t2 PARTITION (p3);
--#
-- source: t/partition_explicit_prune.test:996
SELECT * FROM t2 PARTITION (p3) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:998
SELECT * FROM t2 PARTITION (p3) WHERE id = 2;
--#
-- source: t/partition_explicit_prune.test:1000
SELECT * FROM t2 PARTITION (foo);
--#
-- source: t/partition_explicit_prune.test:1013
INSERT INTO `t3` VALUES (1,'first'), (3,'third'),(5,'fifth'),(7,'seventh'),(0,'zilch'),(2,'second'),(4,'fourth'),(6,'sixth'),(8,'eighth'),(9,'ninth'),(10,'tenth'),(11,'eleventh'),(12,'twelfth'),(13,'thirteenth');
--#
-- source: t/partition_explicit_prune.test:1016
SELECT * FROM `t3`;
--#
-- source: t/partition_explicit_prune.test:1018
SELECT * FROM `t3` PARTITION (p0);
--#
-- source: t/partition_explicit_prune.test:1020
SELECT * FROM `t3` PARTITION (p1);
--#
-- source: t/partition_explicit_prune.test:1022
SELECT * FROM `t3` PARTITION (p2);
--#
-- source: t/partition_explicit_prune.test:1023
SELECT * FROM `t3` PARTITION (p2) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1025
DROP TABLE IF EXISTS `t4`;
--#
-- source: t/partition_explicit_prune.test:1026
CREATE TABLE `t4` (
  `id` int(32) default NULL
) DEFAULT CHARSET=latin1 PARTITION BY HASH (id) ;
--#
-- source: t/partition_explicit_prune.test:1030
INSERT INTO `t4` SELECT * FROM `t2`;
--#
-- source: t/partition_explicit_prune.test:1031
INSERT INTO `t4` SELECT * FROM `t2` ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1059
INSERT INTO `t5` VALUES (1, 'aaaaaaa', '2006-01-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1060
INSERT INTO `t5` VALUES (2, 'bbbbbbb', '2005-08-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1061
INSERT INTO `t5` VALUES (3, 'ccccccc', '1985-08-07 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1062
INSERT INTO `t5` VALUES (4, 'ddddddd', '2000-01-01 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1063
INSERT INTO `t5` VALUES (5, 'eeeeeee', '1999-12-01 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1064
INSERT INTO `t5` VALUES (6, 'fffffff', '2003-11-12 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1065
INSERT INTO `t5` VALUES (7, 'ggggggg', '1990-01-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1066
INSERT INTO `t5` VALUES (8, 'hhhhhhh', '1978-01-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1067
INSERT INTO `t5` VALUES (9, 'iiiiiii', '1979-01-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1068
INSERT INTO `t5` VALUES (10, 'jjjjjjj', '1992-01-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1069
INSERT INTO `t5` VALUES (11, 'kkkkkkk', '1993-01-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1070
INSERT INTO `t5` VALUES (12, 'mmmmmmm', '1994-01-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1071
INSERT INTO `t5` VALUES (13, 'nnnnnnn', '1989-01-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1072
INSERT INTO `t5` VALUES (14, 'ooooooo', '1983-12-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1073
INSERT INTO `t5` VALUES (15, 'ppppppp', '1986-06-05 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1074
INSERT INTO `t5` VALUES (16, 'qqqqqqq', '1974-04-11 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1075
INSERT INTO `t5` VALUES (17, 'qqqqqqq', '1960-03-15 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1076
INSERT INTO `t5` VALUES (18, 'sssssss', '1950-09-23 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1077
INSERT INTO `t5` VALUES (19, 'ttttttt', '1999-08-02 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1078
INSERT INTO `t5` VALUES (20, 'uuuuuuu', '1994-05-28 00:00:00');
--#
-- source: t/partition_explicit_prune.test:1081
SELECT * FROM `t5`;
--#
-- source: t/partition_explicit_prune.test:1082
SELECT * FROM `t5` PARTITION(p0) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1083
SELECT * FROM `t5` PARTITION(s0) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1084
SELECT * FROM `t5` PARTITION(s1) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1085
SELECT * FROM `t5` PARTITION(p1) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1086
SELECT * FROM `t5` PARTITION(s2) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1087
SELECT * FROM `t5` PARTITION(s3) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1088
SELECT * FROM `t5` PARTITION(p2) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1089
SELECT * FROM `t5` PARTITION(s4) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1090
SELECT * FROM `t5` PARTITION(s5) ORDER BY id;
--#
-- source: t/partition_explicit_prune.test:1097
create table t1 (a int) partition by hash(a) partitions 3;
--#
-- source: t/partition_explicit_prune.test:1099
explain select * from t1 where a=1;
--#
-- source: t/partition_explicit_prune.test:1100
explain select * from t1 partition (p1) where a=1;
--#
-- source: t/partition_explicit_prune.test:1101
explain select * from t1 partition (p1) where a=1 or a=2;
--#
-- source: t/partition_explicit_prune.test:1102
explain select * from t1 partition (p2) where a=1;
--#
-- source: t/partition_explicit_prune.test:1139
INSERT INTO t1 VALUES (-9, "negative nine"), (-8, "-8"), (-7, "-7"), (-6, "-6"), (-5, "-5"), (-4, "-4"), (-3, "-3"), (-2, "-2"), (-1, "-1");
--#
-- source: t/partition_explicit_prune.test:1140
INSERT INTO t1 VALUES (9, "nine"), (8, "8"), (7, "7"), (6, "6"), (5, "5"), (4, "4"), (3, "3"), (2, "2"), (1, "1");
--#
-- source: t/partition_explicit_prune.test:1141
INSERT INTO t1 VALUES (39, "Thirty nine"), (38, "38"), (37, "37"), (36, "36"), (35, "35"), (34, "34"), (33, "33"), (32, "32"), (31, "31");
--#
-- source: t/partition_explicit_prune.test:1142
INSERT INTO t1 VALUES (339, "Three hundred thirty nine"), (338, "338"), (337, "337"), (336, "336"), (335, "335"), (334, "334"), (333, "333"), (332, "332"), (331, "331");
--#
-- source: t/partition_explicit_prune.test:1143
INSERT INTO t1 VALUES (3339, "Three thousand three hundred thirty nine"), (3338, "3338"), (3337, "3337"), (3336, "3336"), (3335, "3335"), (3334, "3334"), (3333, "3333"), (3332, "3332"), (3331, "3331");
--#
-- source: t/partition_explicit_prune.test:1148
SELECT * FROM t1 PARTITION (subp3);
--#
-- source: t/partition_explicit_prune.test:1150
DELETE FROM t1 PARTITION (subp3);
--#
-- source: t/partition_explicit_prune.test:1157
DELETE FROM t1 PARTITION (`p0-29`);
--#
-- source: t/partition_explicit_prune.test:1162
SELECT * FROM t1 PARTITION (`p0-29`);
--#
-- source: t/partition_explicit_prune.test:1164
ALTER TABLE t1 PARTITION BY HASH (a) PARTITIONS 3;
--#
-- source: t/partition_explicit_prune.test:1166
DELETE FROM t1 PARTITION (p2);
--#
-- source: t/partition_explicit_prune.test:1180
SELECT * FROM t1 PARTITION(pNonexisting);
--#
-- source: t/partition_explicit_prune.test:1186
CREATE TABLE t1 (a INT) PARTITION BY HASH (a) PARTITIONS 3;
--#
-- source: t/partition_explicit_prune.test:1188
CREATE TABLE t2 LIKE t1 PARTITION (p0, p2);
--#
-- source: t/partition_explicit_prune.test:1191
DROP TABLE test.thread_to_monitor;
--#
-- source: t/partition_explicit_prune.test:1193
SET @@default_storage_engine = @old_default_storage_engine;
--#
-- source: t/partition_grant.test:3
drop schema if exists mysqltest_1;
--#
-- source: t/partition_grant.test:11
create schema mysqltest_1;
--#
-- source: t/partition_grant.test:22
revoke all privileges on *.* from mysqltest_1@localhost;
--#
-- source: t/partition_grant.test:25
grant select,alter on mysqltest_1.* to mysqltest_1@localhost;
--#
-- source: t/partition_grant.test:28
show grants for current_user;
--#
-- source: t/partition_grant.test:31
alter table t1 drop partition p2;
--#
-- source: t/partition_grant.test:35
grant drop on mysqltest_1.* to mysqltest_1@localhost;
--#
-- source: t/partition_grant.test:42
revoke alter on mysqltest_1.* from mysqltest_1@localhost;
--#
-- source: t/partition_grant.test:46
alter table t1 drop partition p3;
--#
-- source: t/partition_grant.test:51
revoke select,drop on mysqltest_1.* from mysqltest_1@localhost;
--#
-- source: t/partition_grant.test:60
grant alter on mysqltest_1.* to mysqltest_1@localhost;
--#
-- source: t/partition_grant.test:66
grant select, alter on mysqltest_1.* to mysqltest_1@localhost;
--#
-- source: t/partition_grant.test:76
drop schema mysqltest_1;
--#
-- source: t/partition_hash.test:32
INSERT INTO t1 VALUES
(1308614400,18446744073709551615),
(1308700800,0xFFFFFFFFFFFFFFFE),
(1308787200,18446744073709551613),
(1308873600,18446744073709551612),
(1308873600, 12531568256096620965),
(1308873600, 12531568256096),
(1308873600, 9223372036854775808);
--#
-- source: t/partition_hash.test:40
SELECT a,b,HEX(b) FROM t1 ORDER BY a, b;
--#
-- source: t/partition_hash.test:44
SELECT * FROM t1 WHERE b = 9223372036854775808;
--#
-- source: t/partition_hash.test:45
SELECT * FROM t1 WHERE b = 18446744073709551612;
--#
-- source: t/partition_hash.test:46
SELECT * FROM t1 WHERE b = 18446744073709551615;
--#
-- source: t/partition_hash.test:48
EXPLAIN SELECT * FROM t1 WHERE b = 9223372036854775808;
--#
-- source: t/partition_hash.test:49
EXPLAIN SELECT * FROM t1 WHERE b = 18446744073709551612;
--#
-- source: t/partition_hash.test:50
EXPLAIN SELECT * FROM t1 WHERE b = 18446744073709551615;
--#
-- source: t/partition_hash.test:56
CREATE TABLE t1 (c1 INT)
  PARTITION BY HASH (c1)
  PARTITIONS 15;
--#
-- source: t/partition_hash.test:60
ALTER TABLE t1 COALESCE PARTITION 13;
--#
-- source: t/partition_hash.test:62
CREATE TABLE t1 (c1 INT)
  PARTITION BY LINEAR HASH (c1)
  PARTITIONS 5;
--#
-- source: t/partition_hash.test:66
ALTER TABLE t1 COALESCE PARTITION 3;
--#
-- source: t/partition_hash.test:72
CREATE TABLE t1 (c1 INT)
  PARTITION BY LINEAR HASH (c1)
  PARTITIONS 3;
--#
-- source: t/partition_hash.test:75
INSERT INTO t1 VALUES (1), (2), (3), (4), (5), (6), (7);
--#
-- source: t/partition_hash.test:86
create table t1 (a int unsigned)
partition by hash(a div 2)
partitions 4;
--#
-- source: t/partition_hash.test:89
insert into t1 values (null),(0),(1),(2),(3),(4),(5),(6),(7);
--#
-- source: t/partition_hash.test:90
select * from t1 where a < 0;
--#
-- source: t/partition_hash.test:91
select * from t1 where a is null or (a >= 5 and a <= 7);
--#
-- source: t/partition_hash.test:93
select * from t1 where a is not null;
--#
-- source: t/partition_hash.test:94
select * from t1 where a >= 1 and a < 3;
--#
-- source: t/partition_hash.test:95
select * from t1 where a >= 3 and a <= 5;
--#
-- source: t/partition_hash.test:96
select * from t1 where a > 2 and a < 4;
--#
-- source: t/partition_hash.test:97
select * from t1 where a > 3 and a <= 6;
--#
-- source: t/partition_hash.test:98
select * from t1 where a > 5;
--#
-- source: t/partition_hash.test:99
select * from t1 where a >= 1 and a <= 5;
--#
-- source: t/partition_hash.test:101
explain select * from t1 where a < 0;
--#
-- source: t/partition_hash.test:102
explain select * from t1 where a is null or (a >= 5 and a <= 7);
--#
-- source: t/partition_hash.test:104
explain select * from t1 where a is not null;
--#
-- source: t/partition_hash.test:105
explain select * from t1 where a >= 1 and a < 3;
--#
-- source: t/partition_hash.test:106
explain select * from t1 where a >= 3 and a <= 5;
--#
-- source: t/partition_hash.test:107
explain select * from t1 where a > 2 and a < 4;
--#
-- source: t/partition_hash.test:108
explain select * from t1 where a > 3 and a <= 6;
--#
-- source: t/partition_hash.test:109
explain select * from t1 where a > 5;
--#
-- source: t/partition_hash.test:110
explain select * from t1 where a >= 1 and a <= 5;
--#
-- source: t/partition_hash.test:128
insert into t1 values (1,1,1);
--#
-- source: t/partition_hash.test:130
insert into t1 values (2,1,1);
--#
-- source: t/partition_hash.test:131
insert into t1 values (3,1,1);
--#
-- source: t/partition_hash.test:132
insert into t1 values (4,1,1);
--#
-- source: t/partition_hash.test:133
insert into t1 values (5,1,1);
--#
-- source: t/partition_hash.test:137
update t1 set c=3 where b=1;
--#
-- source: t/partition_hash.test:140
select b from t1 where a=3;
--#
-- source: t/partition_hash.test:141
select b,c from t1 where a=1 AND b=1;
--#
-- source: t/partition_hash.test:143
delete from t1 where a=1;
--#
-- source: t/partition_hash.test:144
delete from t1 where c=3;
--#
-- source: t/partition_hash.test:186
CREATE TABLE t1 (f1 INTEGER, f2 char(20)) PARTITION BY HASH(f1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:187
INSERT INTO t1 SET f1 = 0 - 1, f2 = '#######';
--#
-- source: t/partition_hash.test:194
create table t1 (c1 int DEFAULT NULL,
                 c2 varchar (30) DEFAULT NULL,
                 c3 date DEFAULT NULL)
partition by hash (to_days(c3))
partitions 12;
--#
-- source: t/partition_hash.test:200
insert into t1 values
(136,'abc','2002-01-05'),(142,'abc','2002-02-14'),(162,'abc','2002-06-28'),
(182,'abc','2002-11-09'),(158,'abc','2002-06-01'),(184,'abc','2002-11-22');
--#
-- source: t/partition_hash.test:204
select * from t1 where c3 between '2002-01-01' and '2002-12-31';
--#
-- source: t/partition_hash.test:219
CREATE TABLE T (a INT) ENGINE=InnoDB;
--#
-- source: t/partition_hash.test:222
DROP TABLE T;
--#
-- source: t/partition_hash.test:231
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:234
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:237
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:240
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:243
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:246
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:249
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:252
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:255
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:258
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:261
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:264
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 1;
--#
-- source: t/partition_hash.test:267
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:270
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:273
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:276
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:279
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:282
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:285
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:288
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:291
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:294
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:297
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:300
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 2;
--#
-- source: t/partition_hash.test:303
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:306
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:309
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:312
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:315
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:318
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:321
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:324
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:327
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:330
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:333
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:336
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 3;
--#
-- source: t/partition_hash.test:339
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:342
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:345
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:348
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:351
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:354
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:357
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:360
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:363
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:366
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:369
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:372
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 4;
--#
-- source: t/partition_hash.test:375
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:378
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:381
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:384
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:387
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:390
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:393
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:396
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:399
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:402
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:405
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:408
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 5;
--#
-- source: t/partition_hash.test:411
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:414
CREATE TABLE t1 (c1 SMALLINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:417
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:420
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:423
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:426
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:429
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:432
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:435
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:438
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:441
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:444
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 10;
--#
-- source: t/partition_hash.test:447
CREATE TABLE t1 (c1 TINYINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:451
CREATE TABLE t1 (c1 MEDIUMINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:454
CREATE TABLE t1 (c1 INT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:457
CREATE TABLE t1 (c1 INTEGER NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:460
CREATE TABLE t1 (c1 BIGINT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:463
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:466
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:469
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:472
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:475
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_hash.test:478
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1) PARTITIONS 50;
--#
-- source: t/partition_index_innodb.test:4
CREATE TABLE t1
(a smallint,
 b smallint,
 c smallint,
 KEY  a (a),
 KEY  b (b)
) ENGINE=InnoDB
PARTITION BY HASH(c) PARTITIONS 3;
--#
-- source: t/partition_index_innodb.test:16
INSERT INTO t1 VALUES (1,1,1), (1,1,1+3), (1,1,1+6), (1,1,1+9);
--#
-- source: t/partition_index_innodb.test:18
INSERT INTO t1 VALUES (1,2,1+12), (2,2,2+15), (2,2,2+18), (1,2,3+21);
--#
-- source: t/partition_index_innodb.test:20
INSERT INTO t1 VALUES (2,2,1+24);
--#
-- source: t/partition_index_innodb.test:21
INSERT INTO t1 VALUES (2,1,1+27);
--#
-- source: t/partition_index_innodb.test:22
CREATE TABLE t2 (a int primary key) ENGINE = InnoDB;
--#
-- source: t/partition_index_innodb.test:23
INSERT INTO t2 VALUES (0), (1), (2), (3), (4), (5), (6), (7), (8), (9);
--#
-- source: t/partition_index_innodb.test:24
INSERT INTO t1 SELECT 1, 1, 97 FROM t2 LIMIT 10;
--#
-- source: t/partition_index_innodb.test:25
INSERT INTO t1 SELECT 2, 1, 98 FROM t2 LIMIT 4;
--#
-- source: t/partition_index_innodb.test:26
INSERT INTO t1 SELECT 1, 2, 99 FROM t2 LIMIT 4;
--#
-- source: t/partition_index_innodb.test:29
SET @old_opt_switch = @@session.optimizer_switch;
--#
-- source: t/partition_index_innodb.test:30
SET SESSION optimizer_switch="index_merge=on";
--#
-- source: t/partition_index_innodb.test:31
SET SESSION optimizer_switch="index_merge_intersection=on";
--#
-- source: t/partition_index_innodb.test:32
SET SESSION optimizer_switch="index_merge_sort_union=off";
--#
-- source: t/partition_index_innodb.test:33
SET SESSION optimizer_switch="index_merge_union=off";
--#
-- source: t/partition_index_innodb.test:36
SET SESSION optimizer_trace="enabled=on";
--#
-- source: t/partition_index_innodb.test:38
EXPLAIN SELECT a,b,c FROM t1 WHERE b = 2 AND a = 2 AND  c > 0 AND c < 100;
--#
-- source: t/partition_index_innodb.test:41
SELECT TRACE FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: t/partition_index_innodb.test:70
SELECT a,b,c FROM t1 WHERE b = 2 AND a = 2 AND  c > 0 AND c < 100;
--#
-- source: t/partition_index_innodb.test:71
EXPLAIN SELECT a,b,c FROM t1 WHERE a = 2 AND b = 2 AND c IN (13,25,28);
--#
-- source: t/partition_index_innodb.test:73
SELECT a,b,c FROM t1 WHERE a = 2 AND b = 2 AND c IN (13,25,28);
--#
-- source: t/partition_index_innodb.test:74
SET SESSION optimizer_switch="index_merge_intersection=off";
--#
-- source: t/partition_index_innodb.test:80
INSERT INTO t1 SELECT 1, 1, 97 FROM t2, t2 t3 LIMIT 32;
--#
-- source: t/partition_index_innodb.test:82
SET SESSION optimizer_switch="index_merge_union=on";
--#
-- source: t/partition_index_innodb.test:83
EXPLAIN SELECT a,b,c FROM t1 WHERE (b = 2 OR a = 2) AND  c > 0 AND c < 100;
--#
-- source: t/partition_index_innodb.test:126
SELECT a,b,c FROM t1 WHERE (b = 2 OR a = 2) AND  c > 0 AND c < 100;
--#
-- source: t/partition_index_innodb.test:133
INSERT INTO t1 SELECT 1, 1, 97 FROM t2, t2 t3 LIMIT 48;
--#
-- source: t/partition_index_innodb.test:135
SET SESSION optimizer_switch="index_merge_sort_union=on";
--#
-- source: t/partition_index_innodb.test:136
EXPLAIN SELECT a,b,c FROM t1 WHERE (b >= 2 OR a >= 2) AND  c > 0 AND c < 100;
--#
-- source: t/partition_index_innodb.test:140
SET SESSION optimizer_trace="enabled=off";
--#
-- source: t/partition_index_innodb.test:144
SELECT a,b,c FROM t1 WHERE (b >= 2 OR a >= 2) AND  c > 0 AND c < 100;
--#
-- source: t/partition_index_innodb.test:150
SET @@session.optimizer_switch = @old_opt_switch;
--#
-- source: t/partition_innodb.test:12
CREATE TABLE t1 (fld1 INT PRIMARY KEY) ENGINE= INNODB PARTITION BY HASH(fld1)
PARTITIONS 5;
--#
-- source: t/partition_innodb.test:17
ALTER TABLE t1 ENGINE= ARCHIVE;
--#
-- source: t/partition_innodb.test:31
CREATE TABLE t1
(a INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
 b VARCHAR(200),
 c TEXT)
ENGINE=InnoDB
PARTITION BY HASH(a) PARTITIONS 1;
--#
-- source: t/partition_innodb.test:39
CREATE FULLTEXT INDEX msg ON t1 (b, c);
--#
-- source: t/partition_innodb.test:43
CREATE TABLE t1
(a INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
 b VARCHAR(200),
 c TEXT,
 FULLTEXT (b, c))
ENGINE=InnoDB
PARTITION BY HASH(a) PARTITIONS 1;
--#
-- source: t/partition_innodb.test:63
INSERT INTO t1 VALUES (1), (2), (3), (4), (5), (6);
--#
-- source: t/partition_innodb.test:64
CHECKSUM TABLE t1;
--#
-- source: t/partition_innodb.test:65
ALTER TABLE t1 CHECKSUM = 1;
--#
-- source: t/partition_innodb.test:72
CREATE TABLE t1 (
  i INT
) ENGINE=InnoDB;
--#
-- source: t/partition_innodb.test:102
INSERT INTO t1 VALUES (-1, 'Only negative pk value');
--#
-- source: t/partition_innodb.test:104
INSERT INTO t1 VALUES (0, 'Mod Zero'), (1, 'One'), (2, 'Two'), (3, 'Three'),
(10, 'Zero'), (11, 'Mod One'), (12, 'Mod Two'), (13, 'Mod Three'),
(20, '0'), (21, '1'), (22, '2'), (23, '3'),
(4, '4'), (5, '5'), (6, '6'), (7, '7'), (8, '8'), (9, '9');
--#
-- source: t/partition_innodb.test:108
INSERT INTO t1 SELECT a + 30, b FROM t1 WHERE a >= 0;
--#
-- source: t/partition_innodb.test:110
EXPLAIN SELECT b FROM t1 WHERE b between 'L' and 'N' AND a > -100;
--#
-- source: t/partition_innodb.test:117
CREATE TABLE t1 (a INT, KEY(a))
ENGINE = InnoDB
PARTITION BY KEY (a) PARTITIONS 1;
--#
-- source: t/partition_innodb.test:120
SELECT 1 FROM t1 WHERE a > (SELECT LAST_INSERT_ID() FROM t1 LIMIT 0)
ORDER BY a;
--#
-- source: t/partition_innodb.test:140
insert into t1(c2,c3) values ("Test row",'2010-01-01 00:00:00');
--#
-- source: t/partition_innodb.test:143
SELECT PARTITION_NAME, TABLE_ROWS FROM INFORMATION_SCHEMA.PARTITIONS WHERE TABLE_NAME = 't1' AND TABLE_SCHEMA = 'test';
--#
-- source: t/partition_innodb.test:158
SET @old_innodb_thread_concurrency := @@innodb_thread_concurrency;
--#
-- source: t/partition_innodb.test:159
SET @old_innodb_thread_sleep_delay := @@innodb_thread_sleep_delay;
--#
-- source: t/partition_innodb.test:173
INSERT INTO t1 VALUES (1, 1), (2, 2), (3, 3), (4, 4), (5, 5);
--#
-- source: t/partition_innodb.test:182
ALTER TABLE t1
REORGANIZE PARTITION hour_003, hour_004 INTO
(PARTITION oldest VALUES LESS THAN (4));
--#
-- source: t/partition_innodb.test:190
SELECT COUNT(*) = 1
FROM information_schema.processlist
WHERE INFO like 'ALTER TABLE t1%REORGANIZE PARTITION hour_003, hour_004%'
AND STATE = 'Waiting for table metadata lock';
--#
-- source: t/partition_innodb.test:228
INSERT INTO t1 VALUES 
(NULL, 'Lachlan', '2009-09-13'),
  (NULL, 'Clint', '2009-09-13'),
  (NULL, 'John', '2009-09-14'),
  (NULL, 'Dave', '2009-09-14'),
  (NULL, 'Jeremy', '2009-09-15'),
  (NULL, 'Scott', '2009-09-15'),
  (NULL, 'Jeff', '2009-09-16'),
  (NULL, 'Joe', '2009-09-16');
--#
-- source: t/partition_innodb.test:239
UPDATE t1 SET name = 'Mattias' WHERE id = 7;
--#
-- source: t/partition_innodb.test:240
SELECT * FROM t1 WHERE id = 7;
--#
-- source: t/partition_innodb.test:243
SET lock_wait_timeout = 1;
--#
-- source: t/partition_innodb.test:246
ALTER TABLE t1 DROP PARTITION p3;
--#
-- source: t/partition_innodb.test:268
INSERT INTO t1 VALUES (10),(30),(50);
--#
-- source: t/partition_innodb.test:269
INSERT INTO t1 VALUES (70);
--#
-- source: t/partition_innodb.test:270
INSERT INTO t1 VALUES (80);
--#
-- source: t/partition_innodb.test:271
INSERT INTO t1 VALUES (89);
--#
-- source: t/partition_innodb.test:273
INSERT INTO t1 VALUES (90);
--#
-- source: t/partition_innodb.test:277
insert INTO t1 VALUES (110);
--#
-- source: t/partition_innodb.test:279
EXPLAIN SELECT * FROM t1 WHERE a > 90;
--#
-- source: t/partition_innodb.test:280
EXPLAIN SELECT * FROM t1 WHERE a >= 90;
--#
-- source: t/partition_innodb.test:281
EXPLAIN SELECT * FROM t1 WHERE a = 90;
--#
-- source: t/partition_innodb.test:282
EXPLAIN SELECT * FROM t1 WHERE a = 89;
--#
-- source: t/partition_innodb.test:283
EXPLAIN SELECT * FROM t1 WHERE a >= 89;
--#
-- source: t/partition_innodb.test:284
EXPLAIN SELECT * FROM t1 WHERE a > 89;
--#
-- source: t/partition_innodb.test:285
EXPLAIN SELECT * FROM t1 WHERE a = 100;
--#
-- source: t/partition_innodb.test:286
EXPLAIN SELECT * FROM t1 WHERE a >= 100;
--#
-- source: t/partition_innodb.test:287
EXPLAIN SELECT * FROM t1 WHERE a > 100;
--#
-- source: t/partition_innodb.test:293
CREATE TABLE t2 (
  id INT,
  PRIMARY KEY (id)
) ENGINE=InnoDB ;
--#
-- source: t/partition_innodb.test:298
CREATE TABLE t1 (
  id INT NOT NULL AUTO_INCREMENT,
  parent_id INT DEFAULT NULL,
  PRIMARY KEY (id),
  KEY parent_id (parent_id)
) ENGINE=InnoDB;
--#
-- source: t/partition_innodb.test:305
ALTER TABLE t1 PARTITION BY HASH (id) PARTITIONS 1;
--#
-- source: t/partition_innodb.test:308
ALTER TABLE t1 ADD CONSTRAINT test_ibfk_1 FOREIGN KEY (parent_id) REFERENCES t2 (id);
--#
-- source: t/partition_innodb.test:310
ALTER TABLE t1 PARTITION BY HASH (id) PARTITIONS 2;
--#
-- source: t/partition_innodb.test:326
insert into t1 values ('a', 3, 'w', '2001-10-27 04:34:00');
--#
-- source: t/partition_innodb.test:327
insert into t1 values ('r', 7, 'w', '2001-10-27 05:34:00');
--#
-- source: t/partition_innodb.test:328
insert into t1 values ('g', 10, 'w', '2001-10-27 06:34:00');
--#
-- source: t/partition_innodb.test:329
update t1 set a = 'c' where a > 'f';
--#
-- source: t/partition_innodb.test:342
insert into t1 values  ('j');
--#
-- source: t/partition_innodb.test:343
update t1 set a = 'z' where (a >= 'j');
--#
-- source: t/partition_innodb.test:360
alter table t1 reorganize partition p1,p2 into
( partition p2 values less than (to_days('2009-03-01')));
--#
-- source: t/partition_innodb.test:373
INSERT INTO t1 VALUES (1,1), (2,2), (3,3), (4,4), (5,5), (6,6), (7,7), (8,8),
                      (9,9), (10,10), (11,11);
--#
-- source: t/partition_innodb.test:376
SET @old_transaction_isolation := @@session.transaction_isolation;
