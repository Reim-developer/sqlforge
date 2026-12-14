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
-- source: t/window_functions.test:3145
INSERT INTO t VALUES
(7),(184),(12),(8),(14),(14),(2),(11),(6),(113),(4),(9),(2),(6),(10),(178),(1)
,(2),(8),(204),(4),(15),(7),(253),(14),(3),(10),(11),(15),(15);
--#
-- source: t/window_functions.test:3150
SELECT nt, COUNT(*) FROM
(SELECT  col_int, NTILE( 9 ) OVER ( ORDER BY col_int) nt FROM t ) AS s1
GROUP BY nt;
--#
-- source: t/window_functions.test:3161
CREATE TABLE t1(a INT, b CHAR(1), c DATETIME, d BLOB);
--#
-- source: t/window_functions.test:3162
INSERT INTO t1 VALUES (1,'x','2010-01-01','blob'), (2, 'y', '2011-01-01', ''),
(3, 'y', '2012-01-01', ''), (4, 't', '2012-01-01', 'blob'),
(5, null, '2013-01-01', null);
--#
-- source: t/window_functions.test:3169
SELECT a, b, c, SUM(a) OVER
(RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
FROM t1;
--#
-- source: t/window_functions.test:3175
SELECT a, b, c, SUM(a) OVER
(ORDER BY b RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
FROM t1;
--#
-- source: t/window_functions.test:3180
SELECT a, b, c, SUM(a) OVER
(w RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
FROM t1
WINDOW w AS (ORDER BY b);
--#
-- source: t/window_functions.test:3186
SELECT a, b, c, d, SUM(a) OVER
(ORDER BY d RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
FROM t1;
--#
-- source: t/window_functions.test:3191
SELECT a, b, c, SUM(a) OVER
(RANGE UNBOUNDED PRECEDING)
FROM t1;
--#
-- source: t/window_functions.test:3195
SELECT a, b, c, SUM(a) OVER
(w RANGE UNBOUNDED PRECEDING)
FROM t1
WINDOW w AS ();
--#
-- source: t/window_functions.test:3202
SELECT a, b, c, SUM(a) OVER
(RANGE BETWEEN 2 PRECEDING AND CURRENT ROW)
FROM t1;
--#
-- source: t/window_functions.test:3208
SELECT a, b, c, SUM(a) OVER
(ORDER BY b RANGE BETWEEN 2 PRECEDING AND CURRENT ROW)
FROM t1;
--#
-- source: t/window_functions.test:3213
SELECT a, b, c, SUM(a) OVER
(ORDER BY a RANGE BETWEEN 2 PRECEDING AND CURRENT ROW)
FROM t1;
--#
-- source: t/window_functions.test:3219
SELECT a, b, c, SUM(a) OVER
(ORDER BY c RANGE BETWEEN 2 PRECEDING AND CURRENT ROW)
FROM t1;
--#
-- source: t/window_functions.test:3233
CREATE TABLE t1 (pk int NOT NULL, col_int int DEFAULT NULL);
--#
-- source: t/window_functions.test:3234
CREATE TABLE t2 (pk int NOT NULL AUTO_INCREMENT PRIMARY KEY,
                 col_int int DEFAULT NULL,
                 col_int2 int DEFAULT NULL);
--#
-- source: t/window_functions.test:3238
INSERT INTO t1 VALUES (1,88), (2,99);
--#
-- source: t/window_functions.test:3239
INSERT INTO t2 VALUES (1,2,3) , (4,5,6);
--#
-- source: t/window_functions.test:3241
SELECT ROW_NUMBER() OVER (ORDER BY t2.col_int) AS rn,
       COUNT(DISTINCT t1.col_int) AS cnt,
       SUM(DISTINCT t1.col_int) AS `sum`
   FROM t1 LEFT JOIN t2 ON t1.pk = t2.pk WHERE t1.pk IN (1)
   GROUP BY t1.pk;
--#
-- source: t/window_functions.test:3247
SELECT ROW_NUMBER() OVER () AS rn,
       COUNT(DISTINCT t1.col_int) AS cnt,
       SUM(DISTINCT t1.col_int) AS `sum`
   FROM t1 LEFT JOIN t2 ON t1.pk = t2.pk WHERE t1.pk IN (1)
   GROUP BY t1.pk;
--#
-- source: t/window_functions.test:3253
SELECT ROW_NUMBER() OVER (),
       FIRST_VALUE(SUM(DISTINCT t1.col_int)) OVER (ORDER BY t1.pk),
       FIRST_VALUE(SUM(DISTINCT t1.col_int) + 1) OVER (ORDER BY t1.pk),
       SUM(DISTINCT t1.col_int),
       RANK() OVER (ORDER BY t1.pk)
   FROM t1 LEFT JOIN t2 ON t1.pk = t2.pk WHERE t1.pk IN (1)
   GROUP BY t1.pk;
--#
-- source: t/window_functions.test:3267
INSERT INTO t VALUES (NULL), (1), (3), (6), (10);
--#
-- source: t/window_functions.test:3268
CREATE VIEW v1 AS
  SELECT STDDEV_SAMP(a) OVER ( ORDER BY a ROWS CURRENT ROW) AS std_dev_samp FROM t;
--#
-- source: t/window_functions.test:3271
SELECT STDDEV_SAMP(a) OVER ( ORDER BY a ROWS CURRENT ROW ) AS std_dev_samp FROM t;
--#
-- source: t/window_functions.test:3274
CREATE OR REPLACE VIEW v1 AS SELECT STDDEV_SAMP(a) FROM  t;
--#
-- source: t/window_functions.test:3276
SELECT STDDEV_SAMP(a) FROM t;
--#
-- source: t/window_functions.test:3286
CREATE TABLE t1(c1 int, c2 int);
--#
-- source: t/window_functions.test:3287
CREATE TABLE t2(c1 int, c2 int);
--#
-- source: t/window_functions.test:3289
INSERT INTO t1 VALUES
(1,-1208352768),(2,NULL),(3,212140032),(4,5),(5,3),(6,NULL),(7,1),(8,9),
(9,-1563688960),(10,-288358400),(11,NULL),(12,9),(13,9),(14,NULL),(15,NULL),
(16,NULL),(17,5),(18,1),(19,4),(20,0),(21,-2036334592),(22,1),
(23,1961558016),(24,0),(25,NULL);
--#
-- source: t/window_functions.test:3295
INSERT INTO t2 VALUES
(1,553648128),(2,0),(3,3),(4,8),(5,1662844928),(6,0),(7,NULL),
(8,7),(9,NULL),(10,NULL);
--#
-- source: t/window_functions.test:3299
SELECT RANK() OVER ( ORDER BY MIN( t2 . c1 ) + MAX( t1 . c2 )  ) AS rnk
   FROM t1 RIGHT OUTER JOIN t2 ON t1.c1 = t2.c2
   ORDER BY rnk;
--#
-- source: t/window_functions.test:3306
SELECT 2 FROM t1
 ORDER BY SUM(c1) OVER
    (PARTITION BY COUNT(c2)+(SELECT SUM(c1) FROM t2)) DESC;
--#
-- source: t/window_functions.test:3315
CREATE TABLE te2 (c1 int, c2 int) ENGINE=Memory;
--#
-- source: t/window_functions.test:3316
INSERT INTO te2 VALUES(1,1351614464 );
--#
-- source: t/window_functions_big.test:19
CREATE TABLE td(d INT);
--#
-- source: t/window_functions_big.test:21
INSERT INTO td(d) VALUES (10),(1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/window_functions_big.test:22
INSERT INTO td(d) SELECT d+10 FROM td UNION
               SELECT d+20 FROM td UNION
               SELECT d+30 FROM td UNION
               SELECT d+40 FROM td UNION
               SELECT d+50 FROM td UNION
               SELECT d+60 FROM td UNION
               SELECT d+70 FROM td UNION
               SELECT d+80 FROM td UNION
               SELECT d+90 FROM td;
--#
-- source: t/window_functions_big.test:31
INSERT INTO td(d) SELECT d+100 FROM td UNION
               SELECT d+200 FROM td UNION
               SELECT d+300 FROM td UNION
               SELECT d+400 FROM td UNION
               SELECT d+500 FROM td UNION
               SELECT d+600 FROM td UNION
               SELECT d+700 FROM td UNION
               SELECT d+800 FROM td UNION
               SELECT d+900 FROM td;
--#
-- source: t/window_functions_big.test:40
INSERT INTO td(d) SELECT d+1000 FROM td UNION
               SELECT d+2000 FROM td UNION
               SELECT d+3000 FROM td UNION
               SELECT d+4000 FROM td UNION
               SELECT d+5000 FROM td UNION
               SELECT d+6000 FROM td UNION
               SELECT d+7000 FROM td UNION
               SELECT d+8000 FROM td UNION
               SELECT d+9000 FROM td;
--#
-- source: t/window_functions_big.test:49
INSERT INTO td(d) SELECT d+10000 FROM td UNION
               SELECT d+20000 FROM td UNION
               SELECT d+30000 FROM td UNION
               SELECT d+40000 FROM td UNION
               SELECT d+50000 FROM td UNION
               SELECT d+60000 FROM td UNION
               SELECT d+70000 FROM td UNION
               SELECT d+80000 FROM td UNION
               SELECT d+90000 FROM td;
--#
-- source: t/window_functions_big.test:58
INSERT INTO td(d) SELECT d+100000 FROM td UNION
               SELECT d+200000 FROM td UNION
               SELECT d+300000 FROM td UNION
               SELECT d+400000 FROM td UNION
               SELECT d+500000 FROM td UNION
               SELECT d+600000 FROM td UNION
               SELECT d+700000 FROM td UNION
               SELECT d+800000 FROM td UNION
               SELECT d+900000 FROM td;
--#
-- source: t/window_functions_big.test:68
CREATE TABLE cpy(d INT, summ INT, nth INT, lagg INT);
--#
-- source: t/window_functions_big.test:70
INSERT INTO cpy SELECT d, SUM(d) OVER w summ, NTH_VALUE(d, 3) OVER w nth, LAG(d, 20) OVER w lagg FROM td
                WINDOW w AS (ORDER BY d ROWS BETWEEN 10 PRECEDING AND 10 FOLLOWING);
--#
-- source: t/window_functions_big.test:73
SELECT * from cpy ORDER BY d DESC LIMIT 10;
--#
-- source: t/window_functions_big.test:86
DROP TABLE td, cpy;
--#
-- source: t/window_functions_big.test:100
CREATE TABLE `C` (
  `pk` int(11) NOT NULL AUTO_INCREMENT,
  `col_int` int(11) NOT NULL,
  `col_int_gckey` int(11) GENERATED ALWAYS AS ((`col_int` + `col_int`)) VIRTUAL NOT NULL,
  `col_int_key` int(11) GENERATED ALWAYS AS ((`col_int_gckey` + `col_int`)) VIRTUAL NOT NULL,
  `col_date` date NOT NULL,
  `col_date_gckey` date GENERATED ALWAYS AS ((`col_date` + interval 30 day)) VIRTUAL NOT NULL,
  `col_date_key` date GENERATED ALWAYS AS ((`col_date_gckey` + interval 30 day)) VIRTUAL NOT NULL,
  `col_datetime` datetime NOT NULL,
  `col_time` time NOT NULL,
  `col_datetime_gckey` datetime GENERATED ALWAYS AS (addtime(`col_datetime`,`col_time`)) VIRTUAL NOT NULL,
  `col_time_gckey` time GENERATED ALWAYS AS (addtime(`col_datetime`,`col_time`)) VIRTUAL NOT NULL,
  `col_datetime_key` datetime GENERATED ALWAYS AS (addtime(`col_datetime_gckey`,`col_time`)) VIRTUAL NOT NULL,
  `col_time_key` time GENERATED ALWAYS AS (addtime(`col_datetime`,`col_time_gckey`)) VIRTUAL NOT NULL,
  `col_varchar` varchar(15) NOT NULL,
  `col_varchar_gckey` varchar(15) GENERATED ALWAYS AS (concat(`col_varchar`,`col_varchar`)) VIRTUAL NOT NULL,
  `col_varchar_key` varchar(15) GENERATED ALWAYS AS (concat(`col_varchar_gckey`,_latin1'x')) VIRTUAL NOT NULL,
  PRIMARY KEY (`pk`),
  UNIQUE KEY `col_date_key` (`col_date_key`),
  UNIQUE KEY `col_date_key_2` (`col_date_key`,`col_time_key`,`col_datetime_key`),
  UNIQUE KEY `col_varchar_key` (`col_varchar_key`(3)),
  UNIQUE KEY `col_varchar_key_2` (`col_varchar_key`(5) DESC),
  UNIQUE KEY `col_int_key_3` (`col_int_key`,`col_varchar_key`(5)),
  UNIQUE KEY `col_int_key_4` (`col_int_key` DESC,`col_varchar_key`(5)),
  UNIQUE KEY `col_varchar_key_3` (`col_varchar_key`(2),`col_varchar`(3)),
  UNIQUE KEY `col_varchar_key_4` (`col_varchar_key`(2) DESC,`col_varchar`(3) DESC),
  UNIQUE KEY `col_int_key_10` (`col_int_key`,`col_varchar_key`(5),`col_date_key`,`col_time_key`,`col_datetime_key`),
  KEY `col_int_gckey` (`col_int_gckey`),
  KEY `col_int_gckey_2` (`col_int_gckey` DESC),
  KEY `col_date_gckey` (`col_date_gckey`),
  KEY `col_datetime_gckey` (`col_datetime_gckey`),
  KEY `col_time_gckey` (`col_time_gckey`),
  KEY `col_varchar_gckey` (`col_varchar_gckey`(5)),
  KEY `col_int_key` (`col_int_key`),
  KEY `col_int_key_2` (`col_int_key` DESC),
  KEY `col_time_key` (`col_time_key`),
  KEY `col_datetime_key` (`col_datetime_key`),
  KEY `col_int_key_5` (`col_int_key`,`col_int`),
  KEY `col_int_key_6` (`col_int_key` DESC,`col_int` DESC),
  KEY `col_int_key_7` (`col_int_key`,`col_date_key`),
  KEY `col_int_key_8` (`col_int_key`,`col_time_key`),
  KEY `col_int_key_9` (`col_int_key`,`col_datetime_key`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=latin1;
--#
-- source: t/window_functions_big.test:144
INSERT INTO `C` (`pk`, `col_int`, `col_date`, `col_datetime`, `col_time`, `col_varchar`)
       VALUES (1, 9, '2009-11-04', '2006-10-12 19:52:02', '18:19:40', 'a'),
              (2, 4, '2009-05-21', '2005-09-13 00:00:00', '07:45:25', 'tef'),
              (3, 0, '1900-01-01', '2002-09-03 04:42:41', '13:17:14', 'efqsd'),
              (4, 149, '2000-11-05', '2007-02-08 07:29:31', '10:38:21', 'fqsdk'),
              (5, 8, '0000-00-00', '2000-11-07 15:28:31', '23:04:47', 'qsdksji'),
              (6, 8, '2002-06-07', '2007-09-19 02:35:12', '07:33:31', 'sdks'),
              (7, 5, '2008-06-02', '1900-01-01 00:00:00', '14:41:02', 'dksjij'),
              (8, 7, '2000-07-26', '2007-11-27 00:19:33', '23:30:25', 'sjijcsz'),
              (9, 8, '2008-09-16', '2004-12-17 11:22:46', '06:11:14', 'i'),
              (10, 104, '2002-03-06', '2007-02-04 13:09:16', '22:24:50', 'jcszxw'),
              (11, 1, '2004-01-10', '2008-03-19 08:36:41', '00:03:00', 'csz'),
              (12, 4, '2002-02-21', '2008-03-27 03:09:30', '06:52:39', 'szxwbjj'),
              (13, 8, '2004-07-01', '2001-10-20 06:42:39', '08:49:41', 'xwb'),
              (14, 7, '2008-08-13', '2002-04-05 00:00:00', '05:52:03', 'wbjjvvk'),
              (15, 8, '2008-12-18', '1900-01-01 00:00:00', '00:00:00', 'bj'),
              (16, 6, '2002-08-03', '2008-04-14 09:20:36', '00:00:00', 'jjvvk'),
              (17, 97, '2001-06-11', '2002-11-07 00:00:00', '13:30:55', 'j');
--#
-- source: t/window_functions_big.test:163
CREATE TABLE `DD` (
  `pk` int(11) NOT NULL AUTO_INCREMENT,
  `col_int` int(11) NOT NULL,
  `col_int_gckey` int(11) GENERATED ALWAYS AS ((`col_int` + `col_int`)) VIRTUAL NOT NULL,
  `col_int_key` int(11) GENERATED ALWAYS AS ((`col_int_gckey` + `col_int`)) VIRTUAL NOT NULL,
  `col_date` date NOT NULL,
  `col_date_gckey` date GENERATED ALWAYS AS ((`col_date` + interval 30 day)) VIRTUAL NOT NULL,
  `col_date_key` date GENERATED ALWAYS AS ((`col_date_gckey` + interval 30 day)) VIRTUAL NOT NULL,
  `col_datetime` datetime NOT NULL,
  `col_time` time NOT NULL,
  `col_datetime_gckey` datetime GENERATED ALWAYS AS (addtime(`col_datetime`,`col_time`)) VIRTUAL NOT NULL,
  `col_time_gckey` time GENERATED ALWAYS AS (addtime(`col_datetime`,`col_time`)) VIRTUAL NOT NULL,
  `col_datetime_key` datetime GENERATED ALWAYS AS (addtime(`col_datetime_gckey`,`col_time`)) VIRTUAL NOT NULL,
  `col_time_key` time GENERATED ALWAYS AS (addtime(`col_datetime`,`col_time_gckey`)) VIRTUAL NOT NULL,
  `col_varchar` varchar(15) NOT NULL,
  `col_varchar_gckey` varchar(15) GENERATED ALWAYS AS (concat(`col_varchar`,`col_varchar`)) VIRTUAL NOT NULL,
  `col_varchar_key` varchar(15) GENERATED ALWAYS AS (concat(`col_varchar_gckey`,_latin1'x')) VIRTUAL NOT NULL,
  PRIMARY KEY (`pk`),
  UNIQUE KEY `col_date_key` (`col_date_key`),
  UNIQUE KEY `col_date_key_2` (`col_date_key`,`col_time_key`,`col_datetime_key`),
  UNIQUE KEY `col_varchar_key` (`col_varchar_key`(3)),
  UNIQUE KEY `col_varchar_key_2` (`col_varchar_key`(5) DESC),
  UNIQUE KEY `col_int_key_3` (`col_int_key`,`col_varchar_key`(5)),
  UNIQUE KEY `col_int_key_4` (`col_int_key` DESC,`col_varchar_key`(5)),
  UNIQUE KEY `col_varchar_key_3` (`col_varchar_key`(2),`col_varchar`(3)),
  UNIQUE KEY `col_varchar_key_4` (`col_varchar_key`(2) DESC,`col_varchar`(3) DESC),
  UNIQUE KEY `col_int_key_10` (`col_int_key`,`col_varchar_key`(5),`col_date_key`,`col_time_key`,`col_datetime_key`),
  KEY `col_int_gckey` (`col_int_gckey`),
  KEY `col_int_gckey_2` (`col_int_gckey` DESC),
  KEY `col_date_gckey` (`col_date_gckey`),
  KEY `col_datetime_gckey` (`col_datetime_gckey`),
  KEY `col_time_gckey` (`col_time_gckey`),
  KEY `col_varchar_gckey` (`col_varchar_gckey`(5)),
  KEY `col_int_key` (`col_int_key`),
  KEY `col_int_key_2` (`col_int_key` DESC),
  KEY `col_time_key` (`col_time_key`),
  KEY `col_datetime_key` (`col_datetime_key`),
  KEY `col_int_key_5` (`col_int_key`,`col_int`),
  KEY `col_int_key_6` (`col_int_key` DESC,`col_int` DESC),
  KEY `col_int_key_7` (`col_int_key`,`col_date_key`),
  KEY `col_int_key_8` (`col_int_key`,`col_time_key`),
  KEY `col_int_key_9` (`col_int_key`,`col_datetime_key`)
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=latin1;
--#
-- source: t/window_functions_big.test:207
INSERT INTO `DD` (`pk`, `col_int`, `col_date`, `col_datetime`, `col_time`, `col_varchar`)
       VALUES (10,7,'0000-00-00','2000-02-09 06:46:23','03:56:10','i'),
              (11,5,'2008-12-11','2004-03-07 18:05:11','00:00:00','jrll'),
              (12,7,'2005-11-18','2001-01-18 08:29:29','20:17:57','rllqunt'),
              (13,9,'2009-02-08','2005-10-25 00:00:00','08:09:49','l'),
              (14,3,'2002-05-26','2009-09-01 10:19:05','09:40:42','lq'),
              (15,66,'2002-03-10','2002-09-06 04:43:02','08:28:55','quntp'),
              (16,3,'2003-07-07','2006-04-07 00:00:00','20:12:00','untppi'),
              (17,95,'2006-06-22','2004-05-08 00:00:00','18:50:24','ntppirz'),
              (18,7,'2004-01-21','2000-01-23 03:34:04','17:01:57','tppirzd'),
              (19,5,'2001-05-01','2005-12-26 20:42:01','15:11:27','pirzdp'),
              (20,8,'2008-12-15','1900-01-01 00:00:00','05:49:51','irzd'),
              (21,3,'2000-08-28','2003-02-28 16:30:52','14:58:44','zdphpdu'),
              (22,96,'2008-06-08','2005-09-15 03:55:22','02:20:01','dp'),
              (23,9,'2002-04-02','2001-01-08 10:44:10','19:03:57','p'),
              (24,3,'2005-03-04','2001-03-23 00:00:00','00:27:13','h'),
              (25,8,'2001-01-21','2004-03-02 00:00:00','13:39:32','pduhwq'),
              (26,8,'2006-10-05','1900-01-01 00:00:00','08:06:08','uhwqh'),
              (27,4,'2001-12-26','2006-10-24 05:59:20','16:15:34','hwqh'),
              (28,7,'1900-01-01','2005-06-14 00:00:00','12:04:50','wqhnsm'),
              (29,6,'2007-12-02','2001-08-25 03:00:31','00:00:00','qh'),
              (30,4,'2009-02-06','2001-06-14 19:13:14','06:00:42','nsmu'),
              (31,9,'2007-01-15','2006-12-18 07:54:16','11:18:35','smujjj'),
              (32,5,'2004-11-07','2000-09-18 04:53:37','16:20:06','muj'),
              (33,1,'2003-12-07','2002-08-18 04:47:11','01:41:35','jj'),
              (34,1,'2008-09-07','2000-10-14 16:58:18','17:42:13','jbld'),
              (35,5,'2005-03-08','2008-11-22 16:40:01','00:59:59','bldnki'),
              (36,181,'2006-11-18','1900-01-01 00:00:00','00:00:00','nkiws'),
              (37,5,'2007-01-26','2008-01-21 00:00:00','02:16:04','kiwsr'),
              (38,1,'2003-08-24','1900-01-01 00:00:00','00:00:00','iwsrsx'),
              (39,162,'2001-12-01','2008-05-17 00:00:00','14:34:36','srsxnd'),
              (40,8,'2003-07-02','2000-06-07 00:00:00','23:02:05','r'),
              (41,2,'2007-03-01','2009-01-03 12:22:04','00:00:00','sxndo'),
              (42,7,'2009-08-04','2009-10-05 04:15:15','00:00:00','xndolp'),
              (43,119,'2000-05-03','2002-02-17 23:12:12','23:23:35','olpujd'),
              (44,3,'2001-05-18','2008-03-27 11:51:54','11:26:20','lp'),
              (45,119,'2004-02-22','1900-01-01 00:00:00','00:00:00','pu'),
              (46,8,'2002-07-15','2008-08-24 21:36:28','12:51:37','dnozrhh'),
              (47,2,'2008-04-22','2005-01-12 08:50:22','20:55:45','no'),
              (48,4,'2006-06-01','2000-04-20 00:00:00','13:02:05','ozrhhcx'),
              (49,8,'2009-09-12','2000-02-16 03:57:05','17:04:35','zrhhcxs'),
              (50,6,'2009-01-06','1900-01-01 00:00:00','05:15:45','rhhcxsx'),
              (51,6,'2008-07-13','2002-04-27 14:13:27','00:00:00','hhcxsxw'),
              (52,8,'2002-03-15','2008-01-17 20:30:57','07:09:22','hcxsxw'),
              (53,6,'2007-10-14','2006-10-11 22:48:02','06:11:59','cxs'),
              (54,1,'2008-07-23','2005-09-11 07:19:40','03:05:06','x'),
              (55,1,'2007-05-22','2002-11-24 16:25:27','10:10:42','s'),
              (56,6,'2008-01-08','2005-06-09 01:11:17','06:03:27','w'),
              (57,9,'2006-10-18','1900-01-01 00:00:00','00:00:00','uju'),
              (58,7,'2000-07-22','1900-01-01 00:00:00','00:00:00','ju'),
              (59,6,'2004-07-21','2009-10-25 16:05:29','11:04:39','ul'),
              (60,2,'2001-10-03','2002-06-13 11:41:55','10:20:49','lpjd'),
              (61,8,'2002-08-17','1900-01-01 00:00:00','00:00:00','jdz'),
              (62,0,'2009-11-10','2000-05-04 05:15:19','00:00:00','zvkpaij'),
              (63,6,'2005-06-26','2002-08-19 00:00:00','09:21:09','vkpaij'),
              (64,6,'2000-06-04','2002-03-22 04:37:00','00:00:00','kp'),
              (65,9,'2005-10-02','2009-01-10 09:03:59','04:56:37','paiju'),
              (66,0,'2009-11-13','1900-01-01 00:00:00','00:00:00','aij'),
              (67,0,'2006-11-26','2001-09-21 00:00:00','08:16:28','ijurspr'),
              (68,6,'2007-09-24','2003-08-27 05:11:09','19:55:11','j'),
              (69,0,'2009-01-24','1900-01-01 00:00:00','11:25:58','urspr'),
              (70,5,'2001-06-22','2005-07-07 00:00:00','14:38:03','rsprn'),
              (71,4,'2006-07-18','2000-07-16 06:17:20','15:32:00','sprnw'),
              (72,5,'2009-05-12','2007-07-26 00:00:00','09:25:59','rnwgrp');
--#
-- source: t/window_functions_big.test:272
CREATE TABLE `E` (
  `pk` int(11) NOT NULL AUTO_INCREMENT,
  `col_int` int(11) NOT NULL,
  `col_int_gckey` int(11) GENERATED ALWAYS AS ((`col_int` + `col_int`)) VIRTUAL NOT NULL,
  `col_int_key` int(11) GENERATED ALWAYS AS ((`col_int_gckey` + `col_int`)) VIRTUAL NOT NULL,
  `col_date` date NOT NULL,
  `col_date_gckey` date GENERATED ALWAYS AS ((`col_date` + interval 30 day)) VIRTUAL NOT NULL,
  `col_date_key` date GENERATED ALWAYS AS ((`col_date_gckey` + interval 30 day)) VIRTUAL NOT NULL,
  `col_datetime` datetime NOT NULL,
  `col_time` time NOT NULL,
  `col_datetime_gckey` datetime GENERATED ALWAYS AS (addtime(`col_datetime`,`col_time`)) VIRTUAL NOT NULL,
  `col_time_gckey` time GENERATED ALWAYS AS (addtime(`col_datetime`,`col_time`)) VIRTUAL NOT NULL,
  `col_datetime_key` datetime GENERATED ALWAYS AS (addtime(`col_datetime_gckey`,`col_time`)) VIRTUAL NOT NULL,
  `col_time_key` time GENERATED ALWAYS AS (addtime(`col_datetime`,`col_time_gckey`)) VIRTUAL NOT NULL,
  `col_varchar` varchar(15) NOT NULL,
  `col_varchar_gckey` varchar(15) GENERATED ALWAYS AS (concat(`col_varchar`,`col_varchar`)) VIRTUAL NOT NULL,
  `col_varchar_key` varchar(15) GENERATED ALWAYS AS (concat(`col_varchar_gckey`,_latin1'x')) VIRTUAL NOT NULL,
  PRIMARY KEY (`pk`),
  UNIQUE KEY `col_date_key` (`col_date_key`),
  UNIQUE KEY `col_date_key_2` (`col_date_key`,`col_time_key`,`col_datetime_key`),
  UNIQUE KEY `col_varchar_key` (`col_varchar_key`(3)),
  UNIQUE KEY `col_varchar_key_2` (`col_varchar_key`(5) DESC),
  UNIQUE KEY `col_int_key_3` (`col_int_key`,`col_varchar_key`(5)),
  UNIQUE KEY `col_int_key_4` (`col_int_key` DESC,`col_varchar_key`(5)),
  UNIQUE KEY `col_varchar_key_3` (`col_varchar_key`(2),`col_varchar`(3)),
  UNIQUE KEY `col_varchar_key_4` (`col_varchar_key`(2) DESC,`col_varchar`(3) DESC),
  UNIQUE KEY `col_int_key_10` (`col_int_key`,`col_varchar_key`(5),`col_date_key`,`col_time_key`,`col_datetime_key`),
  KEY `col_int_gckey` (`col_int_gckey`),
  KEY `col_int_gckey_2` (`col_int_gckey` DESC),
  KEY `col_date_gckey` (`col_date_gckey`),
  KEY `col_datetime_gckey` (`col_datetime_gckey`),
  KEY `col_time_gckey` (`col_time_gckey`),
  KEY `col_varchar_gckey` (`col_varchar_gckey`(5)),
  KEY `col_int_key` (`col_int_key`),
  KEY `col_int_key_2` (`col_int_key` DESC),
  KEY `col_time_key` (`col_time_key`),
  KEY `col_datetime_key` (`col_datetime_key`),
  KEY `col_int_key_5` (`col_int_key`,`col_int`),
  KEY `col_int_key_6` (`col_int_key` DESC,`col_int` DESC),
  KEY `col_int_key_7` (`col_int_key`,`col_date_key`),
  KEY `col_int_key_8` (`col_int_key`,`col_time_key`),
  KEY `col_int_key_9` (`col_int_key`,`col_datetime_key`)
) ENGINE=InnoDB AUTO_INCREMENT=80 DEFAULT CHARSET=latin1;
--#
-- source: t/window_functions_big.test:316
INSERT INTO `E` (`pk`, `col_int`, `col_date`, `col_datetime`, `col_time`, `col_varchar`)
   VALUES (1, 202, '0000-00-00', '2008-11-25 09:14:26', '07:23:12', 'en'),
          (2, 4, '2005-07-10', '2005-03-15 22:48:25', '23:28:02', 'nchyhu'),
          (3, 7, '2005-06-09', '2006-11-22 00:00:00', '10:51:23', 'chy'),
          (4, 2, '2007-12-08', '2007-11-01 09:02:50', '01:12:13', 'hyhu'),
          (5, 7, '2007-12-22', '2001-04-08 00:00:00', '06:34:46', 'yhuoo'),
          (6, 1, '1900-01-01', '2001-11-27 19:47:15', '10:16:53', 'huoo'),
          (7, 7, '2002-10-07', '2009-09-15 04:42:26', '07:07:58', 'uoowit'),
          (8, 7, '2005-01-09', '2001-08-12 02:07:43', '06:15:07', 'oo'),
          (9, 3, '2007-10-12', '2009-05-09 17:06:27', '00:00:00', 'ow'),
          (10, 3, '2004-01-22', '1900-01-01 00:00:00', '06:41:21', 'wityzg'),
          (11, 5, '2007-10-11', '2000-03-03 23:40:04', '22:28:00', 'ityzg'),
          (12, 8, '2001-08-19', '2005-10-18 17:41:54', '04:47:49', 'tyz'),
          (13, 9, '2001-02-12', '2000-03-23 23:22:54', '03:24:01', 'gktbkjr'),
          (14, 0, '2000-07-14', '2007-01-25 11:00:51', '14:37:06', 'ktbkjrk'),
          (15, 4, '2007-11-14', '2003-12-21 10:46:23', '05:53:49', 'tbkjrkm'),
          (16, 9, '2004-01-25', '2003-09-02 01:45:27', '00:00:00', 'k'),
          (17, 2, '2003-12-15', '2009-05-28 08:03:38', '23:41:09', 'j'),
          (18, 4, '2002-01-25', '2003-10-23 18:22:15', '09:26:45', 'kmqm'),
          (19, 0, '2009-09-08', '2001-12-28 00:00:00', '17:04:03', 'mq'),
          (20, 7, '2008-03-15', '2005-05-06 19:42:18', '02:15:17', 'mkn'),
          (21, 0, '2005-11-10', '2003-03-05 00:00:00', '00:00:00', 'knbtoe'),
          (22, 1, '2008-11-12', '2001-12-26 16:47:05', '19:09:36', 'n'),
          (23, 2, '2007-11-22', '2003-02-09 00:00:00', '07:55:11', 'btoer'),
          (24, 4, '2002-04-25', '2008-10-13 00:00:00', '11:24:50', 'toe'),
          (25, 4, '2004-02-14', '2001-07-16 16:05:48', '08:46:01', 'oervq'),
          (26, 4, '2004-04-21', '2004-04-23 14:00:22', '20:16:19', 'rvqlzs'),
          (27, 3, '2003-03-26', '2002-11-10 08:15:17', '13:03:14', 'vqlzs'),
          (28, 0, '2007-06-18', '2006-06-24 03:59:58', '06:11:33', 'qlzsva'),
          (29, 5, '2006-12-09', '2008-04-08 18:06:18', '09:40:31', 'lzsvasu'),
          (30, 8, '2001-10-01', '2000-10-12 16:32:35', '03:34:01', 'zsvasu'),
          (31, 6, '2001-01-07', '2005-09-11 10:09:54', '00:00:00', 'svas'),
          (32, 0, '2007-11-02', '2009-09-10 01:44:18', '12:23:27', 'v'),
          (33, 9, '2005-07-23', '2002-10-20 21:55:02', '05:12:10', 'surqdhu'),
          (34, 4, '2003-09-13', '2009-11-03 09:54:42', '20:54:06', 'urqdh'),
          (35, 165, '2001-05-14', '2002-10-19 00:00:00', '00:00:00', 'rqd'),
          (36, 2, '2006-07-04', '2008-10-26 00:00:00', '00:59:06', 'qdhu'),
          (37, 6, '2001-08-15', '2002-08-14 14:52:08', '07:22:34', 'dhu'),
          (38, 5, '2000-04-27', '2007-06-10 00:00:00', '11:27:19', 'hucjx'),
          (39, 9, '2007-10-13', '2002-07-07 04:10:43', '10:03:09', 'uc'),
          (40, 214, '2004-02-06', '2007-08-15 13:56:29', '23:00:35', 'cjxd'),
          (41, 194, '2008-12-27', '1900-01-01 00:00:00', '11:59:05', 'jx'),
          (42, 1, '2002-08-16', '2000-08-11 11:34:38', '21:39:43', 'xdo'),
          (43, 220, '2001-06-17', '1900-01-01 00:00:00', '00:00:00', 'oyg'),
          (44, 9, '2002-10-16', '2008-12-07 23:41:33', '00:00:00', 'gx'),
          (45, 248, '2008-04-06', '1900-01-01 00:00:00', '12:32:24', 'x'),
          (46, 0, '2000-07-08', '2001-12-27 19:38:22', '00:00:00', 'vgqmw'),
          (47, 0, '2005-03-16', '1900-01-01 00:00:00', '06:22:01', 'qmwcid'),
          (48, 4, '2002-06-19', '2007-03-08 02:43:50', '07:00:21', 'mwc'),
          (49, 3, '2005-11-25', '2001-11-14 17:21:32', '17:59:20', 'wcidtu'),
          (50, 7, '2007-07-08', '1900-01-01 00:00:00', '01:58:05', 'cidtum'),
          (51, 7, '2000-06-20', '2004-07-20 11:05:12', '22:24:24', 'dtumxwc'),
          (52, 5, '2006-03-28', '2008-08-15 08:28:18', '04:22:26', 'tumxwc'),
          (53, 1, '2004-03-05', '1900-01-01 00:00:00', '00:00:00', 'umxwcf'),
          (54, 0, '2009-05-10', '2004-01-28 15:16:19', '11:46:32', 'mxwcft'),
          (55, 67, '2004-04-18', '2001-06-23 00:00:00', '20:12:09', 'xwcfted'),
          (56, 204, '2008-01-10', '2009-02-12 07:59:52', '13:58:17', 'wc'),
          (57, 9, '2000-07-12', '2004-12-10 07:32:31', '04:04:48', 'ftedx'),
          (58, 5, '2001-06-16', '2006-09-06 12:15:44', '10:14:16', 't'),
          (59, 6, '2000-02-20', '2003-09-13 14:23:06', '21:22:20', 'dx'),
          (60, 6, '2001-02-07', '2004-01-18 00:00:00', '10:15:21', 'xqyciak'),
          (61, 1, '2008-12-24', '2004-04-02 07:16:01', '16:30:10', 'qy'),
          (62, 1, '2009-12-14', '2000-01-04 14:51:24', '03:57:54', 'y'),
          (63, 5, '2008-03-07', '2001-06-24 00:00:00', '06:41:05', 'ciak'),
          (64, 4, '2005-01-19', '2001-06-02 03:41:12', '00:00:00', 'iakh'),
          (65, 4, '2003-02-10', '1900-01-01 00:00:00', '08:51:25', 'ak'),
          (66, 9, '2005-12-25', '2007-07-13 14:26:05', '14:32:55', 'hxptz'),
          (67, 4, '2003-10-13', '2008-03-20 21:14:50', '00:21:31', 'xptzfp'),
          (68, 3, '2001-08-03', '1900-01-01 00:00:00', '00:00:00', 'ptzfpjw'),
          (69, 0, '2006-04-01', '1900-01-01 00:00:00', '11:26:05', 'tzfpjwr'),
          (70, 2, '2003-12-27', '2002-05-09 18:39:28', '05:28:11', 'wrgeo'),
          (71, 100, '2001-10-25', '2006-01-13 00:00:00', '04:35:51', 'r'),
          (72, 37, '2006-09-12', '2003-12-04 05:20:00', '06:10:43', 'geo'),
          (73, 5, '2003-06-04', '2003-07-21 11:43:03', '17:26:47', 'eozxnby'),
          (74, 6, '2009-11-13', '2006-12-24 00:00:00', '22:34:54', 'oz'),
          (75, 1, '2006-08-13', '2005-08-25 00:00:00', '21:27:38', 'zxnbyc'),
          (76, 7, '2007-07-09', '2003-10-16 01:16:30', '03:14:14', 'xnbycjz'),
          (77, 6, '2000-01-07', '2001-06-22 00:00:00', '00:00:00', 'nby'),
          (78, 5, '2004-12-21', '2004-09-01 18:53:04', '16:06:30', 'bycj'),
          (79, 0, '2003-10-14', '2000-04-13 05:21:03', '19:04:51', 'ycjzxie');
--#
-- source: t/window_functions_big.test:398
SELECT outr1.col_varchar AS f1, outr2.col_varchar AS f2
    FROM `C` AS outr1 LEFT JOIN `E` AS outr2
    ON (outr1.col_int_key = outr2.col_int_key)
    WHERE outr1.col_varchar_key !=
         (SELECT LEAD(innr1.pk, 5) OVER () AS y
          FROM `DD` AS innr2 LEFT OUTER JOIN `DD` AS innr1
          ON (innr2.col_date <> innr1.col_date_key)
          WHERE innr1.col_int < 5 XOR outr2.col_date IS NULL
          LIMIT 1);
--#
-- source: t/window_functions_big.test:408
DROP TABLE `C`, `E`, `DD`;
--#
-- source: t/window_functions_bugs.test:9
CREATE TABLE H (
col_varchar_10_utf8 varchar(10)  CHARACTER SET utf8mb3,
col_varchar_255_latin1_key varchar(255)  CHARACTER SET latin1,
col_varchar_10_latin1_key varchar(10)  CHARACTER SET latin1,
col_varchar_10_latin1 varchar(10)  CHARACTER SET latin1,
col_varchar_10_utf8_key varchar(10)  CHARACTER SET utf8mb3,
col_varchar_255_utf8_key varchar(255)  CHARACTER SET utf8mb3,
col_int int,
col_int_key int,
col_varchar_255_utf8 varchar(255)  CHARACTER SET utf8mb3,
pk integer auto_increment,
col_varchar_255_latin1 varchar(255)  CHARACTER SET latin1,
 
key (col_varchar_255_latin1_key ),
key (col_varchar_10_latin1_key ),
key (col_varchar_10_utf8_key ),
key (col_varchar_255_utf8_key ),
key (col_int_key ),
primary key (pk)) ENGINE=innodb;
--#
-- source: t/window_functions_bugs.test:29
INSERT IGNORE INTO H VALUES
('about', 'z', 'they', 'm', 'x', 'could',
3, 155189248,
'xyrkcxviqrwelsktxpoecytteiloxyzksesbdqhrcrfdzuxboyppuzjvssddkrsgvagetbssudtdsxcmpqpemiqbztutrkxougxqcpwlacgbyktskefotymojkkjnbkvkmqjgzrvmfpzwkixtxioqbzfvomgkicobwpsjeyfcaxwqxegkkiunassfsitgtnbbqukaeoubigzikncxyodlihgflmcbkqxdcvjpiqmnoorrutfxankapsmbdiicuytbwekanfyklnbjliaaebckybutdqwptyalaxaeuihzhclgqsmahtzogdxwslioxailzxafyztqpcakqukruoggiuemclpylcufjtmzxbutyghfkezxvfwojgolicczdqpqtwnugrwwcxumxofffljfhpkpddctnalygeuaugnnwxylfjdpzwvybdgtfyagjeqniouizgdzbhwahrylqwmnqzcjrhoivxidqmuikodwulsugcmwtxsadjdztkpdwbdxtvckayxskunxtompmmcbgiyedwfbjafnpcbvmxnrzvubwpnxfuzndvkxkfhjnzdvvkowuizfymqqexdtppmiznrhwfsngzbcvrynormfrjlflywpsmcsifmjuvwislbtaivizpbisvasqpyscnanwlttnqpzpdbiphzuujfksinzkcbbarimkigwdxjhscyrlmiqglyrdrwvhyoltdmpqlyzgknqzmfptjcmzeyokthfkdktzcsohicugzwgevhnsublfvasvftxhgk', NULL, 't');
--#
-- source: t/window_functions_bugs.test:34
CREATE TABLE DD (
col_varchar_255_latin1_key varchar(255)  CHARACTER SET latin1,
col_varchar_255_utf8_key varchar(255)  CHARACTER SET utf8mb3,
col_varchar_255_latin1 varchar(255)  CHARACTER SET latin1,
col_varchar_10_latin1_key varchar(10)  CHARACTER SET latin1,
col_int_key int,
col_varchar_255_utf8 varchar(255)  CHARACTER SET utf8mb3,
pk integer auto_increment,
col_varchar_10_utf8 varchar(10)  CHARACTER SET utf8mb3,
col_int int,
col_varchar_10_latin1 varchar(10)  CHARACTER SET latin1,
col_varchar_10_utf8_key varchar(10)  CHARACTER SET utf8mb3,
 
key (col_varchar_255_latin1_key ),
key (col_varchar_255_utf8_key ),
key (col_varchar_10_latin1_key ),
key (col_int_key ),
primary key (pk),
key (col_varchar_10_utf8_key )) ENGINE=innodb;
--#
-- source: t/window_functions_bugs.test:54
INSERT IGNORE INTO DD VALUES  ('q',
'brmucbzjaeueffwxeyonrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillurhwggkspxpaoxldymllvikfrwhblzugcnlgmozwbhvpytvyogbythupkkfgjqpqjgprksqcndkbsrzgiuvqgkqtqvucjdnyfqhigpgfeclnxyrkcxviqrwelsktxpoecytteiloxyzksesbdqhrcrfdzuxboyppuzjvssddkrsgvagetbssudtdsxcmpqpemiqbztutrkxougxqcpwlacgbyktskefotymojkkjnbkvkmqjgzrvmfpzwkixtxioqbzfvomgkicobwpsjeyfcaxwqxegkkiunassfsitgtnbbqukaeoubigzikncxyodlihgflmcbkqxdcvjpiqmnoorrutfxankapsmbdiicuytbwekanfyklnbjliaaebckybutdqwptyalaxaeuihzhclgqsmahtzogdxwslioxailzxafyztqpcakqukruoggiuemclpylcufjtmzxbutyghfkezxvfwojgolicczdqpqtwnugrwwcxumxofffljfhpkpddctnalygeuaugnnwxylfjdpzwvybdgtfyagjeqniouizgdzbhwahrylqwmnqzcjrhoivxidqmuikodwulsugcmwtxsadjdztkpdwbdxtvckayxskunxtompmmcbgiyedwfbjafnpcbvmxnrzvubwpnxfuzndvkxkf', 'now',
'you\'re', 1811152896, 'or', NULL, 'this', 6, 'then', 'e') ,  ('did', 'j',
'they',
'rmucbzjaeueffwxeyonrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillurhwggkspxpaoxldymllvikfrwhblzugcnlgmozwbhvpytvyogbythupkkfgjqpqjgprksqcndkbsrzgiuvqgkqtqvucjdnyfqhigpgfeclnxyrkcxviqrwelsktxpoecytteiloxyzksesbdqhrcrfdzuxboyppuzjvssddkrsgvagetbssudtdsxcmpqpemiqbztutrkxougxqcpwlacgbyktskefotymojkkjnbkvkmqjgzrvmfpzwkixtxioqbzfvomgkicobwpsjeyfcaxwqxegkkiunassfsitgtnbbqukaeoubigzikncxyodlihgflmcbkqxdcvjpiqmnoorrutfxankapsmbdiicuytbwekanfyklnbjliaaebckybutdqwptyalaxaeuihzhclgqsmahtzogdxwslioxailzxafyztqpcakqukruoggiuemclpylcufjtmzxbutyghfkezxvfwojgolicczdqpqtwnugrwwcxumxofffljfhpkpddctnalygeuaugnnwxylfjdpzwvybdgtfyagjeqniouizgdzbhwahrylqwmnqzcjrhoivxidqmuikodwulsugcmwtxsadjdztkpdwbdxtvckayxskunxtompmmcbgiyedwfbjafnpcbvmxnrzvubwpnxfuzndvkxkfhjnzdvvkowu',
2087649280,
'mucbzjaeueffwxeyonrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbm',
NULL, 'would', -64421888, 'I\'m', 'do') ,  ('l',
'ucbzjaeueffwxeyonrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillur', 'yes', 'it', 8,
'cbzjaeueffwxeyonrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgke', NULL,'bzjaeueffwxeyonrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillurhwggkspxpaoxldymllvikfrwhblzugcnlgmozwbhvpytvyogbythupkkfgjqpqjgprksqcndkbsrzgiuvqgkqtqvucjdnyfqhigpgfeclnxyrkcxviqrwelsktxpoecytteiloxyzksesbdqhrcrfdzuxboyppuzjvssddkrsgvagetbssudtdsxcmpqpemiqbztutrkxougxqcpwlacgbyktskefotymojkkjnbkvkmqjgzrvmfpzwkixtxioqbzfvomgkicobwpsjeyfcaxwqxegkkiunassfsitgtnbbqukaeoubigzikncxyodlihgflmcbkqxdcvjpiqmnoorrutfxankapsmbdiicuytbwekanfyklnbjliaaebckybutdqwptyalaxaeuihzhclgqsmahtzogdxwslioxailzxafyztqpcakqukruoggiuemclpylc', 5,
'zjaeueffwxeyonrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillurhwggkspxpaoxldymllvikfrwhblzugcnlgmozwbhvpytvyogbythupkkfgjqpqjgprksqcndkbsrzgiuvqgkqtqvucjdnyfqhigpgfeclnxyrkcxviqrwelsktxpoecytteiloxyzksesbdqhrcrfdzuxboyppuzjvssddkrsgvagetbssudtdsxcmpqpemiqbztutrkxougxqcpwlacgbyktskefotymojkkjnbkvkmqjgzrvmfpzwkixtxioqbzfvomgkicobwpsjeyfcaxwqxegkkiunassfsitgtnbbquk', 'i') ,
('d', 'l', 'u',
'jaeueffwxeyonrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillurhwggkspxpaoxldymllvikfrwhblzugcnlgmozwbhvpytvyogbythupkkfgjqpqjgprksqcndkbsrzgiuvqgkqtqvucjdnyfqhigpgfeclnxyrkcxviqrwelsktxpoecytteiloxyzksesbdqhrcrfdzuxboyppuzjvssddkrsgvagetbssudtdsxcmpqpemiqbztutrkxougxqcpwlacgbyktskefotymojkkjnbkvkmqjgzrvmfpzwkixtxioqbzfvomgkicobwpsjeyfcaxwqxegkkiunassfsitgtnbbqukaeoubigzikncxyodlihgflmcbkqxdcvjpiqmnoorrutfxankapsmbdiicuytbwekanfyklnbjliaaebckybutdqwptyalaxaeuihzhclgqsmahtzogdxwslioxailzxafyztqpcakqukruoggiuemclpylcufjtmzxbutyghfke', -772603904, 'yes', NULL, 'l', 1, 'p',
'aeueffwxeyonrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillurhwggkspxpaoxldymllvikfrwhblzugcnlgmozwbhvpytvyogbythupkkfgjqpqjgprksqcndkbsrzgiuvqgkqtqvucjdnyfqhigpgfeclnxyrkcxviqrwelsktxpoecytteiloxyzksesbdqhrcrfdzuxboyppuzjvssddkrsgvagetbssudtdsxcmpqpemiqbztutrkxougxqcpwlacgbyktskefotymojkkjnbkvkmqjgzrvmfpzwkixtxioqbzfvomgkicobwpsjeyfcaxwqxegkkiunassfsitgtnbbqukaeoubigzikncxyodlihgflmcbkqxdcvjpiqmnoorrutfxankapsmbdiicuytbwekanfyklnbjliaaebckybutdqwptyalaxaeuihzhclgqsmahtzogdxwslioxailzxafyztqpcakqukruoggiuemclpylcufjtmzxbutyghfkezxvfwojgolicczdqpqtwnugrwwcxumxofffljfhpkpddctnalygeuaugnnwxylfjdpzwvybdgtfyagjeqniouizgdzbhwahrylqwmnqzcjrhoivxidqmuikodwulsugcmwtxsadjdztkpdwbdxtvckayxskunxtompmmcbgiyedwfbjafnpcbvmxnrzvubwpnxfuz') ,  ('well',
'eueffwxeyonrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkje
bunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillurhwgg
kspxpaoxldymllvikfrwhblzugcnlgmozwbhvpytvyogbythupkkfgjqpqjgprksqcndkbsrzgiuvqgkqtqvucjdnyfqhigpgfeclnxyrkcxviqrwelsktxpoecytteiloxyzksesbdqhrcrfdzuxboyppuz
jvssddkrsgvagetbssudtdsxcmpqpemiqbztutrkxougxqcpwlacgbyktskefotymojkkjnbkvkmqjgzrvmfpzwkixtxioqbzfvomgkicobwpsjeyfcaxwqxegkkiunassfsitgtnbbqukaeoubigzikncxy
odli', 'of', 'on', 0,
'ueffwxeyonrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjeb
unithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillurhwggk
spxpaoxldymllvikfrwhblzugcnlgmoz', NULL,'effwxeyonrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillurhwggkspxpaoxldymllvikfrwhblzugcnlgmozwbhvpytvyogbythupkkfgjqpqjgprksqcndkb',
-479461376,
'ffwxeyonrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillurhwggkspxpaoxldymllvikfrwhblzugcnlgmozwbhvpytvyogbythupkkfgjqpqjgprksqcndkbsrzgiuvqgkqtqvucjdnyfqhigpgfeclnxyrkcxviqrwelsktxpoecytteiloxyzksesbdqhrcrfdzuxboyppuzjvssddkrsgvagetbssudtdsxcmpqpemiqbztutrkxougxqcpwlacgbyktskefotymojkkjnbkvkmqjgzrvmfpzwkixtxioqbzfvomgkicobwpsjeyfcaxwqxegkkiunassfsitgtnbbqukaeoubigzikncxyodlihgflmcbkqxdcvjpiqmnoorrutfxankapsmbdiicuytbwekanfyklnbjliaaebckybutdqwptyalaxaeuihzhclgqsmahtzogdxwslioxailzxafyztqpcakqukruoggiuemcl','fwxeyonrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillurhwggkspxpaoxldymllvikfrwhblzugcnlgmozwbhvpytvyogbythupkkfgjqpqjgprksqcndkbsrzgiuvqgkqtqvucjdnyfqhigpgfeclnxyrkcxviqrwelsktxpoecytteiloxyzksesbdqhrcrfdzuxboyppuzjvssddkrsgvagetbssudtdsxcmpqpemiqbztutrkxougxqcpwlacgbyktskefotymojkkjnbkvkmqjgzrvmfpzwkixtxioqbzfvomgkicobwpsjeyfcaxwqxegkkiunassfsitgtnbbqukaeoubigzikncxyodlihgflmcbkqxdcvjpiqmnoorrutfxankapsmbdiicuytbwekanfyklnbjliaaebckybutdqwptyalaxaeuihzhclgqsmahtzogdxwslioxailzxafyztqpcakqukruoggiuemclpylcufjtmzxbutyghfkezxvfwojgolicczdqpqtwnugrwwcxumxofff') ,
('wxeyonrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillurhwggkspxpaoxldymllvikfrwhblzugcnlgmozwbhvpytvyogbythupkkfgjqpqjgprksqcndkbsrzgiuvqgkqtqvucjdnyfqhigpgfeclnxyrkcxviqrwelsktxpoecytteiloxyzksesbdqhrcrfdzuxboyppuzjvssddkrsgvagetbssudtdsxcmpqpemiqbztutrkxougxqcpwlacgbyktskefotymojkkjnbkvkmqjgzrvmfpzwkixtxioqbzfvomgkicobwpsjeyfcaxwqxegkkiunassfsitgtnbbqukaeoubigzikncxyodlihgflmcb', 'we', 'w', 'me', 0,
'xeyonrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmr', NULL, 'with', 6, 'for', 'b') ,  ('say', 'l', 't', 'b', 9,
'eyonrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillurhwggkspxpaoxldymllvikfrwhblzugcnlgmozwbhvpytvyogbythupkkfgjqpqjgprksqcndkbsrzgiuvqgkqtqvucjdnyfqhigpgfeclnxyrkcxviqrwelsktxpoecytteiloxyzksesbdqhrcrfdzuxboyppuzjvssddkrsgvagetbssudtdsxcmpqpemiqbztutrkxougxqcpwlacgbyktskefotymojkkjnbkvkmqjgzrvmfpzwkixtxioqbzfvomgkicobwpsjeyfcaxwqxegkkiunassfsitgtnbbqukaeoubigzikncxyodlihgflm', NULL, 'she', 8, 'come',
'yonrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillurhwggkspxpaoxldymllvikfrwhblzugcnlgmozwbhvpytvyogbythupkkfgjqpqjgprksqcndkbsrzgiuvqgkqtqvucjdnyfqhigpgfeclnxyrkcxviqrwelsktxpoecytteiloxyzksesbdqhrcrfdzuxboyppuzjvssddkrsgvagetbssudtdsxcmpqpemiqbztutrkxougxqcpwlacgbyktskefotymojkkjnbkvkmqjgzrvmf')
,  ('or', 'c', 'q', 'from', 559546368, 'as', NULL, 'q', -988545024, 'do',
'onrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillurhwggkspxpaoxldymllvikfrwhblzugcnlgmozwbhvpytvyogbythupkkfgjqpqjgprksqcndkbsrzgiuvqgkqtqvucjdnyfqhigpgfeclnxyrkcxviqrwelsktxpoecytteiloxyzksesbdqhrcrfdzuxboyppuzjvssddkrsgvagetbssudtdsxcmpqpemiqbztutrkxougxqcpwlacgbyktskefotymojkkjnb') ,
('nrgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillurhwggkspxpaoxldymllvikfrwhblzugcnlgmozwbhvpytvyogbythupkkfgjqpqjgprksqcndkbsrzgiuvqgkqtqvucjdnyfqhigpgfeclnxyrkcxviqrwelsktxpoecytteiloxyzksesbdqhrcrfdzuxboyppuzjvssddkrsgvagetbssudtdsxcmpqpemiqbztutrkxougxqcpwlacgbyktskefotymojkkjnbkvkmqjgzrvmfpzwkixtxioqbzfvomgkicobwpsjeyfcaxwqxegkkiunassfsitgtnbbqukaeoubigzikncxyodlihgflmcbkqxdcvjpiqmnoorrutfxankapsmbdiicuytbwekanfyklnbjliaaebckybutdqwptyalaxaeuihzhclgqsmahtzogdxwslioxailzxafyztqpcakqukruoggiuemclpylcufjtmzxbutyghfkezxvfwojgolicczdqpqtwnugrwwcxumxofffljfhpkpddctnalygeuaugnnwxylfjdpzwvybdgtfyagjeqniouizgdzbhwahrylqwmnqzcjrhoivxi', 'one', 'n',
'rgouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillurhwggkspxpaoxldymllvikfrwhblzugcnlgmozwbhvpytvyogbythupkkfgjqpqjgprksqcndkbsrzgiuvqgkqtqvucjdnyfqhigpgfeclnxyrkcxviqrwelsktxpoecytteiloxyzksesbdqhrcrfdzuxboyppuzjvssddkrsgvagetbssudtdsxcmpqpemiqbztutrkxougxqcpwlacgbyktskefotymojkkjnbkvkmqjgzrvmfpzwkixtxioqbzfvomgkicobwpsjeyfcaxwqxegkkiunassfsitgtnbbqukaeoubigzikncxyodlihgflmcbkqxdcvjpiqmnoorrutfxankapsmbdiicuytbwekanfyklnbjliaaebckybutdqwptyalaxaeuihzhclgqsmahtzogdxwslioxailzxafyztqpcakqukruoggiuemclpylcufjtmzxbutyghfkezxvfwojgolicczdq', -681639936,'gouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillurhwggkspxpaoxldymllvikfrwhblzugcnlgmozwbhvpytvyogbythupkkfgjqpqjgprksqcndkbsrzgiuvqgkqtqvucjdnyfqhigpgfeclnxyrkcxviqrwelsktxpoecytteiloxyzksesbdqhrcrfdzuxboyppuzjvssddkrsgvagetbssudtdsxcmpqpemiqbztutrkxougxqcpwlacgbyktskefotymojkkjnbkvkmqjgzrvmfpzwkixtxioqbzfvomgkicobwpsjeyfcaxwqxegkkiunassfsitgtnbbqukaeoubigzikncxyodlihgflmcbkqxdcvjpiqmnoorrutfxankapsmbdiicuytbwekanfyklnbjliaaebckybutdqwptyalaxaeuihzhclgqsmahtzogdxwslioxailzxafyztqpcakqukruoggiuemclpylcufjtmzxbutyghfkezxvfwojgolicczdqpqtwnugrwwcxumxofffljfhpkpddctnalygeuaugnnwxylfjdpzwvybdgtfyagjeqniouizgdzbhwahrylqwmnqzcjrhoivxidqmuikodwulsugcmwtxsadjdztkpdwbdxtvckayxskunxtompmmcbgiyedwfbjafnpcbvmxnrzvubwpnxfuzndvkxkf', NULL, 'n', 5, 'p','ouqbsvekyzrfizdybnlisnzpgplythqeyugzvhzjmxhmzqnbmldcuskteeyxqeesumyuohkhmoxtlpsumxsuahxrnybqsdvkiiiiatzeihtiwqjgxrspppoytvmuufhhkcgbnpemioxkjebunithymftmsroaqsxdrxhcozhqdagsxfxndeimavrxfdocfgafdxzxqoehcikppndcieybkyxmumqsbcwcmmrweiprthlrnphvebnfgjfhrkrxxorzzbedateyoomxdzgkevuyyvmusoduugukillurhwggkspxpaoxldymllvikfrwhblzugcnlgmozwbhvpytvyogbythupkkfgjqpqjgprksqcndkbsrzgiuvqgkqtqvucjdnyfqhigpgfeclnxyrkcxviqrwelsktxpoecytteiloxyzksesbdqhrcrfdzuxboyppuzjvssddkrsgvagetbssudtdsxcmpqpemiqbztutrkxougxqcpwlacgbyktskefotymojkkjnbkvkmqjgzrvmfpzwkixtxioqbzfvomgkicobwpsjeyfcaxwqxegkkiun');
--#
-- source: t/window_functions_bugs.test:87
SELECT
alias1 . col_int AS field1 ,
CUME_DIST() OVER (   ORDER BY alias1 . pk) AS field2 ,
alias1 . col_int_key AS field3 ,
PERCENT_RANK() OVER ( ORDER BY  alias2 .col_varchar_255_utf8_key,
alias1 . col_varchar_10_latin1_key,  alias1. col_varchar_255_utf8 )
AS field4 ,
alias1 . col_int_key AS field5 ,
PERCENT_RANK() OVER (
PARTITION BY  alias2 .col_varchar_10_utf8,  alias1 .col_int_key,
alias2 .col_varchar_255_utf8
ORDER BY alias1. col_varchar_10_latin1
ROWS CURRENT ROW  ) AS field6 ,
alias1 . col_int AS field7 ,
RANK() OVER ( ORDER BY  alias1 . col_int ) AS field8 ,
alias2 . pk AS field9 ,
NTILE ( 1 ) OVER (
PARTITION BY
alias1 .col_varchar_255_latin1,alias2 . col_varchar_255_latin1,
alias1. col_varchar_255_utf8_key,  alias1. col_varchar_10_latin1,
alias2 . col_int_key
ORDER BY alias1 . col_int,  alias1 . col_int_key)
AS field10 ,
alias1 . col_int AS field11 ,
NTILE ( 5 ) OVER ( ORDER BY  alias1. col_int ) AS field12
FROM DD AS alias1 LEFT  JOIN H AS alias2
ON alias1 . pk =  alias2 . col_int
WHERE alias1 . pk > 3
GROUP BY
field1, alias1.pk, field3,alias2.col_varchar_255_utf8_key,
alias1.col_varchar_10_latin1_key,alias1.col_varchar_255_utf8, field5,
alias2.col_varchar_10_utf8,alias1.col_int_key,
alias2.col_varchar_255_utf8,alias1.col_varchar_10_latin1, field7,
alias1.col_int, field9,alias1.col_varchar_255_latin1,
alias2.col_varchar_255_latin1,alias1.col_varchar_255_utf8_key,
alias1.col_varchar_10_latin1,alias2.col_int_key, alias1.col_int,
alias1.col_int_key, field11,alias1.col_int
HAVING field3 >= 7
ORDER BY field10  , field6  , field4;
--#
-- source: t/window_functions_bugs.test:127
DROP TABLE DD,H;
--#
-- source: t/window_functions_bugs.test:132
CREATE TABLE t (a INT NOT NULL, b BLOB NOT NULL) ENGINE=INNODB;
--#
-- source: t/window_functions_bugs.test:134
INSERT INTO t VALUES (1, ''), (1, '');
--#
-- source: t/window_functions_bugs.test:135
SELECT a, PERCENT_RANK() OVER w1 FROM t GROUP BY b,1 WITH ROLLUP WINDOW w1 AS();
--#
-- source: t/window_functions_bugs.test:137
SELECT a, PERCENT_RANK() OVER w1 FROM v GROUP BY b,1 WITH ROLLUP WINDOW w1 AS();
--#
-- source: t/window_functions_bugs.test:145
CREATE TABLE t1 (doc JSON);
--#
-- source: t/window_functions_bugs.test:146
INSERT INTO t1 VALUES
 ('{"txt": "abcd"}'), ('{"txt": "bcde"}'),
 ('{"txt": "cdef"}'), ('{"txt": "defg"}');
--#
-- source: t/window_functions_bugs.test:149
SELECT doc->'$.txt', LAG(doc->'$.txt') OVER (ORDER BY doc->'$.txt') FROM t1;
--#
-- source: t/window_functions_bugs.test:157
SELECT FIRST_VALUE(-2605.952148) OVER
         (PARTITION BY a ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING)
  FROM t WINDOW w1 AS (PARTITION BY a);
--#
-- source: t/window_functions_bugs.test:160
SELECT LAST_VALUE(-2605.952148) OVER
         (PARTITION BY a ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING)
  FROM t WINDOW w1 AS (PARTITION BY a);
--#
-- source: t/window_functions_bugs.test:168
SELECT NTH_VALUE(-2605.952148, 1) OVER
         (PARTITION BY a ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING)
  FROM t WINDOW w1 AS (PARTITION BY a);
--#
-- source: t/window_functions_bugs.test:171
SELECT LEAD(-2605.952148, 1) OVER
         (PARTITION BY a ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING)
  FROM t WINDOW w1 AS (PARTITION BY a);
--#
-- source: t/window_functions_bugs.test:174
SELECT MAX(-2605.952148) OVER
         (PARTITION BY a ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING)
  FROM t WINDOW w1 AS (PARTITION BY a);
--#
-- source: t/window_functions_bugs.test:184
SELECT ((PERIOD_DIFF('7766-05-30','2955-06-11'))DIV(LAST_VALUE(';')OVER()));
--#
-- source: t/window_functions_bugs.test:186
SELECT ((BIT_OR(COT('f?e')))DIV(LAG(' ',133,0xbb054701d650)OVER()));
--#
-- source: t/window_functions_bugs.test:188
SELECT ((EXP(2778419536874221989))DIV(LAST_VALUE('{ }')OVER()));
--#
-- source: t/window_functions_bugs.test:190
SELECT ((PERIOD_ADD(-6001,16973))DIV(LAST_VALUE('')OVER()));
--#
-- source: t/window_functions_bugs.test:192
SELECT((LAST_VALUE(PERIOD_ADD(32733,1518714932))OVER())DIV(NULL));
--#
-- source: t/window_functions_bugs.test:194
SELECT ((EXP(0x6108))DIV(LAG(NULL,21,' 4F')OVER()));
--#
-- source: t/window_functions_bugs.test:196
SELECT ((FIRST_VALUE(EXP(0x41a129))OVER())DIV(-969));
--#
-- source: t/window_functions_bugs.test:213
CREATE TABLE t1 ( i INTEGER);
--#
-- source: t/window_functions_bugs.test:214
INSERT INTO t1 VALUES (392),(392),(1027),(1027),(1027),(1034),(1039);
--#
-- source: t/window_functions_bugs.test:216
SELECT i, LAST_VALUE(i) OVER w FROM t1
WINDOW w AS (ORDER BY i RANGE BETWEEN 7 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions_bugs.test:228
INSERT INTO t values (1),(2),(3),(6),(0);
--#
-- source: t/window_functions_bugs.test:234
SELECT 1 FROM t WINDOW w AS(PARTITION BY NULL,NULL ORDER BY NULL ASC);
--#
-- source: t/window_functions_bugs.test:242
SELECT 1 FROM t WINDOW w AS(PARTITION BY 1+2,3+4,5+6 ORDER BY 1+2,3+4);
--#
-- source: t/window_functions_bugs.test:250
SELECT RANK() OVER w1 FROM t WINDOW w1 AS (ORDER BY a), w2 AS (w1);
--#
-- source: t/window_functions_bugs.test:260
SELECT RANK() OVER w2 FROM t WINDOW w1 AS (ORDER BY a), w2 AS (w1);
--#
-- source: t/window_functions_bugs.test:268
SELECT RANK() OVER w2 FROM t WINDOW w1 AS (ORDER BY a), w2 AS (w1), w3 AS (w1);
--#
-- source: t/window_functions_bugs.test:276
SELECT RANK() OVER w3 FROM t WINDOW w1 AS (w2), w3 AS (w2), w2 AS ();
--#
-- source: t/window_functions_bugs.test:284
SELECT RANK() OVER w1 FROM t WINDOW w2 AS (w1), w1 AS (ORDER BY a);
--#
-- source: t/window_functions_bugs.test:292
SELECT RANK() OVER w1 FROM t WINDOW w1 AS (ROWS UNBOUNDED PRECEDING);
--#
-- source: t/window_functions_bugs.test:306
CREATE TABLE t(c LONGTEXT NOT NULL);
--#
-- source: t/window_functions_bugs.test:307
INSERT INTO t VALUES ('1'), ('1'), ('1'), ('1');
--#
-- source: t/window_functions_bugs.test:308
SELECT FIRST_VALUE(c) OVER w fv, LAST_VALUE(c) OVER w lv
       FROM t WINDOW w AS (ORDER BY c
                           ROWS BETWEEN 3 FOLLOWING AND 5 FOLLOWING);
--#
-- source: t/window_functions_bugs.test:318
CREATE TABLE t(a BIT(52) NOT NULL, KEY(a));
--#
-- source: t/window_functions_bugs.test:319
INSERT INTO t VALUES (1), (1), (1);
--#
-- source: t/window_functions_bugs.test:320
SELECT EXISTS
    (SELECT a, LAST_VALUE(INET_ATON(1)) OVER() FROM t WHERE BIT_OR(1));
--#
-- source: t/window_functions_bugs.test:328
CREATE TABLE t (
f1 LONGTEXT GENERATED ALWAYS AS (_utf8mb4'1') VIRTUAL NOT NULL
);
--#
-- source: t/window_functions_bugs.test:332
SELECT LEAD(f1,1,1) OVER (ORDER BY f1) FROM t GROUP BY f1 WITH ROLLUP;
--#
-- source: t/window_functions_bugs.test:333
SELECT LAG(f1,1,1) OVER (ORDER BY f1) FROM t GROUP BY f1 WITH ROLLUP;
--#
-- source: t/window_functions_bugs.test:334
SELECT LAG((f1+3/2-1+5),1,1) OVER (ORDER BY f1) FROM t GROUP BY f1 WITH ROLLUP;
--#
-- source: t/window_functions_bugs.test:335
SELECT COALESCE(LAG(f1,1,1) OVER (ORDER BY f1)) FROM t GROUP BY f1 WITH ROLLUP;
--#
-- source: t/window_functions_bugs.test:342
CREATE TABLE t1(b INT);
--#
-- source: t/window_functions_bugs.test:345
SELECT VARIANCE(b) over w `var`,
       AVG(b) OVER w `avg`,
       SUM(b) OVER w `sum`,
       b,
       COUNT(b) OVER w count FROM t1
       WINDOW w as (ORDER BY b ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/window_functions_bugs.test:354
SELECT VARIANCE(b) over w `var`,
       AVG(b) OVER w `avg`,
       SUM(b) OVER w `sum`,
       b,
       count(b) OVER w count FROM t1
       WINDOW w as (ORDER BY b ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/window_functions_bugs.test:361
SELECT VARIANCE(b) over w `var`,
       AVG(b) OVER w `avg`,
       SUM(b) OVER w `sum`,
       b,
       count(b) OVER w count,
       LAST_VALUE(b) OVER w lastval FROM t1
       WINDOW w as (ORDER BY b ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/window_functions_bugs.test:374
SELECT VARIANCE(b) over w `var`,
       FIRST_VALUE(b) over w fv,
       AVG(b) OVER w `avg`,
       SUM(b) OVER w `sum`,
       b,
       count(b) OVER w count FROM t1
       WINDOW w as (ORDER BY b ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions_bugs.test:401
CREATE TABLE t (a BIGINT,b INT);
--#
-- source: t/window_functions_bugs.test:402
INSERT INTO t VALUES (9223372036854775807,1);
--#
-- source: t/window_functions_bugs.test:405
SELECT b, CUME_DIST() OVER (
  PARTITION BY b ORDER BY a RANGE BETWEEN CURRENT ROW AND 1 FOLLOWING
) FROM t;
--#
-- source: t/window_functions_bugs.test:415
CREATE TABLE t(f1 INTEGER);
--#
-- source: t/window_functions_bugs.test:416
INSERT INTO t VALUES(0),(1),(2),(3);
--#
-- source: t/window_functions_bugs.test:417
SELECT * FROM (SELECT IF(1, WEEKDAY('1'), ROW_NUMBER() OVER (PARTITION BY f1))
               FROM t) AS a;
--#
-- source: t/window_functions_bugs.test:425
CREATE TABLE t(a SMALLINT);
--#
-- source: t/window_functions_bugs.test:426
INSERT INTO t(a) VALUES (-32768), (-1), (32767), (32767), (1);
--#
-- source: t/window_functions_bugs.test:450
SELECT bit_count(sum(cos(-66365726))over());
--#
-- source: t/window_functions_bugs.test:451
SELECT bit_count(avg(cos(-66365726))over());
--#
-- source: t/window_functions_bugs.test:457
CREATE TABLE t(a DATETIME(6) NOT NULL)ENGINE=INNODB;
--#
-- source: t/window_functions_bugs.test:458
INSERT INTO t(a) VALUES('2008-01-01 00:22:33');
--#
-- source: t/window_functions_bugs.test:459
SELECT( SELECT a FROM  ( SELECT 1 FROM t ) e ORDER BY (@f:=a) )
    FROM t GROUP BY a;
--#
-- source: t/window_functions_bugs.test:469
INSERT INTO t VALUES (1),(2),(3),(4);
--#
-- source: t/window_functions_bugs.test:471
SELECT NTILE(74) OVER(ORDER BY a ROWS BETWEEN CURRENT ROW AND
                      9223372036854775807 FOLLOWING) FROM t;
--#
-- source: t/window_functions_bugs.test:474
SELECT SUM(a) OVER(ORDER BY a ROWS BETWEEN 9223372036854775807 FOLLOWING AND
                   9223372036854775807 FOLLOWING) as `sum` FROM t;
--#
-- source: t/window_functions_bugs.test:477
SELECT SUM(a) OVER(ORDER BY a ROWS BETWEEN 9223372036854775806 FOLLOWING AND
                   9223372036854775807 FOLLOWING) as `sum` FROM t;
--#
-- source: t/window_functions_bugs.test:480
SELECT SUM(a) OVER(ORDER BY a ROWS BETWEEN 9223372036854775805 FOLLOWING AND
                   9223372036854775807 FOLLOWING) as `sum` FROM t;
--#
-- source: t/window_functions_bugs.test:483
SELECT SUM(a) OVER(ORDER BY a ROWS BETWEEN 9223372036854775807 FOLLOWING AND
                   9223372036854775805 FOLLOWING) as `sum` FROM t;
--#
-- source: t/window_functions_bugs.test:486
SELECT SUM(a) OVER(ORDER BY a ROWS BETWEEN 9223372036854775807 PRECEDING AND
                   9223372036854775805 PRECEDING) as `sum` FROM t;
--#
-- source: t/window_functions_bugs.test:497
WITH der AS (SELECT CASE WHEN i IN ('0') THEN i END AS a FROM t1),
     der1 AS (SELECT ROW_NUMBER() OVER (ORDER BY a), a FROM der)
  SELECT * FROM der1;
--#
-- source: t/window_functions_bugs.test:501
WITH der AS (SELECT CASE WHEN i IN ('0') THEN i END AS a FROM t1),
     der1 AS (SELECT ROW_NUMBER() OVER (ORDER BY a) FROM der)
  SELECT * FROM der1;
--#
-- source: t/window_functions_bugs.test:505
WITH der AS (SELECT i AS a FROM t1),
     der1 AS (SELECT ROW_NUMBER() OVER (ORDER BY a) FROM der)
  SELECT * FROM der1;
--#
-- source: t/window_functions_bugs.test:510
SELECT i AS b, ROW_NUMBER() OVER (ORDER BY b) FROM t1;
--#
-- source: t/window_functions_bugs.test:512
SELECT i+1 AS b, ROW_NUMBER() OVER (ORDER BY b) FROM t1;
--#
-- source: t/window_functions_bugs.test:514
SELECT 3 AS i, ROW_NUMBER() OVER (ORDER BY i) FROM t1;
--#
-- source: t/window_functions_bugs.test:523
CREATE TABLE t ( a INT, b DATETIME(3));
--#
-- source: t/window_functions_bugs.test:525
INSERT t VALUES(1986,'9344-11-05 13:39:24.686');
--#
-- source: t/window_functions_bugs.test:526
INSERT t VALUES(1995,'7213-04-25 08:35:10.618');
--#
-- source: t/window_functions_bugs.test:527
INSERT t VALUES(1971,'9352-01-31 07:55:58.233');
--#
-- source: t/window_functions_bugs.test:528
SELECT SUM(a) OVER w FROM t
WINDOW w AS(ORDER BY a,b RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions_bugs.test:539
CREATE TABLE t(
  a TEXT CHARACTER SET CP1251
  GENERATED ALWAYS AS (LPAD(1,10621933,10)) VIRTUAL,
  b BLOB
  GENERATED ALWAYS AS (LPAD(1,10622,10)) VIRTUAL
  ) ENGINE=INNODB;
--#
-- source: t/window_functions_bugs.test:580
WITH tab(t, company, quote) AS (
  SELECT 1 AS t,   'G' AS company, 40 AS quote
  UNION SELECT 2 , 'G',    60
  UNION SELECT 3 , 'S',    60
  UNION SELECT 4,  'S',    20
)
SELECT DISTINCT
    company,
    quote - LAG(quote) OVER (PARTITION BY company ORDER BY t)
  FROM tab;
--#
-- source: t/window_functions_bugs.test:593
INSERT INTO t VALUES (0), (0), (0), (0), (1), (0), (0), (0);
--#
-- source: t/window_functions_bugs.test:594
SELECT DISTINCT i, 1 + SUM(i) OVER (ORDER BY i ROWS UNBOUNDED PRECEDING) FROM t;
--#
-- source: t/window_functions_bugs.test:595
SELECT DISTINCT 1 + SUM(i) OVER (ORDER BY i ROWS UNBOUNDED PRECEDING) FROM t;
--#
-- source: t/window_functions_bugs.test:604
INSERT INTO t VALUES (1,1), (2,1), (3,2), (4,2), (5,3), (6,3);
--#
-- source: t/window_functions_bugs.test:605
INSERT INTO t VALUES (1,1), (4,2), (NULL, 2), (NULL, NULL), (2, NULL);
--#
-- source: t/window_functions_bugs.test:606
SELECT a,b, FIRST_VALUE(b) OVER w AS first, LAST_VALUE (a) OVER w AS last
    FROM t WINDOW w AS (ORDER BY a  desc RANGE 3 PRECEDING);
--#
-- source: t/window_functions_bugs.test:614
WITH RECURSIVE cte AS (
       SELECT 1 num
       UNION ALL
       SELECT num+1 FROM cte WHERE num < 5
       )
       SELECT num, COUNT(*) OVER (frame) cnt_named,
                   COUNT(*) OVER (ORDER BY num DESC) cnt_direct
       FROM cte
       WINDOW frame AS (ORDER BY num DESC);
--#
-- source: t/window_functions_bugs.test:628
SELECT JSON_ARRAY(FIRST_VALUE(CAST('' AS JSON)) OVER (), '');
--#
-- source: t/window_functions_bugs.test:630
SELECT JSON_ARRAY(NTH_VALUE(CAST('' AS JSON), 1) OVER (), '');
--#
-- source: t/window_functions_bugs.test:632
SELECT JSON_ARRAY(LEAD(CAST('true' AS JSON), 2, CAST('' AS JSON)) OVER (), '');
--#
-- source: t/window_functions_bugs.test:634
SELECT JSON_ARRAY(JSON_ARRAYAGG(CAST('' AS JSON)) OVER (), '');
--#
-- source: t/window_functions_bugs.test:640
CREATE TABLE t1 (a TIMESTAMP NOT NULL);
--#
-- source: t/window_functions_bugs.test:642
SELECT a + INTERVAL(LAST_VALUE(1) OVER ()) SECOND FROM (SELECT a FROM t1) q;
--#
-- source: t/window_functions_bugs.test:649
CREATE TABLE t1 (
  f1 INTEGER,
  t1_partkey INTEGER
);
--#
-- source: t/window_functions_bugs.test:654
CREATE TABLE t2 (
  t2_partkey INTEGER PRIMARY KEY
);
--#
-- source: t/window_functions_bugs.test:658
INSERT INTO t1 VALUES (34, 1), (10, 1), (4, 1), (6, 1),
                      (9, 2), (64, 2), (31,2);
--#
-- source: t/window_functions_bugs.test:660
INSERT INTO t2 VALUES (1), (2), (3), (4), (5), (6), (7);
--#
-- source: t/window_functions_bugs.test:665
SELECT 0.2 * AVG(f1) OVER w AS avg, f1
 FROM t1 JOIN t2 ON t1_partkey = t2_partkey
 WINDOW w AS (PARTITION BY t1_partkey);
--#
-- source: t/window_functions_bugs.test:676
CREATE TABLE t(f1 SET('a','b'), f2 INTEGER);
--#
-- source: t/window_functions_bugs.test:677
INSERT INTO t VALUES ('b',1), ('a',2), ('a,b',3), ('b',0), ('a',1);
--#
-- source: t/window_functions_bugs.test:678
SELECT FIRST_VALUE(f2) OVER(ORDER BY f1 RANGE CURRENT ROW) FROM t;
--#
-- source: t/window_functions_bugs.test:689
SELECT a, SUM(a) OVER () AS s
FROM t1
GROUP BY a
ORDER BY a, s;
--#
-- source: t/window_functions_bugs.test:705
SELECT ROW_NUMBER() OVER (ORDER BY a), COUNT(*) AS m
FROM t1
GROUP BY a, b
ORDER BY a, b, m;
--#
-- source: t/window_functions_bugs.test:729
SELECT a
  FROM t1 AS outer_t1
  WHERE (a,a) IN (
    SELECT MAX(a) OVER (), a FROM t1
  );
--#
-- source: t/window_functions_bugs.test:741
CREATE TABLE t1 ( a INTEGER, b INTEGER, c INTEGER, d INTEGER, e INTEGER, f INTEGER, g INTEGER, h INTEGER, i INTEGER, j INTEGER, k INTEGER );
--#
-- source: t/window_functions_bugs.test:743
SELECT
  CUME_DIST() OVER (ORDER BY t1.a)
FROM
  t1
  NATURAL JOIN t1 AS t2
  NATURAL JOIN t1 AS t3
  NATURAL JOIN t1 AS t4
GROUP BY t1.a
WITH ROLLUP;
--#
-- source: t/window_functions_bugs.test:763
SELECT SUM(pk) OVER (ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING) FROM t1 GROUP BY pk WITH ROLLUP;
--#
-- source: t/window_functions_bugs.test:771
CREATE TABLE t1 ( a LONGTEXT, b INTEGER );
--#
-- source: t/window_functions_bugs.test:772
INSERT INTO t1 VALUES ('1', 0);
--#
-- source: t/window_functions_bugs.test:774
SELECT
  a,
  SUM(1) OVER (ORDER BY b),
  SUM(1) OVER (ORDER BY b DESC)
FROM t1;
--#
-- source: t/window_functions_bugs.test:786
CREATE TABLE t1 (a INTEGER, b VARCHAR(255));
--#
-- source: t/window_functions_bugs.test:787
INSERT INTO t1 VALUES (1,'x');
--#
-- source: t/window_functions_bugs.test:788
INSERT INTO t1 VALUES (-3,'y');
--#
-- source: t/window_functions_bugs.test:794
SELECT MIN(a) AS field1 FROM t1 WHERE b IN ( SELECT a FROM t2 ) ORDER BY LEAD(a, 5, 7) OVER (ORDER BY b);
--#
-- source: t/window_functions_bugs.test:795
SELECT MIN(a), LEAD(a, 5, 7) OVER (ORDER BY b) AS field1 FROM t1 WHERE b IN ( SELECT a FROM t2 ) ORDER BY b;
--#
-- source: t/window_functions_bugs.test:806
SELECT DISTINCT
  0 AS field1,
  RANK() OVER (ORDER BY a) AS field2,
  LAST_VALUE(a) OVER (ORDER BY a + 1) AS field3
FROM t1
GROUP BY a, field1 WITH ROLLUP
ORDER BY field1, field2, field3;
--#
-- source: t/window_functions_bugs.test:822
SELECT LAST_VALUE(0) OVER (ORDER BY (@f:='x')) FROM t1;
--#
-- source: t/window_functions_bugs.test:830
CREATE TABLE t(a INT, b DOUBLE);
--#
-- source: t/window_functions_bugs.test:831
INSERT INTO t VALUES(1, 2.1);
--#
-- source: t/window_functions_bugs.test:832
INSERT INTO t VALUES(2, 1.4);
--#
-- source: t/window_functions_bugs.test:833
INSERT INTO t VALUES(1, 2.56);
--#
-- source: t/window_functions_bugs.test:834
INSERT INTO t VALUES(2, 2.23);
--#
-- source: t/window_functions_bugs.test:836
SELECT a, SUM(b)+1 AS cnt,
       ROW_NUMBER() OVER (ORDER BY SUM(b) DESC) AS rn
FROM t GROUP BY a ORDER BY rn;
--#
-- source: t/window_functions_bugs.test:840
SELECT a, ROUND(SUM(b), 2) AS cnt,
       ROW_NUMBER() OVER (ORDER BY SUM(b) DESC) AS rn
FROM t GROUP BY a ORDER BY rn DESC;
--#
-- source: t/window_functions_bugs.test:850
CREATE TABLE v0 (v1 INTEGER);
--#
-- source: t/window_functions_bugs.test:851
INSERT INTO v0 VALUES (1);
--#
-- source: t/window_functions_bugs.test:854
SELECT v1, (SELECT v1 FROM (SELECT AVG(0) OVER (), v1) AS v2) FROM v0;
--#
-- source: t/window_functions_bugs.test:866
CREATE TABLE t(
  col1 INT, col2 INT,
  col3 INT, col4 INT, col5 INT,
  col6 INT, col7 INT, col8 INT, col9 INT, col10 INT,
  col11 INT, col12 INT, col13 INT, col14 INT, col15 INT,
  col16 INT, col17 INT, col18 INT, col19 INT, col20 INT,
  col21 INT, col22 INT, col23 INT, col24 INT, col25 INT,
  col26 INT, col27 INT, col28 INT, col29 INT, col30 INT,
  col31 INT, col32 INT, col33 INT, col34 INT, col35 INT,
  col36 INT, col37 INT, col38 INT, col39 INT, col40 INT,
  col41 INT, col42 INT, col43 INT, col44 INT, col45 INT,
  col46 INT, col47 INT, col48 INT, col49 INT, col50 INT,
  col51 INT, col52 INT, col53 INT, col54 INT, col55 INT,
  col56 INT, col57 INT, col58 INT, col59 INT, col60 INT,
  col61 INT, col62 INT, col63 INT, col64 INT, col65 INT,
  col66 INT, col67 INT, col68 INT, col69 INT, col70 INT);
--#
-- source: t/window_functions_bugs.test:898
SELECT
  FIRST_VALUE(col1) OVER (ORDER BY col1) AS wf1,
  FIRST_VALUE(col1) OVER (ORDER BY col2) AS wf2,
  FIRST_VALUE(col1) OVER (ORDER BY col3) AS wf3,
  FIRST_VALUE(col1) OVER (ORDER BY col4) AS wf4,
  FIRST_VALUE(col1) OVER (ORDER BY col5) AS wf5,
  FIRST_VALUE(col1) OVER (ORDER BY col6) AS wf6,
  FIRST_VALUE(col1) OVER (ORDER BY col7) AS wf7,
  FIRST_VALUE(col1) OVER (ORDER BY col8) AS wf8,
  FIRST_VALUE(col1) OVER (ORDER BY col9) AS wf9,
  FIRST_VALUE(col1) OVER (ORDER BY col10) AS wf10,
  FIRST_VALUE(col1) OVER (ORDER BY col11) AS wf11,
  FIRST_VALUE(col1) OVER (ORDER BY col12) AS wf12,
  FIRST_VALUE(col1) OVER (ORDER BY col13) AS wf13,
  FIRST_VALUE(col1) OVER (ORDER BY col14) AS wf14,
  FIRST_VALUE(col1) OVER (ORDER BY col15) AS wf15,
  FIRST_VALUE(col1) OVER (ORDER BY col16) AS wf16,
  FIRST_VALUE(col1) OVER (ORDER BY col17) AS wf17,
  FIRST_VALUE(col1) OVER (ORDER BY col18) AS wf18,
  FIRST_VALUE(col1) OVER (ORDER BY col19) AS wf19,
  FIRST_VALUE(col1) OVER (ORDER BY col20) AS wf20,
  FIRST_VALUE(col1) OVER (ORDER BY col21) AS wf21,
  FIRST_VALUE(col1) OVER (ORDER BY col22) AS wf22,
  FIRST_VALUE(col1) OVER (ORDER BY col23) AS wf23,
  FIRST_VALUE(col1) OVER (ORDER BY col24) AS wf24,
  FIRST_VALUE(col1) OVER (ORDER BY col25) AS wf25,
  FIRST_VALUE(col1) OVER (ORDER BY col26) AS wf26,
  FIRST_VALUE(col1) OVER (ORDER BY col27) AS wf27,
  FIRST_VALUE(col1) OVER (ORDER BY col28) AS wf28,
  FIRST_VALUE(col1) OVER (ORDER BY col29) AS wf29,
  FIRST_VALUE(col1) OVER (ORDER BY col30) AS wf30,
  FIRST_VALUE(col1) OVER (ORDER BY col31) AS wf31,
  FIRST_VALUE(col1) OVER (ORDER BY col32) AS wf32,
  FIRST_VALUE(col1) OVER (ORDER BY col33) AS wf33,
  FIRST_VALUE(col1) OVER (ORDER BY col34) AS wf34,
  FIRST_VALUE(col1) OVER (ORDER BY col35) AS wf35,
  FIRST_VALUE(col1) OVER (ORDER BY col36) AS wf36,
  FIRST_VALUE(col1) OVER (ORDER BY col37) AS wf37,
  FIRST_VALUE(col1) OVER (ORDER BY col38) AS wf38,
  FIRST_VALUE(col1) OVER (ORDER BY col39) AS wf39,
  FIRST_VALUE(col1) OVER (ORDER BY col40) AS wf40,
  FIRST_VALUE(col1) OVER (ORDER BY col41) AS wf41,
  FIRST_VALUE(col1) OVER (ORDER BY col42) AS wf42,
  FIRST_VALUE(col1) OVER (ORDER BY col43) AS wf43,
  FIRST_VALUE(col1) OVER (ORDER BY col44) AS wf44,
  FIRST_VALUE(col1) OVER (ORDER BY col45) AS wf45,
  FIRST_VALUE(col1) OVER (ORDER BY col46) AS wf46,
  FIRST_VALUE(col1) OVER (ORDER BY col47) AS wf47,
  FIRST_VALUE(col1) OVER (ORDER BY col48) AS wf48,
  FIRST_VALUE(col1) OVER (ORDER BY col49) AS wf49,
  FIRST_VALUE(col1) OVER (ORDER BY col50) AS wf50,
  FIRST_VALUE(col1) OVER (ORDER BY col51) AS wf51,
  FIRST_VALUE(col1) OVER (ORDER BY col52) AS wf52,
  FIRST_VALUE(col1) OVER (ORDER BY col53) AS wf53,
  FIRST_VALUE(col1) OVER (ORDER BY col54) AS wf54,
  FIRST_VALUE(col1) OVER (ORDER BY col55) AS wf55,
  FIRST_VALUE(col1) OVER (ORDER BY col56) AS wf56,
  FIRST_VALUE(col1) OVER (ORDER BY col57) AS wf57,
  FIRST_VALUE(col1) OVER (ORDER BY col58) AS wf58,
  FIRST_VALUE(col1) OVER (ORDER BY col59) AS wf59,
  FIRST_VALUE(col1) OVER (ORDER BY col60) AS wf60,
  FIRST_VALUE(col1) OVER (ORDER BY col61) AS wf61,
  FIRST_VALUE(col1) OVER (ORDER BY col62) AS wf62,
  FIRST_VALUE(col1) OVER (ORDER BY col63) AS wf63,
  FIRST_VALUE(col1) OVER (ORDER BY col64) AS wf64,
  FIRST_VALUE(col1) OVER (ORDER BY col65) AS wf65,
  FIRST_VALUE(col1) OVER (ORDER BY col66) AS wf66,
  FIRST_VALUE(col1) OVER (ORDER BY col67) AS wf67,
  FIRST_VALUE(col1) OVER (ORDER BY col68) AS wf68,
  FIRST_VALUE(col1) OVER (ORDER BY col69) AS wf69,
  FIRST_VALUE(col1) OVER (ORDER BY col70) AS wf70
FROM t;
--#
-- source: t/window_functions_bugs.test:971
SELECT DISTINCT
  FIRST_VALUE(col1) OVER (ORDER BY col1) AS wf1,
  FIRST_VALUE(col1) OVER (ORDER BY col2) AS wf2,
  FIRST_VALUE(col1) OVER (ORDER BY col3) AS wf3,
  FIRST_VALUE(col1) OVER (ORDER BY col4) AS wf4,
  FIRST_VALUE(col1) OVER (ORDER BY col5) AS wf5,
  FIRST_VALUE(col1) OVER (ORDER BY col6) AS wf6,
  FIRST_VALUE(col1) OVER (ORDER BY col7) AS wf7,
  FIRST_VALUE(col1) OVER (ORDER BY col8) AS wf8,
  FIRST_VALUE(col1) OVER (ORDER BY col9) AS wf9,
  FIRST_VALUE(col1) OVER (ORDER BY col10) AS wf10,
  FIRST_VALUE(col1) OVER (ORDER BY col11) AS wf11,
  FIRST_VALUE(col1) OVER (ORDER BY col12) AS wf12,
  FIRST_VALUE(col1) OVER (ORDER BY col13) AS wf13,
  FIRST_VALUE(col1) OVER (ORDER BY col14) AS wf14,
  FIRST_VALUE(col1) OVER (ORDER BY col15) AS wf15,
  FIRST_VALUE(col1) OVER (ORDER BY col16) AS wf16,
  FIRST_VALUE(col1) OVER (ORDER BY col17) AS wf17,
  FIRST_VALUE(col1) OVER (ORDER BY col18) AS wf18,
  FIRST_VALUE(col1) OVER (ORDER BY col19) AS wf19,
  FIRST_VALUE(col1) OVER (ORDER BY col20) AS wf20,
  FIRST_VALUE(col1) OVER (ORDER BY col21) AS wf21,
  FIRST_VALUE(col1) OVER (ORDER BY col22) AS wf22,
  FIRST_VALUE(col1) OVER (ORDER BY col23) AS wf23,
  FIRST_VALUE(col1) OVER (ORDER BY col24) AS wf24,
  FIRST_VALUE(col1) OVER (ORDER BY col25) AS wf25,
  FIRST_VALUE(col1) OVER (ORDER BY col26) AS wf26,
  FIRST_VALUE(col1) OVER (ORDER BY col27) AS wf27,
  FIRST_VALUE(col1) OVER (ORDER BY col28) AS wf28,
  FIRST_VALUE(col1) OVER (ORDER BY col29) AS wf29,
  FIRST_VALUE(col1) OVER (ORDER BY col30) AS wf30,
  FIRST_VALUE(col1) OVER (ORDER BY col31) AS wf31,
  FIRST_VALUE(col1) OVER (ORDER BY col32) AS wf32,
  FIRST_VALUE(col1) OVER (ORDER BY col33) AS wf33,
  FIRST_VALUE(col1) OVER (ORDER BY col34) AS wf34,
  FIRST_VALUE(col1) OVER (ORDER BY col35) AS wf35,
  FIRST_VALUE(col1) OVER (ORDER BY col36) AS wf36,
  FIRST_VALUE(col1) OVER (ORDER BY col37) AS wf37,
  FIRST_VALUE(col1) OVER (ORDER BY col38) AS wf38,
  FIRST_VALUE(col1) OVER (ORDER BY col39) AS wf39,
  FIRST_VALUE(col1) OVER (ORDER BY col40) AS wf40,
  FIRST_VALUE(col1) OVER (ORDER BY col41) AS wf41,
  FIRST_VALUE(col1) OVER (ORDER BY col42) AS wf42,
  FIRST_VALUE(col1) OVER (ORDER BY col43) AS wf43,
  FIRST_VALUE(col1) OVER (ORDER BY col44) AS wf44,
  FIRST_VALUE(col1) OVER (ORDER BY col45) AS wf45,
  FIRST_VALUE(col1) OVER (ORDER BY col46) AS wf46,
  FIRST_VALUE(col1) OVER (ORDER BY col47) AS wf47,
  FIRST_VALUE(col1) OVER (ORDER BY col48) AS wf48,
  FIRST_VALUE(col1) OVER (ORDER BY col49) AS wf49,
  FIRST_VALUE(col1) OVER (ORDER BY col50) AS wf50,
  FIRST_VALUE(col1) OVER (ORDER BY col51) AS wf51,
  FIRST_VALUE(col1) OVER (ORDER BY col52) AS wf52,
  FIRST_VALUE(col1) OVER (ORDER BY col53) AS wf53,
  FIRST_VALUE(col1) OVER (ORDER BY col54) AS wf54,
  FIRST_VALUE(col1) OVER (ORDER BY col55) AS wf55,
  FIRST_VALUE(col1) OVER (ORDER BY col56) AS wf56,
  FIRST_VALUE(col1) OVER (ORDER BY col57) AS wf57,
  FIRST_VALUE(col1) OVER (ORDER BY col58) AS wf58,
  FIRST_VALUE(col1) OVER (ORDER BY col59) AS wf59,
  FIRST_VALUE(col1) OVER (ORDER BY col60) AS wf60,
  FIRST_VALUE(col1) OVER (ORDER BY col61) AS wf61,
  FIRST_VALUE(col1) OVER (ORDER BY col62) AS wf62,
  FIRST_VALUE(col1) OVER (ORDER BY col63) AS wf63,
  FIRST_VALUE(col1) OVER (ORDER BY col64) AS wf64,
  FIRST_VALUE(col1) OVER (ORDER BY col65) AS wf65,
  FIRST_VALUE(col1) OVER (ORDER BY col66) AS wf66,
  FIRST_VALUE(col1) OVER (ORDER BY col67) AS wf67,
  FIRST_VALUE(col1) OVER (ORDER BY col68) AS wf68,
  FIRST_VALUE(col1) OVER (ORDER BY col69) AS wf69,
  FIRST_VALUE(col1) OVER (ORDER BY col70) AS wf70
FROM t;
--#
-- source: t/window_functions_bugs.test:1050
CREATE TABLE t1 (f1 INTEGER, f2 INTEGER, f3 INTEGER);
--#
-- source: t/window_functions_bugs.test:1052
INSERT INTO t1 VALUES (1,1,1),
                      (2,1,20),
                      (3,1,300),
                      (4,1,4000);
--#
-- source: t/window_functions_bugs.test:1057
SELECT f1,f2,f3,
       FIRST_VALUE(f3) OVER w  AS 'FIRST_VALUE',
       LAG(f3) OVER w          AS 'LAG',
       NTH_VALUE(f3, 4) OVER w AS 'NTH_VALUE'
FROM t1 WINDOW w AS (PARTITION BY f2 ORDER BY f3
                     ROWS BETWEEN 1 PRECEDING AND 2 FOLLOWING);
--#
-- source: t/window_functions_bugs.test:1072
INSERT INTO t1 VALUES (1,1),(1,2),(2,1),(2,2);
--#
-- source: t/window_functions_bugs.test:1074
SELECT f1, f2, DENSE_RANK() OVER (ORDER BY f1), RANK() OVER (ORDER BY f1)
FROM t1 GROUP BY f1,f2 WITH ROLLUP;
--#
-- source: t/window_functions_bugs.test:1076
SELECT f1, f2, DENSE_RANK() OVER (ORDER BY f1), RANK() OVER (ORDER BY f1)
FROM t1 GROUP BY f1,f2;
--#
-- source: t/window_functions_bugs.test:1086
CREATE TABLE t (n INTEGER, r FLOAT);
--#
-- source: t/window_functions_bugs.test:1088
INSERT INTO t VALUES (1, 1.0), (2, 2.0), (3, 3.0), (4, 4.0);
--#
-- source: t/window_functions_bugs.test:1094
SELECT n
     , SUM(n)   OVER w AS "sum(n)"
     , COUNT(*) OVER w AS "count(n)"
     , AVG(n)   OVER w AS "avg(n)"
     , SUM(n)   OVER w / COUNT(*) OVER w AS "sum(n)/count(n)",
     r
     , SUM(r)   OVER w AS "sum(r)"
     , COUNT(*) OVER w AS "count(r)"
     , AVG(r)   OVER w AS "avg(r)"
     , SUM(r)   OVER w / COUNT(*) OVER w AS "sum(r)/count(r)"
FROM t WINDOW w AS (ORDER BY n ROWS BETWEEN 1 FOLLOWING AND UNBOUNDED FOLLOWING)
ORDER BY n;
--#
-- source: t/window_functions_bugs.test:1130
INSERT INTO t1 VALUES ('02:00:00');
--#
-- source: t/window_functions_bugs.test:1133
SELECT a, PERCENT_RANK() OVER (ORDER BY a) FROM t1;
--#
-- source: t/window_functions_bugs.test:1143
INSERT INTO t1 VALUES (0,NULL);
--#
-- source: t/window_functions_bugs.test:1144
INSERT INTO t1 VALUES (NULL,1);
--#
-- source: t/window_functions_bugs.test:1147
SELECT 1 FROM t1
ORDER BY BIT_OR(a) OVER (ORDER BY b ROWS CURRENT ROW);
--#
-- source: t/window_functions_bugs.test:1150
SELECT SUM(a) OVER w
FROM t1
WINDOW w AS (ORDER BY b ROWS CURRENT ROW)
ORDER BY SUM(b) OVER w;
--#
-- source: t/window_functions_bugs.test:1155
SELECT a, b, SUM(a) OVER w, SUM(b) OVER w
FROM t1
WINDOW w AS (ORDER BY b ROWS CURRENT ROW)
ORDER BY SUM(b) OVER w;
--#
-- source: t/window_functions_bugs.test:1166
CREATE TABLE t1(pk INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                c1 VARCHAR(10) DEFAULT NULL,
                c2 VARCHAR(10) DEFAULT NULL,
                c3 INT, KEY(c1));
--#
-- source: t/window_functions_bugs.test:1170
INSERT INTO t1(c1, c2, c3) VALUES('am', 'it', 1);
--#
-- source: t/window_functions_bugs.test:1174
SELECT DISTINCT BIT_XOR( c2 )
FROM t1
WINDOW w1 AS (ORDER BY c2),
       w2 AS (ORDER BY c3 ROWS UNBOUNDED PRECEDING)
ORDER BY ( EXPORT_SET( c2,
                       c1,
                       SUM( pk ) OVER w1 ,
                       FIRST_VALUE( pk ) OVER w2
                     )
         );
--#
-- source: t/window_functions_bugs.test:1194
INSERT INTO t(i) VALUES (100), (101);
--#
-- source: t/window_functions_bugs.test:1213
CREATE TABLE table1(id INT);
--#
-- source: t/window_functions_bugs.test:1214
INSERT INTO table1 VALUES(1),(2),(3),(4),(5),(6);
--#
-- source: t/window_functions_explain.test:11
INSERT INTO t VALUES (1,1), (1,4), (1,2), (1,4);
--#
-- source: t/window_functions_explain.test:55
INSERT INTO t VALUES (1,1,1), (1,4,1), (1,2,1), (1,4,1);
--#
-- source: t/window_functions_explain.test:56
INSERT INTO t VALUES (1,1,2), (1,4,2), (1,2,2), (1,4,2);
--#
-- source: t/window_functions_explain.test:57
INSERT INTO t VALUES (1,1,3), (1,4,3), (1,2,3), (1,4,3);
--#
-- source: t/window_functions_explain.test:58
INSERT INTO t VALUES (1,1,4), (1,4,4), (1,2,4), (1,4,4);
--#
-- source: t/window_functions_explain.test:80
INSERT INTO t1 VALUES (1, 'M'),
                      (2, 'F'),
                      (3, 'F'),
                      (4, 'F'),
                      (5, 'M');
--#
-- source: t/window_functions_explain.test:87
INSERT INTO t2 VALUES (1, '2002-06-09'),
                      (2, '2002-06-09'),
                      (1, '2002-06-09'),
                      (3, '2002-06-09'),
                      (4, '2002-06-09'),
                      (4, '2002-06-09'),
                      (5, '2002-06-09');
--#
-- source: t/window_functions_explain.test:128
INSERT INTO t1 VALUES (10, NULL), (11, NULL);
--#
-- source: t/window_functions_explain.test:165
INSERT INTO t values  (10.4, '2002-06-09'),
                      (20.5, '2002-06-09'),
                      (10.4, '2002-06-10'),
                      (3,    '2002-06-09'),
                      (40.2, '2015-08-01'),
                      (40.2, '2002-06-09'),
                      (5,    '2015-08-01');
--#
-- source: t/window_functions_explain.test:181
INSERT INTO t VALUES (1,NULL),
                     (1,NULL),
                     (1,1),
                     (1,NULL),
                     (1,2),
                     (2,1),
                     (2,2),
                     (2,NULL),
                     (2,NULL);
--#
-- source: t/window_functions_explain.test:329
INSERT INTO td VALUES (2),(2),(3),(1),(1.2),(NULL);
--#
-- source: t/window_functions_explain.test:337
INSERT INTO td VALUES (1.7976931348623157E+307), (1);
--#
-- source: t/window_functions_explain.test:351
INSERT INTO td VALUES (10),(1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/window_functions_explain.test:393
EXPLAIN FORMAT=JSON SELECT id, NTILE(NULL) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions_explain.test:528
INSERT INTO t_date VALUES ('2002-06-09'),
                          ('2002-06-09'),
                          ('2002-06-10'),
                          ('2002-06-09'),
                          ('2015-08-01'),
                          ('2002-06-09'),
                          ('2015-08-01');
--#
-- source: t/window_functions_explain.test:668
INSERT INTO t3
  VALUES (1.1),(1.9),(4.0),(8.3),(16.0),(24.0),(20.1),(22.0),(23.0);
--#
-- source: t/window_functions_explain.test:680
INSERT INTO tj(j) VALUES ('1'), ('2'), ('3'), ('4'), ('5'), (NULL);
--#
-- source: t/window_functions_explain.test:734
INSERT INTO tj VALUES ('1'), ('2'), ('3'), ('4'), ('5'), (NULL);
--#
-- source: t/window_functions_explain.test:748
INSERT INTO t5 VALUES (1), (2), (3), (4), (5), (6), (7);
--#
-- source: t/window_functions_explain.test:835
DROP TABLE t, t1, t11, t2, t22, t3, t5, t6, tj, ss;
--#
-- source: t/window_functions_explain.test:842
INSERT INTO t VALUES (1,1,1),
                     (1,1,2),
                     (1,1,2),
                     (1,2,1),
                     (1,2,2),
                     (2,1,1),
                     (2,1,1),
                     (2,1,2),
                     (2,2,1),
                     (2,2,2);
--#
-- source: t/window_functions_explain.test:912
INSERT INTO t VALUES (1,1,1), (1,1,2), (1,1,3),
                     (1,2,1), (1,2,2), (1,2,3),
                     (1,3,1), (1,3,2), (1,3,3),
                     (2,1,1), (2,1,2), (2,1,3),
                     (2,2,1), (2,2,2), (2,2,3),
                     (2,3,1), (2,3,2), (2,3,3);
--#
-- source: t/window_functions_explain.test:953
CREATE TABLE u(d INT);
--#
-- source: t/window_functions_explain.test:955
SELECT AVG(a * (SELECT a*d FROM u)) OVER
 (PARTITION BY (SELECT a+d FROM u) ORDER BY (SELECT d FROM u)) FROM t;
--#
-- source: t/window_functions_explain.test:959
DROP TABLE u;
--#
-- source: t/window_functions_explain.test:977
INSERT INTO t VALUES (1,1),(2,1),(3,2),(4,2),(5,3),(6,3);
--#
-- source: t/window_functions_explain.test:1017
INSERT INTO  ta VALUES (1,1), (1,2), (1,3), (2,1), (2,2), (2,3);
--#
-- source: t/window_functions_explain.test:1024
INSERT INTO t VALUES (1.0), (2.0), (3.0);
--#
-- source: t/window_functions_explain.test:1077
CREATE TABLE t1(a int,b int);
--#
-- source: t/window_functions_explain.test:1078
CREATE TABLE t2(a int,b int);
--#
-- source: t/window_functions_explain.test:1079
INSERT INTO t1 VALUES (0,1);
--#
-- source: t/window_functions_explain.test:1081
INSERT INTO t2 VALUES
(2,8),(81,0),(6,7),(8,1),(4,0),(0,2),(6,5),(5,4),(0,6),(9,3),
(5,0),(6,254),(6,0),(2,7),(8,73),(9,7),(3,5),(0,5),(7,75),(2,1);
--#
-- source: t/window_functions_explain.test:1104
SELECT t1.a, SUM(t2.b) OVER(ORDER BY t1.a) FROM t1, t1 AS t2 ORDER BY t2.a;
--#
-- source: t/window_functions_explain.test:1115
INSERT INTO t VALUES
  (2), (3), (1), (5), (8), (4), (6), (2), (10), (16), (4), (6), (2),
  (10), (16), (8), (12), (4), (20), (32), (19), (29), (9), (49), (79),
  (39), (59), (19), (99), (159), (39), (59), (19), (99), (159), (79),
  (119), (39), (199), (319);
--#
-- source: t/window_functions_explain.test:1155
SELECT ROW_NUMBER() OVER (PARTITION BY i), SUM(i) OVER (ORDER BY i DESC) FROM t GROUP BY i ORDER BY i;
--#
-- source: t/window_functions_explain.test:1162
SELECT REGEXP_SUBSTR(TRACE, 'join_optimization.*', 1, 1, 'n') FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: t/window_functions_interesting_orders.test:10
CREATE TABLE t1 ( a INTEGER, b INTEGER, c INTEGER );
--#
-- source: t/window_functions_interesting_orders.test:13
INSERT INTO t1 (a,b,c) VALUES (1,2,3);
--#
-- source: t/window_functions_interesting_orders.test:37
CREATE INDEX idx ON t1 (a, b);
--#
-- source: t/window_functions_interesting_orders.test:76
CREATE INDEX idx ON t1 (a);
--#
-- source: t/window_functions_interesting_orders.test:88
CREATE TABLE t1 (pk INT PRIMARY KEY, x INT);
--#
-- source: t/window_functions_interesting_orders.test:89
CREATE TABLE t2 (pk INT PRIMARY KEY);
--#
-- source: t/window_functions_myisam.test:7
CREATE TABLE ot (i int) ENGINE=MYISAM;
--#
-- source: t/window_functions_myisam.test:11
SELECT ROW_NUMBER() OVER () , BIT_AND(i) FROM ot WHERE f(2)<2;
--#
-- source: t/window_functions_myisam.test:12
SELECT ROW_NUMBER() OVER () AS RN, BIT_AND(i) AS x FROM ot WHERE f(2) < 2 HAVING x < 2;
--#
-- source: t/window_functions_myisam.test:13
SELECT SUM(BIT_AND(i)) OVER (ORDER BY BIT_AND(i)) , BIT_AND(i) FROM ot WHERE f(2)<2;
--#
-- source: t/window_functions_myisam.test:27
DROP TABLE ot;
--#
-- source: t/window_jsonaggs.test:3
CREATE TABLE t1 (i INTEGER, f DOUBLE, s CHAR(10), j JSON);
--#
-- source: t/window_jsonaggs.test:4
INSERT INTO t1 VALUES (1, 3.4, 'efghi', '10');
--#
-- source: t/window_jsonaggs.test:5
INSERT INTO t1 VALUES (2, 2.3, 'sdfsd', '30');
--#
-- source: t/window_jsonaggs.test:6
INSERT INTO t1 VALUES (3, 6.5, 'efghi', '20');
--#
-- source: t/window_jsonaggs.test:7
INSERT INTO t1 VALUES (5, NULL, 'dfgdf', '23');
--#
-- source: t/window_jsonaggs.test:8
INSERT INTO t1 VALUES (NULL, 3.4, 'wqweq', '32');
--#
-- source: t/window_jsonaggs.test:9
INSERT INTO t1 VALUES (4, 8.9, 'ffhfg', '13');
--#
-- source: t/window_jsonaggs.test:10
INSERT INTO t1 VALUES (8, 1.2, 'efghi', '21');
--#
-- source: t/window_jsonaggs.test:11
INSERT INTO t1 VALUES (10, 3.4, 'fsfd', '10');
--#
-- source: t/window_jsonaggs.test:12
INSERT INTO t1 VALUES (2, 2.3, NULL, '29');
--#
-- source: t/window_jsonaggs.test:13
INSERT INTO t1 VALUES (4, NULL, NULL, '100');
--#
-- source: t/window_jsonaggs.test:14
INSERT INTO t1 VALUES (8, 99.3, '24324', '1');
--#
-- source: t/window_jsonaggs.test:15
INSERT INTO t1 VALUES (9, 32.4, 'poipo', '6');
--#
-- source: t/window_jsonaggs.test:16
INSERT INTO t1 VALUES (NULL, 0, 'zxczcx', '39');
--#
-- source: t/window_jsonaggs.test:17
INSERT INTO t1 VALUES (11, 21, 'uwrteu', '43');
--#
-- source: t/window_jsonaggs.test:18
INSERT INTO t1 VALUES (15, 0.9, 'dkfhk', '28');
--#
-- source: t/window_jsonaggs.test:19
INSERT INTO t1 VALUES (13, 1.1, NULL, '0');
--#
-- source: t/window_jsonaggs.test:23
SELECT j, i, f, JSON_ARRAYAGG(i) OVER w jarray_i, JSON_ARRAYAGG(f)
  OVER w jarray_f FROM t1 WINDOW w AS (ORDER BY j);
--#
-- source: t/window_jsonaggs.test:25
SELECT j, s, JSON_ARRAYAGG(s) OVER w jarray_s, JSON_ARRAYAGG(j)
  OVER w jarray_j FROM t1 WINDOW w AS (ORDER BY j);
--#
-- source: t/window_jsonaggs.test:27
SELECT i, JSON_ARRAYAGG(i) OVER() FROM t1;
--#
-- source: t/window_jsonaggs.test:31
SELECT s, j, JSON_ARRAYAGG(s) OVER w jarray_s, JSON_ARRAYAGG(j)
  OVER w jarray_j FROM t1 WINDOW w AS (ORDER BY j) ORDER BY j DESC;
--#
-- source: t/window_jsonaggs.test:36
SELECT j, i, f, JSON_ARRAYAGG(i) OVER w jarray_i, JSON_ARRAYAGG(f)
  OVER w jarray_f FROM t1 WINDOW w AS (ORDER BY j DESC);
--#
-- source: t/window_jsonaggs.test:41
CREATE VIEW v AS SELECT i, j, JSON_ARRAYAGG(j)
  OVER (ORDER BY i DESC ROWS UNBOUNDED PRECEDING) jarray_j FROM t1;
--#
-- source: t/window_jsonaggs.test:49
SELECT s, j, JSON_ARRAYAGG(s) OVER w jarray_s, JSON_ARRAYAGG(j)
  OVER w jarray_j FROM t1 GROUP BY s,j WINDOW w AS (ORDER BY j);
--#
-- source: t/window_jsonaggs.test:58
SELECT i, f, JSON_ARRAYAGG(i) OVER w jarray_i, JSON_ARRAYAGG(f)
  OVER w jarray_f FROM t1 GROUP BY i,f WITH ROLLUP HAVING GROUPING(f)=1
  WINDOW w AS (ORDER BY f, i ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_jsonaggs.test:64
SELECT i, f, RANK() OVER w rank1, NTH_VALUE(i,3)
  OVER w nth, LEAD(f, 2) OVER w lead1, LAG(f,2) OVER w lag1, JSON_ARRAYAGG(i)
  OVER w jarray_i FROM t1 WINDOW w AS (ORDER BY f);
--#
-- source: t/window_jsonaggs.test:70
SELECT i, PERCENT_RANK() OVER (ORDER BY f) p_rank, JSON_ARRAYAGG(j)
  OVER (ORDER BY i,j ROWS UNBOUNDED PRECEDING) jarray_j FROM t1;
--#
-- source: t/window_jsonaggs.test:75
SELECT i, f, MIN(i) OVER w min, JSON_ARRAYAGG(i) OVER w jarray_i FROM t1
       WINDOW w AS (PARTITION BY f);
--#
-- source: t/window_jsonaggs.test:77
SELECT i, f, MAX(i) OVER w max, JSON_ARRAYAGG(i) OVER w jarray_i FROM t1
       WINDOW w AS (PARTITION BY i ROWS UNBOUNDED PRECEDING);
--#
-- source: t/window_jsonaggs.test:80
SELECT i, j, f, RANK() OVER w rank1, JSON_ARRAYAGG(i)
  OVER w jarray_i FROM t1 WINDOW w AS (PARTITION BY i ORDER BY j ROWS
                                       BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_jsonaggs.test:83
SELECT i, j, f, CUME_DIST() OVER w c_dist, JSON_ARRAYAGG(i)
  OVER w jarray_i FROM t1 WINDOW w AS (PARTITION BY i ORDER BY j ROWS
                                       BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_jsonaggs.test:87
SELECT i, f, PERCENT_RANK() OVER w p_rank, JSON_ARRAYAGG(i)
  OVER w jarray_i FROM t1 WINDOW w AS (PARTITION BY i ORDER BY f RANGE
                                       BETWEEN 2.1 FOLLOWING AND 4.5 FOLLOWING);
--#
-- source: t/window_jsonaggs.test:90
SELECT i, f, j, CUME_DIST() OVER w c_dist, JSON_ARRAYAGG(j)
  OVER w jarray_j FROM t1 WINDOW w AS (PARTITION BY i ORDER BY f RANGE
                                       BETWEEN 1 PRECEDING AND 10 FOLLOWING);
--#
-- source: t/window_jsonaggs.test:100
INSERT INTO t1 VALUES (2, 3.3, 'efghi', '29');
--#
-- source: t/window_jsonaggs.test:101
INSERT INTO t1 VALUES (2, 2.3, 'efghi', '29');
--#
-- source: t/window_jsonaggs.test:105
INSERT INTO t1 VALUES (2, 2.3, 'sdfsd', '31');
--#
-- source: t/window_jsonaggs.test:106
INSERT INTO t1 VALUES (2, 2.3, 'sdfsd', '40');
--#
-- source: t/window_jsonaggs.test:107
INSERT INTO t1 VALUES (2, 3.3, 'sdfsd', '20');
--#
-- source: t/window_jsonaggs.test:108
INSERT INTO t1 VALUES (2, 4.5, 'sdfsd', '45');
--#
-- source: t/window_jsonaggs.test:109
INSERT INTO t1 VALUES (3, 6.5, 'efghi', '10');
--#
-- source: t/window_jsonaggs.test:110
INSERT INTO t1 VALUES (5, 8, 'dfgdf', '23');
--#
-- source: t/window_jsonaggs.test:111
INSERT INTO t1 VALUES (5, 3.4, 'wqweq', '32');
--#
-- source: t/window_jsonaggs.test:117
SELECT j, s, f, JSON_OBJECTAGG(j,f) OVER w jobject_f, JSON_OBJECTAGG(j,s)
  OVER w jobject_s FROM t1 WINDOW w AS (ORDER BY j);
--#
-- source: t/window_jsonaggs.test:119
SELECT i, JSON_OBJECTAGG(i,j) OVER() FROM t1;
--#
-- source: t/window_jsonaggs.test:123
SELECT j, s, JSON_OBJECTAGG(j,s) OVER w jobject_s, JSON_OBJECTAGG(f,j)
  OVER w jobject_j FROM t1 WINDOW w AS (ORDER BY j) ORDER BY j DESC;
--#
-- source: t/window_jsonaggs.test:128
SELECT j, i, JSON_OBJECTAGG(j,i) OVER w jobject_i, JSON_OBJECTAGG(j,f)
  OVER w jobject_f FROM t1 WINDOW w AS (ORDER BY j DESC);
--#
-- source: t/window_jsonaggs.test:133
SELECT i, j, JSON_OBJECTAGG(j,f) OVER w jobject_i, JSON_OBJECTAGG(j,s)
  OVER w jobject_f FROM t1 WINDOW w AS (PARTITION BY i ORDER BY j);
--#
-- source: t/window_jsonaggs.test:135
SELECT j, s, f, JSON_OBJECTAGG(j,s) OVER w jobject_s, JSON_OBJECTAGG(f,j)
  OVER w jobject_j FROM t1 WINDOW w AS (PARTITION BY i ORDER BY s);
--#
-- source: t/window_jsonaggs.test:137
SELECT i, JSON_OBJECTAGG(i,j) OVER(PARTITION BY i) FROM t1;
--#
-- source: t/window_jsonaggs.test:141
CREATE VIEW v AS SELECT i, j, JSON_OBJECTAGG(i,j)
  OVER (ORDER BY i DESC ROWS UNBOUNDED PRECEDING) jobject_j FROM t1;
--#
-- source: t/window_jsonaggs.test:149
SELECT j, s, JSON_OBJECTAGG(j, s) OVER w jobject_s FROM t1
  GROUP BY j,s WINDOW w AS (ORDER BY j);
--#
-- source: t/window_jsonaggs.test:156
SELECT i, JSON_OBJECTAGG(i,f) OVER w jobject_f FROM t1 GROUP BY i,f
  WITH ROLLUP HAVING GROUPING(f)=1  WINDOW w AS (ORDER BY f);
--#
-- source: t/window_jsonaggs.test:161
SELECT i, j, f, JSON_OBJECTAGG(j,f) OVER w jobject_f, RANK()
  OVER w rank1 FROM t1 WINDOW w AS (PARTITION BY i ORDER BY i);
--#
-- source: t/window_jsonaggs.test:163
SELECT i, j, f, JSON_OBJECTAGG(i,j) OVER w jobject_i, RANK()
  OVER w rank1, NTH_VALUE(i,2) OVER w nth, LEAD(f, 1)
  OVER w lead1, LAG(f,1) OVER w lag1 FROM t1
  WINDOW w AS (PARTITION BY i ORDER BY j);
--#
-- source: t/window_jsonaggs.test:170
SELECT i, f, PERCENT_RANK() OVER (ORDER BY f) p_rank, JSON_OBJECTAGG(i,j)
  OVER (ORDER BY i,j ROWS UNBOUNDED PRECEDING) jobject_j FROM t1;
--#
-- source: t/window_jsonaggs.test:175
SELECT i, j, f, JSON_OBJECTAGG(i,j) OVER w jobject_i, MIN(i)
  OVER w min FROM t1 WINDOW w AS (PARTITION BY i);
--#
-- source: t/window_jsonaggs.test:178
SELECT i, j, f, JSON_OBJECTAGG(j,f) OVER w jobject_j, MAX(i)
  OVER w max FROM t1 WINDOW w AS (PARTITION BY f ROWS UNBOUNDED PRECEDING);
--#
-- source: t/window_jsonaggs.test:180
SELECT i, j, f, JSON_OBJECTAGG(j,f) OVER w jobject_j, RANK()
  OVER w rank1 FROM t1 WINDOW w AS (PARTITION BY f ORDER BY j ROWS
                                    BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_jsonaggs.test:183
SELECT i, j, f, JSON_OBJECTAGG(j,f) OVER w jobject_j, RANK()
  OVER w rank1 FROM t1 WINDOW w AS (PARTITION BY f ORDER BY j ROWS
                                    BETWEEN 2 PRECEDING AND CURRENT ROW);
--#
-- source: t/window_jsonaggs.test:187
SELECT i, j, f, JSON_OBJECTAGG(j,f) OVER w jobject_j, CUME_DIST()
  OVER w c_dist FROM t1 WINDOW w AS (PARTITION BY i ORDER BY j ROWS
                                     BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_jsonaggs.test:191
SELECT i, j, f, JSON_OBJECTAGG(f,j) OVER w jobject_i FROM t1
WINDOW w AS (PARTITION BY i ORDER BY f RANGE BETWEEN 2.1 FOLLOWING
             AND 4.5 FOLLOWING);
--#
-- source: t/window_jsonaggs.test:195
SELECT i, j, f, JSON_OBJECTAGG(j,f) OVER w jobject_j, CUME_DIST()
  OVER w c_dist FROM t1 WINDOW w AS (PARTITION BY i ORDER BY j,f ROWS
                                     BETWEEN 2 PRECEDING AND 2 FOLLOWING);
--#
-- source: t/window_jsonaggs.test:201
SELECT i, j, f, JSON_OBJECTAGG(i,j) OVER w jobject_i, MAX(i) OVER w max FROM t1
  WINDOW w AS (PARTITION BY f ROWS UNBOUNDED PRECEDING);
--#
-- source: t/window_jsonaggs.test:204
SELECT i, j, f, JSON_OBJECTAGG(i,j) OVER w jobject_i, RANK()
  OVER w rank1 FROM t1 WINDOW w AS (PARTITION BY f ORDER BY j ROWS
                                    BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_jsonaggs.test:207
SELECT i, j, f, JSON_OBJECTAGG(i,j) OVER w jobject_i, RANK()
  OVER w rank1 FROM t1 WINDOW w AS (PARTITION BY f ORDER BY j ROWS
                                    BETWEEN 2 PRECEDING AND CURRENT ROW);
--#
-- source: t/window_jsonaggs.test:211
SELECT i, j, f, JSON_OBJECTAGG(i,j) OVER w jobject_i FROM t1
  WINDOW w AS (PARTITION BY i ORDER BY j ROWS BETWEEN 1 FOLLOWING
               AND 5 FOLLOWING);
--#
-- source: t/window_jsonaggs.test:214
SELECT i, j, f, JSON_OBJECTAGG(j,f) OVER w jobject_j FROM t1
  WINDOW w AS (PARTITION BY i ROWS BETWEEN 1 FOLLOWING AND
               UNBOUNDED FOLLOWING);
--#
-- source: t/window_jsonaggs.test:217
SELECT i, j, f, JSON_OBJECTAGG(j,f) OVER w jobject_j FROM t1
  WINDOW w AS (PARTITION BY i ROWS BETWEEN 2 PRECEDING AND 4 FOLLOWING);
--#
-- source: t/window_jsonaggs.test:220
SELECT i, j, f, JSON_OBJECTAGG(i,f) OVER w jobject_i FROM t1
  WINDOW w AS (PARTITION BY i ORDER BY f RANGE BETWEEN 2.1 FOLLOWING AND
               4.5 FOLLOWING);
--#
-- source: t/window_jsonaggs.test:229
SELECT 0 & (JSON_ARRAYAGG(1) OVER w) FROM (select 1) as dt  WINDOW w as ();
--#
-- source: t/window_jsonaggs.test:231
SELECT MAKETIME(((1)<=> (JSON_OBJECTAGG('1',1)OVER())),'1',1);
--#
-- source: t/window_jsonaggs.test:232
SELECT MAKETIME(((1)<=> (2*JSON_OBJECTAGG('1',1)OVER())),'1',1);
--#
-- source: t/window_jsonaggs.test:233
SELECT (1 + CAST(JSON_OBJECTAGG(1,2) OVER () AS DECIMAL));
--#
-- source: t/window_jsonaggs.test:238
CREATE TABLE t(`key` VARCHAR(10), i INT);
--#
-- source: t/window_jsonaggs.test:239
INSERT INTO t VALUES ('e', 1), ('e', 2), ('f', 3),
                     ('a', 4), ('a', 5), ('b', 6);
--#
-- source: t/window_jsonaggs.test:242
SELECT JSON_OBJECTAGG(`key`, i) OVER w AS agg
       FROM t WINDOW w AS (ORDER BY `key` ROWS CURRENT ROW);
--#
-- source: t/window_jsonaggs.test:245
SELECT JSON_OBJECTAGG(`key`, i) OVER w AS agg
       FROM t WINDOW w AS (ORDER BY i ROWS CURRENT ROW);
--#
-- source: t/window_min_max.test:13
SELECT i, j, MIN(i) OVER (ROWS UNBOUNDED PRECEDING) min,
      MAX(j) OVER (ROWS UNBOUNDED PRECEDING) max FROM t;
--#
-- source: t/window_min_max.test:15
SELECT i, j, MIN(i) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) min,
       MAX(j) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) max FROM t;
--#
-- source: t/window_min_max.test:18
SELECT i, j, MIN(i+j) OVER (ROWS UNBOUNDED PRECEDING) min FROM t ORDER BY j;
--#
-- source: t/window_min_max.test:20
SELECT i, j, MAX(i+j) OVER (ROWS UNBOUNDED PRECEDING) max FROM t ORDER BY j;
--#
-- source: t/window_min_max.test:22
SELECT i, j, MIN(i+j) OVER (ROWS UNBOUNDED PRECEDING) min FROM t ORDER BY j DESC;
--#
-- source: t/window_min_max.test:24
SELECT i, j, MAX(i+j) OVER (ROWS UNBOUNDED PRECEDING) max FROM t ORDER BY j DESC;
--#
-- source: t/window_min_max.test:26
SELECT i, j, MIN(i) OVER (ORDER BY j ROWS UNBOUNDED PRECEDING) min,
      MAX(j) OVER (ORDER BY j ROWS UNBOUNDED PRECEDING) max FROM t;
--#
-- source: t/window_min_max.test:28
SELECT i, j, MIN(j) OVER (ORDER BY j ROWS UNBOUNDED PRECEDING) min,
       MAX(i) OVER (ORDER BY i ROWS UNBOUNDED PRECEDING) max FROM t ORDER BY j ;
--#
-- source: t/window_min_max.test:30
SELECT i, j, MIN(i+j) OVER (ORDER BY j ROWS UNBOUNDED PRECEDING) min FROM t ORDER BY j DESC;
--#
-- source: t/window_min_max.test:31
SELECT i, j, MAX(i+j) OVER (ORDER BY j ROWS UNBOUNDED PRECEDING) max FROM t ORDER BY j DESC;
--#
-- source: t/window_min_max.test:32
SELECT i, j, MIN(i+j) OVER (ORDER BY j DESC ROWS UNBOUNDED PRECEDING) min FROM t ORDER BY j DESC;
--#
-- source: t/window_min_max.test:33
SELECT i, j, MAX(i+j) OVER (ORDER BY j DESC ROWS UNBOUNDED PRECEDING) max FROM t ORDER BY j DESC;
--#
-- source: t/window_min_max.test:36
SELECT i, j, MIN(i+j) OVER (ROWS UNBOUNDED PRECEDING) min FROM t ORDER BY NULL DESC;
--#
-- source: t/window_min_max.test:43
SELECT i, j, MIN(i+j) OVER (ROWS UNBOUNDED PRECEDING) min FROM t ORDER BY j DESC LIMIT 3;
--#
-- source: t/window_min_max.test:46
CREATE VIEW v AS
SELECT i, j, MIN(i+j) OVER (ORDER BY j DESC ROWS UNBOUNDED PRECEDING) min,
      MAX(i+j) OVER (ORDER BY j DESC ROWS UNBOUNDED PRECEDING) max FROM t;
--#
-- source: t/window_min_max.test:56
SELECT MIN(i) OVER () FROM t;
--#
-- source: t/window_min_max.test:57
SELECT MAX(i) OVER () FROM t;
--#
-- source: t/window_min_max.test:83
SELECT k, MIN(k) OVER (ROWS UNBOUNDED PRECEDING) min,
      MAX(k) OVER (ROWS UNBOUNDED PRECEDING) max FROM t;
--#
-- source: t/window_min_max.test:86
SELECT k, MIN(i), SUM(j), MIN(k) OVER (ROWS UNBOUNDED PRECEDING) min_wf FROM t GROUP BY (k);
--#
-- source: t/window_min_max.test:87
SELECT k, MIN(i), SUM(j), MAX(k) OVER (ROWS UNBOUNDED PRECEDING) max_wf FROM t GROUP BY (k);
--#
-- source: t/window_min_max.test:89
SELECT k, MIN(i), SUM(j), MIN(k) OVER (ROWS UNBOUNDED PRECEDING) min_wf FROM t GROUP BY (k) ORDER BY min_wf DESC;
--#
-- source: t/window_min_max.test:91
SELECT k, MIN(i), SUM(j), MAX(k) OVER (ROWS UNBOUNDED PRECEDING) max_wf FROM t GROUP BY (k) ORDER BY max_wf DESC;
--#
-- source: t/window_min_max.test:93
SELECT k, GROUP_CONCAT(j ORDER BY j), MIN(k) OVER (ROWS UNBOUNDED PRECEDING) min,
      MAX(k) OVER (ROWS UNBOUNDED PRECEDING) max FROM t GROUP BY (k);
--#
-- source: t/window_min_max.test:95
SELECT k, AVG(DISTINCT j), MIN(k) OVER (ROWS UNBOUNDED PRECEDING) min,
      MAX(k) OVER (ROWS UNBOUNDED PRECEDING) max FROM t GROUP BY (k);
--#
-- source: t/window_min_max.test:97
SELECT k, GROUP_CONCAT(j ORDER BY j), MIN(k+1) OVER (ROWS UNBOUNDED PRECEDING) min FROM t GROUP BY (k);
--#
-- source: t/window_min_max.test:98
SELECT k, GROUP_CONCAT(j ORDER BY j), MAX(k+1) OVER (ROWS UNBOUNDED PRECEDING) max FROM t GROUP BY (k);
--#
-- source: t/window_min_max.test:99
SELECT k, GROUP_CONCAT(j ORDER BY j), MIN(k+1) OVER (ORDER BY k DESC ROWS UNBOUNDED PRECEDING) min FROM t GROUP BY (k);
--#
-- source: t/window_min_max.test:100
SELECT k, GROUP_CONCAT(j ORDER BY j), MAX(k+1) OVER (ORDER BY k DESC ROWS UNBOUNDED PRECEDING) max FROM t GROUP BY (k);
--#
-- source: t/window_min_max.test:115
SELECT sex, AVG(id), MIN(AVG(id)) OVER w min, MAX(AVG(id)) OVER w max FROM t1
    GROUP BY sex HAVING sex='M' OR sex='F' OR sex IS NULL
    WINDOW w AS (ROWS UNBOUNDED PRECEDING) ORDER BY sex DESC;
--#
-- source: t/window_min_max.test:120
SELECT sex, AVG(id), MIN(AVG(id)) OVER w min, MAX(AVG(id)) OVER w max FROM t1
    GROUP BY sex HAVING sex=(SELECT c FROM ss LIMIT 1) OR sex='F' OR sex IS NULL
    WINDOW w AS (ROWS UNBOUNDED PRECEDING) ORDER BY sex DESC;
--#
-- source: t/window_min_max.test:126
SELECT sex, AVG(id), MIN(AVG(id)) OVER w min, MAX(AVG(id)) OVER w max, NTILE(2) OVER w FROM t1
    GROUP BY sex
    WINDOW w AS (ORDER BY sex ROWS UNBOUNDED PRECEDING) ORDER BY sex DESC;
--#
-- source: t/window_min_max.test:132
SELECT sex, AVG(id), MIN(AVG(id)) OVER w min, MAX(AVG(id)) OVER w max, NTILE(2) OVER w FROM t1
    GROUP BY sex HAVING sex=(SELECT c FROM ss LIMIT 1) OR sex='F' OR sex IS NULL
    WINDOW w AS (ORDER BY sex ROWS UNBOUNDED PRECEDING) ORDER BY sex DESC;
--#
-- source: t/window_min_max.test:138
SELECT sex, NTILE(2) OVER w , MIN(ASCII(sex)) OVER w min,
MAX(ASCII(sex)) OVER w max FROM t1
HAVING sex=(SELECT c FROM ss LIMIT 1)
  WINDOW w AS (ORDER BY sex ROWS UNBOUNDED PRECEDING);
--#
-- source: t/window_min_max.test:152
DROP TABLE t1,ss;
--#
-- source: t/window_min_max.test:156
SELECT k, MIN(i), SUM(j), MIN(k) OVER (ROWS UNBOUNDED PRECEDING) min_wf FROM t
GROUP BY (k) WITH ROLLUP;
--#
-- source: t/window_min_max.test:158
SELECT k, MIN(i), SUM(j), MAX(k) OVER (ROWS UNBOUNDED PRECEDING) max_wf FROM t
GROUP BY (k) WITH ROLLUP;
--#
-- source: t/window_min_max.test:160
SELECT k, MIN(i), SUM(j), MIN(k) OVER (ORDER BY k DESC ROWS UNBOUNDED PRECEDING) min_wf FROM t
GROUP BY (k) WITH ROLLUP ORDER BY k DESC;
--#
-- source: t/window_min_max.test:162
SELECT k, MIN(i), SUM(j), MIN(k) OVER (ROWS UNBOUNDED PRECEDING) min_wf FROM t
GROUP BY k,j WITH ROLLUP;
--#
-- source: t/window_min_max.test:193
SELECT t3_id, MIN(t3_id) OVER w min,
              MAX(t3_id) OVER w max,
              CUME_DIST() OVER w c_dist,
              LEAD(t3_id, 2) OVER w lead2,
              NTH_VALUE(t3_id, 3) OVER w nth,
              k FROM t3
       WINDOW w AS (PARTITION BY k ORDER BY t3_id);
--#
-- source: t/window_min_max.test:201
SELECT t3_id, MIN(t3_id) OVER w min,
              MAX(t3_id) OVER w max,
              CUME_DIST() OVER w c_dist,
              LEAD(t3_id, 2) OVER w lead2,
              NTH_VALUE(t3_id, 3) OVER w nth,
              k FROM t3
       WINDOW w AS (PARTITION BY k ORDER BY t3_id RANGE UNBOUNDED PRECEDING);
--#
-- source: t/window_min_max.test:250
SELECT t1.*, RANK() OVER (ORDER BY sex) `rank`, MIN(id) OVER (ORDER BY sex,id ROWS UNBOUNDED PRECEDING) min FROM t1;
--#
-- source: t/window_min_max.test:251
SELECT t1.*, PERCENT_RANK() OVER (ORDER BY sex) p_rank, MAX(id) OVER (ORDER BY sex,id ROWS UNBOUNDED PRECEDING) max FROM t1;
--#
-- source: t/window_min_max.test:252
SELECT t1.*, CUME_DIST() OVER (ORDER BY sex) c_dist, MIN(id) OVER (ORDER BY sex,id ROWS UNBOUNDED PRECEDING) min FROM t1;
--#
-- source: t/window_min_max.test:253
SELECT * from (SELECT t1.*, MIN(id) OVER (ROWS UNBOUNDED PRECEDING) min, RANK() OVER (ORDER BY sex) `rank` FROM t1) alias ORDER BY id;
--#
-- source: t/window_min_max.test:254
SELECT * from (SELECT t1.*, MAX(id) OVER (ROWS UNBOUNDED PRECEDING) max, PERCENT_RANK() OVER (ORDER BY sex) p_rank FROM t1) alias ORDER BY id;
--#
-- source: t/window_min_max.test:255
SELECT * from (SELECT t1.*, MAX(id) OVER (ROWS UNBOUNDED PRECEDING) max, CUME_DIST() OVER (ORDER BY sex) c_dist FROM t1) alias ORDER BY id;
--#
-- source: t/window_min_max.test:257
SELECT t1.*, MIN(id) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING) min,
       MAX(id) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING) max,
       RANK() OVER (ORDER BY sex,id) `rank`,
       ROW_NUMBER() OVER (ORDER BY sex,id) row_num
  FROM t1;
--#
-- source: t/window_min_max.test:264
SELECT t.*, MIN(id + r00 + r01) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING) AS min,
            MAX(id + r00 + r01) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING) AS max FROM (
   SELECT t1.*,
       RANK() OVER (ORDER BY sex, id) AS r00,
       RANK() OVER (ORDER BY sex, id DESC) AS r01,
       RANK() OVER (ORDER BY sex, id DESC) AS r02,
       RANK() OVER (PARTITION BY id ORDER BY sex) AS r03,
       RANK() OVER (ORDER BY sex,id) AS r04,
       RANK() OVER (ORDER BY sex,id) AS r05,
       RANK() OVER (ORDER BY sex, id) AS r06,
       RANK() OVER (ORDER BY sex, id) AS r07,
       RANK() OVER (ORDER BY sex, id) AS r08,
       RANK() OVER (ORDER BY sex, id) AS r09,
       RANK() OVER (ORDER BY sex, id) AS r10,
       RANK() OVER (ORDER BY sex, id) AS r11,
       RANK() OVER (ORDER BY sex, id) AS r12,
       RANK() OVER (ORDER BY sex, id) AS r13,
       RANK() OVER (ORDER BY sex, id) AS r14
       FROM t1) t;
--#
-- source: t/window_min_max.test:289
SELECT AVG(id) OVER w, MIN(id) OVER w min, MAX(id) OVER w max FROM t1
       WINDOW w AS (PARTITION BY sex);
--#
-- source: t/window_min_max.test:292
SELECT * FROM (
SELECT id, SUM(id) OVER w, MIN(id) OVER w min, MAX(id) OVER w max, sex FROM t1
       WINDOW w AS (PARTITION BY sex)
       ) alias ORDER BY id;
--#
-- source: t/window_min_max.test:297
SELECT MIN(id) OVER w min FROM t1 WINDOW w AS (PARTITION BY sex);
--#
-- source: t/window_min_max.test:298
SELECT MAX(id) OVER w max FROM t1 WINDOW w AS (PARTITION BY sex);
--#
-- source: t/window_min_max.test:300
SELECT id, MIN(id) OVER w min, MAX(id) OVER w max, sex FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_min_max.test:305
CREATE VIEW v AS
SELECT id, SUM(id) OVER w, MIN(id) OVER w min, MAX(id) OVER w max, sex FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_min_max.test:313
SELECT SUM(id) OVER w, MIN(id) OVER w min,
       MAX(id) OVER w max FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_min_max.test:318
SELECT id, SUM(id) OVER w, MIN(id) OVER w min,
       MAX(id) OVER w max, sex FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_min_max.test:323
SELECT SUM(id) OVER w, COUNT(*) OVER w, MIN(id) OVER w min,
      MAX(id) OVER w max FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_min_max.test:328
SELECT id, AVG(id) OVER (ROWS UNBOUNDED PRECEDING) avg,
       MIN(id) OVER (ROWS UNBOUNDED PRECEDING) min FROM t1;
--#
-- source: t/window_min_max.test:330
SELECT id, AVG(id) OVER (ROWS UNBOUNDED PRECEDING),
       MAX(id) OVER (ROWS UNBOUNDED PRECEDING) max FROM t1;
--#
-- source: t/window_min_max.test:333
SELECT id, AVG(id) OVER w avg, COUNT(id) OVER w count, MIN(id) OVER w min,
       MAX(id) OVER w max FROM t1
       WINDOW w AS (ORDER BY id ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/window_min_max.test:345
SELECT d, MIN(d) OVER (ORDER BY d) min, MAX(d) OVER (ORDER BY d) max FROM td;
--#
-- source: t/window_min_max.test:346
SELECT d, MIN(d) OVER () min, MAX(d) OVER () max FROM td;
--#
-- source: t/window_min_max.test:347
SELECT d, MIN(d) OVER (ORDER BY d ROWS BETWEEN 2 PRECEDING AND 1 FOLLOWING) min FROM td;
--#
-- source: t/window_min_max.test:348
SELECT d, MAX(d) OVER (ORDER BY d ROWS BETWEEN 2 PRECEDING AND 1 FOLLOWING) max FROM td;
--#
-- source: t/window_min_max.test:361
SELECT d, MIN(d) OVER w min, MAX(d) OVER w max FROM td
  WINDOW w AS (ORDER BY d RANGE BETWEEN 2 PRECEDING AND CURRENT ROW);
--#
-- source: t/window_min_max.test:363
SELECT d, SUM(d) OVER w sum, MIN(d) OVER w min, MAX(d) OVER w max FROM td
  WINDOW w AS (ORDER BY d RANGE BETWEEN 2 PRECEDING AND 2 FOLLOWING);
--#
-- source: t/window_min_max.test:365
SELECT d, SUM(d) OVER w sum, MIN(d) OVER w min, MAX(d) OVER w max FROM td
  WINDOW w AS (ORDER BY d RANGE BETWEEN CURRENT ROW AND 2 FOLLOWING);
--#
-- source: t/window_min_max.test:369
SELECT d, SUM(d) OVER w sum, MAX(d) OVER w max, MIN(d) OVER w min FROM td
  WINDOW w AS (ORDER BY d RANGE BETWEEN 2 PRECEDING AND CURRENT ROW);
--#
-- source: t/window_min_max.test:371
SELECT d, SUM(d) OVER w sum, MAX(d) OVER w max, MIN(d) OVER w min FROM td
  WINDOW w AS (ORDER BY d RANGE BETWEEN 2 PRECEDING AND 2 FOLLOWING);
--#
-- source: t/window_min_max.test:373
SELECT d, SUM(d) OVER w sum, MAX(d) OVER w max, MIN(d) OVER w min FROM td
  WINDOW w AS (ORDER BY d RANGE BETWEEN CURRENT ROW AND 2 FOLLOWING);
--#
-- source: t/window_min_max.test:383
SELECT ROW_NUMBER() OVER w `row_number`, id, MIN(id) OVER w min, MAX(id) OVER w max, sex FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_min_max.test:386
SELECT ROW_NUMBER() OVER w `row_number`, MIN(id) OVER w min,
      MAX(id) OVER w max FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_min_max.test:393
SELECT RANK() OVER w `rank`, id, MIN(id) OVER w min, MAX(id) OVER w max, sex FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id);
--#
-- source: t/window_min_max.test:396
SELECT RANK() OVER w `rank`, MIN(id) OVER w min,
       MAX(id) OVER w max FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_min_max.test:401
SELECT id, sex, MIN(id) OVER w min,
                MAX(id) OVER w max,
                ROW_NUMBER() OVER w `row_number`,
                RANK() OVER w  `rank` FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_min_max.test:407
SELECT id, sex, MIN(id) OVER w min,
                MAX(id) OVER w max,
                ROW_NUMBER() OVER w `row_number`,
                CUME_DIST() OVER w  `cume_dist` FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_min_max.test:430
SELECT id, MIN(id) OVER (ORDER BY id RANGE 2 PRECEDING) min FROM t1 ORDER BY id;
--#
-- source: t/window_min_max.test:431
SELECT id, MIN(id) OVER (ORDER BY id RANGE 2 PRECEDING) max FROM t1 ORDER BY id;
--#
-- source: t/window_min_max.test:432
SELECT id, MIN(id) OVER (ORDER BY id RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING) min FROM t1 ORDER BY id;
--#
-- source: t/window_min_max.test:433
SELECT id, MAX(id) OVER (ORDER BY id RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING) max FROM t1 ORDER BY id;
--#
-- source: t/window_min_max.test:434
SELECT id, MIN(id) OVER (ORDER BY id RANGE UNBOUNDED PRECEDING) min FROM t1 ORDER BY id;
--#
-- source: t/window_min_max.test:435
SELECT id, MAX(id) OVER (ORDER BY id RANGE UNBOUNDED PRECEDING) max FROM t1 ORDER BY id;
--#
-- source: t/window_min_max.test:437
SELECT p, id, MIN(id) OVER (PARTITION BY p ORDER BY id RANGE 2 PRECEDING) min FROM t11 ORDER BY p,id;
--#
-- source: t/window_min_max.test:438
SELECT p, id, MAX(id) OVER (PARTITION BY p ORDER BY id RANGE 2 PRECEDING) max FROM t11 ORDER BY p,id;
--#
-- source: t/window_min_max.test:439
SELECT p, id, MIN(id) OVER (PARTITION BY p ORDER BY id RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING) min FROM t11 ORDER BY p,id;
--#
-- source: t/window_min_max.test:440
SELECT p, id, MAX(id) OVER (PARTITION BY p ORDER BY id RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING) max FROM t11 ORDER BY p,id;
--#
-- source: t/window_min_max.test:441
SELECT p, id, MIN(id) OVER (PARTITION BY p ORDER BY id RANGE UNBOUNDED PRECEDING) min FROM t11 ORDER BY p,id;
--#
-- source: t/window_min_max.test:442
SELECT p, id, MAX(id) OVER (PARTITION BY p ORDER BY id RANGE UNBOUNDED PRECEDING) max FROM t11 ORDER BY p,id;
--#
-- source: t/window_min_max.test:445
SELECT user_id, MIN(user_id) OVER w, MAX(user_id) OVER w FROM t2 WINDOW w AS (ORDER BY user_id);
--#
-- source: t/window_min_max.test:447
SELECT p, user_id, MIN(user_id) OVER w, MAX(user_id) OVER w FROM t22 WINDOW w AS (PARTITION BY p ORDER BY user_id) ORDER BY p;
--#
-- source: t/window_min_max.test:449
SELECT user_id, MIN(user_id) OVER w, MAX(user_id) OVER w1 FROM t2
    WINDOW w AS (ORDER BY user_id), w1 AS (ORDER BY user_id);
--#
-- source: t/window_min_max.test:454
SELECT NTILE(5) OVER w, ROW_NUMBER() OVER w, id, MIN(id) OVER w FROM t1
    WINDOW w AS (ORDER BY id DESC RANGE 2 PRECEDING);
--#
-- source: t/window_min_max.test:456
SELECT p, NTILE(5) OVER w, ROW_NUMBER() OVER w, id, MAX(id) OVER w FROM t11
    WINDOW w AS (PARTITION BY p ORDER BY id DESC RANGE 2 PRECEDING);
--#
-- source: t/window_min_max.test:462
DROP TABLE t11,t22,t1,t2;
--#
-- source: t/window_min_max.test:475
SELECT d, MIN(d) OVER w min, MAX(d) OVER w max, COUNT(*) OVER w
FROM t3 WINDOW w AS (ORDER BY d RANGE BETWEEN 2.1 PRECEDING AND 1.1 FOLLOWING);
--#
-- source: t/window_min_max.test:493
SELECT MIN(j) OVER () AS JSON FROM tj;
--#
-- source: t/window_min_max.test:494
SELECT j, JSON_TYPE(j), MIN(j) OVER (ORDER BY j ROWS 3 PRECEDING) FROM tj;
--#
-- source: t/window_min_max.test:495
SELECT j, JSON_TYPE(j), MAX(j) OVER (ORDER BY j ROWS 3 PRECEDING) FROM tj;
--#
-- source: t/window_min_max.test:497
SELECT j, JSON_TYPE(j), JSON_TYPE(MIN(j) OVER (ORDER BY j RANGE 3 PRECEDING)) FROM tj;
--#
-- source: t/window_min_max.test:499
SELECT j, JSON_TYPE(j), JSON_TYPE(MAX(j) OVER (ORDER BY j ROWS 3 PRECEDING)) FROM tj;
--#
-- source: t/window_min_max.test:501
SELECT j,
       JSON_TYPE(j),
       MIN(CASE WHEN JSON_TYPE(j) = 'ARRAY' THEN j->"$[0]" ELSE j END)
         OVER (ORDER BY j ROWS 3 PRECEDING)
  FROM tj;
--#
-- source: t/window_min_max.test:506
SELECT DISTINCT i,NTILE(3) OVER (ORDER BY i), MAX(i) OVER (), COUNT(*) OVER () FROM tj ORDER BY NTILE(3) OVER (ORDER BY i);
--#
-- source: t/window_min_max.test:516
SELECT          COUNT(*) OVER (), MOD(MIN(i),2) FROM tj2 GROUP BY i ;
--#
-- source: t/window_min_max.test:518
SELECT DISTINCT COUNT(*) OVER (), MOD(MAX(i),2) FROM tj2 GROUP BY i ;
--#
-- source: t/window_min_max.test:522
SELECT i, MIN(i) OVER (), MOD(MIN(i),2) FROM tj2 GROUP BY i ;
--#
-- source: t/window_min_max.test:524
SELECT i, MAX(MAX(i)) OVER (), MAX(i) OVER (ORDER BY i), MOD(MAX(i),2), MAX(i) FROM tj2 GROUP BY i ;
--#
-- source: t/window_min_max.test:526
SELECT i, MIN(i) OVER (ORDER BY i) FROM tj UNION ALL SELECT i, MIN(i) OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_min_max.test:528
SELECT j,CAST(MIN(j) OVER (PARTITION BY i) AS JSON), CAST(MAX(j) OVER () AS JSON) FROM tj;
--#
-- source: t/window_min_max.test:530
SELECT j,CAST(MIN(j) OVER (PARTITION BY i ROWS UNBOUNDED PRECEDING) AS JSON), CAST(MAX(j) OVER (PARTITION BY i ROWS UNBOUNDED PRECEDING) AS JSON) FROM tj;
--#
-- source: t/window_min_max.test:532
DROP TABLE tj,tj2;
--#
-- source: t/window_min_max.test:534
CREATE TABLE t1 (i INTEGER, j INTEGER);
--#
-- source: t/window_min_max.test:536
INSERT INTO t1 VALUES (NULL,3),(NULL,3),(NULL,30),(NULL,30),(4,3),
       (2,5),(3,7),(1,10),(5,20),(3,30);
--#
-- source: t/window_min_max.test:539
SELECT i, j, MIN(i) OVER (PARTITION BY j ORDER BY i) FROM t1;
--#
-- source: t/window_min_max.test:544
INSERT INTO t1 VALUES(1),(1),(1),(1),(NULL),(NULL),(NULL),(NULL);
--#
-- source: t/window_min_max.test:546
SELECT a, MAX(a) OVER (ORDER BY a DESC ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) FROM t1;
--#
-- source: t/window_min_max.test:547
SELECT a, MAX(a) OVER (ORDER BY a DESC ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) FROM t1;
--#
-- source: t/window_min_max.test:548
SELECT a, MIN(a) OVER (ORDER BY a DESC ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) FROM t1;
--#
-- source: t/window_min_max.test:551
INSERT INTO t1 VALUES (2), (1), (4), (3), (NULL), (NULL), (NULL), (NULL);
--#
-- source: t/window_min_max.test:553
SELECT a, MIN(a) OVER w                FROM t1 WINDOW w AS (ORDER BY a DESC ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_min_max.test:554
SELECT a, MAX(a) OVER w, MIN(a) OVER w FROM t1 WINDOW w AS (ORDER BY a DESC ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_min_max.test:556
SELECT a, COUNT(a) OVER w, MAX(a) OVER w, MIN(a) OVER w FROM t1 WINDOW w AS (ORDER BY a DESC ROWS BETWEEN 1 PRECEDING AND CURRENT ROW);
--#
-- source: t/window_min_max.test:557
SELECT a, COUNT(a) OVER w, MIN(a) OVER w                FROM t1 WINDOW w AS (ORDER BY a DESC ROWS BETWEEN 1 PRECEDING AND CURRENT ROW);
--#
-- source: t/window_min_max.test:559
SELECT a, MIN(a) OVER w                FROM t1 WINDOW w AS (ORDER BY a DESC RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_min_max.test:560
SELECT a, MAX(a) OVER w, MIN(a) OVER w FROM t1 WINDOW w AS (ORDER BY a DESC RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_min_max.test:562
SELECT a, COUNT(a) OVER w, MAX(a) OVER w, MIN(a) OVER w FROM t1 WINDOW w AS (ORDER BY a DESC RANGE BETWEEN 1 PRECEDING AND CURRENT ROW);
--#
-- source: t/window_min_max.test:563
SELECT a, COUNT(a) OVER w, MIN(a) OVER w                FROM t1 WINDOW w AS (ORDER BY a DESC RANGE BETWEEN 1 PRECEDING AND CURRENT ROW);
--#
-- source: t/window_min_max.test:565
SELECT a, MIN(a) OVER w min, MAX(a) OVER w max FROM t1 WINDOW w AS (ORDER BY a DESC RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_min_max.test:566
SELECT a, MIN(a) OVER w min, MAX(a) OVER w max FROM t1 WINDOW w AS (ORDER BY a RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_min_max.test:569
INSERT INTO t1 VALUES (NULL), (NULL), (NULL), (NULL), (NULL), (NULL), (NULL), (NULL);
--#
-- source: t/window_min_max.test:603
INSERT INTO t VALUES (null), (1), (2);
--#
-- source: t/window_min_max.test:604
SELECT a, MIN(a) OVER (ORDER BY a ROWS UNBOUNDED PRECEDING) FROM t;
--#
-- source: t/windows.test:17
create table nu (a int);
--#
-- source: t/windows.test:18
drop table nu;
--#
-- source: t/windows.test:24
EXPLAIN SELECT * FROM t1 WHERE b =  (SELECT max(2));
--#
-- source: t/windows_myisam.test:14
CREATE TABLE t1 ( `ID` int(6) ) data directory 'c:/tmp/' index directory 'c:/tmp/' engine=MyISAM;
--#
-- source: t/with_explain.test:15
with qn(a) as (select 1 from t1 limit 2)
select * from qn where qn.a=(select * from qn qn1 limit 1) ;
--#
-- source: t/with_explain.test:23
with qn as (select cast("x" as char(100)) as a from t1 limit 2)
select (select * from qn) from qn, qn qn1;
--#
-- source: t/with_explain.test:35
with recursive qn as (select cast("x" as char(100)) as a from dual
                      union all
                      select concat("x",qn.a) from qn,t1 where
                      length(qn.a)<10)
select * from qn;
--#
-- source: t/with_grant.test:6
create table t1(pub int, priv int);
--#
-- source: t/with_grant.test:7
insert into t1 values(1,2);
--#
-- source: t/with_grant.test:16
select pub from t1;
--#
-- source: t/with_grant.test:18
select priv from t1;
--#
-- source: t/with_grant.test:20
select * from (select pub from t1) as dt;
--#
-- source: t/with_grant.test:21
explain select * from (select pub from t1) as dt;
--#
-- source: t/with_grant.test:23
select   * from (select priv from t1) as dt;
--#
-- source: t/with_grant.test:27
explain select * from (select priv from t1) as dt;
--#
-- source: t/with_grant.test:29
with qn as (select pub from t1) select * from qn;
--#
-- source: t/with_grant.test:30
explain with qn as (select pub from t1) select * from qn;
--#
-- source: t/with_grant.test:32
with qn as (select priv from t1) select   * from qn;
--#
-- source: t/with_grant.test:36
explain with qn as (select priv from t1) select * from qn;
--#
-- source: t/with_grant.test:38
with qn2 as (with qn as (select pub from t1) select * from qn)
select * from qn2;
--#
-- source: t/with_grant.test:41
with qn2 as (with qn as (select priv from t1) select * from qn)
select * from qn2;
--#
-- source: t/with_non_recursive_bugs.test:3
with qn(a) as (select 1 from t1 limit 2)
select * from qn where qn.a=(select * from qn qn1 limit 1) union select 2;
--#
-- source: t/with_non_recursive_bugs.test:11
CREATE TABLE c (
  col_date date DEFAULT NULL,
  col_time_key time DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  col_blob_key blob,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_blob blob,
  col_int_key int(11) DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_time_key (col_time_key),
  KEY col_datetime_key (col_datetime_key),
  KEY col_date_key (col_date_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
--#
-- source: t/with_non_recursive_bugs.test:34
CREATE TABLE cc (
  col_time time DEFAULT NULL,
  col_blob blob,
  col_int_key int(11) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_date date DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_blob_key blob,
  col_datetime datetime DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_time_key time DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_time_key (col_time_key),
  KEY col_datetime_key (col_datetime_key),
  KEY col_date_key (col_date_key)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
--#
-- source: t/with_non_recursive_bugs.test:57
CREATE TABLE bb (
  col_varchar varchar(1) DEFAULT NULL,
  col_blob_key blob,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_date date DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_blob blob,
  col_int_key int(11) DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_time_key time DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_time time DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_datetime_key (col_datetime_key),
  KEY col_int_key (col_int_key),
  KEY col_date_key (col_date_key),
  KEY col_time_key (col_time_key),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
--#
-- source: t/with_non_recursive_bugs.test:81
CREATE OR REPLACE VIEW view_c AS SELECT * FROM c;
--#
-- source: t/with_non_recursive_bugs.test:103
DROP VIEW view_c;
--#
-- source: t/with_non_recursive_bugs.test:104
DROP TABLE bb,cc,c;
--#
-- source: t/with_non_recursive_bugs.test:111
CREATE TABLE d (
  col_int int(11) DEFAULT NULL,
  col_time_key time DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_datetime_key datetime DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_blob_key blob,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_blob blob,
  col_date date DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_time_key (col_time_key),
  KEY col_datetime_key (col_datetime_key),
  KEY col_int_key (col_int_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_varchar_key (col_varchar_key),
  KEY col_date_key (col_date_key)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
--#
-- source: t/with_non_recursive_bugs.test:134
CREATE TABLE dd (
  col_datetime datetime DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_blob_key blob,
  col_date date DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_blob blob,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_time time DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_time_key time DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_datetime_key (col_datetime_key),
  KEY col_varchar_key (col_varchar_key),
  KEY col_date_key (col_date_key),
  KEY col_time_key (col_time_key),
  KEY col_int_key (col_int_key)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
--#
-- source: t/with_non_recursive_bugs.test:179
DROP TABLE d,dd;
--#
-- source: t/with_non_recursive_bugs.test:208
CREATE OR REPLACE VIEW view_d AS SELECT * FROM d;
--#
-- source: t/with_non_recursive_bugs.test:233
CREATE OR REPLACE VIEW view_dd AS SELECT * FROM dd;
--#
-- source: t/with_non_recursive_bugs.test:281
DROP VIEW view_d,view_dd;
--#
-- source: t/with_non_recursive_bugs.test:288
with cte as (select * from t1) (select * from cte);
--#
-- source: t/with_non_recursive_bugs.test:289
with cte as (select * from t1) (select * from cte) ORDER BY i;
--#
-- source: t/with_non_recursive_bugs.test:290
with cte as (select * from t1) (select * from cte) LIMIT 1;
--#
-- source: t/with_non_recursive_bugs.test:292
with cte as (select * from t1) (select * from cte UNION select * from cte);
--#
-- source: t/with_non_recursive_bugs.test:293
with cte as (select * from t1) (select * from cte UNION select * from cte) ORDER BY i;
--#
-- source: t/with_non_recursive_bugs.test:294
with cte as (select * from t1) (select * from cte UNION select * from cte) LIMIT 1;
--#
-- source: t/with_non_recursive_bugs.test:304
CREATE TABLE b (
col_time_key time,
col_int_key int,
col_varchar_key varchar (1),
col_date date,
col_blob blob,
col_datetime_key datetime,
col_date_key date,
col_time time,
col_varchar varchar (1),
col_blob_key blob,
col_datetime datetime,
pk integer auto_increment,
col_int int,
 
key (col_time_key ),
key (col_int_key ),
key (col_varchar_key ),
key (col_datetime_key ),
key (col_date_key ),
key (col_blob_key  (255)),
primary key (pk)) ENGINE=innodb;
--#
-- source: t/with_non_recursive_bugs.test:327
CREATE VIEW view_b AS SELECT * FROM b;
--#
-- source: t/with_non_recursive_bugs.test:329
INSERT /*! IGNORE */ INTO b VALUES  ('2005-05-12 20:15:58.052785', 6, 'h',
'20071120175445.006011', 'fvqjpbenl', '2008-08-28', '2003-08-01', '2009-01-10 04:04:37.053602', 's', 'vqjpbenltgiontlibvmp', '2004-02-19 08:13:58.032936',
NULL, 4) ,  ('20071118112941.009031', 9, 'e', '20080508112705.046045',
'qjpbenltg', '20000122221334.050982', '20020316014521.034828',
'20070409063441.029820', NULL, NULL, '2002-06-23 04:05:27.001486', NULL, 8) ,
 ('20010404150354.016080', NULL, 'm', '2004-05-14 17:28:27.039217', 'jpbenl',
'2004-09-09', '20010228000657.035507', '20030819070327.048648', 'm',
'pbenltgi', '20060303182928.062974', NULL, 6) ,  ('2008-09-24
08:53:22.016827', 5, 'h', '2003-09-01', 'benltgiontlibvm', '2008-02-14 12:17:09.031635', '20030521151251.025342', '2004-04-09 16:10:11.026258', 'f',
'enltgiontlibvmpqr', '2000-11-14 15:22:28.018134', NULL, 8) ,
('20060315071422.004876', 7, 'a', '20020528041154.021479', 'nlt',
'2001-12-10', '2000-08-14', '2009-07-08 20:24:29.025421', 'p', 'ltg',
'2002-12-18 10:27:50.063087', NULL, 7) ,  ('2002-05-27 01:01:59.035319', 7,
'o', '20020415090450.013271', 'tgiontlibv', '2007-05-10 13:54:51.019132',
'2007-02-26', '2003-11-22', 'u', 'g', '2009-06-07', NULL, 0) ,
('20061121170837.015534', 7, 'o', '2009-05-22 06:11:40.033655', 'iontlibvm',
'20010810174929.035591', '2007-06-20', '2009-05-06', 'e', 'ont',
'2008-03-03', NULL, 3) ,  ('2004-07-14 04:47:47.049162', 0, 'f', '2003-11-22 07:50:00.056590', 'ntlibvmp', '2001-02-27', '20080624151301.040796',
'20021208065236.045936', 'i', 'tli', '20030828030915.046482', NULL, 0) ,
('2003-11-27', 5, 'k', '20070502031945.009253', 'libvmp',
'20090519072058.040435', '2006-01-15', '2006-09-02', 't', 'ibvmpqr',
'2002-09-26 20:33:21.025782', NULL, NULL) ,  ('20020801190408.035296', 3,
'd', '2008-03-10', 'bvmpqrj', '20000404232830.043738',
'20080104131505.048837', '2008-03-21 14:47:29.005926', 'e', 'vmpqrjqqtervh',
'20070213100707.011219', NULL, NULL);
--#
-- source: t/with_non_recursive_bugs.test:355
CREATE TABLE d (
col_blob blob,
col_date_key date,
col_varchar_key varchar (1),
col_int int,
pk integer auto_increment,
col_int_key int,
col_time time,
col_varchar varchar (1),
col_date date,
col_datetime datetime,
col_blob_key blob,
col_datetime_key datetime,
col_time_key time,
 
key (col_date_key ),
key (col_varchar_key ),
primary key (pk),
key (col_int_key ),
key (col_blob_key  (255)),
key (col_datetime_key ),
key (col_time_key )) ENGINE=innodb;
--#
-- source: t/with_non_recursive_bugs.test:378
CREATE VIEW view_d AS SELECT * FROM d;
--#
-- source: t/with_non_recursive_bugs.test:380
INSERT /*! IGNORE */ INTO d VALUES  ('vjhnsz', '2009-01-07 14:35:19.020132',
'l', 3, NULL, 3, '20000326113108.015501', 'r', '20010401050329.035127',
'20011113143139.064960', 'jhnszaxsayy', '20070118125355.047410',
'20090428164254.028210') ,  ('hnszaxs', '2008-08-27 11:54:15.047662', 'j', 4,
NULL, 0, '20010202135929.024155', 'v', '2007-08-16', '2005-04-09',
'nszaxsayy', '20080516080723.016240', '2007-01-17') ,  (NULL, '2003-09-24 00:21:21.031671', 'b', 9, NULL, 1, '20031103023944.058953', 'j',
'2003-03-13', '20060501024312.007597', 'szaxsayyl', '20081027124453.006858',
'2002-08-06') ,  ('zaxsayylmwcxvckkurpm', '20031022235229.001956', 'n', 5,
NULL, 1, '2004-07-27 08:04:56.058948', 't', '20050807070334.035272',
'2007-06-11', NULL, '20060923090920.011086', '20030612224409.056295') ,
('axsayy', '2004-01-19', 'n', 9, NULL, 9, '2006-05-14 05:40:33.042253', 'o',
'20041215133725.018148', '2007-04-24 00:00:38.063289', 'xsayylm',
'20010204112339.062692', '2002-02-02 09:29:07.046062') ,
('sayylmwcxvckkurpmkgo', '2006-06-10 22:00:28.042795', 'f', 0, NULL, NULL,
'2005-01-07 15:59:14.020326', 'l', '2001-04-04 04:45:32.007662', '2002-07-05 12:32:06.063122', 'ayylmwcxvckkurpm', '2004-12-05', '20030805231032.036854')
,  ('yylmwcxvckk', '2003-12-08', 'o', NULL, NULL, NULL, '2002-10-10', 'z',
'20060120195105.061469', '2007-12-08 15:45:05.033799', NULL,
'20030127203404.043978', '2006-06-23') ,  ('ylmwcxvckkurpmkg',
'20041116013050.054722', 'e', 9, NULL, 9, '20010118181543.064149', 'a',
'20080922201409.032468', '2001-03-22 08:12:26.049150',
'lmwcxvckkurpmkgousyu', '2009-02-13', '20000224232013.001267') ,  (NULL,
'2009-03-07 11:05:18.000692', 'f', 4, NULL, 2, '2002-09-12 12:18:58.006036',
'v', '2002-06-07 02:13:31.045026', '2008-07-09 07:24:51.028063',
'mwcxvckkurpmkgou', '20021224090830.002338', '2006-04-18 07:30:48.043718') ,
('wcxvckkur', '2004-01-17', 'y', 0, NULL, 1, '2000-05-12 01:48:35.064791',
'x', '20070410164713.053236', '2003-05-23', 'cx', '20010122125247.033418',
'2002-07-21');
--#
-- source: t/with_non_recursive_bugs.test:408
CREATE TABLE cc (
col_date date,
col_int_key int,
col_date_key date,
col_blob blob,
col_varchar_key varchar (1),
col_blob_key blob,
col_datetime_key datetime,
pk integer auto_increment,
col_datetime datetime,
col_varchar varchar (1),
col_int int,
col_time time,
col_time_key time,
 
key (col_int_key ),
key (col_date_key ),
key (col_varchar_key ),
key (col_blob_key  (255)),
key (col_datetime_key ),
primary key (pk),
key (col_time_key )) ENGINE=innodb;
--#
-- source: t/with_non_recursive_bugs.test:431
INSERT /*! IGNORE */ INTO cc VALUES  ('2005-06-10 07:33:22.052469', 8,
'20060110031422.021867', 'dwnqdsnrgazuybhjdahq', 'r', 'wnqdsnrgazuybhjda',
'20050603013634.045108', NULL, '2004-02-11', 'f', 3, '20000705085324.025237',
'2003-04-15 00:38:25.053635') ,  ('2000-10-26 05:14:38.024766', 7,
'20000612214032.039531', 'nqdsnrg', 'c', 'qdsnrgazuy', '2007-05-09', NULL,
'2000-12-15 11:35:37.016508', 'e', 8, '2009-05-06 05:01:24.056192',
'2003-01-23 23:58:06.029416') ,  ('20050504023258.045971', 7, '2008-01-15 02:21:38.039039', 'dsnrgazuybhjda', 'i', 'snrga', '2002-12-13
00:31:57.060608', NULL, '2008-07-24 11:47:14.001612', 'm', 0, '2005-03-05',
'2008-06-19 10:48:38.019334') ,  ('2000-04-15', 3, '20081004053314.044710',
'nrgazuybh', 'f', 'rgazuybhj', '20080306031449.018675', NULL, '2006-10-19',
'k', 7, '20050721191228.013016', '20020624120807.061954') ,  ('2000-12-15 17:47:06.016372', 6, '2006-05-02', 'gazuybhjdahqd', 'p',
'azuybhjdahqdxtgmcoi', '2009-12-20', NULL, '20080527214707.035996', 'b', 9,
'20081205171614.002123', '2005-02-22 01:45:02.001096') ,  ('2006-02-01 17:54:51.014899', 9, '20020314004355.038751', 'zuybhjd', 'x', 'uybhj',
'2004-08-26', NULL, '2000-01-11', 'z', 0, '2002-06-18 04:58:56.042381',
'2009-05-22 14:06:31.037897') ,  ('2008-07-13 11:52:57.026926', 7,
'20020209152856.020954', 'ybhjdahqd', 'v', 'bhjdahqdxtgmcoipfty', '2003-02-04 12:57:47.049387', NULL, '20091024085101.040905', 'a', 6,
'20020728235938.013783', '2000-03-19') ,  ('20090324051451.058328', 5,
'20010823083110.056903', 'hjdahqdxtgmcoip', 'n', 'jdahqdxtgmcoipf',
'20020724124943.026135', NULL, '2000-12-20 05:29:33.011954', 'a', 3,
'2006-09-26', '2005-08-06 23:37:38.032353') ,  ('2006-06-20 18:09:36.056461',
NULL, '20060712223533.053408', 'dahqdxtgmcoipft', 'p', 'ahqdxtgmcoipftyraxg',
'20030312223653.030796', NULL, '20060508204857.062148', 'p', NULL,
'20000425075615.007223', '2000-05-26 17:03:40.000684') ,
('20081110073618.016133', 3, '2000-07-24 16:13:45.058915', 'hqdxtgmc', 's',
NULL, '20001101104313.012643', NULL, '2005-07-09', 'o', 2,
'20040927102407.022307', '20091206042605.020200');
--#
-- source: t/with_non_recursive_bugs.test:484
DROP TABLE b,cc,d;
--#
-- source: t/with_non_recursive_bugs.test:485
DROP VIEW view_d,view_b;
--#
-- source: t/with_non_recursive_bugs.test:491
CREATE TABLE a (
col_int int,
col_date date,
col_time time,
col_time_key time,
col_date_key date,
col_blob blob,
col_varchar varchar (1),
col_datetime datetime,
col_int_key int,
pk integer auto_increment,
col_blob_key blob,
col_datetime_key datetime,
col_varchar_key varchar (1),
key (col_time_key ),
key (col_date_key ),
key (col_int_key ),
primary key (pk),
key (col_blob_key  (255)),
key (col_datetime_key ),
key (col_varchar_key )) ENGINE=innodb;
--#
-- source: t/with_non_recursive_bugs.test:513
CREATE TABLE c (
col_int_key int,
col_datetime datetime,
col_time_key time,
pk integer auto_increment,
col_varchar_key varchar (1),
col_date_key date,
col_blob_key blob,
col_int int,
col_varchar varchar (1),
col_time time,
col_datetime_key datetime,
col_date date,
col_blob blob,
key (col_int_key ),
key (col_time_key ),
primary key (pk),
key (col_varchar_key ),
key (col_date_key ),
key (col_blob_key  (255)),
key (col_datetime_key )) ENGINE=innodb;
--#
-- source: t/with_non_recursive_bugs.test:535
CREATE TABLE d (
col_time_key time,
col_time time,
col_blob blob,
col_datetime_key datetime,
col_varchar varchar (1),
col_int_key int,
col_int int,
col_date_key date,
col_date date,
col_blob_key blob,
col_datetime datetime,
pk integer auto_increment,
col_varchar_key varchar (1),
key (col_time_key ),
key (col_datetime_key ),
key (col_int_key ),
key (col_date_key ),
key (col_blob_key  (255)),
primary key (pk),
key (col_varchar_key )) ENGINE=innodb;
--#
-- source: t/with_non_recursive_bugs.test:582
DROP TABLE c,d,a;
--#
-- source: t/with_non_recursive_bugs.test:590
CREATE TABLE a (
  col_int int(11) DEFAULT NULL,
  col_time_key time DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  col_blob_key blob,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_date date DEFAULT NULL,
  col_blob blob,
  col_varchar varchar(1) DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_time time DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_time_key (col_time_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_varchar_key (col_varchar_key),
  KEY col_int_key (col_int_key),
  KEY col_date_key (col_date_key),
  KEY col_datetime_key (col_datetime_key)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
--#
-- source: t/with_non_recursive_bugs.test:613
CREATE TABLE d (
  col_date date DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_blob_key blob,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_time time DEFAULT NULL,
  col_time_key time DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_blob blob,
  PRIMARY KEY (pk),
  KEY col_date_key (col_date_key),
  KEY col_varchar_key (col_varchar_key),
  KEY col_datetime_key (col_datetime_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_time_key (col_time_key),
  KEY col_int_key (col_int_key)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
--#
-- source: t/with_non_recursive_bugs.test:636
CREATE TABLE bb (
  col_datetime datetime DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_time_key time DEFAULT NULL,
  col_blob blob,
  col_date date DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_blob_key blob,
  col_int_key int(11) DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key),
  KEY col_time_key (col_time_key),
  KEY col_datetime_key (col_datetime_key),
  KEY col_date_key (col_date_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_int_key (col_int_key)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
--#
-- source: t/with_non_recursive_bugs.test:659
INSERT INTO bb VALUES ('2000-03-10
07:59:07','20:09:19',7,'y',1,'00:20:02','byuvlhiviingf','2000-04-06','2002-01-
18 04:14:45','2009-02-13','yu',6,'v'),('2008-09-04
21:14:02','05:11:49',4,'b',2,'16:18:13','uvlhiviingfglqfsrku','2003-10-25','20
01-06-01 00:00:00','2003-03-15','vlhiviin',9,'x'),('2005-04-12
00:00:00','02:17:02',8,'n',3,'00:38:06','lhiv','2004-03-18','2009-09-07
01:11:02','2007-06-22','hiviingfglqfsr',8,'j'),('2008-09-03
00:00:00','23:55:54',7,'i',4,'07:58:47','ivi','2002-08-18','2002-07-04
14:47:00','2005-10-09','viingfglqfsrk',0,'v'),('2005-11-20
00:00:00','22:38:15',3,'w',5,'00:20:01','i','2003-05-13','2008-12-17
18:34:39','2009-12-27','ingfglqfsrkuzymmw',3,'t'),('2000-11-24
18:26:08','15:48:23',8,'e',6,'21:16:41','ng','2000-05-11','2005-11-16
15:25:37','2007-01-25','gfglqfsrkuz',3,'m'),('2000-05-17
00:00:00','00:20:01',2,'h',7,'00:20:09','fglqfsrkuzym','2006-02-07','2009-02-2
4 00:00:00','2007-09-17','glqfsr',1,'a'),('2002-03-14
13:32:30','17:14:34',6,'a',8,'00:20:06','lqfsrkuzymmwno','2004-02-12','2001-01
-16 21:53:44','2002-09-24','qfsrkuzymmwnorrsk',2,'a'),('2009-02-17
18:23:44','11:07:00',6,'q',9,'07:11:35','fsr','2009-01-27','2001-04-11
00:00:00','2000-07-01','srku',4,'w'),('2001-03-22
03:25:45','19:12:08',4,'n',10,'00:20:08','rkuz','2003-08-10','2000-03-27
21:15:52','2002-11-17','ku',7,'m');
--#
-- source: t/with_non_recursive_bugs.test:681
CREATE TABLE cc (
  col_varchar_key varchar(1) DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_blob blob,
  col_datetime datetime DEFAULT NULL,
  col_time_key time DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_date date DEFAULT NULL,
  col_blob_key blob,
  col_datetime_key datetime DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key),
  KEY col_date_key (col_date_key),
  KEY col_int_key (col_int_key),
  KEY col_time_key (col_time_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_datetime_key (col_datetime_key)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
--#
-- source: t/with_non_recursive_bugs.test:704
INSERT INTO cc VALUES ('r','2009-06-19',9,'00:20:01','uzymmwnorr','2000-07-03
03:10:16','17:17:32','f',1,'2007-06-20','zym','2001-10-19
13:28:47',2),('d','2000-12-27',7,'22:21:37','ymmwn','2000-09-05
06:27:09','15:26:21','a',2,'2003-08-19','mmwnorrskzxfni','2002-06-08
06:10:17',5),('e','2009-03-11',4,'08:30:12','mwnorrskzx','2002-05-21
12:10:52','22:59:24','m',3,'2008-12-04','wnorrskzxfn','2009-11-21
10:47:03',4),('b','2003-08-25',1,'22:05:05','norrskzxfniuzodhtf','2006-03-04
02:36:50','21:40:31','k',4,'2000-03-13','orrskzx','2006-12-15
19:28:52',2),('u','2004-01-15',4,'00:20:02','rrskzxfniuzod','2004-04-23
09:09:44','00:49:02','u',5,'2009-12-13','rskzxfniuzodhtfjsf','2007-09-03
17:43:18',1),('v','2003-08-24',2,'02:46:50','skzxfni','2006-11-15
05:02:03','16:16:11','c',6,'2009-12-09','kzxfniuzodhtfj','2004-01-19
00:00:00',4),('j','2000-05-25',1,'00:20:09','zxfniuzodhtfjsfc','2004-07-18
00:00:00','06:15:00','z',7,'2001-11-03','xfniuzodhtfjs','2003-07-22
04:34:51',6),('h','2001-05-12',5,'00:20:05','fniuzodhtfjsfcyq','2008-07-11
19:49:03','21:51:53','w',8,'2008-10-18','ni','2003-02-21
00:00:00',2),('f','2005-09-24',7,'00:20:09','iuzodhtfjsfcyqrkxk','2006-09-27
00:00:00','10:33:36','f',9,'2008-02-19','uzodhtfjsfcyq','2009-10-17
08:43:06',3),('j','2000-05-07',9,'07:16:29','zodhtfjs','2009-09-07
00:00:00','00:20:05','b',10,'2005-11-10','odhtfjs','2009-04-26 00:00:00',0);
--#
-- source: t/with_non_recursive_bugs.test:725
CREATE TABLE dd (
  col_int_key int(11) DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_date date DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_blob blob,
  col_varchar varchar(1) DEFAULT NULL,
  col_blob_key blob,
  col_datetime datetime DEFAULT NULL,
  col_time_key time DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_datetime_key datetime DEFAULT NULL,
  col_time time DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key),
  KEY col_date_key (col_date_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_time_key (col_time_key),
  KEY col_datetime_key (col_datetime_key)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
--#
-- source: t/with_non_recursive_bugs.test:771
DROP TABLE a,d,bb,cc,dd;
--#
-- source: t/with_non_recursive_bugs.test:778
CREATE TABLE aa (
  col_time_key time DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_date date DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_varchar varchar(30) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_blob_key blob,
  col_datetime_key datetime DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  col_varchar_key varchar(30) DEFAULT NULL,
  col_blob blob,
  col_time time DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_time_key (col_time_key),
  KEY col_int_key (col_int_key),
  KEY col_date_key (col_date_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_datetime_key (col_datetime_key),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
--#
-- source: t/with_non_recursive_bugs.test:801
CREATE TABLE b (
  col_varchar_key varchar(30) DEFAULT NULL,
  col_blob blob,
  col_datetime datetime DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_time_key time DEFAULT NULL,
  col_blob_key blob,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_datetime_key datetime DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_varchar varchar(30) DEFAULT NULL,
  col_date date DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key),
  KEY col_date_key (col_date_key),
  KEY col_time_key (col_time_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_datetime_key (col_datetime_key),
  KEY col_int_key (col_int_key),
  KEY test_idx (col_int_key,col_int) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
--#
-- source: t/with_non_recursive_bugs.test:825
CREATE TABLE bb (
  col_varchar_key varchar(30) DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  col_varchar varchar(30) DEFAULT NULL,
  col_blob_key blob,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_time_key time DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_blob blob,
  col_date_key date DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_date date DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_time_key (col_time_key),
  KEY col_datetime_key (col_datetime_key),
  KEY col_date_key (col_date_key),
  KEY col_int_key (col_int_key)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
--#
-- source: t/with_non_recursive_bugs.test:848
CREATE TABLE c (
  col_varchar varchar(30) DEFAULT NULL,
  col_time time DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) DEFAULT NULL,
  col_date date DEFAULT NULL,
  col_blob_key blob,
  col_datetime datetime DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_blob blob,
  col_datetime_key datetime DEFAULT NULL,
  col_varchar_key varchar(30) DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_time_key time DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_date_key (col_date_key),
  KEY col_datetime_key (col_datetime_key),
  KEY col_varchar_key (col_varchar_key),
  KEY col_int_key (col_int_key),
  KEY col_time_key (col_time_key),
  KEY test_idx (pk,col_int_key)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
--#
-- source: t/with_non_recursive_bugs.test:872
CREATE TABLE e (
  col_time_key time DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_blob_key blob,
  col_int_key int(11) DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_blob blob,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_datetime datetime DEFAULT NULL,
  col_varchar varchar(30) DEFAULT NULL,
  col_varchar_key varchar(30) DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_date date DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_time_key (col_time_key),
  KEY col_date_key (col_date_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key),
  KEY col_datetime_key (col_datetime_key),
  KEY test_idx (col_int_key,col_int) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
--#
-- source: t/with_non_recursive_bugs.test:897
CREATE OR REPLACE VIEW view_bb AS SELECT * FROM bb;
--#
-- source: t/with_non_recursive_bugs.test:931
DROP VIEW view_c, view_bb;
--#
-- source: t/with_non_recursive_bugs.test:932
DROP TABLE aa,b,bb,c,e;
--#
-- source: t/with_non_recursive_bugs.test:938
CREATE TABLE E (
col_varchar_key varchar (1),
col_datetime_key datetime,
col_varchar varchar (1),
col_int_key int,
col_time time,
col_time_key time,
col_date_key date,
col_datetime datetime,
col_int int,
col_blob blob,
col_date date,
col_blob_key blob,
pk integer auto_increment,
 
key (col_varchar_key ),
key (col_datetime_key ),
key (col_int_key ),
key (col_time_key ),
key (col_date_key ),
key (col_blob_key  (255)),
primary key (pk)) ENGINE=innodb;
--#
-- source: t/with_non_recursive_bugs.test:979
DROP TABLE E;
--#
-- source: t/with_non_recursive_bugs.test:987
INSERT INTO t1 VALUES(1),(2),(3),(4),(5),(6);
--#
-- source: t/with_non_recursive_bugs.test:994
INSERT INTO t2
 WITH cte AS (SELECT RAND() AS a FROM t1)
 SELECT SUM(c.a) FROM cte c UNION ALL
 SELECT SUM(c2.a) FROM cte c2;
--#
-- source: t/with_non_recursive_bugs.test:999
SELECT * FROM t2 tmp1, t2 tmp2 WHERE tmp1.a<>tmp2.a;
--#
-- source: t/with_non_recursive_bugs.test:1002
INSERT INTO t2
 WITH cte AS (SELECT * FROM t1 WHERE a>3*RAND())
 SELECT SUM(c.a) FROM cte c
 UNION ALL SELECT SUM(c2.a) FROM cte c2;
--#
-- source: t/with_non_recursive_bugs.test:1018
insert into t1 values(2),(3);
--#
-- source: t/with_non_recursive_bugs.test:1020
with t1 as (select * from t1 where a=3) delete from t1;
--#
-- source: t/with_non_recursive_bugs.test:1024
with t1 as (select * from t1 where a=3) update t1 set a=2;
--#
-- source: t/with_non_recursive_bugs.test:1026
with t1 as (select * from t1 where a=3) update t1, t1 as t2 set t1.a=2;
--#
-- source: t/with_non_recursive_bugs.test:1027
with t1 as (select 36 as col from t1 where a=3) select * from t1;
--#
-- source: t/with_non_recursive_bugs.test:1028
insert into t1 with t1 as (select 36 as col from t1) select * from t1;
--#
-- source: t/with_non_recursive_bugs.test:1031
create table t1 with t1 as (select 72 as col from t1) select * from t1;
--#
-- source: t/with_non_recursive_bugs.test:1032
create table t2 with t1 as (select 72 as col from t1) select * from t1;
--#
-- source: t/with_non_recursive_bugs.test:1078
CREATE TABLE t1 (f1 TEXT);
--#
-- source: t/with_non_recursive_bugs.test:1081
WITH cte1 AS (SELECT * FROM t1 UNION SELECT * FROM t1),
     cte2 AS (SELECT COUNT(*) FROM cte1) SELECT * from cte1,cte2;
--#
-- source: t/with_non_recursive_bugs.test:1090
CREATE TABLE parent (
  uuid CHAR(36) NOT NULL PRIMARY KEY
) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
--#
-- source: t/with_non_recursive_bugs.test:1103
CREATE TABLE sub_child(
  uuid CHAR(36) NOT NULL PRIMARY KEY,
  child_uuid CHAR(36) NOT NULL,
  FOREIGN KEY (child_uuid) REFERENCES child (uuid)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
--#
-- source: t/with_non_recursive_bugs.test:1109
INSERT INTO parent VALUES
('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa');
--#
-- source: t/with_non_recursive_bugs.test:1115
INSERT INTO sub_child
SELECT UUID(), c.uuid
FROM child c;
--#
-- source: t/with_non_recursive_bugs.test:1119
WITH ranked_children AS
 (SELECT c.uuid AS child_uuid,
         c.parent_uuid,
         c.created_at,
         ROW_NUMBER() OVER (PARTITION BY c.id ORDER BY c.version DESC) AS rn
  FROM child AS c
  GROUP BY c.uuid
 )
SELECT p.uuid
FROM parent AS p JOIN ranked_children AS all_rc
     ON p.uuid = all_rc.parent_uuid AND all_rc.rn = 1
     JOIN sub_child AS all_sc
     ON all_sc.child_uuid = all_rc.child_uuid
     JOIN ranked_children AS rc
     ON rc.child_uuid = (select rc2.child_uuid
                         from ranked_children AS rc2
                         where p.uuid = rc2.parent_uuid and rc2.rn = 1
                         order by rc2.created_at desc
                         limit 1
                        )
     JOIN sub_child AS sc ON sc.child_uuid = rc.child_uuid
WHERE p.uuid = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa'
GROUP BY p.uuid;
--#
-- source: t/with_non_recursive_bugs.test:1143
DROP TABLE parent, child, sub_child;
--#
-- source: t/with_recursive_bugs.test:7
CREATE TABLE t1(c1 DATETIME, c2 INT, KEY(c1));
--#
-- source: t/with_recursive_bugs.test:10
WITH RECURSIVE cte AS ( SELECT a.c1 AS field1, 0 AS cycle FROM (t1 AS a)
UNION ALL SELECT b.c2 FROM cte AS a JOIN t1 AS b) SELECT * FROM cte;
--#
-- source: t/with_recursive_bugs.test:19
CREATE TABLE A (
  col_date date DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_time_key time DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_blob_key blob,
  col_varchar varchar(1) DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_blob blob,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_datetime_key (col_datetime_key),
  KEY col_time_key (col_time_key),
  KEY col_varchar_key (col_varchar_key),
  KEY col_int_key (col_int_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_date_key (col_date_key)
) DEFAULT CHARSET=latin1;
--#
-- source: t/with_recursive_bugs.test:42
CREATE TABLE AA (
  col_varchar varchar(1) DEFAULT NULL,
  col_date date DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_time_key time DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_time time DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_blob blob,
  col_blob_key blob,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key),
  KEY col_date_key (col_date_key),
  KEY col_datetime_key (col_datetime_key),
  KEY col_time_key (col_time_key),
  KEY col_int_key (col_int_key),
  KEY col_blob_key (col_blob_key(255))
) DEFAULT CHARSET=latin1;
--#
-- source: t/with_recursive_bugs.test:65
CREATE TABLE BB (
  col_date date DEFAULT NULL,
  col_blob_key blob,
  col_time time DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_blob blob,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int_key int(11) DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  col_time_key time DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_varchar_key (col_varchar_key),
  KEY col_int_key (col_int_key),
  KEY col_time_key (col_time_key),
  KEY col_datetime_key (col_datetime_key),
  KEY col_date_key (col_date_key)
) AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
--#
-- source: t/with_recursive_bugs.test:88
CREATE TABLE D (
  col_varchar_key varchar(1) DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  col_time time DEFAULT NULL,
  col_blob blob,
  col_int_key int(11) DEFAULT NULL,
  col_blob_key blob,
  col_varchar varchar(1) DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_date date DEFAULT NULL,
  col_time_key time DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key),
  KEY col_date_key (col_date_key),
  KEY col_int_key (col_int_key),
  KEY col_blob_key (col_blob_key(255)),
  KEY col_datetime_key (col_datetime_key),
  KEY col_time_key (col_time_key)
) DEFAULT CHARSET=latin1;
--#
-- source: t/with_recursive_bugs.test:111
WITH RECURSIVE cte AS (
SELECT    alias1 . `col_blob_key` AS field1, 0 AS cycle
FROM ( BB AS alias1 , ( D AS alias2 , AA AS alias3 ) )
WHERE (
alias1 . pk = 225
OR ( alias1 . col_int_key = 69 AND alias1 . col_blob_key = 'p' )
)
UNION ALL
SELECT t1.pk, t2.cycle
FROM cte AS t2 JOIN A AS t1
WHERE t2.field1 = t1.`col_int_key`
AND t2.cycle =1 ) SELECT  * FROM cte;
--#
-- source: t/with_recursive_bugs.test:124
DROP TABLE IF EXISTS A, AA, BB, D;
--#
-- source: t/with_recursive_bugs.test:133
with recursive cte as (select * from t1 union select * from cte)
 select * from cte;
--#
-- source: t/with_recursive_bugs.test:137
with recursive cte as (select * from t1 where 0 union select * from cte)
 select * from cte;
--#
-- source: t/with_recursive_bugs.test:140
with recursive cte as (select * from t1 where a>3 union select * from cte)
 select * from cte;
--#
-- source: t/with_recursive_bugs.test:150
CREATE TABLE D (col_int INT);
--#
-- source: t/with_recursive_bugs.test:152
CREATE TABLE C (
  col_int2 INT,
  pk INT NOT NULL,
  col_int INT,
  PRIMARY KEY (pk)
);
--#
-- source: t/with_recursive_bugs.test:158
INSERT INTO C VALUES
(7,1,3),(7,2,3),(5,3,4),(1,4,6),(5,5,2),
(5,6,9),(4,7,9),(7,8,3),(3,9,0),(5,10,3);
--#
-- source: t/with_recursive_bugs.test:162
CREATE TABLE BB (
  pk INT NOT NULL,
  col_int INT,
  PRIMARY KEY (pk)
);
--#
-- source: t/with_recursive_bugs.test:167
INSERT INTO BB VALUES (1,0),(2,6),(3,2),(4,5),(5,0);
--#
-- source: t/with_recursive_bugs.test:169
WITH RECURSIVE cte AS (
SELECT alias2 . col_int2 AS field1 FROM
D AS alias1 RIGHT  JOIN
  ( ( C AS alias2 LEFT  JOIN BB AS alias3
      ON (( alias3 . pk = alias2 . col_int ) AND ( alias3 . pk = alias2 . pk ) ) ) )
ON (alias3 . col_int <> alias2 . col_int2 )
HAVING field1 <= 0
UNION
SELECT cte.field1 FROM cte
)
SELECT * FROM cte;
--#
-- source: t/with_recursive_bugs.test:181
DROP TABLE BB,C,D;
--#
-- source: t/with_recursive_bugs.test:189
WITH RECURSIVE cte AS
 (SELECT 1 AS n UNION SELECT n+1 FROM cte WHERE n<3)
SELECT * FROM cte;
--#
-- source: t/with_recursive_bugs.test:193
WITH RECURSIVE cte AS
 (SELECT 1 AS n UNION ALL SELECT n+1 FROM cte WHERE n<3)
SELECT * FROM cte;
--#
-- source: t/with_recursive_bugs.test:258
WITH RECURSIVE cte1 AS
(
  SELECT 1 FROM t1
  UNION ALL
  SELECT 2 FROM cte1 WHERE FALSE
)
SELECT * FROM cte1;
--#
-- source: t/with_recursive_bugs.test:273
WITH RECURSIVE
        tran(batch_uid, guid, type, trantime, refguid) AS (
          SELECT 549285, 'W5PT9A5F3D2WF57', 13, '2023-04-07 09:19:04', NULL
          UNION ALL
          SELECT 549286, 'W5PTVYU84715VJ7', 13, '2023-04-07 09:31:20', 'W5PT9A5F3D2WF57'
        )
        ,t(init_dataset, batch_uid, guid, type, trantime) AS (
          SELECT TRUE AS init_dataset,
               batch_uid,
               guid,
               type,
               trantime
          FROM tran
          WHERE batch_uid = 549285
          UNION ALL
          SELECT FALSE,
                 wt.batch_uid,
                 wt.guid,
                 wt.type,
                 wt.trantime
          FROM tran wt
               JOIN
               t ts
               ON wt.refguid = ts.guid
          WHERE wt.batch_uid != 549285 AND init_dataset
        )
SELECT t2.count
FROM t
     LEFT JOIN
     ( SELECT type,
              COUNT(*) AS count
       FROM t  
       WHERE batch_uid = 549285
       GROUP BY type
     ) t2 ON t2.type = t.type
;
--#
-- source: t/with_recursive_bugs.test:324
CALL cte_bug();

DROP PROCEDURE cte_bug;

--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1 (a INT PRIMARY KEY);
INSERT INTO t1 VALUES (1), (2), (3);

--echo 
--echo 
--echo 
CREATE VIEW v1 AS
  WITH cte1 AS (SELECT a FROM t1),
       cte2 AS (SELECT 1)
  SELECT * FROM cte1;

SHOW CREATE VIEW v1;
SELECT VIEW_DEFINITION FROM INFORMATION_SCHEMA.VIEWS WHERE TABLE_NAME = 'v1';

--echo 
DROP VIEW v1;
CREATE VIEW v1 AS
  WITH cte1 AS (SELECT a FROM t1),
       cte2 AS (SELECT 1)
  SELECT * FROM cte1;
SELECT * FROM v1;

DROP VIEW v1;

--echo 
--echo 
--echo 
    CREATE VIEW v2 AS
      WITH cte1 AS (SELECT a FROM t1),
           cte2 AS (SELECT 999),
           cte3 AS (SELECT a + 10 AS b FROM t1)
      SELECT * FROM cte1, cte3;

SHOW CREATE VIEW v2;
SELECT VIEW_DEFINITION FROM INFORMATION_SCHEMA.VIEWS WHERE TABLE_NAME = 'v2';

--echo 
--sorted_result
SELECT * FROM v2;

DROP VIEW v2;

--echo 
--echo 
--echo 
CREATE VIEW v3 AS
  WITH cte1 AS (SELECT a FROM t1),
       cte2 AS (SELECT 100),
       cte3 AS (SELECT 200),
       cte4 AS (SELECT a * 2 AS c FROM t1)
  SELECT * FROM cte1, cte4;

SHOW CREATE VIEW v3;
SELECT VIEW_DEFINITION FROM INFORMATION_SCHEMA.VIEWS WHERE TABLE_NAME = 'v3';
--sorted_result
SELECT * FROM v3;

DROP VIEW v3;

--echo 
--echo 
--echo 
CREATE VIEW v4 AS
  WITH cte1 AS (SELECT 1),
       cte2 AS (SELECT 2)
  SELECT a FROM t1;

SHOW CREATE VIEW v4;
SELECT VIEW_DEFINITION FROM INFORMATION_SCHEMA.VIEWS WHERE TABLE_NAME = 'v4';
SELECT * FROM v4;

DROP VIEW v4;

--echo 
--echo 
--echo 
CREATE VIEW v5 AS
  WITH cte1 AS (SELECT 999),
       cte2 AS (SELECT a FROM t1)
  SELECT * FROM cte2;

SHOW CREATE VIEW v5;
SELECT VIEW_DEFINITION FROM INFORMATION_SCHEMA.VIEWS WHERE TABLE_NAME = 'v5';
SELECT * FROM v5;

DROP VIEW v5;


DROP TABLE t1;
--#
-- source: t/with_recursive_closure.test:28
create index idx1 on edges (s);
--#
-- source: t/with_recursive_closure.test:29
create index idx2 on edges (e);
--#
-- source: t/with_recursive_closure.test:34
select * from edges where s=@start_node order by e;
--#
-- source: t/with_recursive_closure.test:39
with recursive closure as
(select @start_node as n union select e from edges, closure where s=closure.n)
select count(*),sum(n),sum(floor(n/20)*(n%20)) from closure;
--#
-- source: t/with_recursive_closure.test:48
with recursive closure as (select @start_node as n union select case when s=closure.n then e else s end from edges, closure where s=closure.n or e=closure.n) select count(*),sum(n),sum(floor(n/20)*(n%20)) from closure;
--#
-- source: t/with_recursive_closure.test:52
with recursive closure as (select @start_node as n union select e from edges, closure where s=closure.n union select s from edges, closure where e=closure.n) select count(*),sum(n),sum(floor(n/20)*(n%20)) from closure;
--#
-- source: t/with_recursive_closure.test:70
drop table edges;
--#
-- source: t/with_recursive_innodb_tmp_table.test:18
with qn as (select * from t1 limit 3) select * from qn;
--#
-- source: t/with_recursive_innodb_tmp_table.test:25
with qn as (select * from t1 limit 3) select * from qn, qn qn1;
--#
-- source: t/with_recursive_innodb_tmp_table.test:30
with recursive qn as (
select 0 as n
union all
select n+1 from qn where n<10)
select * from qn;
--#
-- source: t/with_recursive_innodb_tmp_table.test:39
with recursive qn as (
select 0 as n
union all
select 2*n+2 from qn where n<50
union all
select 2*n+1 from qn where n<50
)
select count(n),max(n) from qn;
--#
-- source: t/with_recursive_innodb_tmp_table.test:77
create table t1 (
  id int primary key,
  col1 varchar(32),
  key index_col1(col1)
);
--#
-- source: t/with_recursive_innodb_tmp_table.test:83
create table t2 (
  id int primary key,
  col1 varchar(32)
);
--#
-- source: t/with_recursive_kill.test:26
with recursive q (num, mark) as (
 select 1, "a"
 union all select 1+num, "b" from q where mark="a"
 union all select 1+num, "a" from q where mark="b"
)
select num from q;
--#
-- source: t/with_recursive_kill.test:58
with recursive q (b) as (select 1 union all select 1+b from q)
select b from q;
--#
-- source: t/wl14965.test:18
SELECT * FROM mysql.procs_priv;
--#
-- source: t/wl14965.test:46
EXPLAIN SELECT * FROM mysql.db WHERE host='' AND user='';
--#
-- source: t/wl14965.test:48
EXPLAIN SELECT * FROM mysql.tables_priv WHERE host='' AND user='';
--#
-- source: t/wl14965.test:50
EXPLAIN SELECT * FROM mysql.columns_priv WHERE host='' AND user='';
--#
-- source: t/wl14965.test:52
EXPLAIN SELECT * FROM mysql.procs_priv WHERE host='' AND user='';
--#
-- source: t/xa_applier_crash_mdl.test:51
CREATE TABLE t1(i TEXT, FULLTEXT INDEX tix (i)) ENGINE=InnoDB;
--#
-- source: t/xa_deadlock_binlog.test:11
CREATE TABLE t1 (c1 INT AUTO_INCREMENT PRIMARY KEY, c2 VARCHAR(5));
--#
-- source: t/xa_deadlock_binlog.test:12
INSERT INTO t1(c2) VALUES("a");
--#
-- source: t/xa_deadlock_binlog.test:13
INSERT INTO t1(c2) VALUES("b");
--#
-- source: t/xa_deadlock_binlog.test:16
SELECT * FROM t1 WHERE c1 = 2 FOR UPDATE;
--#
-- source: t/xa_deadlock_binlog.test:17
UPDATE t1 SET c2 = 'c' WHERE c1 = 2;
--#
-- source: t/xa_deadlock_binlog.test:21
SELECT * FROM t1 WHERE c1 = 1 FOR UPDATE;
--#
-- source: t/xa_deadlock_binlog.test:22
UPDATE t1 SET c2 = 'd' WHERE c1 = 1;
--#
-- source: t/xa_deadlock_binlog.test:36
UPDATE t1 SET c2 = 'e' WHERE c1 = 1;
--#
-- source: t/xa_deadlock_binlog.test:47
UPDATE t1 SET c2 = 'f' WHERE c1 = 2;
--#
-- source: t/xa_debug.test:283
INSERT INTO t1 set i=0;
--#
-- source: t/xa_debug.test:315
CREATE TABLE t1(d VARCHAR(128));
--#
-- source: t/xa_debug.test:318
INSERT INTO t1 VALUES ('I: The first string'), ('I: The second string');
--#
-- source: t/xa_debug.test:330
INSERT INTO t1 VALUES ('II: The first string'), ('II: The second string');
--#
-- source: t/xa_debug.test:340
INSERT INTO t1 VALUES ('III: The first string'), ('III: The second string');
--#
-- source: t/xa_debug.test:350
INSERT INTO t1 VALUES ('IV: The first string'), ('IV: The second string');
--#
-- source: t/xa_debug.test:361
INSERT INTO t1 VALUES ('V: The first string'), ('V: The second string');
--#
-- source: t/xa_default.test:64
INSERT INTO t1 VALUES (40);
--#
-- source: t/xa_default.test:71
COMMIT WORK;
--#
-- source: t/xa_default.test:106
CREATE TABLE t1(a INT, b INT, c VARCHAR(20), PRIMARY KEY(a));
--#
-- source: t/xa_default.test:107
INSERT INTO t1 VALUES (1, 1, 'a');
--#
-- source: t/xa_default.test:108
INSERT INTO t1 VALUES (2, 2, 'b');
--#
-- source: t/xa_default.test:115
UPDATE t1 SET c = 'aa' WHERE a = 1;
--#
-- source: t/xa_default.test:118
UPDATE t1 SET c = 'bb' WHERE a = 2;
--#
-- source: t/xa_default.test:151
SELECT @@autocommit;
--#
-- source: t/xa_default.test:189
INSERT INTO t1
WITH RECURSIVE t(i) AS (
    SELECT 0 AS i UNION ALL
    SELECT i + 1 FROM t WHERE i + 1 < 100
)
SELECT i FROM t;
--#
-- source: t/xa_default.test:200
UPDATE t1 SET a=3 WHERE a=1;
--#
-- source: t/xa_default.test:204
UPDATE t1 SET a=4 WHERE a=2;
--#
-- source: t/xa_default.test:283
CREATE TABLE t1(a INT, b INT, PRIMARY KEY(a));
--#
-- source: t/xa_default.test:288
UPDATE t1 SET b= 3 WHERE a=1;
--#
-- source: t/xa_default.test:292
UPDATE t1 SET b=4 WHERE a=2;
--#
-- source: t/xa_default.test:299
UPDATE t1 SET b=6 WHERE a=2;
--#
-- source: t/xa_default.test:322
SAVEPOINT savep;
--#
-- source: t/xa_default.test:345
UPDATE t1 SET a=1 WHERE a=2;
--#
-- source: t/xa_default.test:378
SELECT a FROM t2 WHERE a=1 FOR SHARE;
--#
-- source: t/xa_default.test:386
SELECT COUNT(*) = 1 FROM information_schema.innodb_trx
  WHERE trx_query = 'SELECT a FROM t1 WHERE a=1 FOR UPDATE' AND
  trx_operation_state = 'starting index read' AND
  trx_state = 'LOCK WAIT';
--#
-- source: t/xa_default.test:393
SELECT a FROM t2 WHERE a=1 FOR UPDATE;
--#
-- source: t/xa_default.test:646
XA START '1', 0x01, 18446744073709551615;
--#
-- source: t/xa_default.test:656
CREATE TABLE asd (a INT);
--#
-- source: t/xa_default.test:658
INSERT INTO asd VALUES (1);
--#
-- source: t/xa_default.test:697
DROP TABLE asd;
--#
-- source: t/xa_default.test:873
CREATE TEMPORARY TABLE temp1(i INT);
--#
-- source: t/xa_default.test:876
INSERT INTO temp1 VALUES (1),(2),(3);
--#
-- source: t/xa_default.test:882
CREATE TEMPORARY TABLE temp2(i INT);
--#
-- source: t/xa_default.test:888
SELECT * FROM temp1;
--#
-- source: t/xa_default.test:910
CREATE TABLE t1(c1 VARCHAR(128));
--#
-- source: t/xa_default.test:917
INSERT INTO t1 VALUES ('Inserted by xa1');
--#
-- source: t/xa_default.test:930
INSERT INTO t1 VALUES ('Inserted by xa2');
--#
-- source: t/xa_default.test:942
INSERT INTO t1 VALUES ('Inserted by xa5');
--#
-- source: t/xa_default.test:956
INSERT INTO t1 VALUES ('Inserted by xa6');
--#
-- source: t/xa_default.test:959
INSERT INTO t1 VALUES ('Inserted after prepare');
--#
-- source: t/xa_default.test:971
INSERT INTO t1 VALUES ('Inserted by xa7');
--#
-- source: t/xa_default.test:976
ALTER TABLE t2 ADD COLUMN j INT;
--#
-- source: t/xa_default.test:977
INSERT INTO t2 VALUES (4,4),(5,5);
--#
-- source: t/xa_default.test:990
INSERT INTO t1 VALUES ('Inserted by xa8');
--#
-- source: t/xa_default.test:995
INSERT INTO t1 VALUES ('Inserted by normal transaction');
--#
-- source: t/xa_default.test:1009
INSERT INTO t1 VALUES ('Inserted by xa10');
--#
-- source: t/xa_default.test:1012
SAVEPOINT s1;
--#
-- source: t/xa_default.test:1013
INSERT INTO t1 VALUES ('Inserted in savepoint s1');
--#
-- source: t/xa_default.test:1014
ROLLBACK TO s1;
--#
-- source: t/xa_default.test:1027
INSERT INTO t1 VALUES ('Inserted by xa11');
--#
-- source: t/xa_default.test:1045
INSERT INTO t1 VALUES ('Inserted by xa3');
--#
-- source: t/xa_default.test:1048
SELECT object_type, object_name, lock_type, lock_duration, lock_status
FROM performance_schema.metadata_locks WHERE object_schema = 'test';
--#
-- source: t/xa_default.test:1069
INSERT INTO t1 VALUES ('Inserted by xa4');
--#
-- source: t/xa_default.test:1095
INSERT INTO t1 VALUES ('Row 1'), ('Row 2');
--#
-- source: t/xa_default.test:1104
SELECT d FROM t1;
--#
-- source: t/xa_default.test:1150
CREATE TABLE t7(i INT);
--#
-- source: t/xa_default.test:1153
INSERT INTO t7 VALUES (1),(2),(3);
--#
-- source: t/xa_default.test:1168
SELECT * FROM t7;
--#
-- source: t/xa_default.test:1173
CREATE TABLE t8(i INT);
--#
-- source: t/xa_default.test:1174
INSERT INTO t8 VALUES (1),(2),(3);
--#
-- source: t/xa_default.test:1177
SELECT * FROM t8;
--#
-- source: t/xa_detach_on_prepare_off.test:17
insert t1 values (10);
--#
-- source: t/xa_detach_on_prepare_off.test:26
insert t1 values (20);
--#
-- source: t/xa_detach_on_prepare_off.test:35
insert t1 values (30);
--#
-- source: t/xa_detach_on_prepare_off.test:57
insert t1 values (40);
--#
-- source: t/xa_detach_on_prepare_off.test:93
xa start 'zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz';
--#
-- source: t/xa_detach_on_prepare_off.test:114
create table t1(a int, b int, c varchar(20), primary key(a)) engine = innodb;
--#
-- source: t/xa_detach_on_prepare_off.test:115
insert into t1 values(1, 1, 'a');
--#
-- source: t/xa_detach_on_prepare_off.test:116
insert into t1 values(2, 2, 'b');
--#
-- source: t/xa_detach_on_prepare_off.test:123
update t1 set c = 'aa' where a = 1;
--#
-- source: t/xa_detach_on_prepare_off.test:126
update t1 set c = 'bb' where a = 2;
--#
-- source: t/xa_detach_on_prepare_off.test:196
CREATE TABLE t1(a INT, KEY(a)) ENGINE=InnoDB;
--#
-- source: t/xa_detach_on_prepare_off.test:297
CREATE TABLE t1(a INT, b INT, PRIMARY KEY(a)) engine=InnoDB;
--#
-- source: t/xa_detach_on_prepare_off.test:336
CREATE TABLE t1 (a INT) engine=InnoDB;
--#
-- source: t/xa_detach_on_prepare_off.test:651
create table asd (a int);
--#
-- source: t/xa_detach_on_prepare_off.test:653
insert into asd values(1);
--#
-- source: t/xa_detach_on_prepare_off.test:691
drop table asd;
--#
-- source: t/xa_mdl_backup.test:8
UPDATE performance_schema.setup_instruments SET ENABLED=1 WHERE name='wait/lock/metadata/sql/mdl';
--#
-- source: t/xa_mdl_backup.test:32
SELECT object_type, object_schema, object_name, lock_type, lock_duration, lock_status FROM performance_schema.metadata_locks WHERE object_schema = 'test';
--#
-- source: t/xa_mdl_backup.test:239
INSERT  INTO t3 VALUES (30);
--#
-- source: t/xa_recovery_errors.test:60
.*Crash recovery failed. Either correct the problem*
.*Can.t init tc log.*
.*Aborting.*;
--#
-- source: t/xa_recovery_errors.test:69
"XAER_ASYNC",
  "XAER_RMERR",
  "XAER_NOTA",
  "XAER_INVAL",
  "XAER_PROTO",
  "XAER_RMFAIL",
  "XAER_DUPID",
  "XAER_OUTSIDE"
];
--#
-- source: t/xml.test:4
SELECT extractValue(@xml,'/a');
--#
-- source: t/xml.test:5
SELECT extractValue(@xml,'/a/b');
--#
-- source: t/xml.test:6
SELECT extractValue(@xml,'/a/b/c');
--#
-- source: t/xml.test:7
SELECT extractValue(@xml,'/a/@aa1');
--#
-- source: t/xml.test:8
SELECT extractValue(@xml,'/a/@aa2');
--#
-- source: t/xml.test:9
SELECT extractValue(@xml,'/a/@*');
--#
-- source: t/xml.test:10
SELECT extractValue(@xml,'//@ba1');
--#
-- source: t/xml.test:12
SELECT extractValue(@xml,'//a');
--#
-- source: t/xml.test:13
SELECT extractValue(@xml,'//b');
--#
-- source: t/xml.test:14
SELECT extractValue(@xml,'//c');
--#
-- source: t/xml.test:15
SELECT extractValue(@xml,'/a//b');
--#
-- source: t/xml.test:16
SELECT extractValue(@xml,'/a//c');
--#
-- source: t/xml.test:17
SELECT extractValue(@xml,'//*');
--#
-- source: t/xml.test:18
SELECT extractValue(@xml,'/a//*');
--#
-- source: t/xml.test:19
SELECT extractValue(@xml,'/./a');
--#
-- source: t/xml.test:20
SELECT extractValue(@xml,'/a/b/.');
--#
-- source: t/xml.test:21
SELECT extractValue(@xml,'/a/b/..');
--#
-- source: t/xml.test:22
SELECT extractValue(@xml,'/a/b/../@aa1');
--#
-- source: t/xml.test:23
SELECT extractValue(@xml,'/*');
--#
-- source: t/xml.test:24
SELECT extractValue(@xml,'/*/*');
--#
-- source: t/xml.test:25
SELECT extractValue(@xml,'/*/*/*');
--#
-- source: t/xml.test:27
SELECT extractValue(@xml,'/a/child::*');
--#
-- source: t/xml.test:28
SELECT extractValue(@xml,'/a/self::*');
--#
-- source: t/xml.test:29
SELECT extractValue(@xml,'/a/descendant::*');
--#
-- source: t/xml.test:30
SELECT extractValue(@xml,'/a/descendant-or-self::*');
--#
-- source: t/xml.test:31
SELECT extractValue(@xml,'/a/attribute::*');
--#
-- source: t/xml.test:32
SELECT extractValue(@xml,'/a/b/c/parent::*');
--#
-- source: t/xml.test:33
SELECT extractValue(@xml,'/a/b/c/ancestor::*');
--#
-- source: t/xml.test:34
SELECT extractValue(@xml,'/a/b/c/ancestor-or-self::*');
--#
-- source: t/xml.test:35
SELECT extractValue(@xml,'/descendant-or-self::*');
--#
-- source: t/xml.test:39
SELECT extractValue(@xml,'//@ba');
--#
-- source: t/xml.test:43
SELECT extractValue(@xml,'/a/c');
--#
-- source: t/xml.test:44
SELECT extractValue(@xml,'/a/child::b');
--#
-- source: t/xml.test:45
SELECT extractValue(@xml,'/a/child::c');
--#
-- source: t/xml.test:48
SELECT extractValue(@xml,'/a/b[1]');
--#
-- source: t/xml.test:49
SELECT extractValue(@xml,'/a/b[2]');
--#
-- source: t/xml.test:50
SELECT extractValue(@xml,'/a/c[1]');
--#
-- source: t/xml.test:51
SELECT extractValue(@xml,'/a/c[2]');
--#
-- source: t/xml.test:54
SELECT extractValue(@xml,'/a//@x');
--#
-- source: t/xml.test:55
SELECT extractValue(@xml,'/a//@x[1]');
--#
-- source: t/xml.test:56
SELECT extractValue(@xml,'/a//@x[2]');
--#
-- source: t/xml.test:59
SELECT extractValue(@xml,'//b[1]');
--#
-- source: t/xml.test:60
SELECT extractValue(@xml,'/descendant::b[1]');
--#
-- source: t/xml.test:63
SELECT extractValue(@xml,'/a/b[1+0]');
--#
-- source: t/xml.test:64
SELECT extractValue(@xml,'/a/b[1*1]');
--#
-- source: t/xml.test:65
SELECT extractValue(@xml,'/a/b[--1]');
--#
-- source: t/xml.test:66
SELECT extractValue(@xml,'/a/b[2*1-1]');
--#
-- source: t/xml.test:68
SELECT extractValue(@xml,'/a/b[1+1]');
--#
-- source: t/xml.test:69
SELECT extractValue(@xml,'/a/b[1*2]');
--#
-- source: t/xml.test:70
SELECT extractValue(@xml,'/a/b[--2]');
--#
-- source: t/xml.test:71
SELECT extractValue(@xml,'/a/b[1*(3-1)]');
--#
-- source: t/xml.test:73
SELECT extractValue(@xml,'//*[1=1]');
--#
-- source: t/xml.test:74
SELECT extractValue(@xml,'//*[1!=1]');
--#
-- source: t/xml.test:75
SELECT extractValue(@xml,'//*[1>1]');
--#
-- source: t/xml.test:76
SELECT extractValue(@xml,'//*[2>1]');
--#
-- source: t/xml.test:77
SELECT extractValue(@xml,'//*[1>2]');
--#
-- source: t/xml.test:78
SELECT extractValue(@xml,'//*[1>=1]');
--#
-- source: t/xml.test:79
SELECT extractValue(@xml,'//*[2>=1]');
--#
-- source: t/xml.test:80
SELECT extractValue(@xml,'//*[1>=2]');
--#
-- source: t/xml.test:81
SELECT extractValue(@xml,'//*[1<1]');
--#
-- source: t/xml.test:82
SELECT extractValue(@xml,'//*[2<1]');
--#
-- source: t/xml.test:83
SELECT extractValue(@xml,'//*[1<2]');
--#
-- source: t/xml.test:84
SELECT extractValue(@xml,'//*[1<=1]');
--#
-- source: t/xml.test:85
SELECT extractValue(@xml,'//*[2<=1]');
--#
-- source: t/xml.test:86
SELECT extractValue(@xml,'//*[1<=2]');
--#
-- source: t/xml.test:89
SELECT extractValue(@xml,'/a/b[c="c11"]');
--#
-- source: t/xml.test:90
SELECT extractValue(@xml,'/a/b[c="c21"]');
--#
-- source: t/xml.test:93
SELECT extractValue(@xml,'/a/b[@c="c11"]');
--#
-- source: t/xml.test:94
SELECT extractValue(@xml,'/a/b[@c="c21"]');
--#
-- source: t/xml.test:97
SELECT extractValue(@xml, '/a/b[@c="c11"]/d');
--#
-- source: t/xml.test:98
SELECT extractValue(@xml, '/a/b[@c="c21"]/d');
--#
-- source: t/xml.test:99
SELECT extractValue(@xml, '/a/b[d="d11"]/@c');
--#
-- source: t/xml.test:100
SELECT extractValue(@xml, '/a/b[d="d21"]/@c');
--#
-- source: t/xml.test:101
SELECT extractValue(@xml, '/a[b="b11"]');
--#
-- source: t/xml.test:102
SELECT extractValue(@xml, '/a[b/@c="c11"]');
--#
-- source: t/xml.test:103
SELECT extractValue(@xml, '/a[b/d="d11"]');
--#
-- source: t/xml.test:104
SELECT extractValue(@xml, '/a[/a/b="b11"]');
--#
-- source: t/xml.test:105
SELECT extractValue(@xml, '/a[/a/b/@c="c11"]');
--#
-- source: t/xml.test:106
SELECT extractValue(@xml, '/a[/a/b/d="d11"]');
--#
-- source: t/xml.test:108
SELECT extractValue('<a>a</a>', '/a[false()]');
--#
-- source: t/xml.test:109
SELECT extractValue('<a>a</a>', '/a[true()]');
--#
-- source: t/xml.test:110
SELECT extractValue('<a>a</a>', '/a[not(false())]');
--#
-- source: t/xml.test:111
SELECT extractValue('<a>a</a>', '/a[not(true())]');
--#
-- source: t/xml.test:112
SELECT extractValue('<a>a</a>', '/a[true() and true()]');
--#
-- source: t/xml.test:113
SELECT extractValue('<a>a</a>', '/a[true() and false()]');
--#
-- source: t/xml.test:114
SELECT extractValue('<a>a</a>', '/a[false()and false()]');
--#
-- source: t/xml.test:115
SELECT extractValue('<a>a</a>', '/a[false()and true()]');
--#
-- source: t/xml.test:116
SELECT extractValue('<a>a</a>', '/a[true() or true()]');
--#
-- source: t/xml.test:117
SELECT extractValue('<a>a</a>', '/a[true() or false()]');
--#
-- source: t/xml.test:118
SELECT extractValue('<a>a</a>', '/a[false()or false()]');
--#
-- source: t/xml.test:119
SELECT extractValue('<a>a</a>', '/a[false()or true()]');
--#
-- source: t/xml.test:122
select extractValue(@xml,'/a/b[@c="c"]');
--#
-- source: t/xml.test:123
select extractValue(@xml,'/a/b[@c="d"]');
--#
-- source: t/xml.test:124
select extractValue(@xml,'/a/b[@c="e"]');
--#
-- source: t/xml.test:125
select extractValue(@xml,'/a/b[not(@c="e")]');
--#
-- source: t/xml.test:126
select extractValue(@xml,'/a/b[@c!="e"]');
--#
-- source: t/xml.test:127
select extractValue(@xml,'/a/b[@c="c" or @c="d"]');
--#
-- source: t/xml.test:128
select extractValue(@xml,'/a/b[@c="c" and @c="e"]');
--#
-- source: t/xml.test:131
select extractValue(@xml,'/a/b[@c]');
--#
-- source: t/xml.test:132
select extractValue(@xml,'/a/b[@d]');
--#
-- source: t/xml.test:133
select extractValue(@xml,'/a/b[@e]');
--#
-- source: t/xml.test:134
select extractValue(@xml,'/a/b[not(@c)]');
--#
-- source: t/xml.test:135
select extractValue(@xml,'/a/b[not(@d)]');
--#
-- source: t/xml.test:136
select extractValue(@xml,'/a/b[not(@e)]');
--#
-- source: t/xml.test:138
select extractValue(@xml, '/a/b[boolean(@c) or boolean(@d)]');
--#
-- source: t/xml.test:139
select extractValue(@xml, '/a/b[boolean(@c) or boolean(@e)]');
--#
-- source: t/xml.test:140
select extractValue(@xml, '/a/b[boolean(@d) or boolean(@e)]');
--#
-- source: t/xml.test:141
select extractValue(@xml, '/a/b[boolean(@c) and boolean(@d)]');
--#
-- source: t/xml.test:142
select extractValue(@xml, '/a/b[boolean(@c) and boolean(@e)]');
--#
-- source: t/xml.test:143
select extractValue(@xml, '/a/b[boolean(@d) and boolean(@e)]');
--#
-- source: t/xml.test:145
select extractValue(@xml, '/a/b[@c or @d]');
--#
-- source: t/xml.test:146
select extractValue(@xml, '/a/b[@c or @e]');
--#
-- source: t/xml.test:147
select extractValue(@xml, '/a/b[@d or @e]');
--#
-- source: t/xml.test:148
select extractValue(@xml, '/a/b[@c and @d]');
--#
-- source: t/xml.test:149
select extractValue(@xml, '/a/b[@c and @e]');
--#
-- source: t/xml.test:150
select extractValue(@xml, '/a/b[@d and @e]');
--#
-- source: t/xml.test:153
SELECT extractValue(@xml,'/a/b[@*]');
--#
-- source: t/xml.test:154
SELECT extractValue(@xml,'/a/b[not(@*)]');
--#
-- source: t/xml.test:156
SELECT extractValue('<a>a</a>', '/a[ceiling(3.1)=4]');
--#
-- source: t/xml.test:157
SELECT extractValue('<a>a</a>', '/a[floor(3.1)=3]');
--#
-- source: t/xml.test:158
SELECT extractValue('<a>a</a>', '/a[round(3.1)=3]');
--#
-- source: t/xml.test:159
SELECT extractValue('<a>a</a>', '/a[round(3.8)=4]');
--#
-- source: t/xml.test:161
SELECT extractValue('<a><b>b</b><c>c</c></a>', '/a/b | /a/c');
--#
-- source: t/xml.test:163
select extractValue('<a b="b1" b="b2" b="b3"/>','/a/@b[position()=1]');
--#
-- source: t/xml.test:164
select extractValue('<a b="b1" b="b2" b="b3"/>','/a/@b[position()=2]');
--#
-- source: t/xml.test:165
select extractValue('<a b="b1" b="b2" b="b3"/>','/a/@b[position()=3]');
--#
-- source: t/xml.test:166
select extractValue('<a b="b1" b="b2" b="b3"/>','/a/@b[1=position()]');
--#
-- source: t/xml.test:167
select extractValue('<a b="b1" b="b2" b="b3"/>','/a/@b[2=position()]');
--#
-- source: t/xml.test:168
select extractValue('<a b="b1" b="b2" b="b3"/>','/a/@b[3=position()]');
--#
-- source: t/xml.test:169
select extractValue('<a b="b1" b="b2" b="b3"/>','/a/@b[2>=position()]');
--#
-- source: t/xml.test:170
select extractValue('<a b="b1" b="b2" b="b3"/>','/a/@b[2<=position()]');
--#
-- source: t/xml.test:171
select extractValue('<a b="b1" b="b2" b="b3"/>','/a/@b[position()=3 or position()=2]');
--#
-- source: t/xml.test:173
SELECT extractValue('<a>a<b>a1<c>c1</c></b><b>a2</b></a>','/a/b[count(c)=0]');
--#
-- source: t/xml.test:174
SELECT extractValue('<a>a<b>a1<c>c1</c></b><b>a2</b></a>','/a/b[count(c)=1]');
--#
-- source: t/xml.test:175
select extractValue('<a>a1<b ba="1" ba="2">b1</b><b>b2</b>4</a>','/a/b[sum(@ba)=3]');
--#
-- source: t/xml.test:177
select extractValue('<a><b>b1</b><b>b2</b></a>','/a/b[1]');
--#
-- source: t/xml.test:178
select extractValue('<a><b>b1</b><b>b2</b></a>','/a/b[boolean(1)]');
--#
-- source: t/xml.test:179
select extractValue('<a><b>b1</b><b>b2</b></a>','/a/b[true()]');
--#
-- source: t/xml.test:180
select extractValue('<a><b>b1</b><b>b2</b></a>','/a/b[number(true())]');
--#
-- source: t/xml.test:182
select extractValue('<a>ab</a>','/a[contains("abc","b")]');
--#
-- source: t/xml.test:183
select extractValue('<a>ab</a>','/a[contains(.,"a")]');
--#
-- source: t/xml.test:184
select extractValue('<a>ab</a>','/a[contains(.,"b")]');
--#
-- source: t/xml.test:185
select extractValue('<a>ab</a>','/a[contains(.,"c")]');
--#
-- source: t/xml.test:187
select extractValue('<a b="1">ab</a>','/a[concat(@b,"2")="12"]');
--#
-- source: t/xml.test:190
select extractValue(@xml, '/a/@b[substring(.,2)="1"]');
--#
-- source: t/xml.test:191
select extractValue(@xml, '/a/@b[substring(.,2)="2"]');
--#
-- source: t/xml.test:192
select extractValue(@xml, '/a/@b[substring(.,1,1)="1"]');
--#
-- source: t/xml.test:193
select extractValue(@xml, '/a/@b[substring(.,1,1)="2"]');
--#
-- source: t/xml.test:194
select extractValue(@xml, '/a/@b[substring(.,2,1)="1"]');
--#
-- source: t/xml.test:195
select extractValue(@xml, '/a/@b[substring(.,2,1)="2"]');
--#
-- source: t/xml.test:201
SELECT extractValue(@xml, '/a/b[string-length("x")=1]');
--#
-- source: t/xml.test:202
SELECT extractValue(@xml, '/a/b[string-length("xx")=2]');
--#
-- source: t/xml.test:203
SELECT extractValue(@xml, '/a/b[string-length("xxx")=2]');
--#
-- source: t/xml.test:204
SELECT extractValue(@xml, '/a/b[string-length("x")]');
--#
-- source: t/xml.test:205
SELECT extractValue(@xml, '/a/b[string-length("xx")]');
--#
-- source: t/xml.test:206
SELECT extractValue(@xml, '/a/b[string-length()]');
--#
-- source: t/xml.test:208
SELECT extractValue(@xml, 'string-length()');
--#
-- source: t/xml.test:209
SELECT extractValue(@xml, 'string-length("x")');
--#
-- source: t/xml.test:212
select extractValue(@xml,'/a/@b');
--#
-- source: t/xml.test:213
select extractValue(@xml,'/a/@b[contains(.,"1")]');
--#
-- source: t/xml.test:214
select extractValue(@xml,'/a/@b[contains(.,"1")][contains(.,"2")]');
--#
-- source: t/xml.test:215
select extractValue(@xml,'/a/@b[contains(.,"1")][contains(.,"2")][2]');
--#
-- source: t/xml.test:218
select UpdateXML('<a>a1<b>b1<c>c1</c>b2</b>a2</a>','/a/b/c','+++++++++');
--#
-- source: t/xml.test:219
select UpdateXML('<a>a1<b>b1<c>c1</c>b2</b>a2</a>','/a/b/c','<c1>+++++++++</c1>');
--#
-- source: t/xml.test:220
select UpdateXML('<a>a1<b>b1<c>c1</c>b2</b>a2</a>','/a/b/c','<c1/>');
--#
-- source: t/xml.test:223
select UpdateXML(@xml, '/a/b', '<b>ccc</b>');
--#
-- source: t/xml.test:227
select UpdateXML(@xml, '/a/@aa1', '');
--#
-- source: t/xml.test:228
select UpdateXML(@xml, '/a/@aa1', 'aa3="aa3"');
--#
-- source: t/xml.test:229
select UpdateXML(@xml, '/a/@aa2', '');
--#
-- source: t/xml.test:230
select UpdateXML(@xml, '/a/@aa2', 'aa3="aa3"');
--#
-- source: t/xml.test:231
select UpdateXML(@xml, '/a/b/@bb1', '');
--#
-- source: t/xml.test:232
select UpdateXML(@xml, '/a/b/@bb1', 'bb3="bb3"');
--#
-- source: t/xml.test:233
select UpdateXML(@xml, '/a/b/@bb2', '');
--#
-- source: t/xml.test:234
select UpdateXML(@xml, '/a/b/@bb2', 'bb3="bb3"');
--#
-- source: t/xml.test:239
select updatexml('<div><div><span>1</span><span>2</span></div></div>',
                 '/','<tr><td>1</td><td>2</td></tr>') as upd1;
--#
-- source: t/xml.test:241
select updatexml('', '/', '') as upd2;
--#
-- source: t/xml.test:247
select extractvalue(@xml,'order/clerk');
--#
-- source: t/xml.test:248
select extractvalue(@xml,'/order/clerk');
--#
-- source: t/xml.test:253
select extractvalue('<a><b>B</b></a>','/a|/b');
--#
-- source: t/xml.test:254
select extractvalue('<a><b>B</b></a>','/a|b');
--#
-- source: t/xml.test:255
select extractvalue('<a>a<b>B</b></a>','/a|/b');
--#
-- source: t/xml.test:256
select extractvalue('<a>a<b>B</b></a>','/a|b');
--#
-- source: t/xml.test:257
select extractvalue('<a>a<b>B</b></a>','a|/b');
--#
-- source: t/xml.test:263
select extractvalue('<a>A</a>','/<a>');
--#
-- source: t/xml.test:269
select extractvalue('<a><b>b</b><b!>b!</b!></a>','//b!');
--#
-- source: t/xml.test:274
select extractvalue('<a>A<b>B<c>C</c></b></a>','/a/descendant::*');
--#
-- source: t/xml.test:275
select extractvalue('<a>A<b>B<c>C</c></b></a>','/a/self::*');
--#
-- source: t/xml.test:276
select extractvalue('<a>A<b>B<c>C</c></b></a>','/a/descendant-or-self::*');
--#
-- source: t/xml.test:279
select extractvalue('<A_B>A</A_B>','/A_B');
--#
-- source: t/xml.test:284
select extractvalue('<a>A<b>B1</b><b>B2</b></a>','/a/b[position()]');
--#
-- source: t/xml.test:285
select extractvalue('<a>A<b>B1</b><b>B2</b></a>','/a/b[count(.)=last()]');
--#
-- source: t/xml.test:286
select extractvalue('<a>A<b>B1</b><b>B2</b></a>','/a/b[last()]');
--#
-- source: t/xml.test:287
select extractvalue('<a>A<b>B1</b><b>B2</b></a>','/a/b[last()-1]');
--#
-- source: t/xml.test:288
select extractvalue('<a>A<b>B1</b><b>B2</b></a>','/a/b[last()=1]');
--#
-- source: t/xml.test:289
select extractvalue('<a>A<b>B1</b><b>B2</b></a>','/a/b[last()=2]');
--#
-- source: t/xml.test:290
select extractvalue('<a>A<b>B1</b><b>B2</b></a>','/a/b[last()=position()]');
--#
-- source: t/xml.test:291
select extractvalue('<a>A<b>B1</b><b>B2</b></a>','/a/b[count(.)]');
--#
-- source: t/xml.test:292
select extractvalue('<a>A<b>B1</b><b>B2</b></a>','/a/b[count(.)-1]');
--#
-- source: t/xml.test:293
select extractvalue('<a>A<b>B1</b><b>B2</b></a>','/a/b[count(.)=1]');
--#
-- source: t/xml.test:294
select extractvalue('<a>A<b>B1</b><b>B2</b></a>','/a/b[count(.)=2]');
--#
-- source: t/xml.test:295
select extractvalue('<a>A<b>B1</b><b>B2</b></a>','/a/b[count(.)=position()]');
--#
-- source: t/xml.test:299
select extractvalue('<a>Jack</a>','/a[contains(../a,"J")]');
--#
-- source: t/xml.test:300
select extractvalue('<a>Jack</a>','/a[contains(../a,"j")]');
--#
-- source: t/xml.test:303
select extractvalue('<a>Jack</a>','/a[contains(../a,"j")]' collate latin1_bin);
--#
-- source: t/xml.test:304
select extractvalue('<a>Jack</a>' collate latin1_bin,'/a[contains(../a,"j")]');
--#
-- source: t/xml.test:311
select ExtractValue('<tag1><![CDATA[test]]></tag1>','/tag1');
--#
-- source: t/xml.test:316
select ExtractValue('0123456789AB<![CDATA[','/');
--#
-- source: t/xml.test:322
select extractValue('<a>a','/a');
--#
-- source: t/xml.test:323
select extractValue('<a>a<','/a');
--#
-- source: t/xml.test:324
select extractValue('<a>a</','/a');
--#
-- source: t/xml.test:325
select extractValue('<a>a</a','/a');
--#
-- source: t/xml.test:326
select extractValue('<a>a</a></b>','/a');
--#
-- source: t/xml.test:327
select extractValue('<a b=>a</a>','/a');
--#
-- source: t/xml.test:334
select extractValue('<e>1</e>','position()');
--#
-- source: t/xml.test:336
select extractValue('<e>1</e>','last()');
--#
-- source: t/xml.test:344
select extractValue('<e><a>1</a></e>','/e/');
--#
-- source: suite/audit_null/t/authentication_abort.test:33
'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                          'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                          'MYSQL_AUDIT_GENERAL_LOG;;;'
                                          'MYSQL_AUDIT_QUERY_START;sql_command_id="84";;'
                                          'MYSQL_AUDIT_QUERY_STATUS_END;sql_command_id="84";;'
                                          'MYSQL_AUDIT_GENERAL_RESULT;;;'
                                          'MYSQL_AUDIT_GENERAL_STATUS;;;'
                                          'MYSQL_AUDIT_COMMAND_END;command_id="$command_id";';
--#
-- source: suite/audit_null/t/authentication_abort.test:42
SELECT @@null_audit_event_order_check;
--#
-- source: suite/audit_null/t/authentication_abort.test:53
'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                          'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                          'MYSQL_AUDIT_GENERAL_LOG;;;'
                                          'MYSQL_AUDIT_QUERY_START;sql_command_id="134";;'
                                          'MYSQL_AUDIT_AUTHENTICATION_CREDENTIAL_CHANGE;;ABORT_RET';
--#
-- source: suite/audit_null/t/authentication_abort.test:69
'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                          'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                          'MYSQL_AUDIT_GENERAL_LOG;;;'
                                          'MYSQL_AUDIT_QUERY_START;sql_command_id="86";;'
                                          'MYSQL_AUDIT_AUTHENTICATION_AUTHID_RENAME;;ABORT_RET';
--#
-- source: suite/audit_null/t/authentication_abort.test:85
'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                          'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                          'MYSQL_AUDIT_GENERAL_LOG;;;'
                                          'MYSQL_AUDIT_QUERY_START;sql_command_id="85";;'
                                          'MYSQL_AUDIT_AUTHENTICATION_AUTHID_DROP;;ABORT_RET';
--#
-- source: suite/audit_null/t/general_error_abort.test:16
SELECT * FROM mysql.non_existing_table;
--#
-- source: suite/audit_null/t/general_error_abort_ps.test:29
CREATE TABLE test.test_table(a INT);
--#
-- source: suite/audit_null/t/general_error_abort_ps.test:31
DROP TABLE test.test_table;
--#
-- source: suite/audit_null/t/message_internal.test:19
SELECT test_audit_api_message_internal();
--#
-- source: suite/audit_null/t/message_user.test:19
SELECT test_audit_api_message_user();
--#
-- source: suite/auth_sec/t/access_credential_control.test:60
select (select plugin from mysql.user where User='Tanjotuser1' and Host='localhost')=@default_plugin;
--#
-- source: suite/auth_sec/t/access_credential_control.test:63
select (select plugin from mysql.user where User='Tanjotuser3' and Host='localhost')='sha256_password';
--#
-- source: suite/auth_sec/t/access_credential_control.test:138
select user(), current_user();
--#
-- source: suite/auth_sec/t/access_credential_control.test:209
select (select plugin from mysql.user where User='user1' and Host='localhost')=@default_plugin;
--#
-- source: suite/auth_sec/t/access_credential_control.test:212
select (select plugin from mysql.user where User='user3' and Host='localhost')='sha256_password';
--#
-- source: suite/auth_sec/t/access_credential_control.test:295
select plugin from mysql.user where user='Tanjotuser1' and host='localhost';
--#
-- source: suite/auth_sec/t/access_credential_control.test:300
select plugin from mysql.user where user='Tanjotuser3' and host='localhost';
--#
-- source: suite/auth_sec/t/access_credential_control.test:689
UPDATE IGNORE mysql.user SET Authentication_string='*0D3CED9BEC10A777AEC23CCC353A8C08A633045E' WHERE User='Tanjotuser3' AND Host='localhost';
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:188
SELECT COUNT(*) FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_admin' AND PROPERTY = 'Current_tls_ca' AND VALUE = @orig_admin_ssl_ca;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:191
SELECT @@global.admin_ssl_ca;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:200
SELECT VALUE FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_admin' AND PROPERTY = 'Current_tls_ca' AND VALUE = 'gizmo';
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:247
SELECT COUNT(*) FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_admin';
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:268
SELECT COUNT(*) FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_admin' AND PROPERTY = 'Current_tls_cert' AND VALUE = @orig_admin_ssl_cert;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:269
SELECT COUNT(*) FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_admin' AND PROPERTY = 'Current_tls_key' AND VALUE = @orig_admin_ssl_key;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:271
SELECT COUNT(*) FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_main' AND PROPERTY = 'Current_tls_ca' AND VALUE = @orig_ssl_ca;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:272
SELECT COUNT(*) FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_main' AND PROPERTY = 'Current_tls_cert' AND VALUE = @orig_ssl_cert;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:273
SELECT COUNT(*) FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_main' AND PROPERTY = 'Current_tls_key' AND VALUE = @orig_ssl_key;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:284
SELECT COUNT(*) FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_admin' AND PROPERTY = 'current_tls_ca' AND VALUE = @orig_admin_ssl_ca;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:285
SELECT COUNT(*) FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_admin' AND PROPERTY = 'current_tls_cert' AND VALUE = @orig_admin_ssl_cert;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:286
SELECT COUNT(*) FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_admin' AND PROPERTY = 'current_tls_key' AND VALUE = @orig_admin_ssl_key;
--#
-- source: suite/auth_sec/t/atomic_alter_roles.test:15
SELECT COUNT(*) FROM mysql.user;
--#
-- source: suite/auth_sec/t/atomic_alter_roles.test:17
SELECT COUNT(*) FROM mysql.default_roles;
--#
-- source: suite/auth_sec/t/atomic_alter_user.test:16
SELECT user, authentication_string FROM mysql.user;
--#
-- source: suite/auth_sec/t/atomic_alter_user.test:48
DELETE FROM mysql.user WHERE user LIKE 'userX';
--#
-- source: suite/auth_sec/t/atomic_alter_user.test:78
SELECT user FROM mysql.user;
--#
-- source: suite/auth_sec/t/atomic_create_role.test:21
SELECT user FROM mysql.user WHERE user LIKE 'user%';
--#
-- source: suite/auth_sec/t/atomic_create_role.test:22
SELECT user FROM mysql.user WHERE user LIKE 'role%';
--#
-- source: suite/auth_sec/t/atomic_create_user.test:70
CREATE TABLE mysql.tmp_user LIKE mysql.user;
--#
-- source: suite/auth_sec/t/atomic_create_user.test:71
INSERT INTO mysql.tmp_user SELECT * FROM mysql.user WHERE user LIKE 'userX';
--#
-- source: suite/auth_sec/t/atomic_create_user.test:72
UPDATE mysql.tmp_user SET user='userW' WHERE user LIKE 'userX';
--#
-- source: suite/auth_sec/t/atomic_create_user.test:73
INSERT INTO mysql.user SELECT * FROM mysql.tmp_user;
--#
-- source: suite/auth_sec/t/atomic_create_user.test:74
DROP TABLE mysql.tmp_user;
--#
-- source: suite/auth_sec/t/atomic_create_user.test:194
SELECT user FROM mysql.default_roles where user LIKE 'user%';
--#
-- source: suite/auth_sec/t/atomic_create_user.test:220
SELECT user FROM mysql.default_roles WHERE user LIKE 'user%';
--#
-- source: suite/auth_sec/t/atomic_drop_user.test:17
SELECT user from mysql.user WHERE user LIKE 'user%';
--#
-- source: suite/auth_sec/t/atomic_drop_user.test:31
DELETE FROM mysql.user WHERE user LIKE 'userY';
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:28
SELECT user, Super_priv FROM mysql.user WHERE user like 'user%';
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:39
UPDATE mysql.user SET plugin="" WHERE user like 'userW';
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:62
UPDATE mysql.user SET plugin="caching_sha2_password" WHERE user like 'userW';
--#
-- source: suite/auth_sec/t/atomic_global_db_proxy_grants.test:138
SELECT user, db, Insert_priv, Select_priv FROM mysql.db WHERE user like 'user%';
--#
-- source: suite/auth_sec/t/atomic_grant_role.test:20
SELECT FROM_USER, TO_USER FROM mysql.role_edges;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:13
SELECT user, authentication_string FROM mysql.user WHERE user like 'user%';
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:40
INSERT INTO mysql.tmp_user SELECT * FROM mysql.user WHERE user LIKE 'userC';
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:41
UPDATE mysql.tmp_user SET user='userZ' WHERE user LIKE 'userC';
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:98
CREATE TABLE mysql.user(dummy INT) ENGINE=MyISAM;
--#
-- source: suite/auth_sec/t/atomic_rename_user.test:112
SELECT user(), current_user();
--#
-- source: suite/auth_sec/t/atomic_revokes.test:100
CREATE TABLE db1.table1(c1 int, c2 int, c3 int);
--#
-- source: suite/auth_sec/t/atomic_revokes.test:165
DROP TABLE db1.table1;
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:18
CREATE TABLE cipher_data.acceptable(ciphers JSON);
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:19
CREATE TABLE cipher_data.blocked(ciphers JSON);
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:46
INSERT INTO cipher_data.acceptable VALUES ('["ECDHE-RSA-AES128-GCM-SHA256",
                                             "ECDHE-RSA-AES256-GCM-SHA384",
                                             "DHE-RSA-AES128-GCM-SHA256",
                                             "DHE-RSA-AES256-GCM-SHA384"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:50
INSERT INTO cipher_data.blocked VALUES ('["ECDHE-RSA-AES128-SHA256",
                                          "ECDHE-RSA-AES256-SHA384",
                                          "DHE-RSA-AES256-SHA256",
                                          "DHE-RSA-AES128-SHA256",
                                          "DHE-RSA-AES128-SHA",
                                          "DHE-RSA-AES256-SHA",
                                          "DHE-RSA-CAMELLIA256-SHA",
                                          "DHE-RSA-CAMELLIA128-SHA",
                                          "AES128-GCM-SHA256",
                                          "AES256-GCM-SHA384",
                                          "AES128-SHA256",
                                          "AES256-SHA256",
                                          "AES128-SHA",
                                          "AES256-SHA",
                                          "CAMELLIA256-SHA",
                                          "CAMELLIA128-SHA",
                                          "AECDH-NULL-SHA",
                                          "ECDHE-RSA-NULL-SHA",
                                          "ECDHE-ECDSA-NULL-SHA",
                                          "GOST94-NULL-GOST94",
                                          "GOST2001-GOST89-GOST89",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "NULL-SHA256",
                                          "NULL-SHA",
                                          "NULL-MD5",
                                          "AECDH-AES256-SHA",
                                          "ADH-AES256-GCM-SHA384",
                                          "ADH-AES256-SHA256",
                                          "ADH-AES256-SHA",
                                          "ADH-CAMELLIA256-SHA256",
                                          "ADH-CAMELLIA256-SHA",
                                          "AECDH-AES128-SHA",
                                          "ADH-AES128-GCM-SHA256",
                                          "ADH-AES128-SHA256",
                                          "ADH-AES128-SHA",
                                          "ADH-CAMELLIA128-SHA256",
                                          "AADH-CAMELLIA128-SHA",
                                          "AECDH-RC4-SHA",
                                          "ADH-RC4-MD5",
                                          "AECDH-DES-CBC3-SHA",
                                          "ADH-DES-CBC3-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-DES-CBC-SHA",
                                          "EXP-DH-DSS-DES-CBC-SHA",
                                          "EXP-DH-RSA-DES-CBC-SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP-KRB5-DES-CBC-SHA",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP-KRB5-RC4-SHA",
                                          "EXP-KRB5-DES-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-MD5",
                                          "EXP-KRB5-RC4-MD5",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "TLS_RSA_EXPORT_WITH_DES40_CBC_SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP1024-DES-CBC-SHA",
                                          "EXP1024-RC4-SHA",
                                          "EXP1024-RC4-MD5",
                                          "EXP1024-RC2-CBC-MD5",
                                          "EXP1024-DHE-DSS-DES-CBC-SHA",
                                          "EXP1024-DHE-DSS-RC4-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-RC2-MD5",
                                          "EDH-RSA-DES-CBC-SHA",
                                          "EDH-DSS-DES-CBC-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "DES-CBC-SHA",
                                          "ADH-RC4-MD5",
                                          "RC4-MD5",
                                          "NULL-MD5",
                                          "ECDHE-RSA-RC4-SHA",
                                          "ECDHE-ECDSA-RC4-SHA",
                                          "AECDH-RC4-SHA",
                                          "ECDH-RSA-RC4-SHA",
                                          "ECDH-ECDSA-RC4-SHA",
                                          "RC4-SHA",
                                          "AECDH-NULL-SHA",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "PSK-AES256-CBC-SHA",
                                          "PSK-AES128-CBC-SHA",
                                          "PSK-3DES-EDE-CBC-SHA",
                                          "PSK-RC4-SHA",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP1024-RC2-CBC-MD5",
                                          "RC2-CBC-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "DH-RSA-AES128-SHA256",
                                          "DH-RSA-AES256-SHA256",
                                          "DH-DSS-AES128-SHA256",
                                          "DH-DSS-AES128-SHA",
                                          "DH-DSS-AES256-SHA",
                                          "DH-DSS-AES256-SHA256",
                                          "DH-RSA-AES128-SHA",
                                          "DH-RSA-AES256-SHA",
                                          "DH-DSS-AES128-GCM-SHA256",
                                          "DH-DSS-AES256-GCM-SHA384",
                                          "DH-RSA-AES128-GCM-SHA256",
                                          "DH-RSA-AES256-GCM-SHA384",
                                          "DH-DSS-DES-CBC3-SHA",
                                          "DH-RSA-DES-CBC3-SHA",
                                          "EDH-DSS-DES-CBC3-SHA",
                                          "EDH-RSA-DES-CBC3-SHA",
                                          "ECDH-RSA-DES-CBC3-SHA",
                                          "ECDH-ECDSA-DES-CBC3-SHA",
                                          "ECDHE-RSA-DES-CBC3-SHA",
                                          "ECDHE-ECDSA-DES-CBC3-SHA",
                                          "DES-CBC3-SHA"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:196
INSERT INTO cipher_data.acceptable VALUES ('["ECDHE-ECDSA-AES128-GCM-SHA256",
                                             "ECDHE-ECDSA-AES256-GCM-SHA384"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:198
INSERT INTO cipher_data.blocked VALUES ('["ECDHE-ECDSA-AES128-SHA256",
                                          "ECDHE-ECDSA-AES256-SHA384",
                                          "ECDHE-ECDSA-AES128-SHA",
                                          "ECDHE-ECDSA-AES256-SHA",
                                          "ECDH-ECDSA-AES128-SHA256",
                                          "ECDH-ECDSA-AES256-SHA384",
                                          "ECDH-ECDSA-AES128-SHA",
                                          "ECDH-ECDSA-AES256-SHA",
                                          "ECDH-ECDSA-AES128-GCM-SHA256",
                                          "ECDH-ECDSA-AES256-GCM-SHA384",
                                          "AECDH-NULL-SHA",
                                          "ECDHE-RSA-NULL-SHA",
                                          "ECDHE-ECDSA-NULL-SHA",
                                          "GOST94-NULL-GOST94",
                                          "GOST2001-GOST89-GOST89",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "NULL-SHA256",
                                          "NULL-SHA",
                                          "NULL-MD5",
                                          "AECDH-AES256-SHA",
                                          "ADH-AES256-GCM-SHA384",
                                          "ADH-AES256-SHA256",
                                          "ADH-AES256-SHA",
                                          "ADH-CAMELLIA256-SHA256",
                                          "ADH-CAMELLIA256-SHA",
                                          "AECDH-AES128-SHA",
                                          "ADH-AES128-GCM-SHA256",
                                          "ADH-AES128-SHA256",
                                          "ADH-AES128-SHA",
                                          "ADH-CAMELLIA128-SHA256",
                                          "AADH-CAMELLIA128-SHA",
                                          "AECDH-RC4-SHA",
                                          "ADH-RC4-MD5",
                                          "AECDH-DES-CBC3-SHA",
                                          "ADH-DES-CBC3-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-DES-CBC-SHA",
                                          "EXP-DH-DSS-DES-CBC-SHA",
                                          "EXP-DH-RSA-DES-CBC-SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP-KRB5-DES-CBC-SHA",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP-KRB5-RC4-SHA",
                                          "EXP-KRB5-DES-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-MD5",
                                          "EXP-KRB5-RC4-MD5",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "TLS_RSA_EXPORT_WITH_DES40_CBC_SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP1024-DES-CBC-SHA",
                                          "EXP1024-RC4-SHA",
                                          "EXP1024-RC4-MD5",
                                          "EXP1024-RC2-CBC-MD5",
                                          "EXP1024-DHE-DSS-DES-CBC-SHA",
                                          "EXP1024-DHE-DSS-RC4-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-RC2-MD5",
                                          "EDH-RSA-DES-CBC-SHA",
                                          "EDH-DSS-DES-CBC-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "DES-CBC-SHA",
                                          "ADH-RC4-MD5",
                                          "RC4-MD5",
                                          "NULL-MD5",
                                          "ECDHE-RSA-RC4-SHA",
                                          "ECDHE-ECDSA-RC4-SHA",
                                          "AECDH-RC4-SHA",
                                          "ECDH-RSA-RC4-SHA",
                                          "ECDH-ECDSA-RC4-SHA",
                                          "RC4-SHA",
                                          "AECDH-NULL-SHA",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "PSK-AES256-CBC-SHA",
                                          "PSK-AES128-CBC-SHA",
                                          "PSK-3DES-EDE-CBC-SHA",
                                          "PSK-RC4-SHA",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP1024-RC2-CBC-MD5",
                                          "RC2-CBC-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "DH-RSA-AES128-SHA256",
                                          "DH-RSA-AES256-SHA256",
                                          "DH-DSS-AES128-SHA256",
                                          "DH-DSS-AES128-SHA",
                                          "DH-DSS-AES256-SHA",
                                          "DH-DSS-AES256-SHA256",
                                          "DH-RSA-AES128-SHA",
                                          "DH-RSA-AES256-SHA",
                                          "DH-DSS-AES128-GCM-SHA256",
                                          "DH-DSS-AES256-GCM-SHA384",
                                          "DH-RSA-AES128-GCM-SHA256",
                                          "DH-RSA-AES256-GCM-SHA384",
                                          "DH-DSS-DES-CBC3-SHA",
                                          "DH-RSA-DES-CBC3-SHA",
                                          "EDH-DSS-DES-CBC3-SHA",
                                          "EDH-RSA-DES-CBC3-SHA",
                                          "ECDH-RSA-DES-CBC3-SHA",
                                          "ECDH-ECDSA-DES-CBC3-SHA",
                                          "ECDHE-RSA-DES-CBC3-SHA",
                                          "ECDHE-ECDSA-DES-CBC3-SHA",
                                          "DES-CBC3-SHA"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv12.test:338
INSERT INTO cipher_data.blocked VALUES ('["ECDH-RSA-AES128-SHA256",
                                          "ECDH-RSA-AES256-SHA384",
                                          "ECDH-RSA-AES128-SHA",
                                          "ECDH-RSA-AES256-SHA",
                                          "ECDH-RSA-AES128-GCM-SHA256",
                                          "ECDH-RSA-AES256-GCM-SHA384",
                                          "AECDH-NULL-SHA",
                                          "ECDHE-RSA-NULL-SHA",
                                          "ECDHE-ECDSA-NULL-SHA",
                                          "GOST94-NULL-GOST94",
                                          "GOST2001-GOST89-GOST89",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "NULL-SHA256",
                                          "NULL-SHA",
                                          "NULL-MD5",
                                          "AECDH-AES256-SHA",
                                          "ADH-AES256-GCM-SHA384",
                                          "ADH-AES256-SHA256",
                                          "ADH-AES256-SHA",
                                          "ADH-CAMELLIA256-SHA256",
                                          "ADH-CAMELLIA256-SHA",
                                          "AECDH-AES128-SHA",
                                          "ADH-AES128-GCM-SHA256",
                                          "ADH-AES128-SHA256",
                                          "ADH-AES128-SHA",
                                          "ADH-CAMELLIA128-SHA256",
                                          "AADH-CAMELLIA128-SHA",
                                          "AECDH-RC4-SHA",
                                          "ADH-RC4-MD5",
                                          "AECDH-DES-CBC3-SHA",
                                          "ADH-DES-CBC3-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-DES-CBC-SHA",
                                          "EXP-DH-DSS-DES-CBC-SHA",
                                          "EXP-DH-RSA-DES-CBC-SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP-KRB5-DES-CBC-SHA",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP-KRB5-RC4-SHA",
                                          "EXP-KRB5-DES-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-MD5",
                                          "EXP-KRB5-RC4-MD5",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "TLS_RSA_EXPORT_WITH_DES40_CBC_SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP1024-DES-CBC-SHA",
                                          "EXP1024-RC4-SHA",
                                          "EXP1024-RC4-MD5",
                                          "EXP1024-RC2-CBC-MD5",
                                          "EXP1024-DHE-DSS-DES-CBC-SHA",
                                          "EXP1024-DHE-DSS-RC4-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-RC2-MD5",
                                          "EDH-RSA-DES-CBC-SHA",
                                          "EDH-DSS-DES-CBC-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "DES-CBC-SHA",
                                          "ADH-RC4-MD5",
                                          "RC4-MD5",
                                          "NULL-MD5",
                                          "ECDHE-RSA-RC4-SHA",
                                          "ECDHE-ECDSA-RC4-SHA",
                                          "AECDH-RC4-SHA",
                                          "ECDH-RSA-RC4-SHA",
                                          "ECDH-ECDSA-RC4-SHA",
                                          "RC4-SHA",
                                          "AECDH-NULL-SHA",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "PSK-AES256-CBC-SHA",
                                          "PSK-AES128-CBC-SHA",
                                          "PSK-3DES-EDE-CBC-SHA",
                                          "PSK-RC4-SHA",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP1024-RC2-CBC-MD5",
                                          "RC2-CBC-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "DH-RSA-AES128-SHA256",
                                          "DH-RSA-AES256-SHA256",
                                          "DH-DSS-AES128-SHA256",
                                          "DH-DSS-AES128-SHA",
                                          "DH-DSS-AES256-SHA",
                                          "DH-DSS-AES256-SHA256",
                                          "DH-RSA-AES128-SHA",
                                          "DH-RSA-AES256-SHA",
                                          "DH-DSS-AES128-GCM-SHA256",
                                          "DH-DSS-AES256-GCM-SHA384",
                                          "DH-RSA-AES128-GCM-SHA256",
                                          "DH-RSA-AES256-GCM-SHA384",
                                          "DH-DSS-DES-CBC3-SHA",
                                          "DH-RSA-DES-CBC3-SHA",
                                          "EDH-DSS-DES-CBC3-SHA",
                                          "EDH-RSA-DES-CBC3-SHA",
                                          "ECDH-RSA-DES-CBC3-SHA",
                                          "ECDH-ECDSA-DES-CBC3-SHA",
                                          "ECDHE-RSA-DES-CBC3-SHA",
                                          "ECDHE-ECDSA-DES-CBC3-SHA",
                                          "DES-CBC3-SHA"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv13.test:47
INSERT INTO cipher_data.acceptable VALUES ('["ECDHE-RSA-AES128-GCM-SHA256",
                                             "ECDHE-RSA-AES256-GCM-SHA384",
                                             "ECDHE-RSA-CHACHA20-POLY1305",
                                             "DHE-RSA-AES128-GCM-SHA256",
                                             "DHE-RSA-AES256-GCM-SHA384",
                                             "DHE-RSA-AES256-CCM",
                                             "DHE-RSA-AES128-CCM",
                                             "DHE-RSA-CHACHA20-POLY1305"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv13.test:55
INSERT INTO cipher_data.blocked VALUES ('["DHE-RSA-AES256-CCM8",
                                          "DHE-RSA-AES128-CCM8",
                                          "ECDHE-RSA-AES128-SHA256",
                                          "ECDHE-RSA-AES256-SHA384",
                                          "DHE-RSA-AES256-SHA256",
                                          "DHE-RSA-AES128-SHA256",
                                          "DHE-RSA-CAMELLIA256-SHA256",
                                          "DHE-RSA-CAMELLIA128-SHA256",
                                          "DHE-RSA-AES128-SHA",
                                          "DHE-RSA-AES256-SHA",
                                          "DHE-RSA-CAMELLIA256-SHA",
                                          "DHE-RSA-CAMELLIA128-SHA",
                                          "AES128-GCM-SHA256",
                                          "AES128-CCM",
                                          "AES128-CCM8",
                                          "AES256-GCM-SHA384",
                                          "AES256-CCM",
                                          "AES256-CCM8",
                                          "AES128-SHA256",
                                          "AES256-SHA256",
                                          "AES128-SHA",
                                          "AES256-SHA",
                                          "CAMELLIA256-SHA",
                                          "CAMELLIA128-SHA",
                                          "AECDH-NULL-SHA",
                                          "ECDHE-RSA-NULL-SHA",
                                          "ECDHE-ECDSA-NULL-SHA",
                                          "GOST94-NULL-GOST94",
                                          "GOST2001-GOST89-GOST89",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "NULL-SHA256",
                                          "NULL-SHA",
                                          "NULL-MD5",
                                          "AECDH-AES256-SHA",
                                          "ADH-AES256-GCM-SHA384",
                                          "ADH-AES256-SHA256",
                                          "ADH-AES256-SHA",
                                          "ADH-CAMELLIA256-SHA256",
                                          "ADH-CAMELLIA256-SHA",
                                          "AECDH-AES128-SHA",
                                          "ADH-AES128-GCM-SHA256",
                                          "ADH-AES128-SHA256",
                                          "ADH-AES128-SHA",
                                          "ADH-CAMELLIA128-SHA256",
                                          "AADH-CAMELLIA128-SHA",
                                          "AECDH-RC4-SHA",
                                          "ADH-RC4-MD5",
                                          "AECDH-DES-CBC3-SHA",
                                          "ADH-DES-CBC3-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-DES-CBC-SHA",
                                          "EXP-DH-DSS-DES-CBC-SHA",
                                          "EXP-DH-RSA-DES-CBC-SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP-KRB5-DES-CBC-SHA",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP-KRB5-RC4-SHA",
                                          "EXP-KRB5-DES-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-MD5",
                                          "EXP-KRB5-RC4-MD5",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "TLS_RSA_EXPORT_WITH_DES40_CBC_SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP1024-DES-CBC-SHA",
                                          "EXP1024-RC4-SHA",
                                          "EXP1024-RC4-MD5",
                                          "EXP1024-RC2-CBC-MD5",
                                          "EXP1024-DHE-DSS-DES-CBC-SHA",
                                          "EXP1024-DHE-DSS-RC4-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-RC2-MD5",
                                          "EDH-RSA-DES-CBC-SHA",
                                          "EDH-DSS-DES-CBC-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "DES-CBC-SHA",
                                          "ADH-RC4-MD5",
                                          "RC4-MD5",
                                          "NULL-MD5",
                                          "ECDHE-RSA-RC4-SHA",
                                          "ECDHE-ECDSA-RC4-SHA",
                                          "AECDH-RC4-SHA",
                                          "ECDH-RSA-RC4-SHA",
                                          "ECDH-ECDSA-RC4-SHA",
                                          "RC4-SHA",
                                          "AECDH-NULL-SHA",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "PSK-AES256-CBC-SHA",
                                          "PSK-AES128-CBC-SHA",
                                          "PSK-3DES-EDE-CBC-SHA",
                                          "PSK-RC4-SHA",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP1024-RC2-CBC-MD5",
                                          "RC2-CBC-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "DH-RSA-AES128-SHA256",
                                          "DH-RSA-AES256-SHA256",
                                          "DH-DSS-AES128-SHA256",
                                          "DH-DSS-AES128-SHA",
                                          "DH-DSS-AES256-SHA",
                                          "DH-DSS-AES256-SHA256",
                                          "DH-RSA-AES128-SHA",
                                          "DH-RSA-AES256-SHA",
                                          "DH-DSS-AES128-GCM-SHA256",
                                          "DH-DSS-AES256-GCM-SHA384",
                                          "DH-RSA-AES128-GCM-SHA256",
                                          "DH-RSA-AES256-GCM-SHA384",
                                          "DH-DSS-DES-CBC3-SHA",
                                          "DH-RSA-DES-CBC3-SHA",
                                          "EDH-DSS-DES-CBC3-SHA",
                                          "EDH-RSA-DES-CBC3-SHA",
                                          "ECDH-RSA-DES-CBC3-SHA",
                                          "ECDH-ECDSA-DES-CBC3-SHA",
                                          "ECDHE-RSA-DES-CBC3-SHA",
                                          "ECDHE-ECDSA-DES-CBC3-SHA",
                                          "DES-CBC3-SHA"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv13.test:193
INSERT INTO cipher_data.acceptable VALUES ('["TLS_AES_128_GCM_SHA256",
                                             "TLS_AES_256_GCM_SHA384",
                                             "TLS_CHACHA20_POLY1305_SHA256",
                                             "TLS_AES_128_CCM_SHA256"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv13.test:197
INSERT INTO cipher_data.blocked VALUES ('["TLS_AES_128_CCM_8_SHA256"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv13.test:224
INSERT INTO cipher_data.acceptable VALUES ('["ECDHE-ECDSA-AES128-GCM-SHA256",
                                             "ECDHE-ECDSA-AES256-GCM-SHA384",
                                             "ECDHE-ECDSA-CHACHA20-POLY1305",
                                             "ECDHE-ECDSA-AES256-CCM",
                                             "ECDHE-ECDSA-AES128-CCM"]');
--#
-- source: suite/auth_sec/t/ciphers_tlsv13.test:229
INSERT INTO cipher_data.blocked VALUES ('["ECDHE-ECDSA-AES256-CCM8",
                                          "ECDHE-ECDSA-AES128-CCM8",
                                          "ECDHE-ECDSA-AES128-SHA256",
                                          "ECDHE-ECDSA-AES256-SHA384",
                                          "ECDHE-ECDSA-AES128-SHA",
                                          "ECDHE-ECDSA-AES256-SHA",
                                          "AECDH-NULL-SHA",
                                          "ECDHE-RSA-NULL-SHA",
                                          "ECDHE-ECDSA-NULL-SHA",
                                          "GOST94-NULL-GOST94",
                                          "GOST2001-GOST89-GOST89",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "NULL-SHA256",
                                          "NULL-SHA",
                                          "NULL-MD5",
                                          "AECDH-AES256-SHA",
                                          "ADH-AES256-GCM-SHA384",
                                          "ADH-AES256-SHA256",
                                          "ADH-AES256-SHA",
                                          "ADH-CAMELLIA256-SHA256",
                                          "ADH-CAMELLIA256-SHA",
                                          "AECDH-AES128-SHA",
                                          "ADH-AES128-GCM-SHA256",
                                          "ADH-AES128-SHA256",
                                          "ADH-AES128-SHA",
                                          "ADH-CAMELLIA128-SHA256",
                                          "AADH-CAMELLIA128-SHA",
                                          "AECDH-RC4-SHA",
                                          "ADH-RC4-MD5",
                                          "AECDH-DES-CBC3-SHA",
                                          "ADH-DES-CBC3-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-DES-CBC-SHA",
                                          "EXP-DH-DSS-DES-CBC-SHA",
                                          "EXP-DH-RSA-DES-CBC-SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP-KRB5-DES-CBC-SHA",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP-KRB5-RC4-SHA",
                                          "EXP-KRB5-DES-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-MD5",
                                          "EXP-KRB5-RC4-MD5",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "TLS_RSA_EXPORT_WITH_DES40_CBC_SHA",
                                          "EXP-EDH-DSS-DES-CBC-SHA",
                                          "EXP-EDH-RSA-DES-CBC-SHA",
                                          "EXP-ADH-RC4-MD5",
                                          "EXP-ADH-DES-CBC-SHA",
                                          "EXP1024-DES-CBC-SHA",
                                          "EXP1024-RC4-SHA",
                                          "EXP1024-RC4-MD5",
                                          "EXP1024-RC2-CBC-MD5",
                                          "EXP1024-DHE-DSS-DES-CBC-SHA",
                                          "EXP1024-DHE-DSS-RC4-SHA",
                                          "EXP-RC4-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-RC2-MD5",
                                          "EDH-RSA-DES-CBC-SHA",
                                          "EDH-DSS-DES-CBC-SHA",
                                          "ADH-DES-CBC-SHA",
                                          "DES-CBC-SHA",
                                          "ADH-RC4-MD5",
                                          "RC4-MD5",
                                          "NULL-MD5",
                                          "ECDHE-RSA-RC4-SHA",
                                          "ECDHE-ECDSA-RC4-SHA",
                                          "AECDH-RC4-SHA",
                                          "ECDH-RSA-RC4-SHA",
                                          "ECDH-ECDSA-RC4-SHA",
                                          "RC4-SHA",
                                          "AECDH-NULL-SHA",
                                          "ECDH-RSA-NULL-SHA",
                                          "ECDH-ECDSA-NULL-SHA",
                                          "PSK-AES256-CBC-SHA",
                                          "PSK-AES128-CBC-SHA",
                                          "PSK-3DES-EDE-CBC-SHA",
                                          "PSK-RC4-SHA",
                                          "EXP-RC2-CBC-MD5",
                                          "EXP-KRB5-RC2-CBC-SHA",
                                          "EXP1024-RC2-CBC-MD5",
                                          "RC2-CBC-MD5",
                                          "EXP-RC2-CBC-MD5",
                                          "DH-RSA-AES128-SHA256",
                                          "DH-RSA-AES256-SHA256",
                                          "DH-DSS-AES128-SHA256",
                                          "DH-DSS-AES128-SHA",
                                          "DH-DSS-AES256-SHA",
                                          "DH-DSS-AES256-SHA256",
                                          "DH-RSA-AES128-SHA",
                                          "DH-RSA-AES256-SHA",
                                          "DH-DSS-AES128-GCM-SHA256",
                                          "DH-DSS-AES256-GCM-SHA384",
                                          "DH-RSA-AES128-GCM-SHA256",
                                          "DH-RSA-AES256-GCM-SHA384",
                                          "DH-DSS-DES-CBC3-SHA",
                                          "DH-RSA-DES-CBC3-SHA",
                                          "EDH-DSS-DES-CBC3-SHA",
                                          "EDH-RSA-DES-CBC3-SHA",
                                          "ECDH-RSA-DES-CBC3-SHA",
                                          "ECDH-ECDSA-DES-CBC3-SHA",
                                          "ECDHE-RSA-DES-CBC3-SHA",
                                          "ECDHE-ECDSA-DES-CBC3-SHA",
                                          "DES-CBC3-SHA"]');
--#
-- source: suite/auth_sec/t/fips_persisted_option.test:24
SELECT @@global.ssl_fips_mode;
--#
-- source: suite/auth_sec/t/flush_privileges.test:22
UPDATE mysql.procs_priv SET Routine_type = '0' WHERE User like 'u31491261';
--#
-- source: suite/auth_sec/t/flush_privileges.test:36
UPDATE mysql.procs_priv SET Routine_type = 'PROCEDURE' WHERE User like 'u31491261';
--#
-- source: suite/auth_sec/t/key_rotation.test:9
ALTER INSTANCE ROTATE BLAH MASTER KEY;
--#
-- source: suite/auth_sec/t/key_value_auth.test:46
select (select plugin from mysql.user where User='Tanjotuser2' and Host='127.0.0.1')=@default_plugin;
--#
-- source: suite/auth_sec/t/key_value_auth.test:107
select (select plugin from mysql.user where User='Tanjotuser1' and Host='localhost')='sha256_password';
--#
-- source: suite/auth_sec/t/key_value_auth.test:110
select (select plugin from mysql.user where User='Tanjotuser2' and Host='127.0.0.1')='sha256_password';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:33
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS ADDITIONAL_PASSWORD_FOR_ARTHURDENT FROM mysql.user
WHERE user LIKE 'arthurdent';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:60
SELECT @additional_password_1 <> @additional_password_2 AS
ADDITIONAL_PASSWORD_CHANGED;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:67
SELECT COUNT(*) AS ADDITIONAL_PASSWORD_FOR_ARTHURDENT FROM mysql.user
WHERE user LIKE 'arthurdent';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:74
SELECT @additional_password_2 = @additional_password_3 AS
ADDITIONAL_PASSWORD_NOT_CHANGED;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:81
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS ADDITONAL_PASSWORD_FOR_MARVINTHEPARANOIDANDROID FROM
mysql.user WHERE user LIKE 'marvintheparanoidandroid';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:106
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS ADDITIONAL_PASSWORD_FOR_ZAPHODBEEBLEBROX FROM
mysql.user WHERE user LIKE 'zaphodbeeblebrox';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:158
SELECT COUNT(JSON_KEYS(mysql.user.user_attributes)) AS
ADDITIONAL_PASSWORD_FOR_ARTHURDENT FROM mysql.user
WHERE user LIKE 'arthurdent';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:162
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS ADDITIONAL_PASSWORD_FOR_ARTHURDENT1 FROM mysql.user
WHERE user LIKE 'arthurdent1';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:189
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS ADDITIONAL_PASSWORD_FOR_U1 FROM mysql.user WHERE user LIKE 'u1';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:192
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS ADDITIONAL_PASSWORD_FOR_U2 FROM mysql.user WHERE user LIKE 'u2';
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:213
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS NO_ADDITIONAL_PASSWORDS FROM mysql.user;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:222
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS TWO_ADDITIONAL_PASSWORDS FROM mysql.user;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:284
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS ZERO_ADDITIONAL_PASSWORDS FROM mysql.user;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:293
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS THREE_ADDITIONAL_PASSWORDS FROM mysql.user;
--#
-- source: suite/auth_sec/t/multiple_passwords_ddl.test:386
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS ONE_ADDITIONAL_PASSWORDS FROM mysql.user;
--#
-- source: suite/auth_sec/t/mysql_no_login.test:11
CREATE TABLE noauthdb.t1 (a INT);
--#
-- source: suite/auth_sec/t/mysql_no_login.test:12
CREATE TABLE noauthdb.t2 (a INT);
--#
-- source: suite/auth_sec/t/mysql_no_login.test:13
INSERT INTO noauthdb.t1 VALUES (1), (2);
--#
-- source: suite/auth_sec/t/mysql_no_login.test:14
INSERT INTO noauthdb.t2 VALUES (3), (4);
--#
-- source: suite/auth_sec/t/mysql_protocol_types.test:149
SELECT argument FROM mysql.general_log where command_type='connect' and user_host not like '%mysql.session%';
--#
-- source: suite/auth_sec/t/mysql_protocol_types.test:153
DROP table test_log;
--#
-- source: suite/auth_sec/t/mysql_protocol_types_windows.test:35
SELECT connection_type FROM performance_schema.threads WHERE processlist_command='Query';
--#
-- source: suite/auth_sec/t/mysql_protocol_types_windows.test:70
SELECT argument FROM mysql.general_log where command_type='connect';
--#
-- source: suite/auth_sec/t/noacl_imply_nonet.test:13
UPDATE t1 SET c1=0;
--#
-- source: suite/auth_sec/t/openssl_cert_generation.test:51
select @@global.auto_generate_certs;
--#
-- source: suite/auth_sec/t/openssl_cert_generation.test:53
select @@global.sha256_password_auto_generate_rsa_keys;
--#
-- source: suite/auth_sec/t/openssl_cert_generation.test:232
SELECT VARIABLE_NAME,VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME IN ('auto_generate_certs', 'ssl_ca', 'ssl_cert', 'ssl_key') ORDER BY 1;
--#
-- source: suite/auth_sec/t/openssl_cert_generation.test:237
SELECT VARIABLE_NAME,VARIABLE_VALUE FROM performance_schema.global_variables
  WHERE VARIABLE_NAME LIKE 'sha256%' ORDER BY 1;
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:92
UPDATE mysql.user SET user_attributes = '{"Restrictions": [{"Database": "mysql", "Privileges": ["SELECT"]}]}' WHERE USER = 'bar';
--#
-- source: suite/auth_sec/t/partial_revokes_add_remove.test:109
UPDATE mysql.user SET user_attributes = '{"Restrictions": [{"Database": "mysql", "Privileges": ["SELECT"]}]}' WHERE USER = 'baz';
--#
-- source: suite/auth_sec/t/partial_revokes_proxy.test:13
CREATE TABLE db1.t1(c1 int);
--#
-- source: suite/auth_sec/t/partial_revokes_proxy.test:14
INSERT INTO db1.t1 VALUES (1), (2), (3);
--#
-- source: suite/auth_sec/t/partial_revokes_proxy.test:65
DROP TABLE db1.t1;
--#
-- source: suite/auth_sec/t/password_expired.test:75
select (select password_expired from mysql.user where User='Tanjotuser3' and Host='localhost')='N';
--#
-- source: suite/auth_sec/t/password_expired.test:133
select (select password_expired from mysql.user where User='Tanjotuser3' and Host='localhost')='Y';
--#
-- source: suite/auth_sec/t/password_expired.test:251
select (select password_expired from mysql.user where User='Tanjotuser1' and Host='localhost')='N';
--#
-- source: suite/auth_sec/t/password_expired.test:282
update mysql.user set password_expired='Y' where User='Tanjotuser1' and Host='localhost';
--#
-- source: suite/auth_sec/t/password_expired.test:284
update mysql.user set password_expired='Y' where User='Tanjotuser3' and Host='localhost';
--#
-- source: suite/auth_sec/t/password_expired.test:546
select (select password_expired from mysql.user where User='Tanjotuser1' and Host='localhost')='Y';
--#
-- source: suite/auth_sec/t/password_expiry.test:15
UPDATE mysql.user SET password_last_changed=DATE_SUB(NOW(), INTERVAL 3 DAY), 
password_lifetime=2 WHERE user='u1';
--#
-- source: suite/auth_sec/t/password_expiry.test:23
SELECT 'Password_Expired_SandBoxMode_Test';
--#
-- source: suite/auth_sec/t/password_expiry.test:25
SELECT 'Normal_Statement_Can_Be_Executed';
--#
-- source: suite/auth_sec/t/password_expiry.test:28
SELECT password_expired FROM mysql.user WHERE user='u1';
--#
-- source: suite/auth_sec/t/password_expiry.test:34
UPDATE mysql.user SET password_last_changed=DATE_SUB(NOW(), INTERVAL 2 DAY), 
password_lifetime=3 WHERE user='u1';
--#
-- source: suite/auth_sec/t/password_expiry.test:48
UPDATE mysql.user SET password_last_changed=DATE_SUB(NOW(), INTERVAL 2 DAY), 
password_lifetime=0 WHERE user='u1';
--#
-- source: suite/auth_sec/t/password_expiry.test:63
UPDATE mysql.user SET password_last_changed=DATE_SUB(NOW(), INTERVAL 3 DAY), 
password_lifetime=null WHERE user='u1';
--#
-- source: suite/auth_sec/t/password_expiry.test:79
UPDATE mysql.user SET password_last_changed=DATE_SUB(NOW(), INTERVAL 2 DAY), 
password_lifetime=null WHERE user='u1';
--#
-- source: suite/auth_sec/t/password_expiry.test:139
UPDATE mysql.user SET password_expired='Y' WHERE user='u1';
--#
-- source: suite/auth_sec/t/password_expiry.test:176
UPDATE mysql.user SET password_last_changed=DATE_SUB(NOW(), INTERVAL 361 DAY), 
password_lifetime=null WHERE user='u1';
--#
-- source: suite/auth_sec/t/password_require_current.test:28
SELECT @@global.password_require_current;
--#
-- source: suite/auth_sec/t/password_require_current.test:173
PASSWORD REQUIRE CURRENT;
--#
-- source: suite/auth_sec/t/password_require_current.test:197
SELECT user, password_require_current FROM mysql.user WHERE USER LIKE 'u%';
--#
-- source: suite/auth_sec/t/password_require_current.test:263
CREATE USER non_priv_usr PASSWORD REQUIRE;
--#
-- source: suite/auth_sec/t/password_require_current.test:266
CREATE USER non_priv_usr PASSWORD REQUIRE PASSWORD EXPIRE DEFAULT;
--#
-- source: suite/auth_sec/t/password_require_current.test:269
CREATE USER non_priv_usr IDENTIFIED BY '123' REPLACE '133';
--#
-- source: suite/auth_sec/t/password_require_current.test:272
ALTER USER user() IDENTIFIED BY 'pwd1' REPLACE;
--#
-- source: suite/auth_sec/t/password_require_current.test:280
ALTER USER user() IDENTIFIED AS '$A$005$THISISACOMBINATIONOFINVALIDSALTANDPASSWORDTHATMUSTNEVERBRBEUSED' replace '' ;
--#
-- source: suite/auth_sec/t/plugin_auth_caching_sha2_password_auto_generate.test:49
select @@global.caching_sha2_password_auto_generate_rsa_keys;
--#
-- source: suite/auth_sec/t/plugin_auth_caching_sha2_password_pbkdf2.test:6
SELECT @@caching_sha2_password_storage_format INTO @saved_value;
--#
-- source: suite/auth_sec/t/random_password.test:7
SELECT @@GLOBAL.generated_random_password_length;
--#
-- source: suite/auth_sec/t/random_password.test:8
SELECT @@SESSION.generated_random_password_length;
--#
-- source: suite/auth_sec/t/random_password.test:20
select current_user;
--#
-- source: suite/auth_sec/t/random_password.test:250
CREATE USER usr IDENTIFIED BY RANDOM;
--#
-- source: suite/auth_sec/t/random_password.test:254
CREATE USER usr IDENTIFIED BY RANDOM PASSWD;
--#
-- source: suite/auth_sec/t/random_password.test:258
CREATE USER usr IDENTIFIED RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:262
CREATE USER usr BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:270
ALTER USER usr IDENTIFIED BY RANDOM;
--#
-- source: suite/auth_sec/t/random_password.test:274
ALTER USER usr IDENTIFIED BY RANDOM PASSWD;
--#
-- source: suite/auth_sec/t/random_password.test:278
ALTER USER usr IDENTIFIED RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:282
ALTER USER usr BY RANDOM PASSWORD;
--#
-- source: suite/auth_sec/t/random_password.test:571
SELECT count(JSON_EXTRACT(mysql.user.user_attributes, '$.additional_password'))
AS ADDITIONAL_PASSWORD_FOR_USR FROM mysql.user WHERE user LIKE 'usr';
--#
-- source: suite/auth_sec/t/random_password.test:597
SELECT @pswd1 <> @pswd2 AS ADDITIONAL_PASSWORD_CHANGED;
--#
-- source: suite/auth_sec/t/random_password.test:619
SELECT COUNT(*) AS ADDITIONAL_PASSWORD_FOR_USR FROM mysql.user
WHERE user LIKE 'usr';
--#
-- source: suite/auth_sec/t/random_password.test:626
SELECT @pswd2 = @pswd3 AS ADDITIONAL_PASSWORD_NOT_CHANGED;
--#
-- source: suite/auth_sec/t/random_password.test:690
select CURRENT_USER();
--#
-- source: suite/auth_sec/t/random_password.test:890
SELECT @@LOCAL.generated_random_password_length;
--#
-- source: suite/auth_sec/t/random_password.test:892
SELECT @@generated_random_password_length;
--#
-- source: suite/auth_sec/t/secure_file_priv_null.test:21
drop table if exists secure_file_priv_test_null;
--#
-- source: suite/auth_sec/t/secure_file_priv_null.test:23
create table secure_file_priv_test_null(c1 int);
--#
-- source: suite/auth_sec/t/secure_file_priv_null.test:24
insert into secure_file_priv_test_null values (1), (2), (3), (4);
--#
-- source: suite/auth_sec/t/secure_file_priv_null.test:29
drop table secure_file_priv_test_null;
--#
-- source: suite/auth_sec/t/server_send_client_plugin.test:10
SELECT user,plugin FROM mysql.user WHERE user='u1' or user='u2';
--#
-- source: suite/auth_sec/t/server_send_client_plugin.test:20
SELECT @@debug,current_user();
--#
-- source: suite/auth_sec/t/skip_grant_protocols_windows.test:26
SELECT CURRENT_USER;
--#
-- source: suite/auth_sec/t/ssl_auto_detect.test:50
SELECT VALUE FROM performance_schema.tls_channel_status WHERE CHANNEL = 'mysql_main' AND PROPERTY = 'Enabled';
--#
-- source: suite/auth_sec/t/status_tls_library_version.test:6
SELECT "PASSED" AS TEST_RESULT FROM performance_schema.global_status
  WHERE VARIABLE_NAME='Tls_library_version' AND LENGTH(VARIABLE_VALUE) > 0;
--#
-- source: suite/auth_sec/t/system_user_priv.test:193
SELECT @@mandatory_roles;
--#
-- source: suite/auth_sec/t/system_user_priv.test:273
CREATE TABLE test.t1 (c1 INT);
--#
-- source: suite/auth_sec/t/system_user_priv.test:275
CREATE TABLE restricted.t1 (c1 int, restricted int);
--#
-- source: suite/auth_sec/t/system_user_priv.test:276
INSERT INTO restricted.t1 VALUES (1,2);
--#
-- source: suite/auth_sec/t/system_user_priv.test:283
SELECT * FROM restricted.t1;
--#
-- source: suite/auth_sec/t/system_user_priv.test:291
SELECT f1(2);
--#
-- source: suite/auth_sec/t/system_user_priv.test:318
INSERT INTO test.t1 VALUES (1);
--#
-- source: suite/auth_sec/t/system_user_priv.test:348
CREATE DEFINER=root@localhost EVENT test.eve1 ON SCHEDULE AT
CURRENT_TIMESTAMP + INTERVAL 2 HOUR
DO BEGIN
  INSERT INTO restricted.t1 VALUES (5,5);
END ;$$
DELIMITER ;$$
connection non_sys_usr_con;
DELIMITER;
--#
-- source: suite/auth_sec/t/system_user_priv.test:357
CREATE DEFINER=root@localhost EVENT test.eve2 ON SCHEDULE AT
CURRENT_TIMESTAMP + INTERVAL 2 SECOND
DO BEGIN
  INSERT INTO restricted.t1 VALUES (5,5);
END ;$$
DELIMITER ;$$
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
ALTER EVENT test.eve1 RENAME TO test.eve2;
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
DROP EVENT test.eve1;
--echo 
connection default;
DROP TRIGGER test.tr1;
DROP PROCEDURE p1;
DROP FUNCTION f1;
DROP DATABASE restricted;
DROP VIEW test.v1;
DROP TABLE test.t1;
DROP EVENT test.eve1;
--echo 
--echo 
--echo 
--echo 
USE test;
CREATE TABLE test.t1 (c1 int, c2 int);
INSERT INTO test.t1 VALUES(1,2);
CREATE USER test_user@localhost;
GRANT sys_role TO test_user@localhost;
GRANT ALL ON test.* TO test_user@localhost;
GRANT EXECUTE ON *.*  TO test_user@localhost;
--echo
--echo 
--echo 
CREATE DEFINER=test_user@localhost PROCEDURE p1() SELECT * FROM test.t1;
SHOW GRANTS FOR test_user@localhost;
connection non_sys_usr_con;
CALL p1();
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
ALTER PROCEDURE test.p1 SQL SECURITY INVOKER;
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
DROP PROCEDURE test.p1;
--echo 
connection default;
CREATE DEFINER=test_user@localhost FUNCTION f1(i INT) RETURNS INT(10) DETERMINISTIC
RETURN i*10;
connection non_sys_usr_con;
SELECT f1(2);
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
ALTER FUNCTION test.f1 SQL SECURITY INVOKER;
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
DROP FUNCTION test.f1;
--echo 
connection default;
CREATE DEFINER=test_user@localhost SQL SECURITY DEFINER VIEW v1 AS
SELECT a.c1 FROM test.t1 as a;
SELECT * FROM v1;
connection non_sys_usr_con;
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
ALTER VIEW v1 AS SELECT a.c1 FROM test.t1 as a;
--error ER_SPECIFIC_ACCESS_DENIED_ERROR
DROP VIEW v1;
--echo
--echo 
connection default;
DELIMITER;
--#
-- source: suite/auth_sec/t/tls_sni.test:20
CREATE TABLE init_connect_log(SNI_VALUE VARCHAR(256) CHARACTER SET latin1);
--#
-- source: suite/auth_sec/t/tls_sni.test:28
SELECT * FROM init_connect_log;
--#
-- source: suite/auth_sec/t/tls_sni.test:29
DELETE FROM init_connect_log;
--#
-- source: suite/auth_sec/t/tls_sni.test:138
DROP TABLE init_connect_log;
--#
-- source: suite/auth_sec/t/user_attributes_column.test:18
SELECT user, user_attributes FROM mysql.user WHERE user = 'foo';
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:13
SELECT @@ssl_cipher INTO @saved_ssl_cipher;
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:14
SELECT @@admin_ssl_cipher INTO @saved_admin_ssl_cipher;
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:15
SELECT @@tls_ciphersuites INTO @saved_tls_ciphersuites;
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:16
SELECT @@admin_tls_ciphersuites INTO @saved_admin_tls_ciphersuites;
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:19
CREATE TABLE cipher_db.ciphers_data(ciphers JSON);
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:27
INSERT INTO cipher_db.ciphers_data VALUES ('["ECDHE-RSA-AES128-GCM-SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:32
INSERT INTO cipher_db.ciphers_data VALUES ('["ECDHE-RSA-AES128-GCM-SHA256",
                                             "ECDHE-RSA-AES256-GCM-SHA384"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:38
INSERT INTO cipher_db.ciphers_data VALUES ('["ECDHE-RSA-AES128-SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:43
INSERT INTO cipher_db.ciphers_data VALUES ('["ECDHE-RSA-AES128-SHA256",
                                             "DHE-RSA-AES256-SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:49
INSERT INTO cipher_db.ciphers_data VALUES ('["ECDHE-RSA-AES128-GCM-SHA256",
                                             "ECDHE-RSA-AES128-SHA256",
                                             "DHE-RSA-AES256-SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:56
INSERT INTO cipher_db.ciphers_data VALUES ('["!ECDHE-RSA-AES128-SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:61
INSERT INTO cipher_db.ciphers_data VALUES ('["!ECDHE-RSA-AES128-GCM-SHA256",
                                             "!ECDHE-RSA-AES256-GCM-SHA384"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:67
INSERT INTO cipher_db.ciphers_data VALUES ('["ECDHE-RSA-AES128-GCM-SHA256",
                                             "!ECDHE-RSA-AES128-SHA256",
                                             "!DHE-RSA-AES256-SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:76
INSERT INTO cipher_db.ciphers_data VALUES ('["TLS_AES_128_GCM_SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:81
INSERT INTO cipher_db.ciphers_data VALUES ('["TLS_AES_128_GCM_SHA256",
                                             "TLS_AES_256_GCM_SHA384"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:87
INSERT INTO cipher_db.ciphers_data VALUES ('["TLS_AES_128_CCM_8_SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:92
INSERT INTO cipher_db.ciphers_data VALUES ('["TLS_AES_128_GCM_SHA256",
                                             "TLS_AES_128_CCM_8_SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:98
INSERT INTO cipher_db.ciphers_data VALUES ('["!TLS_AES_128_CCM_8_SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:103
INSERT INTO cipher_db.ciphers_data VALUES ('["TLS_AES_128_GCM_SHA256",
                                             "TLS_AES_128_CCM_8_SHA256",
                                             "TLS_CHACHA20_POLY1305_SHA256"]');
--#
-- source: suite/auth_sec/t/variables_tlsv13.test:110
INSERT INTO cipher_db.ciphers_data VALUES ('["TLS_AES_128_GCM_SHA256",
                                             "!TLS_AES_128_CCM_8_SHA256"]');
--#
-- source: suite/binlog/t/binlog_atomic_ddl_rollback.test:19
CREATE VIEW v_12 AS SELECT t1.a AS a, t2.a AS b FROM t1,t2;
--#
-- source: suite/binlog/t/binlog_atomic_ddl_rollback.test:22
CREATE TEMPORARY TABLE tmp (a INT) ENGINE=innodb;
--#
-- source: suite/binlog/t/binlog_atomic_ddl_rollback.test:41
DELETE FROM tmp;
--#
-- source: suite/binlog/t/binlog_atomic_ddl_rollback.test:54
DROP VIEW v_12;
--#
-- source: suite/binlog/t/binlog_backup_lock_purge_binary_logs.test:30
CREATE TABLE t1 (c INT);
--#
-- source: suite/binlog/t/binlog_bgc_ticket_manager_stress.test:6
CREATE TABLE t (
  c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  c2 INT,
  c3 DATETIME DEFAULT CURRENT_TIMESTAMP);
--#
-- source: suite/binlog/t/binlog_cache_temp_file_encrypt_cover.test:34
CREATE TABLE t1 (c1 TEXT);
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:41
CREATE TABLE t1(c1 varchar(8192));
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:42
CREATE TABLE t2(c1 varchar(8192));
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:43
CREATE TABLE t3(c1 varchar(8192));
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:54
INSERT INTO t1 VALUES (repeat('a', 2048));
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:57
SAVEPOINT sp1;
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:58
INSERT INTO t2 VALUES (repeat('a', 4096));
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:59
INSERT INTO t3 VALUES (repeat('b', 4096));
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:64
ROLLBACK TO sp1;
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:67
INSERT INTO t1 VALUES (repeat('c', 8192));
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:78
INSERT INTO t1 VALUES (repeat('a', 8192));
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:141
select @@global.binlog_cache_size;
--#
-- source: suite/binlog/t/binlog_cache_write_failure.test:147
INSERT INTO t2 VALUES (repeat('b', 8192));
--#
-- source: suite/binlog/t/binlog_compression_mem_usage.test:34
SELECT @@global.binlog_transaction_compression;
--#
-- source: suite/binlog/t/binlog_compression_mem_usage.test:36
CREATE TABLE t1 (f1 LONGTEXT, b int PRIMARY KEY);
--#
-- source: suite/binlog/t/binlog_compression_perf_schema_recover.test:37
INSERT INTO t1 VALUES (10), (11), (12);
--#
-- source: suite/binlog/t/binlog_compression_size_higher.test:30
CREATE TABLE t1 (id bigint NOT NULL AUTO_INCREMENT PRIMARY KEY,
                 x mediumblob NOT NULL) ENGINE=InnoDB;
--#
-- source: suite/binlog/t/binlog_crash_safe_master_checksum.test:34
CREATE TABLE t1(a LONGBLOB) ENGINE=INNODB;
--#
-- source: suite/binlog/t/binlog_crash_safe_master_checksum.test:44
INSERT INTO t1 (a) VALUES (REPEAT('a',1));
--#
-- source: suite/binlog/t/binlog_crash_safe_master_checksum.test:48
INSERT INTO t1 (a) VALUES (REPEAT('a',2));
--#
-- source: suite/binlog/t/binlog_crash_safe_master_checksum.test:52
INSERT INTO t1 (a) VALUES (REPEAT('a',3));
--#
-- source: suite/binlog/t/binlog_create_drop_temporary_table.test:27
SELECT @@session.binlog_format;
--#
-- source: suite/binlog/t/binlog_create_if_not_exists.test:31
SELECT routine_name FROM information_schema.routines WHERE routine_schema = "test";
--#
-- source: suite/binlog/t/binlog_create_if_not_exists.test:32
SELECT name FROM mysql.func WHERE name = 'metaphon';
--#
-- source: suite/binlog/t/binlog_create_if_not_exists.test:33
SELECT trigger_name FROM information_schema.triggers WHERE trigger_schema = "test";
--#
-- source: suite/binlog/t/binlog_create_if_not_exists.test:34
SELECT table_name FROM information_schema.views WHERE table_schema = "test";
--#
-- source: suite/binlog/t/binlog_delete_and_flush_index.test:71
binlog-b34582.000001
EOF


FLUSH LOGS;
--#
-- source: suite/binlog/t/binlog_dmls_on_tmp_tables_readonly.test:21
DROP TABLE IF EXISTS t1 ;
--#
-- source: suite/binlog/t/binlog_dmls_on_tmp_tables_readonly.test:46
UPDATE t1 SET a=30 WHERE a=10;
--#
-- source: suite/binlog/t/binlog_dmls_on_tmp_tables_readonly.test:48
UPDATE t1 SET a=40 WHERE a=20;
--#
-- source: suite/binlog/t/binlog_dmls_on_tmp_tables_readonly.test:58
INSERT INTO t1 VALUES(50);
--#
-- source: suite/binlog/t/binlog_dmls_on_tmp_tables_readonly.test:64
SELECT @@GLOBAL.READ_ONLY;
--#
-- source: suite/binlog/t/binlog_dmls_on_tmp_tables_readonly.test:74
UPDATE t1 SET a=60 WHERE a=50;
--#
-- source: suite/binlog/t/binlog_drop_if_exists.test:50
DROP TRIGGER IF EXISTS db_bug_13684.tr;
--#
-- source: suite/binlog/t/binlog_drop_if_exists.test:51
DROP VIEW IF EXISTS db_bug_13684.v;
--#
-- source: suite/binlog/t/binlog_drop_if_exists.test:53
DROP TABLE IF EXISTS db_bug_13684.t;
--#
-- source: suite/binlog/t/binlog_drop_if_exists.test:69
CREATE TABLE db_bug_13684.t (a int);
--#
-- source: suite/binlog/t/binlog_drop_if_exists.test:76
CREATE VIEW db_bug_13684.v 
  AS SELECT * FROM db_bug_13684.t;
--#
-- source: suite/binlog/t/binlog_encryption_random_access.test:29
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 TEXT, pos INT);
--#
-- source: suite/binlog/t/binlog_error_action.test:105
CREATE TABLE t1 ( f int );
--#
-- source: suite/binlog/t/binlog_error_action.test:119
CREATE TABLE t2 (f int );
--#
-- source: suite/binlog/t/binlog_error_action.test:408
DROP table t1, t2;
--#
-- source: suite/binlog/t/binlog_foreign_key_parent_table_deleted.test:18
CREATE TABLE t2 (c1 INT PRIMARY KEY, FOREIGN KEY (c1) REFERENCES t1(c1));
--#
-- source: suite/binlog/t/binlog_foreign_key_parent_table_deleted.test:27
DELETE FROM t2 WHERE c1=1;
--#
-- source: suite/binlog/t/binlog_functional_index.test:13
CREATE TABLE t1 (col1 INT, col2 INT NOT NULL, col3 INT, col4 INT, UNIQUE INDEX ((ABS(col2))));
--#
-- source: suite/binlog/t/binlog_functional_index.test:15
INSERT INTO t1 VALUES (1, 2, 3, 4), (2, 3, 4, 5);
--#
-- source: suite/binlog/t/binlog_functional_index.test:16
UPDATE t1 SET col1 = 2 WHERE ABS(col2) = 2;
--#
-- source: suite/binlog/t/binlog_functional_index.test:18
INSERT INTO t1 VALUES (10, 20, 30, 40), (20, 30, 40, 50);
--#
-- source: suite/binlog/t/binlog_functional_index.test:19
UPDATE t1 SET col1 = 20 WHERE ABS(col2) = 20;
--#
-- source: suite/binlog/t/binlog_functional_index.test:21
INSERT INTO t1 VALUES (100, 200, 300, 400), (200, 300, 400, 500);
--#
-- source: suite/binlog/t/binlog_functional_index.test:22
UPDATE t1 SET col1 = 200 WHERE ABS(col2) = 200;
--#
-- source: suite/binlog/t/binlog_functional_index.test:38
CREATE TABLE t1 (
  col1 INT NOT NULL
, col2 INT NOT NULL
, col3 INT NOT NULL
, UNIQUE INDEX idx1 ((ABS(col1))));
--#
-- source: suite/binlog/t/binlog_functional_index.test:43
INSERT INTO t1 VALUES (1, 1, 1);
--#
-- source: suite/binlog/t/binlog_functional_index.test:46
UPDATE t1 SET col2 = 2 WHERE ABS(col1) = 1;
--#
-- source: suite/binlog/t/binlog_functional_index.test:49
UPDATE t1 SET col2 = 3 WHERE ABS(col1) = 1;
--#
-- source: suite/binlog/t/binlog_functional_index.test:52
UPDATE t1 SET col2 = 4 WHERE ABS(col1) = 1;
--#
-- source: suite/binlog/t/binlog_grant.test:85
CREATE TABLE b31869146_db.t1 (a INT);
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:33
CREATE USER user3@localhost BY 'auth_string' WITH 'caching_sha2_password';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:95
password_expired FROM mysql.user WHERE USER='tu2';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:126
x509_issuer,x509_subject FROM mysql.user WHERE USER='u8';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:138
x509_issuer,x509_subject FROM mysql.user WHERE USER='u10';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:188
x509_issuer,x509_subject,max_questions,max_user_connections FROM mysql.user WHERE USER='u18';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:190
x509_issuer,x509_subject,max_questions,max_user_connections FROM mysql.user WHERE USER='u19';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:192
x509_issuer,x509_subject,max_questions,max_user_connections FROM mysql.user WHERE USER='u20';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:194
x509_issuer,x509_subject,max_questions,max_user_connections FROM mysql.user WHERE USER='u22';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:196
x509_issuer,x509_subject,max_questions,max_user_connections FROM mysql.user WHERE USER='u23';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:484
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user
WHERE USER='u15';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:489
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user
WHERE USER='u16';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:494
plugin,password_expired,
password_last_changed,password_lifetime FROM mysql.user
WHERE USER='u17';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:527
plugin,password_expired,max_user_connections,
max_questions,password_last_changed,password_lifetime FROM mysql.user
WHERE USER='u18';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:532
plugin,password_expired,max_user_connections,
max_questions,password_last_changed,password_lifetime FROM mysql.user
WHERE USER='u19';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:537
plugin,password_expired,max_user_connections,
max_questions,password_last_changed,password_lifetime FROM mysql.user
WHERE USER='u20';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:542
plugin,password_expired,max_user_connections,
max_questions,password_last_changed,password_lifetime FROM mysql.user
WHERE USER='u21';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:547
plugin,password_expired,max_user_connections,
max_questions,password_last_changed,password_lifetime FROM mysql.user
WHERE USER='u22';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:552
plugin,password_expired,max_user_connections,
max_questions,password_last_changed,password_lifetime FROM mysql.user
WHERE USER='u23';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:659
ALTER USER USER() IDENTIFIED WITH 'caching_sha2_password';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:799
x509_issuer,x509_subject,max_user_connections,
max_questions,max_updates,max_connections FROM mysql.user WHERE USER='user2';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:831
password_lifetime FROM mysql.user WHERE user='user3';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:838
password_lifetime FROM mysql.user WHERE user='user4';
--#
-- source: suite/binlog/t/binlog_grant_alter_user.test:842
password_lifetime FROM mysql.user WHERE user='user5';
--#
-- source: suite/binlog/t/binlog_group_commit_flush_crash.test:14
CREATE TABLE t1(c1 INT) ENGINE= InnoDB;
--#
-- source: suite/binlog/t/binlog_group_commit_indefinite_wait.test:17
CREATE TABLE t(id INT PRIMARY KEY, v INT NOT NULL) ENGINE INNODB;
--#
-- source: suite/binlog/t/binlog_group_commit_indefinite_wait.test:19
INSERT INTO t VALUES(1, 100), (2, 100), (3, 100), (4, 100);
--#
-- source: suite/binlog/t/binlog_group_commit_indefinite_wait.test:26
UPDATE t set v = v + 100 WHERE id = 1;
--#
-- source: suite/binlog/t/binlog_group_commit_indefinite_wait.test:36
UPDATE t set v = v + 100 WHERE id = 3;
--#
-- source: suite/binlog/t/binlog_group_commit_sync_delay.test:15
CREATE TABLE t1 (c1 INT) Engine=InnoDB;
--#
-- source: suite/binlog/t/binlog_group_commit_sync_delay_error.test:22
CREATE TABLE t(s INT);
--#
-- source: suite/binlog/t/binlog_group_commit_sync_delay_error.test:32
INSERT INTO t VALUES(10);
--#
-- source: suite/binlog/t/binlog_group_commit_sync_no_delay_count.test:16
CREATE TABLE t2 (c1 INT) Engine=InnoDB;
--#
-- source: suite/binlog/t/binlog_incident.test:32
CREATE TABLE t1(c1 INT PRIMARY KEY, data TEXT(30000)) ENGINE=MyIsam;
--#
-- source: suite/binlog/t/binlog_incident_concurrent.test:42
CREATE TABLE t2 (a INT PRIMARY KEY, b VARCHAR(400)) engine=InnoDB;
--#
-- source: suite/binlog/t/binlog_innodb_row.test:11
CREATE TABLE t1 (i int unique) ENGINE=innodb;
--#
-- source: suite/binlog/t/binlog_innodb_row.test:20
update t1 set i = 3 where i < 3;
--#
-- source: suite/binlog/t/binlog_innodb_row.test:35
insert into t1 values (3),(4),(1),(2);
--#
-- source: suite/binlog/t/binlog_innodb_row.test:55
CREATE TABLE t1 ( c1 int , primary key (c1)) ENGINE=InnoDB;
--#
-- source: suite/binlog/t/binlog_innodb_row.test:57
CREATE TEMPORARY TABLE IF NOT EXISTS  t2 LIKE t1;
--#
-- source: suite/binlog/t/binlog_innodb_row.test:69
CREATE TEMPORARY TABLE t1 (c1 int) Engine=InnoDB;
--#
-- source: suite/binlog/t/binlog_innodb_row_myisam.test:13
CREATE TABLE t1(a INT PRIMARY KEY) engine=innodb;
--#
-- source: suite/binlog/t/binlog_innodb_row_myisam.test:14
CREATE TABLE t2(a INT) engine=myisam;
--#
-- source: suite/binlog/t/binlog_innodb_row_myisam.test:19
INSERT IGNORE INTO t1 VALUES (1);
--#
-- source: suite/binlog/t/binlog_innodb_row_myisam.test:25
UPDATE IGNORE t1 SET a=1 WHERE a=2;
--#
-- source: suite/binlog/t/binlog_invisible_columns.test:21
INSERT INTO t1(f1) VALUES (1);
--#
-- source: suite/binlog/t/binlog_invisible_columns.test:22
UPDATE t1 SET f3=10905 WHERE f1 = 1 AND f2 = 10;
--#
-- source: suite/binlog/t/binlog_invisible_columns.test:24
INSERT INTO t1(f1) VALUES (2);
--#
-- source: suite/binlog/t/binlog_invisible_columns.test:25
UPDATE t1 SET f3=10905 WHERE f1 = 2 AND f2 = 10;
--#
-- source: suite/binlog/t/binlog_invisible_columns.test:27
INSERT INTO t1(f1) VALUES (3);
--#
-- source: suite/binlog/t/binlog_invisible_columns.test:28
UPDATE t1 SET f3=10905 WHERE f1 =3 AND f2 = 10;
--#
-- source: suite/binlog/t/binlog_jdv.test:15
CREATE TABLE p_t1 (f1 INT PRIMARY KEY, f2 INT);
--#
-- source: suite/binlog/t/binlog_jdv.test:16
CREATE TABLE p_t2 (f3 INT PRIMARY KEY, f4 INT);
--#
-- source: suite/binlog/t/binlog_jdv.test:136
DROP TABLE p_t1, p_t2;
--#
-- source: suite/binlog/t/binlog_json_mysqlbinlog.test:29
CREATE TABLE t (i INT, j JSON);
--#
-- source: suite/binlog/t/binlog_json_mysqlbinlog.test:31
INSERT INTO t VALUES (1, '{"a" : 1}');
--#
-- source: suite/binlog/t/binlog_json_mysqlbinlog.test:37
UPDATE t SET j = '1' WHERE i = 1;
--#
-- source: suite/binlog/t/binlog_killed.test:18
create table t1 (a int auto_increment, b int, PRIMARY KEY (a)) ENGINE=InnoDB;
--#
-- source: suite/binlog/t/binlog_killed.test:19
create table t2 (a int auto_increment, b int, PRIMARY KEY (a)) ENGINE=MyISAM;
--#
-- source: suite/binlog/t/binlog_killed.test:20
create table t3 (a int auto_increment, b int, PRIMARY KEY (a)) ENGINE=InnoDB;
--#
-- source: suite/binlog/t/binlog_killed.test:45
select count(*) = 1 from information_schema.processlist
  where info like "%insert into t2 values%" and state like 'User lock';
--#
-- source: suite/binlog/t/binlog_killed.test:64
(@a:=load_file("$MYSQLTEST_VARDIR/tmp/kill_query_calling_sp.binlog"))
is not null;
--#
-- source: suite/binlog/t/binlog_killed.test:84
select @result  ;
--#
-- source: suite/binlog/t/binlog_killed.test:89
select RELEASE_LOCK("a");
--#
-- source: suite/binlog/t/binlog_killed.test:106
update t1 set b=11 where a=2;
--#
-- source: suite/binlog/t/binlog_killed.test:130
select * from t1  order by a  ;
--#
-- source: suite/binlog/t/binlog_killed.test:160
delete from t1 where a=2;
--#
-- source: suite/binlog/t/binlog_killed.test:206
create table t4 (a int, b int) engine=innodb;
--#
-- source: suite/binlog/t/binlog_killed.test:207
insert into t4 values (3, 3);
--#
-- source: suite/binlog/t/binlog_killed.test:208
insert into t1 values (3, 3);
--#
-- source: suite/binlog/t/binlog_killed.test:232
create table t4 (a int, b int) ENGINE=MyISAM  ;
--#
-- source: suite/binlog/t/binlog_killed_simulate.test:18
create table t1  (a int) engine=MyISAM;
--#
-- source: suite/binlog/t/binlog_killed_simulate.test:22
update t1 set a=2  ;
--#
-- source: suite/binlog/t/binlog_killed_simulate.test:30
(@a:=load_file("$MYSQLTEST_VARDIR/tmp/binlog_killed_bug27571.binlog"))
is not null AS Loaded;
--#
-- source: suite/binlog/t/binlog_killed_simulate.test:45
create table t2 (a int, b int) ENGINE=MyISAM;
--#
-- source: suite/binlog/t/binlog_magic_buffer_read_failure.test:14
CREATE TABLE t1 (c1 INT) ENGINE=InnoDB;
--#
-- source: suite/binlog/t/binlog_max_extension.test:49
binlog.2147483646
EOF




SET GLOBAL binlog_error_action= IGNORE_ERROR;
--#
-- source: suite/binlog/t/binlog_mix_drop_temp_table_on_disconnect.test:31
CREATE TEMPORARY TABLE tmp1 ENGINE=InnoDB SELECT * FROM t1;
--#
-- source: suite/binlog/t/binlog_mix_drop_temp_table_on_disconnect.test:32
CREATE TEMPORARY TABLE tmp5 (a INT) ENGINE=InnoDB;
--#
-- source: suite/binlog/t/binlog_mix_drop_temp_table_on_disconnect.test:33
CREATE TEMPORARY TABLE tmp7 LIKE t1;
--#
-- source: suite/binlog/t/binlog_mix_drop_temp_table_on_disconnect_myisam.test:34
CREATE TEMPORARY TABLE tmp2 ENGINE=MyISAM SELECT * FROM t2;
--#
-- source: suite/binlog/t/binlog_mix_drop_temp_table_on_disconnect_myisam.test:35
CREATE TEMPORARY TABLE tmp3 ENGINE=MyISAM SELECT * FROM t1;
--#
-- source: suite/binlog/t/binlog_mix_drop_temp_table_on_disconnect_myisam.test:36
CREATE TEMPORARY TABLE tmp4 ENGINE=InnoDB SELECT * FROM t2;
--#
-- source: suite/binlog/t/binlog_mix_drop_temp_table_on_disconnect_myisam.test:37
CREATE TEMPORARY TABLE tmp6 (a INT) ENGINE=MyISAM;
--#
-- source: suite/binlog/t/binlog_mix_drop_temp_table_on_disconnect_myisam.test:38
CREATE TEMPORARY TABLE tmp8 LIKE t2;
--#
-- source: suite/binlog/t/binlog_mix_insert_select_limit.test:27
INSERT INTO employees VALUES (5);
--#
-- source: suite/binlog/t/binlog_mix_insert_select_limit.test:29
CREATE TABLE t1 (m INT);
--#
-- source: suite/binlog/t/binlog_mix_insert_select_limit.test:30
INSERT INTO t1 VALUES (9);
--#
-- source: suite/binlog/t/binlog_mix_insert_select_limit.test:31
INSERT INTO employees SELECT 5 FROM t1 LIMIT 3;
--#
-- source: suite/binlog/t/binlog_mix_load_data.test:14
CREATE TABLE t1 (word CHAR(20) NOT NULL) ENGINE=MYISAM;
--#
-- source: suite/binlog/t/binlog_mix_unsafe_default_expression_in_trigger.test:36
CREATE TABLE t1 (a DOUBLE DEFAULT (PI()),
                 b DOUBLE DEFAULT (RAND()));
--#
-- source: suite/binlog/t/binlog_mix_unsafe_default_expression_in_trigger.test:39
CREATE TABLE t3 (y DOUBLE DEFAULT (PI()));
--#
-- source: suite/binlog/t/binlog_mix_unsafe_default_expression_in_trigger.test:50
DROP TRIGGER t2_trigger;
--#
-- source: suite/binlog/t/binlog_mix_unsafe_default_expression_in_trigger.test:113
INSERT INTO t1 (b) VALUES (1);
--#
-- source: suite/binlog/t/binlog_mix_unsafe_read_acl_tables_in_dml_ddl.test:30
INSERT INTO t1 VALUES (33);
--#
-- source: suite/binlog/t/binlog_multi_valued_index.test:37
INSERT INTO t1 VALUES (1, 1, '[1,2,3,4]'), (2, 2, '[5,6,7,8]');
--#
-- source: suite/binlog/t/binlog_multi_valued_index.test:38
UPDATE t1 SET j = '[9,0]' WHERE JSON_CONTAINS(CAST(j AS JSON),'2');
--#
-- source: suite/binlog/t/binlog_multi_valued_index.test:40
INSERT INTO t1 VALUES (10, 10, '[10,20,30,40]'), (20, 20, '[50,60,70,80]');
--#
-- source: suite/binlog/t/binlog_multi_valued_index.test:41
UPDATE t1 SET j = '[11,12,13,14]' WHERE JSON_CONTAINS(CAST(j AS JSON),'10');
--#
-- source: suite/binlog/t/binlog_multi_valued_index.test:43
INSERT INTO t1 VALUES (100, 100, '[100,200,300,400]'),
  (200, 200, '[500,600,700,800]');
--#
-- source: suite/binlog/t/binlog_multi_valued_index.test:45
UPDATE t1 SET j = '[101,201,301,401]' WHERE JSON_CONTAINS(CAST(j AS JSON),'200');
--#
-- source: suite/binlog/t/binlog_multi_valued_index.test:60
UPDATE t1 SET j = '[2,9,10]' WHERE JSON_CONTAINS(CAST(j AS JSON),'2');
--#
-- source: suite/binlog/t/binlog_multi_valued_index.test:63
UPDATE t1 SET j = '[2,11,12]' WHERE JSON_CONTAINS(CAST(j AS JSON),'2');
--#
-- source: suite/binlog/t/binlog_multi_valued_index.test:66
UPDATE t1 SET j = '[2,13,14]' WHERE JSON_CONTAINS(CAST(j AS JSON),'2');
--#
-- source: suite/binlog/t/binlog_mysqlbinlog-cp932.test:9
create table t3 (f text character set utf8mb3);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog-cp932.test:10
create table t4 (f text character set cp932);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog-cp932.test:25
select HEX(f) from t03;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog-cp932.test:26
select HEX(f) from t3;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog-cp932.test:27
select HEX(f) from t04;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog-cp932.test:28
select HEX(f) from t4;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog-cp932.test:30
drop table t3, t4, t03, t04;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_4g_start_position.test:44
INSERT INTO t1 VALUES (REPEAT('a', 1073741824/2));
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_4g_start_position.test:64
INSERT INTO t2 SELECT f1 FROM t1 UNION ALL SELECT f1 FROM t1 UNION ALL SELECT
f1 FROM t1 UNION ALL SELECT f1 FROM t1 UNION ALL SELECT f1 FROM t1 UNION ALL
SELECT f1 FROM t1 UNION ALL SELECT f1 FROM t1 UNION ALL SELECT f1 FROM t1;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_base64.test:16
update t1 set a=a+2 where a=2;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_base64.test:17
update t1 set a=a+2 where a=3;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_base64.test:19
create table t2 (word varchar(20));
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_base64.test:52
insert into t2 select * from t2;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_big_event.test:21
CREATE TABLE t2 (word LONGBLOB);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_big_event.test:31
INSERT INTO t2 VALUES(@string);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_compression.test:51
CREATE TABLE t1 (c1 INT UNSIGNED PRIMARY KEY, c2 LONGTEXT);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_filter.test:24
CREATE TABLE foo (i int, j int, bar int auto_increment, unique key (bar))
engine= innodb;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_intvar.test:22
CREATE TABLE t2 (j INT PRIMARY KEY AUTO_INCREMENT);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_intvar.test:26
INSERT INTO t1 VALUES (@foo);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_intvar.test:29
INSERT INTO t1 VALUES (rand() * 10);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_linux.test:67
CREATE TABLE t (a LONGTEXT);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_linux.test:68
INSERT INTO t VALUES (REPEAT('a', 1000000));
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_raw_rewrite_db.test:29
CREATE TABLE t1 (i LONGTEXT);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_require_row_format_output.test:35
CREATE TABLE t1 (c01 BIT);
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_rewrite_db.test:41
UPDATE t1 SET i= i+1;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_rewrite_db.test:42
DELETE FROM t1 WHERE i=2;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_rewrite_db.test:93
SELECT * FROM new_db1.t1;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_signedness_metadata.test:31
CREATE TABLE `t1` (
  `col_key` CHAR(255) DEFAULT "",
  `col_year_key` YEAR DEFAULT NULL,
  `col_float_key` FLOAT UNSIGNED,
  `col_bigint_key` BIGINT DEFAULT NULL,
  PRIMARY KEY (`col_key`)
) ENGINE=InnoDB;
--#
-- source: suite/binlog/t/binlog_mysqlbinlog_signedness_metadata.test:39
INSERT INTO t1 VALUES  ('key', '1985', 1.7, 23);
--#
-- source: suite/binlog/t/binlog_noop_dml_with_readonly.test:54
UPDATE t1 SET a = 1;
--#
-- source: suite/binlog/t/binlog_noop_dml_with_readonly.test:82
CREATE TEMPORARY TABLE t2 (a INT ) ENGINE=INNODB;
--#
-- source: suite/binlog/t/binlog_noop_dml_with_readonly.test:90
INSERT INTO t2 values(10);
--#
-- source: suite/binlog/t/binlog_noop_dml_with_readonly.test:138
CREATE TEMPORARY TABLE t2 (a INT) ENGINE=INNODB;
--#
-- source: suite/binlog/t/binlog_rbr_only_savepoint.test:19
CREATE TABLE t1 (c1 INT AUTO_INCREMENT PRIMARY KEY, c2 TEXT, c3 INT DEFAULT 0);
--#
-- source: suite/binlog/t/binlog_rbr_only_savepoint.test:50
SAVEPOINT `a`;
--#
-- source: suite/binlog/t/binlog_rbr_only_savepoint.test:67
ROLLBACK TO SAVEPOINT `a`;
--#
-- source: suite/binlog/t/binlog_rewrite_db_noleak.test:24
INSERT INTO db1.t1 VALUES(1);
--#
-- source: suite/binlog/t/binlog_rewrite_db_noleak.test:25
INSERT INTO db1.t1 VALUES(2);
--#
-- source: suite/binlog/t/binlog_rewrite_db_noleak.test:30
CREATE TABLE db2.t1 (i INT);
--#
-- source: suite/binlog/t/binlog_rewrite_db_noleak.test:33
INSERT INTO db2.t1 VALUES(3);
--#
-- source: suite/binlog/t/binlog_rewrite_db_noleak.test:34
INSERT INTO db2.t1 VALUES(4);
--#
-- source: suite/binlog/t/binlog_rewrite_db_noleak.test:35
INSERT INTO db2.t1 VALUES(5);
--#
-- source: suite/binlog/t/binlog_rewrite_db_noleak.test:36
UPDATE db2.t1 SET i= i+1;
--#
-- source: suite/binlog/t/binlog_rewrite_db_noleak.test:37
DELETE FROM db2.t1 WHERE i=4;
--#
-- source: suite/binlog/t/binlog_rotate_bgc_sync.test:51
CREATE TABLE t1 (c1 INT) ENGINE = MyISAM;
--#
-- source: suite/binlog/t/binlog_row_mix_drop_tmp_tbl_myisam.test:14
CREATE TEMPORARY TABLE temp_non_trx(a INT) ENGINE=MyISAM;
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_db_filter.test:34
CREATE TABLE t3 (txt TEXT);
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_db_filter.test:35
CREATE TABLE t4 (a int) ENGINE= InnoDB;
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_db_filter.test:60
INSERT INTO test.t1 VALUES (5);
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_db_filter.test:64
UPDATE test.t1 t11, b42941.t1 t12 SET t11.id=10, t12.id=100;
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_db_filter.test:67
INSERT INTO test.t4 VALUES (1);
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_db_filter.test:68
INSERT INTO b42941.t4 VALUES (1);
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_db_filter.test:69
UPDATE test.t4 tn4, b42941.t4 tt4 SET tn4.a= 10, tt4.a= 100;
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_verbose.test:41
create table raw_binlog_rows (txt varchar(1000));
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_verbose.test:47
select replace(txt,'\r', '') as stmt from raw_binlog_rows where txt like '###%';
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_verbose.test:48
drop table raw_binlog_rows;
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_verbose.test:98
INSERT INTO t1 VALUES ("
  GRANT ALL ON *.* TO 'batman'/*!*/;
  ");
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_verbose.test:124
<FILE> };
--#
-- source: suite/binlog/t/binlog_row_mysqlbinlog_verbose.test:125
close(FILE) or die("Unable to close file.");
--#
-- source: suite/binlog/t/binlog_row_query_log_events.test:10
CREATE TABLE t1 (a VARCHAR(256));
--#
-- source: suite/binlog/t/binlog_rows_query_log_bug.test:26
CREATE TABLE t (name VARCHAR(255));
--#
-- source: suite/binlog/t/binlog_sf.test:28
create function fn16456()
       returns int
begin
       return unix_timestamp();
end|
delimiter ;|

--error ER_BINLOG_UNSAFE_ROUTINE
alter function fn16456_1 comment "fails" contains SQL;
--error ER_BINLOG_UNSAFE_ROUTINE
alter function fn16456_1 MODIFIES SQL DATA;
drop function fn16456_1;





set global log_bin_trust_function_creators=1;

delimiter;
--#
-- source: suite/binlog/t/binlog_sf.test:48
create function fn16456()
       returns int
begin
       return unix_timestamp();
end|
delimiter ;|

set global log_bin_trust_function_creators=0;





set binlog_format='ROW';

--replace_column 1 timestamp
select fn16456();





set binlog_format=STATEMENT;

--error ER_BINLOG_UNSAFE_ROUTINE
select fn16456();





drop function fn16456;





set global log_bin_trust_function_creators=0;

delimiter;
--#
-- source: suite/binlog/t/binlog_sf.test:88
create function fn16456()
       returns int deterministic
begin
       return unix_timestamp();
end|
delimiter ;|





set binlog_format='ROW';

--replace_column 1 timestamp
select fn16456();





set binlog_format=STATEMENT;

--replace_column 1 timestamp
select fn16456();





drop function fn16456;




set global log_bin_trust_function_creators=0;

delimiter;
--#
-- source: suite/binlog/t/binlog_sf.test:125
create function fn16456()
       returns int no sql
begin
       return unix_timestamp();
end|
delimiter ;|





set binlog_format='ROW';

--replace_column 1 timestamp
select fn16456();





set binlog_format=STATEMENT;

--replace_column 1 timestamp
select fn16456();




drop function fn16456;





set global log_bin_trust_function_creators=0;

delimiter;
--#
-- source: suite/binlog/t/binlog_sql_mode.test:27
CREATE VIEW testView as SELECT * from t1;
--#
-- source: suite/binlog/t/binlog_sql_mode.test:30
CREATE FUNCTION testFunc()
  RETURNS INT
  BEGIN
    return 1;
  END;|
DELIMITER ;|

DELIMITER;
--#
-- source: suite/binlog/t/binlog_sql_mode.test:38
CREATE TRIGGER testTrig BEFORE INSERT ON t1
  FOR EACH ROW BEGIN
    UPDATE t1 SET id = id +1;
  END;|
DELIMITER ;|

DELIMITER;
--#
-- source: suite/binlog/t/binlog_start_comment.test:12
create table t1 (word varchar(20)) 
create table t2 (word varchar(20)) 
load data infile '../../std_data/words.dat' into table t1 
insert into t2 values ("Ada");
--#
-- source: suite/binlog/t/binlog_stm_do_db.test:64
INSERT INTO t2 VALUES (1,2), (1,3), (1,4);
--#
-- source: suite/binlog/t/binlog_stm_row.test:36
select @@SESSION.BINLOG_FORMAT;
--#
-- source: suite/binlog/t/binlog_stm_row.test:66
SELECT COUNT(*) = 1 FROM information_schema.processlist WHERE
  state = "Waiting for table level lock" and info = "INSERT INTO t2 VALUES (3)";
--#
-- source: suite/binlog/t/binlog_stm_row.test:69
SELECT RELEASE_LOCK('Bug#34306');
--#
-- source: suite/binlog/t/binlog_stm_row.test:101
INSERT INTO t2 VALUES (4);
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:37
CREATE TABLE t1 (a int, b int, primary key (a));
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:38
INSERT INTO t1 VALUES (1,2), (2,3);
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:39
UPDATE t1 SET b='4' WHERE a=1 LIMIT 1;
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:40
UPDATE t1 SET b='5' WHERE a=2 ORDER BY a LIMIT 1;
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:77
CREATE TABLE t1 (a VARCHAR(1000));
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:78
INSERT INTO t1 VALUES (CURRENT_USER());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:79
INSERT INTO t1 VALUES (FOUND_ROWS());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:81
INSERT INTO t1 VALUES (IS_FREE_LOCK('tmp'));
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:82
INSERT INTO t1 VALUES (IS_USED_LOCK('tmp'));
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:83
INSERT INTO t1 VALUES (LOAD_FILE('../../std_data/words2.dat'));
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:84
INSERT INTO t1 VALUES (SOURCE_POS_WAIT('dummy arg', 4711, 1));
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:85
INSERT INTO t1 VALUES (RELEASE_LOCK('tmp'));
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:86
INSERT INTO t1 VALUES (ROW_COUNT());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:87
INSERT INTO t1 VALUES (SESSION_USER());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:89
INSERT INTO t1 VALUES (SYSDATE());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:90
INSERT INTO t1 VALUES (SYSTEM_USER());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:91
INSERT INTO t1 VALUES (USER());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:92
INSERT INTO t1 VALUES (UUID());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:93
INSERT INTO t1 VALUES (UUID_SHORT());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:94
INSERT INTO t1 VALUES (VERSION());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:95
INSERT INTO t1 VALUES (RAND());
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:113
CREATE TABLE t1 (a VARCHAR(36), b VARCHAR(15));
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:158
CREATE TABLE t2 (a int auto_increment primary key, b int);
--#
-- source: suite/binlog/t/binlog_stm_unsafe_warning.test:163
CREATE FUNCTION sf_bug50192() RETURNS INTEGER
BEGIN
   INSERT INTO t2(b) VALUES(2);
   RETURN 1;
END |

DELIMITER ;|

INSERT INTO t1 VALUES (0);
SHOW WARNINGS;
SELECT sf_bug50192();
SHOW WARNINGS;



DROP FUNCTION sf_bug50192;
DROP TRIGGER tr_bug50192;
DROP TABLE t1, t2;
--#
-- source: suite/binlog/t/binlog_stm_user_variables.test:14
CREATE TABLE t1 (`tinyint` TINYINT,
                 `smallint` SMALLINT,
                 `mediumint` MEDIUMINT,
                 `integer` INTEGER,
                 `bigint` BIGINT,
                 `utinyint` TINYINT UNSIGNED,
                 `usmallint` SMALLINT UNSIGNED,
                 `umediumint` MEDIUMINT UNSIGNED,
                 `uinteger` INTEGER UNSIGNED,
                 `ubigint` BIGINT UNSIGNED,
                 `double` DOUBLE,
                 `float` FLOAT,
                 `real` REAL(30,2),
                 `decimal` DECIMAL(30,2)) ENGINE = MyISAM;
--#
-- source: suite/binlog/t/binlog_stm_user_variables.test:38
INSERT IGNORE INTO t1 VALUES (@positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive,
                              @positive);
--#
-- source: suite/binlog/t/binlog_stm_user_variables.test:68
INSERT IGNORE INTO t1 VALUES (@negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative,
                              @negative);
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:13
create table t1 (a int) engine= myisam;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:14
create table t2 (a int) engine= innodb;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:17
SELECT @@session.binlog_direct_non_transactional_updates;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:18
SELECT @@session.sql_log_bin;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:99
insert into t2 values (4);
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:122
SELECT @@global.binlog_format;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:126
SELECT @@global.binlog_direct_non_transactional_updates;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:132
create table t3(a int, b int) engine= innodb;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:133
create table t4(a int) engine= innodb;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:134
create table t5(a int) engine= innodb;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:137
insert into t4(a) values(1);
    set @@session.binlog_format= statement;
    insert into t4(a) values(2);
    insert into t5(a) values(3);
end |
delimiter ;|

--echo 
--echo 
--echo 
--error ER_STORED_FUNCTION_PREVENTS_SWITCH_BINLOG_FORMAT
insert into t3(a,b) values(1,1);
SELECT @@session.binlog_format;

create table t6(a int, b int) engine= innodb;
create table t7(a int) engine= innodb;
create table t8(a int) engine= innodb;
delimiter;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:156
insert into t7(a) values(1);
    set @@session.binlog_direct_non_transactional_updates= TRUE;
    insert into t7(a) values(2);
    insert into t8(a) values(3);
end |
delimiter ;|

--echo 
--echo 
--echo 
--echo 
--error ER_STORED_FUNCTION_PREVENTS_SWITCH_BINLOG_DIRECT
insert into t6(a,b) values(1,1);
SELECT @@session.binlog_direct_non_transactional_updates;

create table t9(a int, b int) engine= innodb;
create table t10(a int) engine= innodb;
create table t11(a int) engine= innodb;
delimiter;
--#
-- source: suite/binlog/t/binlog_switch_inside_trans.test:176
insert into t10(a) values(1);
    set @@session.sql_log_bin= TRUE;
    insert into t10(a) values(2);
    insert into t11(a) values(3);
end |
delimiter ;|

--echo 
--echo 
--echo 
--error ER_STORED_FUNCTION_PREVENTS_SWITCH_SQL_LOG_BIN
insert into t9(a,b) values(1,1);
SELECT @@session.sql_log_bin;

drop table t1;
drop table t2;
drop table t3;
drop table t4;
drop table t5;
drop table t6;
drop table t7;
drop table t8;
drop table t9;
drop table t10;
drop table t11;
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:38
CREATE TABLE t1(c_year YEAR, c_date DATE, c_time TIME, c_time_f TIME(3),
  c_datetime DATETIME, c_datetime_f DATETIME(3),
  c_timestamp TIMESTAMP, c_timestamp_f TIMESTAMP(3) DEFAULT "2017-1-1 10:10:10");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:42
INSERT INTO t1(c_year) VALUES(2017);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:51
CREATE TABLE t1 (c_json JSON, c_char CHAR(100));
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:52
INSERT INTO t1(c_char) VALUES("abc");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:61
CREATE TABLE t1 (c_geo GEOMETRY, c_point POINT, c_linestring LINESTRING,
  c_polygon POLYGON, c_multi_point MULTIPOINT,
  c_multi_linestring MULTILINESTRING, c_multi_polygon MULTIPOLYGON,
  c_geometrycollection GEOMETRYCOLLECTION, c_char CHAR(100));
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:66
INSERT INTO t1(c_point) VALUES(ST_PointFromText('POINT(10 10)'));
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:82
CREATE TABLE t1(c_bit BIT(10), c_bool BOOL, c_smallint SMALLINT,
  c_mediumint MEDIUMINT, c_int INT UNSIGNED, c_bigint BIGINT,
  c_float FLOAT UNSIGNED, c_double DOUBLE, c_decimal DECIMAL(10, 2));
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:87
INSERT INTO t1(c_bool) VALUES(1);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:109
INSERT INTO t1(c_char) VALUES("1");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:143
INSERT INTO t1 VALUES("1", "2", "3");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:167
CREATE TABLE t1(c_binary BINARY(10), c_varbinary VARBINARY(10),
  c_tinyblob TINYBLOB, c_blob BLOB,
  c_mediumblob MEDIUMBLOB, c_longblob LONGBLOB);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:171
INSERT INTO t1 VALUES("1", "2", "3", "4", "5", "6");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:230
CREATE TABLE t1(c_not_null1 INT NOT NULL, c_null1 INT, c_not_null2 INT NOT NULL,
                c_null2 INT);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:233
INSERT INTO t1 VALUES(1, 2, 3, 4);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:242
CREATE TABLE t1(c_key1 INT, c_key3 INT, c_not_key INT, c_key2 INT,
PRIMARY KEY(c_key1, c_key2, c_key3));
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:253
CREATE TABLE t1(c_key1 CHAR(100), c_key3 CHAR(100), c_not_key INT, c_key2 CHAR(10),
PRIMARY KEY(c_key1(5), c_key2, c_key3(10)));
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:256
INSERT INTO t1 VALUES("1", "2", 3, "4");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:263
INSERT INTO t1 VALUES("2", "2", 3, "4");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:274
INSERT INTO t1 VALUES("3", "2", 3, "4");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:284
CREATE TABLE t1(c1 int, c2 BLOB);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:287
INSERT INTO t1 VALUES(1, "a");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:299
INSERT INTO t1 VALUES(2, "b");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:310
CREATE TABLE t1(c_geometry GEOMETRY, c_point POINT, c_multilinestring MULTILINESTRING);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:328
CREATE TABLE t1(c_int INT, c_tiny_int_unsigned TINYINT UNSIGNED,
  c_binary BINARY(10), c_text TEXT, c_point POINT);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:332
INSERT INTO t1(c_int) VALUES(1);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:344
CREATE TABLE t1(c1 char(10) PRIMARY KEY);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:347
INSERT INTO t1 VALUES("a");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:351
INSERT INTO t1 VALUES("b");
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:377
UPDATE t1 SET c1=4 WHERE c4=5;
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:383
INSERT INTO t1(c1, c4) VALUES(3, 6);
--#
-- source: suite/binlog/t/binlog_table_map_optional_metadata.test:385
UPDATE t1 SET c1=4 WHERE c4=6;
--#
-- source: suite/binlog/t/binlog_temp_table_prevents_switch_session_binlog_format.test:51
CREATE TEMPORARY TABLE t1 (a VARCHAR(100));
--#
-- source: suite/binlog/t/binlog_temporary_tables_user_var_event.test:24
CREATE TEMPORARY TABLE t2(id INT);
--#
-- source: suite/binlog/t/binlog_temporary_tables_user_var_event.test:26
DELETE FROM t1 WHERE id LIKE @id;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:26
CREATE TABLE t1 (f1 BINARY(2) PRIMARY KEY);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:28
CREATE TABLE t2 (f1 BINARY(2) PRIMARY KEY, f2 BINARY(2),
FOREIGN KEY(f1) REFERENCES t1(f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:31
CREATE TABLE t3 (f1 BINARY(2) PRIMARY KEY, f2 BINARY(2),
FOREIGN KEY(f2) REFERENCES t1(f1) ON DELETE SET NULL ON UPDATE SET NULL);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:34
CREATE TABLE t22 (f1 BINARY(2) PRIMARY KEY, f2 BINARY(2),
FOREIGN KEY(f1) REFERENCES t2(f1) ON DELETE CASCADE ON UPDATE CASCADE);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:38
INSERT INTO t2 VALUES (10, 10), (20, 20), (30, 30);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:39
INSERT INTO t3 VALUES (10, 10), (20, 20), (30, 30);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:40
INSERT INTO t22 VALUES (10, 10), (20, 20), (30, 30);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:55
UPDATE t1 SET f1=50 WHERE f1=20;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:71
DELETE FROM t1 WHERE f1=10;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql.test:84
DROP TABLE t22, t3, t2, t1;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql_triggers.test:31
CREATE TABLE logtable (id BINARY(1) PRIMARY KEY, action VARCHAR(128), oldval BINARY(2), newval BINARY(2));
--#
-- source: suite/binlog/t/binlog_transaction_write_set_extraction_fk_sql_triggers.test:39
CREATE TRIGGER trg1 AFTER DELETE ON t1
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES (1, "t1-AFTER-DELETE", OLD.f1, 0);
END//

CREATE TRIGGER trg2 AFTER DELETE ON t2
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES (2, "t2-AFTER-DELETE", OLD.f2, 0);
END//

CREATE TRIGGER trg3 AFTER UPDATE ON t1
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES (3, "t1-AFTER-UPDATE", OLD.f1, NEW.f1);
END//

CREATE TRIGGER trg4 AFTER UPDATE ON t2
FOR EACH ROW BEGIN
    INSERT INTO logtable VALUES (4, "t2-AFTER-UPDATE", OLD.f2, NEW.f2);
END//
delimiter ;//

--echo
SELECT * FROM t1 ORDER BY f1;
SELECT * FROM t2 ORDER BY f1;
SELECT * FROM logtable ORDER by id;


--echo
--echo 
--echo 
--echo 
--echo 
SET enable_cascade_triggers = ON;
SET @@GLOBAL.DEBUG= '+d,PKE_assert_single_primary_key_generated_update_fk_sql_triggers';
UPDATE t1 SET f1=50 WHERE f1=20;
SET @@GLOBAL.DEBUG= '-d,PKE_assert_single_primary_key_generated_update_fk_sql_triggers';

--echo
SELECT * FROM t1 ORDER BY f1;
SELECT * FROM t2 ORDER BY f1;
SELECT * FROM logtable ORDER by id;


--echo
--echo 
--echo 
--echo 
--echo 
SET enable_cascade_triggers = ON;
SET @@GLOBAL.DEBUG= '+d,PKE_assert_single_primary_key_generated_delete_fk_sql_triggers';
DELETE FROM t1 WHERE f1=10;
UPDATE t1 SET f1=50 where f1=20;
SET @@GLOBAL.DEBUG= '-d,PKE_assert_single_primary_key_generated_delete_fk_sql_triggers';

--echo
SELECT * FROM t1 ORDER BY f1;
SELECT * FROM t2 ORDER BY f1;
SELECT * FROM logtable ORDER by id;


--echo
--echo 
--echo 
SET enable_cascade_triggers = DEFAULT;
DROP TABLE logtable, t2, t1;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:23
CREATE TABLE t1(a int primary key);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:24
CREATE TABLE t2(a int primary key);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:32
SAVEPOINT S1;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:34
INSERT INTO t1 values(4);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:35
SAVEPOINT S2;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:36
INSERT INTO t1 values(5);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:37
INSERT INTO t1 values(6);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:38
SAVEPOINT S3;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:39
SAVEPOINT S4;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:45
RELEASE SAVEPOINT S4;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:47
INSERT INTO t1 values(7);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:54
ROLLBACK TO S2;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:61
ROLLBACK TO S3;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:83
INSERT INTO t1 values (5);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:89
UPDATE t1,t2 SET t1.a=3, t2.a=3;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_basic.test:94
ROLLBACK TO SAVEPOINT S1;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_clear_identifiers.test:27
SAVEPOINT S0;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_insert_overwrite_identifier.test:31
ROLLBACK TO S0;
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_level.test:33
CREATE TABLE t1 (c1 INT NOT NULL PRIMARY KEY);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_level.test:34
CREATE TABLE t2 (c1 INT NOT NULL PRIMARY KEY);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_level.test:35
CREATE TABLE t3 (c1 INT NOT NULL PRIMARY KEY);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_level.test:36
CREATE TABLE t4 (c1 INT NOT NULL PRIMARY KEY);
--#
-- source: suite/binlog/t/binlog_transaction_write_set_savepoint_level.test:43
CREATE TRIGGER t1_tr1 BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  SAVEPOINT S1;
  INSERT INTO t2 VALUES (NEW.c1);
END|




CREATE FUNCTION f1(x INT) RETURNS INT
BEGIN
  INSERT INTO t2 VALUES (x);
  SAVEPOINT S1;
  INSERT INTO t1 VALUES (100);
  ROLLBACK TO S1;

  RETURN (1);
END|

DELIMITER ;|

BEGIN;


SAVEPOINT S1;
INSERT INTO t1 VALUES (1);


ROLLBACK TO S1;



SELECT f1(102);



SET @@SESSION.debug = "+d,transaction_write_set_size_2";



SELECT f1(101);

COMMIT;

SET @@SESSION.debug= @save_session_debug;




DELIMITER;
--#
-- source: suite/binlog/t/binlog_truncate_kill.test:28
CREATE TABLE t0(id INT AUTO_INCREMENT PRIMARY KEY, a INT, b INT) ENGINE=MyISAM;
--#
-- source: suite/binlog/t/binlog_truncate_kill.test:30
INSERT INTO t1(a, b) VALUES(1,2),(2,4),(3,6),(4,8),(5,10);
--#
-- source: suite/binlog/t/binlog_truncate_kill.test:42
SELECT ((@id := id) - id) FROM information_schema.processlist WHERE processlist.info LIKE '%TRUNCATE t1%' AND state LIKE '%open_and_process_table%';
--#
-- source: suite/binlog/t/binlog_truncate_kill.test:59
DROP TABLE t1, t0;
--#
-- source: suite/binlog/t/binlog_trx_compression_level_zstd_no_effect.test:64
INSERT INTO t VALUES (LOAD_FILE('../../std_data/mysqldump_57.sql'));
--#
-- source: suite/binlog/t/binlog_unsafe_commit_db.test:16
CREATE TABLE t1(c1 INT AUTO_INCREMENT PRIMARY KEY, c2 VARCHAR(200))
  PARTITION BY HASH (c1) PARTITIONS 4;
--#
-- source: suite/binlog/t/binlog_unsafe_commit_db.test:18
INSERT INTO t1 VALUES(1, ""), (2, ""), (3, ""),(4, "");
--#
-- source: suite/binlog/t/binlog_unsafe_commit_parent.test:94
INSERT INTO t1(c2) VALUES("use max_comitted as last_committed");
--#
-- source: suite/binlog/t/binlog_unsafe_commit_parent.test:110
INSERT INTO t1(c2) VALUES("use 0 as last_committed");
--#
-- source: suite/binlog/t/binlog_variables_log_statements_unsafe_for_binlog.test:31
CREATE TABLE test.unsafe (i int auto_increment primary key, j int) engine = innodb;
--#
-- source: suite/binlog/t/binlog_variables_log_statements_unsafe_for_binlog.test:33
INSERT INTO test.unsafe (j) VALUES (1), (2), (3);
--#
-- source: suite/binlog/t/binlog_variables_log_statements_unsafe_for_binlog.test:43
UPDATE test.unsafe SET j = 4 LIMIT 1;
--#
-- source: suite/binlog/t/binlog_variables_log_statements_unsafe_for_binlog.test:73
DROP TABLE test.unsafe;
--#
-- source: suite/binlog/t/binlog_write_error.test:31
DROP TRIGGER IF EXISTS tr1;
--#
-- source: suite/binlog/t/binlog_write_error.test:32
DROP TRIGGER IF EXISTS tr2;
--#
-- source: suite/binlog/t/binlog_write_error.test:33
DROP VIEW IF EXISTS v1, v2;
--#
-- source: suite/binlog/t/binlog_writeset_tracking_with_mixed.test:36
CREATE TABLE t1 (a INT PRIMARY KEY AUTO_INCREMENT, b INT);
--#
-- source: suite/binlog/t/binlog_writeset_tracking_with_mixed.test:39
INSERT INTO t1 (b) VALUES(4), (5), (6);
--#
-- source: suite/binlog/t/binlog_writeset_tracking_with_mixed.test:49
UPDATE t1 SET b=55 WHERE a=5;
--#
-- source: suite/binlog/t/binlog_writeset_tracking_with_mixed.test:50
INSERT INTO t1 (b) VALUES(ceil(rand()*100));
--#
-- source: suite/binlog/t/binlog_wrong_last_committed.test:39
CREATE TABLE t1(c1 INT PRIMARY KEY, c2 INT) ENGINE = InnoDB;
--#
-- source: suite/binlog/t/binlog_wrong_last_committed.test:71
UPDATE t1 SET c2 = 2 WHERE c1 = 2;
--#
-- source: suite/binlog/t/binlog_xa_handling.test:42
SELECT  @@session.pseudo_replica_mode;
--#
-- source: suite/binlog/t/binlog_xa_recovery_errors.test:60
.*Storage engines failed to recover one or more transactions*
.*Can.t init tc log.*
.*Aborting.*;
--#
-- source: suite/binlog/t/binlog_xa_rollback_failure.test:15
CREATE TABLE t1(id INT PRIMARY KEY);
--#
-- source: suite/binlog/t/binlog_xa_trx_split_across_binlog.test:36
CREATE TABLE t1(i varchar(4096));
--#
-- source: suite/binlog/t/binlog_xa_trx_split_across_binlog.test:38
INSERT INTO t1 VALUES (REPEAT('a', 4096));
--#
-- source: suite/binlog/t/binlog_xid_xa_nullbyte.test:49
INSERT INTO t VALUES (2);
--#
-- source: suite/binlog/t/compression_extra.test:18
CREATE TABLE t1(c1 INT PRIMARY KEY, data TEXT(30000));
--#
-- source: suite/binlog/t/compression_extra.test:19
CREATE TABLE t2(c1 INT PRIMARY KEY, data TEXT(30000));
--#
-- source: suite/binlog/t/compression_extra.test:24
INSERT INTO t1 VALUES (1, REPEAT ('a', 1000));
--#
-- source: suite/binlog/t/compression_extra.test:25
INSERT INTO t2 VALUES (1, REPEAT ('b', 1000));
--#
-- source: suite/binlog/t/compression_extra.test:65
INSERT INTO t1 VALUES (1, REPEAT ('1', 1000));
--#
-- source: suite/binlog/t/compression_extra.test:71
INSERT INTO t1 VALUES (2, REPEAT ('2', 1000));
--#
-- source: suite/binlog_gtid/t/binlog_gtid_automatic_using_rolled_back.test:46
SELECT @@GLOBAL.GTID_EXECUTED, @@GLOBAL.GTID_OWNED;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_bgc_ticket_manager.test:8
CREATE TABLE t (
  c1 INT NOT NULL PRIMARY KEY,
  c2 INT
);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_binlog_recovery_errors.test:237
.*Found.*prepared XA transactions.*
.*Can.t init tc log.*
.*Aborting.*;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_binlog_recovery_errors.test:331
CREATE TABLE tmp1 (i INT) ENGINE=MyISAM;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_cache.test:13
CREATE TABLE t (a VARCHAR(1000000)) ENGINE = InnoDB;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_cache.test:15
INSERT INTO t VALUES (REPEAT('a', 20000));
--#
-- source: suite/binlog_gtid/t/binlog_gtid_cache.test:16
SAVEPOINT sp;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_cache.test:18
ROLLBACK TO sp;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_compress_at_server_start.test:32
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY) ENGINE=INNODB;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_diagnostic_area.test:45
CREATE TABLE t0(c0 int);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_diagnostic_area.test:68
INSERT INTO t0 VALUES(10);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_diagnostic_area.test:107
ALTER TABLE mysql.gtid_executed DROP COLUMN interval_end;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:53
SELECT @@GLOBAL.GTID_EXECUTED;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:55
SELECT @@SESSION.GTID_EXECUTED;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:66
SELECT @@GLOBAL.GTID_PURGED;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:69
SELECT @@SESSION.GTID_PURGED;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:77
SELECT @@GLOBAL.GTID_OWNED;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:78
SELECT @@SESSION.GTID_OWNED;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:88
SELECT @@SESSION.GTID_NEXT;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:185
SELECT @@GLOBAL.GTID_NEXT;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:194
SELECT set_var();
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:201
DROP TRIGGER t;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:295
CREATE TABLE t2 ENGINE=MyISAM AS SELECT * FROM t1;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_errors.test:319
BEGIN
  SET @@SESSION.GTID_NEXT = '$ida:16';
  ROLLBACK;
  SET @@SESSION.GTID_NEXT = 'AUTOMATIC';
END;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_exhausted.test:30
CREATE TABLE t1 (a INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_log_status_errors.test:24
SELECT * FROM performance_schema.log_status;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_log_status_errors.test:64
SELECT * FROM performance_schema.log_status ORDER BY 1;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_myisam.test:16
CREATE TABLE `t2` (
  `a` int(11) NOT NULL auto_increment,
  `b` int(11) default NULL,
  PRIMARY KEY  (`a`)
) ENGINE=INNODB DEFAULT CHARSET=latin1 ;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:17
CREATE TABLE log (
  c1 INT AUTO_INCREMENT PRIMARY KEY,
  c2 TEXT,
  c3 INT NOT NULL DEFAULT 0);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:36
INSERT INTO log (c2) VALUES ('XA COMMIT');
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:43
INSERT INTO log (c2) VALUES ('XA ROLLBACK');
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:56
INSERT INTO log (c2) VALUES ('SBR only DML transaction');
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:61
INSERT INTO log (c2) VALUES ('SBR and RBR DML transaction');
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:62
INSERT INTO log (c2, c3) VALUES ('SBR and RBR DML transaction', RAND()*100);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:67
INSERT INTO log (c2, c3) VALUES ('RBR only DML transaction', RAND()*100);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:72
INSERT INTO log (c2, c3) VALUES ('RBR only DML transaction with SAVEPOINT', RAND()*100);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:75
SAVEPOINT `b`;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:82
INSERT INTO log (c2, c3) VALUES ('DML with rows query info', RAND()*100);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_rbr_only_flag.test:92
DROP TABLE t1, t2, log;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_response_packet.test:37
SELECT @@server_uuid;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_response_packet.test:50
CREATE TABLE t3 (c1 INT) Engine=InnoDB;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_tag_and_mode.test:126
CREATE TABLE t1 (a INT AUTO_INCREMENT PRIMARY KEY) engine=Innodb;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_unknown_xid.test:128
INSERT INTO t2 VALUES(4);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_plus_normal_multiple_failures.test:89
.*Found .* prepared XA transactions.*
.*Storage engines failed to recover one or more transactions*;
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:95
INSERT INTO t1 VALUES (7);
--#
-- source: suite/binlog_gtid/t/binlog_gtid_xa_second_phase_action_lifetime.test:100
INSERT INTO t1 VALUES (8);
--#
-- source: suite/binlog_gtid/t/binlog_gtids_table_gcov.test:49
SELECT * FROM mysql.gtid_executed;
--#
-- source: suite/binlog_gtid/t/binlog_mts_logical_clock_gtid_myisam.test:14
CREATE TABLE t1 (a int) ENGINE= innodb;
--#
-- source: suite/binlog_gtid/t/binlog_mts_logical_clock_gtid_myisam.test:15
CREATE TABLE tm (a int) ENGINE= MyISAM;
--#
-- source: suite/binlog_gtid/t/binlog_mts_logical_clock_gtid_myisam.test:17
CREATE TEMPORARY TABLE ttm1 (a INT) ENGINE=MyISAM;
--#
-- source: suite/binlog_gtid/t/binlog_mts_logical_clock_gtid_myisam.test:18
CREATE TEMPORARY TABLE tti1 (a INT) ENGINE=Innodb;
--#
-- source: suite/binlog_gtid/t/binlog_mts_logical_clock_gtid_myisam.test:22
DROP TABLE tm,t1,ttm1,tti1;
--#
-- source: suite/binlog_gtid/t/binlog_mysqlbinlog_concat.test:61
INSERT INTO t2 values (2);
--#
-- source: suite/binlog_gtid/t/binlog_mysqlbinlog_concat.test:72
INSERT INTO t3 values (3);
--#
-- source: suite/binlog_gtid/t/binlog_shutdown_hang.test:25
CREATE TABLE t (f INT PRIMARY KEY) ENGINE=INNODB;
--#
-- source: suite/binlog_gtid/t/binlog_shutdown_hang.test:27
INSERT INTO t VALUES (10);
--#
-- source: suite/binlog_gtid/t/binlog_wait_for_executed_gtid_set_interrupted.test:10
CREATE TABLE t1 (c1 INT NOT NULL PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/binlog_gtid/t/binlog_wait_for_executed_gtid_set_unsafe_statement.test:21
DROP TABLE wait_for_executed_gtid_set;
--#
-- source: suite/binlog_gtid/t/binlog_xa_modify_gtid_executed_explicitly.test:31
INSERT INTO mysql.gtid_executed VALUES("aaaaaaaa-aaaa-aaaa-aaaa-bug#21452916", '', 1, 1);
--#
-- source: suite/binlog_gtid/t/binlog_xa_modify_gtid_executed_explicitly.test:53
UPDATE mysql.gtid_executed SET source_uuid = "aaaaaaaa-aaaa-aaaa-aaaa-bug#21452916" WHERE source_uuid = '$master_uuid';
--#
-- source: suite/binlog_gtid/t/binlog_xa_modify_gtid_executed_explicitly.test:73
DELETE FROM mysql.gtid_executed WHERE source_uuid = '$master_uuid';
--#
-- source: suite/binlog_gtid/t/cstreams_reader_basic.test:42
INSERT INTO t1 VALUES (11);
--#
-- source: suite/binlog_nogtid/t/binlog_anonymous_ownership.test:65
CREATE TABLE statements (
  id INT PRIMARY KEY AUTO_INCREMENT,
  comment VARCHAR(100) NOT NULL,
  connection INT,
  statement VARCHAR(1000),
  gtid_next VARCHAR(100) NOT NULL,
  gtid_owned VARCHAR(100) NOT NULL,
  anonymous_count INT NOT NULL,
  sync_point VARCHAR(100) NOT NULL,
  error VARCHAR(100) NOT NULL
) ENGINE = InnoDB;
--#
-- source: suite/binlog_nogtid/t/binlog_anonymous_ownership.test:77
INSERT INTO statements
(comment, connection, statement, gtid_next, gtid_owned, anonymous_count,
 sync_point, error)
VALUES


('Nothing should be owned by default.',
 1, '',                              'AUTOMATIC', '',          0,  '',  ''),

('Set gtid_next (automatic->anonymous) acquires ownership.',
 1, 'SET GTID_NEXT="ANONYMOUS"',     'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),

('Implicit commit releases ownership.',
 1, 'CREATE TABLE t1 (a INT)',       'ANONYMOUS', '',          0,  '',  ''),

('Implicitly committing statement re-acquires ownership.',
 1, 'CREATE TABLE t2 (a INT)',       '',          '',          1,  '->before_execute_sql_command',  ''),

('Implicitly committing statement releases ownership at the end.',
 1, '#CREATE TABLE t2 (a INT)',      'ANONYMOUS', '',          0,  'before_execute_sql_command->',  ''),

('Set gtid_next (anonymous->anonymous) acquires ownership.',
 1, 'SET GTID_NEXT="ANONYMOUS"',     'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),

('Nothing special happens with ownership while inside a transaction.',
 1, 'BEGIN',                         'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),
('',
 1, 'INSERT INTO t1 VALUES (1)',     'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),

('Commit releases ownership.',
 1, 'COMMIT',                        'ANONYMOUS', '',          0,  '',  ''),

('Begin acquires ownership.',
 1, 'BEGIN',                         'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),

('Commit releases ownership even if nothing executed.',
 1, 'COMMIT',                        'ANONYMOUS', '',          0,  '',  ''),

('Rollback releases ownership.',
 1, 'BEGIN',                         'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),

('',
 1, 'ROLLBACK',                      'ANONYMOUS', '',          0,  '',  ''),

('Implicit commit in transaction releases ownership.',
 1, 'BEGIN',                         'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),

('',
 1, 'INSERT INTO t1 VALUES (1)',     'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),

('',
 1, 'DROP TABLE t2',                 'ANONYMOUS', '',          0,  '->after_implicit_pre_commit', ''),

('',
 1, '#DROP TABLE t2',                'ANONYMOUS', '',          0,  'after_implicit_pre_commit->', ''),

('Autocommit transaction acquires ownership.',
 1, 'INSERT INTO t1 VALUES (1)',     '',          '',          1,  '->before_execute_sql_command', ''),

('Autocommit transaction releases ownership at end.',
 1, '#INSERT INTO t1 VALUES (1)',    'ANONYMOUS', '',          0,  'before_execute_sql_command->', ''),

('SET does not acquire ownership.',
 1, 'SET AUTOCOMMIT = 0',            'ANONYMOUS', '',          0,  '',  ''),

('Non-autocommitted DML acquires ownership.',
 1, 'INSERT INTO t1 VALUES (1)',     'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),
('',
 1, 'INSERT INTO t1 VALUES (1)',     'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),
('',
 1, 'ROLLBACK',                      'ANONYMOUS', '',          0,  '',  ''),

('Client disconnect releases ownership.',
 1, 'BEGIN',                         'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),
('',
 1, 'reconnect',                     'AUTOMATIC', '',          0,  '',  ''),

('Ongoing_anonymous_transaction_count > 1 when there are concurrent transactions.',
 1, 'SET GTID_NEXT="ANONYMOUS"',     'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),
('',
 2, '',                              'AUTOMATIC', '',          1,  '',  ''),
('',
 2, 'SET GTID_NEXT="ANONYMOUS"',     'ANONYMOUS', 'ANONYMOUS', 2,  '',  ''),
('',
 3, '',                              'AUTOMATIC', '',          2,  '',  ''),
('',
 3, 'SET GTID_NEXT="ANONYMOUS"',     'ANONYMOUS', 'ANONYMOUS', 3,  '',  ''),
('',
 2, 'reconnect',                     'AUTOMATIC', '',          2,  '',  ''),
('',
 1, 'COMMIT',                        'ANONYMOUS', '',          1,  '',  ''),
('',
 3, 'ROLLBACK',                      'ANONYMOUS', '',          0,  '',  ''),

('Set gtid_next (anonymous->automatic) works.',
 1, 'SET GTID_NEXT="AUTOMATIC"',     'AUTOMATIC', '',          0,  '',  ''),

('Set gtid_next (automatic->automatic) works.',
 1, 'SET GTID_NEXT="AUTOMATIC"',     'AUTOMATIC', '',          0,  '',  ''),

('Can set gtid_mode!=on when Ongoing_anonymous_transaction_count > 0.',
 2, 'SET GTID_NEXT="ANONYMOUS"',     'ANONYMOUS', 'ANONYMOUS', 1,  '',  ''),
('',
 1, 'SET GLOBAL GTID_MODE="OFF_PERMISSIVE"','AUTOMATIC', '',   1,  '',  ''),
('',
 1, 'SET GLOBAL GTID_MODE="ON_PERMISSIVE"', 'AUTOMATIC', '',   1,  '',  ''),
('',
 1, 'SET GLOBAL GTID_MODE="ON_PERMISSIVE"', 'AUTOMATIC', '',   1,  '',  ''),
('',
 1, 'SET GLOBAL GTID_MODE="OFF_PERMISSIVE"','AUTOMATIC', '',   1,  '',  ''),
('',
 1, 'SET GLOBAL GTID_MODE="OFF_PERMISSIVE"','AUTOMATIC', '',   1,  '',  ''),
('',
 1, 'SET GLOBAL GTID_MODE="OFF"',    'AUTOMATIC', '',          1,  '',  ''),
('',
 1, 'SET GLOBAL GTID_MODE="OFF"',    'AUTOMATIC', '',          1,  '',  ''),
('',
 2, 'ROLLBACK',                      'ANONYMOUS', '',          0,  '',  '');
--#
-- source: suite/binlog_nogtid/t/binlog_anonymous_ownership.test:317
SELECT @@GLOBAL.GTID_MODE;
--#
-- source: suite/binlog_nogtid/t/binlog_anonymous_ownership.test:327
DROP TABLE statements;
--#
-- source: suite/binlog_nogtid/t/binlog_bug23533.test:12
CREATE TABLE t1 (a INT NOT NULL AUTO_INCREMENT, b TEXT, PRIMARY KEY(a)) ENGINE=InnoDB;
--#
-- source: suite/binlog_nogtid/t/binlog_enforce_gtid_consistency_multiple_warnings.test:23
CREATE TABLE t2 (c1 INT) Engine=MyISAM;
--#
-- source: suite/binlog_nogtid/t/binlog_enforce_gtid_consistency_multiple_warnings.test:28
CREATE TEMPORARY TABLE temp1 (a INT);
--#
-- source: suite/binlog_nogtid/t/binlog_enforce_gtid_consistency_multiple_warnings.test:45
UPDATE t1, t2 SET t1.c1=2, t2.c1=1000;
--#
-- source: suite/binlog_nogtid/t/binlog_enforce_gtid_consistency_option.test:46
SELECT @@GLOBAL.ENFORCE_GTID_CONSISTENCY;
--#
-- source: suite/binlog_nogtid/t/binlog_gtid_reset_consistency_violation_on_fail.test:61
CREATE TEMPORARY TABLE t1 (c INT) ENGINE=InnoDB;
--#
-- source: suite/binlog_nogtid/t/binlog_gtid_simple_recovery.test:59
CREATE TABLE t1 (
  c1 INT NOT NULL PRIMARY KEY
);
--#
-- source: suite/binlog_nogtid/t/binlog_mts_logical_clock.test:62
INSERT INTO t1 SET a=1;
--#
-- source: suite/binlog_nogtid/t/binlog_mts_logical_clock.test:63
INSERT INTO tm SET a=2;
--#
-- source: suite/binlog_nogtid/t/binlog_mts_logical_clock.test:97
DROP TABLE tm,t1;
--#
-- source: suite/binlog_nogtid/t/binlog_mysqlbinlog_row_trans.test:46
SAVEPOINT tx_0;
--#
-- source: suite/binlog_nogtid/t/binlog_mysqlbinlog_row_trans.test:47
ROLLBACK TO SAVEPOINT tx_0;
--#
-- source: suite/binlog_nogtid/t/binlog_mysqlbinlog_row_trans_myisam.test:63
INSERT INTO t1 VALUES (1,'varchar-1'), (2,'varchar-2'), (3,'varchar-3');
--#
-- source: suite/binlog_nogtid/t/binlog_mysqlbinlog_row_trans_myisam.test:64
UPDATE t1 SET c1 = c1 + 10;
--#
-- source: suite/binlog_nogtid/t/binlog_mysqlbinlog_row_trans_myisam.test:65
DELETE FROM t1 WHERE c1 = 12;
--#
-- source: suite/binlog_nogtid/t/binlog_mysqlbinlog_row_trans_myisam.test:108
INSERT INTO t2 VALUES (1,'varchar-1'), (2,'varchar-2'), (3,'varchar-3');
--#
-- source: suite/binlog_nogtid/t/binlog_mysqlbinlog_row_trans_myisam.test:109
UPDATE t2 SET c1 = c1 + 10;
--#
-- source: suite/binlog_nogtid/t/binlog_mysqlbinlog_row_trans_myisam.test:110
DELETE FROM t2 WHERE c1 = 12;
--#
-- source: suite/binlog_nogtid/t/binlog_nogtid_create_drop_temporary_table.test:25
CREATE TEMPORARY TABLE tmp1 (a INT) ENGINE=InnoDB;
--#
-- source: suite/binlog_nogtid/t/binlog_nogtid_create_drop_temporary_table.test:27
CREATE TEMPORARY TABLE tmp2 (a INT) ENGINE=MyISAM;
--#
-- source: suite/binlog_nogtid/t/binlog_persist_only_variables.test:40
CREATE TABLE rplvars (id INT PRIMARY KEY AUTO_INCREMENT, varname VARCHAR(64), varvalue VARCHAR(256));
--#
-- source: suite/binlog_nogtid/t/binlog_persist_only_variables.test:43
INSERT INTO rplvars (varname, varvalue)
 SELECT * FROM performance_schema.global_variables
 WHERE (VARIABLE_NAME LIKE '%binlog%' OR
        VARIABLE_NAME LIKE '%gtid%' OR
        VARIABLE_NAME LIKE '%log_bin%' OR
        VARIABLE_NAME LIKE '%master%' OR
        VARIABLE_NAME LIKE '%relay%' OR
        VARIABLE_NAME LIKE '%replica%' OR
        VARIABLE_NAME LIKE '%rpl%' OR
        VARIABLE_NAME LIKE '%semi_sync%' OR
        VARIABLE_NAME LIKE '%slave%' OR
        VARIABLE_NAME LIKE '%source%') AND
       (VARIABLE_NAME NOT IN ('innodb_api_enable_binlog',
        'innodb_master_thread_disabled_debug', 'innodb_replication_delay'))
       ORDER BY VARIABLE_NAME;
--#
-- source: suite/binlog_nogtid/t/binlog_persist_only_variables.test:61
CREATE TABLE non_persisted (name VARCHAR(100) PRIMARY KEY);
--#
-- source: suite/binlog_nogtid/t/binlog_persist_only_variables.test:62
INSERT INTO non_persisted VALUES
  ('gtid_executed'), ('gtid_owned'), ('gtid_purged'), ('log_bin'),
  ('log_bin_basename'), ('log_bin_index'), ('relay_log'), ('relay_log_basename'),
  ('relay_log_index'), ('replica_load_tmpdir'),
  ('slave_load_tmpdir');
--#
-- source: suite/binlog_nogtid/t/binlog_persist_only_variables.test:68
CREATE TABLE aliases (
  name VARCHAR(100) PRIMARY KEY
);
--#
-- source: suite/binlog_nogtid/t/binlog_persist_only_variables.test:71
INSERT INTO aliases(name) VALUES
  ('init_slave'), ('rpl_stop_slave_timeout'), ('log_slow_slave_statements'),
  ('slave_max_allowed_packet'), ('slave_compressed_protocol'),
  ('slave_exec_mode'), ('slave_type_conversions'),
  ('slave_sql_verify_checksum'),
  ('slave_preserve_commit_order'), ('master_verify_checksum'),
  ('log_slave_updates'), ('slave_allow_batching'), ('slave_load_tmpdir'),
  ('slave_net_timeout'), ('sql_slave_skip_counter'), ('slave_skip_errors'),
  ('slave_checkpoint_period'), ('slave_checkpoint_group'),
  ('sync_master_info'), ('slave_transaction_retries'),
  ('slave_parallel_workers'), ('slave_pending_jobs_size_max'),
  ('pseudo_slave_mode'), ('skip_slave_start');
--#
-- source: suite/binlog_nogtid/t/binlog_persist_only_variables.test:186
DROP TABLE rplvars;
--#
-- source: suite/binlog_nogtid/t/binlog_persist_only_variables.test:187
DROP TABLE aliases;
--#
-- source: suite/binlog_nogtid/t/binlog_persist_only_variables.test:188
DROP TABLE non_persisted;
--#
-- source: suite/binlog_nogtid/t/binlog_row_binlog.test:7
SELECT @@session.binlog_row_image INTO @saved_binlog_row_image;
--#
-- source: suite/binlog_nogtid/t/binlog_row_binlog.test:11
CREATE TABLE t1(a INT PRIMARY KEY, data VARCHAR(100)) ENGINE=Innodb;
--#
-- source: suite/binlog_nogtid/t/binlog_row_binlog.test:12
INSERT INTO t1 VALUES (1,'a'), (2,'b'), (3, 'c');
--#
-- source: suite/binlog_nogtid/t/binlog_row_binlog_myisam.test:35
CREATE TABLE t1 (a VARCHAR(255) COLLATE utf8mb3_unicode_ci)
  DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
--#
-- source: suite/binlog_nogtid/t/binlog_row_binlog_myisam.test:40
CREATE PROCEDURE p1()
BEGIN
  DECLARE s1 VARCHAR(255);
  SET s1= "test";
  CREATE TEMPORARY TABLE tmp1
    SELECT * FROM t1 WHERE a LIKE CONCAT("%", s1, "%");
  SELECT
    COLLATION(NAME_CONST('s1', _utf8mb3'test')) c1,
    COLLATION(NAME_CONST('s1', _utf8mb3'test' COLLATE utf8mb3_unicode_ci)) c2,
    COLLATION(s1) c3,
    COERCIBILITY(NAME_CONST('s1', _utf8mb3'test')) d1,
    COERCIBILITY(NAME_CONST('s1', _utf8mb3'test' COLLATE utf8mb3_unicode_ci)) d2,
    COERCIBILITY(s1) d3;
  DROP TEMPORARY TABLE tmp1;
END//

DELIMITER ;//

CALL p1();
source include/rpl/deprecated/show_binlog_events.inc;

DROP PROCEDURE p1;
DROP TABLE t1;
DROP DATABASE bug39182;
USE test;





DELIMITER;
--#
-- source: suite/binlog_nogtid/t/binlog_row_create_select_crash.test:29
CREATE TABLE t1 AS SELECT 1 AS col1;
--#
-- source: suite/binlog_nogtid/t/binlog_row_create_select_crash.test:39
CREATE TABLE t2 AS SELECT 1 AS col1;
--#
-- source: suite/binlog_nogtid/t/binlog_row_ctype_cp932_myisam.test:10
create table t2 (a char(1));
--#
-- source: suite/binlog_nogtid/t/binlog_row_ctype_cp932_myisam.test:11
insert into t2 values ('0'),('1'),('2'),('3'),('4'),('5'),('6'),('7');
--#
-- source: suite/binlog_nogtid/t/binlog_row_ctype_cp932_myisam.test:12
insert into t2 values ('8'),('9'),('A'),('B'),('C'),('D'),('E'),('F');
--#
-- source: suite/binlog_nogtid/t/binlog_row_ctype_cp932_myisam.test:13
create table t1 (
  a varchar(2) character set cp932
) engine=myisam;
--#
-- source: suite/binlog_nogtid/t/binlog_row_ctype_cp932_myisam.test:17
insert into t1
select unhex(concat(t24.a, t23.a, t22.a, t21.a)) as x
from t2 t21, t2 t22, t2 t23, t2 t24 order by x;
--#
-- source: suite/binlog_nogtid/t/binlog_row_ctype_cp932_myisam.test:21
delete from t1 where a='';
--#
-- source: suite/binlog_nogtid/t/binlog_set_gtid_mode_ongoing_transaction_errors.test:50
CREATE TABLE innodb (a INT) ENGINE = InnoDB;
--#
-- source: suite/binlog_nogtid/t/binlog_set_gtid_mode_ongoing_transaction_errors.test:51
CREATE TABLE myisam (a INT) ENGINE = MyISAM;
--#
-- source: suite/binlog_nogtid/t/binlog_set_gtid_mode_ongoing_transaction_errors.test:60
INSERT INTO innodb VALUES (1);
--#
-- source: suite/binlog_nogtid/t/binlog_set_gtid_mode_ongoing_transaction_errors.test:92
INSERT INTO myisam VALUES (1);
--#
-- source: suite/binlog_nogtid/t/binlog_set_gtid_mode_ongoing_transaction_errors.test:237
DROP TABLE innodb, myisam;
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:45
CREATE TABLE t_row (a VARCHAR(100)) ENGINE = InnoDB;
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:47
ALTER TABLE t_row ADD COLUMN b INT;
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:51
CREATE INDEX i ON t_row(a);
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:54
CREATE TABLE t_row_new ENGINE = InnoDB SELECT * FROM t_row;
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:56
DROP TABLE t_row;
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:73
CREATE TABLE t_stmt (a VARCHAR(100)) ENGINE = EXAMPLE;
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:76
ALTER TABLE t_stmt ADD COLUMN b INT;
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:81
CREATE INDEX i ON t_stmt(a);
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:84
CREATE TABLE t_stmt_new ENGINE = EXAMPLE SELECT * FROM t_stmt;
--#
-- source: suite/binlog_nogtid/t/binlog_spurious_ddl_errors.test:86
DROP TABLE t_stmt;
--#
-- source: suite/binlog_nogtid/t/binlog_stm_binlog.test:19
insert into t1 values (1,2);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:120
CREATE TABLE t0 (a VARCHAR(510));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:121
CREATE TABLE t1 (a CHAR(100));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:122
CREATE TABLE t2 (a CHAR(100));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:123
CREATE TABLE t3 (a CHAR(100));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:124
CREATE TABLE ta0 (a CHAR(100));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:125
CREATE TABLE ta1 (a CHAR(100));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:126
CREATE TABLE ta2 (a CHAR(100));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:127
CREATE TABLE ta3 (a CHAR(100));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:128
CREATE TABLE autoinc_table (a INT PRIMARY KEY AUTO_INCREMENT);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:129
CREATE TABLE data_table (a CHAR(100));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:130
INSERT INTO data_table VALUES ('foo');
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:131
CREATE TABLE trigger_table_1 (a INT);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:132
CREATE TABLE trigger_table_2 (a INT);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:133
CREATE TABLE trigger_table_3 (a INT);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:134
CREATE TABLE double_autoinc_table (a INT PRIMARY KEY AUTO_INCREMENT);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:363
DROP TABLE t0, t1, t2, t3, ta0, ta1, ta2, ta3,
  autoinc_table, double_autoinc_table,
  data_table,
  trigger_table_1, trigger_table_2, trigger_table_3;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:376
INSERT INTO t1 VALUES (@@session.auto_increment_increment);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:377
INSERT INTO t1 VALUES (@@session.auto_increment_offset);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:378
INSERT INTO t1 VALUES (@@session.character_set_client);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:379
INSERT INTO t1 VALUES (@@session.character_set_connection);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:380
INSERT INTO t1 VALUES (@@session.character_set_database);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:381
INSERT INTO t1 VALUES (@@session.character_set_server);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:382
INSERT INTO t1 VALUES (@@session.collation_connection);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:383
INSERT INTO t1 VALUES (@@session.collation_database);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:384
INSERT INTO t1 VALUES (@@session.collation_server);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:385
INSERT INTO t1 VALUES (@@session.foreign_key_checks);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:386
INSERT INTO t1 VALUES (@@session.identity);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:387
INSERT INTO t1 VALUES (@@session.last_insert_id);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:388
INSERT INTO t1 VALUES (@@session.lc_time_names);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:389
INSERT INTO t1 VALUES (@@session.pseudo_thread_id);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:390
INSERT INTO t1 VALUES (@@session.sql_auto_is_null);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:391
INSERT INTO t1 VALUES (@@session.timestamp);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:392
INSERT INTO t1 VALUES (@@session.time_zone);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:393
INSERT INTO t1 VALUES (@@session.unique_checks);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:396
INSERT INTO t1 VALUES (@my_var);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:400
INSERT INTO autoinc_table VALUES (NULL);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:404
INSERT INTO t1 VALUES (@@session.sql_mode);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:405
INSERT INTO t1 VALUES (@@session.insert_id);
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:408
DROP TABLE t1, autoinc_table;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:415
CREATE TABLE t1(a INT, b INT, KEY(a), PRIMARY KEY(b));
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:416
INSERT INTO t1 SELECT * FROM t1 LIMIT 1;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:417
REPLACE INTO t1 SELECT * FROM t1 LIMIT 1;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:418
UPDATE t1 SET a=1 LIMIT 1;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:421
CREATE PROCEDURE p1()
BEGIN
  INSERT INTO t1 SELECT * FROM t1 LIMIT 1;
  REPLACE INTO t1 SELECT * FROM t1 LIMIT 1;
  UPDATE t1 SET a=1 LIMIT 1;
  DELETE FROM t1 LIMIT 1;
END|
delimiter ;|
CALL p1();
DROP PROCEDURE p1;
DROP TABLE t1;





--disable_warnings
DROP TABLE IF EXISTS t1;
--enable_warnings

CREATE TABLE t1 (a VARCHAR(100), b VARCHAR(100));
INSERT INTO t1 VALUES ('a','b');
UPDATE t1 SET b = '%s%s%s%s%s%s%s%s%s%s%s%s%s%s' WHERE a = 'a' LIMIT 1;
DROP TABLE t1;





--disable_warnings
DROP TABLE IF EXISTS t1, t2;
--enable_warnings
CREATE TABLE t1(i INT PRIMARY KEY);
CREATE TABLE t2(i INT PRIMARY KEY);
CREATE TABLE t3(i INT, ch CHAR(50));

--echo "Should issue message Statement may not be safe to log in statement format."
INSERT INTO t1 SELECT * FROM t2 LIMIT 1;

DELIMITER;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:461
CREATE FUNCTION func6()
RETURNS INT
BEGIN
  INSERT INTO t1 VALUES (10);
  INSERT INTO t1 VALUES (11);
  INSERT INTO t1 VALUES (12);
  RETURN 0;
END|
DELIMITER ;|
--echo "Should issue message Statement may not be safe to log in statement format only once"
INSERT INTO t3 VALUES(func6(), UUID());

--echo "Check whether SET @@SQL_LOG_BIN = 0/1 doesn't work in substatements"
DELIMITER;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:475
CREATE FUNCTION fun_check_log_bin() RETURNS INT
BEGIN
  SET @@SQL_LOG_BIN = 0;
  INSERT INTO t1 VALUES(@@global.sync_binlog);
  RETURN 100;
END|
DELIMITER ;|
--echo "One unsafe warning should be issued in the following statement"
--error ER_STORED_FUNCTION_PREVENTS_SWITCH_SQL_LOG_BIN
SELECT fun_check_log_bin();
--echo "SQL_LOG_BIN should be ON still"
SHOW VARIABLES LIKE "SQL_LOG_BIN";

set @save_log_bin = @@SESSION.SQL_LOG_BIN;
set @@SESSION.SQL_LOG_BIN = 0;
--echo "Should NOT have any warning message issued in the following statements"
INSERT INTO t1 SELECT * FROM t2 LIMIT 1;
DROP TABLE t1,t2;

--echo "Should NOT have any warning message issued in the following func7() and trig"
CREATE TABLE t1 (a INT);
CREATE TABLE t2 (a TEXT);
CREATE TABLE trigger_table (a CHAR(7));
DELIMITER;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:499
CREATE FUNCTION func7()
RETURNS INT
BEGIN
  INSERT INTO t1 VALUES (@@global.sync_binlog);
  INSERT INTO t1 VALUES (@@session.insert_id);
  INSERT INTO t2 SELECT UUID();
  INSERT INTO t2 VALUES (@@session.sql_mode);
  INSERT INTO t2 VALUES (@@global.init_replica);
  RETURN 0;
END|
DELIMITER ;|
SHOW VARIABLES LIKE "SQL_LOG_BIN";
SELECT func7();

--echo --

DELIMITER;
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe.test:777
CREATE FUNCTION f() RETURNS INT
BEGIN
INSERT INTO t VALUES ();
RETURN 123;
END|
DELIMITER ;|


SELECT f();
DROP FUNCTION f;
DROP TABLE t;

SET GLOBAL log_output=@old_log_output;
TRUNCATE TABLE mysql.general_log;
--echo "End of tests"
--#
-- source: suite/binlog_nogtid/t/binlog_unsafe_stmt_capable_engine.test:307
DROP TABLE t0, t1, t2, ta0, ta1, ta2,
  autoinc_table, double_autoinc_table,
  data_table,
  trigger_table_1, trigger_table_2, trigger_table_3;
--#
-- source: suite/binlog_nogtid/t/binlog_xa_gtid_consistency_violation.test:80
CREATE TEMPORARY TABLE temp_table_1 (a INT);
--#
-- source: suite/binlog_nogtid/t/compression_non_trans.test:25
CREATE TABLE t1(c1 INT PRIMARY KEY, data TEXT(30000)) ENGINE = MYISAM;
--#
-- source: suite/binlog_nogtid/t/compression_non_trans.test:26
CREATE TABLE t2(c1 INT PRIMARY KEY, data TEXT(30000)) ENGINE = InnoDB;
--#
-- source: suite/binlog_nogtid/t/compression_non_trans.test:39
INSERT INTO t1 VALUES (2, REPEAT ('c', 1000));
--#
-- source: suite/binlog_nogtid/t/compression_non_trans.test:53
UPDATE t1, t2 SET t1.c1 = 2, t2.c1=2;
--#
-- source: suite/binlog_nogtid/t/compression_non_trans.test:75
UPDATE t2 SET c1=2;
--#
-- source: suite/binlog_nogtid/t/compression_non_trans.test:76
UPDATE t1 SET c1=2;
--#
-- source: suite/classic_hashing/t/fips.test:18
SELECT MD5('hello');
--#
-- source: suite/classic_hashing/t/fips.test:19
SELECT SHA1('hello');
--#
-- source: suite/classic_hashing/t/fips.test:20
SELECT SHA('hello');
--#
-- source: suite/classic_hashing/t/func_md5.test:6
select md5('a'), hex(md5('a'));
--#
-- source: suite/classic_hashing/t/func_md5.test:7
create table t1 as select md5('a') as c1;
--#
-- source: suite/classic_hashing/t/func_md5.test:11
select md5('hello');
--#
-- source: suite/classic_hashing/t/func_md5.test:12
explain select md5('hello');
--#
-- source: suite/classic_hashing/t/func_md5.test:13
select length(unhex(md5("abrakadabra")));
--#
-- source: suite/classic_hashing/t/func_md5.test:19
create table t1 (f1 varchar(4), f2 varchar(64), unique key k1 (f1,f2));
--#
-- source: suite/classic_hashing/t/func_md5.test:20
insert into t1 values ( 'test',md5('test')), ('test', sha('test'));
--#
-- source: suite/classic_hashing/t/func_md5.test:21
select * from t1 where f1='test' and (f2= md5("test") or f2= md5("TEST"));
--#
-- source: suite/classic_hashing/t/func_md5.test:22
select * from t1 where f1='test' and (f2= md5("TEST") or f2= md5("test"));
--#
-- source: suite/classic_hashing/t/func_md5.test:23
select * from t1 where f1='test' and (f2= sha("test") or f2= sha("TEST"));
--#
-- source: suite/classic_hashing/t/func_md5.test:24
select * from t1 where f1='test' and (f2= sha("TEST") or f2= sha("test"));
--#
-- source: suite/classic_hashing/t/func_md5.test:29
create table t1 (a varchar(1024), b varbinary(32) generated always as (md5(a)) virtual) charset latin1;
--#
-- source: suite/classic_hashing/t/func_sha1.test:10
SELECT SHA1( x'a8' ) = '99f2aa95e36f95c2acb0eaf23998f030638f3f15' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:11
SELECT SHA1( x'3000' ) = 'f944dcd635f9801f7ac90a407fbc479964dec024' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:12
SELECT SHA1( x'42749e' ) = 'a444319e9b6cc1e8464c511ec0969c37d6bb2619' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:13
SELECT SHA1( x'9fc3fe08' ) = '16a0ff84fcc156fd5d3ca3a744f20a232d172253' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:14
SELECT SHA1( x'b5c1c6f1af' ) = 'fec9deebfcdedaf66dda525e1be43597a73a1f93' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:15
SELECT SHA1( x'e47571e5022e' ) = '8ce051181f0ed5e9d0c498f6bc4caf448d20deb5' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:16
SELECT SHA1( x'3e1b28839fb758' ) = '67da53837d89e03bf652ef09c369a3415937cfd3' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:17
SELECT SHA1( x'a81350cbb224cb90' ) = '305e4ff9888ad855a78573cddf4c5640cce7e946' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:18
SELECT SHA1( x'c243d167923dec3ce1' ) = '5902b77b3265f023f9bbc396ba1a93fa3509bde7' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:19
SELECT SHA1( x'50ac18c59d6a37a29bf4' ) = 'fcade5f5d156bf6f9af97bdfa9c19bccfb4ff6ab' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:20
SELECT SHA1( x'98e2b611ad3b1cccf634f6' ) = '1d20fbe00533c10e3cbd6b27088a5de0c632c4b5' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:21
SELECT SHA1( x'73fe9afb68e1e8712e5d4eec' ) = '7e1b7e0f7a8f3455a9c03e9580fd63ae205a2d93' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:22
SELECT SHA1( x'9e701ed7d412a9226a2a130e66' ) = '706f0677146307b20bb0e8d6311e329966884d13' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:23
SELECT SHA1( x'6d3ee90413b0a7cbf69e5e6144ca' ) = 'a7241a703aaf0d53fe142f86bf2e849251fa8dff' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:24
SELECT SHA1( x'fae24d56514efcb530fd4802f5e71f' ) = '400f53546916d33ad01a5e6df66822dfbdc4e9e6' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:25
SELECT SHA1( x'c5a22dd6eda3fe2bdc4ddb3ce6b35fd1' ) = 'fac8ab93c1ae6c16f0311872b984f729dc928ccd' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:26
SELECT SHA1( x'd98cded2adabf08fda356445c781802d95' ) = 'fba6d750c18da58f6e2aab10112b9a5ef3301b3b' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:27
SELECT SHA1( x'bcc6d7087a84f00103ccb32e5f5487a751a2' ) = '29d27c2d44c205c8107f0351b05753ac708226b6' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:28
SELECT SHA1( x'36ecacb1055434190dbbc556c48bafcb0feb0d' ) = 'b971bfc1ebd6f359e8d74cb7ecfe7f898d0ba845' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:29
SELECT SHA1( x'5ff9edb69e8f6bbd498eb4537580b7fba7ad31d0' ) = '96d08c430094b9fcc164ad2fb6f72d0a24268f68' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:30
SELECT SHA1( x'c95b441d8270822a46a798fae5defcf7b26abace36' ) = 'a287ea752a593d5209e287881a09c49fa3f0beb1' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:31
SELECT SHA1( x'83104c1d8a55b28f906f1b72cb53f68cbb097b44f860' ) = 'a06c713779cbd88519ed4a585ac0cb8a5e9d612b' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:32
SELECT SHA1( x'755175528d55c39c56493d697b790f099a5ce741f7754b' ) = 'bff7d52c13a3688132a1d407b1ab40f5b5ace298' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:33
SELECT SHA1( x'088fc38128bbdb9fd7d65228b3184b3faac6c8715f07272f' ) = 'c7566b91d7b6f56bdfcaa9781a7b6841aacb17e9' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:34
SELECT SHA1( x'a4a586eb9245a6c87e3adf1009ac8a49f46c07e14185016895' ) = 'ffa30c0b5c550ea4b1e34f8a60ec9295a1e06ac1' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:35
SELECT SHA1( x'8e7c555270c006092c2a3189e2a526b873e2e269f0fb28245256' ) = '29e66ed23e914351e872aa761df6e4f1a07f4b81' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:36
SELECT SHA1( x'a5f3bfa6bb0ba3b59f6b9cbdef8a558ec565e8aa3121f405e7f2f0' ) = 'b28cf5e5b806a01491d41f69bd9248765c5dc292' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:37
SELECT SHA1( x'589054f0d2bd3c2c85b466bfd8ce18e6ec3e0b87d944cd093ba36469' ) = '60224fb72c46069652cd78bcd08029ef64da62f3' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:38
SELECT SHA1( x'a0abb12083b5bbc78128601bf1cbdbc0fdf4b862b24d899953d8da0ff3' ) = 'b72c4a86f72608f24c05f3b9088ef92fba431df7' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:39
SELECT SHA1( x'82143f4cea6fadbf998e128a8811dc75301cf1db4f079501ea568da68eeb' ) = '73779ad5d6b71b9b8328ef7220ff12eb167076ac' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:40
SELECT SHA1( x'9f1231dd6df1ff7bc0b0d4f989d048672683ce35d956d2f57913046267e6f3' ) = 'a09671d4452d7cf50015c914a1e31973d20cc1a0' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:41
SELECT SHA1( x'041c512b5eed791f80d3282f3a28df263bb1df95e1239a7650e5670fc2187919' ) = 'e88cdcd233d99184a6fd260b8fca1b7f7687aee0' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:42
SELECT SHA1( x'17e81f6ae8c2e5579d69dafa6e070e7111461552d314b691e7a3e7a4feb3fae418' ) = '010def22850deb1168d525e8c84c28116cb8a269' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:43
SELECT SHA1( x'd15976b23a1d712ad28fad04d805f572026b54dd64961fda94d5355a0cc98620cf77' ) = 'aeaa40ba1717ed5439b1e6ea901b294ba500f9ad' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:44
SELECT SHA1( x'09fce4d434f6bd32a44e04b848ff50ec9f642a8a85b37a264dc73f130f22838443328f' ) = 'c6433791238795e34f080a5f1f1723f065463ca0' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:45
SELECT SHA1( x'f17af27d776ec82a257d8d46d2b46b639462c56984cc1be9c1222eadb8b26594a25c709d' ) = 'e21e22b89c1bb944a32932e6b2a2f20d491982c3' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:46
SELECT SHA1( x'b13ce635d6f8758143ffb114f2f601cb20b6276951416a2f94fbf4ad081779d79f4f195b22' ) = '575323a9661f5d28387964d2ba6ab92c17d05a8a' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:47
SELECT SHA1( x'5498793f60916ff1c918dde572cdea76da8629ba4ead6d065de3dfb48de94d234cc1c5002910' ) = 'feb44494af72f245bfe68e86c4d7986d57c11db7' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:48
SELECT SHA1( x'498a1e0b39fa49582ae688cd715c86fbaf8a81b8b11b4d1594c49c902d197c8ba8a621fd6e3be5' ) = 'cff2290b3648ba2831b98dde436a72f9ebf51eee' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:49
SELECT SHA1( x'3a36ae71521f9af628b3e34dcb0d4513f84c78ee49f10416a98857150b8b15cb5c83afb4b570376e' ) = '9b4efe9d27b965905b0c3dab67b8d7c9ebacd56c' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:50
SELECT SHA1( x'dcc76b40ae0ea3ba253e92ac50fcde791662c5b6c948538cffc2d95e9de99cac34dfca38910db2678f' ) = 'afedb0ff156205bcd831cbdbda43db8b0588c113' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:51
SELECT SHA1( x'5b5ec6ec4fd3ad9c4906f65c747fd4233c11a1736b6b228b92e90cddabb0c7c2fcf9716d3fad261dff33' ) = '8deb1e858f88293a5e5e4d521a34b2a4efa70fc4' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:52
SELECT SHA1( x'df48a37b29b1d6de4e94717d60cdb4293fcf170bba388bddf7a9035a15d433f20fd697c3e4c8b8c5f590ab' ) = '95cbdac0f74afa69cebd0e5c7defbc6faf0cbeaf' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:53
SELECT SHA1( x'1f179b3b82250a65e1b0aee949e218e2f45c7a8dbfd6ba08de05c55acfc226b48c68d7f7057e5675cd96fcfc' ) = 'f0307bcb92842e5ae0cd4f4f14f3df7f877fbef2' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:54
SELECT SHA1( x'ee3d72da3a44d971578972a8e6780ce64941267e0f7d0179b214fa97855e1790e888e09fbe3a70412176cb3b54' ) = '7b13bb0dbf14964bd63b133ac85e22100542ef55' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:55
SELECT SHA1( x'd4d4c7843d312b30f610b3682254c8be96d5f6684503f8fbfbcd15774fc1b084d3741afb8d24aaa8ab9c104f7258' ) = 'c314d2b6cf439be678d2a74e890d96cfac1c02ed' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:56
SELECT SHA1( x'32c094944f5936a190a0877fb9178a7bf60ceae36fd530671c5b38c5dbd5e6a6c0d615c2ac8ad04b213cc589541cf6' ) = '4d0be361e410b47a9d67d8ce0bb6a8e01c53c078' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:57
SELECT SHA1( x'e5d3180c14bf27a5409fa12b104a8fd7e9639609bfde6ee82bbf9648be2546d29688a65e2e3f3da47a45ac14343c9c02' ) = 'e5353431ffae097f675cbf498869f6fbb6e1c9f2' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:58
SELECT SHA1( x'e7b6e4b69f724327e41e1188a37f4fe38b1dba19cbf5a7311d6e32f1038e97ab506ee05aebebc1eed09fc0e357109818b9' ) = 'b8720a7068a085c018ab18961de2765aa6cd9ac4' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:59
SELECT SHA1( x'bc880cb83b8ac68ef2fedc2da95e7677ce2aa18b0e2d8b322701f67af7d5e7a0d96e9e33326ccb7747cfff0852b961bfd475' ) = 'b0732181568543ba85f2b6da602b4b065d9931aa' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:60
SELECT SHA1( x'235ea9c2ba7af25400f2e98a47a291b0bccdaad63faa2475721fda5510cc7dad814bce8dabb611790a6abe56030b798b75c944' ) = '9c22674cf3222c3ba921672694aafee4ce67b96b' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:61
SELECT SHA1( x'07e3e29fed63104b8410f323b975fd9fba53f636af8c4e68a53fb202ca35dd9ee07cb169ec5186292e44c27e5696a967f5e67709' ) = 'd128335f4cecca9066cdae08958ce656ff0b4cfc' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:62
SELECT SHA1( x'65d2a1dd60a517eb27bfbf530cf6a5458f9d5f4730058bd9814379547f34241822bf67e6335a6d8b5ed06abf8841884c636a25733f' ) = '0b67c57ac578de88a2ae055caeaec8bb9b0085a0' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:63
SELECT SHA1( x'dcc86b3bd461615bab739d8daafac231c0f462e819ad29f9f14058f3ab5b75941d4241ea2f17ebb8a458831b37a9b16dead4a76a9b0e' ) = 'c766f912a89d4ccda88e0cce6a713ef5f178b596' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:64
SELECT SHA1( x'4627d54f0568dc126b62a8c35fb46a9ac5024400f2995e51635636e1afc4373dbb848eb32df23914230560b82477e9c3572647a7f2bb92' ) = '9aa3925a9dcb177b15ccff9b78e70cf344858779' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:65
SELECT SHA1( x'ba531affd4381168ef24d8b275a84d9254c7f5cc55fded53aa8024b2c5c5c8aa7146fe1d1b83d62b70467e9a2e2cb67b3361830adbab28d7' ) = '4811fa30042fc076acf37c8e2274d025307e5943' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:66
SELECT SHA1( x'8764dcbcf89dcf4282eb644e3d568bdccb4b13508bfa7bfe0ffc05efd1390be22109969262992d377691eb4f77f3d59ea8466a74abf57b2ef4' ) = '6743018450c9730761ee2b130df9b91c1e118150' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:67
SELECT SHA1( x'497d9df9ddb554f3d17870b1a31986c1be277bc44feff713544217a9f579623d18b5ffae306c25a45521d2759a72c0459b58957255ab592f3be4' ) = '71ad4a19d37d92a5e6ef3694ddbeb5aa61ada645' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:68
SELECT SHA1( x'72c3c2e065aefa8d9f7a65229e818176eef05da83f835107ba90ec2e95472e73e538f783b416c04654ba8909f26a12db6e5c4e376b7615e4a25819' ) = 'a7d9dc68dacefb7d6116186048cb355cc548e11d' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:69
SELECT SHA1( x'7cc9894454d0055ab5069a33984e2f712bef7e3124960d33559f5f3b81906bb66fe64da13c153ca7f5cabc89667314c32c01036d12ecaf5f9a78de98' ) = '142e429f0522ba5abf5131fa81df82d355b96909' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:70
SELECT SHA1( x'74e8404d5a453c5f4d306f2cfa338ca65501c840ddab3fb82117933483afd6913c56aaf8a0a0a6b2a342fc3d9dc7599f4a850dfa15d06c61966d74ea59' ) = 'ef72db70dcbcab991e9637976c6faf00d22caae9' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:71
SELECT SHA1( x'46fe5ed326c8fe376fcc92dc9e2714e2240d3253b105adfbb256ff7a19bc40975c604ad7c0071c4fd78a7cb64786e1bece548fa4833c04065fe593f6fb10' ) = 'f220a7457f4588d639dc21407c942e9843f8e26b' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:72
SELECT SHA1( x'836dfa2524d621cf07c3d2908835de859e549d35030433c796b81272fd8bc0348e8ddbc7705a5ad1fdf2155b6bc48884ac0cd376925f069a37849c089c8645' ) = 'ddd2117b6e309c233ede85f962a0c2fc215e5c69' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:73
SELECT SHA1( x'7e3a4c325cb9c52b88387f93d01ae86d42098f5efa7f9457388b5e74b6d28b2438d42d8b64703324d4aa25ab6aad153ae30cd2b2af4d5e5c00a8a2d0220c6116' ) = 'a3054427cdb13f164a610b348702724c808a0dcc' as NIST_SHA1_test_vector;
--#
-- source: suite/classic_hashing/t/func_sha1.test:80
SELECT * FROM t1 WHERE a=sha1('a');
--#
-- source: suite/classic_hashing/t/func_sha1.test:81
SELECT * FROM t1 WHERE a=sha2('a',224);
--#
-- source: suite/clone/t/ddl_sys_encrypt_file_copy.test:22
CREATE TABLE t1(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
TABLESPACE = tbs;
--#
-- source: suite/clone/t/ddl_sys_encrypt_file_copy.test:26
CREATE TABLE t2(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
TABLESPACE = tbs;
--#
-- source: suite/clone/t/ddl_truncate_same.test:106
select STATE, ERROR_NO, length(BINLOG_FILE) > 0, length(GTID_EXECUTED) > 0,
(BINLOG_POSITION > 0) from performance_schema.clone_status;
--#
-- source: suite/clone/t/ddl_truncate_same.test:115
SELECT count(*) from t1;
--#
-- source: suite/clone/t/ddl_truncate_same.test:116
SELECT col1, col2, col3 FROM t1 ORDER BY col1 LIMIT 10;
--#
-- source: suite/clone/t/ddl_truncate_same.test:117
SELECT col1, col2, col3 FROM t1 ORDER BY col1 DESC LIMIT 10;
--#
-- source: suite/clone/t/ddl_truncate_same.test:120
SELECT count(*) from t2;
--#
-- source: suite/clone/t/ddl_truncate_same.test:121
SELECT col1, col2, col3 FROM t2 ORDER BY col1 LIMIT 10;
--#
-- source: suite/clone/t/ddl_truncate_same.test:122
SELECT col1, col2, col3 FROM t2 ORDER BY col1 DESC LIMIT 10;
--#
-- source: suite/clone/t/error_archival.test:37
SELECT col1, col2, col3, SUBSTRING(col4, 1000, 32) FROM t1 ORDER BY col1 LIMIT 10;
--#
-- source: suite/clone/t/error_archival.test:38
SELECT col1, col2, col3, SUBSTRING(col4, 1000, 32) FROM t1 ORDER BY col1 DESC LIMIT 10;
--#
-- source: suite/clone/t/error_archival.test:42
SELECT col1, col2, col3, SUBSTRING(col4, 1000, 32) FROM t2 ORDER BY col1 LIMIT 10;
--#
-- source: suite/clone/t/error_archival.test:43
SELECT col1, col2, col3, SUBSTRING(col4, 1000, 32) FROM t2 ORDER BY col1 DESC LIMIT 10;
--#
-- source: suite/clone/t/error_archival.test:143
SELECT col1, col3, SUBSTRING(col4, 1000, 32) FROM t1 ORDER BY col1 LIMIT 10;
--#
-- source: suite/clone/t/error_archival.test:144
SELECT col1, col3, SUBSTRING(col4, 1000, 32) FROM t1 ORDER BY col1 DESC LIMIT 10;
--#
-- source: suite/clone/t/error_archival.test:148
SELECT col1, col3, SUBSTRING(col4, 1000, 32) FROM t2 ORDER BY col1 LIMIT 10;
--#
-- source: suite/clone/t/error_archival.test:149
SELECT col1, col3, SUBSTRING(col4, 1000, 32) FROM t2 ORDER BY col1 DESC LIMIT 10;
--#
-- source: suite/clone/t/error_ddl.test:67
INSERT INTO t1 values(10), (20), (30);
--#
-- source: suite/clone/t/error_ddl.test:68
SELECT * FROM t1 ORDER BY col1;
--#
-- source: suite/clone/t/error_ddl.test:103
CREATE TABLE t2(col1 int);
--#
-- source: suite/clone/t/error_ddl.test:104
INSERT INTO t2 VALUES(10), (20), (30);
--#
-- source: suite/clone/t/error_ddl.test:105
SELECT * FROM t2 ORDER BY col1;
--#
-- source: suite/clone/t/error_ddl_lock.test:60
UPDATE t1 SET col2 = col1 + 1000;
--#
-- source: suite/clone/t/error_ddl_lock.test:72
UPDATE t1 SET col3 = col2 + 1000;
--#
-- source: suite/clone/t/error_ddl_notification.test:14
CREATE TABLE t1(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB);
--#
-- source: suite/clone/t/error_ddl_notification.test:16
CREATE TABLE t2(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
ENCRYPTION = 'Y';
--#
-- source: suite/clone/t/error_features.test:32
CREATE TABLE t1(col1 INT PRIMARY KEY, col2 char(64));
--#
-- source: suite/clone/t/error_features.test:34
INSERT INTO t1 VALUES(10, 'clone row 1');
--#
-- source: suite/clone/t/error_features.test:35
INSERT INTO t1 VALUES(20, 'clone row 2');
--#
-- source: suite/clone/t/error_features.test:36
INSERT INTO t1 VALUES(30, 'clone row 3');
--#
-- source: suite/clone/t/error_features.test:44
SELECT USER, HOST, PRIV FROM mysql.global_grants
WHERE USER = 'user_clone' ORDER BY PRIV;
--#
-- source: suite/clone/t/error_features.test:49
SELECT user();
--#
-- source: suite/clone/t/error_features.test:71
SELECT * from t1 ORDER BY col1;
--#
-- source: suite/clone/t/error_features.test:97
select @@clone_valid_donor_list;
--#
-- source: suite/clone/t/error_features.test:143
CREATE TABLE t2(col1 INT PRIMARY KEY) TABLESPACE = tbs1;
--#
-- source: suite/clone/t/error_features.test:178
CREATE TABLE t1 (col1 INT PRIMARY KEY)  ENCRYPTION="Y";
--#
-- source: suite/clone/t/error_features.test:191
SELECT @@global.innodb_redo_log_encrypt ;
--#
-- source: suite/clone/t/error_features.test:192
SELECT @@global.innodb_undo_log_encrypt ;
--#
-- source: suite/clone/t/error_features.test:218
SELECT @@sql_require_primary_key into @saved_sql_require_primary_key;
--#
-- source: suite/clone/t/local_basic.test:15
CREATE TABLE t1(col1 INT PRIMARY KEY, col2 char(64), FULLTEXT KEY fts_index(col2));
--#
-- source: suite/clone/t/local_basic.test:23
SELECT count(*) FROM mysql.general_log;
--#
-- source: suite/clone/t/local_basic.test:24
SELECT count(*) FROM mysql.slow_log;
--#
-- source: suite/clone/t/local_basic.test:27
CREATE TABLE t_myisam(col1 INT PRIMARY KEY, col2 char(64)) ENGINE=MyISAM;
--#
-- source: suite/clone/t/local_basic.test:28
INSERT INTO t_myisam VALUES(10, 'myisam not cloned row 1');
--#
-- source: suite/clone/t/local_basic.test:29
SELECT * from t_myisam ORDER BY col1;
--#
-- source: suite/clone/t/local_basic.test:31
CREATE TABLE t_csv(col1 INT NOT NULL, col2 char(64) NOT NULL) ENGINE=CSV;
--#
-- source: suite/clone/t/local_basic.test:32
INSERT INTO t_csv VALUES(10, 'csv not cloned row 1');
--#
-- source: suite/clone/t/local_basic.test:33
SELECT * from t_csv ORDER BY col1;
--#
-- source: suite/clone/t/local_basic.test:37
CREATE TABLE non_innodb.t_myisam(col1 INT PRIMARY KEY, col2 char(64)) ENGINE=MyISAM;
--#
-- source: suite/clone/t/local_basic.test:38
INSERT INTO non_innodb.t_myisam VALUES(10, 'myisam not cloned row 1');
--#
-- source: suite/clone/t/local_basic.test:39
INSERT INTO non_innodb.t_myisam VALUES(20, 'myisam not cloned row 2');
--#
-- source: suite/clone/t/local_basic.test:40
INSERT INTO non_innodb.t_myisam VALUES(30, 'myisam not cloned row 3');
--#
-- source: suite/clone/t/local_basic.test:41
SELECT * from non_innodb.t_myisam ORDER BY col1;
--#
-- source: suite/clone/t/local_basic.test:43
CREATE TABLE non_innodb.t_csv(col1 INT NOT NULL, col2 char(64) NOT NULL) ENGINE=CSV;
--#
-- source: suite/clone/t/local_basic.test:44
INSERT INTO non_innodb.t_csv VALUES(10, 'csv not cloned row 1');
--#
-- source: suite/clone/t/local_basic.test:45
INSERT INTO non_innodb.t_csv VALUES(20, 'csv not cloned row 2');
--#
-- source: suite/clone/t/local_basic.test:46
INSERT INTO non_innodb.t_csv VALUES(30, 'csv not cloned row 3');
--#
-- source: suite/clone/t/local_basic.test:47
SELECT * from non_innodb.t_csv ORDER BY col1;
--#
-- source: suite/clone/t/local_basic.test:51
CREATE TABLE schema_read_only.t_myisam(col1 INT PRIMARY KEY, col2 char(64))
  ENGINE=MyISAM;
--#
-- source: suite/clone/t/local_basic.test:53
INSERT INTO schema_read_only.t_myisam VALUES(10, 'myisam not cloned row 1');
--#
-- source: suite/clone/t/local_basic.test:54
INSERT INTO schema_read_only.t_myisam VALUES(20, 'myisam not cloned row 2');
--#
-- source: suite/clone/t/local_basic.test:55
INSERT INTO schema_read_only.t_myisam VALUES(30, 'myisam not cloned row 3');
--#
-- source: suite/clone/t/local_basic.test:56
SELECT * from schema_read_only.t_myisam ORDER BY col1;
--#
-- source: suite/clone/t/local_basic.test:58
CREATE TABLE schema_read_only.t_csv(col1 INT NOT NULL, col2 char(64) NOT NULL)
  ENGINE=CSV;
--#
-- source: suite/clone/t/local_basic.test:60
INSERT INTO schema_read_only.t_csv VALUES(10, 'csv not cloned row 1');
--#
-- source: suite/clone/t/local_basic.test:61
INSERT INTO schema_read_only.t_csv VALUES(20, 'csv not cloned row 2');
--#
-- source: suite/clone/t/local_basic.test:62
INSERT INTO schema_read_only.t_csv VALUES(30, 'csv not cloned row 3');
--#
-- source: suite/clone/t/local_basic.test:63
SELECT * from schema_read_only.t_csv ORDER BY col1;
--#
-- source: suite/clone/t/local_basic.test:65
CREATE TABLE schema_read_only.t_innodb(col1 INT PRIMARY KEY, col2 char(64))
  ENGINE=InnoDB;
--#
-- source: suite/clone/t/local_basic.test:67
INSERT INTO schema_read_only.t_innodb VALUES(10, 'innodb cloned row 1');
--#
-- source: suite/clone/t/local_basic.test:68
INSERT INTO schema_read_only.t_innodb VALUES(20, 'innodb cloned row 2');
--#
-- source: suite/clone/t/local_basic.test:69
INSERT INTO schema_read_only.t_innodb VALUES(30, 'innodb cloned row 3');
--#
-- source: suite/clone/t/local_basic.test:70
SELECT * from schema_read_only.t_innodb ORDER BY col1;
--#
-- source: suite/clone/t/local_basic.test:95
SELECT PLUGIN_NAME, PLUGIN_STATUS FROM INFORMATION_SCHEMA.PLUGINS
WHERE PLUGIN_NAME LIKE '%clone%';
--#
-- source: suite/clone/t/local_basic.test:121
INSERT INTO t1 VALUES(40, 'clone row 4');
--#
-- source: suite/clone/t/local_basic.test:125
INSERT INTO t_myisam VALUES(40, 'myisam not cloned row 4');
--#
-- source: suite/clone/t/local_basic.test:128
INSERT INTO t_csv VALUES(40, 'csv not cloned row 4');
--#
-- source: suite/clone/t/local_basic.test:131
INSERT INTO non_innodb.t_myisam VALUES(40, 'myisam not cloned row 4');
--#
-- source: suite/clone/t/local_basic.test:134
INSERT INTO non_innodb.t_csv VALUES(40, 'csv not cloned row 4');
--#
-- source: suite/clone/t/local_basic.test:139
INSERT INTO schema_read_only.t_myisam VALUES(40, 'myisam not cloned row 4');
--#
-- source: suite/clone/t/local_basic.test:143
INSERT INTO schema_read_only.t_csv VALUES(40, 'csv not cloned row 4');
--#
-- source: suite/clone/t/local_basic.test:147
INSERT INTO schema_read_only.t_innodb VALUES(40, 'innodb cloned row 4');
--#
-- source: suite/clone/t/local_basic.test:170
DROP TABLE t_myisam;
--#
-- source: suite/clone/t/local_basic.test:171
DROP TABLE t_csv;
--#
-- source: suite/clone/t/local_basic.test:173
DROP TABLE non_innodb.t_myisam;
--#
-- source: suite/clone/t/local_basic.test:174
DROP TABLE non_innodb.t_csv;
--#
-- source: suite/clone/t/local_dml.test:25
SELECT TABLESPACE_NAME, FILE_NAME, FILE_TYPE, ENGINE
       FROM INFORMATION_SCHEMA.FILES
       WHERE FILE_NAME LIKE '%undo_00%'
       ORDER BY TABLESPACE_NAME;
--#
-- source: suite/clone/t/local_dml.test:49
CREATE TABLE t1(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
ROW_FORMAT = COMPRESSED;
--#
-- source: suite/clone/t/local_dml.test:51
CREATE TABLE t2(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
ROW_FORMAT = COMPRESSED;
--#
-- source: suite/clone/t/local_dml.test:187
SELECT NAME, SPACE_TYPE, STATE
       FROM INFORMATION_SCHEMA.INNODB_TABLESPACES
       WHERE SPACE_TYPE = 'Undo';
--#
-- source: suite/clone/t/local_dml.test:190
SELECT TABLESPACE_NAME, FILE_NAME, FILE_TYPE, ENGINE
       FROM INFORMATION_SCHEMA.FILES
       WHERE FILE_NAME LIKE '%undo_00%';
--#
-- source: suite/clone/t/local_encrypt.test:55
CREATE TABLE t1(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
ROW_FORMAT = COMPRESSED ENCRYPTION = "Y";
--#
-- source: suite/clone/t/local_encrypt.test:60
CREATE TABLE t2(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
ENCRYPTION="Y" TABLESPACE = tbs1;
--#
-- source: suite/clone/t/local_encrypt.test:74
CREATE TABLE t1(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
COMPRESSION = "LZ4"  ENCRYPTION = "Y";
--#
-- source: suite/clone/t/local_encrypt.test:84
CREATE TABLE t2(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
COMPRESSION = "ZLIB";
--#
-- source: suite/clone/t/local_features.test:28
CREATE TABLE t2(col1 INT PRIMARY KEY, col2 int, col3 varchar(64), col4 BLOB)
TABLESPACE = tbs1;
--#
-- source: suite/clone/t/local_xa.test:26
update t1 set col2 = 100;
--#
-- source: suite/clone/t/local_xa.test:59
SELECT col1, col2, col3, SUBSTRING(col4, 1000, 32) FROM t1 ORDER BY col1;
--#
-- source: suite/clone/t/monitor_progress.test:34
SELECT *
FROM performance_schema.setup_instruments
WHERE name LIKE "%stage/innodb/clone%"
OR name LIKE "statement/clone/%"
OR name LIKE "wait/io/file/innodb/innodb_clone_file"
ORDER BY NAME;
--#
-- source: suite/clone/t/monitor_progress.test:41
SELECT *
FROM performance_schema.setup_consumers
WHERE name LIKE "events_statements_%" OR name LIKE "events_stages_%"
ORDER BY NAME;
--#
-- source: suite/clone/t/monitor_progress.test:57
SELECT EVENT_NAME, TIMER_START > 0, TIMER_END > 0, TIMER_WAIT > 0,
SQL_TEXT, CURRENT_SCHEMA
FROM performance_schema.events_statements_history_long
WHERE event_name LIKE "statement/clone/%"
ORDER BY EVENT_NAME;
--#
-- source: suite/clone/t/monitor_progress.test:63
SELECT EVENT_NAME, TIMER_START > 0,
TIMER_END > 0, WORK_COMPLETED = WORK_ESTIMATED
FROM performance_schema.events_stages_history_long
WHERE event_name LIKE "%stage/innodb/clone%"
ORDER BY EVENT_NAME;
--#
-- source: suite/clone/t/remote_error_invalid_data_file_index.test:25
SELECT STATE, ERROR_NO > 0 AS error_set,
       LOCATE('Invalid Data File Index', ERROR_MESSAGE) > 0
       AS has_invalid_index
FROM performance_schema.clone_status;
--#
-- source: suite/collations/t/binary.test:8
CREATE TABLE t(id INT PRIMARY KEY AUTO_INCREMENT,
               col_aici VARCHAR(10) COLLATE utf8mb4_0900_ai_ci,
               col_bin VARCHAR(10) COLLATE utf8mb4_bin,
               col_0900_bin VARCHAR(10) COLLATE utf8mb4_0900_bin);
--#
-- source: suite/collations/t/binary.test:12
INSERT INTO t(col_aici)
VALUES ('abc'), ('ABC'), ('Abc'), ('abc '), ('ABC  '), ('Abc   ');
--#
-- source: suite/collations/t/binary.test:14
UPDATE t SET col_bin = col_aici, col_0900_bin = col_aici;
--#
-- source: suite/collations/t/binary.test:18
SELECT CONCAT('''', t1.col_aici, ''' = ''', t2.col_aici, '''')
  FROM t t1, t t2
  WHERE t1.col_aici = t2.col_bin
  ORDER BY t1.id, t2.id;
--#
-- source: suite/collations/t/binary.test:25
SELECT CONCAT('''', t1.col_aici, ''' = ''', t2.col_aici, '''')
  FROM t t1, t t2
  WHERE t1.col_aici = t2.col_0900_bin
  ORDER BY t1.id, t2.id;
--#
-- source: suite/collations/t/binary.test:32
SELECT CONCAT('''', t1.col_aici, ''' = ''', t2.col_aici, '''')
  FROM t t1, t t2
  WHERE t1.col_bin = t2.col_0900_bin
  ORDER BY t1.id, t2.id;
--#
-- source: suite/collations/t/binary.test:37
SELECT CONCAT('''', t1.col_aici, ''' = ''', t2.col_aici, '''')
  FROM t t1, t t2
  WHERE t1.col_0900_bin = t2.col_bin
  ORDER BY t1.id, t2.id;
--#
-- source: suite/collations/t/binary.test:45
SELECT col_aici FROM t UNION SELECT col_bin FROM t;
--#
-- source: suite/collations/t/binary.test:50
SELECT col_aici FROM t UNION SELECT col_0900_bin FROM t;
--#
-- source: suite/collations/t/binary.test:54
SELECT col_bin FROM t UNION SELECT col_0900_bin FROM t;
--#
-- source: suite/collations/t/binary.test:56
SELECT col_0900_bin FROM t UNION SELECT col_bin FROM t;
--#
-- source: suite/collations/t/binary.test:58
SELECT col_bin FROM t UNION SELECT col_0900_bin FROM t
  UNION SELECT col_aici FROM t;
--#
-- source: suite/collations/t/binary.test:64
SELECT col_aici COLLATE utf8mb4_0900_ai_ci FROM t
UNION
SELECT col_bin FROM t
UNION
SELECT col_0900_bin FROM t;
--#
-- source: suite/collations/t/binary.test:70
SELECT col_aici COLLATE utf8mb4_bin FROM t
UNION
SELECT col_bin FROM t
UNION
SELECT col_0900_bin FROM t;
--#
-- source: suite/collations/t/binary.test:76
SELECT col_aici COLLATE utf8mb4_0900_bin FROM t
UNION
SELECT col_bin FROM t
UNION
SELECT col_0900_bin FROM t;
--#
-- source: suite/collations/t/binary.test:86
SELECT col_aici FROM t
UNION
SELECT col_bin FROM t
UNION
SELECT col_0900_bin COLLATE utf8mb4_0900_ai_ci FROM t;
--#
-- source: suite/collations/t/binary.test:92
SELECT col_aici FROM t
UNION
SELECT col_bin FROM t
UNION
SELECT col_0900_bin COLLATE utf8mb4_bin FROM t;
--#
-- source: suite/collations/t/binary.test:98
SELECT col_aici FROM t
UNION
SELECT col_bin FROM t
UNION
SELECT col_0900_bin COLLATE utf8mb4_0900_bin FROM t;
--#
-- source: suite/collations/t/binary.test:108
CREATE TABLE t(x VARCHAR(10) BINARY);
--#
-- source: suite/collations/t/binary.test:109
SELECT COLLATION(MAX(x)) FROM t;
--#
-- source: suite/collations/t/bosnian.test:5
insert into unicode values (0x100004,'LJ','Bosnian LJ','Lu');
--#
-- source: suite/collations/t/bosnian.test:6
insert into unicode values (0x100005,'Lj','Bosnian Lj','Lt');
--#
-- source: suite/collations/t/bosnian.test:7
insert into unicode values (0x100006,'lj','Bosnian lj','Ll');
--#
-- source: suite/collations/t/bosnian.test:8
insert into unicode values (0x100007,'NJ','Bosnian NJ','Lu');
--#
-- source: suite/collations/t/bosnian.test:9
insert into unicode values (0x100008,'Nj','Bosnian Nj','Lt');
--#
-- source: suite/collations/t/bosnian.test:10
insert into unicode values (0x100009,'nj','Bosnian nj','Ll');
--#
-- source: suite/collations/t/bosnian.test:13
drop table if exists unicode;
--#
-- source: suite/collations/t/croatian.test:5
insert into unicode values (0x100004,'LJ','Croatian LJ','Lu');
--#
-- source: suite/collations/t/croatian.test:6
insert into unicode values (0x100005,'Lj','Croatian Lj','Lt');
--#
-- source: suite/collations/t/croatian.test:7
insert into unicode values (0x100006,'lj','Croatian lj','Ll');
--#
-- source: suite/collations/t/croatian.test:8
insert into unicode values (0x100007,'NJ','Croatian NJ','Lu');
--#
-- source: suite/collations/t/croatian.test:9
insert into unicode values (0x100008,'Nj','Croatian Nj','Lt');
--#
-- source: suite/collations/t/croatian.test:10
insert into unicode values (0x100009,'nj','Croatian nj','Ll');
--#
-- source: suite/collations/t/czech.test:2
insert into unicode values (0x100001,'CH','Czech CH','Lu');
--#
-- source: suite/collations/t/czech.test:3
insert into unicode values (0x100002,'Ch','Czech Ch','Lt');
--#
-- source: suite/collations/t/czech.test:4
insert into unicode values (0x100003,'ch','Czech ch','Ll');
--#
-- source: suite/collations/t/danish.test:2
insert into unicode values (0x100001,'AA','Danish AA','Lu');
--#
-- source: suite/collations/t/danish.test:3
insert into unicode values (0x100002,'Aa','Danish Aa','Lt');
--#
-- source: suite/collations/t/danish.test:4
insert into unicode values (0x100003,'aa','Danish aa','Ll');
--#
-- source: suite/collations/t/galician.test:2
insert into unicode values (0x100001,'CH','Galician CH','Lu');
--#
-- source: suite/collations/t/galician.test:3
insert into unicode values (0x100002,'Ch','Galician Ch','Lt');
--#
-- source: suite/collations/t/galician.test:4
insert into unicode values (0x100003,'ch','Galician ch','Ll');
--#
-- source: suite/collations/t/galician.test:5
insert into unicode values (0x100004,'LL','Galician LL','Lu');
--#
-- source: suite/collations/t/galician.test:6
insert into unicode values (0x100005,'Ll','Galician Ll','Lt');
--#
-- source: suite/collations/t/galician.test:7
insert into unicode values (0x100006,'ll','Galician ll','Ll');
--#
-- source: suite/collations/t/german.test:2
insert into unicode values (0x100001,'ae','German ae','Ll');
--#
-- source: suite/collations/t/german.test:3
insert into unicode values (0x100002,'Ae','German Ae','Lt');
--#
-- source: suite/collations/t/german.test:4
insert into unicode values (0x100003,'AE','German AE','Lu');
--#
-- source: suite/collations/t/german.test:5
insert into unicode values (0x100004,'OE','German OE','Lu');
--#
-- source: suite/collations/t/german.test:6
insert into unicode values (0x100005,'Oe','German Oe','Lt');
--#
-- source: suite/collations/t/german.test:7
insert into unicode values (0x100006,'oe','German oe','Ll');
--#
-- source: suite/collations/t/german.test:8
insert into unicode values (0x100007,'UE','German UE','Lu');
--#
-- source: suite/collations/t/german.test:9
insert into unicode values (0x100008,'Ue','German Ue','Lt');
--#
-- source: suite/collations/t/german.test:10
insert into unicode values (0x100009,'ue','German ue','Ll');
--#
-- source: suite/collations/t/hungarian.test:2
insert into unicode values (0x100001,'cs','Hungarian cs','Ll');
--#
-- source: suite/collations/t/hungarian.test:3
insert into unicode values (0x100002,'Cs','Hungarian Cs','Lt');
--#
-- source: suite/collations/t/hungarian.test:4
insert into unicode values (0x100003,'CS','Hungarian CS','Lu');
--#
-- source: suite/collations/t/hungarian.test:5
insert into unicode values (0x100004,'DZ','Hungarian DZ','Lu');
--#
-- source: suite/collations/t/hungarian.test:6
insert into unicode values (0x100005,'Dz','Hungarian Dz','Lt');
--#
-- source: suite/collations/t/hungarian.test:7
insert into unicode values (0x100006,'dz','Hungarian dz','Ll');
--#
-- source: suite/collations/t/hungarian.test:8
insert into unicode values (0x100007,'DZS','Hungarian DZS','Lu');
--#
-- source: suite/collations/t/hungarian.test:9
insert into unicode values (0x100008,'Dzs','Hungarian Dzs','Lt');
--#
-- source: suite/collations/t/hungarian.test:10
insert into unicode values (0x100009,'dzs','Hungarian dzs','Ll');
--#
-- source: suite/collations/t/hungarian.test:11
insert into unicode values (0x10000A,'GY','Hungarian GY','Lu');
--#
-- source: suite/collations/t/hungarian.test:12
insert into unicode values (0x10000B,'Gy','Hungarian Gy','Lt');
--#
-- source: suite/collations/t/hungarian.test:13
insert into unicode values (0x10000C,'gy','Hungarian gy','Ll');
--#
-- source: suite/collations/t/hungarian.test:14
insert into unicode values (0x10000D,'NY','Hungarian NY','Lu');
--#
-- source: suite/collations/t/hungarian.test:15
insert into unicode values (0x10000E,'Ny','Hungarian Ny','Lt');
--#
-- source: suite/collations/t/hungarian.test:16
insert into unicode values (0x10000F,'ny','Hungarian ny','Ll');
--#
-- source: suite/collations/t/hungarian.test:17
insert into unicode values (0x100010,'LY','Hungarian LY','Lu');
--#
-- source: suite/collations/t/hungarian.test:18
insert into unicode values (0x100011,'Ly','Hungarian Ly','Lt');
--#
-- source: suite/collations/t/hungarian.test:19
insert into unicode values (0x100012,'ly','Hungarian ly','Ll');
--#
-- source: suite/collations/t/hungarian.test:20
insert into unicode values (0x100013,'SZ','Hungarian SZ','Lu');
--#
-- source: suite/collations/t/hungarian.test:21
insert into unicode values (0x100014,'Sz','Hungarian Sz','Lt');
--#
-- source: suite/collations/t/hungarian.test:22
insert into unicode values (0x100015,'sz','Hungarian sz','Ll');
--#
-- source: suite/collations/t/hungarian.test:23
insert into unicode values (0x100016,'TY','Hungarian TY','Lu');
--#
-- source: suite/collations/t/hungarian.test:24
insert into unicode values (0x100017,'Ty','Hungarian Ty','Lt');
--#
-- source: suite/collations/t/hungarian.test:25
insert into unicode values (0x100018,'ty','Hungarian ty','Ll');
--#
-- source: suite/collations/t/hungarian.test:26
insert into unicode values (0x100019,'ZS','Hungarian ZS','Lu');
--#
-- source: suite/collations/t/hungarian.test:27
insert into unicode values (0x10001A,'Zs','Hungarian Zs','Lt');
--#
-- source: suite/collations/t/hungarian.test:28
insert into unicode values (0x10001B,'zs','Hungarian zs','Ll');
--#
-- source: suite/collations/t/hungarian.test:29
insert into unicode values (0x10001C,'CCS','Hungarian CCS','Lu');
--#
-- source: suite/collations/t/hungarian.test:30
insert into unicode values (0x10001D,'Ccs','Hungarian Ccs','Lt');
--#
-- source: suite/collations/t/hungarian.test:31
insert into unicode values (0x10001E,'ccs','Hungarian ccs','Ll');
--#
-- source: suite/collations/t/hungarian.test:32
insert into unicode values (0x10001F,'DDZ','Hungarian DDZ','Lu');
--#
-- source: suite/collations/t/hungarian.test:33
insert into unicode values (0x100020,'Ddz','Hungarian Ddz','Lt');
--#
-- source: suite/collations/t/hungarian.test:34
insert into unicode values (0x100021,'ddz','Hungarian ddz','Ll');
--#
-- source: suite/collations/t/hungarian.test:35
insert into unicode values (0x100022,'DDZS','Hungarian DDZS','Lu');
--#
-- source: suite/collations/t/hungarian.test:36
insert into unicode values (0x100023,'Ddzs','Hungarian Ddzs','Lt');
--#
-- source: suite/collations/t/hungarian.test:37
insert into unicode values (0x100024,'ddzs','Hungarian ddzs','Ll');
--#
-- source: suite/collations/t/hungarian.test:38
insert into unicode values (0x100025,'DDZS','Hungarian DDZS','Lu');
--#
-- source: suite/collations/t/hungarian.test:39
insert into unicode values (0x100026,'Ddzs','Hungarian Ddzs','Lt');
--#
-- source: suite/collations/t/hungarian.test:40
insert into unicode values (0x100027,'ddzs','Hungarian ddzs','Ll');
--#
-- source: suite/collations/t/hungarian.test:41
insert into unicode values (0x100028,'GGY','Hungarian GGY','Lu');
--#
-- source: suite/collations/t/hungarian.test:42
insert into unicode values (0x100029,'Ggy','Hungarian Ggy','Lt');
--#
-- source: suite/collations/t/hungarian.test:43
insert into unicode values (0x10002A,'ggy','Hungarian ggy','Ll');
--#
-- source: suite/collations/t/hungarian.test:44
insert into unicode values (0x10002B,'LLY','Hungarian LLY','Lu');
--#
-- source: suite/collations/t/hungarian.test:45
insert into unicode values (0x10002C,'Lly','Hungarian Lly','Lt');
--#
-- source: suite/collations/t/hungarian.test:46
insert into unicode values (0x10002D,'lly','Hungarian lly','Ll');
--#
-- source: suite/collations/t/hungarian.test:47
insert into unicode values (0x10002E,'NNY','Hungarian NNY','Lu');
--#
-- source: suite/collations/t/hungarian.test:48
insert into unicode values (0x10002F,'Nny','Hungarian Nny','Lt');
--#
-- source: suite/collations/t/hungarian.test:49
insert into unicode values (0x100030,'nny','Hungarian nny','Ll');
--#
-- source: suite/collations/t/hungarian.test:50
insert into unicode values (0x100031,'SSZ','Hungarian SSZ','Lu');
--#
-- source: suite/collations/t/hungarian.test:51
insert into unicode values (0x100032,'Ssz','Hungarian Ssz','Lt');
--#
-- source: suite/collations/t/hungarian.test:52
insert into unicode values (0x100033,'ssz','Hungarian ssz','Ll');
--#
-- source: suite/collations/t/hungarian.test:53
insert into unicode values (0x100034,'TTY','Hungarian TTY','Lu');
--#
-- source: suite/collations/t/hungarian.test:54
insert into unicode values (0x100035,'Tty','Hungarian Tty','Lt');
--#
-- source: suite/collations/t/hungarian.test:55
insert into unicode values (0x100036,'tty','Hungarian tty','Ll');
--#
-- source: suite/collations/t/hungarian.test:56
insert into unicode values (0x100037,'ZZS','Hungarian ZZS','Lu');
--#
-- source: suite/collations/t/hungarian.test:57
insert into unicode values (0x100038,'Zzs','Hungarian Zzs','Lt');
--#
-- source: suite/collations/t/hungarian.test:58
insert into unicode values (0x100039,'zzs','Hungarian zzs','Ll');
--#
-- source: suite/collations/t/norwegian_bokmal.test:2
insert into unicode values (0x100001,'AA','Norwegian AA','Lu');
--#
-- source: suite/collations/t/norwegian_bokmal.test:3
insert into unicode values (0x100002,'Aa','Norwegian Aa','Lt');
--#
-- source: suite/collations/t/norwegian_bokmal.test:4
insert into unicode values (0x100003,'aa','Norwegian aa','Ll');
--#
-- source: suite/collations/t/serbian_latn.test:5
insert into unicode values (0x100004,'LJ','Serbian with Latin LJ','Lu');
--#
-- source: suite/collations/t/serbian_latn.test:6
insert into unicode values (0x100005,'Lj','Serbian with Latin Lj','Lt');
--#
-- source: suite/collations/t/serbian_latn.test:7
insert into unicode values (0x100006,'lj','Serbian with Latin lj','Ll');
--#
-- source: suite/collations/t/serbian_latn.test:8
insert into unicode values (0x100007,'NJ','Serbian with Latin NJ','Lu');
--#
-- source: suite/collations/t/serbian_latn.test:9
insert into unicode values (0x100008,'Nj','Serbian with Latin Nj','Lt');
--#
-- source: suite/collations/t/serbian_latn.test:10
insert into unicode values (0x100009,'nj','Serbian with Latin nj','Ll');
--#
-- source: suite/collations/t/slovak.test:2
insert into unicode values (0x100001,'CH','Slovakian CH','Lu');
--#
-- source: suite/collations/t/slovak.test:3
insert into unicode values (0x100002,'Ch','Slovakian Ch','Lt');
--#
-- source: suite/collations/t/slovak.test:4
insert into unicode values (0x100003,'ch','Slovakian ch','Ll');
--#
-- source: suite/collations/t/spanish.test:2
insert into unicode values (0x100001,'CH','Spanish CH','Lu');
--#
-- source: suite/collations/t/spanish.test:3
insert into unicode values (0x100002,'Ch','Spanish Ch','Lt');
--#
-- source: suite/collations/t/spanish.test:4
insert into unicode values (0x100003,'ch','Spanish ch','Ll');
--#
-- source: suite/collations/t/spanish.test:5
insert into unicode values (0x100004,'LL','Spanish LL','Lu');
--#
-- source: suite/collations/t/spanish.test:6
insert into unicode values (0x100005,'Ll','Spanish Ll','Lt');
--#
-- source: suite/collations/t/spanish.test:7
insert into unicode values (0x100006,'ll','Spanish ll','Ll');
--#
-- source: suite/collations/t/vietnamese.test:2
insert into unicode values (0x100001,'GH','Vietnamese GH','Lu');
--#
-- source: suite/collations/t/vietnamese.test:3
insert into unicode values (0x100002,'Gh','Vietnamese Gh','Lt');
--#
-- source: suite/collations/t/vietnamese.test:4
insert into unicode values (0x100003,'gh','Vietnamese gh','Ll');
--#
-- source: suite/collations/t/vietnamese.test:5
insert into unicode values (0x100004,'GI','Vietnamese GI','Lu');
--#
-- source: suite/collations/t/vietnamese.test:6
insert into unicode values (0x100005,'Gi','Vietnamese Gi','Lt');
--#
-- source: suite/collations/t/vietnamese.test:7
insert into unicode values (0x100006,'gi','Vietnamese gi','Ll');
--#
-- source: suite/collations/t/vietnamese.test:8
insert into unicode values (0x100007,'KH','Vietnamese KH','Lu');
--#
-- source: suite/collations/t/vietnamese.test:9
insert into unicode values (0x100008,'Kh','Vietnamese Kh','Lt');
--#
-- source: suite/collations/t/vietnamese.test:10
insert into unicode values (0x100009,'kh','Vietnamese kh','Ll');
--#
-- source: suite/collations/t/vietnamese.test:11
insert into unicode values (0x10000A,'NH','Vietnamese NH','Lu');
--#
-- source: suite/collations/t/vietnamese.test:12
insert into unicode values (0x10000B,'Nh','Vietnamese Nh','Lt');
--#
-- source: suite/collations/t/vietnamese.test:13
insert into unicode values (0x10000C,'nh','Vietnamese nh','Ll');
--#
-- source: suite/collations/t/vietnamese.test:14
insert into unicode values (0x10000D,'NG','Vietnamese NG','Lu');
--#
-- source: suite/collations/t/vietnamese.test:15
insert into unicode values (0x10000E,'Ng','Vietnamese Ng','Lt');
--#
-- source: suite/collations/t/vietnamese.test:16
insert into unicode values (0x10000F,'ng','Vietnamese ng','Ll');
--#
-- source: suite/collations/t/vietnamese.test:17
insert into unicode values (0x100010,'NGH','Vietnamese NGH','Lu');
