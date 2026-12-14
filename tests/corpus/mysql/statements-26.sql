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
-- source: t/window_functions.test:1569
SELECT COUNT(*) OVER (ORDER BY i RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) FROM  t;
--#
-- source: t/window_functions.test:1570
SELECT COUNT(*) OVER (ORDER BY i RANGE BETWEEN UNBOUNDED PRECEDING AND 2 PRECEDING) FROM  t;
--#
-- source: t/window_functions.test:1571
SELECT COUNT(*) OVER (ORDER BY i RANGE BETWEEN UNBOUNDED PRECEDING AND 2 FOLLOWING) FROM  t;
--#
-- source: t/window_functions.test:1573
SELECT COUNT(*) OVER (ORDER BY i DESC RANGE BETWEEN 1 FOLLOWING AND UNBOUNDED FOLLOWING) FROM t;
--#
-- source: t/window_functions.test:1574
SELECT COUNT(*) OVER (ORDER BY i DESC RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING) FROM t;
--#
-- source: t/window_functions.test:1575
SELECT COUNT(*) OVER (ORDER BY i DESC RANGE BETWEEN 1 PRECEDING AND 2 FOLLOWING) FROM t;
--#
-- source: t/window_functions.test:1576
SELECT COUNT(*) OVER (ORDER BY i DESC RANGE BETWEEN 1 PRECEDING AND UNBOUNDED FOLLOWING) FROM  t;
--#
-- source: t/window_functions.test:1577
SELECT COUNT(*) OVER (ORDER BY i DESC RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING) FROM  t;
--#
-- source: t/window_functions.test:1578
SELECT COUNT(*) OVER (ORDER BY i DESC RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) FROM  t;
--#
-- source: t/window_functions.test:1579
SELECT COUNT(*) OVER (ORDER BY i DESC RANGE BETWEEN UNBOUNDED PRECEDING AND 2 PRECEDING) FROM  t;
--#
-- source: t/window_functions.test:1580
SELECT COUNT(*) OVER (ORDER BY i DESC RANGE BETWEEN UNBOUNDED PRECEDING AND 2 FOLLOWING) FROM  t;
--#
-- source: t/window_functions.test:1594
INSERT INTO t VALUES (2,1,1);
--#
-- source: t/window_functions.test:1596
INSERT INTO t VALUES (2,1,2);
--#
-- source: t/window_functions.test:1597
INSERT INTO t VALUES (2,2,1);
--#
-- source: t/window_functions.test:1598
INSERT INTO t VALUES (2,2,2);
--#
-- source: t/window_functions.test:1599
SELECT *, RANK() OVER (ORDER BY i,j,k) AS O_IJK,
          RANK() OVER (ORDER BY j) AS O_J,
          RANK() OVER (ORDER BY k,j) AS O_KJ FROM t ORDER BY i,j,k;
--#
-- source: t/window_functions.test:1611
CREATE TABLE t1 (s1 INT, s2 CHAR(5));
--#
-- source: t/window_functions.test:1613
INSERT INTO t1 VALUES (NULL, NULL);
--#
-- source: t/window_functions.test:1616
INSERT INTO t1 VALUES (2, 'b');
--#
-- source: t/window_functions.test:1617
INSERT INTO t1 VALUES (-1, '');
--#
-- source: t/window_functions.test:1622
SELECT ROW_NUMBER() OVER ();
--#
-- source: t/window_functions.test:1624
SELECT 1 AS a, ROW_NUMBER() OVER (ORDER BY a) FROM dual;
--#
-- source: t/window_functions.test:1626
SELECT *, ABS(ROW_NUMBER() OVER (ORDER BY s1,s2))
 - ROW_NUMBER() OVER (ORDER BY s1,s2) AS X FROM t1;
--#
-- source: t/window_functions.test:1628
SELECT RANK() OVER (ORDER BY AVG(s1)) FROM t1;
--#
-- source: t/window_functions.test:1633
SELECT COUNT(*) OVER (ORDER BY s2) FROM t1 WHERE s2 IS NULL;
--#
-- source: t/window_functions.test:1635
SELECT * FROM (
  SELECT *,DENSE_RANK() OVER (ORDER BY s2 DESC),
           DENSE_RANK() OVER (ORDER BY s2) FROM t1
           ) alias ORDER BY s1,s2;
--#
-- source: t/window_functions.test:1640
SELECT * FROM (
  SELECT *, SUM(s1) OVER (ORDER BY s1) FROM t1 ORDER BY s1
         ) alias ORDER BY s1,s2;
--#
-- source: t/window_functions.test:1644
SELECT AVG(s1), RANK() OVER (ORDER BY s1) FROM t1;
--#
-- source: t/window_functions.test:1651
SELECT *, AVG(s1) OVER () FROM t1;
--#
-- source: t/window_functions.test:1652
SELECT *, AVG(s1) OVER (ROWS UNBOUNDED PRECEDING) FROM t1;
--#
-- source: t/window_functions.test:1657
CREATE TABLE t (a INT, b INT, c INT);
--#
-- source: t/window_functions.test:1664
INSERT INTO t VALUES (1,3,1);
--#
-- source: t/window_functions.test:1665
INSERT INTO t VALUES (1,3,2);
--#
-- source: t/window_functions.test:1666
INSERT INTO t VALUES (1,3,3);
--#
-- source: t/window_functions.test:1669
INSERT INTO t VALUES (2,1,3);
--#
-- source: t/window_functions.test:1672
INSERT INTO t VALUES (2,2,3);
--#
-- source: t/window_functions.test:1673
INSERT INTO t VALUES (2,3,1);
--#
-- source: t/window_functions.test:1674
INSERT INTO t VALUES (2,3,2);
--#
-- source: t/window_functions.test:1675
INSERT INTO t VALUES (2,3,3);
--#
-- source: t/window_functions.test:1679
SELECT * FROM t ORDER BY RANK() OVER (ORDER BY a DESC,b,c);
--#
-- source: t/window_functions.test:1681
SELECT *, RANK() OVER (ORDER BY a DESC,b,c) AS `rank` FROM t ORDER BY `rank`;
--#
-- source: t/window_functions.test:1684
SELECT * FROM t WHERE 1 = RANK() OVER (ORDER BY a);
--#
-- source: t/window_functions.test:1686
SELECT * FROM t HAVING 1 = rank() OVER (ORDER BY a);
--#
-- source: t/window_functions.test:1688
SELECT 1 FROM t HAVING 1=(SELECT 1 FROM (SELECT 1) foo) AND COUNT(a) OVER ();
--#
-- source: t/window_functions.test:1696
CREATE TABLE tb(a LONGBLOB NOT NULL);
--#
-- source: t/window_functions.test:1697
INSERT INTO tb VALUES ('1'), ('2'), ('3'), ('4'), ('5');
--#
-- source: t/window_functions.test:1699
SELECT (SELECT 1 FROM tb WHERE (SELECT 1 FROM tb WHERE FIRST_VALUE(a) OVER()));
--#
-- source: t/window_functions.test:1704
(select a from t) union (select a from t) order by (row_number() over ());
--#
-- source: t/window_functions.test:1706
(select a from t) union (select a from t) order by (1+row_number() over ());
--#
-- source: t/window_functions.test:1708
(select a from t) union (select a from t order by (row_number() over ()));
--#
-- source: t/window_functions.test:1718
SELECT count(*) OVER w FROM t WINDOW w AS (ORDER BY a), w AS (ORDER BY b);
--#
-- source: t/window_functions.test:1722
SELECT RANK() OVER (ORDER BY 1) FROM t;
--#
-- source: t/window_functions.test:1724
SELECT * FROM (
  SELECT a,b,c, RANK() OVER (ORDER BY 1*1) FROM t
  ) alias ORDER BY a,b,c;
--#
-- source: t/window_functions.test:1729
SELECT * FROM (SELECT count(*) OVER (), sum(c) OVER () AS sum1, a from t) as alias;
--#
-- source: t/window_functions.test:1732
SELECT * FROM (SELECT count(*) OVER () + sum(c) OVER () AS sum1, a from t) as alias;
--#
-- source: t/window_functions.test:1736
SELECT * FROM (SELECT SUM(b) OVER (), a FROM t) AS alias;
--#
-- source: t/window_functions.test:1738
SELECT * FROM (SELECT SUM(b) OVER (), b FROM t) AS alias;
--#
-- source: t/window_functions.test:1743
SELECT a, b, c, rank() OVER ( w  ORDER BY c DESC )  FROM t WINDOW w AS (ORDER BY a);
--#
-- source: t/window_functions.test:1747
SELECT SUM(DISTINCT b) OVER () FROM t;
--#
-- source: t/window_functions.test:1751
SELECT SUM(b) OVER (ORDER by a GROUPS 2 PRECEDING) FROM t;
--#
-- source: t/window_functions.test:1754
UPDATE t set a= SUM(b) OVER ();
--#
-- source: t/window_functions.test:1756
DELETE FROM t WHERE SUM(b) OVER () = 10;
--#
-- source: t/window_functions.test:1760
SELECT SUM(b) OVER (ORDER by a ROWS 2 PRECEDING EXCLUDE CURRENT ROW) FROM t;
--#
-- source: t/window_functions.test:1762
SELECT SUM(b) OVER (ORDER by a ROWS 2 PRECEDING EXCLUDE TIES) FROM t;
--#
-- source: t/window_functions.test:1764
SELECT SUM(b) OVER (ORDER by a ROWS 2 PRECEDING EXCLUDE GROUP) FROM t;
--#
-- source: t/window_functions.test:1766
SELECT SUM(b) OVER (ORDER by a ROWS 2 PRECEDING EXCLUDE NO OTHERS) FROM t;
--#
-- source: t/window_functions.test:1770
SELECT a, b, FIRST_VALUE(SUM(a+b) OVER()) OVER () AS sum FROM t;
--#
-- source: t/window_functions.test:1772
SELECT a, b, FIRST_VALUE(1+SUM(a+b) OVER()) OVER () AS sum FROM t;
--#
-- source: t/window_functions.test:1774
SELECT a, b, SUM(1+SUM(a+b) OVER()) OVER () AS sum FROM t;
--#
-- source: t/window_functions.test:1777
SELECT a, b, FIRST_VALUE(a) OVER (PARTITION BY ROW_NUMBER() OVER ()) AS sum FROM t;
--#
-- source: t/window_functions.test:1779
SELECT a, b, FIRST_VALUE(a) OVER (PARTITION BY 1+ROW_NUMBER() OVER ()) AS sum FROM t;
--#
-- source: t/window_functions.test:1781
SELECT a, b, FIRST_VALUE(a) OVER (ORDER BY ROW_NUMBER() OVER ()) AS sum FROM t;
--#
-- source: t/window_functions.test:1791
DROP TABLE t, t_time;
--#
-- source: t/window_functions.test:1794
CREATE TABLE t(a int, b int);
--#
-- source: t/window_functions.test:1797
INSERT INTO t VALUES (3,2);
--#
-- source: t/window_functions.test:1798
INSERT INTO t VALUES (4,2);
--#
-- source: t/window_functions.test:1799
INSERT INTO t VALUES (5,3);
--#
-- source: t/window_functions.test:1800
INSERT INTO t VALUES (6,3);
--#
-- source: t/window_functions.test:1802
SELECT SUM(a) OVER (ORDER BY b) FROM t;
--#
-- source: t/window_functions.test:1803
SELECT COUNT(*) OVER (ORDER BY b) FROM t;
--#
-- source: t/window_functions.test:1804
SELECT AVG(b) OVER (ORDER BY b) FROM t;
--#
-- source: t/window_functions.test:1805
SELECT a,b,LAST_VALUE(a) OVER (ORDER BY b,a) FROM t;
--#
-- source: t/window_functions.test:1806
SELECT NTILE(2) OVER (ORDER BY b) FROM t;
--#
-- source: t/window_functions.test:1815
SELECT a, b, COUNT(a) OVER w count,
             SUM(a) OVER w sum,
             AVG(a) over w average,
             LAST_VALUE(a) OVER w lastval FROM t1
   WINDOW w as (PARTITION BY a ORDER BY b ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/window_functions.test:1823
SELECT a, b, COUNT(a) OVER w count,
             SUM(a) OVER w sum,
             AVG(a) OVER w average,
             LAST_VALUE(a) OVER w lastval FROM t1
   WINDOW w as (PARTITION BY a ORDER BY b ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/window_functions.test:1829
SELECT a, b, COUNT(a) OVER w count,
             SUM(a) OVER w sum,
             AVG(a) OVER w average,
             LAST_VALUE(a) OVER w lastval FROM t1
   WINDOW w as (PARTITION BY a ORDER BY b ROWS BETWEEN 1 PRECEDING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:1838
CREATE TABLE ta (a INT(11) DEFAULT NULL, b INT(11) DEFAULT NULL);
--#
-- source: t/window_functions.test:1839
INSERT INTO  ta VALUES (1,1);
--#
-- source: t/window_functions.test:1840
INSERT INTO  ta VALUES (1,2);
--#
-- source: t/window_functions.test:1841
INSERT INTO  ta VALUES (1,3);
--#
-- source: t/window_functions.test:1842
INSERT INTO  ta VALUES (2,1);
--#
-- source: t/window_functions.test:1843
INSERT INTO  ta VALUES (2,2);
--#
-- source: t/window_functions.test:1844
INSERT INTO  ta VALUES (2,3);
--#
-- source: t/window_functions.test:1845
SELECT last_value(b) OVER (ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) FROM ta;
--#
-- source: t/window_functions.test:1849
CREATE TABLE t(d DOUBLE);
--#
-- source: t/window_functions.test:1850
INSERT INTO t VALUES (1.0);
--#
-- source: t/window_functions.test:1851
INSERT INTO t VALUES (2.0);
--#
-- source: t/window_functions.test:1852
INSERT INTO t VALUES (3.0);
--#
-- source: t/window_functions.test:1853
SELECT SUM(d) OVER w, COUNT(*) OVER w FROM t WINDOW W AS (ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:1858
INSERT INTO t1(d, id, sex) VALUES (1.0, 1, 'M');
--#
-- source: t/window_functions.test:1859
INSERT INTO t1(d, id, sex) VALUES (2.0, 2, 'F');
--#
-- source: t/window_functions.test:1860
INSERT INTO t1(d, id, sex) VALUES (3.0, 3, 'F');
--#
-- source: t/window_functions.test:1861
INSERT INTO t1(d, id, sex) VALUES (4.0, 4, 'F');
--#
-- source: t/window_functions.test:1862
INSERT INTO t1(d, id, sex) VALUES (5.0, 5, 'M');
--#
-- source: t/window_functions.test:1863
INSERT INTO t1(d, id, sex) VALUES (NULL, NULL, 'M');
--#
-- source: t/window_functions.test:1864
INSERT INTO t1(d, id, sex) VALUES (10.0, 10, NULL);
--#
-- source: t/window_functions.test:1866
INSERT INTO t1(d, id, sex) VALUES (11.0, 11, NULL);
--#
-- source: t/window_functions.test:1868
SELECT id, AVG(id) over w `avg`, SUM(id) OVER w `sum`, COUNT(*) OVER w cnt FROM t1 WINDOW w as (ORDER BY id RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:1870
SELECT d, AVG(d) over w `avg`, SUM(d) OVER w `sum`, COUNT(*) OVER w cnt FROM t1 WINDOW w as (ORDER BY d RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:1877
CREATE TABLE t (i char(10), j int);
--#
-- source: t/window_functions.test:1878
INSERT INTO t VALUES('A', 1);
--#
-- source: t/window_functions.test:1879
INSERT INTO t VALUES('A', 3);
--#
-- source: t/window_functions.test:1880
INSERT INTO t VALUES('A', 5);
--#
-- source: t/window_functions.test:1881
INSERT INTO t VALUES('B', 1);
--#
-- source: t/window_functions.test:1882
INSERT INTO t VALUES('B', 7);
--#
-- source: t/window_functions.test:1883
SELECT i, j, SUM(j) OVER w FROM t
       WINDOW w AS (PARTITION BY i ORDER BY j
                    ROWS BETWEEN UNBOUNDED PRECEDING AND 1 FOLLOWING);
--#
-- source: t/window_functions.test:1890
CREATE TABLE t1 (t1_id INT) ;
--#
-- source: t/window_functions.test:1891
INSERT INTO t1 (t1_id) VALUES (1);
--#
-- source: t/window_functions.test:1892
INSERT INTO t1 (t1_id) VALUES (2);
--#
-- source: t/window_functions.test:1893
INSERT INTO t1 (t1_id) VALUES (3);
--#
-- source: t/window_functions.test:1894
INSERT INTO t1 (t1_id) VALUES (4);
--#
-- source: t/window_functions.test:1895
INSERT INTO t1 (t1_id) VALUES (5);
--#
-- source: t/window_functions.test:1899
SELECT t1_id, ROW_NUMBER() OVER () FROM t1;
--#
-- source: t/window_functions.test:1901
EXPLAIN FORMAT=JSON SELECT t1_id, ROW_NUMBER() OVER () FROM t1;
--#
-- source: t/window_functions.test:1904
SET SQL_BUFFER_RESULT=TRUE;
--#
-- source: t/window_functions.test:1914
SET SQL_BUFFER_RESULT=FALSE;
--#
-- source: t/window_functions.test:1920
INSERT INTO t1 VALUES(1),(1),(2),(2);
--#
-- source: t/window_functions.test:1922
SELECT (SELECT COUNT(a) OVER (PARTITION BY a) FROM t1) FROM t1;
--#
-- source: t/window_functions.test:1925
SELECT SUM(1) OVER ();
--#
-- source: t/window_functions.test:1926
SELECT SUM(1.2) OVER ();
--#
-- source: t/window_functions.test:1927
SELECT SUM(CAST(4 as JSON)) OVER ();
--#
-- source: t/window_functions.test:1928
SELECT SUM('e') OVER ();
--#
-- source: t/window_functions.test:1929
SELECT SUM(1)   OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1930
SELECT SUM(1.2) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1931
SELECT SUM(CAST(4 as JSON)) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1932
SELECT SUM('e') OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1934
SELECT AVG(1) OVER ();
--#
-- source: t/window_functions.test:1935
SELECT AVG(1.2) OVER ();
--#
-- source: t/window_functions.test:1936
SELECT AVG(CAST(4 as JSON)) OVER ();
--#
-- source: t/window_functions.test:1937
SELECT AVG('e') OVER ();
--#
-- source: t/window_functions.test:1938
SELECT AVG(1)   OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1939
SELECT AVG(1.2) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1940
SELECT AVG(CAST(4 as JSON)) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1941
SELECT AVG('e') OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1946
SELECT i FROM t1 WHERE i IN ( SELECT CAST(  SUM(i) OVER (ROWS CURRENT ROW) AS UNSIGNED) FROM t1);
--#
-- source: t/window_functions.test:1947
SELECT i FROM t1 WHERE i IN ( SELECT CAST(0+SUM(i) OVER (ROWS CURRENT ROW) AS UNSIGNED) FROM t1);
--#
-- source: t/window_functions.test:1957
SELECT SUM(i) OVER w FROM t1
  WINDOW w AS (PARTITION BY j ORDER BY i ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/window_functions.test:1963
CREATE TABLE t1 (pk INT, j INT, PRIMARY KEY (pk), KEY(j));
--#
-- source: t/window_functions.test:1964
INSERT INTO t1 values (1,2);
--#
-- source: t/window_functions.test:1965
SELECT LAST_VALUE(1) OVER (PARTITION BY t1.j), t2.pk FROM t1 LEFT JOIN
t1 as t2 ON t1.pk = t2.pk WHERE t1.pk=1;
--#
-- source: t/window_functions.test:1975
SELECT a, RANK() OVER (ORDER BY a) rank_asc,
RANK() OVER (ORDER BY a desc) rank_desc,
RANK() OVER (ORDER BY a) + RANK() OVER (ORDER BY a desc) rank_asc_desc FROM t1;
--#
-- source: t/window_functions.test:1979
EXPLAIN FORMAT=JSON SELECT a, RANK() OVER (ORDER BY a) rank_asc,
RANK() OVER (ORDER BY a desc) rank_desc,
RANK() OVER (ORDER BY a) + RANK() OVER (ORDER BY a desc) rank_asc_desc FROM t1;
--#
-- source: t/window_functions.test:1987
INSERT INTO t VALUES(5);
--#
-- source: t/window_functions.test:1988
SELECT ROW_NUMBER () OVER (), COUNT(*) FROM t WHERE a < 5;
--#
-- source: t/window_functions.test:1993
CREATE TABLE t1(i INT, j INT, k INT);
--#
-- source: t/window_functions.test:1994
INSERT INTO t1 VALUES (1,1,1),(2,2,2),(3,3,3),(4,4,4);
--#
-- source: t/window_functions.test:1995
INSERT INTO t1 SELECT 10*i,j,5*j FROM t1 UNION SELECT 20*i,j,5*j FROM t1
UNION SELECT 30*i,j,5*j FROM t1;
--#
-- source: t/window_functions.test:1999
SELECT SUM(i) OVER W FROM t1 WINDOW w AS (PARTITION BY j ORDER BY i)
  ORDER BY SUM(i) OVER w;
--#
-- source: t/window_functions.test:2002
SELECT SUM(i) OVER W FROM t1 WINDOW w AS (PARTITION BY j ORDER BY i)
  ORDER BY 1+SUM(i) OVER w;
--#
-- source: t/window_functions.test:2005
SELECT SUM(SUM(i)) OVER W FROM t1 GROUP BY i WINDOW w AS (PARTITION BY i ORDER BY i)
  ORDER BY SUM(SUM(i)) OVER w;
--#
-- source: t/window_functions.test:2008
SELECT 1+SUM(SUM(i)) OVER W FROM t1 GROUP BY i WINDOW w AS (PARTITION BY i ORDER BY i)
  ORDER BY 1+SUM(SUM(i)) OVER w;
--#
-- source: t/window_functions.test:2011
SELECT 1+SUM(i) OVER W FROM t1 WINDOW w AS (PARTITION BY j ORDER BY i)
  ORDER BY SUM(i) OVER w;
--#
-- source: t/window_functions.test:2014
SELECT SUM(2+SUM(i)) OVER W FROM t1 GROUP BY j WINDOW w AS (PARTITION BY j ORDER BY j)
  ORDER BY SUM(2+SUM(i)) OVER w DESC;
--#
-- source: t/window_functions.test:2025
SELECT ROW_NUMBER() OVER () AS num FROM t HAVING (num = '2');
--#
-- source: t/window_functions.test:2027
SELECT ROW_NUMBER() OVER () FROM t HAVING ( ROW_NUMBER() OVER () = '2');
--#
-- source: t/window_functions.test:2034
INSERT INTO t1 VALUES (1,1),(2,2),(3,3),
                      (3,1),(2,2),(1,3);
--#
-- source: t/window_functions.test:2038
SELECT a,b, RANK() OVER (ORDER BY a), RANK() OVER (order BY a) FROM t1;
--#
-- source: t/window_functions.test:2040
EXPLAIN FORMAT=JSON SELECT a,b, RANK() OVER (ORDER BY a), RANK() OVER (ORDER BY a) FROM t1;
--#
-- source: t/window_functions.test:2044
SELECT a,b, RANK() OVER (ORDER BY a), RANK() OVER (ORDER BY b) FROM t1;
--#
-- source: t/window_functions.test:2064
SELECT * FROM t WHERE a IN (SELECT ROW_NUMBER() OVER () FROM t);
--#
-- source: t/window_functions.test:2065
SELECT * FROM t WHERE a IN (SELECT ROW_NUMBER() OVER () + 1 FROM t);
--#
-- source: t/window_functions.test:2067
EXPLAIN FORMAT=JSON SELECT * FROM t WHERE a IN (SELECT ROW_NUMBER() OVER () FROM t);
--#
-- source: t/window_functions.test:2074
SELECT * from t WHERE EXISTS(SELECT ROW_NUMBER() OVER () FROM t);
--#
-- source: t/window_functions.test:2076
EXPLAIN FORMAT=JSON SELECT * from t WHERE EXISTS(SELECT ROW_NUMBER() OVER () FROM t);
--#
-- source: t/window_functions.test:2079
SELECT * FROM t upper
    WHERE EXISTS(SELECT rn FROM (SELECT ROW_NUMBER() OVER () AS rn FROM t) ta
                 WHERE rn > upper.a);
--#
-- source: t/window_functions.test:2096
INSERT INTO t1 VALUES (1,1,1),(2,2,2);
--#
-- source: t/window_functions.test:2103
SELECT (SELECT ROW_NUMBER() OVER (ORDER BY upper.j) FROM t1 LIMIT 1)
    FROM t1 AS upper;
--#
-- source: t/window_functions.test:2107
SELECT (SELECT ROW_NUMBER() OVER (PARTITION BY upper.j) FROM t1 LIMIT 1)
    FROM t1 AS upper;
--#
-- source: t/window_functions.test:2110
SELECT (SELECT FIRST_VALUE(upper.j) OVER (ORDER BY t1.j DESC)
        FROM t1 LIMIT 1)
    FROM t1 AS upper;
--#
-- source: t/window_functions.test:2115
SELECT * FROM t1 AS upper
    WHERE (SELECT FIRST_VALUE(upper.j) OVER (ORDER BY t1.i)
           FROM t1 LIMIT 1) = 1
           ;
--#
-- source: t/window_functions.test:2120
SELECT * FROM t1 AS upper
    WHERE (SELECT FIRST_VALUE(upper.j) OVER (ORDER BY t1.i)
           FROM t1 LIMIT 1) = 2;
--#
-- source: t/window_functions.test:2127
SELECT FIRST_VALUE(j) OVER (ORDER BY 0 +
                            (SELECT FIRST_VALUE(upper.j) OVER (ORDER BY t1.i)
                             FROM t1 LIMIT 1))
    FROM t1 AS upper;
--#
-- source: t/window_functions.test:2132
SELECT LAST_VALUE(j)  OVER (ORDER BY 0 +
                            (SELECT FIRST_VALUE(upper.j) OVER (ORDER BY t1.i)
                             FROM t1 LIMIT 1))
    FROM t1 AS upper;
--#
-- source: t/window_functions.test:2137
SELECT * FROM t1 AS upper ORDER BY (0 + (SELECT FIRST_VALUE(upper.j) OVER (ORDER BY t1.i)
                                         FROM t1 LIMIT 1));
--#
-- source: t/window_functions.test:2147
SELECT LAST_VALUE((SELECT upper.j FROM t1 LIMIT 1)) OVER (ORDER BY i)
       FROM t1 AS upper;
--#
-- source: t/window_functions.test:2150
SELECT FIRST_VALUE((SELECT upper.j FROM t1 LIMIT 1)) OVER (ORDER BY i)
       FROM t1 AS upper;
--#
-- source: t/window_functions.test:2153
SELECT SUM(j + (SELECT upper.j FROM t1 LIMIT 1)) OVER (ORDER BY i)
       FROM t1 AS upper;
--#
-- source: t/window_functions.test:2156
SELECT LAST_VALUE(1 IN (SELECT upper.j FROM t1)) OVER (ORDER BY i)
       FROM t1 AS upper;
--#
-- source: t/window_functions.test:2159
SELECT LAST_VALUE(upper.j IN (SELECT 2 FROM t1)) OVER (ORDER BY i)
       FROM t1 AS upper;
--#
-- source: t/window_functions.test:2167
CREATE TABLE t(i INT, c VARCHAR(20));
--#
-- source: t/window_functions.test:2168
INSERT INTO t VALUES (1, 'abra'),(2, 'akaba'),(3, 'bravo'),(4, 'beg');
--#
-- source: t/window_functions.test:2169
SELECT i, SUBSTR(c,1,2), SUM(i) OVER (PARTITION BY SUBSTR(c,1,2)) `sum` FROM t;
--#
-- source: t/window_functions.test:2170
select I, substr(c,1,2), SUM(i) OVER (PARTITION BY SUBSTR(c,1,1)) `sum` FROM t;
--#
-- source: t/window_functions.test:2176
CREATE TABLE t1( i INT, j INT);
--#
-- source: t/window_functions.test:2177
INSERT INTO t1 VALUES (1,1),
                      (2,1),
                      (3,2),
                      (4,2),
                      (1,3),
                      (2,3),
                      (3,4),
                      (4,4);
--#
-- source: t/window_functions.test:2185
SELECT j AS Having_same_sum_of_i, SUM(i), SUM(SUM(i)) OVER (PARTITION BY SUM(i)) AS sum_sum
    FROM t1 GROUP BY j;
--#
-- source: t/window_functions.test:2193
CREATE TABLE t2(c INT, d INT);
--#
-- source: t/window_functions.test:2194
INSERT INTO t1 VALUES(1,1),(2,2);
--#
-- source: t/window_functions.test:2196
SELECT ROW_NUMBER() OVER (), c
FROM t1 LEFT JOIN t2 ON a = c GROUP BY c;
--#
-- source: t/window_functions.test:2198
SELECT ROW_NUMBER() OVER (), 'c'
FROM t1 LEFT JOIN t2 ON a = c GROUP BY 'c';
--#
-- source: t/window_functions.test:2207
INSERT INTO t VALUES (5,6), (1,7);
--#
-- source: t/window_functions.test:2208
SELECT (SELECT SUM(a) OVER ())  FROM t;
--#
-- source: t/window_functions.test:2209
SELECT (SELECT SUM(a) OVER () FROM t LIMIT 1)  FROM t;
--#
-- source: t/window_functions.test:2212
INSERT INTO t2 VALUES (10),(100);
--#
-- source: t/window_functions.test:2213
SELECT (SELECT SUM(a) OVER () FROM t2 LIMIT 1)  FROM t;
--#
-- source: t/window_functions.test:2215
DROP TABLE t, t2;
--#
-- source: t/window_functions.test:2218
INSERT INTO t VALUES (1,2), (4,5);
--#
-- source: t/window_functions.test:2224
SELECT AVG(SUM(a) OVER ()) FROM t;
--#
-- source: t/window_functions.test:2230
SELECT SUM(a) OVER () AS c, (SELECT SUM(c))  FROM t;
--#
-- source: t/window_functions.test:2235
SELECT SUM(a) OVER () AS c, SUM(c)  FROM t;
--#
-- source: t/window_functions.test:2238
SELECT SUM(a) OVER () AS c FROM t ORDER BY c;
--#
-- source: t/window_functions.test:2242
SELECT AVG(a+(SELECT SUM(a) OVER () FROM t LIMIT 1)) FROM t;
--#
-- source: t/window_functions.test:2246
SELECT SUM(a) OVER () AS c, (SELECT SUM(1 + (SELECT c FROM DUAL)))  FROM t;
--#
-- source: t/window_functions.test:2248
SELECT 1+SUM(a) OVER () AS c, (SELECT SUM(1 + (SELECT c FROM DUAL)))  FROM t;
--#
-- source: t/window_functions.test:2254
SELECT SUM(a) OVER () AS c, (SELECT 1 + (SELECT c FROM DUAL))  FROM t;
--#
-- source: t/window_functions.test:2256
SELECT 1+SUM(a) OVER () AS c, (SELECT 1 + (SELECT c FROM DUAL))  FROM t;
--#
-- source: t/window_functions.test:2263
CREATE TABLE t(a INT, b INT, c INT);
--#
-- source: t/window_functions.test:2264
INSERT INTO t VALUES (1,1,1),(1,2,3),(2,1,2),(2,2,3);
--#
-- source: t/window_functions.test:2267
SELECT RANK() OVER (PARTITION BY c ORDER BY c) FROM t GROUP BY a,b;
--#
-- source: t/window_functions.test:2268
SELECT RANK() OVER (PARTITION BY c ORDER BY c) FROM t;
--#
-- source: t/window_functions.test:2269
SELECT RANK() OVER (PARTITION BY a ORDER BY b) FROM t GROUP BY a,b;
--#
-- source: t/window_functions.test:2270
SELECT RANK() OVER (PARTITION BY a ORDER BY b) FROM t;
--#
-- source: t/window_functions.test:2271
SELECT RANK() OVER (PARTITION BY (a+b) ORDER BY (b+a)) FROM t GROUP BY a,b;
--#
-- source: t/window_functions.test:2273
SELECT AVG(a), RANK() OVER (ORDER BY a) FROM t;
--#
-- source: t/window_functions.test:2275
SELECT AVG(a), SUM(AVG(a)) OVER (PARTITION BY a) FROM t;
--#
-- source: t/window_functions.test:2277
SELECT AVG(a), SUM(a) OVER () FROM t;
--#
-- source: t/window_functions.test:2288
SELECT i, SUM(i), 1+SUM(i), SUM(SUM(i)) OVER w, 1+SUM(SUM(i)) OVER w FROM t1
       GROUP BY i WINDOW w AS (PARTITION BY i);
--#
-- source: t/window_functions.test:2298
SELECT SUM(c/d), LAST_VALUE(SUM(c/d)) OVER (ORDER BY a)  FROM t GROUP BY a,b;
--#
-- source: t/window_functions.test:2299
SELECT LAST_VALUE(SUM(c/d)) OVER (ORDER BY a)  FROM t GROUP BY a,b;
--#
-- source: t/window_functions.test:2300
SELECT 1+FIRST_VALUE(SUM(c/d)) OVER (ORDER BY a)  FROM t GROUP BY a,b;
--#
-- source: t/window_functions.test:2301
SELECT ROW_NUMBER() OVER () rn,
       1+FIRST_VALUE(SUM(c/d)) OVER (ORDER BY a) plus_fv,
       1+LAST_VALUE(SUM(c/d)) OVER (ORDER BY a) plus_lv FROM t GROUP BY a,b;
--#
-- source: t/window_functions.test:2310
INSERT INTO t1 VALUES (1,2),(3,4);
--#
-- source: t/window_functions.test:2311
SELECT a, SUM(b) FROM t1 GROUP BY a;
--#
-- source: t/window_functions.test:2312
SELECT a, SUM(b) FROM t1 GROUP BY a HAVING a=1;
--#
-- source: t/window_functions.test:2313
SELECT a, SUM(SUM(b)) OVER () FROM t1 GROUP BY a HAVING a=1;
--#
-- source: t/window_functions.test:2322
CREATE TABLE t (a INT , b INT as (ROW_NUMBER() OVER (ORDER BY a)));
--#
-- source: t/window_functions.test:2323
CREATE TABLE t (a INT DEFAULT NULL);
--#
-- source: t/window_functions.test:2324
INSERT INTO t VALUES (1),(2),(3),(4),(5);
--#
-- source: t/window_functions.test:2326
ALTER TABLE t ADD b INT AS (ROW_NUMBER() OVER (ORDER BY a));
--#
-- source: t/window_functions.test:2330
ALTER TABLE t ADD COLUMN b INT as (ROW_NUMBER() OVER (ORDER BY a));
--#
-- source: t/window_functions.test:2337
CREATE TABLE t1 (id INTEGER, sex CHAR(1), d DOUBLE);
--#
-- source: t/window_functions.test:2338
INSERT INTO t1 VALUES (1, 'M', 1.0);
--#
-- source: t/window_functions.test:2339
INSERT INTO t1 VALUES (2, 'F', 2.0);
--#
-- source: t/window_functions.test:2340
INSERT INTO t1 VALUES (3, 'F', 3.0);
--#
-- source: t/window_functions.test:2341
INSERT INTO t1 VALUES (4, 'F', 4.0);
--#
-- source: t/window_functions.test:2342
INSERT INTO t1 VALUES (5, 'M', 5.0);
--#
-- source: t/window_functions.test:2343
INSERT INTO t1 VALUES (10, NULL, 10.0);
--#
-- source: t/window_functions.test:2344
INSERT INTO t1 VALUES (11, NULL, 11.0);
--#
-- source: t/window_functions.test:2345
SELECT sex, id, PERCENT_RANK() OVER w, CUME_DIST() OVER w, SUM(d) OVER w
   FROM t1 WINDOW w AS (PARTITION BY sex ORDER BY id DESC ROWS
                        BETWEEN 1 PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:2354
SET SESSION SQL_MODE='TRADITIONAL';
--#
-- source: t/window_functions.test:2356
INSERT INTO t VALUES (1),(2);
--#
-- source: t/window_functions.test:2357
SELECT COUNT(*), ROW_NUMBER() OVER (ORDER BY a) AS rownum
    FROM t ORDER BY rownum;
--#
-- source: t/window_functions.test:2364
PREPARE p from 'SELECT sex, PERCENT_RANK() OVER (ORDER BY AVG(id) DESC)
                FROM t1 GROUP BY sex ORDER BY sex';
--#
-- source: t/window_functions.test:2378
SELECT ROW_NUMBER() OVER ()
  FROM t1 AS alias1, t2 AS alias2
  WHERE alias1.a = 1
  ORDER BY alias2.a;
--#
-- source: t/window_functions.test:2391
SELECT alias1.a, alias2.a as ord_key_asc,
       ROW_NUMBER() OVER ()
  FROM t1 AS alias1, t2 AS alias2
  WHERE alias1.a = 1
  ORDER BY alias2.a;
--#
-- source: t/window_functions.test:2401
SELECT alias1.a, alias2.a as ord_key_asc,
       ROW_NUMBER() OVER (ORDER BY -alias2.a)
  FROM t1 AS alias1, t2 AS alias2
  WHERE alias1.a = 1
  ORDER BY alias2.a;
--#
-- source: t/window_functions.test:2416
CREATE TABLE t (
   col_date date
);
--#
-- source: t/window_functions.test:2420
INSERT INTO t VALUES ('2017-01-10'), ('2017-01-18');
--#
-- source: t/window_functions.test:2436
CREATE TABLE t (a INT PRIMARY KEY, b INT);
--#
-- source: t/window_functions.test:2437
INSERT INTO t VALUES(1, 1);
--#
-- source: t/window_functions.test:2438
SELECT NTILE (3) OVER (ORDER BY alias1.a), AVG(alias1.a)  OVER ()
   FROM t AS alias1 RIGHT JOIN t AS alias2 ON (alias1.a = alias2.b);
--#
-- source: t/window_functions.test:2444
INSERT INTO t2 VALUES(3);
--#
-- source: t/window_functions.test:2445
SELECT t1.a, t2.a FROM t1 LEFT JOIN t2 ON 0;
--#
-- source: t/window_functions.test:2446
SELECT t1.a, FIRST_VALUE(t2.a) OVER () FROM t1 LEFT JOIN t2 ON 0;
--#
-- source: t/window_functions.test:2448
DROP TABLE t, t1, t2;
--#
-- source: t/window_functions.test:2454
INSERT INTO t1 VALUES (1), (2), (3), (2);
--#
-- source: t/window_functions.test:2455
SELECT SUM(MAX(id)) OVER (ORDER BY MAX(id)) FROM t1;
--#
-- source: t/window_functions.test:2456
CREATE INDEX idx ON t1(id);
--#
-- source: t/window_functions.test:2458
SELECT SUM(MAX(id)) OVER (ORDER BY MAX(id)) AS ss FROM t1;
--#
-- source: t/window_functions.test:2466
SELECT NTILE(2) OVER (ORDER BY a) FROM t WHERE a = 1;
--#
-- source: t/window_functions.test:2467
SELECT CUME_DIST() OVER (ORDER BY a) FROM t WHERE a = 1;
--#
-- source: t/window_functions.test:2502
SELECT dt, FIRST_VALUE(dt) OVER w1 fv,
           CAST(FIRST_VALUE(ge) OVER w1 AS JSON) ge FROM test WHERE `pk` = 2 WINDOW w1 AS ();
--#
-- source: t/window_functions.test:2504
SELECT dt, FIRST_VALUE(dt) OVER w1,
           CAST(FIRST_VALUE(ge) OVER w1 AS JSON) ge FROM test WHERE `pk` > 3 WINDOW w1 AS ();
--#
-- source: t/window_functions.test:2506
SELECT dt, FIRST_VALUE(CAST(dt AS TIME)) OVER w1 FROM test WHERE `pk` > 3 WINDOW w1 AS ();
--#
-- source: t/window_functions.test:2513
CREATE TABLE t(a int PRIMARY KEY, b date);
--#
-- source: t/window_functions.test:2514
INSERT INTO t VALUES (1, '1979-01-01');
--#
-- source: t/window_functions.test:2515
SELECT STRAIGHT_JOIN CUME_DIST() OVER (ORDER BY alias1.a)
   FROM t AS alias1 RIGHT JOIN t AS alias2 ON alias1.a = alias2.a
   WHERE  alias1.a = 1 ;
--#
-- source: t/window_functions.test:2518
INSERT INTO t VALUES (2, '1979-01-02'), (3, '1979-01-03');
--#
-- source: t/window_functions.test:2519
SELECT STRAIGHT_JOIN CUME_DIST() OVER (ORDER BY alias1.a)
   FROM t AS alias1 RIGHT JOIN t AS alias2 ON alias1.a = alias2.a
   WHERE  alias1.a > 1 ;
--#
-- source: t/window_functions.test:2531
SELECT ROW_NUMBER() OVER (ORDER BY AVG(a)) AS rn FROM t ORDER BY rn ;
--#
-- source: t/window_functions.test:2532
EXPLAIN             SELECT ROW_NUMBER() OVER (ORDER BY AVG(a)) AS rn FROM t ORDER BY rn ;
--#
-- source: t/window_functions.test:2534
EXPLAIN FORMAT=JSON SELECT ROW_NUMBER() OVER (ORDER BY AVG(a)) AS rn FROM t ORDER BY rn ;
--#
-- source: t/window_functions.test:2537
SELECT ROW_NUMBER() OVER (ORDER BY AVG(a)) AS rn, SUM(AVG(a)) OVER (),
                           CUME_DIST() OVER (ORDER BY AVG(a)) FROM t ORDER BY rn;
--#
-- source: t/window_functions.test:2541
EXPLAIN FORMAT=JSON SELECT ROW_NUMBER() OVER (ORDER BY AVG(a)) AS rn, SUM(AVG(a)) OVER (),
                           CUME_DIST() OVER (ORDER BY AVG(a)) FROM t ORDER BY rn;
--#
-- source: t/window_functions.test:2547
SELECT ROW_NUMBER() OVER w
  FROM t1
  WINDOW w AS (w2), w1 AS (), w2 as (w1);
--#
-- source: t/window_functions.test:2551
SELECT ROW_NUMBER() OVER w
  FROM t1
  WINDOW w AS (w2), w1 AS (w), w2 as (w1);
--#
-- source: t/window_functions.test:2555
SELECT ROW_NUMBER() OVER w
  FROM t1
  WINDOW w AS (w1), w1 AS (w2), w2 as (w1);
--#
-- source: t/window_functions.test:2560
SELECT ROW_NUMBER() OVER w FROM t1 WINDOW w AS (w);
--#
-- source: t/window_functions.test:2563
SELECT ROW_NUMBER() OVER w
  FROM t1
  WINDOW w AS (w4), w5 AS (w4), w4 AS (), w3 AS (w2), w1 AS (w3), w2 as (w1);
--#
-- source: t/window_functions.test:2569
SELECT ROW_NUMBER() OVER w FROM t1 WINDOW w1 AS ();
--#
-- source: t/window_functions.test:2572
SELECT SUM(a) OVER w, ROW_NUMBER() OVER () FROM t1 WINDOW w AS ();
--#
-- source: t/window_functions.test:2575
SELECT SUM(a) OVER w2, ROW_NUMBER() OVER () FROM t1 WINDOW w AS ();
--#
-- source: t/window_functions.test:2579
SELECT SUM(a) OVER w1, ROW_NUMBER() OVER w2 FROM t1
  WINDOW w2 AS (),
         w1 AS (w2 ORDER BY a);
--#
-- source: t/window_functions.test:2584
SELECT SUM(a) OVER w1, ROW_NUMBER() OVER w2 FROM t1
  WINDOW w2 AS (),
         w1 AS (w22 ORDER BY a);
--#
-- source: t/window_functions.test:2589
CREATE TABLE tno (a INT);
--#
-- source: t/window_functions.test:2590
SELECT RANK() OVER () FROM tno;
--#
-- source: t/window_functions.test:2591
SELECT DENSE_RANK() OVER () FROM tno;
--#
-- source: t/window_functions.test:2592
SELECT PERCENT_RANK() OVER () FROM tno;
--#
-- source: t/window_functions.test:2593
SELECT CUME_DIST() OVER () FROM tno;
--#
-- source: t/window_functions.test:2594
INSERT INTO tno VALUES(20);
--#
-- source: t/window_functions.test:2599
INSERT INTO tno VALUES(20),(21),(21),(null);
--#
-- source: t/window_functions.test:2600
SELECT RANK() OVER (PARTITION BY a) FROM tno;
--#
-- source: t/window_functions.test:2601
SELECT DENSE_RANK() OVER (PARTITION BY a) FROM tno;
--#
-- source: t/window_functions.test:2602
SELECT PERCENT_RANK() OVER (PARTITION BY a) FROM tno;
--#
-- source: t/window_functions.test:2603
SELECT CUME_DIST() OVER (PARTITION BY a) FROM tno;
--#
-- source: t/window_functions.test:2604
DROP TABLE tno;
--#
-- source: t/window_functions.test:2606
SELECT RANK() OVER () FROM (SELECT 1) t;
--#
-- source: t/window_functions.test:2607
SELECT DENSE_RANK() OVER () FROM (SELECT 1) t;
--#
-- source: t/window_functions.test:2608
SELECT PERCENT_RANK() OVER () FROM (SELECT 1) t;
--#
-- source: t/window_functions.test:2609
SELECT CUME_DIST() OVER () FROM (SELECT 1) t;
--#
-- source: t/window_functions.test:2634
INSERT INTO t VALUES (1,2),(3,4);
--#
-- source: t/window_functions.test:2636
SELECT COUNT(*) AS count,
   ROW_NUMBER() OVER (ORDER BY b) AS rn
   FROM t ORDER BY b;
--#
-- source: t/window_functions.test:2639
SELECT 1 UNION
 (SELECT ROW_NUMBER() OVER ( ORDER BY b ) AS rn    FROM t ORDER BY b);
--#
-- source: t/window_functions.test:2648
CREATE TABLE AA (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_dec_key decimal(20,4) NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_dec_key (col_dec_key),
  KEY col_varchar_key (col_varchar_key,pk)
) ENGINE=InnoDB AUTO_INCREMENT=11;
--#
-- source: t/window_functions.test:2657
INSERT INTO AA VALUES(10,6473.2230,'a');
--#
-- source: t/window_functions.test:2659
CREATE TABLE D (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) NOT NULL,
  col_int_key int(11) NOT NULL,
  col_dec decimal(20,4) NOT NULL,
  col_dec_key decimal(20,4) NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  col_varchar varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_dec_key (col_dec_key),
  KEY col_varchar_key (col_varchar_key,col_int_key)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=latin1;
--#
-- source: t/window_functions.test:2673
INSERT INTO D VALUES
(1,5,4,4090.3920,5170.7060,'q','q'),(2,8,3,2634.3480,695.3360,'e','e');
--#
-- source: t/window_functions.test:2678
UPDATE
D AS OUTR1 LEFT JOIN D AS OUTR2
ON ( OUTR1 . pk = OUTR2 . col_int_key )
SET OUTR1.col_varchar_key = 0
WHERE OUTR1 . col_int_key < (
SELECT DISTINCT FIRST_VALUE(7) OVER (  ) AS y
FROM AA AS INNR1
WHERE OUTR2 . col_dec_key <= 6
ORDER BY INNR1 . col_varchar_key LIMIT 1);
--#
-- source: t/window_functions.test:2690
DROP TABLE AA, D;
--#
-- source: t/window_functions.test:2696
CREATE TABLE G (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) DEFAULT NULL,
  PRIMARY KEY (pk)
) ENGINE=innodb AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
--#
-- source: t/window_functions.test:2702
INSERT INTO G VALUES (1,7);
--#
-- source: t/window_functions.test:2704
CREATE TABLE H (
  col_varchar_10_utf8 varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_varchar_10_latin1 varchar(10) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (pk)
) ENGINE=innodb AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
--#
-- source: t/window_functions.test:2711
INSERT INTO H VALUES('RDDGR','so',1);
--#
-- source: t/window_functions.test:2713
SELECT
alias1 . col_varchar_10_latin1 AS field1,
NTH_VALUE(alias2.col_int, 4) OVER ( ORDER BY alias1.col_varchar_10_utf8 ASC )
AS field2
FROM  ( SELECT * FROM  H  ) AS  alias1  LEFT  JOIN ( SELECT * FROM  G  ) AS
alias2
ON  alias1 . pk =  alias2 . pk
WHERE  alias1 . pk = 1;
--#
-- source: t/window_functions.test:2722
DROP TABLE G,H;
--#
-- source: t/window_functions.test:2732
SELECT MAX(row_number() OVER ()) FROM t;
--#
-- source: t/window_functions.test:2734
SELECT MIN(rank() OVER (ORDER BY a)) FROM t;
--#
-- source: t/window_functions.test:2736
SELECT BIT_AND(rank() OVER (ORDER BY a)) FROM t;
--#
-- source: t/window_functions.test:2738
SELECT MIN(a),SUM(rank() OVER (ORDER BY a)) FROM t GROUP BY a;
--#
-- source: t/window_functions.test:2746
CREATE TABLE t(pk int PRIMARY KEY, col_int int, col_varchar varchar(10));
--#
-- source: t/window_functions.test:2748
PREPARE ps FROM "SELECT
RANK() OVER ( PARTITION BY pk ORDER BY col_int, col_varchar, pk) AS rnk,
CUME_DIST() OVER ( PARTITION BY col_int ORDER BY pk ) AS c_dist
FROM t";
--#
-- source: t/window_functions.test:2762
CREATE TABLE t1 (a INT, d CHAR(1));
--#
-- source: t/window_functions.test:2764
PREPARE ps FROM "
SELECT ROW_NUMBER() OVER ( ORDER BY d ) AS rn
FROM t1
WINDOW  w1 AS ( ORDER BY d ),
        w2 AS ( ORDER BY a RANGE 5 PRECEDING )";
--#
-- source: t/window_functions.test:2779
CREATE TABLE t (a int, b int, c int);
--#
-- source: t/window_functions.test:2780
INSERT INTO t VALUES (5,6,1),(NULL,6,1),(4,6,1),(5,6,1),(NULL,6,1);
--#
-- source: t/window_functions.test:2782
SELECT  ROW_NUMBER() OVER ( ORDER BY a ) AS f1,
   RANK() OVER ( ORDER BY c ) AS f2,
   LEAD(c) OVER ( ORDER BY a ROWS UNBOUNDED PRECEDING ) AS f7
   FROM t;
--#
-- source: t/window_functions.test:2795
CREATE TABLE t (a int, b int);
--#
-- source: t/window_functions.test:2796
INSERT INTO t values (1,2),(3,4);
--#
-- source: t/window_functions.test:2797
SELECT RANK() OVER w1 AS rnk FROM t
   WINDOW w1 AS (ORDER BY AVG(a))
   ORDER BY b;
--#
-- source: t/window_functions.test:2807
CREATE TABLE t1(a int, b int);
--#
-- source: t/window_functions.test:2808
CREATE TABLE t2(a int, b int);
--#
-- source: t/window_functions.test:2810
SELECT ROW_NUMBER() OVER ( ORDER BY t1.a ) AS rn
FROM t1, t2 WHERE t1.a = 1 GROUP BY t1.a;
--#
-- source: t/window_functions.test:2837
CREATE TABLE t (a int, b varchar(10));
--#
-- source: t/window_functions.test:2838
INSERT INTO t VALUES (1, 'are'), (2, 'not'), (3, 'have');
--#
-- source: t/window_functions.test:2840
SELECT a AS field1, ROW_NUMBER() OVER () AS field2 FROM t
    HAVING field1 >= 2;
--#
-- source: t/window_functions.test:2844
SELECT a AS field1, ROW_NUMBER() OVER () AS field2 FROM t
    HAVING field1 >= 2 ORDER BY field1;
--#
-- source: t/window_functions.test:2852
CREATE TABLE a (pk int PRIMARY KEY, c varchar(10));
--#
-- source: t/window_functions.test:2853
INSERT INTO a VALUES (6, 's');
--#
-- source: t/window_functions.test:2855
CREATE TABLE b (pk int PRIMARY KEY,  c varchar(255));
--#
-- source: t/window_functions.test:2856
INSERT INTO b VALUES (9,'s');
--#
-- source: t/window_functions.test:2860
EXPLAIN FORMAT=tree SELECT ROW_NUMBER() OVER (ORDER BY a.c)
FROM  a LEFT JOIN b
      ON a.c = b.c
      WHERE (b.pk IS NULL AND a.pk IN (6));
--#
-- source: t/window_functions.test:2865
SELECT ROW_NUMBER() OVER (ORDER BY a.c)
FROM  a LEFT JOIN b
      ON a.c = b.c
      WHERE (b.pk IS NULL AND a.pk IN (6));
--#
-- source: t/window_functions.test:2880
CREATE TABLE `B` (
  `col_varchar_255_utf8_2` varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_varchar_10_latin1_2` varchar(10) DEFAULT NULL,
  `col_datetime_2` datetime DEFAULT NULL,
  `col_varchar_255_utf8` varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_date` date DEFAULT NULL,
  `col_varchar_10_utf8_2` varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_date_2` date DEFAULT NULL,
  `col_varchar_255_latin1_2` varchar(255) DEFAULT NULL,
  `pk` int(11) NOT NULL AUTO_INCREMENT,
  `col_int` int(11) DEFAULT NULL,
  `col_varchar_10_utf8` varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_varchar_255_latin1` varchar(255) DEFAULT NULL,
  `col_datetime` datetime DEFAULT NULL,
  `col_int_2` int(11) DEFAULT NULL,
  `col_varchar_10_latin1` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`pk`)
);
--#
-- source: t/window_functions.test:2899
INSERT INTO `B` VALUES ('HGEFW','q','0000-00-00 00:00:00','eejtkhpxkwzyojewtgvasnskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfclj','0000-00-00','LWMHN','2008-12-21','think',1,566820864,'had','ejtkhpxkwzyojewtgv','2004-12-22 11:23:12',NULL,'some'),('right','jtkhpxkwzy','2003-09-07 00:00:00','f','0000-00-00','COOVF','2007-02-11','FHOLA',2,2116878336,'MFLPA','tkhpxkwzyojewtgvasnskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejh','0000-00-00 00:00:00',NULL,'q'),('EYIBI','that','2005-06-13 00:00:00','NDQUO','0000-00-00','can','0000-00-00','but',3,1827930112,'khpxkwzyoj','t','2004-06-11 18:07:10',4,'SMAVA'),
('hpxkwzyojewtgvasnskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbp','because','2002-04-01 19:39:00','pxkwzyojewtgvasnskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdf',NULL,'were','0000-00-00','c',4,1662451712,'was','k','2008-02-01 19:50:06',504299520,'QSKDM'),
('xkwzyojewtgvasnskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejhamxq','kwzyojewtg','2003-12-17 19:44:49','wzyojewtgvasnskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejhamxqxr','0000-00-00','this',NULL,'was',5,8,'n','zyojewtgvasnskcrutdamugrogyzzsaemys','2005-01-01 09:01:55',9,'yojewtgvas');
--#
-- source: t/window_functions.test:2903
CREATE TABLE `C` (
  `col_varchar_10_latin1` varchar(10) DEFAULT NULL,
  `col_varchar_255_utf8` varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_varchar_255_utf8_2` varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_varchar_10_utf8` varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_int_2` int(11) DEFAULT NULL,
  `col_datetime_2` datetime DEFAULT NULL,
  `col_datetime` datetime DEFAULT NULL,
  `col_int` int(11) DEFAULT NULL,
  `pk` int(11) NOT NULL AUTO_INCREMENT,
  `col_varchar_255_latin1_2` varchar(255) DEFAULT NULL,
  `col_varchar_10_latin1_2` varchar(10) DEFAULT NULL,
  `col_varchar_255_latin1` varchar(255) DEFAULT NULL,
  `col_varchar_10_utf8_2` varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_date_2` date DEFAULT NULL,
  `col_date` date DEFAULT NULL,
  PRIMARY KEY (`pk`)
);
--#
-- source: t/window_functions.test:2922
INSERT INTO `C` VALUES ('k','really','why','ojewtgvasn',NULL,'0000-00-00 00:00:00','2001-05-24 20:56:12',NULL,1,'jewtgvasnskcrutd','ZUNYZ','ewtgvasnskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabe','TXHCF','0000-00-00',NULL),('ZBNMG','XMXMV','n','SCNZH',NULL,'2000-09-17 13:22:44',NULL,NULL,2,'x','TFSXR','your','wtgvasnskc',NULL,'2002-11-15'),('you\'re','that','JGMQN','l',1459224576,'0000-00-00 00:00:00','0000-00-00 00:00:00',8,3,'DAGUZ','n','so','tgvasnskcr','2006-02-23',NULL),('m','p','gvasnskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtk','had',1,'2009-01-25 20:33:11','2007-06-19 00:00:00',NULL,4,'but','z','vasnskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyyb','ZDDNE',NULL,'0000-00-00'),
('asnskcrutd','snskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejhamxqxroligwvcpboz','MBLMH','y',105709568,'0000-00-00 00:00:00','0000-00-00 00:00:00',8,5,'nskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejhamxqxroligwvcpboza','w','WKIYR','RPKKU','0000-00-00',NULL),('HEYZU','k','f','BUHCS',-2118909952,'2005-11-17 00:00:00','2006-05-16 08:41:57',NULL,6,'d','would','g','skcrutdamu','0000-00-00','0000-00-00'),
('kcrutdamug','z','crutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqj','JGBPK',-1850474496,NULL,'2005-05-04 18:27:48',NULL,7,'rutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejhamxqxroligwvcpbozailwc','l','utdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejhamxqxroligwvcpbozailwcu','d','0000-00-00','0000-00-00'),
('was','RSLDR','JXEJC','we',1694302208,'0000-00-00 00:00:00','2008-12-03 15:30:21',1471545344,8,'tdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejhamxqxroligwvcpbozailwcug','ZNFUY','OEMYE','n','2003-09-17','2003-05-16'),('QNZIQ','damugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejhamxqxroligwvcpbozailwcuge','e','WXMGG',NULL,'0000-00-00 00:00:00',NULL,1,9,'well','amugrogyzz','a','mugrogyzzs','0000-00-00','2002-12-16'),
('ugrogyzzsa','grogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejhamxqxroligwvcpbozailwcugeoplt','so','GZONQ',-1601634304,'2009-01-13 17:43:56','2004-01-05 00:00:00',NULL,10,'would','because','of','rogyzzsaem','2009-03-07','0000-00-00');
--#
-- source: t/window_functions.test:2930
SET tmp_table_size= 16384;
--#
-- source: t/window_functions.test:2932
SELECT DISTINCT MAX( table2.`col_varchar_255_utf8` ) AS max1 ,
                MIN( table1.`col_date` ) AS min1 ,
                AVG( table2.`col_int` ) AS avg1 ,
                MAX( table1.`col_varchar_255_utf8_2` ) AS max2 ,
                table2.`col_varchar_255_utf8`  ,
                FIRST_VALUE( table1. `col_varchar_255_utf8` )  OVER (ORDER BY MAX( table2.`col_varchar_255_utf8` ),
                                                                              MIN( table1.`col_date` ),
                                                                              AVG( table2.`col_int` ),
                                                                              MAX( table1.`col_varchar_255_utf8_2` ),
                                                                              table2.`col_varchar_255_utf8` ) AS 1st_val
    FROM  C AS table1 LEFT JOIN
          B AS table2 ON  table1.`col_int_2` < table2.`col_int_2`
    GROUP BY  table2.`col_varchar_255_utf8`,  table1.`col_varchar_255_utf8`;
--#
-- source: t/window_functions.test:2946
SET tmp_table_size=DEFAULT, SQL_MODE=DEFAULT;
--#
-- source: t/window_functions.test:2947
DROP TABLE C,B;
--#
-- source: t/window_functions.test:2952
CREATE TABLE t (a int PRIMARY KEY, b varchar(10), KEY idx1 (b));
--#
-- source: t/window_functions.test:2953
INSERT INTO t VALUES (2,'b'),(1,'back'),(5,'think'),(4,'v'),(3,'y');
--#
-- source: t/window_functions.test:2955
SELECT  LAG(b) OVER () AS wf_lag,
        ROW_NUMBER() OVER () AS wf_rn
        FROM t
        WHERE b LIKE ('_') AND a=2;
--#
-- source: t/window_functions.test:2965
CREATE TABLE t1 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/window_functions.test:2972
INSERT INTO t1 VALUES (1,8,'2004-03-26 11:59:45'),(2,-692387840,'2000-11-03
14:56:50'),(3,8,'2008-04-11 14:04:45'),(4,-660865024,'2004-08-11
07:07:20'),(5,9,'2001-04-11 00:00:00');
--#
-- source: t/window_functions.test:2976
CREATE TEMPORARY TABLE t2 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col1 varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  PRIMARY KEY (pk)
) ENGINE=Memory;
--#
-- source: t/window_functions.test:2982
INSERT INTO t2 VALUES (1,'ntdajwwdda');
--#
-- source: t/window_functions.test:2984
SELECT LEAD(t2.col1, 5)
 OVER ( ORDER BY t1.col_int DESC ) as lead1 ,
t1.pk, LEAD(t1.pk, 4) OVER ( PARTITION BY t1.col_int ORDER BY t1.col_int
 ) as lead2 FROM  t1 RIGHT JOIN t2 ON t1.pk=t2.pk
WHERE  t2.pk IS NOT NULL;
--#
-- source: t/window_functions.test:2992
CREATE TABLE t1 (
pk INTEGER NOT NULL AUTO_INCREMENT,
col1 varchar(255) DEFAULT NULL,
PRIMARY KEY (pk)
)DEFAULT CHARSET=latin1;
--#
-- source: t/window_functions.test:2997
INSERT INTO t1 VALUES (1,'I\'ll'),(2,'BORKU'),(3,'HZISF'),(4,'q'),(5,'o'),
       (6,'now'),(7,'WIBYB'),(8,'could'),(9,'were'),(10,'on'),(11,'HYADL'),
       (12,'l'),(13,'asdas'),(14,'n'),(16,'my'),(17,'NNTTK'),(18,'as'),
       (19,'TOAAB'),(20,'asdas'),(21,'well'),(22,'i'),(23,'u'),(24,'e'),
       (25,'o'),(26,'c'),(28,'YLZRI'),(29,'well'),(30,'want'),(31,'with'),
       (32,'VMVLI'),(33,'right'),(34,'llotd'),(35,'DNLWV'),(36,'SIPKW'),
       (37,'o'),(38,'mean'),(39,'asdas'),(40,'asdas');
--#
-- source: t/window_functions.test:3007
SELECT NTH_VALUE(view_t1.col1,2) OVER (), view_t1.col1, view_t1.pk FROM view_t1 LEFT JOIN t1
ON  view_t1.pk = t1.pk WHERE t1.pk BETWEEN 4 AND 10 AND t1.pk IN (4);
--#
-- source: t/window_functions.test:3022
SELECT  RANK() OVER ( ORDER BY a ) + 1 AS rank_expr FROM t1, t2;
--#
-- source: t/window_functions.test:3029
CREATE TABLE t1 (a int, b float);
--#
-- source: t/window_functions.test:3031
INSERT INTO t1 VALUES
   (4,12),(5,2),(9,14),(12,10),(6,8),(5,7),(2,15),(2,15),(15,11),(14,5),(14,240),
   (1,10),(14,5),(5,9),(1,11),(2,5),(11,9),(13,13),(6,187),(8,12),(10,12),(15,14),
   (50,4),(14,3),(166,2),(15,13),(10,12),(48,4),(13,3),(7,10);
--#
-- source: t/window_functions.test:3036
SELECT a, b, LEAD (b, 1) OVER (ORDER BY a,b ASC) AS c FROM t1 a ORDER BY a, b, c;
--#
-- source: t/window_functions.test:3037
SELECT a, b, LEAD (b, 1) OVER (PARTITION BY NULL ORDER BY a,b ASC) AS c FROM t1 a ORDER BY a, b, c;
--#
-- source: t/window_functions.test:3045
CREATE TABLE CC (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_varchar_key varchar(1) NOT NULL,
  col_varchar varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/window_functions.test:3052
INSERT INTO CC VALUES
(10,'v','v'),(18,'a','a'),(19,'v','v'),(20,'u','u'),(21,'s','s'),(22,'y','y'),
(23,'z','z'),(28,'y','y');
--#
-- source: t/window_functions.test:3056
SELECT  MAX( col_varchar_key  )  AS field1  FROM CC  AS alias1
 HAVING field1 <>  5;
--#
-- source: t/window_functions.test:3059
CREATE OR REPLACE VIEW v1 AS
 SELECT  MAX( col_varchar_key  )  AS field1  FROM CC  AS alias1
  HAVING field1  <>  5;
--#
-- source: t/window_functions.test:3066
DROP TABLE CC;
--#
-- source: t/window_functions.test:3073
CREATE TABLE t(v INT);
--#
-- source: t/window_functions.test:3074
INSERT INTO t VALUES (NULL), (3);
--#
-- source: t/window_functions.test:3075
SELECT SUM((SELECT v FROM t LIMIT 1)) OVER ();
--#
-- source: t/window_functions.test:3086
CREATE TABLE t1(a DECIMAL(4,2));
--#
-- source: t/window_functions.test:3091
CREATE TABLE t1(a REAL);
--#
-- source: t/window_functions.test:3092
INSERT INTO t1 VALUES(1.0);
--#
-- source: t/window_functions.test:3097
INSERT INTO t1 VALUES('00:00:01');
--#
-- source: t/window_functions.test:3106
CREATE TABLE t1(a JSON);
--#
-- source: t/window_functions.test:3118
INSERT INTO t1 values (2);
--#
-- source: t/window_functions.test:3120
INSERT INTO t1 values (3);
--#
-- source: t/window_functions.test:3122
INSERT INTO t1 values (4);
--#
-- source: t/window_functions.test:3125
SELECT i, i+1, SUM(i) OVER () FROM t1 GROUP BY i WITH ROLLUP;
--#
-- source: t/window_functions.test:3134
INSERT INTO t VALUES (1,1), (1,2), (2,3), (2,4), (2,5), (2,6), (3,7), (3,11), (4,8);
--#
-- source: t/window_functions.test:3137
SELECT * FROM (SELECT b, RANK() OVER (ORDER BY b) AS c FROM t GROUP BY a,b) s1 UNION
              (SELECT b, MAX(a) AS c FROM t GROUP BY a,b ) ORDER BY b;
--#
-- source: t/window_functions.test:3144
CREATE TABLE t (col_int int) ;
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
-- source: t/window_functions.test:3317
PREPARE ps FROM "SELECT  AVG(c2)  OVER ( ) AS res FROM  te2";
--#
-- source: t/window_functions.test:3321
CREATE PROCEDURE p1() SELECT  AVG(c2)  OVER ( ) AS res FROM  te2;
--#
-- source: t/window_functions_big.test:15
SET tmp_table_size=167772160;
--#
-- source: t/window_functions_big.test:16
SET max_heap_table_size=167772160;
--#
-- source: t/window_functions_big.test:17
SET internal_tmp_mem_storage_engine=MEMORY;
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
-- source: t/window_functions_big.test:74
TRUNCATE cpy;
--#
-- source: t/window_functions_big.test:77
set tmp_table_size=16384;
--#
-- source: t/window_functions_big.test:78
set max_heap_table_size=16384;
--#
-- source: t/window_functions_big.test:86
DROP TABLE td, cpy;
--#
-- source: t/window_functions_big.test:89
SET tmp_table_size=DEFAULT;
--#
-- source: t/window_functions_big.test:90
SET max_heap_table_size=DEFAULT;
--#
-- source: t/window_functions_big.test:91
SET internal_tmp_mem_storage_engine=DEFAULT;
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
-- source: t/window_functions_big.test:410
SET SESSION big_tables=(SELECT CAST(@sav_big AS SIGNED));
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
-- source: t/window_functions_bugs.test:352
SET SESSION windowing_use_high_precision= FALSE;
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
-- source: t/window_functions_bugs.test:372
SET SESSION windowing_use_high_precision= TRUE;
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
-- source: t/window_functions_bugs.test:437
DO UNHEX(SUM(@g)OVER());
--#
-- source: t/window_functions_bugs.test:438
DO BIT_LENGTH(AVG(@f)OVER());
--#
-- source: t/window_functions_bugs.test:439
DO COMPRESS(SUM(' >')OVER());
--#
-- source: t/window_functions_bugs.test:440
DO LTRIM(AVG(LOG2(@c))OVER());
--#
-- source: t/window_functions_bugs.test:441
DO (~(SUM(@f)OVER()));
--#
-- source: t/window_functions_bugs.test:442
DO IS_UUID(SUM(@e)OVER());
--#
-- source: t/window_functions_bugs.test:443
DO TO_BASE64(AVG(@d)OVER());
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
-- source: t/window_functions_bugs.test:549
SET @f =
(
  SELECT NTILE(39) OVER w1 FROM t
  WINDOW w1 AS(ORDER BY a)
);
--#
-- source: t/window_functions_bugs.test:555
PREPARE stmt FROM 'SELECT NTILE(39) OVER w1 FROM t
WINDOW w1 AS(ORDER BY a)';
--#
-- source: t/window_functions_bugs.test:561
SET @f =
(
  SELECT NTILE(39) OVER w1 FROM t
  WINDOW w1 AS(ORDER BY b)
);
--#
-- source: t/window_functions_bugs.test:567
PREPARE stmt FROM 'SELECT NTILE(39) OVER w1 FROM t
WINDOW w1 AS(ORDER BY b)';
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
-- source: t/window_functions_bugs.test:717
PREPARE stmt FROM "SELECT RANK() OVER (ORDER BY a) FROM t1 GROUP BY a";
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
-- source: t/window_functions_bugs.test:1107
SET SESSION windowing_use_high_precision=default;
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
-- source: t/window_functions_bugs.test:1196
PREPARE stmt1 FROM "
  SELECT a.i, (LAST_VALUE(a.i) OVER outer_window) = a.i AS result
  FROM (SELECT LAG(i) OVER inner_window AS i_lag,
               i AS i
        FROM t
        WINDOW inner_window AS (ORDER BY i) ) AS a
  WINDOW outer_window AS (ORDER BY a.i)";
--#
-- source: t/window_functions_bugs.test:1207
DROP PREPARE stmt1;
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
-- source: t/window_functions_explain.test:19
EXPLAIN FORMAT=JSON SELECT i, j, SUM(i+j) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) foo FROM t;
--#
-- source: t/window_functions_explain.test:20
EXPLAIN FORMAT=JSON SELECT i, j, SUM(i+j) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo;
--#
-- source: t/window_functions_explain.test:21
EXPLAIN FORMAT=JSON SELECT i, j, SUM(i+j) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo DESC;
--#
-- source: t/window_functions_explain.test:24
EXPLAIN FORMAT=JSON SELECT i, j, SUM(i+j) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo DESC LIMIT 3;
--#
-- source: t/window_functions_explain.test:27
EXPLAIN FORMAT=JSON SELECT i, j, SUM(i+j) OVER (ORDER BY j ROWS UNBOUNDED PRECEDING) foo FROM t;
--#
-- source: t/window_functions_explain.test:28
EXPLAIN FORMAT=JSON SELECT i, j, SUM(i+j) OVER (ORDER BY j ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo;
--#
-- source: t/window_functions_explain.test:29
EXPLAIN FORMAT=JSON SELECT i, j, SUM(i+j) OVER (ORDER BY j ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo DESC;
--#
-- source: t/window_functions_explain.test:40
EXPLAIN FORMAT=JSON SELECT * FROM v;
--#
-- source: t/window_functions_explain.test:43
EXPLAIN FORMAT=JSON SELECT i, j, SUM(i+j) OVER (ORDER BY j DESC ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo;
--#
-- source: t/window_functions_explain.test:44
EXPLAIN FORMAT=JSON SELECT i, j, SUM(i+j) OVER (ORDER BY j DESC ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo DESC;
--#
-- source: t/window_functions_explain.test:50
EXPLAIN FORMAT=JSON SELECT SUM(i) OVER () FROM t;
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
-- source: t/window_functions_explain.test:64
EXPLAIN FORMAT=JSON SELECT k, SUM(k) OVER (ROWS UNBOUNDED PRECEDING) wf FROM t;
--#
-- source: t/window_functions_explain.test:65
EXPLAIN FORMAT=JSON SELECT k, MIN(i), SUM(j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) wf FROM t GROUP BY (k);
--#
-- source: t/window_functions_explain.test:66
EXPLAIN FORMAT=JSON SELECT k, MIN(i), SUM(j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) wf FROM t GROUP BY (k) ORDER BY wf DESC;
--#
-- source: t/window_functions_explain.test:68
EXPLAIN FORMAT=JSON SELECT k, GROUP_CONCAT(j ORDER BY j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t GROUP BY (k);
--#
-- source: t/window_functions_explain.test:69
EXPLAIN FORMAT=JSON SELECT k, AVG(DISTINCT j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t GROUP BY (k);
--#
-- source: t/window_functions_explain.test:70
EXPLAIN FORMAT=JSON SELECT k, GROUP_CONCAT(j ORDER BY j), SUM(k+1) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t GROUP BY (k);
--#
-- source: t/window_functions_explain.test:71
EXPLAIN FORMAT=JSON SELECT k, GROUP_CONCAT(j ORDER BY j), SUM(k+1) OVER (ORDER BY k DESC ROWS UNBOUNDED PRECEDING) foo FROM t GROUP BY (k);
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
-- source: t/window_functions_explain.test:96
EXPLAIN FORMAT=JSON SELECT RANK() OVER (ORDER BY user_id) r FROM t2;
--#
-- source: t/window_functions_explain.test:97
EXPLAIN FORMAT=JSON SELECT DENSE_RANK() OVER (ORDER BY user_id) r FROM t2;
--#
-- source: t/window_functions_explain.test:99
EXPLAIN FORMAT=JSON SELECT sex, SUM(DISTINCT id) AS uids FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex ORDER BY uids;
--#
-- source: t/window_functions_explain.test:102
EXPLAIN FORMAT=JSON SELECT id, sex, RANK() OVER (ORDER BY sex) FROM t1 ORDER BY id;
--#
-- source: t/window_functions_explain.test:103
EXPLAIN FORMAT=JSON SELECT id, sex, DENSE_RANK() OVER (ORDER BY sex) FROM t1 ORDER BY id;
--#
-- source: t/window_functions_explain.test:105
EXPLAIN FORMAT=JSON SELECT sex, RANK() OVER (ORDER BY sex DESC) `rank`, AVG(DISTINCT id) AS uids FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex ORDER BY sex;
--#
-- source: t/window_functions_explain.test:109
EXPLAIN FORMAT=JSON SELECT  sex, AVG(id) AS uids, RANK() OVER w `rank` FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex
   WINDOW w AS (ORDER BY AVG(id));
--#
-- source: t/window_functions_explain.test:114
EXPLAIN FORMAT=JSON SELECT  sex, AVG(DISTINCT id) AS uids, RANK() OVER w `rank` FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex
   WINDOW w AS (ORDER BY AVG(DISTINCT id) DESC) ORDER BY sex;
--#
-- source: t/window_functions_explain.test:128
INSERT INTO t1 VALUES (10, NULL), (11, NULL);
--#
-- source: t/window_functions_explain.test:130
EXPLAIN FORMAT=JSON SELECT id, sex, RANK() OVER w, DENSE_RANK() OVER w FROM t1
   WINDOW w AS (ORDER BY sex) ORDER BY id;
--#
-- source: t/window_functions_explain.test:132
EXPLAIN FORMAT=JSON SELECT id, sex, RANK() OVER (ORDER BY sex DESC) FROM t1 ORDER BY id;
--#
-- source: t/window_functions_explain.test:134
EXPLAIN FORMAT=JSON SELECT id value,
       SUM(id) OVER (ROWS UNBOUNDED PRECEDING)
       FROM t1 u, t2 WHERE t2.user_id = u.id;
--#
-- source: t/window_functions_explain.test:139
EXPLAIN FORMAT=JSON SELECT AVG(id) average,
       SUM(AVG(id)) OVER (ROWS UNBOUNDED PRECEDING)
       FROM t1 u, t2 WHERE t2.user_id = u.id GROUP BY sex;
--#
-- source: t/window_functions_explain.test:145
EXPLAIN FORMAT=JSON SELECT sex, AVG(id), RANK() OVER (ORDER BY AVG(id) DESC) FROM t1 GROUP BY sex ORDER BY sex;
--#
-- source: t/window_functions_explain.test:146
EXPLAIN FORMAT=JSON SELECT sex, RANK() OVER (ORDER BY AVG(id) DESC) FROM t1 GROUP BY sex ORDER BY sex;
--#
-- source: t/window_functions_explain.test:150
EXPLAIN FORMAT=JSON SELECT          RANK() OVER (ORDER BY AVG(id)) FROM t1;
--#
-- source: t/window_functions_explain.test:151
EXPLAIN FORMAT=JSON SELECT AVG(id), RANK() OVER (ORDER BY AVG(id)) FROM t1;
--#
-- source: t/window_functions_explain.test:152
EXPLAIN FORMAT=JSON SELECT AVG(id), SUM(AVG(id)) OVER (ORDER BY AVG(id) ROWS UNBOUNDED PRECEDING) FROM t1;
--#
-- source: t/window_functions_explain.test:155
EXPLAIN FORMAT=JSON SELECT sex, id, RANK() OVER (PARTITION BY sex ORDER BY id DESC) FROM t1;
--#
-- source: t/window_functions_explain.test:156
EXPLAIN FORMAT=JSON SELECT sex, id, RANK() OVER (PARTITION BY sex ORDER BY id ASC) FROM t1;
--#
-- source: t/window_functions_explain.test:158
EXPLAIN FORMAT=JSON SELECT sex, id, SUM(id) OVER w summ, RANK() OVER w `rank` FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ASC ROWS UNBOUNDED PRECEDING);
--#
-- source: t/window_functions_explain.test:160
EXPLAIN FORMAT=JSON SELECT sex, id, SUM(id) OVER w summ, RANK() OVER w `rank` FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ASC ROWS UNBOUNDED PRECEDING) ORDER BY summ;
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
-- source: t/window_functions_explain.test:174
EXPLAIN FORMAT=JSON SELECT * FROM (SELECT  RANK() OVER (ORDER BY d) AS `rank`, d, date FROM t) alias ORDER BY `rank`, d, date;
--#
-- source: t/window_functions_explain.test:175
EXPLAIN FORMAT=JSON SELECT * FROM (SELECT RANK() OVER (ORDER BY date) AS `rank`, date, d FROM t) alias ORDER BY `rank`, d DESC;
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
-- source: t/window_functions_explain.test:191
EXPLAIN FORMAT=JSON SELECT i, j, SUM(j) OVER (PARTITION BY i  ORDER BY j ROWS UNBOUNDED PRECEDING) FROM t;
--#
-- source: t/window_functions_explain.test:193
EXPLAIN FORMAT=JSON SELECT SUM(id), SUM(SUM(id)) OVER (ORDER BY sex ROWS UNBOUNDED PRECEDING) FROM t1,t2 WHERE t1.id=t2.user_id GROUP BY sex;
--#
-- source: t/window_functions_explain.test:195
EXPLAIN FORMAT=JSON SELECT RANK() OVER w FROM t1,t2 WHERE t1.id=t2.user_id WINDOW w AS (PARTITION BY id ORDER BY sex);
--#
-- source: t/window_functions_explain.test:196
EXPLAIN FORMAT=JSON SELECT RANK() OVER w FROM (SELECT * FROM t1,t2 WHERE t1.id=t2.user_id) t WINDOW w AS (PARTITION BY id ORDER BY sex);
--#
-- source: t/window_functions_explain.test:199
EXPLAIN FORMAT=JSON SELECT  SUM(id) OVER (PARTITION BY sex ORDER BY id ROWS UNBOUNDED PRECEDING) summ, sex FROM t1;
--#
-- source: t/window_functions_explain.test:204
EXPLAIN FORMAT=JSON SELECT user_id, ROW_NUMBER() OVER (PARTITION BY user_id) FROM t2;
--#
-- source: t/window_functions_explain.test:206
EXPLAIN FORMAT=JSON SELECT * FROM t1,t2 WHERE t1.id=t2.user_id;
--#
-- source: t/window_functions_explain.test:208
EXPLAIN FORMAT=JSON SELECT sex, id, date, ROW_NUMBER() OVER w AS row_no, RANK() OVER w AS `rank` FROM t1,t2
       WHERE t1.id=t2.user_id
       WINDOW w AS (PARTITION BY id ORDER BY sex);
--#
-- source: t/window_functions_explain.test:212
EXPLAIN FORMAT=JSON SELECT sex, id, date, ROW_NUMBER() OVER w AS row_no, RANK() OVER w AS `rank` FROM t1,t2
       WHERE t1.id=t2.user_id
       WINDOW w AS (PARTITION BY date ORDER BY id);
--#
-- source: t/window_functions_explain.test:219
EXPLAIN FORMAT=JSON SELECT  date,id, RANK() OVER w AS `rank` FROM t1,t2 WINDOW w AS (PARTITION BY date ORDER BY id);
--#
-- source: t/window_functions_explain.test:220
EXPLAIN FORMAT=JSON SELECT * from (SELECT  date,id, RANK() OVER w AS `rank` FROM t1,t2 WINDOW w AS (PARTITION BY date ORDER BY id)) t;
--#
-- source: t/window_functions_explain.test:226
EXPLAIN FORMAT=JSON SELECT t.*, SUM(t.`rank`) OVER (ROWS UNBOUNDED PRECEDING) FROM
   (SELECT sex, id, date, ROW_NUMBER() OVER w AS row_no, RANK() OVER w AS `rank` FROM t1,t2
       WHERE t1.id=t2.user_id
       WINDOW w AS (PARTITION BY date ORDER BY id)
   ) AS t;
--#
-- source: t/window_functions_explain.test:235
EXPLAIN FORMAT=JSON SELECT t1.*, RANK() OVER (ORDER BY sex), SUM(id) OVER (ORDER BY sex,id ROWS UNBOUNDED PRECEDING) FROM t1;
--#
-- source: t/window_functions_explain.test:236
EXPLAIN FORMAT=JSON SELECT * from (SELECT t1.*, SUM(id) OVER (ROWS UNBOUNDED PRECEDING), RANK() OVER (ORDER BY sex) FROM t1) alias ORDER BY id;
--#
-- source: t/window_functions_explain.test:238
EXPLAIN FORMAT=JSON SELECT t1.*, SUM(id) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING),
             RANK() OVER (ORDER BY sex,id),
             ROW_NUMBER() OVER (ORDER BY sex,id)
             FROM t1;
--#
-- source: t/window_functions_explain.test:244
EXPLAIN FORMAT=JSON SELECT t.*, SUM(id + r00 + r01) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING) AS s FROM (
   SELECT t1.*,
       RANK() OVER (ORDER BY sex) AS r00,
       RANK() OVER (ORDER BY sex DESC) AS r01,
       RANK() OVER (ORDER BY sex, id DESC) AS r02,
       RANK() OVER (PARTITION BY id ORDER BY sex) AS r03,
       RANK() OVER (ORDER BY sex) AS r04,
       RANK() OVER (ORDER BY sex) AS r05,
       RANK() OVER (ORDER BY sex) AS r06,
       RANK() OVER (ORDER BY sex) AS r07,
       RANK() OVER (ORDER BY sex) AS r08,
       RANK() OVER (ORDER BY sex) AS r09,
       RANK() OVER (ORDER BY sex) AS r10,
       RANK() OVER (ORDER BY sex) AS r11,
       RANK() OVER (ORDER BY sex) AS r12,
       RANK() OVER (ORDER BY sex) AS r13,
       RANK() OVER (ORDER BY sex) AS r14
       FROM t1) t;
--#
-- source: t/window_functions_explain.test:264
EXPLAIN FORMAT=JSON SELECT t.*, SUM(id + r00 + r01) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING) AS s FROM (
   SELECT t1.*,
       RANK() OVER (ORDER BY sex) AS r00,
       RANK() OVER (ORDER BY sex DESC) AS r01,
       RANK() OVER (ORDER BY sex, id DESC) AS r02,
       RANK() OVER (PARTITION BY id ORDER BY sex) AS r03,
       RANK() OVER (ORDER BY sex) AS r04,
       RANK() OVER (ORDER BY sex) AS r05,
       RANK() OVER (ORDER BY sex) AS r06,
       RANK() OVER (ORDER BY sex) AS r07,
       RANK() OVER (ORDER BY sex) AS r08,
       RANK() OVER (ORDER BY sex) AS r09,
       RANK() OVER (ORDER BY sex) AS r10,
       RANK() OVER (ORDER BY sex) AS r11,
       RANK() OVER (ORDER BY sex) AS r12,
       RANK() OVER (ORDER BY sex) AS r13,
       RANK() OVER (ORDER BY sex) AS r14
       FROM t1 LIMIT 4) t;
--#
-- source: t/window_functions_explain.test:287
EXPLAIN FORMAT=JSON SELECT SUM(id) OVER w * 2, AVG(id) OVER w, COUNT(id) OVER w FROM t1
       WINDOW w AS (PARTITION BY sex);
--#
-- source: t/window_functions_explain.test:290
EXPLAIN FORMAT=JSON SELECT * FROM (
SELECT id, SUM(id) OVER w, COUNT(*) OVER w, sex FROM t1
       WINDOW w AS (PARTITION BY sex)
       ) alias ORDER BY id;
--#
-- source: t/window_functions_explain.test:295
EXPLAIN FORMAT=JSON SELECT SUM(id) OVER w FROM t1 WINDOW w AS (PARTITION BY sex);
--#
-- source: t/window_functions_explain.test:297
EXPLAIN FORMAT=JSON SELECT id, SUM(id) OVER w, sex FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions_explain.test:310
EXPLAIN FORMAT=JSON SELECT SUM(id) OVER w FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions_explain.test:314
EXPLAIN FORMAT=JSON SELECT id, SUM(id) OVER w, sex FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions_explain.test:318
EXPLAIN FORMAT=JSON SELECT SUM(id) OVER w, COUNT(*) OVER w FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions_explain.test:322
EXPLAIN FORMAT=JSON SELECT id, AVG(id) OVER (ROWS UNBOUNDED PRECEDING) FROM t1;
--#
-- source: t/window_functions_explain.test:324
EXPLAIN FORMAT=JSON SELECT id, AVG(id) OVER w, COUNT(id) OVER w FROM t1
       WINDOW w AS (ORDER BY id ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/window_functions_explain.test:329
INSERT INTO td VALUES (2),(2),(3),(1),(1.2),(NULL);
--#
-- source: t/window_functions_explain.test:330
ANALYZE TABLE td;
--#
-- source: t/window_functions_explain.test:331
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER (ORDER BY d), AVG(d) OVER (ORDER BY d) FROM td;
--#
-- source: t/window_functions_explain.test:332
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER (ORDER BY d), AVG(d) OVER () FROM td;
--#
-- source: t/window_functions_explain.test:333
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER (ORDER BY d), AVG(d) OVER (ORDER BY d ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING) FROM td;
--#
-- source: t/window_functions_explain.test:337
INSERT INTO td VALUES (1.7976931348623157E+307), (1);
--#
-- source: t/window_functions_explain.test:342
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER (ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING) FROM td;
--#
-- source: t/window_functions_explain.test:351
INSERT INTO td VALUES (10),(1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/window_functions_explain.test:353
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, AVG(d) OVER w FROM td
  WINDOW w AS (ORDER BY d RANGE BETWEEN 2 PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions_explain.test:355
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, AVG(d) OVER w FROM td
  WINDOW w AS (ORDER BY d RANGE BETWEEN 2 PRECEDING AND 2 FOLLOWING);
--#
-- source: t/window_functions_explain.test:357
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, AVG(d) OVER w FROM td
  WINDOW w AS (ORDER BY d RANGE BETWEEN CURRENT ROW AND 2 FOLLOWING);
--#
-- source: t/window_functions_explain.test:395
EXPLAIN FORMAT=JSON SELECT id, NTILE(1) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions_explain.test:396
EXPLAIN FORMAT=JSON SELECT id, NTILE(2) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions_explain.test:397
EXPLAIN FORMAT=JSON SELECT id, NTILE(5) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions_explain.test:398
EXPLAIN FORMAT=JSON SELECT id, NTILE(11) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions_explain.test:400
EXPLAIN FORMAT=JSON SELECT id, ROW_NUMBER() OVER w, NTILE(4) OVER w, SUM(id) OVER w FROM t1
    WINDOW w AS (ORDER BY id ROWS 1 PRECEDING);
--#
-- source: t/window_functions_explain.test:404
EXPLAIN FORMAT=JSON SELECT id, NTILE(3) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions_explain.test:411
EXPLAIN FORMAT=JSON SELECT (ROW_NUMBER() OVER w1 * 5 - 1) DIV (COUNT(*) OVER w2) + 1 AS cnt
    FROM t1 WINDOW w1 AS (ORDER BY id ASC),
                   w2 AS ();
--#
-- source: t/window_functions_explain.test:415
EXPLAIN FORMAT=JSON SELECT  (ROW_NUMBER() OVER w1 * 5 - 1) DIV (COUNT(*) OVER w2) + 1 AS ntile_manually,
        COUNT(*) OVER w3
    FROM t1 WINDOW w1 AS (ORDER BY id ASC),
                   w2 AS (), w3 AS ();
--#
-- source: t/window_functions_explain.test:421
EXPLAIN FORMAT=JSON SELECT id, ROW_NUMBER() OVER w, SUM(id) OVER w, NTILE(5) OVER w FROM t1
    WINDOW w AS (ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND 2 PRECEDING);
--#
-- source: t/window_functions_explain.test:429
EXPLAIN FORMAT=JSON SELECT ROW_NUMBER() OVER w, id, SUM(id) OVER w, sex FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions_explain.test:432
EXPLAIN FORMAT=JSON SELECT ROW_NUMBER() OVER w, SUM(id) OVER w FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions_explain.test:439
EXPLAIN FORMAT=JSON SELECT RANK() OVER w, id, SUM(id) OVER w, sex FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id);
--#
-- source: t/window_functions_explain.test:442
EXPLAIN FORMAT=JSON SELECT RANK() OVER w, SUM(id) OVER w FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions_explain.test:446
EXPLAIN FORMAT=JSON SELECT id, sex, SUM(id) OVER w,
                ROW_NUMBER() OVER w,
                RANK() OVER w  FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions_explain.test:457
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS ();
--#
-- source: t/window_functions_explain.test:459
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions_explain.test:460
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (PARTITION BY sex ORDER BY id);
--#
-- source: t/window_functions_explain.test:461
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id DESC);
--#
-- source: t/window_functions_explain.test:462
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id ROWS  2 PRECEDING);
--#
-- source: t/window_functions_explain.test:463
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id RANGE 2 PRECEDING);
--#
-- source: t/window_functions_explain.test:464
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions_explain.test:465
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions_explain.test:466
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions_explain.test:467
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions_explain.test:475
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions_explain.test:476
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id RANGE BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions_explain.test:480
ANALYZE TABLE td1;
--#
-- source: t/window_functions_explain.test:482
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS ();
--#
-- source: t/window_functions_explain.test:483
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions_explain.test:484
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (PARTITION BY sex ORDER BY id);
--#
-- source: t/window_functions_explain.test:485
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id DESC);
--#
-- source: t/window_functions_explain.test:486
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id ROWS  2 PRECEDING);
--#
-- source: t/window_functions_explain.test:487
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id RANGE 2 PRECEDING);
--#
-- source: t/window_functions_explain.test:488
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions_explain.test:489
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions_explain.test:490
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions_explain.test:491
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions_explain.test:492
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions_explain.test:493
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id RANGE BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions_explain.test:499
ANALYZE TABLE td_dec;
--#
-- source: t/window_functions_explain.test:500
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS ();
--#
-- source: t/window_functions_explain.test:501
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions_explain.test:502
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (PARTITION BY sex ORDER BY id);
--#
-- source: t/window_functions_explain.test:503
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id DESC);
--#
-- source: t/window_functions_explain.test:504
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id ROWS  2 PRECEDING);
--#
-- source: t/window_functions_explain.test:505
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id RANGE 2 PRECEDING);
--#
-- source: t/window_functions_explain.test:506
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions_explain.test:507
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions_explain.test:508
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions_explain.test:509
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions_explain.test:510
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions_explain.test:511
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id RANGE BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions_explain.test:516
ANALYZE TABLE td_str;
--#
-- source: t/window_functions_explain.test:517
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS ();
--#
-- source: t/window_functions_explain.test:518
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions_explain.test:519
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (PARTITION BY sex ORDER BY id);
--#
-- source: t/window_functions_explain.test:520
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id DESC);
--#
-- source: t/window_functions_explain.test:521
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id ROWS  2 PRECEDING);
--#
-- source: t/window_functions_explain.test:522
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions_explain.test:523
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions_explain.test:524
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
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
-- source: t/window_functions_explain.test:535
ANALYZE TABLE t_date;
--#
-- source: t/window_functions_explain.test:537
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS ();
--#
-- source: t/window_functions_explain.test:538
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions_explain.test:539
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id DESC);
--#
-- source: t/window_functions_explain.test:540
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id ROWS  2 PRECEDING);
--#
-- source: t/window_functions_explain.test:542
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions_explain.test:544
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions_explain.test:545
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions_explain.test:553
EXPLAIN FORMAT=JSON SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions_explain.test:577
ANALYZE TABLE t_time;
--#
-- source: t/window_functions_explain.test:583
ANALYZE TABLE t_time2;
--#
-- source: t/window_functions_explain.test:586
EXPLAIN FORMAT=JSON SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS ();
--#
-- source: t/window_functions_explain.test:588
EXPLAIN FORMAT=JSON SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t);
--#
-- source: t/window_functions_explain.test:589
EXPLAIN FORMAT=JSON SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t DESC);
--#
-- source: t/window_functions_explain.test:590
EXPLAIN FORMAT=JSON SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t ROWS  2 PRECEDING);
--#
-- source: t/window_functions_explain.test:592
EXPLAIN FORMAT=JSON SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions_explain.test:594
EXPLAIN FORMAT=JSON SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions_explain.test:595
EXPLAIN FORMAT=JSON SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions_explain.test:596
EXPLAIN FORMAT=JSON SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions_explain.test:602
EXPLAIN FORMAT=JSON SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t);
--#
-- source: t/window_functions_explain.test:603
EXPLAIN FORMAT=JSON SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t DESC);
--#
-- source: t/window_functions_explain.test:604
EXPLAIN FORMAT=JSON SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t ROWS  2 PRECEDING);
--#
-- source: t/window_functions_explain.test:606
EXPLAIN FORMAT=JSON SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions_explain.test:608
EXPLAIN FORMAT=JSON SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions_explain.test:609
EXPLAIN FORMAT=JSON SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions_explain.test:610
EXPLAIN FORMAT=JSON SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions_explain.test:619
EXPLAIN FORMAT=JSON SELECT * FROM t1;
--#
-- source: t/window_functions_explain.test:634
ANALYZE TABLE t22;
--#
-- source: t/window_functions_explain.test:637
EXPLAIN FORMAT=JSON SELECT id, SUM(id) OVER (ORDER BY id RANGE 2 PRECEDING) FROM t1 ORDER BY id;
--#
-- source: t/window_functions_explain.test:638
EXPLAIN FORMAT=JSON SELECT id, SUM(id) OVER (ORDER BY id RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING) FROM t1 ORDER BY id;
--#
-- source: t/window_functions_explain.test:639
EXPLAIN FORMAT=JSON SELECT id, SUM(id) OVER (ORDER BY id RANGE UNBOUNDED PRECEDING) FROM t1 ORDER BY id;
--#
-- source: t/window_functions_explain.test:641
EXPLAIN FORMAT=JSON SELECT p, id, SUM(id) OVER (PARTITION BY p ORDER BY id RANGE 2 PRECEDING) FROM t11 ORDER BY p,id;
--#
-- source: t/window_functions_explain.test:642
EXPLAIN FORMAT=JSON SELECT p, id, SUM(id) OVER (PARTITION BY p ORDER BY id RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING) FROM t11 ORDER BY p,id;
--#
-- source: t/window_functions_explain.test:643
EXPLAIN FORMAT=JSON SELECT p, id, SUM(id) OVER (PARTITION BY p ORDER BY id RANGE UNBOUNDED PRECEDING) FROM t11 ORDER BY p,id;
--#
-- source: t/window_functions_explain.test:646
EXPLAIN FORMAT=JSON SELECT user_id, SUM(user_id) OVER w, AVG(user_id) OVER w FROM t2 WINDOW w AS (ORDER BY user_id);
--#
-- source: t/window_functions_explain.test:648
EXPLAIN FORMAT=JSON SELECT p, user_id, SUM(user_id) OVER w, AVG(user_id) OVER w FROM t22 WINDOW w AS (PARTITION BY p ORDER BY user_id) ORDER BY p;
--#
-- source: t/window_functions_explain.test:654
EXPLAIN FORMAT=JSON SELECT user_id, SUM(user_id) OVER w, AVG(user_id) OVER w1 FROM t2
    WINDOW w AS (ORDER BY user_id), w1 AS (ORDER BY user_id);
--#
-- source: t/window_functions_explain.test:659
EXPLAIN FORMAT=JSON SELECT NTILE(5) OVER w, ROW_NUMBER() OVER w, id, SUM(id) OVER w FROM t1
    WINDOW w AS (ORDER BY id DESC RANGE 2 PRECEDING);
--#
-- source: t/window_functions_explain.test:661
EXPLAIN FORMAT=JSON SELECT p, NTILE(5) OVER w, ROW_NUMBER() OVER w, id, SUM(id) OVER w FROM t11
    WINDOW w AS (PARTITION BY p ORDER BY id DESC RANGE 2 PRECEDING);
--#
-- source: t/window_functions_explain.test:668
INSERT INTO t3
  VALUES (1.1),(1.9),(4.0),(8.3),(16.0),(24.0),(20.1),(22.0),(23.0);
--#
-- source: t/window_functions_explain.test:672
EXPLAIN FORMAT=JSON SELECT d, SUM(d) OVER w, COUNT(*) OVER w FROM t3 WINDOW w AS (ORDER BY d RANGE BETWEEN 2.1 PRECEDING AND 1.1 FOLLOWING);
--#
-- source: t/window_functions_explain.test:680
INSERT INTO tj(j) VALUES ('1'), ('2'), ('3'), ('4'), ('5'), (NULL);
--#
-- source: t/window_functions_explain.test:683
ANALYZE TABLE tj;
--#
-- source: t/window_functions_explain.test:684
EXPLAIN FORMAT=JSON SELECT CAST(SUM(j) OVER () AS JSON) FROM tj;
--#
-- source: t/window_functions_explain.test:690
EXPLAIN FORMAT=JSON SELECT DISTINCT i,COUNT(*) OVER () FROM tj;
--#
-- source: t/window_functions_explain.test:692
EXPLAIN FORMAT=JSON SELECT DISTINCT i,NTILE(3) OVER (ORDER BY i), SUM(i) OVER (), COUNT(*) OVER () FROM tj ORDER BY NTILE(3) OVER (ORDER BY i);
--#
-- source: t/window_functions_explain.test:699
EXPLAIN FORMAT=JSON SELECT * FROM tj2;
--#
-- source: t/window_functions_explain.test:701
EXPLAIN FORMAT=JSON SELECT          COUNT(*) OVER (), MOD(SUM(i),2) FROM tj2 GROUP BY i;
--#
-- source: t/window_functions_explain.test:702
EXPLAIN FORMAT=JSON SELECT DISTINCT COUNT(*) OVER (), MOD(SUM(i),2) FROM tj2 GROUP BY i;
--#
-- source: t/window_functions_explain.test:705
EXPLAIN FORMAT=JSON SELECT i, SUM(i) OVER (), MOD(SUM(i),2) FROM tj2 GROUP BY i;
--#
-- source: t/window_functions_explain.test:706
EXPLAIN FORMAT=JSON SELECT i, SUM(SUM(i)) OVER (), SUM(i) OVER (ORDER BY i), MOD(SUM(i),2), SUM(i) FROM tj2 GROUP BY i;
--#
-- source: t/window_functions_explain.test:715
EXPLAIN FORMAT=JSON SELECT LAST_VALUE(j) OVER w, FIRST_VALUE(j) OVER w FROM tj WINDOW w AS (PARTITION BY i ORDER BY j ROWS UNBOUNDED PRECEDING);
--#
-- source: t/window_functions_explain.test:717
EXPLAIN FORMAT=JSON SELECT i, LAST_VALUE((CAST(j AS UNSIGNED))) OVER w, FIRST_VALUE(CAST(j AS UNSIGNED)) OVER w FROM tj
    WINDOW w AS (PARTITION BY i ORDER BY CAST(j AS UNSIGNED) RANGE UNBOUNDED PRECEDING);
--#
-- source: t/window_functions_explain.test:720
EXPLAIN FORMAT=JSON SELECT j,CAST(SUM(j) OVER (PARTITION BY i) AS JSON), CAST(SUM(j) OVER () AS JSON) FROM tj;
--#
-- source: t/window_functions_explain.test:721
EXPLAIN FORMAT=JSON SELECT j,CAST(SUM(j) OVER (PARTITION BY i ROWS UNBOUNDED PRECEDING) AS JSON), CAST(SUM(j) OVER (PARTITION BY i ROWS UNBOUNDED PRECEDING) AS JSON) FROM tj;
--#
-- source: t/window_functions_explain.test:724
EXPLAIN FORMAT=JSON SELECT i, ROW_NUMBER() OVER () FROM tj UNION ALL SELECT i, ROW_NUMBER() OVER () FROM tj;
--#
-- source: t/window_functions_explain.test:725
EXPLAIN FORMAT=JSON SELECT * FROM (SELECT i, j, ROW_NUMBER() OVER (ORDER BY j) FROM tj UNION SELECT i, j, ROW_NUMBER() OVER (ORDER BY j) FROM tj) alias;
--#
-- source: t/window_functions_explain.test:734
INSERT INTO tj VALUES ('1'), ('2'), ('3'), ('4'), ('5'), (NULL);
--#
-- source: t/window_functions_explain.test:735
EXPLAIN FORMAT=JSON SELECT j, JSON_TYPE(j), SUM(j) OVER (ORDER BY j ROWS 3 PRECEDING) FROM tj;
--#
-- source: t/window_functions_explain.test:740
EXPLAIN FORMAT=JSON SELECT j,
       JSON_TYPE(j),
       SUM(CASE WHEN JSON_TYPE(j) = 'ARRAY' THEN j->"$[0]" ELSE j END)
         OVER (ORDER BY j ROWS 3 PRECEDING)
  FROM tj;
--#
-- source: t/window_functions_explain.test:748
INSERT INTO t5 VALUES (1), (2), (3), (4), (5), (6), (7);
--#
-- source: t/window_functions_explain.test:751
EXPLAIN FORMAT=JSON SELECT b, COUNT(*) OVER (ORDER BY b RANGE BETWEEN 1 FOLLOWING AND  100 FOLLOWING) bb FROM t5;
--#
-- source: t/window_functions_explain.test:798
EXPLAIN FORMAT=JSON SELECT id, AVG(id) OVER (PARTITION BY id) summ FROM t1;
--#
-- source: t/window_functions_explain.test:799
EXPLAIN FORMAT=JSON SELECT     AVG(id) OVER (PARTITION BY id) summ FROM t1;
--#
-- source: t/window_functions_explain.test:801
EXPLAIN FORMAT=JSON SELECT id, AVG(id) OVER (PARTITION BY id) summ,
           AVG(id) OVER (PARTITION BY id) summ2 FROM t1;
--#
-- source: t/window_functions_explain.test:804
EXPLAIN FORMAT=JSON SELECT     AVG(id) OVER (PARTITION BY id) summ,
           AVG(id) OVER (PARTITION BY id) summ2 FROM t1;
--#
-- source: t/window_functions_explain.test:810
EXPLAIN FORMAT=JSON SELECT COUNT(id) OVER w, id, AVG(id) OVER w, SUM(id) OVER w, FIRST_VALUE(id) OVER w FROM t1
  WINDOW w AS (ORDER BY id RANGE 1 PRECEDING);
--#
-- source: t/window_functions_explain.test:815
EXPLAIN FORMAT=JSON SELECT id, count(id) over w, count(*) over w, FIRST_VALUE(id) OVER w FROM t1
  WINDOW w AS (ORDER BY id ASC  RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions_explain.test:818
EXPLAIN FORMAT=JSON SELECT id, count(id) over w, count(*) over w, FIRST_VALUE(id) OVER w FROM t1
  WINDOW w AS (ORDER BY id DESC RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions_explain.test:823
ANALYZE TABLE ss;
--#
-- source: t/window_functions_explain.test:825
EXPLAIN FORMAT=JSON SELECT sex, NTILE(2) OVER w, SUM(ASCII(sex)) OVER w s FROM t1
    HAVING sex=(SELECT c FROM ss LIMIT 1)
    WINDOW w AS (ORDER BY id ROWS UNBOUNDED PRECEDING);
--#
-- source: t/window_functions_explain.test:829
EXPLAIN FORMAT=JSON SELECT sex, AVG(id), ROW_NUMBER() OVER w FROM t1
   GROUP BY sex HAVING sex='M' OR sex IS NULL
   WINDOW w AS (ORDER BY AVG(id)) ORDER BY sex DESC;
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
-- source: t/window_functions_explain.test:853
EXPLAIN FORMAT=JSON SELECT *, RANK() OVER (ORDER BY i,j,k) AS O_IJK,
          RANK() OVER (ORDER BY j) AS O_J,
          RANK() OVER (ORDER BY k,j) AS O_KJ FROM t ORDER BY i,j,k;
--#
-- source: t/window_functions_explain.test:877
EXPLAIN FORMAT=JSON SELECT ROW_NUMBER() OVER ();
--#
-- source: t/window_functions_explain.test:879
EXPLAIN FORMAT=JSON SELECT *, ABS(ROW_NUMBER() OVER (ORDER BY s1,s2))
 - ROW_NUMBER() OVER (ORDER BY s1,s2) AS X FROM t1;
--#
-- source: t/window_functions_explain.test:881
EXPLAIN FORMAT=JSON SELECT RANK() OVER (ORDER BY AVG(s1)) FROM t1;
--#
-- source: t/window_functions_explain.test:886
EXPLAIN FORMAT=JSON SELECT COUNT(*) OVER (ORDER BY s2) FROM t1 WHERE s2 IS NULL;
--#
-- source: t/window_functions_explain.test:888
EXPLAIN FORMAT=JSON SELECT * FROM (
  SELECT *,DENSE_RANK() OVER (ORDER BY s2 DESC),
           DENSE_RANK() OVER (ORDER BY s2) FROM t1
           ) alias ORDER BY s1,s2;
--#
-- source: t/window_functions_explain.test:893
EXPLAIN FORMAT=JSON SELECT * FROM (
  SELECT *, SUM(s1) OVER (ORDER BY s1) FROM t1 ORDER BY s1
         ) alias ORDER BY s1,s2;
--#
-- source: t/window_functions_explain.test:898
EXPLAIN FORMAT=JSON SELECT AVG(s1), RANK() OVER (ORDER BY s1) FROM t1;
--#
-- source: t/window_functions_explain.test:905
EXPLAIN FORMAT=JSON SELECT *, AVG(s1) OVER () FROM t1;
--#
-- source: t/window_functions_explain.test:906
EXPLAIN FORMAT=JSON SELECT *, AVG(s1) OVER (ROWS UNBOUNDED PRECEDING) FROM t1;
--#
-- source: t/window_functions_explain.test:912
INSERT INTO t VALUES (1,1,1), (1,1,2), (1,1,3),
                     (1,2,1), (1,2,2), (1,2,3),
                     (1,3,1), (1,3,2), (1,3,3),
                     (2,1,1), (2,1,2), (2,1,3),
                     (2,2,1), (2,2,2), (2,2,3),
                     (2,3,1), (2,3,2), (2,3,3);
--#
-- source: t/window_functions_explain.test:922
EXPLAIN FORMAT=JSON SELECT * FROM t ORDER BY RANK() OVER (ORDER BY a DESC,b,c);
--#
-- source: t/window_functions_explain.test:923
EXPLAIN FORMAT=JSON SELECT *, RANK() OVER (ORDER BY a DESC,b,c) AS `rank` FROM t ORDER BY `rank`;
--#
-- source: t/window_functions_explain.test:936
EXPLAIN FORMAT=JSON SELECT * FROM (
  SELECT a,b,c, RANK() OVER (ORDER BY 1*1) FROM t
  ) alias ORDER BY a,b,c;
--#
-- source: t/window_functions_explain.test:941
EXPLAIN FORMAT=JSON SELECT * FROM (SELECT count(*) OVER (), sum(c) OVER () AS sum1, a from t) as alias;
--#
-- source: t/window_functions_explain.test:944
EXPLAIN FORMAT=JSON SELECT * FROM (SELECT count(*) OVER () + sum(c) OVER () AS sum1, a from t) as alias;
--#
-- source: t/window_functions_explain.test:948
EXPLAIN FORMAT=JSON SELECT * FROM (SELECT SUM(b) OVER (), a FROM t) AS alias;
--#
-- source: t/window_functions_explain.test:950
EXPLAIN FORMAT=JSON SELECT * FROM (SELECT SUM(b) OVER (), b FROM t) AS alias;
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
-- source: t/window_functions_explain.test:979
EXPLAIN FORMAT=JSON SELECT SUM(a) OVER (ORDER BY b) FROM t;
--#
-- source: t/window_functions_explain.test:980
EXPLAIN FORMAT=JSON SELECT COUNT(*) OVER (ORDER BY b) FROM t;
--#
-- source: t/window_functions_explain.test:981
EXPLAIN FORMAT=JSON SELECT AVG(b) OVER (ORDER BY b) FROM t;
--#
-- source: t/window_functions_explain.test:982
EXPLAIN FORMAT=JSON SELECT a,b,LAST_VALUE(a) OVER (ORDER BY b,a) FROM t;
--#
-- source: t/window_functions_explain.test:983
EXPLAIN FORMAT=JSON SELECT NTILE(2) OVER (ORDER BY b) FROM t;
--#
-- source: t/window_functions_explain.test:992
EXPLAIN FORMAT=JSON SELECT a, b, COUNT(a) OVER w count,
             SUM(a) OVER w sum,
             AVG(a) over w average,
             LAST_VALUE(a) OVER w lastval FROM t1
   WINDOW w as (PARTITION BY a ORDER BY b ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/window_functions_explain.test:1001
EXPLAIN FORMAT=JSON SELECT a, b, COUNT(a) OVER w count,
             SUM(a) OVER w sum,
             AVG(a) OVER w average,
             LAST_VALUE(a) OVER w lastval FROM t1
   WINDOW w as (PARTITION BY a ORDER BY b ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/window_functions_explain.test:1007
EXPLAIN FORMAT=JSON SELECT a, b, COUNT(a) OVER w count,
             SUM(a) OVER w sum,
             AVG(a) OVER w average,
             LAST_VALUE(a) OVER w lastval FROM t1
   WINDOW w as (PARTITION BY a ORDER BY b ROWS BETWEEN 1 PRECEDING AND 2 FOLLOWING);
--#
-- source: t/window_functions_explain.test:1017
INSERT INTO  ta VALUES (1,1), (1,2), (1,3), (2,1), (2,2), (2,3);
--#
-- source: t/window_functions_explain.test:1018
ANALYZE TABLE ta;
--#
-- source: t/window_functions_explain.test:1019
EXPLAIN FORMAT=JSON SELECT last_value(b) OVER (ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) FROM ta;
--#
-- source: t/window_functions_explain.test:1024
INSERT INTO t VALUES (1.0), (2.0), (3.0);
--#
-- source: t/window_functions_explain.test:1026
EXPLAIN FORMAT=JSON SELECT SUM(d) OVER w, COUNT(*) OVER w FROM t WINDOW W AS (ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions_explain.test:1042
EXPLAIN FORMAT=JSON SELECT id, AVG(id) over w `avg`, SUM(id) OVER w `sum`, COUNT(*) OVER w cnt FROM t1 WINDOW w as (ORDER BY id RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions_explain.test:1044
EXPLAIN FORMAT=JSON SELECT d, AVG(d) over w `avg`, SUM(d) OVER w `sum`, COUNT(*) OVER w cnt FROM t1 WINDOW w as (ORDER BY d RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions_explain.test:1058
EXPLAIN FORMAT=JSON SELECT i, j, SUM(j) OVER w FROM t
       WINDOW w AS (PARTITION BY i ORDER BY j
                    ROWS BETWEEN UNBOUNDED PRECEDING AND 1 FOLLOWING);
--#
-- source: t/window_functions_explain.test:1065
EXPLAIN FORMAT=JSON SELECT SUM(j) OVER w, COUNT(j) OVER (),
AVG(j) OVER (w ORDER BY j), FIRST_VALUE(j) OVER w
FROM t WINDOW w AS (PARTITION BY i)
ORDER BY LAST_VALUE(j) OVER w, NTH_VALUE(j,1) OVER (),
ROW_NUMBER() OVER (PARTITION BY j);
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
-- source: t/window_functions_explain.test:1087
EXPLAIN FORMAT=JSON
   SELECT ROW_NUMBER() OVER () AS rn
   FROM ( t1 LEFT JOIN t2 ON (t2.a <= t1 . a ) )
   WHERE t1.a = 3
   GROUP BY t1.a;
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
-- source: t/window_functions_explain.test:1123
EXPLAIN FORMAT=JSON SELECT * FROM t;
--#
-- source: t/window_functions_explain.test:1124
EXPLAIN FORMAT=JSON SELECT * FROM t ORDER BY i;
--#
-- source: t/window_functions_explain.test:1125
EXPLAIN FORMAT=JSON SELECT * FROM t GROUP BY i;
--#
-- source: t/window_functions_explain.test:1126
EXPLAIN FORMAT=JSON SELECT * FROM t GROUP BY i ORDER BY i DESC;
--#
-- source: t/window_functions_explain.test:1127
EXPLAIN FORMAT=JSON SELECT ROW_NUMBER() OVER () FROM t;
--#
-- source: t/window_functions_explain.test:1128
EXPLAIN FORMAT=JSON SELECT DISTINCT i FROM t;
--#
-- source: t/window_functions_explain.test:1129
EXPLAIN FORMAT=JSON SELECT DISTINCT ROW_NUMBER() OVER () FROM t;
--#
-- source: t/window_functions_explain.test:1130
EXPLAIN FORMAT=JSON SELECT ROW_NUMBER() OVER () FROM t ORDER BY i;
--#
-- source: t/window_functions_explain.test:1131
EXPLAIN FORMAT=JSON SELECT ROW_NUMBER() OVER () FROM t GROUP BY i;
--#
-- source: t/window_functions_explain.test:1132
EXPLAIN FORMAT=JSON SELECT ROW_NUMBER() OVER (PARTITION BY i) FROM t;
--#
-- source: t/window_functions_explain.test:1133
EXPLAIN FORMAT=JSON SELECT DISTINCT ROW_NUMBER() OVER (PARTITION BY i) FROM t;
--#
-- source: t/window_functions_explain.test:1135
EXPLAIN FORMAT=JSON SELECT ROW_NUMBER() OVER (PARTITION BY i) FROM t ORDER BY i;
--#
-- source: t/window_functions_explain.test:1136
EXPLAIN FORMAT=JSON SELECT ROW_NUMBER() OVER (PARTITION BY i) FROM t ORDER BY i DESC;
--#
-- source: t/window_functions_explain.test:1137
EXPLAIN FORMAT=JSON SELECT ROW_NUMBER() OVER (PARTITION BY i), SUM(i) OVER () FROM t;
--#
-- source: t/window_functions_explain.test:1139
EXPLAIN FORMAT=JSON SELECT ROW_NUMBER() OVER (PARTITION BY i), SUM(i) OVER (ORDER BY i) FROM t;
--#
-- source: t/window_functions_explain.test:1140
EXPLAIN FORMAT=JSON SELECT ROW_NUMBER() OVER (PARTITION BY i), SUM(i) OVER (ORDER BY i DESC) FROM t;
--#
-- source: t/window_functions_explain.test:1141
EXPLAIN FORMAT=JSON SELECT ROW_NUMBER() OVER (PARTITION BY i), SUM(i) OVER (ORDER BY i DESC) FROM t GROUP BY i;
--#
-- source: t/window_functions_explain.test:1144
EXPLAIN FORMAT=JSON SELECT ROW_NUMBER() OVER (PARTITION BY i), SUM(i) OVER (ORDER BY i DESC) FROM t GROUP BY i ORDER BY i DESC;
--#
-- source: t/window_functions_explain.test:1146
EXPLAIN FORMAT=JSON SELECT ROW_NUMBER() OVER (PARTITION BY i), SUM(i) OVER (ORDER BY i DESC) FROM t GROUP BY i ORDER BY i;
--#
-- source: t/window_functions_explain.test:1148
EXPLAIN FORMAT=JSON SELECT ROW_NUMBER() OVER (ORDER BY AVG(i)) AS rn FROM t;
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
-- source: t/window_functions_interesting_orders.test:21
EXPLAIN FORMAT=tree SELECT SUM(c) OVER (PARTITION BY a ORDER BY b) FROM t1;
--#
-- source: t/window_functions_interesting_orders.test:25
EXPLAIN FORMAT=tree SELECT SUM(c) OVER (PARTITION BY a ORDER BY b), SUM(c) OVER (ORDER BY a,b) FROM t1;
--#
-- source: t/window_functions_interesting_orders.test:29
EXPLAIN FORMAT=tree SELECT SUM(b) OVER (PARTITION BY a), SUM(c) OVER (ORDER BY a,b) FROM t1;
--#
-- source: t/window_functions_interesting_orders.test:33
EXPLAIN FORMAT=tree SELECT SUM(c) OVER (PARTITION BY a ORDER BY b), SUM(c) OVER (ORDER BY b,a) FROM t1;
--#
-- source: t/window_functions_interesting_orders.test:37
CREATE INDEX idx ON t1 (a, b);
--#
-- source: t/window_functions_interesting_orders.test:40
EXPLAIN FORMAT=tree SELECT SUM(a) OVER (PARTITION BY a) FROM t1;
--#
-- source: t/window_functions_interesting_orders.test:42
EXPLAIN FORMAT=tree SELECT SUM(a) OVER (PARTITION BY a ORDER BY b) FROM t1;
--#
-- source: t/window_functions_interesting_orders.test:43
ALTER TABLE t1 DROP INDEX idx;
--#
-- source: t/window_functions_interesting_orders.test:48
EXPLAIN FORMAT=tree SELECT a, SUM(c) OVER (PARTITION BY a) FROM t1 ORDER BY a;
--#
-- source: t/window_functions_interesting_orders.test:54
EXPLAIN FORMAT=tree SELECT a, SUM(c) OVER (ORDER BY b), AVG(c) OVER (ORDER BY a), SUM(c) OVER (PARTITION BY a) AS x FROM t1 ORDER BY b, x;
--#
-- source: t/window_functions_interesting_orders.test:58
EXPLAIN FORMAT=tree SELECT SQL_BIG_RESULT DISTINCT a, SUM(c) OVER (ORDER BY b) FROM t1;
--#
-- source: t/window_functions_interesting_orders.test:63
EXPLAIN FORMAT=tree SELECT DISTINCT a, b, SUM(b) OVER (PARTITION BY a) FROM t1 ORDER BY a;
--#
-- source: t/window_functions_interesting_orders.test:68
EXPLAIN FORMAT=tree SELECT SQL_BIG_RESULT DISTINCT a, SUM(c) OVER (ORDER BY b) FROM t1 ORDER BY a;
--#
-- source: t/window_functions_interesting_orders.test:72
EXPLAIN FORMAT=tree SELECT SUM(a) OVER (ORDER BY b) FROM t1 WHERE b=3;
--#
-- source: t/window_functions_interesting_orders.test:76
CREATE INDEX idx ON t1 (a);
--#
-- source: t/window_functions_interesting_orders.test:79
EXPLAIN FORMAT=tree SELECT t1.a, SUM(t1.a) OVER (ORDER BY t1.a), SUM(t2.b) OVER (ORDER BY t2.b) FROM t1 JOIN t1 AS t2 ON t1.a = t2.b;
--#
-- source: t/window_functions_interesting_orders.test:88
CREATE TABLE t1 (pk INT PRIMARY KEY, x INT);
--#
-- source: t/window_functions_interesting_orders.test:89
CREATE TABLE t2 (pk INT PRIMARY KEY);
--#
-- source: t/window_functions_interesting_orders.test:98
EXPLAIN FORMAT=TREE
SELECT ROW_NUMBER() OVER (PARTITION BY t1.x)
FROM t1, t2 WHERE t1.x = t2.pk
GROUP BY t1.pk;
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
-- source: t/window_min_max.test:39
EXPLAIN FORMAT=JSON SELECT i, j, MIN(i+j) OVER (ROWS UNBOUNDED PRECEDING) min FROM t ORDER BY NULL DESC;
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
-- source: t/window_min_max.test:144
PREPARE p FROM "SELECT sex, AVG(id), MIN(AVG(id)) OVER w min,
        MAX(AVG(id)) OVER w max, NTILE(2) OVER w FROM t1
    GROUP BY sex HAVING sex=(SELECT c FROM ss LIMIT 1) OR sex='F' OR sex IS NULL
    WINDOW w AS (ORDER BY sex ROWS UNBOUNDED PRECEDING) ORDER BY sex DESC";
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
-- source: t/window_std_var.test:5
SET windowing_use_high_precision= default;
--#
-- source: t/windows.test:8
use lpt1;
--#
-- source: t/windows.test:10
use com1;
--#
-- source: t/windows.test:12
use prn;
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
-- source: t/windows.test:31
CREATE DATABASE `TESTDB`;
--#
-- source: t/windows.test:33
USE `TESTDB`;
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
-- source: t/with_grant.test:10
GRANT SELECT (pub) ON mysqltest1.t1 TO user1@localhost;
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
-- source: t/with_grant.test:46
drop user user1@localhost;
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
-- source: t/with_non_recursive_bugs.test:460
ANALYZE TABLE b,cc,d;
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
-- source: t/with_non_recursive_bugs.test:557
ANALYZE TABLE c,d,a;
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
-- source: t/with_non_recursive_bugs.test:748
ANALYZE TABLE a,d,bb,cc,dd;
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
-- source: t/with_recursive_bugs.test:187
SET SQL_BUFFER_RESULT = 1;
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
-- source: t/with_recursive_bugs.test:197
SET SQL_BUFFER_RESULT = DEFAULT;
--#
-- source: t/with_recursive_bugs.test:204
EXPLAIN ANALYZE WITH RECURSIVE cte (n) AS
(
  SELECT 1
  UNION ALL
  SELECT n + 1 FROM cte WHERE n < 5
)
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
-- source: t/with_recursive_closure.test:5
set cte_max_recursion_depth = 1000000;
--#
-- source: t/with_recursive_closure.test:12
set @node_count=100000;
--#
-- source: t/with_recursive_closure.test:13
set @edge_count=floor(@node_count*2.4);
--#
-- source: t/with_recursive_closure.test:28
create index idx1 on edges (s);
--#
-- source: t/with_recursive_closure.test:29
create index idx2 on edges (e);
--#
-- source: t/with_recursive_closure.test:33
set @start_node=60308;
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
-- source: t/with_recursive_closure.test:60
set @@tmp_table_size=1024,@@max_heap_table_size=16384;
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
-- source: t/with_recursive_innodb_tmp_table.test:65
set @@tmp_table_size=30000,@@max_heap_table_size=30000;
--#
-- source: t/with_recursive_innodb_tmp_table.test:68
set @@tmp_table_size=60000,@@max_heap_table_size=60000;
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
-- source: t/with_recursive_kill.test:21
SET @@SESSION.cte_max_recursion_depth = 1000000000;
--#
-- source: t/with_recursive_kill.test:23
SET DEBUG_SYNC='in_WITH_RECURSIVE SIGNAL with_recursive_has_started';
--#
-- source: t/with_recursive_kill.test:26
with recursive q (num, mark) as (
 select 1, "a"
 union all select 1+num, "b" from q where mark="a"
 union all select 1+num, "a" from q where mark="b"
)
select num from q;
--#
-- source: t/with_recursive_kill.test:37
SET DEBUG_SYNC='now WAIT_FOR with_recursive_has_started';
--#
-- source: t/with_recursive_kill.test:58
with recursive q (b) as (select 1 union all select 1+b from q)
select b from q;
--#
-- source: t/wl14965.test:9
CALL mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Cannot load from mysql.procs_priv");
--#
-- source: t/wl14965.test:12
SHOW KEYS FROM mysql.db;
--#
-- source: t/wl14965.test:13
SHOW KEYS FROM mysql.tables_priv;
--#
-- source: t/wl14965.test:14
SHOW KEYS FROM mysql.columns_priv;
--#
-- source: t/wl14965.test:15
SHOW KEYS FROM mysql.procs_priv;
--#
-- source: t/wl14965.test:18
SELECT * FROM mysql.procs_priv;
--#
-- source: t/wl14965.test:39
CREATE USER wl14965_u2;
--#
-- source: t/wl14965.test:40
GRANT ALL ON test.* to wl14965_u2;
--#
-- source: t/wl14965.test:41
SHOW GRANTS FOR wl14965_u2;
--#
-- source: t/wl14965.test:42
DROP USER wl14965_u2;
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
-- source: t/wl14965.test:55
DROP DATABASE wl14965;
--#
-- source: t/xa_applier_crash_mdl.test:44
SET @@SESSION.pseudo_replica_mode=1;
--#
-- source: t/xa_applier_crash_mdl.test:46
BINLOG '0';
--#
-- source: t/xa_applier_crash_mdl.test:51
CREATE TABLE t1(i TEXT, FULLTEXT INDEX tix (i)) ENGINE=InnoDB;
--#
-- source: t/xa_applier_crash_mdl.test:52
XA START 'xa1','';
--#
-- source: t/xa_applier_crash_mdl.test:54
XA END 'xa1','';
--#
-- source: t/xa_applier_crash_mdl.test:55
XA PREPARE 'xa1','';
--#
-- source: t/xa_applier_crash_mdl.test:69
XA COMMIT 'xa1';
--#
-- source: t/xa_applier_shutdown.test:148
call mtr.add_suppression("Found 1 prepared XA transactions");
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
-- source: t/xa_deadlock_binlog.test:15
XA START 'xa1_t1';
--#
-- source: t/xa_deadlock_binlog.test:16
SELECT * FROM t1 WHERE c1 = 2 FOR UPDATE;
--#
-- source: t/xa_deadlock_binlog.test:17
UPDATE t1 SET c2 = 'c' WHERE c1 = 2;
--#
-- source: t/xa_deadlock_binlog.test:20
XA START 'xa2_t1';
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
-- source: t/xa_deadlock_binlog.test:37
XA END 'xa1_t1';
--#
-- source: t/xa_deadlock_binlog.test:38
XA PREPARE 'xa1_t1';
--#
-- source: t/xa_deadlock_binlog.test:39
XA COMMIT 'xa1_t1';
--#
-- source: t/xa_deadlock_binlog.test:45
XA END 'xa2_t1';
--#
-- source: t/xa_deadlock_binlog.test:47
UPDATE t1 SET c2 = 'f' WHERE c1 = 2;
--#
-- source: t/xa_deadlock_binlog.test:54
XA ROLLBACK 'xa2_t1';
--#
-- source: t/xa_debug.test:25
XA START 'xid1';
--#
-- source: t/xa_debug.test:27
XA END 'xid1';
--#
-- source: t/xa_debug.test:28
XA PREPARE 'xid1';
--#
-- source: t/xa_debug.test:31
set session debug="+d,crash_after_xa_recover";
--#
-- source: t/xa_debug.test:38
XA RECOVER;
--#
-- source: t/xa_debug.test:47
set session debug="-d,crash_after_xa_recover";
--#
-- source: t/xa_debug.test:52
XA COMMIT 'xid1';
--#
-- source: t/xa_debug.test:101
XA START 'xid1', 'br\'_1';
--#
-- source: t/xa_debug.test:103
XA END 'xid1', 'br\'_1';
--#
-- source: t/xa_debug.test:104
XA PREPARE 'xid1', 'br\'_1';
--#
-- source: t/xa_debug.test:127
XA ROLLBACK 'xid1', 'br\'_1';
--#
-- source: t/xa_debug.test:176
SET @@session.debug = '+d,simulate_xa_failure_prepare';
--#
-- source: t/xa_debug.test:179
SET @@session.debug = '-d,simulate_xa_failure_prepare';
--#
-- source: t/xa_debug.test:182
XA ROLLBACK 'xid1';
--#
-- source: t/xa_debug.test:188
XA START 'trx_another_one';
--#
-- source: t/xa_debug.test:196
SET SESSION xa_detach_on_prepare = OFF;
--#
-- source: t/xa_debug.test:201
SET @@session.debug= '+d,simulate_xa_commit_log_failure';
--#
-- source: t/xa_debug.test:206
SET @@session.debug= '-d,simulate_xa_commit_log_failure';
--#
-- source: t/xa_debug.test:222
SET @@session.debug = '+d,simulate_xa_failure_prepare_in_engine';
--#
-- source: t/xa_debug.test:225
SET @@session.debug = '-d,simulate_xa_failure_prepare_in_engine';
--#
-- source: t/xa_debug.test:259
set debug_sync='detached_xa_commit_after_acquire_commit_lock SIGNAL parked WAIT_FOR go';
--#
-- source: t/xa_debug.test:264
set debug_sync='detached_xa_commit_before_acquire_xa_lock SIGNAL go';
--#
-- source: t/xa_debug.test:282
XA START 'trx1';
--#
-- source: t/xa_debug.test:283
INSERT INTO t1 set i=0;
--#
-- source: t/xa_debug.test:284
XA END 'trx1';
--#
-- source: t/xa_debug.test:289
SET DEBUG_SYNC="before_accessing_xid_state SIGNAL proceed_disconnect WAIT_FOR proceed_check_xid_state";
--#
-- source: t/xa_debug.test:294
SET DEBUG_SYNC="now WAIT_FOR proceed_disconnect";
--#
-- source: t/xa_debug.test:300
SET DEBUG_SYNC="now SIGNAL proceed_check_xid_state";
--#
-- source: t/xa_debug.test:315
CREATE TABLE t1(d VARCHAR(128));
--#
-- source: t/xa_debug.test:318
INSERT INTO t1 VALUES ('I: The first string'), ('I: The second string');
--#
-- source: t/xa_debug.test:325
XA PREPARE 'xidX';
--#
-- source: t/xa_debug.test:329
XA START 'xid2';
--#
-- source: t/xa_debug.test:330
INSERT INTO t1 VALUES ('II: The first string'), ('II: The second string');
--#
-- source: t/xa_debug.test:331
XA END 'xid2';
--#
-- source: t/xa_debug.test:333
SET DEBUG = "+d,xaprep_mdl_fail";
--#
-- source: t/xa_debug.test:335
XA PREPARE 'xid2';
--#
-- source: t/xa_debug.test:336
SET DEBUG = "-d,xaprep_mdl_fail";
--#
-- source: t/xa_debug.test:339
XA START 'xid3';
--#
-- source: t/xa_debug.test:340
INSERT INTO t1 VALUES ('III: The first string'), ('III: The second string');
--#
-- source: t/xa_debug.test:341
XA END 'xid3';
--#
-- source: t/xa_debug.test:343
SET DEBUG = "+d,xaprep_ha_xa_prepare_fail";
--#
-- source: t/xa_debug.test:345
XA PREPARE 'xid3';
--#
-- source: t/xa_debug.test:346
SET DEBUG = "-d,xaprep_ha_xa_prepare_fail";
--#
-- source: t/xa_debug.test:349
XA START 'xid4';
--#
-- source: t/xa_debug.test:350
INSERT INTO t1 VALUES ('IV: The first string'), ('IV: The second string');
--#
-- source: t/xa_debug.test:351
XA END 'xid4';
--#
-- source: t/xa_debug.test:353
SET DEBUG = "+d,xaprep_create_mdl_backup_fail";
--#
-- source: t/xa_debug.test:355
XA PREPARE 'xid4';
--#
-- source: t/xa_debug.test:357
SET DEBUG = "-d,xaprep_create_mdl_backup_fail";
--#
-- source: t/xa_debug.test:360
XA START 'xid5';
--#
-- source: t/xa_debug.test:361
INSERT INTO t1 VALUES ('V: The first string'), ('V: The second string');
--#
-- source: t/xa_debug.test:362
XA END 'xid5';
--#
-- source: t/xa_debug.test:364
SET DEBUG = "+d,xaprep_trans_detach_fail";
--#
-- source: t/xa_debug.test:366
XA PREPARE 'xid5';
--#
-- source: t/xa_debug.test:367
SET DEBUG = "-d,xaprep_trans_detach_fail";
--#
-- source: t/xa_default.test:21
XA START 'test1';
--#
-- source: t/xa_default.test:23
XA END 'test1';
--#
-- source: t/xa_default.test:24
XA PREPARE 'test1';
--#
-- source: t/xa_default.test:25
XA ROLLBACK 'test1';
--#
-- source: t/xa_default.test:31
XA START 'test-bad';
--#
-- source: t/xa_default.test:41
XA START 'testa','testb';
--#
-- source: t/xa_default.test:47
XA END 'testa','testb';
--#
-- source: t/xa_default.test:60
XA START 'testa','testb', 123;
--#
-- source: t/xa_default.test:63
XA START 0x7465737462, 0x2030405060, 0xb;
--#
-- source: t/xa_default.test:64
INSERT INTO t1 VALUES (40);
--#
-- source: t/xa_default.test:65
XA END 'testb',' 0@P`',11;
--#
-- source: t/xa_default.test:66
XA PREPARE 'testb',0x2030405060,11;
--#
-- source: t/xa_default.test:71
COMMIT WORK;
--#
-- source: t/xa_default.test:78
XA PREPARE 'testa','testb';
--#
-- source: t/xa_default.test:84
XA COMMIT 'testb',0x2030405060,11;
--#
-- source: t/xa_default.test:86
XA ROLLBACK 'testa','testb';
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
-- source: t/xa_default.test:114
XA START 'a','b';
--#
-- source: t/xa_default.test:115
UPDATE t1 SET c = 'aa' WHERE a = 1;
--#
-- source: t/xa_default.test:117
XA START 'a','c';
--#
-- source: t/xa_default.test:118
UPDATE t1 SET c = 'bb' WHERE a = 2;
--#
-- source: t/xa_default.test:128
XA END 'a','c';
--#
-- source: t/xa_default.test:129
XA ROLLBACK 'a','c';
--#
-- source: t/xa_default.test:146
XA START 'x';
--#
-- source: t/xa_default.test:147
SET SESSION autocommit=0;
--#
-- source: t/xa_default.test:151
SELECT @@autocommit;
--#
-- source: t/xa_default.test:153
XA END 'x';
--#
-- source: t/xa_default.test:154
XA COMMIT 'x' ONE PHASE;
--#
-- source: t/xa_default.test:162
XA START 'a';
--#
-- source: t/xa_default.test:163
XA END 'a';
--#
-- source: t/xa_default.test:164
XA ROLLBACK 'a';
--#
-- source: t/xa_default.test:175
XA PREPARE 'a';
--#
-- source: t/xa_default.test:176
XA COMMIT 'a';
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
-- source: t/xa_default.test:272
XA PREPARE 'x';
--#
-- source: t/xa_default.test:276
XA ROLLBACK 'x';
--#
-- source: t/xa_default.test:283
CREATE TABLE t1(a INT, b INT, PRIMARY KEY(a));
--#
-- source: t/xa_default.test:288
UPDATE t1 SET b= 3 WHERE a=1;
--#
-- source: t/xa_default.test:291
XA START 'b';
--#
-- source: t/xa_default.test:292
UPDATE t1 SET b=4 WHERE a=2;
--#
-- source: t/xa_default.test:299
UPDATE t1 SET b=6 WHERE a=2;
--#
-- source: t/xa_default.test:307
XA END 'b';
--#
-- source: t/xa_default.test:308
XA ROLLBACK 'b';
--#
-- source: t/xa_default.test:322
SAVEPOINT savep;
--#
-- source: t/xa_default.test:332
SET @a=(SELECT * FROM t1);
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
-- source: t/xa_default.test:435
XA START 0xABCDEF1234567890, 0x01, 0x02 ;
--#
-- source: t/xa_default.test:436
XA END 0xABCDEF1234567890, 0x01, 0x02 ;
--#
-- source: t/xa_default.test:437
XA PREPARE 0xABCDEF1234567890, 0x01, 0x02 ;
--#
-- source: t/xa_default.test:439
XA RECOVER convert xid;
--#
-- source: t/xa_default.test:440
XA ROLLBACK 0xABCDEF1234567890, 0x01, 0x02 ;
--#
-- source: t/xa_default.test:444
XA START 0x4142434445, 0x46, 0x02 ;
--#
-- source: t/xa_default.test:445
XA END 0x4142434445, 0x46, 0x02 ;
--#
-- source: t/xa_default.test:446
XA PREPARE 0x4142434445, 0x46, 0x02 ;
--#
-- source: t/xa_default.test:449
XA ROLLBACK 0x4142434445, 0x46, 0x02 ;
--#
-- source: t/xa_default.test:499
XA START 'xid1' RESUME;
--#
-- source: t/xa_default.test:529
XA START 'xid2' RESUME;
--#
-- source: t/xa_default.test:542
XA END 'xid1' SUSPEND;
--#
-- source: t/xa_default.test:604
XA ROLLBACK 'xid2';
--#
-- source: t/xa_default.test:612
SET SESSION autocommit = OFF;
--#
-- source: t/xa_default.test:619
XA ROLLBACK 'xid3';
--#
-- source: t/xa_default.test:629
XA COMMIT 'xid4';
--#
-- source: t/xa_default.test:635
SET SESSION autocommit = DEFAULT;
--#
-- source: t/xa_default.test:656
CREATE TABLE asd (a INT);
--#
-- source: t/xa_default.test:658
INSERT INTO asd VALUES (1);
--#
-- source: t/xa_default.test:687
XA COMMIT 'test1';
--#
-- source: t/xa_default.test:697
DROP TABLE asd;
--#
-- source: t/xa_default.test:768
XA COMMIT 'xid2';
--#
-- source: t/xa_default.test:845
SET autocommit = DEFAULT;
--#
-- source: t/xa_default.test:856
XA START X'1A2B3C4D5E6F',X'F6E5D4C3B2A1',12345;
--#
-- source: t/xa_default.test:858
XA END X'1A2B3C4D5E6F',X'F6E5D4C3B2A1',12345;
--#
-- source: t/xa_default.test:859
XA PREPARE X'1A2B3C4D5E6F',X'F6E5D4C3B2A1',12345;
--#
-- source: t/xa_default.test:864
XA ROLLBACK X'1A2B3C4D5E6F',X'F6E5D4C3B2A1',2;
--#
-- source: t/xa_default.test:865
XA RECOVER CONVERT XID;
--#
-- source: t/xa_default.test:866
XA ROLLBACK X'1A2B3C4D5E6F',X'F6E5D4C3B2A1',12345;
--#
-- source: t/xa_default.test:873
CREATE TEMPORARY TABLE temp1(i INT);
--#
-- source: t/xa_default.test:874
XA START 'xa1';
--#
-- source: t/xa_default.test:876
INSERT INTO temp1 VALUES (1),(2),(3);
--#
-- source: t/xa_default.test:877
XA END 'xa1';
--#
-- source: t/xa_default.test:878
XA ROLLBACK 'xa1';
--#
-- source: t/xa_default.test:880
XA START 'xa2';
--#
-- source: t/xa_default.test:882
CREATE TEMPORARY TABLE temp2(i INT);
--#
-- source: t/xa_default.test:883
XA END 'xa2';
--#
-- source: t/xa_default.test:884
XA ROLLBACK 'xa2';
--#
-- source: t/xa_default.test:886
XA START 'xa3';
--#
-- source: t/xa_default.test:888
SELECT * FROM temp1;
--#
-- source: t/xa_default.test:889
XA END 'xa3';
--#
-- source: t/xa_default.test:890
XA ROLLBACK 'xa3';
--#
-- source: t/xa_default.test:894
XA START 'xa3_';
--#
-- source: t/xa_default.test:897
XA END 'xa3_';
--#
-- source: t/xa_default.test:898
XA ROLLBACK 'xa3_';
--#
-- source: t/xa_default.test:903
XA START 'xa4';
--#
-- source: t/xa_default.test:905
SET SESSION xa_detach_on_prepare=OFF;
--#
-- source: t/xa_default.test:906
XA END 'xa4';
--#
-- source: t/xa_default.test:907
XA ROLLBACK 'xa4';
--#
-- source: t/xa_default.test:910
CREATE TABLE t1(c1 VARCHAR(128));
--#
-- source: t/xa_default.test:917
INSERT INTO t1 VALUES ('Inserted by xa1');
--#
-- source: t/xa_default.test:919
XA PREPARE 'xa1';
--#
-- source: t/xa_default.test:930
INSERT INTO t1 VALUES ('Inserted by xa2');
--#
-- source: t/xa_default.test:932
XA PREPARE 'xa2';
--#
-- source: t/xa_default.test:933
XA COMMIT 'xa2';
--#
-- source: t/xa_default.test:941
XA START 'xa5';
--#
-- source: t/xa_default.test:942
INSERT INTO t1 VALUES ('Inserted by xa5');
--#
-- source: t/xa_default.test:943
XA END 'xa5';
--#
-- source: t/xa_default.test:944
XA PREPARE 'xa5';
--#
-- source: t/xa_default.test:946
XA COMMIT 'xa5';
--#
-- source: t/xa_default.test:955
XA START 'xa6';
--#
-- source: t/xa_default.test:956
INSERT INTO t1 VALUES ('Inserted by xa6');
--#
-- source: t/xa_default.test:957
XA END 'xa6';
--#
-- source: t/xa_default.test:958
XA PREPARE 'xa6';
--#
-- source: t/xa_default.test:959
INSERT INTO t1 VALUES ('Inserted after prepare');
--#
-- source: t/xa_default.test:961
XA COMMIT 'xa6';
--#
-- source: t/xa_default.test:970
XA START 'xa7';
--#
-- source: t/xa_default.test:971
INSERT INTO t1 VALUES ('Inserted by xa7');
--#
-- source: t/xa_default.test:972
XA END 'xa7';
--#
-- source: t/xa_default.test:973
XA PREPARE 'xa7';
--#
-- source: t/xa_default.test:976
ALTER TABLE t2 ADD COLUMN j INT;
--#
-- source: t/xa_default.test:977
INSERT INTO t2 VALUES (4,4),(5,5);
--#
-- source: t/xa_default.test:978
XA COMMIT 'xa7';
--#
-- source: t/xa_default.test:989
XA START 'xa8';
--#
-- source: t/xa_default.test:990
INSERT INTO t1 VALUES ('Inserted by xa8');
--#
-- source: t/xa_default.test:991
XA END 'xa8';
--#
-- source: t/xa_default.test:992
XA PREPARE 'xa8';
--#
-- source: t/xa_default.test:995
INSERT INTO t1 VALUES ('Inserted by normal transaction');
--#
-- source: t/xa_default.test:997
XA COMMIT 'xa8';
--#
-- source: t/xa_default.test:1006
SET SESSION autocommit=OFF;
--#
-- source: t/xa_default.test:1008
XA START 'xa10';
--#
-- source: t/xa_default.test:1009
INSERT INTO t1 VALUES ('Inserted by xa10');
--#
-- source: t/xa_default.test:1010
XA END 'xa10';
--#
-- source: t/xa_default.test:1011
XA PREPARE 'xa10';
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
-- source: t/xa_default.test:1017
XA COMMIT 'xa10';
--#
-- source: t/xa_default.test:1026
XA START 'xa11';
--#
-- source: t/xa_default.test:1027
INSERT INTO t1 VALUES ('Inserted by xa11');
--#
-- source: t/xa_default.test:1028
XA END 'xa11';
--#
-- source: t/xa_default.test:1029
XA PREPARE 'xa11';
--#
-- source: t/xa_default.test:1032
HANDLER t1 close;
--#
-- source: t/xa_default.test:1033
XA COMMIT 'xa11';
--#
-- source: t/xa_default.test:1045
INSERT INTO t1 VALUES ('Inserted by xa3');
--#
-- source: t/xa_default.test:1047
XA PREPARE 'xa3';
--#
-- source: t/xa_default.test:1048
SELECT object_type, object_name, lock_type, lock_duration, lock_status
FROM performance_schema.metadata_locks WHERE object_schema = 'test';
--#
-- source: t/xa_default.test:1069
INSERT INTO t1 VALUES ('Inserted by xa4');
--#
-- source: t/xa_default.test:1071
XA PREPARE 'xa4';
--#
-- source: t/xa_default.test:1076
XA COMMIT 'xa4';
--#
-- source: t/xa_default.test:1095
INSERT INTO t1 VALUES ('Row 1'), ('Row 2');
--#
-- source: t/xa_default.test:1103
XA START 'xa3x';
--#
-- source: t/xa_default.test:1104
SELECT d FROM t1;
--#
-- source: t/xa_default.test:1105
XA END 'xa3x';
--#
-- source: t/xa_default.test:1106
XA PREPARE 'xa3x';
--#
-- source: t/xa_default.test:1116
XA COMMIT 'xa3x';
--#
-- source: t/xa_default.test:1120
CREATE USER xau;
--#
-- source: t/xa_default.test:1123
SET xa_detach_on_prepare = OFF;
--#
-- source: t/xa_default.test:1128
GRANT GROUP_REPLICATION_ADMIN ON *.* TO xau;
--#
-- source: t/xa_default.test:1137
GRANT SESSION_VARIABLES_ADMIN ON *.* TO xau;
--#
-- source: t/xa_default.test:1144
DROP USER xau;
--#
-- source: t/xa_default.test:1150
CREATE TABLE t7(i INT);
--#
-- source: t/xa_default.test:1153
INSERT INTO t7 VALUES (1),(2),(3);
--#
-- source: t/xa_default.test:1167
XA ROLLBACK 'xa7';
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
-- source: t/xa_default.test:1192
XA ROLLBACK 'xa8';
--#
-- source: t/xa_detach_on_prepare_off.test:10
SET SESSION xa_detach_on_prepare = false;
--#
-- source: t/xa_detach_on_prepare_off.test:16
xa start 'test1';
--#
-- source: t/xa_detach_on_prepare_off.test:17
insert t1 values (10);
--#
-- source: t/xa_detach_on_prepare_off.test:18
xa end 'test1';
--#
-- source: t/xa_detach_on_prepare_off.test:19
xa prepare 'test1';
--#
-- source: t/xa_detach_on_prepare_off.test:20
xa rollback 'test1';
--#
-- source: t/xa_detach_on_prepare_off.test:23
xa start 'test2';
--#
-- source: t/xa_detach_on_prepare_off.test:25
xa start 'test-bad';
--#
-- source: t/xa_detach_on_prepare_off.test:26
insert t1 values (20);
--#
-- source: t/xa_detach_on_prepare_off.test:28
xa prepare 'test2';
--#
-- source: t/xa_detach_on_prepare_off.test:29
xa end 'test2';
--#
-- source: t/xa_detach_on_prepare_off.test:31
xa commit 'test2';
--#
-- source: t/xa_detach_on_prepare_off.test:34
xa start 'testa','testb';
--#
-- source: t/xa_detach_on_prepare_off.test:35
insert t1 values (30);
--#
-- source: t/xa_detach_on_prepare_off.test:40
xa end 'testa','testb';
--#
-- source: t/xa_detach_on_prepare_off.test:53
xa start 'testa','testb', 123;
--#
-- source: t/xa_detach_on_prepare_off.test:56
xa start 0x7465737462, 0x2030405060, 0xb;
--#
-- source: t/xa_detach_on_prepare_off.test:57
insert t1 values (40);
--#
-- source: t/xa_detach_on_prepare_off.test:58
xa end 'testb',' 0@P`',11;
--#
-- source: t/xa_detach_on_prepare_off.test:59
xa prepare 'testb',0x2030405060,11;
--#
-- source: t/xa_detach_on_prepare_off.test:62
start transaction;
--#
-- source: t/xa_detach_on_prepare_off.test:65
xa recover;
--#
-- source: t/xa_detach_on_prepare_off.test:71
xa prepare 'testa','testb';
--#
-- source: t/xa_detach_on_prepare_off.test:79
xa commit 'testb',0x2030405060,11;
--#
-- source: t/xa_detach_on_prepare_off.test:82
xa rollback 'testb',0x2030405060,11;
--#
-- source: t/xa_detach_on_prepare_off.test:83
xa rollback 'testa','testb';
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
-- source: t/xa_detach_on_prepare_off.test:122
xa start 'a','b';
--#
-- source: t/xa_detach_on_prepare_off.test:123
update t1 set c = 'aa' where a = 1;
--#
-- source: t/xa_detach_on_prepare_off.test:125
xa start 'a','c';
--#
-- source: t/xa_detach_on_prepare_off.test:126
update t1 set c = 'bb' where a = 2;
--#
-- source: t/xa_detach_on_prepare_off.test:136
xa end 'a','c';
--#
-- source: t/xa_detach_on_prepare_off.test:137
xa rollback 'a','c';
--#
-- source: t/xa_detach_on_prepare_off.test:172
xa start 'a';
--#
-- source: t/xa_detach_on_prepare_off.test:173
xa end 'a';
--#
-- source: t/xa_detach_on_prepare_off.test:174
xa rollback 'a';
--#
-- source: t/xa_detach_on_prepare_off.test:185
xa prepare 'a';
--#
-- source: t/xa_detach_on_prepare_off.test:186
xa commit 'a';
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
-- source: t/xa_detach_on_prepare_off.test:461
xa start 0xABCDEF1234567890, 0x01, 0x02 ;
--#
-- source: t/xa_detach_on_prepare_off.test:462
xa end 0xABCDEF1234567890, 0x01, 0x02 ;
--#
-- source: t/xa_detach_on_prepare_off.test:463
xa prepare 0xABCDEF1234567890, 0x01, 0x02 ;
--#
-- source: t/xa_detach_on_prepare_off.test:465
xa recover convert xid;
--#
-- source: t/xa_detach_on_prepare_off.test:466
xa rollback 0xABCDEF1234567890, 0x01, 0x02 ;
--#
-- source: t/xa_detach_on_prepare_off.test:470
xa start 0x4142434445, 0x46, 0x02 ;
--#
-- source: t/xa_detach_on_prepare_off.test:471
xa end 0x4142434445, 0x46, 0x02 ;
--#
-- source: t/xa_detach_on_prepare_off.test:472
xa prepare 0x4142434445, 0x46, 0x02 ;
--#
-- source: t/xa_detach_on_prepare_off.test:475
xa rollback 0x4142434445, 0x46, 0x02 ;
--#
-- source: t/xa_detach_on_prepare_off.test:650
set session lock_wait_timeout=1;
--#
-- source: t/xa_detach_on_prepare_off.test:651
create table asd (a int);
--#
-- source: t/xa_detach_on_prepare_off.test:653
insert into asd values(1);
--#
-- source: t/xa_detach_on_prepare_off.test:681
xa commit 'test1';
--#
-- source: t/xa_detach_on_prepare_off.test:691
drop table asd;
--#
-- source: t/xa_mdl_backup.test:8
UPDATE performance_schema.setup_instruments SET ENABLED=1 WHERE name='wait/lock/metadata/sql/mdl';
--#
-- source: t/xa_mdl_backup.test:19
XA START 'test';
--#
-- source: t/xa_mdl_backup.test:21
XA END 'test';
--#
-- source: t/xa_mdl_backup.test:22
XA PREPARE 'test';
--#
-- source: t/xa_mdl_backup.test:32
SELECT object_type, object_schema, object_name, lock_type, lock_duration, lock_status FROM performance_schema.metadata_locks WHERE object_schema = 'test';
--#
-- source: t/xa_mdl_backup.test:39
XA COMMIT 'test';
--#
-- source: t/xa_mdl_backup.test:77
XA ROLLBACK 'test';
--#
-- source: t/xa_mdl_backup.test:238
XA START 'test3';
--#
-- source: t/xa_mdl_backup.test:239
INSERT  INTO t3 VALUES (30);
--#
-- source: t/xa_mdl_backup.test:240
XA END 'test3';
--#
-- source: t/xa_mdl_backup.test:241
XA PREPARE 'test3';
--#
-- source: t/xa_mdl_backup.test:270
XA COMMIT 'test3';
--#
-- source: t/xa_prepare_recover_before_gtid_externalization.test:28
SET @@SESSION.xa_detach_on_prepare = ON;
--#
-- source: t/xa_prepare_recover_before_gtid_externalization.test:31
XA START 'xa_prepare_nobinlog';
--#
-- source: t/xa_prepare_recover_before_gtid_externalization.test:33
XA END 'xa_prepare_nobinlog';
--#
-- source: t/xa_prepare_recover_before_gtid_externalization.test:58
SET GTID_NEXT = AUTOMATIC;
--#
-- source: t/xa_prepare_recover_before_gtid_externalization.test:61
XA ROLLBACK 'xa_prepare_nobinlog';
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
-- source: t/xml.test:3
SET @xml='<a aa1="aa1" aa2="aa2">a1<b ba1="ba1">b1<c>c1</c>b2</b>a2</a>';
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
-- source: t/xml.test:37
SET @xml='<a>a11<b ba="ba11" ba="ba12">b11</b><b ba="ba21" ba="ba22">b21<c>c1</c>b22</b>a12</a>';
--#
-- source: t/xml.test:39
SELECT extractValue(@xml,'//@ba');
--#
-- source: t/xml.test:41
SET @xml='<a><b>b</b><c>c</c></a>';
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
-- source: t/xml.test:47
SET @xml='<a><b>b1</b><c>c1</c><b>b2</b><c>c2</c></a>';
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
-- source: t/xml.test:53
SET @xml='<a><b x="xb1" x="xb2"/><c x="xc1" x="xc2"/></a>';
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
-- source: t/xml.test:58
SET @xml='<a><b>b1</b><b>b2</b><c><b>c1b1</b><b>c1b2</b></c><c><b>c2b1</c></b></a>';
--#
-- source: t/xml.test:59
SELECT extractValue(@xml,'//b[1]');
--#
-- source: t/xml.test:60
SELECT extractValue(@xml,'/descendant::b[1]');
--#
-- source: t/xml.test:62
SET @xml='<a><b>b1</b><b>b2</b></a>';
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
-- source: t/xml.test:88
SET @xml='<a><b>b11<c>c11</c></b><b>b21<c>c21</c></b></a>';
--#
-- source: t/xml.test:89
SELECT extractValue(@xml,'/a/b[c="c11"]');
--#
-- source: t/xml.test:90
SELECT extractValue(@xml,'/a/b[c="c21"]');
--#
-- source: t/xml.test:92
SET @xml='<a><b c="c11">b11</b><b c="c21">b21</b></a>';
--#
-- source: t/xml.test:93
SELECT extractValue(@xml,'/a/b[@c="c11"]');
--#
-- source: t/xml.test:94
SELECT extractValue(@xml,'/a/b[@c="c21"]');
--#
-- source: t/xml.test:96
SET @xml='<a>a1<b c="c11">b11<d>d11</d></b><b c="c21">b21<d>d21</d></b></a>';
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
-- source: t/xml.test:121
SET @xml='<a>ab<b c="c" c="e">b1</b><b c="d">b2</b><b c="f" c="e">b3</b></a>';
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
-- source: t/xml.test:130
SET @xml='<a><b c="c" d="d">b1</b><b d="d" e="e">b2</b></a>';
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
-- source: t/xml.test:152
SET @xml='<a><b c="c">b1</b><b>b2</b></a>';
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
-- source: t/xml.test:189
SET @xml='<a b="11" b="12" b="21" b="22">ab</a>';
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
-- source: t/xml.test:211
SET @xml='<a b="b11" b="b12" b="b21" b="22"/>';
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
-- source: t/xml.test:217
SET @xml='<a>a1<b>b1<c>c1</c>b2</b>a2</a>';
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
-- source: t/xml.test:222
SET @xml='<a><b>bb</b></a>';
--#
-- source: t/xml.test:223
select UpdateXML(@xml, '/a/b', '<b>ccc</b>');
--#
-- source: t/xml.test:225
SET @xml='<a aa1="aa1" aa2="aa2"><b bb1="bb1" bb2="bb2">bb</b></a>';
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
-- source: t/xml.test:246
SET @xml= '<order><clerk>lesser wombat</clerk></order>';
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
-- source: suite/audit_null/t/audit_plugin_2.test:6
call mtr.add_suppression("Event 'EVENT_TRACKING_COMMAND_END' cannot be aborted.");
--#
-- source: suite/audit_null/t/audit_plugin_2.test:7
call mtr.add_suppression("Event 'EVENT_TRACKING_CONNECTION_DISCONNECT' cannot be aborted.");
--#
-- source: suite/audit_null/t/audit_plugin_2.test:8
call mtr.add_suppression("Event 'EVENT_TRACKING_GENERAL_RESULT' cannot be aborted.");
--#
-- source: suite/audit_null/t/audit_plugin_2.test:9
call mtr.add_suppression("Event 'EVENT_TRACKING_GENERAL_STATUS' cannot be aborted.");
--#
-- source: suite/audit_null/t/audit_plugin_2.test:10
call mtr.add_suppression("Command 'Ping' cannot be aborted.");
--#
-- source: suite/audit_null/t/audit_plugin_2.test:11
call mtr.add_suppression("Plugin mysqlx reported.*Unable to use user mysql.session");
--#
-- source: suite/audit_null/t/audit_plugin_2.test:12
call mtr.add_suppression("Plugin mysqlx reported: 'Internal error");
--#
-- source: suite/audit_null/t/audit_plugin_bugs.test:4
call mtr.add_suppression("Event 'MYSQL_AUDIT_GENERAL_ERROR' cannot be aborted.");
--#
-- source: suite/audit_null/t/authentication_abort.test:6
call mtr.add_suppression("Event 'EVENT_TRACKING_AUTHENTICATION_CREDENTIAL_CHANGE' cannot be aborted.");
--#
-- source: suite/audit_null/t/authentication_abort.test:7
call mtr.add_suppression("Event 'EVENT_TRACKING_AUTHENTICATION_AUTHID_RENAME' cannot be aborted.");
--#
-- source: suite/audit_null/t/authentication_abort.test:8
call mtr.add_suppression("Event 'EVENT_TRACKING_AUTHENTICATION_AUTHID_DROP' cannot be aborted.");
--#
-- source: suite/audit_null/t/authentication_abort.test:9
call mtr.add_suppression("Event 'EVENT_TRACKING_AUTHENTICATION_FLUSH' cannot be aborted.");
--#
-- source: suite/audit_null/t/authentication_abort.test:10
call mtr.add_suppression("Abort MYSQL_AUDIT_AUTHENTICATION_CREDENTIAL_CHANGE with my_message.");
--#
-- source: suite/audit_null/t/authentication_abort.test:11
call mtr.add_suppression("Abort MYSQL_AUDIT_AUTHENTICATION_AUTHID_RENAME with my_message.");
--#
-- source: suite/audit_null/t/authentication_abort.test:12
call mtr.add_suppression("Abort MYSQL_AUDIT_AUTHENTICATION_AUTHID_DROP with my_message.");
--#
-- source: suite/audit_null/t/authentication_abort.test:13
call mtr.add_suppression("Abort MYSQL_AUDIT_AUTHENTICATION_FLUSH with my_message.");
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
-- source: suite/audit_null/t/authentication_abort.test:41
CREATE USER testuser@localhost IDENTIFIED BY 'testpwd';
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
-- source: suite/audit_null/t/authentication_abort.test:58
ALTER USER testuser@localhost IDENTIFIED BY 'NewPass';
--#
-- source: suite/audit_null/t/authentication_abort.test:69
'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                          'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                          'MYSQL_AUDIT_GENERAL_LOG;;;'
                                          'MYSQL_AUDIT_QUERY_START;sql_command_id="86";;'
                                          'MYSQL_AUDIT_AUTHENTICATION_AUTHID_RENAME;;ABORT_RET';
--#
-- source: suite/audit_null/t/authentication_abort.test:74
RENAME USER testuser@localhost TO newuser@localhost;
--#
-- source: suite/audit_null/t/authentication_abort.test:85
'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                          'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                          'MYSQL_AUDIT_GENERAL_LOG;;;'
                                          'MYSQL_AUDIT_QUERY_START;sql_command_id="85";;'
                                          'MYSQL_AUDIT_AUTHENTICATION_AUTHID_DROP;;ABORT_RET';
--#
-- source: suite/audit_null/t/authentication_abort.test:90
DROP USER newuser@localhost;
--#
-- source: suite/audit_null/t/authentication_abort.test:98
SET @@null_audit_event_order_check = 'MYSQL_AUDIT_COMMAND_START;command_id="3";;'
                                     'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                     'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                     'MYSQL_AUDIT_GENERAL_LOG;;;'
                                     'MYSQL_AUDIT_QUERY_START;sql_command_id="49";;'
                                     'MYSQL_AUDIT_AUTHENTICATION_FLUSH;;ABORT_RET';
--#
-- source: suite/audit_null/t/authentication_abort.test:116
SET @@null_audit_abort_message = "Abort MYSQL_AUDIT_AUTHENTICATION_CREDENTIAL_CHANGE with my_message.";
--#
-- source: suite/audit_null/t/authentication_abort.test:136
SET @@null_audit_abort_message = "Abort MYSQL_AUDIT_AUTHENTICATION_AUTHID_RENAME with my_message.";
--#
-- source: suite/audit_null/t/authentication_abort.test:155
SET @@null_audit_abort_message = "Abort MYSQL_AUDIT_AUTHENTICATION_AUTHID_DROP with my_message.";
--#
-- source: suite/audit_null/t/authentication_abort.test:172
SET @@null_audit_abort_message = "Abort MYSQL_AUDIT_AUTHENTICATION_FLUSH with my_message.";
--#
-- source: suite/audit_null/t/authentication_abort_ps.test:17
PREPARE stmt FROM 'ALTER USER testuser@localhost IDENTIFIED BY \'NewPass\'';
--#
-- source: suite/audit_null/t/authentication_abort_ps.test:19
SET @@null_audit_event_order_check =  'MYSQL_AUDIT_COMMAND_START;command_id="3";;'
                                      'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                      'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                      'MYSQL_AUDIT_GENERAL_LOG;;;'
                                      'MYSQL_AUDIT_QUERY_START;sql_command_id="100";;'
                                      'MYSQL_AUDIT_GENERAL_LOG;;;'
                                      'MYSQL_AUDIT_QUERY_START;sql_command_id="134";;'
                                      'MYSQL_AUDIT_AUTHENTICATION_CREDENTIAL_CHANGE;;ABORT_RET';
--#
-- source: suite/audit_null/t/authentication_abort_ps.test:37
PREPARE stmt FROM 'RENAME USER testuser@localhost TO newuser@localhost';
--#
-- source: suite/audit_null/t/authentication_abort_ps.test:39
SET @@null_audit_event_order_check =  'MYSQL_AUDIT_COMMAND_START;command_id="3";;'
                                      'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                      'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                      'MYSQL_AUDIT_GENERAL_LOG;;;'
                                      'MYSQL_AUDIT_QUERY_START;sql_command_id="100";;'
                                      'MYSQL_AUDIT_GENERAL_LOG;;;'
                                      'MYSQL_AUDIT_QUERY_START;sql_command_id="86";;'
                                      'MYSQL_AUDIT_AUTHENTICATION_AUTHID_RENAME;;ABORT_RET';
--#
-- source: suite/audit_null/t/authentication_abort_ps.test:56
PREPARE stmt FROM 'DROP USER newuser@localhost';
--#
-- source: suite/audit_null/t/authentication_abort_ps.test:58
SET @@null_audit_event_order_check =  'MYSQL_AUDIT_COMMAND_START;command_id="3";;'
                                      'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                      'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                      'MYSQL_AUDIT_GENERAL_LOG;;;'
                                      'MYSQL_AUDIT_QUERY_START;sql_command_id="100";;'
                                      'MYSQL_AUDIT_GENERAL_LOG;;;'
                                      'MYSQL_AUDIT_QUERY_START;sql_command_id="85";;'
                                      'MYSQL_AUDIT_AUTHENTICATION_AUTHID_DROP;;ABORT_RET';
--#
-- source: suite/audit_null/t/authentication_abort_ps.test:77
PREPARE stmt FROM 'FLUSH PRIVILEGES';
--#
-- source: suite/audit_null/t/authentication_abort_ps.test:79
SET @@null_audit_event_order_check =  'MYSQL_AUDIT_COMMAND_START;command_id="3";;'
                                      'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                      'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                      'MYSQL_AUDIT_GENERAL_LOG;;;'
                                      'MYSQL_AUDIT_QUERY_START;sql_command_id="100";;'
                                      'MYSQL_AUDIT_GENERAL_LOG;;;'
                                      'MYSQL_AUDIT_QUERY_START;sql_command_id="49";;'
                                      'MYSQL_AUDIT_AUTHENTICATION_FLUSH;;ABORT_RET';
--#
-- source: suite/audit_null/t/general_error_abort.test:4
call mtr.add_suppression("Event 'EVENT_TRACKING_GENERAL_ERROR' cannot be aborted.");
--#
-- source: suite/audit_null/t/general_error_abort.test:9
SET @@null_audit_event_order_check = 'MYSQL_AUDIT_COMMAND_START;command_id="3";;'
                                     'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                     'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                     'MYSQL_AUDIT_GENERAL_LOG;;;'
                                     'MYSQL_AUDIT_QUERY_START;sql_command_id="0";;'
                                     'MYSQL_AUDIT_GENERAL_ERROR;;ABORT_RET';
--#
-- source: suite/audit_null/t/general_error_abort.test:16
SELECT * FROM mysql.non_existing_table;
--#
-- source: suite/audit_null/t/general_error_abort.test:23
SET @@null_audit_abort_message = "Abort with my_message.";
--#
-- source: suite/audit_null/t/general_error_abort_ps.test:13
SET @@null_audit_event_order_check = 'MYSQL_AUDIT_COMMAND_START;command_id="3";;'
                                     'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                     'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                     'MYSQL_AUDIT_GENERAL_LOG;;;'
                                     'MYSQL_AUDIT_QUERY_START;sql_command_id="99";;'
                                     'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                     'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                     'MYSQL_AUDIT_GENERAL_ERROR;;ABORT_RET';
--#
-- source: suite/audit_null/t/general_error_abort_ps.test:22
PREPARE stmt FROM 'SELECT * FROM mysql.non_existing_table';
--#
-- source: suite/audit_null/t/general_error_abort_ps.test:29
CREATE TABLE test.test_table(a INT);
--#
-- source: suite/audit_null/t/general_error_abort_ps.test:30
PREPARE stmt FROM 'SELECT * FROM test.test_table';
--#
-- source: suite/audit_null/t/general_error_abort_ps.test:31
DROP TABLE test.test_table;
--#
-- source: suite/audit_null/t/general_error_abort_ps.test:33
SET @@null_audit_event_order_check = 'MYSQL_AUDIT_COMMAND_START;command_id="3";;'
                                     'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                     'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                     'MYSQL_AUDIT_GENERAL_LOG;;;'
                                     'MYSQL_AUDIT_QUERY_START;sql_command_id="100";;'
                                     'MYSQL_AUDIT_GENERAL_LOG;;;'
                                     'MYSQL_AUDIT_QUERY_START;sql_command_id="0";;'
                                     'MYSQL_AUDIT_GENERAL_ERROR;;ABORT_RET';
--#
-- source: suite/audit_null/t/general_log_abort.test:7
SET @@null_audit_event_order_check = 'MYSQL_AUDIT_COMMAND_START;command_id="3";;'
                                     'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                     'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                     'MYSQL_AUDIT_GENERAL_LOG;;ABORT_RET';
--#
-- source: suite/audit_null/t/general_log_abort_ps.test:18
PREPARE stmt FROM 'SELECT 1';
--#
-- source: suite/audit_null/t/general_log_abort_ps.test:24
SET @@null_audit_event_order_check = 'MYSQL_AUDIT_COMMAND_START;command_id="3";;'
                                     'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                     'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                     'MYSQL_AUDIT_GENERAL_LOG;;;'
                                     'MYSQL_AUDIT_QUERY_START;sql_command_id="99";;'
                                     'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                     'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                     'MYSQL_AUDIT_GENERAL_LOG;;ABORT_RET';
--#
-- source: suite/audit_null/t/general_log_abort_ps.test:77
PREPARE stmt FROM 'SELECT 2';
--#
-- source: suite/audit_null/t/message_internal.test:8
SET @@null_audit_event_order_check = 'MYSQL_AUDIT_COMMAND_START;command_id="3";;'
                                     'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                     'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                     'MYSQL_AUDIT_GENERAL_LOG;;;'
                                     'MYSQL_AUDIT_QUERY_START;sql_command_id="0";;'
                                     'MYSQL_AUDIT_MESSAGE_INTERNAL;component="test_audit_api_message" producer="test_audit_api_message" message="test_audit_api_message_internal" key[0]="my_numeric_key" value[0]=-9223372036854775808;;'
                                     'MYSQL_AUDIT_QUERY_STATUS_END;sql_command_id="0";;'
                                     'MYSQL_AUDIT_GENERAL_RESULT;;;'
                                     'MYSQL_AUDIT_GENERAL_STATUS;;;'
                                     'MYSQL_AUDIT_COMMAND_END;command_id="3";;';
--#
-- source: suite/audit_null/t/message_internal.test:19
SELECT test_audit_api_message_internal();
--#
-- source: suite/audit_null/t/message_internal_abort.test:8
SET @@null_audit_event_order_check = 'MYSQL_AUDIT_COMMAND_START;command_id="3";;'
                                     'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                     'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                     'MYSQL_AUDIT_GENERAL_LOG;;;'
                                     'MYSQL_AUDIT_QUERY_START;sql_command_id="0";;'
                                     'MYSQL_AUDIT_MESSAGE_INTERNAL;component="test_audit_api_message" producer="test_audit_api_message" message="test_audit_api_message_internal" key[0]="my_numeric_key" value[0]=-9223372036854775808;ABORT_RET';
--#
-- source: suite/audit_null/t/message_user.test:8
SET @@null_audit_event_order_check = 'MYSQL_AUDIT_COMMAND_START;command_id="3";;'
                                     'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                     'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                     'MYSQL_AUDIT_GENERAL_LOG;;;'
                                     'MYSQL_AUDIT_QUERY_START;sql_command_id="0";;'
                                     'MYSQL_AUDIT_MESSAGE_USER;component="test_audit_api_message" producer="test_audit_api_message" message="test_audit_api_message_user" key[0]="my_string_key" value[0]="my_string_value";;'
                                     'MYSQL_AUDIT_QUERY_STATUS_END;sql_command_id="0";;'
                                     'MYSQL_AUDIT_GENERAL_RESULT;;;'
                                     'MYSQL_AUDIT_GENERAL_STATUS;;;'
                                     'MYSQL_AUDIT_COMMAND_END;command_id="3";;';
--#
-- source: suite/audit_null/t/message_user.test:19
SELECT test_audit_api_message_user();
--#
-- source: suite/audit_null/t/message_user_abort.test:8
SET @@null_audit_event_order_check = 'MYSQL_AUDIT_COMMAND_START;command_id="3";;'
                                     'MYSQL_AUDIT_PARSE_PREPARSE;;;'
                                     'MYSQL_AUDIT_PARSE_POSTPARSE;;;'
                                     'MYSQL_AUDIT_GENERAL_LOG;;;'
                                     'MYSQL_AUDIT_QUERY_START;sql_command_id="0";;'
                                     'MYSQL_AUDIT_MESSAGE_USER;component="test_audit_api_message" producer="test_audit_api_message" message="test_audit_api_message_user" key[0]="my_string_key" value[0]="my_string_value";ABORT_RET';
--#
-- source: suite/audit_null/t/multiqueries.test:11
CREATE USER multiqueries_test_user34207811 IDENTIFIED BY 'secret_pswd';
--#
-- source: suite/audit_null/t/multiqueries.test:12
GRANT CREATE USER, SELECT, SESSION_VARIABLES_ADMIN ON *.* TO multiqueries_test_user34207811;
--#
-- source: suite/audit_null/t/multiqueries.test:16
set @con1_tid = (select thread_id from performance_schema.threads
  where processlist_user = 'multiqueries_test_user34207811');
--#
-- source: suite/audit_null/t/mysqlx_abort.test:10
CREATE USER audit_user@localhost IDENTIFIED BY 'audit_pw';
--#
-- source: suite/audit_null/t/mysqlx_abort.test:11
GRANT ALL PRIVILEGES ON *.* TO audit_user@localhost WITH GRANT OPTION;
--#
-- source: suite/audit_null/t/mysqlx_abort.test:72
DROP USER user1_mysqlx@localhost,user3_mysqlx@localhost,
          user5_mysqlx@localhost,audit_user@localhost;
--#
-- source: suite/auth_sec/t/access_credential_control.test:27
call mtr.add_suppression(".*Tanjotuser3@localhost.*");
--#
-- source: suite/auth_sec/t/access_credential_control.test:42
set @default_plugin='caching_sha2_password';
--#
-- source: suite/auth_sec/t/access_credential_control.test:47
CREATE USER 'Tanjotuser1'@'localhost' IDENTIFIED BY 'abc';
--#
-- source: suite/auth_sec/t/access_credential_control.test:60
select (select plugin from mysql.user where User='Tanjotuser1' and Host='localhost')=@default_plugin;
--#
-- source: suite/auth_sec/t/access_credential_control.test:63
select (select plugin from mysql.user where User='Tanjotuser3' and Host='localhost')='sha256_password';
--#
-- source: suite/auth_sec/t/access_credential_control.test:69
Drop user 'Tanjotuser1'@'localhost';
--#
-- source: suite/auth_sec/t/access_credential_control.test:70
Drop user 'Tanjotuser3'@'localhost';
--#
-- source: suite/auth_sec/t/access_credential_control.test:138
select user(), current_user();
--#
-- source: suite/auth_sec/t/access_credential_control.test:202
RENAME USER 'Tanjotuser1'@'localhost' to 'user1'@'localhost';
--#
-- source: suite/auth_sec/t/access_credential_control.test:203
RENAME USER 'Tanjotuser3'@'localhost' to 'user3'@'localhost';
--#
-- source: suite/auth_sec/t/access_credential_control.test:209
select (select plugin from mysql.user where User='user1' and Host='localhost')=@default_plugin;
--#
-- source: suite/auth_sec/t/access_credential_control.test:212
select (select plugin from mysql.user where User='user3' and Host='localhost')='sha256_password';
--#
-- source: suite/auth_sec/t/access_credential_control.test:262
Drop user 'user1'@'localhost';
--#
-- source: suite/auth_sec/t/access_credential_control.test:263
Drop user 'user3'@'localhost';
--#
-- source: suite/auth_sec/t/access_credential_control.test:280
GRANT select on mysql.* to 'Tanjotuser1'@'localhost';
--#
-- source: suite/auth_sec/t/access_credential_control.test:286
GRANT select on mysql.* to 'Tanjotuser3'@'localhost';
--#
-- source: suite/auth_sec/t/access_credential_control.test:295
select plugin from mysql.user where user='Tanjotuser1' and host='localhost';
--#
-- source: suite/auth_sec/t/access_credential_control.test:300
select plugin from mysql.user where user='Tanjotuser3' and host='localhost';
--#
-- source: suite/auth_sec/t/access_credential_control.test:308
Revoke select on mysql.* from 'Tanjotuser1'@'localhost';
--#
-- source: suite/auth_sec/t/access_credential_control.test:309
Revoke select on mysql.* from 'Tanjotuser3'@'localhost';
--#
-- source: suite/auth_sec/t/access_credential_control.test:329
Grant usage on mysql.* to 'Tanjotuser1'@'localhost';
--#
-- source: suite/auth_sec/t/access_credential_control.test:330
Grant usage on mysql.* to 'Tanjotuser3'@'localhost';
--#
-- source: suite/auth_sec/t/access_credential_control.test:352
Grant All on mysql.* to 'Tanjotuser1'@'localhost';
--#
-- source: suite/auth_sec/t/access_credential_control.test:353
Grant All on mysql.* to 'Tanjotuser3'@'localhost';
--#
-- source: suite/auth_sec/t/access_credential_control.test:689
UPDATE IGNORE mysql.user SET Authentication_string='*0D3CED9BEC10A777AEC23CCC353A8C08A633045E' WHERE User='Tanjotuser3' AND Host='localhost';
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:11
CALL mtr.add_suppression("Failed to initialize TLS for channel: mysql_admin");
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:12
CALL mtr.add_suppression("Failed to set up SSL because of the following SSL library error");
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:16
call mtr.add_suppression("Value for option 'admin_ssl_cipher' contains cipher 'gizmo' that is blocked");
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:17
call mtr.add_suppression("Value for option 'admin_tls_ciphersuites' contains cipher 'gizmo' that is blocked");
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:21
CREATE USER admin_user IDENTIFIED BY 'abcd';
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:24
GRANT SERVICE_CONNECTION_ADMIN ON *.* TO admin_user;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:106
SET @orig_admin_ssl_cipher = @@global.admin_ssl_cipher;
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:179
SET @orig_admin_ssl_ca = @@global.admin_ssl_ca;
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
-- source: suite/auth_sec/t/admin_channel_tls.test:228
SET SESSION admin_ssl_ca = 'gizmo';
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:230
SET SESSION admin_ssl_cert = 'gizmo';
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:232
SET SESSION admin_ssl_key = 'gizmo';
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:234
SET SESSION admin_ssl_capath = 'gizmo';
--#
-- source: suite/auth_sec/t/admin_channel_tls.test:236
SET SESSION admin_ssl_crl = 'gizmo';
